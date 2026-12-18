<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37774#issuecomment-7828327022 -->
Review (claude) of f55018d

Verdict: needs_changes

**Source independence:** 12 passages compared with 1 source (the definitions of 1.1, 3.1, 6.1, 6.2 and 8.1, the integral of 3.4, and the statements 3.3, 4.2, 5.3, 6.3, 8.5–8.6 and 9.5), none shared: the source is Lean code without prose, and the README states its content in sentences of its own; largest share AAC26, 36 of 36 source locators; contents compared with AAC26 (a folder tree, no table of contents): independent, since the source's folder LabelSpaceGeometry is spread over Layers 2–6 and its folder FlatEvaluations over Layers 8–9.

**Research link:** The headline targets are the tensor-valuation and flat statements of the Alpöge–Anonymous–Claude Lean development (2026, readable edition Sutherland), restated through the price systems of the OpenAI mathematics collection's tensor geometry; they feed the planned binary Gaussian model and arithmetic Gaussian geometries. Rests on the README's Conventions and Downstream consumers and on the AAC26 files read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for AAC26 (GitHub, unrefereed, read at its commit), which carries the four headlines over ℚ, and for the OpenAI collection behind price systems. Field: mathematics. No cited author matches the roadmap's author.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) Polynomial degenerations do not compose by multiplying their matrices, and their degrees do not add

   The first API bullet of 1.1 (line 47) says that restriction, integer restriction and polynomial degeneration with coefficients in K[X] are preorders, "the matrices of a composite are the products of the matrices, those of a product their Kronecker products, and degrees add". An implementer who states transitivity of degenerations in that form will state something false. For restrictions the sentence is right, and for products (⊗ and ⊠) degrees do add. For the composite of two degenerations it fails.

   One leg is enough. Let U = (1) on a one-letter alphabet, T = e₀ and S = e₀ on the alphabet {0, 1}. The column B = (X, X²) gives B·U = X·e₀ + X²·e₁, so T is a degeneration of U of degree 1 in the sense of 1.1. The matrix A = diag(X², 1) gives A·T = X²·e₀, so S is a degeneration of T of degree 2. The product is A·B = (X³, X²), and A·B·U = X³·e₀ + X²·e₁. At the letter 1 the coefficient of X² is 1, so the conditions of a degeneration of degree 3 = 2 + 1 fail; and since the letter 0 forces the degree 3, the product matrices exhibit S as a degeneration of U of no degree. The cause is general: the terms of B·U above X^f are multiplied by the low-order part of A and land below X^(e+f).

   Transitivity itself is true, by a substitution. If S is a degeneration of T of degree e by A and T one of U of degree f by B, the matrices A_v(X)·B_v(X^(e+1)) give S as a degeneration of U of degree (e + 1)·f + e: the terms of B(X^(e+1))·U beyond the leading one start at X^((e+1)(f+1)), above (e + 1)·f + e. On the example, B(X³) = (X³, X⁶) and A·B(X³)·U = X⁵·e₀ + X⁶·e₁, of degree 5 = 3·1 + 2 with leading coefficient S. The smallest change is to split the sentence: composites of restrictions have the product matrices; a degeneration composed with a restriction on either side keeps its degree and has the product matrices (this is all that step 1 of 7.3 uses); two degenerations compose by A_v(X)·B_v(X^(e+1)) to degree (e + 1)·f + e; under ⊗ and ⊠ the matrices are Kronecker products and degrees add. The example would serve as a negative-control Check. The plan's API statement for 1.1 ("… are preorders compatible with ⊗ and ⊠; degrees add") needs the same change. No other section uses the false form: 7.3 composes a degeneration with a constant projection, 8.1 takes the transitive closure of local restrictions only, and 1.2(e) and 2.3(g) use single degenerations.

**Summary.** The design needs one change before it is accepted. All eight remarks of the first round are repaired, and the passages the repairs rewrote hold on every instance I computed. The one finding is in text no repair touched: the API of 1.1 says that polynomial degenerations compose by multiplying their matrices with degrees adding, and a one-leg example shows that the product matrices need not give a degeneration at all. There are two small corrections and one format note, none blocking.

