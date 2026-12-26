# Custom Rush MBA — Changelog

All notable changes to this project are recorded here. Every time a new deck or a new AI bot is added, a new version entry goes at the top with the date and what changed.

Version numbers: `v1.0.0` is the first release. New decks and new AI bots bump the minor version (`v1.1.0`, `v1.2.0`, ...). Small fixes bump the patch version (`v1.0.1`, `v1.0.2`, ...).

## v1.6.0 — 2026-12-26

### Added

- **Deck Evil Eye (material novo)** — `Berg/Arquétipos /Evil Eye - UP/Evil Eye - cartas custom Rush Duel.txt` (exported from the Google Doc of the same name) synced from the EDOPro Google Drive folder, `.txt` only as per the `Dreyson/`/`Berg/` rule; no images were uploaded. No `.ydk`, `.cdb` or scripts for Evil Eye were in Drive in this sync.

### Changed

- **Berg/Arquétipos /Yang Zing renamed in Drive** — the deck folder was renamed to `Yang Zing -UP` in Drive, so its `.txt` was synced under the new path, content unchanged: `Berg/Arquétipos /Yang Zing -UP/Yang Zing - efeitos para EDOPro.txt`. The old `Berg/Arquétipos /Yang Zing/` folder was kept in the repository (nothing deleted). `Updates/` and `Dreyson/` had no changes in this sync; the Thunder Dragon binaries in `Updates/` remain pending manual web upload.

## v1.5.0 — 2026-12-23

### Added

