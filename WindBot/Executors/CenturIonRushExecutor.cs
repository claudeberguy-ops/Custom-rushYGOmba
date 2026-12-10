// Centur-Ion Rush Duel executor for WindBot (Project Ignis: EDOPro).
//
// Plays the "Custom Rush MBA" Centur-Ion Rush deck: a Synchro deck that
// places its own monsters in the Spell & Trap Zone, Special Summons
// Emeth VI from the hand, Tribute Summons Gargoyle II with a single
// Centur-Ion monster, boosts Trudea to Level 8, and Synchro Summons
// Legatia / Auxila (Level 12) and Primera Primus / Emet VIII (Level 8).
//
// Rush Duel rules handled here: all monster effects are soft once-per-turn
// (tracked per monster zone, like the [HealingJAM] Rush executor), there
// is no Main Phase 2, and summons are unlimited.
//
// Card data (verified from the .cdb/.lua files in the user's expansions):
//   190077861 Emeth VI            Lv8 2000/3000 - SS from hand if a Centur-Ion monster is in the S/T Zone
//   190077862 Primera (Tuner)    Lv4 1500/1500 - on summon: excavate 4, add Emeth VI or Gargoyle II
//   190077863 Gargoyle II         Lv8 2000/3000 - Tribute Summon with 1 Centur-Ion; on Normal Summon: SS a Centur-Ion from the S/T Zone
//   190077864 Atrii (Tuner)      Lv4 1500/1400 - on summon, if an Emblema/Centur-Ion Spell is in the GY: draw 1
//   190077865 Chimerea            Lv4 1200/1500 - on summon: place 1 Centur-Ion monster from GY face-up in the S/T Zone
//   190077866 Trudea             Lv4 1000/1500 - on summon, send 1 Centur-Ion card: this card's Level +4 this turn
//   190077867 Stand Up Centur-Ion! (Field) - Centur-Ion Synchros can't be destroyed by opponent effects while another Centur-Ion is face-up
//   190077868 Wake Up Centur-Ion! (Spell)  - mill 3, SS 1 Centur-Ion from among them (ATK/DEF become 0)
//   190077869 Emblema Salvation (Spell)    - needs Primera Primus on field: bottom 1 opponent card
//   190077870 Centur-Ion Bonds (Spell)     - bottom 1 Centur-Ion monster from GY: SS 1 Centur-Ion Synchro from GY
//   190077871 Emblema Oath (Spell)         - mill 1: place 1 Centur-Ion monster from GY in the S/T Zone
//   190077872 Centur-Ion Phalanx (Trap)    - when our monster is destroyed: SS 1 Centur-Ion Synchro from GY (-1500 ATK)
//   190077873 Centur-Ion True Awakening (Trap) - when opponent activates an effect/spell, send 1 Centur-Ion card to GY: destroy 1 enemy card
//   190077874 Legatia (Synchro)  Lv12 3500/2000 - on Synchro Summon: destroy the enemy's highest ATK monster, draw 1 (can't attack that turn)
//   190077875 Auxila (Synchro)   Lv12 3000/3000 - on Synchro Summon: add 1 Centur-Ion monster from GY to hand
//   190077876 Primera Primus (Synchro Tuner) Lv8 2600/2600 - on Synchro Summon: add 1 Emblema card from GY to hand
//   190077877 Emet VIII (Synchro) Lv8 3000/2000 - on Special Summon: 1 Special Summoned Centur-Ion monster gains 1000 ATK (can't attack that turn)

using System;
using System.Collections.Generic;
using System.Linq;
using YGOSharp.OCGWrapper.Enums;

namespace WindBot.Game.AI.Decks
{
    [Deck("Centur-Ion", "AI_CenturIonRush")]
    public class CenturIonRushExecutor : DefaultExecutor
    {
        public class Monster
        {
            public const int
                EmethVI       = 190077861,
                Primera       = 190077862,
                GargoyleII    = 190077863,
                Atrii         = 190077864,
                Chimerea      = 190077865,
                Trudea        = 190077866,
                Legatia       = 190077874,
                Auxila        = 190077875,
                PrimeraPrimus = 190077876,
                EmetVIII      = 190077877;
        }

        public class Spell
        {
            public const int
                StandUp     = 190077867,
                WakeUp      = 190077868,
                Salvation   = 190077869,
                Bonds       = 190077870,
                Oath        = 190077871,
                PotOfGreed  = 160411003; // Pot of Greed (Rush): draw 2
        }

