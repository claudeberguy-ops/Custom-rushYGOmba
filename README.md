# TCG Archetypes — Rush Duel (Custom Cards for EDOPro)

## Descrição curta (para o campo "About" do GitHub)

> Migrating TCG archetypes to Yu-Gi-Oh! Rush Duel — rebalanced for fairness and equity, so migrated decks can duel each other on equal terms. Built for EDOPro. First archetype: True Draco (9 cards).

## Descrição média (para o README do repositório)

### TCG Archetypes — Rush Duel

This project brings **TCG archetypes to Yu-Gi-Oh! Rush Duel**, adapting the cards to Rush Duel rules and making them **more balanced, aiming for equity** — so the migrated decks can play against each other **on equal terms**, with no archetype ahead just because it was stronger in the TCG.

Every migrated card follows the same principles:

- **Rush Duel rules only** — there are no Continuous Cards in Rush Duel. Spells are only Normal, Field, Equip and Ritual; Traps are only Normal. No Quick Effects.
- **Lower power, fair costs** — reduced ATK/DEF, no immunity, no Quick Effects, and every effect costs something and is once per turn.
- **Effects that work together** — the cards of each archetype combo with each other: some generate resources, others spend them, and no single card wins the game alone.
- **English effect text**, in the Rush Duel format (`[REQUIREMENT]` / `[EFFECT]`).

### First archetype: True Draco (complete — 9 cards)

The first migrated archetype is **True Draco** (codes `270000001`–`270000009`): Master Peace, the True Dracoslaying King (Level 8, **Legend**, 2500/2000), Ignis Heat, Majesty Maiden and Dinomight Knight, plus Dragonic Diagram (Field Spell), True Draco Heritage and Disciples of the True Dracophoenix (Normal Spells), True Draco Apocalypse and True King's Return (Normal Traps).

The deck works as a team: the small monsters recycle resources from the GY (each one brings back a different card type), Master Peace spends those resources to destroy an opponent's Spell/Trap, the Spells search and draw, and the Traps protect you. Compared to the original cards, ATK/DEF were reduced (Master Peace 2950/2950 → 2500/2000), immunity and Quick Effects were removed, and Deck search became GY recycling.

### Installation (EDOPro)

1. Close EDOPro.
2. Copy the contents of the `expansions/` folder into your EDOPro `expansions/` folder.
3. Open EDOPro again and search for "True Draco" in the Deck Editor. Card codes are **270000001–270000009**.

### Disclaimer

Unofficial fan-made project. Yu-Gi-Oh!, Rush Duel and all related card names and artwork are trademarks of KONAMI. This project is not affiliated with or endorsed by KONAMI. The Lua scripts implement the effects described above, once per turn each; the package has not been tested inside EDOPro yet.
