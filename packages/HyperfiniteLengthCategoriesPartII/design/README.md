# Roadmap: hyperfinite length categories, part II: scales, residue fields and residue sums

**Summary.** The results this roadmap ultimately serves are arithmetic and are stated given named
inputs: for an elliptic curve over ℚ, every zero of the completed L-function lies on the central
line Re s = 1 (ZerosOfEllipticLFunctions) and the rank equals the order of vanishing of the
L-function at s = 1 (RankAndOrderOfVanishing); for an abelian variety over a number field, the
Tate–Shafarevich group is finite (TateShafarevichFiniteness). They are reached through the later
parts of this family, HyperfiniteLengthCategoriesPartIII to HyperfiniteLengthCategoriesPartVI,
whose arena of views gives the metric on flags in a sampling theorem used where the source
collection's formal development assembles its proofs of all three. This part supplies the values that lengths
take there: residue fields at scales, with residue sums and integrals.

The roadmap works in the hyperreal field ℝˢ of the collection's universe, with its transfer
principle, horizon and legal families. Orders of magnitude are compared by the relations x ≼_g y
(|x| ≤ s_gⁿ|y| for some standard n, s_g = max(2, |g|)). A *scale* G is a growth class of elements
below the horizon, with a value v(G) ≥ 2; x is *moderate* at G if bounded by a standard power of
v(G), and *tiny* if below every standard negative power. The residue field R_G is realised inside
ℝˢ as a maximal subfield of moderate elements containing the standard reals, with a residue map res
onto it that is 0 off the moderate elements.

The headline theorems:

- *Density.* ℝˢ has the countable saturation property (S) for polynomial inequalities; hence the
  scales form a dense linear order with least element (the finite elements) and no largest
  element.
- *The residue field.* ℝˢ is real closed. For every scale G, every moderate x is infinitely close
  at G to exactly one element of R_G, and res restricted to the moderate elements is a monotone
  ring homomorphism onto R_G whose kernel is the set of tiny elements.
- *Exact extrema.* For every scale G, every legal R_G-valued family on a nonempty testable index
  type attains its maximum and its minimum, and every legal map R_G → R_G attains its maximum on
  every closed interval.
- *Residue integrals and sums.* For an internal finitely supported measure with testable support
  and moderate mass, the residue integral of legal R_G-valued integrands is linear, monotone,
  satisfies the Cauchy–Schwarz inequality and Fubini's theorem; residue sums over small index
  types telescope along every internal strict total order.

HyperfiniteLengthCategories supplies the universe: ℝˢ, internal types, transfer, the horizon,
testable types, legality and countable saturation. ValuationsOfOrderedFields supplies the valuation
theory that the first two layers specialise: the ring at a scale, fields of representatives and the
density of growth classes under (S). RealRootCountingAndIsolation turns intermediate values into
real closedness. NonstandardExtensionsAndTransfer states counterparts of Layers 3 and 4 in
ultrapowers; they are compared, not applied.

Below, Layer 1 treats orders of magnitude, scales and their density; Layer 2 the residue field, the
residue map and the legal calculus of R_G; Layer 3 extrema and meshes; Layer 4 measures, residue
integrals, sums, averages and telescoping; Layer 5 the collection's fixed scales and internal
permutations.

## Conventions

- **Numbering.** This roadmap's family cites its sections by the numbers §1–§14. Section N is the
  section L.N of Layer L here: §§1, 2 and 4 are 1.1, 1.2 and 1.4, §§5–7 are 2.5–2.7, §§8–9 are
  3.8–3.9, §§10–13 are 4.10–4.13 and §14 is 5.14; so §12(b), for instance, is 4.12(b). Clause
  letters are kept. A clause this roadmap adds takes the next free letter: 1.2(f), 1.4(c), 2.5(d),
  2.6(d) and 4.10(e). The family's §3 is HyperfiniteLengthCategories §13, stated there and not
  here: its §3(a) is HyperfiniteLengthCategories §13(a), its §3(b) is §13(b) with §13(d) of that
  roadmap, its §3(c) is §13(c) and its §3(d) is §13(e) there. The family's §1(a), the four
  comparison relations, is ValuationsOfOrderedFields §2.3, recalled in 1.1(a).
- **The universe.** Sections of HyperfiniteLengthCategories are cited by the numbers §1–§13 under
  which its family cites them. From there: ℝˢ is an ordered field containing the hypernaturals ℕˢ,
  and std : ℝ → ℝˢ is an injective ordered ring map (its §7(a)–(b)); internal types and maps,
  internal predicates (IPred I) with their internal subtypes, internally finite types with
  internal cardinality |I|ₕ ∈ ℕˢ, [n] = {i ∈ ℕˢ : i < n}, internal products, pairs and dependent
  sums (its §6(a)–(c)), and the infinite hypernatural idx (its §6(e)); transfer (its §§4–5);
  horizonN = max(idx, horizonCount(idx)) ∈ ℕˢ (its §§3(c) and 8(a)), and H, its image in ℝˢ;
  testable types (internally finite with |I|ₕ ≤ horizonNⁿ for a standard n) and probes (its
  §8(b)); plots and legal elements, functions, predicates and families, presented laws (its §9);
  legality on internal types (its §10); the closure rules (its §11); packing, sections, presented
  families and selection (its §12); the internal exp, log, ⌊·⌋, ⌈·⌉ and √x (the square root of
  max(x, 0)) on ℝˢ (its §7(c)); and countable saturation (its §13). "Standard n" means n ∈ ℕ ⊆ ℕˢ.
- **Orders of magnitude.** For an ordered field K (Mathlib `Field`, `LinearOrder`,
  `IsStrictOrderedRing`) and g ∈ K, s_g = max(2, |g|), and ≼_g, ≺_g, ≤ₐ_g, =ₐ_g are the comparison
  relations of ValuationsOfOrderedFields §2.3, with P_g and m_g the ring at the scale g and its
  maximal ideal there. In ℝˢ the exponents n range over the standard naturals. At g = 2 we write ≼
  and ≺: x ≼ 1 says that x is finite, x ≺ 1 that x is infinitesimal, 1 ≺ x that x is infinite.
  Witness of the cap at 2: s_(1/2) = 2, so 2 ≼_(1/2) 1 (2 ≤ 2¹); with |g| in place of s_g it would
  fail, since 2 ≤ (1/2)ⁿ for no n, although 2 and 1 are both finite.
- **Letters.** G and F are scales, g = v(G) and h = v(F) their values, elements of ℝˢ; in 4.13 F ≤ G
  is a second, smaller scale. In ValuationsOfOrderedFields a "scale" is an element g of K; here it
  is a class G, and g = v(G). "Moderate" and "tiny" without a scale are at the fixed scale G of the
  section.
- **The collection's words.** *Testable*, *probe*, *plot* and *legal* are those of
  HyperfiniteLengthCategories. *Small* (2.7(d)), *slim* (4.10(c)) and *light* (4.12(a)) are defined
  where they first appear; "small at G" has nothing to do with Mathlib's universe-smallness class.
  *Mesh* (3.9) means the testable index type [horizonN] with its weights.
- **Junk values.** res is 0 off the moderate elements (2.6(b)); 1/0 = 0 in every field; √x = 0 for
  x < 0; ∫f dμ uses a chosen internal function agreeing with f on the support and has some fixed
  value when there is none (4.10(b)); the residue integral is 0 when f has no legal approximation
  on the support (4.11(c)); horizonN − 1 is used only with horizonN ≥ 1.
- **Reading the library.** OAI26lib is the formal library of the repository openai/math at commit
  25d68c0; every path of a Locator line is under its folder lean/OAI/NumberTheory, and a Locator
  line names the files and declarations of a section in plain type. It is machine-written and
  unrefereed and is consulted as text. Every statement of 1.1–5.14 taken from the family's
  sections, except the remark 2.5(c), is proved there by a declaration with a closed proof term,
  and none of the files named contains `sorry`, an axiom or `native_decide`; 2.5(c) is proved in
  that library only inside the proof of 2.5(b), for polynomials over C_G. The clauses this roadmap
  adds (1.2(f), 1.4(c), 2.5(d), 2.6(d), 4.10(e)) are not stated there. "Status: T1" says that the
  route written in the section is complete from Mathlib, the cited sections of the named
  roadmaps and earlier sections. OAI26TSF, the manuscript, is cited by printed number and page;
  its statements are compared, never used.

## Layer 1: orders of magnitude and scales

This layer states the laws of the comparison relations in every ordered field, the scales of ℝˢ
below its horizon with moderate and tiny elements, and the density of scales.

### 1.1 Laws of orders of magnitude

Let K be an ordered field and g, h ∈ K.

- **(a)** *The relations.* x ≼_g y when |x| ≤ s_gⁿ·|y| for some n ∈ ℕ; x ≺_g y when y ≼_g x fails;
  x ≤ₐ_g y when max(x − y, 0) ≺_g 1; x =ₐ_g y when x − y ≺_g 1. These are the four relations of
  ValuationsOfOrderedFields §2.3, and §2.3(d) there identifies them with divisibility in the ring
  P_g at the scale g and with membership in its maximal ideal m_g: x ≼_g y if and only if
  x ∈ y·P_g; x ≺_g y if and only if y ≠ 0 and x/y ∈ m_g; x ≤ₐ_g y if and only if
  max(x − y, 0) ∈ m_g; x =ₐ_g y if and only if x − y ∈ m_g.

Prove:

- **(b)** *The laws.*
  - ≼_g is reflexive and transitive. If x ≼_g y and z ≼_g w, then xz ≼_g yw; if x ≼_g y, then
    xⁿ ≼_g yⁿ for every n ∈ ℕ; if x ≼_g z and y ≼_g z, then x + y ≼_g z. If x ≼_g 0, then x = 0.
  - If x ≺_g y, then |x| < |y| and y ≠ 0. If x ≼_g y and y ≺_g z, or x ≺_g y and y ≼_g z, then
    x ≺_g z.
  - ≤ₐ_g is a preorder and =ₐ_g an equivalence relation. If x ≤ₐ_g y and x′ ≤ₐ_g y′, then
    x + x′ ≤ₐ_g y + y′, and likewise for =ₐ_g. If x =ₐ_g y and c ≼_g 1, then cx =ₐ_g cy. If
    x ≤ₐ_g y, c ≥ 0 and c ≼_g 1, then cx ≤ₐ_g cy.
  - If x ≼_g y and s_g ≼_h 1, then x ≼_h y.

*Proof route.* P_g is a convex ring of K with maximal ideal m_g (ValuationsOfOrderedFields §2.3(a)),
and (a) turns each law into a property of a valuation ring and its maximal ideal: P_g is closed
under products and m_g is an ideal of P_g, convex by ValuationsOfOrderedFields §2.1(b). Directly:
|x + y| ≤ (s_gᵃ + s_gᵇ)|z| ≤ s_g^(max(a, b)+1)|z| as s_g ≥ 2; x ≺_g y gives |x| < |y| by the case
n = 0; and max(cx − cy, 0) = c·max(x − y, 0) for c ≥ 0. The last law: |x| ≤ s_gⁿ|y| and
s_g ≤ s_hᵐ give |x| ≤ s_h^(mn)|y|.

*Needs:* ValuationsOfOrderedFields §§2.1 and 2.3.

**Checks.**

- *An archimedean field.* In ℝ, m_g = {0} for every g: x ≼_g y holds for all x and all y ≠ 0,
  x ≺_g y holds exactly when x = 0 ≠ y, and x =ₐ_g y exactly when x = y.
- *Nonnegative factors.* 1 ≤ₐ_g 2, but (−1)·1 ≤ₐ_g (−1)·2 fails in every ordered field, since
  max(−1 + 2, 0) = 1 is not ≺_g 1: the product law for ≤ₐ_g needs c ≥ 0.
- *Change of scale.* In ℝ(t) ordered with t above ℝ: t ≼_t 1 (n = 1) but t ≼_2 1 fails. Here
  s_2 = 2 ≼_t 1, so the last law passes from g = 2 to h = t, while s_t = t ≼_2 1 fails, so nothing
  passes from g = t to h = 2.

Status: T1. Locator: OAI26lib, RankCircuits/Trop/Defs.lean (Grow, Much, AlmostLE, AlmostEq),
RankCircuits/Trop/Basic.lean (scale, two_le_scale, Grow.refl, Grow.trans, Grow.zero, Grow.eq_zero,
Grow.mul, Grow.pow, Grow.add, Grow.mono_scale, Much.abs_lt, Much.nonzero, Grow.trans_much,
Much.trans_grow) and RankCircuits/Trop.lean (AlmostLE.refl, AlmostLE.trans, AlmostEq.symm,
AlmostEq.trans, AlmostLE.add, AlmostEq.add, AlmostLE.mul_left_nonneg, AlmostEq.mul_left). The
manuscript's moderate, negligible and equal-through-A quantities (OAI26TSF, Definition 5.21,
p. 80) are the case of one fixed scale.

