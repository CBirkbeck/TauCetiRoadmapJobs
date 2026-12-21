# Roadmap: resolution in positive characteristic, part II: the graded affine theorem from simultaneous refinement and resolving centres

**Summary.** This roadmap serves two end goals that the planned roadmap DivisorClassesOnSurfacesOverFiniteFields states given named inputs: for smooth projective schemes of dimension at most two over a finite field, line-bundle classes span the Frobenius-fixed part of ℓ-adic H²(1); for abelian varieties over a global function field, Ш is finite and the rank and leading-coefficient formula holds. It reaches them through ResolutionInPositiveCharacteristic, which reduces log resolution by one blow-up over a perfect field k of positive characteristic, the input of that roadmap, to one graded affine statement GAR_k about finitely generated algebras inside a field. This roadmap derives GAR_k, for every perfect field k of prime characteristic p, from two named statements: simultaneous refinement SR_k and resolving centres RC_k. It never asserts either of them, and no statement bounds the dimension or uses schemes.

The objects live inside one field K over k. A *weight* of a k-subalgebra A ⊆ K is a log valuation of K with real values together with a leading-part map and homogeneous components, the real shadow of a multigrading. A *marked algebra* is a finitely generated A with fraction field K, a weight, finitely many homogeneous generators and a nonempty set of marks, smooth off the ideal the marks generate. Its *centred valuations* are log valuations x of K with values in the infinitesimals of the hyperreal field 𝕍 and x ≤ 0 on A; the weight *tilted* by x is f ↦ W(f) + x(lead f). A *valuation family* assigns to every centred x a log valuation between the tilt and the weight, equal to the weight at depth zero.

The headline theorems:

- *The graded affine theorem* (9.2). For every perfect field k of prime characteristic, SR_k and RC_k together imply GAR_k: if A ⊆ K is a finitely generated k-algebra with fraction field K, (P_d) an ℕ^J-grading of A with J finite, and a a nonzero finite homogeneous span such that A is smooth off a, then some nonzero finite homogeneous span resolves a over A.
- *The finite frame cover* (8.3). Given SR_k, every marked algebra over a perfect field k of prime characteristic has a valuation family whose values are common maxima of finitely many tilted and refined values and which finitely many Cartier frames cover.
- *Ideal values* (8.4). If the values of a valuation family are common maxima in this sense, every residual value is, after multiplication by a positive integer, the difference of the maxima of x over two finite lists of homogeneous elements.
- *Weights of multigradings* (2.2). For J finite, the elements of the pieces of an ℕ^J-grading of A ⊆ K are exactly the elements of A homogeneous for some weight of A.

Neighbours. ResolutionInPositiveCharacteristic supplies GAR_k, smoothness off a subspace and resolving. LocalFieldsRamificationPartII, DerivedDeRhamCohomology, DefectOfValuedFields and SaturationAndQuantifierElimination receive general sections this roadmap uses: the graded ring of a valuation with Gauss valuations, p-bases of rings, valuation p-bases, and embeddings of countable ordered groups into saturated divisible ones. ResolutionInPositiveCharacteristicPartIII and ResolutionInPositiveCharacteristicPartV prove SR_k and RC_k from this roadmap's objects.

Layer guide. Layer 1 fixes log valuations, the value field 𝕍 and tropical bound pairs. Layer 2 builds weights from gradings. Layer 3 treats Cartier frames, orthogonality and log volume. Layer 4 treats formal motions, their contraction and words, and Layer 5 orbit families. Layer 6 states SR_k. Layer 7 defines marked algebras, centred valuations and tilts, Layer 8 valuation families, their finite cover given SR_k and ideal values, and Layer 9 states RC_k and proves the graded affine theorem.

## Conventions

- **Fields and universes.** k is a field and K a field over k. Algebras are k-subalgebras of K (Mathlib `Subalgebra k K`) and subspaces are k-subspaces (Mathlib `Submodule k K`). k, K, the algebras and every index set of a statement lie in one universe. n = trdeg(K/k) (Mathlib `Algebra.trdeg`). p is the characteristic of k, assumed prime where a statement says so.
- **Log valuations.** For a commutative ring R and a linearly ordered abelian group Γ written additively, a *log valuation* of R with values in Γ is a map v : R → Γ ∪ {⊥} with v(0) = ⊥, v(1) = 0, v(xy) = v(x) + v(y) and v(x + y) ≤ max(v(x), v(y)). It is the negative of an additive valuation, and it is exactly a Mathlib `Valuation R (WithZero (Multiplicative Γ))`; no new carrier is introduced. Larger values mean larger absolute values. Witness: on ℚ with Γ = ℤ the p-adic log valuation is v(x) = −ord_p(x), so v(p) = −1 < 0 = v(1) and v(1 + p) = 0 = max(v(1), v(p)), while the additive valuation has ord_p(p) = 1. On a field v(x) = ⊥ only for x = 0.
- **Comparisons.** v is *trivial on k* when v(c) = 0 for every nonzero c ∈ k. For a subset S, v ≤ w *on S* means v(f) ≤ w(f) for every f ∈ S, and v = w on S likewise.
- **The value field.** 𝕍 is Mathlib's `Hyperreal`: the germs of real sequences along the ultrafilter `hyperfilter ℕ`, an ordered field containing ℝ. An element a ∈ 𝕍 is *infinitesimal* when |a| < r for every real r > 0, equivalently when its archimedean class `ArchimedeanClass.mk a` is positive. A log valuation has infinitesimal values when its values at nonzero elements are infinitesimal.
- **Monomials.** For z ∈ (K^×)^I and a ∈ ℤ^I, z^a = ∏ z_i^(a_i); ⟨a, w⟩ = Σ a_i·w_i; 1_i is the i-th unit vector. For a finite tuple x = (x_1, …, x_r) of K the *p-monomials* are x^e = ∏ x_i^(e_i) with 0 ≤ e_i < p.
- **Characteristic.** Where p enters, it enters through p-bases. Statements of Layers 1, 2 and 7 and of 4.1, 4.6, 4.7, 5.1, 5.2, 6.1 and 8.4 assume nothing on the characteristic; 3.1–3.6, 4.3–4.5 and 5.3 assume only p prime and char K = p; perfectness of k enters in 3.3, 4.2, 8.2, 8.3 and 9. The generators of a marked algebra p-span it because k = k^p, a p-basis chosen among them at a smooth point has n entries, being a separating transcendence basis over the perfect k (8.2), shifts lift through a p-basis and P-th powers have no Taylor coefficients below order P (4.2, 4.5). The inductions are on formulas (1.5, 8.4), on words and on the Taylor order (4.3, 5.1); none is on the dimension or on an order of vanishing.
- **Named statements and routes.** SR_k (6.2) and RC_k (9.1) are named statements, defined here and never asserted; a statement made "given SR_k" is an implication. A route is complete from what is stated unless it is marked *outline*: an outline names its steps and their inputs, and the formal library OAI26lib carries the remaining detail.
- **Reading the library.** OAI26lib is the formal library of the repository openai/math at commit 25d68c0, read as text; nothing in it was built. Module paths are under lean/OAI, with these short names: G = AlgebraicGeometry/Resolution/Graded; S = AlgebraicGeometry/Resolution/Simultaneous; LV = RingTheory/LogValuation; FR = RingTheory/Frobenius; VF = RingTheory/ValueField. Its value field is an opaque copy of the germ ring of real sequences along `hyperfilter ℕ` with the same order, which is Mathlib's `Hyperreal`.
- **Sections added to suppliers.** Five general sections, used here and by the later parts of the resolution series, are new sections at the ends of layers of this roadmap's suppliers, stated under Exact supplier contracts (below). The *Needs:* lines cite each by the supplier layer it ends, and the routes cite them by these titles and clause letters:
  - *graded rings of valuations*, LocalFieldsRamificationPartII §5.7 (end of Layer 5): the graded ring of a valuation, Gauss valuations and the graded inequality, clauses (a)–(c);
  - *countable ordered groups in saturated groups*, SaturationAndQuantifierElimination §3.5 (end of Layer 3);
  - *p-bases of rings*, DerivedDeRhamCohomology §0.27 (end of Layer 0), clauses (a)–(g);
  - *valuation p-bases*, DefectOfValuedFields §2.7 (end of Layer 2), clauses (a)–(d);
  - *valuation p-bases of function fields*, DefectOfValuedFields §8.5 (end of Layer 8).

## Layer 1: Log valuations with hyperreal values

Log valuations, the hyperreal value field and its countable cuts, the realisation of valuation rings by infinitesimal log valuations, agreement of comparable valuations on independent symbols, and tropical bound pairs.

### 1.1 Log valuations

Log valuations are those of the Conventions. Prove, for a k-subalgebra A ⊆ K with fraction field K and log valuations v, w of K with values in Γ (OAI26lib, LV/Basic.lean: LogValuation; LV/Subalgebra.lean: LeOn):

- (a) if v = w on A, then v = w on K;
- (b) if v ≤ 0 on A, then v is trivial on k;
- (c) if v ≤ w on A and w is trivial on k, then v is trivial on k.

*Needs:* Mathlib `Valuation`, `IsFractionRing`.

Route: (a) every element of K is f/g with f, g ∈ A and g ≠ 0, and v(f/g) = v(f) − v(g). (b) For nonzero c ∈ k both c and c⁻¹ lie in A, so v(c) ≤ 0 and −v(c) = v(c⁻¹) ≤ 0. (c) v(c) ≤ w(c) = 0 and v(c⁻¹) ≤ 0, so v(c) = 0.

**Checks.**

- *Sign.* The log valuation −ε·ord_t on k(t), for a positive infinitesimal ε ∈ 𝕍, takes the value −ε at t and ε at 1/t, and it is ≤ 0 on k[t]; the additive t-adic valuation ord_t is ≥ 0 there instead.
- *(b) needs k ⊆ A.* On K = ℚ(t) with k = ℚ, the p-adic log valuation is ≤ 0 on ℤ[t], which does not contain 1/p, and it is not trivial on ℚ: v(p) = −1.

### 1.2 The value field 𝕍 and countable cuts

Prove (OAI26lib, VF/Ultrapower.lean: UltrapowerSpec, ValueField; VF/Embedding.lean: realizes_countable_cut, exists_embedding, exists_infinitesimal_embedding):

- (a) The ordered additive group of 𝕍, as a structure in the language of ordered groups (SaturationAndQuantifierElimination §3.1), is the ultrapower of the ordered group ℝ along `hyperfilter ℕ`, and it is ℵ₁-saturated.
- (b) For countable subsets L and U of 𝕍 with every element of L below every element of U, some a ∈ 𝕍 satisfies L < a < U.
- (c) Every countable linearly ordered abelian group has an injective order-preserving homomorphism into 𝕍 all of whose values are infinitesimal.

*Needs:* SaturationAndQuantifierElimination §§0.4 and 3.1; SaturationAndQuantifierElimination Layer 3 (countable ordered groups in saturated groups, the section this roadmap adds at the end of that layer); Mathlib `Hyperreal`, `Filter.Germ`, `hyperfilter`.

Route: (a) Mathlib defines `Hyperreal` as the germ ring of real sequences along `hyperfilter ℕ`, with the order of germs; as an ordered group this is the ultraproduct structure of SaturationAndQuantifierElimination §0.4 for the constant family ℝ, after identifying the operations and the order germ by germ. The language of ordered groups is countable and `hyperfilter ℕ` is nonprincipal, so §0.4 there gives ℵ₁-saturation. (b) and (c) are clauses (i) and (iii) of *countable ordered groups in saturated groups* for the nontrivial divisible ordered abelian group 𝕍, which is the additive group of an ordered field.

**Checks.**

- *A countable cut.* For L = {0} and U = {1/m : m ≥ 1}, the germ ε of the sequence (1/m) is a positive infinitesimal and satisfies L < ε < U. No real number does, so (b) fails for ℝ.
- *A non-archimedean group.* ℤ² ordered lexicographically embeds by (a, b) ↦ a·ε + b·ε², with values infinitesimal: a·ε + b·ε² > 0 exactly when a > 0, or a = 0 and b > 0, because |b·ε²| < ε. It has no order-preserving embedding into ℝ, whose subgroups are archimedean.

### 1.3 Valuation rings as infinitesimal log valuations

Prove (OAI26lib, LV/Center.lean: LogValuation.exists_dominating; G/MarkedAlgebra/Basic.lean: exists_dominating):

- (a) Let O be a valuation ring of K whose value group is countable. Then there is a log valuation x of K with values in 𝕍, infinitesimal values and O = {f ∈ K : x(f) ≤ 0}: x is minus the composite of the valuation of O with an embedding of its value group as in 1.2(c).
- (b) If trdeg(K/k) is finite, the value group of every valuation ring O ⊇ k of K has rational rank at most trdeg(K/k) and is countable. So every such O is {x ≤ 0} for a log valuation x of K as in (a), trivial on k.

*Needs:* 1.1, 1.2; LocalFieldsRamificationPartII §5.3; Mathlib `ValuationSubring`, `ValuationSubring.valuation`.

Route: (a) The value group Γ_O, written additively, embeds into the infinitesimals of 𝕍 by an injective order-preserving ι (1.2(c)); put x(f) = −ι(ν(f)) for the additive valuation ν of O and x(0) = ⊥. Then x(f) ≤ 0 exactly when ν(f) ≥ 0, that is f ∈ O. (b) O ⊇ k makes the valuation trivial on k, since k^× ⊆ O^×. The Abhyankar inequality of LocalFieldsRamificationPartII §5.3 for K over the trivially valued k bounds the rational rank by trdeg(K/k). A torsion-free abelian group of finite rational rank r embeds into ℚ^r, so it is countable. Trivial on k by 1.1(b).

**Checks.**

- *The t-adic ring.* For K = k(t) and O = k[t] localised at (t), x(f) = −ε·ord_t(f) works: x(t) = −ε ≤ 0 and x(1/t) = ε > 0. The real-valued −ord_t has the same valuation ring but is not infinitesimal: its value at t is −1.
- *Rank two.* On k(s, t) the composite valuation with values (1, 0) at s and (0, 1) at t in ℤ² lexicographic becomes x(s) = −ε and x(t) = −ε², by the embedding of 1.2's Checks; a real-valued x cannot have this valuation ring.

### 1.4 Agreement on independent symbols

