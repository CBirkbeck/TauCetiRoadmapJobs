# Roadmap: arithmetic tensor prices, part II

**Summary.** ArithmeticTensorPrices defines flexible, local and geometric prices of placed tensors and the arithmetic predicates of one price over a number field: the archimedean obstruction, the height inequality, samples and the product formula. It constructs no geometric price. This roadmap develops those prices further and proves that geometric prices with all the arithmetic predicates exist.

The headline statements:

- *Convexity in the placement.* A local price for a nonarchimedean absolute value at a width function W is jointly convex along every motion of the legs along which W of each moved pair scales linearly. On a real normed space whose width function has pair value ‖a − b‖, local prices are convex and translation invariant, and geometric prices are subadditive in the placement.
- *Implications.* For a local price H of the trivial absolute value of a number field, at any width function: the archimedean obstruction at any fixed rates implies the height inequality. A geometric price with the height inequality, bounded by the upper price over ℂ on integer tensors, satisfies the product formula. The product formula passes to subfields and, by an ultralimit, to one price over every algebraic field of characteristic 0.
- *Duality and the crossing rule.* ⪯₂ is transitive, and on 0/1 tensors it is dual to the modular functionals defined here. Tree-like modular functionals, or tree-like spectral points over ℚ, would give the two-error crossing rule.
- *Wire geometry.* Wire pseudometrics of prices over every field are Busemann convex and satisfy a crossing inequality that ℓ¹ distances fail. A closed class of such pseudometrics that contains a non-tree member contains every finite Euclidean planar configuration.
- *Existence.* The two-error crossing rule fails. There is a geometric price over ℂ with a height obstruction, and over every number field one geometric price has the obstruction at all rates, the height inequality, the bound by the upper price, the product formula, placewise choice and residue recovery. Over every field of characteristic 0 the crossing tensor has no cheap resolutions.

The roadmap sits on ArithmeticTensorPrices and SpectralPointsOfPlacedTensors, with AsymptoticSpectra (Strassen duality), CATZeroSpaces (Busemann convexity, normed spaces), GlobalNumberFields and SubspaceTheorem (places above a place). Its routes follow the formal library OAI26lib, to the depth each section records.

Layer guide. Layer 1 treats local prices as functions of the placement, and residue prices. Layer 2 relates the arithmetic predicates of one price and moves them between fields. Layers 3 and 4 give placewise choice, residue recovery and means of samples. Layer 5 treats ⪯₂ on many parties and the crossing rule on four, and Layer 6 the wire geometry of prices. Layer 7 routes wires from grids of triangle labels and proves the conditional robust two-error bound. Layer 8 proves the existence statements on four parties and in the plane, and Layer 9 the arithmetic ones.

## Conventions

- **Inherited notation.** Placed tensors, labels Δ_S(q), wires E_ab(q), restriction ≤, ≈, ⊕, ⊗, prices, spectral points, price systems, wire systems, supplies, the upper price UP and widths of sets are those of SpectralPointsOfPlacedTensors (Conventions, 1.1–1.4, 4.1, 5.1, 6.1). Flexible, local and geometric prices, width functions, soft_w, block families, places, n_v, ‖·‖_w, arch, integral tensors, P-closeness, dyadic heights, ⪯₂, modular prices, terms of height C, the two-error crossing rule, block discounts, the archimedean obstruction, the height inequality, samples and the product formula are those of ArithmeticTensorPrices (Conventions, 3.1, 4.1–4.2, 5.1, 7.1, 8.1–8.5, 11.1, 12.1). V₁(S) is the first intrinsic volume of the hull of a finite S in a real inner product space (SpectralPointsOfPlacedTensors 8.1).
- **Units.** Logarithms are to base 2 and prices are in bits, except in 3.1–3.3 and 4.2–4.3, which keep the natural-unit constants of their route. There H_e = (ln 2)·H, logarithms are natural, and a one-sided price is in nats.
- **Rates.** A flexible price for the trivial absolute value of a number field has the obstruction at rates (α, γ) at T if it has the archimedean obstruction of ArithmeticTensorPrices 11.1 at T at rates (α, γ). It has the obstruction at natural rates if it has it at rates (log₂ e, log₂ e) at every nonzero integral T. The obstruction at rates (α, γ) implies the obstruction at rates (α′, γ′) whenever α′ ≥ α and γ′ ≥ γ, since every decomposition admitted at the larger rates is admitted at the smaller ones.
- **Upper prices over ℂ.** UP_ℂ is the upper price of SpectralPointsOfPlacedTensors 6.1 over ℂ. A tensor with entries in ℤ is a tensor over every field, so UP_ℂ(T) is defined for it whatever field T is read over. For a subfield K of ℂ and a tensor T over K, UP_ℂ(T) ≤ UP_K(T), because restrictions over K are restrictions over ℂ.
- **Modular functionals.** These are defined in 5.2. Every modular price of ArithmeticTensorPrices 4.2, restricted to nonzero tensors with entries 0 and 1, is a modular functional. The statements of Layers 5 and 8 about modular objects are stated for modular functionals, because the library's separation and existence steps produce functionals on 0/1 tensors and no extension to all rational tensors.
- **Reading the library.** OAI26lib uses natural logarithms. The translations used below are as follows; each is checked where it is used.
  - Its prices are in nats.
  - Its soft maximum at w is the soft_w of ArithmeticTensorPrices 8.1 with e in place of 2.
  - Its flexible and local prices on an arbitrary site type are those of ArithmeticTensorPrices 8.3–8.4.
  - Its homogeneous plane prices for the trivial absolute value at the Gaussian width √(2π)·E[max_(x∈S)⟨g, x⟩] are the geometric prices of ArithmeticTensorPrices 8.5. That width is V₁(S): for a pair it is ‖a − b‖, and in general it is π times the mean of the support function over the circle.
  - Its upper price TP is UP_ℂ.
  - Its purely archimedean obstruction is the obstruction at natural rates.
  - Its samples and product formula are those of ArithmeticTensorPrices 12.1.
  - Its modular-mode simulations of 0/1 objects are the comparison ⪯₂ (5.2).
  - Its robust bound has integer errors (7.2).

  Module paths are under lean/OAI/NumberTheory unless they say otherwise.
- **Junk values.** As in ArithmeticTensorPrices (Conventions): prices of Layers 1–4 and 9 take −∞ exactly at zero tensors, and they are read with the value 0 there where a price or price system of SpectralPointsOfPlacedTensors is meant.
- **Sources and depth.** Every statement below has its route written here. Where the route follows OAI26lib, the section says how deeply the library was followed: "in full" means the route is written out here step by step; "at head level" means the decomposition into lemmas and their statements were read and checked, but not the proofs of the lemmas; "as a statement" means only the statement was read. The library is machine-written and unrefereed. ATG, ACT and OAI26 are unrefereed manuscripts. They are cited only as analogues, and no statement rests on them. FritzVS2 is a lead for 5.2.

## Layer 1: Local prices in the placement

### 1.1 Joint convexity

Prove: let F be a local price for a nonarchimedean absolute value v on a field A at a width function W on a set X (ArithmeticTensorPrices 8.4). Let T be a nonzero tensor, t ∈ [0, 1], and x, y, z placements of the legs of T in X. Suppose that W({x_i, z_i}) = t·W({x_i, y_i}) and W({z_i, y_i}) = (1 − t)·W({x_i, y_i}) for every leg i of dimension at least 2. Then F(T; z) ≤ (1 − t)·F(T; x) + t·F(T; y). Locator: OAI26lib, ExtendedRiemannHypothesis/Price/Joint/Split.lean (Price.real_between), with Joint/Coupling.lean, Joint/Cut.lean and Joint/Exterior.lean.

*Needs:* ArithmeticTensorPrices 8.1–8.4, 9.1, 9.2; SpectralPointsOfPlacedTensors 1.2, 1.4.

Route:

1. *Reduction to one leg.* Separate convexity, one leg at a time, gives joint convexity by an abstract coupling lemma. Bound the four corner values of a pair of moving legs, then iterate over the legs. Only the two displayed identities for W are used, leg by leg.
2. *One moving leg.* Replace T by T^⊗n, which multiplies F by n and keeps the identities for W. Then the folding cost W(S)·log₂ 2 of a sum of two summands is small against n. Split off the moving leg through an identity wire, and add a large auxiliary wire between x_i and y_i.
3. *Dichotomy.* If the price difference is at least W({x_i, y_i}) times the log-dimension of the leg, the moving-leg bound (ArithmeticTensorPrices 9.2(c)) gives the inequality. Otherwise use the exterior decomposition of the doubled wire into two cut summands. By the sum bound with m = 2 (ArithmeticTensorPrices 9.2(a)) one summand stays expensive, and placing its output along the segment gives one of two shifted affine bounds.
4. Let n → ∞.

Depth: at head level (the coupling lemma and the dichotomy step were read as statements with their assembly).

API, proved here:

- On a real normed space E with a width function W whose pair value is W({a, b}) = ‖a − b‖, every local price is convex in the placement: the hypothesis holds for z = (1 − t)x + t·y.

**Checks.**

- *Wires.* For a geometric price, F(E_ab(q); z) = ‖z_a − z_b‖·log₂ q, and the inequality is ‖(1 − t)(x_a − x_b) + t(y_a − y_b)‖ ≤ (1 − t)‖x_a − x_b‖ + t‖y_a − y_b‖. For x_a = (0, 0), x_b = (1, 0), y_a = (0, 0), y_b = (0, 1) and t = 1/2 this reads √2/2 ≈ 0.707 ≤ 1.
- *Degenerate.* For t = 0 or t = 1 the hypothesis forces W({x_i, z_i}) = 0 or W({z_i, y_i}) = 0, and the statement is the moving-leg bound with zero cost.

### 1.2 Translation invariance and subadditivity

Prove:

- (a) Let E be a real normed space and W a width function on E with W({a, b}) = ‖a − b‖ for all a, b. Every local price F at W, for a nonarchimedean absolute value, satisfies F(T; x + c) = F(T; x) for every placement x and every c ∈ E. This applies to V₁ on every real inner product space (SpectralPointsOfPlacedTensors 8.1).
- (b) A geometric price H (ArithmeticTensorPrices 8.5) satisfies H(T; x + y) ≤ H(T; x) + H(T; y).

Locator: OAI26lib, ExtendedRiemannHypothesis/Price/Joint/Convex.lean (translation, continuity of the price in the placement), proved there for plane prices.

*Needs:* 1.1; ArithmeticTensorPrices 8.5, 9.1, 9.2(c).

Route:

1. *Continuity.* Moving a leg of dimension q from a to b changes F by at most ‖a − b‖·log₂ q in either direction (ArithmeticTensorPrices 9.2(c)). So F(T; ·) is Lipschitz in the placement.
2. *One-sided translation.* For t ∈ (0, 1] put y_i = c/t for every leg. Then (1 − t)x + t·y = (1 − t)x + c. The hypothesis of 1.1 holds: ‖x_i − ((1 − t)x_i + c)‖ = t‖x_i − c/t‖ and ‖(1 − t)x_i + c − c/t‖ = (1 − t)‖x_i − c/t‖. So F(T; (1 − t)x + c) ≤ (1 − t)F(T; x) + t·F(T; y).
3. With all legs at one point, F(T; y) is the entry size e_v(T), and e_v(T) ≤ F(T; x) by the entry bound (ArithmeticTensorPrices 9.1). Hence F(T; (1 − t)x + c) ≤ F(T; x). Let t → 0 by step 1, and apply the result to −c as well.
4. (b) H(T; x + y) = 2·H(T; (x + y)/2) by homogeneity, and 1.1 at t = 1/2 gives at most H(T; x) + H(T; y).

Depth: in full.

**Checks.**

- *The norm hypothesis is needed.* A cut price on ℝ² across the half-plane A = {p : p₁ < 0} (ArithmeticTensorPrices 8.4) gives E_ab(2) with a = (−1, 0) and b = (1, 0) the value g. Translated by c = (2, 0), it gives the value 0.
- *Subadditivity on a wire.* For E_ab(q) the statement is the triangle inequality ‖(x_a + y_a) − (x_b + y_b)‖ ≤ ‖x_a − x_b‖ + ‖y_a − y_b‖. With x as in 1.1 and y_a = (0, 0), y_b = (0, 1): √2 ≈ 1.414 ≤ 2.

