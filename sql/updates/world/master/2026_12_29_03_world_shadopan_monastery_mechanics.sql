-- Shado-Pan Monastery (map 959) — Монастырь Шадо-Пан
-- Порт из MagicStorm-Legion (AshamaneProject/Firestorm) на TrinityCore Midnight 12.x API.
-- Механики: InstanceScript, скрипты боссов/существ, spell-скрипты, area triggers.
SET NAMES utf8mb4;

-- InstanceScript
INSERT INTO `instance_template` (`map`, `parent`, `script`) VALUES (959, 0, 'instance_shadopan_monastery')
ON DUPLICATE KEY UPDATE `script` = VALUES(`script`);

-- Скрипты существ
UPDATE `creature_template` SET `ScriptName` = 'boss_gu_cloudstrike'      WHERE `entry` = 56747;
UPDATE `creature_template` SET `ScriptName` = 'npc_azure_serpent'        WHERE `entry` = 56754;
UPDATE `creature_template` SET `ScriptName` = 'boss_master_snowdrift'    WHERE `entry` = 56541;
UPDATE `creature_template` SET `ScriptName` = 'npc_snowdrift_novice'     WHERE `entry` = 56395;
UPDATE `creature_template` SET `ScriptName` = 'npc_snowdrift_miniboss'   WHERE `entry` IN (56472, 56473);
UPDATE `creature_template` SET `ScriptName` = 'npc_snowdrift_clone'      WHERE `entry` = 56713;
UPDATE `creature_template` SET `ScriptName` = 'npc_snowdrift_fireball'   WHERE `entry` = 59225;
UPDATE `creature_template` SET `ScriptName` = 'boss_sha_of_violence'     WHERE `entry` = 56719;
UPDATE `creature_template` SET `ScriptName` = 'boss_taran_zhu'           WHERE `entry` = 56884;
UPDATE `creature_template` SET `ScriptName` = 'npc_gripping_hatred'      WHERE `entry` = 59804;
UPDATE `creature_template` SET `ScriptName` = 'npc_shadopan_ambusher'    WHERE `entry` = 59752;
UPDATE `creature_template` SET `ScriptName` = 'npc_shadopan_archery'     WHERE `entry` IN (64549, 56767);
UPDATE `creature_template` SET `ScriptName` = 'npc_shadopan_hatred'      WHERE `entry` IN (58803, 58807, 58810);

-- spell_script_names
DELETE FROM `spell_script_names` WHERE `ScriptName` IN
('spell_kill_guardians', 'spell_overcharged_soul_damage', 'spell_taran_zhu_hate',
 'spell_taran_zhu_meditation', 'spell_taran_zhu_grip_of_hate', 'spell_shadopan_apparitions');
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(114927, 'spell_kill_guardians'),
(111129, 'spell_overcharged_soul_damage'),
(107085, 'spell_taran_zhu_hate'),
(107200, 'spell_taran_zhu_meditation'),
(115010, 'spell_taran_zhu_grip_of_hate'),
(111698, 'spell_shadopan_apparitions');

-- Примечание: привязки spell_shadopan_explosion (EFFECT_0 SPELL_AURA_DUMMY, каст 106966 при снятии по смерти)
-- и areatrigger at_gu_intro в DB2 Midnight не подтверждены; строки не добавлены до проверки в игре.

-- areatrigger_scripts (арчери-триггеры из shadopan_monastery.cpp)
DELETE FROM `areatrigger_scripts` WHERE `ScriptName` = 'areatrigger_at_shadopan_archery';
INSERT INTO `areatrigger_scripts` (`entry`, `ScriptName`) VALUES
(8271, 'areatrigger_at_shadopan_archery'),
(8272, 'areatrigger_at_shadopan_archery'),
(7121, 'areatrigger_at_shadopan_archery'),
(7126, 'areatrigger_at_shadopan_archery');
