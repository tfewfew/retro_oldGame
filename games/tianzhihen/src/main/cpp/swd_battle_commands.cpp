#include "swd_game_objects.h"
#include "lifted/swd_scalar_globals.h"

#include <algorithm>
#include <cstring>

SwdBattleCommand swd_active_battle_command{};
SwdBattleCommand swd_battle_commands[SWD_BATTLE_COMMAND_CAPACITY]{};
SwdBattleCommand swd_deferred_battle_commands[SWD_BATTLE_COMMAND_CAPACITY]{};

namespace {

constexpr unsigned capacity = SWD_BATTLE_COMMAND_CAPACITY;
constexpr uint32_t empty_actor = UINT32_MAX;
constexpr SwdBattleCommand empty_command{.actor_id = empty_actor};
constexpr SwdBattleCommand erased_command{
    empty_actor, UINT32_MAX, UINT16_MAX, -1, UINT8_MAX, UINT8_MAX, UINT8_MAX, UINT8_MAX,
};

unsigned FindActor(const SwdBattleCommand* commands, uint32_t actor) {
    for (unsigned i = 0; i < capacity; ++i) {
        if (commands[i].actor_id == actor)
            return i;
    }
    return capacity;
}

void RemoveCommand(SwdBattleCommand* commands, unsigned index, SwdBattleCommand tail) {
    std::memmove(commands + index, commands + index + 1, (capacity - index - 1) * sizeof(*commands));
    commands[capacity - 1] = tail;
}

void ApplyCommandType(SwdBattleCommand& command, const SwdBattleCommandType& type) {
    command.target_count = type.target_count;
    command.scroll_parameter = type.uses_scroll;
    command.all_targets = type.all_targets;
    command.recall = type.recall;
}

bool HasStoppedPartyActor(uint32_t actor) {
    const uint32_t index = actor - SWD_BATTLE_MONSTER_CAPACITY;
    return swd_battle_participants && index < SWD_BATTLE_PARTY_CAPACITY &&
           (swd_battle_participants->party[index].role.command_status & SWD_ROLE_COMMAND_STOPPED);
}

}  // namespace

void swd_send_battle_command(uint32_t type, uint32_t actor) {
    if (type != 1 && type != 2)
        return;

    const unsigned index = FindActor(swd_battle_commands, empty_actor);
    if (index == capacity)
        return;

    auto& command = swd_battle_commands[index];
    if (type == 1) {
        command.actor_id = actor;
        command.actor_category = 1;
    } else if (actor < SWD_BATTLE_MONSTER_CAPACITY) {
        auto& command_type = swd_monster_command_types[actor];
        command.actor_id = actor;
        command.actor_category = 2;
        command.monster_kind = command_type.kind;
        ApplyCommandType(command, command_type);
        command_type = {};
    }
}

void swd_insert_battle_command(uint32_t category, uint32_t actor, int32_t position) {
    const bool party_command = category == 1;
    const bool append = party_command && position == -1;
    if ((!append && (position < 0 || position >= int(capacity))) ||
        (party_command && actor - SWD_BATTLE_MONSTER_CAPACITY >= SWD_BATTLE_PARTY_CAPACITY) ||
        FindActor(swd_battle_commands, actor) != capacity)
        return;

    unsigned empty = FindActor(swd_battle_commands, empty_actor);
    if (empty == capacity)
        empty = 0;

    unsigned index = append ? empty : static_cast<unsigned>(position);
    if (!append && index <= empty && index + 1 < capacity) {
        // The original shift includes the empty marker. Keep its in-range writes.
        const unsigned end = std::min(empty + 1, capacity - 1);
        std::memmove(swd_battle_commands + index + 1, swd_battle_commands + index,
                     (end - index) * sizeof(swd_battle_commands[0]));
    }
    if (party_command && index > empty)
        index = 0;

    auto& command = swd_battle_commands[index];
    command.actor_id = actor;
    command.actor_category = static_cast<uint16_t>(category);
    if (party_command) {
        auto& command_type = swd_party_command_types[actor - SWD_BATTLE_MONSTER_CAPACITY];
        command.party_kind = command_type.kind;
        ApplyCommandType(command, command_type);
        command_type = {};
        swd_isLockAll = 0;
        swd_MySelf = 0;
    }
}

void swd_delete_battle_command(uint32_t actor) {
    const unsigned index = FindActor(swd_battle_commands, actor);
    if (index != capacity)
        RemoveCommand(swd_battle_commands, index, erased_command);
}

void swd_take_battle_command(SwdBattleCommand* output) {
    for (unsigned index = 0; index < capacity; ++index) {
        const uint32_t actor = swd_battle_commands[index].actor_id;
        if (static_cast<int32_t>(actor) > SWD_BATTLE_MONSTER_CAPACITY && HasStoppedPartyActor(actor))
            continue;

        *output = swd_battle_commands[index];
        if (actor == empty_actor)
            return;

        const auto count = capacity - index - 1;
        std::memmove(swd_battle_commands + index, swd_battle_commands + index + 1,
                     count * sizeof(swd_battle_commands[0]));
        unsigned clear_from = FindActor(swd_battle_commands, empty_actor);
        if (clear_from == capacity)
            clear_from = index;
        std::fill(swd_battle_commands + clear_from, swd_battle_commands + capacity, empty_command);
        return;
    }
    *output = empty_command;
}

uint32_t swd_has_battle_command() {
    for (const auto& command : swd_battle_commands) {
        const uint32_t actor = command.actor_id;
        if (actor == empty_actor)
            return 0;
        if (static_cast<int32_t>(actor) < SWD_BATTLE_MONSTER_CAPACITY || !HasStoppedPartyActor(actor))
            return 1;
    }
    return 0;
}

void swd_defer_battle_command(uint32_t party_index) {
    const unsigned index = FindActor(swd_battle_commands, party_index + SWD_BATTLE_MONSTER_CAPACITY);
    const unsigned empty = FindActor(swd_deferred_battle_commands, empty_actor);
    if (index != capacity && empty != capacity) {
        swd_deferred_battle_commands[empty] = swd_battle_commands[index];
        RemoveCommand(swd_battle_commands, index, {});
    }
}

void swd_restore_battle_commands(uint32_t party_index) {
    const uint32_t actor = party_index + SWD_BATTLE_MONSTER_CAPACITY;
    for (unsigned index = 0; index < capacity; ++index) {
        if (swd_deferred_battle_commands[index].actor_id != actor)
            continue;

        const unsigned empty = FindActor(swd_battle_commands, empty_actor);
        if (empty == capacity)
            return;

        swd_battle_commands[empty] = swd_deferred_battle_commands[index];
        RemoveCommand(swd_deferred_battle_commands, index, {});
    }
}
