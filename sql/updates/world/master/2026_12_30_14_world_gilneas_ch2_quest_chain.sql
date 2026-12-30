INSERT INTO `quest_template_addon` (`ID`, `PrevQuestID`, `NextQuestID`) VALUES
(14375, 14222, 14313),
(14369, 14367, 14368),
(14368, 14369, 14382),
(14382, 14368, 14386),
(14403, 14398, 14412),
(14412, 14403, 14402),
(14467, 14466, 24438)
AS new
ON DUPLICATE KEY UPDATE `PrevQuestID` = new.`PrevQuestID`, `NextQuestID` = new.`NextQuestID`;
