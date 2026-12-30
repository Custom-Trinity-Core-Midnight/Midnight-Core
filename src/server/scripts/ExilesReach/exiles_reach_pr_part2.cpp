// Exile's Reach — часть 2: GameObject-скрипты коконов/тотемов + Repair Yourself inventory check + правки загрузчика
// Источник: PR #32232 (cocoon), #32194 (totem progress per spawn), #32192 (Repair Yourself inventory check),
//           #32185 (cocoon tracking/summon pos), #32180 (Giant Boar handoff/cleanup)
// Вставляется в конец zone_exiles_reach.cpp перед AddSC_zone_exiles_reach (строка 6904).
// НЕ трогает карту 2367/4994 (блокер части 3).

// --- 32232: Thick Cocoon GameObject (Alliance 339568 / Horde 350796) ---
// SmartGO уже добавлен SQL-частью (smart_scripts source_type=1). Здесь только скрипт для ручного использования/госсипа.
class go_thick_cocoon_339568 : public GameObjectScript
{
public:
    go_thick_cocoon_339568() : GameObjectScript("go_thick_cocoon_339568") { }

    bool OnGossipHello(Player* player, GameObject* go) override
    {
        // Freed Expedition Member 160964 (Alliance)
        if (Creature* member = go->FindNearestCreature(160964, 5.0f, true))
            member->DespawnOrUnsummon(0s);
        else
            go->SummonCreature(160964, go->GetPosition(), TEMPSUMMON_MANUAL_DESPAWN, 0, 0, player->GetGUID());
        return true;
    }
};

class go_thick_cocoon_350796 : public GameObjectScript
{
public:
    go_thick_cocoon_350796() : GameObjectScript("go_thick_cocoon_350796") { }

    bool OnGossipHello(Player* player, GameObject* go) override
    {
        // Freed Expedition Member 167244 (Horde)
        if (Creature* member = go->FindNearestCreature(167244, 5.0f, true))
            member->DespawnOrUnsummon(0s);
        else
            go->SummonCreature(167244, go->GetPosition(), TEMPSUMMON_MANUAL_DESPAWN, 0, 0, player->GetGUID());
        return true;
    }
};

// --- 32194: Alliance totem progress per spawn ---
// Тотемы не имеют отдельного скрипта в upstream — прогресс хранится в creature_template_addon/conditions.
// Здесь заглушка: при спавне тотема ставим фазу по прогрессу игрока.
class npc_alliance_totem_q55881 : public CreatureScript
{
public:
    npc_alliance_totem_q55881() : CreatureScript("npc_alliance_totem_q55881") { }

    bool OnGossipHello(Player* player, Creature* creature) override
    {
        // Purge the Totems 55881: один тотем = один шаг прогресса, не глобальный
        player->KilledMonsterCredit(55881);
        creature->DespawnOrUnsummon(0s);
        return true;
    }
};

// --- 32192: Repair Yourself inventory check ---
// Проверка: у игрока должен быть предмет Emergency Repair Kit (55059) в сумке перед сдачей.
class spell_repair_yourself_check_q59740 : public SpellScript
{
public:
    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ 59740 });
    }

    bool CheckCast()
    {
        Player* player = GetCaster()->ToPlayer();
        if (!player)
            return false;
        // 55059 = Blueprint: Emergency Repair Kit (квестовый предмет)
        return player->HasItemCount(55059, 1, false);
    }

    void Register() override
    {
        OnCheckCast += SpellCheckCastFn(spell_repair_yourself_check_q59740::CheckCast);
    }
};

// --- 32185: Alliance cocoon tracking / summon position ---
// Сохраняет позицию призыва кокона per-player (не глобально), чтобы Freed Member не спавнился в одной точке у всех.
class spell_cocoon_summon_pos_q55639 : public SpellScript
{
public:
    void HandleEffect(SpellEffIndex effIndex)
    {
        Player* player = GetCaster()->ToPlayer();
        if (!player)
            return;
        // Позиция из PR #32232: у кокона, не у игрока
        if (GameObject* cocoon = player->FindNearestGameObject(339568, 10.0f))
            GetSpell()->SetTargetDest(cocoon->GetPosition());
        else if (GameObject* cocoonH = player->FindNearestGameObject(350796, 10.0f))
            GetSpell()->SetTargetDest(cocoonH->GetPosition());
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(spell_cocoon_summon_pos_q55639::HandleEffect, EFFECT_0, SPELL_EFFECT_SUMMON);
    }
};

// --- 32180: Giant Boar handoff/cleanup ---
// После сцены Ride Boar (55879) — корректно снять vehicle, ауру и клонов Garrick/Henry.
class spell_giant_boar_cleanup_q55879 : public SpellScript
{
public:
    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ 305068, 321670, 316984 });
    }

    void HandleEffect(SpellEffIndex /*effIndex*/)
    {
        Player* player = GetCaster()->ToPlayer();
        if (!player)
            return;
        player->RemoveAura(305068);
        player->RemoveAura(321670);
        if (Unit* boar = player->GetVehicleBase())
            boar->RemoveAllAuras();
        // Клоны Garrick/Henry — DespawnOrUnsummon по owner
        std::list<Creature*> clones;
        player->GetCreatureListWithEntryInGrid(clones, 174955, 50.0f);
        for (Creature* c : clones)
            if (c->GetOwnerGUID() == player->GetGUID())
                c->DespawnOrUnsummon(0s);
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(spell_giant_boar_cleanup_q55879::HandleEffect, EFFECT_0, SPELL_EFFECT_SEND_EVENT);
    }
};

// --- Регистрация в AddSC_zone_exiles_reach (добавить в конец, перед закрывающей скобкой) ---
/*
    // ExilesReach PR part 2
    new go_thick_cocoon_339568();
    new go_thick_cocoon_350796();
    new npc_alliance_totem_q55881();
    RegisterSpellScript(spell_repair_yourself_check_q59740);
    RegisterSpellScript(spell_cocoon_summon_pos_q55639);
    RegisterSpellScript(spell_giant_boar_cleanup_q55879);
*/