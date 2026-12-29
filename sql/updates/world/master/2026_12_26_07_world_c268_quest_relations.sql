-- Кампания 268 «Экскурс в историю Эфириалы» — квестовые связи (world DB): кто даёт/сдаёт квесты
-- Сгенерировано build_server_impl.py 2026_12_26; репозиторий TrinityCore2 не изменялся
SET NAMES utf8mb4;
-- creature_queststarter: 4 строк
DELETE FROM `creature_queststarter` WHERE `quest` IN (63976,63977,63979,63980);
INSERT INTO `creature_queststarter` (`id`, `quest`, `VerifiedBuild`) VALUES
(156688,63976,0),
(178908,63977,0),
(178908,63979,0),
(178908,63980,0);

-- creature_questender: 4 строк
DELETE FROM `creature_questender` WHERE `quest` IN (63976,63977,63979,63980);
INSERT INTO `creature_questender` (`id`, `quest`, `VerifiedBuild`) VALUES
(178908,63976,0),
(178908,63977,0),
(178908,63979,0),
(160090,63980,0);
