# Review of NoPatchRuleByDiagonalizationPartVII (pull request #8160 at a61e54b)
**Verdict:** accepted

**Summary.** Accepted: the head is the one the previous review read, and a second full pass finds no finding. The nine headline theorems of `Suggested.lean` hold by their routes on every degenerate instance tried, the sampled locators match OAI26lib at commit 25d68c0, the supplier sections state what is used, and the exhaustive zipper Check reproduces exactly (664 / 32,920 / 59,976 / 0). The previous review's small correction (to the description) and format note are both still open; neither blocks. Left for the humans: a licence question and the arrangement, both about the Apache-2.0 OAI library.

## C01 — The description says the classes (OL) and (SR) enter as hypotheses, but the roadmap also states and formalises their unconditional forms

Raised by the previous review and not repaired: the description is unchanged. A reader of it expects every use of open lifts and sparse minors to be conditional, and does not look for the unconditional headline in the Lean file. Its paragraph "Approach and generality" ends "the classes (OL) and (SR) enter as hypotheses". The README also states 10.1(b), 11.1(b) and 11.3(b) without hypothesis, from PlanarPricesInPositiveCharacteristic §2.2(a)–(b) (Conventions, "Classes", line 23), and the Lean headline `CutDeck.existsUnique_sum_descriptors` is the unconditional 10.1(b) with 10.3.

The sentence would be right as: "the classes (OL) and (SR) enter as hypotheses in 10.1(a), 11.1(a) and 11.3(a); the unconditional forms 10.1(b), 11.1(b) and 11.3(b), and the Lean statement of unique decomposition, take them from PlanarPricesInPositiveCharacteristic §2.2."

## N01 — The Conventions bullet "Numbering" (line 24) points to "the text this roadmap was written from", which a reader cannot consult

Raised by the previous review and not repaired. The section ids stand on their own: the first sentence, with its examples §2(d), §8(b)(iii) and §11(d), could go; the sentence on (M1)–(M6) and the windows of Layer 0 would stay.

## Verified sound

