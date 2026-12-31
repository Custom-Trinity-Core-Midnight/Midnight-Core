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

#include "Creature.h"
#include "InstanceScript.h"
#include "Optional.h"
#include "ScriptMgr.h"
#include "ScriptedCreature.h"
#include "temple_of_sethraliss.h"

enum MerekthaSpells
{
    SPELL_HADOTOXIN             = 263957,
    SPELL_NOXIOUS_BREATH        = 263912,
    SPELL_TOXIC_POOL            = 263922,
    SPELL_BLINDING_SAND         = 263914,
    SPELL_A_KNOT_OF_SNAKES      = 263958,
    SPELL_BURROW                = 264172,
    SPELL_BURROW_AOE            = 267574,
    SPELL_HATCH                 = 264239
};

enum MerekthaEvents
{
    EVENT_HADOTOXIN = 1,
    EVENT_NOXIOUS_BREATH,
    EVENT_BLINDING_SAND,
    EVENT_A_KNOT_OF_SNAKES,
    EVENT_HATCH_EGG,
    EVENT_BURROW,
    EVENT_BURROW_EMERGE
};

enum MerekthaTexts
{
    SAY_ANNOUNCE_BLINDING_SAND = 0
};

static constexpr uint32 MerekthaEggEntries[] =
{
    NPC_EGG_1, NPC_EGG_2, NPC_EGG_3, NPC_EGG_4, NPC_EGG_5, NPC_EGG_SOLID
};

// 133384 - Merektha
struct boss_merektha : public BossAI
{
    boss_merektha(Creature* creature) : BossAI(creature, DATA_MEREKTHA) { }

    void JustEngagedWith(Unit* who) override
    {
        BossAI::JustEngagedWith(who);

        events.ScheduleEvent(EVENT_HADOTOXIN, 8s);
        events.ScheduleEvent(EVENT_NOXIOUS_BREATH, 12s);
        events.ScheduleEvent(EVENT_BLINDING_SAND, 18s);
        events.ScheduleEvent(EVENT_A_KNOT_OF_SNAKES, 24s);
        events.ScheduleEvent(EVENT_HATCH_EGG, 6s);
        events.ScheduleEvent(EVENT_BURROW, 20s);
    }

    void HatchNearbyEgg()
    {
        for (uint32 eggEntry : MerekthaEggEntries)
        {
            if (Creature* egg = me->FindNearestCreature(eggEntry, 80.0f, true))
            {
                egg->CastSpell(egg, SPELL_HATCH, true);
                me->SummonCreature(NPC_POISONOUS_VIPER, egg->GetPosition(), TEMPSUMMON_CORPSE_DESPAWN, 1min);
                egg->DespawnOrUnsummon(2s);
                return;
            }
        }
    }

    void StartBurrow()
    {
        if (Unit* target = SelectTarget(SelectTargetMethod::Random, 0, 100.0f, true))
        {
            _burrowPos = target->GetPosition();
            DoCastSelf(SPELL_BURROW);
            events.ScheduleEvent(EVENT_BURROW_EMERGE, 2s);
        }
        else
            events.ScheduleEvent(EVENT_BURROW, 5s);
    }

    void BurrowEmerge()
    {
        if (_burrowPos)
            me->NearTeleportTo(_burrowPos->GetPositionX(), _burrowPos->GetPositionY(), _burrowPos->GetPositionZ(), _burrowPos->GetOrientation());

        DoCastAOE(SPELL_BURROW_AOE);
        _burrowPos.reset();
        events.ScheduleEvent(EVENT_BURROW, 25s);
    }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;

        events.Update(diff);

        if (me->HasUnitState(UNIT_STATE_CASTING))
            return;

        while (uint32 eventId = events.ExecuteEvent())
        {
            switch (eventId)
            {
                case EVENT_HADOTOXIN:
                    DoCastVictim(SPELL_HADOTOXIN);
                    events.ScheduleEvent(EVENT_HADOTOXIN, 12s);
                    break;
                case EVENT_NOXIOUS_BREATH:
                    DoCastSelf(SPELL_NOXIOUS_BREATH);
                    events.ScheduleEvent(EVENT_NOXIOUS_BREATH, 20s);
                    break;
                case EVENT_BLINDING_SAND:
                    Talk(SAY_ANNOUNCE_BLINDING_SAND);
                    DoCastSelf(SPELL_BLINDING_SAND);
                    events.ScheduleEvent(EVENT_BLINDING_SAND, 25s);
                    break;
                case EVENT_A_KNOT_OF_SNAKES:
                    if (Unit* target = SelectTarget(SelectTargetMethod::Random, 0, 100.0f, true))
                        DoCast(target, SPELL_A_KNOT_OF_SNAKES);
                    events.ScheduleEvent(EVENT_A_KNOT_OF_SNAKES, 30s);
                    break;
                case EVENT_HATCH_EGG:
                    HatchNearbyEgg();
                    events.ScheduleEvent(EVENT_HATCH_EGG, 10s);
                    break;
                case EVENT_BURROW:
                    StartBurrow();
                    break;
                case EVENT_BURROW_EMERGE:
                    BurrowEmerge();
                    break;
                default:
                    break;
            }
        }

        me->DoMeleeAttackIfReady();
    }

private:
    Optional<Position> _burrowPos;
};

void AddSC_boss_merektha()
{
    RegisterTempleOfSethralissCreatureAI(boss_merektha);
}
