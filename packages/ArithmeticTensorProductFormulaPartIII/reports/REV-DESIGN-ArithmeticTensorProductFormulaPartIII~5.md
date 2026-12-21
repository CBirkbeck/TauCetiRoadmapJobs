<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41682#issuecomment-7930068020 -->
Review (codex) of 6f1316b

Verdict: accepted

**Source independence:** 20 passages compared with 4 sources, including the pinned-library comparison; no copied prose identified. Largest share OAI26lib, 32 of 35 Locators paragraphs. Its module/import structure and ACT's contents were compared with the layers: the organization follows the target dependencies.

**Research link:** OpenAI (2026), OAI26lib Exact/Exists, Cloud/System and HeckeWeil/T/Prices, constructs stationary arithmetic tensor-price laws from flats. ACT Theorem A.1 gives the related planar adelic comparison. This connection rests on the source statements and README; the rational-flat input remains explicit.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”: openai/math carries the tensor prices, anchors, thermal families and extraction theorem. The decision covers their unrefereed status and research fit. The subject is arithmetic tensor geometry, convexity and probability; the opened declarations connect it to number-field places, compact spaces and regular measures already represented at the pins.

**Summary.** Accepted with no findings, small corrections or format notes. The previous soft-maximum finding is repaired, and the sampled statements retain the hypotheses and quantifier order of their sources. The dependency and section checks pass; this design lane does not elaborate Lean.

## Previous finding

| previous finding | repaired passage | assessment |
|---|---|---|
| F01 (P2), the soft-maximum comparison omitted nonempty real inputs | Conventions, line 31: “For w > 0 and a nonempty finite family of real inputs, soft_w agrees with Tau Ceti `TauCeti.softMaximum` at inverse temperature 1/w”; supplier contract, line 1061: “on nonempty finite real families” | Repaired. The former comparison is no longer asserted for empty or extended-real inputs. |

The pinned `TauCeti/Analysis/SpecialFunctions/Log/SoftMaximum.lean`, lines 51–52, defines the real-valued expression log(Σ exp(βx))/β. Lines 82–85 prove its empty value is 0. Thus the two new qualifications are necessary and sufficient. The additional statement that bottom entries contribute nothing agrees with the imported convention in `packages/ArithmeticTensorProductFormula/design/README.md`, lines 32–34. The other occurrences in §§1.4, 3.1–3.3, 10.1 and the supplier contract do not identify an empty extended-real sum with the native function.

## Verified sound

This is an incremental review of a design: the repaired passages were reviewed afresh, the 15 requested targets were sampled again, and the unchanged numerical rows below are retained from the earlier adversarial pass. Retention applies to computed rows, not to an earlier blanket assertion of soundness. The README has 16 layers and 35 numbered sections. The plan parses as JSON, and its stated mathematical targets agree with the README at the sampled interfaces. No design file was edited.

The headlines are §15.1 (thermal families from a rational flat), §§15.2–15.3 (AP/BAP and the planar consequence), §3.2 (recognition from a crude bound), and §8.1 (dominated monoid homomorphisms). There is no `Suggested.lean` in this design. Elaboration: **not available (this lane does not elaborate; say so in the report)**. There are consequently no sorried declarations to probe for padding and no binder or import test claimed. At package stage the monoid theorem can be stated on native carriers; the tensor headlines require the genuine tariff/layout/price interfaces, not arbitrary predicate stand-ins.

### Adversarial values

