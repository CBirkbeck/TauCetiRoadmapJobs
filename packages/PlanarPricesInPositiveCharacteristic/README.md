# Roadmap: planar prices in positive characteristic

**Summary.** A dual-test price on a set of sites over a field K is a nonnegative function of the tensors over K whose legs are placed at the sites, additive under ⊗ and monotone under restriction, subject to a transaction law: an object obtained asymptotically from a finite menu, through spans tested by dual vectors, costs no more than some item on the menu. Over every field of characteristic 0 the Euclidean plane carries a dual-test price whose wire pseudometric is the Euclidean distance, by a route through number fields that does not reach positive characteristic. This roadmap proves the same in every positive characteristic, by an obstruction in characteristic p, and passes from planar dual-test prices to geometric prices, price systems and spectral points over every field.

The headline theorems:

- *No exact resolution modulo m.* For every integer m ≥ 2 the crossing tensor, the product of the wires 1–3 and 2–4 on four parties, has no exact resolution modulo m: for some D ≥ 1 and infinitely many w, no sum of at most 2^⌊w/D⌋ square terms of load at most w, with integral tables bounded by 2^w, is congruent to its w-th power modulo m. Hence it has no cheap resolutions over any 𝔽_p.
- *Planar prices.* For every prime p and every field K of characteristic p, some dual-test price on ℝ² over K has wire pseudometric ‖a − b‖. With characteristic 0, this holds over every field.
- *From dual-test prices to geometric prices.* Over every field, every price system, given the value −∞ at zero tensors, is a local price for the trivial absolute value at its shared-bit price, which is the first intrinsic volume V₁ on convex sets; pointwise minimal dual-test prices on ℝ² with Euclidean wires are geometric prices. So over every field there are a geometric price, a price system on the plane with Euclidean wires and shared-bit price V₁, and Euclidean spectral points on finite planar sets, and the crossing has no cheap resolutions.
- *The planar forms.* For each prime p, five planar statements in characteristic p, from a geometric price over 𝔽̄_p and Euclidean spectral points on finite planar sets to planar dual-test prices and no cheap resolutions over 𝔽_p, are equivalent, and they hold.

ArithmeticTensorPricesPartII supplies dual-test prices and their laws, the tensor-free metric theorem, the diagonal argument and the characteristic-0 statements. SpectralPointsOfPlacedTensors supplies price systems, the crossing tensor with its four-point criterion, and the five laws characterising V₁. ArithmeticTensorPrices supplies local and geometric prices.

Layer 1 compares dual-test prices, price systems and local prices. Layer 2 reads the diagonal argument modulo m, and Layer 3 shows that no exact resolution modulo m exists. Layer 4 builds a non-tree dual-test price over 𝔽_p and spreads it over the plane. Layer 5 proves convexity, the shared bit and homogeneity, which make minimal planar dual-test prices geometric. Layer 6 states the planar forms, prime by prime and over every field.

## Conventions

- **Fields and characteristic.** K is a field, arbitrary unless a statement says otherwise. p is a prime, 𝔽_p is `ZMod p` and 𝔽̄_p is its algebraic closure (Mathlib `AlgebraicClosure`). m is an integer, m ≥ 2 unless a statement says otherwise. A number field is a field of characteristic 0 of finite degree over ℚ (Mathlib `NumberField`).
- **Inherited notation.** Placed tensors, grouped tensors, restriction ≤, ≈, ⊕, ⊗, ordinary sums, labels Δ_S(q), wires E_ab(q), prices, spectral points, price systems and their shared-bit prices δ, the crossing tensor X_w, the tensors Y₁ = E_12(2) ⊗ E_34(2) and Y₂ = E_23(2) ⊗ E_41(2), square terms of widths (u, v) and their load u + v, cheap resolutions over K and the first intrinsic volume V₁ of a finite point set are those of SpectralPointsOfPlacedTensors (Conventions, 1.1–1.4, 4.1, 5.1, 8.1, 9.1, 9.2). Soft maxima soft_w, block families, flexible and local prices, width functions, geometric prices, the trivial absolute value and the contraction form of a square term by four tables are those of ArithmeticTensorPrices (8.1–8.5, 5.1). Objects, c-short elements, dual tests at precision c and entropy b, words over an alphabet, asymptotic spans, "asymptotically below", live sets, dual-test prices, their wire pseudometric d_p, their widths w_p and their product topology, and the definitions of scales, hosts, soups, nearness, patches, the patch rule, kits, cost gates and compression, are those of ArithmeticTensorPricesPartII (8.4, 8.1).
- **The plane.** ℝ² is `EuclideanSpace ℝ (Fin 2)`. A dual-test price or a price system on ℝ² *has Euclidean wires* when its wire pseudometric is ‖a − b‖ for all a, b ∈ ℝ², the case a = b included; for a dual-test price that case is automatic, as a wire with both legs at one site costs 0.
- **Tree-like.** A function d on the pairs of four sites 1, 2, 3, 4 is tree-like when the largest of d(1, 2) + d(3, 4), d(1, 3) + d(2, 4) and d(1, 4) + d(2, 3) is attained at least twice (the four-point condition of SpectralPointsOfPlacedTensors, Conventions). It is *non-tree at the crossing pairing* when d(1, 3) + d(2, 4) > max(d(1, 2) + d(3, 4), d(1, 4) + d(2, 3)); every violation of the four-point condition on four distinct sites becomes this one after relabelling the sites. Witness: on the corners 1, 2, 3, 4 of a unit square in cyclic order, the Euclidean distance gives 2√2 ≈ 2.828 > 2 = 2, so it is non-tree at the crossing pairing.
- **Units and values at zero.** Logarithms are to base 2 and prices are in bits. Witness: a wire E_ab(4) between sites at distance 3 costs 3·log₂ 4 = 6 under every dual-test price with Euclidean wires. Dual-test prices and price systems take the value 0 at zero tensors; local and geometric prices take the value −∞ exactly there. Where a dual-test price or a price system is read as a local price, it is given the value −∞ at zero tensors, and conversely (ArithmeticTensorPrices, Conventions).
- **Reading the library.** OAI26lib is the formal library of the repository openai/math at commit 25d68c0; module paths are under lean/OAI/AlgebraicGeometry/FunctionFieldBSD/SpectralPrices (the folder FF below) or lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal (the folder D below). Its prices Price K S are the dual-test prices of ArithmeticTensorPricesPartII §8.4 in bits, with the same notion of short entries (an element is short whenever K is not a number field). Its flavour dyadic is the reading of ArithmeticTensorPricesPartII §8.1, and its flavour residue m is the residue reading at m of 2.1. Its Resolution m is an exact resolution modulo m (3.1). Its predicate NonTree, for a function of pairs on any type, says that some four points violate the four-point condition strictly; on four sites this is non-tree at the crossing pairing after relabelling.
- **Sources and route detail.** Every statement below has its route written here, except the four inputs of 2.2, which are stated with locators only, as the five inputs of ArithmeticTensorPricesPartII §8.1 are there, and the steps of 3.2, which are outlined. Each section has a line "Route detail": "in full" means that every step is written out here; otherwise the line names the steps written here and the OAI26lib modules whose theorems carry the others. The library is machine-written and unrefereed. OAI26TCD and OAI26 are unrefereed manuscripts; no statement rests on them, and they are compared with this roadmap in Scope and ownership.
- **Two routes.** The absence of cheap resolutions over 𝔽_p (3.3) has a second route through the statements of ArithmeticTensorPricesPartII: a geometric price over ℚ with the product formula (its 9.2(b)) has a residue geometric price over 𝔽_p (its 2.3(b)), and a geometric price over 𝔽_p excludes cheap resolutions (ArithmeticTensorPrices §9.3(d)). 3.3 for every m ≥ 2 follows from that route too, through a prime factor of m and 3.1(a)–(b). So 3.3 and everything in Layers 4–6 that uses it hold through either set of library inputs: those of 2.2, or those of ArithmeticTensorPricesPartII §8.1. Only 2.3, the failure of the patch rule at m, needs the inputs of 2.2. The sections concerned say so.
- **Formal statements.** The headline statements are stated against the pinned Mathlib and Tau Ceti in the companion Lean file, in the namespace of this roadmap; each declaration is named at its section. The encoding is that of ArithmeticTensorPrices and ArithmeticTensorPricesPartII (Conventions, "Formal statements"): a tensor on a finite set S of sites is a coordinate tensor whose parties are the points of S, that is, a placed tensor with its legs grouped at their sites (SpectralPointsOfPlacedTensors §1.3), and a function of placed tensors is a family of functions on the tensors on the finite sets of sites. A roadmap file cannot import another, so the definitions of the suppliers that the statements use are restated in the Lean file under their names there: `IsNonzero`, `label`, `pad`, `IsPrice`, `PriceSystem`, `PriceSystem.sharedBitPrice`, `firstIntrinsicVolume` and `HasCheapResolutions` of SpectralPointsOfPlacedTensors, and `softMax`, `IsIntegralRestriction`, `IsBlockFamily`, `IsFlexiblePrice`, `IsLocalPrice`, `moveSites` and `IsGeometricPrice` of ArithmeticTensorPrices, in the form ArithmeticTensorPricesPartII gives them. `label` is written over any type with 0 and 1, and the crossing tensor and the tensor Y₁^⊗u ⊗ Y₂^⊗v over a commutative ring are `crossingTensor` and `squareTensor`. Spectral points are the members of Tau Ceti's `TauCeti.asymptoticSpectrum` for restriction, powers are `npowRec`, and the parties 1, 2, 3, 4 of Layer 3 are 0, 1, 2, 3 of `Fin 4`. The statements of 1.5, 3.3, 5.2, the form (P′)_p of 6.3, and 6.4(b), (c), (d) and (f) are in the Lean file. The dual-test prices of Layers 1, 4 and 5, and with them 4.3, 5.4, the equivalence 6.1 and 6.4(a), are not: their transaction law moves legs along maps of sites, which may send distinct legs to one site. That is the grouping of legs of SpectralPointsOfPlacedTensors §1.1, which neither library has; ArithmeticTensorPricesPartII leaves its 8.4(d) out of its Lean file for the same reason. Joint convexity 5.1 is not stated there either, as its placements may also send distinct legs to one site. The residue reading of Layer 2 and the statement 3.2 are not stated there: their definitions are those of ArithmeticTensorPricesPartII §8.1, which its Lean file does not restate. 3.1 is a comparison on the way to 3.3, 6.2 is the characteristic-p case of 6.4, and 6.4(e) follows from 6.4(d) at the corners of a unit square; none of them is restated.