### 1.2 The horizon and the scales

Prove:

- **(a)** H > 0 and 1 ≺ H. Call x ∈ ℝˢ *below the horizon* if 1 ≺_x H.
- **(b)** *Scales.* Call x, y ∈ ℝˢ equivalent if x ≼_y 1 and y ≼_x 1. Being below the horizon is a
  property of the class. A *scale* is a class G of elements below the horizon; r_G is a chosen
  element of G; of(x) is the class of an x below the horizon, and ⊥ = of(2). The *value* of a scale
  is v(⊥) = 2 and v(G) = max(2, |r_G|) for G ≠ ⊥. Then v(G) ≥ 2, v(G) is below the horizon,
  of(v(G)) = G, and v(of(x)) is equivalent to x.
- **(c)** *Order.* G ≤ G′ means v(G) ≼_v(G′) 1, and G < G′ means 1 ≺_v(G) v(G′). This is a linear
  order on the scales with least element ⊥, the relation < is its strict order, and v is strictly
  increasing.
- **(d)** *Moderate and tiny elements.* x ∈ ℝˢ is *moderate at G* if x ≼_v(G) 1, equivalently
  |x| ≤ v(G)ⁿ for a standard n, and *tiny at G* if x ≺_v(G) 1, equivalently |x| < v(G)^(−n) for
  every standard n. For x below the horizon, of(x) ≤ G if and only if x is moderate at G.
  - The moderate elements contain 0 and 1 and are closed under sums, differences, products,
    negation, absolute value, max, min and natural powers.
  - The tiny elements are moderate, contain 0, and are closed under sums, differences, negation,
    absolute value, max, min and products with moderate elements.
  - Moderate at G implies moderate at every G′ ≥ G; tiny at G implies tiny at every G′ ≤ G.
  - For r ∈ ℝ, std r ≼ 1, and either std r = 0 or 1 ≼ std r; so std r is moderate at every scale.
- **(e)** An internally finite type I is testable if and only if |I|ₕ ≼_H 1.
- **(f)** *General form.* Let K be an ordered field and H′ ∈ K with 1 ≺ H′. Define the elements of
  K below H′, the equivalence, the scales of K below H′, r_G, of, ⊥, the value v, the order, and
  moderate and tiny elements at a scale word for word as in (a)–(d), with H′ in place of H. Then
  (b), (c) and (d) hold in K, with n ∈ ℕ in place of a standard n and, in the last clause of (d),
  f(r) in place of std r for any ordered ring embedding f : ℝ → K. The scales of K below H′, with
  this order, are the growth classes [x] < [H′] of ValuationsOfOrderedFields §4.1, ⊥ being [2];
  moderate and tiny at G mean membership in P_v(G) and in m_v(G). (b)–(d) are the case K = ℝˢ,
  H′ = H.

*Proof route.* (a) horizonN ≥ idx ≥ std n for every n ∈ ℕ (HyperfiniteLengthCategories §§6(e)
and 13(b)), so H > std(2ⁿ) for every n ∈ ℕ; hence H > 0 and 1 ≺ H. (b)–(d) and (f): x ≼_y 1 says x ∈ P_y, and by
ValuationsOfOrderedFields §2.3(a) x ∈ P_y if and only if P_x ⊆ P_y; so equivalent elements have
the same ring, and "below the horizon", which says H ∉ P_x, is a property of the class.
ValuationsOfOrderedFields §4.1(a) and (c) identify the classes with the growth classes, ordered
by inclusion of rings, the classes below the horizon with those below [H], and the least class
with [2]; v(G) is a representative of G at least 2, with s_v(G) = v(G). Moderate means
x ∈ P_v(G) and tiny means x ∈ m_v(G) (ValuationsOfOrderedFields §2.3(d)), a convex ring and its
maximal ideal; P_g ⊆ P_h and m_h ⊆ m_g when g ∈ P_h (ValuationsOfOrderedFields §2.3(a)). For
std r: |r| ≤ 2ⁿ for some n, transferred (HyperfiniteLengthCategories §§5 and 7), and the same for
1/r when r ≠ 0. (e) Testable means |I|ₕ ≤ horizonNⁿ for a standard n (HyperfiniteLengthCategories
§8(b)), and s_H = H.

*Needs:* 1.1; ValuationsOfOrderedFields §§2.3 and 4.1; HyperfiniteLengthCategories §§5, 6, 7, 8
and 13.

**Checks.**

- *The least scale.* At ⊥, moderate means finite and tiny means infinitesimal, since s_2 = 2.
- *The value at ⊥ is not read off a representative.* 0 and 2 are equivalent (0 ≼_2 1, and
  2 ≼_0 1 since s_0 = 2), so the class ⊥ contains 0, and a value |r_⊥| could be 0; the definition
  v(⊥) = 2 and the cap at 2 keep v ≥ 2.
- *Directions of monotonicity.* For a scale G > ⊥, g = v(G) is infinite: g is moderate at G but not
  at ⊥, and 1/g is tiny at ⊥ but not at G, since |1/g| < g^(−2) fails.
- *Equal and distinct scales.* of(idx) = of(idx²), since idx² ≼_idx 1 and idx ≼_(idx²) 1; and
  of(idx) < of(2^idx), since 2^idx > idxⁿ for every standard n. Both are below the horizon by
  5.14(c), as 2^idx ≤ Q_0.

Status: T1. Locator: OAI26lib, RankCircuits/NSA/Scale.lean (scaleSetoid, horizonH, horizon_inf,
BelowHorizon, Scale, Scale.of, Scale.of_eq_of, Scale.v, Scale.v_bot, Scale.two_le, Scale.below,
Scale.of_v, Scale.v_of, Scale.le_def, Scale.lt_def, Scale.eq_def, the LinearOrder and OrderBot
instances on Scale, Scale.v_strictMono, Scale.Mod, Scale.Tiny, Scale.of_le, Scale.mod_iff,
Scale.tiny_iff, Scale.Mod.mono, Scale.Tiny.mono, the closure laws Scale.mod_one to Scale.Mod.pow,
grow_std, trop_std, Scale.mod_std, testable_iff_card). The manuscript fixes one infinite scale
(OAI26TSF, Definition 5.21, p. 80), where this roadmap has a type of scales, all below the
horizon, whose least element is the class of the finite elements; its power gap from A to B
(OAI26TSF, Definition 5.22, p. 80) is G < G′.

### 1.4 Density of scales

Prove:

- **(a)** Between two scales G < G′ there is a third, and every scale has a larger one: the scales
  are densely ordered and have no largest element.
- **(b)** mid(G, G′) is a chosen scale strictly between G and G′ when G < G′, and G otherwise; when
  G < G′, 1 ≺_v(G) v(mid(G, G′)) and 1 ≺_v(mid(G, G′)) v(G′).
- **(c)** ℝˢ has property (S) of ValuationsOfOrderedFields §4.2: if (p_n), n ∈ ℕ, is a sequence in
  ℝˢ[X] such that for each N some x ∈ ℝˢ has p_n(x) > 0 for all n ≤ N, then some x ∈ ℝˢ has
  p_n(x) > 0 for all n.

*Proof route.* (c) For p ∈ ℝˢ[X], x ↦ p(x) is the action of an internal map ℝˢ → ℝˢ, by induction
on p (constants, sums, and products with the identity, each internal by transfer:
HyperfiniteLengthCategories §§5, 6 and 7). So the conditions p_n(x) > 0 are internal predicates on
ℝˢ, and countable saturation for internal predicates (HyperfiniteLengthCategories §13(e)) gives a
common point. (a) By (c) and ValuationsOfOrderedFields §4.2(c), between two growth classes
[g] < [h] of ℝˢ lies a third. For G < G′ take g = v(G) and h = v(G′); for the second claim take
h = H, as v(G) is below the horizon. The class [t] so found lies below [h] ≤ [H], so t is below
the horizon, and G″ = of(t) has G < G″, and G″ < G′ in the first case (1.2(c) and
ValuationsOfOrderedFields §4.1(c)). (b) is a choice from (a), and G < G″ < G′ unfolds to the two
gaps by 1.2(c). The formal library proves (a) directly from saturation for legal predicates, with
the conditions 2 ≤ t, v(G)ⁿ < t and tⁿ < b, which are the conditions of the route of
ValuationsOfOrderedFields §4.2(c).

*Needs:* 1.2; ValuationsOfOrderedFields §§4.1 and 4.2; HyperfiniteLengthCategories §§5, 6, 7 and
13.

**Checks.**

- *A scale strictly between ⊥ and of(idx).* Let m = ⌊√(log₂ idx)⌋ ∈ ℕˢ and t = 2ᵐ. As idx is
  infinite, log₂ idx and m are infinite, so t is infinite and of(t) > ⊥; for every standard n,
  tⁿ ≤ 2^(n·√(log₂ idx)) < 2^(log₂ idx) = idx, since n < √(log₂ idx); so 1 ≺_t idx and
  ⊥ < of(t) < of(idx).
- *Saturation is what is used.* The ordered field ℝ(t) with t above ℝ has the two growth classes
  [2] < [t] and nothing between: it fails (S), and the conclusion of (a) fails for its scales
  below H′ = t² in the sense of 1.2(f), since ⊥ is the only one and is then a largest scale.

Status: T1. Locator: OAI26lib, RankCircuits/NSA/Between.lean (dense_aux, the DenselyOrdered and
NoMaxOrder instances on Scale, Scale.mid, Scale.mid_gap).

### Examples

- The scales of(std 7) = ⊥ < of(idx) = of(idx³) < of(2^idx) < QS_0 < QS_1, with values 2, idx up
  to equivalence, 2^idx and Q_0, Q_1 of 5.14 up to equivalence; std(10⁶) is moderate and not tiny
  at every scale, and 1/idx is tiny at ⊥ and not tiny at of(idx).
- In the general form 1.2(f) with K = ℝ(t), t above ℝ, and H′ = t², the scales are ⊥ = [2] and
  [t] = [t²]: H′ is not below itself, and t is below H′ only if 1 ≺_t t², which fails. So the only
  scale below H′ is ⊥.

### Dependencies

1.1 needs ValuationsOfOrderedFields §§2.1 and 2.3. 1.2 needs 1.1, ValuationsOfOrderedFields
§§2.3 and 4.1, and HyperfiniteLengthCategories §§5–8 and 13. 1.4 needs 1.2, ValuationsOfOrderedFields
§§4.1 and 4.2, and HyperfiniteLengthCategories §§5–7 and 13.

## Layer 2: the residue field at a scale

Fix a scale G and write g = v(G); moderate and tiny mean at G. This layer realises the residue
field P_g/m_g inside ℝˢ, states the residue map and its laws, and gives the residue field its law
of legal families.

### 2.5 The coefficient field at a scale

Call a subfield of ℝˢ *moderate* if all its elements are moderate. Prove:

- **(a)** There is a moderate subfield of ℝˢ containing std(ℝ) and maximal among the moderate
  subfields; C_G is a chosen one. It exists by Zorn's lemma, the union of a nonempty chain of
  moderate subfields being a moderate subfield. The nonzero elements of C_G are not tiny.
- **(b)** Every moderate x has some z ∈ C_G with x =ₐ_g z.
- **(c)** *Intermediate values.* For every polynomial p over ℝˢ and all x, y ∈ ℝˢ with
  min(p(x), p(y)) ≤ 0 ≤ max(p(x), p(y)), some z between x and y has p(z) = 0.
- **(d)** ℝˢ is real closed (Mathlib `IsRealClosed`).

*Proof route.* (c) p agrees with an internal map ℝˢ → ℝˢ that is internally continuous, by
induction on p (constants, sums and products with the identity, each by transfer:
HyperfiniteLengthCategories §§5, 6 and 7); the transfer of the intermediate value theorem on an
interval (Mathlib `intermediate_value_uIcc`) gives z. (d) If a < b and p(a)·p(b) < 0, (c) gives a
root z between a and b, and z ≠ a, b; so ℝˢ has the intermediate value property for polynomials
and is real closed (RealRootCountingAndIsolation §1.1). (a) Zorn's lemma (Mathlib
`zorn_le_nonempty₀`) on the moderate subfields containing std(ℝ), which is moderate by 1.2(d); the
union of a nonempty chain is a subfield (Mathlib `Subfield.mem_iSup_of_directed`), moderate as each
element lies in a member. A moderate subfield is a subfield contained in the convex ring P_g, so
this is ValuationsOfOrderedFields §3.3(a) with A = P_g and C₀ = std(ℝ). For nonzero c ∈ C_G,
1/c ∈ C_G is moderate, so |c| ≥ g^(−n) for some standard n and c is not tiny. (b) By (d),
ValuationsOfOrderedFields §3.3(b) applies to K = ℝˢ, A = P_g and C = C_G: P_g = C_G ⊕ m_g. The
formal library proves (b) by a route of its own that does not pass through henselianity: if x is
moderate and not in C_G, maximality makes some polynomial over C_G tiny and nonzero at x; a Newton
step x ↦ x − 2p(x)/p′(x) together with (c) gives a root within a tiny distance; and division with
remainder lowers the degree.

