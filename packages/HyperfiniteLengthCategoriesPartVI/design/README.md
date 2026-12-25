# Roadmap: hyperfinite length categories, part VI

**Summary.** The results this roadmap ultimately serves are arithmetic, and the source collection's formal assemblies reach them from named inputs: for elliptic curves over ℚ, every zero of the completed L-function lies on the central line Re s = 1 (ZerosOfEllipticLFunctions) and the rank equals the order of vanishing of the L-function at s = 1 (RankAndOrderOfVanishing); and abelian varieties over number fields have finite Tate–Shafarevich groups (TateShafarevichFiniteness). It serves them through the sampling theorem of SamplingFromExpandingNetsPartII, prepared by SamplingFromExpandingNets: the arena of views built here gives that theorem its metric on flags.

This roadmap, the last of six parts, works at scales g ≤ G with values in the residue field R_g of a scale. Its basic object is a *pair-law cone* over a linearly ordered field K with square roots: a lattice P with an addition, an action of K truncated at 0, a weight m ∈ K, constants c(t) and a pairing π, in which any two elements have a *joint law* (an abstract positive integral against which both elements, their meets, joins, sums and their pairing are computed pointwise), addition is monotone, the pairing is superadditive and it increases under sorting. An *arena* at g is a family of pair-law cones over R_g, one for each object, with every operation legal, a uniform bound over probes and a rich structure.

Its headline theorems:

- *The geometry of a pair-law cone.* With d(X, Y) = √(π(X, X) + π(Y, Y) − 2π(X, Y)), d is a metric with values in K, and for 0 ≤ t ≤ 1 and seg(X, Y, t) = (1 − t)•X + t•Y it satisfies the CAT(0) inequality d(seg(X, Y, t), Z)² ≤ (1 − t)d(X, Z)² + t·d(Y, Z)² − t(1 − t)d(X, Y)², the four-point estimate |π(X, Z) + π(Y, W) − π(X, W) − π(Y, Z)| ≤ d(X, Y)·d(Z, W), and the sorting inequality d(X ⊓ Y, Z ⊓ W)² + d(X ⊔ Y, Z ⊔ W)² ≤ d(X, Z)² + d(Y, W)².
- *The arena of views.* For every length category C at a scale G and every scale g, the charts of C at g with their points form an arena at g, of weight read(dim carrier) at each chart; projection X ↦ ⟨X⟩ of flags is legal and onto, and it carries the trace, the pairing, the hinge functional at 0 and the L¹ distance of flags to those of points.
- *Grading along a chain.* For flags X, Y on an object V and a slicing of V into G-small many slices, Σ_i d(see_i X, see_i Y)² ≤ d(X, Y)², and the loss d(X, Y)² − Σ_i d(see_i X, see_i Y)² is at most 16r·Σ_i fat(X, Y, lo_i) + 2·excess(X, 0, r) + 2·excess(Y, 0, r) for every r ≥ 0.

HyperfiniteLengthCategories and HyperfiniteLengthCategoriesPartII supply internal types, legality, scales, residue fields, residue integrals and residue sums; HyperfiniteLengthCategoriesPartIII supplies length categories, subobjects, dimension and hyperfinite products; HyperfiniteLengthCategoriesPartIV supplies flags, frames, charts and the points of a chart with their pairing and bound; HyperfiniteLengthCategoriesPartV supplies rich families and rich chart points. CATZeroSpaces receives Reshetnyak's and the quadrilateral inequality for metrics with values in an ordered field, of which the four-point estimate here is an instance.

## How to read the build

Below, Layer 0 defines pair-law cones over an ordered field with square roots and proves their geometry: identities and order, the metric, the four-point estimate, the CAT(0) inequality, Busemann convexity along segments, sorting, and the hinge functionals owe and tail. Layer 1 defines arenas at a scale, covered families and the almost-everywhere filter of a residue integral. Layer 2 reads the geometry of Layer 0 in every object of an arena, and adds the mean value principle in R_g and the domination of tails and distances by owe. Layer 3 builds receipts, proves that the views of a length category form an arena, and defines the fine and unit points of a flag. Layer 4 develops the geometry of flags: hyperproducts, integral flags, midpoints and quadrilateral gaps, sectors and induced flags, gradings along a chain with their loss, and shifted meshes.

## Conventions

- **Numbering.** The other parts of the family and the planned roadmaps that use arenas and views cite this roadmap by the short references §1–§16 of its filed text, with clause letters. Section k of that numbering is section L.k here, L being its layer, and the clause letters are kept: §6(d) is §2.6(d), §13(e) is §4.13(e).

  | Cited as | Here | Subject |
  | --- | --- | --- |
  | §§1–4 | 1.1–1.4 | arenas; derived operations and the joint calculus; covered families; the a.e. filter |
  | §§5–7 | 2.5–2.7 | identities and order; metric, four-point estimate, CAT(0), sorting; hinge functionals |
  | §§8–10 | 3.8–3.10 | receipts and displays; the arena of views; volume views, fine and unit points |
  | §§11–16 | 4.11–4.16 | hyperproducts; integral flags; midpoints and quadrilateral gaps; sectors; gradings and loss; shifted meshes |
  | — | 0.17–0.20 | pair-law cones over an ordered field: joint calculus, identities, metric geometry, hinge functionals |

  The clause §3(b) of the filed text, the tiny positive element, is the citation of HyperfiniteLengthCategoriesPartII §3.8(a) made in 1.3(b).
- **The other parts.** HyperfiniteLengthCategories through HyperfiniteLengthCategoriesPartV are cited in the same form: their short reference §k(x) is their section L.k(x), L being the layer that holds their filed section k. For HyperfiniteLengthCategories, Layer 1 holds §§1–3, Layer 2 §§4–5, Layer 3 §§6–8 and Layer 4 §§9–13. For HyperfiniteLengthCategoriesPartII, Layer 1 holds §§1–4, Layer 2 §§5–7, Layer 3 §§8–9, Layer 4 §§10–13 and Layer 5 §14. For HyperfiniteLengthCategoriesPartIII, Layer 1 holds §§1–3, Layer 2 §§4–8, Layer 3 §§9–14, Layer 4 §§15–17 and Layer 5 §§18–20. For HyperfiniteLengthCategoriesPartIV, Layer 1 holds §§1–4, Layer 2 §§5–7, Layer 3 §§8–11 and Layer 4 §§12–13. For HyperfiniteLengthCategoriesPartV, Layer 1 holds §§1–4, Layer 2 §§5–10, Layer 3 §§11–14 and Layer 4 §§15–17. So the points of a chart, §13 of the fourth part, are HyperfiniteLengthCategoriesPartIV §4.13.
- **Sources and statuses.** OAI26TSF is the manuscript, cited by printed numbers and pages. OAI26lib is its formal library at commit 25d68c0. Its locators are files under lean/OAI/NumberTheory, abbreviated RC/Flags = RankCircuits/Flags, RC/SQ = RankCircuits/SQ, XTR = EllipticRank/XTR and XTR/Grade = EllipticRank/XTR/Grade, followed by declaration names in plain type relative to the namespace OAI.NumberTheory.RankCircuits; they are the library's names, not Lean names of this roadmap. The library calls a pair-law cone's joint law Arena.Joint, a point Pt, the weight mass, a chart point Point and the leakage leak. Both texts are machine-written and unrefereed.
  - Every section carries a status. *T1*: the route written is complete from Mathlib, the cited sections and earlier sections. *Definitions*: the section only defines. *Cited*: the statement is another section's. 3.9 is T1 relative to sections that are T2 where they stand, as its status says.
  - Every statement of 1.1–4.16 has a declaration with a closed term at its locator, in files with no sorry, axiom or native_decide, and is proved in the collection's Lean development; nothing is built here. The sections 0.17–0.20, the remark that 1.1 closes with, and the Checks are written here. The statements of 0.17–0.20 are those of 1.2, 2.5, 2.6 and 2.7(a)–(c), (e) read over K, and their routes are the collection's routes, which use only the laws of an ordered field with square roots and the axioms (J), (A), (S), (O).
- **Notation.** K is a linearly ordered field with a square-root map (0.17). G and g are scales, R_g is the residue field of g with val : R_g → ℝˢ and res_g : ℝˢ → R_g, and √ on R_g is that of HyperfiniteLengthCategoriesPartII §2.6(c). For t ∈ K, τ = min(max(t, 0), 1). In an arena, V is an object and X, Y, Z, W are points of V; in Layer 4, V is an object of a length category C at G and X, Y, Z, W are flags on V. Universe levels are those of the library.
- **The action is truncated.** In a pair-law cone, t•X is represented by max(t, 0)·f (0.17(ii)), so (−1)•X = 0 and P is not a K-module (0.17, Checks). Segments are taken with the clamped parameter τ, and shift(X, a) = X + c(a) moves X by a constant.
- **Legality.** Statements carry the library's legality hypotheses ("for legal f", HyperfiniteLengthCategories §4.9(b)). In routes, a family obtained by composing legal operations with legal families is legal (HyperfiniteLengthCategories §4.9(d), §4.11); the legal maps of R_g, √ among them, are HyperfiniteLengthCategoriesPartII §2.7(c). The routes do not repeat this.
- **Junk values.** Division in K is total, with a/0 = 0, so 0.17(b) holds for b = 0 as well. A projection, a fine point or a unit point is taken of a flag fitting the scale (HyperfiniteLengthCategoriesPartIV §4.12(a)); every flag fits G.
- **Terminology.** "Arena", "receipt", "view", "owe", "tail", "excess", "fat", "gain", "charge", "loss", "page", "issue", "wiggle" and the vocabulary of 4.13(e) are the collection's words, each defined where it first appears. "Flat at T against m" (4.13(d)) is a property of a family of flags indexed by subsets, unrelated to the flat sets of ContinuousRankLatticesAndFiltrationsPartII §4.4; "rel" is the chart ratio of HyperfiniteLengthCategoriesPartIV §4.12(b), not the relative rank of ContinuousRankLatticesAndFiltrationsPartIII; the mesh of HyperfiniteLengthCategoriesPartII §3.9 is not the shifted mesh of 4.16.
- **Formal statements.** The companion Lean file states the headline theorems of Layer 0 against the pinned Mathlib alone: the joint law and the pair-law cone of 0.17 as structures over a linearly ordered field with a square-root map given as data with its two laws, and 0.19(b), (c) (triangle inequality), (d) (CAT(0) inequality) and (e) (sorting). The arena of views (3.9) is stated against the companion files of HyperfiniteLengthCategories through HyperfiniteLengthCategoriesPartV, which define legality, the residue fields, charts and their points, and rich families.

## Layer 0: Pair-law cones over an ordered field

The geometry of an arena uses, at each object, only the laws of an ordered field with square roots and the four axioms (J), (A), (S), (O). This layer states that geometry for every pair-law cone over such a field, with its routes; Layer 2 reads it in the objects of an arena.

### 0.17 Pair-law cones and the joint calculus

