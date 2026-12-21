<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40878#issuecomment-7909010001 -->
Review (codex) of 8623a90

Verdict: needs_changes

**Source independence:** 20 passages compared with 5 sources; no copied expressive wording or reused material found. Largest share OAI26lib, 35 of 50 source mentions in target locator paragraphs. Its module families and the OAI26TCD contents were compared: independent scope and grouping, with the principal order forced by dependencies.

**Research link:** OpenAI (2026), OAI26TCD §§3–7 and OAI26lib's uniform-rank-gap development, connects twisted bundles, Frobenius and opposite-charge tensor products to a proposed proof of the Tate conjecture for divisors. This roadmap supplies regularity, the rank-one threshold and comparison machinery. This connection rests on the sources; the manuscript's main theorem is not a target here.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the non-refereed OpenAI formal development carrying these objects and estimates, meeting the published-mathematics and importance/fit tests for them. The subject is algebraic geometry; the source carries the bridge, bounds, threshold and alphabets. Native schemes, bundles, cohomology and Frobenius provide contact with the pins.

1. **F01** (P2) The definition of a tilt on an arbitrary flag uses marked points supplied only by a panel.

   An implementer cannot state the general-flag tilt condition from the data supplied. In packages/RankGapsOnThickCrosses/design/README.md, §1.3, lines 723–729, a tilt is defined “on a flag” and must fix “every marked point”. But §1.1, lines 651–656, supplies line bundles, sections and marking sections m_{b,i}, not points of X. The points p_β are introduced only for a panel in §1.2, line 697, using its split sections over Spec k. A general flag has neither this base morphism nor its degree and splitting sections. The generality is intentional: §1.3's point Checks and §1.4(i), lines 797–801, use flags that need not be panels. The plan repeats the unrestricted definition in target 1.3. The cited formal source does not resolve it: OAI26lib, SurfaceFlags/Board.lean, lines 35–48, defines Tilt with a panel parameter and fixes the panel's indexed points.

   For a concrete distinction, take X = A¹ over F₃, H_x = H = O, x = 0, y = 1, w = 0 and every marking section zero. Translation T(t) = t + 1, scale 1, and identity line-bundle isomorphisms satisfy all the displayed power equations: 0 = 0, 1 = 1, 0 = 0, 1 = 1. T is finite flat, surjective and radicial, of rank 1 = 1². With no distinguished points it meets these conditions; with the additional distinguished point 0 it fails the fixing condition, since T(0) = 1. The flag data do not choose between these objects. The smallest repair is to qualify the bullet: “For a panel, additionally require T(p_β) = p_β for every β ∈ Mark_d; a tilt on a general flag has the displayed section and morphism conditions.” Make the same qualification in plan.json. This keeps the panel definition, the general Frobenius assertion and the repaired point Checks: translation is then a general-flag tilt, while a panel tilt still fixes its specified points.

**Summary.** The previous uniqueness finding is repaired. One definition gap remains: tilts on arbitrary flags are required to fix marked points, although only panels supply those points. The fifteen sampled targets have readable source evidence and both dependency checks pass. There is one small correction and no format notes.

## C01 — The minor criterion used in the threshold route belongs to pinned Tau Ceti.

The parenthesis in §5.1's route, packages/RankGapsOnThickCrosses/design/README.md, line 1583, attributes the field rank/minor criterion to Mathlib, but the available declaration is Matrix.rank_le_iff_forall_det_submatrix_eq_zero in TauCeti/LinearAlgebra/Matrix/Rank.lean, line 330. It states the general criterion for finite row and column types; p = 1 gives exactly the criterion used here. For example, the matrix with rows (2,4) and (3,6) has determinant 0 and rank 1, whereas the identity matrix has determinant 1 and rank 2. Name that Tau Ceti declaration and its file in the route and supplier contract, and include it in the needs attribution. The mathematics and the available proof input are unchanged.

## Verified sound

The review read the 38 numbered targets, their proof routes, Checks and needs, the plan's eight layers and 56 tests, and all five source entries. The previous finding was checked first; the repaired sentences and new Check were recomputed, and the general-flag/panel distinction was searched throughout §§1.1–1.4. Unchanged, unsampled material uses the previous round's computed adversarial rows, after checking that the hypotheses and statements remain the same. No earlier unsupported summary was used as mathematical evidence. All fifteen targets in this round's sample were checked afresh. There are no maintainer notes or supplier additions.

The general scope is preserved: integral direct images, non-Gorenstein finite flat duality, imperfect-field controls, fixed-rank twisted descent and separately quantified uniform bounds. No algorithm, route-specific prime restriction, copied expressive passage, sorry'd data, set_option, or second plan of a roadmap on main was found. Proposed continuations are described as proposed, not consumed as suppliers. The author README and plan were not edited.

### Previous finding and the repair

