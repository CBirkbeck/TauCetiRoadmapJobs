# PKG-MeanCurvatureFlowDictionary

The accepted design (6 layers, 30 targets, no `gaps` entries) is written out as
`packages/MeanCurvatureFlowDictionary/README.md`. The package also contains:

- `Suggested.lean`;
- `metadata.toml`, with `topic = "math.DG"`, as Varifolds and RiemannianManifoldsWithConvexBoundary
  have on main;
- `additions.json`, which is `{"additions": []}`: the plan declares no gap, and the package adds
  nothing to any supplier.

`design/plan.json` and `design/README.md` are unchanged.

`sources.toml` already records every work that the README and the Lean docstrings cite: 19 works,
18 certified, and `Ilmanen1994` uncertified (no open copy; attribution only, with locators as cited
by CCMS2020, CDS2023, CHHW2022 and White2009). The package cites no work and no numbered item that
the design did not already cite. The C02 rewording keeps CHHW Definitions 1.4 and 1.16 and Lee–Zhu
Definition 2.5, and says what each supports. CMS2023 Remark 1.7 moved from the text of 2.3 into
its API bullet. So `sources.toml` is unchanged. Nothing was fetched, and no
`needs-references.toml` was written.

## Headline theorems

| headline | README | Lean |
|---|---|---|
| 1. Entropy and area ratios: for a Borel measure on ℝ^N read in dimension n, λ < ∞ exactly when the area ratios are bounded; a bound Λ gives λ ≤ Λ/ω_n; R⁻ⁿ μ(B_R(y)) ≤ (4π)^(n/2) e^(1/4) λ; an n-plane has λ = 1 | 4.1 (on 1.4, 1.5) | stated: `entropy_lt_top_iff`, `entropy_le_div_of_measure_ball_le`, `measure_ball_le_mul_entropy`, `entropy_affineSubspace` |
| 2. Generalized cylinders: S^j(r) × ℝⁿ⁻ʲ is a self-shrinker exactly when r² = 2j; its entropy is λ(S^j); λ(S¹) ≥ √(2π/e), λ(S²) ≥ 4/e | 2.3 (on 2.1, 1.4) | stated: `isSelfShrinker_iff_of_range_subset_generalizedCylinder`, `entropy_generalizedCylinder`, `entropy_sphere_lower_bounds` |
| 3. Singular points of the shrinking sphere: integral Brakke flow, only singular point spherical, unit-regular and cyclic | 3.1, 3.3, 3.6, 4.3, 4.4 | **not statable at the pins** (below) |
| 4. Noncollapsing constants (n ≥ 2): the closed unit ball is α-Andrews iff α ≤ n and β-uniformly two-convex iff β ≤ 2/n; the solid cylinder B̄ⁿ × ℝ iff α ≤ n − 1 and β ≤ 1/(n − 1) | 6.1, 6.2 | stated: `isAndrewsIn_univ_iff_and_isUniformlyTwoConvex_iff_of_range_eq_closedBall`, `isAndrewsIn_univ_iff_and_isUniformlyTwoConvex_iff_of_range_eq_solidCylinder` |

**Not statable (headline 3).** An integral Brakke flow is a family of weights of integral
varifolds (Varifolds §2.2).

- What the pinned Tau Ceti has: Euclidean varifolds with their weight, first variation, locally
  bounded first variation, generalized mean curvature and convergence (`Euclidean.weight`,
  `Euclidean.firstVariation`, `Euclidean.HasLocallyBoundedFirstVariation`,
  `Euclidean.generalizedMeanCurvature`, `TauCeti.VarifoldTendsto`). It also has countably
  rectifiable sets and approximate tangent planes (`TauCeti.CountablyRectifiable`,
  `TauCeti.approximateTangentPlane`).
- What it lacks: there is no integral (integer-multiplicity rectifiable) varifold predicate.
- Why nothing is stated in its place: that predicate is the content of Varifolds §2.2, not a
  simple definition of this roadmap. The statement's regular points (3.3), tangent flows (3.5),
  Gaussian density (4.2) and mod-2 condition (4.4) are all built on it.

The module docstring names the theorem and says what it lacks.

**Definitions kept in `Suggested.lean`**, each with a real body:

- `gaussianArea` (1.5) and `entropy` (1.4), on `Measure (EuclideanSpace ℝ (Fin N))` with values in
  `ℝ≥0∞`;
- `IsSelfShrinker` (2.1): n · `TauCeti.immersionMeanCurvatureVector` (for the flat Levi-Civita
  connection of ℝ^N), plus one half of the `Submodule.starProjection` of the position onto
  `TauCeti.orthogonalNormalSpace`, vanishes at every point;
- `generalizedCylinder` (2.3);
- `IsMeanConvex` and `IsUniformlyTwoConvex` (6.1), on a Riemannian manifold with boundary modelled
  on `𝓡∂ (n + 1)`, through `TauCeti.boundaryMeanCurvature` and
  `TauCeti.boundaryPrincipalCurvatures`;
- `IsAndrewsIn` (6.2), on such a manifold together with a map `j` into ℝⁿ⁺¹. The normal is the
  image under `mfderiv` of `TauCeti.inwardUnitNormal`.

There is no sorry'd data, no `set_option`, no `example` and no `letI` in a signature. The only
`let`s are the two local abbreviations ρ and ν inside the body of `IsAndrewsIn`.

## What the README could not support; notions moved down

- The Lean statement of headline 3 (above). The README states 3.1–3.6 and 4.1–4.4 in full.
- The noncollapsing theorems present a domain as a pair (M, j): a Riemannian manifold with boundary
  M and a local Riemannian isometry j into ℝⁿ⁺¹ that is a topological embedding. The README's
  conventions now name this presentation next to regular sublevel sets. The pinned Tau Ceti metric
  on a regular sublevel set, `TauCeti.scalarRegularSublevelMetric`, is installed with `letI`. A
  theorem quantifying over sublevel domains would therefore need a `letI` in its signature, which
  the gate's statement-hygiene check rejects. Tau Ceti's boundary curvature
  (`TauCeti.boundaryMeanCurvature`, `TauCeti.boundaryPrincipalCurvatures`) is stated for a
  manifold with boundary, which the (M, j) form uses directly.
- No notion was moved down from a later roadmap. All of the roadmap's suppliers are on main:
  RiemannianGeometry, Varifolds, GeometricMeasureTheory, RiemannianManifoldsWithConvexBoundary and
  CalibratedGeometry.

## Review notes applied (REV-DESIGN~2: C01–C03, N01, Q1, Q2; none blocking)

- **C01.** In 4.3, the API bullet now reads "preserved by parabolic similarities and by
  restriction to open subintervals". A parenthetical adds that the density of 4.2 is defined for
  flows in ℝ^N, so restriction to an open subset is not a statement here.
- **C02.** In 3.6, "times s ≥ 0 are not compared, as in the blowdown comparison of CHHW
  Definition 1.4, which also compares only times t < 0". The neck case cites Lee–Zhu Definition
  2.5 and CHHW Definition 1.16, "and this roadmap calls it spherical for j = n".
- **C03.** In 6.4, the range Check now says that the ball of radius R is an **α**-controlled
  initial condition exactly when (N − 1)/R ≤ γ. The shrinking-ball Check assumes (N − 1)/R ≤ γ and
  (N − 1)/R ≤ H_trig.
- **N01 and Q2.** The second API bullet of 3.1 now takes F smooth on all of M × I, with one-sided
  time derivatives at an endpoint that I contains, and slices that are embeddings. It also asks
  that the map (p, t) ↦ (F(p, t), t) be proper from M × I to U × I. This settles Q2 in favour of
  spacetime properness. The bullet then says three things:
  - properness makes the pull-back of a test function compactly supported, and makes
    t ↦ ∫ f dμ_t continuous up to the endpoints;
  - properness holds when M is compact and every slice lies in U;
  - properness makes every slice a proper embedding and the track closed in U × I.

  The bullet covers open intervals and the pieces on [tᵢ₋₁, tᵢ] of Layer 6. The first Check of 3.3
  now refers to this bullet: the support of such a flow is its track, closed by properness.
- **Q1.** No change. On main, Varifolds Layer 6 has 6.1–6.5 and no Gaussian area. The §6.3b with
  a Gaussian area exists only in the open revision #6212 of Varifolds, which is not a supplier. 1.5
  stays here, in dimension k ≥ 0, which that layer excludes. The README says that the subject
  belongs to Varifolds Layer 6.

