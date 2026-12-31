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

#include "Containers.h"
#include "CreatureAI.h"
#include "InstanceScript.h"
#include "ScriptMgr.h"
#include "ScriptedCreature.h"
#include "temple_of_sethraliss.h"

enum AvatarOfSethralissSpells
{
    SPELL_TAINT             = 267759,
    SPELL_TAINTED           = 267944,
    SPELL_LIFE_FORCE        = 274149,
    SPELL_HEART_ATTACK      = 279007,
    SPELL_SNAKE_CHARM       = 268008,
    SPELL_CHAIN_LIGHTNING   = 268061,
    SPELL_RAIN_OF_TOADS     = 269688,
    SPELL_PLAGUE            = 269686
};

enum AvatarOfSethralissTexts
{
    SAY_RESTORE_ME          = 0,
    SAY_NO_LONGER_TAINTED   = 1,
    SAY_DOMINION            = 2,
    SAY_JOINS_YOU           = 3,
    SAY_STORM_BROKEN        = 4
};

enum AvatarOfSethralissEvents
{
    EVENT_HEART_GUARDIAN    = 1,
    EVENT_TWISTED_HEXXER,
    EVENT_PLAGUE_DOCTOR
};

static Position const HeartGuardianSpawns[] =
{
    { 4026.0f,   3574.7f,  2.5f   },
    { 4015.4f,   3591.4f,  2.5f   },
    { 4068.6f,   3611.8f, -28.7f  },
    { 4121.1f,   3642.9f, -45.8f  }
};

static Position const TwistedHexxerSpawns[] =
{
    { 4060.9f,   3609.3f, -28.5f  },
    { 4116.3f,   3642.1f, -45.5f  },
    { 4142.1f,   3678.3f, -43.0f  },
    { 4156.8f,   3653.7f, -43.0f  }
};

// 133392 - Avatar of Sethraliss
struct npc_avatar_of_sethraliss : public ScriptedAI
{
    npc_avatar_of_sethraliss(Creature* creature) : ScriptedAI(creature), _started(false), _restored(false), _nextWavePct(25) { }

    void JustAppeared() override
    {
        _started = false;
        _restored = false;
        _nextWavePct = 25;
        _events.Reset();

        if (me->IsFullHealth())
            me->SetHealth(me->CountPctFromMaxHealth(1));
    }

    void StartEncounter()
    {
        _started = true;
        Talk(SAY_RESTORE_ME);
        if (InstanceScript* instance = me->GetInstanceScript())
            instance->SetBossState(DATA_AVATAR_OF_SETHRALISS, IN_PROGRESS);
    }

    void SpawnWave()
    {
        Position const& guardianPos = Trinity::Containers::SelectRandomContainerElement(HeartGuardianSpawns);
        me->SummonCreature(NPC_HEART_GUARDIAN, guardianPos, TEMPSUMMON_CORPSE_DESPAWN, 2min);

        Position const& hexxerPos = Trinity::Containers::SelectRandomContainerElement(TwistedHexxerSpawns);
        me->SummonCreature(NPC_TWISTED_HEXXER, hexxerPos, TEMPSUMMON_CORPSE_DESPAWN, 2min);
    }

    void UpdateAI(uint32 diff) override
    {
        if (_restored)
            return;

        if (!_started)
        {
            if (me->SelectNearestPlayer(60.0f))
                StartEncounter();
            return;
        }

        uint32 pct = me->GetHealthPct();
        if (pct >= _nextWavePct)
        {
            SpawnWave();
            if (_nextWavePct == 25)
                _events.ScheduleEvent(EVENT_PLAGUE_DOCTOR, 3s);
            _nextWavePct += 25;
        }

        _events.Update(diff);
        while (uint32 eventId = _events.ExecuteEvent())
        {
            if (eventId == EVENT_PLAGUE_DOCTOR)
            {
                if (Creature* doctor = me->FindNearestCreature(NPC_PLAGUE_DOCTOR, 100.0f, true))
                    doctor->CastSpell(me, SPELL_RAIN_OF_TOADS, false);
            }
        }

        if (me->IsFullHealth())
        {
            _restored = true;
            Talk(SAY_DOMINION);
            Talk(SAY_STORM_BROKEN);
            if (InstanceScript* instance = me->GetInstanceScript())
                instance->SetBossState(DATA_AVATAR_OF_SETHRALISS, DONE);
        }
    }

private:
    bool _started;
    bool _restored;
    uint32 _nextWavePct;
    EventMap _events;
};

// 139946 - Heart Guardian
struct npc_heart_guardian : public ScriptedAI
{
    explicit npc_heart_guardian(Creature* creature) : ScriptedAI(creature) { }

    void JustEngagedWith(Unit* /*who*/) override
    {
        _events.ScheduleEvent(1, 5s);
    }

