# Roadmap: Gaussian models from planar prices

**Summary.** This roadmap develops the theory of tensor valuations: real functions val(T; y) of tensors T whose legs are labelled by points y of a set, which are monotone under restriction, additive under Kronecker products, unchanged by grouping legs, zero when all labels agree, and obey a sum law whose constant is the value of a shared bit. Over every field they are exactly ln 2 times the price systems of SpectralPointsOfPlacedTensors, and every price system is a local price for the trivial absolute value in the sense of ArithmeticTensorPrices; this dictionary carries the laws of both roadmaps, in natural units, to the leg-labelled form in which Gaussian models are built from planar prices. A flat is a tensor valuation on the Euclidean plane whose pair distance is the Euclidean distance; flats form a compact space.

The headline theorems:

- *The shared bit of a flat.* If val is a tensor valuation over a field K on a real inner product space E whose pair distance is the distance of E, then a label of M letters held by a finite family y has value W(y)·log M, where W is the first intrinsic volume of the convex hull of the points; in the plane W(y) = (1/2)∫₀^(2π) max_v ⟨y_v, (cos θ, sin θ)⟩ dθ.
- *Extension and curvature.* A tensor valuation on P extends to P ⊔ Z below every convex combination of its pull-backs along maps Z → P, and its pair distance d satisfies the CN inequality d(o, z)² ≤ (1 − t)·d(x, z)² + t·d(y, z)² − t(1 − t)·d(x, y)² for all points z whenever o lies at fraction t between x and y, that is d(x, o) = t·d(x, y) and d(o, y) = (1 − t)·d(x, y).
- *Certificates.* If H is a geometric price over ℚ with the height inequality, then F = (ln 2)·H is a positively homogeneous flat and ({F}, F) is a Liouville flat certificate: a nonzero integral tensor x whose support lies in a box of log-size N ≥ 1 has no approximations at the primes of a finite set S, of congruence precision outweighing e^N per power, by integral tensors of value s < F(x) per power. Such prices exist, so a certificate exists.
- *The Gaussian pair limit.* For every flat over a field K, the exponential value e_1, the exponential of the value itself, of the pair contraction at height 1 of two product families P_j(ζ) and P_j(ξ), whose legs lie on the horizontal axis and converge to the origin as j grows, tends to exp(‖ξ − ζ‖²/2) when the alphabet sizes satisfy log n_r(j)/2^j → ρ_r > 0.

SpectralPointsOfPlacedTensors supplies placed tensors, prices, price systems, their laws and the five-law characterisation of W; ArithmeticTensorPrices supplies local and geometric prices and the height inequality; ArithmeticTensorPricesPartII supplies convexity of local prices in the placement, the wire laws and the tensor-free metric theorem, and an arithmetic geometric price over ℚ; EntropyProfilesAndGaussianModels supplies partitions, filtrations and their entropies; LargeDeviations supplies the method of types.

Below, Layers 1–2 write placed tensors in leg form and prove the dictionary; Layer 3 treats flats; Layer 4 convexity in the placement and the shared bit of a flat; Layer 5 extension and the CN inequality; Layer 6 certificates; Layers 7–8 leg valuations, weighted type-class values and planar tensor families with their laws; Layer 9 uniform dyadic samples, partition paths and the Gaussian pair limit.

## Conventions

- **Fields.** K is a field, arbitrary unless a statement says otherwise. The image of ℤ in K is written ℤ·1. Layers 1–5 and 7–9 hold over every field. Layer 6 is over ℚ: certificates read integrality and p-adic congruences of rational tensors.
- **Units.** Logarithms are natural. Tensor valuations are in nats, while the prices of SpectralPointsOfPlacedTensors, ArithmeticTensorPrices and ArithmeticTensorPricesPartII are in bits, so a tensor valuation is ln 2 times a price (2.2). The shared bit δ and the pair distance d of a tensor valuation are the shared-bit price and the wire pseudometric of that price, numbers of the same kind as distances: a label of M letters held by y costs δ(y)·log M nats, and the soft maximum of the ordinary-sum law has temperature δ(y), val(Σ_i T_i; y) ≤ δ(y)·log Σ_i exp(val(T_i; y)/δ(y)). Witness: at two points at distance 1, the identity matrix I₂ = e₀ ⊗ e₀ + e₁ ⊗ e₁ has value log 2 ≈ 0.693, and the bound with T₁ = e₀ ⊗ e₀ and T₂ = e₁ ⊗ e₁, both of value 0, is 1·log(1 + 1) = log 2, attained. With the temperature (ln 2)·δ the bound would read (ln 2)² ≈ 0.480 < 0.693, which is false.
- **Legs and alphabets.** A tensor over K on a finite set V of legs, with finite alphabets X_v (v ∈ V), is a function T : ∏_v X_v → K; for V empty it is a scalar, and an empty alphabet leaves only the zero tensor. Choosing bijections of the X_v with {0, …, card X_v − 1} makes T a coordinate tensor `TauCeti.CoordTensor` on V (SpectralPointsOfPlacedTensors, Conventions). Every statement below is unchanged by these choices up to ≈, by the convention "Grouping order" there. Tensors on V are of one format when they have the same alphabets; T ≠ 0 means that some value is nonzero.
- **Labelled tensors.** For a set P, a labelled tensor over P is a pair (T; y) of a tensor T on legs V and a placement y : V → P. It is the placed tensor of SpectralPointsOfPlacedTensors 1.3 with legs V and placement y, and T_y is its grouped tensor on the finite set y(V). Several legs may share a label.
- **Operations on tensors with legs V.** A restriction of T by matrices A_v ∈ K^(X′_v × X_v) is (A·T)(x) = Σ_z ∏_v A_v(x_v, z_v)·T(z); restriction is SpectralPointsOfPlacedTensors 1.4 with one matrix per leg. S ⊗ T is the Kronecker product on the common legs, with alphabets X′_v × X_v and value S(x′)·T(x), and T^⊗n its n-th power, with alphabets X_v^n; T^⊗0 has one-letter alphabets and value 1. For disjoint leg sets V and V′, S ⊠ T is the juxtaposition, the tensor on V ⊔ V′ with value S(x)·T(x′). For a map σ : V → V′ of leg sets, σ_*T is the grouping of SpectralPointsOfPlacedTensors 1.1: the alphabet at v′ is the product of the alphabets of the fibre, and the empty product at a leg with empty fibre.
- **Families.** A family is a map y : V → P from a finite, possibly empty, set, and y|_S is its restriction to S ⊆ V.
- **The plane and W.** ℝ² is `EuclideanSpace ℝ (Fin 2)`, ‖·‖ the Euclidean norm and e(θ) = (cos θ, sin θ). For a nonempty finite set S in a real inner product space, W(S) is the first intrinsic volume of the convex hull of S (SpectralPointsOfPlacedTensors 8.1): the length of a segment, half the perimeter of a triangle, 0 for a point. For a family y, W(y) = W(y(V)), and W of the empty family is 0. W is never called a mean width (SpectralPointsOfPlacedTensors, Conventions).
- **Values at zero tensors.** A tensor valuation, like a price system of SpectralPointsOfPlacedTensors 5.1, takes the value 0 at zero tensors. The flexible, local and geometric prices of ArithmeticTensorPrices take the value −∞ there. Each passage between the two is stated where it is used (2.2, 3.5, 4.1, 6.4).
- **Partial objects.** Suprema, integrals and limits are asserted to exist under the hypotheses stated. A formalisation may give them junk values elsewhere, and no statement depends on such values.
- **Routes.** Every route below is complete from Mathlib, Tau Ceti, the cited sections of the supplier roadmaps and earlier sections, with two exceptions, both in Layer 5 and named there. In 5.1 the finite extension step of the extension theorem, an extension lemma for monotone multiplicative functionals below a submultiplicative majorant, is outlined, and its compactness argument is the source's. The route of 5.2 repeats steps 1–2 of the route of ArithmeticTensorPricesPartII 6.2, which that roadmap writes as an outline. Nothing outside Layer 5 rests on 5.1 or 5.2.
- **Formal statements.** The headline statements are stated against the pinned Mathlib and Tau Ceti in the companion Lean file, in the namespace of this roadmap; each declaration is named at its section. As in SpectralPointsOfPlacedTensors and ArithmeticTensorPrices, a labelled tensor there has its legs grouped at their labels: a tensor on a finite set S ⊆ P is a coordinate tensor whose parties are the points of S. A tensor valuation is given by its grouped form `GroupedValuation`, its values on the tensors with one leg at each point of a finite set S, read as labelled tensors placed by the inclusion of S. The axioms of 2.1 at these labelled tensors are the fields of `GroupedValuation`, (group) being invariance under padding (`pad`). By (group) these values determine the tensor valuation, and by 2.2 every such family of values comes from one. Positions are moved by bijections of E with `moveSites`. The definitions `IsNonzero`, `label`, `pad` and `firstIntrinsicVolume` of SpectralPointsOfPlacedTensors, `softMax`, `IsIntegralRestriction`, `IsBlockFamily`, `IsFlexiblePrice`, `IsLocalPrice`, `archNorm`, `arch` and `HeightInequality` of ArithmeticTensorPrices, and `moveSites` and `IsGeometricPrice` of ArithmeticTensorPricesPartII are restated there with the same bodies. The file states 4.3, 5.3, 6.4 and 6.5. It does not state 5.1 or 9.5: the majorant of 5.1 evaluates val along maps that send distinct points to one point, and the legs of the product families of 9.5 share a position when two of the numbers ξ_r/ρ_r^(1/2) agree, so both put several legs at one point. That needs the grouping of legs of SpectralPointsOfPlacedTensors 1.1, which neither Mathlib nor Tau Ceti has. The other targets of this README are not restated there.
- **Sources.** AAC26 locates statements, with these abbreviations under its folder projects/11-abc-roth-subspace-class-groups/src/: TV = P/Framework/TensorValuations, LSG = TV/LabelSpaceGeometry, PT = P/Framework/GaussianModelRealization/PlanarTensorFamilies, FE = P/Framework/GaussianModelRealization/FlatEvaluations, PP = P/Framework/GaussianModelRealization/PartitionPaths, PV = P/Framework/FlatPrimeFunctionals/PadicTensorValuations, CH = P/Framework/FlatPrimeFunctionals/ConvexHullPerimeters and TVM = Q/WittVectorsAndTensors/TensorValuationMetrics. The terms tensor valuation, flat, planar tensor family, uniform dyadic sample and Liouville flat certificate are the source's; the last is the readable edition's name, and no attribution is meant by it. Leg valuation is this roadmap's name for the structure that PV/GNonnegSSup.lean defines. None of the source's identifiers is a name of this roadmap. The dictionary with price systems and local prices (2.2, 4.1), the statements over every field of Layers 1–5 and 7–9, and the routes through sections of the supplier roadmaps are this roadmap's; the source states its results over ℚ, in its own normal form.

## Layer 1: Placed tensors in leg form

### 1.1 Equality tensors, integral tensors, integer restrictions and polynomial degenerations

For tensors over K on a finite set V of legs, define:

- the equality tensor Δ_S(M), for S ⊆ V and a finite nonempty set M: alphabet M at the legs of S and a one-letter alphabet at the other legs, value 1 when the legs of S carry one common letter and 0 otherwise. Δ_S(2) means M = {0, 1}, and Δ_∅(M) is the tensor 1 with one-letter alphabets;
- integral tensors: tensors with values in ℤ·1;
- integer restrictions: restrictions by matrices A_v with entries in ℤ·1;
- polynomial degenerations: S, with alphabets X′_v, is a polynomial degeneration of T of degree e ≥ 0 with coefficients in K[X] if there are matrices A_v ∈ K[X]^(X′_v × X_v) such that the polynomial Σ_z ∏_v A_v(x_v, z_v)·T(z) has coefficient S(x) at X^e and 0 at X^i for every i < e, at every x. It has integer coefficients when the A_v have entries in the image of ℤ[X]. A polynomial degeneration of degree 0 with integer coefficients is an integer restriction.

Locator: AAC26, TV/LabelledTensors/LabelledTensor.lean (restriction by maps at the legs over ℚ and over ℤ, Kronecker products, powers, equality tensors, integral tensors, the coefficient condition of polynomial degenerations); PV/GNonnegSSup.lean (polynomial degenerations with integer coefficients).

*Needs:* SpectralPointsOfPlacedTensors 1.4, 3.4; Mathlib `Matrix`, `Polynomial`, `Polynomial.coeff`.

API, proved here:

- Restriction, integer restriction and polynomial degeneration with coefficients in K[X] are preorders on the tensors on V, compatible with ⊗ and ⊠. A composite of restrictions, or of integer restrictions, is the restriction by the products of the matrices. A polynomial degeneration of degree e by matrices A_v, composed on either side with a restriction by matrices B_v over K, is a polynomial degeneration of degree e by the products of the matrices. The products of the matrices of two polynomial degenerations need not give one (Checks); they compose by a substitution: if S is a polynomial degeneration of T of degree e by matrices A_v and T one of U of degree f by matrices B_v, then S is a polynomial degeneration of U of degree (e + 1)·f + e by the matrices A_v(X)·B_v(X^(e+1)), since the polynomial of B_v(X^(e+1)) and U is X^((e+1)·f) times T plus terms at X^((e+1)·(f+1)) and above. Under ⊗ the matrices are the Kronecker products leg by leg, under ⊠ the two families of matrices side by side, and in both cases degrees add.
- Δ_S(M) ⊗ Δ_S(M′) and Δ_S(M × M′) are integer restrictions of each other (relabel the letters), and Δ_S(M) is an integer restriction of Δ_(S′)(M) for nonempty S ⊆ S′ (sum the letters of the legs of S′ ∖ S against the all-ones covector).
- An integral tensor stays integral under integer restrictions and under polynomial degenerations with integer coefficients.

**Checks.**

- *Integer and rational restrictions differ.* Over ℚ, or any field of characteristic 0, with one leg and a one-letter alphabet, the tensor (2) is an integer restriction of (1), by the matrix (2), and (1) is a restriction of (2) by the matrix (1/2), but not an integer restriction, since 1 ∉ 2ℤ. Over 𝔽₃, by contrast, (1) is an integer restriction of (2), by the matrix (2), since 2·2 = 1 there.
- *A degeneration that is no restriction.* On three legs with alphabet {0, 1}, let ⟨2⟩ = e₀ ⊗ e₀ ⊗ e₀ + e₁ ⊗ e₁ ⊗ e₁ and W₃ = e₁ ⊗ e₀ ⊗ e₀ + e₀ ⊗ e₁ ⊗ e₀ + e₀ ⊗ e₀ ⊗ e₁. The matrices that send the letters 0 and 1 of ⟨2⟩ to e₀ + X·e₁ and e₀ at the second and third legs, and to e₀ + X·e₁ and −e₀ at the first, give (e₀ + X·e₁)^⊗3 − e₀^⊗3 = X·W₃ + X²·(…) + X³·e₁^⊗3. So W₃ is a polynomial degeneration of ⟨2⟩ of degree 1 with integer coefficients. It is not a restriction of ⟨2⟩: its tensor rank is 3, and restrictions of ⟨2⟩ have rank at most 2.
- *Degenerations do not compose by the products of their matrices.* With one leg, let U = (1) on a one-letter alphabet and T = S = e₀ on the alphabet {0, 1}. The column B = (X, X²) gives the polynomial X·e₀ + X²·e₁, so T is a polynomial degeneration of U of degree 1, and A = diag(X², 1) gives X²·e₀, so S is one of T of degree 2. The product A·B = (X³, X²) gives X³·e₀ + X²·e₁: the letter 0 forces the degree 3, and the coefficient e₁ ≠ 0 at X² rules it out, so the product matrices exhibit S as a polynomial degeneration of U of no degree. The substituted matrix A·B(X³) = (X⁵, X⁶) gives X⁵·e₀ + X⁶·e₁, a polynomial degeneration of degree 5 = 3·1 + 2.

