<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37774#issuecomment-7826497431 -->
Review (claude) of fb96540

Verdict: needs_changes

**Source independence:** 14 passages compared with 1 source (the definitions of 2.1, 6.1, 6.2, 7.1, 8.1 and 9.1, and the statements 3.3, 5.1, 5.3, 6.3, 8.5, 9.3, 9.5 and the integral of 3.4), none shared: the source is Lean code without prose, and the README states its content in sentences of its own with none of its identifiers; largest share AAC26, 36 of 36 source locators; contents compared with AAC26 (a folder tree, no table of contents): independent, since the source's folder LabelSpaceGeometry is spread over Layers 2–6 and its folder FlatEvaluations over Layers 8–9.

**Research link:** The headline targets are the tensor-valuation and flat statements of the Alpöge–Anonymous–Claude Lean development (2026, readable edition Sutherland), restated through the price systems of the OpenAI mathematics collection's tensor geometry; they feed the planned binary Gaussian model and arithmetic Gaussian geometries. Rests on the README's Conventions and Downstream consumers and on the AAC26 files read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for AAC26 (GitHub, unrefereed, read at its commit), which carries the four headlines over ℚ, and for the OpenAI collection behind price systems. Field: mathematics. No cited author matches the roadmap's author.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) Layers 7–9 are restricted to ℚ because "the consumers use ℚ", but their statements hold over every field by the routes given

   A reader who has a flat over another field (the README defines E-flats over every field K in 3.1, and proves their convexity, translation invariance and shared bit over K in 4.2 and 4.3) finds leg valuations, weighted type-class values, planar tensor families and the Gaussian pair limit unavailable to them, for a reason that is one consumer's choice and not the mathematics. The Conventions say so in so many words ("Fields", line 18: "Layers 6–9 are over ℚ: certificates read integrality and p-adic congruences of rational tensors, and the consumers use ℚ"); the first half of that sentence explains Layer 6 only. The restriction is then written into the layers: "Tensors in this layer are over ℚ" (Layer 7, line 493), "a tensor T over ℚ" (7.4), "rational coefficients" and "ℚ[X]" (8.1), "tensors over ℚ" (8.2), "Throughout, F is a flat" (Layer 8, a flat without a field being over ℚ by 3.1), "for every flat F" (9.4, 9.5).

   I went through the routes of 7.1–9.5 and listed every input from earlier layers: the axioms of 2.1; 2.3(b), (c), (d), (f), (g); 3.3; 4.2; 4.3; 1.1 and 1.2. Each is stated over every field K. The other inputs are combinatorial (the multinomial expansion, LargeDeviations 6.1, the partitions of EntropyProfilesAndGaussianModels) or real analysis (3.4, the limit of 9.5). The integrality notions that Layer 7 needs are already defined over K in 1.1 (values in ℤ·1, matrices with entries in ℤ·1, coefficients in the image of ℤ[X]). So nothing in Layers 7–9 uses ℚ, and the Gaussian pair limit, a headline theorem, is stated for flats over ℚ where the README's own argument gives it for flats over K. The source states its results over ℚ, so this is not a narrowing below the source; it is a narrowing below what the roadmap proves, justified by a consumer, which the planning principles exclude.

   The smallest change: in the Conventions say that Layers 1–5 and 7–9 hold over every field and Layer 6 is over ℚ; replace "over ℚ" by "over K" in the preamble of Layer 7, in 7.1, 7.4 and 8.2, "rational coefficients" by "coefficients in K" and ℚ[X] by K[X] in 7.1, 7.3 and 8.1, and "F is a flat" / "every flat F" by "a flat over K" in Layers 8 and 9 and in the fourth headline. The Check of 7.1 (the 2-adic entry size) and all of Layer 6 stay over ℚ. Tested on the instance: with K = 𝔽₂ or ℂ the routes of 7.3, 8.5 and 9.4 read word for word, since 2.3(d), 2.3(f) and 4.3 are stated over every field.

**Summary.** The design needs one change before it is accepted: Layers 7–9 are stated over ℚ for the stated reason that the consumers use ℚ, although every statement in them follows over every field from Layers 2–4 by the routes the README itself gives. Everything else I checked holds: the fifteen sampled sections agree with the source at their locators, every supplier citation resolves and states what is used, the dependency check is clean, and no computed instance refutes a statement or a Check. There are five small corrections and two format notes, none blocking.