The unchanged rows are the earlier review's computed evidence, retained after reading the corresponding design passages. The first row and the following supplementary table are the repair and present sample checks. These examples test signs, constants, empty inputs and hypothesis boundaries; they are not proofs of the general theorems.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Units, repaired soft maximum | w=1, empty family; then (0,0) | extended empty value −∞ versus native 0; nonempty values ln 2 = ln 2 | comparison now excludes empty inputs | repaired |
| 1.1 coefficient normalisation | K=ℚ(i), x=1+i | complex absolute value √2; finite absolute value 2^(−1/2); both weights 1 | weighted logs cancel | none |
| 1.2 spectator costs | A=[1], singleton / empty spectator, cold tariff | operator norms 1 / 0, both ≤1; cost bound 0 | equality requires nonempty spectator | none |
| 1.2 nonzero matrix qualification | A=[0], singleton spectator | operator norm 0, not 1 | hypothesis correctly excludes it | none |
| 1.3 thermal scalar law | K=ℚ(i), x=1+i, temperature t | t ln√2 + t ln(2^(−1/2)) = 0 | product equality and weights agree | none |
| 1.4 nonarchimedean bounds | ℚ with 2-adic value, T=(3,4), then (3,1/4) | max(1,1/4)=1, logarithm 0; max(1,4)=4, logarithm ln4≈1.386294 | repaired examples distinguish the norms | none |
| 1.4 archimedean bounds | ℝ, T=(3,4), λ=1 | ln4≤ln5≈1.609438; soft_(1/2)(ln3,ln4)=ln5 | correct | none |
| 2.1 pull-back of a flat | endpoints at distance 3; isometry / dilation by 2 | pulled distances 3 / 6, required distance 3 | isometry necessary for this conclusion | none |
| 2.1 zero dimension | E={0}, p=0 | all wire distances 0=dist; nonzero tensor price 0 | flat and dimension-zero restriction consistent | none |
| 3.1 shared-bit rate | one-site ℓ² price, temperature 1 | price ln√2; division by ln2 gives 1/2 | normalisation correct | none |
| 3.2 recognition | two scalar summands 1,1, one real site | sum value ln2; soft_(1/2)(0,0)=(ln2)/2; soft_1(0,0)=ln2 | Fold needs the extra tariff charge | none |
| 3.2 nonarchimedean Fold | ℚ₂, scalar entries 3 and 4 | absolute value of 7 is 1≤max(1,1/4)=1 | cold Fold bound holds | none |
| 3.3 endogenous rate | cold wire of length 3, binary label | price 3 ln2; rate 3; Fold width 3 | constants agree | none |
| 4.1 height negative control | Q≡−∞, K=ℚ, s={∞,2}, a_v=−1, Z=T^n | errors 0≤e^(−n), price bound −∞≤−∞, but rate sum −2<0 | predicate excludes bottom function | none |
| 4.2 placement subadditivity | binary wire, opposite unit displacements | H at sum 0≤ln2+ln2 | inequality holds | none |
| 4.3 change of units | t=2, b_v=2a_v | b_v/t=a_v; weighted sum of b is twice the sum of a | positive scaling preserves the sign | none |
| 5.1 square device | E={0} | every pair distance 0, required unit distance 1 | positive dimension has content | none |
| 5.2 span composition | x∈V nonzero, J=1, one exact letter | one-vector test has entropy log₂1=0≤εn | boundary instance fits | none |
| 5.3 height from devices | one-site T=1, H=0 off zero, δ>0 | nonzero Z costs 0>−nδ; Z=0 has error 1, so a_v≥0 | nonnegative sum | none |
| 6.1 CN inequality | x=0,y=2,o=1,z=3,t=1/2 in ℝ | left 4; right (9+1)/2−4/4=4 | equality | none |
| 6.1 excluded metric | ℓ¹-square Check | left 4; right 1/2+1/2−1=0 | CN is not a law of every metric | none |
| 6.2 homogeneity | right-triangle width, dilation by 3 | (2+√2)/2≈1.707107; dilated value≈5.121320 | factor 3 | none |
| 6.3 minimal-flat square devices | dimension 0 versus a unit segment | all pair distances 0 versus segment distance 1 | zero space cannot meet the outline definition; positive dimension retained | none |
| 7.1 repaired exactness equivalence | point, p=0, r=2, nonzero T | p(dilated)=0=2p; H(dilated)=0=2H | exact despite not imposing homogeneity separately | none |
| 7.1 repaired zero-tensor case | T=0, r=2 | H(dilated)=−∞=2·(−∞) | no condition on a nonzero object is lost | none |
| 7.1 repaired wire case | E_01(2), r=2 | p(dilated)=2=2·1; H(dilated)=2ln2=2H | dilation equation equivalent after dividing by ln2 | none |
| 7.1 translation and subadditivity route | translate unit wire; then f=g its placement | translated price ln2=ln2; joint-convexity step gives 1≤1, while dilation gives p(2f)=2 | translation independent; last step needs homogeneity | none |
| 7.2 anchor rescaling | a saving of one bit | saving ln2≈0.693147 nats>0 | strict saving preserved | none |
| 8.1 dominated homomorphism | p(g^n)=(2^n+1)/2 | p(g)=1.5, p(g²)=2.5; q(g)=2, q(g²)=4; limiting root 2 | selected growth value consistent | none |
| 8.1 boundary hypotheses | p≡0; trivial monoid with p(1)=1 | first forces q(1)=0≠1; second q(1)=1, roots 1 | normalisation matters | none |
| 9.1 burst | U=(1), T=(1,1), one infinite site, t=1 | ln√2 = 0+(1/2)ln2 | equality; finite-place charge instead gives 0=0 | none |
| 9.2 rate bound | singleton infinite site | ρ=1/2=w+c=0+1/2 | bound sharp | none |
| 10.1 candidate extraction | scalar 1, A=−1, B=2 | q=0<1; Z=0 gives price −∞≤−n and error charge 0≤2n | conclusion consistent | none |
| 11.1 invariant probability | singleton space, nonnegative constants | mass 1; ∫c=c≥0 | conclusion holds | none |
| 11.1 empty space | X=∅, zero function in the additive monoid | no point satisfies the existential premise; a probability would require 0=1 | premise excludes emptiness | none |
| 11.1 noncommuting negative control | hyperbolic matrix [[2,1],[1,1]] and its translation conjugate on ℙ¹(ℝ) | fixed points (1±√5)/2 and (3±√5)/2, disjoint | no probability supported on both fixed-point pairs | none |
| 11.2 surplus | scalar T=1 | each n_v(0−0)=0; all finite sums 0 | weighted and unweighted conventions agree | none |
| 11.3 climate sign | ℚ, T=2, t=1 | sum over {∞} is ln2; over {∞,2} is ln2−ln2=0 | adding finite integral terms lowers the sum | none |
| 12.1 denominator clearing | ℚ, T=1/2 | gains −t ln2,+t ln2; total 0 | scalar correction has finite support and zero sum | none |
| 13.1 grid boundary | nonempty I, n=0 | one origin, zero checks; probe equals the shared label | no out-of-range check used | none |
| 13.1 boards | cardinality I=1,n=1 | four grids, two boards with first bit 0; probe=(1,1) | indexing and restrictions agree | none |
| 13.2 parity bounds | same singleton, w=0, infinite place | lower bound 0; upper (t/2)ln2=t ln2−(t/2)ln2 | lower and burst signs consistent | none |
| 14.1 coefficient continuity | T=(3,4), T′=(3,0) | abs(5−3)=2≤4=norm(T−T′) | stated continuity Check holds | none |
| 15.1 completion family | ℚ(√2) | two real weights 1/2+1/2=1; closure of each image in ℂ is ℝ | completions covered without total complexity; ℂ-family not dense | none |
| 15.2 AP/BAP | ℚ(i), E=ℝ² | complex-place weight 2/2=1; dimension 2≥2 | hypotheses and units agree | none |
| 15.3 planar consequence | ℚ(√−3), dimension 2 | positive dimension 1≤2≤2; complex-place weight 1 | cited planar input fits | none |
| 16.2 manuscript units | scalar 2, t=1 | H=0, finite value −ln2, deficit ln2=archimedean height; 1 bit·ln2=ln2 | comparison retains the temperature | none |
| proposed descent addition | ℚ→ℚ₃, T=(1,0), U=(3,1) | a=1/3 residual norm 3; b=0 residual norm 1≤3 | conclusion holds | none |
| proposed descent, field requirement | ℤ→ℚ_p, T=1,U=p | a=1/p gives error 0; every integral b gives error 1 | counterexample outside the hypotheses | none |
| proposed tilt addition | Euclidean norm, x₁=e₁,x₂=e₂,u=(1,1) | f(u)=√2=Σg(x_i); f(u)−f(u−e₁)=√2−1<1/√2=g(e₁) | passing the premise to the tilt is needed; termwise domination is not used | none |

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Repaired convention, nontrivial inverse temperature | w=1/2, x=(ln3,ln4) | (1/2)ln(9+16)=ln5; native β=2 gives ln25/2=ln5 | equal | none |
| Repaired convention, bottom entries | w=1, (−∞,0), then (−∞,−∞) | extended values ln1=0 and −∞; native real carrier cannot contain either tuple | real-input qualification excludes these | none |
| Repaired convention, w=0 | (0,0) | roadmap maximum 0; native softMaximum 0 is 0 by total division | equality at positive temperature makes no claim here | none |
| 3.1 rate | singleton site, t=2, binary label | price 2ln√2=ln2; rate (ln2)/(ln2)=1=c_C | equal | none |
| 4.3 height units | ℚ, T=(1,1), base 2 versus base e | arch=1/2 bit; added infinite rate ln√2=(ln2)/2 nats | positive unit conversion | none |
| 5.3 scalar height | T=1, δ=1, n≥1 | nonzero Z has H(Z)=0>−n; Z=0 has error 1, forcing a_v≥0 | rate sum ≥0 | none |
| 6.1 CN, endpoints | t=0, o=x=0, z=3 | left 9; right 9+0−0=9 | endpoint included | none |
| 6.2 homogeneity at zero | any object, r=0 | all legs colocated: 0=0·H(x) | r=0 handled separately from positive scaling | none |
| 7.2 bit conversion | binary wire at distance 2 | H=2ln2; dilation by 3 gives 6ln2=3H | positive scaling preserves exactness | none |
| 8.1 bounded orbit | p(g^n)=(2^n+1)/2, n=1,2 | p=3/2,5/2; homomorphism q=2,4; for b=3, p(g^n)<3^n for n≥1 | correct strict eventual bound | none |
| 11.1 empty space | X=∅, 0∈S | there are 0 points witnessing 0≥0; total measure of ∅ would be 0, not 1 | feasibility excludes the empty case | none |
| 14.1 continuity | T=(3,4), T′=(3,0), t=w=1 | absolute difference of norms 2≤4=norm(T−T′) | correct direction | none |
| 15.1 real places | K=ℚ(√2), dim E=1 | 2 real places; each completion ℝ, closure of K there ℝ; closure in ℂ has imaginary coordinate 0 | completion conclusion applies; complex-family conclusion excluded | none |
| 15.2 AP/BAP | K=ℚ(i), d=2 | real places 0, complex places 1; closure ℂ; dimension threshold 2≤2 | both conclusions follow given F₂ | none |
| 15.3 plane restriction | E=ℝ embedded as x↦(x,0) | distances between 0 and 2 are 2=2; dim 1≤2 | planar flat restricts as required | none |
| 16.1 scalar comparison | K=ℚ(i), c=1+i, λ=t=1 | infinite gain ln√2; finite gain −ln√2; sum 0 | manuscript scalar normalization agrees | none |

