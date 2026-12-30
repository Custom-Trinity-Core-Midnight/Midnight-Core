-- Gilneas Chapter 3: spell/npc script bindings for zone_gilneas_city2
-- 2026-12-30, TrinityCore 4.3.4 (Midnight), Zworld
-- Registers: spell_iron_bomb_72247, spell_fly_back_72849, npc_tobias_mistmantle_43749
-- Phase 187/189/191 not touched here (needs Wowhead-confirmed quest/phase data).

DELETE FROM `spell_script_names` WHERE `spell_id` IN (72247, 72849);
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(72247, 'spell_iron_bomb_72247'),
(72849, 'spell_fly_back_72849');

-- Tobias Mistmantle 43749: keep existing template row; only bind the script name.
-- (Old INSERT with unknown KillCredit column broke the whole update — see error 1054.)
UPDATE `creature_template` SET `ScriptName` = 'npc_tobias_mistmantle_43749' WHERE `entry` = 43749;

-- Gorerot 38331 already has ScriptName in Zworld (from earlier update); ensure it stays.
UPDATE `creature_template` SET `ScriptName` = 'npc_gorerot_38331' WHERE `entry` = 38331;

-- Lorna Crowley 43727 (city3) — keep existing ScriptName if present; do not overwrite.
-- UPDATE `creature_template` SET `ScriptName` = 'npc_lorna_crowley_43727' WHERE `entry` = 43727;