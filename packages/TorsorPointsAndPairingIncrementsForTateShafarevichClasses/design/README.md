# Roadmap: torsor points and pairing increments for Tate–Shafarevich classes

**Summary.** Let A be an abelian variety over a number field k. Its Tate–Shafarevich group Ш(A/k) consists of the classes of `H¹(k, A)` that become trivial over every completion of k, finite and infinite; it classifies the torsors under A that have points everywhere locally, and the order of a class is the period of its torsor. Every Ш(A/k)[n] is finite, so Ш(A/k) is finite exactly when the periods of its classes are bounded. That Ш(A/k) is always finite is the conjecture of Tate and Shafarevich. This roadmap is the first part of a family built around one argument for that conjecture, a machine-written manuscript that follows the points of a torsor of large period at a single prime and bounds the increments of a pairing between them; the family carries its name. This first part proves no case of the conjecture. It proves the reduction that turns finiteness into a bound on periods for geometrically simple varieties, states that bound as the predicate that the manuscript's last step would establish, and states the descent theory at a prime power that finiteness yields.

The headline theorems:

- *Exponent bounds.* For a finite extension K/k of number fields, the kernel of restriction Ш(A/k) → Ш(A_K/K) is killed by [K : k]. For an isogeny φ : A → B over k and a homomorphism ψ with ψ ∘ φ = [n], n ≥ 1, the kernel of Ш(A/k) → Ш(B/k) is killed by n. Ш of a product is the product of the Ш's.
- *The reduction.* The following are equivalent: (i) Ш(A/k) is finite for every number field k and every A over k; (ii) Ш(A/k) has finite exponent for all k and A; (iii) the period bound: Ш(X/F) has finite exponent whenever X is a geometrically simple abelian variety over a number field F; (iv) the same for those X that carry a symmetric ample line bundle L over F whose polarisation φ_L is an isomorphism; (v) there is no such principally polarised geometrically simple X over a number field F with Ш(X/F′) infinite for every finite extension F′/F.
- *Elliptic curves.* For an elliptic curve E over a number field K, Ш(E/K) is finite exactly when it has finite exponent; given the period bound it is finite.
- *Selmer groups at p^∞.* Given the period bound, for every abelian variety A over a number field K and every prime p, the image of A(K) ⊗ ℚ_p/ℤ_p is the maximal divisible subgroup of Sel_{p^∞}(A/K), with finite quotient; the ℤ_p-corank of Sel_{p^∞}(A/K) is the rank of A(K); and its rational Tate module is A(K) ⊗ ℚ_p, compatibly with the automorphisms of K over any subfield over which A is defined.

By the reduction, the period bound is equivalent to the conjecture, so the statements made "given the period bound" are statements given the conjecture. They are stated in that form because the manuscript's argument aims at the period bound, in form (v).

SelmerIwasawaCohomology supplies Ш(A/K), the Selmer groups at finite level and the finiteness of each Ш(A/K)[n]; this roadmap adds to it the passage from finite level to p^∞ for abelian varieties, which holds without any hypothesis on Ш. AbelianSchemesAndArithmeticModuli supplies simplicity, Poincaré reducibility and principally polarised quotients; this roadmap adds to it the symmetric principally polarised models after a finite extension that the reduction needs. SatoTateGroups supplies geometric simplicity and the endomorphism field; this roadmap adds to it the invariance of geometric simplicity under algebraic extension and isogeny and the splitting into geometrically simple factors over the endomorphism field. HeightsRationalPointsAndObstructions supplies the Mordell–Weil theorem and the conjecture as a predicate. ProfiniteCohomology and Tau Ceti supply restriction and corestriction.

Layer 1 proves the exponent bounds. Layer 2 states the five predicates and proves that they are equivalent. Layer 3 states the consequences of the period bound for elliptic curves and for Selmer groups at p^∞.

## Conventions

- **Fields.** k, K and F are number fields in one universe u. For a number field K that is a k-algebra, `[K : k] = Module.finrank k K`, finite and at least one. K̄ is an algebraic closure of K (Mathlib `AlgebraicClosure`), `G_K = Field.absoluteGaloisGroup K`, and the completions are `NumberField.InfinitePlace.Completion` at the infinite places and `IsDedekindDomain.HeightOneSpectrum.adicCompletion` at the finite ones. A finite extension of K is a number field that is a K-algebra.
- **Abelian varieties.** An abelian variety over a field K is Tau Ceti's `TauCeti.AlgebraicGeometry.AbelianVariety K`: a proper, geometrically integral group object over `Spec K`, commutative by rigidity. Base change is `AbelianVariety.baseChange`, products are `AbelianVariety.prod`, the zero abelian variety is `AbelianVariety.trivial`, multiplication by n is `AbelianVariety.mulBy` and isogenies are `AbelianVariety.IsIsogeny` (finite and surjective), all in the namespace `TauCeti.AlgebraicGeometry`. A_K denotes the base change of A to K.
- **Points and the Galois module.** A(L) is the additive group of points of HeightsRationalPointsAndObstructions §1.0a. The geometric points A(K̄) carry the discrete topology and the action σ · P = P ∘ Spec σ, under which σ acts on coordinates. Witness: take `y² = x³ − x` over K = ℚ, with ℚ̄ inside ℂ; complex conjugation is then an element of G_ℚ, and it sends the point `(i, 1 − i)`, which is not rational over ℚ, to `(−i, 1 + i)`; both satisfy the equation, since `i³ − i = −2i = (1 − i)²` and `(−i)³ + i = 2i = (1 + i)²`. The action is a left action: `(στ) · P = σ · (τ · P)`.
- **Tate–Shafarevich groups.** Ш(A/K) is the group of SelmerIwasawaCohomology §2.12a: Mathlib's `ContinuousCohomology.tateShafarevich` in degree one for the discrete module A(K̄), over all places, finite and infinite. SelmerIwasawaCohomology §2.12a writes A(Kˢ), the points over a separable closure; K has characteristic zero, so Kˢ = K̄ and the two notations name one Galois module. The meet of the kernels over the infinite places and over the finite places is the kernel over all places. The real places matter: over ℚ the genus-one curve `y² = −(x⁴ + 1)` has no real point, so its class in `H¹(ℚ, E)` is nonzero and not in Ш (HeightsRationalPointsAndObstructions §1.3). Ш(A/K)[n] is Mathlib's `AddSubgroup.torsionBy` and Ш(A/K)[p^∞] is the p-primary component.
- **Exponents and periods.** A group G has finite exponent when some N ≥ 1 kills it (Mathlib `AddMonoid.ExponentExists`); the zero group has exponent one. ⊕_ℕ ℤ/2 has exponent two and is infinite; ℚ_p/ℤ_p has finite n-torsion for every n and no finite exponent. The period of a class of `H¹(K, A)` is its order.
- **Selmer groups.** Sel_n(A/K) is the Selmer group of [n] of SelmerIwasawaCohomology §2.12a, with the local Kummer images as conditions at every place, in the descent sequence `0 → A(K)/nA(K) → Sel_n(A/K) → Ш(A/K)[n] → 0`. Sel_{p^∞}(A/K) is the direct limit of the Sel_{p^m}(A/K) along the maps induced by the inclusions `A[p^m] ⊂ A[p^{m+1}]` (the addition to SelmerIwasawaCohomology Layer 2 below). On the point quotients these maps are multiplication by p, not reduction. Witness: if E(ℚ) is generated by a point P of infinite order, the map `E(ℚ)/2 → E(ℚ)/4` sends the class of P to the class of 2P, of order two; the direct limit of `ℤ/p^m` along multiplication by p is ℚ_p/ℤ_p, whereas the inverse limit along reduction is ℤ_p.
- **Ranks and Tate modules.** The rank of A(K) is `Module.finrank ℤ (A(K))`, finite by the Mordell–Weil theorem (HeightsRationalPointsAndObstructions §1.7); torsion does not count, so `y² = x³ − x` has rank zero over ℚ with `E(ℚ) ≅ (ℤ/2)²`. The Tate module T_p G of an abelian group is Tau Ceti's `TauCeti.TateModule p G`, the limit of the G[p^m] along multiplication by p, and `V_p G = T_p G ⊗ ℚ_p`. Coranks are those of SelmerIwasawaCohomology §2.11; ℚ_p/ℤ_p has corank one.
- **Geometric simplicity and principal polarisations.** An abelian variety A over a field K of characteristic zero is geometrically simple when its base change to the algebraic closure `AlgebraicClosure K` is simple in the sense of AbelianSchemesAndArithmeticModuli §A6.4. This is the predicate of SatoTateGroups §8.3, which also proves that a geometrically simple variety is simple; simple varieties have positive dimension. The endomorphism field of A is that of SatoTateGroups §8.2, a finite Galois extension of the ground field over which every endomorphism of the base change to the algebraic closure is defined. The invariance of geometric simplicity under algebraic extension and isogeny and the splitting over the endomorphism field are the addition to SatoTateGroups Layer 8 below. For a line bundle L on A, φ_L : A → A^∨ is the Mumford map of AbelianSchemesAndArithmeticModuli §A2.3; L is symmetric when `[−1]^*L ≅ L`, and φ_L is a principal polarisation when L is ample and φ_L is an isomorphism (AbelianSchemesAndArithmeticModuli §A2.5).
- **The period bound.** Section 2.1 defines it and §2.2 proves it equivalent to the finiteness of every Ш. No section of Layers 1 and 2 assumes it; every section of Layer 3 that does says so in its statement. The manuscript cited throughout (OAI26TSF) claims a proof of the finiteness of Ш; no statement here depends on that claim.

