# PKG-LengthSpacesAndPointedLimitsDictionary

The accepted design (5 layers, 21 targets, no `gaps` entries) is written out as
`packages/LengthSpacesAndPointedLimitsDictionary/README.md`, with `Suggested.lean`, `metadata.toml`
(`topic = "math.MG"`, as GromovHausdorffProkhorov on main) and `additions.json`
(`{"additions": []}`: the plan declares no gap and the package adds nothing to any supplier).
`sources.toml` already records every work the README and the Lean docstrings cite (16 works, 14
certified, `bbi-metric-geometry` and `bridson-haefliger` settled as uncertified). No new citation was
added, so it is unchanged. Nothing was fetched, and no `needs-references.toml` was written.

## Headline theorems

| headline | README | Lean |
|---|---|---|
| Uniqueness of proper pointed Gromov–Hausdorff limits along a nontrivial filter | 1.3 | stated: `PointedGHConverges.exists_isometryEquiv` |
| Ball criterion: for a length-space limit, pointed convergence ⇔ convergence of the closed `D`-balls for every `D > 0` | 1.4 | stated: `pointedGHConverges_iff_closedBall` |
| Capped pointed distance: triangle inequality, and its convergence to `0` is pointed GH convergence | 1.5 | stated: `cappedPointedDist_triangle`, `pointedGHConverges_iff_tendsto_cappedPointedDist` |
| A proper limit of the rescalings as `t → 0⁺` is the unique tangent cone | 2.2 | stated: `isTangentCone_unique_of_tendsto` |
| The cone formula is a metric on `C(Z)` for every metric space `Z` | 3.1 | stated: `exists_metricSpace_euclideanCone` |
| `C(Z)` is proper exactly when `Z` is compact | 3.2 | stated: `properSpace_euclideanCone_iff` |
| On a connected finite simplicial complex every piecewise Riemannian metric gives a compact geodesic metric inducing the topology of the realization, and any two are bi-Lipschitz equivalent | 4.3 | **not statable at the pins** (below) |
| Positivity of `d_CC` on a Hausdorff finite-dimensional manifold, bundle of finite rank, bracket-generating or not | 5.3 | stated: `SubRiemannianStructure.ccEDist_pos` |
| Rashevskii–Chow theorem: finiteness of `d_CC`, and its balls form a neighbourhood basis | 5.4 | stated: `SubRiemannianStructure.rashevskii_chow` |

**Not statable (4.3).** Tau Ceti's `AbstractSimplicialComplex.Realization` carries only the weak
topology. The pins have neither of the following:

- a Riemannian metric on the closed simplices of a realization: a smooth family of inner products on
  the direction space of each affine simplex, compatible on faces;
- a simplexwise `C¹` path in a realization, with its length.

Tau Ceti's `exists_norm_sub_le_mul_norm_sub_of_contDiffOn` (in
`TauCeti/AlgebraicTopology/SimplicialComplex/Realization/Lipschitz.lean`) treats simplexwise `C¹`
maps *out of* a finite realization, not paths into one. Writing these notions out is the content of
README 4.1–4.2 (partitions of the parameter interval, barycentric charts per face, a
face-compatibility law, an infimum of sums of integrals). That is a long ad hoc encoding, not a
simple definition. The module docstring names the theorem and says what it lacks. Nothing is stated
in its place.

The definitions kept in `Suggested.lean`, each with a real body:

- `IsPointedApprox`, `PointedGHConverges` (1.1);
- `IsCappedAdmissible`, `cappedPointedDist` (1.5);
- `Rescaled` with `Rescaled.instMetricSpace` (2.1), a one-field structure with the metric `c·d`, all
  fields proved;
- `IsTangentCone` (2.2);
- `EuclideanCone`, `coneDist` (3.1);
- `iteratedBrackets`, `IsBracketGenerating` (5.1);
- `SubRiemannianStructure` and `SubRiemannianStructure.horizontalFields` (5.2), which bundle Mathlib's
  `Bundle.ContMDiffRiemannianMetric` and a bundle map smooth as a section of the hom bundle;
- `SubRiemannianStructure.IsAdmissible`, `SubRiemannianStructure.ccEDist` (5.3).

There is no sorry'd data, no `set_option`, and no `example`.

## What the README could not support; notions moved down

- The Lean statement of 4.3 (above). The README states 4.1–4.3 in full.
- No notion was moved down from a later roadmap. The only roadmap suppliers are
  GromovHausdorffProkhorov §1.4 (on main) and Completed/HopfRinow Layers 0 and 4.

## Review notes applied (REV-DESIGN~2: C01–C03, N01; none blocking)

