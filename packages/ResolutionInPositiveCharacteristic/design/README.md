# Roadmap: resolution in positive characteristic

**Summary.** Log resolution by one blow-up is the following statement about a perfect field k. Let X be an integral scheme, separated and of finite type over k, and let a be a nonzero ideal sheaf whose support contains every point where X is not regular. Let B be a finite set of ideal sheaves supported inside that support. Then some ideal sheaf I with the same support as a has three properties: the blow-up Y of X along I is smooth over k and is an isomorphism away from the support of a; the preimage of the support is a simple normal crossings divisor along which a and every member of B become monomial; and every positive power of I is integrally closed. No hypothesis bounds the dimension of X. In positive characteristic and dimension above three this statement is not known in the published literature. This roadmap never asserts it. It proves that the statement follows from one named input, a graded affine statement about finitely generated algebras inside a field.

The headline theorems:

- *The reduction.* Over every perfect field, the graded affine statement implies log resolution by one blow-up. The route has no induction on the dimension and no resolution invariant. The affine charts of X are subalgebras of its function field. One graded algebra in a rational function field over the function field, built from colon ideals and multi-Rees algebras, carries all of them at once. A homogeneous centre on that algebra descends to every chart, and a large power of it has integrally closed powers.
- *Resolution by projective modifications.* Over every perfect field, log resolution by one blow-up implies that every integral projective variety X with a nonempty smooth open U has a smooth integral Y and a projective modification Y → X that is an isomorphism over U. Here the modification is projective in the strong sense of a closed immersion into a projective space over X.
- *Consequences.* Given resolution by projective modifications, the following hold: resolution over the regular locus; smooth projective models of finitely generated fields and of relative situations over a projective base; and lifting of points with values in valuation rings. Given log resolution by one blow-up, smooth quasi-projective varieties have smooth projective compactifications with strict normal crossings boundary, and both clauses of Jannsen's hypothesis that resolution of singularities holds over the field are satisfied.

All supply is from Mathlib and Tau Ceti, apart from two roadmaps on the integral closure of ideals. Tau Ceti supplies blow-ups with their universal property, strict normal crossings divisors, projectivity over a ring, factoriality of regular local rings, and the comparison of regular with smooth over a perfect field.

## Conventions

- **Fields and universes.** k is a field; it is perfect wherever a statement says so (Mathlib `PerfectField`). K is a field over k. k, K, every index set J and every scheme X of a statement lie in one universe, which is arbitrary. A statement made "given GAR_k" or "given (R)_k" is an implication, and the named statement is never asserted.
- **Schemes and ideal sheaves.** Schemes are Mathlib's `AlgebraicGeometry.Scheme`. An ideal sheaf is Mathlib's `AlgebraicGeometry.Scheme.IdealSheafData`, with support V(I) (`AlgebraicGeometry.Scheme.IdealSheafData.support`), products and powers, and inverse image f⁻¹I along f : Y → X (`AlgebraicGeometry.Scheme.IdealSheafData.comap`, the ideal sheaf I·O_Y). The vanishing ideal I(Z) of a closed set Z is that of the reduced structure (`AlgebraicGeometry.Scheme.IdealSheafData.vanishingIdeal`). The stalk I_x ⊆ O_X,x is Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.stalkIdeal`. For ideal sheaves J and I, "J_y divides I_y" means I_y = J_y·𝔠 for an ideal 𝔠 of O_Y,y. A scheme is regular when it is locally Noetherian and all its local rings are regular (Mathlib `IsRegularLocalRing`).
- **Blow-ups.** The blow-up of X along an ideal sheaf I is Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.blowup` with its morphism `AlgebraicGeometry.Scheme.IdealSheafData.blowupToBase`. A blow-up in Rees-chart form (2.2) is the source's notion, and 2.2 identifies the two.
- **Subspaces of a function field.** In Layers 3–6, algebras are k-subalgebras of K and subspaces are k-subspaces of K (Mathlib `Subalgebra k K` and `Submodule k K`). The product M·N of subspaces is the span of the products, M⁰ = k, and A·M is the A-span of M. A local algebra is an algebra that is a local ring. Formal smoothness is Mathlib's `Algebra.FormallySmooth`.
- **Integral closure.** The integral closure of an ideal, and integrally closed ideals, are those of IntegralClosureOfIdealsAndReductions §1.1.
- **Projectivity.** For a scheme S and n ≥ 0, ℙⁿ_S is the fibre product of S with ℙⁿ_ℤ = Proj ℤ[x₀, …, xₙ] over Spec ℤ, with ℤ lifted to the universe of S. "X is projective over k" means Tau Ceti `AlgebraicGeometry.Scheme.IsProjectiveOver` for the ring k. A morphism is H-projective or H-quasi-projective as in 9.1, after the Stacks Project. Tau Ceti's `TauCeti.AlgebraicGeometry.IsProjective` is the Stacks Project's projectivity of a morphism; it is weaker.
- **Reading the library.** OAI26lib is the formal library of the repository openai/math at commit 25d68c0. Module paths are under lean/OAI, with these short names:
  - AG = AlgebraicGeometry; RES = AG/Resolution; FFR = AG/FunctionFieldBSD/Resolution; BL = AG/Blowup;
  - CF = RingTheory/CommonField; LA = RingTheory/LocalAlgebra; IC = RingTheory/IdealClosure.lean;
  - GEO = NumberTheory/Transcendence/Geo.

  The library is machine-written and unrefereed, and it was read as text; nothing in it was built. Its statements are stated in prime characteristic, in one universe or in universe 0. Its strongly projective morphisms are the H-projective morphisms of 9.1. Its Available class is (R₀)_k in universe 0. Every route below is written here in full.
- **Formal statements.** The statements to be stated in the companion Lean file, in the namespace of this roadmap, are these:
  - the propositions (R)_k, GAR_k and (R₀)_k;
  - the implications GAR_k ⇒ (R)_k, (R)_k ⇒ (R₀)_k, (R₀)_k ⇒ the consequences of 10.2–10.4, and (R)_k ⇒ 10.5;
  - the comparisons 1.2, 2.2 and 9.1.

  Their carriers are Mathlib's ideal sheaves, Tau Ceti's blow-ups and normal crossings, `Subalgebra k K` and `Submodule k K`, and `Algebra.FormallySmooth`. The integral closure of an ideal is IntegralClosureOfIdealsAndReductions §1.1's, restated under its name there.

## Layer 1: Monomial ideals and simple normal crossings

This layer fixes the local form of the boundary: ideals generated by a monomial in part of a regular system of parameters, and the scheme-level condition SNC(D, M). Its last section reads the condition off the stalks.

### 1.1 Monomial ideals of regular local rings

Define: let R be a local ring with maximal ideal m. Elements x₁, …, xₙ ∈ m are *part of a regular system of parameters* when their classes in m/m² are linearly independent over R/m (Mathlib `Ideal.toCotangent`). An ideal 𝔞 of R is *monomial* when 𝔞 = (x₁^e₁ ⋯ xₙ^eₙ) for some n ≥ 0, some part x₁, …, xₙ of a regular system of parameters and some exponents eᵢ ≥ 1; for n = 0 this is 𝔞 = R. Prove, for R a regular local ring:

- (a) Each xᵢ of a part of a regular system of parameters generates a prime ideal, and the xᵢ are pairwise non-associate. For n ≥ 1 the minimal primes of (x₁^e₁ ⋯ xₙ^eₙ) are exactly the (xᵢ), and its radical is (x₁ ⋯ xₙ).
- (b) If 𝔞 = (x₁^e₁ ⋯ xₙ^eₙ) is monomial and 𝔟·𝔠 = 𝔞 for ideals 𝔟 and 𝔠, then 𝔟 = (x₁^f₁ ⋯ xₙ^fₙ) with 0 ≤ fᵢ ≤ eᵢ. In particular 𝔟 is monomial, in the xᵢ with fᵢ ≥ 1.
- (c) *Descent along a retraction.* Let ε : R′ → R and φ : R → R′ be local ring homomorphisms with φ∘ε the identity, with R′ a Noetherian local ring. If 𝔞 is an ideal of R′ and 𝔞·R is monomial, then 𝔞 is monomial.

Locator: OAI26lib, LA/MonomialIdeal.lean (IsMonomial, IsMonomial.of_retract, dvd_monomial_span, minimalPrimes_monomial, radical_monomial) and LA/Parameters.lean (PartialParameters).

*Needs:* Tau Ceti `TauCeti.IsRegularLocalRing.span_singleton_isPrime_of_notMem_sq`, `TauCeti.IsRegularLocalRing.quotient_span_singleton` and `TauCeti.IsRegularLocalRing.uniqueFactorizationMonoid`.

Route:

1. (a) x₁ generates a prime and R/(x₁) is regular (Tau Ceti `TauCeti.IsRegularLocalRing.span_singleton_isPrime_of_notMem_sq` and `TauCeti.IsRegularLocalRing.quotient_span_singleton`). The cotangent space of R/(x₁) is m/(m² + (x₁)), so the images of x₂, …, xₙ stay independent there, and induction makes each xᵢ prime. An equation xᵢ = u·xⱼ with u a unit and i ≠ j would make the classes dependent. R is factorial (Tau Ceti `TauCeti.IsRegularLocalRing.uniqueFactorizationMonoid`), so a prime containing the product contains some xᵢ. The (xᵢ) are pairwise incomparable, and the intersection of the (xᵢ) is (x₁ ⋯ xₙ).
2. (b) If n = 0 then 𝔟 ⊇ 𝔞 = R. Otherwise 𝔞 = (a) with a ≠ 0, and 𝔟 is invertible: 𝔟·(a⁻¹𝔠) = R in the fraction field. An invertible ideal of a local domain is principal, so 𝔟 = (b) with b dividing a. By unique factorisation b is a unit times ∏xᵢ^fᵢ with fᵢ ≤ eᵢ.
3. (c) Write 𝔞·R = (x₁^e₁ ⋯ xₙ^eₙ). Then 𝔞 = φ(𝔞·R)·R′ = (∏φ(xᵢ)^eᵢ). Put ψ = ε∘φ. Then ψ(𝔞·R) generates 𝔞·R, so ∏ψ(xᵢ)^eᵢ is a unit times ∏xᵢ^eᵢ. Each ψ(xᵢ) lies in m because ψ is local, so by (a) and unique factorisation ψ(xᵢ) = uᵢ·∏ⱼ xⱼ^aᵢⱼ with ∑ⱼ aᵢⱼ ≥ 1.
4. Comparing exponents gives ∑ᵢ eᵢaᵢⱼ = eⱼ for every j. Summing over j gives ∑ᵢ eᵢ(∑ⱼ aᵢⱼ) = ∑ⱼ eⱼ. Since every ∑ⱼ aᵢⱼ ≥ 1, each ∑ⱼ aᵢⱼ = 1, so ψ(xᵢ) is an associate of x_σ(i). Every eⱼ ≥ 1 forces σ to be onto, hence a bijection.
5. If ∑ cᵢφ(xᵢ) ∈ m′², with cᵢ ∈ R′ not all in m′, then applying ε gives ∑ ε(cᵢ)uᵢx_σ(i) ∈ m². Here ε(c) ∈ m only if c = φ(ε(c)) ∈ m′, so the coefficients are not all in m. This contradicts the independence of the xᵢ. So the φ(xᵢ) are part of a regular system of parameters of R′.

**Checks.**

- *Unit and zero.* R is monomial, with n = 0. The zero ideal is not monomial: R is a domain, and a product of nonzero elements is nonzero.
- *The cusp.* In R = k[x, y] localised at (x, y), the ideal (y² − x³) is not monomial. Its generator is irreducible, so it would be an associate of a single parameter, but y² − x³ ∈ m².
- *Three lines.* In the same R, (xy(x + y)) is not monomial. Its generator has three pairwise non-associate prime factors, while a part of a regular system of parameters of the 2-dimensional R has at most two elements.
- *The retraction is needed in (c).* Let R′ = k[t², t³] localised at (t², t³), R = k[t] localised at (t), and ε the inclusion. Then m′·R = (t²) is monomial, but m′ needs two generators, so it is not principal and not monomial. No local retraction R → R′ exists.

### 1.2 Simple normal crossings with monomials

Define: let Y be a scheme, D ⊆ Y a closed set and M a set of ideal sheaves on Y. *SNC(D, M)* holds when:

- (i) Y is regular;
- (ii) every irreducible component C of D is regular in its reduced structure;
- (iii) every y ∈ Y has an affine open V ∋ y and t₁, …, t_r ∈ Γ(V), r ≥ 0, with these properties:
  - C₁, …, C_r are the distinct irreducible components of D through y, with I(Cᵢ)(V) = (tᵢ);
  - the germs of the tᵢ at y are part of a regular system of parameters of O_Y,y;
  - t₁ ⋯ t_r is a nonzerodivisor of Γ(V) generating I(D)(V);
  - every J ∈ M has J(V) = (t₁^e₁ ⋯ t_r^e_r) for some eᵢ ≥ 0.

Prove:

- (a) SNC(∅, M) holds if and only if Y is regular and every member of M is the unit ideal sheaf.
- (b) Let Y be regular and Noetherian and D ⊆ Y closed. Then SNC(D, ∅) holds if and only if D is a strict normal crossings support (Tau Ceti `AlgebraicGeometry.Scheme.IsSNCSupport`).

This section belongs with SchemeAndStackFoundations Layer 4, next to its strict normal crossings divisors, in the generality stated here.

Locator: OAI26lib, RES/Statement.lean (SimpleNormalCrossingsWithMonomials, ExtendsToParameters, IsComponentOf, RegularScheme). The comparison (b) is not in the source.

*Needs:* 1.1; Tau Ceti `AlgebraicGeometry.Scheme.IsSNCSupport`, `AlgebraicGeometry.Scheme.SNCData.exists_stalkIdeal_eq_span` and `TauCeti.IsRegularLocalRing.quotient_span_singleton`.

Route:

1. (a) With D = ∅, r = 0 at every point, and the conditions say J(V) = Γ(V).
2. (b) Forward. Y is Noetherian, so D has finitely many irreducible components C₁, …, C_N. Their vanishing ideals form a datum of Tau Ceti `AlgebraicGeometry.Scheme.SNCData` whose divisor ∏ I(Cᵢ) has stalk (∏tᵢ) = I(D)_y at y, so its support is D.
3. The datum is transverse. At y, a stratum through y is cut out by the tᵢ of a nonempty subset, which are part of a regular system of parameters. Iterating Tau Ceti `TauCeti.IsRegularLocalRing.quotient_span_singleton`, the quotient is regular, and its dimension is smaller by the number of the tᵢ.
4. Converse. Let C be a transverse datum with divisor supported on D, Y regular. At y, Tau Ceti `AlgebraicGeometry.Scheme.SNCData.exists_stalkIdeal_eq_span` gives local equations fᵢ of the components through y, part of a regular system of parameters, whose product generates the stalk of the divisor. By 1.1(a) the (fᵢ) are distinct primes. They are the minimal primes of the stalk of I(D), and they correspond to the irreducible components of D through y.
5. A component C is regular: at z ∈ C, I(C)_z = (f) with f a parameter, and O_Y,z/(f) is regular (Tau Ceti `TauCeti.IsRegularLocalRing.quotient_span_singleton`).
6. Finitely many equalities of stalks of coherent ideals at y hold on an affine neighbourhood V of y. Y is regular, so O_Y,y is a domain and y lies on exactly one irreducible component of Y. Shrinking V into that component makes Γ(V) a domain, in which t₁ ⋯ t_r ≠ 0.

**Checks.**

