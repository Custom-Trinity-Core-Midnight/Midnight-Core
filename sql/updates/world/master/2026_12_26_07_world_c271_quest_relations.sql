-- Кампания 271 «Острие клинка» — квестовые связи (world DB): кто даёт/сдаёт квесты
-- Сгенерировано build_server_impl.py 2026_12_26; репозиторий TrinityCore2 не изменялся
SET NAMES utf8mb4;
-- creature_queststarter: 1 строк
DELETE FROM `creature_queststarter` WHERE `quest` IN (84957);
INSERT INTO `creature_queststarter` (`id`, `quest`, `VerifiedBuild`) VALUES
(233603,84957,62493);

-- creature_questender: 1 строк
DELETE FROM `creature_questender` WHERE `quest` IN (84956);
INSERT INTO `creature_questender` (`id`, `quest`, `VerifiedBuild`) VALUES
(233603,84956,62493);
