-- Remove invalid spell_script_names rows: spells 55174/59932 are quests "Cooking Meat",
-- handled by quest scripts quest_cooking_meat_alliance / quest_cooking_meat_horde.
SET NAMES utf8mb4;

DELETE FROM `spell_script_names`
WHERE `ScriptName` IN ('spell_cooking_meat_q55174', 'spell_cooking_meat_q59932');
