Triage (claude) of REPORT-MixedAndNonconformingFiniteElements~1 at 8e774a9
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/MixedAndNonconformingFiniteElements/README.md` §6.2,
item "Bounded commuting projections", and its pin `exists_boundedCommutingProjection_div` in
`TauCetiRoadmap/MixedAndNonconformingFiniteElements/Suggested.lean` (section with
`variable {d : ℕ} [NeZero d]`): for every `d ≥ 1`, every bounded Lipschitz `Ω`, every family
`T : ℕ → SimplicialMesh d` with `(T n).domainOpens = Ω` and `IsShapeRegular T σ`, there is one `C`
and, for each `n`, `L²`-bounded `J`, `Jb` of norm at most `C`, projections onto the global `RT_k`
and the broken `P_k`, with `div J τ = Jb (div τ)` cellwise for `τ ∈ H(div)`. The only geometric
hypothesis is `IsShapeRegular`, which the file defines as `cellDiam K ≤ σ * cellInball K` for every
cell. Dimension one is in scope: the pin has only `[NeZero d]`, and the checks of §6.1 and §6.2
treat `d = 1` explicitly (global `RT_k` = continuous piecewise polynomials of degree `k + 1`).

**The statement is false for `d = 1`; checked by hand.** In dimension one `cellInball K = cellDiam K`
(twice the inradius of a segment is its length), so every family of interval meshes is shape
regular with `σ = 1`; nothing bounds the ratio of adjacent cells. Take `Ω = (-2, 2)` and the
meshes `T n` with cells `[-2, 0]`, `[0, h]`, `[h, 2]`, `h = 1/(n+1)`. These are conforming
(cells meet in a common vertex or not at all), have domain `Ω`, and `Ω` is bounded. Suppose `C`,
`J`, `Jb` as in the statement, for some `k`.

1. Let `φ_h` be `0` on `[-2,0]`, `x/h` on `[0,h]`, `1` on `[h,2]`. It is continuous and piecewise
   of degree `1 ≤ k + 1`, so it lies in the global `RT_k` and `J φ_h = φ_h`.
2. For `t ≥ h` let `ψ_t` be the ramp `0` on `[-2,0]`, `x/t` on `[0,t]`, `1` on `[t,2]`. Then
   `ψ_t ∈ H¹(Ω)`, `‖ψ_t'‖_{L²} = t^{-1/2}`, and `|ψ_t - φ_h| ≤ 1` with support in `[0,t]`, so
   `‖ψ_t - φ_h‖_{L²} ≤ √t` and `‖J ψ_t - φ_h‖_{L²} ≤ C √t`.
3. `w = J ψ_t - φ_h` is a polynomial of degree at most `k + 1` on each of the outer cells, whose
   lengths are `2` and at least `1`. By the inverse estimate on a segment of length at least `1`,
   `sup |w| ≤ A ‖w‖_{L²}` on each outer cell, with `A` depending only on `k`. By continuity at the
   two interior nodes (the normal-continuity condition of `rtFamilies` in `d = 1`),
   `|J ψ_t (0)| ≤ A C √t` and `|J ψ_t (h) - 1| ≤ A C √t`.
4. So the rise of `J ψ_t` over the middle cell is at least `1 - 2 A C √t`. By commutation it is
   `∫_0^h Jb(ψ_t') ≤ √h ‖Jb ψ_t'‖_{L²} ≤ C √(h/t)`.
5. Fix `t` with `2 A C √t ≤ 1/2`, then let `n → ∞` (`h → 0`, `h ≤ t`): `1/2 ≤ C √(h/t) → 0`.
   Contradiction.

Step 4 uses only `‖div J τ‖ ≤ C ‖div τ‖`, so the projection properties of `Jb` are not needed, and
the argument is uniform in `k`.

