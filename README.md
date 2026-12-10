# Custom Rush MBA — Yu-Gi-Oh! Rush Duel Format (EDOPro)

## What is the Custom Rush MBA format?

**Custom Rush MBA** is a custom Yu-Gi-Oh! format for **EDOPro** that takes archetypes from the TCG and rebuilds them for **Rush Duel** — adapted to Rush Duel rules and rebalanced so the decks can duel each other **on equal terms**.

In the TCG, many archetypes rely on mechanics that do not exist in Rush Duel: Continuous Cards, Quick Effects, immunities and free searches. In Custom Rush MBA, every archetype is rebuilt from scratch: effects are designed to work together, everything costs something, and no deck is stronger than the others just because it was stronger in the TCG.

## Format rules

Every card in this format follows the same principles:

- **Rush Duel rules only** — there are no Continuous Cards in Rush Duel. Spells are only Normal, Field, Equip and Ritual; Traps are only Normal. No Quick Effects.
- **Lower power, fair costs** — reduced ATK/DEF, no immunity, and every effect costs something and is once per turn.
- **Effects that work together** — the cards of each archetype combo with each other: some generate resources, others spend them, and no single card wins the game alone.
- **English effect text**, in the Rush Duel format (`[REQUIREMENT]` / `[EFFECT]`).

## What's in this repository

The `expansions/` folder is the EDOPro data for the format: the card databases (`.cdb`), the effect scripts (`.lua`) and the card images (`.png`).

### Archetypes in the format

- **True Draco** — the first migrated archetype. Master Peace, the True Dracoslaying King (Level 8, **Legend**, 2500/2000) leads the deck: the small monsters recycle resources from the GY, Master Peace spends those resources to destroy an opponent's Spell/Trap, the Spells search and draw, and the Traps protect you.
- **Centur-Ion Rush** — 17 custom Rush Duel cards (codes 190077861–190077877).

## Installation (EDOPro)

1. Close EDOPro.
2. Copy the contents of the `expansions/` folder into your EDOPro `expansions/` folder.
3. Open EDOPro again and search for the archetype in the Deck Editor.

## Disclaimer

Unofficial fan-made project. Yu-Gi-Oh!, Rush Duel and all related card names and artwork are trademarks of KONAMI. This project is not affiliated with or endorsed by KONAMI. The Lua scripts implement the effects described above, once per turn each; the package has not been tested inside EDOPro yet.
