-- Exile's Reach: update phasing when cadaver objectives complete so Torgok phase 14663 activates
INSERT INTO `quest_objectives_completion_effect` (`ObjectiveID`, `GameEventID`, `SpellID`, `ConversationID`, `UpdatePhaseShift`, `UpdateZoneAuras`)
VALUES
    (397279, NULL, NULL, NULL, 1, 0), -- Horde: Monstrous Cadaver slain (59942)
    (396499, NULL, NULL, NULL, 1, 0)  -- Alliance: Monstrous Cadaver slain (55879)
ON DUPLICATE KEY UPDATE
    `UpdatePhaseShift` = VALUES(`UpdatePhaseShift`),
    `UpdateZoneAuras` = VALUES(`UpdateZoneAuras`);

-- Exile's Reach: Horde camp phases used by Wrathion, Thrall, Breka and quest enders 59978-59981/59984
INSERT INTO `phase_area` (`AreaId`, `PhaseId`, `Comment`)
VALUES
    (10530, 15491, 'NPE - Horde camp - Thrall, Breka, Wrathion before Darkmaul Citadel'),
    (10530, 13382, 'NPE - Horde camp - Thrall, Wrathion after Darkmaul Citadel')
ON DUPLICATE KEY UPDATE
    `Comment` = VALUES(`Comment`);

DELETE FROM `conditions`
WHERE `SourceTypeOrReferenceId` = 26
  AND `SourceEntry` = 10530
  AND `SourceGroup` IN (15491, 13382);

INSERT INTO `conditions`
    (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`,
     `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`,
     `ConditionStringValue1`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`)
VALUES
    -- Phase 15491: Horde players after The Re-Deather is rewarded and before Darkmaul Citadel quest completes
    (26, 15491, 10530, 0, 0, 6, 0, 67, 0, 0, '', 0, 0, 0, '', 'Horde player'),
    (26, 15491, 10530, 0, 0, 47, 0, 59942, 64, 0, '', 0, 0, 0, '', 'Phase 15491 if The Re-Deather is rewarded'),
    (26, 15491, 10530, 0, 0, 47, 0, 59984, 66, 0, '', 1, 0, 0, '', 'Phase 15491 if Dungeon: Darkmaul Citadel is NOT complete/rewarded'),
    -- Phase 13382: Horde players after Darkmaul Citadel quest is complete or rewarded
    (26, 13382, 10530, 0, 0, 6, 0, 67, 0, 0, '', 0, 0, 0, '', 'Horde player'),
    (26, 13382, 10530, 0, 0, 47, 0, 59984, 66, 0, '', 0, 0, 0, '', 'Phase 13382 if Dungeon: Darkmaul Citadel is complete/rewarded');
