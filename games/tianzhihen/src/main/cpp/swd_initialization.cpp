#include "swd_aot.h"

#include <cstring>
#include <stdexcept>

namespace swd {
namespace {

template<class T>
void SetInitialValue(Address offset, const T& value) {
    auto* bytes = Mapped(swd_base + offset, sizeof(value), true);
    if (!bytes) {
        throw std::runtime_error("Tianzhihen static object is outside game storage");
    }
    std::memcpy(bytes, &value, sizeof(value));
}

void InitializeEmptyTree(Address offset) {
    SetInitialValue(offset, std::uint8_t{0});
    const Address header = swd_base + offset;
    const Address links[] = {0, header, header, 0};
    SetInitialValue(offset + 4, links);
}

void InitializeSaveChecksums() {
    constexpr std::uint16_t seeds[] = {0xd971, 0xce6d, 0x58bf};
    for (const Address space : {0x191c48, 0x191c3c}) {
        SetInitialValue(space, seeds);
        SetInitialValue(space + 8, std::uint32_t{0});
    }
}

constexpr Address kFile = 0x2e755;
constexpr Address kButton = 0x4d155;
constexpr Address kRollMenu = 0x9ec4d;

}  // namespace

void InitializeGameObjects(GameCode& code) {
    const auto construct = [&](Address entry, Address offset) {
        code.Call(entry, {swd_base + offset});
    };
    const auto construct_array = [&](Address entry, Address first, Address stride, unsigned count) {
        for (unsigned i = 0; i < count; ++i) {
            construct(entry, first + i * stride);
        }
    };

    // Preserve the original order for constructors that populate other global objects.
    InitializeEmptyTree(0xe6b98);
    InitializeEmptyTree(0xe6bb8);
    InitializeEmptyTree(0xe6bd0); // String database index
    for (const Address file : {0x1084f4, 0x108478, 0x1083fc, 0x108380,
                              0x108304, 0x108288, 0x10820c, 0x108190}) {
        construct(kFile, file);
    }
    SetInitialValue(0x10810c, std::uint64_t{0}); // cDDRAW front and back surfaces
    construct(0x45dd9, 0x111fd0); // Map scaling
    for (const Address font : {0x11373c, 0x1136cc, 0x11365c, 0x1135ec}) {
        construct(0x4871d, font);
    }
    construct(0x49dad, 0x1137bc); // Music manager
    construct(0x4a19d, 0x113cbc); // Sound effects
    construct(0x4b0dd, 0x1143a8); // Input
    construct(0x4d5e5, 0x114754); // Display
    const std::uint8_t stopped_timer[10]{};
    SetInitialValue(0x129b74, stopped_timer);
    SetInitialValue(0x129b64, stopped_timer);
    construct(0x9ccf5, 0x12b198); // Ghost controller
    code.Call(0x46009, {swd_base + 0x12b168, 1, 1, 0, 0, 1, 1}); // Water effect

    construct_array(0x7e65d, 0x1718dc, 0x3218, 10); // Battle party
    construct_array(0x868dd, 0x13812c, 0x2dfc, 20); // Battle monsters
    construct_array(kButton, 0x137e68, 0x40, 7);
    construct(0x47031, 0x132450); // Battle effects
    code.Call(0x6abd9, {swd_base + 0x12de9c, swd_base + 0x132450}); // Battlefield
    construct(kFile, 0x12dc08);
    construct_array(kButton, 0x12cae0, 0x40, 4);
    construct_array(kButton, 0x12bf28, 0x40, 5);

    construct(kButton, 0x191138);
    construct(kButton, 0x191178);
    construct(kRollMenu, 0x1910bc);
    construct(kButton, 0x19107c);
    construct(kButton, 0x19103c);
    InitializeEmptyTree(0x19161c); // Save slot index
    InitializeSaveChecksums();

    for (const Address menu : {0x192f54, 0x193148, 0x193438, 0x193718, 0x1937b0,
                              0x19398c, 0x1939d4, 0x193c78, 0x193d98}) {
        construct(kRollMenu, menu);
    }
    construct(kButton, 0x19406c);
    construct(kButton, 0x1940ac);
    SetInitialValue(0x194060, stopped_timer);
    construct(kFile, 0x194530);
    SetInitialValue(0x194a08 + 0x3c00, '/'); // FileIO path separator
    SetInitialValue(0x1945e4, std::uint32_t{0}); // apkxit stream
}

}  // namespace swd