## Layer 1: Exponent bounds for Tate–Shafarevich groups

Three operations change Ш: restriction to a finite extension, push-forward along an isogeny, and products. The kernel of each is killed by an explicit integer. With the finiteness of Ш[n] these bounds carry a bound on periods from one variety to another, which is how Layer 2 moves between a variety and its geometrically simple factors.

### 1.1 Restriction to a finite extension

Let k be a number field, K a number field that is a k-algebra and A an abelian variety over k. Prove that the kernel of restriction `H¹(k, A(k̄)) → H¹(K, A_K(K̄))` is killed by [K : k]. Consequently the kernel of the restriction map Ш(A/k) → Ш(A_K/K) of SelmerIwasawaCohomology §2.12a lies in Ш(A/k)[[K : k]], and is finite (OAI26TSF, proof of Lemma 1.3, p. 3).

Route. Choose a k-embedding of K into k̄; then k̄ is an algebraic closure of K, and restriction is the map on degree-one cohomology along the inclusion of G_K as the subgroup of G_k fixing the image of K, together with the identification of A_K(K̄) with A(k̄) through the points of the base change (Tau Ceti `TauCeti.AlgebraicGeometry.AbelianVariety.baseChangePointMulEquiv` for `A.baseChange K` and the test scheme Spec k̄ over Spec K, an isomorphism of groups, natural in the test scheme by `TauCeti.AlgebraicGeometry.AbelianVariety.baseChangePointMulEquiv_naturality_left`, so G_K-equivariant). That subgroup is open of index [K : k]: Tau Ceti's `TauCeti.isOpen_range_absoluteGaloisGroupExtend` and `TauCeti.index_range_absoluteGaloisGroupExtend` state this on Mathlib's model, for the image of G_K in `Field.absoluteGaloisGroup k` under `TauCeti.absoluteGaloisGroupExtend` along a k-embedding of K into the separable closure of k, which in characteristic zero is k̄ (they rest on `TauCeti.galoisSubgroup`, `TauCeti.galoisSubgroup_index` and `TauCeti.galoisSubgroupEquiv`, on the separable-closure model). A class of positive degree killed by restriction to an open subgroup of finite index is killed by the index (ProfiniteCohomology §10.7, Tau Ceti `TauCeti.ContinuousCohomology.index_nsmul_eq_zero_of_res_eq_zero`). Finiteness follows because Ш(A/k)[n] is finite for every n ≥ 1 (SelmerIwasawaCohomology §2.12a).

The API:

- If Ш(A_K/K) is killed by e ≥ 1, then Ш(A/k) is killed by [K : k] · e.
- If Ш(A/k) is infinite, so is Ш(A_K/K): the image of an infinite group under a map with finite kernel is infinite.

*Needs:* SelmerIwasawaCohomology §2.12a; ProfiniteCohomology §10.7; Tau Ceti `TauCeti.absoluteGaloisGroupExtend`, `TauCeti.isOpen_range_absoluteGaloisGroupExtend`, `TauCeti.index_range_absoluteGaloisGroupExtend`, `TauCeti.ContinuousCohomology.index_nsmul_eq_zero_of_res_eq_zero`, `TauCeti.AlgebraicGeometry.AbelianVariety.baseChangePointMulEquiv`, `TauCeti.AlgebraicGeometry.AbelianVariety.baseChangePointMulEquiv_naturality_left`; Mathlib `Field.absoluteGaloisGroup.map`, `ContinuousCohomology.map`.

**Checks.**

- For K = k the subgroup is all of G_k, of index one, and the kernel is zero.
- The Reichardt–Lind curve `2y² = x⁴ − 17` is soluble at every place of ℚ and has no rational point, so it gives a nonzero class of Ш(E/ℚ)[2] for its Jacobian E. Its smooth model `Y² = 2x⁴ − 34` has the two points at infinity `Y/x² = ±√2`, defined over ℚ(√2), so the class lies in the kernel of restriction to ℚ(√2): the kernel can be nonzero, and it is killed by `[ℚ(√2) : ℚ] = 2`.

### 1.2 Homomorphisms and isogenies

Let A and B be abelian varieties over a number field k, isogenous or not. A homomorphism f : A → B acts on the geometric points, compatibly with the Galois action. Construct the induced map f_* : `H¹(k, A(k̄)) → H¹(k, B(k̄))` and prove that it carries Ш(A/k) into Ш(B/k); write f_* also for the map on Ш. Prove that `(g ∘ f)_* = g_* ∘ f_*`, `(f + f′)_* = f_* + f′_*` and that `[n]_*` is multiplication by n. Then prove: if φ : A → B and ψ : B → A are homomorphisms with ψ ∘ φ = [n] for an integer n ≥ 1, the kernel of φ_* : Ш(A/k) → Ш(B/k) is killed by n, and so is finite. For every isogeny φ such a ψ and such an n exist (OAI26TSF, proof of Lemma 1.3, p. 3).

Route. A homomorphism acts on points by composition, which commutes with precomposition by Spec σ for σ ∈ G_k, so f is a morphism of discrete G_k-modules A(k̄) → B(k̄) (HeightsRationalPointsAndObstructions §1.0a, functoriality under homomorphisms and in the field). Let f_* be Mathlib's `ContinuousCohomology.map` along the identity of G_k and this coefficient map. By `ContinuousCohomology.map_comp`, f_* commutes with the restriction maps along `Field.absoluteGaloisGroup.map` to the completions, so it carries their joint kernel `ContinuousCohomology.tateShafarevich` for A into that for B. No isogeny is involved, so projections, inclusions and the zero map are covered. Additivity holds because the coefficient maps act additively on cohomology (ProfiniteCohomology §1.7) and [n] acts on points as multiplication by n (HeightsRationalPointsAndObstructions §1.0a). If φ_*(x) = 0 then `n · x = ψ_*(φ_*(x)) = 0`; finiteness follows from that of Ш(A/k)[n]. For an isogeny φ the kernel is a finite group scheme, killed by some n ≥ 1, and [n] then factors through φ by the quotient property (AbelianSchemesAndArithmeticModuli §§A3.1, A3.3 and A3.4, the quasi-inverse used in its §§A6.4 and A6.41).

The API:

- If φ is an isogeny with ψ ∘ φ = [n] and Ш(B/k) is killed by e ≥ 1, then Ш(A/k) is killed by n · e.
- If Ш(A/k) is infinite and φ is an isogeny, then Ш(B/k) is infinite.

