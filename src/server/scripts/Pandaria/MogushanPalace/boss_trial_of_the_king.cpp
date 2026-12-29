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
#include "Map.h"
#include "MotionMaster.h"
#include "Player.h"
#include "ScriptMgr.h"
#include "ScriptedCreature.h"
#include "TemporarySummon.h"
#include "mogu_shan_palace.h"

#define SPELL_GUARDIAN_GRUNT 85667

static Position GetPosWithDistInOrientation(WorldObject const* obj, float dist, float angle)
{
    return Position(obj->GetPositionX() + dist * std::cos(angle),
        obj->GetPositionY() + dist * std::sin(angle),
        obj->GetPositionZ(), obj->GetOrientation());
}

enum eBosses
{
    BOSS_MING_THE_CUNNING,
    BOSS_KUAI_THE_BRUTE,
    BOSS_HAIYAN_THE_UNSTOPPABLE
};

struct mob_xian_the_weaponmaster_trigger : public ScriptedAI
{
    enum eEvents
    {
        EVENT_TALK_0 = 1,
        EVENT_TALK_1 = 2,
        EVENT_JUMP_XIAN = 3,
        EVENT_DISAPPEAR = 4
    };

    enum eSpells
    {
        SPELL_MOGU_JUMP = 120444
    };

    enum eTalks
    {
        TALK_INTRO_01,
        TALK_INTRO_02
    };

    mob_xian_the_weaponmaster_trigger(Creature* creature) : ScriptedAI(creature)
    {
        event_go = false;
    }

    EventMap events;
    bool event_go;

    void Reset() override
    {
        event_go = false;
        me->GetMotionMaster()->MoveTargetedHome();
    }

    void MoveInLineOfSight(Unit* who) override
    {
        // If Lorewalker stonestep sees a player, launch the speech.
        if (!event_go && who->ToPlayer() && who->GetAreaId() == 6471)//Salle de l'assemblee cramoisie
        {
            if (InstanceScript* instance = me->GetInstanceScript())
                instance->SetData(TYPE_MING_INTRO, 0);
            event_go = true;
            events.ScheduleEvent(EVENT_TALK_0, Milliseconds(3000));
        }
    }

    void UpdateAI(uint32 diff) override
    {
        events.Update(diff);

        while (uint32 eventId = events.ExecuteEvent())
        {
            switch (eventId)
            {
                case EVENT_TALK_0:
                    Talk(TALK_INTRO_01);
                    me->GetMotionMaster()->MovePoint(0, -4220.277f, -2600.117f, 16.47f);
                    events.ScheduleEvent(EVENT_TALK_1, Milliseconds(4000));
                    break;
                case EVENT_TALK_1:
                    me->GetMotionMaster()->MovePoint(0, -4229.333f, -2624.051f, 16.47f);
                    events.ScheduleEvent(EVENT_JUMP_XIAN, Milliseconds(7000));
                    break;
                case EVENT_JUMP_XIAN:
                    Talk(TALK_INTRO_02);
                    me->GetMotionMaster()->MoveJump(0, Position(-4296.391f, -2613.577f, 22.325f, 0.0f), 30.0f, {}, 20.0f);
                    events.ScheduleEvent(EVENT_DISAPPEAR, Milliseconds(5000));
                    break;
                case EVENT_DISAPPEAR:
                    me->CastSpell(me, SPELL_MOGU_JUMP, false);
                    if (InstanceScript* instance = me->GetInstanceScript())
                        instance->SetData(TYPE_MING_ATTACK, 0);
                    me->SetVisible(false);
                    break;
                default:
                    break;
            }
        }
    }
};

struct boss_ming_the_cunning : public BossAI
{
    enum eEvents
    {
        EVENT_LIGHTNING_BOLT = 1,
        EVENT_WHIRLING_DERVISH = 2,
        EVENT_MAGNETIC_FIELD = 3,
        EVENT_BOSS_RETIRE = 4,

