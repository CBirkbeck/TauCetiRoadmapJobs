<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41682#issuecomment-7925674481 -->
Review (codex) of 27c9829

Verdict: needs_changes

**Source independence:** 21 passages compared with 4 sources; no copied prose identified. Largest share OAI26lib, 32 of 35 Locators paragraphs. Arrangement compared with its module/import structure and ACT's organization: no source-chapter sequence substituted for the mathematical dependencies.

**Research link:** OpenAI (2026), OAI26lib Exact/Exists, Cloud/System and HeckeWeil/T/Prices, constructs stationary arithmetic tensor-price laws from flats. OAI26RHE Theorem 3.27 states the related Euclidean product formula. This connection rests on the opened source declarations and manuscript statement; the roadmap keeps the rational-flat hypothesis explicit.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”: openai/math carries the tensor prices, anchors, thermal families and extraction theorem. The decision covers their unrefereed status and research fit. The subject is arithmetic tensor geometry, convexity and probability; the opened declarations connect it to number-field places, compact spaces and regular measures already represented at the pins.

1. **F01** (P2) The soft-maximum comparison omits the nonempty, real-input hypothesis.

   The convention gives an implementer the wrong identification at empty sums, which the Fold rule includes. In `packages/ArithmeticTensorProductFormulaPartIII/design/README.md`, line 31, the Units and values paragraph says: “For w > 0 it is Tau Ceti `TauCeti.softMaximum` at inverse temperature 1/w.” Its imported convention in `packages/ArithmeticTensorProductFormula/design/README.md`, lines 32–34, assigns −∞ to the empty family and limits this comparison to a nonempty finite real family. At w = 1 and an empty index set, therefore, the roadmap's soft maximum is −∞, whereas the pinned declaration returns 0. This is explicit in `TauCeti/Analysis/SpecialFunctions/Log/SoftMaximum.lean`: `TauCeti.softMaximum` at line 51 uses real logarithm and division, and `TauCeti.softMaximum_eq_zero_of_isEmpty` at line 82 proves the empty value is 0. Its input carrier also contains real coordinates, not arbitrary `WithBot ℝ` coordinates.

   Replace just the comparison sentence by: “For w > 0 and a nonempty finite family of real inputs, it agrees with Tau Ceti `TauCeti.softMaximum` at inverse temperature 1/w.” Retain the extended-real and empty-family convention. On the nonempty family (0, 0) at w = 1, both sides are ln 2; on the empty family, the revised comparison makes no claim and preserves the required value −∞. This repairs commentary, not a filed theorem or the direct-sum law.

**Summary.** The previous finding about homogeneity is repaired, including the added equivalence with the dilation law. One P2 finding remains: the unqualified identification with the pinned real-valued soft maximum fails on an empty family. There are no small corrections or format notes; the dependency checks pass and no departure from the filed statements was identified.

## Previous finding

| previous finding | repaired passage | result |
|---|---|---|
| F01, omitting homogeneity does not imply non-exactness | In §7.1, line 512: “but it does not establish exactness, and its subadditivity step uses homogeneity at 2”; later in the same Check: “this price is exact exactly when p satisfies that equation at the objects of nonzero tensors.” | Repaired. Translation invariance is supplied independently; division by the positive number ln 2 identifies the two dilation equations. At the zero tensor both values are −∞. |

The corresponding test in `packages/ArithmeticTensorProductFormulaPartIII/design/plan.json`, lines 784–786, agrees. OAI26lib, HeckeWeil/T/Exact/Convert.lean, `price` (lines 144–158), `subadd` (162–178) and `exactPrice` (181–204), distinguishes conversion using the wire distance from subadditivity and exactness using homogeneity. ArithmeticTensorPricesPartII §1.2(a) supplies the alternative translation-invariance argument actually used here. The numerical tests below cover every assertion added by the repair. The other necessity Checks in §§3.2, 5.1 and 8.1 have separating instances; the plan's noncommuting-action example in §11.1 also remains a valid negative control. No finding was marked not actionable.

