<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47507#issuecomment-8112320758 -->
Review (codex) of 6e37565

Verdict: needs_changes

**Source independence:** 20 passages compared with 2 sources; no copied prose identified. OAI26lib has the largest share, 17 of 18 grouped target/comparison locator blocks. Module headings/imports of OAI26lib and the cited sections of OAI26TSF were compared; no independent source-arrangement defect was established.

**Research link:** The roadmap supplies the AutC torsor presentation and bounded-period reduction used in OpenAI's 2026 Sha-finiteness formal collection (OAI26lib, Descent/Local and Descent/Bounded). OAI26TSF §1.2 and Proposition 2.4 connect its motivation to descent, Selmer groups and prescribed reductions on torsors; this is a connection to the stated research programme, not certification of its final theorem.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers OAI26lib's formal collection despite its unrefereed status. The read declarations carry the filed headlines and central notions. The field is arithmetic geometry; the new comparisons meet existing canonical-height and Galois-cohomology APIs at the pins. No additional personal-mathematics provenance was established from the supplied authorship information.

1. **F01** (P1) Six foundational supplier contracts have no available sections to supply them.

   An implementer cannot build the proposed dependency graph from the available roadmaps. In `packages/EllipticCurveTorsorPoints/design/README.md`, the Needs lines at 59, 95, 127, 208, 317 and 472 consume, respectively, parameters, fixed-field theory, local metrics, abstract twists, local-different laws and changes of model from the six suppliers below. None has a README on content main or an available open roadmap head, and none occurs in the supplied merge order. Their board folders exist, but contain filed targets and triage material rather than the cited roadmap sections. This is not a claim that the mathematical projects do not exist. The board package inventory supplies no alternative README head for them.

   | Supplier | Concrete missing contract | Consumer witness |
   | --- | --- | --- |
   | AbelianTorsorPointsPartV | §1.1, base parameters and tags | README 59; `packages/AbelianTorsorPointsPartV/target.md` exists, no design README available |
   | LocalDifferentsThroughEmbeddings | §§1.1–1.2, fixed fields and orbit/degree correspondence; §4.12, adelic sum | README 95, 153; `packages/LocalDifferentsThroughEmbeddings/target.md` exists, no design README available |
   | EllipticCurveEnvironmentsPartII | §2.7, disc estimates; §3.13, existence of metric data | README 127, 472; `packages/EllipticCurveEnvironmentsPartII/target.md` exists, no design README available |
   | EllipticCurveEnvironmentsPartIII | §1.1, prime-to-p torsion separation; §4.17, integral short models | README 317, 472; `packages/EllipticCurveEnvironmentsPartIII/target.md` exists, no design README available |
   | LocalDifferentsThroughEmbeddingsPartII | §§1.1 and 1.3, local-different laws and their unconditional proof | README 317; `packages/LocalDifferentsThroughEmbeddingsPartII/target.md` exists, no design README available |
   | AmbientAbelianVarietiesPartV | §1.2, abstract twists and periods | README 208, 444; `packages/AmbientAbelianVarietiesPartV/target.md` exists, no design README available |

   Resolve these contracts against eligible earlier supplier READMEs, retaining the filed ownership and checking the actual statements and section numbers. If a particular input really has no supplier owner, plan that input explicitly under an allowed owner instead. Do not replace six existing projects with another plan of their subjects. Acceptance needs the supplier text and direction of supply to be reviewable; simply declaring them earlier in the Conventions, line 20, does not establish that. The single `gaps` entry in `design/plan.json`, line 1021, plans Cauchy–Schwarz only and does not cover these contracts. Its planned addition is legitimate and is not part of this finding.

2. **F02** (P1) The plan's coordinate point is not a curve point at the identity.

   Target 4.15c in `packages/EllipticCurveTorsorPoints/design/plan.json`, line 718, defines Q_P as the affine pair (x(P), y(P)) for every P in E(K). The standing convention gives x(0) = y(0) = 0. For a = 0, b = 1, K = ℚ and P = 0, the proposed pair satisfies y² = 0 and x³ + ax + b = 1, so it is not a point of W. The target cannot use its canonical height as written.

   Use the definition already correctly stated in `packages/EllipticCurveTorsorPoints/design/README.md`, line 466: Q_P is the affine coordinate point when P ≠ 0 and the point at infinity when P = 0. Keep the theorem for every P. On the refuting instance the corrected target reads 0 = canonicalHeight(O)/2 = 0. This is an inconsistency in an added target, not a departure from the filed frame theorem.

