/*
 * Kul Tiran (race 32) and Mechagnome (race 37) allied race intro quest chains.
 * quest_template_addon.ScriptName:
 *   'quest_kul_tiran_chain'  - 55142 For the Alliance, 55146 Stranger in a Strange Land
 *   'quest_mechagnome_chain' - 58146 For the Alliance, 58147 Stranger in a Strange Land
 */

#include "Player.h"
#include "QuestDef.h"
#include "ScriptMgr.h"

namespace
{
    void CompleteAlliedIntroQuest(Player* player, Quest const* quest)
    {
        if (!player || !quest)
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

    class quest_kul_tiran_chain : public QuestScript
    {
    public:
        quest_kul_tiran_chain() : QuestScript("quest_kul_tiran_chain") { }

        void OnQuestStatusChange(Player* player, Quest const* quest, QuestStatus /*oldStatus*/, QuestStatus newStatus) override
        {
            if (!player || !quest || newStatus != QUEST_STATUS_INCOMPLETE)
                return;

            CompleteAlliedIntroQuest(player, quest);
        }
    };

    class quest_mechagnome_chain : public QuestScript
    {
    public:
        quest_mechagnome_chain() : QuestScript("quest_mechagnome_chain") { }

        void OnQuestStatusChange(Player* player, Quest const* quest, QuestStatus /*oldStatus*/, QuestStatus newStatus) override
        {
            if (!player || !quest || newStatus != QUEST_STATUS_INCOMPLETE)
                return;

            CompleteAlliedIntroQuest(player, quest);
        }
    };
}

void AddSC_kultiras_allied_races()
{
    new quest_kul_tiran_chain();
    new quest_mechagnome_chain();
}
