-- Gilneas City Guard (34916) voice lines (WoWhead)
-- Group 0: combat yells; Group 1: idle phrases.
DELETE FROM `creature_text` WHERE `CreatureID` = 34916 AND `GroupID` IN (0, 1);
INSERT INTO `creature_text`
(`CreatureID`, `GroupID`, `ID`, `Text`, `Type`, `Language`, `Probability`, `Emote`, `Duration`, `Sound`, `SoundPlayType`, `BroadcastTextId`, `TextRange`, `comment`) VALUES
(34916, 0, 0, 'Don''t look into their eyes! They''re not the people you once knew!', 14, 0, 100, 0, 0, 0, 0, 0, 0, 'Gilneas City Guard - Combat Yell 1'),
(34916, 0, 1, 'Hold them back! We must protect the survivors!', 14, 0, 100, 0, 0, 0, 0, 0, 0, 'Gilneas City Guard - Combat Yell 2'),
(34916, 0, 2, 'They''re turning our people into MONSTERS!!', 14, 0, 100, 0, 0, 0, 0, 0, 0, 'Gilneas City Guard - Combat Yell 3'),
(34916, 1, 0, 'It isn''t safe to leave, there''s something lurking out there in the woods.', 12, 0, 100, 1, 0, 0, 0, 44374, 0, 'Gilneas City Guard - Idle Phrase 1'),
(34916, 1, 1, 'Stay calm. We have everything under control.', 12, 0, 100, 1, 0, 0, 0, 44375, 0, 'Gilneas City Guard - Idle Phrase 2');
