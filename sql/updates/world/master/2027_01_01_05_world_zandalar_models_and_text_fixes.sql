-- Zandalar (map 1642): creature_template_model rows missing for spawned entries, plus SmartAI/creature_text cleanup.
SET NAMES utf8mb4;

-- creature_template_model: 21 rows for 19 entries
INSERT IGNORE INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES
('900050','0','96904','1.0','1.0','41793'),
('1476500','0','89850','1.0','1.0','47936'),
('9000051','0','86964','1.0','1.0','47936'),
('9000052','0','85758','1.0','0.0','47936'),
('9000053','0','86964','1.0','1.0','47936'),
('9000054','0','86964','1.0','1.0','47936'),
('9000055','0','85758','1.0','0.0','47936'),
('9000056','0','85758','1.0','0.0','47936'),
('9000057','0','83218','0.20000000298023224','1.0','47936'),
('9000064','0','809','1.0499999523162842','1.0','47936'),
('9000065','0','83218','0.20000000298023224','1.0','47936'),
('9000076','0','80358','1.0','1.0','0'),
('9100043','0','87892','1.0','1.0','49444'),
('9100044','0','87892','1.0','1.0','49444'),
('9100047','0','75898','1.0','1.0','49444'),
('9100270','0','77125','1.0','1.0','54630'),
('9100270','1','77126','1.0','1.0','54630'),
('9100272','0','82313','1.0','1.0','54630'),
('9100272','1','82314','1.0','1.0','54630'),
('9100279','0','77967','1.0','1.0','55664'),
('9100557','0','66375','1.0','1.0','0');

-- SmartAI flag on 8 templates that have no smart_scripts anywhere (lw_tdb also has none)
UPDATE `creature_template` SET `AIName`='' WHERE `entry` IN (9100272,9100270,28605,9000054,9000056,9000064,9100047,9100279) AND `AIName`='SmartAI';

-- creature_text: invalid Emote 100 (264 rows on Zandalar entries)
UPDATE `creature_text` SET `Emote`=0 WHERE `CreatureID` IN (SELECT DISTINCT id FROM zworld.creature WHERE map=1642) AND `Emote`=100;

-- creature_text: invalid Sound values reported by CreatureTextMgr
UPDATE `creature_text` SET `Sound`=0 WHERE `CreatureID`=19220 AND `GroupID`=4 AND `Sound`=11198;
UPDATE `creature_text` SET `Sound`=0 WHERE `CreatureID`=122795 AND `GroupID`=1 AND `Sound`=4;
UPDATE `creature_text` SET `Sound`=0 WHERE `CreatureID`=123544 AND `GroupID`=0 AND `Sound`=1;
UPDATE `creature_text` SET `Sound`=0 WHERE `CreatureID`=123586 AND `GroupID`=0 AND `Sound`=1;
UPDATE `creature_text` SET `Sound`=0 WHERE `CreatureID`=123730 AND `GroupID`=1 AND `Sound`=1;
UPDATE `creature_text` SET `Sound`=0 WHERE `CreatureID`=125047 AND `GroupID`=1 AND `Sound`=5;
UPDATE `creature_text` SET `Sound`=0 WHERE `CreatureID`=128152 AND `GroupID`=0 AND `Sound`=1;
UPDATE `creature_text` SET `Sound`=0 WHERE `CreatureID`=128925 AND `GroupID`=2 AND `Sound`=1;
UPDATE `creature_text` SET `Sound`=0 WHERE `CreatureID`=129354 AND `GroupID`=1 AND `Sound`=1;
UPDATE `creature_text` SET `Sound`=0 WHERE `CreatureID`=129451 AND `GroupID`=7 AND `Sound`=1;
UPDATE `creature_text` SET `Sound`=0 WHERE `CreatureID`=131878 AND `GroupID`=4 AND `Sound`=274;
UPDATE `creature_text` SET `Sound`=0 WHERE `CreatureID`=133476 AND `GroupID`=0 AND `Sound`=1;
UPDATE `creature_text` SET `Sound`=0 WHERE `CreatureID`=133476 AND `GroupID`=1 AND `Sound`=1;
UPDATE `creature_text` SET `Sound`=0 WHERE `CreatureID`=141961 AND `GroupID`=0 AND `Sound`=1;