*Needs:* 1.1 and 1.2; ValuationsOfOrderedFields §§2.3 and 3.3; RealRootCountingAndIsolation §1.1;
HyperfiniteLengthCategories §§5, 6 and 7; Mathlib `intermediate_value_uIcc`, `zorn_le_nonempty₀`,
`Subfield.mem_iSup_of_directed`, `IsRealClosed`.

**Checks.**

- *The least scale.* At ⊥, P_2 is the ring of finite elements and C_⊥ = std(ℝ), the only maximal
  moderate subfield containing std(ℝ) (ValuationsOfOrderedFields §3.3(c)).
- *C_G is a choice.* For G > ⊥, g is infinite, hence transcendental over std(ℝ), and so is g + 1/g;
  the subfields std(ℝ)(g) and std(ℝ)(g + 1/g) are moderate (a quotient of two real polynomials at
  an element u with g/2 ≤ u ≤ 2g is bounded by a standard power of g). No moderate subfield contains
  both, since it would contain the nonzero tiny element 1/g. So maximal moderate subfields
  containing std(ℝ) are not unique.
- *(b) needs moderateness.* H is not moderate, and no z ∈ C_G has H =ₐ_g z, since H − z is not even
  moderate.
- *(c) needs its closed form.* For x = y with p(x) = 0 the root is x itself, which no form with a
  root strictly between x and y provides.

Status: T1 (statement (c) is argued here; the library proves it inside Coefficient.lean for
polynomials over C_G). Locator: OAI26lib, RankCircuits/NSA/Coefficient.lean (Scale.IsModField,
Scale.coefficientChoice, Scale.coefficient, Scale.std_mem, Scale.mod_mem, Scale.nontiny_mem,
mod_eval, denominator, shift, eval_internal, iv, newton, lift_induct, Scale.coefficient_surj). The
manuscript takes the ordered quotient field (OAI26TSF, Definition 5.21, p. 80); realising it as a
subfield is the library's choice.

### 2.6 The residue field and the residue map

Prove:

- **(a)** *The residue field.* R_G is C_G with the field operations and the order of ℝˢ, an
  ordered field. val : R_G → ℝˢ is the inclusion; it is injective, preserves the field operations,
  natural and integer powers, max, min, absolute value and the order, and has moderate values.
  ofReal(r) = std r ∈ R_G for r ∈ ℝ. For x, y ∈ R_G: if x ≠ y, then val x − val y is not tiny;
  x = y if and only if val x =ₐ_g val y; x ≤ y if and only if val x ≤ₐ_g val y; x < y if and only if
  val y ≤ₐ_g val x fails. The relations of 1.1 computed in the ordered field R_G agree with those of
  the values: x ≼_k y in R_G if and only if val x ≼_(val k) val y in ℝˢ, and likewise for ≺, ≤ₐ
  and =ₐ.
- **(b)** *The residue map.* res : ℝˢ → R_G sends a moderate x to the element z of 2.5(b), which is
  unique by (a), and every other x to 0. For moderate x, y:
  - x =ₐ_g val(res x); res x = res y if and only if x =ₐ_g y; res x ≤ res y if and only if
    x ≤ₐ_g y;
  - res commutes with sums, differences, products, natural powers, max, min and absolute value;
  - if x is not tiny, then res(1/x) = 1/res x and res(y/x) = res y/res x.

  For all x ∈ ℝˢ: res(−x) = −res x; if x =ₐ_g val z with z ∈ R_G, then res x = z; res(val z) = z;
  res(std r) = ofReal(r); and res fixes 0, 1 and the images of the naturals, integers and
  rationals.
- **(c)** *Square roots.* For x ∈ R_G put √x = res(√(val x)). Then √x ≥ 0, (√x)² = max(x, 0) and
  val √x = √(val x); so C_G contains the square roots of its nonnegative elements. For moderate y,
  res(√y) = √(res y).
- **(d)** *General form.* Let K be an ordered real closed field, A a convex ring of K with maximal
  ideal m, and C a subfield of K contained in A and maximal among such subfields
  (ValuationsOfOrderedFields §3.3(a)), with the order of K. Define res_C(x) = ρ(x) for x ∈ A, ρ the
  retraction of ValuationsOfOrderedFields §3.3(b), and res_C(x) = 0 for x ∉ A. Then (a)–(c) hold
  with K, A, m, C and res_C in place of ℝˢ, the moderate elements, the tiny elements, C_G and res,
  with x − y ∈ m in place of x =ₐ_g y, max(x − y, 0) ∈ m in place of x ≤ₐ_g y, the square root of
  max(x, 0) in K in place of √, and, given an ordered ring embedding f : ℝ → K with f(ℝ) ⊆ C, f in
  place of std. (a)–(c) are the case K = ℝˢ, A = P_g, C = C_G and f = std.

*Proof route.* (d), which gives (a)–(c) by 2.5(d) and ValuationsOfOrderedFields §2.3. Every claim
is ValuationsOfOrderedFields §3.3(b) read through its definitions: ρ is a monotone ring
homomorphism A → C, the identity on C, with kernel m, and c ≠ c′ in C gives c − c′ ∉ m. Hence
val x − val y ∈ m exactly when x = y; and max(x − y, 0) ∈ m holds exactly when x ≤ y or
x − y ∈ m (ValuationsOfOrderedFields §2.3(d)), that is when x ≤ y. Uniqueness in (b) is (a). The
laws of res: for instance x + y − (ρx + ρy) and xy − ρx·ρy = x(y − ρy) + ρy(x − ρx) lie in m, m
being an ideal of A; a monotone map of linear orders commutes with max and min; if x ∈ A ∖ m, then
1/x ∈ A and ρ(1/x)·ρ(x) = 1. If x ∉ A, then −x ∉ A, so res(−x) = 0 = −res x. The relations of 1.1
pass along val because val is an injective ordered field map with s_(val k) = val(s_k). (c) √(val x)
lies between 0 and max(1, |val x|), so it is moderate; (√x)² = res(max(val x, 0)) = max(x, 0);
√x ≥ 0 by monotonicity of res; val √x and √(val x) are nonnegative with the same square; the last
claim likewise. For ℝˢ the square root is the internal one (HyperfiniteLengthCategories §7(c)).

*Needs:* 1.1, 1.2 and 2.5; ValuationsOfOrderedFields §§2.3 and 3.3; HyperfiniteLengthCategories
§7.

**Checks.**

- *The least scale.* At ⊥, R_⊥ = std(ℝ) and res x = std(st x) on finite x, with st Mathlib's
  `ArchimedeanClass.stdPart`, and res x = 0 on infinite x (ValuationsOfOrderedFields §3.3(c)).
- *res is not monotone on all of ℝˢ.* At ⊥, 1 ≤ idx, but res(idx) = 0 < 1 = res(1): the order law of
  (b) needs moderate arguments.
- *Quotients need a non-tiny denominator.* For tiny x ≠ 0, res(x/x) = res 1 = 1, while
  res x/res x = 0/0 = 0. Inversion alone commutes with res at every x ∈ ℝˢ under 1/0 = 0: for x
  tiny or not moderate both res(1/x) and 1/res x are 0.
- *R_G is archimedean only at ⊥.* For G > ⊥ and standard n, res(g) − n = res(g − n) > 0, as g − n
  is positive and not tiny; so 1 ≺ res(g) in the ordered field R_G, while R_⊥ = std(ℝ) is
  archimedean.

Status: T1. Locator: OAI26lib, RankCircuits/NSA/Residue.lean (Scale.R and its Field, LinearOrder
and IsStrictOrderedRing instances, R.val, R.val_injective, R.mod, Scale.res, val_zero to val_abs,
val_eq, val_le, val_lt, gap, eq_iff, le_iff, lt_iff, res_approx, res_val, Scale.ofReal, val_ofReal,
res_std, res_zero, res_one, res_natCast, res_intCast, res_ratCast, res_eq_iff, res_le_iff, res_eq,
res_of_not_mod, res_neg, res_add, res_sub, res_max, res_min, res_abs, res_mul, res_pow, res_inv,
res_div); RankCircuits/NSA/ResidueLaw.lean (R.sqrt, res_sqrt_props, R.sqrt_props, R.val_sqrt,
res_sqrt); RankCircuits/NSA/RTrop.lean (the comparisons eq, le, lt, ge, gt and grow through values;
the rest of that file is the tactic rtrop). The manuscript states that every nonnegative element of
the residue field has a square root (OAI26TSF, §7.3.3, p. 131).

### 2.7 Legal residue families; small types

Prove:

- **(a)** *The law of R_G.* R_G carries the presented law (HyperfiniteLengthCategories §9(c)) of the
  relation "x is moderate and y = res x" from ℝˢ, with its law as an internal type
  (HyperfiniteLengthCategories §10(a)), to R_G: a family (y_i) over a probe is a plot if and only if
  some internal family (x_i) in ℝˢ has every x_i moderate and y_i = res x_i. Every element of R_G is
  legal.
- **(b)** *Lifts.* Let I be an internal type. If f : I → ℝˢ is legal with moderate values, then
  i ↦ res f(i) is legal. If f : I → R_G and some legal g : I → ℝˢ has g(i) =ₐ_g val f(i) for all i,
  then f is legal. For testable I, every legal f : I → R_G is res ∘ g for an internal g : I → ℝˢ with
  moderate values; so some internal g has g(i) =ₐ_g val f(i) for all i.
- **(c)** *Legal maps of R_G.* Sum, difference, product, max, min, negation, absolute value, natural
  powers, division by a fixed element, inversion of nonzero elements (as a function of x and a proof
  that x ≠ 0), √, and res on moderate arguments (as a function of x and a proof that x is moderate)
  are legal. A function f of two variables in R_G is legal if some legal g of two variables in ℝˢ
  takes moderate x, y to a moderate g(x, y) with res g(x, y) = f(res x, res y). The calculus does not
  include comparison, equality, res on all of ℝˢ, inversion with 1/0 = 0, or val.
- **(d)** *Small types.* I is *small at G* if I is internally finite and |I|ₕ is moderate. A small
  type is testable, and every internally finite I with |I|ₕ ≤ H is testable.

*Proof route.* (a)–(b) A family under a presented law that has a legal family of witnesses is legal,
and over a testable index every legal family has one (HyperfiniteLengthCategories §§9(d) and
12(d)); legal hyperreal families on a testable type are internal (HyperfiniteLengthCategories
§10(c)). In (b) the witnesses are f, resp. g, whose values are moderate with res g(i) = f(i) (2.6(b)).
(c) For plots res ∘ x and res ∘ x′ (internal and moderate), g(x_i, x′_i) is a plot with moderate
values and res g(x_i, x′_i) = f(res x_i, res x′_i) by 2.6(b)–(c), for g = +, −, ×, max, min; negation,
absolute value and powers by composition; division as multiplication by the inverse of the fixed
element; inversion: res x_i ≠ 0 says that x_i is not tiny, and res(1/x_i) = 1/res x_i; √ by 2.6(c).
(d) |I|ₕ ≤ gⁿ < H, since g is below the horizon (1.2(b)); and |I|ₕ ≤ H = horizonN¹ is the
definition of testable with exponent 1 (HyperfiniteLengthCategories §8(b)).

*Needs:* 1.2 and 2.6; HyperfiniteLengthCategories §§6, 8, 9, 10, 11 and 12.

**Checks.**

- *Equality is not legal.* Let m = horizonN and u_i = 2^(i − m) for i ∈ [m + 1], an internal family
  of moderate elements; [m + 1] is testable. u_0 = 2^(−m) is tiny at G (2^m > H > gⁿ for every
  standard n) and u_m = 1, so res u_0 = 0 and res u_m = 1. The set Z of the i with res u_i = 0 is not
  internal: otherwise its complement in [m + 1] would have a least element i₀ > 0, and
  res u_(i₀) = 2·res u_(i₀ − 1) = 0 would put i₀ in Z. If equality on R_G were legal, i ↦ (res u_i = 0)
  would be a legal predicate on a testable type, hence internal (HyperfiniteLengthCategories
  §10(c)). This is the manuscript's Example 7.9 (OAI26TSF, p. 132) with horizonN for ⌊G⌋; the same
  argument excludes comparison, since x = 0 exactly when x ≤ 0 and 0 ≤ x.
