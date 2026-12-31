/*
 * Dark Iron Dwarf allied race intro quest chain (BRD Hub, map 2081, race 34).
 * quest_template_addon.ScriptName = 'quest_dark_iron_chain'.
 * Quests: 51486 Fer the Alliance, 53500 Stranger in a Strange Land.
 */

#include "Player.h"
#include "QuestDef.h"
#include "ScriptMgr.h"

namespace
{
    class quest_dark_iron_chain : public QuestScript
    {
    public:
        quest_dark_iron_chain() : QuestScript("quest_dark_iron_chain") { }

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

void AddSC_zone_dark_iron_hub()
{
    new quest_dark_iron_chain();
}