*Needs:* SelmerIwasawaCohomology §2.12a; ProfiniteCohomology §1.7; HeightsRationalPointsAndObstructions §1.0a; AbelianSchemesAndArithmeticModuli §§A3.1, A3.2, A3.3, A3.4 and A6.41; Tau Ceti `TauCeti.AlgebraicGeometry.AbelianVariety.mulBy`, `TauCeti.AlgebraicGeometry.AbelianVariety.IsIsogeny`; Mathlib `ContinuousCohomology.map`, `ContinuousCohomology.map_comp`, `ContinuousCohomology.tateShafarevich`, `Field.absoluteGaloisGroup.map`.

**Checks.**

- For φ = ψ = id and n = 1 the kernel is zero.
- For φ = [n] and ψ = id the kernel is exactly Ш(A/k)[n], so the bound is attained: for the Jacobian E of the Reichardt–Lind curve and n = 2 the kernel contains the nonzero class of 1.1.
- The zero homomorphism of a positive-dimensional A admits no ψ: ψ ∘ 0 = 0, while [n] is an isogeny for n ≥ 1 (AbelianSchemesAndArithmeticModuli §A3.2). Its kernel on Ш is all of Ш(A/k), so the hypothesis cannot be dropped.

### 1.3 Products

Let A and B be abelian varieties over a number field k. Prove that the projections of A × B induce an isomorphism `Ш(A × B/k) ≅ Ш(A/k) × Ш(B/k)`, whose inverse is induced by the two inclusions. By induction, Ш of a finite product is the product of the Ш's, and it is killed by the least common multiple of integers killing the factors (OAI26TSF, proof of Lemma 1.3, p. 3).

Route. The projections and inclusions are homomorphisms, not isogenies, and act on Ш by the push-forward of 1.2. The points functor carries the fibre product to the product, so `(A × B)(k̄) ≅ A(k̄) × B(k̄)` as discrete Galois modules; degree-one cohomology is additive (ProfiniteCohomology §1.7), and the decomposition commutes with restriction to every completion, so the kernels correspond.

*Needs:* 1.2; SelmerIwasawaCohomology §2.12a; ProfiniteCohomology §1.7; HeightsRationalPointsAndObstructions §1.0a; Tau Ceti `TauCeti.AlgebraicGeometry.AbelianVariety.prod`, `TauCeti.AlgebraicGeometry.AbelianVariety.trivial`.

**Checks.**

- For B the zero abelian variety, Ш(A × 0/k) = Ш(A/k).
- For A = B = E, `Ш(E × E/k)[2]` has `(#Ш(E/k)[2])²` elements; the diagonal image of Ш(E/k) is a proper subgroup as soon as Ш(E/k)[2] ≠ 0, so the product is not the diagonal.
- If Ш(A/k) is killed by 2 and Ш(B/k) by 3, the product is killed by 6, and by no smaller positive integer when both factors have exact exponents 2 and 3.

### 1.4 Finite exponent and finiteness

Prove that an abelian group G whose n-torsion G[n] is finite for every n ≥ 1 is finite exactly when it has finite exponent, and that then G = G[N] for any N ≥ 1 that kills it. In particular, for every abelian variety A over a number field k, Ш(A/k) is finite exactly when it has finite exponent (OAI26TSF, the paragraph after Theorem 1.1, p. 1).

Route. A finite group has finite exponent (Mathlib `AddMonoid.ExponentExists`); if N kills G then G = G[N], which is finite. For Ш use the finiteness of every Ш(A/k)[n] (SelmerIwasawaCohomology §2.12a). No torsion hypothesis is needed: a group with finite exponent is torsion.

*Needs:* SelmerIwasawaCohomology §2.12a; Mathlib `AddMonoid.ExponentExists`, `AddSubgroup.torsionBy`.

**Checks.**

- ℚ_p/ℤ_p has finite n-torsion for every n, is infinite and has no finite exponent: finite torsion alone does not give finiteness.
- ⊕_ℕ ℤ/2 has exponent two and infinite 2-torsion: finite exponent alone does not give finiteness.
- ℤ has finite (zero) n-torsion for every n ≥ 1, no finite exponent and is infinite, consistently with the equivalence.
- The zero group has exponent one and is finite.

### Examples

For the zero abelian variety every group of this layer is zero. If A over k becomes isogenous over a finite extension K to `X₁ × X₂`, through φ with ψ ∘ φ = [n], and Ш(X_j/K) is killed by e_j, then 1.3, 1.2 and 1.1 show in turn that Ш(A_K/K) is killed by `n · lcm(e₁, e₂)` and Ш(A/k) by `[K : k] · n · lcm(e₁, e₂)`; by 1.4, Ш(A/k) is then finite.

### Dependencies

Section 1.3 needs 1.2. Every section of the layer needs SelmerIwasawaCohomology §2.12a. Section 1.1 needs ProfiniteCohomology §10.7 and the Tau Ceti open-subgroup and annihilation theorems. Sections 1.2 and 1.3 need ProfiniteCohomology §1.7 and HeightsRationalPointsAndObstructions §1.0a. Section 1.2 needs AbelianSchemesAndArithmeticModuli §§A3.1–A3.4 and A6.41.

## Layer 2: The reduction to geometrically simple principally polarised varieties

The predicates of the reduction quantify over all number fields of one universe, because the reduction passes to finite extensions. Their equivalence uses Layer 1 and two additions stated in the supplier contracts below. The addition to SatoTateGroups: over a field of characteristic zero, geometric simplicity is invariant under algebraic extension and isogeny, and an abelian variety becomes isogenous, over its endomorphism field, to a product of geometrically simple varieties. The addition to AbelianSchemesAndArithmeticModuli: over every field, an abelian variety becomes isogenous to one with a symmetric principal polarisation after a finite extension.

### 2.1 The finiteness predicates

For a universe u define five propositions, each quantified over the number fields in u (OAI26TSF, Theorem 1.1, p. 1, and Lemma 1.3, p. 3):

- (i) *finiteness*: for every number field k and every abelian variety A over k, Ш(A/k) is finite. This is HeightsRationalPointsAndObstructions §6.5's `ShaFinitenessConjecture`;
- (ii) *the exponent bound*: for every k and A, Ш(A/k) has finite exponent;
- (iii) *the period bound*: for every number field F and every geometrically simple abelian variety X over F, Ш(X/F) has finite exponent;
- (iv) *the principally polarised period bound*: the same for every geometrically simple X over F that carries a symmetric ample line bundle L over F with φ_L an isomorphism;
- (v) *the persistence form*: there is no pair (F, X), with X geometrically simple over F and carrying such an L, for which Ш(X_{F′}/F′) is infinite for every finite extension F′ of F.

Prove the immediate implications: (i) ⇔ (ii) by 1.4, since every Ш(A/k)[n] is finite, (ii) ⇒ (iii) ⇒ (iv) by restricting the quantifier, and (i) ⇒ (v) by taking F′ = F.

*Needs:* 1.4; HeightsRationalPointsAndObstructions §6.5; SelmerIwasawaCohomology §2.12a; SatoTateGroups §8.3; AbelianSchemesAndArithmeticModuli §§A2.3, A2.5 and A6.4.

**Checks.**

- The zero abelian variety has Ш = 0 and satisfies every clause; it is not geometrically simple (it is not simple), so (iii)–(v) say nothing about it.
- As statements about one group, finite exponent is weaker than finiteness (⊕_ℕ ℤ/2, as in HeightsRationalPointsAndObstructions §6.5); for Ш the two agree by 1.4, because each Ш(A/k)[n] is finite.
- The collection's abelian statement (OAI26CC, file ShaAV.lean, theorem SAV.AbVar.finite_tateShafarevich) takes number fields in `Type`, a structure with the same four fields as Tau Ceti's abelian varieties, and the meet of the kernels over the infinite places and over the finite places on the discrete module A(k̄); that meet is the kernel over all places, so its theorem is (i) in the lowest universe.

### 2.2 The equivalence theorem

Prove that for every universe u the five propositions (i)–(v) of 2.1 are equivalent (OAI26TSF, Lemma 1.3 and its proof, p. 3, and the end of the proof of Theorem 1.1, §30, p. 600).

