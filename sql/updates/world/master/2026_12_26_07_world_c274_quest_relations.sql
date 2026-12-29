-- Кампания 274 «Экскурс в историю Эльфы» — квестовые связи (world DB): кто даёт/сдаёт квесты
-- Сгенерировано build_server_impl.py 2026_12_26; репозиторий TrinityCore2 не изменялся
SET NAMES utf8mb4;
-- creature_queststarter: 1 строк
DELETE FROM `creature_queststarter` WHERE `quest` IN (49787);
INSERT INTO `creature_queststarter` (`id`, `quest`, `VerifiedBuild`) VALUES
(126332,49787,58238);

-- creature_questender: 2 строк
DELETE FROM `creature_questender` WHERE `quest` IN (49354,49787);
INSERT INTO `creature_questender` (`id`, `quest`, `VerifiedBuild`) VALUES
(130133,49354,63305),
(130919,49787,58238);
