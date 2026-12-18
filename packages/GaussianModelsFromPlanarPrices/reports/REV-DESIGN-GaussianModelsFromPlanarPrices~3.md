<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37774#issuecomment-7829112605 -->
Review (claude) of c578976

Verdict: accepted

**Source independence:** 13 passages compared with 1 source (the definitions of 3.1, 6.1, 6.2, 7.1, 7.2, 7.4 and 8.1, and the statements 3.2, 4.2, 5.3, 6.3, 8.6 and 9.3), none shared: the source is Lean code without prose, and the README states its content in sentences of its own; largest share AAC26, 36 of 36 source locators; contents compared with AAC26 (a folder tree, no table of contents): independent, since the source's folder LabelSpaceGeometry is spread over Layers 2–6 and its folder FlatEvaluations over Layers 8–9.

**Research link:** The headline targets are the tensor-valuation and flat statements of the Alpöge–Anonymous–Claude Lean development (2026, readable edition Sutherland), restated through the price systems of the OpenAI mathematics collection's tensor geometry; they feed the planned binary Gaussian model and arithmetic Gaussian geometries. Rests on the README's Conventions and Downstream consumers and on the AAC26 files read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for AAC26 (GitHub, unrefereed, read at its commit), which carries the four headlines over ℚ, and for the OpenAI collection behind price systems. Field: mathematics. No cited author matches the roadmap's author.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** The design is accepted. The finding of round 2 (the composition of polynomial degenerations in 1.1) and its two small corrections and format note are all repaired, and the rewritten passages hold on every instance I computed. The fifteen sampled sections agree with the source files at their locators and with the supplier sections as they stand now. There are two small corrections and two format notes, none blocking.

Source independence: 13 passages compared with 1 source (the definitions of 3.1, 6.1, 6.2, 7.1, 7.2, 7.4 and 8.1, and the statements 3.2, 4.2, 5.3, 6.3, 8.6 and 9.3), none shared: the source is Lean code without prose, and the README states its content in sentences of its own; largest share AAC26, 36 of 36 source locators; contents compared with AAC26 (a folder tree, no table of contents): independent, since the source's folder LabelSpaceGeometry is spread over Layers 2–6 and its folder FlatEvaluations over Layers 8–9.

Research link: The headline targets are the tensor-valuation and flat statements of the Alpöge–Anonymous–Claude Lean development (2026, readable edition Sutherland), restated through the price systems of the OpenAI mathematics collection's tensor geometry; they feed the planned binary Gaussian model and arithmetic Gaussian geometries. Rests on the README's Conventions and Downstream consumers and on the AAC26 files read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for AAC26 (GitHub, unrefereed, read at its commit), which carries the four headlines over ℚ, and for the OpenAI collection behind price systems. Field: mathematics. No cited author matches the roadmap's author.

## The remarks of round 2

| Remark | State | The repaired passage |
| --- | --- | --- |
| F01 (degenerations do not compose by the products of their matrices) | repaired | 1.1, first API bullet: "The products of the matrices of two polynomial degenerations need not give one (Checks); they compose by a substitution: … S is a polynomial degeneration of U of degree (e + 1)·f + e by the matrices A_v(X)·B_v(X^(e+1))"; a degeneration composed with a restriction "over K" keeps its degree; "Under ⊗ … under ⊠ … in both cases degrees add". A third Check carries the counterexample, and the plan's API statement and tests say the same |
| C01 (the fourth headline did not say at which G) | repaired | Summary: "the exponential value e_1, the exponential of the value itself, of the pair contraction at height 1" |
| C02 ("leg valuation" is not a term of the source) | repaired | Conventions, "Sources": "Leg valuation is this roadmap's name for the structure that PV/GNonnegSSup.lean defines"; the term is gone from the list of the source's terms |
| N01 (three meanings of K) | repaired | 6.2–6.4 write the set of flats 𝒦, the route of 4.3 writes the leg set V′; K is the field only |

The repaired pattern was looked for in the rest of the text. Degenerations are composed in two other places only: step 1 of 7.3 (a constant projection after a Kronecker power, degree n·e, which is the restriction case and the ⊗ case of the new bullet) and 8.1 (the transitive closure is taken of local restrictions only; a local degeneration is used singly). Neither uses the product of two degenerations.