For a log valuation v of a commutative ring with values in Γ, gr_v and the principal symbols are those of *graded rings of valuations*, clause (a), in the log convention: the degree-γ piece is {v ≤ γ}/{v < γ}. Prove (OAI26lib, LV/AbhyankarExtension.lean: eq_of_independent_symbols_on): let B be a commutative k-algebra that is the total ring of fractions of a k-subalgebra S, and v, u log valuations of B trivial on k with v ≤ u on S. If x_1, …, x_r ∈ S have v(x_i) = u(x_i), their v-symbols are algebraically independent over k, and trdeg_k gr_u B ≤ r, then v = u on B.

For B = K and S = A this is the case used in 8.3: if m ≤ u on A, u is trivial on k, and m = u at y_1, …, y_r ∈ A whose principal symbols in gr_m K are algebraically independent over k, with r ≥ trdeg_k gr_u K, then m = u (m is trivial on k by 1.1(c)).

*Needs:* 1.1; LocalFieldsRamificationPartII Layer 5 (graded rings of valuations, the section this roadmap adds at the end of that layer).

Route: Since v ≤ u on S, the identity of S induces a graded k-algebra map gr_u S → gr_v S, sending the class of s in {u ≤ γ}/{u < γ} to its class in {v ≤ γ}/{v < γ}. It sends the u-symbols of the x_i to their v-symbols, which are algebraically independent, so the u-symbols are algebraically independent. gr_u S embeds in gr_u B, a domain (clause (a)), of transcendence degree at most r, so the u-symbols are a transcendence basis of gr_u S. A k-algebra map from a domain that sends a transcendence basis to algebraically independent elements is injective: a nonzero element of its kernel satisfies a relation over the basis of least degree, whose constant term is nonzero and maps to zero. Injectivity in degree u(s) says v(s) = u(s) for every s ∈ S, and elements of B are s/t with t ∈ S a nonzerodivisor, so v = u on B.

**Checks.**

- *The bound r ≥ trdeg is needed.* On A = k[s, t] let u be the degree log valuation, u(s) = u(t) = 1, and v the monomial log valuation with v(s) = 1 and v(t) = 1/2, v(Σ a_ij s^i t^j) = max{i + j/2 : a_ij ≠ 0}. Then v ≤ u on A and v(s) = u(s) with v-symbol of s transcendental, so r = 1, but trdeg_k gr_u k(s, t) = 2 and indeed v(t) = 1/2 ≠ 1 = u(t).
- *Equality case.* With r = 2 and y = (s, t) the hypothesis v(t) = u(t) fails for that v; for v = u every hypothesis holds and the conclusion is trivial.

### 1.5 Tropical bound pairs and common-maximum formulas

Let E be a linearly ordered ℚ-vector space (for instance 𝕍), X a set, Y ⊆ X, P a set of functions X → E (the *parameters*) and (m_i, g_i)_(i ∈ I) pairs of functions X → E (the *entries*). Define the *tropical bound pairs* on Y for P and the entries as the least relation on pairs of functions X → E that contains (0, 0), (q, q) for q ∈ P and every (m_i, g_i), and is closed under these rules (OAI26lib, S/CommonMax.lean: TropicalBounds, CommonMax):

- sums and maxima: (f, f′) and (h, h′) give (f + h, f′ + h′) and (max(f, h), max(f′, h′));
- nonnegative rational multiples: (f, f′) gives (q·f, q·f′) for rational q ≥ 0;
- negation of coincident pairs: (f, f) gives (−f, −f);
- weakening on Y: (f, f′) gives (h, h′) whenever h ≤ f and f′ ≤ h′ on Y.

A function f has a *common-maximum formula* when (f, f) is a tropical bound pair. Prove:

- (a) *Substitution.* Let P′ and (m′_j, g′_j) be other parameters and entries. If every q ∈ P has a common-maximum formula and every (m_i, g_i) is a tropical bound pair for P′ and the (m′_j, g′_j), then every tropical bound pair for P and the (m_i, g_i) is one for P′ and the (m′_j, g′_j) (OAI26lib, S/CommonMax.lean: TropicalBounds.rebase).
- (b) *Closure.* Common-maximum formulas are closed under differences, minima and all rational multiples. A tropical bound pair on Y is one on every subset of Y, and pairs that agree on Y with a tropical bound pair are tropical bound pairs.

*Needs:* nothing beyond the libraries (Mathlib `LinearOrder`, `IsOrderedAddMonoid`, `Module`).

Route: (a) Induction on the derivation of the pair: each rule is available for the new data, and the generators are covered by hypothesis. (b) f − h is f + (−h), min(f, h) = −max(−f, −h), q·f for q < 0 is −((−q)·f); restriction and agreement are weakening.

**Checks.**

- *Absolute values.* With X = E = 𝕍 and P = {identity}, |x| = max(x, −x) and max(x, 0) have common-maximum formulas.
- *Products are not formulas.* With the same data and no entries, x ↦ x² has none. By induction on the rules, every derived pair (f, f′) has between it on Y a function φ, f ≤ φ ≤ f′, built from 0 and x by sums, maxima, rational multiples and negation; such a φ is positively homogeneous, φ(2x) = 2·φ(x). A formula for x² on Y = 𝕍 would give 4 = φ(2) = 2·φ(1) = 2.
- *Negation is only for coincident pairs.* With no parameters and the single entry (0, 1) of constant functions, every derived pair (f, f′) has f ≤ f′ on Y, so (0, −1), the negation of the entry, is never derived; (−1, 0) is, by weakening (0, 0).

### Examples

The t-adic log valuation with infinitesimal values and its real-valued counterpart; ℤ² lexicographic inside the infinitesimals of 𝕍; the monomial valuation with weights (1, 1/2) below the degree valuation; |x| as a common maximum.

### Dependencies

1.1 uses Mathlib valuations and fraction fields. 1.2 uses SaturationAndQuantifierElimination §§0.4 and 3.1 and the section *countable ordered groups in saturated groups* added to its Layer 3. 1.3 uses 1.1, 1.2 and LocalFieldsRamificationPartII §5.3. 1.4 uses 1.1 and the section *graded rings of valuations* added to LocalFieldsRamificationPartII Layer 5. 1.5 uses nothing beyond the libraries.

## Layer 2: Weights of multigradings

A weight replaces a multigrading by one real degree, with leading parts and homogeneous components extended to the whole fraction field.

### 2.1 Weights

Define: a *weight* of a k-subalgebra A ⊆ K consists of (OAI26lib, G/Weight/Basic.lean: Weight, Weight.Homogeneous)

- a log valuation W of K with values in 𝕍, trivial on k, whose values at nonzero elements are real;
- a multiplicative map lead : K → K with lead 0 = 0, lead 1 = 1 and lead c = c for c ∈ k;
- k-linear maps f ↦ f_d of K, one for each d ∈ 𝕍,

such that for all f, g ∈ K, f ≠ 0, and d, e ∈ 𝕍: f_(W(f)) = lead f; f_d = 0 when W(f) < d; (lead f)_d is lead f if d = W(f) and 0 otherwise; (lead f · g)_d = lead f · g_(d − W(f)); and for f ∈ A: every f_d lies in A, (f_e)_d is f_e if e = d and 0 otherwise, and f is the sum of finitely many of its components f_d. An element f is *homogeneous* when lead f = f.

API:

- lead is idempotent and W(lead f) = W(f); for f ≠ 0, W(f − lead f) < W(f).
- 0, 1, the elements of k, products and inverses of nonzero homogeneous elements, and the components f_d of elements f ∈ A are homogeneous; a nonzero component f_d of f ∈ A has W(f_d) = d.
- For nonzero f ∈ A, W(f) is the largest d with f_d ≠ 0 and lead f = f_(W(f)); a homogeneous f ∈ A is its own component of degree W(f).
- Homogeneous elements of one degree d, with 0, form a k-subspace of K.
- *Leading part of a sum.* If W(y_l) ≤ W(Σ y_l) for every l, then lead(Σ y_l) is the sum of the lead y_l over the l with W(y_l) = W(Σ y_l).
- *Uniqueness.* Two weights of A with the same components on A coincide. On A, W and lead are read off the components; on K = Frac A they follow by multiplicativity, and the components of b⁻¹, for b ∈ A nonzero, are fixed by the rule for (lead f · g)_d applied to b·b⁻¹ = 1, degree by degree downwards from W(b⁻¹), each degree after finitely many steps because the weights of the components of b are real.

*Needs:* 1.1; Mathlib `Hyperreal`, `Subalgebra`, `MonoidWithZeroHom`.

**Checks.**

- *Largest degree leads.* For A = k[t] graded by degree and its weight (2.2), W(t + t²) = 2 and lead(t + t²) = t². The reading by the lowest degree would give 1 and t, and would contradict f_d = 0 for W(f) < d at d = 2.
- *Components on K are infinite.* In the same weight, 1/(1 + t) has W = −1, lead = 1/t and components (−1)^(m−1)·t^(−m) in every degree −m, m ≥ 1: finiteness of the components holds on A only.
- *The trivial weight.* W = 0 on K^×, lead the identity, f_0 = f and f_d = 0 for d ≠ 0 satisfy every axiom, for every A; every element is homogeneous.

### 2.2 Weights from gradings

For a commutative monoid M, an *M-grading* of A is a family (P_m)_(m ∈ M) of k-subspaces of K with 1 ∈ P_0, P_m·P_n ⊆ P_(m+n) and A the direct sum of the P_m; for M = ℕ^J this is ResolutionInPositiveCharacteristic §4.1. Prove (OAI26lib, G/Weight/HahnEmbedding.lean: Weight.exists_of_multigrading):

- (a) Let M have an injective additive map χ : M → ℝ, and A ⊆ K have fraction field K and an M-grading (P_m). There is a weight W of A with W(f) = χ(m) for nonzero f ∈ P_m, whose homogeneous elements of A are exactly the elements of the P_m: f lies in some P_m if and only if f ∈ A and f is homogeneous.
- (b) For J finite, A ⊆ K with fraction field K and an ℕ^J-grading (P_d) of A, there is a weight W of A such that f lies in some P_d exactly when f ∈ A and f is homogeneous. This is (a) for M = ℕ^J and χ(d) = Σ d_j·r_j, with reals r_j linearly independent over ℚ.
- (c) A commutative monoid M has an injective additive map to ℝ if and only if it is cancellative, n·a = n·b implies a = b for n ≥ 1, and M has at most the cardinality of ℝ. So (a) covers ℤ^J for J finite and the finitely supported functions J → ℕ or J → ℤ for |J| ≤ |ℝ|.

*Needs:* 2.1; ResolutionInPositiveCharacteristic §4.1; LocalFieldsRamificationPartII Layer 5 (graded rings of valuations, the section this roadmap adds at the end of that layer); Mathlib `HahnSeries`, `HahnSeries.orderTop`, `HahnSeries.leadingCoeff`, `OrderDual`, `Module.Free.exists_linearMap_injective_of_lift_rank_lt`, `Real.rank_rat_real`.

Route (outline): (a) Let H be the field of Hahn series with coefficients in K and exponents in the order dual of 𝕍, so that the largest exponent leads. Send f ∈ P_m to f·t^(χ(m)) and extend additively. This is k-linear on A, the P_m being independent; multiplicative, as P_m·P_n ⊆ P_(m+n) and χ is additive; and injective, as χ is. It extends to a k-algebra map φ : K → H. Put W(f) = the leading exponent of φ(f), lead f = its leading coefficient and f_d = the coefficient of φ(f) at d. On A, φ(f) = Σ_m f_m·t^(χ(m)) with f_m the pieces, so the elements of the P_m are homogeneous, and an f ∈ A with lead f = f is its own leading piece. This is the graded-domain clause of *graded rings of valuations* (b), in the log convention (W is minus the valuation there), extended to K by φ. (b) ℝ has dimension the continuum over ℚ, so finitely many ℚ-independent reals exist and χ is injective. (c) If χ is injective and additive, M is cancellative, torsion-free and of cardinality at most |ℝ|. Conversely, its group of differences is torsion-free, its divisible hull is a ℚ-vector space of dimension at most |ℝ| = dim_ℚ ℝ, and it embeds ℚ-linearly into ℝ.

**Checks.**

- *Two variables.* For A = k[s, t] graded by bidegree and χ(a, b) = a + b·√2, W(s + t) = √2 and lead(s + t) = t, so s + t is not homogeneous, as it lies in no P_d.
- *Injectivity is needed.* With χ(a, b) = a + b, the same recipe gives W(s) = W(t) = 1 and lead(s + t) = s + t: s + t is homogeneous for that weight but lies in no P_d, so the equivalence of (b) fails.
- *J empty.* ℕ^∅ = {0}, the grading is P_0 = A, and the weight is the trivial weight of 2.1.

### 2.3 Homogeneous generators

Prove: if A is finitely generated over k, W is a weight of A and m is a finite set of nonzero homogeneous elements of A, then some finite set G ⊇ m ∪ {1} of nonzero homogeneous elements of A generates A as a k-algebra (OAI26lib, G/Weight/HahnEmbedding.lean: Weight.exists_homogeneous_generators).

*Needs:* 2.1; Mathlib `Algebra.FiniteType`, `Algebra.adjoin`.

Route (outline): take the nonzero components of finitely many algebra generators, together with 1 and m. Each generator is the sum of its finitely many components, which lie in A.

**Checks.**

- *A component that is needed.* For A = k[t] with the degree weight and m = {t²}, the generator 1 + t has components 1 and t, and G = {1, t, t²} generates A; G = {1, t²} does not, as k[t²] ≠ k[t].

### Examples

The degree weight on k[t], the bidegree weight on k[s, t] with an irrational ratio, the trivial weight, and generators by components.

### Dependencies

2.1 uses 1.1. 2.2 uses 2.1, ResolutionInPositiveCharacteristic §4.1, the graded-domain clause of the section *graded rings of valuations* added to LocalFieldsRamificationPartII Layer 5, and Mathlib's Hahn series. 2.3 uses 2.1.

## Layer 3: Cartier frames, orthogonality and log volume

Throughout, p is prime and K has characteristic p. p-bases of K are Tau Ceti's `TauCeti.IsPBasis`: families whose p-monomials form a basis of K over the subfield K^p.

### 3.1 Cartier coefficients and Cartier frames