| Previous finding | Status | Repaired passage and verification |
|---|---|---|
| F01, uniqueness of tilt data | repaired | §1.3, lines 756–759: “If also x ≠ 0, φ_x is determined as well ... so the tilt data on T, when they exist, are unique.” The passage retains the panel case. Lines 775–780 add the negative control: multipliers 1 and 2 over F₃ both send x = 0 to 0, but at x = 1 the equation c·1 = 1 forces c = 1. Both isomorphisms agree on the dense nonvanishing locus when x ≠ 0, hence everywhere on integral X. |

No repair was marked not actionable. The plan's corresponding statement and Check agree with this repair. The additional qualification in R01 concerns which points are part of the general object, not uniqueness of the line-bundle isomorphisms. The repeated-pattern pass also reconfirmed the characteristic-three equation, rank r² on the thickening versus rank r on the reduced curve, the locally noetherian contractivity criterion and the distinction between the coordinate flag and a panel.

### Sources: the seeded sample

No current locator is labelled unverified. OAI26lib paths below are relative to lean/OAI/AlgebraicGeometry/FunctionFieldBSD at revision 25d68c071b4859f800ddbe07a3d51f37830104d2. The manuscript is the December 19 edition recorded in the manifest. Printed pages were read from the text, not inferred from extraction page numbers. Additional formal-source files were obtained through the sources service under the existing OAI26lib key; no second key or missing-reference request was needed.

| Sampled target | Text opened | Result |
|---|---|---|
| 0.3 Godement cochains on the small étale site | StacksEtale tags 03PO, 04FM, 03PU, 040S, 04HX, 03QC and 03QU; extraction lines 1576–1580, 1667–1683, 1741–1765, 2065–2071, 3802–3804 and 4229–4234 | These supply geometric points, conservative stalks, strict henselian local rings, Leray and field comparison. The strict functorial cochain model is explicitly constructed here, not attributed wholesale to these tags. The algebraically closed family is distinguished from the separably closed native point family. |
| 0.4 Uniform regularity for an ample line bundle | OAI26lib CoherentSheaves/BoundExists.lean, lines 19–42; BoundTensor.lean, 18–35; BoundPull.lean, 21–25; BoundPush.lean, 106–114; IterBound.lean, 22–43; NilBound.lean, 67–74; Nit05 Lemma 2.1(b), printed p. 10, lines 403–409 | Tensor, pullback and pushforward constants have the stated uniformity; the iterate error is 2C, independent of the number of iterations. The comparison with CM regularity has the correct shift. The general ample-line formulation is distinguished from projective-space regularity. |
| 0.7 The diagonal of a universally injective morphism | OAI26lib Gerbes/ClassSlab.lean, lines 35–45 and 65–79; native diagonal criterion below | The source uses a finite-flat radicial map. The design derives its separated locally-finite-type extension by a closed surjective diagonal with locally finitely generated nil ideal. Noetherianity remains in the assertion of one global nilpotence exponent. |
| 0.9 Top cohomology, Euler characteristics under injections, subframes | OAI26lib CoherentSheaves/SubframeEuler.lean, lines 30–71, and CutEuler.lean | The source's projective vector-bundle result is narrower. The proper coherent formulation here is derived through the exact sequence and dimension vanishing. Top-cohomology surjectivity and the curve Euler inequality have the correct directions; the dimension-zero case is not inferred from a positive-dimensional source theorem. |
| 1.1 Flags | OAI26lib SurfaceFlags/Basic.lean, lines 44–57; Spec.lean, lines 26–47 | Intrinsic bundles and sections replace the source's normalized stalk presentation. The no-common-zero and thickening generation conditions agree. Marking sections do not by themselves define marked points; see R01. |
| 1.2 Flags over a base, split flags and panels | OAI26lib SurfaceFlags/Spec.lean, lines 53–84; Point.lean, lines 31–79; OAI26TCD Definition 3.5, printed p. 19, lines 1000–1008 | Degree ≥ 2, flatness, the rank-d map to P¹, split sections, ampleness and integrality are retained. The manuscript's two-curve configuration is labelled a counterpart, not substituted for the formal panel. |
| 2.2 Twisted lines, curvature and gerbes | OAI26lib Gerbes/Gerb.lean, lines 33–38 and 55–77; GenericLine.lean, lines 21–36 | Curvature uses the inverse of the alternating boundary, with the displayed coface order. Generic lines and dominant pullback have the stated domains. The sign is also checked numerically below. |
| 2.5 Direct images of classes | OAI26lib Gerbes/ClassDirect.lean, lines 28–39; ClassPush.lean, lines 58–110 | The finite-flat constant-rank condition and nonempty target match. Charge, composition, projection, base change and rank multiplication agree, including degree zero. |
| 2.6 Bounds, readiness and subframes | OAI26lib Gerbes/ClassMeasures.lean, lines 23–31; ClassFrame.lean, lines 23–31 and 38–69 | Bound tests the bundle and its dual; readiness tests generation of the dual twist. Monotonicity correctly assumes the polarizing line is globally generated. |
| 3.2 Trades | OAI26lib Gerbes/ClassTrade.lean, lines 26–34 and 45–79; ClassSlab.lean, lines 35–79; OAI26TCD Lemma 5.3, printed pp. 26–27, lines 1359–1405 | Both compared neutral classes N₁ and N₂ live on P and have the same restriction along its nilpotent diagonal. Projection and filtration give the stated bonus. The manuscript's narrower construction is identified as a counterpart. |
| 4.1 The regularisation condition | OAI26lib UniformRankGap/Approx.lean, Approx, lines 325–336, with Batch and finite_pool | The finite-range alphabet precedes the choice of exponent; that exponent precedes every thickness and row family. Shore bounds and bounds on balanced looms are distinct requirements. |
| 5.1 The rank-one threshold | OAI26lib BrauerRestriction/RankOne.lean, lines 34–58; RankOneProof.lean, lines 49–80; OAI26TCD Lemma 5.5, printed p. 28, lines 1442–1455 | The formal source carries the general threshold. Dimensions, Cohen–Macaulayness, nonzerodivisor, opposite charges and equality of matrix products on the same product index set are retained. The manuscript's Brauer-order obstruction is a counterpart. The only minor attribution issue is C01. |
| 5.2 The barrier | OAI26lib UniformRankGap/Barrier.lean, lines 37–62 and 80–94 | The eventual threshold is chosen before the charge and pair of classes. The no-generic-line hypothesis is indispensable. The conclusion is an eventual tail of vanishing for one factor, not a thickness-dependent choice of factor. |
| 6.2 Split evaluation and the supply | OAI26lib UniformRankGap/EvalEventual.lean, lines 122–128; EvalComplete.lean, lines 29–32; Supply.lean, lines 125–139 | Algebraic closedness, properness, integrality and contraction are retained where used. The constants u,m,b,ρ precede the varying sufficiently large synchronized tilt and the thicknesses. Split evaluation and evaluation-completeness are not conflated. |
| 6.3 Shadows and the vacuum | OAI26lib UniformRankGap/Shadow.lean, lines 25–27; ThickenedCross/GapData.lean, lines 35–63; EvaluationRecovery/Eval.lean, lines 32–70; Vacuum.lean, lines 35–39 and 105–125; ShadowVac.lean, lines 35–40 | Normalized quantities have an explicit zero-rank value; positivity is retained for vacuum conclusions. The H¹ detection used in the proof is supplied by §0.11. Quantifiers choosing constants before the varying reservoir agree. |

