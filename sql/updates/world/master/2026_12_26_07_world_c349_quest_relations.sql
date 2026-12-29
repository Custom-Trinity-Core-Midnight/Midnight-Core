-- Кампания 349 «Обещание завтрашнего дня» — квестовые связи (world DB): кто даёт/сдаёт квесты
-- Сгенерировано build_server_impl.py 2026_12_26; репозиторий TrinityCore2 не изменялся
SET NAMES utf8mb4;
-- creature_queststarter: 5 строк
DELETE FROM `creature_queststarter` WHERE `quest` IN (95533,98832,98833,98834,98836);
INSERT INTO `creature_queststarter` (`id`, `quest`, `VerifiedBuild`) VALUES
(16802,95533,69497),
(274915,98832,71586),
(248567,98833,71586),
(248567,98834,71586),
(248567,98836,71586);

-- creature_questender: 6 строк
DELETE FROM `creature_questender` WHERE `quest` IN (95533,98832,98833,98834,98836);
INSERT INTO `creature_questender` (`id`, `quest`, `VerifiedBuild`) VALUES
(16802,95533,69497),
(248567,98832,71586),
(248567,98833,71586),
(248567,98834,71586),
(265173,98836,71586),
(277031,98836,71586);