## Layer 1: Dual-test prices, price systems and local prices

This layer compares the three notions of price that the rest of the roadmap passes between. Outside number fields a dual test is an exact span, and dual-test prices and price systems are the same objects; every price system is a local price for the trivial absolute value.

### 1.1 Dual tests outside number fields

Prove: let K be a field that is not a number field, S a set of sites, A a set of objects over K with legs in S, t a tensor with index set X read as an object in a placement, and c, b reals. Then t is dual-tested by A at precision c and entropy b if and only if some set Q of at most 2^b tensors with index set X, each an object of A in the placement of t, has t in its K-linear span. Consequently an object x is asymptotically spanned by a set U of objects if and only if for every ε > 0 there is a finite set 𝒜 of pairs (ℓ, a), each a a restriction of a product of ℓ elements of U, such that for all large n the tensor x^⊗n is a K-linear combination of at most 2^(εn) words of length n over 𝒜; the precision plays no role. Locator: OAI26lib, FF/NonTree.lean (span), over 𝔽_p.

*Needs:* ArithmeticTensorPricesPartII §8.4; Mathlib `Submodule.exists_dual_map_eq_bot_of_notMem`.

Route: since K is not a number field, every element of K is c-short for every c (ArithmeticTensorPricesPartII §8.4), so the vectors f of a dual test are all vectors on X. If t lies in the span of Q, every f annihilating Q annihilates t. If not, the quotient of K^X by the span of Q is free, so some linear functional vanishes on the span and not at t (Mathlib `Submodule.exists_dual_map_eq_bot_of_notMem`); its values at the basis vectors form a vector f annihilating Q with Σ_x f(x)·t(x) ≠ 0. The statement on asymptotic spans is the first one at precision cn and entropy εn.

Route detail: in full.

**Checks.**

- *The hypothesis on K is needed.* Over ℚ take c = 1, t = (1, 0) and Q = {(1, 5)}. The 1-short elements of ℚ are the integers of absolute value at most 2, and an integral f with abs(f₁), abs(f₂) ≤ 2 and f₁ + 5f₂ = 0 has f₂ = 0, so f = 0. Thus t is dual-tested by Q at precision 1 and entropy 0, but t is not a multiple of (1, 5). Over 𝔽₃ the vector f = (1, 1) annihilates (1, 5), since 1 + 5 = 6 ≡ 0, and pairs to 1 with t, as the statement requires.
- *Degenerate.* With b < 0 the set Q is empty, and t is dual-tested exactly when t = 0, the only element of the span of the empty set.

### 1.2 Dual-test prices give price systems

Prove: let K be a field, X a set of sites and p a dual-test price on X over K.

- (a) The wire pseudometric d_p is a pseudometric on X.
- (b) For every finite S ⊆ X with at least two points, the function H_S on tensors on S, one leg at each point, with H_S(T) = p(T), is a price on S (SpectralPointsOfPlacedTensors §4.1) with sum constant w_p(S), and it takes the value 0 at zero tensors. With the zero function on single points, these functions form a price system on the pseudometric space (X, d_p) over K (SpectralPointsOfPlacedTensors §5.1), whose shared-bit price is w_p. Every object x with legs in S has p(x) = H_S of its grouped tensor.

Locator: OAI26lib, FF/Existence.lean (log, laws), where a dual-test price on a finite set of sites is read as a price with sum constant its width.

*Needs:* ArithmeticTensorPricesPartII §8.4; SpectralPointsOfPlacedTensors §§1.3, 4.1 and 5.1.

Route: (a) d_p(a, a) = 0 because a tensor with all legs at one site costs 0, d_p is symmetric because E_ab(2) and E_ba(2) are one object, and the triangle inequality follows from the restriction E_ac(2) ≤ E_ab(2) ⊗ E_bc(2) and additivity. (b) Monotonicity and additivity on nonzero tensors are laws of p. The sum law of ArithmeticTensorPricesPartII §8.4(a) with #J = 2 gives p(T + U) ≤ max(p(T), p(U)) + w_p(S). An object and its grouped tensor restrict to each other, since restriction of placed tensors is restriction of their grouped tensors (SpectralPointsOfPlacedTensors §1.3), so they have the same price; padding a tensor from S to S′ ⊇ S adds legs of dimension 1, which changes neither the object's class under restriction nor its price. The value on E_ab(2) is d_p(a, b), and the shared-bit price H_S(Δ_S(2)) is w_p(S) by definition.

API, proved here:

- *Pull-backs and multiples.* For a map g : S → S′ of sets of sites, a dual-test price q on S′ and c ≥ 0, the function x ↦ c·q(g_*x), with g_*x the object x with its legs moved by g, is a dual-test price on S whose wire pseudometric is c·d_q(g(a), g(b)). Route: the laws of a dual-test price are homogeneous in it; for the transaction law, if {x} is asymptotically below V on S, then {g_*x} is asymptotically below g_*V on S′, because a map of S′ to a finite nonempty set composed with g is a map of S to it, and the definition of "asymptotically below" quantifies over all such maps (ArithmeticTensorPricesPartII §8.4).

**Checks.**

- *Two sites.* For S = {a, b} at d_p(a, b) = ℓ, every nonzero tensor on S is ≈ a wire E_ab(r) with r its rank, so H_S = ℓ·log₂ rank, the only price system on two points at distance ℓ (SpectralPointsOfPlacedTensors §5.1). The sum constant ℓ = w_p({a, b}) is attained: e₀ ⊗ e₀ and e₁ ⊗ e₁ cost 0 and their sum E_ab(2) costs ℓ.
- *Degenerate.* Pulling back along a constant map g gives a dual-test price that vanishes on every object, since all legs then lie at one site; its wire pseudometric is 0.

### 1.3 Price systems are dual-test prices outside number fields

Prove: let K be a field that is not a number field and H a price system on a pseudometric space (X, d) over K. The function p on objects over K with legs in X, with p(x) the price H(T; y) of a placed tensor (T, y) representing x and p(0) = 0, is a dual-test price on X over K with d_p = d. This construction and that of 1.2 are mutually inverse between dual-test prices on X over K and price systems on X over K for pseudometrics on X.

*Needs:* 1.1, 1.2; ArithmeticTensorPricesPartII §8.4; SpectralPointsOfPlacedTensors §§1.3, 4.1, 4.4 and 5.1.

Route:

1. *Laws.* The price of a placed tensor does not depend on the finite set of sites used and is constant on ≈-classes of nonzero tensors (SpectralPointsOfPlacedTensors §§4.1 and 5.1), so p is well defined on objects; it is nonnegative, additive on nonzero objects, since a product of placed tensors groups to the Kronecker product of the grouped tensors up to ≈ (SpectralPointsOfPlacedTensors §1.3), and monotone under restriction.
2. *Transaction law.* Let {x} be asymptotically below a finite live set V, with x ≠ 0, the case x = 0 being trivial. Let S₀ be a finite set of sites containing the legs of x and of the members of V, with at least two points if X has; if X has fewer than two points, p is zero. Moving legs along a retraction of X onto S₀ fixes x and V, so the definition of "asymptotically below", read at that retraction with m = 1, the unit object as spectator and z = x, says that x is asymptotically spanned by V. By 1.1, for every ε > 0 and all large n, x^⊗n is a linear combination of at most 2^(εn) nonzero words of length n, each a restriction of a product of n members of V with nonzero factors. The sum law of the price system on S₀ (SpectralPointsOfPlacedTensors §4.4, read through §5.1) gives n·p(x) ≤ n·max_(y∈V) p(y) + δ(S₀)·εn, and a price of scale δ(S₀) = 0 vanishes on nonzero tensors. Divide by n and let ε → 0.
3. *Wires and inverses.* d_p(a, b) = H(E_ab(2)) = d(a, b) for a ≠ b. Starting from a dual-test price, the two steps return its values on grouped tensors, which are its values on objects by 1.2(b). Starting from H, 1.2 returns a price system that agrees with H on nonzero tensors, hence equals H by extensionality (SpectralPointsOfPlacedTensors §5.1).

Route detail: in full.

**Checks.**

- *Where the hypothesis enters.* Step 2 replaces a dual test by an exact span. Over ℚ the first Check of 1.1 shows that a dual test is weaker than a span, so the route does not apply over number fields; whether every price system over a number field is a dual-test price is not claimed.
- *A tree-like example.* For a nonempty proper subset A of four sites, the flattening rank across A is a spectral point (AsymptoticSpectra §3.2), so its finite model at scale 1 is a price system (SpectralPointsOfPlacedTensors §5.2), and over 𝔽_p it is a dual-test price. Its wire pseudometric is the cut pseudometric of A, which is tree-like: for A = {1, 2} the three pairing sums are 0, 2 and 2.

### 1.4 Dual-test prices as local prices

Prove: let K be a field, X a set of sites and p a dual-test price on X over K. The function F equal to p on nonzero objects and to −∞ at zero objects is a local price for the trivial absolute value of K on X at the width function w_p (ArithmeticTensorPrices §8.4), whose pair values are w_p({a, b}) = d_p(a, b).

*Needs:* 1.2, 1.5; ArithmeticTensorPrices §8.4.

Route: by 1.2, p restricted to the finite sets of sites is a price system on (X, d_p) with shared-bit price w_p, and every object has the price of its grouped tensor. By 1.5 that price system, given the value −∞ at zero tensors, is a local price for the trivial absolute value at its shared-bit price w_p.

Route detail: in full, given 1.5.

**Checks.**

- *Two sites.* On X = {a, b} with d_p(a, b) = g > 0, F is g·log₂ rank, the cut price of ArithmeticTensorPrices §8.4 for A = {a}. On the block family e₀ ⊗ e₀, e₁ ⊗ e₁ the direct-sum law reads F(E_ab(2)) = g = soft_g(0, 0).
- *Degenerate.* For the pull-back of a dual-test price along a constant map (1.2, API), w_p = 0 on every set of sites and F is 0 on every nonzero object; it is a local price at the zero width function, whose direct-sum law is the maximum.

