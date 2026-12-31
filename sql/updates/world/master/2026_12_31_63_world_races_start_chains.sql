-- Race start quest chains: Goblin (Kezan), Worgen (Gilneas), Dracthyr (Forbidden Reach),
-- Pandaren Alliance (81886/81887). 81888/81889 already bound to quest_maghar_chain.
SET NAMES utf8mb4;

-- Goblin: all Kezan quests (QuestSortID 4737)
INSERT INTO `quest_template_addon` (`ID`, `ScriptName`)
SELECT q.`ID`, '' FROM `quest_template` q
LEFT JOIN `quest_template_addon` a ON a.`ID` = q.`ID`
WHERE q.`QuestSortID` = 4737 AND a.`ID` IS NULL;

UPDATE `quest_template_addon` a
JOIN `quest_template` q ON q.`ID` = a.`ID`
SET a.`ScriptName` = 'quest_goblin_chain'
WHERE q.`QuestSortID` = 4737;

-- Worgen: all Gilneas quests (QuestSortID 4755)
INSERT INTO `quest_template_addon` (`ID`, `ScriptName`)
SELECT q.`ID`, '' FROM `quest_template` q
LEFT JOIN `quest_template_addon` a ON a.`ID` = q.`ID`
WHERE q.`QuestSortID` = 4755 AND a.`ID` IS NULL;

UPDATE `quest_template_addon` a
JOIN `quest_template` q ON q.`ID` = a.`ID`
SET a.`ScriptName` = 'quest_worgen_chain'
WHERE q.`QuestSortID` = 4755;

-- Dracthyr: Forbidden Reach (13769) + intro 84424, 85026
INSERT INTO `quest_template_addon` (`ID`, `ScriptName`)
SELECT q.`ID`, '' FROM `quest_template` q
LEFT JOIN `quest_template_addon` a ON a.`ID` = q.`ID`
WHERE q.`QuestSortID` = 13769 AND a.`ID` IS NULL;

UPDATE `quest_template_addon` a
JOIN `quest_template` q ON q.`ID` = a.`ID`
SET a.`ScriptName` = 'quest_dracthyr_chain'
WHERE q.`QuestSortID` = 13769 OR q.`ID` IN (84424, 85026);

-- Pandaren (Alliance intro)
UPDATE `quest_template_addon` SET `ScriptName` = 'quest_pandaren_chain'
WHERE `ID` IN (81886, 81887) AND `ScriptName` = '';
