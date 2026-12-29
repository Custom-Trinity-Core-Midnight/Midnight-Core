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
#include "Map.h"
#include "Player.h"
#include "ScriptMgr.h"
#include "ScriptedCreature.h"
#include "shadopan_monastery.h"

enum eSpells
{
    // Gu
    SPELL_KILL_GUARDIANS            = 114927,

    SPELL_INVOKE_LIGHTNING          = 106984,
    SPELL_CHARGING_SOUL             = 110945,

    SPELL_OVERCHARGED_SOUL          = 110852,
    SPELL_OVERCHARGED_SOUL_DAMAGE   = 111129,

    // Azure Serpent
    SPELL_LIGHTNING_SHIELD          = 123496,
    SPELL_STATIC_FIELD              = 106923,

    SPELL_LIGHTNING_BREATH          = 102573,
    SPELL_MAGNETIC_SHROUD           = 107140
};

enum eEvents
{
    // Gu
    EVENT_INVOKE_LIGHTNING  = 1,
    EVENT_OVERCHARGED_SOUL  = 2,

    // Azure Serpent
    EVENT_STATIC_FIELD      = 3,
    EVENT_LIGHTNING_BREATH  = 4,
    EVENT_MAGNETIC_SHROUD   = 5
};

enum eActions
{
    // Gu
    ACTION_INTRO                = 1,
    ACTION_GU_P_3               = 2,

    // Azure Serpent
    ACTION_AZURE_SERPENT_P_1    = 3,
    ACTION_AZURE_SERPENT_P_2    = 4,
    ACTION_AZURE_SERPENT_RESET  = 5
};

enum ePhases
{
    PHASE_ONE   = 1,
    PHASE_TWO   = 2,
    PHASE_THREE = 3
};

struct boss_gu_cloudstrike : public BossAI
{
    boss_gu_cloudstrike(Creature* creature) : BossAI(creature, DATA_GU_CLOUDSTRIKE), pInstance(creature->GetInstanceScript()), introDone(false), phase(1)
    {
    }

    InstanceScript* pInstance;
    bool introDone;
    uint8 phase;

    void Reset() override
    {
        _Reset();
        me->RemoveAurasDueToSpell(SPELL_CHARGING_SOUL);

        if (Creature* azureSerpent = GetAzureSerpent())
            if (azureSerpent->IsAIEnabled())
                azureSerpent->AI()->DoAction(ACTION_AZURE_SERPENT_RESET);

        phase = 1;
        events.ScheduleEvent(EVENT_INVOKE_LIGHTNING, Milliseconds(urand(5000, 10000)), PHASE_ONE);
    }

    Creature* GetAzureSerpent()
    {
        return pInstance->instance->GetCreature(pInstance->GetGuidData(NPC_AZURE_SERPENT));
    }

    void JustReachedHome() override
    {
        BossAI::JustReachedHome();
        pInstance->SetBossState(DATA_GU_CLOUDSTRIKE, FAIL);
        summons.DespawnAll();
    }

    void DamageTaken(Unit* /*attacker*/, uint32& damage, DamageEffectType /*damageType*/, SpellInfo const* /*spellInfo*/) override
    {
        if (phase == 1 && me->HealthBelowPctDamaged(50, damage))
        {
            phase = 2;
            events.CancelEventGroup(PHASE_ONE);

            events.ScheduleEvent(EVENT_OVERCHARGED_SOUL, 2500ms, PHASE_TWO);

            me->SetReactState(REACT_PASSIVE);
            me->CastSpell(me, SPELL_CHARGING_SOUL, false);

            if (Creature* azureSerpent = GetAzureSerpent())
                if (azureSerpent->IsAIEnabled())
                    azureSerpent->AI()->DoAction(ACTION_AZURE_SERPENT_P_2);
        }
    }

    void DoAction(int32 action) override
    {
        if (action == ACTION_INTRO)
        {
            if (!introDone)
            {
                me->CastSpell(me, SPELL_KILL_GUARDIANS);
                introDone = true;
            }
        }
        else if (action == ACTION_GU_P_3)
        {
            me->SetReactState(REACT_AGGRESSIVE);
            me->CastSpell(me, SPELL_OVERCHARGED_SOUL, true);
            me->RemoveAurasDueToSpell(SPELL_CHARGING_SOUL);
        }
    }

    void JustSummoned(Creature* summoned) override
    {
        summons.Summon(summoned);
    }

