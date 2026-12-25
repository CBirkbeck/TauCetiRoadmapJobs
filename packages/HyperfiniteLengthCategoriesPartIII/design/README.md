# Roadmap: hyperfinite length categories, part III

**Summary.** The results this roadmap ultimately serves are arithmetic, and the source collection's formal assemblies reach them from named inputs: for elliptic curves over ℚ, every zero of the completed L-function lies on the central line Re s = 1 (ZerosOfEllipticLFunctions) and the rank equals the order of vanishing of the L-function at s = 1 (RankAndOrderOfVanishing); and abelian varieties over number fields have finite Tate–Shafarevich groups (TateShafarevichFiniteness). It serves them through HyperfiniteLengthCategoriesPartIV, HyperfiniteLengthCategoriesPartV and HyperfiniteLengthCategoriesPartVI, which build flags of an object, the selection oracle and the arena of views on the categories defined here; that arena gives the metric on flags in a sampling theorem that all three assemblies use.

This roadmap, the third of six parts, works at a scale G with values in the residue field R = R_G, an ordered subfield of the hyperreals. A *length category* C at G has wires, abelian groups of arrows, and for each precision s (a coarser scale with a positive unit) groups of pins on which the arrows act. Each wire carries zones: subgroups of pins at every precision, with a length in R. Lengths are monotone, rank–nullity holds for zones, and an inclusion of zones is an equality at s exactly when the difference of the lengths vanishes at s. Objects are subquotients of wires; maps are the additive relations that are graphs; products and sums run over G-small internal index types. Every statement holds for every length category at every scale with every signature.

Its headline theorems:

- *Rank–nullity and modularity.* For every map f : X → Y of objects of C and every subobject U of X, dim(U ⊓ ker f) + dim f(U) = dim U. The subobjects of X form a modular lattice on which dim is strictly increasing and modular, and the leakage D(U, V) = dim U − dim(U ⊓ V) satisfies D(f(U), V) = D(U, f⁻¹V) and D(f(U), f(V)) ≤ D(U, V).
- *The dimension of a hyperfinite product.* For a G-small internal type I and a legal family (A_i) of objects of C, dim Π_i A_i = Σ_i dim A_i, the residue sum of the dimensions.
- *Triangular rank.* Let I be G-small, (A_i) a legal family of objects and w : I → ℝˢ legal. A map D : Π_i A_i → Π_i A_i whose diagonal blocks eval_i∘D∘single_i are injective and whose blocks eval_i∘D∘single_j vanish whenever i ≠ j and w_i ≤ w_j is bijective. Hence, for G-moderate n and a legal sequence (f_i) of endomorphisms of an object, the partial composites f_(k−1)∘⋯∘f_0 form a legal family; and if subobjects U_i have f_i(U_i) ≤ U_(i+1) and dim(U_i ⊓ ker f_i) ≤ p for every i < n, then dim(U_0 ⊓ ker(f_(n−1)∘⋯∘f_0)) ≤ res(n)·p.
- *The general form.* The calculus of zones, objects and maps holds in every algebraic length category, with lengths in any linearly ordered abelian group, any set of precisions and no legality. Finite-dimensional vector spaces with their dimension are an instance.

HyperfiniteLengthCategories supplies internal types, transfer and legal families; HyperfiniteLengthCategoriesPartII supplies scales, R_G, G-small types, residue sums and telescoping; ContinuousRankLatticesAndFiltrationsPartIII supplies the relative-rank laws, read here in an ordered abelian group; Mathlib supplies lattices, Galois connections, groups, rings and units.

## How to read the build

Below, Layer 0 reads the relative-rank laws with values in an ordered abelian group. Layer 1 defines precisions, signatures and the ordinary signature. Layer 2 states the axioms of a length category and derives the modular lattice of zones with its leakage; it also defines algebraic length categories. Layer 3 builds objects, relations and maps, with images, kernels, rank–nullity, isomorphisms, subobjects and quotients, and proves that this calculus holds in every algebraic length category. Layer 4 builds hyperfinite products, sums, joins and meets, and proves the dimension formula for products. Layer 5 telescopes maps over internal subsets and proves triangular rank and the costs of iterated composites.

## Conventions

- **Numbering.** The other parts of the family, and the planned roadmaps that use length categories, cite this roadmap by short references §1–§20, with clause letters. Section k of that numbering is section L.k here, L being its layer, and the clause letters are kept: §7(c) is §2.7(c), §17(d) is §4.17(d).

  | Cited as | Here | Subject |
  | --- | --- | --- |
  | §§1–3 | 1.1–1.3 | precisions; signatures; the ordinary signature |
  | §§4–8 | 2.4–2.8 | length categories; pins; zones; detection, rank–nullity and modularity; leakage |
  | §§9–14 | 3.9–3.14 | objects; descending wire maps and binary products; relations; maps; isomorphisms; subobjects and quotients |
  | §§15–17 | 4.15–4.17 | products and meets; sums and joins; weights and the dimension of a product |
  | §§18–20 | 5.18–5.20 | telescoping; peeling and triangular rank; iterated composites |
  | — | 0.21, 2.22, 3.23 | relative ranks in an ordered abelian group; algebraic length categories; their calculus |

  "The addition to ContinuousRankLatticesAndFiltrationsPartIII written in §8", as the family cites it, is 0.21.
- **The first two parts.** HyperfiniteLengthCategories and HyperfiniteLengthCategoriesPartII are cited in the same form: a citation L.k(x) of either means its short reference §k(x), the numbering the family uses for it, L being the layer this roadmap expects to hold section k. For HyperfiniteLengthCategories, Layer 1 holds §§1–3, Layer 2 §§4–5, Layer 3 §§6–8 and Layer 4 §§9–13. For HyperfiniteLengthCategoriesPartII, Layer 1 holds §§1–4, Layer 2 §§5–7, Layer 3 §§8–9, Layer 4 §§10–13 and Layer 5 §14. So telescoping over internal predicates, §13(c) of the second part, is cited as HyperfiniteLengthCategoriesPartII §4.13(c). Those two roadmaps fix their own ids: where they number section k otherwise, a citation L.k(x) here means their section k, read from the second number of the id, and follows the id that section takes there.
- **Sources and statuses.** OAI26TSF is the manuscript, cited by printed numbers and pages. OAI26lib is its formal library at commit 25d68c0. Its locators are paths with RC/HX = lean/OAI/NumberTheory/RankCircuits/HX and ER/HX = lean/OAI/NumberTheory/EllipticRank/HX, followed by declaration names in plain type, relative to the namespace OAI.NumberTheory.RankCircuits.HX, or to OAI.NumberTheory.RankCircuits for the names that begin with NSA; they are the library's names, not Lean names of this roadmap. The library calls a length category HX, a precision Obs, an object Obj, a subobject Sub and the leakage leak. Both texts are machine-written and unrefereed.
  - Every section carries a status. *T1*: the route written is complete from Mathlib, the cited sections and earlier sections. *T2*: the statement is exact; the route names the library's steps in order with what each takes, and the detailed proof is the collection's at the files named. A section that only defines has status *definitions*.
  - Every statement of 1.1–5.20 has a declaration with a closed term at its locator and is proved in the collection's Lean development; nothing is built here. The Checks, the remark that closes 2.7, and the sections 0.21, 2.22 and 3.23 are written here and are not the collection's.
- **Notation.** G is a scale and R = R_G its residue field, with val : R → ℝˢ and res (HyperfiniteLengthCategoriesPartII §2.6). kx is a signature at G (1.2) and C a length category at G with signature kx (2.4); C is fixed from 2.5 on. Index types I, J are internal types of the lowest universe; "I is G-small" is HyperfiniteLengthCategoriesPartII §2.7(d). ℕˢ and ℝˢ are the standard internal types of ℕ and ℝ, and [n] is the internal {0, …, n − 1}. For an internal predicate p on I, ∅ and I are the empty and full predicates and p + i = p ∪ {i}; Σ_i is the residue sum over a G-small I (HyperfiniteLengthCategoriesPartII §4.12(b)). Universe levels are those of the library.
- **Legality.** Statements carry the library's legality hypotheses ("for legal W", HyperfiniteLengthCategories §4.9(b)). In routes, a family obtained by composing legal operations (those of 1.2, 2.4 and the legality clauses below) with legal families is legal (HyperfiniteLengthCategories §4.9(d): a legal function sends legal arguments to legal values and plots to plots). So is a family defined by cases whose condition and branches are legal, such as i ↦ (U_i if i ∈ p, else ⊥) for an internal predicate p (HyperfiniteLengthCategories §4.11(b)). The routes do not repeat this.
- **Junk values.** Several constructions are total, with a fixed value outside the case that matters. The product zone ΠU is ⊥ unless W and U are legal (4.15(a)). The product object Π_i X_i has num = den unless X is legal (4.15(b)). Πf is 0 unless A and f are legal (4.15(c)). The join ⋁U is ⊤ unless U is legal (4.16(d)). The element pi(x) is 0 when no element has the evaluations x (4.15(b)). In the ordinary signature, subtotal_p is 0 on internally infinite index types, and eval_i, single_i are 0 where the types disagree (1.3). A statement that needs legality says so.
- **Terminology.** "Length category at a scale" is the collection's term for the structure of 2.4, which is not assumed abelian; it is not the abelian finite-length category of VectorBundlesAndIsocrystals Layer 4. A valuation here is a valuation on a lattice in the sense of the Conventions of ContinuousRankLatticesAndFiltrationsPartIII, never a valuation of a field; the leakage D is the relative rank rel of that roadmap. "Vanishes at s" is the convention of 1.1(a), pinned by the Checks there.
- **Formal statements.** The companion Lean file imports only modules of the pinned Mathlib and Tau Ceti. It states the general form 3.23 against Mathlib alone, for the algebraic length categories of 2.22(a), where 2.7(c)–(d) and 3.12(c)–(d) are rank–nullity, modularity and the leakage identity in every algebraic length category. Its module docstring names as not statable at the pins the forms at a scale of 2.7(c)–(d) and 3.12(c)–(d), and 4.16(a), 4.17(b) and (d), 5.19(c)–(d) and 5.20(a) and (c): they need the internal types, transfer and legality that HyperfiniteLengthCategories plans and the scales and residue fields R_G that HyperfiniteLengthCategoriesPartII plans, carriers neither pinned library has. In a formalisation of the sections at a scale, the signature is an explicit parameter, with no default, and no definition rests on a proof left open: the ordinary signature (1.3), the product object (4.15(b)), the map of a descending wire map (3.12(a)) and the codiagonal map (4.16(b)) need theorems, so subobject constructions use the hull of 3.9(d), and 3.13(b) and 5.20(a) stay existence statements.

## Layer 0: Relative ranks in an ordered abelian group

The dimension of 2.7 takes values in R, not in ℝ. This layer reads the laws of relative rank for isotone and positive valuations with values in any linearly ordered abelian group, so that 2.8 can apply them to dimensions.

### 0.21 Isotone and positive valuations with values in an ordered abelian group

Let Γ be a linearly ordered abelian group (Mathlib `LinearOrder`, `AddCommGroup`, `IsOrderedAddMonoid`) and val : L → Γ a function on a lattice L. Read the definitions of the Conventions of ContinuousRankLatticesAndFiltrationsPartIII with Γ in place of ℝ: the modular law (V1), monotonicity (V2), isotone and positive valuations, the relative rank rel(a, b) = val(a) − val(a ⊓ b) and the rank distance rd(a, b) = val(a ⊔ b) − val(a ⊓ b), both in Γ, with 2·x = x + x and |x| = max(x, −x).

**Statement.** The identities and inequalities of ContinuousRankLatticesAndFiltrationsPartIII §§2.1, 2.2(a)–(f), (h), (i) and 2.3, and of its §§3.1(a)–(b) and 3.2, hold for such val, read as follows:

- in 2.2(b): rd ≥ 0, rd(a, a) = 0, symmetry and the triangle inequality;
- in 2.2(e): the inequality rd(a ⊓ a′, b ⊓ b′) + rd(a ⊔ a′, b ⊔ b′) ≤ rd(a, b) + rd(a′, b′);
- in 2.2(f): the three inequalities |val(a) − val(b)| ≤ rd(a, b), rd(u ⊓ a, u ⊓ b) ≤ rd(a, b) and rd(u ⊔ a, u ⊔ b) ≤ rd(a, b);
- in 2.2(h): val′ with values in the same Γ;
- in 2.2(i): k ∈ Γ;
- in 3.1(a)–(b) and 3.2: for val with (V1) and strictly increasing.

The reading does not cover 2.2(g), the topological sentences of 2.2(e)–(f) (the topological lattice and the Lipschitz property), 3.1(c) or 3.3: these are about limits, Lipschitz maps, completeness and the separation quotient.

This section belongs with the Conventions of ContinuousRankLatticesAndFiltrationsPartIII, whose clauses it reads in Γ; that roadmap states them for real values.

Route (T1). The routes written in ContinuousRankLatticesAndFiltrationsPartIII §§2.1–2.3, 3.1 and 3.2 for these clauses use only (V1), (V2), strict increase where it is assumed, finite induction and the laws of an ordered abelian group, and they read in Γ with one change. There, the last two inequalities of 2.2(f) are routed through its §1.1(a) and real powers. In Γ, 2.2(e) at (a, b, a′, b′) = (u, u, a, b) gives rd(u ⊓ a, u ⊓ b) + rd(u ⊔ a, u ⊔ b) ≤ rd(u, u) + rd(a, b) = rd(a, b), and both terms on the left are ≥ 0 by 2.2(b). In 3.1(a), a ≤ b with val(b) ≤ val(a) forces a = b because a < b would give val(a) < val(b).

*Needs:* ContinuousRankLatticesAndFiltrationsPartIII §§2.1, 2.2, 2.3, 3.1 and 3.2; Mathlib `Lattice`, `LinearOrder`, `IsOrderedAddMonoid`.

Locators: written here, as the reading in Γ of the Conventions of ContinuousRankLatticesAndFiltrationsPartIII, with the route above. OAI26lib RC/HX/Leak.lean proves the consequences 2.8(a)–(b) for zones directly.

*Status:* T1.

**Checks.**

- *Non-archimedean values.* Take Γ = ℤ × ℤ ordered lexicographically and the chain 0 < a < b with val = (0, 0), (0, 1), (1, 0). On a chain (V1) always holds, and val is strictly increasing. Then rel(b, a) = (1, −1) > 0 and rel(a, b) = 0, as 3.1(b) says for a ≤ b with b ≰ a. The triangle equality 2.2(c) at the triple (0, a, b) reads rd(0, a) + rd(a, b) = (0, 1) + (1, −1) = (1, 0) = rd(0, b). No integer multiple n·rd(0, a) = (0, n) reaches rd(0, b), so Γ is not archimedean and no real-valued metric argument applies; the reading in Γ is needed.
- *The two lattice bounds of 2.2(f), attained.* In the subspaces of 𝔽₂² with the dimension (Γ = ℤ), take u = a = ℓ₁ and b = ℓ₂, two distinct lines. Then 2.2(e) at (u, u, a, b) reads rd(ℓ₁, 0) + rd(ℓ₁, 𝔽₂²) = 1 + 1 ≤ rd(ℓ₁, ℓ₁) + rd(ℓ₁, ℓ₂) = 0 + 2, an equality, and each of the two bounds rd(u ⊓ a, u ⊓ b) = 1 ≤ 2 and rd(u ⊔ a, u ⊔ b) = 1 ≤ 2 is strict.

### Examples

Chains with values in ℤ × ℤ ordered lexicographically. The subspaces of 𝔽₂² and of K² with the dimension. The zones of a wire of a length category, with values in R (2.7).

### Dependencies

0.21 uses ContinuousRankLatticesAndFiltrationsPartIII §§2.1, 2.2, 2.3, 3.1 and 3.2, read in Γ.

## Layer 1: Precisions and signatures

This layer fixes the precisions at which inclusions are tested, the precision orders that record such tests, and the signatures: the wires and arrows on which a length category is built, with the ordinary signature of internal abelian groups.

### 1.1 Precisions

(a) A *precision* s at G is a scale s.q ≤ G together with a unit s.u ∈ R with s.u > 0 (by default 1). The precision ⊤ = (G, 1) is the finest. An element x ∈ R *vanishes at* s if val x ≺_(v(s.q)) val s.u (HyperfiniteLengthCategoriesPartII §§1.1(a), 1.2(d) and 2.6(a)); equivalently, val(x/s.u) is s.q-tiny. An element x vanishes at ⊤ if and only if x = 0.