**Setting.** K is a linearly ordered field (Mathlib `LinearOrder`, `Field`, `IsStrictOrderedRing`) with a map √ : K → K such that √x ≥ 0 and (√x)² = max(x, 0) for every x ∈ K. Such a map is unique when it exists: √x is the nonnegative square root of x for x ≥ 0, and √x = 0 for x ≤ 0. The real numbers with Mathlib's `Real.sqrt` are an instance (`Real.sqrt_nonneg`, `Real.sq_sqrt'`), and so is R_g with the map of HyperfiniteLengthCategoriesPartII §2.6(c), for every scale g.

**Definition (joint law).** Let P be a lattice with an addition + : P × P → P and an action • : K × P → P, with no further law assumed, and let m ∈ K, c : K → P, π : P × P → K and X, Y ∈ P. A *joint law* of (m, c, π, X, Y) consists of a relation "Z is represented by f" between elements Z ∈ P and functions f : K × K → K, a relation "s is the integral of f" between elements s ∈ K and such functions, and a property AE of predicates on K × K, such that:

- (i) AE holds for every predicate true everywhere, and AE p together with AE(p → q) gives AE q;
- (ii) X is represented by (x, y) ↦ x, Y by (x, y) ↦ y and c(t) by the constant t; if Z, U are represented by f, k, then Z ⊓ U, Z ⊔ U, Z + U and t•Z are represented by min(f, k), max(f, k), f + k and max(t, 0)·f, and Z ≤ U holds if and only if AE(f ≤ k);
- (iii) if Z, U are represented by f, k, then π(Z, U) is the integral of f·k; m is the integral of 1; if a, b are the integrals of f, k, then a + b is the integral of f + k and a′·b the integral of a′·k for every a′ ∈ K; AE(f ≤ k) gives a ≤ b; and AE(f ≤ k) together with b ≤ a gives AE(f = k).

**Definition (pair-law cone).** A *pair-law cone over K* is a lattice P with an addition and an action of K, a *weight* m ∈ K, *constants* c : K → P and a *pairing* π : P × P → K, such that:

- (J) any two elements X, Y ∈ P have a joint law of (m, c, π, X, Y);
- (A) X ≤ Y and Z ≤ U give X + Z ≤ Y + U;
- (S) π(X, Z) + π(Y, Z) ≤ π(X + Y, Z);
- (O) π(X, Y) + π(Z, U) ≤ π(X ⊓ Z, Y ⊓ U) + π(X ⊔ Z, Y ⊔ U).

**Derived operations.** For X, Y ∈ P and a, b, t ∈ K: 0 = c(0); the trace tr X = π(X, c(1)); X *has box* a if c(−a) ≤ X ≤ c(a); shift(X, a) = X + c(a); clip(X, b) = (X ⊔ c(−b)) ⊓ c(b); seg(X, Y, t) = (1 − τ)•X + τ•Y with τ = min(max(t, 0), 1); d(X, Y) = √(π(X, X) + π(Y, Y) − 2π(X, Y)); norm X = d(X, 0); owe(X, Y, a) = tr(shift(X, a) ⊔ Y) − tr Y; tail(X, Y, a) = d(shift(X, a) ⊔ Y, Y); d₁(X, Y) = owe(X, Y, 0) + owe(Y, X, 0).

**Statement (the joint calculus).** Let P be a pair-law cone over K, and fix a joint law of two of its elements in which Z, U are represented by f, k.

- (b) AE is monotone, and AE(p ∧ q) holds if and only if AE p and AE q hold. Z = U if and only if AE(f = k); Z has box a if and only if AE(|f| ≤ a). 0, shift(Z, a), clip(Z, a) and seg(Z, U, t) are represented by 0, f + a, min(max(f, −a), a) and (1 − τ)f + τk. Integrals of AE-equal functions are equal. 0 is the integral of 0, and t is the integral of the constant t when m = 1. If a, a′ are the integrals of f, k and b ∈ K, then a·b, a/b, −a and a − a′ are the integrals of f·b, f/b, −f and f − k. tr Z, d(Z, U)², norm(Z)², owe(Z, U, a), tail(Z, U, a)² and d₁(Z, U) are the integrals of f, (f − k)², f², max(f − k + a, 0), max(f − k + a, 0)² and |f − k|.
- (c) *Strictness.* If a ≤ b are the integrals of f, k and AE(k ≤ f), then AE(f = k).

Route (T1).
- (b) Monotonicity of AE: if p implies q everywhere, AE(p → q) holds by (i), and (i) again gives AE q. AE(p ∧ q) from AE p and AE q by (i) applied twice to p → (q → p ∧ q); the converse by monotonicity. Z = U is Z ≤ U and U ≤ Z, which (ii) turns into AE(f ≤ k) and AE(k ≤ f). The box is (ii) for c(−a) ≤ Z and Z ≤ c(a). The representations are (ii) with max(1 − τ, 0) = 1 − τ and max(τ, 0) = τ. If AE(f = k), (iii) gives a ≤ b and b ≤ a. 0 = 0·m is the integral of 0·1, and t = t·m when m = 1. The products, quotients, negatives and differences are the rule a′·b of (iii) and additivity. tr Z = π(Z, c(1)) is the integral of f·1. The radicand of d(Z, U) is the integral of f² + k² − 2fk = (f − k)² ≥ 0, hence ≥ 0, and (√s)² = s for s ≥ 0. owe(Z, U, a) is the integral of max(f + a, k) − k = max(f − k + a, 0), and tail(Z, U, a)² of (max(f + a, k) − k)²; d₁ uses max(f − k, 0) + max(k − f, 0) = |f − k|.
- (c) is the last rule of (iii) with the two functions exchanged.

Every statement about two elements built from X, Y and constants by ⊓, ⊔, +, •, shift, clip and seg, or about linear combinations of their pairings, traces, owes, squared distances and squared tails, thus becomes a statement about the scalars x, y at every point of the joint law: an equality of elements through AE equality, an inequality between integrals through (iii), and an equality from an inequality and the reverse inequality of integrals through (c).

*Needs:* Mathlib `LinearOrder`, `Field`, `IsStrictOrderedRing`, `Lattice`.

Locators: OAI26lib RC/Flags/Arena.lean (Arena.Joint, with values in R_g; the derived operations Obj.mass, Obj.const, Pt.tr, Pt.box, Pt.shift, Pt.clip, Pt.seg, Pt.d, Pt.norm, Pt.owe, Pt.tail, Pt.d₁) and RC/Flags/Joint.lean (Arena.Joint.ae_mono, ae_and, rep_eq, rep_box, rep_zero, rep_shift, rep_clip, rep_seg, stat_eq, stat_zero, stat_const, stat_mul_right, stat_div, stat_neg, stat_sub, stat_tr, stat_d, stat_norm, stat_owe, stat_tail, stat_d₁), read over K. OAI26TSF Proposition 3.7 (p. 44) and Lemma 3.9 (p. 45) evaluate such expressions pointwise in the pair law of two flags, a measure on ℝ² built from ranks of intersections, in a complete cone with real distances. ContinuousRankLatticesAndFiltrations §4.2 (the joint rank measure of two filtrations) and ContinuousRankLatticesAndFiltrationsPartII §7.2 (the cone theorem) are the real-valued counterparts; none of them applies to values in K.

*Status:* definitions; (b) and (c) T1.

**Checks.**

- *The weighted model.* For a finite set A, weights w : A → K with w(α) > 0 for every α, P = K^A with the pointwise order, ⊓, ⊔ and +, t•f = max(t, 0)·f, c(t) the constant t, π(f, k) = Σ_α w(α)f(α)k(α) and m = Σ_α w(α), the joint law of (X, Y) that represents Z by F when Z(α) = F(X(α), Y(α)) for every α, integrates F to Σ_α w(α)F(X(α), Y(α)), and reads AE p as "p(X(α), Y(α)) for every α" satisfies (i)–(iii); strictness uses w > 0. (A) holds pointwise, (S) with equality, and (O) by the pointwise inequality xy + zu ≤ min(x, z)min(y, u) + max(x, z)max(y, u). So the weighted model is a pair-law cone.
- *The direction of owe.* In the weighted model on A = {1, 2} with w = (1, 2), take X = (1, 0) and Y = (0, 3): tr X = 1, tr Y = 6, m = 3, π(X, Y) = 0 and d(X, Y)² = 1 + 18 = 19. Then shift(X, 1) ⊔ Y = (2, 3), so owe(X, Y, 1) = 8 − 6 = 2 = Σ w·max(x − y + 1, 0), and owe(X, Y, 0) = 1, owe(Y, X, 0) = 6, d₁(X, Y) = 7. The reversed convention, tr(X ⊔ shift(Y, a)) − tr shift(Y, a), would give Σ w·max(x − y − 1, 0) = 0 at a = 1, not 2.
- *The truncated action.* In the weighted model with A nonempty, (−1)•c(b) is represented by max(−1, 0)·b = 0, so (−1)•c(b) = 0 ≠ c(−b) for b ≠ 0, and X + (−1)•X = X. A reading of P as a K-module, with c(−b) = (−1)•c(b), contradicts (ii).
- *Square roots.* (√x)² = max(x, 0) forces √(−1) = 0. The ordered field ℚ carries no such map, since 2 is not a square in ℚ; d is defined only over fields in which every nonnegative element is a square.

### 0.18 Identities and order in a pair-law cone

Let P be a pair-law cone over K, X, Y, Z, W ∈ P, a, b, t ∈ K and m its weight.

- (a) m ≥ 0; c(0) = 0; d, norm, d₁, owe and tail are ≥ 0; d, d₁ and π are symmetric; d(X, Y) = 0 if and only if X = Y, if and only if d₁(X, Y) = 0; π(X, 0) = π(0, X) = 0, tr 0 = 0, π(X, X) = norm(X)², and d(X, Y)² = norm(X)² + norm(Y)² − 2π(X, Y).
- (b) + is commutative with neutral element 0; 0•X = 0, 1•X = X, a•0 = 0 and a•(X + Y) = a•X + a•Y; shift(X, 0) = X, shift(0, a) = c(a), shift(shift(X, a), b) = shift(X, a + b) and shift(X, a) + Y = shift(X + Y, a); seg(X, Y, t) = (1 − t)•X + t•Y for 0 ≤ t ≤ 1; seg(X, X, t) = X, seg(X, Y, 0) = X, seg(X, Y, 1) = Y and seg(X, Y, t) = seg(Y, X, 1 − t).
- (c) tr c(a) = a·m; π(X, c(a)) = π(c(a), X) = a·tr X; tr(X + Y) = tr X + tr Y; tr shift(X, a) = tr X + a·m; tr(a•X) = max(a, 0)·tr X; tr seg(X, Y, t) = (1 − t)tr X + t·tr Y for 0 ≤ t ≤ 1; tr(X ⊓ Y) + tr(X ⊔ Y) = tr X + tr Y; π(X, shift(Y, a)) = π(X, Y) + a·tr X; π(X, a•Y) = max(a, 0)π(X, Y).
- (d) shift(X, a) ≤ shift(Y, a) if and only if X ≤ Y; owe(X, Y, a) = 0 if and only if shift(X, a) ≤ Y, if and only if tail(X, Y, a) = 0; owe(X, X, a) = max(a, 0)·m; owe(X, Y, a) − owe(Y, X, −a) = tr X − tr Y + a·m; owe(shift(X, b), Y, a) = owe(X, Y, a + b); owe(X, shift(Y, b), a) = owe(X, Y, a − b); tail(X, Y, a)² + tail(Y, X, −a)² = d(shift(X, a), Y)².
- (e) X ≤ Y gives tr X ≤ tr Y, and X = Y if also tr Y ≤ tr X; X ≤ Y and a ≤ b give shift(X, a) ≤ shift(Y, b); X ≤ Y gives t•X ≤ t•Y; X ≤ Y and Z ≤ W give seg(X, Z, t) ≤ seg(Y, W, t). Box a and a ≤ b give box b; boxes a, b of X, Y give box a + b of X + Y, box max(t, 0)·a of t•X, and box a of seg(X, Y, t) if X and Y both have box a; box a gives clip(X, a) = X and norm(X)² ≤ a²·m; 0 and clip(X, a) have box a for a ≥ 0; X with box a and Y with box b give d(X, Y)² ≤ (a + b)·d₁(X, Y) and, if a + b + t ≤ 0, tail(X, Y, t) = 0.
- (f) If m = 0, P has exactly one element.

Route (T1). Each statement about two elements is the stated scalar fact at every point of their joint law (0.17(b)), an equality of elements through AE equality. d = 0, d₁ = 0 and owe = 0 come from 0.17(c) applied to (x − y)², |x − y| and max(x − y + a, 0) with integral 0; X = Y from X ≤ Y and tr Y ≤ tr X from 0.17(c) applied to x ≤ y. (f) is 0.17(c) applied to 1 ≥ 0, whose integral is m = 0: it gives AE(1 = 0), hence AE of every predicate, so any two elements are equal, and c(0) is one. The statements in four elements come from (A) and the two-element statements: seg(X, Z, t) ≤ seg(Y, W, t) adds (1 − τ)•X ≤ (1 − τ)•Y and τ•Z ≤ τ•W.

*Needs:* 0.17.

Locators: OAI26lib RC/Flags/Planes.lean (Obj.mass_nonneg, Pt.d_nonneg, norm_nonneg, d₁_nonneg, owe_nonneg, tail_nonneg, d_comm, pair_comm, d_sq, d_sq_pair, d₁_comm, add_comm_pt, smul_add_pt, shift_add, seg_eq, seg_comm, tr_seg, tr_inf_add_tr_sup, owe_eq, owe_neg, owe_shift, owe_shift_right, tail_eq, tail_sum, tr_mono, eq_of_le_of_tr_ge, shift_mono, smul_mono, seg_mono, box.mono, box.add, box.smul, box.seg, box.clip, box_zero, clip_box, box.norm_sq, box.tail_zero, box.d_sq_le, subsingleton_of_mass_zero), read over K. OAI26TSF Proposition 3.7 (p. 44) states, for flags with real lengths, that such expressions are evaluated pointwise in the pair law.

*Status:* T1.

**Checks.**

- *A one-element cone.* The weighted model over the empty set has P = K^∅ = {0} and m = 0, as (f) says; in the weighted model, m = 0 forces A = ∅ because every weight is positive.
- *owe vanishes exactly below.* In the weighted model of 0.17 (A = {1, 2}, w = (1, 2), X = (1, 0), Y = (0, 3)), owe(X, Y, −1) = 1·max(1 − 0 − 1, 0) + 2·max(0 − 3 − 1, 0) = 0 and shift(X, −1) = (0, −1) ≤ Y; at a = 1, owe(X, Y, 1) = 2 and shift(X, 1) = (2, 1) ≰ Y. The identity of (d) reads owe(X, Y, 1) − owe(Y, X, −1) = 2 − 4 = −2 = 1 − 6 + 1·3.
- *The box bound on tail is sharp.* In the one-point weighted model (A = {α}, w = 1), X = 1 has box 1 and Y = −1 has box 1; at t = −2, x − y + t = 0 and tail(X, Y, −2) = 0, while at t = −2 + ε, ε > 0, tail = ε.

### 0.19 The metric, the four-point estimate, the CAT(0) inequality and sorting

Let P be a pair-law cone over K, X, Y, Z, W ∈ P, a, t ∈ K and m its weight.

- (a) d(shift(X, a), Y)² = d(X, Y)² + 2a(tr X − tr Y) + a²m; d(shift(X, a), shift(Y, a)) = d(X, Y); d(t•X, t•Y) = max(t, 0)·d(X, Y); norm(t•X) = max(t, 0)·norm X; norm(X + Y)² = norm(X)² + norm(Y)² + 2π(X, Y); π(X, Y) + π(X, Z) ≤ π(X, Y + Z); d(X + Z, Y + W)² ≤ d(X, Y)² + d(Z, W)² + 2(π(X, Z) + π(Y, W) − π(X, W) − π(Y, Z)).
- (b) *Four-point estimate.* |π(X, Z) + π(Y, W) − π(X, W) − π(Y, Z)| ≤ d(X, Y)·d(Z, W); equivalently d(X, W)² + d(Y, Z)² ≤ d(X, Z)² + d(Y, W)² + 2d(X, Y)·d(Z, W).
- (c) d is a metric with values in K (triangle inequality); d(X + Z, Y + W) ≤ d(X, Y) + d(Z, W); d(X + Z, Y + Z) ≤ d(X, Y); |π(X, Z) − π(Y, Z)| ≤ d(X, Y)·norm Z; |π(X, Y)| ≤ norm X·norm Y; |tr X − tr Y| ≤ d(X, Y)·√m; |d(X, Z) − d(Y, Z)| ≤ d(X, Y); |d(X, Z) − d(Y, W)| ≤ d(X, Y) + d(Z, W); |norm X − norm Y| ≤ d(X, Y); d(X, Y) ≤ norm X + norm Y; norm(X + Y) ≤ norm X + norm Y.
- (d) For 0 ≤ t ≤ 1: (1 − t)π(X, Z) + t·π(Y, Z) ≤ π(seg(X, Y, t), Z); norm(seg(X, Y, t))² = (1 − t)norm(X)² + t·norm(Y)² − t(1 − t)d(X, Y)²; the *CAT(0) inequality* d(seg(X, Y, t), Z)² ≤ (1 − t)d(X, Z)² + t·d(Y, Z)² − t(1 − t)d(X, Y)²; d(seg(X, Y, t), seg(Z, W, t)) ≤ (1 − t)d(X, Z) + t·d(Y, W), so d(seg(X, Y, t), Z) ≤ (1 − t)d(X, Z) + t·d(Y, Z); d(seg(X, Y, t), seg(X, Y, s)) = |t − s|·d(X, Y) for 0 ≤ s ≤ 1, d(seg(X, Y, t), X) = t·d(X, Y) and d(seg(X, Y, t), Y) = (1 − t)d(X, Y); and the gap form d(seg(X, Y, t), seg(Z, W, t))² ≤ (1 − t)d(X, Z)² + t·d(Y, W)² − t(1 − t)(d(X, Y) − d(Z, W))².
- (e) *Sorting.* d(X ⊓ Y, Z ⊓ W)² + d(X ⊔ Y, Z ⊔ W)² ≤ d(X, Z)² + d(Y, W)²; and d(X ⊔ Z, Y ⊔ Z), d(X ⊓ Z, Y ⊓ Z) and d(clip(X, a), clip(Y, a)) are ≤ d(X, Y).

Route (T1), in this order.
- (a) The identities in two elements by the joint calculus (0.17(b)): (x + a − y)² = (x − y)² + 2a(x − y) + a², and the integral of the constant a² is a²m. π(X, Y) + π(X, Z) ≤ π(X, Y + Z) is (S) with the symmetry of π (0.18(a)). The last bound: expand both squared distances with 0.18(a) and norm(X + Z)² = norm(X)² + norm(Z)² + 2π(X, Z), and bound π(X + Z, Y + W) below by (S) in each argument.
- (d), first three clauses. seg(X, Y, t) = (1 − t)•X + t•Y (0.18(b)), so (S) and π(t•X, Z) = t·π(X, Z) for t ≥ 0 (0.18(c)) give the first. In the joint law of X and Y, ((1 − t)x + ty)² = (1 − t)x² + ty² − t(1 − t)(x − y)², which gives the norm of a segment. The CAT(0) inequality follows from these two and 0.18(a): d(seg, Z)² = norm(seg)² + norm(Z)² − 2π(seg, Z).
- (c), the triangle inequality. If d(Z, X) = 0 or d(Z, Y) = 0, the points agree (0.18(a)). Otherwise let 0 < t < 1. The CAT(0) inequality with d(seg(X, Y, t), Z)² ≥ 0 gives t(1 − t)d(X, Y)² ≤ (1 − t)d(X, Z)² + t·d(Y, Z)², that is d(X, Y)² ≤ d(Z, X)²/t + d(Z, Y)²/(1 − t). At t = d(Z, X)/(d(Z, X) + d(Z, Y)) the right side is (d(Z, X) + d(Z, Y))², and √ is monotone on K≥0. So d is a pseudometric with values in K, and a metric by 0.18(a).
- (b) The hypothesis of Reshetnyak's inequality over an ordered field (CATZeroSpaces Layer 1, its section on metrics with values in an ordered field, clause (ii)) is the CAT(0) inequality with p = seg(X, Y, t). That clause gives the second form at (x₁, x₂, x₃, x₄) = (X, Y, W, Z); the first form follows from the second and the same with Z and W exchanged, by 0.18(a): d(X, W)² + d(Y, Z)² − d(X, Z)² − d(Y, W)² = 2(π(X, Z) + π(Y, W) − π(X, W) − π(Y, Z)).
- (c), the rest. The sum bound from (a) and (b): the right side of the last bound of (a) is at most (d(X, Y) + d(Z, W))². |tr X − tr Y| is the bound on |π(X, Z) − π(Y, Z)| at Z = c(1), with norm(c(1))² = m; that bound and |π(X, Y)| ≤ norm X·norm Y are (b) at (X, Y, Z, 0) and (X, 0, Y, 0). The remaining clauses are the triangle inequality, with 0 for one of the points.
- (d), the rest. The diagonal bound: seg(X, Y, t) = (1 − t)•X + t•Y, the sum bound of (c) and d(s•X, s•Z) = s·d(X, Z) for s ≥ 0 (a). Distances along one segment pointwise: ((1 − t)x + ty) − ((1 − s)x + sy) = (s − t)(x − y). The gap form is clause (iii) of the CATZeroSpaces section, with p = seg(X, Y, t) and q = seg(Z, W, t).
- (e) min(x, y)² + max(x, y)² = x² + y² in each joint law gives norm(X ⊓ Y)² + norm(X ⊔ Y)² = norm(X)² + norm(Y)², and (O) bounds the cross terms. The other three from the first at (X, Z, Y, Z), where d(Z, Z) = 0, and clip as ⊓ after ⊔.

The collection's own route of (b) is the cone algebra: with α = d(X, Y), β = d(Z, W) > 0, 0 ≤ d(β•X + α•W, β•Y + α•Z)² ≤ 2α²β² + 2αβ(π(X, W) + π(Y, Z) − π(X, Z) − π(Y, W)) by (a), and exchanging Z and W gives the other sign.

*Needs:* 0.17; 0.18; CATZeroSpaces Layer 1 (its section on metrics with values in an ordered field).

Locators: OAI26lib RC/Flags/Curvature.lean (Pt.d_shift_sq, d_shift_shift, d_smul, norm_smul, norm_add_sq, pair_superadd_right, d_add_sq, pair_diff_cs, d_quad, d_triangle, d_add, abs_pair_diff, abs_pair_sub, abs_pair, abs_tr_sub, abs_d_sub, abs_d_sub_pair, abs_norm_sub, d_le, norm_add, d_add_right, pair_seg, norm_seg_sq, d_seg_sq, d_seg_diag, d_seg, d_seg_same, d_seg_start, d_seg_end, d_seg_diag_sq_gap, d_sort, d_sup, d_inf, d_clip), read over K; the library proves (b) by the cone algebra and the triangle inequality from (b). Comparisons, not applied, since their distances are real: the CN inequality of CATZeroSpaces §1.1 is (d) at the midpoint seg(X, Y, 1/2); Reshetnyak's inequality of CATZeroSpaces §1.3 is the second form of (b); the diagonal bound of (d) is Busemann convexity, CATZeroSpaces §2.1, for the segments seg; ContinuousRankLatticesAndFiltrationsPartII §1.1 treats geodesic points of real CAT(0) spaces; (e) is the sorting inequality of exponent 2 in the sense of the Conventions and §1.1 of ContinuousRankLatticesAndFiltrationsPartIII, there for real pseudometrics, and ContinuousRankLatticesAndFiltrationsPartIV §§2.1–2.3 prove it for real L² filtrations. OAI26TSF Lemma 3.12 (p. 46) and the paragraph "The triangle and four-point inequalities" of §7.3.6 (p. 140) state (b)–(d) for flags; the manuscript proves the four-point estimate by the quadrilateral inequality and subdivision, and the triangle inequality by the argument of (c) above.

*Status:* T1.

**Checks.**

- *The four-point estimate is sharp.* In the one-point weighted model (P = K, w = 1), π(X, Z) + π(Y, W) − π(X, W) − π(Y, Z) = (x − y)(z − w), whose absolute value is d(X, Y)·d(Z, W) for every quadruple.
- *Sorting can be strict.* In the one-point weighted model, X = 0, Y = 1, Z = 1, W = 0 give d(X ⊓ Y, Z ⊓ W)² + d(X ⊔ Y, Z ⊔ W)² = 0 + 0, while d(X, Z)² + d(Y, W)² = 2.
- *The CAT(0) inequality is an equality in the weighted model.* There (S) is an equality, and with A = {α}, X = 0, Y = 2, Z = 1, t = 1/2: seg = 1, d(seg, Z)² = 0 and (1/2)·1 + (1/2)·1 − (1/4)·4 = 0. In a cone of flags it can be strict (4.13, Checks).
- *Clamping the parameter.* In the one-point weighted model with X = 0, Y = 1, seg(X, Y, 2) = Y, as τ = 1; the unclamped (1 − 2)•X + 2•Y = 2•Y = 2 is at distance 1 from Y. So d(seg(X, Y, t), X) = t·d(X, Y) needs 0 ≤ t ≤ 1.

### 0.20 Hinge functionals in a pair-law cone

Let P be a pair-law cone over K, X, Y, Z, W ∈ P, a, b, t ∈ K and m its weight.

- (a) shift(X, a) ≤ Z and Y ≤ Z give owe(X, Y, a) ≤ tr Z − tr Y and tail(X, Y, a) ≤ d(Z, Y). owe(X + Z, Y + W, a + b) ≤ owe(X, Y, a) + owe(Z, W, b), and the same for tail. For t ≥ 0, owe(t•X, t•Y, ta) = t·owe(X, Y, a), and the same for tail. For 0 ≤ t ≤ 1, owe(seg(X, Z, t), seg(Y, W, t), (1 − t)a + tb) ≤ (1 − t)owe(X, Y, a) + t·owe(Z, W, b), and the same for tail. owe(X ⊓ Y, Z ⊓ W, a) + owe(X ⊔ Y, Z ⊔ W, a) ≤ owe(X, Z, a) + owe(Y, W, a), and the same for tail². Y ≤ Z gives owe(X, Z, a) ≤ owe(X, Y, a), and likewise for tail; X ≤ Z, W ≤ Y and a ≤ b give owe(X, Y, a) ≤ owe(Z, W, b), and likewise for tail. tail(shift(X, b), Y, a) = tail(X, Y, a + b) and tail(shift(X, b), shift(Y, b), a) = tail(X, Y, a). owe(X, Z, a + b) ≤ owe(X, Y, a) + owe(Y, Z, b), and likewise for tail.
- (b) d₁ satisfies the triangle inequality; d₁(X ⊓ Y, Z ⊓ W) + d₁(X ⊔ Y, Z ⊔ W) ≤ d₁(X, Z) + d₁(Y, W); d₁(X + Z, Y + W) ≤ d₁(X, Y) + d₁(Z, W); d₁(seg(X, Z, t), seg(Y, W, t)) ≤ (1 − t)d₁(X, Y) + t·d₁(Z, W) for 0 ≤ t ≤ 1; d₁(clip(X, b), clip(Y, b)) ≤ d₁(X, Y).
- (c) tail(X, Y, 0) ≤ d(X, Y); owe(X, Y, 0) ≤ d₁(X, Y); owe(X, Y, a) ≤ tail(X, Y, a)·√m; d₁(X, Y) ≤ d(X, Y)·√m; |tr X − tr Y| ≤ d₁(X, Y); owe(X, Y, a) ≤ owe(Z, W, a) + owe(X, Z, 0) + owe(W, Y, 0) and |owe(X, Y, a) − owe(Z, W, a)| ≤ d₁(X, Z) + d₁(Y, W); the same two for tail, with d in place of d₁; and, for a ≤ 0, owe and tail of (X ⊔ Z, Y ⊔ Z), of (X ⊓ Z, Y ⊓ Z) and of (clip(X, b), clip(Y, b)) at a are at most those of (X, Y).
- (e) tail(X, Y, a)² + 2(b − a)owe(X, Y, a) ≤ tail(X, Y, b)² ≤ tail(X, Y, a)² + 2(b − a)owe(X, Y, a) + (b − a)²m.

Route (T1).
- (a) Write S = shift(X, a) ⊔ Y. *Bounds:* S ≤ Z gives tr S ≤ tr Z (0.18(e)), and meeting Z and Y with S gives d(S, Y) ≤ d(Z, Y) (0.19(e)). *Sums:* (shift(X, a) ⊔ Y) + (shift(Z, b) ⊔ W) lies, by (A), above shift(X + Z, a + b) = shift(X, a) + shift(Z, b) and above Y + W; then tr is additive (0.18(c)), respectively 0.19(c). *Scalings* by the joint calculus (0.17(b)); *segments* from sums and scalings. *Sorting:* with P′ = shift(X, a) ⊔ Z and Q′ = shift(Y, a) ⊔ W, the bounds with P′ ⊓ Q′ and P′ ⊔ Q′, then tr(⊓) + tr(⊔) (0.18(c)), respectively 0.19(e). *For Y ≤ Z:* tr(shift(X, a) ⊔ Z) ≤ tr(S ⊔ Z) = tr S + tr Z − tr(S ⊓ Z) ≤ tr S + tr Z − tr Y; for tail, the bound with S ⊔ Z and d(S ⊔ Z, Y ⊔ Z) ≤ d(S, Y). *Monotonicity* from this and the bounds; the *shift rules* by the joint calculus and 0.19(a). *Triangle:* with X′ = shift(X, b) and U = shift(Y, b) ⊔ Z, the terms are those of (X′, Z) and (X′, shift(Y, b)) at a and of (Y, Z) at b; use the bound with shift(X′, a) ⊔ U, the case shift(Y, b) ≤ U and tr U − tr Z = owe(Y, Z, b), respectively the triangle inequality of d through U.
- (b), (c) From (a), 0.19(c) with Z = c(1), and the pointwise identities d₁(X, Y) = tr(X ⊔ Y) − tr(X ⊓ Y) and d(X, Y) = d(X ⊔ Y, X ⊓ Y). At a ≤ 0: sorting at (X, Z, Y, Z), as owe(Z, Z, a) = tail(Z, Z, a) = 0 for a ≤ 0 (0.18(d)).
- (e) With z = x − y + a and w = x − y + b at every point of the joint law: max(z, 0)² + 2(w − z)max(z, 0) ≤ max(w, 0)² ≤ (max(z, 0) + (w − z))² for all z, w, so (e) needs no order between a and b. First: for z < 0 the left side is 0; for z ≥ 0 it is 2wz − z² = w² − (w − z)², which is ≤ w² if w ≥ 0 and ≤ 0 if w < 0. Second: max(z, 0) + w − z ≥ w, and max(w, 0)² is w² (w ≥ 0) or 0. The constant (b − a)² integrates to (b − a)²m.

At a = 0, owe(·, ·, 0) and d₁ are the relative rank and the rank distance of the trace, a modular and strictly increasing function on P (0.18(c), (e)); their triangle, monotonicity and sorting clauses and |tr X − tr Y| ≤ d₁ are then the laws ContinuousRankLatticesAndFiltrationsPartIII §§2.1(d), (e), (h), 2.2(b), (e), (f) read with values in an ordered abelian group, as HyperfiniteLengthCategoriesPartIII §0.21 reads them. The route above covers every a.

*Needs:* 0.17; 0.18; 0.19.

Locators: OAI26lib RC/Flags/Hinge.lean (Pt.owe_bound, tail_bound, owe_add, tail_add, owe_smul, tail_smul, owe_seg_var, owe_seg, tail_seg_var, tail_seg, owe_sort, tail_sort, owe_antitone, tail_antitone, tail_shift, owe_triangle, tail_triangle, owe_mono, tail_mono, d₁_triangle, d₁_sort, d₁_add, d₁_seg, tail_le_d, owe_le_d₁, owe_le_tail, d₁_le_d, abs_tr_sub_le_d₁, owe_lipschitz_one_side, abs_owe_sub, tail_lipschitz_one_side, abs_tail_sub, owe_sup, owe_inf, owe_clip, tail_sup, tail_inf, tail_clip, d₁_clip) and RC/Flags/MeanValue.lean (Pt.tail_sq_lower, tail_sq_upper), read over K. owe and tail are the stop-loss transform of the difference of the scores in the joint law and its squared form (0.17(b)). OAI26TSF Lemma 3.13 (p. 46) states that sorting contracts d₁ for flags.

*Status:* T1.

**Checks.**

- *a ≤ 0 is needed in the last clause of (c).* In the one-point weighted model, X = 0, Y = 1, Z = 2 and a = 1 give owe(X ⊔ Z, Y ⊔ Z, 1) = owe(2, 2, 1) = 1, while owe(X, Y, 1) = max(0 − 1 + 1, 0) = 0.
- *(e) is attained on the right.* In the one-point weighted model with x − y = 1/2, a = 0 and b = 1: tail(X, Y, 0)² = 1/4, owe(X, Y, 0) = 1/2 and tail(X, Y, 1)² = 9/4. The lower bound is 1/4 + 1 = 5/4 ≤ 9/4, and the upper bound is 1/4 + 1 + 1 = 9/4, an equality since z = 1/2 ≥ 0.
- *owe at 0 and d₁.* In the weighted model of 0.17 (X = (1, 0), Y = (0, 3), w = (1, 2)), owe(X, Y, 0) = 1 = tr(X ⊔ Y) − tr Y = 7 − 6 and d₁(X, Y) = 7 = tr(X ⊔ Y) − tr(X ⊓ Y) = 7 − 0, while |tr X − tr Y| = 5 ≤ 7 ≤ d(X, Y)·√m = √19·√3 ≈ 7.55.

### Examples

The weighted models over a finite set with positive weights (0.17, Checks), the one-element cone, and the points of one object of an arena at a scale (1.1), in particular the views of a length category (3.9).

### Dependencies

0.17 uses Mathlib only. 0.18 uses 0.17. 0.19 uses 0.17, 0.18 and CATZeroSpaces Layer 1 (its section on metrics with values in an ordered field). 0.20 uses 0.17, 0.18 and 0.19.

## Layer 1: Arenas, covered families and the a.e. filter

This layer defines arenas at a scale, with their derived operations and the joint calculus, and two tools the later parts of the family use: covered families, over which legal extrema exist, and the almost-everywhere filter of a residue integral.

### 1.1 Arenas

A *joint law* of (m, c, π, X, Y) at a scale g, for a lattice P with an addition and an action of R_g, m ∈ R_g, c : R_g → P, π : P × P → R_g and X, Y ∈ P, is a joint law in the sense of 0.17 with K = R_g, an ordered field with the square-root map of HyperfiniteLengthCategoriesPartII §2.6(a), (c).

An *arena at g* consists of: a type of objects; for each object V a type Pt(V) of points; laws of objects and of points in two spaces, every object and every point being legal (HyperfiniteLengthCategories §4.9); on each Pt(V) a lattice, an addition and an action of R_g; a weight m(V) ∈ R_g, constants c_V : R_g → Pt(V) and a pairing π on Pt(V); weight, constants, pairing, ⊔, ⊓, + and the action legal in all arguments, the object included; and the following axioms.

- (J) Any two points X, Y of one object V have a joint law of (m(V), c_V, π, X, Y).
- (A) X ≤ Y and Z ≤ U give X + Z ≤ Y + U.
- (S) π(X, Z) + π(Y, Z) ≤ π(X + Y, Z).
- (O) π(X, Y) + π(Z, U) ≤ π(X ⊓ Z, Y ⊓ U) + π(X ⊔ Z, Y ⊔ U).
- (B) For a probe I (HyperfiniteLengthCategories §3.8(b)) and legal families of objects V_i and of points X_i ∈ Pt(V_i), some b ≥ 0 has c(−b) ≤ X_i ≤ c(b) for every i.
- (R) A rich space with a rich law of every Pt(V) in it (HyperfiniteLengthCategoriesPartV §3.12(a)), such that, for an internal type I of the probes' level, objects v_i and points x_i, y_i of v_i: x rich gives v petit (HyperfiniteLengthCategoriesPartV §3.11(a)); v and x petit give x rich; x and y rich give x + y, x ⊓ y and x ⊔ y rich, a·x rich for every petit a : I → R_g, and i ↦ π(x_i, y_i) two-way (HyperfiniteLengthCategoriesPartV §2.5(c)).

Each object V of an arena at g gives the pair-law cone (Pt(V), m(V), c_V, π) over R_g, by (J), (A), (S) and (O).

*Needs:* 0.17; HyperfiniteLengthCategories 3.8; HyperfiniteLengthCategories 4.9; HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartV 2.5; HyperfiniteLengthCategoriesPartV 3.11; HyperfiniteLengthCategoriesPartV 3.12.

Locators: OAI26lib RC/Flags/Arena.lean (Arena.Joint; the structure Arena, with fields Obj, Pt, objSpace, ptSpace, the laws and allObj, allPt, lattice, add, smul, weight, constant, pairing, legal_weight, legal_constant, legal_pairing, legal_sup, legal_inf, legal_add, legal_smul, joint_nonempty (J), add_mono (A), superadd (S), sort_mono (O), bounded (B), and rSpace, rLaw, petit_ambient, rich_petit, rich_add, rich_inf, rich_sup, rich_smul, twoway_pairing (R)). This is the collection's own interface for the flag cone with its pair law. OAI26TSF Proposition 3.7 (p. 44) and Lemma 3.9 (p. 45) take a pair law that is a measure on ℝ² built from ranks of intersections, in a complete cone with real distances; here the joint law is an abstract positive integral with values in R_g, (S) and (O) are axioms, and there is no completeness.

*Status:* definitions.

**Checks.**

- *The weight is the integral of 1.* In every joint law of two points of V, m(V) is the integral of 1 (0.17(iii)), so m(V) ≥ 0 by 0.17(iii) applied to 0 ≤ 1; an arena with an object of negative weight does not exist.

### 1.2 Derived operations; the joint calculus

In an arena at g, for points X, Y of an object V and a, t ∈ R_g, the derived operations are those of 0.17 for the pair-law cone Pt(V): 0 = c(0), tr X = π(X, c(1)), box, shift(X, a) = X + c(a), clip(X, b) = (X ⊔ c(−b)) ⊓ c(b), seg(X, Y, t) = (1 − τ)•X + τ•Y with τ = min(max(t, 0), 1), d(X, Y) = √(π(X, X) + π(Y, Y) − 2π(X, Y)), norm X = d(X, 0), owe(X, Y, a) = tr(shift(X, a) ⊔ Y) − tr Y, tail(X, Y, a) = d(shift(X, a) ⊔ Y, Y) and d₁(X, Y) = owe(X, Y, 0) + owe(Y, X, 0). All are legal, in the object as well.

- (a) (B) holds for every testable index type; every point has a box b ≥ 0.
- (b) In a joint law of two points of V with Z, U represented by f, k: AE is monotone and AE(p ∧ q) holds if and only if AE p and AE q hold; Z = U if and only if AE(f = k); Z has box a if and only if AE(|f| ≤ a); 0, shift(Z, a), clip(Z, a) and seg(Z, U, t) are represented by 0, f + a, min(max(f, −a), a) and (1 − τ)f + τk; integrals of AE-equal functions are equal; 0 is the integral of 0, and t of t when m(V) = 1; if a, a′ are the integrals of f, k and b ∈ R_g, then a·b, a/b, −a and a − a′ are the integrals of f·b, f/b, −f and f − k; tr Z, d(Z, U)², norm(Z)², owe(Z, U, a), tail(Z, U, a)² and d₁(Z, U) are the integrals of f, (f − k)², f², max(f − k + a, 0), max(f − k + a, 0)² and |f − k|.
- (c) If a ≤ b are the integrals of f, k and AE(k ≤ f), then AE(f = k).

Route (T1).
- Legality: the derived operations are composites of the weight, the constants, the pairing, ⊔, ⊓, + and the action, which are legal by 1.1, with the legal operations of R_g, √ among them (HyperfiniteLengthCategoriesPartII §2.7(c)).
- (a) A testable type is an internal retract of a probe (HyperfiniteLengthCategories §3.8(d)): pull the families back along the retraction and apply (B) on the probe. For one point, the one-element internal type is a probe.
- (b), (c) are 0.17(b), (c) for the pair-law cone Pt(V) (1.1).

The collection's tactic flat applies (b) and (c): it turns a comparison of points built from two points and constants, or of linear combinations of their statistics, into the scalar statement at every point of the joint law. It is described here and is not a target.

*Needs:* 0.17; 1.1; HyperfiniteLengthCategories 3.8; HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartII 2.7.

Locators: OAI26lib RC/Flags/Arena.lean (Obj.mass, Obj.const, Pt.pair, Pt.tr, Pt.box, Pt.shift, Pt.clip, Pt.seg, Pt.d, Pt.norm, Pt.owe, Pt.tail, Pt.d₁ with their legality lemmas, Pt.bounded and Pt.exists_box for (a), Pt.joint) and RC/Flags/Joint.lean (the lemmas listed at 0.17); RC/Flags/Flat.lean holds the tactic flat.

*Status:* T1.

### 1.3 Covered families

For an internal type I and types α_i with laws in one space, the family α is *covered* if some nonempty probe D and some legal family of surjections e_i : D → α_i exist.

- (a) Then every α_i is nonempty, α has a legal section, and every element of every α_i is legal. Covered families stay covered under pullback along a legal r : J → I, under images by legal families of surjections, and under products α_i × β_i. For testable I, α is covered if α ∘ r is covered for every probe P and internal r : P → I. For a testable nonempty internal J, the constant family J is covered, and so is its image under a legal family of surjections. For legal a, b : I → R_g with a_i ≤ b_i, the intervals [a_i, b_i] form a covered family.
- (b) Some x > 0 is G-tiny: this is HyperfiniteLengthCategoriesPartII §3.8(a), cited.
- (c) For testable I, covered α and legal f_i : α_i → R_G, some legal section x has f_i(x_i) ≤ f_i(y) for every i and every y ∈ α_i; likewise for maxima; and if every f_i has a zero, some legal section consists of zeros.
- (d) β is *detectable* at G if a legal family d_i : β_i × β_i → R_G has d_i(x, y) = 0 if and only if x = y. For testable I, covered α, detectable β, legal f_i : α_i → β_i and legal z with z_i ∈ f_i(α_i) for every i, some legal section x has f_i(x_i) = z_i for every i.

Route (T1 for (a), (c), (d)).
- (a) Compose e with r, respectively with the surjections; for products take the probe D × D′ and pairs; for testable I pull back along a retraction of a probe onto I (HyperfiniteLengthCategories §3.8(d)); J itself through such a retraction; intervals through the mesh onto [a_i, b_i] (HyperfiniteLengthCategoriesPartII §3.9(b)).
- (c) Replace I by a probe P with retraction r, s, and consider (p, u) ↦ f_(r p)(e_(r p)(u)) on P × D: a legal R_G-valued family on a testable type, which an internal hyperreal family h approximates (HyperfiniteLengthCategoriesPartII §2.7(b)). With a tiny ε > 0 from (b), transfer (HyperfiniteLengthCategories §2.5) of "for a finite nonempty set and ε > 0, every real function has a point within ε of its minimum, chosen as a function of the parameter" gives an internal t : P → D with h(p, t p) ≤ h(p, u) + ε for every u; as ε is tiny, f(t p) ≤ f(u) in R_G (HyperfiniteLengthCategoriesPartII §2.6(a)); put x_i = e_i(t(s i)). Maxima with −f, zeros with |f|.
- (d) (c) applied to d_i(f_i(·), z_i), which has a zero on α_i.

*Needs:* HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategories 3.8; HyperfiniteLengthCategories 4.9; HyperfiniteLengthCategories 4.10; HyperfiniteLengthCategories 4.11; HyperfiniteLengthCategories 4.12; HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartII 2.7; HyperfiniteLengthCategoriesPartII 3.8; HyperfiniteLengthCategoriesPartII 3.9.

Locators: OAI26lib RC/Flags/Covered.lean (NSA.Covered, Covered.nonempty, section_exists, legal_all, reindex, image, prod, of_probe, internal, of_token, exists_tiny_pos, min, max, zeros, NSA.Detectable, Covered.lift) and RC/Flags/MeanValue.lean (Scale.covered_Icc, the intervals of (a)). The library proves (b) again as exists_tiny_pos in Covered.lean, with the witness 1/v(G)^idx (HyperfiniteLengthCategories §3.6(e)). These are the collection's own legal extrema over images of a probe; HyperfiniteLengthCategoriesPartII §3.8(f) has them over testable fibres.

*Status:* T1 for (a), (c), (d); (b) cited.

### 1.4 The almost-everywhere filter of a residue integral

Let I be testable and μ an internal finite-support measure on I of G-moderate mass (HyperfiniteLengthCategoriesPartII §§4.10, 4.11(a)); 1_(¬q) is 1 where q fails and 0 elsewhere. The sets s containing {i : q(i)} for some legal predicate q with ∫ᴿ1_(¬q) dμ ≤ 0 form a filter (Mathlib `Filter`), the *G-a.e. filter* of μ.

- (a) If p holds a.e. and f : I → R_G is legal, then either res(mass μ) = 0 and ∫ᴿf dμ = 0, or res(mass μ) > 0 and ∫ᴿf dμ ≤ res(mass μ)·f(i) for some i with p(i).
- (b) For legal p: p holds a.e. if and only if ∫ᴿ1_(¬p) dμ ≤ 0, if and only if the hyperreal ∫1_(¬p) dμ is G-tiny. Almost every i lies in the support of μ. The filter is proper if and only if res(mass μ) > 0; so it is proper for every internal probability.
- (c) If f : I → ℝˢ is legal, f ≥ 0 and ∫f dμ is G-tiny, then f(i) is G-tiny for almost every i.
- (d) For legal f : I → R_G with f ≥ 0 a.e.: ∫ᴿf dμ = 0 if and only if f = 0 a.e. For legal f, g with f ≤ g a.e. and ∫ᴿg dμ ≤ ∫ᴿf dμ: f = g a.e.
- (e) For a scale g ≤ G with μ of g-moderate mass, every property that holds G-a.e. holds g-a.e.

Route (T1).
- *Filter:* q = true; supersets; 1_(¬(q∧q′)) ≤ 1_(¬q) + 1_(¬q′).
- (a) With p = true, the first alternative or the bound holds for f (HyperfiniteLengthCategoriesPartII §4.11(e) and the maximum on the testable type, §3.8(e) there). Otherwise let q witness p, f(u) and f(c) the maximum and the minimum of f, n = f(u) − f(c) + 1 and g = f − n·1_(¬q); ∫ᴿf ≤ ∫ᴿg as ∫ᴿ1_(¬q) ≤ 0; apply the bound to g at some i; if q(i) failed, g(i) < f(c) and res(mass)·f(c) ≤ ∫ᴿf ≤ ∫ᴿg ≤ res(mass)·g(i) < res(mass)·f(c), which is absurd; so q(i) holds and g(i) = f(i). Hence f ≤ g a.e. gives ∫ᴿf ≤ ∫ᴿg, by (a) for f − g.
- (b) ∫ᴿ1_(¬p) = res(∫1_(¬p) dμ) ≥ 0 (HyperfiniteLengthCategoriesPartII §4.11(d)); for the support take q = "in the support"; for properness, "false" holds a.e. if and only if ∫ᴿ1 dμ = res(mass μ) ≤ 0.
- (c) Markov: for a tiny ε > 0 put b = √(∫f + ε), tiny and positive with b² = ∫f + ε; b·1_(f > b) ≤ f gives b·∫1_(f>b) ≤ ∫f < b², so ∫1_(f>b) < b is tiny, and f ≤ b off the set {f > b}.
- (d) ∫ᴿ|f| = ∫ᴿf by a.e. monotonicity; an internal approximation h of f (HyperfiniteLengthCategoriesPartII §4.11(d)) has ∫|h| tiny; apply (c) to |h|. The second sentence is the first for g − f.
- (e) G-tiny implies g-tiny for g ≤ G (HyperfiniteLengthCategoriesPartII §1.2(d)), with (b).

*Needs:* HyperfiniteLengthCategories 3.8; HyperfiniteLengthCategoriesPartII 1.2; HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartII 2.7; HyperfiniteLengthCategoriesPartII 3.8; HyperfiniteLengthCategoriesPartII 4.10; HyperfiniteLengthCategoriesPartII 4.11; Mathlib `Filter`.

Locators: OAI26lib RC/Flags/AE.lean (Scale.ae, ae_interval, the Attains instance, ae_iff_legal, Scale.ae_supp, ae_neBot_iff, the NeBot instance for probabilities, ae_tiny_of_nonneg, reval_eq_zero_iff, ae_eq_of_reval_ge, ae_iff_tiny, ae_mono). These are the null sets of an internal weight at a scale, for the collection's legal predicates and residue integral. NonstandardExtensionsAndTransfer §5.11(f) states internal null sets at a convex subring of the hyperreals: (b) is the counterpart of its definition of a null set, (c) of its clause (2), (d) of its clauses (2) and (3), and (e) of its clause (4), each proved again in the collection's universe; (a) sharpens its clause (1).

*Status:* T1.

**Checks.**

- *The zero measure.* For μ = 0, res(mass μ) = 0, so (a) takes its first alternative, ∫ᴿf dμ = 0, and the filter is improper by (b): every property, "false" included, holds a.e.
- *A Dirac measure.* For μ the Dirac measure at i₀, ∫ᴿ1_(¬p) dμ = 1_(¬p)(i₀), so p holds a.e. if and only if p(i₀) holds, and (a) gives ∫ᴿf dμ = f(i₀) ≤ f(i₀).

### Examples

The points of the objects of an arena; the arena of views (3.9). Covered families: a testable nonempty internal type, constant over I; intervals [a_i, b_i] of R_g. The a.e. filter of the uniform probability on a nonempty testable type, which is proper.

### Dependencies

1.1 uses 0.17, HyperfiniteLengthCategories 3.8; HyperfiniteLengthCategories 4.9; HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartV 2.5; HyperfiniteLengthCategoriesPartV 3.11; HyperfiniteLengthCategoriesPartV 3.12. 1.2 uses 0.17, 1.1, HyperfiniteLengthCategories 3.8; HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartII 2.7. 1.3 uses HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategories 3.8; HyperfiniteLengthCategories 4.9; HyperfiniteLengthCategories 4.10; HyperfiniteLengthCategories 4.11; HyperfiniteLengthCategories 4.12; HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartII 2.7; HyperfiniteLengthCategoriesPartII 3.8; HyperfiniteLengthCategoriesPartII 3.9. 1.4 uses HyperfiniteLengthCategories 3.8; HyperfiniteLengthCategoriesPartII 1.2; HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartII 2.7; HyperfiniteLengthCategoriesPartII 3.8; HyperfiniteLengthCategoriesPartII 4.10; HyperfiniteLengthCategoriesPartII 4.11; and Mathlib `Filter`.

## Layer 2: The geometry of an arena

Throughout, X, Y, Z, W are points of one object V of an arena at g, a, b, t ∈ R_g and m = m(V). Pt(V) is a pair-law cone over R_g (1.1), so 2.5, 2.6 and 2.7(a)–(c), (e) are 0.18, 0.19 and 0.20 read in it; 2.7(d) and (f) use legality.

### 2.5 Identities and order

- (a) m ≥ 0; c(0) = 0; d, norm, d₁, owe and tail are ≥ 0; d, d₁ and π are symmetric; d(X, Y) = 0 if and only if X = Y, if and only if d₁(X, Y) = 0; π(X, 0) = π(0, X) = 0, tr 0 = 0, π(X, X) = norm(X)², d(X, Y)² = norm(X)² + norm(Y)² − 2π(X, Y).
- (b) + is commutative with neutral element 0; 0•X = 0, 1•X = X, a•0 = 0, a•(X + Y) = a•X + a•Y; shift(X, 0) = X, shift(0, a) = c(a), shift(shift(X, a), b) = shift(X, a + b), shift(X, a) + Y = shift(X + Y, a); seg(X, Y, t) = (1 − t)•X + t•Y for 0 ≤ t ≤ 1; seg(X, X, t) = X, seg(X, Y, 0) = X, seg(X, Y, 1) = Y, seg(X, Y, t) = seg(Y, X, 1 − t).
- (c) tr c(a) = a·m; π(X, c(a)) = π(c(a), X) = a·tr X; tr(X + Y) = tr X + tr Y; tr shift(X, a) = tr X + a·m; tr(a•X) = max(a, 0)·tr X; tr seg(X, Y, t) = (1 − t)tr X + t·tr Y for 0 ≤ t ≤ 1; tr(X ⊓ Y) + tr(X ⊔ Y) = tr X + tr Y; π(X, shift(Y, a)) = π(X, Y) + a·tr X; π(X, a•Y) = max(a, 0)π(X, Y).
- (d) shift(X, a) ≤ shift(Y, a) if and only if X ≤ Y; owe(X, Y, a) = 0 if and only if shift(X, a) ≤ Y, if and only if tail(X, Y, a) = 0; owe(X, X, a) = max(a, 0)·m; owe(X, Y, a) − owe(Y, X, −a) = tr X − tr Y + a·m; owe(shift(X, b), Y, a) = owe(X, Y, a + b); owe(X, shift(Y, b), a) = owe(X, Y, a − b); tail(X, Y, a)² + tail(Y, X, −a)² = d(shift(X, a), Y)².
- (e) X ≤ Y gives tr X ≤ tr Y, and X = Y if also tr Y ≤ tr X; X ≤ Y and a ≤ b give shift(X, a) ≤ shift(Y, b); X ≤ Y gives t•X ≤ t•Y; X ≤ Y and Z ≤ W give seg(X, Z, t) ≤ seg(Y, W, t). Box a and a ≤ b give box b; boxes a, b of X, Y give box a + b of X + Y, box max(t, 0)a of t•X, and box a of seg(X, Y, t) if both have box a; box a gives clip(X, a) = X and norm(X)² ≤ a²m; 0 and clip(X, a) have box a for a ≥ 0; X with box a and Y with box b give d(X, Y)² ≤ (a + b)·d₁(X, Y) and, if a + b + t ≤ 0, tail(X, Y, t) = 0.
- (f) If m = 0, V has exactly one point.

Route (T1). 0.18 for the pair-law cone Pt(V) (1.1).

*Needs:* 0.18; 1.1.

Locators: OAI26lib RC/Flags/Planes.lean (the declarations listed at 0.18). OAI26TSF Proposition 3.7 (p. 44), for flags with real lengths, states that such expressions are evaluated pointwise in the pair law.

*Status:* T1.

### 2.6 The metric, the four-point estimate and the CAT(0) inequality

- (a) d(shift(X, a), Y)² = d(X, Y)² + 2a(tr X − tr Y) + a²m; d(shift(X, a), shift(Y, a)) = d(X, Y); d(t•X, t•Y) = max(t, 0)d(X, Y); norm(t•X) = max(t, 0)norm X; norm(X + Y)² = norm(X)² + norm(Y)² + 2π(X, Y); π(X, Y) + π(X, Z) ≤ π(X, Y + Z); d(X + Z, Y + W)² ≤ d(X, Y)² + d(Z, W)² + 2(π(X, Z) + π(Y, W) − π(X, W) − π(Y, Z)).
- (b) *Four-point estimate:* |π(X, Z) + π(Y, W) − π(X, W) − π(Y, Z)| ≤ d(X, Y)·d(Z, W); equivalently d(X, W)² + d(Y, Z)² ≤ d(X, Z)² + d(Y, W)² + 2d(X, Y)d(Z, W).
- (c) d is a metric (triangle inequality); d(X + Z, Y + W) ≤ d(X, Y) + d(Z, W); d(X + Z, Y + Z) ≤ d(X, Y); |π(X, Z) − π(Y, Z)| ≤ d(X, Y)·norm Z; |π(X, Y)| ≤ norm X·norm Y; |tr X − tr Y| ≤ d(X, Y)·√m; |d(X, Z) − d(Y, Z)| ≤ d(X, Y); |d(X, Z) − d(Y, W)| ≤ d(X, Y) + d(Z, W); |norm X − norm Y| ≤ d(X, Y); d(X, Y) ≤ norm X + norm Y; norm(X + Y) ≤ norm X + norm Y.
- (d) For 0 ≤ t ≤ 1: (1 − t)π(X, Z) + tπ(Y, Z) ≤ π(seg(X, Y, t), Z); norm(seg(X, Y, t))² = (1 − t)norm(X)² + t·norm(Y)² − t(1 − t)d(X, Y)²; the CAT(0) inequality d(seg(X, Y, t), Z)² ≤ (1 − t)d(X, Z)² + t·d(Y, Z)² − t(1 − t)d(X, Y)²; d(seg(X, Y, t), seg(Z, W, t)) ≤ (1 − t)d(X, Z) + t·d(Y, W), so d(seg(X, Y, t), Z) ≤ (1 − t)d(X, Z) + t·d(Y, Z); d(seg(X, Y, t), seg(X, Y, s)) = |t − s|·d(X, Y) for 0 ≤ s ≤ 1, d(seg(X, Y, t), X) = t·d(X, Y), d(seg(X, Y, t), Y) = (1 − t)d(X, Y); d(seg(X, Y, t), seg(Z, W, t))² ≤ (1 − t)d(X, Z)² + t·d(Y, W)² − t(1 − t)(d(X, Y) − d(Z, W))².
- (e) *Sorting:* d(X ⊓ Y, Z ⊓ W)² + d(X ⊔ Y, Z ⊔ W)² ≤ d(X, Z)² + d(Y, W)²; d(X ⊔ Z, Y ⊔ Z), d(X ⊓ Z, Y ⊓ Z) and d(clip(X, a), clip(Y, a)) are ≤ d(X, Y).

Route (T1). 0.19 for the pair-law cone Pt(V) (1.1); with distances in R_g, the second form of (b) is Reshetnyak's inequality over an ordered field and the gap form of (d) its clause (iii), as 0.19 routes them.

*Needs:* 0.19; 1.1.

Locators: OAI26lib RC/Flags/Curvature.lean (the declarations listed at 0.19). The comparisons of 0.19 with CATZeroSpaces §§1.1, 1.3 and 2.1, ContinuousRankLatticesAndFiltrationsPartII §1.1, ContinuousRankLatticesAndFiltrationsPartIII (Conventions; §1.1), ContinuousRankLatticesAndFiltrationsPartIV §§2.1–2.3 and OAI26TSF Lemma 3.12 (p. 46) and §7.3.6 (p. 140) apply here, with distances in R_g.

*Status:* T1.

### 2.7 Hinge functionals; domination of distances

- (a) shift(X, a) ≤ Z and Y ≤ Z give owe(X, Y, a) ≤ tr Z − tr Y and tail(X, Y, a) ≤ d(Z, Y). owe(X + Z, Y + W, a + b) ≤ owe(X, Y, a) + owe(Z, W, b), and the same for tail; for t ≥ 0, owe(t•X, t•Y, ta) = t·owe(X, Y, a), the same for tail; for 0 ≤ t ≤ 1, owe(seg(X, Z, t), seg(Y, W, t), (1 − t)a + tb) ≤ (1 − t)owe(X, Y, a) + t·owe(Z, W, b), the same for tail; owe(X ⊓ Y, Z ⊓ W, a) + owe(X ⊔ Y, Z ⊔ W, a) ≤ owe(X, Z, a) + owe(Y, W, a), and the same for tail². Y ≤ Z gives owe(X, Z, a) ≤ owe(X, Y, a), likewise tail; X ≤ Z, W ≤ Y and a ≤ b give owe(X, Y, a) ≤ owe(Z, W, b), likewise tail. tail(shift(X, b), Y, a) = tail(X, Y, a + b); tail(shift(X, b), shift(Y, b), a) = tail(X, Y, a). owe(X, Z, a + b) ≤ owe(X, Y, a) + owe(Y, Z, b), likewise tail.
- (b) d₁ satisfies the triangle inequality; d₁(X ⊓ Y, Z ⊓ W) + d₁(X ⊔ Y, Z ⊔ W) ≤ d₁(X, Z) + d₁(Y, W); d₁(X + Z, Y + W) ≤ d₁(X, Y) + d₁(Z, W); d₁(seg(X, Z, t), seg(Y, W, t)) ≤ (1 − t)d₁(X, Y) + t·d₁(Z, W) for 0 ≤ t ≤ 1; d₁(clip(X, b), clip(Y, b)) ≤ d₁(X, Y).
- (c) tail(X, Y, 0) ≤ d(X, Y); owe(X, Y, 0) ≤ d₁(X, Y); owe(X, Y, a) ≤ tail(X, Y, a)·√m; d₁(X, Y) ≤ d(X, Y)·√m; |tr X − tr Y| ≤ d₁(X, Y); owe(X, Y, a) ≤ owe(Z, W, a) + owe(X, Z, 0) + owe(W, Y, 0) and |owe(X, Y, a) − owe(Z, W, a)| ≤ d₁(X, Z) + d₁(Y, W); the same for tail with d; for a ≤ 0, owe and tail of (X ⊔ Z, Y ⊔ Z), (X ⊓ Z, Y ⊓ Z) and (clip(X, b), clip(Y, b)) at a are at most those of (X, Y).
- (d) *Mean value in R_g.* Let a ≤ b and f : R_g → R_g be legal. If for every x with a < x ≤ b and every δ > 0 some y with a ≤ y < x has f(x) ≤ f(y) + δ(x − y), then f(b) ≤ f(a). If, for some κ ∈ R_g, f(y) ≤ f(x) + κ(y − x)² whenever a ≤ x ≤ y ≤ b, then f(b) ≤ f(a).
- (e) tail(X, Y, a)² + 2(b − a)owe(X, Y, a) ≤ tail(X, Y, b)² ≤ tail(X, Y, a)² + 2(b − a)owe(X, Y, a) + (b − a)²m.
- (f) Let Z, W be points of an object U of a second arena at g. If a ≤ b and owe(X, Y, t) ≤ owe(Z, W, t) for a ≤ t ≤ b, then tail(X, Y, b)² − tail(X, Y, a)² ≤ tail(Z, W, b)² − tail(Z, W, a)². If owe(X, Y, t) ≤ owe(Z, W, t) for all t ≤ b, then tail(X, Y, b) ≤ tail(Z, W, b). If owe(X, Y, t) ≤ owe(Z, W, t) and owe(Y, X, t) ≤ owe(W, Z, t) for all t ≤ 0, then d(X, Y) ≤ d(Z, W).

Route (T1).
- (a)–(c), (e): 0.20 for the pair-law cone Pt(V) (1.1).
- (d) If f(b) > f(a), let δ = (f(b) − f(a))/(4(b − a)) and v(x) = f(x) − 2δx; v is legal and attains its maximum on [a, b] at some x (HyperfiniteLengthCategoriesPartII §3.9(c)), and v(a) < v(b) ≤ v(x) gives x > a; the y of the hypothesis has v(x) ≤ v(y) − δ(x − y) < v(y), which is absurd. The second form from the first with y = max(a, x − δ/(|κ| + 1)): then 0 < x − y ≤ δ/(|κ| + 1), so κ(x − y)² ≤ δ(x − y).
- (f) F(t) = tail(X, Y, t)² − tail(Z, W, t)² is legal and, by (e) for both pairs and the hypothesis at x, F(y) ≤ F(x) + m(y − x)² for a ≤ x ≤ y ≤ b; apply (d). Then, with boxes r, s ≥ 0 of X, Y (1.2(a)) and a = min(b, −r − s), tail(X, Y, a) = 0 (2.5(e)), which gives the second sentence. The last: tail(X, Y, 0)² + tail(Y, X, 0)² = d(X, Y)² (2.5(d)), and the same for (Z, W).

*Needs:* 0.20; 1.1; 1.2; 2.5; HyperfiniteLengthCategoriesPartII 3.9.

Locators: OAI26lib RC/Flags/Hinge.lean (the declarations listed at 0.20) and RC/Flags/MeanValue.lean (Scale.mean_value, Scale.mean_value_sq for (d); Pt.tail_sq_lower, tail_sq_upper for (e); Pt.tail_change_le, tail_le_of_owe_le, d_le_of_owe_le for (f)). (f) is the statement, for the joint laws of two arenas, of the comparison of stop-loss transforms on a window and a half-line for real measures of masses m(V) and m(U) at the thresholds −t, which StochasticOrders Layer 4 (its section on stop-loss comparison on a half-line or a window) states. It is not an instance: a joint law of an arena has values in R_g and no measure behind it, so thresholds cannot be integrated; by (e), t ↦ tail(X, Y, t)² has derivative 2·owe(X, Y, t) with remainder at most (b − a)²m, the differential form of the identity in that section's route, and (d) takes the place of the integration. StochasticOrders §4.1 has the stop-loss form for probability laws with all thresholds. (d) is, for legal functions on R_g, a monotonicity criterion of the kind RealFunctionsDerivativesAndVariation §2.2 states for continuous real functions (a sign condition on a one-sided Dini derivative); it does not apply to R_g, and maxima of legal functions on intervals replace continuity. OAI26TSF Lemma 3.13 (p. 46) states that sorting contracts d₁ for flags.

*Status:* T1.

**Checks.**

- *Legality is needed in (d).* Let K be an ordered field with an element b greater than every natural number, and f : K → K the indicator of the elements not bounded by a natural number. On [0, b], every x > 0 has y = x/2 with f(x) ≤ f(y) + δ(x − y) for every δ > 0 (f(y) = f(x) when x is unbounded, and f(x) = 0 otherwise), yet f(b) = 1 > 0 = f(0). So the criterion fails for arbitrary functions on a non-archimedean field; its route uses that v attains its maximum on [a, b], which HyperfiniteLengthCategoriesPartII §3.9(c) gives for legal functions on R_g.
- *The criterion and its sign.* f(x) = −x satisfies the hypothesis of the first form on [0, 1] (−x ≤ −y + δ(x − y) for y < x) and f(1) = −1 ≤ 0 = f(0); the identity fails it for δ < 1, as it must, since 1 > 0.
- *(f) in one arena.* Taking U = V, Z = X and W = Y, the hypotheses of (f) hold with equality and the conclusions are equalities.

### Examples

Every object of an arena; the charts of the views of a length category (3.9), where the fine view of an object V has weight dim V (3.9(d)).

### Dependencies

2.5 uses 0.18 and 1.1. 2.6 uses 0.19 and 1.1. 2.7 uses 0.20, 1.1, 1.2, 2.5 and HyperfiniteLengthCategoriesPartII 3.9.

## Layer 3: The arena of views

Let G, g be scales, C a length category at G, V a chart of C at g (HyperfiniteLengthCategoriesPartIV §4.12; a chart carries g ≤ G) and F a frame of its carrier with atoms i and masses mass(i) (HyperfiniteLengthCategoriesPartIV §3.8).

### 3.8 Receipts; displays; joint laws of two chart points

- (a) A *receipt* of (V, F) is an internal finite-support measure μ on the atoms with g-moderate mass such that read(Σ_i res_G(f(i))·mass(i)) = ∫ᴿ_g res_g∘f dμ for every legal f : atoms → ℝˢ with g-moderate values, ∫ᴿ_g being the residue integral at g. Every (V, F) has a receipt.
- (b) A point p of V is *displayed* on F by f : atoms → R_g if p = ⟨X⟩ for a flag X on the carrier fitting g with a code x on F (HyperfiniteLengthCategoriesPartIV §3.8(c)) whose values are g-moderate and f = res_g∘x. Then f is legal; constant(a) is displayed by a; if p, q are displayed by f, k, then p + q, p ⊓ q, p ⊔ q and a•p are displayed by f + k, min(f, k), max(f, k) and max(a, 0)·f; for a receipt μ, pairing(p, q) = ∫ᴿ_g f·k dμ, and p ≤ q if and only if f ≤ k for g-a.e. atom of μ (1.4).
- (c) For a receipt μ and displays f, k of p, q: representing a point by u when it is displayed by i ↦ u(f(i), k(i)), the integral of u being ∫ᴿ_g u(f, k) dμ for legal u(f, k), and AE t meaning t(f(i), k(i)) for g-a.e. atom, is a joint law of (weight, constant, pairing, p, q) (1.1).
- (d) Any two points of V are displayed on one frame; hence any two points of V have a joint law.

Route (T1).
- (a) Choose an internal w ≥ 0 with w(i) =ₐ_v(G) val rel(mass(i)) (HyperfiniteLengthCategoriesPartII §2.7(b)) and let μ be the density w of the counting measure on all atoms (HyperfiniteLengthCategoriesPartII §4.10). For f as stated, ∫f dμ = Σ_i w(i)f(i) =ₐ_v(G) val rel(Σ_i res_G(f(i))mass(i)), since rel is linear and products and sums of moderate approximations approximate (HyperfiniteLengthCategoriesPartII §§1.1, 4.12(b)). With f = 1 and Σ mass = dim V (HyperfiniteLengthCategoriesPartIV §3.8(a)), the mass is within a G-tiny, hence g-tiny (g ≤ G), amount of the g-moderate rel(dim V); then res_g of both sides agree (HyperfiniteLengthCategoriesPartII §4.11(d)).
- (b) Codes of constants, sums, minima, maxima and scalings (HyperfiniteLengthCategoriesPartIV §3.8(d)) with the laws of res_g and HyperfiniteLengthCategoriesPartIV §4.13(a); pairing(⟨X⟩, ⟨Y⟩) = read(pair(X, Y)) and pair(X, Y) = Σ_i res(x_i)res(y_i)mass(i) (HyperfiniteLengthCategoriesPartIV §3.10(d)) into (a); order: ⟨X⟩ ≤ ⟨Y⟩ if and only if read(over(X, Y)) = 0 (HyperfiniteLengthCategoriesPartIV §§4.12(c), 4.13), with over(X, Y) = Σ_i max(res x_i − res y_i, 0)mass(i), (a), and 1.4(d) for max(f − k, 0) ≥ 0.
- (c) The axioms (i)–(iii) of 0.17 from (b), HyperfiniteLengthCategoriesPartII §4.11(e) (linearity), 1.4(a) (monotonicity) and 1.4(d) (strictness).
- (d) A common g-moderate box b ≥ 0 of representatives (HyperfiniteLengthCategoriesPartIV §4.12(a)), grains inside [−b, b] carrying them (HyperfiniteLengthCategoriesPartIV §1.4(d)), and their joint frame with codes in those grains (HyperfiniteLengthCategoriesPartIV §3.9(a)).

*Needs:* 1.1; 1.4; HyperfiniteLengthCategoriesPartII 1.1; HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartII 2.7; HyperfiniteLengthCategoriesPartII 4.10; HyperfiniteLengthCategoriesPartII 4.11; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartIV 1.4; HyperfiniteLengthCategoriesPartIV 3.8; HyperfiniteLengthCategoriesPartIV 3.9; HyperfiniteLengthCategoriesPartIV 3.10; HyperfiniteLengthCategoriesPartIV 4.12; HyperfiniteLengthCategoriesPartIV 4.13.

Locators: OAI26lib RC/Flags/Receipt.lean (HX.Chart.Receipt with its field total, the Nonempty instance, Displays, Displays.legal, constant, add, inf, sup, smul, pairing, le, joint, displays_pair, jointPoint). This is the collection's own realisation of the pair law of two flags at a coarser scale by an internal measure on the atoms of their joint frame.

*Status:* T1.

**Checks.**

- *The receipt reads the dimension.* For f = 1, (a) reads read(Σ_i mass(i)) = read(dim V) = ∫ᴿ_g 1 dμ = res_g(mass μ), so the receipt's residue mass is the weight read(dim carrier) of 3.9.

### 3.9 The arena of views

**Headline.** For every length category C at G and every scale g, the *views* of C at g form an arena at g: its objects are the charts of C at g; the points of a chart are its points (HyperfiniteLengthCategoriesPartIV §4.13); the weight is read(dim carrier), and the constants constant(a) and the pairing are those of HyperfiniteLengthCategoriesPartIV §4.13(a)–(b); charts carry the law of (carrier, unit) and points that of (flag, point). *Projection:* for a flag X on the carrier fitting g, project(X) = ⟨X⟩.

- (a) Projection is legal and onto. Over a testable index, a legal family of points is the projection of a legal family of fitting flags, and of one with box r_i if the points have box res_g(r_i) (the charts and r legal, r_i ≥ 0 g-moderate). If C has wealth (HyperfiniteLengthCategoriesPartV §3.14), a rich family of points is the projection of a rich family of flags, and rich flags over petit charts project to rich points; without wealth, rich points are petit.
- (b) m(V) = read(dim carrier); project(X) ≤ project(Y) if and only if over(X, Y) is chart-tiny, and project(X) = project(Y) if and only if d₁(X, Y) is chart-tiny; X ≤ Y gives project(X) ≤ project(Y); π(project X, project Y) = read(pair(X, Y)); tr project(X) = read(tr X); owe(project X, project Y, 0) = read(over(X, Y)); d₁(project X, project Y) = read(d₁(X, Y)).
- (c) For g-moderate a, b (with b ≥ 0 for clip and for the last clause): project(const_a) = c(res_g a) and project(0) = 0; projection commutes with ⊓, ⊔ and +, and takes scale(·, a) to res_g(a)•, shift(·, a) to shift(·, res_g a), seg(·, ·, a) to seg(·, ·, res_g a) and clip(·, b) to clip(·, res_g b); box b of X gives box res_g(b) of project(X); a point with box res_g(b) is project(X) for some X with box b.
- (d) For an object V of C: the *fine view* (V, unit 1, scale G) has read(a) = a and weight dim V; for g ≤ G and dim V > 0 the *probability view* (V, unit dim V, scale g) has weight 1; both are legal in V.

Route (T1 from the sections it takes).
- *The arena.* (J) is 3.8(d); legality, (A), (S) and (O) are HyperfiniteLengthCategoriesPartIV §4.13(a), (b), (d); (B) is HyperfiniteLengthCategoriesPartIV §4.13(c); (R) is HyperfiniteLengthCategoriesPartV §4.17.
- (a) HyperfiniteLengthCategoriesPartIV §4.13 and HyperfiniteLengthCategoriesPartV §4.17; boxes by clipping representatives (HyperfiniteLengthCategoriesPartIV §1.4(d)).
- (b) HyperfiniteLengthCategoriesPartIV §§4.12(c), 4.13; tr = π(·, c(1)) with project(const_1) = c(1) and pair(X, const_1) = tr X; owe at 0 is tr(⊔) − tr, and over(X, Y) = tr(X ⊔ Y) − tr Y (HyperfiniteLengthCategoriesPartIV §2.7(a)), read being additive on chart-small values.
- (c) HyperfiniteLengthCategoriesPartIV §4.13(a), with shift = + const and seg, clip unfolded.
- (d) rel(x) = x/u, so read(a) = a at unit 1 and scale G, and dim V/dim V = 1.

*Needs:* 1.1; 1.2; 2.5; 3.8; HyperfiniteLengthCategoriesPartIV 1.4; HyperfiniteLengthCategoriesPartIV 2.7; HyperfiniteLengthCategoriesPartIV 4.12; HyperfiniteLengthCategoriesPartIV 4.13; HyperfiniteLengthCategoriesPartV 3.14; HyperfiniteLengthCategoriesPartV 4.17.

Locators: OAI26lib RC/Flags/View.lean (HX.views, View, Arena.Obj.project, exists_project, projects, rich_projects, petit_of_not, mass_eq, project_le, project_eq, project_mono, pair_project, project_const, project_zero, tr_project, project_inf, project_sup, project_add, project_scale, project_shift, project_seg, project_clip, box_project, owe_zero_project, d₁_project, exists_project_box, projects_box, HX.Obj.fine, read_fine, mass_fine, HX.Obj.prob, mass_prob). OAI26TSF §7.3.6 (p. 141) rescales distances, takes standard parts on a component of finite distances, identifies points at distance zero and completes; the library takes residues at a coarser scale of distances relative to a unit, identifies points at chart-tiny d₁, and does not complete.

*Status:* T1 for (J) (3.8) and for (a)–(d) from the cited sections, taken at their statuses: HyperfiniteLengthCategoriesPartIV §4.13, its opening and (a), (b), (d) (lifting of legal families, (A), (S), (O), legality), T1 there; HyperfiniteLengthCategoriesPartIV §4.13(c) (the bound (B)), T2 there; HyperfiniteLengthCategoriesPartV §4.17(a)–(b) ((R) and the rich statements of (a)), T2 there.

**Checks.**

- *A carrier of dimension 0.* If dim carrier = 0, the chart has weight read(0) = 0 and exactly one point, by 2.5(f); indeed every flag on it has d₁ = 0 to every other.
- *The fine view reads exactly.* At the fine view, chart-tiny means G-tiny, and an element of R_G with G-tiny value is 0 (HyperfiniteLengthCategoriesPartII §2.6(a)); so project(X) = project(Y) if and only if d₁(X, Y) = 0, and π(project X, project Y) = pair(X, Y).

### 3.10 Volume views; fine and unit points of a flag

For an object V of C, the *volume unit* is max(dim V, res_G(1/v(G))) > 0: it is at least dim V and equals dim V when dim V ≥ res_G(1/v(G)). For g ≤ G the *volume view* is the chart (V, volume unit, g), of weight 1 when the volume unit is dim V. The *unit view* is the volume view at g = G: read(x) = x/(volume unit), and its weight dim V/(volume unit) is ≤ 1. For flags X, Y on V: the *fine point* of X is its projection to the fine view, the *unit point* its projection to the unit view; d(X, Y), owe(X, Y, a), tail(X, Y, a) and norm X are those of the fine points; nd, nd₁, npair, nowe, ntail, nnorm and ntr are those of the unit points. All are legal.

- (a) Fine and unit points are monotone, send 0 to 0 and const_a to c(res a), and commute with ⊓, ⊔, +, scale, shift, seg and clip (G-moderate a; b ≥ 0) and with boxes, as in 3.9(c).
- (b) tr(fine X) = tr X, π(fine X, fine Y) = pair(X, Y), d₁(fine X, fine Y) = d₁(X, Y); d(X, Y)² = pair(X, X) + pair(Y, Y) − 2pair(X, Y); owe(X, Y, 0) = over(X, Y); owe(X, Y, res a) = over(shift(X, a), Y) for G-moderate a; tail(X, Y, a) = d(shift(X, val a) ⊔ Y, Y) for a ∈ R_G; d(X, 0) = norm X.
- (c) With u the volume unit: ntr X = tr X/u, npair = pair/u, nd₁ = d₁/u, nd² = d²/u, nowe(X, Y, 0) = over(X, Y)/u, nowe = owe/u, ntail² = tail²/u, nnorm² = norm²/u.

Route (T1). 3.9(b)–(c) with read(a) = a, respectively read(a) = a/u; d² by 2.5(a); nd² from the pairings. The volume unit is positive because 1/v(G) is G-moderate and not G-tiny (v(G) ≥ 2, HyperfiniteLengthCategoriesPartII §1.2(b)).

*Needs:* 1.2; 2.5; 3.9; HyperfiniteLengthCategoriesPartII 1.2; HyperfiniteLengthCategoriesPartII 2.6.

Locators: OAI26lib RC/Flags/VolView.lean (HX.Obj.volumeUnit, volumeUnit_pos, dim_le_volumeUnit, volumeUnit_eq, volView, mass_volView) and RC/SQ/RawPts.lean (unitView, read_unitView, mass_unitView, mass_unitView_le; Flag.finePt, d, owe, tail, norm with their legality, finePt_zero, finePt_const, finePt_inf, finePt_sup, finePt_add, finePt_scale, finePt_shift, finePt_seg, finePt_clip, finePt_mono, box.finePt, unitPt and the same list, tr_finePt, pair_finePt, d₁_finePt, d_sq_pair, owe_zero, owe_eq, owe_eq_val, tail_eq_val, d_zero, ntr_eq, npair_eq, nd₁_eq, nd_sq, nowe_zero, nowe_eq, ntail_sq, nd_zero, nnorm_sq). These are the collection's own L², L¹ and hinge functionals of flags (HyperfiniteLengthCategoriesPartIV §1.2), at scale G and normalised.

*Status:* T1.

**Checks.**

- *A large object.* If dim V ≥ res_G(1/v(G)), the volume unit is dim V, the unit view has weight 1, and nd² = d²/dim V, the squared distance per unit of dimension.
- *An object of dimension 0.* Then the volume unit is res_G(1/v(G)) > 0, the unit view has weight 0, and nd = nd₁ = 0 by 2.5(f): there is no division by 0.

### Examples

The fine view and the probability view of an object; the volume and unit views. The constant flags const_a, whose fine points are the constants c(res a).

### Dependencies

3.8 uses 1.1, 1.4, HyperfiniteLengthCategoriesPartII 1.1; HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartII 2.7; HyperfiniteLengthCategoriesPartII 4.10; HyperfiniteLengthCategoriesPartII 4.11; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartIV 1.4; HyperfiniteLengthCategoriesPartIV 3.8; HyperfiniteLengthCategoriesPartIV 3.9; HyperfiniteLengthCategoriesPartIV 3.10; HyperfiniteLengthCategoriesPartIV 4.12; HyperfiniteLengthCategoriesPartIV 4.13. 3.9 uses 1.1, 1.2, 2.5, 3.8, HyperfiniteLengthCategoriesPartIV 1.4; HyperfiniteLengthCategoriesPartIV 2.7; HyperfiniteLengthCategoriesPartIV 4.12; HyperfiniteLengthCategoriesPartIV 4.13; HyperfiniteLengthCategoriesPartV 3.14; HyperfiniteLengthCategoriesPartV 4.17. 3.10 uses 1.2, 2.5, 3.9, HyperfiniteLengthCategoriesPartII 1.2; HyperfiniteLengthCategoriesPartII 2.6.

## Layer 4: The geometry of flags

Throughout, V is an object of a length category C at G, flags are flags on V (HyperfiniteLengthCategoriesPartIV §1.2), and d, owe, tail and norm of flags are those of 3.10.

### 4.11 Hyperproducts of flags

Let I be G-small and A a legal family of objects over I. For a legal family of grains s_i, the *gathered grain* is the internal union of the s_i with 0 adjoined: a grain containing every s_i. Every legal family of flags x_i on A_i lies on one common grain. For a legal family x of flags, pi(x) is the flag on Π_i A_i with cuts Π_i (x_i)_t; it is legal in all its arguments, lies on s if every x_i does, and is within [a, b] if every x_i is.

- (a) over(pi x, pi y) = Σ_i over(x_i, y_i); if h and f are legal and h(Π_i u_i) = Σ_i f_i(u_i) for every legal family u, then lift(pi x, h) = Σ_i lift(x_i, f_i); tr(pi x) = Σ_i tr x_i; moment(pi x, Π_i u_i) = Σ_i moment(x_i, u_i) for legal u; pair(pi x, pi y) = Σ_i pair(x_i, y_i).
- (b) d(pi x, pi y)² = Σ_i d(x_i, y_i)²; pi(const_a) = const_a and pi(0) = 0; shift(pi x, a) = pi(shift(x_i, a)); pi x ⊔ pi y = pi(x_i ⊔ y_i); tail(pi x, pi y, r)² = Σ_i tail(x_i, y_i, r)². The product additivity of quadGap and excess is stated in 4.13(c)–(d).

Here Σ_i is the residue sum over I (HyperfiniteLengthCategoriesPartII §4.12(b)).

Route (T1).
- *Grain:* its internal cardinality is at most the internal sum of the cardinalities, which is G-moderate (transfer, HyperfiniteLengthCategories §2.5, of Mathlib `Finset.card_biUnion_le`); legal grains of a legal family (HyperfiniteLengthCategoriesPartIV §1.2(b)).
- (a) Levelwise: Π of ⊤ and ⊥ is ⊤ and ⊥, and dim and D of products are sums (HyperfiniteLengthCategoriesPartIII §§4.15(d), 4.17(c)); integrals and residue sums commute (HyperfiniteLengthCategoriesPartIV §2.5(d)); moments with Π(u ⊓ w) = Πu ⊓ Πw.
- (b) 3.10(b) with (a); tail through 3.10(b) and the cut formulas, Π(u ⊔ w) = Πu ⊔ Πw (HyperfiniteLengthCategoriesPartIII §4.16(d)).

*Needs:* 3.10; HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartIII 4.15; HyperfiniteLengthCategoriesPartIII 4.16; HyperfiniteLengthCategoriesPartIII 4.17; HyperfiniteLengthCategoriesPartIV 1.1; HyperfiniteLengthCategoriesPartIV 1.2; HyperfiniteLengthCategoriesPartIV 2.5; HyperfiniteLengthCategoriesPartIV 2.6; HyperfiniteLengthCategoriesPartIV 2.7; HyperfiniteLengthCategoriesPartIV 3.10; Mathlib `Finset.card_biUnion_le`.

Locators: OAI26lib RC/Flags/Pi.lean (NSA.Grain.mem_gatherPoints, gatherLight, gather, subset_gather; HX.Obj.Flag.shared, grained_pi, pi, cut_pi, on_pi, within_pi, over_pi, lift_pi, tr_pi, moment_pi, pair_pi) and XTR/Grade/Pack.lean (d_sq_pi, pi_const, pi_zero, shift_pi, sup_pi, tail_sq_pi). This is the collection's own additivity over hyperfinite products, which rests on HyperfiniteLengthCategoriesPartIII §4.17.

*Status:* T1.

**Checks.**

- *A one-element index.* For I = {i₀} the residue sums are single terms, so (a)–(b) read tr(pi x) = tr x_(i₀), pair(pi x, pi y) = pair(x_(i₀), y_(i₀)) and d(pi x, pi y) = d(x_(i₀), y_(i₀)).
- *An empty index.* For I empty, Π_i A_i has dimension 0, the empty residue sum (HyperfiniteLengthCategoriesPartIII §4.17(d)), so every flag on it has trace 0 and any two are at distance 0, as the empty sums in (a)–(b) give.

### 4.12 Integral flags

For a, b ∈ ℤˢ, ZSeg(a, b) is the internal finite type of the hyperintegers in [a, b], of internal cardinality max(b + 1 − a, 0), G-small for G-moderate a, b; for a ≤ b its grain is the set of these hyperintegers. A flag X is *integral* if X_(⌈t⌉) = X_t for all t (⌈·⌉ the hyperinteger ceiling); it is *on [a, b] (integers)* if it is integral and within [a, b]. A family f : ℤˢ → Sub V is a *step family on [a, b]* if it is antitone, f(a) = ⊤ and f(z) = ⊥ for z > b.

- (a) A step family has f(z) = ⊤ for z ≤ a. For legal f and a ≤ b moderate, t ↦ f(⌈t⌉) is the cut map of a flag on the grain of ZSeg(a, b), with cut f(z) at integers z, on [a, b]; conversely the integer cuts of a flag on [a, b] form a step family, the flag lies on that grain and is on every [c, d] ⊇ [a, b]; integral flags with equal integer cuts are equal.
- (b) const_a is on [a, a] and 0 on [0, 0]; sums of integral flags are integral, and X on [a, b], Y on [c, d] give X + Y on [a + c, b + d]; for X on [a, b] with ZSeg(a, b) small, a ≤ b, any flag Y and z ∈ ℤˢ: (X + Y)_z = ⋁_(i∈ZSeg(a,b)) X_i ⊓ Y_(z−i).
- (c) The *floor* of X is rescore(X, ⌊·⌋): its cut at t is X_(⌈t⌉); it is integral, and on [a, b] if X is within [a, b]; in a frame, ⌊x_i⌋ is a code of it.
- (d) For codes x, y of X, Y on one frame: d(X, Y)² = Σ_i (res x_i − res y_i)²mass(i); if |x_i − y_i| ≤ b (b moderate) for all i, then d(X, Y)² ≤ res(b)²·dim V; d(floor X, X)² ≤ dim V.

Route (T1).
- (a) Transfer for ZSeg (HyperfiniteLengthCategories §2.5); grained: by the cases ⌈t⌉ ≤ a, a < ⌈t⌉ ≤ b, ⌈t⌉ > b (HyperfiniteLengthCategoriesPartIV §1.2).
- (b) HyperfiniteLengthCategoriesPartIV §1.4(d): (X + Y)_t ≤ c if and only if X_u ⊓ Y_v ≤ c whenever t ≤ u + v. Integrality: for t ≤ u + v, X_u ⊓ Y_v = X_(⌈u⌉) ⊓ Y_(⌈v⌉) ≤ (X + Y)_(⌈t⌉), as ⌈t⌉ ≤ ⌈u⌉ + ⌈v⌉. The join: for z ≤ u + v, X_u = ⊥ if u > b, and otherwise the term at i = max(a, ⌈u⌉) dominates X_u ⊓ Y_v (X_i is X_u or ⊤, and z − i ≤ v); each term is below (X + Y)_z.
- (c) HyperfiniteLengthCategoriesPartIV §1.4(c): t ≤ ⌊u⌋ if and only if ⌈t⌉ ≤ u.
- (d) 3.10(b) with HyperfiniteLengthCategoriesPartIV §3.10(d); the termwise bound and Σ mass = dim V; |⌊x⌋ − x| ≤ 1 for a code x of X (HyperfiniteLengthCategoriesPartIV §3.9(b)).

*Needs:* 3.10; HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategories 3.6; HyperfiniteLengthCategories 3.7; HyperfiniteLengthCategoriesPartIV 1.1; HyperfiniteLengthCategoriesPartIV 1.2; HyperfiniteLengthCategoriesPartIV 1.4; HyperfiniteLengthCategoriesPartIV 3.8; HyperfiniteLengthCategoriesPartIV 3.9; HyperfiniteLengthCategoriesPartIV 3.10.

Locators: OAI26lib XTR/Whole.lean (NSA.hceil_le, le_hceil, hceil_coe, ZSeg, ZSeg.val, mk, lo, hi, card, small, grain, mem_grain; HX.Obj.Flag.Integral, ZOn, StepCuts, StepCuts.below, grained, flag, cut, cut_int, zOn, ZOn.steps, ZOn.on, ZOn.mono, Integral.ext, zOn_const, zOn_zero, Integral.add, ZOn.add, ZOn.add_cut, zfloor, cut_zfloor, integral_zfloor, zOn_zfloor) and XTR/Metric.lean (Frame.Code.d_sq, Frame.Code.zfloor, val_zfloor, d_sq_bound, Flag.zfloor_bound). These are the collection's own.

*Status:* T1.

**Checks.**

- *The cardinality formula at the ends.* ZSeg(a, a) has internal cardinality 1 and ZSeg(a, a − 1) has 0, as max(b + 1 − a, 0) gives; with the formula b − a, the singleton would have cardinality 0.
- *The floor at a constant.* For a G-moderate non-integer a, the floor of const_a is const_(⌊a⌋), at distance (res a − res ⌊a⌋)·√(dim V) ≤ √(dim V) from const_a by (d).

### 4.13 Midpoints, quadrilateral gaps, rectangles, tapes

- (a) d on flags is a pseudometric (d ≥ 0, symmetric, d(X, X) = 0, triangle inequality) with the four-point estimate pair(X, Z) + pair(Y, W) − pair(X, W) − pair(Y, Z) ≤ d(X, Y)·d(Z, W) (2.6(b)). It is not a metric: d(X, Y) = 0 if and only if d₁(X, Y) = 0 (2.5(a), 3.10(b)), as for const_0 and const_ε (ε > 0 G-tiny, dim V > 0). d(X + Z, Y + W) ≤ d(X, Y) + d(Z, W); d(scale(X, a), scale(Y, a)) = max(res a, 0)·d(X, Y); d(shift(X, a), shift(Y, a)) = d(X, Y).
- (b) mid(X, Y) = scale(X + Y, 1/2), legal and symmetric; its fine point is seg(fine X, fine Y, 1/2); d(mid(X, Y), Z)² ≤ (d(X, Z)² + d(Y, Z)²)/2 − d(X, Y)²/4; d(mid(X, Y), mid(Z, W))² ≤ (d(X, Z)² + d(Y, W)²)/2; (pair(X, Z) + pair(Y, Z))/2 ≤ pair(mid(X, Y), Z).
- (c) quadGap(X, Y, Z, W) = d(X, Y)² + d(Y, Z)² + d(Z, W)² + d(W, X)² − d(X, Z)² − d(Y, W)²; d(mid(X, Z), mid(Y, W))² ≤ quadGap(X, Y, Z, W)/4, so quadGap ≥ 0. For legal flag families on a legal family of objects over a G-small type, quadGap of their products is the residue sum of their quadGaps (4.11).
- (d) excess(X, Y, r) = tail(X, Y, −r)² + tail(Y, X, −r)² for r ∈ R_G (legal). For legal flag families on a legal family of objects over a G-small type, excess of their products is the residue sum of their excesses (4.11). For internal finite subsets a, b, c, e of a hyperfinite U, Rect(a, b, c, e) holds if every u has (u ∈ a ⟺ u ∈ b and u ∈ c ⟺ u ∈ e) or (u ∈ a ⟺ u ∈ e and u ∈ c ⟺ u ∈ b); with ā the complement, Rect(a, b, ā, b̄), and the complement is an involution. For a nonempty hyperfinite I, objects W_i, a scale T, m ∈ R_G and flags X(a, i) on W_i for internal subsets a of U: X is *flat at T against m* if, for every rectangle (a, b, c, e), the value of avg_i quadGap(X(a, i), X(b, i), X(c, i), X(e, i))/m is T-tiny.
- (e) *Bits* are ★(Bool); *packets* on U are internal maps U → bits, *tapes* internal maps R → packets, *lanes* internal maps [n] → packets × bits, and *menus* internal finite sets of internal permutations of packets; for an internal permutation g of U, sew(g) moves the bit at u to g(u); align(g) and relay(g) apply a permutation of packets to every letter of a tape, respectively to every packet of a lane, keeping the extra bit; g *preserves* s if two packets agree on s if and only if their images do, and is *pure* on s if it preserves s and fixes either all coordinates in s or all outside s; himage is the image of a subset; these types are nonempty.

Route (T1).
- (a), (b) 2.6 for the fine points (3.10), with scale(X, 1/2) + scale(Y, 1/2) = scale(X + Y, 1/2) and res(1/2) = 1/2; the last clause of (b) from (S) (1.1).
- (c) The CN inequalities of (b), for mid(Y, W) at mid(X, Z) and for mid(X, Z) at W and at Y, combined: this is clause (i) of the CATZeroSpaces section on metrics with values in an ordered field, applied to the pseudometric d on flags with the CN points mid(X, Z) and mid(Y, W). The product identities in (c)–(d) follow by expanding the definitions and using 4.11(b) for d² and tail².
- (d) Transfer (HyperfiniteLengthCategories §2.5) for complements; the second sentence as in (c).

*Needs:* 1.1; 2.6; 3.10; 4.11; HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategories 3.6; HyperfiniteLengthCategoriesPartII 4.10; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartII 5.14; CATZeroSpaces Layer 1 (its section on metrics with values in an ordered field).

Locators: OAI26lib XTR/Metric.lean (Flag.d_triangle, d_nonneg, d_comm, d_self, pair_diff_cs, d_add, d_scale, d_shift, mid, mid_comm, finePt_mid, d_mid_sq, d_mid_diag_sq, mid_pair, quadGap, d_mid_quad, quadGap_nonneg), XTR/Cube.lean (Flag.excess, XTR.Rect, mem_oppSet, oppSet_oppSet, rect_oppSet, XTR.Flat), XTR/Tape.lean (Bit, Packet, Tape, Lane, Menu, sew, align, relay, Preserves, Pure, himage, oppSet and the three Nonempty instances) and XTR/Grade/Pack.lean (excess_pi, quadGap_pi). (b)–(c) are 2.6 for flags; CATZeroSpaces §1.1 is the real counterpart of the CN inequality. The rest are the collection's own definitions.

*Status:* T1.

**Checks.** Let dim V = 2 and let ℓ₁, ℓ₂, ℓ₃ be subobjects of dimension 1 whose pairwise meets are ⊥ and pairwise joins ⊤, as three lines in a plane; 1_ℓ is the indicator flag of HyperfiniteLengthCategoriesPartIV §1.3(c), with pair(1_A, X) = moment(X, A) and moment(1_B, A) = dim(A ⊓ B) (4.16(d)).

- *(S) and the CN inequality can be strict.* X = 1_ℓ₁ and Y = 1_ℓ₂ have X + Y = const_1, since ℓ₁ ⊔ ℓ₂ = ⊤ and ℓ₁ ⊓ ℓ₂ = ⊥. With Z = 1_ℓ₃: pair(X, Z) = pair(Y, Z) = 0 < 1 = pair(X + Y, Z). mid(X, Y) = const_(1/2), and d(X, Z)² = d(Y, Z)² = d(X, Y)² = 2, so the CN bound of (b) is 2 − 1/2 = 3/2, while d(mid(X, Y), Z)² = 1/2 + 1 − 1 = 1/2. In a weighted model the bound is an equality (0.19, Checks).
- *quadGap.* For the same flags, quadGap(X, Z, Y, Z) = d(X, Z)² + d(Z, Y)² + d(Y, Z)² + d(Z, X)² − d(X, Y)² − d(Z, Z)² = 8 − 2 − 0 = 6, and mid(Z, Z) = Z, so (c) reads d(mid(X, Y), Z)² = 1/2 ≤ 6/4.
- *Not a metric.* const_0 and const_ε for a G-tiny ε > 0 differ at the cuts t ∈ (0, ε] when dim V > 0, while d₁(const_0, const_ε) = |res 0 − res ε|·dim V = 0.
- *Rect.* For U with two elements u, v and a = {u}, b = {v}: Rect(a, b, ā, b̄) = Rect({u}, {v}, {v}, {u}) holds through the second alternative at both elements, while Rect(a, b, a, b) fails at u, where u ∈ a and u ∉ b break the first alternative and u ∈ a and u ∉ e = b the second.

### 4.14 Sectors and induced flags

A *sector* s of V is a pair lo ≤ hi of subobjects; obj(s) is the subquotient hi/lo (the wire of V with numerator hi and denominator lo, HyperfiniteLengthCategoriesPartIII §3.14); up(U) is the subobject of V with the zone of U ∈ Sub obj(s), and down(U) = hull of U in obj(s) (HyperfiniteLengthCategoriesPartIII §3.9(d)). Sectors are ordered componentwise and form a bounded lattice; full = (⊥, ⊤); for a sector t of obj(s), the *composite* sector (up(t.lo), up(t.hi)) has object obj(t); through(a, b) = (a.hi, b.lo ⊔ a.hi).

- (a) up is an order embedding onto [lo, hi], with up ⊥ = lo, up ⊤ = hi, up(U ⊓ W) = up U ⊓ up W and up(U ⊔ W) = up U ⊔ up W; up(down U) = (U ⊓ hi) ⊔ lo = (U ⊔ lo) ⊓ hi; down(up U) = U; down is monotone with down ⊥ = ⊥ and down ⊤ = ⊤; dim up(U) = dim U + dim lo; dim obj(s) = dim hi − dim lo; D(up U, up W) = D(U, W); dim down(U) = dim(U ⊓ hi) − dim(U ⊓ lo); D(down A, down B) ≤ D(A, B); down of the composite is down then down; dim obj(through(a, b)) = D(b.lo, a.hi).
- (b) The *induced flag* see_s(X) has cuts down(X_t) (a cut map, HyperfiniteLengthCategoriesPartIV §1.3): it is monotone, see(const_a) = const_a, see(0) = 0, it commutes with shift and scale, and see along a composite is the composite; tr see(X) = moment(X, hi) − moment(X, lo); over(see X, see Y) ≤ over(X, Y); if lo = ⊥, mid(see X, see Y) ≤ see(mid(X, Y)); if hi = ⊤, the reverse.
- (c) tr mid(X, Y) = (tr X + tr Y)/2; fat(X, Y, A) = moment(mid(X, Y), A) − (moment(X, A) + moment(Y, A))/2 is legal, 0 at ⊥ and ⊤, and ≥ 0; tr see(mid(X, Y)) − tr mid(see X, see Y) = fat(X, Y, hi) − fat(X, Y, lo); d₁(mid(see X, see Y), see(mid(X, Y))) ≤ fat(X, Y, hi) + fat(X, Y, lo).
- (d) excess ≥ 0; norm(mid(X, Y))² = (norm(X)² + norm(Y)²)/2 − d(X, Y)²/4; for G-moderate c and r ∈ R_G: norm(X)² − norm(Y)² ≤ 2res(c)(tr X − tr Y) + 2r·d₁(X, Y) + excess(X, const_c, r), and excess(mid(X, Y), const_c, r) ≤ (excess(X, const_c, r) + excess(Y, const_c, r))/2. With gain_s(X, Y) = norm(mid(see X, see Y))² − norm(see(mid(X, Y)))² and charge_s(X, c, r) = excess(see X, const_c, r): for r ≥ 0, gain ≤ 2res(c)(fat(lo) − fat(hi)) + 2r(fat(hi) + fat(lo)) + (charge(X) + charge(Y))/2.

Route (T1).
- (a) Zones (HyperfiniteLengthCategoriesPartIII §§3.9, 3.14) and the modular law; D(down A, down B) = D(up down A, up down B) ≤ D(A, B) by the leakage inequalities for ⊔ lo and ⊓ hi (HyperfiniteLengthCategoriesPartIII §3.14(b)).
- (b) Cut maps (HyperfiniteLengthCategoriesPartIV §1.3); tr see(X) levelwise from dim down(U); mid with lo = ⊥: (see X + see Y)_t ≤ see(X + Y)_t by HyperfiniteLengthCategoriesPartIV §1.4(d), as up of a meet of cuts lies in X_u ⊓ Y_v ⊓ hi; the reverse with hi = ⊤.
- (c) fat ≥ 0: tr of the sector (⊥, A) and (b). The d₁ bound: s is the composite of e = (⊥, hi) and j = (down_e lo, ⊤); for M = mid(see X, see Y) and S = see(mid(X, Y)), (b) for j, then for e, gives over(S, M) ≤ tr see_e(mid(X, Y)) − tr mid(see_e X, see_e Y) = fat(hi), as over = tr(⊔) − tr decreases in its second argument; and d₁(M, S) = 2·over(S, M) + tr M − tr S.
- (d) Each statement in a joint frame of the flags involved: with u = x − c, v = y − c, p = max(u − r, 0) and q = max(−u − r, 0): if v ≤ u, u² − v² = 2u(u − v) − (u − v)² ≤ 2p(u − v) + 2r(u − v) − (u − v)² ≤ p² + 2r(u − v); symmetrically with q. The midpoint bound by convexity of max(·, 0)². The gain bound is the first inequality for (mid(see X, see Y), see(mid(X, Y))) with (c), r ≥ 0 and the midpoint bound for excess.

*Needs:* 3.10; 4.13; HyperfiniteLengthCategoriesPartIII 3.9; HyperfiniteLengthCategoriesPartIII 3.14; HyperfiniteLengthCategoriesPartIV 1.3; HyperfiniteLengthCategoriesPartIV 1.4; HyperfiniteLengthCategoriesPartIV 2.7; HyperfiniteLengthCategoriesPartIV 3.8; HyperfiniteLengthCategoriesPartIV 3.9; HyperfiniteLengthCategoriesPartIV 3.10.

Locators: OAI26lib XTR/Sector.lean (HX.Obj.Sector, obj, up, down, up_bot, up_top, up_inf, up_sup, up_le_up, up_injective, up_down, up_down', down_up, down_mono, down_bot, down_top, dim_up, dim_obj, leak_up, dim_down, sub, sub_down, full, the Lattice and BoundedOrder instances, le_def, through, through_dim), XTR/Grade/See.lean (downMap, see, see_mono, see_const, see_zero, cut_see, see_shift, see_scale, see_sub, tr_see, mid_of_subobject, mid_of_quotient, leak_down, over_see, tr_mid, fat, fat_bot, fat_top, fat_nonneg, tr_mid_see, d₁_see_mid) and XTR/Grade/Square.lean (excess_nonneg, mid_norm, sq_huber, excess_mid, gain, charge, gain_bound). Sectors are the intervals [lo, hi] identified with the subobjects of hi/lo; up(down U) is the restriction of a cut to an interval, OAI26TSF Definition 3.11 (p. 46); fat, gain and charge are the collection's own.

*Status:* T1.

**Checks.** With the three lines of 4.13, Checks, X = 1_ℓ₁ and Y = 1_ℓ₂, so that mid(X, Y) = const_(1/2):

- *fat is positive off a chain.* fat(X, Y, ℓ₃) = (1/2)·1 − (dim(ℓ₃ ⊓ ℓ₁) + dim(ℓ₃ ⊓ ℓ₂))/2 = 1/2 > 0, while fat(X, Y, ℓ₁) = 1/2 − (1 + 0)/2 = 0.
- *The sector (⊥, ℓ₃).* see X = see Y = const_0 on obj = ℓ₃ (ℓ₁ ⊓ ℓ₃ = ⊥), and see(mid(X, Y)) = const_(1/2). So mid(see X, see Y) = const_0 ≤ const_(1/2), as (b) says for lo = ⊥; tr see(mid) − tr mid(see) = 1/2 = fat(ℓ₃) − fat(⊥), and d₁ = 1/2 = fat(ℓ₃) + fat(⊥), so the bound of (c) is attained; gain = 0 − 1/4 = −1/4, so gain can be negative.
- *The sector (ℓ₃, ⊤).* see X = see Y = const_1 on ⊤/ℓ₃ (ℓ₁ ⊔ ℓ₃ = ⊤), see(mid(X, Y)) = const_(1/2), so mid(see X, see Y) = const_1 ≥ const_(1/2), as (b) says for hi = ⊤, and gain = 1 − 1/4 = 3/4.

### 4.15 Gradings along a chain and their loss

A *slicing* of V of length n ∈ ℕˢ is a legal U : ℕˢ → Sub V with U(j + 1) ≤ U(j), U(0) = ⊤ and U(n) = ⊥; its j-th sector is (U(j + 1), U(j)), and slice i is the i-th sector for i ∈ [n]. Let [n] be G-small; Σ_i is the residue sum over [n].

- (a) Σ_i (f(hi_i) − f(lo_i)) = f(⊤) − f(⊥) for legal f; Σ_i dim obj_i = dim V; Σ_i dim down_i(A) = dim A; Σ_i tr see_i(X) = tr X.
- (b) The *page* is Π_i obj_i and print(A) = Π_i down_i(A), with dim print(A) = dim A; print is a cut map V → page with D(print A, print B) ≤ D(A, B); the *graded flag* issue(X), with cuts print(X_t), equals pi(see_i X) (4.11). over(issue X, issue Y) ≤ over(X, Y); owe(issue X, issue Y, t) ≤ owe(X, Y, t); Σ_i excess(see_i X, see_i Y, r) ≤ excess(X, Y, r); Σ_i d(see_i X, see_i Y)² ≤ d(X, Y)²; Σ_i norm(see_i X)² = norm(X)².
- (c) loss(X, Y) = d(X, Y)² − Σ_i d(see_i X, see_i Y)² ≥ 0 (legal); Σ_i quadGap(see_i X, see_i Y, see_i Z, see_i W) = quadGap(X, Y, Z, W) + loss(X, Z) + loss(Y, W) − loss(X, Y) − loss(Y, Z) − loss(Z, W) − loss(W, X); loss(X, Y) ≤ quadGap(X, Y, Z, W) + loss(X, Z) + loss(Y, W); loss(X, Y) = 4Σ_i gain_i(X, Y).
- (d) For legal c : ℕˢ → ℝˢ with G-moderate values and c(j) ≤ c(j + 1), and r ≥ 0: loss(X, Y) ≤ 16r·Σ_i fat(X, Y, lo_i) + 2Σ_i charge_i(X, c(i), r) + 2Σ_i charge_i(Y, c(i), r); with c = 0: loss(X, Y) ≤ 16r·Σ_i fat(X, Y, lo_i) + 2excess(X, 0, r) + 2excess(Y, 0, r).

Route (T1).
- (a) Telescoping (HyperfiniteLengthCategoriesPartII §4.13(e)) and 4.14(a)–(b).
- (b) dim print(A) = Σ dim down_i(A) (HyperfiniteLengthCategoriesPartIII §4.17); print(A ⊓ B) ≤ print A ⊓ print B; over levelwise; owe by 3.10(b), cut maps commuting with shift (HyperfiniteLengthCategoriesPartIV §1.4(d)); excess and d by 2.7(f) (domination of owe for all t, in the arena of views at G, the page and V being two of its objects) and 4.11(b); norm²: pair(X, X) as a double layer integral of dim(X_t ⊓ X_u) = dim X_(max(t,u)), split by (a).
- (c) Algebra, and quadGap ≥ 0 on each slice (4.13(c)); gain from 4.14(d) and the additivity of norm².
- (d) From loss = 4Σ_i gain_i subtract 0 = Σ_i (h(i + 1) − h(i)) (HyperfiniteLengthCategoriesPartII §4.13(e)), where h(j) = 8(res c(j) − r)fat(X, Y, U(j)) and h(0) = h(n) = 0 by 4.14(c). With gain_i bounded by 4.14(d) at c(i), lo_i = U(i + 1) and hi_i = U(i), the i-th term is at most 16r·fat(lo_i) + 2charge_i(X) + 2charge_i(Y) + 8(res c(i) − res c(i + 1))fat(lo_i), and the last summand is ≤ 0 (c nondecreasing, fat ≥ 0). For c = 0, the charges sum to at most the excess, by (b) with Y = 0.

*Needs:* 2.7; 3.9; 3.10; 4.11; 4.13; 4.14; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartII 4.13; HyperfiniteLengthCategoriesPartIII 4.17; HyperfiniteLengthCategoriesPartIV 1.3; HyperfiniteLengthCategoriesPartIV 1.4; HyperfiniteLengthCategoriesPartIV 2.5; HyperfiniteLengthCategoriesPartIV 3.10.

Locators: OAI26lib XTR/Grade/Slices.lean (Slices, atLevel, slice, sum_drop, dim, dim_down, tr, page, printCut, printCut_dim, showMap, leak, issue, issue_eq, over, owe, excess, d_sq, norm_sq) and XTR/Grade/Loss.lean (loss, loss_nonneg, sum_quadGap, loss_edge, sum_gain, loss_bound, loss_bound_zero). issue(X) is the grading along a chain of OAI26TSF Definition 3.11 (p. 46) and the specialization of Definition 7.22 (p. 141), whose distance does not increase; the manuscript argues through joint upper tails, the library through 2.7(f). The loss bounds are the collection's own; the manuscript's bound on how grading fails to commute with interpolation (p. 141) is not stated here.

*Status:* T1.

**Checks.** With the three lines of 4.13, Checks, X = 1_ℓ₁, Y = 1_ℓ₂, and the slicing ⊤ ⊇ ℓ₃ ⊇ ⊥ of length 2:

- *The whole distance can be lost.* d(X, Y)² = 2, while both slices see X and Y as one flag (const_1 on ⊤/ℓ₃, const_0 on ℓ₃), so Σ_i d(see_i X, see_i Y)² = 0 and loss(X, Y) = 2 = 4·(3/4 − 1/4) = 4Σ_i gain_i, by the values of 4.14, Checks.
- *The bound of (d) at c = 0.* fat(X, Y, ℓ₃) = 1/2 and fat(X, Y, ⊥) = 0, and excess(X, 0, r) = excess(Y, 0, r) = max(1 − r, 0)² for r ≥ 0. The bound reads 2 ≤ 8r + 4max(1 − r, 0)², whose least value over r ≥ 0 is 4, at r = 0.
- *A slicing through the flag's own subobject loses nothing.* For the slicing ⊤ ⊇ ℓ₁ ⊇ ⊥, see_0 X = const_0, see_1 X = const_1, see_0 Y = const_1 and see_1 Y = const_0, so Σ_i d(see_i X, see_i Y)² = 1 + 1 = 2 = d(X, Y)² and loss = 0.

### 4.16 Shifted meshes: moments and incidences

*Bins* at G are n, k ∈ ℕˢ and a, h ∈ ℝˢ, all G-moderate, with k > 0 and h ≥ 0. Rows are [n + 1] and shifts [k] (G-small, nonempty); b = a + nh, error = h/k, ht = res h and err = res(error); center(j) = a + min(j, n)h; line(p, j) = a + jh + p·error. post(p, Z, j) is ⊤ for j = 0, Z_(line(p, j−1)) for 1 ≤ j ≤ n and ⊥ for j > n: a slicing of length n + 1 (4.15); part(p, Z, i) is its slice i; trim Z = clamp(Z, a, b).

- (a) trim(see_(part(p,Z,i)) Z) is within [center(i) − h, center(i) + h].
- (b) ht·avg_p f(p) = Σ_p err·f(p) for legal f. *Quadrature:* for legal F, P : ℝˢ → R_G and r : shifts × rows → R_G with |err·r(p, i) − (F(t + error) − F(t))| ≤ P(t) − P(t + error) whenever i < n, t = line(p, i), a ≤ t and t + error ≤ b, and r(p, i) = 0 for i = n: |ht·avg_p Σ_i r(p, i) − (F(b) − F(a))| ≤ P(a) − P(b).
- (c) wiggle(X, A) = moment(X ⊔ 0, A) − moment(X ⊓ 0, A) (legal); wiggle(X, Z_s) − wiggle(X, Z_t) ≤ d₁(X, 0) for all s, t; for G-moderate a, t, δ with a ≤ t and 0 ≤ δ: |res(δ)·moment(X, Z_t) − (pair(X, clamp(Z, a, t + δ)) − pair(X, clamp(Z, a, t)))| ≤ res(δ)·(wiggle(X, Z_t) − wiggle(X, Z_(t+δ))). *Moments:* |ht·avg_p Σ_i moment(X, lo(part(p, Z, i))) − (pair(X, trim Z) − res(a)·tr X)| ≤ err·d₁(X, 0).
- (d) lift(1_A, f) = f(A) − f(⊥); moment(1_A, B) = dim(B ⊓ A); tr 1_A = dim A; pair(1_A, X) = moment(X, A); d₁(1_A, 0) = dim A. *Incidences:* |ht·avg_p Σ_i dim(lo(part(p, X, i)) ⊓ A) − (moment(trim X, A) − res(a)·dim A)| ≤ err·dim A, and for A = ⊤ the same with tr(trim X) and dim V; ht·avg_p Σ_i D(lo(part(p, X, i)), lo(part(p, Y, i))) ≤ over(X, Y) + 2err·dim V, and the same with hi.

Route (T1).
- (a) For t ≤ center(i) − h the cut is ⊤: t ≤ a, or hi_i = Z_(line(p,i−1)) ≤ Z_t as t ≤ a + (i − 1)h ≤ line(p, i − 1); for t > center(i) + h it is ⊥: t > b, or Z_t ≤ lo_i = Z_(line(p,i)) as line(p, i) ≤ a + ih + h < t, using 0 ≤ p·error ≤ h.
- (b) avg = Σ/res(k) and ht/res(k) = err. With mark(p, j) = line(p, j) for j < n and b otherwise: mark(p + 1, j) = mark(p, j) + error for j < n and mark(k, j) = mark(0, j + 1), so Σ_p Σ_i (F(mark(p + 1, i)) − F(mark(p, i))) = F(b) − F(a) (HyperfiniteLengthCategoriesPartII §4.13(e) twice), and the same for P; compare termwise.
- (c) In a joint frame of X and Z with scores x, z: wiggle(X, Z_s) = Σ_(z_i≥s)|x_i|mass(i) ∈ [0, d₁(X, 0)]; per atom the moment term is δx for z ≥ t and 0 for z < t, and the pair term is x·min(max(z − t, 0), δ) (as a ≤ t); their difference is 0 for z < t and for z ≥ t + δ, and at most δ|x|, the right side, for t ≤ z < t + δ. Moments: (b) with F(t) = pair(X, clamp(Z, a, max(a, min(t, b)))), P(t) = err·wiggle(X, Z_t), F(a) = res(a)tr X and F(b) = pair(X, trim Z).
- (d) The layer integral of an indicator (HyperfiniteLengthCategoriesPartIV §§1.3(c), 2.6); incidences: the moment estimate for 1_A; the bound on D: lo(part(p, X ⊓ Y, i)) = lo_X ⊓ lo_Y, the incidence bound for X and X ⊓ Y, and tr(trim X) − tr(trim(X ⊓ Y)) ≤ over(X, Y) atomwise; hi by telescoping (HyperfiniteLengthCategoriesPartII §4.13(e)), with D(⊤, ⊤) = D(⊥, ⊥) = 0.

*Needs:* 3.10; 4.14; 4.15; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartII 4.13; HyperfiniteLengthCategoriesPartIV 1.3; HyperfiniteLengthCategoriesPartIV 1.4; HyperfiniteLengthCategoriesPartIV 2.6; HyperfiniteLengthCategoriesPartIV 3.8; HyperfiniteLengthCategoriesPartIV 3.9; HyperfiniteLengthCategoriesPartIV 3.10.

Locators: OAI26lib XTR/Grade/Bins.lean (Bins, Row, Shift, b, error, ht, err, center, line, post, slices, part, trim, within), XTR/Grade/Tick.lean (mark, fee, quadrature), XTR/Grade/Moment.lean (wiggle, wiggle_range, wiggle_cell, moments) and XTR/Grade/Incidence.lean (lift_flag, moment_flag, tr_flag, pair_flag, d₁_flag_zero, incidence, lo_volume, lo_leak, hi_leak). The points line(p, i) are a + j·error with j = ik + p, so the average over the k shifts of the Riemann sums of step h is the left-endpoint Riemann sum of step h/k; (c) bounds its error by (step)·(variation), the variation of t ↦ moment(X, Z_t) being at most d₁(X, 0). Its classical counterpart for real functions of bounded variation is Koksma's inequality, ProbabilisticAndMetricNumberTheory §2.7, at the equally spaced sample (star discrepancy 1/N); it is not applied, since the integrals here are layer integrals with values in R_G and the proof is atom by atom.

*Status:* T1.

**Checks.**

- *n = 0.* Then b = a, the single slice is (⊥, ⊤), lo(part(p, Z, 0)) = ⊥ and trim Z = clamp(Z, a, a) = const_a; the two terms compared in the moment estimate are Σ moment(X, ⊥) = 0 and pair(X, const_a) − res(a)·tr X = 0.
- *k = 1, one shift.* Then error = h and err = ht, so the quadrature compares the left-endpoint Riemann sum of step h with F(b) − F(a), with error at most P(a) − P(b).

### Examples

Indicator flags 1_A and constants const_a; products of flags over a G-small family; integral flags given by step families; the three lines in a plane of 4.13, Checks; slicings by a chain of subobjects; the shifted meshes with one shift.

### Dependencies

4.11 uses 3.10, HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartIII 4.15; HyperfiniteLengthCategoriesPartIII 4.16; HyperfiniteLengthCategoriesPartIII 4.17; HyperfiniteLengthCategoriesPartIV 1.1; HyperfiniteLengthCategoriesPartIV 1.2; HyperfiniteLengthCategoriesPartIV 2.5; HyperfiniteLengthCategoriesPartIV 2.6; HyperfiniteLengthCategoriesPartIV 2.7; HyperfiniteLengthCategoriesPartIV 3.10; and Mathlib `Finset.card_biUnion_le`. 4.12 uses 3.10, HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategories 3.6; HyperfiniteLengthCategories 3.7; HyperfiniteLengthCategoriesPartIV 1.1; HyperfiniteLengthCategoriesPartIV 1.2; HyperfiniteLengthCategoriesPartIV 1.4; HyperfiniteLengthCategoriesPartIV 3.8; HyperfiniteLengthCategoriesPartIV 3.9; HyperfiniteLengthCategoriesPartIV 3.10. 4.13 uses 1.1, 2.6, 3.10, 4.11, HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategories 3.6; HyperfiniteLengthCategoriesPartII 4.10; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartII 5.14; and CATZeroSpaces Layer 1 (its section on metrics with values in an ordered field). 4.14 uses 3.10, 4.13, HyperfiniteLengthCategoriesPartIII 3.9; HyperfiniteLengthCategoriesPartIII 3.14; HyperfiniteLengthCategoriesPartIV 1.3; HyperfiniteLengthCategoriesPartIV 1.4; HyperfiniteLengthCategoriesPartIV 2.7; HyperfiniteLengthCategoriesPartIV 3.8; HyperfiniteLengthCategoriesPartIV 3.9; HyperfiniteLengthCategoriesPartIV 3.10. 4.15 uses 2.7, 3.9, 3.10, 4.11, 4.13, 4.14, HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartII 4.13; HyperfiniteLengthCategoriesPartIII 4.17; HyperfiniteLengthCategoriesPartIV 1.3; HyperfiniteLengthCategoriesPartIV 1.4; HyperfiniteLengthCategoriesPartIV 2.5; HyperfiniteLengthCategoriesPartIV 3.10. 4.16 uses 3.10, 4.14, 4.15, HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartII 4.13; HyperfiniteLengthCategoriesPartIV 1.3; HyperfiniteLengthCategoriesPartIV 1.4; HyperfiniteLengthCategoriesPartIV 2.6; HyperfiniteLengthCategoriesPartIV 3.8; HyperfiniteLengthCategoriesPartIV 3.9; HyperfiniteLengthCategoriesPartIV 3.10.

## Downstream consumers

- SamplingFromExpandingNets, clocks, rigs and expanding nets, uses 3.10, 3.10(b), 4.12 and 4.13; its sampling theorem, in SamplingFromExpandingNetsPartII, takes the metric on flags from them.
- ExtractionOfGaussianFlags uses 1.1, 1.2, 1.2(b), 2.5, 2.5(d), 2.7(a), 3.9, 3.9(d), 3.10, 3.10(a), 3.10(b), 4.11, 4.11(b), 4.12, 4.12(d), 4.13, 4.13(d) and 4.14. ExtractionOfGaussianFlagsPartII uses 2.6(d), 4.12, 4.12(a)–(d), 4.13, 4.13(a)–(c), 4.14 and 4.14(a). ExtractionOfGaussianFlagsPartIII uses 4.11, 4.13 and 4.13(a)–(e). ExtractionOfGaussianFlagsPartIV uses 2.5(d), 2.7(a), 3.10, 3.10(a), 3.10(b), 4.11, 4.13(b)–(d), 4.14(a), (c), (d), 4.15(a)–(d), 4.16, 4.16(a) and 4.16(c).
- VerticalFluxReduction, VerticalFluxReductionPartII and VerticalFluxReductionPartIII use 4.14 and 4.14(a).
- RestrictionToSynchronizedIntervals uses 1.1–1.3, 1.2(a), 1.2(b), 1.3(a), 1.3(c), 1.3(d), 2.5–2.7, 2.5(a), 2.5(c)–(e), 2.6(a), 2.6(b), 2.6(d), 2.6(e), 2.7(a), 3.9 and 3.9(a)–(c). RestrictionToSynchronizedIntervalsPartII uses 4.13(e). RestrictionToSynchronizedIntervalsPartV, RestrictionToSynchronizedIntervalsPartVII and RestrictionToSynchronizedIntervalsPartVIII use 4.14 and 4.14(a).
- HyperfiniteLengthCategoriesPartIV and HyperfiniteLengthCategoriesPartV mention the arena of views and the geometry of flags of this roadmap in their comparisons, not as needs.

## Scope and ownership

This roadmap owns:
- pair-law cones over a linearly ordered field with square roots, their joint calculus, and their identities, metric, four-point, CAT(0), sorting and hinge geometry (Layer 0);
- arenas at a scale, their derived operations, covered families and the a.e. filter of a residue integral (Layer 1);
- the geometry of an arena, the mean value principle for legal functions on R_g and the domination of tails and distances by owe (Layer 2);
- receipts and displays, the arena of views of a length category with projection, and volume views with the fine and unit points of a flag (Layer 3);
- hyperproducts of flags, integral flags and floors, midpoints, quadrilateral gaps, excess, rectangles and flatness, the vocabulary of bits, packets, tapes, lanes and menus, sectors and induced flags, gradings along a chain with their loss, and shifted meshes with their quadrature, moment and incidence estimates (Layer 4).

It leaves to named roadmaps, and states none of:
- internal types, transfer and ★, internal maps, predicates, finiteness and the index idx, testable types, probes and their retracts, spaces, laws, plots, legality and the closure rules: stated by HyperfiniteLengthCategories §§2.5, 3.6–3.8 and 4.9–4.12;
- the relations =ₐ_g and ≼_g, scales with their values, order, moderate and tiny elements, the residue field R_g with val, res and √, legal residue families, extrema, the tiny positive element, meshes and maxima on intervals, internal finite-support measures, residue integrals, residue sums and averages, telescoping and internal permutations: stated by HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6, 2.7, 3.8, 3.9, 4.10–4.13 and 5.14; 1.3(b) here is the citation of its §3.8(a);
- length categories, objects, subobjects, dimension, the leakage D, hulls, subquotients, hyperfinite products and joins, and the dimension and leakage of a product: stated by HyperfiniteLengthCategoriesPartIII §§2.4, 3.9, 3.14 and 4.15–4.17;
- grains, flags, cuts and cut maps, the lattice and cone operations of flags, indicators, layer integrals and lifts, tr, over and d₁ of flags, frames, codes, the joint frame of two flags, moment, pair, charts, read and the points of a chart with their operations, pairing and uniform bound: stated by HyperfiniteLengthCategoriesPartIV §§1.1–4.13;
- two-way, petit and rich families, rich spaces and laws, wealth, and rich chart points: stated by HyperfiniteLengthCategoriesPartV §§2.5, 3.11, 3.12, 3.14 and 4.17;
- Reshetnyak's inequality, the quadrilateral inequality and its gap form for metrics with values in an ordered field: stated by CATZeroSpaces in the section of its Layer 1 on metrics with values in an ordered field, which this roadmap's package adds there;
- ordered fields, lattices, filters, Finset cardinalities and the real square root: already in the library (Mathlib, Exact supplier contracts below).

This roadmap does not construct a length category at a scale, and it does not treat the collection's top-level argument on ranks; the tactics flat, stage, layer, trop, rtrop, cash and legal are described in words and are not targets. Completion of a cone and standard parts, which OAI26TSF §7.3.6 uses, are not treated: the library does not complete. Of the library's folders it treats the files named at the sections above.

Comparisons, applied to no statement here: CATZeroSpaces §§1.1, 1.3 and 2.1 (real CAT(0) spaces; 0.19, 2.6, 4.13); ContinuousRankLatticesAndFiltrations §4.2 and ContinuousRankLatticesAndFiltrationsPartII §§1.1 and 7.2 (the real-valued joint rank measure, geodesic points and the cone theorem; 0.17, 0.19); ContinuousRankLatticesAndFiltrationsPartIII (Conventions; §§1.1, 2.1, 2.2) and HyperfiniteLengthCategoriesPartIII §0.21 (relative ranks; 0.19(e), 0.20); ContinuousRankLatticesAndFiltrationsPartIV §§2.1–2.3 (sorting of real L² filtrations; 0.19(e)); StochasticOrders §4.1 and the section its package receives on stop-loss comparison on a half-line or a window (2.7(f)); RealFunctionsDerivativesAndVariation §2.2 (2.7(d)); ProbabilisticAndMetricNumberTheory §2.7 (4.16); NonstandardExtensionsAndTransfer §5.11(f) (1.4); and the manuscript OAI26TSF (0.17–0.20, 1.1, 2.5–2.7, 3.9, 4.14, 4.15).

## Exact supplier contracts

### From Mathlib

- `LinearOrder`, `Field`, `IsStrictOrderedRing`, `Lattice`: the ordered fields and lattices of 0.17.
- `Real.sqrt`, `Real.sqrt_nonneg`, `Real.sq_sqrt'` (√x² = max(x, 0)): the real numbers as an ordered field with a square-root map (0.17).
- `Filter`: the a.e. filter of 1.4.
- `Finset.card_biUnion_le`: the cardinality of a gathered grain, by transfer (4.11).