    void JustDied(Unit* /*killer*/) override
    {
        me->SummonCreature(NPC_ENERGY_FRAGMENT, me->GetPosition(), TEMPSUMMON_TIMED_DESPAWN, 30s);
    }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;

        _events.Update(diff);
        if (me->HasUnitState(UNIT_STATE_CASTING))
            return;

        while (uint32 eventId = _events.ExecuteEvent())
        {
            if (eventId == 1)
            {
                DoCastVictim(SPELL_HEART_ATTACK);
                _events.ScheduleEvent(1, 10s);
            }
        }

        me->DoMeleeAttackIfReady();
    }

private:
    EventMap _events;
};

// 142929 - Energy Fragment
struct npc_energy_fragment : public ScriptedAI
{
    explicit npc_energy_fragment(Creature* creature) : ScriptedAI(creature) { }

    void UpdateAI(uint32 /*diff*/) override
    {
        if (!me->SelectNearestPlayer(3.0f))
            return;

        if (Creature* avatar = me->FindNearestCreature(BOSS_AVATAR_OF_SETHRALISS, 100.0f, true))
            me->CastSpell(avatar, SPELL_LIFE_FORCE, true);

        me->DespawnOrUnsummon(1s);
    }
};

// 136250 - Twisted Hexxer
struct npc_twisted_hexxer : public ScriptedAI
{
    explicit npc_twisted_hexxer(Creature* creature) : ScriptedAI(creature) { }

    void JustEngagedWith(Unit* /*who*/) override
    {
        _events.ScheduleEvent(1, 4s);
    }

    void UpdateAI(uint32 diff) override
    {
        _events.Update(diff);
        if (me->HasUnitState(UNIT_STATE_CASTING))
            return;

        while (uint32 eventId = _events.ExecuteEvent())
        {
            if (eventId == 1)
            {
                if (Creature* avatar = me->FindNearestCreature(BOSS_AVATAR_OF_SETHRALISS, 100.0f, true))
                    DoCast(avatar, SPELL_TAINT);
                _events.ScheduleEvent(1, 12s);
            }
        }

        if (!UpdateVictim())
            return;

        me->DoMeleeAttackIfReady();
    }

private:
    EventMap _events;
};

// 139949 - Plague Doctor
struct npc_plague_doctor : public ScriptedAI
{
    explicit npc_plague_doctor(Creature* creature) : ScriptedAI(creature) { }

    void JustEngagedWith(Unit* /*who*/) override
    {
        _events.ScheduleEvent(1, 3s);
        _events.ScheduleEvent(2, 6s);
        _events.ScheduleEvent(3, 8s);
    }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;

        _events.Update(diff);
        if (me->HasUnitState(UNIT_STATE_CASTING))
            return;

        while (uint32 eventId = _events.ExecuteEvent())
        {
            switch (eventId)
            {
                case 1:
                    if (Unit* target = SelectTarget(SelectTargetMethod::Random, 0, 100.0f, true))
                        DoCast(target, SPELL_SNAKE_CHARM);
                    _events.ScheduleEvent(1, 15s);
                    break;
                case 2:
                    DoCastVictim(SPELL_CHAIN_LIGHTNING);
                    _events.ScheduleEvent(2, 8s);
                    break;
                case 3:
                    DoCastSelf(SPELL_RAIN_OF_TOADS);
                    _events.ScheduleEvent(3, 20s);
                    break;
                default:
                    break;
            }
        }

        me->DoMeleeAttackIfReady();
    }

private:
    EventMap _events;
};

// 137233, 146695, 146697-146700 - Plague Toad
struct npc_plague_toad : public ScriptedAI
{
    explicit npc_plague_toad(Creature* creature) : ScriptedAI(creature) { }

    void JustEngagedWith(Unit* /*who*/) override
    {
        _events.ScheduleEvent(1, 2s);
    }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;

        _events.Update(diff);
        if (me->HasUnitState(UNIT_STATE_CASTING))
            return;

        while (uint32 eventId = _events.ExecuteEvent())
        {
            if (eventId == 1)
            {
                if (Unit* target = SelectTarget(SelectTargetMethod::Random, 0, 40.0f, true))
                    DoCast(target, SPELL_PLAGUE);
                _events.ScheduleEvent(1, 5s);
            }
        }

        me->DoMeleeAttackIfReady();
    }

private:
    EventMap _events;
};

void AddSC_boss_avatar_of_sethraliss()
{
    RegisterTempleOfSethralissCreatureAI(npc_avatar_of_sethraliss);
    RegisterTempleOfSethralissCreatureAI(npc_heart_guardian);
    RegisterTempleOfSethralissCreatureAI(npc_energy_fragment);
    RegisterTempleOfSethralissCreatureAI(npc_twisted_hexxer);
    RegisterTempleOfSethralissCreatureAI(npc_plague_doctor);
    RegisterTempleOfSethralissCreatureAI(npc_plague_toad);
}