- *Small and testable.* [std 5] is small at every scale; [idx] is small at of(idx) and not at ⊥;
  [horizonN] is testable (HyperfiniteLengthCategories §13(b)) and small at no scale, since H is
  moderate at no scale (H > v(G)ⁿ for every scale G and standard n).

Status: T1. Locator: OAI26lib, RankCircuits/NSA/ResidueLaw.lean (the header listing what is not
assumed legal, the Law and AllLegal instances on Scale.R, Scale.legal_res_of_mod, Legal.liftRes,
legal_of_approx, Legal.approxRes, Scale.res', legal_res', legal_binary, legal_add, legal_sub,
legal_mul, legal_max, legal_min, legal_neg, legal_abs, legal_pow, legal_div_const, invNZ,
legal_invNZ, Scale.Small, small_hFinite, small_mod, testable_of_bound, Small.testable, legal_sqrt).
The manuscript calls a residue family legal when one internal moderate function represents it,
over any internal index set (OAI26TSF, Definition 7.8, p. 132); here plots are over testable probes
and the closure rules are theorems. Its zero set example is OAI26TSF, Example 7.9, p. 132, and its
short index sets (OAI26TSF, Definition 7.10, p. 132) are the small types.

### Examples

- At ⊥: C_⊥ = R_⊥ = std(ℝ), res(std 3 + 1/idx) = ofReal(3), res(idx) = 0, and every legal family
  of R_⊥ over a testable type is i ↦ res x_i for an internal finite-valued x.
- At G = of(idx): idx is moderate and res(idx) is an infinite element of R_G; 2^(−idx) is tiny, so
  res(idx + 2^(−idx)) = res(idx); 1/idx is not tiny (1/idx < idx^(−2) fails), and res(1/idx) is a
  nonzero infinitesimal of R_G, inverse to res(idx).

### Dependencies

2.5 needs 1.1, 1.2, ValuationsOfOrderedFields §§2.3 and 3.3, RealRootCountingAndIsolation §1.1
and HyperfiniteLengthCategories §§5–7. 2.6 needs 1.1, 1.2, 2.5, ValuationsOfOrderedFields §§2.3
and 3.3 and HyperfiniteLengthCategories §7. 2.7 needs 1.2, 2.6 and HyperfiniteLengthCategories
§§6 and 8–12.

## Layer 3: extrema and meshes

Fix a scale G with g = v(G). This layer bounds legal families uniformly, finds exact maxima of
legal R_G-valued families, and parametrises intervals of R_G by one testable mesh.

### 3.8 Extrema of legal families

Prove:

- **(a)** ε_G = 1/g^(idx+1) is positive and tiny, and every f : I → ℝˢ with moderate values is
  bounded above by 1/ε_G.
- **(b)** *Near-maxima.* If I is a nonempty internal type, f : I → ℝˢ is internal and bounded above,
  and ε > 0, then some y ∈ I has f(x) ≤ f(y) + ε for all x ∈ I.
- **(c)** For every internal type I and legal f : I → ℝˢ with moderate values, some moderate b ≥ 0
  has |f(x)| ≤ b for all x.
- **(d)** For testable I and legal f : I → ℝˢ with tiny values, some tiny b > 0 has |f(x)| ≤ b for
  all x.
- **(e)** For a nonempty testable I, every legal f : I → R_G attains its maximum and its minimum.
- **(f)** Let I be testable, (J_i) a legal family of testable types over I and f a legal family of
  maps f_i : J_i → R_G. Some legal family of internal maps g_i : J_i → ℝˢ has
  g_i(j) =ₐ_g val f_i(j) for all i and j, and some has moreover moderate values and f_i = res ∘ g_i.
  If every J_i is nonempty, some legal selection y (y_i ∈ J_i) has f_i(x) ≤ f_i(y_i) for all i and
  x ∈ J_i; likewise for minima.

*Proof route.* (a) For standard n, n < idx + 1, so gⁿ < g^(idx+1) by transfer, as g ≥ 2; hence
|ε_G| < g^(−n), and |f(x)| ≤ gⁿ < 1/ε_G. (b) Transfer of the approximation of a supremum (Mathlib
`exists_lt_of_lt_csSup`). (c) Otherwise for every standard n some x has gⁿ < |f(x)|; these legal
predicates decrease in n, so countable saturation for legal predicates (HyperfiniteLengthCategories
§13(e)) gives an x in all of them, against f(x) moderate; so |f| ≤ gⁿ for one n. (d) For empty I,
b = ε_G. Otherwise |f| is internal (legal on a testable type, HyperfiniteLengthCategories §10(c)),
bounded by (a), and (b) with ε_G gives y with |f(x)| ≤ |f(y)| + ε_G = b, tiny by 1.2(d). (e) 2.7(b)
gives f = res ∘ g with g internal and moderate; (b) with ε_G and (a) give y with g(x) ≤ g(y) + ε_G,
so g(x) ≤ₐ_g g(y) and f(x) ≤ f(y) (2.6(b)); the minimum from −f. (f) (i, j) ↦ f_i(j) on the
internal dependent sum of the J_i is legal on a testable type (HyperfiniteLengthCategories §§6(a)
and 8(c)); 2.7(b) gives an internal approximation, curried to the g_i; then 2.6(b). Selection: for
each i, (b) with ε_G applied to g_i gives near-maximisers, an internal choice of one for each i
(transfer of choice, HyperfiniteLengthCategories §5) is a legal y, and f_i(x) ≤ f_i(y_i) as in
(e).

*Needs:* 1.2, 2.6 and 2.7; HyperfiniteLengthCategories §§5, 6, 8, 9, 10, 11, 12 and 13; Mathlib
`exists_lt_of_lt_csSup`.

**Checks.**

- *ε_G needs the infinite exponent.* At ⊥, ε_⊥ = 2^(−(idx+1)) is infinitesimal; 1/g, the plausible
  choice with a standard exponent, is not tiny at G, since |1/g| < g^(−1) fails.
- *(b) gives only near-maxima.* On ℕˢ, an internal type that is not internally finite, the internal
  map n ↦ 1 − 1/(n + 1) is bounded by 1 and attains no maximum, by transfer of the standard fact;
  (b) gives, for each ε > 0, a y with 1 − 1/(y + 1) ≥ 1 − ε.
- *Nonemptiness in (e).* On an empty testable type no element is a maximiser, while (d) still holds
  there with b = ε_G.

Status: T1. Locator: OAI26lib, RankCircuits/NSA/Extrema.lean (Scale.exists_tiny, nearMax_exists,
mod_bdd, Legal.exists_mod_bound, Legal.exists_tiny_bound, Legal.exists_max, Legal.exists_min,
curryISigma, Legal.approxRes2, Legal.liftRes2, pickNear, pickNear_spec, Legal.choose_max,
Legal.choose_min). The manuscript observes, after its Definition 7.8 (OAI26TSF, p. 132), that the
representatives of a legal family are uniformly moderate and that pointwise negligible internal
errors are uniformly negligible ((c), (d)), and that internal choice gives maximisers up to a
negligible error, where the maxima in R_G here are exact ((e), (f)).

### 3.9 Meshes and maxima on intervals

Prove:

- **(a)** *Clamping.* For a ≤ b in R_G, x ↦ res(max(val a, min(x, val b))) is a legal map ℝˢ → R_G
  with values in [a, b] that sends val y to y for every y ∈ [a, b].
- **(b)** *The mesh.* M = [horizonN] is nonempty and testable. w(i) = i/H lies in [0, 1], and every
  x ∈ ℝˢ with 0 ≤ x ≤ 1 has |w(i) − x| ≤ 1/H for some i ∈ M. dial(i) = res w(i) is legal, with
  values in [0, 1] ⊆ R_G, and onto [0, 1]. mesh(a, b)(i) = a + dial(i)·(b − a) is legal in
  (a, b, i), lies in [a, b] when a ≤ b, and then takes every value of [a, b].
- **(c)** For legal f : R_G → R_G and a ≤ b, f attains its maximum on [a, b].
- **(d)** *The cut lemma.* Let f : R_G → R_G be legal, with f(x) ≺ 1 for every x ≥ 0 with 1 ≺ x, and
  f(b) ≤ 0 for some b ≥ 0; let r > 0 with 1 ≼ r (the relations at 2 in the ordered field R_G, which
  2.6(a) reads on values). Then some x ≥ 0 with x ≼ 1 has f(x) ≤ r.
- **(e)** cap(t) = w(t)·g, for t ∈ M, is legal, nonnegative and moderate, and every x ∈ R_G with
  0 ≤ x ≤ res g is res cap(t) for some t ∈ M.

*Proof route.* (a) max(val a, min(x, val b)) lies in [val a, val b], hence is moderate; 2.7(b).
(b) For x = 1 take i = horizonN − 1; for x < 1, i = ⌊x·horizonN⌋ < horizonN; |w(i) − x| ≤ 1/H by
transfer of the standard computation. 1/H is tiny, H exceeding every standard power of g; so for
0 ≤ x ≤ 1 in R_G some i has w(i) =ₐ_g val x and dial(i) = x (2.6(b)). For a < b apply this to
(x − a)/(b − a); for a = b any i. Legality by 2.7(c). (c) i ↦ f(mesh(a, b)(i)) is legal on M, its
maximum (3.8(e)) is a maximum of f on [a, b] by (b). (d) If b ≼ 1, take x = b. Otherwise b is
infinite; suppose f(x) > r for every x ≥ 0 with x ≼ 1. Put d = r/(2b) > 0 and
φ(x) = min(r, f(x)) + d·x, legal by 2.7(c), and let x* maximise φ on [0, b] (c). As f(0) > r,
φ(x*) ≥ φ(0) = r, so min(r, f(x*)) ≥ r − d·b = r/2, which is not infinitesimal; by hypothesis x* is
not infinite, so x* + 1 ≼ 1 and x* + 1 < b. Then f(x* + 1) > r and φ(x* + 1) = r + d·x* + d > φ(x*),
a contradiction. (e) w(t) ∈ [0, 1]; res(w(t)·g) = dial(t)·res g = mesh(0, res g)(t), onto
[0, res g] by (b).

*Needs:* 1.2, 2.6, 2.7 and 3.8; HyperfiniteLengthCategories §§5, 7, 8, 9, 10, 11, 12 and 13.

**Checks.**

- *The end point of the mesh.* x = 1 is reached by i = horizonN − 1, with |w(i) − 1| = 1/H exactly;
  the index horizonN itself is not in M.
- *The least scale.* At ⊥, cap(t) = 2t/H, and the residues res cap(t) fill [0, 2] ⊆ std(ℝ).
- *The cut lemma needs 1 ≼ r.* For G > ⊥ let δ = 1/res(g), a positive infinitesimal of R_G, and
  f(x) = max(0, δ − δ²x), legal by 2.7(c). For x ≥ 0, 0 ≤ f(x) ≤ δ is infinitesimal, and
  f(res g) = 0. With r = δ/2 (positive, but not 1 ≼ r), every finite x ≥ 0 has
  f(x) = δ − δ²x > δ/2, since δ²x is infinitesimal relative to δ: the conclusion fails.

Status: T1. Locator: OAI26lib, RankCircuits/NSA/MaxRange.lean (interval_legal, MeshIndex,
meshWeight, meshWeight_bounds, approx_meshWeight, Scale.probeDial, Scale.legal_probeDial,
Scale.probeDial_bounds, Scale.probeDial_surject, Scale.probeMesh, Scale.legal_probeMesh,
Scale.probeMesh_bounds, Scale.probeMesh_surject, Legal.max_interval, Legal.cut) and
RankCircuits/NSA/CapMesh.lean (Scale.capMesh, legal_capMesh, capMesh_nonneg, capMesh_mod,
capMesh_res_surject).

### Examples

- At ⊥ with f(i) = res(i/H) on M = [horizonN]: f is legal, its maximum is res((H − 1)/H) = 1 at
  i = horizonN − 1 and its minimum 0 at i = 0 (3.8(e)); dial = f is onto [0, 1].
- At ⊥ and on [0, 1] ⊆ R_⊥ = std(ℝ), the legal map x ↦ x(1 − x) attains its maximum 1/4 at x = 1/2
  (3.9(c)), as over ℝ.

### Dependencies

