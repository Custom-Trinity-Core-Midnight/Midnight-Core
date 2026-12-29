-- Кампания 1 «Военная кампания» — механики существ (world DB)
-- Секции: creature_template_spell, smart_scripts, creature_template (AIName/ScriptName), spell_script_names
-- Сгенерировано build_server_impl.py 2026_12_26; репозиторий TrinityCore2 не изменялся
SET NAMES utf8mb4;
-- smart_scripts (SmartAI, source_type=0): 7 строк
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (49748,120922,121235,139522);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(49748,0,0,0,NULL,19,0,100,0,46727,0,0,0,0,NULL,143,4818,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'On player accepted quest 46727 - Player who accepted quest: Start conversation 4818'),
(120922,0,0,0,NULL,19,0,100,0,51341,0,0,0,0,NULL,80,12092200,0,0,0,0,0,0,NULL,1,0,0,0,0,NULL,0,0,0,0,'On player accepted quest Daughter of the Sea (51341) - Self: Start timed action list id #Lady Jaina Proudmoore #0 (12092200) (update out of combat)'),
(121235,0,0,1,NULL,19,0,100,0,47099,0,0,0,0,NULL,85,247532,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'On player accepted quest 47099 - Player who accepted quest: Cast spell 247532 on self'),
(121235,0,1,2,NULL,61,0,100,0,0,0,0,0,0,NULL,85,247663,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'On player accepted quest 47099 - Player who accepted quest: Cast spell 247663 on self'),
(121235,0,2,0,NULL,61,0,100,0,0,0,0,0,0,NULL,85,82238,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'On player accepted quest 47099 - Player who accepted quest: Cast spell 82238 on self'),
(121235,0,3,0,NULL,19,0,100,0,47189,0,0,0,0,NULL,85,269191,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'On player accepted quest 47189 - Player who accepted quest: Cast spell 269191 on self'),
(139522,0,0,0,NULL,62,0,100,0,22725,0,0,0,0,NULL,33,139522,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'On Gossip menu select 22725 - reward KillCredit 139522 - to Invoker');

-- creature_template: AIName / ScriptName
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=49748;
UPDATE `creature_template` SET `ScriptName`='npc_jaina_proudmoore_tides_of_war' WHERE `entry`=120590;
UPDATE `creature_template` SET `ScriptName`='npc_anduin_wrynn_nation_of_kultiras' WHERE `entry`=120756;
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=120922;
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=121235;
UPDATE `creature_template` SET `ScriptName`='npc_cyrus_crestfall_old_knight' WHERE `entry`=122370;
UPDATE `creature_template` SET `ScriptName`='npc_taelia_get_your_bearings' WHERE `entry`=124630;
UPDATE `creature_template` SET `ScriptName`='npc_7th_legion_magus_sanctum_of_the_sages' WHERE `entry`=137066;
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=139522;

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