        EVENT_INTRO = 5,
        EVENT_OUTRO_01 = 6,
        EVENT_OUTRO_02 = 7,
    };

    enum eSpells
    {
        SPELL_LIGHTNING_BOLT = 123654,
        SPELL_WHIRLING_DERVISH = 119981,
        SPELL_MAGNETIC_FIELD = 120100,
        SPELL_MAGNETIC_FIELD_2 = 120101,
        SPELL_MAGNETIC_FIELD_3 = 120099,
    };

    enum eTalks
    {
        TALK_INTRO,
        TALK_AGGRO,
        TALK_DEFEATED,
        TALK_KILLING,
        TALK_OUTRO_01,
        TALK_OUTRO_02,
    };

    enum eActions
    {
        ACTION_INTRO,
        ACTION_OUTRO_01,
        ACTION_OUTRO_02,
    };

    boss_ming_the_cunning(Creature* creature) : BossAI(creature, BOSS_MING_THE_CUNNING)
    {
        magnetic_timer = 1000;
    }

    uint32 magnetic_timer;

    void Reset() override
    {
        if (InstanceScript* instance = me->GetInstanceScript())
            instance->SetData(TYPE_WIPE_FIRST_BOSS, 0);
        me->GetMotionMaster()->MoveTargetedHome();
        _Reset();
    }

    void JustEngagedWith(Unit* who) override
    {
        BossAI::JustEngagedWith(who);
        Talk(TALK_AGGRO);
        me->CastSpell(me, SPELL_GUARDIAN_GRUNT, false);
        events.ScheduleEvent(EVENT_LIGHTNING_BOLT, Milliseconds(3000));
        events.ScheduleEvent(EVENT_WHIRLING_DERVISH, Milliseconds(10000));
        events.ScheduleEvent(EVENT_MAGNETIC_FIELD, Milliseconds(30000));
    }

    void KilledUnit(Unit* /*victim*/) override
    {
        Talk(TALK_KILLING);
    }

    void DoAction(int32 action) override
    {
        switch (action)
        {
            case ACTION_INTRO:
                Talk(TALK_INTRO);
                break;
            case ACTION_OUTRO_01:
                Talk(TALK_OUTRO_01);
                events.ScheduleEvent(EVENT_OUTRO_01, Milliseconds(3000));
                break;
            case ACTION_OUTRO_02:
                Talk(TALK_OUTRO_02);
                events.ScheduleEvent(EVENT_OUTRO_02, Milliseconds(3000));
                break;
            default:
                break;
        }
    }

    void DamageTaken(Unit* /*attacker*/, uint32& damage, DamageEffectType /*damageType*/, SpellInfo const* /*spellInfo*/) override
    {
        //We need to retire Ming and let the next boss enter combat.
        if (int(me->GetHealth()) - int(damage) <= 0)
        {
            Talk(TALK_DEFEATED);
            damage = 0;
            me->SetReactState(REACT_PASSIVE);
            me->SetUnitFlag(UNIT_FLAG_IMMUNE_TO_PC);
            me->GetMotionMaster()->MoveTargetedHome();
            me->AttackStop();
            events.Reset();
            events.ScheduleEvent(EVENT_BOSS_RETIRE, Milliseconds(4000));
            if (InstanceScript* instance = me->GetInstanceScript())
                instance->SetData(TYPE_MING_RETIRED, 0);
        }
    }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;

        events.Update(diff);

        if (me->HasAura(SPELL_MAGNETIC_FIELD))
        {
            if (magnetic_timer <= diff)
            {
                //Grip the players
                Map::PlayerList const& playerList = me->GetMap()->GetPlayers();
                for (MapReference const& ref : playerList)
                {
                    Player* plr = ref.GetSource();
                    if (!plr)
                        continue;
                    if (plr->GetDistance2d(me) <= 5.0f)
                        plr->GetMotionMaster()->MoveJump(0, me->GetPosition(), 25.0f, {}, 10.0f);
                }
                magnetic_timer = 1000;
            }
            else
                magnetic_timer -= diff;
        }

