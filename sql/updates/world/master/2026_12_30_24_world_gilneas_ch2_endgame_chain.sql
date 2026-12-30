UPDATE `quest_template_addon` SET `NextQuestID` = 26706 WHERE `ID` = 24681;
INSERT INTO `quest_template_addon` (`ID`, `PrevQuestID`, `NextQuestID`) VALUES
(26706, 24681, 14434),
(14434, 26706, 0)
AS new
ON DUPLICATE KEY UPDATE `PrevQuestID` = new.`PrevQuestID`, `NextQuestID` = new.`NextQuestID`;