## Verified sound

The review read the 16 layers, their 35 numbered sections, the plan, the source manifest and the filed statements. The plan parses as JSON. This is a design, with no `Suggested.lean`, declaration catalogue or supplier-unit Lean files supplied for review. Elaboration: **not available (this lane does not elaborate)**. Consequently no build, `#check` probe or executable one-tactic probe is claimed. No `set_option`, sorried data or computational algorithm was found in the design. The counting, elimination and finite-grid arguments are mathematical proof routes.

### Adversarial computations

These are computations of test instances, not proofs of the general assertions. They cover the seeded sample, all headline families, the changed Check and R01. The other rows retain or recompute concrete tests rather than inheriting an earlier claim that a section was simply sound.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Units, soft maximum | w=1, empty family; then (0,0) | extended empty value −∞ versus native 0; nonempty values ln 2 = ln 2 | empty comparison false | R01 |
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

### Seeded source sample

All 15 requested targets were compared with the cited statements. OAI26lib locators below are module paths relative to `lean/OAI/NumberTheory`; their line numbers refer to the numbered source extractions. The library was read at commit 25d68c0, not built. The source service supplied Cube/Base, Cube/Proof and Parity/Upper under the existing source key; no manifest entry was replaced. No locator was explicitly marked unverified in the design; statements whose proof bodies the author did not read are distinguished by their Route detail, rather than treated as missing sources.