### 1.2 Grouping the leg operations

Prove: let (S; y) and (T; y) be labelled tensors over P with legs V.

- (a) If S is a restriction of T by matrices A_v, then S_y is a restriction of T_y by the matrices B_p = ⊗_(v ∈ y⁻¹(p)) A_v at the sites p ∈ y(V), the Kronecker product of the matrices of the legs at p, reindexed. If S is an integer restriction of T, the B_p have entries in ℤ·1, so S_y is a ℤ·1-restriction of T_y in the sense of ArithmeticTensorPrices (Conventions, "Integral restrictions").
- (b) (S ⊗ T)_y ≈ S_y ⊗ T_y. For disjoint leg sets and placements y : V → P, y′ : V′ → P, the grouped tensor of (S ⊠ T; y ⊔ y′) is ≈ the Kronecker product of the paddings of S_y and T_(y′) to y(V) ∪ y′(V′).
- (c) For nonempty S ⊆ V and nonempty M, the grouped tensor of (Δ_S(M); y) is ≈ the label Δ_(y(S))(card M) of SpectralPointsOfPlacedTensors 1.2, padded to y(V), by matrices with entries 0 and 1. For S empty it is ≈ ⟨1⟩.
- (d) For σ : V → V′ and y′ : V′ → P, the grouped tensor of (σ_*T; y′) is ≈ T_(y′∘σ), padded to y′(V′).
- (e) If S is a polynomial degeneration of T of degree e with coefficients in K[X], then S_y is a degeneration of T_y of degree e in the sense of SpectralPointsOfPlacedTensors 3.4, by the matrices ⊗_(v ∈ y⁻¹(p)) A_v over K[X].

Locator: AAC26, TV/LabelledTensors/LabelledTensor.lean (grouping along maps of legs); PV/GNonnegSSup.lean. The statements are proved here.

*Needs:* 1.1; SpectralPointsOfPlacedTensors 1.1 (grouping, functoriality, the restriction matrices of a grouping), 1.2 (labels), 1.3 (placed tensors, products, ordinary sums, grouping along maps of sites), 3.4.

Routes: (a), (b) and (d) are the API of SpectralPointsOfPlacedTensors 1.1 and 1.3: the restriction matrix of a grouping at a site is the Kronecker product of the matrices of its fibre, the grouping of a product of placed tensors is ≈ the product of the groupings, and (τ ∘ σ)_* ≈ τ_*σ_*; a Kronecker product of matrices with entries in ℤ·1 has entries in ℤ·1. (c) At a site p ∈ y(S) the legs of S at p carry tuples (m, …, m) on the support. The matrices that send a tuple to its common letter, and a letter m to the tuple (m, …, m), restrict each tensor to the other. (e) Grouping reindexes the legs into sites and leaves the polynomial Σ_z ∏_v A_v(x_v, z_v)·T(z) unchanged at every index, so the coefficient conditions pass to the grouped tensors.

**Checks.**

- Two legs at a and one at b, with S = V and M = {0, 1}: the grouped tensor has alphabets {0, 1}² at a and {0, 1} at b and value 1 exactly at ((m, m), m). It is ≈ the wire E_ab(2), as (c) says.
- *Kronecker product and juxtaposition.* For two legs u, v at a ≠ b and E = Δ_({u, v})(2), the Kronecker product E ⊗ E on the legs u, v groups to E_ab(4), while E ⊠ E has four legs, two at each site, and groups to E_ab(2) ⊗ E_ab(2). Both are ≈ E_ab(4), as (b) says.
- *Degenerate.* For σ the inclusion of V into V′, (d) is padding: the legs of V′ ∖ V have one-letter alphabets.

### Examples

Equality tensors on legs and their groupings into labels and wires; the scalar 2 as an integer restriction of 1; the tensor W₃ as a polynomial degeneration of ⟨2⟩; two polynomial degenerations whose product matrices give none.

### Dependencies

1.1 uses SpectralPointsOfPlacedTensors 1.4 and 3.4 and Mathlib's matrices and polynomials. 1.2 uses 1.1 and SpectralPointsOfPlacedTensors 1.1–1.3 and 3.4.

## Layer 2: Tensor valuations

### 2.1 Tensor valuations, the shared bit and the pair distance

Define: a tensor valuation on a set P over K is a real function val on the labelled tensors over P, over all finite leg sets and all finite alphabets, such that for tensors on a common leg set V and placements y : V → P:

- (zero) val(0; y) = 0;
- (const) val(T; y) = 0 when all labels are equal, in particular when V is empty;
- (mono) val(S; y) ≤ val(T; y) if S ≠ 0 is a restriction of T;
- (mul) val(S ⊗ T; y) = val(S; y) + val(T; y) for S, T ≠ 0;
- (group) val(σ_*T; y′) = val(T; y′ ∘ σ) for σ : V → V′, y′ : V′ → P and T ≠ 0;
- (sum) val(S + T; y) ≤ max(val(S; y), val(T; y)) + val(Δ_V(2); y) for S, T of one format with S, T and S + T nonzero.

Its shared bit is δ(y) = val(Δ_V(2); y)/ln 2, and its pair distance d(p, q) is the shared bit of the two-leg family (p, q). For f : Q → P, the pull-back val_f(T; y) = val(T; f ∘ y) is a tensor valuation on Q, and for c ≥ 0 so is c·val. Lean: `GroupedValuation`, the grouped form (Conventions, "Formal statements"), with the shared bit `GroupedValuation.sharedBit` of a finite set and the pair distance `GroupedValuation.pairDist`.

Locator: AAC26, TV/LabelledTensors/LabelledTensor.lean (the axioms over ℚ, the shared bit and the pair distance); LSG/ComapSubmodule.lean (pull-backs and nonnegative multiples).

*Needs:* 1.1.

API, proved here:

- val(1; y) = 0 for the tensor 1 with one-letter alphabets, val ≥ 0, and val(c·T; y) = val(T; y) for c ≠ 0. Route: 1 ≈ 1 ⊗ 1, so (mul) gives val(1; y) = 2·val(1; y). A nonzero T restricts to 1 through coordinate covectors at a nonzero value, rescaled at one leg, and for V empty (const) applies.
- The pull-back val_f has pair distance d(f(·), f(·)), and c·val has pair distance c·d: every axiom of val_f at y is an axiom of val at f ∘ y, and every axiom is positively homogeneous in val.

**Checks.**

- *Unit witness.* On two points a ≠ b, the function equal to log rank(T_y) on nonzero tensors, with rank the rank of the matrix between the legs at a and at b, is a tensor valuation with pair distance 1 (2.2). The same price read in bits, log₂ rank(T_y), is the tensor valuation 1/ln 2 times it, of pair distance 1/ln 2 ≈ 1.443, not 1.
- *Degenerate.* The zero function is a tensor valuation on every set, with pair distance 0.

### 2.2 The dictionary with price systems

Prove: let val be a tensor valuation on P over K with shared bit δ and pair distance d.

- (a) d is a pseudometric on P, and δ(y) depends only on the set y(V).
- (b) For finite S ⊆ P with at least two points, let H_S(T) = val(T; ι_S)/ln 2 for tensors T on S, one leg at each point, with ι_S the inclusion, and let H_S be zero on single points. Then (H_S) is a price system on (P, d) over K (SpectralPointsOfPlacedTensors 5.1), and its shared-bit price is δ.
- (c) Conversely, for a price system H on a pseudometric space (P, d) over K, val(T; y) = (ln 2)·H(T; y), the price of the placed tensor (T, y), is a tensor valuation with pair distance d.
- (d) The two constructions are mutually inverse.

Locator: the axioms are AAC26, TV/LabelledTensors/LabelledTensor.lean; price systems are not in the source, and the dictionary is proved here.

*Needs:* 1.2, 2.1; SpectralPointsOfPlacedTensors 1.1–1.3 (grouping, labels, placed tensors), 4.1 (prices, invariance on ≈-classes of nonzero tensors), 4.2 (a price of scale 0 vanishes), 4.3 (one-site tensors have price 0), 4.4 (subset normalisation and ordinary sums), 5.1 (price systems).

Routes:

1. *(a)* d(p, p) = 0 by (const), and d is symmetric by (group) along the exchange of the two legs. For the triangle inequality, place Δ_({1,2})(2) ⊠ Δ_({3,4})(2) at (a, b, b, c), group the legs 2 and 3 into one leg at b, and restrict it by the covector that equates its two letters; padding by the remaining one-letter leg gives the two-leg Δ(2) at (a, c). (mono), (group) and (mul) give d(a, c) ≤ d(a, b) + d(b, c). Grouping Δ_V(2) along y : V → y(V) gives a tensor ≈ Δ_(y(V))(2) placed by the inclusion (1.2(c)), so δ(y) depends only on y(V).
2. *(b)* On tensors on S with one leg at each point, restriction is restriction with one matrix per party, so H_S is monotone by (mono) and additive by (mul). (sum) gives the sum constant δ(S) ≥ 0, so H_S is a price (SpectralPointsOfPlacedTensors 4.1), and it vanishes at zero tensors by (zero). Padding from S to S′ is grouping along the inclusion, so (group) gives condition (i) of a price system, and H_({a,b})(E_ab(2)) = d(a, b) is condition (ii). The shared-bit price H_S(Δ_S(2)) is δ(ι_S).
3. *(c)* (mono), (mul) and (group) hold because H(T; y) depends only on the grouped tensor T_y up to ≈ and padding (SpectralPointsOfPlacedTensors 4.1, 5.1) and 1.2(a), (b), (d) apply. (sum) is SpectralPointsOfPlacedTensors 4.4 on the set y(V) with two terms when δ(y(V)) > 0, and 0 ≤ 0 otherwise, since a price of scale 0 vanishes on nonzero tensors (4.2 there); the grouped tensor of S + T is S_y + T_y (1.3 there). (const) is the vanishing of prices of one-site tensors (4.3 there), and (zero) the normalisation of price systems at zero tensors.
4. *(d)* Starting from val, the tensor valuation of (c) is (ln 2)·H(T; y) = val(T_y; ι_(y(V))) = val(T; y), by (group) along y : V → y(V). Starting from H, the price system of (b) is val(T; ι_S)/ln 2 = H(T; ι_S) = H_S(T).

Differences of normal form: tensor valuations vanish at zero tensors, as price systems do, while the prices of ArithmeticTensorPrices take the value −∞ there; and the sum constant of a tensor valuation is the shared bit of the labels in use.

**Checks.**

- *Two points.* On {a, b} at distance ℓ > 0 the only price system is ℓ·log₂ rank (SpectralPointsOfPlacedTensors 5.1, Checks), so the only tensor valuation with pair distance ℓ is val(T; y) = ℓ·log rank(T_y) for T ≠ 0. For the identity matrix I₂ at a and b and ℓ = 1 it is log 2 ≈ 0.693.
- *Degenerate.* On a one-point set, and on two points at distance 0, the only tensor valuation is zero.
- *A sum constant that is too small.* On two points at distance 1, log rank satisfies (sum) with the constant log 2 = val(Δ(2)) and no smaller one: e₀ ⊗ e₀ and e₁ ⊗ e₁ have value 0 and their sum I₂ has value log 2.

### 2.3 Laws in natural units

Prove: for a tensor valuation val on P over K with shared bit δ and pair distance d:

- (a) val(T^⊗n; y) = n·val(T; y), and val ≥ 0.
- (b) *Labels.* val(T ⊗ Δ_S(M); y) = val(T; y) + δ(y|_S)·log card M for T ≠ 0, S ⊆ V and M finite and nonempty; in particular val(Δ_V(M); y) = δ(y)·log card M. δ is 0 on the empty set and on single points.
- (c) *The shared bit.* As a function of finite subsets of P, δ is monotone and intersecting submodular (SpectralPointsOfPlacedTensors 7.1), diam(S) ≤ δ(S) ≤ the length of every finite tree in P whose vertex set contains S, and 2·δ({a, b, c}) ≤ d(a, b) + d(b, c) + d(c, a).
- (d) *Copying.* Let I ⊆ P be finite and nonempty, z ∈ P ∖ I, and (T; y) nonzero with, among its legs, one marked leg of alphabet M at each point of I, its values vanishing unless the marked legs carry one letter; let (T′; y′) add a leg at z carrying a copy of that letter. Then val(T′; y′) ≤ val(T; y) + (δ(I ∪ {z}) − δ(I))·log card M.
- (e) *Transport.* abs(val(T; y) − val(T; y′)) ≤ Σ_v d(y_v, y′_v)·log card X_v for T ≠ 0.
- (f) *Ordinary sums.* For nonzero T_1, …, T_n of one format with Σ_i T_i ≠ 0: if δ(y) > 0, then val(Σ_i T_i; y) ≤ δ(y)·log Σ_i exp(val(T_i; y)/δ(y)) ≤ max_i val(T_i; y) + δ(y)·log n; if δ(y) = 0, val vanishes on all nonzero tensors placed by y.
- (g) *Degenerations.* val(S; y) ≤ val(T; y) if S ≠ 0 is a polynomial degeneration of T with coefficients in K[X], in particular with integer coefficients.

Locator: AAC26, TV/LabelledTensors/MulLeAdd.lean (the label law, intersecting submodularity and the triangle bound for the shared bit), LSG/ComapSubmodule.lean (nonnegativity and transport), PV/PolynomialGNonneg.lean (degenerations). The passage through price systems is this roadmap's.

*Needs:* 1.2, 2.1, 2.2; SpectralPointsOfPlacedTensors 3.4 (spectral points are monotone under degeneration), 4.2–4.4, 5.1 (the laws of a price system, transport and the tree bound), 7.2(a), 7.2(b) (copying), 7.3, 7.4.

Routes: (a) is (mul) and the API of 2.1. The rest reads the laws of price systems through 2.2, with log₂ turned into log by the factor ln 2: (b) is SpectralPointsOfPlacedTensors 4.3 through 1.2(c); (c) is 7.2(a), 7.3, the tree bound of 5.1 and 7.4 there; (d) is 7.2(b) there through 1.2(a), (c); (e) is the transport law of 5.1 there; (f) is 4.4 there on the set y(V), and 4.2 there when δ(y) = 0; (g) is 3.4 there through 1.2(e), since a price on a finite set is a nonnegative multiple of log₂ of a spectral point (4.4 there).

**Checks.**

