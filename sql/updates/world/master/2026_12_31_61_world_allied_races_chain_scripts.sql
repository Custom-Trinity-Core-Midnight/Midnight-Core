-- Allied races intro quest chains: C++ quest scripts (ScriptName) binding.
-- Quests are completed on accept via QuestScript::OnQuestStatusChange.
-- Nightborne (39985-40123) and Vulpera (58122, 58124) are already bound.
SET NAMES utf8mb4;

-- Void Elf (Telogrus Rift)
UPDATE `quest_template_addon` SET `ScriptName`='quest_void_elf_chain' WHERE `ID` IN (49788, 50305);

-- Lightforged Draenei (Vindicaar)
UPDATE `quest_template_addon` SET `ScriptName`='quest_lightforged_chain' WHERE `ID` IN (49772, 50313);

-- Dark Iron Dwarf (BRD Hub)
UPDATE `quest_template_addon` SET `ScriptName`='quest_dark_iron_chain' WHERE `ID` IN (51486, 53500);

-- Kul Tiran
UPDATE `quest_template_addon` SET `ScriptName`='quest_kul_tiran_chain' WHERE `ID` IN (55142, 55146);

-- Mechagnome
UPDATE `quest_template_addon` SET `ScriptName`='quest_mechagnome_chain' WHERE `ID` IN (58146, 58147);

-- Mag'har Orc
UPDATE `quest_template_addon` SET `ScriptName`='quest_maghar_chain' WHERE `ID` IN (81888, 81889);

-- Earthen
UPDATE `quest_template_addon` SET `ScriptName`='quest_earthen_chain' WHERE `ID` IN (79200, 83328);

-- Haranir
UPDATE `quest_template_addon` SET `ScriptName`='quest_haranir_chain' WHERE `ID` IN (90957, 90958);