**Summary.** Changes are needed because six foundational supplier roadmaps have no available roadmap text at the supplied heads, and the JSON plan incorrectly sends the identity to an affine coordinate pair. The sampled source statements agree with the design, and the computed examples below support the mathematical routes subject to the unresolved suppliers. There is one small correction and no format notes.

## C01 — The point-inertia theorem is attributed to the wrong library file.

The supplier list in `packages/EllipticCurveTorsorPoints/design/README.md`, line 613, sends the reader to `TauCeti/AlgebraicGeometry/EllipticCurve/TateModule/Inertia.lean` for `WeierstrassCurve.Affine.Point.map_eq_self_of_mem_inertiaSubgroup`. Its declaration is in `TauCeti/AlgebraicGeometry/EllipticCurve/Affine/Point/Inertia.lean`, line 138, alongside the two other declarations in that entry. The Tate-module file uses it at line 117 and declares the different, suffixed theorem `map_eq_self_of_mem_inertiaSubgroup_algebraicClosure` at line 249. Change the file pointer for the unsuffixed theorem; its mathematical description is correct.

## Verified sound

This review read the four layers, all 17 numbered sections, the seven separately planned added clauses, the conventions, comparisons, supplier contracts and all 24 JSON targets. There is no previous review or maintainer note to reconcile. The candidate is a new roadmap, not a second copy of a roadmap on main. No source file was executed, no supplier was edited, and the author's source-manifest entries were preserved.

The review used content main `feeef11a0d72`, Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52` and Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`. The source library was read at `25d68c071b4859f800ddbe07a3d51f37830104d2`. Twenty-nine cited source files were readable through the sources service. The read files contain no `sorry`, `admit` or `axiom` token; this is a textual check, not a rebuild of their import closure.

### Source sample

Here SF denotes `lean/OAI/NumberTheory/ShaFiniteness` in OAI26lib. Line references in this table identify that file's source extraction, not a different version. The comparison is of hypotheses and conclusions, not just declaration names.

| Target | Source opened | Result of comparison |
| --- | --- | --- |
| 1.1 | SF/Base.lean, Param and constants, lines 21–49; D, d, W, card_Γ, g_eq, lines 59–125; tag and horiz, lines 157–162 | The lower bound, exponents, cardinality and normalisations agree. |
| 2.2 | SF/Green/Defined.lean, mem_defined through grid_algebraic, lines 23–70 | Subfields are arbitrary; the number-field hypotheses and n ≠ 0 restriction are retained. |
| 2.3 | SF/Green/Local.lean, chord_pr, green_chord, nonpos_of_quadratic, green_transport and rho_fin_transport, lines 68–178 | Domains, nonzero chord, signs, upper boundedness and transport hypotheses agree. |
| 2.4 | SF/Green/Height.lean, lines 38–166, especially quadratic_cauchy, lines 112–114 | Algebraicity is required for the height laws; zero and negation have their stated wider domain. The quadratic Cauchy–Schwarz statement agrees. |
| 3.6 | SF/Twist/Defs.lean, lines 25–53; Basic.lean, lines 22–127 | Both centre laws, smoothness, algebraic values, real point and twisted-action convention agree. |
| 3.7 | SF/Twist/Field.lean, lines 22–118; Hull.lean, lines 21–69 | The stabiliser is for the twisted action; algebraicity and the number-field hypotheses agree. |
| 3.8 | SF/Twist/Hard.lean, lines 22–45 | The strict product bound in disjointness and both degree inequalities agree. The added arbitrary-group version has its own coset-cover route. |
| 3.9 | SF/Twist/Grid.lean, lines 23–99 | Positive m for finiteness, divisibility by the GL order, and the fourth-power bound agree. |
| 3.10 | SF/Twist/Inertia.lean, lines 28–78 | Goodness, p not dividing m, the point domains and the Pads argument agree. Clause (e) is expressly an addition. |
| 3.11 | SF/Twist/GridBounds.lean, lines 55–138; RC/Place/Wild.lean, diff_bound and rd_bound, lines 92–120 | Positive m, Galois K, the excluded primes and all constants agree. localDiff and the grid discriminant statement use Pads. |
| 3.13 | SF/Twist/Approx.lean, lines 19–63 | All seven Input conditions, six Fine conditions, universal quantification over extending pads, and the ordinary/switch quantifier order agree. SF/Seed/Approx.lean, line 55, has `approx [Pads] : Approx`. |
| 4.14 | SF/Descent/Class.lean, lines 26–166 | Quotient of all maps, period convention, shift sign, killed representative and scaling inequality agree. |
| 4.15 | SF/Descent/Frame.lean, lines 31–33 and 69–77 | The frame is an additive equivalence commuting with AutC; existence assumes ellipticity. The height comparison is added and is correct in the README, with R02 applying to its JSON statement. |
| 4.16 | SF/Statement.lean, lines 74–187; Descent/Eval.lean, lines 91–115; Lift.lean, lines 63–126; Local.lean, lines 96–139 | The cohomology coefficients, local restrictions, injectivity, real-compatible embedding and conditional reduction agree. The stronger image and library comparisons are labelled additions. |
| 4.17 | SF/Descent/Bounded.lean, lines 30–101 | Bounded degree/root discriminant, fixed killed cocycles, positive m, Pads and the eventual exclusion of killed representatives agree. |

