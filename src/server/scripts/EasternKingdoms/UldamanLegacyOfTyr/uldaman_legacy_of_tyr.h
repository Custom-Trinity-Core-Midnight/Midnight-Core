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

#ifndef ULDAMAN_LEGACY_OF_TYR_H
#define ULDAMAN_LEGACY_OF_TYR_H

#include "CreatureAIImpl.h"

#define UldamanLegacyOfTyrScriptName "instance_uldaman_legacy_of_tyr"

enum UldamanLegacyOfTyrData : uint32
{
    DATA_BROMACH                = 0,
    DATA_EMBERON                = 1,
    DATA_CHRONO_LORD_DEIOS      = 2,
    DATA_THE_LOST_DWARVES       = 3
};

enum UldamanLegacyOfTyrCreatures : uint32
{
    BOSS_OLAF                   = 184580,
    BOSS_BAELOG                 = 184581,
    BOSS_ERIK_THE_SWIFT         = 184582
};

#define RegisterUldamanLegacyOfTyrCreatureAI(ai_name) RegisterCreatureAI(ai_name)

#endif