### 1.5 Price systems as local prices

Prove: let K be a field and H a price system on a pseudometric space (X, d) over K (SpectralPointsOfPlacedTensors §5.1), with shared-bit price δ. Then δ is a width function on X (ArithmeticTensorPrices §8.4) with δ({a, b}) = d(a, b) for a ≠ b, and the function F equal to H on nonzero placed tensors over K with sites in X and to −∞ at zero tensors is a local price for the trivial absolute value of K at the width function δ. This is the converse of ArithmeticTensorPrices §9.3(b), and it belongs with the laws of local prices of ArithmeticTensorPrices, its Layer 9; it is stated here. Lean: F is `PriceSystem.toLocalPrice`, and the statement is `PriceSystem.isLocalPrice`.

*Needs:* SpectralPointsOfPlacedTensors §§1.3, 1.4, 4.1, 4.2 and 5.1; ArithmeticTensorPrices §§8.1–8.4.

Route:

1. *Width function.* δ(S) = H_S(Δ_S(2)) is nonnegative for nonempty S, a price being nonnegative on nonzero tensors (SpectralPointsOfPlacedTensors §4.1, API); δ({a}) = 0, and δ({a, b}) = d(a, b) for a ≠ b (SpectralPointsOfPlacedTensors §5.1).
2. *Flexible price.* F is −∞ exactly at zero tensors. F(T ⊗ U) = F(T) + F(U): a product of placed tensors is zero exactly when a factor is, and otherwise H is additive on it, products of placed tensors grouping to Kronecker products up to ≈ (SpectralPointsOfPlacedTensors §1.3). For c ≠ 0, cT ≈ T, so F(cT) = F(T) = log₂ 1 + F(T). The valuation ring of the trivial absolute value is K (ArithmeticTensorPrices §8.3), so F must be monotone under all restrictions; it is, as a restriction of a zero tensor is zero and H is monotone on nonzero tensors. Padding does not change F, by condition (i) of SpectralPointsOfPlacedTensors §5.1.
3. *Block families are direct sums.* Let T₁, …, T_m be a block family on a nonempty finite S ⊆ X (ArithmeticTensorPrices §8.2), read on the grouped tensors on S. At each site of S the indices used by the members are disjoint, so the 0/1 matrix sending an index used by T_i to its copy in the i-th summand, and an index used by no member to 0, maps Σ_i T_i onto ⊕_i T_i: a nonzero coordinate of the sum is a coordinate of exactly one member, and all its indices go to that member's summand. The converse restriction is SpectralPointsOfPlacedTensors §1.4(c). So Σ_i T_i ≈ ⊕_i T_i on S.
4. *The direct-sum law.* If S has at least two points and δ(S) > 0, then H_S = δ(S)·log₂ Φ on nonzero tensors for a spectral point Φ on S (SpectralPointsOfPlacedTensors §4.2), and Φ is additive under ⊕ and 0 at zero tensors. So 2^(F(Σ_i T_i)/δ(S)) = Φ(⊕_i T_i) = Σ_i 2^(F(T_i)/δ(S)), a zero member contributing 2^(−∞) = 0, which says F(Σ_i T_i) = soft_(δ(S))(F(T₁), …, F(T_m)) (ArithmeticTensorPrices §8.1); when every member is zero both sides are −∞. If δ(S) = 0 or S is a single point, H vanishes on nonzero tensors on S (SpectralPointsOfPlacedTensors §§4.2 and 5.1), and the law is soft₀, the maximum: the sum is nonzero exactly when some member is.

Route detail: in full.

**Checks.**

- *The value −∞ at zero is needed.* On two points at distance g > 0, with the value 0 at zero tensors, the block family E_ab(2), 0 would ask g = soft_g(g, 0) = g·log₂(2 + 1) ≈ 1.585·g; with −∞ it asks g = soft_g(g, −∞) = g.
- *Distance 0.* On two points at distance 0 the only price system is zero (SpectralPointsOfPlacedTensors §5.1, Checks), δ = 0, and the law is the maximum: the block family e₀ ⊗ e₀, e₁ ⊗ e₁ sums to E_ab(2), of value 0 = max(0, 0).
- *A label is a block family.* For the cut price of ArithmeticTensorPrices §8.4 across {a} on S = {a, b, c}, read as a price system, δ(S) = g, and Δ_S(2) is the sum of the block family e₀ ⊗ e₀ ⊗ e₀, e₁ ⊗ e₁ ⊗ e₁ of value 0; the law gives soft_g(0, 0) = g = δ(S), the value of Δ_S(2) by definition.

### Examples

A dual test over ℚ that is not a span; two sites; the cut pseudometric of a flattening rank on four sites; block families on two and three points.

### Dependencies

1.1 uses ArithmeticTensorPricesPartII §8.4 and Mathlib's dual of a free quotient. 1.2 uses ArithmeticTensorPricesPartII §8.4 and SpectralPointsOfPlacedTensors §§1.3, 4.1 and 5.1. 1.3 uses 1.1, 1.2, ArithmeticTensorPricesPartII §8.4 and SpectralPointsOfPlacedTensors §§1.3, 4.1, 4.4 and 5.1. 1.4 uses 1.2, 1.5 and ArithmeticTensorPrices §8.4. 1.5 uses SpectralPointsOfPlacedTensors §§1.3, 1.4, 4.1, 4.2 and 5.1 and ArithmeticTensorPrices §§8.1–8.4.

## Layer 2: The residue reading of the diagonal argument

ArithmeticTensorPricesPartII §8.1 proves that the two-error crossing rule fails by a diagonal argument with dyadic weights and nearness modulo 2. This layer reads the same definitions with residue weights and nearness modulo m, and proves that the patch rule then fails for every m ≥ 2.

### 2.1 The residue reading at m

Define: for an integer m ≥ 2, the residue reading at m of the definitions of ArithmeticTensorPricesPartII §8.1 keeps every clause there except these five, in which a power of 2 that weights a term becomes the indicator of a zero exponent and the modulus 2 becomes m.

- (i) *Hosts.* The value of a host F at an input x is F_m(x) = Σ_c Π_p F(p, x(p), 0, c_p), the sum over the wirings c: only the pin 0 counts, in place of the weights 2^(−i) of the pins i.
- (ii) *Soups.* The value of a soup is S_m(x), the sum over the multisets μ of rows valid at x with Σ_(r∈μ) e(r) = 0 of the product of their weights, in place of the weight 2^(Σ e(r)).
- (iii) *Kits and compression.* The bundle value of kits K_1, …, K_k at bits x_i and an integer j is the sum, over the tuples of configurations whose total cost the gate accepts with j and whose exponent j + c(τ) is 0, of the product of their weights. In the compression property the factor 2^j of the product of slab values becomes 1 if j = 0 and 0 otherwise.
- (iv) *Nearness.* Reals u and u′ are ε-near modulo m when abs(u − u′ − m·z) ≤ ε for some integer z.
- (v) *Patch rule.* In the patch rule, the identity becomes: every exponent e_j is 0, and at every value of the legs the partition function is congruent modulo m to Σ_j (partition function of P_j).

Scales, derivability, fastness, smallness, the bounds on the exponents e_j, slabs and the sizes of compressions are unchanged. The patch rule at m and the compression property at m are the patch rule and the compression property in this reading. Locator: OAI26lib, D/Flavor.lean (Flavor, cash, modulus, Expands), D/Near.lean (Near), D/Soup.lean (Soup.term, Host.val), D/GrammarKnit.lean (bundleValue), D/GrammarSpec.lean (Compression) and D/PatchSpec.lean (PatchRule), each at the flavour residue m.

*Needs:* ArithmeticTensorPricesPartII §8.1.

API, proved here:

- In the residue reading, host values and soup values are integers, and for integers and 0 ≤ ε < 1/2, ε-nearness modulo m is congruence modulo m.
- ε-nearness and δ-nearness modulo m compose to (ε + δ)-nearness modulo m, the integers z adding.

**Checks.**

- *The reading at 2 is not the dyadic reading.* A host whose pin counts at an input are 0 at the pin 0 and 1 at the pin 1 has value 2^(−1)·1 = 1/2 in the reading of ArithmeticTensorPricesPartII §8.1 and value 0 in the residue reading at 2.
- *Nearness on integers.* 7 and 1 are 0-near modulo 3, as 7 − 1 − 3·2 = 0; 7 and 2 are not 1/4-near modulo 3, since 5 − 3z is never in [−1/4, 1/4].
- *Negative ε.* For ε < 0 no two reals are ε-near modulo m, so nearness is congruence only for 0 ≤ ε < 1/2.

### 2.2 The inputs at m

Prove, as the inputs of 2.3, for every integer m ≥ 2, in the residue reading at m:

- (a_m) *Host diagonal.* At every scale there is a fast host F such that every soup S that is small and fast of type B has an input x with F_m(x) = 1 + S_m(x).
- (c_m) *Patch implies compression.* The patch rule at m implies the compression property at m.
- (d_m) *Phase A.* The compression property at m implies: there is T₀ such that at every scale with T ≥ T₀ every fast host F has a soup A, small and fast of type A, with F_m(x) and A_m(x) 1/4-near modulo m at every input x.
- (e_m) *Phase B.* The compression property at m implies: there is T₀ such that at every scale with T ≥ T₀ every soup A that is small and fast of type A has a soup B, small and fast of type B, with A_m(x) and B_m(x) 1/4-near modulo m at every input x.

Locator: OAI26lib, the declarations Host.stepFlavor, PatchImpliesCompression.stepFlavor, CompressionImpliesPhaseA.stepFlavor and Recut.stepFlavor at the flavour residue m, as applied in FF/NoPatch.lean (no_patch); the statements are D/Host.lean (HostDiagonal), D/GrammarSpec.lean (PatchImpliesCompression), D/Final.lean (PhaseA, CompressionImpliesPhaseA) and D/SoupFast.lean (PhaseB). The definitions of D take the flavour as a parameter, so each input is stated once for both readings, and ArithmeticTensorPricesPartII §8.1 reads its inputs (a), (c), (d) and (e) at the flavour dyadic. The input (b) there, from the crossing rule to the patch rule, has no counterpart here; 3.2 takes its place.

*Needs:* 2.1; ArithmeticTensorPricesPartII §8.1.

