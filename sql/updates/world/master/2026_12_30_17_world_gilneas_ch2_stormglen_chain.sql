UPDATE `quest_template_addon` SET `NextQuestID` = 24483 WHERE `ID` = 24472;

INSERT INTO `quest_template_addon` (`ID`, `PrevQuestID`, `NextQuestID`) VALUES
(24483, 24472, 24484)
AS new
ON DUPLICATE KEY UPDATE `PrevQuestID` = new.`PrevQuestID`, `NextQuestID` = new.`NextQuestID`;
