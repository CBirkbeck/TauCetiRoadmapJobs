<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40763#issuecomment-7902999295 -->
Review (codex) of 4757421

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** The field is number theory. Serre’s Publications mathématiques de l’IHÉS 54 (1981) is verified from the scan; Klüners’ Comptes Rendus Mathématique 340 (2005) from Numdam. LSABC26 is an unrefereed formalization. Decision 1 covers results carried by the specified original developments; the new 0.32/2 Hermite estimate is explicitly this roadmap’s derivation, with no established refereed statement or decision coverage. Its lowest rung directly uses existing formalized number-field arithmetic.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 20 passages compared with 3 sources; no copied expression identified. Largest share LSABC26, 15 of 22 explicit locator occurrences before References, excluding the source-convention introduction. Its README layout and NumberFields statement sequence were compared: the roadmap’s arrangement is independent.

**Research link:** Serre (1981), §1, develops discriminant estimates for effective Chebotarev applications. Klüners (2005), §§1–2, studies Malle’s counts and their cyclotomic obstruction. These source passages connect the relative estimates and group-count comparisons directly to research number theory.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: the new numerical Hermite refinement has no identified refereed statement or established coverage under the maintainers’ decision. The previous blocking finding is repaired, and the package is accepted with no new findings, small corrections or format notes. All seven headline signatures elaborate with only `sorry` warnings; the source, supplier and numerical checks below support the verdict, with the remaining verification limits stated explicitly.

## Verified sound

The five package inputs were read without modification. The review covered all sixteen numbered sections, all seven headline theorems and their 25 supporting definitions, the metadata, and the three self-owned records in `additions.json`. There are no external supplier additions. The subject justifies `core = true`. No sorry-valued data, `set_option`, placeholder hypothesis, prohibited import, machine path, route-specific prime exclusion, or proposed computational algorithm was found. Small numerical computations occur as Checks.

**Previous remarks, finding by finding.**

| previous remark | repaired passage in the current package | result |
|---|---|---|
| F01/R01 (P2), exact eight-field count over an arbitrary ambient field | README §15.2, line 168: “For algebraically closed A, U(2, 6) has eight elements”; the same paragraph now says “at A = ℚ only ℚ itself” and gives the four real fields | Repaired. The eight signed discriminants are 1, −3, −4, −8, −24, 8, 12, 24. Over ℝ only 1, 8, 12, 24 occur; over ℚ only 1 occurs. The general upper bound remains valid for all three ambient fields. |
| The same pattern in the Layer 15 example | README line 199: “#U(2, 30) = 16 for algebraically closed A” | Repaired. The fifteen nontrivial squarefree radicands supported on 2,3,5, with either sign, give fifteen quadratic fields in a closure, plus ℚ. |
| N01, missing section signs on the Part II 13.4 citations | README lines 338 and 383 retain the intelligible single-section citations | Not applied; settled as nonblocking. The repair explains the section indexer's inability to resolve the existing board design. Its actual §13.4 was reopened and verified. This is not a missing mathematical prerequisite. |

Both changed passages were tested against the arbitrary characteristic-zero convention of Layer 15 and the algebraically closed convention of Layers 16–18. The theorem at Suggested.lean272 still has no algebraic-closure assumption. Other exact embedded counts inherit algebraic closedness; the repaired pattern was searched throughout the package. The prior repair of the conditional §17.2 dependency and the relative scope sentence also remains intact: Part II §13.4 supplies the explicit bound under 𝒮, and the exclusion concerns counting over nonrational bases, not the relative discriminant theorem.

This round reopened all sampled sections and their sources and suppliers. For unchanged supporting definitions, the earlier numerical witnesses are retained below explicitly as inherited computations; uncomputed prose summaries were not used as evidence. The new ambient-field values, Hermite values, permutation indices, factorial cutoff and selected class-number computations were independently recomputed this round.

**Elaboration, binders and padding.** `lake env lean` on `packages/EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII/Suggested.lean`, from the content checkout, exited 0 with exactly seven `declaration uses 'sorry'` warnings and no other warnings. No missing Tau Ceti object required a build. Pins: Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52`; Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`.

A copy with `#check @name` for every one of the 32 declarations also exited 0. Every elaborated type was compared with the README. No needed binder was lost: the root bound retains both NumberField instances and Algebra K L; §15.2 retains Field and CharZero without IsAlgClosed; §§16–18 retain IsAlgClosed where needed; the cubic result retains the quadratic-degree hypothesis. All 32 declaration names occur in the README.

Every sorried theorem was tried with `rfl`, `infer_instance`, and a closing `simp` on a copy. All seven remained unproved. The pinned near-matches supply ingredients rather than any of these complete conclusions; none provides a one-lemma `exact` proof. No padding deletion is requested.

