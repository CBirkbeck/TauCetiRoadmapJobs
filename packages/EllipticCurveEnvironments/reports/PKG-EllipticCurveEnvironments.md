# PKG-EllipticCurveEnvironments: report

## What the package contains

- `packages/EllipticCurveEnvironments/README.md`: the accepted design written out in the TauCetiRoadmap shape (Summary with the end goal first, Conventions, Layers 1–4 with fourteen sections 1.1–4.14, Relation to the manuscript, Downstream consumers, Scope and ownership, Exact supplier contracts, References). Every target, Check and example of the design is kept, with the same ids. The Lean names of `Suggested.lean` are named in the sections that define the objects.
- `packages/EllipticCurveEnvironments/Suggested.lean`: seven headline statements with `sorry` and the 28 definitions and structures they need, all with real bodies.
- `packages/EllipticCurveEnvironments/metadata.toml`: `topic = "math.NT"`, `core = true` (number theory; the same form as the roadmaps on main).
- `packages/EllipticCurveEnvironments/additions/eflt-zeta-slope-chord-law.md` and `.lean`, with `additions.json`: the plan's one `gaps` entry, written as EllipticFunctionsLiouvilleTheory §4.5, "The chord law with ζ-slope", at the end of its Layer 4.
- `packages/EllipticCurveEnvironments/sources.toml`: no new source. The OAI26lib note now records that EC/Monomial.lean was read: a tactic file (monomial_match, mon_eq), stating nothing of the roadmap.
- `design/plan.json` is unchanged. Its one `gaps` entry is realised as the addition; the statement is not stated elsewhere (below).

## Headline theorems

| headline | README | Lean | status |
| --- | --- | --- | --- |
| Weil pairing of the grids: for n ≥ 1, χ_n is an n-th-root-of-unity valued, alternating, bimultiplicative, nondegenerate pairing on G_n, with χ_n([(i/n, j/n)], [(k/n, l/n)]) = e((jk − il)/n) | 1.3(c) | `gridPairing_perfect` | stated |
| Comparison of χ_n with the analytic Weil pairing of ℂ/Λ_τ | 1.3(d) | — | not statable at the pins: neither Mathlib nor Tau Ceti has the analytic Weil pairing of a complex torus (ModularCurvesPartII §1.5 plans it) |
| Factorisation of theta sections: a nonzero f ∈ S(d, z) has d = n ∈ ℕ and f = c·φ(l, ·)²·∏ψ_(a_i), c ≠ 0, l ∈ ℤ², l + Σa_i = z | 2.7(b) | `ThetaData.exists_factorization` | stated |
| S(d, z) ≅ `TauCeti.thetaSections` d τ (d/2 + v(z)) (d/2 − u(z)) by g(w) = f(c⁻¹w)/C_(d,z)(0, c⁻¹w), for d ∈ ℕ | 2.7(d) | `ThetaData.linearEquiv_thetaSections` | stated |
| Theta data with trivial gauge fit every (a, b) with 4a³ + 27b² ≠ 0 | 3.10(b) | `exists_thetaData_fitsCurve` | stated |
| For theta data fitting (a, b), 0 ↦ O, P ↦ (x(P), y(P)) is a group isomorphism T² → (y² = x³ + ax + b)(ℂ) | 3.10(a) | `ThetaData.FitsCurve.exists_addEquiv_point` | stated |
| ζ(g·P) = g(ζ(P)) at torsion points in a theta model | 3.10(d) | `ThetaModel.periodicZeta_act` | stated |
| Bases have rank: the seed points have rational coordinates and embed injectively and additively in (y² = x³ + ax + b)(ℚ), which contains r independent points | 4.12(a) | `ThetaBase.rank_bound` | stated |
| The existence statement | 4.14(d) | — | not a theorem of the finished roadmap: a proposition stated with no route (status T3 as filed); stating it with `sorry` would claim a proof the roadmap does not plan. Named in the module docstring. |

The definitions the statements need: `RealTorus`, `torusProj`, `torusLift`, `planeArea`, `HamelProjection`, `hamelPhase`, `gridPairing`, `normalizedTheta`, `thetaLogDeriv`, `TorusBichar`, `ThetaData`, `periodCoord`, `periodCoordInv`, `latticeMultiplier`, `ThetaData.gaugedFrame`, `ThetaData.symFrame`, `ThetaData.thetaSigma`, `ThetaData.thetaTranslate`, `ThetaData.frameChange`, `ThetaData.thetaSectionSpace` (a `Submodule`, with its three closure proofs written out), `ThetaData.xCoord`, `ThetaData.yCoord`, `ThetaData.periodicZeta`, `ThetaData.FitsCurve`, `shortWeierstrass`, `ThetaModel`, `ComplexPlace` with `ComplexPlace.absVal`, `ThetaModel.IsGoodPrime`, `MetrizedThetaModel` and `ThetaBase`.

