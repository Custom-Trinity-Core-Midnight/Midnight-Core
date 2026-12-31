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

#ifndef DEF_TEMPLE_OF_SETHRALISS_H_
#define DEF_TEMPLE_OF_SETHRALISS_H_

#include "CreatureAIImpl.h"

#define DataHeader "TempleOfSethraliss"
#define TempleOfSethralissScriptName "instance_temple_of_sethraliss"

uint32 const EncounterCount = 4;

enum TempleOfSethralissDataTypes
{
    // Encounters
    DATA_ADDERIS_ASPIX              = 0,
    DATA_MEREKTHA,
    DATA_GALVAZZT,
    DATA_AVATAR_OF_SETHRALISS,

    // Additional data
    DATA_AVATAR_GUID,
    DATA_BAZAAR_EYES_ENERGIZED,
    DATA_BAZAAR_GATE
};

enum TempleOfSethralissGameObjectIds
{
    GO_BAZAAR_GATE                  = 292399
};

enum TempleOfSethralissWorldStates
{
    WORLD_STATE_BAZAAR_EYES_ENERGIZED = 18770
};

uint8 const BazaarEyesRequired = 2;

enum TempleOfSethralissCreatureIds
{
    // Bosses
    BOSS_ADDERIS                    = 133379,
    BOSS_ASPIX                      = 133944,
    BOSS_MEREKTHA                   = 133384,
    BOSS_GALVAZZT                   = 133389,
    BOSS_AVATAR_OF_SETHRALISS       = 133392,

    NPC_HEART_OF_SETHRALISS         = 135641,
    NPC_HEART_GUARDIAN              = 139946,
    NPC_ENERGY_FRAGMENT             = 142929,
    NPC_TWISTED_HEXXER              = 136250,
    NPC_PLAGUE_DOCTOR               = 139949,
    NPC_PLAGUE_TOAD                 = 137233,
    NPC_PLAGUE_TOAD_2               = 146697,
    NPC_POISONOUS_VIPER             = 135562,
    NPC_POLARIZED_SPIRE             = 139131,

    // Merektha eggs
    NPC_EGG_1                       = 134378,
    NPC_EGG_2                       = 134516,
    NPC_EGG_3                       = 134517,
    NPC_EGG_4                       = 135560,
    NPC_EGG_5                       = 135849,
    NPC_EGG_SOLID                   = 139300
};

template <class AI, class T>
inline AI* GetTempleOfSethralissAI(T* obj)
{
    return GetInstanceAI<AI>(obj, TempleOfSethralissScriptName);
}

#define RegisterTempleOfSethralissCreatureAI(ai_name) RegisterCreatureAIWithFactory(ai_name, GetTempleOfSethralissAI)

#endif
