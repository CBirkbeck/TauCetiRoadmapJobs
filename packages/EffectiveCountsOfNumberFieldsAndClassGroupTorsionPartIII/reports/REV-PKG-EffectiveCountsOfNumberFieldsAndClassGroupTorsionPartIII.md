<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40763#issuecomment-7901193675 -->
Review (codex) of 3deed74

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** The field is number theory. Serre’s IHÉS54(1981) venue is verified from the scan; Klüners’ Comptes Rendus Mathématique340(2005) venue is verified in Numdam. LSABC26 is an unrefereed formalization. Decision1 covers results carried by the specified original developments, but the new 0.32/2 Hermite estimate in §15.1 is expressly this roadmap’s derivation; no refereed statement or coverage by that decision was established for it. The connection to existing formalized number-field arithmetic is direct.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 20 passages compared with 3 sources; no copied expression identified. Largest share LSABC26, 15 of 22 explicit source-locator occurrences before References. Contents compared with LSABC26: independent; Layers15–16 are not a run of its source sections.

**Research link:** Serre (1981), §1, develops discriminant bounds for Chebotarev applications; Klüners (2005), §1–2, studies Malle’s field-count predictions and their obstruction. The roadmap’s relative bounds and upper-count comparison connect directly to those research questions. This link is supported by the sources read, not only the README’s motivation.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Section 17.2 must list the counting theorem that its proof applies.

   An implementer scheduled from the section’s prerequisites can reach §17.2 before the conditional field-count theorem it needs. In `packages/EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII/README.md`, the third step of the route, line 333, applies EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §13.4, but the `Needs` line at 338 lists only §§16.1–16.2, the base roadmap, ArithmeticStatisticsPartV and two algebraic-closure declarations. These supply the group and its index, not the counting inequality. The layer’s Dependencies paragraph at line 383 acknowledges the missing input, but the section’s own prerequisite list must carry it too.

   Append `EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §13.4` to that `Needs` line. The supplier is readable in `packages/EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII/design/README.md`, line 684: under 𝒮, it bounds the degree-at-most-d fields satisfying Ind(a) by A(d,n′)·X^(1/a+1/n′). Substituting d=n and a=ind(G) gives exactly the desired bound. For G=C₃ in degree three and n′=2, the substitution is a=2 and exponent 1/2+1/2=1; the repaired dependency supplies A(3,2)·x. Part II precedes Part III in `merge-order/ORDER.txt`, so this adds no upward edge.

**Summary.** Possibly out of scope: the new quantitative Hermite estimate has no identified refereed source, and its coverage by the maintainers’ decision is unestablished. Changes are needed because §17.2 omits its essential counting prerequisite from its section dependencies. The seven headline signatures elaborate, and the mathematical checks below found no counterexample to them; there is one small correction and no format notes.

## C01 — The scope exclusion should distinguish field counts from relative discriminant bounds.

The scope paragraph in `packages/EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII/README.md`, line 564, excludes “any statement over a base field other than ℚ”, although §14.1, line 45, and its Lean theorem explicitly treat L/K for arbitrary number fields K. The relative example over ℚ(i), line 76, confirms that this generality is intentional. Change that exclusion to “counting and torsion statements over a base field other than ℚ”. This preserves the general relative discriminant theorem and makes the scope description agree with it.

## Questions for the author

The class numbers and two-torsion values in the numerical examples can be independently reproduced as recorded below. What locator supports the more specific class-group structures at −3299 and −4027, and the real quadratic class number at 229, in §18.3? I did not independently determine those structures or the real quadratic class number. This question is not a finding.

## Verified sound

The review covered all sixteen numbered sections, their routes and Checks, all seven headline theorems, all 25 supporting definitions, the metadata and the three records of `additions.json`. All three addition records refer to sections of this roadmap; there are no external supplier-unit files to apply. The subject is number theory, so `core = true` is appropriate. No sorry-valued definition, `set_option`, placeholder condition, prohibited import, copied source passage or computational procedure was found in the files under review. Numerical examples are Checks, not proposed algorithms.

The README and `Suggested.lean` were left unchanged. The source service fetched additional files of the existing LSABC26 work using its existing key; the author’s manifest was preserved.

**Elaboration and headline coverage.** Against Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52` and Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`, `lake env lean` on the package’s `Suggested.lean`, from the content checkout, exited successfully. Its only warnings were the seven intentional uses of `sorry`. No missing object file required a build. A separate copy containing `#check @name` for every declaration also elaborated; all 32 signatures were compared with the prose, and no needed binder was lost. In particular, the relative bound retains both NumberField instances and Algebra K L; §15.2 needs only Field/CharZero on A; §§16–18 retain IsAlgClosed where used; and the cubic count retains `[K:ℚ]=3` and `[F:ℚ]=2`.

