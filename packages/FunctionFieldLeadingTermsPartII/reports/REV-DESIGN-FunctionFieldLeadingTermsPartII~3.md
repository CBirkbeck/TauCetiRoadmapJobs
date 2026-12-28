<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48262#issuecomment-8144479203 -->
Review (codex) of d817cff

Verdict: needs_changes

**Source independence:** 23 passages compared with 3 sources—the fifteen sampled sections, six further sections, provenance and the localization addition; no copied prose, table or figure found. Largest share OAI26lib: 23 of 25 target/provenance/addition attribution blocks, excluding bibliography and supplier references. Its module organization and imports were compared; Heights is split across Layers 1–2 and SelmerComplexes across Layers 1–3. Dependencies 2.8 on 1.3/1.5, 3.12 on 2.8/2.24, and 4.17 on 4.14/4.16 force the relevant order; the grouping is independent of a chapter sequence.

**Research link:** The README's arithmetic and depth packages serve function-field Birch–Swinnerton-Dyer and the Tate conjecture for divisors. OpenAI (2026), OAI26TCD §13, connects heights, cohomology and formal-group calculations to the leading term; Milne (2006), Arithmetic Duality Theorems III §9, provides the classical localization background.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal development carrying the packages. The field is arithmetic geometry; the opened source declarations and assembly terms identify the BSD/Tate use. Native cohomology and matrix Lang provide lower rungs. No additional unsupported central notion was found.