3.8 needs 1.2, 2.6, 2.7 and HyperfiniteLengthCategories §§5, 6 and 8–13. 3.9 needs 1.2, 2.6, 2.7,
3.8 and HyperfiniteLengthCategories §§5, 7 and 8–13.

## Layer 4: internal measures and residue sums

This layer integrates against internal finitely supported measures, passes to residues at a scale,
and specialises to residue sums, averages and telescoping.

### 4.10 Internal finitely supported measures

- **(a)** *Finite-support measures.* A *finite-support measure* on a type I is a map E from the
  functions I → ℝ to ℝ that is additive, homogeneous (E(cf) = c·E(f) for c ∈ ℝ), monotone (f ≤ g
  pointwise gives E(f) ≤ E(g)), and depends only on the values on some finite subset of I. Its
  weights w(i) = E(1_i) are ≥ 0, its support {i : w(i) > 0} is finite, E(f) = Σ_(i∈supp) w(i)·f(i),
  and its mass is E(1). Constructions: count(s), summation over a finite s ⊆ I; the Dirac measure
  δ_i; bind(μ, ν), f ↦ E_μ(i ↦ E_(ν_i)(f)); the image of μ by a map m, f ↦ E_μ(f ∘ m); the product
  μ × ν; the density of μ with a weight nonnegative on its support; zero, sums and scaling by
  max(a, 0); and the normalisation μ/mass μ when the mass is positive. A probability has mass 1;
  the uniform probability on a nonempty finite s is count(s)/#s. Prove the laws: linearity;
  monotonicity, strict monotonicity on the support (f ≤ g on the support and f(i) < g(i) at one
  point of it give E(f) < E(g)) and dependence on the values on the support only; the support is
  nonempty exactly when the mass is positive; the exchange of two measures,
  E_μ(i ↦ E_ν(j ↦ f(i, j))) = E_ν(j ↦ E_μ(i ↦ f(i, j))); the Cauchy–Schwarz inequality
  E(fg)² ≤ E(f²)·E(g²); and the masses of the constructions (#s for count(s), 1 for δ_i and for
  probabilities, E_μ(i ↦ mass ν_i) for bind, mass μ for an image, the product of the masses for
  μ × ν, E_μ of the weight for a density, a sum of masses for a sum, max(a, 0)·mass μ for a scaling).
- **(b)** *Internal measures.* For an internal type I, the internal finite-support measures,
  internal probabilities and hyperfinite sets on I are the transfers (HyperfiniteLengthCategories
  §5) of the types of finite-support measures, probabilities and finite sets of (a). They carry
  internal evaluation E_μ on internal integrands, mass, weights, support (a hyperfinite set), the
  internal cardinality card s of a hyperfinite set s, the internal counterparts of the
  constructions of (a), and, for a nonempty internally finite I, the uniform probability unif(I). For
  any map f : I → ℝˢ, ∫f dμ is E_μ of an internal function agreeing with f on the support of μ, a
  chosen one when one exists, with a fixed unspecified value otherwise; hsum_s f = ∫f d count(s).
- **(c)** *Slim measures.* μ is *slim* if its support is testable, equivalently if
  card(supp μ) ≼_H 1. Measures on testable types, zero, Dirac measures, sums, nonnegative multiples
  and products of slim measures are slim, and so is the sum over a testable J of a legal family of
  slim measures.
- **(d)** *Laws.* Let μ be slim and f, g : I → ℝˢ legal. Some internal function agrees with f on the
  support. ∫ is monotone on the support, depends only on the values there, is additive and
  homogeneous in constants c ∈ ℝˢ, and (∫fg dμ)² ≤ ∫f² dμ·∫g² dμ; ∫c dμ = mass μ·c for every μ.
  For testable I and J and legal integrands and maps: ∫f dδ_i = f(i); the normalisation of μ
  integrates f to ∫f dμ/mass μ; ∫k d(image of μ by m) = ∫(k ∘ m) dμ; ∫k d bind(μ, ν) =
  ∫(∫k dν_i) dμ(i) for a legal family ν of measures on J. For slim μ and ν and legal f on I × J,
  ∫f d(μ × ν) = ∫(∫f(i, j) dν(j)) dμ(i), and the two iterated integrals agree. Over a probe,
  i ↦ ∫f_i dμ_i is a plot when the μ_i are slim and the families of domains, measures and
  integrands are plots.
- **(e)** *Weights in Mathlib's form.* E ↦ w is a bijection from the finite-support measures on I
  onto the nonnegative elements of Mathlib's `Finsupp` type I →₀ ℝ, with inverse sending w to
  f ↦ Σ_i w(i)·f(i), which is `Finsupp.linearCombination` ℝ f w. Under it count(s) corresponds to the
  indicator of s, δ_i to `Finsupp.single` i 1, the image by m to `Finsupp.mapDomain` m, zero, sums and
  scalings to the operations of I →₀ ℝ, and the laws of (a) are sums over the support (Mathlib
  `Finset.sum`, `Finset.sum_comm`, `Finset.sum_sq_le_sum_mul_sum_of_sq_le_mul`).

*Proof route.* (a) and (e): for i outside the finite set S on which E depends, E(1_i) = E(0) = 0;
linearity applied to f = Σ_(i∈S) f(i)·1_i gives the weighted sum, monotonicity gives w ≥ 0, and a
nonnegative w ∈ I →₀ ℝ defines such an E. The laws are those of finite sums, with
`Finset.sum_sq_le_sum_mul_sum_of_sq_le_mul` applied to the terms w·fg, w·f², w·g² for Cauchy–Schwarz.
(b) Transfer. (c) Testable is defined by internal cardinality (HyperfiniteLengthCategories §8(b));
the closure by transfer of the cardinality bounds for unions, subsets and products, and, for sums
over J, where μ is internal (legal on the testable J, HyperfiniteLengthCategories §10(c)): a point
of the support of the sum lies in the support of some μ_j, so by transfer the internal cardinality
of that support is at most that of the internal dependent sum of the supports of the μ_j, which is
testable (HyperfiniteLengthCategories §8(c)). (d) On a testable support a legal function is
internal; extended by 0 it agrees with f on the support; each law is the transfer of the law of (a)
for internal functions. The plot claim: ∫f_i dμ_i is E_(μ_i) of that extension, an expression in
plots (HyperfiniteLengthCategories §§11–12). For μ × ν the support is the product of the supports,
the inner integrals are legal in i by the plot claim, and the product formula and the exchange are
the transfers of those of (a).

*Needs:* 1.2; HyperfiniteLengthCategories §§4, 5, 6, 8, 9, 10, 11 and 12; Mathlib `Finsupp`,
`Finsupp.linearCombination`, `Finsupp.single`, `Finsupp.mapDomain`, `Finset.sum`, `Finset.sum_comm`,
`Finset.sum_sq_le_sum_mul_sum_of_sq_le_mul`.

**Checks.**

- *Weights of a measure.* E(f) = 2f(a) + 3f(b) with a ≠ b has weights 2 and 3, support {a, b} and
  mass 5; it is count({a, b}) with density 2·1_a + 3·1_b.
- *Monotonicity gives nonnegative weights.* E(f) = f(a) − f(b) is additive, homogeneous and
  depends on {a, b} only, but has the weight −1 at b; it is not monotone and not a finite-support
  measure.
- *Cauchy–Schwarz.* For count({a, b}), f = 1_a and g = 1_b: E(fg)² = 0 ≤ 1 = E(f²)·E(g²); for f = g
  the inequality is an equality.
- *Slim and not slim.* count([horizonN²]) is slim, card = H² ≤ H²; count([2^horizonN]) is not, as
  2^H > Hⁿ for every standard n.

Status: T1. Locator: OAI26lib, RankCircuits/NSA/FMeasure.lean (FMeasure, mass, eval_const, nonneg,
weight, weight_nonneg, supp, mem_supp_iff, eval_eq, mono_on, mono_on_strict, congr,
supp_nonempty_iff, eval_comm, cs, eq_of_weight, count, dirac, bind, map, prod, density, FProb,
FMeasure.normalize, uniform, with their mass and evaluation lemmas); RankCircuits/NSA/HMeasure.lean
(HFinset, HMeasure, HDist, the internal operations eval, mass, weight, supp, count, dirac, map, bind,
prod, density, normalize, HDist.uniform, HDist.unif, heval, hsumOn, hsum, hexpect, SlimSupport,
slim_of_testable, pad, padPack, Legal.on_supp, heval_eq_eval, plot_heval, heval_const,
heval_mono_on, heval_congr, heval_add, heval_sub, heval_mul, heval_cs, heval_dirac,
heval_normalize, heval_map, heval_bind, HMeasure.supp_prod, slim_prod, heval_prod, heval_comm);
RankCircuits/NSA/MeasureOps.lean (the Zero and Add instances, scale, sum, mass_sum, supp_sum,
slim_iff, the SlimSupport instances, slim_sum).

### 4.11 Residue integrals at a scale

Fix a scale G with g = v(G), and let μ be an internal finite-support measure on an internal type I.
Prove:

- **(a)** *Moderate mass.* μ has *moderate mass* if mass μ is moderate. Probabilities, Dirac
  measures, and products and images of measures of moderate mass have moderate mass; for μ of
  moderate mass on a testable I and a legal family ν of measures of moderate mass, bind(μ, ν) has
  moderate mass.
- **(b)** *Bounds.* Let μ be slim and f, g legal. Either mass μ = 0 and ∫f dμ = 0, or mass μ > 0 and
  mass μ·f(i) ≤ ∫f dμ ≤ mass μ·f(j) for some i, j in the support. If the mass and the values of f
  on the support are moderate, ∫f dμ is moderate. For s ∈ ℝˢ with mass μ ≼_s 1: f ≤ₐ_s g on the
  support gives ∫f dμ ≤ₐ_s ∫g dμ, and f =ₐ_s g on the support gives ∫f dμ =ₐ_s ∫g dμ.
- **(c)** *Residue integrals.* For μ of moderate mass and f : I → R_G, the residue integral ∫ᴿf dμ is
  res ∫g dμ for a legal g : I → ℝˢ with g(i) =ₐ_g val f(i) on the support, a chosen one when one
  exists, and 0 otherwise. The residue expectation under an internal probability P is
  E^R_P f = ∫ᴿf dP.
- **(d)** *Approximation.* Let μ be slim of moderate mass. If g is legal with g(i) =ₐ_g val f(i) on
  the support, then ∫g dμ =ₐ_g val ∫ᴿf dμ; for legal g with moderate values on the support,
  ∫ᴿ(res ∘ g) dμ = res ∫g dμ. Every legal f : I → R_G has an internal g with g(i) =ₐ_g val f(i) on
  the support. Over a probe, i ↦ ∫ᴿf_i dμ_i is a plot when the μ_i are slim of moderate mass and the
  families of domains, measures and integrands are plots.
- **(e)** *Laws.* Let μ be slim of moderate mass and f, g : I → R_G legal. ∫ᴿ is monotone on the
  support and depends only on the values there; ∫ᴿc dμ = res(mass μ)·c; ∫ᴿ is additive, homogeneous
  in c ∈ R_G and nonnegative on nonnegative f; (∫ᴿfg dμ)² ≤ ∫ᴿf² dμ·∫ᴿg² dμ; a probability has
  expectation c on the constant c. For testable I and J and legal integrands and maps: Dirac
  measures, images and bind (for a legal family ν of measures of moderate mass, so that bind(μ, ν)
  has moderate mass by (a)) as in 4.10(d); for slim μ and ν of moderate mass and legal f on I × J,
  the product formula and the exchange of the two iterated residue integrals; and the same for
  residue expectations of Dirac, image, bind and product probabilities.

*Proof route.* (b) For internal f the bounds are the transfer of the finite statement (the support
is nonempty exactly when the mass is positive; mass·min ≤ E(f) ≤ mass·max on it); for legal f use
4.10(d). Moderateness from the bounds. ≤ₐ: the bounds for f − g give ∫f − ∫g ≤ mass·(f(j) − g(j)),
with mass ≼_s 1 and max(f(j) − g(j), 0) ≺_s 1 (1.1(b)); =ₐ by ≤ₐ both ways. (a) The masses of
4.10(a); the mass of bind(μ, ν) is ∫ mass(ν_i) dμ(i), moderate by (b), μ being slim on the testable
I. (d) A chosen g′ and the given g are =ₐ_g on the support, so ∫g =ₐ_g ∫g′ by (b); ∫g′ is moderate
by (b), so ∫g′ =ₐ_g val res ∫g′ (2.6(b)). The internal approximation: 2.7(b) on the testable
support, extended by 0. Plots: 3.8(f) on the supports and 2.7(b). (e) Approximate f and g by
internal a and b (d); apply the law of 4.10(d) to a and b, with ≤ₐ_g in place of ≤ for monotonicity
(b); sums and products of =ₐ_g pairs of moderate elements are =ₐ_g pairs (1.1(b)); 2.6(a) turns =ₐ_g
and ≤ₐ_g between values into = and ≤ in R_G.

