-- Кампания 225 «Военная кампания» — дроп существ (world.creature_loot_template)
-- Строк: 2; entry: 1. Источник: лист «Дроп»
-- Сгенерировано build_server_impl.py 2026_12_26; репозиторий TrinityCore2 не изменялся
SET NAMES utf8mb4;

DELETE FROM `creature_loot_template` WHERE `Entry` IN (126264);
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(126264,1,700000,3,0,1,0,1,1,'Reference World drop greens loot'),
(126264,1,700008,100,0,1,0,1,1,'Reference World drop junk loot');
