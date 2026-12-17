<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/36596#issuecomment-7793713855 -->
Review (claude) of 53723cc

Verdict: needs_changes

**Source independence:** 16 passages compared with 1 source (OAI26lib docstrings and structure comments beside the README's definitions and routes: derivability, fast presentations, kits, cost gates, compression, the separation and extension lemmas, bounded extension, stability, amplifiers, the robust bound, wire laws, recovery, the mean lemma, the thermalisation and height statements, the tangent price), none shared; ATG, ACT, OAI26 and FritzVS2 are cited by number only and no statement is taken from them; largest share OAI26lib, 33 of 40 locators; contents compared with the folder tree of OAI26lib and the import order of its assembly module: independent (the library assembles the diagonal, robust, tropical and wire-geometry folders and then the arithmetic ones; the README puts the arithmetic implications in Layers 1–4, which need nothing from Layers 5–8, and the order of Layers 5–9 is forced by the needs lines of 8.2, 8.3, 8.4 and 9.0).

**Research link:** Layer 5 is a duality of the kind of Fritz (2021, Theorem 2.4) for Strassen's asymptotic spectrum of tensors; Layers 6–9 state results announced in the unrefereed OpenAI preprints of 2026 (OAI26 Theorems 1.1, 3.1, 4.3; ACT Theorem A.1, Lemma A.6) and proved in their Lean library. Rests on the README and on those texts as read.

**For the human reviewers:** this review raises 6 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The slabs of 8.1 are not required to be disks, so the compression property and input (c) are stated for more families than the cited module states

   Input (c), "the patch rule implies the compression property", is one of the five statements of 8.1 that the README states with a locator only, and 8.2–8.4 and all of Layer 9 rest on it. An implementer who takes the README's definitions must prove (c) for every family of slabs in the README's sense, and the source does not do that. The README defines (the Compression bullet of 8.1, line 693): "A slab with b terminals is a patch without legs in which each state of b marked vertices carries a bit". The library's slab carries one more field: `Slab` (OAI26lib, Diagonal/GrammarSpec.lean, lines 39–46) has `panel : G.Panel terminal`, and `Panel` (Diagonal/Disk.lean, lines 79–84) says that the map is connected, each terminal lies at exactly one vertex, the dart at port 0 of that vertex is a stub, and the map satisfies the disk condition with these stubs as boundary in the order of the terminals. `HasCompression` (GrammarSpec.lean, lines 117–123) quantifies over such slabs only. The README states this same condition in words for the assemblies of a kit (the Kits bullet, line 692) and for the pieces of the patch rule ("connected disk patches"), but not for slabs. An instance that separates the two: one vertex, marked as the terminal, whose darts at ports 0 and 1 are paired into an edge, the other two being stubs. It is a slab with one terminal in the README's sense, with one vertex; it is not a `Slab`, since the dart at port 0 of the terminal is not a stub. A patch with two components is another. So (c), as written, claims compressions that the locator does not give; (d) and (e) only become weaker. This is the pattern of the first finding of the previous round, in the one sentence of that bullet the earlier comparison did not reach.

   The smallest change: in the Compression bullet write "A slab with b terminals is a patch without legs whose map is a connected disk in which each terminal 0, …, b − 1 lies at exactly one vertex, whose dart at port 0 is a stub, these stubs lying on the boundary in the order of the terminals; each state of each vertex carries a bit". On the instance above the hypothesis then fails, as it must, and the route of 8.1 needs no change, since it uses (c) only through its statement.

**Summary.** The design needs one more change. All three findings, five small corrections and three notes of the previous round are repaired, and the new text of 5.2 (separation and the three extension statements), 5.4(e) and the definitions added to 8.1 agree with the library modules they cite, clause by clause, with one exception: the definition of a slab in 8.1 leaves out the disk condition that the cited module puts in the definition, so the compression property and the input (c) are stated for more slabs than the library proves (one finding, P2). There are four small corrections and one format note, none blocking.

## C01 — Step 3 of the route of 8.2 divides by P = cost(𝒱) − δ/2 without saying why P is positive

The basket W of that step (line 737) has weights ‖a − b‖/P, and the README's baskets have positive weights; for δ ≥ 2·cost(𝒱) the number P is ≤ 0. The library first proves that a block discount of positive precision forces δ ≤ cost(𝒱) (OAI26lib, Tropical/Block.lean, `delta_le`, line 177: at an index where the tensor of 𝒱 is 1, a vanishing approximant would put 1 within 2^(−n) of a multiple of 2^n), so P ≥ δ/2 > 0. Add that sentence before P is introduced.

## C02 — The trajectories of 5.2 are sets of placed tensors, not of placed tensors up to relabelling, so they do not form a commutative monoid as written

The paragraph that defines trajectories (line 427) takes x(n) to be a set of placed tensors and then says that trajectories "with the termwise products and unions, are such a monoid", to which (i)–(iv) are applied. T ⊗ U and U ⊗ T have different index sets, and ⟨1⟩ ⊗ T is not T, so the product is commutative with unit only on classes under relabelling of indices. The library takes the quotient (`Obj S` in Tropical/Trajectory.lean, with `instance : CommMonoid (Traj S m)`, line 67), and the README does so for modular functionals in 5.2 and for the objects of 8.4. Say "placed tensors over ℂ with legs in S, up to relabelling of indices" in that paragraph.

## C03 — Step 4 of the route of 2.4 speaks of the places of ℚ(x) above v, where v is a place of K

In "u_(F,v)(x) takes finitely many values, those of the places of ℚ(x) above v raised to t" (line 214), v is a finite place of K and ℚ(x) need not contain ι(K). The finite set is that of the places of the number field ι(K)(x) above v: the restriction of u_(F,v) to ι(K)(x) extends |·|_v^t, so it is the t-th power of one of them. The argument is unaffected.

## C04 — The Check "A trivial wire" of 3.3 drops the size condition of (recover)

The Check (line 308) concludes "H_e(T) ≤ c + V₁(S)·ln 2 + 1 whenever red(T) is affordable at c". With the wire E_aa(q) the clause (recover) still asks for #X·q² ≤ p^D; for D = 0 and #X ≥ 2 it applies to no q, and the conclusion is not given. Add "when #X ≤ p^D (take q = 1)".

## N01 — The second Check of 2.2 obtains UP_ℂ(E_ab(4)) = 6 from "H(E_ab(4)) = 6 by the wire law" without saying which H

The lower bound needs a geometric price over ℂ, which exists only by 9.1, or the averaged cut prices used in the second Check of 7.2. Name one of the two.

## Questions for the author

- Is a compression of slabs that are not disks wanted anywhere? I found no use: the slabs of Phase A come from patches and are panels. If none is wanted, R01 is a one-sentence change.

## Repairs of the previous round

| previous | state | repaired passage |
|---|---|---|
| F01 (notions of 8.1 undefined; three clauses of compression) | repaired as raised | 8.1 "*Derivability.* … at most k steps bring each of its bits to hand …"; "*Kits and cost gates.* A kit on b ≥ 1 terminals …"; "a cost gate on Δ whose slopes have absolute value at most 1 and whose limits have absolute value at most D … at most 2^(B(t+100)) keys … every family of slabs, each with at least one terminal". The same pattern in the slab sentence: R01 |
| F02 (three unstated inputs) | repaired, differently | 5.2 "(i) *Separation* … (ii) *Extension principle* … (iii) *Extension along a map* … (iv) *Bounded extension along a map*"; 5.4 "(e) *Comparison.* Call a trajectory x stable when …"; 8.2(b) "carries a trajectory functional of the modular mode (5.4) whose wire pseudometric is the Euclidean distance". The author's reason for not taking the bounded form the review proposed is right: I recomputed the instance (table below) |
| F03 (Summary, metric theorem) | repaired | "A closed class of pseudometrics with these two laws, stable under pull-back along maps of finite sets, under positive multiples and under insertion of a point at any fraction of a segment, that contains a non-tree member …" |
| C01 (precision in 5.3) | repaired | "Unfold ⪯₂ at ε and c = max(2Ak, 1) … cm ≥ 2Akm ≥ A(km + s) = Aw" |
| C02 (extension in 8.2) | repaired | "Apply 6.2(b), with E = ℝ², to the class of the wire pseudometrics of trajectory functionals of the strict mode … w extends to S′" (C01 above is a new point of that step) |
| C03 (strict separation) | repaired | 5.2(i) "some tropical price v for ≼ has v(u) = 1 and v(y) ≤ v(x)", and step 3 with the sampling and the absorption of z_m |
| C04 (routes of (a)–(e)) | repaired | Conventions "except the inputs (a)–(e) of 8.1, which are stated with locators only"; 8.1 "The proofs of (a)–(e) are the assembly steps that … TensorHeight.lean combines" |
| C05 (9.2, embeddings) | repaired | "Let H be the price of 9.1 for the number field σ(K) ⊆ ℂ … Σ_τ(a_τ + b) = −α·[σ(K):ℚ] = −α·[K:ℚ] < 0" |
| N01–N03 | applied | 9.0 "A device over B, for a finite nonempty set S of sites"; 8.1 group sparsity and wiring reworded; 4.2 *Needs* without the multivariate Gauss norm |

The repaired patterns were looked for in the rest of the text: a definition of 8.1 that differs from its module (R01; the others agree, see below), a route step whose input no target states (none further; C01 is a missing inequality, not a missing statement), a headline without its hypotheses (none: the five Summary bullets were set beside 1.1–1.2, 2.1–2.4, 5.1–5.3, 6.1–6.2, 8.1, 8.4, 9.1–9.3).

## Supplier order

Output of the dependency check on the design:

    candidate: ArithmeticTensorPricesPartII is not in the merge order yet; checked as if placed after SpectralPointsOfPlacedTensors (the intake inserts it when its design is accepted)
    depcheck: 38 roadmaps, 135 edges, 0 problem(s)

No upward or cyclic edge. Inside the roadmap no section needs a later one: Layers 1–4 need nothing from 5–8; 5.4 needs 5.1–5.3; 8.2 needs 5.2–5.4, 6.1, 6.2, 8.1; 8.3 needs 7.2, 8.2; 8.4 needs 8.3; 9.0 needs 8.4; 9.1–9.3 follow. No supplier gap and no supplier addition. The plan file has the same 9 layers and 29 targets, six suppliers and no gap.

Citations of the sections the repairs changed or added, resolved now. ArithmeticTensorPrices was read as the board design at its submission (the head of its submission is the same text, line for line); SpectralPointsOfPlacedTensors at the head of its open pull request; the others on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.2 | ArithmeticTensorPrices 3.1, 4.1, 4.2 | board design | yes | 4.1 defines ⪯₂ with (cn)-closeness and heights Cn; 4.2 modular prices |
| 5.2 | SpectralPointsOfPlacedTensors 1.2, 1.4, 4.1 | open head | yes | wires, restriction calculus, prices |
| 5.3 | ArithmeticTensorPrices 4.1, 4.2, 5.1–5.3 | board design | yes | 5.1: the rule asks (Aw)-closeness, 2^⌊w/D⌋ terms; 5.3(c) exact rational resolutions |
| 5.3 | SpectralPointsOfPlacedTensors 2.2, 4.3, 9.1, 9.2; AsymptoticSpectra 1.2, 3.1 | open head; main | yes | 9.1: Y₁ = E_12 ⊗ E_34, Y₂ = E_23 ⊗ E_41 |
| 5.4 | ArithmeticTensorPrices 3.1, 4.1, 5.1 | board design | yes | |
| 5.4 | SpectralPointsOfPlacedTensors 1.2, 1.4, 9.1 | open head | yes | parties 1–4 |
| 8.1 | ArithmeticTensorPrices 3.1, 5.1–5.3; SpectralPointsOfPlacedTensors 9.1 | board design; open head | yes | 5.2(a) for the Check on the order of quantifiers |
| 8.2 | ArithmeticTensorPrices 7.1–7.3 | board design | yes | 7.1 block discounts over ℂ |
| 8.2 | SpectralPointsOfPlacedTensors 6.1 | open head | yes | short supplies with endpoints on a finite set containing the sites |
| 8.4 | ArithmeticTensorPrices 1.1–1.5, 3.1; SpectralPointsOfPlacedTensors 1.2, 1.4, 6.1, 8.1 | board design; open head | yes | |
| 9.2 | ArithmeticTensorPrices 8.5, 9.2, 11.1 | board design | yes | 11.1: the obstruction fails when a decomposition exists "for every n ≥ 0", which is what step 2 uses |
| 9.3 | ArithmeticTensorPrices 9.3; SpectralPointsOfPlacedTensors 2.2, 4.1–4.4, 5.1, 9.2 | board design; open head | yes | 9.3(b)–(d) of the base |
| 6.2, 2.3 (unchanged) | CATZeroSpaces 1.1, 2.1, 6.2; SubspaceTheorem 0.1; GlobalNumberFields Layer 0 | main; main; main (completed) | yes | headings present as cited |

Library declarations opened at the pins: `exists_extension_of_le_sublinear` and `riesz_extension` (`Mathlib/Analysis/Convex/Cone/Extension.lean`: a partial linear map dominated by a positively homogeneous subadditive N extends to a linear map dominated by N, which is what step 3 of 4.1 uses); `Polynomial.gaussNorm`, `Polynomial.gaussNorm_mul`, `Polynomial.gaussNorm_isAbsoluteValue` (`Mathlib/RingTheory/Polynomial/GaussNorm.lean`: for a ring R, an absolute value v on R that is nonarchimedean and c > 0, as step 1 of 4.2 says); `InnerProductSpace.ofNorm`; `TauCeti.softMaximum`; `TauCeti.CoordTensor`, `TauCeti.CoordTensor.restrictLE`, `TauCeti.CoordTensor.tensorRank`; `TauCeti.asymptoticSpectrum`; `TauCeti.IsCATZeroSpace`; `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace`. All exist in the files named.

## Duplication and ownership

By object, in the roadmaps on main and the open roadmap pull requests: no other text states a Kirszbraun-type extension, tropical prices on a monoid with a join, dual-test prices, trajectory functionals, hypergraph tensors or the tensor-free metric theorem ("crossing inequality" occurs elsewhere for upcrossings and for cube layers, different objects; "power universal" elements occur in AsymptoticSpectra for preordered semirings with sums, a different structure from the monoids with a join of 5.2). SpectralPointsOfPlacedTensors names convexity of prices along segments, the shifted crossing decomposition and the tensor-free metric theorem as owned by no roadmap; this README owns them in Layer 6 and says so. ArithmeticTensorPrices lists dual-test prices as planned for this roadmap; they are owned in 8.4.

Overlap check: read SpectralPointsOfPlacedTensors, ArithmeticTensorPrices, CATZeroSpaces and AsymptoticSpectra (BilinearComplexityAndBorderRank, EuclideanSteinerRatio and GroupTheoreticMatrixMultiplication by search only); nothing shared: the wire laws and the tensor-free metric theorem, which SpectralPointsOfPlacedTensors disowns, are owned here.

## Adversarial table

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 joint convexity | wire, x_b − x_a = (1, 0), y_b − y_a = (0, 1), t = 1/2 | 0.7071 ≤ 1 | holds; `Price.real_between` (Joint/Split.lean, line 279) has the two identities for W on the support and t ∈ [0, 1] | none |
| 1.2 step 2 | y_i = c/t | ‖t·x_i − c‖ = t‖x_i − c/t‖; ‖(1 − t)(x_i − c/t)‖ = (1 − t)‖x_i − c/t‖ | hypothesis of 1.1 holds | none |
| 1.3 residue price | diag(1, 3) at 3, a = 1, 1/2, 1/4; diag(1, 4) | 0.41504, 0.15200, 0.01770; rate 1 | holds; `exists_residue` (Tangent.lean, line 312) with the same hypotheses on ι and j | none |
| 2.2 product formula | where the upper-price bound enters; E_ab(4), ‖a − b‖ = 3; T = 30 | the library applies its hypothesis only to kernels with integer entries (Envelope/Relay.lean, `relay_le`, lines 61–74); 6 = 6; −4.907 + 4.907 = 0 | the README's hypothesis on integer tensors suffices, although `ColdPrice.tpUpper` (Height/Spec.lean, line 41) assumes it for all tensors | N01 |
| 2.4 limits | Δ_S(2) on three corners; x ∈ A in step 4 | bound 1.7071; finitely many places of ι(K)(x) above v | holds; `ColdPrice.exists_pf` (Global.lean, line 24) | C03 |
| 3.3 residue recovery | w = 2, q = 2; D = 0, #X = 2 | c + 2·0.6931 + 1 = c + 2.386; no q with 2q² ≤ 1 | statement agrees with `Recovers`, `Recovery` (ABC/Cost/UpperDefs.lean, lines 76–98); the Check needs the size condition | C04 |
| 4.1 minimax for means | Ω = {1, 2}, 𝒮 = {n(1, −1)}; add (−1, −1); Ω = ∅ | point mass gives n ≥ 0; sup = −1 < 0; sup 0 = −∞ | holds; `solve` (Beal/Mean/Solve.lean, line 20); steps 1–3 recomputed (p(f) ≥ inf f, M(1) ≤ 1 and M(−1) ≤ −1) | none |
| 5.2(i) | (ℕ, +, max), u = 1; x = 3, y = 2; x = 2, y = 3; second part with c ≼ u^k | no c with 3 + c ≤ 2 + c, λ = 1 gives 2 ≤ 3; 2mj ≤ 3mj + j; i = k + 1 gives exponent 2k + 1 ≤ 2(k + 1) | agrees with `weak_separate`, `iterates` (Tropical/Separation.lean, lines 435, 461) | none |
| 5.2(ii) | ℕ, 2 assigned 1, 1 bounded by 1/2 | closure: 2k assigned k, m bounded by m/2; 2k ≤ m gives k ≤ m/2; v = x/2 | agrees with `Constraints`, `Consistent`, `extend` (lines 472–517) | none |
| 5.2(iii) | B = ℕ, f(b) = 2b, v(b) = b | reflects; f(1) = 2 a power unit; w = x/2, w(2b) = b | agrees with `extend_image` (line 560) | none |
| 5.2(iv) | A = ℕ², f(b) = (b, b), r = (x₁ + x₂)/2 | prices are λx₁ or μx₂; w(1, 1) = 1 forces w(1, 0) = 1 > 1/2 or w(0, 1) = 1 > 1/2; (1, 0), (0, 1) move only to 0, so (1, 1) moves to 0 and 1 ≼′ 0 would follow | no extension, and the moves hypothesis fails, as it must; agrees with `extend_move` (line 605) | none |
| 5.2, trajectories | T ⊗ U against U ⊗ T; ⟨1⟩ ⊗ T | different index sets | a monoid only up to relabelling | C02 |
| 5.3(a) step 3 | A = 1, k = 3, m = 1, s = 2; D = 2, k = 40 | c·m = 6 ≥ A·w = 5; 41·2^ε ≤ 1024 for ε ≤ 4.64 | holds; first step of `assemblyStepBlock` (Tropical/Crossing.lean, `tx` and `crossingRule`, lines 78, 218) | none |
| 5.4(d), (e) | d_v(a, b) = 2, t = 1/4; ray of T, k = 3, n = 7 | r = 1/2 and 3/2, sum 2; T^⊗7 against T^⊗6, one factor | equality; rays stable; agrees with `site_extend`, `Stable`, `Stable.compare`, `stable_ray` (Tropical/Trajectory.lean, lines 335, 276, 280, 661) and `sum_nonzero`, `closed_distOf`, `insert` (Tropical/Laws.lean, lines 226, 321, 346) | none |
| 6.1 wire laws | ℓ¹ and Euclid on the unit square, t = 1, u = 2, δ = 0; the sweep of the second Check | 6 against 5.236; 4.243 against 5.236; least slack 0.2929 over 3·3·39·256 cases | holds; `WireLaws` (WireGeometry/Defs.lean, lines 59–71) has the same two inequalities, `LogPrice` (WireGeometry/LogPrice.lean, lines 17–33) the properties of the API | none |
| 6.2 class | hypotheses against `Family`, `Constraint`, `MetricResults` (Defs.lean, lines 75–119) | closed, pull-back, positive multiples, insertion, laws; injective f, s ≥ 0 | agree | none |
| 7.1 grid routing | R = 1, …, 6 | unknowns 3, 11, 23, 39, 59, 83; equations 3, 12, 27, 48, 75, 108 | counts right; statement is `Amplifier`, `IsRoute` (Robust/AmplifierSpec.lean, lines 76–110) | none |
| 7.2 robust bound | identity, u = v = 1, q = 2, n = 2 and 1 | rank ≥ 1.9098 against ≤ 1; ≥ 0.6393 against ≤ 1 | holds; `RobustPrice` (Robust/Spec.lean, lines 59–70) | none |
| 8.1 failure of the rule | quantifiers; two 1/4-nearnesses | negation of `CrossingRule` (Diagonal/PatchCrossing.lean, lines 74–82): some A, D, every C, infinitely many w; 1/2 < 1 ≤ \|1 − 2z\| | statement right; assembly is `noCrossing` in Price/TensorHeight.lean (lines 41–48), with no hypothesis left open | none |
| 8.1 compression | one vertex with ports 0 and 1 paired, marked terminal | a slab in the README, not a `Slab` (the port-0 dart is not a stub) | (c) stated for more slabs than `HasCompression` | R01 |
| 8.1 other new definitions | derivability; fast presentations; kits; cost gates; bundle value; soups fast | `Makes`, `Digits`, `Codec.Fast` (Diagonal/DSL.lean, lines 52–64, 95–97); `Knit`, `Kit`, `Cfg`, `CostGate.Accept`, `exponent`, `bundleValue` (Diagonal/GrammarKnit.lean, lines 32–50, 66–75, 152–187); `Tiny`, `Compression` (GrammarSpec.lean, lines 76–106); `FastData`, `FastA`, `FastB`, `PhaseB` (Diagonal/SoupFast.lean) | agree, clause by clause; gate with g = 1, l = 0, j = −2, c = 1: 1 − 2 = −1 ≤ 0, exponent −1 ∈ [−D, 0] | none |
| 8.2 step 3 | δ ≥ 2·cost(𝒱); unit square | P ≤ 0; 2.828 > 2 | P > 0 follows from `delta_le` and is not said | C01 |
| 8.3(b) multiplicity | θ = 1.5·10⁻⁶, g = d = 1 | 0.48990 ≤ 0.5 | agrees with `exists_sep` (Dual/Spec.lean, lines 77–91) | none |
| 9.1 height obstruction | K = ℚ, T = 6 at one point; the hypothesis i ∈ K | a ≥ 2.585, k ≤ n so b ≥ −1, a + b ≥ 1.585 ≥ 0; `of_estimates` discards it (TensorHeight/Existence.lean, lines 23–27) | holds; "integral above 2" is `DyadicNormBound` (ThermalPrice/Height.lean, lines 26–28: an odd multiple integral) | none |
| 9.2(a), (b) | K = ℚ(√2), α = 1/2; step 2 with E = σ(T)^⊗n, k = 0 | sum −1 < 0; H(0) = −∞ and 2⁰ ≤ 2⁰ | follows from 9.1; the library obtains placewise choice and the product formula for every number field the same way (ABC/HeightPrice/Close.lean, lines 58–77) | none |
| 9.2 Check, W-tensor | ε ≤ 1/4 | ‖U_ε − V‖ ≤ 2.732ε, ‖U_ε‖ ≤ 2.415, error ≤ kn·ε·4^(kn) | holds | none |
| 9.3 | unit square | V₁ = 2, d_Φ = d/2, 1.414 > 1 | holds given 9.1, 2.4(b) and ArithmeticTensorPrices 9.3 | none |

## Verified sound

- Sampled targets, each opened at its locator: 1.1, 1.3, 2.2, 2.4, 3.3, 4.1, 5.3, 5.4, 6.1, 7.1, 8.2, 8.3, 9.1, 9.2, 9.3. 15 of 15 statements agree with the source; the divergences are C01 (a step of 8.2), C03 (a step of 2.4) and C04 (a Check of 3.3). In 2.2 and 9.1 the README states more than the library's headline (the hypothesis on integer tensors only; every number field in ℂ), and in both cases the library's proof gives it (rows above).
- Passages the repairs changed or added, read against the library: 5.2 (i)–(iv) with steps 5 and 6, 5.3 step 3, 5.4(e) and step 6, 8.1 (the six definition bullets and the paragraph on the proving modules: the eleven modules and five assembly steps named are those of Price/TensorHeight.lean, lines 12–23 and 41–48), 8.2 steps 2 and 3, 9.2 steps 1 and 2. One mismatch, R01.
- Other locators: ATG Theorem 8.1 (ATG line 1312, p. 27), ACT Theorem A.1 (ACT line 283, p. 6) and Lemma A.6 (ACT line 588, p. 12), OAI26 Theorem 1.1 (OAI26 line 49, p. 2) and Theorem 1.2 (OAI26 line 134, p. 3), FritzVS2 Theorem 2.4 (p. 10). 6 of 6 found as cited. No locator is flagged unverified by the author.
- Checks recomputed in the sampled and changed sections (1.1, 1.3, 2.1, 2.2, 3.3, 4.1, 5.2, 5.3, 5.4, 6.1 including the sweep, 7.1 counts, 7.2, 8.1, 8.3, 9.1, 9.2, 9.3): all true except the wording of C04, and each tests something. For the Checks of the sections no repair touched (2.3, 3.1, 3.2, 4.2, 4.3, 8.4, 9.0) the previous round's computed rows are relied on; the ranks of the grid system of 7.1 were not recomputed.
- Neither file has a machine path, a gap, a pull-request number, TeX delimiters or a line number of a source.
- Downstream use: 9.2(b), one geometric price over a number field with all predicates, 8 clauses: number field → Mathlib; geometric price → ArithmeticTensorPrices 8.5; obstruction at natural rates → Conventions with ArithmeticTensorPrices 11.1; height inequality → 2.1; bounds by UP_K and UP_ℂ → 2.2 API with SpectralPointsOfPlacedTensors 6.1; product formula at the identity → 2.2 with ArithmeticTensorPrices 12.1; placewise choice → 3.1; residue recovery → 3.3. Its existence → 9.1 → 9.0 → 8.4 → 8.3 → 8.2 → 8.1, whose input (c) is R01.
- Downstream use: 8.1, failure of the two-error crossing rule, 4 clauses: X_w → SpectralPointsOfPlacedTensors 9.1; (Aw)-closeness → ArithmeticTensorPrices 3.1; terms of height C and load → ArithmeticTensorPrices 5.1; the proof → inputs (a)–(e), all now stated with defined notions, (c) for too many slabs (R01).
- Downstream use: 9.3(b), a Euclidean price system over every field of characteristic 0, 4 clauses: price system → SpectralPointsOfPlacedTensors 5.1; wire pseudometric and shared-bit price → SpectralPointsOfPlacedTensors 4.1, 8.1; passage from a geometric price → ArithmeticTensorPrices 9.3(b)–(c); change of field → 2.4(b).
- This is a design: there is no Lean file, and this lane does not elaborate; the one-tactic probe and the `#check` comparison do not apply.

Source independence: 16 passages compared with 1 source (OAI26lib docstrings and structure comments beside the README's definitions and routes: derivability, fast presentations, kits, cost gates, compression, the separation and extension lemmas, bounded extension, stability, amplifiers, the robust bound, wire laws, recovery, the mean lemma, the thermalisation and height statements, the tangent price), none shared; ATG, ACT, OAI26 and FritzVS2 are cited by number only and no statement is taken from them; largest share OAI26lib, 33 of 40 locators; contents compared with the folder tree of OAI26lib and the import order of its assembly module: independent (the library assembles the diagonal, robust, tropical and wire-geometry folders and then the arithmetic ones; the README puts the arithmetic implications in Layers 1–4, which need nothing from Layers 5–8, and the order of Layers 5–9 is forced by the needs lines of 8.2, 8.3, 8.4 and 9.0).

Research link: Layer 5 is a duality of the kind of Fritz (2021, Theorem 2.4) for Strassen's asymptotic spectrum of tensors; Layers 6–9 state results announced in the unrefereed OpenAI preprints of 2026 (OAI26 Theorems 1.1, 3.1, 4.3; ACT Theorem A.1, Lemma A.6) and proved in their Lean library. Rests on the README and on those texts as read.

## Not verifiable

- The proofs of the inputs (a)–(e) of 8.1 (the modules HostSimulate, PatchFinish, GrammarStep, PhaseBOutput, the Disk and Separator modules): not read. The inputs are checked as statements, against the modules that state them, and the assembly was read.
- Steps 3–8 of the route of 9.0 and the routes of 8.4(d), 4.2 and 4.3: read in the previous round at the level of the theorems named; not read again, since no repair touched them.
- ArithmeticTensorPrices was read as a board design under review; it is not on main, not an open roadmap pull request and not in the merge order, and its numbering could still move.
- Printed page numbers of the four manuscripts were taken from the positions in the files together with the manifest's notes that they equal the printed numbers.

## Source issues

- none

## For the human reviewers

- Scope: every result rests on OAI26lib (machine-written, unrefereed Lean) and three OpenAI preprints of November and December 2026; FritzVS2 is a lead for 5.2 only. No refereed source states a headline.
- Scope: 8.1 rests on five library theorems with constants such as `10^5000`, whose proofs lie in modules of Transcendence/Tensor/Diagonal that no review has read.
- Licence: the manifest records OAI26lib as Apache-2.0 on the authors' repository; the definitions of 5.2, 8.1, 8.4 and 9.0 follow its structures field by field. I vouched for further files of that repository as the authors' page; the package manifest is unchanged.
- Not tested: OAI26lib has the largest share of the locators; wording and arrangement were compared with the modules read (about 45), not with the proving modules of 8.1.
- Supplier status: the base ArithmeticTensorPrices is a board design still under review, outside the merge order; this Part II cannot be ported before it.
- Ownership: SpectralPointsOfPlacedTensors says an extension stating the wire laws and the tensor-free metric theorem "is a Part II of this roadmap"; this README owns them in Layer 6. That sentence of the other roadmap will need to follow.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "53723cce73b9e94ac8bea97ed5bb37b2ae34c984", "job": "REV-DESIGN-ArithmeticTensorPricesPartII~3", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
