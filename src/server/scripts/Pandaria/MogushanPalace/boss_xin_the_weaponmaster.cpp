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
#include <list>
#include "Containers.h"
#include "Creature.h"
#include "EventMap.h"
#include "InstanceScript.h"
#include "Map.h"
#include "MotionMaster.h"
#include "Player.h"
#include "ScriptMgr.h"
#include "ScriptedCreature.h"
#include "SpellInfo.h"
#include "SpellMgr.h"
#include "SpellScript.h"
#include "TemporarySummon.h"
#include "mogu_shan_palace.h"

struct boss_xin_the_weaponmaster : public BossAI
{
    enum eEvents
    {
        EVENT_RING_OF_FIRE          = 1,
        EVENT_HEURT                 = 2,
        EVENT_INCITING_ROAR         = 3,
        EVENT_SWORD_THROWER         = 4,
        EVENT_SWORD_THROWER_STOP    = 5,
        EVENT_AXES_ACTIVATE         = 6,
        EVENT_AXES_DESACTIVATE      = 7
    };

    enum eSpells
    {
        SPELL_HEURT         = 119684,
        SPELL_INCITING_ROAR = 122959,
    };

    boss_xin_the_weaponmaster(Creature* creature) : BossAI(creature, DATA_XIN_THE_WEAPONMASTER)
    {
        pInstance = creature->GetInstanceScript();
    }

    InstanceScript* pInstance;

    void Reset() override
    {
        _Reset();
        if (pInstance)
            pInstance->SetData(TYPE_ACTIVATE_SWORD, 0);

        events.Reset();
    }

    void JustEngagedWith(Unit* who) override
    {
        BossAI::JustEngagedWith(who);
        events.ScheduleEvent(EVENT_RING_OF_FIRE, Milliseconds(3000));
        events.ScheduleEvent(EVENT_HEURT, Milliseconds(urand(10000, 15000)));
        events.ScheduleEvent(EVENT_INCITING_ROAR, Milliseconds(urand(15000, 25000)));
        events.ScheduleEvent(EVENT_SWORD_THROWER, Milliseconds(30000));
        events.ScheduleEvent(EVENT_AXES_ACTIVATE, Milliseconds(15000));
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
                case EVENT_RING_OF_FIRE:
                    if (pInstance)
                        pInstance->SetData(TYPE_ACTIVATE_ANIMATED_STAFF, 0);
                    events.ScheduleEvent(EVENT_RING_OF_FIRE, Milliseconds(20000));
                    break;
                case EVENT_HEURT:
                    me->CastSpell(me, SPELL_HEURT, false);
                    events.ScheduleEvent(EVENT_HEURT, Milliseconds(urand(10000, 15000)));
                    break;
                case EVENT_INCITING_ROAR:
                    me->CastSpell(me, SPELL_INCITING_ROAR, false);
                    events.ScheduleEvent(EVENT_INCITING_ROAR, Milliseconds(30000));
                    break;
                case EVENT_SWORD_THROWER:
                    if (pInstance)
                        pInstance->SetData(TYPE_ACTIVATE_SWORD, 1);
                    events.ScheduleEvent(EVENT_SWORD_THROWER_STOP, Milliseconds(10000));
                    break;
                case EVENT_SWORD_THROWER_STOP:
                    if (pInstance)
                        pInstance->SetData(TYPE_ACTIVATE_SWORD, 0);
                    events.ScheduleEvent(EVENT_SWORD_THROWER, Milliseconds(20000));
                    break;
                case EVENT_AXES_ACTIVATE:
                    if (pInstance)
                        pInstance->SetData(TYPE_ACTIVATE_ANIMATED_AXE, 1);

                    events.ScheduleEvent(EVENT_AXES_DESACTIVATE, Milliseconds(10000));
                    break;
                case EVENT_AXES_DESACTIVATE:
                    if (pInstance)
                        pInstance->SetData(TYPE_ACTIVATE_ANIMATED_AXE, 0);

                    events.ScheduleEvent(EVENT_AXES_ACTIVATE, Milliseconds(15000));
                    break;
                default:
                    break;
            }
        }

        me->DoMeleeAttackIfReady();
    }
};

struct mob_animated_staff : public ScriptedAI
{
    enum eSpells
    {
        SPELL_RING_OF_FIRE_0 = 119544,
        SPELL_RING_OF_FIRE_1 = 119590,
    };

    enum eActions
    {
        ACTION_ACTIVATE,
    };

    enum eEvents
    {
        EVENT_SUMMON_RING_OF_FIRE = 1,
        EVENT_UNSUMMON = 2,
        EVENT_SUMMON_RING_TRIGGER = 3,
    };

    enum eCreatures
    {
        CREATURE_RING_OF_FIRE = 61499,
    };

    mob_animated_staff(Creature* creature) : ScriptedAI(creature)
    {
        me->SetDisplayId(42195);
        me->SetVirtualItem(0, 76364);
        me->SetHomePosition(me->GetPositionX(), me->GetPositionY(), me->GetPositionZ(), me->GetOrientation());
    }

    EventMap events;
    float _x;
    float _y;
    float point;

    void Reset() override
    {
        _x = 0.0f;
        _y = 0.0f;
        point = 0.0f;

        me->AddAura(SPELL_PERMANENT_FEIGN_DEATH, me);

        Position home = me->GetHomePosition();
        me->GetMotionMaster()->MovePoint(0, home);
    }

    void JustEngagedWith(Unit* /*who*/) override {}

    void DoAction(int32 action) override
    {
        switch (action)
        {
            case ACTION_ACTIVATE:
                me->RemoveAura(SPELL_PERMANENT_FEIGN_DEATH);
                events.ScheduleEvent(EVENT_SUMMON_RING_OF_FIRE, Milliseconds(500));
                break;
            default:
                break;
        }
    }