Previous review: no finding to repair. Its C01 (description) and N01 (Conventions, "Numbering"): not repaired, the head and the description being unchanged; both carried above.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.2 renaming | G on {u,v} pairing (u,1),(v,3); e(1)=v, e(2)=u | G^e pairs (2,1) with (1,3); OAI `rename` is d ↦ e(flip(e⁻¹d)), so G^e is it along e⁻¹ | holds; Check correct | none |
| 1.2 a panel has one root | one-record kit; {r,r} on two stub-only vertices | panel: terminal 0 at one vertex, 1 root; {r,r}: 2 roots, map disconnected, no panel | holds (OAI `roots_eq_of_panel`) | none |
| 2.3 fibres | two-state deck over {r}, one vertex | lifts realised by G: 2; configurations over {r}: 2 | bijection holds; same hypotheses as OAI `equiv_fiber` | none |
| 2.4 (Lean `Proj.existsUnique_config_map_eq`) | two states: 2 lifts; one state: 1 lift | π_* onto, not injective; then bijective | holds; hypotheses as OAI `bijective_cfg` | none |
| 2.1 Check | u with (7,7),(5,6),(6,5),(8,8) to r | flow 0, a, −a, 0, area wedge(a,−a) = 0: panel; (1,1),(2,2) not reverses | Check correct | none |
| 3.1(a) (Lean `finsum_eq_of_refines`) | I empty; two states of weight 1 over one record | empty: g(0) both sides; non-bijective: 2 against 1 | holds; bijectivity needed | none |
| 3.2(b)–(c) | D = 4#X slots | 2·4#X + 2·4#P = 8#X + 8#P ≤ 16#X; keys at P below 8#P | holds | none |
| 3.3 trimming | one-record kit, keys ℕ | 4 keys ≤ 8·1; identity has unique lift g = f | holds (OAI `card_trim_key`: ≤ 8·#R) | none |
| 4.1 full kit | ((k,h),(k′,h′)) | reverse ((k′,h′),(k,h)): reverse iff both components are | holds (OAI `pair_swap`, `match_full`) | none |
| 4.2(b) (Lean `aggregateWeight_eq_closedPartitionFunction`) | states (0,0) everywhere and (0,1) at port 2; weights 1, −1 | w = 1 = Z, (0,1) ≠ (1,0) at a stub; w = 0 = Z | holds; finsum over a finite set (lifts have #c records) | none |
| 4.3 regrouping | cancelling deck, g ≡ 1; I empty | 1 + (−1) = 0 = w; g(0) both sides | holds (OAI `bundle_eq`) | none |
| 5.1 Check | (a,a),(a,a),(c,c),(d,d), terminal 0 | four stubs: flow 0, panel; ports 0,1 paired: realised, (v,0) not a stub | Check correct | none |
| 5.2 counting | r with (a,b) at ports 0, 1; m = {r,r} | (a,b) occurs 4 times, r twice | one-port hypothesis needed; holds | none |
| 5.3 glued windows | one vertex, port (v,0), sockets (a,b),(b,a),(c,c),(c,c) | all balanced; port values {(a,b)} not; P holds at (v,1) too | (ii) needs P exactly at ports | none |
| 6.1 Check | all connected maps on 2 labelled vertices | recomputed: 764 − 100 = 664 maps, 32,920 cases, 59,976 balanced, 0 unequal | exact | none |
| 6.1 + 6.2(a) (Lean `Zipper.balanced_iff`) | m = 0; T empty; non-port stub | 0 = flatten 0; internal socket at a stub is (d,d), self-reverse; ports read in the other summand | both directions hold | none |
| 7.1 count | involutions on ≤ 5 ports, l ≤ 2 | 1+1+2+4+10+26 = 44, ×3 = 132 | holds | none |
| 7.2 (Lean `closedPartitionFunction_eq_sum_boundaries`) | I empty; port fixed by ψ; l = 0 | 1 = 1; y = swap y forces (h,h), as a stub does; l = 0: only (0,0) | holds (OAI `factor`) | none |
| 7.4 (Lean `closedPartitionFunction_eq_sum_blocks`) | two vertices, ports 0 paired, state (1,1) | Z = 1; M ∋ (1,1): 1; M = {(0,0)}: 0 and hM fails | holds; leg proof term elaborates | none |
| 8.2 counts | a = 2, n = 2 | 7 lists, 6 multisets, bound 9; 1+a+a² = (a+1)² iff a = 0 | holds | none |
| 9.1, 9.2 Checks | one-part deck; {r,r} at K ≥ 2 | one block, a·0 ≤ 1 + Kk; {r,r} has a layout (ports 1 paired, zero flow along []) | Checks correct | none |
| 10.1(b) + 10.3 (Lean `existsUnique_sum_descriptors`) | c = {r}; block with stubs of G | p = {{r}} only; (OL) in PlanarPrices §2.2(a) is for every connected map and every set of stubs | holds unconditionally | none |
| 10.2 gluing | two descriptors, one port each, wired | glued map realises; outer exactly at ports, reversal-invariant | holds (OAI `glue_match`, `bal_flat`) | none |
| 11.1 exhibits | one-part deck | I = {1}, d = {r}, empty ψ | holds (OAI `exhibit`, under HasOpenLift) | none |
| 11.3 few ports | two parts, one pair | cut size 2; panel 0-sparse, so 2a ≤ #c | holds | none |
| 11.4 factorised weight | one-part exhibit | one empty boundary; w = Z of one vertex | holds (OAI `Exhibit.weight`) | none |
| 12.3 (Lean `Catalog.assemblyCondition`) | T with W and with W′ | values −c,−b,−a: area(a,b,c) + area(c,b,a) = 0; W′: 2·area = 2 for (1,0),(0,1),(−1,−1) | holds; substitution step rechecked by hand | none |
| 13.1 (Lean `Catalog.bijOn_expansion`) | one-part catalog, n = 0, 1, 3; I empty | n choices ↔ n configurations; I empty contradicts hc | holds | none |
| 13.2 accounting | one-part catalog | #u = 1, cost χ(d,j), weight = Z of the one-vertex rule | holds (OAI `size`, `cost`, `weight`) | none |
| description: "(OL) and (SR) enter as hypotheses" | README 10.1(b), 11.1(b), 11.3(b) | three unconditional forms; Lean statement unconditional | incomplete | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | NoPatchRuleByDiagonalization §3.3 | yes | yes | realisation |
| 0.2 | NoPatchRuleByDiagonalizationPartII §1.3 | yes | yes | renamed map, transfer of flows, disks, open lifts, panels |
| 0.3 | NoPatchRuleByDiagonalization §3.3 | yes | yes | realisation |
| 0.3 | NoPatchRuleByDiagonalizationPartII §1.3 | yes | yes | joins; (b), (c) |
| 0.3 | NoPatchRuleByDiagonalizationPartII §3.3 | yes | yes | windows, substitution, glued map |
| 1.1 | NoPatchRuleByDiagonalization §2.1 | yes | yes | panels with b terminals |
| 1.1 | NoPatchRuleByDiagonalization §3.3 | yes | yes | (a)(i), assembly condition |
| 1.1 | NoPatchRuleByDiagonalization §3.4 | yes | yes | no repeated record, 2^k configurations |
| 1.2 | NoPatchRuleByDiagonalization §2.1 | yes | yes | each terminal at exactly one vertex |
| 1.3 | NoPatchRuleByDiagonalization §3.3 | yes | yes | (a)(i) |
| 2.2 | NoPatchRuleByDiagonalization §3.3 | yes | yes | (a)(i) |
| 2.3 | NoPatchRuleByDiagonalization §3.3 | yes | yes | (a)(ii) |
| 3.1 | NoPatchRuleByDiagonalization §3.4 | yes | yes | bundle values, κ_φ, finiteness |
| 3.2 | NoPatchRuleByDiagonalization §3.3 | yes | yes | realisation by reverses |
| 4.1 | NoPatchRuleByDiagonalization §3.3 | yes | yes | full kit, (b) |
| 4.2 | NoPatchRuleByDiagonalization §3.2 | yes | yes | closed partition function |
| 4.2 | NoPatchRuleByDiagonalization §3.4 | yes | yes | finiteness |
| 4.3 | NoPatchRuleByDiagonalization §3.4 | yes | yes | bundle value |
| 5.1 | NoPatchRuleByDiagonalization §3.3 | yes | yes | (a)(ii) |
| 5.1 | NoPatchRuleByDiagonalizationPartII §1.3 | yes | yes | panels along bijections |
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
| 10.1 | NoPatchRuleByDiagonalization §2.3 | yes | yes | connected blocks, leader, size |
| 10.1 | NoPatchRuleByDiagonalization §4.1 | yes | yes | (OL) |
| 10.1 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | (a): every connected map, every set of stubs |
| 10.2 | NoPatchRuleByDiagonalization §3.3 | yes | yes | (a)(i) |
| 11.1 | NoPatchRuleByDiagonalization §4.1 | yes | yes | (OL) |
| 11.1 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | (a) |
| 11.3 | NoPatchRuleByDiagonalization §2.3 | yes | yes | a·c ≤ #V + K·k |
| 11.3 | NoPatchRuleByDiagonalization §4.1 | yes | yes | (SR) |
| 11.3 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | (b), a panel is limited by 0 |
| 11.3 | NoPatchRuleByDiagonalizationPartII §1.2 | yes | yes | (d), any number of terminals |
| 12.1 | NoPatchRuleByDiagonalization §3.2 | yes | yes | local rules |
| 12.1 | NoPatchRuleByDiagonalizationPartII §3.3 | yes | yes | substitution |
| 12.3 | NoPatchRuleByDiagonalization §3.3 | yes | yes | (a)(i), assembly condition |
| 12.3 | NoPatchRuleByDiagonalizationPartII §3.3 | yes | yes | (a), finite family |

- Locators: the 15 sampled sections and the 9 headline sections read against OAI26lib at 25d68c0 (Map, GrammarSocket, GrammarKnit, GrammarProject, GrammarZipper, GrammarReplace, DiskWindow): 100 named declarations found, each with the hypotheses the section states; none of the README's locators is flagged unverified.
- Library: 13 Mathlib and 3 Tau Ceti declarations opened at the pins in the files the supplier contracts name; `Function.exists_equiv_of_occCount_eq` gives σ : X ≃ Y with v ∘ σ = u, the direction of (M2); no Tau Ceti module has port maps, sockets or these partition functions.
- Cross-roadmap citations: 44 `*Needs:*` citations resolved (table above) at the open heads 665c444, 43e69c7 and 031ad26; the three comparison sections of 7.4 exist on main under the cited ids.
- Automatic checks, rerun: full gate zero on every count; dependency check `depcheck: 90 roadmaps, 372 edges, 0 problem(s)`, no UPWARD or CYCLE line; section check `sections: 0 finding(s)`; no supplier gap; no change outside the folder; `metadata.toml` is math.CO with `core = true`.
- Elaboration: `Suggested.lean` gives 9 `sorry` warnings and nothing else; `#check @` of the 9 theorems and 3 definitions matched the README; a one-tactic probe (rfl, simp, infer_instance, trivial, decide) closed none of the 9 theorems.
- Recomputed here: the zipper Check by exhaustive enumeration (664 / 32,920 / 59,976 / 0), the 132 cases of 7.1, the counts of 8.2, the areas of the two Checks of 12.3.
- Filed text: 13 sections compared (board issue 40785, §§1–13 with scope, conventions, statuses and end goal); departures: none. Beyond it: Layer 0 ((M6), renaming, windows), 3.1(a) and 4.3(a) for any g, 3.2(b), the exact count of 7.1, 7.4, the unconditional 10.1(b), 11.1(b), 11.3(b), larger random samples in the Checks.
- Scope evidence: the scope line that closes this section is the previous report's, carried as it stands (decision 1 is still in force); Szegedy's venue was verified in that round and not again.

Downstream use: 13.1, the new configurations over c are the choices of alternatives (filed §13; NoPatchRuleByDiagonalizationPartVIII's round), 6 clauses: cut deck → 9.1, `CutDeck`; structural configuration c at x → 1.1 with NoPatchRuleByDiagonalization §3.4, `UnweightedKit.Config`; exhibit of c → 11.1, existence 11.1(b) via PlanarPricesInPositiveCharacteristic §2.2(a), `CutDeck.Exhibit`; catalog over a layout choice → 9.2, 12.1, `CutDeck.LayoutChoice`, `CutDeck.Catalog`; the expanded deck is a deck → 12.3, `Catalog.assemblyCondition`; configurations over c ↔ choices → 6.1, 12.3(c), 13.1, `Catalog.bijOn_expansion`.

Downstream use: 3.1(b), refinements keep bundle values (Part VIII's reset), 4 clauses: kits with heat → NoPatchRuleByDiagonalization §3.3 and 1.1, `KitWithHeat`; refinement → 2.1, 2.2(c), 3.1, `KitWithHeat.Refines`; bundle value and κ_φ → NoPatchRuleByDiagonalization §3.4; the equality → 3.1(a) at g = κ_φ(j, ·), `KitWithHeat.finsum_eq_of_refines`.

Downstream use: 11.3 with 11.4, few ports and the old weight factorised (Part VIII's accounting), 5 clauses: exhibit in a cut deck of rate a → 11.1, 9.1; a panel is 0-sparse → PlanarPricesInPositiveCharacteristic §2.2(b), NoPatchRuleByDiagonalizationPartII §1.2(d); port numbers k_d → 9.2; boundaries of width l and their number → 7.1; the factorisation → 7.3 from 4.2(b) and 7.2, `Deck.aggregateWeight_eq_closedPartitionFunction`, `IsGluedMap.closedPartitionFunction_eq_sum_boundaries`.

Overlap check: read NoPatchRuleByDiagonalizationPartVIII, NoPatchRuleByDiagonalization, NoPatchRuleByDiagonalizationPartII, NoPatchRuleByDiagonalizationPartVI, NoPatchRuleByDiagonalizationPartIV (the open list; the two lists on main are empty); shared: port maps, flows, panels, cuts, local rules, sockets, kits, decks (owner NoPatchRuleByDiagonalization, cited) and renaming, joins, windows, substitution, glued maps (owner NoPatchRuleByDiagonalizationPartII, cited); Part VIII owns resets, correct catalogs and the round, and only cites this roadmap; nothing else shared.

Source independence: 20 passages (the 15 sampled sections, the Summary, Conventions, 9.2, 12.1 and the Lean docstrings of `CutDeck` and `Layout`) compared with 7 files of OAI26lib, a Lean text with one-line docstrings: no shared sentence, only formulas and standard names; largest share OAI26lib, 41 of 42 Locator lines (7.4 has none); contents compared with the declaration order of its Grammar files: the same order, which board issue 40785 prescribes and the Dependencies lines force except where Layers 5 and 8 sit and whether 3 precedes 4 (see the human reviewers).

Research link: the headlines are the record calculus with which NoPatchRuleByDiagonalizationPartVIII writes one compression round of the diagonal proof that the patch rule fails (OAI26lib 2026, D/GrammarReplace.lean module header); 7.4 is the distributive law along a vertex partition, of which the library's factorisation over glued windows is the case 7.2. Rests on the README's Summary and on the library text read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions…") meets the published, personal and fit tests for OAI26lib (openai/math, Diagonal/Grammar*.lean at 25d68c0), which carries every central notion and every Lean headline but 7.4 (3.1(a) is its Refines.value for any g); 7.4 is the multi-block form of Szegedy's gluing identity, J. Amer. Math. Soc. 20 (2007) §2.3 eq. (1). Field: finite combinatorics. No cited author matches CBirkbeck.

## Not verifiable

- The random Checks of 3.2 (2,000 systems), 6.1 (200 families, 832 multisets), 7.2 (400 families) and 7.4 (2,100 maps): their samples are not given, so the counts cannot be reproduced; each tests a statement whose route was checked.

## Source issues

- none

## For the human reviewers

- Licence: `Suggested.lean`'s `CutDeck` (fields `name`, `part`, `peer`, `guarantee`), `CutDeck.Layout` and `CutDeck.Catalog` (`count`, `alt`, `charge`) follow `CutDeck`, `Layout` and `Catalog` of OAI26lib D/GrammarReplace.lean (openai/math at 25d68c0), stated there to be under Apache-2.0.
- Arrangement: Layers 1–13 follow the declaration order of OAI26lib's four Grammar files, as §§1–13 of board issue 40785 prescribe; the README's Dependencies force that order except where Layers 5 and 8 sit and whether 3 precedes 4.
