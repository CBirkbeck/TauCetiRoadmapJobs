<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45734#issuecomment-8077770086 -->
Review (claude) of 9625822

Verdict: needs_changes

**Source independence:** 9 passages compared with 2 sources, none shared beyond four forced words; largest share OAI26lib, 24 of 35 locators; contents compared with OAI26lib (its files under EllipticRank/Gate) and with Section 9 of OAI26TSF: independent, the order being the one the Needs lines force.

**Research link:** The headline is the formal counterpart of Theorem 9.27 of OpenAI, "Finiteness of Tate–Shafarevich groups of abelian varieties over number fields" (2026), which Proposition 3.43 of OpenAI, "On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over Q" (2026) uses; both unrefereed preprints. Rests on the README's comparison section and on the two texts, read at those places.

**Scope:** in scope by a maintainers' decision — decision 1 (roadmaps whose headline targets are carried by the OpenAI mathematics collection): it meets the tests of published mathematics, personal mathematics and importance for this roadmap, whose headlines are `audience` and `fullAudience` of that collection's Lean (Gate/Curtain.lean, Gate/Audience.lean, read). Field: mathematics (entropy inequalities and a feasibility theorem in a number-theory programme). No refereed source; no author match with the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P1) The parent roadmap, whose sections carry every object of the headline theorem, has no text that can be opened, and the package cites it only where the section check does not look

   A reader who wants to state the realization theorem needs a script, a house, a cast with Quality and Meets, Direct, Voice, a booking and Audience. The README sends all of them to SimultaneousArithmeticRealization §§3.12–3.15, and the dial, the register, theaters and the studio units to its §§2.7–2.11 (Scope and ownership, line 804; "From TauCetiRoadmap.SimultaneousArithmeticRealization", lines 830–834). That roadmap is not on the content repository's main branch, no open roadmap pull request adds it, it is not in the merge order (which has Parts II, III, IV and V at lines 618 and 623–625 and no line for the parent), and its board folder holds a filed text, a triage and two design reviews that both ask for changes, with no README. So the 23 dependency edges to it (2.8, 2.9, 2.10, 2.11, 2.12, 3.13, 3.14, 3.16, 4.17, 4.20, 5.21, 5.22, 5.23 and 5.24; the last rows of the table under "Supplier citations") point at section ids of a text that does not exist yet and whose numbering no accepted design fixes. I could compare them only with the parent's filed text, where the family numbers 2, 6, 7–11 and 12–15 have the subjects the README names.

   The package also hides this from the mechanical check. The Conventions bullet "Needs lines and Dependencies" (line 40) says that the parent's sections are listed in the Dependencies paragraphs and that a Needs line carries "its other prerequisites"; the Needs lines of 3.13, 4.20 and 5.24, for instance, name no section of the parent although their statements are about casts, Quality, Meets, houses and bookings. The section check therefore reports no unresolved citation, not because the citations resolve but because it never reads them, and the scheduling that is built from the Needs lines loses the edge that places this part after its parent.

   No statement has to change. The smallest repair has two parts, and the second is not in the hands of a fix worker: put the parent's sections back on the Needs lines of the fourteen sections above, signed as in the Dependencies paragraphs (`SimultaneousArithmeticRealization §3.13`), and delete the sentence of line 40 that sends them elsewhere; and hold the package until the parent has an accepted text placed in the merge order before SimultaneousArithmeticRealizationPartII, then resolve the nine cited ids (1.2, 1.6, 2.9, 2.10, 2.11, 3.12, 3.13, 3.14, 3.15, with 1.1, 2.7, 2.8, 4.16 and 4.17 from the prose) against that text. I tested the first part on a copy of the README, with `SimultaneousArithmeticRealization §3.12`, `§3.13` and `§3.15` added to the Needs line of 3.13 and nothing else changed: the section check then reports three unresolved citations, each "no roadmap has that name", where it reports none for the package as it stands. That is the true state, and it shows that the present clean result is owed to where the citations stand, not to their resolving; the check will pass again, on the Needs lines, once the parent has a text. Stating the parent's objects in this part instead is not a repair: it would plan the parent a second time.

**Summary.** The mathematics of the package is sound as far as I could test it: the fifteen sampled sections and the four headlines agree with the formal library and the manuscript at their locators, every scale inequality I recomputed holds, and all 160 supplier citations on the Needs lines resolve at the suppliers' open heads. Changes are needed for one reason only: the parent roadmap SimultaneousArithmeticRealization, which owns every carrier of the headline (scripts, houses, casts, bookings, Audience), has no text on main, in an open roadmap pull request or in the merge order, and the package keeps its 23 edges to it off the Needs lines, so nothing can check them. There are one small correction and one format note besides.

## C01 — In (D4) the count of the slots of Pair(r) does not follow from the chain written before it

(D4), line 45, writes "M/s ≤ M² ≤ 1/ε; so the slots of Pair(r), 2·#slots·#D in number, are at most 1/ε". With #slots ≤ M and #D ≤ 1/s the count is at most 2M/s, and the chain as displayed bounds M/s, not 2M/s, by 1/ε: a factor 2 is missing. The conclusion is true with room: the dial has (1/s)^1000 ≤ zmin ≤ M and M^(100000·d) ≤ 1/ε with d ≥ 10^6 (OAI26lib GT/Dial.lean, the fields s_z, z_M, M_eps), so 2M/s ≤ 2·M^1.001 ≤ M² ≤ 1/ε for M ≥ 10^6. Writing "2M/s ≤ M² ≤ 1/ε, as 1/s ≤ M^(1/1000) and M ≥ 10^6" makes the line follow. No route depends on the slip: 2.9(c) counts the lanes as 2·#D ≤ 2/s ≤ 1/ε directly, and 2.8 and 2.11 use only the count of stock slots and of pairs of a label and a slot.

## N01 — In "Comparison with the manuscripts", item 9 gives p. 270 for the passage "One repetition count for all optimizers" and for the bound of |S| by M^5; the passage begins on p. 270 and the bound stands on p. 271 (OAI26TSF line 13513, after the running head of p. 271). Write "(pp. 270–271)".

## Verified sound

**Elaboration.** `lake env lean` on `packages/SimultaneousArithmeticRealizationPartV/Suggested.lean`, run from the content checkout: exit 0, no output at all (no `sorry` warning either, because the file declares nothing). Its one import, `Mathlib.Basic.Real.Basic`, exists at the pinned Mathlib. No `set_option`, no sorry'd data, no declaration. The `#check` comparison and the one-tactic probe have nothing to run on.

