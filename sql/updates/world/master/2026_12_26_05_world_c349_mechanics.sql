-- Кампания 349 «Обещание завтрашнего дня» — механики существ (world DB)
-- Секции: creature_template_spell, smart_scripts, creature_template (AIName/ScriptName), spell_script_names
-- Сгенерировано build_server_impl.py 2026_12_26; репозиторий TrinityCore2 не изменялся
SET NAMES utf8mb4;
-- creature_template_spell (способности существ): 12 строк
DELETE FROM `creature_template_spell` WHERE `CreatureID` IN (16802,264183);
INSERT INTO `creature_template_spell` (`CreatureID`,`Index`,`Spell`,`VerifiedBuild`) VALUES
(16802,0,59715,41031),
(16802,1,15284,41031),
(16802,2,33385,41031),
(16802,3,33384,41031),
(264183,0,1248109,69497),
(264183,1,1289267,69497),
(264183,2,1291717,69497),
(264183,3,1291903,69497),
(264183,4,1292001,69497),
(264183,5,1292020,69497),
(264183,6,1292023,69497),
(264183,7,1604,69497);

-- smart_scripts (SmartAI, source_type=0): 7 строк
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (248567,264183);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(248567,0,0,0,NULL,4,0,100,0,0,0,0,0,0,NULL,1,0,0,0,0,0,0,0,NULL,1,0,0,0,0,NULL,0,0,0,0,'kindojan: reconstructed (author) - Valeera on aggro: sigh (BText 303772)'),
(264183,0,0,0,'208',0,0,100,0,2000,4500,9000,14000,0,NULL,11,1289267,0,0,0,0,0,0,NULL,2,0,0,0,0,NULL,0,0,0,0,'Джун''ала - Cast Каскад гнили'),
(264183,0,1,0,'208',0,0,100,0,3200,5700,11500,16500,0,NULL,11,1291717,0,0,0,0,0,0,NULL,2,0,0,0,0,NULL,0,0,0,0,'Джун''ала - Cast Запретный ритуал'),
(264183,0,2,0,'208',0,0,100,0,4400,6900,14000,19000,0,NULL,11,1291903,0,0,0,0,0,0,NULL,2,0,0,0,0,NULL,0,0,0,0,'Джун''ала - Cast Запретный ритуал'),
(264183,0,3,0,'208',0,0,100,0,5600,8100,16500,21500,0,NULL,11,1292001,0,0,0,0,0,0,NULL,2,0,0,0,0,NULL,0,0,0,0,'Джун''ала - Cast Зов смерти'),
(264183,0,4,0,'208',0,0,100,0,6800,9300,19000,24000,0,NULL,11,1292020,0,0,0,0,0,0,NULL,2,0,0,0,0,NULL,0,0,0,0,'Джун''ала - Cast Мерзкие сгустки'),
(264183,0,5,0,'208',0,0,100,0,8000,10500,21500,26500,0,NULL,11,1292023,0,0,0,0,0,0,NULL,2,0,0,0,0,NULL,0,0,0,0,'Джун''ала - Cast Мерзкие сгустки');

-- creature_template: AIName / ScriptName
UPDATE `creature_template` SET `ScriptName`='npc_midnight_lorthemar' WHERE `entry`=16802;
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=248567;
UPDATE `creature_template` SET `ScriptName`='npc_labyrinth_of_kindojan_quest' WHERE `entry`=248567;
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=264183;
UPDATE `creature_template` SET `ScriptName`='npc_labyrinth_of_kindojan_boss' WHERE `entry`=264183;
UPDATE `creature_template` SET `ScriptName`='npc_labyrinth_of_kindojan_quest' WHERE `entry`=265173;
UPDATE `creature_template` SET `ScriptName`='npc_labyrinth_of_kindojan_quest' WHERE `entry`=273571;
UPDATE `creature_template` SET `ScriptName`='npc_labyrinth_of_kindojan_quest' WHERE `entry`=274915;
UPDATE `creature_template` SET `ScriptName`='npc_labyrinth_of_kindojan_quest' WHERE `entry`=277031;
