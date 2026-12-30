// Gilneas Chapter 3: Battle for Gilneas City - quest 24904 support
// Sources: Wowhead Live 12.1.7 quest=24904 (kill Gorerot, Battle for Gilneas City complete)
// Ported from legacy zone_gilneas_city3.cpp.disabled (spell_iron_bomb_72247, spell_fly_back_72849, npc_tobias_mistmantle_43749)
// API-адаптация под TrinityCore 4.3.4: EventMap::ScheduleEvent c Milliseconds, FindNearestCreature, ObjectAccessor::GetCreature, SetFlag/RemoveFlag UNIT_NPC_FLAG_SPELLCLICK
#include "ScriptMgr.h"
#include "ScriptedCreature.h"
#include "Player.h"
#include "Creature.h"
#include "SpellInfo.h"
#include "SpellScript.h"
#include "ObjectAccessor.h"
#include "Unit.h"
#include "GameObject.h"
#include "GameObjectAI.h"
#include "Transport.h"
#include "Map.h"
#include "Containers.h"

enum GilneasCity2Data : uint32
{
    QUEST_THE_BATTLE_FOR_GILNEAS_CITY = 24904,
    NPC_GOREROT                       = 38331,
    NPC_BATTLE_CITY_COMPLETE_CREDIT   = 38854,

    // spell_iron_bomb_72247 (legacy port)
    SPELL_IRON_BOMB_72247             = 72247,
    SPELL_FLY_BACK_72849              = 72849,

    // npc_tobias_mistmantle_43749 (legacy port)
    NPC_TOBIAS_MISTMANTLE_43749       = 43749,
    NPC_HIPPOGRYPH                    = 43751,
    GO_WORGEN_GUNSHIP                 = 195327,
    QUEST_ENDGAME                     = 26706,

    EVENT_INIT_TARGET                 = 300,
    EVENT_TALK_PART_00                = 301,
    EVENT_TALK_PART_02                = 302,
    EVENT_TALK_PART_03                = 303,
    EVENT_TALK_PART_04                = 304,
    EVENT_MAKE_SHOWFIGHT              = 305,
    EVENT_START_SHOWFIGHT             = 306,
    EVENT_FLOOR_IS_ONE_REMAIN         = 307,
    EVENT_FLOOR_IS_CLEAN              = 308,
    EVENT_START_ROPE_PART             = 309,

    ACTION_EVENT_ID_25663             = 25663,
    ACTION_EVENT_ID_25664             = 25664,
    ACTION_EVENT_ID_25670             = 25670,
    ACTION_EVENT_ID_25727             = 25727,
};

class npc_gorerot_38331 : public CreatureScript
{
public:
    npc_gorerot_38331() : CreatureScript("npc_gorerot_38331") { }

    struct npc_gorerot_38331AI : public ScriptedAI
    {
        explicit npc_gorerot_38331AI(Creature* creature) : ScriptedAI(creature) { }

        void JustDied(Unit* /*killer*/) override
        {
            std::list<Player*> players;
            me->GetPlayerListInGrid(players, 100.0f, true);
            for (Player* player : players)
            {
                if (player->GetQuestStatus(QUEST_THE_BATTLE_FOR_GILNEAS_CITY) == QUEST_STATUS_INCOMPLETE)
                    player->KilledMonsterCredit(NPC_BATTLE_CITY_COMPLETE_CREDIT, me->GetGUID());
            }
        }
    };

    CreatureAI* GetAI(Creature* creature) const override
    {
        return new npc_gorerot_38331AI(creature);
    }
};

// 72247 - Iron Bomb (legacy port, adapted)
class spell_iron_bomb_72247 : public SpellScriptLoader
{
public:
    spell_iron_bomb_72247() : SpellScriptLoader("spell_iron_bomb_72247") { }

    class spell_iron_bomb_72247_SpellScript : public SpellScript
    {
        PrepareSpellScript(spell_iron_bomb_72247_SpellScript);

        bool Validate(SpellInfo const* /*spellInfo*/) override
        {
            return ValidateSpellInfo({ SPELL_IRON_BOMB_72247 });
        }