Route. By 2.1 it remains to prove (iii) ⇒ (ii), (iv) ⇒ (iii) and (v) ⇒ (i).

- (iii) ⇒ (ii). Let A be an abelian variety over k. By the addition to SatoTateGroups Layer 8 there are a finite extension K of k (the endomorphism field of A will do, SatoTateGroups §8.2), geometrically simple X₁, …, X_r over K (r ≥ 0) and an isogeny φ : A_K → X₁ × ⋯ × X_r; choose ψ and n with ψ ∘ φ = [n] (1.2). By (iii) some e_j kills Ш(X_j/K). Then 1.3, 1.2 and 1.1 show that `[K : k] · n · lcm(e₁, …, e_r)` kills Ш(A/k).
- (iv) ⇒ (iii). Let X be geometrically simple over F. By the addition to AbelianSchemesAndArithmeticModuli Layer A3 there are a finite extension F′ of F, an isogeny u : X_{F′} → Y and a symmetric ample L on Y with φ_L an isomorphism. Y is geometrically simple, since geometric simplicity is preserved by finite extensions and by isogenies (the addition to SatoTateGroups Layer 8). By (iv) some e kills Ш(Y/F′); with ψ ∘ u = [n], 1.2 and 1.1 show that `[F′ : F] · n · e` kills Ш(X/F).
- (v) ⇒ (i). Suppose Ш(A/k) is infinite. Apply the two additions, the second to each geometrically simple factor, and pass to a finite extension K of k that contains the fields of both: A_K is isogenous to a product Y₁ × ⋯ × Y_r of geometrically simple varieties, each with a symmetric ample line bundle whose polarisation is an isomorphism (base change preserves geometric simplicity by the addition to SatoTateGroups Layer 8, and ampleness, symmetry and principality by AbelianSchemesAndArithmeticModuli §A2.5). Restriction to K and push-forward along the isogeny have finite kernels (1.1, 1.2), so the image of Ш(A/k) in `Ш(Y₁ × ⋯ × Y_r/K) = Ш(Y₁/K) × ⋯ × Ш(Y_r/K)` (1.3) is infinite, and some Ш(Y_j/K) is infinite. For every finite extension F′ of K, restriction to F′ has finite kernel (1.1), so Ш(Y_j/F′) is infinite. Then (K, Y_j) violates (v).

The manuscript's proof of its Lemma 1.3 applies Poincaré reducibility over the ground field, whose simple factors need not be geometrically simple; the route above decomposes over the endomorphism field, over which every simple factor is geometrically simple, which is what the addition to SatoTateGroups Layer 8 provides.

*Needs:* 1.1, 1.2, 1.3, 1.4, 2.1; SatoTateGroups §§8.2 and 8.3, with the section this roadmap adds to SatoTateGroups (geometric simplicity under extension and isogeny, and the splitting over the endomorphism field); AbelianSchemesAndArithmeticModuli §§A2.3 and A2.5, with the section this roadmap adds to AbelianSchemesAndArithmeticModuli (symmetric principally polarised models after a finite extension); HeightsRationalPointsAndObstructions §6.5.

**Checks.**

- In dimension zero the decomposition has r = 0 factors and every bound is 1.
- For A = E × E′ over ℚ with elliptic E and E′, one may take K = ℚ, the factors E and E′ (geometrically simple, being of dimension one) and φ = id with n = 1; then lcm(e, e′) kills Ш(A/ℚ).
- The route cannot stop at factors that are simple over the ground field. For an elliptic curve E over ℚ(i) that is not isogenous over ℚ(i) to its Galois conjugate E^σ, the Weil restriction R of E to ℚ is simple over ℚ, but `R_{ℚ(i)}` is isogenous to E × E^σ, so R is not geometrically simple and (iii) does not apply to it; the reduction passes to ℚ(i) and treats E and E^σ.
- The quantifier over all number fields is used: (iii) for F = ℚ alone does not reach R, whose geometrically simple factors live over ℚ(i).

### Examples

Lemma 1.3 of the manuscript is the contrapositive of (v) ⇒ (i): if some Ш(A₀/k₀) is infinite, there are a number field F and a geometrically simple X over F, principally polarised by a symmetric ample line bundle over F, whose Ш stays infinite over every finite extension of F. The end of the manuscript's proof of Theorem 1.1 bounds the periods of such an X, which is (iv) for it; by this layer that suffices.

### Dependencies

Section 2.1 needs 1.4, HeightsRationalPointsAndObstructions §6.5, SelmerIwasawaCohomology §2.12a, SatoTateGroups §8.3 and AbelianSchemesAndArithmeticModuli §§A2.3, A2.5 and A6.4. Section 2.2 needs Layer 1, 2.1, HeightsRationalPointsAndObstructions §6.5, SatoTateGroups §§8.2 and 8.3 with the addition to SatoTateGroups, and AbelianSchemesAndArithmeticModuli §§A2.3 and A2.5 with the addition to AbelianSchemesAndArithmeticModuli.

## Layer 3: Consequences of the period bound

Each statement of this layer that assumes the period bound says so; by 2.2 that hypothesis is equivalent to the finiteness of every Ш. The unconditional parts are the comparisons on which the conditional parts rest.

### 3.1 Elliptic curves

Let K be a number field and W a Weierstrass curve over K with `W.IsElliptic`; write E_W for `W.toAbelianVariety` and Ш(W/K) for Tau Ceti's `WeierstrassCurve.sha`, the group of classes of `H¹(Gal(Kˢ/K), E(Kˢ))` trivial at every place. That group is stated on Tau Ceti's `TauCeti.AbsoluteGaloisGroup K`, the Galois group of the separable closure Kˢ, whereas Ш(E_W/K) is stated on Mathlib's `Field.absoluteGaloisGroup K` of the algebraic closure (Conventions); the elliptic comparison of SelmerIwasawaCohomology §2.12a passes between the two models, along the restriction isomorphism `TauCeti.absoluteGaloisGroupRestrictEquiv`.

- (a) Unconditionally, Ш(W/K) is finite exactly when it has finite exponent, exactly when Ш(E_W/K) is finite.
- (b) If the period bound (2.1(iii)) holds in the universe of K, then Ш(W/K) is finite.

(OAI26TSF, Theorem 1.1, p. 1; OAI26CC, file ShaFiniteness.lean, theorem WeierstrassCurve.Affine.Rat.finite_tateShafarevich.)

Route. SelmerIwasawaCohomology §2.12a's elliptic comparison identifies Ш(W/K) with Ш(E_W/K); with Tau Ceti's `WeierstrassCurve.finite_torsionBy_sha` and 1.4 this gives (a). For (b), E_W has dimension one (Tau Ceti `WeierstrassCurve.dim_toAbelianVariety`), so it is geometrically simple (the addition to SatoTateGroups Layer 8); the period bound gives Ш(E_W/K) finite exponent, and (a) concludes. The route uses the period bound only for elliptic curves.

*Needs:* 1.4, 2.1; SelmerIwasawaCohomology §2.12a; SatoTateGroups §8.3, with the section this roadmap adds to SatoTateGroups (abelian varieties of dimension one are geometrically simple); Tau Ceti `WeierstrassCurve.sha`, `WeierstrassCurve.sha_eq_shafarevichTateGroup`, `WeierstrassCurve.finite_torsionBy_sha`, `WeierstrassCurve.toAbelianVariety`, `WeierstrassCurve.dim_toAbelianVariety`.

**Checks.**

- The collection's elliptic statement (OAI26CC, file ShaFiniteness.lean) works over ℚ with the coefficients E(ℚ̄) at every place and the meet of the kernels over the infinite and the finite places. The meet is the kernel over all places, and SelmerIwasawaCohomology §2.12a's local comparison identifies fixed-coefficient with local-coefficient kernels; with `WeierstrassCurve.sha_eq_shafarevichTateGroup` for the choice of embeddings, its group is Ш(W/ℚ), and its theorem is the conclusion of (b) for K = ℚ, asserted outright rather than from the period bound.
- The infinite places are part of the definition: the class of `y² = −(x⁴ + 1)` in `H¹(ℚ, E)` is nonzero and not in Ш, because the curve has no real point.
- For `y² = x³ − x` over ℚ, Sel_2 has four elements and all are Kummer classes (HeightsRationalPointsAndObstructions §1.4), so Ш(W/ℚ)[2] = 0, hence Ш(W/ℚ)[2^∞] = 0, without any hypothesis.

