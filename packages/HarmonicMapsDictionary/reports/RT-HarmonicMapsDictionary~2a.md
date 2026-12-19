<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/39372#issuecomment-7868203389 -->
Red team round 2 pass a (claude) of d1e535c

Verdict: needs_changes

**Source independence:** 9 passages compared with 3 sources (HWZ26, KS24, PW26), none shared beyond formulas and three-clause definitions; largest share HWZ26, 29 of 132 source mentions; contents compared with HWZ26 (its sections 1 to 7): independent, only 1.2, 2.3, 7.2 and 7.3 meet its sections 5.1, 3.1, 5.2 and 5.3, in another order and among other material.

**Research link:** The sections are the definitions in which Karpukhin–Stern (2024), Sagman–Smillie (2026), He–Wentworth–Zhang (2026), Pan–Wolf (2026) and Jendrej–Lawrie–Schlag (2025) state their theorems, over Korevaar–Schoen (1993) and Gromov–Schoen (1992); this rests on the README's "Downstream consumers" and on the texts of HWZ26, KS24 and PW26 read at the cited locators.

**Scope:** mainstream mathematics — harmonic maps: Gromov–Schoen, Publ. Math. IHÉS 76 (1992); Korevaar–Schoen, Comm. Anal. Geom. 1 (1993); Karpukhin–Stern, Invent. Math. 236 (2024) and Duke Math. J. 173 (2024); the 2025–2026 articles as the References give them. Venues are the README's; arXiv texts read, publishers' pages not opened.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The route that makes a real function of finite Korevaar–Schoen energy a Sobolev function rests on the existence of directional energies, which the Scope puts outside the roadmap

   An implementer of `exists_harmonic_factor_of_isRegularPoint` follows the route of 7.3 to "So f lies
   in the Sobolev class W^(1,2)_loc(V; ℝ) … (1.2, real-valued maps)" (line 1124), and from there to
   the first step of the route of that item in 1.2 (lines 214 to 219): "The directional energy of the
   item above bounds ∫_K Ze_ε dµ as ε → 0". The item above (lines 175 to 179) says of the directional
   energy that "its existence is KS93's", cited through HWZ26 without a locator, and the Scope lists
   "the existence of the Korevaar–Schoen density and directional energies" under "Outside this
   roadmap" (line 1271). So the proof plan of a headline theorem, and of the Check of 2.3 on X = ℝ,
   uses a theorem that no section here, no supplier and no pinned declaration provides, and that the
   roadmap itself excludes. The statement of the item is true; only this step of its route is unowned.

   The step is not needed. The smallest repair is to replace the first sub-item of the route by a
   duality argument that uses only the approximate densities and the change of variables already
   used in the second sub-item:

   - For a frame-constant unit direction field θ on a chart and small ε, Ψ_(ε,θ)(x) = exp_x(εθ(x)) is
     a diffeomorphism near the support of a test function ψ, with Jacobian 1 + O(ε). Changing
     variables, ∫ (f ∘ Ψ_(ε,θ) − f) ψ dµ / ε → −∫ f div(ψ Θ) dµ, where Θ is the vector field with
     coefficients θ in the orthonormal frame (E_a).
   - Multiply by the coefficient θ^a and integrate over the unit sphere. By Cauchy–Schwarz in (x, θ),
     the left side is at most (∫ φ e_ε(f) dµ / c_n)^(1/2) (ω_(n−1)/n)^(1/2) ‖ψ‖_(L²) for a cutoff
     φ equal to 1 on the support of ψ; the right side is −(ω_(n−1)/n) ∫ f div(ψ E_a) dµ, because the
     average of θ^a θ^b is δ_ab/n.
   - Taking the limsup, |∫ f div(ψ E_a) dµ| ≤ C ‖ψ‖_(L²) with C² a multiple of the energy of f on a
     neighbourhood of the support. In a chart this bounds the distributional derivatives of f on L²,
     and the pinned `TauCeti.exists_norm_le_hasWeakLineDerivOn_of_abs_integral_lineDeriv_mul_le`
     (`TauCeti/Analysis/Sobolev/TestFunctionLp/Basic.lean`) gives the weak derivatives in L².

   I tested this on the instances of the item. For f(x) = x on ℝ: the left side is ∫ψ, the bound is
   (∫φ)^(1/2) ‖ψ‖_(L²), which holds, and f′ = 1. For f = |x|: e_ε ≤ 1 and |∫ f ψ′| = |∫ sign · ψ| ≤
   (∫φ)^(1/2) ‖ψ‖_(L²). For the Heaviside function ∫ φ e_ε ≈ φ(0)/ε is unbounded, so no bound
   results, as it must: |∫ f ψ′| = |ψ(0)| is not bounded by ‖ψ‖_(L²). With this route the
   difference-quotient criterion and `TauCeti.flowOf` are no longer needed for the item (flows stay
   for the definition of directional energies), and the `*Needs:*` line of 1.2, the Layer 1
   Dependencies and the Tau Ceti contract name the duality criterion instead. The alternative, to
   keep the route and own the existence of directional energies as a target of 1.2, is far more work
   and contradicts the Scope.