## C01 — In 7.2(e) the limit does not follow from the inequality that precedes it

Part (e) of 7.2 (line 528) reads "a_(nm) ≥ m·a_n, so Ψ_φ(T, wt) is the limit of a_n/n along the multiples of any n", and its route proves the inequality only. An implementer who tries to derive the limit from the inequality will be stuck: the sequence b_m equal to 1 for even m and 0 for odd m satisfies b_(mk) ≥ b_m for all m and k, has supremum 1 and has no limit. The inequality gives only that the supremum of a_(nm)/(nm) over m is Ψ.

The statement itself is true, by the splitting that the route of (d) already uses. Reading a word of length N·n₀ as n₀ blocks of length N writes T^⊗(N·n₀)|τ as the sum, over the at most (N + 1)^(n₀·Σ_v card X_v) splittings τ = τ_1 + ⋯ + τ_(n₀), of the products ⊗_i T^⊗N|τ_i. By (sub) and (sum), a_(N·n₀) ≤ n₀·a_N + w·n₀·Σ_v card X_v·log(N + 1). With a_(N·n₀) ≥ N·a_(n₀) this gives a_N/N ≥ a_(n₀)/n₀ − w·Σ_v card X_v·log(N + 1)/N for all N and n₀, so a_N/N tends to Ψ along all N. The smallest change is to add this step to the route of (e), or to replace "so" by a pointer to it. No later section needs more than the inequality: 7.3 step 4, 7.2(d), 8.4(a) and 8.5(a) use a_(nm) ≥ m·a_n only.

## C02 — The Check "Copying for free" of 2.3 names the triangle bound and monotonicity, and needs intersecting submodularity as well

In the third Check of 2.3 (line 166), δ(I ∪ {z}) = δ(I) for z on a segment between two points a, b of I is said to follow "by (c) (the triangle bound and monotonicity)". Those two laws give it for I = {a, b} only: 2·δ({a, b, z}) ≤ 2·d(a, b) and δ({a, b}) = d(a, b). For a larger I one also needs intersecting submodularity at I and {a, b, z}, whose intersection {a, b} is nonempty: δ(I ∪ {z}) + δ({a, b}) ≤ δ(I) + δ({a, b, z}) ≤ δ(I) + d(a, b). The claim is true; add "intersecting submodularity" to the parenthesis.

## N01 — In 9.5 and in the fourth headline, e_1 is the exponential value at G = 1 and, when q ≥ 2, also the limit constant e_r at r = 1

Both stand in one sentence ("log n_r(j)/2^j → e_r > 0 … the exponential value e_1"). Another letter for the limit constants would remove the clash.

## N02 — The sentence before the numbering table speaks of "an earlier numbering"

"The consumers cite this roadmap by an earlier numbering of its statements" (Downstream consumers) describes a former state of the text. "The planned consumers number the statements as follows" says the same without it.

## Supplier citations

