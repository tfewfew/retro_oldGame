#include "swd_map_objects.h"

#include <cstddef>
#include <cstring>

#include "lifted/runtime/rc_runtime.h"

namespace {

constexpr int32_t row_padding = 20;

uint32_t PaddedRow(uint32_t y) {
    return static_cast<uint32_t>(static_cast<int32_t>(y) / 16 + row_padding);
}

enum RoleResourceField : std::size_t {
    MapId = 0,
    ActorId = 2,
    AnimationFile = 4,
    AnimationAction = 6,
    AnimationSequence = 8,
    TileX = 10,
    TileY = 12,
    DialogueScript = 14,
    MovementScript = 16,
    ActorFlags = 20,
};

const uint8_t* FindRoleResource(uint16_t actor_id) {
    constexpr std::size_t record_size = 24;
    for (const uint8_t* record = swd_map_objects.role_resource;
         record && rc_ld16(record + MapId) != UINT16_MAX;
         record += record_size) {
        if (rc_ld16(record + ActorId) == actor_id) {
            return record;
        }
    }
    return nullptr;
}

}  // namespace

extern "C" uint32_t swd_read_map_role_action(uint16_t actor_id, uint32_t* action_id) {
    const auto* record = FindRoleResource(actor_id);
    if (!record) {
        return UINT32_MAX;
    }
    *action_id = rc_ld16(record + AnimationAction);
    return rc_ld16(record + MapId);
}

extern "C" uint32_t swd_read_map_role_definition(uint16_t actor_id, SwdMapRole* role) {
    const auto* record = FindRoleResource(actor_id);
    if (!record) {
        return UINT32_MAX;
    }
    role->actor_id = actor_id;
    role->animation.file_id = rc_ld16(record + AnimationFile);
    role->animation.action_id = rc_ld16(record + AnimationAction);
    role->animation.sequence_id = rc_ld16(record + AnimationSequence);
    role->position.x = rc_ld16(record + TileX) * 16u;
    role->position.y = rc_ld16(record + TileY) * 16u;
    role->dialogue_script = rc_ld16(record + DialogueScript);
    role->movement_script = rc_ld16(record + MovementScript);
    role->movement_cursor = 0;
    role->flags = rc_ld16(record + ActorFlags);
    return rc_ld16(record + MapId);
}

extern "C" uint32_t swd_load_map_role_sound(SwdMapRoleSound* sound, uint16_t actor_id) {
    constexpr std::size_t sound_table_offset = 0x54;
    constexpr std::size_t sound_record_size = 6;
    const uint8_t* resource = swd_map_objects.map_resource;
    if (!resource) {
        return 0;
    }
    for (const uint8_t* record = resource + rc_ld32(resource + sound_table_offset);
         rc_ld16(record) != 0; record += sound_record_size) {
        if (rc_ld16(record) == actor_id) {
            const auto interval = static_cast<uint16_t>(rc_ld16(record + 4));
            *sound = {interval, interval, static_cast<uint16_t>(rc_ld16(record + 2))};
            return 1;
        }
    }
    return 0;
}

extern "C" void swd_clear_map_role_draw_rows() {
    for (auto*& rows : swd_map_objects.role_draw_rows) {
        swd_heap_release(rows);
        rows = nullptr;
    }
    swd_map_objects.role_draw_row_count = 0;
}

extern "C" void swd_reset_map_role_draw_rows(uint32_t row_count) {
    swd_clear_map_role_draw_rows();
    const auto bytes = static_cast<std::size_t>(row_count) * sizeof(SwdMapRole*);
    try {
        for (auto*& rows : swd_map_objects.role_draw_rows) {
            rows = static_cast<SwdMapRole**>(swd_allocate_or_throw(bytes));
            std::memset(rows, 0, bytes);
        }
    } catch (...) {
        swd_clear_map_role_draw_rows();
        throw;
    }
    swd_map_objects.role_draw_row_count = row_count;
}

extern "C" void swd_clear_map_role(SwdMapRole* role) {
    swd_heap_release(role->overhead_text);
    *role = {};
}

extern "C" void swd_install_map_role(SwdMapRole* destination, SwdMapRole* source) {
    swd_clear_map_role(destination);
    *destination = *source;
    source->overhead_text = nullptr;
}

extern "C" void swd_clear_map_roles() {
    for (auto& role : swd_map_objects.roles) {
        swd_clear_map_role(&role);
    }
}

extern "C" void swd_initialize_map_roles() {
    for (auto& role : swd_map_objects.roles) {
        swd_clear_map_role(&role);
        swd_reset_animation_high_part(&role.animation);
    }
}

extern "C" uint32_t swd_find_map_role_index(uint32_t actor_id, uint32_t count) {
    for (uint32_t index = 0; index < count && index < SWD_MAP_ROLE_CAPACITY; ++index) {
        const auto* role = &swd_map_objects.roles[index];
        if (role->actor_id == actor_id && !(role->flags & 0x10000000u)) {
            return index;
        }
    }
    return UINT32_MAX;
}

extern "C" void swd_insert_map_role_draw_node(SwdMapRole* role, uint32_t layer) {
    if (!role) {
        return;
    }
    const uint32_t y = role->position.y;
    auto** bucket = swd_map_role_draw_bucket(layer, PaddedRow(y));
    if (!bucket) {
        role->next = nullptr;
        return;
    }
    auto* head = *bucket;
    if (!head) {
        role->next = nullptr;
        *bucket = role;
        return;
    }

    const uint16_t id = role->actor_id;
    const uint16_t head_id = head->actor_id;
    const uint32_t head_y = head->position.y;
    const bool insert_before_head = head->next ? y >= head_y && id >= head_id
                                               : y < head_y || id > head_id;
    if (insert_before_head) {
        role->next = head;
        *bucket = role;
        return;
    }

    auto* previous = head;
    for (auto* current = head->next; current; current = current->next) {
        if (y >= previous->position.y && id <= previous->actor_id && id >= current->actor_id) {
            break;
        }
        previous = current;
    }
    role->next = previous->next;
    previous->next = role;
}

extern "C" void swd_remove_map_role_draw_node(SwdMapRole* role, uint32_t layer) {
    if (!role) {
        return;
    }
    for (auto** link = swd_map_role_draw_bucket(layer, PaddedRow(role->position.y));
         link && *link; link = &(*link)->next) {
        if (*link == role) {
            *link = role->next;
            role->next = nullptr;
            return;
        }
    }
}

extern "C" SwdMapRole* swd_refresh_map_role_draw_node(uint32_t actor_id, uint32_t layer,
                                                      int32_t first_row, uint32_t mode) {
    const int32_t map_height = static_cast<int32_t>(swd_map_objects.map.height);
    for (int32_t row = first_row < -row_padding ? -row_padding : first_row; row < map_height; ++row) {
        auto** link = swd_map_role_draw_bucket(layer, static_cast<uint32_t>(row) + row_padding);
        for (; link && *link; link = &(*link)->next) {
            auto* role = *link;
            if (role->actor_id != actor_id) {
                continue;
            }
            *link = role->next;
            role->next = nullptr;
            if (mode == 1) {
                return role;
            }
            swd_insert_map_role_draw_node(role, role->flags & 3u);
            return nullptr;
        }
    }
    return nullptr;
}