### Seeded source checks

OAI26lib files below are relative to `lean/OAI/NumberTheory` at the recorded commit 25d68c0; numbers in this table refer to their cached source extractions. The formal library is read as text, not built. No locator is labelled unverified in the design. “Route detail” disclosures about unread proof bodies are not claims that the stated declaration could not be located.

| sampled target | source opened and comparison |
|---|---|
| 1.3 Thermal families and the two statements | OAI26lib HeckeWeil/T/Defs.lean, Thermal 214–230, ArithmeticPrices 249–253, BigArithmeticPrices 275–279. All six fields agree, including support rather than almost-everywhere compatibility and unconditional HasSum. H is chosen before all positive temperatures. |
| 3.1 Books, rules and the shared-bit rate | Core/Book.lean 26–59, 67–79: Book, Rules, Direct. The price laws omit exactly the direct-sum law. The design explicitly generalizes the site's normed-group presentation to a set with pair widths; its recognition proof uses local labels, not addition of sites. |
| 4.1 The adelic height inequality | Exact/Anchor.lean 28–39: nonzero integral tensor, finite s containing infinity, δ>0, infinitely many n, and Z depending on v and n. Dividing the source rates by t>0 gives this definition. General Q is an added definition, not an existence claim. |
| 4.3 Comparisons | Exact/Anchor.lean 31–39 and OAI26RHE Definition 3.44, printed p.157, 8045–8054. The latter uses positive decay rates at finite places and an upper bound by archimedean height; the sign reversal is recorded. ArithmeticTensorPrices §11.1 has the two older predicates. |
| 5.3 Square devices give the adelic height inequality | Coffer/Close.lean, fence_flat 22–44, and Coffer/Short.lean, fence_square 227–241. The former reduces to finite nonempty site sets; the latter consumes square devices and Euclidean wires. The design states the broader finite-place and infinitely-many-powers predicate explicitly, with the required law and span-composition inputs. |
| 6.1 The CN inequality for classes of wire pseudometrics | Transcendence/Tensor/WireGeometry/Comparison.lean, Family.cat 301–304. The interval [0,1], Between conditions and all three terms agree. The class hypotheses are supplied by ArithmeticTensorPricesPartII §§6.1–6.2,8.4, not by arbitrary pseudometric structure. |
| 6.2 Minimal flats are homogeneous | Cube/Base.lean, Base 22–24, Homog 27–28, base 50–52, Base.homog 107–108. The compact minimal-price construction and the full r≥0 definition agree. The current PlanarPricesInPositiveCharacteristic §5.3 supplies compactness and positive homogeneity; r=0 is colocation. |
| 7.2 Anchors from flats | Exact/Exists.lean, anchor_exists 60–81: explicit rational seed and Nontrivial E. The source constructs H before choosing coefficient fields and temperature. Its assembled law class is not imported as unconditional flat existence by this design. |
| 8.1 Dominated homomorphisms | ExtendedRiemannHypothesis/Price/Envelope/Extract.lean, extract 65–68. Nonnegativity, normalization, bounded orbits, multiplicative q and strict eventual growth all agree. FritzVS2 Theorem 2.4, printed pp.10–11, 385–402, is only a comparison: it requires a preordered semiring and a power-universal element. |
| 11.1 An invariant probability by separation | Cloud/Mean.lean, Good 36–39 and stationary 142–145. The source additionally assumes all nonnegative functions belong to S. The design openly removes that assumption using its separate mean/Radon/Markov–Kakutani route; feasibility of zero ensures nonemptiness. |
| 14.1 Thermal families from an anchor | Parity/Correction.lean, Anchor.thermal 116–123. The conclusion is Thermal for every positive t with density at infinity, without total complexity or positive dimension as extra hypotheses. The support and continuous-image measure interfaces are present at the pins. |
| 15.1 Given a flat on E | Prices.lean, actual_dense 31 and anchor 54–60, with Exact/Exists.anchor_exists and Parity/Correction.Anchor.thermal above. The general completion statement is a composition of these results, explicitly not attributed to a standalone source declaration. |
| 15.2 The statements (AP) and (BAP) | Prices.lean 33–49 and TargetAPI 62–72. Total complexity gives the required density. The design keeps the flat assumption and states the dimension-specific consequence alongside the all-dimensions one. |
| 15.3 The plane | ArithmeticTensorPricesPartII §8.4(d) gives the characteristic-zero planar flat. Restriction via §2.1 and §15.1 gives dimensions 1 and 2. ACT Theorem A.1, printed p.6, is compared, not substituted for this supplier. |
| 16.1 Adelic comparison | ACT Theorem A.1, printed p.6, 283–312; Lemma A.6, p.12, 588–592; Lemma A.10, p.21, 1061–1062; Lemma A.11, p.23, 1135–1143; simultaneous selection, p.24, 1213–1227; A9, p.25, 1249 onwards. The extra plurisubharmonicity, different construction route and coefficient-family differences are stated. |