The changed section 1.1, the sampled sections and the planned addition, resolved at main and at the open heads.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | SpectralPointsOfPlacedTensors 1.4, 3.4 | yes (open head) | yes | 1.4(a): restriction is a preorder compatible with ⊗; 3.4: the coefficient condition of a degeneration of degree h, no composition law, so the new sentences are this roadmap's own |
| 2.3 | SpectralPointsOfPlacedTensors 3.4 | yes | yes | spectral points are monotone under degeneration |
| 2.3 | SpectralPointsOfPlacedTensors 4.2–4.4, 5.1 | yes | yes | labels, tree bound, transport, one-site tensors; the sum bound with δ(S); 5.1 extends them to price systems with trees anywhere in X |
| 2.3 | SpectralPointsOfPlacedTensors 7.2(a), 7.2(b), 7.3, 7.4 | yes | yes | monotone, copying inequality with marked legs, intersecting submodular, 2δ({a, b, c}) ≤ perimeter |
| 3.5 | ArithmeticTensorPrices 8.5 | yes (main) | yes | local price for the trivial absolute value on ℝ² at V₁, homogeneous for a > 0 |
| 3.5 | ArithmeticTensorPrices 9.3(b), (c) | yes (main) | yes | price system with value 0 at zero tensors, Euclidean wire pseudometric, shared-bit price V₁ |
| 4.1, 4.2 | ArithmeticTensorPrices §9.4 | not yet: the planned addition | n/a | Layer 9 on main ends at 9.3; no open pull request adds a unit there; the unit is checked below |
| 4.1 | ArithmeticTensorPricesPartII 1.1 | yes (open head) | yes | any nonarchimedean absolute value, any width function, T nonzero, the two identities at every leg of dimension ≥ 2 |
| 4.2 | ArithmeticTensorPricesPartII 1.2(a) | yes | yes | real normed space, W({a, b}) = ‖a − b‖ |
| 5.2 | ArithmeticTensorPricesPartII 6.1, 6.2 | yes | the four hypotheses yes; the CN inequality stands in step 2 of the route of 6.2, not in its statement | 5.2 says so and states it here, since that roadmap is an open pull request |
| 5.2 | CATZeroSpaces 1.1 | yes (main) | the form | `isCATZeroSpace_tfae` |
| 5.3 | ArithmeticTensorPricesPartII 6.1 | yes | yes | both laws for every price on at least two parties over any field |
| 6.4 | ArithmeticTensorPrices 8.5, 11.1 | yes (main) | yes | Z_v over K, zero allowed; over ℚ, n_v = 1 and arch = log₂ of the Euclidean norm (its Conventions) |
| 6.5 | ArithmeticTensorPricesPartII 9.2(b) | yes | yes | one geometric price over every number field with the height inequality |
| 9.3 | EntropyProfilesAndGaussianModels 1.2 | yes (open head) | yes | partitions as `Setoid`, π_∅ = ⊤ |
| §9.4 *Needs:* | ArithmeticTensorPrices 8.1–8.4, 9.3 | yes (main) | yes | soft maxima, block families, flexible and local prices, the direction 9.3(b) |
| §9.4 *Needs:* | SpectralPointsOfPlacedTensors Conventions, 1.3, 4.1–4.4, 5.1 | yes | yes | ArithmeticTensorPrices on main already lists this roadmap among its suppliers |

Dependency check, output: `candidate: GaussianModelsFromPlanarPrices is not in the merge order yet; checked as if placed after EntropyProfilesAndGaussianModels (the intake inserts it when its design is accepted)`; `depcheck: 41 roadmaps, 137 edges, 0 problem(s)`. No UPWARD or CYCLE line.

The planned addition §9.4, checked again. For a block family on S the sum is ≈ the direct sum: an entry of the sum at a tuple whose site indices come from two blocks vanishes in every member, so the block-to-summand matrices restrict both ways. With H = δ(S)·log₂ Φ and Φ additive under ⊕, F(Σ T_i) = soft_(δ(S)); on two points at distance g the family e₀ ⊗ e₀, e₁ ⊗ e₁ gives g = g·log₂ 2. The README holds no gap token and no contract "to be provided": the first planned statement is this unit, the second is 5.2, stated here with the sentence saying where it belongs.

## Adversarial table

