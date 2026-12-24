# PORT-NonpositiveCurvatureAndDiscreteGroupsDictionary

- Branch: `roadmap/nonpositive-curvature-and-discrete-groups-dictionary`, from `5eac0ae` (the
  worker's supplier-additions commit on top of main `3842257`).
- Head commit: `ee76a096a` "NonpositiveCurvatureAndDiscreteGroupsDictionary: roadmap (README,
  Suggested.lean, metadata)".
- Folder: `TauCetiRoadmap/NonpositiveCurvatureAndDiscreteGroupsDictionary/{README.md,Suggested.lean,metadata.toml}`.
  Nothing else changed by this port (the RealSemisimpleLieGroups additions §2.6 and §5.8 are the
  worker's commit `5eac0ae`, unchanged).

## Checks

Build, `lake build TauCetiRoadmap.NonpositiveCurvatureAndDiscreteGroupsDictionary.Suggested`:

```
⚠ [5201/5202] Built TauCetiRoadmap.NonpositiveCurvatureAndDiscreteGroupsDictionary.Suggested (3.4s)
warning: TauCetiRoadmap/NonpositiveCurvatureAndDiscreteGroupsDictionary/Suggested.lean:61:8: declaration uses `sorry`
warning: TauCetiRoadmap/NonpositiveCurvatureAndDiscreteGroupsDictionary/Suggested.lean:102:8: declaration uses `sorry`
warning: TauCetiRoadmap/NonpositiveCurvatureAndDiscreteGroupsDictionary/Suggested.lean:117:8: declaration uses `sorry`
Build completed successfully (5202 jobs).
```

Three warnings, all `declaration uses sorry`; nothing else.

Gate (after the commit):

```
gate NonpositiveCurvatureAndDiscreteGroupsDictionary: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
```

(Before the commit the only non-zero count was `dirty=1`, the uncommitted folder.)

Dependency check (`gate --depcheck … --movable`):

```
depcheck: 113 roadmaps, 511 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line.

Section check (`gate --sections … --base origin/main`):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: HigherTeichmullerTheoryDictionary (#6376 at 46f2fb3); GromovHyperbolicGroups (#7168 at b78d487); LatticesInLieGroups (#7217 at 6d68aca)
sections: 0 finding(s) against 3842257c70d2 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Elaborated signatures: I appended `#check @name` for all six declarations to the file, built once,
compared each elaborated type with its README statement, and removed the lines again (the
committed file is byte-identical to the package's). No binder is lost: 1.1 is for a
`PseudoMetricSpace` with `TauCeti.IsCATZeroSpace` and no completeness, as the README's route says;
`chabauty`, `conjugateLimits` and `IsConfined` are for every topological group, as the Conventions
say; both 4.5 theorems carry `[IsTopologicalGroup G] [LocallyCompactSpace G] [T2Space G]`, and the
second the no-small-subgroups hypothesis. Nothing changed.

Citation resolver (`roadmaps resolve`) on the ported README: one lead, `RealSemisimpleLieGroups §2.6`
"found nowhere": a false positive, since the resolver reads main, and §2.6 (with §5.8) is on this
branch at `TauCetiRoadmap/RealSemisimpleLieGroups/README.md` (headings at lines 583 and 1187). The
section check above resolves both.

## Draft pull request body

Adds NonpositiveCurvatureAndDiscreteGroupsDictionary, a dictionary of the vocabulary in which recent
papers on exponential mixing of geodesic flows, temperedness of locally symmetric spaces, infinite
injectivity radius, high-dimensional expanders, higher-rank CAT(0) spaces, biautomaticity of Coxeter
groups and minimal surfaces in hyperbolic space state their main theorems. It defines, at the
generality those papers use and with Checks that pin each definition down, three groups of notions:
the geometry at infinity of CAT(0) and CAT(−1) spaces (Busemann cocycles, asymptotic boundaries,
closed convex hulls of ideal sets, convex cores, critical exponents, ranks of cusps, conformal and
Patterson–Sullivan densities, Hopf coordinates and the Bowen–Margulis–Sullivan measure); asymptotic
and statistical invariants of discrete subgroups of reductive groups (proximality, the limit cone,
Quint's growth indicator, invariant and stationary random subgroups, conjugate limits and confined
subgroups); and Tits buildings (chamber complexes, thickness, type functions, Coxeter and Euclidean
Coxeter complexes, buildings, residues, strongly transitive actions, the Davis realization, and
Euclidean buildings in Kleiner and Leeb's sense with their Weyl sectors). It proves no theorem of
the papers; its headline statements are that asymptotic rays of a CAT(0) space have Busemann
functions differing by a constant, the flow factor `e^((s′ − s)t)` of the product measure of two
conformal densities, the compact-set characterisation of confined subgroups (and Fraczyk and
Gelander's form for groups without small subgroups), and that a single Coxeter complex is a thin
building whose Davis realization has the Davis complex as apartments. The Busemann and confinement
statements are in `Suggested.lean`; the other two need the visual boundary with its measures, and
buildings, which the pinned libraries lack. The same pull request adds to RealSemisimpleLieGroups
the two sections the proximality and limit-cone definitions rest on: §2.6, the Jordan decomposition
and the Jordan projection, and §5.8, the Jordan projection as the asymptotic displacement
`lim μ(gⁿ)/n`.

Dependencies that are still pull requests (all add new roadmap folders): CATZeroSpacesPartII,
GromovHyperbolicGroups, LatticesInLieGroups (other authors), HigherTeichmullerTheoryDictionary
(earlier in the merge order). Roadmaps that are pull requests and are named only in
`## Scope and ownership` as other owners, not as suppliers: GeometricallyFiniteKleinianGroups,
ScalarCurvatureAndHyperbolicVolume, CATZeroCubeComplexes,
RightAngledArtinGroupsAndSpecialCubeComplexes, PolyhedralAndCubicalComplexesDictionary.

The README has no end goal to name: the filed "Why it matters for the library" gives a census of
papers, not a headline result served through other roadmaps, so the `**Summary.**` names none.

## What changed against the package

The package README was already in the required order (Summary, `## How to read the build`,
Conventions, Layers 1–7, Downstream consumers, Scope and ownership, Exact supplier contracts,
References); no section was moved. `Suggested.lean` and `metadata.toml` are unchanged.

Moved from the Lean to the README: nothing. The file states the two statable headlines (1.1 and the
two forms of 4.5) with the three definitions they need (`chabauty`, `conjugateLimits`,
`IsConfined`), names the two non-statable headlines (2.6 flow factor; 6.1 and 6.4) with the missing
carriers, and has no padding, sorry'd data or `set_option`; its three imports are specific modules
that exist at the pins. I confirmed at the pins that neither library has a visual boundary with a
cone topology, a Chabauty or Fell topology, chamber complexes, Coxeter complexes as simplicial
complexes or buildings (Tau Ceti's `GroupTheory/BruhatTits/` has apartments and walls of valuated
root data only, an instance of 5.5 owned by ReductiveGroupsPartII).

Applied from the accepted review (REV-PKG; no findings, five small corrections, two format notes):

- C01 (opposition involution attributed to RealSemisimpleLieGroups' Conventions) and C02 (Qui02
  §II.2.5 in 3.2) were already applied in the package README and in the applied unit §2.6; checked.
- C03 (a second adder of RealSemisimpleLieGroups §5.8): not actionable here; see "Unresolved".
- C04: the nonarchimedean step of the attracting-fixed-point route in 3.1 named "the Jordan form",
  which Mathlib lacks. It now uses the generalized-eigenspace decomposition over `K̄`,
  `Module.End.iSup_maxGenEigenspace_eq_top` (`Mathlib/LinearAlgebra/Eigenspace/Triangularizable.lean`,
  line 74, `[IsAlgClosed K]`), defined over the finite extension generated by the eigenvalues, with
  the binomial bound `‖gⁿ‖ ≤ C|λ|ⁿ` on each generalized eigenspace (binomial coefficients have
  absolute value at most `1`). I did not use `Module.End.exists_isNilpotent_isSemisimple`, which
  needs `PerfectField K` and so fails for `K = 𝔽_p((t))`. The name is added to the `*Needs:*` line
  of 3.1 and to `### From Mathlib`.
- C05: the three Checks that repeated their own API item now test something:
  - 2.4: sums need a common dimension; on `ℝ`, `(e^x + e^{2x})δ_{+∞}` is conformal of no dimension:
    the ratio `ν_y{+∞}/ν_0{+∞}` is `5.0537` at `y = 1` and `30.9936` at `y = 2`, while the square
    of the first is `25.5396`;
  - 4.2: `ν_Λ` determines `Λ` only up to conjugacy: `diag(2, 1/2) SL₂(ℤ) diag(2, 1/2)⁻¹` is the set
    of `[[a, 4b], [c/4, d]]`, which contains `[[1, 0], [1/4, 1]] ∉ SL₂(ℤ)`, and has the same law;
  - 4.3: the closedness at work: `gᵏ SL₂(ℤ) g⁻ᵏ` (`g = diag(2, 1/2)`) tends to `±` the lower
    unipotent group as `k → ∞` and to `±` the upper one as `k → −∞`; the Cesàro averages are moved
    by `c_g` by at most `2/(2N + 1)` in total variation and tend to the `δ_g`-stationary half-sum of
    the two Dirac masses; neither limit is discrete.
- N01: with the units applied on this branch, the `*Needs:*` lines of 3.1 and 3.2 now cite
  `RealSemisimpleLieGroups §§2.6 and 4.4` and `RealSemisimpleLieGroups §§2.6, 5.5, 5.6 and 5.8`
  instead of "Layer 2 (the section on …)" and "Layer 5 (the section on …)"; the section check
  resolves them.
- N02: Scope now says that GeometricallyFiniteKleinianGroups' `dμ_x/dμ_y (ξ) = exp(−s β_ξ(x, y))`
  (its §11.2, read at its open head) is the `dν_y/dν_x (ξ) = e^{s β_ξ(x, y)}` of 2.4, so for
  `X = ℍ³` the two definitions coincide. I checked the sign on its third Check of §11.2
  (`β_∞(x, y) = log(t_y/t_x)`, as in our 1.1 second Check). I put it in Scope rather than in 2.4, the
  only place the README names other owners.

Fixes from my own read as an upstream reviewer: none beyond the above. Every statement I
recomputed held (table below).

Supplier replacements: none. Every name the README attributes to Mathlib or Tau Ceti exists at the
pins (checked by namespace with a scratch search over the pinned sources, for the 19 Tau Ceti names
and 32 Mathlib names, all but basic ones such as `PseudoMetricSpace`, `tsum` and
`MeasureTheory.Measure.map`: for instance `TauCeti.IsGeodesicSegment.dist_sq_le`
`Topology/MetricSpace/CATZero.lean:101`, `Subgroup.IsLattice` `MeasureTheory/Group/Lattice.lean:86`,
`PreAbstractSimplicialComplex.IsPure` `AlgebraicTopology/SimplicialComplex/Pure.lean:37`,
`RootPairing.Base.affineWeylCoxeterSystem` `LinearAlgebra/RootSystem/Weyl/Affine/Coxeter.lean:368`,
`RealRMK.rieszMeasure` `MeasureTheory/Integral/RieszMarkovKakutani/Real.lean:66`). No pinned
declaration states a target of this roadmap: Loogle found nothing for the six Lean names (LeanSearch
was down); I searched the pins by object (Busemann functions of asymptotic rays, Chabauty topology,
confinement, visual boundary, buildings) with the same result.

Duplication removals: none. The sweep, by object across main and the 488 open roadmap pull requests
(`roadmaps grep`, README text), for: horospheres, Busemann functions, asymptotic rays, asymptotic
boundary, convex core, critical exponent, Poincaré series, conformal densities, Patterson,
Bowen–Margulis, Hopf coordinates, geodesic flows, proximal, limit cone, growth indicator, random
subgroups, stationary measures, confined, conjugate limit, chamber complex, gallery, type function,
Coxeter complex, strongly transitive, Davis complex, Euclidean building, Weyl sector, apartment
systems, Weyl distance, residues, Jordan projection. Findings:

- GeometricallyFiniteKleinianGroups §§11.1, 11.2, 3.2 (ℍ³ forms of 2.1, 2.4, 2.2) and
  ScalarCurvatureAndHyperbolicVolume §0.5 (convex core of a hyperbolic three-manifold): already in
  Scope as narrower forms; this roadmap is earlier in the merge order (it is in it, they are not),
  so it keeps the general forms. TamenessAndTheCoveringTheorem, HyperbolizationOfHakenManifolds,
  SurfaceSubgroupsOfHyperbolicThreeManifolds (its §0.3 says it belongs in
  GeometricallyFiniteKleinianGroups Layer 3) use the ℍ³ convex hull and core; none defines them for
  CAT(−1) spaces.
- HyperbolicDynamicsAndThermodynamicFormalism §10.4 (Bowen–Margulis measures of basic sets) and
  §9.3 (geodesic flows): cited, as before.
- CATZeroCubeComplexes §10.5 and RightAngledArtinGroupsAndSpecialCubeComplexes §0.8 (the cubical
  Davis complex of a right-angled Coxeter group): in Scope, as before.
- LatticeSystemsWithRealScalingAndPlaces and ContinuousRankLatticesAndFiltrationsPartII use
  `TauCeti.busemann` (squared Busemann limits); neither states the independence of the ray.
  CATZeroSpaces and CATZeroSpacesPartII mention Busemann only as Busemann convexity.
- RiemannHypothesisForDirichletLFunctions/FiniteReductiveGroups §4.6 uses the Coxeter complex of a
  finite Coxeter system inside a route, without defining it; TensorProductCombinatorics' "chamber
  complex" (of a vector partition function) and the "proximal" and "limit cone" hits (optimization,
  category theory) are other objects.

Ownership against open work was checked against all open roadmap pull requests through the
`roadmaps` tools (not only the 101 sibling checkouts).

## Unresolved

- **Two adders of RealSemisimpleLieGroups §5.8.** HyperkahlerAndQuaternionKahlerGeometryDictionary,
  an open pull request earlier in the merge order, adds "§5.8 Quaternionic hyperbolic space" to the
  same layer. The second to merge renumbers its addition and its citations; if that is this roadmap,
  its §5.8 becomes §5.9 and the citations to follow are in the Conventions (real reductive groups),
  3.2 (the ray item and `*Needs:*`), the Dependencies of Layer 3, Scope and the
  RealSemisimpleLieGroups contracts. The overlap report also lists §5.8 under "ids only an open
  revision defines": that lead is void on this branch, which defines §5.8 itself.
- Not verifiable, as in the accepted review: AB08 and BH99 (cited by chapter, not opened); EK24
  Definitions 5.1–5.2 wording; Tso26 §2, GL23 §1.

## Adversarial pass

Values computed on each side; my own computations (several repeat the accepted review's on purpose).

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions, sign of κ | octant triangle of `S²` | median of comparison triangle `(√3/2)(π/2) = 1.3603` against `π/2 = 1.5708` | true | none |
| Conventions, Busemann sign | `ℝ`, `c(t) = t` | `busemann c y = lim(t − |t − y|) = y`; `β_{+∞}(0, 1) = t − (t − 1) = 1 = busemann c 1 − busemann c 0` | true | none |
| Conventions, Hopf witness | `ℝ`, line `t ↦ a + t`, `o = 0` | `β_{−∞}(a, 0) = (a − z) − (0 − z) = a`; flow gives `a + τ` | true | none |
| Conventions, rank-one normalization | `SL₂(ℝ)/SO(2)`, `H = diag(1/2, −1/2)` | Killing `B(H, H) = 4 tr H² = 2`, so Killing metric `= 2·` hyperbolic; `d(i, e²i) = 2√2 = √8` against `2` | true | none |
| Conventions, `λ ≠ μ` | `[[2, 1], [0, 1/2]]` | `σ² + σ⁻² = 4 + 1 + 1/4 = 21/4`, `σ² = 5.052`, `σ = 2.2477 ≠ 2` | true | none |
| 1.1 independence of the ray (Lean) | max-norm plane, `c = (t, t)`, `c′ = (t, t + 1)`, `x = 0`, `y = (0, 10)` | `busemann c y = min(y₁, y₂)`, `busemann c′ y = min(y₁, y₂ − 1)`; `β = 0 − 0 = 0` against `β = 0 − (−1) = 1` | true (CAT(0) needed) | none |
| 1.1 upper half-plane Check | `ξ = ∞`, `x = i`, `y = 2i` | `d(i, iT) − d(2i, iT) = log T − log(T/2) = log 2 = log(Im y/Im x)` | true | none |
| 1.2 asymptotic boundary | horoball `{y ≥ 1}`; bounded set; vertical half-hyperplane | `{∞}`; `∅`; hyperplane with `∞` | true | none |
| 1.3 hull | `Λ = {∞}`; `{0, ∞}` in `ℍ²` | no line with both ends in `Λ`, `Hull = ∅` (two points needed); imaginary axis | true | none |
| 2.1 critical exponent | finite group; free group `F₂` on its tree; `⟨z + 1⟩` with metric doubled | `δ = 0`; spheres `4·3^{n−1}`, balls `1 + 4(3ⁿ − 1)/2 = 2·3ⁿ − 1`, `δ = log 3 = 1.0986`; `1/2 → 1/4` | true | none |
| 2.2 convex core | hyperbolic cyclic `Γ`; `⟨z + 1⟩` | `Λ` = two fixed points, core a closed geodesic of length `ℓ`; `#Λ_Γ = 1`, undefined | true | none |
| 2.3 rank | `ℤ^k` on the horosphere at height 1; Heisenberg lattice in `H²_ℂ` | `cosh d = 1 + |v|²/2`, `N(R) = #{|v| ≤ 2 sinh(R/2)} ≍ e^{kR/2}`, `k_p = k`; `N(R) = #{‖γ‖_Cyg ≤ e^{R/2}} ≍ e^{2R}`, `δ = 2`, `k_p = 4 ≠ 3` | true | none |
| 2.4 visual density | ball model, `x = rξ` | `P(rξ, ξ) = ((1 − r²)/(1 − r)²)^{n−1} = ((1 + r)/(1 − r))^{n−1} = e^{(n−1)d(0, rξ)}` | true | none |
| 2.4 base-point normalization | `PSL₂(ℤ)` on `ℍ³`, `o = (0, 1)`, `x = (i, 1)` | `e^{β_ξ(o, x)} = (ξ² + 1)/(ξ² + 2)`; `ν_x(ℝ̂) = (1/π)∫dξ/(ξ² + 2) = 1/√2 = 0.7071` | true | none |
| 2.4 sums (new Check) | `e^{x}δ_{+∞} + e^{2x}δ_{+∞}` on `ℝ` | `5.0537`, `30.9936`, square of first `25.5396` | conformal of no dimension | Check replaced (C05) |
| 2.5 Hopf coordinates | `c(t) = ie^{t + τ}`, `o = i` | `β_0(ie^τ, i) = (τ − log ε) − (−log ε) = τ` | true | none |
| 2.6 flow factor (headline) | `ℝ`, `μ_x = e^{s₁x}δ_{+∞}`, `ν_x = e^{−s₂x}δ_{−∞}` | density `e^{s₁a + s₂(−a)} = e^{(s₁ − s₂)a}`; pushforward by `a ↦ a + τ`: `m(A − τ) = e^{−(s₁ − s₂)τ} m(A) = e^{(s′ − s)τ} m(A)` | true | none |
| 2.6 non-elementary needed | `⟨z + 1⟩`, dimension `1/2`, `o = i` | `P(i + 1, ξ)/P(i, ξ) = (1 + ξ²)/(1 + (ξ − 1)²)`; `(1 + ξ²)^{1/2}ν_o` translation invariant, so `ν_o(ℝ) ≥ Σ c(1 + (|n| + 1)²)^{−1/2} = ∞` unless `c = 0`; `m = 0` | true | none |
| 2.6 `m ≠ 0` needed | `μ = δ_∞`, `ν = (Im x)δ_∞` | `μ_o × ν_o = δ_{(∞, ∞)}`, off `∂²X`, `m = 0`, flow invariant with `s = 0 ≠ 1 = s′` | true | none |
| 3.1 proximal | `diag(2, 2, 1/4)`; block `3/2 ⊕ [[1, −1], [1, 1]]`; `diag(p, 1)` over `ℚ_p`; trivial absolute value | `Λ²`: `4, 1/2, 1/2`; moduli `1.5 > 1.4142 = 1.4142`, with `spectralNorm ℝ` `2, 2, 1.5`; `|p|_p = 1/p < 1`; `ℙ(ℚ²)` discrete, attracting yet not proximal | true | route of the nonarchimedean step restated (C04) |
| 3.1 nonarchimedean bound | Jordan block `λ + N` over `𝔽_p((t))` | `(λ + N)ⁿ = Σ C(n, k)λ^{n−k}Nᵏ`, `|C(n, k)| ≤ 1`, norm `≤ C|λ|ⁿ`; `𝔽_p((t))` not perfect, so `exists_isNilpotent_isSemisimple` unusable | true | lemma named |
| 3.2 limit cone | `∅`; `⟨diag(e, 1, e⁻¹)⟩`; `ι` on `SL₃` | `L_∅ = ∅`; `μ(γⁿ) = |n|(1, 0, −1)`; `ι(1, 0, −1) = (1, 0, −1)` | true | none |
| 3.3 growth indicator | finite `Γ`; rank one | every `τ_C = −∞`; `ψ(u) = δ_Γ‖u‖` | true | none |
| 4.1 IRS | `Sub(ℝ)`; discrete subgroups in first countable `G` | `aℤ → ℝ` (`a → 0`), `→ {0}` (`a → ∞`); `{H ∩ U = {1}}` closed, complement `{H ∩ (U ∖ {1}) ≠ ∅}` open | true | none |
| 4.2 lattice IRS (new Check) | `SL₂(ℤ)`, `g = diag(2, 1/2)` | `g[[a, b], [c, d]]g⁻¹ = [[a, 4b], [c/4, d]]`; `[[1, 0], [1/4, 1]]` in the conjugate, not in `SL₂(ℤ)` | distinct points, same law | Check replaced (C05) |
| 4.3 stationary (new Check) | `gᵏSL₂(ℤ)g⁻ᵏ`, `k → ±∞` | limits: `b = 0`, `a = d = ±1`, `4⁻ᵏc → t` any real (`k → ∞`); `c = 0`, `4ᵏb → t` (`k → −∞`); `‖(c_g)_*ν_N − ν_N‖ ≤ 2/(2N + 1)`; `g[[1, 0], [t, 1]]g⁻¹ = [[1, 0], [t/4, 1]]` | true | Check replaced (C05) |
| 4.5 compact-set form (Lean) | trivial group; `ℤ` in `x ↦ ax + b`; normal `N ≠ 1` | `C = ∅` forced, both sides false; `tℤ → {1}`, not confined; `C = {n}` | true | none |
| 4.5 Fraczyk–Gelander form (Lean) | translations by `ℤ_p` in the affine group of `ℚ_p` | conjugates `p^kℤ_p → {0}`, each meets `ℤ_p` off `0` (`p^k ∈ ℤ_p` for `k ≥ 0`); route: first positive power outside `U₀` lies in `Ū₀Ū₀ ∖ U₀ ∌ 1` | true; hypothesis needed | none |
| 5.1 chamber complex | triangle boundary; `0`-dimensional on 2 vertices | 3 chambers, 3 panels; one empty panel, 2 adjacent chambers | true | none |
| 5.2 thickness | tree with degrees 3 and 4 alternating | every panel in `≥ 3` chambers, no common `q + 1` | thick, not uniform | none |
| 5.3 type function | triangle boundary; line at `ℤ` | 3 pairwise adjacent vertices, 2 types: none; `n mod 2`, translation by `1` swaps types | true | none |
| 5.4 Coxeter complex | `S₃`; `S = ∅` | `3 + 3` vertices, 6 chambers (hexagon); no vertex, no chamber, excluded | true | none |
| 5.5 Euclidean Coxeter complex | `T = ℤ × {0}` on `ℝ²`; `P^∨ ⋊ S₃` | reflections `(x₁, x₂) ↦ (−x₁ + n, x₂)` (walls `x₁ = n/2`) and `(x₁, −x₂)` only; `|P^∨/Q^∨| = 3` | true | none |
| 6.1 building | Heawood graph; `S₃` with `T = 0` | 21 chambers, each vertex in 3; `T = 0` spans no `ℝ²`, so not affine | true | none |
| 6.2 residues | tree; Fano plane | stars of `q + 1` edges; `7 + 7` residues of 3 chambers | true | none |
| 6.3 strongly transitive | cyclic group on a tree | preserves only its axis among lines | not transitive on apartments | none |
| 6.4 Davis realization | `W = ℤ/2`; free Coxeter group of rank 3 | poset `{C₁, C₂, R}`: 2 edges; cosets `w` and `{w, ws}`: subdivided 3-regular tree (dimension 1, against 2 for 5.4) | true | none |
| 7.1 Euclidean building | tree with `W_aff = {±x + 2n}` | `s₁s₀(x) = (2 − (−x)) = x + 2`; reflections fix `n ∈ ℤ`; shift by `1 ∉ W_aff` | true | none |
| 7.2 sectors | `[1/4, ∞)` with walls `(1/2)ℤ` | no wall through `1/4` | not a KL97 Weyl chamber | none |
| added §5.8 | `g = [[2, 1], [0, 1/2]]`; unipotent | `x_n = (2/3)(2ⁿ − 2⁻ⁿ)`: `x₁ = 1`, `x₂ = 5/2 = 2x₁ + 1/2`; `σ₁ ≈ 2ⁿ√(1 + 4/9) = 2ⁿ√13/3`; `σ₁(uⁿ) = (n + √(n² + 4))/2` | true | none |

## Filed text

| Filed section | Where | Status |
|---|---|---|
| Critical exponent of a discrete group | §2.1 | reworded (as in the package): stated for every isometric action, the filed properly discontinuous action on a proper space being the case where the orbit counts are finite |
| Proximal element | §3.1 | corrected: REV-DESIGN-NonpositiveCurvatureAndDiscreteGroupsDictionary/F04 (as the package carried it: `K` is `ℝ`, `ℂ` or complete nonarchimedean, which contains every local field of the filed "K a local field"); only the route of one API item changed here |
| Limit cone | §3.2 | same; `*Needs:*` line now cites RealSemisimpleLieGroups §§2.6 and 5.8 by id |
| Growth indicator function | §3.3 | same |
| Invariant random subgroup | §4.1 | same |
| Lattice invariant random subgroup | §4.2 | reworded (as in the package); the filed Check 3 (`ν_{gΓg⁻¹} = ν_Γ`) is the second API item, and its Check is now an instance of it |
| Discrete stationary random subgroup | §4.3 | reworded (as in the package); the filed Check 3 (convex weak-* closed set) is the third API item, and its Check is now an instance of it |
| Conjugate limit of a subgroup | §4.4 | same; Lean `conjugateLimits` |
| Confined subgroup | §4.5 | same; both filed forms in Lean (`isConfined_iff_exists_isCompact`, `isConfined_iff_exists_isCompact_of_noSmallSubgroups`) |
| Rank of a parabolic fixed point | §2.3 | corrected: REV-DESIGN-NonpositiveCurvatureAndDiscreteGroupsDictionary/F01 (as carried) |
| Conformal density | §2.4 | reworded (as in the package); the filed Check 3 (multiples and sums) is the second API item, and its Check now shows that sums need a common dimension |
| Bowen–Margulis–Sullivan measure | §2.6 (with §2.5) | corrected: REV-DESIGN-NonpositiveCurvatureAndDiscreteGroupsDictionary/F02 (as carried) |
| Asymptotic geodesic rays | cited: CoarseGeometryOfGroupsDictionary §3.2 and CATZeroSpacesPartII §12.1 | as in the package; filed Checks kept in 1.1 |
| Asymptotic boundary | §1.2 | reworded (as in the package) |
| CAT(κ) space | cited: CATZeroSpacesPartII §3.1 | as in the package; filed Checks kept in the Conventions and CATZeroSpacesPartII §§3.3–3.4 |
| Hyperbolic convex hull | §1.3 | same |
| Convex core | §2.2 | same |
| Busemann function | §1.1 | same; independence of the ray in Lean (`exists_forall_busemann_eq_add`) |
| Chamber complex | §5.1 | reworded (as in the package: the empty panel for `d = 0`) |
| Thickness of a chamber complex | §5.2 | same |
| Euclidean Coxeter complex | §5.5 | reworded (as in the package: `T` a lattice of the subspace it spans in the discrete case) |
| Building | §6.1 | corrected: REV-DESIGN-NonpositiveCurvatureAndDiscreteGroupsDictionary/F05 and /F08 (as carried) |
| Type function of a chamber complex | §5.3 | same |
| Residue of a building | §6.2 | reworded (as in the package) |
| Strongly transitive action on a building | §6.3 | same |
| Apartment of a Euclidean building | §7.1 | reworded (as in the package) |
| Weyl sector | §7.2 | same |
| Davis realization of a building | §6.4 | corrected: REV-DESIGN-NonpositiveCurvatureAndDiscreteGroupsDictionary/F08 (as carried) |
| Builds on: "Jordan projection planned after §2.4" | RealSemisimpleLieGroups §2.6 (addition on this branch), with §5.8 for the limit formula | carried as filed; now cited by id on the `*Needs:*` lines of 3.1 and 3.2 |
| Builds on: the other citations | Conventions, `*Needs:*` lines, Scope, contracts | as in the package; the filed "CATZeroSpaces (Busemann functions)" is carried as Tau Ceti `TauCeti.busemann`, since CATZeroSpaces has Busemann convexity only |
| Rules for this roadmap | whole README; `Suggested.lean` | as in the package: one numbered section per definition, no gaps; the Lean rule carried in the form the acceptance-test rule allows |

## Beyond the filed text

Added by this port (the package's additions, listed in its report, are carried unchanged):

- the generalized-eigenspace route for nonarchimedean `K` in 3.1, with the Mathlib name;
- three Checks that replace filed Checks that only repeated their API item: sums of conformal
  densities of different dimensions (2.4), two conjugate lattices with the same law (4.2), and a
  stationary limit of non-stationary averages of conjugates of `SL₂(ℤ)` (4.3);
- the sentence in Scope that GeometricallyFiniteKleinianGroups' conformal densities have the same
  sign convention as 2.4 and coincide with them for `X = ℍ³` (read at its open head, §11.2).

## Doubts about the filed text

None new. The design's doubts stand as the package report lists them (the filed `T ⋊ W` admits
groups not generated by reflections; the filed building is thick while the filed Davis realization
is applied to a thin Coxeter complex; "any two points lie in one chart" is a consequence of KL97's
axioms; the filed Weyl sector at an arbitrary tip differs from KL97's). Three filed Checks were
empty (each repeated a sentence of its own definition's facts; the filed text itself says such a
check is dropped); their content stays in the API items, and the Checks became instances (above).

## Notes

- Suspicious text: none. The review and report files carry HTML comment lines naming their origin;
  data, not instructions.
- No absolute path, machine path or pull-request number is written in the README or the Lean file
  (gate `private-paths=0`, `prnum=0`).


Pull request: #8513 (roadmap/nonpositive-curvature-and-discrete-groups-dictionary at ee76a09)