The four headline checks additionally opened Gerbes/AbsClass.lean, especially lines 29–38 and 81–108, for §2.7, and UniformRankGap/Approx.lean's eventual_approx for §4.2. LIE08 Definitions 2.2.1.6 and 3.1.1.1, Remark 3.1.1.2 and Lemma 3.1.1.12, printed pp. 5–8, support the weight and fixed-rank descent comparison. Its generic period/index sentence is separately recorded under Source issues; it is not used by the design.

### Adversarial computations

These rows cover the sample, all four headlines and the passage in R01. Computed examples test conventions and hypotheses; the source and supplier checks above supply evidence for the general statements. For unchanged targets outside this table, the previous round's computed rows remain applicable, including non-Gorenstein duality, imperfect-field Frobenius rank, inverse transpose, zero-index classes, infinite-field frame selection and thickness-normalized Euler formulas.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 0.3 Godement resolution and conservativity | One-point site with identity stalk functor; omit a curve's closed point | Augmented differentials id,0,id,0 give H⁰ = k and Hⁱ = 0 for i > 0. The omitted-point skyscraper has nonzero stalk Z but all retained stalks 0 | Resolution convention and conservative-family requirement have content | none |
| 0.4 bound convention | O(−1) on P¹ | At bound 0, h¹(O(−1)) = 0; at bound −1, h¹(O(−2)) = 1. CM regularity is 1 | Correct offset and strict inequality | none |
| 0.4 uniform iterate estimate | q = 2, C = 3, initial parameter d = −5, two pushes | Successive permissible upper bounds −20, −4, 1; last equals d + 2C = 1. First recurrence bound −7 ≤ −4; second ≤ 1 | The looser invariant bound works with negative parameters and does not accumulate linearly | none |
| 0.7 diagonal | Frobenius on A¹ in characteristic 2; split degree-two cover | Frobenius diagonal ideal (u−t) is nonzero and has square 0. Split cover diagonal has 2 points, product 4 | Radicial condition distinguishes a thickening from a mere closed immersion | none |
| 0.9 top cohomology and Euler order | O(−2) → O on P¹; rank-zero subframe | h¹ values 1 ≥ 0; Euler values −1 ≤ 1. Zero subframe gives dimension and Euler contribution 0 | Inequality directions and zero boundary agree | none |
| 1.1 flag and thickness zero | Coordinate triple versus (x,y,y) on P² | Coordinate common-zero set empty; second contains [0:0:1]. D₀ = V(1) = empty | Definition distinguishes the wrong triple and the zero thickening | none |
| 1.2 panel degree | Linear and quadratic divisors on P² | Degree of O(a) on a degree-a divisor is a²: 1 and 4. A split conic example has 2·4 = 8 marked points | Linear flag is not a panel | none |
| 1.3 repaired uniqueness | Point over F₃, x = 0 versus x = 1, y = 1, w = 0 | Multipliers 1 and 2 send 0 to 0; at 1 their values are 1 and 2. The required value is 1 | Added x ≠ 0 excludes the counterexample | previous F01 repaired |
| 1.3 arbitrary-flag marking | A¹ over F₃, x = 0, y = 1, w = 0, T(t) = t+1 | Four section equations give 0=0,1=1,0=0,1=1; rank 1=1²; T(0)=1≠0 | Admissibility changes when an extra distinguished point is supplied; none is part of the flag | R01 |
| 1.3 characteristic-power and thickening controls | Characteristic 3, y=w=1; characteristic-2 surface Frobenius | (y+w)²=1 while y²+w²=2 in F₃. On D₂→D₁ the basis 1,u,v,uv gives rank 4, versus rank 2 for D→D | Sum equation and thickening rank remain independent controls | none |
| 2.2 curvature sign | Three edge units 2,3,5; boundary of vertex units 2,3,5 | curv = 3/(5·2) = 3/10, not 10/3. Boundary edges (3/2,5/2,5/3) give curv = 1 | Inverse-boundary convention fixed by nonunit curvature as well as a boundary | none |
| 2.5 direct image | Split degree 2, rank 3, weight 1; empty degree-zero source | Ranks 2·3=6 and 0·3=0. Inertia scalar on either summand is ζ, not ζ² | Weight is preserved independently of rank | none |
| 2.6 readiness and bounds | O(−1) on P¹; O on an elliptic curve with L=O(P) | First bound 0; dual twist O(t+1) generated exactly for t≥−1. Second ready at 0, but h⁰(O(P))=1 and its section vanishes at P | Global generation of L is necessary for readiness monotonicity | none |
| 2.7 bridge sign and constant rank | μ₃ with a chosen primitive root; disconnected two-component base | Inverted band sends positive Kummer class 1 to −1=2 mod 3 and character ζ to ζ². Ranks (r,r) are constant; (1,2) are not | Sign convention and fixed-rank restriction agree with suppliers | none |
| 3.2 nilpotent-diagonal trade | Cubic Frobenius on A¹ in characteristic 3, fiber over 0 | Fiber ring k[t]/t³ has basis 1,t,t²; both neutral trivial classes have Euler value 3, their diagonal restrictions value 1; rank bonus 3 | Both classes are on the same scheme and filtration produces the bonus | none |
| 4.1 empty tensor and bounds | Empty row on a conic panel, D≅P¹ and H restricted to D = O(4) | Empty tensor has rank 1 and weight 0, not rank 0. Unit on D has bound 0; proposed bound −1 would require h¹(O(−4))=3 to be 0 | The regularisation condition is not tautological, even for the unit row | none |
| 4.2 eventual regular alphabets | q=2, fixed x=3, c=0 | 1+12·12²=1729>1728=12³; 1+12·13²=2029≤2197=13³ | Quadratic compression cost is eventually absorbed; threshold precedes alphabet | none |
| 5.1 rank-one factorization | Matrix rows (2,4),(3,6) over Q; identity matrix | First determinant 0 and rank 1, equal to column (1,3/2) times row (2,4); identity determinant 1 and rank 2 | Unit-entry factorization and minor criterion distinguish rank two | C01 attribution only |
| 5.1 dimension and tensor survival | Curve P¹; k[ε]/ε⁵ | h¹(O(−d))=d−1 for d≥2, so the extension-vanishing input fails in dimension 1. Orders 2+2 give ε⁴≠0; orders 3+2 give ε⁵=0 | Dimension and leading-order bound are necessary in the route | none |
| 5.2 barrier | Neutral charge, both unit bundles on every conic thickening in P² | Both h⁰ are 1 at every thickness, product 1; charge 1 has generic line 1 | No-generic-line hypothesis excludes a false barrier | none |
| 6.2 split evaluation | O(1) on P¹ over an algebraically closed field of characteristic 2; Frobenius push | Before pushing, evaluation k²→k has kernel dimension 1. F_*O(1)≅O² has evaluation rank 2 and a splitting | Split evaluation is a substantive eventual conclusion | none |
| 6.2 field hypothesis | P¹ over F_(p²), viewed over F_p | Nonzero vector (ω^(p^n),−1) evaluates to ω^(p^(2n))−ω=0 for every n | Non-algebraically-closed base does not satisfy the asserted eventual injectivity | none |
| 6.3 normalized shadows | Rank 2, h⁰=6, χ=4; double direct sum; rank zero | h⁰/r=6/2=12/4=3; χ/r=4/2=8/4=2; rank-zero convention gives 0 | Scaling and the separately imposed positive rank are compatible | none |
| 6.3 detection input | Fourth thickening of a line in P² | Restricted H¹ dimension 3, ambient H¹ dimension 0. Three independent linear-form maps jointly have rank 3; one has rank 1 and kernel dimension 2 | §0.11 supplies detection, not a false H¹-vanishing assertion | none |