| sampled target | source and result of comparison |
|---|---|
| 1.3 Thermal families and the two statements | OAI26lib HeckeWeil/T/Defs.lean, `Thermal`, lines 214–230; `ArithmeticPrices`, 249–253; `BigArithmeticPrices`, 275–279. Probability, regularity, compatible support, stationarity, integrability and unconditional sum agree. The existential H precedes every positive temperature; the two statements retain total complexity and dimension at least 2. |
| 2.1 Flats and their pull-backs | OAI26lib HeckeWeil/Flats/Spec.lean, `API`, 15–16, and HeckeWeil/T/Prices.lean, `anchor`, 54–60, name the rational-flat input. PlanarPricesInPositiveCharacteristic §1.2 supplies pull-back and the formula for its wire distance. An orthonormal frame gives the dimension comparison; this does not assert existence of higher-dimensional flats. |
| 3.2 Recognition from a crude bound | OAI26lib HeckeWeil/T/Core/Fold.lean, `Split.rate`, `Split.tag`, `Split.crude`, lines 106–138, and Core/Direct.lean, `split`, `fold`, `endogenous_fold`, 64–95. A finite nonempty site set, Rules and a crude bound are retained. The type expansion uses only the site labels, so the design's set-of-sites formulation does not require the source's ambient normed-group structure. |
| 3.3 Prices fold at their rate | OAI26lib HeckeWeil/T/Core/Direct.lean, `Price.split` and `Price.fold`, 100–103, together with Core/Fold.lean. Split fixes rate w+c; the ordinary sum pays the additional cardinality(s)·c. The real one-site computation separates the two widths. |
| 4.1 The adelic height inequality | OAI26lib HeckeWeil/T/Exact/Anchor.lean, `Anchor`, 28–39. Integral nonzero input, finite s containing infinity, positive saving, and infinitely many powers agree. Source rates include t; dividing by t>0 gives the design's rates. The definition for arbitrary Q is explicitly broader than the field of the Anchor structure, not an asserted existence theorem. |
| 6.1 CN inequality for wire classes | OAI26lib Transcendence/Tensor/WireGeometry/Defs.lean, `Between`, `Laws`, `Family`, 55–86, and Comparison.lean, `Family.cat`, 301–304. Closedness, pull-back, nonnegative scaling, insertion and the wire laws are part of the class. The inequality and the parameter interval agree; ArithmeticTensorPricesPartII §§6.1–6.2, 8.4 supply these properties for the class used later. |
| 6.3 Minimal flats have square devices | OAI26lib HeckeWeil/T/Cube/Base.lean, `Base.certified`, 167–195, and `reduction`, 243–257; Cube/Proof.lean, `square`, 228–230. The source has a nontrivial E and the wire-law/geometry inputs. The design keeps positive dimension and cites §6.1 and the price laws, rather than inferring devices merely from compactness. |
| 7.2 Anchors from flats | OAI26lib HeckeWeil/T/Exact/Exists.lean, `anchor_exists`, 60–94; Exact/Convert.lean, `exactPrice`, 181–204. A number field, nontrivial finite-dimensional E and a rational flat are inputs. The design supplies minimality, square devices and the height property before converting bits to nats. The all-dimensional flat instance is not consumed. |
| 9.1 Fair books and candidates | OAI26lib HeckeWeil/T/Extract/Fair.lean, `Fair`, 29–42; Cloud/Contract.lean, `Candidate`, 55–58. All four fairness conditions agree. Burst requires a nonempty index and joint injectivity of the sitewise copies; inherited cost uses the operator norm. |
| 9.2 Rates, recognition and compactness | OAI26lib Cloud/Contract.lean, `Fair.rate`, 68; candidate recognition, 79; shift and limit, 86–98; compactness, 123. Core/Compact.lean, continuous real coordinates and compactness, 135–170. The rate upper bound and closed conditions agree. Compactness here does not assert candidate nonemptiness independently of §10.1. |
| 11.3 Climates exist | OAI26lib HeckeWeil/T/Cloud/Feasible.lean, `feasible`, 76–97, and Cloud/System.lean, `Climate`, `exists_climate`, 163–183. Anchor, density at the infinite places and positive temperature are explicit. Finite-place surplus is nonpositive on integral tensors; this gives the direction required when combining tests. |
| 13.1 Grids, boards and the probe | OAI26lib HeckeWeil/T/Parity/Grid.lean, 23–56, and Test.lean, 25–77. Origins use n+1 coordinates and checks n coordinates. The touch map puts each check's bits at one location; board restriction, sync, nonzeroness and integrality agree. |
| 13.2 The parity probe | OAI26lib Parity/Test.lean, `exact_probe`, 127–140; Upper.lean, `probe_upper`, 70–85, and expected raw value/gain, 100–124; Correction.lean, `balance`, 63, support equality, 87, and `correct`, 104. The lower coefficient is (n+1)^card(I), the burst bonus is c·n^card(I)·ln2, and the limit gives equality on support. Positive dimension is not added to the anchor-to-thermal statement. |
| 15.2 AP and BAP | OAI26lib HeckeWeil/T/Prices.lean, coefficient density, 31–49, and `TargetAPI`, 62–72; Defs.lean as for §1.3. The source consumes a class of rational flats in all dimensions. The design states the dimension-specific deduction and then its universally quantified consequence, keeping the flat hypothesis. |
| 16.2 Euclidean product formula | OAI26RHE Definition 3.25, printed p.124, lines 6303–6327, and Theorem 3.27, printed p.125, lines 6342–6364. The design retains ℚ̄, laws indexed by rational primes, local-degree probabilities, integral inputs, joint convexity and binary units in its description of the manuscript. It separately records why this is not the same statement as a placewise thermal family for a fixed K. |

Further comparisons included the repaired §7.1 and the coefficient-field, Crude, surplus and manuscript passages. ACT Theorem A.1, printed p.6, lines 283–312, supplies the comparison in §16.1, not a replacement for the formal route. OAI26RHE Definition 3.44, printed p.157, lines 8045–8054, has positive finite-place decay rates and the height upper bound described in §4.3. FritzVS2 Theorem 2.4, printed pp.10–11, lines 385–402, requires a preordered semiring and a power-universal element; the design correctly compares rather than imports it as the monoid theorem.

### Suppliers, ownership and order