### Suppliers, ownership and dependency direction

The closest open roadmaps were opened through the roadmap service; main's ArithmeticTensorPrices, PadicFunctionalAnalysis and ConvexAnalysisAndDuality were also read directly. Main has no ArithmeticTensorProductFormulaPartIII folder. The open-head ownership search found wire-class comparison inside ArithmeticTensorPricesPartII's route, rather than a competing owner of the present thermal-family construction. Generic CAT(0) comparison belongs to CATZeroSpaces; deriving it from the special wire-class axioms is the explicitly assigned local §6.1. Native searches did not identify thermal prices or the dominated monoid extraction theorem already provided at the pins. These are object searches, not an assertion that every possible synonym was exhausted.

The following table retains the earlier resolved interfaces, checked against the current supplier statements for this review. The only repaired cross-roadmap comparison is the convention's use of Part I; its row is added below. Proposed additions are design-stage statements with their routes written in the supplier contracts, not assertions that those ids already exist on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.1 repaired Check | ArithmeticTensorPricesPartII §1.2(a) | yes, open #6991 | yes | translation invariance for the nonarchimedean local price with Euclidean two-point width |
| 7.1 exactness comparison | ArithmeticTensorProductFormula §2.3 | yes, design | yes | positive dilation and translation are the exactness laws |
| 7.1 | ArithmeticTensorProductFormula §1.3 | yes, design | yes | Gaussian-width laws and two-point normalisation |
| 7.1 | ArithmeticTensorProductFormula §2.4 | yes, design | yes | cold/nonarchimedean dictionary |
| 7.1 | ArithmeticTensorPrices §9.2 | yes, main | yes | moving-leg bound, clause (c), lines 631–649 |
| 7.1 | ArithmeticTensorPricesPartII §8.4 | yes, open #6991 | yes | dual-test prices and their laws |
| 7.1 | PlanarPricesInPositiveCharacteristic §1.4 | yes, open #7654 | yes | local-price interpretation of dual-test prices |
| 7.1 | PlanarPricesInPositiveCharacteristic §5.1 | yes, open #7654 | yes | joint convexity of placements |
| 7.1 | PlanarPricesInPositiveCharacteristic §5.2 | yes, open #7654 | yes | shared-bit value on a convex subset; does not require homogeneity |
| 1.1–1.4 | ArithmeticTensorProductFormula §§2.1–2.3 | yes, design | yes | tariffs, layouts, price rules and topology; the repaired empty-family convention now agrees |
| 2.1 | ArithmeticTensorPricesPartII §8.4 | yes, open #6991 | yes | dual-test price carrier and wire pseudometric |
| 2.1 | PlanarPricesInPositiveCharacteristic §1.2 | yes, open #7654 | yes | pull-backs and scaling, including the wire-distance formula |
| 3.1–3.3 | ArithmeticTensorProductFormula §§2.2–2.3, 3.1–3.2 | yes, design | yes | laws, views, shared labels and expansions |
| 3.2 | LargeDeviations §6.1 | yes, main | yes | type count, lines 750–775; coordinate counts of words of length n lie in 0,…,n |
| 3.3, 9.2 | ArithmeticTensorProductFormula §1.3 | yes, design | yes | Gaussian width and translation invariance |
| 4.3 | ArithmeticTensorPrices §§8.3, 11.1 | yes, main | yes | flexible prices, finite-place height predicate and archimedean obstruction, lines 557–575 and 737–751 |
| 4.3 | ArithmeticTensorPrices §11.4 | proposed here | yes | full finite-set-of-places predicate and both implications, README lines 1071–1074 |
| 5.1–5.3 | ArithmeticTensorPricesPartII §§8.4, 9.0 | yes, open #6991 | yes, with the differences stated here | dual-test laws and square-device definitions; §5.3 supplies the arbitrary-dimensional, all-finite-sets, infinitely-many-powers extension |
| 5.3, 11.3, 12.1 | ArithmeticTensorPrices §2.1 | yes, main | yes | weighted product formula and integral sign, lines 134–150 |
| 6.1 | ArithmeticTensorPricesPartII §§6.1, 6.2, 8.4 | yes, open #6991 | yes | wire laws, class stability, compactness and insertion; the explicit CN target is local §6.1 |
| 6.2 | PlanarPricesInPositiveCharacteristic §5.3 | yes, open #7654 | yes | compactness, minimality and positive homogeneity on real normed spaces |
| 6.3 | ArithmeticTensorPricesPartII §§6.2, 8.4, 9.0 | yes, open #6991 | yes | metric-class inputs and device definitions; it does not itself assert this higher-dimensional conclusion |
| 9.1–9.2 | ArithmeticTensorProductFormula §§2.1, 2.3, 3.1–3.2 | yes, design | yes | tariff charge, rules, shared labels and expansions |
| 10.1 | PadicFunctionalAnalysis §1.5 | proposed here | yes | full field-to-field distance-descent statement and pivot proof, lines 1098–1102 |
| 11.1 | ArithmeticTensorPricesPartII §4.1 | yes, open #6991 | yes | mean from the pointwise feasibility condition; restrict to continuous functions |
| 11.1 | ClassicalErgodicTheory §0.6 | yes, main | yes | Radon representation and compactness, lines 353–363; feasibility for zero ensures X is nonempty |
| 11.1 | AmenableGroups §9.2 | yes, main | yes | common fixed point for commuting continuous affine maps, lines 1293–1310 |
| 13.1–13.2 | ArithmeticTensorProductFormula §§1.3, 2.2–2.3, 3.1 | yes, design | yes | width, restriction layouts, prices and shared labels |
| 13.2 | ConvexAnalysisAndDuality §3.9 | proposed here | yes | group-form tilt statement and proof, lines 1106–1111 |
| 14.1 | ArithmeticTensorProductFormula §2.3 | yes, design | yes | price carrier and topology for the continuous support map |
| 15.3 | ArithmeticTensorPricesPartII §8.4(d) | yes, open #6991 | yes | planar flat, with its own stated status retained |
| proposed height addition | ArithmeticTensorPrices §§2.1, 8.3, 11.1 | yes, main | yes | positive scaling and adding the infinite places give exactly the two older consequences |
| proposed tilt addition | ConvexAnalysisAndDuality §3.1 | yes, main | comparison only | directional derivatives, lines 414–431; the more general abelian-group proof is supplied in full here |
| repaired Conventions | ArithmeticTensorProductFormula §2.3 and its Units convention | yes, design | yes | real-input comparison only; empty extended maximum is −∞ |

