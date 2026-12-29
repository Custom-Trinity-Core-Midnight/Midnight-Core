-- Кампания 337 «Тестирование интерфейса» — точки интереса квестов (world.quest_poi + quest_poi_points)
-- quest_poi: 3 строк (world 3 + из листа POI_квестов 0); quest_poi_points: 3 строк (world 3 + 0)
-- Квестов: 1. Сгенерировано build_server_impl.py 2026_12_26; репозиторий TrinityCore2 не изменялся
SET NAMES utf8mb4;

DELETE FROM `quest_poi_points` WHERE `QuestID` IN (83561);
DELETE FROM `quest_poi` WHERE `QuestID` IN (83561);
INSERT INTO `quest_poi` (`QuestID`,`BlobIndex`,`Idx1`,`ObjectiveIndex`,`QuestObjectiveID`,`QuestObjectID`,`MapID`,`UiMapID`,`Priority`,`Flags`,`WorldEffectID`,`PlayerConditionID`,`NavigationPlayerConditionID`,`SpawnTrackingID`,`AlwaysAllowMergingBlobs`,`VerifiedBuild`) VALUES
(83561,0,0,-1,0,0,0,2395,0,0,0,0,0,3169904,0,66384),
(83561,0,1,31,0,0,0,2395,0,0,0,0,0,3169904,0,66384),
(83561,0,2,32,0,0,0,2395,0,0,0,0,0,3169904,0,66384);
INSERT INTO `quest_poi_points` (`QuestID`,`Idx1`,`Idx2`,`X`,`Y`,`Z`,`VerifiedBuild`) VALUES
(83561,0,0,5948,-4363,109,66384),
(83561,1,0,5948,-4363,109,66384),
(83561,2,0,5948,-4363,109,66384);