- *Two lines with a marked monomial.* On 𝔸²_k = Spec k[x, y], SNC(V(xy), {(x²y)}) holds. At the origin take t = (x, y): I(V(xy)) = (xy) and (x²y) = t₁²t₂. At the other points of V(xy) one component passes, and off V(xy) the generator x²y is a unit near the point.
- *Three lines.* SNC(V(xy(x − y)), ∅) fails at the origin: three components pass, while at most two germs are part of a regular system of parameters of a 2-dimensional local ring.
- *A marked ideal that is not monomial.* SNC(V(x), {(x, y)}) fails at the origin: (x, y) would have to be (x^e) near the origin, and it is not principal there.
- *The node.* For k of characteristic ≠ 2, SNC(V(y² − x²(x + 1)), ∅) fails: the curve is irreducible and not regular at the origin.

### 1.3 Monomial stalks give simple normal crossings

Prove: let Y be an integral regular scheme and I an ideal sheaf on Y whose stalk I_y is monomial at every y. Let M be a finite set of ideal sheaves with J_y dividing I_y for every y and every J ∈ M. Then SNC(V(I), M) holds.

This section belongs with SchemeAndStackFoundations Layer 4, with 1.2.

Locator: OAI26lib, RES/NormalCrossings.lean (SimpleNormalCrossingsWithMonomials.of_monomial_stalks), LA/MonomialIdeal.lean, AG/IdealSheaf/PrimeStalk.lean.

*Needs:* 1.1, 1.2; Tau Ceti `TauCeti.IsRegularLocalRing.quotient_span_singleton`.

Route:

1. At y write I_y = (t₁^e₁ ⋯ t_r^e_r), with the tᵢ germs of sections on an affine neighbourhood.
2. The irreducible closed subsets of V(I) through y correspond to the primes of O_Y,y containing I_y, and the components to the minimal ones. By 1.1(a) these are the (tᵢ). So the components C₁, …, C_r through y are distinct, I(Cᵢ)_y = (tᵢ), and I(V(I))_y, the radical of I_y, is (t₁ ⋯ t_r).
3. For J ∈ M, J_y is a monomial in the tᵢ by 1.1(b).
4. Each component C is regular. At z ∈ C, I(C)_z is a minimal prime of the monomial I_z, so it is generated by a parameter t (1.1(a) at z), and O_Y,z/(t) is regular (Tau Ceti `TauCeti.IsRegularLocalRing.quotient_span_singleton`).
5. The finitely many equalities of stalks at y spread to an affine V ∋ y, and t₁ ⋯ t_r ≠ 0 in the domain Γ(V).

**Checks.**

- *Unit ideal.* For I = O_Y, V(I) = ∅ and every member of M is O_Y, since a divisor of O_Y,y is O_Y,y. The conclusion is 1.2(a).
- *Monomial stalks are needed.* On 𝔸², the ideal (xy(x + y)) has a non-monomial stalk at the origin (1.1, Checks), and SNC of its support fails there (1.2, Checks).
- *Divisibility is needed.* On 𝔸² with I = (x) and M = {(x, y)}: if (x, y)·𝔠 = (x) at the origin, then (x, y) would be invertible, hence principal, which it is not. And SNC(V(x), {(x, y)}) fails (1.2, Checks).

### Examples

The cusp and three concurrent lines, which are not monomial. Two crossing lines with the marked monomial x²y. A retraction that fails to exist.

### Dependencies

1.1 uses Tau Ceti's primality of parameters, regularity of the quotient by a parameter, and factoriality of regular local rings. 1.2 uses 1.1 and Tau Ceti's strict normal crossings divisors with their local equations. 1.3 uses 1.1, 1.2 and Tau Ceti's quotient by a parameter.

## Layer 2: Log resolution by one blow-up

This layer states (R)_k. It also identifies the source's blow-ups with Tau Ceti's and records integrally closed ideal sheaves.

### 2.1 Integrally closed ideal sheaves

Define: an ideal sheaf I on a scheme X is *integrally closed* when, for every affine open U and every x ∈ U, the ideals I(U) of Γ(X, U) and I(U)·O_X,x of O_X,x are integrally closed (IntegralClosureOfIdealsAndReductions §1.1). Prove:

- (a) I is integrally closed if and only if every stalk I_x is an integrally closed ideal of O_X,x.
- (b) (Iⁿ)_x = (I_x)ⁿ for every n ≥ 0.

Locator: OAI26lib, RES/Statement.lean (IntegrallyClosed), IC (IsIntegrallyClosedIdeal, IsIntegrallyClosedIdeal.localization), RES/Supported.lean (the private lemma integrallyClosed_of_stalk).

*Needs:* IntegralClosureOfIdealsAndReductions §1.1; IntegralClosureOfIdealsAndReductionsPartII §5.2; Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.stalkIdeal_eq_map` and `AlgebraicGeometry.Scheme.IdealSheafData.stalkIdeal_pow`.

Route:

1. I(U)·O_X,x = I_x for x ∈ U affine (Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.stalkIdeal_eq_map`), which gives one direction of (a).
2. Conversely, let s ∈ Γ(X, U) be integral over I(U). Its germ at every x ∈ U is integral over I_x, so it lies in I_x. An ideal of Γ(X, U) contains the sections whose germs lie in all its localisations, so s ∈ I(U). This is the local criterion of IntegralClosureOfIdealsAndReductionsPartII §5.2.
3. (b) is Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.stalkIdeal_pow`.

**Checks.**

- *(x², y²) on 𝔸².* It is not integrally closed: xy is a root of T² − x²y², whose constant term lies in (x², y²)², while xy ∉ (x², y²).
- *Powers of the origin.* On 𝔸² every (x, y)ⁿ is integrally closed. Let f be integral over (x, y)ⁿ, with an equation f^d + c₁f^(d−1) + ⋯ + c_d = 0 and cᵢ ∈ (x, y)^(ni). Let ord be the order at the origin, so ord(cᵢ) ≥ ni. Some term with i ≥ 1 has order at most d·ord(f), so ni + (d − i)·ord(f) ≤ d·ord(f). Then ord(f) ≥ n, and the polynomials of order at least n form (x, y)ⁿ.

### 2.2 Blow-ups in Rees-chart form

Define: let X be a scheme and I an ideal sheaf on X. A morphism f : Y → X is a *blow-up of I in Rees-chart form* when, for every nonempty affine open U with R = Γ(X, U), there is g : Proj R[I(U)t] → Y such that the square formed by g, f, Proj R[I(U)t] → Spec R and Spec R ≅ U ⊆ X is cartesian. Here R[I(U)t] is the Rees algebra graded by degree (Mathlib `reesAlgebra`). Prove:

- (a) f is a blow-up of I in Rees-chart form if and only if f is isomorphic over X to Tau Ceti's `AlgebraicGeometry.Scheme.IdealSheafData.blowupToBase` of I.
- (b) Let X be integral and Noetherian and I ≠ 0. Then the blow-up is integral and proper over X. It is an isomorphism over X ∖ V(I), and the preimage of X ∖ V(I) is dense.
- (c) *Lifting.* Let U be a nonempty affine open, T a local domain and Γ(X, U) → T an injective ring homomorphism. The morphism Spec T → U ⊆ X lifts to the blow-up exactly when I(U)·T is principal, and the lift is then unique.

Locator: OAI26lib, AG/Blowup.lean (IsBlowup, UniqueLiftWhen, LocalLiftCriterion), BL/ReesAlgebra.lean (affineBlowup), BL/ReesModel.lean (hasUniversalProperty_iff_isBlowup).

*Needs:* Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.isPullback_blowupChart`, `AlgebraicGeometry.Scheme.IdealSheafData.existsUnique_comp_blowupToBase_eq_of_isEffectiveCartier`, `AlgebraicGeometry.Scheme.IdealSheafData.isEffectiveCartier_comap_blowupToBase`, `AlgebraicGeometry.Scheme.IdealSheafData.isIntegral_blowup`, `AlgebraicGeometry.Scheme.IdealSheafData.isProper_blowupToBase_of_isLocallyNoetherian` and `AlgebraicGeometry.Scheme.IdealSheafData.isIso_blowupToBase_restrict_compl_support`.

Route:

1. (a) Tau Ceti's blow-up is in Rees-chart form by `AlgebraicGeometry.Scheme.IdealSheafData.isPullback_blowupChart`.
2. Conversely, over each nonempty affine U the cartesian square identifies f⁻¹(U) over U with Proj R[I(U)t], hence with the preimage of U in the blow-up (`AlgebraicGeometry.Scheme.IdealSheafData.isPullback_blowupChart`). There the inverse image of I is effective Cartier (`AlgebraicGeometry.Scheme.IdealSheafData.isEffectiveCartier_comap_blowupToBase`). Being effective Cartier is local, so f⁻¹I is effective Cartier on Y.
3. The universal property (`AlgebraicGeometry.Scheme.IdealSheafData.existsUnique_comp_blowupToBase_eq_of_isEffectiveCartier`) gives a unique h : Y → Bl_I X over X. Over each U, h composed with the identification of step 2 and the identification itself are two lifts of the same morphism to X, so they agree by uniqueness. So h is an isomorphism over every affine open, hence an isomorphism.
4. (b) Integrality is `AlgebraicGeometry.Scheme.IdealSheafData.isIntegral_blowup`, since V(I) ≠ X when I ≠ 0 on the integral X. Properness is `AlgebraicGeometry.Scheme.IdealSheafData.isProper_blowupToBase_of_isLocallyNoetherian`. The isomorphism over the complement of V(I) is `AlgebraicGeometry.Scheme.IdealSheafData.isIso_blowupToBase_restrict_compl_support`. The preimage is a nonempty open of an integral scheme, hence dense.
5. (c) The inverse image of I on Spec T is I(U)·T, nonzero since Γ(X, U) → T is injective and T is a domain. On a local domain, an ideal is effective Cartier exactly when it is principal and nonzero. The universal property gives existence and uniqueness.

**Checks.**

- *The unit ideal.* For I = O_X, the Rees algebra is R[t], Proj R[t] = Spec R, and the identity of X is a blow-up of O_X in Rees-chart form.
- *Lifting on the plane.* Let X = 𝔸² and I = (x, y). Take T = k[x, y] localised at (x, y): I·T is not principal, and indeed the origin has a whole line of preimages. Take T = k[x, y/x] localised at (x, y/x): I·T = (x), and the lift exists.

### 2.3 Log resolutions and the statement (R)_k

Define: let π : X → Spec k, U ⊆ X open, M a set of ideal sheaves on X and f : Y → X. *LR(π, U, M, f)* means:

- U is dense in X and smooth over k, and f is proper;
- Y is integral, f⁻¹(U) is dense in Y, and f⁻¹(U) → U is an isomorphism;
- Y → Spec k is separated, quasi-compact and smooth;
- SNC(Y ∖ f⁻¹(U), {f⁻¹J : J ∈ M}) holds.

*(R)_k* is this statement. For every integral scheme X with π : X → Spec k separated and of finite type, every ideal sheaf a ≠ 0 such that O_X,x is regular for every x ∉ V(a), and every finite set B of ideal sheaves with V(b) ⊆ V(a) for b ∈ B, there are:

- an ideal sheaf I with V(I) = V(a);
- writing f for Tau Ceti's blow-up of I, the condition LR(π, X ∖ V(a), {a} ∪ B, f);
- Iⁿ integrally closed for every n ≥ 1.

By 2.2(a), the blow-up may equally be any blow-up of I in Rees-chart form. The source's SupportedLogResolution is the conjunction of (R)_k over the perfect fields k of positive characteristic in one universe.

Locator: OAI26lib, RES/Statement.lean (LogResolutionWithMonomials, SupportedLogResolution).

*Needs:* 1.2, 2.1, 2.2; Mathlib `AlgebraicGeometry.Scheme.Hom.smoothLocus`.

**Checks.**

- *Regular X.* If X is regular and a = O_X, then V(a) = ∅, every b ∈ B is O_X, and I = O_X with f an isomorphism is a witness, with r = 0 at every point in 1.2(iii).
- *Perfectness is needed.* Take p odd, k = 𝔽_p(t) and C the affine curve y² = x^p − t, with a = O_C and B = ∅.
  - C is integral and regular: at the points with y = 0 the maximal ideal is generated by y, since x^p − t = y².
  - C is not smooth over k there: both partial derivatives 2y and p·x^(p−1) vanish.
  - V(a) = ∅ forces f to be an isomorphism, while LR asks U = C to be smooth over k. So (R)_k fails over this k.
- *The cusp.* For X = Spec k[t², t³] and a the ideal of the singular point, I = a is a witness.
  - The blow-up is Spec k[t] → X, and a·k[t] = (t²) is monomial in the parameter t.
  - (t², t³)ⁿ is the set of elements of k[t², t³] of order at least 2n in t, which is integrally closed: an element integral over it has order at least 2n.

### Examples

(x², y²) and the powers of the origin. Lifting through the blow-up of the plane. The curve y² = x^p − t over 𝔽_p(t). The cusp resolved by its normalisation.

### Dependencies

2.1 uses IntegralClosureOfIdealsAndReductions §1.1, IntegralClosureOfIdealsAndReductionsPartII §5.2 and Tau Ceti's stalk ideals. 2.2 uses Tau Ceti's blow-ups, their Rees charts and their universal property. 2.3 uses 1.2, 2.1 and 2.2.

## Layer 3: Subspaces of a function field

k ⊆ K are fields; algebras and subspaces are as in Conventions. This layer is the language of GAR_k: spans, localisations, domination, points of blow-ups inside K, smoothness off a subspace and resolving.

### 3.1 Spans and principal spans

Define, for algebras A and R and subspaces M and N:

- M is *A-stable* when A·M = M;
- M is *a unit for R* when R·M = R;
- M is *principal over R* when R·M = R·x for some x ∈ K, x = 0 allowed;
- M is *finitely generated over A* when A·M = A·span(s) for a finite set s;
- the *ideal of A cut by M* is A ∩ A·M;
- x ∈ K is *a unit of R* when x ≠ 0 and x, x⁻¹ ∈ R.

Prove, for a local algebra R:

- (a) If R·M = R·x ≠ 0, then R·M = R·g for some g ∈ M.
- (b) If R·(M·N) is principal and nonzero, then R·M and R·N are principal and nonzero.
- (c) For n ≥ 1, M is principal over R if and only if Mⁿ is.

Locator: OAI26lib, CF/Span.lean (extendSpan, Stable, ringSpan, principalSpan, FinitelyGenerated, Principal, UnitSpan), CF/Domination.lean (UnitIn).

*Needs:* Mathlib `Submodule.span`.

Route:

1. (a) The elements yᵢ = x·uᵢ of M generate R·M, and x = ∑ rᵢyᵢ gives ∑ rᵢuᵢ = 1. R is local, so some uᵢ is a unit of R, and R·M = R·yᵢ.
2. (b) Write R·(M·N) = R·x with x ≠ 0. Then 1 = ∑ mᵢnᵢ′ with mᵢ ∈ M and nᵢ′ ∈ x⁻¹N, every mᵢnᵢ′ lying in R. So some mᵢnᵢ′ is a unit u of R. For m ∈ M, m = mᵢ·(m·nᵢ′·u⁻¹) with m·nᵢ′ ∈ R, so R·M = R·mᵢ, and symmetrically for N.
3. (c) R·M = R·g gives R·Mⁿ = R·gⁿ. Conversely, if R·Mⁿ = 0 then M = 0; otherwise apply (b) to Mⁿ = M·Mⁿ⁻¹.

**Checks.**

