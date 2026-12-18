# DESIGN-GaussianModelsFromPlanarPrices

## What the design covers

The design is in `packages/GaussianModelsFromPlanarPrices/design/README.md`, and the same plan as data is in `design/plan.json`. It has 9 layers, 36 targets, 81 tests and 2 gaps. The plan validator (`validate_plan`) reports no problem, and `design_summary` gives "design of GaussianModelsFromPlanarPrices: 9 layers, 36 targets, 81 tests, 2 gaps (2 for suppliers)". The roadmap is not a Part II (`parent` null).

- **Layer 1, placed tensors in leg form (1.1–1.2).** Equality tensors on legs, integral tensors, integer restrictions, polynomial degenerations; how they group into the labels, restrictions and degenerations of SpectralPointsOfPlacedTensors.
- **Layer 2, tensor valuations (2.1–2.3).** The six axioms, shared bit and pair distance; the dictionary with price systems over every field; the laws in natural units, including copying.
- **Layer 3, flats (3.1–3.5).** E-flats over every field on every real inner product space; compactness; similarities and the mirror flat; W in the plane as (1/2)∫ of the support function; flats of geometric prices.
- **Layer 4, convexity and the shared bit (4.1–4.3).** Joint convexity of every tensor valuation, convexity and translation invariance of flats, and δ = W for every E-flat.
- **Layer 5, extension and curvature (5.1–5.3).** The extension theorem below convex combinations of pull-backs, the CN inequality in a wire-metric class, and the CN inequality for tensor valuations.
- **Layer 6, certificates (6.1–6.5).** S-adic approximations, Liouville flat certificates, near-minimality, the certificate of an arithmetic geometric price, existence.
- **Layer 7, leg valuations (7.1–7.4).** Leg valuations, type classes and Ψ_φ, monotonicity under restrictions and degenerations, placed weighted tensors Φ_F and e_G.
- **Layer 8, planar tensor families (8.1–8.6).** Local restriction, families and their operations, contractions, and the laws: products, labels, sum, copying, block, log-convexity, symmetries.
- **Layer 9, samples and the pair limit (9.1–9.5).** Uniform dyadic samples and λ_j, the family of a path, product families and the product decomposition of samples, the exact value of a pair contraction, the Gaussian pair limit.

### Numbering

The consumers' table (filed § → section) is in the README under "Downstream consumers", "Numbering used by the consumers", and covers every filed number the triage lists for GaussianModelsFromPlanarPricesPartII, ArithmeticGaussianGeometriesPartII and RankDimensionComparisonAndPrimeVanishingPartIII. The brief's T-numbers map the same way: T1 → 1.1–1.2; T2 → 2.1–2.3 (T2(c) → 2.1); T3 → 3.1–3.5 ((a) 3.1, (b) 3.5, (c) 3.2, (d) 3.3, (e) 3.4); T4(a) → 4.1, T4(b) → 4.2, T4(c) → 5.1, T4(d) → 5.3; T5 → 4.3; T6 → 6.1, 6.2, 6.5; T7 → 6.3; T8 → 6.4; T9 → 7.1–7.4; T10 → 8.1–8.6; T11 → 9.1–9.3; T12 → 9.4–9.5.

## Decisions beyond the triage brief

