-- Temple of Sethraliss: bind new C++ scripts for Avatar of Sethraliss encounter adds
UPDATE `creature_template` SET `AIName`='', `ScriptName`='npc_heart_guardian' WHERE `entry`=139946;
UPDATE `creature_template` SET `AIName`='', `ScriptName`='npc_energy_fragment' WHERE `entry`=142929;
UPDATE `creature_template` SET `AIName`='', `ScriptName`='npc_twisted_hexxer' WHERE `entry`=136250;
UPDATE `creature_template` SET `AIName`='', `ScriptName`='npc_plague_doctor' WHERE `entry`=139949;
UPDATE `creature_template` SET `AIName`='', `ScriptName`='npc_plague_toad' WHERE `entry` IN (137233, 146695, 146697, 146698, 146699, 146700);
