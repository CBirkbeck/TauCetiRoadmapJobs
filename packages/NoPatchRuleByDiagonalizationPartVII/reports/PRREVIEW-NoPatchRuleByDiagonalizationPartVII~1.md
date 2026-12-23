# Review of NoPatchRuleByDiagonalizationPartVII (pull request #8160 at a61e54b)
**Verdict:** accepted

**Summary.** Accepted: the nine headline theorems stated in `Suggested.lean` (the unique-lift criterion, refinements keeping weighted sums, aggregate weights as closed partition functions, the zipper, the two factorisations, unique decomposition into descriptors, the assembly condition of the expanded deck and the bijection of choices) hold by their routes, every sampled locator matches OAI26lib at commit 25d68c0, and the exhaustive zipper Check reproduces exactly. There is one small correction, to the pull request's description, and one format note; neither blocks. Left for the humans is a licence question: two structures of `Suggested.lean` and the order of the layers follow the Apache-2.0 OAI library.

## C01 — The description says the classes (OL) and (SR) enter as hypotheses, but the roadmap also states and formalises their unconditional forms

A reader of the description would expect every use of open lifts and sparse minors to be conditional, and would not look for the unconditional headline in the Lean file. The description's paragraph "Approach and generality" ends "the classes (OL) and (SR) enter as hypotheses". The README, however, also states 10.1(b), 11.1(b) and 11.3(b) without hypothesis, citing PlanarPricesInPositiveCharacteristic §2.2(a)–(b) (Conventions, "Classes", line 23). The Lean headline `CutDeck.existsUnique_sum_descriptors` is the unconditional 10.1(b) together with 10.3.

The sentence would be right as: "the classes (OL) and (SR) enter as hypotheses in 10.1(a), 11.1(a) and 11.3(a); the unconditional forms 10.1(b), 11.1(b) and 11.3(b), and the Lean statement of unique decomposition, take them from PlanarPricesInPositiveCharacteristic §2.2."

## N01 — The Conventions bullet "Numbering" (line 24) points to "the text this roadmap was written from", which a reader cannot consult

