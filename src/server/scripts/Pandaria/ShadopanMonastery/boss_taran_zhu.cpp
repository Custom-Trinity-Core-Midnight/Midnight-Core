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

#include <cmath>
#include "Creature.h"
#include "EventMap.h"
#include "InstanceScript.h"
#include "ScriptedCreature.h"
#include "ScriptMgr.h"
#include "SpellAuras.h"
#include "SpellInfo.h"
#include "SpellScript.h"
#include "shadopan_monastery.h"

enum eSpells
{
    SPELL_CORRUPTED                 = 131530,

    SPELL_RISING_HATE               = 107356,
    SPELL_RING_OF_MALICE            = 131521,
    SPELL_SHA_BLAST                 = 114999,
    SPELL_SUMMON_GRIPPING_HATRED    = 115002,

    // Gripping Hatred
    SPELL_GRIP_OF_HATE              = 115010,
    SPELL_POOL_OF_SHADOWS           = 112929
};

enum eEvents
{
    EVENT_RISING_HATE               = 1,
    EVENT_RING_OF_MALICE            = 2,
    EVENT_SHA_BLAST                 = 3,
    EVENT_SUMMON_GRIPPING_HATRED    = 4,

    EVENT_GRIP_OF_HATE              = 5
};

struct boss_taran_zhu : public BossAI
{
    boss_taran_zhu(Creature* creature) : BossAI(creature, DATA_TARAN_ZHU), pInstance(creature->GetInstanceScript())
    {
        me->AddAura(SPELL_CORRUPTED, me);
    }

    InstanceScript* pInstance;

    void Reset() override
    {
        _Reset();

        events.ScheduleEvent(EVENT_RISING_HATE, Milliseconds(urand(25000, 35000)));
        events.ScheduleEvent(EVENT_RING_OF_MALICE, Milliseconds(urand(7500, 12500)));
        events.ScheduleEvent(EVENT_SHA_BLAST, Milliseconds(urand(2500, 5000)));
        events.ScheduleEvent(EVENT_SUMMON_GRIPPING_HATRED, Milliseconds(urand(10000, 15000)));
    }

    void JustReachedHome() override
    {
        BossAI::JustReachedHome();
        pInstance->SetBossState(DATA_TARAN_ZHU, FAIL);
        summons.DespawnAll();
    }

    void DamageDealt(Unit* target, uint32& damage, DamageEffectType /*damageType*/) override
    {
        if (Player* player = target->ToPlayer())
        {
            uint32 newPower = player->GetPower(POWER_ALTERNATE_POWER) + static_cast<uint32>(std::floor(damage / 1000.0f));
            player->SetPower(POWER_ALTERNATE_POWER, newPower > 100 ? 100 : newPower);
        }
    }

    void DamageTaken(Unit* /*attacker*/, uint32& damage, DamageEffectType /*damageType*/, SpellInfo const* /*spellInfo*/) override
    {
        if (damage >= me->GetHealth())
        {
            me->SetFaction(35);
            me->SetFullHealth();
            me->RemoveAurasDueToSpell(SPELL_CORRUPTED);
        }
    }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;

        events.Update(diff);

        switch (events.ExecuteEvent())
        {
            case EVENT_RISING_HATE:
                me->CastSpell(me, SPELL_RISING_HATE, false);
                events.ScheduleEvent(EVENT_RISING_HATE, Milliseconds(urand(10000, 15000)));
                break;
            case EVENT_RING_OF_MALICE:
                me->CastSpell(me, SPELL_RING_OF_MALICE, true);
                events.ScheduleEvent(EVENT_SHA_BLAST, Milliseconds(urand(2000, 4000)));
                events.ScheduleEvent(EVENT_RING_OF_MALICE, Milliseconds(urand(27500, 32500)));
                break;
            case EVENT_SHA_BLAST:
                if (!me->HasAura(SPELL_RING_OF_MALICE))
                    break;

                if (Unit* target = SelectTarget(SelectTargetMethod::MaxThreat, 0, 0.0f, true))
                    me->CastSpell(target, SPELL_SHA_BLAST, false);

                events.ScheduleEvent(EVENT_SHA_BLAST, Milliseconds(urand(2500, 5000)));
                break;
            case EVENT_SUMMON_GRIPPING_HATRED:
                me->CastSpell(me, SPELL_SUMMON_GRIPPING_HATRED, false);
                events.ScheduleEvent(EVENT_SUMMON_GRIPPING_HATRED, Milliseconds(urand(20000, 30000)));
                break;
            default:
                break;
        }

