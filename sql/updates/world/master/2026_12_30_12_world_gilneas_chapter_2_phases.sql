-- Ported from TrinityCore2 commit 3885040dbc (Worgen/Gilneas starting area fixes) and bee49bb435 (Gilneas City Gate)

-- === 2026_08_31_02_fix_worgen.sql ===

UPDATE `creature_template` SET `AIName` = '', `ScriptName` = 'npc_gilnean_crow' WHERE `entry` = 50260;
UPDATE `creature` SET `ScriptName` = 'npc_gilnean_crow' WHERE `id` = 50260;
UPDATE `creature` SET `PhaseId` = 169 WHERE `guid` = 801692;
-- === 2026_08_31_04_gilneas_phase_169_170.sql ===
-- Gilneas City 169/170: mutually exclusive layers for Merchant Square chapter 1.
-- Source of truth is spell_area 59073/49416 on area 4756 (quest_start 14091,
-- quest_start_status 64 = rewarded). Unconditional phase_area 170 on 4756 plus
-- gilneas_phases AddPhase(170) stacked both layers. Westfall/Tanaan 170 untouched.

-- 169 on Gilneas City: until Something's Amiss (14091) is rewarded, not Lockdown.
DELETE FROM `conditions`
WHERE `SourceTypeOrReferenceId` = 26
  AND `SourceGroup` = 169
  AND `SourceEntry` = 4755;

INSERT INTO `conditions`
(`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`,
 `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`,
 `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`)
VALUES
(26, 169, 4755, 0, 0, 8, 0, 14091, 0, 0, 1, 0, 0, '',
 'Gilneas City phase 169 until quest 14091 is rewarded');

-- 170 on Gilneas City: 14091 rewarded (was complete) AND 14159 not rewarded.
UPDATE `conditions`
SET `ConditionTypeOrReference` = 8,
    `Comment` = 'Gilneas City phase 170 after quest 14091 is rewarded'
WHERE `SourceTypeOrReferenceId` = 26
  AND `SourceGroup` = 170
  AND `SourceEntry` = 4755
  AND `ConditionTypeOrReference` = 28
  AND `ConditionValue1` = 14091;

-- Merchant Square inherited 170 from 4755; the extra row had no conditions.
DELETE FROM `phase_area` WHERE `AreaId` = 4756 AND `PhaseId` = 170;

-- Orphan 169 condition: 4756 has no phase_area 169, so it never attached.
DELETE FROM `conditions`
WHERE `SourceTypeOrReferenceId` = 26
  AND `SourceGroup` = 169
  AND `SourceEntry` = 4756
  AND `ConditionValue1` = 14091;

-- === 2026_08_31_05_gilneas_phase_169_170_lockdown.sql ===
-- 169/170 switch at Lockdown (14078) reward, not Something's Amiss (14091).
-- 14078 is turned in to Walden (34863, phase 169) and RewardNextQuest auto-offers
-- 14091; 14091 is turned in to Liam 34913 who only exists in phase 170. Gating
-- 170 on 14091 reward left the player stuck in 169 with no Liam to turn in to.
-- spell_area 59073 on 4756 (quest 14091) is a separate invisibility/aura layer.

DELETE FROM `conditions`
WHERE `SourceTypeOrReferenceId` = 26
  AND `SourceGroup` = 169
  AND `SourceEntry` = 4755;

INSERT INTO `conditions`
(`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`,
 `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`,
 `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`)
VALUES
(26, 169, 4755, 0, 0, 8, 0, 14078, 0, 0, 1, 0, 0, '',
 'Gilneas City phase 169 until quest 14078 is rewarded');

-- 04 swapped 170 onto 14091; base dump already has 170/14078. Drop both
-- before re-insert so a re-run is not a duplicate-key abort.
DELETE FROM `conditions`
WHERE `SourceTypeOrReferenceId` = 26
  AND `SourceGroup` = 170
  AND `SourceEntry` = 4755
  AND `ConditionValue1` IN (14091, 14078);

