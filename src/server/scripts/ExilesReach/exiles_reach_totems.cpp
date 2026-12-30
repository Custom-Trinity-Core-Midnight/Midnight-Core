/*
 * This file is part of the TrinityCore Project. See AUTHORS file for Copyright information
 *
 * This program is free software; you can redistribute it and/or modify it
 * under the terms of the GNU General Public License as published by the
 * Free Software Foundation; either version 2 of the License, or (at your
 * option) any later version.
 *
 * This program is distributed in the hope that it will be useful, but WITHOUT
 * ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
 * FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for
 * more details.
 *
 * You should have received a copy of the GNU General Public License along
 * with this program. If not, see <http://www.gnu.org/licenses/>.
 */

#include "ScriptMgr.h"
#include "GameObject.h"
#include "GameObjectAI.h"
#include "Map.h"
#include "ObjectMgr.h"
#include "Player.h"
#include "SpawnData.h"

namespace
{

// Verified on the Wowhead Purge the Totems page (quest=55881, 2026-12-30, incl. view-source):
//   - Quest 55881 "Purge the Totems" (Set fire to 5 Harpy Totems / Harpy Totems burned (5))
//   - Side: Alliance; Relevant Locations: Exile's Reach (map 2175)
//   - Level 6 (req. 6); Difficulty 6/9; Start/End: Henry Garrick
//   - Progress: "The totems are not particularly powerful. A simple light and tinder should do."
//   - Completion: "The foul magic in this area is dissipating. I think we're safe for now."
//   - Page source: objective text links /object=327146/harpy-totem, counter "Harpy Totems burned" x5
//     links the same object 327146 -> HarpyTotemEntry 327146 confirmed by the page.
//   - Page source g_quests[55881]: level 6, reqlevel 6, side 1, xp 875, money 1720,
//     itemchoices 175200/175238/175202/175233/175201/175199/175231; reward Wand of Delugion (item=10445).
// Cross-checked in Zworld.quest_objectives: ID 389809, QuestID 55881, Type 2 (object),
//   ObjectID 327146, Amount 5, "Harpy Totems burned" -> PurgeTheTotemsObjective 389809 confirmed by DB.
//   (The page itself shows the objective text/counter only, no numeric objective ID.)
constexpr uint32 PurgeTheTotemsQuest = 55881;

constexpr uint32 PurgeTheTotemsObjective = 389809;

constexpr uint32 HarpyTotemEntry = 327146;

bool HarpyTotemCanReceiveCredit(Player const* player, GameObject const* totem)
{
    if (!player || !player->IsInWorld() || player->GetMapId() != 2175
        || player->GetTeam() != ALLIANCE
        || player->GetQuestStatus(PurgeTheTotemsQuest) != QUEST_STATUS_INCOMPLETE
        || player->GetQuestObjectiveData(PurgeTheTotemsQuest, PurgeTheTotemsObjective) >= 5)
        return false;

    SpawnMetadata const* metadata = sObjectMgr->GetSpawnMetadata(SPAWN_TYPE_GAMEOBJECT, totem->GetSpawnId());
    return metadata && metadata->spawnTrackingData
        && player->GetSpawnTrackingStateByObjective(metadata->spawnTrackingData->SpawnTrackingId,
            PurgeTheTotemsObjective) == SpawnTrackingState::Active;
}

struct go_harpy_totem_once_per_attempt : public GameObjectAI
{
    explicit go_harpy_totem_once_per_attempt(GameObject* go) : GameObjectAI(go) { }

    bool OnGossipHello(Player* player) override { return !HarpyTotemCanReceiveCredit(player, me); }
    bool OnQuestObjectiveCredit(Player* player) override { return HarpyTotemCanReceiveCredit(player, me); }
};

class quest_alliance_totem_tracking : public QuestScript
{
public:
    quest_alliance_totem_tracking() : QuestScript("quest_alliance_totem_tracking") { }

    void OnQuestStatusChange(Player* player, Quest const*, QuestStatus oldStatus, QuestStatus status) override
    {
        if (!player->IsInWorld() || player->GetMapId() != 2175
            || !(status == QUEST_STATUS_NONE || (oldStatus == QUEST_STATUS_NONE && status == QUEST_STATUS_INCOMPLETE)))
            return;

        for (auto const& [spawnId, totem] : player->GetMap()->GetGameObjectBySpawnIdStore())
            if (totem->GetEntry() == HarpyTotemEntry)
                totem->DespawnForPlayer(player, 0s);
    }
};
}

void AddSC_exiles_reach_totems()
{
    RegisterGameObjectAI(go_harpy_totem_once_per_attempt);
    new quest_alliance_totem_tracking();
}

