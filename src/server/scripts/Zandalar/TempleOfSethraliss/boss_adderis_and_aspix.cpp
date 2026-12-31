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

#include "CreatureAI.h"
#include "InstanceScript.h"
#include "ScriptMgr.h"
#include "ScriptedCreature.h"
#include "temple_of_sethraliss.h"

enum AdderisAspixSpells
{
    SPELL_LIGHTNING_SHIELD          = 263246,
    SPELL_LIGHTNING_SHIELD_ALT      = 273411,
    SPELL_JOLT                      = 263318,
    SPELL_CONDUCTION                = 263371,
    SPELL_STATIC_SHOCK              = 263257,
    SPELL_GUST                      = 263775,
    SPELL_GALE_FORCE                = 263779,
    SPELL_GALE_FORCE_ALT            = 263778,
    SPELL_ARCING_BLADE              = 263234,
    SPELL_CYCLONE_STRIKE            = 263573,
    SPELL_CYCLONE_STRIKE_ALT        = 263309,
    SPELL_A_PEAL_OF_THUNDER         = 263365,
    SPELL_ARC_DASH                  = 263424,
    SPELL_ARC_DASH_ALT1             = 263425,
    SPELL_ARC_DASH_ALT2             = 274342
};

enum AdderisAspixEvents
{
    EVENT_JOLT = 1,
    EVENT_GUST,
    EVENT_CONDUCTION,
    EVENT_STATIC_SHOCK,
    EVENT_GALE_FORCE,
    EVENT_ARCING_BLADE,
    EVENT_CYCLONE_STRIKE,
    EVENT_A_PEAL_OF_THUNDER,
    EVENT_ARC_DASH
};

enum AdderisAspixTexts
{
    SAY_ASPIX_AGGRO     = 0,
    SAY_ASPIX_DEATH     = 1,
    SAY_ADDERIS_DEATH   = 2
};

// 133379 - Adderis, 133944 - Aspix
struct npc_adderis_and_aspix_ai : public ScriptedAI
{
    explicit npc_adderis_and_aspix_ai(Creature* creature) : ScriptedAI(creature) { }

    uint32 GetPartnerEntry() const
    {
        return me->GetEntry() == BOSS_ADDERIS ? BOSS_ASPIX : BOSS_ADDERIS;
    }

    Creature* GetPartner() const
    {
        return me->FindNearestCreature(GetPartnerEntry(), 200.0f, true);
    }

    bool IsShielded() const
    {
        return me->HasAura(SPELL_LIGHTNING_SHIELD) || me->HasAura(SPELL_LIGHTNING_SHIELD_ALT);
    }

    void JustEngagedWith(Unit* /*who*/) override
    {
        if (InstanceScript* instance = me->GetInstanceScript())
            if (instance->GetBossState(DATA_ADDERIS_ASPIX) != IN_PROGRESS)
                instance->SetBossState(DATA_ADDERIS_ASPIX, IN_PROGRESS);

        _events.Reset();

        if (me->GetEntry() == BOSS_ADDERIS)
        {
            _events.ScheduleEvent(EVENT_ARCING_BLADE, 6s);
            _events.ScheduleEvent(EVENT_CYCLONE_STRIKE, 12s);
            _events.ScheduleEvent(EVENT_A_PEAL_OF_THUNDER, 18s);
            _events.ScheduleEvent(EVENT_ARC_DASH, 24s);
        }
        else
        {
            Talk(SAY_ASPIX_AGGRO);
            _events.ScheduleEvent(EVENT_JOLT, 4s);
            _events.ScheduleEvent(EVENT_GUST, 9s);
            _events.ScheduleEvent(EVENT_CONDUCTION, 14s);
            _events.ScheduleEvent(EVENT_STATIC_SHOCK, 20s);
            _events.ScheduleEvent(EVENT_GALE_FORCE, 26s);
        }
    }