INSERT INTO `conditions`
(`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`,
 `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`,
 `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`)
VALUES
(26, 170, 4755, 0, 0, 8, 0, 14078, 0, 0, 0, 0, 0, '',
 'Gilneas City phase 170 after quest 14078 is rewarded');

-- === 2026_08_31_06_quest_14098_merchant_square_doors.sql ===
-- Quest 14098 Evacuate the Merchant Square.
-- Doors are phaseGroup 379 (169-172), so they are already visible in 170.
-- C++ go_merchant_square_door now credits GO 195327 and casts Knocking 67869;
-- leftover SAI summons and 34981/35836 SmartAI would double-spawn / fight the
-- citizen script. 35830 is an invisible facing marker, not a quest giver.

UPDATE `gameobject_template`
SET `AIName` = ''
WHERE `entry` = 195327;

DELETE FROM `smart_scripts`
WHERE (`entryorguid` IN (195327, 19532700, 19532701) AND `source_type` IN (1, 9))
   OR (`entryorguid` IN (34981, 35836) AND `source_type` = 0);

UPDATE `creature_template`
SET `AIName` = '', `ScriptName` = 'npc_frightened_citizen'
WHERE `entry` IN (34981, 35836);

DELETE FROM `spell_script_names`
WHERE `spell_id` = 67869 AND `ScriptName` = 'spell_gilneas_knocking';
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`)
VALUES (67869, 'spell_gilneas_knocking');

DELETE FROM `creature_queststarter`
WHERE `id` = 35830 AND `quest` = 14098;

-- === 2026_08_31_07_gilneas_phase_171.sql ===
-- Gilneas phase 171 (Save Krennan / 14293): 35753 is PhaseId 171 with
-- Generic Quest Invisibility 1 (49414). Two conditions hid him.
--
-- 1) Westfall 171 used SourceEntry=0. addToPhases then attaches 26232 to
--    every area that has phase 171, including Gilneas City 4755.
-- 2) 171 on 4755 required 14159 NOT rewarded — inverted vs Questie and
--    spell_area 72870 (14159 rewarded until 14293 rewarded).
-- 3) Detect 49416 on Military District 4757 required 14294 rewarded, so
--    it never applied during 14293. Align it with 72870.

-- Westfall 171 is area 40 only, not a global phase-171 gate.
UPDATE `conditions`
SET `SourceEntry` = 40,
    `Comment` = 'Westfall phase 171 after quest 26232 is complete or rewarded'
WHERE `SourceTypeOrReferenceId` = 26
  AND `SourceGroup` = 171
  AND `SourceEntry` = 0
  AND `ConditionValue1` = 26232;

DELETE FROM `conditions`
WHERE `SourceTypeOrReferenceId` = 26
  AND `SourceGroup` = 171
  AND `SourceEntry` = 4755;

INSERT INTO `conditions`
(`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`,
 `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`,
 `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`)
VALUES
(26, 171, 4755, 0, 0, 8, 0, 14159, 0, 0, 0, 0, 0, '',
 'Gilneas City phase 171 after quest 14159 is rewarded'),
(26, 171, 4755, 0, 0, 8, 0, 14293, 0, 0, 1, 0, 0, '',
 'Gilneas City phase 171 until quest 14293 is rewarded');

UPDATE `spell_area`
SET `quest_start` = 14159,
    `quest_end` = 14293,
    `quest_start_status` = 64,
    `quest_end_status` = 43
WHERE `spell` = 49416
  AND `area` = 4757;

-- === 2026_08_31_08_gilneas_phase_172.sql ===
-- Gilneas phase 172 starts when Save Krennan (14293) is rewarded, not Time to
-- Regroup (14294). 14293 turns in to Godfrey 35906 in phase 171; 14294 is
-- started by the phase-172 Godfrey spawn. Gating 172 on 14294 left a gap with
-- no Godfrey after 171 dropped. Window matches spell_area 72872 and Questie
-- (14293 rewarded until 14221 Never Surrender).

DELETE FROM `conditions`
WHERE `SourceTypeOrReferenceId` = 26
  AND `SourceGroup` = 172
  AND `SourceEntry` = 4755;

INSERT INTO `conditions`
(`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`,
 `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`,
 `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`)
VALUES
(26, 172, 4755, 0, 0, 8, 0, 14293, 0, 0, 0, 0, 0, '',
 'Gilneas City phase 172 after quest 14293 is rewarded'),
(26, 172, 4755, 0, 0, 8, 0, 14221, 0, 0, 1, 0, 0, '',
 'Gilneas City phase 172 until quest 14221 is rewarded');

-- === 2026_08_31_09_gilneas_phase_187_188_190.sql ===
-- Gilneas City 187/188/190 were in phase_area with no conditions, so every
-- chapter-1 player also saw the Battle for Gilneas City layer. 38218 (mounted
-- Liam, "The Forsaken think we're weak") is PhaseId 187; 38474 is 187 at the
-- court; 38614 is 190. Windows follow spell_area 69485/69486/70695 and Questie.
-- Gate both 4755 (city) and 4714 (Gilneas zone) — OnAreaChange walks parents.

DELETE FROM `conditions`
WHERE `SourceTypeOrReferenceId` = 26
  AND `SourceGroup` IN (187, 188, 190)
  AND `SourceEntry` IN (4755, 4714);

INSERT INTO `conditions`
(`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`,
 `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`,
 `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`)
VALUES
-- 187: Push Them Out (24676) until The Hunt For Sylvanas (24902)
(26, 187, 4755, 0, 0, 8, 0, 24676, 0, 0, 0, 0, 0, '',
 'Gilneas City phase 187 after quest 24676 is rewarded'),
(26, 187, 4755, 0, 0, 8, 0, 24902, 0, 0, 1, 0, 0, '',
 'Gilneas City phase 187 until quest 24902 is rewarded'),
(26, 187, 4714, 0, 0, 8, 0, 24676, 0, 0, 0, 0, 0, '',
 'Gilneas phase 187 after quest 24676 is rewarded'),
(26, 187, 4714, 0, 0, 8, 0, 24902, 0, 0, 1, 0, 0, '',
 'Gilneas phase 187 until quest 24902 is rewarded'),
-- 188: 24902 until 24680 They Have Allies, But So Do We
(26, 188, 4755, 0, 0, 8, 0, 24902, 0, 0, 0, 0, 0, '',
 'Gilneas City phase 188 after quest 24902 is rewarded'),
(26, 188, 4755, 0, 0, 8, 0, 24680, 0, 0, 1, 0, 0, '',
 'Gilneas City phase 188 until quest 24680 is rewarded'),
(26, 188, 4714, 0, 0, 8, 0, 24902, 0, 0, 0, 0, 0, '',
 'Gilneas phase 188 after quest 24902 is rewarded'),
(26, 188, 4714, 0, 0, 8, 0, 24680, 0, 0, 1, 0, 0, '',
 'Gilneas phase 188 until quest 24680 is rewarded'),
-- 190: 24680 until 14434 (Keel Harbor / leave the start zone)
(26, 190, 4755, 0, 0, 8, 0, 24680, 0, 0, 0, 0, 0, '',
 'Gilneas City phase 190 after quest 24680 is rewarded'),
(26, 190, 4755, 0, 0, 8, 0, 14434, 0, 0, 1, 0, 0, '',
 'Gilneas City phase 190 until quest 14434 is rewarded');

-- === 2026_08_31_10_quest_14212_sacrifices.sql ===
-- Quest 14212 Sacrifices.
--
-- 1) Crowley's Horse 44427: spellclick 56685 had no quest gate, so anyone
--    could mount. 67001 (summon the vehicle) already required 14212 taken.
-- 2) Bloodfang Stalker 35229: 67063 SAI left them burning 15-30s then
--    stripped the DoT instead of dying. Duplicate spellhit rows also
--    double-credited with spell_gen_throw_torch. Credit stays in C++; SAI
--    only lights them and kills after a short burn.
-- 3) Cathedral 4761 listed phase 179 with no conditions, so Last Stand
--    NPCs were visible to every player who entered the cathedral (including
--    the 14212 ride). Gate it the same as city 4755 (14221 rewarded).

-- Spellclick 56685 only while Sacrifices is in the log (INCOMPLETE).
DELETE FROM `conditions`
WHERE `SourceTypeOrReferenceId` = 18
  AND `SourceGroup` = 44427
  AND `SourceEntry` = 56685;

INSERT INTO `conditions`
(`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`,
 `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`,
 `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`)
VALUES
(18, 44427, 56685, 0, 0, 9, 0, 14212, 0, 0, 0, 0, 0, '',
 'Crowley Horse 44427 - Spellclick 56685 only while quest 14212 is taken');

-- Replace the torch chain and the duplicate 30% enrage. Keep spawn evade
-- disable, the linked 30% enrage, and the enrage yell.
DELETE FROM `smart_scripts`
WHERE `entryorguid` = 35229
  AND `source_type` = 0
  AND ((`id` = 1 AND `link` = 2) OR `id` IN (2, 3, 4, 5, 6, 7));

INSERT INTO `smart_scripts`
(`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`,
 `event_chance`, `event_flags`,
 `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`,
 `action_type`, `action_param1`, `action_param2`, `action_param3`,
 `action_param4`, `action_param5`, `action_param6`,
 `target_type`, `target_param1`, `target_param2`, `target_param3`,
 `target_x`, `target_y`, `target_z`, `target_o`, `comment`)
VALUES
(35229, 0, 2, 3, 8, 0, 100, 512, 67063, 0, 0, 0, 0,
 11, 77676, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
 'Bloodfang Stalker - On Spellhit Throw Torch - Cast Flames'),
(35229, 0, 3, 4, 61, 0, 100, 0, 0, 0, 0, 0, 0,
 8, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
 'Bloodfang Stalker - Link - Set React Passive'),
(35229, 0, 4, 5, 61, 0, 100, 0, 0, 0, 0, 0, 0,
 18, 33554432, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
 'Bloodfang Stalker - Link - Set Unselectable'),
(35229, 0, 5, 0, 61, 0, 100, 0, 0, 0, 0, 0, 0,
 67, 1, 2000, 2500, 0, 0, 100, 1, 0, 0, 0, 0, 0, 0, 0,
 'Bloodfang Stalker - Link - Timed Event 2s'),
(35229, 0, 6, 0, 59, 0, 100, 0, 1, 0, 0, 0, 0,
 37, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0,
 'Bloodfang Stalker - On Timed Event 1 - Die');

-- Cathedral 4761 phase 179 had no conditions (always on).
DELETE FROM `conditions`
WHERE `SourceTypeOrReferenceId` = 26
  AND `SourceGroup` = 179
  AND `SourceEntry` = 4761;

INSERT INTO `conditions`
(`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`,
 `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`,
 `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`)
VALUES
(26, 179, 4761, 0, 0, 8, 0, 14221, 0, 0, 0, 0, 0, '',
 'Light''s Dawn Cathedral phase 179 after quest 14221 is rewarded');

-- === 2026_08_31_11_quest_14159_cellar_door.sql ===
-- Quest 14159 The Rebel Lord's Arsenal.
--
-- Video / sniff 18019: Cellar Door GOs on the same hatch.
--   195621 phase 170, state 1 (closed) — click to open, stairs to Josiah.
--   195430 phase 171, state 0 (open)  — after the bite, 14204 / 14293.
--   195430 phase 172, state 0 (open)  — 14293 turns in to Godfrey at this
--   hatch; 171 drops and 172 starts. Legion 35906 is phaseMask 12 (171+172)
--   at the hatch; BFA already split him into 171 and 172 spawns. Without a
--   172 hatch the open door vanishes on the 14293 reward.
-- world.pkt showed 170 still on after 14159 reward, so both GOs spawned at
-- once. 170/171 were only on city 4755; the cellar is 4757, and OnAreaChange
-- walks parents without excluding the child. Mirror the windows onto 4757 so
-- the closed hatch drops when 171 (and the open hatch) come in.
-- 59073 (phase 170) and 72870 (phase 171) were AUTOCAST-only (flags=1).
-- SendQuestUpdate only strips area auras with AUTOREMOVE; leftover 59073
-- is SPELL_AURA_PHASE and OnConditionChange puts 170 back. flags=3 matches
-- 49416 on 4757. 4756 had quest_end=0 and would recast 59073 in Merchant
-- Square after 14159 — same window as 4755/4757.
-- 35370 SmartAI never ran under npc_josiah_avery — drop it.

UPDATE `creature_template`
SET `AIName` = ''
WHERE `entry` = 35370;

UPDATE `creature_template_addon` SET `emote` = 473 WHERE `entry` = 35753;
UPDATE `creature_addon` SET `emote` = 473 WHERE `guid` = 210115275;

DELETE FROM `smart_scripts`
WHERE `entryorguid` = 35370 AND `source_type` = 0;

DELETE FROM `phase_area`
WHERE `AreaId` = 4757 AND `PhaseId` IN (170, 171);

INSERT INTO `phase_area` (`AreaId`, `PhaseId`, `Comment`)
VALUES
(4757, 170, 'Military District phase 170 until quest 14159 is rewarded'),
(4757, 171, 'Military District phase 171 after quest 14159 is rewarded');

DELETE FROM `conditions`
WHERE `SourceTypeOrReferenceId` = 26
  AND `SourceGroup` IN (170, 171)
  AND `SourceEntry` = 4757;

INSERT INTO `conditions`
(`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`,
 `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`,
 `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`)
VALUES
(26, 170, 4757, 0, 0, 8, 0, 14078, 0, 0, 0, 0, 0, '',
 'Military District phase 170 after quest 14078 is rewarded'),
(26, 170, 4757, 0, 0, 8, 0, 14159, 0, 0, 1, 0, 0, '',
 'Military District phase 170 until quest 14159 is rewarded'),
(26, 171, 4757, 0, 0, 8, 0, 14159, 0, 0, 0, 0, 0, '',
 'Military District phase 171 after quest 14159 is rewarded'),
(26, 171, 4757, 0, 0, 8, 0, 14293, 0, 0, 1, 0, 0, '',
 'Military District phase 171 until quest 14293 is rewarded');

UPDATE `conditions`
SET `Comment` = 'Gilneas City phase 170 until quest 14159 is rewarded'
WHERE `SourceTypeOrReferenceId` = 26
  AND `SourceGroup` = 170
  AND `SourceEntry` = 4755
  AND `ConditionValue1` = 14159
  AND `NegativeCondition` = 1;

UPDATE `spell_area`
SET `flags` = 3
WHERE `spell` = 59073
  AND `area` IN (4714, 4755, 4757);

UPDATE `spell_area`
SET `quest_start` = 14099,
    `quest_start_status` = 66,
    `quest_end` = 14159,
    `quest_end_status` = 43,
    `flags` = 3
WHERE `spell` = 59073
  AND `area` = 4756;

UPDATE `spell_area`
SET `flags` = 3
WHERE `spell` = 72870
  AND `area` IN (4757, 4758);

DELETE FROM `gameobject`
WHERE (`guid` IN (20406566, 20406567, 20406568))
   OR (`id` IN (195430, 195621) AND `map` = 654);

DELETE FROM `gameobject_addon`
WHERE `guid` IN (20406566, 20406567, 20406568);

INSERT INTO `gameobject`
(`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`,
 `PhaseId`, `PhaseGroup`, `terrainSwapMap`,
 `position_x`, `position_y`, `position_z`, `orientation`,
 `rotation0`, `rotation1`, `rotation2`, `rotation3`,
 `spawntimesecs`, `animprogress`, `state`, `ScriptName`, `VerifiedBuild`)
VALUES
(20406566, 195621, 654, 4755, 4757, '0', 0,
 170, 0, -1,
 -1790.03, 1435.53, 21.7358, 1.668168,
 -0.01063776, 0.01383495, 0.7405329, 0.6717935,
 7200, 255, 1, '', 18019),
(20406567, 195430, 654, 4755, 4757, '0', 0,
 171, 0, -1,
 -1790.04, 1435.53, 21.7363, 1.668168,
 -0.01063776, 0.01383495, 0.7405329, 0.6717935,
 7200, 255, 0, '', 18019),
(20406568, 195430, 654, 4755, 4757, '0', 0,
 172, 0, -1,
 -1790.04, 1435.53, 21.7363, 1.668168,
 -0.01063776, 0.01383495, 0.7405329, 0.6717935,
 7200, 255, 0, '', 18019);

DELETE FROM `creature_addon` WHERE `guid` IN (210115275);
DELETE FROM `creature` WHERE `guid` IN (210115275);

-- === 2026_08_31_12_gilneas_phase_180.sql ===
-- Gilneas zone 4714 phase 180. Dump leftover: comment says PHASE181, conditions
-- are 14222/14375 NOT rewarded, so every chapter-1 player gets 180. Questie has
-- no Gilneas chapter 180 (Lost Isles 5 / Tanaan). Map 654 has no PhaseId 180
-- spawns. Drop the zone row; leave 4720 and Tanaan 180 alone.

DELETE FROM `conditions`
WHERE `SourceTypeOrReferenceId` = 26
  AND `SourceGroup` = 180
  AND `SourceEntry` = 4714;

DELETE FROM `phase_area`
WHERE `AreaId` = 4714 AND `PhaseId` = 180;

-- === 2026_08_31_13_gilneas_phase_182.sql ===
-- Gilneas zone 4714 phase 182 had no conditions, so OnAreaChange (4757→4755→4714)
-- gave every chapter-1 player the Duskhaven invasion layer. Window is Questie
-- GILNEAS_CHAPTER_6 / spell_area 68482: Invasion (14321) until Leader of the
-- Pack (14386). Lost Isles 4720 / Tanaan 182 untouched.

DELETE FROM `conditions`
WHERE `SourceTypeOrReferenceId` = 26
  AND `SourceGroup` = 182
  AND `SourceEntry` = 4714;

INSERT INTO `conditions`
(`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`,
 `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`,
 `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`)
VALUES
(26, 182, 4714, 0, 0, 8, 0, 14321, 0, 0, 0, 0, 0, '',
 'Gilneas phase 182 after quest 14321 is rewarded'),
(26, 182, 4714, 0, 0, 8, 0, 14386, 0, 0, 1, 0, 0, '',
 'Gilneas phase 182 until quest 14386 is rewarded');

-- === 2026_08_31_14_gilneas_phase_183.sql ===
-- Gilneas zone 4714 phase 183 had no conditions. Window is Questie
-- GILNEAS_CHAPTER_7: Leader of the Pack (14386) until any Duskhaven escape
-- (14402 / 14405 / 14463). Lost Isles 4720 / Tanaan 183 untouched.

DELETE FROM `conditions`
WHERE `SourceTypeOrReferenceId` = 26
  AND `SourceGroup` = 183
  AND `SourceEntry` = 4714;

INSERT INTO `conditions`
(`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`,
 `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`,
 `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`)
VALUES
(26, 183, 4714, 0, 0, 8, 0, 14386, 0, 0, 0, 0, 0, '',
 'Gilneas phase 183 after quest 14386 is rewarded'),
(26, 183, 4714, 0, 0, 8, 0, 14402, 0, 0, 1, 0, 0, '',
 'Gilneas phase 183 until quest 14402 is rewarded'),
(26, 183, 4714, 0, 0, 8, 0, 14405, 0, 0, 1, 0, 0, '',
 'Gilneas phase 183 until quest 14405 is rewarded'),
(26, 183, 4714, 0, 0, 8, 0, 14463, 0, 0, 1, 0, 0, '',
 'Gilneas phase 183 until quest 14463 is rewarded');

-- === 2026_08_31_15_gilneas_phase_184.sql ===
-- Gilneas zone 4714 phase 184 had no conditions. Window is Questie
-- GILNEAS_CHAPTER_8: any Duskhaven escape (14402 / 14405 / 14463) until
-- Alas, Gilneas (14467). ElseGroup OR for the three starters. Lost Isles
-- 4720 / Tanaan 184 untouched.

DELETE FROM `conditions`
WHERE `SourceTypeOrReferenceId` = 26
  AND `SourceGroup` = 184
  AND `SourceEntry` = 4714;

INSERT INTO `conditions`
(`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`,
 `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`,
 `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`)
VALUES
(26, 184, 4714, 0, 0, 8, 0, 14402, 0, 0, 0, 0, 0, '',
 'Gilneas phase 184 after quest 14402 is rewarded'),
(26, 184, 4714, 0, 0, 8, 0, 14467, 0, 0, 1, 0, 0, '',
 'Gilneas phase 184 until quest 14467 is rewarded'),
(26, 184, 4714, 0, 1, 8, 0, 14405, 0, 0, 0, 0, 0, '',
 'Gilneas phase 184 after quest 14405 is rewarded'),
(26, 184, 4714, 0, 1, 8, 0, 14467, 0, 0, 1, 0, 0, '',
 'Gilneas phase 184 until quest 14467 is rewarded'),
(26, 184, 4714, 0, 2, 8, 0, 14463, 0, 0, 0, 0, 0, '',
 'Gilneas phase 184 after quest 14463 is rewarded'),
(26, 184, 4714, 0, 2, 8, 0, 14467, 0, 0, 1, 0, 0, '',
 'Gilneas phase 184 until quest 14467 is rewarded');

-- === 2026_08_31_16_gilneas_phase_186.sql ===
-- Gilneas zone 4714 phase 186 had no conditions (500+ Duskhaven/city NPCs).
-- Window is Questie GILNEAS_CHAPTER_9 / spell_area 69484: Alas, Gilneas
-- (14467) until Push Them Out (24676). Tanaan 186 untouched.

DELETE FROM `conditions`
WHERE `SourceTypeOrReferenceId` = 26
  AND `SourceGroup` = 186
  AND `SourceEntry` = 4714;

INSERT INTO `conditions`
(`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`,
 `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`,
 `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`)
VALUES
(26, 186, 4714, 0, 0, 8, 0, 14467, 0, 0, 0, 0, 0, '',
 'Gilneas phase 186 after quest 14467 is rewarded'),
(26, 186, 4714, 0, 0, 8, 0, 24676, 0, 0, 1, 0, 0, '',
 'Gilneas phase 186 until quest 24676 is rewarded');

-- === 2026_08_31_17_gilneas_phase_189.sql ===
-- Gilneas zone 4714 phase 189 had no conditions (late Battle for Gilneas
-- City layer). Window is Questie GILNEAS_CHAPTER_12: Patriarch's Blessing
-- (24679) until Rut'theran (14434). 188/190 already gated in 09.

DELETE FROM `conditions`
WHERE `SourceTypeOrReferenceId` = 26
  AND `SourceGroup` = 189
  AND `SourceEntry` = 4714;

INSERT INTO `conditions`
(`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`,
 `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`,
 `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`)
VALUES
(26, 189, 4714, 0, 0, 8, 0, 24679, 0, 0, 0, 0, 0, '',
 'Gilneas phase 189 after quest 24679 is rewarded'),
(26, 189, 4714, 0, 0, 8, 0, 14434, 0, 0, 1, 0, 0, '',
 'Gilneas phase 189 until quest 14434 is rewarded');

-- === 2026_08_31_18_gilneas_phase_191.sql ===
-- Gilneas zone 4714 phase 191 had no conditions. Questie uses 191 for Hyjal
-- dailies, not Gilneas. Map 654 has no PhaseId 191 spawns. Drop the zone row.

DELETE FROM `phase_area`
WHERE `AreaId` = 4714 AND `PhaseId` = 191;

-- === 2026_08_31_19_gilneas_phase_194.sql ===
-- Gilneas zone 4714 phase 194 had no conditions. Questie uses 194 for Hyjal
-- chapter 1, not Gilneas. Map 654 has no PhaseId 194 spawns. Drop the zone row.

DELETE FROM `phase_area`
WHERE `AreaId` = 4714 AND `PhaseId` = 194;

-- === 2026_08_31_20_quest_14222_last_stand.sql ===
-- Quest 14222 Last Stand. Crowley 35566 had two SMART_EVENT_LINK rows
-- with id=1; FindLinkedEvent takes the first (link=0) so 72788 never
-- fired after the reward movie. Unique ids, no teleport in the chain —
-- 72788 waits for movie 21 complete or skip (CMSG_COMPLETE_MOVIE).

DELETE FROM `smart_scripts`
WHERE `entryorguid` = 35566 AND `source_type` = 0 AND `id` IN (0, 1, 2);

INSERT INTO `smart_scripts`
(`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`,
 `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`,
 `event_param4`, `event_param5`, `event_param_string`, `action_type`,
 `action_param1`, `action_param2`, `action_param3`, `action_param4`,
 `action_param5`, `action_param6`, `target_type`, `target_param1`,
 `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`,
 `target_o`, `comment`)
VALUES
(35566, 0, 0, 1, 20, 0, 100, 0, 14222, 0, 0, 0, 0, '', 85,
 98274, 2, 0, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, 0,
 'Lord Darius Crowley - On Quest 14222 Rewarded - Invoker Cast 98274'),
(35566, 0, 1, 2, 61, 0, 100, 0, 0, 0, 0, 0, 0, '', 75,
 76642, 0, 0, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, 0,
 'Lord Darius Crowley - On Link - Add Aura 76642 to Invoker'),
(35566, 0, 2, 0, 61, 0, 100, 0, 0, 0, 0, 0, 0, '', 85,
 68630, 2, 0, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, 0,
 'Lord Darius Crowley - On Link - Invoker Cast 68630');

-- === 2026_09_01_00_gilneas_phase_182_last_stand.sql ===
-- Last Stand 14222 teleports into Duskhaven stocks. Genn 36332 guid 372321
-- and Krennan 36331 are PhaseId 182, but 13 gated 182 on Invasion (14321).
-- Open 182 from 14222 so the stocks NPCs are visible after the movie.
-- 68482 AUTOREMOVE would strip the phase aura if quest_start stayed 14321.
-- Tanaan 68482 rows untouched.

UPDATE `conditions`
SET `ConditionValue1` = 14222,
    `Comment` = 'Gilneas phase 182 after quest 14222 is rewarded'
WHERE `SourceTypeOrReferenceId` = 26
  AND `SourceGroup` = 182
  AND `SourceEntry` = 4714
  AND `ConditionValue1` = 14321
  AND `NegativeCondition` = 0;

UPDATE `spell_area`
SET `quest_start` = 14222
WHERE `spell` = 68482
  AND `area` IN (4714, 4786, 4792, 4793, 4806, 4807, 4808, 4818, 5720)
  AND `quest_start` = 14321;

-- === 2026_09_03_00_fix_gilneas_city_gate_object.sql ===
UPDATE gameobject_template 
SET type = 5 
WHERE entry = 195581;