*Needs:* 1.1, 1.2, 2.6, 2.7, 3.8 and 4.10; HyperfiniteLengthCategories §§4, 5, 6, 8, 9, 10, 11
and 12.

**Checks.**

- *The mass condition in (b).* For μ = count([horizonN]), f = 1/H and g = 0: f =ₐ_g g at every
  point, but ∫f dμ = 1 and ∫g dμ = 0 are not =ₐ_g; here mass μ = H, and H ≼_g 1 fails.
- *A residue expectation.* Under the uniform probability on [horizonN], the residue expectation of
  i ↦ res(i/H) is res((H − 1)/(2H)) = 1/2, at every scale, since 1/(2H) is tiny.
- *The junk value.* If f : I → R_G has no legal approximation on the support, ∫ᴿf dμ = 0 by
  definition, which is why (d) and (e) assume f legal.

Status: T1. Locator: OAI26lib, RankCircuits/NSA/REval.lean (Scale.ModMass, Scale.mod_mass, the
ModMass instances, heval_bounds, heval_mod, heval_ale, heval_aeq, reval, rexpect, reval_approx_on,
reval_approx, reval_res_on, reval_res, plot_reval, Legal.approxRes_on, reval_mono_on, reval_mono,
reval_congr, reval_const, reval_add, reval_sub, reval_mul, reval_nonneg, reval_cs, reval_dirac,
reval_map, modMass_bind, reval_bind, reval_prod, reval_comm, rexpect_const, rexpect_dirac,
rexpect_map, rexpect_bind, rexpect_prod). The manuscript observes, in the second paragraph after its
Definition 7.8 (OAI26TSF, p. 132), that integration of integrable internal representatives against a
positive measure of moderate mass preserves inequalities and that the finite Cauchy–Schwarz
inequality transfers.

### 4.12 Residue sums and averages at a scale

Fix a scale G. Prove:

- **(a)** *Small types and light sets.* Small at G (2.7(d)) are: internally finite types with
  internal cardinality at most that of a small type; domains of internal injections into small
  types; internal subtypes and products of small types; transfers of finite standard types; [n] for
  moderate n; internal dependent sums of small families over a small base. Small at G implies small
  at every G′ ≥ G. A hyperfinite set s ⊆ I is *light* if card s is moderate. Hyperfinite subsets of
  small types are light; for light s, count(s) has moderate mass and the subtype of s is small, so
  count(s) is slim. Subsets, unions, intersections, differences, filtered parts, insertions, ∅,
  singletons and products of light sets are light, and so is the hyperfinite set of an internal
  predicate whose subtype is small.
- **(b)** *Residue sums.* For light s and f : I → R_G, Σ_s f = ∫ᴿf d count(s); for small I,
  Σ f = Σ_s f with s all of I. Both are legal in all their arguments. For legal f and g:
  Σ_s c = res(card s)·c; Σ_s is additive, subtractive, homogeneous in c ∈ R_G, and monotone and
  nonnegative under conditions on s only; for legal g : I → ℝˢ with g(i) =ₐ_g val f(i) on s,
  hsum_s g =ₐ_g val Σ_s f; for g moderate on s, Σ_s(res ∘ g) = res hsum_s g; the sum over s with an
  element i ∉ s inserted is f(i) + Σ_s f; Σ_∅ f = 0; the sum over s of the function equal to c at
  i ∈ s and 0 elsewhere is c; f(i) ≤ Σ_s f for f ≥ 0 on s and i ∈ s; and f ≤ g on s with f(i) < g(i)
  at one i ∈ s gives Σ_s f < Σ_s g. The same holds for Σ over a small I.
- **(c)** *Reindexing and decomposition.* Σ_s f = Σ_t g if a legal k maps the light s bijectively
  onto the light t and g is legal with f = g ∘ k on s (and Σ_I f = Σ_J g for a legal bijection of
  small types). For legal f: the sum over the small subtype of an internal predicate p is Σ_s f for
  a light s with the same elements; Σ_(s∪t) = Σ_s + Σ_t for disjoint s and t;
  Σ_(t∖s) + Σ_s = Σ_t for s ⊆ t; Σ_s f = Σ_t f (resp. ≤) if s ⊆ t and f = 0 (resp. f ≥ 0) on t ∖ s;
  Σ_t (f(i) if p(i), else 0) = Σ_s f for a legal predicate p and s = {i ∈ t : p(i)}; sums over
  s × t, over I × J and over internal dependent sums are iterated sums. A legal k : I → J agrees with
  an internal map on every internal predicate with testable subtype.
- **(d)** *Normalisation and averages.* res(card s) > 0 for nonempty light s, and res(|I|ₕ) > 0 for
  nonempty small I. Let I be testable and f, h : I → R_G legal. For μ of moderate mass with
  mass μ > 0: res(mass μ)·E^R_(μ/mass μ) f = ∫ᴿf dμ, and E^R_(μ/mass μ) f = ∫ᴿf dμ/res(mass μ) when
  res(mass μ) ≠ 0. The uniform residue expectation on a nonempty light s is Σ_s f/res(card s), and
  on a nonempty small I it is Σ f/res(|I|ₕ). For nonempty internally finite I put
  avg f = E^R_unif(I) f. Over testable I it is legal in (I, f), fixes constants, is additive,
  subtractive, homogeneous in c ∈ R_G and monotone, and, for small I, strictly monotone (f ≤ h with
  f(i) < h(i) at one i gives avg f < avg h); avg(f ∘ k) = avg f for a legal bijection k : J → I of
  nonempty testable types; and for nonempty testable I and J and legal f on I × J, the average over
  I × J is the average over I of the average over J.

*Proof route.* (a) Transfer of the cardinality relations (subsets, injections, products, unions,
insertions) with 1.2(d); the internal cardinality of a dependent sum is the hyperfinite sum of the
cardinalities, moderate by 4.11(b); the internal cardinality of the subtype of s is card s; slim by
2.7(d) and 4.10(c). (b) 4.11(e) for count(s), of mass card s; legality by the plot claim of 4.11(d),
count being internal; insertion by transfer of the finite insertion law (Mathlib
`Finset.sum_insert`) for an internal approximation (4.11(d)); the spike: the internal function equal
to val c at i and 0 elsewhere approximates it, with hyperfinite sum val c; f(i) ≤ Σ_s f from the
spike and monotonicity; strict monotonicity: Σ_s(g − f) ≥ g(i) − f(i) > 0. (c) Replace k by an
internal map agreeing on s (the last claim: k is legal on a testable subtype,
HyperfiniteLengthCategories §10(c), extended by packing, its §12(a)); then the transfer of the finite
reindexing law (Mathlib `Finset.sum_bij`) for internal approximations; unions by transfer of the
finite law for a disjoint union (`Finset.sum_union`), for an internal approximation on s ∪ t
(4.11(d)); differences from unions (`Finset.sum_sdiff`), as t = (t ∖ s) ∪ s; subsets and masks from
differences, constants, nonnegativity (b) and dependence on s only; products and dependent sums by
transfer of `Finset.sum_product` and `Finset.sum_sigma'` for an internal approximation. (d) Transfer
of the normalisation identity; card s ≥ 1 and res is monotone; the uniform probability is
count(s)/card s; the laws of avg from 4.11(e) and the transferred laws of uniform probabilities.

*Needs:* 1.2, 2.6, 2.7, 4.10 and 4.11; HyperfiniteLengthCategories §§4, 5, 6, 8, 9, 10, 11 and 12;
Mathlib `Finset.sum_insert`, `Finset.sum_bij`, `Finset.sum_union`, `Finset.sum_sdiff`,
`Finset.sum_product`, `Finset.sum_sigma'`.

**Checks.**

- *A computed sum.* Over the small type [std 5], Σ_i res(i) = ofReal(0 + 1 + 2 + 3 + 4) = ofReal(10),
  at every scale.
- *Strict monotonicity of averages needs small I.* On the testable type [horizonN], which is small at
  no scale, f = 0 and h equal to 1 at 0 and 0 elsewhere give avg h = res(1/H) = 0 = avg f, although
  f ≤ h with f(0) < h(0).
- *Normalisation needs light sets.* For s = [horizonN], card s = H is moderate at no scale and
  res(card s) = 0, so Σ_s f/res(card s) is not the uniform expectation.

Status: T1. Locator: OAI26lib, RankCircuits/NSA/RSum.lean (small_of_card_le, small_of_injection, the
Small instances, Small.mono, small_hFin, Scale.Light, light_mod, the Light instances, light_small,
light_of_subset, sumOn, sum, legal_sumOn, legal_sum, sumOn_const to sumOn_lt, sum_const to sum_res);
RankCircuits/NSA/RSumMore.lean (HFinset.filter, HFinset.ofPred, Legal.extend_on, the Light instances,
sumOn_bij, sum_bij, sum_subtype, sumOn_union, sumOn_sdiff, sumOn_subset, sumOn_le_of_subset,
sumOn_mask, sum_mask, sumOn_product, sum_prod, sum_sigma, mass_mul_rexpect_normalize,
rexpect_normalize, Scale.light_card_pos, Scale.small_card_pos, rexpect_uniform, rexpect_unif);
RankCircuits/NSA/RAvg.lean (ravg, legal_ravg, ravg_const, ravg_add, ravg_sub, ravg_mul, ravg_mono,
ravg_lt, ravg_reindex, ravg_prod). The manuscript observes, after its Definition 7.8 (OAI26TSF,
p. 132), that sums with internal weights of moderate total variation behave in this way.

### 4.13 Telescoping over internal subsets

Let G be a scale with g = v(G) and I small at G. For an internal predicate s on I and i ∈ I, s + i
is the internal predicate "equal to i or in s"; full and empty are the internal predicates true and
false. Prove:

- **(a)** Let p : I → IPred I be legal with i ∉ p(i), with i ∈ p(j) and j ∈ p(k) implying i ∈ p(k),
  and with i ∉ p(j) and j ∉ p(i) implying i = j (p(j) is the set of predecessors of j for an internal
  strict total order). For legal f from IPred I to R_G:
  Σ_j [f(p(j) + j) − f(p(j))] = f(full) − f(empty).
- **(b)** Let F ≤ G be a scale, h = v(F), and I small at F (hence at G). If f : I → R_G is legal and
  val f(i) ≤ₐ_h 0 for all i, then val Σ f ≤ₐ_h 0.
- **(c)** With F and h as in (b): if μ from IPred I to R_G is legal and val μ(s + i) ≤ₐ_h val μ(s)
  whenever i ∉ s, then val μ(full) ≤ₐ_h val μ(empty). For F = G: if μ(s + i) ≤ μ(s) whenever i ∉ s,
  then μ(full) ≤ μ(empty).
- **(d)** cost_f(s) = Σ_i (f(i) if i ∈ s, else 0) is legal in (f, s); for legal f, cost_f(full) = Σ f,
  cost_f(empty) = 0 and cost_f(s + i) = cost_f(s) + f(i) for i ∉ s. With F and h as in (b), legal μ
  and f: if val μ(s + i) ≤ₐ_h val(μ(s) + f(i)) whenever i ∉ s, then
  val μ(full) ≤ₐ_h val(μ(empty) + Σ f); likewise with ≥ₐ_h and with =ₐ_h; and, for F = G, the exact
  forms with ≤, ≥ and =.
- **(e)** For legal f : ℕˢ → R_G and n ∈ ℕˢ with [n] small:
  Σ_(i∈[n]) (f(i + 1) − f(i)) = f(n) − f(0). For moderate n: f(i) ≤ f(i + 1) for all i < n gives
  f(0) ≤ f(n), and f(i + 1) ≤ f(i) for all i < n gives f(n) ≤ f(0).