The two additional sections were also checked: 2.5 against Green/Clear.lean `clear_slack`, Pad/Sample.lean `exists_depth` and Pad/Dense.lean `padApprox`; 3.12 against Twist/Zero.lean and ZeroCost.lean. The located-only RC/Place/Wild.lean, Seed/Approx.lean and Comparator.lean were opened. Comparator's `toSha` and `finite_tateShafarevich`, lines 104–125, concern the collection's fixed-coefficient statement, as the README says; they were not treated as a proof of the added native-library equivalence.

For OAI26TSF, the printed running heads establish pages 2, 17 and 18. Section 1.2, Definition 1.2 and (1.1) on p. 2 support the Selmer comparison; Definition 2.2 on p. 17 imposes complete splitting and probabilities conditional on embeddings of F′; Proposition 2.4 on p. 18 has D ≤ P^B, the ordinary height bound P/D², the switch bound 1 + Pf^(1+1/g), and the stated period threshold. The eight comparisons in the closing section accurately distinguish these from the formal collection's constants and quantifiers.

### Adversarial computations

A passing row means that the indicated instances pass, not that a finite computation proves the general theorem. Supplier availability is separately blocked by R01.

| Statement | Instances tried | Computed values on both sides | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 sizes and tags | Arithmetic t = 1; one nonzero q-coordinate, x = 0, z = 0, e = 1, b = 0 or 1 | r = 2; log D = 2·10^10 log 2; log #Γ = 4·10^10 log 2 = 200B h. Tags are 0 and q, difference q = bΣe_iq_i. | Pass; t = 1 is explicitly only an arithmetic test | None |
| 2.2 rationality and torsion | y² = x³ + 1; P = ((1 + √−3)/2, 0); n = 2, and excluded n = 0 | x³ = −1, so both sides of curve equation are 0; orbit size 2, field degree 2; 2P = 0. For a transcendental-coordinate Q, 0Q is algebraic while Q is not. | Pass; positive n is essential | None |
| 2.3 Green/chord and rigidity | Q = 0; shift one lift by l = (1,0) with v = (0,1/2); q ≡ 1 | chord(P,0) = 1; both sides of (c) are green(P)². The two-factor quotient changes by exp(πi/2) = i; the chord changes by i·(−i) = 1. For q ≡ 1, parallelogram sides are 2 and 4. | Pass | None |
| 2.3 quadratic bound | G = ℤ, q(n) = −n², c = 0 | q(2)+q(0) = −4 = 2q(1)+2q(1); q(n) ≤ 0. Positive q(n)=n² has q(n) → ∞. | Pass | None |
| 2.4 and planned Cauchy–Schwarz | q(n)=n², x=1,y=2; q=0 on the trivial group; indefinite q(x,y)=x²−y² | b=4, b²=16=4·1·4; √q(3)=3=1+2. Zero model gives 0=0. Indefinite model at (1,0),(0,1) gives 0 on the left and −4 on the right. | Pass; nonnegativity matters | None |
| 2.4 height, sums and torsion | P=(2,3), 2P=(0,1) on y²=x³+1; empty sum | 6P=0, heights of P and 2P are 0; 0=4·0. Empty-family bounds read 0≤0. | Pass | None |
| 2.5 depth and slack | p=5,n=1; y²=x³+1 with bad set {2,3} | x=1/25, absolute value 25, ρ=1/5. For N=2^k3^k, at 5 the product of its absolute value with slack is 1. | Pass | None |
| 3.6 twist definition | Trivial twist; shift by an algebraic R | Trivial action has g∗0=0 and all centre laws read 0=0. With c=−∂R and centre R, gR+c(g)=R; the wrong shift +∂R gives 2gR−R. | Pass | None |
| 3.7 fields and orbits | Trivial twist, P=0; quadratic 2-torsion point above; shift with centre R | Degrees/orbit products are 1=1·1 and 2=2·1. For the shifted twist g∗R=R, hence its twisted field is ℚ, degree 1 even when the coordinate field has degree 2. | Pass | None |
| 3.8 hardness and disjointness | C₂ on two points; S₃ on three points; empty A | C₂: orbit 2>1·1, identity avoids singleton {2}; with B=X, 2=1·2 and avoidance fails. S₃: A={1}, B={1,2}, orbit 3>2 and (13) sends 1 to 3. Empty A has product 0 and no avoidance constraints. | Pass, including a nonabelian action | None |
| 3.9 division fields | m=1; m=2 on y²=x³+1 and y²=x³+x+1 | Degrees 1 and 2 divide GL orders 1 and 6. The latter cubic has values −1,3 at −1,1 and discriminant −31, giving degree 6>4=m² but 6≤16=m⁴. | Pass | None |
| 3.10 inertia and added generality | P=0; a=1,b=0,p=3; a=0,b=1,p=3 | ρ(g0−0)=0<1. First curve has Δ=−64, a 3-adic unit, although 3<5. Second has Δ=−432, divisible by 3, so neither version applies there. | Pass | None |
| 3.11 ramification bounds | m=1,k=0; K=ℚ(i), S={2},m=1 | Division degree is 1 dividing 1; diffLog at ℚ is 0≤log p. For ℚ(i), R=(log4)/2=log2≤2log2. | Pass | None |
| 3.12 splitting and cost | Trivial twist; M=1; coefficient estimate | split_T(m)=ℚ(E[m]); m⁴≤m⁶ for m≥1. For M=1, L=ℚ, cost=100≤P^210. The coefficient is 100·49+8=4908, and 2^400>4908. | Pass | None |
| 3.13 Often and exponents | K=ℚ, f=false, r=0 or r=1; X>1 | r=0 admits #s=0 with 0≤0; r=1 requires #s=1 and therefore f at every pad, impossible. Switch exponents are 20.5/100=0.205 and −40/100=−0.4; ordinary exponent is 2−2B=−399999998. | Pass | None |
| 4.14 class and period | Zero class; abstract cyclic class of order 6 scaled by 2; zero scaling | Period(0)=1. Order(2x)=3, giving 6≤2·3=6. At n=0 the excluded inequality would read 1≤0 for the trivial twist. | Pass | None |
| 4.15 frame and README height comparison | Coordinate frame; torsion P=(2,3); extension degree d=2 | φ(O)=0; height(P)=0=canonicalHeight(P)/(2d). Relative height scales by d, so dH/(2d)=H/2. | Pass in README | None |
| JSON 4.15c | a=0,b=1,K=ℚ,P=0 | Claimed affine Q=(0,0): y²=0, x³+1=1. Correct Q=O: height(0)=0=canonicalHeight(O)/2. | Fail | R02 |
| 4.16(a)–(e) lift and local condition | Coboundary a=∂Q; real quartic y²=−(x⁴+1) | Lift is ∂ι(Q), so its class is 0. For every real x the quartic right side is ≤−1 while y²≥0; at infinity its equation gives Y²=−X⁴, with no projective real point. Thus its class is excluded by the real local condition. | Pass | None |
| 4.16(f) converse and signs | E:y²=x³+1, R=(1,√2), shifted trivial twist; local conjugation at 3 | c(σ)=2R, ∂R(σ)=−2R; 2R=(−7/8,13√2/32), with y²=x³+1=169/512. These are different representatives but both classes are 0. The route explicitly identifies classes, so its conclusion is valid. | Pass at the stated class level | None |
| 4.16(g) native comparison | Zero cocycle and each local restriction | Transport sends 0 to 0, and restriction sends 0 to 0 on both coefficient models. The kernel condition is zero at ℝ and at each ℚ_p on both sides. | Pass; general transport still depends on R01's inputs | None |
| 4.16(h) embedding choices | a=∂Q, j′=jτ | Restricted representatives are ∂jQ and ∂jτQ; their difference is ∂j(τQ−Q)=∂j(a(τ)); quotient difference is 0. | Pass | None |
| 4.17(a)–(c) bounded periods | d=0; d=2,r=log13/2; m=1 | Degree bound 0 gives no fields. Discriminants are −11,−8,−7,−4,−3,5,8,12,13, plus ℚ: 10 fields. At m=1 the killed class set is {0}, cardinality 1. | Pass | None |
| 4.17(d) reduction | N=1 and N=3; positive periods | N=1 is impossible because the trivial twist has period 1 and is killed by 1. If N=3, periods are 1 or 2 and both divide 3!=6, giving a finite 6-torsion set. | Pass; conclusion not inserted into the hypothesis | None |

