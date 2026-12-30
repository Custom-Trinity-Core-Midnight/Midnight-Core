UPDATE `quest_template_addon` SET `NextQuestID` = 24617 WHERE `ID` = 24616;
UPDATE `quest_template_addon` SET `NextQuestID` = 24627 WHERE `ID` = 24617;
UPDATE `quest_template_addon` SET `NextQuestID` = 24628 WHERE `ID` = 24627;
INSERT INTO `quest_template_addon` (`ID`, `PrevQuestID`, `NextQuestID`) VALUES
(24628, 24627, 24646)
AS new
ON DUPLICATE KEY UPDATE `PrevQuestID` = new.`PrevQuestID`, `NextQuestID` = new.`NextQuestID`;
UPDATE `quest_template_addon` SET `PrevQuestID` = 24628, `NextQuestID` = 24593 WHERE `ID` = 24646;