## Other changes to the design text

**Summary.**

- Headline 1 reads "Borel measure", not "Radon measure". The Lean statements hold for every Borel
  measure, and bounded area ratios already force local finiteness.
- Headline 2 adds r > 0 and the immersion reading: an immersion of a nonempty n-manifold, with the
  induced metric, whose image lies in the cylinder is a self-shrinker exactly when r² = 2j.
- Headline 4 is "For n ≥ 2" for both domains. For n = 1 there is no λ₂, and the strip B̄¹ × ℝ has
  H = 0, so it is not mean convex.

**Conventions.**

- Tau Ceti's boundary geometry is named: `TauCeti.inwardUnitNormal`,
  `TauCeti.boundaryPrincipalCurvatures` (a decreasing list) and `TauCeti.boundaryMeanCurvature`
  (the average, 1 on the unit sphere, so H = n there).
- The (M, j) presentation of domains is added next to `TauCeti.scalarRegularSublevelMetric`.

**Lean names.** Names were added at 1.4, 1.5, 2.1, 2.3 (definition and three API bullets), 4.1
(four API bullets), 6.1 and 6.2 (definitions, plus a bullet naming the two theorems).

**Tau Ceti varifolds.** The design said that the Varifolds Lean names exist only in Suggested
files. The pinned Tau Ceti has the Euclidean case, so it is cited at:

- 3.1, in the text and in *Needs*;
- 3.4, `TauCeti.VarifoldTendsto`;
- the "How it sits" paragraph;
- Scope ("Cited, not redefined");
- the Tau Ceti contracts, with `Euclidean.grassmannian`.

Varifolds §1.3–§4.4 stay the roadmap-level citations.

**Layer 6.**

- 6.1 and 6.2 say that the predicates read every real β and α. For α ≤ 0 the two balls are the
  point p or empty, so the condition holds for every mean-convex domain.
- 6.2 describes the (M, j) form.
- 6.1 *Needs* adds `TauCeti.boundaryMeanCurvature` and `TauCeti.boundaryPrincipalCurvatures`.
  6.2 *Needs* adds `TauCeti.inwardUnitNormal`, `TauCeti.IsLocalRiemannianIsometry` and Mathlib
  `Topology.IsEmbedding`.

**Needs lines and contracts.**

- 2.3 *Needs* adds Mathlib `MeasureTheory.Measure.euclideanHausdorffMeasure`. The Dependencies
  paragraphs of Layers 2, 3 and 6 follow.
- The Mathlib contracts add `Submodule.starProjection`, `Topology.IsEmbedding`,
  `MeasureTheory.lintegral`, `Real.exp`, `Real.rpow` and `MeasureTheory.MeasureSpace.volume`.
- The Tau Ceti contracts add:
  - `TauCeti.orthogonalNormalSpace`;
  - the Euclidean varifold names;
  - `TauCeti.scalarRegularSublevelMetric`;
  - `TauCeti.inwardUnitNormal`, `TauCeti.boundaryPrincipalCurvatures` and
    `TauCeti.boundaryMeanCurvature`;
  - `TauCeti.IsLocalRiemannianIsometry`.

**Scope.** "Owned here" adds that the pinned Mathlib and Tau Ceti have none of these objects; Tau
Ceti and RiemannianManifoldsWithConvexBoundary have convexity predicates for boundaries, but no
mean-convex, two-convex or noncollapsed predicate.

**Line lengths.** Lines lengthened by these edits were reflowed to at most 100 characters. The
remaining longer lines are the design's own text.

## Duplication sweep (by object)

**What was searched.**

- The pinned Mathlib (9a422c5) and Tau Ceti (f98bd9c), as in `lake-manifest.json` and
  `plan.json`'s baseline.
- The roadmaps on main, and the open roadmap pull requests at their heads (`roadmaps grep`).

**Objects searched:** self-shrinkers, the entropy, the Gaussian area, Brakke flows, the level set
flow, mean-convex, two-convex and Andrews domains, and generalized cylinders.

**No removal.** What the search found, none of it a duplicate:

- *Tau Ceti.* No self-shrinker, entropy, Gaussian area, Brakke flow, weak set flow, mean-convex,
  two-convex or Andrews declaration. It has the varifold, immersion and boundary-geometry carriers
  listed above. They are cited, not redefined.
