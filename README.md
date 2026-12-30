# Midnight-Core
Midnight-Core - custom work with TrinityCore Open Source MMO Framework (master = 12.1.7.71586

**Midnight-Core — Midnight** — форк [TrinityCore](https://github.com/TrinityCore/TrinityCore) (ветка `master`, retail-клиент 12.x «Midnight»), в котором реализуется официальный контент официальных серверов World of Warcraft.

[English](#english) · [Русский](#русский)

---

## English

### About the project

Midnight-Core is a fork of [TrinityCore](https://github.com/TrinityCore/TrinityCore) (`master`, retail) whose goal is to implement official World of Warcraft server content and mechanics on the open-source core. The target client is **WoW: Midnight (12.x)** — `CURRENT_EXPANSION = EXPANSION_MIDNIGHT` (`src/server/game/Miscellaneous/SharedDefines.h:107`).

| | |
|---|---|
| Fork (`origin`) | `https://github.com/Custom-Trinity-Core-Midnight/TrinityCore.git` |
| Upstream (`upstream`) | `https://github.com/TrinityCore/TrinityCore.git` |
| Branch | `master` (synced with `upstream/master` at `265ef406db`, 2026-12-28) |
| Database schema | TDB 1210.26091 |
| License | GPL 2.0 — see [COPYING](COPYING), authors in [AUTHORS](AUTHORS) |

The team works in **Russian and English**: documentation, commit messages and discussions are kept in both languages.

### Status

- `master` follows upstream TrinityCore master; project changes are developed in separate branches and merged back.
- Custom content slots are reserved and currently empty:
  - `src/server/scripts/Custom/` — project scripts (entry point: `custom_script_loader.cpp`);
  - `sql/custom/` — project SQL.

### Repository layout

| Path | Purpose |
|---|---|
| `src/common/` | shared libraries: Asio, Configuration, Logging, Threading, Collision, DataStores, … |
| `src/server/game/` | game logic (core): Spells, Entities, AI, Quests, Loot, DungeonFinding, Handlers, … |
| `src/server/scripts/` | content scripts grouped by zone/expansion and subsystem (`Spells`, `Pet`, `Commands`, `Events`, `World`, `Battlegrounds`, `Custom`, …) |
| `src/server/database/` | database layer |
| `src/server/shared/` | shared server components |
| `src/server/bnetserver/`, `src/server/worldserver/` | server executables and their `.conf.dist` configs |
| `src/server/proto/` | Battle.net services / protocol helpers |
| `src/tools/` | data extraction tools: `mapextractor`, `vmap4extractor`, `vmap4assembler`, `mmaps_generator` |
| `sql/` | `base/` — auth & characters base dumps, `create/` — database creation, `updates/<db>/master/` — migrations, `custom/` — project SQL, `old/` — archive |
| `contrib/` | helper scripts: extractor, update merging, codestyle checks, Docker, Grafana, etc. |
| `doc/` | documentation: `UnixInstall.txt`, `HowToScript.txt`, `LoggingHOWTO.txt`, `FileHeaders.txt`, … |
| `tests/` | unit tests (`common/`, `game/`), enabled with `-DBUILD_TESTING=1` |
| `.github/workflows/` | CI: Linux x64 (GCC 14 / Clang 20), Windows x64, macOS arm64 |

### Requirements

- CMake **3.25+**; project sources are built as **C++23** (`cmake/macros/ConfigureBaseTargets.cmake:16`)
- Compiler: Visual Studio 2022 (MSVC) on Windows; GCC 14 or Clang 20 on Linux (as in CI)
- Boost (1.84 in CI), OpenSSL 3.x, MySQL 8.x client library (libmysql), Git
- Linux packages (from CI): `libboost-dev libboost-filesystem-dev libboost-locale-dev libboost-program-options-dev libboost-regex-dev libboost-thread-dev libssl-dev libreadline-dev zlib1g-dev libbz2-dev`

General requirements and guides: [TrinityCore wiki](https://trinitycore.info/en/home).

### Build

Windows (from a Visual Studio developer environment, Ninja recommended):

```
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=RelWithDebInfo -DTOOLS=ON
cmake --build build
cmake --install build
```

If dependencies are installed outside the standard locations, pass `-DBOOST_ROOT=...` and/or `-DOPENSSL_ROOT_DIR=...`.

Linux:

```
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=RelWithDebInfo \
  -DSERVERS=1 -DSCRIPTS=dynamic -DTOOLS=ON -DBUILD_TESTING=1
cmake --build build
cmake --build build --target test
cmake --install build
```

Main executables: `bnetserver`, `worldserver`, `mapextractor`, `vmap4extractor`, `vmap4assembler`, `mmaps_generator`.

Key CMake options (`cmake/options.cmake`): `SERVERS`, `SCRIPTS` (`none` / `static` / `dynamic` / `minimal-static` / `minimal-dynamic`), `TOOLS`, `USE_COREPCH`, `USE_SCRIPTPCH`, `WITH_WARNINGS`, `WITH_WARNINGS_AS_ERRORS`, `WITH_COREDEBUG`, `WITHOUT_METRICS`, `COPY_CONF`, `BUILD_TESTING`, `WITHOUT_GIT`.

### Database and configuration

1. Create the user and databases with `sql/create/create_mysql.sql` (user `trinity`, password `trinity`; databases `auth`, `characters`, `world`, `hotfixes`).
2. Import the base schemas: `sql/base/auth_database.sql` and `sql/base/characters_database.sql`; `world` and `hotfixes` come from the TDB 1210.26091 release.
3. Copy `src/server/bnetserver/bnetserver.conf.dist` → `bnetserver.conf` and `src/server/worldserver/worldserver.conf.dist` → `worldserver.conf` (or let CMake do it with `COPY_CONF`).
4. Defaults in `worldserver.conf.dist`: connection strings `127.0.0.1;3306;trinity;trinity;auth|world|characters|hotfixes`, `WorldServerPort = 8085`, `DataDir = "."`.
5. Migrations live in `sql/updates/<db>/master/`. `worldserver` can apply them on start (`Updates.EnableDatabases = 15`, `Updates.AutoSetup = 1`); to merge them manually use `contrib/merge_updates_windows.bat` or `contrib/merge_updates_unix.sh`.

### Client data

Extract maps, vmaps, mmaps and DBC files with `contrib/extractor.bat` (Windows) / `contrib/extractor.sh` or the tools from `src/tools/`, then point `DataDir` in `worldserver.conf` to the extracted data.

### Working with upstream

```
git fetch upstream
git switch master
git merge --ff-only upstream/master
git push origin master
```

If there are local commits, use `git merge upstream/master` or `git rebase upstream/master` instead of the fast-forward merge.

### Conventions

- Commit subjects follow the upstream style with subsystem prefixes: `Core/...`, `Scripts/...`, `DB/...`, `Misc: ...`.
- SQL updates: `YYYY_MM_DD_NN_database.sql` in `sql/updates/<db>/master/` (for `auth`/`characters` changes also update `sql/base/`).
- Code style: `.editorconfig` (4 spaces, max line length 160, UTF-8; C/C++ sources are `latin1`), `contrib/check_codestyle.sh`, headers from `doc/FileHeaders.txt`.
- Languages: Russian and English.

### Documentation and links

- `doc/UnixInstall.txt` — Unix installation notes
- `doc/HowToScript.txt` — C++ scripting introduction
- `doc/LoggingHOWTO.txt` — logging setup
- `doc/FileHeaders.txt` — license headers for source files
- [TrinityCore wiki](https://trinitycore.info/en/home) · [TrinityCore website](https://www.trinitycore.org)

### License

GNU GPL v2 — see [COPYING](COPYING). Copyright of the TrinityCore code belongs to its authors, see [AUTHORS](AUTHORS).

---

## Русский

### О проекте

Midnight-Core — форк [TrinityCore](https://github.com/TrinityCore/TrinityCore) (ветка `master`, retail), цель которого — реализация официального контента и механик официальных серверов World of Warcraft на открытом ядре. Целевой клиент — **WoW: Midnight (12.x)**: `CURRENT_EXPANSION = EXPANSION_MIDNIGHT` (`src/server/game/Miscellaneous/SharedDefines.h:107`).

| | |
|---|---|
| Форк (`origin`) | `https://github.com/Custom-Trinity-Core-Midnight/TrinityCore.git` |
| Upstream (`upstream`) | `https://github.com/TrinityCore/TrinityCore.git` |
| Ветка | `master` (синхронизирована с `upstream/master` на коммите `265ef406db`, 28.12.2026) |
| Схема БД | TDB 1210.26091 |
| Лицензия | GPL 2.0 — см. [COPYING](COPYING), авторы в [AUTHORS](AUTHORS) |

Команда ведёт работу на **русском и английском языках**: документация, сообщения коммитов и обсуждения — на обоих.

### Состояние

- `master` следует за upstream-веткой TrinityCore `master`; собственные изменения ведутся в отдельных ветках и затем вливаются обратно.
- Места под собственный контент зарезервированы и пока пусты:
  - `src/server/scripts/Custom/` — скрипты проекта (точка входа: `custom_script_loader.cpp`);
  - `sql/custom/` — SQL проекта.

### Структура репозитория

| Путь | Назначение |
|---|---|
| `src/common/` | общие библиотеки: Asio, Configuration, Logging, Threading, Collision, DataStores, … |
| `src/server/game/` | игровая логика (ядро): Spells, Entities, AI, Quests, Loot, DungeonFinding, Handlers, … |
| `src/server/scripts/` | контент-скрипты по зонам/аддонам и подсистемам (`Spells`, `Pet`, `Commands`, `Events`, `World`, `Battlegrounds`, `Custom`, …) |
| `src/server/database/` | слой работы с БД |
| `src/server/shared/` | общие серверные компоненты |
| `src/server/bnetserver/`, `src/server/worldserver/` | исполняемые серверы и их конфиги `.conf.dist` |
| `src/server/proto/` | сервисы Battle.net и работа с протоколом |
| `src/tools/` | инструменты извлечения данных: `mapextractor`, `vmap4extractor`, `vmap4assembler`, `mmaps_generator` |
| `sql/` | `base/` — базовые дампы auth и characters, `create/` — создание БД, `updates/<db>/master/` — миграции, `custom/` — SQL проекта, `old/` — архив |
| `contrib/` | вспомогательные скрипты: extractor, слияние обновлений, проверка стиля, Docker, Grafana и др. |
| `doc/` | документация: `UnixInstall.txt`, `HowToScript.txt`, `LoggingHOWTO.txt`, `FileHeaders.txt`, … |
| `tests/` | модульные тесты (`common/`, `game/`), включаются флагом `-DBUILD_TESTING=1` |
| `.github/workflows/` | CI: Linux x64 (GCC 14 / Clang 20), Windows x64, macOS arm64 |

### Требования

- CMake **3.25+**; исходники собираются в режиме **C++23** (`cmake/macros/ConfigureBaseTargets.cmake:16`)
- Компилятор: Visual Studio 2022 (MSVC) на Windows; GCC 14 или Clang 20 на Linux (как в CI)
- Boost (1.84 в CI), OpenSSL 3.x, клиентская библиотека MySQL 8.x (libmysql), Git
- Пакеты Linux (из CI): `libboost-dev libboost-filesystem-dev libboost-locale-dev libboost-program-options-dev libboost-regex-dev libboost-thread-dev libssl-dev libreadline-dev zlib1g-dev libbz2-dev`

Общие требования и руководства: [TrinityCore wiki](https://trinitycore.info/en/home).

### Сборка

Windows (из окружения разработчика Visual Studio, рекомендуется Ninja):

```
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=RelWithDebInfo -DTOOLS=ON
cmake --build build
cmake --install build
```

Если зависимости установлены не в стандартные пути, передайте `-DBOOST_ROOT=...` и/или `-DOPENSSL_ROOT_DIR=...`.

Linux:

```
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=RelWithDebInfo \
  -DSERVERS=1 -DSCRIPTS=dynamic -DTOOLS=ON -DBUILD_TESTING=1
cmake --build build
cmake --build build --target test
cmake --install build
```

Основные исполняемые файлы: `bnetserver`, `worldserver`, `mapextractor`, `vmap4extractor`, `vmap4assembler`, `mmaps_generator`.

Ключевые опции CMake (`cmake/options.cmake`): `SERVERS`, `SCRIPTS` (`none` / `static` / `dynamic` / `minimal-static` / `minimal-dynamic`), `TOOLS`, `USE_COREPCH`, `USE_SCRIPTPCH`, `WITH_WARNINGS`, `WITH_WARNINGS_AS_ERRORS`, `WITH_COREDEBUG`, `WITHOUT_METRICS`, `COPY_CONF`, `BUILD_TESTING`, `WITHOUT_GIT`.

### База данных и конфигурация

1. Создайте пользователя и базы скриптом `sql/create/create_mysql.sql` (пользователь `trinity`, пароль `trinity`; базы `auth`, `characters`, `world`, `hotfixes`).
2. Импортируйте базовые схемы: `sql/base/auth_database.sql` и `sql/base/characters_database.sql`; `world` и `hotfixes` берутся из релиза TDB 1210.26091.
3. Скопируйте `src/server/bnetserver/bnetserver.conf.dist` → `bnetserver.conf` и `src/server/worldserver/worldserver.conf.dist` → `worldserver.conf` (либо доверьте это CMake с `COPY_CONF`).
4. Значения по умолчанию в `worldserver.conf.dist`: строки подключения `127.0.0.1;3306;trinity;trinity;auth|world|characters|hotfixes`, `WorldServerPort = 8085`, `DataDir = "."`.
5. Миграции лежат в `sql/updates/<db>/master/`. `worldserver` может применять их при старте (`Updates.EnableDatabases = 15`, `Updates.AutoSetup = 1`); для ручного объединения используйте `contrib/merge_updates_windows.bat` или `contrib/merge_updates_unix.sh`.

### Данные клиента

Извлеките карты, vmaps, mmaps и DBC-файлы с помощью `contrib/extractor.bat` (Windows) / `contrib/extractor.sh` или инструментов из `src/tools/`, затем укажите в `DataDir` в `worldserver.conf` путь к извлечённым данным.

### Работа с upstream

```
git fetch upstream
git switch master
git merge --ff-only upstream/master
git push origin master
```

Если есть локальные коммиты, вместо fast-forward используйте `git merge upstream/master` или `git rebase upstream/master`.

### Соглашения

- Заголовки коммитов — в стиле upstream, с префиксом подсистемы: `Core/...`, `Scripts/...`, `DB/...`, `Misc: ...`.
- SQL-обновления: `YYYY_MM_DD_NN_database.sql` в `sql/updates/<db>/master/` (при изменениях `auth`/`characters` обновляйте и `sql/base/`).
- Стиль кода: `.editorconfig` (4 пробела, длина строки до 160, UTF-8; для C/C++ — `latin1`), `contrib/check_codestyle.sh`, заголовки из `doc/FileHeaders.txt`.
- Языки: русский и английский.

### Документация и ссылки

- `doc/UnixInstall.txt` — заметки по установке на Unix
- `doc/HowToScript.txt` — введение в написание скриптов на C++
- `doc/LoggingHOWTO.txt` — настройка логирования
- `doc/FileHeaders.txt` — лицензионные заголовки исходных файлов
- [TrinityCore wiki](https://trinitycore.info/en/home) · [Сайт TrinityCore](https://www.trinitycore.org)

### Лицензия

GNU GPL v2 — см. [COPYING](COPYING). Авторские права на код TrinityCore принадлежат его авторам, см. [AUTHORS](AUTHORS).
