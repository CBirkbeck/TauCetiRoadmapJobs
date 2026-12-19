<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/39372#issuecomment-7867079061 -->
Red team round 1 pass a (claude) of 5d94dd7

Verdict: needs_changes

**Source independence:** 11 passages compared with 8 sources (HWZ26, KS24, KS24b, SS26, PW26, JLS25, Wen16, TW20), none shared beyond formulas and one-line definitions; largest share HWZ26, 16 of 79 locators; contents compared with HWZ26 (its sections 1 to 7): independent, only Layer 7 and sections 1.2 and 2.3 draw on its sections 3 and 5.

**Research link:** The definitions are those in which Karpukhin–Stern (2024), Sagman–Smillie (2026), He–Wentworth–Zhang (2026), Pan–Wolf (2026) and Jendrej–Lawrie–Schlag (2025) state their main theorems, resting on Korevaar–Schoen (1993) and Gromov–Schoen (1992); README "Downstream consumers" and the source texts read.

**Scope:** mainstream mathematics — harmonic maps; Gromov–Schoen, Publ. Math. IHÉS 76 (1992), verified from the Numdam text; Korevaar–Schoen, Comm. Anal. Geom. 1 (1993), and the Invent. Math., Ann. of Math., Acta Math., Duke and Forum Math. Pi articles by the DOIs in the manifest, not opened at the publishers (arXiv versions read).

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) TeichmullerGeometry §0.1 fixes the standard genus-g surface and its smoothing; it does not identify K_X or H⁰(X, K_X^⊗2), which 3.1 cites it for

   A reader who follows the third Check of 3.1 ("it lies in H⁰(X, K_X^⊗2), identified in
   TeichmullerGeometry §0.1", line 524) finds no canonical bundle and no quadratic differentials there,
   and the supplier edge recorded for 3.1 is to a section that supplies nothing 3.1 uses. On main,
   `TauCetiRoadmap/TeichmullerGeometry/README.md` §0.1 is "The standard model and its smoothing": the
   closed genus-g topological surface, its PL and smooth structures and its Euler characteristic.
   TeichmullerGeometry itself takes `K_X` and its tensor powers from ComplexKahlerGeometry (its
   supplier list, "K4 (holomorphic tangent and cotangent bundles `T_X`, `K_X`, their tensor powers)"),
   which on main is ComplexKahlerGeometry Layer 4, §4.1 (holomorphic bundles, their section sheaves,
   tensor operations and the canonical bundle); `H⁰(X, K_X^⊗2)` appears in TeichmullerGeometry only
   inside a Check of its §2.4. The same wrong attribution stands in the `*Needs:*` line of 3.1
   (line 514), in the Layer 3 Dependencies ("§§0.1, 0.4, 1.2 and 4.5: quadratic differentials, …",
   line 678) and in the supplier contract ("§0.1 (K_X and H⁰(X, K_X^⊗2))", line 1315). Smallest
   repair: in those four places replace TeichmullerGeometry §0.1 by ComplexKahlerGeometry §4.1 for the
   canonical bundle, its square and their holomorphic sections (a roadmap on main, so the direction of
   supply is unchanged), and add the matching `### From TauCetiRoadmap.ComplexKahlerGeometry` entry.
   The other three TeichmullerGeometry citations (§0.4 markings, §1.2 the marked quotient, §4.5
   uniformization) state what is used.

2. **F02** (P2) `mvfderiv_coe_tensionField_sphere` is stated without `[T2Space M]`, where the exponential map inside `tensionField` has no known value

   The README's manifolds are Hausdorff (Conventions, line 50) and the other statements that use
   `tensionField` or `ksApproxDensity` carry `[T2Space M]`; this one does not (`Suggested.lean`
   line 240; its elaborated type has `I.Boundaryless`, `IsManifold I ∞ M` and the two metric classes
   only). `tensionField` is built from `TauCeti.Manifold.riemannianExp`, which is
   `maximalGeodesic … 1`, which is the projection of `TauCeti.maximalIntegralCurve`
   (`Geometry/Manifold/IntegralCurve/Maximal.lean`). That definition picks, for each time
   separately, the value of some witness curve, and its docstring says the value is independent of
   the witness only when `M` is separated; accordingly the library proves `riemannianExp_zero` and
   `curveVelocity_riemannianExp_smul_zero` under `[T2Space M]` only
   (`Geometry/Manifold/Riemannian/Geodesic/Exponential.lean`). On a non-Hausdorff source the curve
   `t ↦ exp_x(t e_i)` is therefore an unconstrained selection and the left side of the identity is not
   determined, so the statement as typed is not one the finished roadmap can be sure of. Instance: the
   line with the points 0 and 1/n doubled, base point one of the two origins, where for every small
   time some integral curve of the geodesic spray passes through the other copy of 1/n. Smallest
   repair: add `[T2Space M]` to the binders of `mvfderiv_coe_tensionField_sphere` (the README needs no
   change); on the Hausdorff instances the identity holds (identity of Sⁿ: −nx + nx = 0; a great
   circle: −u + u = 0).

3. **F03** (P2) The route of 7.3's headline uses that a continuous finite-energy map into an interval is a Sobolev function with the same energy, and regularity of weakly harmonic functions on a Riemannian manifold, and cites neither

   An implementer of `exists_harmonic_factor_of_isRegularPoint` reaches the step "so f minimizes the
   Dirichlet energy and is harmonic by Weyl's lemma" (7.3, line 1082) with two inputs missing.
   First, f = ι⁻¹ ∘ u is only continuous with locally finite Korevaar–Schoen energy; 1.2 identifies
   that energy with ½∫|df|² for C¹ maps only (`tendsto_lintegral_ksApproxDensity`), so nothing cited
   says that f lies in W^(1,2)_loc or that minimizing the Korevaar–Schoen energy gives the weak
   equation ∫⟨df, dψ⟩ = 0. Second, "Weyl's lemma" is PDE §3.1's statement for the flat Laplacian on
   Euclidean domains (Tau Ceti `harmonicOnNhd_iff_weaklyHarmonicOn`); in charts of (Ω, g) the
   operator Δ_g has variable coefficients, and the statement needed is interior regularity of weak
   solutions with smooth coefficients, which is PDE §5.1 (its last clause: smooth coefficients and data
   give a smooth solution). The `*Needs:*` line of 7.3 (line 1093) names neither. The same two inputs
   stand behind the Checks of 2.3 "for X = ℝ the harmonic maps are the harmonic functions" and
   "u = ι ∘ f is harmonic iff f is a harmonic function" (lines 428 to 432). The statement itself is
   true: I checked it on u(x) = (x, 0) into ℝ², on a unit-speed great-circle arc of length less than π,
   on constants (S a point) and on the tripod map away from 0. Smallest repair: (a) add to 1.2 a
   target for real-valued maps: for a locally L² function f, the first variation of the
   Korevaar–Schoen energy along f + tψ, ψ smooth with compact support, is −2t∫ f Δ_g ψ dµ + O(t²)
   (the cross term of e_ε is a symmetric difference quotient that converges on smooth ψ), so a
   minimizer for compactly supported perturbations satisfies ∫ f Δ_g ψ = 0; or cite the
   identification of the Korevaar–Schoen and Sobolev energies of real functions from KS93 by its
   locator; (b) replace "by Weyl's lemma" by the chart argument and add PDE §§3.1 and 5.1 to the
   `*Needs:*` lines of 7.3 and 2.3, to the Layer 2 and Layer 7 Dependencies and to
   `### From TauCetiRoadmap.PDE`.

**Summary.** Three findings (all P2), two small corrections and three format notes. Every Check
and worked example was recomputed and agrees with the theorems of its section; every library
declaration the README names was found at the pins, and those I opened say what is claimed; 48 source locators were
opened and hold. The findings are one supplier section cited for something it does not state, one
Lean statement that lost the Hausdorff hypothesis its neighbours carry, and one proof route of a
headline theorem that rests on two inputs nothing cited provides.

Source independence: 11 passages compared with 8 sources (HWZ26, KS24, KS24b, SS26, PW26, JLS25, Wen16, TW20), none shared beyond formulas and one-line definitions; largest share HWZ26, 16 of 79 locators; contents compared with HWZ26 (its sections 1 to 7): independent, only Layer 7 and sections 1.2 and 2.3 draw on its sections 3 and 5.

Research link: The definitions are those in which Karpukhin–Stern (2024), Sagman–Smillie (2026), He–Wentworth–Zhang (2026), Pan–Wolf (2026) and Jendrej–Lawrie–Schlag (2025) state their main theorems, resting on Korevaar–Schoen (1993) and Gromov–Schoen (1992); README "Downstream consumers" and the source texts read.

Scope: mainstream mathematics — harmonic maps; Gromov–Schoen, Publ. Math. IHÉS 76 (1992), verified from the Numdam text; Korevaar–Schoen, Comm. Anal. Geom. 1 (1993), and the Invent. Math., Ann. of Math., Acta Math., Duke and Forum Math. Pi articles by the DOIs in the manifest, not opened at the publishers (arXiv versions read).

## C01 — The bound dim_H S(u) ≤ n − 2 for maps into ℝ-trees is located at a remark and a theorem that do not state it

The cited paragraph after 7.3's bullets (lines 1087 to 1091) gives, for the continuity of |∇u|,
the dimension bound and the attached ℤ/2 form together, "HWZ26 Remark 5.13, p. 19, and
Theorem 5.15, p. 20; GS92 Theorem 6.4, p. 225". Remark 5.13 is the continuity of |∇u| and
Theorem 5.15 the ℤ/2 form (HWZ26 lines 864 and 969); the dimension bound is HWZ26 Theorem 5.8,
p. 18 (HWZ26 line 808), which attributes it to Sun (2003) together with GS92 Theorem 6.4. GS92
Theorem 6.4 is stated for minimizing maps into F-connected complexes (GS92 line 2154), which covers
locally finite trees and not a general ℝ-tree. Since the bullet above uses the bound to say that the
factorisation "covers almost every point" for every ℝ-tree, add "HWZ26 Theorem 5.8, p. 18" as the
locator of the bound and say that GS92 Theorem 6.4 is the case of locally finite trees.

## C02 — `riemannianJacobian_eq_sqrt_hopfDifferential` holds by unfolding the three definitions, and the first Check of 3.2 already carries out the computation

As an acceptance test it asks an implementer for nothing beyond the algebra
e² − 4|φ|² = ab − c² that the Check of 3.2 (line 556) writes out: `TauCeti.riemannianJacobian` is the
square root of the Gram determinant, `TauCeti.mapDirichletEnergyDensity_eq_sum` gives e = (a + b)/2
in the basis (1, i), and `hopfDifferential` is ¼(a − b − 2ic) by definition
(`Geometry/Manifold/Riemannian/ParametricArea/Basic.lean`,
`Geometry/Manifold/Riemannian/VolumeDensity/ChangeOfVariables.lean`). It would be enough to keep
the statement in the README as the target it is and delete the declaration from `Suggested.lean`;
the second Layer 3 statement, `ae_hopfDifferential_eq_zero_of_parametricAreaOn_eq`, is the one with
content (it needs the measurability of the two densities and the finiteness hypothesis) and stays.

## N01 — Four bare section signs stand for another roadmap's sections

In 3.4 (lines 631 to 632) "regularity for ∂̄ (§3.2, with the products of §1.2)" means
PseudoholomorphicCurveAnalysis §§3.2 and 1.2, while this roadmap has sections 3.2 and 1.2 of its
own; in the Conventions (lines 85 to 88) "§10.4", "§5.4", "§10.1", "§4.8" mean
SobolevMapsBetweenManifolds. Write the roadmap's name before each.

## N02 — The outward normal has a library name

`Suggested.lean` writes `-inwardUnitNormal q` and 5.1 says "the negative of Tau Ceti's
`TauCeti.inwardUnitNormal`"; the pinned library has `TauCeti.outwardUnitNormal`
(`Geometry/Manifold/Riemannian/Boundary/OutwardUnitNormal.lean`), and its simp lemma
`neg_inwardUnitNormal` rewrites the former into it.

## N03 — The `*Needs:*` line of 4.2 lists 3.2, which 4.2 does not use

Nothing in the energy index or in its Checks involves the area of a map (line 735).

## Checks run

Direction of supply:

    depcheck: 50 roadmaps, 174 edges, 0 problem(s)

Needs of the sections:

    sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD, CYCLE, UNRESOLVED or HELD line. I ran no Lean (this pass is read-only): I compared the
elaborated type of each of the 17 declarations, as recorded at this head, with its README statement.
Sixteen agree with the README's generality; the seventeenth is R02. No declaration lost a binder its
statement needs other than that one, which never had it.

The package changes only its own folder; its one planned supplier statement (four-point spaces are
CAT(0)) is section 2.4 of this roadmap, with the sentence naming CATZeroSpaces Layer 6 as its home.
I checked 2.4 against the supplier: `TauCeti.IsCATZeroSpace` extends `TauCeti.IsGeodesicSpace` and
asks the CN inequality at every midpoint, which is what the route proves; CATZeroSpaces on main has
the argument only as a remark in the Examples of its Layer 1; neither pinned library proves it.

## Headline theorems

From the README summary: (1) tension and criticality, with the sphere formula; (2) area density and
the Hopf differential, with the equality case; (3) the Korevaar–Schoen normalisation and the
factorisation at regular points; (4) free-boundary maps meet the sphere on the boundary, and the
spectral index counts weighted Steklov eigenvalues. (1) to (3) and the first half of (4) are stated
in `Suggested.lean`; the Steklov clause is named in the module docstring as not statable, correctly
(neither pinned library has a Steklov eigenvalue or a Dirichlet-to-Neumann operator; the word occurs
there only in bibliography entries). No statable headline is absent. Every `def` has a real body and
is used by a stated theorem. Padding: C02 only.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | SobolevMapsBetweenManifolds §4.1 | yes | yes | vector-valued W^(1,p)_loc and its weak differential |
| 1.1 | SobolevMapsBetweenManifolds §4.8 | yes | yes | colocal weak differential |
| 1.1 | SobolevMapsBetweenManifolds §5.4 | yes | yes | intrinsic energy classes |
| 1.1 | SobolevMapsBetweenManifolds §10.4 | yes | yes | D(ι ∘ u) = dι ∘ Du and equal norms |
| 1.1 | DifferentialGeometry §12.4 | yes | yes | Riemannian measure |
| 1.2 | HopfRinow Layer 1 (Completed/HopfRinow) | yes | yes | exponential map |
| 1.2 | HopfRinow Layer 2 (Completed/HopfRinow) | yes | yes | normal neighbourhoods, Gauss lemma |
| 1.2 | RiemannianGeometry §R4.6 | yes (item 6 of R4) | yes | injectivity radius |
| 1.2 | DifferentialGeometry Layer 3 | yes | yes | flows |
| 2.1 | HopfRinow Layer 1 (Completed/HopfRinow) | yes | yes | geodesics and exp |
| 2.1 | DifferentialGeometry §12.3 | yes | yes | divergence, Hessian, Laplacian |
| 2.1 | RiemannianGeometry §R5a | yes | yes | immersion geometry |
| 2.2 | RiemannianGeometry §R6 | yes | yes | nearest-point retraction of a Euclidean embedding |
| 2.2 | SobolevMapsBetweenManifolds §9.2 | yes | yes | dπ = P on N and the Lipschitz bound |
| 2.2 | SobolevMapsBetweenManifolds §10.1 | yes | yes | W^(1,p)_ι and tangency |
| 2.2 | SobolevMapsBetweenManifolds §10.4 | yes | yes | as in 1.1 |
| 2.3 | CATZeroSpaces §1.1 | yes | yes | midpoints and CN |
| 2.3 | CATZeroSpaces §3.3 | yes | yes | nearest-point projections, Pythagoras inequality |
| 2.3 | ContinuumRandomTrees §1.1 | yes | yes | real trees |
| 2.3 | ContinuumRandomTrees §1.3 | yes | yes | real trees satisfy the four-point condition |
| 2.3 | ContinuumRandomTrees §1.4 | yes | yes | bridge with Λ-trees at Λ = ℝ |
| 2.3 | (no citation) | — | no | harmonic functions as minimizers: R03 |
| 2.4 | CATZeroSpaces §1.1 | yes | yes | the notion concluded |
| 3.1 | PseudoholomorphicCurveAnalysis §2.4 | yes | yes | Riemann surfaces |
| 3.1 | TeichmullerGeometry §0.1 | yes | no | R01 |
| 3.1 | TeichmullerGeometry §0.4 | yes | yes | markings |
| 3.1 | TeichmullerGeometry §4.5 | yes | yes | uniformization |
| 3.2 | SobolevMapsBetweenManifolds §10.1 | yes | yes | |
| 3.2 | SobolevMapsBetweenManifolds §10.4 | yes | yes | |
| 3.2 | DifferentialGeometry §12.4 | yes | yes | |
| 3.3 | TeichmullerGeometry §0.4 | yes | yes | |
| 3.3 | TeichmullerGeometry §1.2 | yes | yes | Teichmüller space as the marked quotient |
| 3.4 | MinimalSurfaces §6.3b (RiemannianGeometry/MinimalSurfaces) | yes | yes | m ≥ 3, branch order, equivariant form; its route uses nothing of m ≥ 3 |
| 3.4 | PseudoholomorphicCurveAnalysis §1.2 | yes | yes | products |
| 3.4 | PseudoholomorphicCurveAnalysis §3.2 | yes | yes | regularity for ∂̄ |
| 3.4 | PseudoholomorphicCurveAnalysis §3.5 | yes | yes | similarity principle |
| 3.4 | Poincare3D §9.5 | yes | yes | branched minimal spheres in surface targets |
| 4.1 | RiemannianGeometry §R3 | yes | yes | index forms |
| 4.1 | RiemannianGeometry §R5a | yes | yes | |
| 4.1 | RiemannianGeometry §R6 | yes | yes | |
| 4.1 | SobolevMapsBetweenManifolds §9.2 | yes | yes | |
| 4.1 | SobolevMapsBetweenManifolds §10.1 | yes | yes | |
| 4.2 | RiemannianGeometry §R5c | yes | yes | Schrödinger operators |
| 4.3 | DifferentialGeometry Layer 3 | yes | yes | |
| 4.3 | DifferentialGeometry §12.3 | yes | yes | |
| 5.1 | DifferentialGeometry §12.5 | yes | yes | outward normal, Green |
| 5.1 | PDE §3.2 | yes | yes | strong maximum principle and Hopf lemma, bounded coefficients |
| 5.1 | RiemannianGeometry §R5e | yes | yes | setting: every component of D̄ meets ∂D |
| 5.2 | RiemannianGeometry §R5c | yes | yes | |
| 5.2 | RiemannianGeometry §R5e | yes | yes | σ_j(ρ) for j ≥ 0, smooth positive weight |
| 6.1 (Check) | SingularRicciFlows §5.1 | yes | yes | flow between families of metrics |
| 6.2 | SobolevMapsBetweenManifolds §4.1 | yes | yes | |
| 6.2 | SobolevMapsBetweenManifolds §10.1 | yes | yes | |
| 7.2 | RiemannianGeometry §R4.6 | yes | yes | |
| 7.3 | ContinuumRandomTrees §1.1 | yes | yes | |
| 7.3 | ContinuumRandomTrees §1.4 | yes | yes | |
| 7.3 | (no citation) | — | no | Weyl's lemma and the real-valued energy: R03 |
| Layer 1 Dependencies | SobolevMapsBetweenManifolds §5.1 | yes | yes | operator norm of Df |
| Layer 1 Dependencies | RiemannianGeometry/Surfaces §5.1 | yes | yes | conformal invariance of the scalar energy |

## The adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, norm | (x, y) ↦ (2x, y) | Hilbert–Schmidt 4 + 1 = 5, operator norm squared 4 | holds | none |
| Conventions, c_n | n = 1, 2, 3 | 1/2, 1/π, 3/(4π); c_n ω_(n−1) = n; `toSphere` total mass n·vol(Bⁿ) (`toSphere_apply_univ`) | holds | none |
| Conventions, signs | unit S², u = x² on ℝ | Δ_g x_i = −2x_i; τ = 2, d*∇du = −2, Δ⁺u = −2 | holds | none |
| Conventions, deck group | generator g of π₁(S¹) | `loopDeckHom g` = loopDeck g; `deckFundamentalGroupEquiv (loopDeck g)` = (op g)⁻¹ | holds | none |
| 1.1 energy | identity of S²; x on unit square; (2x, y); g ↦ λ²g | 4π; ½ against library 1 (`dirichletEnergy` has no ½); 5/2 against 2 for the operator norm; λ^(m−2) | holds | none |
| `energyDensity`, `energyOn` | dim M = 0; non-differentiable u | empty sum 0; `mfderiv` = 0 gives 0 | total, as the docstring says | none |
| 1.2 `ksApproxDensity` | linear A on ℝⁿ; identity of ℝ²; n = 1; L-Lipschitz | c_n·(ω_(n−1)/n)·HS(A) = HS(A); 2; (d₊² + d₋²)/(2ε²); ≤ nL² | holds | none |
| `tendsto_lintegral_ksApproxDensity` | identity of ℝⁿ; target with HWZ26's constant; incomplete disc; dim 0 | n = 2e; n/n = 1 with 1/ω_(n−1); truncation invisible once ε < 1 − r; both sides 0 | holds | none |
| 1.2 comparison with HWZ26 (16) | n = 1, n = 2 | factor 1; factor 1/2 | holds | none |
| 1.3 equivariant energy | trivial ρ; flat torus; Pan–Wolf leaf space | E(u); e = 1, E_ρ = 1, KS density 2 gives 1; density of 2 Im w is 4, E_ρ = 2‖Φ‖ = PW26 (3.4) | holds | none |
| 1.3 countability of Γ | free properly discontinuous action on a second countable manifold | fibres discrete, hence countable | holds | none |
| 2.1 tension, embedded form | S^k; identity of Sⁿ; curve | II = −⟨X, Y⟩y, τ = Δu + HS(du)u; −nx + nx = 0; ∇_γ′γ′ | holds | none |
| 2.1 conformal coordinate | g = λ(dx² + dy²) | D_z̄ u_z = ¼(∇_x u_x + ∇_y u_y) = (λ/4)τ | holds | none |
| `forall_hasDerivAt_energyOn_iff_tensionField_eq_zero` | K = ∅; dim M = 0; M = ℝ; circle in closed disc (target with boundary) | 0 = 0; both sides true; geodesics; τ = −u but ⟨u, V⟩ = 0 so critical: excluded by `J.Boundaryless` | holds | none |
| `mvfderiv_coe_tensionField_sphere` | identity of Sⁿ; great circle; k = 0; non-Hausdorff source | 0 = −nx + nx; 0 = −u + u; 0 = 0; left side undetermined | R02 | add `[T2Space M]` |
| 2.2 weak equation | S^k; x/r on B³ | ∫⟨du, dφ⟩ = ∫HS(du)⟨u, φ⟩; HS(du) = 2/r², ∫ = 8π, Δ(x/r) = −2x/r³ | holds | none |
| 2.3 minimizers from intervals | [s, t]; great-circle arc longer than π | ∫ speed² ≥ d²/(t − s), equality at constant speed; τ = 0, not minimizing | holds | none |
| `IsEnergyMinimizing` | closed M with U = K = M | forces energy 0 | consistent | none |
| 2.4 four-point ⇒ CAT(0) | ℝ: 0, 2, 1, 3; {0, 1}; unit square | d(z, m) = 2 = 3 − 1, CN 4 ≤ 4; not geodesic; 2√2 > 2 | holds | none |
| 2.4 algebra | a ≥ b | (a − c/2)² ≤ (a² + b²)/2 − c²/4 ⇔ (a − c)² ≤ b² | holds | none |
| 3.1 Hopf differential | λ = i; (ax, by); z̄; z + ½z̄ | Φ(Jv) = −Φ(v); ¼(a² − b²); 0; ½ by both formulas (9/4 − 1/4)/4 | holds | none |
| `riemannianJacobian_eq_sqrt_hopfDifferential` | (2x, y); (x + y, y); df = 0 | √(25/4 − 9/4) = 2; √(9/4 − 5/4) = 1; 0 = 0 | holds | C02 |
| `ae_hopfDifferential_eq_zero_of_parametricAreaOn_eq` | z on the disc; (2x, y) on ℂ | π = π, φ = 0; ∞ = ∞ with φ = 3/4, excluded by finiteness | holds | none |
| 3.2 SS26 (6) | g = dx² + dy² | ⟨∂h, ∂̄h⟩ = (e/2) dz dz̄; 2√(e²/4 − norm(φ)²) = J | holds | none |
| 3.3 | T² in T³; trivial ρ, N = ℝ | projection 1-Lipschitz of degree 1; infimum 0 | holds | none |
| 3.4 branch points | z^d; (z², z³); boundary example | d² r^(2(d−1)); r²(4 + 9r²); zeros at 1 − (nπ)⁻⁴ since arg s^(1/4) < π/8, bound exp(−√(abs s)/√2 + abs(s)^(1/4)) | holds | none |
| 4.1 second variation | S^k; flat S¹; equator with e₃; D²π on a plane curve | ∫(HS(dv) − HS(du)·v²); ∫(dw)²; −2π; (0, κ) = II | holds | none |
| 4.2 stability | identity of S² | ∫(∇v)² − v² = ∫(dα)² + (δα)² − 2α² ≥ 0, kernel 3 + 3 = 6 | holds | none |
| 4.3 stationarity | interval; x/r | derivative ½∫u′²X′; S = x̂x̂ᵀ/r², divergence (1 + 3 − 4)x_i/r⁴ = 0, flux O(ε) | holds | none |
| `preimage_sphere_eq_boundary_of_freeBoundary` | [0, 2] into B¹ (k = 0); identity of the disc; constant; empty boundary | λ = 1 = 2/L, preimage {0, 2}; λ = 1; excluded by nonconstancy; harmonic on a closed connected manifold is constant, so vacuous | holds | none |
| 5.1 energy formula | identity of the disc | ½·2·π = ½·2π | holds | none |
| 5.2 spectral index | identity of Sⁿ; unit disc; list without σ₀ | eigenvalues −n, 0, n + 2: index 1; 0, 1, 1, 2, …: index 1; would give 0 | holds | none |
| 5.2 conical metric | g_u = ½HS(du)g | negative directions of L_u are functions with Rayleigh quotient below 2 | holds | none |
| 6.1 corotational ansatz | Q = 2 arctan(r^k) | rQ_r = k sin Q; energy 2πk∫₀^π sin Q dQ = 4πk | holds | none |
| 6.2 Struwe class | stationary Q; time continuity | ∇²Ψ of order r^(−k−2), square integrable in the plane; Hölder-½ in L² | holds | none |
| 7.1 two-valued sections | √z | norm r^(1/2), holonomy −1 | holds | none |
| 7.2 ℤ/2 forms | ±d Re(z^(3/2)); harmonic α; Klein bottle; Hölder α | 3πr⁴ with ε = 1; ε = 2; dy ↦ −dy under z̄ + 1 (the library's glide); r^(3+2α) | holds | none |
| `IsRegularPoint` | S a point; S empty | locally constant u is regular; impossible since p ∈ V | determines the notion | none |
| 7.3 tripod | 1 and 0.342·e^(±70°i) in the disc of radius 0.95 about 1 | squared distance 1.1170 − 0.2339 = 0.883 < 0.9025; heights 2/3 and 0.0345 | holds | none |
| `exists_harmonic_factor_of_isRegularPoint` | (x, 0) into ℝ²; great-circle arc; constant; tripod off 0; closed M | f = x, density 1; f = arclength; S a point; f = Re((2/3)z^(3/2)), density r; energy 0 | holds; route incomplete | R03 |

## Verified sound

- Declarations read: 17 of 17 in `Suggested.lean`, each with its elaborated type; 16 match the
  README, one is R02. Bodies of all ten definitions read against the pinned definitions they use
  (`riemannianExp`, `expDomain`, `CovariantDerivative.acceleration`, `leviCivitaConnection`,
  `laplaceBeltrami`, `riemannianVolume`, `riemannianJacobian`, `mapDirichletEnergyDensity`,
  `parametricAreaOn`, `inwardUnitNormal`, `Measure.toSphere`).
- Targets read: all 21 sections, every Check and example (112 Check bullets) recomputed; none refutes a
  statement of its section.
- Library names: the README names 54 pinned declarations in code font. I searched the pins for
  each short name and found all of them; I opened and read about 30, those the Lean statements and
  the Checks rest on, including the two deck-group identifications,
  `IsQuotientCoveringMap.deckIsometry`, `TauCeti.IsCATZeroSpace` (geodesic plus CN at midpoints),
  `TauCeti.LambdaMetric.IsTree.four_point`, `TauCeti.FlatKleinBottle` and the four area and energy
  lemmas of 3.2, and these say what the README says. For the two `TauCeti.SmoothForm` names of 7.2
  I confirmed the declarations but not their namespace.
- Locators verified: 48 (HWZ26 13, KS24 7, SS26 7, JLS25 5, PW26 4, Wen16 4, KS24b 3, GS92 2,
  JL22 1, TW20 1, DDW98 1); one needs a further locator (C01).
- Sibling citations checked: 58 rows above; 55 hold, one does not (R01), two are missing (R03).
- Ownership: no roadmap on main defines the tension field, harmonic maps between manifolds, the
  Hopf differential, the Korevaar–Schoen energy, the energy or spectral index, free-boundary
  harmonic maps or ℤ/2 harmonic 1-forms; SingularRicciFlows §5.1 owns the flow between families of
  metrics and is cited. The README's statements about MinimalSurfacesInThreeManifolds §2.3 and
  §2.4 (v), CATZeroSpacesPartII §3.4, HigherTeichmullerTheoryDictionary and
  DiffeomorphismGroupsOfThreeManifolds §5.2 agree with those open heads. No declaration of
  `Suggested.lean` shares a fully qualified name with a roadmap I could read.
- Policy: `theorem` throughout, no `set_option`, no process words or pull-request numbers, no
  machine path, imports by module.

## Not verifiable

- KS93 (Theorems 1.10 and 2.4.6, §2.2) and Str85 (Theorem 4.1): recorded as uncertified; the README
  states their content from HWZ26 §5.1 and JLS25 Theorem 2.7, which I read.
- KS24 §1, pp. 2–3, cited in 3.4 for the range of target dimensions: not opened.
- The journal volume and year of the six recent articles: the arXiv versions read do not carry
  them.
- That the Lean file elaborates at this head: not rerun in this pass.

## Source issues

- **Misprint** in HWZ26 at §5.1, the display after (16), p. 16: the source says the test functions of the supremum are smooth compactly supported functions on M; it should be on Ω, the domain of the map; affects nothing.
- **Misprint** in HWZ26 at §5.1, p. 17: the source says a map in the local Sobolev class with values in ℝ is called harmonic; it should be with values in the metric space X; affects nothing.
- **Misprint** in KS24 at §2, the display for the index on a domain, p. 12: the source says the index on Ω is a set of dimensions; it should be the maximum of that set, as in the display above it; affects nothing.
- **Misprint** in JLS25 at Remark 2.8, p. 11, and §1.1, p. 2: the source says Lemma 2.7 for the well-posedness statement; it should be Theorem 2.7; affects nothing.

## For the human reviewers

- Section 2.4 (four-point geodesic spaces are CAT(0)) is CAT(0) theory stated in this roadmap; CATZeroSpaces is on main and its Layer 6 is named as the home (README lines 445 to 447). Whether it should move there is yours.
- KS93 and Str85 carry the Korevaar–Schoen energy (1.2) and Struwe's class (6.2) and are uncertified; both definitions are written from restatements in HWZ26 and JLS25.
- Journal venues of KS24, SS26, HWZ26, PW26, KS24b, JLS25 rest on the manifest's DOIs; I did not open the publishers' pages.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5d94dd7696feaac15cc6bd51da1f4ea25f66fc4f", "job": "RT-HarmonicMapsDictionary~1a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