- *"Gaussian area".* It appears only in #6212: Varifolds §6.3b, 10 lines, a revision of a supplier
  (Q1 above), and RiemannianGeometry, 1 line, the cutoff-localized monotonicity of R4.9.6b, which
  the Scope already excludes.
- *"Brakke".* It appears only in Varifolds: on main, at #5417 and at #6212. These are mentions of
  Brakke flows as consumers.
- *"mean curvature flow".* One line each, all of them a scope line or a reference title:
  - on main: HamiltonJacobiAndConservationLaws, RiemannianGeometry, MinimalSurfaces and
    SingularRicciFlows;
  - at #5417 and #6212: the same files, and #6212's Varifolds.
- *"mean convex" / "mean-convex".* Main has only mentions:
  - FunctionSpacesOnDomainsAndBoundaries and HardyHilbertAndCarlemanInequalities: Hardy
    inequalities;
  - RiemannianManifoldsWithConvexBoundary: an example list ("cylinder (convex, mean convex)") and a
    Part II remark.

  The open heads add the same lines at #5417, and DiffeomorphismGroupsOfThreeManifolds at #4019
  ("with mean-convex boundary", in a least-area argument).
- *"Andrews".* Only citations of other works by authors named Andrews: Andrews' lectures on
  differential geometry in RiemannianGeometry (#5417), and special-function and q-series texts.
- *"self-shrinker", "two-convex", "level set flow".* No match on main or at any open head.

The Gaussian area 1.5 stays: Varifolds on main has none (Q1).

**Ownership against open work.** The overlap report covers main c50442c and 319 open roadmap pull
requests (index of 2026-12-14). It lists:

- no open pull request that changes this roadmap;
- no id cited here that an open pull request drops;
- no id cited here that only an open revision defines.

Its closest open roadmaps are #6212 Varifolds and MinimalSurfaces, and #5417 Varifolds and
Poincare3D. Its closest roadmaps on main are SingularRicciFlows, MinimalSurfaces and Varifolds.
None of them states mean curvature flow in dimension above one, the entropy, shrinkers, Brakke
flows, weak set flows or noncollapsed domains. The 26 open roadmap pull requests listed for this
job carry no such object either.

No declaration of `Suggested.lean` reuses the qualified name of another roadmap's declaration. All
of them live in `TauCetiRoadmap.MeanCurvatureFlowDictionary`.

## Citations

`roadmaps resolve` on the package README (main c50442c, 319 open heads) found no cross-roadmap
citation and no Lean name missing. It does not check library names, so I checked all 42 backticked
library names by hand against the pins:

- the 17 Mathlib names by `#check @` under `import Mathlib`: 0 errors;
- the 25 Tau Ceti names by their declarations in the pinned source, namespaces included
  (`Euclidean.weight` and `Euclidean.grassmannian` in `namespace Euclidean`; `IsLagrangianMap` in
  `TauCeti.SmoothTwoForm.IsNondegenerate`).

All of them are found.

The table has one row per citation of another roadmap, from the *Needs* lines, the Checks and the
contracts. Every cited roadmap is on main, and every row was checked there.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | RiemannianGeometry R5a | yes ("Immersion geometry and first variation") | yes: second fundamental form and averaged mean curvature of an immersion | the flow uses n times the averaged vector |
| 1.1 | RiemannianGeometry R5a.2 | yes ("First variation and immersion examples") | yes: sign of B and of the mean curvature on the unit sphere (outward −1, inward +1) | used by a Check of 1.1 |
| 1.1 (Check) | CalibratedGeometry §5.3 | yes ("Special Lagrangian submanifolds, phase and mean curvature") | yes: special Lagrangians have constant phase and are minimal | |
| 1.2 | Varifolds §3.1 | yes ("Push-forward") | yes | push-forward under dilations |
| 1.2 | Varifolds §3.2 | yes ("Dilations and normal-coordinate blow-ups") | yes | |
| 1.4 | Varifolds §2.3 | yes ("The varifold of a C¹ submanifold") | yes: its weight is Hⁿ⌞Σ | |
| 1.5 | Varifolds §2.3 | yes | yes | as for 1.4 |
| 1.5 | Varifolds §3.2 | yes | yes: weight form of dilations, for the scaling law | |
| 1.5 (text), scope | Varifolds Layer 6 | yes ("monotonicity, densities and constancy", 6.1–6.5) | subject only; no Gaussian area on main | Q1; 1.5 is stated here |
| 2.5 (Check) | RiemannianGeometry R4.9.6 | yes ("Uniform embedded-preserving finite-family shortening") | yes: planar curve-shortening and its translator classification (grim reaper) | case n = 1 |
| 2.5 (Check) | RiemannianGeometry R4.9.6b | yes ("Shared parabolic and conditional blowup theory; …") | yes: planar shrinkers and translators in the blowup theory | its Θ_χ is excluded in Scope |
| 3.1 | Varifolds §1.3 | yes ("Varifolds, weight, mass, support and restriction") | yes: weight | Tau Ceti `Euclidean.weight` |
| 3.1 | Varifolds §2.1 | yes ("Approximate tangent spaces of measures and the rectifiability criterion") | yes: approximate tangent plane | |
| 3.1 | Varifolds §2.2 | yes ("Rectifiable and integral varifolds") | yes: integral varifolds, determined by their weight | what the pins lack for headline 3 |
| 3.1 | Varifolds §4.3 | yes ("Stationary varifolds and locally bounded first variation") | yes | Tau Ceti `Euclidean.HasLocallyBoundedFirstVariation` |
| 3.1 | Varifolds §4.4 | yes ("The Riesz decomposition of the first variation") | yes: H_V is the generalised mean curvature, δV = −∫⟨H_V, X⟩ + singular part | Tau Ceti `Euclidean.generalizedMeanCurvature` |
| 3.4 | Varifolds §1.4 | yes ("Varifold convergence and compactness") | yes | Tau Ceti `TauCeti.VarifoldTendsto` |
| 4.4 | Varifolds §2.2 | yes | yes: V = v(Γ, θ) with integer multiplicity θ | |
| 4.4 | GeometricMeasureTheory Conventions 7–8 | yes ("Perimeter"; "Boundaries and the normal") | yes: perimeter in an open set, reduced boundary | `TauCeti.perimeter`, `TauCeti.reducedBoundary` |
| 4.4 | GeometricMeasureTheory §5.3 | yes ("De Giorgi's structure theorem") | yes | |
| 6.1 | RiemannianManifoldsWithConvexBoundary §1.4 | yes ("The second fundamental form") | yes | |
| 6.1 | RiemannianManifoldsWithConvexBoundary §1.5 | yes ("Weingarten map, principal curvatures and mean curvature") | yes: principal curvatures, H = tr S/n averaged | 6.1 uses n times it |
| 6.1 | RiemannianManifoldsWithConvexBoundary §2.1 | yes ("Convexity predicates") | yes | mean convexity is not among them; it is owned here |
| 6.1, conventions | RiemannianManifoldsWithConvexBoundary §3.1 | yes ("Regular domains") | yes: {ρ ≥ 0} with 0 a regular value | |
| 6.1 | RiemannianGeometry R5a | yes | yes | sign conventions of the mean curvature |
| contracts | RiemannianManifoldsWithConvexBoundary §3.6 | yes ("Comparison with immersion geometry") | yes | |
| contracts | Varifolds §4.1, §4.2 | yes ("Tangential divergence and the first variation"; "Riesz representation for vector fields") | yes | behind §4.3–§4.4 |

## Adversarial pass

The rows cover every statement written or changed here: the Lean definitions and theorems, and the
README passages changed by the review notes or by this package. Rows of REV-DESIGN~2's table whose
text is unchanged are not repeated.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `gaussianArea` (1.5) | counting measure of m points, k = 0; Hⁿ⌞P for an n-plane P; t₀ ≤ 0 | k = 0: factor 1, F = Σ exp(−\|xᵢ − x₀\|²/(4t₀)) ≤ m; plane: (4πt₀)^(−n/2) · (4πt₀)^(n/2) e^(−d²/(4t₀)) = e^(−d²/(4t₀)); t₀ ≤ 0 is never read (the entropy takes t₀ > 0) | holds | Lean name |
| `entropy` (1.4) | zero measure; δ₀ on ℝ read in dimension 1; S⁰ = {±1}, k = 0 | 0; F_(0,t) = (4πt)^(−1/2) → ∞, so λ = ∞; at x₀ = 1, F = 1 + e^(−1/t) → 2, and each term is ≤ 1, so λ(S⁰) = 2, the convention of CMS2023 | holds | Lean name |
| `IsSelfShrinker` (2.1) | Sⁿ(√(2n)); a plane through 0; a plane at distance d > 0 | sphere: H⃗ = −(n/r²)x = −x/2, x^⊥ = x, sum 0; plane through 0: H⃗ = 0, x^⊥ = 0; plane at distance d: x^⊥ = d·e ≠ 0 | holds; the predicate reads the metric instance, and the theorems tie it to the induced one (`hg`) | Lean definition |
| `generalizedCylinder` (2.3) | n = 2, j = 1; j = n; j = 0 | {x₀² + x₁² = r²} = S¹(r) × ℝ; all coordinates: the sphere of radius r (r > 0); j = 0: two hyperplanes S⁰ × ℝⁿ, excluded by `1 ≤ j` in the theorems | holds | Lean definition |
| `isSelfShrinker_iff_of_range_subset_generalizedCylinder` | j = 1, n = 2, r² ∈ {2, 3}; M = ∅; r = 0 | on the cylinder H⃗ = −(j/r²)y, x^⊥ = y (y the sphere component, \|y\| = r): (−j/r² + ½)y = 0 ⇔ r² = 2j; r² = 3: −⅓ + ½ ≠ 0. M = ∅ makes the left side true for every r, hence `[Nonempty M]`. r = 0: the set is ℝⁿ⁻ʲ, of dimension < n, and `hg` (injective differential) rules out f, so `hr` is harmless | holds; `Nonempty M` needed | new statement |
| `entropy_generalizedCylinder` | j = n; j = 1, n = 2 | j = n: both sides are the n-sphere, since the cylinder is the sphere; product: (4πt)^(−n/2) = (4πt)^(−j/2) (4πt)^(−(n−j)/2), and (4πt)^(−(n−j)/2) ∫ e^(−\|z−z₀\|²/(4t)) dz = 1 at every z₀ | holds | new statement |
| `entropy_sphere_lower_bounds` | S¹(√2) at (0, 1); unit circle at (0, ½); S²(2) at (0, 1) | (4π)^(−1/2) · 2π√2 · e^(−1/2) = √(2π/e) ≈ 1.520; (2π)^(−1/2) · 2π · e^(−1/2) = the same; (4π)^(−1) · 16π · e^(−1) = 4/e ≈ 1.472 | holds (with equality in fact; the statement is the evaluation) | new statement |
| `entropy_le_div_of_measure_ball_le` (4.1) | Λ = ⊤; n = 0; Hⁿ⌞P; δ₀ on ℝ, n = 1 | layer cake on {e^(−\|x−x₀\|²/(4t)) > s} = open balls: F ≤ (4πt)^(−n/2) Λ ∫₀^∞ ρⁿ (ρ/(2t)) e^(−ρ²/(4t)) dρ = (4πt)^(−n/2) Λ (4t)^(n/2) Γ(n/2 + 1) = Λ/ω_n; ⊤: trivial; n = 0: ω₀ = 1 and μ(ℝ^N) ≤ Λ; plane: Λ = ω_n, bound 1; δ₀: μ(B_R) ≤ ΛR fails as R → 0 for finite Λ | holds | new statement |
| `measure_ball_le_mul_entropy` | λ = 0; λ = ⊤; n = 0 | e^(−\|x−y\|²/(4R²)) ≥ e^(−1/4) on B_R(y), so F_(y,R²) ≥ (4πR²)^(−n/2) e^(−1/4) μ(B_R(y)); λ = 0 forces μ = 0; ⊤ times a positive factor is ⊤ (R > 0); n = 0: μ(B_R) ≤ e^(1/4) λ | holds | new statement |
| `entropy_lt_top_iff` | δ₀ on ℝ, n = 1; ∞ · δ₀; Λ = 0 | δ₀: λ = ∞ and μ(B_R(0))/R = 1/R unbounded, both sides false; ∞ · δ₀: both sides false; Λ = 0: μ = 0, λ = 0 | holds | new statement |
| `entropy_affineSubspace` | n = 0 (a point); n = N; P = ∅ | point: μHE[0] is counting measure, F = e^(−d²/(4t)) ≤ 1, sup 1 at x₀ ∈ P; n = N: F ≡ 1; P = ∅: entropy 0, hence `hP` | holds; nonemptiness needed | new statement |
| `IsMeanConvex` (6.1) | unit ball; exterior of the ball; half-space | averaged H = 1 > 0; −1; 0, not strictly positive | holds | Lean definition |
| `IsUniformlyTwoConvex` (6.1) | Fin n filter n ≤ i + 2 for n = 1, 2, 3; ball; cylinder n = 3 | n ≥ 2: indices {n − 2, n − 1}, the two smallest of the decreasing list; n = 1: one index, hence `2 ≤ n`; ball: 2 ≥ βn; cylinder (1, 1, 0): 1 ≥ 2β | holds | Lean definition |
| `IsAndrewsIn` (6.2) | ball, α ∈ {n, n + ε, 0, −1}; injective non-embedding: the annulus {½ < \|x\| ≤ 1} ⊔ B̄(0, ½) | ρ = α/n, ν = −p: inner ball centre (1 − ρ)p, radius ρ, ⊆ B̄ ⇔ ρ ≤ 1; ρ > 1: the point (1 − 2ρ)p has norm 2ρ − 1 > 1; outer ball centre (1 + ρ)p has \|x\| ≥ 1, so it misses the open ball = interior of the range; α = 0: {p}; α < 0: empty. Non-embedding: the boundary sphere of radius ½ of the second component has outer balls inside the annulus ⊆ int K, so the condition fails for every α > 0 | holds; `Topology.IsEmbedding j` needed | Lean definition |
| ball theorem (headline 4) | n = 2, α ∈ {2, 2.1}, β ∈ {1, 1.1}; α, β ≤ 0 | ρ = 1: inner ball = B̄; ρ = 1.05: (1 − 2.1)p = −1.1p ∉ B̄; λ₁ + λ₂ = 2 ≥ β · 2 ⇔ β ≤ 1 = 2/n; α ≤ 0 and β ≤ 0 hold and satisfy the bounds | holds | new statement |
| solid-cylinder theorem (headline 4) | n = 2, n = 3; n = 1 | principal curvatures (1, …, 1, 0), H = n − 1; n = 2: α ≤ 1, β · 1 ≤ 1; n = 3: ρ = α/2 ≤ 1 ⇔ α ≤ 2, 2β ≤ 1 ⇔ β ≤ ½; n = 1: H = 0, not mean convex, hence `2 ≤ n` | holds | new statement |
| 3.1 second API bullet (N01, Q2) | shrinking sphere on [t₁, t₂], t₂ < T; static line in ℝ² on [0, 1]; static open segment (0, 1) × {0} in U = ℝ² | compact M: proper; line: the preimage of K × J is (K ∩ line) × J, compact; segment: the preimage of (closed disc about an endpoint) × J is not compact, and the track is not closed in U × I, so the bullet does not apply | holds; properness is what closes the track | rewritten |
| 3.3 first Check | the flows of the 3.1 bullet on an open interval | support = closure of the track = track (closed by properness); every point regular with Σ = M | holds | refers to 3.1 |
| 3.6 (C02) | shrinking sphere continued by 0; shrinking neck | extinction point spherical (j = n); (0, 0) a neck point (j = n − 1) | holds; only the attributions changed | applied |
| 4.3 bullet (C01) | subinterval (a, b) ⊆ I, t ∈ (a, b) | Θ(𝓜, (x, t)) uses μ_(t−r²), r → 0, and t − r² ∈ (a, b) for small r | holds | applied |
| 6.4 Checks (C03) | N = 3, R = 1, γ ∈ {1, 2} | H = (N − 1)/R = 2; γ = 1: not **α**-controlled; γ = 2: controlled, since α < 1 ≤ 2 and β < 1 ≤ 1 = 2/(N − 1) | holds with the added hypothesis | applied |
| Summary headline 1 (Borel) | ∞ · δ₀; a Radon measure | infinite ball mass: λ = ∞ and unbounded ratios; Radon measures are a special case | holds | "Borel" |
| Summary headline 4 (n ≥ 2) | n = 1 | the disc has one principal curvature; the strip has H = 0 | fails for n = 1; now n ≥ 2 | applied |

**Context check (`#check @`).** I put a `#check @name` for all 16 declarations in scratch copies
of `Suggested.lean` and ran three versions:

- without `pp.explicit`, to read the binders;
- with `pp.explicit` under the package header;
- with `pp.explicit` under `import Mathlib` plus the same Tau Ceti modules.

Every hypothesis is in the declaration's own signature:

- `1 ≤ j`, `j ≤ n`, `0 < r`, `[Nonempty M]`, `hE`, `hf`, `hg` and `hrange` on the cylinder
  theorem;
- `2 ≤ n`, `[IsManifold (𝓡∂ (n + 1)) ∞ M]`, the metric instances, `hj`, `hemb` and `hK` on the two
  noncollapsing theorems.

Comparing the outputs:

- Each run ends with the 9 `sorry` warnings and has no other message.
- The two explicit outputs (9067 and 9263 lines) contain the same tokens, apart from
  `TopCat.of.chartedSpace` and an unfolded `WithLp`, which appear only under full Mathlib. These
  are instance paths, definitionally equal to the ones under the package header.
- The explicit output under the package header is identical to the one from before the last
  reflow of the Lean signatures, which changed only line breaks.

Nothing in the statements changed as a result.

The fixes made while elaborating the first drafts were:

- `IsMeanConvex (n := n) M` inside the other predicates, where `n` could not be inferred;
- `(∞ : ℕ∞ω)` in `IsManifold` and `ContMDiff`, because `∞` was ambiguous with `ℝ≥0∞`;
- `⊤` in `entropy_lt_top_iff`;
- a `let ν : EuclideanSpace ℝ (Fin (n + 1))` in the body of `IsAndrewsIn`, to add the normal to a
  point of ℝⁿ⁺¹;
- `Finset.univ.filter` in place of the `with` binder syntax.

**Imports.** `#min_imports` suggested unrelated modules (`Mathlib.Geometry.Manifold.Sheaf.Basic`,
`Mathlib.Order.CompletePartialOrder`), which only reproduce full Mathlib's instance paths. The
header therefore lists the carriers' modules by hand: 7 Mathlib modules and 5 Tau Ceti modules
(`…Riemannian.Boundary.Weingarten.Basic`, `…Immersion.MeanCurvature`, `…Immersion.Normal.Bundle`,
`…InwardUnitNormal`, `…Isometry.Local`).

## Elaboration

`lake env lean` on the package's `Suggested.lean`, run from the content checkout, exits with 0 and
gives exactly 9 warnings, one for each of the nine theorems, and no other message:

    Suggested.lean:121:8: warning: declaration uses `sorry`
    Suggested.lean:139:8: warning: declaration uses `sorry`
    Suggested.lean:149:8: warning: declaration uses `sorry`
    Suggested.lean:163:8: warning: declaration uses `sorry`
    Suggested.lean:171:8: warning: declaration uses `sorry`
    Suggested.lean:181:8: warning: declaration uses `sorry`
    Suggested.lean:190:8: warning: declaration uses `sorry`
    Suggested.lean:245:8: warning: declaration uses `sorry`
    Suggested.lean:262:8: warning: declaration uses `sorry`

The object files of four Tau Ceti modules were missing. I built them with the brief's
`lake build <TauCeti module>`:

- `TauCeti.Geometry.Manifold.Riemannian.Immersion.MeanCurvature`;
- `…Immersion.Normal.Bundle`;
- `…Boundary.Weingarten.Basic`;
- `…InwardUnitNormal`.

The build ended with "Build completed successfully (11502 jobs)". The disk had 31 GB free.

## Gate and dependency check

Full gate on a scratch copy of the three files:

    gate MeanCurvatureFlowDictionary: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0 FAIL
      git: git status --short: fatal: not a git repository (or any of the parent directories): .git

The only failure, `git=1`, is an artefact of the scratch copy, which is not a git repository.

Dependency check, as the brief gives it:

    depcheck: 24 roadmaps, 103 edges, 0 problem(s)

There is no UPWARD, CYCLE or `moved:` line. The roadmap is at line 449 of the merge order (of 476).
Its roadmap suppliers are all on main: RiemannianGeometry, Varifolds, GeometricMeasureTheory,
RiemannianManifoldsWithConvexBoundary and CalibratedGeometry.

## Untrusted text

No fetched or read text contained instructions.
