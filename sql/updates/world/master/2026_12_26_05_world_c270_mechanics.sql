-- Кампания 270 «Midnight» — механики существ (world DB)
-- Секции: creature_template_spell, smart_scripts, creature_template (AIName/ScriptName), spell_script_names
-- Сгенерировано build_server_impl.py 2026_12_26; репозиторий TrinityCore2 не изменялся
SET NAMES utf8mb4;
-- creature_template_spell (способности существ): 2 строк
DELETE FROM `creature_template_spell` WHERE `CreatureID` IN (7025);
INSERT INTO `creature_template_spell` (`CreatureID`,`Index`,`Spell`,`VerifiedBuild`) VALUES
(7025,0,3248,41031),
(7025,1,12170,41031);

-- smart_scripts (SmartAI, source_type=0): 33 строк
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (7025,48201,236704,237209,237210,237343,237480,237865,237866,239522,240715,241042,241677);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(7025,0,0,0,NULL,2,0,100,0,0,55,22000,25000,0,NULL,11,48153,2,0,0,0,0,0,NULL,1,0,0,0,0,NULL,0,0,0,0,'Cast Improved Blocking at 55% HP'),
(48201,0,0,0,NULL,2,0,100,0,0,55,22000,25000,0,NULL,11,3248,2,0,0,0,0,0,NULL,1,0,0,0,0,NULL,0,0,0,0,'Cast Improved Blocking at 55% HP'),
(48201,0,1,0,NULL,9,0,100,0,0,100,15000,25000,0,NULL,11,89596,0,0,0,0,0,0,NULL,2,0,0,0,0,NULL,0,0,0,0,'Cast Unmask on Close'),
(48201,0,2,0,NULL,0,0,100,0,5000,8000,12000,15000,0,NULL,11,12170,0,0,0,0,0,0,NULL,2,0,0,0,0,NULL,0,0,0,0,'Cast Revenge'),
(236704,0,0,1,NULL,62,0,100,0,40378,0,0,0,0,NULL,33,236704,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'On gossip action 0 from menu 40378 selected - Gossip player: Give kill credit Orweyna (236704)'),
(236704,0,1,2,NULL,61,0,100,0,0,0,0,0,0,NULL,143,28444,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'On gossip action 0 from menu 40378 selected - Gossip player: Start conversation (28444) Actors<> (first line 78289)'),
(236704,0,2,0,NULL,61,0,100,0,0,0,0,0,0,NULL,72,0,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'On gossip action 0 from menu 40378 selected - Gossip player: Close gossip'),
(236704,0,3,0,NULL,34,0,100,0,2,7,0,0,0,NULL,80,23670400,0,0,0,0,0,0,NULL,1,0,0,0,0,NULL,0,0,0,0,'On movement of type WAYPOINT_MOTION_TYPE inform, point 7 - Self: Start timed action list id #Orweyna #0 (23670400) (update out of combat)'),
(236704,0,4,0,NULL,34,0,100,0,2,8,0,0,0,NULL,41,0,0,0,0,0,0,0,NULL,1,0,0,0,0,NULL,0,0,0,0,'On movement of type WAYPOINT_MOTION_TYPE inform, point 8 - Self: Despawn instantly'),
(237209,0,0,1,NULL,62,0,100,0,38392,0,0,0,0,NULL,72,0,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'On gossip action 0 from menu 38392 selected - Gossip player: Close gossip'),
(237209,0,1,0,NULL,61,0,100,0,0,0,0,0,0,NULL,33,237209,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'On gossip action 0 from menu 38392 selected - Gossip player: Give kill credit Ku''paal (237209)'),
(237209,0,2,0,NULL,58,0,100,0,1,23720900,0,0,0,NULL,41,0,0,0,0,0,0,0,NULL,1,0,0,0,0,NULL,0,0,0,0,'On waypoint 1 of path 23720900 ended - Self: Despawn instantly'),
(237210,0,0,1,NULL,62,0,100,0,37879,0,0,0,0,NULL,85,1227871,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'On gossip action 0 from menu 37879 selected - Gossip player: Cast spell 1227871 on self'),
(237210,0,1,2,NULL,61,0,100,0,0,0,0,0,0,NULL,33,237210,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'On gossip action 0 from menu 37879 selected - Gossip player: Give kill credit Orweyna (237210)'),
(237210,0,2,0,NULL,61,0,100,0,0,0,0,0,0,NULL,72,0,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'On gossip action 0 from menu 37879 selected - Gossip player: Close gossip'),
(237343,0,0,1,NULL,62,0,100,0,38640,0,0,0,0,NULL,143,28747,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'On gossip action 0 from menu 38640 selected - Gossip player: Start conversation 28747'),
(237343,0,1,0,NULL,61,0,100,0,0,0,0,0,0,NULL,72,0,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'On gossip action 0 from menu 38640 selected - Gossip player: Close gossip'),
(237480,0,0,1,NULL,19,0,100,0,86900,0,0,0,0,NULL,143,29598,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'On player accepted quest To Har''athir (86900) - Player who accepted quest: Start conversation (29598) Actors<> (first line 81739)'),
(237480,0,1,0,NULL,61,0,100,0,0,0,0,0,0,NULL,85,82238,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'On player accepted quest To Har''athir (86900) - Player who accepted quest: Cast spell 82238 on self'),
(237865,0,0,1,NULL,62,0,100,0,39194,0,0,0,0,NULL,33,237865,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'On gossip action 0 from menu 39194 selected - Gossip player: Give kill credit Danul (237865)'),
(237865,0,1,2,NULL,61,0,100,0,0,0,0,0,0,NULL,72,0,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'On gossip action 0 from menu 39194 selected - Gossip player: Close gossip'),
(237865,0,2,0,NULL,61,0,100,0,0,0,0,0,0,NULL,80,23786500,0,0,0,0,0,0,NULL,1,0,0,0,0,NULL,0,0,0,0,'On gossip action 0 from menu 39194 selected - Self: Start timed action list id #Danul #0 (23786500) (update out of combat)'),
(237866,0,0,1,NULL,62,0,100,0,39190,0,0,0,0,NULL,33,237866,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'On gossip action 0 from menu 39190 selected - Gossip player: Give kill credit Oorla (237866)'),
(237866,0,1,2,NULL,61,0,100,0,0,0,0,0,0,NULL,72,0,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'On gossip action 0 from menu 39190 selected - Gossip player: Close gossip'),
(237866,0,2,0,NULL,61,0,100,0,0,0,0,0,0,NULL,80,23786600,0,0,0,0,0,0,NULL,1,0,0,0,0,NULL,0,0,0,0,'On gossip action 0 from menu 39190 selected - Self: Start timed action list id #Oorla #0 (23786600) (update out of combat)'),
(239522,0,0,0,NULL,25,0,100,0,0,0,0,0,0,NULL,80,23952200,0,0,0,0,0,0,NULL,1,0,0,0,0,NULL,0,0,0,0,'On reset - Self: Start timed action list id #Orweyna #0 (23952200) (update out of combat)'),
(239522,0,1,0,NULL,58,0,100,0,24,23952200,0,0,0,NULL,41,0,0,0,0,0,0,0,NULL,1,0,0,0,0,NULL,0,0,0,0,'On waypoint 24 of path 23952200 ended - Self: Despawn instantly'),
(239522,0,2,0,NULL,58,0,100,0,1,23952201,0,0,0,NULL,41,0,0,0,0,0,0,0,NULL,1,0,0,0,0,NULL,0,0,0,0,'On waypoint 1 of path 23952201 ended - Self: Despawn instantly'),
(240715,0,0,0,NULL,34,0,100,0,2,10,0,0,0,NULL,41,0,0,0,0,0,0,0,NULL,1,0,0,0,0,NULL,0,0,0,0,'On movement of type WAYPOINT_MOTION_TYPE inform, point 10 - Self: Despawn instantly'),
(241042,0,0,1,NULL,73,0,100,0,0,0,0,0,0,NULL,33,253687,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'On spellclick - Clicker: Give kill credit  Kill Credit: Portal Taken (253687)'),
(241042,0,1,0,NULL,61,0,100,0,0,0,0,0,0,NULL,33,241042,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'On spellclick - Clicker: Give kill credit Mysterious Rootway (241042)'),
(241677,0,0,0,NULL,62,0,100,0,39008,7,0,0,0,NULL,85,1231650,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'On gossip action 7 from menu 39008 selected - Gossip player: Cast spell 1231650 on self'),
(241677,0,1,0,NULL,62,0,100,0,39008,8,0,0,0,NULL,85,1278767,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'On gossip action 8 from menu 39008 selected - Gossip player: Cast spell 1278767 on self');

