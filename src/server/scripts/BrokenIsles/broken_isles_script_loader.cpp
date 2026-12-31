/*
 * This file is part of the TrinityCore Project. See AUTHORS file for Copyright information
 *
 * This program is free software; you can redistribute it and/or modify it
 * under the terms of the GNU General Public License as published by the
 * Free Software Foundation; either version 2 of the License, or (at your
 * option) any later version.
 *
 * This program is distributed in the hope that it will be useful, but WITHOUT
 * ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
 * FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for
 * more details.
 *
 * You should have received a copy of the GNU General Public License along
 * with this program. If not, see <http://www.gnu.org/licenses/>.
 */

// This is where scripts' loading functions should be declared:

void AddSC_zone_dalaran_broken_isle();
void AddSC_zone_mardum();
void AddSC_zone_telogrus_rift();
void AddSC_AlliedRacesGossip();
void AddSC_nightborne_intro_quests();
void AddSC_suramar_khadgar_chain();

// Maw of Souls
void AddSC_boss_ymiron_the_fallen_king();
void AddSC_instance_maw_of_souls();

// Trial of Valor
void AddSC_boss_guarm();
void AddSC_instance_trial_of_valor();

// Black Rook Hold
void AddSC_boss_amalgam_of_souls();
void AddSC_instance_black_rook_hold();

// Neltharion's Lair
void AddSC_boss_rokmora();
void AddSC_instance_neltharions_lair();

// Eye of Azshara
void AddSC_boss_king_deepbeard();
void AddSC_instance_eye_of_azshara();

// Orderhalls
void AddSC_orderhall_warrior();
void AddSC_orderhall_rogue();