### From Tau Ceti

No declaration of the pinned Tau Ceti is used. Its `TauCeti.IsCATZeroSpace`, `TauCeti.IsGeodesicSegment.dist_sq_le` and `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le` are the real-valued forms behind the comparisons of 0.19.

### From TauCetiRoadmap.HyperfiniteLengthCategories

- §2.5: transfer and the quotation ★ (1.3, 4.11–4.13).
- §§3.6–3.7: internal maps, predicates, internal finiteness and cardinality, the index idx (§3.6(e)) and hyperintegers (1.3, 4.12, 4.13).
- §3.8(b), (d): testable types, probes, and every testable type an internal retract of a probe (1.1–1.4).
- §§4.9–4.12: spaces, laws, plots and legality, legality on internal types, the closure rules, packing and selection (1.1, 1.3).

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartII

- §1.1: the relations ≼_g, ≺_g and =ₐ_g (3.8).
- §1.2: scales, v(G) ≥ 2, the order of scales, G-moderate and G-tiny elements, and tiny at G implies tiny at g ≤ G (1.4, 3.10).
- §2.6(a), (c): R_g as an ordered field with val and res, distinct elements differing by a non-tiny amount, and √ with √x ≥ 0 and (√x)² = max(x, 0) (0.17, 1.1–1.4, 3.8, 3.10).
- §2.7(b)–(d): lifts of legal residue families, the legal maps of R_g, and G-small types (1.2–1.4, 3.8).
- §3.8(a), (e): the tiny positive element ε_G and maxima of legal families on testable types (1.3, 1.4).
- §3.9(b), (c): the mesh, and maxima of legal functions on intervals of R_g (1.3, 2.7).
- §§4.10–4.13: internal finite-support measures, residue integrals with (d), (e), residue sums and averages, and telescoping (e) (1.4, 3.8, 4.11, 4.13, 4.15, 4.16).
- §5.14: internal permutations (4.13).

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartIII

- §§3.9 and 3.14: objects, subobjects, dim, D, hulls, subquotients, and the leakage inequalities §3.14(b) (4.14).
- §§4.15–4.17: hyperfinite products and meets, joins with Π(U ⊔ V) = ΠU ⊔ ΠV, and the additivity of dim and D over products (4.11, 4.15).

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartIV

- §§1.1–1.4: grains, flags, cuts, within and box, const, cut maps, indicators 1_u, and the cone operations +, shift, scale, seg, clamp, clip and rescore with their characterisations (3.8, 3.9, 4.11–4.16).
- §§2.5–2.7: layer integrals, lifts, tr, over and d₁ of flags (3.9, 4.11, 4.14–4.16).
- §§3.8–3.10: frames, masses and codes, the joint frame of two flags, moment and pair with their frame formulas (3.8, 4.11, 4.12, 4.14, 4.16).
- §4.12: fitting a scale, charts, rel, read, chart-small and chart-tiny elements (3.8, 3.9).
- §4.13: the points of a chart, with the opening and (a), (b), (d) (T1 there) and the uniform bound (c) (T2 there), which 3.9 takes at these statuses.

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartV

- §2.5(c): two-way families (1.1).
- §3.11(a): petit families (1.1).
- §3.12(a): rich spaces, rich laws and rich families (1.1).
- §3.14: wealth (3.9).
- §4.17(a)–(b): rich chart points (T2 there), which 3.9 takes for (R) and the rich clauses of (a).

