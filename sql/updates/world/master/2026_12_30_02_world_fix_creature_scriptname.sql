-- Fix malformed values in creature.ScriptName:
-- leftover fragments such as ' 47213', ' 47213)', '0' and comment tails.
-- A valid script name is an identifier: letters, digits and underscore, starting with a letter or underscore.
UPDATE `creature`
SET `ScriptName` = ''
WHERE `ScriptName` <> ''
  AND `ScriptName` NOT REGEXP '^[A-Za-z_][A-Za-z0-9_]*$';
