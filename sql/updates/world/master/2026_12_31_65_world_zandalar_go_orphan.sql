-- Remove orphan gameobject spawn on Zandalar (map 1642) whose template 282518
-- is absent in gameobject_template.
SET NAMES utf8mb4;
DELETE FROM `gameobject` WHERE `guid` = 400000000001149521 AND `id` = 282518 AND `map` = 1642;
