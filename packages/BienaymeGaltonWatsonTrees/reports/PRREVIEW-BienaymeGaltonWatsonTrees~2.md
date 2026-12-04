# Review of BienaymeGaltonWatsonTrees (pull request #3511 at e6aaaa1)

**Verdict:** accepted

**Summary.** Accepted: no statement was found false, unsupported or unowned, and both findings of the previous review are repaired (the span condition of 4.2 now quantifies over `ℕ`, and 1.2 bridges to the labelled plane trees of WellQuasiOrdersAndKruskal, which owns the nested induction principle). There is one small correction (the description still calls BranchingProcessesAndRandomGraphs an open pull request) and three format notes, none blocking. Left to the human reviewers: which plane-tree carrier the library keeps, the stated reuse from the author's own Apache-2.0 library, and Pitman's notes, which could not be read.

## C01 — The description presents BranchingProcessesAndRandomGraphs as an open pull request, but it is on main

Under "Suppliers and boundaries" the description says "BranchingProcessesAndRandomGraphs (open PR #3302). Mathematical dependency on #3302 … The citations will follow #3302 if its items are renumbered before it merges." That roadmap is now on main, with 1.1 (`natCast_mul_measure_firstHit_eq`) and 1.2 (`totalProgeny`, `IsGaltonWatson.natCast_mul_measure_totalProgeny_eq`) numbered and named as 3.5 and the supplier contracts cite them, so a reader is told of a pending dependency that no longer exists. The paragraph would read: "BranchingProcessesAndRandomGraphs (on main): §3.5 uses its hitting-time identity (1.1) and total-progeny formula (1.2) and derives their tree and forest forms through the Łukasiewicz coding." The only supplier still open is WellQuasiOrdersAndKruskal.

## N01 — Four sentences describe the state of the repository or how the text was prepared

"which is not on `main`" (How to read the build, line 63; 1.2, line 187; the supplier contract of WellQuasiOrdersAndKruskal, line 1384) becomes false when that roadmap merges, and "Each declaration name of `Suggested.lean` was searched for …" (Prior work, line 1428) narrates a step of preparation. A timeless form: "its statement uses the `PlaneTree α` of WellQuasiOrdersAndKruskal, which `Suggested.lean` does not import, so its Lean form is given here".

## N02 — `Suggested.lean` still imports two other roadmaps' modules

Lines 4–5 import `TauCetiRoadmap.PopulationDynamics.Suggested` and `TauCetiRoadmap.RungeKuttaOrderTheoryAndBSeries.Suggested`; the house rule allows `import Mathlib` and `TauCeti.*` modules only. Unchanged since the previous review; the alternatives are as given there (restate the five definitions used with their bodies, as BranchingProcessesAndRandomGraphs does, or name the affected statements in the docstring).

## N03 — `PlaneTree.exists_equiv_planeTreeUnit` is in code font but declared nowhere

The README says so itself (line 61) and gives the Lean form in 1.2; writing the name in prose ("the equivalence with `PlaneTree Unit`, whose Lean form is below") would keep code font for declared names only.

## Verified sound