*Proof route.* (a) p is internal (legal on a testable type, HyperfiniteLengthCategories §10(c)). The
internal predicates p(i), p(i) + i, full and empty form a hyperfinite set S with
card S ≤ 2·|I|ₕ + 2, moderate, so S is light (4.12(a)); approximate f on S by an internal a
(4.11(d)); the finite identity for a strict total order on a finite set,
Σ_j [a(p(j) ∪ {j}) − a(p(j))] = a(all) − a(∅), proved by induction adding a largest element,
transfers; 4.12(b) passes to residues. (b) Approximate f by an internal a with a(i) =ₐ_g val f(i),
hence =ₐ_h (tiny at G implies tiny at F, 1.2(d)), so a(i) ≤ₐ_h 0; the mass |I|ₕ of the counting
measure is ≼_h 1, so 4.11(b) with s = h gives hsum a ≤ₐ_h 0, and val Σ f =ₐ_g hsum a (4.12(b)),
hence =ₐ_h. (c) An internal strict total order on I exists (transfer of a well-ordering, Mathlib
`WellOrderingRel`); apply (b) to j ↦ μ(p(j) + j) − μ(p(j)), and (a). For F = G, ≤ₐ_g between values
is ≤ in R_G (2.6(a)). (d) cost_plus: 4.12(b) for the sum of the two functions with a spike at i;
then (c) for μ − cost_f, resp. cost_f − μ. (e) The hyperfinite set {0, …, n} has card n + 1,
moderate, hence light; transfer of the finite telescoping identity (Mathlib `Finset.sum_range_sub`)
for an internal approximation; then nonnegativity of Σ (4.12(b)), with [n] small for moderate n
(4.12(a)).

*Needs:* 1.2, 2.6, 4.11 and 4.12; HyperfiniteLengthCategories §§4, 5, 6, 8, 9, 10, 11 and 12;
Mathlib `WellOrderingRel`, `Finset.sum_range_sub`.

**Checks.**

- *Two points.* On I = [2] with p(0) = empty and p(1) = {0}, the sum of (a) is
  [f({0}) − f(empty)] + [f({0, 1}) − f({0})] = f(full) − f(empty).
- *The empty range.* For n = 0, (e) reads Σ_∅ = 0 = f(0) − f(0).
- *≤ₐ_h is weaker than ≤.* For G > ⊥ = F (h = 2) and δ = 1/res(g) > 0, the constant family δ on
  [std 5] has val δ ≤ₐ_2 0 at every point and val Σ δ = 5·val δ ≤ₐ_2 0, as (b) says, while Σ δ > 0:
  only for F = G do the comparisons become exact.

Status: T1. Locator: OAI26lib, RankCircuits/NSA/IPredTelescope.lean (fullP, emptyP, plus, mem_fullP,
mem_emptyP, mem_plus, sum_chain₀, sum_chain, Scale.sum_nonpos_thru, ipred_telescope_thru,
ipred_telescope); RankCircuits/NSA/IPredSum.lean (cost, legal_cost, cost_fullP, cost_emptyP,
cost_plus, ipred_le_sum_thru, ipred_ge_sum_thru, ipred_eq_sum_thru, ipred_le_sum, ipred_ge_sum,
ipred_eq_sum); RankCircuits/NSA/Step.lean (Legal.sum_step, Legal.ascend, Legal.descend). The
manuscript observes, after its Definition 7.8 (OAI26TSF, p. 132), that sums on moderate lists
telescope.

### Examples

- At any scale, for the uniform probability on [horizonN] and f(i) = res(i/H), the residue
  expectation is 1/2 (4.11), while the residue sum over [horizonN] is not defined, [horizonN] being
  small at no scale.
- At G = of(idx), [idx] is small, and f(i) = res(min(i, idx)/idx) is legal on ℕˢ by 2.7(b); the
  telescoping identity of 4.13(e) on [idx] gives Σ_(i<idx) res(1/idx) = f(idx) − f(0) = 1, although
  every term res(1/idx) is a nonzero infinitesimal of the ordered field R_G.

### Dependencies

4.10 needs 1.2 and HyperfiniteLengthCategories §§4–6 and 8–12. 4.11 needs 1.1, 1.2, 2.6, 2.7, 3.8,
4.10 and HyperfiniteLengthCategories §§4–6 and 8–12. 4.12 needs 1.2, 2.6, 2.7, 4.10, 4.11 and
HyperfiniteLengthCategories §§4–6 and 8–12. 4.13 needs 1.2, 2.6, 4.11, 4.12 and
HyperfiniteLengthCategories §§4–6 and 8–12.

## Layer 5: fixed scales and internal permutations

This layer states the collection's fixed sequences of scales, with the exponential gaps between
them and their position below the horizon, and the group of internal permutations.

### 5.14 The collection's sequences of scales; internal permutations

Let K = 510000000 and c = 57/100000; i, j and n are standard naturals. Prove:

- **(a)** *Exponential gaps.* For infinite x > 0, 1 ≺_x exp x. If 2 ≤ exp x, y > 0 and x ≺ y, then
  1 ≺_(exp x) exp y. Moreover 1/2 ≤ log 2 ≤ 1.
- **(b)** Qbits_i = 2^(idx^(i+1)) ∈ ℕˢ and Q_i = 2^(Qbits_i), read in ℝˢ. Q_i > 0 is infinite;
  log Q_i = Qbits_i·log 2 and log Q_i ≤ Qbits_i ≤ 2·log Q_i; log Q_i > 0 is infinite and
  1 ≺_(log Q_i) Q_0; for i < j, 1 ≺_(Q_i) Q_j and 1 ≺_(log Q_i) log Q_j; Q_i, Qbits_i and the
  hypernaturals 2^(Qbits_i) are strictly increasing in i, and 2^(Qbits_i) divides 2^(Qbits_j) for
  i ≤ j.
- **(c)** *The horizon.* With L = exp(c·log Q_K) > 0: horizonN = ⌈exp L⌉ and exp L ≤ H ≤ exp L + 1;
  1 ≺_(Q_i) L for i < K; every Q_i is below the horizon; the scale QS_i = of(Q_i) is strictly
  increasing in i, and v(QS_i) is equivalent to Q_i.
- **(d)** Slackbits_i = ⌊Qbits_K/idx^i⌋ (division in ℕˢ) and Slack_i = 2^(Slackbits_i). idx > 0 is
  infinite and 1 ≺_idx log Q_0. log Slack_i ≤ log Q_K/idx^i < log Slack_i + 1, and
  log Slack_i ≤ Slackbits_i ≤ 2·log Slack_i; Slack_0 = Q_K; Slack_i > 0, Slack_i ≤ Slack_0 and
  1 ≺_(Q_(K−1)) Slack_i; for i < j, log Slack_j ≺ log Slack_i and 1 ≺_(Slack_j) Slack_i; Slack_i is
  below the horizon, with scale SlackS_i = of(Slack_i). Cloud_i = exp(Slack_i) has
  log Cloud_i = Slack_i and Cloud_i > 0; 1 ≺_(Q_j) Cloud_i for all i and j, and 1 ≺_(Cloud_j) Cloud_i
  for i < j; for i > 0, 1 ≺_(Slack_i) L and Cloud_i is below the horizon.
- **(e)** Ejbits_j = Qbits_K^(j+1) and Ej_j = 2^(Ejbits_j). Ej_0 = Q_K; log Ej_j = Ejbits_j·log 2 and
  log Ej_j ≤ Ejbits_j ≤ 2·log Ej_j; Qbits_K ≤ Ejbits_j ≼_(Qbits_K) 1; Ej_j ≥ 2; for i < j,
  1 ≺_(Ej_i) Ej_j; Ej_j ≥ Ej_0 and 1 ≺_(Ej_j) Q_(K+1); Ej_j is below the horizon, with scale
  EjS_j = of(Ej_j).
- **(f)** *Internal permutations.* For internal types A and B, the internal bijections A → B (the
  transfer of the bijections) have internal evaluation, inverse and composition, with the identities
  of bijections, and are determined by their values; the internal permutations of A form a group
  under composition; for internally finite A and B the internal bijections form an internally finite
  type.

*Proof route.* (a) By transfer of Mathlib `Real.pow_div_factorial_le_exp`,
x^(n+1)/(n+1)! ≤ exp x; x > (n+1)! as x is infinite, so xⁿ < exp x for every n, and x ≥ 2: 1 ≺_x exp x.
If x ≺ y and y > 0, then y > n·x for every n, so exp y > (exp x)ⁿ. log 2 by transfer of
1 − 1/x ≤ log x ≤ x − 1 at x = 2 (Mathlib `Real.one_sub_inv_le_log_of_pos`,
`Real.log_le_sub_one_of_pos`). (b) Transfer gives log 2ᵐ = m·log 2 (Mathlib `Real.exp_log`). For
i < j, Qbits_j/Qbits_iⁿ = 2^(idx^(j+1) − n·idx^(i+1)) ≥ 2^(idx^(i+1)·(idx − n)) > 2ⁿ, as idx is
infinite; so 1 ≺_(Qbits_i) Qbits_j, Qbits_i·log 2 ≺ Qbits_j·log 2, and (a) gives 1 ≺_(Q_i) Q_j; also
(log Q_i)ⁿ ≤ Qbits_iⁿ < Qbits_j/2 ≤ log Q_j, and Qbits_iⁿ = 2^(n·idx^(i+1)) < 2^(2^idx) = Q_0, 2^idx
exceeding every standard power of idx. Q_i ≥ Qbits_i ≥ idx. Divisibility: transfer of 2ᵃ | 2ᵇ for
a ≤ b. (c) HyperfiniteLengthCategories §3(c) defines
horizonCount(m) = ⌈exp(exp(c·log 2^(2^(m^(K+1)))))⌉; at m = idx the inner power is Q_K, so
horizonCount(idx) = ⌈exp L⌉, and horizonN = ⌈exp L⌉ since exp L > idx (HyperfiniteLengthCategories
§8(a)). L = exp(c·Qbits_K·log 2) and, for i < K, Qbits_i·log 2 ≺ c·Qbits_K·log 2 by (b), c being
standard; (a) gives 1 ≺_(Q_i) L. For every i, log₂ L = c·2^(idx^(K+1)) exceeds idx^(i+1) + n ≥
log₂(2ⁿ·log Q_i) for every n, so log Q_i ≺ L, and (a) gives 1 ≺_(Q_i) exp L ≤ H. QS_i < QS_j for
i < j by (b). (d) Slackbits_i ≤ Qbits_K/idx^i < Slackbits_i + 1 (floor) and
log Slack_i = Slackbits_i·log 2 with log 2 ≤ 1 give the first bounds; Slack_0 = Q_K as idx⁰ = 1;
log Q_0 ≥ 2^idx/2 exceeds every standard power of idx. log Q_(K−1) = Qbits_(K−1)·log 2 ≺ log Slack_i,
as Qbits_K/(idx^i·Qbits_(K−1)ⁿ) = 2^(idx^(K+1) − n·idx^K)/idx^i exceeds every standard power of 2;
then (a). For i < j, log Slack_i ≥ log Slack_j·idx^(j−i) − 1, with idx and log Slack_j infinite,
gives log Slack_j ≺ log Slack_i, and (a). Slack_i ≤ Q_K, which is below the horizon.
log Cloud_i = Slack_i by transfer; log Q_j ≺ Slack_i, as log₂ Slack_i = Slackbits_i ≥
2^(idx^(K+1))/idx^i − 1 exceeds idx^(j+1) + n for every n; Slack_j ≺ Slack_i for i < j; then (a). For
i > 0, log Slack_i ≤ log Q_K/idx^i ≺ c·log Q_K = log L, and (a) gives 1 ≺_(Slack_i) L; Slack_i ≺ L
then gives 1 ≺_(Cloud_i) exp L ≤ H. (e) Ejbits_j ≥ Ejbits_i·Qbits_K for i < j, and
Qbits_(K+1)/Ejbits_jⁿ = 2^(idx^(K+2) − n(j+1)·idx^(K+1)) exceeds every standard power of 2; then (a),
and Q_(K+1) is below the horizon by (c). (f) Transfer of the group of permutations of a set (Mathlib
`Equiv`, `Equiv.Perm`) and of the finiteness of the set of bijections between finite sets (Mathlib
`Equiv.finite_left`).

*Needs:* 1.1 and 1.2; HyperfiniteLengthCategories §§3, 4, 5, 6, 7 and 8; Mathlib
`Real.pow_div_factorial_le_exp`, `Real.exp_log`, `Real.one_sub_inv_le_log_of_pos`,
`Real.log_le_sub_one_of_pos`, `Equiv`, `Equiv.Perm`, `Equiv.finite_left`.

**Checks.**

- *The horizon formula.* At m = idx the inner power of horizonCount is 2^(2^(idx^(K+1))) =
  2^(Qbits_K) = Q_K, so horizonCount(idx) = ⌈exp L⌉ with L = exp(c·log Q_K) = Q_K^c.
- *i < K is needed in (c).* L = Q_K^c ≤ Q_K, so 1 ≺_(Q_K) L fails.
- *i > 0 is needed in (d).* Cloud_0 = exp(Q_K) > exp L + 1 ≥ H, as Q_K > Q_K^c + 1: Cloud_0 is above
  the horizon, while Cloud_1 = exp(Slack_1) is below it.