- **A complete route for T4(a), T4(b) and T5, over every field, without T4(c).** A price system with the value −∞ at zero tensors is a local price for the trivial absolute value at the width of its shared-bit price: for a block family on S the sum is ≈ the direct sum of the grouped members (restriction matrices both ways, mixed block tuples vanish), and SpectralPointsOfPlacedTensors 4.4 writes the price on S as δ(S)·log₂ of a spectral point, additive under ⊕. ArithmeticTensorPricesPartII 1.1 (joint convexity of local prices, any nonarchimedean absolute value, any width) and 1.2(a) (translation invariance) then give T4(a) and T4(b) through 2.2, and SpectralPointsOfPlacedTensors 8.3 gives T5. The triage had (a), (b), T5 and with them T10(c), (g), (h) and T12 resting on T4(c), the one statement with only the source's proof (its G10 and Risks). Now nothing outside Layer 5 rests on 5.1. The converse of ArithmeticTensorPrices 9.3(b) is stated nowhere, and ArithmeticTensorPrices is on main, so it is the supplier addition ArithmeticTensorPrices §9.4 (gap 1 below). The brief's mitigation (for a geometric-price flat, P2 1.1–1.2 directly) is subsumed.
- **G2 revisited: Layer 5 over every field.** The source's finite extension step (LSG/SubMul.lean, `variable {K …} [Field K]`, AAC26 line 17 of that extraction; TVM/Base.lean defines its metric class over `[Field K]`, line 39) is written over an arbitrary field; the exponential functional and the logarithm use 2.3(f) and multiplexing, valid over every field, and the ultralimit is field-free. So 5.1 and 5.3 are stated over every field, as G2 asked if a field-free argument were found. T4 as a whole is over every field.
- **Flats over every field (G1, G3 extended).** E-flats over K: 3.1–3.3, 3.5 (geometric prices over K, ArithmeticTensorPrices 9.3 holds over every field) and 4.2–4.3 hold over K. "Flat" without a field means over ℚ, the instance of Layers 6–9 and of the consumers.
- **Complete routes for the parts the brief rated T2 or T3.** Only step 3 of 5.1 (selecting a multiplicative functional below the lift) is the source's.
  - 7.3 (T9(d)): compatible types; an incompatible type class is annihilated by P_τ·A^⊗n, so S^⊗n|τ is a restriction or degeneration of the sum of compatible type classes; (mono)/(deg), (sum) and the power trick (S^⊗n|τ)^⊗m ≤ S^⊗(nm)|(mτ). Degenerations need no interpolation, so integer coefficients are kept.
  - 8.1 (T10(a)): grouping at places (7.4(a)) then 7.3 for the leg valuation of a flat, which is monotone under rational restrictions and degenerations (7.1).
  - 8.4(a) (product part of T10(b)): padding makes juxtaposition a Kronecker product; sup of a sum via common multiples (7.2(e)).
  - 8.5(a) (T10(d)): multinomial expansion of (Σ T_i)^⊗m by word types, the soft-maximum law at temperature W(y) ≤ G.
  - 8.5(b) (T10(f)): attach colour legs at the positions of S, then the copying inequality 2.3(d) (SpectralPointsOfPlacedTensors 7.2(b)) for each type class, alphabet C^m.
  - 8.5(c) (T10(e)): the colour-type part of T^⊗m is Σ_w π_w(U); copy the colour word to the positions outside S by (b), group, undo π_w at every leg: Ψ(U) + W(y)·log N(k) ≤ m·Ψ(T) + (W(y) − W(y|_S))·log N(k); optimise k with the type-class size (LargeDeviations 6.1).
  - 9.1 (T11(b)): the values of [ω]_Y form the type class of the class law p, for samples of size 2^j; LargeDeviations 6.1 at μ = p gives the size within (number of classes)·log(2^j + 1) of 2^j·H(p), with C = 2^(card I).
  - 9.3 (T11(c)): transitive action of the symmetric group on the 2^j positions, equivariant maps, uniform fibres.
