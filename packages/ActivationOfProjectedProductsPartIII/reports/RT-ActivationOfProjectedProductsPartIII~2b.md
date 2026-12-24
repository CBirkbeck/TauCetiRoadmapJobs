<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44553#issuecomment-8029080442 -->
Red team round 2 pass b (claude) of 373a538

Verdict: accepted

**Source independence:** 11 passages compared with 3 sources this round (6 of OAI26TSF at the locators of 3.17, 3 of Sep09 at Lemma 2.3 and (2.19)–(2.21), 2 docstrings of OAI26lib in Burn/Hot.lean), none shared beyond identifiers and formulas; largest share OAI26lib, about 170 of about 190 locators; contents compared with OAI26lib (its folders EllipticRank/Apex, Apex/Burke, Apex/Gas, Apex/Burn, as the Locators lines list them): independent, the 18 sections take the files many to one and the order of the sections is forced by the `*Needs:*` lines (1.4 needs 1.1–1.3; 2.7 needs 1.1 and 2.6; 2.10 needs 2.8 and 2.9; 3.13 needs 1.4; 3.14 needs 2.12 and 3.13; 3.16 needs 3.14 and 3.15). Of OAI26lib only Burn/Hot.lean could be read this round; the wording against its other files rests on the 10 declarations compared in round 1.

**Research link:** 3.16 is the formal counterpart of Theorem 8.45 (products on momentum cells) of OpenAI (2026), *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, the bound its activation inequality rests on; the formal library proves it as `hydro`. Rests on the README's Summary and 3.17, and on OAI26TSF pp. 204–215 and OAI26lib (Burn/Hot.lean), both read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the four headlines are declarations of openai/math read in its text (`hydro`, `two`, `storm`, `eventually_loss`), which meets the tests of published mathematics, personal mathematics and importance for this unrefereed source. Field: mathematics (nonarchimedean linear algebra, last-passage combinatorics, a price calculus). No cited author matches the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; four small corrections and three format notes, none blocking. The one finding of round 1 (both passes) is repaired, every small correction and format note of round 1 is applied or settled with a reason that holds, and no repair introduced an error. The full pass was run again on the 18 sections, the 18 Lean declarations and the three supplier units; no statement was found false, unowned or overclaimed.

Source independence: 11 passages compared with 3 sources this round (6 of OAI26TSF at the locators of 3.17, 3 of Sep09 at Lemma 2.3 and (2.19)–(2.21), 2 docstrings of OAI26lib in Burn/Hot.lean), none shared beyond identifiers and formulas; largest share OAI26lib, about 170 of about 190 locators; contents compared with OAI26lib (its folders EllipticRank/Apex, Apex/Burke, Apex/Gas, Apex/Burn, as the Locators lines list them): independent, the 18 sections take the files many to one and the order of the sections is forced by the `*Needs:*` lines (1.4 needs 1.1–1.3; 2.7 needs 1.1 and 2.6; 2.10 needs 2.8 and 2.9; 3.13 needs 1.4; 3.14 needs 2.12 and 3.13; 3.16 needs 3.14 and 3.15). Of OAI26lib only Burn/Hot.lean could be read this round; the wording against its other files rests on the 10 declarations compared in round 1.

Research link: 3.16 is the formal counterpart of Theorem 8.45 (products on momentum cells) of OpenAI (2026), *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, the bound its activation inequality rests on; the formal library proves it as `hydro`. Rests on the README's Summary and 3.17, and on OAI26TSF pp. 204–215 and OAI26lib (Burn/Hot.lean), both read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the four headlines are declarations of openai/math read in its text (`hydro`, `two`, `storm`, `eventually_loss`), which meets the tests of published mathematics, personal mathematics and importance for this unrefereed source. Field: mathematics (nonarchimedean linear algebra, last-passage combinatorics, a price calculus). No cited author matches the pull request's author.

## Round 1, finding by finding

