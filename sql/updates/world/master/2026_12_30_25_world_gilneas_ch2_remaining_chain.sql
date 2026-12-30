UPDATE `quest_template_addon` SET `NextQuestID` = 14093 WHERE `ID` = 14091;
UPDATE `quest_template_addon` SET `NextQuestID` = 14214 WHERE `ID` = 14204;
UPDATE `quest_template_addon` SET `NextQuestID` = 14293 WHERE `ID` = 14214;
UPDATE `quest_template_addon` SET `NextQuestID` = 14294 WHERE `ID` = 14293;
UPDATE `quest_template_addon` SET `NextQuestID` = 14212 WHERE `ID` = 14294;
UPDATE `quest_template_addon` SET `NextQuestID` = 14218 WHERE `ID` = 14212;
UPDATE `quest_template_addon` SET `NextQuestID` = 14221 WHERE `ID` = 14218;
UPDATE `quest_template_addon` SET `NextQuestID` = 14222 WHERE `ID` = 14221;
UPDATE `quest_template_addon` SET `NextQuestID` = 14375 WHERE `ID` = 14222;
UPDATE `quest_template_addon` SET `NextQuestID` = 14369 WHERE `ID` = 14367;
UPDATE `quest_template_addon` SET `NextQuestID` = 14396 WHERE `ID` = 14386;
UPDATE `quest_template_addon` SET `NextQuestID` = 14397 WHERE `ID` = 14395;
UPDATE `quest_template_addon` SET `NextQuestID` = 14398 WHERE `ID` = 14397;
UPDATE `quest_template_addon` SET `NextQuestID` = 14400 WHERE `ID` = 14399;
UPDATE `quest_template_addon` SET `NextQuestID` = 14467 WHERE `ID` = 14466;
UPDATE `quest_template_addon` SET `NextQuestID` = 24468 WHERE `ID` = 24438;
UPDATE `quest_template_addon` SET `NextQuestID` = 24578 WHERE `ID` = 24495;
UPDATE `quest_template_addon` SET `NextQuestID` = 26129 WHERE `ID` = 14154;
UPDATE `quest_template_addon` SET `NextQuestID` = 14154 WHERE `ID` = 28850;
INSERT INTO `quest_template_addon` (`ID`, `PrevQuestID`, `NextQuestID`) VALUES
(14078, 0, 14091),
(14099, 0, 14157),
(75190, 0, 75189),
(14157, 14099, 28850),
(14159, 0, 14204),
(14320, 0, 14321),
(14321, 14320, 14336),
(14366, 0, 14367),
(14396, 14386, 14395),
(14398, 14397, 14399),
(14465, 0, 14466)
AS new
ON DUPLICATE KEY UPDATE `PrevQuestID` = new.`PrevQuestID`, `NextQuestID` = new.`NextQuestID`;
