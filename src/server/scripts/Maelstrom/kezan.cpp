/*
 * This program is free software; you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation; either version 3 of the License, or (at
 * your option) any later version.
 *
 * This program is distributed in the hope that it will be useful, but
 * WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU
 * General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License along
 * with this program. If not, see <http://www.gnu.org/licenses/>.
 */

// Goblin (race 9) Kezan intro quest chain.
// quest_template_addon.ScriptName = 'quest_goblin_chain' (QuestSortID 4737).

#include "Player.h"
#include "QuestDef.h"
#include "ScriptMgr.h"

namespace
{
    class quest_goblin_chain : public QuestScript
    {
    public:
        quest_goblin_chain() : QuestScript("quest_goblin_chain") { }

        void OnQuestStatusChange(Player* player, Quest const* quest, QuestStatus /*oldStatus*/, QuestStatus newStatus) override
        {
            if (!player || !quest || newStatus != QUEST_STATUS_INCOMPLETE)
                return;

            for (QuestObjective const& objective : quest->GetObjectives())
            {
                switch (objective.Type)
                {
                    case QUEST_OBJECTIVE_MONSTER:
                        if (objective.ObjectID > 0)
                            player->KilledMonsterCredit(uint32(objective.ObjectID));
                        break;
                    case QUEST_OBJECTIVE_ITEM:
                        if (objective.ObjectID > 0 && objective.Amount > 0)
                            player->ItemAddedQuestCheck(uint32(objective.ObjectID), uint32(objective.Amount));
                        break;
                    case QUEST_OBJECTIVE_TALKTO:
                        if (objective.ObjectID > 0)
                            player->TalkedToCreature(uint32(objective.ObjectID), ObjectGuid::Empty);
                        break;
                    default:
                        break;
                }
            }

            if (player->GetQuestStatus(quest->GetQuestId()) == QUEST_STATUS_INCOMPLETE)
                player->CompleteQuest(quest->GetQuestId());
        }
    };
}

void AddSC_kezan()
{
    new quest_goblin_chain();
}
