-- Кампания 300 «Оплот друидов» — механики существ (world DB)
-- Секции: creature_template_spell, smart_scripts, creature_template (AIName/ScriptName), spell_script_names
-- Сгенерировано build_server_impl.py 2026_12_26; репозиторий TrinityCore2 не изменялся
SET NAMES utf8mb4;
-- smart_scripts (SmartAI, source_type=0): 2 строк
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (101061);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(101061,0,0,0,NULL,54,0,100,0,0,0,0,0,0,NULL,80,10106100,0,0,0,0,0,0,NULL,1,0,0,0,0,NULL,0,0,0,0,'On just summoned - Self: Start timed action list id #Archdruid Hamuul Runetotem #0 (10106100) (update out of combat)'),
(101061,0,1,0,NULL,19,0,100,0,40643,0,0,0,0,NULL,80,10106101,0,0,0,0,0,0,NULL,1,0,0,0,0,NULL,0,0,0,0,'On player accepted quest A Summons From Moonglade (40643) - Self: Start timed action list id #Archdruid Hamuul Runetotem #1 (10106101) (update out of combat)');

-- creature_template: AIName / ScriptName
UPDATE `creature_template` SET `ScriptName`='boss_dargrul_the_underking' WHERE `entry`=91007;
UPDATE `creature_template` SET `ScriptName`='boss_odyn_hov' WHERE `entry`=95676;
UPDATE `creature_template` SET `ScriptName`='boss_wrath_of_azshara' WHERE `entry`=96028;
UPDATE `creature_template` SET `ScriptName`='boss_shade_of_xavius' WHERE `entry`=99192;
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=101061;
UPDATE `creature_template` SET `ScriptName`='boss_xavius' WHERE `entry`=103769;
