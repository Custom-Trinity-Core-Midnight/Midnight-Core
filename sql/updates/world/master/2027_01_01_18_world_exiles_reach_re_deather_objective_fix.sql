-- Exile's Reach: "The Re-Deather" (59942) ride objective must credit the scripted Choppy Booster Mk. 5 (167142),
-- not Rebel Cannon (35317). The script npc_Choppy_Booster_167142 calls KilledMonsterCredit(167142), and the ride
-- objective is required (Flags = 0), otherwise the quest tracker never completes on boarding the transport.
UPDATE `quest_objectives`
SET `ObjectID` = 167142,
    `Amount` = 1,
    `Flags` = 0,
    `Description` = 'Ride the Choppy Booster Mk. 5'
WHERE `QuestID` = 59942 AND `ID` = 397278;
