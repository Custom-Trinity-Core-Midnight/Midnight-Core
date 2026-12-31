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
#include "ScriptedCreature.h"
#include "temple_of_sethraliss.h"

enum AvatarOfSethralissSpells
{
    SPELL_TAINTED = 274148
};

enum AvatarOfSethralissTexts
{
    SAY_RESTORE_ME          = 0,
    SAY_NO_LONGER_TAINTED   = 1,
    SAY_DOMINION            = 2,
    SAY_JOINS_YOU           = 3,
    SAY_STORM_BROKEN        = 4
};

// 133392 - Avatar of Sethraliss
struct npc_avatar_of_sethraliss : public ScriptedAI
{
    explicit npc_avatar_of_sethraliss(Creature* creature) : ScriptedAI(creature), _started(false), _restored(false) { }

    void JustAppeared() override
    {
        _started = false;
        _restored = false;

        if (me->IsFullHealth())
            me->SetHealth(me->CountPctFromMaxHealth(1));
    }

    void UpdateAI(uint32 /*diff*/) override
    {
        if (_restored)
            return;

        if (!_started)
        {
            if (Player* player = me->SelectNearestPlayer(60.0f))
            {
                _started = true;
                Talk(SAY_RESTORE_ME);
                if (InstanceScript* instance = me->GetInstanceScript())
                    instance->SetBossState(DATA_AVATAR_OF_SETHRALISS, IN_PROGRESS);
            }
        }

        if (me->IsFullHealth())
        {
            _restored = true;
            Talk(SAY_DOMINION);
            Talk(SAY_STORM_BROKEN);
            if (InstanceScript* instance = me->GetInstanceScript())
                instance->SetBossState(DATA_AVATAR_OF_SETHRALISS, DONE);
        }
    }

private:
    bool _started;
    bool _restored;
};

void AddSC_boss_avatar_of_sethraliss()
{
    RegisterTempleOfSethralissCreatureAI(npc_avatar_of_sethraliss);
}
