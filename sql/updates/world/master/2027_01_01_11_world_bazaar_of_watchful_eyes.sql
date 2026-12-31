-- Bazaar of Watchful Eyes (Temple of Sethraliss): orb event NPC scripts, spellclick and spell scripts
UPDATE `creature_template` SET `AIName`='', `ScriptName`='npc_eye_of_sethraliss' WHERE `entry` IN (135336, 136154, 139163);
UPDATE `creature_template` SET `AIName`='', `ScriptName`='npc_orb_watcher' WHERE `entry`=135007;
UPDATE `creature_template` SET `AIName`='', `ScriptName`='npc_faithless_consort' WHERE `entry`=135971;

-- Siphon Energy (274095) cast by Eye of Sethraliss on the clicking player (cast_flags 2 = target is clicker)
INSERT IGNORE INTO `npc_spellclick_spells` (`npc_entry`, `spell_id`, `cast_flags`, `user_type`) VALUES
(135336, 274095, 2, 0),
(136154, 274095, 2, 0),
(139163, 274095, 2, 0);

INSERT IGNORE INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(267633, 'spell_strip'),
(265755, 'spell_reclaimed_orb'),
(274095, 'spell_siphon_energy');
