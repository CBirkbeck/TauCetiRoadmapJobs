<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/39372#issuecomment-7868336152 -->
Red team round 2 pass b (claude) of d1e535c

Verdict: needs_changes

**Source independence:** 17 passages compared with 7 sources (the 12 of the first round, and 5 of the changed text against HWZ26 §5.1 and Theorems 5.7–5.15), none shared beyond formulas and standard names; largest share HWZ26, 30 of 137 source mentions; contents compared with HWZ26 (its §§1–7): independent, only 1.2, 7.2 and 7.3 meet its §§5.1, 3.1 and 5.2–5.3, in another order.

**Research link:** The sections are the definitions in which Karpukhin–Stern (2024), Sagman–Smillie (2026), He–Wentworth–Zhang (2026), Pan–Wolf (2026) and Jendrej–Lawrie–Schlag (2025) state their theorems; this rests on the README's Downstream consumers and on the texts of those papers, read at the cited locators.

**Scope:** mainstream mathematics — harmonic maps: Gromov–Schoen, Publ. Math. IHÉS 76 (1992), printed running head read; Korevaar–Schoen, Comm. Anal. Geom. 1 (1993), and the Inventiones, Annals, Acta, Duke and Forum Pi papers as the References give them, their arXiv texts read, venues not opened.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The forward half of the real-valued item of 1.2 is derived from KS93's existence of directional energies, which the roadmap cites without a locator and places outside its scope, so the headline of 7.3 rests on a theorem nobody owns

   An implementer of `exists_harmonic_factor_of_isRegularPoint` follows 7.3 to "1.2, real-valued
   maps" and there meets, as the first step of the route, "The directional energy of the item above
   bounds ∫_K Ze_ε dµ as ε → 0". The item above says of that directional energy "Its existence is
   KS93's, as HWZ26 §5.1, p. 17, cites it without a finer locator", the Scope lists "the existence of
   the Korevaar–Schoen density and directional energies (KS93 Theorem 1.10)" under *Outside this
   roadmap*, KS93 is cited by locator without its text, and HWZ26 (line 748) only says that the limit
   exists "by [KS93]". So the one theorem of Layer 7 that the acceptance test states cannot be proved
   from this roadmap, its suppliers and the pins: it needs a theorem of KS93 for general metric
   targets that no section, supplier or pinned declaration provides. The statement of the item is
   true; only this step of its route is unowned.

   The step is not needed. For a real function the weak derivative comes straight from the
   approximate densities, with the change of variables the item already uses. Let U be relatively
   compact and open, f locally L² with limsup ∫ φ e_ε(f) dµ < ∞ for a φ ∈ C_c(U), 0 ≤ φ ≤ 1, equal to
   1 on the support of a smooth vector field W with compact support in a chart domain inside U, and
   let (E_a) be a g-orthonormal frame there. Put
   I_ε = ∫ dµ(x) ∫ over S_x of ⟨θ, W(x)⟩ (f(exp_x(εθ)) − f(x))/ε dσ_x(θ).
   By Cauchy–Schwarz, |I_ε| ≤ (ω_(n−1)/n)^(1/2) ‖W‖_(L²) (c_n⁻¹ ∫ φ e_ε dµ)^(1/2). The term with f(x)
   integrates to 0 because θ ↦ ⟨θ, W⟩ is odd. In the other term fix the coefficients of θ in the
   frame and change variables along x ↦ exp_x(εθ(x)), a diffeomorphism onto its image with Jacobian
   1 + ε div θ + O(ε²) for small ε ("the first item above" of the route); letting ε → 0 and using
   ∫ θ^a θ^b dσ = (ω_(n−1)/n) δ^(ab) gives I_ε → −(ω_(n−1)/n) ∫ f div W dµ. Hence
   |∫ f div W dµ| ≤ C ‖W‖_(L²), so f has a weak gradient in L²(U), which is membership in the class
   of SobolevMapsBetweenManifolds §4.1. Tested: for f(x) = x on ℝ and W = ψ ∂_x, I_ε = 2∫ψ and
   −(ω_0/1)∫ xψ′ = 2∫ψ; for the Heaviside function I_ε → 2ψ(0) while the bound is of order ε^(−1/2),
   so no L² derivative is produced, as the jump Check of 1.2 requires.

   Smallest repair: replace the first sub-item of the route of the real-valued item by this argument
   (the directional energy, the flow of Z and the pinned difference-quotient criterion then leave the
   route, and `TauCeti.flowOf` and the criterion stay on the `*Needs:*` line only if the directional
   energy item keeps them). If the route through directional energies is preferred, the bound it
   uses must become a target of 1.2 with its own derivation, since KS93's theorem is outside the
   roadmap.

