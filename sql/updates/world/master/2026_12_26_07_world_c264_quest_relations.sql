-- Кампания 264 «Нижняя Шахта» — квестовые связи (world DB): кто даёт/сдаёт квесты
-- Сгенерировано build_server_impl.py 2026_12_26; репозиторий TrinityCore2 не изменялся
SET NAMES utf8mb4;
-- creature_questender: 2 строк
DELETE FROM `creature_questender` WHERE `quest` IN (83137,83139);
INSERT INTO `creature_questender` (`id`, `quest`, `VerifiedBuild`) VALUES
(227531,83137,65727),
(225587,83139,65727);