**Headline theorems and `Suggested.lean`.** Four headlines in the Summary: the realization theorem (5.24(c), (e)), ready expeditions have contracts (5.24(d)), absorption (1.6(c) with 1.7(c)), readiness (4.20). None is stated in Lean; the module docstring names each with the carriers it lacks. I checked the reason: the pinned Tau Ceti and Mathlib declare no structure named Theater, Expedition, Palette, Booking or Hinge (searched by `structure` over both trees, no hit), and every supplier that owns a carrier is an open roadmap pull request or the parent, none on main, so no Lean file may import them. Nothing is padding. The three Mathlib names of the README exist at the pin: `convexHull_mono` (`Mathlib/Analysis/Convex/Hull.lean`), `ZMod.valMinAbs` (`Mathlib/Data/ZMod/ValMinAbs.lean`), `Finset.expect` (`Mathlib/Algebra/BigOperators/Expect.lean`). The README attributes no backticked name to this roadmap.

**Sources: the seeded sample (15 sections) and the headline.** Read in the formal library at commit 25d68c0, each file whole:

- 1.1: GT/Hinge/Triad.lean. Hinge has two seats, a motor, three inequalities of roots and a Boolean sign; z = y + (±go x); gain = H(z) − e; `gain_nn` uses data processing with the zero homomorphism at the right seat; `Pile.Steady`, `.mono`, `.full` are (b), (c) as stated.
- 1.3: GT/Hinge/Open.lean. credit = charge(gas@(−1), pair) + fuel; `credit_large` is (e), `cut` is (f) with x + k·fuel − k·credit, `value` is (g), `drop` is (h).
- 1.4: GT/Hinge/Loot.lean. The four fields of Loot are the four clauses, the fee clause with H₀ on R_h ∪ R; `collect` takes a matched pile at the open frame, as the route says.
- 1.6: GT/Hinge/Toll.lean and Winner.lean. `ask_duo` has the divisor 2·E(r); `squeeze` has exactly the four hypotheses and concludes g ≤ dust^8 from 2·dust^64 + 4L·dust^48 ≤ dust^16; `winner_steady` has Rolling, noise steady at dust^64, #I ≤ H², vol dst ≤ H².
- 1.7: GT/Hinge/Flat.lean. `launch` is (a) with 2·(vol/N); `display_sum` is (b); `Steady.flat` is (c) and closes with 2·dust^8 + 2·vol/N ≤ dust^4 + vol/G^100.
- 2.9: GT/Tag/Ink.lean. Ink has the ceiling w ≤ N^10, clearness of the `valMinAbs` representatives and liveness; `Marked.ink` takes an estate under WAPI; `Ink.draft` omits WAPI and gives fee 0; `Ink.dye` gives trim m + 2ε, side e^(w + N/2) and the fee mist(r).
- 2.10: GT/Tag/Seal.lean. face, edge, bulk as stated; `face_lo`, `edge_lo`, `edge_hi`, `bulk_hi` are (a); `glyph_trit`, `glyph_sum` are (c); `Poster.fee` is (d) with ε^16.
- 3.13: GT/Cash/Company.lean. The supplier's four cases and the cast; `honors` without Rolling; `quality` and `meets` under Rolling, with the bounds M_I^4.
- 3.16: GT/Cash/Direct.lean. `direct` assumes agreement on queries of at most M_I^5 plain slots; `fog_small` is the count 1 + #noise.
- 4.17: GT/Trip/Lineup.lean. horn = seat 0, `fix`, `duplex`, `issue`, `trip`; `issue_typed`, `issue_perm`, `issue_raw`, `issue_fee` (fee |d − e|·leak), `issue_live` are (a)–(e).
- 4.18: GT/Trip/Steady.lean. `absorb` builds the hinge (left z, right x, motor f, sign false) at plain keys and uses the absorption of graphs at table marks, with the gate rate from Quality under rolling.
- 4.19: GT/Trip/Cash.lean. `cost`, `pay`, `pay_lot`; the house enters `pay_lot` only through `rolling` and `social`, as 4.19(d) says.
- 4.20: GT/Trip/Ready.lean. Sixteen fields, in the order of the sixteen clauses; (13) from `issue_fee` at (d, 0) with leak ≤ s^5 ≤ dust, (14) at (0, −1); the house is used through `atSpace`, `absorb` and `pay_lot`.
- 5.21: GT/Trip/Direct.lean. `start_price` is (a), `price_readout` is (b).
- 5.23: GT/Encore/Stage.lean and End.lean, with the definition of Chorus in GT/Encore/Soloist.lean and of Voice in GT/Voice.lean. `graph`, `active`, `echo` (with 6·s^5), `quiet` (err = s), `voice` under WAPI and PrismAPI with a house.
- 5.24: GT/Curtain.lean (`relax` with `convexHull_mono`; `audience`), GT/Audience.lean (`fullAudience`, whose only arguments are the two instances), EllipticRank/Production.lean (the two instances obtained before `fullAudience` is used), GT/House.lean (House and Audience).

In the manuscripts, by printed page (the page positions of the extraction agree with the running heads): OAI26TSF Definition 5.24 p. 80; Theorem 9.6 p. 228; Lemma 9.7 p. 231 with the loss 2LC + δ_9; Theorem 9.9 p. 238; Section 9.4 and Theorem 9.27 p. 260 with n between e_99 and e_101, M = exp(d^0.001), 1 ≤ g ≤ 10·log d and total weight at most e_14; Definitions 9.29 and 9.30, the passage on the cost of adding a linear image with v·n^(−0.8), and the opening of Section 9.5, all p. 262; the passage "One repetition count for all optimizers" p. 270. OAI26BSD Proposition 3.43 p. 63, whose proof cites Theorem 9.27. No locator was flagged as unverified by the author.