The three proposed additions have explicit statements: the height predicate and two consequences, descent of max-norm distances over an arbitrary field embedding, and the abelian-group tilt inequality. The first uses the older height predicates without replacing them. The descent proof needs neither completeness nor a discrete value group: a largest pivot makes the residual orthogonal in the maximum norm. For the tilt, the finite sum premise passes through the limits of differences; the proof does not compare differences merely from g≤f. Their numbered destinations remain ArithmeticTensorPrices §11.4, PadicFunctionalAnalysis §1.5 and ConvexAnalysisAndDuality §3.9. Local §§3.2,5.2,6.1,11.1 retain the ownership assigned to this roadmap.

Overlap check: read ArithmeticTensorPricesPartII (#6991), PlanarPricesInPositiveCharacteristic (#7654), and ArithmeticTensorPrices (main, also named by the closest-open lists through #7654, #5447 and #7134); dual-test carriers, spans, wire laws and planar devices belong to ArithmeticTensorPricesPartII §§6.1–6.2,8.4,9.0; pull-backs, joint convexity, shared-bit values and minimal homogeneity belong to PlanarPricesInPositiveCharacteristic §§1.2,5.1–5.3; flexible prices and the earlier height predicates belong to ArithmeticTensorPrices §§8.3,11.1. This design owns the conditional arbitrary-dimensional anchor and thermal-family constructions.

Dependency output:

```text
candidate: ArithmeticTensorProductFormulaPartIII is not in the merge order yet; checked as if placed after PlanarPricesInPositiveCharacteristic (the intake inserts it when its design is accepted)
depcheck: 70 roadmaps, 257 edges, 0 problem(s)
```

Section output:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d)
sections: 0 finding(s) against 4096790ffc40 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD or CYCLE line was reported. The T2 routes remain mathematical existence arguments, not computational deliverables. None replaces the rational-flat input with a good-prime restriction or assumes its conclusion as an input.