## C01 — The source theorem cited for 6.5 takes the dyadic-cycle lower bound as a hypothesis; it does not state existence outright

The locator of 6.5 (line 477) says that TV/LiouvilleFlats/NonemptyLiouvilleFlatCertificate.lean "states existence through another route". The theorem in that file derives the existence of a certificate from a hypothesis, the dyadic cycle lower bound (AAC26, that file, AAC26 line 17 of that file: the hypothesis is the theorem's one argument). The file does not show whether the source discharges it elsewhere. 6.5 does not rest on it, so no result is affected; the sentence should say "derives existence from the dyadic-cycle lower bound, a hypothesis of the theorem there", as the Scope paragraph already describes the route.

## C02 — The first Check of 1.1 is true over ℚ and not over the general field of its layer

Layer 1 is over an arbitrary field K, and the Check "Integer and rational restrictions differ" (line 53) argues "since 1 ∉ 2ℤ". Over 𝔽₃ the element 1/2 = 2 lies in ℤ·1, so (1) is an integer restriction of (2); over 𝔽₂ the tensor (2) is zero. Add "over ℚ" (or "in characteristic 0") to the Check.

## C03 — In step 4 of the route of 5.1 the sum constant must be the label on the sites in use, not on all of P ⊔ Z

The route writes φ′((S + T)^⊗n) ≤ (n + 1)·max(φ′(S), φ′(T))^n·φ′(Δ(2))^n (line 334) without saying on which sites Δ(2) lives. Read as the label on all of P ⊔ Z it gives the constant δ(P ⊔ Z), which is larger than the constant val(Δ_V(2); y) = (ln 2)·δ(y(V)) that axiom (sum) of 2.1 asks for, so the axiom would not follow. The right reading is available: the permutation matrices of the words are trivial at the sites outside y(V), so the second statement of SpectralPointsOfPlacedTensors 1.5 gives the label Δ on y(V). Say "φ′ of the label Δ(2) on y(V), by the second statement of SpectralPointsOfPlacedTensors 1.5".

## C04 — The Conventions name one outlined route; the route of 5.2 is an outline too

"Routes" (line 27) says every route is complete from the cited sections "with one exception, named in 5.1". The route of 5.2 repeats steps 1–2 of the route of ArithmeticTensorPricesPartII 6.2, which that roadmap itself describes as an outline whose steps are theorems of a library ("Route detail: the outline is written here; steps 1–3 are theorems of WireGeometry/Comparison.lean"), and the statement of 6.2 there does not contain the CN inequality, as 5.2 says. So 5.2 is a second outlined route. Name it beside 5.1; the closing sentence "Nothing outside Layer 5 rests on" them stays true.

## C05 — The Scope paragraph gives five subjects to a roadmap that does not exist yet without saying so

"Not in this roadmap: … : GaussianModelsFromPlanarPricesPartII" (line 902) reads as a pointer to an existing owner. That roadmap is not on main, not an open pull request and not a package on the board; "Downstream consumers" calls it "the planned continuation". Say "planned" here as well.

## N01 — "a section the package adds" is process wording

In the *Needs:* line of 4.1 (line 271) and under the contracts for ArithmeticTensorPrices (line 956) the README says "a section the package adds". A reader of the roadmap needs only "ArithmeticTensorPrices §9.4".

## N02 — The unit §9.4 for ArithmeticTensorPrices will need that roadmap's form

As written in the contracts it is one paragraph with its route and Checks inline. As a unit of ArithmeticTensorPrices Layer 9 it takes a `### 9.4` heading and a `*Needs:*` line (8.1–8.4, 9.3; SpectralPointsOfPlacedTensors 1.3, 4.1–4.4, 5.1), and that roadmap's list of what it takes from SpectralPointsOfPlacedTensors names 4.1, 4.2 and 5.1 but not 4.3 and 4.4, which the unit uses.

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions | SpectralPointsOfPlacedTensors Conventions | yes (open head) | yes | coordinate tensors, grouping order, W never "mean width" |
| 1.1 | SpectralPointsOfPlacedTensors 1.4 | yes | yes | restriction as a preorder compatible with ⊗ |
| 1.1 | SpectralPointsOfPlacedTensors 3.4 | yes | yes | degenerations of degree h over K[X] |
| 1.2 | SpectralPointsOfPlacedTensors 1.1 | yes | yes | grouping, restriction matrices as Kronecker products, functoriality |
| 1.2 | SpectralPointsOfPlacedTensors 1.2 | yes | yes | labels Δ_S(q), ≈ ⟨1⟩ for S empty |
| 1.2 | SpectralPointsOfPlacedTensors 1.3 | yes | yes | placed tensors, products, grouping along maps of sites |
| 1.2 | SpectralPointsOfPlacedTensors 3.4 | yes | yes | degeneration in the grouped form |
| 1.2 | ArithmeticTensorPrices Conventions | yes (main) | yes | "Integral restrictions" over a subring O |
| 2.2 | SpectralPointsOfPlacedTensors 1.1–1.3 | yes | yes | as in 1.2 |
| 2.2 | SpectralPointsOfPlacedTensors 4.1 | yes | yes | prices, constant on ≈-classes of nonzero tensors |
| 2.2 | SpectralPointsOfPlacedTensors 4.2 | yes | yes | scale 0 gives 0 on nonzero tensors |
| 2.2 | SpectralPointsOfPlacedTensors 4.3 | yes | yes | one-party tensors have price 0 |
| 2.2 | SpectralPointsOfPlacedTensors 4.4 | yes | yes | sum bound with the scale δ(S), m = 2 |
| 2.2 | SpectralPointsOfPlacedTensors 5.1 | yes | yes | price systems, value 0 at zero tensors, conditions (i), (ii) |
| 2.3 | SpectralPointsOfPlacedTensors 3.4 | yes | yes | spectral points monotone under degeneration, at least two parties |
| 2.3 | SpectralPointsOfPlacedTensors 4.2–4.4 | yes | yes | label law, sum bound, scale 0 |
| 2.3 | SpectralPointsOfPlacedTensors 5.1 | yes | yes | transport and tree bound in its API |
| 2.3 | SpectralPointsOfPlacedTensors 7.1 | yes | yes | intersecting submodularity |
| 2.3 | SpectralPointsOfPlacedTensors 7.2(a), (b) | yes | yes | monotonicity; copying with further legs allowed |
| 2.3 | SpectralPointsOfPlacedTensors 7.3 | yes | yes | diminishing increments of δ |
| 2.3 | SpectralPointsOfPlacedTensors 7.4 | yes | yes | 2δ({a, b, c}) ≤ perimeter |
| 3.1 | ArithmeticTensorPrices 8.5 | yes | yes | homogeneity H(T; a·x) = a·H(T; x), a > 0 |
| 3.1 (Check) | ArithmeticTensorPrices 8.4, 9.3(b) | yes | yes | cut prices; their price system |
| 3.4 | SpectralPointsOfPlacedTensors 8.1 | yes | yes | W(S) = c_d·∫ h_S dσ, c₂ = π; segments |
| 3.4 | IntegralGeometryOfConvexBodies 1.4 | yes (main) | yes | `surfaceArea_eq`, d ≥ 1, interior points |
| 3.4 | MeanWidthAndCauchyFormulas 4.3 | yes (main) | yes | `euclideanHausdorffMeasure_frontier_eq`, an alternative |
| 3.5 | ArithmeticTensorPrices 8.5 | yes | yes | geometric prices over a field K |
| 3.5 | ArithmeticTensorPrices 9.3(b), (c) | yes | yes | price system, Euclidean wire pseudometric, shared-bit price V₁ |
| 3.5 (Check) | ArithmeticTensorPricesPartII 9.2(b) | yes (open head) | yes | a geometric price over every number field |
| 4.1 | ArithmeticTensorPrices §9.4 | not yet: the planned addition | n/a | Layer 9 on main ends at 9.3 at both open heads too, so 9.4 is free; statement checked below |
| 4.1 | ArithmeticTensorPricesPartII 1.1 | yes | yes | hypotheses W({x_i, z_i}) = t·W({x_i, y_i}) etc., any width, any nonarchimedean v |
| 4.2 | ArithmeticTensorPrices §9.4 | as above | n/a | |
| 4.2 | ArithmeticTensorPricesPartII 1.2(a) | yes | yes | real normed space, W({a, b}) = ‖a − b‖ |
| 4.3 | SpectralPointsOfPlacedTensors 8.1 | yes | yes | W of finite sets |
| 4.3 | SpectralPointsOfPlacedTensors 8.3 | yes | yes | five laws on a convex C, here C = E |
| 5.1 | SpectralPointsOfPlacedTensors 1.4 | yes | yes | contraction against a vector is a restriction |
| 5.1 | SpectralPointsOfPlacedTensors 1.5 | yes | yes | multiplexing; see C03 |
| 5.1 | ArithmeticTensorPrices 8.1 | yes | yes | soft_w nondecreasing in w |
| 5.2 | ArithmeticTensorPricesPartII 6.1 | yes | yes | the two laws |
| 5.2 | ArithmeticTensorPricesPartII 6.2 | yes | hypotheses yes; conclusion only in its route | stated here as an own section for that reason; see C04 |
| 5.2 | CATZeroSpaces 1.1 | yes (main) | the midpoint form | the fraction form stands in that roadmap's routes; cited for the form only |
| 5.3 | ArithmeticTensorPricesPartII 6.1 | yes | yes | for prices on at least two parties over any field |
| 6.4 | ArithmeticTensorPrices 8.5 | yes | yes | |
| 6.4 | ArithmeticTensorPrices 11.1 | yes | yes | one n for all v ∈ s; Z_v = 0 allowed (−∞); n_p = 1 over ℚ |
| 6.5 | ArithmeticTensorPricesPartII 9.2(b) | yes | yes | height inequality at every nonzero integral tensor |
| 8.5 | ArithmeticTensorPrices 8.1 | yes | yes | |
| 8.5 | LargeDeviations 6.1 | yes (main) | yes | `log_measure_empiricalMeasure_eq`, sample size n + 1, term card(α)·log(n + 2) |
| Layer 9, 9.1 | EntropyProfilesAndGaussianModels 1.1 | yes (open head) | yes | binary alphabet, extension by zero |
| 9.1, 9.3 | EntropyProfilesAndGaussianModels 1.2 | yes | yes | π_∅ = ⊤, finer partitions are smaller |
| 9.1 | EntropyProfilesAndGaussianModels 3.1 | yes | yes | H_I in nats, of the trace on the cube |
| 9.1 | LargeDeviations 6.1 | yes | yes | at μ = p: bounds exp(−k·log(2^j + 1)) and 1 |
| 9.2 | EntropyProfilesAndGaussianModels 4.1 | yes | yes | (iii) left-constancy, (v) ⊤ for large t |
| 9.2 | EntropyProfilesAndGaussianModels 4.3 | yes | yes | supports of filtrations |
| 9.2 (Check) | EntropyProfilesAndGaussianModels 4.2 | yes | yes | F(Y): ⊥, Y on (0, 1], ⊤ |
| §9.4 | SpectralPointsOfPlacedTensors 1.3, 4.1, 4.2, 4.3, 4.4, 5.1 | yes | yes | 4.4 gives H_S = δ(S)·log₂ of a spectral point, additive under ⊕ |
| §9.4 | ArithmeticTensorPrices 8.4, 9.3(b) | yes | yes | flexible and local prices; the converse direction |

Dependency check, output: `candidate: GaussianModelsFromPlanarPrices is not in the merge order yet; checked as if placed after EntropyProfilesAndGaussianModels (the intake inserts it when its design is accepted)`; `depcheck: 41 roadmaps, 137 edges, 0 problem(s)`. No UPWARD or CYCLE line.

The planned addition §9.4. I checked that no roadmap states it: ArithmeticTensorPrices 9.3(b) is the other direction, and ArithmeticTensorPricesPartII uses price systems only through 9.3(b)–(c). It belongs to ArithmeticTensorPrices Layer 9 (laws of local prices for the trivial absolute value) and is stated at that roadmap's generality (any pseudometric space, any field). The statement holds: F is −∞ exactly at 0, additive, invariant under nonzero scalars and monotone under all restrictions (O_v = K); for a block family the ordinary sum is ≈ the direct sum of the members, since a coordinate of the sum at a tuple mixing two blocks vanishes in every member; then H_S = δ(S)·log₂ Φ with Φ additive under ⊕ gives soft_(δ(S)). Two points at distance g: g·log₂ rank, block family e₀ ⊗ e₀, e₁ ⊗ e₁: g = g·log₂(2⁰ + 2⁰). The second planned statement is 5.2 here, an own section because ArithmeticTensorPricesPartII is an open pull request; it says where it belongs.

## Adversarial table

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions, units | I₂ at distance 1, bound at temperature δ and at (ln 2)·δ | log 2 = 0.6931 = 1·log(1 + 1); (ln 2)² = 0.4805 < 0.6931 | witness right | none |
| 1.1 Checks | (2) and (1) over ℚ, 𝔽₃, 𝔽₂; W₃ from ⟨2⟩ | ℚ: 1 ∉ 2ℤ; 𝔽₃: 1/2 = 2 ∈ ℤ·1; 𝔽₂: (2) = 0; (e₀ + X·e₁)^⊗3 − e₀^⊗3 has X⁰-coefficient 0, X¹-coefficient W₃ | first Check needs ℚ | C02 |
| 2.1 definition (sampled) | log rank and log₂ rank on two points; zero function; all legs at one point; V empty | pair distances log 2/ln 2 = 1 and 1/ln 2 = 1.4427; rank of a vector 1, value 0; (sum): rank(S + T) ≤ 2·max | axioms as in the source (six fields, same hypotheses S ≠ 0, T ≠ 0, S + T ≠ 0) | none |
| 2.2 dictionary | two points at ℓ; distance 0; one point; the triangle route at (a, b, b, c) | ℓ·log rank only; zero only; value of Δ ⊠ Δ is (d(a, b) + d(b, c))·ln 2, restricts to Δ at (a, c) | holds both ways | none |
| 2.3(b), (f) | S empty; δ(y) = 0; n = 1; I₂ at distance 1 | δ(∅) = 0; all values 0; equality; log 2 = 1·log 2 attained | holds | none |
| 3.2 compactness (sampled) | wire E_ab(q) from v₀ at a; no legs; zero tensor; Hausdorff | bound 0 + ‖a − b‖·log q = value; 0; 0; evaluation map injective into a product of intervals | holds; source proves compactness, continuity, closedness | none |
| 3.3 similarities (sampled) | f = 2·id with F homogeneous; mirror of a wire; F_f without the factor 1/c | F_f = F; ‖a − b‖·log q; pair distance 2‖p − q‖, not a flat | holds; source has c > 0 and c·G = F∘f | none |
| 3.4 integral | segment, unit square, equilateral triangle, a point; mean normalisation | 1.000000, 2.000000, 1.500000, 0 (10⁻¹⁴); 0.318310 = 1/π | constant 1/2 right (c₂ = π) | none |
| 4.1 joint convexity | wire in the plane at r = 1/2; r = 0; two-point space | 0.7071·log q ≤ log q; d(y_v, z_v) = 0; only r ∈ {0, 1} possible | holds; hypotheses match the supplier's leg by leg | none |
| 4.2 (sampled) | cut valuation across {p₁ < 0}, translation by (2, 0); T = 0 | log 2 before, 0 after: not a flat, so no contradiction; both sides 0 | holds for flats; source has both statements in the plane | none |
| 4.3 shared bit (headline) | triangle, square, tetrahedron, star tree, V empty | 3/2, 2, 1.824520, 1.577350 > 3/2 (excluded by convexity), 0 = 0 | hypotheses (i)–(iii) of the five-law theorem met with C = E | none |
| 5.1 extension (sampled, headline) | Ω a point; Z empty; P empty; P = {a, b}, weights (1 − t, t); min in place of the mean; (sum) of G | pull-back, equality; val; Z empty; d_G(a, ∗) = tℓ and d_G(∗, b) = (1 − t)ℓ by ℓ ≤ tℓ + (1 − t)ℓ; ℓ ≤ 0 false; constant δ(y(V)) only with the label on y(V) | statement as in the source (two cases, P nonempty and empty); extension lemma over a field K in the source | C03 |
| 5.2 CN in a class | Euclidean x = (0, 0), y = (2, 0), o = (1, 0), z = (0, 1); ℓ¹ square | 2 = 0.5 + 2.5 − 1; 4 > 0.5 + 0.5 − 1 = 0 | Checks right; route an outline | C04 |
| 5.3 CN (sampled, headline) | flat; r = 0; cut price on three points; star metric d(i, j) = θ_i + θ_j with two midpoints of x, v | equality; d(x, z)² ≤ d(x, z)²; only r ∈ {0, 1}; a midpoint has θ = 0, so two midpoints are at distance 0, as CN forces | holds; same formula and hypotheses as the source | none |
| 6.1 definition | S empty, c > 0; scalar 1 at S = {2}; monotonicity in (s, B, c) | M^m·e^(cm) > 1; parameters (0, 0, c) with b₂ = ⌈cm/log 2⌉; all three directions right | as in the source | none |
| 6.2 definition (sampled) | ({F}, F); x without legs | (i)–(iv) hold, points closed; box sum 0 ≤ N | five clauses and quantifiers as in the source | none |
| 6.3 near-minimality (sampled) | K = {F}; label of norm 2; labels divided by 1 + Σ‖y_v‖ | N(L, δ) = {F}; G(l) = 2G(l/2) ≤ 2F(l/2) = F(l); norms < 1 | holds; clause (v) unused, as in the source | none |
| 6.4 certificate (sampled, headline) | x = 1; card S = 1, η = 1/4; truncation of b_p; y_p = 0; ‖T‖ | s = 0 = F(x); N ≤ 1/2 against N ≥ 1; one truncated term alone is ≥ m(log M + N); price −∞ admitted; ‖T‖ ≤ M·e^(N/2) from at most e^N entries | route complete; clause follows with C = 1 from u ≤ F(x) ≤ s | none |
| 6.5 existence (sampled, headline) | the two inputs | supplier gives the height inequality at every nonzero integral tensor over ℚ | holds given the supplier; source theorem is conditional | C01 |
| 7.1 leg valuations (sampled) | 2-adic entry size; (1/2) from (1); S = ∅ in (eq); zero valuation | six laws hold with w = 0; log 2 > 0; w_∅ = 0 forced; all 0 | as in the source (six fields, 0 ≤ w_S ≤ w); over ℚ only | R01 |
| 7.2, 7.3 | T = (1, 1), wt = (0, 1); ws = wt + 1 at one leg; n = 0 | Ψ = 1 against average 1/2; Ψ rises by 1; 0 = 0 | hold | none |
| 8.1 local restriction (sampled) | e₀ ⊗ e₀ from I₂; c_a = c_b + 1; no legs | Σ_(x′)[x_a = x′_a = 0][x_b = x′_b][x′_a = x′_b] = [x = (0, 0)], 1 ≤ 2^(1/G); factor e^(1/G); c_a ≤ c_b | holds; definition as in the source | R01 (field) |
| 8.3 | pair contraction of trivial families, s ≥ 0, s < 0, A empty | 0; \|s\|·log card A − s·log card A ≠ 0 (Check rightly says s ≥ 0); 0 | holds | none |
| 8.5 sum, copying, block (sampled) | I₂, G = 1, 1/2, 2; copy at midpoint and apex | 2 = 1 + 1; 4 > 2; 2 = 2; 2 > 1.4142; cost 0; (3/2 − 1)·log 2 attained | hypotheses W(y) ≤ G, 0 < G ≤ W(y\|_S) as in the source | R01 (field) |
| 8.6 (sampled) | wire at θ = 1/2; scaling by 2; t = 0 | 2^(0.7071/G) ≤ 2^(1/G); e₂ = 2 = e₁; both sides 0 | holds; source has t > 0 for e_(tG) and t ≥ 0 for Φ | none |
| 9.1 λ_j (sampled) | I = {0}, ⊥, j = 1 and 10; ⊤; j < card I | 0.6931 against 1.3863, gap ≤ 2.1972; 706.0909 against 709.7827, gap 3.69 ≤ 13.8649; 0 = 0; no sample | bound right; log(2^j + 1) ≤ j + 1; C = 2^(card I) as in the source | none |
| 9.3 | ⊥ ≤ ⊤ at j = 1, 2; q = 0 | n₀ = 2, 6; I empty | as in the source | none |
| 9.4 | four equal points; unit square | c + c′ − s·Σ log n_r; c + c′ + (2 − 1)·log n₁ | holds | none |
| 9.5 pair limit (headline) | j = 8, e₀ = 0.9, ξ = 0.7, ζ = −0.3; q = 1, n₀ = 2^(2^j); ξ = ζ; q = 0 | W = 1.318101 by perimeter and by integral, exponent 0.498920 both ways; 1.614922, 1.639659, 1.648141, 1.648685 at j = 4, 6, 10, 14 against 1.648721; 1; 1 | constants cancel; limit right | R01 (field) |
| §9.4 addition | two points at g; one point; all members zero | g = soft_g(0, 0); 0 = max; −∞ = −∞ | holds | N02 |

## Duplication and ownership

Tensor valuations, flats, Liouville flat certificates, leg valuations, weighted type-class values, planar tensor families and uniform dyadic samples occur in no roadmap on main and in no open roadmap pull request (searched by these words at the heads; the hits for "Liouville" and "uniform dyadic" are unrelated subjects). No package is under review on the board. Mathlib and Tau Ceti have none of them; `Module.Flat` and `Valuation` are other notions, as the README says. The laws of 2.3 are those of SpectralPointsOfPlacedTensors read through 2.2, each with its citation, in a second normal form that the consumers use; pull-backs and positive multiples of 2.1 correspond to 5.3(a)–(b) there and are proved from the axioms. Insertion of a party and the curvature of price spaces are listed by SpectralPointsOfPlacedTensors and ArithmeticTensorPricesPartII as owned by no roadmap, so 5.1 and 5.3 take a free subject; the wire laws and the tensor-free metric theorem stay with ArithmeticTensorPricesPartII and are cited. EntropyProfilesAndGaussianModels and its Part II name this roadmap as a planned consumer and share no statement with it. No citation of this README is dropped by an open pull request; the two open pull requests on ArithmeticTensorPrices leave 8.1, 8.4, 8.5, 9.3 and 11.1 as on main.

Overlap check: read SpectralPointsOfPlacedTensors, ArithmeticTensorPricesPartII, ArithmeticTensorPrices, EntropyProfilesAndGaussianModelsPartII; nothing shared (price systems, labels, W: SpectralPointsOfPlacedTensors; local and geometric prices, the height inequality: ArithmeticTensorPrices; wire laws, the metric theorem, arithmetic geometric prices: ArithmeticTensorPricesPartII; all cited, none restated as a target).

Ownership against open pull requests was checked with the search over their heads.

## Completeness and form

Every theorem has its hypotheses and a locator; every layer ends with its dependencies; each *Needs:* line lists what its route uses (5.1 lists 3.2 for its compactness argument, 8.5 lists LargeDeviations 6.1). The order of the layers is forced except for the place of Layer 5 (used by nothing else) and of Layer 6 (needs only Layer 3); the layers are named by their mathematics and no sentence says the README follows the source. The design has no Lean file, and this lane does not elaborate: the Lean form and the one-tactic probe belong to the package stage. Headline theorems for that stage: 4.3, 5.1, 5.3, 6.4 with 6.5, 9.5.

Source independence: 14 passages compared with 1 source (the definitions of 2.1, 6.1, 6.2, 7.1, 8.1 and 9.1, and the statements 3.3, 5.1, 5.3, 6.3, 8.5, 9.3, 9.5 and the integral of 3.4), none shared: the source is Lean code without prose, and the README states its content in sentences of its own with none of its identifiers; largest share AAC26, 36 of 36 source locators; contents compared with AAC26 (a folder tree, no table of contents): independent, since the source's folder LabelSpaceGeometry is spread over Layers 2–6 and its folder FlatEvaluations over Layers 8–9.

Research link: The headline targets are the tensor-valuation and flat statements of the Alpöge–Anonymous–Claude Lean development (2026, readable edition Sutherland), restated through the price systems of the OpenAI mathematics collection's tensor geometry; they feed the planned binary Gaussian model and arithmetic Gaussian geometries. Rests on the README's Conventions and Downstream consumers and on the AAC26 files read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for AAC26 (GitHub, unrefereed, read at its commit), which carries the four headlines over ℚ, and for the OpenAI collection behind price systems. Field: mathematics. No cited author matches the roadmap's author.

## Questions for the author

- Does the source prove the dyadic cycle lower bound somewhere, or is the existence of a certificate conditional there? I read only the file cited at 6.5, which takes it as a hypothesis. The answer changes the wording of C01, not 6.5.

## Verified sound

- The fifteen sampled sections against AAC26 at their locators: 2.1 (TV/LabelledTensors/LabelledTensor.lean, the structure of six laws, shared bit and pair distance; LSG/ComapSubmodule.lean, pull-backs and multiples by c ≥ 0), 3.2 and 3.3 (LSG/FlatHG.lean), 4.2 (LSG/FlatHG.lean), 5.1 (LSG/ComapComapSubmoduleInlToRightData.lean, with G₀ = δ(P) + 1 as in the route; LSG/SubMul.lean and TVM/Cone.lean, written over a field K and over a monoid), 5.3 (LSG/TensorValuationSpec.lean, TVM/Spec.lean, TVM/CommIcc.lean), 6.2 (LSG/FlatAndLiouvilleCertificate.lean), 6.3 (LSG/FlatHG.lean), 6.4 (the clause, same file), 6.5 (C01), 7.1 (PV/GNonnegSSup.lean, PV/PolynomialGNonneg.lean), 8.1 (PT/ProductSubmodules3.lean, PT/ExpMulReflTransGen.lean), 8.5 and 8.6 (PT/ExpMulReflTransGen.lean), 9.1 (PP/UniformDyadicSamples.lean). Also opened: 4.1 (LSG/EvalLePow.lean), 4.3 (LSG/VleftIdentity.lean), 9.3 (PP/UniformDyadicSamples.lean), 9.5 (FE/TagCondition.lean). No author-flagged unverified locator exists.
- The generality claim of 5.1: the extension lemma of the source is stated for `[Field K]` (LSG/SubMul.lean, AAC26 line 17 of that file) and the selection of a multiplicative functional for a type with a multiplication and a unit (TVM/Cone.lean, AAC26 line 15 of that file).
- Library names at the pins, 11 opened: `isCompact_univ_pi` (Mathlib/Topology/Compactness/Compact.lean), `Finset.sum_pow_eq_sum_piAntidiag` and `Nat.multinomial` (Mathlib/Data/Nat/Choose/Multinomial.lean), `InnerProductSpace.ofNorm` (Mathlib/Analysis/InnerProductSpace/OfNorm.lean), `TopologicalSpace.induced` (Mathlib/Topology/Defs/Induced.lean), the files named for `ConvexOn`, `Ultrafilter`, `Filter.Tendsto`, `EuclideanSpace`, `intervalIntegral`, `Nat.Prime`, and `TauCeti.CoordTensor` (TauCeti/LinearAlgebra/CoordTensor/Basic.lean).
- 56 supplier citations resolved (table above), 30 rows of computed instances, the dependency check.
- Downstream use: the Gaussian pair limit 9.5, 6 clauses: flat → 3.1; product family P_j(ξ) → 9.3; pair contraction at height 1, rows and columns → 8.3; exponential value e₁ → 7.4; w_j and the hypothesis log n_r(j)/2^j → e_r > 0 → Layer 9 and the statement; the limit → Mathlib `Filter.Tendsto`, by 9.4 and 3.4.
- Downstream use: existence of a Liouville flat certificate 6.5, 6 clauses: set of flats, closedness → 3.1, 3.2; homogeneity and order → 3.1; S-adic approximations → 6.1; support box and the clause → 6.2; a certificate from a price → 6.4 with ArithmeticTensorPrices 8.5, 11.1; a price with the height inequality over ℚ → ArithmeticTensorPricesPartII 9.2(b).
- Downstream use: the shared bit of a flat 4.3, 4 clauses: E-flat over K → 3.1; label Δ_V(M) → 1.1; W → Conventions and SpectralPointsOfPlacedTensors 8.1; the equality → 2.3(b), (c), 4.2 and SpectralPointsOfPlacedTensors 8.3.

## Not verifiable

- The theorems of the OpenAI library behind ArithmeticTensorPricesPartII 1.1, 6.1, 6.2 and 9.2 (joint convexity of local prices, the wire laws, the comparison step, the arithmetic geometric price): they are that roadmap's sources, not opened here; 4.1, 5.2, 5.3 and 6.5 are as sound as those sections.
- The AAC26 files of the sections outside the sample that I did not open (among them LSG/ConvexHullLeSum.lean, PT/ProductSubmodules.lean, PT/UltrafilterRec.lean, FE/ExpNonnegRangeCons.lean, CH/ExistsFlat.lean, TV/LabelledTensors/MulLeAdd.lean, PV/Pattern.lean): time, not access.
- Elaboration: not available in this lane, and the design has no Lean file.
- Whether the source discharges the dyadic cycle lower bound (the question above).

## Source issues

- none

## For the human reviewers

- Licence: the clauses of the definitions in 2.1, 6.2 and 7.1 stand in the order of the fields of the corresponding structures of AAC26 (Apache-2.0, with a NOTICE file), and 5.3 uses the same letters x, c, v, r, z as the source theorem; no identifier is reused.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "fb965403a877f65bc01e8e4a4fd1cd08a50c5fcc", "job": "REV-DESIGN-GaussianModelsFromPlanarPrices", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