Rows for the passages the repairs changed, the sampled sections and the headlines. For the other sections I rely on the computed rows of rounds 1 and 2.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 substitution law | general e, f; e = 2, f = 1 on one leg | B(X^(e+1))·U = X^((e+1)f)·T + terms ≥ X^((e+1)(f+1)); A applied: X^((e+1)f + e)·S, the rest ≥ X^((e+1)f + e + 1); (X⁵, X⁶), degree 5 | holds | none |
| 1.1 new Check | U = (1), B = (X, X²), A = diag(X², 1) | A·B·U = X³·e₀ + X²·e₁: at X² the coefficient is e₁ ≠ e₀ and ≠ 0, so no e works (e = 2, 3 fail, other e give 0 ≠ e₀) | true | none |
| 1.1 degree 0 | A_v over the image of ℤ[X], e = 0 | A_v(0) restricts T to S | holds | none |
| 2.3(c), Check 3 | I = {a, b}; I ⊋ {a, b} | δ({a, b, z}) ≤ d(a, b) = δ({a, b}); δ(I ∪ {z}) ≤ δ(I) + δ({a, b, z}) − δ({a, b}) ≤ δ(I) | true; needs submodularity | C02 |
| 2.3(f), Check 1 | I₂ at distance 1 | log 2 = 1·log(e⁰ + e⁰) | attained | none |
| 3.2 | wire from v₀ = a; no legs; closedness of each axiom | ‖a − b‖·log q on both sides; 0; (mono), (sum), the distance condition are ≤ or = between continuous evaluations | holds | none |
| 3.5 | wire; dilation by 2; T = 0 | ‖a − b‖·log q; doubles; 0 here against −∞ of the price | holds by 9.3(b)–(c) there and 2.2(c) | none |
| 4.2 | translation as a function of c | convex in c and 0 ≤ F(T; y + c) ≤ Σ_v ‖y_v − y_(v₀)‖·log card X_v for all c, so constant; cut valuation: log 2 before, 0 after | holds for flats; fails off flats | none |
| 4.3 (headline) | equilateral triangle; star tree with centre | 3/2; 1 + 1/√3 = 1.577 > 3/2, excluded by joint convexity | holds | none |
| 5.1 (headline) | P = {a, b}, weights (1 − t, t), Z = {∗} | d_G(a, ∗) ≤ t·ℓ, d_G(∗, b) ≤ (1 − t)·ℓ, sum ≥ ℓ: equalities; contraction: val ≤ val_ω for every ω, so ≤ M | gives the insertion that 6.2 of the supplier asks for | none |
| 5.2 | Euclidean (0, 0), (2, 0), o = (1, 0), z = (0, 1); ℓ¹ square; passage from e to d | 2 = 0.5 + 2.5 − 1; 4 > 0.5 + 0.5 − 1 = 0; e = d on pairs with o and on {x, y}, e ≤ d elsewhere | Checks right | none |
| 5.3 (headline) | r = 0; one-point I; class under non-injective pull-back | d(c, z) = d(x, z); d = 0; pull-back of a valuation is one | hypotheses of 5.2 met | none |
| 6.3 | 𝒦 = {F}; labels of norm 2; scaling by 1 + Σ‖y_v‖ | N(L, δ) = {F}; G(l) = 2·G(l/2); norms < 1; the compact set {G(x) ≤ F(x) − ε} misses {F} | holds; (v) unused | none |
| 6.4 (headline) | wire I₂ at distance 1, s < log 2; card S = 1, η = 1/4; units | y_p ≡ I mod p has full rank, value m·log 2, so no approximation with b_p ≥ 1, and b_p = 0 gives e^(Nm) ≤ 1; N ≤ 1/2 against N ≥ 1; a_p = −(r_p − η)/ln 2 turns Σ a_p + log₂‖T‖ ≥ 0 into Σ(r_p − η) ≤ log‖T‖ ≤ log M + N/2 | route complete | none |
| 6.5 | — | 9.2(b) of the supplier at K = ℚ, then 6.4 | holds | none |
| 7.1, Check 1 | 2-adic entry size: (mono), (deg), (sub), (pow) at n = 0, (sum), (eq) | ℤ-combinations of entries; max multiplies; val(1) = 0; ultrametric, w = 0; entries of T ⊗ Δ are entries of T or 0; (1/2) from (1): log 2 > 0 | a leg valuation, not monotone under rational restrictions | none |
| 7.2(b), (d), Check 1 | T = (1, 1), wt = (0, 1); number of types | sup k/n = 1; ≤ (n + 1)^(Σ card X_v) | holds | none |
| 7.2(e) | b_m = 1 (m even), 0 (m odd); the splitting into n₀ blocks | b_(mk) ≥ b_m, sup 1, no limit; a_(N·n₀) ≤ n₀·a_N + w·n₀·Σ card X_v·log(N + 1) | statement true, inference incomplete | C01 |
| 7.4 | I₂ with constant c; T = 0; G, G′ | ‖a − b‖·log 2 + c; e_G = 0 = 0^(G′/G); exp(Φ/G) = exp(Φ/G′)^(G′/G) | holds | none |
| 8.1 | e₀ ⊗ e₀ ≼₁ I₂; c_a = c_b + 1; no places | 1 ≤ 2^(1/G); e^(1/G) > 1; a.T = b.T and c_a ≤ c_b | holds | none |
| 8.6 | wire at θ = 1/2; t = 2; t = 0; T = 0 at θ = 0 | 2^(0.7071/G) ≤ 2^(1/G); Φ = 2·log 2, e_2 = 2 = e_1(I₂); both sides 0; 0 ≤ 0¹·0⁰ = 0 | holds | none |
| 9.3 | I = {0}, j = 1 and 2; q = 0; count | n₀ = 2; C(4, 2) = 6; I empty, one sample; ∏ n_r = number of values of [·]_(Y_0) = number of samples | holds | none |
| 9.5 (headline) | j = 8, e₀ = 0.9, ξ = 0.7, ζ = −0.3; q = 1, ξ − ζ = 1, j = 4 | w = 0.088388, a = 0.065219, b = −0.027951, W = 1.318101, remainder 0.49892; Δ² = 0.180337, value 0.47929, e_1 = 1.6149 | Checks right; limit exp(‖ξ − ζ‖²/2) for e_1 | N01 |
| §9.4 addition | two points at g; a tuple mixing two blocks; all members zero | g = soft_g(0, 0); entry 0 in every member; −∞ = soft(−∞, …) | holds | none |