### Library and ownership audit

Representative declaration sites opened at the pins, with their actual hypotheses:

| Declaration or object | Pinned file and line | What was checked |
| --- | --- | --- |
| `NumberField.finite_of_discr_bdd` | `Mathlib/NumberTheory/NumberField/Discriminant/Basic.lean:497` | Finite-dimensional intermediate fields in a fixed extension; bounds absolute discriminant, not only isomorphism classes. |
| `Subgroup.exists_index_le_card_of_leftCoset_cover` | `Mathlib/GroupTheory/CosetCover.lean:358` | Finite-index subgroup with index at most the number of covering cosets. |
| `MulAction.index_stabilizer` | `Mathlib/GroupTheory/Index.lean:950` | Index equals orbit ncard; infinite orbits are handled separately in 3.8(d). |
| `Finset.sum_mul_sq_le_sq_mul_sq` | `Mathlib/Algebra/Order/BigOperators/Ring/Finset.lean:171` | Squared finite-sum inequality, applicable over ℝ. |
| `TauCeti.QuadraticMap.map_nsmul_of_parallelogram`, `ofParallelogram` | `TauCeti/LinearAlgebra/QuadraticForm/OfParallelogram.lean:140`, line 229 | The former uses zero and the parallelogram law; the ℝ-valued law forces zero at zero. The latter supplies the ℤ-quadratic map. |
| `discrim_le_zero` | `Mathlib/Algebra/QuadraticDiscriminant.lean:125` | Includes a vanishing quadratic coefficient; suitable for the planned semidefinite inequality. |
| `Point.naiveHeight_eq_logHeight₁` | `Mathlib/NumberTheory/Height/EllipticCurve.lean:43` | Uses xRep and explicitly treats the point at infinity. |
| `NumberField.absLogHeight₁`, `instAdmissibleAbsValues` | `Mathlib/NumberTheory/Height/NumberField.lean:145`, line 77 | Absolute height and relative admissible absolute values are distinct normalisations. |
| `NumberField.absLogHeight₁_eq_div`, `absLogHeight₁_ratCast` | `TauCeti/NumberTheory/Height/NumberField.lean:417`, line 511 | Division by [K:ℚ] and rational base-extension invariance. |
| `Point.canonicalHeight` and its laws | `TauCeti/AlgebraicGeometry/EllipticCurve/CanonicalHeight/Basic.lean:121`, lines 207, 262, 279, 296 | Limit of x-height divided by 4ⁿ, parallelogram, nonnegativity, integer scaling and torsion vanishing. |
| `canonicalHeightQuadratic_eq_iff` | `TauCeti/AlgebraicGeometry/EllipticCurve/CanonicalHeight/Limit.lean:87` | Uniqueness at bounded distance from naive height, for a quadratic map on an elliptic curve's point group. |
| Three inertia declarations | `TauCeti/AlgebraicGeometry/EllipticCurve/Affine/Point/Inertia.lean:115`, lines 138, 161 | Good reduction and the prime-to-residue-characteristic hypotheses are retained; C01 concerns the file pointer only. |
| `WeierstrassCurve.divisionField`, `isGalois_divisionField` | `TauCeti/AlgebraicGeometry/EllipticCurve/GaloisCohomology/DivisionField.lean:82`, line 255 | Coordinates of torsion in the separable closure; the roadmap's ℂ-subfield needs its coordinate comparison. |
| `index_nsmul_eq_zero_of_map_eq_zero` | `TauCeti/RepresentationTheory/Homological/GroupCohomology/Corestriction.lean:186` | Restriction kernel killed by subgroup index; infinite index uses the natural-number value 0. |
| `WeierstrassCurve.sha`, `mem_sha_iff`, `finite_torsionBy_sha` | `TauCeti/AlgebraicGeometry/EllipticCurve/GaloisCohomology/Selmer/NumberField.lean:65`, lines 76, 93 | Local-coefficient kernel at all places, arbitrary embeddings, finite positive torsion. |
| `WeierstrassCurve.pointRes` | `TauCeti/AlgebraicGeometry/EllipticCurve/GaloisCohomology/Restriction.lean:306` | Restricts the Galois group and extends the point coefficients. |
| `TauCeti.AbsoluteGaloisGroup` | `TauCeti/FieldTheory/Galois/AbsoluteGaloisGroup/Basic.lean:383` | Galois group of the separable closure, as distinguished from the source's algebraic closure. |

