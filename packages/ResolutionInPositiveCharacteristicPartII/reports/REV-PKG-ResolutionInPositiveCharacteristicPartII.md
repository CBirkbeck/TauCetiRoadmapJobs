<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45761#issuecomment-8078897072 -->
Review (codex) of 2c94c28

Verdict: needs_changes

**Source independence:** 21 passages compared with 2 sources (the 15 sampled passages, five further passages in §§2.1, 4.4, 6.1, 8.3 and the Lean headline documentation, and Tei03's graded-ring passage); no copied expository passage identified. OAI26lib has the largest share: all 47 explicitly marked OAI26lib locator groups in the body, against one Tei03 reference entry carrying two locators. The source is a collection of modules rather than a book with a table of contents; its module organization and Tei03's contents were compared. The dependency chain weight → frames/motions → orbits → refinement/finite cover → resolution explains the order; it is not a traversal of Tei03's chapters.

**Research link:** The README places these implications in the route from positive-characteristic graded affine resolution to the named log-resolution input. OpenAI (2026), G/AffineResolution.lean and G/MarkedAlgebra/Orbit.lean, carry the two terminal constructions; Teissier (2003), §2.3 and Proposition 3.5, supplies the associated-graded valuation background.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried”, covers the unrefereed OpenAI mathematics collection used here. The opened weight, frame-cover, affine-resolution and resolving-centre modules carry these targets and their central notions. The subject is algebraic geometry and valuation theory, and the pinned valuation, p-basis and differential APIs supply its lowest layer.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The strict inequality in the cusp Check fails for the zero denominator.

   The second Check of §8.2, in `packages/ResolutionInPositiveCharacteristicPartII/README.md`, line 637, claims that every homogeneous denominator d for the cusp satisfies tilt_x(d) < W(d) at positive depth. This is false under the definition of denominator in §3.1, line 205, which permits d = 0: for every Cartier coefficient, 0·C_e(f) = 0 lies in A. Zero is homogeneous because lead(0) = 0. Nevertheless tilt_x(0) = W(0) = ⊥, so the claimed strict inequality is ⊥ < ⊥. Reading both values through the total logarithm gives 0 < 0, which also fails.

   Insert “nonzero” before “homogeneous denominator” in that Check. For the stated instance, every such denominator is c·t^a with c ≠ 0 and a ≥ 2: the condition at 1 puts d in A, and a = 0 fails at C_0(t²) = t. Then x(d) = −aε < 0 and tilt_x(d) = a − aε < a = W(d). This repairs the example without changing the definition of denominator or the theorem about frames, whose denominators already are nonzero.

**Summary.** Changes are needed for one false sentence in a Check: a strict inequality about denominators includes the zero denominator. The three headline signatures elaborate, and the sampled source declarations support their mathematical statements. There is one small correction concerning colliding supplier section numbers, and no format notes.

## C01 — Two supplier additions need renumbering when their earlier adders merge.

The ids in `packages/ResolutionInPositiveCharacteristicPartII/additions.json` collide with different additions at open heads. Pull request 7897 defines DerivedDeRhamCohomology §0.27 as “p-bases of local rings and regularity over a perfect field” (`TauCetiRoadmap/DerivedDeRhamCohomology/README.md`, line 410). This package's §0.27 is the further p-basis theory and itself uses that earlier section by title. Pull request 8690 defines LocalFieldsRamificationPartII §5.7 as “Overrings and convex subgroups” (`TauCetiRoadmap/LocalFieldsRamificationPartII/README.md`, line 1386); this package uses §5.7 for graded rings instead.

The second to merge renumbers its addition and its citations. Preserve both subjects. These are number collisions, not evidence that either open head already supplies this package's graded-ring theorem or its additional p-basis clauses.

## Verified sound

Read the 36 numbered sections in nine layers, the five supplier prose units, their seven proposed theorems, the three headline theorems and their supporting definitions, metadata and the filed specification. No previous package review or maintainer note was supplied. The design history records the move of the Part III prerequisites to this roadmap and the subsequent repairs; that move is not a new departure introduced by the package. The package is an extension of the base resolution roadmap, not a second copy of a roadmap on main. The mathematical constructions are unrestricted by dimension or a selection of primes. No computational algorithm, admitted data definition, empty proposition standing for an undefined condition, or `set_option` occurs in the reviewed Lean text. The metadata's `topic = "math.AG"` and `core = true` agree with its subject.

The three headlines are weights of finite multigradings (§2.2(b)), a finite frame cover assuming SR_k (§8.3), and GAR_k assuming SR_k and RC_k (§9.2). All three are present. The hypotheses in the last two are explicit named statements with actual definitions, not arbitrary predicates carrying the conclusion. In particular the common-maximum relation has constructors, the Cartier coefficients use the pinned p-monomial basis, and nonzero denominators are fields of CartierFrame.

Elaboration: `lake env lean` on `Suggested.lean`, from the pinned content checkout, succeeded with exactly three warnings, all “declaration uses sorry.” No missing object file required a targeted build. Each supplier unit was also appended to a copy of its supplier's main-branch `Suggested.lean`, with its import added in the header; all four resulting files elaborated with only `sorry` warnings. The two DefectOfValuedFields additions were checked together, in their dependency order. These checks did not edit the suppliers.

All 42 top-level declarations were inspected with fully qualified `#check @...` commands. No required field, characteristic, prime, perfectness or finite-type binder disappeared. The difference between `Finite` and `Fintype` is implementation data: it does not change a finiteness hypothesis. `CharP K p` together with the injective field algebra map supplies the characteristic of k where the cover theorem needs it. The headline about GAR explicitly assumes `CharP k p`.

The one-tactic probe (`simp`, `rfl`, `infer_instance`) closes none of the three headline theorems. The added supplier theorems were probed in the supplier context as well. No headline merely computes a Check or unfolds a definition. The native p-basis and one-variable Gauss results are used as inputs, rather than renamed as headline targets.

### Source sample

The locators below were opened at OAI26lib commit 25d68c0. Numbers after the source file in this table are extraction lines for the review only; the package itself uses declaration locators. These are Lean modules and have no printed theorem pages. Context includes the standing instance variables, not only the displayed declaration.

| target | source opened | comparison |
|---|---|---|
| 1.1 | LV/Basic.lean, LogValuation; LV/Subalgebra.lean, LeOn, variable context 29–36 | The max convention and restriction to A agree; extension to fractions uses nonzero denominators. |
| 1.2 | VF/Ultrapower.lean, UltrapowerSpec and ValueField; VF/Embedding.lean 46–48, 212–233 | Countable cuts and embeddings have the stated countability hypotheses; infinitesimal embeddings are separate from extensions of prescribed embeddings. General saturation comes from SQE §0.4. |
| 1.4 | LV/AbhyankarExtension.lean 411–421 | Finite independent symbols, comparison on S, equality on the tuple and the graded transcendence bound are all present. |
| 2.3 | G/Weight/HahnEmbedding.lean 355–393 | Finite type and a finite designated set of nonzero homogeneous elements are exactly the inputs; the construction retains 1 and the designated set. |
| 3.3 | LV/GradedPRank.lean 143–173 | Nonzero entries are essential. The algebraic-independence clause adds a perfect trivially valued base. |
| 3.5 | G/Weight/BasisShift.lean 39–75 | Homogeneity and p-independence imply orthogonality; the proof actually works for the stated larger exponents when independence is supplied. |
| 4.2 | S/FormalMotion/Rescaling.lean 168–211; S/CartierFrame/Contraction.lean 173–184 | Perfectness is used for lifting over k; the rescaling exponent is 2p, as in the package. |
| 4.3 | S/CartierFrame/Contraction.lean 68–127 | The p-basis, orthogonality and inequality v(q)+c ≤ v(x_i) are retained. |
| 4.7 | G/Weight/Motion.lean 131–181, finite-type context at 41 | N is chosen before m, R and the word/order. The sign of c−R and the common coefficient vector for all f_t agree. |
| 5.3 | S/CartierFrame/OrbitTransfer.lean 391–407 | The finite alphabet, uniform orbit family, domination, contraction and finite starting frame set match. No perfectness of k is used here. |
| 6.2 | S/Extension.lean 53–63, 286–294 | ExtensionData and exists_refinement match, under the perfect characteristic-p context in which the named input is used. The source has a proof term. |
| 8.2 | G/MarkedAlgebra/FrameCover.lean 49–53, 132–155 | The finite set consists of homogeneous orthogonal frames, and equality is only required at depth zero. R01 concerns the added negative Check, not this theorem. |
| 8.4 | G/ValuationFamily/IdealValues.lean 225–240 | Common-maximum formulas imply ideal values by subtracting the value at depth zero. The zero input in the total-value convention is represented by the pair of lists {1},{1}. |
| 9.1 | G/ValuationFamily/ScalarPresentation.lean 146–149; G/Center/AmplePresentation.lean 56–70; G/Center/Resolution.lean 129–177 | The three outputs and inputs compose: anchored presentation, ample presentation with vector bounds, then a resolving centre. Perfectness and finite type occur where claimed. |
| 9.2 | G/AffineResolution.lean 28–73 | Perfect field, prime characteristic, finite grading index, finite type, fraction field, nonzero homogeneous boundary and smoothness off it all agree. The package exposes SR and RC as the filed named inputs. |

Also opened the headline weight theorem in G/Weight/HahnEmbedding.lean 340–352 and the cover theorem in G/MarkedAlgebra/Orbit.lean 174–244. The former separates multidegrees; the latter uses the simultaneous-refinement theorem and the orbit transfer exactly as the package's proof route does. Tei03 §2.3, printed p. 11 (extraction 497–525), defines the associated graded ring and initial forms; Proposition 3.5, printed p. 19 (929–934), supplies the rational-rank/residue-transcendence formula in its stated setting. The supplier's broader statements include their own derivations.

### Adversarial computations

The following records values, including negative controls. Fields k in the positive-characteristic examples are perfect unless explicitly said otherwise; ε is positive infinitesimal. “Pass” records the tested instance, not a substitute for the general proof.

| statement | instances tried | values on the two sides | result | change |
|---|---|---|---|---|
| 1.1, log sign and fractions | k[t] inside k(t), −ε ord_t | x(t)=−ε; x(1/t)=ε; sum=0=x(1) | pass | none |
| 1.2, cuts and embeddings | L={0}, U={1/n}; lexicographic ℤ² | 0<ε<1/n; (1,−N) maps to ε−Nε²>0, (0,1) maps to ε²>0 | pass; ℝ cannot realize the cut | none |
| 1.3, valuation-ring realization | t-adic local ring | x(t)=−ε≤0; x(1/t)=ε>0; units have value 0 | pass | none |
| 1.4, independent-symbol bound | degree u(s)=u(t)=1; v(s)=1,v(t)=1/2 | v≤u on polynomials; equality at s; r=1<2=trdeg gr_u; v(t)=1/2≠1 | negative control passes | none |
| 1.5, common maxima | one point, entry (0,1), no parameters | sound bound 0≤1; closure preserves lower≤upper; weakening gives (−1,2), not (2,−1) | pass | none |
| 2.1–2.2, weights | degree grading; bidegree χ(a,b)=a+b√2; J empty | W(t+t²)=2, lead=t²; W(s+t)=√2, lead=t; for J empty W(f)=0 for f≠0 | pass | none |
| 2.3, homogeneous generators | k[t], m={t²}, generator 1+t | components 1,t; k[1,t,t²]=k[t]; k[1,t²]=k[t²] excludes t | pass | none |
| 3.1, coefficients and denominator | p=2 cusp, x=t³ | C_0(t²)=t∉A; t²C_0(t²)=t³∈A; C_1(t³)=1 | pass | none |
| 3.2–3.3, orthogonality and symbols | p=2, −ord_t; t and 1+t | t-monomial values have parity 0 and 1; 1+(1+t)=t has −1<max(0,0); sym(1+t)=1 | pass | none |
| 3.4, log-volume sign | x=t,y=1+t; reversed; y=t^(p+1) | λ(t,1+t)=−1; λ(1+t,t)=1; λ(t,t^(p+1))=−p−1+p+1=0 | pass | none |
| 3.5, homogeneous orthogonality | p=2, degree weight | (s+t²)+t²=s: output weight 1 versus max(2,2)=2; s+t² is not homogeneous | negative control passes | none |
| 3.6, homogeneous denominators | cusp, d=t²+t³, q=(t³)k[t]∩A | d has components t²,t³; t²∉q and t³∈q; both clear coefficients | pass | none |
| 4.1–4.2, shifts and rescaling | cusp, p=2, shift t³ by 1 or t⁸ | coefficient of T² in σ(t²) is t^(−4) in first case and t^12 in second; only second lies in A | pass | none |
| 4.3–4.4, contraction | −ord_t, shift t by t², c=1; shift 1+t by t | −2+1=−1; for nonorthogonal coordinate −1+1=0>−1 | pass | none |
| 4.5–4.6, grading and words | Taylor shift, p=2 | σ_2(t²)=1, weighted value 0+2=2; σ_1σ_1(t²)=0, value ⊥ | pass | none |
| 4.7, uniform word bound | f=t^a, Taylor shift | N=a; words of degree>a give 0; at R=1, nonzero weighted terms have a−degree≤a | pass | none |
| 5.1–5.2, orbit and formulas | Taylor shift, m=degree, cost c | μ(t)=max(1,c); μ(t²)=2max(1,c); no letters gives μ=m | pass | none |
| 5.3, transferred frame | cost 2, m=degree, μ=g=2degree | at d=t, μ(d)=g(d)=2≠m(d)=1; at d=1 all three values are 0 | pass; frame must change | none |
| 6.1–6.2, SR | X empty; singleton with no letters and trivial valuation | empty Z covers empty X; for A=k[t], frame (t,1) has all nonzero p-monomial values 0 and denominator equality 0=0 | pass | none |
| 7.1–7.4, marked algebra and tilt | k[t], marks {t}, x=−ε ord_t | depth=ε; tilt(1+t)=1−ε; (W+x)(1+t)=1>max(0,1−ε) | pass; leading part is essential | none |
| 8.1–8.3, finite frame cover | line; cusp at depth zero | on line g=(1−depth)degree and frame (t,1) has denominator equality 0=0; cusp d=t² at depth 0 gives tilt(d)=W(d)=2 | pass | none |
| 8.2, added negative Check | cusp at positive depth, d=0 and d=t² | d=0: tilt(d)=W(d)=⊥; d=t²: 2−2ε<2 | first instance refutes strict inequality | R01 |
| 8.4, ideal values | line, f of degree a; zero under total-value convention | r(f)=−a depth={t^a}(x)−{1}(x); r(0)=0=0−0 | pass | none |
| 9.1, RC | unit boundary | S={1}; generated ideal is A≠0; all localizations are smooth by the marking condition; monomial ideal has empty parameter product 1 | pass | none |
| 9.2, GAR | J empty; cusp boundary (t²,t³) | P_0=A; on cusp blow-up chart t=t³/t², ring k[t], boundary becomes (t²), exponent 2 | pass | none |
| DDR addition | F_p[t]; square-zero ring; imperfect base | x=t+t^p has derivative 1 and t=x−t^p; η^p=0 with η≠0; p-rank F_p(u)(t)=2 versus trdeg=1 | pass; reducedness and perfectness matter | none |
| DVF additions | F_p(t); rank-two monomial valuation; transcendence-defect example | p=p·1; p²=p²·1; p²>p·1 respectively | pass | none |
| LFR addition | t-adic and trivial valuations; group algebra of ℤ/2 | trdeg gr k(t)=1=1+0 or 0+1; (1+χ)(1−χ)=0 although each factor has value 0 | pass; unique sums needed | none |
| SQE addition | ℤ² and empty lower/upper sets | e(1,0)=ε, e(0,1)=ε²; empty cut admits 0; n·|e(a,b)|<1 for every fixed n,a,b | pass | none |

### Pinned interfaces and duplication

Opened Mathlib `Analysis/Real/Hyperreal.lean`, line 45: Hyperreal is the germ of real sequences, not a newly postulated saturated carrier. `LinearAlgebra/Dimension/Free.lean`, lines 119 and 136, distinguishes the non-strict independent-family rank bound from the strict rank bound; the distinction in §2.2(c) is correct. `LinearAlgebra/Complex/FiniteDimensional.lean`, line 69, is `Real.rank_rat_real`.

Opened Tau Ceti `FieldTheory/Frobenius/PBasis.lean`, the p-basis definition and lines 195 and 373 (`isPBasis_iff_fintype`, `IsPBasis.fintypeBasis`); `RingTheory/Derivation/PBasis.lean`, `IsPBasis.coordDerivation`; `RingTheory/Kaehler/PBasis.lean`, lines 107, 122 and 228 (`kaehlerBasis`, `derivationEquiv`, `isPBasis_iff_linearIndependent_and_span_D`). The differential interfaces require the image of the coefficient ring to lie in K^p; using F_p in §§3.4 and 5.3 meets it. The field APIs are not the proposed general p-basis theory for rings.

Opened Tau Ceti `RingTheory/Valuation/Center.lean`, lines 77–105: `centerIdeal` needs boundedness by 1, and `isPrime_centerIdeal` proves primality. The centred valuations in §8.2 supply that bound. Opened `RingTheory/Polynomial/Gauss/Valuation/Basic.lean`, line 318, `Valuation.le_gauss_iff`: it is for one polynomial variable, not the arbitrary unique-sums monoid of the addition. The logarithmic sign change reverses its maximality to the stated additive minimality.

The open-head audit read the scopes of the closest roadmaps, not just their titles. Part V explicitly assigns multigrading weights, homogeneous frames, shifts and orbits, and the finite-cover deduction to Part II; its common vocabulary is cited here. The base roadmap owns GAR and the inside-a-field geometric predicates. MetricUltraproductsOfNormedRings concerns seminormed reduced products and norm conditions, not these Cartier frames. ValuationsOfOrderedFields §4.2(a),(b) contains the equivalent sequence-cut specialization acknowledged in §1.2; the genuinely general ordered-group extension is assigned to SQE. LocalUniformization's associated graded rings are those of regular local rings and its monomial valuations, not the arbitrary valuation graded-ring addition. No fully qualified name in the package's own namespace collides with those suppliers. C01 records the two different-subject id collisions.

Overlap check: read ResolutionInPositiveCharacteristicPartV, MetricUltraproductsOfNormedRings, ResolutionInPositiveCharacteristic, ValuationsOfOrderedFields and LocalUniformization; common vocabulary and RC belong to Part V, GAR and geometric predicates to ResolutionInPositiveCharacteristic, general saturation and group embeddings to SaturationAndQuantifierElimination, polynomial-sign saturation to ValuationsOfOrderedFields, norm saturation to MetricUltraproductsOfNormedRings, local-ring monomial valuations to LocalUniformization, and arbitrary graded valuation rings to LocalFieldsRamificationPartII.

### Supplier citations

The table distinguishes units supplied by this package from already present sections. Layer references explicitly described as “its section on …” resolve to the addition by title. Part V is the new roadmap at pull request 7897, head 7146d9a; the base roadmap is at pull request 7690, head 02752b8. Main suppliers were read at dde383d0208e. No citation of the colliding numbers was treated as a citation of an unrelated open revision.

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
| 0.27 | DerivedDeRhamCohomology §0.27 (p-bases of local rings and regularity over a perfect field) | Part V addition | yes | Internal citation by title in the DerivedDeRhamCohomology addition, present at PR 7897; its id and this addition must be separated, C01. |

Internal addition dependencies were also read: LFR §5.3; SQE §§0.1 and 3.1; DDR §0.23; DVF §§0.3, 2.5 and 8.1 and the new §2.7. The cut argument of the SQE addition realizes partial types using §0.1 and the ordered-group structure; it does not need to smuggle in a later embedding theorem. The field p-degree criterion in DVF §2.5 is exactly the equality consumed by both DVF additions.

Mechanical output:

```text
depcheck: 138 roadmaps, 682 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ResolutionInPositiveCharacteristicPartV (#7897 at 7146d9a); ResolutionInPositiveCharacteristic (#7690 at 02752b8)
sections: 0 finding(s) against dde383d0208e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Downstream use: weights of multigradings, 5 clauses: finite J → §2.2(b); fraction-field algebra → §2.2(b); grading → ResolutionInPositiveCharacteristic §4.1; weight carrier → Part V §1.1; exact homogeneous locus → §2.2(b) and `Weight.exists_of_grading`.

Downstream use: finite frame cover, 6 clauses: perfect characteristic-p base → §8.3; marked algebra and finite-type fraction field → Part V §1.2; centred valuations → Part V §1.3; SR → §6.2; common-maximum formulas → §8.3 steps 4–6; finite adapted frames → §8.3 step 7 and §5.3. The Lean signature states all six through its native-carrier definitions.

Downstream use: graded affine theorem, 7 clauses: perfect characteristic-p field → §9.2; finitely generated algebra with fraction field → §9.2; finite grading → base §4.1 and §2.2; nonzero homogeneous boundary → base §4.1; smoothness off → base §3.3; finite cover from SR → §8.3; resolving homogeneous nonzero centre from RC → §9.1 and §9.2 steps 3–4. The Lean predicate GAR retains the support comparison, smoothness and monomial-ideal clauses of resolving.

### Filed text

Compared the eleven numbered sections of the filed text of board issue 40703, including the additions embedded in its Needs paragraphs. The conditional status is read with the filed opening's explicit explanation that nothing asserts §§4, 9 or 10, rather than treating the isolated theorem prose as unconditional.

| filed section | package location | disposition |
|---|---|---|
| 1 | §§2.1–2.3; LFR addition | reworded; weight vocabulary cited from Part V §1.1 |
| 2 | §§7.1–7.4, §§1.2–1.3; SQE addition | reworded; common vocabulary cited from Part V §§1.2–1.4 |
| 3 | §§1.5, 3.1–3.2, 8.1 | cited from Part V §§2.1–2.3, with the general adapted-pair variant retained |
| 4 | §§4.1, 6.1–6.2 | reworded; named proved-in-source input retained |
| 5 | §§3.5–3.6, 8.2; DDR addition | moved; homogeneous frame theorem retained |
| 6 | §§1.4, 3.3–3.4, 4.2–4.7, 5.1–5.3; DVF additions | moved: the design records Part III §7(i) → 4.2, §7(ii) → 4.3, §8 → 4.6/5.1/5.2, §7(iii) → 4.4, §10(ii) → 1.4 and §16 → 5.3 |
| 7 | §8.3 | reworded, conditional on SR as the filed status specifies |
| 8 | §8.4 | cited from Part V §2.4; explicit nonzero convention, zero represented by {1},{1} |
| 9 | §9.1 | cited from Part V §7.4; composite source proof and named-input status retained |
| 10 | §9.2 | reworded, conditional on the two named inputs as filed |
| 11 | Conventions, Characteristic paragraph and layer hypotheses | moved |

Filed text: 11 sections compared; departures: none. The Part III ownership move was explicitly recorded in the design; the package carries that move and keeps the orbit-existence and frame-transfer routes marked outline. The earlier corrections to weight uniqueness (F03) and homogeneous shifts/finite-transcendence-degree generality (F04) remain carried as corrected.

### Beyond the filed text

The package adds the general monoid-weight criterion (§2.2(a),(c)), the limited uniqueness statement and negatively infinite counterexample (§2.1), the explicit log-volume API (§3.4), detailed native-carrier definitions for the three acceptance signatures, general supplier expansions, and worked Checks. R01 concerns one of those added Checks. The changes in build order put shifts and orbit inputs before the simultaneous-refinement consumer.

Source independence: 21 passages compared with 2 sources (the 15 sampled passages, five further passages in §§2.1, 4.4, 6.1, 8.3 and the Lean headline documentation, and Tei03's graded-ring passage); no copied expository passage identified. OAI26lib has the largest share: all 47 explicitly marked OAI26lib locator groups in the body, against one Tei03 reference entry carrying two locators. The source is a collection of modules rather than a book with a table of contents; its module organization and Tei03's contents were compared. The dependency chain weight → frames/motions → orbits → refinement/finite cover → resolution explains the order; it is not a traversal of Tei03's chapters.

Research link: The README places these implications in the route from positive-characteristic graded affine resolution to the named log-resolution input. OpenAI (2026), G/AffineResolution.lean and G/MarkedAlgebra/Orbit.lean, carry the two terminal constructions; Teissier (2003), §2.3 and Proposition 3.5, supplies the associated-graded valuation background.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried”, covers the unrefereed OpenAI mathematics collection used here. The opened weight, frame-cover, affine-resolution and resolving-centre modules carry these targets and their central notions. The subject is algebraic geometry and valuation theory, and the pinned valuation, p-basis and differential APIs supply its lowest layer.

## Not verifiable

OAI26lib was read as source text, not built or audited through all of its transitive dependencies. The verified claim is that the named declarations and their proof terms are present with the stated hypotheses, not an independent kernel certification of that external development. The four transient HTTP 503 failures were resolved by retrying the same author-repository URLs; no source request remains outstanding. No legal source host was substituted.

Automatic checks set aside as false positives: the unresolved SQE §3.5 and DVF §8.5 citations are the supplied addition units; the seven allegedly missing local Lean names are declared in this package and elaborate. The open-revision matches for DDR §0.27 and LFR §5.7 identify the different subjects in C01, not proof providers for this package's additions.

## Source issues

- none

## For the human reviewers

- `Suggested.lean` adapts the vocabulary of openai/math's resolution modules, including Weight and CartierFrame. OAI26lib is recorded as Apache-2.0; source reuse and attribution requirements remain for human licence review. No external proof code was copied into the package by this review.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "2c94c285c51cb19eb5752f091924cc00fb21f7c1", "job": "REV-PKG-ResolutionInPositiveCharacteristicPartII", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-30"} -->