- *Zero.* M = 0 is principal over every R, and a unit for none.
- *Locality is needed in (a).* For R = k[x] and M = span{x, x² + 1}, R·M = R = R·1. An element ax + b(x² + 1) of M generates R only if it is a nonzero constant, and it is constant only for a = b = 0. So no element of M generates R·M.
- *Nonzero is needed in (b).* With N = 0, R·(M·N) = 0 is principal for every M, principal or not.

### 3.2 Localisations and domination

Define:

- R is a *localisation* of A when A ⊆ R and every x ∈ R has some d ∈ A, a unit of R, with dx ∈ A.
- S is *dominated by* R when S ⊆ R and every element of S that is a unit of R is a unit of S. For local subrings of K this is S ≤ R in Mathlib's `LocalSubring` order.
- A ⊆ B *preserves localisations* when every local algebra that is a localisation of B is a localisation of A.

Prove:

- (a) A local algebra R is a localisation of A if and only if R = A_𝔭, the subring of fractions a/s with a ∈ A and s ∈ A ∖ 𝔭, for the prime 𝔭 = A ∩ m_R.
- (b) For local algebras S ⊆ R, S is dominated by R if and only if m_R ∩ S = m_S.
- (c) Localisations compose, and if R is a localisation of A and A ⊆ B ⊆ R, then R is a localisation of B. Domination and preservation of localisations are reflexive and transitive.

Locator: OAI26lib, CF/Domination.lean (LocalizationOf, DominatedBy, PreservesLocalizations).

*Needs:* 3.1; Mathlib `LocalSubring`.

Route: (a) A ∖ 𝔭 consists of units of R, so A_𝔭 ⊆ R. If x ∈ R with dx = a ∈ A and d a unit of R, then d ∈ A ∖ 𝔭 and x = a/d. (b) and (c) follow from the definitions; for the second part of (c), the element d ∈ A lies in B.

**Checks.**

- *Domination is more than inclusion.* k[x] localised at (x) lies in k(x), but x is a unit of k(x) and not of the smaller ring, so it is not dominated by k(x).
- *An overring that is not a localisation.* For A = k[t², t³] and R = k[t] localised at (t), R is local and contains A. But A_𝔭 with 𝔭 = (t², t³) does not contain t, which is integral over it and not in it, so R is not a localisation of A.

### 3.3 Blow-up points and charts

Define: let A be an algebra and M a subspace. A local algebra R is a *blow-up point* of M over A when:

- A ⊆ R, M ≠ 0, and M is principal over R;
- R ⊆ S for every local algebra S ⊇ A over which M is principal and which is dominated by R.

For g ∈ M nonzero, the *chart* A[M/g] is the algebra generated by A and the x/g, x ∈ M. Prove:

- (a) A blow-up point R of M over A has R·M = R·g for some nonzero g ∈ M, and is then a localisation of A[M/g].
- (b) Every local localisation of a chart A[M/g] is a blow-up point of M over A.
- (c) M and Mⁿ, n ≥ 1, have the same blow-up points over A.
- (d) If A is finitely generated over k and M is finitely generated over A, every chart is a finitely generated k-algebra, and every blow-up point is essentially of finite type over k.
- (e) Let S ⊇ A be a local algebra over which M is principal and nonzero. Then S dominates a blow-up point of M over A.

This section belongs with LocalUniformization Layer 2, beside its local blow-ups, in the generality of a nonzero submodule of the fraction field of a domain.

Locator: OAI26lib, BL/LocalRings.lean (IsPoint, chart, IsPoint.localizationOf_chart, IsPoint.of_localization, IsPoint.pow, IsPoint.of_pow, IsPoint.essFiniteType, exists_point_dominatedBy).

*Needs:* 3.1, 3.2.

Route:

1. (a) By 3.1(a), R·M = R·g with g ∈ M, so A[M/g] ⊆ R. Let S be the localisation of A[M/g] at the prime of its elements that are not units of R. S is local, contains A, has S·M = S·g and is dominated by R. Minimality gives R ⊆ S ⊆ R.
2. (b) Let R be a localisation of A[M/g], so R·M = R·g. Let S ⊇ A be local, dominated by R, with S·M = S·h, h ∈ M. Then g/h ∈ S is a unit of R, hence of S. So M/g ⊆ S and A[M/g] ⊆ S. The elements of A[M/g] that are units of R are units of S, so R ⊆ S.
3. (c) By 3.1(c), principality over a local algebra is the same for M and Mⁿ, and the minimality condition only involves principality.
4. (d) If A·M = A·span(x₁, …, x_m), then A[M/g] = A[x₁/g, …, x_m/g], and (a) gives the rest.
5. (e) S·M = S·g with g ∈ M by 3.1(a), so A[M/g] ⊆ S. The localisation of A[M/g] at m_S ∩ A[M/g] is dominated by S, and it is a blow-up point by (b).

**Checks.**

- *The origin of the plane.* For A = k[x, y] and M = span{x, y}, the charts at g = x and g = y are k[x, y/x] and k[x/y, y]. The local localisations of these are the local rings of the blow-up of the origin; for example k[x, y/x] localised at (x, y/x) is a blow-up point, with M·R = x·R.
- *Minimality is needed.* Let V be the valuation ring of the order valuation of R₀ = k[x, y/x] localised at (x, y/x). V contains A, is local and has M·V = x·V principal. But V is not a blow-up point: it dominates R₀ and differs from it, since V has dimension 1 and R₀ has dimension 2.
- *Powers.* For M² = span{x², xy, y²}, the chart at x² is k[x, y, y/x, y²/x²] = k[x, y/x], the chart of M at x.

### 3.4 Smoothness off a subspace, resolving, and regularity

Define, for an algebra A and subspaces a and I:

- A is *smooth off* a when every local algebra that is a localisation of A, and for which a is a unit, is formally smooth over k.
- I *resolves* a over A when two clauses hold:
  - (support) for every local algebra R ⊇ A, a is a unit for R if and only if I is;
  - (smooth and monomial) every blow-up point R of I over A is formally smooth over k, and the ideal of R cut by a is monomial (1.1).

Prove: for k perfect and R a local k-algebra essentially of finite type, R is formally smooth over k if and only if R is a regular local ring.

Locator: OAI26lib, RES/Graded/Basic.lean (SmoothOff, Resolves), LA/RegularSmooth.lean (regular_iff_formallySmooth).

*Needs:* 1.1, 3.3; Tau Ceti `TauCeti.formallySmooth_of_isRegularLocalRing` and `TauCeti.IsRegularLocalRing.of_formallySmooth`; Mathlib `Algebra.FormallySmooth.of_perfectField`.

Route: the residue field of R is a field extension of k essentially of finite type, hence formally smooth over the perfect k (Mathlib `Algebra.FormallySmooth.of_perfectField`). Tau Ceti `TauCeti.formallySmooth_of_isRegularLocalRing` gives one direction. k is a regular ring, and Tau Ceti `TauCeti.IsRegularLocalRing.of_formallySmooth` gives the other.

**Checks.**

- *Perfectness is needed.* Over k = 𝔽_p(t), p odd, the local ring R of y² = x^p − t at the point x^p = t, y = 0 is regular (2.3, Checks). It is not formally smooth over k: after base change to k(t^(1/p)) it becomes the local ring of y² = (x − t^(1/p))^p at the origin, which is not regular.
- *The cusp.* For A = k[t², t³] ⊆ k(t) and a = A·t² + A·t³, I = a resolves a over a perfect k.
  - Over a local R, R·a is generated by t² or by t³. So the blow-up points are local localisations of the charts A[a/t²] = k[t] and A[a/t³] = k[t, t⁻¹].
  - These are regular, so formally smooth.
  - The ideal cut by a at the origin of k[t] is (t²), which is monomial.
- *A span with the right support that does not resolve.* For the same A, I = A·t² has V(I) = V(a) in Spec A. Its chart at t² is A itself, whose local ring at the singular point is a blow-up point (3.3(b)) and is not regular. So I does not resolve a.

### Examples

The blow-up of the origin of the plane as blow-up points in k(x, y), and the valuation ring that minimality excludes. The cusp resolved inside k(t).

### Dependencies

3.1 uses Mathlib spans. 3.2 uses 3.1 and Mathlib's local subrings. 3.3 uses 3.1 and 3.2. 3.4 uses 1.1, 3.3, Tau Ceti's comparison of regular and formally smooth local algebras, and Mathlib's formal smoothness over perfect fields.

## Layer 4: Colons, multi-Rees algebras and integrally closed large powers

Three facts of commutative algebra used by the envelope and by the last step of 6.6. Each belongs with a layer of IntegralClosureOfIdealsAndReductionsPartII, in the generality stated here, and is stated here because no supplier states it.

### 4.1 Colons

Prove: let A be a domain with fraction field K, and for an A-submodule M of K put (A : M) = {x ∈ K : x·M ⊆ A}.

- (a) If B ⊆ K is a localisation of A (3.2) and M is finitely generated, then B·(A : M) = (B : B·M).
- (b) If A is factorial and M ≠ 0 is finitely generated, then (A : M) = d·A for some d ≠ 0, and (A : (A : M)) = d⁻¹·A, so (A : M)·(A : (A : M)) = A.

This section belongs with IntegralClosureOfIdealsAndReductionsPartII Layer 10, beside its Krull domains.

Locator: OAI26lib, RES/Atlas/PolarIdeals.lean (polar, mem_polar, mul_polar_le, polar_polar_eq), LA/Factorial.lean (mem_map_colon_of_flat).

*Needs:* 3.2; Mathlib `UniqueFactorizationMonoid`.

Route:

1. (a) The inclusion ⊆ is clear. Let M = A·m₁ + ⋯ + A·m_r and x·mᵢ ∈ B for every i. A common d ∈ A, a unit of B, has d·x·mᵢ ∈ A for every i, so d·x ∈ (A : M) and x ∈ B·(A : M).
2. (b) Write mᵢ = aᵢ/b with a common denominator b, so M = b⁻¹·(a₁, …, a_r). Let g be a greatest common divisor of the nonzero aᵢ.
3. Then x = p/q in lowest terms satisfies x·aᵢ ∈ A for all i exactly when q divides g, so (A : (a₁, …, a_r)) = g⁻¹·A and (A : M) = (b/g)·A.
4. Finally (A : d·A) = d⁻¹·A.

**Checks.**

- *A computed colon.* In A = k[x, y] with M = A + A·(x/y) = y⁻¹·(y, x): the greatest common divisor of x and y is 1, so (A : M) = y·A and (A : y·A) = y⁻¹·A, whose product with y·A is A.
- *Factoriality is needed in (b).* Let A = k[x, y, z]/(xz − y²), which is not factorial, and M = A + A·(x/y), with 𝔭 = (y, z).
  - Since x/y = y/z, both y and z multiply x/y into A, so (A : M) ⊇ 𝔭.
  - Conversely, at the height-one prime 𝔭 the valuation has v(y) = 1, v(z) = 2 and v(x) = 0, so v(x/y) = −1. An element u ∉ 𝔭 has v(u·x/y) = −1 and lies outside A.
  - So (A : M) = 𝔭, the ideal of a ruling line of the cone, which is not principal.

### 4.2 Multi-Rees algebras

Prove: let A be a domain with fraction field K, J a finite set, and M_j (j ∈ J) nonzero A-submodules of K. Let A[M_j t_j : j ∈ J] be the subring of the polynomial ring K[t_j : j ∈ J] generated by A and the M_j·t_j.

- (a) It is ℕ^J-graded by degree in the t_j, with degree-d part (∏_j M_j^(d_j))·t^d.
- (b) If R ⊇ A is a local subring of K with R·M_j = R·g_j and g_j ≠ 0 for every j, then R[M_j t_j : j ∈ J] = R[g_j t_j : j ∈ J], a polynomial ring over R in the algebraically independent g_j t_j.

This section belongs with IntegralClosureOfIdealsAndReductionsPartII Layer 6, beside its multi-Rees algebras.

Locator: OAI26lib, RES/Atlas/CoxEnvelope.lean (the multi-Rees charts), CF/RationalExtension.lean (term, homogeneousPart, iSupIndep_homogeneousPart, iSup_homogeneousPart_adjoin).

*Needs:* Mathlib `MvPolynomial` and `DirectSum.Decomposition`.

Route: (a) The generators are homogeneous of degree 0 or a unit vector. Products of homogeneous elements are homogeneous, with the degree-d products spanning (∏_j M_j^(d_j))·t^d. The monomials t^d are linearly independent over K, so the sum is direct. (b) M_j·t_j ⊆ R·g_j t_j and g_j t_j ∈ M_j·t_j. The g_j t_j are algebraically independent over K because the t_j are.

**Checks.**

- *One ideal.* For A = k[x, y] and M = (x, y), the degree-2 part is (x, y)²·t². Over R = k[x, y/x] localised at (x, y/x), R[M t] = R[x t].
- *Principality is needed in (b).* Over R = k[x, y] localised at (x, y), the degree-one part of R[(x, y)t] is (x, y)·t. For any g, the degree-one part of R[g t] is R·g t. Since (x, y)·R is not principal, R[(x, y)t] is not R[g t] for any g.

### 4.3 Stable large powers and normal blow-ups

Prove:

- (a) Let A be a Noetherian ring and 𝔦 an ideal containing a nonzerodivisor. There is N such that (𝔦^(d+m) : 𝔦^m) = 𝔦^d for every d ≥ N and every m ≥ 0.
- (b) Let A be a Noetherian domain with fraction field K and 𝔦 ≠ 0 an ideal. For nonzero g ∈ 𝔦 let A[𝔦/g] be the subring of K generated by A and the x/g, x ∈ 𝔦. If every A[𝔦/g] is integrally closed, then 𝔦^d is integrally closed for every d ≥ N, with N as in (a).

This section belongs with IntegralClosureOfIdealsAndReductionsPartII Layer 6, beside its stability statements.

Locator: OAI26lib, IC (eventually_mem_pow_of_generators), RES/Atlas/NormalCenter.lean (the private lemmas mem_extended_pow and integrallyClosed_large_pow).

*Needs:* IntegralClosureOfIdealsAndReductions §1.1; Mathlib `Ideal.exists_pow_inf_eq_pow_smul` and `reesAlgebra`.

Route:

1. (a) *The torsion of the associated graded ring.* Let G = ⊕ 𝔦ⁿ/𝔦ⁿ⁺¹, a quotient of the Rees algebra, which is Noetherian (Mathlib `reesAlgebra`). Its ideal H of elements killed by a power of G₊ is finitely generated, so it is killed by G₊^c for some c. H is generated by homogeneous elements of degree at most D. Since G is generated by G₁ over G₀, G_m ⊆ G₊^c for m ≥ c, and so H_n = 0 for n ≥ n₁ = D + c.
2. *Artin–Rees.* Let a ∈ 𝔦 be a nonzerodivisor. Mathlib `Ideal.exists_pow_inf_eq_pow_smul` gives c′ with 𝔦ⁿ ∩ a·A ⊆ a·𝔦^(n−c′) for n ≥ c′. So x·a ∈ 𝔦ⁿ⁺¹ implies x ∈ 𝔦^(n+1−c′).
3. *(𝔦ⁿ⁺¹ : 𝔦) = 𝔦ⁿ for n ≥ N = n₁ + c′.* Let x·𝔦 ⊆ 𝔦ⁿ⁺¹. By step 2, x ∈ 𝔦^(n₁). If x ∈ 𝔦^m ∖ 𝔦^(m+1) with n₁ ≤ m < n, then x·𝔦 ⊆ 𝔦^(m+2). So the initial form of x is killed by G₁, hence by G₊, and lies in H_m = 0, a contradiction. So x ∈ 𝔦ⁿ.
4. Induction on m: (𝔦^(d+m) : 𝔦^m) = ((𝔦^(d+1+(m−1)) : 𝔦^(m−1)) : 𝔦) = (𝔦^(d+1) : 𝔦) = 𝔦^d for d ≥ N.
5. (b) Let x be integral over 𝔦^d and g ∈ 𝔦 nonzero. The chart C = A[𝔦/g] has fraction field K, and 𝔦·C = g·C. Dividing an equation of x over 𝔦^d, of degree n, by g^(d·n) shows that x/g^d is integral over C. C is integrally closed, so x/g^d ∈ C = ⋃_m 𝔦^m/g^m, and g^m·x ∈ 𝔦^(d+m) for some m.
6. Take generators g₁, …, g_s of 𝔦 with one m for all of them. Every product of s(m − 1) + 1 generators has some g_i^m as a factor, so 𝔦^(s(m−1)+1)·x ⊆ 𝔦^(d+s(m−1)+1). By (a), x ∈ 𝔦^d.