**What I read from the reporter (as data).** The pull request's file
`TauCeti/NumericalAnalysis/FiniteElement/RaviartThomas/GradedInterval.lean` at commit `663a88c`
states `TauCeti.SimplicialMesh.exists_isShapeRegular_not_exists_bounded_divergence_projection`:
a bounded `Ω ⊆ E 1` with `IsLipschitzDomain (EuclideanSpace ℝ (Fin 0))`, a family
`T : ℕ → SimplicialMesh 1` with `domainOpens = Ω` and `IsShapeRegular T 1`, such that for every
`k` there is no `C` with projections `J` onto the `L²` image of `rtFamilies` of norm at most `C`
and `‖div J u‖ ≤ C ‖div u‖`. I read the statement and the outline of its proof; it is the argument
above, and its hypotheses match those of the roadmap's pin. That the open interval satisfies the
pinned `IsLipschitzDomain` predicate with tangent space `E 0` I take from that file
(`isLipschitzDomain_interior_closedInterior`); I did not re-prove it. Note: the pull request page
still shows as open, while the commit `663a88c` carrying its title exists in the library
repository.

**Not checked.** I could not open Ern–Guermond I here. Its Theorem 23.12 is stated for
shape-regular sequences in the book's own sense; my recollection is that the book's regularity
definition (Definition 11.2) adds, in dimension one, a bound on the ratio of adjacent cell
lengths, which the roadmap's `IsShapeRegular` omits. Whoever writes the correction should confirm
this at the source. The verdict does not depend on it.

## Correction

Layer 6, §6.2 of `TauCetiRoadmap/MixedAndNonconformingFiniteElements/README.md`, and the matching
declarations of `TauCetiRoadmap/MixedAndNonconformingFiniteElements/Suggested.lean`:

- **Bounded commuting projections** (`exists_boundedCommutingProjection_div`): keep the conclusion,
  and add a hypothesis that makes neighbouring cells comparable. The general form: the family is
  shape regular and, in addition, there is `κ` with `cellDiam K ≤ κ * cellDiam K'` whenever two
  cells of one mesh meet (local quasi-uniformity), with `C` depending on `κ` as well. For `d ≥ 2`
  this extra hypothesis is supplied by GalerkinMethodsAndLagrangeFiniteElements §2.2
  (`exists_cellDiam_le_of_meet`, which itself assumes `d ≥ 2` and connected vertex stars), so it
  may alternatively be stated as "`d ≥ 2`" with that supplier's hypotheses; for `d = 1` it is a
  genuine extra assumption on adjacent interval lengths. Restricting the item to `d ≥ 2` only
  would drop the true one-dimensional case, so the form with the adjacent-ratio hypothesis is
  preferable.
- **Add a negative control to the checks of §6.2**: on `(-2,2)` with cells `[-2,0]`, `[0,h]`,
  `[h,2]`, `h → 0`, shape regularity holds with `σ = 1` and no uniformly bounded commuting pair
  exists (argument above; proved in Tau Ceti as
  `TauCeti.SimplicialMesh.exists_isShapeRegular_not_exists_bounded_divergence_projection`).
- **Uniform discrete inf-sup** (`exists_raviartThomas_infSup`): the statement is not refuted (in
  `d = 1` the lift `v(x) = ∫ q`, already in the checks, gives it directly on any mesh), but its
  stated proof route through `J_h` now needs the added hypothesis. Either give the statement the
  same hypothesis, or keep it and say that `d = 1` is proved by the direct lift and `d ≥ 2` by
  `J_h`.
- **Error estimates**, §6.3 (`exists_mixedPoisson_rate`): its proof route uses approximation by
  `J_h` under shape regularity alone; it is not shown false here, but the route is unavailable on
  graded interval meshes. Give it the same hypothesis as the projections, or route the `d = 1`
  case through the canonical interpolant.
- Layer 8's introductory sentence citing Ern–Guermond I, Theorem 23.12 "of shape-regular
  families" should carry the same qualification.
