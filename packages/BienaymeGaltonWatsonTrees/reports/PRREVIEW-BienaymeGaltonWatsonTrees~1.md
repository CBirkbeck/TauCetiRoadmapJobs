# Review of BienaymeGaltonWatsonTrees (pull request #3511 at a7c61de)

**Verdict:** needs changes

**Summary.** Changes are needed, for two reasons. The Lean statement of the span condition (4.2) quantifies its "for all large `n`" over `ℕ∞` instead of `ℕ`, so it asserts that the tree is infinite with positive probability and is false for every critical law; and the nested-list carrier `PlaneTree` with its induction principle is also built, with labels, by the open roadmap WellQuasiOrdersAndKruskal, which this text does not mention. There are five small corrections and two format notes, none blocking. Two things are left to the human reviewers: which of the plane-tree carriers the library keeps, and the stated reuse of names from the author's own Apache-2.0 library.

## R01 (P1) — `bgwLaw_vertexCount_ne_zero` says that the tree is infinite with positive probability, which is false for every critical offspring law

The second conjunct of the Lean statement of 4.2 (`Suggested.lean`, line 612) reads `∀ᶠ j in atTop, bgwLaw ν {T | T.vertexCount = offspringSpan ν * j + 1} ≠ 0` with no type on `j`. Since `vertexCount` is valued in `ℕ∞`, Lean elaborates `j : ℕ∞`: the elaborated type is `∀ᶠ (j : ℕ∞) in atTop, (bgwLaw ν) {T | T.vertexCount = ↑(offspringSpan ν) * j + 1} ≠ 0`. In an order with a top element `atTop` is the point filter at `⊤` (`Filter.OrderTop.atTop_eq`), and `↑d * ⊤ + 1 = ⊤` for `d ≠ 0`; both reductions elaborate at the pin. So the conjunct says `P(|T| = ∞) ≠ 0`.

Take `ν = ½ δ_0 + ½ δ_2`: both hypotheses hold, the span is `2`, and by 3.3 (`bgwLaw_isFinite`) with `extinctionProb_eq_one_iff` of PopulationDynamics 1.4 the tree is finite almost surely, so `P(|T| = ∞) = 0`. The statement contradicts the roadmap's own 3.3 and is not what the README's 4.2 says ("holds for every large `n ≡ 1 (mod d)`").

The smallest change is the binder: `∀ᶠ j : ℕ in atTop, …`. The other statements along `d j + 1` (4.5, 4.7, 5.4, 5.5) bind `j : ℕ` explicitly or through a cast and elaborate as intended.

## R02 (P2) — The nested-list carrier `PlaneTree` and its induction principle are also planned, with labels, by the open roadmap WellQuasiOrdersAndKruskal, and neither text cites the other

