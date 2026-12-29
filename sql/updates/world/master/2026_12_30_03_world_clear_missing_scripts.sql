-- Remove ScriptName bindings that point to scripts absent from the core source.
-- These 260 names (304 rows) remain in the ported SQL updates, but have no C++ implementation
-- in this core; the compile-time registry therefore ignores them and logs errors on startup.
-- Clearing the DB bindings is idempotent and removes those startup errors. Original SQL files stay intact.

-- creature_template: 239 names
UPDATE `creature_template` SET `ScriptName` = ''
WHERE `ScriptName` IN (
    'bfa_npc_aethanel', 'bfa_npc_cyranus', 'bfa_npc_loyal_myrmidon', 'bfa_npc_overzealous_hulk',
    'bfa_npc_titan_console', 'boss_advisor_vandros', 'boss_agronox', 'boss_ataldazar_yazma',
    'boss_chopper_redhook', 'boss_cordana', 'boss_corstilax', 'boss_domatrax',
    'boss_dread_captain_lockwood', 'boss_dunegorger_kraulok', 'boss_fetid_devourer', 'boss_frida_ironbellows',
    'boss_general_xakal', 'boss_glazer', 'boss_globgrog_slimy_creature', 'boss_gorak_tul',
    'boss_grong', 'boss_gunker', 'boss_hadal_darkfathom', 'boss_hagara',
    'boss_harbaron', 'boss_harlan_sweete', 'boss_head_machinist_sparkflux', 'boss_helya',
    'boss_helya_tov', 'boss_high_tinker_mekkatorque', 'boss_ivanyr', 'boss_jes_howlis',
    'boss_king_gobbamak', 'boss_king_mechagon', 'boss_knight_captain_valyri', 'boss_kohcrom',
    'boss_levantus', 'boss_lura', 'boss_mephistroth', 'boss_morchok',
    'boss_mother', 'boss_mythrax', 'boss_nalorakk_midnight', 'boss_naltira',
    'boss_nazak_the_fiend', 'boss_nithogg', 'boss_opulence', 'boss_peroth_arn',
    'boss_rawani_kanae', 'boss_rtk_babblet', 'boss_rtk_cauldrons', 'boss_rtk_coggleston',
    'boss_rtk_elfyra', 'boss_rtk_galindre', 'boss_rtk_luminore', 'boss_rtk_moroes',
    'boss_rtk_mrrgria', 'boss_rtk_nightbane', 'boss_rtk_toe_knee', 'boss_saprish',
    'boss_sentinel_of_winter', 'boss_sentinel_talondras', 'boss_sharthos', 'boss_soultakers',
    'boss_taloc', 'boss_the_hoardmonger', 'boss_thrashbite_the_scornful', 'boss_tirathon_saltheril',
    'boss_tov_odyn', 'boss_trothak', 'boss_ultraxion', 'boss_unbound_abomination',
    'boss_vectis', 'boss_viceroy_nezhar', 'boss_viqgoth', 'boss_volzith_the_whisperer',
    'boss_warlord_zonozz', 'boss_warmaster_blackhorn', 'boss_yorsahj', 'boss_zekvoz',
    'boss_zul', 'boss_zuraal_the_ascended', 'npc_allied_race_details', 'npc_amorphous_cyst',
    'npc_animated_ichor', 'npc_antoined_disciple_145898', 'npc_apetagonizer_3000', 'npc_ataldazar_echo_of_shadra',
    'npc_ataldazar_soulspawn', 'npc_austin_huxworth_art_of_taming', 'npc_blackout_barrel', 'npc_blightspreader_tendril',
    'npc_blood_storm', 'npc_bursting_boil', 'npc_buzz_saw', 'npc_cai',
    'npc_corruption_corpuscle', 'npc_cyclopean_terror', 'npc_darkforged_crusader_145903', 'npc_deathtouched_slaver',
    'npc_demolishing_terror', 'npc_deng', 'npc_engorged_parasite', 'npc_explosive_sheep',
    'npc_flying_claw', 'npc_gazerax', 'npc_gibbering_horror', 'npc_gnomish_support_claw',
    'npc_gonk_134492', 'npc_gurgthock', 'npc_harpy_departing_questgiver', 'npc_harpy_rescue_companion',
    'npc_harpy_rescue_enemy', 'npc_hoi_aqua_rager', 'npc_hoi_containment_apparatus', 'npc_hoi_curious_swoglet',
    'npc_hoi_dazzling_dragonfly', 'npc_hoi_flamecaller_aymi', 'npc_hoi_glacial_proto_dragon', 'npc_hoi_infuser_sariya',
    'npc_hoi_primalist_earthshaker', 'npc_hoi_primalist_galesinger', 'npc_hoi_primalist_geomancer', 'npc_hoi_primalist_icecaller',
    'npc_hoi_primalist_ravager', 'npc_hoi_primalist_shocktrooper', 'npc_hoi_refti_defender', 'npc_hoi_skulking_zealot',
    'npc_hoi_squallbringer_cyraz', 'npc_housing_house_upgrade', 'npc_housing_steward', 'npc_hrun_the_exiled_q55639',
    'npc_hunter_stalker_q59356', 'npc_hunter_trap_q59356', 'npc_huo_follower', 'npc_huxworth_hunt_q59356',
    'npc_illidan_stormrage_courtyard_of_lights', 'npc_jojo_ironbrow_summon', 'npc_karazhan_nighbane_starter', 'npc_karazhan_part_of_soul',
    'npc_karesh_brother', 'npc_karesh_iyha', 'npc_karesh_phase_guardian', 'npc_kazzara_ray_of_anguish',
    'npc_king_rastakhan_135890', 'npc_king_rastakhan_136324', 'npc_kragwa', 'npc_lightning',
    'npc_loose_spark', 'npc_ludwig_von_tortollan', 'npc_mada_renkala_142765', 'npc_master_mathias_shaw_148629',
    'npc_matrix_surge', 'npc_meat_hook_target_stalker', 'npc_meredy_harpy_rescue', 'npc_meredy_ice_mote_q59355',
    'npc_message_to_base_arrival', 'npc_midnight_ansurek', 'npc_midnight_turalyon', 'npc_mine_cart_136776',
    'npc_morchok_earthen_vortex', 'npc_moroes_after_scene', 'npc_moroes_trash_generic', 'npc_moroes_whirling_edge',
    'npc_nalasha', 'npc_nathanos_blightcaller_149506', 'npc_nerubian_voidweaver', 'npc_nithogg_electrical_storm',
    'npc_nithogg_static_orb', 'npc_northwatch_caravan', 'npc_northwatch_caravan_passenger', 'npc_oblivion_sphere',
    'npc_old_kzlotec_134460', 'npc_omega_buster', 'npc_ominous_cloud_stalker', 'npc_orb_of_corruption',
    'npc_otoye', 'npc_overcharge_station', 'npc_pa_ku_134493', 'npc_pathogen_bomb',
    'npc_plague_amalgam', 'npc_plasma_orb', 'npc_pool_of_darkness', 'npc_power_matrix',
    'npc_projection_of_cthun', 'npc_queen_azshara_154480', 'npc_ralia_dreamchaser_q55639', 'npc_rampaging_worgen_evacuation',
    'npc_rastari_spirit_136384', 'npc_ravenous_stalker', 'npc_red_queen_room', 'npc_reorigination_drive',
    'npc_revitalizing_brew', 'npc_rezani_disciple_147895', 'npc_riding_pterrordax', 'npc_rtk_barnes_encounter_starter',
    'npc_rtk_monkey_king', 'npc_rtk_west_generic_trash', 'npc_rummy_mancomb', 'npc_silithid_warrior',
    'npc_silverpine_bloodfang_stalker', 'npc_silverpine_dreadguard_lordaeron', 'npc_silverpine_master_forteski', 'npc_silverpine_sylvanas_lordaeron',
    'npc_silverpine_warhorse_player_lordaeron', 'npc_silverpine_warhorse_sylvanas_lordaeron', 'npc_smoke_cloud_stalker', 'npc_spark_bot',
    'npc_spawn_of_ghuun', 'npc_spirit_of_niuzao', 'npc_spirit_of_xuen', 'npc_squirt_bot',
    'npc_stolen_scrapbot', 'npc_stolen_shock_coil', 'npc_surgical_grid', 'npc_surging_darkness',
    'npc_swiftwind_saber', 'npc_tank_buster_mk1', 'npc_tank_buster_mk2', 'npc_teleporter_19999999',
    'npc_ultrasafe_personnel_launcher', 'npc_underrot_blood_visage', 'npc_underrot_rotting_spore', 'npc_underrot_titan_keeper_hezrel',
    'npc_volzith_forgotten_denizen', 'npc_volzith_manifestation', 'npc_volzith_sunken_denizen', 'npc_volzith_tentacle',
    'npc_walkie_shockie_x1', 'npc_warl_demonic_gateway', 'npc_warlord_kara_na_131018', 'npc_westfall_homless_stormwind_citizen',
    'npc_westfall_west_plains_drifter', 'npc_westfall_westfall_stew', 'npc_whitefeather_crane', 'npc_woe_legion_demon',
    'npc_woe_nozdormu', 'npc_xalzaix', 'npc_zandalari_crusader_147896'
);

