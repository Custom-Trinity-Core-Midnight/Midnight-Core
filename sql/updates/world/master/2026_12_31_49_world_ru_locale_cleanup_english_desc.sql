-- Remove non-localized English QuestDescription rows accidentally inserted for 24867, 24936
-- (they were written by batch1 from an unlocalized wowhead page carrying the "Ёорл" sample name)
DELETE FROM `quest_template_locale`
WHERE `locale` = 'ruRU'
  AND `ID` IN (24867, 24936)
  AND (`LogTitle` IS NULL OR `LogTitle` = '')
  AND (`LogDescription` IS NULL OR `LogDescription` = '')
  AND (`QuestCompletionLog` IS NULL OR `QuestCompletionLog` = '')
  AND (`QuestDescription` IS NULL OR `QuestDescription` NOT REGEXP '[А-Яа-яЁё]');
