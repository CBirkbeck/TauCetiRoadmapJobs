<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/36596#issuecomment-7791873957 -->
Review (claude) of cd0f359

Verdict: needs_changes

**Source independence:** 23 passages compared with 1 source (OAI26lib; ATG, ACT, OAI26 and FritzVS2 are cited by number only and no statement is taken from them), none copied, two short phrases close to docstrings (N02); largest share OAI26lib, 36 of 48 source mentions; contents compared with the folder tree of OAI26lib and with the import order of its assembly module: independent (the library assembles Diagonal, Tropical, Robust, TensorPrice, Cube and only then the arithmetic folders; the README puts the arithmetic implications in Layers 1–4, which need nothing from Layers 5–8).

**Research link:** Layer 5 is a duality of the kind of Fritz (2021, Theorem 2.4) for Strassen's asymptotic spectrum; Layers 6–9 state results announced in the unrefereed OpenAI preprints of 2026 (OAI26 Theorems 1.1, 3.1, 4.3; ACT Theorem A.1, Lemma A.6) and proved in their Lean library. Rests on the README and on those texts as read.

**For the human reviewers:** this review raises 5 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Four of the five inputs of 8.1 are stated with notions the README does not define, and its compression property is not the one the cited module states

   The inputs (a)–(e) are the targets on which 8.1 rests, and through 8.1 so do 8.2, 8.3, 8.4 and all of Layer 9. An implementer cannot write (a), (c), (d) or (e) from the text. "Fast", for hosts and for soups, is "derivable with width … and cost … in the bit-derivation calculus of Transcendence/Tensor/Diagonal/DSL.lean" (the definitions of hosts and soups in 8.1): the calculus is a pointer to a file, not a definition. The compression property speaks of a "kit", a "cost gate", "configurations accepted by the gate", their "exponent" and "the bundle value of the kits", and none of the five is defined.

   I opened the modules. Derivability is `Makes` and `Digits` of Diagonal/DSL.lean. Kits, cost gates, acceptance, the exponent and the bundle value are `Kit`, `CostGate`, `CostGate.Accept`, `CostGate.exponent` and `bundleValue` of Diagonal/GrammarKnit.lean (OAI26lib, that module, lines 152–187), a module the README does not cite. The README's paraphrase of the compression property also differs from `Compression` and `HasCompression` (Diagonal/GrammarSpec.lean, lines 76–123) in three clauses: the library bounds the slopes of the gate by 1 and its limits by D (lines 89–90); it bounds the key alphabet of a kit by `2^(B(t+100))` as well as its records (line 79); and it asks for a compression only of families in which every slab has at least one terminal (line 121), where the README says "every family of slabs". So (c), (d) and (e), as written, are not the statements at their locators: (c) is asked for more families and (d), (e) are given less. The other definitions of 8.1 agree with the library: scales (Diagonal/Scale.lean, lines 31–57), hosts, wirings and host values, soups, validity, values and the two smallness conditions (Diagonal/Soup.lean, lines 72–143 and 183–201), the fast parameters, nearness, the patch rule (Diagonal/PatchSpec.lean, lines 35–82) and the two phases.

   The smallest change: define derivability, kits with their records, configurations and cost, cost gates with acceptance and exponent, and the bundle value, in the README's own words, citing DSL.lean and GrammarKnit.lean; add the two bounds on the gate, the bound on the key alphabet and "with at least one terminal each". The route of 8.1 needs no change: it uses (a)–(e) only through their statements.