The base carriers and notation were searched at the pins, including intermediate fields, algebraic closures, Krull topology, locally constant functions, ZMod, GL, filters, and the logarithm/power limits. The README's backticked identifiers are library references, not undeclared proposals for this roadmap.

For the supplier addition, HeightsRationalPointsAndObstructions §0.21, lines 417–427 of its README, supplies the Néron–Tate pairing and a sum inequality, not the proposed theorem for an arbitrary real quadratic function on an abelian group. Its Layer 0 ends at §0.35, line 568; §0.36 is available. The real-valued statement and rational-density/discriminant route are sound, including the zero form. Searches by object in the roadmaps and pinned quadratic-form files found no other owner of that precise general statement. `packages/AmbientAbelianVarietiesPartIII/target.md`, lines 139 and 418–419, assigns it to this roadmap's addition, rather than planning a second independent copy. No supplier unit is required at this stage.

Resolved supplier and comparison contracts include EllipticCurveEnvironments §§1.1, 2.5, 2.6, 3.9, 3.10 and 4.11 at pull request 9292, head `597216f`; the grids, nonvanishing lead and period laws, coordinate equivalence and metrized-model data match the uses. PadicPeriodRings §1.1 on main, README line 122, explicitly extends every algebraic-closure Galois automorphism isometrically to the completion. HeightsRationalPointsAndObstructions §§0.19–0.24 retain the half-x-height convention; ExplicitNumberFields §0.7, line 730, states the relative discriminant bound; SchemeAndStackFoundations §3.6, line 7115, states period dividing index for Pic¹. TateShafarevichFiniteness §3.1, line 209, identifies its elliptic group with the native `sha` and cites the local-coefficient comparison. Its reduction is not re-proved here: this roadmap concerns classes of the separate AutC presentation. The finite torsion and native height results remain comparisons, while the new work supplies the identification with that presentation.