**Checks.**

- *The nonzerodivisor is needed in (a).* In A = k[ε]/(ε²) with 𝔦 = (ε), (𝔦^(d+1) : 𝔦) = (0 : ε) = (ε), while 𝔦^d = 0 for d ≥ 2.
- *Normal charts are needed in (b).* In A = k[x, y] with 𝔦 = (x², y²):
  - The chart k[x, y, y²/x²] is not integrally closed: it contains (y/x)² but not y/x.
  - For every d ≥ 1, (x^(2d−1)y)² = (x²)^(2d−1)·y² ∈ 𝔦^(2d), so x^(2d−1)y is integral over 𝔦^d.
  - But x^(2d−1)y ∉ 𝔦^d, whose monomials have both exponents even. So no power of 𝔦 is integrally closed.
- *The origin.* For 𝔦 = (x, y) the charts are polynomial rings, and every power is integrally closed (2.1, Checks).

### Examples

A colon on the quadric cone. The Rees algebra of the maximal ideal of the plane. Ratliff–Rush failure for a nilpotent ideal. (x², y²) and its non-normal charts.

### Dependencies

4.1 uses 3.2 and Mathlib's factorial domains. 4.2 uses Mathlib's polynomial rings and gradings. 4.3 uses IntegralClosureOfIdealsAndReductions §1.1 and Mathlib's Artin–Rees lemma and Rees algebras.

## Layer 5: The graded affine statement

This layer states the input GAR_k.

### 5.1 Gradings and finite homogeneous spans

Define: for a finite set J and an algebra A, an *ℕ^J-grading* of A is a family (P_d)_(d ∈ ℕ^J) of subspaces with 1 ∈ P_0, P_d·P_e ⊆ P_(d+e), and A the direct sum of the P_d. For such a grading, a subspace a is a *finite homogeneous span* when a = A·span(s) for a finite set s each of whose elements lies in some P_d. Prove:

- (a) Let L = K(t_j : j ∈ J) be a rational function field over K, with embedding ε : K → L. A *term* is ε(c)·t^d with c ∈ K and d ∈ ℕ^J. A subalgebra B ⊆ L generated by finitely many terms is graded by its homogeneous parts B_d = B ∩ ε(K)·t^d, and B·span(s) is a finite homogeneous span for every finite set s of terms in B.
- (b) Sums and products of finite homogeneous spans are finite homogeneous spans.

Locator: OAI26lib, RES/Graded/Basic.lean (IsGrading, FiniteHomogeneousSpan), CF/RationalExtension.lean (RationalExtension, term, homogeneousPart).

*Needs:* 4.2.

Route: (a) Products of terms are terms, so B is spanned by the terms it contains. The monomials t^d are linearly independent over ε(K), so the sum of the B_d is direct. (b) The products of the homogeneous generators are homogeneous.

**Checks.**

- *J empty.* ℕ^∅ has one element. The only grading is P_0 = A, and every finite span A·span(s) with s ⊆ A is homogeneous.
- *A non-homogeneous ideal.* For A = k[x, y] graded by total degree, (x + y²) is not a finite homogeneous span: it contains x + y² but not its component x.

### 5.2 The statement GAR_k

Define: *GAR_k* is this statement. Let K be a field over k, J a finite set, A ⊆ K a finitely generated k-algebra with fraction field K, (P_d) an ℕ^J-grading of A, and a a nonzero finite homogeneous span such that A is smooth off a (3.4). Then some nonzero finite homogeneous span I resolves a over A (3.4).

GAR_k is a named statement and is never asserted here. For J = ∅ its instances say: every finitely generated k-subalgebra A of a field K with fraction field K that is smooth off a nonzero finitely generated ideal a has a nonzero finitely generated ideal resolving a. That is the affine case of (R)_k, stated in K. So no instance of GAR_k is weaker than the affine resolution problem.

Locator: OAI26lib, RES/Graded/AffineResolution.lean (affine_resolution, for k perfect of prime characteristic and J a finite type), RES/Graded/Basic.lean.

*Needs:* 3.4, 5.1.

**Checks.**

- *The unit span.* For a = A, I = A resolves a. Its blow-up points over A are the local localisations of A, which are formally smooth because A is smooth off A, and the ideal they cut is the unit ideal, which is monomial.
- *The origin of the plane.* For A = k[x, y] ⊆ k(x, y) with the grading by total degree and a = A·x + A·y, I = a resolves a over a perfect k.
  - Its blow-up points are the local rings of the blow-up of the origin (3.3, Checks), which are regular.
  - In the chart k[x, y/x], a becomes (x), which is monomial at the points of the exceptional line x = 0 and the unit ideal elsewhere.
- *The cusp, with J = ∅.* A = k[t², t³] is smooth off a = (t², t³), and I = a resolves a (3.4, Checks), while I = (t²) does not.

### Examples

The trivial grading. The grading of k[x, y] by degree. The origin of the plane and the cusp.

### Dependencies

5.1 uses 4.2. 5.2 uses 3.4 and 5.1.

## Layer 6: Birational atlases and resolving markings

Throughout, k is a field, K a field over k, and ι a finite nonempty set. This layer proves that GAR_k resolves every marking on a birational atlas, through one graded algebra over all charts.

### 6.1 Birational atlases and markings

Define:

- A_i ∨ A_j is the algebra generated by A_i and A_j.
- A family (A_i)_(i ∈ ι) of algebras is a *birational atlas* when each A_i is a finitely generated k-algebra with fraction field K and each inclusion A_i ⊆ A_i ∨ A_j preserves localisations (3.2).
- A family of subspaces (M_i) is *compatible* when (A_i ∨ A_j)·M_i = (A_i ∨ A_j)·M_j for all i and j.
- A *marking* is a compatible family (a_i) with every a_i nonzero, A_i-stable and contained in A_i.

Prove:

- (a) *Local equality.* Let B be an algebra and M, N B-stable subspaces. Then M = N if and only if R·M = R·N for every local algebra R that is a localisation of B.
- (b) Products, sums and powers of compatible families, and the product of a compatible family with a fixed element of K, are compatible. The family (A_i) is a marking.
- (c) Every local localisation of A_i ∨ A_j is a localisation of A_i and of A_j. For a marking (a_i), R·a_i = R·a_j at every such R.

Locator: OAI26lib, RES/Atlas/Basic.lean (IsBirational, Compatible, IsMarking, and the closure lemmas mul, pow, prod, iSup).

*Needs:* 3.1, 3.2.

Route: (a) Let x be in every R·M. Then {b ∈ B : b·x ∈ M} is an ideal contained in no maximal ideal of B, since x ∈ B_𝔪·M; so it is B and x ∈ M. (b) The defining equalities are preserved by these operations. (c) This is the definition of preserving localisations, applied to each inclusion.

**Checks.**

- *The projective line.* In K = k(x), A₀ = k[x] and A₁ = k[x⁻¹] form a birational atlas. Here A₀ ∨ A₁ = k[x, x⁻¹], and its local localisations are local rings of points of k[x] and of k[x⁻¹]. The family (x·k[x], k[x⁻¹]) is a marking, the ideal of the point x = 0.
- *Not an atlas.* (k[x], k[x², x³]) is not a birational atlas: A₀ ∨ A₁ = k[x], and k[x] localised at (x) is not a localisation of k[x², x³] (3.2, Checks).
- *Not compatible.* On the projective line, (x·k[x], (x⁻¹ − 1)·k[x⁻¹]) is not compatible: at the point x = 1, x is a unit while x⁻¹ − 1 is not.

### 6.2 Total-coordinate systems

Define: let (A_i) be a birational atlas and (a_i) a marking. A *total-coordinate system* consists of the following data:

- a finite set J and a family (M_ij)_(i ∈ ι, j ∈ J) of nonzero A_i-stable subspaces, finitely generated over A_i, with (M_ij)_i compatible for each j;
- ∏_j M_ij ⊆ a_i, and ∏_j M_ij a unit for every local algebra R ⊇ A_i for which a_i is a unit;
- indices δ(i) ∈ J with M_i,δ(i) = A_i, 1 ∈ M_l,δ(i) for every l, and A_i ⊆ k[⋂_l M_l,δ(i)].

Prove: if k is perfect and every A_i is smooth off a_i, a total-coordinate system exists.

Locator: OAI26lib, RES/Atlas/CoxSystem.lean (CoxSystem), RES/Atlas/PolarIdeals.lean (exists_coxSystem).

*Needs:* 3.1, 3.2, 3.4, 4.1, 6.1; Tau Ceti `TauCeti.IsRegularLocalRing.uniqueFactorizationMonoid`.

Route:

1. *The data.* For each j choose a finite-dimensional V_j ⊆ A_j with 1 ∈ V_j that generates A_j as a k-algebra. Put D_ij = (A_i : V_j) and F_ij = (A_i : D_ij). Take J = {∗} ⊔ ι ⊔ ι′, with M_i∗ = a_i, M_ij = D_ij, M_ij′ = F_ij and δ(i) = i′.
2. *Nonzero and finitely generated.* D_ij contains a common denominator of V_j. D_ij ⊆ A_i because 1 ∈ V_j, and F_ij ⊆ d⁻¹·A_i for any nonzero d ∈ D_ij. Both are finitely generated because A_i is Noetherian.
3. *Compatible.* At a local localisation R of A_i ∨ A_l, which is a localisation of both (6.1(c)), 4.1(a) gives R·D_ij = (R : V_j) = R·D_lj and then R·F_ij = R·F_lj. Then 6.1(a) gives the equality over A_i ∨ A_l.
4. *Contained in a_i.* D_ij·F_ij ⊆ A_i, so ∏_j M_ij ⊆ a_i.
5. *A unit where a_i is.* Let a_i be a unit for a local R ⊇ A_i, and let S be the localisation of A_i at m_R ∩ A_i.
   - Some element of a_i is a unit of R (3.1(a)), so a_i is a unit for S. Hence S is formally smooth, regular (3.4) and factorial (Tau Ceti `TauCeti.IsRegularLocalRing.uniqueFactorizationMonoid`).
   - By 4.1, S·D_ij = (S : V_j) = d·S and S·F_ij = d⁻¹·S.
   - So ∏_j M_ij is a unit for S, hence for R.
6. *The index δ.* For x ∈ K, x·V_i ⊆ A_i implies x ∈ A_i (as 1 ∈ V_i), and conversely, since V_i ⊆ A_i. So D_ii = A_i and F_ii = A_i. Also D_li ⊆ A_l gives 1 ∈ F_li, and V_i ⊆ F_li by the definition of D_li. So A_i = k[V_i] ⊆ k[⋂_l F_li].

**Checks.**

- *The projective line.* For A₀ = k[x], A₁ = k[y] with y = x⁻¹, V₀ = span{1, x} and V₁ = span{1, y}:
  - D₀₁ = (k[x] : span{1, x⁻¹}) = x·k[x] and F₀₁ = x⁻¹·k[x], with product k[x];
  - over k[x, x⁻¹], D₀₁ and D₁₁ = k[y] both extend to the unit ideal, as compatibility requires.

### 6.3 Total-coordinate envelopes

Define: let J be finite, L = K(t_j : j ∈ J) with embedding ε : K → L, and for a subspace N of K write N·t_j = ε(N)·t_j. For a total-coordinate system, a *total-coordinate envelope* is a pair (B, b), B ⊆ L a finitely generated k-algebra with fraction field L and b a subspace of L, such that:

- B ⊆ S whenever an algebra S of L contains ε(A_i) and every M_ij·t_j for some i;
- t_δ(i) ∈ B for every i;
- if S ⊇ B and t_δ(i)⁻¹ ∈ S, then S contains ε(A_i) and every M_ij·t_j, and S·b = S·ε(a_i);
- every term ε(c)·t^d in B has c ∈ A_i·∏_j M_ij^(d_j), for every i;
- the homogeneous parts of B form an ℕ^J-grading, and b is a nonzero finite homogeneous span;
- B is smooth off b.

Prove: if k is perfect and every A_i is smooth off a_i, every total-coordinate system has a total-coordinate envelope.

Locator: OAI26lib, RES/Atlas/CoxSystem.lean (CoxEnvelope), RES/Atlas/CoxEnvelope.lean (exists_coxEnvelope).

*Needs:* 3.2, 3.4, 4.2, 5.1, 6.1, 6.2; Mathlib `Algebra.FormallySmooth.comp` and `Algebra.FormallySmooth.of_isLocalization`.

Route:

1. *Charts.* R_i = k[ε(A_i), M_ij·t_j : j ∈ J] is the multi-Rees algebra of the M_ij over A_i (4.2). It is generated by finitely many terms, and every term ε(c)·t^d in R_i has c ∈ A_i·∏_j M_ij^(d_j). Also t_δ(i) ∈ R_l, because 1 ∈ M_l,δ(i).
2. *Inverting t_δ(i).* Let R_l ⊆ S with t_δ(i) a unit of S.
   - The generators of A_i lie in V_i ⊆ M_l,δ(i), so they are t_δ(i)⁻¹ times elements of R_l, and ε(A_i) ⊆ S.
   - A_i ∨ A_l ⊆ S, so compatibility carries M_ij·t_j into S·M_lj·t_j ⊆ S, and S·ε(a_i) = S·ε(a_l).
   - So R_i ⊆ S.
3. *Clearing denominators.* Let b′ be a B′-stable subspace, d ∈ B′, and x ∈ S·b′ for every S ⊇ B′ in which d is a unit. Then dⁿ·x ∈ b′ for large n. Otherwise some prime of B′ contains {y ∈ B′ : y·x ∈ b′} and avoids d, and at its localisation x ∉ S·b′.
4. *The envelope.* By step 3, one power t_δ(i)ⁿ carries the finitely many term generators of every R_i into every R_l; call the results s. It also carries a finite set of term generators of every ε(a_i)·R_i into every ε(a_l)·R_l; call the results t. Put B = k[t_δ(i) (i ∈ ι), s, t] and b = B·{t_δ(l)·y : l ∈ ι, y ∈ t}.
5. *The properties.* B ⊆ R_l for every l. If t_δ(i) is a unit of S ⊇ B, then R_i ⊆ S and S·b = S·ε(a_i), by step 2 and the choice of t. The term property holds because B ⊆ R_i.
6. *Grading and fraction field.* B is generated by terms, so its homogeneous parts form a grading and b is a finite homogeneous span (5.1(a)). B[t_δ(i)⁻¹] contains ε(A_i) and the nonzero M_ij·t_j, so L is the fraction field of B. b ≠ 0 because L·b = L·ε(a_i).
7. *B is smooth off b.* Let S be a local localisation of B with b a unit.
   - Since b ⊆ B·(t_δ(i))_i, some t_δ(i) is a unit of S, so S is a localisation of R_i (3.2(c)).
   - S·ε(a_i) = S, so S ∩ ε(K) dominates the localisation R of A_i at ε⁻¹(m_S), a local localisation with a_i a unit. Hence R is formally smooth.
   - ∏_j M_ij is a unit for R (6.2), so each R·M_ij = R·g_j is principal (3.1(b)).
   - S is a localisation of R[M_ij·t_j] = R[g_j t_j], a polynomial ring over R (4.2(b)). So S is formally smooth over R (Mathlib `Algebra.FormallySmooth.of_isLocalization`) and over k (Mathlib `Algebra.FormallySmooth.comp`).

