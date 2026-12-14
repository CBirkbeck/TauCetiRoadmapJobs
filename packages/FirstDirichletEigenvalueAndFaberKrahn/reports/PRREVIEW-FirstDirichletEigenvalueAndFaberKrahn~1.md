# Review of FirstDirichletEigenvalueAndFaberKrahn (pull request #3220 at f3d733d)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement was evaluated at its degenerate cases (empty set, dimension 0 and 1, volume 0 and ∞, `R = 0`, `t = 0`) and every Check and worked value was recomputed; the routes of 1.2, 1.3, 2.1–2.3 and 3.1–3.4 were followed step by step, all ten source locators were read in Brasco and Kawohl–Fridman, and every cited library declaration was opened at the pins. There are no small corrections and three format notes, none blocking. One fact is left for the human reviewers: three statements are more general than the cited sources and rest on the roadmap's own routes.

## N01 — Three library names are written with a shortened namespace

`NullMeasurableSet.finrank_pow_mul_volume_ball_mul_volume_pow_le_perimeter_pow` (3.3 and the Tau Ceti contracts), `Measure.lintegral_comp_smul` (2.1) and `Measure.addHaar_ball` (3.3) are `MeasureTheory.NullMeasurableSet.…` and `MeasureTheory.Measure.…` at the pins; a reader who searches for the names as written finds them only with `open MeasureTheory`. Writing the full names would match the other entries.

## N02 — Four Checks use sections their `*Needs:*` lines do not list

The Check of 1.1 uses 1.3 and the interval example; the last Check of 3.1 uses the box example of Layer 2 (hence 2.3); the second Check of 3.3 uses the inequality of 3.2, listed only for its definition; the Checks of 3.4 use 1.2 and the slab example. None creates a cycle. Each could be listed as "used by the Check only".

## N03 — The Dependencies of Layer 2 credit the dilation step to Mathlib

