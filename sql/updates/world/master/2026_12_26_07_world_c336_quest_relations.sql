-- Кампания 336 «Пропуск вступления Вечной Песни» — квестовые связи (world DB): кто даёт/сдаёт квесты
-- Сгенерировано build_server_impl.py 2026_12_26; репозиторий TrinityCore2 не изменялся
SET NAMES utf8mb4;
-- creature_questender: 4 строк
DELETE FROM `creature_questender` WHERE `quest` IN (86733,86734,86736,86737);
INSERT INTO `creature_questender` (`id`, `quest`, `VerifiedBuild`) VALUES
(235787,86733,66192),
(235787,86734,66192),
(235787,86736,66192),
(236739,86737,66192);
