-- Кампания 215 «Battle for Azeroth» — дроп существ (world.creature_loot_template)
-- Строк: 10; entry: 3. Источник: лист «Дроп»
-- Сгенерировано build_server_impl.py 2026_12_26; репозиторий TrinityCore2 не изменялся
SET NAMES utf8mb4;

DELETE FROM `creature_loot_template` WHERE `Entry` IN (124953,125411,125464);
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(124953,0,152576,66,0,1,0,1,3,'Tidespray Linen'),
(124953,0,152577,9,0,1,0,1,1,'Deep Sea Satin'),
(124953,0,172954,0.01,1,1,0,4,4,'Echo of Mortality'),
(124953,1,700000,10,0,1,0,1,1,'Reference World drop greens loot'),
(124953,1,700001,19,0,1,0,1,1,'Reference World drop junk loot'),
(125411,0,154897,27,0,1,0,1,4,'Stringy Loins'),
(125411,1,700000,3,0,1,0,1,1,'Reference World drop greens loot'),
(125411,1,700005,100,0,1,0,1,1,'Reference World drop junk loot'),
(125464,1,700000,3,0,1,0,1,1,'Reference World drop greens loot'),
(125464,1,700004,100,0,1,0,1,1,'Reference World drop junk loot');
