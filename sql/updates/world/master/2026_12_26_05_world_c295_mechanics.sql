-- Кампания 295 «Оплот жрецов» — механики существ (world DB)
-- Секции: creature_template_spell, smart_scripts, creature_template (AIName/ScriptName), spell_script_names
-- Сгенерировано build_server_impl.py 2026_12_26; репозиторий TrinityCore2 не изменялся
SET NAMES utf8mb4;
-- smart_scripts (SmartAI, source_type=0): 6 строк
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (101314,101344,102333);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(101314,0,0,0,NULL,19,0,100,0,40706,0,0,0,0,NULL,85,199700,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'On player accepted quest A Legend You Can Hold (40706) - Player who accepted quest: Cast spell 199700 on self'),
(101314,0,1,0,NULL,62,0,100,0,19157,0,0,0,0,NULL,85,199700,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'On gossip action 0 from menu 19157 selected - Gossip player: Cast spell 199700 on self'),
(101344,0,0,0,NULL,54,0,100,0,0,0,0,0,0,NULL,80,10233300,0,0,0,0,0,0,NULL,1,0,0,0,0,NULL,0,0,0,0,'On just summoned - Self: Start timed action list id #Hooded Priestess #0 (10233300) (update out of combat)'),
(101344,0,1,0,NULL,19,0,100,0,40705,0,0,0,0,NULL,80,10233301,0,0,0,0,0,0,NULL,1,0,0,0,0,NULL,0,0,0,0,'On player accepted quest Priestly Matters (40705) - Self: Start timed action list id #Hooded Priestess #1 (10233301) (update out of combat)'),
(102333,0,0,0,NULL,54,0,100,0,0,0,0,0,0,NULL,80,10233300,0,0,0,0,0,0,NULL,1,0,0,0,0,NULL,0,0,0,0,'On just summoned - Self: Start timed action list id #Hooded Priestess #0 (10233300) (update out of combat)'),
(102333,0,1,0,NULL,19,0,100,0,40705,0,0,0,0,NULL,80,10233301,0,0,0,0,0,0,NULL,1,0,0,0,0,NULL,0,0,0,0,'On player accepted quest Priestly Matters (40705) - Self: Start timed action list id #Hooded Priestess #1 (10233301) (update out of combat)');

-- creature_template: AIName / ScriptName
UPDATE `creature_template` SET `ScriptName`='boss_odyn_hov' WHERE `entry`=95676;
UPDATE `creature_template` SET `ScriptName`='boss_wrath_of_azshara' WHERE `entry`=96028;
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=101314;
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=101344;
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=102333;
