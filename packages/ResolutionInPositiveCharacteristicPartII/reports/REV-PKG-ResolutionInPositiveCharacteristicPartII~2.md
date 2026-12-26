<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45761#issuecomment-8081107801 -->
Review (codex) of 0d01f83

Verdict: accepted

**Source independence:** 21 passages compared with 2 sources: the 15 sampled passages, five further passages in §§2.2, 3.6, 4.7, 8.3 and 9.2, and Tei03's graded-ring passage. No copied expository passage or reused table was identified. OAI26lib has the largest share: 47 explicitly marked locator groups in the body, against one Tei03 reference entry with two locators. OAI26lib's module organization and Tei03's contents were compared. The needed edges §2.2→§9.2, §3.5→§8.2→§8.3, Layers 4→5→§8.3, and §6.2→§8.3→§9.2 explain the order; the layers do not traverse Tei03's chapters or an independent run of source modules.

**Research link:** The README connects these implications to positive-characteristic graded affine and log resolution. OpenAI (2026), G/AffineResolution.lean and G/MarkedAlgebra/Orbit.lean, carry the terminal constructions. Teissier (2003), §2.3 and Proposition 3.5, supplies the associated-graded valuation background. The stated downstream goals are divisor classes over finite fields and function-field BSD, conditional as filed.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried”, covers the unrefereed OpenAI mathematics collection here. The opened weight, finite-cover, affine-resolution and resolving-centre modules carry these targets and notions. The field is algebraic geometry and valuation theory; the pinned valuation, p-basis and differential APIs supply its base, and the README identifies its resolution-theoretic use.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** The previous blocking finding is repaired: the cusp Check now excludes the zero denominator from its strict inequality. The source sample, adversarial computations, supplier checks and Lean elaboration support acceptance. One small correction remains for colliding supplier section numbers; there are no findings and no format notes.

## C01 — Two supplier additions need renumbering when their earlier adders merge.

The ids in `packages/ResolutionInPositiveCharacteristicPartII/additions.json` collide with different additions at open heads. Pull request 7897 defines DerivedDeRhamCohomology §0.27 as “p-bases of local rings and regularity over a perfect field” (`TauCetiRoadmap/DerivedDeRhamCohomology/README.md`, line 410). This package's §0.27 contains further p-basis theory and uses that earlier section by title. Pull request 8690 defines LocalFieldsRamificationPartII §5.7 as “Overrings and convex subgroups” (`TauCetiRoadmap/LocalFieldsRamificationPartII/README.md`, line 1386); this package uses §5.7 for graded rings.

The second to merge renumbers its addition and its citations, preserving both subjects. The repair correctly leaves the next free ids on main in place for the port to reconcile. This is the previous nonblocking correction, not an unresolved mathematical dependency or a request to renumber ahead of main.

## Verified sound

### Previous finding and repair