### From TauCetiRoadmap.CATZeroSpaces

A section the package adds at the end of CATZeroSpaces Layer 1, *Metrics with values in an ordered field*. Let K be a linearly ordered field and d a pseudometric on a set S with values in K: d ≥ 0, d(x, x) = 0, d symmetric, and the triangle inequality.

- (i) If m is a CN point of (w, y), that is d(u, m)² ≤ (d(u, w)² + d(u, y)²)/2 − d(w, y)²/4 for every u ∈ S, and m′ is a CN point of (x, z), then d(m, m′)² ≤ (d(w, x)² + d(x, y)² + d(y, z)² + d(z, w)² − d(w, y)² − d(x, z)²)/4. So, where CN points exist, the quadrilateral inequality d(w, y)² + d(x, z)² ≤ d(w, x)² + d(x, y)² + d(y, z)² + d(z, w)² holds.
- (ii) If for all x, y ∈ S and t ∈ [0, 1] some p ∈ S has d(z, p)² ≤ (1 − t)d(z, x)² + t·d(z, y)² − t(1 − t)d(x, y)² for every z ∈ S, then Reshetnyak's inequality d(x₁, x₃)² + d(x₂, x₄)² ≤ d(x₂, x₃)² + d(x₄, x₁)² + 2d(x₁, x₂)d(x₃, x₄) holds for all x₁, x₂, x₃, x₄.
- (iii) Under the hypothesis of (ii), such points p for (x, y) and q for (x′, y′) at the same t satisfy d(p, q)² ≤ (1 − t)d(x, x′)² + t·d(y, y′)² − t(1 − t)(d(x, y) − d(x′, y′))².

