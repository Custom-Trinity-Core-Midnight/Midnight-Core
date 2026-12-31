/*
 * Earthen allied race intro quest chain (Hall of Awakening, map 2739, races 84/85).
 * quest_template_addon.ScriptName = 'quest_earthen_chain'.
 * Quests: 79200 Who am I?, 83328 The Analysis Interface.
 */

#include "Player.h"
#include "QuestDef.h"
#include "ScriptMgr.h"

namespace
{
    class quest_earthen_chain : public QuestScript
    {
    public:
        quest_earthen_chain() : QuestScript("quest_earthen_chain") { }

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

void AddSC_zone_earthen_hall()
{
    new quest_earthen_chain();
}