- **F01 of both passes (P1; chunks, fleets, Wet and payoffs cited from a section of a roadmap with no text): repaired.** The definitions now stand in "### 2.18 Chunks, fleets, wet rates and payoffs" (lines 398–417), which says "These definitions belong to the subject of the planned ActivationOfProjectedProductsPartII, in its layer on activation problems and certificates (the family's Part II §14(d)); they are stated here because 2.7, 2.11, 2.12, 3.14, 3.15 and 3.16 are stated with them." §2.18 is on the `*Needs:*` lines of 2.7, 2.11, 2.12, 3.14, 3.15 and 3.16 and in the Dependencies paragraphs of Layers 2 and 3; the supplier contract for ActivationOfProjectedProductsPartII is gone; no citation of that roadmap with a section id remains in the README, the Lean file or the units (searched). I set 2.18 beside §14(d) of the filed text of Part II (board issue 41536) and beside the paragraph "Owned elsewhere and not restated" of board issue 41537: chunk, slots and entries, Wet with its two cases, payoff of a chunk and of a fleet agree clause by clause. Its two Checks were recomputed (table below). The repair introduced no error. One residue of the same kind, of lesser weight, is C01.
- **Pass a C02 = pass b C01 (clause labels (ii)–(iv) of the unit for QueueingNetworksAndReversibility): repaired.** The route of 2.8 (line 288) now reads "the statement on the exchange, the bullet *Sweeps* and the bullet *Heights*", and the contract (line 698) uses the same three names; the unit has exactly these parts.
- **C03 of both passes (`*Needs:*` of 2.10 and 3.14): repaired.** Line 334: "*Needs:* §§2.6, 2.8 and 2.9." Line 505: "ArithmeticTensorProductFormulaPartII §§5.1, 5.3, 6.1, 6.2 and 6.3." Each added section opened at the open head and found to state what is used (citation table).
- **Pass a C04 (a normed-ring statement applied to a field with an absolute value): repaired.** Line 138 names `WithAbs.normedField` and `WithAbs.norm_eq_apply_ofAbs`; both exist at the pin (`Mathlib/Analysis/Normed/Field/WithAbs.lean`, `Mathlib/Analysis/Normed/Ring/WithAbs.lean`), the second by `rfl`, and both are on the `*Needs:*` line and in the Mathlib contract.
- **Pass a C05 (Seppäläinen's Lemma 2.3 cited beyond its hypotheses): repaired.** The unit, its Lean docstring and the route of 2.8 cite the lemma "for ratios in (0, 1)". Sep09 line 555: the lemma takes 0 < r < p < 1, with ratios q/(1 − r), 1 − r and q.
- **Pass a N01 ("the discrete output theorem"): repaired.** The unit says "the output property of a geometric queue".
- **Pass b C02 ("compared with 2.8", "compared with 1.3"): repaired.** The Boundaries (line 639) describe the two sections without sending the reader to a comparison; SubspaceTheorem §9.2 on main has the row bound `v (det A) ≤ ∏_i max_j v (A i j)` for nonarchimedean `v`, and KPZUniversalityClassDictionary §3.2 is "Last passage values".
- **Pass b N02 (ids of the planned Parts IV and V): repaired.** Line 610: "an id written Part IV §n or Part V §n is one of the family's numbering of those planned roadmaps".
- **Pass a N02 (two `*Needs:*` lines name a layer and "its last section"): not edited, settled.** The reason given (the exact ids resolve only once the units are applied to the suppliers) holds: the routes, the Dependencies paragraphs and the contracts carry the ids §1.5, §1.8 and §3.5, so nothing is lost meanwhile.
- **Pass a C01 = pass b N01 (PadicFunctionalAnalysis §1.5 added twice): not edited, settled.** The id is the next free one on main. It stays one remark, N01 below.

## C01 — Three sentences speak of Parts II, IV and V of the family as roadmaps that state and own things, and none of the three has a text

A reader of the Summary takes "the activation inequality that ActivationOfProjectedProductsPartII states" (line 3) as a statement that can be opened, and the Boundaries give "banks, beacons, the radar and everything after the hydro theorem" to "ActivationOfProjectedProductsPartIV and ActivationOfProjectedProductsPartV" (line 637); item 1 of 3.17 speaks of "the inequality that defines a bank in ActivationOfProjectedProductsPartIV" (line 582). On the board each of the three is a filed text and a triage, with no design and no README; they are not on main, not among the open roadmaps and not in the merge order. The other places already say "planned" (lines 13, 46, 610, and the Downstream consumers). Write "the planned" before the three names in lines 3, 582 and 637, as line 610 does; no statement changes.

## C02 — The contract for CompactOperators §1.8 names a use that the route of 1.3(b) no longer makes and omits one that it makes

The contract (line 694) says the bound is used "with a_i = exp(p_i) and b_j = exp(−q_j), and with a = b = 1". The route (line 138) takes |det A| = 1 from Tau Ceti `Matrix.abv_det_eq_one_of_mul_eq_one`, not from the case a = b = 1, and applies the weighted bound a second time, to C⁻¹ with a_i = exp(q_i) and b_j = exp(−p_j), for Σp ≤ Σq. I recomputed both: |C_ij| ≤ exp(p_i − q_j) gives |det C| ≤ exp(Σp − Σq), and |C⁻¹_ij| ≤ exp(q_i − p_j) gives 1 = |det C⁻¹| ≤ exp(Σq − Σp). Replace "and with a = b = 1" by "and, for C⁻¹, with a_i = exp(q_i) and b_j = exp(−p_j)".

## C03 — Assets are attributed to PressureLawsAndTaggedPacketsPartII §3.10 over "a commutative K-algebra" for any price, where that section defines them over the target field at the price of a state

The Conventions (line 40) and 3.13 (line 439) take assets "of PressureLawsAndTaggedPacketsPartII §3.10" with values in a commutative K-algebra, for the field K and the price P of 3.13, which are arbitrary. At its open head §3.10 reads: "For a commutative L-algebra A, an asset at i is a device on the sites of S with values in A …, taken up to the equivalence ≡ for P_i", for the price P_i of a state of an inner datum σ : K → L. So the section defines the case that 3.16 uses (the field L, the price of a state), not the general one that 3.13(c) is proved in; and the sentence "For A = L^α these are the ledgers of that section" (line 439) uses L and α, which 3.13 does not introduce. Nothing is unsupported: line 40 gives the whole definition (classes for ≡, the order ≤, sum, coin, run) in terms of ArithmeticTensorProductFormulaPartII §6.2, which holds for every price. Say in line 40 "defined as in PressureLawsAndTaggedPacketsPartII §3.10, with any price P at a width for a field K in place of the price of a state and its field L", and in line 439 "For K = L, P the price of a state and A = L^α".

## C04 — The Conventions let the sets of labels lie in any universe, and the engines this roadmap consumes are defined for labels in the lowest one

Line 48 says "Sets of labels, index sets of trials and of registers, and the linear orders of spins may lie in any universe; the library takes them in the lowest one, which changes nothing in the statements." For registers, trials and spins this is the roadmap's own choice, and `Suggested.lean` follows it (`I : Type u`, `O₁ O₂ : Type*`). For labels it is not: an engine is an object of PressureLawsAndTaggedPacketsPartII §1.5, whose Conventions say "Sets of labels, legs, row names and words lie in the lowest universe" (line 38 at its open head; PressureLawsAndTaggedPacketsPartIII says the same), so "for every finite nonempty α" in blank and earn of 3.15 ranges over the labels of that universe, and a hydro engine cannot be asked about any other. Drop "Sets of labels" from the sentence, or add "sets of labels and row names lie in the lowest universe, as in PressureLawsAndTaggedPacketsPartII".

## N01 — PadicFunctionalAnalysis §1.5 is added twice: the second to merge renumbers its addition and its citations

The open pull request of ArithmeticTensorProductFormulaPartIII, earlier in the merge order, adds "### 1.5 Descent of max-norm distances" to the same layer (the case c ≡ 1, for a linear span, of the second sentence of this package's unit; it does not state the attainment with weights that 1.3(a) uses). The description "distances for weighted max-norms" beside each citation (lines 137, 202, 612, 623, 690) identifies the unit meanwhile.

## N02 — The unit for CompactOperators would read more clearly if it said that it is the bound §1.1 asks for

§1.1 of that roadmap on main ends "give the two-sided bound used in §4.4" and states none; the unit states one and links itself to §1.1 only through the row and column cases. One clause, "the two-sided bound that §1.1 asks for", would tell a reader of the supplier that the two belong together.

## N03 — 3.13 states a clause that it says belongs to another roadmap inside a section of six clauses

3.13(f) carries the sentence saying that it belongs to the subject of ArithmeticTensorProductFormulaPartII Layer 5 (line 455), and the Scope repeats it (line 621). A section of its own would make it easier to move later; as it stands it is readable and correctly attributed.

## Verified sound

Counts: 18 Lean declarations of `Suggested.lean` read (3 theorems, 15 definitions and structures) and the 2 of the Lean unit; 18 sections read whole (1.1–1.5, 2.6–2.12, 2.18, 3.13–3.17), with the Summary, Conventions, Scope and contracts; 3 supplier units; 17 source locators verified in the texts; 33 Checks, 4 witnesses of the Conventions and the 7 Checks of the units recomputed; 30 supplier citations opened (table); 7 pinned declarations reopened.

**Adversarial pass, Lean declarations.**

| Declaration | Section, context | Instances tried | Values on each side | Result |
| --- | --- | --- | --- | --- |
| `IsBoundedAtDepth` | Pivot; `K` a field, `v : AbsoluteValue K ℝ` explicit | x = (−1, 1), p = (0, 2 log 2) | \|−1\| ≤ e^(0 − t) and 1 ≤ e^(2 log 2 − t): depth 0 | README 1.3 |
| `Spin` | Pivot; `Fintype ι`, `DecidableEq ι`, `LinearOrder O` in its own signature | A = [[1, 1], [0, 1]], B = [[1, −1], [0, 1]] | AB = 1; entries 0, ±1 of absolute value ≤ 1 | README 1.3 |
| `Spin.Leads` | as `Spin` | the spin above, wt(0) < wt(1) | at 1: x_1 = 1, x_0 + x_1 = 0, so x = (−1, 1); at 0: x_0 + x_1 = 1 | README 1.3 |
| `Spin.IsPivotStep` | as `Spin` | p = (0, 2 log 2); p = (2 log 2, 0); p = (log 2, log 2) | q = (2 log 2, 0) with C = [[0, −1], [1, 1]], det C = 1; q = p; q = p | q is determined by p; README 1.3 |
| `Spin.IsStable` | as `Spin` | u = {x : Σx = 2 log 2} | the three steps above stay in u | README 1.3 |
| `exists_le_of_two_spins` | `IsNonarchimedean v`, closedness, midpoints, `p ∈ u`, both stabilities, `o` explicit | ι = {o}; the chain of (d) | ι = {o}: \|B(o, o)\| ≤ 1 forces e ≥ 0, r = p. In general e_i leads at o with depth r_i, so r_i ≤ r_o and r_o ≥ Σp/#ι; column o of the step for t is column o of B_t, so e^(−e) ≤ \|B_t(j, o)\| ≤ e^(r_j − r_o) | true; README 1.3(d) |
| `register`, `registerMult` | Loss; `Fintype I`, `Fintype σ` | I = {0, 1}, D = 2; D = 3, m = (1, 2); I = ∅ | (2, 0), (1, 1), (0, 2) with 1, 2, 1; 3!/(1!·2!) = 3; D = 0, one member, mult 1 | README 1.2 |
| `eventually_exp_neg_le_registerMult` | `CharZero K`, `IsNonarchimedean v`, `0 ≤ k`, `0 < ε` explicit; `I` inside the eventuality | I = ∅; some M(s) < 0; k = 0; 𝔽_p(T); p = 3, t = 2 | I = ∅: 1 ≥ e^0. M(s) < 0, I ≠ ∅: no D. k = 0: w(n) = 1. 𝔽_p(T), m = (1, p − 1): mult = p = 0 (excluded by `CharZero`). 3-adic: w(3) = 3^(−1/2), and −t·log w = log 3·(defect(1) + defect(2) − defect(3)) = log 3·(1/2 + 1 − 1/2) | true; the threshold depends on K, v, k, M, ε only, as in README 1.5(b) |
| `Route` | Storm | two nodes in one column; the route of the Check of 2.7 | i = i′ and k′ ≤ k or k ≤ k′ force equality; nodes (0, 0), (1, 1), mark (1, 0) satisfy the four fields | README 2.6 |
| `Packs`, `bonus` | none | l = m = 1, n = 2, x = (1, 2), y = 3 and y = 1; n = 0 | 3 and 1 = min(Σx, y); 0. The set of a is bounded by Σx and contains 0 | README 2.6 |
| `Patch`, `Patch.win` | none | the scalar chunk | win(z) = min(Σ_j z(x_0j), z(y_00)) | README 2.10 |
| `geomRatio`, `iidMass` | `Fintype I` | a = 1, 3, −1; ρ = (1/2, 1/2, 1/4) at (2, 0, 1) and (3, 1, 0) | 1/2, 3/4, 0; 3/256 and 3/256 | Conventions |
| `StormCondition` | none | q = 1/10, a = 10, b = 1 | C = 11, D = 11/13, U = 120; ρ(C)ρ(b) = 11/24 = ρ(D); ρ(C)ρ(U) = 10/11 = ρ(a) | README 2.10 |
| `storm_estimate` | `0 ≤ A i`, `StormCondition` explicit; `HasSum` for the mean | the final arithmetic | (1 + q)c₀ − (1 − q)d₀ ≤ 2q·c₀(2 + q)/(1 + 2q) ≤ 8qla; nU ≤ q·l·(1 + C) ≤ 2qla; (C + 1)/q ≤ 2a/q ≤ 2qla as q²l ≥ 1; (D + 1)/q ≤ 2qla; total 14qla ≤ 20qla | true; README 2.10(b) |
| unit: `geometricExchange` | `DecidableEq ι` | (2, 0, 1); (0, 5, 0) with ρ_i = ρ_k = 0 | (3, 1, 0); fixed | the unit's definition |
| unit: `geometricExchange_involutive_map_pi` | `p : ι → unitInterval`, `p l ≠ 0`, distinctness, the rate condition | `geometricMeasure` at the pin: `p ≠ 0` gives the mass (1 − p)^n·p, `p = 0` the point mass at 0 | with ρ = 1 − p the hypothesis is ρ_k = ρ_iρ_j; z_i + z_k and z_j + z_k are kept, the new minimum is z_k | true; `p l ≠ 0` is needed for the stated masses |

**Adversarial pass, README targets.**

| Target | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| 1.1(a)–(d) | ℤ/4, p = 1 + 2x; zero weight on {x, y}; a strict-only variant | p² = 1 + 4x + 4x² = 1; x + y leads with neither; the variant would need coefficient 1 at xy in (x + y)², where it is 2 | true; (d) needs only that x < y gives x + z < y + z |
| 1.2(a)–(d) | I = ∅, {o}, {0, 1}, D = 2 | C(0, 0) = 1, C(0, 1) = 0; expanding twice: X_0 ↦ X_0 + X_1 ↦ X_0; folding twice: X_1 ↦ X_0 − X_1 ↦ X_1; folding entries at X_0²: 1, 1, 1; expanding: 1, 2, 1 | true |
| 1.3(a)–(d) | first table; the reverse bound and the two determinant bounds (C02) | \|z_i\| ≤ e^(q_i − t) at the index of least wt; \|det C\| ≤ e^(Σp − Σq) and 1 ≤ e^(Σq − Σp); truncation at t = max p gives q_i ≤ max p | true |
| 1.4 | I = {o}; the spin (entry_t, entry_t, w∘expo) | row pure_o of the folding entries: all 1 (evaluation X_(j,s) ↦ [j = o]); column pure_o of the expanding entries: mult; I = {o}: e ≥ 0, q = p | true |
| 1.5(a), (b) | p = 2: j = 4, 7; p = 3: j = 9 | 4 − 3 = 1; 7 − 4 = 3; 9/2 − 4 = 1/2; induction step ε⌊j/p⌋ + 1 ≤ εj/2 + 1 < εj when j > 2/ε | true |
| 2.6(a), (b) | scalar chunk; n = 0 | min(Σx, y); 0 | true |
| 2.7(a)–(c) | the chunk (2, 2, 1), route with nodes (0, 0), (1, 1), mark (1, 0); the empty route | det = X_(y_00)X_(x_10)X_(y_11) − X_(y_10)X_(x_10)X_(y_01), weights 0 + 1 + 10 = 11 and 0 + 1 + 100 = 101; levels s·(#N_r − marks) + (2s + e)·marks = s·\|path\| + e·marks; ok(0, 1) | true |
| 2.8(a)–(d) | a = 1; the exchange at (2, 0, 1); l = m = 1 for both sweeps | mean 1, variance 2(a + 1)² − 3a − a² − 2 = a(a + 1) = 2; 3/256 = 3/256, and 1/64 ≠ 1/128 without the rate condition; rain: P − z(v) + min(z(v), z(b)); drain: P − max(z(v), z(h)) − z(b) | true |
| 2.9 | l = m = n = 1, x = y = 1 | before ≡ 0, after(1, 1) = −1; 1 ≤ 1 + 1 | true (the general case was tested numerically in round 1) |
| 2.10(a), (b) | first table; the heights of the two sweeps | after(0, i) = before(m, i); −after(n, l) = drains + exit − drops; 1 + C + b ≤ (1 + 2q)(a + b) because qa ≥ 1 | true |
| 2.11(a), (b) | A(x) = 1, A(y) = 20 and 2; the scalar case of Wet | 105/121 ≥ 6/7; 3/8 ≥ 0; (2M + 1)/(A(y) + 1) ≤ 8q + q ≤ 20q | true |
| 2.12(a)–(d) | one index of mass 1/2; I = {0, 1}, a = 1, k = 1, d = 3; t = ∅ | f(5)/2 on both sides; ρ ≤ (d − j)/(#I + d − j − 1) ⇔ a(#I − 1) ≤ d − j; 1/2 ≤ 3/4; N = 0 | true |
| 2.18 | l = m = n = 1, q = 1/100: R = (4, 100), t = 25; R = (100, 100), t = 1; n = 0; l = 0 with n ≥ 1 | wet, t·payoff = 80 ≤ 250000/2601 ≈ 96.12; not wet (100 > 4), and 80 > 10000/201 ≈ 49.75; payoff 0; not wet | the definitions exclude the variant without 4q; homogeneous in R |
| 3.13(a)–(f) | the chain of (e); (f) against the sector price of the supplier, a supremum over flat trials | reg(q) ≤ gbill(Σ_n x·t(mon n), q) ≤ gbill(t(mon), p) ≤ reg(p); for a score, trials with equal histograms are flat, so (f) gives equality of the two suprema, which (d) needs | consistent with 1.4 and with ArithmeticTensorProductFormulaPartII §§5.1, 5.2(d) |
| 3.14(a)–(f) | (a) with n = N + 1; (d); the two signs of η; a fleet with no entries | unfolded value = value/n ≤ x against n·P^sec > n·x; constant score β·ΣD + #I(b − e) against #I·x + θ at θ = #I(b − e); D(s) < #I·M(s) and D(s) > #I·T·R(s) + #I ≥ #I·T·R(s) + N; e ≥ 0 from mult(pure_o) = 1 | consistent with 2.12(d), 3.13(e), (f) |
| 3.15(a), (b) | E = 0, D = (1, 2); the empty window; small n | Λ((1, 2)) = 1/2, limit a/2; ∅ by the cuts (x, −1), (−x, −1); for a > A_n the integrand is positive near 0 and the bill infinite, which the limit does not see | true |
| 3.16 | the estimate with η = 1/T; the reduction of earn | upper shift needs δ ≥ o(1); lower shift needs mass − R ≥ δ + 1/T + o(1), from δ < (mass − R)/3 and 1/T ≤ δ; T·payoff(R, q, h/T) = payoff(R, q, h); 2δ < e + Σa·mass + payoff gives gross > fee − e; Burn/Hot.lean (`gross_lower`, `hydro`) takes the same δ, M and η | consistent with 3.14(f), 3.15(b), 1.5(b) |
| 3.17 | the seven differences against OAI26TSF | Definition 8.44 and Theorem 8.45 assign a cost with rules (p. 204); the Wishart estimate has h(lJA − E tr((XX* − Y*Y)₊)) and, for l = m = 1, hM(1 − M/B); 8.51 a maximum, 8.52 a limit, 8.53 rotations | as described |

**Supplier units.** PadicFunctionalAnalysis §1.5: the elimination step c_i\|x_i − λ(y_i − z_i)\| ≤ max(‖x‖_c, c_k\|x_k\|) = ‖x‖_c, with F-points mapped by the same formula; Checks: 1, 2, 2 over ℚ with the trivial value; x₀ = √2/(1 + √2) = 2 − √2 over ℝ. Main ends its Layer 1 at §1.4; the unit has the form of §1.4 (a heading, "Target:", an inline `*Needs:*`). CompactOperators §1.8: each Leibniz term has norm at most ∏ a_(π i)·b_i = ∏ a_i·b_i; [[1, 1], [p, 2p]] has determinant p of norm 1/p = ∏ a_i·b_i, also for p = 2; σ^max(t, 0) ≤ σ^t for 0 < σ < 1; main ends at §1.7 and §1.1 states no two-sided bound (N02). QueueingNetworksAndReversibility §3.5: main ends at §3.4; the three Checks recomputed; the Lean declarations carry fully qualified names and no command. No pinned declaration and no roadmap on main states any of the three (Tau Ceti `Matrix.abv_det_le_prod_of_le` and `Matrix.abv_det_le_prod_of_le'` are the one-sided forms). None of the supplier `Suggested.lean` files of PadicFunctionalAnalysis and CompactOperators states the lemmas of its Layer 1, so no declaration is owed for those two units. No hidden text, HTML comment or gap wording in the units or the README.

**Supplier citations.**

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.3 | PadicFunctionalAnalysis Layer 1, its last section (§1.5 in the route) | unit of this package; main ends at §1.4 | yes: attainment on affine subspaces, any nonarchimedean valued field, positive weights | N01 |
| 1.3 | CompactOperators Layer 1, its last section (§1.8 in the route) | unit of this package; main ends at §1.7 | yes, for K through `WithAbs.normedField` | C02 |
| 2.8 | QueueingNetworksAndReversibility Layer 3, its last section (§3.5 in the route) | unit of this package; main ends at §3.4 | yes: the exchange, *Sweeps*, *Heights* | |
| 2.12 | StochasticOrders §2.1 | main | yes: the test by bounded monotone functions | second route of (a) only |
| 2.12 | StochasticOrders §2.3 | main | yes: products and increasing functions of independent variables | second route of (a) only |
| 3.13 | ArithmeticTensorProductFormulaPartII §3.2 | open head | yes: (b), prices at a width for a nonarchimedean absolute value | |
| 3.13 | ArithmeticTensorProductFormulaPartII §5.1 | open head | yes: histograms, scores, trials, the sector price over flat trials | |
| 3.13 | ArithmeticTensorProductFormulaPartII §5.2 | open head | yes: the two rules of (d) | |
| 3.13 | ArithmeticTensorProductFormulaPartII §6.1 | open head | yes: pairs, books, devices, taps, bundles | |
| 3.13 | ArithmeticTensorProductFormulaPartII §6.2 | open head | yes: bills, ≤, ≡, stocks | |
| 3.13 | ArithmeticTensorProductFormulaPartII §6.3 | open head | yes: the finite-sum rule of (a), the tap rules (c), the bundle rules (d) | |
| 3.13 | PressureLawsAndTaggedPacketsPartII §3.10 | open head | yes for the price of a state; the general price is by the same words | C03 |
| 3.14 | ArithmeticTensorProductFormulaPartII §5.1 | open head | yes | |
| 3.14 | ArithmeticTensorProductFormulaPartII §5.3 | open head | yes: (e), with the n-th power | |
| 3.14 | ArithmeticTensorProductFormulaPartII §6.1 | open head | yes: taps and products for gross | |
| 3.14 | ArithmeticTensorProductFormulaPartII §6.2 | open head | yes: bills | |
| 3.14 | ArithmeticTensorProductFormulaPartII §6.3 | open head | yes: (b) stocks, (c) taps | |
| 3.15 | PressureLawsAndTaggedPackets §1.1 | open head | yes: frames, M_F, site_F, cells and the admissible cut | |
| 3.15 | PressureLawsAndTaggedPackets §1.2 | open head | yes: Λ as an image of Gaussian times Lebesgue, Λ({⟨x, ·⟩ > c}) = 1/c | |
| 3.15 | PressureLawsAndTaggedPacketsPartII §1.1 | open head | yes: sites and core | |
| 3.15 | PressureLawsAndTaggedPacketsPartII §1.2 | open head | yes: configurations as multisets of records and sensors | |
| 3.15 | PressureLawsAndTaggedPacketsPartII §1.5 | open head | yes: splits (a book with a lower pair of smaller score), extras, tapes, used, engines, tapBill | |
| 3.15 | PressureLawsAndTaggedPacketsPartIII §1.2 | open head | yes: (a), a window is a cell in the slab of a band | |
| 3.15 | PressureLawsAndTaggedPacketsPartIII §1.3 | open head | yes: the row names, an infinite set | |
| 3.15 | ArithmeticTensorProductFormulaPartII §6.1 | open head | yes: a book is a row pair with pairs of strictly lower score | |
| 3.16 | PressureLawsAndTaggedPacketsPartII §1.5 | open head | yes | |
| 3.16 | PressureLawsAndTaggedPacketsPartII §2.6 | open head | yes: states (t a positive integer), representatives, modes | |
| 3.16 | PressureLawsAndTaggedPacketsPartII §3.10 | open head | yes: fin(v), "the inner data of charge 1 whose absolute value is the norm of L are exactly the data fin(v)", (a) for every set R with the value at the empty tape, the board limit in its route | |
| 3.16 | PressureLawsAndTaggedPacketsPartIII §1.3 | open head | yes | |
| 3.16 | ArithmeticTensorProductFormulaPartII §§6.1, 6.2 and 6.7 | open head | yes: billed pairs and thermal values in 6.7 | |

Compared or named only, each opened: GroebnerGeometry §1.9, KPZUniversalityClassDictionary §3.2, SubspaceTheorem §9.2, CompactOperators §§1.1 and 4.4 (main); PressureLawsAndTaggedPackets §2.1 and ArithmeticTensorProductFormulaPartX §2.5 (open heads, in the chain of the consumers; the second stands later in the merge order and is no supplier).

**Pinned declarations reopened.** Mathlib `ProbabilityTheory.geometricMeasure` (on `unitInterval`, point mass at 0 for p = 0), `WithAbs.normedField`, `WithAbs.norm_eq_apply_ofAbs`; Tau Ceti `Matrix.abv_det_le_prod_of_le`, `Matrix.abv_det_le_prod_of_le'`, `Matrix.abv_det_le_one_of_isNonarchimedean`, `Matrix.abv_det_eq_one_of_mul_eq_one` (with `Nontrivial R`), all in `TauCeti/LinearAlgebra/Matrix/AbsoluteValue.lean`. The elaborated signatures of the 18 declarations were set beside the README statements: no binder is lost.

**Headline theorems and padding.** Headlines: the hydro theorem 3.16 and the yield estimate 3.14(f) (not statable, each named in the module docstring with the carriers it lacks), averaging under two spins 1.3(d), the multinomial loss 1.5(b), the storm estimate 2.10(b) (stated). No declaration follows by one tactic or one library lemma, restates a definition as a theorem or mirrors a Check. No `set_option`, no `lemma`, no sorry'd data.

**Policy.** The pull request changes the package folder only (README, `Suggested.lean`, `metadata.toml`, `sources.toml`, `additions.json`, three units and one Lean unit, two reports). No pull-request number, process word or machine path in the README, the Lean file or the units.

**Dependency check.**

```
depcheck: 107 roadmaps, 494 edges, 0 problem(s)
```

**Section check.**

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorProductFormulaPartII (#7877 at 9ef0e35); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (#8415 at bc161b8)
sections: 0 finding(s) against 17979b3269ea (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Ownership against open work.** Chunks, fleets, Wet and payoffs: no roadmap on main or open head states them; the only other text is the filed text of Part II. Weighted max-norms: only the c ≡ 1 descent of ArithmeticTensorProductFormulaPartIII (N01). The weighted determinant bound and the exchange of geometric variables: none. No declaration of `Suggested.lean` has the fully qualified name of a declaration of another roadmap (the same-name lead for `IsStable` is `Spin.IsStable` in this roadmap's namespace).

**Filed text, section by section.** The opening paragraphs and §§1–17 of board issue 41537 were set beside the Summary, the Conventions and 1.1–3.17. The statements (a)–(f) of every section, the statuses (T1, T2, definitions, "proved in the collection's Lean development") and the three additions are carried as filed; 1.1(d), 3.16(b) and the Checks are additions beside them. The paragraph "Owned elsewhere and not restated: Part II §14(d)" and the `Needs` of §§7, 11 and 15 are carried as corrected by the repair of F01 of round 1 (the definitions stated in 2.18, with the filed content); the repair report's rows say so, and the correction answers that finding. The end goal of "Why it matters for the library" is in the Summary, in the README's words.

Filed text: 18 sections compared; departures: none

## Not verifiable

- The routes of 3.13, 3.14 and 3.16 (status T2) beyond their statements and their arithmetic: of the library only Burn/Hot.lean was readable this round, which bears out the estimate of 3.16 (`Cage.gross_lower`) and the reduction of earn (`hydro`); Gas/Cylinder.lean, Gas/Winder.lean, Burn/Board.lean, Burn/Vent.lean and Aero/Rise.lean were not read.
- 2.18 against Apex/Shape.lean: not reopened this round; it was compared with the filed text of Part II, and the repair report records the comparison with the library.
- No Lean was run in this pass; that the file and the Lean unit elaborate rests on the repair report.

## Source issues

- none

## For the human reviewers

- Licence: `Spin`, `Spin.Leads`, `Route`, `Packs`, `bonus`, `Patch`, `Patch.win` in `Suggested.lean` keep the names, fields and statements of openai/math, `lean/OAI/NumberTheory/EllipticRank/Apex/Pivot.lean`, `Burke/Route.lean`, `Burke/Storm.lean` (Apache-2.0; the files carry no copyright line).
- Licence: the unit for QueueingNetworksAndReversibility cites lecture notes from their author's university page (Sep09, version of 2009), not a refereed publication, for the exchange lemma it also proves.
- Not tested: of OAI26lib, the source with the largest share of the locators, only Burn/Hot.lean could be read this round; the wording of the other sections against its files rests on round 1.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "373a5384c1a0e99026ab2c20fba391b064cbc454", "job": "RT-ActivationOfProjectedProductsPartIII~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-l"} -->