- Every definition has a real body on native carriers: `UnitAddCircle`, `AddCircle.equivIco`, Tau Ceti `TauCeti.jacobiThetaOne` and `UpperHalfPlane.periodPair`, Mathlib `PeriodPair` ℘ and g₂, g₃, `PadicComplex`, `EuclideanSpace` and `WeierstrassCurve.Affine.Point`.
- The Hamel projection is an explicit argument wherever the phase enters, as the Conventions say.
- The Lean names avoid the collection's declaration names (Theta, Hamel, phase, Grid.chi, sigma, psi, Sec, Model, Geo, Base, World, …), as in the other packages of the collection's roadmaps.
- `MetrizedThetaModel` has a field `model : ThetaModel` instead of extending it, so that its laws can name `model.thetaSigma β`; the README's "a theta model with functions δ_w, N_w …" reads the same.

## What the README could not support

- 1.3(d) is not stated in Lean (no analytic Weil pairing at the pins); the README states it with its route through ModularCurvesPartII §1.5.
- 4.14(d) is not stated in Lean (see the table).
- Nothing else: every statement of the README has its route or locator, and every Mathlib and Tau Ceti name it cites resolves at the pins (83 names, checked by one `#check @` file; 0 errors).

## Notions moved down from later roadmaps

None.

## Duplication sweep

No target was deleted. The sweep was by object against the pinned Mathlib and Tau Ceti, the roadmaps on main and the open pull requests (`roadmaps grep`):

- **Tau Ceti.**
  - No ζ duplication formula and no tangent-case chord law: `PeriodPair.weierstrassZeta_add`, `weierstrassP_add` and `derivWeierstrassP_add` all assume ℘(z) ≠ ℘(w) (Weierstrass/Addition.lean, AdditionTheorem.lean). The addition is therefore needed.
  - No bicharacter structure, Hamel projection, theta data on ℝ², theta model, metrized model, base or adequate field.
  - No isomorphism ℂ ≅ ℂ_p and no #ℂ_p = 𝔠: searched for `Cardinal`/`PadicComplex` cardinality and for `≃+* ℂ_[p]`.
- **Mathlib.** No analytic Weil pairing, and no cardinality bound for a space with a dense subset (searched "≤ 𝔠" and `continuum` under Topology).
- **Roadmaps.**
  - "Hamel projection", "metrized theta model" and "adequate field": no match on main or in any open pull request.
  - "theta data" matches automorphic theta data (HodgeClassesForJacquetLanglands §7.1, AutomorphicPadicLFunctionsPartII, GrossZagierAndArithmeticHeights), other objects.
  - "theta section" matches the theta sections of positive line bundles on complex tori in ComplexKahlerGeometry and ArakelovGeometryAndAbelianHeights. That is the general theory, which Scope and ownership says this roadmap does not treat; the comparison of S(d, z) with classical theta functions goes through Tau Ceti's `TauCeti.thetaSections` (2.7(d)).
  - "theta model" matches only an unrelated sentence of QSeriesPartitionsAndMockModularForms.
  - The chord law with ζ-slope ("ζ-slope", "zeta-slope", "chord law with") has no match on main or in any open pull request.
- **Overlap report.** No open pull request changes this roadmap, and none drops an id it cites. The closest roadmaps (EllipticFunctionsLiouvilleTheory, SpecialFunctionsJacobiElliptic, ThetaFunctionsAndUnitsOfCMLattices, RankAndOrderOfVanishing, ImaginaryQuadraticClassNumber, ZerosOfEllipticLFunctions) own nothing this roadmap owns. The shared item, the chord law with ζ-slope, is owned by EllipticFunctionsLiouvilleTheory through the addition.

## The supplier addition

