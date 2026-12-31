-- Fill missing ruRU quest texts for Exile's Reach quests 54952 and 59931
-- Source: official ruRU locale data (lw_tdb.quest_template_locale, VerifiedBuild 69587)
INSERT INTO `quest_template_locale` (`ID`, `locale`, `LogDescription`, `QuestDescription`, `QuestCompletionLog`, `VerifiedBuild`)
VALUES
(54952, 'ruRU', 'Поищите в лагере выживших участников экспедиции.', 'Капитан Гэррик отправилась на поиски выживших. Судя по всему, это она зажгла костер.\\n\\nВстреться с ней и узнай, что ей удалось обнаружить.\\n\\nЯ отправлюсь вглубь острова на поиски спасшихся... и источника атаковавшей нас магии.', 'Поговорите с капитаном Гэррик в заброшенном лагере.', 69587),
(59931, 'ruRU', 'Поищите в лагере выживших участников экспедиции.', 'Брека Люторез отправилась на север в поисках выживших. Присоединись к ней и узнай, что она обнаружила.\\n\\nЯ отправлюсь вглубь острова разыскивать остальных. Там и встретимся.', 'Поговорите с воеводой Брекой Люторез в заброшенном лагере.', 69587)
ON DUPLICATE KEY UPDATE
  `LogDescription` = IF(`LogDescription` IS NULL OR `LogDescription` = '', VALUES(`LogDescription`), `LogDescription`),
  `QuestDescription` = IF(`QuestDescription` IS NULL OR `QuestDescription` = '', VALUES(`QuestDescription`), `QuestDescription`),
  `QuestCompletionLog` = IF(`QuestCompletionLog` IS NULL OR `QuestCompletionLog` = '', VALUES(`QuestCompletionLog`), `QuestCompletionLog`);
