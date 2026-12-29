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
#include "Map.h"
#include "ScriptMgr.h"
#include "ScriptedCreature.h"
#include "SpellMgr.h"
#include "SpellScript.h"
#include "maisara_caverns.h"
#include "WorldStateMgr.h"

namespace Scripts::QuelThalas::MaisaraCaverns::MaisaraCaverns
{
    namespace Misc
    {
        static constexpr int32 PrisonersFreedWorldState = 29249;
        static constexpr uint8 AllPrisonersFreed        = 8;
    }

    static constexpr ObjectData creatureData[] =
    {
        { BOSS_MUROJIN,                DATA_MUROJIN                },
        { BOSS_NEKRAXX,                DATA_NEKRAXX                },
        { BOSS_VORDAZA,                DATA_VORDAZA                },
        { BOSS_RAKTUL_VESSEL_OF_SOULS, DATA_RAKTUL_VESSEL_OF_SOULS }
    };

    class instance_maisara_caverns : public InstanceMapScript
    {
    public:
        instance_maisara_caverns() : InstanceMapScript(MCScriptName, 2874) { }

        struct instance_maisara_caverns_InstanceMapScript : public InstanceScript
        {
            instance_maisara_caverns_InstanceMapScript(InstanceMap* map) : InstanceScript(map), _introState(NOT_STARTED)
            {
                SetHeaders(DataHeader);
                SetBossNumber(EncounterCount);
                LoadObjectData(creatureData, {});
            }

            void SetData(uint32 type, uint32 value) override
            {
                if (type == DATA_MUROJIN_AND_NEKRAXX_INTRO_STATE)
                    _introState = value;
            }

            uint32 GetData(uint32 type) const override
            {
                if (type == DATA_MUROJIN_AND_NEKRAXX_INTRO_STATE)
                    return _introState;
                return 0;
            }

        private:
            uint32 _introState;
        };

        InstanceScript* GetInstanceScript(InstanceMap* map) const override
        {
            return new instance_maisara_caverns_InstanceMapScript(map);
        }
    };

// WorldStateId - 29249
class worldstate_maisara_caverns_prisoners_freed : public WorldStateScript
{
public:
    worldstate_maisara_caverns_prisoners_freed() : WorldStateScript("worldstate_maisara_caverns_prisoners_freed") { }

    void OnValueChange(int32 /*worldStateId*/, int32 /*oldValue*/, int32 newValue, Map const* map)
    {
        if (newValue == Misc::AllPrisonersFreed)
        {
            InstanceScript* instanceScript = const_cast<Map*>(map)->ToInstanceMap()->GetInstanceScript();
            if (!instanceScript)
                return;

            Creature* nekraxx = instanceScript->GetCreature(DATA_NEKRAXX);
            if (!nekraxx)
                return;

            nekraxx->AI()->DoAction(ACTION_NEKRAXX_INTRO);
        }
    }
};

// 1259069 - Release Captive
class spell_maisara_caverns_release_captive : public SpellScript
{
    void HandleCast() const
    {
        InstanceScript* instance = GetCaster()->GetInstanceScript();
        if (!instance)
            return;

        uint8 const prisonersFreed = WorldStateMgr::GetValue(Misc::PrisonersFreedWorldState, GetCaster()->GetMap());
        instance->DoUpdateWorldState(Misc::PrisonersFreedWorldState, prisonersFreed + 1);
    }

    void Register() override
    {
        AfterCast += SpellCastFn(spell_maisara_caverns_release_captive::HandleCast);
    }
};
}

void AddSC_maisara_caverns()
{
    using namespace Scripts::QuelThalas::MaisaraCaverns::MaisaraCaverns;

    new instance_maisara_caverns();
    new worldstate_maisara_caverns_prisoners_freed();
    RegisterSpellScript(spell_maisara_caverns_release_captive);
}