The revised Check's citations were resolved again at the supplied heads. The table also records the supplier interfaces used by the source sample and by the proposed additions. An entry labelled “proposed” is a full statement and route in this design's supplier contracts, not a claim that the section already exists on main.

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
| 1.1–1.4 | ArithmeticTensorProductFormula §§2.1–2.3 | yes, design | yes | tariffs, layouts, price rules and topology; the empty-family convention is the exception identified in R01 |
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

The descent addition uses neither completeness nor discreteness: choose a maximal-norm pivot over K, normalize it, and split off its coefficient. The norm identity is max(|c|,‖y‖) when y vanishes at that pivot. Induction therefore gives the stated rational residual without importing a p-adic approximation theorem. The tilt route passes the entire finite-sum premise through decreasing finite limits; it does not infer a false termwise inequality from g≤f. Both proposed sections fit the named supplier layers. The seven plan records have explicit destinations: three supplier statements, and local §§3.2, 5.2, 6.1 and 11.1. They are design-stage ownership records, not seven unfilled mathematical contracts.

Object searches covered the roadmap service's main/open-head index and the pinned libraries, using dual-test prices, wire pseudometrics, square devices, thermal families, dominated homomorphisms, composition of spans and invariant-probability separation, in addition to the named declarations. No second copy of this roadmap, conflicting head, dropped cited id or second owner of its new anchor/thermal constructions was identified. Searches under this vocabulary are not a proof of absence under every possible synonym. The closest-roadmap comparisons used the current scope sections, including the planar roadmap's exclusion of higher-dimensional flat existence; this roadmap assumes those flats and does not construct them.

Overlap check: read ArithmeticTensorPricesPartII (#6991), PlanarPricesInPositiveCharacteristic (#7654) and ArithmeticTensorPrices (main, the supplier used despite its open revisions); dual-test carriers, spans, wire laws and planar devices belong to ArithmeticTensorPricesPartII §§6.1–6.2, 8.4, 9.0; pull-backs, joint convexity, shared-bit values and minimal homogeneity belong to PlanarPricesInPositiveCharacteristic §§1.2, 5.1–5.3; flexible prices and the older height predicates belong to ArithmeticTensorPrices §§8.3, 11.1. The present design owns the conditional arbitrary-dimensional anchor and thermal-family constructions.

Dependency output:

```text
candidate: ArithmeticTensorProductFormulaPartIII is not in the merge order yet; checked as if placed after PlanarPricesInPositiveCharacteristic (the intake inserts it when its design is accepted)
depcheck: 69 roadmaps, 254 edges, 0 problem(s)
```

Section output:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d)
sections: 0 finding(s) against 95d7edcd5941 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

There is no UPWARD or CYCLE line. The explicit local Needs connect the arithmetic and geometric branches before §7.2, and the extraction/separation/parity branches before §14.1. The source's all-dimensional flat class and the later unconditional arithmetic statements are excluded from those prerequisites.

### Pinned declarations and headline acceptance tests

The following are opened library interfaces, with locations at the pins, rather than claims based on names alone.