        if (me->HasUnitState(UNIT_STATE_CASTING))
            return;

        while (uint32 eventId = events.ExecuteEvent())
        {
            switch (eventId)
            {
                case EVENT_OUTRO_02:
                    if (InstanceScript* instance = me->GetInstanceScript())
                        instance->SetData(TYPE_OUTRO_04, 0);
                    break;
                case EVENT_OUTRO_01:
                    if (InstanceScript* instance = me->GetInstanceScript())
                        instance->SetData(TYPE_OUTRO_02, 0);
                    break;
                case EVENT_LIGHTNING_BOLT:
                    if (!me->HasAura(SPELL_MAGNETIC_FIELD))
                        me->CastSpell(me->GetVictim(), SPELL_LIGHTNING_BOLT, false);
                    events.ScheduleEvent(EVENT_LIGHTNING_BOLT, Milliseconds(6000));
                    break;
                case EVENT_WHIRLING_DERVISH:
                    if (!me->HasAura(SPELL_MAGNETIC_FIELD))
                        me->CastSpell(me, SPELL_WHIRLING_DERVISH, false);
                    events.ScheduleEvent(EVENT_WHIRLING_DERVISH, Milliseconds(10000));
                    break;
                case EVENT_MAGNETIC_FIELD:
                {
                    me->CastSpell(me, SPELL_MAGNETIC_FIELD, false);
                    events.ScheduleEvent(EVENT_MAGNETIC_FIELD, Milliseconds(30000));
                    break;
                }
                case EVENT_BOSS_RETIRE:
                    if (InstanceScript* instance = me->GetInstanceScript())
                        instance->SetData(TYPE_KUAI_ATTACK, 0);
                    break;
                default:
                    break;
            }
        }

        me->DoMeleeAttackIfReady();
    }
};

struct mob_whirling_dervish : public ScriptedAI
{
    enum eSpells
    {
        SPELL_WIRHLING_DERVISH_2 = 119982,
        SPELL_WHIRLING_DERVISH_3 = 119994,
        SPELL_THROW = 120087,
        SPELL_THROW_2 = 120035,
    };

    mob_whirling_dervish(Creature* creature) : ScriptedAI(creature)
    {
        me->CastSpell(me, SPELL_WIRHLING_DERVISH_2, false);
        me->DespawnOrUnsummon(10s);
    }

    EventMap events;

    void JustEngagedWith(Unit* /*who*/) override
    {
        events.ScheduleEvent(1, Milliseconds(2000));
    }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;

        events.Update(diff);

        if (me->GetVictim() && me->GetVictim()->GetDistance2d(me) > 5.0f)
            return;

        while (uint32 eventId = events.ExecuteEvent())
        {
            switch (eventId)
            {
                case 1:
                    me->CastSpell(me->GetVictim(), SPELL_THROW, false);
                    me->CastSpell(me->GetVictim(), SPELL_THROW_2, false);
                    me->Attack(SelectTarget(SelectTargetMethod::Random), false);
                    events.ScheduleEvent(1, Milliseconds(3000));
                    break;
                default:
                    break;
            }
        }
    }
};

struct mob_adepts : public ScriptedAI
{
    enum eEvents
    {
        EVENT_APPLAUSE = 1,
        EVENT_TALK = 2,
    };

    enum eActions
    {
        ACTION_ENCOURAGE,
        ACTION_RETIRE,
        ACTION_ATTACK,
    };

    enum eStatus
    {
        STATUS_ATTACK_PLAYER,
        STATUS_ATTACK_GRUNTS,
    };

    enum eTalks
    {
        TALK_00,
        TALK_01,
        TALK_02,
        TALK_03,
        TALK_04,
    };

    mob_adepts(Creature* creature) : ScriptedAI(creature)
    {
        status = STATUS_ATTACK_PLAYER;
        me->SetReactState(REACT_AGGRESSIVE);
        me->SetFaction(16);
    }

    EventMap events;
    uint8 status;

