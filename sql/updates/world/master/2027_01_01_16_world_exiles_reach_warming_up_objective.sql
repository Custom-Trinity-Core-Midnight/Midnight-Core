-- Exile's Reach: "Warming Up" (59926) should credit the Combat Dummy spawned on the Horde NPE ship (160737),
-- matching the reference data, instead of the unspawned dummy 174954.
UPDATE `quest_objectives`
SET `ObjectID` = 160737,
    `Description` = 'Practice combat on a Combat Dummy'
WHERE `QuestID` = 59926
  AND `Type` = 0;