        public class Trap
        {
            public const int
                Phalanx       = 190077872,
                TrueAwakening = 190077873;
        }

        private const int SetcodeCenturIon = 0x19b;
        private const int SetcodeEmblema   = 0x1ad;

        public CenturIonRushExecutor(GameAI ai, Duel duel)
            : base(ai, duel)
        {
            // --- Setup: Field Spell and draw power first ---
            AddExecutor(ExecutorType.Activate, Spell.StandUp);
            AddExecutor(ExecutorType.Activate, Spell.PotOfGreed);
            AddExecutor(ExecutorType.Activate, Spell.Oath);
            AddExecutor(ExecutorType.Activate, Spell.WakeUp);

            // --- Low-level monsters: summon, then use the on-summon effect ---
            AddExecutor(ExecutorType.Summon, Monster.Primera);
            AddExecutor(ExecutorType.Activate, Monster.Primera);
            AddExecutor(ExecutorType.Summon, Monster.Atrii);
            AddExecutor(ExecutorType.Activate, Monster.Atrii);
            AddExecutor(ExecutorType.Summon, Monster.Chimerea);
            AddExecutor(ExecutorType.Activate, Monster.Chimerea);
            AddExecutor(ExecutorType.Summon, Monster.Trudea);
            AddExecutor(ExecutorType.Activate, Monster.Trudea);

            // --- Big monsters: Emeth VI from the hand, Gargoyle II with 1 Tribute ---
            AddExecutor(ExecutorType.SpSummon, Monster.EmethVI);
            AddExecutor(ExecutorType.Summon, Monster.GargoyleII, GargoyleSummon);
            AddExecutor(ExecutorType.Activate, Monster.GargoyleII);

            // --- Synchro Summons (Level 8 first: Primus is a Tuner for Level 12) ---
            AddExecutor(ExecutorType.SpSummon, Monster.PrimeraPrimus, PrimusSummon);
            AddExecutor(ExecutorType.Activate, Monster.PrimeraPrimus);
            AddExecutor(ExecutorType.SpSummon, Monster.Legatia, LegatiaSummon);
            AddExecutor(ExecutorType.Activate, Monster.Legatia, LegatiaEffect);
            AddExecutor(ExecutorType.SpSummon, Monster.Auxila, AuxilaSummon);
            AddExecutor(ExecutorType.Activate, Monster.Auxila);
            AddExecutor(ExecutorType.SpSummon, Monster.EmetVIII, EmetVIIISummon);
            AddExecutor(ExecutorType.Activate, Monster.EmetVIII);

            // --- Recovery and removal spells ---
            AddExecutor(ExecutorType.Activate, Spell.Bonds, BondsActivate);
            AddExecutor(ExecutorType.Activate, Spell.Salvation, SalvationActivate);

            // --- Reactive traps ---
            AddExecutor(ExecutorType.Activate, Trap.TrueAwakening, TrueAwakeningActivate);
            AddExecutor(ExecutorType.Activate, Trap.Phalanx, PhalanxActivate);

            // --- Set the traps we could not use yet ---
            AddExecutor(ExecutorType.SpellSet, Trap.Phalanx);
            AddExecutor(ExecutorType.SpellSet, Trap.TrueAwakening);
        }

        public override bool OnSelectHand()
        {
            // go first: set up the Synchro board and the traps
            return true;
        }

        // Keep track of activated effects, since all Rush effects are soft OPT.
        private int UsedOPTs = 0;

        public override void OnNewTurn()
        {
            UsedOPTs = 0;
        }

        private int GetRandomZone(int choices)
        {
            List<int> valid = new List<int>();
            for (int z = Zones.z1; z <= choices; z <<= 1)
            {
                if ((z & choices) > 0)
                    valid.Add(z);
            }
            return valid.Count > 0 ? valid[Program.Rand.Next(valid.Count)] : 0;
        }

        public override int OnSelectPlace(
            long cardId,
            int player,
            CardLocation location,
            int available
        ){
            int zone = GetRandomZone(available);
            if (location == CardLocation.MonsterZone && player == 0)
                UsedOPTs &= ~zone;
            return zone;
        }

        public override void OnChaining(int player, ClientCard card)
        {
            if (player == 0 && card.IsMonster())
                UsedOPTs |= (1 << card.Sequence);
        }