    void DoAction(int32 action) override
    {
        switch (action)
        {
            case ACTION_ENCOURAGE:
            {
                Position pos = GetPosWithDistInOrientation(me, 5.0f, me->GetOrientation());
                me->GetMotionMaster()->MovePoint(0, pos.GetPositionX(), pos.GetPositionY(), me->GetMap()->GetHeight(me->GetPhaseShift(), pos.GetPositionX(), pos.GetPositionY(), me->GetPositionZ()));

                me->CastSpell(me, 120867, false);
                events.ScheduleEvent(EVENT_APPLAUSE + urand(0, 1), Milliseconds(500 + urand(500, 1500)));
                break;
            }
            case ACTION_RETIRE:
            {
                Position pos = GetPosWithDistInOrientation(me, -5.0f, me->GetOrientation());
                me->GetMotionMaster()->MovePoint(1, pos.GetPositionX(), pos.GetPositionY(), me->GetMap()->GetHeight(me->GetPhaseShift(), pos.GetPositionX(), pos.GetPositionY(), me->GetPositionZ()));

                me->RemoveAura(120867);
                me->CastSpell(me, 121569, false);
                events.Reset();
                break;
            }
            case ACTION_ATTACK:
            {
                status = STATUS_ATTACK_GRUNTS;

                Position pos = GetPosWithDistInOrientation(me, 30.0f, me->GetOrientation());
                me->GetMotionMaster()->MovePoint(0, pos.GetPositionX(), pos.GetPositionY(), me->GetMap()->GetHeight(me->GetPhaseShift(), pos.GetPositionX(), pos.GetPositionY(), me->GetPositionZ()));

                me->RemoveAura(121569);
                events.Reset();
                break;
            }
            default:
                break;
        }
    }

    void MovementInform(uint32 /*motionType*/, uint32 pointId) override
    {
        if (pointId == 1)
            me->SetFacingTo(me->GetOrientation() - M_PI);
    }

    void MoveInLineOfSight(Unit* who) override
    {
        if (who->ToPlayer() && who->GetAreaId() == 6471 //Salle de l'assemblee cramoisie
            && me->GetDistance2d(who) < 2.0f
            && who->isInFront(me)
            && status != STATUS_ATTACK_GRUNTS)
        {
            me->CastSpell(who, 120035, false);
            me->AttackStop();
            Talk(TALK_00 + urand(0, 4));
        }
    }

    void UpdateAI(uint32 diff) override
    {
        if (status == STATUS_ATTACK_GRUNTS && me->GetVictim() && me->GetVictim()->ToPlayer())
            me->AttackStop();

        events.Update(diff);

        while (uint32 eventId = events.ExecuteEvent())
        {
            switch (eventId)
            {
                case EVENT_TALK:
                    events.ScheduleEvent(EVENT_APPLAUSE + urand(0, 1), Milliseconds(5000 + urand(500, 1500)));
                    break;
                default:
                    break;
            }
        }
    }
};

struct boss_kuai_the_brute : public BossAI
{
    enum eEvents
    {
        EVENT_SHOCKWAVE = 1,
        EVENT_BOSS_RETIRE = 2,
        EVENT_SHOCKWAVE_2 = 3,

        EVENT_OUTRO_01 = 4,
        EVENT_OUTRO_02 = 5,
    };

    enum eCreatures
    {
        CREATURE_MU_SHIBA = 61453,
    };

    enum eSpells
    {
        SPELL_SHOCKWAVE = 119922,
        SPELL_PICK_SHOCKWAVE_TARGET = 120499,
        SPELL_SHOCKWAVE_2 = 119929,
        SPELL_SHOCKWAVE_3 = 119930,
        SPELL_SHOCKWAVE_4 = 119931,
        SPELL_SHOCKWAVE_5 = 119932,
        SPELL_SHOCKWAVE_6 = 119933,
    };

    enum eActions
    {
        ACTION_ATTACK,
        ACTION_ATTACK_STOP,
        ACTION_OUTRO_01,
        ACTION_OUTRO_02,
    };