Route detail: (a_m)–(e_m) are stated here with locators only; their proofs are the library's, in the modules HostSimulate, GrammarStep, PhaseA, PhaseBOutput, DiskPanel, DiskRouting and the four Separator modules of D, which FF/NoPatch.lean imports.

### 2.3 The patch rule fails at every m

Prove: for every integer m ≥ 2 the patch rule at m fails. Locator: OAI26lib, FF/NoPatch.lean (no_patch) and D/Final.lean (diagonal_impossible).

*Needs:* 2.1, 2.2; ArithmeticTensorPricesPartII §8.1.

Route:

1. Suppose the patch rule at m holds. By (c_m) the compression property at m holds.
2. *Two phases.* Scales with arbitrarily large T exist (ArithmeticTensorPricesPartII §8.1, step 2 of its route). Take one with T beyond the thresholds of (d_m) and (e_m), and the host F of (a_m) there. By (d_m) some soup A, small and fast of type A, has F_m(x) and A_m(x) 1/4-near modulo m, and by (e_m) some soup B, small and fast of type B, has A_m(x) and B_m(x) 1/4-near modulo m, at every input. By the API of 2.1, F_m(x) and B_m(x) are 1/2-near modulo m at every input.
3. *Diagonal.* By (a_m) some input x has F_m(x) = 1 + B_m(x). Then abs(1 − m·z) ≤ 1/2 for an integer z. But abs(1 − m·z) ≥ 1 for every integer z when m ≥ 2: it is 1 at z = 0 and at least m·abs(z) − 1 ≥ 1 otherwise.

Route detail: the assembly from (a_m)–(e_m) is written here in full.

**Checks.**

- *m ≥ 2 is needed in the last step.* At m = 1 the integer z = 1 gives abs(1 − 1·1) = 0 ≤ 1/2, and the argument proves nothing.
- *Budgets.* 1/4 + 1/4 = 1/2 < 1, so two nearnesses leave room for the final contradiction at every m ≥ 2; at m = 2 and z = 1 the value abs(1 − 2) = 1 exceeds 1/2.

### Examples

Host values with weighted pins; congruences of integer values modulo 3; the final inequality abs(1 − m·z) ≥ 1.

### Dependencies

2.1 uses ArithmeticTensorPricesPartII §8.1. 2.2 uses 2.1 and ArithmeticTensorPricesPartII §8.1. 2.3 uses 2.1, 2.2 and ArithmeticTensorPricesPartII §8.1.

## Layer 3: Exact resolutions of the crossing modulo an integer

### 3.1 Exact resolutions, prime factors and cheap resolutions over 𝔽_p

Define: for an integer m ≥ 1, the crossing has an exact resolution modulo m when for every integer D ≥ 1 and all large w there are at most 2^⌊w/D⌋ square terms of load at most w (contractions of four tables, ArithmeticTensorPrices §5.1) whose tables are integral and bounded by 2^w in absolute value, and whose sum is congruent to X_w modulo m at every coordinate. Lean: `HasExactResolutionMod`, for natural m, with the tensors `crossingTensor` and `squareTensor` over ℤ and the congruence read in `ZMod m`. Prove:

- (a) For m ≥ 1 and every divisor m′ ≥ 1 of m, an exact resolution modulo m is an exact resolution modulo m′.
- (b) For a prime p, the crossing has an exact resolution modulo p if and only if it has cheap resolutions over 𝔽_p (SpectralPointsOfPlacedTensors §9.2; `HasCheapResolutions`).
- (c) The bound 2^w on the tables is no restriction modulo m: for 2^w ≥ m every family of square terms with integral tables is congruent modulo m, term by term, to one with tables in {0, …, m − 1}.

Locator: OAI26lib, FF/Exact.lean (Resolution), which takes the square terms with tables bounded by 2^w and ignores their exponents.

*Needs:* ArithmeticTensorPrices §5.1; SpectralPointsOfPlacedTensors §§9.1 and 9.2.

Route: (a) reduce the congruence modulo m′. (c) A contraction of four tables modulo m depends only on the tables modulo m. (b) A square term over any commutative ring is a restriction of Y₁^⊗u ⊗ Y₂^⊗v by its four tables, and conversely (SpectralPointsOfPlacedTensors §9.1, ArithmeticTensorPrices §5.1). Given an exact resolution modulo p, reduce the tables modulo p: X_w over 𝔽_p becomes a sum of at most 2^⌊w/D⌋ ≤ 2^(w/D) square terms over 𝔽_p of load at most w. Given cheap resolutions over 𝔽_p and D ≥ 1, take them at 2D: for all large w, X_w over 𝔽_p is a sum of at most 2^(w/(2D)) square terms, and 2^(w/(2D)) ≤ 2^⌊w/D⌋ for w ≥ 2D. Lift each table entrywise to {0, …, p − 1}, which is bounded by 2^w once 2^w ≥ p; the integral sum is congruent to X_w modulo p.

Route detail: in full.

**Checks.**

- *The case D = 1.* The exact resolution of SpectralPointsOfPlacedTensors §9.1 writes X_w as a sum of 2^w = 2^⌊w/1⌋ square terms of load w with tables of entries 0 and ±1, so the clause D = 1 holds for every m.
- *Degenerate modulus.* Every congruence modulo 1 holds, so the empty family is an exact resolution modulo 1; the statements of 3.3 need m ≥ 2.
- *Lifting.* Over 𝔽₃ a table entry −1 lifts to 2, which is at most 2^w for w ≥ 1; modulo 6 an exact resolution is one modulo 2 and one modulo 3.
- *The floor.* At w = 7 and D = 2 the bound is 2^⌊7/2⌋ = 8 terms, against 2^(7/2) ≈ 11.31 for the real exponent of cheap resolutions; for w ≥ 2D the cheap count at 2D, 2^(w/(2D)), stays below the floor: at w = 7, D = 2 it is 2^(7/4) ≈ 3.36 ≤ 8.

### 3.2 An exact resolution gives the patch rule

Prove: for an integer m ≥ 2, if the crossing has an exact resolution modulo m, the patch rule at m (2.1) holds, with M = 1. Locator: OAI26lib, FF/Exact.lean (digits, of_thin, of_spot, depth_lemma, straighten and the proof of impossible), with the polygon calculus of D/PatchFinish.lean.

*Needs:* 2.1, 3.1; ArithmeticTensorPricesPartII §8.1; SpectralPointsOfPlacedTensors §9.1.

Route outline, the library's steps:

1. *The initial polygon.* A patch with at most K vertices, rules small at width w and s legs has s ≤ 4K, and its partition function at the legal values of the legs is the evaluation of a planar web drawn in a polygon with the legs on its boundary, of size bounded in terms of K at width w.
2. *Thin webs.* Put k = ⌊w/J⌋ with J = N² + 1 and N = 4K. If the web, with every strand fattened to a bundle of k strands, has no crossing, its evaluation is thin, and writing each of its values modulo m as a sum of at most m digits in {−1, 0, 1} gives, for all large w, at most 2^⌊w/D⌋ pieces with exponent 0 and rules small at width 1000w, whose sum is congruent to it modulo m.
3. *Straightening.* Otherwise the web has a spot where two bundles of k strands cross. Replace the crossing there by the square terms of an exact resolution modulo m at width k, taken at 2D: at most 2^⌊k/(2D)⌋ terms with tables bounded by 2^k. Each child web has energy smaller by at least k, and its size bound grows by a fixed amount. The initial energy is at most 32·N⁴·w, so the recursion has depth bounded in terms of N, and for all large w the total count stays below 2^⌊w/D⌋.
4. *Masks.* Restricting the pieces to the legal values of the legs gives at most 2^(2w) connected disk patches with at most 3s vertices and the legs in order on the boundary, all exponents 0, and the congruence of the patch rule at m.

Route detail: an outline of the library's steps; the steps are theorems of FF/Exact.lean and D/PatchFinish.lean.

**Checks.**

- *Only congruences are used.* Step 2 needs only that every residue modulo m is a sum of at most m digits in {−1, 0, 1}, for instance 4 ≡ 1 + 1 + 1 + 1 modulo 5; it never compares real sizes, which is why no error term of the two-error rule appears.

### 3.3 No exact resolution modulo any m ≥ 2

Prove: for every integer m ≥ 2 the crossing has no exact resolution modulo m. In particular, for every prime p the crossing has no cheap resolutions over 𝔽_p. Locator: OAI26lib, FF/Exact.lean (impossible, for every m ≥ 2). Lean: `not_hasExactResolutionMod`; the statement over 𝔽_p is `not_hasCheapResolutions` (6.4(f)) at `ZMod p`.

*Needs:* 2.3, 3.1, 3.2.

Route: an exact resolution modulo m would give the patch rule at m by 3.2, against 2.3. The statement over 𝔽_p is 3.1(b) at m = p.

Second route, through the statements of ArithmeticTensorPricesPartII. Let m ≥ 2 have the prime factor p. By 3.1(a) and (b) an exact resolution modulo m gives cheap resolutions over 𝔽_p. ArithmeticTensorPricesPartII §9.2(b) at K = ℚ gives a geometric price over ℚ with the product formula at the identity of ℚ; ArithmeticTensorPricesPartII §2.3(b), along the surjection ℤ → 𝔽_p, gives a geometric price over 𝔽_p; and ArithmeticTensorPrices §9.3(d) excludes cheap resolutions over 𝔽_p.

Route detail: in full, given 2.3, 3.1 and 3.2; the second route is in full given the cited sections.

**Checks.**

- *The failure needs D ≥ 2.* By the first Check of 3.1 the clause D = 1 holds for every m, so the statement is that for some D ≥ 2 the clause fails for infinitely many w.

### Examples

The binor resolution with 2^w terms; resolutions modulo 6 reduced modulo 2 and 3; digits modulo 5.

### Dependencies

3.1 uses ArithmeticTensorPrices §5.1 and SpectralPointsOfPlacedTensors §§9.1 and 9.2. 3.2 uses 2.1, 3.1, ArithmeticTensorPricesPartII §8.1 and SpectralPointsOfPlacedTensors §9.1. 3.3 uses 2.3, 3.1 and 3.2; its second route uses 3.1, ArithmeticTensorPricesPartII §§2.3 and 9.2, and ArithmeticTensorPrices §9.3.