(b) v(s.q) is G-moderate, and every s.q-small internal type is G-small. This is cited from HyperfiniteLengthCategoriesPartII §§1.2(c)–(d) and 4.12(a), since s.q ≤ G.

(c) A *precision order* on a partial order L is a family of relations u ⊆[s] v, one for each precision s, such that u ⊆[⊤] v holds if and only if u ≤ v, u ≤ v implies u ⊆[s] v, and each ⊆[s] is transitive. Write u ≡[s] v when u ⊆[s] v and v ⊆[s] u. Then ⊆[s] is a preorder that composes on both sides with ≤ and with ≡[s], ≡[s] is an equivalence relation, and ≡[⊤] is equality.

Route.
- (a) R is a subfield of ℝˢ (HyperfiniteLengthCategoriesPartII §§2.5(a) and 2.6(a)), so val(x/s.u) = val x/val s.u. Since v(s.q) ≥ 2 (HyperfiniteLengthCategoriesPartII §1.2(b)), val x ≺_(v(s.q)) val s.u says that val s.u > v(s.q)^n·|val x| for every standard n, that is |val x/val s.u| < v(s.q)^(−n) for every standard n: val(x/s.u) is s.q-tiny. At ⊤ this says that val x is G-tiny, and an element of R with G-tiny value is 0, because distinct elements of R differ by an amount that is not tiny (HyperfiniteLengthCategoriesPartII §2.6(a)).
- (b) is cited.
- (c) Reflexivity comes from u ≤ u. Composition with ≤ is transitivity after the second law. ≡[⊤] is equality by antisymmetry of ≤.

*Needs:* HyperfiniteLengthCategoriesPartII 1.1; HyperfiniteLengthCategoriesPartII 1.2; HyperfiniteLengthCategoriesPartII 2.5; HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartII 4.12; Mathlib `PartialOrder`.

Locators: OAI26lib RC/HX/Obs.lean (Obs, Obs.Vanish, Obs.vanish_iff, vanish_top, Obs.small) and RC/HX/ObsOrder.lean (ObsOrder, LeAt, EqAt, leAt_top, eqAt_top, LeAt.of_le, LeAt.trans, EqAt.trans and the Trans instances). OAI26TSF Definition 7.13 (p. 137) instead moves lengths to a coarser scale with a power gap; the library keeps one category and tests vanishing at every s.q ≤ G with a unit.

*Status:* definitions; (a) and (c) T1; (b) cited.

**Checks.**

- *Zero vanishes everywhere: the direction of ≺.* val 0 = 0 ≺_g val s.u for every g, because s.u > 0. So 0 vanishes at every precision, which axiom (D) of 2.4 below requires at U = V. With the relation reversed, val s.u ≺ val x, the element 0 would vanish at no precision, since 0 > v(s.q)^n·val s.u fails for every standard n, and (D) would fail at U = V.
- *One does not vanish at ⊤.* val 1 = 1 is not G-tiny, as 1 > v(G)^(−1) with v(G) ≥ 2. So 1 does not vanish at ⊤, in accordance with (a).
- *Two extreme precision orders.* On any partial order, ⊆[s] = ≤ for every s is a precision order. So is ⊆[⊤] = ≤ together with ⊆[s] = all pairs for s ≠ ⊤ (the precision (G, 2) differs from ⊤). In the second, ≡[s] identifies every two elements at s ≠ ⊤; so ≡[s] need not be equality away from ⊤, and the laws do not force ⊆[s] to be ≤.

### 1.2 Signatures

(a) *Knobs* consist of:
- a type of wires; for wires A and B an abelian group Arr(A, B) of arrows; a predicate "arity" on index types;
- laws coding wires and arrows into the spaces of tagged internal values (HyperfiniteLengthCategories §§3.6(d) and 4.10(a)), every wire and every arrow being legal;
- a product wire A × B; the identity id_A, composition g∘f, the pairing ⟨f, g⟩ : D → A × B of f : D → A and g : D → B, the projections fst : A × B → A and snd : A × B → B, and the injections inl : A → A × B and inr : B → A × B;
- for an index type I and W : I → wires: a product wire ΠW; tuple, sending a family of arrows f_i : A → W i to an arrow A → ΠW; eval_i : ΠW → W i; diag : A → Π_I A, Π_I A being the product of the constant family; single_i : W i → ΠW; and, for an internal predicate p on I, subtotal_p : Π_I A → A.

The derived operations are f × g = ⟨f∘fst, g∘snd⟩, swap = ⟨snd, fst⟩, add = fst + snd and sub = fst − snd on A × A, block(f) = tuple(i ↦ f_i∘eval_i) for arrows f_i : W i → Z i, and codiag = subtotal over all of I.

(b) The knobs are *coherent* if the following hold.
- 0, +, − and subtraction of arrows, the product, identity, composition, pairing, fst, snd, inl and inr are legal; Π, tuple, eval, diag, single and subtotal are legal as functions of the arity I.
- fst∘inl = id, fst∘inr = 0, snd∘inl = 0, snd∘inr = id, inl∘fst + inr∘snd = id, fst∘⟨f, g⟩ = f and snd∘⟨f, g⟩ = g.
- For every arity I: eval_i∘diag = id; subtotal_∅ = 0; subtotal_(p+i) = eval_i + subtotal_p for i ∉ p; eval_i∘tuple(f) = f_i for legal W and f; eval_i∘single_i = id and eval_j∘single_i = 0 for j ≠ i, for legal W; codiag∘single_i = id; and f∘codiag = codiag∘block(i ↦ f) for every arrow f.

For coherent knobs, ×, swap, add, sub, block and codiag are legal.

(c) A *signature at G* is a coherent set of knobs in which every G-small index type is an arity.

Coherence asks neither associativity nor bilinearity of composition: a length category uses composition only through its action on pins, (g∘f)x = g(fx) (2.4(iii)).

Route (T1). (b) The derived operations are composites of legal operations (HyperfiniteLengthCategories §4.9(d)).

*Needs:* HyperfiniteLengthCategories 3.6; HyperfiniteLengthCategories 4.9; HyperfiniteLengthCategories 4.10; HyperfiniteLengthCategoriesPartII 2.7; Mathlib `AddCommGroup`.

Locators: OAI26lib RC/HX/Signature.lean (Knobs, Knobs.Ar, Knobs.Coherent, Knobs.legal_Arr_prod, Knobs.legal_swap, Knobs.legal_add, Knobs.legal_sub, Knobs.legal_block, Knobs.legal_codiag, Sig).

*Status:* definitions; (b) T1.

**Checks.**

- *The zero knobs.* Take one wire 0 with Arr(0, 0) = 0, 0 × 0 = 0 and ΠW = 0 for every I. Every identity of (b) reads 0 = 0, so coherence holds and forces no wire to be nonzero.
- *subtotal, and a plausible wrong rule.* Take knobs whose wires are abelian groups and whose arrows are homomorphisms, with A = ℤ, I = [2], Π_I A = ℤ², eval_i and single_i the coordinate projections and injections, and subtotal_p(x) = Σ_(j∈p) x_j. For p the predicate {0}, subtotal_p(x_0, x_1) = x_0 and codiag(x_0, x_1) = x_0 + x_1, and subtotal_(p+1) = eval_1 + subtotal_p reads x_0 + x_1 = x_1 + x_0. The rule subtotal_(p+i) = subtotal_p would give codiag = subtotal_∅ = 0, contradicting codiag∘single_0 = id.

### 1.3 The ordinary signature

A *standard wire* is a type with an abelian group structure. The *ordinary wires* are the internal standard wires: the elements of the standard internal type of the type of standard wires (HyperfiniteLengthCategories §2.4(c)), the carrier of A being the internal type of its elements with the transferred group laws. Arr(A, B) is the internal type of additive homomorphisms, acting by transferred evaluation. The *ordinary knobs* are these, with:
- arity = testable (HyperfiniteLengthCategories §3.8(b));
- ×, identity, composition, pairing, fst, snd, inl and inr the transfers (HyperfiniteLengthCategories §2.5) of the product group and of Mathlib's `AddMonoidHom.id`, `AddMonoidHom.comp`, `AddMonoidHom.prod`, `AddMonoidHom.fst`, `AddMonoidHom.snd`, `AddMonoidHom.inl` and `AddMonoidHom.inr`;
- ΠW the transfer of the product of the internal family packed from W (meaningful for internal W);
- eval_i and single_i the transfers of evaluation and of the coordinate injection (`AddMonoidHom.single`), and 0 where the types disagree;
- diag the transfer of x ↦ the constant family, and tuple the transfer of the product homomorphism `AddMonoidHom.pi` of the packed family;
- subtotal_p the transfer of x ↦ Σ_(j∈p) x_j on finite index types (`Finset.sum`), and 0 on infinite ones.

(a) For testable I the identities of 1.2(b) hold: those with families for legal W and f, those without families for internally finite I, and every testable type is internally finite (HyperfiniteLengthCategories §3.8(b)). Moreover eval_i∘block(f) = f_i∘eval_i for legal W, Z and f. All the operations are legal, and the ordinary knobs are coherent.

(b) The *ordinary signature at G* consists of the ordinary knobs. It is a signature at G, since a G-small type is testable (HyperfiniteLengthCategoriesPartII §2.7(d)).

Route (T2). The library's steps, in order:
- *Identities without families.* Each is Mathlib's identity for ordinary groups (`AddMonoidHom.fst`, `AddMonoidHom.snd`, `AddMonoidHom.inl`, `AddMonoidHom.inr`, `AddMonoidHom.prod`; `Finset.sum` over a finite index for subtotal and codiag), carried by transfer (HyperfiniteLengthCategories §2.5); internal finiteness of I gives the finite index.
- *Identities with families.* A legal W over the testable I is an internal map (HyperfiniteLengthCategories §4.10(c)), a legal f is the evaluation of an internal section (HyperfiniteLengthCategories §4.12(c)), and the pack of an internal map is that map (HyperfiniteLengthCategories §4.12(a)). For an ordinary family (P_i) of groups, the evaluation at i tested against the group P_i, the coordinate injection tested against P_i, and the tuple of the tagged homomorphisms (A →+ P_i, f_i) are Mathlib's evaluation, `AddMonoidHom.single` and `AddMonoidHom.pi`. The identities are then Mathlib's, carried by transfer.
- *Legality.* An operation given by ★ from its arguments preserves plots (HyperfiniteLengthCategories §4.11(a)). For Π, eval, tuple, single and block, the packed families of W and of i ↦ box(f_i) are plots when W and f are, over testable I (HyperfiniteLengthCategories §4.12(b)).

*Needs:* 1.2; HyperfiniteLengthCategories 2.4; HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategories 3.6; HyperfiniteLengthCategories 3.8; HyperfiniteLengthCategories 4.10; HyperfiniteLengthCategories 4.11; HyperfiniteLengthCategories 4.12; HyperfiniteLengthCategoriesPartII 2.7; Mathlib `AddMonoidHom.id`, `AddMonoidHom.comp`, `AddMonoidHom.prod`, `AddMonoidHom.fst`, `AddMonoidHom.snd`, `AddMonoidHom.inl`, `AddMonoidHom.inr`, `AddMonoidHom.single`, `AddMonoidHom.pi`, `Finset.sum`.

Locators: OAI26lib RC/HX/Wire.lean (StdWire, Wire, Wire.Arr, stdEval, stdTuple, stdSingle, stdSubtotal, ordinary, Wire.subtotal_empty, Wire.subtotal_plus, Wire.eval_tuple, Wire.eval_block, Wire.eval_single_self, Wire.eval_single_of_ne, Wire.codiag_single, Wire.comp_codiag, the instance of ordinary.Coherent, ordinarySig).

*Status:* T2.

**Checks.**

- *Why the arities are testable.* The internal type ℕˢ is not internally finite, so on it subtotal_p = 0 for every p, and subtotal_(∅+0) = eval_0 + subtotal_∅ would read 0 = eval_0, false on the ordinary wire of ℤ. So the ordinary knobs are not coherent with every internal type as an arity; testable types are internally finite, and for them the identity holds.
- *Single and evaluation.* For I = [2] and W = (ℤ, ℤ/2ℤ), eval_0∘single_0 is the identity of the ordinary wire of ℤ and eval_1∘single_0 = 0, as 1.2(b) asks for j ≠ i.

### Examples

The ordinary signature at G, whose wires are the internal abelian groups and whose arities are the testable types. The zero knobs. The precisions (s.q, u) with s.q ≤ G and u > 0 in R.

### Dependencies

1.1 uses HyperfiniteLengthCategoriesPartII 1.1; HyperfiniteLengthCategoriesPartII 1.2; HyperfiniteLengthCategoriesPartII 2.5; HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartII 4.12. 1.2 uses HyperfiniteLengthCategories 3.6; HyperfiniteLengthCategories 4.9; HyperfiniteLengthCategories 4.10; HyperfiniteLengthCategoriesPartII 2.7. 1.3 uses 1.2, the transfer and legality calculus of HyperfiniteLengthCategories 2.4; HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategories 3.6; HyperfiniteLengthCategories 3.8; HyperfiniteLengthCategories 4.10; HyperfiniteLengthCategories 4.11; HyperfiniteLengthCategories 4.12, and HyperfiniteLengthCategoriesPartII 2.7.

## Layer 2: Length categories at a scale and the calculus of zones

This layer states the axioms of a length category at a scale and derives from them the calculus of zones: their lattice, detection of inclusions by vanishing lengths, rank–nullity for zones, the modular law and the laws of leakage. It ends with the algebraic length categories, which keep only the axioms this calculus uses; 3.23 proves that the calculus of this layer and the next holds in all of them.

### 2.4 Length categories at a scale

**Definition.** A *length category* C at G with signature kx (by default the ordinary signature of 1.3) consists of:
- (i) for each precision s and wire A, an abelian group Pin_s(A), the *pins* of A at s;
- (ii) for each wire A, a type of *zones* of A; for each zone U and precision s, a subgroup of Pin_s(A), the *elements of U at s* (written x ∈_s U); and for each zone U a *length* len U ∈ R;
- (iii) an action of arrows on pins, x ↦ f x from Pin_s(A) to Pin_s(B) for f ∈ Arr(A, B), additive in x and in f, with id x = x and (g∘f) x = g(f x);

subject to the following axioms. Write U ⊆ V at s when every element of U at s is an element of V at s.
- (E) Zones with the same elements at ⊤ are equal.
- (M) If U ⊆ V at ⊤, then len U ≤ len V.
- (D) If U ⊆ V at ⊤, then for every precision s: V ⊆ U at s if and only if len V − len U vanishes at s (1.1(a)).
- (Z) For zones U of A and V of B and an arrow f : A → B there are zones ⊥_A of A, f(U) of B, ker(U, f) of A and U × V of A × B whose elements at every s are, respectively: 0; the f x with x ∈_s U; the x ∈_s U with f x = 0; the z with fst z ∈_s U and snd z ∈_s V.
- (RN) len ker(U, f) + len f(U) = len U.
- (L) There are spaces of pins at s and of zones, with laws coding pins and zones into them (HyperfiniteLengthCategories §4.9), every pin and every zone being legal; 0 and + on pins, the action, len, ⊥, image, ker and × are legal.
- (LI) Over a probe I (HyperfiniteLengthCategories §3.8(b)): for legal families A, B of wires, zones U_i of A_i, arrows f_i : A_i → B_i and pins y_i ∈_s f_i(U_i), there is a legal family of pins x_i ∈_s U_i with f_i x_i = y_i.
- (T) For s.q-small I and A : I → wires, there is a legal map tuple from families (x_i ∈ Pin_s(A_i)) to Pin_s(ΠA), with eval_i(tuple x) = x_i for legal A and x, and pins of ΠA with equal evaluations are equal (A legal). For G-small I there is a legal product zone ΠU of ΠA for zones U_i of A_i, with z ∈_s ΠU if and only if eval_i z ∈_s U_i for every i, when I is s.q-small and G-small and A and U are legal.
- (O) A predicate on families of zones over internal types of level 3 (the level of probes), true by default.

No map between pins at different precisions is given. No statement of this roadmap uses (O), so each holds for every value of it.