**Summary.** One finding (P2), one small correction and one format note. Every finding of the first
round is repaired or rightly disputed at this head, and no repair made a stated result false. The
six theorems of `Suggested.lean` are true as typed on every instance I computed. The finding is in
the text the first round added: the new real-valued item of 1.2, on which the headline of 7.3 now
rests, takes its first step from a theorem of KS93 that the roadmap cites without a locator and
lists as outside its scope, where an elementary argument with the tools already in the item does
the same work.

## The first round, finding by finding

- **Pass a F01 and pass b F02 (TeichmullerGeometry §0.1 cited for K_X and H⁰(X, K_X^⊗2)): disputed,
  and the dispute is right.** On main the opening paragraph of TeichmullerGeometry §0.1 ends by
  consuming ComplexKahlerGeometry K4 "to identify on a closed curve X the canonical bundle K_X, its
  tensor powers, smooth sections, Beltrami differentials and holomorphic quadratic differentials
  H⁰(X, K_X^⊗2)", and its `*Needs:*` line ends with ComplexKahlerGeometry K4. I had read only the
  API bullets of that section. The citation holds; the contract line now says where in §0.1 the
  identification stands ("on a closed curve X, the canonical bundle K_X, its tensor powers and the
  holomorphic quadratic differentials H⁰(X, K_X^⊗2), identified there from ComplexKahlerGeometry
  K4"). Settled.
- **Pass a F02 (`mvfderiv_coe_tensionField_sphere` without Hausdorff): repaired.** The signature
  carries `[T2Space M]` and the docstring reads "from a Hausdorff Riemannian manifold without
  boundary". Recomputed: identity of Sⁿ, −nx + nx = 0; equator of S², −u + u = 0.
- **Pass b F01 (branched conformal immersions without conformality): repaired.** 3.4 now reads "a
  smooth weakly conformal f (Φ(f) = 0), immersive off a discrete set B, … Off B, f*h = e^(2w)|dz|²
  in a conformal coordinate", with the negative Check "(x, y) ↦ (2x, y) … is an immersion, so B = ∅
  … Φ(f) = ¾ dz² ≠ 0 (3.2), so it is not a branched conformal immersion". On the refuting instance:
  ¼(4 − 1) = ¾ ≠ 0, excluded. The consequence drawn after it, f*h = 2h(ψ, ψ̄)|z|^(2k)|dz|², is
  right: with h(f_z, f_z) = 0 the pull-back is 2h(f_z, f_z̄)|dz|².
- **Pass a F03 and pass b F03 (the route of 7.3): repaired in 7.3, partly in 1.2.** The route of
  7.3 now goes "f lies in the Sobolev class W^(1,2)_loc(V; ℝ) … (1.2, real-valued maps)", then
  minimality gives ∫⟨∇f, ∇ψ⟩ dµ = 0, then "f is smooth (PDE §5.1) and Δ_g f = 0"; PDE §5.1 on main
  states that smooth coefficients and data give a smooth solution, for H¹ weak solutions of
  divergence-form equations, which is the use. The `*Needs:*` line, the Layer 7 Dependencies and
  the contracts name SobolevMapsBetweenManifolds §4.1 and PDE §5.1. What is left is one step of the
  new item of 1.2: S01 below.
- **Pass a C01 (locators of dim_H S(u) ≤ n − 2): repaired.** "HWZ26 Theorem 5.8, p. 18; GS92
  Theorem 6.4, p. 225, is the case of locally finite trees". HWZ26 line 808 is Theorem 5.8 under
  the running head of p. 18; Theorem 5.7 (line 806), Remark 5.13 (line 864, p. 19) and Theorem
  5.15 (line 969, p. 20) are where the text puts them.
- **Pass a C02 and pass b C04 (`riemannianJacobian_eq_sqrt_hopfDifferential`): repaired.** The
  declaration is gone, the module docstring names the identity as a README target, and 3.2 keeps
  "Prove that … J f = √(e² − 4|φ|²)".
- **Pass b C01 (divergence theorem for the first variation): repaired.** 2.1 `*Needs:*` has
  "DifferentialGeometry §§12.3 and 12.5 (divergence and the divergence theorem, for the first
  variation)", and the Layer 2 Dependencies have the line for §12.5.