        me->DoMeleeAttackIfReady();
    }
};

struct npc_gripping_hatred : public ScriptedAI
{
    npc_gripping_hatred(Creature* creature) : ScriptedAI(creature) { }

    void Reset() override
    {
        me->SetReactState(REACT_PASSIVE);
        me->CastSpell(me, SPELL_POOL_OF_SHADOWS, true);
    }

    void UpdateAI(uint32 /*diff*/) override
    {
        if (!me->HasUnitState(UNIT_STATE_CASTING))
            me->CastSpell(me, SPELL_GRIP_OF_HATE, false);
    }
};

class spell_taran_zhu_hate : public AuraScript
{
    PrepareAuraScript(spell_taran_zhu_hate);

    void HandlePeriodic(AuraEffect const* /*aurEff*/)
    {
        if (Unit* target = GetTarget())
        {
            if (target->GetPower(POWER_ALTERNATE_POWER) >= 100)
            {
                if (!target->HasAura(SPELL_HAZE_OF_HATE))
                {
                    target->CastSpell(target, SPELL_HAZE_OF_HATE, true);
                    target->CastSpell(target, SPELL_HAZE_OF_HATE_VISUAL, true);
                }
            }
        }
    }

    void Register() override
    {
        OnEffectPeriodic += AuraEffectPeriodicFn(spell_taran_zhu_hate::HandlePeriodic, EFFECT_1, SPELL_AURA_PERIODIC_DUMMY);
    }
};

class spell_taran_zhu_meditation : public AuraScript
{
    PrepareAuraScript(spell_taran_zhu_meditation);

    void OnRemove(AuraEffect const*, AuraEffectHandleModes)
    {
        if (GetTargetApplication()->GetRemoveMode() == AURA_REMOVE_BY_EXPIRE)
            if (Unit* target = GetTarget())
            {
                target->SetPower(POWER_ALTERNATE_POWER, 0);
                target->RemoveAurasDueToSpell(SPELL_HAZE_OF_HATE);
                target->RemoveAurasDueToSpell(SPELL_HAZE_OF_HATE_VISUAL);
            }
    }

    void Register() override
    {
        OnEffectRemove += AuraEffectRemoveFn(spell_taran_zhu_meditation::OnRemove, EFFECT_0, SPELL_AURA_MOD_STUN, AURA_EFFECT_HANDLE_REAL);
    }
};

class spell_taran_zhu_grip_of_hate : public SpellScript
{
    PrepareSpellScript(spell_taran_zhu_grip_of_hate);

    void HandleScriptEffect(SpellEffIndex effIndex)
    {
        if (Unit* caster = GetCaster())
            if (Unit* target = GetHitUnit())
                target->CastSpell(caster, uint32(GetSpellInfo()->GetEffect(effIndex).BasePoints), true);
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(spell_taran_zhu_grip_of_hate::HandleScriptEffect, EFFECT_0, SPELL_EFFECT_SCRIPT_EFFECT);
    }
};

void AddSC_boss_taran_zhu()
{
    RegisterShadopanMonasteryCreatureAI(boss_taran_zhu);
    RegisterShadopanMonasteryCreatureAI(npc_gripping_hatred);
    RegisterSpellScript(spell_taran_zhu_hate);
    RegisterSpellScript(spell_taran_zhu_meditation);
    RegisterSpellScript(spell_taran_zhu_grip_of_hate);
}