Locators: OAI26lib RC/HX/Basic.lean, the structure HX: its fields ext (E), length_mono (M), detect (D), botZone, imageZone, cutZone, prodZone with repr_bot, repr_image, repr_cut, repr_prod (Z), rank_length (RN), pinSpace, zoneSpace, the laws and the legal_ fields (L), lift_image (LI), tuple, piZone, tuple_eval, tuple_ext, repr_pi (T), and rplot (O). OAI26TSF Definition 7.10 (p. 132) and §7.3.5 with Definitions 7.13, 7.15 and Lemma 7.16 (pp. 136–137) differ as follows. The manuscript takes a small abelian category with a nonnegative length additive on short exact sequences; the library takes wires, pins and zones with (RN), and derives the abelian structure of subquotients (Layer 3). The manuscript takes legal families as an exact abelian subcategory of the product; the library takes laws into spaces of plots with (LI). The manuscript takes the length of a sum over short fibres as an axiom; the library takes only (T), the length of a product being 4.17. The manuscript makes length strict by a Serre quotient (Definition 7.15, and Lemma 7.16, which the manuscript states); the library has no quotient category and tests at every precision by (D). The pseudofunctor form after Definition 7.10 is the manuscript's only.

*Needs:* 1.1; 1.2; 1.3 (for the default signature only); HyperfiniteLengthCategories 3.6; HyperfiniteLengthCategories 3.8; HyperfiniteLengthCategories 4.9; HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartII 2.7; HyperfiniteLengthCategoriesPartII 4.12; Mathlib `AddCommGroup`, `AddSubgroup`.

*Status:* definitions (T1).

**Checks.**

- *Strict length at ⊤.* (D) at s = ⊤ with 1.1(a): if U ⊆ V at ⊤ and len U = len V, then V ⊆ U at ⊤, and U = V by (E).
- *(D) does not follow from (E), (M), (Z) and (RN).* For a field K, take the finite-dimensional K-vector spaces as wires, the linear maps as arrows, the product as A × B, one precision ⊤ with the vectors as pins, and the subspaces as zones with their vectors as elements, but with len ≡ 0. Zero, images, kernels and products of subspaces are subspaces, so (E), (M), (Z) and (RN) (0 + 0 = 0) hold. But (D) fails for the zones U = 0 ⊆ V = K² of the wire K²: len V − len U = 0 vanishes at ⊤ while V ⊄ U. With len the dimension, (D) holds, a subspace of V of the dimension of V being V; that is the instance 2.22(c) below.

### 2.5 Pins

From here on C is a length category at G with signature kx.

(a) f 0 = 0, 0 x = 0, f(−x) = −f x, (−f) x = −f x, f(x − y) = f x − f y and (f − g) x = f x − g x. Negation on pins is legal.

(b) On A × B: fst z, snd z and pair(x, y) = inl x + inr y are legal; fst pair(x, y) = x, snd pair(x, y) = y and pair(fst z, snd z) = z, so the pins of A × B are determined by fst and snd. Moreover ⟨f, g⟩ x = pair(f x, g x), (f × g) z = pair(f(fst z), g(snd z)), swap z = pair(snd z, fst z), inl x = pair(x, 0), add z = fst z + snd z and sub z = fst z − snd z.

(c) For an index type I, eval_i x is legal in (I, i, x) over arities. For s.q-small I and legal W, put pi(p) = tuple(p). Then eval_i pi(p) = p_i for legal p, pins with equal evaluations are equal, pi(i ↦ eval_i x) = x and pi(0) = 0. For G-small I and legal families: eval_i(tuple(f) x) = f_i x, eval_i(block(f) x) = f_i(eval_i x), eval_i(single_i x) = x, and eval_j(single_i x) = 0 for j ≠ i.

(d) For s.q-small I and x : I → Pin_s(A), put Σ_i x_i = codiag(pi x); it is legal. Σ 0 = 0; for legal families Σ is additive and commutes with negation and subtraction; and f(Σ x_i) = Σ f x_i for legal x, in particular for f = fst and f = snd.

Route (T1).
- (a) The action is additive in both arguments.
- (b) The identities of 1.2(b) with (g∘f) x = g(f x): z = id z = (inl∘fst + inr∘snd) z = pair(fst z, snd z), and fst pair(x, y) = (fst∘inl) x + (fst∘inr) y = x.
- (c) (T) and the identities eval∘tuple and eval∘single of 1.2(b); an s.q-small type is G-small (1.1(b)), hence an arity.
- (d) By (c) and f∘codiag = codiag∘block(i ↦ f): block(f)(pi x) and pi(i ↦ f x_i) have the same evaluations, so they are equal by (T).

*Needs:* 1.1; 1.2; 2.4; HyperfiniteLengthCategories 4.9; HyperfiniteLengthCategories 4.11.

Locators: OAI26lib RC/HX/Pin.lean (act_zero, act_zero_map, act_neg, act_neg_map, act_sub, act_sub_map, Pin.fst, Pin.snd, Pin.pair, Pin.fst_pair, Pin.snd_pair, Pin.eta, Pin.ext, Pin.act_pair, Pin.act_prod, Pin.act_swap, Pin.act_inl, Pin.act_wireAdd, Pin.act_wireSub); RC/HX/Pi.lean (Pin.eval, Pin.pi, Pin.eval_pi, Pin.pi_ext, Pin.pi_eta, Pin.pi_zero); RC/HX/WirePi.lean (Pin.eval_act_tuple, Pin.eval_act_block, Pin.eval_act_single_self, Pin.eval_act_single_of_ne, Pin.act_sum, Pin.fst_sum, Pin.snd_sum); RC/HX/Codiag.lean (Pin.sum, Pin.sum_zero, Pin.sum_add, Pin.sum_neg, Pin.sum_sub).

*Status:* T1.

**Checks.**

- *The empty index.* For I empty (s.q-small), any two pins of Π_I A have the same, empty, family of evaluations, so Π_I A has the single pin 0 by (T), and Σ over I is 0.
- *A one-point index.* For I = {i}, pi(x) = single_i(x_i), both having the evaluation x_i at i, so Σ x = codiag(single_i x_i) = x_i by codiag∘single_i = id.

### 2.6 Zones and their lattice

For zones U, V of A and an arrow f : A → B:

(a) U ≤ V if every element of U at every s is an element of V at s; equivalently, at ⊤. This is a partial order with least element ⊥, whose elements are 0.

(b) U ⊓ V = fst(ker(U × V, sub)) and U ⊔ V = add(U × V): at every s, x ∈_s U ⊓ V if and only if x ∈_s U and x ∈_s V, and x ∈_s U ⊔ V if and only if x = y + z with y ∈_s U and z ∈_s V. The zones of A form a lattice (Mathlib `Lattice`), and ⊓ and ⊔ are legal.

(c) U ⊆[s] V means that the elements of U at s lie in V. This is a precision order (1.1(c)), and U ≡[s] V holds if and only if U and V have the same elements at s.

(d) where(U, f, V) = fst(ker(U × V, f∘fst − snd)) has as elements at s the x ∈_s U with f x ∈_s V; it is legal.

(e) f(U) ≤ V if and only if f x ∈ V for every x ∈ U at ⊤; the image is monotone; fst(U × V) = U, snd(U × V) = V, f(⊥) = ⊥ and ker(⊥, f) = ⊥. Write dim U = len U; dim is legal.

Route (T1). The memberships of (Z) and 2.5(b) give (b), (d) and (e): the pins of A × A are determined by fst and snd, so ker(U × V, sub) consists of the pairs (x, x) with x in both. For (a): if U ⊆ V at ⊤, then U ⊓ V and U have the same elements at ⊤ by (b), so U ⊓ V = U by (E), and the elements of U at every s are elements of V. Antisymmetry is (E).

*Needs:* 1.1; 2.4; 2.5; 2.22 (for the second Check only); Mathlib `Lattice`.

Locators: OAI26lib RC/HX/Zone.lean (Zone.contains, Zone.ext, the PartialOrder and Lattice instances, Zone.mem_bot, Zone.image, Zone.ker, Zone.prod, Zone.mem_image, Zone.mem_ker, Zone.mem_prod, Zone.mem_inf, Zone.mem_sup, Zone.le_iff, the ObsOrder instance, Zone.leAt_iff, Zone.eqAt_iff, Zone.dim, Zone.whereIn, Zone.mem_whereIn); RC/HX/ZoneDim.lean (Zone.image_bot, Zone.ker_bot, Zone.image_le_iff, Zone.image_mono, Zone.prod_image_fst, Zone.prod_image_snd).

*Status:* T1.

**Checks.**

- *where with the identity.* where(U, id, V) has the elements x ∈ U with x ∈ V, the same as U ⊓ V at every s; so where(U, id, V) = U ⊓ V by (E), as (b) and (d) together require.
- *The order is tested at ⊤.* In the graded pairs of 2.22(d), the zone (0, K) of the wire (0, K) and ⊥ have the same elements at the coarse precision c (only 0) but not at ⊤. Testing ≤ at c would identify them.

### 2.7 Detection, length, rank–nullity and modularity for zones

For zones U, V of A and f : A → B, put D(U, V) = dim U − dim(U ⊓ V), the *leakage* of U into V; it is legal.

(a) U ⊆[s] V if and only if D(U, V) vanishes at s; D(U, V) = 0 if and only if U ≤ V.

(b) dim is monotone; U ≤ V and dim V ≤ dim U give U = V; D ≥ 0; dim ⊥ = 0; dim ≥ 0; and dim U = 0 if and only if U = ⊥.

(c) dim ker(U, f) + dim f(U) = dim U; dim f(U) ≤ dim U, with equality if f x = 0 forces x = 0 for x ∈ U at ⊤; and dim(U × V) = dim U + dim V.

(d) dim(U ⊓ V) + dim(U ⊔ V) = dim U + dim V; D(U, V) = dim(U ⊔ V) − dim V; and the zones of A form a modular lattice (Mathlib `IsModularLattice`).

(e) dim where(U, f, V) = dim U − D(f(U), V).

Route (T1).
- (a) U ⊓ V ⊆ U at ⊤, so (D) for this pair says: U ⊆ U ⊓ V at s if and only if D(U, V) vanishes at s; the left side is U ⊆[s] V by 2.6(b). At ⊤ use 1.1(a).
- (b) Monotonicity is (M). If U ≤ V and dim V ≤ dim U, then V ⊓ U = U and D(V, U) = dim V − dim U ≤ 0; as D ≥ 0 by (M), D(V, U) = 0 and V ≤ U by (a). (RN) for (⊥, id) gives 2 dim ⊥ = dim ⊥.
- (c) (RN). If f is injective on U, ker(U, f) = ⊥. For U × V, (RN) with snd has image V and kernel the pairs (x, 0), which fst carries injectively onto U.
- (d) (RN) with add on U × V: the image is U ⊔ V and the kernel consists of the pairs (x, −x) with x ∈ U ⊓ V, which fst carries injectively onto U ⊓ V; then (c). The modular law holds elementwise: for U ≤ W and a ∈ (U ⊔ V) ⊓ W, write a = x + y with x ∈ U ⊆ W; then y = a − x ∈ V ⊓ W.
- (e) where(U, f, V) has image f(U) ⊓ V and kernel ker(U, f); apply (RN) twice.

By (b) and (d), dim is a strictly increasing modular function with values in R on the zones of A: a positive valuation in the sense of the Conventions of ContinuousRankLatticesAndFiltrationsPartIII, read in R by 0.21, with relative rank D.

*Needs:* 0.21; 1.1; 2.4; 2.6; 2.22 (for the Checks only); Mathlib `IsModularLattice`.

Locators: OAI26lib RC/HX/ZoneDim.lean (Zone.leak, Zone.leAt_iff_vanish, Zone.leak_eq_zero, Zone.dim_mono, Zone.eq_of_le_of_dim_ge, Zone.leak_nonneg, Zone.dim_ker_add_image, Zone.dim_bot, Zone.dim_nonneg, Zone.dim_eq_zero, Zone.dim_image_le, Zone.dim_image_of_inj, Zone.dim_prod, Zone.dim_inf_add_sup, Zone.leak_eq, the IsModularLattice instance, Zone.dim_whereIn). OAI26TSF Definition 5.1 (p. 73) defines the leakage as the length of the image of U in A/V, the same quantity since length is modular.

Comparison: DimensionModulesAndDefinableSubspaces §§3.4, 4.1 and 4.6 state, for strict calculi with real values over a commutative ring, the Galois connection of image and preimage, modularity of the value and rank–nullity. Its axioms are of another form (finite arities with matrices over a ring, where these have wires with abstract arrow groups, values in R and elements at every precision), and its order of derivation is the reverse: it takes val(tA + B) + val(A ∩ t⁻¹B) = val A + val B as an axiom (its §1.1, (P6)) and derives rank–nullity, while here rank–nullity is the axiom (RN) and the modular law is derived. No section of that roadmap is applied to a length category.

*Status:* T1.

**Checks.**

- *Lines in a plane.* In the subspaces of K² with the dimension (2.22(c)), let U and V be distinct lines. Then dim(U ⊓ V) + dim(U ⊔ V) = 0 + 2 = 1 + 1, and D(U, V) = 1 − 0 = 1 = dim(U ⊔ V) − dim V = 2 − 1.
- *Leakage is not symmetric.* For a line U and V = K², D(U, V) = 0 since U ≤ V, while D(V, U) = 2 − 1 = 1. So (a) reads the arguments in order: D(U, V) = 0 says U ≤ V, not V ≤ U.
- *Equality in (c) needs injectivity on U.* For the first projection f : K² → K and U = K², dim f(U) = 1 < 2 = dim U, and ker(U, f) is a line: 1 + 1 = 2.
- *(a) at a coarse precision.* In the graded pairs of 2.22(d), D((0, K), ⊥) = (0, 1) lies in N_c, so (0, K) ⊆[c] ⊥, while (0, K) ≰ ⊥ since D ≠ 0.

### 2.8 Leakage of zones

For zones U, V, W, Z of A:

(a) D(⊥, U) = 0, D(U, ⊥) = dim U and D(U, U) = 0; D is increasing in its first and decreasing in its second argument; D(U, V) ≤ dim U; and dim U ≤ dim V + D(U, V).

(b) D(U, V ⊓ W) = D(U, V) + D(U ⊓ V, W); D(U ⊔ V, W) = D(U, V ⊔ W) + D(V, W); D(U, W) ≤ D(U, V) + D(V, W); D(U ⊓ V, W ⊓ Z) ≤ D(U, W) + D(V, Z); and D(U ⊔ V, W ⊔ Z) ≤ D(U, W) + D(V, Z).

(c) For zones U, W of A and V, Z of B: D(U × V, W × Z) = D(U, W) + D(V, Z).

(d) For zones P, Q of B and R of E and arrows f : E → A and g : E → B with U ≤ f(R) and g(R) ≤ P, such that f x ∈ V for every x ∈ R at ⊤ with g x ∈ Q: D(U, V) ≤ D(P, Q).

(e) For an arrow f : A → B: D(f(U), f(V)) ≤ D(U, V).

Route (T1).
- (a), (b) By 2.7, dim is a positive valuation with values in R, and D is its relative rank. Read in R by 0.21, ContinuousRankLatticesAndFiltrationsPartIII §2.1(b) gives D(⊥, U) = D(U, U) = 0 and, with dim ⊥ = 0, D(U, ⊥) = dim U; its §2.1(e) gives the monotonicity; its §2.3(a) gives D(U, V) ≤ dim U; and its §2.1(b) with (M) gives dim U ≤ dim V + D(U, V). The identity for D(U, V ⊓ W) is the definition. For D(U ⊔ V, W): by 2.7(d), D(U ⊔ V, W) = dim(U ⊔ V ⊔ W) − dim W; split at dim(V ⊔ W). The triangle inequality is its §2.1(d). Each of the last two inequalities is its §2.1(h), the other term being ≥ 0.
- (c) (U × V) ⊓ (W × Z) = (U ⊓ W) × (V ⊓ Z), elementwise at ⊤ and then by (E); and 2.7(c).
- (d) By (a), D(U, V) ≤ D(f(R), V) and D(g(R), Q) ≤ D(P, Q). By 2.7(e), D(f(R), V) = dim R − dim where(R, f, V) and D(g(R), Q) = dim R − dim where(R, g, Q), and where(R, g, Q) ≤ where(R, f, V) by the hypothesis.
- (e) (d) with E = A, R = U, g = id, P = U, Q = V and f(V) in place of V.

