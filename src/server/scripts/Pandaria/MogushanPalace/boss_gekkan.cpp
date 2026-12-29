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
 *
 * Ported from MagicStorm-Legion (AshamaneProject/Firestorm) to TrinityCore Midnight 12.x API.
 */

#include "Creature.h"
#include "EventMap.h"
#include "InstanceScript.h"
#include "ScriptedCreature.h"
#include "ScriptMgr.h"
#include "mogu_shan_palace.h"

#define TYPE_GET_ENTOURAGE 14

enum eSpells
{
    SPELL_RECKLESS_INSPIRATION = 118988,
    SPELL_SHANK                = 118963,
    SPELL_IRON_PROTECTOR       = 118958,
    SPELL_CLEANSING_FLAME      = 118940,
    SPELL_FIRE_BOLT            = 118936,
    SPELL_HEX_OF_LETHARGY      = 118903,
    SPELL_DARK_BOLT            = 118917
};

enum eActions
{
    ACTION_ENTOURAGE_DIED
};

enum eEvents
{
    EVENT_RECKLESS_INSPIRATION
};

enum eTalks
{
    TALK_INTRO,
    TALK_KILLING,
    TALK_SPELL,
    TALK_AGGRO,
    TALK_DEATH
};

struct boss_gekkan : public BossAI
{
    boss_gekkan(Creature* creature) : BossAI(creature, DATA_GEKKAN) { }

    std::list<ObjectGuid> entourage;

    void JustEngagedWith(Unit* who) override
    {
        BossAI::JustEngagedWith(who);

        //Get the four adds.
        if (InstanceScript* instance = me->GetInstanceScript())
            for (int i = 0; i < 4; ++i)
                entourage.push_back(instance->GetGuidData(TYPE_GET_ENTOURAGE + i));
        events.ScheduleEvent(EVENT_RECKLESS_INSPIRATION, Milliseconds(3000));
        Talk(TALK_AGGRO);

        if (InstanceScript* instance = me->GetInstanceScript())
            instance->SetData(DATA_GEKKAN_ADDS, 1);
    }

    void JustDied(Unit* /*who*/) override
    {
        for (ObjectGuid guid : entourage)
        {
            Creature* c = me->GetMap()->GetCreature(guid);
            if (!c)
                continue;
            if (c->IsAlive())
                me->CastSpell(c, SPELL_RECKLESS_INSPIRATION, false);
        }
        Talk(TALK_DEATH);
    }

    void KilledUnit(Unit* /*killer*/) override
    {
        Talk(TALK_KILLING);
    }

    void DoAction(int32 action) override
    {
        switch (action)
        {
            case ACTION_ENTOURAGE_DIED:
            {
                //Delete the guid of the list if one dies.
                ObjectGuid dead_entourage = ObjectGuid::Empty;
                for (ObjectGuid guid : entourage)
                {
                    Creature* c = me->GetMap()->GetCreature(guid);
                    if (!c)
                        continue;
                    if (!c->IsAlive())
                    {
                        dead_entourage = guid;
                        break;
                    }
                }
                entourage.remove(dead_entourage);
                me->CastSpell(me, SPELL_RECKLESS_INSPIRATION, false);
                Talk(TALK_SPELL);
                break;
            }
            default:
                break;
        }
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
                case EVENT_RECKLESS_INSPIRATION:
                {
                    //Cast on a random entourage the inspiration.
                    if (!entourage.empty())
                    {
                        std::list<ObjectGuid>::iterator itr = entourage.begin();
                        std::advance(itr, urand(0, entourage.size() - 1));
                        ObjectGuid guid = *itr;
                        if (Creature* c = me->GetMap()->GetCreature(guid))
                        {
                            me->CastSpell(c, SPELL_RECKLESS_INSPIRATION, false);
                            Talk(TALK_SPELL);
                        }
                    }
                    events.ScheduleEvent(EVENT_RECKLESS_INSPIRATION, Milliseconds(5000));
                    break;
                }
                default:
                    break;
            }
        }

        me->DoMeleeAttackIfReady();
    }
};

struct mob_glintrok_skulker : public ScriptedAI
{
    mob_glintrok_skulker(Creature* creature) : ScriptedAI(creature) { }

