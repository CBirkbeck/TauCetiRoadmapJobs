<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/39372#issuecomment-7867295622 -->
Red team round 1 pass b (claude) of 5d94dd7

Verdict: needs_changes

**Source independence:** 12 passages compared with 7 sources (HWZ26, KS24, KS24b, SS26, PW26, JLS25, Wen16), none shared beyond formulas and standard names; largest share HWZ26, 27 of 122 source mentions; contents compared with HWZ26 (its §§1–7): independent, only 1.2, 7.2 and 7.3 meet its §§5.1, 3.1 and 5.2–5.3, in another order.

**Research link:** The sections are the definitions in which Karpukhin–Stern (2024), Sagman–Smillie (2026), He–Wentworth–Zhang (2026), Pan–Wolf (2026) and Jendrej–Lawrie–Schlag (2025) state their theorems; this rests on the README's Downstream consumers and on the texts of those papers, read at the cited locators.

**Scope:** mainstream mathematics — harmonic maps: Gromov–Schoen, Publ. Math. IHÉS 76 (1992), printed running head read; Korevaar–Schoen, Comm. Anal. Geom. 1 (1993), and the Inventiones, Annals, Acta, Duke and Forum Pi papers as the References give them, their arXiv texts read, venues not opened.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The definition of a branched conformal immersion in 3.4 never asks the map to be conformal, so every immersion satisfies it

   An implementer who formalises the definition as written gets a class that contains all immersions,
   and a consumer who cites "branched conformal immersion (3.4)" gets no conformality from it. In 3.4
   (line 623) the definition reads: a smooth f, immersive off a discrete set B, such that near each
   point of B the pulled-back metric is `|z|^(2k) e^(2v) |dz|²`. The condition is imposed only near
   points of B. Take f(x, y) = (2x, y) from ℂ to the flat ℝ², the roadmap's own example of 3.2: it is
   an immersion, so B = ∅, the condition at points of B is empty, and f is a branched conformal
   immersion by the text, although f*h = 4dx² + dy² and Φ(f) = ¾ dz² ≠ 0. The sentence that follows
   ("a nonconstant minimal map is a branched conformal immersion") stays true, and the three Checks on
   the notion (z^d, (z², z³), the fold) cannot detect the gap, since the first two are conformal and
   the third fails on discreteness.

   Smallest repair: add the missing clause, "f is weakly conformal (Φ(f) = 0), immersive off a
   discrete set B, and near each point of B …"; equivalently, f*h = e^(2w)|dz|² in conformal
   coordinates off B. On the refuting instance: (2x, y) has Φ = ¾ dz², so it is excluded. A
   negative-control Check would be that instance.