*Needs:* 0.21; 2.6; 2.7; ContinuousRankLatticesAndFiltrationsPartIII §§2.1 and 2.3.

Locators: OAI26lib RC/HX/Leak.lean (Zone.bot_leak, Zone.leak_bot, Zone.leak_self, Zone.leak_mono_left, Zone.leak_anti_right, Zone.leak_le_dim, Zone.dim_le_add_leak, Zone.leak_inf, Zone.sup_leak, Zone.leak_triangle, Zone.leak_inf_le, Zone.leak_sup_le, Zone.leak_prod, Zone.leak_le, Zone.leak_image_le). OAI26TSF, after Definition 5.1 (p. 73), states (e).

*Status:* T1.

**Checks.**

- *The triangle inequality, strict and attained.* For distinct lines ℓ₁, ℓ₂, ℓ₃ of 𝔽₂² with the dimension: D(ℓ₁, ℓ₂) = 1 < D(ℓ₁, ℓ₃) + D(ℓ₃, ℓ₂) = 1 + 1, while through 𝔽₂², D(ℓ₁, 𝔽₂²) + D(𝔽₂², ℓ₂) = 0 + 1 = D(ℓ₁, ℓ₂).
- *The splitting of (b).* For U = 𝔽₂², V = ℓ₁ and W = ℓ₂: D(U, V ⊓ W) = 2 − 0 = 2 and D(U, V) + D(U ⊓ V, W) = (2 − 1) + (1 − 0) = 2.
- *Images contract strictly.* For f(x, y) = (x, 0) on 𝔽₂², U the line spanned by (0, 1) and V = 0: D(U, V) = 1, while f(U) = f(V) = 0 and D(f(U), f(V)) = 0.

### 2.22 Algebraic length categories

(a) *Definition.* Fix a linearly ordered abelian group Γ, a type P with an element ⊤, and for each s ∈ P a subset N_s ⊆ Γ with N_⊤ = {0}. An *algebraic length category* over (Γ, P, N) consists of:
- wires; abelian groups Arr(A, B); identities, composition, and binary product wires A × B with pairing, fst, snd, inl and inr, satisfying the binary identities of 1.2(b): fst∘inl = id, fst∘inr = 0, snd∘inl = 0, snd∘inr = id, inl∘fst + inr∘snd = id, fst∘⟨f, g⟩ = f and snd∘⟨f, g⟩ = g;
- for each s ∈ P and wire A, an abelian group Pin_s(A) with an action of arrows as in 2.4(iii);
- for each wire, zones, each with a subgroup of elements at every s ∈ P and a length in Γ;

subject to the axioms (E), (M), (D), (Z) and (RN) of 2.4, with "len V − len U vanishes at s" read as len V − len U ∈ N_s. It has no laws and no legality, no (LI), (T) or (O), and no index types. Precision orders (1.1(c)) are read with P in place of the precisions at G.

(b) Every length category C at G with signature kx is an algebraic length category over (R, the precisions at G, N), with N_s the set of elements of R that vanish at s, once (L), (LI), (T), (O) and the knobs Π, tuple, eval, diag, single and subtotal are forgotten.

(c) *Finite-dimensional vector spaces.* For a field K: Γ = ℤ, P = {⊤}, N_⊤ = {0}; the wires are the finite-dimensional K-vector spaces, the arrows the K-linear maps, A × B the product; the pins at ⊤ are the vectors; the zones are the subspaces, with their vectors as elements and the dimension as length.

(d) *Graded pairs.* For a field K: Γ = ℤ × ℤ ordered lexicographically, P = {⊤, c}, N_⊤ = {0} and N_c = {0} × ℤ. The wires are the pairs (E, F) of finite-dimensional K-vector spaces and the arrows the pairs of linear maps, with the componentwise product. The pins at ⊤ are the pairs (e, f) ∈ E × F and the pins at c the vectors e ∈ E. The zones are the pairs (U_E ≤ E, U_F ≤ F), with elements U_E × U_F at ⊤ and U_E at c, and length (dim U_E, dim U_F).

Route (T1).
- (b) The axioms kept are those of 2.4 and the binary identities of 1.2(b); N_⊤ = {0} is 1.1(a).
- (c) (E), (M) and (Z) are properties of subspaces and linear maps. (D): for subspaces U ≤ V, V ≤ U if and only if dim U = dim V (Mathlib `Submodule.eq_of_le_of_finrank_eq`). (RN) is rank–nullity for the restriction of f to U (Mathlib `LinearMap.finrank_range_add_finrank_ker`).
- (d) Componentwise as in (c); (M) holds for the lexicographic order. At c, for U ≤ V: V_E ⊆ U_E if and only if dim V_E = dim U_E, that is, if and only if len V − len U ∈ {0} × ℤ.

*Needs:* 1.1; 1.2; 2.4; Mathlib `LinearOrder`, `IsOrderedAddMonoid`, `AddCommGroup`, `AddSubgroup`, `Submodule.eq_of_le_of_finrank_eq`, `LinearMap.finrank_range_add_finrank_ker`.

Locators: written here. It keeps the fields ext, length_mono, detect, botZone, imageZone, cutZone, prodZone, repr_bot, repr_image, repr_cut, repr_prod and rank_length of the structure HX (OAI26lib RC/HX/Basic.lean) and the binary part of Knobs.Coherent (RC/HX/Signature.lean).

*Status:* definitions; (b)–(d) T1.

**Checks.**

- *A coarse precision.* In (d), take the wire (0, K) and its zones U = (0, K) and ⊥. Then ⊥ ⊆ U at ⊤ and len U − len ⊥ = (0, 1) ∈ N_c, so by (D) U ⊆ ⊥ at c: U and ⊥ have the same elements at c (only 0), while U ≠ ⊥. So inclusion of elements at c identifies two distinct zones, as 1.1(c) allows a precision order to do away from ⊤.
- *Lengths that are not archimedean.* In (d), the zone (K, 0) of (K, 0) has length (1, 0), larger than the length (0, n) of the zone (0, Kⁿ) of (0, Kⁿ) for every n. Γ need not be archimedean, and no axiom asks it to be.

### Examples

The finite-dimensional vector spaces and the graded pairs of 2.22. In every length category: the zones ⊥ and f(U), ker(U, f), U × V, U ⊓ V, U ⊔ V and where(U, f, V) of (Z) and 2.6.

### Dependencies

2.4 uses 1.1 and 1.2, and 1.3 for its default signature, with HyperfiniteLengthCategories 3.6; HyperfiniteLengthCategories 3.8; HyperfiniteLengthCategories 4.9; HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartII 2.7; HyperfiniteLengthCategoriesPartII 4.12. 2.5 uses 1.1, 1.2 and 2.4, with HyperfiniteLengthCategories 4.9; HyperfiniteLengthCategories 4.11. 2.6 uses 1.1, 2.4 and 2.5, and 2.22 for its second Check. 2.7 uses 0.21, 1.1, 2.4 and 2.6, and 2.22 for its Checks. 2.8 uses 0.21, 2.6 and 2.7, with ContinuousRankLatticesAndFiltrationsPartIII §§2.1 and 2.3. 2.22 uses 1.1, 1.2 and 2.4.

## Layer 3: Objects and maps

This layer builds objects as subquotients of wires, with their elements and subobjects, and the maps between them as additive relations that are graphs. It proves rank–nullity on every subobject, the Galois connection of image and preimage, the criteria for injective, surjective and bijective maps, the group of automorphisms and the ring of endomorphisms, and the calculus of subobjects, quotients and leakage. It ends with 3.23: the calculus of Layers 2 and 3 holds in every algebraic length category, so the sections of these layers named there follow from it.

### 3.9 Objects, elements and subobjects

(a) An *object* X of C is a wire X.w with zones den ≤ num of X.w (a subquotient). Its elements at s form the group X_s = (num at s)/(den at s ∩ num at s); for p ∈_s num, view(p) ∈ X_s is its class, and view p = view q if and only if p − q ∈_s den. Objects are coded by (wire, num, den), all legal. A family of elements over a probe is a plot if and only if it is the view of a plot of pins; every element is legal; and 0, +, − and subtraction of elements are legal.

(b) A *subobject* U of X is a zone with den ≤ U ≤ num (all legal). An element x of X at s lies in U if x = view(p) with p ∈_s U, and view p ∈ U if and only if p ∈_s U. Subobjects are ordered by their elements at every s, equivalently at ⊤. The least subobject ⊥ = den has the single element 0, and the greatest ⊤ = num contains every element. U ⊓ V and U ⊔ V are taken zonewise; their elements are the common elements, respectively the sums. The subobjects form a bounded modular lattice (Mathlib `BoundedOrder`, `IsModularLattice`). U ⊆[s] V, defined by the elements at s, is a precision order and agrees with ⊆[s] of the zones.

(c) dim U = dim(zone of U) − dim den, and D(U, V) = dim U − dim(U ⊓ V), which equals D of the zones. U ⊆[s] V if and only if D(U, V) vanishes at s; D(U, V) = 0 if and only if U ≤ V; dim is monotone and ≥ 0, and dim U = 0 if and only if U = ⊥; U ≤ V with dim V ≤ dim U gives U = V; dim(U ⊓ V) + dim(U ⊔ V) = dim U + dim V; and D(U, V) = dim(U ⊔ V) − dim V. The dimension of X is dim X = dim ⊤ = dim num − dim den ≥ 0.

(d) For a zone Y of X.w, hull(Y) = (Y ⊓ num) ⊔ den is a subobject whose elements at s are the view(p) with p ∈_s Y and p ∈_s num.

Route (T1). U ↦ the zone of U is an order embedding of the subobjects onto the interval [den, num] of the zones, with dim shifted by dim den; so (b) and (c) follow from 2.6 and 2.7, D being unchanged by the shift, and the modular law holds elementwise as in 2.7. If view p = view q with q ∈_s U, then p − q ∈_s den ⊆ U, so p ∈_s U. The law of elements is a presented law with pins as witnesses (HyperfiniteLengthCategories §4.12(d)), which gives the plots of (a).

*Needs:* 1.1; 2.4; 2.5; 2.6; 2.7; 2.22 (for the Checks only); HyperfiniteLengthCategories 3.8; HyperfiniteLengthCategories 4.9; HyperfiniteLengthCategories 4.12; Mathlib `QuotientAddGroup.mk`, `BoundedOrder`, `IsModularLattice`.

Locators: OAI26lib RC/HX/Object.lean (Obj, the law of objects, Obj.El, Obj.view, Obj.view_eq, Obj.add_view, Obj.exists_view, the law of elements, Obj.plot_el); RC/HX/Sub.lean (Obj.Sub, Obj.Sub.zone_injective, Obj.Sub.view_mem, Obj.Sub.ext, Obj.Sub.le_iff, Obj.Sub.mem_inf, Obj.Sub.mem_sup, the Lattice, BoundedOrder and ObsOrder instances, Obj.Sub.leAt_zone, Obj.Sub.dim, Obj.Sub.leak, Obj.Sub.leak_zone, Obj.Sub.leAt_iff_vanish, Obj.Sub.leak_eq_zero, Obj.Sub.eq_of_le_of_dim_ge, Obj.Sub.dim_inf_add_sup, Obj.Sub.leak_eq, the IsModularLattice instance, Obj.dim, Obj.hull, Obj.mem_hull).

*Status:* T1.

**Checks.**

- *A subquotient of K³.* In the vector spaces of 2.22(c), let X have wire K³, num a plane P and den a line ℓ ⊂ P. Then dim X = 2 − 1 = 1, X_⊤ = P/ℓ, and the subobjects of X are den and num alone, of dimensions 0 and 1.
- *The denominator counts.* X′ = (K³, P, 0) has the numerator of X but dim X′ = 2 ≠ 1 = dim X: the dimension of an object is not the dimension of its numerator.

### 3.10 Wire maps that descend; binary products

(a) An arrow f : X.w → Y.w *descends* from X to Y if f(num_X) ≤ num_Y and f(den_X) ≤ den_Y. Identities, 0, composites, sums, negatives and differences of descending arrows descend. A descending f acts on elements by view p ↦ view(f p), legally. push(U) = f(U) ⊔ den_Y and pull(V) = where(num_X, f, V) are subobjects, with x′ ∈ push U if and only if x′ = f x for some x ∈ U, and x ∈ pull V if and only if f x ∈ V; and dim(U ⊓ pull ⊥) + dim push(U) = dim U.

(b) The object X × Y has wire X.w × Y.w, with num and den the products. fst, snd and pair(x, y) = inl x + inr y on elements are legal and satisfy the laws of 2.5(b). For subobjects U of X and V of Y, U × V is a subobject whose elements are the z with fst z ∈ U and snd z ∈ V; dim(U × V) = dim U + dim V and dim(X × Y) = dim X + dim Y.

Route (T1).
- (a) pull(V) ≥ den_X because f(den_X) ≤ den_Y. The zone of U ⊓ pull ⊥ is where(U, f, den_Y), whose dimension is dim U − D(f(U), den_Y) by 2.7(e), and D(f(U), den_Y) = dim(f(U) ⊔ den_Y) − dim den_Y by 2.7(d). Subtract dim den_X and dim den_Y.
- (b) 2.5 and 2.7(c).

*Needs:* 2.4; 2.5; 2.6; 2.7; 3.9.

Locators: OAI26lib RC/HX/External.lean (Descends, Descends.id, Descends.zero, Descends.comp, Descends.add, Descends.neg, Descends.sub, Descends.act, Descends.act_view, Descends.push, Descends.pull, Descends.mem_push, Descends.mem_pull, Descends.dim); RC/HX/Prod.lean (Obj.prod, Descends.fst, Descends.snd, Descends.pair, Descends.inl, Descends.inr, Obj.El.fst, Obj.El.snd, Obj.El.pair, Obj.El.fst_pair, Obj.El.snd_pair, Obj.El.eta, Obj.Sub.prod, Obj.Sub.mem_prod, Obj.Sub.dim_prod, Obj.dim_prod).

*Status:* T1.

**Checks.**

- *Descent needs the denominator condition.* Let Z = (K, K, K), an object with only the element 0, and X = (K, K, 0). The identity arrow of K descends from X to Z, but not from Z to X: it carries num to num, while den_Z = K is not carried into den_X = 0.
- *The kernel term of (a).* For the first projection f from X = (K², K², 0) to Y = (K, K, 0) and U = ⊤: pull ⊥ is the line ker f, push ⊤ = Y, and dim(U ⊓ pull ⊥) + dim push(U) = 1 + 1 = 2 = dim U.

### 3.11 Additive relations and graphs

A *relation* from X to Y is a subobject R of X × Y; write (x, y) ∈ R for pair(x, y) ∈ R.

(a) dom R is the push of R along fst and range R its push along snd; R⁻¹ is R with the pairs swapped; vert R = {y : (0, y) ∈ R}; ker R = {x : (x, 0) ∈ R}; R(U) = range(R ⊓ (U × ⊤)), and the preimage of V under R likewise; for S from Y to Z, S∘R = {(x, z) : (x, y) ∈ R and (y, z) ∈ S for some y}; and the pairing of R from X to Y and S from X to Z is a relation from X to Y × Z. All are legal, with these memberships at every s.

(b) dim vert R + dim dom R = dim R and dim ker R + dim range R = dim R; dom R has zone fst(R).

(c) *Lifting.* For a testable index type I and legal families: if y_i ∈_s f_i(U_i), then some legal family x_i ∈_s U_i has f_i x_i = y_i; a legal family of elements is the view of a legal family of pins; and if x_i ∈ dom R_i (X, Y, R and x legal), then some legal family y_i has (x_i, y_i) ∈ R_i.

(d) R is a *graph at s* if every x ∈ X_s has exactly one y ∈ Y_s with (x, y) ∈ R; equivalently, ⊤ ⊆[s] dom R and vert R ⊆[s] ⊥. A graph at ⊤ is a graph at every s. For a graph, run(x), the y with (x, y) ∈ R, is additive and legal.