1. **F01** (P2) The localization addition leaves its henselian-cohomology prerequisite attached to an unqualified layer.

   An implementer scheduling the planned addition cannot recover its intended supplier edge from this `Needs` clause. In the connected Néron localization addition, `packages/FunctionFieldLeadingTermsPartII/design/README.md`, lines 1547–1548, it reads “SchemeAndStackFoundations §§0.14 and 1.15, and Layer 2 (its section on cohomology of henselian local rings with arbitrary coefficients).” A bare layer denotes the roadmap's own layer; mixing another roadmap's sections and layers requires naming that roadmap again. Neither this design's Layer 2 (heights) nor the receiving Néron roadmap's Layer 2 supplies the asserted henselian comparison. The intended result is present in pull request 8864, `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, §2.27, lines 6746–6767: cohomology over a henselian local ring is compared with the closed point using the inverse-image sheaf, for bounded-below complexes without a torsion assumption.

   Replace only “and Layer 2” here with “and SchemeAndStackFoundations Layer 2”, retaining the descriptive section title. This identifies the provider already named in the preceding route and supplier contracts, and remains valid when the addition receives its final section number. No mathematical statement or planned addition needs to be removed or written into a supplier at this design stage.

**Summary.** The previous zero-family finding is repaired, including the stronger assertion that the calibration is unique. One P2 finding remains: a mixed section/layer citation in the planned localization addition does not identify the supplier of its henselian-cohomology prerequisite. The fifteen sampled source statements and the 22 filed sections were compared; current-head verification of eight board supplier designs remains unavailable. There are no small corrections or format notes.

## Questions for the author

Can the current design texts of the eight board suppliers listed under Not verifiable be made available to the next review? The previous review records having opened them, but their current heads could not be reopened here. This is an access limitation, not a finding that their cited statements are absent.

## Verified sound

The review covered four layers, 25 numbered sections, 41 plan targets, 43 plan tests and two planned additions. I read the prior finding and repair first, then the full README and plan, all fifteen newly sampled targets, the source declarations and their enclosing hypotheses, the available supplier texts, and the filed text. Earlier computed adversarial rows were used only for unchanged material; their conclusions were compared with the present statements. The design, plan, filed text and three source-manifest entries were left unchanged.

| Previous finding | Repaired passage and independent verification | Status |
|---|---|---|
| Round 2 F01, called R01 in that report's table: the zero family still has a multiplicative extension | README 1.26, lines 458–461: “The groups of sections and of rational points of 2.6 are `0`”; “every `E` has `i_E : GM → G_E` an isomorphism”; “by (toric) its only calibration is `val_v = ord`”. The plan's `zero family` test, line 410, makes the same distinction. Exactness of `0 → GM → G_E → 0` makes `i_E` an isomorphism. Its points are not zero, and toric normalization fixes the valuation on every point. | Repaired. The computed zero-family rows below test the added uniqueness assertion too. |

The search for the repaired pattern found consistent degenerations in 2.7 and the Layer 2 Examples: the row remains GM. In 3.9 the zero *abstract package* explicitly sets its variable groups to zero; it does not assert that every geometric row extension vanishes. In the localization addition, A=0 really gives M=G=0 and every group of its localization sequence is zero. The earlier restriction repair also remains: the plan's localization detail, line 1383, says “its restriction to the classes trivial outside U is a bijection onto Sha”; the README's clause (d) retains this restriction. The earlier geometric-points clarification remains at lines 346–348, “groups of k_p-points of the unit group schemes”. Section 1.26 still supplies the family interface itself and does not acquire an upward dependency on TransferToTheTorus.

The generality is retained: arbitrary sound conditions, both ends, all positive cup moduli, every prime in the killing assertion, and every admissible slack. The prime-to-p bijectivity statement is separate from characteristic-primary killing. Conditional source instances remain beside the additional native proof routes. No computational algorithm, sorry'd data, `set_option`, machine path, copied passage, second copy of the base roadmap, or verified upward edge or cycle was found. R01 concerns the interpretation of one prerequisite, not a restriction to convenient primes or an unplanned supplier addition.

The headline results are height calibrations (2.7 and 2.24), the arithmetic package (3.9 and 3.12), and the depth package with arbitrary admissible slack (4.13, 4.21 and 4.25). There is no `Suggested.lean` at this design stage. Elaboration, the binder probe and the one-tactic padding probe are **not available (this lane does not elaborate)**. No passing Lean acceptance test is claimed. The pins supply constituent cohomology and algebra constructions, but the actual assembled family/frame/calibration/depth carriers have not been identified there; no stand-in signature was introduced or assessed as an implementation.

The adversarial table covers the samples, headlines, repaired passage and the addition touched by R01. Small models test conventions and hypotheses; they do not prove geometric existence theorems. A zero group has cardinality one.

| Statement | Instances tried | Values computed on each side | Result; change |
|---|---|---|---|
| Frobenius and fibre conventions | p=2, α³=α+1 in F₈; fibre of 0→Z[0] | φ(α)=α⁴=α²+α, and φ(α)²=α; δ(1)=−1, whereas the opposite connecting convention gives +1 | Conventions distinguished; no change. |
| 1.1 points near zero | Zero point and a nonzero constant elliptic point P | Specializations are 0 and P≠0 respectively | First qualifies; second does not. |
| 1.2 low degrees | GM with unit conditions over F₃; cT² | Local orders (2,−2); kernel of i↦(i,−i) is 0, cokernel is Z; global kernel F₃×; Pic(Gm)=0 | Low-degree sequence gives H¹=Z; no change. |
| 1.3 maps and boundary | Split extension; order-zero units inside Laurent units | Split δ=0=endPair of a global lift; inclusion of units has cokernel Z, not 0 | Local exactness matters; nonzero sign computation appears in 3.11 below. |
| 1.4 periodic coefficients | α∈F₄; coefficients generating F_(p^(2^i)) for unbounded i | First series has Frobenius period 2; the second has no finite period and does not lie in the tensor image | Periodic field is smaller than all geometric Laurent series. |
| 1.5 coinvariants and unit Lang | F₄ with α²=α+1, x=α,z=α²; Z with φ=id | φ(z)x=α·α=α²=z; on Z, Lang=0 and coinvariants=Z, so multiplication by 2 misses 1 | Returning-image and Lang hypotheses exclude the wrong model. |
| 1.5 polynomial and valuation boundaries | a=b=0; a≠0,b=0; arbitrary Laurent units | First equation has only root 0; second has a nonzero root of X^(q−1)=a; ord(z/φⁿz)=0 cannot equal ord(u)=1 | Nonzero coefficient/iterate and order-zero domain are material. |
| 1.23 étale-frame goodness | Spec F_q, constant Z and Z/2 | For Z: étale (H⁰,H¹,H²)=(Z,0,Q/Z); Weil=(Z,Z,0); fibre H²=Q. For Z/2, H⁰=H¹=Z/2 on both sides | Goodness modulo n does not assert an integral quasi-isomorphism. |
| 1.26 dual pair | Constant elliptic curve with O(0); replace Poincaré class by zero | Degree O(0)=1 gives polarization degree 1; zero class gives zero map to Pic⁰, not an isomorphism | Duality condition rejects an arbitrary biadditive class. |
| 1.26 repaired zero family | A=D=0; p=2 and p=3 | Four section/rational-point groups are 0; row points are T^Z for p=2 and {±1}×T^Z for p=3; T≠1 in both | Repair correct; no new finding. |
| 1.26 uniqueness and strips | Same family; cT^i and 1+u | Toric law fixes val on all row points; end values i and −i sum to 0=h(0,0); strip contains 1+u≠1; 2ord(T)=2≠1 | Existence, uniqueness and nonzero strips agree. |
| 2.6 rational points | E:y²=x³−x over F₃(T) | E(F₃)={O,(0,0),(1,0),(2,0)}, order 4; both torus sections and rational points have order 4 because P¹→E is constant | Two bijections agree; GM's rational T+1 is not a torus unit. |
| 2.7 and 2.24 calibrations | Constant/zero family, global frame T² | Orders 2 and −2 sum to 0=height; same orientation at both ends would give 4; Frobenius preserves each order | Normalization and four calibration laws agree. |
| 2.8 bands and lifts | Z→Z²→Z, t(a,b)=a+2b, y=(3,4) | t(y)=11; y−(11,0)=(-8,4); ker t=Z(-2,1) projects onto Z. With v=2id and t=2a+b, ker t projects onto 2Z and misses 1 | Surjectivity of the toric valuation is necessary. |
| 3.9 abstract package | Zero frame/groups; putative height 1/2 | All zero maps are exact, characters=0,z=0; no integer z equals 1/2 in Q | Integrality is a substantive clause. |
| 3.10 and planned localization, R01 | Constant E/F₃, U=Gm, pushout of z²=T through ⟨(0,0)⟩≅μ₂; also A=0 | End orders 1 and −1 are odd; both omitted local classes are nonzero of order 2, whereas Sha=0. For A=0, all localization groups=0 | Full image L_U is larger than Sha; outside-U restriction is correct. R01 changes only its supplier citation. |
| 3.11 assembler | Local order z=1,n=3 | Compact boundary trace −1/3=2/3 modulo Z; pairing using −d gives +1/3 | Negation is necessary and preserves Splits. |
| 3.12 arithmetic instance | Local tuple (T,1); global T | Orders (1,0) give 1/n; orders (1,−1) give 0; using a difference gives 2/4=1/2 on the global tuple | Height and cup signs agree. |
| 4.13 good depths | Constant E/F₃,d=1,Lie=O; zero family; j=0 | χ=1, volume=3(4/3)²=16/3; j=1,2,4 give 16,144,11664. Zero family gives volume=1 and order=1. At j=0 natural subtraction gives exponent 0 and noninteger 16/3 | Eventual qualifier excludes the false depth-zero assertion. |
| 4.14 cell indices | GM/F₃ at level 2; additive grid e=u⁻¹ with gap 1 | Unit index 6=(2/3)·9. At j=4 cell=lattice=u⁵, index 243; at j=2 cell=u² and lattice=u³, indices 9≠27 | Strict bound 3c<j excludes premature identification. |
| 4.15(a) finite cut | d=2:Z→Z,P=0,Q=Z/2 | Discarded tails Z→2Z are isomorphic; A'=0,D'=Z/2; #A'·#Q=1·2=2·1=#D'·#P | Count orientation correct. |
| 4.15(b) geometric cut | P¹_κ,O,two charts,P=κ,Q=0 | H⁰=κ,H¹=0,χ=1; q·1=q. Taking P=0 would give q=1 and fails the tail-injectivity hypothesis | Finiteness and the discarded-tail hypothesis matter. |
| 4.16 Lie Euler count | Rank-one constant Lie bundle,p=3,j=2 and 4 | 3·3³=81=9·9; 3·3⁷=6561=81·81 | Euler factor and 2j−1 window agree. |
| 4.17 deep volumes | Constant E/F₃,j=2 and 4 | Local indices 12 and 108; total 144=(16/3)·27 and 11664=(16/3)·2187 | Same normalization as 4.13 and 4.16. |
| 4.18 geometric bijectivity | Formal GM in characteristic 2 | (1+u)²=1+u² misses the linear term; [3] acts by 1 on the first congruence quotient | Prime-to-p restriction is needed; killing at p is separate. |
| 4.19 near zero and torsion-free kernel | Constant nonzero torsion point P; zero | Reductions P≠0 and 0; positive depth excludes P, and the constant-family localization kernel is 0 | Finite torsion can be excluded uniformly. |
| 4.20 all-prime killing and room | Order 8,p=2,N=3,r=3; order 4,p=3,N=12,r=5; C=c=1,N=4,m=10000,r=96 | 24 kills order 8 but 4 does not; 2916 kills order 4 and v₂(12)=2; r+N=100=√m and 100000001≤2^96 | Both prime cases and inequality directions checked. |
| 4.21 instance | Zero family; constant E/F₃,j=2 | Quotient orders 1 and 144 respectively; zero family's kernel and primary parts=0 | Finite generation is used for eventual goodness, not the separate kills clause. |
| 4.25 slack independence | Constant E/F₃,j=4,γ=0 or 1 | Both satisfy 3γ<4; both give local index 108 and product 11664 | Admissible slack does not change eventual volume. |

The hypotheses exclude q=1 and the zero ring as coefficient fields, noncommutative test groups, and a non-abelian generic fibre. The finite-quotient hypotheses in the index/counting steps exclude the infinite-index junk value of Nat.card; the cohomological finiteness and vanishing proved in 4.15 exclude the infinite-dimensional junk value of finrank. Positive depth and the explicit slack inequalities are retained. The repaired valuation is determined by its toric law because the inclusion of GM is an isomorphism in that example; it is not merely an arbitrary function satisfying the global sum identity.

All fifteen seeded source locators were readable. For OAI26lib the following paths are relative to `lean/OAI/AlgebraicGeometry/FunctionFieldBSD`, at commit 25d68c071b4859f800ddbe07a3d51f37830104d2. The declaration, enclosing binders and indicated source lines were opened; these formal modules have no printed page or numbered theorem.

| Sample | Source locator opened | Support and hypotheses checked |
|---|---|---|
| 1.1 | Heights/NearZero.lean, NearZero, lines 19–28 | Each geometric condition point, both ends, integral lift to the marked model with zero specialization. |
| 1.3 | SelmerComplexes/ConditionMap.lean, Preserves, Exact, boundary, cup_boundary, lines 41–43 and 114–177 | Exact pockets and local rows, negative boundary, goodness of the three frames and nonzero modulus. |
| 1.23 | EtaleCohomology/HS.lean, Setup, Data and HS, lines 39–79 | qcqs finite-field setup, stalk comparison, torsion comparison and mod-n goodness, either Frobenius direction. HS here is a class; the design's native proof is a separate route. |
| 1.26 | DualAbelianFamily.lean, Family, aη, dη, aη_comp, dη_comp, Pη, isDual, lines 22–49 | Dual pair, both generic fibres, two marked Néron models and cartesian arrows; uniqueness follows from the cartesian squares. |
| 2.8 | SelmerComplexes/Calibration.lean, Band, strip, lower, ses, exact, local_lifts, lines 26–84 and 98–143 | Surjective integer valuation and additivity over the subgroup, arithmetic and geometric bands, local lifts. |
| 2.24 | Heights/CalibrationSpec.lean, lines 24–48; CalibrationProof.lean, locVal through calibrate and instance, lines 105–206 | Four calibration laws and surjectivity for every extension. Source instance assumes NeronIdentity and RigidTheory; the additional native route is explicitly separate. Its height supplier could not be reopened at its current head. |
| 3.11 | SelmerComplexes/Assembler.lean, post, Low.assemble, Condition.assemble, lines 23–100 | Negative pairing, goodness, high vanishing, torsion-free kernel, three transport bijections, and ∃ integer z before ∀ positive n. |
| 4.13 | SelmerFiltrations/Package.lean, Good and Package, lines 26–43 | Natural subtraction in the exponent, prime-to-p geometric bijectivity, finite generation only in eventual goodness; kills includes p. |
| 4.14 | SelmerFiltrations/Index.lean, level_finite, Cost, levels, cell and cost_base, lines 38–61 and 94–152 | Finite-type smooth separated group, finite residue field, finite tangent basis and strict 3c<j for the cell comparison. |
| 4.15 | SelmerFiltrations/MVCut.lean, Cut/count, lines 31–42; mv_cut, lines 121–155 | Finite retained groups, isomorphism on discarded tails, two affine opens with affine intersection and a quasi-coherent sheaf. |
| 4.16 | SelmerFiltrations/Euler.lean, read_cut and lie_euler, lines 65–108 | j>0, both slack bounds, finite basis and finite tangent quotients; window width 2j−1. |
| 4.17 | SelmerFiltrations/Volume.lean, base_cost, along_ar, ar_volume and deep_volume, lines 26–78 | Source Néron input, positive depth, admissible slack, Lie Euler factor and the local point/Lie-volume factors. |
| 4.18 | SelmerFiltrations/Sound.lean, deep_sound and deep_geo_bij, lines 24–90 | Finite basis and the disk input; bijectivity specifically assumes n coprime to p. |
| 4.19 | SelmerFiltrations/Global.lean, deep_near, eventual_deep_loc, deep_torsFree, lines 26–74 | Positive admissible depths, finite basis, and finite generation for the torsion-free conclusion. |
| 4.21 | SelmerFiltrations/SelmerFiltrations.lean, public instance [Neron] : Package, lines 88–96 | Conditional source instance retained. Native route uses the available model's unconditional DVR-points clause, not its resolution-dependent quasi-projectivity clause. |

Additional source comparisons included 1.2, 1.4, 1.5, 2.6, 3.9 and 3.12. In particular LaurentSeries/Tensor.lean, lines 84–135, distinguishes the finite-coefficient periodic field from all Laurent series; SelmerComplexes/Periodic.lean, lines 23–78, supplies the coinvariant argument; Heights/Rat.lean, lines 21–58, supplies both generic-point bijections. SelmerComplexes/Package.lean, lines 24–44, and Arithmetic.lean, lines 21–27, preserve integrality and quantifier order. Proof.lean, lines 38–58, retains HeightCalibration, ShaOpen, HS, RigidTheory and Flat.Theory as source inputs. Assembly/BirchSwinnertonDyer.lean, lines 317–330 and 402–405, contains the height/arithmetic/depth assembly terms. These were read as formal text, not compiled.

MilneADT I, Proposition 3.8, printed pp. 46–47 (source lines 1767–1788), was checked for Lang/henselian reduction and component groups. II, Lemma 5.5 and (5.5.1), printed pp. 201–202 (lines 7365–7392), separates the open-curve local image from the outside-U kernel and compares henselian fields with completions. III, Proposition 9.2 and proof, printed pp. 295–296 (lines 10583–10625), gives the full-curve connected-model sequence. The design derives its general open-curve addition by the component sequence; it does not attribute that whole statement verbatim to Milne.

OAI26TCD's contents and §13 were read. Definition 13.5, printed p. 64, Definition 13.6 and Lemma 13.7 with proof, pp. 65–67, and §§13.3–13.4.1, pp. 67–70, support the provenance comparison. Its arithmetic-Frobenius Weil complex and integral height pairing are distinguished from the geometric-Frobenius, mod-n frames here. No marked unverified locator was found; every cited work already has its single manifest key. No new source request or manifest change was necessary.

The pinned libraries are Mathlib 9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52 and Tau Ceti f98bd9c3c208db35fc8f57a4d28b8c152fb83008, as in the plan. The following definitions and declarations were opened at those pins. File paths are relative to the respective library repositories.

| Declaration | File and line | Relevant content and limit |
|---|---|---|
| PowerSeries.exists_isUnit_mul_map_iterateFrobenius_eq | TauCeti/RingTheory/PowerSeries/Matrix/Frobenius.lean:128 | Algebraically closed field of characteristic p, finite matrix and nonzero iterate; A·σ(B)=B with B a unit. The 1×1 case supplies the unit input. |
| TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology | TauCeti/AlgebraicGeometry/Cohomology/Basic.lean:73 | Cohomology of an actual sheaf of modules on a scheme. |
| TauCeti.AlgebraicGeometry.Scheme.Modules.mayerVietorisSequence_exact | TauCeti/AlgebraicGeometry/Cohomology/MayerVietoris.lean:124 | Exact sequence on two opens, from Mathlib's sheaf sequence. |
| AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_of_two_le_of_isAffineOpen | Same file:197 | Quasi-coherent sheaf, affine opens and affine intersection covering X; vanishing in degrees ≥2. No extra Noetherian assumption is needed. |
| AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_succ_of_isAffine | TauCeti/AlgebraicGeometry/Cohomology/Affine.lean:252 | Quasi-coherent sheaf on an affine scheme; positive-degree vanishing. |
| AlgebraicGeometry.Scheme.Modules.eulerCharBelow | TauCeti/AlgebraicGeometry/Cohomology/EulerCharacteristic.lean:114 | Sum of (−1)^i finrank below the cutoff. It does not assert finite dimensionality; the design proves that before interpreting the sum as χ. |
| CategoryTheory.Sheaf.H | Mathlib/CategoryTheory/Sites/SheafCohomology/Basic.lean:60 | Ext-based sheaf cohomology; no built-in finiteness assertion. |
| AlgebraicGeometry.Scheme.smallEtaleTopology | Mathlib/AlgebraicGeometry/Sites/Etale.lean:51 | The small étale topology. |
| CategoryTheory.GrothendieckTopology.MayerVietorisSquare.sequence_exact; Opens.mayerVietorisSquare | Mathlib/CategoryTheory/Sites/SheafCohomology/MayerVietoris.lean:138; Mathlib/Topology/Sheaves/MayerVietoris.lean:58 | General exactness and the two-open square. These are imported, not replanned. |
| IsAlgClosed.exists_root; IsAlgClosed.exists_pow_nat_eq | Mathlib/FieldTheory/IsAlgClosed/Basic.lean:78, 81 | Nonconstant polynomial and positive power respectively. |
| AddSubgroup.index | Mathlib/GroupTheory/Index.lean:56, generated additive declaration | Nat.card of the quotient; infinite index has value zero, excluded by 4.14's finiteness. |
| AddCommGroup.primaryComponent | Mathlib/GroupTheory/Torsion.lean:450, generated additive declaration | Elements killed by some power; primality is supplied by the use here. |
| CategoryTheory.ShortComplex.SnakeInput | Mathlib/Algebra/Homology/ShortComplex/SnakeLemma.lean:63 | The kernel/cokernel diagram in an abelian category, not the finite-cut cardinality identity. |
| LaurentPolynomial; LaurentSeries; PowerSeries | Mathlib/Algebra/Polynomial/Laurent.lean:87; Mathlib/RingTheory/LaurentSeries.lean:100; Mathlib/RingTheory/PowerSeries/Basic.lean:56 | AddMonoidAlgebra on Z; Hahn series on Z; one-variable power series. Periodicity is an additional condition. |
| AlgebraicClosure; AddCircle | Mathlib/FieldTheory/IsAlgClosed/AlgebraicClosure.lean:127; Mathlib/Topology/Instances/AddCircle/Defs.lean:189 | Algebraic closure; quotient by integer multiples of the period. Over Q with period 1 the latter gives Q/Z. |

The duplication search used the objects—local conditions, calibration, connected localization, finite cuts, cohomology, Lie volumes—as well as declaration names. Main and open roadmap scopes were opened through the roadmap tools; available board texts and the pinned libraries were searched. The native matrix Lang and Mayer–Vietoris results are cited as inputs. The open abelian-scheme localization does not already state the connected-model component kernel planned here. The missing board texts limit a fresh comparison with those suppliers, as recorded below; no absence of ownership is inferred from access failure.

The closest scopes read were `TauCetiRoadmap/DivisorClassesOnSurfacesOverFiniteFieldsPartIII/README.md`, line 917 (pull request 8864); PartII, line 711 (8589); DivisorClassesOnSurfacesOverFiniteFields, line 1964 (8015); TwistedBundlesAndHermitianPencilsPartIV, line 1805 (8224); PartV, line 1308 (8268); TateShafarevichFiniteness on main, line 321; and RelativeJacobiansAndIntegralCurveModels on main, line 985. The twisted-bundle uses of frames concern gerbes, jets and compression. The number-field Selmer bounds and integral curve models have different objects from the torus calibration and finite-cut count. No second copy of this roadmap, dropped cited id, or conflicting revision of its own targets was found.

Overlap check: read DivisorClassesOnSurfacesOverFiniteFieldsPartIII, DivisorClassesOnSurfacesOverFiniteFieldsPartII, TwistedBundlesAndHermitianPencilsPartV, DivisorClassesOnSurfacesOverFiniteFields, TwistedBundlesAndHermitianPencilsPartIV, TateShafarevichFiniteness, RelativeJacobiansAndIntegralCurveModels; Sha/window cohomology belongs to DivisorClassesOnSurfacesOverFiniteFieldsPartIII, Picard/tangent comparisons to PartII, the global BSD predicate/result to DivisorClassesOnSurfacesOverFiniteFields, and scheme Mayer–Vietoris to Tau Ceti. None of these scopes also owns this design's calibration, arithmetic or depth package.

Current supplier texts actually reopened are recorded separately from the unavailable ones. Unless a board path is given, the path is `TauCetiRoadmap/<supplier>/README.md`.

| Supplier and sections opened | Evidence and supported use |
|---|---|
| NeronModelsAndHeights §§1.1, 2.2, 2.3, 3.4 and Addition A3 | `packages/NeronModelsAndHeights/design/README.md`, lines 131, 326–411, 563–665, 676–756 and 1003–1026: line/end maps, cartesian models, identity components, Lie bundle and volume. Existence and DVR-points are unconditional clauses; quasi-projectivity retains R₀. A3 plans finite local freeness and base change. |
| DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.1, 1.2, 2.3 | Pull request 8864, head f01f9a3, lines 116, 166 and 345–385: finite point sets, sheaf/stalk interfaces, Sha and the outside-window kernel. |
| Its GaloisActionOnEtaleCohomology addition §2.7 | Same head, supplier lines 295–339: qcqs finite-field Frobenius fibre for torsion coefficients and derived reduction modulo m. |
| Its SchemeAndStackFoundations additions §§2.27–2.28 | Same head, supplier lines 6746–6806: henselian inverse-image cohomology and torsion above the non-torsion locus. Inverse image is not the residue-field points sheaf. |
| Its NeronModelsAndSemistableAbelianVarieties addition §6.16 | Same head, supplier lines 4134–4177: localization over a Dedekind G-ring of finite type over Z, including the open curve. The new connected-component kernel here is additional. |
| RankGapsOnThickCrosses's Godement addition | Pull request 7685, SchemeAndStackFoundations lines 6897–6972: small-étale resolution, acyclicity and strict functoriality. It and pull request 8864 both use new id 2.27 for different additions: the second to merge renumbers its addition and citations. This design distinguishes them by title. |
| NeronModelsAndSemistableAbelianVarieties §§1.8, 1.10, 2.1, 6.4b | Main, lines 390, 533, 617 and 3560–3606: abelian mapping property, étale restriction, identity components and number-ring component localization. Layer 6 is an existing receiving layer for the general open-curve addition. |
| SchemeAndStackFoundations §§0.14, 1.15, 2.6, 2.15 | Main, lines 1446, 3496, 5005 and 5689: henselian lifting, torsor representability, quasi-coherent cohomology and field/étale comparisons. |
| ReductiveGroupsPartII §RG2.3.7 | Main, lines 4871–4918: Lang for smooth connected groups and compatible geometric points of pro-algebraic groups. |
| AbelianSchemesAndArithmeticModuli §A0.3(1); PartII §F5.1 | Main, lines 284–300 and 2844–2857: universal functions/rigidity over the base and the abelian-variety Lang adapter. |
| Comparison-only SelmerIwasawaCohomology §2.21 and ArithmeticGaloisDuality §D7.7 | Main, lines 743 onward and 6254 onward: number-field mapping fibres and dual local conditions. Their coefficient/base conditions are not substituted for the function-field suppliers. |
| Comparison-only GrossZagierAndArithmeticHeights §1.1; HeightsRationalPointsAndObstructions §§0.10, 1.11 | Main, lines 495 onward, 290 onward and 805 onward: number-field Poincaré normalization, polarized function-field values and height kernel. No replacement of the specified IsHeight provider is inferred. |

Both planned additions have owners. The connected localization entry treats a dense open of an arbitrary smooth projective geometrically connected curve over a finite field and belongs to the existing Néron Layer 6. The separate family entry is stated in this roadmap as 1.26 and identifies the more general window construction's intended owner. These are design-stage plans, not outstanding requests to write supplier units now. R01 is the sole verified defect in their citation form.

The following downstream decompositions check what the three headline statements require. They identify providers, but do not claim that the unavailable current supplier heads have been certified.

Downstream use: height calibrations, 6 clauses: family/Poincaré row → 1.26 and AbelianDualityAndLifting §3.6; IsHeight → NeronModelsAndHeightsPartII §3.3; near-zero condition → 1.1; valuation/addition/toric/Frobenius laws → 2.7 and 2.24; local-order sum → 2.24 and the supplier's named Néron–Tate addition; global row lift → 2.24 using AbelianDualityOnTori §1.5.

Downstream use: arithmetic package, 8 clauses: family and rational points → 1.26 and 2.6; height/finite generation/condition hypotheses → 3.9(b); goodness → 1.23 and FunctionFieldLeadingTerms §5.18; vanishing and torsion-free H⁰ → 3.11 with AbelianDualityOnTori §3.9; exact sequence → 1.2; Sha identification → 3.10, the planned connected-localization addition and DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3; onto characters/divisible kernel → AbelianDualityOnToriPartII §3.12 with Top and RE named in 3.12(b); one integer for every positive n → 2.8, 1.3(c), 3.11 and 3.12.

Downstream use: depth package, 7 clauses: family/basis/deep condition → 1.26 and CrystalsAndSyntomicWindowsPartVII §1.1; eventual finite-generation hypothesis → 4.13(b) and 4.19; soundness/near-zero → 4.18–4.19; torsion-free kernel → 4.19; finite quotient and exact volume → 4.14–4.17; geometric prime-to-p bijectivity → 4.18; every-prime quadratic-depth killing and arbitrary admissible slack → 4.20–4.21 and 4.25. The native route uses the Néron model's DVR-points clause without silently proving its separate resolution-dependent quasi-projectivity clause.

The dependency command returned exactly:

```text
candidate: FunctionFieldLeadingTermsPartII is not in the merge order yet; checked as if placed after CrystalsAndSyntomicWindows (the intake inserts it when its design is accepted)
depcheck: 168 roadmaps, 1047 edges, 0 problem(s)
```

It reported no UPWARD or CYCLE line. The section command returned 76 UNRESOLVED lines, all with reason “no roadmap has that name”, and no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. Its final lines were:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
sections: 76 finding(s) against 503d24d56c8a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The table below transcribes all 76 messages compactly. Each `line: section` entry expands to `UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartII/README.md:<line>: <supplier> §<section>: no roadmap has that name`. A slash separates sections reported at the same line, not a range.

| Supplier | Exact line: section entries | Count |
|---|---|---|
| AbelianDualityAndLifting | 446: 1.1; 571: 3.6; 659: 3.6; 827: 3.6; 962: 1.1; 1058: 1.1 | 6 |
| AbelianDualityOnTori | 361: 1.5; 571: 1.5/3.9; 616: 1.5/2.8; 660: 1.5/3.9; 713: 2.6; 780: 2.6; 827: 2.14; 828: 3.9 | 11 |
| AbelianDualityOnToriPartII | 828: 3.12 | 1 |
| CrystalsAndSyntomicWindows | 310: 1.1; 906: 2.3; 1059: 2.3 | 3 |
| CrystalsAndSyntomicWindowsPartVI | 172: 1.1; 216: 0.8/1.1; 268: 1.1; 310: 1.1; 360: 1.1; 396: 0.8/1.1; 617: 1.1; 713: 1.1; 905: 1.1; 1112: 1.1 | 12 |
| CrystalsAndSyntomicWindowsPartVII | 173: 1.1; 360: 2.3; 660: 1.1; 751: 1.1; 905: 1.1; 961: 1.1; 962: 2.2; 1058: 1.1/2.2; 1088: 1.1; 1112: 1.1; 1113: 2.3; 1136: 1.1/2.2/2.3; 1162: 2.2; 1211: 1.1/2.3/3.9 | 19 |
| FunctionFieldLeadingTerms | 218: 5.18; 268: 5.17/5.18; 311: 5.17; 398: 5.17; 780: 5.18; 826: 5.18 | 7 |
| NeronModelsAndHeights | 172: 1.1; 446: 1.1/2.2; 518: 2.2; 572: 2.3; 657: 2.2/2.3; 751: 1.1; 906: 3.4; 1006: 3.4; 1059: 3.4; 1087: 2.2/3.4; 1191: 2.2 | 14 |
| NeronModelsAndHeightsPartII | 572: 3.3; 657: 3.3; 714: 3.3 | 3 |

The 14 NeronModelsAndHeights messages can be resolved against its readable board design above. The remaining 62 refer to eight board designs that could not be reopened at their current heads. Their absence from this content resolver is not by itself a verified mathematical gap, and the earlier report's access is not substituted for a current-head check. Consequently the aggregate section output is not represented as passing.

Filed text: 22 sections compared; departures: none.

The comparison below is with the filed text of board issue 45411. Its Part I §§17–18 follow the same statements to FunctionFieldLeadingTerms §§5.17–5.18; its DIV-III sheaf/window references follow the statements to §§1.2 and 2.3. The resolution comparison remains attributed to ResolutionInPositiveCharacteristic §8.1; that current text could not be reopened, so its current-head verification is explicitly excluded below. No conditional source statement was replaced by an unconditional source attribution.

| Filed section | Design location | Fidelity |
|---|---|---|
| 1 | 1.1 | Reworded; zero-specialization predicate retained. |
| 2 | 1.2 | Reworded; full low-degree sequence and boundary retained. |
| 3 | 1.3(a)–(c) | Reworded; local/pocket exactness and signed cup identity retained. |
| 4 | 1.4 | Reworded; tensor identifications and conditional HS use retained beside 1.23. |
| 5 | 1.5 | Reworded; coinvariants, Lang and unit soundness retained; geometric points specified. |
| 6 | 2.6 | Reworded; both generic-point bijections retained. |
| 7 | 2.7 | Reworded; all four laws, both class clauses and conditional source instance retained beside 2.24. |
| 8 | 2.8 | Reworded; bands, strips, exactness and local lifts retained. |
| 9 | 3.9 | Reworded; package/class, integrality and quantifier order retained. |
| 10 | 3.10 and planned Néron Layer 6 addition | Reworded; source class and the outside-open restriction retained. |
| 11 | 3.11 | Reworded; arbitrary transport bijections and the negative dual retained. |
| 12 | 3.12(a) | Reworded; five class inputs and source closed-term status retained beside (b). |
| 13 | 4.13 | Reworded; eventual goodness and kills remain separate. |
| 14 | 4.14 | Reworded; all four index clauses and strict slack bound retained. |
| 15 | 4.15 | Reworded; finite and geometric counts retained; native Mayer–Vietoris and vanishing cited. |
| 16 | 4.16 | Reworded; positive depth, slack and finite quotient assumptions retained. |
| 17 | 4.17 | Reworded; three volume clauses and source class input retained. |
| 18 | 4.18 | Reworded; soundness and prime-to-p bijectivity keep their distinct hypotheses. |
| 19 | 4.19 | Reworded; near-zero and eventual torsion-free statements retained. |
| 20 | 4.20 | Reworded; every prime, C>0, eventual m and square-root exponent retained. |
| 21 | 4.21(a) | Reworded; conditional source package and assembly status retained beside (b). |
| 22 | Provenance | Moved; all five manuscript comparisons retained. |

## Beyond the filed text

The design adds 1.23, 1.26, 2.24, 3.10(b), 3.12(b), 4.21(b), 4.25, further negative controls and native library comparisons. The additional unconditional routes supplement the filed conditional statements. The latest repair affects only the added zero-family Check and its plan test; no filed statement or status is weakened. The Summary retains the BSD/Sha end goal and the PartIII → PartIV → TransferToTheTorus chain.

Source independence: 23 passages compared with 3 sources—the fifteen sampled sections, six further sections, provenance and the localization addition; no copied prose, table or figure found. Largest share OAI26lib: 23 of 25 target/provenance/addition attribution blocks, excluding bibliography and supplier references. Its module organization and imports were compared; Heights is split across Layers 1–2 and SelmerComplexes across Layers 1–3. Dependencies 2.8 on 1.3/1.5, 3.12 on 2.8/2.24, and 4.17 on 4.14/4.16 force the relevant order; the grouping is independent of a chapter sequence.

The formal source has modules and imports rather than a conventional book contents page; the manuscript's contents were also readable. The mathematical terminology and formulas shared with the formal source are necessary to identify the statements; no reusable prose passage was carried over. No formal declaration was copied into a Lean deliverable. The source authors are OpenAI and J. S. Milne; no matching personal author identity was established with the board contributor. The headline source is the OpenAI formal collection, whose scope treatment is explicitly settled by the maintainers; Milne supplies classical background rather than refereed publication of these package definitions.

Research link: The README's arithmetic and depth packages serve function-field Birch–Swinnerton-Dyer and the Tate conjecture for divisors. OpenAI (2026), OAI26TCD §13, connects heights, cohomology and formal-group calculations to the leading term; Milne (2006), Arithmetic Duality Theorems III §9, provides the classical localization background.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal development carrying the packages. The field is arithmetic geometry; the opened source declarations and assembly terms identify the BSD/Tate use. Native cohomology and matrix Lang provide lower rungs. No additional unsupported central notion was found.

## Not verifiable

- Lean elaboration, binder checks, one-tactic probes and compilation of the external formal development: **not available (this lane does not elaborate)**. Source status was checked by reading declarations and terms, not by executing the development.
- Current-head supplier texts unavailable after checking main, the available open-roadmap lookup and the board package listing: FunctionFieldLeadingTerms §§5.17–5.18; CrystalsAndSyntomicWindows §§1.1, 2.3; CrystalsAndSyntomicWindowsPartVI §§0.8, 1.1; CrystalsAndSyntomicWindowsPartVII §§1.1, 2.2, 2.3, 3.9; AbelianDualityAndLifting §§1.1, 3.6 and its planned Lie-sections addition; AbelianDualityOnTori §§1.5, 2.6, 2.8, 2.14, 3.9; AbelianDualityOnToriPartII §§3.9, 3.12; NeronModelsAndHeightsPartII §3.3 and its Néron–Tate addition. These were readable to the earlier reviewer, but the available package folders here do not contain those design READMEs. Their mathematical and transitive supply contracts have not been recertified at current heads.
- Comparison/ownership-only texts not reopened: CrystalsAndSyntomicWindowsPartIV §3.4, the relevant PartIII scope, TransferToTheTorus Layer 1, and ResolutionInPositiveCharacteristic §8.1. The specified lookup for the latter at pull request 7690 returned no roadmap at that head. These limitations do not justify asserting that a cited theorem is missing or changing its filed status.
- Automatic checks set aside as false positives: the 14 exact NeronModelsAndHeights “no roadmap has that name” messages transcribed above, as assertions of mathematical absence; its board sections were opened. The other 62 messages remain unverified availability reports. No UPWARD, CYCLE or mathematical failure was set aside, and no passing aggregate section check is claimed.
- No sampled source text was unavailable. All three cited works were already in the manifest; no missing-reference request was needed. The open-roadmap ownership search covers the readable heads listed above, with the board-supplier limitations just stated.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "d817cff9e719925c516f84e69327049d714dee2f", "job": "REV-DESIGN-FunctionFieldLeadingTermsPartII~3", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
