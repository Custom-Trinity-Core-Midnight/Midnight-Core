-- Temple of Sethraliss: align Bazaar gate spawn with corridor archway and default closed state
UPDATE `gameobject`
SET `orientation`=0.8, `rotation0`=0, `rotation1`=0, `rotation2`=0.389418, `rotation3`=0.921061,
    `state`=1, `spawntimesecs`=7200
WHERE `guid`=990000000101160454 AND `id`=292399;