The closest open roadmaps' scopes were read: EllipticCurveEnvironments (pull request 9292, README §Scope and ownership), TateShafarevichFiniteness (main and pull request 9248), PressureLawsAndTaggedPacketsPartIII (pull request 8415), RestrictionSpacesOfStationsPartIII (pull request 9112) and RestrictionSpacesOfStationsPartIV (pull request 9137). The latter two concern station plates and lattices, not elliptic torsor classes. EllipticCurves on main owns ordinary elliptic reduction, torsion and Selmer theory. No conflicting head, dropped cited id or second copy was identified.

Overlap check: read EllipticCurveEnvironments, TateShafarevichFiniteness, PressureLawsAndTaggedPacketsPartIII, RestrictionSpacesOfStationsPartIII, RestrictionSpacesOfStationsPartIV and EllipticCurves; theta models/grids belong to EllipticCurveEnvironments, Unram/diffLog to PressureLawsAndTaggedPacketsPartIII, classical elliptic torsion/reduction/Selmer theory to EllipticCurves and the pinned libraries, and the general Sha-finiteness reduction to TateShafarevichFiniteness; AutC twist comparisons belong here. The station roadmaps share no new object owned here.

### Headlines and downstream use

The four filed headline clauses are 4.16(d), 4.16(e), 4.17(c) and 4.17(d); the Summary additionally uses the exact-image comparison 4.16(f). This is a design: it contains no Suggested.lean. Thus signature coverage, padding, imports, retained section variables and one-tactic probes are package-stage checks, not missing-file findings here. Elaboration: not available (this lane does not elaborate). No Lean command was run.

Downstream use: Sha inside twist classes, 6 clauses: elliptic W and frame → 4.15(a)–(b); algebraic points → 2.2; cocycles/local restrictions → 4.16 opening and (a)–(c); injectivity → 4.16(d); finite and real local triviality → 3.6 and 4.16(d),(f); native Sha comparison → 4.16(g),(h) and pinned `mem_sha_iff`. The metric, fixed-field and abstract-twist supplier contracts needed by these providers remain R01.

Downstream use: finiteness of bounded-period classes, 5 clauses: class and positive period → 4.14; killed representative → 4.14(d); splitting degree and discriminant → 3.12(b); finitely many splitting fields → 4.17(a) and pinned Hermite theorem; finitely many cocycle classes per field → 4.17(b). The missing local-different and twist suppliers remain R01.