### 3.2 Selmer groups at p^∞

Let K be a number field, A an abelian variety over K and p a prime, p = 2 included. Assume the period bound (2.1(iii)) in the universe of K. Then:

- (a) the Kummer map κ : A(K) ⊗ ℚ_p/ℤ_p → Sel_{p^∞}(A/K) is an isomorphism onto the maximal divisible subgroup, and the quotient is Ш(A/K)[p^∞], which is finite;
- (b) the ℤ_p-corank of Sel_{p^∞}(A/K) equals the rank of A(K);
- (c) `T_p Sel_{p^∞}(A/K) ≅ (A(K)/A(K)_tors) ⊗ ℤ_p` and `V_p Sel_{p^∞}(A/K) ≅ A(K) ⊗ ℚ_p`; if A is the base change of an abelian variety over a number field k ⊂ K, the second isomorphism intertwines the actions of the k-automorphisms of K, and for K/k Galois these are representations of Gal(K/k);
- (d) for every m ≥ 1 and h ≥ 1, the image of `Sel_{mh}(A/K) → Sel_m(A/K)` is the Kummer image of A(K)/mA(K) exactly when h is divisible by the exponent of `⊕_{ℓ ∣ m} Ш(A/K)[ℓ^∞]`, the sum over the primes dividing m.

(OAI26TSF, Corollary 1.8, p. 14, with its proof in §30, p. 600, and Corollary 30.1, p. 600.)

Route. By 2.2, Ш(A/K) is finite, so each Ш(A/K)[ℓ^∞] is finite with a finite exponent. Write `D = A(K) ⊗ ℚ_p/ℤ_p`. For any A, K and p with Ш(A/K)[p^∞] finite, the additions to SelmerIwasawaCohomology Layer 2 give (a), the equality of the corank of Sel_{p^∞}(A/K) with that of D, and the isomorphisms `T_p Sel_{p^∞}(A/K) ≅ T_p D` and `V_p Sel_{p^∞}(A/K) ≅ V_p D`, the second equivariant for the k-automorphisms of K acting on D through A(K); they give (d) in the form "h kills Ш(A/K)[ℓ^∞] for every prime ℓ dividing m". The Mordell–Weil theorem enters here and not in those additions: by HeightsRationalPointsAndObstructions §1.7, A(K) ≅ ℤ^ρ ⊕ T with ρ its rank and T finite, so `D ≅ (ℚ_p/ℤ_p)^ρ`, as `T ⊗ ℚ_p/ℤ_p = 0`, and the map sending P to the compatible system `(P ⊗ p^{−m})_m` of `T_p D` induces isomorphisms `(A(K)/A(K)_tors) ⊗ ℤ_p ≅ T_p D` and `A(K) ⊗ ℚ_p ≅ V_p D`, natural in the group A(K) and hence in A, in K and for the automorphisms of K. This gives (b) and (c).

*Needs:* 2.1, 2.2; SelmerIwasawaCohomology §§2.11 and 2.12a, with the three sections this roadmap adds to SelmerIwasawaCohomology (the change of level for abelian Selmer groups, the passage from finite level to p^∞, and field automorphisms acting on abelian Selmer groups); HeightsRationalPointsAndObstructions §1.7.

**Checks.**

- For `y² = x³ − x` over ℚ and p = 2 the conclusions hold unconditionally: E(ℚ) ⊗ ℚ₂/ℤ₂ = 0 and Ш(E/ℚ)[2^∞] = 0 (3.1), so Sel_{2^∞}(E/ℚ) = 0, of corank 0 = rank E(ℚ), although every Sel_{2^m}(E/ℚ) is nonzero; in (d) with m = 2 every h ≥ 1 works.
- If A(K) has rank r and torsion subgroup T, then `T_p` of the maximal divisible subgroup is ℤ_p^r whatever T is; a definition through A(K) ⊗ ℤ_p would add T ⊗ ℤ_p.
- For K/k quadratic with nontrivial automorphism σ and A defined over k, the ±1-eigenspaces of σ on V_p Sel_{p^∞}(A/K) are A(k) ⊗ ℚ_p and A^χ(k) ⊗ ℚ_p for the quadratic twist A^χ, by (c) and the rational decomposition `A(K) ⊗ ℚ = A(k) ⊗ ℚ ⊕ A^χ(k) ⊗ ℚ` recalled in SelmerIwasawaCohomology §2.28(iii).

### Examples

Given the period bound, for an elliptic curve E over ℚ with E(ℚ) ≅ ℤ, Sel_{p^∞}(E/ℚ) is the product of ℚ_p/ℤ_p with the finite group Ш(E/ℚ)[p^∞], for every p.

### Dependencies

Section 3.1 needs 1.4 and 2.1, SelmerIwasawaCohomology §2.12a, SatoTateGroups §8.3 with the addition to SatoTateGroups, and the Tau Ceti elliptic declarations. Section 3.2 needs 2.1, 2.2, SelmerIwasawaCohomology §§2.11 and 2.12a with the three additions to SelmerIwasawaCohomology, and HeightsRationalPointsAndObstructions §1.7.

## Downstream consumers

No roadmap of the repository, on main, in an open pull request or on the board, carries the manuscript's last step; it is outside this roadmap. That step (§30, pp. 599–600) runs as follows: for X as in 2.1(v), Proposition 23.4 (p. 534) gives, in one model, a nonzero signed difference whose pairing increment has absolute value at most P^(−4); Theorem 29.1 (p. 595) bounds the increment of every nonzero difference below by c/P in the same model; with P = log p → ∞ these are incompatible, so the periods of Ш(X/F) are bounded. A roadmap that carries it would consume 2.1 and 2.2, which turn that bound into the finiteness of every Ш. It would have to state the manuscript's objects, none of which a roadmap of the repository owns: the auxiliary field and points of its Proposition 2.24 (p. 40), the mean flag and the pairing of flags, the tensor models of its Theorem 21.3 and Definition 21.4 (p. 517), and the pairing increment of its Definition 23.1 (p. 532). The manuscript's further inputs are the arithmetic tensor product formula of OAI26RHE, Theorem 3.5, and the theorem on zeros of Dedekind zeta functions of OAI26ERH, Theorem 1.1, which it applies to auxiliary fields (OAI26TSF, §1.1, p. 2).

Many roadmaps state results given the finiteness of Ш or of its p-primary part, among them EllipticCurves Layer 7 and HeightsRationalPointsAndObstructions §3.17b. They precede this roadmap and keep their hypotheses: nothing here discharges them.

## Scope and ownership

This roadmap owns the push-forward on Ш along homomorphisms and the exponent bounds of Layer 1, the five predicates and their equivalence (Layer 2), and the consequences of the period bound (Layer 3). It plans five additions to its suppliers, each a new section at the end of a supplier layer, listed in the supplier contracts below: the invariance of geometric simplicity under algebraic extension and isogeny and the splitting into geometrically simple factors over the endomorphism field (SatoTateGroups Layer 8), symmetric principally polarised models after a finite extension (AbelianSchemesAndArithmeticModuli Layer A3), and three sections of SelmerIwasawaCohomology Layer 2: the change of level for abelian Selmer groups, the passage from finite level to p^∞ for abelian varieties, and the action of field automorphisms on abelian Selmer groups.

Stated by other roadmaps and cited:

- Ш(A/K), the Selmer groups of isogenies, the descent sequence, the torsion of Ш and the finiteness of Ш[n], restriction to finite extensions, the local H¹ comparison that makes the fixed-coefficient kernel the classical everywhere-locally-trivial kernel, the elliptic comparison and the structure of Ш[p^∞]: SelmerIwasawaCohomology §2.12a. Coranks: SelmerIwasawaCohomology §2.11. The p^∞ Selmer group of an elliptic curve: SelmerIwasawaCohomology §§2.12 and 2.26.
- The conjecture as a predicate (`ShaFinitenessConjecture`), native points and the Mordell–Weil theorem: HeightsRationalPointsAndObstructions §§6.5, 1.0a and 1.7. The Cassels–Tate pairing and its use on torsors, Brauer classes and n-coverings: SelmerIwasawaCohomology §4.29 and HeightsRationalPointsAndObstructions §§3.17a–3.17d.
- Simplicity, Poincaré reducibility, principally polarised quotients, isogeny factors: AbelianSchemesAndArithmeticModuli §§A6.4, A6.5, A3.11 and A6.41. Geometric simplicity over a field of characteristic zero, the implication from geometric simplicity to simplicity, and the endomorphism field: SatoTateGroups §§8.2 and 8.3. Geometric simplicity over finite fields is AbelianVarietiesOverFiniteFields §5.3, which this roadmap does not use.
- Restriction, corestriction and the annihilation of restriction kernels by the index: ProfiniteCohomology §§6.2, 10.5 and 10.7.
- Ш of an elliptic curve over a number field: Tau Ceti's `WeierstrassCurve.sha`, which realises EllipticCurves Layer 7.

Not planned here:

- The collection's formulation of the period bound on "ambient" complex abelian varieties, with twists by Aut(ℂ/F), law data and a re-embedding class (its Lean classes SAV.NoSimpleBad and SAV.NoBad, with SAV.afterBaseChange and SAV.main, in OAI26lib). It is a second model of complex projective abelian varieties beside Tau Ceti's; restricted to the orders of classes, its content is the period bound of 2.1.
- The statements on zeros of zeta functions that the collection's route passes through (OAI26TSF, §1.1, p. 2; OAI26ERH; OAI26RHE). The extended Riemann hypothesis and its consequences belong to RiemannHypothesisStatementsAndConsequences. No statement here takes such a hypothesis.
- The manuscript's applications of finiteness (OAI26TSF, Corollaries 1.10 and 30.2, §30.2 and Proposition 30.3): Cassels–Tate perfectness and the Brauer-class obstructions are stated given the relevant hypotheses by SelmerIwasawaCohomology §4.29 and HeightsRationalPointsAndObstructions §§3.17a–3.17d; root-number parity (Corollary 30.2) applies the parity theorem of T. and V. Dokchitser and is not planned here.
- The manuscript's objects and its last step, which no roadmap of the repository states (Downstream consumers).

## Exact supplier contracts

Mathlib and Tau Ceti are read at the pins of the content repository's `lake-manifest.json`: Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52` and Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`.

### From Mathlib

- `ContinuousCohomology.tateShafarevich`, `ContinuousCohomology.mem_tateShafarevich`, `ContinuousCohomology.tateShafarevich_eq_ker_pi` (`Mathlib/RepresentationTheory/Homological/ContCohomology/Sha.lean`): the joint kernel of the restriction maps to a family of field extensions; universe-polymorphic in the field.
- `continuousCohomology`, `ContinuousCohomology.map`, `ContinuousCohomology.map_comp` (functoriality in the pair of a group homomorphism and a coefficient map, `Mathlib/RepresentationTheory/Homological/ContCohomology/Functoriality.lean`), `TopRep`, `Field.absoluteGaloisGroup`, `Field.absoluteGaloisGroup.map`, `AlgebraicClosure`.
- `NumberField.InfinitePlace.Completion`, `IsDedekindDomain.HeightOneSpectrum.adicCompletion`.
- `AddMonoid.ExponentExists`, `AddSubgroup.torsionBy`, `Module.finrank`.

### From Tau Ceti

- Abelian varieties: `TauCeti.AlgebraicGeometry.AbelianVariety` with `baseChange`, `prod`, `trivial`, `mulBy`, `IsIsogeny` and `dim` in the namespace `TauCeti.AlgebraicGeometry.AbelianVariety`.
- Points of a base change: `TauCeti.AlgebraicGeometry.AbelianVariety.baseChangePointMulEquiv` with `TauCeti.AlgebraicGeometry.AbelianVariety.baseChangePointMulEquiv_naturality_left` (`TauCeti/AlgebraicGeometry/AbelianVariety/Hom/BaseChange.lean`): for an abelian variety A over a field K, a field L that is a K-algebra and a scheme T over Spec L, the points of `A.baseChange L` over T are, multiplicatively, the points of A over T viewed as a K-scheme, naturally in T; it is the group-scheme statement `TauCeti.GroupScheme.baseChangePointMulEquiv` (`TauCeti/AlgebraicGeometry/GroupScheme/BaseChange.lean`) applied to the group object underlying A.
- Galois groups of finite extensions: `TauCeti.galoisSubgroup`, `TauCeti.galoisSubgroup_index` (the open subgroup cut out by an embedding has index the degree), `TauCeti.galoisSubgroupEquiv`, `TauCeti.absoluteGaloisGroupExtend`, with `TauCeti.isOpen_range_absoluteGaloisGroupExtend` and `TauCeti.index_range_absoluteGaloisGroupExtend` (`TauCeti/FieldTheory/Galois/AbsoluteGaloisGroup/FiniteExtension.lean`: for a finite extension L/K and a K-embedding of L into the separable closure, the image of `Field.absoluteGaloisGroup L` in `Field.absoluteGaloisGroup K` is open of index [L : K]). The two models of the absolute Galois group: `TauCeti.AbsoluteGaloisGroup` (of the separable closure), compared with Mathlib's `Field.absoluteGaloisGroup` by `TauCeti.absoluteGaloisGroupRestrictEquiv`.
- Continuous cohomology: `TauCeti.ContinuousCohomology.index_nsmul_eq_zero_of_res_eq_zero` (a class of positive degree killed by restriction to an open subgroup of finite index is killed by the index, for a locally compact group), `TauCeti.ContinuousCohomology.isAddTorsion_continuousCohomology` (positive-degree cohomology of a compact group with discrete coefficients is torsion), `TauCeti.ContinuousCohomology.continuousCohomology_preservesFilteredColimits`, `TauCeti.ContCohomology.explicitConj1_eq_id_of_mem` (inner conjugation acts trivially in degree one).
- Tate modules: `TauCeti.TateModule`, with `TauCeti.TateModule.exact_map` (left exactness).
- Elliptic curves: `WeierstrassCurve.sha`, `WeierstrassCurve.mem_sha_iff`, `WeierstrassCurve.sha_eq_shafarevichTateGroup`, `WeierstrassCurve.finite_torsionBy_sha`, `WeierstrassCurve.toAbelianVariety`, `WeierstrassCurve.dim_toAbelianVariety`, `WeierstrassCurve.toAbelianVarietyBaseChangeIso`.

### From TauCetiRoadmap.SelmerIwasawaCohomology

- §2.12a: the Galois cohomology of the discrete geometric points of a native abelian variety; Ш(A/K) as Mathlib's `ContinuousCohomology.tateShafarevich` over all places; the Selmer groups Sel_φ(A/K) of isogenies and the descent sequence; the torsion of H¹ and the finiteness of Ш(A/K)[n] for n ≥ 1; restriction to finite extensions; the compatibility of the points and the torsion kernels with homomorphisms; the local H¹ comparison, compatible with Kummer maps and isogenies; the elliptic comparison with EllipticCurves Layer 7; the decomposition of Ш(A/K)[p^∞] as `(ℚ_p/ℤ_p)^s ⊕ (finite)`. Assumed of it: these hold for every abelian variety over every number field, every isogeny and every n ≥ 1, at all places including the real ones.
- §2.11: the ℤ_p-corank of a cofinitely generated discrete ℤ_p-module, additive in short exact sequences, with corank r for `(ℚ_p/ℤ_p)^r ⊕ (finite)`.
- §2.28(iii): the rational decomposition over a quadratic extension, used only in a Check of 3.2.

Sections this roadmap adds, each at the end of Layer 2 (Selmer structures and complexes), after §2.28. They concern an abelian variety A over a number field K, with the carriers of §2.12a.