        public override bool OnSelectYesNo(long desc)
        {
            // say yes to our own optional effects (e.g. Primera's excavate add)
            return Duel.LastChainPlayer == 0 || base.OnSelectYesNo(desc);
        }

        private bool IsUsed(ClientCard card)
        {
            return card != null && (UsedOPTs & (1 << card.Sequence)) != 0;
        }

        private bool IsSynchro(ClientCard card)
        {
            return card != null && card.HasType(CardType.Synchro);
        }

        private bool IsTuner(ClientCard card)
        {
            return card != null && card.HasType(CardType.Tuner);
        }

        private bool CanSynchro(int level)
        {
            return Util.GetSynchroMaterials(Bot.MonsterZone, level, 1, 1).Count > 0;
        }

        private bool HasCenturIonInSpellZone()
        {
            return Bot.SpellZone.IsExistingMatchingCard(c =>
                c.IsFaceup() && c.HasSetcode(SetcodeCenturIon));
        }

        // --- Summon / Synchro conditions ---

        private bool GargoyleSummon()
        {
            // Tribute Summon with 1 face-up Centur-Ion monster (or 2 tributes as fallback)
            return Bot.MonsterZone.IsExistingMatchingCard(c =>
                c.IsFaceup() && c.HasSetcode(SetcodeCenturIon));
        }

        private bool PrimusSummon()
        {
            if (!CanSynchro(8))
                return false;
            // worth it to recover an Emblema card, or as a stepping stone to Level 12
            bool emblemaInGrave = Bot.Graveyard.IsExistingMatchingCard(c =>
                c.HasSetcode(SetcodeEmblema));
            bool lv4NonTuner = Bot.MonsterZone.IsExistingMatchingCard(c =>
                c.IsFaceup() && !IsTuner(c) && c.Level == 4);
            return emblemaInGrave || lv4NonTuner;
        }

        private bool LegatiaSummon()
        {
            // destroy the enemy's biggest monster and draw 1
            return CanSynchro(12) && Enemy.GetMonsterCount() > 0;
        }

        private bool AuxilaSummon()
        {
            // recover a Centur-Ion monster from the GY
            return CanSynchro(12)
                && Bot.Graveyard.IsExistingMatchingCard(c =>
                    c.IsMonster() && c.HasSetcode(SetcodeCenturIon));
        }

        private bool EmetVIIISummon()
        {
            // a 3000 ATK beater that can buff itself (or another Special Summoned Centur-Ion) to 4000
            if (!CanSynchro(8))
                return false;
            return Bot.MonsterZone.IsExistingMatchingCard(c =>
                c.IsFaceup() && c.HasSetcode(SetcodeCenturIon));
        }

        // --- Effect conditions ---

        private bool LegatiaEffect()
        {
            return Enemy.MonsterZone.IsExistingMatchingCard(c =>
                c.IsFaceup() && c.Attack > 0);
        }

        private bool BondsActivate()
        {
            return Bot.Graveyard.IsExistingMatchingCard(c =>
                    c.IsMonster() && IsSynchro(c))
                && Bot.Graveyard.IsExistingMatchingCard(c =>
                    c.IsMonster() && c.HasSetcode(SetcodeCenturIon));
        }

        private bool SalvationActivate()
        {
            return Bot.HasInMonstersZone(Monster.PrimeraPrimus)
                && Enemy.GetMonsterCount() + Enemy.GetSpellCount() > 0;
        }

        private bool TrueAwakeningActivate()
        {
            // cost: send 1 face-up Centur-Ion card we control to the GY
            bool canPay = Bot.MonsterZone.IsExistingMatchingCard(c =>
                    c.IsFaceup() && c.HasSetcode(SetcodeCenturIon))
                || HasCenturIonInSpellZone();
            bool hasTarget = Enemy.MonsterZone.IsExistingMatchingCard(c =>
                    c.IsFaceup() && c.HasType(CardType.Effect))
                || Enemy.SpellZone.IsExistingMatchingCard(c => c.IsFaceup());
            return canPay && hasTarget;
        }

        private bool PhalanxActivate()
        {
            return Bot.Graveyard.IsExistingMatchingCard(c =>
                c.IsMonster() && IsSynchro(c));
        }

        // --- Card selection ---

        private ClientCard FirstMatch(IList<ClientCard> list, int id)
        {
            return list.GetFirstMatchingCard(c => c.IsCode(id));
        }

