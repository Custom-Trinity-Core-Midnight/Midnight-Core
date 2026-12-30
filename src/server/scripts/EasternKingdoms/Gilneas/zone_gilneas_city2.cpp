// Gilneas Chapter 3: Battle for Gilneas City - quest 24904 support
// Sources: Wowhead Live 12.1.7 quest=24904 (kill Gorerot, Battle for Gilneas City complete)
#include "ScriptMgr.h"
#include "ScriptedCreature.h"
#include "Player.h"
#include "Creature.h"

enum GilneasCity2Data : uint32
{
    QUEST_THE_BATTLE_FOR_GILNEAS_CITY = 24904,
    NPC_GOREROT                       = 38331,
    NPC_BATTLE_CITY_COMPLETE_CREDIT   = 38854,
};

class npc_gorerot_38331 : public CreatureScript
{
public:
    npc_gorerot_38331() : CreatureScript("npc_gorerot_38331") { }

    struct npc_gorerot_38331AI : public ScriptedAI
    {
        explicit npc_gorerot_38331AI(Creature* creature) : ScriptedAI(creature) { }

        void JustDied(Unit* /*killer*/) override
        {
            std::list<Player*> players;
            me->GetPlayerListInGrid(players, 100.0f, true);
            for (Player* player : players)
            {
                if (player->GetQuestStatus(QUEST_THE_BATTLE_FOR_GILNEAS_CITY) == QUEST_STATUS_INCOMPLETE)
                    player->KilledMonsterCredit(NPC_BATTLE_CITY_COMPLETE_CREDIT, me->GetGUID());
            }
        }
    };

    CreatureAI* GetAI(Creature* creature) const override
    {
        return new npc_gorerot_38331AI(creature);
    }
};

void AddSC_zone_gilneas_city2()
{
    new npc_gorerot_38331();
}