- *A two-term gap.* 1 ≺_(Q_0) Q_1, since Q_1/Q_0ⁿ = 2^(2^(idx²) − n·2^idx) > 2ⁿ for every standard n.

Status: T1; the library closes the comparisons by its tactic trop, and the inequalities of the route
are written out here. Locator: OAI26lib, RankCircuits/ScaleSeq.lean (qBitsSpec, Qbits, QN, Q,
hexp_fast, hexp_gap, hlog_two, Q_exp, Q_large, Q_pos, Q_gap, hlog_Q, logQ_large, logQ_gap, Qbits_cmp,
QN_pos, Q_strictMono, QN_strictMono, logHorizonCore, logHorizonCore_pos, toLogHorizonCore,
horizonN_formula, horizonH_bounds, Q_below, QS, QS_cmp, QS_strictMono, Qbits_pos, Qbits_strictMono,
QN_dvd); EllipticRank/Scale.lean (Slackbits, SlackN, Slack, Slack_exp, hlog_Slack, ln_Slack_bound,
Slackbits_growth, Slack_positive, Q_Slack_gap, Slack_zero, ln_Slack_gap, Slack_gap, Slack_growth,
Slack_below, SlackS, Cloud, hlog_Cloud, Cloud_pos, Q_Cloud_gap, Cloud_gap, Slack_horizon_gap,
Cloud_below); EllipticRank/ScaleEj.lean (ejBitsSpec, Ejbits, EjN, Ej, Ejbits_def, Ej_zero, Ej_exp,
hlog_Ej, Ejbits_trigger, Ej_two_le, Ej_gap, Ej_trigger, Ej_below, EjS, EjS_cmp);
RankCircuits/HPerm.lean (HEquiv, HPerm, HEquiv.eval, hsymm, hetrans, HEquiv.equiv, HEquiv.ext, the
One, Mul, Inv and Group instances on HPerm, the HFinite instance on HEquiv).

### Examples

- QS_0 < QS_1 < ⋯ < QS_(K−1) are scales below of(L), and SlackS_1 > SlackS_2 > ⋯ is a decreasing
  sequence of scales above QS_(K−1), with of(Cloud_i) below the horizon for i ≥ 1.
- For a nonempty internally finite A, the internal permutations of A form an internally finite
  group; for A = [std 3] it is the standard copy of the symmetric group on three letters, of order 6.

### Dependencies

5.14 needs 1.1, 1.2 and HyperfiniteLengthCategories §§3–8.

## Downstream consumers

The planned roadmaps below, of the same programme, cite this roadmap by the family's section numbers
(§N, which is L.N here) and clause letters.

- **HyperfiniteLengthCategoriesPartIII** (length categories at a scale): §§1.1, 1.2(c)–(d), 2.5(a),
  2.6(a), 2.7(d), 4.12, 4.13(a) and 4.13(c)–(e).
- **HyperfiniteLengthCategoriesPartIV** (flags of an object): §§1.1, 1.2, 2.6(a)–(c), 2.7(b), 2.7(d),
  3.8(c), 3.8(e)–(f), 3.9(b), 3.9(e), 4.10(b), 4.11(d)–(e), 4.12 and 4.13(a).
- **HyperfiniteLengthCategoriesPartV** (the selection oracle and rich families): §§1.1, 1.2, 1.4(a),
  2.6, 2.7, 3.8, 3.9(b) and 4.10–4.12.
- **HyperfiniteLengthCategoriesPartVI** (the flag arena and its views): §§1.1, 1.2, 2.6, 2.7, 3.8,
  3.9, 4.10–4.13 and 5.14.
- The planned families GlobalAndLocalRegisters, RestrictionSpacesOfStations,
  SamplingFromExpandingNets, SimultaneousNearMinimizers, ObstructionToMixing,
  InterpolationAtRetainedPlaces, ExtractionOfGaussianFlags, VerticalFluxReduction,
  RestrictionToSynchronizedIntervals and InternalWeakCurves, with their Parts, cite sections of all
  five layers; SimultaneousNearMinimizers cites 1.1(a), 1.2(a) and 4.10(a).

## Scope and ownership

This roadmap owns, for the collection's universe: the laws of the comparison relations in every
ordered field (1.1(b)); the horizon, the scales below it with their values, order, moderate and tiny
elements, and testability through the horizon, with their general form for an ordered field and an
infinite element (1.2); the density of scales and property (S) of ℝˢ (1.4); the coefficient field
C_G, the intermediate value property for polynomials over ℝˢ and real closedness of ℝˢ (2.5); the
residue field R_G and the residue map extended by 0, with their general form for a convex ring of an
ordered real closed field (2.6); the law of R_G, its legal maps and small types (2.7); extrema and
meshes (Layer 3); finite-support measures, their internal transfers, slim measures, residue
integrals, residue sums and averages, and telescoping (Layer 4); and the collection's fixed scales
with internal permutations (Layer 5).

Stated elsewhere and cited:

- HyperfiniteLengthCategories: the universe, ℝˢ, internal types, transfer, the horizon, testable
  types, legality and its closure rules (its §§3–12), and countable saturation with overspill and the
  extension of sequences (its §13), which this roadmap's family numbers §3.
- ValuationsOfOrderedFields: the four comparison relations and the ring P_g at a scale with its
  maximal ideal (§2.3), convex rings (§2.1), fields of representatives with the retraction ρ (§3.3),
  growth classes (§4.1), and property (S) with the density of growth classes (§4.2).
- RealRootCountingAndIsolation: real closedness from the intermediate value property (§1.1).
- Mathlib: the finite sums and finitely supported functions, real closed fields, the intermediate
  value theorem, Zorn's lemma, the real exponential and logarithm, well-orderings and bijections
  named above.

Compared and not used: NonstandardExtensionsAndTransfer states, in ultrapowers of a full structure,
near-maxima and extrema (§§3.5(d)–(e)), uniform bounds (§3.4(e)), hyperfinite sums with their finite
laws, exchange and telescoping (§3.6), standard parts of maxima (§5.10(d)), residues of hyperfinite
weighted sums at a convex subring (§5.11(e)), and composites and inverses of internal maps
(§2.3(c)), the counterparts of 3.8, 4.10–4.13 and 5.14(f). Its sums run over internal subsets of one
sort of an ultrapower, while the sums here run over the internal types of HyperfiniteLengthCategories
and admit legal integrands; its residue step at a convex ring is ValuationsOfOrderedFields §3.3(b),
which 2.6 applies directly.

Not treated here: the collection's assembly of its theorems (its file ER/Production.lean and the
stages it combines); standard parts beyond the case G = ⊥ of 2.6; length categories, flags, the
selection oracle and arenas, which are the subjects of HyperfiniteLengthCategoriesPartIII to
HyperfiniteLengthCategoriesPartVI.

## Exact supplier contracts

### From Mathlib

- `Mathlib/FieldTheory/IsRealClosed/Basic.lean`: `IsRealClosed` (2.5(d), 2.6(d)).
- `Mathlib/Topology/Order/IntermediateValue.lean`: `intermediate_value_uIcc`, the intermediate value
  theorem on an interval, transferred in 2.5(c).
- `Mathlib/Order/Zorn.lean`: `zorn_le_nonempty₀`; `Mathlib/Algebra/Field/Subfield/Basic.lean`:
  `Subfield.mem_iSup_of_directed` (2.5(a)).
- `Mathlib/Order/ConditionallyCompleteLattice/Basic.lean`: `exists_lt_of_lt_csSup` (3.8(b)).
- `Mathlib/LinearAlgebra/Finsupp/LinearCombination.lean`: `Finsupp.linearCombination`;
  `Mathlib/Data/Finsupp/Single.lean`: `Finsupp.single`; `Mathlib/Data/Finsupp/Basic.lean`:
  `Finsupp.mapDomain`; the type `Finsupp` (4.10(e)).
- `Mathlib/Algebra/Order/BigOperators/Ring/Finset.lean`:
  `Finset.sum_sq_le_sum_mul_sum_of_sq_le_mul` (4.10(a)); `Mathlib/Algebra/BigOperators/Group/Finset/`:
  `Finset.sum_comm`, `Finset.sum_insert`, `Finset.sum_bij`, `Finset.sum_union`, `Finset.sum_sdiff`,
  `Finset.sum_product`, `Finset.sum_sigma'`, `Finset.sum_range_sub`, the additive forms of the product
  lemmas there (4.10, 4.12, 4.13).
- `Mathlib/SetTheory/Cardinal/Order.lean`: `WellOrderingRel` (4.13(c)).
- `Mathlib/Analysis/Complex/Exponential.lean`: `Real.pow_div_factorial_le_exp`;
  `Mathlib/Analysis/SpecialFunctions/Log/Basic.lean`: `Real.exp_log`,
  `Real.one_sub_inv_le_log_of_pos`, `Real.log_le_sub_one_of_pos` (5.14(a)–(b)).
- `Mathlib/Logic/Equiv/Defs.lean`: `Equiv`, `Equiv.Perm`; `Mathlib/Basic/Finite/Prod.lean`:
  `Equiv.finite_left` (5.14(f)).

Assumed of them: each as stated at the pinned Mathlib; the statements over ℝ are applied to ℝˢ only
through the transfer of HyperfiniteLengthCategories §5.

### From TauCetiRoadmap.HyperfiniteLengthCategories

Cited by the numbers §1–§13 under which its family cites it.

- §3(c): horizonCount, with K = 510000000 and c = 57/100000 in its formula (5.14(c)).
- §§4–5: internal types, representation at a stage, transfer and the quotation ★ (every section that
  transfers a finite statement).
- §6: internal maps, products, dependent maps and pairs, internal predicates and subtypes, internal
  finiteness, |I|ₕ, [n], and idx with std n < idx (1.2, 1.4, 2.5, 3.8, 4.10–4.13, 5.14).
- §7: ℝˢ as an ordered field with std an injective ordered ring map, the internal casts, and the
  internal √, ⌊·⌋, ⌈·⌉, exp and log (1.2, 2.5, 2.6, 3.9, 5.14).
- §8: horizonN, testable types and probes, their closure under products, internal subtypes and
  dependent pairs (1.2, 2.7, 3.8, 4.10, 5.14).
- §§9–12: spaces, laws, plots and legality with presented laws and the witness space; legal equals
  internal on testable types; the closure rules; packing, sections, presented families and selection
  (2.7, Layers 3 and 4).
- §13: extension of sequences, std n ≤ idx and std n < horizonN with [horizonN] testable, overspill
  for legal predicates, initial segments of ℕˢ, and countable saturation for internal and for legal
  predicates (1.2, 1.4, 3.8, 3.9).

### From TauCetiRoadmap.ValuationsOfOrderedFields

- §2.1: convex subrings are valuation rings with convex maximal ideal (1.1).
- §2.3(a), (d): P_g is the smallest convex ring containing g, with maximal ideal m_g, and P_g ⊆ P_h,
  m_h ⊆ m_g when g ∈ P_h; the four comparison relations as divisibility in P_g and membership in m_g
  (1.1, 1.2, 2.5, 2.6).
- §3.3(a)–(c): for an ordered real closed field K and a convex ring A, every subfield of A lies in a
  maximal one; every maximal C has A = C ⊕ m and a monotone retraction ρ : A → C, a ring homomorphism
  with kernel m that is the identity on C, with c ≠ c′ in C giving c − c′ ∉ m; for A the finite
  elements and an ordered embedding f of ℝ, f(ℝ) is the only maximal C containing f(ℝ) (2.5, 2.6).
- §4.1(a), (c): growth classes, their order, and the identification of the collection's scales with
  the growth classes below the horizon (1.2, 1.4).
- §4.2: property (S), and its clause (c), the density of growth classes under (S) (1.4).

### From TauCetiRoadmap.RealRootCountingAndIsolation

- §1.1: an ordered field is real closed if and only if every polynomial changing sign on an interval
  has a root strictly inside it (`isRealClosed_iff_forall_exists_isRoot_Ioo`) (2.5(d)).

## References

- [OAI26TSF] OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*,
  OpenAI Math Release preprint, December 19, 2026 edition, repository openai/math at commit 25d68c0
  (machine-written, not peer reviewed): Definitions 5.21 and 5.22, p. 80; §7.3.3, p. 131;
  Definition 7.8 with the two paragraphs after it, Example 7.9 and Definition 7.10, p. 132.
- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository
  openai/math at commit 25d68c0, folder lean/OAI/NumberTheory (Lean 4 with Mathlib; machine-written,
  not refereed): the files and declarations named in the Locator lines.
