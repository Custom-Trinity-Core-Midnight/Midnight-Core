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
#include "ObjectAccessor.h"
#include "ScriptMgr.h"
#include "ScriptedCreature.h"
#include "SpellScript.h"
#include "temple_of_sethraliss.h"

enum BazaarOfWatchfulEyesSpells
{
    SPELL_ORB                   = 265315, // Take hold of the orb
    SPELL_STRIP                 = 267633, // swats the orb out of the target's hands
    SPELL_RECLAIMED_ORB         = 265755, // one of the Sethrak fanatics has stolen the orb back
    SPELL_SIPHON_ENERGY         = 274095, // siphons the energy of the loa
    SPELL_ACTIVATE              = 267589,
    SPELL_SPAWN                 = 267584
};

enum BazaarOfWatchfulEyesCreatures
{
    NPC_EYE_OF_SETHRALISS_1     = 135336,
    NPC_EYE_OF_SETHRALISS_2     = 136154,
    NPC_EYE_OF_SETHRALISS_3     = 139163,
    NPC_ORB_WATCHER             = 135007,
    NPC_FAITHLESS_CONSORT       = 135971
};

enum BazaarOfWatchfulEyesEvents
{
    EVENT_STRIP = 1,
    EVENT_RECLAIM
};

enum BazaarOfWatchfulEyesTexts
{
    SAY_ORB_STRIPPED = 0
};

// 135336, 136154, 139163 - Eye of Sethraliss
struct npc_eye_of_sethraliss : public ScriptedAI
{
    explicit npc_eye_of_sethraliss(Creature* creature) : ScriptedAI(creature), _energized(false), _siphonStacks(0), _channelTimer(0) { }

    static constexpr uint32 SIPHON_STACKS_TO_ENERGIZE = 5;
    static constexpr uint32 SIPHON_INTERVAL = 3000;

    void OnSpellClick(Unit* clicker, bool spellClickHandled) override
    {
        if (!spellClickHandled || _energized)
            return;

        if (!_channeler.IsEmpty())
            return;

        _channeler = clicker->GetGUID();
        _channelTimer = 0;
        _siphonStacks = 0;
        DoCastSelf(SPELL_SIPHON_ENERGY);
    }

    void AddSiphonStack()
    {
        if (_energized)
            return;

        ++_siphonStacks;
        if (_siphonStacks >= SIPHON_STACKS_TO_ENERGIZE)
            Energize();
    }

    void Energize()
    {
        _energized = true;
        _channeler.Clear();
        _siphonStacks = 0;
        DoCastSelf(SPELL_ACTIVATE);
        DoCastSelf(SPELL_SPAWN);

        if (InstanceScript* instance = me->GetInstanceScript())
            instance->SetData(DATA_BAZAAR_EYES_ENERGIZED, 1);
    }

    void UpdateAI(uint32 diff) override
    {
        if (_energized || _channeler.IsEmpty())
            return;

        Unit* channeler = ObjectAccessor::GetUnit(*me, _channeler);
        if (!channeler || !channeler->IsAlive() || !me->IsWithinDist(channeler, 40.0f, false))
        {
            _channeler.Clear();
            _siphonStacks = 0;
            _channelTimer = 0;
            return;
        }

        _channelTimer += diff;
        if (_channelTimer >= SIPHON_INTERVAL)
        {
            _channelTimer = 0;
            DoCastSelf(SPELL_SIPHON_ENERGY);
        }
    }

private:
    ObjectGuid _channeler;
    bool _energized;
    uint32 _siphonStacks;
    uint32 _channelTimer;
};

// 135007 - Orb Watcher
struct npc_orb_watcher : public ScriptedAI
{
    explicit npc_orb_watcher(Creature* creature) : ScriptedAI(creature) { }

    void JustEngagedWith(Unit* /*who*/) override
    {
        _events.ScheduleEvent(EVENT_STRIP, 3s);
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
            if (eventId == EVENT_STRIP)
            {
                if (Unit* target = SelectTarget(SelectTargetMethod::Random, 0, 30.0f, true, true, SPELL_ORB))
                {
                    DoCast(target, SPELL_STRIP);
                    Talk(SAY_ORB_STRIPPED);
                }
                _events.ScheduleEvent(EVENT_STRIP, 8s);
            }
        }

        me->DoMeleeAttackIfReady();
    }

private:
    EventMap _events;
};

// 135971 - Faithless Consort
struct npc_faithless_consort : public ScriptedAI
{
    explicit npc_faithless_consort(Creature* creature) : ScriptedAI(creature) { }

    void JustEngagedWith(Unit* /*who*/) override
    {
        _events.ScheduleEvent(EVENT_RECLAIM, 5s);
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
            if (eventId == EVENT_RECLAIM)
            {
                if (Unit* target = SelectTarget(SelectTargetMethod::Random, 0, 25.0f, true, true, SPELL_ORB))
                    DoCast(target, SPELL_RECLAIMED_ORB);
                _events.ScheduleEvent(EVENT_RECLAIM, 10s);
            }
        }

        me->DoMeleeAttackIfReady();
    }

private:
    EventMap _events;
};

// 267633 - Strip
class spell_strip : public SpellScript
{
    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ SPELL_ORB });
    }

    void HandleHit(SpellEffIndex /*effIndex*/)
    {
        if (Unit* target = GetHitUnit())
            target->RemoveAurasDueToSpell(SPELL_ORB);
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(spell_strip::HandleHit, EFFECT_0, SPELL_EFFECT_ANY);
    }
};

// 265755 - Reclaimed Orb
class spell_reclaimed_orb : public SpellScript
{
    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ SPELL_ORB });
    }

    void HandleHit(SpellEffIndex /*effIndex*/)
    {
        if (Unit* target = GetHitUnit())
            target->RemoveAurasDueToSpell(SPELL_ORB);
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(spell_reclaimed_orb::HandleHit, EFFECT_0, SPELL_EFFECT_ANY);
    }
};

// 274095 - Siphon Energy
class spell_siphon_energy : public SpellScript
{
    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ SPELL_SIPHON_ENERGY });
    }

    void HandleHit(SpellEffIndex /*effIndex*/)
    {
        Unit* caster = GetCaster();
        if (!caster)
            return;

        if (Creature* creature = caster->ToCreature())
            if (npc_eye_of_sethraliss* eyeAI = dynamic_cast<npc_eye_of_sethraliss*>(creature->AI()))
                eyeAI->AddSiphonStack();
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(spell_siphon_energy::HandleHit, EFFECT_0, SPELL_EFFECT_ANY);
    }
};

void AddSC_bazaar_of_watchful_eyes()
{
    RegisterTempleOfSethralissCreatureAI(npc_eye_of_sethraliss);
    RegisterTempleOfSethralissCreatureAI(npc_orb_watcher);
    RegisterTempleOfSethralissCreatureAI(npc_faithless_consort);

    RegisterSpellScript(spell_strip);
    RegisterSpellScript(spell_reclaimed_orb);
    RegisterSpellScript(spell_siphon_energy);
}
