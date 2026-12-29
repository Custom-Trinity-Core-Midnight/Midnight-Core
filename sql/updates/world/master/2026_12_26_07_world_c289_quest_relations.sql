-- Кампания 289 «Восстание» — квестовые связи (world DB): кто даёт/сдаёт квесты
-- Сгенерировано build_server_impl.py 2026_12_26; репозиторий TrinityCore2 не изменялся
SET NAMES utf8mb4;
-- creature_questender: 8 строк
DELETE FROM `creature_questender` WHERE `quest` IN (38649,38692,38694,38695,38720,40632,41607,41916);
INSERT INTO `creature_questender` (`id`, `quest`, `VerifiedBuild`) VALUES
(92619,38649,0),
(92850,38692,0),
(94194,38694,0),
(92850,38695,0),
(93027,38720,0),
(100301,40632,0),
(104544,41607,0),
(103181,41916,0);

-- gameobject_questender: 2 строк
DELETE FROM `gameobject_questender` WHERE `quest` IN (43810,43812);
INSERT INTO `gameobject_questender` (`id`, `quest`, `VerifiedBuild`) VALUES
(252818,43810,0),
(252107,43812,0);
