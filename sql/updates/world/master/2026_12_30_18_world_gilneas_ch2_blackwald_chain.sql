UPDATE `quest_template_addon` SET `NextQuestID` = 24501 WHERE `ID` = 24484;
UPDATE `quest_template_addon` SET `NextQuestID` = 24495 WHERE `ID` = 24501;
INSERT INTO `quest_template_addon` (`ID`, `PrevQuestID`, `NextQuestID`) VALUES
(24495, 24501, 0)
AS new
ON DUPLICATE KEY UPDATE `PrevQuestID` = new.`PrevQuestID`;
