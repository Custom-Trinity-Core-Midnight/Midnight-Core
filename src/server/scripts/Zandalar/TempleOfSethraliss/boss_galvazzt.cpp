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

#include "InstanceScript.h"
#include "ScriptMgr.h"
#include "ScriptedCreature.h"
#include "temple_of_sethraliss.h"

enum GalvazztSpells
{
    SPELL_ENERGIZE          = 265973,
    SPELL_GALVANIZED        = 266923,
    SPELL_CONSUME_CHARGE    = 266512,
    SPELL_CAPACITANCE       = 266511,
    SPELL_INDUCTION         = 265974,
    SPELL_ENERGIZING        = 280751,
    SPELL_LIGHTNING_SPIRE   = 265977
};

enum GalvazztEvents
{
    EVENT_ENERGIZE = 1,
    EVENT_INDUCTION,
    EVENT_CAPACITANCE,
    EVENT_CONSUME_CHARGE,
    EVENT_GALVANIZED,
    EVENT_ENERGIZING,
    EVENT_LIGHTNING_SPIRE
};

// 133389 - Galvazzt
struct boss_galvazzt : public BossAI
{
    boss_galvazzt(Creature* creature) : BossAI(creature, DATA_GALVAZZT) { }

    void JustEngagedWith(Unit* who) override
    {
        BossAI::JustEngagedWith(who);

        events.ScheduleEvent(EVENT_ENERGIZE, 5s);
        events.ScheduleEvent(EVENT_INDUCTION, 10s);
        events.ScheduleEvent(EVENT_CAPACITANCE, 15s);
        events.ScheduleEvent(EVENT_CONSUME_CHARGE, 20s);
        events.ScheduleEvent(EVENT_GALVANIZED, 25s);
        events.ScheduleEvent(EVENT_ENERGIZING, 30s);
        events.ScheduleEvent(EVENT_LIGHTNING_SPIRE, 8s);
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
                case EVENT_ENERGIZE:
                    DoCastSelf(SPELL_ENERGIZE);
                    events.ScheduleEvent(EVENT_ENERGIZE, 12s);
                    break;
                case EVENT_INDUCTION:
                    DoCastSelf(SPELL_INDUCTION);
                    events.ScheduleEvent(EVENT_INDUCTION, 16s);
                    break;
                case EVENT_CAPACITANCE:
                    DoCastSelf(SPELL_CAPACITANCE);
                    events.ScheduleEvent(EVENT_CAPACITANCE, 20s);
                    break;
                case EVENT_CONSUME_CHARGE:
                    DoCastSelf(SPELL_CONSUME_CHARGE);
                    events.ScheduleEvent(EVENT_CONSUME_CHARGE, 22s);
                    break;
                case EVENT_GALVANIZED:
                    DoCastSelf(SPELL_GALVANIZED);
                    events.ScheduleEvent(EVENT_GALVANIZED, 28s);
                    break;
                case EVENT_ENERGIZING:
                    DoCastSelf(SPELL_ENERGIZING);
                    events.ScheduleEvent(EVENT_ENERGIZING, 30s);
                    break;
                case EVENT_LIGHTNING_SPIRE:
                    DoCastSelf(SPELL_LIGHTNING_SPIRE);
                    events.ScheduleEvent(EVENT_LIGHTNING_SPIRE, 20s);
                    break;
                default:
                    break;
            }
        }

        me->DoMeleeAttackIfReady();
    }
};

void AddSC_boss_galvazzt()
{
    RegisterTempleOfSethralissCreatureAI(boss_galvazzt);
}