Route. (i) The CN inequality of m′ at u = m, then those of m at u = x and at u = z, added; no triangle inequality is used. (ii) The route of CATZeroSpaces §1.3 with q = p for (x₂, x₄) at t = η = d₁₂/(d₁₂ + d₃₄) ∈ (0, 1), where dᵢⱼ = d(xᵢ, xⱼ): d₁₃² ≤ (d(x₁, q) + d(q, x₃))² ≤ d(x₁, q)²/η + d(q, x₃)²/(1 − η), and the hypothesis at z = x₁ and z = x₃; with this η, ((1 − η)/η)d₁₂² = (η/(1 − η))d₃₄² = d₁₂d₃₄. If d₁₂ = 0 (or d₃₄ = 0), the triangle inequality gives d₁₃ = d₂₃ and d₁₄ = d₂₄ (or d₁₃ = d₁₄ and d₂₃ = d₂₄), and the inequality is an equality. Only the triangle inequality and field arithmetic are used. (iii) The inequality of p at z = q, those of q at z = x and z = y with weights 1 − t and t, and t(1 − t) times (ii) at (x, y, y′, x′). Checks: in ℝ³ and on a tripod tree, where midpoints and points of segments are the CN points and the points p, (i)–(iii) hold; on the circle of length 4, the points 0, 1, 2, 3 give 4 + 4 ≤ 1 + 1 + 1 + 1 in the quadrilateral inequality, which fails, and no CN point exists for the antipodal pair. Real CAT(0) spaces are the case K = ℝ of (ii) and (iii), by `TauCeti.IsGeodesicSegment.dist_sq_le`.