## Layer 4: Planar dual-test prices in positive characteristic

### 4.1 Non-tree dual-test prices and cheap resolutions

Prove: let K be a field and 1, 2, 3, 4 four sites.

- (a) If some dual-test price on the four sites over K has a wire pseudometric that is not tree-like, the crossing has no cheap resolutions over K.
- (b) If K is not a number field and the crossing has no cheap resolutions over K, some dual-test price on the four sites over K has a wire pseudometric that is non-tree at the crossing pairing.

Locator: OAI26lib, FF/NonTree.lean (buy, non_tree), for (b) over 𝔽_p.

*Needs:* 1.1, 1.2; ArithmeticTensorPricesPartII §8.4; SpectralPointsOfPlacedTensors §§4.2, 4.3, 9.1 and 9.2.

Route:

1. (a) By 1.2 the dual-test price p is a price on the four sites with scale w_p of all four sites, which is at least the largest distance (SpectralPointsOfPlacedTensors §4.3) and so positive, as a pseudometric that is not tree-like is not zero. By SpectralPointsOfPlacedTensors §4.2, p = w_p·log₂ F on nonzero tensors for a spectral point F, whose wire pseudometric d_p/w_p is not tree-like. SpectralPointsOfPlacedTensors §9.2, with its relabelling of the parties, excludes cheap resolutions.
2. (b) Suppose no dual-test price on the four sites over K is non-tree at the crossing pairing, so that every one has p(E_13(2) ⊗ E_24(2)) = d_p(1, 3) + d_p(2, 4) ≤ max(p(Y₁), p(Y₂)), by additivity. By separation (ArithmeticTensorPricesPartII §8.4(b)), {E_13(2) ⊗ E_24(2)} is asymptotically below the finite live set {Y₁, Y₂}; read at the identity map with m = 1 and the unit spectator, the crossing is asymptotically spanned by {Y₁, Y₂}.
3. By 1.1, for every ε > 0 and all large n, X_n = (E_13(2) ⊗ E_24(2))^⊗n is a K-linear combination of at most 2^(εn) words of length n. Each word is a restriction of a product of n factors Y₁ or Y₂, so it and its scalar multiples are square terms of load n (SpectralPointsOfPlacedTensors §9.1). Taking ε = 1/D for each D gives cheap resolutions over K, against the hypothesis.

Route detail: in full.

**Checks.**

- *Tree-like prices exist.* The cut pseudometric of the second Check of 1.3 comes from a dual-test price over 𝔽_p and is tree-like, so (b) asserts the existence of a different price, not a property of all of them.
- *The crossing pairing.* For the Euclidean square of the Conventions the crossing pairing gives 2√2 ≈ 2.828 against 2 and 2, the form of the violation that (b) produces.

### 4.2 From four sites to the plane

Prove: let K be a field. If some dual-test price over K on a finite set of sites has a wire pseudometric that violates the four-point condition, some dual-test price on ℝ² over K has Euclidean wires. Conversely, a dual-test price on ℝ² with Euclidean wires, pulled back to the corners of a unit square, is non-tree at the crossing pairing. Locator: OAI26lib, FF/Existence.lean (the instance of Existence, through Geometry and plane) and Schanuel/Cube/Geodesic.lean (plane); ArithmeticTensorPricesPartII §8.4(d), step 5 of its route, does the same over ℚ.

*Needs:* 1.2; ArithmeticTensorPricesPartII §§6.1, 6.2 and 8.4; Mathlib `IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed`.

Route:

1. *A class of pseudometrics.* Let 𝒞_K be the class of the wire pseudometrics of dual-test prices over K on nonempty finite sets of sites. It is closed in each ℝ^(I×I): if d_j → d, the prices lie in the compact set of dual-test prices with wire pseudometric at most the bound sup_j d_j (ArithmeticTensorPricesPartII §8.4(c)), and a limit point has wire pseudometric d, evaluations being continuous. It is stable under pull-backs along maps of finite sets and under positive multiples (1.2, API). It allows insertion of a point at every fraction t of a segment: ArithmeticTensorPricesPartII §8.4(c), with the inclusion of I in I ⊔ {∗} and its two left inverses sending ∗ to a and to b, gives d(a, ∗) ≤ t·d(a, b) and d(∗, b) ≤ (1 − t)·d(a, b), and the triangle inequality makes both equalities. Its members satisfy the two laws of ArithmeticTensorPricesPartII §6.1, by ArithmeticTensorPricesPartII §8.4(a).
2. *Finite planar sets.* By hypothesis some member violates the four-point condition, so ArithmeticTensorPricesPartII §6.2(a) puts every finite subset of ℝ² with the Euclidean distance in 𝒞_K: each finite S ⊂ ℝ² carries a dual-test price over K with Euclidean wires on S.
3. *The plane.* Fix o ∈ ℝ² and put D(x, y) = ‖x − o‖ + ‖x − y‖ + ‖y − o‖. For a finite S ∋ o, pull the price of step 2 back along a map r of ℝ² onto S sending each point to a nearest point of S; this is a dual-test price on ℝ² (1.2, API) with wire pseudometric ‖r(x) − r(y)‖ ≤ D(x, y), Euclidean on S. The sets of dual-test prices on ℝ² over K with wire pseudometric at most D and Euclidean on S are closed, nonempty, contained in a compact set (ArithmeticTensorPricesPartII §8.4(c)), and directed, the set for S ∪ S′ lying in those for S and for S′. Their intersection is nonempty (Mathlib `IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed`), and a member has Euclidean wires.
4. *Converse.* On the corners of a unit square the Euclidean distance is non-tree at the crossing pairing (Conventions), and pulling back keeps the wire values.

Route detail: in full.

**Checks.**

- *Three sites never suffice.* Every pseudometric on three points is a tripod metric (SpectralPointsOfPlacedTensors §9.3), so a violation of the four-point condition needs four sites, as the hypothesis has.
- *The bound D.* For o = (0, 0), S = {o, (1, 0)}, x = (2, 0) and y = (0, 3), the nearest points are r(x) = (1, 0) and r(y) = o, so ‖r(x) − r(y)‖ = 1, below D(x, y) = 2 + √13 + 3 ≈ 8.606.

### 4.3 Planar dual-test prices in characteristic p

Prove: let p be a prime and K a field of characteristic p. Some dual-test price on ℝ² over K has Euclidean wires. Locator: OAI26lib, FF/Spec.lean (the class Existence), FF/Existence.lean (its instance) and FF/NonTree.lean (non_tree); the library's consumer is AlgebraicGeometry/FunctionFieldBSD/RankTests/Rectangles/Shear.lean (shear_hard).

*Needs:* 3.3, 4.1, 4.2; ArithmeticTensorPricesPartII §8.4; Mathlib `ZMod.castHom`.

Route:

1. The crossing has no cheap resolutions over 𝔽_p (3.3), and 𝔽_p is not a number field, so 4.1(b) gives a dual-test price on four sites over 𝔽_p that is non-tree at the crossing pairing.
2. 4.2 over 𝔽_p gives a dual-test price on ℝ² over 𝔽_p with Euclidean wires.
3. Change the field along the embedding 𝔽_p → K (Mathlib `ZMod.castHom`) by ArithmeticTensorPricesPartII §8.4(c). The wires E_ab(2) have entries 0 and 1, so they are the images of the wires over 𝔽_p, and the wire pseudometric is unchanged.

The input of step 1 holds through either route of 3.3, so the statement holds through the inputs of 2.2 or through those of ArithmeticTensorPricesPartII §8.1 (Conventions, "Two routes").

Route detail: in full, given 3.3.

**Checks.**

- *Infinite fields of characteristic p.* The statement covers 𝔽₂(t), which is infinite; the route reaches it from 𝔽₂ by step 3 and never asks whether the field is finite.
- *Why not characteristic 0 by this route.* Step 1 uses 4.1(b), which needs a field that is not a number field, and over ℚ a dual test is weaker than a span (1.1, first Check). The characteristic-0 statement is ArithmeticTensorPricesPartII §8.4(d), by its robust bound.

### Examples

The Euclidean square on four sites; cut pseudometrics; nearest-point maps onto finite planar sets; 𝔽₂(t).

### Dependencies

4.1 uses 1.1, 1.2, ArithmeticTensorPricesPartII §8.4 and SpectralPointsOfPlacedTensors §§4.2, 4.3, 9.1 and 9.2. 4.2 uses 1.2, ArithmeticTensorPricesPartII §§6.1, 6.2 and 8.4 and Mathlib's intersection of directed compact sets. 4.3 uses 3.3, 4.1, 4.2, ArithmeticTensorPricesPartII §8.4 and Mathlib's embedding of 𝔽_p.

## Layer 5: Convexity, the shared bit and geometric prices from dual-test prices

### 5.1 Joint convexity

Prove: let K be a field, H a price system on a pseudometric space (X, d) over K, T a placed tensor with legs I, t ∈ [0, 1], and x, y, z : I → X placements with d(x_i, z_i) = t·d(x_i, y_i) and d(z_i, y_i) = (1 − t)·d(x_i, y_i) for every leg i of dimension at least 2. Then H(T; z) ≤ (1 − t)·H(T; x) + t·H(T; y). In particular, for a dual-test price p on X over K and maps a, b, c of a finite set of sites into X such that every c(i) lies at fraction t between a(i) and b(i) for d_p, p(c_*x) ≤ (1 − t)·p(a_*x) + t·p(b_*x) for every object x.

*Needs:* 1.2, 1.5; ArithmeticTensorPricesPartII §1.1.

Route: for T = 0 both sides vanish. Otherwise, by 1.5, H with the value −∞ at zero tensors is a local price for the trivial absolute value of K, which is nonarchimedean, at the width function δ, whose values on pairs are δ({a, b}) = d(a, b), the case a = b included since δ({a}) = 0. The hypothesis is that of ArithmeticTensorPricesPartII §1.1 for this width function, which gives the inequality. For a dual-test price apply this to its price system (1.2), with x placed by a, b and c.

Route detail: in full, given 1.5 and ArithmeticTensorPricesPartII §1.1.

**Checks.**