Earlier findings. R01 (span condition over `ℕ∞`): repaired; the statement now reads `∀ᶠ j : ℕ in atTop, …`, and its elaborated type is `∀ᶠ (j : ℕ) in Filter.atTop, (bgwLaw ν) {T | T.vertexCount = ↑(offspringSpan ν) * ↑j + 1} ≠ 0`. R02 (two owners of nested-list plane trees): repaired; 1.2 states `e : PlaneTree ≃ PlaneTree Unit` with `e (node ts) = node () (ts.map e)` and equal sizes, and "Scope and ownership" gives the labelled trees and "the general nested induction principle" to WellQuasiOrdersAndKruskal 1.1 (resolved at its open head: Conventions and 1.1). C01–C05 and N02: repaired (`borelSpace` is an instance by `infer_instance` and marked as a check; FreeProbability moved from the suppliers to the scope paragraph; `hn` dropped from 4.4; the description lists four imports; the Lyons–Peres reference names the version of 19 August 2026, in which (12.1)–(12.2) are on p. 415). N01 (imports): not changed, see N02.

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 trees, addresses | `node [node [leaf], leaf]`, evaluated in Lean | degrees `[2,1,0,0]`; vertices `[[],[1],[1,1],[2]]`; size 4, height 2; `degreeAt [3] = 0`; `fringe? [3] = none` | agrees with Checks | none |
| 1.1 grafting | `graft leaf [] t`, `graft (node [leaf]) [] t`, graft at leaf `[2]`, `|t| = |s| = 4` | sizes `4`, `4` (not `2 + 4 − 1`), `7 = 4 + 4 − 1` | size formula needs a leaf, as stated | none |
| 1.2 bridge to `PlaneTree Unit` | `node [leaf, node [leaf]]` and its mirror | images differ; size 4 both sides; counts `1,1,2,5,14,42` read in the supplier's Conventions | true; supplier 1.1 states size and nested induction | none |
| 1.3 locally finite trees | constant `1`; ray; `child 0` | `d [2] = 1 > d [] `: not canonical; ray canonical; `d [0] = 0` forces `d (0 :: u) = 0`: `child 0` is `leaf` | true; AD (8) p. 5, N p. 203, J (6.5) p. 17 read | none |
| 1.4 topology | two pairs of trees; `BorelSpace` | distances `2^0 = 1` and `½`; instance found by search, `PolishSpace` not | AD Lemma 2.1 and convergence criterion p. 5, J Lemma 6.2 p. 19 read | none |
| 2.1 forest codes | `[2,1,0,1,0]`; `[1,0,1,0]`; `[0,2,0,1]` | paths `…`; `0,0,−1,−1,−2` (forest, `r = 2`); `0,−1,0,−1,−1` | true; LG Prop. 1.1 p. 249 read | none |
| 2.2 height function | tree above; forest `[node [leaf, leaf], leaf]` | heights `[0,1,2,1]`; forest heights `[0,1,1,0]`, degrees `[2,0,0,0]` | LG Prop. 1.2 p. 250 read: counts `j < n` with `x_j = inf_{[j,n]}`; same statement | none |
| 2.3 contour | tree above and mirror, evaluated in Lean | contour `[0,1,2,1,0,1,0]`, addresses `[[],[1],[1,1],[1],[],[2],[]]`; mirror contour reversed, heights `[0,1,1,2]`; `⅓` vs `½`, bound `4/6` | true; LG p. 249 read; bound re-derived: `|2i − nH_i| ≤ n(height + 2)` | none |
| 2.3 consecutive visits | `H_{i+1} = H_i + 1`; `H_{i+1} ≤ H_i` | range of `C` is `{H_i, H_i + 1}`; lowest value `H_{i+1} − 1`, so equality in the bound | true | none |
| 2.4 cycle lemma | `[1,0,1,0]`, `r = 2` | rotations `0, 2` code a forest; `1, 3` reach `−2` at time 3: 2 indices | true; J Lemma 14.3 p. 62 read | none |
| 2.5 Vervaat | `[0,2,0,1]`, `[0,1]`, `[1,0]`, evaluated in Lean | indices `1, 1, 2`; `[0,2,0,1].rotate 1 = [2,0,1,0]`; `n = 0`: both sides of the bijection empty | true; J Thm 14.5 and Cor. 14.4 p. 63 read | none |
| 2.6 enumeration | `r = 2, n = 3`; `r = n`; `1 ≤ r ≤ n` | `3·2 = 2·C(3,2)`; `C(n−1,n−1) = 1`; `2n − r − 1 ≥ n − 1`, no truncation | true; J Remark 2.2 p. 5 read; P (6.19) not read | none |
| 3.1 construction | `h = 0`; `½δ_0 + ½δ_2`, `h = 1`; `δ_2` | empty product `1` and `truncate 0 = leaf`; cherry `½`; `prune` of constant 2 is the binary tree | AD (10) p. 6 read (stated for `h ≥ 1`); N pp. 202–203, LG Prop. 1.3 p. 251 read | none |
| 3.2 branching, uniqueness | `k = 0`; `ν{k} = 0`; coupled subtrees | both sides Dirac on the empty family; conditioning excluded; cylinder `0` vs `⅛` | AD Def. 2.2 p. 6, N Proposition p. 202 (also the generation form) read | none |
| 3.3 bridge | `¼δ_0 + ¼δ_1 + ½δ_2` | `2q² − 3q + 1 = 0`, `q = ½` | true; AD Lemma 2.3 p. 6 read | none |
| 3.4 Łukasiewicz walk | cherry, binary law; `[0,2,0]` | `⅛` both sides; `0` both sides | LG Prop. 1.4 p. 251, Prop. 1.5 p. 252, Cor. 1.6 p. 253, AD (11) p. 6 read | none |
| 3.5 Dwass, Kemperman | `(¼,¼,½)`, `n = 3`; `r = n = 2`; `n = 0` | trees `1/64 + 2/64 = 3/64`, `ν^{*3}{2} = 6/64 + 3/64 = 9/64`; `2ν{0}²` both; `0 ≠ 1` | true; AD Lemma 3.22 p. 24, JF (4.12) p. 15, J Thm 14.5 read; supplier 1.1, 1.2 resolved on main | C01 |
| 4.1 equivalent weights | `Z ∈ {0, ∞}`; a weight `∞`; `n = 0` | `⊤ • 0 = 0` and `0 •` both sides; `Z = ∞` both; empty sum both | true | none |
| 4.2 span condition | `δ_0`; `½δ_0 + ½δ_1`; `δ_1`; elaborated type | span junk `0`, `n ≡ 1 [MOD 0]` iff `n = 1`, `P = 1`; `2^(−n) > 0`; all `0`; binder `j : ℕ` | true; J Cor. 14.6 p. 64, AD (35) p. 23 read | none |
| 4.2 Vervaat representation | binder parse, `x ≡ 1` on `Fin 3` | `∑ i, x i + 1 = 4` by `rfl`: the sum, then `+ 1` | as intended | none |
| 4.3 tilting | `1/k!`; `w ≡ 1`; `(k+1)^(−2)`, `t = 1`; `w_0 = w_1 = 1`; `w = 0` | `Ψ = t`, `τ = 1`; `τ = ½`; mean `∞`; `Ψ = t/(1+t) < 1`; `0/0 = 0` both sides of the tilt bridge | J (3.5)–(3.12), Lemma 3.1, Lemmas 4.1–4.2, Thm 7.1 read: `τ ∈ [0, ρ]` unique, `0 < Φ(τ) < ∞` | none |
| 4.4 geometric | `n = 3`; Poisson(1) control; `p = 0` | `½, ½`; `⅔, ⅓`; `geometricMeasure 0 = dirac 0` at the pin | true; J Example 9.1 p. 26 read | none |
| 4.5 `n^(−3/2)` | geometric `½`; `½δ_0 + ½δ_2` | `1/(2√π) = 1/√(2π·2)`; `2^{3/2}/(2√π) = 2/√(2π)` | JF (4.13) p. 15 read: `h/√(2πσ²) n^(−3/2)` along `n ≡ 1 (mod h)` | none |
| 4.6 fringe identity | geometric `½`, `n = 3`, `s = leaf`; `k = n` | `P(S_2 = 2) = P(S_3 = 2) = 3/16`; `3 · 1 · ½ = 1.5` = mean number of leaves; `ν^{*0}{0} = 1` | JF Lemma 5.1 and (5.3) p. 16 read | none |
| 4.7 (a), (d) | geometric `½`, `ℓ = 1`; `½δ_0 + ½δ_1` | `C(2n−3,n−2)/C(2n−2,n−1) = ½`; `1/n → 0` | J Lemma 13.1 p. 52, Lemmas 13.3–13.4, Thm 10.7 p. 35 read; hypotheses agree | none |
| 5.1 Kesten's tree | `k = 0`, `σ² = ∞`; `δ_1`; height `< h`; total mass of a spine step | `1 + 0·∞ = 1`; `1`; `Z_h(t) = 0` gives `0`; `∑ k p_k/m = 1` | AD Def. 2.10, Lemma 2.11 p. 11, Lemma 3.2 p. 15; J (5.7), (5.11), (9.4)–(9.5); LP (12.1)–(12.2) p. 415 read | none |
| 5.2 truncation criterion | paths to the ray; stars | cylinders converge; mass escapes, no limit in the space | AD Prop. 3.3 and Lemma 3.4 p. 16 (laws on `T_0 ∪ T_1`), J (6.9) p. 19 read | none |
| 5.3 Kesten's theorem | route for `0 < m ≤ 1`; `½δ_1 + ½δ_2` | `(1 − (1 − q_{n−h})^Z)/q_n → Z m^(−h)` since `q_{n+1}/q_n → m`; supercritical `½` vs `⅓` | AD Thm 3.1 p. 15 (critical or subcritical, event `H ≥ n`), K Lemma (1.14) p. 430 read | none |
| 5.4 local limit | cylinder formula: `t = leaf`, binary law, `n = 3`, `h = 1` | `r = 0`, probability `0`; truncated subtraction would give `3/2 · 2/3 = 1` | AD Cor. 3.21 p. 23, Thm 3.7 (iii), J Lemma 14.9 p. 65, Thm 7.1 p. 20 read | none |
| 5.5 ratio limit | graft `t_k`, shift `k`; `p_0 = 3/5, p_2 = p_3 = 1/5` | `|t_k ⊛ t′| = |t′| + k`; `P = p_k p_0^(k−1)`; mean `2/5 + 3/5 = 1`, `1 = 3 − 2`; chains meet at `n − B` | AD Lemma 3.20 p. 23 (windows of length `d`), Remark 3.8 p. 19, (23), (25) p. 15 read | none |

