-- Gilneas City Guard (34916): bind C++ AI npc_gilneas_city_guard
-- Engages Rampaging Worgen (34884) on map 654; core exceptions in patches/gilneas_city_guard_core.patch
UPDATE `creature_template` SET `AIName` = '', `ScriptName` = 'npc_gilneas_city_guard' WHERE `entry` = 34916;