- *A wire in the plane.* With Euclidean wires, ends (0, 0), (2, 0) and (0, 0), (0, 2) and t = 1/2, the middle placement has ends (0, 0) and (1, 1), and the inequality reads √2 ≈ 1.414 ≤ (2 + 2)/2 = 2.
- *Degenerate.* At t = 0 the hypothesis forces d(x_i, z_i) = 0, and both sides are H(T; x), since legs move at no cost between points at distance 0 (SpectralPointsOfPlacedTensors §5.1).

### 5.2 The shared-bit price on convex sets

Prove: let E be a real inner product space and C ⊆ E convex, and let H be a price system over a field K on C with the distance of E. Then its shared-bit price is δ(S) = V₁(S) for every finite nonempty S ⊆ C. In particular, for a dual-test price p on C over K with d_p(a, b) = ‖a − b‖, w_p(S) = V₁(S) for every finite nonempty S ⊆ C. Lean: `PriceSystem.sharedBitPrice_eq_firstIntrinsicVolume`, for a price system on the subtype C.

*Needs:* 1.2, 5.1; SpectralPointsOfPlacedTensors §§1.1, 1.2, 7.2–7.4, 8.1 and 8.3.

Route: by SpectralPointsOfPlacedTensors §8.3, read with its consequence through §§7.2–7.4, it suffices that δ is jointly convex: δ({(1 − t)p_k + t·p′_k}) ≤ (1 − t)·δ({p_k}) + t·δ({p′_k}) for a nonempty finite family of pairs in C × C and t ∈ [0, 1]. Place the label Δ(2) with one leg for each member k of the family at p_k, at p′_k and at (1 − t)p_k + t·p′_k, which lies in C. In a real inner product space the third point is at fraction t between the first two, so 5.1 applies. At a site carrying r legs of the label, the grouped tensor has dimension 2^r and is supported on the indices (j, …, j); the 0/1 maps sending e_(j,…,j) to e_j and the other basis vectors to 0, and e_j to e_(j,…,j), are mutual restrictions with the label of dimension 2 at that site. So the label grouped on its set of sites is ≈ the label on that set (SpectralPointsOfPlacedTensors §§1.1 and 1.2), and the three values are the shared-bit prices of the three sets. For a dual-test price, w_p is the shared-bit price of its price system (1.2).

Route detail: in full.

**Checks.**

- *Values.* The unit square has δ = 2, half its perimeter, and the equilateral triangle of side 1 has δ = 3/2. For a price system on ℝ³ with the Euclidean distance the vertices of a regular tetrahedron of side 1 have δ = 6·(π − arccos(1/3))/(2π) ≈ 1.8245 (SpectralPointsOfPlacedTensors §8.1, Checks).
- *Joint convexity is what excludes trees.* On the vertices of an equilateral triangle of side 1 and its centre, the length of the spanned subtree of the star with legs 1/2, 1/2, 1/2 and 1/√3 − 1/2 satisfies the four other laws of SpectralPointsOfPlacedTensors §8.3 and gives 1 + 1/√3 ≈ 1.577 on all four points, where V₁ = 3/2; by this section it is not the restriction to these four points of the shared-bit price of any price system on the closed triangle with the Euclidean distance.
- *Two legs at one site.* For r = 2 the grouped label at a site has dimension 4 and support on the indices (0, 0) and (1, 1); the maps e_(0,0) ↦ e₀, e_(1,1) ↦ e₁, e_(0,1), e_(1,0) ↦ 0 and back recover the label of dimension 2.

### 5.3 Minimal dual-test prices are homogeneous

Prove: let K be a field, E a real normed space, and P the set of dual-test prices on E over K whose wire pseudometric is d_p(a, b) = ‖a − b‖, with the product topology.

- (a) P is compact, and if it is nonempty it has a pointwise minimal element.
- (b) Every p ∈ P satisfies p((δ_a)_*x) ≤ a·p(x) for every object x and every a ∈ (0, 1], where δ_a is the dilation u ↦ a·u of E.
- (c) Every pointwise minimal element of P is positively homogeneous: p((δ_a)_*x) = a·p(x) for every object x and every a > 0. It is convex in the placement by 5.1.

*Needs:* 1.2, 5.1; ArithmeticTensorPricesPartII §8.4; Mathlib `IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed`, `zorn_ge₀`.

Route:

1. (a) P is closed in the compact set of dual-test prices with wire pseudometric at most ‖a − b‖ (ArithmeticTensorPricesPartII §8.4(c)), the conditions d_p(a, b) = ‖a − b‖ being closed. A chain in P has a lower bound in P: the sets {q ∈ P : q ≤ c}, c in the chain, are closed, nonempty and directed, so they have a common point (Mathlib `IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed`). Zorn's lemma for lower bounds (Mathlib `zorn_ge₀`) gives a minimal element.
2. (b) Put a(i) = u_i, b(i) = 0 and c(i) = a·u_i for the sites u_i of x. Then ‖u_i − a·u_i‖ = (1 − a)·‖u_i − 0‖ and ‖a·u_i − 0‖ = a·‖u_i − 0‖, so c(i) lies at fraction 1 − a between a(i) and b(i), and 5.1 gives p((δ_a)_*x) ≤ a·p(x) + (1 − a)·p(x placed at 0). The last price is 0, as all legs then lie at one site (ArithmeticTensorPricesPartII §8.4(a)).
3. (c) For a > 0, the function D_a q(x) = a⁻¹·q((δ_a)_*x) is a dual-test price (1.2, API) with wire pseudometric a⁻¹·‖a·u − a·v‖ = ‖u − v‖, so D_a maps P to P, with inverse D_(1/a). For a minimal p and a ≤ 1, (b) gives D_a p ≤ p, hence D_a p = p. For a > 1 apply this to 1/a.

Route detail: in full.

**Checks.**

- *Homogeneity on a label.* For a member with w_p = V₁ (5.2, in the plane), the label Δ(2) at the corners (0, 0), (1, 0), (0, 1) costs (1 + 1 + √2)/2 ≈ 1.707, and at the corners dilated by a = 1/2 it costs ≈ 0.854 = (1/2)·1.707.
- *Degenerate.* D_1 is the identity, and on a wire D_a q gives a⁻¹·‖a·u − a·v‖ = ‖u − v‖, the value it must have in P.

### 5.4 Geometric prices from planar dual-test prices

Prove: let K be a field and p a dual-test price on ℝ² over K with Euclidean wires, and let F be p on nonzero objects and −∞ at zero objects.

- (a) F is a local price for the trivial absolute value of K on ℝ² at the width function V₁.
- (b) If p is pointwise minimal among the dual-test prices on ℝ² over K with Euclidean wires, F is a geometric price over K (ArithmeticTensorPrices §8.5).

Hence, if some dual-test price on ℝ² over K has Euclidean wires, a geometric price over K exists. ArithmeticTensorPricesPartII §9.0(a) reaches geometric prices over ℂ through profiles instead.

*Needs:* 1.4, 5.2, 5.3; ArithmeticTensorPrices §8.5.

Route: (a) By 1.4, F is a local price at the width w_p, and w_p = V₁ on nonempty finite subsets of ℝ² by 5.2; both vanish on the empty set. (b) By 5.3(c) a minimal p is positively homogeneous under dilations, so F is. A minimal p exists by 5.3(a).

Route detail: in full.

**Checks.**

- *Values.* F(E_ab(q)) = ‖a − b‖·log₂ q, the label Δ(q) at the corners of a unit square has F = 2·log₂ q, and dilating the placement by 3 triples both.
- *Width 0 is excluded.* The entry size is a local price only at width 0 (ArithmeticTensorPrices §8.4, Checks), while V₁ of two distinct points is their distance; so the F of (a) is never the entry size.

### Examples

Wires and labels in the plane under dilations; the unit square, the equilateral triangle and the regular tetrahedron; the star tree on a triangle and its centre.

### Dependencies

5.1 uses 1.2, 1.5 and ArithmeticTensorPricesPartII §1.1. 5.2 uses 1.2, 5.1 and SpectralPointsOfPlacedTensors §§1.1, 1.2, 7.2–7.4, 8.1 and 8.3. 5.3 uses 1.2, 5.1, ArithmeticTensorPricesPartII §8.4 and Mathlib's compactness and Zorn's lemma. 5.4 uses 1.4, 5.2, 5.3 and ArithmeticTensorPrices §8.5.

## Layer 6: The planar forms

### 6.1 The five forms and their equivalence

Define, for a prime p:

- (P)_p: there is a geometric price over 𝔽̄_p (ArithmeticTensorPrices §8.5);
- (P′)_p: for every finite S ⊂ ℝ² with at least two points there are a spectral point F on S over 𝔽̄_p and a real a > 0 with a·log₂ F(E_xy(2)) = ‖x − y‖ for all x ≠ y in S;
- (P_L)_p: for every field K of characteristic p, some dual-test price on ℝ² over K has Euclidean wires;
- (S)_p: for some field K of characteristic p, some price system on ℝ² over K has Euclidean wires;
- (N)_p: the crossing has no cheap resolutions over 𝔽_p.

Prove: for every prime p the five forms are equivalent. The implications use none of the inputs of 2.2 or of ArithmeticTensorPricesPartII §8.1. Locator: OAI26TCD, Definition 2.18 and Theorem 2.20 (p. 15), for the form (P′)_p, where a is the scale of the spectral functional, and OAI26lib, FF/Spec.lean (the class Existence), for (P_L)_p.

*Needs:* 1.2, 4.1, 4.2, 5.4; ArithmeticTensorPrices §§8.5 and 9.3; ArithmeticTensorPricesPartII §8.4; SpectralPointsOfPlacedTensors §§4.2, 4.3, 5.1, 5.2 and 9.2; AsymptoticSpectra §3.1; Mathlib `AlgebraicClosure`, `ZMod.castHom`.

Route: the cycle (P)_p ⇒ (S)_p ⇒ (N)_p ⇒ (P_L)_p ⇒ (P)_p, and (P_L)_p ⇒ (P′)_p ⇒ (N)_p.

