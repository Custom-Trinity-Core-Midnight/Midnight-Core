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

#include "InstanceScript.h"
#include "ScriptMgr.h"
#include "temple_of_sethraliss.h"

static constexpr ObjectData creatureData[] =
{
    { BOSS_ADDERIS,                 DATA_ADDERIS_ASPIX              },
    { BOSS_ASPIX,                   DATA_ADDERIS_ASPIX              },
    { BOSS_MEREKTHA,                DATA_MEREKTHA                   },
    { BOSS_GALVAZZT,                DATA_GALVAZZT                   },
    { BOSS_AVATAR_OF_SETHRALISS,    DATA_AVATAR_OF_SETHRALISS       },
};

static constexpr DungeonEncounterData encounters[] =
{
    { DATA_ADDERIS_ASPIX,           {{ 2124 }} },
    { DATA_MEREKTHA,                {{ 2125 }} },
    { DATA_GALVAZZT,                {{ 2126 }} },
    { DATA_AVATAR_OF_SETHRALISS,    {{ 2127 }} },
};

class instance_temple_of_sethraliss : public InstanceMapScript
{
public:
    instance_temple_of_sethraliss() : InstanceMapScript(TempleOfSethralissScriptName, 1877) { }

    struct instance_temple_of_sethraliss_InstanceMapScript : public InstanceScript
    {
        instance_temple_of_sethraliss_InstanceMapScript(InstanceMap* map) : InstanceScript(map), _avatarGUID(ObjectGuid::Empty)
        {
            SetHeaders(DataHeader);
            SetBossNumber(EncounterCount);
            LoadObjectData(creatureData, {});
            LoadDungeonEncounterData(encounters);
        }

        void OnCreatureCreate(Creature* creature) override
        {
            InstanceScript::OnCreatureCreate(creature);

            if (creature->GetEntry() == BOSS_AVATAR_OF_SETHRALISS)
                _avatarGUID = creature->GetGUID();
        }

        ObjectGuid GetGuidData(uint32 type) const override
        {
            if (type == DATA_AVATAR_GUID)
                return _avatarGUID;

            return InstanceScript::GetGuidData(type);
        }

    private:
        ObjectGuid _avatarGUID;
    };

    InstanceScript* GetInstanceScript(InstanceMap* map) const override
    {
        return new instance_temple_of_sethraliss_InstanceMapScript(map);
    }
};

void AddSC_instance_temple_of_sethraliss()
{
    new instance_temple_of_sethraliss();
}