-- creature_template: AIName / ScriptName
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=7025;
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=48201;
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=236704;
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=237209;
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=237210;
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=237343;
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=237480;
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=237865;
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=237866;
UPDATE `creature_template` SET `ScriptName`='npc_harandar_kassameh' WHERE `entry`=238170;
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=239522;
UPDATE `creature_template` SET `ScriptName`='npc_harandar_orweyna' WHERE `entry`=239522;
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=240715;
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=241042;
UPDATE `creature_template` SET `ScriptName`='npc_lady_liadrin_sunwell' WHERE `entry`=241068;
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=241677;
UPDATE `creature_template` SET `ScriptName`='boss_imperatus' WHERE `entry`=244088;
UPDATE `creature_template` SET `ScriptName`='npc_suns_ember' WHERE `entry`=252627;

-- spell_script_names: 15 строк
DELETE FROM `spell_script_names` WHERE `spell_id` IN (361815,361989,362055,362405,362543,362771,362862,364247,365120,365293,365816,365958,366848,367769,368913);
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(361815,'spell_anduin_wrynn_hopebreaker'),
(361989,'spell_anduin_wrynn_blasphemy'),
(362055,'spell_anduin_wrynn_lost_soul'),
(362405,'spell_anduin_wrynn_kingsmourne_hungers'),
(362543,'spell_remnant_of_a_fallen_king_remorseless_winter_periodic'),
(362771,'spell_remnant_of_a_fallen_king_soul_reaper'),
(362862,'spell_remnant_of_a_fallen_king_army_of_the_dead'),
(364247,'spell_anduin_wrynn_dark_zeal'),
(365120,'spell_anduin_wrynn_grim_reflections'),
(365293,'spell_anduin_wrynn_befouled_barrier_absorb'),
(365816,'spell_anduin_wrynn_fragment_of_hope'),
(365958,'spell_anduin_wrynn_hopelessness'),
(366848,'spell_anduin_wrynn_energize_willpower_lfr'),
(367769,'spell_anduin_wrynn_severed_soul'),
(368913,'spell_anduin_wrynn_force_of_will');