| README headline | Lean declaration, in the package’s namespace | outcome |
|---|---|---|
| 14.1 relative sharp root-discriminant bound | `log_rootDiscr_le_add_mul_sum_log_absNorm_add_sum_log`, line 238 | Same relative degree, finite S, unramifiedness predicate and two sums. |
| 15.1 cubic-log size of H | `mul_logb_pow_three_le_logb_hermiteCountBound_and_le`, line 255 | Both inequalities, N≥1, native H. |
| 15.2 explicit unrestricted-ramification-set count | `finite_and_ncard_fieldsUnramifiedOutside_le_hermiteCountBound`, line 272 | Finiteness, H(N_d(m)) and the exponential bound; d,m≥1. |
| 16.2 index condition on G_K | `satisfiesIndexCondition_iff_forall_le_permIndex`, line 303 | Both directions, including K=ℚ. |
| 17.2 conditional explicit Malle bound | `malleCount_le_fieldCountConstant_mul_rpow`, line 340 | Actual 𝒮 predicate, transitive nontrivial G, uniform constant; R01 concerns scheduling, not its signature. |
| 17.3 equivalence with weak Malle’s upper half | `forall_malleCountBound_iff_forall_malleWeakUpper`, line 352 | Both quantifier orders and all groups of degrees 2,…,d. |
| 18.3 cubic fundamental-discriminant count and bound | `ncard_cubic_embeddedDiscr_eq_discr`, line 366 | Embedded count, wide class group, natural division by two and strict real bound. |

Every sorried theorem was separately subjected to `rfl`, `infer_instance` and closing `simp` attempts on a copy: none closed. The library candidates described below are inputs, not exact matches for any of the seven conclusions; no one-library-lemma replacement was found. There is no padding correction. Every headline the module docstring lists is stated; it claims no missing carrier. The eleven definitions used to express 𝒮 have identical bodies to their counterparts in the base roadmap’s `Suggested.lean`, with distinct fully qualified names. The remaining definitions use native fields, intermediate fields, permutation groups, class groups, sets and cardinalities.

**Adversarial computations.** Decimal values below are rounded, not exact equalities. These rows cover all sampled targets and headlines. In inequalities with a tower constant, comparison is made after taking log₂; no attempt to construct an astronomical integer is needed.

