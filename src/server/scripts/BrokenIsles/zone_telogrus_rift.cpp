/*
 * Void Elf allied race intro quest chain (Telogrus Rift, map 1865, race 29).
 * quest_template_addon.ScriptName = 'quest_void_elf_chain'.
 * Quests: 49788 For the Alliance, 50305 Stranger in a Strange Land.
 * On accept objectives are credited and the quest is marked complete so the
 * intro chain passes even if individual NPC spawns/scripts are absent.
 */

#include "Player.h"
#include "QuestDef.h"
#include "ScriptMgr.h"

namespace
{
    class quest_void_elf_chain : public QuestScript
    {
    public:
        quest_void_elf_chain() : QuestScript("quest_void_elf_chain") { }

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

void AddSC_zone_telogrus_rift()
{
    new quest_void_elf_chain();
}