For a finite p-basis x = (x_1, …, x_r) of K, every f ∈ K is uniquely Σ_e c_e^p·x^e over the exponents e with 0 ≤ e_i < p, and the *Cartier coefficients* are C_e(f) = c_e: the p-th roots of the coordinates of f in `TauCeti.IsPBasis.basis`. For rings this is the notion of *p-bases of rings*. Prove: each C_e is additive, C_e(a^p·f) = a·C_e(f), and C_e(x^(e′)) is 1 for e = e′ and 0 otherwise (OAI26lib, FR/PBasis.lean: IsPBasis, IsPBasis.coeff).

Define: let K have finite transcendence degree n over k and A ⊆ K be a k-subalgebra. A *denominator* for (A, x) is d ∈ K with d·C_e(f) ∈ A for all f ∈ A and all e. A *Cartier frame* of A is a p-basis x = (x_1, …, x_n) of K with every x_i ∈ A, together with a nonzero denominator d ∈ A for (A, x) (OAI26lib, S/CartierFrame/Basic.lean: CartierFrame; S/CartierFrame/Denominators.lean: CartierFrame.IsDenominator).

API, for a Cartier frame (x, d) of A:

- d·a is a denominator for every a ∈ A;
- if d²·f ∈ A, then d²·C_e(f) ∈ A for every e (write f = d^(−p)·(d^(p−2)·d²·f));
- if f^p ∈ A, then d·f ∈ A (f = C_0(f^p));
- the x_i are nonzero.

*Needs:* Tau Ceti `TauCeti.IsPBasis`, `TauCeti.IsPBasis.basis`, `TauCeti.IsPIndependent.ne_zero`, `TauCeti.pMonomial`; Mathlib `frobenius`, `Algebra.trdeg`.

**Checks.**

- *n = 0.* If K is algebraic over a perfect k and A = K, the empty family is a p-basis (K is perfect), C_∅(f) = f^(1/p), and (∅, 1) is a Cartier frame.
- *A polynomial ring.* For A = k[t] with k perfect, x = (t) and f = Σ a_i t^i, C_e(f) = Σ_(i ≡ e mod p) a_i^(1/p)·t^((i−e)/p) ∈ A, so d = 1 is a denominator.
- *A denominator is needed.* For p = 2, A = k[t², t³] and x = (t³), a p-basis of k(t) in A: C_0(t²) = t ∉ A, so d = 1 fails, while every C_e(t^m), m ≠ 1, is a power of t and d = t² works.

### 3.2 Orthogonality and adapted pairs

Define: for a log valuation g of K with values in Γ, a finite tuple x of K is *orthogonal for g* when g(c_e^p·x^e) ≤ g(Σ_(e′) c_(e′)^p·x^(e′)) for every family (c_e) of K and every e (OAI26lib, LV/OrthogonalPMonomials.lean: OrthogonalPMonomials). A Cartier frame (x, d) is orthogonal for g when x is, and a pair (m, g) of log valuations of K is *adapted* to it when the frame is orthogonal for g and m(d) = g(d) (OAI26lib, S/CartierFrame/Basic.lean: CartierFrame.Orthogonal, CartierFrame.IsAdaptedPair).

API:

- For a p-basis x, orthogonality for g is equivalent to g(C_e(f)^p·x^e) ≤ g(f) for all f and e, and to the p-monomials of x forming a valuation basis of K over K^p (DefectOfValuedFields §0.3) for the valuation −g. In height one it is the valuation p-basis of PadicDifferentialEquationsAndRigidCohomology §RD.0.48.
- Orthogonality is invariant under reindexing and under multiplying an entry by a nonzero p-th power.

*Needs:* 3.1; DefectOfValuedFields §0.3.

**Checks.**

- *A coordinate and its translate.* For K = k(t), p = 2 and the t-adic log valuation g = −ord_t, x = (t) is orthogonal: the values −2·ord_t(c_0) and −2·ord_t(c_1) − 1 of the two terms differ in parity, so they never cancel. x = (1 + t) is not: 1 + (1 + t) = t has value −1, below the value 0 of both terms.

### 3.3 Principal symbols of orthogonal tuples

Prove: let m be a log valuation of K trivial on k. A tuple of nonzero elements of K orthogonal for m has p-independent principal symbols in gr_m K, and if k is perfect these symbols are algebraically independent over k (OAI26lib, LV/GradedPRank.lean: OrthogonalPMonomials.independent_principalSymbol, OrthogonalPMonomials.algebraicIndependent).

*Needs:* 3.2; DefectOfValuedFields Layer 2 (valuation p-bases, the section this roadmap adds at the end of that layer); DerivedDeRhamCohomology Layer 0 (p-bases of rings, the section this roadmap adds at the end of that layer); LocalFieldsRamificationPartII Layer 5 (graded rings of valuations, the section this roadmap adds at the end of that layer).

Route: orthogonality says that the p-monomials are valuation independent over K^p for −m, which by *valuation p-bases* (a) is p-independence of the principal symbols in gr_m K. gr_m K is a domain of characteristic p containing k in degree 0, since m is trivial on k; a p-independent family of a ring is algebraically independent over every perfect subfield (*p-bases of rings* (a)).

**Checks.**

- *The t-adic symbol.* For K = k(t) and m = −ord_t, gr_m K = k[τ, τ⁻¹] with τ the symbol of t, of degree −1. The symbol τ of the orthogonal x = (t) is p-independent and transcendental; for the non-orthogonal pair (t, 1 + t) the symbol of 1 + t is 1, a p-th power, and the pair of symbols is not p-independent.

### 3.4 Log volume of a change of p-basis

Let x be a p-basis of K of length N, ∂_1, …, ∂_N the derivations of K with ∂_i(x_j) = δ_ij (Tau Ceti `TauCeti.IsPBasis.coordDerivation`), and v a log valuation of K with values in Γ. For a p-basis y of length N, the Jacobian J_x(y) = det(∂_j y_i) is nonzero (*p-bases of rings* (b)). Define the *log-volume change* λ_v(x, y) = v(J_x(y)) + Σ_i v(x_i) − Σ_i v(y_i), and say x has *volume bound* b ∈ Γ when λ_v(x, y) ≤ b for every p-basis y of length N (OAI26lib, S/CartierFrame/Jacobian.lean: logVolumeChange, LogVolumeBound). Prove:

- (o) λ_v(x, x) = 0 and λ_v(x, y) + λ_v(y, z) = λ_v(x, z), so a volume bound is ≥ 0.
- (i) If derivations D_1, …, D_N of K and c_j, w_i ∈ Γ satisfy v(D_j f) + c_j ≤ v(f) for all f, v(x_i) ≤ w_i, and v(det(D_j x_i)) ≥ Σ_i w_i − Σ_j c_j − b, then x has volume bound b.
- (ii) If x has volume bound b, then v(C_e(f)^p·x^e) ≤ v(f) + N(p − 1)·b for all f and e.
- (iii) x has volume bound 0 if and only if x is orthogonal for v.

*Needs:* 3.1, 3.2; DerivedDeRhamCohomology Layer 0 (p-bases of rings, the section this roadmap adds at the end of that layer); Tau Ceti `TauCeti.IsPBasis.coordDerivation`; Mathlib `Matrix.det`, `Derivation`.

Route: (o) the chain rule for Jacobians. (i) For a p-basis y, D_j = Σ_k D_j(x_k)·∂_k (*p-bases of rings* (b)), so det(D_j y_i) = J_x(y)·det(D_j x_k); every term of det(D_j y_i) has value at most Σ v(y_i) − Σ c_j, so λ_v(x, y) ≤ Σ v(x_i) − Σ w_i + b ≤ b. (ii) If ∂_i f ≠ 0, replacing x_i by f gives a p-basis with Jacobian ∂_i f, so v(∂_i f) + v(x_i) ≤ v(f) + b. By induction on the largest |e| with C_e(f) ≠ 0, which is at most N(p − 1), every term has v(C_e(f)^p·x^e) ≤ v(f) + |e|_max·b: for e_i ≥ 1, C_(e−1_i)(∂_i f) = e_i·C_e(f) with e_i a unit of 𝔽_p and ∂_i f of smaller degree; the term e = 0 is f minus the others, and b ≥ 0 by (o). (iii) ⇒ is (ii) for b = 0. ⇐: x_i·∂_i f = Σ_e e_i·C_e(f)^p·x^e has value at most v(f) by orthogonality, and det(∂_j x_i) = 1, so (i) applies with D = ∂, c_j = w_j = v(x_j) and b = 0.

**Checks.**

- *The t-adic line.* For K = k(t), v = −ord_t and x = (t): y = (1 + t) gives J = 1 and λ = 0 + (−1) − 0 = −1; y = (t^(p+1)) gives J = t^p and λ = −p − 1 + (p + 1) = 0. For x = (1 + t) and y = (t), J = 1 and λ = 0 + 0 − (−1) = 1 > 0, so (1 + t) has no volume bound 0, as (iii) and 3.2's Check require.

### 3.5 Homogeneous tuples are orthogonal for the weight

Prove: let W be a weight of a k-subalgebra A ⊆ K. A p-independent tuple of homogeneous elements of K is orthogonal for W; likewise, for a power P of p, a tuple of homogeneous elements whose P-monomials (exponents below P) are independent over K^P has no cancellation among the terms c_e^P·x^e (OAI26lib, G/Weight/BasisShift.lean: orthogonalPMonomials_of_homogeneous).

*Needs:* 2.1, 3.2; Tau Ceti `TauCeti.IsPIndependent`.

Route: let D be the largest W(c_e^p·x^e) and E the set of e attaining it. The degree-D component of Σ c_e^p·x^e is Σ_(e ∈ E) lead(c_e)^p·x^e (2.1: f_D = lead f when W(f) = D and 0 when W(f) < D), which is nonzero by p-independence. So W(Σ c_e^p·x^e) ≥ D. The same argument with P in place of p gives the second clause.

**Checks.**

- *Homogeneity is needed.* For K = k(s, t), p = 2 and the degree weight, (s, t) is orthogonal. The p-basis (s + t², t) is not: (s + t²) + t²·1 = s has weight 1, below the weight 2 of both terms.

### 3.6 Homogeneous denominators

Prove, for a weight W of A and a p-basis x of K with homogeneous entries (OAI26lib, G/Weight/BasisShift.lean: exists_homogeneous_denominator):

- (a) the Cartier coefficients of a homogeneous element are homogeneous;
- (b) if a ∈ A is a denominator for (A, x) and a ∉ q for an ideal q of A, then some homogeneous a′ ∈ A ∖ q is a denominator for (A, x).

*Needs:* 2.1, 3.1, 3.5.

Route: (a) For f homogeneous, the terms of f = Σ C_e(f)^p·x^e of largest weight have degree-W(f) component Σ_(e ∈ E) lead(C_e(f))^p·x^e (3.5), which is f; uniqueness of the expansion gives C_e(f) = lead(C_e(f)) for e ∈ E and C_e(f) = 0 otherwise. (b) For homogeneous f ∈ A, C_e(f) is homogeneous by (a), so the components of a·C_e(f) ∈ A are the a_D·C_e(f), and they lie in A. By additivity a_D·C_e(f) ∈ A for every f ∈ A, the components of f lying in A. Some component a_D of a = Σ a_D is not in q.

**Checks.**

- *The cusp.* For p = 2, A = k[t², t³] with the degree weight and x = (t³), the denominator t² + t³ is not homogeneous; its components t² and t³ are both homogeneous denominators, and for q = (t³)·k[t] ∩ A, which contains t³ but not t², the component t² lies outside q.

### Examples

The Cartier expansion over k[t] and over the cusp with p = 2; t and 1 + t for the t-adic valuation, as orthogonality, as symbols and as log volume; (s, t) and (s + t², t) for the degree weight.

### Dependencies

3.1 uses Tau Ceti's p-bases of fields. 3.2 uses 3.1 and DefectOfValuedFields §0.3. 3.3 uses 3.2 and the sections *valuation p-bases* (DefectOfValuedFields Layer 2), *p-bases of rings* (DerivedDeRhamCohomology Layer 0) and *graded rings of valuations* (LocalFieldsRamificationPartII Layer 5). 3.4 uses 3.1, 3.2, *p-bases of rings* and Tau Ceti's coordinate derivations. 3.5 uses 2.1 and 3.2. 3.6 uses 2.1, 3.1 and 3.5.

## Layer 4: Formal motions

Formal motions are infinite-order Hasse–Schmidt derivations of K whose components preserve A. This layer constructs shifts along p-bases, relates their contraction of a valuation to orthogonality, grades them by a weight, and bounds words of graded motions.

### 4.1 Formal motions, shifts, contraction and cutoffs

Define, for a k-subalgebra A ⊆ K (OAI26lib, S/FormalMotion/Basic.lean: FormalMotion, FormalMotion.taylor, FormalMotion.IsShift, FormalMotion.Contracts; S/FormalMotion/Cutoff.lean: FormalMotion.IsAlgebraic, FormalMotion.HasCutoff):

- A *formal motion* of A is a k-algebra map σ : K → K[[T]], σ(f) = Σ_j σ_j(f)·T^j, with σ_0 the identity and σ_j(A) ⊆ A for every j: an infinite-order Hasse–Schmidt derivation of K over k (JetSchemesAndArcSpaces §0.2) whose components preserve A. σ_1 is a k-derivation of K.
- For a family x of K, σ is a *shift of x_i by q* when σ(x_i) = x_i + q·T and σ(x_l) = x_l for l ≠ i.
- For a log valuation m of K with values in Γ and c ∈ Γ, σ *contracts m at cost c* when m(σ_j f) + j·c ≤ m(f) for every j and every f ∈ K.
- σ is *algebraic* when K is algebraic over the k-subalgebra generated by the f ∈ K with σ_j(f) = 0 for all large j.
- For a set X, s ⊆ X, log valuations m(x) of K and costs c(x) ∈ Γ (x ∈ X) and L ⊆ K, σ has a *cutoff on s for (m, c, L)* when for every finite tuple (f_t) of elements of A there is N such that for every x ∈ s, every log valuation v of K with m(x) ≤ v on A and v = m(x) on L, and every j > N, there are b_0, …, b_N ∈ K with v(b_r) + j·c(x) ≤ r·c(x) and σ_j(f_t) = Σ_r b_r·σ_r(f_t) for every t.

API:

- The σ_j are k-linear, σ_j(fg) = Σ_(a+b=j) σ_a(f)·σ_b(g), and σ_j vanishes on k for j ≥ 1. In characteristic p, σ(a^p) = σ(a)^p, so σ_j(a^p) is σ_(j/p)(a)^p when p divides j and 0 otherwise.
- If σ contracts m at c, it contracts m at every c′ ≤ c, and it contracts φ∘m at φ(c) for every order-preserving homomorphism φ of value groups.
- *Contraction is tested on A.* If A has fraction field K and m(σ_j f) + j·c ≤ m(f) for every j and f ∈ A, then σ contracts m at c (OAI26lib, S/FormalMotion/FractionField.lean: contracts_of_frac).
- A shift of x_i by q with x_i ∈ A has q = σ_1(x_i) ∈ A.
- Cutoffs pass to smaller costs, to larger L, to subsets of s, and to families μ(x) with m(x) ≤ μ(x) on A and μ(x) = m(x) on L.

*Needs:* 1.1; JetSchemesAndArcSpaces §0.2; Mathlib `PowerSeries`, `AlgHom`, `Derivation`.

Route: the Leibniz rule is multiplicativity of σ, and σ_j vanishes on k because σ is a k-algebra map. Contraction at c′ ≤ c holds because j·c′ ≤ j·c. For f = a/b with a, b ∈ A, apply σ_j to a = f·b: σ_j(f)·b = σ_j(a) − Σ_(r<j) σ_r(f)·σ_(j−r)(b), and by induction on j every term on the right has value at most m(f) + m(b) − j·c. For cutoffs, (r − j)·c ≤ (r − j)·c′ when r < j and c′ ≤ c; the other passages shrink the set of v to be tested.

**Checks.**

- *The Taylor shift.* On K = k(t) with A = k[t], σ(f) = f(t + T) is a formal motion of A and the shift of t by 1; σ_j is the j-th Hasse derivative, σ_j(t^m) = C(m, j)·t^(m−j). It contracts the degree log valuation at cost 1, as deg σ_j(f) ≤ deg f − j, and not at cost 2: σ_1(t) = 1 and 0 + 2 > 1 = deg t.
- *Frobenius.* In characteristic p the same σ has σ(t^p) = t^p + T^p, so σ_j(t^p) = 0 for 0 < j < p: the coefficients of order below p vanish on p-th powers.
- *Algebraic.* σ_j(t) = 0 for j ≥ 2, so t lies in the generating set and k(t) is algebraic over k[t]: the Taylor shift is algebraic.

### 4.2 Shifts of frame coordinates

Prove, for k perfect, K of characteristic p and a finite p-basis x of K (OAI26lib, S/CartierFrame/Contraction.lean: CartierFrame.shift, CartierFrame.isShift; S/FormalMotion/Rescaling.lean: exists_shift_of_denominator, isAlgebraic_of_cutoff):

- (a) If every x_l lies in a k-subalgebra A ⊆ K and d ∈ A is a nonzero denominator for (A, x), each x_i has a shift by d^(2p) that is a formal motion of A.
- (b) If K is finitely generated over k, every formal motion σ of a k-subalgebra A with σ_j(x_l) = 0 for every l and all large j is algebraic.
- (c) So, for K finitely generated over k, every coordinate x_i of a Cartier frame (x, d) of A has a shift by d^(2p) that is an algebraic formal motion of A.

*Needs:* 3.1, 4.1; DerivedDeRhamCohomology Layer 0 (p-bases of rings, the section this roadmap adds at the end of that layer).

Route: (a) By *p-bases of rings* (d) there is a ring map τ : K → K[[T]] with constant term the identity, τ(x_i) = x_i + T and τ(x_l) = x_l for l ≠ i; it fixes the perfect subfield k, so it is a k-algebra map. Write δ(g) ≤ a when d^a·g ∈ A. If δ(g) ≤ a, then δ(C_e(g)) ≤ ⌈a/p⌉ + 1: with b = ⌈a/p⌉, C_e(g) = d^(−b)·C_e(d^(pb)·g) and d^(pb)·g ∈ A. Expanding g = Σ_e C_e(g)^p·x^e gives τ_j(g) = Σ_e Σ_(pr+t=j) τ_r(C_e(g))^p·τ_t(x^e), with 0 ≤ t < p and r < j for j ≥ 1; τ_t(x^e) is an integer multiple of x^e/x_i^t, which lies in A. Induction on j gives δ(τ_j(g)) ≤ 2pj for j ≥ 1 and δ(g) ≤ 2: the term r = 0 has δ ≤ 2p ≤ 2pj, and a term r ≥ 1 has δ ≤ p·2pr ≤ 2pj. For g ∈ A the same bound holds, since δ(g) = 0 ≤ 2. So σ(f) = τ(f)(d^(2p)·T), with σ_j = d^(2pj)·τ_j, maps A into A[[T]] and is the shift of x_i by d^(2p). (b) The x_l lie in the generating set, and x is a separating transcendence basis of K over the perfect k (*p-bases of rings* (f)), so K is algebraic over k[x]. (c) The shift of (a) has σ_j(x_l) = 0 for j ≥ 2 and every l, so (b) applies.

**Checks.**

- *The cusp needs the denominator.* For p = 2, A = k[t², t³] and x = (t³), with the denominator t² of 3.1's Checks. The shift of t³ by 1 has σ(t)³ = t³ + T, so σ(t) = t·(1 + t^(−3)T)^(1/3) and σ(t²) = t²·(1 + t^(−6)T²)^(1/3) in characteristic 2; its coefficient of T² is t^(−4) ∉ A. The shift by (t²)^4 = t^8 has σ(t³) = t³ + t^8·T and σ(t²) = t²·(1 + t^10·T²)^(1/3), whose coefficients are multiples of t^(2+10m) and lie in A.
- *d = 1 on a polynomial ring.* For A = k[t], x = (t) and d = 1, the shift by 1 of (a) is the Taylor shift of 4.1's Checks.

### 4.3 Contraction by shifts of an orthogonal p-basis

Prove: let K have characteristic p, x a finite p-basis of K orthogonal for a log valuation m of K with values in Γ, c ∈ Γ, and σ a formal motion of A that is a shift of x_i by q with m(q) + c ≤ m(x_i). Then σ contracts m at c (OAI26lib, S/CartierFrame/Contraction.lean: contracts_shift_of_orthogonalPMonomials).

*Needs:* 3.2, 4.1.

Route: write f = Σ_e a_e^p·x^e. As σ(a^p) = σ(a)^p, σ_j(a^p·x^e) = Σ_(pr+t=j) σ_r(a)^p·σ_t(x^e). Here σ_t(x^e) is an integer multiple of q^t·x^e/x_i^t, so m(σ_t(x^e)) + t·c ≤ m(x^e). By strong induction on j (r ≥ 1 forces r < j), m(σ_r(a)) + r·c ≤ m(a). So every term of σ_j(f) has m + j·c ≤ m(a_e^p·x^e), which is at most m(f) by orthogonality.

**Checks.**

- *Equality.* For K = k(t), the t-adic log valuation m = −ord_t and x = (t), orthogonal by 3.2's Checks, the shift σ(t) = t + t²·T has m(t²) + 1 = m(t), so it contracts m at 1. It does not at any c > 1: σ_1(t) = t² and −2 + c > −1.
- *Orthogonality is needed.* For p = 2 and x = (1 + t), not orthogonal for m, the shift of 1 + t by t has m(t) + 1 ≤ 0 = m(1 + t) but σ(t) = t·(1 + T), so m(σ_1 t) + 1 = 0 > −1 = m(t): it does not contract m at 1.

### 4.4 Orthogonality from contracting shifts

Prove: let K have characteristic p, x a p-basis of K of length N, v a log valuation of K with values in Γ, b ∈ Γ, and for each i let σ_i be a formal motion of A that is a shift of x_i by q_i contracting v at c_i, with v(x_i) ≤ v(q_i) + c_i + b. Then x has volume bound N·b. In particular, for b = 0, x is orthogonal for v; so a Cartier frame whose coordinates have shifts by q_i contracting g at c_i with g(x_i) ≤ g(q_i) + c_i is orthogonal for g (OAI26lib, S/CartierFrame/Contraction.lean: logVolumeBound_of_shift; S/CartierFrame/Jacobian.lean: logVolumeBound_zero_iff).

*Needs:* 3.4, 4.1.

Route: apply 3.4(i) to the derivations D_i = (σ_i)_1. They satisfy D_i(x_l) = δ_il·q_i and v(D_i f) + c_i ≤ v(f), and det(D_j x_i) = ∏ q_i has value Σ v(q_i) ≥ Σ (v(x_i) − c_i − b), so w_i = v(x_i) gives volume bound N·b. For b = 0, 3.4(iii) turns volume bound 0 into orthogonality.

**Checks.**

- *Agreement with 4.3.* The shift of t by t² contracts −ord_t at 1 with −1 ≤ −2 + 1 + 0, so (t) is orthogonal, as 3.2's Checks found.
- *The obstruction for 1 + t.* For p = 2 the shift of 1 + t by t contracts −ord_t only at costs c ≤ 0, since σ_1(t) = t, while 4.4 with b = 0 would need c ≥ 1. No such shift exists, as (1 + t) is not orthogonal.

### 4.5 Graded shifts

Define, for a weight W of A: a formal motion σ of A is *graded of degree c* ∈ 𝕍 when for every homogeneous f ∈ K and every j with σ_j(f) ≠ 0, σ_j(f) is homogeneous and W(σ_j f) = W(f) − j·c (OAI26lib, G/Weight/Motion.lean: Weight.GradedMotion). Prove: let K have characteristic p, W a weight of A, x a finite p-basis of K with homogeneous entries and q ≠ 0 homogeneous. Every formal motion σ of A that is a shift of x_i by q is graded of degree W(x_i) − W(q) (OAI26lib, G/Weight/BasisShift.lean: Weight.gradedMotion_of_shift).

*Needs:* 2.1, 3.5, 4.1; DerivedDeRhamCohomology Layer 0 (p-bases of rings, the section this roadmap adds at the end of that layer).

Route: fix j and a power P of p with P > j. Call y *good* when, for every j′ < P, σ_j′(lead y) is zero or homogeneous of degree W(y) − j′·c, with c = W(x_i) − W(q). The x_l are good (σ_1(x_i) = q), P-th powers are good (σ(y^P) = σ(y)^P has no coefficients in orders 0 < j′ < P), and products of good elements are good: lead is multiplicative, the Leibniz rule applies, and homogeneous elements of one degree form a subspace (2.1). x is a P-basis (*p-bases of rings* (a)), orthogonal for W in the sense of P by 3.5. So a homogeneous f is the sum of the leading parts lead(c_e)^P·x^e of the top terms of its P-expansion (2.1, leading part of a sum), each the leading part of a good element of value W(f).

**Checks.**

- *The Taylor shift is graded.* For the degree weight on k[t], x = (t) and q = 1, σ_j(t^m) = C(m, j)·t^(m−j) is homogeneous of degree m − j: degree 1 = W(t) − W(1).
- *Homogeneous q is needed.* The shift of t by 1 + t has σ_1(t) = 1 + t, which is not homogeneous.
- *A homogeneous p-basis is needed.* For k perfect and p odd, u = t + t² is a p-basis of k(t), as du = (1 + 2t)·dt ≠ 0, and the shift of u by 1 has σ_1(t) = 1/(1 + 2t), which is not homogeneous, though t is.

### 4.6 Words and weighted values

Define, for formal motions σ_i (i ∈ ι) of A, costs c_i ∈ Γ and a log valuation m of K with values in Γ (OAI26lib, S/FormalMotion/Word.lean: Word, Word.taylor, Word.degree, Word.cost, Word.weightedValue): a *word* w is a finite sequence of pairs (i, j) with j ≥ 1; σ_w is the composite of the (σ_i)_j along w, the rightmost acting first; deg w = Σ j and cost_c(w) = Σ j·c_i; the *weighted value* of f ∈ K at w is m(σ_w f) + cost_c(w).

API:

- σ_w maps A into A and vanishes on k for w nonempty; the weighted value of 0 is ⊥, and f and −f have the same weighted values.
- Degree and cost are additive under concatenation, cost_(c + b)(w) = cost_c(w) + deg(w)·b for a constant b, and cost is monotone in c.
- For ι finite and every N, there are finitely many words of degree at most N.
- If every σ_i contracts m at c_i, every weighted value of f is at most m(f). If m ≤ g on A and f ∈ A, each weighted value at m is at most the one at g (OAI26lib, S/FormalMotion/Word.lean: Word.weightedValue_le_of_contracts).

*Needs:* 4.1.

Route: induction along the word. For contraction, the letter (i, j) lowers the value by at least j·c_i.

**Checks.**

- *Higher orders matter in characteristic p.* For the Taylor shift on k[t] with m = deg and c = 1, the word (1, 2) gives σ_2(t²) = 1 and weighted value 0 + 2 = 2 = deg t². For p = 2, the word (1, 1)(1, 1) gives σ_1(σ_1 t²) = σ_1(2t) = 0 and weighted value ⊥, while (1, 2) still attains 2.

### 4.7 Word bounds for graded letters

Prove, for A finitely generated over k, a weight W of A and formal motions σ_i (i ∈ ι, ι finite) of A graded of degrees c_i (OAI26lib, G/Weight/Motion.lean: Weight.word_cutoff, Weight.GradedMotion.coefficient_cutoff):

- (a) for every f ∈ A there is N such that, for every log valuation m of K with values in 𝕍 and m ≤ W on A, every R ≥ 0 in 𝕍 and every word w, some word of degree at most N has weighted value of f, for m and the costs c_i − R, at least that of w;
- (b) for one letter σ graded of degree c and finitely many f_t ∈ A there is N such that, for every such m and R and every j, σ_j(f_t) = Σ_(r ≤ N) b_r·σ_r(f_t) for all t, with b_r ∈ K and m(b_r) + j·(c − R) ≤ r·(c − R).

*Needs:* 2.1, 4.5, 4.6; Mathlib `IsNoetherianRing`, `Algebra.FiniteType`.