**Summary.** One finding (P2), two small corrections, no format note. Round 1's six findings are
settled at this head: three questions repaired, one disputed with a reason that holds, and one
repaired in a way that brings in the finding below. Every Check and worked example was recomputed
and agrees with the statements of its section; the six theorems of `Suggested.lean` are true as
typed on every instance I computed.

Source independence: 9 passages compared with 3 sources (HWZ26, KS24, PW26), none shared beyond formulas and three-clause definitions; largest share HWZ26, 29 of 132 source mentions; contents compared with HWZ26 (its sections 1 to 7): independent, only 1.2, 2.3, 7.2 and 7.3 meet its sections 5.1, 3.1, 5.2 and 5.3, in another order and among other material.

Research link: The sections are the definitions in which Karpukhin–Stern (2024), Sagman–Smillie (2026), He–Wentworth–Zhang (2026), Pan–Wolf (2026) and Jendrej–Lawrie–Schlag (2025) state their theorems, over Korevaar–Schoen (1993) and Gromov–Schoen (1992); this rests on the README's "Downstream consumers" and on the texts of HWZ26, KS24 and PW26 read at the cited locators.

Scope: mainstream mathematics — harmonic maps: Gromov–Schoen, Publ. Math. IHÉS 76 (1992); Korevaar–Schoen, Comm. Anal. Geom. 1 (1993); Karpukhin–Stern, Invent. Math. 236 (2024) and Duke Math. J. 173 (2024); the 2025–2026 articles as the References give them. Venues are the README's; arXiv texts read, publishers' pages not opened.

## Round 1 findings at this head

- **Pass a F01 and pass b F02 (TeichmullerGeometry §0.1 cited for K_X and H⁰(X, K_X^⊗2)): disputed,
  and the reason holds.** On main, the opening paragraph of TeichmullerGeometry §0.1 ends by
  consuming ComplexKahlerGeometry K4 "to identify on a closed curve `X` the canonical bundle `K_X`,
  its tensor powers, smooth sections, Beltrami differentials … and holomorphic quadratic
  differentials `H⁰(X, K_X^⊗2)`", and its `*Needs:*` line ends with ComplexKahlerGeometry K4. The
  Check of 3.1 uses exactly this, for closed X. Settled; not raised again.
- **Pass a F02 (`mvfderiv_coe_tensionField_sphere` without Hausdorff): repaired.** The binder line
  now reads `[IsManifold I ∞ M] [T2Space M]` and the docstring says "from a Hausdorff Riemannian
  manifold without boundary". Identity of Sⁿ: −nx + nx = 0 = τ; great circle: −u + u = 0.
- **Pass b F01 (branched conformal immersions not asked to be conformal): repaired.** 3.4 now reads
  "a smooth weakly conformal f (Φ(f) = 0), immersive off a discrete set B, …", with the negative
  Check on (x, y) ↦ (2x, y): Φ = ¾ dz² ≠ 0, excluded.
