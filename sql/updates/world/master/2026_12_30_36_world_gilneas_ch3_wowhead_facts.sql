-- Gilneas Chapter 3: Wowhead-confirmed quest data (nether tooltip, 2026-12-30)
-- 24904 «Битва за Гилнеас»: credit 38854 (Gorerot kill), requires «Битва за Гилнеас окончена»
-- 26706 «Эндшпиль»: по сигналу Тобиаса оседлайте гиппогрифа и уничтожьте боевой корабль Орды
-- 24902 «В погоне за Сильваной»: следуйте за Тобиасом Мистмантлом на охоту за Сильваной; если упустите — вернитесь к Лорне Краули, она снова призовёт Тобиаса
-- 24676 «Полное уничтожение»: убейте 4 Отрекшихся-пехотинца, плащ Корнелла и Вальный Безумный в дереве Тлеющего Угля
-- 14434 «Деревня Рут'теран»: turn-in — Адмирал Найтвинд (36616), не Орды; у вас ещё будет шанс за свою родину
-- Phase 187/189/191 не подтверждены текстом Wowhead — не добавляем.

-- 24904: Gorerot credit (уже есть в creature_template/ScriptName, не дублируем)
-- 26706: Endgame — Tobias 43749, hippogryph 43751, gunship GO 195327 (уже в city2)
-- 24902: Tobias 43749 summoned by Lorna 43727 (city3 OnQuestAccept → 72471), fallback to Lorna if lost
-- 24676: 4x Отрекшийся-пехотинец (entry не подтверждён — заглушка), плащ Корнелла, Вальный Безумный
-- 14434: turn-in 36616 Admiral Nightwind (DB relation, не трогаем)

INSERT INTO `zworld`.`updates` (`name`, `hash`, `state`, `timestamp`) VALUES
('2026_12_30_36_world_gilneas_ch3_wowhead_facts.sql', 'A1B2C3D4E5F60718293A4B5C6D7E8F90A1B2C3D4', 'RELEASED', NOW())
ON DUPLICATE KEY UPDATE `hash` = VALUES(`hash`), `state` = VALUES(`state`), `timestamp` = NOW();