### 1.3 Tangent prices and residue prices

Prove: let v be a nonarchimedean absolute value on a field A and F a local price for v on ℝ² at V₁. Let R be a commutative ring, ι : R → A a ring homomorphism with v(ι(r)) ≤ 1 for all r, and j : R → k a surjection onto a field with j(r) = 0 exactly when v(ι(r)) < 1. Then there is a geometric price J over k with J(j(T); x) ≤ F(ι(T); x) for every tensor T over R and every placement x. J(j(T); x) is the limit of F(ι(T); a·x)/a as a decreases to 0. Locator: OAI26lib, ExtendedRiemannHypothesis/Price/Tangent.lean and Residue.lean.

*Needs:* 1.1; ArithmeticTensorPrices 8.1, 8.3–8.5, 9.1, 9.2.

Route:

1. *Monotone rate.* Put f(a) = F(ιT; a·x) for a ≥ 0, where 0·x places every leg at the origin. 1.1 with the collapsed placement, a·x and b·x shows that f is convex on [0, ∞). Moreover f(0) = e_v(ιT) ≤ 0, since ιT has v-integral entries. So f(a)/a is nondecreasing, and its limit as a ↓ 0 exists in ℝ ∪ {−∞}.
2. *Values.* If j(T) ≠ 0, some entry of ιT has absolute value 1, so f ≥ e_v(ιT) = 0 and the limit is ≥ 0. If j(T) = 0, then f(0) < 0 and the limit is −∞.
3. *Descent.* If T and T′ have j(T) = j(T′), then j(T − T′) = 0. The sum bound gives f_T′(a) ≤ soft_(a·V₁(S))(f_T(a), f_(T′−T)(a)), and soft_(aw)(c)/a = soft_w(c/a) (ArithmeticTensorPrices 8.1). In the limit the right side tends to soft_w(J, −∞) = J, so the limit depends only on j(T). Define J on tensors over k through lifts.
4. *Laws.* Lift k-matrices to R-matrices; their images under ι have v-integral entries. Lift block families entrywise, with 0 lifted to 0, which keeps supports. Lift nonzero scalars to elements r with v(ι(r)) = 1. Then additivity, invariance under nonzero scaling, monotonicity under restriction, the direct-sum law and positive homogeneity pass to the limit.

Depth: in full for the route above; the library's descent of the limit to residue tensors was followed at head level.

**Checks.**

- *Forced values.* Take A = ℚ, v = |·|₃, R = ℤ, k = 𝔽₃, two sites at distance 1 and T = diag(1, 3). ArithmeticTensorPrices 10.2(a) gives f(a) = a·log₂(1 + 3^(−1/a)). The rate f(a)/a is 0.415 at a = 1, 0.152 at a = 1/2 and 0.0177 at a = 1/4. It tends to 0 = J(diag(1, 0)), which is 1·log₂ of the rank 1.
- For T = diag(1, 4), f(a)/a = 1 for every a, and J(diag(1, 1)) = 1 = log₂ 2.
- *The hypothesis on j is needed.* Take R = ℤ, v = |·|₃ and j the reduction onto 𝔽₂, so j(3) = 1 ≠ 0 while v(3) < 1. For the scalar 3 the rate is log₂|3|₃/a = −1.585/a, which tends to −∞ although j(3) ≠ 0.

### Examples

Wires and translated cut prices in ℝ²; the tangent price of diagonal matrices over ℤ at 3.

### Dependencies

1.1 uses ArithmeticTensorPrices 8.1–8.4, 9.1, 9.2 and SpectralPointsOfPlacedTensors 1.2, 1.4. 1.2 uses 1.1 and ArithmeticTensorPrices 8.5, 9.1, 9.2. 1.3 uses 1.1 and ArithmeticTensorPrices 8.1, 8.3–8.5, 9.1, 9.2.

## Layer 2: The arithmetic predicates of one price

### 2.1 Obstruction implies the height inequality

Prove: let K be a number field, X a set, W a width function on X, H a local price for the trivial absolute value of K at W, and α, γ > 0. If H has the obstruction at rates (α, γ) at every nonzero integral tensor, it satisfies the height inequality (ArithmeticTensorPrices 11.1). In particular a geometric price with the obstruction at natural rates satisfies the height inequality. Locator: OAI26lib, ExtendedRiemannHypothesis/Price/Height/Obstruction.lean (archOnly_height), with Height/Arithmetic.lean and Height/Amp.lean.

*Needs:* ArithmeticTensorPrices 2.1, 2.3, 2.5, 8.1, 9.1, 9.2(a), 11.1.

Route. Suppose the height inequality fails at T. Then for some finite s, reals a_v and δ > 0 the hypothesis holds for infinitely many n, while Σ_(v∈s) n_v·a_v + arch(T) < 0.

1. *Gluing.* Combine the approximants Z_v at one large n as Z = Σ_v λ_v·Z_v. The scalars λ_v ∈ K come from strong approximation (ArithmeticTensorPrices 2.5). Near v, λ_v is close to 1; at the other places of s, and at the finitely many other finite places where some Z_v has a denominator, it is small enough to cancel the Z_v there. Then H(Z) ≤ n(H(T) − δ) + W(S)·log₂ #s. Also |(T^⊗n − Z)_x|_v ≤ 2^(n·a_v) up to a constant factor at v ∈ s, and T^⊗n − Z is integral at the other finite places. Only the archimedean size of Z is lost. So T′ = T^⊗n and Z have a price gap g = nδ − O(1), finite-place rates n·a_v and archimedean rates n·log₂‖T‖_w, whose weighted mean is negative.
2. *Stability.* If H(Z) ≤ H(T′) − g with g > W(S), then H(T′ − Z) lies within W(S) of H(T′), by the sum bound with m = 2.
3. *Finite-place amplification.* For a threshold θ ∈ (0, 1), expand (T′)^⊗m = ((T′ − Z) + Z)^⊗m. The words with at least θm factors T′ − Z form the new error, and the others the new cheap part. The cheap part has price gap at least m once 2W(S) + 1 ≤ θg. The rates change by at most θ·|rate| per factor, using that T′ is integral. The archimedean size of the cheap part is at most exponential in m.
4. *Rescaling and archimedean amplification.* By small scalars (ArithmeticTensorPrices 2.3), some c ∈ K makes c·((T′)^⊗m − Z′) integral while c·(T′)^⊗m is archimedean-small. That costs a constant depending on K. Then U = c·((T′)^⊗m − Z′) is a nonzero integral tensor. Expand U^⊗k = (c(T′)^⊗m − cZ′)^⊗k and split it again by a second threshold: words with many factors c(T′)^⊗m are archimedean-small, and the rest is cheap. For large n and m the archimedean rate and the price saving per factor exceed α and γ, so U violates the obstruction at rates (α, γ).

Generality. The route uses only invariance under nonzero scaling, additivity under ⊗, monotonicity under restriction and the sum bound at W. So it holds for local prices at any width function on any set of sites. The fixed rates of the library (one nat for each) are absorbed by the amplifications, so any fixed α, γ > 0 work.

Depth: at head level (Gluing, stability, both amplifications and the assembly read as statements, with the rate bookkeeping checked).

**Checks.**

- *A scalar at one place.* K = ℚ, T = 3 with its one leg at one site, s = {3}. Every nonzero Z has H(Z) = 0 > n(H(3) − δ) = −nδ, so only Z = 0 qualifies. It needs 3^(−n) ≤ 2^(n·a₃), that is a₃ ≥ −log₂ 3 ≈ −1.585. The conclusion a₃ + arch(3) = a₃ + 1.585 ≥ 0 holds, with equality at the threshold.
- *Natural rates.* log₂ e ≈ 1.443. The library's purely archimedean obstruction asks ‖E‖_w ≤ e^(−n) = 2^(−1.443n) and a saving of one nat, 1.443 bits, per factor.

### 2.2 Height inequality and upper price imply the product formula

Prove: let K be a number field and H a geometric price over K that satisfies the height inequality and H(T) ≤ UP_ℂ(T) for every placed tensor T with entries in ℤ (Conventions). Then H satisfies the product formula at the identity of K (ArithmeticTensorPrices 12.1). Locator: OAI26lib, ExtendedRiemannHypothesis/Price/Envelope/Close.lean (Envelope.thermalize), with Envelope/Relay.lean, Envelope/Admissible.lean and Envelope/Wire.lean.

*Needs:* SpectralPointsOfPlacedTensors 6.1–6.4; ArithmeticTensorPrices 8.3–8.5, 9.2, 11.1, 12.1.

Route:

1. *Admissible prices.* For a finite place v and t > 0, the flexible prices for |·|_v^t on ℝ² below H on |·|_v^t-integral tensors and above the entry size form a compact space in the product topology. ArithmeticTensorPrices 9.1 gives the lower bound and H the upper one.
2. *Tight wires.* By the height inequality, an admissible price can be chosen that is tight on wires.
3. *Upgrade.* Take a maximal admissible element and upgrade it to a local price at V₁ by comparison with the shared-bit law. The upper-price hypothesis enters only through relay kernels, which are placed tensors with entries in ℤ. Their value under H is bounded by their upper price over ℂ.
4. *The inequality.* Collecting the samples over a finite set s gives the product formula at T.

The library takes K as a subfield of ℂ only to read the hypothesis through an embedding. On tensors with entries in ℤ the embedding plays no role, so it is dropped here.

Open, and not claimed: whether UP_K, or UP over ℚ, can replace UP_ℂ. Both are larger than UP_ℂ on integer tensors, so the hypothesis would become weaker.

Depth: at head level (Close.lean and Relay.lean read with the statements of the admissible, wire and upgrade steps; where the upper price enters was checked).

**Checks.**

- *One point.* With all legs at one point, H(T) = 0 for every nonzero T, and samples at (id, t, v) give T the entry size t·log₂ max_x|T_x|_v. For K = ℚ and T = 30, Σ_(p∈{2,3,5}) log₂|30|_p = −log₂ 30 ≈ −4.907 and arch(30) = log₂ 30. So the product formula at T is the product formula for 30.
- *The upper-price bound is satisfied by a geometric price over ℂ.* A short supply writes T^⊗n as a sum of 2^(εn) restrictions of wire-system tensors of cost (p + ε)n. The wire law and the sum bound (ArithmeticTensorPrices 9.2) give H(T) ≤ p + ε(1 + V₁(S)).

### 2.3 Subfields and residue prices

Prove:

- (a) Let A be a field, X a set, W a width function on X and H a local price for the trivial absolute value of A at W. If H satisfies the product formula at an embedding ι : F → A of a number field, it satisfies it at ι∘κ for every embedding κ : K → F of a number field.
- (b) Let H be a geometric price over A with the product formula at an embedding ι : K → A of a number field. Every surjection ρ of O_K onto a field k admits a geometric price J over k with J(ρ(T); x) ≤ H(ι(T); x) for every tensor T over O_K and every placement x.

Locator: OAI26lib, ExtendedRiemannHypothesis/Price/Descent.lean (ProductFormulaAt.from_subfield) and Residue.lean (ProductFormulaAt.exists_reduction).

*Needs:* 1.3; ArithmeticTensorPrices 2.1, 2.2, 12.1; SubspaceTheorem 0.1; GlobalNumberFields Layer 0.

Route:

1. (a) Let T be a nonzero integral tensor over K, s a finite set of finite places of K and t > 0. Let s′ be the set of places of F above s. κ(T) is integral and nonzero, and arch_F(κT) = arch_K(T) in the degree normalisation (ArithmeticTensorPrices 2.2).
2. The product formula at ι gives samples (u_w, P_w) at (ι, t, w), w ∈ s′. Since |·|_w and |·|_v both extend the usual absolute value of ℚ_p and w lies over v, u_w(ικ(x)) = |κ(x)|_w^t = |x|_v^t. So each (u_w, P_w) is a sample at (ικ, t, v).
3. Σ_(w|v) n_w = n_v (GlobalNumberFields Layer 0, local degrees). For each v ∈ s keep a w above v with the largest P_w(ικT) − H(ικT). Its term n_v·(P_w − H) is at least Σ_(w|v) n_w·(P_w − H).
4. (b) ker ρ is a maximal ideal 𝔭 of O_K. Applying the product formula at any nonzero T, with s = {𝔭} and t = 1, gives a sample (u, P) at (ι, 1, 𝔭). Then u(ι(r)) = |r|_𝔭 ≤ 1 on O_K, and ρ(r) = 0 exactly when |r|_𝔭 < 1. Apply 1.3 with R = O_K, j = ρ and F = P. For every tensor T over O_K, ι(T) is u-integral, so J(ρT; x) ≤ P(ιT; x) ≤ H(ιT; x).

Depth: in full.

**Checks.**

- *Weights.* For ℚ ⊂ ℚ(i): above 5 there are two places with n_w = 1/2; above 3 one with n_w = 1; above 2 one (ramified) with n_w = 1. In each case Σ_(w|v) n_w = 1 = n_v.
- *A sample is not tied to T.* The definition of a sample does not mention T, so one application of the product formula supplies the sample of (b) for every T.

### 2.4 Limits over directed systems of fields

Prove:

- (a) Let X be a set and W a width function on X. Suppose every number field K ⊆ ℂ containing i carries a local price for its trivial absolute value at W with the product formula at the identity. Then every field A of characteristic 0 that is algebraic over ℚ carries one local price for its trivial absolute value at W with the product formula at every embedding of a number field into A. If the given prices are geometric, so is the limit. The limit is not claimed to keep the obstruction or the height inequality.
- (b) If ℂ carries a geometric price H, every field A of characteristic 0 carries a geometric price H_A with H_A(T) = H(T) for every tensor T over ℚ.

Locator: OAI26lib, ExtendedRiemannHypothesis/Price/Global.lean (Price.localProductFormula, ColdPrice.exists_pf) and Limit.lean, for (a) with geometric prices. (b) is proved here.

*Needs:* 2.3(a); ArithmeticTensorPrices 8.3–8.5, 9.1, 9.3(a), 12.1; AsymptoticSpectra 3.1 (`tensorRank`); Mathlib `Ultrafilter`.

Route:

1. *Directed system.* For (a), fix an embedding σ : A → ℂ, which exists since A is algebraic over ℚ. The number fields F ⊆ A form a directed set, and 𝒰 is an ultrafilter on it containing every tail {F : F ⊇ F₀}. For each F choose a price H_F over F: the given price for σ(F)(i), restricted to σ(F). By 2.3(a) it has the product formula at the inclusions of the number fields contained in F.
2. *Compactness.* For a tensor T over A with legs in S, eventually F contains its entries and a tensor-rank decomposition over A. Then 0 ≤ H_F(T) ≤ W(S)·log₂ R_S(T) (ArithmeticTensorPrices 9.3(a)), so H(T) = lim_𝒰 H_F(T) exists in ℝ for T ≠ 0. Put H(0) = −∞.
3. *Laws.* Additivity, invariance under scaling, monotonicity under a restriction (eventually defined over F), the direct-sum law (soft_w is continuous) and homogeneity are conditions on finitely many values, so they pass to the ultralimit.
4. *Samples.* Fix ι : K → A, a nonzero integral T, s and t. For each F take samples (u_(F,v), P_(F,v)) of H_F with the inequality at T. For x ∈ A, u_(F,v)(x) takes finitely many values, those of the places of ℚ(x) above v raised to t, so u_v = lim_𝒰 u_(F,v) is an absolute value on A extending |·|_v^t. P_(F,v)(T′) lies between the entry size and H_F(cT′) − log₂ u(c) for a c ∈ K making T′ integral, so P_v = lim_𝒰 P_(F,v) exists. It is a local price for u_v at W, and P_v ≤ H on u_v-integral tensors. The inequality at T passes to the limit.
5. (b) Choose for every finitely generated subfield F ⊆ A an embedding σ_F : F → ℂ; one exists because F is countable of finite transcendence degree. Take an ultrafilter on these subfields containing every tail, and put H_A(T) = lim H(σ_F(T)). Steps 2 and 3 apply verbatim, and σ_F fixes ℚ.

Depth: in full for the route above; the library's ultralimit (Limit.lean) was followed at head level.

**Checks.**

- *Bound used for compactness.* The label Δ_S(q) on three points of ℝ² has tensor rank q, so 0 ≤ H_F(Δ_S(q)) ≤ V₁(S)·log₂ q, with equality by ArithmeticTensorPrices 9.2(b).
- *Why only algebraic A in (a).* The samples are absolute values extending |·|_v^t; for transcendental x the values u_(F,v)(x) need not lie in a finite set, and step 4 would need a compactness argument on absolute values that is not made here.

### Examples

The scalar 3 at one place; the scalar 30 under the product formula; ℚ(i) over ℚ.

### Dependencies

2.1 uses ArithmeticTensorPrices 2.1, 2.3, 2.5, 8.1, 9.1, 9.2(a) and 11.1. 2.2 uses SpectralPointsOfPlacedTensors 6.1–6.4 and ArithmeticTensorPrices 8.3–8.5, 9.2, 11.1, 12.1. 2.3 uses 1.3, ArithmeticTensorPrices 2.1, 2.2, 12.1, SubspaceTheorem 0.1 and GlobalNumberFields Layer 0. 2.4 uses 2.3, ArithmeticTensorPrices 8.3–8.5, 9.1, 9.3(a), 12.1, AsymptoticSpectra 3.1 and Mathlib's ultrafilters.

## Layer 3: Placewise choice and residue recovery

### 3.1 Placewise choice

Prove, in natural units: let H be a geometric price over a number field K with the obstruction at natural rates. Let T be a tensor over K with index set X and legs at the points of a nonempty finite S ⊂ ℝ². Let ζ, h, p be reals and (a_v) reals indexed by the places of K, almost all zero, with 0 < ζ ≤ 1, ζh ≥ 16, ln #X ≤ ζh/8 and Σ_v n_v·a_v ≤ −ζh/2. Suppose every entry of T has absolute value at most e^(10h) at every infinite place and at most 1 at every finite place. Suppose also that at every place v some tensor Y_v of the format of T has H_e(Y_v) ≤ p and |(T − Y_v)_x|_v ≤ e^(a_v) for all x. Then H_e(T) ≤ p + 300·(V₁(S) + 1)/ζ. Locator: OAI26lib, ABC/HeightPrice/Menu.lean (HeightPrice.menu) and ABC/HeightPrice/Spec.lean (Menu).

*Needs:* 2.1; ArithmeticTensorPrices 2.1–2.5, 9.2, 11.1.

Route: suppose H_e(T) is larger than the bound.

1. Glue the Y_v at the places where a_v ≠ 0 and at the infinite places, by scalars from adelic covering (ArithmeticTensorPrices 2.5).
2. Pass to a tensor power, where the saving is a fixed fraction of h, using ln #X ≤ ζh/8 to pay for the sum bound.
3. Contradict the height inequality (2.1), whose rates are the a_v with mean at most −ζh/2 against the archimedean size 10h of T.

The constants 16, 1/8, 10, 1/2 and 300 are the library's and are kept.

Not claimed: the general form for local prices at any width function. The library proves the statement for geometric prices, and whether its route uses homogeneity was not followed.

Depth: at head level (the specification and the assembly of Menu.lean were read; the constants were checked against the specification).

**Checks.**

- *Smallest admissible scale.* For ζ = 1 and h = 16: ln #X ≤ 2 allows #X ≤ 7, since e² ≈ 7.389. The rates need Σ_v n_v·a_v ≤ −8, and the conclusion is H_e(T) ≤ p + 300·(V₁(S) + 1).
- *One point.* For S a single point, V₁(S) = 0 and H_e(T) = 0 for T ≠ 0. If some Y_v is nonzero, p ≥ H_e(Y_v) = 0 and the conclusion 0 ≤ p + 300/ζ holds. If every Y_v is zero, then |T_x|_v ≤ e^(a_v) at every place. For a nonzero entry the product formula gives 0 = Σ_v n_v·ln|T_x|_v ≤ Σ_v n_v·a_v ≤ −ζh/2, which is impossible; so that case forces T = 0.

### 3.2 One-sided prices and the midpoint rule

Define, in natural units: a one-sided price over a field k is a set of pairs (T, b) of a placed tensor T over k in ℝ² and a real b, read "T is affordable at b", such that:

- affordability at b implies affordability at every b′ ≥ b;
- the zero tensor is affordable at every budget, and the scalar 1 at budget 0;
- if T is affordable at b and U at c, then T ⊗ U is affordable at b + c;
- a k-restriction of a tensor affordable at b is affordable at b;
- a sum of m tensors of one format with legs in S, each affordable at b, is affordable at b + V₁(S)·ln m;
- the wire E_ab(q) is affordable at ‖a − b‖·ln q.

A one-sided price has the midpoint rule for (w, N) when the following holds for every T with at most N entries. If T is affordable at u in a placement x and at u′ in a placement y, and both placements lie in a set S with V₁(S) ≤ w, then T is affordable at (u + u′ + V₁(S)·ln 2)/2 in the placement (x + y)/2. Locator: OAI26lib, ABC/Cost/UpperDefs.lean (UpperPrice, HasMid).

*Needs:* 1.1; ArithmeticTensorPrices 8.5, 9.2; SpectralPointsOfPlacedTensors 1.2, 1.4.

API, proved here:

- For a geometric price H over k, the set {(T, b) : H_e(T) ≤ b} is a one-sided price: these are the laws of ArithmeticTensorPrices 9.1–9.2 in nats. By 1.1 at t = 1/2 it has the midpoint rule for every (w, N), even without the term V₁(S)·ln 2.

**Checks.**

- *Wire budget.* E_ab(q) with ‖a − b‖ = 3 and q = 4 is affordable at 3·ln 4 ≈ 4.159 nats, which is 6 bits.
- *Degenerate.* The set of pairs with T = 0 or b ≥ 0 is a one-sided price, the most generous one, since every budget in the axioms is nonnegative.
- *Non-example.* The set of pairs with T = 0 or b ≥ 1 is not one: the scalar 1 is not affordable at 0.

### 3.3 Residue recovery

Define: a geometric price H over a number field K has residue recovery when the following holds. Take a tensor T over O_K placed in ℝ² with index set X, a real w and an integer D ≥ 0. Then for every large prime p and every ring homomorphism red : O_K → 𝔽_p, some one-sided price over 𝔽_p satisfies:

- (mid) it has the midpoint rule for (w, p^D);
- (reduce) for every tensor U over O_K, H_e(U) ≤ c implies that red(U) is affordable at c;
- (recover) if red(T) ⊗ E_ab(q) is affordable at c, with a, b and the legs of T in a set S where V₁(S) ≤ w and #X·q² ≤ p^D, then H_e(T) + ‖a − b‖·ln q ≤ c + V₁(S)·ln 2 + 1.

Prove: a geometric price with the product formula at the identity of K has residue recovery. Locator: OAI26lib, ABC/Cost/UpperDefs.lean (Recovery), UpperRecovery.lean (recovery_of_productFormulaAt) and UpperLift.lean.

*Needs:* 1.1, 2.3(b), 3.2; ArithmeticTensorPrices 9.2, 12.1, 12.3.

Route:

1. *Close samples.* By ArithmeticTensorPrices 12.3 at a large exponent t and a gap of one nat, all but finitely many primes carry a sample P at (id, t, v) with P(T) ≥ H(T) − 1, for the finitely many relevant tensors T ⊗ E_ab(q) of bounded size.
2. *The one-sided price.* At such a place v above p, a tensor over 𝔽_p is affordable at c when some lift to O_K has sample value at most c. (reduce) follows since P ≤ H on integral tensors.
3. *Recover.* Comparing two lifts of one reduction costs at most V₁(S)·ln 2, by the sum bound with m = 2. The bound #X·q² ≤ p^D keeps the lifts in the range where the sample is close.
4. *Mid.* The midpoint rule comes from the convexity of the sample in the placement (1.1), with the same comparison of lifts.

