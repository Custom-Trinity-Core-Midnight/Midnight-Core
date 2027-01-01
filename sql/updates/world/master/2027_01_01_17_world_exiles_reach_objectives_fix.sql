-- Exile's Reach: align quest objectives for 59926, 59942, 59966, 59980, 59981 with lw_tdb.

UPDATE `quest_objectives`
SET `Flags` = 1
WHERE `QuestID` = 59926 AND `ID` = 397237;

UPDATE `quest_objectives`
SET `ObjectID` = 35317,
    `Amount` = 1,
    `Flags` = 4,
    `Description` = 'Ride the Choppy Booster Mk. 5'
WHERE `QuestID` = 59942 AND `ID` = 397278;

UPDATE `quest_objectives`
SET `ObjectID` = 165150,
    `Amount` = 6,
    `Flags` = 2,
    `Description` = NULL
WHERE `QuestID` = 59942 AND `ID` = 397279;

UPDATE `quest_objectives`
SET `ObjectID` = 162817,
    `Amount` = 1,
    `Flags` = 2,
    `Description` = NULL
WHERE `QuestID` = 59942 AND `ID` = 397280;

UPDATE `quest_objectives`
SET `ObjectID` = 171770,
    `Amount` = 1,
    `Flags` = 2,
    `Description` = 'Follow Ve''nari'
WHERE `QuestID` = 59966 AND `ID` = 397346;

UPDATE `quest_objectives`
SET `ObjectID` = 171784,
    `Amount` = 1,
    `Flags` = 0,
    `Description` = 'Speak with Ve''nari'
WHERE `QuestID` = 59966 AND `ID` = 405892;

UPDATE `quest_objectives`
SET `ObjectID` = 326651,
    `Amount` = 4,
    `Flags` = 1,
    `Description` = 'Catapults destroyed'
WHERE `QuestID` = 59980 AND `ID` = 397369;

UPDATE `quest_objectives`
SET `ObjectID` = 168599,
    `Amount` = 1,
    `Flags` = 0,
    `Description` = 'Jugnug''s ward stone recovered'
WHERE `QuestID` = 59981 AND `ID` = 397375;

UPDATE `quest_objectives`
SET `ObjectID` = 168600,
    `Amount` = 1,
    `Flags` = 0,
    `Description` = 'Wug''s ward stone recovered'
WHERE `QuestID` = 59981 AND `ID` = 397376;

UPDATE `quest_objectives`
SET `ObjectID` = 168601,
    `Amount` = 1,
    `Flags` = 0,
    `Description` = 'Grunk''s ward stone recovered'
WHERE `QuestID` = 59981 AND `ID` = 397377;

UPDATE `quest_objectives`
SET `ObjectID` = 0,
    `Amount` = 0,
    `Flags` = 8,
    `Description` = NULL
WHERE `QuestID` = 59981 AND `ID` = 397378;

UPDATE `quest_objectives`
SET `ObjectID` = 339865,
    `Amount` = 3,
    `Flags` = 2,
    `Description` = 'Disable runes holding Warlord Thunderwalker'
WHERE `QuestID` = 59981 AND `ID` = 397379;
