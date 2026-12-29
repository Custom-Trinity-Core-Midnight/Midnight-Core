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

#ifndef DEF_SPOREFALL_H_
#define DEF_SPOREFALL_H_

#include "CreatureAIImpl.h"

#define SFScriptName "instance_sporefall"
#define DataHeader "Sporefall"

uint32 const EncounterCount = 1;

enum SporefallDataTypes : uint32
{
    // Encounters
    DATA_ROTMIR = 0
};

enum SporefallCreatureIds : uint32
{
    // Boss
    BOSS_ROTMIR         = 254176,

    // Adds
    NPC_SHROOMLING      = 238696,
    NPC_SPORECAP        = 238699,
    NPC_FUNGLING        = 239020,
    NPC_BURSTING_SHROOM = 238853,
    NPC_DOOM_SHROOM     = 239057,
    NPC_BOOM_SHROOM     = 239095
};

template <class AI, class T>
inline AI* GetSporefallAI(T* obj)
{
    return GetInstanceAI<AI>(obj, SFScriptName);
}

#define RegisterSporefallCreatureAI(ai_name) RegisterCreatureAIWithFactory(ai_name, GetSporefallAI)

#endif
