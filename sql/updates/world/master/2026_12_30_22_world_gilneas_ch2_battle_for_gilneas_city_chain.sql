UPDATE `quest_template_addon` SET `NextQuestID` = 24677 WHERE `ID` = 24592;
INSERT INTO `quest_template_addon` (`ID`, `PrevQuestID`, `NextQuestID`) VALUES
(24677, 24592, 24575),
(24674, 24575, 24675),
(24675, 24674, 24676),
(24676, 24675, 24904)
AS new
ON DUPLICATE KEY UPDATE `PrevQuestID` = new.`PrevQuestID`, `NextQuestID` = new.`NextQuestID`;
UPDATE `quest_template_addon` SET `NextQuestID` = 24674 WHERE `ID` = 24575;