    void JustDied(Unit* /*killer*/) override
    {
        _events.Reset();

        if (me->GetEntry() == BOSS_ADDERIS)
            Talk(SAY_ADDERIS_DEATH);
        else
            Talk(SAY_ASPIX_DEATH);

        if (!GetPartner())
            if (InstanceScript* instance = me->GetInstanceScript())
                instance->SetBossState(DATA_ADDERIS_ASPIX, DONE);
    }

    void TransferShieldIfNeeded()
    {
        if (me->HealthAbovePct(40))
            return;

        if (!IsShielded())
            return;

        Creature* partner = GetPartner();
        if (!partner)
            return;

        me->RemoveAurasDueToSpell(SPELL_LIGHTNING_SHIELD);
        me->RemoveAurasDueToSpell(SPELL_LIGHTNING_SHIELD_ALT);
        partner->CastSpell(partner, SPELL_LIGHTNING_SHIELD, true);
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
                // Adderis
                case EVENT_ARCING_BLADE:
                    DoCastVictim(SPELL_ARCING_BLADE);
                    _events.ScheduleEvent(EVENT_ARCING_BLADE, 12s);
                    break;
                case EVENT_CYCLONE_STRIKE:
                    DoCastSelf(SPELL_CYCLONE_STRIKE);
                    _events.ScheduleEvent(EVENT_CYCLONE_STRIKE, 16s);
                    break;
                case EVENT_A_PEAL_OF_THUNDER:
                    DoCastSelf(SPELL_A_PEAL_OF_THUNDER);
                    _events.ScheduleEvent(EVENT_A_PEAL_OF_THUNDER, 20s);
                    break;
                case EVENT_ARC_DASH:
                    if (Unit* target = SelectTarget(SelectTargetMethod::Random, 0, 100.0f, true))
                        DoCast(target, SPELL_ARC_DASH);
                    _events.ScheduleEvent(EVENT_ARC_DASH, 25s);
                    break;
                // Aspix
                case EVENT_JOLT:
                    DoCastVictim(SPELL_JOLT);
                    _events.ScheduleEvent(EVENT_JOLT, 8s);
                    break;
                case EVENT_GUST:
                    DoCastVictim(SPELL_GUST);
                    _events.ScheduleEvent(EVENT_GUST, 15s);
                    break;
                case EVENT_CONDUCTION:
                    if (Unit* target = SelectTarget(SelectTargetMethod::Random, 0, 100.0f, true))
                        DoCast(target, SPELL_CONDUCTION);
                    _events.ScheduleEvent(EVENT_CONDUCTION, 20s);
                    break;
                case EVENT_STATIC_SHOCK:
                    DoCastSelf(SPELL_STATIC_SHOCK);
                    _events.ScheduleEvent(EVENT_STATIC_SHOCK, 30s);
                    break;
                case EVENT_GALE_FORCE:
                    if (Unit* target = SelectTarget(SelectTargetMethod::Random, 0, 100.0f, true))
                        DoCast(target, SPELL_GALE_FORCE);
                    _events.ScheduleEvent(EVENT_GALE_FORCE, 25s);
                    break;
                default:
                    break;
            }
        }

        TransferShieldIfNeeded();

        me->DoMeleeAttackIfReady();
    }

private:
    EventMap _events;
};

// 133379 - Adderis
struct boss_adderis : public npc_adderis_and_aspix_ai
{
    explicit boss_adderis(Creature* creature) : npc_adderis_and_aspix_ai(creature) { }
};

// 133944 - Aspix
struct boss_aspix : public npc_adderis_and_aspix_ai
{
    explicit boss_aspix(Creature* creature) : npc_adderis_and_aspix_ai(creature) { }

    void JustAppeared() override
    {
        DoCastSelf(SPELL_LIGHTNING_SHIELD);
    }

    void Reset() override
    {
        DoCastSelf(SPELL_LIGHTNING_SHIELD);
    }
};

void AddSC_boss_adderis_and_aspix()
{
    RegisterTempleOfSethralissCreatureAI(boss_adderis);
    RegisterTempleOfSethralissCreatureAI(boss_aspix);
}