- Source locators checked against the text: 92 found at their cited printed pages (AD 26, J 40, JF 11, LG 8, N 3, K 2, LP 2); the statements behind the rows above were read in full.
- Library declarations opened at the pin: 17 (among them `geometricMeasure`, `Measure.weighted`, `weighted_poissonMeasure`, `infinitePi_map_restrict`, `ext_of_generate_finite`, `tendsto_of_forall_isOpen_le_liminf`, `DyckWord.card_dyckWord_semilength_eq_catalan`); no plane tree, Łukasiewicz path or Galton–Watson tree in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: 15 (PopulationDynamics 1.1, 1.2, 1.4; BranchingProcessesAndRandomGraphs 1.1, 1.2 on main; LocalLimitTheorems 1.1, 1.4, 1.5; CombinatoricsOfWords 4.1; StandardDistributions 7.8, 7.12; RungeKuttaOrderTheoryAndBSeries 2.1; FreeProbability 2.1; WellQuasiOrdersAndKruskal Conventions and 1.1 and KestenStigumAndCriticalBranching 2.3 at their open heads).
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (48 of them); no `set_option`, no sorried definition, no `variable` block, so no binder can be lost; eight signatures printed with `#check` and compared with the README, none differs.
- One-tactic probe: each of the 48 sorried statements tried with `rfl`, `simp`, `infer_instance` on a copy; none closes.
- Dependency check: `depcheck: 22 roadmaps, 96 edges, 0 problem(s)`; no change outside the roadmap folder.
- Automatic checks: three reported, all about form; two partly set aside (below), the rest are N02 and N03.
- Downstream use: local limit 5.4, 7 clauses: critical law → PopulationDynamics 1.1 `offspringMean`; `ν ≠ δ_1` → `ν {1} ≠ 1`; span → 4.2 `offspringSpan`; conditioned law → 4.1–4.2; transport → 1.3 `toLocallyFinite`; convergence → Conventions and 1.4; limit → 5.1 `kestenLaw`. Downstream use: Kesten's theorem 5.3, 4 clauses: `0 < m ≤ 1` → PopulationDynamics 1.1; event `{Z_n > 0}` → 1.3 `generationSize` and Mathlib `cond`; convergence → Conventions; limit → 5.1. Downstream use: bridge 3.3, 3 clauses: generation sizes → 1.3; law → 3.1 `bgwLaw`; process → PopulationDynamics 1.2 `IsGaltonWatson`. All three are in `Suggested.lean`.