- *Temperature.* The witness of the Conventions: for I₂ at two points at distance 1, (f) is attained, log 2 = 1·log(e⁰ + e⁰).
- *Labels.* At two points a, b at distance ℓ, Δ_V(M) with one leg at a and one at b has value ℓ·log card M, and so has Δ_V(M) with two legs at a and one at b: δ depends only on the set of labels. With M = {0, 1} and ℓ = 1 the value is log 2 ≈ 0.693.
- *Copying for free.* If z lies on a segment between two points a, b of I, that is d(a, z) + d(z, b) = d(a, b), then δ(I ∪ {z}) = δ(I) by (c), and copying costs nothing. The triangle bound gives 2·δ({a, b, z}) ≤ 2·d(a, b), the bounds by the diameter and by a tree give δ({a, b}) = d(a, b), and intersecting submodularity at I and {a, b, z}, whose intersection {a, b} is nonempty, gives δ(I ∪ {z}) + δ({a, b}) ≤ δ(I) + δ({a, b, z}) ≤ δ(I) + d(a, b); monotonicity gives the reverse inequality.
- *Degenerate.* With n = 1, (f) is val(T_1; y) ≤ val(T_1; y).

### Examples

Matrices on two points; the zero valuation; tensor valuations of finite models of spectral points (SpectralPointsOfPlacedTensors 5.2); labels at the vertices of a triangle.

### Dependencies

2.1 uses 1.1. 2.2 uses 1.2, 2.1 and SpectralPointsOfPlacedTensors 1.1–1.3, 4.1–4.4 and 5.1. 2.3 uses 1.2, 2.1, 2.2 and SpectralPointsOfPlacedTensors 3.4, 4.2–4.4, 5.1 and 7.2–7.4.

## Layer 3: Flats

### 3.1 Flats

Define, for a real inner product space E: an E-flat over K is a tensor valuation over K on E whose pair distance is d(p, q) = ‖p − q‖. A flat over K is an ℝ²-flat over K, and a flat, without a field named, is a flat over ℚ. An E-flat F is positively homogeneous if F(T; t·y) = t·F(T; y) for all t ≥ 0, where t·y is the family of the t·y_v. For E-flats, G ≤ F means G(T; y) ≤ F(T; y) for every labelled tensor, and E-flats carry the topology of pointwise convergence, the coarsest in which every evaluation F ↦ F(T; y) is continuous. Prove:

- (a) By 2.2, the E-flats over K are ln 2 times the price systems over K on E with the distance of E, extended by 0 at zero tensors. Positive homogeneity for t > 0 is the homogeneity under dilations of ArithmeticTensorPrices 8.5, and for t = 0 it is (const).
- (b) Every E-flat gives a wire E_ab(q) at the points a, b the value ‖a − b‖·log q (2.3(b)).

Lean: `GroupedValuation.IsFlat`, and `GroupedValuation.IsHomogeneous` for positive homogeneity at t > 0, the dilation of the positions being `moveSites` along the scaling of E by t.

Locator: AAC26, LSG/FlatAndLiouvilleCertificate.lean (flats in the plane, positive homogeneity, the topology); LSG/FlatHG.lean.

*Needs:* 2.2, 2.3(b); ArithmeticTensorPrices 8.5; Mathlib `EuclideanSpace`, `InnerProductSpace`, `TopologicalSpace.induced`.

**Checks.**

- *Not a flat.* The cut price of ArithmeticTensorPrices 8.4 on ℝ² across the half-plane {p : p₁ < 0}, at g = 1, gives through ArithmeticTensorPrices 9.3(b) and 2.2(c) a tensor valuation whose pair distance is 1 between (−1, 0) and (1, 0) and 0 between (1, 0) and (3, 0), whose Euclidean distances are both 2. It is not a flat.
- *Homogeneity at t = 0.* t = 0 places every leg at the origin, and both sides vanish by (const).

### 3.2 Compactness

Prove: the space of E-flats over K is compact and Hausdorff, every evaluation is continuous, and the positively homogeneous E-flats form a closed subset. Every E-flat satisfies 0 ≤ F(T; y) ≤ Σ_v ‖y_v − y_(v₀)‖·log card X_v for a nonzero T and any leg v₀.

Locator: AAC26, LSG/FlatHG.lean (continuity of evaluations, compactness, closedness of the homogeneous flats).

*Needs:* 2.1, 2.3(a), 2.3(e); Mathlib `isCompact_univ_pi`, `IsClosed`, `T2Space`.

Route: transport (2.3(e)) from the placement with every leg at y_(v₀), where the value is 0 by (const), gives the bound, which does not depend on F. The axioms of 2.1, the condition d(p, q) = ‖p − q‖ and homogeneity at each t are conditions of equality or inequality on finitely many values, so they define a closed subset of the product of the intervals [0, bound], which is compact by Tychonoff's theorem (`isCompact_univ_pi`) and Hausdorff as a product of Hausdorff spaces.

**Checks.**

- The bound is attained by wires: F(E_ab(q); (a, b)) = ‖a − b‖·log q, and the bound from v₀ at a is ‖a − b‖·log q.
- *Degenerate.* A labelled tensor with no legs has bound 0 and value 0.

### 3.3 Similarities and the mirror flat

Prove: let F be an E-flat over K and f : E → E with ‖f(p) − f(q)‖ = c·‖p − q‖ for some c > 0. Then F_f(T; y) = F(T; f ∘ y)/c is an E-flat over K, and it is positively homogeneous if F is and f is linear. In particular the mirror flat F′(T; y) = F(T; ȳ), with ȳ_v the reflection of y_v in the first coordinate axis of ℝ², is a flat over K, positively homogeneous when F is.

Locator: AAC26, LSG/FlatHG.lean (flats pulled back along similarities); PT/ExpMulReflTransGen.lean (the mirror flat).

*Needs:* 2.1, 3.1.

Route: F_f is the pull-back along f (2.1), of pair distance c·‖p − q‖, multiplied by 1/c (2.1). A linear f satisfies f(t·p) = t·f(p).

**Checks.**

- For f = 2·id and F positively homogeneous, F_f = F.
- The mirror flat gives a wire the same value, since reflection preserves distances.

### 3.4 The first intrinsic volume in the plane

Prove: for a nonempty finite family y in ℝ², W(y) = (1/2)·∫₀^(2π) max_v ⟨y_v, e(θ)⟩ dθ. It is half the perimeter of the convex hull when the hull has interior, the length of the hull when the hull is a segment, and 0 when it is a point.

Locator: AAC26, LSG/FlatAndLiouvilleCertificate.lean (the integral) and CH/ExistsFlat.lean (its first properties).

