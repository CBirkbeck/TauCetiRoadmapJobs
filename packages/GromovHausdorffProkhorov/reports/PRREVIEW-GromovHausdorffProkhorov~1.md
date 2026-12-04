# Review of GromovHausdorffProkhorov (pull request #3526 at 588c0e9)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement of `Suggested.lean` and every Check and worked value of the README was recomputed (degenerate carriers, empty spaces, infinite cross distances, the scaling and rooted constants) and none failed; all sampled locators in the six sources agree with the text. There are four small corrections (a factor `1/2` attributed to two sources that do not use it, a sentence on completeness that the roadmap's own source contradicts as worded, two Lean statements that ask an implementer for nothing or less than the README says) and four format notes, none blocking. One question is left to the human reviewers: whether this stays a separate roadmap or becomes an extension of OptimalTransport §15.6, as the description offers.

## C01 — The Conventions attribute a factor `1/2` in the distortion to EPW and Miermont, who define it without one

A reader comparing constants with the sources is sent to the wrong place. The Conventions bullet on correspondences (README line 121) says the distortion is "without the factor `1/2` of some sources (EPW, (2.4), p. 9; M, §6.1, p. 38)". EPW (2.4), p. 9, and Miermont §6.1, p. 38, both define the distortion as the plain supremum of `|d(x, y) − d′(x′, y′)|`, and put the `1/2` in the formula for the Gromov–Hausdorff distance ((2.5) and (22)). The source with the halved distortion is the one TopologicalDataAnalysis 5.4 names (Dey–Wang, Def 6.3).

Smallest change: "as in EPW, (2.4), p. 9, and M, §6.1, p. 38; some sources halve it (see TopologicalDataAnalysis 5.4)".

## C02 — "A complete space of classes needs the whole carrier" is true for this distance only, and the He–Winkel citation in 4.4 is for the other quotient

The Check of 4.2 (README line 700) shows that the full-support classes are not closed in `GHPSpace`, then concludes that "a complete space of classes needs the whole carrier". As a general claim this is contradicted by the source the roadmap cites two sections later: HW, Appendix A, p. 19, reports that the classes up to isometry of supports, with the topology asking Hausdorff convergence of the supports, form a Polish space (and that the Gromov–Prokhorov topology on them is not Polish). The same sentence of HW is cited in the second Check of 4.4 (line 760) for "the whole-carrier classes are Polish", which it does not say; that fact is 4.4 itself.

Smallest change: in 4.2, "so the full-support classes are not complete for this distance"; in 4.4, cite HW only for the Gromov–Prokhorov half and for the Polishness of the support classes in their own Hausdorff-of-supports topology, and 4.2–4.3 for the whole-carrier classes.

## C03 — `gromovProkhorovEDist_le_ghpEDist` holds by unfolding the two definitions

As a target it asks an implementer for nothing: `ghpEDist` is the infimum of `Hausdorff term + Lévy–Prokhorov term` over the same metric couplings whose Lévy–Prokhorov term alone defines `TauCeti.gromovProkhorovEDist`, and a copy of the statement closes with the single line `exact iInf₂_mono fun f hf ↦ le_add_self`. Likewise `ghpEDist_le_of_isometry` is one line from `ghpCost_of_isometry_le` (`exact (iInf₂_le _ _).trans (ghpCost_of_isometry_le hT hS hTm hSm)`).

If the first is kept as a sanity check that the two distances share their couplings, its docstring could say so, as the two `PolishSpace` instances already do; the statement the Summary announces is the convergence consequence, which could be stated instead.

## C04 — `isMetricCoupling_of_isCorrespondence` states less than item 1.4, and its hypothesis `hC` is then unused

