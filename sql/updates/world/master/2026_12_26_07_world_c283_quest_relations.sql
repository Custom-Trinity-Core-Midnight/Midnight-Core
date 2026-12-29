-- Кампания 283 «Экологическая сукцессия» — квестовые связи (world DB): кто даёт/сдаёт квесты
-- Сгенерировано build_server_impl.py 2026_12_26; репозиторий TrinityCore2 не изменялся
SET NAMES utf8mb4;
-- creature_queststarter: 8 строк
DELETE FROM `creature_queststarter` WHERE `quest` IN (85075,85076,85077,87290,87337,87338,87339,87340);
INSERT INTO `creature_queststarter` (`id`, `quest`, `VerifiedBuild`) VALUES
(231820,85075,62801),
(231919,85076,63003),
(231919,85077,63003),
(238212,87290,62493),
(238209,87337,62493),
(231820,87338,62493),
(231820,87339,62493),
(231820,87340,62748);

-- creature_questender: 8 строк
DELETE FROM `creature_questender` WHERE `quest` IN (85075,85076,85077,87290,87337,87338,87339,87340);
INSERT INTO `creature_questender` (`id`, `quest`, `VerifiedBuild`) VALUES
(231919,85075,62801),
(231919,85076,63003),
(231919,85077,63003),
(238209,87290,62493),
(231820,87337,62493),
(231820,87338,62493),
(231820,87339,62706),
(231820,87340,62748);
