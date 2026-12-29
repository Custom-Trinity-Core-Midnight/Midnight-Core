-- Кампания 280 «Штормхейм» — механики существ (world DB)
-- Секции: creature_template_spell, smart_scripts, creature_template (AIName/ScriptName), spell_script_names
-- Сгенерировано build_server_impl.py 2026_12_26; репозиторий TrinityCore2 не изменялся
SET NAMES utf8mb4;
-- creature_template: AIName / ScriptName
UPDATE `creature_template` SET `ScriptName`='boss_odyn_hov' WHERE `entry`=95676;

-- spell_script_names: 9 строк
DELETE FROM `spell_script_names` WHERE `spell_id` IN (227512,227816,228187,228226,228246,228250,228744,228810,228818);
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(227512,'spell_multi_headed_proc_guarm'),
(227816,'spell_headlong_charge_trigger'),
(228187,'spell_guardians_breath_color_selector'),
(228226,'spell_lick_selector_guarm'),
(228246,'spell_lick_selector_guarm'),
(228250,'spell_lick_selector_guarm'),
(228744,'spell_volatile_foam_aura_initial_red'),
(228810,'spell_volatile_foam_aura_initial_green'),
(228818,'spell_volatile_foam_aura_initial_blue');
