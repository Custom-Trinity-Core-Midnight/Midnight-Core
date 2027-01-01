-- Exile's Reach: "The Re-Deather" (59942) in the current Midnight version requires 8 Monstrous Cadaver kills,
-- matching the scripted 8 credit events and Warcraft Wiki/Wowhead data.
UPDATE `quest_objectives`
SET `Amount` = 8
WHERE `QuestID` = 59942 AND `ID` = 397279;