Downstream use: reduction to unbounded periods, 4 clauses: every model and eventual exclusion of period-m killed representatives → hypothesis of 4.17(d); positive period and representative with that period → 4.14(b),(d); all remaining classes killed by N! and finite → 4.17(c),(d); conclusion for every elliptic W → 4.15(b), 4.16(e). No additional finiteness assumption was silently inserted.

### Filed text and additions

All numbered sections of the filed text of board issue 42643 were compared, including the hypothesis order, constants and statuses. The family numbering is carried by the stated minor-id convention. The Cauchy–Schwarz citation keeps its filed destination, HeightsRationalPointsAndObstructions, as a planned addition; Often's filed owner is still named in 3.13(c). Neither change silently replaces a mathematical result. Availability of the filed suppliers is R01, not a weakening of the filed theorem statuses.

| Filed section of board issue 42643 | Design location | Comparison |
| --- | --- | --- |
| §1 | 1.1 | Reworded; constants unchanged |
| §2 | 2.2 | Reworded |
| §3 | 2.3 | Reworded, including comparison remark |
| §4 | 2.4 | Reworded; planned supplier addition retained |
| §5 | 2.5 | Reworded; density cited |
| §6 | 3.6 | Reworded; abstract owner cited |
| §7 | 3.7 | Reworded; hull cited |
| §8 | 3.8(a)–(c) | Reworded |
| §9 | 3.9 | Reworded |
| §10 | 3.10(a)–(d) | Reworded |
| §11 | 3.11 | Reworded; supplier numbering translated |
| §12 | 3.12(a)–(c) | Reworded |
| §13 | 3.13 | Reworded; remains a definition |
| §14 | 4.14 | Reworded |
| §15 | 4.15(a)–(b) | Reworded |
| §16 | 4.16(a)–(e) | Reworded; hypotheses/status retained |
| §17 | 4.17 | Reworded; hypotheses/status retained |
| §18 | Relation to the manuscript | Moved; all eight comparisons retained |

Filed text: 18 sections compared; departures: none.

## Beyond the filed text

The additions are 3.8(d), 3.10(e), 3.12(d), 4.15(c), 4.16(f)–(h); the expanded definition of Often, added examples, convention witnesses, library comparisons and explicit supplier contracts. R02 concerns the JSON form of one such addition. No later part's approximation theorem is planned again here.

### Source independence and scope

The 15 sampled passages were compared with their source declarations, and five further passages in Relation to the manuscript (items 2, 3, 4, 6 and 8) were compared with Definitions 2.2 and Proposition 2.4. Formulae and standard names are shared; no copied prose, figure, table, numerical dataset or exercise list was identified in those comparisons. The source code's declarations and proofs are not reproduced as a Lean acceptance file.

The formal library has module groupings rather than a book's table of contents. The inspected import structure forces Green before Twist before Descent: twists import Green/Base, division/splitting use twisted fields, and Descent/Bounded imports Descent/Local and Twist/Zero. The parameter layer supplies the approximation and cost scales. These mathematical dependencies explain the common grouping; the manuscript's sections on conormals, lattices and prescribed reductions are not this roadmap's layers. Source dominance alone is not a defect.

Source independence: 20 passages compared with 2 sources; no copied prose identified. OAI26lib has the largest share, 17 of 18 grouped target/comparison locator blocks. Module headings/imports of OAI26lib and the cited sections of OAI26TSF were compared; no independent source-arrangement defect was established.

Research link: The roadmap supplies the AutC torsor presentation and bounded-period reduction used in OpenAI's 2026 Sha-finiteness formal collection (OAI26lib, Descent/Local and Descent/Bounded). OAI26TSF §1.2 and Proposition 2.4 connect its motivation to descent, Selmer groups and prescribed reductions on torsors; this is a connection to the stated research programme, not certification of its final theorem.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers OAI26lib's formal collection despite its unrefereed status. The read declarations carry the filed headlines and central notions. The field is arithmetic geometry; the new comparisons meet existing canonical-height and Galois-cohomology APIs at the pins. No additional personal-mathematics provenance was established from the supplied authorship information.

### Mechanical checks

The dependency check returned:

```text
candidate: EllipticCurveTorsorPoints is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartIII (the intake inserts it when its design is accepted)
depcheck: 169 roadmaps, 957 edges, 0 problem(s)
```