### Pinned interfaces

| declaration opened or located at the pin | file and line | relevant restriction |
|---|---|---|
| TauCeti.softMaximum; softMaximum_eq_zero_of_isEmpty | TauCeti/Analysis/SpecialFunctions/Log/SoftMaximum.lean:51,82 | real coordinates; empty value 0 |
| NumberField.FinitePlace.norm_embedding | Mathlib/NumberTheory/NumberField/Completion/FinitePlace.lean:192 | norm equals adicAbv; local-degree renormalization is separate |
| NumberField.InfinitePlace.Completion.denseRange_coe | Mathlib/NumberTheory/NumberField/Completion/InfinitePlace.lean:192 | dense in the completion, not automatically in ℂ |
| NumberField.InfinitePlace.Completion.surjective_extensionEmbedding_of_isComplex | Mathlib/NumberTheory/NumberField/Completion/InfinitePlace.lean:297 | complex-place hypothesis |
| MeasureTheory.Measure.Regular | Mathlib/MeasureTheory/Measure/Regular.lean:317 | finite on compacts and regularity; probability is additional |
| MeasureTheory.Measure.support_mem_ae_of_regular | Mathlib/MeasureTheory/Measure/Support.lean:177 | regular measure has conull support |
| MeasureTheory.Measure.InnerRegularCompactLTTop.map_of_continuous | Mathlib/MeasureTheory/Measure/Regular.lean:994 | Borel structures and continuous map; these are supplied in §14.1 |