"Mathlib's change of variables and product measures" (line 243): the dilation lemma that 2.1 uses, `MeasureTheory.Measure.lintegral_comp_smul`, is Tau Ceti's, as the `*Needs:*` line of 2.1 itself says.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 `principalFrequency` | `Ω = ∅`; one-point space; `x(1−x)` on `(0,1)`; `ContDiff` order of `𝓓(Ω, ℝ)` | `⨅ ∅ = ∞`; quotient `0/1 = 0`; `(1/3)/(1/30) = 10 ≥ π²`; order is `(⊤ : ℕ∞)`, smooth not analytic (checked by `rfl`) | sound | none |
| 1.2 Lipschitz trial functions | tent on `[1/10, 9/10]`; tent `min(x, 1−x)`; `Ω = E` in the route | `(4/5)/(16/375) = 75/4`; `1/(1/12) = 12`, support `[0,1]` not admissible; `δ = 1` works | sound | none |
| 1.3 agreement with `firstDirichletEigenvalue` | `Ω = ∅`; `ι` empty, one point; whole space; interval `(a, b)` | `∞` vs finite; `λ₁ = 0`, form `0`, no coercive datum; `λ₁ = 0`, none; both `(π/(b−a))²` | sound; hypotheses match `isGreatest_firstDirichletEigenvalue` | none |
| 2.1 similarities | `t = 0, Ω = ∅`; `(0,1) → (0,2)`, `t = 2`; `Ω = ∅, t ≠ 0` | `∞·0 = 0` vs `∞`; `(π/2)²·4 = π²`; `∞·t² = ∞` | sound | none |
| 2.2 disjoint unions | empty index; `(0,1) ∪ (2,4)`; overlapping `(0,1)`, `(1/2,3/2)` | `λ₁(⊥) = ∞ = ⨅ ∅`; `min(π², π²/4) = π²/4`; `4π²/9 < π²` | sound | none |
| 2.3 products | one factor empty; one factor a point; `x(1−x)·y²(1−y)` | `∞ = ∞ + ·`; `λ₁(Ω₁) + 0`; `(2/15)/(1/105) = 14`, `10 + 14 = 24` | sound | none |
| 3.1 Faber–Krahn | `Ω = ∅`; dimension 0; `vol Ω = ∞`; `(0,1) ∪ (2,4)`; `r = 0, Ω = (0,1)`; unit square | `r ≤ 0`, `∞ ≤ ∞`; ball `= Ω`; no `r`; `π²/4 ≥ π²/9`; `∞ ≤ π²` false, excluded by hypothesis; disc of area 1 `≤ 2π²` | sound | none |
| 3.2 `cheegerConstant`, Cheeger's inequality | `Ω = ∅`; one-point space; `(0, L)`; `vol A = ∞` | `∞²/4 ≤ ∞`; `h = 0 ≤ 0`; `h = 2/L`, `1/L² ≤ π²/L²`; `P/∞ = 0` excluded by the definition | sound | none |
| 3.3 lower bound, balls | `n = 0`; `vol Ω = ∞`; `vol Ω = 0`; ball, `n ≥ 1`; `R = 0`, `n = 0`; unit square | `0·x⁰ = 0`; `0^(1/n) = 0`; `n·∞ = ∞ = h`; `n(ω_n/(ω_n Rⁿ))^(1/n) = n/R = P/vol`; `h(∅) = ∞` vs `0/0 = 0`; `π ≤ 2π²` | sound | none |
| 3.4 Hersch–Protter | `Ω = ∅`; `R = 0`; `Ω = E`; dimension 0; slab width `2R`; `(0,2)²`, `R = 1`; punctured disc; slab width 1, `R = 1/4` | `≤ ∞`; forces `Ω = ∅`, left `ofReal 0`; hypothesis fails; fails; equality `(π/(2R))²`; `π²/2 > π²/4`; `6/ρ² = 200/27 < π²`; `π² < 4π²`, hypothesis fails | sound | none |
| 3.4 route, steps 4–5 | summation by parts; `G = log sin(ct)`; completion of the square | second term shifts to `−∫(η(x+τe)−η(x))(d(x+τe)−d(x))`; `G″ = −c²csc² = −c² − G′²`; `‖∇φ − φV‖² = ‖∇φ‖² − ⟨V, ∇φ²⟩ + φ²‖V‖²` | sound | none |
| Layer 2 Examples | whole space; slab in dimension 1 | `4λ₁(E) = λ₁(E) < ∞` gives `0`; `(π/w)² + 0` | sound | none |
| Layer 3 Examples | volume form with `r = (vol Ω/ω_n)^(1/n)` | `λ₁(B_r) = λ₁(B₁)/r² = λ₁(B₁)(ω_n/vol Ω)^(2/n)` | sound | none |
| Lean vs README (13 declarations) | each elaborated type against its README statement | binders `FiniteDimensional`, `MeasurableSpace`, `BorelSpace` present in every type; `t ≠ 0`, `0 < R`, nonemptiness, convexity present | agree | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.1 | Isoperimetry §5.2 | yes, on main | yes | nonnegative integrable Lipschitz `h`, convex nondecreasing `Φ`, `Φ(0) = 0`, right side finite; its Layer 5 has `n ≥ 2`, as the contract says |
| Scope and ownership | PDE §4.4 | yes, on main | yes (not consumed) | eigenvalue sequence, monotonicity of `λ_k`, intervals and boxes, Poincaré constant |
| Scope and ownership | RiemannianGeometry R5c | yes, on main | yes (not consumed) | simplicity, positivity, strict domain monotonicity |
| Scope and ownership | KernelsAndSpectralMethods | yes, on main | yes (not consumed) | graph conductance and Cheeger inequality, its Layer 3 |