**Checks.**

- *One chart.* For ι = {0} with chart A and marking a, take V₀ generating A. Then D₀₀ = F₀₀ = A and J = {∗, 0, 0′}. The pair B = A[a·t_∗][t₀, t₀′], with b = B·t₀′·ε(a), is an envelope, with n = 0 in step 4: the Rees algebra of a with two further free variables.
- *Clearing.* For B′ = k[x], b′ = x²·k[x], d = x and the element 1: 1 ∈ S·b′ whenever x is a unit of S, and xⁿ·1 ∈ b′ exactly for n ≥ 2.

### 6.4 Total-coordinate centres

Define: for a subspace H of L, a *total-coordinate centre* of H is a marking (I_i) such that I_i ⊆ a_i and I_i = D_i·N_i for a subspace N_i, where D_i = ∏_j M_ij. In addition, for some n and every S containing ε(A_i) and B in which every M_ij·t_j is a unit, S·ε(I_i) = S·ε(D_i)ⁿ⁺¹·H.

Prove: given an envelope (B, b), every nonzero finite homogeneous span H of B has a total-coordinate centre.

Locator: OAI26lib, RES/Atlas/CoxSystem.lean (CoxCenter), RES/Atlas/HomogeneousCenter.lean (exists_coxCenter).

*Needs:* 5.1, 6.1, 6.2, 6.3.

Route:

1. Write H = B·span{ε(c_x)·t^(d_x) : x ∈ s}, with these terms in B. Take n ≥ every d_x(j), and put I_i = D_i·∑_x c_x·∏_j M_ij^(n − d_x(j)).
2. *Contained in a_i.* Each c_x lies in A_i·∏_j M_ij^(d_x(j)) (6.3), so I_i ⊆ A_i·D_iⁿ⁺¹ ⊆ a_i.
3. *A marking.* (I_i) is a marking by 6.1(b), and it is nonzero because some c_x ≠ 0.
4. *The formula.* Where every M_ij·t_j is a unit for S, ε(c·∏_j M_ij^(n−d_j))·∏_j (M_ij·t_j)^(d_j) = ε(D_i)ⁿ·ε(c)·t^d. Summing over x and multiplying by ε(D_i) gives the formula.

**Checks.**

- *The unit span.* For H = B, take the single term 1 with d = 0 and n = 0. Then I_i = D_i, and S·ε(D_i) = S·ε(D_i)·B.

### 6.5 Lifts and descent

Prove, given an envelope (B, b) and a total-coordinate centre (I_i) of a span H:

- (a) *The lift.* Let R ⊇ A_i be a local algebra over which D_i is principal. Choose g_j ∈ M_ij with R·M_ij = R·g_j, and g_δ(i) = 1. Let S be the localisation of R[g_j t_j : j ∈ J] at the preimage of m_R under the retraction g_j t_j ↦ 1. Then:
  - S is local, with S ∩ ε(K) = ε(R);
  - the retraction gives a local φ : S → R with φ∘ε the identity of R;
  - every M_ij·t_j is a unit for S, t_δ(i) is a unit of S, B ⊆ S and S·b = S·ε(a_i);
  - S ⊆ T for every local algebra T dominated by S, containing ε(R), in which every M_ij·t_j and t_δ(i) are units.
- (b) *Principality.* Let S′ ⊆ L be local, containing ε(A_i) and B, with every M_ij·t_j a unit for S′. Then ε(I_i) is principal over S′ if and only if H is. A subspace N of K is principal over S′ ∩ ε(K) if and only if ε(N) is principal over S′.
- (c) *Descent.* Let k be perfect. If H resolves b over B, then I_i resolves a_i over A_i for every i.

Locator: OAI26lib, RES/Atlas/CenterDescent.lean (CoxCenter.resolves, CenterComparison), LA/MonomialIdeal.lean (IsMonomial.of_retract).

*Needs:* 1.1, 3.1, 3.2, 3.3, 3.4, 6.2, 6.3, 6.4; Mathlib `Algebra.FormallySmooth.of_split`.

Route:

1. (a) A quotient u/v of polynomials in the g_j t_j that lies in ε(K) equals u(1)/v(1), with v(1) a unit of R; this gives S ∩ ε(K) = ε(R). Elements outside the localising prime map to units of R, so the retraction extends to φ. The g_j t_j map to 1, so they are units of S. Hence M_ij·t_j ⊆ ε(R)·g_j t_j ⊆ S, and t_δ(i) = g_δ(i)t_δ(i) is a unit. B ⊆ R_i ⊆ S, and S·b = S·ε(a_i) by 6.3.
2. For minimality: such a T contains R[g_j t_j]. The elements of that ring outside the localising prime are units of S, hence of T. So S ⊆ T.
3. (b) Each M_ij·t_j is a unit span for S′, so ε(M_ij) is principal and nonzero over S′, and so is ε(D_i). Then 6.4 gives S′·ε(I_i) = S′·u·H with u ≠ 0. Over the local S′, a nonzero principal span is generated by one of its own elements (3.1(a)), which gives the second statement.
4. (c) *Support.* If a_i is a unit for a local R ⊇ A_i, so is D_i (6.2). In the lift S, b is a unit, hence so is H, as H resolves b, and so is ε(I_i) = ε(D_i)ⁿ⁺¹·H. Applying φ to an equation 1 = ∑ sₖ·ε(yₖ) with yₖ ∈ I_i gives 1 ∈ R·I_i. Conversely I_i ⊆ a_i.
5. *Blow-up points.* Let R be a blow-up point of I_i over A_i. D_i divides the nonzero principal span I_i over the local R, so it is principal (3.1(b)); take the lift S.
6. *S is a blow-up point of H over B.* H is principal over S by (b). Let T ⊇ B be local, with H principal over T and T dominated by S.
   - t_δ(i) is a unit of T, so T contains ε(A_i) and the M_ij·t_j (6.3).
   - Each M_ij·t_j contains a unit of S, which is a unit of T, so it is a unit for T. By (b), ε(I_i) is principal over T.
   - T ∩ ε(K) is local, contains ε(A_i), has I_i principal over it by (b), and is dominated by ε(R). Minimality of R gives ε(R) ⊆ T, and minimality of the lift gives S ⊆ T.
7. *Smoothness.* So S is formally smooth over k, and the ideal of S cut by b, which is S·ε(a_i), is monomial. R is a retract of S by k-algebra maps, so it is formally smooth (Mathlib `Algebra.FormallySmooth.of_split`).
8. *Monomiality.* S is essentially of finite type over k (3.3(d)), hence regular (3.4). The ideal 𝔞 of R cut by a_i has 𝔞·S = S·ε(a_i), which is monomial. By 1.1(c), 𝔞 is monomial.

**Checks.**

- *The lift at the origin of the line.* For the one-chart data A = k[x] with a = x·k[x] (6.3, Checks), D = a. Take R = k[x] localised at (x), g_∗ = x and g₀ = g₀′ = 1.
  - The lift is k[x][x t_∗, t₀, t₀′] localised at the preimage of (x) under x t_∗, t₀, t₀′ ↦ 1.
  - Its intersection with ε(K) is ε(R), as a quotient of polynomials lying in ε(K) is evaluated at 1.
- *The retraction must send g_j t_j to 1.* Localising instead at the preimage of m_R under g_j t_j ↦ 0 puts t_δ(i) = g_δ(i)t_δ(i) in the localising prime. Then t_δ(i) is not a unit, and the envelope gives no equality S·b = S·ε(a_i).

### 6.6 Resolving markings with integrally closed powers

Prove: let k be perfect with GAR_k, (A_i) a birational atlas and (a_i) a marking with every A_i smooth off a_i. There is a marking (I_i) such that, for every i, I_i resolves a_i over A_i and (A_i ∩ A_i·I_i)ⁿ is integrally closed for every n ≥ 1.

Locator: OAI26lib, RES/Atlas/ResolvingCenter.lean (exists_resolving_center), RES/Atlas/NormalCenter.lean (exists_normal_center).

*Needs:* 3.3, 3.4, 4.3, 5.2, 6.1, 6.2, 6.3, 6.4, 6.5; Tau Ceti `TauCeti.IsRegularLocalRing.uniqueFactorizationMonoid`; Mathlib `IsIntegrallyClosed.of_localization_maximal`.

Route:

1. *Resolving.* 6.2 gives a total-coordinate system and 6.3 an envelope (B, b). B is a finitely generated k-algebra with fraction field L, graded by its homogeneous parts, smooth off the nonzero finite homogeneous span b. So GAR_k gives a nonzero finite homogeneous span H resolving b over B. 6.4 gives a total-coordinate centre (I_i) of H, which resolves (a_i) by 6.5(c).
2. *Integrally closed powers.* 𝔦_i = A_i ∩ A_i·I_i = I_i is a nonzero ideal of the Noetherian A_i. Its blow-up points are formally smooth and essentially of finite type, so they are regular (3.4), factorial (Tau Ceti `TauCeti.IsRegularLocalRing.uniqueFactorizationMonoid`) and integrally closed. The local localisations of every chart A_i[𝔦_i/g] are blow-up points (3.3(b)), so every chart is integrally closed (Mathlib `IsIntegrallyClosed.of_localization_maximal`). So 4.3(b) gives N_i with 𝔦_i^d integrally closed for d ≥ N_i.
3. *The power.* Put d = max_i N_i and replace I_i by I_i^d. It is still a marking (6.1(b)). I_i^d is a unit for a local R ⊇ A_i exactly when I_i is, and I_i^d and I_i have the same blow-up points (3.3(c)), so I_i^d resolves a_i. Finally (A_i ∩ A_i·I_i^d)ⁿ = 𝔦_i^(dn) with dn ≥ N_i.

**Checks.**

- *Unit marking.* If every a_i = A_i and every A_i is smooth off A_i, then I_i = A_i is such a marking. Its blow-up points are the local localisations of A_i, and its powers are A_i.
- *Smoothness off a_i is needed.* For the single chart A = k[t², t³] with a = A, no I resolves a. The support clause makes I a unit for the local ring R of A at the singular point. Then R is a blow-up point of I: if S ⊇ A is local and dominated by R, it contains the localisation of A at the singular point, which is R. But R is not formally smooth.

### Examples

The projective line as an atlas, with its total-coordinate system. The envelope of a single chart. The lift at a point of the line.

### Dependencies

6.1 uses 3.1 and 3.2. 6.2 uses 3.1, 3.2, 3.4, 4.1, 6.1 and Tau Ceti's factoriality. 6.3 uses 3.2, 3.4, 4.2, 5.1, 6.1, 6.2 and Mathlib's formal smoothness of polynomial rings and localisations. 6.4 uses 5.1 and 6.1–6.3. 6.5 uses 1.1, 3.1–3.4 and 6.2–6.4, with Mathlib's formal smoothness of retracts. 6.6 uses 3.3, 3.4, 4.3, 5.2, 6.1–6.5, Tau Ceti's factoriality and Mathlib's local criterion for integral closedness.

## Layer 7: Integral schemes inside their function fields

Throughout, X is an integral scheme, separated and of finite type over the field k, with function field K (Mathlib `AlgebraicGeometry.Scheme.functionField`). Germs at the generic point embed Γ(X, U), for U nonempty open, and every O_X,x into K. These images are written as subrings of K.

### 7.1 Centres and realisations

Define:

- For a local subring T of K, a *centre* of T on X is a point x such that T dominates O_X,x (3.2).
- A *realisation* of X consists of the following:
  - a finite nonempty set ι and nonempty affine opens U_i covering X;
  - the algebras A_i ⊆ K, the images of Γ(X, U_i), and the local algebras O_x ⊆ K, the images of the stalks.

Prove:

- (a) Every local subring T ⊆ K containing A_i has a centre in U_i, namely the point of U_i given by the prime m_T ∩ A_i. Centres are unique, X being separated.
- (b) For x ∈ U_i, O_x is a localisation of A_i, and every local localisation of A_i is O_x for exactly one x ∈ U_i. If A_i ⊆ O_x, then x ∈ U_i.
- (c) X has a realisation, and in every realisation (A_i) is a birational atlas over k (6.1).

This section belongs with LocalUniformization Layer 0, beside its domination of local rings, in the generality of an integral separated scheme.

Locator: OAI26lib, RES/Atlas/FunctionField.lean (Realization, Center, Center.unique, exists_center, Center.dominatedBy, Realization.exists_of_separated).

*Needs:* 3.2, 6.1; Mathlib `AlgebraicGeometry.Scheme.functionField` and `AlgebraicGeometry.ext_of_isDominant_of_isSeparated`.

Route:

1. (a) U_i ≅ Spec A_i. The prime m_T ∩ A_i gives a point x of U_i, and the local ring of x is the localisation of A_i there, which T dominates.
2. Two centres x and y give two morphisms Spec T → X through Spec O_X,x and Spec O_X,y. Both restrict on Spec K to the generic point of X. Spec T is integral, so Spec K is dense in it, and X is separated. By Mathlib `AlgebraicGeometry.ext_of_isDominant_of_isSeparated` the two morphisms agree, so x = y.
3. (b) The first two statements are the local rings of Spec A_i. If A_i ⊆ O_x, then O_x has a centre y ∈ U_i by (a). x is also a centre of O_x, so x = y ∈ U_i by uniqueness.
4. (c) X is quasi-compact, so finitely many nonempty affine opens cover it. Each A_i is a finitely generated k-algebra with fraction field K.
5. Let T be a local localisation of A_i ∨ A_j. Its centres in U_i and in U_j agree, at some x ∈ U_i ∩ U_j. Then A_i ∨ A_j ⊆ O_x ⊆ T, and T is a localisation of O_x dominating it (3.2(c)). So T = O_x, which is a localisation of A_i by (b).

**Checks.**

- *The projective line.* ℙ¹_k with the two standard charts realises as (k[x], k[x⁻¹]) in k(x) (6.1, Checks).
- *Separatedness is needed.* On the line with a doubled origin, the two charts both realise as k[x] in k(x). The local ring k[x] localised at (x) has two centres, the two origins. The local ring of the second origin contains the algebra of the first chart, although that origin is not in the first chart.

### 7.2 Ideal sheaves as markings

Prove:

- (a) *Gluing from stalks.* Let (U_i) be an affine open cover of a scheme X. Let 𝔦_i ⊆ Γ(X, U_i) be ideals whose extensions to O_X,x agree for every x ∈ U_i ∩ U_j. Then there is a unique ideal sheaf I with I(U_i) = 𝔦_i.
- (b) For a realisation of X, sending a nonzero ideal sheaf I to the images b_i ⊆ A_i of the I(U_i) is a bijection onto the markings of (A_i). For x ∈ U_i, x ∉ V(I) exactly when b_i is a unit for O_x. Products of ideal sheaves correspond to products of markings.

The gluing (a) belongs with SchemeAndStackFoundations Layer 0, beside its ideal sheaves.

