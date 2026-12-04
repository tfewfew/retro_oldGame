#include "swd_sdl_abi.h"

#include <memory>

namespace swd::sdl {
namespace {
struct AudioSpec32 {
    int freq;
    SDL_AudioFormat format;
    Uint8 channels, silence;
    Uint16 samples, padding;
    Uint32 size;
    Address callback, userdata;
};
static_assert(sizeof(AudioSpec32) == 24 && offsetof(AudioSpec32, callback) == 16);

struct AudioCvt32 {
    int needed;
    SDL_AudioFormat src_format, dst_format;
    double rate_incr;
    Address buf;
    int len, len_cvt, len_mult;
    double len_ratio;
    Address filters[10];
    int filter_index;
};
static_assert(sizeof(AudioCvt32) == 88 && offsetof(AudioCvt32, filters) == 40);

struct AudioCallback {
    Address entry, userdata;
    Allocation stream;
};

std::unique_ptr<AudioCallback> callback_state;

void RunAudioCallback(void* opaque, Uint8* output, int size) {
    auto& callback = *static_cast<AudioCallback*>(opaque);
    if (size > 0 && callback.stream.Resize(size)) {
        auto* data = Mapped(callback.stream.Get(), size, true);
        std::memcpy(data, output, size);
        InvokeCallback(callback.entry, {callback.userdata, callback.stream.Get(), Address(size)});
        std::memcpy(output, data, size);
    }
}

AudioSpec32 View(const SDL_AudioSpec& spec, Address callback = 0, Address userdata = 0) {
    return {spec.freq, spec.format, spec.channels, spec.silence, spec.samples,
            spec.padding, spec.size, callback, userdata};
}

void OpenAudio(HleCall& call) {
    const Address desired = call.Arg(0), obtained = call.Arg(1);
    AudioSpec32 input{};
    if (!Read(desired, input) || !Mapped(desired, sizeof(input), true) ||
        (obtained && !Mapped(obtained, sizeof(input), true))) {
        call.Return(-1);
        return;
    }
    SDL_AudioSpec spec{};
    spec.freq = input.freq;
    spec.format = input.format;
    spec.channels = input.channels;
    spec.samples = input.samples;
    std::unique_ptr<AudioCallback> state;
    if (input.callback) {
        state = std::make_unique<AudioCallback>();
        state->entry = input.callback;
        state->userdata = input.userdata;
        spec.callback = RunAudioCallback;
        spec.userdata = state.get();
    }
    SDL_AudioSpec actual{};
    const auto status = SDL_OpenAudio(&spec, obtained ? &actual : nullptr);
    if (status == 0) {
        callback_state = std::move(state);
        Write(desired, View(spec, input.callback, input.userdata));
        if (obtained) {
            Write(obtained, View(actual, input.callback, input.userdata));
        }
    }
    call.Return(status);
}

void LoadWav(HleCall& call) {
    RwBorrow source(call.Arg(0));
    SDL_AudioSpec spec{};
    Uint8* samples = nullptr;
    Uint32 length = 0;
    const auto spec_out = call.Arg(2);
    const auto samples_out = call.Arg(3);
    const auto length_out = call.Arg(4);
    if (!source.Get() || !Mapped(spec_out, sizeof(AudioSpec32), true) ||
        !Mapped(samples_out, sizeof(Address), true) || !Mapped(length_out, sizeof(length), true) ||
        !SDL_LoadWAV_RW(source.Get(), Int(call.Arg(1)), &spec, &samples, &length)) {
        call.Return(0);
        return;
    }
    Allocation data;
    const bool copied = data.Resize(std::max<Uint32>(1, length));
    if (copied) {
        std::memcpy(Mapped(data.Get(), length, true), samples, length);
        Write(spec_out, View(spec));
        Write(samples_out, data.Take());
        Write(length_out, length);
    }
    SDL_FreeWAV(samples);
    call.Return(copied ? spec_out : 0);
}

// The mixer reads buffer, byte count and expansion factor from the old layout.
// Keep the native filter chain in ARM64, with a copyable recipe in the old
// filter slots so SDL_ConvertAudio can rebuild it for any copy of the CVT.
struct Conversion {
    Uint8 src_channels, dst_channels;
    int src_rate, dst_rate;
};

int Build(SDL_AudioCVT& cvt, const AudioCvt32& view, const Conversion& conversion) {
    return SDL_BuildAudioCVT(&cvt, view.src_format, conversion.src_channels, conversion.src_rate,
                             view.dst_format, conversion.dst_channels, conversion.dst_rate);
}

void BuildCvt(HleCall& call) {
    SDL_AudioCVT cvt{};
    AudioCvt32 view{};
    view.src_format = call.Arg(1);
    view.dst_format = call.Arg(4);
    const Conversion recipe{Uint8(call.Arg(2)), Uint8(call.Arg(5)), Int(call.Arg(3)), Int(call.Arg(6))};
    const int result = Build(cvt, view, recipe);
    if (result >= 0) {
        view.needed = cvt.needed;
        view.rate_incr = cvt.rate_incr;
        view.len_mult = cvt.len_mult;
        view.len_ratio = cvt.len_ratio;
        view.filters[0] = recipe.src_channels;
        view.filters[1] = recipe.dst_channels;
        view.filters[2] = recipe.src_rate;
        view.filters[3] = recipe.dst_rate;
    }
    call.Return(Write(call.Arg(0), view) ? result : -1);
}

void ConvertAudio(HleCall& call) {
    AudioCvt32 view{};
    if (!Read(call.Arg(0), view) || view.len < 0 || !view.buf) {
        call.Return(-1);
        return;
    }
    const Conversion recipe{Uint8(view.filters[0]), Uint8(view.filters[1]),
                            Int(view.filters[2]), Int(view.filters[3])};
    SDL_AudioCVT cvt{};
    if (Build(cvt, view, recipe) < 0 || cvt.len_mult <= 0) {
        call.Return(-1);
        return;
    }
    const auto bytes = std::uint64_t{static_cast<unsigned>(view.len)} * cvt.len_mult;
    cvt.buf = bytes <= UINT32_MAX ? Memory<Uint8>(view.buf, bytes) : nullptr;
    cvt.len = view.len;
    const int result = cvt.buf ? SDL_ConvertAudio(&cvt) : -1;
    view.len_cvt = cvt.len_cvt;
    view.filter_index = cvt.filter_index;
    call.Return(Write(call.Arg(0), view) ? result : -1);
}

}  // namespace

void RegisterAudio(HleRegistry& registry) {
    registry.Add("SDL_GetNumAudioDrivers", [](HleCall& call) { call.Return(SDL_GetNumAudioDrivers()); });
    registry.Add("SDL_GetAudioDriver", [](HleCall& call) {
        call.Return(CopyStaticString(SDL_GetAudioDriver(Int(call.Arg(0)))));
    });
    registry.Add("SDL_GetCurrentAudioDriver", [](HleCall& call) {
        call.Return(CopyStaticString(SDL_GetCurrentAudioDriver()));
    });
    registry.Add("SDL_AudioInit", [](HleCall& call) {
        const auto driver = ReadGameString(call.Arg(0));
        call.Return(SDL_AudioInit(driver ? driver->data() : nullptr));
    });
    registry.Add("SDL_AudioQuit", [](HleCall& call) {
        SDL_AudioQuit();
        callback_state.reset();
        call.Return(0);
    });
    registry.Add("SDL_OpenAudio", OpenAudio);
    registry.Add("SDL_CloseAudio", [](HleCall& call) {
        SDL_CloseAudio();
        callback_state.reset();
        call.Return(0);
    });
    registry.Add("SDL_PauseAudio", [](HleCall& call) { SDL_PauseAudio(Int(call.Arg(0))); call.Return(0); });
    registry.Add("SDL_LockAudio", [](HleCall& call) { SDL_LockAudio(); call.Return(0); });
    registry.Add("SDL_UnlockAudio", [](HleCall& call) { SDL_UnlockAudio(); call.Return(0); });
    registry.Add("SDL_BuildAudioCVT", BuildCvt);
    registry.Add("SDL_ConvertAudio", ConvertAudio);
    registry.Add("SDL_LoadWAV_RW", LoadWav);
    registry.Add("SDL_MixAudio", [](HleCall& call) {
        const auto length = call.Arg(2);
        auto* output = Memory<Uint8>(call.Arg(0), length);
        const auto* input = Memory<const Uint8>(call.Arg(1), length);
        if (output && input) {
            SDL_MixAudio(output, input, length, Int(call.Arg(3)));
        }
        call.Return(0);
    });
}
}  // namespace swd::sdl
