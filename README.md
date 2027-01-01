# Fix 1.1 — Optimization & Animations (Minecraft 26.3 · Fabric)

Клиентская часть сборки **fix 1.1** из Modrinth App: только оптимизация, анимации, визуальные эффекты, ресурспаки и шейдеры. Без контентных модов и без звуковых модов — для стабильного FPS и приятной картинки в Prism Launcher. Плюс датапак **BlazeandCave's Advancements Pack** (1000+ достижений) с русским переводом и датапак **BCAP Coop HUD**: общие достижения для игры с другом и боссбар «Выполнено N из 1243».

| Параметр | Значение |
|---|---|
| Minecraft | **26.3** |
| Загрузчик | **Fabric Loader 0.20.1** |
| Java | **Java 25** |
| Модов в клиенте | **40** |
| Ресурспаков | **9** файлов (+ встроенный Punchy от мода) |
| Датапаков | **2** — BlazeandCave's Advancements Pack 1.21.1 + BCAP Coop HUD 26.3 |
| Шейдерпаков | **5** (опционально) |
| Модов для сервера | **5** (отдельная папка `server-mods/`) |
| Исходный профиль | Modrinth App → `fix 1.1 1.0.0` |

> Это персональная резервная копия для личного использования. Права на моды, ресурспаки и шейдеры принадлежат их авторам — не выкладывай содержимое в публичный доступ.

## Структура

```
.
├── mods/            # 40 модов для клиента
├── resourcepacks/   # 9 ресурспаков (включая русский перевод BCAP)
├── datapacks/       # BCAP 1.21.1 + BCAP Coop HUD 26.3 (для миров/сервера)
├── shaderpacks/     # 5 шейдеров + метаданные
├── config/          # настройки выбранных модов из исходного профиля
├── server-mods/     # 5 модов только для выделенного сервера
├── tools/           # исходники BCAP Coop HUD + сборка (build-coop-hud.ps1)
├── install-to-prism.ps1
└── README.md
```

## Быстрая установка в Prism Launcher

1. Создай инстанс: **Add Instance** → Minecraft **26.3** → **Fabric** → Loader **0.20.1**.
2. Укажи **Java 25** (Settings → Java) и 4–5 ГБ ОЗУ (на ПК с 8 ГБ хватает 5120 МБ).
3. Закрой Prism (не обязательно, но так надёжнее) и запусти скрипт из корня репозитория:

```powershell
powershell -ExecutionPolicy Bypass -File .\install-to-prism.ps1 -InstanceName "Fix 1.1 Opt Anim 26.3"
```

Скрипт найдёт папку инстанса в `%APPDATA%\PrismLauncher\instances`, скопирует `mods`, `resourcepacks`, `shaderpacks` и `config`, добавит датапак BCAP в каждый существующий мир в `saves\` и (если `options.txt` уже есть) включит русский перевод BCAP в список ресурспаков. Если имя инстанса другое — передай его в `-InstanceName` или укажи полный путь в `-InstancePath`.

### Вручную

1. ПКМ по инстансу → **Folder → Minecraft folder** (папка `minecraft`, где лежат `mods`, `config`, `saves`).
2. Скопируй с заменой:
   - `mods\*` → `minecraft\mods\`
   - `resourcepacks\*` → `minecraft\resourcepacks\`
   - `shaderpacks\*` → `minecraft\shaderpacks\`
   - `config\*` → `minecraft\config\` (опционально; это настройки выбранных модов)
   - `datapacks\*` → `minecraft\saves\<мир>\datapacks\` — для каждого существующего мира (в новые миры датапак добавляется при создании, см. ниже)
3. **`server-mods\` в клиент не копируй** — только на сервер. **`datapacks\` в `mods\` не копируй** — это не мод.
4. Запусти игру и включи ресурспаки в порядке ниже (перевод BCAP — самым верхним).

## Ресурспаки

Порядок сверху вниз (сверху — высший приоритет, снизу — `Default`):

1. `rus_BACAP_26.3.zip` — русский перевод BlazeandCave's Advancements Pack
2. `Default-Dark-Mode-26.3-2026.9.0.zip`
3. `Enchantment Outlines.zip`
4. `Weskerson's 3D Items.zip`
5. `FreshAnimations_v1.11.2_26.1+.zip`
6. `FA+Player-v1.1.zip`
7. `Icons v.1.14.zip`
8. `HyperPunchy-v2.8.zip`
9. `Punchy!` — встроенный пак от мода Punchy (не файл)