**Adversarial pass.** Values computed on each side.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a), Check on the null pile | e = 0; zero homomorphism | data processing gives 0 ≤ H(z) − H(y) + 0; H(z) ≤ H(y) + H(Tx) ≤ 0 + 0 + s^8·vol(a) | holds | none |
| 1.1(c) | e(p) = vol(a) | H(z) ≤ vol(a) = e(p), gain ≤ 0, with (a) gain = 0 | holds | none |
| convention arm = 2/v | q = (1 − s^10)v | arm·q = 2 − 2s^10 ≥ 1; with arm = 1/v it is 1 − s^10 < 1 | pins the factor 2 | none |
| 1.3(d) depth conditions | (0, 1, arm); (−1, −1, −1) | 1 ≤ arm·q; −1 ≤ −(1 − q) − q = −1 | hold | none |
| 1.3(h) rise inequality | N = 10^6, i = 1; rise(i) = 5i | 10^7·(1 − q) − arm·q ≥ 10^7 − 10^7·2ε² − 4 ≥ 10^7 − 5 = rise(1); with 5i: 5i ≤ 5(i − 1)(1 − q) − arm·q fails | holds; wrong ramp excluded | none |
| 1.4 Check | e(p) = vol(a) | 2·vol(a) ≤ e(q) ≤ vol(a × a) = 2·vol(a) | holds | none |
| 1.5(a), (c) | I empty; n = 0 | (c) reads H(x_y∘test) ≤ ask; (a) reads H ≤ ask + Σe − Σe | equalities | none |
| 1.6(b) squeeze | derivation redone; H = 10^6 | merit = score − dust^8·ramp; twice the merit inequality with the four hypotheses: dust^8·g ≤ 2·dust^64 + 4L·dust^48; times H^16: 2·10^(−288) + 4·10^(−186) ≤ 1 | holds | none |
| 1.6(c) noise | #I = vol = H² | H^(−62) + H^(−79998) ≤ 2·H^(−62) = H^(−48)·2/H^14 | holds | none |
| 1.6(a) units | e(x) = 2 | E(dbl r) = 2E(r), e(stretch x) = 1; divisor 2·E(r) as in `ask_duo` | holds | none |
| 1.7(c) | triangle with z covering | H(Tx_u + Tx_w) ≤ (e + dust^8) + (e + dust^8) − e; 2·dust^8 ≤ dust^4 (dust ≤ 10^(−6)); 2/N ≤ 1/G^100 (N ≥ G^10000) | holds | none |
| 2.8 page count | #slots = 1/ε, n = 1, W = ε^101 | 2·ε^(−1)·ε^10000·ε^(−101) = 2·ε^9898 ≤ ε^16; at the scale ε^100: 2·ε^(−2) | holds; wrong fee excluded | none |
| 2.9 Check, ℤ/4 | classes 0, 1, 2, 3 | representatives 0, 1, 2, −1 in (−2, 2] | holds | none |
| 2.9(c) side bound | w = N^10, width = n·G | ≤ H^10 + H² ≤ 2·H^10 ≤ H^(10^10) ≤ 1/ε | holds | none |
| 2.10(a) | N = 10^6; b = 1, i = 2N − 1; b = N^10 | room = 0.25·10^60 + 2·10^54 − 10^48 + 1 < 0.75·10^60; room(N^10, 0) = 1.25·N^10 > face; trim(i) ≤ s^5/4 + 2N·s^6 ≤ (3/4)s^5 as 4Ns ≤ 1; 2·log(1/ε) + N/2 ≤ N^10/4 | holds; b ≤ 1 needed | none |
| 2.12(b) | gain arithmetic | (2/ε²)(2ε^8 + ε^16) = 4ε^6 + 2ε^14 ≤ 5ε^6 ≤ H^(−6·10^10)·5 ≤ H^(−64) | holds | none |
| 2.12 Check on the knob | b′ = b; b′ = b + ε^16 | e^room(b,i)·(1 + e^(N^6 − N^8)) ≤ e^(room(b,i) + ε^16) iff e^(N^6 − N^8) ≲ ε^16 iff N^8 − N^6 ≥ 16·log(1/ε); at b′ = b the left side is larger | holds | none |
| 3.13(c) | key at mask(u); demand | cost ≤ G^4 + 1/N ≤ M_I^4; |award| ≤ M_I³ ≤ M_I^5 (Part IV §3.10(e)) | holds | none |
| 3.14(a) | vol = M_I | s^8·M_I ≤ H^(−80000)·H ≤ H^(−1) = dust | holds | none |
| 3.16 slot count | M_I ≥ 2 | 1 + M_I ≤ M_I^5 | holds | none |
| 4.17(d) | d = d′; (0, −1) | fee 0; fee leak | hold; clause (14) | none |
| 4.18 sign | hinge (left z, right w, f, −1) | z_h = note_w − T_f note_z; with +1 it is the sum | sign pinned | none |
| 4.20 (13) | |d| = 1 | leak = H·ε·s^20 ≤ s^5 ≤ H^(−50000) ≤ dust | holds | none |
| 5.23 error budget | s = 10^(−6) | s² + 6s^5 = 10^(−12) + 6·10^(−30) ≤ 10^(−6); ε^16 + 6s^5 ≤ s | holds | none |
| 5.24(a), Check | E′ = E; E(m′) = ∅ | identity; convexHull(∅) = ∅ so the one-ticket set {menu(m′)} has no table (SimultaneousFeasibilityOfPricesPartII §5.17, Checks) | holds | none |
| 5.24(c) | script without a house | hypothesis empty, nothing asserted; with a house: play (3.15), Quality and Meets (3.13), ready trip (4.20), bank, contract, then (a) | holds, not vacuous: mentions scripts, houses, bookings | none |
| 5.24(d) | arbitrary environment | wallet bank from readiness (SimultaneousFeasibilityOfPricesPartIV §5.20, a closed term), then the inventory theorem (SimultaneousFeasibilityOfPricesPartII §5.17(e)) | follows from the two cited statements | none |
| (D4) | M ≥ 10^6 | 2M/s ≤ 2·M^1.001 ≤ M² ≤ 1/ε | true; the written chain is short by a factor 2 | C01 |

**Downstream use.**

- Downstream use: the realization theorem 5.24(c) and (e) (the filed headline; the hypothesis Audience of the consumers named in "Downstream consumers"), 7 clauses: WAPI → PressureLawsAndTaggedPackets §2.1; PrismAPI → PressureLawsAndTaggedPacketsPartIII §3.7, both holding by its §§3.8 and 4.9(d) (read); script → the parent's §3.12(d), no readable provider (R01); house → the parent's §3.15(d), no readable provider (R01), its ingredients at PressureLawsAndTaggedPacketsPartIV §2.2 and ActivationOfProjectedProductsPartII §4.15(c) (read); booking with cast, Quality, Meets, Direct, Voice → the parent's §§3.13–3.15, no readable provider (R01); contract of a palette at an extra → SimultaneousFeasibilityOfPrices §1.7(h); the proof → 3.13, 3.14, 3.15, 4.20, 5.21–5.23, SimultaneousFeasibilityOfPricesPartIV §5.20 and SimultaneousFeasibilityOfPricesPartII §5.17(e) (read).
- Downstream use: ready expeditions have contracts, 5.24(d), 6 clauses: environment → ActivationOfProjectedProducts §1.1; palette → SimultaneousFeasibilityOfPrices §1.6; expedition → SimultaneousFeasibilityOfPricesPartIII §2.5; ready → its §2.6 (read: sixteen clauses); extra laws → its §2.7 (read); contract → SimultaneousFeasibilityOfPrices §1.7(h); the proof → SimultaneousFeasibilityOfPricesPartIV §5.20 and SimultaneousFeasibilityOfPricesPartII §5.17(e) (both read).
- In Lean neither statement can be written: no file at the pins or on main declares any of these carriers, so there is nothing to write a scratch statement against; the module docstring says so correctly.