- **Pass b C02 (boundary convention): repaired.** "They have no boundary except in 3.4 and Layer 5."
- **Pass b C03 (projection onto ι(I)): repaired.** The Check of 2.3 extends ι to the closure of I
  and projects onto "the closure of ι(I), a complete convex set", and says that for open I the
  projection onto ι(I) need not exist. Instance: I = (0, 1) as a segment of ℝ², the point (2, 0)
  has nearest point (1, 0) in the closure and none in the open segment.
- **Pass a N01 and pass b N01 (bare section signs): repaired.** "PseudoholomorphicCurveAnalysis
  §3.2, with the products of PseudoholomorphicCurveAnalysis §1.2" in 3.4;
  "MinimalSurfacesInThreeManifolds §2.4 (v)" in the Scope; the SobolevMapsBetweenManifolds signs of
  the Conventions carry the name.
- **Pass a N02 and pass b N02 (outward normal): repaired.** `outwardUnitNormal q` in the theorem,
  `TauCeti.outwardUnitNormal` in 5.1; the pin has `TauCeti.neg_inwardUnitNormal`, so the statement
  is the one reviewed before.
- **Pass a N03 (3.2 on the needs line of 4.2): repaired.** "*Needs:* 4.1; RiemannianGeometry §R5c."

One repair left a stale pointer (C01) and one a long line (N01); neither touches a statement.

## C01 — The pointer "1.2 Check 3" in the last Check of 1.3 now lands on the jump Check

The leaf-space Check of 1.3 says "p is locally 2 Im w into a segment. So its density is 4 (1.2
Check 3)". The Check meant is the one on u = ι ∘ f; since the Heaviside Check was inserted before
it, it is the fourth, and the third is the jump of infinite energy. Write "(1.2, the ι ∘ f Check)",
as 7.3 does. The value is right: |d(2 Im w)|² = 4 and ½ · 4 · ∫|Φ| = 2‖Φ‖.

## N01 — Two lines of `Suggested.lean` exceed 100 characters

The second docstring line of `mvfderiv_coe_tensionField_sphere` (106 characters, since "Hausdorff"
was added) and the line of its statement with `WithLp.toLp 2 (fun i ↦ laplaceBeltrami …` (102).

## Supplier citations of the `*Needs:*` lines