**F01 (called R01 in the previous review's tables): repaired.** The second Check of §8.2, `packages/ResolutionInPositiveCharacteristicPartII/README.md`, line 637, now says “every nonzero homogeneous denominator d” and explicitly records “The zero denominator has tilt_x(0) = W(0) = ⊥.” The added justification is also correct: C₀(1)=1 puts d in A, and C₀(t²)=t rules out a nonzero constant denominator. Thus d=c·t^a, c≠0, a≥2, and tilt_x(d)=a−aε<a. The computations below test the changed passage, including its zero case.

The same pattern was checked in §§3.1, 3.6, 4.2, the route of §8.2, §8.4 and the end-to-end cusp example. Section 3.1 permits a zero denominator but requires a frame's denominator to be nonzero; §3.6 asks for a denominator outside an ideal; §4.2 explicitly uses a nonzero denominator; the later frame and list arguments retain their nonzero conditions. No recurrence was found. C01 remains a port correction, as the repair explains. There were no maintainer notes.

### Coverage and acceptance signatures

Read all 36 numbered sections in nine layers, five supplier prose units, seven supplier target theorems, the 42 top-level declarations of `Suggested.lean`, metadata, sources and the eleven numbered sections of the filed text. For untouched material, the previous review's rows with computed values were retained as evidence and checked against the present statements; the fifteen new sampled targets and the repaired passage were examined again. No uncomputed “sound” summary was used to certify a section.

The package extends the base resolution roadmap; it does not re-plan a roadmap on main. No bound on dimension, restriction to selected primes, computational algorithm, admitted data definition, empty placeholder condition or `set_option` occurs in its proposed Lean text. The five supplier units are general statements, with their prerequisite sections and routes. Their locations follow the last existing units on main: DerivedDeRhamCohomology §0.26, SaturationAndQuantifierElimination §3.4, LocalFieldsRamificationPartII §5.6, and DefectOfValuedFields §§2.6 and 8.4. `topic = "math.AG"` and `core = true` fit the mathematics.

The three headline theorems are all statable and all present:

| README headline | Lean declaration and line in Suggested.lean | hypotheses retained |
|---|---|---|
| §2.2(b), weight of a finite multigrading | `Weight.exists_of_grading`, 219 | finite J; field algebra; fraction field; actual grading; exact homogeneous locus |
| §8.3, finite frame cover given SR | `exists_valuationFamily_hasFiniteCover`, 532 | perfect k; prime p; characteristic p on K; essentially finite type; SR; marked algebra |
| §9.2, GAR from SR and RC | `gar_of_simultaneousRefinement_of_resolvingCentres`, 557 | perfect k of prime characteristic; both named statements; full GAR predicate |

The supporting definitions have real bodies on native carriers. In particular, the common-maximum relation has constructors, Cartier coefficients come from the pinned p-monomial basis, and `CartierFrame` carries a nonzero denominator. SR and RC are fully specified quantified propositions, not freely chosen predicates or assumptions containing GAR.

`lake env lean` on the package's `Suggested.lean`, run from the pinned content checkout, succeeded with exactly three warnings, all “declaration uses sorry.” No missing Tau Ceti object file needed building. Each supplier unit was appended to a copy of its supplier's main-branch `Suggested.lean`, with required imports in the header. All four resulting files elaborated with only `sorry` warnings; the two DefectOfValuedFields units were checked together. No supplier file was changed.

A fresh `#check @name` pass inspected all 42 declarations. No required binder disappeared. The weight theorem retains `IsFractionRing`; the cover theorem retains perfectness, prime characteristic and essential finite type; GAR retains `CharP k p`. `CharP K p` transfers to k along its injective field algebra map. Finite sets of frames may equivalently be represented by a finite index type. The native definitions match the source's additive-log formulations, including zero's total logarithm being 0 only when a group-valued expression needs it.

All ten proposed sorried theorems (three here, seven in additions) were tried on copies with `simp`, `rfl` and `infer_instance`; none closed. Searches by object and inspection of the pin found no one-lemma `exact` replacement for a headline. None is a boundary calculation or a README Check. The library's `IsAlgebraic` concerns algebraic elements over a ring; `FormalMotion.IsAlgebraic` concerns the field generated by elements with eventually vanishing Taylor coefficients. The shared word is not duplicate ownership.

### Seeded source verification

All fifteen sampled locators were readable. There are no author-flagged unverified locators in the manifest. OAI26lib was read at commit 25d68c071b4859f800ddbe07a3d51f37830104d2. Its locators are module and declaration names, not printed theorem pages. G, S, LV, FR and VF below have the meanings given in the README's Conventions; numbers in this table are source-extraction lines for this report only. Standing variables and proof context were read with the declarations.

| sampled target | source opened | comparison |
|---|---|---|
| 1.2, value field and cuts | VF/Ultrapower.lean, `UltrapowerSpec`, `ValueField`, 32–58; VF/Embedding.lean 46–48, 212–233 | The ordered germ model, countable cut and countable infinitesimal embedding agree. General saturation is supplied by SQE §0.4; an infinitesimal embedding is not claimed to extend an arbitrary prescribed noninfinitesimal embedding. |
| 1.3, valuation rings as infinitesimal log valuations | LV/Center.lean, `exists_infinitesimal_of_subring`, 39–54, and `exists_dominating`, 95–119 | The finite-transcendence-degree case agrees. The more general countable-value-group clause is derived by embedding that group through §1.2, rather than attributed to a stronger source declaration. |
| 1.4, independent-symbol agreement | LV/AbhyankarExtension.lean, `eq_of_independent_symbols_on`, 411–421 | Comparison on the subalgebra, agreement on the finite tuple, independent symbols and the transcendence-degree bound are retained. |
| 2.1, weights | G/Weight/Basic.lean, `Weight`, `Homogeneous`, 36–67 and 67–130 | Real values, multiplicative leading part, coefficient laws and finite decomposition only on A agree. The restricted uniqueness claim is an additional argument, tested separately below. |
| 2.3, homogeneous generators | G/Weight/HahnEmbedding.lean, `exists_homogeneous_generators`, 355–393 | Finite type and the finite prescribed nonzero homogeneous set are present; 1 and that set are retained. |
| 3.1, Cartier coefficients and frames | FR/PBasis.lean, p-monomials, p-sum and inverse coefficients, 37, 94, 149–158; S/CartierFrame/Basic.lean 30–67; Denominators.lean 39–61, 99–125 | Bijective p-expansion defines the coefficients. A denominator can be zero; a frame's denominator cannot. The distinction is now respected in §8.2. |
| 3.5, homogeneous orthogonality | G/Weight/BasisShift.lean 39–75 | Homogeneous p-independent tuples are orthogonal. The larger-exponent statement carries the corresponding independence assumption. |
| 4.4, orthogonality from shifts | S/CartierFrame/Contraction.lean, `logVolumeBound_of_shift`, 146–165 | All coordinate shifts, their costs and the reverse inequalities are present; the bound is converted to orthogonality using §3.4. |
| 4.6, words and weighted values | S/FormalMotion/Word.lean, `Word`, `cost`, `degree`, `taylor`, `weightedValue`, 36, 141, 197, 416–430, 464–485 | Positive Taylor orders, summed degrees/costs and rightmost-first composition agree. A zero Taylor coefficient has weighted value ⊥. |
| 5.1, orbit valuations and families | S/FormalMotion/Orbit.lean, `IsOrbit`, `isOrbit_orbit`, 54, 337–350, 365–407; OrbitFamily.lean 43–48, 113–136 | The maximum is attained; the uniform degree bound is chosen before the family parameter. Leastness, contraction and extension to fractions have the required hypotheses. |
| 5.3, frames carried back | S/CartierFrame/OrbitTransfer.lean 391–410 | The uniform orbit family, finite alphabet, domination, contraction and finite adapted starting cover agree. The transferred frames need not be the same frames. |
| 6.1, extension data | S/Extension.lean, `ExtensionData`, `Refines`, 53–84 | The finite marks, contractions, algebraicity, common cutoff coefficients and mark equalities agree. The quantifier order matches the Lean definitions here. |
| 6.2, SR | S/Extension.lean, standing context 160 and `exists_refinement`, 286–294 | Perfectness, prime characteristic, fraction field and finite type occur in the source; the named statement has a proof term there. This package defines the input without asserting it. |
| 7.3, tilts | G/MarkedAlgebra/Tilt.lean, `tilt`, `tilt_le`, `lt_tilt`, `valuation_lead_of_bounds`, 86–136 | Zero is separate; the nonzero formula uses the leading part. The real-gap/infinitesimal argument and leading-part equality agree. |
| 8.1, valuation families and cover | G/ValuationFamily/Basic.lean 40–154 and `HasFiniteCover`, 225–232 | Lower and upper bounds, depth-zero equality, mark gap and both finite-cover clauses agree. The source's total-value zero case follows here from the zero formula; it is not lost. |

Also opened the weight headline in G/Weight/HahnEmbedding.lean 340–352, the finite-cover proof in G/MarkedAlgebra/Orbit.lean 174–248, and affine resolution in G/AffineResolution.lean 28–73. For RC, the three declarations in G/ValuationFamily/ScalarPresentation.lean 146–149, G/Center/AmplePresentation.lean 56–75 and G/Center/Resolution.lean 129–177 compose as claimed. The external affine-resolution proof is unconditional in its development; exposing its SR and RC inputs here is exactly the filed status, not a weakening introduced by this package.

Tei03 §2.3, printed p. 11 (extraction 497–525), and Proposition 3.5, printed p. 19 (929–934), support the associated-graded construction and rational-rank formula in their setting. The addition supplies its own extension through the support quotient, localisation and finite-value arguments. All cited works are recorded under their existing manifest keys; no additional fetch or manifest change was needed.

### Adversarial computations

The table includes every sampled target, the headlines, the repaired Check, and the remaining layers and additions by their computed witnesses. It records tests of the statements, not an assertion that examples replace proofs. Here k is perfect in positive-characteristic examples unless explicitly stated otherwise, ε is positive infinitesimal, and degree means the log valuation on the rational function field.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1, log sign and fractions | x=−ε ord_t on k(t) | x(t)=−ε, x(1/t)=ε; their sum=0=x(1); x(0)=⊥ | pass | none |
| 1.2, countable cuts and embeddings | L={0}, U={1/n:n≥1}; lexicographic ℤ² | 0<ε<1/n; e(1,−N)=ε−Nε²>0 and e(0,1)=ε²>0; empty cut admits 0 | pass; real numbers cannot realize the first cut | none |
| 1.3, valuation-ring realization | O=k[t] localized at (t) | x(t)=−ε≤0, x(1/t)=ε>0; units have x=0; {x≤0}=O | pass in both membership directions | none |
| 1.4, independent symbols | u(s)=u(t)=1, v(s)=1,v(t)=1/2 | equality at s, but r=1<2=trdeg gr_u and v(t)=1/2≠1; with both weights 1 the two valuations agree | rank hypothesis detects the wrong model | none |
| 1.5, tropical closure | one-point entry (0,1); parameter x | weakening gives (−1,2), never (2,−1); x² would require 4=φ(2)=2φ(1)=2 | pass | none |
| 2.1, components and leading part | degree on k[t]; f=1/(1+t) | W(t+t²)=2, lead=t²; f has W=−1, lead=t⁻¹, component (−1)^(m−1)t⁻ᵐ at −m | finite decomposition restricted to A is necessary | none |
| 2.1, limited uniqueness | the displayed λ modification at −ω | on A all added terms=0; at f=1/(1+t), component at −ω changes from 0 to 1; W and lead stay −1 and t⁻¹ | negative control supports the limited claim | none |
| 2.2, weight headline and monoid criterion | χ(a,b)=a+b√2; χ(a,b)=a+b; J empty; ℤ/2 | injective χ gives W(s+t)=√2, lead=t; collapsed χ gives W=1, lead=s+t; J empty gives W(f)=0 for f≠0; 2χ(1)=0 forces χ(1)=0 for ℤ/2 | pass; injectivity and torsion-free condition tested | none |
| 2.3, generators | A=k[t], m={t²}, algebra generator 1+t | its components are 1,t; k[1,t,t²]=k[t], whereas k[1,t²]=k[t²] omits t | pass | none |
| 3.1, Cartier coefficients | p=2, A=k[t²,t³], p-basis t³; rank zero | C₀(t²)=t∉A, t²C₀(t²)=t³∈A, C₁(t³)=1; over perfect K the empty-basis coefficient is the unique p-th root and d=1 works | pass | none |
| 3.2–3.3, orthogonality and symbols | p=2, −ord_t; coordinates t and 1+t | t-monomial values occupy distinct parity classes; 1+(1+t)=t gives −1<max(0,0); sym(1+t)=1 is p-dependent | both directions distinguished | none |
| 3.4, log-volume convention | x=t,y=1+t, then reverse; y=t^(p+1) | λ(t,1+t)=−1; reverse=1; λ(t,t^(p+1))=−p−1+p+1=0 | pass | none |
| 3.5, homogeneous orthogonality | p=2, degree; nonhomogeneous tuple | (s+t²)+t²=s has weight 1 versus max(2,2)=2; s+t² is excluded by homogeneity | negative control passes | none |
| 3.6, homogeneous denominators | cusp; d=t²+t³, q=(t³)k[t]∩A | components t²,t³ both clear; t²∉q, t³∈q, so t² is an allowed homogeneous choice | pass | none |
| 4.1–4.2, motions and rescaling | Taylor t↦t+T; cusp p=2, shifting t³ by 1 or t⁸ | cost 1 gives 0+1=1 at t; cost 2 gives 2>1; coefficient of T² in σ(t²) is t⁻⁴ or t¹², respectively | sign correct; rescaling preserves A in the second case | none |
| 4.3–4.4, contracting shifts | −ord_t, shift t by t² at cost 1; shift 1+t by t | −2+1=−1; for the nonorthogonal coordinate the reverse inequality requires c≥1, but contraction on t requires −1+c≤−1, hence c≤0 | pass; no spurious orthogonality | none |
| 4.5, graded shift | homogeneous q=0; nonhomogeneous q=1+t | q=0 gives σ_j=0 for j>0; shift t by 1+t has σ₁(t)=1+t with two components, so homogeneity fails | hypothesis distinguishes the cases | none |
| 4.6, words | p=2 Taylor shift, f=t² | σ₂(t²)=1 gives weighted value 0+2=2; σ₁σ₁(t²)=0 gives ⊥, although both words have degree 2 | order and zero convention tested | none |
| 4.7, uniform bounds | f=t^a and Taylor shift | N=a; degrees>a give coefficient 0; at R=1 nonzero weighted terms have a−degree≤a | N independent of m and R in the example | none |
| 5.1–5.2, orbit and tropical formula | m=degree, Taylor shift with cost c | μ(t)=max(1,c), μ(t²)=2max(1,c)=max(2,2c); empty alphabet gives μ=m | multiplicativity and leastness consistent | none |
| 5.3, carrying frames back | m=degree, cost 2, μ=g=2degree | d=t has μ(d)=g(d)=2 but m(d)=1; replacement d=1 has all three values 0 | a new frame is required and available | none |
| 6.1, refining data | self-refinement; marks {t} | m=g gives entry (m(f),m(f)); replacing degree by 2degree violates mark equality 1=2 | definition excludes the wrong family | none |
| 6.2, SR | X empty; singleton, no letters, trivial valuation on k[t] | empty frame set covers empty X; frame (t,1) on the singleton has all nonzero summand values 0, sum value 0, denominator equality 0=0 | pass | none |
| 6.2, perfectness | k=𝔽₂(u), K=k(t) | [K:K²]=4, trdeg(K/k)=1; a one-coordinate p-basis would give degree 2, not 4 | imperfect base excluded when SR is used | none |
| 7.1–7.2, marking and depth | k[t], marks {t}; cusp marks {t²,t³} | depth=ε or −max(−2ε,−3ε)=2ε; +ε ord_t is positive at t; −ord_t has noninfinitesimal value −1 | correct sign and size | none |
| 7.3, tilt | f=1+t, x=−ε ord_t | tilt(f)=1−ε; W(f)+x(f)=1>max(0,1−ε); for g between the tilt and W, g(f)=g(t) | leading part essential | none |
| 7.4, generator bound | k[s,t], marks {s}, weights v(s)=1,v(t)=2 | v(s)=W(s)=1, but v(t)=2>1=W(t) | marks alone do not suffice | none |
| 8.1, family and finite cover | line, g=(1−depth)degree | r(t^a)=−a depth; r(t)=−depth; d=1 gives tilt(d)=g(d)=0; at depth 0 g=W | both cover clauses realized by one frame and the entries | none |
| 8.2, repaired nonzero case | cusp p=2, d=c·t^a≠0 | C₀(1)=1 forces d∈A; a=0 gives cC₀(t²)=ct∉A; a≥2 gives a−aε<a | repaired Check true | previous F01 closed |
| 8.2, repaired zero case and depth-zero contrast | d=0; d=t² or t³; x=0 | d=0 gives ⊥=⊥; at positive depth 2−2ε<2 and 3−3ε<3; at x=0, tilt(t²)=2=W(t²) | zero explicitly excluded from strict inequality | previous F01 closed |
| 8.3, finite-cover headline | line and cusp with g=tilt | line denominator 1 gives 0=0; cusp denominator t² gives 2−2ε=2−2ε; p-monomial terms occupy distinct exponent classes | conclusion realized; seven-step route also checked against source | none |
| 8.4, ideal values | line, nonzero f of degree a; total zero value | r(f)=−a depth={t^a}(x)−{1}(x); zero has 0=0−0 using {1},{1} | nonzero presentation loses no zero case | none |
| 9.1, RC | unit boundary | S={1} generates A≠0; support condition is true on both sides; localizations smooth by hypothesis; empty monomial product=1 | pass | none |
| 9.2, GAR headline | J empty; cusp boundary (t²,t³) | P₀=A; cusp chart contains t=t³/t² and is k[t]; pulled-back boundary=(t²), monomial exponent 2 | full conclusion, not merely smoothness | none |
| DDR addition | 𝔽_p[t], p=2,3; square-zero thickening | y=t+t^p has derivative 1 and t=y−t^p; t^(p+1) has derivative t^p, a nonunit; η²=0 gives η^p=0; lift t↦t+η fixes its prescribed Frobenius | reducedness, Jacobian and lift conditions tested | none |
| DDR local criteria | cusp at origin; imperfect k=𝔽_p(u), K=k(t) | cotangent/derivation dimension 2>1=trdeg at cusp; p-rank(K)=2>1=trdeg(K/k) | regularity and perfectness necessary | none |
| DVF additions | 𝔽_p(t); rank-two monomial field; transcendence-defect field inside 𝔽_p((t)) | p=p·1; p²=p²·1; in the third example p²>p·1 and rr+trdeg residue=1<2 | equivalences and both directions tested | none |
| LFR addition | t-adic/trivial valuation; support (s) in k[s,t]; ℤ/2 monoid algebra | trdeg gr k(t)=1=1+0 or 0+1; support quotient gives gr=k[τ]; (1+χ)(1−χ)=0 has value ∞ while sum of factor values=0 | support allowed; unique sums needed | none |
| SQE addition | lexicographic ℤ²; empty cut; countable rescaling | e(a,b)=aε+bε², n·abs(e(a,b))<1 for fixed n,a,b; empty bounds admit 0 | countability and ordered embedding agree | none |

### Pinned interfaces and duplication

The package README and Lean file were left unchanged. Only this report and the verdict JSON were written in the package.

The library pins were Mathlib 9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52 and Tau Ceti f98bd9c3c208db35fc8f57a4d28b8c152fb83008.

Opened Mathlib `Analysis/Real/Hyperreal.lean`, line 45: Hyperreal is the germ of real sequences, not a newly postulated saturated carrier. `LinearAlgebra/Dimension/Free.lean`, lines 119 and 136, distinguishes the non-strict independent-family rank bound from the strict rank bound; the distinction in §2.2(c) is correct. `LinearAlgebra/Complex/FiniteDimensional.lean`, line 69, is `Real.rank_rat_real`.

Opened Tau Ceti `FieldTheory/Frobenius/PBasis.lean`, the p-basis definition and lines 195 and 373 (`isPBasis_iff_fintype`, `IsPBasis.fintypeBasis`); `RingTheory/Derivation/PBasis.lean`, `IsPBasis.coordDerivation`; `RingTheory/Kaehler/PBasis.lean`, lines 107, 122 and 228 (`kaehlerBasis`, `derivationEquiv`, `isPBasis_iff_linearIndependent_and_span_D`). The differential interfaces require the image of the coefficient ring to lie in K^p; using F_p in §§3.4 and 5.3 meets it. The field APIs are not the proposed general p-basis theory for rings.

Opened Tau Ceti `RingTheory/Valuation/Center.lean`, lines 77–105: `centerIdeal` needs boundedness by 1, and `isPrime_centerIdeal` proves primality. The centred valuations in §8.2 supply that bound. Opened `RingTheory/Polynomial/Gauss/Valuation/Basic.lean`, line 318, `Valuation.le_gauss_iff`: it is for one polynomial variable, not the arbitrary unique-sums monoid of the addition. The logarithmic sign change reverses its maximality to the stated additive minimality.

The open-head audit read the scopes of the closest roadmaps, not just their titles. Part V explicitly assigns multigrading weights, homogeneous frames, shifts and orbits, and the finite-cover deduction to Part II; its common vocabulary is cited here. The base roadmap owns GAR and the inside-a-field geometric predicates. MetricUltraproductsOfNormedRings concerns seminormed reduced products and norm conditions, not these Cartier frames. ValuationsOfOrderedFields §4.2(a),(b) contains the equivalent sequence-cut specialization acknowledged in §1.2; the genuinely general ordered-group extension is assigned to SQE. LocalUniformization's associated graded rings are those of regular local rings and its monomial valuations, not the arbitrary valuation graded-ring addition. No fully qualified name in the package's own namespace collides with those suppliers. C01 records the two different-subject id collisions. The board package index was read before this ownership comparison; it supplied no additional package head. The main and open-head searches used the objects (valuation p-bases, graded valuation rings, Cartier frames, formal motions and saturated ordered groups), not just proposed Lean names.

Overlap check: read ResolutionInPositiveCharacteristicPartV, MetricUltraproductsOfNormedRings, ResolutionInPositiveCharacteristic, ValuationsOfOrderedFields and LocalUniformization; common vocabulary and RC belong to Part V, GAR and geometric predicates to ResolutionInPositiveCharacteristic, general saturation and group embeddings to SaturationAndQuantifierElimination, polynomial-sign saturation to ValuationsOfOrderedFields, norm saturation to MetricUltraproductsOfNormedRings, local-ring monomial valuations to LocalUniformization, and arbitrary graded valuation rings to LocalFieldsRamificationPartII.

### Supplier citations

The table distinguishes units supplied by this package from already present sections. Layer references explicitly described as “its section on …” resolve to the addition by title. Part V is the new roadmap at pull request 7897, head 7146d9a; the base roadmap is at pull request 7690, head 02752b8. The section check used main at fb57ae295251; the cited supplier units were opened in that checkout. No citation of the colliding numbers was treated as a citation of an unrelated open revision.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | SaturationAndQuantifierElimination §§0.4 and 3.1 | main | yes | Countable-language ultrapowers; ordered-group language. |
| 1.2 | SaturationAndQuantifierElimination Layer 3 | addition §3.5 | yes | Cuts and countable embeddings. |
| 1.3 | LocalFieldsRamificationPartII §5.3 | main | yes | Abhyankar inequality. |
| 1.4 | LocalFieldsRamificationPartII Layer 5 | addition §5.7 | yes | Graded rings and transcendence bound. |
| 1.5 | ResolutionInPositiveCharacteristicPartV §2.2 | open head | yes | Tropical-bound constructors. |
| 2.1 | ResolutionInPositiveCharacteristicPartV §1.1 | open head | yes | Weight and components. |
| 2.2 | ResolutionInPositiveCharacteristic §4.1 | open head | yes | Multigradings. |
| 2.2 | LocalFieldsRamificationPartII Layer 5 | addition §5.7(b) | yes | Graded-domain valuation. |
| 3.1 | ResolutionInPositiveCharacteristicPartV §2.1 | open head | yes | Cartier coefficients and frames. |
| 3.2 | ResolutionInPositiveCharacteristicPartV §2.1 | open head | yes | Adapted pairs for hyperreal values. |
| 3.2 | DefectOfValuedFields §0.3 | main | yes | Valuation independence. |
| 3.2 | DefectOfValuedFields Layer 2 | addition §2.7 | yes | Valuation p-bases. |
| 3.3 | DefectOfValuedFields Layer 2 | addition §2.7 | yes | Independent symbols. |
| 3.3 | DerivedDeRhamCohomology Layer 0 | addition §0.27 | yes | Independence over perfect subfields. |
| 3.3 | LocalFieldsRamificationPartII Layer 5 | addition §5.7 | yes | Associated graded domain. |
| 4.1 | JetSchemesAndArcSpaces §0.2 | main | yes | Infinite Hasse–Schmidt maps. |
| 4.2 | DerivedDeRhamCohomology Layer 0 | addition §0.27 | yes | Lifting and field p-bases. |
| 4.5 | DerivedDeRhamCohomology Layer 0 | addition §0.27 | yes | Iterated p-bases. |
| 7.1 | ResolutionInPositiveCharacteristicPartV §1.2 | open head | yes | Marked algebras. |
| 7.2 | ResolutionInPositiveCharacteristicPartV §1.3 | open head | yes | Centres, depth, domination. |
| 7.3 | ResolutionInPositiveCharacteristicPartV §1.4 | open head | yes | Tilt bounds. |
| 7.4 | ResolutionInPositiveCharacteristicPartV §1.4 | open head | yes | Bounds from generators. |
| 8.1 | ResolutionInPositiveCharacteristicPartV §2.3 | open head | yes | Family and finite cover. |
| 8.2 | ResolutionInPositiveCharacteristic §3.3 | open head | yes | Smoothness off and regularity. |
| 8.2 | ResolutionInPositiveCharacteristicPartV §1.3 | open head | yes | Depth zero detects a mark. |
| 8.2 | DerivedDeRhamCohomology Layer 0 | addition §0.27 | yes | p-basis among generators. |
| 8.3 | LocalFieldsRamificationPartII Layer 5 | addition §5.7 | yes | Graded transcendence bound. |
| 8.4 | ResolutionInPositiveCharacteristicPartV §2.4 | open head | yes | Shared maxima and ideal values. |
| 9.1 | ResolutionInPositiveCharacteristicPartV §§1.2 and 2.3 | open head | yes | Carriers of RC. |
| 9.1 | ResolutionInPositiveCharacteristicPartV §7.4 | open head | yes | Prose citation: proof of RC; not an extra hypothesis in its definition. |
| 9.2 | ResolutionInPositiveCharacteristic §§3.3, 4.1 and 4.2 | open head | yes | Resolution predicates, grading, GAR. |
| 2.7 | LocalFieldsRamificationPartII §5.7 | addition | yes | DefectOfValuedFields addition: graded symbols. |
| 2.7 | DerivedDeRhamCohomology §0.23 | main | yes | DefectOfValuedFields addition: field p-bases. |
| 8.5 | LocalFieldsRamificationPartII §§5.3 and 5.7 | main and addition | yes | DefectOfValuedFields addition: Abhyankar bound and graded formula. |
| 8.5 | DerivedDeRhamCohomology §0.27 | addition | yes | DefectOfValuedFields addition: field p-rank. |
| 0.27 | DerivedDeRhamCohomology Layer 0, p-bases of local rings and regularity over a perfect field | Part V addition | yes | Internal citation by title; the open section is §0.27 at pull request 7897. Separate the colliding ids at the port, C01. |

Internal addition dependencies were also read: LFR §5.3; SQE §§0.1 and 3.1; DDR §0.23; DVF §§0.3, 2.5 and 8.1 and the new §2.7. The cut argument of the SQE addition realizes partial types using §0.1 and the ordered-group structure; these provide its prerequisites. The field p-degree criterion in DVF §2.5 is exactly the equality consumed by both DVF additions.

Mechanical output:

```text
depcheck: 140 roadmaps, 694 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ResolutionInPositiveCharacteristicPartV (#7897 at 7146d9a); ResolutionInPositiveCharacteristic (#7690 at 02752b8)
sections: 0 finding(s) against fb57ae295251 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Downstream use: weights of multigradings, 5 clauses: finite J → §2.2(b); fraction-field algebra → §2.2(b); grading → ResolutionInPositiveCharacteristic §4.1; weight carrier → ResolutionInPositiveCharacteristicPartV §1.1; exact homogeneous locus → §2.2(b) and `Weight.exists_of_grading`.

Downstream use: finite frame cover, 6 clauses: perfect characteristic-p base → §8.3; marked algebra and finite-type fraction field → ResolutionInPositiveCharacteristicPartV §1.2; centred valuations → ResolutionInPositiveCharacteristicPartV §1.3; SR → §6.2; common-maximum formulas → §8.3 steps 4–6; finite adapted frames → §8.3 step 7 and §5.3. The Lean signature states all six through its native-carrier definitions.

Downstream use: graded affine theorem, 7 clauses: perfect characteristic-p field → §9.2; finitely generated algebra with fraction field → §9.2; finite grading → ResolutionInPositiveCharacteristic §4.1 and §2.2; nonzero homogeneous boundary → ResolutionInPositiveCharacteristic §4.1; smoothness off → ResolutionInPositiveCharacteristic §3.3; finite cover from SR → §8.3; resolving homogeneous nonzero centre from RC → §9.1 and §9.2 steps 3–4. The Lean predicate GAR retains the support comparison, smoothness and monomial-ideal clauses of resolving.

Additional native definitions inspected: Mathlib `RingTheory/Valuation/Basic.lean`, line 81, gives the max inequality and multiplicative laws; `RingTheory/Valuation/ValuationSubring.lean`, lines 35 and 164, gives the subring and its valuation; `Algebra/GroupWithZero/WithZero.lean`, line 434, sends zero to 0 under the total logarithm. `RingTheory/HahnSeries/Basic.lean`, lines 52, 254 and 328, gives well-founded support, least exponent and leading coefficient; using `OrderDual` gives the package's greatest-degree convention. `Algebra/Field/Subfield/Basic.lean`, line 543, supplies the inverse Frobenius-range equivalence used by Cartier coefficients. `RingTheory/EssentialFiniteness.lean`, line 40, and `RingTheory/Smooth/Basic.lean`, line 69, confirm the native finite-type and formal-smoothness meanings; formal smoothness is not silently being read as regularity over an arbitrary imperfect field.

The remaining comparison citations were opened: NashBlowups §§5.1–5.3 (`TauCetiRoadmap/NashBlowups/README.md`, lines 1081–1176) concerns p-monomial differential operators and Frobenius freeness; EnhancedDerivedSheaves §E1.6 (line 668) concerns perfect algebras and Kunz's theorem; PadicDifferentialEquationsAndRigidCohomology §RD.0.48 (line 1461) gives the height-one valuation p-basis notion; LocalUniformization §§0.1 and 1.2 (lines 134 and 290) gives domination and regular-local monomial valuations. They are comparisons, not competing ownership of the general additions. The uniform p-basis field facts already in DerivedDeRhamCohomology §0.23 are cited by the ring addition rather than planned again.

### Filed text

Compared the eleven numbered sections of the filed text of board issue 40703, including their embedded supplier additions and the opening status conventions. Its explicit statement that nothing asserts §§4, 9 or 10 controls the reading of the theorem prose. The end goals in its “Why it matters” are retained in the opening Summary.

| filed section | package location | disposition |
|---|---|---|
| 1 | §§2.1–2.3; LFR addition | reworded; weight vocabulary cited from ResolutionInPositiveCharacteristicPartV §1.1; the additional uniqueness API remains corrected under design finding F03 |
| 2 | §§7.1–7.4, 1.2–1.3; SQE addition | reworded; common vocabulary cited from ResolutionInPositiveCharacteristicPartV §§1.2–1.4 |
| 3 | §§1.5, 3.1–3.2, 8.1 | cited from ResolutionInPositiveCharacteristicPartV §§2.1–2.3; general adapted-pair variant retained |
| 4 | §§4.1, 6.1–6.2 | reworded; named proved-in-source input and its quantifiers retained |
| 5 | §§3.5–3.6, 8.2; DDR addition | moved; homogeneous-frame statement unchanged; corrected: F01 affects only an added Check, not the filed theorem |
| 6 | §§1.4, 3.3–3.4, 4.2–4.7, 5.1–5.3; DVF additions | moved to their prerequisite positions; the accepted ownership move retains the seven inputs and their routes; corrected: F04 retains homogeneous q and finite-transcendence-degree generality |
| 7 | §8.3 | reworded; conditional on SR as the filed status specifies |
| 8 | §8.4 | cited: ResolutionInPositiveCharacteristicPartV §2.4; nonzero convention plus the total zero case 0=0−0 |
| 9 | §9.1 | cited: ResolutionInPositiveCharacteristicPartV §7.4; composite source proof and named-input status retained |
| 10 | §9.2 | reworded; implication from the two named inputs retained |
| 11 | Conventions and layer hypotheses | moved; characteristic-free and characteristic-p clauses separated |

Filed text: 11 sections compared; departures: none.

The earlier ownership repair cites the already stated common vocabulary from Part V. The recorded move of the Part III prerequisites places their statements here and their consumer later; it does not remove the filed instances. The general orbit-existence and frame-transfer routes remain marked outline. The earlier corrected uniqueness claim and restored homogeneous-shift and finite-transcendence-degree hypotheses agree with their recorded findings.

### Beyond the filed text

The additions beyond the filing are the general monoid-weight criterion (§2.2(a),(c)), restricted weight uniqueness and its negatively infinite counterexample (§2.1), explicit log-volume API (§3.4), native-carrier definitions for the three headline signatures, detailed general supplier routes and worked Checks. The repaired §8.2 sentence belongs to those added Checks. The source comparisons and library citations above cover those extensions; no additional theorem was substituted for a filed headline.

Source independence: 21 passages compared with 2 sources: the 15 sampled passages, five further passages in §§2.2, 3.6, 4.7, 8.3 and 9.2, and Tei03's graded-ring passage. No copied expository passage or reused table was identified. OAI26lib has the largest share: 47 explicitly marked locator groups in the body, against one Tei03 reference entry with two locators. OAI26lib's module organization and Tei03's contents were compared. The needed edges §2.2→§9.2, §3.5→§8.2→§8.3, Layers 4→5→§8.3, and §6.2→§8.3→§9.2 explain the order; the layers do not traverse Tei03's chapters or an independent run of source modules.

Research link: The README connects these implications to positive-characteristic graded affine and log resolution. OpenAI (2026), G/AffineResolution.lean and G/MarkedAlgebra/Orbit.lean, carry the terminal constructions. Teissier (2003), §2.3 and Proposition 3.5, supplies the associated-graded valuation background. The stated downstream goals are divisor classes over finite fields and function-field BSD, conditional as filed.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried”, covers the unrefereed OpenAI mathematics collection here. The opened weight, finite-cover, affine-resolution and resolving-centre modules carry these targets and notions. The field is algebraic geometry and valuation theory; the pinned valuation, p-basis and differential APIs supply its base, and the README identifies its resolution-theoretic use.

## Not verifiable

OAI26lib was read as source text, not built or audited through its transitive dependencies. The checked status is the presence of the named declarations, hypotheses and proof terms, not a fresh kernel certification of that external development. Every sampled source was readable from the legal source cache; no missing-source request remains. The source material supplied does not identify an individual author for the OpenAI development; scope is covered by the stated maintainers' decision, rather than inferred from an authorship match.

Automatic checks set aside as false positives: SQE §3.5 and DVF §8.5 are supplied by the addition units; the seven supposedly missing local Lean names are declared here and elaborated. The DDR §0.27 and LFR §5.7 matches at open revisions are the different-subject number collisions in C01. The search hit for `IsAlgebraic` is a different predicate. Remote semantic-search failures were not treated as evidence of absence; the audit used local pinned source and roadmap searches.

## Source issues

- none

## For the human reviewers

- `packages/ResolutionInPositiveCharacteristicPartII/Suggested.lean` adapts Weight and CartierFrame vocabulary from openai/math's resolution modules. OAI26lib is recorded as Apache-2.0; attribution and source-reuse obligations remain for human licence review.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "0d01f83babb00fd8fd0fcce81044c7e098dd88d6", "job": "REV-PKG-ResolutionInPositiveCharacteristicPartII~2", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-30"} -->