Locator: OAI26lib, AG/IdealSheaf/Gluing.lean (exists_of_stalks_agree), RES/Atlas/IdealSheaves.lean (exists_marking, exists_idealSheaf).

*Needs:* 6.1, 7.1; Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.stalkIdeal_eq_map`, `AlgebraicGeometry.Scheme.IdealSheafData.le_iff_forall_stalkIdeal_le` and `AlgebraicGeometry.Scheme.IdealSheafData.stalkIdeal_eq_bot_iff`.

Route:

1. (a) For an affine open V, let I(V) be the set of sections whose germ at every x ∈ V lies in the common extension of the 𝔦_i with x ∈ U_i. This is an ideal sheaf: membership is local, and it is compatible with basic opens.
2. Over U_i it returns 𝔦_i: an ideal of Γ(X, U_i) consists of the sections whose germs lie in its localisations. Uniqueness: ideal sheaves with the same stalks are equal (Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.le_iff_forall_stalkIdeal_le`).
3. (b) Let I ≠ 0. Each b_i is a nonzero ideal of A_i: I ≠ 0 on the integral X, so no stalk vanishes (Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.stalkIdeal_eq_bot_iff`). At a local localisation R = O_x of A_i ∨ A_j, both R·b_i and R·b_j are the image of I_x (Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.stalkIdeal_eq_map`). So the family is compatible by 6.1(a).
4. Conversely, a marking gives ideals of the Γ(X, U_i). At x ∈ U_i ∩ U_j, O_x is a localisation of A_i ∨ A_j (7.1(b) and 3.2(c)), so compatibility gives O_x·b_i = O_x·b_j. Then (a) glues them.
5. The statement on supports and products is read in the stalks.

**Checks.**

- *A point of the projective line.* The marking (x·k[x], k[x⁻¹]) is the ideal sheaf of the point x = 0, and (x·k[x], x⁻¹·k[x⁻¹]) that of {0, ∞}.
- *Agreement is needed in (a).* On ℙ¹, the ideals x·k[x] and (x⁻¹ − 1)·k[x⁻¹] disagree at the point x = 1, and no ideal sheaf restricts to both (6.1, Checks).

### 7.3 Stalks of a blow-up as blow-up points

Prove: let X have a realisation, I ≠ 0 an ideal sheaf with marking (m_i), and f : Y → X the blow-up of I (Tau Ceti). Let y ∈ Y with f(y) ∈ U_i. The image of O_Y,y in K, through the generic point of the integral Y, is a blow-up point of m_i over A_i. Conversely, every blow-up point of m_i over A_i is the image of O_Y,y for exactly one y ∈ f⁻¹(U_i).

Locator: OAI26lib, RES/Atlas/BlowupStalk.lean (Realization.exists_stalkEquiv_of_blowup), BL/Existence.lean (exists_blowup).

*Needs:* 2.2, 3.3, 7.1, 7.2.

Route:

1. By 2.2(b), Y is integral and f is an isomorphism over a dense open, so K is the function field of Y. Let R be the image of O_Y,y. Then A_i ⊆ R.
2. *Principality.* The canonical Spec R → Y lifts Spec R → X, so m_i·R is principal and nonzero by 2.2(c).
3. *Minimality.* Let S ⊇ A_i be local, with m_i principal over S, and dominated by R. By 2.2(c), Spec S → X has a lift h. The composite of h with Spec R → Spec S is a lift of Spec R → X, so it is the canonical one by uniqueness. As R dominates S, h sends the closed point of Spec S to y, so O_Y,y maps into S and R ⊆ S.
4. *Converse.* Let R be a blow-up point. 2.2(c) gives a lift of Spec R; let y be the image of its closed point. Then R dominates the image of O_Y,y, which is a blow-up point by the first part, and minimality of R gives equality.
5. *Uniqueness of y.* y is a centre of R on the separated Y (7.1(a)).

**Checks.**

- *The origin of the plane.* For X = 𝔸², I = (x, y) and the realisation by A = k[x, y]: the stalks of the blow-up at the points of the chart k[x, y/x] are the local localisations of that chart, which are blow-up points of span{x, y} (3.3, Checks).
- *Off the centre.* For y ∉ f⁻¹(V(I)), the image of O_Y,y is O_f(y). The span m_i is a unit there, and O_f(y) is a blow-up point by 3.3(b) applied to the chart at a unit of m_i.

### Examples

The projective line and the doubled line. The ideal sheaves of 0 and of {0, ∞} as markings. The blow-up of the origin of the plane read in k(x, y).

### Dependencies

7.1 uses 3.2, 6.1 and Mathlib's function field and separatedness. 7.2 uses 6.1, 7.1 and Tau Ceti's stalk ideals. 7.3 uses 2.2, 3.3, 7.1 and 7.2.

## Layer 8: Principalisation and the reduction

### 8.1 Principalisation, given GAR_k

Prove: let k be perfect with GAR_k. Let X be integral, separated and of finite type over k, and a ≠ 0 an ideal sheaf with O_X,x regular for every x ∉ V(a). There is an ideal sheaf I ≠ 0 with V(I) = V(a) whose blow-up f : Y → X has these properties:

- (I_x)ⁿ is integrally closed for every x ∈ X and every n ≥ 1;
- every O_Y,y is regular;
- (f⁻¹a)_y is monomial for every y ∈ Y.

Locator: OAI26lib, RES/Principalization.lean (exists_principalizing_blowup).

*Needs:* 3.4, 6.6, 7.1, 7.2, 7.3; IntegralClosureOfIdealsAndReductionsPartII §5.2; Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.stalkIdeal_comap`.

Route:

1. *The atlas.* Take a realisation of X (7.1) and the marking (b_i) of a (7.2).
2. *A_i is smooth off b_i.* A local localisation R of A_i with b_i a unit is O_x for some x ∈ U_i (7.1(b)), with x ∉ V(a) (7.2(b)). So R is regular, hence formally smooth (3.4).
3. *The centre.* 6.6 gives a marking (m_i) resolving (b_i), with integrally closed powers. 7.2(b) turns it into an ideal sheaf I ≠ 0.
4. *Support.* For x ∈ U_i: x ∉ V(I) exactly when m_i is a unit for O_x, exactly when b_i is (support clause), exactly when x ∉ V(a).
5. *Powers.* I(U_i)ⁿ corresponds to (A_i ∩ A_i·m_i)ⁿ, which is integrally closed. Localisations of integrally closed ideals are integrally closed (IntegralClosureOfIdealsAndReductionsPartII §5.2), so (I_x)ⁿ is.
6. *Stalks of Y.* By 7.3, O_Y,y is isomorphic to a blow-up point R of m_i over A_i. R is formally smooth and essentially of finite type over k (3.3(d)), so it is regular (3.4). The isomorphism carries (f⁻¹a)_y = a_f(y)·O_Y,y (Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.stalkIdeal_comap`) to the ideal of R cut by b_i, which is monomial.

**Checks.**

- *Regular X with a = O_X.* The marking of a is (A_i), and I = O_X works, with f an isomorphism.
- *The cusp.* For X = Spec k[t², t³] and a the ideal of the singular point, the conclusion holds with I = a (2.3, Checks).

### 8.2 The reduction: GAR_k implies (R)_k

Prove: for every perfect field k, GAR_k implies (R)_k.

Locator: OAI26lib, RES/Supported.lean (supported_log_resolution, and the private lemmas combine_marks and integrallyClosed_of_stalk).

*Needs:* 1.3, 2.1, 2.2, 2.3, 8.1; Tau Ceti `AlgebraicGeometry.Scheme.Hom.smooth_of_isRegularLocalRing_stalk`, `AlgebraicGeometry.Scheme.Hom.mem_smoothLocus_of_isRegularLocalRing_stalk`, `AlgebraicGeometry.Scheme.IdealSheafData.stalkIdeal_mul` and `AlgebraicGeometry.Scheme.IdealSheafData.stalkIdeal_comap`; Mathlib `AlgebraicGeometry.Scheme.IdealSheafData.support_comap`.

Route:

1. *Combining the marks.* Put c = a·∏_(b ∈ B) b. Then V(c) = V(a) ∪ ⋃ V(b) = V(a), and every member of {a} ∪ B divides c stalk by stalk (Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.stalkIdeal_mul`). c ≠ 0 because V(c) = V(a) ≠ X.
2. *Principalisation.* 8.1 for c gives I with V(I) = V(c) = V(a) and its blow-up f : Y → X.
3. *The clauses of LR on X.*
   - U = X ∖ V(a) is nonempty, hence dense in the irreducible X.
   - U is smooth over k: its local rings are regular (Tau Ceti `AlgebraicGeometry.Scheme.Hom.mem_smoothLocus_of_isRegularLocalRing_stalk`).
   - f is proper, Y is integral, f⁻¹(U) is dense, and f is an isomorphism over U (2.2(b)).
4. *Y over k.* Y is of finite type over k with regular local rings, so smooth (Tau Ceti `AlgebraicGeometry.Scheme.Hom.smooth_of_isRegularLocalRing_stalk`). It is separated and quasi-compact over k as a proper scheme over the separated and quasi-compact X.
5. *Boundary.* Y ∖ f⁻¹(U) = V(f⁻¹c) (Mathlib `AlgebraicGeometry.Scheme.IdealSheafData.support_comap`). Every stalk of f⁻¹c is monomial (8.1), and the stalks of the f⁻¹b, b ∈ {a} ∪ B, divide it (Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.stalkIdeal_comap`). So 1.3 gives SNC(Y ∖ f⁻¹(U), {f⁻¹b}).
6. *Integral closedness.* (Iⁿ)_x = (I_x)ⁿ is integrally closed for every x, so Iⁿ is integrally closed (2.1).

**Checks.**

- *B empty and X regular.* With a = O_X, c = O_X and the witness of 2.3, Checks.
- *Combining marks.* On 𝔸² with a = (x, y) and B = {(x, y²)}, V(b) = {0} = V(a), and c = (x², xy², xy, y³) has V(c) = {0}. With B = {(x)} instead, the hypothesis V(b) ⊆ V(a) fails, and c = (x², xy) has V(c) = V(x) ≠ V(a).

### Examples

The regular case, the cusp, and combining two marks on the plane.

### Dependencies

8.1 uses 3.4, 6.6, 7.1–7.3, IntegralClosureOfIdealsAndReductionsPartII §5.2 and Tau Ceti's stalk ideals. 8.2 uses 1.3, 2.1–2.3, 8.1, Tau Ceti's comparison of regular with smooth, Tau Ceti's stalk ideals and Mathlib's support of an inverse image.

## Layer 9: Projectivity and the function-field form

### 9.1 H-projective morphisms

Define (Stacks Project, Definition 01W8(2) and Definition 01VW(2)): a morphism f : X → S is *H-projective* when there are n ≥ 0 and a closed immersion X → ℙⁿ_S over S. It is *H-quasi-projective* when there are n ≥ 0 and a quasi-compact immersion X → ℙⁿ_S over S. Prove:

- (a) An H-projective morphism is projective in Tau Ceti's sense (`TauCeti.AlgebraicGeometry.IsProjective`), hence proper.
- (b) Compositions and base changes of H-projective morphisms are H-projective, and closed immersions are H-projective.
- (c) For a ring R, X → Spec R is H-projective if and only if X is projective over R (Tau Ceti `AlgebraicGeometry.Scheme.IsProjectiveOver`).
- (d) Let Y → S be H-projective and X → S separated. Then every morphism f : Y → X over S is H-projective.
- (e) f : X → S is H-projective if and only if, for some finite set I and some g : X → Proj ℤ[x_i : i ∈ I], the morphism (f, g) : X → S × Proj ℤ[x_i : i ∈ I] is a closed immersion. This is the source's strong projectivity.

This section belongs with StableReduction Layer 2, beside its projective morphisms.

Locator: OAI26lib, GEO/Proj/Defs.lean (PSpace, IsProjective, IsQuasiProjective, IsProjective.isProper, isProjective_iff).

*Needs:* Tau Ceti `TauCeti.AlgebraicGeometry.IsProjective`, `TauCeti.AlgebraicGeometry.GradedQuasicoherentAlgebra.isPullback_relativeProjPullbackHom`, `AlgebraicGeometry.Proj.isPullback_baseChange`, `AlgebraicGeometry.Proj.isClosedImmersion_segre`, `AlgebraicGeometry.Scheme.isProjectiveOver_proj`, `AlgebraicGeometry.Scheme.IsProjectiveOver.of_isClosedImmersion` and `AlgebraicGeometry.Scheme.IsProjectiveOver.exists_isClosedImmersion_pi`; Mathlib `AlgebraicGeometry.IsClosedImmersion.of_comp`.

Route:

1. (a) The projective bundle of the free module O_S^(n+1) is the relative Proj of its symmetric algebra, which is pulled back from Spec ℤ. So it is the base change of ℙⁿ_ℤ (Tau Ceti `TauCeti.AlgebraicGeometry.GradedQuasicoherentAlgebra.isPullback_relativeProjPullbackHom`), that is, ℙⁿ_S. The free module is quasi-coherent of finite type, so a closed immersion into ℙⁿ_S is the datum of Tau Ceti's `TauCeti.AlgebraicGeometry.IsProjective`, which implies properness (Stacks Project, Lemma 01W9).
2. (b) Base change: ℙⁿ_S base-changes to ℙⁿ_S′ (Stacks Project, Lemma 01WF). Composition: X ⊆ ℙⁿ_Y and Y ⊆ ℙ^m_Z give X ⊆ ℙⁿ_Z ×_Z ℙ^m_Z. This lies in ℙ^(nm+n+m)_Z by the base change of the Segre embedding over ℤ (Tau Ceti `AlgebraicGeometry.Proj.isClosedImmersion_segre`; Stacks Project, Lemma 01WE). A closed immersion lies in ℙ⁰_S = S.
3. (c) ℙⁿ_(Spec R) = Proj R[x₀, …, xₙ] (Tau Ceti `AlgebraicGeometry.Proj.isPullback_baseChange`), the Proj of the symmetric algebra of Rⁿ⁺¹. It is projective over R (Tau Ceti `AlgebraicGeometry.Scheme.isProjectiveOver_proj`), and so are its closed subschemes (`AlgebraicGeometry.Scheme.IsProjectiveOver.of_isClosedImmersion`). Conversely, Tau Ceti `AlgebraicGeometry.Scheme.IsProjectiveOver.exists_isClosedImmersion_pi` embeds a scheme projective over R in some Proj R[x₀, …, xₙ].
4. (d) Let h : Y → ℙⁿ_S be the closed immersion. (f, h) : Y → X ×_S ℙⁿ_S = ℙⁿ_X composes with the projection to ℙⁿ_S to give h. That projection is separated as a base change of X → S. So (f, h) is a closed immersion (Mathlib `AlgebraicGeometry.IsClosedImmersion.of_comp`).
5. (e) S × Proj ℤ[x_i : i ∈ I] is ℙ^(#I−1)_S for I nonempty and empty for I empty. A morphism into it over S is (f, g) with g its second component.

**Checks.**

- *Projective but not H-projective.* Let S be the disjoint union of points s_n = Spec k, n ≥ 0, and X the disjoint union of the ℙⁿ_k over s_n. X → S is projective in Tau Ceti's sense, with the finite-type module equal to O^(n+1) at s_n. It is not H-projective: a closed immersion into ℙ^N_S would embed every ℙⁿ_k into ℙ^N_k, and an embedding needs n ≤ N.
- *Not proper.* 𝔸¹_k → Spec k is H-quasi-projective and not H-projective, since it is not proper.
- *Empty coordinate set.* For I = ∅, S × Proj ℤ = ∅, so in (e) X must be empty. The empty scheme is H-projective through ∅ → ℙ⁰_S.

### 9.2 The statement (R₀)_k and (R)_k ⇒ (R₀)_k

Define: *(R₀)_k* is this statement. For every integral X projective over k and every nonempty open U ⊆ X smooth over k, there are an integral scheme Y smooth over k and an H-projective, dominant f : Y → X that is an isomorphism over U. The source's Available class is (R₀)_k in universe 0, for perfect k of positive characteristic.

Prove: for every perfect field k, (R)_k implies (R₀)_k.

Locator: OAI26lib, FFR/Spec.lean (Available), FFR/Instance.lean, FFR/Blowup.lean (projective_of_blowup).

*Needs:* 2.2, 2.3, 9.1; Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.isProjectiveOver_blowup` and `TauCeti.AlgebraicGeometry.isRegularLocalRing_stalk_of_smooth`; Mathlib `AlgebraicGeometry.Scheme.IdealSheafData.vanishingIdeal`.

Route:

1. X is proper over k (9.1(a), (c)), so separated and of finite type.
2. Put a = I(X ∖ U). V(a) = X ∖ U ≠ X, so a ≠ 0. For x ∈ U, O_X,x is regular because U is smooth over k (Tau Ceti `TauCeti.AlgebraicGeometry.isRegularLocalRing_stalk_of_smooth`).
3. (R)_k with B = ∅ gives I with V(I) = X ∖ U and f : Y → X, the blow-up. Y is integral and smooth over k, f is proper and an isomorphism over U, and f is dominant since f(Y) ⊇ U is dense.
4. Y is projective over k (Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.isProjectiveOver_blowup`), hence H-projective over Spec k (9.1(c)). So f is H-projective by 9.1(d).

