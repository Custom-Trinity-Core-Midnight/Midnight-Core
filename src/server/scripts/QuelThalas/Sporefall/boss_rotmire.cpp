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
#include "EventMap.h"
#include "InstanceScript.h"
#include "Map.h"
#include "MotionMaster.h"
#include "ObjectAccessor.h"
#include "ObjectGuid.h"
#include "ScriptMgr.h"
#include "ScriptedCreature.h"
#include "Spell.h"
#include "SpellAuras.h"
#include "SpellInfo.h"
#include "SpellScript.h"
#include "sporefall.h"

#include <vector>

namespace Scripts::QuelThalas::Sporefall::Rotmire
{
    namespace Spells
    {
        static constexpr uint32 PutridFist              = 1221781;
        static constexpr uint32 AwakenFungi             = 1221622;
        static constexpr uint32 FungalBloom             = 1221637;
        static constexpr uint32 BurstingPustules        = 1221787;
        static constexpr uint32 RottingPustules         = 1222176;
        static constexpr uint32 FesteringVines          = 1222088;
        static constexpr uint32 FesteringVinesBurst     = 1222122;
        static constexpr uint32 WrithingVines           = 1222129;
        static constexpr uint32 FungalFrenzy            = 1221644;
        static constexpr uint32 CrossFertilization      = 1222684;
        static constexpr uint32 BurstingShroomExplosion = 1221965;
        static constexpr uint32 BurstingDoomShroom      = 1222495;
        static constexpr uint32 PoisonBurst             = 1221714;
        static constexpr uint32 Blightshot              = 1221717;
    }

    namespace Events
    {
        static constexpr uint32 EnergyTick       = 1;
        static constexpr uint32 PutridFist       = 2;
        static constexpr uint32 AwakenFungi      = 3;
        static constexpr uint32 SpawnAdds        = 4;
        static constexpr uint32 FesteringVines   = 5;
        static constexpr uint32 BurstingPustules = 6;
        static constexpr uint32 BloomResolve     = 7;
        static constexpr uint32 CheckAdds        = 8;
    }

    namespace Phases
    {
        static constexpr uint8 AddPhase        = 1;
        static constexpr uint8 FungalBloomPhase = 2;
    }

    struct CorpseInfo
    {
        Position pos;
        uint32 entry;
    };

    // 254176 - Rotmire
    struct boss_rotmire : public BossAI
    {
        boss_rotmire(Creature* creature) : BossAI(creature, DATA_ROTMIR), _phase(Phases::AddPhase) { }

        void Reset() override
        {
            _Reset();
            _phase = Phases::AddPhase;
            _corpses.clear();
            _knownAdds.clear();

            me->SetPowerType(POWER_ENERGY);
            me->SetMaxPower(POWER_ENERGY, 100);
            me->SetPower(POWER_ENERGY, 0);
        }

        void JustEngagedWith(Unit* who) override
        {
            BossAI::JustEngagedWith(who);
            instance->SendEncounterUnit(ENCOUNTER_FRAME_ENGAGE, me, 1);
            ScheduleAddPhase();
        }

        void JustDied(Unit* /*killer*/) override
        {
            _JustDied();
            instance->SendEncounterUnit(ENCOUNTER_FRAME_DISENGAGE, me);
            summons.DespawnAll();
        }

        void EnterEvadeMode(EvadeReason why) override
        {
            instance->SendEncounterUnit(ENCOUNTER_FRAME_DISENGAGE, me);
            summons.DespawnAll();
            _corpses.clear();
            _knownAdds.clear();
            _EnterEvadeMode(why);
            _DespawnAtEvade();
        }

        void JustSummoned(Creature* summon) override
        {
            BossAI::JustSummoned(summon);

            if (summon->GetEntry() == NPC_SHROOMLING || summon->GetEntry() == NPC_SPORECAP || summon->GetEntry() == NPC_FUNGLING)
                _knownAdds.push_back(summon->GetGUID());
        }