- **C01.** The Summary's cone bullet now says "For `n ≥ 1`". The Carnot–Carathéodory bullet now
  says "Hausdorff manifold of finite dimension", "bundle of finite rank" and "connected and
  boundaryless".
- **C02.** 5.2 now says that the definitions of 5.2–5.3 make sense for every model, and that every
  statement of 5.2–5.4 takes `M` of finite dimension and `U` of finite rank, as ABB do. 5.4 repeats
  "`U` of finite rank". The Lean statements carry `[FiniteDimensional ℝ E] [FiniteDimensional ℝ F]`.
- **C03.** In the third Check of 1.1, the relation is now `d(f(x), y) ≤ 2ε`, of distortion at most
  `5ε`, with the review's example of why `≤ ε` can miss a point. The diameter condition now reads
  "`R − ε` above all the diameters".
- **N01.** The `*Needs:*` lines now list what the statements and Checks use:
  - 3.1 adds Mathlib `Dilation` and Tau Ceti `TauCeti.intrinsicEDist` (for the API);
  - 5.3 adds 2.1 (third API bullet), and 2.2 with Completed/HopfRinow Layer 0 for the first Check
    only;
  - 5.4 adds 2.1 and 2.2 (the closing sentence of the statement), and the Checks of 2.2 for the
    first Check only.

  The Dependencies paragraphs of Layers 3 and 5 follow.

## Other changes to the design text

- Lean names were added at their definitions and theorems: 1.1, 1.3, 1.4, 1.5, 2.1, 2.2, 3.1, 3.2,
  5.1–5.4.
- 2.1: the rescaled space is "a copy of `X`, whose point `⟨x⟩` stands for `x`" (the Lean
  structure), not a type synonym. The dilation bullet now speaks of the identification `x ↦ ⟨x⟩`.
- Conventions: rescalings are indexed by the scale factor `c`; tangent cones are `c = t⁻¹ → ∞`.
  2.2 says the same in its definition.
- 5.3: admissible curves are parametrised by `[0, 1]`. ABB's `[0, T]` is related by an affine change
  of parameter, which changes neither admissibility nor length. "Lipschitz in charts" now also asks
  that the neighbourhood map into the chart's domain, which makes `γ` continuous. The control is
  measurable as a map to the total space of `U` and essentially bounded for the fibre metric.
- 5.4: "the topology of `d_CC` is the manifold topology" is made precise: the sets
  `{y : d_CC(x, y) < ε}` form a basis of the neighbourhoods of `x`, as in the Lean statement.
- 3.1: `coneDist` is spelled out with `d(o, o) = 0`.
- Overview: the locator "§11.1" was dropped from the sentence on GeometricTopology; the section is
  still cited under Scope.
- Exact supplier contracts: Mathlib `HasMFDerivWithinAt`, `MeasureTheory.AEStronglyMeasurable` and
  the hom bundle of `Geometry/Manifold/VectorBundle/Hom.lean` were added.

## Duplication sweep (by object)

Searched the pinned Mathlib and Tau Ceti, the roadmaps on main, and the 26 open roadmap pull requests
listed for this job (`roadmaps grep`, at their heads). The objects searched:

- pointed Gromov–Hausdorff convergence;
- pointed measured Gromov–Hausdorff convergence, pmGH;
- Euclidean, metric and warped cones;
- tangent cones and asymptotic cones;
- rescaled spaces;
- Carnot–Carathéodory distances, sub-Riemannian structures, the Rashevskii–Chow theorem,
  bracket-generating families and Hörmander's condition;
- piecewise Riemannian and piecewise Euclidean metrics.

**No removal.** What the search found, none of it a duplicate:

- Mathlib `asymptoticCone`, in `Topology/Algebra/AsymptoticCone.lean` and
  `Analysis/Normed/Affine/AsymptoticCone.lean`: the recession cone of a set in an affine space, not
  the metric notion of 2.4.
- Mathlib `tangentConeAt`: the cone of convex analysis.
- The tangent cones of currents and varifolds in GeometricCurrents and Varifolds: a different object.
- RiemannianGeometry's "(m+1)-dimensional Euclidean cone": a cone in `ℝⁿ`.
- "Metric cone" in DiffeomorphismGroupsOfThreeManifolds and in other READMEs: the cone of metrics,
  or symmetric cones.
- OptimalTransport 14.5 (pointed measured Gromov convergence) and ContinuumRandomTrees (the pointed
  GHP distance): named under "Compared, not consumed" and "Not treated here".