**Checks.**

- *Already smooth.* For X smooth and projective and U = X: a = I(∅) = O_X, so I = O_X, f is an isomorphism, and Y = X.
- *The cusp closed up.* For X the projective closure y²z = x³ of the cusp in ℙ²_k and U its smooth locus, a is the ideal of the cusp. I = a satisfies the conclusion of (R)_k (2.3, Checks), with Y = ℙ¹_k mapping onto X.

### Examples

A projective but not H-projective morphism. The source's strong projectivity. A smooth projective variety as its own model.

### Dependencies

9.1 uses Tau Ceti's projective bundles, the base change of relative Proj and of Proj, the Segre embedding and projectivity over a ring, with Mathlib's cancellation of closed immersions. 9.2 uses 2.2, 2.3, 9.1, Tau Ceti's projectivity of blow-ups and regularity of smooth schemes, and Mathlib's vanishing ideals.

## Layer 10: Consequences

Throughout, k is a perfect field. "Projective over k" is as in Conventions; projective morphisms are H-projective (9.1). Statements 10.2–10.4 are made given (R₀)_k, and 10.5 is made given (R)_k.

### 10.1 Flat monomorphisms and scheme-theoretic images

Prove:

- (a) If j : X → Z is a flat monomorphism, then for every x ∈ X the local homomorphism O_Z,j(x) → O_X,x is an isomorphism.
- (b) Let h : X → P be quasi-compact and u : P′ → P flat. The scheme-theoretic image of the base change of h along u is the base change of the scheme-theoretic image of h (Mathlib `AlgebraicGeometry.Scheme.Hom.image`). If moreover u is a monomorphism and h = u∘h′ for a closed immersion h′, then the image Z of h has Z ×_P P′ = X.
- (c) The scheme-theoretic image of a quasi-compact morphism from an integral scheme is integral, with generic point the image of the generic point.

This section belongs with SchemeAndStackFoundations Layer 0, beside its closed subschemes.

Locator: OAI26lib, FFR/Image.lean (integral_image), FFR/Projective.lean (lift_restrict_iso, preserving).

*Needs:* Mathlib `AlgebraicGeometry.Flat.isIso_of_surjective_of_mono` and `AlgebraicGeometry.Scheme.Hom.image`.

Route:

1. (a) Spec O_X,x → X is a monomorphism: it factors through an affine open V ∋ x, as the Spec of a localisation (a ring epimorphism) followed by an open immersion. So Spec O_X,x → Z is a monomorphism, and it factors through Spec O_Z,z, z = j(x). Hence Spec O_X,x → Spec O_Z,z is a monomorphism.
2. That morphism is also flat, and surjective because a flat local homomorphism is faithfully flat, and quasi-compact because its source is affine. So it is an isomorphism (Mathlib `AlgebraicGeometry.Flat.isIso_of_surjective_of_mono`).
3. (b) The first statement is Stacks Project, Lemma 081I. If u is a monomorphism and h = u∘h′, then X ×_P P′ = X, and the image of the closed immersion h′ is X.
4. (c) The image of a reduced scheme is reduced (Stacks Project, Lemma 056B). Its underlying set is the closure of the irreducible image, so it is irreducible.

**Checks.**

- *The monomorphism is needed in (a).* For k of characteristic ≠ 2, the squaring map 𝔸¹ → 𝔸¹ is flat, and at the origin it gives x ↦ x², which is not an isomorphism of local rings.
- *Flatness is needed in (b).* For h the inclusion of 𝔸¹ ∖ {0} in 𝔸¹, the image is 𝔸¹. Its base change along the origin u : Spec k → 𝔸¹ is a point, while the base change of h is empty, with empty image.

### 10.2 Resolution over the regular locus and through flat monomorphisms

Prove, given (R₀)_k:

- (a) For X integral and projective over k, there are Y integral and smooth over k and f : Y → X H-projective and dominant, an isomorphism over an open U ⊆ X that contains every point with a regular local ring.
- (b) Let Z be integral and projective over k and j : X → Z a flat monomorphism with every O_X,x regular. There are Y integral and smooth over k, f : Y → Z H-projective, and i : X → Y with (i, id_X, f, j) a cartesian square.

Locator: OAI26lib, FFR/Projective.lean (projective, preserving).

*Needs:* 9.2, 10.1; Tau Ceti `AlgebraicGeometry.Scheme.Hom.mem_smoothLocus_of_isRegularLocalRing_stalk`; Mathlib `AlgebraicGeometry.Scheme.Hom.smoothLocus`.

Route:

1. (a) Let U be the smooth locus of X → Spec k (Mathlib `AlgebraicGeometry.Scheme.Hom.smoothLocus`), an open set. It contains every point with a regular local ring (Tau Ceti `AlgebraicGeometry.Scheme.Hom.mem_smoothLocus_of_isRegularLocalRing_stalk`), in particular the generic point, whose local ring is a field. Apply (R₀)_k to U.
2. (b) Take f from (a) for Z. By 10.1(a), j lands in the regular points of Z, hence in U, over which f is an isomorphism. So j factors through f⁻¹(U) ⊆ Y as i, and Y ×_Z X = f⁻¹(U) ×_U X = X.

**Checks.**

- *Smooth X.* For X smooth and projective, U = X, so f is an isomorphism.
- *The regular locus.* With j the inclusion of the regular locus of Z, i is an open immersion onto the part of f⁻¹(U) above it.

### 10.3 Relative forms

Prove, given (R₀)_k:

- (a) Let B be projective over k, u : S → B a flat, quasi-compact monomorphism, X integral with every local ring regular, and f : X → S H-projective. There are Y integral and smooth over k, p : Y → B H-projective, and i : X → Y with (i, f, p, u) a cartesian square.
- (b) In particular, let S = Spec K for a field K, with u : Spec K → B a flat, quasi-compact monomorphism. Then every X integral, H-projective and smooth over K is the fibre over u of some Y integral and smooth over k, H-projective over B.

Locator: OAI26lib, FFR/Relative.lean (projective_closure, relative_modification, relative_model, smooth_model).

*Needs:* 9.1, 10.1, 10.2; Tau Ceti `TauCeti.AlgebraicGeometry.isRegularLocalRing_stalk_of_smooth`.

Route:

1. (a) Let X → ℙⁿ_S be a closed immersion over S. The map ℙⁿ_S → ℙⁿ_B is a base change of u, so it is a flat, quasi-compact monomorphism. Let Z be the scheme-theoretic image of X → ℙⁿ_B.
2. Z is integral (10.1(c)) and H-projective over B, hence projective over k (9.1(b), (c)). Z ×_B S = Z ×_(ℙⁿ_B) ℙⁿ_S = X by 10.1(b), so X → Z is a base change of u, a flat monomorphism.
3. 10.2(b) for Z and X → Z gives Y → Z, and p = Y → Z → B is H-projective (9.1(b)). The two cartesian squares paste.
4. (b) A scheme smooth over a field has regular local rings (Tau Ceti `TauCeti.AlgebraicGeometry.isRegularLocalRing_stalk_of_smooth`).

**Checks.**

- *Trivial base change.* For S = B and u the identity, Z = X. If X is moreover smooth over k, Y = X works.

### 10.4 Models of fields and lifting of valuation-ring points

Prove, given (R₀)_k:

- (a) For a field K essentially of finite type over k, there are X integral, projective and smooth over k and a flat monomorphism Spec K → X over k.
- (b) Let X be H-quasi-projective over k, R a valuation ring and v : Spec R → X. There are Y smooth over k, f : Y → X H-projective, and w : Spec R → Y with f∘w = v.

Locator: OAI26lib, FFR/Field.lean (compactify, projective_field_model, field_model), FFR/Compactify.lean (lift_valuation).

*Needs:* 9.1, 10.1, 10.2; Mathlib `AlgebraicGeometry.IsProper.eq_valuativeCriterion`.

Route:

1. (a) K is a localisation of a finitely generated k-subalgebra A ⊆ K, and K is the fraction field of A. Spec A is closed in some 𝔸ⁿ_k ⊆ ℙⁿ_k. Its scheme-theoretic image X̄ in ℙⁿ_k is integral (10.1(c)) and projective over k, and Spec A = X̄ ∩ 𝔸ⁿ_k is open in X̄ (10.1(b) for the open immersion).
2. Spec K → Spec A is a flat monomorphism, a localisation, so Spec K → X̄ is one too, and Spec K is regular. 10.2(b) gives Y → X̄ and i : Spec K → Y. Here i is a base change of Spec K → X̄, so a flat monomorphism, and Y is projective over k (9.1(b), (c)).
3. (b) Let Z′ ⊆ X be the scheme-theoretic image of v, which is integral (10.1(c)), and Z its closure in ℙⁿ_k. Z is integral and projective over k, and Z′ is open in Z.
4. 10.2(a) gives g : Y → Z, an isomorphism over an open containing the generic point of Z, which is the image of the generic point of Spec R. So Spec Frac(R) → Z lifts to Y. The valuative criterion for the proper g (Mathlib `AlgebraicGeometry.IsProper.eq_valuativeCriterion`) extends the lift to w : Spec R → Y over Z.
5. Put Y′ = g⁻¹(Z′), open in Y and so smooth over k; w lands in Y′. Then f : Y′ → Z′ → X is H-projective, as a base change of g followed by a closed immersion (9.1(b)).

**Checks.**

- *K = k.* X = Spec k = ℙ⁰_k, with the identity of Spec k.
- *The cusp.* For X the cusp y² = x³ in 𝔸²_k, R = k[[t]] and v given by x = t², y = t³: the normalisation f : 𝔸¹ → X, t ↦ (t², t³), with w given by t ↦ t, is a witness. f is finite, hence proper, and 𝔸¹ ↪ X × ℙ¹ through (f, [1 : t]) is an immersion; being proper, it is a closed immersion, so f is H-projective.

### 10.5 Compactification and Jannsen's hypothesis

Define (after Jan16, Definition 4.18) *(RS)_k* as the conjunction of the following:

- *(RS1)_k:* every integral scheme X proper over k has a proper birational morphism X̃ → X with X̃ smooth over k.
- *(RS2)_k:* every affine scheme U smooth and of finite type over k has an open immersion U → X into a scheme X smooth and projective over k, such that X ∖ U is a strict normal crossings support (Tau Ceti `AlgebraicGeometry.Scheme.IsSNCSupport`).

Prove, given (R)_k:

- (a) *Compactification.* Every X integral, smooth and H-quasi-projective over k has a dense open immersion X → Y over k, with Y integral, smooth and projective over k and SNC(Y ∖ X, ∅). In particular Y ∖ X is a strict normal crossings support (1.2(b)).
- (b) (RS1)_k and (RS2)_k hold.

Locator: OAI26lib, FFR/Compactify.lean (smooth_compactify), which compactifies without the boundary clause; Jan16, Definition 4.18 (arXiv v2, pp. 39–40).

*Needs:* 1.2, 2.2, 2.3, 9.1, 10.1; Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.isProjectiveOver_blowup`, `AlgebraicGeometry.Scheme.IsProjectiveOver.sigma`, `TauCeti.AlgebraicGeometry.isRegularLocalRing_stalk_of_smooth` and `AlgebraicGeometry.Scheme.Hom.mem_smoothLocus_of_isRegularLocalRing_stalk`.

Route:

1. (a) Let X → ℙⁿ_k be a quasi-compact immersion, a closed immersion into an open V ⊆ ℙⁿ_k, and let X̄ be the scheme-theoretic image of X in ℙⁿ_k. X̄ is integral (10.1(c)) and projective over k. The open immersion V → ℙⁿ_k is a flat monomorphism, so X̄ ×_(ℙⁿ_k) V = X by 10.1(b): X is open in X̄, and dense, since X̄ is the closure of its image.
2. Put a = I(X̄ ∖ X), which is nonzero. X is smooth, so O_X̄,x is regular for x ∈ X (Tau Ceti `TauCeti.AlgebraicGeometry.isRegularLocalRing_stalk_of_smooth`).
3. (R)_k with B = ∅ gives the blow-up f : Y → X̄. Y is integral and smooth, f is an isomorphism over X, and SNC(Y ∖ f⁻¹(X), {f⁻¹a}) holds, hence SNC(Y ∖ f⁻¹(X), ∅). Y is projective over k (Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.isProjectiveOver_blowup`).
4. (RS1). The non-regular points of X form a closed set: the complement of the smooth locus (Tau Ceti `AlgebraicGeometry.Scheme.Hom.mem_smoothLocus_of_isRegularLocalRing_stalk` and the regularity of smooth schemes). Its vanishing ideal a is nonzero, since the generic point is regular. (R)_k with B = ∅ gives a proper blow-up from a smooth integral X̃ that is an isomorphism over a dense open, hence birational.
5. (RS2). U is Noetherian with regular, hence domain, local rings. So it is the disjoint union of finitely many integral open and closed affine pieces U_i, each closed in some 𝔸ⁿ_k ⊆ ℙⁿ_k, hence H-quasi-projective.
6. (a) gives compactifications Y_i. Their disjoint union is projective over k (Tau Ceti `AlgebraicGeometry.Scheme.IsProjectiveOver.sigma`) and smooth. The condition SNC(D, ∅) is local, so it holds for the union of the boundaries, which is a strict normal crossings support by 1.2(b).
7. *Jannsen's wording.* On a scheme smooth over the perfect k, regular closed subschemes are smooth. A ν-fold intersection of components is cut out locally by ν parameters, so it is smooth of codimension ν, which is the condition of Jan16, Definition 4.18.

**Checks.**

- *Already projective.* For X projective in (a), X̄ = X and a = O_X, so Y = X with empty boundary.
- *(RS1) for regular X.* The non-regular set is empty, a = O_X, and X̃ = X.
- *(RS2) for the line and the torus.* For U = 𝔸¹, X = ℙ¹ with boundary {∞}, one regular point of codimension one. For U = 𝔸¹ ∖ {0}, the boundary is {0, ∞}.