The section ids stand on their own. The first sentence, with its examples §2(d), §8(b)(iii) and §11(d), could go; the sentence on (M1)–(M6) and the windows of Layer 0 would stay.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.2 configurations through a projection | U: one record u, sockets (7,7),(5,6),(6,5),(8,8), mapped to the one-record kit r | u at 1 and 2 are reverses; r gives (1,1), (2,2), not reverses: incompatible. Identity map: π(m) = m, costs, masses, roots equal | holds; Check of 2.1 correct | none |
| 2.4 unique lifts (Lean `Proj.existsUnique_config_map_eq`) | two-state deck, messages (0,0) everywhere, forgetting the state | {r} has 2 lifts, both realised: π_* onto, not injective; with one state, 1 lift, bijective | holds; hypotheses as OAI `bijective_cfg` | none |
| 3.1(a) (Lean `finsum_eq_of_refines`) | I empty; I = {1}, two states of weight 1 over the one-record kit | empty: both sides g(0)·1; non-bijective map: 2 against 1, so bijectivity is needed | holds; OAI `Refines.value` proof (`Fintype.sum_equiv`) works for any g | none |
| 3.2(b)–(c) recoding bounds | one record (0,1),(2,3),(4,5),(6,7), P true | 8 distinct codes 0…7, all < 8·#P = 8; (b): 2·4 + 2·4 = 16 ≤ 16·#X | holds; matches OAI `code_two`, `Socket.recode` | none |
| 3.3 trimming | one-record kit with keys ℕ | occurring keys {0,1,2,3}: 4 ≤ 8·1; identity: unique lift g = f, so 2.4 gives refinement | holds; OAI `card_trim_key` ≤ 8·#R | none |
| 4.1 full kit | socket ((k,h),(k′,h′)) | reverse is ((k′,h′),(k,h)): reverse iff key sockets reverse and messages swap | holds (OAI `Socket.pair_swap`) | none |
| 4.2(b) (Lean `aggregateWeight_eq_closedPartitionFunction`) | one vertex, four stubs; states (0,0)-everywhere and (0,1) at port 2, weights 1; also weights 1, −1 | w = 1 = Z (second state: (0,1) ≠ (1,0) at a stub); cancellation: w = 0 = Z | holds | none |
| 5.2 counting a socket | r with (a,b) at ports 0 and 1, m = {r,r} | (a,b) occurs 4 times, r twice: the one-port hypothesis is needed; one-port socket: count = multiplicity | holds (OAI `sockets_count`) | none |
| 5.3 sockets on glued windows | one vertex, port (v,0), sockets (a,b),(b,a),(c,c),(c,c) | all sockets balanced; port multiset {(a,b)} not; "a is a key" holds also at (v,1) | (ii) needs P exactly at ports; holds | none |
| 6.1 zipper Check | all connected port maps on 2 labelled vertices, ≤ 2 ports as sets, sockets over 2 keys | recomputed: 664 maps, 32,920 cases, 59,976 balanced multisets (multiplicities ≤ 2), 0 with unequal multiplicities | Check exact; ordered ports would give 59,032 and 105,672 | none |
| 6.1 with 6.2(a) (Lean `Zipper.balanced_iff`) | m = 0; two vertices with only stubs | 0 = flatten 0, no port sockets; disconnected map: {(t,v₁)} balanced, not a flattening, excluded by `Window.connected` | holds both directions | none |
| 7.1 boundary count | involutions on ≤ 5 ports, l ≤ 2 | 1+1+2+4+10+26 = 44 involutions × 3 widths = 132 cases; fixed port 2^l, two-orbit 2^(2l) | exact count holds | none |
| 7.2 (Lean `closedPartitionFunction_eq_sum_boundaries`) | I empty; a port fixed by ψ | empty: both sides 1; fixed port forces (h,h) on both sides | holds; same as OAI `factor` | none |
| 7.3 aggregate weights over glued windows | one-part deck {r}, no port | w = closed Z of the one-vertex map = value at the empty boundary | holds (OAI `deck_factor`) | none |
| 7.4 (Lean `closedPartitionFunction_eq_sum_blocks`) | two vertices, ports 0 paired, singleton blocks, state (1,1) at port 0 | left 1; M ∋ (1,1): right 1; M = {(0,0)}: right 0, hypothesis on M fails | holds with hM; empty blocks give factor 1 | none |
| 8.2 counts | a = 2, n = 2; equality case | lists 7, multisets 6, bound 9; Σ_{j≤n} a^j = (a+1)^n iff n ≤ 1 or a = 0 | holds (OAI `card_lists`, `card_soups`) | none |
| 9.1 cut decks | one-part deck, K = 0 and K = 1 | K = 0: no cut on a nonempty map, so no structural configuration; K = 1: one block, a·0 ≤ 1 + k | holds | none |
| 9.2 layouts | descriptor {r}: one vertex, terminal 0, no port | open lift along [] by the zero flow, area 0; no outer socket, no port; k ≥ 1 not asked | holds; fields as OAI `Layout` | none |
| 10.1(b) with 10.3 (Lean `existsUnique_sum_descriptors`) | c = {r}; cap K ≥ 2, multiset {r,r} | p = {{r}} only; {r,r} is a descriptor but not a configuration, excluded by the hypothesis | holds | none |
| 10.2 gluing descriptors | two descriptors, one port each, wired | glued map realises; port sockets σ, reverse σ balanced; balance ⇔ port balance | holds (OAI `bal_flat`) | none |
| 11.1 exhibits | one-part deck | I = {1}, d = {r}, empty ψ; given (OL), and unconditionally by PlanarPrices §2.2(a) | holds | none |
| 11.3 few ports | two descriptors, one port each, paired | Σ k = 2; guarantee at k = 0 gives 2a ≤ #c | holds | none |
| 12.1 alternatives | descriptor {r}, with a terminal | only its own window substitutes; obs = {(0,1)} forces bit 1 | holds | none |
| 12.3 (Lean `Catalog.assemblyCondition`) | catalog with an alternative of {r,r}; T glued with W and with W′ | single tag: 2 roots, no one-vertex realisation; T+W total area area(a,b,c)+area(c,b,a) = 0; T+W′ gives 2 ≠ 0 | holds; open lift of layouts needed | none |
| 13.1 (Lean `Catalog.bijOn_expansion`) | one-part catalog, n = 0, 1, 3 | n choices ↔ n configurations over {r}; n = 0: both sets empty | holds | none |
| 13.2 accounting | one-part catalog, choice j | #u = 1, cost χ(d,j), weight = closed Z of the one-vertex rule | holds (OAI `Catalog.size`, `cost`, `weight`) | none |
| description: "(OL) and (SR) enter as hypotheses" | README 10.1(b), 11.1(b), 11.3(b); Lean headline 10.1(b)+10.3 | three unconditional forms; Lean statement unconditional | sentence incomplete | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | NoPatchRuleByDiagonalization §3.3 | yes | yes | realisation of sockets |
| 0.2 | NoPatchRuleByDiagonalizationPartII §1.3 | yes | yes | renamed map d ↦ e(flip(e⁻¹d)); 0.2's G^e is it along e⁻¹ |
| 0.3 | NoPatchRuleByDiagonalization §3.3 | yes | yes | realisation |
| 0.3 | NoPatchRuleByDiagonalizationPartII §1.3 | yes | yes | joins, (b) connectedness, (c) areas |
| 0.3 | NoPatchRuleByDiagonalizationPartII §3.3 | yes | yes | windows, substitution, glued map, any I |
| 1.1 | NoPatchRuleByDiagonalization §2.1 | yes | yes | panels with b terminals |
| 1.1 | NoPatchRuleByDiagonalization §3.3 | yes | yes | (a)(i), assembly condition |
| 1.1 | NoPatchRuleByDiagonalization §3.4 | yes | yes | no repeated record, at most 2^k configurations |
| 1.2 | NoPatchRuleByDiagonalization §2.1 | yes | yes | each terminal at exactly one vertex |
| 1.3 | NoPatchRuleByDiagonalization §3.3 | yes | yes | (a)(i) |
| 2.2 | NoPatchRuleByDiagonalization §3.3 | yes | yes | (a)(i) |
| 2.3 | NoPatchRuleByDiagonalization §3.3 | yes | yes | (a)(ii) uniqueness |
| 3.1 | NoPatchRuleByDiagonalization §3.4 | yes | yes | bundle values, κ_φ |
| 3.2 | NoPatchRuleByDiagonalization §3.3 | yes | yes | realisation is a reverse condition |
| 4.1 | NoPatchRuleByDiagonalization §3.3 | yes | yes | full kit, (b) |
| 4.2 | NoPatchRuleByDiagonalization §3.2 | yes | yes | closed partition function, stubs carry (h,h) |
| 4.2 | NoPatchRuleByDiagonalization §3.4 | yes | yes | finiteness of configurations |
| 4.3 | NoPatchRuleByDiagonalization §3.4 | yes | yes | bundle value |
| 5.1 | NoPatchRuleByDiagonalization §3.3 | yes | yes | (a)(ii) |
| 5.1 | NoPatchRuleByDiagonalizationPartII §1.3 | yes | yes | panels carried by renaming |
| 5.2 | NoPatchRuleByDiagonalization §3.3 | yes | yes | balance |
| 6.2 | NoPatchRuleByDiagonalization §3.3 | yes | yes | (a)(i) |
| 7.1 | NoPatchRuleByDiagonalization §3.2 | yes | yes | partition function with legs |
| 7.2 | NoPatchRuleByDiagonalization §3.2 | yes | yes | smallness, legs |
| 7.4 | NoPatchRuleByDiagonalization §3.2 | yes | yes | partition function with legs |
| 7.4 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | parts with leaving darts made stubs |
| 8.1 | NoPatchRuleByDiagonalization §3.4 | yes | yes | configurations, costs |
| 9.1 | NoPatchRuleByDiagonalization §2.3 | yes | yes | cuts, names not injective, K = 0 |
| 9.1 | NoPatchRuleByDiagonalization §3.3 | yes | yes | decks |
| 9.2 | NoPatchRuleByDiagonalization §2.1 | yes | yes | open lifts along any list |
| 10.1 | NoPatchRuleByDiagonalization §2.3 | yes | yes | cut: connected blocks, leader, size |
| 10.1 | NoPatchRuleByDiagonalization §4.1 | yes | yes | (OL) named |
| 10.1 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | (a) open lifts, any stub set |
| 10.2 | NoPatchRuleByDiagonalization §3.3 | yes | yes | (a)(i) |
| 11.1 | NoPatchRuleByDiagonalization §4.1 | yes | yes | (OL) |
| 11.1 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | (a) |
| 11.3 | NoPatchRuleByDiagonalization §2.3 | yes | yes | a·c ≤ #V + K·k |
| 11.3 | NoPatchRuleByDiagonalization §4.1 | yes | yes | (SR) |
| 11.3 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | (b), panel limited by 0 for b ≥ 1 |
| 11.3 | NoPatchRuleByDiagonalizationPartII §1.2 | yes | yes | (d), any number of terminals |
| 12.1 | NoPatchRuleByDiagonalization §3.2 | yes | yes | local rules |
| 12.1 | NoPatchRuleByDiagonalizationPartII §3.3 | yes | yes | substitution |
| 12.3 | NoPatchRuleByDiagonalization §3.3 | yes | yes | (a)(i), assembly condition |
| 12.3 | NoPatchRuleByDiagonalizationPartII §3.3 | yes | yes | (a) substitution keeps panels, I finite |