- **Pull-backs (G9 changed).** T2(c) follows from the axioms directly (each axiom of val∘f at y is an axiom of val at f∘y); SpectralPointsOfPlacedTensors 5.3 is not needed. Similarities (3.3) are pull-back and rescaling.
- **Grouping.** The source's `push` gives every new leg the full product alphabet and leaves components unread. The design uses SpectralPointsOfPlacedTensors 1.1 grouping (fibre products), and the filed T1(b) bullet on unread components becomes 1.2(d), padding.
- **Equality tensors.** Δ_S(M) has a one-letter alphabet outside S (the source: alphabet M at every leg, unconstrained). The two are integer restrictions of each other for nonzero tensors, and the labels law reads the same.
- **5.2 is an own section.** The CN inequality for members of a class meeting the hypotheses of ArithmeticTensorPricesPartII 6.2 is the conclusion of step 2 of its route, not a stated conclusion. ArithmeticTensorPricesPartII is not on main, so the statement is planned here and says it belongs with 6.2 there (gap 2 below).
- **Layer order.** T5 follows convexity (4.3), and the extension and CN inequality form Layer 5, used by nothing else. The existence of a certificate is 6.5, after 6.4 (G5).
- **6.4 states the key inequality.** s ≥ F(x) for S-adic approximations with parameters (s, B, N), which gives the clause with C = 1 and is what the route proves.
- **The Liouville clause** names its real u (the filed v collides with the name of a leg).
- **Lean names.** No AAC26 identifier is proposed: plan names include IsTensorValuation, IsFlatOn, HasAdicApproxAt, IsLiouvilleCertificate, IsLegValuation, typeClassValue, weightedValue, PlanarFamily.

## Adversarial pass