        void FilterTargets(std::list<WorldObject*>& targets)
        {
            targets.remove_if([](WorldObject* target)
            {
                if (Unit* unit = target->ToUnit())
                    return unit->IsFriendlyTo(unit);
                return false;
            });
        }

        void Register() override
        {
            OnObjectAreaTargetSelect += SpellObjectAreaTargetSelectFn(spell_iron_bomb_72247_SpellScript::FilterTargets, EFFECT_0, TARGET_UNIT_DEST_AREA_ENTRY);
        }
    };

    SpellScript* GetSpellScript() const override
    {
        return new spell_iron_bomb_72247_SpellScript();
    }
};

// 72849 - Fly Back (legacy port, adapted)
class spell_fly_back_72849 : public SpellScriptLoader
{
public:
    spell_fly_back_72849() : SpellScriptLoader("spell_fly_back_72849") { }

    class spell_fly_back_72849_SpellScript : public SpellScript
    {
        PrepareSpellScript(spell_fly_back_72849_SpellScript);

        bool Validate(SpellInfo const* /*spellInfo*/) override
        {
            return ValidateSpellInfo({ SPELL_FLY_BACK_72849 });
        }

        void HandleScript(SpellEffIndex /*effIndex*/)
        {
            if (Creature* caster = GetCaster()->ToCreature())
            {
                caster->SetSpeed(MOVE_FLIGHT, 6.0f);
                caster->GetMotionMaster()->MovePath(3854003, false);
            }
        }

        void Register() override
        {
            OnEffectHitTarget += SpellEffectFn(spell_fly_back_72849_SpellScript::HandleScript, EFFECT_0, SPELL_EFFECT_DUMMY);
        }
    };

    SpellScript* GetSpellScript() const override
    {
        return new spell_fly_back_72849_SpellScript();
    }
};

// 43749 - Tobias Mistmantle (legacy port, adapted)
class npc_tobias_mistmantle_43749 : public CreatureScript
{
public:
    npc_tobias_mistmantle_43749() : CreatureScript("npc_tobias_mistmantle_43749") { }

    struct npc_tobias_mistmantle_43749AI : public ScriptedAI
    {
        npc_tobias_mistmantle_43749AI(Creature* creature) : ScriptedAI(creature) { Initialize(); }

        EventMap m_events;
        ObjectGuid   m_gunshipGUID;
        uint32   m_gunshipEventId;
        std::list<ObjectGuid> m_hippoList;

        void Initialize()
        {
            m_gunshipGUID = ObjectGuid::Empty;
            m_gunshipEventId = 0;
            m_events.ScheduleEvent(EVENT_INIT_TARGET, Milliseconds(1000));
        }

        void DoAction(int32 param) override
        {
            switch (param)
            {
            case ACTION_EVENT_ID_25663:
            case ACTION_EVENT_ID_25727:
                m_events.Reset();
                m_events.RescheduleEvent(EVENT_TALK_PART_00, Milliseconds(10));
                break;
            case ACTION_EVENT_ID_25670:
                m_events.ScheduleEvent(EVENT_TALK_PART_02, Milliseconds(10));
                m_events.RescheduleEvent(EVENT_TALK_PART_03, Milliseconds(30000));
                m_events.RescheduleEvent(EVENT_TALK_PART_04, Milliseconds(60000));
                break;
            case ACTION_EVENT_ID_25664:
                m_events.ScheduleEvent(EVENT_TALK_PART_02, Milliseconds(10));
                m_events.RescheduleEvent(EVENT_TALK_PART_03, Milliseconds(40000));
                m_events.RescheduleEvent(EVENT_TALK_PART_04, Milliseconds(80000));
                break;
            }
        }