- **Change of level for abelian Selmer groups.** For m, h ≥ 1, multiplication by h, `A[mh] → A[m]`, induces `Sel_{mh}(A/K) → Sel_m(A/K)`, which acts on the descent sequences as reduction `A(K)/mh → A(K)/m` and as multiplication by h, `Ш(A/K)[mh] → Ш(A/K)[m]`; the inclusion `A[m] ⊂ A[mh]` induces `Sel_m(A/K) → Sel_{mh}(A/K)`, acting as multiplication by h on the point quotients and as the inclusion on Ш. The image of the first map is the full preimage of `(hШ(A/K))[m] = h · Ш(A/K)[mh]`; it is the Kummer image exactly when h kills Ш(A/K)[ℓ^∞] for every prime ℓ dividing m. Route: if `mhQ = P` then `m(hQ) = P`, so the Kummer cocycle at level mh maps to that at level m; if `mQ = P` then `mhQ = hP`; reduction is surjective; a nonzero finite or infinite ℓ-primary subgroup of hШ has nonzero ℓ-torsion. Checks: h = 1 gives the identity; for `y² = x³ − x` over ℚ and m = 2, Ш[2] = 0 and Sel_2 is the Kummer image; if E(ℚ) = ℤP, the upward map sends the class of P in E(ℚ)/2 to that of 2P in E(ℚ)/4, of order two. (OAI26TSF, Corollary 30.1 and its proof, p. 600, and the proof of Corollary 1.8, p. 600.)
- **Passage from finite abelian Selmer groups to p^∞.** For a prime p, p = 2 included, define Sel_{p^∞}(A/K) as the direct limit of the Sel_{p^m}(A/K) along the upward maps. Prove: (a) the sequence `0 → A(K) ⊗ ℚ_p/ℤ_p → Sel_{p^∞}(A/K) → Ш(A/K)[p^∞] → 0`, the limit of the descent sequences, is exact, natural in isogenies of abelian varieties over K and compatible with restriction to finite extensions; (b) Sel_{p^∞}(A/K) is the kernel of `H¹(K, A[p^∞]) → ∏_v H¹(K_v, A)`, through `H¹(K, A[p^∞]) = colim_m H¹(K, A[p^m])` (Tau Ceti `TauCeti.ContinuousCohomology.continuousCohomology_preservesFilteredColimits`); (c) `D = A(K) ⊗ ℚ_p/ℤ_p` is isomorphic to `(ℚ_p/ℤ_p)^r` with r finite, its corank (§2.11); the sequence splits, and with Ш(A/K)[p^∞] ≅ `(ℚ_p/ℤ_p)^s ⊕ F` (§2.12a), `Sel_{p^∞}(A/K) ≅ (ℚ_p/ℤ_p)^{r+s} ⊕ F`, so its corank is r + s; (d) `0 → T_p D → T_p Sel_{p^∞}(A/K) → T_p Ш(A/K) → 0` is exact; (e) the following are equivalent: Ш(A/K)[p^∞] is finite; the corank of Sel_{p^∞}(A/K) is r; the image of D is the maximal divisible subgroup. When they hold, the quotient by that subgroup is Ш(A/K)[p^∞], `T_p Sel_{p^∞}(A/K) ≅ T_p D` and `V_p Sel_{p^∞}(A/K) ≅ V_p D`. No Mordell–Weil theorem is used: r is the corank of D, defined for every abelian group A(K). Route: the change of level above; direct limits of abelian groups are exact; for an isogeny f : A → B, `[p^m]_B ∘ f = f ∘ [p^m]_A` is a composition of isogenies, so by §2.12a the Kummer maps, the local comparison and the maps on Ш commute with f at every level, compatibly with the upward maps; `A(K)/p^m = A(K) ⊗ ℤ/p^m` and the direct limit of `ℤ/p^m` along multiplication by p is ℚ_p/ℤ_p; D is divisible because ℚ_p/ℤ_p is, and tensoring `0 → ℤ/p → ℚ_p/ℤ_p → ℚ_p/ℤ_p → 0` (the second map multiplication by p) with A(K) makes D[p] a quotient of A(K)/pA(K), which embeds in the finite group Sel_p(A/K) (§2.12a); so D is a p-primary torsion group with finite p-torsion, and `finiteCotype_primaryDecomposition` (§2.12a) writes it as `(ℚ_p/ℤ_p)^r ⊕ F′` with maximal divisible subgroup the first summand, which is all of D, so F′ = 0; D is divisible, hence injective, so the sequence splits; for (d), T_p carries the split sequence to a split exact one (`TauCeti.TateModule.exact_map` for the left part). Checks: the zero variety gives zero groups; for `y² = x³ − x` over ℚ and p = 2, D = E(ℚ) ⊗ ℚ₂/ℤ₂ = 0 though E(ℚ)[2] ≠ 0, Ш[2^∞] = 0, and Sel_{2^∞} = 0 though every Sel_{2^m} is nonzero; a group Ш[p^∞] ≅ ℚ_p/ℤ_p would add one to the corank and make (e) fail; for E(ℚ) generated by a point P of infinite order, D[p] is the image of E(ℚ)/p = ℤ/p and D ≅ ℚ_p/ℤ_p, of corank one. (OAI26TSF, Definition 1.2 and sequence (1.1), p. 2, Corollary 1.8, p. 14, and its proof, p. 600; SelmerIwasawaCohomology §2.12 is the elliptic case.)
- **Field automorphisms acting on abelian Selmer groups.** Let k ⊂ K be number fields, B an abelian variety over k and A = B_K. For a k-automorphism σ of K choose an extension σ̃ to an automorphism of K̄ over k. The pair (`g ↦ σ̃⁻¹ g σ̃` on G_K, `P ↦ σ̃ · P` on A(K̄) = B(K̄)) induces automorphisms σ_* of `H¹(K, A)` and of `H¹(K, A[n])`, independent of σ̃ because inner conjugation acts trivially (ProfiniteCohomology §2.4), and σ ↦ σ_* is a left action. Prove that σ_* preserves Sel_n(A/K) and Ш(A/K), that the descent sequences are equivariant for the action `σ · P = P ∘ Spec σ` on A(K), that the change-of-level maps commute with σ_*, and hence that the k-automorphisms of K act on Sel_{p^∞}(A/K) with an equivariant limit sequence; when Ш(A/K)[p^∞] is finite, the isomorphism `V_p Sel_{p^∞}(A/K) ≅ V_p D` of the preceding section, with `D = A(K) ⊗ ℚ_p/ℤ_p` and σ acting on D through A(K), intertwines the actions. Route: if `nQ = P` then `n(σ̃ · Q) = σ · P`, and `σ_*` of the Kummer cocycle `g ↦ gQ − Q` is the Kummer cocycle of σ · P; σ̃ carries the local conditions at a place v to those at σ(v), the local kernels not depending on the embeddings of algebraic closures. Checks: for K = k the action is trivial; on `y² = x³ − x` over ℚ(i) complex conjugation sends the Kummer class of `(i, 1 − i)` to that of `(−i, 1 + i)`; for K/k quadratic the eigenspaces agree with §2.28(iii). (OAI26TSF, Corollary 1.8, p. 14, and the last sentence of its proof, p. 600, where K/k is Galois.)

### From TauCetiRoadmap.AbelianSchemesAndArithmeticModuli

- §§A2.2, A2.3, A2.5, A2.8 and A2.10: the dual and Pic⁰ as the kernel of L ↦ φ_L; the Mumford map with `φ_{L⊗M} = φ_L + φ_M`, `φ_{t_a^*L} = φ_L` and `φ_{f^*L} = f^∨ ∘ φ_L ∘ f`; polarisations, principality and their base change; the existence of ample line bundles over a field.
- §§A3.1–A3.4: isogenies, multiplication by n as an isogeny, quotients by finite subgroups and the factorisation of a map killing a kernel; §A3.11: principally polarised quotients over an algebraically closed field and their descent to a finite field of definition.
- §§A6.3, A6.4, A6.5, A6.31 and A6.41: images, simplicity (with positive dimension), Poincaré reducibility over every field, the geometric splitting of a Weil restriction along a separable extension, isogeny factors and quasi-inverses.