*Needs:* SpectralPointsOfPlacedTensors 8.1 (the integral formula, segments); IntegralGeometryOfConvexBodies 1.4 (`surfaceArea_eq`: in dimension 2, twice V₁ is the length of the boundary); MeanWidthAndCauchyFormulas 4.3 (Cauchy's formula, an alternative for the perimeter); Mathlib `intervalIntegral`.

Route: SpectralPointsOfPlacedTensors 8.1 gives W(S) = c₂·∫ h_S dσ in dimension 2, with σ the uniform probability measure on the circle and c₂ = 2κ₂/κ₁ = 2π/2 = π; so W(S) = π·(1/(2π))·∫₀^(2π) h_S(e(θ)) dθ. For a hull with interior, 2·V₁ is the length of its boundary (IntegralGeometryOfConvexBodies 1.4, or Cauchy's formula, MeanWidthAndCauchyFormulas 4.3). A segment has W equal to its length (SpectralPointsOfPlacedTensors 8.1), and for a point p the mean of ⟨p, e(θ)⟩ over a period is 0.

**Checks.**

- The segment from 0 to e₁ = (1, 0): (1/2)·∫ max(0, cos θ) dθ = (1/2)·2 = 1, its length. The variant normalised as the mean (1/(2π))·∫ max_v ⟨y_v, e(θ)⟩ dθ gives 1/π ≈ 0.318 there, which is not the length.
- The unit square: half its perimeter, 2.
- The equilateral triangle of side 1: 3/2.

### 3.5 Flats from geometric prices

Prove: let H be a geometric price over K (ArithmeticTensorPrices 8.5). Put F(T; y) = (ln 2)·H(T; y) for T ≠ 0 and F = 0 at zero tensors. Then F is a positively homogeneous flat over K with δ(y) = W(y) for every family y.

Locator: AAC26, LSG/FlatHG.lean and LSG/FlatAndLiouvilleCertificate.lean (homogeneous flats); geometric prices are not in the source, and the statement is proved here.

*Needs:* 2.2(c), 3.1; ArithmeticTensorPrices 8.5, 9.3(b), 9.3(c).

Route: by ArithmeticTensorPrices 9.3(b)–(c), H with the value 0 at zero tensors is a price system on ℝ² over K whose wire pseudometric is the Euclidean distance and whose shared-bit price is V₁ = W. 2.2(c) makes F a tensor valuation, a flat by the wire pseudometric, with shared bit W. Homogeneity for t > 0 is that of ArithmeticTensorPrices 8.5, and for t = 0 it is (const).

**Checks.**

- F(E_ab(q); (a, b)) = ‖a − b‖·log q, and dilating by 2 doubles it.
- The hypothesis is satisfiable over ℚ: ArithmeticTensorPricesPartII 9.2(b) gives a geometric price over every number field (6.5).

### Examples

Flats from geometric prices; the mirror flat; the unit square and the equilateral triangle in the plane; a cut price, which is not a flat.

### Dependencies

3.1 uses 2.2, 2.3 and ArithmeticTensorPrices 8.5. 3.2 uses 2.1, 2.3 and Mathlib's Tychonoff theorem. 3.3 uses 2.1 and 3.1. 3.4 uses SpectralPointsOfPlacedTensors 8.1, IntegralGeometryOfConvexBodies 1.4 and MeanWidthAndCauchyFormulas 4.3. 3.5 uses 2.2, 3.1 and ArithmeticTensorPrices 8.5 and 9.3.

## Layer 4: Convexity in the placement and the shared bit of a flat

### 4.1 Joint convexity

Prove: let val be a tensor valuation on P over K with pair distance d, T a tensor on legs V, r ∈ [0, 1] and y, y′, z : V → P with d(y_v, z_v) = r·d(y_v, y′_v) and d(z_v, y′_v) = (1 − r)·d(y_v, y′_v) at every leg v. Then val(T; z) ≤ (1 − r)·val(T; y) + r·val(T; y′).

Locator: AAC26, LSG/EvalLePow.lean (the statement over ℚ). The source proves it through the extension theorem of 5.1 and the CN inequality of 5.3; the route here is this roadmap's and needs neither.

*Needs:* 2.2(b); ArithmeticTensorPrices §9.4 (a price system with the value −∞ at zero tensors is a local price for the trivial absolute value at its shared-bit price); ArithmeticTensorPricesPartII 1.1 (joint convexity of local prices).

Route: for T = 0 both sides vanish. By 2.2(b), H = val/ln 2 is a price system on (P, d) over K with shared-bit price δ. By ArithmeticTensorPrices §9.4, H with the value −∞ at zero tensors is a local price for the trivial absolute value of K at the width function δ, whose pair values are δ({a, b}) = d(a, b). ArithmeticTensorPricesPartII 1.1, at t = r, is then the statement, multiplied by ln 2.

**Checks.**

- *A wire in the plane.* For a flat, y = ((0, 0), (1, 0)), y′ = ((0, 0), (0, 1)), r = 1/2 and z = ((0, 0), (1/2, 1/2)): the inequality reads (√2/2)·log q ≈ 0.707·log q ≤ log q.
- *Degenerate.* For r = 0 the hypothesis forces d(y_v, z_v) = 0, and both sides are val(T; y) by transport (2.3(e)).

### 4.2 Convexity and translation invariance of flats

Prove: for an E-flat F over K and every tensor T on legs V, the function y ↦ F(T; y) is convex on E^V (Mathlib `ConvexOn`), and F(T; y + c) = F(T; y) for every c ∈ E, where y + c is the translated family.

Locator: AAC26, LSG/FlatHG.lean (convexity and translation invariance of flats in the plane).

*Needs:* 2.2(b), 3.1, 4.1; ArithmeticTensorPrices §9.4; ArithmeticTensorPricesPartII 1.2(a).

Route: for z = (1 − r)·y + r·y′, ‖y_v − z_v‖ = r·‖y_v − y′_v‖ and ‖z_v − y′_v‖ = (1 − r)·‖y_v − y′_v‖, so 4.1 gives convexity. Translation invariance is ArithmeticTensorPricesPartII 1.2(a) for the local price of ArithmeticTensorPrices §9.4 at the width δ, whose pair values are the norm distance.

**Checks.**

- *The norm hypothesis is needed.* The cut tensor valuation of the first Check of 3.1 gives the wire at (−1, 0) and (1, 0) the value log 2, and its translate by (2, 0) the value 0: translation invariance fails for a tensor valuation on ℝ² that is not a flat.
- For the label Δ_V(2) at a family y, translation invariance is that of W (4.3).

### 4.3 The shared bit of a flat

Prove: for every E-flat F over K, every finite family y : V → E and every finite nonempty M, F(Δ_V(M); y) = W(y)·log card M. Equivalently, the shared bit of F is δ(y) = W(y). In the plane W is the integral of 3.4. Lean: `GroupedValuation.value_label_eq_firstIntrinsicVolume_mul_log`, for the label Δ_S(q) on a finite set S ⊆ E and q ≥ 1; by 1.2(c) and (group) this is the statement for every family y with y(V) = S.

Locator: AAC26, LSG/VleftIdentity.lean (the statement for flats in the plane, through hull monotonicity, polygons and zonotopes), with LSG/ConvexHullLeSum.lean, PT/ProductSubmodules.lean and PV/Pattern.lean. The route through the five laws is this roadmap's.

*Needs:* 2.3(b), 2.3(c), 4.2; SpectralPointsOfPlacedTensors 8.1, 8.3.

Route: by 2.3(b), F(Δ_V(M); y) = δ(y)·log card M, and both sides vanish when V is empty. On the finite subsets of E, δ is monotone and intersecting submodular and at most half the perimeter on triples (2.3(c)), and it equals ‖a − b‖ on pairs. It is jointly convex: for a finite leg set V′ and points p_v, p′_v (v ∈ V′), the convexity of 4.2 for the label Δ_(V′)(2), whose value is (ln 2)·δ of the set of its positions, gives δ({(1 − t)p_v + t·p′_v}) ≤ (1 − t)·δ({p_v}) + t·δ({p′_v}). SpectralPointsOfPlacedTensors 8.3 with C = E then gives δ = W on nonempty finite sets.

**Checks.**

- The equilateral triangle of side 1: δ = 3/2, half the perimeter; the unit square: δ = 2.
- *Joint convexity is what excludes trees.* On the vertices of an equilateral triangle of side 1 and its centre p, the spanned-subtree length of the star with legs 1/2, 1/2, 1/2 and 1/√3 − 1/2 satisfies the other four laws and gives 1 + 1/√3 ≈ 1.577 on all four points, where W = 3/2 (SpectralPointsOfPlacedTensors 8.3, Checks). So it is the shared bit of no E-flat.
- *Higher dimension.* For an ℝ³-flat, the label at the vertices of a regular tetrahedron of side 1 has δ = 6·(π − arccos(1/3))/(2π) ≈ 1.8245 (SpectralPointsOfPlacedTensors 8.1, Checks), below the value 2 that intersecting submodularity and the triangle bound alone allow.

### Examples

Wires in the plane under linear motions of their ends; labels at triangles, squares and tetrahedra; translated cut prices.

### Dependencies

4.1 uses 2.2, ArithmeticTensorPrices §9.4 and ArithmeticTensorPricesPartII 1.1. 4.2 uses 2.2, 3.1, 4.1, ArithmeticTensorPrices §9.4 and ArithmeticTensorPricesPartII 1.2. 4.3 uses 2.3, 4.2 and SpectralPointsOfPlacedTensors 8.1 and 8.3.

## Layer 5: Extension below convex combinations and the CN inequality

### 5.1 Extension below a convex combination of pull-backs

Prove: let val be a tensor valuation on P over K, Ω a finite set with weights w_ω ≥ 0 summing to 1, Z a set and σ_ω : Z → P maps (ω ∈ Ω). Then there is a tensor valuation G on P ⊔ Z over K such that the pull-back of G along the inclusion of P is val and G ≤ M pointwise, where M = Σ_ω w_ω·val_ω and val_ω is the pull-back of val along id ⊔ σ_ω (2.1). Not stated in the Lean file (Conventions, "Formal statements").

Locator: AAC26, LSG/ComapComapSubmoduleInlToRightData.lean (the finite step, the reduction to finite sets and the ultralimit), LSG/SubMul.lean (the extension lemma of step 3), TVM/Cone.lean (its compactness argument), LSG/ComapSubmodule.lean (the exponential functional, its logarithm, limits of tensor valuations), TV/LabelledTensors/LogMatrixPush.lean, LSG/EvalLePow.lean. The source states 5.1 over ℚ; its extension lemma is written over an arbitrary field, and every other step uses laws valid over every field, so 5.1 is stated over every field.

*Needs:* 1.2, 2.1, 2.3(f), 3.2 (its compactness argument); SpectralPointsOfPlacedTensors 1.4, 1.5 (multiplexing); ArithmeticTensorPrices 8.1 (the soft maximum is nondecreasing in the width); Mathlib `Ultrafilter`, `isCompact_univ_pi`.

Route:

1. *Reductions.* If P is empty, then Z is empty, since Ω is nonempty (the weights sum to 1) and each σ_ω maps Z to P; then G = val. Let P be nonempty. M is nonnegative, additive under ⊗ on nonzero tensors and unchanged by grouping.
2. *The exponential functional, for P and Z finite.* Put G₀ = δ(P) + 1, with δ(P) the shared bit of all of P. For tensors U on the finite set P, one leg at each point, let φ(U) = exp(val(U; ι_P)/G₀) for U ≠ 0 and φ(0) = 0. φ is monotone under restriction, multiplicative, φ(1) = 1, and subadditive on ordinary sums of one format, by 2.3(f) and because the soft maximum is nondecreasing in its temperature (ArithmeticTensorPrices 8.1) and G₀ ≥ δ(P). Let 𝒲 be the set of pairs (W, b) of a tensor W on P ⊔ Z, one leg at each point, and a real b > 0 with exp(M(W; ι)/G₀) ≤ b when W ≠ 0. It contains (1, 1) and is closed under Kronecker products. For (W, b) ∈ 𝒲 and vectors f_z (z ∈ Z), the contraction of W against the f_z at the points of Z is, for each ω, a restriction of the grouped tensor of W placed by id ⊔ σ_ω: move the leg at z to σ_ω(z) and contract it there. So φ of the contraction is at most b.
3. *Extension lemma.* There is φ′ on the tensors on P ⊔ Z, one leg at each point, that is monotone, multiplicative, subadditive on ordinary sums, with φ′(1) = 1 and φ′(0) = 0, that extends φ (φ′ of a tensor padded from P is φ of it) and that satisfies φ′(W) ≤ b on 𝒲. The lift ψ(U) = sup over (W, b) ∈ 𝒲 and vectors f of φ(contraction of U ⊗ W against f)/b is monotone and subadditive, ψ(1) = 1, ψ(W ⊗ U) ≤ b·ψ(U) on 𝒲, and ψ(U ⊗ U′) = φ(U)·ψ(U′) for U padded from P. The functionals below ψ that respect these relations form a compact set in the product topology (Tychonoff, as in 3.2), and the source selects a multiplicative one in it. This selection is the step carrying the difficulty.
4. *Logarithm.* Put G(T; y) = G₀·log φ′(T_y) for T ≠ 0, with T_y grouped on P ⊔ Z, and G = 0 at zero tensors. (zero), (mono), (mul), (group) and (const) follow from the properties of φ′ and 1.2. For (sum) with V nonempty (for V empty it is (const)): (S + T)^⊗n is the sum over k of C(n, k) words, each a restriction of S^⊗k ⊗ T^⊗(n−k) by permutation matrices. These matrices are trivial at the sites outside y(V), so the second statement of multiplexing (SpectralPointsOfPlacedTensors 1.5) bounds the sum of the C(n, k) words by S^⊗k ⊗ T^⊗(n−k) ⊗ Δ(C(n, k)), with the label Δ on y(V), padded to P ⊔ Z. Since C(n, k) ≤ 2^n, subadditivity gives φ′((S + T)^⊗n) ≤ (n + 1)·max(φ′(S), φ′(T))^n·φ′(Δ(2))^n for the label Δ(2) on y(V); take n-th roots. G₀·log φ′ of that label is G(Δ_V(2); y) by 1.2(c), the constant that (sum) asks for. G extends val by the extension property, and G ≤ M because φ′ ≤ b on 𝒲.
5. *Ultralimit.* For a finite S ⊆ P ⊔ Z, pull val back to the finite set of the points of S in P, a base point and the pairs (ω, z) with z ∈ S, apply steps 2–4 there and pull the result back to P ⊔ Z. This gives G_S equal to val on labelled tensors with labels in S ∩ P and at most M on labelled tensors with labels in S. Its values are bounded by transport (2.3(e)) with the pair distances of M, so G_S converges along an ultrafilter finer than the filter of finite subsets (Mathlib `Ultrafilter`, Tychonoff). Every axiom is a closed condition, so the limit is a tensor valuation with both properties.

Route detail: steps 1, 2, 4 and 5 are written here in full; the selection of a multiplicative functional in step 3 is the source's, in LSG/SubMul.lean and TVM/Cone.lean.

**Checks.**

- *Degenerate.* For Ω a single point, the pull-back of val along id ⊔ σ is such a G, with equality. For Z empty, G = val.
- *Insertion.* For P = {a, b} at distance ℓ, Ω = {1, 2} with weights 1 − t and t, Z = {∗}, σ₁(∗) = a and σ₂(∗) = b: G gives d_G(a, ∗) ≤ (1 − t)·0 + t·ℓ and d_G(∗, b) ≤ (1 − t)·ℓ + t·0, and the triangle inequality d_G(a, b) = ℓ makes both equalities.
- *The convex combination cannot be replaced by the minimum.* In the same situation with t = 1/2, G ≤ min_ω val_ω would give d_G(a, ∗) ≤ min(0, ℓ) = 0 and d_G(∗, b) ≤ min(ℓ, 0) = 0, hence ℓ ≤ 0.

### 5.2 The CN inequality in a wire-metric class

Prove: let 𝒞 be a class of pseudometrics on nonempty finite sets that meets the hypotheses of ArithmeticTensorPricesPartII 6.2: closed in each space ℝ^(I×I), stable under pull-back along maps of finite sets and under multiplication by positive reals, allowing a point to be inserted at every fraction of a segment, and whose members satisfy the Busemann convexity and the crossing inequality of ArithmeticTensorPricesPartII 6.1. Then for every member d on I, all x, y, o ∈ I and t ∈ [0, 1] with d(o, x) = t·d(x, y) and d(o, y) = (1 − t)·d(x, y), and every z ∈ I:

    d(o, z)² ≤ (1 − t)·d(x, z)² + t·d(y, z)² − t(1 − t)·d(x, y)².

This is the CN inequality of CATZeroSpaces 1.1 for the members of 𝒞. Step 2 of the route of ArithmeticTensorPricesPartII 6.2 proves it and the statement of 6.2 there does not contain it; it belongs with that section as a further part, and is stated here so that 5.3 can cite it.

Locator: AAC26, TVM/CommIcc.lean (the CN inequality for the class of TVM/Spec.lean, which meets these hypotheses) and TVM/Spec.lean.

*Needs:* ArithmeticTensorPricesPartII 6.1, 6.2 (the hypotheses, and steps 1–2 of its route); CATZeroSpaces 1.1 (the form of the CN inequality); Mathlib `InnerProductSpace.ofNorm`.

Route: steps 1 and 2 of the route of ArithmeticTensorPricesPartII 6.2. By insertion at every fraction and closedness, a member is the distance of points of a geodesic space whose finite families of points are members. By Busemann convexity the triangle spanned by a sector is the image of a triangle of a plane with a seminorm, and the crossing inequality forces the parallelogram law, so the seminorm comes from an inner product (`InnerProductSpace.ofNorm`). Among the members below d that agree with d on the pairs containing o and on {x, y}, one with least sum of entries exists by closedness, and scaling towards o shows that its segments from o form sectors. The laws of cosines in the sectors through x and z and through y and z, with the triangle inequality along the segment from o to z, give the inequality for that member and hence for d. Route detail: the route is an outline, that of steps 1–2 of ArithmeticTensorPricesPartII 6.2.

**Checks.**

- *Euclidean equality.* For the distances of points of a real inner product space the inequality is an equality, by the parallelogram identity: x = (0, 0), y = (2, 0), o = (1, 0), t = 1/2 and z = (0, 1) give 2 = (1/2)·1 + (1/2)·5 − (1/4)·4.
- *ℓ¹ fails.* On the corners of the unit square with the ℓ¹ distance, x = (0, 0), y = (1, 1), o = (1, 0), t = 1/2 and z = (0, 1): the left side is 4 and the right side (1/2)·1 + (1/2)·1 − (1/4)·4 = 0. So no class as above contains this metric, in accordance with the first Check of ArithmeticTensorPricesPartII 6.1.

### 5.3 The CN inequality for tensor valuations

Prove: let val be a tensor valuation on P over K with pair distance d, and x, y, o ∈ P and t ∈ [0, 1] with d(x, o) = t·d(x, y) and d(o, y) = (1 − t)·d(x, y). Then for every z ∈ P, d(o, z)² ≤ (1 − t)·d(x, z)² + t·d(y, z)² − t(1 − t)·d(x, y)². Lean: `GroupedValuation.pairDist_sq_le`.

Locator: AAC26, LSG/TensorValuationSpec.lean (the statement over ℚ), TVM/Spec.lean and TVM/CommIcc.lean (the class of metrics).

*Needs:* 2.1, 2.2(b), 2.3(e), 5.1, 5.2; ArithmeticTensorPricesPartII 6.1; Mathlib `isCompact_univ_pi`.

Route: let 𝒞_K be the class of the pair distances of tensor valuations over K on nonempty finite sets. It meets the hypotheses of 5.2. It is closed: if pair distances d_n of tensor valuations val_n on I converge, the values of the val_n are bounded by transport (2.3(e)), a subnet converges pointwise by Tychonoff's theorem, and the limit is a tensor valuation with the limit pair distance, the axioms being closed. It is stable under pull-backs and positive multiples (2.1). It allows insertion at every fraction: this is 5.1 with two weights, as in its second Check. Its members satisfy the two laws: for I with at least two points they are the wire laws of ArithmeticTensorPricesPartII 6.1 for the price H_I of 2.2(b), and for one point there is nothing to prove. Apply 5.2 to the pull-back of val along a map from a four-point set onto x, y, o, z.

**Checks.**

- For a flat the inequality is the Euclidean equality of the first Check of 5.2.
- *A metric that is no pair distance.* The ℓ¹ distance on the corners of the unit square violates the inequality (second Check of 5.2), so it is the pair distance of no tensor valuation over any field.
- *Degenerate.* For t = 0, o is at distance 0 from x, d(o, z) = d(x, z) by the triangle inequality, and the inequality reads d(x, z)² ≤ d(x, z)².

### Examples

Insertion of a point on a segment between two points; Euclidean and ℓ¹ distances on the corners of a square.

### Dependencies

5.1 uses 1.2, 2.1, 2.3, the compactness argument of 3.2, SpectralPointsOfPlacedTensors 1.4 and 1.5, ArithmeticTensorPrices 8.1 and Mathlib's ultrafilters. 5.2 uses ArithmeticTensorPricesPartII 6.1 and 6.2, CATZeroSpaces 1.1 and Mathlib's Jordan–von Neumann theorem. 5.3 uses 2.1, 2.2, 2.3, 5.1, 5.2 and ArithmeticTensorPricesPartII 6.1. Nothing outside this layer uses it.

## Layer 6: Liouville flat certificates

Throughout this layer flats are flats over ℚ, and an integral tensor has entries in ℤ.

### 6.1 S-adic approximations

Define: let F be a flat, x = (T; y) a labelled tensor over ℝ², S a finite set of primes and s, B, c real. F has S-adic approximations of x with parameters (s, B, c) if for infinitely many m there are integers b_p ≥ 0 and tensors y_p (p ∈ S) of the format of T^⊗m such that:

- for every p ∈ S, y_p is integral, abs(y_p(z)) ≤ e^(B·m) at every index z, every value of T^⊗m − y_p lies in p^(b_p)·ℤ, and F(y_p; y) ≤ s·m whenever y_p ≠ 0, where y_p carries the placement y of T^⊗m;
- abs(T^⊗m(z))·e^(c·m) ≤ ∏_(p ∈ S) p^(b_p) at every index z, the empty product being 1.

Locator: AAC26, LSG/FlatAndLiouvilleCertificate.lean.

*Needs:* 3.1; Mathlib `Nat.Prime`, `Int`.

API, proved here: S-adic approximations with parameters (s, B, c) are S-adic approximations with parameters (s′, B′, c′) whenever s′ ≥ s, B′ ≥ B and c′ ≤ c.

Lean: `GroupedValuation.HasPrimeApproximations`, for a tensor on a finite set of points of the plane, integrality and congruences read in ℚ through `IsIntegral` over ℤ; S is a finite set of natural numbers there, and their primality is a hypothesis where the definition is used (6.2, 6.4).

**Checks.**

- *No prime, no approximation.* With S empty and c > 0, no nonzero integral tensor has S-adic approximations: at an entry of largest absolute value M ≥ 1, M^m·e^(c·m) > 1 for m ≥ 1.
- *The scalar 1.* For T = 1 with no legs and S = {2}, b₂ = ⌈c·m/log 2⌉ and y₂ = 1 give S-adic approximations with parameters (0, 0, c) for every c ≥ 0: the difference T^⊗m − y₂ is 0, and F(1; y) = 0 by (const).

### 6.2 Liouville flat certificates

Define: a Liouville flat certificate is a pair (𝒦, F) of a set 𝒦 of flats and a flat F such that:

- (i) F ∈ 𝒦;
- (ii) every member of 𝒦 is positively homogeneous;
- (iii) 𝒦 is closed;
- (iv) minimality: G ∈ 𝒦 and G ≤ F imply G = F;
- (v) the Liouville clause: for every finite list L of labelled tensors over ℝ² whose labels have norm at most 1, and all δ, κ > 0, there is a real C with the following property. Let x = (T; y) be integral and nonzero with labels of norm at most 1, N ≥ 1 real with the support of T contained in a box ∏_v A_v (A_v ⊆ X_v) with Σ_v log card A_v ≤ N, S a finite set of primes and u, s, B real. If u ≤ G(x) for every G ∈ 𝒦 with G(l) ≤ F(l) + δ for all l ∈ L, and F has S-adic approximations of x with parameters (s, B, C·N), then u − κ·N ≤ max(s, 0).

Locator: AAC26, LSG/FlatAndLiouvilleCertificate.lean.

Lean: `IsFlatCertificate`, with closedness for the topology induced by the values (`TopologicalSpace.induced`) and the list L of labelled tensors in grouped form.

*Needs:* 3.1, 3.2, 6.1.

**Checks.**

- *Clauses (i)–(iv) for one flat.* For every positively homogeneous flat F, ({F}, F) satisfies (i)–(iv): points are closed in the Hausdorff space of flats (3.2).
- *Degenerate.* For x with no legs the box condition holds for every N ≥ 1, the empty sum being 0.

### 6.3 Near-minimality

Prove: let (𝒦, F) satisfy (i)–(iv) of 6.2. For a finite list L of labelled tensors with labels of norm at most 1 and δ > 0, put N(L, δ) = {G ∈ 𝒦 : G(l) ≤ F(l) + δ for all l ∈ L}.

- (a) Each N(L, δ) is compact and contains F, and N(L ⊔ L′, min(δ, δ′)) ⊆ N(L, δ) ∩ N(L′, δ′).
- (b) For every labelled tensor x and every ε > 0 there are L and δ with F(x) − ε ≤ G(x) for every G ∈ N(L, δ).

The Liouville clause (v) is not used.

Locator: AAC26, LSG/FlatHG.lean.

*Needs:* 3.1, 3.2, 6.2.

Route: (a) the N(L, δ) are closed subsets of the compact space of flats (3.2). (b) A flat G in every N(L, δ) satisfies G(l) ≤ F(l) on every labelled tensor l with labels of norm at most 1. Dividing the labels of any (T; y) by 1 + Σ_v ‖y_v‖ and using the homogeneity of G and F gives G ≤ F everywhere, so G = F by minimality. Hence the compact set {G ∈ 𝒦 : G(x) ≤ F(x) − ε} misses the intersection of the closed, downward directed family (a), and so misses one of its members.

**Checks.**

- *Degenerate.* For 𝒦 = {F} every N(L, δ) is {F}, and (b) holds with L empty and any δ.
- *Homogeneity enters only through scaling.* For a labelled tensor l with labels of norm 2, the bound G(l) ≤ F(l) follows from the bound at l/2, whose labels have norm 1, since G(l) = 2·G(l/2) and F(l) = 2·F(l/2).

### 6.4 A certificate from an arithmetic geometric price

Prove: let H be a geometric price over ℚ (ArithmeticTensorPrices 8.5) that satisfies the height inequality at every nonzero integral tensor (ArithmeticTensorPrices 11.1). Put F = (ln 2)·H on nonzero tensors and F = 0 at zero tensors. Then F is a positively homogeneous flat, and ({F}, F) is a Liouville flat certificate whose clause holds with C = 1 for all L, δ and κ. More precisely, s ≥ F(x) whenever F has S-adic approximations with parameters (s, B, N) of a nonzero integral labelled tensor x whose support lies in a box ∏_v A_v with Σ_v log card A_v ≤ N, for some real N ≥ 1.

Locator: AAC26, LSG/FlatAndLiouvilleCertificate.lean (the clause); geometric prices and the height inequality are not in the source, and the statement is proved here. Lean: `exists_isFlatCertificate_of_isGeometricPrice`, with the geometric price `IsGeometricPrice` and the height inequality `HeightInequality` at the bound 0, at every nonzero tensor with entries in ℤ.

*Needs:* 3.2, 3.5, 6.1, 6.2; ArithmeticTensorPrices 8.5, 11.1.

Route:

1. *Certificate fields.* F is a positively homogeneous flat (3.5), and (i)–(iv) hold (6.2, Checks).
2. *Reduction.* For the clause with C = 1, the only member of 𝒦 is F, so u ≤ F(x), and it suffices to show s ≥ F(x) whenever F has S-adic approximations of x with parameters (s, B, N). Suppose s < F(x), and let M ≥ 1 be the largest abs(T(z)).
3. *S is nonempty.* Otherwise the last condition at an index where abs(T^⊗m) = M^m reads M^m·e^(N·m) ≤ 1, false for m ≥ 1 since N ≥ 1.
4. *Exponents.* At that index, Σ_p b_p·log p ≥ m·(log M + N). Replacing each b_p by min(b_p, ⌈m·(log M + N)/log p⌉) keeps the congruences and this sum, and makes b_p·log p/m bounded. Along a subsequence, b_p·log p/m → r_p with Σ_p r_p ≥ log M + N.
5. *The height inequality.* Fix η > 0 and put δ′ = (F(x) − s)/ln 2 > 0. For large m in the subsequence, each y_p has H(y_p) ≤ m·s/ln 2 = m·(H(x) − δ′), or is 0, of price −∞, and the entries of T^⊗m − y_p have p-adic absolute value at most p^(−b_p) ≤ e^(−m·(r_p − η)) = 2^(m·a_p) with a_p = −(r_p − η)/ln 2. The height inequality over ℚ, where each place has weight 1 and arch is log₂ of the Euclidean norm of the entries, gives Σ_p (r_p − η) ≤ log ‖T‖.
6. *Contradiction.* T has at most e^N nonzero entries, so ‖T‖ ≤ M·e^(N/2), and log M + N − card(S)·η ≤ log M + N/2. Thus N ≤ 2·card(S)·η for every η > 0, against N ≥ 1.

Units: ArithmeticTensorPrices counts in bits and gives zero tensors the value −∞; the passage is that of 3.5.

**Checks.**

- *The scalar 1.* For x = (1; ∅), F(x) = 0, and the approximations of the second Check of 6.1 have s = 0 = F(x), as the route requires.
- *The last step.* With card S = 1 and η = 1/4 the bound reads N ≤ 1/2, which contradicts N ≥ 1.

### 6.5 Existence of a certificate

Prove: a Liouville flat certificate exists. Lean: `exists_isFlatCertificate`.

Locator: AAC26, TV/LiouvilleFlats/NonemptyLiouvilleFlatCertificate.lean, with TV/LiouvilleFlats/GetIntegral.lean and TV/LiouvilleFlats/EuclideanSpaceSingle.lean, derives existence through another route (Scope and ownership), from the dyadic-cycle lower bound, a hypothesis of the theorem there, which TV/DyadicCycleApproximation/DyadicCycleLowerBound.lean proves. The route here is this roadmap's.

*Needs:* 6.4; ArithmeticTensorPricesPartII 9.2(b).

Route: ArithmeticTensorPricesPartII 9.2(b), for the number field ℚ, gives a geometric price over ℚ with the height inequality; 6.4 makes it a certificate.

### Examples

The scalar 1 and its approximations at the prime 2; certificates ({F}, F) for flats of arithmetic geometric prices.

### Dependencies

6.1 uses 3.1. 6.2 uses 3.1, 3.2 and 6.1. 6.3 uses 3.1, 3.2 and 6.2. 6.4 uses 3.2, 3.5, 6.1, 6.2 and ArithmeticTensorPrices 8.5 and 11.1. 6.5 uses 6.4 and ArithmeticTensorPricesPartII 9.2.

## Layer 7: Leg valuations and weighted type-class values

Tensors in this layer are over the field K, and V is a fixed finite set of legs.

### 7.1 Leg valuations

Define: a leg valuation on V is φ = (val, w, (w_S)_(S ⊆ V)) with val a real function on the tensors on V over all finite alphabets, w real and w_S ∈ [0, w] for each S ⊆ V, such that:

- (mono) val(S) ≤ val(T) if S ≠ 0 is an integer restriction of T;
- (deg) val(S) ≤ val(T) if S ≠ 0 is a polynomial degeneration of T with integer coefficients;
- (sub) val(S ⊗ T) ≤ val(S) + val(T) for S, T ≠ 0;
- (pow) val(T^⊗n) = n·val(T) for T ≠ 0 and n ∈ ℕ;
- (eq) val(T ⊗ Δ_S(M)) = val(T) + w_S·log card M for T ≠ 0, S ⊆ V and M finite and nonempty;
- (sum) val(Σ_(i ∈ ι) T_i) ≤ s + w·log card ι for a finite family of one format with Σ_i T_i ≠ 0 and val(T_i) ≤ s whenever T_i ≠ 0.

Prove: for a tensor valuation val over K on P and y : V → P, φ_y = (T ↦ val(T; y), δ(y), (δ(y|_S))_S) is a leg valuation, the leg valuation of val at y. Its val is moreover monotone under all restrictions and all polynomial degenerations with coefficients in K[X], and additive under ⊗ on nonzero tensors.

Locator: AAC26, PV/GNonnegSSup.lean (leg valuations), PV/PolynomialGNonneg.lean (the leg valuation of a tensor valuation).

*Needs:* 2.1, 2.3.

Route: (mono) and (deg) are (mono) and 2.3(g); (sub) and (pow) come from (mul); (sum) is 2.3(f) after dropping the zero terms, all values vanishing when δ(y) = 0; (eq) is 2.3(b); w_S ∈ [0, w] because δ is nonnegative and monotone (2.3(c)).

**Checks.**

- *A leg valuation that comes from no tensor valuation.* Over K = ℚ, val(T) = log of the largest 2-adic absolute value of a value of T for T ≠ 0, the 2-adic entry size in nats, with w = w_S = 0, is a leg valuation: integer restrictions and integer polynomial coefficients form ℤ-combinations of entries, and the 2-adic absolute value is ultrametric and multiplicative. It is not monotone under rational restrictions: with one leg and a one-letter alphabet, (1/2) is a restriction of (1) by the matrix (1/2), and val((1/2)) = log 2 > 0 = val((1)).
- *Degenerate.* The zero tensor valuation gives the leg valuation with val = 0 and w = w_S = 0.

### 7.2 Type classes and weighted type-class values

Define: for n ≥ 1 and letter counts τ = (τ_v : X_v → ℕ) with Σ_a τ_v(a) = n, the type class T^⊗n|τ keeps the values of T^⊗n at the words whose letters at each leg v occur with the counts τ_v, and is 0 elsewhere. For weights wt_v : X_v → ℝ put wt·τ = Σ_v Σ_a wt_v(a)·τ_v(a). For a leg valuation φ and T ≠ 0, the weighted type-class value Ψ_φ(T, wt) is the supremum, over n ≥ 1 and τ with T^⊗n|τ ≠ 0, of (val(T^⊗n|τ) + wt·τ)/n. Prove, for T ≠ 0:

- (a) Ψ_φ(T, wt) is finite, and val(T^⊗n|τ) + wt·τ ≤ n·Ψ_φ(T, wt) whenever T^⊗n|τ ≠ 0.
- (b) Ψ_φ(T, 0) = val(T).
- (c) If Σ_v wt_v(x_v) ≤ Σ_v wt′_v(x_v) + c at every x with T(x) ≠ 0, then Ψ_φ(T, wt) ≤ Ψ_φ(T, wt′) + c. Adding a real c to every weight of one leg adds c to Ψ_φ.
- (d) *Powers and products.* Ψ_φ(T^⊗n, wt^(n)) = n·Ψ_φ(T, wt), where wt^(n) gives a word of letters the sum of their weights. Ψ_φ(S ⊗ T, ws ⊕ wt) ≤ Ψ_φ(S, ws) + Ψ_φ(T, wt) for S, T ≠ 0, where ws ⊕ wt gives a pair of letters the sum of their weights, with equality when val is additive under ⊗ on nonzero tensors.
- (e) The numbers a_n = max_τ (val(T^⊗n|τ) + wt·τ) satisfy a_(nm) ≥ m·a_n, so Ψ_φ(T, wt) is the limit of a_n/n along the multiples of any n.

Locator: AAC26, PV/GNonnegSSup.lean (type classes and the value), PV/PolynomialGNonneg.lean (the value at zero weights, weight comparison, products, powers).

*Needs:* 1.1, 7.1; Mathlib `Finset.sum_pow_eq_sum_piAntidiag`.

Routes:

- (a) T^⊗n|τ is an integer restriction of T^⊗n by diagonal matrices with entries 0 and 1, one per leg, so val(T^⊗n|τ) ≤ n·val(T) by (mono) and (pow), and wt·τ ≤ n·Σ_v max_a wt_v(a).
- (b) T^⊗n is the sum of its at most (n + 1)^(Σ_v card X_v) type classes, so (sum) gives n·val(T) ≤ max_τ val(T^⊗n|τ) + w·Σ_v card X_v·log(n + 1). Divide by n and let n → ∞; (a) gives the other inequality.
- (c) Compare the weights letter by letter at a word of the support.
- (d) A type class of T^⊗n, which counts blocks of n letters, is a restriction of the type class of T^⊗(nm) with the marginal counts and has the same weight, and that type class of T^⊗(nm) is the sum of polynomially many of them; (pow), (sum) and (e) give the equality. A type class of S ⊗ T is an integer restriction of the product of the type classes of S and T with the marginal counts, which gives ≤ by (sub). Conversely, the product of two type classes is the sum of polynomially many type classes of S ⊗ T, and (sum), additivity and (e) give ≥.
- (e) (T^⊗n|τ)^⊗m is an integer restriction of T^⊗(nm)|(m·τ), by the diagonal projection onto the words whose m blocks all have the counts τ, and (pow) applies; this gives a_(nm) ≥ m·a_n. For the limit, read a word of length N·n₀ as n₀ blocks of length N: T^⊗(N·n₀)|τ is the sum, over the at most (N + 1)^(n₀·Σ_v card X_v) splittings τ = τ_1 + ⋯ + τ_(n₀) into types of the blocks, of the products ⊗_i T^⊗N|τ_i, and wt·τ = Σ_i wt·τ_i. By (sub) and (sum), a_(N·n₀) ≤ n₀·a_N + w·n₀·Σ_v card X_v·log(N + 1). With a_(N·n₀) ≥ N·a_(n₀) this gives a_N/N ≥ a_(n₀)/n₀ − w·Σ_v card X_v·log(N + 1)/N for all N and n₀, so a_N/N tends to Ψ_φ(T, wt) along all N, and in particular along the multiples of any n.

**Checks.**

- *The supremum is the largest weight, not the average.* With one leg, all labels equal (so val = 0), T = (1, 1) and wt = (0, 1): Ψ = sup over n and k of k/n = 1, the largest weight on the support. The average weight, 1/2, is the value of the single type τ = (1, 1) at n = 2, and Ψ is larger.
- For the leg valuation of a flat over K at two points at distance 1, Ψ(I₂, 0) = val(I₂) = log 2 by (b).

### 7.3 Monotonicity under restrictions and degenerations

Prove: let φ be a leg valuation on V, and S ≠ 0 an integer restriction of T by matrices A_v, or a polynomial degeneration of T with integer coefficients A_v. Suppose Σ_v ws_v(x_v) ≤ Σ_v wt_v(z_v) whenever T(z) ≠ 0 and every A_v(x_v, z_v) ≠ 0. Then Ψ_φ(S, ws) ≤ Ψ_φ(T, wt). The same holds for restrictions and polynomial degenerations with coefficients in K[X] when val is monotone under them, in particular for the leg valuation of a tensor valuation (7.1).

Locator: AAC26, PV/PolynomialGNonneg.lean.

*Needs:* 1.1, 7.1, 7.2.

Route:

1. Fix n and τ with S^⊗n|τ ≠ 0. S^⊗n|τ is obtained from T^⊗n by the matrices P_τ·A^⊗n, where P_τ is the diagonal projection onto the type τ; they have entries in ℤ·1, respectively in the image of ℤ[X], and the coefficient conditions of a degeneration of degree n·e hold.
2. Call a type σ of T compatible with τ if some x of type τ and z of type σ have T^⊗n(z) ≠ 0 and every entry of A^⊗n at (x, z) nonzero. For an incompatible σ, P_τ·A^⊗n annihilates T^⊗n|σ. So S^⊗n|τ is a restriction, respectively a degeneration, of T′ = Σ_(σ compatible) T^⊗n|σ, and (mono) or (deg) and (sum) give val(S^⊗n|τ) ≤ max_σ val(T^⊗n|σ) + w·Σ_v card X_v·log(n + 1), over the compatible σ with T^⊗n|σ ≠ 0.
3. For a compatible σ, summing the hypothesis over the n positions of the words x and z gives ws·τ ≤ wt·σ. Hence val(S^⊗n|τ) + ws·τ ≤ n·Ψ_φ(T, wt) + w·Σ_v card X_v·log(n + 1).
4. Apply this at n·m and m·τ, use (S^⊗n|τ)^⊗m as in 7.2(e), divide by n·m and let m → ∞.

**Checks.**

- *The weight condition is needed.* For S = T and ws equal to wt plus 1 at one leg, the identity matrices satisfy the restriction and not the weight condition, and Ψ_φ(S, ws) = Ψ_φ(T, wt) + 1.
- With one leg, T = (1, 1), wt = (0, 1), S = (1, 0) the projection onto the letter 0 and ws = 0: the condition holds and Ψ(S, 0) = val(S) ≤ 1 = Ψ(T, wt) when val = 0.

### 7.4 Placed weighted tensors and their values

Define: a placed weighted tensor a = (T; y, wt, c) is a tensor T over K on legs V with positions y : V → ℝ², weights wt_v : X_v → ℝ and a real constant c. For a flat F over K, its value is Φ_F(a) = Ψ_(φ_y)(T, wt) + c for T ≠ 0, with φ_y the leg valuation of F at y (7.1). For G > 0, its exponential value is e_G(a) = exp(Φ_F(a)/G) for T ≠ 0 and e_G(a) = 0 for T = 0. Prove:

- (a) Φ_F is unchanged when legs at one position are grouped into one leg, with the product alphabet and the sum of their weights.
- (b) Raising c by c′ raises Φ_F by c′; adding c′ to every weight of one leg raises Φ_F by c′.
- (c) e_G(a) = e_(G′)(a)^(G′/G) for G, G′ > 0.

Locator: AAC26, PT/ProductSubmodules3.lean (placed weighted tensors, their values and exponential values).

*Needs:* 2.1, 7.1, 7.2.

Route: (a) a type class of the grouped tensor is a restriction, at the grouped leg, of the grouping of a type class of T with the marginal counts, which has the same value by (group); conversely a type class of T is the sum of polynomially many type classes of the grouping, with the same weights, and (sum) with 7.2(e) gives the other inequality. (b) is 7.2(c). (c) is the definition.

**Checks.**

- Φ_F(I₂; (a, b), 0, c) = ‖a − b‖·log 2 + c, and e_G of it is 2^(‖a − b‖/G)·e^(c/G).
- *Degenerate.* A placed weighted tensor with no legs and a nonzero scalar has Φ_F = c.

### Examples

The 2-adic entry size over ℚ as a leg valuation; one-leg tensors with weights; leg valuations of flats at two points.

### Dependencies

7.1 uses 2.1 and 2.3. 7.2 uses 1.1, 7.1 and Mathlib's multinomial expansion. 7.3 uses 1.1, 7.1 and 7.2. 7.4 uses 2.1, 7.1 and 7.2.

## Layer 8: Planar tensor families

Throughout, tensors are over the field K, F is a flat over K, and weights add over legs: wt(x) = Σ_v wt_v(x_v).

### 8.1 Local restriction and local degeneration

Define: a local restriction a ≼₁ b of placed weighted tensors consists of a finite set of places ζ with positions in ℝ², an assignment of every leg of a and of b to a place at the leg's own position, and coefficients A_ζ(x, x′) in K at each place, depending only on the letters of the legs of a and of b assigned to ζ, such that:

- a.T(x) = Σ_(x′) ∏_ζ A_ζ(x, x′)·b.T(x′) for every x;
- wt_a(x) + c_a ≤ wt_b(x′) + c_b whenever b.T(x′) ≠ 0 and every A_ζ(x, x′) ≠ 0.

≼ is the reflexive transitive closure of ≼₁. A local degeneration of degree e has coefficients A_ζ in K[X], with the coefficient condition of 1.1 in place of the first equation and the same weight condition.

Prove: if a ≼ b, or a is a local degeneration of b, then e_G(a) ≤ e_G(b) for every G > 0, and Φ_F(a) ≤ Φ_F(b) when a.T ≠ 0.

Locator: AAC26, PT/ProductSubmodules3.lean (local restriction), PT/ExpMulReflTransGen.lean (the monotonicity of exponential values).

*Needs:* 7.1, 7.3, 7.4.

Route: if a.T = 0, e_G(a) = 0. Otherwise group the legs at each place into one leg (7.4(a)); a place without legs of a tensor gets a one-letter leg. The grouped tensor of a is then a restriction, or a polynomial degeneration over K, of that of b by the A_ζ, and moving the constants into the weights of one place (7.4(b)) turns the second condition into the hypothesis of 7.3. 7.3 for the leg valuation of F (7.1) gives Φ_F(a) ≤ Φ_F(b), and ≼ follows by transitivity.

**Checks.**

- At two points at distance 1, with weights and constants 0, e₀ ⊗ e₀ ≼₁ I₂ by the projection onto the letter 0 at one place, and e_G(e₀ ⊗ e₀) = 1 ≤ 2^(1/G) = e_G(I₂).
- *The weight condition is needed.* For a = b = I₂ except c_a = c_b + 1, the identity coefficients give the first condition and not the second, and e_G(a) = e^(1/G)·e_G(b) > e_G(b).

### 8.2 Planar tensor families and their operations

Define: a planar tensor family over a finite index set A is a family (T_α)_(α ∈ A) of tensors over K on common legs, of one format, with common positions, weights and constant. The operations are:

- raising the constant, and scaling positions, weights and constant by t ≥ 0;
- reflecting the positions in the first coordinate axis, and reindexing along a map of index sets;
- the trivial family over A: one leg at the origin with alphabet A, T_α the indicator of the letter α, weights and constant 0;
- the product of families over A and B: the family over A × B with the legs of both side by side, tensors T_α ⊠ U_β, the weights of both and the sum of the constants;
- the assembly over ι × A of families a_i (i ∈ ι) over A: a new leg at the origin records i, with weight c(a_i) at the letter i; every leg of every a_j gets an extra blank letter of weight 0; the tensor at (i, α) is (a_i)_α on the legs of a_i when the new leg carries i, no leg of a_i is blank and all legs of the a_j with j ≠ i are blank, and 0 otherwise; the constant is 0.

A local restriction of families uses the same coefficients for every index and requires every position of the smaller family to be 0 or a position of the larger. Families related both ways are equivalent.

Locator: AAC26, PT/ProductSubmodules3.lean (families and their operations), PT/ProductSubmodules.lean (products of families).

*Needs:* 7.4, 8.1.

**Checks.**

- The trivial family over a one-point A is the one-leg tensor (1) at the origin, of value 0.
- The product of the trivial families over A and B is equivalent to the trivial family over A × B: grouping its two legs at the origin gives one leg with alphabet A × B and the same tensors.

### 8.3 Contractions

Define: for families t over B and u over A, a B × A matrix k over K and s ∈ ℝ, the contraction is the placed weighted tensor whose legs are those of t, translated by (0, s), beside those of u, whose tensor is Σ_(β, α) k_(βα)·t_β(x)·u_α(x′), and whose weights are kept and constants added. Two special cases:

- the contraction at height s of rows b_k (k ∈ κ) and columns a_i (i ∈ ι), all over one A, with a κ × ι matrix m over K, is the contraction of the two assemblies with k((k, β), (i, α)) = [β = α]·m_(ki), with its constant lowered by s·log card A;
- the pair contraction at height s of t and u over one A uses k = [β = α], with its constant lowered by s·log card A.

When A is empty, either tensor is 0.

Locator: AAC26, PT/ProductSubmodules3.lean; FE/ExpNonnegRangeCons.lean (contractions of rows and columns).

*Needs:* 8.2.

**Checks.**

- The pair contraction at height s ≥ 0 of the trivial families over A is the identity matrix of size card A at the origin and (0, s), with constant −s·log card A, so its value is s·log card A − s·log card A = 0 for every flat over K.
- *Degenerate.* For A empty the pair contraction is the zero tensor, of exponential value 0.

### 8.4 Products, constants and labels

Prove:

- (a) The exponential value of the juxtaposition of two placed weighted tensors, legs side by side, tensor T ⊠ U, weights of both and constants added, is the product of their exponential values. Raising the constant by c multiplies e_G by e^(c/G).
- (b) For M finite and nonempty, Φ_F(Δ_V(M); y, 0, 0) = W(y)·log card M.

Locator: AAC26, PT/ProductSubmodules.lean (products), PT/ExpMulReflTransGen.lean, FE/SumEqSubmodule.lean (labels).

*Needs:* 2.1, 4.3, 7.2, 7.4.

Routes: (a) padding each factor by one-letter legs at the legs of the other turns the juxtaposition into a Kronecker product on the common legs, without changing values, by (group). The type classes of T ⊠ U are the juxtapositions of those of T and U, val is additive on them (mul), and 7.2(e) at common multiples of n gives Φ_F(a ⊠ b) = Φ_F(a) + Φ_F(b). The constant is the definition. (b) is 7.2(b) with 2.3(b) and 4.3.

**Checks.**

- Two wires E_ab(2) and E_cd(2) on disjoint pairs of points give exponential values whose product is that of their juxtaposition: 2^((‖a − b‖ + ‖c − d‖)/G).
- Three legs at the vertices of an equilateral triangle of side 1: Φ_F(Δ_V(2); y, 0, 0) = (3/2)·log 2.

### 8.5 Sum, copying and block bounds

Prove, for a placed weighted tensor (T; y, wt, c) and G > 0:

- (a) *Sum bound.* If W(y) ≤ G, then e_G(T_1 + ⋯ + T_n; y, wt, c) ≤ Σ_i e_G(T_i; y, wt, c) for tensors T_i of one format.
- (b) *Copying.* Let S be a set of legs and c_v : X_v → C (v ∈ S) maps to a finite nonempty set C with c_u(x_u) = c_v(x_v) for u, v ∈ S wherever T(x) ≠ 0, and v₀ ∈ S. Add legs at positions q_j (j ∈ Q), with alphabet C and weight 0, which must carry the letter c_(v₀)(x_(v₀)). This multiplies e_G by at most exp((W(y|_S ∪ q) − W(y|_S))·log card C/G), where y|_S ∪ q is the family of the positions of S and the q_j.
- (c) *Block bound.* In the setting of (b), if 0 < G ≤ W(y|_S), then Σ_(γ ∈ C) e_G(T^γ; y, wt, c) ≤ e_G(T; y, wt, c), where T^γ is T restricted to c_(v₀)(x_(v₀)) = γ.

Locator: AAC26, PT/ExpMulReflTransGen.lean (the three bounds), PV/PolynomialGNonneg.lean (the soft-maximum form for type classes).

*Needs:* 2.3(d), 2.3(f), 4.3, 7.2, 7.3, 7.4; ArithmeticTensorPrices 8.1 (the soft maximum is nondecreasing in the width); LargeDeviations 6.1 (the size of a type class); Mathlib `Nat.multinomial`.

Routes:

- (a) Expand (Σ_i T_i)^⊗m into words in the T_i and group the words by the numbers k_i of letters i. The type class τ of the words with numbers k is a sum, over the polynomially many splittings τ = Σ_i τ_i, of rearranged products of the type classes T_i^⊗k_i|τ_i, and each product has val + wt·τ at most Σ_i k_i·Ψ(T_i) (7.2(a), (mul)). The ordinary-sum law 2.3(f) at the temperature δ(y) = W(y) (4.3), raised to the temperature G ≥ W(y) (ArithmeticTensorPrices 8.1), bounds val + wt·τ of the sum by G·log of a polynomial in m plus m·G·log Σ_i exp(Ψ(T_i)/G), by the multinomial expansion. Divide by m and use 7.2(e). When W(y) = 0, val vanishes and the same computation holds with the maximum.
- (b) Attach at each position of the legs of S one new leg, of weight 0, carrying the colour, which is the same at all legs of S on the support: the new tensor and T are restrictions of each other, by reading the colour and by summing it out, so Φ_F does not change. For each type class of T^⊗m, whose colour word at v₀ fixes the type at the new legs, apply the copying law 2.3(d) once for each new position not among the positions of S, with an alphabet of card(C)^m colour words. The costs telescope to (W(y|_S ∪ q) − W(y|_S))·m·log card C by 4.3. Divide by m.
- (c) For colour counts k with Σ_γ k_γ = m, the part of T^⊗m with colour type k at v₀ is a restriction at v₀ alone, so its Ψ is at most m·Ψ(T) (7.2(d), 7.3). It is the sum, over the N(k) colour words w of type k, of the rearrangements π_w(U) of U = ⊗_γ (T^γ)^⊗k_γ, and the word w is readable at every leg of S. Copy the word to the positions of the legs outside S by (b), at cost at most (W(y) − W(y|_S))·log N(k), group each copy with the legs at its position (7.4(a)), and undo π_w at every leg, a weight-preserving bijection of its alphabet. The result is U ⊗ Δ_V(N(k)), of Ψ equal to Σ_γ k_γ·Ψ(T^γ) + W(y)·log N(k) (7.2(b), (d), 4.3). Hence m·Ψ(T) ≥ Σ_γ k_γ·Ψ(T^γ) + W(y|_S)·log N(k). With k_γ/m → p_γ proportional to exp(Ψ(T^γ)/W(y|_S)), and log N(k) ≥ m·H(k/m) − card(C)·log(m + 1) by the size of a type class (LargeDeviations 6.1), this gives Ψ(T) ≥ W(y|_S)·log Σ_γ exp(Ψ(T^γ)/W(y|_S)) ≥ G·log Σ_γ exp(Ψ(T^γ)/G).

**Checks.**

- *Sum bound attained.* At two points at distance 1 with weights 0 and G = 1, e₁(e₀ ⊗ e₀ + e₁ ⊗ e₁) = e^(log 2) = 2 = e₁(e₀ ⊗ e₀) + e₁(e₁ ⊗ e₁).
- *The hypothesis W(y) ≤ G is needed.* There, with G = 1/2, e_(1/2)(I₂) = e^(2·log 2) = 4 > 2.
- *Block bound attained.* For I₂ with the colour the letter at both legs, W(y|_S) = 1 and G = 1: the blocks e₀ ⊗ e₀ and e₁ ⊗ e₁ give 1 + 1 = 2 = e₁(I₂). With G = 2 > W(y|_S), 1 + 1 = 2 > √2 = e₂(I₂).
- *Copying.* For I₂ at a = (0, 0) and b = (1, 0), a copy at (1/2, 0) costs nothing, since W does not change, and a copy at (1/2, √3/2) costs at most (3/2 − 1)·log 2; the resulting label at the vertices of the equilateral triangle has exactly the value (3/2)·log 2 = log 2 + (1/2)·log 2.

### 8.6 Log-convexity and symmetries

Prove:

- (a) *Log-convexity.* For θ ∈ [0, 1], e_G at positions (1 − θ)·y + θ·y′, weights (1 − θ)·wt + θ·wt′ and constant (1 − θ)·c + θ·c′ is at most e_G(T; y, wt, c)^(1 − θ)·e_G(T; y′, wt′, c′)^θ.
- (b) *Symmetries.* Φ_F is unchanged by translating all positions (T ≠ 0). If F is positively homogeneous, scaling positions, weights and constant by t ≥ 0 multiplies Φ_F by t, so that for t > 0 the exponential value e_(t·G) of the scaled tensor equals e_G of the original. For the mirror flat F′ of 3.3, Φ_(F′)(a) = Φ_F(ā), where ā reflects the positions of a.

Locator: AAC26, PT/ExpMulReflTransGen.lean.

*Needs:* 3.3, 4.2, 7.2, 7.4.

Routes: (a) Ψ is a supremum of the functions (val(T^⊗n|τ; ·) + wt·τ)/n, each convex in the positions by 4.2 and linear in the weights; so Φ_F is convex in (y, wt, c), and exponentiation gives the geometric mean. (b) Translation is 4.2 at each type class. Homogeneity of F at each type class scales val(T^⊗n|τ; ·), and the weights and constant scale with it; at t = 0 every position is the origin and both sides vanish. The mirror is the definition of F′.

**Checks.**

- *A wire.* For E_ab(2) with weights and constants 0, Φ_F = ‖y_a − y_b‖·log 2, and (a) is the convexity of the norm: at y = ((0, 0), (1, 0)), y′ = ((0, 0), (0, 1)) and θ = 1/2 it reads 2^((√2/2)/G) ≤ 2^(1/G).
- *Scaling.* For F positively homogeneous, scaling I₂ at points at distance 1 by t = 2 gives Φ_F = 2·log 2, and e_2 of the scaled tensor is 2 = e_1(I₂).

### Examples

Trivial families and their products; pair contractions of trivial families; identity matrices split into colour blocks; labels copied to points on and off a segment.

### Dependencies

8.1 uses 7.1, 7.3 and 7.4. 8.2 uses 7.4 and 8.1. 8.3 uses 8.2. 8.4 uses 2.1, 4.3, 7.2 and 7.4. 8.5 uses 2.3, 4.3, 7.2–7.4, ArithmeticTensorPrices 8.1 and LargeDeviations 6.1. 8.6 uses 3.3, 4.2, 7.2 and 7.4.

## Layer 9: Uniform dyadic samples, partition paths and the Gaussian pair limit

The coordinate alphabet is the binary one, and partitions of its sample space, the coordinate partitions π_I, the entropies H_I in nats, paths and finitely supported filtrations are those of EntropyProfilesAndGaussianModels 1.1, 1.2, 3.1, 4.1 and 4.3. I is a finite set of coordinates, the cube is {0, 1}^I, and w_j = (2/2^j)^(1/2). Tensors and planar tensor families are over the field K, as in Layer 8.

### 9.1 Uniform dyadic samples and the counts λ_j

Define: for j ≥ 0, a uniform dyadic sample is a sequence ω of length 2^j of points of the cube in which every point occurs equally often; there is none when j < card I. For a partition Y, [ω]_Y is the sequence whose i-th term is the set of points b of the cube such that ω_i and b, extended by 0, are Y-equivalent. For j ≥ card I, λ_j(Y) is the logarithm of the number of distinct [ω]_Y.

Prove: for every finite I and every j ≥ card I and partition Y, abs(λ_j(Y) − 2^j·H_I(Y)) ≤ 2^(card I)·log(2^j + 1). In particular there is C with abs(λ_j(Y) − 2^j·H_I(Y)) ≤ C·(j + 1) for all such j and Y.

Locator: AAC26, PP/UniformDyadicSamples.lean.

*Needs:* EntropyProfilesAndGaussianModels 1.1, 1.2, 3.1; LargeDeviations 6.1 (the method of types).

Route: since ω is uniform, the class C of the trace of Y on the cube occurs in [ω]_Y exactly 2^j·p_C times, with p_C = card C/2^(card I), and every sequence of classes with these frequencies arises, by filling the positions of each class with its points equally often. So the number of values of [ω]_Y is the size of the type class of the law p on the set of classes, for samples of size 2^j. By the method of types (LargeDeviations 6.1, at μ = p, where the probability of the type class lies between exp(−(number of classes)·log(2^j + 1)) and 1 and each of its members has probability exp(−2^j·H(p))), its logarithm lies within (number of classes)·log(2^j + 1) of 2^j·H(p). H(p) = H_I(Y) (EntropyProfilesAndGaussianModels 3.1), and there are at most 2^(card I) classes.

**Checks.**

- I = {0} and Y = ⊥: the samples of length 2 are (0, 1) and (1, 0), λ_1(⊥) = log 2 ≈ 0.693 and 2·H_I(⊥) = 2·log 2; at j = 10, λ_10(⊥) = log C(1024, 512) ≈ 706.09 and 1024·log 2 ≈ 709.78, within 2·log 1025 ≈ 13.86.
- Y = ⊤: λ_j(⊤) = 0 = 2^j·H_I(⊤).

### 9.2 Jump sets, costs and the family of a path

Define, for a path x:

- x jumps only at a finite set E of positive reals if x_s = x_t whenever 0 < s ≤ t and no e ∈ E has s ≤ e < t;
- for j ≥ card I and a path x, the cost c_j(x) = (w_j/2)·∫₀^∞ λ_j(x_t) dt, where the integral exists;
- for x jumping only at finite sets, with E(x) the least such set, the family of x at stage j is the planar tensor family indexed by the uniform dyadic samples, with one leg at the origin whose alphabet is the set of samples, and for each e ∈ E(x) one leg at (e·w_j, 0) whose alphabet is the set of sequences of length 2^j of subsets of the cube; T_ω is the indicator of the letters ω at the origin and [ω]_(x_e) at the leg of e; the weights are 0 and the constant is −c_j(x).

Prove: every finitely supported filtration on I jumps only at a finite set of positive reals, the intersection E(x) of all such sets is one of them, and c_j(x) exists for j ≥ card I.

Locator: AAC26, PT/UltrafilterRec.lean (the family of a path), PP/UniformDyadicSamples.lean (the cost).

*Needs:* 8.2, 9.1; EntropyProfilesAndGaussianModels 4.1, 4.3.

Route: a finitely supported filtration has finitely many values, is increasing and is constant on an interval (t − ε, t] at every t (EntropyProfilesAndGaussianModels 4.1). The positive times at which it changes value from the left, that is the e > 0 with x_t ≠ x_e for all t > e, form a finite set that every admissible E contains, and they are admissible. x_t = ⊤ for large t, so λ_j(x_t) = 0 there, and λ_j(x_t) is a step function on (0, ∞).

**Checks.**

- The one-step path F(Y) of EntropyProfilesAndGaussianModels 4.2 with Y ≠ ⊤ has E(F(Y)) = {1} and c_j(F(Y)) = (w_j/2)·λ_j(Y); the path zero has E = ∅ and cost 0.
- *Only positive times count.* F(Y) also changes at 0, which is not in E(F(Y)).

### 9.3 Product families and the product decomposition of samples

Define: for integers n_r ≥ 1 (r < q), points p₀ and p_r of ℝ² and a real c, the product family over ∏_r {0, …, n_r − 1} has a leg at p₀ carrying ω and a leg at p_r carrying ω_r for each r, T_ω the indicator of these letters, weights 0 and constant c.

Prove: let j ≥ card I and Y_0 ≤ Y_1 ≤ ⋯ ≤ Y_q = ⊤ be partitions with Y_0 ≤ π_I. Then there are integers n_0, …, n_(q−1) ≥ 1 and a bijection e from the uniform dyadic samples onto ∏_r {0, …, n_r − 1} such that log n_r = λ_j(Y_r) − λ_j(Y_(r+1)), and for every m, [ω]_(Y_m) = [ω′]_(Y_m) exactly when e(ω)_r = e(ω′)_r for all r ≥ m.

Locator: AAC26, PP/UniformDyadicSamples.lean (the action of permutations on samples), FE/SumEqSubmodule.lean (product families).

*Needs:* 8.2, 9.1; EntropyProfilesAndGaussianModels 1.2.

Route: the symmetric group on the 2^j positions acts transitively on the samples, since two samples have the same multiset of points, and the maps ω ↦ [ω]_(Y_m) are equivariant. Y_0 ≤ π_I makes the trace of Y_0 on the cube the equality, so [ω]_(Y_0) determines ω, and [ω]_(⊤) takes one value. The map from the values of [·]_(Y_r) to those of [·]_(Y_(r+1)) is equivariant between transitive sets, so all its fibres have one size n_r, the quotient of the two numbers of values. Enumerate each fibre and let e(ω)_r be the index of [ω]_(Y_r) in its fibre over [ω]_(Y_(r+1)); downward induction from Y_q = ⊤ gives the equivalence.

**Checks.**

- I = {0}, j = 1, q = 1 and the chain ⊥ ≤ ⊤: n_0 = 2 and e is a bijection from the two samples onto {0, 1}. At j = 2 there are C(4, 2) = 6 samples and n_0 = 6.
- *Degenerate.* q = 0 forces Y_0 = ⊤ ≤ π_I, which happens only for I empty, with one sample.

### 9.4 Exact value of a pair contraction of product families

Prove: let n_r ≥ 1 (r < q) be integers, p₀, p₀′, p_r, p′_r points of ℝ² and c, c′, s real. For every flat F over K, the pair contraction at height s of the product family (n, p₀′, p′, c′) as rows and the product family (n, p₀, p, c) as columns has

    Φ_F = c′ + c + Σ_r (W(p₀, p_r, p₀′ + (0, s), p′_r + (0, s)) − s)·log n_r.

Locator: AAC26, FE/SumEqSubmodule.lean, FE/TagCondition.lean.

*Needs:* 2.1, 2.3(b), 4.3, 7.2(b), 7.4, 8.3, 9.3.

Route: the tensor of the contraction is the indicator that the letters at p₀ and p₀′ + (0, s) agree and that, for every r, the letters at p_r and p′_r + (0, s) agree with the r-th component of that letter. A leg at p₀ with alphabet ∏_r {0, …, n_r − 1} groups like q legs at p₀, so by (group) the tensor has the value of the Kronecker product over r of the four-leg equality tensors Δ(n_r) at p₀, p_r, p₀′ + (0, s), p′_r + (0, s), padded by one-letter legs. (mul) and 2.3(b) with 4.3 give the value Σ_r W(four points)·log n_r, and Φ_F is this value plus the constant c + c′ − s·Σ_r log n_r, by 7.2(b) and 7.4, the weights being 0.

**Checks.**

- *Four equal points.* If all four points of every r coincide, W = 0 and Φ_F = c + c′ − s·Σ_r log n_r: the tensor sits at one point, of value 0.
- *The unit square.* q = 1, p₀ = p₀′ = (0, 0), p₁ = p′₁ = (1, 0) and s = 1: the four points are the corners of the unit square, W = 2, and Φ_F = c + c′ + (2 − 1)·log n₁.

### 9.5 The Gaussian pair limit

Prove: let n_r(j) ≥ 1 (r < q, j ∈ ℕ) be integers with log n_r(j)/2^j → ρ_r > 0. For ξ ∈ ℝ^q let P_j(ξ) be the product family for n(j) with p₀ = (−w_j^(1/2), 0), p_r = (w_j·ξ_r/ρ_r^(1/2), 0) and constant −(w_j/2)·Σ_r (ξ_r/ρ_r^(1/2))·log n_r(j) − (w_j^(1/2)/2)·Σ_r log n_r(j). Then for all ξ, ζ ∈ ℝ^q and every flat F over K, the exponential value e_1 of the pair contraction at height 1 of P_j(ζ) as rows and P_j(ξ) as columns tends to exp(‖ξ − ζ‖²/2) as j → ∞. Not stated in the Lean file (Conventions, "Formal statements").

Locator: AAC26, FE/TagCondition.lean (the families P_j(ξ) and the limit), FE/ExpNonnegRangeCons.lean.

*Needs:* 3.4, 9.4; Mathlib `Filter.Tendsto`, `Real.sqrt`.

Route: apply 9.4 with s = 1. Put a_r = w_j·ξ_r/ρ_r^(1/2) and b_r = w_j·ζ_r/ρ_r^(1/2). For large j, a_r and b_r exceed −w_j^(1/2), since w_j → 0, so the four points (−w_j^(1/2), 0), (a_r, 0), (−w_j^(1/2), 1), (b_r, 1) span a trapezoid with parallel sides of lengths a_r + w_j^(1/2) and b_r + w_j^(1/2). By 3.4, W = (a_r + b_r + 2·w_j^(1/2) + 1 + (1 + Δ_r²)^(1/2))/2 with Δ_r = a_r − b_r. The constants cancel every term except Σ_r ((1 + Δ_r²)^(1/2) − 1)/2·log n_r(j). Since w_j² = 2/2^j and log n_r(j)/2^j → ρ_r, this tends to Σ_r (ξ_r − ζ_r)²/2.

**Checks.**

- *The cancellation.* For j = 8, ρ₀ = 0.9, ξ = 0.7, ζ = −0.3 and log n₀ = 0.9·2^8: W of the trapezoid is 1.318101 both as half its perimeter and by the integral of 3.4, and the sum of the constants and (W − 1)·log n₀ is 0.498920, equal to ((1 + Δ²)^(1/2) − 1)/2·log n₀, against the limit 0.5.
- *Convergence.* For q = 1, ξ − ζ = 1 and n₀(j) = 2^(2^j), so ρ₀ = log 2, the value of e_1 is 1.6149, 1.6397, 1.6481 and 1.6487 at j = 4, 6, 10 and 14, against exp(1/2) ≈ 1.6487.
- *Degenerate.* For ξ = ζ, Δ_r = 0 and e_1 = 1 for every large j.

### Examples

Samples of length 2 and 4 on one coordinate; one-step paths; trapezoids at heights 0 and 1.

### Dependencies

9.1 uses EntropyProfilesAndGaussianModels 1.1, 1.2 and 3.1 and LargeDeviations 6.1. 9.2 uses 8.2, 9.1 and EntropyProfilesAndGaussianModels 4.1 and 4.3. 9.3 uses 8.2, 9.1 and EntropyProfilesAndGaussianModels 1.2. 9.4 uses 2.1, 2.3, 4.3, 7.2, 7.4, 8.3 and 9.3. 9.5 uses 3.4 and 9.4.

## Downstream consumers

- *GaussianModelsFromPlanarPricesPartII*, the continuation of this roadmap, builds the limit functional of a flat, its realisation, ℓ-adically smoothed values, the product-formula inequality, the sandwich theorem, prime functionals and the binary Gaussian model on it. It uses 2.3, 3.3, 4.3, Layer 6 (near-minimality 6.3 being the only way minimality enters it), Layer 7, 8.1, 8.5, 8.6, 9.3 and 9.5.
- *ArithmeticGaussianGeometriesPartII* uses the definition of a certificate (6.2) and its construction from an arithmetic geometric price (6.4, 6.5) for the existence of an arithmetic Gaussian geometry.
- *RankDimensionComparisonAndPrimeVanishingPartIII* takes the existence of a certificate (6.5) as the root input of its chain.
- The roadmaps that need a binary Gaussian model, among them ArithmeticGaussianGeometries, depend on this one through the binary Gaussian model of GaussianModelsFromPlanarPricesPartII.

Results here complete statements of earlier roadmaps, which do not depend on this one. SpectralPointsOfPlacedTensors 8.3 characterises the shared-bit price of a price system on a convex set as W when it is jointly convex; by 4.2 every price system over any field on a real inner product space with the Euclidean distance is jointly convex, so its shared-bit price is W (4.3). SpectralPointsOfPlacedTensors and ArithmeticTensorPricesPartII list insertion of a party on a segment and the curvature of price spaces as owned by no roadmap; through 2.2 they are 5.1 and 5.3 here for every price system.

## Scope and ownership

This roadmap owns:

- placed tensors in leg form: equality tensors on legs, integral tensors, integer restrictions, polynomial degenerations and their groupings (Layer 1);
- tensor valuations, their shared bit and pair distance, the dictionary with price systems and the laws in natural units (Layer 2);
- flats on real inner product spaces, their compactness, similarities, the mirror flat, the integral form of W in the plane and the flats of geometric prices (Layer 3);
- joint convexity and translation invariance of tensor valuations and flats, and the shared bit of a flat (Layer 4);
- the extension theorem below convex combinations of pull-backs, and the CN inequality for tensor valuations (Layer 5). 5.2 is the conclusion of step 2 of the route of ArithmeticTensorPricesPartII 6.2 and belongs with that section; it is stated here because 5.3 needs it as a statement;
- S-adic approximations, Liouville flat certificates, near-minimality, the certificate of an arithmetic geometric price and the existence of a certificate (Layer 6);
- leg valuations, type classes, weighted type-class values and placed weighted tensors (Layer 7);
- local restriction, planar tensor families, contractions and their laws (Layer 8);
- uniform dyadic samples, the counts λ_j, the family of a path, product families, the product decomposition of samples, the exact value of pair contractions and the Gaussian pair limit (Layer 9).

It adds one section to ArithmeticTensorPrices, at the end of its Layer 9: §9.4, the converse of 9.3(b) there (Exact supplier contracts below).

SpectralPointsOfPlacedTensors and ArithmeticTensorPricesPartII list insertion of a party on a segment and the curvature of price spaces for price systems as owned by no roadmap (their Scope and ownership). They are owned here, as 5.1 and 5.3, in the language of tensor valuations, which is that of price systems by 2.2.

Not in this roadmap:

- the limit functional of a flat, its realisation, ℓ-adically smoothed values, the product-formula inequality, the sandwich theorem, prime functionals and the binary Gaussian model: GaussianModelsFromPlanarPricesPartII;
- the finite-test functionals of the source development, stated by neither part;
- the source's route to a certificate through a lower bound for dyadic four-cycle tensors against contractions of tables with entries 0 and ±1, a tensor valuation on four labels monotone for a two-error comparison that violates the four-point condition, and a minimal flat with the same monotonicity (TV/DyadicCycleApproximation, TV/LiouvilleFlats). Its counterparts are ArithmeticTensorPrices 4.1 and ArithmeticTensorPricesPartII 8.1–8.2, named for comparison; no equivalence is asserted, and 6.5 reaches a certificate through 6.4 instead.

Stated elsewhere and used here, not restated:

- SpectralPointsOfPlacedTensors: grouping (1.1), labels and wires (1.2), placed tensors (1.3), the restriction calculus (1.4), multiplexing (1.5), degenerations (3.4), prices, the normalisation lemma, their laws and subset normalisation (4.1–4.4), price systems (5.1), intersecting submodularity and the shared-bit laws (7.1–7.4), W (8.1) and the five laws (8.3).
- ArithmeticTensorPrices: soft maxima (8.1), local and geometric prices (8.4, 8.5), the price system of a local price for the trivial absolute value (9.3), price systems as local prices for the trivial absolute value (§9.4) and the height inequality (11.1).
- ArithmeticTensorPricesPartII: joint convexity and translation invariance of local prices (1.1, 1.2), the wire laws and the tensor-free metric theorem (6.1, 6.2) and arithmetic geometric prices (9.2).
- EntropyProfilesAndGaussianModels: the binary alphabet, partitions and coordinate partitions (1.1, 1.2), entropies of partitions (3.1) and filtrations (4.1–4.3).
- LargeDeviations: the method of types (6.1). IntegralGeometryOfConvexBodies: the surface area in dimension 2 (1.4). MeanWidthAndCauchyFormulas: Cauchy's perimeter formula (4.3). CATZeroSpaces: the CN inequality (1.1).

Nearby objects. Neither Mathlib nor Tau Ceti has tensor valuations, price systems or flats in this sense. The flats here are not flat modules (Mathlib `Module.Flat`), and leg valuations are not valuations of rings (Mathlib `Valuation`). The type classes of 7.2 are those of the method of types (LargeDeviations 6.1), taken leg by leg. The intersecting submodular functions of 2.3(c) are those of SpectralPointsOfPlacedTensors 7.1. Busemann convexity and the crossing inequality are those of ArithmeticTensorPricesPartII 6.1, and the CN inequality that of CATZeroSpaces 1.1, applied here to functions of pairs on finite sets.

## Exact supplier contracts

### From Mathlib

- `Analysis/Convex/Function.lean`: `ConvexOn`, in 4.2; `Analysis/Convex/Hull.lean`: `convexHull`, in the Lean form of W (Conventions).
- `Topology/Compactness/Compact.lean`: `isCompact_univ_pi` (Tychonoff's theorem), in 3.2, 5.1 and 5.3; `Topology/Defs/Induced.lean`: `TopologicalSpace.induced`, the topology of pointwise convergence on flats, in 3.1 and 6.2.
- `Order/Filter/Ultrafilter/Defs.lean`: `Ultrafilter`, in 5.1; `Order/Filter/Defs.lean`: `Filter.Tendsto`, in 9.5, and `Filter.Frequently` ("for infinitely many m"), in 6.1.
- `Analysis/InnerProductSpace/PiL2.lean`: `EuclideanSpace`, the plane `EuclideanSpace ℝ (Fin 2)`, and `stdOrthonormalBasis`, in the Lean form of W; `Analysis/InnerProductSpace/OfNorm.lean`: `InnerProductSpace.ofNorm` (a norm satisfying the parallelogram identity comes from an inner product), in 5.2.
- `Algebra/Module/Equiv/Basic.lean`: `LinearEquiv.smulOfNeZero`, the dilation of positions, in the Lean form of positive homogeneity (3.1).
- `MeasureTheory/Integral/IntervalIntegral/Basic.lean`: `intervalIntegral`, in 3.4.
- `Data/Nat/Choose/Multinomial.lean`: `Nat.multinomial`, `Finset.sum_pow_eq_sum_piAntidiag` (the multinomial expansion), in 7.2 and 8.5.
- `Data/Nat/Prime/Defs.lean`: `Nat.Prime`, in 6.1 and 6.2; `RingTheory/IntegralClosure/IsIntegral/Defs.lean`: `IsIntegral`, integrality over ℤ, in 6.1–6.4.
- `Algebra/Order/AbsoluteValue/Basic.lean`: `AbsoluteValue.trivial`; `NumberTheory/NumberField/InfinitePlace/Basic.lean`: `NumberField.InfinitePlace`; `RingTheory/DedekindDomain/Ideal/Lemmas.lean`: `IsDedekindDomain.HeightOneSpectrum`; used through ArithmeticTensorPrices in 3.5 and 6.4.
- `Matrix`, `Polynomial`, `Polynomial.coeff`, in 1.1; `WithBot`, `Real.log`, `Real.exp`, `Real.sqrt`.

### From Tau Ceti

- `TauCeti/LinearAlgebra/CoordTensor/Basic.lean`: `TauCeti.CoordTensor`, the carrier of tensors through SpectralPointsOfPlacedTensors (Conventions), and `TauCeti.CoordTensor.restrictLE`, restriction, in the Lean form of 2.1.
- `TauCeti/LinearAlgebra/Matrix/Kronecker/Pi.lean`: `Matrix.kroneckerPi`, the Kronecker product of one matrix per site, in the restated restrictions over a valuation ring.
- `TauCeti/Geometry/Euclidean/IntegralGeometry/IntrinsicVolume.lean`: `TauCeti.intrinsicVolume`, in the Lean form of W (SpectralPointsOfPlacedTensors 8.1).
- `TauCeti/NumberTheory/NumberField/Global/Places/Basic.lean`: `TauCeti.GlobalNumberFields.normAbs`, the degree-normalised absolute value at a place, in the height inequality (ArithmeticTensorPrices 11.1), used in 6.4.

### From TauCetiRoadmap.SpectralPointsOfPlacedTensors

- Conventions: coordinate tensors, formats, ≈, the grouping order, sites as a pseudometric space; used in the Conventions here.
- 1.1: grouping along maps of party types, its functoriality and its restriction matrices; used in 1.2 and 2.2.
- 1.2: labels Δ_S(q) and wires E_ab(q); used in 1.2 and 2.2.
- 1.3: placed tensors, grouped tensors, products and ordinary sums of placed tensors; used in 1.2 and 2.2.
- 1.4: the restriction calculus; used in 1.1 and 5.1.
- 1.5: multiplexing; used in 5.1.
- 3.4: degenerations and their bound at spectral points; used in 1.1, 1.2 and 2.3.
- 4.1–4.4: prices, the normalisation lemma, the laws of a price (labels, tree bound, transport, one-site tensors) and subset normalisation with ordinary sums; used in 2.2 and 2.3.
- 5.1: price systems, their extensionality and their laws; used in 2.2 and 2.3.
- 7.1–7.4: intersecting submodularity, monotonicity, the copying inequality, intersecting submodularity of the shared-bit price and the triangle bound; used in 2.3.
- 8.1: W of finite point sets, its integral formula and its values on segments and triangles; used in the Conventions, 3.4 and 4.3.
- 8.3: the five laws characterise W; used in 4.3.

### From TauCetiRoadmap.ArithmeticTensorPrices

- Conventions: integral restrictions over a subring; used in 1.2.
- 8.1: soft maxima, nondecreasing in the width; used in 5.1 and 8.5.
- 8.2, 8.3: block families and flexible prices, in the Lean form of geometric prices (6.4).
- 8.4: width functions and local prices; used through §9.4 in 4.1 and 4.2.
- 8.5: geometric prices; used in 3.1, 3.5 and 6.4.
- 9.3(b), (c): the price system of a local price for the trivial absolute value, and for a geometric price its Euclidean wire pseudometric and shared-bit price V₁; used in 3.5.
- 11.1: the height inequality; used in 6.4.
- §9.4 *Price systems as local prices*, the section at the end of its Layer 9 ("Laws of local prices"); used in 4.1 and 4.2. For a price system H on a pseudometric space (X, d) over a field K, with shared-bit price δ, the function equal to H on nonzero placed tensors and to −∞ at zero tensors is a local price for the trivial absolute value of K at the width function δ, whose pair values are δ({a, b}) = d(a, b).

### From TauCetiRoadmap.ArithmeticTensorPricesPartII

- 1.1: joint convexity of local prices in the placement, and its API on real normed spaces; used in 4.1 and 4.2.
- 1.2(a): translation invariance of local prices whose width has the norm distance as pair values; used in 4.2.
- 6.1: Busemann convexity and the crossing inequality of wire pseudometrics of prices over every field; used in 5.2 and 5.3.
- 6.2: the hypotheses of the tensor-free metric theorem and steps 1–2 of its route; used in 5.2.
- 9.2(b): for every number field, a geometric price with the height inequality; used in 3.5 (Checks) and 6.5.
- The Lean forms of moving sites along a bijection and of geometric prices in its companion file, restated here as `moveSites` and `IsGeometricPrice` (Conventions, "Formal statements").

### From TauCetiRoadmap.EntropyProfilesAndGaussianModels

- 1.1: the binary alphabet, its sample space and the extension by zero; used in Layer 9.
- 1.2: partitions, coordinate partitions π_I and supports; used in 9.1 and 9.3.
- 3.1: the entropy H_I of a partition, in nats; used in 9.1.
- 4.1, 4.3: paths, finitely supported filtrations and their supports; used in 9.2. 4.2: the one-step path, in a Check of 9.2.

### From TauCetiRoadmap.IntegralGeometryOfConvexBodies

- 1.4: `surfaceArea_eq` (twice V_(d−1) is the boundary measure of a convex body with interior); used in 3.4 for d = 2.

### From TauCetiRoadmap.MeanWidthAndCauchyFormulas

- 4.3: Cauchy's perimeter formula `euclideanHausdorffMeasure_frontier_eq`, an alternative route in 3.4.

### From TauCetiRoadmap.LargeDeviations

- 6.1: the method of types `log_measure_empiricalMeasure_eq` (the probability of a type class for a finite alphabet); used in 9.1 and 8.5.

### From TauCetiRoadmap.CATZeroSpaces

- 1.1: the CN inequality (`isCATZeroSpace_tfae`), whose form 5.2 and 5.3 state for functions of pairs.

## References

- [AAC26] L. Alpöge, A. V. Sutherland (readable edition), *Readable edition of the Alpöge–Anonymous–Claude Lean proofs*, project 11-abc-roth-subspace-class-groups, GitHub repository AndrewVSutherland/alpoge-anon-claude, commit 91ea0fd, 2026; machine-written Lean development, unrefereed, Apache-2.0. The folders cited are listed in the Conventions.