Depth: at head level (UpperDefs.lean in full as definitions; UpperRecovery.lean and UpperLift.lean at the level of their lemmas).

**Checks.**

- *Constants.* For w = 2, a segment S of length 2 and q = 2, (recover) reads H_e(T) + ‖a − b‖·ln 2 ≤ c + 2·ln 2 + 1 ≈ c + 2.386.
- *A trivial wire.* With a = b the wire E_aa(q) is a vector at one site, affordable at 0. Then (recover) bounds the budgets of reductions from below: H_e(T) ≤ c + V₁(S)·ln 2 + 1 whenever red(T) is affordable at c.

### Examples

A tensor with one leg of each kind at the corners of a triangle under placewise choice; the one-sided price of a geometric price.

### Dependencies

3.1 uses 2.1 and ArithmeticTensorPrices 2.1–2.5, 9.2, 11.1. 3.2 uses 1.1, ArithmeticTensorPrices 8.5, 9.2 and SpectralPointsOfPlacedTensors 1.2, 1.4. 3.3 uses 1.1, 2.3, 3.2 and ArithmeticTensorPrices 9.2, 12.1, 12.3.

## Layer 4: Means of samples

### 4.1 A minimax lemma for means

Prove: let 𝒮 be a set of bounded real functions on a set Ω. Suppose 0 ∈ 𝒮, every f, g ∈ 𝒮 admit some h ∈ 𝒮 with h ≤ f + g, and sup f ≥ 0 for every f ∈ 𝒮. Then some mean M on Ω has M(f) ≥ 0 for every f ∈ 𝒮. A mean is a linear functional M on bounded functions with M(f) ≥ 0 for f ≥ 0 and M(1) = 1. Locator: OAI26lib, Beal/Mean/Solve.lean, proved there by the same route. The extension theorem is Mathlib `exists_extension_of_le_sublinear`.

*Needs:* Mathlib `exists_extension_of_le_sublinear`, `LinearPMap`.

Route:

1. *The cone.* Let C be the convex cone generated by 𝒮 in the space B(Ω) of bounded functions. For nonnegative integers m_k, the sum Σ m_k·f_k dominates some element of 𝒮, by iterating the second hypothesis. So sup(Σ m_k·f_k) ≥ 0. Rational and then real coefficients follow by scaling and by approximation in the sup norm, so sup c ≥ 0 for every c ∈ C.
2. *A sublinear functional.* Put p(f) = inf_(c∈C) sup(f + c). Then p(f) ≤ sup f, p is subadditive and positively homogeneous, and p(0) = 0 by step 1, so p is finite.
3. *Extension.* Extend the zero functional on the zero subspace to a linear M ≤ p (`exists_extension_of_le_sublinear`). Then M ≤ sup gives M(f) ≥ 0 for f ≥ 0 and M(1) = 1. For c ∈ C, M(−c) ≤ p(−c) ≤ sup(−c + c) = 0.

Depth: in full.

**Checks.**

- Ω = {1, 2} and 𝒮 = {n·(1, −1) : n ≥ 0}: the point mass at 1 is such a mean.
- *Non-example.* If 𝒮 also contains (−1, −1), the third hypothesis fails, and indeed no mean gives it a nonnegative value.
- *0 ∈ 𝒮 forces Ω ≠ ∅.* On the empty set the only bounded function is 0, with sup 0 = −∞ < 0, and no mean exists since 1 = 0 there.

### 4.2 Gauss extension

Prove, in natural units: let A be a field of characteristic 0, and B the field of fractions of the polynomial ring over A in variables X_(s,m), s ∈ ℝ, m ∈ ℕ. There are injections m_J : J → ℕ, one for each finite set J, such that the following holds. Let P be a local price on ℝ² at V₁ over A, for an absolute value v whose logarithms on A^× are dense in ℝ. Then P extends to a local price on ℝ² over B for an absolute value extending v with value e^(−s) at X_(s,m). The extension agrees with P on tensors over A and satisfies the coefficient bound. The coefficient bound says: for a finite set J and reals w_j (j ∈ J), take a placed tensor with legs in a finite S ⊂ ℝ² whose entries are polynomials over A in the variables X_(w_j, m_J(j)), with at most N monomials in all. Then the coefficient tensor of the monomial Π_j X_(w_j, m_J(j))^(d_j) costs at most Σ_j d_j·w_j + V₁(S)·ln N more than the tensor. Locator: OAI26lib, Beal/Gauss/Lift.lean, Core.lean and ConstantTensors.lean.

*Needs:* 1.1; ArithmeticTensorPrices 8.1, 8.3, 8.4, 9.2; Mathlib `Polynomial.gaussNorm`, `MvPowerSeries.gaussNorm`; Tau Ceti `AddMonoidAlgebra.gaussNorm`, `AddMonoidAlgebra.gaussNorm_mul`.

Route:

1. *The absolute value.* The Gauss norm with weights e^(−s) on the variables is multiplicative for a nonarchimedean v (`AddMonoidAlgebra.gaussNorm_mul`). It extends to B.
2. *Approximation.* Density of the value group lets every variable be approximated by elements of A of nearby absolute value.
3. *Price of a polynomial tensor.* Price a tensor with polynomial entries by the soft maximum of its monomial coefficient tensors, shifted by Σ_j d_j·w_j (the library's lift). Check the laws against those of P, and the coefficient bound from the sum bound over at most N monomials.

Not settled: whether characteristic 0 is needed. The hypothesis on v already forces A to be infinite. The library assumes characteristic 0, and its route was not followed far enough to drop it.

Depth: at head level (Lift.lean and Core.lean read with their specifications).

**Checks.**

- *A monomial.* For T = X_(w,m)^d·U with U over A, the coefficient tensor is U. The bound reads P(U) ≤ P(T) + d·w, an equality, since T is U scaled by an element of absolute value e^(−dw).
- *Two monomials.* For T = U + X_(w,m)·U′ with N = 2, the coefficient U costs at most P(T) + V₁(S)·ln 2.

### 4.3 The mean formula

Prove, in natural units: let A be an algebraically closed field of characteristic 0, algebraic over ℚ, with a geometric price H that has the product formula at every embedding of a number field. Let K be a number field and i : K → A an embedding. Then there are:

- a local price P₀ on ℝ² over B (4.2), for an absolute value trivial on A with value e^(−s) at X_(s,m);
- for every finite place v of K and every t > 0, a compact space Ω_(v,t) of local prices on ℝ² over B, for absolute values that equal the t-th power of the v-adic absolute value on K (through i) and take the same values on the variables, together with a mean M_(v,t) on Ω_(v,t).

These satisfy:

- P₀ and every P ∈ Ω_(v,t) satisfy the coefficient bound of 4.2;
- every P ∈ Ω_(v,t) is at most P₀ on tensors over A with algebraic-integer entries, and P₀ is positively homogeneous on those tensors;
- P ↦ P(T) is continuous on Ω_(v,t);
- the mean formula: let T be a nonzero placed tensor over A with algebraic-integer entries, and c(σ), for σ : K → ℂ, reals with Σ_x abs(τ(T_x)) ≤ e^(c(τ∘i)) for every embedding τ : A → ℂ. Then for every finite set V of finite places of K and every t > 0, Σ_(v∈V) n_v·M_(v,t)[P₀(T) − P(T)] ≤ (t/[K:ℚ])·Σ_σ c(σ).

Locator: OAI26lib, Beal/Gauss/Core.lean (Core), ConstantTensors.lean (exists_core) and MeanFormula.lean (core_of_prices). ACT Theorem A.1 (3) (p. 6) is a manuscript analogue with probability measures; it is not used.

*Needs:* 1.1, 2.3(a), 4.1, 4.2; ArithmeticTensorPrices 2.1, 2.2, 8.3, 8.4, 9.2, 12.1.

Route:

1. P₀ is the Gauss extension (4.2) of H for the trivial absolute value; it exists because the value group of the trivial absolute value on B is generated by the e^(−s).
2. Ω_(v,t) is the closure of the Gauss extensions of the samples of H at (i, t, v), in the product topology; it is compact by the bounds of 2.4.
3. For each T the product formula gives, at every finite V, samples with the averaged inequality. The functions P ↦ P₀(T) − P(T) − (correction) satisfy the hypotheses of 4.1 on Ω_(v,t), with the closure under sums coming from the products of tensors. So one mean M_(v,t) works for all T at once.
4. Embeddings of K into ℂ are averaged through the embeddings τ of A, which gives the factor 1/[K:ℚ].

Depth: at head level (the structure Core and the statements of exists_core and core_of_prices; the mean step was checked against 4.1).

**Checks.**

- *One point.* For T with all legs at one point and entries in K, P₀(T) = 0 and P(T) = t·ln max_x|T_x|_v. The mean formula then says Σ_(v∈V) n_v·t·(−ln max_x|T_x|_v) ≤ (t/[K:ℚ])·Σ_σ c(σ), which is the product formula with c(σ) ≥ ln Σ_x|σ(T_x)|.
- *Units.* In bits the formula reads the same with ln replaced by log₂ in P₀, P and c, since both sides scale by log₂ e.

### Examples

Point masses on two points; monomial tensors over B.

### Dependencies

4.1 uses Mathlib's extension theorem. 4.2 uses 1.1, ArithmeticTensorPrices 8.1, 8.3, 8.4, 9.2, and the Gauss norms of Mathlib and Tau Ceti. 4.3 uses 1.1, 2.3, 4.1, 4.2 and ArithmeticTensorPrices 2.1, 2.2, 8.3, 8.4, 9.2, 12.1.

## Layer 5: The two-error comparison on many parties

### 5.1 Transitivity and compatibility of ⪯₂

Prove: let J be a finite set of at least two parties. ⪯₂ (ArithmeticTensorPrices 4.1) is transitive. If X ⪯₂ Y and X′ ⪯₂ Y′, then X ⊗ X′ ⪯₂ Y ⊗ Y′ and X ⊕ X′ ⪯₂ Y ⊕ Y′. Locator: elementary; no source states it, and OAI26lib, Transcendence/Tensor/Tropical/Trajectory.lean (Tx.trans) and Simulation.lean prove the analogue for its simulations.

*Needs:* ArithmeticTensorPrices 3.1, 4.1; SpectralPointsOfPlacedTensors 1.4.

Route:

1. *Transitivity.* Let X ⪯₂ Y and Y ⪯₂ Z, and fix ε > 0 and c ≥ 1. From X ⪯₂ Y with ε/2 and c + 1 obtain C, so X^⊗n = Σ_(i≤2^(εn/2)) A_i·Y^⊗n + 2^((c+1)n)G + E. Here the A_i are Kronecker products of dyadic matrices of height Cn. Then choose c′ = c + 1 + |J|C + log₂ d_Y + 1, with d_Y the number of entries of Y, and from Y ⪯₂ Z with ε/2 and c′ obtain C′.
2. Substitute: A_i·Y^⊗n = Σ_j A_i B_j·Z^⊗n + A_i(2^(c′n)G′ + E′). The products A_i B_j have dyadic height at most (C + C′)n + n·log₂ d_Y. A_i·2^(c′n)G′ lies in 2^((c′ − |J|C)n)·ℤ[i], since the denominators of A_i are at most 2^(|J|Cn). And Σ_i A_i E′ is at most 2^(εn/2)·d_Y^n·2^(|J|Cn)·2^(−c′n) ≤ 2^(−(c+1)n). Add the two closenesses (ArithmeticTensorPrices 3.1).
3. *Products and sums.* Multiply, or take direct sums of, the two approximations. The cross terms with an error factor are handled as in step 2. The Gaussian-integer parts are bounded by 2^(O(n)), because they are differences of bounded tensors divided by 2^(cn). So choosing the second precision after the first height absorbs them.

Depth: in full.

**Checks.**

- *The order of choices matters.* c′ depends on C, which depends on c. With c′ fixed in advance the term Σ_i A_i E′ can exceed 2^(−cn) once C > c′.
- *Restriction is a special case.* If X ≤ Y by dyadic matrices, then X ⪯₂ Y (ArithmeticTensorPrices 4.1), and transitivity with Y ⪯₂ Z composes the matrices.

### 5.2 Modular functionals and duality

Define: a modular functional on J is a real function φ on nonzero tensors on J with entries in {0, 1}, taken up to relabelling of indices, with φ(X ⊗ Y) = φ(X) + φ(Y), and φ(X) ≤ φ(Y) whenever X ⪯₂ Y. Its wire pseudometric is d_φ(a, b) = φ(E_ab(2)) for a ≠ b, with d_φ(a, a) = 0.

Prove: d_φ is a pseudometric. For nonzero tensors X, Y on J with entries 0 and 1, X ⪯₂ Y if and only if φ(X) ≤ φ(Y) for every modular functional φ on J. Locator: OAI26lib, Transcendence/Tensor/Tropical/Separation.lean (IsPrice, CancelOrder, BadDirected) and Trajectory.lean (Tx). FritzVS2 Theorem 2.4 (p. 10) is a published duality of the same shape, for preordered semirings tested against homomorphisms to ℝ₊ and to the tropical reals; it is a lead for step 3.

*Needs:* 5.1; ArithmeticTensorPrices 3.1, 4.1, 4.2; SpectralPointsOfPlacedTensors 1.2, 1.4, 4.1.

Route:

1. *Pseudometric.* φ(⟨1⟩) = 0 by additivity. E_ac(2) ≤ E_ab(2) ⊗ E_bc(2) by a covector with entries 0 and 1, and restriction by such matrices implies ⪯₂ (ArithmeticTensorPrices 4.1). So d_φ satisfies the triangle inequality.
2. *Only if.* This is the definition.
3. *If.* Suppose X ⋠₂ Y. On trajectories of finite sets of 0/1 tensors, the library's transaction preorder is a preorder compatible with ⊗ and with unions (5.1), and it has a power unit, a binary wire. Extend it by Zorn's lemma to a total preorder that still avoids the comparison of the powers of X with those of Y. The forbidden comparisons are directed, so a union of a chain of compatible preorders avoiding them avoids them. The extension gives a real function v, additive under ⊗ and monotone, with v(X) > v(Y). Its restriction to the trajectories n ↦ {T^⊗n} is a modular functional.
4. *Translation.* On such trajectories the library's simulations in modular mode are ⪯₂: they use complex kernels bounded by 2^(kn) and P-closeness with Gaussian-integer multiples. Kernels are rounded to dyadic ones of height (3 + 3|J|)·k (library: Realizes.round_factors). For real X the real part of a complex approximation is a sum of 2^(|J|−1) restrictions by real matrices with the same heights. The real part of a Gaussian-integer multiple of 2^P is an integer multiple.

Not claimed: the same duality against the modular prices of ArithmeticTensorPrices 4.2. Those are prices over ℚ on all rational tensors, and the separating functional of step 3 is defined only on 0/1 tensors. Whether every modular functional extends to a modular price is open. Every modular price restricts to a modular functional, so "only if" holds for them.

Depth: at head level (Separation.lean's extension lemmas and Trajectory.lean's transaction preorder as statements; the translation of step 4 checked against Simulation.lean).

**Checks.**

- *A modular functional.* For a nonempty proper A ⊂ J, log₂ of the flattening rank across A, restricted to 0/1 tensors, is a modular functional (ArithmeticTensorPrices 4.2). It separates I₂ from ⟨1⟩ on two parties: 1 > 0, so I₂ ⋠₂ ⟨1⟩.
- *Wire pseudometric of a cut.* For that functional on J = {1, 2, 3, 4} and A = {1, 2}, d_φ(1, 3) = 1 and d_φ(1, 2) = 0.

### 5.3 The crossing rule on four parties

Prove: take parties 1–4 and X_w, Y₁, Y₂ as in SpectralPointsOfPlacedTensors 9.1.

- (a) If every modular functional on four parties has a wire pseudometric satisfying the four-point condition, the two-error crossing rule (ArithmeticTensorPrices 5.1) holds.
- (b) If every spectral point on four parties over ℚ has a wire pseudometric satisfying the four-point condition, the two-error crossing rule holds.

Locator: (a) OAI26lib, Transcendence/Tensor/Tropical/Crossing.lean (assemblyStepBlock, whose first step is this implication); (b) elementary, proved here.

*Needs:* 5.1, 5.2; SpectralPointsOfPlacedTensors 2.2, 4.3, 9.1, 9.2; ArithmeticTensorPrices 4.1, 4.2, 5.1–5.3; AsymptoticSpectra 1.2, 3.1.

Route:

1. (b) Given D, fix k with log₂(2(k + 1))/k < 1/(2D), and let Z_k be the direct sum over u + v = k of Y₁^⊗u ⊗ Y₂^⊗v. Under the hypothesis, every spectral point over ℚ gives F(X_k) ≤ F(Z_k) < F(Z_k ⊕ Z_k), as in step 2 of SpectralPointsOfPlacedTensors 9.2. So SpectralPointsOfPlacedTensors 2.2 gives K₀ with X_k^⊗m ≤ K₀·(Z_k ⊕ Z_k)^⊗m over ℚ for every m ≥ 1.
2. Fix m with log₂ K₀/(km) < 1/(2D), and fix the rational matrices of that one restriction; their numerators and denominators are at most 2^(h₀). Its r-th tensor power writes X_(kmr) as an exact rational sum of K₀^r·(2(k + 1))^(mr) ≤ 2^(kmr/D) square terms of load kmr. Their tables are integral after clearing denominators and bounded by 2^(r·h₀), which is linear in w = kmr. For w = kmr + s with s < km, multiply by the exact resolution of X_s. This is the hypothesis of ArithmeticTensorPrices 5.3(c), which gives the rule.
3. (a) By 5.2, the hypothesis makes X_w ⪯₂-below a basket of square terms in the sense of the library's comparison, and the same bookkeeping ends with ArithmeticTensorPrices 5.3(c).

Remark (not a target): the converse of (a), that the rule makes every modular functional on four parties tree-like, has a hypothesis that 8.1 refutes.

Depth: (b) in full; (a) at head level.

**Checks.**

- *The Euclidean square is not tree-like.* For the corners of a unit square in cyclic order, d(1, 3) + d(2, 4) = 2√2 ≈ 2.828, against d(1, 2) + d(3, 4) = d(2, 3) + d(1, 4) = 2.
- *Cut pseudometrics are tree-like.* For A = {1, 2} the three sums are 2, 0 and 2, so the largest is attained twice.

### Examples

I₂ against ⟨1⟩ on two parties; cut functionals on four parties; the unit square.

### Dependencies

5.1 uses ArithmeticTensorPrices 3.1, 4.1 and SpectralPointsOfPlacedTensors 1.4. 5.2 uses 5.1, ArithmeticTensorPrices 3.1, 4.1, 4.2 and SpectralPointsOfPlacedTensors 1.2, 1.4, 4.1. 5.3 uses 5.1, 5.2, SpectralPointsOfPlacedTensors 2.2, 4.3, 9.1, 9.2, ArithmeticTensorPrices 4.1, 4.2, 5.1–5.3 and AsymptoticSpectra 1.2, 3.1.

## Layer 6: Wire geometry of prices

### 6.1 Wire laws

Prove: for every price H on a finite set J over any field (SpectralPointsOfPlacedTensors 4.1), the wire pseudometric d = d_H satisfies:

- *Busemann convexity:* if d(a, z) = t·d(a, b), d(z, b) = (1 − t)·d(a, b), and likewise z′ for a′, b′, with t ∈ [0, 1], then d(z, z′) ≤ (1 − t)·d(a, a′) + t·d(b, b′);
- *the crossing inequality:* for reals t, u > 0 and δ with abs(δ) < t² + u², and parties x, y, z, w, p, p′, m, m′, t·d(x, y) + u·d(z, w) is at most the larger of
  - t·(d(x, p) + d(y, p′)) + u·(d(z, p) + d(w, p′)) + √(t² + u² + δ)·d(p, p′), and
  - t·(d(x, m) + d(y, m′)) + u·(d(w, m) + d(z, m′)) + √(t² + u² − δ)·d(m, m′).

Locator: OAI26lib, Transcendence/Tensor/WireGeometry/Crossing.lean (PriceGeometry.assemblyStep, with shifted, unbalanced and crossing) and WireGeometry/Defs.lean (WireLaws), for prices over ℂ. The shifted crossing factorisations come from lean/OAI/LinearAlgebra/SpectralBooks/Theorem.lean (Fermion.asymptoticFactorizations, over every field). OAI26 Theorems 3.1 and 4.3, announced in its Section 1.3 (pp. 3–4), are the manuscript form; they are not used.

*Needs:* SpectralPointsOfPlacedTensors 1.2, 1.4, 4.1–4.4, 5.1.

Route:

1. *Shifted crossing decomposition.* For t, u, δ as above there are sizes x_n → t, y_n → u, r_n → √(t² + u² + δ) and r′_n → √(t² + u² − δ), in bits per n. For all large n there are wires of x_n·n and y_n·n bits and two cut tensors f, g through alphabets of r_n·n and r′_n·n bits, with E_X ⊗ E_Y = f + g∘rev. Here rev swaps the ends of the second wire. The cut tensors have integer entries, so the identity holds over every field.
2. *Charges.* Price each cut summand by sending its two inner indices to p and p′ (or m and m′). Its charge is the first (or second) displayed bound times n. By the sum bound with m = 2 one summand carries the price of E_X ⊗ E_Y up to the sum constant. Divide by n and let n → ∞.
3. *Busemann convexity.* An unbalanced form of the decomposition shifts the cut sizes by any rate with small error. Splitting a moving leg along a segment then gives joint convexity of the two-leg landscape, and Busemann convexity of d.

Generality. Over ℂ in the library. The integral identity is field-independent, and steps 2 and 3 use only the laws of a price, so the statement holds over every field.

Depth: the derivation of the two laws from the decomposition (steps 2 and 3) in full; the decomposition (step 1) at head level; its integral identity (the truncated Laurent crossing identity in SpectralBooks) as a statement.

**Checks.**

- *ℓ¹ fails.* On x = (0, 0), y = (1, 1), z = (1, 0), w = (0, 1) with the ℓ¹ distance, take t = 1, u = 2, δ = 0, p = m = x, p′ = w and m′ = z. The left side is 2 + 2·2 = 6, and both bounds are 1 + 2 + √5 ≈ 5.236 < 6.
- *Euclidean passes there.* With the Euclidean distance the same choice gives a left side √2 + 2√2 ≈ 4.243 and bounds 3 + √5 ≈ 5.236. A sweep over t, u ∈ {1/2, 1, 2}, δ on a grid of 39 values in (−(t² + u²), t² + u²) and all choices of p, p′, m, m′ among the four corners gives least slack 0.293.

### 6.2 The tensor-free metric theorem

Prove: let 𝒞 be a class of pseudometrics on nonempty finite sets with these properties:

- closed in each space of matrices ℝ^(I×I);
- stable under pull-back along maps of finite sets and under multiplication by positive reals;
- allows a point to be inserted at any fraction t ∈ [0, 1] of a segment: for d on I, a, b ∈ I and t, some member on I ⊔ {∗} restricts to d with d(a, ∗) = t·d(a, b) and d(∗, b) = (1 − t)·d(a, b);
- its members satisfy the two laws of 6.1.

Then:

- (a) if some member violates the four-point condition, every finite subset of ℝ² with the Euclidean distance lies in 𝒞;
- (b) *Kirszbraun-type extension:* let C be a family of conditions on members marked by a fixed set, closed, stable under pull-back and insertion of points, and implying membership in 𝒞. If a member d on I satisfies C and d ≤ s·‖p(·) − p(·)‖ for an injective map f : I → J of finite sets, a map p from J to a finite-dimensional real inner product space E and s ≥ 0, then d extends along f to a member on J that satisfies C and the same domination.

Locator: OAI26lib, Transcendence/Tensor/WireGeometry/Kirsz.lean (MetricResults.assemblyStep, extend) and WireGeometry/Comparison.lean (Family.cat, Family.plane).

*Needs:* 6.1; CATZeroSpaces 1.1, 2.1, 6.2; Mathlib `InnerProductSpace.ofNorm`, `Ultrafilter`; Tau Ceti `TauCeti.IsCATZeroSpace`, `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace`.

Route:

1. *Comparison.* Insertion and closedness realise 𝒞 by geodesic configurations. Busemann convexity with the crossing inequality gives the CN inequality of CATZeroSpaces 1.1 on tight configurations.
2. *Sectors.* If no plane is present, every sector is a line or acute. The crossing inequality excludes the ℓ¹ sector. In a two-dimensional normed sector the parallelogram law holds, so the sector is Euclidean by CATZeroSpaces 6.2 and `InnerProductSpace.ofNorm`.
3. *(a)* A non-tree member gives a flat sector by tightening a configuration (scaling and gluing two sectors). Pull-backs and scaling then give every finite planar Euclidean set.
4. *(b)* For one new point, the feasible positions in E form a closed set, compact after a bound. At a feasible position nearest to a target, every active constraint can be moved towards its site along a geodesic, by CAT(0) comparison. So the position is the target. Iterate over the points of J outside f(I).

Generality. The library states (b) with E = ℝ² in its interface, and proves the extension step for every finite-dimensional real inner product space; (b) is stated so.

Depth: in full.

**Checks.**

- *Cut pseudometrics.* The class of cut pseudometrics of a fixed finite set and their pull-backs and positive multiples is closed and tree-like, so (a) has nothing to say about it. It is not stable under insertion, since a point at the middle of a cut segment has no cut position.
- *Kirszbraun in ℝ¹.* d on {a, b} with d(a, b) = 1, dominated by s = 1 times the distance of p(a) = 0 and p(b) = 2. A third point at p(c) = 1 receives d(a, c), d(c, b) ≤ 1 with d(a, c) + d(c, b) ≥ 1, for instance 1/2 and 1/2 by insertion at t = 1/2.

### Examples

The unit square under ℓ¹ and Euclidean distances; insertion at the midpoint of a segment.

### Dependencies

6.1 uses SpectralPointsOfPlacedTensors 1.2, 1.4, 4.1–4.4 and 5.1. 6.2 uses 6.1, CATZeroSpaces 1.1, 2.1, 6.2, Mathlib's Jordan–von Neumann theorem and ultrafilters, and Tau Ceti's CAT(0) spaces.

## Layer 7: Grids of triangle labels and the robust two-error bound

### 7.1 Hypergraph tensors and grid routing

Define: a hypergraph tensor in ℝ² is a placed tensor over ℂ that is, up to reindexing, a finite tensor product (possibly empty) of wires E_ab(q) and triangle labels. A triangle label is one q-valued index shared by three points a, b, c of ℝ², which may coincide. The entries of a hypergraph tensor are 0 and 1. Its nominal price is the sum of ‖a − b‖·log₂ q over its wires and of V₁({a, b, c})·log₂ q, half the perimeter, over its triangle labels.

Prove: for every hypergraph tensor Y with index set I and nominal price w, and every ε > 0, there is a wire system 𝒱 in ℝ² with the following property. For all large R there are:

- finite sets U, H with H ≠ ∅ and #U = R·#H;
- maps φ_u (u ∈ U) of ℝ² with ‖φ_u(x) − φ_u(y)‖ = ‖x − y‖/R;
- a relation between I^U and the index set of V^⊗H, where V is the tensor of 𝒱.

These satisfy:

- *price:* the relation's 0/1 tensor has upper price at most (cost(𝒱) − w + ε)·#H, with the legs of the u-th input factor placed by φ_u and those of V^⊗H at the endpoints of the copies of 𝒱;
- *support:* an output index lies in the support of V^⊗H exactly when it is related to an input in the support of Y^⊗U;
- *separation:* no output is related to two distinct inputs that, at every u, either agree or both lie in the support of Y.

Locator: OAI26lib, Transcendence/Tensor/Robust/AmplifierSpec.lean (HasAmplifiers, Amplifier, IsRoute), Robust/Grid.lean (integrate, rigid, cover), Robust/Labels.lean and Robust/Final.lean.

*Needs:* SpectralPointsOfPlacedTensors 1.2, 1.4, 6.1–6.5; ArithmeticTensorPrices 3.1.

Route:

1. *One label.* Tile an R-by-R parallelogram of up-triangles, scaled by 1/R, and add the down-triangles incident to them. Signals travel along 4R straight paths in four families, as "up minus down" differences at each step.
2. *Discrete integration.* Signals chosen independently on the paths determine the face variables uniquely once one face is pinned. This holds in any abelian group, so a difference of two inputs that is ideal is zero.
3. *Prices.* The output wires are long and leave the patch in both directions. Per output copy, the connectors save twice the triangle cost and the auxiliary triangles cost it once. The output wire price pays for everything up to ε, by the half-perimeter widths of SpectralPointsOfPlacedTensors 6.5.
4. *Products.* Pack single-label grids and wires into one amplifier for Y.

Depth: at head level (AmplifierSpec.lean and Grid.lean read in full as statements, with the grid combinatorics checked by the computation below; Final.lean's cost accounting at the level of its lemmas).

**Checks.**

- *The grid system.* The unknowns are one value per up-triangle and per incident down-triangle, minus the pinned origin: R² + (R² + 2R) − 1 = 2R² + 2R − 1. There is one equation per pair (cell, side), 3R² in all. For R = 1, …, 6 the system has 3, 12, 27, 48, 75, 108 equations and 3, 11, 23, 39, 59, 83 unknowns. It has full column rank 3, 11, 23, 39, 59, 83, computed by Gaussian elimination modulo 1000003, which bounds the rank over ℚ from below.
- *Lines.* Each pair (cell, side) lies on exactly one of the 4R lines for R = 1, …, 6. The line lengths add up to R² + R² + R(R + 1)/2 + R(R − 1)/2 = 3R².
- *Nominal price of one label.* A triangle label of level q on the corners of the unit equilateral triangle has nominal price (3/2)·log₂ q, half its perimeter.

### 7.2 The block obstruction implies a robust two-error bound

Prove: the block obstruction holds in ℝ² if every wire system 𝒱 in ℝ² and every δ > 0 admit an integer p ≥ 0 and η > 0 for which (𝒱, δ, p, η) has no block discount (ArithmeticTensorPrices 7.1). Assume it holds. Take a hypergraph tensor Y with index set I and nominal price w, integers u, v ≥ 0, and reals g > 0 and h ≥ 0 with u·h < v·g. Then for all large n there are no complex tensors Z, D on I^n such that:

- UP_ℂ(Z) ≤ (w − g)n or Z = 0, and UP_ℂ(D) ≤ (w + h)n;
- 2^(un)·Z has entries in ℤ, and D has entries in 2^(vn)·ℤ;
- Σ_x abs(Y^⊗n(x) − Z(x) − D(x)) ≤ 2^(−n).

Locator: OAI26lib, Transcendence/Tensor/Robust/BlockSpec.lean (BlockObstruction), Robust/Spec.lean (RobustPrice) and Robust/Final.lean. ATG Theorem 8.1 (p. 27) is a sharper bound conditional on a modular spectral flat; it is not stated.

*Needs:* 7.1; SpectralPointsOfPlacedTensors 6.1; ArithmeticTensorPrices 3.1, 3.3, 6.1, 6.2, 7.1–7.3.

Route:

1. *Amplify.* Suppose such Z, D exist for infinitely many n. The amplifier of 7.1 routes Y^⊗(nU) to copies of V, and passes a saving on the tiles to the outputs.
2. *Two exponents.* The row and column estimates of tables (ArithmeticTensorPrices 6.1–6.2) charge the two error exponents linearly, with rates u and v. Since u·h < v·g, the saving survives for both.
3. *Discount.* The table criterion (ArithmeticTensorPrices 7.3) produces a block discount of (𝒱, δ, p, η) for every p and small η, against the block obstruction.

Integrality. The library uses ℤ, which is fixed here. The form with ℤ[i], consistent with P-closeness (ArithmeticTensorPrices 3.1), follows. Replace Z and D by their real parts. These are (Z + Z̄)/2 and (D + D̄)/2; complex conjugation preserves the upper price, and the sum bound of the upper price adds a constant. Apply the statement with g − ε and h + ε for small ε, which keeps u·h < v·g.

Depth: at head level (Spec.lean and BlockSpec.lean read in full as statements; the table and amplification steps at the level of their lemmas).

**Checks.**

- *w = 0.* Take the empty product Y = ⟨1⟩. A nonzero Z would need UP_ℂ(Z) ≤ −gn < 0, so Z = 0. The gap condition u·h < v·g with h, u ≥ 0 forces v ≥ 1. So the statement says that 1 is not within 2^(−n) of 2^(vn)·ℤ, which holds since every element of 2^(vn)·ℤ is 0 or at least 2 in absolute value.
- *Matrices at two points.* Let Y = E_ab(q) with ‖a − b‖ = ℓ, so w = ℓ·log₂ q and Y^⊗n is the identity matrix of size N = q^n. ArithmeticTensorPrices 3.3 with b = un, divisibility exponent vn and ε₁ ≤ 2^(−n) gives rank Z ≥ (vn·N − 2^(−n)·log₂ e)/((u + v)n). The cut prices across the lines perpendicular to [a, b], averaged over their position, show UP_ℂ(Z) ≥ ℓ·log₂ rank Z: a wire of a supply crosses a set of such lines of measure at most its length. So UP_ℂ(Z) ≤ (w − g)n forces rank Z ≤ N·2^(−gn/ℓ). For u = v = 1, g = ℓ = 1 and q = 2 the two bounds clash from n = 2 on: at n = 2 they read rank Z ≥ 1.91 and rank Z ≤ 1. At n = 1 they read rank Z ≥ 0.64 and rank Z ≤ 1, which is no contradiction.

### Examples

One triangle label on an equilateral triangle; a single wire.

### Dependencies

7.1 uses SpectralPointsOfPlacedTensors 1.2, 1.4, 6.1–6.5 and ArithmeticTensorPrices 3.1. 7.2 uses 7.1, SpectralPointsOfPlacedTensors 6.1 and ArithmeticTensorPrices 3.1, 3.3, 6.1, 6.2, 7.1–7.3.

## Layer 8: Existence on four parties and in the plane

### 8.1 Failure of the two-error crossing rule

Prove: there are integers A ≥ 0 and D ≥ 1 such that, for every integer C ≥ 0, X_w is not (Aw)-close to any sum of at most 2^⌊w/D⌋ terms of height C at width w and load at most w, for infinitely many w. This is the negation of the two-error crossing rule (ArithmeticTensorPrices 5.1). Locator: OAI26lib, Transcendence/Tensor/Diagonal/PatchCrossing.lean and Diagonal/Final.lean (NoCrossing.assemblyStep), assembled in ExtendedRiemannHypothesis/Price/TensorHeight.lean.

*Needs:* ArithmeticTensorPrices 3.1, 5.1–5.3; SpectralPointsOfPlacedTensors 9.1.

Route:

1. *Diagonal argument.* Suppose the rule holds. A resolution of X_w by few terms of bounded height yields a patch: a local certificate on a host configuration.
2. *Compression.* The patch compresses, and the compression yields two phases.
3. *Contradiction.* The two phases contradict a host diagonal built from the crossing tensor. The assembly takes four inputs: the host diagonal, crossing implies patch, patch implies compression, and compression implies each phase.

The constants reach about 10^5000, and some side conditions are decided by kernel evaluation.

Depth: at head level for the assembly; about 30 % of the roughly 24,100 lines of the folder were followed.

**Checks.**

- *Quantifier order.* For each fixed w one term of unbounded height suffices (ArithmeticTensorPrices 5.2(a)), so the bound C must be chosen before w.
- *D = 1 holds.* The exact resolution of SpectralPointsOfPlacedTensors 9.1 has 2^w terms with tables of entries 0 and ±1, so the clause D = 1 of the rule holds with C = 1. The failure needs D ≥ 2.

### 8.2 Non-tree modular functionals and the block obstruction

Prove:

- (a) Some modular functional on four parties has a wire pseudometric that violates the four-point condition.
- (b) Every finite S ⊂ ℝ² with at least two points carries a modular functional whose wire pseudometric is the Euclidean distance.
- (c) The block obstruction (7.2) holds in ℝ².

Locator: OAI26lib, Transcendence/Tensor/Tropical/Laws.lean (IsPrice.wireLaws, IsPrice.extend_plane), Tropical/Crossing.lean (assemblyStepBlock) and Tropical/Block.lean.

*Needs:* 5.2, 5.3(a), 6.1, 6.2, 8.1; ArithmeticTensorPrices 7.1–7.3.

Route:

1. (a) Contrapose 5.3(a) with 8.1.
2. (b) The wire pseudometrics of the library's modular-mode functionals on finite sets of sites form a class 𝒞 as in 6.2 (library: wireFamily, IsPrice.insert, closed_distOf). The class is closed, because the functionals form a compact set. It is stable under pull-back and scaling and allows insertion of points. Its members satisfy the laws of 6.1 through the price laws on strict trajectories. The proof of (a) produces such a functional, so 𝒞 has a non-tree member, and 6.2(a) gives every finite Euclidean S. Restricting to rays gives modular functionals with the same wire pseudometrics.
3. (c) Suppose a wire system 𝒱 and δ > 0 have block discounts at every precision and arbitrarily small entropy. Pass through the discount's alphabet as an intermediate supply. The cheaper basket of wires reaches it by a strict transaction, using the Euclidean functional of (b) and the tropical comparison. This gives a modular transaction from a product of wires to a strictly cheaper basket, against the functional of (b).
4. *Integer errors.* ArithmeticTensorPrices 7.1 uses Gaussian-integer errors. Taking real parts, as in 5.2, passes to the integer errors of the library.

Depth: at head level.

**Checks.**

- *Three points do not suffice for (a).* Every pseudometric on three points is a tripod metric (SpectralPointsOfPlacedTensors 9.3), so a violation of the four-point condition needs four parties.
- *(b) on the unit square.* The wire pseudometric is the Euclidean square. By 5.3 Checks it violates the four-point condition: 2.828 > 2. So (b) for that S reproves (a).

### 8.3 The robust bound and a multiplicity obstruction

Prove:

- (a) The conclusion of 7.2 holds unconditionally.
- (b) Let Y be a hypergraph tensor with index set I and nominal price w, with legs in a set of width 100 (SpectralPointsOfPlacedTensors 6.1). Take reals B ≥ 100 with #I ≤ 2^B, and 0 < g ≤ d, 1 ≤ d ≤ h, with UP_ℂ(T) ≤ w + h for every tensor T of the format of Y. Take 0 ≤ θ ≤ 1/2 with 2dθ + 400√θ ≤ g/2. Then for all large n some f : I^n → ℤ has these properties. Its entries have absolute value at most 2^(10⁶·B·(h/g)·n), and Σ_x f(x)·Y^⊗n(x) ≠ 0. For all tensors a, b of the format of Y with algebraic-integer entries the following holds. Suppose every entry has house at most 2^B, and UP_ℂ(σa) ≤ w − g and UP_ℂ(σb) ≤ w + d for every embedding σ of ℚ̄ into ℂ. Then the polynomial t ↦ Σ_x f(x)·(a + t·b)^⊗n(x) vanishes to order greater than θn at t = 0.

Locator: (a) 7.2 with 8.2(c); (b) OAI26lib, Transcendence/Tensor/Dual/Spec.lean (Multiplicity, Multiplicity.exists_sep) and Dual/Multiplicity.lean.

*Needs:* 7.2, 8.2(c); SpectralPointsOfPlacedTensors 3.1, 6.1; ArithmeticTensorPrices 1.1–1.5.

Route:

1. (b) *Dual tests.* Consider the space of integral tests f with entries at most 2^(10⁶·B·(h/g)·n).
2. *Vanishing conditions.* Vanishing of the expansion of (a + t·b)^⊗n to order θn is a set of linear conditions, one for each symmetric coefficient (SpectralPointsOfPlacedTensors 3.1). The robust bound (a) shows that cheap a and b span a subspace of tensors that stays far from Y^⊗n in the two-error sense.
3. *Transference.* Mesh separation and transference (ArithmeticTensorPrices 1.1–1.5) turn this into a small integral f that annihilates the subspace and pairs nonzero with Y^⊗n.
4. The conditions 100 ≤ B and 2dθ + 400√θ ≤ g/2 pay for the word count and for the symmetric extraction.

Depth: (a) in full given 7.2 and 8.2(c); (b) as a statement for the specification, and at head level for Multiplicity.lean.

**Checks.**

- *An admissible θ.* For g = d = 1 the condition 2θ + 400√θ ≤ 1/2 holds for θ = 1.5×10⁻⁶: 3×10⁻⁶ + 400×0.0012247 ≈ 0.4899 ≤ 0.5.
- *Size of the test.* For B = 100 and h = g the entry bound is 2^(10⁸·n).

### Examples

The square on four parties; a triangle label of width 100.

### Dependencies

8.1 uses ArithmeticTensorPrices 3.1, 5.1–5.3 and SpectralPointsOfPlacedTensors 9.1. 8.2 uses 5.2, 5.3, 6.1, 6.2, 8.1 and ArithmeticTensorPrices 7.1–7.3. 8.3 uses 7.2, 8.2, SpectralPointsOfPlacedTensors 3.1, 6.1 and ArithmeticTensorPrices 1.1–1.5.

## Layer 9: Arithmetic geometric prices

### 9.1 A height obstruction

Prove: for every number field K ⊆ ℂ there is a geometric price H over ℂ with the following property. Let T be a nonzero integral tensor over K placed in ℝ², a_σ reals indexed by the embeddings σ : K → ℂ, and b and δ > 0 reals with Σ_σ (a_σ + b) < 0. Then it is false that, for all large n, both of the following hold:

- for every σ some E over K has H(T^⊗n − E) ≤ n(H(T) − δ) and ‖σ(E)‖ ≤ 2^(n·a_σ);
- some E over K has H(T^⊗n − E) ≤ n(H(T) − δ), and 2^(−k)·E is integral at every place above 2 for an integer k with 2^(−k) ≤ 2^(nb).

Locator: OAI26lib, Transcendence/Schanuel/TensorHeight/Obstruction.lean (HeightObstruction) and Transcendence/Schanuel/ThermalPrice/Height.lean (Height, DyadicNormBound), with Transcendence/Schanuel/TensorPrice and Transcendence/Schanuel/Cube. The assembly is Price.Height.heightObstruction in ExtendedRiemannHypothesis/Price/TensorHeight.lean, and the passage from a profile to a price is ExtendedRiemannHypothesis/Price/HeightProfile.lean. ACT Lemma A.6 (p. 12) is a manuscript estimate of this kind; it is not used.

*Needs:* 6.1, 6.2, 8.2, 8.3; ArithmeticTensorPrices 1.5, 2.1–2.5, 8.5, 9.2.

Route:

1. *A profile.* For K containing i, the library builds a tight conic profile with the height property. Its ingredients are the robust bound and the multiplicity obstruction (8.3), the Euclidean modular functionals (8.2(b)) and the wire geometry (Layer 6).
2. *The price.* H = log₂ of the profile's tensor function, which is a geometric price over ℂ.
3. *Other K.* For general K, use K(i): a tensor over K is a tensor over K(i). The embeddings of K(i) restrict to those of K, each embedding of K having two extensions. Integrality at the places above 2 is the same. So the sum condition for K gives that for K(i) with every a_σ repeated.

Units. The library states the property in natural units. Scaling a_σ, b and δ by one positive factor preserves the condition Σ_σ (a_σ + b) < 0, so the statement in bits is equivalent.

Depth: at head level for the assembly and the statements of the bridge and height inputs; the folder Transcendence/Schanuel was followed only in part.

**Checks.**

- *One point.* With all legs at one point, H(T^⊗n − E) ≤ −nδ forces E = T^⊗n, since H ≥ 0 on nonzero tensors there. Take T = x, a nonzero algebraic integer. The conditions say log₂|σ(x)| ≤ a_σ for every σ, and x^n ∈ 2^k·O_K at the places above 2 with k ≥ −nb. Then log₂|N(x)| = Σ_σ log₂|σ(x)| ≤ Σ_σ a_σ, while N(x)^n is divisible by 2^(k[K:ℚ]), so log₂|N(x)| ≥ −b·[K:ℚ]. Together Σ_σ (a_σ + b) ≥ 0. That is the product formula for one nonzero entry.
- *Natural units.* e^(n·a) = 2^(n·a·log₂ e), so a rate of −1 nat is −1.443 bits.

### 9.2 Arithmetic geometric prices

Prove:

- (a) For every number field K and every embedding σ : K → ℂ there is a geometric price H over K that has the archimedean obstruction at all rates, and so at natural rates. It also satisfies H(T) ≤ UP_ℂ(σ(T)) for every placed tensor T over K, hence H ≤ UP_K.
- (b) For every number field K, one geometric price H over K has all of the following together: the obstruction at natural rates, the height inequality, H ≤ UP_K and H ≤ UP_ℂ on tensors with entries in ℤ, the product formula at the identity, placewise choice (3.1) and residue recovery (3.3).
- (c) Every field A of characteristic 0 algebraic over ℚ carries one geometric price with the product formula at every embedding of a number field into A. For algebraically closed A, the conclusion of 4.3 holds. Neither the obstruction nor the height inequality is claimed for this price.

Locator: OAI26lib, ExtendedRiemannHypothesis/Price/HeightProfile.lean (exists_of_heightObstruction) and Global.lean (Price.localProductFormula, ColdPrice.exists_pf), ABC/HeightPrice/Close.lean (HeightPrice.exists_price) and ABC/Cost/Main.lean (ABC.Cost.prices). ACT Theorem A.1 (p. 6) claims functionals of this kind in a measure form; it is not used.

*Needs:* 2.1, 2.2, 2.4(a), 3.1, 3.3, 4.3, 9.1; ArithmeticTensorPrices 8.5, 9.2, 11.1.

Route:

1. (a) Let H be the price of 9.1 for σ(K)(i), read on tensors over K through σ. It is a geometric price over K.
2. *Obstruction.* Suppose the obstruction at rates (α, γ) fails at T: for every n, T^⊗n = E + Z with ‖E‖_w ≤ 2^(−αn) at every infinite place and H(Z) ≤ n(H(T) − γ). Take a_σ = −α for every σ, b = 0 and δ = γ. The first condition of 9.1 holds with E, and the second with E = T^⊗n and k = 0. As Σ_σ(a_σ + b) = −α·[K:ℚ] < 0, this contradicts 9.1.
3. *Upper price.* A geometric price over ℂ is at most UP_ℂ, by the second Check of 2.2. Then UP_ℂ(σT) ≤ UP_K(T) (Conventions).
4. (b) Take the H of (a) for any embedding. 2.1 gives the height inequality, and 2.2 the product formula, since H ≤ UP_ℂ on integer tensors. 3.1 gives placewise choice, and 3.3 residue recovery.
5. (c) By (b) the hypothesis of 2.4(a) holds with geometric prices; then apply 4.3.

Depth: (a)–(c) in full, given 9.1, 2.1–2.4, 3.1, 3.3 and 4.3.

**Checks.**

- *The W-tensor.* Take V = e₁⊗e₁⊗e₂ + e₁⊗e₂⊗e₁ + e₂⊗e₁⊗e₁ on three points over ℚ. For ε ≠ 0, U_ε = ((e₁ + εe₂)^⊗3 − e₁^⊗3)/ε = V + ε·V′ + ε²·e₂^⊗3, with V′ = e₁⊗e₂⊗e₂ + e₂⊗e₁⊗e₂ + e₂⊗e₂⊗e₁. U_ε is a sum of two simple tensors with independent factors, so U_ε ≈ ⟨2⟩. If H(V) > H(⟨2⟩), choose k with k·(H(V) − H(⟨2⟩)) ≥ log₂ e and test the obstruction at T = V^⊗k with Z = U_ε^⊗kn, of price kn·H(⟨2⟩) ≤ n(H(T) − log₂ e). The Euclidean norm is multiplicative under ⊗, ‖V‖ = √3 and ‖U_ε − V‖ ≤ ε·(√3 + 1). So for ε ≤ 1/4 the error V^⊗kn − U_ε^⊗kn has norm at most kn·ε·(√3 + 1)·2.42^(kn−1) ≤ kn·ε·4^(kn). For a rational ε ≤ e^(−n)·4^(−kn)/(kn) this is at most e^(−n) = 2^(−n·log₂ e). So the obstruction at natural rates forces H(V) ≤ H(⟨2⟩), which is V₁ of the three points.
- *Two notions of upper price.* For T = I₂ at two points at distance 1, UP_ℂ(T) = UP_ℚ(T) = 1 and H(T) = 1, so the bound is attained.

### 9.3 Spectral points with non-tree wire pseudometrics

Prove:

- (a) Some spectral point on four parties over ℚ has a wire pseudometric that violates the four-point condition.
- (b) For every field A of characteristic 0 there is a price system on ℝ² over A (SpectralPointsOfPlacedTensors 5.1) whose wire pseudometric is the Euclidean distance and whose shared-bit price is V₁. On the corners of a unit square it gives a spectral point on four parties over A whose wire pseudometric is half the Euclidean distance. For a subfield of ℂ the restriction of the system over ℂ is such a system.
- (c) For every field A of characteristic 0 the crossing tensor has no cheap resolutions over A (SpectralPointsOfPlacedTensors 9.2).

Locator: elementary from earlier sections. OAI26 Theorem 1.1 (p. 2) claims (b) over every field and on every real Hilbert space, and its Theorem 1.2 (p. 3) claims spectral flats of every dimension over every field. They are unrefereed and not used. lean/OAI/LinearAlgebra/SpectralBooks proves statements that take a spectral flat as input, and no existence of flats over every field was found there.

*Needs:* 2.4(b), 5.3(b), 8.1, 9.1; SpectralPointsOfPlacedTensors 2.2, 4.1–4.4, 5.1, 9.2; ArithmeticTensorPrices 9.3.

Route:

1. (a) Contrapose 5.3(b) with 8.1.
2. (b) 9.1 gives a geometric price over ℂ, and 2.4(b) one over A. ArithmeticTensorPrices 9.3(b)–(c) turns it into the price system. On the square, V₁ = 2, so H = 2·log₂ Φ and d_Φ(i, j) = ‖i − j‖/2 (ArithmeticTensorPrices 9.3(d)). For a subfield of ℂ, restrict the geometric price; this is again a geometric price.
3. (c) ArithmeticTensorPrices 9.3(d) over A; over ℚ also from (a) and SpectralPointsOfPlacedTensors 9.2.

Not claimed: (b) and (c) in positive characteristic.

Depth: in full, given 2.4, 5.3, 8.1 and 9.1.

**Checks.**

- *Half the Euclidean distance.* On the unit square d_Φ(1, 3) + d_Φ(2, 4) = √2 ≈ 1.414 > 1 = d_Φ(1, 2) + d_Φ(3, 4) = d_Φ(2, 3) + d_Φ(1, 4).
- *Shared-bit price.* For the three corners 1, 2, 3 of the unit square, V₁ is half the perimeter of the triangle, (1 + 1 + √2)/2 ≈ 1.707, which is the price of the label Δ_(1,2,3)(2).

### Examples

The scalar case of the height obstruction; the W-tensor on three points; the unit square.

### Dependencies

9.1 uses 6.1, 6.2, 8.2, 8.3 and ArithmeticTensorPrices 1.5, 2.1–2.5, 8.5, 9.2. 9.2 uses 2.1, 2.2, 2.4, 3.1, 3.3, 4.3, 9.1 and ArithmeticTensorPrices 8.5, 9.2, 11.1. 9.3 uses 2.4, 5.3, 8.1, 9.1, SpectralPointsOfPlacedTensors 2.2, 4.1–4.4, 5.1, 9.2 and ArithmeticTensorPrices 9.3.

## Downstream consumers

- *Later roadmaps on one arithmetic price.* They can cite Layers 2–4 and 9.
- *A continuation of SpectralPointsOfPlacedTensors* on insertion of a party, curvature of price spaces and CAT(0) extensions of price systems. It cites 6.1 and 6.2 from here instead of restating them.
- *Existing roadmaps that could cite this one* (nothing is edited there):
  - AsymptoticSpectra next to 1.2 and Layer 3: 5.3(b) and 9.3;
  - SpectralPointsOfPlacedTensors next to 9.2: 9.3(c), which settles which side of its criterion holds over fields of characteristic 0;
  - ArithmeticTensorPrices next to 9.3(d) and Layers 11–12: 9.2, which makes its statements about geometric prices non-vacuous;
  - CATZeroSpaces after 6.2: 6.2;
  - GlobalNumberFields Layer 0: Layer 2 and 9.2, which reduce to the product formula with all legs at one point.

## Scope and ownership

This roadmap owns:

- local prices in the placement and residue prices (Layer 1);
- the implications among the arithmetic predicates of one price, their transport between fields, and the transfer of geometric prices to fields of characteristic 0 (Layer 2);
- placewise choice, one-sided prices, residue recovery and means of samples (Layers 3–4);
- transitivity of ⪯₂, modular functionals with their duality, and the crossing rule on four parties against modular functionals and spectral points (Layer 5);
- the wire laws and the tensor-free metric theorem (Layer 6), which no other roadmap states;
- wires from grids of triangle labels and the robust two-error bound (Layer 7);
- the existence statements of Layers 8 and 9.

Not restated here:

- everything ArithmeticTensorPrices and SpectralPointsOfPlacedTensors own;
- Strassen's duality theorem (AsymptoticSpectra 1.2);
- the CN inequality, Busemann convexity in CAT(0) spaces and the CAT(0) characterisation of inner product spaces (CATZeroSpaces 1.1, 2.1, 6.2);
- places, local degrees and absolute values above a place (GlobalNumberFields Layer 0, SubspaceTheorem 0.1).

Not in this roadmap, and owned by no roadmap:

- prices of tensors over a number field defined by integral dual tests, which appear only inside the route of 9.1;
- the one-step transfer criterion and the sharp entropy form of the two-error bound (ATG Theorem 8.1 is such a form, conditional);
- point counts of adelic balls;
- archimedean local functionals and pressures of graded arrays;
- tree decompositions under the crossing rule;
- insertion of a party on a segment and the curvature of price spaces beyond 6.1–6.2, with geodesic and CAT(0) extensions of price systems;
- the extension of modular functionals to modular prices (5.2) and the duality against modular prices;
- the upper-price hypothesis of 2.2 over K or ℚ instead of ℂ;
- Gauss extensions in positive characteristic (4.2) and the general-width form of 3.1;
- geometric prices and the crossing tensor in positive characteristic (9.3).

No overlap: ArithmeticTensorPrices proves the archimedean obstruction, the height inequality and the product formula only on matrices, diagonal tensors and cut prices (its 11.2–11.3, 12.2), and constructs no geometric price. Here they are related for every price and realised by one geometric price over every number field.

## Exact supplier contracts

### From Mathlib

- `exists_extension_of_le_sublinear` and `riesz_extension` (`Mathlib/Analysis/Convex/Cone/Extension.lean`): extension of a linear functional dominated by a sublinear one (4.1).
- `InnerProductSpace.ofNorm` (`Mathlib/Analysis/InnerProductSpace/OfNorm.lean`): the Jordan–von Neumann theorem (6.2).
- `Ultrafilter` (`Mathlib/Order/Filter/Ultrafilter/Defs.lean`) and limits along it (2.4, 6.2).
- `Polynomial.gaussNorm` (`Mathlib/RingTheory/Polynomial/GaussNorm.lean`) and `MvPowerSeries.gaussNorm` (`Mathlib/RingTheory/MvPowerSeries/GaussNorm.lean`): Gauss norms (4.2).
- `AbsoluteValue`, `IsNonarchimedean`, `EuclideanSpace`, `GaussianInt`: the carriers of ArithmeticTensorPrices.

### From Tau Ceti

- `TauCeti.CoordTensor`, `TauCeti.CoordTensor.restrictLE` and `TauCeti.asymptoticSpectrum`: the tensors and spectral points of the suppliers.
- `TauCeti.softMaximum` (`TauCeti/Analysis/SpecialFunctions/Log/SoftMaximum.lean`): soft maxima, through ArithmeticTensorPrices 8.1.
- `AddMonoidAlgebra.gaussNorm` and `AddMonoidAlgebra.gaussNorm_mul` (`TauCeti/Algebra/MonoidAlgebra/GaussNorm.lean`): the weighted Gauss norm, multiplicative for a nonarchimedean absolute value (4.2).
- `TauCeti.IsCATZeroSpace` (`TauCeti/Topology/MetricSpace/CATZero.lean`) and `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace` (`TauCeti/Topology/MetricSpace/CATZero/Geodesic.lean`): CAT(0) spaces and Busemann convexity (6.2).

### From TauCetiRoadmap.ArithmeticTensorPrices

- 1.1–1.5 transference and mesh separation (8.3); 2.1–2.5 places, heights, small scalars and adelic covering (Layer 2, 3.1, 9.1); 3.1 and 3.3 P-closeness and ranks under two errors (Layers 5, 7); 4.1–4.2 ⪯₂ and modular prices (Layer 5); 5.1–5.3 the crossing rule (5.3, 8.1); 6.1–6.2 tables and trimming, 7.1–7.3 block discounts (7.2, 8.2); 8.1–8.5 soft maxima, block families, flexible, local and geometric prices; 9.1–9.3 their laws; 10.2 forced values (Checks of 1.3); 11.1 the predicates; 12.1 and 12.3 samples, the product formula and places without a close sample.

### From TauCetiRoadmap.SpectralPointsOfPlacedTensors

- 1.2, 1.4 labels, wires and the restriction calculus; 2.2 strict comparison (5.3, 9.3); 3.1 the span lemma (8.3); 4.1–4.4 prices and the normalisation lemma (5.2, 6.1, 9.3); 5.1 price systems (6.1, 9.3); 6.1–6.5 wire systems, the upper price and half-perimeter widths (2.2, Layer 7, 8.3); 8.1 V₁; 9.1–9.3 the crossing tensor, the four-point criterion and three sites (5.3, 8.1, 8.2, 9.3).

### From TauCetiRoadmap.AsymptoticSpectra

- 1.2 the duality theorem (5.3); 3.1 coordinate tensors, restriction and tensor rank (2.4, 5.3).

### From TauCetiRoadmap.CATZeroSpaces

- 1.1 the CN inequality, 2.1 Busemann convexity, 6.2 normed CAT(0) spaces are inner product spaces (6.2).

### From TauCetiRoadmap.GlobalNumberFields

- Layer 0: places and the functoriality of local absolute values under finite extensions, with local degrees (2.3).

### From TauCetiRoadmap.SubspaceTheorem

- 0.1: absolute values above a place of a number field (2.3).

## References

- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math, folder lean/OAI, commit d8a83e9, 2026. Machine-written, unrefereed, Apache-2.0. Module paths per section.
- [ATG] OpenAI, *Arithmetic tensor geometry*, preprint, 11 December 2026. Theorem 8.1 (p. 27). Unrefereed; analogue only.
- [ACT] OpenAI, *Adelic comparison for tensors and Hodge filtrations*, preprint, 11 December 2026. Theorem A.1 (pp. 6), Lemma A.6 (p. 12). Unrefereed; analogues only.
- [OAI26] OpenAI, *Euclidean geometry in the asymptotic spectrum of tensors*, preprint, 24 November 2026. Theorems 1.1 (p. 2), 1.2 (p. 3), 3.1 and 4.3 (Section 1.3, pp. 3–4). Unrefereed; analogues only.
- [FritzVS2] T. Fritz, *Abstract Vergleichsstellensätze for preordered semifields and semirings II*, arXiv:2112.05949v5. Theorem 2.4 (p. 10). Lead for 5.2.