2. **F02** (P2) The routes of 5.4, 8.2 and 8.4 use three statements that no target states

   A route may use targets, supplier sections and pinned declarations. Three inputs of the changed sections are none of these, and an implementer who has proved every stated target still cannot run the routes.

   First, step 2 of the route of 8.2 needs a trajectory functional that is not tree-like, and gets it by saying that the restrictions to rays of trajectory functionals "are the only modular functionals that the route of 5.3(a) uses". The statements 5.2 and 5.3(a) are about all modular functionals, a larger class, so contraposing 5.3(a) with 8.1 gives a modular functional and no trajectory functional. What the step uses is the duality with the smaller test class: for nonzero 0/1 tensors X, Y on S, if `v(ray X) ≤ v(ray Y)` for every trajectory functional v of the modular mode, then X ⪯₂ Y. The library proves exactly this (OAI26lib, Tropical/Trajectory.lean, `Stable.compare`, line 280, with `stable_ray`, line 661). Second, step 3 of the same route says "by (b) some trajectory functional v of the modular mode on S has the Euclidean distance as wire pseudometric", but 8.2(b) as stated gives a modular functional. Third, 5.4(b) and (d) and 8.4(b) and (c) are proved by "the extension lemma for compatible preorders with a power unit, as in step 3 of 5.2"; step 3 of 5.2 is a separation by Zorn's lemma and states no extension of a functional along a map, with or without an upper bound. The lemmas meant are `Compatible.extend_image` and `Compatible.extend_move` (Tropical/Separation.lean, lines 560 and 605).

   The smallest change: add to 5.4 a clause (e) with the duality on rays, and its consequence that the crossing rule holds if every trajectory functional of the modular mode on four sites is tree-like (step 3 of the route of 5.3 proves it word for word); state 8.2(b) for trajectory functionals, with the modular functional as its restriction by 5.4(a); and state the two extension lemmas in 5.2 or 5.4 with their hypotheses (a product- and union-preserving map that reflects the preorder and whose image contains a power unit; for the bounded form, an additive upper bound that agrees with v on the image). Then let 8.2, 5.4 and 8.4 cite them.

3. **F03** (P2) The Summary's metric theorem is false without the stability hypotheses of 6.2

   The Summary says: "A closed class of such pseudometrics that contains a non-tree member contains every finite Euclidean planar configuration" (fourth headline, line 10). Section 6.2 assumes more: stability under pull-back and under positive multiples, and insertion of a point on a segment. Insertion cannot be dropped. Take the Euclidean metric d on the four corners of a unit square, a wire pseudometric of a price by 9.3(b), and the class of all `s·(d∘f)` with s ≥ 0 and f a map of a finite set to the corners; these are wire pseudometrics of prices by the pull-backs and rescalings of SpectralPointsOfPlacedTensors 5.3. The class is closed in each `ℝ^(I×I)` (finitely many f, each a closed ray), stable under pull-back and scaling, and contains the square, which is not tree-like (2.828 > 2). On three points its members have distances proportional to (0, 0, 0), (0, 1, 1) or (1, 1, √2), so the equilateral triangle (1, 1, 1) is not in it.

   The smallest change: "A closed class of such pseudometrics, stable under pull-back, scaling and insertion of points on segments, that contains a non-tree member contains every finite Euclidean planar configuration." On the instance above the hypothesis then fails (the midpoint of a side cannot be inserted), as it must.

**Summary.** The design needs changes. All five findings of the previous round are repaired in substance, and the new sections 5.4, 8.4 and 9.0 agree with the library modules they cite, definition by definition. Three findings remain, all P2: four of the five inputs of 8.1 rest on notions the README names without defining, and its compression property differs from the library's in three clauses; the routes of 5.4, 8.2 and 8.4 use three statements that no target states; and the Summary states the metric theorem without the hypothesis that makes it true. There are five small corrections and three format notes, none blocking.

Source independence: 23 passages compared with 1 source (OAI26lib; ATG, ACT, OAI26 and FritzVS2 are cited by number only and no statement is taken from them), none copied, two short phrases close to docstrings (N02); largest share OAI26lib, 36 of 48 source mentions; contents compared with the folder tree of OAI26lib and with the import order of its assembly module: independent (the library assembles Diagonal, Tropical, Robust, TensorPrice, Cube and only then the arithmetic folders; the README puts the arithmetic implications in Layers 1–4, which need nothing from Layers 5–8).

Research link: Layer 5 is a duality of the kind of Fritz (2021, Theorem 2.4) for Strassen's asymptotic spectrum; Layers 6–9 state results announced in the unrefereed OpenAI preprints of 2026 (OAI26 Theorems 1.1, 3.1, 4.3; ACT Theorem A.1, Lemma A.6) and proved in their Lean library. Rests on the README and on those texts as read.

## C01 — In step 3 of the route of 5.3 the precision c = max(Ak, 1) is too small at widths that are not multiples of k