The empty-row computation tests the definition in §4.1; it is not a claim that the eventual theorem starts at n=0. Likewise the affine fiber in the trade row tests the local diagonal argument, with proper zero-dimensional fiber, not an affine instance of a theorem requiring a proper surface.

### Supplier citations and order

Every external needs citation was resolved again on main. The four named suppliers are already on main; none is imported solely from an open revision. Line numbers in the table are in TauCetiRoadmap/<supplier>/README.md. Grouped citations are expanded so each section can be checked separately.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | SchemeAndStackFoundations §0.4 | yes, 362 | yes | Quasi-coherent direct images and affine module equivalence. |
| 0.2 | SchemeAndStackFoundations §2.1 | yes, 4650 | yes | Small étale sites and sheaf operations. |
| 0.2 | SchemeAndStackFoundations §2.11 | yes, 5389; statement 5407–5414 | yes | Finite exactness and integral base change are imported. |
| 0.2 | EtaleCohomologyFoundations §F.0.4 | yes, 423; 442–453 | yes | Topological invariance, via SchemeAndStackFoundations §0.23a. |
| 0.3 | SchemeAndStackFoundations §2.1 | yes, 4650 | yes | Étale sheaf framework. |
| 0.3 | SchemeAndStackFoundations §2.5 | yes, 4827 | yes | Topological Godement comparison; the strict étale construction is additional. |
| 0.4 | SchemeAndStackFoundations §2.6 | yes, 4913 | yes | Coherent finiteness and Serre vanishing. |
| 0.4 | AlgebraicModuliForArithmeticGeometry §1.5 | yes, 551; regularity 620–630 | yes | Projective-space CM regularity, compared with the different coarse bound here. |
| 0.5 | SchemeAndStackFoundations §2.20 | yes, 6064; duality 6140–6143 | yes | Proper pure-dimensional CM Serre duality. |
| 0.6 | SchemeAndStackFoundations §2.6 | yes, 4913 | yes | Finite-dimensional coherent cohomology for Euler characteristics. |
| 0.7 | SchemeAndStackFoundations §0.23 | yes, 2046 | yes | Universal-homeomorphism criteria. |
| 0.8 | SchemeAndStackFoundations §0.29 | yes, 2458 | yes | Absolute/relative Frobenius and the native rank theorem. |
| 0.9 | SchemeAndStackFoundations §2.5 | yes, 4827 | yes | Dimension vanishing. |
| 0.9 | SchemeAndStackFoundations §3.3 | yes, 6861 | yes | Curve degree and Euler characteristic. |
| 0.10 | HeightsRationalPointsAndObstructions §2.6a | yes, 1018–1028 | yes | Weight-module carrier and finite-pushforward framework. |
| 0.10 | AlgebraicModuliForArithmeticGeometry §4.1 | yes, 1672 | yes | Gerbes. |
| 0.10 | AlgebraicModuliForArithmeticGeometry §4.2 | yes, 1746 | yes | Bands and inertia. |
| 1.4 | SchemeAndStackFoundations §0.9 | yes, 767 | yes | Descent of finitely presented data. |
| 1.4 | SchemeAndStackFoundations §0.29 | yes, 2458 | yes | Frobenius base change. |
| 2.7 | AlgebraicModuliForArithmeticGeometry §4.1 | yes, 1672 | yes | Gerbe carrier. |
| 2.7 | AlgebraicModuliForArithmeticGeometry §4.2 | yes, 1746 | yes | Banded morphisms. |
| 2.7 | AlgebraicModuliForArithmeticGeometry §4.3 | yes, 1873 | yes | Neutralizations. |
| 2.7 | AlgebraicModuliForArithmeticGeometry §4.20 | yes, 6952; conventions 6964–6972 | yes | Derived class; positive class of the root gerbe. |
| 2.7 | HeightsRationalPointsAndObstructions §2.6a | yes, 1018 | yes | Weight-a twisted modules; bridge restricts to finite constant rank. |
| 2.7 | SchemeAndStackFoundations §2.3 | yes, 4762 | yes | Torsors and their classes. |
| 2.7 | SchemeAndStackFoundations §2.15 | yes, 5597; statement 5602–5606 | yes | Every field and abelian étale sheaf; coefficients here are separable-closure units. |
| 2.8 | EtaleCohomologyFoundations §F.0.4 | yes, 423 | yes | Universal-homeomorphism invariance. |
| 6.2 | SchemeAndStackFoundations §2.6 | yes, 4913 | yes | Coherent finiteness and Serre vanishing. |
| 7.2 | SchemeAndStackFoundations §2.5 | yes, 4827 | yes | Top-degree vanishing. |