- **Pass a F03 and pass b F03 (two unowned inputs of the route of 7.3): partly repaired.** The
  regularity step now reads "So f is smooth (PDE §5.1) and Δ_g f = 0", and PDE §5.1 on main states
  that smooth coefficients and data give a smooth solution. The Sobolev step is the new item
  "Real-valued maps" of 1.2; its second half (a Sobolev function has density |∇f|²) is
  self-contained, its first half is not: S01.
- **Pass a C01:** repaired ("dim_H S(u) ≤ n − 2 (HWZ26 Theorem 5.8, p. 18; GS92 Theorem 6.4, p. 225,
  is the case of locally finite trees …)"; HWZ26 line 808, under the running head of p. 18).
- **Pass a C02 and pass b C04:** repaired (the declaration is gone from `Suggested.lean`; 3.2 keeps
  "Prove that in a conformal coordinate … J f = √(e² − 4|φ|²)").
- **Pass b C01, C02, C03:** repaired ("DifferentialGeometry §§12.3 and 12.5 (divergence and the
  divergence theorem, for the first variation)"; "except in 3.4 and Layer 5"; "Extend ι to the
  closure of I … the closure of ι(I), a complete convex set").
- **Format notes N01, N02, N03:** applied (roadmap names before the section signs;
  `outwardUnitNormal q`; the `*Needs:*` line of 4.2 is "4.1; RiemannianGeometry §R5c").

One repair moved a pointer out of place (C01 below). No other repair introduced an error.

## C01 — In the last Check of 1.3, "1.2 Check 3" now points at the jump Check

The leaf-space Check (line 303) concludes "So its density is 4 (1.2 Check 3)". The third Check of
1.2 is now the one on the Heaviside function, inserted before the Check the pointer meant: "If
u = ι ∘ f with ι … an isometric embedding of an interval", which is the fourth. A reader who
follows the pointer finds a statement about infinite energy. Name the Check by its content, as 7.3
does ("1.2, the ι ∘ f Check").

## C02 — In 5.1, "Prove the forward direction" names the other implication