    EventMap events;

    void JustEngagedWith(Unit* /*unit*/) override
    {
        events.ScheduleEvent(1, Milliseconds(2000));

        if (InstanceScript* instance = me->GetInstanceScript())
            instance->SetData(DATA_GEKKAN_ADDS, 1);
    }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;

        events.Update(diff);

        while (uint32 eventId = events.ExecuteEvent())
        {
            switch (eventId)
            {
            case 1:
                me->CastSpell(me->GetVictim(), SPELL_SHANK, false);
                events.ScheduleEvent(1, Milliseconds(7000));
                break;
            default:
                break;
            }
        }

        me->DoMeleeAttackIfReady();
    }
};

struct mob_glintrok_ironhide : public ScriptedAI
{
    mob_glintrok_ironhide(Creature* creature) : ScriptedAI(creature) { }

    EventMap events;

    void JustEngagedWith(Unit* /*unit*/) override
    {
        events.ScheduleEvent(1, Milliseconds(2000));

        if (InstanceScript* instance = me->GetInstanceScript())
            instance->SetData(DATA_GEKKAN_ADDS, 1);
    }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;

        events.Update(diff);

        while (uint32 eventId = events.ExecuteEvent())
        {
            switch (eventId)
            {
            case 1:
                me->CastSpell(me, SPELL_IRON_PROTECTOR, false);
                events.ScheduleEvent(1, Milliseconds(15000));
                break;
            default:
                break;
            }
        }

        me->DoMeleeAttackIfReady();
    }
};

struct mob_glintrok_oracle : public ScriptedAI
{
    mob_glintrok_oracle(Creature* creature) : ScriptedAI(creature) { }

    EventMap events;

    void JustEngagedWith(Unit* /*unit*/) override
    {
        events.ScheduleEvent(1, Milliseconds(2000));
        events.ScheduleEvent(2, Milliseconds(4000));

        if (InstanceScript* instance = me->GetInstanceScript())
            instance->SetData(DATA_GEKKAN_ADDS, 1);
    }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;

        events.Update(diff);

        while (uint32 eventId = events.ExecuteEvent())
        {
            switch (eventId)
            {
            case 1:
                me->CastSpell(me, SPELL_CLEANSING_FLAME, false);
                events.ScheduleEvent(1, Milliseconds(25000));
                break;
            case 2:
                me->CastSpell(me->GetVictim(), SPELL_FIRE_BOLT, false);
                events.ScheduleEvent(2, Milliseconds(7000));
                break;
            default:
                break;
            }
        }

        me->DoMeleeAttackIfReady();
    }
};

struct mob_glintrok_hexxer : public ScriptedAI
{
    mob_glintrok_hexxer(Creature* creature) : ScriptedAI(creature) { }

    EventMap events;

    void JustEngagedWith(Unit* /*unit*/) override
    {
        events.ScheduleEvent(1, Milliseconds(2000));
        events.ScheduleEvent(2, Milliseconds(4000));

        if (InstanceScript* instance = me->GetInstanceScript())
            instance->SetData(DATA_GEKKAN_ADDS, 1);
    }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;

        events.Update(diff);

        while (uint32 eventId = events.ExecuteEvent())
        {
            switch (eventId)
            {
            case 1:
                me->CastSpell(me->GetVictim(), SPELL_HEX_OF_LETHARGY, false);
                events.ScheduleEvent(1, Milliseconds(20000));
                break;
            case 2:
                me->CastSpell(me->GetVictim(), SPELL_DARK_BOLT, false);
                events.ScheduleEvent(2, Milliseconds(5000));
                break;
            default:
                break;
            }
        }

        me->DoMeleeAttackIfReady();
    }
};

void AddSC_boss_gekkan()
{
    RegisterMogushanPalaceCreatureAI(boss_gekkan);
    RegisterMogushanPalaceCreatureAI(mob_glintrok_hexxer);
    RegisterMogushanPalaceCreatureAI(mob_glintrok_skulker);
    RegisterMogushanPalaceCreatureAI(mob_glintrok_oracle);
    RegisterMogushanPalaceCreatureAI(mob_glintrok_ironhide);
}