- **EllipticFunctionsLiouvilleTheory §4.5, "The chord law with ζ-slope"**, slug `eflt-zeta-slope-chord-law`, at the end of Layer 4 "the field ℂ(℘, ℘′)" after §4.4 and its Checks.
- **Statement.** For any lattice and any z, w with z, w, z + w ∉ Λ, with m = 2(ζ(z + w) − ζ(z) − ζ(w)), the four identities, the tangent case z − w ∈ Λ included.
  - The route is from §§2.1, 3.1 and 4.3 and Tau Ceti `PeriodPair.weierstrassZeta_add`, `PeriodPair.hasDerivAt_weierstrassZeta`, `PeriodPair.weierstrassZeta_add_coe`, `PeriodPair.deriv_derivWeierstrassP`.
  - A second route for the tangent case goes through the logarithmic derivative of Tau Ceti `PeriodPair.weierstrassSigma_two_mul`.
  - It has no source line and no record line; it carries three Checks.
- **Lean.** The declaration `TauCetiRoadmap.EllipticFunctionsLiouvilleTheory.weierstrassZeta_chord_law` (full name, explicit binders), appended after the supplier's last line.
- **Id.** `additions.accepted_ids` on the supplier at main returns `['4.5']` only. No roadmap cites `EllipticFunctionsLiouvilleTheory §4.5`, and no board package adds to that roadmap.
- **Checks run.**
  - `additions.package_problems`: `[]`.
  - `additions.apply_package` (read-only, into scratch): inserted, no problems.
  - `additions.lean_addition_problems` on the supplier's Suggested.lean: `[]`.
  - The composed supplier Suggested.lean elaborates with 29 `sorry` warnings (28 before the addition, plus the new declaration) and no other message. The two Tau Ceti modules it imports without object files (RiemannSurface.ComplexTorus, Contour.Winding.Integer) were built first with `lake build`.
- **Citation form.**
  - The README cites the unit as `EllipticFunctionsLiouvilleTheory §4.5` in the route of 2.4, its Status, Scope and ownership and the supplier contracts.
  - On the Needs line of 2.4 and in the Layer 2 Dependencies it uses the layer form, "EllipticFunctionsLiouvilleTheory Layer 4 (its section on the chord law with ζ-slope)". A probe copy with `EllipticFunctionsLiouvilleTheory §4.5` on that Needs line gives `UNRESOLVED: … EllipticFunctionsLiouvilleTheory §4.5: not in the README`, because the section check reads the supplier on main.

## The review's notes, applied

- **C01.** The Conventions bullet on β now says that every statement with a route holds for every β. It says that 4.14(d) is a proposition attached to each β, that the collection's term at EC/Existence.lean is about the one β the collection fixes, and that nothing here supports it at another β.
- **C02.** The √2 Check of 1.3 now gives exp(πi·u(β(√2, 0))) for a general β, and exp(πi·f(√2)) for the product-form projection. The 1.3(b) route no longer says β(x) ∈ ℚ² as if by definition; it says that a multiple of β(x) is integral.
- **C03.** DeligneWeightsAndPurity §0.20 is still defined only at the head of the open pull request that adds GlobalAndLocalRegisters, #9167. On Needs lines it is cited by layer and title; in routes and contracts by id. GlobalAndLocalRegisters is no longer named in the README.
  - The worker must name #9167 in the merge-order paragraph as merging first.
  - Look at this before merging: the merge order now lists this roadmap at line 93 and GlobalAndLocalRegisters at line 624. The section this roadmap cites therefore arrives with a roadmap far later in the order. Neither check sees it, since the citation names DeligneWeightsAndPurity, which is on main.
  - Only clause (v), #ℂ_p = 𝔠, is a real need (4.11(a), 4.13(d)). It is not at the pins: the dense-subset cardinality bound is missing from Mathlib, and Tau Ceti has #ℚ̄_p = 𝔠 (`TauCeti.Padic.cardinalMk_eq_continuum_of_isAlgebraic`) but not the completion.
  - To shrink the dependency, 4.12 no longer lists §0.20 on its Needs line. Its use is the fixed-field clause (vii), which is Tau Ceti `TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed`, now its prerequisite; §0.20(vii) is named in its route.
- **C04.** SpecialFunctionsLame §5.1 is off the Needs line and the Dependencies of 2.4. It stays named in the route, beside `PeriodPair.weierstrassZeta_neg`, which is the prerequisite. Its contract entry and Scope and ownership say so.
- **N01.** EC/Extend.lean replaces RC/EC/Extend.lean in 4.11 and 4.13.
- **N02.** "The relation tr_W(p) = (ρ/p)·tr(p)" in the Layer 4 Examples.
- **The review's question** (consumers filed against a job with the auxiliary point chosen once): the consumers are board packages. Their filed texts cite 4.13 by the family's §13 and quantify over jobs. A reading "for every job" with b_J a datum covers the collection's job, which is a job with one particular b_J. No consumer text was changed; the question is for their own packages.