2. **F02** (P2) TeichmullerGeometry §0.1 is cited for K_X and H⁰(X, K_X^⊗2), which it does not state

   A reader who follows the citation finds a section on another subject, and the dependency edge of 3.1
   points at the wrong unit. The citation stands in four places: the Check of 3.1 ("identified in
   TeichmullerGeometry §0.1", line 524), the `*Needs:*` line of 3.1 (line 514), the Layer 3
   Dependencies ("§§0.1, 0.4, 1.2 and 4.5: quadratic differentials, markings, …", line 678) and the
   supplier contract ("§0.1 (K_X and H⁰(X, K_X^⊗2))", line 1315). On main, TeichmullerGeometry §0.1 is
   "The standard model and its smoothing": the standard closed genus-g smooth surface, its PL
   structure and Euler characteristic. It names neither the canonical bundle nor quadratic
   differentials. In that roadmap, K_X and its tensor powers are consumed from ComplexKahlerGeometry K4
   (its supplier contract `### From TauCetiRoadmap.ComplexKahlerGeometry`), and H⁰(X, K_X^⊗2) first
   appears in §2.4 "Dimension 3g − 3", through Serre duality from ComplexKahlerGeometry K5b.

   Smallest repair: cite the owner. Replace "TeichmullerGeometry §0.1" in the four places by
   ComplexKahlerGeometry Layer 4 (K4: holomorphic cotangent bundle and its tensor powers), which is on
   main, or, if the space of holomorphic quadratic differentials of a closed surface is what the Check
   wants, by TeichmullerGeometry §2.4; and drop §0.1 from the lists. §§0.4, 1.2 and 4.5 are right
   (table below).

3. **F03** (P2) The route of `exists_harmonic_factor_of_isRegularPoint` in 7.3 rests on two analytic facts that no cited section, target or pinned declaration provides

   The theorem is a headline with a Lean statement, and its route (line 1079–1083) ends "so f
   minimizes the Dirichlet energy and is harmonic by Weyl's lemma". The `*Needs:*` line of 7.3 names
   1.2, 2.3, 7.1, 7.2, ContinuumRandomTrees and four Tau Ceti declarations; nothing there gives either
   step:

   - *From Korevaar–Schoen minimality to a weak equation.* What the comparison argument yields is that
     the continuous real function f = ι⁻¹ ∘ u has finite Korevaar–Schoen energy on U and minimises
     it among compactly supported perturbations. To say "Dirichlet energy" one needs that a real
     function of finite Korevaar–Schoen energy lies in the classical W^(1,2)_loc with E = ½∫|∇f|²
     (KS93 Theorem 1.6.2 in the literature), or a first variation carried out on the approximate
     densities. 1.2 proves the identification only for C¹ maps (`tendsto_lintegral_ksApproxDensity`);
     its ι ∘ f Check transfers the Korevaar–Schoen energy, not the Sobolev class.
   - *From the weak equation to smoothness.* The pinned Weyl lemma,
     `TauCeti.WeaklyHarmonicOn.exists_harmonicOnNhd_ae_eq`
     (`TauCeti/Analysis/InnerProductSpace/Harmonic/Weyl.lean`), is for the flat Laplacian on an open
     subset of an inner product space, and PDE §3.1 is the Euclidean theory of harmonic functions.
     Here Δ_g has variable coefficients in a chart. The owner of that regularity is PDE §5.1 (interior
     H^k estimates for divergence-form weak solutions, smooth coefficients giving smooth solutions),
     which takes an H¹ weak solution: so the first step must deliver f ∈ W^(1,2)_loc, not only a
     distributional identity.

   I checked that the theorem itself is true (on the instances of the table, and by the following
   argument: for ψ ∈ C_c^∞(U), `e_ε(f + tψ) = e_ε(f) + 2t b_ε + t² e_ε(ψ)` with b_ε the polarised
   difference quotient; boundedness of ∫φ e_ε(f) bounds the difference quotients of f in L²_loc, so
   f ∈ W^(1,2)_loc; then ∫φ b_ε → ∫φ⟨∇f, ∇ψ⟩, minimality at t = 0 gives ∫⟨∇f, ∇ψ⟩ dv_g = 0, and
   elliptic regularity applies). So nothing stated is false; the plan is unowned at these two steps.

   Smallest repair: in 1.2, add the target "a real function with finite Korevaar–Schoen energy on U
   lies in W^(1,2)_loc(U) (SobolevMapsBetweenManifolds §4.1) and its energy density is |∇f|²" (the
   difference-quotient argument above; it generalises the n = 1 Check there); in the route of 7.3
   replace "by Weyl's lemma" by "by interior regularity for weak solutions of Δ_g f = 0 (PDE §5.1, in
   charts)"; and add 1.2's new item, SobolevMapsBetweenManifolds §4.1 and PDE §5.1 to the `*Needs:*`
   line of 7.3 and to the Layer 7 Dependencies and the PDE contract. The same two inputs are used
   silently by the ι ∘ f Check of 2.3 ("u is harmonic iff f is a harmonic function"); a pointer there
   to 7.3 suffices.

**Summary.** Three findings (all P2), four small corrections and two format notes. The seven
theorems of `Suggested.lean` are true as typed on every instance I computed, and every source
locator I opened is right. The findings are a definition that does not determine its object (3.4),
a supplier section cited for something it does not state (3.1), and a headline proof route whose two
analytic inputs no supplier provides (7.3).

## C01 — The first variation formula of 2.1 integrates by parts, and its `*Needs:*` line does not list the divergence theorem