    enum eTalks
    {
        TALK_AGGRO,
        TALK_DEFEATED,
        TALK_KILLING,
        TALK_OUTRO_01,
        TALK_OUTRO_02,
    };

    boss_kuai_the_brute(Creature* creature) : BossAI(creature, BOSS_KUAI_THE_BRUTE)
    {
        if (TempSummon* sum = me->SummonCreature(CREATURE_MU_SHIBA, me->GetPositionX() + 3 * cos(M_PI / 4), me->GetPositionY() + 3 * sin(M_PI / 4), me->GetPositionZ(), me->GetOrientation()))
        {
            pet_guid = sum->GetGUID();
            sum->SetFaction(me->GetFaction());
        }
    }

    ObjectGuid pet_guid;

    void Reset() override
    {
        if (InstanceScript* instance = me->GetInstanceScript())
            instance->SetData(TYPE_WIPE_FIRST_BOSS, 1);
        me->GetMotionMaster()->MoveTargetedHome();
        _Reset();
    }

    void KilledUnit(Unit* /*victim*/) override
    {
        Talk(TALK_KILLING);
    }

    void DoAction(int32 action) override
    {
        switch (action)
        {
            case ACTION_OUTRO_01:
                Talk(TALK_OUTRO_01);
                events.ScheduleEvent(EVENT_OUTRO_01, Milliseconds(3000));
                break;
            case ACTION_OUTRO_02:
                Talk(TALK_OUTRO_02);
                events.ScheduleEvent(EVENT_OUTRO_02, Milliseconds(3000));
                break;
            default:
                break;
        }
    }

    void JustEngagedWith(Unit* who) override
    {
        BossAI::JustEngagedWith(who);
        Talk(TALK_AGGRO);
        events.ScheduleEvent(EVENT_SHOCKWAVE, Milliseconds(3000));

        if (Creature* mu_shiba = me->GetMap()->GetCreature(pet_guid))
            mu_shiba->AI()->DoAction(ACTION_ATTACK);
    }

    void DamageTaken(Unit* /*killer*/, uint32& damage, DamageEffectType /*damageType*/, SpellInfo const* /*spellInfo*/) override
    {
        //We need to retire Kuai and let the next boss enter combat.
        if (int(me->GetHealth()) - int(damage) <= 0)
        {
            Talk(TALK_DEFEATED);
            damage = 0;
            me->SetReactState(REACT_PASSIVE);
            me->SetUnitFlag(UNIT_FLAG_IMMUNE_TO_PC);
            me->GetMotionMaster()->MoveTargetedHome();
            me->AttackStop();
            events.Reset();
            events.ScheduleEvent(EVENT_BOSS_RETIRE, Milliseconds(4000));
            if (InstanceScript* instance = me->GetInstanceScript())
                instance->SetData(TYPE_KUAI_RETIRED, 0);

            Creature* mu_shiba = me->GetMap()->GetCreature(pet_guid);
            if (mu_shiba && mu_shiba->IsAlive())
            {
                mu_shiba->GetMotionMaster()->MoveFollow(me, 2.0f, ChaseAngle((float)M_PI / 4.0f));
                mu_shiba->AI()->DoAction(ACTION_ATTACK_STOP);
            }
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
                case EVENT_OUTRO_02:
                    if (InstanceScript* instance = me->GetInstanceScript())
                        instance->SetData(TYPE_OUTRO_05, 0);
                    break;
                case EVENT_OUTRO_01:
                    if (InstanceScript* instance = me->GetInstanceScript())
                        instance->SetData(TYPE_OUTRO_01, 0);
                    break;
                case EVENT_SHOCKWAVE:
                {
                    me->CastSpell(me->GetVictim(), SPELL_SHOCKWAVE, false);
                    me->AddUnitState(UNIT_STATE_CANNOT_TURN);
                    events.ScheduleEvent(EVENT_SHOCKWAVE, Milliseconds(15000));
                    events.ScheduleEvent(EVENT_SHOCKWAVE_2, Milliseconds(4000));
                    break;
                }
                case EVENT_BOSS_RETIRE:
                    if (InstanceScript* instance = me->GetInstanceScript())
                        instance->SetData(TYPE_HAIYAN_ATTACK, 0);
                    DoAction(ACTION_OUTRO_01);
                    break;
                case EVENT_SHOCKWAVE_2:
                    me->ClearUnitState(UNIT_STATE_CANNOT_TURN);
                    break;
                default:
                    break;
            }
        }