    void JustEngagedWith(Unit* who) override
    {
        BossAI::JustEngagedWith(who);
        if (Creature* azureSerpent = GetAzureSerpent())
            if (azureSerpent->IsAIEnabled())
                azureSerpent->AI()->DoAction(ACTION_AZURE_SERPENT_P_1);
    }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;

        events.Update(diff);

        switch (events.ExecuteEvent())
        {
            case EVENT_INVOKE_LIGHTNING:
                if (Unit* target = SelectTarget(SelectTargetMethod::Random, 0, 0.0f, true))
                    me->CastSpell(target, SPELL_INVOKE_LIGHTNING, false);

                events.ScheduleEvent(EVENT_INVOKE_LIGHTNING, Milliseconds(urand(5000, 10000)), PHASE_ONE);
                break;
            case EVENT_OVERCHARGED_SOUL:
                me->CastSpell(me, SPELL_OVERCHARGED_SOUL_DAMAGE, false);
                events.ScheduleEvent(EVENT_OVERCHARGED_SOUL, 2500ms, PHASE_TWO);
                break;
            default:
                break;
        }

        me->DoMeleeAttackIfReady();
    }
};

Position azureSerpentPositions[4] =
{
    {3835.01f, 2906.63f, 753.33f, 0.0f},
    {3850.37f, 2738.14f, 814.84f, 0.0f},
    {3758.79f, 2692.08f, 778.60f, 0.0f},
    {3736.37f, 2680.89f, 778.60f, 0.0f}
};

struct npc_azure_serpent : public ScriptedAI
{
    npc_azure_serpent(Creature* creature) : ScriptedAI(creature), pInstance(creature->GetInstanceScript()), phase(0), movementTimer(0), lastMovementId(0)
    {
    }

    InstanceScript* pInstance;
    EventMap events;
    uint8 phase;

    uint32 movementTimer;
    uint8 lastMovementId;

    void Reset() override
    {
        phase = 0;

        me->setActive(true);
        me->SetReactState(REACT_PASSIVE);

        events.Reset();

        me->AddAura(SPELL_LIGHTNING_SHIELD, me);

        movementTimer = 0;
        lastMovementId = 0;

        me->SetSpeed(MOVE_FLIGHT, 5.0f);
    }

    Creature* GetGu()
    {
        return pInstance->instance->GetCreature(pInstance->GetGuidData(NPC_GU_CLOUDSTRIKE));
    }

    void JustDied(Unit* /*killer*/) override
    {
        if (Creature* gu = GetGu())
            if (gu->IsAIEnabled())
                gu->AI()->DoAction(ACTION_GU_P_3);
    }

    void DoAction(int32 action) override
    {
        switch (action)
        {
            case ACTION_AZURE_SERPENT_P_1:
                movementTimer = 100;
                break;
            case ACTION_AZURE_SERPENT_P_2:
                events.CancelEventGroup(PHASE_ONE);
                events.ScheduleEvent(EVENT_MAGNETIC_SHROUD, Milliseconds(urand(10000, 15000)), PHASE_TWO);
                events.ScheduleEvent(EVENT_LIGHTNING_BREATH, Milliseconds(urand(2500, 7500)), PHASE_TWO);

                me->SetReactState(REACT_AGGRESSIVE);
                me->GetMotionMaster()->MovePoint(4, azureSerpentPositions[3].GetPositionX(), azureSerpentPositions[3].GetPositionY(), azureSerpentPositions[3].GetPositionZ());
                me->RemoveAurasDueToSpell(SPELL_LIGHTNING_SHIELD);

                DoZoneInCombat();
                break;
            case ACTION_AZURE_SERPENT_RESET:
                if (!me->IsAlive())
                    me->Respawn();

                me->CombatStop();
                Reset();
                me->NearTeleportTo(3829.19f, 2927.29f, 705.71f, 0.0f);
                break;
        }
    }

    void MovementInform(uint32 uiType, uint32 id) override
    {
        if (!id || uiType != POINT_MOTION_TYPE)
            return;

        if (id < 3)
        {
            lastMovementId = id;
            movementTimer = 500;
        }
        else if (id == 3)
        {
            phase = 1;
            events.ScheduleEvent(EVENT_STATIC_FIELD, 10000ms, PHASE_ONE);
            DoZoneInCombat();
        }
    }