Route: (a) Let f_d be the finitely many nonzero components of f, D their number, and M_N ⊆ A^D the A-submodule spanned by the vectors (σ_w f_d)_d over the words of degree at most N. A is Noetherian, so M_N is constant for N ≥ N_0. For deg w > N_0, (σ_w f_d)_d = Σ_u a_u·(σ_u f_d)_d over words u of degree ≤ N_0. Each σ_w f_d is zero or homogeneous of degree d − cost_c(w) and each σ_u f_d of degree d − cost_c(u). Taking components of degree d − cost_c(w) (2.1), a_u may be replaced by its component a′_u of degree cost_c(u) − cost_c(w), the same for every d. Then m(a′_u) ≤ W(a′_u) ≤ cost_c(u) − cost_c(w), and σ_w f = Σ_u a′_u·σ_u f gives m(σ_w f) + cost_c(w) ≤ max_u (m(σ_u f) + cost_c(u)). Subtracting R·deg w ≥ R·deg u gives the claim with N = N_0. (b) Use the same argument on the vectors (σ_r (f_t)_d)_(t,d): for j > N, b_r is the component of degree (r − j)·c of the coefficient, with m(b_r) ≤ (r − j)·c ≤ (r − j)·(c − R), as r − j < 0. For j ≤ N take b_r = 1 for r = j and 0 otherwise.

**Checks.**

- *A single letter.* For the Taylor shift on k[t], graded of degree 1 for the degree weight, and f = t^a, every word of degree above a kills f, so N = a works in (a).
- *R enters through the degree.* For the degree valuation, R = 1 and costs c − R = 0, the weighted values of t^a are a − deg w for the words w with σ_w t^a ≠ 0, maximal at the empty word.

### Examples

The Taylor shift on k[t]: contraction of the degree valuation, gradedness, words and Frobenius. The shift of t by t² for −ord_t, and the failed shifts of 1 + t in characteristic 2. Shifts of the cusp coordinate t³ by t^8.

### Dependencies

4.1 uses 1.1 and JetSchemesAndArcSpaces §0.2. 4.2 uses 3.1, 4.1 and *p-bases of rings* (a), (d), (f). 4.3 uses 3.2 and 4.1. 4.4 uses 3.4 and 4.1. 4.5 uses 2.1, 3.5, 4.1 and *p-bases of rings* (a). 4.6 uses 4.1. 4.7 uses 2.1, 4.5 and 4.6.

## Layer 5: Orbit valuations

The orbit valuation of a valuation m under finitely many motions with costs is the least valuation above m that they contract. Its values are maxima of weighted values over words, so they are common-maximum formulas, and frames adapted to orbits come back to m.

### 5.1 Orbit valuations and orbit families

Fix formal motions σ_i (i ∈ ι) of A, a log valuation m of K with values in Γ and costs c_i ∈ Γ. Define (OAI26lib, S/FormalMotion/Orbit.lean: IsOrbit; S/FormalMotion/OrbitFamily.lean: OrbitOn):

- a log valuation μ of K is an *orbit valuation* of (σ, m, c) when for every f ∈ A, μ(f) is the maximum of the weighted values of f over all words, attained by some word;
- for a set X, s ⊆ X and log valuations m(x), μ(x) and costs c(x, i) (x ∈ X), μ is an *orbit family on s* when for x ∈ s and f ∈ A every weighted value of f at (m(x), c(x, ·)) is at most μ(x)(f), and for every f ∈ A there is N such that for every x ∈ s some word of degree at most N attains μ(x)(f).

Prove (OAI26lib, S/FormalMotion/Orbit.lean: isOrbit_orbit, IsOrbit.leOn, IsOrbit.contracts, IsOrbit.least, IsOrbit.unique; S/FormalMotion/OrbitFamily.lean: orbitOn_of_cutoff, OrbitOn.isOrbit):

- (i) An orbit valuation μ has m ≤ μ on A, is trivial on k when m is, and has μ ≤ g on A for every log valuation g with m ≤ g on A that every σ_i contracts at c_i. If A has fraction field K, every σ_i contracts μ at c_i and μ is unique.
- (ii) Let A have fraction field K. If for every f ∈ A the maximum of the weighted values of f is attained, an orbit valuation exists.
- (iii) Let A have fraction field K and ι be finite. If for every f ∈ A there is N such that, for every x ∈ s and every word w, some word of degree at most N has weighted value of f at (m(x), c(x, ·)) at least that of w, then the orbit valuations μ(x) of (σ, m(x), c(x, ·)) form an orbit family on s, and the members of an orbit family are orbit valuations.

*Needs:* 1.1, 4.1, 4.6.

Route (outline for (ii)): (i) The empty word gives m ≤ μ. For f ∈ A and a word w, a word u attaining μ(σ_w f) gives the word uw, of weighted value μ(σ_w f) + cost(w) ≤ μ(f); so the σ_i contract μ on A, hence on K (4.1). Each weighted value at m is at most the one at g (4.6), which is at most g(f). Values on A determine a log valuation on K = Frac A (1.1(a)). (ii) The maximum M(f) satisfies M(f + h) ≤ max(M(f), M(h)) term by term. M(fh) = M(f) + M(h) is a Gauss-lemma argument on windows: for a finite list of letters (a window) and a cap r, call f *low* when every word whose letters occur in order in the window has weighted value below r at f. For f with all weighted values ≤ r and h with all ≤ t, fh is low at r + t exactly when f is low at r or h is low at t. This goes by induction on the window, at a new letter looking at the least orders where f and h fail and the Leibniz sum of their total order. So the weighted values of fh are at most M(f) + M(h), and this bound is attained. M(f) = ⊥ only for f = 0, and M(1) = 0, as nonempty words kill constants. (iii) For each x, (ii) applies with the finitely many words of degree at most N, and the same N serves every x.

**Checks.**

- *The Taylor shift.* For σ the Taylor shift on k[t], m = deg and a real cost c, the orbit valuation is max(1, c)·deg. At t^a, the word (1, a) gives σ_a(t^a) = 1 and weighted value a·c, the empty word gives a, and every word w gives at most a − deg w + c·deg w ≤ a·max(1, c). So M(t) = max(1, c) and M(t²) = 2·M(t).
- *Least.* Any g ≥ deg on k[t] contracted by σ at c has g(t) ≥ g(σ_1 t) + c = c and g(t) ≥ 1, so g ≥ max(1, c)·deg on k[t].
- *No letters.* For ι empty, the only word is the empty one and the orbit valuation is m.

### 5.2 Tropical bounds for orbit families

Prove: let ι be finite, Γ = 𝕍, μ an orbit family on s of (σ, m, c), and g(x) log valuations of K such that every σ_i contracts g(x) at c(x, i) for x ∈ s, and every x ↦ c(x, i) has a common-maximum formula on s with parameters P and entries (x ↦ m(x)(h), x ↦ g(x)(h)), h ∈ A (the value ⊥ at h = 0 read as 0). Then, for every f ∈ A, (x ↦ μ(x)(f), x ↦ g(x)(f)) is a tropical bound pair on s for the same parameters and entries (OAI26lib, S/FormalMotion/OrbitFamily.lean: OrbitOn.tropicalBounds).

*Needs:* 1.5, 4.6, 5.1.

Route: for f = 0 the pair is the entry of 0. For f ≠ 0 the finitely many words w of degree at most N with σ_w f ≠ 0 attain μ(x)(f), so μ(x)(f) is the largest of the m(x)(σ_w f) + cost_(c(x))(w). Each is an entry (σ_w f ∈ A) plus a common maximum (a sum of the formulas for the c(x, i)). Its g-side g(x)(σ_w f) + cost_(c(x))(w) is at most g(x)(f) by contraction (4.6), so weakening and maxima give the pair.

**Checks.**

- *The Taylor shift.* Take X = s = {x ∈ ℝ : x ≥ 0}, one letter with cost c(x) = x, P = {x ↦ x}, m(x) = deg and g(x) = μ(x) = max(1, x)·deg. The orbit value at t is max(1, x): the maximum of the entry (1, max(1, x)) of h = t and the pair (x, x), the entry of h = 1 plus the parameter, which the word (1, 1) contributes. The orbit value at t² is max(2, 2x).

### 5.3 Frames carried back along orbits

Prove: let k have prime characteristic p, ι be finite, μ an orbit family on s of (σ, m, c), and g(x) log valuations of K with μ(x) ≤ g(x) on A and every σ_i contracting g(x) at c(x, i), for x ∈ s. If a finite set of Cartier frames of A contains, for each x ∈ s, one adapted to (μ(x), g(x)), then a finite set of Cartier frames of A contains, for each x ∈ s, one adapted to (m(x), g(x)) (OAI26lib, S/CartierFrame/OrbitTransfer.lean: exists_finite_adaptedPairs_of_orbitOn, exists_adaptedPair_of_isOrbit).

*Needs:* 3.1, 3.2, 3.4, 4.1, 4.6, 5.1; DerivedDeRhamCohomology Layer 0 (p-bases of rings, the section this roadmap adds at the end of that layer); Tau Ceti `TauCeti.IsPBasis.coordDerivation`.