| interface | pinned file and line | consequence for the design |
|---|---|---|
| `TauCeti.softMaximum`, `TauCeti.softMaximum_eq_zero_of_isEmpty` | `TauCeti/Analysis/SpecialFunctions/Log/SoftMaximum.lean`, 51, 82 | real coordinates and empty value 0; R01 |
| `TauCeti.GlobalNumberFields.Place`, `normAbs`, `finprod_normAbs_eq_one` | `TauCeti/NumberTheory/NumberField/Global/Places/Basic.lean`, 89, 259, 329 | places and degree-normalised absolute values; product formula requires nonzero input |
| `NumberField.FinitePlace.embedding`, `norm_embedding` | `Mathlib/NumberTheory/NumberField/Completion/FinitePlace.lean`, 95, 192 | completion norm is the finite-place absolute value; local-degree normalization is accounted for separately |
| infinite completion, density and embedding | `Mathlib/NumberTheory/NumberField/Completion/InfinitePlace.lean`, 81, 192, 237, 257, 297 | density in the completion; complex embedding is surjective at a complex place, not at a real one |
| `NumberField.IsTotallyComplex` | `Mathlib/NumberTheory/NumberField/InfinitePlace/TotallyRealComplex.lean`, 219 | every infinite place complex |
| `AlgebraicClosure` | `Mathlib/FieldTheory/IsAlgClosed/AlgebraicClosure.lean`, 127 | field carrier exists; its norm needs the spectral-norm construction |
| spectral extension and nonarchimedean norm | `Mathlib/Analysis/Normed/Unbundled/SpectralNorm.lean`, 567, 639, 768 | the completion supplies the complete base field for the algebraic extension |
| `stdOrthonormalBasis` | `Mathlib/Analysis/InnerProductSpace/PiL2.lean`, 1060 | finite-dimensional E admits the coordinate isometry used for flats |
| `isCompact_univ_pi`, `IsCompact.elim_finite_subfamily_closed` | `Mathlib/Topology/Compactness/Compact.lean`, 1174, 285 | Tychonoff and the finite-intersection argument used in §8.1 |
| `MeasureTheory.Measure.Regular` | `Mathlib/MeasureTheory/Measure/Regular.lean`, 317 | includes finite-on-compacts, outer regularity and inner regularity on open sets; probability is a separate requirement |
| support and conull support | `Mathlib/MeasureTheory/Measure/Support.lean`, 59, 177 | regularity supplies full measure of the support used in §14.1 |
| `MeasureTheory.Measure.InnerRegularCompactLTTop.map_of_continuous` | `Mathlib/MeasureTheory/Measure/Regular.lean`, 994 | requires the Borel structures and continuity supplied by the compact price-space map |
| `MeasureTheory.Measure.map` | `Mathlib/MeasureTheory/Measure/Map.lean`, 98 | the design uses continuous Borel maps, so the nonmeasurable fallback is irrelevant |
| `HasSum` | `Mathlib/Topology/Algebra/InfiniteSum/Defs.lean`, additive declaration generated at 107–108 | default filter is unconditional; no enumeration-dependent convergence is substituted |

The Summary's headline list is: thermal families from a rational flat (§15.1); AP/BAP and their planar consequence (§§15.2–15.3); recognition from a crude bound (§3.2); dominated monoid homomorphisms (§8.1). At package stage §8.1 is statable on native monoid and real-function carriers with a genuine domination predicate. The tensor headlines need the actual layout, price and dual-test interfaces; no free predicate or weakened scalar substitute is supplied here. There are no admitted Lean declarations in this design to classify as padding, no own backticked Lean API catalogue, and no package import or binder check to report as passing.

Downstream use: thermal families from a rational flat, 6 clauses: rational flat → §2.1; number field and positive finite dimension → §7.2; exact anchor H → §§4.2,7.2; H chosen before coefficient family and temperature → §15.1; density at infinity and t>0 → §§1.1,14.1; regular probabilities, compatible support, stationarity, integrability and unconditional nonnegative sum → §§1.3,12.1,14.1.

Downstream use: AP/BAP, 4 clauses: dimension-specific rational flat → §§2.1,15.2; passage between E and its coordinate space → §2.1; total complexity and the chosen coefficient family → §1.1; thermal-family conclusion for every t>0 → §15.1. The planar instance is separately cited with its status in §15.3.

Downstream use: recognition and extraction, 5 clauses: tariff and Rules → ArithmeticTensorProductFormula §2.1 and local §3.1; nonempty finite site set and crude bound → §§3.1–3.2; exact split rate and padded Fold width → §§3.2–3.3; commutative monoid, normalized nonnegative p and orbit bounds → §8.1; dominated homomorphism with the selected strict eventual growth bound → §8.1, used by §10.1.