        void UpdateAI(uint32 diff) override
        {
            m_events.Update(diff);

            while (uint32 eventId = m_events.ExecuteEvent())
            {
                switch (eventId)
                {
                case EVENT_INIT_TARGET:
                {
                    if (!m_gunshipGUID)
                        FindWorgenGunshipWorldwide();

                    if (GameObject* ship = ObjectAccessor::GetGameObject(*me, m_gunshipGUID))
                    {
                        m_gunshipGUID = ship->GetGUID();
                        ship->AI()->SetGUID(me->GetGUID(), me->GetEntry());
                        break;
                    }
                    m_events.ScheduleEvent(EVENT_INIT_TARGET, Milliseconds(1000));
                    break;
                }
                case EVENT_TALK_PART_02:
                case EVENT_TALK_PART_03:
                case EVENT_TALK_PART_04:
                {
                    Talk(1);
                    SetHippoSpellClick(false);
                    break;
                }
                case EVENT_TALK_PART_00:
                {
                    if (CheckPlayerForQuest() && CheckIsGunshipReady())
                    {
                        SetHippoSpellClick(true);
                        Talk(0);
                    }
                    else
                    {
                        SetHippoSpellClick(false);
                        Talk(1);
                    }
                    break;
                }
                default:
                    break;
                }
            }

            if (!UpdateVictim())
                return;
            else
                me->DoMeleeAttackIfReady();
        }

        void FindNearestHippogryphs()
        {
            m_hippoList.clear();
            std::list<Creature*> hippoList;
            me->GetCreatureListWithEntryInGrid(hippoList, NPC_HIPPOGRYPH, 25.0f);
            for (std::list<Creature*>::iterator itr = hippoList.begin(); itr != hippoList.end(); ++itr)
                m_hippoList.push_back((*itr)->GetGUID());
        }

        void SetHippoSpellClick(bool value)
        {
            if (m_hippoList.empty())
            {
                std::list<Creature*> hippoList;
                me->GetCreatureListWithEntryInGrid(hippoList, NPC_HIPPOGRYPH, 15.0f);
                for (std::list<Creature*>::const_iterator itr = hippoList.begin(); itr != hippoList.end(); ++itr)
                    if (Creature* hippo = (*itr))
                        m_hippoList.push_back(hippo->GetGUID());
            }

            for (std::list<ObjectGuid>::iterator itr = m_hippoList.begin(); itr != m_hippoList.end(); ++itr)
                if (Creature* hippo = ObjectAccessor::GetCreature(*me, (*itr)))
                {
                    if (value)
                        hippo->SetNpcFlag(UNIT_NPC_FLAG_SPELLCLICK);
                    else
                        hippo->RemoveNpcFlag(UNIT_NPC_FLAG_SPELLCLICK);
                }
        }

        bool CheckPlayerForQuest()
        {
            std::list<Player*> playerList;
            me->GetPlayerListInGrid(playerList, 25.0f, true);
            for (std::list<Player*>::iterator itr = playerList.begin(); itr != playerList.end(); ++itr)
                if ((*itr)->GetQuestStatus(QUEST_ENDGAME) == QUEST_STATUS_INCOMPLETE)
                    return true;
            return false;
        }

        class GunshipSearchWorker
        {
        public:
            GunshipSearchWorker(ObjectGuid* gunshipGuid) : m_gunshipGuid(gunshipGuid) { }

            void Visit(std::unordered_map<ObjectGuid, GameObject*>& gameObjectMap)
            {
                for (auto const& p : gameObjectMap)
                    if (p.second->IsInWorld() && p.second->GetEntry() == GO_WORGEN_GUNSHIP)
                        *m_gunshipGuid = p.first;
            }

            template<class T>
            void Visit(std::unordered_map<ObjectGuid, T*>&) { }
        private:
            ObjectGuid* m_gunshipGuid;
        };

        void FindWorgenGunshipWorldwide()
        {
            GunshipSearchWorker worker(&m_gunshipGUID);
            TypeContainerVisitor<GunshipSearchWorker, MapStoredObjectTypesContainer> visitor(worker);
            visitor.Visit(me->GetMap()->GetObjectsStore());
        }

        bool CheckIsGunshipReady()
        {
            if (GameObject* ship = ObjectAccessor::GetGameObject(*me, m_gunshipGUID))
                if (Transport* transport = ship->ToTransport())
                {
                    uint32 count = transport->GetPassengers().size();
                    return (count >= 39) ? true : false;
                }
            return false;
        }
    };

    CreatureAI* GetAI(Creature* creature) const override
    {
        return new npc_tobias_mistmantle_43749AI(creature);
    }
};

void AddSC_zone_gilneas_city2()
{
    new npc_gorerot_38331();
    new spell_iron_bomb_72247();
    new spell_fly_back_72849();
    new npc_tobias_mistmantle_43749();
}