// Gilneas Chapter 3: Endgame / Rut'theran Village
// Quest 26706 (Endgame): Lorna Crowley 43727 starts the airship pursuit event.
// Quest 14434 (Rut'theran Village): turn-in handled by DB relation to Admiral Nightwind 36616.
#include "ScriptMgr.h"
#include "ScriptedCreature.h"
#include "Player.h"
#include "Creature.h"

enum GilneasCity3Data : uint32
{
    QUEST_ENDGAME              = 26706,
    QUEST_RUTTHERAN            = 14434,
    NPC_LORNA_CROWLEY_43727    = 43727,
    SPELL_SUMMON_TOBIAS_72471  = 72471,
};

class npc_lorna_crowley_43727 : public CreatureScript
{
public:
    npc_lorna_crowley_43727() : CreatureScript("npc_lorna_crowley_43727") { }

    struct npc_lorna_crowley_43727AI : public ScriptedAI
    {
        explicit npc_lorna_crowley_43727AI(Creature* creature) : ScriptedAI(creature) { }

        void OnQuestAccept(Player* player, Quest const* quest) override
        {
            if (quest->GetQuestId() == QUEST_ENDGAME)
                player->CastSpell(player, SPELL_SUMMON_TOBIAS_72471, true);
        }
    };

    CreatureAI* GetAI(Creature* creature) const override
    {
        return new npc_lorna_crowley_43727AI(creature);
    }
};

void AddSC_zone_gilneas_city3()
{
    new npc_lorna_crowley_43727();
}