The item reads "Then u⁻¹(S^k) = ∂M iff u is nonconstant. Prove the forward direction, with
∂_ν u = λu on ∂M for λ = ⟨∂_ν u, u⟩ > 0, as `preimage_sphere_eq_boundary_of_freeBoundary`"
(lines 868 to 870). The Lean theorem and the route prove that a nonconstant u has u⁻¹(S^k) = ∂M,
which is the implication from right to left as the sentence is written. The other one is the easy
one (a constant u with values in S^k has u⁻¹(S^k) = M, and one with |u| < 1 misses the sphere on
the nonempty boundary). Write "Prove that a nonconstant u has u⁻¹(S^k) = ∂M, with …".

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | SobolevMapsBetweenManifolds §§4.1, 4.8, 5.4, 10.4 | yes | yes | headings read on main |
| 1.1 | DifferentialGeometry §12.4 | yes | yes | Riemannian measure |
| 1.2 | HopfRinow Layer 1 | yes | yes | the completed roadmap, cited in the README as Completed/HopfRinow; exponential map |
| 1.2 | HopfRinow Layer 2 | yes | yes | the completed roadmap; normal balls |
| 1.2 | RiemannianGeometry §R4.6 | yes | yes | injectivity radius |
| 1.2 | DifferentialGeometry Layer 3 | yes | yes | flows |
| 1.2 | SobolevMapsBetweenManifolds §2.3 | yes | yes | u * ρ_ε → u in W^(1,p)(U) on relatively compact U, read |
| 1.2 | SobolevMapsBetweenManifolds §4.1 | yes | yes | W^(1,p)_loc(M; F) through charts, C¹ functions are members, read |
| 2.1 | HopfRinow Layer 1 | yes | yes | the completed roadmap, cited in the README as Completed/HopfRinow; exponential map |
| 2.1 | DifferentialGeometry §§12.3, 12.5; RiemannianGeometry §R5a | yes | yes | |
| 2.2 | RiemannianGeometry §R6; SobolevMapsBetweenManifolds §§9.2, 10.1, 10.4 | yes | yes | |
| 2.3 | CATZeroSpaces §§1.1, 3.3 | yes | yes | §3.3: unique nearest point in a complete convex set; the 1-Lipschitz bound is its remark with proof, read |
| 2.3 | ContinuumRandomTrees §§1.1, 1.3, 1.4 | yes | yes | |
| 2.3 | PDE §5.1 | yes | yes | "smooth coefficients and data give u ∈ C^∞(Ω)", read |
| 2.4 | CATZeroSpaces §1.1 | yes | yes | the class field at the pin is the CN inequality at every midpoint |
| 3.1 | PseudoholomorphicCurveAnalysis §2.4 | yes | yes | |
| 3.1 | TeichmullerGeometry §0.1 | yes | yes | the last sentences of its opening paragraph, read |
| 3.1 | TeichmullerGeometry §§0.4, 4.5 | yes | yes | |
| 3.2 | SobolevMapsBetweenManifolds §§10.1, 10.4; DifferentialGeometry §12.4 | yes | yes | |
| 3.3 | TeichmullerGeometry §§0.4, 1.2 | yes | yes | |
| 3.4 | MinimalSurfaces §6.3b | yes | yes | cited in the README as RiemannianGeometry/MinimalSurfaces; u_z = z^k ψ, ψ(0) ≠ 0, through the similarity principle |
| 3.4 | PseudoholomorphicCurveAnalysis §§1.2, 3.2, 3.5; Poincare3D §9.5 | yes | yes | |
| 4.1 | RiemannianGeometry §§R3, R5a, R6; SobolevMapsBetweenManifolds §§9.2, 10.1 | yes | yes | |
| 4.2 | RiemannianGeometry §R5c | yes | yes | |
| 4.3 | DifferentialGeometry Layer 3, §12.3 | yes | yes | |
| 5.1 | DifferentialGeometry §12.5; PDE §3.2; RiemannianGeometry §R5e | yes | yes | PDE §3.2: strong maximum principle for variable principal coefficients; Hopf lemma with bounded coefficients, no continuity, interior ball, read |
| 5.2 | RiemannianGeometry §§R5c, R5e | yes | yes | variational σ_j, j ≥ 0 |
| 6.2 | SobolevMapsBetweenManifolds §§4.1, 10.1 | yes | yes | |
| 7.2 | RiemannianGeometry §R4.6 | yes | yes | |
| 7.3 | ContinuumRandomTrees §§1.1, 1.4; SobolevMapsBetweenManifolds §4.1; PDE §5.1 | yes | yes | the Sobolev step goes through 1.2 (S01) |

1.3, 6.1 and 7.1 cite no other roadmap on their `*Needs:*` lines. Every cited roadmap is on main
(HopfRinow among the completed ones). MinimalSurfacesInThreeManifolds, CATZeroSpacesPartII,
HigherTeichmullerTheoryDictionary and DiffeomorphismGroupsOfThreeManifolds are named as neighbours
only; I read the first at its open head (its §§2.3 and 2.4 (v) say what the Scope says of them)
and the heading of CATZeroSpacesPartII §3.4.

## Dependency and section checks

    depcheck: 50 roadmaps, 174 edges, 0 problem(s)
    sections: 0 finding(s) against dc0e3e44195d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD, CYCLE, UNRESOLVED or HELD line. I ran no Lean. I compared the elaborated type of each
of the 16 declarations, as recorded at this head, with its README statement; all agree, and none
lost a binder.

## The adversarial pass

`Suggested.lean` (16 declarations: 6 theorems, 10 definitions):

