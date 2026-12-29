-- Кампания 269 «Образ затемненного солнца» — квестовые связи (world DB): кто даёт/сдаёт квесты
-- Сгенерировано build_server_impl.py 2026_12_26; репозиторий TrinityCore2 не изменялся
SET NAMES utf8mb4;
-- creature_queststarter: 5 строк
DELETE FROM `creature_queststarter` WHERE `quest` IN (84996,84997,84998,85001,92405);
INSERT INTO `creature_queststarter` (`id`, `quest`, `VerifiedBuild`) VALUES
(231039,84996,65299),
(233252,84997,65727),
(233314,84998,65893),
(233312,85001,65893),
(250839,92405,64978);

-- creature_questender: 6 строк
DELETE FROM `creature_questender` WHERE `quest` IN (84996,84997,84998,85001,85002,92405);
INSERT INTO `creature_questender` (`id`, `quest`, `VerifiedBuild`) VALUES
(233252,84996,65727),
(233314,84997,65727),
(233314,84998,65893),
(233329,85001,65893),
(231266,85002,65512),
(231039,92405,65299);