## Duplication and ownership

Tensor valuations, Liouville flat certificates, leg valuations, planar tensor families and uniform dyadic samples occur in no roadmap on main and in no open roadmap pull request (searched by these words at the heads: no match). The board lists no package under review that states them; the planned consumers exist as targets only. ArithmeticTensorPricesPartII at its head still lists insertion of a party on a segment and the curvature of price spaces beyond its 6.1–6.2 as owned by no roadmap, so 5.1 and 5.3 take a free subject; the wire laws and the tensor-free metric theorem stay there and are cited. No citation of this README is dropped by an open pull request, and no other pull request changes this roadmap.

Library declarations opened at the pins: `TauCeti.CoordTensor` (TauCeti/LinearAlgebra/CoordTensor/Basic.lean), `TauCeti.softMaximum` (TauCeti/Analysis/SpecialFunctions/Log/SoftMaximum.lean, behind ArithmeticTensorPrices 8.1), `isCompact_univ_pi` (Mathlib/Topology/Compactness/Compact.lean), `Finset.sum_pow_eq_sum_piAntidiag` (Mathlib/Data/Nat/Choose/Multinomial.lean), `InnerProductSpace.ofNorm` (Mathlib/Analysis/InnerProductSpace/OfNorm.lean); the other seven Mathlib files named in the supplier contracts exist. `log_measure_empiricalMeasure_eq` (LargeDeviations 6.1), `isCATZeroSpace_tfae` (CATZeroSpaces 1.1), `surfaceArea_eq` (IntegralGeometryOfConvexBodies 1.4) and `euclideanHausdorffMeasure_frontier_eq` (MeanWidthAndCauchyFormulas 4.3) stand in those sections on main.

Overlap check: read SpectralPointsOfPlacedTensors, ArithmeticTensorPricesPartII, ArithmeticTensorPrices, EntropyProfilesAndGaussianModelsPartII; nothing shared (price systems, labels, W: SpectralPointsOfPlacedTensors; local and geometric prices, the height inequality: ArithmeticTensorPrices; wire laws, the metric theorem, arithmetic geometric prices: ArithmeticTensorPricesPartII; all cited, none restated as a target).

Ownership against open pull requests was checked with the search over their heads.

## Verified sound

