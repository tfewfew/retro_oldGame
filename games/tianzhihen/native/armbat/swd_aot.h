#pragma once

#include <cstdint>

#include "rc_runtime.h"

namespace armbat {
class GuestArena;

void AotMap(GuestArena& arena, std::uint32_t base, std::uint32_t length, int fd,
            const char* path);
void AotUnmap(GuestArena& arena, std::uint32_t base, std::uint32_t length);
rc_fn AotLookup(const GuestArena& arena, std::uint32_t pc);
bool AotAuditImports(const GuestArena& arena);
int AotPlayerScreenPosition();
}  // namespace armbat
