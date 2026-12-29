-- Кампания 226 «Battle for Azeroth» — механики существ (world DB)
-- Секции: creature_template_spell, smart_scripts, creature_template (AIName/ScriptName), spell_script_names
-- Сгенерировано build_server_impl.py 2026_12_26; репозиторий TrinityCore2 не изменялся
SET NAMES utf8mb4;
-- creature_template_spell (способности существ): 2 строк
DELETE FROM `creature_template_spell` WHERE `CreatureID` IN (131613);
INSERT INTO `creature_template_spell` (`CreatureID`,`Index`,`Spell`,`VerifiedBuild`) VALUES
(131613,0,259769,44325),
(131613,1,259794,44325);

-- spell_script_names: 8 строк
DELETE FROM `spell_script_names` WHERE `spell_id` IN (250241,250368,250372,255371,255421,257407,257483,259531);
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(250241,'spell_volkaal_rapid_decay'),
(250368,'spell_volkaal_noxious_stench'),
(250372,'spell_volkaal_lingering_nausea'),
(255371,'spell_rezan_terrifying_visage'),
(255421,'spell_rezan_devour'),
(257407,'spell_rezan_pursuit'),
(257483,'spell_rezan_pile_of_bones_slow'),
(259531,'spell_volkaal_reanimate');