        private ClientCard FirstMatch(IList<ClientCard> list, Func<ClientCard, bool> filter)
        {
            return list.GetFirstMatchingCard(filter);
        }

        // Tribute priority: spend the weakest, already-used monsters first; keep Synchros and fresh Tuners.
        private readonly int[] TributePriority = {
            Monster.Trudea,
            Monster.Chimerea,
            Monster.Atrii,
            Monster.Primera,
            Monster.EmethVI,
            Monster.GargoyleII,
            Monster.PrimeraPrimus,
            Monster.EmetVIII,
            Monster.Auxila,
            Monster.Legatia,
        };

        private int TributeScore(ClientCard card)
        {
            int score = Array.IndexOf(TributePriority, card.Id);
            if (score < 0)
                score = 100;
            if (!IsUsed(card))
                score += 50; // prefer to tribute monsters that already used their effect
            return score;
        }

        public override IList<ClientCard> OnSelectCard(
            IList<ClientCard> cards,
            int min,
            int max,
            long hint,
            bool cancelable
        ){
            if (min == max && max == cards.Count)
                return cards;

            // --- Tributes ---
            if (hint == HintMsg.Release)
            {
                List<ClientCard> sorted = cards.ToList();
                sorted.Sort((a, b) => TributeScore(a).CompareTo(TributeScore(b)));
                if (sorted.Count >= min)
                    return Util.CheckSelectCount(sorted.Take(min).ToList(), cards, min, min);
                return null;
            }

            ClientCard act = Util.GetLastChainCard();
            if (act == null || Duel.LastChainPlayer != 0)
                return null;

            // --- Primera excavate: take Emeth VI first, then Gargoyle II ---
            if (act.IsCode(Monster.Primera))
            {
                ClientCard pick = FirstMatch(cards, Monster.EmethVI)
                    ?? FirstMatch(cards, Monster.GargoyleII)
                    ?? cards[0];
                return new List<ClientCard>() { pick };
            }

            // --- Chimerea / Emblema Oath: place a monster from the GY in the S/T Zone ---
            // Prefer Gargoyle II (its effect summons it back from there), then Emeth VI.
            if (act.IsCode(Monster.Chimerea) || act.IsCode(Spell.Oath))
            {
                ClientCard pick = FirstMatch(cards, Monster.GargoyleII)
                    ?? FirstMatch(cards, Monster.EmethVI)
                    ?? FirstMatch(cards, c => c.Level == 8)
                    ?? FirstMatch(cards, c => IsTuner(c))
                    ?? cards[0];
                return new List<ClientCard>() { pick };
            }

            // --- Wake Up: summon the best monster from the 3 milled cards ---
            if (act.IsCode(Spell.WakeUp))
            {
                List<ClientCard> sorted = cards.ToList();
                sorted.Sort(CardContainer.CompareCardLevel);
                sorted.Reverse();
                return new List<ClientCard>() { sorted[0] };
            }

            // --- Trudea cost: send a duplicate Centur-Ion card from the hand if possible,
            // otherwise a card from the S/T Zone, otherwise any Centur-Ion card in hand ---
            if (act.IsCode(Monster.Trudea) && hint == HintMsg.ToGrave)
            {
                foreach (ClientCard c in cards)
                {
                    if (c.Location == CardLocation.Hand
                        && Bot.Hand.GetMatchingCardsCount(x => x.IsCode(c.Id)) > 1)
                        return new List<ClientCard>() { c };
                }
                ClientCard szone = FirstMatch(cards, c => c.Location == CardLocation.SpellZone);
                if (szone != null)
                    return new List<ClientCard>() { szone };
                return new List<ClientCard>() { cards[0] };
            }

            // --- Bonds: pay by bottoming the weakest GY monster, then revive the best Synchro ---
            if (act.IsCode(Spell.Bonds))
            {
                if (hint == HintMsg.ToDeck)
                {
                    ClientCard pick = FirstMatch(cards, Monster.Trudea)
                        ?? FirstMatch(cards, Monster.Chimerea)
                        ?? FirstMatch(cards, c => !IsSynchro(c));
                    if (pick != null)
                        return new List<ClientCard>() { pick };
                    return null;
                }
                ClientCard synchro = FirstMatch(cards, Monster.Legatia)
                    ?? FirstMatch(cards, Monster.Auxila)
                    ?? FirstMatch(cards, Monster.EmetVIII)
                    ?? FirstMatch(cards, Monster.PrimeraPrimus)
                    ?? cards[0];
                return new List<ClientCard>() { synchro };
            }

            // --- Legatia: destroy the enemy's highest ATK monster ---
            if (act.IsCode(Monster.Legatia))
            {
                List<ClientCard> sorted = cards.ToList();
                sorted.Sort(CardContainer.CompareCardAttack);
                sorted.Reverse();
                return new List<ClientCard>() { sorted[0] };
            }

            // --- Auxila: add the most useful Centur-Ion monster from the GY to the hand ---
            if (act.IsCode(Monster.Auxila))
            {
                ClientCard pick = FirstMatch(cards, Monster.Primera)
                    ?? FirstMatch(cards, Monster.Atrii)
                    ?? FirstMatch(cards, Monster.Chimerea)
                    ?? FirstMatch(cards, Monster.Trudea)
                    ?? FirstMatch(cards, Monster.EmethVI)
                    ?? FirstMatch(cards, Monster.GargoyleII)
                    ?? cards[0];
                return new List<ClientCard>() { pick };
            }

            // --- Primera Primus: add an Emblema card from the GY (Salvation first) ---
            if (act.IsCode(Monster.PrimeraPrimus))
            {
                ClientCard pick = FirstMatch(cards, Spell.Salvation)
                    ?? FirstMatch(cards, Spell.Oath)
                    ?? cards[0];
                return new List<ClientCard>() { pick };
            }

            // --- Emet VIII: buff our strongest Special Summoned Centur-Ion monster ---
            if (act.IsCode(Monster.EmetVIII))
            {
                List<ClientCard> ours = cards.GetMatchingCards(c =>
                    c.Controller == 0 && c.HasSetcode(SetcodeCenturIon)).ToList();
                if (ours.Count > 0)
                {
                    ours.Sort(CardContainer.CompareCardAttack);
                    ours.Reverse();
                    return new List<ClientCard>() { ours[0] };
                }
                return new List<ClientCard>() { cards[0] };
            }

            // --- True Awakening cost: pay with a Centur-Ion card from the S/T Zone first,
            // otherwise the weakest monster ---
            if (act.IsCode(Trap.TrueAwakening) && hint == HintMsg.ToGrave)
            {
                ClientCard szone = FirstMatch(cards, c => c.Location == CardLocation.SpellZone);
                if (szone != null)
                    return new List<ClientCard>() { szone };
                List<ClientCard> sorted = cards.ToList();
                sorted.Sort((a, b) => TributeScore(a).CompareTo(TributeScore(b)));
                return new List<ClientCard>() { sorted[0] };
            }

            // --- Emblema Salvation: bottom the enemy's strongest card ---
            if (act.IsCode(Spell.Salvation))
            {
                List<ClientCard> sorted = cards.ToList();
                sorted.Sort(CardContainer.CompareCardAttack);
                sorted.Reverse();
                return new List<ClientCard>() { sorted[0] };
            }

            // --- Phalanx: revive the best Synchro from the GY ---
            if (act.IsCode(Trap.Phalanx))
            {
                ClientCard synchro = FirstMatch(cards, Monster.Legatia)
                    ?? FirstMatch(cards, Monster.Auxila)
                    ?? FirstMatch(cards, Monster.EmetVIII)
                    ?? FirstMatch(cards, Monster.PrimeraPrimus)
                    ?? cards[0];
                return new List<ClientCard>() { synchro };
            }

            return null;
        }

        // --- Synchro material selection ---
        // Prefer combinations that don't use a Synchro monster as material and
        // that spend monsters which already used their effect this turn.

        private int ComboScore(List<ClientCard> combo)
        {
            int score = 0;
            foreach (ClientCard c in combo)
            {
                if (IsSynchro(c))
                    score += 100;
                if (IsTuner(c) && !IsUsed(c))
                    score += 10;
                score += c.Attack / 1000;
            }
            return score;
        }

        public override IList<ClientCard> OnSelectSynchroMaterial(
            IList<ClientCard> cards, int sum, int min, int max)
        {
            if (sum <= 0)
                return null;
            List<List<ClientCard>> combos = Util.GetSynchroMaterials(cards, sum, 1, 1);
            if (combos.Count == 0)
                return null;
            combos.Sort((a, b) => ComboScore(a).CompareTo(ComboScore(b)));
            return combos[0];
        }
    }
}