Each was opened on main at this round (HopfRinow under `Completed/`).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | SobolevMapsBetweenManifolds §§4.1, 4.8, 5.4, 10.4 | yes | yes | |
| 1.1 | DifferentialGeometry §12.4 | yes | yes | Riemannian measure |
| 1.2 | HopfRinow Layers 1 and 2 | yes | yes | the completed roadmap, in `Completed/HopfRinow`: Layer 1 the exponential map, Layer 2 normal balls and the Gauss lemma |
| 1.2 | RiemannianGeometry §R4.6 | yes | yes | injectivity radius |
| 1.2 | DifferentialGeometry Layer 3 | yes | yes | flows |
| 1.2 | SobolevMapsBetweenManifolds §2.3 | yes | yes | mollification in W^(1,p)(U), on open sets of a vector space; used in charts |
| 1.2 | SobolevMapsBetweenManifolds §4.1 | yes | yes | W^(1,p)_loc(M; F) through chart representatives; C¹ functions are members |
| 2.1 | HopfRinow Layer 1 | yes | yes | the completed roadmap, in `Completed/HopfRinow`: the exponential map |
| 2.1 | DifferentialGeometry §§12.3, 12.5 | yes | yes | |
| 2.1 | RiemannianGeometry §R5a | yes | yes | |
| 2.2 | RiemannianGeometry §R6; SobolevMapsBetweenManifolds §§9.2, 10.1, 10.4 | yes | yes | |
| 2.3 | CATZeroSpaces §§1.1, 3.3 | yes | yes | §3.3: nearest points for complete convex C; the 1-Lipschitz bound is a remark there, used in a Check |
| 2.3 | ContinuumRandomTrees §§1.1, 1.3, 1.4 | yes | yes | |
| 2.3 | PDE §5.1 | yes | yes | smooth coefficients give smooth H¹ weak solutions; used by Checks |
| 2.4 | CATZeroSpaces §1.1 | yes | yes | the class `TauCeti.IsCATZeroSpace` at the pin is the midpoint CN form the route proves |
| 3.1 | PseudoholomorphicCurveAnalysis §2.4 | yes | yes | |
| 3.1 | TeichmullerGeometry §§0.1, 0.4, 4.5 | yes | yes | §0.1: last sentences of its opening paragraph |
| 3.2 | SobolevMapsBetweenManifolds §§10.1, 10.4; DifferentialGeometry §12.4 | yes | yes | |
| 3.3 | TeichmullerGeometry §§0.4, 1.2 | yes | yes | |
| 3.4 | MinimalSurfaces §6.3b | yes | yes | the sub-roadmap `RiemannianGeometry/MinimalSurfaces`: branched minimal immersions and their equivariant form |
| 3.4 | PseudoholomorphicCurveAnalysis §§1.2, 3.2, 3.5; Poincare3D §9.5 | yes | yes | |
| 4.1 | RiemannianGeometry §§R3, R5a, R6; SobolevMapsBetweenManifolds §§9.2, 10.1 | yes | yes | |
| 4.2 | RiemannianGeometry §R5c | yes | yes | |
| 4.3 | DifferentialGeometry Layer 3, §12.3 | yes | yes | |
| 5.1 | DifferentialGeometry §12.5; PDE §3.2; RiemannianGeometry §R5e | yes | yes | |
| 5.2 | RiemannianGeometry §§R5c, R5e | yes | yes | |
| 6.2 | SobolevMapsBetweenManifolds §§4.1, 10.1 | yes | yes | |
| 7.2 | RiemannianGeometry §R4.6 | yes | yes | |
| 7.3 | ContinuumRandomTrees §§1.1, 1.4; SobolevMapsBetweenManifolds §4.1; PDE §5.1 | yes | yes | the step of 1.2 behind "1.2, real-valued maps" is S01 |

1.3, 6.1 and 7.1 cite no other roadmap. Named outside `*Needs:*` lines and read at their heads:
MinimalSurfacesInThreeManifolds §2.3 (weakly harmonic maps with test functions supported in the
interior, the Hopf differential) and §2.4 (v), CATZeroSpacesPartII §3.4 (real trees are CAT(κ),
through angles), DiffeomorphismGroupsOfThreeManifolds §5.2, SingularRicciFlows §5.1,
RiemannianGeometry/Surfaces §5.1, Poincare3D §9.2: each says what the README says of it.

## Dependency and section checks

