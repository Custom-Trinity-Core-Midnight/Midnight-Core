-- Mogu'shan Palace (map 994) — Дворец Могу'шан
-- Порт из MagicStorm-Legion (AshamaneProject/Firestorm) на TrinityCore Midnight 12.x API.
-- Механики: InstanceScript, скрипты боссов/существ, spell-скрипт spell_dart.
SET NAMES utf8mb4;

-- InstanceScript
INSERT INTO `instance_template` (`map`, `parent`, `script`) VALUES (994, 0, 'instance_mogu_shan_palace')
ON DUPLICATE KEY UPDATE `script` = VALUES(`script`);

-- Скрипты существ
UPDATE `creature_template` SET `ScriptName` = 'boss_gekkan', `AIName` = '' WHERE `entry` = 61243;
UPDATE `creature_template` SET `ScriptName` = 'mob_glintrok_ironhide', `AIName` = '' WHERE `entry` = 61337;
UPDATE `creature_template` SET `ScriptName` = 'mob_glintrok_skulker', `AIName` = '' WHERE `entry` = 61338;
UPDATE `creature_template` SET `ScriptName` = 'mob_glintrok_oracle', `AIName` = '' WHERE `entry` = 61339;
UPDATE `creature_template` SET `ScriptName` = 'mob_glintrok_hexxer', `AIName` = '' WHERE `entry` = 61340;
UPDATE `creature_template` SET `ScriptName` = 'boss_xin_the_weaponmaster', `AIName` = '' WHERE `entry` = 61398;
UPDATE `creature_template` SET `ScriptName` = 'mob_animated_staff', `AIName` = '' WHERE `entry` = 61433;
UPDATE `creature_template` SET `ScriptName` = 'boss_kuai_the_brute', `AIName` = '' WHERE `entry` = 61442;
UPDATE `creature_template` SET `ScriptName` = 'boss_ming_the_cunning', `AIName` = '' WHERE `entry` = 61444;
UPDATE `creature_template` SET `ScriptName` = 'boss_haiyan_the_unstoppable', `AIName` = '' WHERE `entry` = 61445;
UPDATE `creature_template` SET `ScriptName` = 'mob_adepts', `AIName` = '' WHERE `entry` IN (61447, 61449, 61450);
UPDATE `creature_template` SET `ScriptName` = 'mob_mu_shiba', `AIName` = '' WHERE `entry` = 61453;
UPDATE `creature_template` SET `ScriptName` = 'mob_whirling_dervish', `AIName` = '' WHERE `entry` = 61626;
UPDATE `creature_template` SET `ScriptName` = 'mob_xian_the_weaponmaster_trigger', `AIName` = '' WHERE `entry` = 61884;

-- spell_script_names для spell_dart (Stream of Blades / Dart)
DELETE FROM `spell_script_names` WHERE `ScriptName` = 'spell_dart';
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(119314, 'spell_dart'),
(119337, 'spell_dart'),
(120142, 'spell_dart'),
(123127, 'spell_dart'),
(123128, 'spell_dart'),
(124320, 'spell_dart'),
(124321, 'spell_dart');