Route (T1).
- (b) 3.10(a) for fst and snd, with R ⊓ pull(⊥) = ⊥ × vert R, respectively ker R × ⊥. The zone of dom R is fst(R) ⊔ den_X = fst(R), since fst(R) ≥ fst(den_X × den_Y) = den_X (2.6(e)).
- (c) (LI) through a retraction of a probe onto I (HyperfiniteLengthCategories §3.8(d)). The law of elements is a presented law with pins as witnesses, so a legal family of elements over a testable index is the view of a legal family of pins (HyperfiniteLengthCategories §4.12(d)). For dom R: lift x to pins, apply the first claim to the zones of the R_i and the arrow fst (dom R has zone fst(R), by (b)), and take snd of the views of the lifted pins.
- (d) Single-valuedness holds if and only if (0, y) ∈ R forces y = 0, by subtraction. At ⊤, ⊆[⊤] is ≤, which gives ⊆[s] (1.1(c)). run is additive by uniqueness, and legal by (c).

*Needs:* 1.1; 2.4; 2.6; 2.7; 2.22 (for the Checks only); 3.9; 3.10; HyperfiniteLengthCategories 3.8; HyperfiniteLengthCategories 4.12.

Locators: OAI26lib RC/HX/Rel.lean (Obj.Sub.dom, Obj.Sub.range, Obj.Sub.inv, Obj.Sub.vert, Obj.Sub.ker, Obj.Sub.relImage, Obj.Sub.relPreimage, Obj.Sub.after, Obj.Sub.pair and their membership lemmas, Obj.Sub.dim_vert_add_dom, Obj.Sub.dim_ker_add_range, Obj.Sub.zone_dom, Zone.lift_image, Obj.lift_view, Obj.Sub.lift_dom); RC/HX/Graph.lean (Obj.Sub.IsGraph, Obj.Sub.isGraph_iff, Obj.Sub.IsGraph.atObs, Obj.Sub.IsGraph.run, Obj.Sub.IsGraph.run_add).

*Status:* T1.

**Checks.**

- *Relations on a line.* For X = Y = (K, K, 0) with the dimension: the full relation K × K has dom = K and vert = K, with 1 + 1 = 2 = dim R, and is not a graph. The diagonal has vert = 0 and dom = K, with 0 + 1 = 1, and is the graph of the identity.
- *A graph at a coarse precision only.* In the graded pairs of 2.22(d), let X = Y be the object of the wire (0, K) with num everything and den ⊥, and R = X × Y. At c both X and Y have the single element 0, so R is a graph at c; but vert R = Y ≠ ⊥, so R is not a graph at ⊤.

### 3.12 Maps, images and kernels

(a) A *map* f : X → Y is a relation from X to Y that is a graph at ⊤, coded by its graph and legal; f x = run(x) at every s, and f = g if and only if they agree on X_⊤. The composite g∘f has as graph the composite relation. There are the pairing ⟨f, g⟩ : X → Y × Z; the map of a descending wire arrow, whose graph is the push of ⊤ along ⟨id, f⟩ and which acts by view p ↦ view(f p); id, fst, snd, inl, inr, swap and plus (the map of add); 0, f + g = plus∘⟨f, g⟩ and −f, so that the maps X → Y form an abelian group; f × g and copair(f, g) = f∘fst + g∘snd. Composition is associative and unital, and all these are legal.

(b) f(U) is the image of U under the graph; f⁻¹(V), ker f = f⁻¹(⊥), range f = f(⊤) and rank f = dim range f are defined from it, all legal. y ∈ f(U) if and only if y = f x with x ∈ U, and x ∈ f⁻¹V if and only if f x ∈ V. f(U) ⊆[s] V if and only if U ⊆[s] f⁻¹V; image and preimage form a Galois connection (Mathlib `GaloisConnection`), so both are monotone, f(U ⊔ U′) = f(U) ⊔ f(U′), f⁻¹(V ⊓ V′) = f⁻¹V ⊓ f⁻¹V′, f(⊥) = ⊥ and f⁻¹(⊤) = ⊤. Moreover f(U) ≤ range f; ker f ≤ f⁻¹V; f(U ⊓ f⁻¹V) = f(U) ⊓ V; f⁻¹(V ⊔ f(U)) = f⁻¹V ⊔ U; f(f⁻¹V) = range f ⊓ V; f⁻¹(f(U)) = ker f ⊔ U; (g∘f)(U) = g(f(U)); and (g∘f)⁻¹ = f⁻¹∘g⁻¹.

(c) *Rank–nullity on every subobject:* dim(U ⊓ ker f) + dim f(U) = dim U. Also dim ker f + rank f = dim X, dim f(U) ≤ dim U, 0 ≤ rank f ≤ min(dim X, dim Y), and dim graph f = dim X.

(d) D(f(U), V) = D(U, f⁻¹V).

(e) For a descending wire arrow, push and pull are the image and preimage of its map.

(f) For a testable index and legal families, an element of f_i(U_i) (of range f_i) lifts legally to U_i (to X_i).

Route (T1).
- (a) Uniqueness of values; the group laws by extensionality at ⊤.
- (b) The memberships; the Galois connection from them at ⊤.
- (c) R = graph f ⊓ (U × ⊤) has dom U, vert ⊥, ker U ⊓ ker f and range f(U); apply 3.11(b) twice.
- (d) Apply (c) to U ⊓ f⁻¹V, whose image is f(U) ⊓ V and which contains U ⊓ ker f, and subtract (c) for U.
- (e) The memberships.
- (f) 3.11(c) on the inverse of the relation graph f ⊓ (U × ⊤).

*Needs:* 1.1; 3.9; 3.10; 3.11; Mathlib `GaloisConnection`, `AddCommGroup`.

Locators: OAI26lib RC/HX/Hom.lean (Hom with its graph, Hom.graph_inj, Hom.apply, Hom.ext, Obj.Sub.toHom, Hom.comp, Hom.pair, Descends.hom, Descends.hom_view, Hom.id, Hom.fst, Hom.snd, Hom.inl, Hom.inr, Hom.swap, Hom.plus, the AddCommGroup instance, Hom.prod, Hom.copair, Hom.id_comp, Hom.comp_id, Hom.comp_assoc); RC/HX/Image.lean (Hom.image, Hom.preimage, Hom.ker, Hom.range, Hom.rank, Hom.mem_image, Hom.mem_preimage, Hom.image_leAt, Hom.image_le, Hom.gc, Hom.image_sup, Hom.preimage_inf, Hom.image_inf_preimage, Hom.preimage_sup_image, Hom.image_preimage, Hom.preimage_image, Hom.image_comp, Hom.preimage_comp, Hom.dim_inf_ker_add_image, Hom.dim_ker_add_range, Hom.dim_image_le, Hom.leak_image, Hom.dim_graph, Hom.rank_le_left, Hom.rank_le_right, Hom.rank_nonneg, Descends.push_eq_image, Descends.pull_eq_preimage, Hom.lift_image, Hom.lift_range).

Comparison: DimensionModulesAndDefinableSubspaces §§3.4(d) and 4.6(b) state the Galois connection and rank–nullity, with the contraction of its distance under images, for strict calculi.

*Status:* T1.

**Checks.**

- *(d) on a projection.* For f(x, y) = (x, 0) on X = Y = (K², K², 0) with the dimension: for U = K² and V = 0, D(f(U), V) = 1 − 0 = 1 and D(U, f⁻¹V) = D(K², ker f) = 2 − 1 = 1; for U = ker f both sides are 0.
- *f(f⁻¹V) is range f ⊓ V, not V.* For f = 0 and V = ⊤: f(f⁻¹⊤) = f(⊤) = ⊥ = range 0 ⊓ ⊤, which differs from V when Y ≠ 0.

### 3.13 Injective and surjective maps; isomorphisms

(a) f is *injective* if f x = f x′ forces x = x′ at every s, *surjective* if every y at every s is some f x, and *bijective* if both. f is injective if and only if ker f = ⊥, if and only if f x = 0 forces x = 0 at ⊤; f is surjective if and only if range f = ⊤, if and only if it is surjective at ⊤. For injective f, f⁻¹(f(U)) = U, dim f(U) = dim U and rank f = dim X; for surjective f, f(f⁻¹V) = V and rank f = dim Y. f is injective if and only if dim X ≤ rank f, and surjective if and only if dim Y ≤ rank f; an injective f with dim Y ≤ dim X, or a surjective f with dim X ≤ dim Y, is bijective; a bijective f has dim X = dim Y; and composites preserve all three properties.

(b) For injective f and range g ≤ range f, there is a map h with f∘h = g; for surjective f and ker f ≤ ker g, there is a map h with h∘f = g; a bijective f has an inverse; and f is bijective if some g has g(f x) = x and f(g y) = y at ⊤.

(c) An *isomorphism* is a bijective map; identities, inverses and composites of isomorphisms are isomorphisms. An isomorphism preserves the membership of elements, images, ⊆[s], dim, D, ⊓, and gives an order isomorphism of the lattices of subobjects (Mathlib `OrderIso`). The automorphisms of X form a group (Mathlib `Group`) acting on its subobjects by images (Mathlib `MulAction`); the endomorphisms form a ring (Mathlib `Ring`), with composition as product; the automorphisms are isomorphic as a group to the units of that ring (Mathlib `Units`), and an endomorphism is a unit if and only if it is bijective.

Route (T1).
- (a) 3.12(c) with 3.9(c): dim ker f = 0 if and only if ker f = ⊥, and range f = ⊤ if and only if rank f ≥ dim Y.
- (b) The graphs (graph f)⁻¹∘graph g and graph g∘(graph f)⁻¹, single-valued by injectivity, respectively by ker f ≤ ker g.
- (c) (a), (b) and 3.12.

*Needs:* 2.22 (for the Checks only); 3.9; 3.11; 3.12; Mathlib `OrderIso`, `Group`, `MulAction`, `Ring`, `Units`.

Locators: OAI26lib RC/HX/Factor.lean (Hom.Injective, Hom.Surjective, Hom.Bijective, Hom.ker_eq_bot_iff, Hom.range_eq_top_iff, Hom.injective_iff, Hom.surjective_iff, Hom.Injective.preimage_image, Hom.Surjective.image_preimage, Hom.Injective.dim_image, Hom.injective_iff_dim_le_rank, Hom.surjective_iff_dim_le_rank, Hom.Injective.bijective, Hom.Surjective.bijective, Hom.Bijective.dim_eq, Hom.monoLift, Hom.epiDesc, Hom.inv, Hom.bijective_of_inverse); RC/HX/Iso.lean (Obj.Iso, Obj.Aut, Obj.End, Obj.Iso.refl, Obj.Iso.symm, Obj.Iso.trans, Obj.Iso.orderIso, the Group, MulAction and Ring instances, unitsEquiv, Hom.isUnit_iff).

*Status:* T1.

**Checks.**

- *The dimension criterion needs its hypothesis.* The map K → K², x ↦ (x, 0), is injective with rank 1 = dim X, but dim Y = 2 > dim X, and it is not bijective.
- *A non-abelian automorphism group.* In the vector spaces of 2.22(c), take X = 𝔽₂². The endomorphisms are the sixteen 2 × 2 matrices over 𝔽₂, and the units are the six invertible ones, the bijective endomorphisms. Aut X ≅ GL₂(𝔽₂) acts on the five subobjects by images, fixing ⊥ and ⊤ and permuting the three lines as S₃ permutes three letters.

### 3.14 Subobjects as objects, quotients, leakage of subobjects

(a) For a subobject U of X: U is the object (num U, den den_X), of dimension dim U; X/U is the object (num num_X, den U), with dim X/U = dim X − dim U; the inclusion U → X is injective with range U, and the projection X → X/U is surjective with kernel U. There are: f restricted to U; f with values in V when range f ≤ V; f from U to V when f(U) ≤ V; f on X/U when U ≤ ker f; and f from X/U to Y/V when f(U) ≤ V; each with its defining identity, and all legal. A zone Y of a wire A is the object (A, Y, ⊥), of dimension dim Y, with an injective additive readout of representatives; an arrow f with f(Y) ≤ Y′ gives a map between these objects.

(b) D on the subobjects of X satisfies 2.8(a)–(c), with D(U, ⊤) = 0 and D(⊤, U) = dim X − dim U. For subobjects U, V of X, P, Q of Y and R of Z, and maps f : Z → X and g : Z → Y with U ≤ f(R) and g(R) ≤ P, such that f x ∈ V for every x ∈ R at ⊤ with g x ∈ Q: D(U, V) ≤ D(P, Q). For a relation R from X to Y, D(R(U), R(V)) ≤ D(U, V). Hence D(f(U), f(V)) ≤ D(U, V) and D(f⁻¹U, f⁻¹V) ≤ D(U, V), with equality for f injective, respectively surjective.

Route (T1).
- (a) 3.10 and 3.13.
- (b) Through zones (3.9) from 2.8. The comparison: D(U, V) ≤ D(f(R), V) = D(R, f⁻¹V) ≤ D(R, g⁻¹Q) = D(g(R), Q) ≤ D(P, Q), by 3.12(d) and R ⊓ g⁻¹Q ≤ f⁻¹V. Relations: R ⊓ (U × ⊤) with the two projections. Preimages: D(f⁻¹U, f⁻¹V) = D(f(f⁻¹U), V) = D(range f ⊓ U, V) ≤ D(U, V). The equalities: f⁻¹(f(U)) = U for injective f and f(f⁻¹V) = V for surjective f (3.13(a)).

*Needs:* 2.8; 3.9; 3.10; 3.11; 3.12; 3.13.

Locators: OAI26lib RC/HX/Quotient.lean (Obj.Sub.obj, Obj.Sub.quo, Obj.Sub.dim_obj, Obj.Sub.dim_quo, Obj.Sub.inc, Obj.Sub.proj, Obj.Sub.inc_injective, Obj.Sub.inc_range, Obj.Sub.proj_surjective, Obj.Sub.proj_ker, Hom.restrict, Hom.corestrict, Hom.subMap, Hom.desc, Hom.quoMap, Zone.obj, Zone.dim_obj, Zone.val, Zone.val_inj, Zone.map); RC/HX/Leak.lean (Obj.Sub.leak_top, Obj.Sub.top_leak and the laws of 2.8 for subobjects, Obj.Sub.leak_le, Obj.Sub.leak_relImage_le, Hom.leak_image_le, Hom.leak_preimage_le, Hom.Injective.leak_image, Hom.Surjective.leak_preimage). OAI26TSF Definition 7.12 (p. 136) states the contraction under relations.

*Status:* T1.

**Checks.**

- *The quotient dimension.* For X = (K³, K³, 0) and a plane U: X/U = (K³, K³, U) has dimension 3 − 2 = 1 = dim X − dim U.
- *Preimages contract strictly without surjectivity.* For f : K → K², x ↦ (x, 0), U the line spanned by (0, 1) and V = 0: f⁻¹U = f⁻¹V = 0, so D(f⁻¹U, f⁻¹V) = 0 < 1 = D(U, V).

### 3.23 The calculus in every algebraic length category

Let C be an algebraic length category over (Γ, P, N) (2.22). Read R as Γ, "vanishes at s" as membership in N_s, and drop every legality clause and every legality hypothesis.

(a) The statements of 2.5(a)–(b), 2.6, 2.7, 2.8, 3.9 (without its coding and plot clauses), 3.10, 3.11(a), (b) and (d), 3.12(a)–(e), 3.13 and 3.14 hold in C.

(b) Let w assign to every zone U of every wire an element w(U) ∈ Γ with w(U) ≥ 0, w(ker(U, f)) + w(f(U)) ≤ w(U) and w(U × V) ≤ w(U) + w(V). Then w(⊥) = 0, w(f(U)) ≤ w(U) and w(U × V) = w(U) + w(V); and if f(U) ≤ V and an arrow g : B → A has g y ∈ U and f(g y) = y for every y ∈ V at ⊤, then w(U) = w(ker(U, f)) + w(V).

By 2.22(b), (a) gives the sections it names for every length category at G, and (b) gives the laws of 4.17(a) for its weights.

Route (T1).
- (a) The routes written in those sections use only the memberships of (Z), the axioms (E), (M), (D) and (RN), that only 0 vanishes at ⊤ (here N_⊤ = {0}), the binary identities of 1.2(b), the laws of Γ as an ordered abelian group and, for 2.8, 0.21; so they read verbatim in C. The clauses left out use (LI) (3.11(c), 3.12(f)) or (T) and residue sums (2.5(c)–(d)).
- (b) Grading on (⊥, id) gives 2 w(⊥) ≤ w(⊥), so w(⊥) = 0. Grading and w ≥ 0 give w(f(U)) ≤ w(U). Grading along snd gives w(U × V) ≥ w(U) + w(V): its kernel is {(x, 0) : x ∈ U}, which fst carries onto U, so its weight is at least w(U). In the split case, every x ∈ U at ⊤ is (x − g f x) + g(f x), so U = (fst + g∘snd)(ker(U, f) × V) by (E), which gives w(U) ≤ w(ker(U, f)) + w(V); and f(U) = V by (E), so grading gives the reverse inequality.

