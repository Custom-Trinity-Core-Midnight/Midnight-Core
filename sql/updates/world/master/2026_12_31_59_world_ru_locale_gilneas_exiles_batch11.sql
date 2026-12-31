-- ruRU localization batch 11 (wowhead.ru quest pages): fill missing texts

INSERT INTO `quest_template_locale` (`ID`, `locale`, `LogTitle`, `LogDescription`, `QuestDescription`) VALUES
(24867, 'ruRU', '', '', 'Placeholder, $n! This is a placeholder lumberjack quest. You? Grab that lumberjack. And do something ... placeholder-y with him.$b$bYou heard me.'),
(24936, 'ruRU', '', '', 'There are powerful and evil magics at work in this village, $n. Yngwie, was tough. In fact, he was probably too tough.$b$bIf you were to drag his body over to the big blue bonfire and toss it in, you\'d release his soul. Destroying it would deal with the Oomlot chieftain for good, and ensure that the attacks upon the Town-In-A-Box come to an end.')
ON DUPLICATE KEY UPDATE
  `LogTitle` = IF(`LogTitle` IS NULL OR `LogTitle` = '', VALUES(`LogTitle`), `LogTitle`),
  `LogDescription` = IF(`LogDescription` IS NULL OR `LogDescription` = '', VALUES(`LogDescription`), `LogDescription`),
  `QuestDescription` = IF(`QuestDescription` IS NULL OR `QuestDescription` = '', VALUES(`QuestDescription`), `QuestDescription`);

INSERT INTO `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`) VALUES
(59947, 'ruRU', 'Рада видеть вас живыми и здоровыми. Вы – настоящее доказательство стойкости Орды!$b$bБудем надеяться, мастерство этого Герберта под стать его безумному упрямству.'),
(59951, 'ruRU', 'Хорошо! Я чувствую, что благословение духов озаряет тебя.$b$bСосредоточься, и тебе откроется новый облик.'),
(59952, 'ruRU', 'Из этих компонентов несложно сделать надежную ловушку.$b$bБыть охотником – это еще и умение использовать все, что есть под рукой.'),
(59953, 'ruRU', 'Признаюсь, мне стыдно, что я не сразу узнал этого зверя.$b$bОн силен, если так долго выживал один!$b$bДавай я научу тебя еще одному приему. Любой мало-мальски стоящий охотник должен приручить нескольких животных для разных ситуаций.'),
(59970, 'ruRU', 'Мы заключили сделку.$b$bЗови, и я приду к тебе из Бездны.$b$b<Демон Бездны смотрит на труп гоблина.>$b$bПосмотрим, окажешься ли ты сильнее тех, кто был до тебя.'),
(59975, 'ruRU', 'Цитадель Темного Молота виднеется впереди. $b$bУ Герберта... не совсем обычный план.'),
(59978, 'ruRU', 'Мы должны найти способ спасти воеводу Громовое Копыто.'),
(59979, 'ruRU', 'Теперь ряды огров поредели, и у нас хватит времени сорвать их планы.'),
(59980, 'ruRU', 'Отлично! Ты случайно не придумал, как взорвать их так, чтобы осталось немного взрывчатки?$b$bЯ так и думал. Ну ладно. Я найду, чем взорвать своих врагов.'),
(59981, 'ruRU', 'Спасибо за помощь, но огров мое спасение не остановит. $b$bОни собрали достаточно жизненной силы, чтобы завершить ритуал!'),
(59984, 'ruRU', 'Орда одержала победу! Пора возвращаться в Оргриммар. Нас встретят как героев и победителей!'),
(59985, 'ruRU', 'Как приятно вернуться в Оргриммар! $b$bМне нужно отчитаться перед вождем, но также у меня есть к тебе небольшая просьба...'),
(60162, 'ruRU', 'Ты уже научился всему, чему только можно было, Ригормортис. $b$bМожешь отправляться навстречу приключениям, приручать новых зверей и расширять свою коллекцию.$b$bЕсли захочешь оставить или забрать своих спутников, поговори со мной или с любым другим смотрителем стойл, что повстречается тебе в твоих путешествиях.'),
(60343, 'ruRU', 'Эй, Торлантейн! Давненько не виделись!$b$bВоевода Люторез попросила меня показать тебе округу. Что ж, пошли!'),
(60344, 'ruRU', 'Воевода Люторез велела дать тебе верховое животное, но сначала надо кое-что сделать.'),
(60359, 'ruRU', 'Пока "Хвост виверны" остается твоим домом, мы будем ждать тебя у нашего очага!')
ON DUPLICATE KEY UPDATE `RewardText` = IF(`RewardText` IS NULL OR `RewardText` = '', VALUES(`RewardText`), `RewardText`);

INSERT INTO `quest_request_items_locale` (`ID`, `locale`, `CompletionText`) VALUES
(59952, 'ruRU', 'Ты принес компоненты? Частица льда у Герберта, еще две детали были где-то тут.'),
(59970, 'ruRU', 'Я вижу у тебя гримуар, с помощью которого провели ритуал связи.'),
(59981, 'ruRU', 'Меня связали этими камнями? Наверное, даже до огров доходили слухи о моей силе!'),
(60344, 'ruRU', 'Добро пожаловать в стойла, Охотник. Я тебя ждал.'),
(60359, 'ruRU', 'Чем могу помочь, Маг? Хочешь здесь остановиться?')
ON DUPLICATE KEY UPDATE `CompletionText` = IF(`CompletionText` IS NULL OR `CompletionText` = '', VALUES(`CompletionText`), `CompletionText`);