`Nature X 26.0.1.zip` лежит в папке, но в исходном профиле был выключен — включай по желанию. Для Fresh Animations нужны EMF + ETF — они уже в `mods/`.

## Достижения: BlazeandCave's Advancements Pack + русский перевод

В `datapacks/` лежит **`BlazeandCave's Advancements Pack 1.21.1.zip`** — это **датапак, а не мод**: он не добавляет блоки, предметы или мобов, а только достижения. Версия пака **1.21.1** предназначена для Minecraft **26.3** (не путай с версией пака `1.22` — она для 26.4): внутри **1332** JSON-достижения (1315 видимых и 17 скрытых/технических), 1000+ новых достижений и вкладки вроде Mining, Building, Farming, Animals, Monsters, Weaponry, Biomes, Redstone, Enchanting.

- Оригинал: [modrinth.com/datapack/blazeandcaves-advancements-pack](https://modrinth.com/datapack/blazeandcaves-advancements-pack) (автор Cavinator1 / BlazeandCave).
- Перевод: **`resourcepacks/rus_BACAP_26.3.zip`** — [BACAP RUS Translate 26.3](https://modrinth.com/resourcepack/bacap-rus-translate) от **lialimoro** и **SHTUKA** (лицензия BSD-2-Clause; основан на переводе Perchila27 и Limoro). Переведены все **2514** строк достижений. Старый перевод `[Ru] Blaze and Cave's Advancements Pack (BACAP)` не используется: он только до 1.21.5 и не покрывает новые достижения.

**В готовом инстансе Prism уже сделано:**
- перевод лежит в `resourcepacks\` и включён в `options.txt` самым приоритетным (верхним) ресурспаком;
- датапак добавлен в папку `datapacks\` каждого существующего мира в `saves\`.

### Как отслеживать прогресс

- **Экран достижений (L)** — вкладки BCAP на русском: выполненные ярко подсвечены, невыполненные серые, с подсказкой что сделать.
- **Advancements Reloaded** (мод в `mods/`) — раскрывает экран достижений на весь экран и показывает прогресс критериев: «12 из 50 биомов», «3 из 9 сортов рыбы» — сразу видно, что именно осталось. Мод чисто клиентский: другу и серверу не нужен.
- **Боссбар «Выполнено N из 1243»** — общий счёт сверху экрана (см. BCAP Coop HUD ниже).
- **Боковые табло BCAP** — счёт каждого игрока у правого края экрана («Кол-во достижений», «Первые достижения» — рекомендуется для кооператива, «Очки»). Включаются через меню `/function blazeandcave:config` → Advancement Scoreboard Display (нужны читы в одиночке или права оператора на сервере).

Если мир был открыт во время установки — перезайди в него или выполни `/reload`. Датапак из `world\datapacks` включается автоматически при загрузке мира; проверить можно командой `/datapack list` (нужны читы/права оператора).

### BCAP Coop HUD — общие достижения и боссбар «Выполнено N из 1243»

`datapacks/BCAP Coop HUD 26.3.zip` — небольшой companion-датапак к BCAP (исходники — `tools/bcap-coop-hud`, пересборка — `powershell -File tools\build-coop-hud.ps1`). Он кладётся в мир так же, как сам BCAP (оба zip копируются в `datapacks` мира автоматически). Что делает:

- **при первом открытии мира один раз включает штатный Cooperative Mode BCAP** — любое достижение, полученное одним игроком, мгновенно выдаётся всем остальным в сети (в т.ч. другу на сервере);
- **синхронизирует накопленный прогресс**: когда другой игрок заходит в мир или возвращается после выхода, ему выдаётся всё, что уже получено другими (штатный `coop_update` BCAP);
- показывает всем постоянный боссбар **«Выполнено N из 1243»** — 1243 это число учитываемых достижений BCAP (13 скрытых в счёт не идут); обновляется 2 раза в секунду и виден обоим игрокам;
- один раз за мир пересчитывает счётчик по фактически выполненным достижениям (штатный `update_score` BCAP) — это важно для миров, где играли **до** установки BCAP: например, ванильные достижения старого мира засчитываются.

Как отключить/убрать:

- выключить только общий режим (боссбар останется, будет показывать личный счёт): `/function blazeandcave:config` → Cooperative Mode (нужны читы); Coop HUD повторно его не включит;
- убрать боссбар: `/bossbar remove bacap_coop:progress`;
- полное удаление: удалить `BCAP Coop HUD 26.3.zip` из `datapacks` мира (и на сервере), перезайти; ранее выданные общие достижения остаются — BCAP не умеет «забирать» их обратно.

**Новый мир:**
- при создании мира нажми **Data Packs** → перетащи туда zip из `datapacks/` → нажми на стрелку у пака, чтобы он стал активным;
- или создай мир, выйди из него и скопируй zip в `saves\<имя мира>\datapacks\`, затем снова зайди в мир.

**Сервер:** оба zip (`BlazeandCave's Advancements Pack 1.21.1.zip` и `BCAP Coop HUD 26.3.zip`) кладутся в `world\datapacks\` на сервере. Другу датапаки скачивать не нужно — достижения работают на стороне мира/сервера. Если друг тоже хочет видеть их на русском, пусть поставит `rus_BACAP_26.3.zip` в свои `resourcepacks` и включит русский язык.

## Шейдеры (опционально)

В папке: BSL, Photon, RedHat, Sildur's Enhanced Default, Sildur's Vibrant Shaders. Выбираются в Параметры → Настройки графики → Shader Packs (Iris). Шейдеры не обязательны и снижают FPS; Sildur's-паки старых версий могут не работать на 26.3 — при чёрном экране/краше просто отключи шейдер.

## Содержимое

### Оптимизация (12)

- `sodium-fabric-0.9.2+mc26.3.jar`
- `sodium-extra-fabric-0.9.5+mc26.3.jar`
- `lithium-fabric-0.26.3+mc26.3.jar`
- `c2me-fabric-mc26.3-0.4.2-alpha.0.119.jar`
- `ImmediatelyFast-Fabric-1.17.1+26.3.jar`
- `entityculling-fabric-1.12.1-mc26.3.jar`
- `moreculling-fabric-26.3-1.9.1.jar`
- `ferritecore-9.0.0-fabric.jar`
- `modernfix-5.27.20-build.2.jar`
- `fabric-api-0.166.2+26.3.jar` — обязательная база
- `cloth-config-fabric-26.3.159.jar` — библиотека (More Culling)
- `modmenu-21.0.1.jar` — меню настроек модов

### Анимации, визуал, эффекты и UI (28)

Анимации и модели:
- `entity_model_features-3.3.12-26.3-fabric.jar` (EMF)
- `entity_texture_features-7.2.7-26.3-fabric.jar` (ETF)
- `animatica-0.6.3+26.3.jar`
- `continuity-3.0.1+26.3.jar`
- `notenoughanimations-fabric-1.12.7-mc26.3.jar`
- `skinlayers3d-fabric-1.11.4-mc26.3.jar`
- `fwa+26.3-1.3.7.jar` (Fancy World Animations)
- `punchy-3.2b-fabric-26.3.jar`
- `punchy_puppies-2.0.5-fabric-26.3.jar`
- `AdvancementPlaques-26.3-fabric-1.7.3.jar` + `Iceberg-26.3-fabric-1.4.3.1.jar`
- `explosive-enhancement-1.4.2-26.2.jar`

Эффекты и атмосфера:
- `iris-fabric-1.11.7+mc26.3.jar` — поддержка шейдеров
- `lambdynamiclights-4.13.0+26.3.jar` — динамический свет: факел/фонарь в руке, выброшенные предметы и сущности светятся. Включён в конфиге `config\lambdynlights.toml` (`mode = "fancy"`, `self = true`, `entities = true`); если свет пропал — проверь эти строки или меню настроек мода (Mod Menu → LambDynamicLights)
- `particlerain-4.0.3+26.3-fabric.jar`
- `particular-26.3-Fabric-1.6.1.jar` + `baguettelib-26.3-Fabric-2.0.8.jar` + `ForgeConfigAPIPort-v26.3.1-mc26.3.x-Fabric.jar`
- `wakes-0.7.3+26.3.jar`
- `SubtleEffects-fabric-26.3-1.15.2.jar` + `fzzy_config-0.7.7+fix3+26.3.jar` + `fabric-language-kotlin-1.14.2+kotlin.2.4.21.jar`

Интерфейс и анимации UI:
- `chatanimation-fabric-1.3.5+mc26.3.jar`
- `easegui-fabric-1.0.0+26.3.jar`
- `dark-loading-screen-1.6.20.jar`
- `immersiveui-fabric-26.3-0.3.7+26.3.jar` + `shatterlib-fabric-0.7.0-beta.5+26.3.jar`
- `advancements_reloaded-0.15.1-fabric-26.3.jar` — Advancements Reloaded: полноэкранный экран достижений с прогрессом критериев («12 из 50»), видно, что именно осталось сделать

### Звуковые моды — удалены

`AmbientSounds`, `CreativeCore`, `CoolRain`, `Sound Physics Remastered` и ресурспак `Vocal Villagers` в сборку не входят. В `SubtleEffects` осталась пара едва заметных звуков внутри визуального мода — если они принципиально не нужны, удали и его.

### Не включено (контент и геймплей)

Terralith, Tectonic, Incendium, CTOV, Ecologics, Naturalist, Cosy Critters, Variants & Ventures, Advanced Netherite, FallingTree, Xaero's Minimap/World Map, JEI, Jade, AppleSkin, InvMove, Inventory Profiles Next, Shulker Box Tooltip, ItemBorders, Shoulder Surfing, Zoomify, Packed Packs и их библиотеки. Они меняют контент/геймплей/интерфейс и для совместной игры требуют совпадения у обоих игроков.

### server-mods (5)

`fabric-api-0.166.2+26.3.jar`, `lithium-fabric-0.26.3+mc26.3.jar`, `c2me-fabric-mc26.3-0.4.2-alpha.0.119.jar`, `modernfix-5.27.20-build.2.jar`, `ferritecore-9.0.0-fabric.jar`.

Только для выделенного Fabric-сервера. Клиентские визуальные моды на сервер не ставь. C2ME — alpha; если сервер капризничает, убери его.

### Датапаки (2)

- `datapacks/BlazeandCave's Advancements Pack 1.21.1.zip` — достижения для миров/сервера.
- `datapacks/BCAP Coop HUD 26.3.zip` — общие достижения (Cooperative Mode) + боссбар «Выполнено N из 1243»; исходники в `tools/bcap-coop-hud`.

Настраиваются не в `mods`, а в папке `datapacks` конкретного мира (`saves\<мир>\datapacks`). Русский перевод к BCAP — `resourcepacks/rus_BACAP_26.3.zip`. Подробнее — в разделе «Достижения» выше.

## Как играть вместе

**Другу эта сборка не обязательна.** Здесь только клиентские вещи: оптимизация, анимации, визуал и ресурспаки, а датапаки с достижениями живут в мире/на сервере. Друг может зайти с обычным Minecraft 26.3 на сервер 26.3. Сборка нужна ему только если он хочет такую же оптимизацию и анимации. Ресурспаки и шейдеры у каждого свои; русский перевод достижений BCAP ему нужен только для русского текста, сами достижения он увидит и без него.

**Достижения у вас общие:** пока в мире лежат оба датапака, BCAP Coop HUD держит Cooperative Mode включённым — что получил один игрок, мгновенно получает и второй, а боссбар «Выполнено N из 1243» виден вам обоим.

**Чтобы друг не вылетал, когда ты выходишь из игры, нужен отдельный сервер, который живёт без твоего клиента:**

1. **Выделенный Fabric-сервер на твоём ПК (бесплатно).**
   - Fabric Installer → Minecraft 26.3 → Loader 0.20.1 → Server, установи в пустую папку, Java 25.
   - В `mods` сервера положи содержимое `server-mods/`.
   - Запусти первый раз, поставь `eula=true` в `eula.txt`, в `server.properties`: `online-mode=true`, `max-players=2`, при желании whitelist.
   - Ты закрываешь Minecraft — друг остаётся, пока открыто окно сервера и ПК не ушёл в сон. Если выключить ПК/закрыть сервер — друг отключится.
   - Сам заходишь на `localhost`, друг — на твой внешний IP:25565 (проброс TCP 25565 + брандмауэр Windows) или через **playit.gg / Radmin VPN / Tailscale**, если проброс недоступен.

2. **Арендованный сервер / VPS (работает 24/7 без твоего ПК).**
   - Платный хостинг с Fabric 26.3 (BisectHosting, Shockbyte, PebbleHost и аналоги) или VPS: загружаешь `server-mods/`, запускаешь, оба заходите.
   - Бесплатный Aternos: очередь/лимиты и сон, когда все вышли, но пока играет хотя бы один — сервер работает.
   - **Minecraft Realms**: официально, платно, просто, сервер не зависит от твоего ПК. Но это ванильный сервер: клиентская оптимизация/анимации обычно работают, а серверные Fabric-моды — нет.

3. **LAN / e4mc / Essential / World Host — не подходят под условие.** Друг сможет играть только пока ты в мире; закрыл игру — сервер исчез.

## Если что-то пошло не так

- Проверь лог инстанса (`minecraft/logs/latest.log`): должно быть `Loading Minecraft 26.3 with Fabric Loader 0.20.1`.
- Убедись, что стоит **Java 25**, а не 21.
- Если игра падает после включения шейдера — отключи шейдеры и запусти без них.
- Если Prism не видит Fabric Loader 0.20.1 — обнови Prism и нажми Refresh в списке версий.
- Не копируй `server-mods/` в клиент и не копируй `datapacks/` в `mods/`.
- **Достижения не появились в мире:** убедись, что zip лежит в `minecraft\saves\<имя мира>\datapacks\`, а не в `mods\`. Перезайди в мир (или `/reload`). Для нового мира датапак нужно включить через **Data Packs** при создании.
- **Достижения на английском:** в Resource Packs подними `rus_BACAP_26.3.zip` на самый верх, проверь язык `ru_ru`, нажми F3+T или перезапусти игру.
- **Боссбар «Выполнено N из 1243» не показывается / достижения не синхронизируются:** убедись, что в `datapacks` мира (или `world\datapacks` на сервере) лежат **оба** zip — BCAP и BCAP Coop HUD; перезайди в мир или выполни `/reload`. Coop HUD включается один раз за мир: если вы сами выключали Cooperative Mode через меню BCAP, снова включи его там же (`/function blazeandcave:config`).
- **BCAP не грузится после обновления Minecraft:** этот zip только для 26.3; для 26.4 нужна версия пака `1.22` и обновлённый перевод.
- Не копируй `server-mods/` в клиент.
