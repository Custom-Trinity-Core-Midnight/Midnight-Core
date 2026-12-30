INSERT INTO `quest_template_addon` (`ID`, `PrevQuestID`, `NextQuestID`) VALUES
(24438, 14467, 0)
AS new
ON DUPLICATE KEY UPDATE `PrevQuestID` = new.`PrevQuestID`;