*Needs:* 0.21; 1.2; 2.5; 2.6; 2.7; 2.8; 2.22; 3.9; 3.10; 3.11; 3.12; 3.13; 3.14; ContinuousRankLatticesAndFiltrationsPartIII §§2.1 and 2.3.

Locators: written here. OAI26lib RC/HX/Weight.lean proves (b) for legal weights with values in R (IsWeight.bot, IsWeight.image_le, IsWeight.prod, IsWeight.split).

*Status:* T1.

**Checks.**

- *Mathlib's linear algebra as an instance.* In the vector spaces of 2.22(c), 2.7(c) is `LinearMap.finrank_range_add_finrank_ker` for the restriction to U, 2.7(d) is the modular lattice of subspaces (Mathlib's `IsModularLattice` instance for `Submodule`), and 3.12(b) is `Submodule.gc_map_comap`.
- *The product bound of a weight is not implied by grading.* In the vector spaces of 2.22(c), w = dim² satisfies grading, as k² + r² ≤ (k + r)², but w(K × K) = 4 > 1 + 1 = w(K) + w(K). So w = dim² is not a weight, and the conclusion w(U × V) = w(U) + w(V) of (b) fails for it; w = c·dim with c ≥ 0 is a weight.

### Examples

In every length category: the objects (A, Y, ⊥) of zones; X × Y; the graph of a map; U and X/U for a subobject U; the automorphism group of an object acting on its subobjects. In the vector spaces of 2.22(c): subquotients of K³, and GL₂(𝔽₂) ≅ S₃ acting on the lines of 𝔽₂².

### Dependencies

3.9 uses 1.1 and 2.4–2.7, with HyperfiniteLengthCategories 3.8; HyperfiniteLengthCategories 4.9; HyperfiniteLengthCategories 4.12. 3.10 uses 2.4–2.7 and 3.9. 3.11 uses 1.1, 2.4, 2.6, 2.7, 3.9 and 3.10, with HyperfiniteLengthCategories 3.8; HyperfiniteLengthCategories 4.12. 3.12 uses 1.1 and 3.9–3.11. 3.13 uses 3.9, 3.11 and 3.12. 3.14 uses 2.8 and 3.9–3.13. 3.23 uses 0.21, 1.2, 2.5–2.8, 2.22 and 3.9–3.14, with ContinuousRankLatticesAndFiltrationsPartIII §§2.1 and 2.3. The Checks of 3.9, 3.11 and 3.13 use 2.22.

## Layer 4: Hyperfinite constructions

This layer builds products, sums, joins and meets over G-small internal index types, and proves that the dimension of a product is the residue sum of the dimensions of its factors. Products come from the tuples and product zones of (T); sums come from the codiagonal, whose descent is proved by telescoping over internal predicates rather than assumed.

### 4.15 Hyperfinite products and meets

Let I be G-small.

(a) For W : I → wires and zones U_i of W_i, ΠU is the product zone of (T) if W and U are legal, and ⊥ otherwise; it is legal in all its arguments. For s.q-small I and legal W and U, z ∈_s ΠU if and only if eval_i z ∈_s U_i for every i. Always eval_i(ΠU) ≤ U_i and Π⊥ = ⊥; and ΠU ≤ ΠV if U_i ≤ V_i for every i (W and V legal).

(b) For X : I → objects, the product Π_i X_i has wire Π_i X_i.w, den Π_i den_i, and num Π_i num_i if X is legal, num = den otherwise. eval_i descends, giving maps eval_i and evaluations of elements. For s.q-small I: elements with equal evaluations are equal; pi(x) is an element with evaluations x_i if one exists, and 0 otherwise; eval_i pi(x) = x_i for legal X and x; pi is legal; and every element x is pi of the family of its evaluations, which is legal when X is.

(c) For maps f_i : X → A_i with A and f legal, Πf : X → ΠA is the map with eval_i∘Πf = f_i, whose graph is the meet of the preimages of the graphs of the f_i along id × eval_i; Πf = 0 if A or f is not legal. Maps into ΠA with equal components are equal, and Π(i ↦ eval_i∘f) = f for legal A. For maps g_i : A_i → B_i, block(g) = Π(g_i∘eval_i), and for legal A, B and g (and legal V, U where they occur): eval_i∘block g = g_i∘eval_i, block(g)⁻¹(ΠV) = Π g_i⁻¹V_i, block(g)(ΠU) = Π g_i(U_i), ker block g = Π ker g_i and range block g = Π range g_i. single_i : A_i → ΠA is Π_j (the identity if j = i, 0 otherwise); for legal A, eval_i∘single_i = id and eval_j∘single_i = 0 for j ≠ i; for legal A and U, single_i⁻¹(ΠU) = U_i and eval_i(ΠU) = U_i.

(d) For subobjects U_i of A_i, ΠU is the hull (3.9(d)) of the product zone of their zones. x ∈ ΠU if and only if eval_i x ∈ U_i for every i (s.q-small I, A and U legal), and x ∈ ΠU gives eval_i x ∈ U_i with no hypothesis. For legal A and U, the zone of ΠU is the product zone of the zones of the U_i. ΠU ≤ ΠV if U_i ≤ V_i (A and V legal); Π⊥ = ⊥; Π⊤ = ⊤ (A legal); and Π(U ⊓ V) = ΠU ⊓ ΠV (A, U and V legal).

(e) diag : X → Π_I X has eval_i∘diag = id. For subobjects U_i of X, the meet is ⋀_i U_i = diag⁻¹(ΠU). x ∈ ⋀U if and only if x ∈ U_i for every i (s.q-small I, U legal); ⋀U ≤ U_i; W ≤ ⋀U if and only if W ≤ U_i for every i (U legal), and the same holds for ⊆[s] (s.q-small I); ⋀U ≤ ⋀V if U_i ≤ V_i (V legal); ⋀⊤ = ⊤; ⋀(U ⊓ V) = ⋀U ⊓ ⋀V (U and V legal); ΠU = ⋀_i eval_i⁻¹U_i for subobjects U_i of A_i (A and U legal); and f⁻¹(⋀U) = ⋀_i f⁻¹U_i (U legal).

(f) For legal families (A and the arrows, for tuples; A, B and the arrows, for blocks; A, for single_i; nothing, for diag), wire tuples of descending arrows, blocks of descending arrows, single_i and diag descend, and their maps are Πf, block, single_i and diag.

Route (T1). The order of proof is (a), (b), (d), (e), (c), (f); (d) and (e) do not use (c).
- (a) (T). eval_i(ΠU) ≤ U_i and Π⊥ = ⊥ hold also when W or U is not legal, where ΠU = ⊥.
- (b) For legal X, view p = view r in ΠX if and only if p − r ∈ Π den, if and only if all their evaluations agree, by (T). For X not legal, num and den coincide and 0 is the only element. For legal X and x, lift x to a legal family of pins p_i ∈ num_i (3.11(c)); the tuple of the p_i lies in Π num by (T), and its view has the evaluations x_i, so pi(x) is that view. Legality of pi: over a probe T and a legal family of s.q-small index types J_t, a legal doubly indexed family of elements is the view of a legal doubly indexed family of pins, by legal selection (HyperfiniteLengthCategories §4.12(e)) from 3.11(c); pi is then the view of the legal tuple.
- (d) For legal A and U, the product zone of the zones of the U_i lies between Π den and Π num by the monotonicity of (a), so it is the zone of ΠU and the membership is (T); the rest follows by memberships at ⊤.
- (e) eval_i∘diag = id from 1.2(b) on pins, with diag descending by (f); then memberships, with (d).
- (c) By (d) and (e), the meet of the preimages has as members the (x, y) with eval_i y = f_i x for every i; by (b), y = pi(i ↦ f_i x) is the only such y at ⊤, so the meet is a graph at ⊤. Maps with equal components agree at ⊤ by (b). For Π g_i(U_i) ≤ block g(ΠU): if eval_i x ∈ g_i(U_i) for every i, 3.12(f) gives a legal family y_i ∈ U_i with g_i y_i = eval_i x, and x = block g(pi y). The other identities follow by memberships at ⊤.
- (f) Evaluations of pins (2.5(c)) and equality of maps by components.

*Needs:* 1.1; 1.2; 2.4; 2.5; 2.6; 3.9; 3.10; 3.11; 3.12; HyperfiniteLengthCategories 4.9; HyperfiniteLengthCategories 4.11; HyperfiniteLengthCategories 4.12; HyperfiniteLengthCategoriesPartII 2.7.

Locators: OAI26lib RC/HX/Pi.lean (Zone.pi, Zone.mem_pi, Zone.image_eval_pi_le, Zone.eval_mem, Zone.pi_mono, Zone.pi_bot, Obj.piNum, Obj.pi, Obj.pi_num, Obj.pi_num_not, Descends.eval, Hom.eval, Obj.El.eval, Obj.El.pi_ext, Obj.El.pi, Obj.El.pi_eq, Obj.El.pi_eta, Obj.El.pi_view, Obj.El.eval_pi, Obj.lift_view₂); RC/HX/PiMap.lean (Hom.piGraph, Hom.isGraph_piGraph, Hom.pi, Hom.eval_comp_pi, Hom.pi_apply, Hom.pi_ext, Hom.pi_eta, Hom.block, Hom.eval_block, Hom.preimage_block_pi, Hom.image_block_pi, Hom.ker_block, Hom.range_block, Hom.single, Hom.eval_single_self, Hom.eval_single_of_ne, Hom.preimage_single_pi, Hom.image_eval_pi); RC/HX/Meet.lean (Obj.Sub.pi, Obj.Sub.zone_pi, Obj.Sub.eval_mem, Obj.Sub.mem_pi, Obj.Sub.pi_mono, Obj.Sub.pi_bot, Obj.Sub.pi_top, Obj.Sub.pi_inf, Descends.diag, Hom.diag, Hom.eval_diag, Obj.Sub.meet, Obj.Sub.mem_meet, Obj.Sub.meet_le, Obj.Sub.le_meet_iff, Obj.Sub.meet_mono, Obj.Sub.leAt_meet_iff, Obj.Sub.meet_top, Obj.Sub.meet_inf, Obj.Sub.pi_eq_meet, Hom.preimage_meet); RC/HX/DescPi.lean (Descends.tuple, Descends.hom_tuple, Descends.block, Descends.hom_block, Descends.single, Descends.hom_single). OAI26TSF §7.3.4 (p. 134) describes the meet of a short list as the kernel of the map to the sum of the quotients.

*Status:* T1.

**Checks.**

- *The empty index.* For I empty, Π_I X has the single element 0 (2.5, Checks), so there ΠU = ⊥ = ⊤; and the meet over I is diag⁻¹(⊤) = ⊤, the empty meet, with "W ≤ ⋀U if and only if W ≤ U_i for every i" holding vacuously.
- *Legality in eval_i(ΠU) = U_i.* For a family U that is not legal, ΠU = ⊥ and eval_i(ΠU) = ⊥: the inequality eval_i(ΠU) ≤ U_i holds for every family, the equality only for legal ones.

### 4.16 Codiagonal, hyperfinite sums and joins

Let I be G-small.

(a) For a zone U of A, codiag(Π_I U) ≤ U, where Π_I U is the product zone of the constant family; for s.q-small I, the sum (2.5(d)) of a legal family of elements of U at s is in U.

(b) codiag descends from Π_I X to X, giving a map codiag : Π_I X → X with codiag∘single_i = id. For s.q-small I and x : I → X_s, put Σ x_i = codiag(pi x) (legal). Then Σ_i eval_i x = codiag x, Σ 0 = 0, and Σ x = x_i if x_j = 0 for every j ≠ i (with no legality hypothesis). For legal families: Σ is additive and commutes with negation and subtraction; Σ view(p_i) = view(Σ p_i); fst, snd, pairs, evaluations and maps commute with Σ (f(Σ x) = Σ f x); a subobject containing every x_i contains Σ x; Σ_i Σ_j = Σ_j Σ_i (J s.q-small); and, for legal A, Σ_i single_i x_i = pi(x) and Σ_i single_i(eval_i x) = x.

(c) For maps f_i : X → Y, Σ f = codiag∘Πf, with (Σ f) x = Σ f_i x for legal f (s.q-small I). Σ 0 = 0, and Σ f = f_i if f_j = 0 for every j ≠ i (with no legality hypothesis). For legal f: Σ is additive and commutes with negation and subtraction; (Σ f)∘a = Σ (f_i∘a) and b∘Σ f = Σ (b∘f_i); Σ_i Σ_j a_ij = Σ_j Σ_i a_ij for a legal doubly indexed family a (J G-small); and, for legal A, Σ_i single_i∘eval_i = id, and maps out of ΠA that agree after every single_i are equal. For maps f_i : A_i → X put copi(f) = Σ_i f_i∘eval_i; for legal A and f (and legal g, B where they occur): copi(f) x = Σ_i f_i(eval_i x) (s.q-small I), copi(f)∘single_i = f_i, copi(i ↦ h∘single_i) = h for a map h out of ΠA, copi(f)∘Πg = Σ_i f_i∘g_i, and block f∘single_i = single_i∘f_i.

(d) *Joins.* ⋁_i U_i = codiag(ΠU) if U is legal, and ⊤ otherwise. For s.q-small I and legal U: x ∈ ⋁U if and only if x = Σ y_i for a legal family y_i ∈ U_i; and ⋁U ⊆[s] W if and only if U_i ⊆[s] W for every i. Always U_i ≤ ⋁U and ⋁⊥ = ⊥. For legal U: ⋁U ≤ W if and only if U_i ≤ W for every i, and ⋁U ≤ ⋁V if U_i ≤ V_i. For legal families (U, V, and A, f where they occur): ⋁(U ⊔ V) = ⋁U ⊔ ⋁V; ΠU = ⋁_i single_i(U_i); Π(U ⊔ V) = ΠU ⊔ ΠV; f(⋁U) = ⋁_i f(U_i); copi f(ΠU) = ⋁_i f_i(U_i); (Πf)⁻¹(ΠU) = ⋀_i f_i⁻¹U_i; ker Πf = ⋀_i ker f_i; and range copi f = ⋁_i range f_i. Elements of joins lift to legal families of summands, legally in a testable parameter.

Route (T1).
- (a) For internal predicates p let Z(p) = U ⊔ subtotal_p(Π_I U). For i ∉ p, Z(p + i) ≤ Z(p), because subtotal_(p+i) = eval_i + subtotal_p (1.2(b)) and eval_i(Π_I U) ≤ U. So dim Z(p + i) ≤ dim Z(p), and telescoping of a legal non-increasing function of internal predicates (HyperfiniteLengthCategoriesPartII §4.13(c)) gives dim Z(I) ≤ dim Z(∅) = dim U, as subtotal_∅ = 0. Since U ≤ Z(I), 2.7(b) gives U = Z(I) ≥ codiag(Π_I U). For a legal family of pins of U, its tuple lies in Π_I U by (T).
- (b) codiag descends by (a), applied to num and to den, the constant family being legal; codiag∘single_i = id comes from 1.2(b) on pins, with 4.15(f). If x_j = 0 for j ≠ i, then pi(x) = single_i(x_i), both having the evaluations x_j (4.15(b), (c)), so Σ x = x_i. For legal families: pi(x + y) = pi x + pi y and pi(−x) = −pi x by equality of evaluations, and codiag is additive. Σ view(p_i) = view(Σ p_i), since pi of the views is the view of the tuple (4.15(b)) and codiag acts on views by the wire codiag. fst, snd and the closure of subobjects under Σ: lift to pins (3.11(c)) and use 2.5(d) and (a). The graph of a map f is a subobject of X × Y containing the legal family (x_i, f x_i), hence (Σ x, Σ f x_i); that is, f(Σ x) = Σ f x_i. Evaluations are maps. Σ_i Σ_j x_ij = Σ_i codiag_J(pi_j x_ij) = codiag_J(Σ_i pi_j x_ij), and Σ_i pi_j(x_ij) = pi_j(Σ_i x_ij) by evaluations, which gives Σ_j Σ_i x_ij. Σ_i single_i x_i has evaluation Σ_i eval_j(single_i x_i) = x_j at j.
- (c) (Σ f) x = codiag(Πf x) = codiag(pi(i ↦ f_i x)) by 4.15(c); the identities then hold at ⊤ by (b). If f_j = 0 for j ≠ i, f is the family (f_i at i, 0 elsewhere), legal as a definition by cases. A map h out of ΠA has h x = h(Σ_i single_i eval_i x) = Σ_i h(single_i eval_i x). copi(f)(single_i x) = Σ_j f_j(eval_j single_i x) = f_i x.
- (d) The membership from (b); the inclusion of U_i by single_i; ⋁U ⊆[s] W when every U_i ⊆[s] W, because W is closed under Σ; the other identities from these two equivalences with 3.12(b) and 4.15; the lifting of summands is 3.12(f) for codiag.