1. (P)_p ⇒ (S)_p. ArithmeticTensorPrices §9.3(b)–(c) turns a geometric price over 𝔽̄_p into a price system on ℝ² over 𝔽̄_p with Euclidean wires.
2. (S)_p ⇒ (N)_p. On the corners of a unit square the price system is a finite model δ·log₂ Φ (SpectralPointsOfPlacedTensors §5.2) with δ ≥ √2, the diameter (SpectralPointsOfPlacedTensors §4.3), and Φ has wire pseudometric ‖·‖/δ, non-tree at the crossing pairing. SpectralPointsOfPlacedTensors §9.2 excludes cheap resolutions over K. Cheap resolutions over 𝔽_p would be cheap resolutions over K ⊇ 𝔽_p, as restrictions over 𝔽_p are restrictions over K.
3. (N)_p ⇒ (P_L)_p. This is the route of 4.3 from its step 1: 4.1(b) and 4.2 over 𝔽_p, then the change of field of ArithmeticTensorPricesPartII §8.4(c).
4. (P_L)_p ⇒ (P)_p. 5.4 over 𝔽̄_p.
5. (P_L)_p ⇒ (P′)_p. For a dual-test price on ℝ² over 𝔽̄_p with Euclidean wires and S as stated, 1.2 gives a price on S of scale w_p(S) ≥ diam S > 0, and SpectralPointsOfPlacedTensors §4.2 writes it as w_p(S)·log₂ F for a spectral point F on S (AsymptoticSpectra §3.1); take a = w_p(S).
6. (P′)_p ⇒ (N)_p. At the corners of a unit square, a·log₂ F has the Euclidean wires, so F is non-tree at the crossing pairing; SpectralPointsOfPlacedTensors §9.2 over 𝔽̄_p and the last sentence of step 2 give (N)_p.

Route detail: in full.

**Checks.**

- *Two points.* For S = {x, y} at distance ℓ, matrix rank is the only spectral point (SpectralPointsOfPlacedTensors §5.1, Checks), F(E_xy(2)) = 2, and a = ℓ.
- *The scale in (P′)_p.* With a = V₁(S) = 2 on the unit square, a side gives 2·log₂ F(E(2)) = 1, so F(E(2)) = √2 ≈ 1.414, and a diagonal gives 2^(√2/2) ≈ 1.633 ≤ 2, the rank of the wire. Since 1 ≤ F(E_xy(2)) ≤ 2, every solution has a ≥ diam S.
- *Non-example for (P′)_p.* On three non-collinear points x, y, z, the flattening rank across {x} is a spectral point with wire values 2, 2 and 1 on E_xy(2), E_xz(2) and E_yz(2), so a·log₂ F takes the values a, a and 0, never three positive distances.

### 6.2 Consequences over every field of characteristic p

Prove: let p be a prime for which the forms of 6.1 hold, and K a field of characteristic p. Then:

- (a) there is a geometric price over K;
- (b) some price system on ℝ² over K has Euclidean wires and shared-bit price V₁;
- (c) every finite S ⊂ ℝ² with at least two points carries a spectral point F_S over K with V₁(S)·log₂ F_S(E_xy(2)) = ‖x − y‖ for all x ≠ y in S;
- (d) some spectral point on four parties over K has a wire pseudometric that is non-tree at the crossing pairing;
- (e) the crossing has no cheap resolutions over K.

Clauses (b)–(e) are the counterparts in characteristic p of ArithmeticTensorPricesPartII §9.3(a)–(c).

*Needs:* 5.4, 6.1; ArithmeticTensorPrices §§9.2 and 9.3; SpectralPointsOfPlacedTensors §§5.2, 8.1 and 9.2.

Route: (a) (P_L)_p gives a dual-test price on ℝ² over K with Euclidean wires, and 5.4 a geometric price over K. (b) ArithmeticTensorPrices §9.3(b)–(c). (c) ArithmeticTensorPrices §9.3(b) at the width V₁(S) ≥ diam S > 0 (SpectralPointsOfPlacedTensors §8.1), with the wire values of ArithmeticTensorPrices §9.2(b). (d) On the corners of a unit square, V₁ = 2, so the price is 2·log₂ Φ with wire pseudometric ‖·‖/2 (SpectralPointsOfPlacedTensors §5.2). (e) ArithmeticTensorPrices §9.3(d).

Route detail: in full.

**Checks.**

- *Half the Euclidean distance.* For the Φ of (d), d_Φ(1, 3) + d_Φ(2, 4) = √2 ≈ 1.414 > 1 = d_Φ(1, 2) + d_Φ(3, 4) = d_Φ(2, 3) + d_Φ(1, 4).
- *Shared-bit price.* For the corners 1, 2, 3 of the unit square, the label Δ_(1,2,3)(2) costs V₁ = (1 + 1 + √2)/2 ≈ 1.707, between the largest distance √2 and the sum 2 of the two distances from the corner 1.

### 6.3 The planar forms hold

Prove: for every prime p the five forms of 6.1 hold, and with them the statements of 6.2 over every field of characteristic p. Lean: `exists_spectralPoint_scale_mul_logb_eq_dist` states (P′)_p; (P)_p, (S)_p and (N)_p are the statements of 6.4 at 𝔽̄_p and 𝔽_p.

*Needs:* 4.3, 6.1.

Route: 4.3 is (P_L)_p, and 6.1 gives the other forms.

Second route, through the statements of ArithmeticTensorPricesPartII: ArithmeticTensorPricesPartII §9.2(b) at K = ℚ and §2.3(b) along ℤ → 𝔽_p give a geometric price over 𝔽_p, and ArithmeticTensorPrices §9.3(b)–(c) turn it into a price system on ℝ² over 𝔽_p with Euclidean wires, which is (S)_p. This route rests on the inputs of ArithmeticTensorPricesPartII §8.1, the written one on those of 2.2 (Conventions, "Two routes").

Route detail: in full, given 4.3 and 6.1.

**Checks.**

- *The two routes meet at (N)_p.* Both routes pass through the absence of cheap resolutions over 𝔽_p: the written one proves it in 3.3, and the second one obtains it in step 2 of the route of 6.1 from (S)_p.

### 6.4 Every field

Prove: over every field K:

- (a) some dual-test price on ℝ² over K has Euclidean wires;
- (b) there is a geometric price over K;
- (c) some price system on ℝ² over K has Euclidean wires, and the shared-bit price of every such price system is V₁;
- (d) every finite S ⊂ ℝ² with at least two points carries a spectral point F_S over K with V₁(S)·log₂ F_S(E_xy(2)) = ‖x − y‖ for all x ≠ y in S;
- (e) some spectral point on four parties over K has a wire pseudometric that violates the four-point condition;
- (f) the crossing has no cheap resolutions over K.

So neither side of the criterion of SpectralPointsOfPlacedTensors §9.2 holds over any field, and the hypothesis of ArithmeticTensorPrices §9.3(d) holds over every field. Lean: `exists_isGeometricPrice` states (b), `exists_priceSystem_sharedBitPrice_eq` the first clause of (c), whose second clause is 5.2, `exists_spectralPoint_firstIntrinsicVolume_mul_logb_eq_dist` states (d), and `not_hasCheapResolutions` states (f).

*Needs:* 4.3, 5.2, 5.4, 6.2; ArithmeticTensorPricesPartII §§8.4 and 9.3; ArithmeticTensorPrices §9.3; SpectralPointsOfPlacedTensors §9.2.

Route: in characteristic p, (a) is 4.3 and (b)–(f) are 6.2 by 6.3. In characteristic 0, (a) is ArithmeticTensorPricesPartII §8.4(d), and (b) follows by 5.4. Then (c)–(f) follow from (b) by ArithmeticTensorPrices §9.3(b)–(d), as in 6.2; in characteristic 0 they are also ArithmeticTensorPricesPartII §9.3. The last clause of (c) is 5.2 with C = ℝ². The two consequences are SpectralPointsOfPlacedTensors §9.2 with (f), and (b).

Route detail: in full.

**Checks.**

- *Both characteristics.* Over 𝔽₂ the clauses come from 4.3 and 6.2. Over ℚ they come through 5.4 from ArithmeticTensorPricesPartII §8.4(d). Neither route uses the other.
- *The shared-bit price is forced.* A price system on ℝ² with Euclidean wires and a shared-bit price other than V₁ on the unit square, say the diameter √2, exists over no field: 5.2 gives 2.
- *The empty set and points.* In (c), δ(∅) = 0 = V₁(∅) and δ({a}) = 0 = V₁({a}), so the equality holds on every finite set, not only on sets of at least two points.

### Examples

The unit square under the five forms; two points; three non-collinear points; ℚ and 𝔽₂.

### Dependencies

6.1 uses 1.2, 4.1, 4.2, 5.4, ArithmeticTensorPrices §§8.5 and 9.3, ArithmeticTensorPricesPartII §8.4, SpectralPointsOfPlacedTensors §§4.2, 4.3, 5.1, 5.2 and 9.2, AsymptoticSpectra §3.1 and Mathlib's algebraic closure and embedding of 𝔽_p. 6.2 uses 5.4, 6.1, ArithmeticTensorPrices §§9.2 and 9.3 and SpectralPointsOfPlacedTensors §§5.2, 8.1 and 9.2. 6.3 uses 4.3 and 6.1; its second route uses ArithmeticTensorPricesPartII §§2.3 and 9.2 and ArithmeticTensorPrices §9.3. 6.4 uses 4.3, 5.2, 5.4, 6.2, ArithmeticTensorPricesPartII §§8.4 and 9.3, ArithmeticTensorPrices §9.3 and SpectralPointsOfPlacedTensors §9.2.

## Downstream consumers

- 6.4(c) gives, over every field, a price system on ℝ² over that field with Euclidean wires, the planar hypothesis of RankTestsAndBlockApproximation, a roadmap on rank tests over function fields; 1.2 passes from a dual-test price to such a price system.
- 6.3 provides, for every prime p, the planar input (P′)_p of DivisorClassesOnSurfacesOverFiniteFields. The route of 6.2(c) is that roadmap's own passage from a geometric price over 𝔽̄_p to (P′)_p, with a = V₁(S).
- GaussianModelsFromPlanarPrices reads its tensor valuations as ln 2 times price systems; 1.5 gives them the direct-sum law of a local price for the trivial absolute value, and 5.1 and 5.2 their joint convexity and their shared bit V₁ on convex sets.
- *Roadmaps that could cite this one.* 4.3 and 6.2 complete in positive characteristic the characteristic-0 statements ArithmeticTensorPricesPartII §§8.4(d) and 9.3(b)–(c). 6.4 decides over every field the criterion of SpectralPointsOfPlacedTensors §9.2. 6.4(b) satisfies over every field the hypothesis of ArithmeticTensorPrices §9.3(d), and 1.5 is the converse of ArithmeticTensorPrices §9.3(b).

