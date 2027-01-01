-- Bazaar of Watchful Eyes: Eye of Sethraliss must be visible and targetable for spellclick
-- unit_flags2: clear UNIT_FLAG2_UNTARGETABLE_BY_CLIENT (0x04000000) and UNIT_FLAG2_HIDE_BODY (0x2)
-- unit_flags: clear UNIT_FLAG_UNINTERACTIBLE (0x02000000)
-- npcflag: add UNIT_NPC_FLAG_SPELLCLICK (0x01000000)
UPDATE `creature_template`
SET `npcflag` = `npcflag` | 16777216,
    `unit_flags` = `unit_flags` & ~33554432,
    `unit_flags2` = `unit_flags2` & ~67108866
WHERE `entry` IN (135336, 136154, 139163);
