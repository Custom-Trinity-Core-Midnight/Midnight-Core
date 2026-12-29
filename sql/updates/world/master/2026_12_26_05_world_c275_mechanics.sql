-- Кампания 275 «Азсуна» — механики существ (world DB)
-- Секции: creature_template_spell, smart_scripts, creature_template (AIName/ScriptName), spell_script_names
-- Сгенерировано build_server_impl.py 2026_12_26; репозиторий TrinityCore2 не изменялся
SET NAMES utf8mb4;
-- smart_scripts (SmartAI, source_type=0): 2 строк
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (91419);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(91419,0,0,0,NULL,19,0,100,0,37657,0,0,0,0,NULL,1,0,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'Mr. Shackle - on quest 37657 accepted - Say text 0'),
(91419,0,1,0,NULL,10,0,100,0,1,40,180000,300000,1,NULL,1,1,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'Mr. Shackle - On LoS with Player Near - Say text 1');

-- creature_template: AIName / ScriptName
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=89283;
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=91419;
UPDATE `creature_template` SET `ScriptName`='boss_warlord_parjesh' WHERE `entry`=91784;
UPDATE `creature_template` SET `ScriptName`='boss_wrath_of_azshara' WHERE `entry`=96028;