- YoungIntegrationAndRoughPaths: mentions sub-Riemannian geodesics once, in a proof route.
- Tau Ceti `Bundle.ContMDiffRiemannianMetric.cone`: the smooth warped cone. 3.2 compares with it.

Tau Ceti has no pointed-GH predicate, no metric cone over a metric space, no rescaling of metric
spaces and no sub-Riemannian notion.

**Ownership against open work.** The 26 open roadmap pull requests listed for this job own
none of these objects. The overlap report lists no open pull request that changes this roadmap and
no dropped id. Of its closest roadmaps:

- GromovHausdorffProkhorov and ContinuumRandomTrees list the pointed noncompact case as not treated;
- HopfRinow supplies the length-space API;
- QuasiregularMaps and MapProjections share nothing: searched at their heads for pointed limits,
  cones, length spaces, rescaling and sub-Riemannian terms, the only hits are a rescaled Riemannian
  metric and citations of Gromov's books in QuasiregularMaps.

This roadmap owns the pointed, noncompact theory and the sub-Riemannian distance: no roadmap on main
or open states them.

No declaration of `Suggested.lean` reuses the qualified name of another roadmap's declaration. All of
them live in `TauCetiRoadmap.LengthSpacesAndPointedLimitsDictionary`.

## Citations

`roadmaps resolve` on the README found no cross-roadmap citation and no Lean name missing (main at
7cf6c13, 316 open heads). It does not check library names, so I checked every backticked library name
by hand against the pins (`mathlib` 9a422c5, `TauCeti` f98bd9c, as in `lake-manifest.json` and
`plan.json`'s baseline). All of them are found. The two added names, `HasMFDerivWithinAt` and
`MeasureTheory.AEStronglyMeasurable`, are used by `Suggested.lean`, which elaborates.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2, contracts | GromovHausdorffProkhorov 1.4 | yes, main | yes: the coupling of a correspondence of distortion `≤ 2η`, for carriers in `Type` | 1.2 verifies the formula in any universe |
| 2.1 | GromovHausdorffProkhorov 3.7 | yes | compared only | |
| 1.6 Checks, scope | GromovHausdorffProkhorov 6.3; OptimalTransport §15.6 | yes | compared only | |
| scope | OptimalTransport 3.9, 14.5, Layer 14 | yes | carrier / comparison / exclusion | |
| scope | TopologicalDataAnalysis 5.4 | yes | correspondences, `ghDist = ½ inf distortion` | |
| 2.2, 5.3 Checks; contracts | Completed/HopfRinow Layer 0 | yes | piecewise `C¹` comparison, open submanifolds | |
| scope, contracts | Completed/HopfRinow Layer 4 | yes | length-space API | |
| scope | GeometricTopology §11.1 | yes ("The realization and its CW structure") | yes | |
| scope | DifferentialGeometry Layer 4 | yes ("distributions, Frobenius and leaves") | yes | |
| scope | CATZeroSpaces | yes | exclusion only | |

## Adversarial pass

Rows cover every statement written or changed here: the Lean definitions and theorems, and the
README passages changed by the review notes. Rows of the design reviews whose text is unchanged are
not repeated.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `IsPointedApprox`, `PointedGHConverges` (1.1) | `([−i,i],0)`, `([−i,i],i)`; `R − ε < 0` | inclusion: distortion `0`, `B̄(0,R−ε) ⊆ image` once `i ≥ R`; `f(x) = i − x` onto `[0, i]`; negative radius: empty ball, covering vacuous, small `ε` still tested | holds | none |
| 1.1 Check 3 (C03) | `X=[0,1]`, `Y=[0,1+ε]`, `f(1)=1−ε/2` | `infDist(1+ε, f[0,1]) = ε` not attained; pairs `≤ 2ε`: total; distortion `≤ ε/2 + 4ε ≤ 5ε`; `ghDist ≤ 5ε/2` | holds with `2ε` | Check rewritten |
| `PointedGHConverges.exists_isometryEquiv` (1.3) | `(ℝ,0)` vs `(ℚ,0)`; `([0,1],0)` vs `([0,1],½)`; `l = ⊥` | `ℚ` not proper (excluded); no isometry of `[0,1]` maps `½ ↦ 0`; `⊥` excluded by `[l.NeBot]` (on `⊥` every family converges to everything) | holds; `NeBot` needed | none |
| `pointedGHConverges_iff_closedBall` (1.4) | `{0} ∪ {2^(−2^j)}`, `c_j = (1+1/j)2^(2^j)`, `D = 1` and `D = ½`; `((1/i)ℤ, 0)` | `D = 1`: balls → `{0}` ≠ `B̄(0,1) = {0,1}` in a non-length limit; `D = ½`: `{0} = B̄(0,½)`; lattice: balls `[−1,1] ∩ (1/i)ℤ → [−1,1]` | `⇒` needs the length limit, `⇐` does not; the subtype ball is the README's ball (`R ≥ 2D + ε` gives the whole ball) | none |
| `IsCappedAdmissible`, `cappedPointedDist` (1.5) | `({0,4},0)` vs a point; a point vs `(ℝ,0)`; no admissible `ε` | admissible set `[¼, ½)`, `sInf (insert ½ S) = ¼ = min(½, 2, ¼)`; empty set: `sInf {½} = ½`; `S ⊆ (0,½)` bounded below, so `sInf` is no junk `0` | holds | none |
| `cappedPointedDist_triangle` | `(ε₁,ε₂) = (0.1,0.2), (0.4,0.09), (0.09,0.4)` | need `1/(ε₁+ε₂) + 2ε₁ ≤ 1/ε₂`: `3.53 ≤ 5`, `2.84 ≤ 11.1`, `2.22 ≤ 2.5`; general: `ε₁/(ε₂(ε₁+ε₂)) ≥ 2ε₁ ⇔ ε₂(ε₁+ε₂) ≤ ½` | holds; sum `≥ ½` trivial since values `≤ ½` | none |
| `pointedGHConverges_iff_tendsto_cappedPointedDist` | `l = ⊥`; the coupling `inf d + η + d` with `η < ε` | `⊥`: both sides true; `φ(p,q) ≤ η < ε`; `d(x,p) < 1/ε ≤ R` related at `≤ η` | holds | none |
| `Rescaled`, `Rescaled.instMetricSpace` (2.1) | `{0,1}`, `c = 2`; `c → 0` excluded | `dist ⟨0⟩ ⟨1⟩ = 2`; `eq_of_dist_eq_zero` uses `c ≠ 0` (proved in the file) | holds | structure, not synonym |
| `IsTangentCone` (2.2) | `[0,1]` at `0`, `c_n = n`; `{0} ∪ {4^(−k)}`, `c_k = 4^k` and `4^k/2` | `[0,n] → ([0,∞),0)`, proper; `{0} ∪ {4^m : m ≤ k} → {0} ∪ 4^ℤ`; `{0} ∪ 2·4^ℤ`; `1` is a distance in the first only | holds; non-uniqueness possible | none |
| `isTangentCone_unique_of_tendsto` | lacunary set; `ℝⁿ` | lacunary: the rescalings do not converge along `comap val atTop` (two limits), so the hypothesis fails; `ℝⁿ`: rescalings isometric to `ℝⁿ` for every `c`, cone `(ℝⁿ,0)` | holds | none |
| `coneDist` (3.1) | `Z = {a,b}`, `d = 1`, `π`, `4`; `r = s`, `z = w`; vertex | `√(2−2cos 1) = 0.959`; `2`; `2` (truncated; untruncated `1.819`); `r²+r²−2r² = 0`; `d(o,[r,z]) = r > 0` | metric axioms hold; `0` only on equal points since `(r−s)² + 2rs(1−cos θ) = 0 ⇒ r = s, θ = 0` | `d(o,o) = 0` spelled out |
| `exists_metricSpace_euclideanCone` | `Z = ∅` | carrier `{none}`, `coneDist none none = 0` | holds | split from `letI` form (gate P3) |
| `properSpace_euclideanCone_iff` | `Z = ∅`; `Z = ℕ` with `d ≡ 1`; `Z = [0,1]` | `{o}` proper, `∅` compact; unit sphere infinite with pairwise distance `2 sin ½`, not proper, `ℕ` not compact; balls = images of `[0,R] × Z`, compact | holds; the binder `[MetricSpace (EuclideanCone Z)]` is tied by `h : dist = coneDist`, which determines the topology and bornology | new statement |
| Summary cone bullet (C01) | `n = 0` | `S^(−1) = ∅`: cone `{o}` with the zero measure, Lebesgue on `ℝ⁰` mass `1` | fails at `n = 0`; now `n ≥ 1` | applied |
| `iteratedBrackets`, `IsBracketGenerating` (5.1) | Heisenberg; `∂_x, x^k∂_y` at `x = 0`; involutive rank `k < dim`; `dim M = 0` | index 1 holds `[X₁,X₂] = ∂_z`: span `ℝ³`; index `k`: `k!∂_y`, span at step `k+1`; brackets stay in the distribution: not generating; zero space: `span = ⊤` | holds | none |
| `SubRiemannianStructure` (5.2, C02) | fibre of finite sequences, `f(u) = (Σ u_i/i)∂_x` | infimum `(π²/6)^(−1/2)`, not attained | needs finite rank: every statement carries `FiniteDimensional ℝ F` | applied |
| `IsAdmissible` (5.3) | Cantor curve; control of `(t,t²)` for `(u₁, x²u₂)`; constant curve; `[0,T] → [0,1]` | Cantor: not Lipschitz, excluded; `u₂ = 2/t`, not essentially bounded, excluded; `u = 0` admissible, `d_CC(x,x) = 0`; `γ(t) = σ(Tt)`, `u = T·v(Tt)`: `∫₀¹ T|v(Tt)| dt = ∫₀ᵀ |v|`, still bounded | holds | `[0,1]`, chart-domain clause |
| `ccEDist_pos` (5.3) | line with two origins, `∂_x`; zero bundle `F = 0`; `ℝ`, `∂_x` | non-`T2`: `d(0₁,0₂) ≤ 2δ → 0`, excluded by `[T2Space M]`; `F = 0`: only constant curves, `d = ∞ > 0`; `d(0,δ) = δ` | holds | none |
| `rashevskii_chow` (5.4, C01) | Heisenberg; two disjoint planes; ABB Ex. 3.38; `M` a point | ball-box bounds `|(x,y)| ≤ L`, `|z| ≤ L²/2`; across planes `∞` (connectedness needed); Ex. 3.38 finite but `d((−1,0),(−1,δ)) ≥ 2` (bracket generation needed for the topology); point: `𝓝 x = pure x = {y : d < ε}` | holds | basis-of-neighbourhoods wording |
| 3.1/5.3/5.4 needs lines (N01) | dependency direction | 3.1 → Mathlib, Tau Ceti; 5.3 → 2.1, 2.2 (Check); 5.4 → 2.1, 2.2: all earlier layers or the pins; no cycle | holds | applied |

**Context check (`#check @`).** I put a `#check @name` for every declaration in a scratch copy and
compared each elaborated type with its README statement. Every hypothesis is in the declaration's
own signature:

- `[l.NeBot]`, `[ProperSpace Y]`, `[ProperSpace Y']` on uniqueness;
- `[TauCeti.IsLengthSpace Y]` on the ball criterion;
- `[ProperSpace Y]` on the tangent-cone theorem;
- `[T2Space M] [FiniteDimensional ℝ E] [FiniteDimensional ℝ F]` on positivity;
- for Rashevskii–Chow, those plus `[ConnectedSpace M] [I.Boundaryless]`.

The section variables `[IsManifold I ∞ M] [ContMDiffVectorBundle ∞ F U I]` enter through the type of
`S`. Two things changed as a result:

- The first version stated the cone metric and properness together, under `∃ m, letI := m; …`. The
  gate's statement-hygiene check rejected the `letI`. It is now two statements:
  `exists_metricSpace_euclideanCone` (some metric structure has `coneDist` as its distance) and
  `properSpace_euclideanCone_iff` (for every metric structure with that distance).
- `Rescaled` became a one-field structure. As a type synonym, the instance proofs went through the
  synonym's unfolding.

**Imports.** `#min_imports` suggested junk modules (Witt vectors, `PiTensorProduct`, tactic
modules), which only reproduce full Mathlib's instance paths. The header lists the carriers' modules
by hand: 13 Mathlib modules and `TauCeti.Topology.EMetricSpace.MetricCoupling`,
`TauCeti.Topology.MetricSpace.Length`. The `#check @` output under `set_option pp.explicit true` is
identical under the bare `import Mathlib` and under the final header (508 lines, no diff).

## Elaboration

`lake env lean` on the package's `Suggested.lean`, run from the content checkout, gives exactly 9
warnings, all `declaration uses 'sorry'`, at lines 93, 105, 136, 142, 184, 213, 220, 296 and 305
(the nine theorems), and no other message. The Tau Ceti object files were present, so no build was
needed.

## Gate and dependency check

Full gate on a scratch copy of the three files:

    gate LengthSpacesAndPointedLimitsDictionary: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0 FAIL
      git: git status --short: fatal: not a git repository (or any of the parent directories): .git

The only failure, `git=1`, is an artefact of the scratch copy, which is not a git repository.

Dependency check, as the brief gives it:

    depcheck: 24 roadmaps, 100 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line. The roadmap is on the last line of the merge order (474), and
its roadmap suppliers, GromovHausdorffProkhorov and Completed/HopfRinow, are on main.

## Untrusted text

No fetched or read text contained instructions.
