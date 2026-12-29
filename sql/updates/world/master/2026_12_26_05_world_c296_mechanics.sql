-- Кампания 296 «Оплот шаманов» — механики существ (world DB)
-- Секции: creature_template_spell, smart_scripts, creature_template (AIName/ScriptName), spell_script_names
-- Сгенерировано build_server_impl.py 2026_12_26; репозиторий TrinityCore2 не изменялся
SET NAMES utf8mb4;
-- smart_scripts (SmartAI, source_type=0): 3 строк
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (14347);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(14347,0,0,0,NULL,62,0,100,0,5783,0,0,0,0,NULL,85,22958,2,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'Highlord Demitrian - On Gossip Complete - Cast Summon Vessel of Rebirth DND'),
(14347,0,1,0,NULL,20,0,100,0,7786,0,0,0,0,NULL,12,14435,6,60000,0,0,0,0,NULL,8,0,0,0,0,NULL,-6241.77,1717.14,4.2504,0.6809,'Highlord Demitrian - On Quest Thunderaan the Windseeker Finished - Summon Creature Prince Thunderaan at XYZO'),
(14347,0,2,0,NULL,62,0,100,0,5783,0,0,0,0,NULL,72,0,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'Highlord Demitrian - On Gossip Option Selected - Close Gossip');

-- creature_template: AIName / ScriptName
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=14347;
UPDATE `creature_template` SET `ScriptName`='boss_wrath_of_azshara' WHERE `entry`=96028;