## Scope and ownership

This roadmap owns:

- dual tests outside number fields, the passage between dual-test prices, price systems and local prices (1.1–1.5), and pull-backs of dual-test prices along maps of sites (1.2, API);
- the residue reading of the diagonal argument at every m ≥ 2, its four inputs and the failure of the patch rule at m (Layer 2);
- exact resolutions of the crossing modulo an integer, their reduction to primes and to cheap resolutions over 𝔽_p, the passage from an exact resolution to the patch rule, and their nonexistence (Layer 3);
- non-tree dual-test prices on four sites over fields that are not number fields, the passage from four sites to the plane over every field, and planar dual-test prices in positive characteristic (Layer 4);
- joint convexity of price systems and dual-test prices in the placement, the shared-bit price of price systems on convex subsets of real inner product spaces, minimal homogeneous dual-test prices on real normed spaces, and geometric prices from planar dual-test prices over every field (Layer 5);
- the planar forms in each positive characteristic and the every-field statements (Layer 6).

1.5, the passage from price systems to local prices for the trivial absolute value, is the converse of ArithmeticTensorPrices §9.3(b) and belongs with the laws of local prices of ArithmeticTensorPrices, its Layer 9. It is stated here, as 1.5, and 1.4 and 5.1 use it; roadmaps that read price systems as local prices cite it here.

Stated elsewhere and used here, not restated:

- ArithmeticTensorPricesPartII: joint convexity of local prices (1.1), residue prices along surjections of rings of integers (2.3), the wire laws and the tensor-free metric theorem (6.1, 6.2), the definitions and the dyadic inputs of the diagonal argument (8.1), dual-test prices with their laws, separation, compactness, insertion, change of field and the characteristic-0 plane (8.4), arithmetic geometric prices (9.2) and the characteristic-0 statements (9.3).
- SpectralPointsOfPlacedTensors: grouping, labels, placed tensors and the restriction calculus (1.1–1.4), prices and the normalisation lemma (4.1–4.4), price systems and finite models (5.1, 5.2), the shared-bit laws (7.2–7.4), V₁ and its five laws (8.1, 8.3), the crossing tensor, square terms and the four-point criterion (9.1–9.3).
- ArithmeticTensorPrices: square terms as contractions of tables (5.1), soft maxima, block families, flexible, local and geometric prices (8.1–8.5), and the laws and price systems of local prices for the trivial absolute value (9.2, 9.3).
- AsymptoticSpectra: spectral points of tensors (3.1) and flattening ranks (3.2).

Not in this roadmap, and owned by no roadmap:

- the proofs of the inputs of the diagonal argument in either reading. The definitions of the folder D take the reading as a parameter and state each input once for both, so one account of D would give the inputs (a) and (c)–(e) of ArithmeticTensorPricesPartII §8.1 and those of 2.2 together;
- the polygon calculus of 3.2 beyond its outline;
- whether every price system over a number field is a dual-test price (1.3, Checks);
- spectral flats of dimension at least 3 and Euclidean prices on infinite-dimensional Hilbert spaces, which OAI26 claims by another route (its Theorems 1.1 and 1.2); the route here rests on ArithmeticTensorPricesPartII §6.2(a), which is planar.

6.4 combines this roadmap's characteristic-p statements with characteristic 0, which is ArithmeticTensorPricesPartII §§8.4(d) and 9.3, cited here and not restated.

Nearby objects. 5.4 obtains geometric prices over every field from minimal dual-test prices directly, through the local-price law and the shared-bit price; ArithmeticTensorPricesPartII §9.0(a) obtains them over ℂ from tight conic profiles of minimal dual-test prices. 1.5, 5.1 and 5.2, owned here, contain as the case C = E the local-price law, the joint convexity and the shared bit of the tensor valuations of GaussianModelsFromPlanarPrices, which are ln 2 times the price systems of SpectralPointsOfPlacedTensors. The four-point condition is the instance at four sites of the condition of SpectralPointsOfPlacedTensors (Conventions); no metric-space form is used.

Comparison with the manuscripts. OAI26TCD (Definition 2.18 and Theorem 2.20, p. 15) states (P′)_p for every finite planar set of positive diameter, with a the scale of the spectral functional, over the algebraic closure of 𝔽_p, citing OAI26. OAI26 (Theorem 1.1, p. 2; Theorem 1.2, p. 3; the spectral spaces of Section 2.2, p. 8) claims Euclidean prices over every field on every real Hilbert space and spectral flats of every dimension over every field; in dimension 2 over a field of characteristic p its spectral flat is a price system on ℝ² with Euclidean wires, the form (S)_p. Here the statements are planar; one dual-test price lies on all of ℝ² over every field of characteristic p; its laws are those of ArithmeticTensorPricesPartII §8.4; and the route goes through exact resolutions of the crossing modulo p, not through the manuscripts' constructions.

## Exact supplier contracts

### From Mathlib

- `Submodule.exists_dual_map_eq_bot_of_notMem` (`Mathlib/LinearAlgebra/Dual/Lemmas.lean`): a vector outside a submodule with projective quotient is separated from it by a linear functional; over a field every quotient is free (1.1).
- `IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed` (`Mathlib/Topology/Compactness/Compact.lean`): a directed family of nonempty compact closed sets has a common point (4.2, 5.3).
- `zorn_ge₀` (`Mathlib/Order/Zorn.lean`, the order dual of `zorn_le₀`): a set in which every chain has a lower bound has a minimal element (5.3).
- `ZMod.castHom` (`Mathlib/Data/ZMod/Basic.lean`): the embedding of 𝔽_p into a field of characteristic p (4.3, 6.1).
- `AlgebraicClosure` (`Mathlib/FieldTheory/IsAlgClosed/AlgebraicClosure.lean`), `NumberField` (`Mathlib/NumberTheory/NumberField/Basic.lean`), `CharP`, `EuclideanSpace`, `ZMod`, `AbsoluteValue.trivial`, `IsNonarchimedean`, `Convex`: 𝔽̄_p, number fields, the characteristic, the plane, residues modulo m, the trivial absolute value, nonarchimedean absolute values and convex sets.

### From Tau Ceti

- `TauCeti.CoordTensor` with `TauCeti.CoordTensor.restrictLE` (`TauCeti/LinearAlgebra/CoordTensor/Basic.lean`): tensors on a finite set of parties and restriction, over every commutative ring (1.5, 3.1, 6.3, 6.4).
- `TauCeti.asymptoticSpectrum` (`TauCeti/Algebra/Order/AsymptoticSpectrum/Spectrum.lean`): spectral points, through AsymptoticSpectra §3.1 (6.1, 6.3, 6.4).
- `TauCeti.intrinsicVolume` (`TauCeti/Geometry/Euclidean/IntegralGeometry/IntrinsicVolume.lean`): the first intrinsic volume of a convex body, through SpectralPointsOfPlacedTensors §8.1 (5.2, 6.4).

### From TauCetiRoadmap.ArithmeticTensorPricesPartII

- 1.1 joint convexity of local prices for a nonarchimedean absolute value at a width function, assumed for the trivial absolute value of any field (5.1).
- 2.3(b) residue geometric prices along a surjection of the ring of integers onto a field, assumed at K = ℚ and ℤ → 𝔽_p (second routes of 3.3 and 6.3); 9.2(b) one geometric price over ℚ with the product formula at the identity (the same routes).
- 6.1 Busemann convexity and the crossing inequality of wire pseudometrics; 6.2(a) the tensor-free metric theorem, assumed for a class of pseudometrics on nonempty finite sets with its four properties (4.2).
- 8.1 the definitions of the diagonal argument and its inputs, read at m in Layer 2.
- 8.4 dual-test prices over any field: (a) the laws, the sum law, colocation and the wire laws; (b) separation for finite live sets on a finite nonempty set of sites; (c) compactness, insertion along a map with two left inverses, and change of field along an embedding; (d) the plane in characteristic 0 (Layers 1, 4, 5 and 6).
- 9.3 the characteristic-0 statements (6.4).

### From TauCetiRoadmap.SpectralPointsOfPlacedTensors

- 1.1–1.4 grouping along maps of party types, labels and wires, placed tensors and grouped tensors, and the restriction calculus, with ordinary sums as restrictions of direct sums (1.4(c)); 4.1–4.4 prices, their nonnegativity, the normalisation lemma, the laws and the sum law on subsets; 5.1–5.2 price systems, extensionality and finite models; 7.2–7.4 the shared-bit laws; 8.1 and 8.3 V₁ and its characterisation by five laws, with its consequence for price systems; 9.1–9.3 the crossing tensor, square terms and their contraction form, the four-point criterion with its relabelling of parties, and tripod metrics on three points.

### From TauCetiRoadmap.ArithmeticTensorPrices

- 5.1 square terms as contractions of four tables; 8.1 soft maxima; 8.2 block families; 8.3 flexible prices, with the valuation ring K of the trivial absolute value; 8.4 local prices and width functions, and the cut prices; 8.5 geometric prices; 9.2(b) labels and wires of local prices; 9.3(b)–(d) the price system of a local price for the trivial absolute value, its plane form for geometric prices, and the exclusion of cheap resolutions by a geometric price.

### From TauCetiRoadmap.AsymptoticSpectra

- 3.1 spectral points of tensors, as members of the asymptotic spectrum of restriction (6.1); 3.2 flattening ranks as spectral points (1.3, Checks).

## References

- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math, folder lean/OAI, commit 25d68c0, 2026. Machine-written, unrefereed, Apache-2.0. Module paths and declarations per section.
- [OAI26TCD] OpenAI, *The Tate conjecture for divisors in positive characteristic*, preprint, December 19, 2026 edition. Definition 2.18 and Theorem 2.20 (p. 15). Unrefereed; compared only.
- [OAI26] OpenAI, *Euclidean geometry in the asymptotic spectrum of tensors*, preprint, November 24, 2026 edition. Theorem 1.1 (p. 2), Theorem 1.2 (p. 3), Section 2.2 (p. 8). Unrefereed; compared only.
