-- Кампания 1 «Военная кампания» — квестовые связи (world DB): кто даёт/сдаёт квесты
-- Сгенерировано build_server_impl.py 2026_12_26; репозиторий TrinityCore2 не изменялся
SET NAMES utf8mb4;
-- creature_queststarter: 7 строк
DELETE FROM `creature_queststarter` WHERE `quest` IN (46727,46728,46729,47099,47186,47189,51341);
INSERT INTO `creature_queststarter` (`id`, `quest`, `VerifiedBuild`) VALUES
(49748,46727,42614),
(120756,46728,52607),
(124630,46729,52649),
(121235,47099,52649),
(121235,47186,53040),
(121235,47189,53040),
(120922,51341,60822);

-- creature_questender: 6 строк
DELETE FROM `creature_questender` WHERE `quest` IN (46727,46728,46729,47099,47186,47189);
INSERT INTO `creature_questender` (`id`, `quest`, `VerifiedBuild`) VALUES
(120756,46727,56311),
(120922,46728,60822),
(121235,46729,52808),
(124630,47099,52649),
(121235,47186,53040),
(121235,47189,53040);
