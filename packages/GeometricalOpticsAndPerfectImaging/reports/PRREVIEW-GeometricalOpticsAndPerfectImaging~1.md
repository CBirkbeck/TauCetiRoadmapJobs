# Review of GeometricalOpticsAndPerfectImaging (pull request #4684 at 57ba7bc)

**Verdict:** accepted

**Summary.** Accepted: every one of the eleven statements was recomputed (by hand, and the fish-eye and aplanatic statements numerically as well) and none failed, in degenerate cases included; the Lean file elaborates with `sorry` as its only warning and agrees with the README. There are three small corrections and two format notes, none blocking. Two of the four sources (Southall 1910 and Maxwell's Scientific Papers) could not be read through a legal host known to the worker, so seven of the fifteen locators are unchecked; this and the question of scope are left to the human reviewers.

## C01 — The description counts nine definitions; the file has eight

The description says "its 9 definitions have real bodies" and then lists eight names; `TauCetiRoadmap/GeometricalOpticsAndPerfectImaging/Suggested.lean` declares eight definitions (`actionIntegral`, `IsWeakLocalMin`, `opticalLagrangian`, `opticalLength`, `IsNormalCongruence`, `luneburgIndex`, `fishEyeIndex`, `IsRayOn`) and eleven theorems, nineteen declarations in all. The right text is "its 8 definitions have real bodies".

## C02 — Targets 1.1 and 4.5 carry no source locator

Every other target names where its statement can be found; 1.1 (Fermat's principle as the ray equation, README line 68) has only "(Proved here.)", and 4.5 (line 407) calls the statement "Maxwell's theorem on equal optical lengths of conjugate curves, for the fish-eye" without a place, although the References list Maxwell 1858 at Scientific Papers I, pp. 271–285. A reader cannot tell which published statement each is measured against. For 4.5, give the page of Maxwell 1858 where the equality of optical lengths is stated; for 1.1, a locator for the ray equation `d/ds (n dx/ds) = ∇n` as the Euler–Lagrange equation of the optical length (or say that the statement is the specialisation of ClassicalCalculusOfVariations 1.3 and has no separate source).

## C03 — The bracket equation is in the proof of Marle's Proposition 5.1, not in its statement

The Examples of Layer 2 (README line 183) call `⟪∂₁T, ∂₂P⟫ = ⟪∂₂T, ∂₁P⟫` "the single equation … of Marle's Proposition 5.1", and 2.1 (line 127) cites the proposition for the criterion. Proposition 5.1 (p. 9) states that a rank 2 family is normal if and only if it is a Lagrangian submanifold of the space of oriented lines; the equation appears in its proof, as the vanishing of the pulled-back symplectic form (pp. 9–10). A reader who opens the proposition finds no bracket. Write "the equation in the proof of Marle's Proposition 5.1 (the vanishing of the pulled-back symplectic form)", and in 2.1 "Marle, Proposition 5.1 and its proof".

## N01 — One sentence of the scope section describes a state of the library that will pass

"Tau Ceti's main branch, not the pinned commit, has `TauCeti.Manifold.hessian_mgradient_eq_zero_of_eventually_norm_sq_eq_const`" (README lines 467–470) names a declaration absent from the pinned Tau Ceti and is true only until the pin moves. Either drop the sentence or state the fact without the comparison of branches once the pin contains the declaration.

## N02 — `IsNormalCongruence` holds vacuously when `P + σ T` is not differentiable

The definition uses `fderiv`, which is `0` where the map is not differentiable, so a family with a nowhere differentiable `P` (and `σ = 0`) satisfies it. Theorem 2.1 assumes `P` of class `C²` and `T` of class `C¹`, so no statement is affected; a sentence in the Conventions saying that the predicate is meant for differentiable `P`, `T`, or a Check recording this junk case, would warn a later user.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| Conventions, `IsRayOn` | Luneburg parameter `‖x′‖ = n`; optical-length parameter `n‖x′‖ = 1`; `n` constant; reparametrisation | `p = x′`, `p′ = n∇n`; `p = n²x′`, `p′ = ∇n/n`; `p′ = 0`; both sides scale by `φ′` | consistent |
| 1.1 Fermat's principle | `a ≥ b`; scratch statement against the supplier's 1.3 with `U = {y ∈ Ω, z ≠ 0}` | `Ioo a b = ∅`, true; `L_z = n⟪z/‖z‖,·⟫`, `L_y = ‖z‖Dn`; scratch elaborates, no extra hypothesis | sound |
| 1.2 Rays of an eikonal | `S = c⟪d,y⟫`; `S = ‖y‖`; general | length `c·c = c²` = `S(x1) − S(x0)`; `n = 1`, radial rays; `‖x′‖∇n = H∇S = p′` | sound |
| 2.1 Normal congruence criterion | point source; twisted family; `F = ℝ`; `U = ∅` | `σ = 1 − √(1+‖u‖²)` gives unit sphere; bracket `(‖u‖²+2)/(1+‖u‖²)^{3/2}`, `2` at `0`; symmetric automatically; both sides true | sound |
| 2.2 Malus and Dupin | general; wrong sign of `σ′`; ellipse mirror | `⟪T′,D(X+σ′T′)v⟫ = (n₁/n₂)(Ds₀−Dσ)v − same = 0`; wrong sign gives `2(n₁/n₂)(Ds₀−Dσ)v`; reflected front at distance `2a − ρ` from `B` | sound |
| 3.1 Cartesian ovals | ellipse `x²/4+y²/3=1` at `(1,3/2)`; Descartes lens at `(0,1)`; `U = ∅` | `5/2+3/2 = 4`, `⟪(−4/5,−8/5),(2,−1)⟫ = 0`; `(−1,−2) ∥ (1,2)`, eccentricity `1/2`, foci `0`, `−4/3`; both sides true | sound |
| 3.2 Aplanatic points | `R=1,n=2,n′=1`: `x=(0,1)`, `(1,0)`; `n=n′`, `x=Z`; three random points in ℝ³, `n=3/2` | `√5=√5`, `(0,−3)/√5`, sines `2/√5`; multiplier `−3`, `⟪x−Z′,x⟫=−1`; `0=0` with Lean's `0⁻¹`; residuals `≤ 3·10⁻¹⁶`, zone iff true | sound |
| 4.1 Bouguer and planarity | derivative of invariant; `n = 1`; `N ≡ 0` without positivity | `2λ⟪x,p⟫‖p‖² + 2μ‖x‖²⟪x,p⟫ − 2⟪x,p⟫(λ‖p‖²+μ‖x‖²) = 0`; squared distance to line; every curve a ray, so positivity needed | sound |
| 4.2 Luneburg lens | `p=(−1,0), d=(3/5,4/5)`; through centre; `⟪p,d⟫=0`; `T ≤ 0` | `‖x‖²=1−(3/5)sin2τ`, `‖x′‖²=2−‖x‖²`, `x″=−x/R²=‖x′‖∇n`; ends `(0,−1)`; stays on sphere; conclusion trivial | sound |
| 4.3 Fish-eye rays | general; `p₀ = ±1`; unit circle; random data in ℝ³ | `‖Y′(1−h)+h′Y‖ = 1−h`, `p′ = −(n₀/2)Y = ‖γ′‖∇n`; both sides `0`; `n‖γ′‖=1`; `γ(π)` equals conjugate to `10⁻¹⁷` | sound |
| 4.4 Perfect imaging | `x₀=(1/2,0), w=(0,5/8)`; `y 0 = 0`; random ray in ℝ³, `n₀=1.7, a=0.8`, integrated numerically | circle centre `(−3/4,0)` radius `5/4`, `γπ=(−2,0)`; no such ray, vacuous; ODE endpoint equals `−(a²/‖x₀‖²)x₀` to `10⁻¹⁴` | sound |
| 4.5 Conjugation | `y=(1,2), v=(3,−1)`; `a = 0` | both sides `√10/3`; index `≡ n₀`, conjugate curve constant, fails, so `a ≠ 0` needed | sound |
| C01 | declarations of the Lean file | 8 definitions, 11 theorems | description miscounts |
| C03 | Marle, Proposition 5.1 and proof | statement: normal iff Lagrangian; bracket in proof, pp. 9–10 | attribution imprecise |
| N02 | `P` nowhere differentiable, `σ = 0` | `fderiv = 0`, predicate true | junk case |

- Source locators checked against the text: 8 of 15 (Marle2014: Definition 1.2, Propositions 4.1, 4.2, 5.1, Theorem 6.1; TycEtAl2011: §2.1 eq. (1), §5 eqs. (20), (21)); 7 not readable (Southall, Maxwell).
- Library declarations opened at the pins: 17 Mathlib names of the supplier contracts (all exist; `Convex.exists_forall_hasFDerivAt_of_fderiv_symmetric` in `Mathlib/MeasureTheory/Integral/CurveIntegral/Poincare.lean`, needing only `CompleteSpace` of the target `ℝ`), and `TauCeti.inner_mfderiv_stereographic'_symm` in `TauCeti/Geometry/Manifold/Riemannian/Sphere/Stereographic.lean` (factor `(4/(‖y‖²+4))²`, as the README says).
- Cross-roadmap citations resolved: ClassicalCalculusOfVariations (open, new roadmap) Conventions and 1.3: `actionIntegral` and `IsWeakLocalMin` agree character for character, 1.3 states what the contract says; HamiltonJacobiAndConservationLaws §4.7 on main is the viscosity eikonal of the distance function.
- Dependency check: 45 roadmaps, 191 edges, 0 problems; no upward or cyclic edge. No change outside the roadmap folder.
- Elaboration: `sorry` is the only warning (11). `#check` types compared with the README for all 19 declarations: the six that carry fewer instances than the section declares (three definitions needing only a norm; 2.1, 3.2, 4.5 without completeness) are as intended; nothing changed.
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `simp_all`, `exact?`) on all 11 theorems: none closes.
- Downstream use: Fermat's principle (1.1), 5 clauses: index `C¹` on open `Ω` → Mathlib `ContDiffOn`; weak local minimum → ClassicalCalculusOfVariations Conventions; Euler–Lagrange derivative → ClassicalCalculusOfVariations 1.3 (scratch statement elaborates); Riesz map → Mathlib `InnerProductSpace.toDual`; ray → `IsRayOn`.
- Downstream use: fish-eye imaging (4.4), 5 clauses: index → `fishEyeIndex`; ray → `IsRayOn`; optical-length parameter → hypothesis; explicit rays and conjugate point → 4.3; uniqueness → Mathlib `ODE_solution_unique_of_mem_Icc_right`. Malus–Dupin (2.2), 3 clauses: wavefront → the condition of `IsNormalCongruence`; Snell law → hypothesis; normal → Mathlib `gradient`.

Overlap check: read ClassicalCalculusOfVariations, GravitationalLensing, MapProjections (and HamiltonJacobiAndConservationLaws §4.7, MathematicalBilliards); nothing shared. ClassicalCalculusOfVariations owns the action, weak minima and the Euler–Lagrange equation, cited here; GravitationalLensing's Fermat principle is the thin-lens time delay, a different object; MapProjections uses the conformality of the stereographic projection from Tau Ceti, as this roadmap does.

Source independence: 12 passages compared with 2 sources (Marle2014, TycEtAl2011), none shared; largest share Marle2014, 5 of 15 locators; contents compared with Marle2014 (its §§3–6 against Layer 2 alone, which does not use the symplectic structure and orders the criterion before refraction): independent. Southall1910 and MaxwellPapersI could not be read, so wording was not compared with them.

Research link: Layer 4 states the instruments studied in Tyc, Herzánová, Šarbort, Bering (2011) on absolute instruments (fish-eye and Luneburg profiles, their §5); Layer 2 is the theorem of Malus proved symplectically by Marle (2014). Rests on the README's references and on both texts as read.

## Not verifiable

- Southall 1910, §§42–43 pp. 39–40 and §207 pp. 290–292 (1.2, 2.2, 3.2): the only copy named is on an archive host the sources service does not classify; not read.
- Maxwell, Scientific Papers I, pp. 2–3, 76–79 (3.1, 4.1, 4.3, 4.4): same reason; not read.
- The public formalisations named under "Prior formalisations" (following-the-light, atlas-lean, formal-papers) and the Tau Ceti main-branch declaration: not opened; none is a supplier.

## Source issues

- **Misprint** in Marle2014 at the proof of Proposition 4.1, p. 7: the source says the reflected direction is the incident one plus twice its normal component; it should be minus twice the normal component, which keeps the vector of unit length; affects nothing.

## For the human reviewers

- Scope: the headline theorems are classical (Malus–Dupin, Cartesian ovals, Maxwell 1854); the sources are a 1910 textbook, Maxwell's papers, an arXiv note (Marle 2014) and one refereed article (Tyc et al., New J. Phys. 2011).
- Licence: Southall 1910 and Maxwell's Scientific Papers I are cited from archive.org scans, a host the sources service could not classify; both editions are over a century old.
- Not tested: seven of fifteen locators (Southall, Maxwell) and the wording against those two texts; the external Lean repositories named in the README's scope section were not opened.
