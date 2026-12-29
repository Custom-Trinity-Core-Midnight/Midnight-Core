-- Maisara Caverns (map 2874) — InstanceScript binding
-- (bоссы Muro'jin / Nekraxx уже привязаны в creature_template как boss_murojin / boss_nekraxx)
SET NAMES utf8mb4;

DELETE FROM `instance_template` WHERE `map` = 2874;
INSERT INTO `instance_template` (`map`, `parent`, `script`) VALUES
(2874, 0, 'instance_maisara_caverns');