## Lean: elaboration

`lake env lean packages/EllipticCurveEnvironments/Suggested.lean`, run from the content checkout:

- **Result.** 7 warnings `declaration uses 'sorry'` (lines of `gridPairing_perfect`, `ThetaData.exists_factorization`, `ThetaData.linearEquiv_thetaSections`, `exists_thetaData_fitsCurve`, `ThetaData.FitsCurve.exists_addEquiv_point`, `ThetaModel.periodicZeta_act`, `ThetaBase.rank_bound`), and no other message.
- **Header.** `module`, then public imports of Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point, Mathlib.Analysis.CStarAlgebra.Classes, Mathlib.Analysis.InnerProductSpace.PiL2, Mathlib.Analysis.Normed.Group.AddCircle, Mathlib.NumberTheory.Padics.Complex, TauCeti.Analysis.Complex.Theta.Sections, TauCeti.Analysis.Complex.UpperHalfPlane.PeriodPair and TauCeti.Analysis.SpecialFunctions.JacobiTheta.Basic. These came from `#min_imports` (its Std.* and tactic-only suggestions left out); the file elaborates with this header. TauCeti.Analysis.Complex.Theta.Sections had no object file and was built first.
- **Elaborated types.** A scratch copy with `#check @` for all 38 declarations was elaborated once. Every elaborated type carries the binders its README statement has (β and T explicit in the `ThetaData` namespace; no instance binder is lost, since none is used). No change was needed after the comparison.

## Adversarial pass