Natural-home references also resolve, including AlgebraicModuliForArithmeticGeometry §1.5 in §§0.5 and 0.11. General prerequisites retained here identify how their generality differs from the supplier's existing statement. No supplier addition, gap token or “must provide” contract is introduced. There is no upward or cyclic citation.

Dependency check output:

    candidate: RankGapsOnThickCrosses is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
    depcheck: 62 roadmaps, 222 edges, 0 problem(s)

Section check output:

    sections: 0 finding(s) against 8e4da044f280 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

These structural checks do not detect the undefined general-flag marking condition in R01.

### Pinned declarations and duplication by object

The plan's pins agree with lake-manifest.json: Mathlib 9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52 and Tau Ceti f98bd9c3c208db35fc8f57a4d28b8c152fb83008. The following declarations were opened at those pins. Namespace prefixes omitted in a row are supplied by the named file.

| Declaration or object | Pinned file and line | Boundary checked |
|---|---|---|
| AlgebraicGeometry.Scheme.Hom.finrank | Mathlib/AlgebraicGeometry/Morphisms/FlatRank.lean:89 | Pointwise rank; does not itself state the general bundle-rank multiplication rule. |
| AlgebraicGeometry.Flat, IsFinite, UniversallyInjective | Mathlib/AlgebraicGeometry/Morphisms/Flat.lean:42; Finite.lean:42; UniversallyInjective.lean:48 | Flatness is local algebraic flatness; finite includes affineness; universally injective does not include surjectivity. |
| universallyInjective_eq_diagonal | Mathlib/AlgebraicGeometry/Morphisms/UniversallyInjective.lean:60 | Surjective-diagonal criterion used in §0.7. |
| Scheme.pointSmallEtale | Mathlib/AlgebraicGeometry/Sites/EtalePoint.lean:64 | Separably closed suffices for a site point, not for the same-field lift formula. |
| Point.skyscraperSheafAdjunction | Mathlib/CategoryTheory/Sites/Point/Skyscraper.lean:222 | Stalk/skyscraper adjunction. |
| HasEnoughPoints | Mathlib/CategoryTheory/Sites/Point/Conservative.lean:259 | Small conservative family; not the design's strictly functorial cochain rings. |
| CategoryTheory.Sheaf.H | Mathlib/CategoryTheory/Sites/SheafCohomology/Basic.lean:60 | Ext from constant ℤ, natural-number degrees. |
| Matrix.rank, Matrix.kronecker | Mathlib/LinearAlgebra/Matrix/Rank.lean:132; Kronecker.lean:273 | Cardinal rank converted to ℕ; matrix product indices are explicit. |
| cohomologyPushforwardIsoOfIsAffineHom; eulerCharBelow_pushforward_of_isAffineHom | TauCeti/AlgebraicGeometry/Cohomology/PushforwardAcyclic/Affine.lean:41,113 | Affine quasi-coherent comparison; Euler version retains the field/base compatibility. |
| pushforwardTensorPullbackIso | TauCeti/AlgebraicGeometry/VectorBundle/ProjectionFormula.lean:187 | Finite locally free target factor; imported. |
| isIso_pushforwardBaseChange_app_of_isAffineHom | TauCeti/AlgebraicGeometry/Modules/Quasicoherent/Pushforward/BaseChange.lean:147 | Arbitrary affine quasi-coherent base change. |
| isFiniteLocallyFree_pushforward; rank_pushforward_unit_apply | TauCeti/AlgebraicGeometry/VectorBundle/Pushforward.lean:236,517 | Finite, flat, locally finitely presented; rank of the pushed unit. |
| TauCeti.IsStrictlyHenselianLocalRing | TauCeti/RingTheory/Henselian/Strict.lean:99 | Henselian local ring and separably closed residue field. |
| CategoryTheory.NatTrans.resolution; quasiIso_toResolution_app | TauCeti/CategoryTheory/Abelian/FunctorialResolution.lean:128,225 | Mono-unit hypothesis is present. |
| Scheme.GeometricPoint.ofPoint | TauCeti/AlgebraicGeometry/Sites/Etale/GeometricPoint.lean:199 | Residue-field separable closure, as used in the comparison model. |
| LineBundleClass.IsAmple | TauCeti/AlgebraicGeometry/LineBundle/Ample.lean:140 | Compactness and affine nonvanishing loci for positive powers; generation of L itself is not included. |
| InvertibleSheaf.eventually_subsingleton_cohomology_tensor_tensorPow_of_isAmple | TauCeti/AlgebraicGeometry/Cohomology/Ample.lean:75 | Proper noetherian coherent Serre vanishing. |
| subsingleton_cohomology_of_isAffineOpen_of_card_le | TauCeti/AlgebraicGeometry/Cohomology/FiniteCover.lean:100 | Finite affine cover and affine diagonal. |
| IdealSheafData.shortExact_mulSequence | TauCeti/AlgebraicGeometry/IdealSheaf/MulSequence.lean:213 | Native ideal-product sequence. |
| FiniteLocallyFreeSheaf.eulerCharBelow_pullback_subschemeι_mul | TauCeti/AlgebraicGeometry/EffectiveCartierDivisor/Cohomology.lean:131 | Formula for an ambient bundle; §0.6 also handles bundles living only on the thickening. |
| TauCeti.AlgebraicGeometry.InvertibleSheaf | TauCeti/AlgebraicGeometry/LineBundle/Basic.lean:170 | Full subcategory on the invertibility predicate. |
| Scheme.Modules.Cohomology | TauCeti/AlgebraicGeometry/Cohomology/Basic.lean:73 | Zariski cohomology after forgetting module structure. |
| finrank_relativeFrobenius_of_smoothOfRelativeDimension | TauCeti/AlgebraicGeometry/Frobenius/Smooth.lean:95 | Relative rank p^n; absolute rank needs the perfect-base identification. |
| isUniversalHomeomorphism_frobenius | TauCeti/AlgebraicGeometry/Frobenius/UniversalHomeomorphism.lean:122 | Native absolute Frobenius theorem. |
| TauCeti.brauerCohomologyEquiv | TauCeti/Algebra/CrossedProduct/Comparison.lean:274 | Additive Brauer group of any field is isomorphic to continuous H² with separable-closure unit coefficients. The repaired bridge uses the inverse direction after étale–Galois comparison. |
| Matrix.rank_le_iff_forall_det_submatrix_eq_zero | TauCeti/LinearAlgebra/Matrix/Rank.lean:330 | Finite row and column types over a field; p = 1 gives the minor criterion misattributed in C01. |