| README headline | declaration in the package namespace, Suggested.lean line | coverage |
|---|---|---|
| 14.1 sharp relative bound | `log_rootDiscr_le_add_mul_sum_log_absNorm_add_sum_log`, 238 | All relative degrees, finite S, tame coefficient and floored wild sum present. |
| 15.1 cubic-log bounds on H | `mul_logb_pow_three_le_logb_hermiteCountBound_and_le`, 255 | Both inequalities for natural N ≥ 1, with native H. |
| 15.2 unconditional explicit ramification count | `finite_and_ncard_fieldsUnramifiedOutside_le_hermiteCountBound`, 272 | Finiteness, H(N_d(m)), and the exponential consequence; arbitrary characteristic-zero A. |
| 16.2 group interpretation of Ind | `satisfiesIndexCondition_iff_forall_le_permIndex`, 303 | Both directions, including ℚ. |
| 17.2 conditional explicit Malle bound | `malleCount_le_fieldCountConstant_mul_rpow`, 340 | Actual 𝒮, transitive nontrivial G, n′ ≥ 1 and x ≥ 1. |
| 17.3 weak-upper equivalence | `forall_malleCountBound_iff_forall_malleWeakUpper`, 352 | Both quantifier orders; uniformity in a on the left. |
| 18.3 cubic fundamental-discriminant count | `ncard_cubic_embeddedDiscr_eq_discr`, 366 | Factor three, wide three-torsion, and strict real bound. |

Every headline named in the overview and module docstring is present; no missing-carrier substitute is used.