Source independence: 12 passages compared with 1 source (the definitions of 1.1, 3.1, 6.1, 6.2 and 8.1, the integral of 3.4, and the statements 3.3, 4.2, 5.3, 6.3, 8.5–8.6 and 9.5), none shared: the source is Lean code without prose, and the README states its content in sentences of its own; largest share AAC26, 36 of 36 source locators; contents compared with AAC26 (a folder tree, no table of contents): independent, since the source's folder LabelSpaceGeometry is spread over Layers 2–6 and its folder FlatEvaluations over Layers 8–9.

Research link: The headline targets are the tensor-valuation and flat statements of the Alpöge–Anonymous–Claude Lean development (2026, readable edition Sutherland), restated through the price systems of the OpenAI mathematics collection's tensor geometry; they feed the planned binary Gaussian model and arithmetic Gaussian geometries. Rests on the README's Conventions and Downstream consumers and on the AAC26 files read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for AAC26 (GitHub, unrefereed, read at its commit), which carries the four headlines over ℚ, and for the OpenAI collection behind price systems. Field: mathematics. No cited author matches the roadmap's author.

## The first round's remarks

| Remark | State | The repaired passage |
| --- | --- | --- |
| F01 (Layers 7–9 restricted to ℚ) | repaired | Conventions, "Fields": "Layers 1–5 and 7–9 hold over every field. Layer 6 is over ℚ"; Layer 7 opens "Tensors in this layer are over the field K"; 8.1 has coefficients "in K" and "in K[X]"; 9.4 and 9.5 say "every flat F over K"; the fourth headline says "For every flat over a field K" |
| C01 (the source's existence theorem takes a hypothesis) | repaired | 6.5: "derives existence through another route …, from the dyadic-cycle lower bound, a hypothesis of the theorem there, which TV/DyadicCycleApproximation/DyadicCycleLowerBound.lean proves". Checked: that file's one theorem has the bound as its type, with no hypothesis (AAC26 line 14 of DyadicCycleLowerBound.lean) |
| C02 (first Check of 1.1 needs characteristic 0) | repaired | "Over ℚ, or any field of characteristic 0, … Over 𝔽₃, by contrast, (1) is an integer restriction of (2), by the matrix (2), since 2·2 = 1 there" |
| C03 (the label in step 4 of 5.1) | repaired | "These matrices are trivial at the sites outside y(V), so the second statement of multiplexing (SpectralPointsOfPlacedTensors 1.5) bounds the sum … with the label Δ on y(V), padded to P ⊔ Z" |
| C04 (5.2 is a second outlined route) | repaired | Conventions, "Routes": "with two exceptions, both in Layer 5 and named there"; 5.2 ends "Route detail: the route is an outline, that of steps 1–2 of ArithmeticTensorPricesPartII 6.2" |
| C05 (Part II is planned) | repaired | Scope: "the planned GaussianModelsFromPlanarPricesPartII"; the same in Downstream consumers |
| N01 ("a section the package adds") | repaired | The *Needs:* line of 4.1 reads "ArithmeticTensorPrices §9.4 (a price system with the value −∞ at zero tensors is a local price …)" |
| N02 (form of the unit §9.4) | repaired | The contract entry has the title "Price systems as local prices", its place "at the end of Layer 9" and a *Needs:* line. The list lines of ArithmeticTensorPrices are for the port |

## C01 — The fourth headline does not say at which G the exponential value is taken

The Summary (line 10) speaks of "the exponential value of the pair contraction at height 1", and 7.4 defines an exponential value e_G for each G > 0. The limit exp(‖ξ − ζ‖²/2) is that of e_1, as 9.5 says; e_2 of the same tensors tends to exp(‖ξ − ζ‖²/4), by 7.4(c). Say "the exponential value e_1" in the headline.

## C02 — "Leg valuation" is not a term of the source files

The Conventions (line 28) list leg valuation among the terms that "are the source's". Tensor valuation, flat, planar tensor family, uniform dyadic sample and Liouville flat certificate occur in the source as declaration, file or folder names; "leg valuation" occurs in none of the 350 files of the project that I could search, in any spelling. The structure that 7.1 restates has a machine-made name, in the folder PadicTensorValuations (AAC26, PV/GNonnegSSup.lean, line 19 of that file). Say that leg valuation is this roadmap's name for that structure, or name the file of the source where the term stands.

## N01 — The letter K has three meanings

K is the field throughout, the set of flats of a certificate (K, F) in 6.2–6.4, and a finite leg set in the route of 4.3 ("for a finite leg set K and points p_k"). In 6.4, "the only member of K is F" stands two lines from "a geometric price over ℚ". Another letter for the set of flats and for the leg set would help.

## Supplier citations

The citations of the sections the repairs changed, and of the sampled sections, resolved again at main and at the open heads.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | SpectralPointsOfPlacedTensors 1.4, 3.4 | yes (open head) | yes | 3.4 defines a degeneration of degree h with the same coefficient condition; it states no composition law |
| 3.1 | ArithmeticTensorPrices 8.5 | yes (main) | yes | homogeneity H(T; a·x) = a·H(T; x) for a > 0 |
| 3.1 (Check) | ArithmeticTensorPrices 8.4, 9.3(b) | yes | yes | cut prices are local prices for the trivial absolute value; their price system |
| 3.4 | SpectralPointsOfPlacedTensors 8.1 | yes | yes | W(S) = c_d·∫ h_S dσ with c_d = d·κ_d/κ_(d−1), so c₂ = π |
| 3.4 | IntegralGeometryOfConvexBodies 1.4; MeanWidthAndCauchyFormulas 4.3 | yes (main) | yes | `surfaceArea_eq`, d ≥ 1, interior points; `euclideanHausdorffMeasure_frontier_eq` |
| 3.5 | ArithmeticTensorPrices 8.5, 9.3(b), 9.3(c) | yes | yes | a geometric price is a local price for the trivial absolute value at V₁; price system with Euclidean wire pseudometric and shared-bit price V₁ |
| 4.1, 4.2 | ArithmeticTensorPrices §9.4 | not yet: the planned addition | n/a | Layer 9 ends at 9.3 on main and at both open heads; no other package adds a unit there; the unit's statement is checked below |
| 4.1 | ArithmeticTensorPricesPartII 1.1 | yes (open head) | yes | nonzero T, the two identities for W leg by leg, any nonarchimedean absolute value |
| 4.2 | ArithmeticTensorPricesPartII 1.2(a) | yes | yes | real normed space, W({a, b}) = ‖a − b‖ |
| 4.3 | SpectralPointsOfPlacedTensors 8.1, 8.3 | yes | yes | the five laws on a convex C, joint convexity for every nonempty finite family of pairs |
| 5.1 step 4 | SpectralPointsOfPlacedTensors 1.5 | yes | yes | second statement: matrices agreeing outside a nonempty S give the label Δ_S(m) |
| 5.1 | SpectralPointsOfPlacedTensors 1.4; ArithmeticTensorPrices 8.1 | yes | yes | soft_w nondecreasing in w |
| 5.2, Conventions | ArithmeticTensorPricesPartII 6.1, 6.2 | yes | hypotheses yes; the CN inequality only in step 2 of its route | "Route detail: the outline is written here"; 5.2 says so |
| 5.2 | CATZeroSpaces 1.1 | yes (main) | the form | `isCATZeroSpace_tfae` |
| 6.4 | ArithmeticTensorPrices 8.5, 11.1 | yes | yes | hypothesis: for infinitely many n and each v some Z_v with H(Z_v) ≤ n(H(T) − δ); conclusion Σ n_v·a_v + arch(T) ≥ 0; a zero Z_v has price −∞ |
| 6.5 | ArithmeticTensorPricesPartII 9.2(b) | yes | yes | one geometric price over each number field with the height inequality |
| 8.5 | ArithmeticTensorPrices 8.1; LargeDeviations 6.1 | yes | yes | `log_measure_empiricalMeasure_eq` |
| Layer 9, 9.1–9.3 | EntropyProfilesAndGaussianModels 1.1, 1.2, 3.1, 4.1–4.3 | yes (open head) | yes | sections present under these numbers; that roadmap names this one as a planned user |
| §9.4 *Needs:* | ArithmeticTensorPrices 8.1–8.4, 9.3 | yes | yes | soft maxima, block families, flexible prices, width functions and local prices, the direction 9.3(b) |
| §9.4 *Needs:* | SpectralPointsOfPlacedTensors Conventions, 1.3, 4.1–4.4, 5.1 | yes | yes | spectral points additive under ⊕ (Conventions); 4.4 gives δ(S)·log₂ of a spectral point on S; 5.1 gives 0 at zero tensors and on single points |

Dependency check, output: `candidate: GaussianModelsFromPlanarPrices is not in the merge order yet; checked as if placed after EntropyProfilesAndGaussianModels (the intake inserts it when its design is accepted)`; `depcheck: 41 roadmaps, 137 edges, 0 problem(s)`. No UPWARD or CYCLE line.

The planned addition §9.4. Checked again against ArithmeticTensorPrices 8.2–8.4 as they stand: F is −∞ exactly at 0, additive, invariant under nonzero scalars and monotone under all restrictions (O_v = K for the trivial absolute value); δ is ≥ 0 and 0 on single points, so it is a width function. For a block family on S the matrices that send an index of the block of T_i to its copy in the i-th summand, and back, carry the sum to the direct sum and back, because a coordinate of the sum at a tuple mixing two blocks vanishes in every member. Additivity of the spectral point under ⊕ then gives soft_(δ(S)); zero members drop out. No roadmap states it, and no other package adds a unit to that layer. The second planned statement is 5.2 here, an own section because ArithmeticTensorPricesPartII is an open pull request; it says where it belongs.

## Adversarial table

Rows for the passages the repairs changed, the sampled sections, the sections the first round's table had no row for (1.2, 3.1, 3.5, 7.4, 8.2, 8.4, 9.2), the headlines and the finding.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 API, composition | one leg: U = (1), B = (X, X²), A = diag(X², 1); the substitution X → X³ in B | B·U = X·e₀ + X²·e₁ (degree 1); A·e₀ = X²·e₀ (degree 2); A·B·U = X³·e₀ + X²·e₁: coefficient 1 at X² < X³; A·B(X³)·U = X⁵·e₀ + X⁶·e₁, degree 5 = 3·1 + 2 | false as stated | R01 |
| 1.1 API, products | (X·S + …) ⊗ (X²·S′ + …) | leading term X³·S ⊗ S′ | degrees add under ⊗ | none |
| 1.1 Checks | (2), (1) over ℚ, 𝔽₃, 𝔽₂; W₃ | 2a = 1 has no a ∈ ℤ; 2·2 = 1 in 𝔽₃; (2) = 0 in 𝔽₂; (e₀ + X·e₁)^⊗3 − e₀^⊗3 = X·W₃ + X²(…) + X³·e₁^⊗3; slice pencil of W₃: A⁻¹B = [[0, 0], [1, 0]], nilpotent ≠ 0, so rank 3 over every field | hold | none |
| 1.2 | two legs at a, one at b, Δ_V(2); E ⊗ E against E ⊠ E; σ an inclusion | value 1 exactly at ((m, m), m), ≈ E_ab(2); E_ab(4) and E_ab(2) ⊗ E_ab(2) ≈ E_ab(4); padding by one-letter legs | hold | none |
| 3.1 | wire; cut price across {p₁ < 0}, g = 1; t = 0 | ‖a − b‖·log q; distance 1 between (−1, 0), (1, 0) and 0 between (1, 0), (3, 0), Euclidean 2 and 2; both sides 0 | hold | none |
| 3.4 | segment 0 to e₁; unit square; point; mean normalisation | (1/2)·∫ max(0, cos θ) dθ = 1; half perimeter 2; 0; 1/π = 0.318 | constant 1/2 right, c₂ = 2π/2 = π | none |
| 3.5 | wire; dilation by 2; zero tensor | ‖a − b‖·log q; doubles; 0 against −∞ of the price, the passage stated | holds from 9.3(b)–(c) and 2.2(c) | none |
| 4.2 | z = (1 − r)y + r·y′; cut valuation translated by (2, 0); T = 0 | ‖y_v − z_v‖ = r‖y_v − y′_v‖; log 2 before, 0 after (not a flat); 0 = 0 | holds for flats | none |
| 4.3 (headline) | equilateral triangle; unit square; star tree on four points; V empty | 3/2; 2; 1 + 1/√3 = 1.577 > 3/2, excluded by joint convexity; 0 = 0 | hypotheses (i)–(iii) of the five laws met with C = E | none |
| 5.1 step 4 (headline) | V empty; n = 4, k = 2; legs at one point; P = {a, b}, weights (1 − t, t) | (const); C(4, 2) = 6 ≤ 16; label on a single site ≈ ⟨1⟩, constant 0; d_G(a, ∗) = tℓ, d_G(∗, b) = (1 − t)ℓ | holds with the label on y(V) | none |
| 5.2 | Euclidean x = (0, 0), y = (2, 0), o = (1, 0), z = (0, 1); ℓ¹ square | 2 = 0.5 + 2.5 − 1; 4 > 0.5 + 0.5 − 1 = 0 | Checks right; statement is the conclusion of step 2 of the supplier's route | none |
| 5.3 (headline) | r = 0; flat; four-point pull-back | d(x, z)² ≤ d(x, z)²; Euclidean equality; class closed, stable, with insertion by 5.1 | same formula and hypotheses as the source theorem | none |
| 6.1 | S empty, c > 0; scalar 1 at S = {2}; (s, B, c) → (s′, B′, c′) | M^m·e^(cm) > 1 for m ≥ 1; b₂ = ⌈cm/log 2⌉ gives e^(cm) ≤ 2^(b₂), difference 0, F = 0 ≤ 0; s′ ≥ s, B′ ≥ B, c′ ≤ c | as in the source, quantifier "infinitely many m" | none |
| 6.3 | K = {F}; label of norm 2; labels divided by 1 + Σ‖y_v‖ | N(L, δ) = {F}; G(l) = 2G(l/2) ≤ 2F(l/2) = F(l); norms < 1 | holds; clause (v) unused | none |
| 6.4 (headline) | card S = 1, η = 1/4; truncation of b_p; y_p = 0; units | N ≤ 2·1·(1/4) = 1/2 against N ≥ 1; a truncated term alone is ≥ m(log M + N); price −∞ admitted by 11.1; a_p = −(r_p − η)/ln 2 turns Σ a_p + log₂‖T‖ ≥ 0 into Σ(r_p − η) ≤ log‖T‖; ‖T‖ ≤ M·e^(N/2) | route complete; clause with C = 1 from u ≤ F(x) ≤ s | none |
| 7.1 Check over ℚ | 2-adic entry size: (sub), (sum), (eq), (deg); (1/2) from (1) | product of maxima; ultrametric, w = 0; entries of T and 0, w_S = 0; ℤ-combinations of entries; log 2 > 0 | a leg valuation, not monotone under rational restrictions | none |
| 7.3 over K | T = (1, 1), wt = (0, 1), S = (1, 0), ws = 0; an incompatible type | Ψ(S, 0) = 0 ≤ 1; every term of P_τ·A^⊗n·(T^⊗n\|σ) has a zero factor | holds over every field | none |
| 7.4 | I₂ at a, b with constant c; no legs; G, G′ | ‖a − b‖·log 2 + c; c; exp(Φ/G) = exp(Φ/G′)^(G′/G), 0 = 0 for T = 0 | holds | none |
| 8.1 | e₀ ⊗ e₀ ≼₁ I₂ at distance 1; c_a = c_b + 1; no places | Σ_(x′) [x_a = x′_a = 0][x_b = x′_b]·I₂(x′) = [x = (0, 0)], 1 ≤ 2^(1/G); factor e^(1/G) > 1; scalars with c_a ≤ c_b | holds; definition as in the source | none |
| 8.2, 8.3 | product of trivial families over A, B; pair contraction of trivial families, s ≥ 0; A empty | one leg with alphabet A × B after grouping; s·log card A − s·log card A = 0; zero tensor, exponential value 0 | hold | none |
| 8.4 | two wires on disjoint pairs; T = 0; triangle of side 1 | 2^((‖a − b‖ + ‖c − d‖)/G); 0 = 0·e_G(b); (3/2)·log 2 | holds: type classes of T ⊠ U are juxtapositions, common n by 7.2(e) | none |
| 8.6 | wire at θ = 1/2; scaling by t = 2; t = 0; T = 0 | 2^(0.7071/G) ≤ 2^(1/G); Φ = 2·log 2, e_2 = 2 = e_1(I₂); both sides 0; 0 ≤ 0 | holds; t > 0 for e_(tG), t ≥ 0 for Φ, as in the source | none |
| 9.2 | one-step path F(Y), Y ≠ ⊤; path zero; a time e outside an admissible E | E = {1}, cost (w_j/2)·λ_j(Y); E = ∅, cost 0; s = e and t just above e give x_e = x_t | holds: the jump times lie in every admissible set and are admissible | none |
| 9.4 | four equal points; unit square; q = 0 | c + c′ − s·Σ log n_r; c + c′ + (2 − 1)·log n₁; c + c′ | holds over every field (0/1 tensors) | none |
| 9.5 (headline) | W of the trapezoid; cancellation; q = 0; ξ = ζ; e_2 | W − 1 = (a + b)/2 + w^(1/2) + ((1 + Δ²)^(1/2) − 1)/2; constants sum to −(a + b)/2·log n − w^(1/2)·log n per r; Δ²/4·log n_r → (ξ_r − ζ_r)²/2 since w² = 2/2^j; 1; 1; exp(‖ξ − ζ‖²/4) | limit right for e_1; headline omits the index | C01 |
| §9.4 addition | two points at g; one point; all members zero; a zero member | g·log₂ 2 = g = soft_g(0, 0); 0 = max; −∞ = soft(−∞, …); drops out | holds | none |

## Duplication and ownership

Tensor valuations, flats, Liouville flat certificates, leg valuations, planar tensor families and uniform dyadic samples occur in no roadmap on main and in no open roadmap pull request (searched by these words at the heads: no match). No package is under review on the board, and no other package adds a unit to ArithmeticTensorPrices. SpectralPointsOfPlacedTensors and ArithmeticTensorPricesPartII, at their heads, still list insertion of a party on a segment and the curvature of price spaces as owned by no roadmap, so 5.1 and 5.3 take a free subject; the wire laws and the tensor-free metric theorem stay with ArithmeticTensorPricesPartII and are cited. The planned continuation is named only as planned, here and in EntropyProfilesAndGaussianModelsPartII. No citation of this README is dropped by an open pull request.

Overlap check: read SpectralPointsOfPlacedTensors, ArithmeticTensorPricesPartII, ArithmeticTensorPrices, EntropyProfilesAndGaussianModelsPartII; nothing shared (price systems, labels, W: SpectralPointsOfPlacedTensors; local and geometric prices, the height inequality: ArithmeticTensorPrices; wire laws, the metric theorem, arithmetic geometric prices: ArithmeticTensorPricesPartII; all cited, none restated as a target).

Ownership against open pull requests was checked with the search over their heads.

## Verified sound

- The eight remarks of the first round: all repaired (table above).
- The fifteen sampled sections against AAC26 at their locators. 1.1: TV/LabelledTensors/LabelledTensor.lean has restriction over ℚ and over ℤ, Kronecker products, powers, equality tensors, integral tensors and the coefficient condition; it states no composition of degenerations, so R01 concerns this roadmap's own sentence. 3.1, 6.1, 6.2, 6.4: LSG/FlatAndLiouvilleCertificate.lean (flats, homogeneity for t ≥ 0, the induced topology, the approximations with "infinitely many m", the seven fields of a certificate). 3.4: the integral with the factor 1/2 in the same file, its properties in CH/ExistsFlat.lean. 3.5, 4.2, 6.3: LSG/FlatHG.lean (convexity, translation invariance, compactness, closedness, near-minimality). 4.3: LSG/VleftIdentity.lean. 5.1: LSG/ComapComapSubmoduleInlToRightData.lean (two cases, P nonempty and empty). 5.2: TVM/CommIcc.lean and TVM/Spec.lean, written for a field K. 8.1: PT/ProductSubmodules3.lean and PT/ExpMulReflTransGen.lean. 8.4: products and the label value in PT/ExpMulReflTransGen.lean, labels also in FE/SumEqSubmodule.lean. 8.6: PT/ExpMulReflTransGen.lean (log-convexity, t ≥ 0 and t > 0, translation for T ≠ 0, the mirror). 9.5: FE/TagCondition.lean (positions, constants and the limit hypotheses as in the README). Also opened: 5.3 (LSG/TensorValuationSpec.lean), 6.5 (both files), 7.1–7.3 (PV/GNonnegSSup.lean, PV/PolynomialGNonneg.lean), 9.4 (FE/SumEqSubmodule.lean). No author-flagged unverified locator exists.
- 20 rows of supplier citations resolved at main and at the open heads, 26 rows of computed instances, the dependency check.
- Organisation: the layers are named by their mathematics, no sentence says the README follows the source, and the order is forced by the dependency lines except for the places of Layer 5 (used by nothing else) and Layer 6 (needs only Layer 3).
- Headline theorems for the package stage: 4.3, 5.1 with 5.3, 6.4 with 6.5, 9.5.
- Downstream use: the Gaussian pair limit 9.5, 6 clauses: flat over K → 3.1; product family P_j(ξ) → 9.3; pair contraction at height 1, rows and columns → 8.3; exponential value e_1 → 7.4; w_j and the hypothesis log n_r(j)/2^j → e_r > 0 → Layer 9 and the statement; the limit → Mathlib `Filter.Tendsto`, by 9.4 and 3.4.
- Downstream use: existence of a Liouville flat certificate 6.5, 6 clauses: set of flats, closedness → 3.1, 3.2; homogeneity and order → 3.1; S-adic approximations → 6.1; support box and the clause → 6.2; a certificate from a price → 6.4 with ArithmeticTensorPrices 8.5, 11.1; a price with the height inequality over ℚ → ArithmeticTensorPricesPartII 9.2(b).
- Downstream use: the shared bit of a flat 4.3, 4 clauses: E-flat over K → 3.1; label Δ_V(M) → 1.1; W → Conventions and SpectralPointsOfPlacedTensors 8.1; the equality → 2.3(b), (c), 4.2 and SpectralPointsOfPlacedTensors 8.3.

## Not verifiable

- The theorems of the OpenAI library behind ArithmeticTensorPricesPartII 1.1, 6.1, 6.2 and 9.2: they are that roadmap's sources, not opened here; 4.1, 5.2, 5.3 and 6.5 are as sound as those sections.
- The AAC26 files of sections outside the sample that neither round opened (among them LSG/ConvexHullLeSum.lean, PT/UltrafilterRec.lean, TV/LabelledTensors/MulLeAdd.lean): time, not access. For those sections I rely on the first round's computed rows.
- Whether "leg valuation" stands in a file of the source outside the 350 I could search (C02).
- Elaboration: not available in this lane, and the design has no Lean file; the Lean form and the one-tactic probe belong to the package stage.

## Source issues

- none

## For the human reviewers

- Licence: the clauses of the definitions in 2.1, 6.2 and 7.1 stand in the order of the fields of the corresponding structures of AAC26 (Apache-2.0, with a NOTICE file), and 5.3 uses the same letters x, c, v, r, z as the source theorem; no identifier is reused.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f55018d1d694459258069cf06387f0f22b01b9bb", "job": "REV-DESIGN-GaussianModelsFromPlanarPrices~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