| statement | instances tried | values computed on the two sides | result | change |
|---|---|---|---|---|
| Conventions: tower and lcm | n=0 for A; lcm through 6 | A(d,0)=T₄(1)=65536; log₂A=16; lcm(1,…,6)=60=2²·3·5 | Intended normalizations. | none |
| Supporting place definitions | ℚ(i), 1+i over 2; 3 over 3 | ord(1+i)=1, step=log2/2, abs=1/√2; ord(3)=1, e=1, abs=1/3, whereas the norm-normalized value is 1/9 | No unwanted complex square or residue-degree factor. | none |
| Size/relation/tangent definitions | g=0, S=∅ over ℚ; P=X−2 at y=2 and y=3 | Constants of size zero are −1,0,1; 2 fails. P has size 2 (coefficient sum 3≤4), evaluates to 0 and 1; derivative 1 gives tangent kernel {0} | Definitions distinguish a relation from an arbitrary polynomial. | none |
| Bounded relation and short-family definitions | t=2, P=X−2; empty coordinate/index sets | Degree 1, coefficient height log2; bound H=log2 succeeds, H=0 excludes this polynomial. Empty tangent norm=0; empty family sum=0, so its length condition is 0≤ℓ | Empty and zero conventions match the definitions. | none |
| Shortness at an infinite place | x=1,u=1,t=0 and t=−1 | All finite norms≤1; infinite norm=1; thresholds 1 and e⁻¹ | First succeeds and second fails. 𝒮 is a hypothesis, not proved by these tests. | none |
| Embedded fields/discriminant/count definitions | d=0; K=ℚ; K=ℚ(∛2) in an algebraic closure | Degree-zero family empty; discℚ=1; cubic degree=3, disc=−108, three embedded images and one isomorphism class | Finite-dimensional guard and embedded convention are essential and present. | none |
| 14.1 absolute wild/tame bound | √2, fourth root of 2, cube root of 3, ζ₇ | Absolute discriminants 8,2048,243,16807; bounds 2·2²=8, 2³·2⁸=2048, 3²·3³=243, 7⁵·7⁰=16807 | Equalities; floor term survives wild primes and vanishes at tame 7. | none |
| 14.1 relative and degenerate cases | ℚ(ζ₈)/ℚ(i); identity; unramified Hilbert class field of ℚ(√−5) | log₂rd: 2≤1+1/4+1=2.25; identity gives t≤t; unramified example 400^(1/4)=20^(1/2) | Relative degree and normalization correct. | none |
| 14.2(a),(c) comparisons | n=1,2,3,4,6 | lcm=1,2,6,12,60; factorial=1,2,6,24,720 | Equality precisely through degree three. | none |
| 14.2(c) cutoff | n=1092,1093 | log(n!)−6n=−0.206459,0.790222; Stirling upper at 1092=−0.125474, lower at 1093=0.790146 | Stated threshold follows with certified-sign margins. | none |
| 14.2(b),(d) and Galois comparison | ζ₇; splitting field of X³−2; n=2,m=6 | Sharp/Serre Galois logarithmic bounds: 9.72955/20.4801 and 23.8682/19.7094; in (d), 2log2=1.38629≤12+log6/2=12.8959 | Neither Galois comparison dominates the other; algebraic iff in (d) agrees. | none |
| 15.1(i)–(iii) small endpoints | N=1,2,10 | D=1,1,3; log₂H=6.339850,6.339850,68.540129; lower bounds 0,0.32,11.730612; upper bounds 54,128,505.334153 | Both sides and degree bounds hold. | none |
| 15.1 large inputs | N=10⁶,2¹⁰⁰,2⁴⁰⁰ | D=17,81,324; log₂H=8535.864178,876544.608212,55281371.884317; lower=2533.812139,320000,20480000; upper=24117.444233,2185454,130901654 | Claimed scales and rounded numerical Checks agree. | none |
| 15.1(iv) monotonicity | N=1→2→10 | H(1)=H(2)=81; log₂H(10)=68.540129 | Nondecreasing, not strictly increasing. Central binomial coefficients also increase with D. | none |
| 15.2 | d=2,m=6 and 30; d=1 or m=1 | #U=8 and 16; N_d(m)=24 and120; log₂H=146.142509 and436.969589; boundary #U=1≤H(1)=81 | Discriminant bound attained at 24; cardinal bound is nonvacuous. | none |
| 15.3(a)–(c) | N=1; threshold L³=8Y; excluded n′=0,N=10 | At N=1, H=81<A(d,n′) for n′≥1. At threshold, lower log₂H≥2.56Y versus comparison≤Y+4Y^(1/3), gap 1.56Y−4Y^(1/3)>0 for Y≥16. At n′=0: log₂A=16<68.540129 | Strict large-threshold comparison and n′≥1 restriction correct. | none |
| 16.1 | ℚ; nonnormal cubic; cyclic cubic; biquadratic field | (#embeddings,#G_K)=(1,1),(3,6),(3,3),(4,4); automorphism group of the nonnormal cubic has order1, not6 | Normal-closure group is the correct object; regularity iff Galois. | none |
| 16.2, quartic cases | C₄,V₄,D₄,A₄,S₄ on four points | Orders 4,4,8,12,24; minimum indices 2,2,1,2,1 | Ind(2) selects C₄,V₄,A₄ and excludes the other two. | none |
| 16.2, prime-degree cases | C₅,D₅,F₂₀,A₅,S₅ | Orders 5,10,20,60,120; minimum indices 4,2,2,2,1 | Ind(4) only cyclic; absence of transpositions equivalent to proper subgroup here. | none |
| 16.2 regular nonabelian actions | regular S₃, Q₈; C₉ | n−n/p=6−3=3,8−4=4,9−3=6 | Nonabelian and odd-prime cases agree with the order-of-element argument. | none |
| 17.1 five propositions | d=0,1; d=2 and growing even squarefree m | Empty families admit C=0; at d=1 counts are1, forcing ε≥0 for Ram/Malle and ε≥−1 for Bdd; #U(2,m)=4,8,16,32,64 for m=2,6,30,210,2310 | Uniform quantifiers and failure of Ram(2,0) correct; Eq/Tor at d=1 permit all ε. | none |
| 17.2 headline | G=C₃,n′=2; S₃,n′=1; regular S₃,n′=24 | Exponents 1/2+1/2=1,1+1=2,1/3+1/24=3/8 | Correct specialization of Part II §13.4. | R01 adds the prerequisite |
| 17.2 comparison thresholds | regular groups of orders 8,9,7; A₄ | ceil(1/(3/8−1/4))=8; ceil(1/(3/8−1/6))=5 for orders9 and7; ceil(1/0.27843)=4 | Thresholds refer to the limiting exponents as ε tends to zero. | none |
| 17.3 both directions | d=1 and3 | At d=1, count1≤X^(1/a+ε) and group list empty. At d=3, group minima1,2,1 yield exponents1,1/2,1; one constant 1+Σmax(c_G,0) dominates all a | Finite group partition gives uniformity in a; no lower-Malle clause is inferred. | none |
| 18.1 | m=1,2,3,6,30,210,2310; D=8; X=10,10000 | #U=1,4,2,8,16,32,64; two fields of absolute discriminant8; 7 fields including ℚ at X=10≤20; exactly6086 quadratic fields at X=10000 | Quadratic sign and dyadic cases agree. | none |
| 18.2 | D=23; ε=3/4 | One quadratic plus three embedded cubic fields=4; supplier exponent1/2+δ=3/4 at δ=1/4 and representative factor≤3 | Conversion and positive δ correct. | none |
| 18.3 count/bounds | D′=−23,−3,−4; stated h₃=9 case | At −23: h=3, count3·(3−1)/2=3<45.111906 and ≤9.469624. At −3,−4: h=1, count0. If h₃=9: count12; at −3299 numerical bounds1395.954073 and249.597101 | Factor three and strict inequality correct; larger h₃ inputs have the limitation below. | none |
| 18.3 square discriminant and negative control | cyclic cubic conductors7,9,13; cyclic quintic; √2; ∛2 | 49=7²,81=9²,169=13²,11⁴=121²; 8 is not a square; −108 is not fundamental and would incorrectly give zero from h₃(−3)=1 | Odd-degree Galois argument and fundamental-discriminant hypothesis are needed. | none |
| 18.4 | degrees2,3,4,5,6 | Schmidt exponents1,1.25,1.5,1.75,2; low-degree asymptotics replace first four by1; at6 the proposition permits ε=(6−2)/4=1 | Sum of bounded-degree strata and boundary degree correct. | none |
| 18.5 | d=3,a=1,2,3 | All low-degree fields at a=1; at a=2 only ℚ and cyclic cubics, exponent1/2; at a=3 only ℚ, count1≤X^(1/3) | Three cases produce a constant independent of a. | none |
| 18.6 | ℚ(√−5),l=2; l=1; genus examples | 2≤16·20=320; Bordellès gives2√20log20=26.7946. l=1 count1. Two-torsion sizes at −15,−84,−420,−5460 are2,4,8,16 | Class-number and logarithm-absorption routes correct. | none |

The quadratic count at 10000 and the small imaginary class numbers were recomputed by squarefreeness and reduced positive definite binary quadratic forms. The latter gave class numbers 1,1,2,3,3,3,3,3,27,9 at discriminants −3,−4,−15,−23,−31,−59,−83,−107,−3299,−4027. Counting ambiguous forms gave the two-torsion values above. This does not determine the full three-primary structures at the last two discriminants. The full finite-group lists in the table were evaluated from explicit cycle generators; the regular-action row also follows from the cycle count n/order(g).

The proof routes were checked beyond the examples: in §14.1 the tame contribution is n−Σf≤n−1 and the wild contribution over each rational p is bounded by n[K:ℚ]⌊log_p n⌋log p. All denominators have positive degrees. In §15.1, 0.8L+0.9<x and D≥floor x give the stated cubic lower bound for L≥1, with N=1 separate. The upper polynomial expands to 1.5L³+7.5L²+16L+12≤2(L+3)³. In §17.3 nonnegative group constants may be chosen before summing over the finite group list. In §18.3 the sign character is trivial on a group of odd order, and the determinant is both rational and integral. These routes retain wild and dyadic cases.

**Source checks.** No entry of the supplied manifest is marked unverified, waived or uncertified. All three works were readable. LSABC26’s initially cached README alone did not contain the declarations: the source service supplied `Statements.lean`, `src/Lib/NumberField/Discriminant/Bounds.lean`, and the short-tangent `Main.lean` at the recorded commit. The following references are to those source files, with extraction lines only as supplementary report witnesses. Serre’s page numbers were checked against printed running heads, not file-page markers. Klüners is explicitly cited in its arXiv v1 numbering.

| sampled target | source passage actually read | result |
|---|---|---|
| 14.1 | serre1981 §1.2 Prop.2/corollary, pp.127–128; §1.3 proof of Prop.4, (5), p.129; extraction187–207,235–245. LSABC26 Bounds, `IsUnramifiedOutside.log_rootDiscr_le`,81–94, and `differentExponent_le_ramificationIdx_mul`,162–167 | Source supplies local exponents and the unfloored/global comparison. The additional floor and retained tame sum are explicitly derived here, not attributed to a nonexistent source theorem. |
| 14.2 | serre1981 Props.4–6, pp.128–130,225–288; LSABC26 Bounds81–94,171–179 | Arbitrary and Galois extension hypotheses distinguished; factorial comparison is with the pin. |
| 15.2 | LSABC26 Statements791–795, `card_numberFields_unramified_outside_explicit` | Correctly identified as the compared tower bound, not a source for the new unconditional bound. |
| 15.3 | LSABC26 Statements743–746, `card_numberFields_discr_le_explicit` | Tower, degree bound, real X≥1 and exponent1+1/n agree. |
| 16.1 | kluners2005 §1 opening, p.1,13–27; LSABC26 Statements748–754 | Normal-closure permutation group and embedded counting convention agree. General ambient A is justified through A₀ in the route. |
| 16.2 | kluners2005 Def.1.1, p.1,31–34; LSABC26 Statements748–759 | Index counts all orbits, including fixed points; minimum excludes identity. |
| 17.1 | LSABC26 Statements722–795, all ten proposition definitions | Five forms and explicit constants agree; source permits dependence on a and README expressly strengthens uniformity. |
| 17.2 | LSABC26 Statements748–766; kluners2005 Conj.1.3, p.1,44–46 | Explicit index count and conditional group specialization agree. The attribution to Malle appears in the preceding non-explicit statement’s docstring. |
| 17.3 | Same passages; kluners2005 Defs.1.1–1.2, Conj.1.3 | Equivalence is proved here; the source’s stronger logarithmic asymptotic is not asserted unconditionally. |
| 18.1 | LSABC26 explicit forms743–795; ArithmeticStatisticsPartV §3.3 | Comparator locators correct; quadratic deduction uses fundamental discriminants. |
| 18.2 | LSABC26 Statements770–773; AnalyticNumberTheoryPartII §5.7 | Source comparator has arbitrary ε>0; the unconditional result here correctly only claims ε>1/2. |
| 18.3 | LSABC26 Statements776–779; ArithmeticStatisticsPartV §3.3, ExplicitNumberFields §5.3, ImaginaryQuadraticClassNumber §2.3 | LSABC is explicitly only the comparator; exact cubic formula and bounds come from the named suppliers. |
| 18.4 | LSABC26 Statements737–746; ArithmeticStatisticsPartV §§3.28,3.35 | General comparator and unconditional degree ranges are distinguished. |
| 18.5 | LSABC26 Statements748–759; ArithmeticStatisticsPartV §3.29 | Cyclic cubic square-root count supplies the exceptional index-two case. |
| 18.6 | LSABC26 Statements722–733; ExplicitNumberFields §5.3 and Tau Ceti class-number bound | l≥1 and B(d,l,n)=A(dl+1,n) match. |

Additional source comparison: the short-tangent declaration is LSABC26 `src/New/Vojta/TangentVectors/Main.lean`, `LogTangent.hasBoundedHeightRelation_or_hasShortFamily`, lines 295–300; its standing Λ and C hypotheses are at234–236. Its `HasSmallInterpolants F` instance is explicitly an input there; the source describes its availability for number fields at178–179. This review checked the declared interface, not the entire imported proof of that input. Here 𝒮 is fully stated and assumed, so the headline does not silently assume that the source’s proof has been ported.

**Pinned library and duplication audit.** The relevant declarations were opened at the pins, including their standing hypotheses. The following is the evidence for the principal interfaces, not an assertion that the seven new theorems already exist.

| object | pinned file and declaration location | comparison |
|---|---|---|
| Root discriminant and Hermite degree | `Mathlib/NumberTheory/NumberField/Discriminant/Basic.lean`: `rootDiscr`80, `abs_discr_gt_two`276, `rankOfDiscrBdd`335, `boundOfDiscBdd`340, `rank_le_rankOfDiscrBdd`346, `finite_of_discr_bdd`497 | Formulas match; finite subfields are a subtype carrying finite dimension. No cubic-log estimate is supplied. |
| Effective Hermite cardinality | `TauCeti/NumberTheory/EffectiveBounds/HermiteCount/Basic.lean`: `coeffBoundOfDiscrBdd`78, `ncard_setOf_finiteDimensional_abs_discr_le_le`172, `hermiteCountBound`200, `hermiteCountBound_mono`216 | Existing H is cited; §15.1 studies its size rather than rebuilding the count. |
| Unramifiedness and local/global different | `Mathlib/RingTheory/Unramified/Locus.lean`: `Algebra.IsUnramifiedIn`101; `Mathlib/RingTheory/DedekindDomain/Different.lean`: `dvd_differentIdeal_iff`973; `TauCeti/NumberTheory/NumberField/LocalGlobal/Different/Wild.lean`: multiplicity bound47 | Predicate quantifies over every prime lying above the given ideal; separability and finite-flat uses are valid for number fields. |
| Fundamental identity | `Mathlib/RingTheory/RamificationInertia/Basic.lean`: `Ideal.sum_ramification_inertia_eq_finrank`76 | Requires finite flat modules over domains; number rings satisfy these hypotheses. |
| Discriminants in towers and ramified support | `TauCeti/NumberTheory/NumberField/Discriminant/Tower.lean`: root identity41; `Discriminant/Basic.lean`: monotonicity100; `Discriminant/RamifiedSupport/Basic.lean`: support61 and membership72; `RamifiedSupport/Hermite.lean`: factorial divisibility122 | Existing factorial bound differs from the new floor-log bound. |
| lcm, valuations and factorial estimates | `Mathlib/NumberTheory/Chebyshev.lean`: `psi_eq_log_lcmUpto`310; `Mathlib/Data/Nat/Choose/Factorization.lean`: `factorization_factorial`42; `Mathlib/Analysis/SpecialFunctions/Stirling.lean`: `stirlingSeq_one`64, `stirlingSeq'_antitone`164, `le_factorial_stirling`256 | Supports the lcm comparison and the1092 cutoff; all applications have positive n. |
| Field action on embeddings | `TauCeti/Algebra/GroupAction/AlgHom.lean`: `AlgEquiv.mulActionAlgHom`36; `TauCeti/FieldTheory/Normal/Embeddings.lean`: pretransitivity112, faithfulness154 | Postcomposition, not automorphisms of K acting on the right. Pretransitivity alone does not assert nonemptiness. |
| Extension to arbitrary algebraically closed A | `TauCeti/FieldTheory/IsAlgClosed/Automorphism.lean`: restriction surjectivity133; `Mathlib/FieldTheory/AlgebraicClosure.lean`: `algebraicClosure.isAlgClosure`182; `Mathlib/FieldTheory/IsAlgClosed/Basic.lean`: `IsAlgClosure.equiv`420 | Covers transcendental ambient A as well as an algebraic closure. |
| Embeddings, normal closures and roots | `Mathlib/FieldTheory/PrimitiveElement.lean`: `AlgHom.card`359; `Mathlib/FieldTheory/Galois/Basic.lean`: `IsGalois.card_aut_eq_finrank`106; `Mathlib/FieldTheory/PolynomialGaloisGroup.lean`: action204/injectivity212; `TauCeti/FieldTheory/GaloisGroups/NormalClosure.lean`: comparison53/67; `GaloisGroups/Embeddings.lean`: equivariance70 | Finite separability/splitting conditions hold; comparison is of permutation actions. |
| Renumbering | `TauCeti/Algebra/GroupAction/PermutationRepresentation.lean`: conjugacy126, pretransitivity167 | Used as existing general machinery; no new generic representation API is claimed. |
| Prime-degree permutation argument | `Mathlib/GroupTheory/Perm/Closure.lean`: `closure_prime_cycle_swap`110; `Mathlib/GroupTheory/Perm/Cycle/Type.lean`: Cauchy493; `Mathlib/GroupTheory/GroupAction/Quotient.lean`: orbit-stabilizer184 | Full support and prime degree are present. |
| Cubic discriminant sign argument | `Mathlib/NumberTheory/NumberField/Discriminant/Defs.lean`: `coe_discr`42; `Mathlib/RingTheory/Discriminant.lean`: determinant square144; `Mathlib/LinearAlgebra/Matrix/Determinant/Basic.lean`: `det_permute'`220; `Mathlib/FieldTheory/Galois/Basic.lean`: fixed elements354 | Square is in ℤ after rationality and integrality, not just in the closure. |
| Fundamental discriminants and class numbers | `Mathlib/NumberTheory/FundamentalDiscriminant.lean`: squarefree criterion63; `Mathlib/NumberTheory/NumberField/ClassNumber.lean`: class number79; `TauCeti/NumberTheory/EffectiveBounds/ClassNumber/Basic.lean`: bound80 | Wide class group and signed discriminant are consistent. |
| Total cardinality | `Mathlib/Data/Set/Card.lean`: `Set.ncard`645, infinite-set value686 | Infinite sets have junk cardinality0. Headlines either assert finiteness or count a subset of a finite Hermite family, so no vacuous cardinal bound results. |
| Towers | `TauCeti/Data/Nat/Tower.lean`: definition34, monotonicity53 | Four twos, not four total levels including the top. |

Searches by the objects in the pinned libraries, on main, in board packages and through the open-roadmap search did not identify another owner of the seven headline conclusions. The base owns the counted objects and 𝒮; Part II owns the conditional bounds; ArithmeticStatisticsPartV owns the Malle predicates and low-degree arithmetic inputs; the package supplies the stated sharper bounds and comparisons. The base’s completed/current text was read, rather than treating the board’s older copy as authoritative. No second copy of this roadmap on main was found.

Overlap check: read PolynomialGaloisGroupsPartIII (open pull request #5447), EffectiveCountsOfNumberFieldsAndClassGroupTorsion, ArithmeticStatisticsPartV and NumberFieldEnumeration. The shared permutation-root action and low-degree group classification belong to completed PolynomialGaloisGroups/Tau Ceti; #5447 extends that classification and radical theory, not these counting comparisons. The base owns Ind, U and A; ArithmeticStatisticsPartV owns Malle’s invariants and the input low-degree counts; completed EffectiveBounds/Tau Ceti owns H, also consumed by NumberFieldEnumeration, which owns Hunter/canonical-polynomial refinements. This package owns H’s new size estimate and the additional group/count comparisons. No conflicting ownership was found in the read scopes.

**Supplier resolution.** Main is `a47988c64e2e`. Part II is not on main or an open roadmap pull request, but its accepted design is present in `packages/EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII/design/README.md`; it is earlier in the merge order. Its cited sections were opened there. Thus the absence of a Part II main/open README is not evidence that the supplier or its statements do not exist.

Supplier names in the following table are written in full. Supplier paths are `TauCetiRoadmap/<name>/README.md` unless explicitly identified as the Part II design. Each grouped section citation below was checked at every listed id.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 14.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | main72–90 | yes | Prime-support criterion and U. |
| 15.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | main72–90 | yes | Includes m≥1 and finiteness. |
| 15.3 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.2,3.1 | main72,375 | yes | A,Y and the explicitly quoted hypothesis 𝒮. |
| 16.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 | main46 | yes | Embedding index and nontrivial range. |
| 16.1 | ArithmeticStatisticsPartI §0.7 | main1083 | yes | Embedded number fields and class multiplicities. |
| 16.1 | ArithmeticStatisticsPartIV §3.1 | main39 | yes | Group restriction at an algebraic closure. |
| 16.1 | ArithmeticStatisticsPartV §3.9 | main1025 | yes | Indices and Z. |
| 16.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 | main46 | yes | Index zero exactly for the identity permutation. |
| 16.2 | ArithmeticStatisticsPartV §3.9 | main1025 | yes | Minimum over nonidentity elements. |
| 17.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.1,1.2,3.1 | main46,72,375 | yes | Predicates, constants and 𝒮. |
| 17.1 | ArithmeticStatisticsPartI §0.7 | main1083 | yes | Embedded carrier. |
| 17.1 | ArithmeticStatisticsPartIV §3.1 | main39 | yes | Class-group torsion cardinality. |
| 17.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.1,1.2,3.1 | main46,72,375 | yes | Conditions and explicit A; not the field-count theorem. |
| 17.2 | ArithmeticStatisticsPartV §3.9 | main1025 | yes | Group invariants and upper weak-Malle proposition. |
| 17.2 route | EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §13.4 | design684 | yes | Missing from Needs: R01. |
| 17.3 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 | main46 | yes | Degree-one case and index range. |
| 17.3 | ArithmeticStatisticsPartI §0.7 | main1083 | yes | Same embedded carrier. |
| 17.3 | ArithmeticStatisticsPartV §3.9 | main1025 | yes | Fixed-group upper clause. |
| 18.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.1,1.2 | main46,72 | yes | Ind and ramification criterion. |
| 18.1 | ArithmeticStatisticsPartV §3.3 | main224 onward | yes | Quadratic/fundamental-discriminant correspondence. |
| 18.2 | AnalyticNumberTheoryPartII §5.7 | main794 | yes | Relative degree≤3 and exponent1/2+δ; specialize the base to ℚ. |
| 18.2 | ArithmeticStatisticsPartI §0.7 | main1083 | yes | At most three representatives. |
| 18.3 | ArithmeticStatisticsPartV §3.3 | main224–252 | yes | (h₃−1)/2 cubic isomorphism classes with the same fundamental discriminant. |
| 18.3 | ArithmeticStatisticsPartI §0.7 | main1083–1128 | yes | Exactly three representatives for each non-Galois cubic. |
| 18.3 | ArithmeticStatisticsPartIV §3.1 | main39 onward | yes | Wide three-torsion. |
| 18.3 | ExplicitNumberFields §5.3 | main2108–2141 | yes | General regulator-free bound, including degree one. |
| 18.3 | ImaginaryQuadraticClassNumber §2.3 | main493–531 | yes | Exceptional −3,−4 excluded in the stated sharper bound. |
| 18.4 | ArithmeticStatisticsPartV §§3.28,3.35 | main1762,2583 | yes | Schmidt bound and total counts in degrees2–5, including D₄. |
| 18.4 | ArithmeticStatisticsPartI §0.7 | main1083 | yes | Bounded conversion to embedded counts. |
| 18.5 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 | main46 | yes | Quadratic exclusion and a≥degree exclusion. |
| 18.5 | ArithmeticStatisticsPartV §3.29 | main1839 | yes | Cyclic prime-degree count, p=3. |
| 18.5 | ArithmeticStatisticsPartI §0.7 | main1083 | yes | Galois field has one embedded representative. |
| 18.6 | ArithmeticStatisticsPartIV §3.1 | main39 | yes | Torsion subgroup and finite class group. |
| 18.6 | ExplicitNumberFields §5.3 | main2108 | yes | Logarithmic class-number bound. |
| 18.6 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | main72 | yes | B(d,l,n)=A(dl+1,n). |

The additional supplier citations outside Needs were also resolved: Part II §§8.3,9.1,10.1,12.2,12.3,13.1–13.6 are at design lines351,395,429,589,608,646–710 respectively and supply the relative-minimum comparison, weaker discriminant bound, count implications and conditional explicit forms. ArithmeticStatisticsPartV §§3.26,3.28,3.29,3.35 supply the asymptotic comparisons, with their own constants and degree ranges; its “Arithmetic lattice and torsion inputs” supplies the torsion comparisons. EffectiveBoundsPartII §0.3, line92, supplies independent short integers, and §5.6, line659, its eventual Q(log n)³ exponent with n>Q. NumberFieldEnumeration §1.3, line246, is Hunter’s theorem. FaltingsFinitenessAndIsogenyTheorems §R28.1.4, line290, and ArithmeticGaloisDuality §R02.3.1, line1411, state number-field restricted-ramification finiteness. ExplicitNumberFields §0.7 supplies the Galois discriminant comparison. No forbidden or later supplier was needed.

The requested mechanical checks returned:

```text
depcheck: 55 roadmaps, 193 edges, 0 problem(s)
sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

These successful checks do not detect the omitted prerequisite in R01. Internal forward references from Checks were distinguished from proof prerequisites; for example §17.1’s Check refers to §18.1, whereas §18.1 uses §17.1’s definitions, not that Check.

**Downstream use.** Three end statements were chosen from the opening headlines and Downstream consumers. They are expressible on the pinned native carriers, as the successful signature elaboration confirms; no ad hoc replacement carrier is required.

Downstream use: sharp relative discriminant bound, 5 clauses: number fields L/K and positive degrees → Mathlib NumberField/finrank; finite S and unramifiedness → Finset HeightOneSpectrum and Algebra.IsUnramifiedIn; root discriminants → Mathlib rootDiscr; tame coefficient and prime norms → §14.1; floored rational-prime sum → §14.1 with Nat.log and primeFactors. The exact headline is in Suggested.lean238.

Downstream use: conditional explicit Malle upper bound, 6 clauses: algebraically closed characteristic-zero A → native instances; 𝒮 → base§3.1 and the body of ShortTangentStatement; transitive nontrivial G → native subgroup/action predicates and §16.1; embedded count Z → §17.2 and ArithmeticStatisticsPartV§3.9; a(G)=1/ind(G) → §16.2 and malleIndex; uniform A(n,n′) inequality → Part II§13.4 and §17.2. The exact headline is in Suggested.lean340; R01 records the last clause’s missing scheduling edge.

Downstream use: unconditional restricted-ramification count, 5 clauses: arbitrary characteristic-zero A → native Field/CharZero; finite-dimensional degree≤d embedded fields → base§1.2 and embeddedFields; ramification restricted to primes dividing m≥1 → fieldsUnramifiedOutside; N_d(m) discriminant cutoff → §14.1 and §15.2; finiteness and explicit cardinal bound → Mathlib Hermite finiteness, Tau Ceti Hermite count and §15.1. Suggested.lean272 includes both the H bound and the stated exponential consequence.

**Wording, arrangement, research and scope.** The fifteen seeded passages were compared with their cited source passages; five further comparisons covered the Lean docstrings for the root bound, unramified fields, the tower constant, weak Malle and 𝒮. No distinctive copied prose or reused source table was identified. Mathematical formulas and standard terms account for the close portions. LSABC26’s source order in the NumberFields block is torsion, bounded discriminant, Malle, fixed discriminant, restricted ramification; the roadmap does not use this as its layer order. Layer14 derives a refined local/global estimate, Layer15 studies H, Layer16 supplies the group comparison, and Layers17–18 use those interfaces. In particular14.1→15.2,16.1→16.2→17.2/17.3 and17.1→18 are mathematical dependencies. The two research articles’ contents were also read; neither maps one-to-one onto this plan.

Source independence: 20 passages compared with 3 sources; no copied expression identified. Largest share LSABC26, 15 of 22 explicit source-locator occurrences before References. Contents compared with LSABC26: independent; Layers15–16 are not a run of its source sections.

Research link: Serre (1981), §1, develops discriminant bounds for Chebotarev applications; Klüners (2005), §1–2, studies Malle’s field-count predictions and their obstruction. The roadmap’s relative bounds and upper-count comparison connect directly to those research questions. This link is supported by the sources read, not only the README’s motivation.

Scope: POSSIBLY OUT OF SCOPE — The field is number theory. Serre’s IHÉS54(1981) venue is verified from the scan; Klüners’ Comptes Rendus Mathématique340(2005) venue is verified in Numdam. LSABC26 is an unrefereed formalization. Decision1 covers results carried by the specified original developments, but the new 0.32/2 Hermite estimate in §15.1 is expressly this roadmap’s derivation; no refereed statement or coverage by that decision was established for it. The connection to existing formalized number-field arithmetic is direct.

The Klüners venue was independently verified from the [Numdam publication record](https://www.numdam.org/item/CRMATH_2005__340_6_411_0/). The scope concern is limited to the publication/decision criterion for new refinements, not a claim that discriminant counting lies outside research mathematics. The brief does not identify this package’s author by name, so a personal-authorship comparison could not be completed. None of these human questions is counted as a finding.

## Not verifiable

- The full class-group structures at −3299 and −4027 and the real quadratic class number at229 were not independently determined. Their imaginary class numbers27 and9, the displayed cardinality formulas conditional on h₃, and the numerical bounds were checked. See the nonblocking question above.
- The exhaustive computation claimed in §15.1 over every N≤20000 and all the stated logarithmic sample points, and the enumeration of every two-generated subgroup of S₃,S₄,S₅, were not rerun. The selected values, all listed transitive quartic/quintic groups, the inequalities and their analytic routes were checked instead. These computation claims are not used to justify a theorem.
- No complete proof audit or compilation of LSABC26 was performed. Its cited declarations were read at the fixed commit; the package states 𝒮 explicitly as an assumption.
- No refereed source for the new explicit cubic-log Hermite estimate was identified among the cited works. Its route was checked directly against the pinned definitions; publication scope remains a human decision.

Automatic checks set aside as false positives: the unresolved Part II citation is resolved to the existing accepted design’s §10.1 and its other cited sections, not reported as a nonexistent roadmap. The successful dependency/section checks were not treated as proof that every mathematical prerequisite was listed.

## Source issues

- none

## For the human reviewers

- §15.1 introduces the numerical Hermite estimate without a refereed source stating it. Its relationship to maintainers’ decision1 was not established; decide whether this derived refinement meets the project’s publication criterion.
- LSABC26 is an unrefereed code development crediting Alpöge et al.; its reuse licence was not settled here. Suggested.lean63–172 repeats the base roadmap’s definitions for the short-tangent hypothesis.
- The supplied brief does not identify the package author, so authorship could not be compared with the source repository owners.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "3deed7416f39264fb945266fc0716e1350dd57ef", "job": "REV-PKG-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII", "model": "gpt-6-astra", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-3"} -->