Absolute values and norms are written abs(·) and norm(·) in the table. Statements written or changed in this package, and the headline statements, recomputed. Numerical values are at τ = 0.3 + 1.1i with θ₁ summed over |n| ≤ 30, and are exact where integral.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 2.4(a) θ product = θ₁(πw)/(πθ₁′(0)) (`normalizedTheta`) | w = 0.23 + 0.17i | product 0.2404476552 + 0.1334527955i; quotient 0.2404476552 + 0.1334527955i | equal | none |
| 2.4(a) translations, θ′(0) | w + 1, w + τ | −θ(w) both sides; θ(w + τ) = 7.737283 + 24.143785i = −e(−τ/2 − w)θ(w); θ′(0) = 1.0000000000 | holds | none |
| 2.4(a) L laws (`thetaLogDeriv`) | w + 1, w + τ | L(w) = 2.067627 − 2.666192i, L(w + 1) equal, L(w + τ) = 2.067627 − 8.949378i = L(w) − 2πi | holds | none |
| ℘ from θ: ℘ = −L′ + θ‴(0)/3 | Laurent at z = 10⁻³; ODE at z = 0.11 − 0.27i | ℘ − z⁻² ≈ 6·10⁻⁶; ℘′² = 4℘³ − g₂℘ − g₃ to 13 digits; ℘″ = 6℘² − g₂/2 to 13 digits; ℘(z + w) = −3.03364 − 0.38894i equals the EllipticFunctionsLiouvilleTheory Check value at the same τ, z, w | normalisation agrees with the supplier's | none |
| 2.4(c) and EllipticFunctionsLiouvilleTheory §4.5, four identities | generic (0.23 + 0.17i, −0.31 + 0.42i); tangent z = w = 0.13 + 0.21i; z − w = 1 + τ ∈ Λ; (0.4 + 0.05i, −0.4 + 0.05i + τ) | residuals 3·10⁻¹⁴, 4·10⁻¹⁵, 5·10⁻¹⁴, 3·10⁻¹³ (scale 876); tangent m = −6.022971 + 10.496729i = ℘″/℘′; at z − w ∈ Λ residuals below 3·10⁻¹² | holds in every case, the tangent case included | none |
| §4.5 negative control (slope without the factor 2) | z = w = 0.13 + 0.21i | ζ(2w) − 2ζ(w) = −3.011485 + 5.248364i ≠ ℘″/℘′ | factor 2 needed | Check in the unit |
| §4.5 principal parts in the route | z → 0, z → −w (2w ∉ Λ and 2w ∈ Λ) | F and G both −1/z − ℘(w)z + O(z²); residue at −w: −2℘′(w)/(−2℘′(w)) = 1, and with 2w ∈ Λ: ℘″(w)(z − w)/(℘″(w)(z − w)²) | route closes | none |
| 2.6(c) σ(l + x) = μ(l, x)σ(x), nontrivial gauge and a Hamel projection with β ≠ id | β(u, v) = (f(u), f(v)), f(a + b√2) = a; γ(P, Q) = e(0.37·g(u_P)g(v_Q) + 0.21·g(v_P)g(v_Q)), g(a + b√2) = b; s = 0.7 − 0.4i; x = (1/3 + 2√2/7, −2/5 + √2/4); l = (1, 0), (0, 1), (2, −3) | residuals 8·10⁻¹⁷, 2·10⁻¹⁶, 1·10⁻¹⁵ against abs(σ(x)) = 0.199 | holds for an arbitrary gauge and β | none |
| 2.6(c) σ odd; Φ(l, ·) = φ(l, ·); D_(1,0)σ(0) = 1 | same data; l = (2, −1); t = s·10⁻⁵ | σ(−x) + σ(x) = 0; residual 5·10⁻¹⁶; difference quotient 0.9999999998 | holds | none |
| 2.7(d) characteristics (`ThetaData.linearEquiv_thetaSections`) | ψ_z with z = (1/7 + √2/3, 1/4 − 2√2/9), d = 1; σ, d = 1; ψ_aψ_b, d = 2; φ((1, −2), ·)²ψ_a, d = 1 | g(w + 1)/g(w) − e(d/2 + v(z)): 7·10⁻¹⁶, 1·10⁻¹⁶, 2·10⁻¹⁵, 2·10⁻¹⁵; g(w + τ)/g(w) − e(d/2 − u(z) − dτ/2 − dw): 3·10⁻¹⁴, 2·10⁻¹⁴, 1·10⁻¹², 9·10⁻¹⁴; wrong sign α = d/2 − v(z) misses by 0.79, 0.02, 1.10 (exact for σ, where v(z) = 0) | α = d/2 + v(z), β = d/2 − u(z) as stated | none |
| 2.7(d) bijection, symbolically | ratio C(0, x + y)/C(x, y); l = (1, 0), (0, 1) | (q(x, x)λ(x, y))^d Φ(z, x)φ(z, x), analytic without zeros in t; Φ(z, l)φ(z, l) = exp(2πi·area(z, l)) = e(−area(l, z)); (−1)^d e(v(z)); (−e(−τ/2))^d e(−u(z) − dw) | the map and its inverse g ↦ g(c(x))C(0, x) preserve both conditions | none |
| 2.7(b) factorisation (`ThetaData.exists_factorization`) | d < 0; d = 0 | S(d, z) = 0, so the hypothesis f ≠ 0 is never met; d = 0: [z] = 0 forces z = l ∈ ℤ², n = 0, f = cφ(l, ·)² | consistent with (b) | none |
| 1.3(c) (`gridPairing_perfect`) | n = 3, (i, j, k, l) = (1, 0, 0, 1); values; nondegeneracy | area((0, 1/3), (1/3, 0)) = −1/9, χ₃ = e(−1/3); χ_n^n = exp(2πi·n²·area) with n²·area ∈ ℤ; testing Q = [(1, 0)/n], [(0, 1)/n] gives e(v(P̃)) = e(u(P̃)) = 1 | holds for every Hamel projection (β fixes the lifts of torsion points) | none |
| 1.3 Check (C02) | β of product form; general β | exp(πi·f(√2)); exp(πi·u(β(√2, 0))) with u(β(√2, 0)) ∈ ℚ | both roots of unity | rewritten |
| 3.10(a) fit, Lean form (`ThetaData.FitsCurve`) | g₂(sΛ) = s⁻⁴g₂(Λ) | A = a ⟺ s⁻⁴g₂(τ) = −4a ⟺ g₂(τ) = −4a·s⁴ | the two definitions agree | README names both |
| 3.10(a) iso (`ThetaData.FitsCurve.exists_addEquiv_point`) | (℘′_(Λ_T)/2)² with A = a, B = b; hypothesis 4a³ + 27b² ≠ 0 | x³ + ax + b; (a, b) = (3, −5): g₂³ − 27g₃² = −12528 = −16(4a³ + 27b²), forced nonzero by the lattice | holds; the discriminant hypothesis is implied by the fit, so the Lean theorem does not carry it | none |
| 3.10(d) (`ThetaModel.periodicZeta_act`) | D(Q) = ζ(g·Q) − g(ζ(Q)) | D(P + Q) − D(P) − D(Q) = m(gP, gQ) − g(m(P, Q)) = 0 (chord slopes unique); also when P, Q or P + Q is 0 (m = 0 both sides, ζ odd) | D additive, kills torsion | none |
| 4.12(a) (`ThetaBase.rank_bound`) | P ∈ Γ ∖ 0; r = 2 with Γ cyclic | g(x(P)) = x(P) for every g, so x(P) ∈ ℚ; (C + 1)e at distance ≥ C + 1 from a proper subspace; ν(P_i) a basis gives ℤ-independence | holds | none |
| 4.11, 4.14 traces on y² = x³ + 1 | p = 3, 5, 7; twist ρ = −1 at 7 | nonsingular counts 3, 6, 12, traces 1, 0, −4; all projective points at 3: 4, trace 0 (Tau Ceti `pointCount` counts the singular point, read at the pin); y² = x³ − 1 mod 7: 4 points, trace 4 = 2√7·cos(θ_7 + π) = 3.99999999 | holds | none |
| 3.9 chord, Δ, discriminant identity | (2, 3) on y² = x³ + 1; five random rational points | 2P = (0, 1) slope 2, 3P = (−1, 0) slope 1; xu + uX + Xx = 4 = a − 2m(y − mx), xuX = 0 = (y − mx)² − b; Δ = −432; identity exact at all five | holds | none |
| 4.13 numbers; ℚ(∛2) | d = 100, 101, 1331 | 32d⁷ < d⁸ each; disc ℚ(∛2) = −108, 3 divides it | holds | none |
| 1.1 Check | z = (0.7, 0.2) | norm([z]) = 0.3 < 0.7 = norm(z) | holds | none |
| Conventions bullet on β (C01) | 4.14(d) against the routes | the T1 routes use only β(l) = l on ℤ² and the torsion of β(z) modulo ℤ²; 4.14(d) has no route | the sentence now claims only what is supported | rewritten |