Filed text: 16 sections compared; departures: none. The numbered statements of board issue 40701 are carried in Layers 1–16, with subdivisions and additional targets. The point-space repair concerns an added Check, not a weakening of filed §7.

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

Supplier section numbering follows the extant targets: the filed PlanarPricesInPositiveCharacteristic §4 clauses are now the matching §§1.2,1.4,5.1–5.3. The proposed additions extend the cited subjects at the ends of their layers rather than replacing those older sections. The two local ownership changes concerning recognition and CN are the assignments specified for this review, not new redirections to a similar theorem.

## Beyond the filed text

The design adds the compact-price target §1.4, makes the span, CN and invariant-probability inputs separate local targets (§§5.2,6.1,11.1), gives a dimension-specific formulation in §15.2 and the cited planar consequence in §15.3, and adds negative controls and detailed descent/tilt routes. The comparison with FritzVS2 is additional literature context, not a supplier. The new exactness equivalence in the repaired Check follows from the real-valued equation off zero and the already established translation invariance. R01 concerns an added library comparison.

## Source independence and scope

The 15 sampled passages were compared with their sources, together with five further passages from §§1.1,3.1,7.1,11.2,16.1 and the Fritz comparison. The prose does not reproduce a source paragraph or proof plan clause by clause. Shared formulae and necessary technical terms are mathematical content. The largest source is a formal development rather than a book: its module/import structure was compared with the layer structure. The design separates shared definitions, recognition, geometric height inputs, monoid extraction, measures and the parity argument. In particular §§7.2,11.3,13.2,14.1 explicitly force their input order; no freely ordered run of manuscript chapters is being used as the plan. ACT's manuscript organization also extends far beyond these constructions and is not the design's table of contents.

Source independence: 21 passages compared with 4 sources; no copied prose identified. Largest share OAI26lib, 32 of 35 Locators paragraphs. Arrangement compared with its module/import structure and ACT's organization: no source-chapter sequence substituted for the mathematical dependencies.

Research link: OpenAI (2026), OAI26lib Exact/Exists, Cloud/System and HeckeWeil/T/Prices, constructs stationary arithmetic tensor-price laws from flats. OAI26RHE Theorem 3.27 states the related Euclidean product formula. This connection rests on the opened source declarations and manuscript statement; the roadmap keeps the rational-flat hypothesis explicit.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”: openai/math carries the tensor prices, anchors, thermal families and extraction theorem. The decision covers their unrefereed status and research fit. The subject is arithmetic tensor geometry, convexity and probability; the opened declarations connect it to number-field places, compact spaces and regular measures already represented at the pins.

## Not verifiable

- Elaboration is not available in this design lane. There is no `Suggested.lean`; no passing build, binder probe or one-tactic test is asserted.
- OAI26lib was read as text. No build or audit of every transitive proof dependency, axiom or admitted proof beneath its cited declarations was performed. The source-locator comparisons verify the stated inputs and conclusions, not kernel verification of the entire external development.
- The T2 routes still contain substantial proofs in the referenced modules. The sampled declaration comparisons and computed tests do not amount to a reconstruction of every bond, finance, grid-realisation and rotation proof. Their stated hypotheses and interfaces, including the CN class and square-device inputs, were checked as recorded above.
- No requested source text was unavailable, and no new reference request was needed. The design's proposed PadicFunctionalAnalysis §1.5 and ConvexAnalysisAndDuality §3.9 are not yet sections on main; their full statements and routes are present in the supplier contracts and were reviewed as proposed additions.

Automatic checks set aside as false positives: missing-section notices for PadicFunctionalAnalysis §1.5 and ConvexAnalysisAndDuality §3.9 describe proposed supplier additions, whose statements and routes are already written in the design; they are not claims of existing sections on main.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "27c9829f72cec0fbfc63cec160f4147f5e2b993d", "job": "REV-DESIGN-ArithmeticTensorProductFormulaPartIII~4", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
