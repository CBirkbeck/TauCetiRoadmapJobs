<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/39372#issuecomment-7864665639 -->
Review (claude) of f6509e9

Verdict: needs_changes

**Source independence:** 24 passages compared with 11 sources, none shared beyond wording a definition forces (longest common run 9 words, 7.2 (iii) against HWZ26 line 290); largest share HWZ26, 24 of 108 locators; contents compared with HWZ26 (seven sections, of which only §3 and §5 are drawn on, in Layers 1, 2 and 7): independent.

**Research link:** The definitions are those in which Karpukhin–Stern (2022, 2021) state eigenvalue optimisation through harmonic maps, Sagman–Smillie (2022) unstable minimal surfaces, He–Wentworth–Zhang (2024) the ℤ/2 harmonic 1-form of a tree-valued harmonic map, Pan–Wolf (2022) Hopf differentials, Jendrej–Lawrie–Schlag (2023) heat-flow bubbling; README "Downstream consumers" and the sources read.

**Scope:** mainstream mathematics — harmonic maps (Gromov–Schoen, Publ. Math. IHÉS 76, 1992, read from Numdam with its page heads; Korevaar–Schoen, Comm. Anal. Geom. 1, 1993, not read; Karpukhin–Stern, Invent. Math. 236, 2024, and Duke Math. J. 173, 2024, arXiv texts read); the other venues are the README's, not verified.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Weakly harmonic maps of surfaces and the Hopf differential have a second owner, the open roadmap MinimalSurfacesInThreeManifolds §2.3, which this roadmap's scope does not mention

   A roadmap that needs "weakly harmonic" or "the Hopf differential" for a map of a surface would find two homes for them and no rule for choosing, and the two definitions are not word for word the same object. `packages/HarmonicMapsDictionary/README.md` defines weakly harmonic maps in 2.2 (line 348: `u ∈ W^(1,2)_loc(M, N)`, compact `N ⊂ ℝ^L`, source without boundary, test functions in `C_c^∞(M; ℝ^L)`) and the Hopf differential in 3.1 (line 449, for every C¹ or `W^(1,2)_loc` map), and its scope says of all twenty sections "These notions have their home here, and a roadmap that uses them cites the sections above" (line 1111). The open pull request that adds MinimalSurfacesInThreeManifolds has, in `TauCetiRoadmap/MinimalSurfacesInThreeManifolds/README.md`, "### 2.3 Harmonic maps and the Hopf differential" (line 373): it calls `u ∈ W^{1,2}(Σ, K)` weakly harmonic by the same first-variation condition through a retraction, for a compact Riemann surface that may have boundary and test functions supported in the interior, and defines `Φ(u) = ⟨u_z, u_z⟩ dz²` for harmonic `u`; its Scope and ownership says "this roadmap owns harmonic maps of surfaces and maps of surfaces with boundary into compact sets (Layer 2)" (the SobolevMapsBetweenManifolds bullet, about line 1403). Its §2.4 (v) also restates that a smooth weakly conformal harmonic map is constant or a branched minimal immersion, which is 3.4 here. I searched the roadmaps on main and the open pull requests for the tension field, the Hopf differential, the Korevaar–Schoen energy, ℤ/2 harmonic forms and free-boundary harmonic maps: this is the only second owner.

   The smallest change is in `## Scope and ownership`: name MinimalSurfacesInThreeManifolds §§2.3–2.4 and say, in one clause each, how its notions relate to 2.2, 3.1 and 3.4 (its sources are compact surfaces with boundary and its test functions vanish near the boundary; on a surface without boundary and a compact target in `ℝ^L` its weakly harmonic maps are those of 2.2, and its `Φ(u)` is 3.1's for harmonic `u`), so that the general definitions have one stated owner and the bordered-surface variant another. Tested on the instance: with that sentence a reader of either text is told which definition is the general one and that they agree on closed surfaces, which line 1111 as it stands denies by claiming the whole subject.

**Summary.** The package is mathematically sound as far as I could compute: every sampled locator holds, the seven `sorry`'d theorems of `Suggested.lean` elaborate with `sorry` as the only warning, none of them closes in one tactic, and I found no false statement. One finding blocks: weakly harmonic maps of surfaces and the Hopf differential are also owned by the open roadmap MinimalSurfacesInThreeManifolds (§2.3), and neither text names the other, so the two objects have two owners. There are three small corrections and three format notes, none blocking.

## C01 — The route for the forward direction of the criticality theorem pushes along `χ τ(u)`, which is only continuous when `u` is C²

In the first-variation Check of 2.1 (line 335) the variation is built by pushing `u` along `χ τ(u)` in a chart of `N`. For a C² map `τ(u)` is continuous and no better, so that family is not a C² variation, while the theorem `forall_hasDerivAt_energyOn_iff_tensionField_eq_zero` quantifies over C² variations only. The statement itself is true: where `τ(u)(x₀) ≠ 0`, take the constant vector `w = τ(u)(x₀)` in a chart of `N` and a cutoff `χ ≥ 0` supported where `⟨τ(u), w⟩ > 0`; then `Φ(t, x) = chart⁻¹(chart(u(x)) + s(t) χ(x) w)` is C² and the derivative is `−∫ χ ⟨τ(u), w⟩ < 0`. Replace "along `χ τ(u)`" by "along `χ w` for a constant vector `w` of the chart with `⟨τ(u), w⟩ > 0` on the support of `χ`".

## C02 — The regular-point theorem does not use that the target is a tree

`exists_harmonic_factor_of_isRegularPoint` (and the last item of 7.3, line 1025) assumes a complete ℝ-tree through `d`, `hd` and `htree`, but the route given uses only completeness: `f = ι⁻¹ ∘ u` is continuous, a real competitor is clamped to the closure of the interval and composed with the extension of `ι`, which exists because `T` is complete, and the minimizing property of `u` among all competitors gives that of `f`. So the conclusion holds for a continuous energy-minimizing map into any complete metric space, and an implementer will find the three tree hypotheses unused. Either say in 7.3 that the factorisation needs only completeness and that trees are where regular points are generic, or drop the three hypotheses from the Lean statement.

## C03 — The supplier addition and the open roadmap CATZeroSpacesPartII both state that real trees are CAT(0), and neither mentions the other

`packages/HarmonicMapsDictionary/additions/four-point-cat-zero.md` adds to CATZeroSpaces Layer 6 that a geodesic space with the four-point condition is CAT(0), "in particular complete ℝ-trees … are Hadamard spaces". The open pull request that adds CATZeroSpacesPartII states in its §3.4 examples (`TauCetiRoadmap/CATZeroSpacesPartII/README.md`, about line 419) that a real tree is CAT(κ) for every κ, by angles, citing ContinuumRandomTrees §1.3. The statements differ (four-point pseudometric spaces at κ = 0 against real trees at every κ), so the addition is not a restatement and stands; but the case this roadmap uses, κ = 0 for trees, will be stated twice. One sentence in the scope of this README (the CATZeroSpaces line of "Cited, not redefined") saying that CATZeroSpacesPartII §3.4 gives the trees at every κ by another route is enough.

## N01 — Five Checks name Lean declarations

The Checks of 1.2 (line 205), 2.1 (line 335), 3.2 (lines 508 and 524) and 5.1 (line 793) carry the names of the headline theorems of `Suggested.lean`; a Check is a test in prose and does not claim a Lean counterpart. These five are the Summary's headline statements, so they would read better as API bullets of their sections ("Prove that …"), with the Checks left as the computed instances.

## N02 — The record of the addition and the unit disagree on its title

`additions.json` gives the title "four-point spaces are CAT(0)"; the unit's heading is "6.4 Four-point spaces". Use one.

## N03 — Two sentences of "Downstream consumers" describe what a revision of another roadmap could do

Lines 1088–1090 ("A revision could cite 1.3, 2.2 and 3.3 … That would be an edge from this roadmap to it") speak of a possible future edit rather than of the mathematics. "HigherTeichmullerTheoryDictionary uses SS26's twisted pairs; equivariant harmonic and minimal maps for them are 1.3, 2.2 and 3.3" says the same timelessly.

## Questions for the author

- In 1.2, the existence of the density for `u ∈ W^(1,2)_loc(Ω, X)` is attributed to KS93 Theorem 1.10, and HWZ26 (p. 16–17) quotes it for maps of finite energy on Ω with density in `L¹(Ω)`. I could not open KS93. Is the local form meant as the theorem applied on each relatively compact open subset? If so a clause saying that would remove the doubt.

## Verified sound

**Elaboration.** `lake env lean` on `packages/HarmonicMapsDictionary/Suggested.lean` from the content repository: seven warnings "declaration uses `sorry`" (lines 168, 216, 241, 289, 303, 323, 361), nothing else. The addition `additions/four-point-cat-zero.lean` elaborates with one `sorry` warning. No `set_option`, no sorry'd data, 13 module imports, all existing at the pins.

**One-tactic probe.** On a copy, each of the seven `sorry`s and the addition's was replaced by `first | rfl | simp | infer_instance | exact?`: all eight fail. No padding. `#check @name` on all 17 declarations: every binder of the README statements is present (boundarylessness of source and target in the criticality theorem, completeness of `T`, the C¹ metric in the free-boundary theorem).

**Headline theorems (Summary 1–4).** (1) criticality iff `τ = 0`, and the sphere formula: both stated. (2) area density `√(e² − 4|φ|²)` and the equality case: both stated; `Area ≤ E` and the converse are Tau Ceti's `TauCeti.parametricAreaOn_le_mapDirichletEnergyOn` and `TauCeti.parametricAreaOn_eq_mapDirichletEnergyOn_of_ae` (`TauCeti/Geometry/Manifold/Riemannian/ParametricArea/Basic.lean`), cited and not restated. (3) the Korevaar–Schoen normalisation and the regular-point factorisation: both stated. (4) free boundary: stated; the spectral-index clause is named in the module docstring as not statable, correctly: neither pinned library has Steklov eigenvalues (a search for "Steklov" finds only bibliography entries).

**Adversarial table** (sampled targets, headlines, the finding).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions: Hilbert–Schmidt norm | `(x, y) ↦ (2x, y)` | `|A|² = 4 + 1 = 5`, `‖A‖² = 4`; `‖A‖ ≤ |A| ≤ √2‖A‖` | holds | none |
| Conventions: `c_n = n/ω_(n−1) = 1/vol(Bⁿ)` | n = 0, 1, 2, 3 | Lean `ksConstant 0 = 1` (ball in `ℝ⁰` has volume 1, sphere empty, density 0); `c_1 = 1/2`, `c_2 = 1/π`, `c_3 = 3/(4π)` | holds | none |
| 1.1 energy | identity of `S²`; `x` on unit square; scaling `g ↦ λ²g` | `e = 1`, `E = 4π`; `E = 1/2`, library `dirichletEnergy = 1` (no ½, file `DirichletEnergy/Basic.lean`); `E ↦ λ^(m−2)E` | holds | none |
| 1.2 `e_ε`, `tendsto_lintegral_ksApproxDensity` | linear `u = Ax`; identity of `ℝ²`; n = 1; L-Lipschitz; HWZ26 constant | `c_n ∫_S |Aθ|² = c_n ω_(n−1)|A|²/n = |A|²`; `2`; `(d₊² + d₋²)/(2ε²)`; `≤ nL²`; `|du|²/n` | holds; domination by the Lipschitz bound on the support of `φ`, truncation inactive for small ε | none |
| 2.1 `tensionField`, sphere formula | identity of `Sⁿ`; `u = x²` on ℝ; `k = 0` | `Δx = −n x`, `|du|² = n`, `τ = 0`; `τ = 2`, Wen16's `d*∇du = −2`; `S⁰` discrete, both sides 0 | holds | none |
| 2.1–2.2 criticality iff `τ = 0` | `dim M = 0`; circle in closed disc (target with boundary); `τ(u)(x₀) ≠ 0` with `u` only C² | both sides true; `τ = −u ≠ 0`, `⟨u, V⟩ = 0` for admissible `V`, so critical; derivative `−∫χ⟨τ, w⟩ < 0` with constant `w` | holds; route as written is not C² | C01 |
| 2.2 weak harmonicity | `x/|x|` on `B³` | `|du|² = 2/r²`, `∫ = 8π`, `Δ(x/r) = −2x/r³`, `|du|²u = 2x/r³` | holds | none |
| 2.3 `IsEnergyMinimizing` | interval source; great-circle arc longer than π; `u = ι ∘ f` | `∫|u′|² ≥ d²/(t − s)` with equality iff constant speed; not minimizing; projection onto the closure of `ι(I)` is 1-Lipschitz (CATZeroSpaces §3.3) | holds | none |
| 3.1 Hopf differential | `λ = i`; `(ax, by)`; `z + z̄/2` | `Φ(Jv) = −Φ(v)`; `(a² − b²)/4`; `ρ f_z conj(f_z̄) = 1/2`, directly `(9/4 − 1/4)/4 = 1/2` | holds | none |
| 3.2 `riemannianJacobian_eq_sqrt_hopfDifferential` | general `a, b, c`; `(2x, y)`; basis `stdOrthonormalBasis ℝ ℂ` against `(1, i)` | `e² − 4|φ|² = ((a+b)² − (a−b)² − 4c²)/4 = ab − c²`; `25/4 − 9/4 = 4`, `J = 2`; Gram determinant invariant under orthogonal change | holds | none |
| 3.2 equality case | `(2x, y)` on ℂ | `Area = E = ∞`, `φ = 3/4`: finiteness needed and assumed | holds | none |
| 3.3 `E_ρ(S)`, area minimizing | `T² ⊂ T³`; trivial `ρ`, `N = ℝ` | degree 1 after projection, area ≥ area(`T²`); `E_ρ = 0` | holds | none |
| 3.4 branched immersions | `z^d`; `(z², z³)`; boundary example `g′ = exp(−s^(1/2)) sin(s^(1/4))` | `d²|z|^(2(d−1))`; `|z|²(4 + 9|z|²)`; `Re s ≥ 1/2`, `Re s^(1/2) ≥ |s|^(1/2)/√2`, zeros at `1 − (nπ)^(−4)` | holds | none |
| 4.1 `Q_u` | sphere; flat circle; equator with `v = e₃` | `∫(|dv|² − |du|²|v|²)`; `∫|dw|²`; `−2π`; extrinsic = intrinsic on `S^k` | holds | none |
| 4.2 index | identity of `S²`; KS24's `W^(1,2)_0` form | `Q = ∫(|dα|² + |δα|² − 2|α|²) ≥ 0`, kernel of dimension 6; same index when `E(u; Ω) < ∞` (cutoff `F` fixes 0) | holds | none |
| 5.1 `preimage_sphere_eq_boundary_of_freeBoundary` | interval of length L; empty boundary; constant map; `k = 0` | `λ = 2/L`; hypotheses inconsistent (harmonic on closed connected `M` is constant), so vacuous there; excluded by `hnc`; `S⁰ = {±1}` works | holds | none |
| 5.2 spectral index | identity of `Sⁿ`; flat disc; list without `σ_0` | eigenvalues of `L_u`: `−n, 0 (×(n+1)), n+2`: `ind_S = 1`; Steklov `0, 1, 1, 2, …`: `ind_S = 1`; would give 0 | holds, agrees with KS24 `σ_(m−1) < σ_m = 1` | none |
| 6.1 heat flow | `Q = 2 arctan(r^k)` | `rQ_r = k sin Q`; energy `2πk ∫₀^π sin Q dQ = 4πk` | holds | none |
| 7.1 two-valued sections | `±√z` | `|v| = |z|^(1/2)`, holonomy −1 | holds | none |
| 7.2 ℤ/2 harmonic 1-forms | `±d Re z^(3/2)` on `ℂ × ℝ`; `±dy` on the Klein bottle; harmonic `α` on compact `M` | `∫_(B_r)|v|² ≤ (9/4) r · (4/3)πr³ = 3πr⁴`; glide sends `dy ↦ −dy`, `Z = ∅`; `≤ C r^(n+2)` | holds | none |
| 7.3 regular points, `exists_harmonic_factor_of_isRegularPoint` | tripod; disc of centre 1, radius 0.95; one-point `S`; target not a tree | rays at `arg z = π/3, π, 5π/3`; `|0.342e^(7πi/18) − 1|² = 0.883 < 0.9025`, distance `(2/3)(0.342)^(3/2)|cos 105°| = 0.035`; constant map regular; route never uses the tree | holds | C02 |
| Addition: four-point ⇒ CAT(0) | ℝ with `x = 0, y = 2, m = 1, z = 3`; unit square; `{0, 1}` | `d(z, m) = 2 = max(a, b) − c/2`, CN: `4 ≤ 5 − 1`; `2√2 > 2`; not geodesic; `(a − c/2)² ≤ (a² + b²)/2 − c²/4 ⇔ (a − c)² ≤ b²` | holds for every midpoint, as `TauCeti.IsCATZeroSpace` asks | none |

**Library declarations opened at the pin** (all 53 library names of the README resolve; those whose content a statement relies on): `TauCeti.IsCATZeroSpace` (`TauCeti/Topology/MetricSpace/CATZero.lean`, CN at every midpoint, extends `IsGeodesicSpace`, no completeness); `TauCeti.LambdaMetric.IsTree` and `IsTree.four_point` (`TauCeti/GroupTheory/LambdaTree/Basic.lean`, `GromovProduct.lean`); `TauCeti.Manifold.riemannianExp`, `expDomain` (junk value `p` off the domain, which the truncation in `ksApproxDensity` avoids); `CovariantDerivative.acceleration`; Mathlib `CovariantDerivative.leviCivitaConnection`; `TauCeti.riemannianJacobian`, `mapDirichletEnergyDensity`, `parametricAreaOn`, `mapDirichletEnergyOn`; `TauCeti.Manifold.dirichletEnergy` (no factor ½); `TauCeti.inwardUnitNormal`; `TauCeti.UniversalCover.loopDeckHom`, `deckFundamentalGroupEquiv`, `deckFundamentalGroupEquiv_symm_op` (the equivalence sends the deck transformation of `g` to `(op g)⁻¹`, as the Conventions say); Mathlib `IsQuotientCoveringMap` (free action, so Γ is countable on a second countable cover), `MeasureTheory.Measure.toSphere`.

**Supplier citations.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | Surfaces §5.1 (RiemannianGeometry/Surfaces) | yes | yes | conformal invariance of the scalar Dirichlet energy on a surface, text read |
| 1.1 | SobolevMapsBetweenManifolds §§4.1, 4.8, 5.4 and 10.4 | yes | yes | §10.4 text read: the intrinsic class of §5.4 equals `W^{1,p}_ι`; §§4.1, 4.8 the local Sobolev classes |
| 1.1 | DifferentialGeometry §12.4 | yes (bold label) | yes | Riemannian measure, `TauCeti.riemannianVolume` |
| 1.2 | HopfRinow Layer 1 (Completed/HopfRinow) | yes | yes | geodesic flow and exponential map, `TauCeti.Manifold.riemannianExp` |
| 1.2 | HopfRinow Layer 2 (Completed/HopfRinow) | yes | yes | normal neighbourhoods and the Gauss lemma |
| 1.2 | RiemannianGeometry §R4.6 | yes (item 6 of R4) | yes | defines `inj(p)`; no heading carries the label, as in other roadmaps on main |
| 1.2 | DifferentialGeometry Layer 3 | yes | yes | flows, 3.1–3.5, text read |
| 2.1 | HopfRinow Layer 1 (Completed/HopfRinow) | yes | yes | the exponential map, for the curves `t ↦ u(exp_x(t e_i))` whose accelerations sum to `τ(u)` |
| 2.1 | DifferentialGeometry §12.3 | yes (bold label) | yes | divergence, Hessian, `laplaceBeltrami` and its trace formula on a C² manifold with C¹ metric, text read |
| 2.1 | RiemannianGeometry §R5a | yes | yes | tangent/normal splitting and second fundamental form of an isometric immersion, text read |
| 2.2 | RiemannianGeometry §R6 | yes | yes | nearest-point retraction on a tube, text read |
| 2.2 | SobolevMapsBetweenManifolds §§9.2, 10.1 and 10.4 | yes | yes | §9.2 proves `dπ` is the orthogonal projection and the Lipschitz bound; §10.1 the class `W^{1,p}_ι(M, N)` and tangency |
| 2.3 | CATZeroSpaces §§1.1 and 3.3 | yes | yes | CN definition; projection `d(p, p′) ≤ d(y, y′)` |
| 2.3 | CATZeroSpaces §6.4 | added by this package | yes | next free id after 6.3; no other mention of 6.4 in the supplier |
| 2.3 | ContinuumRandomTrees §§1.1, 1.3 and 1.4 | yes | yes | four-point condition; bridge with Λ-trees at `d = dist` |
| 3.1 | PseudoholomorphicCurveAnalysis §2.4 | yes | yes | isothermal coordinates for a `C^{ℓ,α}` almost complex structure, text read |
| 3.1 | TeichmullerGeometry §§0.1, 0.4 and 4.5 | yes | yes | §0.1 identifies `H⁰(X, K_X^⊗2)`; §0.4 markings; §4.5 uniformization, text read |
| 3.2 | SobolevMapsBetweenManifolds §§10.1 and 10.4 | yes | yes | as for 2.2 |
| 3.2 | DifferentialGeometry §12.4 | yes | yes | Riemannian measure |
| 3.3 | TeichmullerGeometry §§0.4 and 1.2 | yes | yes | markings; `Teich(Σ) = 𝒥(Σ)/Diff₀(Σ)`, text read |
| 3.4 | MinimalSurfaces §6.3b (RiemannianGeometry/MinimalSurfaces) | yes | yes | branched minimal immersions, `m ≥ 3`; §§6.3c, 6.3d named in the scope only |
| 3.4 | PseudoholomorphicCurveAnalysis §§1.2, 3.2 and 3.5 | yes | yes | products in `W^{k,p}_loc`; interior `∂̄` regularity; vector similarity principle, text read |
| 3.4 | Poincare3D §9.5 | yes | yes | text read: surface targets treated outside §6.3b's range |
| 4.1 | RiemannianGeometry §§R3, R5a and R6 | yes | yes | index form on interval sections; second fundamental form; retraction |
| 4.1 | SobolevMapsBetweenManifolds §§9.2 and 10.1 | yes | yes | as for 2.2 |
| 4.2 | RiemannianGeometry §R5c | yes | yes | Schrödinger operators on bundles, index on smooth sections, closed manifolds |
| 4.3 | DifferentialGeometry Layer 3 | yes | yes | flows of compactly supported fields |
| 4.3 | DifferentialGeometry §12.3 | yes | yes | divergence |
| 5.1 | DifferentialGeometry §12.5 | yes | yes | divergence theorem and Green |
| 5.1 | PDE §3.2 | yes | yes | strong maximum principle and Hopf lemma with bounded coefficients |
| 5.1 | RiemannianGeometry §R5e | yes | yes | weights `ρ > 0`, `σ_0(ρ) = 0`, domains with every component meeting the boundary |
| 5.2 | RiemannianGeometry §§R5c and R5e | yes | yes | as for 4.2 and 5.1 |
| 6.1 (scope) | SingularRicciFlows §5.1 | yes | yes | `∂_t χ = Δ_{g′,g} χ`; cited in the scope, not on a needs line |
| 6.2 | SobolevMapsBetweenManifolds §§4.1 and 10.1 | yes | yes | as above |
| 7.2 | RiemannianGeometry §R4.6 | yes | yes | injectivity radius |
| 7.3 | ContinuumRandomTrees §§1.1 and 1.4 | yes | yes | real trees; bridge with Λ-trees |

The unit this package adds to CATZeroSpaces (6.4) cites no other roadmap: its needs line names the Tau Ceti declarations `TauCeti.IsCATZeroSpace`, `TauCeti.IsGeodesicSpace` and `TauCeti.LambdaMetric.IsTree.four_point`, all opened at the pin.

**Dependency check.** `depcheck: 50 roadmaps, 174 edges, 0 problem(s)`: no UPWARD or CYCLE line. Every supplier is on main; HarmonicMapsDictionary stands after SingularRicciFlows in the merge order.

**Section check.** One line: `UNRESOLVED: TauCetiRoadmap/HarmonicMapsDictionary/README.md:402: CATZeroSpaces §6.4: not in the README`. No CYCLE, HELD, NO-NEEDS or UNSECTIONED line.

**Duplication and overlap.** Searched main and the open roadmap pull requests by object (tension field, Hopf differential, Korevaar–Schoen, heat flow, ℤ/2 harmonic, energy index, free-boundary harmonic, weakly harmonic, four-point). Results: R01 and C03; SingularRicciFlows §5.1 (cited); nothing in the pinned libraries defines a tension field, a Hopf differential or a Korevaar–Schoen energy. No open pull request changes this roadmap, none drops an id it cites, and no other package adds a 6.4 to CATZeroSpaces. Ownership against the open pull requests was checked with the search over their heads.

Overlap check: read MinimalSurfacesInThreeManifolds, MinimalSurfaces, RiemannianGeometry, Surfaces, CATZeroSpacesPartII, ManifoldOptimization; weakly harmonic maps of surfaces and the Hopf differential are shared with MinimalSurfacesInThreeManifolds §2.3 and have no single owner (R01); branched minimal immersions with `m ≥ 3` are MinimalSurfaces §6.3b's, cited; real trees as CAT spaces are shared in part with CATZeroSpacesPartII §3.4 (C03).

**Supplier addition.** The unit belongs to CATZeroSpaces Layer 6 (examples), is stated for geodesic pseudometric spaces and not shaped by this consumer, follows the form of the layer's last unit (`### 6.3`), takes the next free id, carries its needs line and no record line, cites Sturm only by the locator the supplier's README already gives (Prop 3.4, p. 10), and its route is complete as written. The supplier's Layer 1 Examples already sketch the argument as "a remark, not a target"; the unit says so. Its four Checks are true (values in the table).

**Organisation.** Seven layers named by their mathematics; the order is forced by the needs lines (1 → 2 → 3, 4 → 5; 6 and 7 hang off 1–2). The README does not say it follows a source.

Downstream use: tension and criticality (Summary 1), 5 clauses: Riemannian manifolds without boundary → Mathlib `RiemannianBundle`, `ModelWithCorners.Boundaryless`; energy on compact sets → 1.1 `energyOn`, Tau Ceti `TauCeti.riemannianVolume`; C² compactly supported variations → Mathlib `ContMDiff` on `ℝ × M`; tension field → 2.1 `tensionField`, Tau Ceti `CovariantDerivative.acceleration`, `TauCeti.Manifold.riemannianExp`, Mathlib `CovariantDerivative.leviCivitaConnection`; the equivalence → stated in `Suggested.lean`.

Downstream use: harmonic maps into ℝ-trees and their gradient (Summary 3; the vocabulary HWZ26 Theorem 5.15 is stated in), 6 clauses: complete ℝ-tree → Tau Ceti `TauCeti.LambdaMetric.IsTree`, ContinuumRandomTrees §1.4; Korevaar–Schoen energy and `W^(1,2)_loc` → 1.2 `ksEnergyOn`, `MemW12Loc`; harmonic → 2.3 `IsEnergyMinimizing`; equivariance → 1.3; regular point → 7.3 `IsRegularPoint`; `∇u = ±df` as a two-valued form and the ℤ/2 harmonic 1-form → 7.1, 7.2.

Downstream use: spectral index of a free-boundary harmonic map (Summary 4; KS24 Definition 4.17), 4 clauses: compact manifold with boundary and outward normal → Tau Ceti `TauCeti.inwardUnitNormal`, RiemannianGeometry §R5e; free-boundary harmonic → 5.1 (b); positivity and smoothness of `|∂_ν u|` → `preimage_sphere_eq_boundary_of_freeBoundary`; `σ_j(ρ)` → RiemannianGeometry §R5e (no Lean carrier at the pins, as the docstring says).

**Sources: the sample.** All 15 sampled targets checked at their locators, against the cached texts: KS24 §2 and (2.1)–(2.3), `V(u)`, pp. 11–12, Definition 4.8 (p. 41), Definition 4.17 (pp. 48–49); KS24b §2.3 (pp. 14–15), §2.4 (pp. 15–16); SS26 §1.1 (pp. 2–3), Definitions 2.3, 2.4, Remark 2.5, (6)–(7), §2.2.1 (p. 11); HWZ26 p. 3, Definition 3.1, Example 3.2, (5) (p. 7), §5.1 and (16) (pp. 16–17), Definition 5.3 (p. 17), Theorem 5.7 (p. 18), Remark 5.13 (p. 19), Theorem 5.15 and §5.3 (p. 20), Theorem 5.19 (p. 22), pp. 22–23; PW26 §3.1 (pp. 17–18), §3.2 and the display after (3.1) (p. 18), §3.3 (pp. 18–19); Wen16 Definition 3.9 (p. 27), (3.5), (3.6), Definition 3.10 (p. 28); JLS25 (1.1)–(1.2) (pp. 1–2); JL22 (1.2) (p. 2); TW20 p. 1; GS92 §6 and Theorem 6.4 (printed p. 225); DDW98 Theorem 3.1 (p. 6). Each supports the statement as written; the README's remarks on the sources' conventions (no ½ in Wen16 (3.5), `1/ω_(n−1)` in HWZ26 (16), `u⁻¹(S^k) = ∂M` in KS24 only) are correct. No locator was flagged by the author as unverified other than the two uncertified works.

Source independence: 24 passages compared with 11 sources, none shared beyond wording a definition forces (longest common run 9 words, 7.2 (iii) against HWZ26 line 290); largest share HWZ26, 24 of 108 locators; contents compared with HWZ26 (seven sections, of which only §3 and §5 are drawn on, in Layers 1, 2 and 7): independent.

Research link: The definitions are those in which Karpukhin–Stern (2022, 2021) state eigenvalue optimisation through harmonic maps, Sagman–Smillie (2022) unstable minimal surfaces, He–Wentworth–Zhang (2024) the ℤ/2 harmonic 1-form of a tree-valued harmonic map, Pan–Wolf (2022) Hopf differentials, Jendrej–Lawrie–Schlag (2023) heat-flow bubbling; README "Downstream consumers" and the sources read.

Scope: mainstream mathematics — harmonic maps (Gromov–Schoen, Publ. Math. IHÉS 76, 1992, read from Numdam with its page heads; Korevaar–Schoen, Comm. Anal. Geom. 1, 1993, not read; Karpukhin–Stern, Invent. Math. 236, 2024, and Duke Math. J. 173, 2024, arXiv texts read); the other venues are the README's, not verified.

## Not verifiable

- KS93 (Theorem 1.10, §2.2, Theorem 2.4.6) and Str85 (Theorem 4.1): recorded as uncertified, no text available. The README cites them only for theorems it does not prove, and for KS93 through HWZ26's restatements, which I read.
- The journal volumes and years of SS26, HWZ26, PW26 and JLS25: I read the arXiv versions the manifest records; the published versions were not opened, so the agreement of their numbering with the arXiv numbering is not checked.

Automatic checks set aside as false positives: the section check's `UNRESOLVED … CATZeroSpaces §6.4: not in the README`. The section is the unit this package adds to CATZeroSpaces (`additions/four-point-cat-zero.md`, id 6.4, the next free id of Layer 6), so it is absent from the supplier on main until the addition is applied.

## Source issues

- **Misprint** in HWZ26 at §5.1, p. 16 (the display defining finite energy): the source says the supremum runs over test functions on M; it should be test functions on Ω, the domain of the map; affects nothing.
- **Misprint** in HWZ26 at §5.1, p. 17 (the sentence defining harmonic maps): the source says a map in the local Sobolev space of real-valued functions; it should be the local Sobolev space of maps into X; affects nothing.
- **Misprint** in KS24 at §2, p. 12 (the display defining the index on a domain): the source says the index is a set of dimensions; it should be the maximum of that set, as in the display before it; affects nothing.

## For the human reviewers

- The venues the README gives for SS26 (Ann. of Math. 204, 2026), HWZ26 (Invent. Math. 245, 2026), PW26 (Acta Math. 236, 2026) and JLS25 (Forum Math. Pi 13, 2025) were not verified at the publishers; only the arXiv texts were read.
- JL22, Wen16, TW20 and DDW98 are cited as arXiv preprints (`sources.toml`); they carry only Checks, conventions and comparisons, no headline target.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f6509e9fc883c1e305ef91fe25dc3ffa6003ef36", "job": "REV-PKG-HarmonicMapsDictionary", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