    void UpdateAI(uint32 diff) override
    {
        if (movementTimer != 0)
        {
            if (movementTimer <= diff)
            {
                me->GetMotionMaster()->MovePoint(lastMovementId + 1, azureSerpentPositions[lastMovementId].GetPositionX(), azureSerpentPositions[lastMovementId].GetPositionY(), azureSerpentPositions[lastMovementId].GetPositionZ());
                movementTimer = 0;
            }
            else
                movementTimer -= diff;
        }

        if (!phase)
            return;

        events.Update(diff);

        switch (events.ExecuteEvent())
        {
            case EVENT_STATIC_FIELD:
                if (Unit* target = SelectTarget(SelectTargetMethod::Random, 0, 0.0f, true))
                    me->CastSpell(target, SPELL_STATIC_FIELD, false);
                events.ScheduleEvent(EVENT_STATIC_FIELD, 10000ms, PHASE_ONE);
                break;
            case EVENT_MAGNETIC_SHROUD:
                me->CastSpell(me, SPELL_MAGNETIC_SHROUD, false);
                events.ScheduleEvent(EVENT_MAGNETIC_SHROUD, Milliseconds(urand(10000, 15000)), PHASE_TWO);
                break;
            case EVENT_LIGHTNING_BREATH:
                if (Unit* target = SelectTarget(SelectTargetMethod::MaxThreat, 0, 0.0f, true))
                    me->CastSpell(target, SPELL_LIGHTNING_BREATH, false);
                events.ScheduleEvent(EVENT_LIGHTNING_BREATH, Milliseconds(urand(7500, 12500)), PHASE_TWO);
                break;
            default:
                break;
        }
    }
};

class AreaTrigger_at_gu_intro : public AreaTriggerScript
{
public:
    AreaTrigger_at_gu_intro() : AreaTriggerScript("at_gu_intro") {}

    bool OnTrigger(Player* player, AreaTriggerEntry const* /*trigger*/) override
    {
        if (InstanceScript* pInstance = player->GetInstanceScript())
            if (Creature* gu = pInstance->instance->GetCreature(pInstance->GetGuidData(NPC_GU_CLOUDSTRIKE)))
                if (gu->IsAIEnabled())
                    gu->AI()->DoAction(ACTION_INTRO);

        return false;
    }
};

class OnlyGuardianPredicate
{
public:
    bool operator()(WorldObject* target) const
    {
        return target->GetEntry() != NPC_GUARDIAN;
    }
};

class spell_kill_guardians : public SpellScript
{
    PrepareSpellScript(spell_kill_guardians);

    bool Validate(SpellInfo const* /*spell*/) override
    {
        return true;
    }

    bool Load() override
    {
        return true;
    }

    void SelectTargets(std::list<WorldObject*>& targetList)
    {
        targetList.remove_if(OnlyGuardianPredicate());
        _targetList = targetList;
    }

    void KillTarget(std::list<WorldObject*>& targetList)
    {
        targetList = _targetList;

        for (WorldObject* itr : targetList)
            if (Creature* target = itr->ToCreature())
                target->DespawnOrUnsummon(2s);
    }

    void Register() override
    {
        OnObjectAreaTargetSelect += SpellObjectAreaTargetSelectFn(spell_kill_guardians::SelectTargets, EFFECT_0, TARGET_UNIT_SRC_AREA_ENTRY);
        OnObjectAreaTargetSelect += SpellObjectAreaTargetSelectFn(spell_kill_guardians::KillTarget, EFFECT_1, TARGET_UNIT_SRC_AREA_ENTRY);
    }

    std::list<WorldObject*> _targetList;
};

class spell_overcharged_soul_damage : public SpellScript
{
    PrepareSpellScript(spell_overcharged_soul_damage);

    void ChangeDamage(SpellEffIndex /*effIndex*/)
    {
        if (Unit* caster = GetCaster())
            SetHitDamage(uint32(25000 / caster->GetHealthPct()));
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(spell_overcharged_soul_damage::ChangeDamage, EFFECT_0, SPELL_EFFECT_SCHOOL_DAMAGE);
    }
};

void AddSC_boss_gu_cloudstrike()
{
    RegisterShadopanMonasteryCreatureAI(boss_gu_cloudstrike);
    RegisterShadopanMonasteryCreatureAI(npc_azure_serpent);
    new AreaTrigger_at_gu_intro();
    RegisterSpellScript(spell_kill_guardians);
    RegisterSpellScript(spell_overcharged_soul_damage);
}