Unfolding ⪯₂ at c = max(Ak, 1) gives (Akm)-closeness of `X_(km)`. For w = km + s with 0 < s < k the rule of ArithmeticTensorPrices 5.1 asks for (Aw)-closeness, and A(km + s) > Akm when A ≥ 1. With A = 1, k = 2, m = 5, s = 1 the route gives 10-closeness at width 11, and 10-close does not imply 11-close (`2^10` is 10-close to 0 and not 11-close). Take c = A(k + 1), or 1 if that is 0: then cm ≥ A(km + s) for every m ≥ 1.

## C02 — Step 3 of the route of 8.2 bounds a functional on S by the upper price without extending it to the sites a supply uses

The step says that on rays w is at most `w(W)/P` times the upper price over ℂ "by the route of the API of 2.2 with the laws of 5.4(b)". That route prices the wire systems of a short supply, and their endpoints may lie outside S (SpectralPointsOfPlacedTensors 6.1), where w is not defined. The library first extends w to the sites used, keeping the bound by the Euclidean distance, through the Kirszbraun-type extension (OAI26lib, Tropical/Laws.lean, `IsPrice.extend_plane`, line 405, used in `IsPrice.val_supply`, line 462). Say that 6.2(b) is applied here, to the condition "extends w", which is closed by 5.4(c) and stable under insertion by 5.4(d). It is the one use of 6.2(b) in the roadmap, and the README nowhere says where that clause is used.

## C03 — Step 3 of the route of 5.2 claims a strict separation that the Zorn extension alone does not give

The step ends with "a real function v … with v(X) > v(Y)". The library's separation gives only `v(Y) ≤ v(X)` when the catalytic comparison fails (Tropical/Separation.lean, `Compatible.weak_separate`, line 435). The statement of 5.2 is reached by testing `x^m` against `y^m·u` with the power unit u, and by the stability of rays under sampling (`Compatible.iterates`, line 461; Trajectory.lean, `Stable.compare`, line 280). The statement of 5.2 is right; add these two steps to the route.

## C04 — The inputs (a)–(e) of 8.1 have no route, and their locators name the modules that state them

The Conventions say that "every statement below has its route written here". For (a)–(e) there is a locator and nothing else, and the locator of (a), Diagonal/Host.lean, holds the definition `HostDiagonal` and no proof (lines 63–72). The proofs are the assembly steps that ExtendedRiemannHypothesis/Price/TensorHeight.lean takes from further modules of that folder (it imports, among others, HostSimulate, PatchFinish, GrammarStep, PhaseA, PhaseBOutput and four Separator modules, lines 12–23). Say in the Conventions that (a)–(e) of 8.1 are stated with locators only, and name the proving modules.

## C05 — Step 1 of the route of 9.2 still passes to σ(K)(i), and step 2 counts the wrong embeddings

