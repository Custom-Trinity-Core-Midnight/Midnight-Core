-- Кампания 266 «Экскурс в историю Ксал''атат» — квестовые связи (world DB): кто даёт/сдаёт квесты
-- Сгенерировано build_server_impl.py 2026_12_26; репозиторий TrinityCore2 не изменялся
SET NAMES utf8mb4;
-- creature_questender: 13 строк
DELETE FROM `creature_questender` WHERE `quest` IN (40710,53761,53762,53763,54058,84371,84779,84782,84784,84789,85871);
INSERT INTO `creature_questender` (`id`, `quest`, `VerifiedBuild`) VALUES
(101310,40710,0),
(109776,40710,0),
(231891,40710,62876),
(145396,53761,62876),
(146384,53762,62876),
(231891,53763,62876),
(144773,54058,62876),
(231891,84371,62876),
(231891,84779,62876),
(230321,84782,62876),
(230321,84784,62876),
(231891,84789,62876),
(230321,85871,62876);

-- gameobject_questender: 1 строк
DELETE FROM `gameobject_questender` WHERE `quest` IN (54118);
INSERT INTO `gameobject_questender` (`id`, `quest`, `VerifiedBuild`) VALUES
(311885,54118,62876);