Object searches covered the pins, main, the available open heads and the board-package inventory, using Godement cochains, uniform regularity, finite pushforward, subframes, cochain gerbes, radicial trades, evaluation-completeness and regular alphabets, not only proposed declaration names. The broad Godement matches in automorphic analysis concern Godement–Jacquet, and K-theoretic and derived-sheaf occurrences do not own this strict étale-ring model. The projective-space CM and family-regularity results in AlgebraicModuliForArithmeticGeometry §1.5 are imported; they do not supply the uniform q-rescaled ample-line push/pull package. The existing topological Godement model is likewise imported rather than rebuilt.

The finite-projective tensor–Hom derivation in §0.1 includes non-noetherian bases and non-Gorenstein finite algebras; the supplier's derived dualizing formalism is not a duplicate statement. Native pushforward projection and base-change isomorphisms are cited. Native Cartier Euler formulas for bundles extending from the ambient scheme do not subsume the nilpotent-filtration statement for a bundle given only on the thickening. Weight modules and banded-gerbe classification have separate existing owners; this roadmap's fixed-rank cochain comparison uses them.

The current board inventory has no competing package entry. RankGapsOnThickCrosses is absent from main, so there is no second copy and no main-roadmap layer removed by this design. The closest open SchemeAndStackFoundations revisions preserve the cited section subjects, including §2.15. No cited ID is dropped without a surviving reference, no ID used here exists only in an open revision, and no competing head edits this roadmap. Scope paragraphs were read for all roadmaps in the supplied closest-roadmap lists; the results/heading list adds no further roadmap.