- The four remarks of round 2: all repaired (table above).
- The fifteen sampled sections against AAC26 at their locators. 2.3: TV/LabelledTensors/MulLeAdd.lean (the label law, intersecting submodularity, the triangle bound). 3.2, 4.2, 6.3: LSG/FlatHG.lean (continuity of evaluations, compactness, closedness of the homogeneous flats; convexity and translation invariance, the latter by a bounded convex function as in my row; near-minimality, which uses closedness, membership, minimality and homogeneity only). 3.5: no source statement, as the README says. 5.2: TVM/CommIcc.lean, for the class of TVM/Spec.lean over a field. 5.3: LSG/TensorValuationSpec.lean, the same inequality and hypotheses. 6.1, 6.2, 6.4: LSG/FlatAndLiouvilleCertificate.lean ("frequently" for infinitely many m; the six fields and the clause with C·N). 6.5: TV/LiouvilleFlats/NonemptyLiouvilleFlatCertificate.lean takes the lower bound as a hypothesis, and TV/DyadicCycleApproximation/DyadicCycleLowerBound.lean proves it. 7.1, 7.2: PV/GNonnegSSup.lean (the six laws, the supremum over n > 0 and nonzero type classes) and PV/PolynomialGNonneg.lean (zero weights, weight comparison, products, powers). 7.4, 8.1: PT/ProductSubmodules3.lean (value plus constant, exponential value 0 at the zero tensor; places, locality of the coefficients, the weight condition, the reflexive transitive closure, the polynomial form). 8.6: PT/ExpMulReflTransGen.lean (log-convexity, t ≥ 0 and t > 0, translation for T ≠ 0, the mirror). 9.3: PP/UniformDyadicSamples.lean (transitivity of the permutation action, the bijection with the two properties). No locator was flagged by the author as unverified.
- 17 rows of supplier citations resolved at main and at the open heads, 24 rows of computed instances, the dependency check.
- Organisation: the layers are named by their mathematics, no sentence says the README follows the source, and the dependency lines force the order except for the places of Layer 5 (used by nothing else) and Layer 6 (needs only Layer 3).
- Headline theorems for the package stage: 4.3, 5.1 with 5.3, 6.4 with 6.5, 9.5.
- Downstream use: the Gaussian pair limit 9.5, 6 clauses: flat over K → 3.1; product family P_j(ξ) → 9.3; pair contraction at height 1, rows and columns → 8.3; exponential value e_1 → 7.4; w_j and the hypothesis log n_r(j)/2^j → e_r > 0 → Layer 9 and the statement; the limit → Mathlib `Filter.Tendsto`, by 9.4 and 3.4.
- Downstream use: existence of a Liouville flat certificate 6.5, 6 clauses: set of flats, closedness → 3.1, 3.2; homogeneity and order → 3.1; S-adic approximations → 6.1; support box and the clause → 6.2; a certificate from a price → 6.4 with ArithmeticTensorPrices 8.5, 11.1; a price with the height inequality over ℚ → ArithmeticTensorPricesPartII 9.2(b).
- Downstream use: the shared bit of a flat 4.3, 4 clauses: E-flat over K → 3.1; label Δ_V(M) → 1.1; W → Conventions and SpectralPointsOfPlacedTensors 8.1; the equality → 2.3(b), (c), 4.2 and SpectralPointsOfPlacedTensors 8.3.

## Not verifiable

- The theorems of the OpenAI library behind ArithmeticTensorPricesPartII 1.1, 6.1, 6.2 and 9.2: they are that roadmap's sources, not opened here; 4.1, 5.2, 5.3 and 6.5 are as sound as those sections. In particular the CN inequality of 5.2 rests on an outlined route, as the Conventions say.
- The selection of a multiplicative functional in step 3 of 5.1: the README says it is the source's (LSG/SubMul.lean, TVM/Cone.lean); I read the statement of the extension in LSG/ComapComapSubmoduleInlToRightData.lean through round 2's rows and did not re-derive the selection.
- Elaboration: not available in this lane, and the design has no Lean file; the Lean form and the one-tactic probe belong to the package stage.

## Source issues

- none

## For the human reviewers

- Licence: the clauses of the definitions in 2.1, 6.2 and 7.1 stand in the order of the fields of the corresponding structures of AAC26 (Apache-2.0, with a NOTICE file), and 5.3 uses the letters x, c, v, r, z of the source theorem; no identifier is reused.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c5789763e5d17e9828e84a1b4f5e197d77accb1a", "job": "REV-DESIGN-GaussianModelsFromPlanarPrices~3", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