Overlap check: read KestenStigumAndCriticalBranching, BranchingProcessesAndRandomGraphs, PopulationDynamics (scope sections), and by object SkorokhodSpace, WellQuasiOrdersAndKruskal, RungeKuttaOrderTheoryAndBSeries, FreeProbability. Hitting-time theorem and total progeny: BranchingProcessesAndRandomGraphs (cited). Size-biased process of generation sizes: KestenStigumAndCriticalBranching 2.3 (excluded here; it excludes the tree and the spine). Labelled plane trees and the nested induction principle: WellQuasiOrdersAndKruskal 1.1 (cited, bridged in 1.2). Discrete Vervaat transform and cycle lemma: here (SkorokhodSpace 3.4 cites 2.5 and owns the transform on càdlàg paths). Nothing else shared.

Source independence: 14 passages compared with 7 sources, none shared; largest share J, 68 of 138 locators; contents compared with J (§§2–4 ↔ 4.1, 4.3; §5 ↔ 5.1; §6 ↔ 1.3–1.4; §13 ↔ 4.7; §14 ↔ 2.4, 4.1; §15 ↔ 5.4): independent, no run in order, and Layers 2–3 have no counterpart in J. P could not be read.

Research link: the headline targets are Kesten's theorem (Kesten 1986), the local limit of size-conditioned trees (Janson 2012, Theorem 7.1; Abraham–Delmas 2015, Corollary 3.21) and Janson's fringe identity (2013); the codings feed scaling limits to the Brownian tree (Le Gall 2005). Rests on the README's sources, read.