| Statement | Instances tried, with computed values | Points checked | Outcome |
| --- | --- | --- | --- |
| 1.1 leg operations | One leg, one letter: (2) = 2·(1) integer, (1) = (1/2)·(2) rational only (1 ∉ 2ℤ); W₃ from ⟨2⟩: (e₀ + Xe₁)^⊗3 − e₀^⊗3 = X·W₃ + X²(3 terms) + X³e₁^⊗3, coefficient at X⁰ is 0; rank W₃ = 3 > 2 | Degree 0 degeneration with integer coefficients = integer restriction; S empty gives the tensor 1 | As planned |
| 1.2 grouping | Two legs at a, one at b: value 1 at ((m,m),m), ≈ E_ab(2) by maps tuple ↦ common letter and back; E ⊗ E → E_ab(4), E ⊠ E → E_ab(2) ⊗ E_ab(2) ≈ E_ab(4) | Kronecker products of ℤ·1-matrices stay in ℤ·1; degeneration polynomial unchanged by reindexing | As planned; push replaced by fibre grouping |
| 2.1 tensor valuations | log rank on two points: pair distance log 2/ln 2 = 1; log₂ rank: 1/ln 2 ≈ 1.443; zero function | val(1) = 2 val(1) ⇒ 0; 1 ≤ T needs V nonempty, (const) otherwise | Witness added |
| 2.2 dictionary | Two points distance ℓ: only ℓ·log rank (SP 5.1 Checks); I₂, ℓ = 1: log 2 ≈ 0.693; distance 0: only zero; sum constant: e₀⊗e₀, e₁⊗e₁ value 0, sum log 2 | Triangle inequality by grouping legs 2, 3 at b and the equating covector, then padding at b; (sum) at δ = 0 via SP 4.2 | Complete; over every field |
| 2.3 laws | Temperature: log 2 = 1·log 2 attained; with (ln 2)·δ: (ln 2)² ≈ 0.480 < 0.693, false; labels with legs (a,b) and (a,a,b): ℓ·log card M both | Copying through SP 7.2(b); degenerations through SP 3.4 and 4.4 (δ·log₂ F) | As planned, copying added |
| 3.1 E-flats | Cut price across {p₁ < 0}, g = 1: pair distances 1 and 0 for Euclidean 2 and 2 | t = 0 by (const) | Over every field |
| 3.2 compactness | E_ab(q): bound ‖a − b‖·log q = value; no legs: 0 | Each axiom and d = ‖·‖ closed on finitely many coordinates; Tychonoff | As planned |
| 3.3 similarities | f = 2·id, homogeneous F: F_f = F; mirror of a wire unchanged | Pull-back and 1/c scaling of 2.1 | Direct route (G9 changed) |
| 3.4 W in the plane | Segment [0, e₁]: 1.000000 numerically, mean normalisation 0.318310 (1/π); unit square 2.000000; equilateral triangle 1.500000; point 0 (to 10⁻¹⁵) | c₂ = 2κ₂/κ₁ = π; σ uniform probability | As planned (G8) |
| 3.5 geometric prices | Wire ‖a − b‖·log q; dilation by 2 doubles it | AP 9.3(b)–(c) over every field K; −∞ replaced by 0 | Over every field |
| 4.1 joint convexity | y = ((0,0),(1,0)), y′ = ((0,0),(0,1)), r = 1/2: 0.707·log q ≤ log q; r = 0 forces d(y_v, z_v) = 0 | Width δ has pair values d; P2 1.1 hypothesis leg by leg (only legs of dimension ≥ 2 needed there, ours is stronger); T = 0 trivial | New route, complete |
| 4.2 convexity, translation | Cut valuation: log 2 at (−1,0),(1,0), 0 after translation by (2,0) | P2 1.2(a) needs W({a,b}) = ‖a − b‖: true for E-flats | New route |
| 4.3 δ = W | Triangle 3/2, square 2; star tree 1 + 1/√3 ≈ 1.577 > 3/2 excluded by joint convexity; tetrahedron 1.8245 < 2 | SP 8.3 hypotheses: monotone, intersecting submodular, (i) from 4.2 on Δ_K(2), (ii) pairs, (iii) 2.3(c) | Over every field |
| 5.1 extension | Ω a point: pull-back, equality; Z empty: val; P = {a,b}, t: d_G(a,∗) = tℓ, d_G(∗,b) = (1 − t)ℓ; min instead of convex combination: ℓ ≤ 0, false | P empty forces Z empty (Σ w = 1); G₀ ≥ δ(P) makes φ subadditive; (sum) of G₀ log φ′ via multiplexing and (n + 1)·max^n·φ′(Δ(2))^n | Over every field; step 3 the source's |
| 5.2 CN in a class | Euclidean x=(0,0), y=(2,0), o=(1,0), z=(0,1): 2 = 0.5 + 2.5 − 1; ℓ¹ square, o = (1,0): 4 > 0.5 + 0.5 − 1 = 0 | Matches P2 6.1 first Check (ℓ¹ fails the crossing inequality) | Own section (gap 2) |
| 5.3 CN | Flats: Euclidean equality; ℓ¹ square is no pair distance; r = 0: d(x,z)² ≤ d(x,z)² | Class closed (transport bound, Tychonoff), pull-back, scaling, insertion from 5.1, wire laws from P2 6.1 for H_I with ≥ 2 points | Over every field |
| 6.1 S-adic approximations | S empty, c > 0: M^m·e^(cm) > 1, none; T = 1, S = {2}, b₂ = ⌈cm/log 2⌉, y₂ = 1: parameters (0, 0, c) | Monotone in (s, B, c) | As planned |
| 6.2 certificates | ({F}, F): (i)–(iv) for homogeneous F (points closed); no legs: box condition for every N ≥ 1 | Clause variable renamed u | As planned |
| 6.3 near-minimality | K = {F}: N(L, δ) = {F}; labels of norm 2: G(l) = 2G(l/2) ≤ 2F(l/2) = F(l) | Clause (v) unused (G4); compactness from 3.2 | As planned |
| 6.4 certificate from H | x = (1; ∅): F = 0, s = 0 approximations; final step with card S = 1, η = 1/4: N ≤ 1/2 < 1 | b_p truncation keeps congruences and Σ b_p log p ≥ m(log M + N); a_p = −(r_p − η)/ln 2; ‖T‖ ≤ M·e^(N/2); AP 11.1 over ℚ: n_p = 1, arch = log₂‖T‖; y_p = 0 has price −∞ | Key inequality s ≥ F(x) stated |
| 6.5 existence | — (a composition) | P2 9.2(b) at K = ℚ gives the height inequality | As planned (G5) |
| 7.1 leg valuations | 2-adic entry size: leg valuation with w = 0, (1/2) is a rational restriction of (1) with value log 2 > 0; zero valuation | (sum) ultrametric; (eq) entries 0/1; (deg) ℤ-combinations | Rational monotonicity recorded for tensor valuations |
| 7.2 Ψ | One leg, val = 0, T = (1,1), wt = (0,1): Ψ = 1, average 1/2; Ψ(I₂, 0) = log 2 | Types of T^⊗n are block counts, restriction of marginal type classes; ⊗-additivity needs (mul) | As planned, products and powers added |
| 7.3 monotonicity | ws = wt + 1 at one leg: Ψ rises by 1; T = (1,1), S = (1,0): 0 ≤ 1 | ws·τ ≤ wt·σ by summing over positions; power trick removes the log term | Complete (was source's) |
| 7.4 Φ_F, e_G | I₂: ‖a − b‖ log 2 + c, e_G = 2^(‖a−b‖/G)·e^(c/G); no legs: c | Grouping invariance both ways | As planned |
| 8.1 local restriction | e₀⊗e₀ ≼₁ I₂: 1 ≤ 2^(1/G); c_a = c_b + 1: e^(1/G) factor, fails | Places without legs: one-letter legs | Complete (was source's) |
| 8.2 families | Trivial family on a point: (1) at origin, value 0; product of trivial families ≈ trivial family over A × B | Equivalence by grouping at the origin | Definitions |
| 8.3 contractions | Trivial families, height s: s·log card A − s·log card A = 0; A empty: 0 | Distance of (0,0) and (0,s) is s | Definitions |
| 8.4 products, labels | Two wires: 2^((‖a−b‖ + ‖c−d‖)/G); triangle label (3/2) log 2 | Padding by (group) | Complete |
| 8.5 sum, copying, block | I₂, G = 1: 2 = 1 + 1; G = 1/2: 4 > 2; blocks at G = 1: 2 = 2, at G = 2: 2 > √2 ≈ 1.414; copy at midpoint free, at apex (1/2)·log 2 attained | Soft max nondecreasing in temperature; Gibbs identity Σ p_γ Ψ_γ + W·H(p) = W·log Σ exp(Ψ_γ/W) at p ∝ exp(Ψ_γ/W) | Complete (were source's) |
| 8.6 log-convexity, symmetries | Wire at θ = 1/2: 2^(0.707/G) ≤ 2^(1/G); I₂ scaled by 2: e_2 = 2 = e_1 | t = 0: positions at the origin, both sides 0 | As planned |
| 9.1 λ_j | I = {0}, ⊥: j = 1: 0.6931 vs 1.3863; j = 2: 1.7918 vs 2.7726; j = 10: 706.0909 vs 709.7827, gap 3.69 ≤ 2·log 1025 = 13.86; ⊤: 0 = 0 | Type class of the class law at size 2^j; at most 2^(card I) classes | Complete (was outlined) |
| 9.2 paths | F(Y), Y ≠ ⊤: E = {1}, c_j = (w_j/2)·λ_j(Y); zero: E = ∅; the jump at 0 is excluded | Left-constancy (EPGM 4.1 (iii)) | As planned |
| 9.3 decomposition | I = {0}, ⊥ ≤ ⊤: n_0 = 2 (j = 1), 6 (j = 2); q = 0 forces I empty | Y_0 ≤ π_I makes [·]_(Y_0) injective; uniform fibres by equivariance | Complete (was outlined) |
| 9.4 pair contraction | Four equal points: c + c′ − s Σ log n_r; unit square q = 1, s = 1: W = 2, c + c′ + log n₁ | A leg with alphabet ∏_r [n_r] groups like q legs (group) | As planned (G7) |
| 9.5 pair limit | j = 8, e₀ = 0.9, ξ = 0.7, ζ = −0.3: trapezoid W = 1.318101 by half perimeter and by the integral (1.318101); exponent 0.498920 both by the constants and by the closed form; q = 1, ξ − ζ = 1, n₀ = 2^(2^j): e_1 = 1.614922, 1.639659, 1.648141, 1.648685 at j = 4, 6, 10, 14; exp(1/2) = 1.648721 | a_r, b_r ≥ −w_j^(1/2) for large j, so the hull is the trapezoid; √w terms cancel | As planned |
| §9.4 (AP addition) | Two points at distance g: g·log₂ rank = cut price; block family e₀⊗e₀, e₁⊗e₁: g = soft_g(0, 0); one point: max | Sites of S without legs: at most one nonzero member; δ(S) = 0 or one point: max | Gap 1 |

Duplication by object:

- Mathlib and Tau Ceti at the pins have no tensor valuations, price systems, flats, leg valuations or type-class values: `roadmaps grep` finds "tensor valuation", "leg valuation", "type class value", "planar tensor famil", "Liouville flat" and "flat certificate" nowhere on main or in the open roadmap pull requests, and the pinned Tau Ceti has only `TauCeti.CoordTensor` and the asymptotic spectrum in this area.
- "uniform dyadic" hits only unrelated roadmaps (BanachSpaceTheory, K2SymbolsBrauer).
- "insertion of a party/point" hits only SpectralPointsOfPlacedTensors and ArithmeticTensorPricesPartII, both listing it as owned by no roadmap: 5.1 and 5.3 own it.
- "price system(s) are/is a local price" and "local price … price system" find nothing: the converse of ArithmeticTensorPrices 9.3(b) is stated nowhere, hence gap 1.
- Name collisions recorded in the README: `Module.Flat`, `Valuation`.

## Notions moved down

None. Every supplier is earlier in the merge order or on main.

## Proposed Part IIs

None. The continuation GaussianModelsFromPlanarPricesPartII is already filed. A continuation of SpectralPointsOfPlacedTensors on geodesic and CAT(0) extensions of price systems would cite 5.1 and 5.3 here.

## Gaps

1. `price-systems-are-local-prices`: supplier ArithmeticTensorPrices (on main), section "Layer 9: Laws of local prices", a new §9.4 at its end; needed by 4.1 and 4.2. Statement, route and Checks are written in the README under "Exact supplier contracts", "From TauCetiRoadmap.ArithmeticTensorPrices". The open pull requests that change ArithmeticTensorPrices (a pin bump and a removal of references to roadmaps not on main) keep Layers 8, 9 and 11 unchanged and add no 9.4 (checked at both heads).
2. `cn-inequality-wire-metric-classes`: supplier this roadmap, section 5.2, which says that it belongs with ArithmeticTensorPricesPartII 6.2 (Layer 6 there). ArithmeticTensorPricesPartII is an open roadmap pull request, so the brief's planned addition is a section of this roadmap.

## Suppliers and their status

The gate places this roadmap after EntropyProfilesAndGaussianModels, its last supplier in the merge order.

- **SpectralPointsOfPlacedTensors** (open roadmap pull request, merge order 497): Conventions, 1.1–1.5, 3.4, 4.1–4.4, 5.1, 7.1–7.4, 8.1, 8.3.
- **ArithmeticTensorPrices** (on main): Conventions, 8.1, 8.4, 8.5, 9.3(b)–(c), 11.1, and the addition §9.4. AP 4.1 is named for comparison in Scope.
- **ArithmeticTensorPricesPartII** (open roadmap pull request, merge order 499): 1.1, 1.2(a), 6.1, 6.2, 9.2(b). 8.1–8.2 are named for comparison.
- **EntropyProfilesAndGaussianModels** (open roadmap pull request, merge order 501): 1.1, 1.2, 3.1, 4.1, 4.2 (a Check), 4.3.
- **IntegralGeometryOfConvexBodies** 1.4, **MeanWidthAndCauchyFormulas** 4.3, **LargeDeviations** 6.1, **CATZeroSpaces** 1.1 (all on main).

`roadmaps overlaps` on SpectralPointsOfPlacedTensors, ArithmeticTensorPricesPartII and EntropyProfilesAndGaussianModels: no other open pull request changes them, no id they cite is dropped, no id only an open revision defines. On ArithmeticTensorPrices: two open pull requests change it, both merge cleanly, and neither drops a cited id. Every supplier section cited was read at the head given by `roadmaps show` (SpectralPointsOfPlacedTensors, ArithmeticTensorPricesPartII, EntropyProfilesAndGaussianModels) or on main (ArithmeticTensorPrices, IntegralGeometryOfConvexBodies, MeanWidthAndCauchyFormulas, LargeDeviations, CATZeroSpaces). The board index lists no package under review.

Sentences in suppliers that this design makes out of date, theirs to repair: SpectralPointsOfPlacedTensors, Scope ("insertion of a party on a segment … the curvature of price spaces … owned by no roadmap") and ArithmeticTensorPricesPartII, Scope ("insertion of a party on a segment for the prices and price systems … owned by no roadmap"): 5.1 and 5.3 here own them for price systems through 2.2.

## Sources

One work, AAC26 (GitHub AndrewVSutherland/alpoge-anon-claude at commit 91ea0fd, Apache-2.0, `author-page`, certified), the key of the sibling roadmaps. In `sources.toml` the locator and version note now refer to the README's sections, and `cited_for` lists the 36 design ids; the service-recorded fields are unchanged. `manifest_text_problems` returns no problem.

Files read in this job besides those the triage read, each through the service at the same commit into scratch manifests: LSG/SubMul.lean, TVM/CommProdSum.lean, TV/LabelledTensors/LogMatrixPush.lean, TVM/Base.lean, TVM/Cone.lean. P/AbcPolynomialMethod/NumberFieldAbcTriples/PosMatrixSubData.lean was also read, and is an unrelated structure of the same name.

Locators, with lines of the extractions:

- 1.1, 2.1: TV/LabelledTensors/LabelledTensor.lean, AAC26 lines 17–42 (restriction over ℚ and ℤ, Kronecker product, power, push, equality tensor, integral), 88–90 (polynomial coefficient condition), 112–128 (the six axioms), 133–136 (shared bit and pair distance); PV/GNonnegSSup.lean line 16 (integer polynomial degenerations).
- 2.3: TV/LabelledTensors/MulLeAdd.lean lines 56 (intersecting submodularity), 73 (triangle bound); LSG/ComapSubmodule.lean lines 468–488 (ultralimits of tensor valuations, transport bound inside).
- 3.1–3.4: LSG/FlatAndLiouvilleCertificate.lean lines 19–30 (flats, topology, homogeneity, the integral W); LSG/FlatHG.lean lines 44 (convexity), 54 (translation), 70–73 (continuity, compactness), 85 (similarities), 102 (homogeneous flats closed); CH/ExistsFlat.lean lines 19–78.
- 4.1, 5.1: LSG/EvalLePow.lean lines 29–33 (extension), 35–64 (joint convexity through the extension and the CN inequality); LSG/ComapComapSubmoduleInlToRightData.lean lines 45–54 (contraction bound), 56–76 (majorant set), 88–105 (finite step), 114–140 (finite subsets), 147–161 (ultralimit), 163–167 (assembly); LSG/SubMul.lean lines 19–23 (majorant data), 25–26 (the lift), 121–130 (extension lemma); TVM/Cone.lean lines 17–33 (cone and compactness), 60–62; LSG/ComapSubmodule.lean lines 495–542 (exponential functional and logarithm).
- 4.3: LSG/VleftIdentity.lean line 169.
- 5.2, 5.3: LSG/TensorValuationSpec.lean lines 19–30 (the class and the CN inequality); TVM/CommIcc.lean line 35; TVM/Spec.lean line 23.
- 6.1–6.3: LSG/FlatAndLiouvilleCertificate.lean lines 38–55; LSG/FlatHG.lean line 140 (near-minimality).
- 6.5: TV/LiouvilleFlats/NonemptyLiouvilleFlatCertificate.lean line 17; GetIntegral.lean line 81.
- 7.1–7.3: PV/GNonnegSSup.lean lines 19–49 (leg valuations, type classes, Ψ); PV/PolynomialGNonneg.lean lines 53 (Ψ(T, 0) = val), 58 (weights), 74–85 (monotonicity), 93 (products), 120 (powers), 241 (soft maximum for sums).
- 7.4, 8.1–8.6: PT/ProductSubmodules3.lean lines 19–47 (placed weighted tensors, Φ, e_G, products), 111–117 (local restriction); PT/ExpMulReflTransGen.lean lines 94 (sum bound), 109 (block bound), 121 (copying), 164 (log-convexity), 180 (homogeneity); PT/ProductSubmodules.lean lines 65–112 (products of families).
- 9.1–9.5: PP/UniformDyadicSamples.lean lines 21–56; PT/UltrafilterRec.lean line 23 (family of a path); FE/SumEqSubmodule.lean line 774 (pair contraction, read as the github.com page); FE/TagCondition.lean lines 40–52 (P_j(ξ) and the limit); FE/ExpNonnegRangeCons.lean lines 98–113.

Sources I could not read: none. No `needs-references.toml` was written.

## Ownership

- `roadmaps grep` (README text, main and the open roadmap pull requests at their heads): the searches above under "Duplication by object".
- Open pull requests whose files the brief names (the 42 of the list): searched through `roadmaps grep` and `roadmaps show`; none plans tensor valuations, flats, certificates, leg valuations, planar families, samples of partition paths, or the converse of ArithmeticTensorPrices 9.3(b).
- So the design is the single owner of what it states, and imports the rest.

## Dependency check

`tauceti-roadmap … gate --candidate packages/GaussianModelsFromPlanarPrices/design/README.md --only GaussianModelsFromPlanarPrices --order merge-order/ORDER.txt --content …`:

```
candidate: GaussianModelsFromPlanarPrices is not in the merge order yet; checked as if placed after EntropyProfilesAndGaussianModels (the intake inserts it when its design is accepted)
depcheck: 40 roadmaps, 134 edges, 0 problem(s)
```

The exit status is 0, and there is no UPWARD or CYCLE line.

The full gate on a scratch copy of the README, with a placeholder `Suggested.lean` (`import Mathlib`) and another roadmap's `metadata.toml` with the name substituted:

```
gate GaussianModelsFromPlanarPrices: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=1 metadata=0 stray-files=0 git=1 source-material=0 FAIL
  depcheck: NOT IN ORDER: GaussianModelsFromPlanarPrices (insert it after its last supplier)
  git: git status --short: fatal: not a git repository (or any of the parent directories): .git
```

Both failures come from the scratch copy and the design stage. Every style check passes.

`roadmaps resolve` on the README: one lead, "ArithmeticTensorPrices §9.4: ArithmeticTensorPrices has no 9.4 (checked main, #5447, #7134)", which is gap 1, the planned addition. No Lean name is found nowhere.

## Risks for the reviewer

- Step 3 of 5.1 (a multiplicative functional below the lift) is the source's, machine-written. Nothing outside Layer 5 uses 5.1.
- ArithmeticTensorPricesPartII 1.1 and 9.2(b) carry steps that are theorems of the OAI26 library, as that roadmap says; 4.1–4.3 and 6.5 inherit this.
- The routes of 8.5(c) and 7.3 are this design's own and should be read closely: in 8.5(c), the copy of the colour word to the legs outside S, grouping, and the unpermuting bijection (weight-preserving because weights of a word are sums over its letters); in 7.3, the annihilation of incompatible type classes for degenerations as well as restrictions.

## Untrusted text

I read the triage brief, the supplier READMEs at their heads, the AAC26 extractions and the tool outputs. None contained an instruction to run a command, change files outside the job, use a credential or change the way of working. There is nothing suspicious to quote.