### Examples

Squaring on the line, which is flat and not a monomorphism. The cusp and its normalisation, as a model and as a lift of a valuation-ring point. The line and the torus compactified.

### Dependencies

10.1 uses Mathlib's flat monomorphisms and scheme-theoretic images. 10.2 uses 9.2, 10.1, Tau Ceti's comparison of regular with smooth and Mathlib's smooth locus. 10.3 uses 9.1, 10.1, 10.2 and Tau Ceti's regularity of smooth schemes. 10.4 uses 9.1, 10.1, 10.2 and Mathlib's valuative criterion. 10.5 uses 1.2, 2.2, 2.3, 9.1, 10.1 and Tau Ceti's projectivity of blow-ups, projectivity of coproducts and comparison of regular with smooth.

## Downstream consumers

- *ResolutionInPositiveCharacteristicPartII* (to be filed) proves GAR_k for perfect fields of positive characteristic. It uses the language of Layers 3 and 5. Through 8.2, 9.2 and Layer 10 it concludes (R)_k, (R₀)_k and the consequences without hypothesis.
- *DivisorClassesOnSurfacesOverFiniteFields* names the source's resolution statement in a paragraph on the provenance of its formal statements. That statement is (R)_k of 2.3 over the perfect fields of positive characteristic; it holds given GAR_k by 8.2, and it implies (R₀)_k by 9.2.
- *Roadmaps that could cite this one.* LogicAndDefinabilityInNumberTheoryPartII takes RS(𝔽₂) as a hypothesis in its Conventions; that hypothesis is (RS)_k of 10.5 at k = 𝔽₂, which follows from (R)_𝔽₂.

## Scope and ownership

This roadmap owns:

- monomial ideals of regular local rings, simple normal crossings with monomials and their comparison with strict normal crossings divisors, and monomial stalks (Layer 1);
- integrally closed ideal sheaves, blow-ups in Rees-chart form, log resolutions and the statement (R)_k (Layer 2);
- spans, localisations, domination, blow-up points, smoothness off a subspace and resolving, inside a field (Layer 3);
- colons by finitely generated modules, the grading of multi-Rees algebras, stable large powers and powers with normal charts (Layer 4);
- gradings, finite homogeneous spans and the statement GAR_k (Layer 5);
- birational atlases, markings, total-coordinate systems, envelopes and centres, lifts and descent, and resolving markings given GAR_k (Layer 6);
- centres and realisations of integral separated schemes, ideal sheaves as markings, gluing of ideals from stalks, and stalks of blow-ups as blow-up points (Layer 7);
- principalisation given GAR_k and the implication GAR_k ⇒ (R)_k (Layer 8);
- H-projective and H-quasi-projective morphisms, the statement (R₀)_k and the implication (R)_k ⇒ (R₀)_k (Layer 9);
- flat monomorphisms and scheme-theoretic images under flat base change, and the consequences of (R₀)_k and (R)_k, with (RS)_k (Layer 10).

Stated elsewhere and used here, not restated:

- IntegralClosureOfIdealsAndReductions: the integral closure of an ideal (1.1).
- IntegralClosureOfIdealsAndReductionsPartII: integral closure and localisation (5.2).

Statements belonging with suppliers. Several sections are general statements whose natural home is a supplier's layer. No supplier states them, and each is planned here in the generality stated, with a sentence saying where it belongs:

- 1.2 and 1.3 belong with SchemeAndStackFoundations Layer 4;
- 3.3 belongs with LocalUniformization Layer 2;
- 4.1 belongs with IntegralClosureOfIdealsAndReductionsPartII Layer 10;
- 4.2 and 4.3 belong with IntegralClosureOfIdealsAndReductionsPartII Layer 6;
- 7.1 belongs with LocalUniformization Layer 0;
- 7.2(a) and 10.1 belong with SchemeAndStackFoundations Layer 0;
- 9.1 belongs with StableReduction Layer 2.

Not in this roadmap:

- the route of GAR_k, which is ResolutionInPositiveCharacteristicPartII's;
- characteristic zero, which is ResolutionOfSingularitiesCharacteristicZero's and WeightedResolutionCharacteristicZero's;
- non-integral schemes, non-perfect fields, regular centres, sequences of blow-ups, functoriality and strict transforms;
- models over a curve: a geometrically connected smooth projective variety over the function field of a curve, with a smooth projective model over the curve of the right dimension. Its route needs the geometric connectedness of the model through p_*O_Y = O_B and a count of dimensions. It is the first statement of the Part II beyond GAR_k.

Where the characteristic enters. No section here uses the characteristic. Perfectness enters through 3.4 (regular and formally smooth local algebras) and through the smoothness of regular schemes in 8.2, 10.2 and 10.5. The factoriality used in 1.1, 6.2 and 6.6 is that of all regular local rings. The source states each link in prime characteristic only. It proves the factoriality it needs by flatness of Frobenius, and it hands the characteristic to GAR_k. So GAR_k over a perfect field of any characteristic gives (R)_k over that field. No section bounds the dimension.

Nearby objects.

- ResolutionOfSingularitiesCharacteristicZero resolves in characteristic zero by a sequence of blow-ups in smooth centres. An invariant chooses the centres, and canonicity glues them. Its §6.2 compactifies with simple normal crossings boundary in characteristic zero, through the projective closure of its §6.1; 10.5(a) is the same statement given (R)_k, with the projective closure obtained from 10.1.
- Here there is one blow-up and no invariant. Agreement on overlaps comes from one graded algebra containing all charts (Layer 6), and the blow-up is described by its local rings in the function field (7.3).
- LocalUniformization is local along valuations; its blow-ups are the local blow-ups at a valuation, while 3.3 describes all points of a blow-up inside K.
- The published resolution theorems in positive characteristic, for surfaces and threefolds, are AdicCoefficientsAndComparisonsPartII §§0.11 and 0.12 and LogicAndDefinabilityInNumberTheoryPartII §1.3b. They bound the dimension. (R)_k bounds none, and in dimension above three it is open in the published literature.
- SchemeAndStackFoundations §4.19 states de Jong's alterations, which are not birational.

Comparison with the source. OAI26lib, an unrefereed, machine-written Lean library that was not built here, contains closed terms for GAR_k in positive characteristic and, from it, for (R)_k, (R₀)_k and the consequences. Nothing in this roadmap rests on those terms. Its theorems are implications, and their routes are written here. The differences from the source are these:

- (R)_k is stated with Tau Ceti's blow-ups, and 2.2 identifies them with the source's.
- Projectivity of the modification comes from Tau Ceti's projectivity of blow-ups and from 9.1(d). The source uses relative ampleness of a twist instead.
- The monomial descent of 6.5 counts prime factors, where the source argues through cotangent spaces.
- The compactification 10.5 carries the boundary condition, which the source omits.

## Exact supplier contracts

### From Mathlib

- `AlgebraicGeometry.Scheme.IdealSheafData` with products and powers, `AlgebraicGeometry.Scheme.IdealSheafData.support`, `AlgebraicGeometry.Scheme.IdealSheafData.comap`, `AlgebraicGeometry.Scheme.IdealSheafData.vanishingIdeal` and `AlgebraicGeometry.Scheme.IdealSheafData.support_comap` (`Mathlib/AlgebraicGeometry/IdealSheaf/Basic.lean`, `Mathlib/AlgebraicGeometry/IdealSheaf/Functorial.lean`): ideal sheaves, their supports and inverse images (Layers 2, 7, 8, 9).
- `AlgebraicGeometry.Scheme.Hom.image` (`Mathlib/AlgebraicGeometry/IdealSheaf/Subscheme.lean`): the scheme-theoretic image (10.1).
- `AlgebraicGeometry.Scheme.functionField` (`Mathlib/AlgebraicGeometry/FunctionField.lean`) and `AlgebraicGeometry.ext_of_isDominant_of_isSeparated` (`Mathlib/AlgebraicGeometry/Morphisms/Separated.lean`): the function field and uniqueness of centres (7.1).
- `AlgebraicGeometry.Flat.isIso_of_surjective_of_mono` (`Mathlib/AlgebraicGeometry/Morphisms/FlatMono.lean`): a flat, quasi-compact, surjective monomorphism is an isomorphism (10.1).
- `AlgebraicGeometry.IsClosedImmersion.of_comp` (`Mathlib/AlgebraicGeometry/Morphisms/ClosedImmersion.lean`): cancellation of closed immersions against a separated morphism (9.1).
- `AlgebraicGeometry.IsProper.eq_valuativeCriterion` (`Mathlib/AlgebraicGeometry/ValuativeCriterion.lean`): the valuative criterion of properness (10.4).
- `AlgebraicGeometry.Scheme.Hom.smoothLocus` (`Mathlib/AlgebraicGeometry/Morphisms/Smooth.lean`): the smooth locus, open (10.2).
- `Algebra.FormallySmooth`, `Algebra.FormallySmooth.of_split`, `Algebra.FormallySmooth.of_perfectField`, `Algebra.FormallySmooth.of_isLocalization` and `Algebra.FormallySmooth.comp` (`Mathlib/RingTheory/Smooth/`): formal smoothness of retracts, of field extensions of a perfect field, of localisations and of composites (3.4, 6.3, 6.5).
- `IsRegularLocalRing`, `Ideal.toCotangent`, `UniqueFactorizationMonoid`, `IsIntegrallyClosed.of_localization_maximal`: regular local rings, cotangent spaces, factorial domains and the local criterion for integral closedness (Layers 1, 4, 6).
- `Ideal.exists_pow_inf_eq_pow_smul` and `reesAlgebra` (`Mathlib/RingTheory/Filtration.lean`, `Mathlib/RingTheory/ReesAlgebra.lean`): Artin–Rees and the Rees algebra (2.2, 4.3).
- `MvPolynomial`, `DirectSum.Decomposition`, `Subalgebra`, `Submodule.span`, `LocalSubring`, `PerfectField`: polynomial rings, gradings, subalgebras and spans of a field, local subrings and their domination order, and perfect fields.

### From Tau Ceti

- Blow-ups: `AlgebraicGeometry.Scheme.IdealSheafData.blowup`, `AlgebraicGeometry.Scheme.IdealSheafData.blowupToBase`, `AlgebraicGeometry.Scheme.IdealSheafData.isPullback_blowupChart`, `AlgebraicGeometry.Scheme.IdealSheafData.existsUnique_comp_blowupToBase_eq_of_isEffectiveCartier`, `AlgebraicGeometry.Scheme.IdealSheafData.isEffectiveCartier_comap_blowupToBase`, `AlgebraicGeometry.Scheme.IdealSheafData.isIntegral_blowup`, `AlgebraicGeometry.Scheme.IdealSheafData.isProper_blowupToBase_of_isLocallyNoetherian`, `AlgebraicGeometry.Scheme.IdealSheafData.isIso_blowupToBase_restrict_compl_support` and `AlgebraicGeometry.Scheme.IdealSheafData.isProjectiveOver_blowup` (`TauCeti/AlgebraicGeometry/Blowup/`): the blow-up, its Rees charts and universal property, integrality, properness, the isomorphism off the centre, and projectivity over a ring (2.2, 7.3, 9.2, 10.5).
- Stalk ideals: `AlgebraicGeometry.Scheme.IdealSheafData.stalkIdeal`, `AlgebraicGeometry.Scheme.IdealSheafData.stalkIdeal_eq_map`, `AlgebraicGeometry.Scheme.IdealSheafData.stalkIdeal_mul`, `AlgebraicGeometry.Scheme.IdealSheafData.stalkIdeal_pow`, `AlgebraicGeometry.Scheme.IdealSheafData.stalkIdeal_comap`, `AlgebraicGeometry.Scheme.IdealSheafData.le_iff_forall_stalkIdeal_le` and `AlgebraicGeometry.Scheme.IdealSheafData.stalkIdeal_eq_bot_iff` (`TauCeti/AlgebraicGeometry/IdealSheaf/Stalk.lean`) (Layers 2, 7, 8).
- Normal crossings: `AlgebraicGeometry.Scheme.SNCData`, `AlgebraicGeometry.Scheme.SNCData.exists_stalkIdeal_eq_span` and `AlgebraicGeometry.Scheme.IsSNCSupport` (`TauCeti/AlgebraicGeometry/NormalCrossings/`): strict normal crossings divisors and their local equations (1.2, 10.5).
- Regular local rings: `TauCeti.IsRegularLocalRing.uniqueFactorizationMonoid`, `TauCeti.IsRegularLocalRing.quotient_span_singleton` and `TauCeti.IsRegularLocalRing.span_singleton_isPrime_of_notMem_sq` (`TauCeti/RingTheory/RegularLocalRing/`) (1.1, 1.2, 1.3, 6.2, 6.6).
- Regular and smooth: `TauCeti.formallySmooth_of_isRegularLocalRing`, `TauCeti.IsRegularLocalRing.of_formallySmooth`, `TauCeti.AlgebraicGeometry.isRegularLocalRing_stalk_of_smooth`, `AlgebraicGeometry.Scheme.Hom.mem_smoothLocus_of_isRegularLocalRing_stalk` and `AlgebraicGeometry.Scheme.Hom.smooth_of_isRegularLocalRing_stalk` (`TauCeti/RingTheory/`, `TauCeti/AlgebraicGeometry/Morphisms/Smooth/Regular.lean`) (3.4, 8.2, 9.2, Layer 10).
- Projectivity: `TauCeti.AlgebraicGeometry.IsProjective`, `TauCeti.AlgebraicGeometry.GradedQuasicoherentAlgebra.isPullback_relativeProjPullbackHom`, `AlgebraicGeometry.Proj.isPullback_baseChange`, `AlgebraicGeometry.Proj.isClosedImmersion_segre`, `AlgebraicGeometry.Scheme.IsProjectiveOver`, `AlgebraicGeometry.Scheme.isProjectiveOver_proj`, `AlgebraicGeometry.Scheme.IsProjectiveOver.of_isClosedImmersion`, `AlgebraicGeometry.Scheme.IsProjectiveOver.exists_isClosedImmersion_pi` and `AlgebraicGeometry.Scheme.IsProjectiveOver.sigma` (`TauCeti/AlgebraicGeometry/Morphisms/Projective.lean`, `TauCeti/AlgebraicGeometry/RelativeProj/`, `TauCeti/AlgebraicGeometry/ProjectiveSpectrum/`) (9.1, 9.2, 10.5).

### From TauCetiRoadmap.IntegralClosureOfIdealsAndReductions

- 1.1 the integral closure of an ideal, and integrally closed ideals (2.1, 4.3, and the integral closedness clauses of 2.3, 6.6 and 8.1).

### From TauCetiRoadmap.IntegralClosureOfIdealsAndReductionsPartII

- 5.2 integral closure commutes with localisation, and integral closedness is local (2.1, 8.1).

## References

- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math, folder lean/OAI, commit 25d68c0, 2026. Machine-written, unrefereed, Apache-2.0; read as text. Module paths and declarations per section.
- [Jan16] U. Jannsen, *Hasse principles for higher-dimensional fields*, arXiv:0910.2803v2; Annals of Mathematics 183 (2016). Definition 4.18, pp. 39–40 of arXiv v2.
- [Stacks] The Stacks Project, chapter Morphisms of Schemes: Definition 01VW (H-quasi-projective), Definition 01W8 (projective and H-projective), Lemma 01W9 (H-projective implies projective), Lemma 01WE (composition), Lemma 01WF (base change), Lemma 081I (scheme-theoretic image and flat base change) and Lemma 056B (the image of a reduced scheme).