**Adversarial values.** Decimal values are rounded numerical witnesses, not certified interval proofs. Analytic inequalities were also checked from their written routes. The table covers all fifteen seeded sections and all seven headlines. The three supporting-definition rows reproduce the earlier round’s explicit values; the sampled targets were checked again.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions: tower, lcm, H | top 1; n = 6; N = 1 | T₄(1) = 65536, log₂ T₄(1) = 16; lcm = 60 = 2²·3·5; D₁ = 1, C₁ = 4, H(1) = 81 | Normalizations agree. | none |
| Supporting definitions: size, relation, tangent | empty S, size 0; P = X−2 at 2 and 3 | Constants of size 0 are −1,0,1, excluding 2; P has coefficient sum 3 ≤ 4 at size 2, evaluations 0 and 1, derivative 1 and tangent kernel {0} | A relation is distinguished from a polynomial not vanishing at the point. | none |
| Supporting place and shortness definitions | 1+i over 2 in ℚ(i); 3 over 3; x = u = 1 at infinity | step = log 2/2 and abs = 1/√2; abs(3) = 1/3 rather than norm-normalized 1/9; norm 1 ≤ exp(0) = 1, but 1 > exp(−1) | No missing residue-degree factor or complex square. | none |
| Empty and totalized definitions | empty coordinate/family types; d = 0; n′ = 0 | Tangent norm 0, family length sum 0; embedded degree-zero set empty; A(d,0) = 65536 | Correct total values; headline hypotheses exclude unwanted cases. | none |
| 14.1 wild and tame equality | √2, fourth root of 2, cube root of 3, ζ₇ | Absolute discriminants 8,2048,243,16807; bounds 2·2², 2³·2⁸, 3²·3³, 7⁵·7⁰ give those same values | Wild and tame cases retained. | none |
| 14.1 relative, identity, empty S | ℚ(ζ₈)/ℚ(i); L=K; Hilbert class field of ℚ(√−5) | log₂ root discriminants 2 ≤ 1+1/4+1 = 2.25; identity t ≤ t; 400^(1/4) = 20^(1/2) | Degrees positive; empty S gives equality. | none |
| 14.2 lcm/factorial and cutoff | n = 1,2,3,4,6; n = 1092,1093 | lcm 1,2,6,12,60 versus factorial 1,2,6,24,720; log(n!)−6n = −0.206459, +0.790222 | Equality range and threshold agree. | none |
| 14.2 comparisons | ζ₇; splitting field of X³−2; n=2,m=6 | Sharp/Serre Galois log bounds 9.72955/20.4801 and 23.8682/19.7094; (d) compares 1.38629 ≤ 12.8959 | Neither Galois bound dominates the other. | none |
| 15.1(i)–(iv) | N = 1,2,10 | D = 1,1,3; log₂H = 6.339850,6.339850,68.540129; lower = 0,0.32,11.730612; upper = 54,128,505.334153 | Bounds hold; monotonicity need not be strict. | none |
| 15.1 large inputs | N = 10⁶,2¹⁰⁰,2⁴⁰⁰ | D = 17,81,324; log₂H = 8535.864178,876544.608212,55281371.884317; lower = 2533.812139,320000,20480000; upper = 24117.444233,2185454,130901654 | Cubic scale agrees. | none |
| 15.2 theorem and repaired Check | d=2,m=6; A algebraically closed, ℝ, ℚ | N₂(6)=24 and log₂H(24)=146.142509 in all cases; cardinalities 8,4,1; maximum absolute discriminants 24,24,1 | Exact counts now match their ambient hypotheses; the common bound holds. | previous F01 repaired |
| 15.2 boundary and repaired example | d=1 or m=1; d=2,m=30 in a closure and in ℚ | Boundary count 1 ≤ H(1)=81; at m=30 the counts are16 and1; N₂(30)=120, log₂H=436.969589 | The example now explicitly requires a closure; the upper bound does not. | repaired |
| 15.3(a)–(c) | N=1; L³=8Y; excluded n′=0,N=10 | H(1)=81 < A(d,n′) for n′≥1; lower log₂H ≥ 2.56Y versus comparison ≤ Y+4Y^(1/3); for n′=0, log₂A=16 < 68.540129 | Strict threshold and n′≥1 essential. | none |
| 16.1 image group | ℚ; nonnormal cubic; cyclic cubic; biquadratic field | (#embeddings,#G_K) = (1,1),(3,6),(3,3),(4,4); Aut(ℚ(∛2)/ℚ) has order1, not6 | Normal-closure action is the intended group. | none |
| 16.2 quartic/prime-degree cases | C₄,V₄,D₄,A₄,S₄; C₅,D₅,F₂₀,A₅,S₅ | Minimum indices 2,2,1,2,1 and 4,2,2,2,1; a 3-cycle has index2, not3 | Both directions agree with cycle counts. | none |
| 16.2 nonabelian regular actions | S₃,Q₈,C₉ | Minimum n−n/p = 6−3=3, 8−4=4, 9−3=6 | Least-prime rule holds beyond cyclic groups. | none |
| 17.1 five forms | d=0,1; ε<0; even squarefree m | d=0: count0, C=0; d=1: count1, forcing ε≥0 for Ram/Malle and ε≥−1 for Bdd; #U(2,m)=4,8,16,32,64 as m=2,6,30,210,2310 | Uniform quantifiers and zero-exponent exclusions work. | none |
| 17.2 conditional bound | C₃,n′=2; S₃,n′=1; regular S₃,n′=24 | Exponents 1/2+1/2=1; 1+1=2; 1/3+1/24=3/8 | Exactly Part II §13.4 after specialization. | none |
| 17.3 equivalence | d=1 and3 | At d=1 count1 ≤ X^(1/a+ε), group list empty; at d=3 minimum indices1,2,1 give exponents1,1/2,1 | Finite sum 1+Σmax(c_G,0) is independent of a. | none |
| 18.1 exact quadratic counts | m=1,2,3,6,30; D=8; X=10,10000 | #U=1,4,2,8,16; two fields at absolute discriminant8; 7 fields including ℚ at X=10 ≤20; 6086 quadratic fields at10000 | Dyadic and sign cases retained, with algebraically closed A. | none |
| 18.2 given discriminant | D=23; ε=3/4 | One quadratic plus three embedded cubics =4; δ=1/4 gives exponent1/2+δ=3/4 | Representative factor at most3 and δ>0 respected. | none |
| 18.3 exact count and bounds | D′=−23,−3,−4; h₃=9 at −3299 | At −23: 3(3−1)/2=3 <45.111906 and ≤9.469624; at −3,−4 count0; at −3299, h₃=9 and count12 <1395.954073 and ≤249.597101 | Factor three and strict bound correct; class-group input independently verified below. | none |
| 18.3 square/sign controls | cyclic cubic conductors7,9,13; cyclic quintic; ∛2 | 49=7²,81=9²,169=13²,11⁴=121²; −108 is nonfundamental and its quadratic resolvent has h₃=1, falsely giving0 if the hypothesis were omitted | Fundamental discriminant and Galois hypotheses necessary. | none |
| 18.4 bounded discriminant | n=2,3,4,5,6 | Schmidt exponents1,1.25,1.5,1.75,2; total low-degree asymptotics replace first four by1; at6, ε=1 | Degree summation gives the claimed ranges. | none |
| 18.5 index restriction | d=3,a=1,2,3 | a=1 all fields, exponent1; a=2 only ℚ and cyclic cubics, exponent1/2; a=3 only ℚ, count1 ≤ X^(1/3) | One maximum of three constants suffices. | none |
| 18.6 torsion | ℚ(√−5), l=2; l=1; genus examples | 2≤4²·20=320; Bordellès bound=26.7946; l=1 count1; two-torsion values at −15,−84,−420,−5460 are2,4,8,16 | Class-number bounds and logarithm absorption give the stated ranges. | none |

Additional independent arithmetic checks settle the earlier class-group question. The reduced forms of discriminant −23 are (1,1,6), (2,−1,3), (2,1,3), giving h₃=3 and three embedded cubic fields. Reduced-form enumeration at −31,−59,−83,−107 likewise gives order3. Composition at −3299 gives one identity, eight elements of order3 and eighteen of order9: the group is C₃×C₉. At −4027 it gives one identity and eight elements of order3: the group is C₃². Thus both have h₃=9 and twelve embedded cubics. These computations use reduced triples (a,b,c), discriminant b²−4ac, and reduction of the powers (a^k,B,(B²−D)/(4a^k)); B lifts b modulo 2a to a root modulo 4a^k. All nonprincipal triples in these examples have gcd(a,b)=1, so that lift is unambiguous. Independently enumerating signed fundamental discriminants with absolute value at most10000 gives6086 quadratic fields.

For F=ℚ(√229), the Minkowski ideal bound is √229/2=7.566373 (`NumberField.minkowskiNormBound` and `NumberField.exists_ideal_in_class_of_norm_le`, `Mathlib/NumberTheory/NumberField/ClassNumber.lean`, lines64 and92). With ω=(1+√229)/2, the polynomial is X²−X−57. Its roots modulo2,3,5,7 are respectively ∅,{0,1},{2,4},∅. Therefore prime ideals above3 and5 generate the class group. Put P=(3,ω−1), Q=(5,ω−4). The elements ω+5 and ω+6 have norms −27 and −15 and give P³ principal and P̄Q principal, so Q has the same class as P. Finally η=(15+√229)/2 is a unit of norm−1. If an integral element had norm±3, multiplication by a power of η would bound both real conjugates in absolute value by √(3η). Writing it as (x+y√229)/2 would give |y|≤2√(3η)/√229=0.888541<1, hence y=0, inconsistent with norm±3. Thus P is nonprincipal and h(F)=3, verifying the real quadratic Check as well.

For §15.1, the actual route was checked as well as examples: x > 0.8L+0.9 and D ≥ floor x yield the lower cubic bound for L≥1; the upper polynomial is 1.5L³+7.5L²+16L+12 ≤ 2(L+3)³. For §14.1, the tame sum is n−Σf ≤ n−1; the wild sum over each rational p is bounded by n[K:ℚ] floor(log_p n) log p. These arguments use all primes and positive degrees. For §17.3, finitely many group representatives and nonnegative chosen constants give uniformity in a. For §18.3, odd-order translations are even, making the determinant rational and integral, hence an integer square. The repaired Checks use the same ambient hypotheses as the exact multiplicity result supplying them.

**Source verification.** All three manifest works were readable; none is marked unverified, waived or uncertified. The LSABC26 README, Statements.lean, Discriminant/Bounds.lean and TangentVectors/Main.lean were read at the recorded commit. They were already available under the same source key. No source entry was changed or added. Printed pages, not extraction page indices, were used for Serre; Klüners is explicitly the arXiv v1 numbering.

| sampled section | locator opened | support and hypotheses |
|---|---|---|
| 14.1 | serre1981 §1.2 Proposition2 and corollary, pp.127–128; §1.3 proof of Proposition4, (5), p.129; LSABC26 Bounds, `IsUnramifiedOutside.log_rootDiscr_le` and `differentExponent_le_ramificationIdx_mul` | Relative local bounds and the coarser global form are present. The floor and retained tame sum are explicitly new deductions. Serre extraction187–207,235–245; LSABC26 Bounds81–94,162–167. |
| 14.2 | serre1981 Propositions4–6, pp.128–130; LSABC26 Bounds, `IsUnramifiedOutside.natAbs_discr_le` | Arbitrary and Galois hypotheses kept distinct. LSABC26’s base3 bound is correctly called weaker. |
| 15.1 | Pinned definitions `rankOfDiscrBdd`, `coeffBoundOfDiscrBdd`, `hermiteCountBound`; README route | No external theorem is attributed here. The exact numerical refinement is the roadmap’s derivation; checked above. |
| 15.2 | LSABC26 Statements, `card_numberFields_unramified_outside_explicit`, extraction791–795 | Comparator only; d arbitrary, n,m positive, prime-support condition and tower correct. The new unconditional H bound is not attributed to this source. |
| 15.3 | LSABC26 Statements, `card_numberFields_discr_le_explicit`, extraction743–746 | Real X≥1, degree cutoff, tower and exponent1+1/n agree. |
| 16.1 | kluners2005 §1 opening, p.1; LSABC26 `malle_upper_bound` docstring, extraction748–754 | Normal-closure permutation group and embedded convention supported; arbitrary ambient A is supplied by the library route. |
| 16.2 | kluners2005 Definition1.1, p.1; same LSABC26 docstring | All orbits, including fixed points, are counted; identity excluded from the minimum. |
| 17.1 | LSABC26 Statements, the five nonexplicit forms, extraction722–795 | Hypotheses match. Source’s possible dependence of C on a is expressly distinguished from this roadmap’s uniform formulation. |
| 17.2 | LSABC26 `malle_upper_bound_explicit`, extraction762–766 and preceding docstring; kluners2005 Conjecture1.3, p.1 | Source supplies index count; group bound is the stated deduction. Strong asymptotic conjecture is not asserted as a theorem. |
| 18.1 | LSABC26 four explicit field-count propositions, extraction743–795 | Comparators only; quadratic proof supplied by ArithmeticStatisticsPartV §3.3 and fundamental discriminants. |
| 18.2 | LSABC26 `card_numberFields_discr_eq`, extraction770–773 | Comparator permits ε>0; unconditional claim correctly limited to ε>1/2 through its supplier. |
| 18.3 | LSABC26 `card_numberFields_discr_eq_explicit`, extraction776–779 | Comparator only. Exact formula comes from ArithmeticStatisticsPartV §3.3; its hypotheses and the class-number suppliers were opened. |
| 18.4 | LSABC26 bounded-discriminant propositions, extraction737–746 | Comparison distinguished from the low-degree and Schmidt deductions. |
| 18.5 | LSABC26 `malle_upper_bound`, extraction748–759 | Cyclic cubic input and the three cases are separate unconditional deductions. |
| 18.6 | LSABC26 torsion propositions, extraction722–733 | l≥1 and B(d,l,n)=A(dl+1,n) agree. Unconditional exponent ranges use the named class-number bounds. |

The additional headline §17.3 was checked against Klüners Definitions1.1–1.2 and Conjecture1.3, p.1, and its finite-partition route. The short-tangent condition was compared with LSABC26 TangentVectors/Main, `hasBoundedHeightRelation_or_hasShortFamily` (extraction295–300), including standing conditions234–236. Here it is a fully specified assumption, not a purported proof of that source theorem.

**Library and ownership audit.** The following principal declarations and their contexts were opened at the pins. Existing counts and generic actions remain inputs; no complete duplicate of a headline was found.

| object | pinned file and line | result |
|---|---|---|
| Root discriminant and Hermite degree/finiteness | `Mathlib/NumberTheory/NumberField/Discriminant/Basic.lean` 80,276,335,340,346,497 | Native rootDiscr, degree bound, and finite-dimensional-subfield carrier match. |
| H and its coefficient bound | `TauCeti/NumberTheory/EffectiveBounds/HermiteCount/Basic.lean` 78,172,200,216 | Existing cardinal bound and monotonicity, but no cubic-log size theorem. |
| Unramifiedness | `Mathlib/RingTheory/Unramified/Locus.lean` 101 | Quantifies over all primes above the ideal, not only a selected prime. |
| Different and fundamental identity | `Mathlib/RingTheory/DedekindDomain/Different.lean` 973; `Mathlib/RingTheory/RamificationInertia/Basic.lean` 76; `TauCeti/NumberTheory/NumberField/LocalGlobal/Different/Wild.lean` 47 | Separability, finite-flat domains and number-field hypotheses cover use. |
| Tower and factorial discriminant bounds | `TauCeti/NumberTheory/NumberField/Discriminant/Tower.lean` 41; `Discriminant/Basic.lean` 100; `Discriminant/RamifiedSupport/Basic.lean` 61,72; `RamifiedSupport/Hermite.lean` 122 | Existing factorial bound differs from the new floor-log refinement. |
| lcm, floor and factorial estimates | `Mathlib/NumberTheory/Chebyshev.lean` 210,310; `Mathlib/Data/Nat/Log.lean` 61; `Mathlib/Data/Nat/Choose/Factorization.lean` 42; `Mathlib/Analysis/SpecialFunctions/Stirling.lean` 64,164,256 | Normalizations and positive-degree applications agree. |
| Action on embeddings | `TauCeti/Algebra/GroupAction/AlgHom.lean` 36; `TauCeti/FieldTheory/Normal/Embeddings.lean` 112,154 | Postcomposition, transitivity under normality, faithfulness when images generate. Pretransitivity alone does not assert nonemptiness. |
| Arbitrary algebraically closed ambient | `TauCeti/FieldTheory/IsAlgClosed/Automorphism.lean` 133; `Mathlib/FieldTheory/AlgebraicClosure.lean` 38,182; `Mathlib/FieldTheory/IsAlgClosed/Basic.lean` 420 | Normal-subfield automorphisms extend even in transcendental ambient extensions. |
| Embeddings, roots, normal closure | `Mathlib/FieldTheory/PrimitiveElement.lean` 208,359; `Mathlib/FieldTheory/Normal/Closure.lean` 51; `Mathlib/FieldTheory/PolynomialGaloisGroup.lean` 204,212; `TauCeti/FieldTheory/GaloisGroups/NormalClosure.lean` 53,67; `GaloisGroups/Embeddings.lean` 70 | Finite separability, splitting and action compatibility match. |
| Numberings and group indices | `TauCeti/Algebra/GroupAction/PermutationRepresentation.lean` 83,126,167; `Mathlib/Algebra/Group/End.lean` 329; `Mathlib/GroupTheory/Perm/Closure.lean` 110; `Perm/Cycle/Type.lean` 52,493; `GroupAction/Quotient.lean` 184 | Conjugacy and prime-degree/full-support hypotheses present. |
| Square discriminant | `Mathlib/NumberTheory/NumberField/Discriminant/Defs.lean` 42; `Mathlib/RingTheory/Discriminant.lean` 144; `Mathlib/LinearAlgebra/Matrix/Determinant/Basic.lean` 220; `Mathlib/FieldTheory/Galois/Basic.lean` 106,354 | Determinant square, sign and rational fixed-field step available. |
| Fundamental discriminants and class numbers | `Mathlib/NumberTheory/FundamentalDiscriminant.lean` 44,63; `Mathlib/NumberTheory/NumberField/ClassNumber.lean` 79; `TauCeti/NumberTheory/EffectiveBounds/ClassNumber/Basic.lean` 80 | Signed fundamental discriminant, wide class group and bound h≤4^nD. |
| Towers and cardinality counterexample | `TauCeti/Data/Nat/Tower.lean` 34,53; `Mathlib/Data/Set/Card.lean` 1385 | Tower convention correct; `Set.ncard_le_one_of_subsingleton` distinguishes the rational ambient from an algebraic closure. |

Searches by the objects H, floored wild bounds, and actions on embeddings were made in the pinned libraries, board packages, main roadmaps and available open-roadmap heads. The package is not a second copy of a roadmap on main. The overlap data list no competing change, removed cited id or supplier-addition collision. The three self-owned additions are appropriately retained here: their intended homes are the open Part II, completed EffectiveBounds, and the base’s embedding-index layer, respectively. Their current statements do not re-plan those suppliers’ already owned results.

Overlap check: read PolynomialGaloisGroupsPartIII (main and open pull request #5447), EffectiveCountsOfNumberFieldsAndClassGroupTorsion, ArithmeticStatisticsPartV and NumberFieldEnumeration. Generic root/permutation actions belong to completed PolynomialGaloisGroups and Tau Ceti; #5447’s README summary and scope own degree-six-through-eleven classification, radical theory, Kummer comparisons and arithmetic equivalence; they do not supply this package’s arithmetic index/count comparison. The base owns Ind, U, A and 𝒮; ArithmeticStatisticsPartV owns Malle’s invariants and input field counts; completed EffectiveBounds/Tau Ceti owns H; NumberFieldEnumeration owns Hunter and canonical-polynomial refinements. This package owns the additional size and comparison theorems. No competing owner was found in those scopes.

**Suppliers and direction.** Part II was resolved to `packages/EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII/design/README.md`, including §§8.3,9.1,10.1,12.2,12.3,13.1–13.6. It is an existing board design, earlier in `merge-order/ORDER.txt` (134 versus 317); its absence from main/open-roadmap indexing is not nonexistence. Main suppliers were opened at `a47988c64e2e`. The following table records every cross-roadmap citation in the prerequisite lines of §§14.1–18.6. Main README locations refer to `TauCetiRoadmap/<cited supplier>/README.md`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 14.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | main README72 | yes | Unramified-outside convention and discriminant prime-support criterion; relative different estimates come from the separately cited libraries. |
| 15.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | main README72 | yes | U(d,m), prime-support criterion and degree-one boundary; the exact-count examples now state their stronger ambient hypothesis. |
| 15.3 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | main README72 | yes | A(d,n′) and its tower normalization. |
| 15.3 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §3.1 | main README375 | yes | Defines 𝒮 for the conditional comparator; the inequalities for H themselves do not assume it. |
| 16.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 | main README46 | yes | Postcomposition action on embeddings and its index. |
| 16.1 | ArithmeticStatisticsPartI §0.7 | main README1083 | yes | Embedded finite-dimensional intermediate fields and their embedding multiplicities. |
| 16.1 | ArithmeticStatisticsPartIV §3.1 | main README39 | yes | Galois restriction is conjugacy of the image action on embeddings; the normal-closure comparison is developed here using the cited libraries. |
| 16.1 | ArithmeticStatisticsPartV §3.9 | main README1025 | yes | Transitive permutation-group convention for Malle counts. |
| 16.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 | main README46 | yes | Ind(a) is the condition that each automorphism index is zero or at least a. |
| 16.2 | ArithmeticStatisticsPartV §3.9 | main README1025 | yes | Permutation index counts all orbits; ind(G) minimizes over nonidentity elements. |
| 17.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 | main README46 | yes | Ind(a), Ind(1) for every field, and the degree exclusions. |
| 17.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | main README72 | yes | U(d,m) and its discriminant-support characterization for m≥1. |
| 17.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §3.1 | main README375 | yes | Exact proposition 𝒮 used when describing the conditional forms. |
| 17.1 | ArithmeticStatisticsPartI §0.7 | main README1083 | yes | Embedded-field carrier, discriminant ordering and finite bounded-discriminant sets. |
| 17.1 | ArithmeticStatisticsPartIV §3.1 | main README39–103 | yes | Wide class-group torsion statistic h_l(K), including the identity class. |
| 17.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 | main README46 | yes | Index condition and range; applied via §§16.1–16.2. |
| 17.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | main README72 | yes | Tower constant A. |
| 17.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §3.1 | main README375 | yes | Exact short-tangent hypothesis 𝒮. |
| 17.2 | ArithmeticStatisticsPartV §3.9 | main README1025 | yes | ind(G), a(G), embedded Z and weak upper clause. |
| 17.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §13.4 | board design README684 | yes | Under 𝒮, degree≤d, a,n≥1, X≥1; substitute d=n, a=ind(G), n=n′. |
| 17.3 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 | main README46 | yes | Index condition and the fact that ℚ satisfies every Ind(a). |
| 17.3 | ArithmeticStatisticsPartI §0.7 | main README1083 | yes | Embedded-field counting convention and multiplicities. |
| 17.3 | ArithmeticStatisticsPartV §3.9 | main README1025 | yes | Embedded Z, a(G), and the upper clause of MalleWeak; only that upper clause enters the equivalence. |
| 18.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 | main README46 | yes | Degree-two fields fail Ind(a) for a≥2, while ℚ satisfies every Ind(a). |
| 18.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | main README72 | yes | U(d,m), discriminant prime support, and A(d,n′). |
| 18.1 | ArithmeticStatisticsPartV §3.3 | main README288–294 | yes | Quadratic fields correspond to fundamental discriminants other than 1; each has one embedded representative in an algebraically closed ambient field. |
| 18.2 | AnalyticNumberTheoryPartII §5.7 | main README794–824 | yes | Degree-at-most-three relative discriminant count; at base ℚ the discriminant and h₂ factors are 1, and δ=ε−1/2>0. |
| 18.2 | ArithmeticStatisticsPartI §0.7 | main README1083–1126 | yes | Each degree-at-most-three class has at most three embedded representatives. |
| 18.3 | ArithmeticStatisticsPartV §3.3 | main README224–294 | yes | Cubic fields of a quadratic fundamental discriminant form (h₃−1)/2 isomorphism classes; quadratic resolvent and fundamental-discriminant conventions agree. |
| 18.3 | ArithmeticStatisticsPartI §0.7 | main README1083–1126 | yes | Each non-Galois cubic class has three embedded representatives in algebraically closed A. |
| 18.3 | ArithmeticStatisticsPartIV §3.1 | main README39–103 | yes | h₃ is wide three-torsion and divides the class number. |
| 18.3 | ExplicitNumberFields §5.3 | main README2108–2141 | yes | Bordellès' unconditional bound at degree two gives h≤2√D log D. |
| 18.3 | ImaginaryQuadraticClassNumber §2.3 | main README521–531 | yes | For negative fundamental D other than −3,−4, h(D)≤√|D|(1+log|D|)/π. |
| 18.4 | ArithmeticStatisticsPartV §3.28 | main README1762–1783 | yes | Schmidt's count for each degree n≥2 has exponent (n+2)/4. |
| 18.4 | ArithmeticStatisticsPartV §3.35 | main README2583–2605 | yes | Positive linear asymptotics for all fields in each degree 2–5, including nonsymmetric Galois types. |
| 18.4 | ArithmeticStatisticsPartI §0.7 | main README1083–1126 | yes | Conversion from classes to embedded fields multiplies each contribution by at most its degree. |
| 18.5 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 | main README46 | yes | Degree exclusions leave only ℚ when a≥3 and degree≤3. |
| 18.5 | ArithmeticStatisticsPartV §3.29 | main README1839–1862 | yes | Cyclic-prime bound at p=3 gives O(X^(1/2)). |
| 18.5 | ArithmeticStatisticsPartI §0.7 | main README1083–1126 | yes | A cyclic cubic class has one embedded representative. |
| 18.6 | ArithmeticStatisticsPartIV §3.1 | main README39–103 | yes | h_l(K) counts wide l-torsion and divides h_K for l≥1. |
| 18.6 | ExplicitNumberFields §5.3 | main README2108–2141 | yes | Unconditional regulator-free bound in every degree n≥1; logarithm absorption yields each ε>1/2 at bounded degree. |
| 18.6 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | main README72 | yes | B(d,l,n′)=A(dl+1,n′) and its tower normalization. |

Other supplier citations were resolved as follows; paths in this table are under `TauCetiRoadmap/` unless identified as board design.

| cited supplier and sections | file and lines read | uses checked |
|---|---|---|
| Base §§1.1,1.2,3.1 | `EffectiveCountsOfNumberFieldsAndClassGroupTorsion/README.md` 46,72,375 | Embedding index, degree exclusions, U, A, B and 𝒮. |
| Part II §§8.3,9.1,10.1,12.2,12.3,13.1–13.6 | board design README351,395,429,589,608, Layer13 | Relative minima, coarse root bound, implications, ten conditional comparisons; no reverse supply. |
| ArithmeticStatisticsPartI §0.7 | `ArithmeticStatisticsPartI/README.md` 1083–1126 | Arbitrary characteristic-zero carrier; algebraic closedness required for exact multiplicity n/#Aut. |
| ArithmeticStatisticsPartIV §3.1 | `ArithmeticStatisticsPartIV/README.md` 39–103 | Galois-group restriction and wide class-group torsion. |
| ArithmeticStatisticsPartV §§3.3,3.9,3.26,3.28,3.29,3.35 | `ArithmeticStatisticsPartV/README.md` 224,1025,1417,1762,1839,2583 | Quadratic/cubic formula, Malle invariants, thin groups, Schmidt, cyclic primes, Galois comparisons and total degrees2–5. |
| AnalyticNumberTheoryPartII §5.7 | `AnalyticNumberTheoryPartII/README.md` 794–824 | Specialize relative field count and class bound to base ℚ; representative factor≤3. |
| ExplicitNumberFields §§0.7,5.3 | `ExplicitNumberFields/README.md` 730,2108–2141 | Galois discriminant comparison and regulator-free class-number bound, including degree1. |
| ImaginaryQuadraticClassNumber §2.3 | `ImaginaryQuadraticClassNumber/README.md` 493–531 | h(D)≤√|D|(1+log|D|)/π outside −3,−4. |
| EffectiveBoundsPartII §§0.3,5.6 | `EffectiveBoundsPartII/README.md` 92,659 | Independent short integers, not an integral basis; eventual cubic-log degree exponent with n>Q≥3. |
| NumberFieldEnumeration §1.3 | `NumberFieldEnumeration/README.md` 246 | Hunter’s admissible Γ and nonrational integral element. |
| ArithmeticGaloisDuality §R02.3.1; FaltingsFinitenessAndIsogenyTheorems §R28.1.4 | their READMEs1411 and290 | Finite-prime ramification convention and qualitative Hermite finiteness; no explicit count claimed. |

The prescribed checks on the untouched README returned:

```text
depcheck: 55 roadmaps, 193 edges, 0 problem(s)
sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD or CYCLE appeared. Both commands were run again on the current README. No tooling or merge order was changed.

Downstream use: sharp relative discriminant bound, 5 clauses: number fields L/K and positive degrees → native NumberField/finrank; finite S and unramifiedness → Finset HeightOneSpectrum and Algebra.IsUnramifiedIn; root discriminants → Mathlib rootDiscr; tame coefficient → §14.1 and the fundamental identity; floored prime sum → §14.1 and Nat.log/primeFactors. The exact conclusion is Suggested.lean238.

Downstream use: conditional explicit Malle upper bound, 6 clauses: algebraically closed characteristic-zero A → native instances; 𝒮 → base§3.1 and ShortTangentStatement; transitive nontrivial G → subgroup/action predicates and §16.1; embedded Z → §17.2 and ArithmeticStatisticsPartV§3.9; a(G) → §16.2; uniform explicit constant → Part II§13.4 and §17.2. Suggested.lean340 has all six clauses and the prerequisite is now listed.

Downstream use: unconditional restricted-ramification count, 5 clauses: arbitrary characteristic-zero A → native Field/CharZero; finite-dimensional degree≤d fields → embeddedFields and base§1.2; restricted primes with m≥1 → fieldsUnramifiedOutside; N_d(m) cutoff → §§14.1,15.2; finiteness and explicit bound → Mathlib Hermite finiteness, Tau Ceti H and §15.1. Suggested.lean272 states both bounds. The repaired Check now agrees with this interface without narrowing it.

**Wording, arrangement and scope.** Fourteen externally cited section passages, including §18.1, the headline §17.3, and five Lean docstrings (root bound, tower constant, unramified count, weak upper clause and 𝒮) were compared with the source passages. No distinctive copied prose or reused table was identified. The shared formulas and standard terms do not constitute copied expression. The LSABC26 NumberFields ordering is torsion, bounded discriminant, Malle, fixed discriminant, restricted ramification; the roadmap’s layers do not track that order or its repository layout. The dependency chains 14.1→15.2, 16.1→16.2→17.2/17.3, and 17.1→18 explain the principal arrangement.

Source independence: 20 passages compared with 3 sources; no copied expression identified. Largest share LSABC26, 15 of 22 explicit locator occurrences before References, excluding the source-convention introduction. Its README layout and NumberFields statement sequence were compared: the roadmap’s arrangement is independent.

Research link: Serre (1981), §1, develops discriminant estimates for effective Chebotarev applications. Klüners (2005), §§1–2, studies Malle’s counts and their cyclotomic obstruction. These source passages connect the relative estimates and group-count comparisons directly to research number theory.

Scope: POSSIBLY OUT OF SCOPE — The field is number theory. Serre’s Publications mathématiques de l’IHÉS 54 (1981) is verified from the scan; Klüners’ Comptes Rendus Mathématique 340 (2005) from Numdam. LSABC26 is an unrefereed formalization. Decision 1 covers results carried by the specified original developments; the new 0.32/2 Hermite estimate is explicitly this roadmap’s derivation, with no established refereed statement or decision coverage. Its lowest rung directly uses existing formalized number-field arithmetic.

The [Numdam publication record](https://www.numdam.org/item/CRMATH_2005__340_6_411_0/) verifies Klüners’ venue and pages. The scope question is about the project’s publication criterion for the new refinement, not whether discriminant counting is mathematics. It changes neither the finding count nor the verdict.

## Not verifiable

- The exhaustive grids claimed in §15.1 and the enumeration of every two-generated subgroup of S₃,S₄,S₅ were not rerun. Selected numerical values, cycle-type witnesses and the analytic routes were checked; those exhaustive computations are not proof inputs.
- LSABC26’s imported proofs were not compiled or exhaustively audited. Its named statements and standing hypotheses were read; 𝒮 remains an explicit assumption here.
- The supplied semantic-library-search results included unavailable responses. Direct pinned-source and roadmap searches were used; no claim of an exhaustive semantic equivalence search is made.
- No refereed statement of the new numerical Hermite refinement was identified in the cited works. The package author was not identified in the supplied materials, so a personal-authorship comparison could not be completed.

Automatic checks set aside as false positives: the unresolved Part II §10.1 index lookup is resolved by the existing board design’s §10.1, line429. Its §13.4, line684, also supplies the prerequisite discussed in the previous format note. No diagnostic from this round’s actual dependency or section check was set aside.

## Source issues

- none

## For the human reviewers

- §15.1’s numerical Hermite refinement is explicitly new and has no identified refereed statement. Decision 1’s coverage of this refinement was not established; decide its status under the publication criterion.
- LSABC26’s README declares Apache 2.0 except where noted. Precise attribution/reuse obligations for the source-derived short-tangent definitions in Suggested.lean63–172 were not audited.
- The package author is not identified in the supplied materials, preventing comparison with the authors and owners of the cited developments.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "47574211f63c8a35da7a3666840f66482dc23a3b", "job": "REV-PKG-EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII~3", "model": "gpt-6-astra", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-30"} -->