This roadmap uses (ii) in 0.19(b), (iii) in 0.19(d) and (i) in 4.13(c), and through them 2.6. CATZeroSpaces §§1.1, 1.3 and 2.1 are not otherwise used.

### From TauCetiRoadmap.StochasticOrders

A section the package adds at the end of StochasticOrders Layer 4, *Stop-loss comparison on a half-line or a window*. Let μ, ν be finite measures on ℝ, of any masses, with finite first moments, S_μ(t) = ∫max(x − t, 0)dμ, and t₀ ≤ t₁.

- (i) If S_μ(t) ≤ S_ν(t) for every t ≥ t₀, then ∫φ dμ ≤ ∫φ dν in [0, ∞] for every convex φ ≥ 0 on ℝ that vanishes on (−∞, t₀]; in particular ∫max(x − t₀, 0)²dμ ≤ ∫max(x − t₀, 0)²dν.
- (ii) If S_μ(t) ≤ S_ν(t) for t₀ ≤ t ≤ t₁, then ∫(max(x − t₀, 0)² − max(x − t₁, 0)²)dμ ≤ ∫(max(x − t₀, 0)² − max(x − t₁, 0)²)dν.

Route. (i) φ is nondecreasing; its right derivative ρ is nondecreasing, right-continuous and 0 below t₀; with ν_ρ the Stieltjes measure of ρ on [t₀, ∞) (ν_ρ([t₀, s]) = ρ(s), an atom ρ(t₀) at t₀), φ(x) = ∫_(t₀)^x ρ(s)ds = ∫max(x − t, 0)dν_ρ(t) for x ≥ t₀, and both sides are 0 for x < t₀; by Tonelli ∫φ dμ = ∫S_μ dν_ρ ≤ ∫S_ν dν_ρ = ∫φ dν; for the square, ν_ρ is twice Lebesgue measure on [t₀, ∞). (ii) max(x − t₀, 0)² − max(x − t₁, 0)² = 2∫_(t₀)^(t₁) max(x − t, 0)dt, and Tonelli. Checks: (ii) does not give (i): on a window the hypothesis allows ν to put less mass above t₁. Tau Ceti's `MeasureTheory.Integrable.integral_max_sub_zero_eq_integral_measureReal_Ioi` is the layer-cake formula for S_μ.

No section of this roadmap uses this addition; 2.7(f) is its counterpart for the joint laws of two arenas, proved through 2.7(d), (e).

## References

- [OAI26TSF] OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, preprint, December 19, 2026 edition, in the authors' repository openai/math at commit 25d68c0. Machine-written and not refereed. Proposition 3.7 (p. 44); Lemma 3.9 (p. 45); Definition 3.11 and Lemmas 3.12 and 3.13 (p. 46); §7.3.6 (from p. 138), with the paragraph "The triangle and four-point inequalities" (p. 140), the passage on rescaling, standard parts and completion, and Definition 7.22 (p. 141).
- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, folder lean/OAI of openai/math at commit 25d68c0. Machine-written and not refereed. The files under lean/OAI/NumberTheory/RankCircuits/Flags, lean/OAI/NumberTheory/RankCircuits/SQ and lean/OAI/NumberTheory/EllipticRank/XTR named at each section.
