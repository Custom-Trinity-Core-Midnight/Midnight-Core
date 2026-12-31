-- Nightborne (race 27) intro quest chain script binding.
-- quest_template_addon.ScriptName = 'quest_nightborne_chain' -> Scripts/Custom/nightborne_chain.cpp
-- Quests: 39985->39986->39987->40008->40123->40009, plus 40010 and 40011 (Suramar intro).
UPDATE `quest_template_addon`
SET `ScriptName` = 'quest_nightborne_chain'
WHERE `ID` IN (39985, 39986, 39987, 40008, 40123, 40009, 40010, 40011)
  AND `ScriptName` = '';