*Needs:* 1.1; 1.2; 2.4; 2.5; 2.6; 2.7; 3.9; 3.11; 3.12; 4.15; HyperfiniteLengthCategories 4.9; HyperfiniteLengthCategories 4.11; HyperfiniteLengthCategories 4.12; HyperfiniteLengthCategoriesPartII 4.13.

Locators: OAI26lib RC/HX/Codiag.lean (Zone.image_codiag_le, Zone.sum_mem); RC/HX/DescPi.lean (Descends.codiag, Hom.codiag, Hom.codiag_single); RC/HX/Sum.lean (Obj.El.sum, Obj.El.sum_eval, Obj.El.sum_zero, Obj.El.sum_add, Obj.El.sum_neg, Obj.El.sum_sub, Obj.El.sum_eq_single, Obj.El.sum_view, Obj.El.fst_sum, Obj.El.snd_sum, Obj.El.sum_pair, Obj.Sub.sum_mem, Hom.apply_sum, Obj.El.eval_sum, Obj.El.sum_comm, Obj.El.sum_single, Obj.El.sum_single_eval); RC/HX/SumHom.lean (Hom.sum, Hom.sum_apply, Hom.sum_add, Hom.sum_comp, Hom.comp_sum, Hom.sum_comm, Hom.sum_eq_single, Hom.sum_single_eval, Hom.pi_left_ext, Hom.copi, Hom.copi_apply, Hom.copi_comp_single, Hom.copi_eta, Hom.copi_comp_pi, Hom.block_single); RC/HX/Join.lean (Obj.Sub.join, Obj.Sub.join_eq, Obj.Sub.mem_join, Obj.Sub.le_join, Obj.Sub.join_leAt_iff, Obj.Sub.join_le_iff, Obj.Sub.join_mono, Obj.Sub.sum_mem_join, Obj.Sub.join_bot, Obj.Sub.join_sup, Obj.Sub.pi_eq_join, Obj.Sub.pi_sup, Hom.image_join, Hom.image_copi_pi, Hom.preimage_pi_pi, Hom.ker_pi, Hom.range_copi, Obj.Sub.lift_join). OAI26TSF §7.3.4 (p. 134) describes the join of a short list as the image of the map from the sum, and sums of short families of arrows.

*Status:* T1.

**Checks.**

- *The empty join and a one-point join.* For I empty, ⋁U = codiag of the zero object's only subobject, which is ⊥, in accordance with ⋁⊥ = ⊥ and with the empty residue sum in 4.17(e) below. For I = {i}, Σ x = x_i, so ⋁U = U_i.
- *The junk value of the join.* For a family U that is not legal, ⋁U = ⊤; so U_i ≤ ⋁U holds for every family, while "⋁U ≤ W if and only if U_i ≤ W for every i" needs legality.

### 4.17 Weights and the dimension of a hyperfinite product

A *weight* is a legal w assigning to every zone U (of every wire) an element w(U) ∈ R with w(U) ≥ 0, w(ker(U, f)) + w(f(U)) ≤ w(U) and w(U × V) ≤ w(U) + w(V).

(a) w(⊥) = 0; w(f(U)) ≤ w(U); w(U × V) = w(U) + w(V); and if f(U) ≤ V and an arrow g : B → A has g y ∈ U and f(g y) = y for every y ∈ V at ⊤, then w(U) = w(ker(U, f)) + w(V).

(b) For G-small I and legal W and U: w(ΠU) = Σ_i w(U_i), the residue sum (HyperfiniteLengthCategoriesPartII §4.12(b)).

(c) dim is a weight. So, for zones and legal W, U (and V): dim ΠU = Σ_i dim U_i, Π(U ⊓ V) = ΠU ⊓ ΠV and D(ΠU, ΠV) = Σ_i D(U_i, V_i); and for subobjects and legal A, U (and V): D(ΠU, ΠV) = Σ_i D(U_i, V_i) and dim ΠU = Σ_i dim U_i.

(d) **Headline.** For a G-small I and a legal family A : I → objects: dim Π_i A_i = Σ_i dim A_i.

(e) For legal families of subobjects U_i, V_i of X and a subobject W of X: D(⋀U, ⋀V) ≤ Σ_i D(U_i, V_i); D(⋁U, ⋁V) ≤ Σ_i D(U_i, V_i); D(W, ⋀U) ≤ Σ_i D(W, U_i); D(⋁U, W) ≤ Σ_i D(U_i, W); and dim ⋁U ≤ Σ_i dim U_i.

Route (T1).
- (a) Grading on (⊥, id) gives 2 w(⊥) ≤ w(⊥), so w(⊥) = 0. Grading along snd gives w(U × V) ≥ w(U) + w(V), the kernel mapping onto U by fst. The split case: U = (fst + g∘snd)(ker(U, f) × V) gives ≤, and f(U) = V with grading gives ≥. (This is 3.23(b), by 2.22(b).)
- (b) For internal p let P(p) = Π(i ↦ U_i if i ∈ p, else ⊥). For i ∉ p, ker(P(p + i), eval_i) = P(p) by (T), and (a) with f = eval_i and g = single_i gives w(P(p + i)) = w(P(p)) + w(U_i). Additive telescoping over internal predicates (HyperfiniteLengthCategoriesPartII §4.13(d)) with P(I) = ΠU and P(∅) = ⊥ gives the claim.
- (c) 2.7(b) and (c) for the weight laws. D(ΠU, ΠV) = Σ dim U_i − Σ dim(U_i ⊓ V_i), by Π(U ⊓ V) = ΠU ⊓ ΠV and the linearity of Σ. Subobjects through zones (3.9), and dim = D(·, ⊥).
- (d) (c) with U_i = ⊤ and Π⊤ = ⊤ (4.15(d)).
- (e) By 3.14(b): ⋀ is a preimage under diag and ⋁ an image under codiag of products. For the bounds with W, use W ≤ ⋀_i W and ⋁_i W ≤ W with the monotonicity of D (2.8(a)); these also cover I empty.

*Needs:* 2.4; 2.6; 2.7; 2.8; 3.9; 3.14; 4.15; 4.16; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartII 4.13.

Locators: OAI26lib RC/HX/Weight.lean (IsWeight, IsWeight.bot, IsWeight.image_le, IsWeight.prod, IsWeight.split, IsWeight.pi, dim_isWeight, Zone.dim_pi); RC/HX/DimPi.lean (Zone.pi_inf, Zone.leak_pi, Obj.Sub.leak_pi, Obj.Sub.dim_pi, Obj.Sub.leak_meet_le, Obj.Sub.leak_join_le, Obj.Sub.leak_meet, Obj.Sub.join_leak, Obj.Sub.dim_join_le, Obj.dim_pi for (d)). OAI26TSF Definition 7.10(iii) (p. 132) takes the length of a sum as an axiom.

*Status:* T1.

**Checks.**

- *The empty index.* For I empty, ΠW has only the pin 0 by (T), so ΠU = ⊥ and dim ΠU = 0, the empty residue sum.
- *Legality in (d).* If A is not legal, num = den in Π_i A_i (4.15(b)) and dim Π_i A_i = 0; this is why (d) asks legality.
- *A one-point index.* For I = {i}, P({i}) in the route is ΠU itself and P(∅) = ⊥, so (b) reads w(ΠU) = w(U_i), the residue sum over one point.

### Examples

For a G-small I: the product Π_i X_i of a legal family of objects, its evaluations and single_i; the diagonal and the codiagonal of Π_I X; the meet and the join of a legal family of subobjects. Products over the empty index and over a point. The dimension as a weight.

### Dependencies

4.15 uses 1.1, 1.2, 2.4–2.6 and 3.9–3.12, with HyperfiniteLengthCategories 4.9; HyperfiniteLengthCategories 4.11; HyperfiniteLengthCategories 4.12; HyperfiniteLengthCategoriesPartII 2.7. 4.16 uses 1.1, 1.2, 2.4–2.7, 3.9, 3.11, 3.12 and 4.15, with HyperfiniteLengthCategories 4.9; HyperfiniteLengthCategories 4.11; HyperfiniteLengthCategories 4.12; HyperfiniteLengthCategoriesPartII 4.13. 4.17 uses 2.4, 2.6–2.8, 3.9, 3.14, 4.15 and 4.16, with HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartII 4.13.

## Layer 5: Telescoping and triangular rank

This layer telescopes maps over internal subsets, bounds sums of ranks of block-triangular layouts by peeling in the order of a score, deduces that block-triangular maps with injective diagonal blocks are bijective, and uses this to form iterated composites as a legal family, with their kernel and cokernel costs.

### 5.18 Telescoping maps over internal subsets; sums of copies

Let I be G-small and f, g maps X → Y.

(a) range f = ⊥ if and only if f = 0; rank f = 0 if and only if f = 0.

(b) For a family f : I → maps and an internal predicate p, partSum(f, p) = Σ_i (f_i if i ∈ p, else 0), legal in (f, p). partSum(f, ∅) = 0, partSum(f, I) = Σ f, and, for legal f, partSum(f, p + i) = f_i + partSum(f, p) for i ∉ p.

(c) A legal u from internal predicates to maps X → Y with u(p + i) = u(p) for every p and every i ∉ p has u(I) = u(∅). If instead u(p + i) = f_i + u(p) for a legal f, then u(I) = Σ f + u(∅).

(d) For a G-small J, an internal bijection e : I → J and a legal family f over J: Σ_i f_(e i) = Σ_j f_j. For a legal f on the internal product of I and J, Σ f = Σ_i Σ_j f(i, j). On the internal booleans, Σ_x f_x = f(false) + f(true), with no legality hypothesis.

(e) If id + id on Y has kernel ⊥, f : X → Y, b ∈ ℕˢ and [2^b] is G-small, then the sum of 2^b copies of f has the kernel of f.

Route (T1).
- (a) dim range f = 0 if and only if range f = ⊥ (3.9(c)), if and only if f = 0.
- (b) 4.16(c).
- (c) Telescoping of a legal non-increasing function of internal predicates (HyperfiniteLengthCategoriesPartII §4.13(c)), applied to the legal rank(u(p) − u(∅)), gives rank(u(I) − u(∅)) ≤ 0, and (a). The second claim is the first for u − partSum(f, ·).
- (d) Exchange of sums (4.16(c)) with the indicator sums Σ_j (f_j if e i = j, else 0), and the decomposition of the pair index, by transfer (HyperfiniteLengthCategories §2.5). For the booleans, every internal boolean is false or true (transfer), so f_x = (f(false) if x = false, else 0) + (f(true) if x = true, else 0), and 4.16(c).
- (e) Let c(i) be the sum of 2^min(i, b) copies of f. Then c(0) = f, c(b) is the sum, and c(i + 1) = (id + id)∘c(i) for i < b by (d), the index of 2^(i+1) being the booleans times that of 2^i; so ker c(i + 1) = ker c(i). 2^b is G-moderate, [2^b] being G-small, hence so are every 2^min(i, b) ≤ 2^b (the index types of the c(i) are G-small, HyperfiniteLengthCategoriesPartII §4.12(a)) and b ≤ 2^b. Descending telescoping on [b] (HyperfiniteLengthCategoriesPartII §4.13(e)) gives dim ker(sum) ≤ dim ker f; ker f ≤ ker(sum) elementwise; and 3.9(c).

*Needs:* 3.9; 3.12; 4.16; HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategories 3.6; HyperfiniteLengthCategories 4.11; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartII 4.13; HyperfiniteLengthCategoriesPartII 5.14.

Locators: OAI26lib ER/HX/Tel.lean (Hom.range_bot_iff, Hom.rank_eq_zero, Hom.partSum, Hom.partSum_emptyP, Hom.partSum_fullP, Hom.partSum_plus, Hom.ipred_constant, Hom.sum_of_steps); ER/HX/HSum.lean (Hom.sum_reindex, Hom.sum_pair, Hom.sum_bool, Hom.copies_two_ker).

*Status:* T1.

**Checks.**

- *The hypothesis on id + id.* If id + id = 0 on an object Y = X ≠ 0, as for a wire on which every element has order 2, and f = id, then the sum of two copies (b = 1) is f + f = 0, whose kernel X is larger than ker f = ⊥.
- *b = 0.* The sum of one copy of f is f, and (e) holds with no hypothesis on id + id.

### 5.19 Peeling and triangular rank

Let I be G-small and w : I → ℝˢ legal (a score).

(a) For legal Y : internal predicates → R and r : I → R with r_i ≤ Y(p + i) − Y(p) whenever i ∉ p and w_i ≤ w_j for every j ∈ p: Σ r ≤ Y(I) − Y(∅).

(b) For a legal family of subobjects U_i of X and a legal r such that, for each i, there are an object Y and a map f : X → Y with U_j ≤ ker f whenever j ≠ i and w_i ≤ w_j, and with r_i ≤ dim f(U_i): Σ r ≤ dim ⋁U.

(c) For a subobject Z of X, legal families of objects A_i and B_i, subobjects U_i of A_i and maps a_i : A_i → X and b_i : X → B_i (all legal), with a_i(U_i) ≤ Z, and U_j ≤ ker(b_i∘a_j) whenever i ≠ j and w_i ≤ w_j: Σ_i dim (b_i∘a_i)(U_i) ≤ dim Z. In particular, with range a_i ≤ Z and b_i∘a_j = 0 whenever i ≠ j and w_i ≤ w_j: Σ_i rank(b_i∘a_i) ≤ dim Z.

(d) For a legal family A of objects and a map D : ΠA → ΠA with every eval_i∘D∘single_i injective and eval_i∘D∘single_j = 0 whenever i ≠ j and w_i ≤ w_j: D is bijective.

Route (T1).
- (a) w is internal (HyperfiniteLengthCategories §4.10(c)). By transfer (HyperfiniteLengthCategories §2.5) on the finite type, "j comes after i" if w_i < w_j, or w_i ≤ w_j and j comes after i in an enumeration, is an internal strict total order, and the set p(i) of the j after i has w_i ≤ w_j for j ∈ p(i). Telescoping over a strict total order (HyperfiniteLengthCategoriesPartII §4.13(a)) gives Σ_i (Y(p(i) + i) − Y(p(i))) = Y(I) − Y(∅), and Σ is monotone.
- (b) (a) with Y(p) = dim ⋁(U_i if i ∈ p, else ⊥), for which Y(∅) = 0. For q = p + i, the join over p lies in that over q and in ker f, and U_i lies in the join over q; 3.12(c) on the join over q gives r_i ≤ dim f(U_i) ≤ Y(q) − Y(p).
- (c) (b) for the family a_i(U_i), with f = b_i (U_j ≤ ker(b_i∘a_j) says a_j(U_j) ≤ ker b_i, by 3.12(b)), and ⋁ ≤ Z.
- (d) (c) with Z = range D, a_i = D∘single_i and b_i = eval_i gives Σ_i dim A_i ≤ rank D, the diagonal blocks being injective (3.13(a)); and Σ_i dim A_i = dim ΠA (4.17(d)); then 3.13(a).

*Needs:* 3.9; 3.12; 3.13; 4.15; 4.16; 4.17; HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategories 4.10; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartII 4.13.

Locators: OAI26lib ER/HX/Peel.lean (NSA.peel_chain, Obj.Sub.peel, Obj.Sub.triangular, Obj.Sub.triangular_rank); ER/HX/Advance.lean (Hom.bijective_of_lower). OAI26TSF §7.3.4, the paragraph on rank and invertibility of triangular matrices (pp. 134–135), treats the lower triangular case with a short ordered index; the library orders by scores w.

