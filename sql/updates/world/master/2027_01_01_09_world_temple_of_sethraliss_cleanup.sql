-- Temple of Sethraliss (map 1877): cleanup after import, based on worldserver DBErrors warnings
-- 1) zero loot ids that point to missing loot templates for map 1877 entries
-- 2) strip disallowed unit flags from map 1877 creature templates
-- 3) fix Bot Assistance (9000092) template required fields
SET NAMES utf8mb4;

UPDATE `creature_template_difficulty` SET `LootID`=0 WHERE `Entry` IN (SELECT DISTINCT id FROM lw_tdb.creature WHERE map=1877) AND `LootID`<>0 AND `LootID` NOT IN (SELECT DISTINCT `Entry` FROM `creature_loot_template`);
UPDATE `creature_template_difficulty` SET `PickPocketLootID`=0 WHERE `Entry` IN (SELECT DISTINCT id FROM lw_tdb.creature WHERE map=1877) AND `PickPocketLootID`<>0 AND `PickPocketLootID` NOT IN (SELECT DISTINCT `Entry` FROM `pickpocketing_loot_template`);
UPDATE `creature_template_difficulty` SET `SkinLootID`=0 WHERE `Entry` IN (SELECT DISTINCT id FROM lw_tdb.creature WHERE map=1877) AND `SkinLootID`<>0 AND `SkinLootID` NOT IN (SELECT DISTINCT `Entry` FROM `skinning_loot_template`);

UPDATE `creature_template` SET `unit_flags3`=`unit_flags3` & ~1 WHERE `entry`=134516;
UPDATE `creature_template` SET `unit_flags3`=`unit_flags3` & ~1 WHERE `entry`=134517;
UPDATE `creature_template` SET `unit_flags2`=`unit_flags2` & ~2097152 WHERE `entry`=134599;
UPDATE `creature_template` SET `unit_flags2`=`unit_flags2` & ~2097152 WHERE `entry`=134600;
UPDATE `creature_template` SET `unit_flags2`=`unit_flags2` & ~2097152 WHERE `entry`=134602;
UPDATE `creature_template` SET `unit_flags`=`unit_flags` & ~16, `unit_flags3`=`unit_flags3` & ~1 WHERE `entry`=134691;
UPDATE `creature_template` SET `unit_flags3`=`unit_flags3` & ~1 WHERE `entry`=135007;
UPDATE `creature_template` SET `unit_flags3`=`unit_flags3` & ~1 WHERE `entry`=135336;
UPDATE `creature_template` SET `unit_flags3`=`unit_flags3` & ~1 WHERE `entry`=135560;
UPDATE `creature_template` SET `unit_flags`=`unit_flags` & ~67108864 WHERE `entry`=135846;
UPDATE `creature_template` SET `unit_flags3`=`unit_flags3` & ~1 WHERE `entry`=135849;
UPDATE `creature_template` SET `unit_flags2`=`unit_flags2` & ~4194304, `unit_flags3`=`unit_flags3` & ~1 WHERE `entry`=136154;
UPDATE `creature_template` SET `unit_flags3`=`unit_flags3` & ~1 WHERE `entry`=136251;
UPDATE `creature_template` SET `unit_flags3`=`unit_flags3` & ~1 WHERE `entry`=139097;
UPDATE `creature_template` SET `unit_flags3`=`unit_flags3` & ~1 WHERE `entry`=139108;
UPDATE `creature_template` SET `unit_flags3`=`unit_flags3` & ~1 WHERE `entry`=139131;
UPDATE `creature_template` SET `unit_flags3`=`unit_flags3` & ~1 WHERE `entry`=139163;
UPDATE `creature_template` SET `unit_flags3`=`unit_flags3` & ~1 WHERE `entry`=139300;
UPDATE `creature_template` SET `unit_flags`=`unit_flags` & ~32768 WHERE `entry`=9000092;

UPDATE `creature_template` SET `faction`=35, `unit_class`=1 WHERE `entry`=9000092;
