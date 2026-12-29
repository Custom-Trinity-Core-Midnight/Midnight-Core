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

#include "AreaBoundary.h"
#include "InstanceScript.h"
#include "ScriptMgr.h"
#include "sporefall.h"

static constexpr ObjectData creatureData[] =
{
    { BOSS_ROTMIR, DATA_ROTMIR }
};

static constexpr DungeonEncounterData const encounters[] =
{
    { DATA_ROTMIR, {{ 3159 }} }
};

class instance_sporefall : public InstanceMapScript
{
public:
    instance_sporefall() : InstanceMapScript(SFScriptName, 1592) { }

    struct instance_sporefall_InstanceMapScript : public InstanceScript
    {
        instance_sporefall_InstanceMapScript(InstanceMap* map) : InstanceScript(map)
        {
            SetHeaders(DataHeader);
            SetBossNumber(EncounterCount);
            LoadObjectData(creatureData, {});
            LoadDungeonEncounterData(encounters);
        }
    };

    InstanceScript* GetInstanceScript(InstanceMap* map) const override
    {
        return new instance_sporefall_InstanceMapScript(map);
    }
};

void AddSC_instance_sporefall()
{
    new instance_sporefall();
}