| declaration | context that matters | instances tried, values on each side | result |
|---|---|---|---|
| `energyDensity` | fibre norms of the metric; any orthonormal basis | (2x, y): (4 + 1)/2 = 5/2; id of S²: 1; dim 0: 0 | ½ Hilbert–Schmidt; operator norm would give 2 |
| `energyOn` | lower integral for `riemannianVolume` | id of S²: 4π; x on the unit square: ½ | as 1.1 |
| `ksConstant` | inverse volume of the unit ball | n = 1: ½; n = 2: 1/π; n = 3: 3/(4π); n = 0: 1 | n/ω_(n−1) |
| `ksApproxDensity` | closed ε-ball inside `expDomain`; `toSphere` of mass n·vol(Bⁿ) | linear A: c_n · n vol(Bⁿ) · abs(A)²/n = abs(A)²; n = 1: (d₊² + d₋²)/(2ε²); Heaviside: 1/(2ε²) on (−ε, ε); n = 0: empty sphere, 0 | basis-independent; HWZ26's constant gives abs(A)²/n |
| `ksEnergyOn`, `MemW12Loc`, `IsEnergyMinimizing` | sup over φ with `tsupport φ ⊆ U`, limsup along ε → 0+ | constant: 0; id over the flat torus: ½ · 2 · 1 = 1; curve on an interval: minimizing iff d(u(s), u(t)) = c·abs(s − t) | as 1.2, 2.3 |
| `tendsto_lintegral_ksApproxDensity` | M boundaryless, Hausdorff, second countable; N a metric space with `IsRiemannianManifold`, boundary allowed | id of ℝ²: 2 = 2e; unit-speed curve: 1 = 2 · ½; n = 0: 0 = 0; N a closed half-plane: intrinsic distance equals the chord, same limit | true |
| `tensionField` | acceleration at 0 of t ↦ u(exp_x(t e_i)) | x² on ℝ: 2; id of Sⁿ: 0 | tr ∇du for C² u |
| `forall_hasDerivAt_energyOn_iff_tensionField_eq_zero` | both models boundaryless; energy on K, finite there | dim M = 0: both sides true; K = ∅: 0; u = x², Φ = u + s(t)χ: derivative −2∫χ ≠ 0, τ = 2; ∂_tΦ(0, ·) is C¹ and vanishes off K, so no boundary term on K | true |
| `mvfderiv_coe_tensionField_sphere` | M Hausdorff | id of Sⁿ: −nx + nx = 0; equator of S²: −u + u = 0; k = 0: 0 = 0 | true |
| `hopfDifferential` | values on 1 and `Complex.I` | (ax, by): (a² − b²)/4; z + ½z̄: ½; z̄: 0 | h(f_z, f_z) |
| `ae_hopfDifferential_eq_zero_of_parametricAreaOn_eq` | f C¹ on open U ⊇ s; E ≠ ⊤ | (2x, y) on ℂ: E = Area = ∞, φ = ¾, excluded; z on the unit disc: π = π, φ = 0 | true |
| `preimage_sphere_eq_boundary_of_freeBoundary` | compact, connected, C¹ metric | [0, L] → B¹ affine: preimage the two ends, λ = 2/L; id of D²: λ = 1; ∂M = ∅: harmonic on a closed manifold is constant, vacuous | true |
| `IsRegularPoint` | `S.OrdConnected`, ι an isometry | tripod map: z ≠ 0 regular, 0 singular; S = ∅ impossible since V ∋ p | as 7.3 |
| `exists_harmonic_factor_of_isRegularPoint` | T complete metric; u continuous, minimizing | (x, 0) into ℝ²: f = x, density 1; constant: 0 = 0; tripod at z = 1: f = Re((2/3)z^(3/2)), density abs(z); the competitor ι̅ ∘ clamp(f + tψ) agrees with u off supp ψ and has locally finite energy | true; route: S01 |

README statements (21 sections and the Conventions; values recomputed in this pass):