Item 1.4 (README line 222) promises three things under that name: the formula is a metric coupling, its cross distances on `C` are at most `η`, and its Hausdorff term is at most `η`. The Lean statement concludes only the first, which holds for every relation `C` with `distortion C ≤ 2η`, correspondence or not (for `C = ∅` the formula is the constant `∞`, Tau Ceti's `isMetricCoupling_top`). The bound on the Hausdorff term is what 3.1 and 5.4 consume and is where `hC` is needed.

Smallest change: add the conjunct on the Hausdorff term (in the form used by `isCorrespondence_of_hausdorffEDist_lt`), or drop `hC` and say in 1.4 that the name covers the coupling only.

## N01 — `Suggested.lean` imports another roadmap's module, and inherits its `Type`-only carriers

Line 4 imports `TauCetiRoadmap.TopologicalDataAnalysis.Suggested`; the form asked of this file is `import Mathlib` and `TauCeti.*` modules only. The import is also the only reason 1.4, 3.1 and the correspondence bound of 5.4 are stated for carriers in `Type` and 3.2, 3.5, 5.4 detour through Kuratowski copies. Writing the two hypotheses inline (both projections onto, and `|d(x, x′) − d(y, y′)| ≤ 2η` on pairs of `C`), with the README still citing TopologicalDataAnalysis 5.4 for the notions, would remove the import and the universe restriction together.

## N02 — The two tightness theorems put the σ-algebra of `GHSpace` in the statement with `letI`

In `GHPSpace.isTightMeasureSet_iff` and `RootedGHPSpace.isTightMeasureSet_iff` the Borel σ-algebra on `GromovHausdorff.GHSpace` is introduced inside the statement, so a user who has any other instance in scope cannot apply them. Binders `[MeasurableSpace GromovHausdorff.GHSpace] [BorelSpace GromovHausdorff.GHSpace]` say the same thing.

## N03 — The prior-work section narrates how it was compiled

"so every name was checked in the source" (line 1269) and "Each declaration name of `Suggested.lean` was searched for in the library's `BGW/` directory" (line 1292) describe the writing of the README, not the mathematics; the comparison reads the same without them.

## N04 — Two small locator and notation points

EPW Lemma 2.4 is stated and proved on p. 13 (only the definition of a root-invariant ε-isometry begins on p. 12); 3.3 cites pp. 12–13. In 7.1 the scaling factor is `a : ℝ≥0`, in 3.7 and in Lean it is a real `a` with `0 ≤ a`.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 `AreMeasuredIsometric` | `([0,1],δ₀)` vs `δ₁`, `δ_{1/2}`, `({0},δ₀)` | reflection works; isometries of `[0,1]` are `id`, `1−x`; no bijection onto a point | sound |
| 1.2 `ghpCost`, realization | `f = edist`; `f = ⊤`; constant `c`; `X` empty, `Y` not | cost `LP(μ,ν)`; Hausdorff `∞`; Hausdorff `c`; both sides `∞` | sound |
| 1.3 `ghpCost_comp_le` | `g = edist`; point–`[0,1]`–point; empty middle space | glued `f` itself; cross distance `inf_y y + (1−y) = 1`; right side `∞` | sound |
| 1.4 couplings from correspondences | `{a,b}`, `d = 2`, vs point; `C = ∅` | `η = 1`: `f = 1`; `η = 0`: `2 ≤ 0` fails; `C = ∅`: `f = ⊤` still a coupling | sound; C04 |
| 2.1 `ghpEDist`, diameter bound | point vs `{a,b}`, `d = 4`, uniform; both diameters `0` | cost `≥ max(s,t)+min(s,t,1)`, minimum `3` at `s=t=2`; bound `4`; `c = 0` gives `0` | sound |
| 2.1 Miermont's maximum | same example | `max(2,1) = 2`, and `2 ≤ 3 ≤ 4` | sound |
| 2.2 triangle | three Diracs on `[0,1]`; empty spaces | `0 ≤ 1/2 + 1/2`; empty middle gives `∞` on the right | sound |
| 2.3 separation | `ℚ∩[0,1]` vs `[0,1]`; `([0,1],δ₀)` vs point | distance `0`, no bijection (compactness needed); distance `1` | sound |
| 2.4 class space | `ULift X`; Kuratowski copy | same class by measured isometry; copy has carrier in `Type` | sound |
| 3.1 correspondence bound | `[0,1]` vs point; two-point space, mass `ε ≤ 1/2` moved | `η = 1/2`: bound `1`, exact; `η = 0`: bound `ε`, exact (`1 < 2r < 2ε ≤ 1` otherwise) | sound |
| 3.2 dense parametrizations | constant `q` into `[0,1]`; `q = 1 − id` | `η = 0` but distance `1` without density; `η = 0`, distance `0` | sound |
| 3.3 approximate isometries | point into `[0,1]`; empty `X` | `2·0 + 1 + 0 = 1`, exact; density forces `Y` empty, distance `0` | sound |
| 3.4 finite nets | midpoints `(2k+1)/(2n)` of `[0,1]` | Hausdorff `1/(2n)`, Lévy–Prokhorov `≤ 1/(2n)`, total `≤ 1/n` | sound |
| 3.5 lower bounds | `{0}` vs `[−1,1]`; `{0}` vs `[0,1]` | `ghDist = ghpDist = 1`, diameters differ by `2 = 2·1`; `1/2 < 1` | sound; ADH (14) lacks the factor |
| 3.6 one ambient space | `[0,1+1/n]` in `[0,2]`; union of images | Hausdorff `1/n`; union with limit image already compact | sound |
| 3.7 scaling | two points, `ν = ¾δ₀+¼δ₁`, factor `1/2`; `a = 0` | distance `1/4` before and after, so `max a 1` not `a`; point class | sound |
| 4.1 compactness | `n` points at distance `1`; `Fin 2`, `d = 0` vs `a ≤ 2`; `r_n ≤ 0` | `n` balls of radius `1/2` needed; exact distance `a = min(s+t, 1+a/2)`; hypothesis then empty | sound |
| 4.2 completeness | `(1−1/n)δ₀+(1/n)δ₁` on two points | Lévy–Prokhorov `|1/n − 1/m|`, limit `δ₀` | sound; C02 |
| 4.3 separability | `0, 1.49, 2.98` | nearest: `1,1,3` fails; up: `2,2,3`; mesh `1/2`: `1.5,1.5,3` | sound |
| 5.1 rooted distance | point vs `([0,4],0,δ₀)` | unrooted `3` at `t = 2`; rooted `t + max(t,4−t) + min(t,1) ≥ 4`, attained at `t = 0` | sound |
| 5.2, 5.3 rooted separation, classes | `{0,1,3}` uniform; `[0,1]` rooted at `0, 1, 1/2` | distances `1,2,3`: only the identity; `0 ~ 1` by reflection, `1/2` distinct | sound |
| 5.4 rooted estimates | point into `([0,1],0,δ₀)`; scale-scale | `g(0)+sup g+min(g(0),1) ≥ 1`, bound `3·0+1+0`; `2η+η = (3/2)|a−b| diam` | sound |
| 5.5 rooted Polish space | fibre over one carrier | image of compact `X × ProbabilityMeasure X` | sound |
| 6.2 Gromov–Prokhorov | `(1−1/n)δ₀ + Leb/n` on `[0,1]` | Lévy–Prokhorov `≤ 1/n` to `δ₀`; carriers stay at `1/2` | sound; C03 |
| 6.3 support quotient | two-point sequence; alternating `δ₀`, `δ_{1/2}` on `[0,1]` | supports at Hausdorff `≥ 1/2`; supports coincide after translation, classes distinct | sound |
| Layer 6 stem example | `([0,1],0,δ₁)` vs point; `T_n` | unrooted `1` (`g = 1−x`); rooted `3/2` (`g = |x−1/2|`); `T_n` within `2/n` | sound |
| 7.2 tightness | arbitrary measures, `K` compact | `P(f⁻¹K′)ᶜ = (P.map f)(K′ᶜ)` both ways | sound |
| 7.3 sampled matrices | `k = 0, 1, 2`; `([0,1],δ₀)` vs point | Dirac at empty and zero matrix; density `2(1−x)`; equal laws at distance `1` | sound |

- Source locators checked against the text: 41 (ADH 17, M 10, EPW 6, GPW 4, HW 3, DLG 2), all at the cited theorem and printed page except the EPW page of N04.
- Library declarations opened at the pin: 46 (Mathlib 29, Tau Ceti 17), including `Measure.map` in `MeasureTheory/Measure/Map.lean` (Dirac value on non-a.e.-measurable maps, as the README says) and `ProbabilityMeasure.map` (takes the bare function).
- Cross-roadmap citations resolved: TopologicalDataAnalysis 5.4 and OptimalTransport §15.6 on main, PopulationDynamics `IsGaltonWatson` on main, RandomClosedSetsAndBooleanModels §1.2 at its open head.
- Dependency check: `depcheck: 22 roadmaps, 96 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Targeted build of the module: succeeded; warnings are `sorry` and the module-system notice only. No `set_option`, no sorried data, 72 `sorry`.
- `#check @name` on the declarations: every binder is in the declaration's own signature (the sections declare only implicit types), so none is lost; the elaborated types match the README.
- One-tactic probe: two statements close (C03); `simp` does not close the metric axioms, `ghpEDist_le_levyProkhorovEDist` or `lipschitzWith_forgetRoot`.
- Changes outside the folder: none.

Downstream use: (taken from "Downstream consumers" and the Summary)

- Downstream use: rooted measured compact spaces as a Polish state space with laws, 5 clauses: carrier → 5.3 `RootedGHPSpace`; metric → 5.3; Polish → 5.5; Borel σ-algebra → 7.1; laws and their convergence → Mathlib `ProbabilityMeasure`. Scratch: `OpensMeasurableSpace` and `StandardBorelSpace` are inferred, `Tendsto P atTop (𝓝 P₀)` elaborates.
- Downstream use: two spaces coded by one parameter space are within `3η`, 6 clauses: parametrizations and the bound `2η` → hypotheses; `m.map p` → Mathlib; classes → 5.3 `toRootedGHPSpace` (needs `[Nonempty X]`, as the Conventions say); distance of classes → 5.3 `dist_toRootedGHPSpace`; bound → 5.4 `rootedGHPDist_le_of_denseRange`. Scratch statement on `unitInterval` elaborated and followed in two lines.
- Downstream use: tightness of laws of random rooted classes from tightness of carriers, 3 clauses: equivalence → 7.2; compact preimages → 5.5; relative compactness of laws → Mathlib `isCompact_closure_of_isTightMeasureSet` (applies as stated).

Overlap check: read OptimalTransport, TopologicalDataAnalysis, CompactQuantumMetricSpaces, SkorokhodSpace, BienaymeGaltonWatsonTrees, BodiesOfConstantWidth; measured Gromov–Hausdorff convergence on supports and the Gromov–Prokhorov distance: owner OptimalTransport §15.6 (this roadmap writes the condition out as a local predicate for 6.3 and says so); correspondences and distortion: owner TopologicalDataAnalysis 5.4; nothing else shared. No other roadmap, on main or open, plans a Gromov–Hausdorff–Prokhorov distance.

Source independence: 12 passages compared with 5 sources, none shared beyond three marked quotations of at most 11 words; largest share ADH, 22 of 55 locators; contents compared with ADH (sections 2 to 5): independent, the layers do not map onto its sections.

Research link: The headline targets are the metric and Polish-space theorems of Abraham–Delmas–Hoscheit (2013) and Miermont (2009), the state space for scaling limits of random trees (Duquesne–Le Gall 2005; He–Winkel 2017); README Summary and sources read.

## Not verifiable

- The prior-work table and the paragraph on shared names and proofs: the external library was not opened, so its declaration names and the stated similarities are unchecked.
- HW, Appendix A, refers to a paper (its reference [11]) for the Polishness statements; that paper was not opened, so C02 rests on HW's own sentence.
- Ownership against open pull requests was checked by search over their heads, not by reading each roadmap in full.

Automatic checks set aside as false positives: a Mathlib theorem name written without its namespace in three sentences (it is given with the namespace on the `*Needs:*` lines) was read as a name this roadmap claims to declare.

## Source issues

- **Error** in ADH at (14), p. 9: the source says the distance is at least the difference of the diameters, from a Hausdorff bound of the same form; it should be half the difference of the diameters (a point and `[−1, 1]`); affects nothing.
- **Gap** in ADH at the proof of Lemma 4.3, p. 8: the source says a finite `1/k`-net has disjoint Borel cells of diameter below `1/k`, each containing its net point, covering the space; it should be cells within `1/k` of their net point; affects the proof.
- **Misprint** in ADH at §4.2, p. 9 (and the last lines of the proof of Lemma 4.1, p. 7): the source says Prokhorov distance for sets and Hausdorff distance for measures; it should be the reverse; affects nothing.

## For the human reviewers

- Scope: the description offers to restructure this as an extension of OptimalTransport §15.6, which owns the Gromov–Prokhorov distance and measured Gromov–Hausdorff convergence on the support quotient; this roadmap builds the whole-carrier quotient beside it.
- Licence: the README states that several definitions and short proofs of `Suggested.lean` have the same form as random-trees-lean `v1.0.1` (Apache-2.0, same author); the repository was not opened in this review.