- **Deck Spright (material novo)** — `Berg/Arquétipos /Spright/Spright - efeitos para EDOPro.txt` (exported from the Google Doc of the same name) synced from the EDOPro Google Drive folder, `.txt` only as per the `Dreyson/`/`Berg/` rule; no images were uploaded. No `.ydk`, `.cdb` or scripts for Spright were in Drive in this sync.
- **Berg/Cartas avulsas ()/** — added `Berg/Cartas avulsas ()/.gitkeep` to preserve this empty folder from Drive (Git does not keep empty folders), matching the Drive hierarchy.

### Changed

- **Berg/ reorganized in Drive** — the Altergeist, Windwitch and Yang Zing deck folders were moved in Drive under `Berg/Arquétipos ` (trailing space in the Drive folder name), so their `.txt` files were synced under the new paths, content unchanged: `Berg/Arquétipos /Altergeist - /Altergeist - efeitos DuelingBook.txt`, `Berg/Arquétipos /Windwitch - OK/Windwitch - efeitos EDOPro.txt` and `Berg/Arquétipos /Yang Zing/Yang Zing - efeitos para EDOPro.txt`. The old `Berg/Altergeist - /`, `Berg/Windwitch - OK/` and `Berg/Yang Zing/` folders were kept in the repository (nothing deleted). `Updates/` and `Dreyson/` had no changes in this sync; the Thunder Dragon binaries in `Updates/` remain pending manual web upload.

## v1.4.4 — 2026-12-22

### Added

- **Dreyson/Gouki/** — added `Dreyson/Gouki/.gitkeep` to preserve the empty `Gouki/` deck folder from Drive (Git does not keep empty folders), so the repository root shows only `Dreyson` instead of the collapsed `Dreyson/Thunder Dragon - OK` path, matching the Drive hierarchy.

## v1.4.3 — 2026-12-22

### Changed

- **Dreyson/ and Berg/ recreated, `.txt` only** — after the owner deleted both folders from the repository, they were recreated mirroring the current Drive hierarchy (deck subfolders included), syncing `.txt` files only (Google Docs exported as `.txt` with the same name); no images or other binaries from `Dreyson/`/`Berg/` were uploaded. Files: `Dreyson/Thunder Dragon - OK/Dreyson Thunder Dragon.txt`, `Berg/Altergeist - /Altergeist - efeitos DuelingBook.txt`, `Berg/Windwitch - OK/Windwitch - efeitos EDOPro.txt` and `Berg/Yang Zing/Yang Zing - efeitos para EDOPro.txt`. Folder names follow Drive exactly (`Thunder Dragon - OK` and `Altergeist - ` were renamed in Drive today). `Dreyson/Gouki/` exists in Drive but is empty, so nothing was synced from it yet. `Updates/` had no changes in this sync.

## v1.4.2 — 2026-12-22

### Changed

- **Dreyson/** — folder hierarchy restored at the owner's clarified rule: `Berg/` and `Dreyson/` mirror the Drive folder hierarchy (deck subfolders included), syncing `.txt` files only, no images. `Dreyson Thunder Dragon.txt` is back in `Dreyson/Thunder Dragon/` (content unchanged), reversing the brief flattening in v1.4.1.

## v1.4.1 — 2026-12-22

### Changed

- **Dreyson/** — removed the `Thunder Dragon` subfolder at the owner's request: `Dreyson Thunder Dragon.txt` now sits directly in `Dreyson/` (`Dreyson/Dreyson Thunder Dragon.txt`), content unchanged.
- **Berg/Altergeist/** — 8 screenshot images (`.png`) were removed earlier today under the owner's new rule that `Dreyson/` and `Berg/` sync `.txt` files only (no images); the owner then stopped further deletions, so 26 images remain in `Berg/` (17 in `Berg/Altergeist/`, 9 in `Berg/Windwitch/`).

## v1.4.0 — 2026-12-22

### Added

- **Dreyson/Thunder Dragon/** — one-time upload of the `Dreyson/` and `Berg/` folders at the owner's request (the daily sync normally only uploads `Updates/`). `Dreyson Thunder Dragon.txt` (exported from the Google Doc of the same name, 10 card references) synced from the EDOPro Google Drive folder. The 10 card images (`.png`) in `Dreyson/Thunder Dragon/` are binary files and are pending upload through GitHub's web interface (the GitHub connector only accepts UTF-8 text); they are not in the repository yet.
- **Berg/** — checked in the same one-time upload: `Berg/Altergeist/` (25 screenshots + `Altergeist - efeitos DuelingBook.txt`), `Berg/Windwitch - OK/Windwitch - efeitos EDOPro.txt` and `Berg/Yang Zing/Yang Zing - efeitos para EDOPro.txt` already match Drive. The 10 screenshots (`.png`) in `Berg/Windwitch - OK/` and the 15 card images (`.jpg`) in `Berg/Yang Zing/` are binary files and remain pending upload through GitHub's web interface; they are not in the repository yet under those paths.

## v1.3.0 — 2026-12-22

### Added

- **Deck Thunder Dragon Rush Custom** (`Updates/deck/Thunder Dragon Rush Custom.ydk`) — new deck synced from the `Updates/` folder of the EDOPro Google Drive folder, with 10 card scripts (codes 198676001–198676010) and `thunder_dragon_custom_rush.lua` in `Updates/expansions/script/`. Its database `Updates/expansions/thunder-dragon-custom-rush.cdb` and 10 card images (`198676001.png`–`198676010.png` in `Updates/expansions/pics/`) are binary files and are pending upload through GitHub's web interface (the GitHub connector only accepts UTF-8 text); they are not in the repository yet.

## v1.2.0 — 2026-12-20

### Added

- **Deck Yang Zing (material novo)** — `Berg/Yang Zing/Yang Zing - efeitos para EDOPro.txt` (exported from the Google Doc of the same name, 15 card references) synced from the EDOPro Google Drive folder. The 15 card images (`.jpg`) in `Berg/Yang Zing/` are binary files and are pending upload through GitHub's web interface (the GitHub connector only accepts UTF-8 text); they are not in the repository yet. No `.ydk`, `.cdb` or scripts for Yang Zing were in Drive in this sync.
- **Berg/Windwitch - OK/** — the Windwitch folder was renamed in Drive from `Berg/Windwitch/` to `Berg/Windwitch - OK/`; `Windwitch - efeitos EDOPro.txt` was synced under the new path. The old `Berg/Windwitch/` folder was kept in the repository (nothing deleted), and its 10 screenshots (`.png`) under the new folder name are likewise pending web upload.

## v1.1.1 — 2026-12-17

### Added

- **Berg/Windwitch/** — new card screenshot `Captura de tela 2026-12-17 153226.png` for the Windwitch Rush Custom deck, synced from the EDOPro Google Drive folder. As a binary file, it is uploaded through GitHub's web interface (the GitHub connector only accepts UTF-8 text).

## v1.1.0 — 2026-12-17

First sync from the EDOPro Google Drive folder: the repository now mirrors the Drive structure (`Updates/`, `Berg/`, `Dreyson/`). `ProjectIgnis.rar` (203 MB) itself was not synced because it exceeds GitHub's file-size limit, but its `expansions/` content was extracted once and merged with the loose Drive files. Binary files (`.cdb` databases and `.png` card images/screenshots) were uploaded through GitHub's web interface, since the GitHub connector only accepts UTF-8 text.

### Added

- **Deck Altergeist Rush Custom** (`Updates/deck/Altergeist Rush Custom.ydk`) — new deck, with `Updates/expansions/altergeist-custom-rush.cdb`, 25 card scripts (codes 198674001–198674025) in `Updates/expansions/script/` and 25 card images in `Updates/expansions/pics/`.
- **Deck Darklord Rush Custom** (`Updates/deck/Darklord Rush Custom.ydk`) — new deck, with `Updates/expansions/darklord-custom-rush.cdb`, 15 card scripts (codes 198673001–198673015) and 15 card images.
- **Deck Windwitch Rush Custom** (`Updates/deck/Windwitch Rush Custom.ydk`) — new deck, with `Updates/expansions/windwitch-custom-rush.cdb`, 9 card scripts (codes 198675001–198675009) and 9 card images.
- **Shared scripts** — `altergeist_custom_rush.lua`, `darklord_custom_rush.lua`, `windwitch_custom_rush.lua` and `rush_custom_card_helpers.lua` in `Updates/expansions/script/`.
- **Berg/Altergeist/** — 25 card screenshots and `Altergeist - efeitos DuelingBook.txt` (exported from the Google Doc of the same name).
- **Berg/Windwitch/** — 9 card screenshots and `Windwitch - efeitos EDOPro.txt` (exported from the Google Doc of the same name).
- **Expansions recovered from ProjectIgnis.rar (one-time merge)** — Centur-Ion (codes 198670001–198670017), Noble Knight (198671001–198671019) and Vendread (198672001–198672020) custom Rush scripts in `Updates/expansions/script/` (`noble_custom_rush.lua`, `vendread_custom_rush.lua` included), merged with the loose files. Their `.cdb` databases and card images exist only inside `ProjectIgnis.rar` and are still pending.
- **Dreyson/** — folder exists in Drive but is currently empty, so nothing was synced from it yet.

## v1.0.1 — 2026-12-10

### Fixed

- Registered the Centur-Ion AI bot in `WindBot/bots.json` (name `Centur-Ion`, deck `Centur-Ion`, difficulty 2, Rush Duel), so it now appears in the EDOPro AI bot list.

## v1.0.0 — 2026-12-10

First release of the Custom Rush MBA format.

### Added

- **Custom Rush MBA format** — TCG archetypes migrated to Yu-Gi-Oh! Rush Duel, rebalanced so the decks can duel each other on equal terms. See `README.md`.
- **expansions/ — Centur-Ion Rush (17 cards, codes 190077861–190077877)** — full custom archetype: monsters Emeth VI, Primera, Gargoyle II, Atrii, Chimerea and Trudea; Spells Stand Up Centur-Ion!, Wake Up Centur-Ion!, Emblema Salvation, Centur-Ion Bonds and Emblema Oath; Traps Centur-Ion Phalanx and Centur-Ion True Awakening; Synchros Legatia, Auxila, Primera Primus and the Emet VIII. Includes `.cdb` databases, `.lua` scripts and card images.
- **expansions/ — True Draco Master Peace (270000001)** — Rush Duel version of Master Peace, the True Dracoslaying King (2500/2000, Legend).
- **expansions/ — official EDOPro databases** — `cards.cdb`, `cards-rush.cdb`, `cards-unofficial.cdb`, `cards-unofficial-new.cdb`, `cards-skills.cdb`, `cards-skills-unofficial.cdb`, `goat-entries.cdb`.
- **WindBot/ — EDOPro AI** — WindBot with 51 AI decks, including the new **Centur-Ion AI bot**: deck `WindBot/Decks/AI_CenturIonRush.ydk` (42 cards) and executor `WindBot/Executors/CenturIonRushExecutor.cs`. The executor compiled with 0 errors and passed a load test; a live duel test is still pending.