| statement | instances and values | result |
|---|---|---|
| Conventions | abs(A)² = 5, ‖A‖² = 4; E(id S²) = 4π; c₁ = ½, c₂ = 1/π; II of S^k = −⟨X, Y⟩y; KS24 (2.1) with Δ⁺ is τ = Δ_g u − tr II(du, du) = 0 | hold |
| 1.2 real-valued maps, second half | abs(h(exp_x εθ) − h(x))² ≤ ε∫₀^ε abs(∇h)²; e_ε^(1/2) a seminorm, so (∫φe_ε(f))^(1/2) differs from that of a mollification by at most C‖∇(f − h)‖ | holds |
| 1.2 real-valued maps, first half | f = x, abs(x), Heaviside (S01) | statement holds; route unowned |
| 1.2 Checks | Lipschitz: e_ε ≤ c_n ω_(n−1) L² = nL², id of ℝⁿ: n; Heaviside: φ(0)/ε | hold |
| 1.3 | torus: 1 by both energies; leaf space: ½ · 4 · ‖Φ‖ = 2‖Φ‖, PW26 (3.4) read; Γ countable for second countable M̃ | hold; pointer C01 |
| 2.1 | circle in the closed disc: abs(Φ)² ≤ 1 with equality at t = 0 gives ⟨V, u⟩ = 0, derivative ∫⟨u, V⟩ = 0, τ = −u | holds |
| 2.2 | x/abs(x): ∫ 2/r² = 8π, Δ(x/r) = −2x/r³; derivative of P_yφ | hold |
| 2.3 | interval: ∫abs(u′)² ≥ d²/(t − s); ι ∘ f: projection onto the closure, then E(g) ≥ E(f); clamp gives E(f) ≤ E(f + tψ) | hold |
| 2.4 | (a − c/2)² ≤ (a² + b²)/2 − c²/4 ⇔ (a − c)² ≤ b²; a ≥ c/2; ℝ: 4 ≤ 4; square: 2√2 > 2 | holds |
| 3.1, 3.2 | Φ(Jv) = −Φ(v); ρ f_z conj(f_z̄) at z + ½z̄: ½ = ¼(9/4 − ¼); ab − c² identity; (2x, y): √(25/4 − 9/4) = 2 | hold |
| 3.4 | z^d: d² abs(z)^(2(d−1)); (z², z³): abs(z)²(4 + 9abs(z)²); boundary example: Re s ≥ ½, Re s^(1/2) ≥ abs(s)^(1/2)/√2, zeros 1 − (nπ)⁻⁴ | hold |
| 4.1, 4.2, 4.3 | S^k: ∫(abs(dv)² − abs(du)²abs(v)²); equator: −2π; id of S²: Q = ∫(abs(dα)² + abs(δα)² − 2abs(α)²), kernel 6; div S_u = −⟨τ, du⟩; x/abs(x): ∂_j(x_ix_j/r⁴) = (3 + 1 − 4)x_i/r⁴ = 0 | hold |
| 5.1, 5.2 | E = ½∫λ; id of Sⁿ: −n, 0 (n + 1 times), n + 2; disc: 0, 1, 1, 2, …; Δ⁺_g f = abs(du)² f ⇔ Δ⁺_(g_u) f = 2f | hold; wording C02 |
| 6.1, 6.2 | rQ_r = k sin Q; (rQ_r)_r/r = k² sin 2Q/(2r²); energy 2πk∫₀^π sin Q dQ = 4πk; decay r^(−k−2) | hold |
| 7.1, 7.2 | abs(v) = (3/2)abs(z)^(1/2); (9/4) r · (4/3)πr³ = 3πr⁴; glide (x, y) ↦ (x + 1, −y) sends dy to −dy | hold |
| 7.3 | 1 + 0.1170 − 0.2339 = 0.8830 < 0.9025; (2/3)(0.2000)(0.2588) = 0.0345; rays at π/3, π, 5π/3 | hold |

## Verified sound

- Declarations read: 16 of 16. No sorry'd data, no `set_option`, no `lemma`; each definition is
  used by a stated theorem. Opened at the pin: `TauCeti.IsCATZeroSpace`, `TauCeti.IsGeodesicSpace`,
  `TauCeti.LambdaMetric.IsTree.four_point`, Mathlib's `CovariantDerivative.leviCivitaConnection`,
  `TauCeti.Manifold.laplaceBeltrami`, `expDomain`, `riemannianExp`,
  `TauCeti.exists_norm_le_hasWeakLineDerivOn_of_frequently_eLpNorm_inv_mul_sub_le` (one constant
  for all compact subsets, the bound asked frequently as t → 0, as the route of 1.2 uses it). The
  other library names of the README were found at the pins by name.