Downstream use: thermal families from a rational flat, 6 clauses: rational flat → §2.1; number field and positive finite dimension → §7.2; exact anchor H → §§4.2,7.2; H chosen before coefficient family and temperature → §15.1; density at infinity and t>0 → §§1.1,14.1; regular probabilities, compatible support, stationarity, integrability and unconditional nonnegative sum → §§1.3,12.1,14.1.

Downstream use: AP/BAP, 4 clauses: dimension-specific rational flat → §§2.1,15.2; coordinate isometry → §2.1; total complexity and coefficient family → §1.1; families for every t>0 → §15.1. The planar supplier and its status are retained in §15.3.

Downstream use: recognition and extraction, 5 clauses: tariff and Rules → ArithmeticTensorProductFormula §2.1 and local §3.1; nonempty finite site set and crude bound → §§3.1–3.2; direct-sum rate and Fold width → §§3.2–3.3; normalized nonnegative p with bounded orbits → §8.1; dominated multiplicative q with strict eventual growth bound → §8.1, consumed in §10.1.

Filed text: 16 sections compared; departures: none.

## Filed text

| filed section of board issue 40701 | design location | comparison |
|---|---|---|
| 1, coefficient fields and thermal families | §§1.1–1.3 | reworded; all six thermal clauses and both quantifier orders retained |
| 2, flats | §2.1 | reworded; pull-back, dimension equivalence and conditional higher-dimensional status retained |
| 3, recognition | §§3.1–3.3 | carried; local ownership of the nonarchimedean recognition statement follows the settled supplier assignment |
| 4, height and anchors | §§4.1–4.3; proposed ArithmeticTensorPrices §11.4 | reworded; arbitrary finite s, infinitely many n, positive saving and the two comparisons retained |
| 5, square devices and height | §§5.1–5.3 | carried; the span-composition addition is local §5.2 as assigned |
| 6, minimal flats | §§6.1–6.3 | carried; the CN input is local §6.1 as assigned; positive dimension and T2 square-device route retained |
| 7, exact prices and anchors | §§7.1–7.2 | same mathematical statements; changed Check is beyond the filing |
| 8, eigenvector lemma | §8.1 | reworded; real signed domination tests, normalization and eventual growth quantifiers retained |
| 9, fair books and candidates | §§9.1–9.2 | reworded; four fairness clauses, exact rate bound and compactness retained |
| 10, candidate for each tensor | §10.1; proposed PadicFunctionalAnalysis §1.5 | carried; density only at infinity, strict A+B threshold and coefficient descent retained |
| 11, stationary laws | §§11.1–11.3 | carried; general invariant-probability statement is local §11.1 as assigned |
| 12, all-tensor summability | §12.1 | same; denominator clearing preserves the unconditional sum |
| 13, parity probe | §§13.1–13.2; proposed ConvexAnalysisAndDuality §3.9 | carried; n and n+1 exponents, burst coefficient, support conclusion and T2 lower bound retained |
| 14, thermal families | §14.1 | same; arbitrary number field, density at infinity, all six properties |
| 15, arithmetic statements given flats | §§15.1–15.2 | carried, including the all-dimensions consequence; dimension-specific formulation is also made explicit |
| 16, manuscript comparisons | §§16.1–16.2 | reworded; manuscript-only status and the differences from the formal route retained; printed locators replace source-code line locators |