The API bullet "d/dt E(u_t) at t = 0 is −∫⟨τ(u), ∂_t u_t⟩ dv_g" (line 333) is an integration by
parts of ∫⟨du, ∇V⟩ for a compactly supported C¹ field V along u. The `*Needs:*` line (line 324)
cites DifferentialGeometry §12.3 (divergence) but not §12.5, where that roadmap puts the divergence
theorem and Green's identities; 5.1 cites §12.5 for the same purpose. Add "DifferentialGeometry
§12.5" to the `*Needs:*` line of 2.1 and to the Layer 2 Dependencies.

## C02 — The Conventions say manifolds have no boundary except in Layer 5, while 3.4 is stated for surfaces with boundary

Line 51 ("They have no boundary except in Layer 5") is contradicted by 3.4, whose Σ is "possibly
with boundary" (line 617) and whose last Check is a boundary counterexample. Write "except in 3.4
and Layer 5".

## C03 — The ι ∘ f Check of 2.3 projects onto ι(I), which need not have nearest points

Line 430: "The nearest-point projection onto the convex set ι(I) is 1-Lipschitz". For an open or
half-open interval I the set ι(I) is convex but not complete, and nearest points need not exist
(CATZeroSpaces §3.3 asks C complete for existence; its own Check is the open disc). The route of 7.3
already does the right thing: extend ι to the closure of the interval. Say "onto the closure of
ι(I), the image of the extension of ι to the closed interval" here too. The 1-Lipschitz bound is a
remark of CATZeroSpaces §3.3, not a target there; as it is used in a Check only, that is enough.

## C04 — `riemannianJacobian_eq_sqrt_hopfDifferential` restates the first Check of 3.2 and is algebra on a pinned lemma

The first Check of 3.2 (line 556) is the whole proof: e² − 4|φ|² = ab − c², the Gram determinant.
At the pin the Gram step is already there: inside
`TauCeti.riemannianJacobian_eq_mapDirichletEnergyDensity_iff`
(`TauCeti/Geometry/Manifold/Riemannian/ParametricArea/Basic.lean`) the Jacobian squared is shown
equal to `‖u‖²‖v‖² − ⟪u, v⟫²` from `riemannianJacobian_eq_normDet`,
`LinearMap.normDet_sq_eq_det_gram` and `Matrix.real_det_gram_fin_two`, and
`TauCeti.mapDirichletEnergyDensity_eq_sum` gives e in any orthonormal basis. What remains is the
choice of the basis (1, i) and a `ring` identity. As an acceptance test it asks an implementer for
nothing beyond unfolding `hopfDifferential`. Delete it from `Suggested.lean` (and its line in the
module docstring); the README keeps the statement as the target and Check it already is.
`ae_hopfDifferential_eq_zero_of_parametricAreaOn_eq`, which carries the measurability and
finiteness, is the statement of that headline that tests something.

## N01 — Two bare section signs for another roadmap, where this roadmap has sections of the same number

In 3.4 (lines 631–632), "regularity for ∂̄ (§3.2, with the products of §1.2)" means
PseudoholomorphicCurveAnalysis §§3.2 and 1.2, but this roadmap has its own 3.2 and 1.2; in the
Scope (line 1175), "Its §2.4 (v)" means MinimalSurfacesInThreeManifolds §2.4, and this roadmap has
2.4. Write the roadmap's name before each sign. (The `*Needs:*` lines themselves are in the right
form.)

## N02 — The outward normal of 5.1 is written as minus the inward one although the pin has it

`TauCeti.outwardUnitNormal` (`TauCeti/Geometry/Manifold/Riemannian/Boundary/OutwardUnitNormal.lean`)
is the declaration `TauCeti.inwardUnitNormal` is defined from. `-inwardUnitNormal q` in
`preimage_sphere_eq_boundary_of_freeBoundary` and "ν the negative of Tau Ceti's
`TauCeti.inwardUnitNormal`" in 5.1 could name it directly.