Route (outline, the Lean's): fix F = (x, d) adapted to (μ, g). The derivations δ_j = d^p·∂_j preserve A, and det(δ_j x_i) = d^(pn). Orthogonality gives g(∂_j f) + g(x_j) ≤ g(f) (3.4), so this determinant attains its bound at g, and at μ, as μ(d) = g(d). The values μ(d) and μ(det) are attained from m by words of degree at most the uniform bounds. A Taylor coefficient of the determinant expands with rows moved by Taylor coefficients of the motions and columns by derivations conjugated through them, and some term attains the bound. Induction along the word reaches the empty word. There, a tuple y whose Jacobian determinant attains the bound at m is a p-basis orthogonal for g (3.4(i), (iii)). Also e·det^(n(p−1)), with e a conductor for p-th roots satisfying m(e) = g(e) obtained from the word on d, is a denominator in A with the same value at m and g. Finitely many words of bounded degree give finitely many frames, for all x at once.

**Checks.**

- *No letters.* For ι empty, μ = m and the statement is its hypothesis.
- *Frames change.* For the Taylor shift on k[t] with c = 2, m = deg and μ = g = 2·deg, the frame (t, t) is adapted to (μ, g), as μ(t) = g(t) = 2, but not to (m, g), as m(t) = 1. The frame (t, 1) is adapted to both.

### Examples

The Taylor shift on k[t] with cost c: orbit valuation max(1, c)·deg as a common maximum of an entry and a parameter, and the frames (t, t) and (t, 1).

### Dependencies

5.1 uses 1.1, 4.1 and 4.6. 5.2 uses 1.5, 4.6 and 5.1. 5.3 uses 3.1, 3.2, 3.4, 4.1, 4.6, 5.1, *p-bases of rings* (b) and Tau Ceti's coordinate derivations.

## Layer 6: Simultaneous refinement

The first named input: a family of valuations contracted by finitely many motions is raised, on a model, to a family whose values are common maxima and which finitely many Cartier frames cover.

### 6.1 Extension data and refining families

Define, for a k-subalgebra A ⊆ K and a set X (OAI26lib, S/Extension.lean: ExtensionData, Refines; S/FieldValues.lean):

- *Extension data* on A over X consist of log valuations m(x) of K with values in 𝕍, trivial on k (x ∈ X); a finite set L ⊆ A of *marks*; formal motions σ_i of A (i ∈ ι); and costs c(x, i) ∈ 𝕍. Every σ_i contracts every m(x) at c(x, i), is algebraic, and has a cutoff on X for (m, c(·, i), L).
- A family g(x) (x ∈ X) of log valuations of K *refines* the data when m(x) ≤ g(x) on A, m(x) = g(x) on L, every σ_i contracts g(x) at c(x, i), and for every f ∈ A the function x ↦ g(x)(f) has a common-maximum formula on X. The formula has as parameters the functions x ↦ c(x, i), and as entries the pairs (x ↦ m(x)(h), x ↦ g(x)(h)), h ∈ A, the value ⊥ at h = 0 read as 0.

API: a family that refines the data on X refines their restriction to every Y ⊆ X (1.5(b) and 4.1); a refining family is trivial on k, since g(x)(c) ≥ m(x)(c) = 0 and g(x)(c⁻¹) ≥ 0 for c ∈ k^×.

*Needs:* 1.5, 4.1.

**Checks.**

- *No motions.* For ι empty, g = m refines the data: (g(x)(f), g(x)(f)) is itself an entry.
- *Marks fix values.* For A = k[t], L = {t}, the Taylor shift with cost 0 and m(x) = deg for every x, the family g(x) = 2·deg is above m and contracted at 0, but it is not a refinement, since g(x)(t) = 2 ≠ 1 = m(x)(t).

### 6.2 The statement SR_k

Define: for a perfect field k of prime characteristic p, *SR_k* is this statement (OAI26lib, S/Extension.lean: exists_refinement). Let K be a field over k, essentially of finite type over k, A ⊆ K a finitely generated k-subalgebra with fraction field K, ι finite and X a set (k, K, ι and X in one universe), and take extension data on A over X. Then some family g refines them, and some finite set Z of Cartier frames of A contains, for every x ∈ X, a frame adapted to (m(x), g(x)).

SR_k is a named statement and is never asserted here. It is proved in OAI26lib, and its route is the subject of ResolutionInPositiveCharacteristicPartIII.

*Needs:* 3.1, 3.2, 6.1.

**Checks.**

- *X empty.* Every family refines empty data and Z = ∅ works, so this instance holds outright.
- *One trivial valuation.* For X a point, ι empty and m the log valuation that is 0 on K^×, g = m refines the data, and every Cartier frame of A is adapted to (m, m): m is 0 on the nonzero sums of p-monomials, which are nonzero by p-independence. Cartier frames of A exist: a separating transcendence basis of K over k chosen among generators of A is a p-basis of K (*p-bases of rings* (f)), and a denominator clears the Cartier coefficients of the finitely many products of generators with exponents below p.

### Examples

Extension data without motions, and the instance of SR_k at the trivial valuation.

### Dependencies

6.1 uses 1.5 and 4.1. 6.2 uses 3.1, 3.2 and 6.1.

## Layer 7: Marked algebras, centred valuations and tilts

A marked algebra fixes the boundary to be resolved. Its centred valuations are the infinitesimal valuations of K centred on A, and tilting the weight by them gives the lower bound of the valuation families of Layer 8.

### 7.1 Marked algebras and resolving centres

Define (OAI26lib, G/MarkedAlgebra/Basic.lean: MarkedAlgebra, MarkedAlgebra.boundary, MarkedAlgebra.HasResolvingCenter): a *marked algebra* consists of

- a finitely generated k-subalgebra A ⊆ K with fraction field K;
- a weight W of A;
- a finite set G of nonzero homogeneous elements generating A as a k-algebra, with 1 ∈ G;
- a nonempty set M ⊆ G of *marks*,

such that A is smooth off the *boundary* A·span(M) (ResolutionInPositiveCharacteristic §3.3). It *has a resolving centre* when A·span(S) ≠ 0 resolves the boundary over A (ResolutionInPositiveCharacteristic §3.3) for some finite set S of homogeneous elements of A.

API: the marks are nonzero homogeneous elements of A.

*Needs:* 2.1; ResolutionInPositiveCharacteristic §3.3.

**Checks.**

- *The cusp.* A = k[t², t³] with the degree weight, G = {1, t², t³} and M = {t², t³} is a marked algebra, as A is smooth off (t², t³). Over a perfect k it has the resolving centre S = M (ResolutionInPositiveCharacteristic §3.3, Checks).
- *Unit boundary.* With M = {1} the boundary is A, a marked algebra is one with A smooth, and S = {1} is a resolving centre (ResolutionInPositiveCharacteristic §4.2, Checks).

### 7.2 Centred valuations, depth and parameters

Define, for a marked algebra (OAI26lib, G/MarkedAlgebra/Basic.lean: MarkedAlgebra.CenteredValuation, CenteredValuation.depth, MarkedAlgebra.parameters):

- a *centred valuation* is a log valuation x of K with values in 𝕍, infinitesimal values, and x ≤ 0 on A;
- its *depth* is depth(x) = −max_(f ∈ M) x(f);
- the *parameters* are the function x ↦ depth(x) on centred valuations and the constant functions x ↦ W(f), f ∈ K (W(0) read as 0).

Prove (OAI26lib, G/MarkedAlgebra/Basic.lean: exists_depth_eq_zero, exists_dominating; LV/Center.lean: LogValuation.exists_dominating):

- (o) a centred valuation is trivial on k, and its depth is infinitesimal, nonnegative and equal to −x(f) for some mark f;
- (i) the log valuation that is 0 on K^× is centred, of depth 0;
- (ii) if K is essentially of finite type over k, every local k-subalgebra R ⊇ A of K is dominated by a centred x: x ≤ 0 on R, and f⁻¹ ∈ R whenever f ∈ R and x(f) = 0.

*Needs:* 1.1, 1.3, 7.1; LocalUniformization §0.1; Mathlib `Algebra.EssFiniteType`, `LocalSubring.exists_le_valuationSubring`.

Route: (o) 1.1(b); the marks lie in A, so x ≤ 0 there, and the maximum over the finite set M is attained. (i) Clear. (ii) LocalUniformization §0.1 gives a valuation ring V ⊇ R of K dominating R. K has finite transcendence degree over k, so by 1.3(b), V = {x ≤ 0} for a log valuation x of K with infinitesimal values, trivial on k. Elements of R ⊆ V have x ≤ 0. If f ∈ R and x(f) = 0, f is a unit of V, so f is not in the maximal ideal of R, by domination, and f is a unit of R.

**Checks.**

- *Sign and size.* On A = k[t] with M = {t}, x = −ε·ord_t (ε a positive infinitesimal) is centred of depth ε. Neither +ε·ord_t (positive at t) nor −ord_t (not infinitesimal) is centred.
- *Domination at the origin.* For R = k[t] localised at (t), the same x dominates R: x(f) = 0 means ord_t(f) = 0, and then f is a unit of R.

### 7.3 Tilts

Define: the *tilt* of a centred x is tilt_x(f) = W(f) + x(lead f) for f ≠ 0, and tilt_x(0) = ⊥ (OAI26lib, G/MarkedAlgebra/Tilt.lean: MarkedAlgebra.tilt). Prove (OAI26lib, G/MarkedAlgebra/Tilt.lean: tilt_le, lt_tilt, valuation_lead_of_bounds):

- (a) tilt_x is a log valuation of K, trivial on k, with tilt_x ≤ W on A;
- (b) if W(f) < W(g) with g ≠ 0, then W(f) < tilt_x(g);
- (c) if a log valuation g has tilt_x ≤ g ≤ W on A, then g(lead f) = g(f) for every f ∈ A.

*Needs:* 2.1, 7.2.

Route: (a) lead and W are multiplicative, so tilt_x is. For the ultrametric inequality at f + g, let e = max(W(f), W(g)) and d = W(f + g). If W(f) ≠ W(g), the leading part of f + g is that of the summand of larger weight. If W(f) = W(g) = e and d < e, the positive real gap e − d beats the infinitesimal values of x. If d = e, lead(f + g) = (f + g)_e = f_e + g_e is lead f + lead g (2.1). On A, lead f is a component of f, so it lies in A and x(lead f) ≤ 0. On k, W = 0, lead is the identity and x = 0. (b) The real gap W(g) − W(f) exceeds the infinitesimal −x(lead g). (c) For f ∈ A with f ≠ lead f, W(f − lead f) < W(f) (2.1), so g(f − lead f) ≤ W(f − lead f) < tilt_x(f) ≤ g(f) by (b), and g(lead f) = g(f).

**Checks.**

- *A tilt.* On k[t] with the degree weight and x = −ε·ord_t, tilt_x(1 + t) = 1 + x(t) = 1 − ε.
- *Leading parts are needed.* The sum W + x is not ultrametric: at 1 + t it is 1 + x(1 + t) = 1, while max(W(1) + x(1), W(t) + x(t)) = max(0, 1 − ε) = 1 − ε.

### 7.4 Bounds from generators

Prove: for a marked algebra, a log valuation v of K trivial on k with v ≤ W on G has v ≤ W on A (OAI26lib, G/MarkedAlgebra/Tilt.lean: le_weight).

*Needs:* 2.1, 7.1; LocalFieldsRamificationPartII Layer 5 (graded rings of valuations, the section this roadmap adds at the end of that layer).

Route: monomials in G are homogeneous, of weight the sum of the weights of their factors. So for f ∈ A, a polynomial in G, the component f_d is the sum of the terms of weight d (2.1), and v(f_d) ≤ d: the coefficients lie in k, where v is trivial. Then v(f) ≤ max_d v(f_d) ≤ W(f). In the log convention this is the minimality clause for graded domains of *graded rings of valuations* (b).

**Checks.**

- *A test on generators.* On k[t] with G = {1, t}, (1/2)·deg is ≤ W at 1 and t, hence on A.
- *Marks alone do not suffice.* On k[s, t] with the degree weight, G = {1, s, t} and M = {s}, the monomial log valuation with v(s) = 1 and v(t) = 2 is ≤ W on M but not at the generator t.

### Examples

The cusp as a marked algebra with its resolving centre; −ε·ord_t as a centred valuation of depth ε and its tilt on k[t].

### Dependencies

7.1 uses 2.1 and ResolutionInPositiveCharacteristic §3.3. 7.2 uses 1.1, 1.3, 7.1 and LocalUniformization §0.1. 7.3 uses 2.1 and 7.2. 7.4 uses 2.1, 7.1 and the section *graded rings of valuations* added to LocalFieldsRamificationPartII Layer 5.

## Layer 8: Valuation families and their finite cover

A valuation family interpolates between the tilts and the weight. Given SR_k, some valuation family has values that are common maxima and is covered by finitely many Cartier frames; such formulas make every residual value a difference of maxima over lists.

### 8.1 Valuation families, residual values and finite covers

Define, for a marked algebra (OAI26lib, G/ValuationFamily/Basic.lean: ValuationFamily, ValuationFamily.residualValue, ValuationFamily.HasFiniteCover):

- A *valuation family* g assigns to each centred x a log valuation g(x) of K with values in 𝕍, trivial on k. It satisfies tilt_x ≤ g(x) ≤ W on A, g(x) = W on A when depth(x) = 0, and the *mark gap* g(x)(f) − W(f) ≤ −depth(x) for f ∈ M.
- The *residual value* of f ∈ K at x is r_x(f) = g(x)(f) − W(f) ∈ 𝕍, values at 0 read as 0.
- A *finite cover* of g consists of: (i) for every f ∈ A, a common-maximum formula for x ↦ g(x)(f) on the set of all centred x, with the parameters of 7.2 and the entries (x ↦ tilt_x(h), x ↦ g(x)(h)), h ∈ A; (ii) a finite set of Cartier frames of A containing, for each x, one adapted to (tilt_x, g(x)).

API: r_x ≤ 0 on A, and r_x = 0 on A at depth 0; x(f) ≤ r_x(f) for nonzero homogeneous f ∈ A, as tilt_x(f) = W(f) + x(f); g(x)(lead f) = g(x)(f) for f ∈ A (7.3(c)).

*Needs:* 1.5, 3.2, 7.2, 7.3.

**Checks.**

- *The tilt family on a line.* For A = k[t] with the degree weight, G = {1, t} and M = {t}, g(x) = tilt_x is a valuation family. At depth 0, x(t) = 0 and tilt_x = W on A, and the mark gap holds with equality: g(x)(t) − 1 = x(t) = −depth(x). Its residual value is r_x(f) = x(lead f) = −deg f·depth(x) for f ∈ A.
- *Covered.* On k[t], tilt_x = (1 − depth(x))·deg, a positive multiple of deg. So the frame (t, 1) is adapted to every (tilt_x, g(x)), and x ↦ g(x)(f) is the entry of f: the tilt family has a finite cover.

### 8.2 Homogeneous frames off the boundary

Prove: let k be perfect of prime characteristic p and K of characteristic p. For every marked algebra there is a finite set S of Cartier frames of A, with homogeneous coordinates and denominator and orthogonal for W, such that every centred x of depth 0 has some F ∈ S with tilt_x(d_F) = W(d_F) (OAI26lib, G/MarkedAlgebra/FrameCover.lean: exists_frame_cover_off_boundary).

*Needs:* 2.1, 3.1, 3.5, 3.6, 7.1, 7.2, 7.3; ResolutionInPositiveCharacteristic §3.3; DerivedDeRhamCohomology Layer 0 (p-bases of rings, the section this roadmap adds at the end of that layer).

Route: A is Noetherian. Let q be a prime of A avoiding a mark z.

1. *A regular localisation.* The boundary is a unit for A_q, so A_q is formally smooth over k, and regular (ResolutionInPositiveCharacteristic §3.3).
2. *A p-basis among the generators.* G generates A and k = k^p, so G p-spans A, hence A_q (*p-bases of rings* (a)). It contains a p-basis y of A_q (*p-bases of rings* (g)), which is a p-basis of K (localisation, (a)) with n entries (*p-bases of rings* (f)).
3. *A homogeneous denominator.* One a ∈ A ∖ q clears the Cartier coefficients of the finitely many products of generators with exponents below p, which lie in A_q; hence a clears those of all of A, as C_e(b^p·y′) = b·C_e(y′). 3.6(b) makes a homogeneous, and 3.5 makes y orthogonal for W.
4. *Finitely many frames.* The ideal of A generated by the denominators of all homogeneous W-orthogonal Cartier frames is finitely generated. So finitely many of these frames, S, have denominators generating it, and for every q as above some F ∈ S has d_F ∉ q.
5. *Depth zero.* For x centred of depth 0, q = {f ∈ A : x(f) < 0} is a prime avoiding a mark of value 0. F ∈ S with d_F ∉ q has x(d_F) = 0, and tilt_x(d_F) = W(d_F) + x(d_F) = W(d_F), as d_F is homogeneous.

**Checks.**

- *The cusp, p = 2.* For the marked cusp of 7.1, S = {((t³), t²)} works: the frame is homogeneous and W-orthogonal (3.5, 3.6's Checks), and depth 0 forces x(t) = 0, so tilt_x(t²) = 2 = W(t²).
- *Depth 0 is needed.* At x = −ε·ord_t, of depth 2ε, every homogeneous denominator d for (A, (t³)) lies in (t², t³), as d = 1 fails, so x(d) < 0 and tilt_x(d) < W(d). Off depth 0 the frames come from SR_k (8.3).

### 8.3 The finite frame cover, given SR_k

Prove: let k be perfect of prime characteristic p, and K of characteristic p, essentially of finite type over k. Given SR_k, every marked algebra has a valuation family with a finite cover (OAI26lib, G/MarkedAlgebra/Orbit.lean: exists_finite_frame_cover).

*Needs:* 1.1, 1.4, 1.5, 3.3, 4.1, 4.2, 4.3, 4.4, 4.5, 4.7, 5.1, 5.2, 5.3, 6.2, 7.2, 7.3, 7.4, 8.1, 8.2; LocalFieldsRamificationPartII Layer 5 (graded rings of valuations, the section this roadmap adds at the end of that layer).

Route:

1. *Alphabet.* Take S from 8.2. The letters are the shifts σ_(F,i) of the coordinates of F ∈ S by d_F^(2p) (4.2), with costs c_(F,i) = W(x_i) − W(d_F^(2p)), constant parameters. Each is graded of degree c_(F,i) (4.5), contracts W at c_(F,i) with equality (4.3, F being orthogonal for W), and is algebraic (4.2).
2. *Orbits.* For centred x use the costs c − depth(x). 4.7(a) with R = depth(x) ≥ 0, and tilt_x ≤ W on A, gives the uniform bound. 5.1(iii) then gives an orbit family m(x) of tilt_x. W is contracted at c ≥ c − depth(x) (4.1), so m(x) ≤ W on A (5.1(i)); m(x) lies between tilt_x and W on A, so it is trivial on k (1.1(c)). *Mark gap:* for f ∈ M, an attaining word is either empty, giving m(x)(f) = W(f) + x(f) ≤ W(f) − depth(x), or of degree at least 1, with weighted value at most W(f) − deg(w)·depth(x).
3. *Rigidity at depth 0.* Take F ∈ S with tilt_x(d_F) = W(d_F) (8.2); then m(x)(d_F) = W(d_F). The shifts of F contract m(x) at full cost, so at order one m(x)(x_i) ≥ m(x)(d_F^(2p)) + c_(F,i) = W(x_i), hence m(x)(x_i) = W(x_i). 4.4 makes F orthogonal for m(x). 3.3 makes the symbols of x_1, …, x_n in gr_(m(x)) K algebraically independent over k, and trdeg_k gr_W K ≤ n (*graded rings of valuations* (c)). So m(x) = W (1.4).
4. *Refinement.* SR_k applies to the valuations m(x) over all centred x, the marks G, these letters and the costs c − depth(x). Contraction holds by 2. For the cutoff: a log valuation v with v ≥ m(x) on A and v = m(x) on G is trivial on k and ≤ W on G, hence on A (7.4), so 4.7(b) applies. SR_k gives a refining family g and a finite set Z of frames.
5. *A valuation family.* tilt_x ≤ m(x) ≤ g(x) on A. g(x) ≤ W on A by 7.4, as g(x) = m(x) ≤ W on G. At depth 0, W = m(x) ≤ g(x) ≤ W on A. The mark gap passes from m(x), since M ⊆ G.
6. *Formulas.* SR_k gives a formula for g(x)(f) in the entries (m, g), with the costs as parameters, which are differences of parameters of 7.2. By 5.2 the entries (m(x)(h), g(x)(h)) are tropical bound pairs in the entries (tilt_x, g(x)). Substitution (1.5(a)) gives 8.1(i).
7. *Frames.* Z covers the pairs (m(x), g(x)), and 5.3 carries the cover back to (tilt_x, g(x)).

**Checks.**

- *A line.* For k[t] with M = {t}, step 3 is visible directly: at depth 0, tilt_x = W on A. The tilt family of 8.1's Checks is a valuation family with a finite cover, as the theorem asserts.

### 8.4 Shared maxima and ideal values

Define, for a valuation family g over a marked algebra (OAI26lib, G/HomogeneousGenerators.lean: HomogeneousGenerators; G/ValuationFamily/Basic.lean: ValuationFamily.HasSharedMaximum, ValuationFamily.HasIdealValues):

- a *list* is a finite nonempty set b of nonzero homogeneous elements of A, with b(x) = max_(f ∈ b) x(f);
- b has a *shared maximum* when max_(f ∈ b) r_x(f) = b(x) for every centred x;
- g has *ideal values* when for every f ∈ A there are an integer N ≥ 1 and lists b, b′ with shared maxima such that N·r_x(f) = b(x) − b′(x) for every centred x.

API: b(x) ≤ max_(f ∈ b) r_x(f) always (8.1), and b(x) ≤ 0; the marks form a list with shared maximum −depth(x), by the mark gap; at depth 0 a list with a shared maximum has b(x) = 0 (OAI26lib, G/ValuationFamily/Basic.lean: ValuationFamily.mark_shared).

Prove: if for every f ∈ A the function x ↦ g(x)(f) has a common-maximum formula as in 8.1(i), the family has ideal values (OAI26lib, G/ValuationFamily/IdealValues.lean: hasIdealValues_of_commonMax).

*Needs:* 1.5, 7.2, 7.3, 8.1.

Route (outline, the Lean's): say (f, f′) has *list bounds* when f ≤ a + b(x) and a + max_(h ∈ b) r_x(h) ≤ f′ for a real a and a list b.

- List bounds hold for (0, 0) and real constants (b = {1}); for (−depth, −depth) (b = M, by the mark gap); and for the entries (tilt_x(h), g(x)(h)) (a = W(h), b = {lead h}).
- They pass to sums (products of lists), to maxima (the larger real offset wins against infinitesimals, and equal offsets give unions) and to weakening.
- A positive integer factor n with an offset pair (d, d) handles rational multiples and negation.

Induction on the formula gives n ≥ 1 and lists with n·g(x)(f) + d(x) = a + b(x) and d(x) = a′ + b′(x), both lists with shared maxima, since the bounds coincide. At a centred x₀ of depth 0 (7.2(i)), b(x₀) = b′(x₀) = 0 and g(x₀)(f) = W(f). Subtracting the values at x₀ gives n·r_x(f) = b(x) − b′(x).

**Checks.**

- *A line.* For the tilt family on k[t] and f of degree a, r_x(f) = −a·depth(x) = b(x) − b′(x) with N = 1, b = {t^a} and b′ = {1}. Both lists have shared maxima: r_x(t^a) = a·x(t) = b(x), and r_x(1) = 0 = b′(x).

### Examples

The tilt family on k[t], its cover by the frame (t, 1), and its residual values as differences of lists; the homogeneous frame of the cusp at depth 0.

### Dependencies

8.1 uses 1.5, 3.2, 7.2 and 7.3. 8.2 uses 2.1, 3.1, 3.5, 3.6, 7.1–7.3, ResolutionInPositiveCharacteristic §3.3 and *p-bases of rings* (a), (f), (g). 8.3 uses 1.1, 1.4, 1.5, 3.3, 4.1–4.5, 4.7, 5.1–5.3, 6.2, 7.2–7.4, 8.1, 8.2 and *graded rings of valuations* (c). 8.4 uses 1.5, 7.2, 7.3 and 8.1.

## Layer 9: Resolving centres and the graded affine theorem

The second named input turns a finite cover into a resolving centre, and the two inputs together give GAR_k.

### 9.1 The statement RC_k

Define: for a perfect field k of prime characteristic p, *RC_k* is this statement. Let K be a field over k, essentially of finite type over k (k and K in one universe). If some valuation family over a marked algebra has a finite cover (8.1), the marked algebra has a resolving centre (7.1): A·span(S) ≠ 0 resolves the boundary A·span(M) over A for some finite set S of homogeneous elements of A.

RC_k is a named statement and is never asserted here. OAI26lib proves it as the composite of three declarations (G/ValuationFamily/ScalarPresentation.lean: ValuationFamily.exists_anchored_presentation; G/Center/AmplePresentation.lean: AmplePresentation.exists_of_anchored; G/Center/Resolution.lean: AmplePresentation.resolves_boundary), applied in turn in G/AffineResolution.lean, and its route is the subject of ResolutionInPositiveCharacteristicPartV.

*Needs:* 7.1, 8.1.

**Checks.**

- *Unit boundary.* For a marked algebra with M = {1}, S = {1} is a resolving centre whether or not a cover exists, so these instances of RC_k hold outright.

### 9.2 The graded affine theorem

Prove: for every perfect field k of prime characteristic p, SR_k and RC_k imply GAR_k (ResolutionInPositiveCharacteristic §4.2). Let K be a field over k, J a finite set (k, K and J in one universe), A ⊆ K a finitely generated k-algebra with fraction field K, (P_d) an ℕ^J-grading of A (ResolutionInPositiveCharacteristic §4.1), and a a nonzero finite homogeneous span such that A is smooth off a (ResolutionInPositiveCharacteristic §3.3). Given SR_k and RC_k, some nonzero finite homogeneous span I resolves a over A (OAI26lib, G/AffineResolution.lean: affine_resolution).

*Needs:* 2.2, 2.3, 7.1, 8.3, 9.1; ResolutionInPositiveCharacteristic §§3.3, 4.1 and 4.2.

Route, given SR_k and RC_k:

1. *A weight.* 2.2(b) gives a weight W whose homogeneous elements of A are the elements of the P_d.
2. *A marked algebra.* a = A·span(m) with m its finitely many nonzero homogeneous generators, nonempty as a ≠ 0. 2.3 gives generators G ⊇ m ∪ {1}, and A, W, G and the marks m form a marked algebra with boundary a.
3. *The inputs.* K is a localisation of A, so it is essentially of finite type over k, and it has characteristic p. 8.3 gives a valuation family with a finite cover, and RC_k gives a finite set S of homogeneous elements of A with I = A·span(S) ≠ 0 resolving a.
4. *Homogeneity.* Each element of S lies in some P_d (2.2(b)), so I is a finite homogeneous span.

**Checks.**

- *J empty.* The grading is P_0 = A, the weight is trivial, every element of A is homogeneous, and the theorem is the affine case of resolution inside K (ResolutionInPositiveCharacteristic §4.2).
- *The cusp.* For A = k[t², t³] graded by degree and a = (t², t³), step 2 gives the marked cusp of 7.1, and I = a is a resolving span, as the conclusion requires.

### Examples

The cusp from grading to resolving span; the unit boundary.

### Dependencies

9.1 uses 7.1 and 8.1. 9.2 uses 2.2, 2.3, 7.1, 8.3, 9.1 and ResolutionInPositiveCharacteristic §§3.3, 4.1 and 4.2.

## Worked examples

**The cusp, end to end.** Let p = 2, A = k[t², t³] ⊆ k(t) graded by degree, and a = (t², t³).

- *Weight and marking.* 2.2 gives the degree weight. The marked algebra has G = {1, t², t³} and M = {t², t³}.
- *Centred valuations.* A centred x has x(t) ≤ 0 and depth(x) = −2·x(t).
- *A valuation family.* On A, tilt_x = (1 + x(t))·deg, a positive multiple of deg. So g(x) = tilt_x is a valuation family: the mark gap reads 2·x(t) = −depth(x) at t² and 3·x(t) ≤ −depth(x) at t³, and depth 0 forces x(t) = 0.
- *A finite cover.* The single frame ((t³), t²) is orthogonal for every positive multiple of deg (3.2, 3.5) and so is adapted to every (tilt_x, g(x)), and each x ↦ g(x)(f) is an entry. The family has a finite cover.
- *Ideal values.* No element of A has degree 1, so for f ∈ A of degree a the list {t^a} lies in A, and r_x(f) = a·x(t) is the difference of the lists {t^a} and {1} (8.4).
- *The resolving centre.* {t², t³} is a resolving centre (7.1), as RC_k promises for this cover, and I = a resolves a (9.2).

## Downstream consumers

- **ResolutionInPositiveCharacteristicPartIII** proves SR_k (6.2). It works with the value field and tropical bound pairs (Layer 1), Cartier frames and log volume (Layer 3), formal motions and words (Layer 4), orbit valuations and frames carried back (Layer 5), and extension data (6.1).
- **ResolutionInPositiveCharacteristicPartV** proves RC_k (9.1). It works with weights (2.1), marked algebras, centred valuations and tilts (Layer 7), and valuation families, finite covers and ideal values (8.1, 8.4), together with *p-bases of rings*.
- Later parts of the resolution series use the sections this roadmap adds to its suppliers, which they cite at those suppliers.
- **ResolutionInPositiveCharacteristic** takes GAR_k as a named input. With 9.2, GAR_k holds wherever SR_k and RC_k do, and through it the log resolution statement of that roadmap reaches DivisorClassesOnSurfacesOverFiniteFields.

## Scope and ownership

This roadmap owns weights of multigradings; Cartier frames, their orthogonality, adapted pairs and log volume; formal motions of a subalgebra, their shifts, contraction, cutoffs, gradings and words; orbit valuations and orbit families; tropical bound pairs and common-maximum formulas; extension data and the statement SR_k; marked algebras, centred valuations, depth, parameters and tilts; valuation families, finite covers, lists and ideal values; the statement RC_k; and the implication from SR_k and RC_k to GAR_k.

Moved down here from ResolutionInPositiveCharacteristicPartIII, which needs them at the same generality: the realisation of valuation rings by infinitesimal log valuations (1.3, its §1), agreement on independent symbols (1.4, its §10(ii)), log volume (3.4, its §6), shifts of frame coordinates and their algebraicity (4.2, part of its §7(i)), contraction by shifts of an orthogonal p-basis (4.3, its §7(ii)), orthogonality from contracting shifts (4.4, its §7(iii)), words and orbit valuations with their tropical bounds (4.6, 5.1, 5.2, its §8), and frames carried back along orbits (5.3, its §16).

Boundaries:

- **ResolutionInPositiveCharacteristic** owns spans, smoothness off a subspace, resolving, blow-up points inside K, gradings and finite homogeneous spans, the statement GAR_k and its use for log resolution.
- **ResolutionInPositiveCharacteristicPartIII** owns the route of SR_k: symbol heights, chains of valuations, capped motions, the finite orthogonality test and the rounds of refinement. It also owns shifts of p-bases that do not lie in the subalgebra, whose denominators come from its own sections.
- **ResolutionInPositiveCharacteristicPartV** owns the route of RC_k: presentations, ample centres and their blow-ups. The Cartier filtration by C_e-stable subspaces is used there and in ResolutionInPositiveCharacteristicPartIII, and by no statement here.
- **LocalFieldsRamificationPartII** owns the Abhyankar inequality and, with the section added here, graded rings of valuations and Gauss valuations. The minimality of Gauss valuations compares with that of the monomial valuations of a regular local ring (LocalUniformization §1.2).
- **DerivedDeRhamCohomology** owns, with the section added here, p-bases of rings. For fields they are Tau Ceti's `TauCeti.IsPBasis`, and they compare with the p-monomial operators and Frobenius bases of NashBlowups §§5.1–5.3 and with the perfect 𝔽_p-algebras of EnhancedDerivedSheaves §E1.6.
- **DefectOfValuedFields** owns valuation bases, the inseparable defect and valued function fields without transcendence defect, with the sections added here on valuation p-bases. In height one a valuation p-basis is that of PadicDifferentialEquationsAndRigidCohomology §RD.0.48.
- **SaturationAndQuantifierElimination** owns saturation, Keisler's theorem and the theory of divisible ordered abelian groups, with the section added here on countable ordered groups.
- **LocalUniformization** owns domination of local rings by valuation rings, and **JetSchemesAndArcSpaces** owns Hasse–Schmidt derivations.
- **Mathlib** owns valuations, valuation subrings, the hyperreals, Hahn series and power series. **Tau Ceti** owns p-bases of fields, their coordinate derivations, and the comparison of regular and formally smooth local algebras.
- LogVolumesOfLabelledMatrices concerns a different notion of log volume. The log-volume change of 3.4 is a valuation of a Jacobian determinant of a change of p-basis.

## Exact supplier contracts

### From Mathlib

- `Valuation`, `ValuationSubring`, `ValuationSubring.valuation`, `LocalSubring.exists_le_valuationSubring`, `IsFractionRing`.
- `Hyperreal`, `Filter.Germ`, `hyperfilter`, `ArchimedeanClass.mk`.
- `HahnSeries`, `HahnSeries.orderTop`, `HahnSeries.leadingCoeff`, `OrderDual`, `Module.Free.exists_linearMap_injective_of_lift_rank_lt`, `Real.rank_rat_real`.
- `Subalgebra`, `Algebra.adjoin`, `Algebra.FiniteType`, `Algebra.EssFiniteType`, `Algebra.trdeg`, `IsNoetherianRing`, `MonoidWithZeroHom`, `AlgHom`.
- `PowerSeries`, `Derivation`, `Matrix.det`, `frobenius`, `LinearOrder`, `IsOrderedAddMonoid`, `Module`.
- For the added sections: `AddMonoidAlgebra`, `KaehlerDifferential`, `Algebra.FormallySmooth`, `IsRegularLocalRing`.

### From Tau Ceti

- `TauCeti.IsPIndependent`, `TauCeti.IsPIndependent.ne_zero`, `TauCeti.pMonomial`, `TauCeti.IsPBasis`, `TauCeti.IsPBasis.basis` (TauCeti/FieldTheory/Frobenius): p-independence and p-bases of a field over its subfield of p-th powers, and the basis of p-monomials.
- `TauCeti.IsPBasis.coordDerivation` (TauCeti/RingTheory/Derivation/PBasis.lean): the derivations dual to a p-basis.

### From TauCetiRoadmap.ResolutionInPositiveCharacteristic

§3.3 (smoothness off a subspace, resolving a subspace, and over a perfect field the equivalence of regular and formally smooth for local algebras essentially of finite type); §4.1 (ℕ^J-gradings and finite homogeneous spans); §4.2 (the statement GAR_k).

### From TauCetiRoadmap.LocalFieldsRamificationPartII

§5.3: algebraic independence from valuation independence, and the Abhyankar inequality. Added at the end of Layer 5, as §5.7, *graded rings of valuations*:

- (a) *The graded ring.* For a valuation v of a commutative ring A with values in Γ ∪ {∞}, support allowed, put gr_v A = ⊕_(γ ∈ Γ) {v ≥ γ}/{v > γ}, a Γ-graded domain (Tei03, §2.3). The initial form in_γ(a) is the class of a if v(a) = γ and 0 otherwise; the principal symbol sym(a) = in_(v(a))(a), 0 on the support, is multiplicative, and the symbols generate gr_v A additively. Prove:
  - for a and b of the same finite value γ, in_γ(a) = in_γ(b) exactly when v(a − b) > γ;
  - for a field k ⊆ A on which v is trivial, the symbols of a family are linearly independent over k exactly when the family has finite values and v(Σ c_i a_i) = min v(c_i a_i) for all c_i ∈ k;
  - if the symbols of x_1, …, x_n are algebraically independent over k, so are the x_i, and the value of a polynomial over k in them is the least value of its monomials; over a trivially valued base, the algebraic independence of §5.3 is the case of a standard family;
  - for a field K, the degree-zero part of gr_v K is the residue field κ_v, each nonzero homogeneous piece is a line over κ_v, and homogeneous symbols sym(x_i) are algebraically independent over κ_v exactly when the v(x_i) are linearly independent over ℤ.
- (b) *Gauss valuations.* Let M be a commutative monoid with unique sums (for instance ℕ^σ, ℤ^σ, or any torsion-free cancellative monoid) and γ : M → Γ additive. Then Σ a_m·χ^m ↦ min_m (v(a_m) + γ(m)) is a valuation v_γ of A[M]. It equals v on A, has v_γ(χ^m) = γ(m), and has trivial support when v has. Every valuation w of A[M] with w ≥ v on A and w(χ^m) ≥ γ(m) satisfies w ≥ v_γ. v_γ is monotone in (v, γ) and commutes with ordered maps of value groups and with ring maps into A. Hence, for an A-algebra B with a valuation w ≥ v on A and elements x_i with w(x_i) ≥ γ_i, w(P(x)) ≥ v_γ(P) for every polynomial P. The case of one variable and weight 0 is the Gauss valuation of ClassicalAdicEtaleCohomology §5.3. *Graded domains:* if a domain A is graded by a torsion-free abelian monoid M and χ : M → Γ is additive and injective, then f = Σ f_d ↦ min{χ(d) : f_d ≠ 0} is a valuation of A, hence of Frac A, with multiplicative leading-component map; every valuation w of A with w(f) ≥ χ(d) for all homogeneous f of degree d is ≥ it.
- (c) *The graded inequality.* For a field k ⊆ A on which v is trivial, trdeg_k gr_v A ≤ trdeg_k A, in ℕ ∪ {∞}.
  - For A → B and a valuation w of B restricting to v, gr_w B is a gr_v A-algebra. If v has trivial support, trdeg_(gr_v A) gr_w B ≤ trdeg_A B, and trdeg_k gr_w B = trdeg_k gr_v A when B is algebraic over A or a localisation of A.
  - For a field K ⊇ k, trdeg_(κ_v) gr_v K is the rational rank of Γ_v, so trdeg_k gr_v K = rr(Γ_v) + trdeg_k κ_v (Tei03, Proposition 3.5), and (a) gives the inequality for K/k.
  - If w is a coarsening of v (v(a) ≤ v(b) implies w(a) ≤ w(b), and supp w ⊆ supp v), then trdeg_k gr_v A ≤ trdeg_k gr_w A.
  - If trdeg_k gr_v K = trdeg_k K and K/k is finitely generated, then Frac(gr_v K) is finitely generated over k, gr_v K is generated over κ_v by the symbols of t_i and t_i⁻¹ for t_i whose values are a basis of Γ_v, and Γ_v is finitely generated.

*Needs* of the added section: LocalFieldsRamificationPartII §5.3; Mathlib `AddMonoidAlgebra`, `Algebra.trdeg`.

### From TauCetiRoadmap.SaturationAndQuantifierElimination

§0.2 (extension of partial elementary maps into saturated structures), §0.4 (Keisler's theorem: ultraproducts along countably incomplete ultrafilters are ℵ₁-saturated for countable languages), §3.1 (the language of ordered groups) and §3.2 (quantifier elimination and completeness for nontrivial divisible ordered abelian groups). Added at the end of Layer 3, as §3.5, *countable ordered groups in saturated groups*: let D be an ℵ₁-saturated nontrivial divisible ordered abelian group, for instance the additive group of an ultrapower of ℝ along a nonprincipal ultrafilter on ℕ (§0.4). Prove:

- (i) for countable subsets L < U of D, some element of D lies strictly between them;
- (ii) every countable ordered abelian group G embeds into D as an ordered group, and an ordered embedding of a subgroup of G extends to G;
- (iii) if D is the additive group of an ordered field, the embedding of (ii) can be chosen with all values infinitesimal.

Route: (i) is saturation for the type of an element of the cut, finitely satisfiable because D is dense without endpoints. (ii) The divisible hull of G is countable and divisible; by §3.2 an embedding between nontrivial divisible ordered groups is elementary, and §0.2 extends it one element at a time. (iii) By (i), some positive δ lies below every b/|e(g)|, for b a positive rational and g ≠ 0; then g ↦ δ·e(g) works.

*Needs* of the added section: SaturationAndQuantifierElimination §§0.2, 0.4, 3.1 and 3.2.

### From TauCetiRoadmap.DerivedDeRhamCohomology

§0.23 (p-bases of fields). Added at the end of Layer 0, as §0.27, *p-bases of rings*. For a commutative ring R with p = 0, a family (x_i) is *p-independent*, *p-spanning* or a *p-basis* when the map (c_e) ↦ Σ_e c_e^p·x^e, on finitely supported families indexed by exponents e of finite support with 0 ≤ e_i < p, is injective, surjective or bijective. For a p-basis the inverse gives the Cartier coefficients c_e(r), additive with c_e(a^p·r) = a·c_e(r). For fields this is Tau Ceti's `TauCeti.IsPBasis`. Prove:

- (a) A ring with a p-independent family is reduced. p-independent families, p-spanning families and p-bases pass to localisations and can be tested at the maximal ideals. A p-basis is a p^r-basis for every r ≥ 1. A p-independent family is algebraically independent over every perfect subfield. If the Frobenius of R is finite and x p-spans S⁻¹R, one m ∈ S has m^p·r in the image for all r.
- (b) For a p-basis (x_i), here and in (c), (d): the dx_i form a basis of Ω_(R/𝔽_p); a derivation is determined by, and may be prescribed on, the x_i; a family of the same finite size is a p-basis exactly when its Jacobian in the partial derivatives is invertible.
- (c) For a ring map f : R → S and y_i ∈ S with y_i^p = f(x_i), there is exactly one ring map g with g(r^p) = f(r) and g(x_i) = y_i.
- (d) Let σ : S → T be a surjection, with p = 0 in S, whose kernel is killed by Frobenius, or nilpotent, or such that S is complete for the kernel. For a ring map f : R → T and arbitrary lifts y_i of the f(x_i), there is exactly one g : R → S with σ∘g = f and g(x_i) = y_i. In particular a ring map f : R → A and power series y_i ∈ A[[T_1, …, T_s]] with constant terms f(x_i) determine one map R → A[[T]] with constant term f, and a perfect subring goes to constants.
- (e) For a map k → R of 𝔽_p-algebras: a p-spanning family of R coming from k makes R formally unramified over k; a p-basis of R containing the image of a p-spanning family of k makes R formally smooth; a p-basis of R that is the image of a p-spanning family of k makes R formally étale. So a ring with a p-basis is formally smooth over every perfect ring.
- (f) For fields: the p-rank is unchanged by finite extensions and does not grow in algebraic ones. A separable algebraic extension carries p-bases to p-bases, and an algebraic extension is separable exactly when a p-basis of the base stays p-independent; geometrically reduced extensions behave likewise. p-rank(K) ≤ p-rank(k) + trdeg(K/k), with equality for K/k finitely generated. For K finitely generated over a perfect k, a finite family is a p-basis exactly when it is a separating transcendence basis.
- (g) For a local ring R essentially of finite type over a perfect field k:
  - dim_κ Der(R, κ) = embdim R + trdeg_k κ ≥ trdeg_k R, with equality exactly when R is regular;
  - R is regular exactly when it has a finite p-basis, exactly when some p-spanning family has at most trdeg_k R elements, which is then a p-basis;
  - for regular R, a finite family is a p-basis exactly when derivations into κ may be prescribed freely on it; members of a p-basis in the maximal ideal are part of a regular system of parameters; partial parameters extend to a p-basis by members of any p-spanning family; and every p-spanning family contains a p-basis.

*Needs* of the added section: DerivedDeRhamCohomology §0.23 and the André–Quillen criteria of its Layer 0; Tau Ceti `TauCeti.IsPBasis`; Mathlib `KaehlerDifferential`, `Algebra.FormallySmooth`, `IsRegularLocalRing`.

### From TauCetiRoadmap.DefectOfValuedFields

§0.3 (valuation bases and valuation independence), §2.5 (inseparably defectless fields: [K : K^p] = (Γ : pΓ)·[κ : κ^p]) and §8.1 (valued function fields without transcendence defect). Two sections are added.

At the end of Layer 2, as §2.7, *valuation p-bases*. Let (K, V) have characteristic p and [K : K^p] = p^n. A p-basis x_1, …, x_n of K is a *valuation p-basis* when its p^n p-monomials form a valuation basis of K over K^p (§0.3): v(Σ_e c_e^p·x^e) = min_e v(c_e^p·x^e). In height one this is the valuation p-basis of PadicDifferentialEquationsAndRigidCohomology §RD.0.48 for a finite set. Prove:

- (a) for nonzero x_1, …, x_m (any m), the p-monomials are valuation independent over K^p exactly when the principal symbols of the x_i are p-independent in gr_v K (LocalFieldsRamificationPartII §5.7(a)), and then the x_i are p-independent; for units this says that their residues are p-independent in κ;
- (b) if the values of t_1, …, t_ρ are a basis of Γ/pΓ over 𝔽_p and u_1, …, u_τ are units whose residues are a p-basis of κ, the family (t, u) is p-independent with valuation-independent p-monomials, the p-basis form of the standard valuation basis of §0.3; so the largest m in (a) is log_p((Γ : pΓ)·[κ : κ^p]) ≤ n;
- (c) K has a valuation p-basis exactly when [K : K^p] = (Γ : pΓ)·[κ : κ^p], that is, by §2.5, exactly when K is inseparably defectless. Then every family as in (b) is one, and a valuation p-basis can be chosen with all entries in any prescribed subring with fraction field K (replace t = a/b by a·b^(p−1));
- (d) for a composite V = W ∘ V̄ with Γ_W free of finite rank on the values of t_1, …, t_ρ, if u_1, …, u_τ are units of W whose residues have valuation-independent p-monomials for V̄ over κ_W^p, then (t, u) has valuation-independent p-monomials for V.

*Needs* of the added section: DefectOfValuedFields §§0.3 and 2.5; LocalFieldsRamificationPartII §5.7(a).

At the end of Layer 8, as §8.5, *valuation p-bases of function fields*. Let F/k be a function field over a field k and V ⊇ k a valuation of F.

- (a) V is without transcendence defect (§8.1) exactly when trdeg_k gr_v F = trdeg_k F (LocalFieldsRamificationPartII §5.7(c)).
- (b) If k is perfect of characteristic p, V is without transcendence defect exactly when F has a valuation p-basis (§2.7), exactly when F is inseparably defectless. Such a basis has trdeg(F/k) elements, is a separating transcendence basis of F/k, and can be chosen in any finitely generated k-subalgebra with fraction field F.

Route: (a) trdeg_k gr_v F = rr(Γ) + trdeg_k κ (LocalFieldsRamificationPartII §5.7(c)). (b) If V is without transcendence defect, §8.1 gives Γ ≅ ℤ^ρ and κ finitely generated of transcendence degree τ, so (Γ : pΓ) = p^ρ, [κ : κ^p] = p^τ and [F : F^p] = p^(ρ+τ) (DerivedDeRhamCohomology §0.23). Conversely (Γ : pΓ) ≤ p^(rr Γ) and [κ : κ^p] ≤ p^(trdeg κ/k), and the Abhyankar inequality (LocalFieldsRamificationPartII §5.3) forces equality. The rest is §2.7(c) and *p-bases of rings* (f).

*Needs* of the added section: DefectOfValuedFields §§2.7 and 8.1; LocalFieldsRamificationPartII §§5.3 and 5.7; DerivedDeRhamCohomology §§0.23 and 0.27.

### From TauCetiRoadmap.LocalUniformization

§0.1: every local subring of a field is dominated by a valuation ring of the field.

### From TauCetiRoadmap.JetSchemesAndArcSpaces

§0.2: Hasse–Schmidt derivations, and the description of those of infinite order as algebra maps into power series with constant term the identity.

## References

- **OAI26lib.** OpenAI, the formal library of the repository openai/math, folder lean/OAI, at commit 25d68c0 (the update of December 19, 2026), Apache-2.0. Machine-written and not refereed; consulted as text for definitions, statements and proof routes, with nothing built or run. Modules are cited by the short names of the Conventions, with declaration names.
- **Tei03.** B. Teissier, *Valuations, deformations, and toric geometry*, arXiv:math/0303200v1, 2003: §2.3 (the graded ring of a valuation) and Proposition 3.5 (its transcendence degree), for *graded rings of valuations* (a) and (c).