- Locators: the 15 sampled sections and the 9 headline sections read against OAI26lib at 25d68c0 (GrammarSocket, GrammarKnit, GrammarProject, GrammarZipper, GrammarReplace, DiskWindow): every named declaration present, with the hypotheses stated; Szegedy 2007 §2.3 eq. (1) read for 7.4.
- Library: 13 Mathlib and 3 Tau Ceti declarations opened at the pins with their modules (`Multiset.map_univ_coe` to `Function.exists_equiv_of_occCount_eq`), each in the file the supplier contracts name; no Tau Ceti declaration states (M3), (M4) or (M6).
- Cross-roadmap citations: 44 `*Needs:*` citations resolved (table above) at the open heads 665c444, 43e69c7 and 031ad26; comparisons TemperleyLiebOperatorAlgebras §1.6, LowRankRandomizedAndTensorApproximation §6.1, MeanFieldAndBeliefPropagation §2.2 read on main c32a89a.
- Automatic checks, rerun here: full gate zero on every count, dependency check 0 problems (90 roadmaps, 372 edges, no UPWARD or CYCLE line), section check 0 findings, no supplier gap; no change outside the folder; `metadata.toml` math.CO with `core = true`.
- Elaboration: `Suggested.lean` gives 9 `sorry` warnings and nothing else; `#check @` of 20 declarations, elaborated together, matched the file and the README; the one-tactic probe (rfl, simp, infer_instance, decide, aesop) closed none of the 9 theorems.
- Recomputed: the zipper Check (664 / 32,920 / 59,976 / 0), the 132 boundary cases of 7.1, the counts 7 and 6 against 9 of 8.2, and every Check of 0.1–13.2 by hand.
- Filed text: 13 sections compared (board issue 40785, §§1–13 with its scope, conventions, statuses and end goal); departures: none. Beyond it: Layer 0 ((M6), renaming, windows), 3.1(a) and 4.3(a) for any g, 3.2(b), 7.4, the unconditional 10.1(b), 11.1(b), 11.3(b).
- Scope evidence: OAI26lib carries every central notion and each Lean headline but 7.4; Szegedy's venue, J. Amer. Math. Soc. 20 (2007) 969–988, confirmed through Crossref; the arXiv text is math/0505035v1.

