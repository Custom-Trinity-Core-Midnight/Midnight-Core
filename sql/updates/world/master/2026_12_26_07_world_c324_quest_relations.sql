-- Кампания 324 «Проклятие Ула''тек» — квестовые связи (world DB): кто даёт/сдаёт квесты
-- Сгенерировано build_server_impl.py 2026_12_26; репозиторий TrinityCore2 не изменялся
SET NAMES utf8mb4;
-- creature_queststarter: 2 строк
DELETE FROM `creature_queststarter` WHERE `quest` IN (92895,92897);
INSERT INTO `creature_queststarter` (`id`, `quest`, `VerifiedBuild`) VALUES
(236704,92895,0),
(236704,92897,0);

-- creature_questender: 2 строк
DELETE FROM `creature_questender` WHERE `quest` IN (92895,92897);
INSERT INTO `creature_questender` (`id`, `quest`, `VerifiedBuild`) VALUES
(236704,92895,0),
(236704,92897,0);