Comparison: the classical statements behind (c) and (d) are elementary linear algebra: the rank of a block triangular operator is at least the sum of the ranks of its diagonal blocks, and a block triangular operator with invertible diagonal blocks is invertible. For matrices over a commutative ring the second is Mathlib `Matrix.BlockTriangular.det`: the determinant of a block triangular matrix is the product of the determinants of its diagonal blocks. They are proved here in the collection's form, with values in R, an internal index and scores.

*Status:* T1.

**Checks.**

- *Scores and triangularity, in matrix terms.* For I = {0, 1} with w_0 = 0 < w_1 = 1, the hypothesis of (d) asks only that the block from 1 into 0 vanish: D = [[D₀₀, 0], [D₁₀, D₁₁]], lower triangular. Over 𝔽₂ with 1 × 1 blocks, [[1, 0], [1, 1]] is invertible. With w_0 = w_1 both off-diagonal blocks must vanish. Without the vanishing condition, [[1, 1], [1, 1]] over 𝔽₂ has injective diagonal blocks and determinant 0, and is not bijective.
- *The direction of the condition.* With w_0 < w_1, the pair (i, j) = (1, 0) has w_1 > w_0, so the block from 0 into 1 is free; requiring instead the vanishing for w_i ≥ w_j would make D upper triangular, which is the same theorem for the reversed score −w.

### 5.20 Iterated composites and their costs

Let V be an object, n ∈ ℕˢ G-moderate and f : ℕˢ → End V legal.

(a) There is a legal family advance(n, f, k) of endomorphisms of V (k ∈ ℕˢ) with advance(n, f, 0) = id and advance(n, f, k + 1) = f_k∘advance(n, f, k) for k < n.

(b) For legal f, g, a : ℕˢ → maps (f_i : X → X, g_i : Y → Y, a_i : X → Y) with a_(i+1)∘f_i = g_i∘a_i for i < n: a_n∘advance(n, f, n) = advance(n, g, n)∘a_0.

(c) For f on X as in (b) and a legal family of subobjects U_i of X (i ∈ ℕˢ) with f_i(U_i) ≤ U_(i+1) for i < n: advance(n, f, k)(U_0) ≤ U_k for k ≤ n. For p ∈ R: if dim U_(i+1) − dim f_i(U_i) ≤ p for every i < n, then dim U_n − dim advance(n, f, n)(U_0) ≤ res(n)·p; and if dim(U_i ⊓ ker f_i) ≤ p for every i < n, then dim(U_0 ⊓ ker advance(n, f, n)) ≤ res(n)·p.

(d) For legal F : ℕˢ → R with F(i + 1) ≤ F(i) + p for every i < n: F(n) ≤ F(0) + res(n)·p.

Route (T1).
- (a) Span = [n + 1] is G-small (HyperfiniteLengthCategoriesPartII §4.12(a)). On Π_Span V the map T = Π_i (eval_i − [i ≠ 0]·f_(i−1)∘eval_(i−1)) has eval_i∘T∘single_i = id, and eval_i∘T∘single_j = 0 for j ≠ i with value(i) ≤ value(j). 5.19(d), with w the value, makes T bijective. Put advance(k) = eval_k∘T⁻¹∘single_0, indices clipped at n. Then T(T⁻¹ single_0 x) = single_0 x, read at 0 and at k + 1, gives the two identities.
- (b) E_i = a_i∘advance(i) − advance(n, g, i)∘a_0 has E_0 = 0 and E_(i+1) = g_i∘E_i, so rank E_(i+1) ≤ rank E_i. Descending telescoping (HyperfiniteLengthCategoriesPartII §4.13(e)) gives rank E_n ≤ 0, and 5.18(a).
- (c) For A_i = advance(i)(U_0): D(A_(i+1), U_(i+1)) ≤ D(f_i A_i, f_i U_i) ≤ D(A_i, U_i) (3.14(b)); descend from D(A_0, U_0) = 0, k being G-moderate as 0 ≤ k ≤ n. Second: dim U_n − dim A_n ≤ D(U_n, A_n) (3.14(b)), and D(U_(i+1), A_(i+1)) ≤ D(U_(i+1), f_i U_i) + D(f_i U_i, f_i A_i) ≤ p + D(U_i, A_i), by the triangle inequality and D(U_(i+1), f_i U_i) = dim U_(i+1) − dim f_i U_i; then (d). Third: A_i ≤ U_i, so dim(A_i ⊓ ker f_i) ≤ p and 3.12(c) gives −dim A_(i+1) ≤ −dim A_i + p; then (d), and 3.12(c) for advance(n) on U_0.
- (d) F(n) − F(0) = Σ_(i<n) (F(i + 1) − F(i)) ≤ Σ_(i<n) p = res(n)·p (HyperfiniteLengthCategoriesPartII §§4.12(b) and 4.13(e)).

*Needs:* 3.12; 3.13; 3.14; 4.15; 4.16; 4.17; 5.18; 5.19; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartII 4.13.

Locators: OAI26lib ER/HX/Advance.lean (Hom.Advance.drive, Hom.Advance.path, Hom.Advance.small, Hom.advance, Hom.advance_zero, Hom.advance_succ); ER/HX/Journey.lean (NSA.Legal.pay_steps, Hom.advance_square, Hom.advance_in, Hom.advance_short, Hom.advance_null). OAI26TSF §7.3.4 (p. 135) forms all partial products at once by solving a unipotent system, as in (a).

*Status:* T1.

**Checks.**

- *The order of composition.* advance(n, f, 2) = f_1∘f_0 for n ≥ 2, not f_0∘f_1. In matrix terms on K², with f_0 = [[0, 1], [0, 0]] and f_1 = [[0, 0], [1, 0]] acting on columns, f_1∘f_0 = [[0, 0], [0, 1]] while f_0∘f_1 = [[1, 0], [0, 0]].
- *n = 0 and n = 1.* For n = 0, advance(0, f, 0) = id and both bounds of (c) read 0 ≤ res(0)·p = 0. For n = 1, advance(1, f, 1) = f_0, and the first bound of (c) is its own hypothesis at i = 0, as res(1) = 1.
- *The sign of p.* For n ≥ 1 the hypotheses of (c) force p ≥ 0: f_i(U_i) ≤ U_(i+1) gives dim U_(i+1) − dim f_i(U_i) ≥ 0, and dimensions are ≥ 0. (d) holds for every p ∈ R.

### Examples

Sums of copies of a map over [2^b]. Block-triangular maps on Π_I A with injective diagonal blocks. The family advance(n, f, k) of partial composites of a legal sequence of endomorphisms, with its costs.

### Dependencies

5.18 uses 3.9, 3.12 and 4.16, with HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategories 3.6; HyperfiniteLengthCategories 4.11; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartII 4.13; HyperfiniteLengthCategoriesPartII 5.14. 5.19 uses 3.9, 3.12, 3.13 and 4.15–4.17, with HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategories 4.10; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartII 4.13. 5.20 uses 3.12–3.14, 4.15–4.17, 5.18 and 5.19, with HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartII 4.13.

## Downstream consumers

- HyperfiniteLengthCategoriesPartIV, flags of an object, uses 1.1, 2.8, 3.9, 3.12–3.14, 4.16 and 4.17.
- HyperfiniteLengthCategoriesPartV, the selection oracle and rich families, proves its rich families closed under the constructions of 2.4, 2.6 and 3.9–4.17.
- HyperfiniteLengthCategoriesPartVI, the flag arena, its views and flag geometry, uses 0.21, 2.8, 3.9 and 3.14–4.17.
- The planned roadmaps of the same collection that work in length categories at a scale cite the sections of Layers 1–5 by the numbering of the Conventions: RestrictionToSynchronizedIntervals, VerticalFluxReduction, RestrictionSpacesOfStations, GlobalAndLocalRegisters, ExtractionOfGaussianFlags, InterpolationAtRetainedPlaces, ObstructionToMixing, SamplingFromExpandingNets and InternalWeakCurves, in their several parts. VerticalFluxReduction, ExtractionOfGaussianFlags, InternalWeakCurves and ObstructionToMixing read relative ranks with values in an ordered abelian group from 0.21.

## Scope and ownership

This roadmap owns:
- the relative-rank laws with values in a linearly ordered abelian group (0.21), which belong with the Conventions of ContinuousRankLatticesAndFiltrationsPartIII, whose clauses they read in Γ;
- precisions, precision orders, signatures and the ordinary signature (Layer 1);
- length categories at a scale, pins, the lattice of zones, detection, rank–nullity, modularity and leakage of zones, and algebraic length categories (Layer 2);
- objects, subobjects, relations, maps, images and kernels, isomorphisms, automorphism groups and endomorphism rings, subobjects as objects and quotients, and the calculus of Layers 2 and 3 in every algebraic length category (Layer 3);
- hyperfinite products, meets, sums, joins, weights and the dimension of a hyperfinite product (Layer 4);
- telescoping of maps, peeling, triangular rank and iterated composites (Layer 5).

It leaves to named roadmaps, and states none of:
- internal types, the standard embedding, transfer and the quotation ★, internal maps, products, predicates, finiteness and cardinality, [n], Dyn and box, testable types and probes with their retracts, spaces, laws, plots and legality, the closure rules, packing, sections, presented families and legal selection: stated by HyperfiniteLengthCategories §§2.4, 2.5, 3.6, 3.8 and 4.9–4.12;
- scales, their values and order, moderate and tiny elements, the residue field R_G with val and res, G-small types, residue sums, telescoping over internal predicates and on [n], and internal bijections: stated by HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.5–2.7, 4.12, 4.13 and 5.14; 1.1(b) here is the citation of its §§1.2(c)–(d) and 4.12(a);
- the laws of relative rank and rank distance for real-valued isotone and positive valuations: stated by ContinuousRankLatticesAndFiltrationsPartIII §§2.1–2.3, 3.1 and 3.2;
- abelian groups and their homomorphisms, lattices, modular lattices, Galois connections, order isomorphisms, groups, actions, rings and units: already in the library (Mathlib, Exact supplier contracts below).

This roadmap does not construct any length category at a scale (2.4 defines the notion, 1.3 gives a signature, not a length category), and it does not treat the collection's top-level proofs of its theorems on ranks. Of the library's folders RC/HX and ER/HX it does not treat the files outside those named above (in RC/HX the bars, rolls, Compact, Finite, Hyper and Simp files; in ER/HX all but Tel, HSum, Peel, Advance and Journey).

Comparisons, applied to no length category: DimensionModulesAndDefinableSubspaces §§1.1, 3.4, 4.1 and 4.6 (strict calculi over a commutative ring, real values, (P6) as an axiom; 2.7 and 3.12); NonstandardExtensionsAndTransfer §§2.3 and 3.6 (internal maps and hyperfinite sums in ultrapowers, classical counterparts of the internal maps and residue sums used here, whose universe is that of HyperfiniteLengthCategories); and the manuscript OAI26TSF (2.4, 2.7, 2.8, 3.14, 4.15–4.17, 5.19, 5.20).

## Exact supplier contracts

### From Mathlib

- `AddCommGroup`, `AddSubgroup`, `QuotientAddGroup.mk`: the groups of pins and arrows, the subgroups of elements of zones, and the elements of an object as classes (2.4, 3.9).
- `AddMonoidHom.id`, `AddMonoidHom.comp`, `AddMonoidHom.prod`, `AddMonoidHom.fst`, `AddMonoidHom.snd`, `AddMonoidHom.inl`, `AddMonoidHom.inr`, `AddMonoidHom.single`, `AddMonoidHom.pi`, `Finset.sum`: transferred in the ordinary signature, with their defining identities (1.3).
- `PartialOrder`, `Lattice`, `BoundedOrder`, `IsModularLattice`, `GaloisConnection`, `OrderIso`: the order structure of zones and subobjects (1.1, 2.6, 2.7, 3.9, 3.12, 3.13).
- `Group`, `MulAction`, `Ring`, `Units`: automorphisms and endomorphisms (3.13).
- `LinearOrder`, `IsOrderedAddMonoid`: the linearly ordered abelian groups of 0.21 and 2.22.
- `Submodule.eq_of_le_of_finrank_eq`, `LinearMap.finrank_range_add_finrank_ker`, `Submodule.gc_map_comap` and the `IsModularLattice` instance of `Submodule`: the instance 2.22(c) and the Checks of 3.23.
- `Matrix.BlockTriangular.det`: the classical comparison of 5.19.

### From Tau Ceti

No declaration of the pinned Tau Ceti is used.

### From TauCetiRoadmap.HyperfiniteLengthCategories

- §2.4(c): the standard internal type of a standard type (1.3).
- §2.5: transfer and the quotation ★ (1.3, 5.18, 5.19).
- §3.6: internal maps, internal products and pairs, internal predicates with membership, internal finiteness and cardinality, [n], and the type Dyn of tagged internal values with box (1.2, 1.3, 2.4, 5.18).
- §3.8(b), (d): testable types (internally finite, of cardinality at most a standard power of the horizon), probes, and every testable type an internal retract of a probe (1.3, 2.4, 3.9, 3.11).
- §4.9(b), (d): spaces with plots, laws, legal elements and families, and the rule that a legal function sends legal arguments to legal values and plots to plots (1.2, 2.4, 2.5, 3.9, 4.15, 4.16).
- §4.10(a), (c): the space of an internal type, and that a legal function on a testable type is internal (1.2, 1.3, 5.19).
- §4.11(a), (b): ★ preserves plots, and definitions by cases with legal condition and branches are legal (1.3, 2.5, 4.15, 4.16, 5.18).
- §4.12(a)–(e): packing; packed families are plots over a testable index; legal dependent families over a testable index are internal sections; presented families (over a testable index a family under a presented law is legal if and only if it has a legal family of witnesses); legal selection over doubly indexed families (1.3, 3.9, 3.11, 4.15, 4.16).

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartII

- §1.1(a): the relations ≼_g and ≺_g (1.1).
- §1.2(b)–(d): v(G) ≥ 2, the order of scales, and G-moderate and G-tiny elements (1.1).
- §2.5(a) and §2.6(a): the maximal moderate subfield, R_G as a subfield of ℝˢ with val and res, and that distinct elements of R_G differ by an amount that is not tiny (1.1).
- §2.7(d): G-small internal types, internally finite with G-moderate internal cardinality, are testable (1.2, 1.3, 2.4, 4.15).
- §4.12(a)–(b): small types, closed upward along the order of scales, under products, and containing [n] for G-moderate n and the standard internal types of finite types; the residue sum Σ over a G-small type, additive, compatible with subtraction, monotone, with Σ of a constant c equal to res(|I|ₕ)·c (1.1, 2.4, 4.17, 5.18–5.20).
- §4.13(a), (c), (d), (e): telescoping over an internal strict total order; the non-increasing and the additive forms over internal predicates; and Σ_(i<n)(f(i + 1) − f(i)) = f(n) − f(0) with its ascending and descending consequences for G-moderate n (4.16, 4.17, 5.18–5.20).
- §5.14(f): internal bijections (5.18).

### From TauCetiRoadmap.ContinuousRankLatticesAndFiltrationsPartIII

- Conventions: (V1), (V2), isotone and positive valuations, the relative rank rel and the rank distance rd.
- §§2.1, 2.2, 2.3, 3.1 and 3.2, with their routes, which 0.21 reads with values in a linearly ordered abelian group Γ; 2.8 applies §§2.1(b), (d), (e), (h) and 2.3(a) to the dimension of zones through 0.21.
- 0.21 belongs with the Conventions of that roadmap; it is this roadmap's own section, and the package adds no section to that roadmap.

## References

- [OAI26TSF] OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, preprint, 2026, in the authors' repository openai/math at commit 25d68c0. Machine-written and not refereed. Definition 5.1 (p. 73); Definition 7.10 (p. 132); §7.3.4 (pp. 134–135), with the paragraph on triangular matrices; Definition 7.12 and §7.3.5 (p. 136); Definitions 7.13 and 7.15 and Lemma 7.16 (p. 137).
- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, folder lean/OAI of openai/math at commit 25d68c0. Machine-written and not refereed. The files under lean/OAI/NumberTheory/RankCircuits/HX and lean/OAI/NumberTheory/EllipticRank/HX named at each section.