Two open pull requests each build the same inductive type, so the library would get two copies of the type and of its nested induction principle, with no stated comparison. WellQuasiOrdersAndKruskal (pull request #2994, a new roadmap by another author) defines in its Conventions (`TauCetiRoadmap/WellQuasiOrdersAndKruskal/README.md`, lines 47–48) `PlaneTree α` with the single constructor `node : α → List (PlaneTree α) → PlaneTree α`, and its 1.1 (line 95) plans the size, the recursion and "the induction principle on trees in which the hypothesis for `node a ts` may use every member of `ts`". At `α = Unit` this is the `PlaneTree` of 1.1 here, whose first API bullet plans the same induction principle and whose `size` is the same function. The README here names RungeKuttaOrderTheoryAndBSeries and FreeProbability in 1.2 and in "Scope and ownership", but not this roadmap.

The smallest repair follows what 1.2 already does for `OrderedTree`: add a third bridge to 1.2, the equivalence `e : PlaneTree ≃ PlaneTree Unit` of WellQuasiOrdersAndKruskal 1.1 with `e (node ts) = node () (ts.map e)` and equal sizes, and a line in "Scope and ownership" saying which roadmap states the nested induction principle (one of the two states it, the other cites it by roadmap and section). Neither roadmap is on main, so the order between them is for the two authors to settle; this roadmap's declarations already live in a different namespace, so no name clashes.

## C01 — `LocallyFiniteTree.borelSpace` is found by instance search, so as a target it asks an implementer for nothing

On a copy of the file, `example : BorelSpace LocallyFiniteTree := by infer_instance` elaborates at the pin (countable product of second-countable Borel spaces, then a subtype); the same probe for `PolishSpace` fails, as it should, since the closedness of the canonical functions is real work. The statement of line 320 would either be marked as a sanity check that the product σ-algebra is the Borel one, or moved to the README as a Check of 1.4.

## C02 — 1.2 tells an earlier roadmap how to implement its trees, and lists it as a supplier although nothing is consumed from it

The sentence of 1.2 "an implementation of FreeProbability 2.1 uses `PlaneTree` itself" (line 168–170) makes FreeProbability, which is on main and therefore earlier, depend on this roadmap, while the *Needs:* line of 1.2 and the block "From TauCetiRoadmap.FreeProbability" present it as a supplier. What this roadmap can state is the comparison: a plane tree with `n` edges of FreeProbability 2.1, as a rose tree, is a `PlaneTree` with `size = n + 1`, and its depth-first labels are the indices `i ≥ 1` in `PlaneTree.vertices` (the Check with `{1, 3}{2}` is right: FreeProbability 2.1, lines 240–242). Writing it as that comparison, and moving FreeProbability from the supplier contracts to "Downstream consumers" or to the scope paragraph, keeps the content and a single direction of supply.

## C03 — `sizeConditionedLaw_geometric` carries the hypothesis `hn : 1 ≤ n`, which follows from `ht : t.size = n`

`PlaneTree.size t` is the length of `t.degrees`, which starts with the root's degree, so every tree has size at least `1`. The hypothesis is harmless; dropping it, or keeping it with a word that it is for readability, would do.

## C04 — The description's list of imports leaves out one module

The description says that `Suggested.lean` "imports `TauCetiRoadmap.PopulationDynamics.Suggested`, `TauCetiRoadmap.RungeKuttaOrderTheoryAndBSeries.Suggested` and Tau Ceti's `TauCeti.MeasureTheory.Measure.Weighted`". The file also imports `TauCeti.MeasureTheory.Group.Convolution.Power` (line 2), which the statements of 3.5, 4.6 and 4.7 use. The sentence would list the four imports.

## C05 — The page given for Lyons–Peres does not match the authors' online version that the References say was read

5.1 cites "LP, §12.1, p. 415" and "LP, (12.2), p. 415". In the online version on the first author's page as fetched for this review, §12.1 starts on printed page 410 and (12.1)–(12.2) are on page 412 (LP lines 20709 and 20772–20785); the formula itself is the one 5.1 states. If 415 is the page of the 2016 printed book, the References would say that the page is the book's; otherwise the locator would read p. 412.

## N01 — `Suggested.lean` imports two other roadmaps' modules

Lines 4–5 import `TauCetiRoadmap.PopulationDynamics.Suggested` and `TauCetiRoadmap.RungeKuttaOrderTheoryAndBSeries.Suggested`; the house rule is `import Mathlib` followed only by `TauCeti.*` modules. The pinned Tau Ceti has no Galton–Watson process and no `OrderedTree`, so the alternatives are to restate the few definitions used (`gwKernel`, `offspringMean`, `IsGaltonWatson`, `extinctionProb`, `OrderedTree` with `order`) with their bodies, as BranchingProcessesAndRandomGraphs does, or to name 1.2, 3.3 and the mean-dependent statements in the docstring as waiting for those carriers.

## N02 — Four small points of form

The two proved theorems `isAddress_append_singleton` and `isCanonical_prune` have no docstring. The reference K has no page range (the article is pp. 425–487). In the Checks of 3.1 the locator "AD, p. 6" covers `δ_0` and `δ_1`; the page does not treat `δ_2`. The Dependencies of Layer 3 say "3.4 uses 3.1" while the *Needs:* line of 3.4 lists 2.1, 3.1 and 3.2.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 trees, addresses | `node [node [leaf], leaf]` evaluated in Lean | vertices `[[],[1],[1,1],[2]]`; degrees `[2,1,0,0]`; `degreeAt [3] = 0`, `degreeAt [1] = 1` | agrees with Checks; N §2 p. 200 and AD (4) p. 5 read | none |
| 1.2 bridges | 4 vertices; FreeProbability 2.1 example | `catalan 3 = 5` plane trees vs `4` unordered; labels `1,2,3`, partition `{1,3}{2}` | true; RungeKutta 2.1 and FreeProbability 2.1 resolved on main | C02, R02 |
| 1.4 topology | `BorelSpace`, `PolishSpace` by instance search | first found, second not; metric: distances `1` and `½` on the two pairs | AD p. 5, Lemma 2.1; J Lemma 6.2 p. 19 read | C01 |
| 2.1 forest codes | `[2,0,0]`, `[0,2,0]`, `[1,0,1,0]`, `[]` with `r = 0, 1, 2` | paths `0,1,0,−1`; `0,−1,…`; `0,0,−1,−1,−2`; empty word codes only `r = 0` | true; LG Prop. 1.1 p. 249 read | none |
| 2.2 height function | tree above, `n = 1,2,3`; forest `[leaf, node [leaf]]` | counts `1,2,1` = heights; forest: counts `0,0,1` = heights `[0,0,1]` | true; LG Prop. 1.2 p. 250 read | none |
| 2.3 contour | tree above and its mirror, evaluated in Lean | contour `[0,1,2,1,0,1,0]`, first visits `0,1,2,5 = 2i − H_i`; mirror contour is the reverse, heights `[0,1,1,2]` | true; bound `⅙ ≤ 4/6` recomputed | none |
| 2.4 cycle lemma | `[1,0,1,0]` `r = 2`; `[0,0,2]` `r = 1`; `r = 0` | 2 indices (0, 2); 1 index (2); 0 indices | true; J Lemma 14.3 p. 62 read | none |
| 2.5 Vervaat | `[0,1]`, `[1,0]`, `[0,2,0,1]` evaluated in Lean | indices `1, 2, 1`; path `0,−1,0,−1,−1`; only rotation by `1` is a code | true; general argument rechecked by hand; J Thm 14.5 p. 63 read | none |
| 2.6 enumeration | `n ≤ 6`; `r = 2, n = 3`; `r = n` | `1,1,2,5,14,42`; `3·2 = 2·C(3,2) = 6`; `C(n−1,n−1) = 1` | true; J Remark 2.2 p. 5 read | none |
| 3.1 construction | `½δ_0 + ½δ_2`, `h = 1`; `h = 0` | cherry `½` (not `⅛`); empty product `1` for `leaf` | true; AD (10) p. 6, N pp. 202–203, LG Prop. 1.3 p. 251 read | none |
| 3.2 uniqueness | coupled-subtrees law | height-2 cylinder: `0` vs `½·½·½ = ⅛` | excludes the wrong model; N Proposition p. 202, AD Def. 2.2 read | none |
| 3.3 bridge | `¼δ_0 + ¼δ_1 + ½δ_2`; `δ_1` | `2q² − 3q + 1 = 0`, `q = ½`; `δ_1`: `0` | true; `IsGaltonWatson`, `extinctionProb` unfolded at the pin | none |
| 3.4 Łukasiewicz walk | cherry under `½δ_0 + ½δ_2`; `[0,2,0]` | `⅛` both sides; `0` both sides | true; LG Prop. 1.4–1.5, Cor. 1.6 pp. 251–253 read | none |
| 3.5 Dwass, Kemperman | `¼,¼,½`, `n = 3`; `r = n = 2`; `n = 0` | `3·3/64 = 9/64`; `2ν{0}² = 2ν{0}²`; `0 ≠ 1` at `n = 0` | true; BranchingProcessesAndRandomGraphs 1.1–1.2 resolved at its head; AD Lemma 3.22 read | none |
| 4.1 tilt, mirror | `w ≡ 1`, `a = 2`, `b = 3`, `n = 3`; `Z ∈ {0, ∞}`; `n = 0` | `2 → 144`; both sides the zero measure in the degenerate cases | true | none |
| 4.2 span condition | `½δ_0 + ½δ_2`; `δ_0`; `½δ_0 + ½δ_1`; elaborated type | README true (`d = 2`, `P(|T| = 3) = ⅛`); Lean conjunct is `P(|T| = ∞) ≠ 0`, value `0` | Lean statement false; J Cor. 14.6 p. 64, AD (35) p. 23 read | R01 |
| 4.2 Vervaat representation | `n = 2` geometric; binder parse | tree word `[1,0]` w.p. `1`; `∑ i, x i + 1 = n` is `(∑) + 1 = n` by `rfl` | true | none |
| 4.3 tilting | `1/k!`; `w ≡ 1`; `(k+1)⁻²` at `t = 1`; `k!`; `w = 0` | `Ψ = t`, `τ = 1`; `τ = ½`; mean `∞` since `k/(k+1)² ≥ 1/(4k)`; `ρ = 0`; `0/0 = 0` both sides | true; J (3.2)–(3.11), Lemma 3.1, Thm 7.1 read | none |
| 4.4 geometric | `n = 3`, any `0 < p < 1` | weights `(1−p)²p³` each, `Z_3 = 2(1−p)²p³`, mass `½` | true; J Example 9.1 p. 26 read | C03 |
| 4.5 `n^(−3/2)` | geometric `½`; `½δ_0 + ½δ_2` | `1/(2√π) = 1/√(4π)`; `2^{3/2}/(2√π) = 2/√(2π)` | true; JF (4.13) p. 15 read; LocalLimitTheorems 1.5 with `b = −1`, `h = d` gives the route | none |
| 4.6 fringe identity | geometric `½`, `n = 3`, `s = leaf`; `k = n` | `3 · (3/16)/(3/16) · ½ = 1.5` = mean number of leaves; `k = n` gives `P(T = s)/P(|T| = n)` | true; JF Lemma 5.1 p. 16 and its proof read (no moment used) | none |
| 4.7 (d) prefixes | geometric `½`, `ℓ = 1`; `½δ_0 + ½δ_1` | `C(2n−3,n−2)/C(2n−2,n−1) = ½`; subcritical: `1/n → 0 ≠ ½` | true; J Lemma 13.1, Thm 10.7, (13.43) read | none |
| 5.1 Kesten's tree | `h = 0`; height `< h`; geometric `½`, `k = 1`; `δ_1`; `k = 0` with `σ² = ∞` | `1`; `0`; `E Z_1 = 3 = 1 + 2`; `1`; `1 + 0·∞ = 1` | true; AD Def. 2.10, Lemma 2.11, Lemma 3.2; J (5.7), (9.4)–(9.5); LP (12.1)–(12.2) read | C05 |
| 5.3 Kesten's theorem | `½δ_0 + ½δ_2`, `h = 1`; `½δ_1 + ½δ_2` | limit root degree `2` w.p. `1`; supercritical: `½` vs `⅓` | true; K p. 429–430 and AD Thm 3.1 read | none |
| 5.4 local limit | cylinder formula: cherry, binary law, `n = 3`; `r = 0` | `2 · 3/2 · ⅓ = 1`; `r = 0` gives `0`, truncated form would give `1` | true; AD Cor. 3.21 p. 23, J Lemma 14.9 p. 65, Thm 7.1 p. 20 read | none |
| 5.5 ratio limit | geometric `½`; binary; `p_0 = 3/5, p_2 = p_3 = 1/5` | `catalan n/(4 catalan (n−1)) → 1`; step `1` gives `0/x`; `1 = 3 − 2` | true; AD Lemma 3.20, Remark 3.8 read | none |

- Source locators checked against the text: 63 (AD 24, J 21, JF 6, LG 6, N 2, K 2, LP 2); all at the cited pages except the two of LP (C05).
- Library declarations opened at the pin: 33 by `#check` or in the source (all the Mathlib and Tau Ceti names of the supplier contracts resolve).
- Cross-roadmap citations resolved: 14 (PopulationDynamics 1.1, 1.2, 1.4; BranchingProcessesAndRandomGraphs 1.1, 1.2 at its open head; LocalLimitTheorems 1.1, 1.4, 1.5; CombinatoricsOfWords 4.1; StandardDistributions 7.8, 7.12; RungeKuttaOrderTheoryAndBSeries 2.1, 2.3; FreeProbability 2.1; KestenStigumAndCriticalBranching 2.3).
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning; no `set_option`, no sorried definition.
- Signatures: `#check` of 22 statements compared with the README; one differs (R01).
- One-tactic probes: `BorelSpace` closes (C01); `PolishSpace`, `mirror_spec`, `foldr_max_contour` do not.
- Dependency check: `depcheck: 34 roadmaps, 257 edges, 0 problem(s)`; no change outside the roadmap folder.
- Automatic checks: three reported; two set aside (below), one kept as N01.

Overlap check: read BranchingProcessesAndRandomGraphs, KestenStigumAndCriticalBranching, RandomWalkFluctuationTheory, PopulationDynamics, LocalLimitTheorems (scope sections), and by object WellQuasiOrdersAndKruskal, RungeKuttaOrderTheoryAndBSeries, FreeProbability. Total progeny and hitting-time theorem: BranchingProcessesAndRandomGraphs (cited). Size-biased process of generation sizes: KestenStigumAndCriticalBranching (excluded here; that roadmap excludes the tree and spine). Cycle lemma: here (RandomWalkFluctuationTheory excludes it). Ordered trees as `Fin m`-indexed families: RungeKuttaOrderTheoryAndBSeries (bridged in 1.2). Nested-list plane trees: shared with WellQuasiOrdersAndKruskal, no owner stated (R02).

Source independence: 13 passages compared with 7 sources, none shared; largest share J, 68 of 136 locators; contents compared with J (sections 2–7, 10, 13–15): independent (J §6 ↔ 1.3–1.4, §§2, 4 ↔ 4.1, 4.3, §5 ↔ 5.1, §13 ↔ 4.7, §14 ↔ 2.4, 4.1; no run in order, and Layers 2–3 have no counterpart). P could not be read.

Research link: the headline targets are Kesten's theorem (Kesten 1986), the local limit of size-conditioned trees (Janson 2012, Theorem 7.1; Abraham–Delmas 2015, Corollary 3.21) and Janson's fringe identity (2013); the codings are the input of scaling limits to the Brownian tree (Le Gall 2005). Rests on the README's sources, read.

## Not verifiable

- P (Pitman, ch. 6): Lemma 6.1 p. 123, Exercise 6.1.1 p. 125, (6.12), (6.14) and Lemma 6.3 p. 128, (6.17) and Exercise 6.2.1 (6.19) p. 129. The sources service did not return the author's page copy within its time limit; each of these statements has a second locator in J, LG or AD that was read.
- K: the displayed formulas (1.13), (1.15) and (1.17) are lost in the text extraction of the scan; that Lemma (1.14) assumes (1.13) only, and that (1.17) is the variance assumption of the later theorems, was read from the surrounding prose (K lines 160–163, 202–206, 249–250).

Automatic checks set aside as false positives: the TeX-subscript scanner flagged the word identity of 4.7 (b), which is inside a code span that breaks across two lines; the scanner of the roadmap's own names flagged ten declarations of the external library random-trees-lean in the "Prior work" table, which the README presents as that library's names, not as this roadmap's.

## Source issues

- **Misprint** in AD at §2.1, after (9), p. 5: the source says the set in (9) is the ball centred at `t` with radius `h`; it should be radius `2^(−h)`, as (9) itself has it; affects nothing.
- **Misprint** in AD at §2.1, before (6), p. 5: the source describes `T^(h)` in words as the finite trees of height less than `h`; it should be at most `h`, as the displayed definition (6) says; affects nothing.

## For the human reviewers

- Scope of carriers: finite plane trees would have four encodings across roadmaps: `OrderedTree` (RungeKuttaOrderTheoryAndBSeries 2.1, main), rose trees in prose (FreeProbability 2.1, main), `PlaneTree α` (WellQuasiOrdersAndKruskal 1.1, open), `PlaneTree` here. Which the library keeps is a project decision.
- Licence: the README's "Prior work" says the names and material overlap the author's own random-trees-lean (tag `v1.0.1`, Apache-2.0); several names in `Suggested.lean` coincide (for example `isForestCode_iff_existsUnique`). The repository was not read.
- Not tested: P (9 of 136 locators) could not be read; it is not the source with the largest share.
