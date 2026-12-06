#include "swd_animation_cache.h"

#include <algorithm>
#include <array>
#include <new>

#include "rc_runtime.h"
#include "swd_runtime.h"

SwdAnimationFrame* swd_tsw_frame_scratch = nullptr;
uint16_t* swd_tsw_palette = nullptr;

namespace {

struct CachedAnimation {
    SwdAnimationFrame frame;
    CachedAnimation* next;
    uint16_t file_id, image_id;
};
static_assert(sizeof(SwdAnimationFrame) == 0x18);
static_assert(offsetof(SwdAnimationFrame, width) == 0xc &&
              offsetof(SwdAnimationFrame, byte_count) == 0x10 &&
              offsetof(SwdAnimationFrame, cache_mode) == 0x16);

struct Bucket {
    CachedAnimation* head = nullptr;
    size_t count = 0;
};

std::array<Bucket, 16> buckets;
size_t cached_bytes = 0;
uint32_t cache_limit = 6 * 1024 * 1024;

Bucket& GetBucket(uint16_t file_id, uint16_t image_id) {
    return buckets[(file_id == 0xffff ? image_id : file_id) & 15];
}

void EvictAnimations(uint8_t* memory) {
    // As in the original cache, use the first most populated bucket for
    // this eviction pass and release its least recently accessed entries.
    auto& bucket = *std::max_element(buckets.begin(), buckets.end(),
                                    [](const Bucket& a, const Bucket& b) { return a.count < b.count; });
    while (bucket.head && cached_bytes >= cache_limit) {
        auto** tail = &bucket.head;
        while ((*tail)->next) {
            tail = &(*tail)->next;
        }
        auto* entry = *tail;
        *tail = nullptr;
        --bucket.count;
        cached_bytes -= entry->frame.byte_count;
        swd_discard_cached_animation(memory, &entry->frame);
    }
}

}  // namespace

extern "C" SwdAnimationFrame* swd_find_cached_animation(uint16_t file_id, uint16_t image_id) {
    auto& bucket = GetBucket(file_id, image_id);
    for (auto** link = &bucket.head; auto* entry = *link; link = &entry->next) {
        if (entry->file_id == file_id && entry->image_id == image_id) {
            *link = entry->next;
            entry->next = bucket.head;
            bucket.head = entry;
            return &entry->frame;
        }
    }
    return nullptr;
}

extern "C" SwdAnimationFrame* swd_prepare_cached_animation(uint8_t* memory, uint16_t file_id,
                                                            uint16_t image_id) {
    if (cached_bytes >= cache_limit) {
        EvictAnimations(memory);
    }
    auto* storage = swd_heap_allocate(sizeof(CachedAnimation));
    if (!storage) {
        return nullptr;
    }
    auto* entry = new (storage) CachedAnimation{{}, nullptr, file_id, image_id};
    return &entry->frame;
}

extern "C" void swd_publish_cached_animation(SwdAnimationFrame* frame) {
    auto* entry = reinterpret_cast<CachedAnimation*>(frame);
    auto& bucket = GetBucket(entry->file_id, entry->image_id);
    entry->next = bucket.head;
    bucket.head = entry;
    ++bucket.count;
    cached_bytes += frame->byte_count;
}

extern "C" void swd_discard_cached_animation(uint8_t* memory, SwdAnimationFrame* frame) {
    auto* image = swd_game_pointer(memory, frame->image_offset);
    auto* auxiliary = swd_game_pointer(memory, frame->auxiliary_offset);
    swd_heap_release(image);
    if (auxiliary != image) {
        swd_heap_release(auxiliary);
    }
    swd_heap_release(reinterpret_cast<CachedAnimation*>(frame));
}

extern "C" void swd_f_000505b8(rc_state* state) {
    cache_limit = state->r[0];
    rc_return(state);
}

extern "C" void swd_f_000505c8(rc_state* state) {
    state->r[0] = cache_limit;
    rc_return(state);
}

extern "C" void swd_f_000508cc(rc_state* state) {
    state->r[0] = swd_game_offset(swd_find_cached_animation(state->r[0], state->r[1]));
    rc_return(state);
}

extern "C" void swd_f_00050ab8(rc_state* state) {
    for (auto& bucket : buckets) {
        while (bucket.head) {
            auto* entry = bucket.head;
            bucket.head = entry->next;
            swd_discard_cached_animation(state->memory, &entry->frame);
        }
        bucket.count = 0;
    }
    cached_bytes = 0;
    rc_return(state);
}