```
depcheck: 50 roadmaps, 174 edges, 0 problem(s)
sections: 0 finding(s) against dc0e3e44195d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE, UNRESOLVED or HELD line. The pull request changes only the package folder.

## The adversarial pass

`Suggested.lean` (16 declarations). I ran no Lean; I compared the elaborated types provided with
the README statements: no binder is lost, and the two signatures the repair changed are as the
README has them.

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| `energyDensity`, `energyOn` | (2x, y) on the unit square; identity of S²; dim M = 0 | (4 + 1)/2 = 5/2, E = 5/2 (operator norm: 2); e = 1, E = 4π; empty sum 0 | determine e and E | none |
| `ksConstant` | n = 0, 1, 2, 3 | 1; ½; 1/π; 3/(4π) | = n/ω_(n−1) | none |
| `ksApproxDensity` | linear A on ℝⁿ; n = 1; Heaviside | c_n · n vol(Bⁿ) · abs(A)²/n = abs(A)²; (d₊² + d₋²)/(2ε²); 1/(2ε²) on (−ε, ε) | matches 1.2; HWZ26's constant gives abs(A)²/n | none |
| `ksEnergyOn`, `MemW12Loc`, `IsEnergyMinimizing` | constant; identity over the flat torus; curve on an interval; x and abs(x) on ℝ | 0; ½ · 2 · 1 = 1; minimizing iff d(u(s), u(t)) = c·abs(s − t); x minimizing, abs(x) not | match 1.2 and 2.3 | none |
| `tendsto_lintegral_ksApproxDensity` | identity of ℝ²; unit-speed curve; open unit disc (incomplete) | 2 = 2e; 1 = 2 · ½; truncation invisible for ε < 1 − r | true | none |
| `tensionField` | x² on ℝ; identity of Sⁿ | 2; −nx + nx = 0 | = tr ∇du | none |
| `forall_hasDerivAt_energyOn_iff_tensionField_eq_zero` | u = x² with Φ = u + tχ; K = ∅; dim M = 0; circle in the closed disc | derivative −2∫χ ≠ 0 and τ = 2; both sides true; both true; τ = −u yet critical, excluded by `J.Boundaryless` | true; the variation field vanishes off K, so ∫_K⟨du, ∇V⟩ = −∫⟨τ, V⟩ has no boundary term | none |
| `mvfderiv_coe_tensionField_sphere` | identity of Sⁿ; equator of S²; k = 0 | 0 = −nx + nx; 0 = −u + u; 0 = 0 | true with `[T2Space M]` | none |
| `hopfDifferential` | (ax, by); z + ½z̄; z̄ | (a² − b²)/4; ½; 0 | = h(f_z, f_z) | none |
| `ae_hopfDifferential_eq_zero_of_parametricAreaOn_eq` | (2x, y) on ℂ; z on the unit disc; s null | ∞ = ∞ with φ = ¾, excluded by `hE`; π = π, φ = 0; vacuous | true | none |
| `preimage_sphere_eq_boundary_of_freeBoundary` | [0, L] → B¹ affine; identity of D²; constant in S^k; ∂M = ∅ | ends antipodal, abs(w) = 2/L = λ; λ = 1; excluded by `hnc`; harmonic so constant, vacuous | true; Δabs(u)² = 2abs(du)² ≥ 0 with a C¹ metric has continuous coefficients | none |
| `IsRegularPoint`, `exists_harmonic_factor_of_isRegularPoint` | (x, 0) into ℝ²; tripod map at z = 1 and at 0; constant u; competitor f + tψ clamped | f = x, density 1; f = Re((2/3)z^(3/2)), density abs(z), 0 singular; f constant, 0 = 0; e_ε(clamp g) ≤ e_ε(g) and the competitor has finite energy on every relatively compact open set | true; route S01 | S01 |

README (21 sections, Conventions, Scope, contracts; values recomputed this round):

| statement | instances and values | result | change |
|---|---|---|---|
| 1.2 real-valued item, forward half | f = x: I_ε = 2∫ψ = −2∫xψ′; Heaviside: bound of order ε^(−1/2), no L² derivative | true; route through KS93 | S01 |
| 1.2 real-valued item, converse | seminorm: (∫φe_ε(f))^(1/2) within (C∫_W abs(∇(f − h_k))²)^(1/2) of (∫φe_ε(h_k))^(1/2); identity-type h = x₁: e_ε = 1 ≤ n | holds | none |
| 1.2 Checks | Heaviside: 2ε · φ(0)/(2ε²) = φ(0)/ε; Lipschitz: c_n ω_(n−1) L² = nL², attained by the identity (n) | hold | none |
| 1.3 leaf-space Check | abs(d(2 Im w))² = 4; ½ · 4 · ‖Φ‖ = 2‖Φ‖ | holds; pointer stale | C01 |
| 2.1, 2.2 | circle in the disc: d/dt abs(u_t)² = 0 at 0, so ∂_t u ⟂ u and the first variation ∫⟨u, V⟩ = 0; x/abs(x): ∫ 2/r² = 8π, Δ(x/r) = −2x/r³ = −abs(du)²u; sphere: ∫⟨du, dφ⟩ = ∫abs(du)²⟨u, φ⟩ | hold | none |
| 2.3 Checks | interval: ∫abs(u′)² ≥ d²/(t − s); ι ∘ f with I = (0, 1): projection exists only onto the closure; X = ℝ: minimizer ⇒ ∫⟨∇u, ∇ψ⟩ = 0 | hold | none |
| 2.4 | (a − c/2)² ≤ (a² + b²)/2 − c²/4 ⇔ (a − c)² ≤ b²; ℝ with 0, 2, 1, 3: 2 = 3 − 1 and 4 ≤ 4; unit square: 2√2 > 2; {0, 1}: four-point but not geodesic | holds against the class at the pin | none |
| 3.1, 3.2 | ρ f_z conj(f_z̄) at z + ½z̄: ½ = ¼(9/4 − 1/4); e² − 4abs(φ)² = ab − c²; (2x, y): √(25/4 − 9/4) = 2 | hold | none |
| 3.4 | (2x, y): Φ = ¾, excluded; z^d: k = d − 1; (z², z³): abs(z)²(4 + 9abs(z)²) | definition determines the notion | none |
| 4.1, 4.2, 4.3 | S^k: Q = ∫(abs(dv)² − abs(du)²abs(v)²); equator: −2π; identity of S²: ∫(abs(dα)² + abs(δα)² − 2abs(α)²) ≥ 0, kernel 3 + 3; S_u of x/abs(x): ∂_j(x_i x_j/r⁴) = (4 − 4)x_i/r⁴ | hold | none |
| 5.1, 5.2 | interval: λ = 2/L; Sⁿ: −n, 0 (n + 1 times), n + 2, index 1; disc: 0, 1, 1, 2, …, index 1; g_u = ½abs(du)²g: Rayleigh quotient below 2 ⇔ L_u negative | hold | none |
| 6.1, 6.2 | rQ_r = 2k r^k/(1 + r^(2k)) = k sin Q; energy 2πk∫₀^π sin Q dQ = 4πk; abs(∇²Ψ)² r ~ r^(−2k−3) integrable | hold | none |
| 7.2, 7.3 | ℂ × ℝ: (9/4) r · (4/3)πr³ = 3πr⁴; 0.342 e^(±70°i): 1 + 0.1170 − 0.2339 = 0.8830 < 0.9025, height (2/3)(0.2000)(0.2588) = 0.0345; abs(∇u)² = abs(z) | hold | none |

## Verified sound

- Declarations read: 16 of 16 (6 theorems, 10 definitions, each definition with a real body and
  used by a stated theorem); no `set_option`, no `lemma`, no sorry'd data. Pinned declarations
  reopened this round: `TauCeti.IsCATZeroSpace`, `TauCeti.IsGeodesicSpace`,
  `TauCeti.LambdaMetric.IsTree.four_point`, `TauCeti.outwardUnitNormal`,
  `TauCeti.neg_inwardUnitNormal`, `TauCeti.Manifold.mgradient`,
  `TauCeti.exists_norm_le_hasWeakLineDerivOn_of_frequently_eLpNorm_inv_mul_sub_le` (one constant
  for all compact subsets, the bound asked frequently as t → 0). Neither pin has a tension field,
  a Hopf differential or a Korevaar–Schoen energy.
- Headline theorems: the four statements of the Summary are stated (tension and criticality with
  the sphere formula; area and Hopf differential; the Korevaar–Schoen normalisation with the
  regular-point factorisation; free boundary). The clause on weighted Steklov eigenvalues is named
  in the module docstring as not statable, with the missing carrier. Nothing in the file is
  padding now.
- README targets read: all 21 sections with the Conventions, Scope and contracts, every line.
  Check items read: 108, each with a computed value recomputed (tables above); none false.
- 2.4, the statement kept here for CATZeroSpaces Layer 6: stated in that roadmap's generality,
  derived visibly from CATZeroSpaces §1.1 and the class at the pin; CATZeroSpaces on main has it
  only as a remark (Layer 1 Examples); CATZeroSpacesPartII §3.4 at its open head proves the tree
  case by another route, and the Scope says so accurately.
- Locators verified in the texts this round: 6 (HWZ26 Theorems 5.7, 5.8, 5.15, Remark 5.13, the
  directional-energy paragraph of §5.1, p. 17, and the definition of harmonic there); the 38 of
  the first round stand, their text being unchanged.
- Sibling citations checked: 27 rows above and 7 outside `*Needs:*` lines, all holding.
- Ownership: searched the roadmaps on main and the open heads for the Korevaar–Schoen energy and
  for the four-point condition. No other roadmap states the first; the second is defined in
  ContinuumRandomTrees §1.3 (cited) and, with a constant, in open roadmaps on hyperbolic groups,
  none of which states the CAT(0) consequence.
- Policy: no process words, pull-request numbers, gap wording or machine paths in the README or
  the docstrings; `additions.json` records 2.4 as this roadmap's own section, with no unit file.

## Not verifiable

- KS93 and Str85 are cited by locator without the text; KS93 Theorems 1.10 and 2.4.6, §2.2 and
  the directional-energy theorem are known here only through HWZ26's restatements.
- Not opened: KS24 §1, pp. 2–3; PW26 §3.1.
- The journal volumes and years of the References were not checked on publishers' pages.

Source independence: 17 passages compared with 7 sources (the 12 of the first round, and 5 of the changed text against HWZ26 §5.1 and Theorems 5.7–5.15), none shared beyond formulas and standard names; largest share HWZ26, 30 of 137 source mentions; contents compared with HWZ26 (its §§1–7): independent, only 1.2, 7.2 and 7.3 meet its §§5.1, 3.1 and 5.2–5.3, in another order.
Research link: The sections are the definitions in which Karpukhin–Stern (2024), Sagman–Smillie (2026), He–Wentworth–Zhang (2026), Pan–Wolf (2026) and Jendrej–Lawrie–Schlag (2025) state their theorems; this rests on the README's Downstream consumers and on the texts of those papers, read at the cited locators.
Scope: mainstream mathematics — harmonic maps: Gromov–Schoen, Publ. Math. IHÉS 76 (1992), printed running head read; Korevaar–Schoen, Comm. Anal. Geom. 1 (1993), and the Inventiones, Annals, Acta, Duke and Forum Pi papers as the References give them, their arXiv texts read, venues not opened.

## Source issues

- **Misprint** in HWZ26 at §5.1, p. 16 (the display defining finite energy): the source says the test functions are compactly supported smooth functions on M; it should be on Ω, the domain of the map; affects nothing.
- **Misprint** in HWZ26 at §5.1, p. 17 (the definition of harmonic): the source says a map in the local Sobolev class with values in ℝ is called harmonic; it should be with values in X; affects nothing.
- **Error** in HWZ26 at (16), p. 16, with §5.3, p. 20, and Theorem 5.19 (3)–(4), p. 22: the source normalises the approximate density by the sphere's area, so a smooth map has density abs(du)²/n, yet uses the same symbol as the norm of the two-valued form; it should carry the factor n (the constant n/ω_(n−1)); affects nothing.
- **Gap** in HWZ26 at §5.1, p. 17 (directional energies): the source says the weak limit of the directional difference quotients exists by Korevaar–Schoen, naming no theorem; it should give the theorem's number in that paper; affects nothing.
- **Misprint** in KS24 at §2, p. 11 (the display defining the sections of the pull-back bundle): the source says v(x) lies in the tangent space of N at du(x); it should be at u(x); affects nothing.
- **Misprint** in KS24 at §2, p. 12 (the display defining the index on a domain): the source says the index is a set of dimensions; it should be the maximum of that set; affects nothing.
- **Misprint** in JLS25 at Remark 2.8 and Lemma 2.9, p. 11: the source refers to the well-posedness statement as Lemma 2.7; it should be Theorem 2.7; affects nothing.
- **Misprint** in Wen16 at Definition 3.9, p. 27: the source says the equivariance holds for all x in X; it should be for all x in the universal cover; affects nothing.

## For the human reviewers

- **Licence.** JL22, Wen16, TW20 and DDW98 are cited as arXiv preprints only (the References at the end of the README); each carries a Check or a convention, none a headline target.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "d1e535cf080f31f8e301507ab65084f4caf223e7", "job": "RT-HarmonicMapsDictionary~2b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