-- creature: 6 names
UPDATE `creature` SET `ScriptName` = ''
WHERE `ScriptName` IN (
    'npc_chia_hui_autumnleaf', 'npc_karesh_brother', 'npc_karesh_phase_guardian', 'npc_westfall_refugee_bridge_to_sentinelhill',
    'npc_westfall_west_plains_drifter_walk_to_sentinel', 'npc_westfall_westfall_citizen_quiet'
);

-- areatrigger_scripts: 7 names
UPDATE `areatrigger_scripts` SET `ScriptName` = ''
WHERE `ScriptName` IN (
    'at_enter_temple_quest_29423', 'at_talk_on_huo_follow_quest_29423', 'at_the_singing_pools_children_summon', 'at_woe_illidan_intro',
    'at_woe_illidan_skip_talk', 'at_woe_nozdormu_intro', 'at_woe_perotharn_intro'
);

-- quest_template_addon: 6 names
UPDATE `quest_template_addon` SET `ScriptName` = ''
WHERE `ScriptName` IN (
    'quest_29422_huo_the_spirit_of_fire', 'quest_29423_the_passion_of_shen_zin_su', 'quest_art_of_taming', 'quest_hunting_stalker_q59356',
    'quest_rolling_with_my_homies', 'quest_the_challengers_fires'
);

-- spell_script_names: 4 names
UPDATE `spell_script_names` SET `ScriptName` = ''
WHERE `ScriptName` IN (
    'spell_arena_dalaran_sewers_pipe_flush_knockback_search', 'spell_gear_repaired_aura_q55194', 'spell_warl_aftermath', 'spell_warr_vigilance_redirect_threat'
);