There was no UPWARD or CYCLE line. The section check returned the following unresolved citations. Its output uses the eventual content-repository path for the candidate. Every row has the exact diagnostic suffix `no roadmap has that name`:

| Candidate line | Supplier | Sections reported UNRESOLVED |
| --- | --- | --- |
| 59 | AbelianTorsorPointsPartV | §1.1 |
| 95 | LocalDifferentsThroughEmbeddings | §1.1; §1.2 |
| 127 | EllipticCurveEnvironmentsPartII | §2.7; §2.8; §3.11; §4.14 |
| 127 | LocalDifferentsThroughEmbeddings | §1.1; §4.10; §4.11 |
| 153 | EllipticCurveEnvironmentsPartII | §2.8; §4.14 |
| 153 | LocalDifferentsThroughEmbeddings | §4.12 |
| 177 | EllipticCurveEnvironmentsPartII | §2.7; §4.14 |
| 177 | LocalDifferentsThroughEmbeddings | §2.3; §4.10 |
| 208 | AmbientAbelianVarietiesPartV | §1.2 |
| 208 | LocalDifferentsThroughEmbeddings | §1.1; §1.2; §2.3 |
| 235 | LocalDifferentsThroughEmbeddings | §1.2 |
| 261 | AmbientAbelianVarietiesPartV | §1.2 |
| 282 | LocalDifferentsThroughEmbeddings | §1.1; §1.2 |
| 317 | EllipticCurveEnvironmentsPartII | §2.7 |
| 317 | EllipticCurveEnvironmentsPartIII | §1.1 |
| 317 | LocalDifferentsThroughEmbeddings | §2.3; §2.4; §4.10 |
| 317 | LocalDifferentsThroughEmbeddingsPartII | §1.1; §1.3 |
| 348 | EllipticCurveEnvironmentsPartIII | §2.9 |
| 348 | LocalDifferentsThroughEmbeddings | §3.8 |
| 348 | LocalDifferentsThroughEmbeddingsPartII | §1.1; §1.2; §1.3 |
| 378 | LocalDifferentsThroughEmbeddings | §3.8 |
| 378 | LocalDifferentsThroughEmbeddingsPartII | §1.1; §1.3 |
| 406 | EllipticCurveEnvironmentsPartII | §2.7 |
| 406 | LocalDifferentsThroughEmbeddings | §1.2; §2.3; §2.4 |
| 444 | AmbientAbelianVarietiesPartV | §1.2 |
| 472 | EllipticCurveEnvironmentsPartII | §3.13 |
| 472 | EllipticCurveEnvironmentsPartIII | §3.10; §3.11; §3.13; §4.17 |
| 472 | LocalDifferentsThroughEmbeddings | §3.5; §4.12 |
| 514 | LocalDifferentsThroughEmbeddings | §1.1; §1.2; §2.3 |
| 540 | LocalDifferentsThroughEmbeddings | §1.2 |

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EllipticCurveEnvironments (#9292 at 597216f)
sections: 56 finding(s) against feeef11a0d72 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

There were 56 UNRESOLVED lines and no CYCLE, HELD, NO-NEEDS or UNSECTIONED lines. The counts by supplier are 28, 11, 7, 6, 3 and 1 for LocalDifferentsThroughEmbeddings, EllipticCurveEnvironmentsPartII, LocalDifferentsThroughEmbeddingsPartII, EllipticCurveEnvironmentsPartIII, AmbientAbelianVarietiesPartV and AbelianTorsorPointsPartV respectively. These are the concrete unavailable contracts in R01, not 56 separate referee findings.

## Not verifiable

- The precise current statements and compatibility of the six supplier READMEs in R01 cannot be checked: no such README head is supplied or available through the roadmap service. Their filed targets do not establish those contracts or their merge order. In particular, the claimed unconditional supplier proof of the local-different class is not certified by this review.
- Suggested.lean and its module docstring do not exist at this design stage. Elaboration, one-tactic probes and elaborated binder checks are not available in this lane.
- The 29 external formal-library files were read as text. Their transitive dependencies and kernel compilation were not rebuilt; no assertion of independently certified formal proofs is made.
- No cited source text remained inaccessible after fetching with the author-page classification. No reference request remains pending.
- Automatic checks set aside as false positives: none. The planned Cauchy–Schwarz section was assessed under the design-stage addition rule and was not an unresolved-section diagnostic.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "6e37565b3cacbcdd391a9de1be84421a01ef7de8", "job": "REV-DESIGN-EllipticCurveTorsorPoints", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-3"} -->
