# Custom Rush MBA — Changelog

All notable changes to this project are recorded here. Every time a new deck or a new AI bot is added, a new version entry goes at the top with the date and what changed.

Version numbers: `v1.0.0` is the first release. New decks and new AI bots bump the minor version (`v1.1.0`, `v1.2.0`, ...). Small fixes bump the patch version (`v1.0.1`, `v1.0.2`, ...).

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