## Dependency check

```
depcheck: 154 roadmaps, 797 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line.

## Section check

```
sections: 0 finding(s) against 1db3613c2605 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

A negative control on a scratch copy is read by the check. It put `EllipticFunctionsLiouvilleTheory §§2.1, 3.1 and 4.97` on the Needs line of 2.4 and `DeligneWeightsAndPurity §0.95` on that of 4.12, and gave two `UNRESOLVED … not in the README` lines.

## Full gate

On a scratch clone of the content repository holding the folder and the applied EllipticFunctionsLiouvilleTheory addition (README and Suggested.lean), `gate --base <content HEAD> --supplier-gaps add`:

```
gate EllipticCurveEnvironments: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
```

## Merge order and open pull requests

- **Only an open revision defines: DeligneWeightsAndPurity §0.20** (head of #9167, which adds GlobalAndLocalRegisters). The worker must name #9167 in the merge-order paragraph as one that merges first. See C03 above on the order positions (93 against 624).
- **RankAndOrderOfVanishing §5.3** is named in prose only (4.14, as filed). That roadmap is earlier in the merge order (line 61) and is an open pull request whose §5.3 exists at its head.
- **Ownership against open pull requests** was checked with `roadmaps grep` (above).

## Sources

- No new source, and no `needs-references.toml`.
- Classical facts are cited to the Mathlib and Tau Ceti declarations that state them and to the supplier roadmaps; the two collection texts are the only References.
- **Statements new with the collection.** The presentation on ℝ²: theta data with gauge and Hamel phase, σ, ψ_z, multipliers, changes of frame, local expressions, S(d, z) with its calculus, division and factorisation in this normalisation. Also the periodic ζ on T² and its slope law; theta models with the action of Aut(ℂ) and ζ-equivariance at torsion; places of ℂ as isomorphisms, metrized theta models, bases, levels, the collection's unramifiedness, adequate fields, environments, jobs, angles, matching and the existence statement.
- **This roadmap's own deductions.** The clauses argued here, 1.3(d), 2.7(d), 3.9(e)–(f), 4.11(d), 4.12(a), the Galois clause of 4.13(a) and 4.14(e).

## Untrusted text

Nothing read (the filed text, the design and its review, the supplier READMEs, the collection's files, the open pull requests' text) asked for any action. Nothing to quote.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| Scope, statuses, Owned elsewhere, Notation | Summary, Conventions, Scope and ownership, Exact supplier contracts | reworded. The filed citation "DeligneWeightsAndPurity §0.5 with the items (v)–(vii) added in GlobalAndLocalRegisters Part I §1" follows that text to DeligneWeightsAndPurity §0.20, where it now stands (at the head of the pull request adding GlobalAndLocalRegisters). HeightsRationalPointsAndObstructions §§0.19, 0.23–0.24 are kept as comparisons. |
| §1 The torus and its grids | 1.1 | same (reworded) |
| §2 Bicharacters | 1.2 | same (reworded) |
| §3 The phase and the Weil pairing on grids | 1.3 (a)–(c); the Remark as 1.3(d) | same; Remark moved to a stated clause |
| §4 The theta and Weierstrass functions used | 2.4 (a)–(d) | same. The filed "addition to EllipticFunctionsLiouvilleTheory §4.3" is written as EllipticFunctionsLiouvilleTheory §4.5, a new section at the end of its Layer 4, with the filed statement and route. The filed SpecialFunctionsLame §5.1 citation is carried in the route of (c), and the declaration `PeriodPair.weierstrassZeta_neg` is the prerequisite (review C04). |
| §5 Theta data and theta sections | 2.5 | same; the Remark as API bullets and a Check |
| §6 The calculus of theta sections | 2.6 (a)–(c) | same |
| §7 Division and factorisation | 2.7 (a)–(c); the Remark as 2.7(d) | same; Remark moved to a stated clause; the Compare line kept |
| §8 Coordinates and the chord law on T² | 3.8 (a)–(d) | same |
| §9 Curves given by coordinates | 3.9 (a)–(d); the Remark as 3.9(e) | same; (f) added |
| §10 The theta model of a short integral curve | 3.10 (a)–(d) | same |
| §11 Places, traces and metrized theta models | 4.11 (a)–(c); the Remark as 4.11(d) | same; the items (v)–(vi) follow the text to DeligneWeightsAndPurity §0.20 |
| §12 Bases, levels and heights | 4.12; the Remark as 4.12(a) | reworded. Item (vii) follows the text to DeligneWeightsAndPurity §0.20(vii), cited in the route; the Needs line carries the Tau Ceti declaration that states the case used. |
| §13 Adequate fields, environments and jobs | 4.13 (a)–(d) | same. The auxiliary torsion point "chosen once" is a datum of the job, and the extensions act(h) are quantified; the filed statements hold for every choice. |
| §14 Angles, matching and the existence statement | 4.14 (a)–(d); the Remark as 4.14(e) | same; (d) status T3 as filed |
| §15 What the manuscript states | Relation to the manuscript | reworded; locators by printed number and page |
| Why it matters for the library | Summary, first paragraph | reworded. The end goals ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness, reached through Parts II and III. |
| Known sources | References, sources.toml | carried |

## Beyond the filed text

- `Suggested.lean`: seven headline statements and the definitions they need (listed above).
- Clause 3.9(f), general field coefficients. The clause letters for the filed Remarks: 1.3(d), 2.7(d), 3.9(e), 4.11(d), 4.12(a), 4.14(e).
- N_w(−P) = N_w(P) and δ_w(0) = 0 in 4.11(d).
- The shorter route for 2.4(d) through Tau Ceti `PeriodPair.exists_g₂_g₃_eq`.
- The Hamel projection as a parameter, and the auxiliary torsion point as a datum.
- The design's added Checks.
- In the EllipticFunctionsLiouvilleTheory unit: its Lean declaration, three Checks with computed values (above), and the second route through the duplication formula of σ.

## Doubts about the filed text

- **SpecialFunctionsLame §5.1 does not state the oddness of ζ.** It uses that oddness in its route (Hermite's product). The citation stays, in the route of 2.4(c), and the declaration `PeriodPair.weierstrassZeta_neg` is the prerequisite.
- **The existence statement at other Hamel projections.** The filing states §14(d) for the collection's fixed β, and the collection's term is about that β. This roadmap attaches the proposition to each β and asserts it at none (status T3). Whether it holds at every β is not known to me.
- **The filed DeligneWeightsAndPurity citation** now names a section that only the open pull request adding GlobalAndLocalRegisters defines, a roadmap listed far later in the merge order (C03 above). The citation is carried as filed.