**Duplication audit.** By object: no roadmap on main and no open roadmap pull request states hinges of a pile, steadiness, loot, duo decks, seals and posters, the trip of a play, choruses or the realization theorem; the only matches for "ready expedition", "trip of a play" and "steady at dust" are consumer sentences of SimultaneousFeasibilityOfPricesPartIII, SimultaneousFeasibilityOfPricesPartIV and SimultaneousArithmeticRealizationPartIV that name this part. SimultaneousFeasibilityOfPricesPartIV §5.20 states the wallet bank of a ready expedition and SimultaneousFeasibilityOfPricesPartII §5.17(e) the inventory theorem; 5.24(d) is their composition, stated nowhere else. The entropy inequalities named for comparison stand in EntropyAndSourceCoding §1.4 at the head of the pull request of PressureLawsAndTaggedPacketsPartV, and the README compares with them only. The overlap report lists no shared roadmap, no dropped id and no second copy.

Overlap check: read SimultaneousArithmeticRealizationPartIV, SimultaneousArithmeticRealizationPartII, SimultaneousArithmeticRealizationPartIII, SimultaneousFeasibilityOfPricesPartIII, SimultaneousFeasibilityOfPricesPartIV; nothing shared (each hands the composition 5.24(b)–(d) and the chain 3.13–5.24 to this part and owns the objects this part cites from it).

**Supplier order.** The dependency check:

```
depcheck: 137 roadmaps, 685 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line. The section check reads the citations of the thirteen suppliers that are open roadmap pull requests against their heads and reports

```
sections: 0 finding(s) (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

It does not see the parent (R01). Every supplier it reads is earlier in the merge order than this part. ActivationOfProjectedProductsPartV §3.14 is named in Scope as not used, and the heading exists at its head.

**Supplier citations.** One row per citation of a Needs line (160, all resolved by heading at the supplier's open head; for 107 of them I read the statement and it states what the section uses), then the 23 edges to the parent, which stand in the Dependencies paragraphs.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | SimultaneousArithmeticRealizationPartII §2.5 | "Piles" | yes | statement read |
| 1.1 | SimultaneousArithmeticRealizationPartII §3.6 | "Lessons on entropy at a foot" | yes | statement read |
| 1.1 | SimultaneousArithmeticRealizationPartII §4.11 | "The translator" | yes | statement read |
| 1.1 | SimultaneousArithmeticRealizationPartII §6.18 | "Tracks and listening" | yes | statement read |
| 1.1 | SimultaneousArithmeticRealizationPartIV §1.1 | "Covering signals; data processing and the triangle inequality at a clean start" | yes | statement read |
| 1.1 | SimultaneousArithmeticRealizationPartIV §4.13 | "Players, matched tracks, runs, screens and pages" | yes | statement read |
| 1.1 | ActivationOfProjectedProducts §4.11 | "Entropy at a foot" | yes | statement read |
| 1.2 | SimultaneousArithmeticRealizationPartII §6.18 | "Tracks and listening" | yes | statement read |
| 1.2 | SimultaneousArithmeticRealizationPartII §6.21 | "Gears, bands and absorption of graphs" | yes | statement read |
| 1.2 | SimultaneousFeasibilityOfPrices §1.1 | "Grids, shapes, contexts, clocks, tables and catalogs" | subject matches | heading resolved, statement not reread |
| 1.3 | ActivationOfProjectedProducts §3.7 | "Limits, test values, valid tests and feet" | subject matches | heading resolved, statement not reread |
| 1.3 | ActivationOfProjectedProducts §3.8 | "The order calculus" | subject matches | heading resolved, statement not reread |
| 1.3 | ActivationOfProjectedProducts §4.9 | "Start traces, enlarging and independent parts" | subject matches | heading resolved, statement not reread |
| 1.3 | ActivationOfProjectedProducts §4.10 | "Savings and steps" | yes | statement read |
| 1.3 | ActivationOfProjectedProducts §4.11 | "Entropy at a foot" | yes | statement read |
| 1.3 | SimultaneousArithmeticRealizationPartII §3.6 | "Lessons on entropy at a foot" | yes | statement read |
| 1.3 | SimultaneousArithmeticRealizationPartII §4.11 | "The translator" | yes | statement read |
| 1.3 | SimultaneousArithmeticRealizationPartIV §1.2 | "Ramps, doubled shards and the pair register" | yes | statement read |
| 1.3 | SimultaneousArithmeticRealizationPartIV §4.13 | "Players, matched tracks, runs, screens and pages" | yes | statement read |
| 1.4 | SimultaneousArithmeticRealizationPartIV §4.12 | "Rosters, displays and shares" | subject matches | heading resolved, statement not reread |
| 1.4 | SimultaneousArithmeticRealizationPartIV §4.13 | "Players, matched tracks, runs, screens and pages" | yes | statement read |
| 1.4 | SimultaneousFeasibilityOfPricesPartIII §1.2 | "Thawing" | yes | statement read |
| 1.4 | SimultaneousArithmeticRealizationPartII §3.6 | "Lessons on entropy at a foot" | yes | statement read |
| 1.4 | PressureLawsAndTaggedPacketsPartV §1.1 | "Decks" | subject matches | heading resolved, statement not reread |
| 1.5 | PressureLawsAndTaggedPacketsPartV §1.1 | "Decks" | subject matches | heading resolved, statement not reread |
| 1.5 | SimultaneousArithmeticRealizationPartIV §1.1 | "Covering signals; data processing and the triangle inequality at a clean start" | yes | statement read |
| 1.5 | SimultaneousArithmeticRealizationPartIV §2.3 | "Receipts, scores and awards" | yes | statement read |
| 1.5 | SimultaneousArithmeticRealizationPartIV §2.7 | "Products of receipts, bills, suppliers, invoices and pads" | yes | statement read |
| 1.5 | SimultaneousArithmeticRealizationPartIV §4.12 | "Rosters, displays and shares" | subject matches | heading resolved, statement not reread |
| 1.5 | SimultaneousArithmeticRealizationPartIV §4.13 | "Players, matched tracks, runs, screens and pages" | yes | statement read |
| 1.5 | SimultaneousArithmeticRealizationPartII §3.6 | "Lessons on entropy at a foot" | yes | statement read |
| 1.5 | SimultaneousArithmeticRealizationPartII §6.18 | "Tracks and listening" | yes | statement read |
| 1.5 | SimultaneousArithmeticRealizationPartII §6.21 | "Gears, bands and absorption of graphs" | yes | statement read |
| 1.5 | ActivationOfProjectedProducts §4.11 | "Entropy at a foot" | yes | statement read |
| 1.6 | SimultaneousArithmeticRealizationPartIV §1.2 | "Ramps, doubled shards and the pair register" | yes | statement read |
| 1.6 | SimultaneousArithmeticRealizationPartIV §2.3 | "Receipts, scores and awards" | yes | statement read |
| 1.6 | SimultaneousArithmeticRealizationPartIV §2.7 | "Products of receipts, bills, suppliers, invoices and pads" | yes | statement read |
| 1.6 | SimultaneousArithmeticRealizationPartII §2.3 | "Lifts of shards and copies of decks" | subject matches | heading resolved, statement not reread |
| 1.6 | SimultaneousArithmeticRealizationPartII §2.5 | "Piles" | yes | statement read |
| 1.7 | PressureLawsAndTaggedPacketsPartV §1.1 | "Decks" | subject matches | heading resolved, statement not reread |
| 1.7 | PressureLawsAndTaggedPacketsPartV §1.2 | "Rank, entropy, data processing and the Ruzsa inequality" | subject matches | heading resolved, statement not reread |
| 1.7 | SimultaneousArithmeticRealizationPartII §4.11 | "The translator" | yes | statement read |
| 1.7 | SimultaneousArithmeticRealizationPartII §4.12 | "Full-rate sources; the translator keeps entropy" | yes | statement read |
| 1.7 | SimultaneousArithmeticRealizationPartIV §1.1 | "Covering signals; data processing and the triangle inequality at a clean start" | yes | statement read |
| 1.7 | SimultaneousArithmeticRealizationPartIV §2.6 | "Parts of receipts, compatible pairs, halving and splitting" | yes | statement read |
| 1.7 | SimultaneousArithmeticRealizationPartIV §4.12 | "Rosters, displays and shares" | subject matches | heading resolved, statement not reread |
| 1.7 | SimultaneousArithmeticRealizationPartIV §4.13 | "Players, matched tracks, runs, screens and pages" | yes | statement read |
| 1.7 | ActivationOfProjectedProductsPartII §4.15 | "The activation inequality" | yes | statement read |
| 2.8 | SimultaneousArithmeticRealizationPartIII §2.7 | "Lit and washed letters; costumes" | subject matches | heading resolved, statement not reread |
| 2.8 | SimultaneousArithmeticRealizationPartIII §2.9 | "Shades" | yes | statement read |
| 2.8 | SimultaneousArithmeticRealizationPartIII §2.12 | "Types along stations; minting; seats" | subject matches | heading resolved, statement not reread |
| 2.8 | SimultaneousArithmeticRealizationPartIII §3.13 | "Starters and slacks" | yes | statement read |
| 2.8 | SimultaneousArithmeticRealizationPartIV §4.13 | "Players, matched tracks, runs, screens and pages" | yes | statement read |
| 2.8 | SimultaneousArithmeticRealizationPartII §2.5 | "Piles" | yes | statement read |
| 2.8 | SimultaneousArithmeticRealizationPartII §6.18 | "Tracks and listening" | yes | statement read |
| 2.8 | PressureLawsAndTaggedPacketsPartIV §2.2 | "Kits, estates and the theorem" | subject matches | heading resolved, statement not reread |
| 2.9 | SimultaneousArithmeticRealizationPartIII §2.7 | "Lit and washed letters; costumes" | subject matches | heading resolved, statement not reread |
| 2.9 | SimultaneousArithmeticRealizationPartIII §2.8 | "Tags through a projected product" | subject matches | heading resolved, statement not reread |
| 2.9 | SimultaneousArithmeticRealizationPartIII §2.9 | "Shades" | yes | statement read |
| 2.9 | SimultaneousArithmeticRealizationPartIII §2.11 | "The dye theorem" | yes | statement read |
| 2.9 | SimultaneousArithmeticRealizationPartIII §2.12 | "Types along stations; minting; seats" | subject matches | heading resolved, statement not reread |
| 2.9 | SimultaneousArithmeticRealizationPartIV §4.13 | "Players, matched tracks, runs, screens and pages" | yes | statement read |
| 2.9 | ActivationOfProjectedProductsPartII §4.16 | "From typed inputs to fresh pads and projected outputs" | subject matches | heading resolved, statement not reread |
| 2.9 | PressureLawsAndTaggedPacketsPartIII §3.7 | "Witt prisms" | subject matches | heading resolved, statement not reread |
| 2.9 | PressureLawsAndTaggedPacketsPartIV §2.2 | "Kits, estates and the theorem" | subject matches | heading resolved, statement not reread |
| 2.10 | SimultaneousArithmeticRealizationPartIII §2.7 | "Lit and washed letters; costumes" | subject matches | heading resolved, statement not reread |
| 2.10 | SimultaneousArithmeticRealizationPartIII §2.9 | "Shades" | yes | statement read |
| 2.10 | SimultaneousArithmeticRealizationPartIII §3.13 | "Starters and slacks" | yes | statement read |
| 2.10 | SimultaneousArithmeticRealizationPartIV §3.9 | "Entries of an item and their competition" | yes | statement read |
| 2.11 | SimultaneousArithmeticRealizationPartII §5.14 | "The table operator" | yes | statement read |
| 2.11 | SimultaneousArithmeticRealizationPartII §5.16 | "Sums, lanes, slots and missing paths" | subject matches | heading resolved, statement not reread |
| 2.11 | SimultaneousArithmeticRealizationPartII §6.21 | "Gears, bands and absorption of graphs" | yes | statement read |
| 2.11 | SimultaneousArithmeticRealizationPartII §6.22 | "Reports and quiet responses" | yes | statement read |
| 2.11 | SimultaneousArithmeticRealizationPartIII §2.8 | "Tags through a projected product" | subject matches | heading resolved, statement not reread |
| 2.11 | SimultaneousArithmeticRealizationPartIII §2.12 | "Types along stations; minting; seats" | subject matches | heading resolved, statement not reread |
| 2.12 | SimultaneousArithmeticRealizationPartIII §2.12 | "Types along stations; minting; seats" | subject matches | heading resolved, statement not reread |
| 2.12 | SimultaneousArithmeticRealizationPartIII §3.13 | "Starters and slacks" | yes | statement read |
| 2.12 | SimultaneousArithmeticRealizationPartIV §1.2 | "Ramps, doubled shards and the pair register" | yes | statement read |
| 2.12 | SimultaneousArithmeticRealizationPartIV §3.9 | "Entries of an item and their competition" | yes | statement read |
| 2.12 | SimultaneousArithmeticRealizationPartII §2.5 | "Piles" | yes | statement read |
| 2.12 | SimultaneousArithmeticRealizationPartII §4.11 | "The translator" | yes | statement read |
| 3.13 | SimultaneousArithmeticRealizationPartIV §1.2 | "Ramps, doubled shards and the pair register" | yes | statement read |
| 3.13 | SimultaneousArithmeticRealizationPartIV §2.7 | "Products of receipts, bills, suppliers, invoices and pads" | yes | statement read |
| 3.13 | SimultaneousArithmeticRealizationPartIV §3.9 | "Entries of an item and their competition" | yes | statement read |
| 3.13 | SimultaneousArithmeticRealizationPartIV §3.10 | "Scopes, social theaters and the ledger" | yes | statement read |
| 3.13 | SimultaneousArithmeticRealizationPartIV §3.11 | "Mask supplies and plays" | yes | statement read |
| 3.13 | SimultaneousArithmeticRealizationPartIV §4.13 | "Players, matched tracks, runs, screens and pages" | yes | statement read |
| 3.13 | SimultaneousArithmeticRealizationPartII §2.5 | "Piles" | yes | statement read |
| 3.14 | SimultaneousArithmeticRealizationPartIV §3.10 | "Scopes, social theaters and the ledger" | yes | statement read |
| 3.14 | SimultaneousArithmeticRealizationPartIV §3.11 | "Mask supplies and plays" | yes | statement read |
| 3.14 | SimultaneousArithmeticRealizationPartIV §4.13 | "Players, matched tracks, runs, screens and pages" | yes | statement read |
| 3.14 | SimultaneousArithmeticRealizationPartII §2.5 | "Piles" | yes | statement read |
| 3.14 | SimultaneousArithmeticRealizationPartII §6.18 | "Tracks and listening" | yes | statement read |
| 3.14 | SimultaneousArithmeticRealizationPartII §6.21 | "Gears, bands and absorption of graphs" | yes | statement read |
| 3.14 | PressureLawsAndTaggedPacketsPartIV §2.2 | "Kits, estates and the theorem" | subject matches | heading resolved, statement not reread |
| 3.14 | PressureLawsAndTaggedPacketsPartIV §2.3 | "The four classes for the setup of a kit with an estate" | yes | statement read |
| 3.14 | PressureLawsAndTaggedPackets §2.1 | "The world rules" | subject matches | heading resolved, statement not reread |
| 3.14 | PressureLawsAndTaggedPacketsPartIII §3.7 | "Witt prisms" | subject matches | heading resolved, statement not reread |
| 3.15 | SimultaneousArithmeticRealizationPartIV §3.11 | "Mask supplies and plays" | yes | statement read |
| 3.15 | SimultaneousArithmeticRealizationPartIV §4.13 | "Players, matched tracks, runs, screens and pages" | yes | statement read |
| 3.15 | SimultaneousArithmeticRealizationPartIII §3.16 | "Pools and the initial stock" | yes | statement read |
| 3.15 | PressureLawsAndTaggedPackets §2.1 | "The world rules" | subject matches | heading resolved, statement not reread |
| 3.15 | PressureLawsAndTaggedPacketsPartIII §3.7 | "Witt prisms" | subject matches | heading resolved, statement not reread |
| 3.16 | SimultaneousArithmeticRealizationPartIV §2.3 | "Receipts, scores and awards" | yes | statement read |
| 3.16 | SimultaneousArithmeticRealizationPartIV §4.13 | "Players, matched tracks, runs, screens and pages" | yes | statement read |
| 3.16 | SimultaneousFeasibilityOfPrices §1.6 | "Rolls, coupons and palettes" | subject matches | heading resolved, statement not reread |
| 3.16 | SimultaneousFeasibilityOfPrices §1.7 | "The inventory contract" | subject matches | heading resolved, statement not reread |
| 4.17 | SimultaneousFeasibilityOfPricesPartIII §2.5 | "Expeditions" | yes | statement read |
| 4.17 | SimultaneousArithmeticRealizationPartII §4.10 | "Wire coefficients and tuned signals" | subject matches | heading resolved, statement not reread |
| 4.17 | SimultaneousArithmeticRealizationPartII §4.13 | "The translation machine" | yes | statement read |
| 4.17 | SimultaneousArithmeticRealizationPartII §5.14 | "The table operator" | yes | statement read |
| 4.17 | SimultaneousArithmeticRealizationPartIV §4.13 | "Players, matched tracks, runs, screens and pages" | yes | statement read |
| 4.17 | ActivationOfProjectedProducts §3.8 | "The order calculus" | subject matches | heading resolved, statement not reread |
| 4.17 | ActivationOfProjectedProducts §5.12 | "Permutations of roots; codes, seats and batches" | subject matches | heading resolved, statement not reread |
| 4.18 | SimultaneousArithmeticRealizationPartII §3.6 | "Lessons on entropy at a foot" | yes | statement read |
| 4.18 | SimultaneousArithmeticRealizationPartII §6.21 | "Gears, bands and absorption of graphs" | yes | statement read |
| 4.18 | SimultaneousArithmeticRealizationPartIV §4.13 | "Players, matched tracks, runs, screens and pages" | yes | statement read |
| 4.18 | PressureLawsAndTaggedPackets §2.1 | "The world rules" | subject matches | heading resolved, statement not reread |
| 4.18 | PressureLawsAndTaggedPacketsPartIII §3.7 | "Witt prisms" | subject matches | heading resolved, statement not reread |
| 4.19 | SimultaneousFeasibilityOfPricesPartIII §2.5 | "Expeditions" | yes | statement read |
| 4.19 | SimultaneousArithmeticRealizationPartIV §2.3 | "Receipts, scores and awards" | yes | statement read |
| 4.19 | SimultaneousArithmeticRealizationPartIV §2.7 | "Products of receipts, bills, suppliers, invoices and pads" | yes | statement read |
| 4.19 | SimultaneousArithmeticRealizationPartIV §3.10 | "Scopes, social theaters and the ledger" | yes | statement read |
| 4.19 | SimultaneousArithmeticRealizationPartIV §4.13 | "Players, matched tracks, runs, screens and pages" | yes | statement read |
| 4.19 | SimultaneousArithmeticRealizationPartII §3.6 | "Lessons on entropy at a foot" | yes | statement read |
| 4.19 | SimultaneousFeasibilityOfPrices §1.6 | "Rolls, coupons and palettes" | subject matches | heading resolved, statement not reread |
| 4.19 | PressureLawsAndTaggedPackets §2.1 | "The world rules" | subject matches | heading resolved, statement not reread |
| 4.19 | PressureLawsAndTaggedPacketsPartIII §3.7 | "Witt prisms" | subject matches | heading resolved, statement not reread |
| 4.20 | SimultaneousFeasibilityOfPricesPartIII §2.6 | "Readiness: the sixteen hypotheses" | yes | statement read |
| 4.20 | SimultaneousArithmeticRealizationPartII §4.13 | "The translation machine" | yes | statement read |
| 4.20 | SimultaneousArithmeticRealizationPartII §5.14 | "The table operator" | yes | statement read |
| 4.20 | SimultaneousArithmeticRealizationPartIV §4.13 | "Players, matched tracks, runs, screens and pages" | yes | statement read |
| 4.20 | ActivationOfProjectedProductsPartII §4.15 | "The activation inequality" | yes | statement read |
| 4.20 | PressureLawsAndTaggedPackets §2.1 | "The world rules" | subject matches | heading resolved, statement not reread |
| 4.20 | PressureLawsAndTaggedPacketsPartIII §3.7 | "Witt prisms" | subject matches | heading resolved, statement not reread |
| 5.21 | SimultaneousFeasibilityOfPricesPartIII §2.7 | "Reads and quotes" | yes | statement read |
| 5.21 | ActivationOfProjectedProducts §4.9 | "Start traces, enlarging and independent parts" | subject matches | heading resolved, statement not reread |
| 5.21 | ActivationOfProjectedProducts §5.13 | "Rosters and their prices" | subject matches | heading resolved, statement not reread |
| 5.22 | SimultaneousFeasibilityOfPricesPartIII §2.7 | "Reads and quotes" | yes | statement read |
| 5.22 | SimultaneousArithmeticRealizationPartII §3.6 | "Lessons on entropy at a foot" | yes | statement read |
| 5.22 | SimultaneousFeasibilityOfPrices §1.7 | "The inventory contract" | subject matches | heading resolved, statement not reread |
| 5.22 | ActivationOfProjectedProducts §4.11 | "Entropy at a foot" | yes | statement read |
| 5.22 | ActivationOfProjectedProducts §5.13 | "Rosters and their prices" | subject matches | heading resolved, statement not reread |
| 5.23 | SimultaneousArithmeticRealizationPartII §5.17 | "The festival" | yes | statement read |
| 5.23 | SimultaneousArithmeticRealizationPartII §6.21 | "Gears, bands and absorption of graphs" | yes | statement read |
| 5.23 | SimultaneousArithmeticRealizationPartII §6.22 | "Reports and quiet responses" | yes | statement read |
| 5.23 | ActivationOfProjectedProductsPartII §4.15 | "The activation inequality" | yes | statement read |
| 5.23 | PressureLawsAndTaggedPackets §2.1 | "The world rules" | subject matches | heading resolved, statement not reread |
| 5.23 | PressureLawsAndTaggedPacketsPartIII §3.7 | "Witt prisms" | subject matches | heading resolved, statement not reread |
| 5.24 | SimultaneousFeasibilityOfPrices §1.7 | "The inventory contract" | subject matches | heading resolved, statement not reread |
| 5.24 | SimultaneousFeasibilityOfPrices §3.12 | "Production, execution, the wallet laws and wallet banks" | subject matches | heading resolved, statement not reread |
| 5.24 | SimultaneousFeasibilityOfPrices §3.13 | "The inventory theorem and simultaneous feasibility" | yes | statement read |
| 5.24 | SimultaneousFeasibilityOfPricesPartII §5.17 | "Redemption, the contradiction and the inventory theorem" | yes | statement read |
| 5.24 | SimultaneousFeasibilityOfPricesPartIII §2.6 | "Readiness: the sixteen hypotheses" | yes | statement read |
| 5.24 | SimultaneousFeasibilityOfPricesPartIII §2.7 | "Reads and quotes" | yes | statement read |
| 5.24 | SimultaneousFeasibilityOfPricesPartIV §5.20 | "The wallet bank of a ready expedition" | yes | statement read |
| 5.24 | PressureLawsAndTaggedPackets §2.1 | "The world rules" | subject matches | heading resolved, statement not reread |
| 5.24 | PressureLawsAndTaggedPacketsPartIII §3.7 | "Witt prisms" | subject matches | heading resolved, statement not reread |
| 5.24 | PressureLawsAndTaggedPacketsPartIII §3.8 | "The prism statement holds" | yes | statement read |
| 5.24 | PressureLawsAndTaggedPacketsPartIII §4.9 | "Branch kernels, the tag rule and WAPI" | yes | statement read |
| 2.8 | SimultaneousArithmeticRealization §2.10 | no text to open | not checkable | R01; cited in the Dependencies paragraph only |
| 2.8 | SimultaneousArithmeticRealization §3.13 | no text to open | not checkable | R01; cited in the Dependencies paragraph only |
| 2.9 | SimultaneousArithmeticRealization §3.12 | no text to open | not checkable | R01; cited in the Dependencies paragraph only |
| 2.10 | SimultaneousArithmeticRealization §3.13 | no text to open | not checkable | R01; cited in the Dependencies paragraph only |
| 2.11 | SimultaneousArithmeticRealization §1.2 | no text to open | not checkable | R01; cited in the Dependencies paragraph only |
| 2.11 | SimultaneousArithmeticRealization §1.6 | no text to open | not checkable | R01; cited in the Dependencies paragraph only |
| 2.11 | SimultaneousArithmeticRealization §3.14 | no text to open | not checkable | R01; cited in the Dependencies paragraph only |
| 2.12 | SimultaneousArithmeticRealization §2.11 | no text to open | not checkable | R01; cited in the Dependencies paragraph only |
| 3.13 | SimultaneousArithmeticRealization §3.12 | no text to open | not checkable | R01; cited in the Dependencies paragraph only |
| 3.13 | SimultaneousArithmeticRealization §3.13 | no text to open | not checkable | R01; cited in the Dependencies paragraph only |
| 3.13 | SimultaneousArithmeticRealization §3.15 | no text to open | not checkable | R01; cited in the Dependencies paragraph only |
| 3.14 | SimultaneousArithmeticRealization §3.15 | no text to open | not checkable | R01; cited in the Dependencies paragraph only |
| 3.16 | SimultaneousArithmeticRealization §3.12 | no text to open | not checkable | R01; cited in the Dependencies paragraph only |
| 3.16 | SimultaneousArithmeticRealization §3.13 | no text to open | not checkable | R01; cited in the Dependencies paragraph only |
| 4.17 | SimultaneousArithmeticRealization §3.13 | no text to open | not checkable | R01; cited in the Dependencies paragraph only |
| 4.20 | SimultaneousArithmeticRealization §2.9 | no text to open | not checkable | R01; cited in the Dependencies paragraph only |
| 4.20 | SimultaneousArithmeticRealization §3.15 | no text to open | not checkable | R01; cited in the Dependencies paragraph only |
| 5.21 | SimultaneousArithmeticRealization §3.13 | no text to open | not checkable | R01; cited in the Dependencies paragraph only |
| 5.22 | SimultaneousArithmeticRealization §3.15 | no text to open | not checkable | R01; cited in the Dependencies paragraph only |
| 5.23 | SimultaneousArithmeticRealization §1.2 | no text to open | not checkable | R01; cited in the Dependencies paragraph only |
| 5.23 | SimultaneousArithmeticRealization §3.14 | no text to open | not checkable | R01; cited in the Dependencies paragraph only |
| 5.23 | SimultaneousArithmeticRealization §3.15 | no text to open | not checkable | R01; cited in the Dependencies paragraph only |
| 5.24 | SimultaneousArithmeticRealization §3.15 | no text to open | not checkable | R01; cited in the Dependencies paragraph only |

What the read statements gave, where a route leans on a constant: SimultaneousArithmeticRealizationPartIV §2.3 (merit = score − dust^8·ramp; a near-winner has award ≤ merit + dust^64; awards do not grow under lifts), §2.6 (flat: doubling defect over E(r) at most dust^4 + vol(a)/G^100), §3.9(c), (e) (b + ε^16 ≤ 1; protection with ε^8), §3.10(d), (e) (the ledger for at most H coupons; |award| ≤ M_I³, heights ≤ M_I^4), §3.11 (scope M_I; plays under WAPI and rolling), §4.13(a)–(g); SimultaneousArithmeticRealizationPartII §3.6(c), (d), §4.11(c) (strokes, v ≤ 2q ≤ 4v), §4.12(b) (2·vol(a)/N), §5.14(c) (fee |d − e|·leak, leak ≤ s^5), §5.17(b), §6.21(a), (d), §6.22(a) (4·vol S + H + 6s^5); SimultaneousArithmeticRealizationPartIII §2.11(b), §3.13(b) (room and trim), §3.16(b); SimultaneousFeasibilityOfPricesPartIII §2.6 (clause (13) at fee |t|·dust, (14) at fee leak) and §2.7 (the cold fresh clause with −e(y) + H·leak); PressureLawsAndTaggedPacketsPartIV §2.3(a) (under WAPI a kit with an estate has traffic).

**Completeness and form.** Every section has its hypotheses, a status, a locator into the library and a Needs line; every layer ends with Examples and Dependencies. I recomputed every Check of the sampled sections and those of 1.2, 1.5, 2.8, 2.12, 3.14, 3.15, 4.19, 5.22 and 5.24: all true, and each separates a wrong variant (arm = 1/v, an increasing ramp, the fee scale ε^100, the knob left at b, the supplier that puts the full pile at a table mark, the sign +1 of the hinge of 4.18). No machine path, no pull-request number, no HTML anchor, no LaTeX delimiter, no `lemma` in the README or the Lean file. `metadata.toml` has `topic = "math.NT"` and `core = true`, as the other parts of the family. `additions.json` is empty and the package adds nothing to another roadmap. The manifest records the three works the README cites.

**Organisation.** The five layers are absorption at piles, tags of mask entries, plays and casts, the trip, and quotes with the theorem: each is named by its mathematics and none by a source. The order of the sections is the family's numbering §§1–24, fixed by the filed text and cited by the other parts; the Needs lines force it except in two places (1.7 needs only 1.1, and 3.16 only 3.13), where the filed numbering decides.

**Copyright.** Wording compared at nine places with two sources: the docstrings of Hinge, Loot, `squeeze`, `Steady.flat`, `pay_lot`, `audience` and `voice` in OAI26lib against 1.1, 1.4, 1.6, 1.7, 4.19, 5.24 and 5.23, and OAI26TSF Theorem 9.27 and Lemma 9.7 against items of "Comparison with the manuscripts"; the longest shared run is four words ("sufficiently large ordinary d", "list of pressure systems"), which the statement forces. Arrangement: OAI26lib carries 24 of the 35 source locators (one locator line in each of the 24 sections, against ten printed locators of OAI26TSF and one of OAI26BSD); the sections correspond to groups of its files in import order (1.1 Triad, 1.3 Poster with Wind and Open, 2.8 Print, …), which is the order the dependencies force, while the layers cut across its folders (Layer 3 takes Cash/Company, Run, RunInitial and Cash/Direct; Layer 5 takes Trip/Direct, Encore and Curtain). Against Section 9 of OAI26TSF the order is unrelated (Theorem 9.6, Lemma 9.7, Theorem 9.9 and Theorem 9.27 meet 1.6, 3.15, 4.20 and 5.24 in another order). Reuse: no table, figure or list is taken over, and the Lean file declares nothing.

Source independence: 9 passages compared with 2 sources, none shared beyond four forced words; largest share OAI26lib, 24 of 35 locators; contents compared with OAI26lib (its files under EllipticRank/Gate) and with Section 9 of OAI26TSF: independent, the order being the one the Needs lines force.

Research link: The headline is the formal counterpart of Theorem 9.27 of OpenAI, "Finiteness of Tate–Shafarevich groups of abelian varieties over number fields" (2026), which Proposition 3.43 of OpenAI, "On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over Q" (2026) uses; both unrefereed preprints. Rests on the README's comparison section and on the two texts, read at those places.

Scope: in scope by a maintainers' decision — decision 1 (roadmaps whose headline targets are carried by the OpenAI mathematics collection): it meets the tests of published mathematics, personal mathematics and importance for this roadmap, whose headlines are `audience` and `fullAudience` of that collection's Lean (Gate/Curtain.lean, Gate/Audience.lean, read). Field: mathematics (entropy inequalities and a feasibility theorem in a number-theory programme). No refereed source; no author match with the pull request's author.

Filed text: 32 sections compared (the six opening paragraphs, §§1–25 and "Why it matters" of board issue 41551); departures: none. Every statement, status and clause letter is carried; the additions 3.14(g), 4.18(b), 4.19(d), 4.20(b), 5.24(d) and 5.24(e) stand beside the filed clauses. One filed route citation is followed to the section that states the fact: the filed route of §14(b) takes the estate's traffic from Part II §4(b), which at the head of SimultaneousArithmeticRealizationPartII is joint packets (its §2.4(b)); the README cites PressureLawsAndTaggedPacketsPartIV §2.3(a), which states that under WAPI a kit with an estate has traffic. I read both.

## Not verifiable

- The 23 edges to SimultaneousArithmeticRealization and every sentence of the README that says what its sections state: there is no text to open (R01). I compared the cited subjects with the parent's filed text only.
- The library files of the sections outside the sample (GT/Hinge/Turn, Poster, Wind, Stable, GT/Bridge/Timer, GT/Tag/Print, Poster, Pass, the body of GT/Encore/Soloist) were not read line by line this round; their statements were checked by computation and against the suppliers only.
- 53 of the 160 supplier citations were resolved by heading and subject without rereading the statement (the table says which).
- The Shannon statements of EntropyAndSourceCoding §1.4, named for comparison in "Scope and ownership", were located at the head that adds them and not compared clause by clause.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- The parent SimultaneousArithmeticRealization has no roadmap text: its board folder holds a filed text and two design reviews asking for changes, and the merge order has no line for it. Parts II–V cite its sections; this package cannot be checked or merged before it (R01).
- The sections of the README correspond to groups of files of the formal library openai/math (Apache-2.0) in its import order, by the filed numbering §§1–24; the wording is the roadmap's own and the Lean file declares nothing.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "9625822e9b08b1db8c6d2761505e8ae5100cfb35", "job": "REV-PKG-SimultaneousArithmeticRealizationPartV", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x69"} -->
