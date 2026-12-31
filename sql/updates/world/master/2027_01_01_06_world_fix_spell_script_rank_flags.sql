-- Fix rank marks in spell_script_names that produced startup warnings:
--  * 746 (spell_gen_bandage) is not a ranked spell, negative sign is wrong -> 746
--  * 8613 (spell_gen_skinning) is the first rank of a chain (8613 -> 8617 -> 8618 -> 10768 -> 32678 -> 50305 -> 74522 -> 102216 -> 158756 -> 195125) -> -8613 applies to all ranks
UPDATE `spell_script_names` SET `spell_id`=746 WHERE `spell_id`=-746 AND `ScriptName`='spell_gen_bandage';
UPDATE `spell_script_names` SET `spell_id`=-8613 WHERE `spell_id`=8613 AND `ScriptName`='spell_gen_skinning';