The changed comparison with the native soft maximum was added by the design and is not a modification of a filed theorem. The recorded ownership assignments account for local recognition, span composition, CN and invariant-probability sections; the filed mathematical statements remain. The supplier additions keep the subjects of the filed additions while using the next ids of the suppliers' layers.

## Beyond the filed text

The design adds compactness at arbitrary tariffs (§1.4), separates the span, CN and invariant-probability inputs (§§5.2,6.1,11.1), makes the dimension-specific consequence explicit (§15.2), cites the planar consequence (§15.3), and adds negative controls and detailed descent/tilt proofs. The repaired native soft-maximum comparison and the Fritz comparison are additional context.

## Source independence and scope

The sampled source statements were compared with the design's formulations; additional comparisons covered the fair-book description, minimality/zoom proof, the repaired convention, the tilt argument and the manuscript selection discussion. Formal signatures and forced formulas are not copied expository prose. ACT's table of contents has its envelope, product inequality and analytic regularity in A7–A9; this design instead separates the monoid extraction, stationary law, parity equality and support pushforward by their mathematical inputs. The formal collection's import structure also does not provide a chapter sequence used as the plan: §§7.2,11.3,13.2,14.1 explicitly assemble the preceding branches. No copied table, figure or exercise list was identified.

Source independence: 20 passages compared with 4 sources, including the pinned-library comparison; no copied prose identified. Largest share OAI26lib, 32 of 35 Locators paragraphs. Its module/import structure and ACT's contents were compared with the layers: the organization follows the target dependencies.

Research link: OpenAI (2026), OAI26lib Exact/Exists, Cloud/System and HeckeWeil/T/Prices, constructs stationary arithmetic tensor-price laws from flats. ACT Theorem A.1 gives the related planar adelic comparison. This connection rests on the source statements and README; the rational-flat input remains explicit.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”: openai/math carries the tensor prices, anchors, thermal families and extraction theorem. The decision covers their unrefereed status and research fit. The subject is arithmetic tensor geometry, convexity and probability; the opened declarations connect it to number-field places, compact spaces and regular measures already represented at the pins.

## Not verifiable

- Elaboration is not available in this design lane. No external Lean build, binder probe or one-tactic probe was performed.
- OAI26lib was read as text. This review does not certify its transitive proof dependencies or kernel-check the external development. In particular the detailed T2 bond, finance, grid-realisation and rotation proofs are not reconstructed here.
- No source required for the seeded statement checks was unavailable. No new source or reference request was needed; the manifest was unchanged.

Automatic checks set aside as false positives: the citation notices for PadicFunctionalAnalysis §1.5 and ConvexAnalysisAndDuality §3.9 concern expressly planned supplier additions whose statements and routes appear in the design; they are not claims that these sections already exist on main.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "6f1316b3217ceb219fabf5725b56bea6e45334a1", "job": "REV-DESIGN-ArithmeticTensorProductFormulaPartIII~5", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