    void JustSummoned(Creature* summoned) override
    {
        if (summoned->GetEntry() == CREATURE_RING_OF_FIRE)
        {
            summoned->SetFaction(14);
            summoned->SetReactState(REACT_PASSIVE);
            summoned->AddAura(SPELL_RING_OF_FIRE_0, summoned);
        }
    }

    void UpdateAI(uint32 diff) override
    {
        events.Update(diff);

        while (uint32 eventId = events.ExecuteEvent())
        {
            switch (eventId)
            {
                case EVENT_SUMMON_RING_OF_FIRE:
                {
                    events.ScheduleEvent(EVENT_UNSUMMON, Milliseconds(9000));
                    Unit* target = nullptr;
                    std::list<Unit*> units;

                    Map::PlayerList const& playerList = me->GetMap()->GetPlayers();
                    for (MapReference const& ref : playerList)
                        if (Player* plr = ref.GetSource())
                            if (plr->IsAlive() && !plr->IsGameMaster())
                                units.push_back(plr);

                    if (units.empty())
                        return;

                    target = Trinity::Containers::SelectRandomContainerElement(units);
                    if (!target)
                        return;

                    me->GetMotionMaster()->MovePoint(0, target->GetPositionX(), target->GetPositionY(), target->GetPositionZ());
                    point = 0.0f;
                    _x = target->GetPositionX();
                    _y = target->GetPositionY();
                    events.ScheduleEvent(EVENT_SUMMON_RING_TRIGGER, Milliseconds(100));
                    break;
                }
                case EVENT_UNSUMMON:
                    Reset();
                    break;
                case EVENT_SUMMON_RING_TRIGGER:
                {
                    if (point >= 11)
                    {
                        if (TempSummon* tmp = me->SummonCreature(CREATURE_RING_OF_FIRE, _x, _y, me->GetMap()->GetHeight(me->GetPhaseShift(), _x, _y, me->GetPositionZ()), 0.0f, TEMPSUMMON_TIMED_OR_DEAD_DESPAWN, Milliseconds(10000)))
                        {
                            tmp->RemoveAura(SPELL_RING_OF_FIRE_0);
                            tmp->CastSpell(tmp, SPELL_RING_OF_FIRE_1, false);
                        }
                        return;
                    }

                    float x = _x + 5.0f * std::cos(point * M_PI / 5);
                    float y = _y + 5.0f * std::sin(point * M_PI / 5);
                    me->SummonCreature(CREATURE_RING_OF_FIRE, x, y, me->GetMap()->GetHeight(me->GetPhaseShift(), x, y, me->GetPositionZ()), 0.0f, TEMPSUMMON_TIMED_OR_DEAD_DESPAWN, Milliseconds(10000));
                    ++point;
                    events.ScheduleEvent(EVENT_SUMMON_RING_TRIGGER, Milliseconds(400));
                    break;
                }
                default:
                    break;
            }
        }
    }
};

class OnlyTriggerInFrontPredicate
{
    public:
        explicit OnlyTriggerInFrontPredicate(Unit* caster) : _caster(caster) {}

        bool operator()(WorldObject* target)
        {
            return target->GetEntry() != 59481 || !_caster->isInFront(target, (float)M_PI / 5) || target->GetGUID() == _caster->GetGUID();
        }

    private:
        Unit* _caster;
};

class spell_dart : public SpellScript
{
    PrepareSpellScript(spell_dart);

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
        if (!GetCaster())
            return;

        if (targetList.empty())
        {
            FinishCast(SPELL_FAILED_NO_VALID_TARGETS);
            return;
        }

        //Select the two targets.
        std::list<WorldObject*> targets = targetList;
        targetList.remove_if(OnlyTriggerInFrontPredicate(GetCaster()));

        //See if we intersect with any players.
        for (WorldObject* object : targets)
        {
            if (object->ToPlayer())
            {
                for (WorldObject* trigger : targetList)
                {
                    if (object->IsInBetween(GetCaster(), trigger, 2.0f))
                    {
                        SpellInfo const* damageSpell = sSpellMgr->GetSpellInfo(SPELL_THROW_DAMAGE, DIFFICULTY_NONE);
                        if (!damageSpell)
                            continue;

                        Unit::DealDamage(GetCaster(), object->ToPlayer(), static_cast<uint32>(damageSpell->GetEffect(EFFECT_0).BasePoints),
                            nullptr, SPELL_DIRECT_DAMAGE, SPELL_SCHOOL_MASK_NORMAL, damageSpell, true);
                    }
                }
            }
        }
    }

    void Register() override
    {
        switch (m_scriptSpellId)
        {
            case 119337:
            case 119314:
            case 123127:
            case 123128:
            case 124320:
            case 124321:
                OnObjectAreaTargetSelect += SpellObjectAreaTargetSelectFn(spell_dart::SelectTargets, EFFECT_0, TARGET_UNIT_SRC_AREA_ENTRY);
                break;
            case 120142:
                OnObjectAreaTargetSelect += SpellObjectAreaTargetSelectFn(spell_dart::SelectTargets, EFFECT_0, TARGET_UNIT_SRC_AREA_ENEMY);
                break;
            default:
                OnObjectAreaTargetSelect += SpellObjectAreaTargetSelectFn(spell_dart::SelectTargets, EFFECT_0, TARGET_UNIT_CONE_CASTER_TO_DEST_ENEMY);
                break;
        }
    }
};

void AddSC_boss_xin_the_weaponmaster()
{
    RegisterMogushanPalaceCreatureAI(boss_xin_the_weaponmaster);
    RegisterMogushanPalaceCreatureAI(mob_animated_staff);
    RegisterSpellScript(spell_dart);
}
