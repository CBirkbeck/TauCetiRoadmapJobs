# PORT-LengthSpacesAndPointedLimitsDictionary

- Branch: `roadmap/length-spaces-and-pointed-limits-dictionary`
- Head commit: `32024bda01ee4ae39db087375420a84260e90152`, "LengthSpacesAndPointedLimitsDictionary: roadmap
  (README, Suggested.lean, metadata)", one commit on `10b6e83`. It touches only
  `TauCetiRoadmap/LengthSpacesAndPointedLimitsDictionary/{README.md,Suggested.lean,metadata.toml}`.
- Build (`lake build TauCetiRoadmap.LengthSpacesAndPointedLimitsDictionary.Suggested`, run on the
  committed file): `Build completed successfully (5648 jobs).` There are 10 warnings, all
  `declaration uses 'sorry'` (lines 101, 113, 144, 150, 192, 221, 252, 263, 338, 347), and no errors.
- Gate summary line:

      gate LengthSpacesAndPointedLimitsDictionary: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK

- Dependency check (the brief's `gate --depcheck … --movable` command), complete output:

      depcheck: 24 roadmaps, 100 edges, 0 problem(s)

  There is no UPWARD, CYCLE or `moved:` line.

## Draft pull request body

Add a dictionary roadmap for the metric-geometry vocabulary used in recent work on noncollapsed Ricci
limit spaces, gravitational instantons, the stability of the positive mass theorem, Kähler–Ricci
shrinkers, sub-Riemannian geometry and quantitative topology. It covers pointed Gromov–Hausdorff
convergence of arbitrary (noncompact) metric spaces, with its common-space and correspondence forms,
the capped pointed distance and the pointed measured version. It also covers rescaled spaces,
tangent cones and asymptotic cones; the Euclidean cone over a metric space, with its
cross-sections, Euclidean factors, cone measures and flat cones; the length pseudometric of a
piecewise Riemannian metric on a simplicial complex; and bracket-generating families, sub-Riemannian
structures and the Carnot–Carathéodory distance. The headline theorems are:
- uniqueness of proper pointed limits, and with it uniqueness of the tangent cone when the rescalings
  converge;
- the ball criterion for length limits;
- the triangle inequality for Sun–Zhang's capped distance, and that its convergence to 0 is pointed
  Gromov–Hausdorff convergence;
- the cone formula is a metric, proper exactly over compact spaces, whose cone over the angle sphere
  `S^(n−1)` is `ℝⁿ`;
- positivity of the Carnot–Carathéodory distance on Hausdorff manifolds without bracket generation,
  and the Rashevskii–Chow theorem.

The roadmap is the pointed, noncompact counterpart of GromovHausdorffProkhorov. It builds on Tau
Ceti's length spaces, correspondences, metric couplings and metric measure spaces, so that later
roadmaps can state these papers' theorems in one shared vocabulary instead of redefining it.

AI assistance: Claude (Opus 5.5) did the port, the source, supplier and ownership checks, the
mathematical self-review and the validation of the Lean signatures.

## Dependencies still in pull requests

None. Every roadmap the README cites is on main: GromovHausdorffProkhorov (1.4, 3.7, 6.3),
OptimalTransport (3.9, 14.5, §15.6, Layer 14), TopologicalDataAnalysis (5.4), GeometricTopology
(§11.1), DifferentialGeometry (Layer 4), CATZeroSpaces, and the completed HopfRinow (Layers 0 and 4).
I checked each cited heading on main at `10b6e83`. Each exists and states what is used; the CATZeroSpaces
citation is now a pointer for CAT(0) only (below). Only GromovHausdorffProkhorov and HopfRinow are
suppliers (`## Exact supplier contracts`). The others are cited as the owners of the Tau Ceti
declarations used, or are compared without being consumed.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already met the Lean-form rule:
- it states ten headline theorems with `sorry`;
- every definition has a real body (`IsPointedApprox`, `PointedGHConverges`, `IsCappedAdmissible`,
  `cappedPointedDist`, `Rescaled` with its proved `MetricSpace` instance, `IsTangentCone`,
  `EuclideanCone`, `coneDist`, `AngleSphere` with its proved instance, `iteratedBrackets`,
  `IsBracketGenerating`, `SubRiemannianStructure`, `horizontalFields`, `IsAdmissible`, `ccEDist`);
- each definition is needed to state a headline;
- there is no padding, `example`, `set_option` or sorry'd data;
- one docstring names the headline that is not statable at the pins (finite piecewise Riemannian
  complexes, README 4.3) and the missing carriers (a Riemannian metric on the closed simplices of a
  realization, and simplexwise `C¹` paths with their length).

I compared every headline in the Summary with the file, and none that is statable at the pins is
missing. The imports are already individual Mathlib modules plus two `TauCeti.*` modules, and the
gate reports `imports=0`.

The one Lean change: I rewrapped the docstring of `exists_metricSpace_euclideanCone` so that no line
begins with the word "structure". The signature tool read the old line "structure on
`EuclideanCone Z` …" as a declaration named `on`, which is the "Unknown identifier `…on`" error in
`signatures.md`. The docstring means the same as before.

**Signature check (mechanical).** I appended `#check @…` for all 27 declarations to the file, ran
the module build once, and restored the file byte for byte (`cmp` with a saved copy). All 27
elaborated, with no error, and each type matches its README statement:
- `ccEDist_pos` carries `[T2Space M] [FiniteDimensional ℝ E] [FiniteDimensional ℝ F]`.
- `rashevskii_chow` also carries `[ConnectedSpace M] [I.Boundaryless]` and the bracket-generation
  hypothesis on `S.horizontalFields`.
- `PointedGHConverges.exists_isometryEquiv` carries `[l.NeBot]` and `ProperSpace` for both limits.
- `pointedGHConverges_iff_closedBall` carries `TauCeti.IsLengthSpace` on the limit only.

The four declarations that `signatures.md` flags as "looks dropped" lost nothing: their fibre
instances `(x : M) → TopologicalSpace (U x)`, `AddCommGroup (U x)` and `Module ℝ (U x)` appear in
the elaborated types as `inst_8`–`inst_10`. Nothing changed.

## Supplier replacements and duplication removals

None was needed, and the README's own "Scope and ownership" records the boundaries. What I checked:

- **Supplier declarations at the pins.** Every Mathlib and Tau Ceti name the README cites exists at
  the pinned commits (Tau Ceti `f98bd9c`, Mathlib `9a422c5`, matching `lake-manifest.json`), under
  the name and in the file the README gives. Tau Ceti:
  - `TauCeti.IsCorrespondence`, `TauCeti.distortion`, `TauCeti.ghDist_eq_iInf_distortion`,
    `TauCeti.ghDist_le_toReal_distortion_div_two` (`GromovHausdorff/Correspondence.lean`);
  - `TauCeti.IsMetricCoupling` and its `.pseudoEMetricSpace`, `.comp`, `.swap`;
  - `TauCeti.exists_isometric_ultrafilter_limit`, with hypotheses `[CompactSpace B]` and `[l.NeBot]`;
  - `Isometry.surjective_of_compactSpace`;
  - `TauCeti.IsLengthSpace`, `TauCeti.IsLengthSpace.exists_eVariationOn_lt`,
    `TauCeti.IsGeodesicSpace`, `TauCeti.isGeodesicSpace_of_properSpace`, `TauCeti.intrinsicEDist`;
  - `TauCeti.MetricMeasureSpace` and `.support`;
  - `Bundle.ContMDiffRiemannianMetric.cone`, and `TauCeti.Manifold.Cone.radiusDomain` (in
    `Geometry/Manifold/Cone.lean`);
  - `TauCeti.Manifold.riemannianEDist_le_mul`,
    `TauCeti.Manifold.ofReal_mul_eNorm_sub_le_pathELength_comp`;
  - the `AbstractSimplicialComplex` realization API and
    `Geometry.SimplicialComplex.realizationToAmbient`;
  - `TauCeti.IsContMDiffDistribution`, `TauCeti.IsInvolutiveDistribution`,
    `ODE.exists_contDiffOn_localFlow`.

  The Mathlib names in `### From Mathlib` were checked the same way.
- **Restated supplier content.** None. The coupling of a relation (1.2) is a kept variant of
  GromovHausdorffProkhorov 1.4: relations rather than correspondences, carriers in any universe. The
  README says so in one clause. I found no declaration of it in Tau Ceti at the pin.
- **Duplication by object** against main and the open roadmap pull requests. I used `roadmaps grep`
  over main and the heads of all open roadmap pull requests (322 at the second index), which
  includes the 26 sibling checkouts. I searched for:
  - pointed Gromov–Hausdorff and pointed measured convergence;
  - tangent cones of metric spaces and asymptotic cones;
  - Euclidean or metric cones over metric spaces;
  - the angle metric on the sphere;
  - rescaled metric spaces;
  - piecewise Riemannian or piecewise Euclidean metrics on complexes;
  - bracket generation and Hörmander's condition;
  - sub-Riemannian and Carnot–Carathéodory, and Chow–Rashevskii.

  No roadmap owns any of these objects. The hits are other objects:
  - GromovHausdorffProkhorov and ContinuumRandomTrees, compact spaces only; the pointed case is in
    their "Not treated here";
  - OptimalTransport 14.5, used as a comparison only;
  - RiemannianGeometry §2.3, smooth `C^m` limits of rescaled Riemannian metrics, not metric
    tangent cones;
  - RicciFlow, the asymptotic cone of a set of curvature operators;
  - DiffeomorphismGroupsOfThreeManifolds (open), a cone of Riemannian metrics;
  - the matrix-argument roadmaps (open), symmetric cones;
  - Modality (open), an algebraic asymptotic cone;
  - CotangentLaplacianOfPlanarTriangulations (open), simplexwise affine interpolation.

  The pinned Tau Ceti and Mathlib have no pointed Gromov–Hausdorff convergence, metric tangent or
  asymptotic cone, Euclidean cone over a metric space, rescaled-space type, iterated brackets or
  Carnot–Carathéodory distance:
  - `TauCeti/Topology/MetricSpace/Isometry/PointedLimit.lean` is a Kleiner–Lott chart-limit lemma,
    not a convergence notion;
  - `TauCeti.IsHorizontalMap` (`Geometry/Manifold/Distribution/Horizontal.lean`) is tangency of
    maps to a distribution, without controls or lengths.

  This roadmap is the owner of all of these objects. No board package is under review elsewhere
  (`board-packages-index.txt` is empty).
- **Library near-matches** (`library-matches.md`): every Loogle lead is either "no hits" or a
  generic `TangentSpace` or `IsManifold` declaration, and LeanSearch was unavailable (HTTP 500). So
  I grepped the pinned sources by object, as above.
- **Citations** (`roadmaps resolve` on the ported README): "Cross-roadmap citations found nowhere:
  None. Lean names found nowhere: None." The five leads in `citations.md` are this roadmap's own
  declarations, which `Suggested.lean` declares.

## Review remarks applied, and fixes from my own reading

- **C01 of the accepted review (applied).** "Not treated here" read "CAT(κ) theory (CATZeroSpaces)".
  CATZeroSpaces states only κ = 0; its own scope excludes "CAT(κ) for `κ ≠ 0`". The item now reads
  "CAT(0) spaces, owned by CATZeroSpaces, and CAT(κ) spaces for `κ ≠ 0`". I left out the review's
  clause "which no roadmap states" because it would date. The conditional sentence in Downstream
  consumers is unchanged.
- **N01 of the accepted review (already applied in the package).** The second Check of 5.1 no longer
  claims unboundedness; the last Check of 5.1 gives the witness (`∂_x`, `ψ(x)∂_y`, step `m + 1` on
  `{x = m}`). I recomputed it: every bracket of length `j + 1 ≥ 2` is `0` or `±ψ^(j)∂_y`, and
  `ψ^(j)(m) = 0` for `j < m` while `ψ^(m)(m) ≠ 0`.
- **2.2, definition of a singular point (fixed).** "regular of dimension `n` …, and singular
  otherwise" could be read as "not regular of this `n`". The README fixes no dimension, so it now
  says "singular if it is regular of no dimension". In the sources' setting, a noncollapsed
  `n`-dimensional space, the two readings agree.
- **Overview (form).** The overview ran to 643 words, against about 500 for a long roadmap. I moved
  its one-paragraph guide to the layers, unchanged, under `## How to read the build` directly after
  it; the overview is now 520 words. It now names "the completed HopfRinow roadmap" instead of "the
  Hopf–Rinow roadmap", and ends with "The guide to the five layers follows below." No claim was
  added.
- The supplier heading `### From [HopfRinow](../../Completed/HopfRinow/README.md) (completed)` is
  kept: main has the same form (`### From [ArithmeticDirichletSeries](../../Completed/…) (completed)`),
  and the dependency check reads it.

## Adversarial mathematics pass

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 `IsPointedApprox`, `PointedGHConverges` (definitions) | `([−i, i], 0) → (ℝ, 0)`; `([−i, i], i)` against `(ℝ, 0)`; `l = ⊥` | identity on `B̄(0, R)` for `i ≥ R`: distortion `0`, image `= B̄(0, R) ⊇ B̄(0, R − ε)`; end base point: covering `±(R − ε)` needs `f x, f x′` with `d(f x, f x′) ≥ 2R − 4ε` and `d(x, x′) ≤ R`, distortion `≥ R − 4ε > ε` for `R > 5ε`; for `⊥` every family converges | definition separates the two base points; `⊥` is why 1.3 assumes `[l.NeBot]` | none |
| 1.1 restriction to `R′ ≤ R` | `y ∈ B̄(q, R′ − 3ε)`, `x` with `d(f x, y) ≤ 2ε` | `d(x, p) ≤ d(f x, q) + ε ≤ (R′ − 3ε) + 2ε + ε = R′` | true | none |
| 1.1 Check, factor `2` | `X = [0, 1]`, `Y = [0, 1 + ε]`, `f(1) = 1 − ε/2` | distortion `ε/2`; `infDist(1 + ε, f[0,1]) = ε`, no `x` with `d(f x, 1 + ε) ≤ ε` since `f < 1` | true | none |
| 1.1 Check, `GHSpace` | `([0, 1] ∪ {i}, 0)`, `i = 5`; correspondence `d(f x, y) ≤ 2ε` | GH distance `≥ |5 − 1|/2 = 2` while pointed limit is `[0, 1]`; correspondence distortion `≤ ε + 4ε = 5ε` | true | none |
| 1.2 coupling of a relation | `C = {(0, 0), (2, 1)} ⊂ ℝ × ℝ`, distortion `|2 − 1| = 1 = 2η`, `η = 1/2`; `y = 1/2` | `φ(0, 0) = 1/2 = η`; `φ(0, 1/2) = min(0 + ½ + ½, 2 + ½ + ½) = 1`, `φ(2, 1/2) = min(2 + ½ + ½, 0 + ½ + ½) = 1`; `d(0, 2) = 2 ≤ 1 + 1` (equality) | true, sharp | none |
| 1.2 (a) ⇒ (c) distortion | graph pairs and preimage pairs | `ε`, `ε + 2ε = 3ε`, `ε + 2ε + 2ε = 5ε`; with `ε/6`: `5ε/6 < ε` | true | none |
| 1.3 `PointedGHConverges.exists_isometryEquiv` (headline) | constant `(ℝ, 0)` against `(ℚ, 0)`; `([0, 1], 0)` against `([0, 1], 1/2)`; route distortion | `ℚ` is a non-proper limit not isometric to `ℝ`; farthest distance from the base point `1` against `1/2`; `h_n` distortion `1/n + 1/n + 4/n = 6/n`, values in `B̄(q′, R + 6/n) ⊆ B̄(q′, R + 1)` for `n ≥ 6` | true; both `ProperSpace` and `NeBot` needed | none |
| 1.4 `pointedGHConverges_iff_closedBall` (headline) | `⇐` for arbitrary `Y` with `R′ = D + ε`; `Y = {0, 1}` (2.2, Check 4) | `⇐`: sub-ball is all of `B̄(p_i, D)`, `B̄(q, D − ε) ⊆ B̄(q, D) ⊆` thickening; non-length: unit balls `→ {0} ≠ {0, 1}`; length case: a point at distance `≤ D + δ` is within `2δ` of `B̄(q, D)` (remaining curve length `< D + 2δ − 2δ`) | true; length hypothesis on the limit needed | none |
| 1.5 `IsCappedAdmissible`, `cappedPointedDist` (definitions) | `({0, a}, 0)` against a point for `a = 4, 1, 1/2`; a point against `(ℝ, 0)`; two points | `min(1/2, a/2, 1/a)`: `1/4`, `1/2`, `1/4`; point vs `ℝ`: admissible `ε` forces `2/ε ≤ 2ε`, i.e. `ε ≥ 1 > 1/2`, value `1/2`; two points: `φ ≡ 0` is a coupling, every `ε` admissible, value `0` | true; upward closed (`φ p q ≤ ε ≤ ε′`, smaller ball) | none |
| 1.5 `cappedPointedDist_triangle` (headline) | `ε₁ = 0.1, ε₂ = 0.2`; `ε₁ = 0.25, ε₂ = 0.249` | `1/0.3 + 2·0.1 = 3.53 ≤ 1/0.2 = 5`; `1/0.499 + 0.5 = 2.50 ≤ 1/0.249 = 4.02`, and the other side `1/0.499 + 2·0.249 = 2.50 ≤ 1/0.25 = 4` | true | none |
| 1.5 `pointedGHConverges_iff_tendsto_cappedPointedDist` (headline) | `([−i, i], 0) → (ℝ, 0)`; constant family | identity coupling with cross distance `d`: admissible once `1/ε < i`, so the distance is `≤ 1/i + o(1) → 0`; constant family: `0` | true | none |
| 1.6 pmGH, integral over the ball (Check 3) | `X_n = [0, 1] ∪ {n}`, `m_n = Leb + δ_n`, `φ = 1` | over `X_n`: `2`; over `B̄(0, R_n)` with `R_n = √n`: `1 = ∫ 1 dLeb` | true with the ball | none |
| 2.1 `Rescaled`, `Rescaled.instMetricSpace` | `{0, 1}`, `c = 2`; `ℝ`, `c` | distance `2`, not isometric to `{0, 1}`; `x ↦ cx` isometry onto `ℝ` | true (instance proved) | none |
| 2.2 `IsTangentCone`, `isTangentCone_unique_of_tendsto` (headline) | `{0} ∪ 4^(−k)` at `t = 4^(−k)` and `2·4^(−k)`; `{0} ∪ 2^(−2^j)` at `t_j = 2^(−2^j)/(1 + 1/j)`; filter | limits `{0} ∪ 4^ℤ` (contains `1`) and `{0} ∪ 2·4^ℤ` (`2·4^m = 1` has no integer `m`); neighbours rescale to `1 + 1/j`, `2^(2^(j−1))(1 + 1/j) → ∞`, `2^(−2^j)(1 + 1/j) → 0`; `c_n = n + 1` tends to `comap Subtype.val atTop` | uniqueness needs convergence along the whole filter, as stated | none |
| 2.2 regular and singular points | `[0, 1]` at `0` and at `1/2`; a point of `{0} ∪ 4^(−k)` at `0` | unique cones `([0, ∞), 0)`: regular of no dimension, singular; `(ℝ, 0)`: regular of dimension `1`; two non-isometric cones: singular | reading "singular otherwise" was ambiguous | wording |
| 2.3 measured tangent cones | `(ℝ, Leb)`, `n = 1`; `([0, ∞), Leb)` at `0` | `m(B̄(x, t)) = 2t`, normalized limit `Leb/2 = Leb/ω_1`; half-line `m(B̄(0, t)) = t`, limit `Leb` with unit-ball mass `1` | true | none |
| 2.4 asymptotic cones | `ℤ ⊂ ℝ`; `[0, ∞)` at `5` | `t_n⁻¹ℤ → ℝ`; base point at distance `5/t_n → 0` from the end | true | none |
| 3.1 `EuclideanCone`, `coneDist` (definitions) | `Z = ∅`; `Z` a point; two points at distance `4`; radicand | one point; `√(r² + s² − 2rs) = |r − s|`, the half-line; `√(2 − 2cos π) = 2` against `√(2 − 2cos 4) = 1.819` untruncated; radicand `≥ (r − s)² ≥ 0`, `= 0` iff `r = s` and `min(π, d) = 0` | true | none |
| 3.1 `exists_metricSpace_euclideanCone` (headline) | triangle with `θ₁₂ + θ₂₃ ≥ π`: rotate point 3 back to angle `π` | `θ₂₃′ = π − θ₁₂ ≤ θ₂₃`, so `d(2, 3′) ≤ d(2, 3)` and `d(1, 2) + d(2, 3′) ≥ r₁ + r₃ ≥ d(1, 3)` | true | none |
| 3.1 `AngleSphere`, `exists_equiv_euclideanCone_angleSphere` (headline) | `n = 0`; `n = 1`, `r = 2`, `s = 3`, `u = 1`, `v = −1`; `n = 2`, `r = s = 1`, angle `2` | both sides a point (`AngleSphere 0` empty); `√(4 + 9 + 12) = 5 = |2·1 − 3·(−1)|`; `√(2 − 2cos 2) = 1.683 = ‖u − v‖ = 2 sin 1`; chordal sphere: antipodes at `2 < π` give `2 sin 1 ≠ 2` | true for the angle metric, false for the chordal one, as the Check says | none |
| 3.2 `properSpace_euclideanCone_iff` (headline) | `Z = ∅`; `Z = ℕ` with all distances `π`; `Z = [0, 1]` | point, proper, `∅` compact; unit sphere infinite and `2 sin(π/2) = 2`-separated, not proper, `ℕ` not compact; ball about `o` the image of `[0, R] × [0, 1]`, compact | true | none |
| 3.2 Check, two rays | `Z = {a, b}`, `d = 1` | cone distance `2 sin(1/2) = 0.959`; curves through `o` of length `≥ 2` | not a length space, as stated | none |
| 3.4 cone measures | circle of length `2π`, `N = 2`; Ketterer's exponent; `S⁰`, `N = 1` | `2π · 1²/2 = π`; with `r² dr`: `2π/3`; `toSphere` mass of each point `1 · Leb((0, 1)) = 1` | true | none |
| 3.5 flat cones | `β = 1/2`; `β = 2`; tripod | diameter of `S(o, ε)`: `2ε sin(π/4) = 1.414ε < 2ε`; spacing `2π·2/6 = 2.094`, pairwise `≥ 2ε sin(1.047) = 1.732ε > ε`; three points pairwise `2ε` | vertex not locally Euclidean, as stated | none |
| 4.1 flat metrics | edges `3, 4, 5`; `1, 1, 3` | `(9 + 16 − 25)/2 = 0`; Gram `[[1, −7/2], [−7/2, 1]]`, determinant `1 − 49/4 = −11.25 < 0` | true | none |
| 4.2 length pseudometric | square boundary; paths `a – m_n – b`; ray `2^(−n)` | opposite corners `2` against `√2 = 1.414`; `2/n → 0`; `d(v_(m+1), v_n) = Σ_(k=m+1)^(n−1) 2^(−k) ≥ 2^(−m−1)` for `n ≥ m + 2` | true | none |
| 4.3 finite complexes (not statable at the pins) | two isolated vertices; edge with lengths `1`, `L` | `d_g = ∞`, each vertex a compact geodesic component; constants `L` and `1/L` | true | none |
| 5.1 `iteratedBrackets`, `IsBracketGenerating` (definitions) | Heisenberg; `∂_x, x³∂_y`; `∂_x, e^(−1/x)∂_y` at `x = 0` | `[X₁, X₂] = X₁(x/2)∂_z − X₂(−y/2)∂_z = ½∂_z + ½∂_z = ∂_z`; `ad³_(∂_x)(x³∂_y) = 6∂_y = 3!∂_y` at `x = 0`, lower ones vanish there; all derivatives of the flat function vanish at `0` | true | none |
| 5.2 `SubRiemannianStructure`, `horizontalFields` | Grushin at `(2, y)`; `TM` with the identity | `∂_y = ½·(x∂_y)`, norm `1/2 = 1/|x|`; norm = Riemannian norm | true | none |
| 5.3 `IsAdmissible`, `ccEDist` | Heisenberg circle of area `1`; Cantor function; `(t, t²)` for `(u₁, x²u₂)` | lift of length `2√π = 3.545`, `z` gains `1`; Cantor curve: `γ̇ = 0` a.e. but not Lipschitz, excluded; control `2/t` unbounded, excluded | true | none |
| 5.3 `ccEDist_pos` (headline) | line with two origins; `dim M = 0` | curve `0₁ → −δ → 0₂` of length `2δ → 0`, excluded by `[T2Space M]`; curves locally constant on `[0, 1]`, infimum over the empty family `= ⊤ > 0` | true; Hausdorff needed | none |
| 5.4 `rashevskii_chow` (headline) | two disjoint planes; ABB Exercise 3.38; `e^(−1/x²)` with `δ = e^(−8)`, `e^(−200)`; long line | `d = ∞`, excluded by `[ConnectedSpace M]`; `d((−1, 0), (−1, δ)) ≥ 1 + 1 = 2` without bracket generation; `1/a² = 4`, `a = 1/2`, length `1 + e^(−4) = 1.018`; `1/a² = 100`, length `0.2 + e^(−100)`; the long line carries no such structure, since the conclusion would make it metrizable, and the proof is local | true | none |
| 5.4 Check, Heisenberg proper | horizontal curve of length `L` | `|(x, y)| ≤ L`, `|z′| ≤ L|u|/2`, `|z| ≤ L²/2` (in fact `≤ L²/4`) | true | none |
| Conventions witnesses | cone witness; cone measure; filters; brackets | `2` against `1.819`; `π`; `t = 1/n ↔ c = n`; `[X₁, X₂] = ∂_z` | consistent with 1.1, 2.2, 3.1, 3.4, 5.1 | none |

Context: no theorem of `Suggested.lean` relies on a section `variable` that its type does not show.
The only `variable` block is Layer 5's, and the elaborated types above carry all of it.

## Unresolved

- The accepted review's questions for the human reviewers stand as they were:
  - the roadmap is a dictionary of textbook facts, and proves no theorem of the papers it serves;
  - the ABB numbering is that of the authors' draft of 6 February 2019;
  - BBI and Bridson–Haefliger were not read, and their locators are second-hand.
- The source issue the reviews recorded (GMS, Proposition 3.28, item B4, which integrates over all of
  `X_n`) is a defect of the source. The README already integrates over balls, and its third Check of
  1.6 shows why.
- No passage in the package, the reports or the roadmaps I read asked for anything outside this job.


Pull request: #6314 (roadmap/length-spaces-and-pointed-limits-dictionary at 32024bd)