void AddSC_suramar();
void AddSC_boss_aluriel();
void AddSC_boss_chronomatic_anomaly();
void AddSC_boss_elisande();
void AddSC_boss_guldan();
void AddSC_boss_high_botanist_telarn();
void AddSC_boss_krosus();
void AddSC_boss_skorpyron();
void AddSC_boss_star_augur_etraeus();
void AddSC_boss_tichondrius();
void AddSC_boss_trilliax();
void AddSC_instance_the_nighthold();
void AddSC_the_nighthold();
void AddSC_boss_demonic_inquisition();
void AddSC_boss_desolate_host();
void AddSC_boss_fallen_avatar();
void AddSC_boss_goroth();
void AddSC_boss_harjatan();
void AddSC_boss_tos_kiljaeden();
void AddSC_boss_maiden_of_vigilance();
void AddSC_boss_sasszine();
void AddSC_boss_sisters_of_moon();
void AddSC_instance_tomb_of_sargeras();
void AddSC_tomb_of_sargeras();
void AddSC_boss_archdruid_glaidalis();
void AddSC_boss_cenarius();
void AddSC_boss_dargrul_the_underking();
void AddSC_boss_dragons_of_nightmare();
void AddSC_boss_dresaron();
void AddSC_boss_fenryr();
void AddSC_boss_godking_skovald();
void AddSC_boss_hymdall();
void AddSC_boss_hyrja();
void AddSC_boss_lady_hatecoil();
void AddSC_boss_naraxas();
void AddSC_boss_oakheart();
void AddSC_boss_odyn_hov();
void AddSC_boss_serpentrix();
void AddSC_boss_shade_of_xavius();
void AddSC_boss_ularogg_cragshaper();
void AddSC_boss_ursoc();
void AddSC_boss_warlord_parjesh();
void AddSC_boss_wrath_of_azshara();
void AddSC_darkheart_thicket();
void AddSC_elerethe_renferal();
void AddSC_emerald_nightmare();
void AddSC_halls_of_valor();
void AddSC_ilgynoth();
void AddSC_instance_darkheart_thicket();
void AddSC_instance_emerald_nightmare();
void AddSC_instance_halls_of_valor();
void AddSC_nythendra();
void AddSC_xavius();
void AddSC_boss_apocron();
void AddSC_boss_brutallus_legion();
void AddSC_boss_calamir();
void AddSC_boss_flotsam();
void AddSC_boss_drugon_the_frostblood();
void AddSC_boss_humongris();
void AddSC_boss_malificus();
void AddSC_boss_ana_mouz();
void AddSC_boss_withered_jim();
// The name of this function should match:
// void Add${NameOfDirectory}Scripts()
void AddBrokenIslesScripts()
{
    AddSC_zone_dalaran_broken_isle();
    AddSC_zone_mardum();
    AddSC_zone_telogrus_rift();
    AddSC_AlliedRacesGossip();
    AddSC_nightborne_intro_quests();
    AddSC_suramar_khadgar_chain();

    // Maw of Souls
    AddSC_boss_ymiron_the_fallen_king();
    AddSC_instance_maw_of_souls();

    // Trial of Valor
    AddSC_boss_guarm();
    AddSC_instance_trial_of_valor();

    // Black Rook Hold
    AddSC_boss_amalgam_of_souls();
    AddSC_instance_black_rook_hold();

    // Neltharion's Lair
    AddSC_boss_rokmora();
    AddSC_instance_neltharions_lair();

    // Eye of Azshara
    AddSC_boss_king_deepbeard();
    AddSC_instance_eye_of_azshara();

    // Orderhalls
    AddSC_orderhall_warrior();
    AddSC_orderhall_rogue();
    AddSC_suramar();
    AddSC_boss_aluriel();
    AddSC_boss_chronomatic_anomaly();
    AddSC_boss_elisande();
    AddSC_boss_guldan();
    AddSC_boss_high_botanist_telarn();
    AddSC_boss_krosus();
    AddSC_boss_skorpyron();
    AddSC_boss_star_augur_etraeus();
    AddSC_boss_tichondrius();
    AddSC_boss_trilliax();
    AddSC_instance_the_nighthold();
    AddSC_the_nighthold();
    AddSC_boss_demonic_inquisition();
    AddSC_boss_desolate_host();
    AddSC_boss_fallen_avatar();
    AddSC_boss_goroth();
    AddSC_boss_harjatan();
    AddSC_boss_tos_kiljaeden();
    AddSC_boss_maiden_of_vigilance();
    AddSC_boss_sasszine();
    AddSC_boss_sisters_of_moon();
    AddSC_instance_tomb_of_sargeras();
    AddSC_tomb_of_sargeras();
    AddSC_boss_archdruid_glaidalis();
    AddSC_boss_cenarius();
    AddSC_boss_dargrul_the_underking();
    AddSC_boss_dragons_of_nightmare();
    AddSC_boss_dresaron();
    AddSC_boss_fenryr();
    AddSC_boss_godking_skovald();
    AddSC_boss_hymdall();
    AddSC_boss_hyrja();
    AddSC_boss_lady_hatecoil();
    AddSC_boss_naraxas();
    AddSC_boss_oakheart();
    AddSC_boss_odyn_hov();
    AddSC_boss_serpentrix();
    AddSC_boss_shade_of_xavius();
    AddSC_boss_ularogg_cragshaper();
    AddSC_boss_ursoc();
    AddSC_boss_warlord_parjesh();
    AddSC_boss_wrath_of_azshara();
    AddSC_darkheart_thicket();
    AddSC_elerethe_renferal();
    AddSC_emerald_nightmare();
    AddSC_halls_of_valor();
    AddSC_ilgynoth();
    AddSC_instance_darkheart_thicket();
    AddSC_instance_emerald_nightmare();
    AddSC_instance_halls_of_valor();
    AddSC_nythendra();
    AddSC_xavius();
    AddSC_boss_apocron();
    AddSC_boss_brutallus_legion();
    AddSC_boss_calamir();
    AddSC_boss_flotsam();
    AddSC_boss_drugon_the_frostblood();
    AddSC_boss_humongris();
    AddSC_boss_malificus();
    AddSC_boss_ana_mouz();
    AddSC_boss_withered_jim();
}