- Source locators checked against the text: 10 of 10 (Brasco: the definition p. 1, (1.1) p. 2, Theorem 1.2 p. 3, (2.1) and Lemma 2.4 p. 6, the Cheeger constant §5 p. 14; Kawohl–Fridman: Theorem 1 and (4), (5) p. 660, Theorem 3 and (6), Remark 5 p. 661). `Brasco2018` lines 30, 58, 160, 256, 279, 825; `KawohlFridman2003` lines 62, 81, 94, 153.
- Library declarations opened at the pins: 38 (24 Tau Ceti, 14 Mathlib), all present with the hypotheses the contracts give; among them `TauCeti/Analysis/PDE/Spectrum/Basic.lean` (`firstDirichletEigenvalue`, `isGreatest_firstDirichletEigenvalue`, `firstDirichletEigenvalue_pos`), `…/Spectrum/Interval.lean`, `…/BoundedVariation/{Perimeter,Ball,Isoperimetric,Coarea}.lean`, `TauCeti/MeasureTheory/Function/SchwarzRearrangement.lean`.
- Cross-roadmap citations resolved: 5 (Isoperimetry §5.2, PDE §4.4, RiemannianGeometry R5c, VariationalMethods, KernelsAndSpectralMethods), all on main.
- Dependency check: `depcheck: 29 roadmaps, 121 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with 10 `sorry` warnings and nothing else. One-tactic probe (`rfl`, `simp` with the three definitions unfolded, `infer_instance`, `le_antisymm` then `simp`): none of the 10 theorems closes.
- Duplication by object: no Euclidean principal frequency, Faber–Krahn, Cheeger constant or Hersch–Protter statement in the pinned Mathlib or Tau Ceti, on main, or at the open heads searched; the Cheeger statements on main are for graphs, Markov chains and cochain complexes.
- Overlap check: read Isoperimetry, GeometricMeasureTheory, PDE, WeylsLawForDirichletEigenvalues; nothing shared (PDE §4.4 keeps the spectrum on bounded sets; WeylsLawForDirichletEigenvalues names this roadmap as the owner of `λ₁` as an infimum).
- Downstream use: Faber–Krahn, 4 clauses: open `Ω` → Mathlib `Opens`; `vol(B(0,r)) = vol(Ω)` → Mathlib volume; `λ₁` → 1.1; the inequality → 1.2, 2.1, 2.2, interval example, Tau Ceti Schwarz rearrangement, Isoperimetry §5.2.
- Downstream use: Cheeger's inequality, 3 clauses: `h(Ω)` → 3.2 with `TauCeti.perimeter`; `λ₁` → 1.1; the inequality → Tau Ceti coarea, Mathlib layer cake and Hölder.
- Downstream use: Hersch–Protter, 4 clauses: convexity → Mathlib `Convex`; ball condition → Mathlib `Metric.ball`; `λ₁` → 1.1; the inequality → route of 3.4 on Mathlib `infDist`, Rademacher, dominated convergence. A scratch statement of the interval value `principalFrequency (intervalDomain a b) = ofReal ((π/(b−a))²)` elaborates from 1.3 and the two pinned interval theorems, needing only the nonemptiness witness.

Source independence: 15 passages compared with 2 sources, none shared; largest share Brasco2018, 6 of 10 locators; contents compared with Brasco2018 (§§1–6): independent, and the routes of 2.3, 3.1 and 3.4 differ from the sources' proofs.

Research link: The Hersch–Protter bound is the `p = 2` case of the theorem of Brasco (2018) on principal frequencies and inradius of convex sets; Faber–Krahn and Cheeger's inequality are the `p = 2` cases of Theorems 1 and 3 recalled by Kawohl–Fridman (2003). Rests on the README's sources, both read.

## Not verifiable

- The authors the description names for the Isoperimetry, PDE and RiemannianGeometry roadmaps: not checked against the repository history.
- Hersch (1960), Protter (1981) and Cheeger (1970): not opened; the README cites none of them by locator and attributes them as Brasco and Kawohl–Fridman do, which was confirmed.

Automatic checks set aside as false positives: the name search reported the Tau Ceti theorem giving a coercive energy form on an interval as found nowhere; it is in `TauCeti/Analysis/PDE/Spectrum/Interval.lean` at the pin.

## Source issues

- none

## For the human reviewers

- **Scope.** 3.1 and 3.2 are stated for arbitrary open sets and 3.4 is proved by a distance-function route; Kawohl–Fridman assume bounded smooth domains and Brasco reduces to polyhedra. The routes are the README's own (lines 254–271, 294–303, 344–368).