## Supplier citations of the `*Needs:*` lines

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | SobolevMapsBetweenManifolds §§4.1, 4.8, 5.4, 10.4 | yes | yes | W^(1,p)_loc, colocal differential, intrinsic classes, comparison with ‖D(ι∘u)‖ = ‖Du‖ |
| 1.1 | DifferentialGeometry §12.4 | yes (numbered item) | yes | Riemannian measure |
| 1.2 | HopfRinow Layer 1 | yes | yes | the completed roadmap, cited in the README as Completed/HopfRinow: exponential map |
| 1.2 | HopfRinow Layer 2 | yes | yes | the completed roadmap: normal balls, Gauss lemma |
| 1.2 | RiemannianGeometry §R4.6 | yes (item 6 of R4) | yes | injectivity radius |
| 1.2 | DifferentialGeometry Layer 3 | yes | yes | flows |
| 2.1 | HopfRinow Layer 1 | yes | yes | the completed roadmap, cited in the README as Completed/HopfRinow: exponential map |
| 2.1 | DifferentialGeometry §12.3 | yes | yes | §12.5 is missing from the needs line (C01) |
| 2.1 | RiemannianGeometry §R5a | yes | yes | |
| 2.2 | RiemannianGeometry §R6; SobolevMapsBetweenManifolds §§9.2, 10.1, 10.4 | yes | yes | §9.2 states dπ = P and the Lipschitz bound; §10.1 tangency |
| 2.3 | CATZeroSpaces §§1.1, 3.3 | yes | yes | the 1-Lipschitz bound of §3.3 is a remark there (C03) |
| 2.3 | ContinuumRandomTrees §§1.1, 1.3, 1.4 | yes | yes | real trees geodesic; four-point condition; Λ-tree bridge |
| 2.4 | CATZeroSpaces §1.1 | yes | yes | CN inequality; the class `TauCeti.IsCATZeroSpace` is the midpoint form |
| 3.1 | PseudoholomorphicCurveAnalysis §2.4 | yes | yes | Riemann surfaces, isothermal coordinates |
| 3.1 | TeichmullerGeometry §0.1 | yes | **no** | R02 |
| 3.1 | TeichmullerGeometry §§0.4, 4.5 | yes | yes | markings; uniformization |
| 3.2 | SobolevMapsBetweenManifolds §§10.1, 10.4; DifferentialGeometry §12.4 | yes | yes | |
| 3.3 | TeichmullerGeometry §§0.4, 1.2 | yes | yes | marked quotient |
| 3.4 | MinimalSurfaces §6.3b | yes | yes | cited in the README as RiemannianGeometry/MinimalSurfaces §6.3b: m ≥ 3, u_z = z^k ψ, the route through PseudoholomorphicCurveAnalysis §§3.5, 3.2, 1.2 |
| 3.4 | PseudoholomorphicCurveAnalysis §§1.2, 3.2, 3.5; Poincare3D §9.5 | yes | yes | Poincare3D §9.5 treats surface targets for spheres |
| 4.1 | RiemannianGeometry §§R3, R5a, R6; SobolevMapsBetweenManifolds §§9.2, 10.1 | yes | yes | |
| 4.2 | RiemannianGeometry §R5c | yes | yes | L = ∇*∇ + K with K smooth symmetric |
| 4.3 | DifferentialGeometry Layer 3, §12.3 | yes | yes | |
| 5.1 | DifferentialGeometry §12.5; PDE §3.2; RiemannianGeometry §R5e | yes | yes | PDE §3.2: bounded coefficients, interior ball; R5e: the domain setting, ∂D ≠ ∅ |
| 5.2 | RiemannianGeometry §§R5c, R5e | yes | yes | σ_j(ρ) variational, σ₀ = 0, weight smooth positive |
| 6.2 | SobolevMapsBetweenManifolds §§4.1, 10.1 | yes | yes | |
| 7.2 | RiemannianGeometry §R4.6 | yes | yes | |
| 7.3 | ContinuumRandomTrees §§1.1, 1.4 | yes | yes | PDE §5.1 and the Sobolev step are missing (R03) |