        me->DoMeleeAttackIfReady();
    }
};

struct mob_mu_shiba : public ScriptedAI
{
    enum eSpells
    {
        SPELL_RAVAGE = 119948,
    };

    enum eActions
    {
        ACTION_ATTACK,
        ACTION_ATTACK_STOP,
    };

    mob_mu_shiba(Creature* creature) : ScriptedAI(creature)
    {
        me->SetReactState(REACT_PASSIVE);
        me->SetUnitFlag(UNIT_FLAG_IMMUNE_TO_PC);
    }

    EventMap events;

    void Reset() override
    {
        DoAction(ACTION_ATTACK_STOP);
    }

    void JustEngagedWith(Unit* /*who*/) override
    {
        events.ScheduleEvent(1, Milliseconds(2000));
    }

    void DoAction(int32 action) override
    {
        switch (action)
        {
            case ACTION_ATTACK:
                me->SetReactState(REACT_AGGRESSIVE);
                me->RemoveUnitFlag(UNIT_FLAG_IMMUNE_TO_PC);
                DoZoneInCombat();

                if (Unit* target = SelectTarget(SelectTargetMethod::Random))
                    AttackStart(target);
                break;
            case ACTION_ATTACK_STOP:
                events.Reset();
                me->AttackStop();
                me->SetReactState(REACT_PASSIVE);
                me->SetUnitFlag(UNIT_FLAG_IMMUNE_TO_PC);
                break;
            default:
                break;
        }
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
                    me->CastSpell(me->GetVictim(), SPELL_RAVAGE, false);
                    if (Unit* target = SelectTarget(SelectTargetMethod::Random))
                        me->Attack(target, false);
                    events.ScheduleEvent(1, Milliseconds(25000));
                    break;
                default:
                    break;
            }
        }

        me->DoMeleeAttackIfReady();
    }
};

struct boss_haiyan_the_unstoppable : public BossAI
{
    enum eEvents
    {
        EVENT_TRAUMATIC_BLOW = 1,
        EVENT_CONFLAGRATE = 2,
        EVENT_METEOR = 3,
        EVENT_BOSS_RETIRE = 4,
        EVENT_CONFLAGRATE_2 = 5,

        EVENT_OUTRO_01 = 6,
    };

    enum eSpells
    {
        SPELL_TRAUMATIC_BLOW = 123655,
        SPELL_CONFLAGRATE = 120160,
        SPELL_CONFLAGRATE_2 = 120167,
        SPELL_CONFLAGRATE_3 = 120161,
        SPELL_CONFLAGRATE_4 = 120201,
        SPELL_METEOR = 120195,
        SPELL_METEOR_2 = 120194,
        SPELL_METEOR_3 = 120196,
    };

    enum eTalks
    {
        TALK_AGGRO,
        TALK_DEFEATED,
        TALK_KILLING,
        TALK_OUTRO_01,
        TALK_OUTRO_02,
    };

    enum eActions
    {
        ACTION_OUTRO_01,
        ACTION_OUTRO_02,
    };

    boss_haiyan_the_unstoppable(Creature* creature) : BossAI(creature, BOSS_HAIYAN_THE_UNSTOPPABLE) { }

    void JustEngagedWith(Unit* who) override
    {
        BossAI::JustEngagedWith(who);
        Talk(TALK_AGGRO);
        events.ScheduleEvent(EVENT_TRAUMATIC_BLOW, Milliseconds(3000));
        events.ScheduleEvent(EVENT_CONFLAGRATE, Milliseconds(10000));
        events.ScheduleEvent(EVENT_METEOR, Milliseconds(30000));
    }