9.0 and 9.1 now hold for every number field in ℂ, so the passage to σ(K)(i) is not needed (the library's own proof discards the hypothesis that i lies in K: TensorHeight/Existence.lean, lines 23–27). If it is kept, the sum in step 2 runs over the embeddings of σ(K)(i), so it is `−α·[σ(K)(i) : ℚ]`, not `−α·[K : ℚ]`; the sign, which is all the step uses, is the same.

## N01 — In 9.0 a device is given tiles `t_i : S → X` one sentence before S is introduced

Move "For a finite nonempty set S" before the definition of a device, or say "for a set S of sites" there.

## N02 — Two phrases of 8.1 stay close to docstrings of Diagonal/Soup.lean

The gloss of group sparsity shares eight consecutive words with the docstring at lines 130–132 and follows it clause by clause; "each cable is shared by two processors in reverse order" is line 182 with one word dropped. Both are short and nearly forced; a rewording would remove the question.

## N03 — The *Needs* of 4.2 lists `MvPowerSeries.gaussNorm`, which no step uses

Step 1 now uses the one-variable declarations only.

## Repairs of the previous round

| previous | state | repaired passage |
|---|---|---|
| F01 (9.1 on an unowned construction) | repaired | 8.4 "A dual-test price on S over K is a function p ≥ 0 on objects …"; 9.0(a)–(c); Scope: "trajectory functionals (5.4), dual-test prices … (8.4), and profiles, square devices and the height property (9.0)" |
| F02 (inputs of 8.1) | partly repaired | 8.1 "Prove, as the inputs of the route: (a) *Host diagonal* … (e) *Phase B*", with a three-step assembly; the definitions are incomplete (R01) |
| F03 (functionals of 8.2) | repaired | 5.4 "Define: a trajectory functional …" with (a)–(d); 6.1 API "Wire-law functions"; 8.2 step 2 "extend v to the strict mode by 5.4(b)". The adversarial pass on the new text gives R02 |
| F04 (step 1 of 4.3) | repaired | "some P₀ ∈ Ω lies in every Z(T), so P₀ = H on tensors over A with algebraic-integer entries" (as `cold` in Beal/Gauss/MeanFormula.lean, lines 173–214) |
| F05 (Check of 3.2) | repaired | "… is a one-sided price, and so is the set of all pairs, since each axiom only asserts affordability" |
| C01–C07 | repaired | 5.1 step 4; 5.3 step 3 (a constant slip remains, C01 above); 8.2 step 4; 3.2 "The placement x is not restricted"; 4.2 step 1 on `Polynomial.gaussNorm_mul`; 2.2 API "Upper price"; Scope paragraph on the two suppliers |
| N01–N03 | applied | vocabulary defined in 2.2, 5.2, 8.2; slips corrected; "Route detail" lines |

The repaired patterns were looked for in the rest of the text: a route step against its own hypothesis (none further), a Check claiming extremality (none), an input named and not stated (R01, R02, C02).

## Supplier order

Output of the dependency check on the design:

    candidate: ArithmeticTensorPricesPartII is not in the merge order yet; checked as if placed after SpectralPointsOfPlacedTensors (the intake inserts it when its design is accepted)
    depcheck: 38 roadmaps, 135 edges, 0 problem(s)

No upward or cyclic edge. Inside the roadmap: 8.1 → 8.2 → 8.3 → 8.4 → 9.0 → 9.1 → 9.2, 9.3; Layers 1–4 need nothing from 5–8; 5.4 needs 5.1, 5.2 and not 5.3. No section needs a later one. No supplier gap and no supplier addition.

Citations of the sections the repairs changed or added, resolved now. ArithmeticTensorPrices was read as the accepted package on the board (it is neither on main nor an open roadmap pull request), SpectralPointsOfPlacedTensors at the head of its open pull request, the others on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 (API) | SpectralPointsOfPlacedTensors 6.1 | open head | yes | short supplies, endpoints on a finite S′ ⊇ S |
| 2.2 (API) | ArithmeticTensorPrices 9.2(a), (b) | board package | yes | sum bound, wire law |
| 3.2 | ArithmeticTensorPrices 8.5, 9.2; SpectralPointsOfPlacedTensors 1.2, 1.4 | board package; open head | yes | |
| 4.3 | ArithmeticTensorPrices 2.1, 2.2, 8.3, 8.4, 9.2, 12.1 | board package | yes | samples and the product formula at an embedding |
| 5.1 | ArithmeticTensorPrices 3.1, 4.1, 5.3(c); SpectralPointsOfPlacedTensors 1.4 | board package; open head | yes | 4.1 says transitivity is not stated there |
| 5.2 | ArithmeticTensorPrices 3.1, 4.1, 4.2; SpectralPointsOfPlacedTensors 1.2, 1.4, 4.1 | board package; open head | yes | |
| 5.3 | ArithmeticTensorPrices 4.1, 4.2, 5.1–5.3; SpectralPointsOfPlacedTensors 2.2, 4.3, 9.1, 9.2; AsymptoticSpectra 1.2, 3.1 | board package; open head; main | yes | 5.1 asks for (Aw)-closeness (C01) |
| 5.4 | ArithmeticTensorPrices 3.1, 4.1; SpectralPointsOfPlacedTensors 1.2, 1.4 | board package; open head | yes | the extension lemma is stated nowhere (R02) |
| 6.1 (API) | SpectralPointsOfPlacedTensors 1.2, 1.4, 4.1–4.4, 5.1 | open head | yes | 4.1: sum constant for two summands |
| 8.1 | ArithmeticTensorPrices 3.1, 5.1–5.3; SpectralPointsOfPlacedTensors 9.1 | board package; open head | yes | 3.1 gives real parts |
| 8.2 | ArithmeticTensorPrices 7.1–7.3; SpectralPointsOfPlacedTensors 6.1 | board package; open head | yes | 7.1 has Gaussian-integer errors |
| 8.4 | ArithmeticTensorPrices 1.1–1.5, 3.1; SpectralPointsOfPlacedTensors 1.2, 1.4, 6.1, 8.1 | board package; open head | yes | 1.5 is mesh separation |
| 9.0 | ArithmeticTensorPrices 2.1–2.5, 8.1, 8.3–8.5; SpectralPointsOfPlacedTensors 1.2, 1.4, 6.1, 8.1 | board package; open head | yes | |
| 9.1 | ArithmeticTensorPrices 2.1, 8.5 | board package | yes | |
| 9.2 | ArithmeticTensorPrices 8.5, 9.2, 11.1 | board package | yes | 11.1: "not for every n ≥ 0" |
| 6.2 | CATZeroSpaces 1.1, 2.1, 6.2 | main | yes | unchanged; 6.2 is the parallelogram criterion |
| 2.3 | SubspaceTheorem 0.1; GlobalNumberFields Layer 0 | main; main (completed) | yes | unchanged |

Library declarations opened at the pins (Mathlib 9a422c5, Tau Ceti f98bd9c, the pins of the manifest): `exists_extension_of_le_sublinear`, `riesz_extension` (`Mathlib/Analysis/Convex/Cone/Extension.lean`); `Polynomial.gaussNorm`, `Polynomial.gaussNorm_mul`, `Polynomial.gaussNorm_isAbsoluteValue` (`Mathlib/RingTheory/Polynomial/GaussNorm.lean`); `MvPowerSeries.gaussNorm`; `InnerProductSpace.ofNorm`; `Ultrafilter`; `TauCeti.softMaximum`; `TauCeti.CoordTensor`, `TauCeti.CoordTensor.restrictLE`, `TauCeti.CoordTensor.tensorRank` (`TauCeti/LinearAlgebra/CoordTensor/Basic.lean`); `TauCeti.IsCATZeroSpace`; `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace`. All exist.

## Duplication and ownership

By object, in the roadmaps on main, the open roadmap pull requests and the pinned libraries: no other text states dual-test prices, trajectory functionals, residue prices, one-sided prices, geometric prices, hypergraph tensors, a Kirszbraun-type extension or the crossing inequality of 6.1 (the phrase occurs elsewhere for upcrossings of martingales and for an inequality on cube layers, different objects; by search only). "Gauss extension" elsewhere means the Gauss norm of a valuation, which 4.2 takes from Mathlib; 4.2 extends a price. The tensor-free metric theorem is named in the Scope of SpectralPointsOfPlacedTensors as owned by no roadmap, and this README says it owns it. The base's Scope lists what it leaves to this roadmap; of that list, tree decompositions and point counts of adelic balls are declared not taken up here.

Overlap check: read SpectralPointsOfPlacedTensors, CATZeroSpaces, AsymptoticSpectra and BilinearComplexityAndBorderRank (GroupTheoreticMatrixMultiplication by search only); nothing shared (the wire laws and the tensor-free metric theorem, which SpectralPointsOfPlacedTensors disowns, are owned here).

## Adversarial table

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Summary, metric theorem | class of `s·(d∘f)`, d the unit square | closed, pull-back and scaling stable, 2.828 > 2; three-point members (0,0,0), (0,1,1), (1,1,√2); no (1,1,1) | false as written | R03 |
| 1.1 joint convexity | wire, x_b = (1, 0), y_b = (0, 1), t = 1/2; t = 0 | 0.7071 ≤ 1; hypothesis forces W({x_i, z_i}) = 0 | holds; agrees with `real_between` (Joint/Split.lean, lines 279–282) | none |
| 1.3 residue price | diag(1, 3) at 3, a = 1, 1/2, 1/4; diag(1, 4); j onto 𝔽₂ | 0.41504, 0.15200, 0.01770; rate 1; −1.585/a → −∞ | holds; agrees with `exists_residue` | none |
| 2.1 obstruction ⇒ height | scalar 3 at {3}; rates (α, γ) against (α/k, γ/k) through `T^⊗k` | a₃ ≥ −1.585, sum 0 at the threshold; failure at (a, g) at T is failure at (ka, kg) at `T^⊗k` | holds; no use of homogeneity in Height/Obstruction, Arithmetic, Amp or Price/Sum (searched) | none |
| 2.2 API, H ≤ UP_ℂ | `E_ab(4)`, ‖a − b‖ = 3; T = 30 at one point | 6 = 6; −4.907 + 4.907 = 0 | holds | none |
| 2.3 subfields, residue | ℚ ⊂ ℚ(i) at 2, 3, 5 | weights 1; 1; 1/2 + 1/2; best place dominates the weighted sum | holds; (b) agrees with `exists_reduction` (Residue.lean, lines 32–47) | none |
| 3.1 placewise choice | ζ = 1, h = 16 | #X ≤ 7 (e² = 7.389), Σ n_v a_v ≤ −8 | agrees with `Menu` (ABC/HeightPrice/Spec.lean, lines 28–37) | none |
| 3.2 one-sided prices | six axioms on {T = 0 or b ≥ 0}, on all pairs, on {T = 0 or b ≥ 1}; midpoint rule | first two pass; third fails at the scalar 1; only the placement y is constrained | agrees with `UpperPrice`, `HasMid` (ABC/Cost/UpperDefs.lean, lines 37–69) | none |
| 4.3 mean formula | one point, entries in K; step 1 | product formula with c(σ) ≥ ln Σ\|σ(T_x)\|; loss ≥ 0, zero sets directed | holds; step 1 is `cold` (MeanFormula.lean, lines 173–214) | none |
| 5.1 step 4 | block-diagonal action; k < θn | off-diagonal blocks vanish, so 2^(εn) terms in all; `m^k·u = 1 + 2^N t` gives an error in `2^(cn)·ℤ` for N = cn + kb | holds (Y = 0 forces X = 0, trivial) | none |
| 5.2 duality | cut functional, A = {1, 2}; I₂ against ⟨1⟩; "if" | d(1, 3) = 1, d(1, 2) = 0; 1 > 0; library gives the "if" for rays with trajectory functionals as tests | holds | R02, C03 |
| 5.3(a) step 3 | D = 2, k = 40, ε = 1; A = 1, k = 2, m = 5, s = 1 | 82 ≤ 1024; precision 10 against 11 needed | statement holds; constant slip | C01 |
| 5.4 (a)–(d) | insertion at t = 1/4, d = 2; sum constant on distances 1, 2, 2 | 1/2 + 3/2 = 2; 3, 3, 4 | agrees with `site_extend`, `insert`, `sum_nonzero`, `closed_distOf` (Trajectory.lean, line 335; Laws.lean, lines 226, 321, 346) | R02 |
| 6.1 wire laws and API | ℓ¹ and Euclid on the square, t = 1, u = 2, δ = 0 | 6 against 5.236; 4.243 ≤ 5.236 | holds; API is `LogPrice` (WireGeometry/LogPrice.lean, lines 17–36); the factorisation is over every field (SpectralBooks/Theorem.lean, line 28) | none |
| 6.2 metric theorem | cut class; ℝ¹ extension; the class of R03 | tree-like; 1/2, 1/2; insertion fails | agrees with `Family`, `MetricResults` (WireGeometry/Defs.lean, lines 75–119); (b) for every finite-dimensional E (Kirsz.lean, lines 31, 162) | none |
| 7.1 grid routing | R = 1, …, 4 | unknowns 3, 11, 23, 39; equations 3, 12, 27, 48; lengths sum to 3R² | agrees with `Amplifier`, `IsRoute` (Robust/AmplifierSpec.lean, lines 76–110) | none |
| 7.2 robust bound | w = 0; identity, u = v = 1, q = 2 | \|1 − D\| ≥ 1; rank ≥ 1.9098 against ≤ 1 at n = 2, 0.6393 at n = 1 | agrees with `RobustPrice` (Robust/Spec.lean, lines 59–70) | none |
| 8.1 failure of the rule | two 1/4-nearnesses; D = 1 | 1/2 < 1 ≤ \|1 − 2z\|; 2^w exact terms | assembly is `NoCrossing.assemblyStep` (Diagonal/Final.lean, lines 47–56) | R01, C04 |
| 8.2 | unit square; step 4, m = 3 blocks; step 3 | 2.828 > 2; 1 + 3 = 4 = 2² words; supply sites outside S | consistent | R02, C02 |
| 8.3(b) multiplicity | θ = 1.5·10⁻⁶, g = d = 1; B = 100, h = g | 0.48990 ≤ 0.5; 2^(10⁸ n) | agrees with `exists_sep` (Dual/Spec.lean, lines 77–91) | none |
| 8.4 dual-test prices | short elements over ℚ; rectangle 3 × 4; constants of (d) | {−1, 0, 1}; sums 10, 8, 6; 8n + 7n/8 = 8.875n ≤ 9n; 22·18 = 396 < 400; entries ≤ 16^n = 2^(4n) | agrees with `ShortEntry`, `Tests`, `AsymptoticOrder`, `IsPrice`, `Laws` (TensorPrice/Basic.lean, lines 28–82, 336–427) and with 22, 400, 18, 413, 1/8 in Square.lean (lines 254–312); change of field for every embedding (Mask.lean, `extend_field`) | none |
| 9.0 profiles, height property | three corners; conic on a wire; dyadic clause | 1.7071 ∈ [1.4142, 2]; 3.6056 ≤ 5; "odd d with d·2^(−k)·E integral" ⇔ integral above 2 (the norm of the denominator ideal is odd) | agrees with `Profile`, `Tight` (Flat/Profile.lean, lines 37–50, 470–473), `Conic` (Score/Sectors.lean, lines 217–221), `Outline`, `Device`, `Good`, `Square` (Cube/Basic.lean, lines 27–108), `Height` (ThermalPrice/Height.lean, lines 26–42) | N01 |
| 9.1 height obstruction | one point, T = x an algebraic integer | Σ_σ (a_σ + b) ≥ log₂\|N(x)\| + b·[K : ℚ] ≥ 0 | holds; i ∈ K not used (Existence.lean, lines 23–27) | none |
| 9.2(a) all rates | a_σ = −α, b = 0, δ = γ; second clause with E = `T^⊗n`, k = 0 | sum −α·(number of embeddings) < 0 | follows from 9.1 | C05 |
| 9.2 Check, W-tensor | ε ≤ 1/4 | ‖V‖ = 1.732, ‖U_ε − V‖ ≤ 2.732 ε, ‖U_ε‖ ≤ 2.415, error ≤ kn·ε·4^(kn) | holds | none |
| 9.3 | unit square, three corners | 1.414 > 1; 1.7071 | holds given 9.1; OAI26 Theorem 1.1 at OAI26 line 49 (p. 2), Theorem 1.2 at line 134 (p. 3) | none |

## Verified sound

- Sampled targets, each opened at its locator: 1.1, 1.3, 2.1, 2.3, 3.1, 3.2, 4.3, 5.2, 6.2, 7.1, 8.2, 8.3, 9.0, 9.1, 9.3. 15 of 15 statements agree with the source; the divergences are the route points above.
- New and repaired passages read against the library: 5.2 (trajectories and the transaction preorder: `Traj`, `Tx`, `Run`, `Close` in Tropical/Trajectory.lean and Simulation.lean), 5.4, 6.1 API, 8.1 (definitions and assembly), 8.4, 9.0, 4.3 step 1, 3.2, 2.2 API. The mismatches found are those of R01.
- Other locators: ATG Theorem 8.1 (ATG line 1312, p. 27), ACT Theorem A.1 (ACT line 283, p. 6) and Lemma A.6 (line 588, p. 12), FritzVS2 Theorem 2.4 (FritzVS2 line 385, p. 10), OAI26 Section 1.3 (lines 139–144, pp. 3–4). 5 of 5 found as cited.
- Checks recomputed (1.1–1.3, 2.1–2.3, 3.1–3.3, 4.1, 5.3, 6.1, 7.1, 7.2, 8.1, 8.3, 8.4, 9.0–9.3): all true, and each tests something. Two computations were not redone, and the previous round's values are relied on: the ranks of the grid system of 7.1 (its counts were redone) and the sweep of 6.1 with least slack 0.293.
- The plan file has the 9 layers and 29 targets of the README with the same ids and prerequisites, six suppliers and no gap; neither file has a machine path, a gap, a pull-request number or TeX delimiters.
- Downstream use: 9.2(b), one geometric price over a number field with all predicates, 8 clauses: number field → Mathlib; geometric price → ArithmeticTensorPrices 8.5; obstruction at natural rates → Conventions with ArithmeticTensorPrices 11.1; height inequality → 2.1; bounds by UP_K and UP_ℂ → 2.2 API with SpectralPointsOfPlacedTensors 6.1; product formula at the identity → 2.2 with ArithmeticTensorPrices 12.1; placewise choice → 3.1; residue recovery → 3.3. Its existence → 9.1 → 9.0 → 8.4 → 8.3 → 8.2 → 8.1, whose inputs are R01.
- Downstream use: 8.1, failure of the two-error crossing rule, 4 clauses: `X_w` → SpectralPointsOfPlacedTensors 9.1; (Aw)-closeness → ArithmeticTensorPrices 3.1; terms of height C and load → ArithmeticTensorPrices 5.1; the proof → inputs (a)–(e), of which (b) is fully stated and (a), (c), (d), (e) are not (R01).
- Downstream use: 9.3(b), a Euclidean price system over every field of characteristic 0, 4 clauses: price system → SpectralPointsOfPlacedTensors 5.1; wire pseudometric and shared-bit price → SpectralPointsOfPlacedTensors 4.1, 8.1; passage from a geometric price → ArithmeticTensorPrices 9.3(b)–(c); change of field → 2.4(b).
- This is a design: there is no Lean file, and this lane does not elaborate; the one-tactic probe and the `#check` comparison do not apply.

## Not verifiable

- The proofs of the inputs (a)–(e) of 8.1 and the modules that hold them (HostSimulate, PatchFinish, GrammarStep, the Disk and Separator modules): not read. They are checked as statements only, against the specification modules.
- Steps 3–5 of the route of 9.0 (minimal prices are homogeneous and convex; good devices from a cubical grid) and steps 6–7 (the discounted tile and its amplification): read at the level of the theorems named, in modules of several thousand lines.
- The identity `Profile.Tight.overhead` (a tight profile has overhead V₁ on every finite set) was read as a statement only (Flat/Upgrade.lean); 9.0(a) rests on it.
- ArithmeticTensorPrices was read as the accepted package on the board; it is not yet a pull request of the roadmap repository, and its numbering could still move at its port.
- Printed page numbers of the four manuscripts were taken from the positions in the files together with the manifest's notes that they equal the printed numbers.

## Source issues

- none

## For the human reviewers

- Scope: every result rests on OAI26lib (machine-written, unrefereed Lean) and three OpenAI preprints of November and December 2026; FritzVS2 is a lead for 5.2 only. No refereed source states a headline.
- Scope: 8.1 rests on five library theorems whose definitions carry constants such as `10^5000` and whose proofs lie in modules of the folder Transcendence/Tensor/Diagonal that this review did not read.
- Licence: the manifest records OAI26lib as Apache-2.0 on the authors' repository; the definitions of 8.1, 8.4 and 9.0 follow its structures field by field. I vouched for one further file of that repository (Diagonal/GrammarKnit.lean) as an author's page; the manifest entry is unchanged.
- Not tested: OAI26lib has the largest share of the locators; wording and arrangement were compared with the modules read (about 45 of those cited), not with the proving modules of 8.1.
- Supplier status: the base ArithmeticTensorPrices is an accepted board package, not yet on main or in the merge order; this Part II cannot be ported before it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "cd0f35935ffcf6ab4a8b44cb32cd0baf534b518a", "job": "REV-DESIGN-ArithmeticTensorPricesPartII~2", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