Downstream use: 13.1, the new configurations over c are the choices of alternatives (filed §13, Part VIII's round), 6 clauses: cut deck L → 9.1, `CutDeck`; structural configuration c at x → 1.1 with NoPatchRuleByDiagonalization §3.4, `UnweightedKit.Config`; exhibit of c → 11.1, existence 11.1(b) via PlanarPricesInPositiveCharacteristic §2.2(a), `CutDeck.Exhibit`; catalog over a layout choice → 9.2, 12.1, `CutDeck.LayoutChoice`, `CutDeck.Catalog`; the expanded deck is a deck → 12.3, `Catalog.assemblyCondition`; configurations over c ↔ choices → 6.1, 12.3(c), 13.1, `Catalog.bijOn_expansion`.

Downstream use: 3.1(b), refinements keep bundle values (Part VIII's reset), 4 clauses: kits with heat → NoPatchRuleByDiagonalization §3.3 and 1.1, `KitWithHeat`; refinement → 2.1, 2.2(c), 3.1, `KitWithHeat.Refines`; bundle value and κ_φ → NoPatchRuleByDiagonalization §3.4; the equality → 3.1(a) at g = κ_φ(j, ·), `KitWithHeat.finsum_eq_of_refines`.

Downstream use: 11.3 with 11.4, few ports and the old weight factorised (Part VIII's accounting), 5 clauses: exhibit in a cut deck of rate a → 11.1, 9.1; a panel is 0-sparse → NoPatchRuleByDiagonalization §4.1, PlanarPricesInPositiveCharacteristic §2.2(b), NoPatchRuleByDiagonalizationPartII §1.2(d); port numbers k_d → 9.2; boundaries of width l and their number → 7.1; the factorisation → 7.3 from 4.2(b) and 7.2, `Deck.aggregateWeight_eq_closedPartitionFunction`, `IsGluedMap.closedPartitionFunction_eq_sum_boundaries`.

Overlap check: read NoPatchRuleByDiagonalizationPartVIII, NoPatchRuleByDiagonalization, NoPatchRuleByDiagonalizationPartII, NoPatchRuleByDiagonalizationPartVI, NoPatchRuleByDiagonalizationPartIV (the open list; the two lists on main are empty), and on main MeanFieldAndBeliefPropagation, TemperleyLiebOperatorAlgebras, LowRankRandomizedAndTensorApproximation, GraphicalModelsAndConditionalIndependence; shared: port maps, local rules, partition functions, sockets, kits, decks, cuts (owner NoPatchRuleByDiagonalization, cited) and windows, glued maps, substitution (owner NoPatchRuleByDiagonalizationPartII, cited); Part VIII only cites this roadmap; nothing else shared.

Source independence: README and `Suggested.lean` compared in full with 9 cached texts (8 OAI26lib files, Szegedy 2007) by shared 7-word runs, and the 15 sampled sections read beside their locators: only formula and Lean-syntax fragments shared; largest share OAI26lib, 41 of 42 Locator lines (7.4 has none); contents compared with the declaration order of OAI26lib's four Grammar files: the same order, which board issue 40785 prescribes and the Dependencies lines mostly force (see the human reviewers).

Research link: the headlines are the record calculus with which NoPatchRuleByDiagonalizationPartVIII writes one compression round of the diagonal proof that the patch rule fails (OAI26lib 2026, D/GrammarReplace.lean module header); 7.4 is the multi-block form of Szegedy's gluing identity for edge-colouring partition functions (2007). Rests on the README's Summary and on both texts read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions…") meets the published, personal and fit tests for OAI26lib (openai/math, Diagonal/Grammar*.lean at 25d68c0), which carries every central notion and every Lean headline but 7.4 (3.1(a) is its Refines.value for any g); 7.4 is the multi-block form of Szegedy's gluing identity, J. Amer. Math. Soc. 20 (2007) §2.3 eq. (1). Field: finite combinatorics. No cited author matches CBirkbeck.

## Not verifiable

- The random Checks of 3.2 (2,000 systems), 6.1 (200 families, 832 multisets), 7.2 (400 families) and 7.4 (2,100 maps): their samples are not given, so the counts cannot be reproduced; each tests a statement whose route was checked.

## Source issues

- none

## For the human reviewers

- Licence: `Suggested.lean`'s `CutDeck` (fields `name`, `part`, `peer`, `guarantee`) and `CutDeck.Catalog` (`count`, `alt`, `charge`) follow `CutDeck` and `Catalog` of OAI26lib D/GrammarReplace.lean (openai/math at 25d68c0), whose lean/LICENSE is Apache-2.0 per the filed licence answer.
- Arrangement: Layers 1–13 follow the declaration order of OAI26lib's four Grammar files, as §§1–13 of board issue 40785 prescribe; the README's Dependencies force that order except where Layers 5 and 8 sit and whether 3 precedes 4.