    void Reset() override
    {
        if (InstanceScript* instance = me->GetInstanceScript())
            instance->SetData(TYPE_WIPE_FIRST_BOSS, 2);
        me->GetMotionMaster()->MoveTargetedHome();
        _Reset();
    }

    void DoAction(int32 action) override
    {
        switch (action)
        {
            case ACTION_OUTRO_01:
                Talk(TALK_OUTRO_01);
                events.ScheduleEvent(EVENT_OUTRO_01, Milliseconds(3000));
                break;
            case ACTION_OUTRO_02:
                Talk(TALK_OUTRO_02);
                break;
            default:
                break;
        }
    }

    void KilledUnit(Unit* /*who*/) override
    {
        Talk(TALK_KILLING);
    }

    void DamageTaken(Unit* /*killer*/, uint32& damage, DamageEffectType /*damageType*/, SpellInfo const* /*spellInfo*/) override
    {
        //We need to retire Haiyan and let the next encounter enter combat.
        if (int(me->GetHealth()) - int(damage) <= 0)
        {
            Talk(TALK_DEFEATED);
            damage = 0;
            me->SetReactState(REACT_PASSIVE);
            me->SetUnitFlag(UNIT_FLAG_IMMUNE_TO_PC);
            me->GetMotionMaster()->MoveTargetedHome();
            me->AttackStop();
            events.Reset();
            events.ScheduleEvent(EVENT_BOSS_RETIRE, Milliseconds(4000));
            if (InstanceScript* instance = me->GetInstanceScript())
                instance->SetData(TYPE_HAIYAN_RETIRED, 0);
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
                case EVENT_OUTRO_01:
                    if (InstanceScript* instance = me->GetInstanceScript())
                        instance->SetData(TYPE_OUTRO_03, 0);
                    break;
                case EVENT_TRAUMATIC_BLOW:
                    me->CastSpell(me->GetVictim(), SPELL_TRAUMATIC_BLOW, false);
                    events.ScheduleEvent(EVENT_TRAUMATIC_BLOW, Milliseconds(6000));
                    break;
                case EVENT_CONFLAGRATE:
                    me->CastSpell(me->GetVictim(), SPELL_CONFLAGRATE, false);
                    events.ScheduleEvent(EVENT_CONFLAGRATE, Milliseconds(10000));
                    events.ScheduleEvent(EVENT_CONFLAGRATE_2, Milliseconds(2000));
                    break;
                case EVENT_METEOR:
                    me->CastSpell(SelectTarget(SelectTargetMethod::Random), SPELL_METEOR, false);
                    events.ScheduleEvent(EVENT_METEOR, Milliseconds(30000));
                    break;
                case EVENT_BOSS_RETIRE:
                    if (InstanceScript* instance = me->GetInstanceScript())
                        instance->SetData(TYPE_ALL_ATTACK, 0);
                    break;
                case EVENT_CONFLAGRATE_2:
                    me->CastSpell(me->GetVictim(), SPELL_CONFLAGRATE_4, false);
                    break;
                default:
                    break;
            }
        }

        me->DoMeleeAttackIfReady();
    }
};

void AddSC_boss_trial_of_the_king()
{
    RegisterMogushanPalaceCreatureAI(mob_xian_the_weaponmaster_trigger);
    RegisterMogushanPalaceCreatureAI(boss_ming_the_cunning);
    RegisterMogushanPalaceCreatureAI(mob_whirling_dervish);
    RegisterMogushanPalaceCreatureAI(mob_adepts);
    RegisterMogushanPalaceCreatureAI(boss_kuai_the_brute);
    RegisterMogushanPalaceCreatureAI(mob_mu_shiba);
    RegisterMogushanPalaceCreatureAI(boss_haiyan_the_unstoppable);
}