        void ScheduleAddPhase()
        {
            _phase = Phases::AddPhase;
            events.Reset();
            events.ScheduleEvent(Events::EnergyTick, 1s);
            events.ScheduleEvent(Events::PutridFist, 8s);
            events.ScheduleEvent(Events::AwakenFungi, 10s);
            events.ScheduleEvent(Events::FesteringVines, 18s);
            events.ScheduleEvent(Events::BurstingPustules, 2s);
            events.ScheduleEvent(Events::CheckAdds, 1s);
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
                    case Events::EnergyTick:
                    {
                        if (_phase != Phases::AddPhase)
                            break;

                        int32 power = me->GetPower(POWER_ENERGY);
                        if (power < 100)
                            me->SetPower(POWER_ENERGY, power + 2);

                        if (me->GetPower(POWER_ENERGY) >= 100)
                            BeginFungalBloom();
                        else
                            events.Repeat(1s);
                        break;
                    }
                    case Events::PutridFist:
                    {
                        if (Unit* victim = me->GetVictim())
                            DoCast(victim, Spells::PutridFist, TRIGGERED_IGNORE_CAST_IN_PROGRESS | TRIGGERED_DONT_REPORT_CAST_ERROR);
                        events.Repeat(15s);
                        break;
                    }
                    case Events::AwakenFungi:
                    {
                        DoCastSelf(Spells::AwakenFungi, TRIGGERED_IGNORE_CAST_IN_PROGRESS | TRIGGERED_DONT_REPORT_CAST_ERROR);
                        events.ScheduleEvent(Events::SpawnAdds, 8s);
                        events.Repeat(22s);
                        break;
                    }
                    case Events::SpawnAdds:
                    {
                        SpawnAddWaves();
                        break;
                    }
                    case Events::FesteringVines:
                    {
                        if (Unit* target = SelectTarget(SelectTargetMethod::Random, 0))
                            DoCast(target, Spells::FesteringVines, TRIGGERED_IGNORE_CAST_IN_PROGRESS | TRIGGERED_DONT_REPORT_CAST_ERROR);
                        events.Repeat(16s);
                        break;
                    }
                    case Events::BurstingPustules:
                    {
                        DoCastSelf(Spells::BurstingPustules, TRIGGERED_IGNORE_CAST_IN_PROGRESS | TRIGGERED_DONT_REPORT_CAST_ERROR);
                        events.Repeat(30s);
                        break;
                    }
                    case Events::CheckAdds:
                    {
                        ProcessDeadAdds();
                        events.Repeat(1s);
                        break;
                    }
                    case Events::BloomResolve:
                    {
                        ResolveFungalBloom();
                        break;
                    }
                    default:
                        break;
                }
            }

