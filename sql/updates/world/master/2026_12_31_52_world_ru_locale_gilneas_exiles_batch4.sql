-- ruRU localization batch 4 (wowhead.ru quest pages): fill missing texts

INSERT INTO `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`) VALUES
(24546, 'ruRU', 'Значит, ты удержал свои земли! Если все будут такими же стойкими, то мы выгоним Альянс с нашей территории.'),
(24551, 'ruRU', '<Кровавый Эфес смотрит на медали, потом разжимает руку, и они падают на песок. Он ухмыляется, обнажая в улыбке зубы.>$b$bВот ЭТО мне нравится, |3-6(Друид)! Напомни-ка свое имя?$b$bТы далеко пойдешь.'),
(24552, 'ruRU', 'О да... Я вижу в твоих глазах коварство, которого не было раньше. Отлично, |3-6(Паладин).'),
(24565, 'ruRU', 'Спасибо, Флад. Я рад видеть, что ты вернулся цел и невредим. Изменения, произошедшие с этими существами, просто поразительны.'),
(24566, 'ruRU', 'Ничего себе. Кажется, эту силу трудно контролировать…$b$bПожалуйста, не говори об этом Наралексу. Это только расстроит его.')
ON DUPLICATE KEY UPDATE `RewardText` = IF(`RewardText` IS NULL OR `RewardText` = '', VALUES(`RewardText`), `RewardText`);

INSERT INTO `quest_request_items_locale` (`ID`, `locale`, `CompletionText`) VALUES
(24551, 'ruRU', 'Ты выглядишь, как |3-6(Друид), которому есть, чем похвастаться. Какие новости с поля?')
ON DUPLICATE KEY UPDATE `CompletionText` = IF(`CompletionText` IS NULL OR `CompletionText` = '', VALUES(`CompletionText`), `CompletionText`);