1.3, 6.1 and 7.1 cite no other roadmap. SingularRicciFlows §5.1 (Check of 6.1, Layer 6
Dependencies): found, states the flow ∂_t χ = Δ_(g′,g) χ.

## Dependency and section checks

```
depcheck: 50 roadmaps, 174 edges, 0 problem(s)
sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD or CYCLE line. Every supplier named on a `*Needs:*` line is on main (ten under
`TauCetiRoadmap/`, HopfRinow under `Completed/`). DiffeomorphismGroupsOfThreeManifolds,
HigherTeichmullerTheoryDictionary, MinimalSurfacesInThreeManifolds and CATZeroSpacesPartII are
named only as consumers or neighbours, on no `*Needs:*` line.

## The adversarial pass

`Suggested.lean` (17 declarations; I ran no Lean and compared the elaborated types with the README):

| declaration | context that matters | instances tried, values on each side | result |
|---|---|---|---|
| `energyDensity` | fibre norms from `RiemannianBundle`; `stdOrthonormalBasis` of T_xM | (2x, y): (4 + 1)/2 = 5/2; id of S²: 2/2 = 1; dim 0: empty sum 0 | determines e; operator norm would give 2 |
| `energyOn` | `riemannianVolume`, lower integral | id of S²: 1 · 4π; φ = x on unit square: ½ against 1 for `TauCeti.Manifold.dirichletEnergy` (∫‖grad‖², no ½, read at the pin) | agrees with README |
| `ksConstant` | `volume (ball 0 1)⁻¹` | n = 1: ½; n = 2: 1/π; n = 3: 3/(4π); n = 0: 1 with empty sphere | = n/ω_(n−1) |
| `ksApproxDensity` | ball of T_xM in the Riemannian norm; `toSphere` of total mass n·vol(Bⁿ) | linear A on ℝⁿ: c_n · n vol(Bⁿ) · abs(A)²/n = abs(A)²; id of ℝ²: 2; n = 1: (d₊² + d₋²)/(2ε²); with 1/ω_(n−1): abs(A)²/n | basis-independent (orthogonal invariance); wrong constant excluded by the linear instance |
| `ksEnergyOn`, `MemW12Loc`, `IsEnergyMinimizing` | sup over φ with `tsupport φ ⊆ U`, limsup along `𝓝[>] 0` | constant map: 0; id of flat torus cover: ½ · 2 · 1 = 1; unit-speed curve on an interval: minimizing iff d(u(s), u(t)) = c·abs(s − t) | match 1.2 and 2.3 |
| `tendsto_lintegral_ksApproxDensity` | M boundaryless, Hausdorff, second countable; N with `IsRiemannianManifold`, boundary allowed | id of ℝ²: 2 = 2e; curve of speed 1: 1 = 2 · ½; n = 0: 0 = 0; incomplete M (open disc): truncation invisible once ε < 1 − r | true |
| `tensionField` | acceleration at 0 of t ↦ u(exp_x(t e_i)); `expDomain` open | u = x² on ℝ: 2; id of Sⁿ: 0; curve: ∇_γ′γ′ | = tr ∇du for C² u |
| `forall_hasDerivAt_energyOn_iff_tensionField_eq_zero` | both models boundaryless; energy on K only | M = ∅ or dim 0: both sides true; K = ∅: derivative 0; u = x², Φ = u + tχ: derivative −2∫χ ≠ 0 and τ = 2 ≠ 0; circle in closed disc (target with boundary): τ = −u but critical, excluded by `J.Boundaryless`; non-Hausdorff N: chart variation still C² | true |
| `mvfderiv_coe_tensionField_sphere` | round metric instance `TauCeti.instRiemannianBundleSphere` | id of Sⁿ: −n x + n x = 0; equator of S²: −u + u = 0; k = 0: both sides 0 | true, signs right |
| `hopfDifferential` | value on 1 and `Complex.I` | (ax, by): (a² − b²)/4; z + ½ z̄: ½; z̄: 0 | = h(f_z, f_z) |
| `riemannianJacobian_eq_sqrt_hopfDifferential` | `stdOrthonormalBasis ℝ ℂ` need not be (1, i); both sides basis-independent | (2x, y): √(25/4 − 9/4) = 2; (x + y, y): 9/4 − 5/4 = 1 = det | true; padding (C04) |
| `ae_hopfDifferential_eq_zero_of_parametricAreaOn_eq` | f C¹ on open U ⊇ s, s measurable, E ≠ ⊤ | (2x, y) on ℂ: E = Area = ∞, φ = ¾, excluded by `hE`; z on unit disc: π = π, φ = 0; s null: vacuous a.e. | true; finiteness needed |
| `preimage_sphere_eq_boundary_of_freeBoundary` | compact connected, half-space model of dim n + 1 ≥ 1, C¹ metric | [0, 2] → B¹, u = t − 1: preimage {0, 2}, λ = 1 = 2/L; id of D²: λ = 1; constant in S^k: excluded by `hnc`; ∂M = ∅: harmonic ⇒ constant, vacuous | true |
| `IsRegularPoint` | `S.OrdConnected`, ι isometry | tripod map: z ≠ 0 regular, 0 singular; constant map: S a point | matches 7.3 |
| `exists_harmonic_factor_of_isRegularPoint` | T complete metric, u continuous and minimizing | u(x) = (x, 0) into ℝ²: f = x, density 1 = (f′)²; constant u: f constant, 0 = 0; tripod at z = 1: f = Re((2/3)z^(3/2)), density abs(z) | true; route unowned at two steps (R03) |

README targets (21 sections; the values I recomputed):

| statement | instances and values | result |
|---|---|---|
| Conventions: norms, energy, Laplacian, curvature, c_n, complex coordinates, actions | abs(A)² = 5, ‖A‖² = 4; E(id S²) = 4π; Δ_g x_i = −2x_i; h(∂_z, ∂_z) formula at (ax, by); `deckFundamentalGroupEquiv_symm_op`: op g ↦ `loopDeck g⁻¹` at the pin | all hold |
| 1.1 scaling, conformal invariance | λ^(m−2), m = 2: 1 | holds |
| 1.2 Checks | linear map: abs(A)²; Lipschitz bound nL², attained by id of ℝⁿ (n); n = 1 formula | hold |
| 1.3 Checks | torus: 1 by both energies; PW26 (3.4): ½ · 4 · ‖Φ‖ = 2‖Φ‖, read in the source | hold |
| 2.1 | u_(z z̄) = (λ/4)τ for N = ℝ; Δ(u²) = 2abs(∇u)²; τ(x²) = 2, d*∇du = −2 | hold |
| 2.2 Checks | x/abs(x): ∫ 2/r² = 8π, Δ(x/r) = −2x/r³; derivative of P_y φ | hold |
| 2.3 Checks | interval: ∫abs(u′)² ≥ d²/(t − s); great-circle arc longer than π | hold; projection needs the closure (C03) |
| 2.4 route and Checks | (a − c/2)² ≤ (a² + b²)/2 − c²/4 ⇔ (a − c)² ≤ b²; a ≥ c/2 from a ≥ b, a + b ≥ c; ℝ: 4 ≤ 4; square: 2√2 > 2; {0, 1} not geodesic | holds; matches the class field of `TauCeti.IsCATZeroSpace` |
| 3.1 | Φ(Jv) = −Φ(v); ρ f_z conj(f_z̄): z + ½ z̄ gives ½, real formula ¼(9/4 − 1/4) = ½ | hold |
| 3.2 | ab − c² identity; (2x, y); z^d: 4πd; SS26 (6): 2√(e²/4 − abs(φ)²) = J | hold |
| 3.3 | T² ⊂ T³; inf Area ≤ inf E_ρ | hold |
| 3.4 definition | (2x, y): immersion, B = ∅, not conformal, admitted | **fails** (R01) |
| 3.4 Checks | (z², z³): abs(z)²(4 + 9abs(z)²); boundary example: Re s ≥ ½, Re s^(1/2) ≥ abs(s)^(1/2)/√2, zeros at 1 − (nπ)⁻⁴ | hold |
| 4.1 | S^k: ∫(abs(dv)² − abs(du)²abs(v)²); equator: −2π; D²π(v, v) = −abs(v)²y; flat circle: ∫abs(dw)² | hold |
| 4.2 | id of S²: Q = ∫(abs(dα)² + abs(δα)² − 2abs(α)²) ≥ 0, kernel 3 + 3 = 6 | holds |
| 4.3 | 1-D: −½∫abs(u′)²X′; x/abs(x): S = x̂x̂ᵀ/r², ∂_j(x_i x_j/r⁴) = (4 − 4)x_i/r⁴ = 0, flux ε⁻²∫x̂ = 0 | hold |
| 5.1 | interval λ = 2/L; E = ½∫abs(∂_ν u); iff with ∂M ≠ ∅ | hold |
| 5.2 | id of Sⁿ: −n, 0 (n + 1 times), n + 2: index 1; disc 0, 1, 1, 2, …: index 1; interval with ρ = 2/L: σ₁(ρ) = 1; g_u = ½abs(du)²g and λ₁ = 2 read in KS24b §2.3 | hold |
| 6.1, 6.2 | r Q_r = k sin Q; energy 2πk∫₀^π sin Q dQ = 4πk; decay r^(−k−2) | hold |
| 7.1, 7.2 | √z: abs(v) = abs(z)^(1/2); ℂ × ℝ: ≤ (9/4) r · (4/3)πr³ = 3πr⁴; Klein bottle generators read at the pin | hold |
| 7.3 Checks | 0.342 e^(±70°i): squared distance 1 + 0.1170 − 0.2339 = 0.8830 < 0.9025; height (2/3)(0.2000)(0.2588) = 0.0345 | hold |

## Verified sound

- Declarations read: 17 of 17 (7 theorems, 10 definitions); no sorry'd data, no `set_option`, no
  `lemma`, each definition used by a stated theorem. Every pinned declaration the file uses was
  opened: `laplaceBeltrami` (div of `mgradient`), `riemannianJacobian`, `mapDirichletEnergyDensity`,
  `mapDirichletEnergyOn`, `CovariantDerivative.acceleration`, `inwardUnitNormal`, the sphere
  instances, `expDomain` and `riemannianExp`.
- Headline theorems: the four statements of the Summary are stated (tension and criticality with
  the sphere formula; area and Hopf differential; the Korevaar–Schoen normalisation with the
  regular-point factorisation; free boundary). The one clause not stated, the count of weighted
  Steklov eigenvalues, is named in the module docstring with the missing carrier, and I confirmed
  that neither pin has Steklov eigenvalues or a Dirichlet-to-Neumann map. 2.4 is statable at the
  pins but is not a headline of this roadmap.
- README targets read: all 21 sections, the Conventions, Scope and contracts. Check items read: 106; every
  one that carries a computed value was recomputed (the table above gives the values); one needs a
  word (C03), none is false.
- 2.4 (the statement placed here for CATZeroSpaces Layer 6): precise, in that roadmap's generality
  (geodesic pseudometric spaces), its derivation visible from CATZeroSpaces §1.1 and the class
  field at the pin; not a target on main (CATZeroSpaces has it as a remark in the Layer 1 Examples)
  nor in the pins.
- Locators verified in the texts: 38, in 11 sources (HWZ26 Definition 3.1, Example 3.2, (5), (16),
  §5.1, Definition 5.3, Theorems 5.7, 5.15, 5.19, Remark 5.13, pp. 3, 7, 16–20, 22–23; KS24 (2.1),
  (2.2), (2.3), V(u), the index, Definitions 4.8, 4.17; KS24b §§2.3, 2.4, 2.6; SS26 Definitions 2.3,
  2.4, Remark 2.5, (6), (7), §2.2.1, §1.1; PW26 §3.2, §3.3, (3.4); JLS25 (1.1), (1.2), §2.2.1,
  Theorem 2.7, Remark 2.8; JL22 (1.2); Wen16 Definitions 3.9, 3.10, (3.5), (3.6); TW20 p. 1; GS92
  §6 and Theorem 6.4, printed p. 225; DDW98 Theorem 3.1).
- Sibling citations checked: 25 rows above, one failing (R02). Ownership: no roadmap on main states
  the tension field, the Hopf differential, the Korevaar–Schoen energy or weakly harmonic maps;
  SingularRicciFlows §5.1 is the only other harmonic map heat flow and is cited.
- Policy: the pull request changes only the package folder; no pull-request numbers or process
  words in the README or the docstrings; no gap wording.

## Not verifiable

- KS93 and Str85 are cited by locator without the text (settled as uncertified); KS93 Theorems 1.10
  and 2.4.6 and §2.2 were checked only through HWZ26's restatements.
- Not opened: KS24 §1, pp. 2–3; PW26 §3.1 (the list of existence theorems).
- MinimalSurfacesInThreeManifolds and CATZeroSpacesPartII are open pull requests whose files were
  not among those given to this pass; what the Scope says of their §§2.3, 2.4 (v) and 3.4 was not
  re-read. HigherTeichmullerTheoryDictionary (cites SS26 Definition 2.26 only) and
  DiffeomorphismGroupsOfThreeManifolds §5.2 (least-area annuli and tori) were read and agree.
- The journal volumes and years in the References were not checked on publishers' pages.

Source independence: 12 passages compared with 7 sources (HWZ26, KS24, KS24b, SS26, PW26, JLS25, Wen16), none shared beyond formulas and standard names; largest share HWZ26, 27 of 122 source mentions; contents compared with HWZ26 (its §§1–7): independent, only 1.2, 7.2 and 7.3 meet its §§5.1, 3.1 and 5.2–5.3, in another order.
Research link: The sections are the definitions in which Karpukhin–Stern (2024), Sagman–Smillie (2026), He–Wentworth–Zhang (2026), Pan–Wolf (2026) and Jendrej–Lawrie–Schlag (2025) state their theorems; this rests on the README's Downstream consumers and on the texts of those papers, read at the cited locators.
Scope: mainstream mathematics — harmonic maps: Gromov–Schoen, Publ. Math. IHÉS 76 (1992), printed running head read; Korevaar–Schoen, Comm. Anal. Geom. 1 (1993), and the Inventiones, Annals, Acta, Duke and Forum Pi papers as the References give them, their arXiv texts read, venues not opened.

## Source issues

- **Misprint** in HWZ26 at §5.1, p. 16 (the display defining finite energy): the source says the test functions are compactly supported smooth functions on M; it should be on Ω, the domain of the map; affects nothing.
- **Misprint** in HWZ26 at §5.1, p. 17 (the definition of harmonic): the source says a map in the local Sobolev class with values in ℝ is called harmonic; it should be with values in X; affects nothing.
- **Error** in HWZ26 at (16), p. 16, with §5.3, p. 20, and Theorem 5.19 (3)–(4), p. 22: the source normalises the approximate density by the sphere's area, so a smooth map has density abs(du)²/n, yet uses the same symbol as the norm of the two-valued form; it should carry the factor n (the constant n/ω_(n−1)); affects nothing.
- **Misprint** in KS24 at §2, p. 11 (the display defining the sections of the pull-back bundle): the source says v(x) lies in the tangent space of N at du(x); it should be at u(x); affects nothing.
- **Misprint** in KS24 at §2, p. 12 (the display defining the index on a domain): the source says the index is a set of dimensions; it should be the maximum of that set; affects nothing.
- **Misprint** in JLS25 at Remark 2.8 and Lemma 2.9, p. 11: the source refers to the well-posedness statement as Lemma 2.7; it should be Theorem 2.7; affects nothing.
- **Misprint** in Wen16 at Definition 3.9, p. 27: the source says the equivariance holds for all x in X; it should be for all x in the universal cover; affects nothing.

## For the human reviewers

- **Licence.** JL22, Wen16, TW20 and DDW98 are cited as arXiv preprints only (References, lines 1363–1372); each carries a Check or a convention, none a headline target.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5d94dd7696feaac15cc6bd51da1f4ea25f66fc4f", "job": "RT-HarmonicMapsDictionary~1b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