            me->DoMeleeAttackIfReady();
        }

    private:
        void BeginFungalBloom()
        {
            _phase = Phases::FungalBloomPhase;

            events.CancelEvent(Events::EnergyTick);
            events.CancelEvent(Events::AwakenFungi);
            events.CancelEvent(Events::SpawnAdds);
            events.CancelEvent(Events::FesteringVines);
            events.CancelEvent(Events::BurstingPustules);

            DoCastSelf(Spells::FungalBloom, TRIGGERED_IGNORE_CAST_IN_PROGRESS | TRIGGERED_DONT_REPORT_CAST_ERROR);
            events.ScheduleEvent(Events::BloomResolve, 6s);
            events.ScheduleEvent(Events::CheckAdds, 1s);
        }

        void ResolveFungalBloom()
        {
            ProcessDeadAdds();

            for (ObjectGuid const& guid : _knownAdds)
            {
                if (Creature* add = ObjectAccessor::GetCreature(*me, guid))
                {
                    if (add->IsAlive())
                    {
                        add->CastSpell(add, Spells::FungalFrenzy, true);
                        add->SetHealth(add->GetMaxHealth());
                    }
                }
            }

            for (CorpseInfo const& corpse : _corpses)
                me->SummonCreature(NPC_BURSTING_SHROOM, corpse.pos, TEMPSUMMON_TIMED_DESPAWN_OUT_OF_COMBAT, 30s);

            _corpses.clear();
            _knownAdds.clear();

            me->SetPower(POWER_ENERGY, 0);
            ScheduleAddPhase();
        }

        void SpawnAddWaves()
        {
            uint32 const shroomlings = 3;
            for (uint32 i = 0; i < shroomlings; ++i)
            {
                if (Unit* target = SelectTarget(SelectTargetMethod::Random, 0))
                    me->SummonCreature(NPC_SHROOMLING, target->GetPosition(), TEMPSUMMON_TIMED_DESPAWN_OUT_OF_COMBAT, 30s);
            }

            if (me->GetMap()->IsHeroic() || me->GetMap()->IsMythic())
            {
                if (Unit* target = SelectTarget(SelectTargetMethod::Random, 0))
                    me->SummonCreature(NPC_SPORECAP, target->GetPosition(), TEMPSUMMON_TIMED_DESPAWN_OUT_OF_COMBAT, 30s);
            }

            if (me->GetMap()->IsMythic())
            {
                for (uint32 i = 0; i < 2; ++i)
                {
                    if (Unit* target = SelectTarget(SelectTargetMethod::Random, 0))
                        me->SummonCreature(NPC_FUNGLING, target->GetPosition(), TEMPSUMMON_TIMED_DESPAWN_OUT_OF_COMBAT, 30s);
                }
            }
        }

        void ProcessDeadAdds()
        {
            for (auto it = _knownAdds.begin(); it != _knownAdds.end();)
            {
                ObjectGuid guid = *it;
                Creature* add = ObjectAccessor::GetCreature(*me, guid);
                if (!add)
                {
                    it = _knownAdds.erase(it);
                    continue;
                }

                if (!add->IsAlive())
                {
                    Position pos = add->GetPosition();
                    uint32 entry = add->GetEntry();
                    it = _knownAdds.erase(it);
                    HandleAddDeath(entry, pos);
                    continue;
                }

                ++it;
            }
        }

        void HandleAddDeath(uint32 entry, Position const& pos)
        {
            if (entry != NPC_SHROOMLING && entry != NPC_SPORECAP && entry != NPC_FUNGLING)
                return;

            if (me->GetMap()->IsMythic() && (entry == NPC_SHROOMLING || entry == NPC_FUNGLING))
            {
                uint32 other = entry == NPC_SHROOMLING ? NPC_FUNGLING : NPC_SHROOMLING;
                for (auto it = _corpses.begin(); it != _corpses.end(); ++it)
                {
                    if (it->entry != other)
                        continue;

                    float dx = pos.GetPositionX() - it->pos.GetPositionX();
                    float dy = pos.GetPositionY() - it->pos.GetPositionY();
                    if (dx * dx + dy * dy <= 100.0f)
                    {
                        me->SummonCreature(NPC_DOOM_SHROOM, pos, TEMPSUMMON_TIMED_DESPAWN_OUT_OF_COMBAT, 30s);
                        me->CastSpell(me, Spells::CrossFertilization, true);
                        _corpses.erase(it);
                        return;
                    }
                }
            }

            _corpses.push_back({ pos, entry });
        }

        uint8 _phase;
        std::vector<CorpseInfo> _corpses;
        std::vector<ObjectGuid> _knownAdds;
    };

    // 238696 - Shroomling, 239020 - Fungling (fixate and chase)
    struct npc_sporefall_fixating_add : public ScriptedAI
    {
        explicit npc_sporefall_fixating_add(Creature* creature) : ScriptedAI(creature) { }

        void JustAppeared() override
        {
            FixateTarget();
        }

        void JustEngagedWith(Unit* /*who*/) override
        {
            FixateTarget();
        }

        void UpdateAI(uint32 /*diff*/) override
        {
            if (!UpdateVictim())
                return;

            me->DoMeleeAttackIfReady();
        }

    private:
        void FixateTarget()
        {
            if (Unit* target = SelectTarget(SelectTargetMethod::Random, 0))
            {
                me->GetThreatManager().FixateTarget(target);
                AttackStart(target);
            }
        }
    };

    struct npc_sporefall_shroomling : public npc_sporefall_fixating_add
    {
        explicit npc_sporefall_shroomling(Creature* creature) : npc_sporefall_fixating_add(creature) { }
    };

    struct npc_sporefall_fungling : public npc_sporefall_fixating_add
    {
        explicit npc_sporefall_fungling(Creature* creature) : npc_sporefall_fixating_add(creature) { }
    };

    // 238699 - Sporecap
    struct npc_sporefall_sporecap : public ScriptedAI
    {
        explicit npc_sporefall_sporecap(Creature* creature) : ScriptedAI(creature) { }

        void Reset() override
        {
            _events.Reset();
        }

        void JustEngagedWith(Unit* /*who*/) override
        {
            _events.ScheduleEvent(1, 3s);
            _events.ScheduleEvent(2, 6s);
        }

        void UpdateAI(uint32 diff) override
        {
            if (!me->IsInCombat())
                return;

            _events.Update(diff);

            if (me->HasUnitState(UNIT_STATE_CASTING))
                return;

            while (uint32 eventId = _events.ExecuteEvent())
            {
                switch (eventId)
                {
                    case 1:
                        DoCastSelf(Spells::PoisonBurst, TRIGGERED_IGNORE_CAST_IN_PROGRESS | TRIGGERED_DONT_REPORT_CAST_ERROR);
                        _events.Repeat(12s);
                        break;
                    case 2:
                        if (Unit* target = SelectTarget(SelectTargetMethod::Random, 0))
                            DoCast(target, Spells::Blightshot, TRIGGERED_IGNORE_CAST_IN_PROGRESS | TRIGGERED_DONT_REPORT_CAST_ERROR);
                        _events.Repeat(5s);
                        break;
                    default:
                        break;
                }
            }
        }

    private:
        EventMap _events;
    };

    // 238853 - Bursting Shroom
    struct npc_sporefall_bursting_shroom : public ScriptedAI
    {
        explicit npc_sporefall_bursting_shroom(Creature* creature) : ScriptedAI(creature), _explodeTimer(16000) { }

        void UpdateAI(uint32 diff) override
        {
            if (_explodeTimer == 0)
                return;

            if (_explodeTimer <= diff)
            {
                _explodeTimer = 0;
                DoCastAOE(Spells::BurstingShroomExplosion, TRIGGERED_IGNORE_CAST_IN_PROGRESS | TRIGGERED_DONT_REPORT_CAST_ERROR);
                me->DespawnOrUnsummon(1s);
            }
            else
                _explodeTimer -= diff;
        }

    private:
        uint32 _explodeTimer;
    };

    // 239057 - Doom Shroom
    struct npc_sporefall_doom_shroom : public ScriptedAI
    {
        explicit npc_sporefall_doom_shroom(Creature* creature) : ScriptedAI(creature), _explodeTimer(2000) { }

        void UpdateAI(uint32 diff) override
        {
            if (_explodeTimer == 0)
                return;

            if (_explodeTimer <= diff)
            {
                _explodeTimer = 0;
                DoCastAOE(Spells::BurstingDoomShroom, TRIGGERED_IGNORE_CAST_IN_PROGRESS | TRIGGERED_DONT_REPORT_CAST_ERROR);
                me->DespawnOrUnsummon(1s);
            }
            else
                _explodeTimer -= diff;
        }

    private:
        uint32 _explodeTimer;
    };

    // 1222088 - Festering Vines: on expiry bursts and leaves Writhing Vines
    class spell_sporefall_festering_vines : public AuraScript
    {
        bool Validate(SpellInfo const* /*spellInfo*/) override
        {
            return ValidateSpellInfo({ Spells::FesteringVinesBurst, Spells::WrithingVines });
        }

        void HandleEffectRemove(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
        {
            Unit* target = GetTarget();
            if (!target)
                return;

            target->CastSpell(target, Spells::FesteringVinesBurst, true);
            target->CastSpell(target, Spells::WrithingVines, true);
        }

        void Register() override
        {
            AfterEffectRemove += AuraEffectRemoveFn(spell_sporefall_festering_vines::HandleEffectRemove, EFFECT_1, SPELL_AURA_MOD_DECREASE_SPEED, AURA_EFFECT_HANDLE_REAL);
        }
    };

    // 1221787 - Bursting Pustules: applies 3 stacks of Rotting Pustules
    class spell_sporefall_bursting_pustules : public SpellScript
    {
        bool Validate(SpellInfo const* /*spellInfo*/) override
        {
            return ValidateSpellInfo({ Spells::RottingPustules });
        }

        void HandleAfterCast()
        {
            Unit* caster = GetCaster();
            if (!caster)
                return;

            for (uint8 i = 0; i < 3; ++i)
                caster->CastSpell(caster, Spells::RottingPustules, CastSpellExtraArgsInit{
                    .TriggerFlags = TRIGGERED_IGNORE_CAST_IN_PROGRESS | TRIGGERED_DONT_REPORT_CAST_ERROR,
                    .TriggeringSpell = GetSpell()
                });
        }

        void Register() override
        {
            AfterCast += SpellCastFn(spell_sporefall_bursting_pustules::HandleAfterCast);
        }
    };
}

void AddSC_boss_rotmire()
{
    using namespace Scripts::QuelThalas::Sporefall::Rotmire;

    RegisterSporefallCreatureAI(boss_rotmire);
    RegisterSporefallCreatureAI(npc_sporefall_shroomling);
    RegisterSporefallCreatureAI(npc_sporefall_sporecap);
    RegisterSporefallCreatureAI(npc_sporefall_fungling);
    RegisterSporefallCreatureAI(npc_sporefall_bursting_shroom);
    RegisterSporefallCreatureAI(npc_sporefall_doom_shroom);
    RegisterSpellScript(spell_sporefall_festering_vines);
    RegisterSpellScript(spell_sporefall_bursting_pustules);
}