Overlap check: read SchemeAndStackFoundations (main and open revisions #2450, #4629, #5447, #6898, #7182), PurityForFlatCohomology and StackPointsAndResidualGerbes; shared scheme Frobenius, coherent cohomology, duality and topological Godement foundations belong to SchemeAndStackFoundations or its pinned library providers and are imported here. PurityForFlatCohomology owns supported and punctured-spectrum flat purity, with no shared target here. StackPointsAndResidualGerbes owns residual gerbes and point-stack geometry, with no shared construction here. Banded-gerbe classification belongs to AlgebraicModuliForArithmeticGeometry, weight modules to HeightsRationalPointsAndObstructions, and field Brauer comparison to pinned Tau Ceti.

### Headlines, downstream use and the Lean boundary

The overview names four headlines: the cochain/twisted-module bridge (§2.7), uniform regularity (§0.4), the rank-one threshold (§5.1), and eventual regular alphabets (§4.2). Their detailed clauses occur in those sections. The actual rank-gap theorem is assigned to a proposed continuation; this design does not claim it as an end theorem.

There is no Suggested.lean at this design stage. Thus there are no sorried theorems to probe, binder outputs to compare, or package imports and module docstring to inspect. Elaboration: not available (this lane does not elaborate). No package-build acceptance is claimed. Native schemes, invertible sheaves and module cohomology exist for the regularity headline. The charged-cochain, board and batch carriers in the other headlines are constructions of this roadmap; a package must either state a headline on available carriers or explain its missing carrier, without a scalar or free-predicate stand-in. The design introduces no such stand-in. Its proposed names are not claims of existing Lean declarations.

The downstream-use check takes the bridge, threshold and alphabet theorem from the overview and the plan's proposed consumers; the regularity headline is checked above as their shared input.

Downstream use: bridge, 8 clauses: noetherian X and invertible n → §2.7; Godement cocycle with g^n=1 → §§0.3, 2.1–2.2; banded gerbe and derived class → §2.7(i), AlgebraicModuliForArithmeticGeometry §§4.1–4.3 and 4.20; weight action → §2.7(ii), HeightsRationalPointsAndObstructions §2.6a; finite constant rank and fixed-rank descent → §§2.3 and 2.7(ii); tensor/dual/push compatibility → §§0.10, 2.3 and 2.5; generic curvature iff zero étale class → §§0.3, 2.2 and 2.7(iii); field Brauer identification → SchemeAndStackFoundations §2.15 and TauCeti.brauerCohomologyEquiv.

Downstream use: rank-one threshold, 8 clauses: integral proper CM X and ample line → §5.1; integral CM effective divisor and dimensions ≥2 and ≥1 → §§0.6 and 5.1; opposite charges → §2.3; bound of neutral product → §§0.4 and 2.6; neutral factors with the same matrix product indices on dD → §§2.3 and 5.1; bounded restrictions and nonzero sections → §§2.6 and 5.1; C chosen before bundles with d≥2b+C → §5.1 using §§0.4–0.6; generic line conclusion → §2.2 and §5.1's extension, minors and factorization argument, with the pinned criterion identified in C01.

Downstream use: regular alphabets, 8 clauses: perfect positive-characteristic board → §§1.2–1.4 (marked points exist on a panel; R01 concerns the general-flag extension); arbitrary level → §2.8; finite-range alphabet of charges g^z → §4.1; exponent chosen after alphabet but before thickness and rows → §4.1; pushed bundles on D_h → §§0.8 and 2.5; transported level preserving badness → §2.8(ii); row classes and batch with shore and balanced ambient bounds → §§2.9, 3.1–3.3 and 4.1; eventual n³−c with threshold depending only on the board and c → §4.2.

### Source independence and scope

Wording comparisons covered the fifteen sampled targets and five additional passages: the finite-duality route in §0.1, tilt definition in §1.3, cochain-ring description in §2.1, twisted-module bridge in §2.7 and regular-alphabet argument in §4.2. All five recorded sources were used. Common formulas, technical terms and forced hypotheses do not amount to reproduced expression; no copied expressive sentence, proof plan, table or example list was found. There is no external Lean declaration reproduced in Suggested.lean.

The 38 target locator paragraphs contain 50 source mentions: OAI26lib 35, OAI26TCD 10, StacksEtale 2, LIE08 2 and Nit05 1. OAI26lib's module families, and the manuscript's contents at OAI26TCD lines 324–342, were compared with the layers. The manuscript progresses through matrix rank tests, two-curve crosses, root-stack source estimates, Frobenius graphs, a geometric construction and BSD; this roadmap does not reproduce that scope or arrangement. The dependency chains §§0.4 → 0.5 → 5.1, §§1.3 → 2.8 → 2.9 → 4.1 and §§6.1 → 6.2 → 6.3 → 7.1 explain the principal order here.

The texts were read from legal cached Stacks, arXiv and author-repository copies. LIE08 and Nit05 are cited in the preprint versions actually read. The OpenAI formal collection carries the central cochain, flag and board notions and the bridge, regularity, threshold and alphabet results. Its non-refereed status is covered by the express maintainers' decision; it is not silently treated as a refereed publication. The field is algebraic geometry, and native schemes, bundles, cohomology and Frobenius put the starting layer in contact with the pins.

Source independence: 20 passages compared with 5 sources; no copied expressive wording or reused material found. Largest share OAI26lib, 35 of 50 source mentions in target locator paragraphs. Its module families and the OAI26TCD contents were compared: independent scope and grouping, with the principal order forced by dependencies.

Research link: OpenAI (2026), OAI26TCD §§3–7 and OAI26lib's uniform-rank-gap development, connects twisted bundles, Frobenius and opposite-charge tensor products to a proposed proof of the Tate conjecture for divisors. This roadmap supplies regularity, the rank-one threshold and comparison machinery. This connection rests on the sources; the manuscript's main theorem is not a target here.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the non-refereed OpenAI formal development carrying these objects and estimates, meeting the published-mathematics and importance/fit tests for them. The subject is algebraic geometry; the source carries the bridge, bounds, threshold and alphabets. Native schemes, bundles, cohomology and Frobenius provide contact with the pins.

## Not verifiable

- Lean elaboration, the one-tactic probe and binder comparison: not available (this lane does not elaborate); there is no design-stage Suggested.lean.
- The external OpenAI formal development was read as text at the recorded revision, not rebuilt. This report does not certify its entire build.
- LIE08 was read in arXiv v4 and Nit05 in arXiv v1. Published-version numbering was not independently checked; the manifest discloses the versions used.
- The roadmap author's identity was not supplied, so comparison of that identity with the source authors was not possible. The central OpenAI source is covered by the maintainers' explicit decision.

No sampled source was unavailable for lack of a legal text. No automatic check was set aside as a false positive. The citation resolver did not inspect the Lake pins; the pinned declarations listed above were instead opened directly.

## Source issues

- **Error** in LIE08 at the paragraph after Definition 2.2.2.3, printed p. 5 (lines 212–214): the source says generic period n on a regular scheme determines division-algebra degree n; it should be generic period n, while the index can be larger; affects nothing.

This inherited source issue was rechecked. Over C((s))((t))((u))((v)), the tensor product of the quaternion algebras (s,t) and (u,v) has 16 valuation-distinguished basis elements and is division, hence degree 4, while its nonzero Brauer class has order 2. The design does not use period=index in this generality.

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "8623a909a6e9261c1060b2a15331a80c81990d50", "job": "REV-DESIGN-RankGapsOnThickCrosses~5", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