Section this roadmap adds:

- **Symmetric principally polarised models after a finite extension**, at the end of Layer A3 (Isogenies, finite-flat quotients, torsion and pairings). For every abelian variety X over a field K there are a finite extension K′/K, an abelian variety Y over K′, an isogeny `u : X_{K′} → Y` and an ample line bundle L on Y with `[−1]^*L ≅ L` and φ_L an isomorphism. Moreover, if L₁ is ample on Y with φ_{L₁} an isomorphism and x ∈ Y(K̄) satisfies `φ_{L₁}(2x) = [−1]^*L₁ ⊗ L₁⁻¹`, then `t_x^*L₁` is symmetric, ample and has `φ_{t_x^*L₁} = φ_{L₁}`. Route: an ample bundle on X (§A2.8) and §A3.11 over the base Spec K, whose function field is K, give u, Y and a principal L₁ over a finite extension, inseparable ones allowed; `[−1]^*L₁ ⊗ L₁⁻¹` has φ equal to `[−1]^∨ φ_{L₁} [−1] − φ_{L₁} = 0` (§A2.3), so it lies in Pic⁰ (§A2.10) and is a point of Y^∨ (§A2.2); as φ_{L₁} is an isomorphism and [2] is surjective on K̄-points (§A3.2), x exists over a finite extension; `t_x^*L₁ ≅ L₁ ⊗ φ_{L₁}(x)` and `[−1]^* t_x^*L₁ ≅ t_{−x}^*[−1]^*L₁ ≅ L₁ ⊗ φ_{L₁}(−x) ⊗ φ_{L₁}(2x) ≅ L₁ ⊗ φ_{L₁}(x)`, using the translation invariance of Pic⁰. Checks: in dimension zero, Y = Spec K′ with the trivial bundle; on an elliptic curve with L₁ = O((P)), φ_{L₁}(a) corresponds to −a and `[−1]^*L₁ ⊗ L₁⁻¹` to −2P, so x = P + T with T ∈ E[2] and `t_x^*L₁ = O((−T))`, symmetric, whereas O((P)) itself is symmetric only when 2P = 0. (OAI26TSF, proof of Lemma 1.3, p. 3.)

### From TauCetiRoadmap.SatoTateGroups

- §8.2: the endomorphism field of an abelian variety A over a field k of characteristic zero, a finite Galois extension of k inside `AlgebraicClosure k` over which every endomorphism of the base change of A to the algebraic closure is defined, unchanged by isogeny.
- §8.3: geometric simplicity, the simplicity (AbelianSchemesAndArithmeticModuli §A6.4) of the base change to `AlgebraicClosure k`, with the implication from geometric simplicity to simplicity and the test over the endomorphism field. Assumed of it: these hold for every abelian variety over every field of characteristic zero, number fields included.

Section this roadmap adds:

- **Geometric simplicity under extension and isogeny, and the splitting over the endomorphism field**, at the end of Layer 8 (endomorphism algebras, the endomorphism field, Galois endomorphism types), after §8.8. Let k be a field of characteristic zero and A an abelian variety over k, as throughout Layer 8, with geometric simplicity as in §8.3 and K the endomorphism field of A (§8.2). Prove: (a) for every algebraic extension L/k, A is geometrically simple exactly when A_L is; (b) if A and B are isogenous over k, A is geometrically simple exactly when B is; (c) every abelian variety of dimension one is geometrically simple; (d) there are geometrically simple abelian varieties X₁, …, X_r over K (r ≥ 0) and an isogeny `A_K → X₁ × ⋯ × X_r`, so every abelian variety over k becomes isogenous to a product of geometrically simple varieties over a finite Galois extension of k. Route: (a) `AlgebraicClosure L` is an algebraic closure of k, hence k-isomorphic to `AlgebraicClosure k`, and simplicity is carried along base change by an isomorphism of fields and along the composite base change `(A_L)_{L̄} ≅ A_{L̄}`; (b) base change of an isogeny is an isogeny, and simplicity is invariant under isogeny: for an isogeny f : A → B and g with g ∘ f = [n], n ≥ 1 (AbelianSchemesAndArithmeticModuli §§A3.3 and A3.4), g carries an abelian subvariety of B of intermediate dimension onto an abelian subvariety of A of the same dimension (AbelianSchemesAndArithmeticModuli §A6.3), and isogenous varieties have equal dimension; (c) dimension is unchanged by base change, and an abelian variety of dimension one is simple (AbelianSchemesAndArithmeticModuli §A6.4); (d) Poincaré reducibility over K (AbelianSchemesAndArithmeticModuli §A6.5) gives an isogeny `A_K → B₁ × ⋯ × B_r` with simple factors; every endomorphism of the base change of A to the algebraic closure is defined over K (§8.2), so the idempotent of `End⁰(A_K)` that projects onto a factor B_j identifies `End⁰(B_j)` with the rational endomorphism algebra of the base change of B_j to the algebraic closure, which is therefore a division algebra (AbelianSchemesAndArithmeticModuli §A6.4); a positive-dimensional abelian variety over an algebraically closed field whose rational endomorphism algebra has no idempotent other than 0 and 1 is simple, by Poincaré reducibility, so each B_j is geometrically simple. Checks: every elliptic curve is geometrically simple; E × E′ is not, and neither is the zero variety; for an elliptic curve E over ℚ(i) not isogenous over ℚ(i) to its conjugate E^σ, the Weil restriction R of E to ℚ is simple over ℚ and its base change to ℚ(i) is isogenous to E × E^σ (AbelianSchemesAndArithmeticModuli §A6.31); the projector onto E is defined over ℚ(i) and not over ℚ, since `End⁰(R)` is a division algebra, so ℚ(i) lies in the endomorphism field of R, R is not geometrically simple, and (d) cannot be stated with K = k.

### From TauCetiRoadmap.HeightsRationalPointsAndObstructions

- §1.0a: the additive point groups A(L), integer multiplication, base change and functoriality under homomorphisms.
- §1.7: the Mordell–Weil theorem, A(K) finitely generated for every abelian variety over a number field.
- §6.5: the predicate `ShaFinitenessConjecture`, that every abelian variety over a number field has finite Ш.

### From TauCetiRoadmap.ProfiniteCohomology

- §1.7: additivity of cohomology in the coefficients. §2.4: inner automorphisms act trivially. §10.7: annihilation of restriction kernels by the index and torsion of positive-degree cohomology. §10.2: cohomology of a compact group commutes with filtered colimits of discrete coefficients.

## References

- OAI26TSF: OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, preprint of December 19, 2026, not refereed. Theorem 1.1 (p. 1); §1.1 (p. 2); Definition 1.2 and sequence (1.1) (p. 2); Lemma 1.3 and its proof (p. 3); Corollaries 1.8 and 1.10 (p. 14); Proposition 2.24 (p. 40); Theorem 21.3 and Definition 21.4 (p. 517); Definition 23.1 (p. 532); Proposition 23.4 (p. 534); Theorem 29.1 (p. 595); §30, the proofs of Theorem 1.1 and Corollary 1.8 and Corollaries 30.1 and 30.2 (pp. 599–600); §30.2 and Proposition 30.3 (p. 601).
- OAI26lib: OpenAI, the formal library accompanying the OpenAI Math Release preprints, folder lean/OAI/NumberTheory (the classes SAV.NoSimpleBad and SAV.NoBad, the theorems SAV.afterBaseChange and SAV.main).
- OAI26CC: OpenAI, the statement files ShaAV.lean (SAV.AbVar.finite_tateShafarevich) and ShaFiniteness.lean (WeierstrassCurve.Affine.Rat.finite_tateShafarevich).
- OAI26ERH: OpenAI, *The extended Riemann hypothesis for Dedekind zeta functions*, Theorem 1.1 (p. 1).
- OAI26RHE: OpenAI, *The Riemann hypothesis for elliptic curves over Q and their symmetric powers*, Theorem 3.5 (p. 114), proved in §§3.2–3.3.