## Not verifiable

- P (Pitman, ch. 6): Lemma 6.1 p. 123, Exercise 6.1.1 p. 125, (6.12) p. 125, (6.14) and Lemma 6.3 p. 128, (6.17) and Exercise 6.2.1 (6.19) p. 129. The fetch of the author's page copy did not return within its time limit, twice. The forest form of 2.1 and the count by type of 2.6 have P as their only locator; the other statements have a second locator in J, LG or AD that was read.
- K: the displayed formulas (1.13), (1.15) and (1.17) are lost in the text extraction of the scan; that Lemma (1.14) assumes (1.13) only was read from the surrounding prose (K lines 147–163, 202–206).
- The claims of "Prior work" about the library random-trees-lean (names, statements, proof shapes): the repository was not read.

Automatic checks set aside as false positives: the TeX-subscript scanner flagged the word identity of 4.7 (b), which is inside a code span that breaks across two lines; the scanner of the roadmap's own names flagged ten declarations of the external library random-trees-lean in the "Prior work" table, which the README presents as that library's names.

## Source issues

- **Misprint** in AD at §2.1, after (9), p. 5: the source says the set in (9) is the ball centred at `t` with radius `h`; it should be radius `2^(−h)`, as (9) itself has it; affects nothing.
- **Misprint** in JF at §4.4, before (4.12), p. 15: the source introduces the formula for `P(|T| = n)` with "for any `k ≥ 1`"; it should be for any `n ≥ 1`, the variable of (4.12); affects nothing.

## For the human reviewers

- Scope of carriers: finite plane trees have four encodings across roadmaps: `OrderedTree` (RungeKuttaOrderTheoryAndBSeries 2.1, main), rose trees in prose (FreeProbability 2.1, main), `PlaneTree α` (WellQuasiOrdersAndKruskal 1.1, open), `PlaneTree` here, now bridged in 1.2. Which the library keeps is a project decision.
- Licence: the README's "Prior work" (lines 1427–1460) states that many names, seven definition bodies and the two proved lemmas of `Suggested.lean` coincide with the author's own random-trees-lean (tag `v1.0.1`, Apache-2.0). The repository was not read.
- Not tested: P (9 of 138 locators) could not be read; it is not the source with the largest share.
- Imports: `TauCetiRoadmap/BienaymeGaltonWatsonTrees/Suggested.lean` imports two other roadmaps' `Suggested` modules (lines 4–5), against the house rule; whether to allow it here is a project decision (N02).
