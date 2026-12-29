-- Sporefall: Rotmire remaining content
-- SpellScripts for Festering Vines burst and Bursting Pustules stacks
DELETE FROM `spell_script_names` WHERE `spell_id` IN (1222088, 1221787) AND `ScriptName` IN ('spell_sporefall_festering_vines', 'spell_sporefall_bursting_pustules');
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(1222088, 'spell_sporefall_festering_vines'),
(1221787, 'spell_sporefall_bursting_pustules');

-- Rotmire loot (JournalEncounter 2711 items), ~25% per item
DELETE FROM `creature_loot_template` WHERE `Entry` = 254176;
INSERT INTO `creature_loot_template` (`Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(254176, 0, 268289, 25.0, 0, 1, 0, 1, 1, 'Rotmire - loot'),
(254176, 0, 268285, 25.0, 0, 1, 0, 1, 1, 'Rotmire - loot'),
(254176, 0, 268288, 25.0, 0, 1, 0, 1, 1, 'Rotmire - loot'),
(254176, 0, 268287, 25.0, 0, 1, 0, 1, 1, 'Rotmire - loot'),
(254176, 0, 268286, 25.0, 0, 1, 0, 1, 1, 'Rotmire - loot'),
(254176, 0, 268283, 25.0, 0, 1, 0, 1, 1, 'Rotmire - loot'),
(254176, 0, 268282, 25.0, 0, 1, 0, 1, 1, 'Rotmire - loot'),
(254176, 0, 268284, 25.0, 0, 1, 0, 1, 1, 'Rotmire - loot'),
(254176, 0, 268292, 25.0, 0, 1, 0, 1, 1, 'Rotmire - loot'),
(254176, 0, 268291, 25.0, 0, 1, 0, 1, 1, 'Rotmire - loot'),
(254176, 0, 268290, 25.0, 0, 1, 0, 1, 1, 'Rotmire - loot'),
(254176, 0, 247235, 25.0, 0, 1, 0, 1, 1, 'Rotmire - loot'),
(254176, 0, 264367, 25.0, 0, 1, 0, 1, 1, 'Rotmire - loot'),
(254176, 0, 264313, 25.0, 0, 1, 0, 1, 1, 'Rotmire - loot'),
(254176, 0, 268280, 25.0, 0, 1, 0, 1, 1, 'Rotmire - loot');

UPDATE `creature_template_difficulty` SET `LootID` = 254176 WHERE `Entry` = 254176;

-- Quest 96746: Sporefall: Rotmire map POI and objective POI
DELETE FROM `quest_poi` WHERE `QuestID` = 96746;
INSERT INTO `quest_poi` (`QuestID`, `BlobIndex`, `Idx1`, `ObjectiveIndex`, `QuestObjectiveID`, `QuestObjectID`, `MapID`, `UiMapID`, `Priority`, `Flags`, `WorldEffectID`, `PlayerConditionID`, `NavigationPlayerConditionID`, `SpawnTrackingID`, `AlwaysAllowMergingBlobs`, `VerifiedBuild`) VALUES
(96746, 0, 0, -1, 0, 0, 1592, 2427, 0, 1, 0, 0, 0, 0, 0, 69497),
(96746, 0, 1, 0, 474173, 228523, 1592, 2427, 0, 0, 0, 0, 0, 0, 0, 69497);

DELETE FROM `quest_poi_points` WHERE `QuestID` = 96746;
INSERT INTO `quest_poi_points` (`QuestID`, `Idx1`, `Idx2`, `X`, `Y`, `Z`, `VerifiedBuild`) VALUES
(96746, 0, 0, 4053, -8685, 41, 69497),
(96746, 1, 0, 4053, -8685, 41, 69497);
