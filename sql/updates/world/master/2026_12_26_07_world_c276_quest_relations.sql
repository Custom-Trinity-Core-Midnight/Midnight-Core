-- Кампания 276 «Остров Сирен» — квестовые связи (world DB): кто даёт/сдаёт квесты
-- Сгенерировано build_server_impl.py 2026_12_26; репозиторий TrinityCore2 не изменялся
SET NAMES utf8mb4;
-- creature_queststarter: 2 строк
DELETE FROM `creature_queststarter` WHERE `quest` IN (84719,84720);
INSERT INTO `creature_queststarter` (`id`, `quest`, `VerifiedBuild`) VALUES
(232132,84719,58680),
(230235,84720,58680);

-- creature_questender: 1 строк
DELETE FROM `creature_questender` WHERE `quest` IN (84719);
INSERT INTO `creature_questender` (`id`, `quest`, `VerifiedBuild`) VALUES
(230235,84719,58680);
