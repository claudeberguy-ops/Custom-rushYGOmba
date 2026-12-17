# Custom Rush MBA — Changelog

All notable changes to this project are recorded here. Every time a new deck or a new AI bot is added, a new version entry goes at the top with the date and what changed.

Version numbers: `v1.0.0` is the first release. New decks and new AI bots bump the minor version (`v1.1.0`, `v1.2.0`, ...). Small fixes bump the patch version (`v1.0.1`, `v1.0.2`, ...).

## v1.1.0 — 2026-12-17

First sync from the EDOPro Google Drive folder: the repository now mirrors the Drive structure (`Updates/`, `Berg/`, `Dreyson/`). `ProjectIgnis.rar` (203 MB) itself was not synced because it exceeds GitHub's file-size limit, but its `expansions/` content was extracted once and merged with the loose Drive files. Note: binary files (`.cdb` databases and `.png`/`.jpg` card images/screenshots) could not be uploaded through the current GitHub connector, which only accepts UTF-8 text — they remain in the Drive folder and are listed as pending; decks (`.ydk`), scripts (`.lua`) and effect texts (`.txt`) were synced.

### Added

- **Deck Altergeist Rush Custom** (`Updates/deck/Altergeist Rush Custom.ydk`) — new deck, with 25 card scripts (codes 198674001–198674025) in `Updates/expansions/script/`; its `.cdb` and 25 card images are pending binaries (see note above).
- **Deck Darklord Rush Custom** (`Updates/deck/Darklord Rush Custom.ydk`) — new deck, with 15 card scripts (codes 198673001–198673015); its `.cdb` and 15 card images are pending binaries.
- **Deck Windwitch Rush Custom** (`Updates/deck/Windwitch Rush Custom.ydk`) — new deck, with 9 card scripts (codes 198675001–198675009); its `.cdb` and 9 card images are pending binaries.
- **Shared scripts** — `altergeist_custom_rush.lua`, `darklord_custom_rush.lua`, `windwitch_custom_rush.lua` and `rush_custom_card_helpers.lua` in `Updates/expansions/script/`.
- **Berg/Altergeist/** — effect text (25 card screenshots pending as binaries) and `Altergeist - efeitos DuelingBook.txt` (exported from the Google Doc of the same name).
- **Berg/Windwitch/** — effect text (9 card screenshots pending as binaries) and `Windwitch - efeitos EDOPro.txt` (exported from the Google Doc of the same name).
- **Expansions recovered from ProjectIgnis.rar (one-time merge)** — Centur-Ion (codes 198670001–198670017), Noble Knight (198671001–198671019) and Vendread (198672001–198672020) custom Rush scripts in `Updates/expansions/script/` (`noble_custom_rush.lua`, `vendread_custom_rush.lua` included), merged with the loose files. Their `.cdb` databases and card images are among the pending binaries noted above.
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