- Headlines: the four statements of the Summary are stated; the one clause that is not (the count
  of weighted Steklov eigenvalues) is named in the module docstring, and neither pin has Steklov
  eigenvalues. Nothing in the file follows in one step from the library.
- README targets read: all 21 sections, the Conventions, Scope and contracts; 108 Check items
  read, every one with a value recomputed.
- 2.4 is the one planned supplier statement. It is stated here with the sentence naming
  CATZeroSpaces Layer 6 as its home; CATZeroSpaces on main has it only as a remark in the Examples
  of Layer 1, and no pinned declaration proves it.
- Locators opened in this pass: 22 (HWZ26 Definition 3.1, Example 3.2, §5.1 with (16), the
  directional derivatives, Definition 5.3, Theorems 5.7 and 5.8, Remark 5.13, Theorem 5.15,
  pp. 7, 16, 17, 18, and the equivariant minimizers on p. 22; KS24 (2.1), (2.2), (2.3), V(u), the
  index and stability, pp. 11–12, and the running heads of pp. 41 and 48; PW26 §§3.1, 3.2, 3.3 and
  (3.4), pp. 18–19; GS92 Theorem 6.4). All hold.
- Sibling citations checked: 28 rows, all found and stating what is used.
- Ownership: no roadmap on main or at an open head states the tension field, the Korevaar–Schoen
  energy or the spectral index. The open MinimalSurfacesInThreeManifolds states weakly harmonic
  maps and the Hopf differential for bordered surfaces; the Scope describes the relation
  correctly, and neither roadmap cites the other as a supplier.
- Policy: the pull request changes only the package folder; no pull-request numbers, process
  words, machine paths or gap wording in the README, the Lean file or the manifest.

## Not verifiable

- KS93 and Str85 are cited by locator without the text; KS93 Theorems 1.10 and 2.4.6 and §2.2 were
  checked only through HWZ26's restatements.
- The locators into SS26, KS24b, JLS25, JL22, Wen16, TW20 and DDW98 were verified in round 1 and
  not opened again in this pass; the passages that cite them did not change.
- The journal volumes and years of the References were not checked on publishers' pages.
- CATZeroSpacesPartII is not among the checkouts given to this pass; I read only the heading and
  first lines of its §3.4, not the statement on real trees.

## Source issues

- **Misprint** in HWZ26 at §5.1, p. 16 (the display defining finite energy): the source says the test functions are compactly supported smooth functions on M; it should be on Ω, the domain of the map; affects nothing.
- **Misprint** in HWZ26 at §5.1, p. 17 (the definition of harmonic): the source says a map in the local Sobolev class with values in ℝ is called harmonic; it should be with values in X; affects nothing.
- **Error** in HWZ26 at (16), p. 16, with §5.3, p. 20: the source divides by the area of the sphere, so a smooth map has density abs(du)²/n, yet uses the symbol as the norm of the gradient; it should carry the constant n/ω_(n−1); affects nothing.
- **Misprint** in KS24 at §2, p. 11 (the display defining sections of the pull-back bundle): the source says v(x) lies in the tangent space of N at du(x); it should be at u(x); affects nothing.
- **Misprint** in KS24 at §2, p. 12 (the display defining the index on a domain): the source says the index is a set of dimensions; it should be the maximum of that set; affects nothing.

## For the human reviewers

- **Licence.** JL22, Wen16, TW20 and DDW98 are cited as arXiv preprints only (README, References); each carries a Check, a convention or a comparison, none a headline target.
- **Scope.** The venues on the `Scope:` line are those the README's References give; this pass read arXiv texts and did not open the publishers' pages.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "d1e535cf080f31f8e301507ab65084f4caf223e7", "job": "RT-HarmonicMapsDictionary~2a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
