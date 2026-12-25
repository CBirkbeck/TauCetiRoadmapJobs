# Roadmap: hyperfinite length categories, part IV

**Summary.** The programme this roadmap serves ends in three results that the source collection's formal assemblies reach from named inputs: every zero of the completed L-function of an elliptic curve over ℚ lies on the central line Re s = 1 (ZerosOfEllipticLFunctions); the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing); and Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). Those assemblies use the sampling theorem of SamplingFromExpandingNetsPartII, whose metric on flags comes from the arena of views of HyperfiniteLengthCategoriesPartVI, which is built on the points of a chart stated here. This roadmap states the flags of an object of a length category with their integrals and distances, and proves none of the three results.

Fix a scale G of the collection's hyperreals ℝˢ, with residue field R_G, a length category C at G and an object V of C. The subobjects of V form a bounded modular lattice Sub V with a strictly increasing modular length dim : Sub V → R_G. A *flag* on V is a legal decreasing family of subobjects X_t (t ∈ ℝˢ), equal to V up to the least point and to 0 above the greatest point of a *grain*, an internally finite set of G-moderate scores of G-moderate internal cardinality, and constant between consecutive points. Every operation is legal, and every length, integral and distance takes values in R_G.

The headline theorems:

- *The lattice and the sum.* The flags on V form a modular lattice under the levelwise meet and join. For flags X, Y and c ∈ Sub V, the cut (X + Y)_t lies below c exactly when X_a ⊓ Y_b ≤ c for all a, b with t ≤ a + b. The sum is commutative with the zero flag as neutral element, and it is not associative.
- *The joint frame.* Any two flags X, Y have a common frame, a family of steps pre_i ≤ post_i of Sub V along which every legal R_G-valued function telescopes from 0 to V, in which they have codes x, y with x + y ordered. Hence tr X = Σ_i res(x_i)·mass(i), pair(X, Y) = Σ_i res(x_i)·res(y_i)·mass(i) and d₁(X, Y) = Σ_i |res x_i − res y_i|·mass(i), where mass(i) = dim post_i − dim pre_i.
- *Supermodular lifts.* If h : Sub V → R_G is legal and supermodular, the layer integral lift(X, h) of t ↦ h(X_t) satisfies lift(X, h) + lift(Y, h) ≤ lift(X + Y, h) and is concave along the segments from X to Y; for submodular h both inequalities reverse. In particular pairing with a fixed flag is superadditive and supermodular.
- *Points at a coarser scale.* For a scale g ≤ G and a chart at g (an object with a unit u > 0 of R_G making dim V/u moderate at g), the points ⟨X⟩ of the flags X of g-moderate box, where ⟨X⟩ ≤ ⟨Y⟩ when the overlap of X over Y is chart-tiny, form a lattice with a sum and a superadditive, supermodular pairing into the residue field R_g.

HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII supply the universe and legality, the scales with their residue fields, residue integrals and sums, and the length categories with Sub V and maps. MatroidOptimization receives from this roadmap the Lovász extension along chains of an arbitrary lattice, the general form of the supermodular lifts. ContinuousRankLatticesAndFiltrations is the real-valued counterpart, filtrations of a complete continuous rank lattice, with which this roadmap compares its operations. HyperfiniteLengthCategoriesPartV and HyperfiniteLengthCategoriesPartVI continue the flag calculus with rich flags, arenas and the geometry of flags.

Below, Layer 1 defines grains, flags, the cutwise operations and the lattice of flags, the sum and the cone operations; Layer 2 defines pieces with their residue integral and the layer integrals (lifts, trace, overlap, the L¹ distance and leakage along maps); Layer 3 develops frames and codes, the joint frame of two flags, supermodular lifts with moments and the pairing, the cone identities and filtered maps, and states the calculus of two finite chains in any modular lattice; Layer 4 passes to a coarser scale through charts and their points.

## Conventions

- **Numbering.** The other parts of the family and the roadmaps that use this one cite its sections as §1–§13 with their clause letters; here the minor id is that number, and every clause letter is kept. A citation "§n" or "§n(x)" of this roadmap means the section with minor id n and its clause.

  | Cited as | Here | Subject |
  | --- | --- | --- |
  | §§1–4 | 1.1–1.4 | grains; flags; cutwise operations and indicators; combining scores, cone operations and moves |
  | §§5–7 | 2.5–2.7 | the mesh measure and pieces; layer lifts; trace, distances and leakage |
  | §§8–11 | 3.8–3.11 | frames and codes; the joint frame; supermodular lifts, moments and the pairing; cone identities, bounds and filtered maps |
  | §§12–13 | 4.12–4.13 | charts; points of a chart |

  Two units have no counterpart in that numbering: 3.14 (two finite chains in a modular lattice, a general statement that belongs in ContinuousRankLatticesAndFiltrationsPartIII) and the clause 4.13(e) (the uniform bound over every testable index type).
- **The family.** The universe, transfer, internal maps, internal finiteness and cardinality, ℝˢ, testable types and probes, laws, plots, legal and presented families and the closure rules of legality are HyperfiniteLengthCategories §§2.5, 3.6–3.8 and 4.9–4.12. The growth relations ≼_g, ≺_g, ≤ₐ_g and =ₐ_g in an ordered field, scales with their value v(G) and order, the horizon H, G-moderate and G-tiny elements (|x| ≤ v(G)^n for a standard n; |x| < v(G)^(−n) for every standard n), the residue field R_G with res = res_G : ℝˢ → R_G (0 off the moderate elements) and the representative map val : R_G → ℝˢ (an ordered field embedding with res(val r) = r), square roots in R_G, legality on R_G and G-small types (internally finite, of G-moderate internal cardinality), moderate bounds and legal choices of extrema, the testable mesh with its points c(t) ∈ [0, v(G)], internal measures, residue integrals ∫ᴿ f dμ, G-light internal finite sets and residue sums Σ_i over G-small types with their telescoping are HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6, 2.7, 3.8, 3.9 and 4.10–4.13. Precisions, signatures, length categories, the bounded modular lattice Sub V with dim and the leakage D(a, b) = dim a − dim(a ⊓ b), maps f : V → W with sums, images f(a), preimages f⁻¹(b) and rank f = dim f(⊤), isomorphisms and automorphism groups, and hyperfinite joins ⋁_i u_i over G-small types (⋁_i u_i ≤ p iff every u_i ≤ p, for legal u) are HyperfiniteLengthCategoriesPartIII §§1.1, 1.2, 2.4, 2.8, 3.9, 3.12–3.14 and 4.16. In each of these three roadmaps the section with minor id N is the one the family cites as §N, and the ids k.N cited here are the ones the layers of these roadmaps are expected to give their sections; they are written like every other supplier citation, with the roadmap's full name and the section sign (`HyperfiniteLengthCategoriesPartII §2.6`).
- **Standing data.** G is a scale, C a length category at G, and V, W, U are objects; in 1.3, 1.4, 2.6 and 4.12 they may be objects of length categories at G with different signatures. dim V = dim ⊤, dim ⊥ = 0, and dim is strictly increasing and modular (HyperfiniteLengthCategoriesPartIII §3.9(c)). "Moderate" and "tiny" mean at G unless another scale is named.
- **Legality.** "Legal" for an operation means legal in all its arguments, objects included. Each section ends its statement with a clause "Legal: …", which says that each operation listed is legal in this sense; for a family indexed by a testable type, "legal" is the notion of HyperfiniteLengthCategories §4.9.
- **Sources and status.** OAI26TSF is the manuscript *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, cited by printed number and page. OAI26lib is the collection's formal library at commit 25d68c0, cited by path and declaration name in plain type, with F = lean/OAI/NumberTheory/RankCircuits/Flags; these are the library's names, not names of this roadmap. Both texts are machine-written and unrefereed, and serve as comparisons and locators. Cor18 is cited for the classical theory of filtrations of a modular lattice of finite length. Every section carries a status. *T1*: the route written is complete from Mathlib, the cited sections and earlier sections. *T2*: the statement is exact, and the route names the steps of the formal library's proof in order with what each takes; the detailed proof is the library's at the files named. "Proved in the collection's Lean development" means that the library has a declaration with a closed term for the statement; nothing is built here.
- **Notation.** X_t is the cut of a flag X at t. 0_t = ⊤ for t ≤ 0 and ⊥ for t > 0 (the cuts of the zero flag). [P] is 1 when P holds and 0 otherwise. For a grain s, ceil_s x is the least element of s that is ≥ x (for x ≤ hi s). An interval (a, b] of ℝˢ is {t : a < t ≤ b}.
- **Conventions with witnesses.**
  - *Cuts are decreasing and left-continuous.* A flag on s = {x_1 < ⋯ < x_n} has the cut ⊤ for t ≤ x_1, X_(x_k) on (x_(k−1), x_k] and ⊥ for t > x_n. For the indicator 1_u (1.3(c)): the cut is ⊤ at t = 0, u at t = 1/2 and at t = 1, and ⊥ at t = 3/2. A right-continuous convention would give u at t = 0.
  - *Lifts are normalised by the zero flag.* lift(X, h) integrates h(X_t) − h(0_t), so tr const_a = res(a)·dim V, and tr const_(−1) = −dim V. Normalising by h(⊥) alone would give a divergent integral: the cut ⊤ persists to −∞.
  - *The direction of the overlap.* over(X, Y) integrates D(X_t, Y_t), the part of X_t outside Y_t: over(1_u, 0) = dim u and over(0, 1_u) = 0.
  - *Scaling by a nonpositive factor gives the zero flag.* scale(X, a) = 0 for a ≤ 0; scale(1_u, −1) = 0, not a reflected flag.
  - *The mesh measure lives on (a, b].* With e = 3/10, the points of the mesh measure on (−7/10, 11/10] are i·e for i = −2, …, 3; its mass is 9/5 = b − a, and the mean of t is 3/20, within 1/20 of (a + b)/2 = 1/5.
  - *Residues vanish off the moderate elements.* res(x) = 0 for x not G-moderate. A piece vanishes at every t that is not moderate, since it vanishes outside (−b, b] for a G-moderate b, and every t in (−b, b] is moderate (2.5(c)).
- **Words with other meanings.** A *flag* is not Mathlib's `Flag` (a maximal chain of a partial order). A *frame* (3.8) is a presentation of a chain of subobjects, not a frame of a locale or a vector space. A *chart* (4.12) is an object with a unit, not a chart of a manifold. *line(a, b)* (2.5) is a measure on ℝˢ; the "lines of a plane" in the Checks are subobjects of dimension 1 of an object of dimension 2. The *box* of a flag (1.2) is a bound, and a *box map* (1.3(b)) an operation.
- **Formal statements.** The headlines of Layers 1–4 are about flags of an object of a length category at a scale, whose carriers (ℝˢ, scales and R_G, legality, length categories and Sub V, from HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII) are not in the pinned Mathlib or Tau Ceti. The roadmap's Lean file states the general calculus of 3.14 against the pinned Mathlib (its frame identities (i) and the integral identity and pairing formula of (iv)), and its docstring names the headlines of Layers 1–4 and the carriers they need.

## Layer 1: flags, their lattice and the cone operations

This layer defines the objects. A grain is the internally finite set of scores where a flag may jump; a flag is a decreasing legal family of subobjects constant between the points of a grain. Cutwise operations make the flags a modular lattice, and the sum and its relatives (shift, scale, segments, clamps) are defined through one operation, combine, characterised by a cut criterion.

### 1.1 Grains

A *grain* s (at G) is a G-light internal finite set of hyperreals that is nonempty and whose elements are G-moderate. Its index type, the internal subtype of its elements, is G-small; card s is its internal cardinality; lo s and hi s are its least and greatest elements; for x ≤ hi s, ceil_s x is the least element of s that is ≥ x. The constructions are: the singleton {x} for G-moderate x; the union s ∪ r; for a nonempty G-small type I and f : I → ℝˢ with G-moderate values, the image grain {f(i)}, defined for every such f as the internal image of the packed map of f (HyperfiniteLengthCategories §4.12); φ(s) for a legal φ : ℝˢ → ℝˢ that is G-moderate on s; and s + r = {a + b : a ∈ s, b ∈ r}.

**Statement.**

(a) lo s and hi s lie in s, and lo s ≤ x ≤ hi s for x ∈ s. For x ≤ hi s: ceil_s x ∈ s, x ≤ ceil_s x, ceil_s x ≤ y for every y ∈ s with x ≤ y, and ceil_s x = x for x ∈ s.

(b) The constructions have the elements written: the elements of {f(i)} are the values f(i) when f is legal and I is testable, those of φ(s) are the φ(x), x ∈ s, and those of s + r the sums. For internally finite I and every f : I → ℝˢ, the internal cardinality of the image grain {f(i)} is at most that of I.

(c) Legal: the grain in its elements, the constructor, singletons, unions, images, φ(s) and sums.

Route (T1).
- (a) Transfer (HyperfiniteLengthCategories §2.5) of the facts on minimum, maximum and the least element of {y ∈ S : y ≥ x} for a finite nonempty set S of reals (Mathlib `Finset.min'`, `Finset.max'`).
- (b) A legal family on a testable type is internal (HyperfiniteLengthCategories §4.10(c)); the image of an internal map is the transfer of `Finset.image`, with the bound of `Finset.card_image_le`, so the image grain is G-light (HyperfiniteLengthCategoriesPartII §4.12(a)); moderate elements are closed under sums (HyperfiniteLengthCategoriesPartII §1.2(d)), and card(s + r) ≤ card s · card r is G-moderate.
- (c) The closure rules of legality (HyperfiniteLengthCategories §4.11), with legality on G-small types (HyperfiniteLengthCategoriesPartII §2.7(d)).

*Needs:* HyperfiniteLengthCategories §2.5; HyperfiniteLengthCategories §3.6; HyperfiniteLengthCategories §3.7; HyperfiniteLengthCategories §3.8; HyperfiniteLengthCategories §4.9; HyperfiniteLengthCategories §4.10; HyperfiniteLengthCategories §4.11; HyperfiniteLengthCategories §4.12; HyperfiniteLengthCategoriesPartII §1.2; HyperfiniteLengthCategoriesPartII §2.7; HyperfiniteLengthCategoriesPartII §4.10; HyperfiniteLengthCategoriesPartII §4.12; Mathlib `Finset.min'`, `Finset.max'`, `Finset.card_image_le`.

Locators: OAI26lib F/Grain.lean (Grain, card, lo, hi, lo_mem, hi_mem, lo_le, le_hi, single, mem_single, mem_union, imagePoints, mem_imagePoints, card_imagePoints, image, mem_image, map, mem_map, mem_add, ceil, ceil_mem, le_ceil, ceil_le, ceil_of_mem, and the legality lemmas); proved in the collection's Lean development.

*Status:* T1.

**Checks.**
- *A singleton.* For s = {x}: lo s = hi s = x, and ceil_s t = x for every t ≤ x.
- *The cardinality bound is for every map.* For I = [3] and the constant map f = 5, the image grain is {5}, of internal cardinality 1 ≤ 3. The bound holds for every f because the image is taken of the packed map; the description of its elements as the values f(i) needs f legal on a testable I.

Comparison: a grain is the jump set of a flag, the collection's internal counterpart of the finite set of jumps Jump(f) of a filtration of a modular lattice of finite length (Cor18 Section 2.2.1).

### 1.2 Flags

For a grain s, a map f : ℝˢ → Sub V is *grained by s* if (i) f(t) ≤ f(u) whenever every x ∈ s with t ≤ x satisfies u ≤ x; (ii) f(t) = ⊤ when t ≤ x for all x ∈ s; and (iii) f(t) = ⊥ when x < t for all x ∈ s. A *flag* X on V is a legal map t ↦ X_t (its *cuts*) from ℝˢ to Sub V that is grained by some grain; X *lies on* s if its cut map is grained by s. X is *within [a, b]* if X_t = ⊤ for t ≤ a and X_t = ⊥ for t > b, and *has box b* if it is within [−b, b]. X ≤ Y means X_t ≤ Y_t for all t, and flags with the same cuts are equal. For G-moderate a, const_a is the flag with cuts ⊤ for t ≤ a and ⊥ for t > a, and 0 = const_0.

**Statement.**

(a) Flags are antitone. If X lies on s, then it lies on every grain containing s; it is within [lo s, hi s]; X_t = X_(ceil_s t) for t ≤ hi s; and if X_x ≤ Y_x for all x ∈ s, then X ≤ Y. Every flag has a box b ≥ 0 that is G-moderate, and any two flags lie on a common grain.

(b) Flags carry the law presented by (grain, cut map) (HyperfiniteLengthCategories §4.9(c)), and every flag is legal. For a testable type I and flags X_i on objects U_i (the family U need not be legal), the family (X_i) is legal iff the cut maps form a legal family and some legal family of grains s_i has X_i on s_i. A legal family of flags has a common box b ≥ 0 that is G-moderate. Legal: the cut map, the constructor and const.

(c) const_a lies on every grain containing a; a ≤ b gives const_a ≤ const_b; and for G-moderate a, b, X is within [a, b] iff const_a ≤ X ≤ const_b.

Route (T1).
- (a) (i) with u ≤ t gives antitonicity. For t ≤ hi s the elements of s that are ≥ t and those that are ≥ ceil_s t coincide (1.1(a)), so (i) in both directions gives X_t = X_(ceil_s t). X ≤ Y follows from the ceilings below hi s and from ⊥ above it. A box is max(−lo s, hi s), which is ≥ 0 since lo s ≤ hi s; two flags lie on the union of their grains.
- (b) The criterion for presented families (HyperfiniteLengthCategories §4.12(d)). The common box is a G-moderate bound of the legal family max(−lo s_i, hi s_i) (HyperfiniteLengthCategoriesPartII §3.8(c)).
- (c) From the definitions.

*Needs:* 1.1; HyperfiniteLengthCategories §4.9; HyperfiniteLengthCategories §4.12; HyperfiniteLengthCategoriesPartII §1.2; HyperfiniteLengthCategoriesPartII §3.8; HyperfiniteLengthCategoriesPartIII §3.9.

Locators: OAI26lib F/Flag.lean (Grained, Flag, Within, box, On, ext, le_iff, antitone, On.mono, On.within, On.ceil, On.le_of, exists_box, common, Rep, legal_iff, boxes, make, const, legal_const, cut_const, on_const, const_mono, within_iff); proved in the collection's Lean development.

*Status:* T1.

**Checks.**
- *The trivial lattice.* If ⊤ = ⊥ in Sub V, there is exactly one flag on V: all cut maps are equal.
- *Left-continuity.* For scores x_1 < ⋯ < x_n of a grain of X, the cuts are constant on each interval (x_(k−1), x_k]; so the cut at a score is the value on the interval to its left.
- *The box needs both ends.* For s = {−3, 1} the box of the route is max(3, 1) = 3. The value hi s = 1 alone is not a box in general: a flag on s with X_1 ≠ ⊤ has X_(−2) = X_1 ≠ ⊤, so it is not within [−1, 1].

Comparison: the collection's form of a finite-step filtration. A filtration of a modular lattice of finite length is a decreasing, exhaustive, separated and left-continuous map ℝ → X, equivalently a chain from the bottom to the top with decreasing jumps (Cor18 Section 2.2.1). OAI26TSF Definition 3.3 (p. 43) filters a complete rank lattice with real lengths (Definition 3.1, p. 43) over ℝ, left-continuously, with scores of finite second moment; here the jump set is internally finite, the scores are G-moderate, the lengths lie in R_G and no completeness is assumed. OAI26TSF Definition 7.17 (p. 138) has a legal list of steps with internal scores where this roadmap has a legal cut map and a grain. The real-valued finite-step filtrations of ContinuousRankLatticesAndFiltrations §3.2 are the counterpart over a complete continuous rank lattice.

### 1.3 Cutwise operations, the lattice of flags and indicators

**Statement.**

(a) For a legal f : Sub V × Sub W → Sub U that is monotone in both arguments, with f(⊥, ⊥) = ⊥ and f(⊤, ⊤) = ⊤, the map zip(X, Y, f)_t = f(X_t, Y_t) is a flag, which lies on s and is within [a, b] when X and Y are. X ⊓ Y and X ⊔ Y are the zips of ⊓ and ⊔; with them the flags on V form a modular lattice. A *cut map* V → W is a monotone legal φ : Sub V → Sub W with φ(⊥) = ⊥ and φ(⊤) = ⊤. It acts on flags by (φX)_t = φ(X_t), monotonically; the action keeps grains and "within [a, b]", fixes const_a and 0, and the identity and composites act as such.

(b) For a monotone legal f : Sub V → Sub W and G-moderate a, b, the *box map* box(X, f, a, b) has the cut ⊥ for t > b, ⊤ for t ≤ a with t ≤ b, and f(X_t) otherwise. It is a flag; it lies on s if X does and a, b ∈ s; and it is within [a, b] if a ≤ b.

(c) For u ∈ Sub V the *indicator* 1_u = box(0, constant u, 0, 1) has the cuts ⊤ for t ≤ 0, u for 0 < t ≤ 1 and ⊥ for t > 1. It is within [0, 1] and lies on every grain containing 0 and 1; 1_u ≤ 1_w iff u ≤ w; 1_⊥ = 0 and 1_⊤ = const_1.

(d) Legal: zip, ⊓, ⊔, cut maps (the constructor, the action, the identity and composition), box maps and indicators.

Route (T1). Conditions (i)–(iii) of 1.2 pass through f by monotonicity and the values at the ends, on the union of the grains. The lattice laws and the modular law hold at each t (HyperfiniteLengthCategoriesPartIII §3.9(b)). Box maps: the cases t > b, t ≤ a and the rest; on s, the cut is constant between consecutive points of s since a, b ∈ s. Indicators: 1_u ≤ 1_w is read at t = 1.

*Needs:* 1.2; HyperfiniteLengthCategories §4.9; HyperfiniteLengthCategories §4.11; HyperfiniteLengthCategoriesPartIII §3.9; Mathlib `IsModularLattice`.

Locators: OAI26lib F/Zip.lean (CutMap, ZipOK, zip, cut_zip, On.zip, Within.zip, cut_inf, cut_sup, the Lattice and IsModularLattice instances on flags, map, map_mono, map_const, map_zero, id, comp, boxCuts, boxMap, cut_boxMap, within_boxMap, flag, cut_flag, flag_on, flag_within, flag_le_flag, flag_bot, flag_top, and the legality lemmas); proved in the collection's Lean development.

*Status:* T1.

**Checks.**
- *Indicators.* In an object of dimension 2 with two lines u ≠ w, 1_u and 1_w are incomparable (their cuts at t = 1 are u and w), 1_u ⊓ 1_w = 1_(u⊓w) = 1_⊥ = 0 and 1_u ⊔ 1_w = 1_(u⊔w) = const_1.
- *The order of the cases of a box map.* For a > b, box(X, f, a, b) = const_b: its cut is ⊥ for t > b and ⊤ for t ≤ b, whatever f and X are. Taking the case t ≤ a first would give const_a instead.

Comparison: the levelwise order, join and meet of OAI26TSF Definition 3.5 (p. 44); the lattice of filtrations with levelwise meet and join, and the embedding u ↦ 1_u of the lattice into its filtrations, are Cor18 Section 2.2.9; cut maps are the functoriality of filtrations under non-decreasing maps preserving the bottom and the top (Cor18 Section 2.2.5).

### 1.4 Combining scores, the cone operations and moves

**Statement.**

(a) For a nonempty G-small type I, a legal w : I → ℝˢ with G-moderate values and a legal u : I → Sub V with ⋁_i u_i = ⊤, the *span* span(w, u)_t = ⋁_i [u_i if t ≤ w_i, else ⊥] is a flag on every grain containing all w_i. span(w, u)_t ≤ p iff u_i ≤ p whenever t ≤ w_i; and span(w, u) ≤ X iff u_i ≤ X_(w_i) for all i.

(b) f : ℝˢ × ℝˢ → ℝˢ is *combinable* if it is monotone in both arguments, legal, and G-moderate at G-moderate arguments. For flags X on s and Y on r, combine(X, Y, f) is the span over the grid s × r of the weights f(x, y) and the subobjects X_x ⊓ Y_y. It does not depend on the grains, and it is characterised by: combine(X, Y, f)_t ≤ c iff X_a ⊓ Y_b ≤ c for all a, b ∈ ℝˢ with t ≤ f(a, b). Hence combine(X, Y, f) ≤ Z iff X_a ⊓ Y_b ≤ Z_(f(a,b)) for all a, b; combine is monotone in X and in Y; it lies on a grain g if f(a, b) ∈ g for all a ∈ s, b ∈ r; and for X within [a, b] and Y within [c, d] it is within [f(a, c), f(b, d)].

(c) For a monotone legal p : ℝˢ → ℝˢ preserving G-moderate elements, rescore(X, p) = combine(X, X, (a, b) ↦ p(a)). Its cut at t is ≤ c iff X_a ≤ c whenever t ≤ p(a). It lies on r if p maps the grain s of X into r; it is within [p(a), p(c)] if X is within [a, c]; it is monotone in X. Its cut at t is X_c whenever, for all a (or all a ∈ s, for X on s), c ≤ a holds exactly when t ≤ p(a). For X on s its cut at t is X_(back_s(t)), where back_s(t) is the least a ∈ s with t ≤ p(a), and hi s + 1 if there is none. Cut maps commute with rescoring.

(d) For flags X, Y and G-moderate a, b, t: X + Y = combine(X, Y, +); shift(X, a) = rescore(X, x ↦ x + a); scale(X, a) = rescore(X, x ↦ max(a, 0)·x); seg(X, Y, t) = scale(X, 1 − τ) + scale(Y, τ) with τ = min(max(t, 0), 1); clamp(X, a, b) = (X ⊔ const_a) ⊓ const_b; and clip(X, b) = clamp(X, −b, b). Then:
- (X + Y)_t ≤ c iff X_a ⊓ Y_b ≤ c whenever t ≤ a + b; shift(X, a)_t = X_(t−a); scale(X, a)_t = X_(t/a) for a > 0, and scale(X, a) = 0 for a ≤ 0; clamp(X, a, b)_t is ⊥ for t > b, ⊤ for t ≤ a with t ≤ b, and X_t otherwise;
- + is monotone; X on s and Y on r give X + Y on s + r; X within [a, b] and Y within [c, d] give X + Y within [a + c, b + d], and boxes add;
- shift(X, a) ≤ shift(X′, b) for X ≤ X′ and a ≤ b; shift(·, a) takes "within [c, d]" to "within [c + a, d + a]" and box c to box c + |a|; scale(·, a) takes "within [c, d]" to "within [max(a, 0)c, max(a, 0)d]"; seg keeps "within [a, b]";
- for a ≤ b, clamp(X, a, b) is within [a, b], and equals X when X is within [a, b]; for b ≥ 0, clip(X, b) has box b, and equals X when X has box b;
- X on s and within [a, b] lies on every grain containing all min(max(x, a), b), x ∈ s, and, for G-moderate a ≤ b, on a grain inside [a, b];
- cut maps commute with shift, scale, clamp and clip.

(e) *Moves.* An isomorphism u : V → W gives the cut map a ↦ u(a) and the flag move_u X on W. Moves respect identities and composition; move_u is an order isomorphism from the flags on V to the flags on W with inverse move_(u⁻¹); it commutes with ⊓, ⊔, +, seg, shift and scale, and fixes 0 and const_a; the automorphism group of V acts on the flags on V by moves.

(f) Legal: span, combine, rescore, +, shift, scale, seg, clamp, clip, moves and the action.

Route (T1).
- (a) The join criterion (HyperfiniteLengthCategoriesPartIII §4.16(d)), and (i)–(iii) of 1.2 termwise; for span(w, u) ≤ X, u_i ≤ X_(w_i) ≤ X_t when t ≤ w_i.
- (b) If t ≤ f(a, b): for a > hi s or b > hi r the meet X_a ⊓ Y_b is ⊥; otherwise X_a ⊓ Y_b = X_(ceil a) ⊓ Y_(ceil b) (1.2(a)) is a term of the span, as t ≤ f(a, b) ≤ f(ceil a, ceil b); conversely each term is such a meet. Within: at t ≤ f(a, c) the meet X_a ⊓ Y_c = ⊤ occurs; for t > f(b, d), t ≤ f(a′, b′) forces a′ > b or b′ > d, so every meet is ⊥.
- (c) (b) for one flag (X_a ⊓ X_b ≤ X_a); back_s by transfer of the least element of a finite set.
- (d) t ≤ a′ + a iff t − a ≤ a′; t ≤ a·a′ iff t/a ≤ a′ for a > 0; for a ≤ 0 every rescored score is 0, so scale(X, a) is within [0, 0], hence equal to 0 by 1.2(c); clamp by cases; the clamped grain: for t ≤ a every point of the clamped grain is ≥ t, and for a < t ≤ min(b, hi s) the point min(ceil_s t, b) is ≥ t; the rest from (b), (c) and 1.2.
- (e) The image under u is an order isomorphism of the subobject lattices preserving ⊓ and ⊔ (HyperfiniteLengthCategoriesPartIII §3.13(c)); (b) for +.

*Needs:* 1.2; 1.3; HyperfiniteLengthCategories §2.5; HyperfiniteLengthCategories §4.9; HyperfiniteLengthCategories §4.10; HyperfiniteLengthCategories §4.11; HyperfiniteLengthCategoriesPartIII §3.9; HyperfiniteLengthCategoriesPartIII §3.13; HyperfiniteLengthCategoriesPartIII §4.16.

Locators: OAI26lib F/Combine.lean (spanCuts, span, cut_span_le, span_on, span_le, CanCombine, combine, cut_combine_le, le_cut_combine, combine_le, combine_eq, On.combine, Within.combine, combine_mono, rescore, cut_rescore_le, le_cut_rescore, On.rescore, Within.rescore, rescore_mono, back, On.cut_rescore_of, On.cut_rescore, CutMap.map_rescore), F/Cone.lean (shift, scale, seg, clamp, clip, cut_add_le, le_cut_add, add_mono, On.add, Within.add, box.add, cut_shift, shift_mono, Within.shift, box.shift, cut_scale, scale_of_nonpos, Within.scale, Within.seg, cut_clamp, cut_clip, clamp_within, Within.clamp, clip_box, box.clip, On.trim, Within.trim, map_shift, map_scale, map_clamp, map_clip), F/Move.lean (cutMap, move, cut_move, move_refl, move_trans, symm_move_move, move_symm_move, move_mono, move_inj, move_inf, move_sup, move_zero, move_const, move_shift, move_scale, move_add, move_seg, move_one, move_mul, smul_eq); proved in the collection's Lean development.

*Status:* T1.

**Checks.**
- *The sum is not associative.* Let u, v, w be subobjects of dimension 1 of an object V of dimension 2 with pairwise meets ⊥, so that any two of them join to ⊤. Then 1_u + 1_v = const_1: its cut is u ⊔ v = ⊤ on (0, 1] and u ⊓ v = ⊥ on (1, 2]. So (1_u + 1_v) + 1_w = shift(1_w, 1) has the cut w on (1, 2], while 1_u + (1_v + 1_w) = shift(1_u, 1) has the cut u there. No associativity is stated (OAI26TSF Example 3.8, p. 45; Cor18 Section 2.2.9).
- *Scaling by −1.* scale(1_u, −1) = 0: every rescored score is 0, so the cut is ⊤ for t ≤ 0 and ⊥ after. A reflection t ↦ X_(−t) would not be decreasing.
- *Rescoring.* For p(x) = 2x and X = 1_u on s = {0, 1}: back_s(3/2) = 1, so rescore(X, p)_(3/2) = u, and rescore(X, p) = scale(1_u, 2) has the cut u on (0, 2].
- *Clamping.* clamp(1_u, 1/2, 2) has the cut ⊤ for t ≤ 1/2, u on (1/2, 1] and ⊥ after; it lies on the clamped grain {1/2, 1}.

Comparison: the sum is the sum of filtrations (f + g)(γ) = ⋁{f(γ₁) ⊓ g(γ₂) : γ₁ + γ₂ = γ} of Cor18 Section 2.2.3, with its laws for constants, dilations and translations there; OAI26TSF Definition 3.5 (p. 44) writes the sum as ⋀_(s′<s) ⋁_(i+j≥s′) F_i ⊓ G_j, whose outer meet changes nothing for finite jump sets and is omitted here, and its dilations by α > 0 and by 0 are scale. The real-valued counterparts are the reparametrisation of ContinuousRankLatticesAndFiltrations §3.3 (shift, dilation and truncation, which are rescore, scale and clamp), its sup-convolution with the outer meet (ContinuousRankLatticesAndFiltrations §7.1) and the meet-of-joins form of ContinuousRankLatticesAndFiltrationsPartIV §4.2.

### Examples

The indicators of the three lines of a plane, their meets, joins and sums, and the failure of associativity; constants and their shifts; the rescoring of an indicator by p(x) = 2x and its clamp to [1/2, 2].

### Dependencies

1.1 uses HyperfiniteLengthCategories §2.5, HyperfiniteLengthCategories §3.6, HyperfiniteLengthCategories §3.7, HyperfiniteLengthCategories §3.8, HyperfiniteLengthCategories §4.9, HyperfiniteLengthCategories §4.10, HyperfiniteLengthCategories §4.11, HyperfiniteLengthCategories §4.12, HyperfiniteLengthCategoriesPartII §1.2, HyperfiniteLengthCategoriesPartII §2.7, HyperfiniteLengthCategoriesPartII §4.10 and HyperfiniteLengthCategoriesPartII §4.12. 1.2 uses 1.1, HyperfiniteLengthCategories §4.9, HyperfiniteLengthCategories §4.12, HyperfiniteLengthCategoriesPartII §1.2, HyperfiniteLengthCategoriesPartII §3.8 and HyperfiniteLengthCategoriesPartIII §3.9. 1.3 uses 1.2, HyperfiniteLengthCategories §4.9, HyperfiniteLengthCategories §4.11 and HyperfiniteLengthCategoriesPartIII §3.9. 1.4 uses 1.2, 1.3, HyperfiniteLengthCategories §2.5, HyperfiniteLengthCategories §4.9, HyperfiniteLengthCategories §4.10, HyperfiniteLengthCategories §4.11, HyperfiniteLengthCategoriesPartIII §3.9, HyperfiniteLengthCategoriesPartIII §3.13 and HyperfiniteLengthCategoriesPartIII §4.16. Mathlib `Finset.min'`, `Finset.max'`, `Finset.card_image_le`, `IsModularLattice`.

## Layer 2: layer integrals

A flag is determined by its cuts on a bounded interval, so functions of its cuts are integrated against the residue Riemann integral of a piece: a legal R_G-valued function of t vanishing outside a G-moderate interval, integrated against the transfer of a fine mesh. Layer lifts, the trace, the overlap, the L¹ distance and the integrated leakage along a map are such integrals.

### 2.5 The mesh measure and pieces

**Statement.**

(a) For reals e > 0, a and b, the *mesh measure* on (a, b] gives weight e to each i·e (i ∈ ℤ) with a < i·e ≤ b. Its support lies in (a, b]; (number of support points)·e ≤ mass (an equality, each support point having weight e); |mass − max(b − a, 0)| ≤ e; for c ≤ a and b ≤ d it is the restriction to (a, b] of the mesh measure on (c, d]; and its integral of t ↦ t is mass·x for some x with |x − (a + b)/2| ≤ e.

(b) For G-moderate a, b, line(a, b) is the transfer of the mesh measure with e = 1/H, H the horizon, so that e is positive and G-tiny. Its support lies in (a, b]; its mass is =ₐ_v(G) max(b − a, 0), so G-moderate, and its support is testable; res(mass) = max(res b − res a, 0). For legal f : ℝˢ → R_G and c ≤ a, b ≤ d: ∫ᴿ f d line(a, b) = ∫ᴿ f·1_(a,b] d line(c, d). For a constant x, ∫ᴿ x d line(a, b) = max(res b − res a, 0)·x; and ∫ᴿ res d line(a, b) = max(res b − res a, 0)·(res a + res b)/2.

(c) A *piece* is a legal F : ℝˢ → R_G vanishing outside (−b, b] for some G-moderate b; F is *on (a, b]* if it vanishes outside (a, b]. Pieces carry the law presented by (function, bound): over a testable type, pieces form a legal family iff their functions do and all vanish outside one interval (−b, b] with b G-moderate. The integral ∫F = ∫ᴿ F d line(−b, b) for a chosen such b does not depend on b, and ∫F = ∫ᴿ F d line(a, b) whenever F is on (a, b] with a, b G-moderate. ∫ is legal, monotone (F ≤ H pointwise gives ∫F ≤ ∫H) and R_G-linear for the pointwise 0, +, −, and multiplication and division by constants. F(t) = 0 at every t that is not G-moderate.

(d) For an internal measure μ of G-moderate mass with testable support and a legal family of pieces x_i, mix_μ(x)(t) = ∫ᴿ x_i(t) dμ(i) is a piece; it is on (a, b] if every x_i with i in the support is, and ∫mix_μ(x) = ∫ᴿ (∫x_i) dμ(i). mix is legal.

(e) pulse(a, b, y) is the piece equal to y ∈ R_G on (a, b] and 0 elsewhere: ∫pulse(a, b, y) = max(res b − res a, 0)·y. stair(b, y)(t) = [t ≤ b]·y − [t ≤ 0]·y: ∫stair(b, y) = res(b)·y. For legal f, ∫_(a,b] f = ∫ᴿ f d line(a, b) is the integral of the piece f·1_(a,b], and it is (res b − res a)·x for a constant x when a ≤ b.

(f) *The levelwise comparison.* For s ∈ R_G and pieces F, H such that at every t either F(t) ≤ H(t), or F(t) ≤ₐ_s H(t) and t ≼_val(s) 1: ∫F ≤ₐ_s ∫H. So each of ≤, =, ≤ₐ_s and =ₐ_s holds between ∫F and ∫H when it holds between F(t) and H(t) at every G-moderate t (for ≤ₐ_s and =ₐ_s: exactly, or approximately with t ≼_val(s) 1).

Route (T1).
- (a) The points are the i·e for the integers i in (⌊a/e⌋, ⌊b/e⌋]. Since x − e < e⌊x/e⌋ ≤ x (Mathlib `Int.floor_le`, `Int.lt_floor_add_one`), the mass e·max(⌊b/e⌋ − ⌊a/e⌋, 0) is within e of max(b − a, 0), max(·, 0) being 1-Lipschitz. The integers for (c, d] that lie in (a, b] are those for (a, b]. The reflection i ↦ m − i with m = ⌊a/e⌋ + ⌊b/e⌋ + 1 maps them onto themselves, so Σ e·ie = (Σ e)·me/2, and me/2 ∈ ((a + b)/2 − e/2, (a + b)/2 + e/2]; with no points, take x = (a + b)/2.
- (b) Transfer of (a) (HyperfiniteLengthCategories §2.5). The horizon exceeds every standard power of v(G) (HyperfiniteLengthCategoriesPartII §1.2(a)–(b)), so e is G-tiny and the support has at most mass·H points. The laws of residue integrals (HyperfiniteLengthCategoriesPartII §4.11(e): constants; dependence on the values on the support, through an internal approximation of f, HyperfiniteLengthCategoriesPartII §4.11(d)); x − (a + b)/2 is G-tiny.
- (c) (b) on a common interval; a piece vanishes at t ∉ (−b, b], and every t in (−b, b] is moderate.
- (d) Exchange of residue integrals (HyperfiniteLengthCategoriesPartII §4.11(e)) on an interval containing the supports, a common bound existing by (c) on the testable support of μ.
- (e) (b), with the cases b ≥ 0 and b < 0 for stair.
- (f) If F ≤ H on the support of line(−b, b), b a common bound, monotonicity. Otherwise let w maximise F − H on that testable support (HyperfiniteLengthCategoriesPartII §3.8(e)) and d = F(w) − H(w) > 0, so d ≺_s 1 by the hypothesis at w. With B = d^(−1/2) (HyperfiniteLengthCategoriesPartII §2.6(c)): 1 ≺_s B and B·d ≺_s 1. For c = min(b, val B) and K = pulse(−c, c, d), ∫K = 2·res(c)·d ≤ 2B·d ≺_s 1. On the support F ≤ H + K: on (−c, c] because F − H ≤ d; at a support point y outside it, c = val B < b and |y| ≥ val B exceeds every standard power of max(2, |val s|), so y ≼_val(s) 1 fails and the hypothesis gives F(y) ≤ H(y). The relations = and =ₐ_s are two inequalities, and pieces vanish at the t that are not moderate.

*Needs:* HyperfiniteLengthCategories §2.5; HyperfiniteLengthCategories §4.9; HyperfiniteLengthCategories §4.10; HyperfiniteLengthCategories §4.11; HyperfiniteLengthCategories §4.12; HyperfiniteLengthCategoriesPartII §1.1; HyperfiniteLengthCategoriesPartII §1.2; HyperfiniteLengthCategoriesPartII §2.6; HyperfiniteLengthCategoriesPartII §2.7; HyperfiniteLengthCategoriesPartII §3.8; HyperfiniteLengthCategoriesPartII §4.10; HyperfiniteLengthCategoriesPartII §4.11; Mathlib `Int.floor`, `Int.floor_le`, `Int.lt_floor_add_one`.

Locators: OAI26lib F/Line.lean (ticks, measure, measure_supp, measure_card_le, floor_bounds, measure_mass, measure_restrict, measure_id, mesh, mesh_spec, line, line_supp, line_mass_approx, res_line_mass, reval_line_restrict, reval_line_const, reval_line_id), F/Piece.lean (VanishesOutside, Piece, On, Rep, legal_iff, integral, integral_eq, common, integral_le, mix, mix_on, integral_mix, integral_add, integral_smul, integral_neg, integral_sub, integral_mulRight, integral_div), F/Layer.lean (pulse, integral_pulse, stair, integral_stair, eq_zero_of_not_mod, integral_ale and the levelwise rule), F/Lift.lean (lineInt, lineInt_layer, lineInt_const); proved in the collection's Lean development.

*Status:* T1.

**Checks.**
- *A computed mesh.* With e = 3/10 on (−7/10, 11/10] the points are i·e for i = −2, …, 3, the mass is 9/5 = b − a, and the integral of t is (9/5)·(3/20), with |3/20 − 1/5| = 1/20 ≤ e. With e = 1/3 on (0, 1/10] there is no point: the mass is 0, within e of 1/10.
- *Empty intervals.* For a ≥ b the mesh measure is 0, and max(b − a, 0) = 0; so ∫pulse(1, 0, y) = 0, while the formula (res b − res a)·y, which (e) uses only for a ≤ b, would give −y.
- *The sign of a stair.* stair(−2, y) is −y on (−2, 0] and 0 elsewhere, so its integral is −2y = res(−2)·y.
- *The levelwise rule needs moderate levels.* Let s = 2, so that ≺_s 1 means infinitesimal, let G be above the least scale and c ∈ ℝˢ infinite and G-moderate, and put d = 1/√(res c) ∈ R_G, an infinitesimal. F = d·1_(c,2c] and H = 0 satisfy F(t) ≤ₐ_s H(t) at every t, but ∫F − ∫H = res(c)·d = √(res c) is infinite; the hypothesis of (f) fails on (c, 2c], where t ≼_val(s) 1 does not hold.

Comparison: the collection's residue Riemann integral at a scale; no counterpart in OAI26TSF, which integrates over ℝ.

### 2.6 Layer lifts

For flags X on V and Y on W and a legal h : Sub V × Sub W → R_G, the *cross density* t ↦ h(X_t, Y_t) − h(0_t, 0_t) is a piece, zero outside (−c, c] for a common box c. cross(X, Y, h) is its integral, and cross(X, Y, h) = 0 for an illegal h. For h : Sub V → R_G, lift(X, h) = cross(X, X, (a, b) ↦ h(a)) = ∫(h(X_t) − h(0_t))dt.

**Statement.**

(a) For X, Y within [a, b] with a ≤ b G-moderate: cross(X, Y, h) = res(a)·h(⊤, ⊤) − res(b)·h(⊥, ⊥) + ∫_(a,b] h(X_t, Y_t)dt. So lift(X, h) = res(a)·h(⊤) − res(b)·h(⊥) + ∫_(a,b] h(X_t)dt.

(b) lift(const_a, h) = res(a)·(h(⊤) − h(⊥)); lift(0, h) = 0; lift(X, ·) is R_G-linear on legal functions (sums, negatives, differences, and multiplication and division by constants); for μ as in 2.5(d) and a legal family f_i, lift(X, a ↦ ∫ᴿ f_i(a) dμ(i)) = ∫ᴿ lift(X, f_i) dμ(i).

(c) *Exchange.* For legal h : Sub V × Sub W → R_G, lift(X, a ↦ lift(Y, b ↦ h(a, b))) = lift(Y, b ↦ lift(X, a ↦ h(a, b))).

(d) Legal: the densities, cross and lift.

Route (T1). Below −c all cuts are ⊤, and above c they are ⊥.
- (a) At every t the density is stair(a, h(⊤, ⊤)) − stair(b, h(⊥, ⊥)) + h(X_t, Y_t)·1_(a,b], by the cases t ≤ a, a < t ≤ b and t > b; then 2.5(e).
- (b) Levelwise with 2.5(c); the last claim by 2.5(d).
- (c) Write the inner lift by (a) for a box [−r, r] of X, apply the linearity and the exchange of (b) for Y, then (a) again.

*Needs:* 1.2; 2.5; HyperfiniteLengthCategories §4.9; HyperfiniteLengthCategories §4.10; HyperfiniteLengthCategories §4.11.

Locators: OAI26lib F/Lift.lean (diff, crossDensity, crossDensity_val, cross, cross_layer, lift, density, lift_layer, density_val, lift_const, lift_zero, lift_add, lift_neg, lift_sub, lift_mul, lift_div, lift_mix, Within.cross, Within.lift, lift_comm, and the legality lemmas); proved in the collection's Lean development.

*Status:* T1.

**Checks.**
- *Indicators.* lift(1_u, h) = h(u) − h(⊥), from (a) on [0, 1]: res(0)·h(⊤) − res(1)·h(⊥) + h(u).
- *Negative constants.* lift(const_(−1), h) = −(h(⊤) − h(⊥)): the density is h(⊥) − h(⊤) on (−1, 0].

Comparison: the layer cost of OAI26TSF Definition 3.15 with Lemma 3.16 "Layer integrals" (p. 47), and the degree of Definition 7.21 (p. 139), a summation by parts of the same integral. OAI26TSF takes nonnegative lower semicontinuous costs with c(0) = c(1) = 0 and values in ℝ ∪ {+∞}; here every legal function is lifted into R_G, normalised by the zero flag. The extension of a degree function deg with deg(0) = 0 to filtrations, by the jumps of the filtration, is Cor18 Section 2.2.10; the integrated degrees of ContinuousRankLatticesAndFiltrations Layer 8 (its opening) and of finite-step filtrations in ContinuousRankLatticesAndFiltrationsPartIV §5.1 are the real-valued counterparts.

### 2.7 Trace, distances and leakage

For flags X, Y on V, tr X = lift(X, dim); over(X, Y) = cross(X, Y, D), the integral of D(X_t, Y_t); d₁(X, Y) = over(X, Y) + over(Y, X); and for a map f : V → W, a flag X on V and a flag Z on W, leak_f(X, Z) = cross(X, Z, (a, b) ↦ D(f(a), b)), the integral of D(f(X_t), Z_t).

**Statement.**

(a) tr 0 = 0; tr const_a = res(a)·dim V; tr(X ⊓ Y) + tr(X ⊔ Y) = tr X + tr Y; over(X, Y) = tr(X ⊔ Y) − tr Y = tr X − tr(X ⊓ Y); over ≥ 0, over(X, X) = 0 and over(X, Z) ≤ over(X, Y) + over(Y, Z); d₁ is nonnegative and symmetric, vanishes on the diagonal and satisfies the triangle inequality; over ≤ d₁; tr X − tr Y ≤ over(X, Y); X ≤ Y gives tr X ≤ tr Y, over(X, Y) = 0 and d₁(X, Y) = tr Y − tr X; over increases in its first argument and decreases in its second.

(b) In Sub V, for x, y, z, w ∈ Sub V, maps f : V → W and g : W → U, and in the last inequality maps f, g : V → W:
- dim(x ⊓ y) + dim(z ⊓ w) ≤ dim(x ⊓ z ⊓ y ⊓ w) + dim((x ⊔ z) ⊓ (y ⊔ w));
- D(x ⊓ z, y ⊓ w) + D(x ⊔ z, y ⊔ w) ≤ D(x, y) + D(z, w), and the same with f(x ⊓ z), f(x ⊔ z), f(x), f(z) as first arguments, for y, w ∈ Sub W;
- D((g∘f)(x), c) ≤ D(f(x), y) + D(g(y), c) for y ∈ Sub W and c ∈ Sub U;
- D((f + g)(x), y) ≤ D(f(x), y) + D(g(x), y) for y ∈ Sub W.

(c) over(X ⊓ Z, Y ⊓ T) + over(X ⊔ Z, Y ⊔ T) ≤ over(X, Y) + over(Z, T), and the same for leak_f; leak_id = over; leak_f ≥ 0; leak_0 = 0; leak_(−f) = leak_f; leak_(f+g) ≤ leak_f + leak_g; leak_(g∘f)(X, T) ≤ leak_f(X, Z) + leak_g(Z, T); leak_f(X, Z) ≤ over(X, Y) + leak_f(Y, T) + over(T, Z); and leak_f(X, Z) = 0 if f(X_t) ≤ Z_t for all t.

(d) For X, Z within [a, b] (a, b G-moderate): leak_f(X, Z) ≤ max(res b − res a, 0)·rank f, and over(X, Y) ≤ max(res b − res a, 0)·dim V for Y within [a, b]. If h is legal, k ∈ R_G and |h(y) − h(x)| ≤ k·(dim y − dim x) whenever x ≤ y, then lift(X, h) − lift(Y, h) ≤ k·d₁(X, Y).

(e) For an isomorphism u : V → W: lift(move_u X, h) = lift(X, h∘u); tr, over and d₁ are invariant under moves; leak_u(X, Z) = over(move_u X, Z); leak_f(move_u X, Z) = leak_(f∘u)(X, Z); and leak_f(Z, move_u X) = leak_(u⁻¹∘f)(Z, X).

(f) Legal: tr, over, d₁, leak_f and their densities.

Route (T1). The second inequality of (b), the triangle inequality and the monotonicity of D are ContinuousRankLatticesAndFiltrationsPartIII §2.1(h), (d) and (e) for the isotone valuation dim, read with values in R_G through HyperfiniteLengthCategoriesPartIII §2.8; directly: levelwise (2.5(f)) from the modularity of dim, D(x, y) = dim(x ⊔ y) − dim y, D ≥ 0, D(x, y) = 0 iff x ≤ y, the triangle inequality and the monotonicity of D (HyperfiniteLengthCategoriesPartIII §§3.9(c) and 3.14(b)), and from f(x ⊔ z) = f(x) ⊔ f(z), f(x ⊓ z) ≤ f(x) ⊓ f(z), (g∘f)(x) = g(f(x)), D(f(x), f(y)) ≤ D(x, y), f(x) ≤ f(⊤) and D(f(x), y) = D(x, f⁻¹(y)) (HyperfiniteLengthCategoriesPartIII §§3.12(b), 3.12(d) and 3.14(b)); elementwise (HyperfiniteLengthCategoriesPartIII §§3.9(b) and 3.12(a)), (f + g)(x) ≤ f(x) ⊔ g(x) and (−f)(x) = f(x). For the sum of two maps also D(a ⊔ b, y) ≤ D(a, y) + D(b, y), the second inequality of (b) with w = y and D ≥ 0.
- First inequality of (b): dim(x ⊓ y) + dim(z ⊓ w) = dim(x ⊓ y ⊓ z ⊓ w) + dim((x ⊓ y) ⊔ (z ⊓ w)) and (x ⊓ y) ⊔ (z ⊓ w) ≤ (x ⊔ z) ⊓ (y ⊔ w). The second follows from it with the modular identity for x and z; with f, from the image laws and the monotonicity of D in its first argument.
- (d) D(f(X_t), Z_t) ≤ dim f(X_t) ≤ rank f on (a, b] and 0 elsewhere (Z_t = ⊤ for t ≤ a, X_t = ⊥ for t > b), against pulse(a, b, rank f); over = leak_id. Lipschitz: with m = X_t ⊓ Y_t, h(X_t) − h(Y_t) ≤ |h(X_t) − h(m)| + |h(Y_t) − h(m)| ≤ k·D(X_t, Y_t) + k·D(Y_t, X_t).
- (e) dim and D are invariant under isomorphisms, and u(⊤) = ⊤.

*Needs:* 1.4; 2.5; 2.6; HyperfiniteLengthCategoriesPartIII §2.8; HyperfiniteLengthCategoriesPartIII §3.9; HyperfiniteLengthCategoriesPartIII §3.12; HyperfiniteLengthCategoriesPartIII §3.13; HyperfiniteLengthCategoriesPartIII §3.14; ContinuousRankLatticesAndFiltrationsPartIII §2.1.

Locators: OAI26lib F/Leakage.lean (tr, over, d₁, leak, overDensity, leakDensity, tr_zero, tr_const, tr_sort, over_eq, over_eq', over_nonneg, over_triangle, over_self, d₁_nonneg, d₁_comm, d₁_self, d₁_triangle, over_le_d₁, tr_sub_le_over, tr_mono, over_of_le, over_mono_left, over_anti_right, d₁_of_le, dim_sort, cut_leak_sort, cut_image_leak_sort, cut_image_leak_comp, cut_image_leak_add, over_sort, leak_sort, leak_id, leak_nonneg, leak_zero, leak_neg, leak_add, leak_comp, leak_triangle, leak_eq_zero, Within.leak_le_rank, Within.over_le_dim, lift_sub_le), F/Move.lean (lift_move, tr_move, over_move, d₁_move, leak_eq_over, leak_move, leak_move_right); proved in the collection's Lean development.

*Status:* T1.

**Checks.**
- *Indicators.* over(1_u, 0) = dim u, and d₁(1_u, 1_w) = dim u + dim w − 2·dim(u ⊓ w), the discrepancy of OAI26TSF Definition 3.1 (p. 43); for two lines of a plane d₁ = 2.
- *Negative trace.* tr const_(−1) = −dim V, as (a) says with res(−1) = −1.
- *(b) is not an equality.* For three distinct lines x = y = ℓ₁, z = ℓ₂, w = ℓ₃ of a plane: dim(ℓ₁) + dim(ℓ₂ ⊓ ℓ₃) = 1 < dim(ℓ₁ ⊓ ℓ₂ ⊓ ℓ₃) + dim((ℓ₁ ⊔ ℓ₂) ⊓ (ℓ₁ ⊔ ℓ₃)) = 0 + 2.

Comparison: the leakage inequalities of (b) are ContinuousRankLatticesAndFiltrationsPartIII §2.1(b), (d), (e) and (h) for the isotone valuation dim, read with values in R_G through the clause of HyperfiniteLengthCategoriesPartIII §2.8 that reads that section for an ordered abelian group, with the image laws; the first inequality of (b) is §2.1(h) there rewritten by the modular law for x and z, the step through which its route passes, and at x = z it is §2.1(a) there. tr is the trace of OAI26TSF Definition 3.3 (p. 43), d₁ the L¹ distance of Definition 3.10 (p. 45), and leak_f the integrated leakage of Definition 7.26 (p. 143) of the one-way leakage of Definition 7.24 (p. 142), which is the leakage along f of Definition 5.1 (p. 73); OAI26TSF integrates over an interval containing the scores and this roadmap over the line, with the same value. The trace is the degree ⟨X(1), f⟩ of Cor18 Section 2.3.6.

### Examples

The mesh measure with e = 3/10 on (−7/10, 11/10]; the lifts of indicators and constants; the trace, overlap and L¹ distance of the indicators of two lines of a plane.

### Dependencies

2.5 uses HyperfiniteLengthCategories §2.5, HyperfiniteLengthCategories §4.9, HyperfiniteLengthCategories §4.10, HyperfiniteLengthCategories §4.11, HyperfiniteLengthCategories §4.12, HyperfiniteLengthCategoriesPartII §1.1, HyperfiniteLengthCategoriesPartII §1.2, HyperfiniteLengthCategoriesPartII §2.6, HyperfiniteLengthCategoriesPartII §2.7, HyperfiniteLengthCategoriesPartII §3.8, HyperfiniteLengthCategoriesPartII §4.10 and HyperfiniteLengthCategoriesPartII §4.11. 2.6 uses 1.2, 2.5, HyperfiniteLengthCategories §4.9, HyperfiniteLengthCategories §4.10 and HyperfiniteLengthCategories §4.11. 2.7 uses 1.4 (moves), 2.5, 2.6, HyperfiniteLengthCategoriesPartIII §2.8, HyperfiniteLengthCategoriesPartIII §3.9, HyperfiniteLengthCategoriesPartIII §3.12, HyperfiniteLengthCategoriesPartIII §3.13, HyperfiniteLengthCategoriesPartIII §3.14 and ContinuousRankLatticesAndFiltrationsPartIII §2.1. Mathlib `Int.floor`, `Int.floor_le`, `Int.lt_floor_add_one`.

## Layer 3: frames and the cone

A frame presents a chain of subobjects from 0 to V by its steps, so that every legal function telescopes along it; a code of a flag places each step at a score. In a frame with codes, lifts become sums over the atoms. Any two flags have a common frame (the joint frame, built on the grid of their grains ordered by total score), and in it the sum of the two codes is ordered. This turns the calculus of flags into the arithmetic of scores: supermodular lifts are superadditive, the pairing is computed atom by atom, and the cone identities and distance bounds follow. The last section states the same calculus for two finite chains in any modular lattice.

### 3.8 Frames and codes

A *frame* of V is a G-small type I (the *atoms*) with legal families pre, post, low, high : I → Sub V such that pre_i ⊔ low_i = post_i and post_i ⊓ high_i = pre_i for all i, and Σ_i (φ(post_i) − φ(pre_i)) = φ(⊤) − φ(⊥) for every legal φ : Sub V → R_G (steps of length zero are allowed). Put step_φ(i) = φ(post_i) − φ(pre_i), mass(i) = step_dim(i), gap_φ(a, b) = φ(a ⊓ b) + φ(a ⊔ b) − φ(a) − φ(b), and defect_φ(a) = Σ_i gap_φ(pre_i, post_i ⊓ a). An element a ∈ Sub V is *marked* by a legal predicate P on I if low_i ≤ a when P(i) and a ≤ high_i otherwise.

**Statement.**

(a) pre_i ≤ post_i, low_i ≤ post_i and pre_i ≤ high_i; mass ≥ 0 and Σ_i mass(i) = dim V; mass(i) = 0 gives post_i = pre_i and step_φ(i) = 0; low_i ≤ high_i gives mass(i) = 0; low_i ≤ a gives pre_i ⊔ (post_i ⊓ a) = post_i; a ≤ high_i gives post_i ⊓ a ≤ pre_i; gap_φ vanishes on comparable pairs; defect_φ(⊥) = defect_φ(⊤) = 0; and defect_dim = 0.

(b) ⊤ is marked by "true" and ⊥ by "false"; for a marked by P and b by Q, a ⊓ b is marked by P ∧ Q and a ⊔ b by P ∨ Q. For a marked by P: φ(a) − φ(⊥) + defect_φ(a) = Σ_(P(i)) step_φ(i), so dim a = Σ_(P(i)) mass(i); and a ≤ b iff P(i) implies Q(i) at every i with mass(i) > 0.

(c) A *code* x of a flag X is a legal family of G-moderate scores x_i with low_i ≤ X_(x_i), and X_t ≤ high_i for t > x_i; it is *ordered* if post_i ≤ X_(x_i) for all i. X_t is marked by {i : t ≤ x_i}. For codes x, y of X, Y: X ≤ Y iff x_i ≤ y_i at every i of positive mass, and X = Y iff x_i = y_i there; X is within [a, b] iff a ≤ x_i ≤ b there, and has box b iff |x_i| ≤ b there.

(d) const_a has the code a, and 0 the code 0. For codes x, y of X, Y in the same frame: min(x_i, y_i) codes X ⊓ Y, max(x_i, y_i) codes X ⊔ Y, f(x_i, y_i) codes combine(X, Y, f), p(x_i) codes rescore(X, p), x_i + y_i codes X + Y, x_i + a codes shift(X, a), max(a, 0)·x_i codes scale(X, a), (1 − τ)·x_i + τ·y_i codes seg(X, Y, t) (τ as in 1.4(d)), and min(max(x_i, a), b) codes clamp(X, a, b). Except for combine and rescore, the residues of these codes are the same operations on res x_i, res y_i, res a and res b in R_G. Rescoring, shifting and scaling ordered codes give ordered codes.

(e) If φ and w : I → R_G are legal and φ(a) − φ(⊥) = Σ_(P(i)) w(i) for every a and every P marking it, then lift(X, φ) = Σ_i res(x_i)·w(i). For legal φ: lift(X, φ) + lift(X, defect_φ) = Σ_i res(x_i)·step_φ(i), and lift(X, φ) = Σ_i res(x_i)·step_φ(i) if x is ordered; if x + y is ordered, lift(X + Y, φ) = (lift(X, φ) + lift(X, defect_φ)) + (lift(Y, φ) + lift(Y, defect_φ)); and tr X = Σ_i res(x_i)·mass(i).

Route (T1).
- (a) The two identities. Mass 0 gives post = pre as dim is strictly increasing; low_i ≤ high_i gives post_i = pre_i ⊔ low_i ≤ high_i, so pre_i = post_i ⊓ high_i = post_i; telescoping for dim.
- (b) Telescoping for the legal a′ ↦ φ(a′ ⊓ a): for P(i), φ(post_i ⊓ a) − φ(pre_i ⊓ a) + gap_φ(pre_i, post_i ⊓ a) = step_φ(i) by (a); for not P(i), pre_i ⊔ (post_i ⊓ a) = pre_i and the expression is 0. If a ≤ b, P(i) and not Q(i), then low_i ≤ a ≤ b ≤ high_i and mass(i) = 0; conversely dim(a ⊓ b) = Σ_(P∧Q) mass = dim a, so a ⊓ b = a.
- (c) Antitonicity; X ≤ Y tested at t = x_i through (b); "within" and the box from the marks of ⊤ and ⊥.
- (d) low_i ≤ X_(x_i) ⊓ Y_(y_i) ≤ combine(X, Y, f)_(f(x_i, y_i)); for t > f(x_i, y_i) each X_a ⊓ Y_b with t ≤ f(a, b) has a > x_i or b > y_i, so lies below high_i (the marks of ⊓, and 1.4(b)). Residues by the laws of res (HyperfiniteLengthCategoriesPartII §2.6(b)).
- (e) res(x_i)·w(i) = ∫stair(x_i, w(i)) (2.5(e)); merged, the density at t is Σ_(t≤x_i) w(i) − Σ_(t≤0) w(i) = φ(X_t) − φ(0_t), by the hypothesis at the marks of X_t and 0_t (residue sums, HyperfiniteLengthCategoriesPartII §4.12). Then φ + defect_φ with w = step_φ, by (b); for ordered x, defect_φ(X_t) = 0, the pairs being comparable ((a)); X + Y by adding, with res(x_i + y_i) = res x_i + res y_i; tr with w = mass.

*Needs:* 1.4; 2.5; 2.6; 2.7; HyperfiniteLengthCategoriesPartII §2.6; HyperfiniteLengthCategoriesPartII §4.12; HyperfiniteLengthCategoriesPartIII §3.9.

Locators: OAI26lib F/Frame.lean (Frame, gap, gap_of_le, gap_of_ge, step, mass, defect, pre_le_post, low_le_post, pre_le_high, sum_step, sum_mass, mass_nonneg, post_eq_pre, step_zero, in_step, outside, defect_bot, defect_top, defect_dim, Marks, marks_top, marks_bot, Marks.inf, Marks.sup, Marks.formula, Marks.dim, Marks.le_iff), F/Code.lean (Code, res, marks, le_iff, eq_iff, within_iff, box_iff, Ordered, const, zero, inf, sup, combine, rescore, add, shift, scale, seg, clamp, clip, the val_ and res_ lemmas, Ordered.rescore, Ordered.shift, Ordered.scale, Ordered.defect_zero, lift_eq, lift_defect, Ordered.lift, lift_add, tr); proved in the collection's Lean development.

*Status:* T1.

**Checks.**
- *One atom.* pre = ⊥, post = low = ⊤ and high = ⊥ is a frame with one atom of mass dim V. In it const_a has the code a and tr const_a = res(a)·dim V, as in 2.7(a).
- *Both identities are needed.* pre = ⊥, post = low = ⊤ and high = ⊤ satisfies pre ⊔ low = post and telescopes, but post ⊓ high = ⊤ ≠ pre; with it the order criterion of (b) fails: every a is marked by "false", and ⊤ ≤ ⊥ would follow.
- *The defect term is needed.* In the joint frame of the indicators of two lines u, v of a plane (3.9, Checks) take φ = −dim²; its steps at the atoms (1, 1), (1, 0), (0, 1), (0, 0) are 0, −1, −3, 0. The code x = (1, 1, 0, 0) of 1_u is ordered, and Σ_i x_i·step_φ(i) = −1 = lift(1_u, φ). The code y = (1, 0, 1, 0) of 1_v is not ordered at the atom (0, 1), where post = ⊤ is not below (1_v)_1 = v; there Σ_i y_i·step_φ(i) = −3 while lift(1_v, φ) = −1, and the difference −2 is lift(1_v, defect_φ). Without the defect term, (e) would be false for codes that are not ordered.

Comparison: the cell masses and the pair law of OAI26TSF Definitions 7.19–7.20 (pp. 138–139). A frame is a chain from ⊥ to ⊤ presented by its gaps, telescoping for every legal φ; (e) is the summation by parts of Definition 7.21 (p. 139). For a modular lattice of finite length, the comparison of a degree function with the graded lattice of a chain, deg(x) ≤ deg(φ_C(x)) with equality when deg is exact on the sublattice spanned by the chain and x, is Cor18 Section 2.1.5; the defect here is the difference of the two sides.

### 3.9 The joint frame of two flags

For a grain s let above_s(t) be the least element of s greater than t (t + 1 if there is none), and X_(>t) = X_(above_s(t)) for a grain s of X. It does not depend on s; X_(>t) ≤ c iff X_a ≤ c for all a > t; X_(>t) ≤ X_t; and X_(>t) = X_a for some a > t.

**Statement.** Let X lie on s and Y on r. On the grid s × r, the G-small type of pairs p with scores x_p ∈ s and y_p ∈ r, let q ≻ p if x_q + y_q > x_p + y_p, or x_q + y_q = x_p + y_p and x_q > x_p. Put lo_p = X_(x_p) ⊓ Y_(y_p), high_p = X_(>x_p) ⊔ Y_(>y_p), pre_p = ⋁_(q≻p) lo_q and post_p = ⋁_(q≻p or q=p) lo_q. Then (pre, post, lo, high) is a frame of V, x and y are codes of X and Y, and the code x + y of X + Y is ordered. Hence:

(a) any two flags have a frame with codes x, y such that x + y is ordered; for X on s and Y on r there is one with x_p ∈ s, y_p ∈ r and atoms of internal cardinality card s · card r;

(b) X + 0 = X, and every flag has a frame with an ordered code.

Route (T1).
- ≻ is a strict total order: grid points with equal scores are equal. pre_p ⊔ lo_p = post_p by the join criterion (HyperfiniteLengthCategoriesPartIII §4.16(d)).
- post_p ≤ (X + Y)_(x_p+y_p): each term has x_q + y_q ≥ x_p + y_p (1.4(d)). pre_p ≤ high_p: q ≻ p forces x_q > x_p or y_q > y_p, so lo_q ≤ X_(>x_p) or lo_q ≤ Y_(>y_p). For a + b > x_p + y_p, X_a ⊓ Y_b ≤ pre_p: pass to ceilings, which give a grid point preceding p, or the meet is ⊥.
- With X_(>x_p) = X_(a′) (a′ > x_p), Y_(>y_p) = Y_(b′) (b′ > y_p) and the modular law in the form (a ⊓ b) ⊓ (u ⊔ v) = (u ⊓ b) ⊔ (a ⊓ v) for u ≤ a, v ≤ b (Mathlib `sup_inf_assoc_of_le`, applied twice): post_p ⊓ high_p = pre_p ⊔ (lo_p ⊓ high_p), and lo_p ⊓ high_p = (X_(a′) ⊓ Y_(y_p)) ⊔ (X_(x_p) ⊓ Y_(b′)) ≤ pre_p.
- Telescoping: HyperfiniteLengthCategoriesPartII §4.13(a) along ≻ for U ↦ φ(⋁_(q∈U) lo_q), which is ⊤ on the whole grid (the term at (lo s, lo r)) and ⊥ on the empty set.
- Codes: lo_p ≤ X_(x_p), and X_t ≤ X_(>x_p) ≤ high_p for t > x_p. The cardinality by transfer (HyperfiniteLengthCategories §2.5).
- (b) In a frame of X and 0 the codes x_p + 0 and x_p agree, so X + 0 = X by 3.8(c), and the ordered code of X + 0 serves for X.

*Needs:* 1.2; 1.4; 3.8; HyperfiniteLengthCategories §2.5; HyperfiniteLengthCategoriesPartII §4.12; HyperfiniteLengthCategoriesPartII §4.13; HyperfiniteLengthCategoriesPartIII §3.9; HyperfiniteLengthCategoriesPartIII §4.16; Mathlib `IsModularLattice`, `sup_inf_assoc_of_le`.

Locators: OAI26lib F/Apartment.lean (above, above_spec, after, after_is_cut, le_after, after_le, after_le_cut, high, total, before, before_iff, span, pre, post, span_full, span_empty, step, post_le_add, pre_le_high, lt_le_pre, corner, meet, telescope, frame, left, right, ordered, On.frame, plus_zero, ordered_frame); proved in the collection's Lean development.

*Status:* T1.

**Checks.**
- *Two lines of a plane.* For X = 1_u and Y = 1_v on s = r = {0, 1} with u ⊓ v = ⊥, the order is (1, 1) ≻ (1, 0) ≻ (0, 1) ≻ (0, 0), with lo = ⊥, u, v, ⊤, pre = ⊥, ⊥, u, ⊤, post = ⊥, u, ⊤, ⊤ and mass = 0, 1, 1, 0. The codes are x = (1, 1, 0, 0) and y = (1, 0, 1, 0). Then tr 1_u = Σ x·mass = 1 = dim u, pair(1_u, 1_v) = Σ x·y·mass = 0 = dim(u ⊓ v), and d₁(1_u, 1_v) = Σ |x − y|·mass = 2.
- *The order must be total.* Without the second clause of ≻, the points (1, 0) and (0, 1) of total score 1 are incomparable, pre is ⊥ at both, and Σ_p (φ(post_p) − φ(pre_p)) = φ(u) + φ(v) − 2φ(⊥), which differs from φ(⊤) − φ(⊥) for φ = [· = ⊤]. Breaking ties by the second score instead gives the frame with the roles of u and v exchanged, with the same masses.
- *Modularity is needed.* In the pentagon {0 < a < c < 1, b}, which is not modular, take X = 1_b and Y with cuts 1 for t ≤ 0, c on (0, 1], a on (1, 2] and 0 after. At p = (1, 0): lo_p = b, high_p = c, pre_p = a and post_p = 1, so post_p ⊓ high_p = c ≠ a = pre_p.

Comparison: the same proof, with a hyperfinite grid, residue sums and legal families, as the calculus of two finite chains of 3.14; the collection's form of OAI26TSF Lemma 3.9 "Joint calculations" (p. 45), first sentence, and Lemma 7.18 "Apartment of two flags" (p. 138). Lemma 7.18 assigns subobjects to all upper sets of the index rectangle, preserving unions and intersections, which is ContinuousRankLatticesAndFiltrations §2.2 for finite chains; here one chain refining both flags is built, ordered by total score, and no lattice homomorphism is stated. Lemma 3.9's countable families have no counterpart here. Classically, any two chains of a modular lattice lie in a common distributive sublattice (the theorem of Birkhoff and Dedekind, Gra11 Theorem 363, as quoted in Cor18 Section 2.1.2), and any two filtrations lie in a common apartment (Cor18 Section 2.2.6).

### 3.10 Supermodular lifts, moments and the pairing

A function h : Sub V → R_G is *submodular* in the sense of GraphConnectivityAndFlows §4.1 (Tau Ceti `TauCeti.IsSubmodular`: h(a ⊔ b) + h(a ⊓ b) ≤ h(a) + h(b) for all a, b), and *supermodular* if h(a) + h(b) ≤ h(a ⊓ b) + h(a ⊔ b) for all a, b; h is submodular iff −h is supermodular.

**Statement.**

(a) For legal h: lift(X, h) ≥ 0 if h ≥ 0 and h(⊥) = h(⊤) = 0; lift(scale(X, a), h) = max(res a, 0)·lift(X, h); lift(shift(X, a), h) = lift(X, h) + res(a)·(h(⊤) − h(⊥)); tr shift(X, a) = tr X + res(a)·dim V; tr scale(X, a) = max(res a, 0)·tr X; and tr(X + Y) = tr X + tr Y.

(b) For legal supermodular h: X ↦ lift(X, h) is supermodular on the lattice of flags; defect_h ≥ 0 in every frame; lift(X, h) + lift(Y, h) ≤ lift(X + Y, h); and (1 − res t)·lift(X, h) + res(t)·lift(Y, h) ≤ lift(seg(X, Y, t), h) for 0 ≤ t ≤ 1. For legal submodular h these inequalities reverse.

(c) Put moment(X, a) = lift(X, b ↦ dim(a ⊓ b)) and pair(X, Y) = lift(X, a ↦ moment(Y, a)). Then:
- moment(X, ⊥) = 0, moment(X, ⊤) = tr X, and pair(X, Y) = pair(Y, X);
- moment(X, a) + moment(Y, b) ≤ moment(X ⊓ Y, a ⊓ b) + moment(X ⊔ Y, a ⊔ b), so moment(X, ·) is supermodular;
- pair(X, Z) + pair(Y, Z) ≤ pair(X + Y, Z), and pair(X, Y) + pair(Z, T) ≤ pair(X ⊓ Z, Y ⊓ T) + pair(X ⊔ Z, Y ⊔ T);
- pair(X, 0) = pair(0, X) = 0; pair(const_a, X) = pair(X, const_a) = res(a)·tr X; pair(scale(X, a), Y) = max(res a, 0)·pair(X, Y); pair(shift(X, a), Y) = pair(X, Y) + res(a)·tr Y; moment(const_a, u) = res(a)·dim u;
- X ≤ Y and u ≤ v give moment(X, v) − moment(X, u) ≤ moment(Y, v) − moment(Y, u);
- if Z has box b (G-moderate) and u ≤ v, then |moment(Z, v) − moment(Z, u)| ≤ res(b)·(dim v − dim u) and |pair(X, Z) − pair(Y, Z)| ≤ res(b)·d₁(X, Y).

(d) In a frame with codes x, y of X, Y: moment(X, a) = Σ_(P(i)) res(x_i)·mass(i) for a marked by P; pair(X, Y) = Σ_i res(x_i)·res(y_i)·mass(i); over(X, Y) = Σ_i max(res x_i − res y_i, 0)·mass(i); and d₁(X, Y) = Σ_i |res x_i − res y_i|·mass(i).

(e) For an isomorphism u: moment(move_u X, u(a)) = moment(X, a) and pair(move_u X, move_u Y) = pair(X, Y).

(f) Legal: moment and pair.

Route (T1).
- (a) Levelwise for the first claim. Scale and shift: an ordered code x of X (3.9(b)) gives the ordered codes max(a, 0)·x_i and x_i + a (3.8(d)); then 3.8(e), with Σ_i step_h(i) = h(⊤) − h(⊥). tr(X + Y) by 3.9(a), 3.8(e) and defect_dim = 0.
- (b) Levelwise for the first claim; the gaps in defect_h are ≥ 0. Superadditivity: a frame with x + y ordered (3.9(a)), 3.8(e), and lift(·, defect_h) ≥ 0 by (a). Segments: superadditivity and scale, with max(res(1 − t), 0) = 1 − res t. Submodular h through −h.
- (c) The moment inequality levelwise from the first inequality of 2.7(b), with the modular identity for a, b at t ≤ 0. Symmetry by 2.6(c) for (a, b) ↦ dim(a ⊓ b). Superadditivity of the pairing is (b) for moment(Z, ·). The pair inequality levelwise with 2.7(a). Constants by 2.6(b), scale and shift by (a). Slopes: the first inequality of 2.7(b) for X_t ≤ Y_t and u ≤ v. Box: const_(−b) ≤ Z ≤ const_b (1.2(c)), the slopes and 2.7(d) with k = res(b).
- (d) 3.8(e) with w(i) = [P(i)]·mass(i) (the marks of a ⊓ b), with w(i) = res(y_i)·mass(i), and over = tr(X ⊔ Y) − tr Y with the code max(x_i, y_i).
- (e) dim is invariant under isomorphisms (HyperfiniteLengthCategoriesPartIII §3.13(c)).

The general form of (a)–(b), for step maps of any lattice with values in a linearly ordered field and with the converse, is the section on the Lovász extension along chains of a lattice that this roadmap adds at the end of MatroidOptimization Layer 4 (MatroidOptimization §4.7, Exact supplier contracts); it is a comparison here, since its route does not use the modular law while the route above, through the joint frame, does.

*Needs:* 1.2; 1.3; 1.4; 2.5; 2.6; 2.7; 3.8; 3.9; HyperfiniteLengthCategoriesPartIII §3.9; HyperfiniteLengthCategoriesPartIII §3.13; GraphConnectivityAndFlows §4.1; Tau Ceti `TauCeti.IsSubmodular`.

Locators: OAI26lib F/Supermodular.lean (Supermodular, Submodular, lift_nonneg, lift_scale, lift_shift, tr_shift, tr_scale, tr_add, Submodular.neg, Supermodular.neg, Supermodular.lift, Submodular.lift, Supermodular.defect, Supermodular.lift_add, Submodular.lift_add, Supermodular.lift_seg, Submodular.lift_seg), F/Pair.lean (moment, pair, moment_bot, moment_top, pair_comm, moment_sort, supermodular_moment, pair_superadd, pair_sort, pair_zero, zero_pair, const_pair, pair_const, scale_pair, shift_pair, moment_mono_slope, moment_const, box.moment_slope, box.pair_sub_le, box.pair_lip, and the frame formulas Frame.Code.moment, pair, over, d₁), F/Via.lean (moment_move, pair_move); proved in the collection's Lean development. The library's Supermodular and Submodular are the predicates above.

*Status:* T1.

**Checks.**
- *Indicators.* pair(1_u, 1_w) = dim(u ⊓ w), the pairing of indicators of OAI26TSF Section 3.1 (p. 44); it is 0 for two lines of a plane.
- *Supermodularity is needed.* In an object of dimension 2 let h = −dim², which is not supermodular: h(ℓ₁) + h(ℓ₂) = −2 > −4 + 0 = h(ℓ₁ ⊔ ℓ₂) + h(ℓ₁ ⊓ ℓ₂). Then lift(1_(ℓ₁), h) + lift(1_(ℓ₂), h) = −2, while lift(1_(ℓ₁) + 1_(ℓ₂), h) = lift(const_1, h) = −4: superadditivity fails. For the supermodular dim² both sides are 2 ≤ 4.
- *A modular h gives equality.* For h = dim, which is both supermodular and submodular, both inequalities of (b) are equalities: tr(X + Y) = tr X + tr Y, as in (a).
- *Constants.* pair(const_a, const_b) = res(a)·res(b)·dim V, from pair(const_a, X) = res(a)·tr X and 2.7(a); for a = b = −1 it is dim V, while tr const_(−1) = −dim V.

Comparison: (a)–(b) are, for hyperfinite jump sets with values in R_G, the Lovász extension along chains of MatroidOptimization §4.7; the route through the joint frame is the identity that closes clause (iv) of 3.14, which needs the modular law. On the subsets of a finite set, with real values, ContinuousRankLatticesAndFiltrationsPartIV §5.3 identifies the step maps with the functions w on the set (through t ↦ {i : t ≤ w_i}), their sum with the sum of functions, the dilation by c ≥ 0 with cw, and the step integral of a function with its Lovász extension (MatroidOptimization §4.2); through it, the theorem of MatroidOptimization §4.7 for submodular functions there is Lovász's theorem (MatroidOptimization §4.4), a positively homogeneous function being convex iff it is subadditive. pair is the pairing of OAI26TSF Definition 3.3 (p. 43) by its layer formula (Lemma 3.16, p. 47). With 2.7(a), (a)–(c) give of OAI26TSF Proposition 3.7 "Flag geometry" (p. 44) that the trace is a valuation and affine on segments, and that pairing with a fixed flag is positively homogeneous, superadditive and concave on segments; its Lipschitz bound for the trace in the L² distance is not stated here. They give the concavity of the degree of Definition 7.21 (p. 139), and (d) is Definition 7.20 (p. 139) in a frame. For a modular lattice of finite length, the superadditivity of the extension of a degree function is Cor18 Section 2.2.10, Lemma 3; the pairing is Cor18 Section 2.3.1, its formula in an apartment Section 2.3.4, its concavity Lemma 5 (Section 2.3.5), and moment(X, ·) is the degree function deg_f of Section 2.3.6. The real-valued counterparts: superadditivity of integrated degrees for a degree supermodular on a sublattice (ContinuousRankLatticesAndFiltrations §8.2), of the mixed moment (ContinuousRankLatticesAndFiltrations §8.3), and integrated degrees of finite-step filtrations under scalars, dilations and shifts (ContinuousRankLatticesAndFiltrationsPartIV §5.1).

### 3.11 Cone identities, bounds and filtered maps

**Statement.**

(a) X + Y = Y + X; 0 + X = X; X + const_a = shift(X, a); shift(X, 0) = X; shift(0, a) = const_a; shift(const_a, b) = const_(a+b); shift(shift(X, a), b) = shift(X, a + b); shift(X, a) + Y = shift(X + Y, a); scale(X, 1) = X; scale(X, 0) = 0; scale(0, a) = 0; scale(const_b, a) = const_(max(a,0)·b); scale(X + Y, a) = scale(X, a) + scale(Y, a); seg(X, Y, 0) = X; seg(X, Y, 1) = Y; seg(X, X, t) = X; seg(X, Y, t) = seg(Y, X, 1 − t); scale and shift commute with ⊔, and shift with ⊓.

(b) Scaling two flags by a multiplies over and d₁ by max(res a, 0), and shifting both leaves them unchanged; over(const_a, const_b) = max(res a − res b, 0)·dim V and d₁(const_a, const_b) = |res a − res b|·dim V; over(X + Z, Y + T) ≤ over(X, Y) + over(Z, T), and the same for ⊓, for ⊔ and for d₁.

(c) For G-moderate a, c: X ≤ shift(Y, a) gives over(X, Y) ≤ max(res a, 0)·dim V; shift(X, −a) ≤ Y ≤ shift(X, a) gives d₁(X, Y) ≤ max(res a, 0)·dim V; box c gives d₁(X, 0) ≤ max(res c, 0)·dim V; |tr Z − tr T| ≤ d₁(Z, T); for X, Y with box c ≥ 0, |pair(X, Y)| ≤ res(c)²·dim V; for X with box c, d₁(scale(X, a), scale(X, b)) ≤ |res a − res b|·res(c)·dim V.

(d) *Filtered maps.* For f : V → W, X on V and Y on W: X *passes through f to* Y if f(X_t) ≤ Y_t (equivalently X_t ≤ f⁻¹(Y_t)) for all t; feed(X, f, Y)_t = f(X_t) ⊔ Y_t. Then:
- feed(X, f, Y) ≤ T iff X passes through f to T and Y ≤ T; passing gives leak_f(X, Y) = 0; passing through f to Y and through g to S gives passing through g∘f to S;
- if X and Z pass through f to Y and T, then combine(X, Z, p) passes to combine(Y, T, p), and X + Z to Y + T;
- leak_f(X, Y) = tr feed(X, f, Y) − tr Y = d₁(Y, feed(X, f, Y)); leak_f(X + Z, Y + T) ≤ leak_f(X, Y) + leak_f(Z, T);
- feed commutes with shifting and with scaling both flags; leak_f of two flags shifted by a is unchanged, and of two flags scaled by a is multiplied by max(res a, 0); for 0 ≤ a ≤ 1, leak_f(seg(X, Z, a), seg(Y, T, a)) ≤ (1 − res a)·leak_f(X, Y) + res(a)·leak_f(Z, T); and clamping or clipping both flags with the same bounds does not increase leak_f.
- Legal: feed.

Route (T1).
- (a) In a frame with codes of the flags (3.9), each identity is one of codes at the atoms of positive mass (3.8(c), (d)), with min(max(1 − t, 0), 1) = 1 − min(max(t, 0), 1); ⊔ and ⊓ with shift levelwise.
- (b) over = tr(X ⊔ Y) − tr Y with (a) and 3.10(a); constants by 3.10(d) in a frame of 0; (X + Z) ⊔ (Y + T) ≤ (X ⊔ Y) + (Z ⊔ T), with tr monotone and additive; ⊓ and ⊔ by 2.7(c).
- (c) 3.10(d) termwise: at positive mass, x_i ≤ y_i + a gives max(res x_i − res y_i, 0) ≤ max(res a, 0), and x_i − a ≤ y_i ≤ x_i + a gives |res x_i − res y_i| ≤ max(res a, 0); const_(±c) = shift(0, ±c); tr X − tr Y ≤ over ≤ d₁; the pair bound from 3.10(d) with |x_i|, |y_i| ≤ c; the scale bound from |res x_i| ≤ res c at positive mass.
- (d) Levelwise, with 1.4(b) for combine and the Galois connection of images and preimages (HyperfiniteLengthCategoriesPartIII §3.12(b)); D(f(X_t), Y_t) = dim(f(X_t) ⊔ Y_t) − dim Y_t and 2.7(a) for Y ≤ feed; feed(X + Z, f, Y + T) ≤ feed(X, f, Y) + feed(Z, f, T), with tr monotone and additive; seg by the sum bound and the scale formula.

*Needs:* 1.4; 2.7; 3.8; 3.9; 3.10; HyperfiniteLengthCategoriesPartIII §3.9; HyperfiniteLengthCategoriesPartIII §3.12.

Locators: OAI26lib F/Score.lean (plus_comm, zero_plus, plus_const, shift_zero, zero_shift, const_shift, shift_shift, shift_add, scale_one, scale_zero, zero_scale, const_scale, scale_add, seg_zero, seg_one, seg_self, seg_comm, sup_scale, sup_shift, inf_shift, over_scale, over_shift, d₁_scale, d₁_shift, over_const, d₁_const, over_add_add, over_inf_inf, over_sup_sup, d₁_add_add, d₁_inf_inf, d₁_sup_sup, over_le_of_le_shift, d₁_le_of_bracket, box.d₁_zero, abs_tr_sub_le, box.pair_bound, box.d₁_scale_le), F/Via.lean (Via, feed, cut_feed, feed_le, via_iff, Via.leak, Via.comp, Via.combine, Via.plus, via_feed, le_feed, leak_tr, leak_d₁, leak_add_add, feed_shift, feed_scale, leak_shift, leak_scale, leak_seg, leak_clamp, leak_clip, legal_feed); proved in the collection's Lean development.

*Status:* T1.

**Checks.**
- *The bracket bound is not the sum of two overlaps.* For X = const_0 and Y = const_(1/2), shift(X, −1/2) ≤ Y ≤ shift(X, 1/2) and d₁(X, Y) = (1/2)·dim V, which attains the bound of (c); bounding over(X, Y) and over(Y, X) separately would give only dim V.
- *The pairing bound is attained.* For X = Y = const_c with c ≥ 0, pair(X, Y) = res(c)²·dim V.
- *Shifting changes the pairing.* pair(shift(X, a), Y) = pair(X, Y) + res(a)·tr Y (3.10(c)), so pair is not invariant under shifting both flags, while over and d₁ are.
- *Passing through the zero map.* Every flag passes through the zero map to every flag, and feed(X, 0, Y) = Y, so leak_0(X, Y) = tr Y − tr Y = 0, as in 2.7(c).

Comparison: the cone of OAI26TSF Proposition 3.7 (p. 44), with the operations computed pointwise in the pair law (no completeness; the CAT(0) assertions are HyperfiniteLengthCategoriesPartVI's). The identities for constants, dilations and translations are those of Cor18 Section 2.2.3, and X + const_c = shift(X, c) is the real-valued ContinuousRankLatticesAndFiltrations §7.2(a). Filtered maps are the collection's own; (d) is its form of what OAI26TSF Section 7.3.7 states after Definition 7.26 (p. 143): the flag with cuts fX[t] + Y[t], convexity of the integrated leakage under simultaneous interpolation of the two flags, its positive homogeneity and its subadditivity under simultaneous addition of scores.

### 3.14 Two finite chains in a modular lattice

This section belongs in ContinuousRankLatticesAndFiltrationsPartIII Layer 3, after its §3.3, where it carries the calculus of the joint frame (3.9) to two finite chains of an arbitrary modular lattice with values in a linearly ordered field. It is stated here at the generality of its home, and is a comparison for 3.9.

Let L be a modular lattice with ⊥ and ⊤ and K a linearly ordered field. Let X, Y : K → L be decreasing and finite-step: for a finite nonempty S ⊆ K, X(t) = ⊤ for t ≤ min S, X(t) = ⊥ for t > max S, and X(t) = X(min{a ∈ S : a ≥ t}) otherwise; Y likewise with T. The integral of a function K → K that is constant on each of finitely many intervals (c, d] and 0 elsewhere is the sum of the (d − c)·value. Put X⁺(a) = X(the next element of S after a), and ⊥ if there is none; Y⁺ likewise. Order S × T by (a′, b′) ≻ (a, b) iff a′ + b′ > a + b, or a′ + b′ = a + b and a′ > a. For p = (a_p, b_p) let lo(p) = X(a_p) ⊓ Y(b_p), hi(p) = X⁺(a_p) ⊔ Y⁺(b_p), pre(p) = ⋁_(q≻p) lo(q) and post(p) = pre(p) ⊔ lo(p). An element c ∈ L is *marked* by P ⊆ S × T if lo(p) ≤ c for p ∈ P and c ≤ hi(p) for p ∉ P. 0 is the step map with S = {0}, and for monotone f : K × K → K the *step map of f* has at t the join of the X(a) ⊓ Y(b), (a, b) ∈ S × T, with f(a, b) ≥ t (for f = +, min, max this is X + Y, X ⊓ Y, X ⊔ Y).

**Statement.**

(i) post(p) ⊓ hi(p) = pre(p), and Σ_p (φ(post p) − φ(pre p)) = φ(⊤) − φ(⊥) for every map φ from L to an abelian group.

(ii) X(t) and Y(t) are marked by {p : t ≤ a_p} and {p : t ≤ b_p}; meets and joins of marked elements are marked by intersections and unions; an element marked by P is ⋁_(p∈P) lo(p), so two elements with a common mark are equal; the marked elements are the sublattice generated by the values of X and Y; if c is marked by P and c′ by P′, then c ≤ c′ iff post(p) = pre(p) for every p ∈ P ∖ P′; and the step map of a monotone f is marked at t by {p : t ≤ f(a_p, b_p)}. With ContinuousRankLatticesAndFiltrations §2.2 (the map U ↦ ⋁_(p∈U) lo(p) is a lattice homomorphism from the upper sets of S × T, ordered componentwise, with distributive image), that homomorphism is onto the marked elements, which therefore form a distributive sublattice. Hence any two chains of a modular lattice, finite or not, with or without ⊥ and ⊤, generate a distributive sublattice: three of its elements lie in the sublattice generated by finite subchains A, B, to which this statement applies in the interval from ⋀A ⊓ ⋀B to ⋁A ⊔ ⋁B.

(iii) For a modular increasing v : L → K (v(a ⊓ b) + v(a ⊔ b) = v(a) + v(b), and a ≤ b implies v(a) ≤ v(b)) and m(p) = v(post p) − v(pre p) ≥ 0: v(c) − v(⊥) = Σ_(p∈P) m(p) for c marked by P; and if v is strictly increasing and c′ is marked by P′, then c ≤ c′ iff P ∩ {m > 0} ⊆ P′.

(iv) Let Z : K → L be marked at every t by {p : t ≤ z_p} for scores z_p ∈ K: X with z_p = a_p, Y with b_p, and the step map of f with f(a_p, b_p) (by (ii), Z(t) = ⋁_(t≤z_p) lo(p)). With 0(t) = ⊤ for t ≤ 0 and ⊥ after, and any φ : L → K:

    ∫(φ(Z(t)) − φ(0(t)))dt = Σ_p z_p·(φ(post p) − φ(pre p)) − ∫D_φ(Z(t))dt,
    D_φ(c) = Σ_p [φ(pre p ⊓ c) + φ(pre p ⊔ (post p ⊓ c)) − φ(pre p) − φ(post p ⊓ c)],

where D_φ = 0 for modular φ, D_φ ≥ 0 for supermodular φ, and D_φ(Z(t)) = 0 for all t when post(p) ≤ Z(z_p) for all p, as for Z = X + Y. So, writing Λ_φ(Z) for the left side, Λ_φ(X + Y) − Λ_φ(X) − Λ_φ(Y) = ∫D_φ(X(t))dt + ∫D_φ(Y(t))dt for every φ. For v as in (iii): ∫(v(X(t)) − v(0(t)))dt = Σ_p a_p·m(p); the pairing ∫∫(v(X(t) ⊓ Y(u)) − v(X(t) ⊓ 0(u)) − v(0(t) ⊓ Y(u)) + v(0(t) ⊓ 0(u)))du dt is Σ_p a_p·b_p·m(p); and ∫(v(X(t) ⊔ Y(t)) − v(X(t) ⊓ Y(t)))dt = Σ_p |a_p − b_p|·m(p).

Route (T1).
- (i) pre(p) ≤ hi(p), since q ≻ p forces a_q > a_p or b_q > b_p. The modular law gives post(p) ⊓ hi(p) = pre(p) ⊔ (lo(p) ⊓ hi(p)); the corner identity (a ⊓ b) ⊓ (u ⊔ v) = (u ⊓ b) ⊔ (a ⊓ v) for u ≤ a and v ≤ b (`sup_inf_assoc_of_le` twice) puts lo(p) ⊓ hi(p) below pre(p). Telescoping along ≻ (`Finset.sum_range_sub`) proves the sum.
- (ii) The marks of X, Y, meets and joins follow from their inequalities. For monotone f, lo(p) occurs in its step map when t ≤ f(a_p, b_p); otherwise every contributing q has a_q > a_p or b_q > b_p, hence lo(q) ≤ hi(p). Join formula: list the grid as p_1 ≻ ⋯ ≻ p_N, so that pre(p_1) = ⊥ and post(p_k) = pre(p_(k+1)), and put c_0 = ⊥ and c_k = c ⊓ post(p_k); for p_k ∉ P, c_k ≤ post(p_k) ⊓ hi(p_k) = pre(p_k), so c_k = c_(k−1); for p_k ∈ P, as lo(p_k) ≤ c, the modular law gives c_k = (c ⊓ pre(p_k)) ⊔ lo(p_k) = c_(k−1) ⊔ lo(p_k); and c_N = c. The values of X and Y are marked, and ⋁_(p∈P) lo(p) lies in the sublattice they generate. Image of the homomorphism: for an upper set U, ⋁_(p∈U) lo(p) is marked by U, since a q ∈ U and a p ∉ U have a_q > a_p or b_q > b_p, so lo(q) ≤ hi(p); conversely an element marked by P is ⋁_(p∈P) lo(p), which is the join over the upper set generated by P, as lo decreases in each coordinate. Order: if c ≤ c′ and p ∈ P ∖ P′, then lo(p) ≤ c ≤ c′ ≤ hi(p), so post(p) ≤ hi(p) and post(p) = pre(p) by (i); conversely c_k ≤ c′ by induction on k, since c_k = c ⊓ pre(p_k) = c_(k−1) for p_k ∈ P ∖ P′ and lo(p_k) ≤ c′ for p_k ∈ P ∩ P′. For the chains: distributivity is a statement about three elements, each a lattice expression in finitely many elements of the chains.
- (iii) (i) for c′ ↦ v(c′ ⊓ c), with pre ⊔ (post ⊓ c) = post when lo ≤ c and post ⊓ c ≤ pre when c ≤ hi (this uses only that v is modular); the order criterion of (ii) for the last claim (for strictly increasing v, m(p) = 0 iff post(p) = pre(p)).
- (iv) Telescope φ(post(p) ⊓ c) − φ(pre(p) ⊓ c) along ≻. For c marked by P, adding D_φ(c) gives Σ_(p∈P) (φ(post p) − φ(pre p)): each term is its full increment on P and 0 off P. Apply this to Z(t) and 0(t) and integrate; ∫([t ≤ z_p] − [t ≤ 0])dt = z_p. If post(p) ≤ Z(z_p), each pair pre(p), post(p) ⊓ Z(t) is comparable, so its defect vanishes; for the sum this holds since q ≻ p implies a_q + b_q ≥ a_p + b_p. For modular v, integrate the mark identities for X(t) ⊓ Y(u), X(t) ⊔ Y(t) and X(t) ⊓ Y(t); the scalar integrals are a_p·b_p and |a_p − b_p|.

*Needs:* ContinuousRankLatticesAndFiltrations §2.2; Mathlib `IsModularLattice`, `sup_inf_assoc_of_le`, `Finset.sum_range_sub`.

*Status:* T1.

**Checks.**
- *Two lines.* In the subspaces of K² with v = dim, X = 1_u and Y = 1_v for lines u ≠ v, the grid and masses are those of 3.9, Checks: Σ a_p·m(p) = 1 = dim u, Σ a_p·b_p·m(p) = 0 = dim(u ⊓ v) and Σ |a_p − b_p|·m(p) = 2.
- *Modularity is needed for (i).* The pentagon witness of 3.9, Checks, read here: post(p) ⊓ hi(p) = c ≠ a = pre(p).
- *Two chains in the pentagon.* The chains 1 > c > a > 0 and 1 > b > 0 of the pentagon generate the whole pentagon, which is not distributive: the hypothesis of modularity cannot be dropped from the consequence of (ii).
- *The defect identity.* For φ = −dim² in the subspaces of K², X = 1_u and Y = 1_v: Λ_φ(X) = Λ_φ(Y) = −1 and Λ_φ(X + Y) = Λ_φ(const_1) = −4, and ∫D_φ(X(t))dt + ∫D_φ(Y(t))dt = 0 + (−2) = −2 = −4 − (−1) − (−1).

Comparison: the collection's own (OAI26lib F/Apartment.lean proves the hyperfinite form, 3.9). The distributivity of the sublattice generated by two chains of a modular lattice is the theorem of Birkhoff and Dedekind (Gra11 Theorem 363, as quoted in Cor18 Section 2.1.2), and for finite chains with ⊥ it is ContinuousRankLatticesAndFiltrations §2.2, which this section cites; the integral identities of (iv) are, for a modular lattice of finite length, the extension of degree functions and the pairing of Cor18 Sections 2.2.10 and 2.3.1–2.3.6.

### Examples

The joint frame of the indicators of two lines of a plane, with its masses, codes and the trace, pairing and distance computed in it; the supermodular dim² and the non-supermodular −dim² on two lines; constants with their pairing and distances; the pentagon as the non-modular lattice where the frame identity fails.

### Dependencies

3.8 uses 1.4, 2.5, 2.6, 2.7, HyperfiniteLengthCategoriesPartII §2.6, HyperfiniteLengthCategoriesPartII §4.12 and HyperfiniteLengthCategoriesPartIII §3.9. 3.9 uses 1.2, 1.4, 3.8, HyperfiniteLengthCategories §2.5, HyperfiniteLengthCategoriesPartII §4.12, HyperfiniteLengthCategoriesPartII §4.13, HyperfiniteLengthCategoriesPartIII §3.9 and HyperfiniteLengthCategoriesPartIII §4.16. 3.10 uses 1.2, 1.3, 1.4, 2.5, 2.6, 2.7, 3.8, 3.9, HyperfiniteLengthCategoriesPartIII §3.9, HyperfiniteLengthCategoriesPartIII §3.13 and GraphConnectivityAndFlows §4.1. 3.11 uses 1.4, 2.7, 3.8, 3.9, 3.10, HyperfiniteLengthCategoriesPartIII §3.9 and HyperfiniteLengthCategoriesPartIII §3.12. 3.14 uses ContinuousRankLatticesAndFiltrations §2.2 alone. Mathlib `IsModularLattice`, `sup_inf_assoc_of_le`, `Finset.sum_range_sub`; Tau Ceti `TauCeti.IsSubmodular`.

## Layer 4: charts and points

A coarser scale g ≤ G sees flags of g-moderate box. A chart fixes an object with a unit u of R_G that makes its dimension moderate at g; reading residues at g of quantities divided by u identifies flags whose overlap is chart-tiny. The resulting points form a lattice with a sum and a pairing into R_g, and a legal family of points is uniformly bounded.

### 4.12 Charts

For a scale g, a flag X *fits* g if it has a box b with b g-moderate.

**Statement.**

(a) Every flag fits G. A flag X fitting g fits every g′ ≥ g, has a box b ≥ 0 that is g-moderate, and has with any Z fitting g (on any object of any length category at G) a common such box. Fitting g is kept by cut maps, ⊓, ⊔, +, seg, shift and scale by g-moderate a, and feed; const_a fits g for g-moderate a, and so does clip(X, a) for g-moderate a ≥ 0.

(b) A *chart* of C at g is an object V of C (its *carrier*) with a *unit* u ∈ R_G, u > 0, such that the representative val(dim V/u) is g-moderate, and g ≤ G; charts carry the law of (carrier, unit). Its precision is (g, u) (HyperfiniteLengthCategoriesPartIII §1.1). For x ∈ R_G put rel(x) = x/u; x is *chart-small* (*chart-tiny*) if val(rel x) is g-moderate (g-tiny); and read(x) ∈ R_g is res_g(val(rel x)).

(c) On chart-small elements read is additive, subtractive and monotone, and read 0 = 0. For chart-small x, read x = 0 iff x is chart-tiny, and read x = read y iff x − y is chart-tiny (y chart-small). g-moderate elements are G-moderate. For flags X, Y on the carrier fitting g, pair(X, Y), d₁(X, Y), over(X, Y) and tr X are chart-small.

(d) Legal: carrier, unit, the constructor, rel, and read on chart-small arguments.

Route (T1).
- (a) g-moderate elements are closed under +, · and max (HyperfiniteLengthCategoriesPartII §1.2(d)); boxes by 1.4(d) and 3.11(d).
- (c) res_g is additive and monotone on g-moderate elements, and the representative map is additive and order-preserving (HyperfiniteLengthCategoriesPartII §2.6(a)–(b)). As g ≤ G, G-tiny elements are g-tiny (HyperfiniteLengthCategoriesPartII §1.2(d)), and val(res b), which differs from b by a G-tiny element, is g-moderate when b is. |pair| ≤ res(b)²·dim V (3.11(c), b a g-moderate box) divided by u, the representative map being multiplicative and order-preserving; d₁ by the triangle inequality through 0 and 3.11(c); over ≤ d₁; tr X = pair(X, const_1) (3.10(c)).

*Needs:* 1.2; 1.3; 1.4; 2.7; 3.10; 3.11; HyperfiniteLengthCategoriesPartII §1.2; HyperfiniteLengthCategoriesPartII §2.6; HyperfiniteLengthCategoriesPartIII §1.1.

Locators: OAI26lib F/Chart.lean (Fits, box.fits, Within.fits, Fits.up, Fits.bound, Fits.both, Fits.map, Fits.inf, Fits.sup, Fits.add, Fits.seg, fits_const, fits_zero, Fits.shift, Fits.scale, fits_clip, Fits.feed, Chart, legal_carrier, legal_unit, legal_mk, obs, rel, legal_rel, Small, Tiny, read, read_add, read_sub, read_mono, read_zero, read_eq_zero, read_eq, small_dim, small_pair, small_d₁, small_over, small_tr); proved in the collection's Lean development.

*Status:* T1.

**Checks.**
- *The chart of the scale itself.* For g = G and u = 1, every element of R_G is chart-small and read(x) = res_G(val x) = x: reading at G changes nothing, and chart-tiny means 0.
- *A coarser chart identifies.* For g < G and u = 1, x = res(1/v(G)) is a nonzero element of R_G (1/v(G) is G-moderate and not G-tiny), and val x is g-tiny: it differs by a G-tiny element from 1/v(G), which lies below every v(g)^(−n). So read x = 0 although x ≠ 0; at g = G no nonzero element reads 0.

Comparison: the collection's own.

### 4.13 Points of a chart

For a chart V at g and a flag X on its carrier fitting g, ⟨X⟩ is the set of flags Z on the carrier with over(Z, X) chart-tiny; the *points* of V are these sets, ordered by inclusion.

**Statement.** Every point is some ⟨X⟩; ⟨X⟩ ≤ ⟨Y⟩ iff over(X, Y) is chart-tiny, and ⟨X⟩ = ⟨Y⟩ iff d₁(X, Y) is chart-tiny; X ≤ Y gives ⟨X⟩ ≤ ⟨Y⟩. Points carry the law presented by (flag, point): over a testable type, a legal family of points is i ↦ ⟨X_i⟩ for a legal family of fitting flags.

(a) With a chosen representative of each point, p ⊓ q, p ⊔ q and p + q are the points of the meet, the join and the sum of the representatives; ⟨X ⊓ Y⟩ = ⟨X⟩ ⊓ ⟨Y⟩, ⟨X ⊔ Y⟩ = ⟨X⟩ ⊔ ⟨Y⟩ and ⟨X + Y⟩ = ⟨X⟩ + ⟨Y⟩; the points form a lattice with this ⊓ and ⊔; p ≤ q and p′ ≤ q′ give p + p′ ≤ q + q′. For a ∈ R_g, constant(a) = ⟨const_(val a)⟩, and ⟨const_a⟩ = constant(res_g a) for g-moderate a; a • p = ⟨scale(rep p, val a)⟩, and ⟨scale(X, a)⟩ = res_g(a) • ⟨X⟩ for g-moderate a.

(b) weight = read(dim V); pairing(p, q) = read(pair of the representatives), and pairing(⟨X⟩, ⟨Y⟩) = read(pair(X, Y)); pairing(p, r) + pairing(q, r) ≤ pairing(p + q, r); pairing(p, q) + pairing(r, s) ≤ pairing(p ⊓ r, q ⊓ s) + pairing(p ⊔ r, q ⊔ s); and a flag X with box a, a g-moderate, has constant(−res_g a) ≤ ⟨X⟩ ≤ constant(res_g a).

(c) For a probe I, a legal family of charts V_i at g and a legal family of points p_i of V_i, some a ≥ 0 in R_g has constant(−a) ≤ p_i ≤ constant(a) for all i.

(d) Legal: ⟨·⟩, ⊓, ⊔, +, constant, scalar multiplication, weight and pairing.

(e) *Every testable index type.* For a testable type J, a legal family of charts V_j at g and a legal family of points p_j of V_j, some a ≥ 0 in R_g has constant(−a) ≤ p_j ≤ constant(a) for all j. (c) is the case of a probe.

Route.
- The opening (T1). The definition gives a representative of every point. HyperfiniteLengthCategories §§4.9(c)–(d) and 4.12(d) give the presented law and the lifting of legal families of points to legal families of fitting flags over a testable type. Order: X ∈ ⟨X⟩ as over(X, X) = 0; conversely over(Z, Y) ≤ over(Z, X) + over(X, Y), the terms being nonnegative.
- (a) (T1). By 3.11(b) the operations respect chart-tiny overlaps (the overlap of meets, joins and sums of two pairs is at most the sum of the overlaps), which gives both inclusions through the representatives. Constants: d₁(const_a, const_(val b)) = |res a − res(val b)|·dim V for b = res_g a, with a − val b g-tiny and dim V/u g-moderate. Scale: d₁(scale(X, a), scale(Y, val b)) ≤ d₁(scale(X, a), scale(X, val b)) + max(res(val b), 0)·d₁(X, Y), with 3.11(b), (c).
- (b) (T1). Well defined because |pair(X, Z) − pair(Y, Z)| ≤ res(b)·d₁(X, Y) (3.10(c)); read is additive and monotone on chart-small pairings (4.12(c)), with 3.10(c); the box by 1.2(c).
- (c) (T2, outline of the library's steps). If g < G, choose legally for each i a mesh index t_i minimising res(c(t)) + res(v(G))·rel_i(d₁(X_i, clip(X_i, c(t)))) over the testable mesh (HyperfiniteLengthCategoriesPartII §§3.8(f) and 3.9(b)). Let b_i ≥ 0 be a g-moderate box of X_i; as b_i + 1 ≤ v(G), some mesh point t has res(c(t)) = res(b_i + 1) (HyperfiniteLengthCategoriesPartII §3.9(e)); then c(t) ≥ b_i, clipping at c(t) changes nothing, and the minimum is at most res(b_i + 1). Both terms being ≥ 0, res(c(t_i)) ≤ res(b_i + 1), so 0 ≤ c(t_i) ≤ b_i + 2 is g-moderate, and rel_i(d₁(X_i, clip(X_i, c(t_i)))) ≤ res(b_i + 1)/res(v(G)), whose representative is g-tiny because v(G) exceeds every standard power of v(g): the distance is chart-tiny. A common g-moderate bound a of the c(t_i) (HyperfiniteLengthCategoriesPartII §3.8(c), at the scale g) and the box clause of (b), applied to clip(X_i, c(t_i)), which has box a and the point p_i, give res_g(a). Otherwise G ≤ g, and a common G-moderate box of the X_i (1.2(b)) is g-moderate and serves.
- (d) (T1). Over a probe, lift legal points to legal fitting flags by the opening, apply the legal flag operations and the identities of (a)–(b), then the presented law. For constants and scalar multiplication, lift legal R_g scalars to internal g-moderate representatives (HyperfiniteLengthCategoriesPartII §2.7(b)); (a) identifies the resulting points. Weight and pairing use the legal read on chart-small values (4.12(c)–(d)).
- (e) (T2, through (c)). J is an internal retract of a probe I (HyperfiniteLengthCategories §3.8(d)), with internal maps σ : J → I and ρ : I → J such that ρ∘σ = id. The families V∘ρ and p∘ρ over I are legal (composition with an internal map, HyperfiniteLengthCategories §4.11). (c) gives a bound a for them, and p_j = p_(ρ(σ(j))) is bounded by a.

*Needs:* 1.2; 1.4; 2.7; 3.10; 3.11; 4.12; HyperfiniteLengthCategories §3.8; HyperfiniteLengthCategories §4.9; HyperfiniteLengthCategories §4.11; HyperfiniteLengthCategories §4.12; HyperfiniteLengthCategoriesPartII §1.2; HyperfiniteLengthCategoriesPartII §2.6; HyperfiniteLengthCategoriesPartII §2.7; HyperfiniteLengthCategoriesPartII §3.8; HyperfiniteLengthCategoriesPartII §3.9.

Locators: OAI26lib F/Show.lean (Point, showFlag, show_surj, show_le, show_eq, show_mono, legal_showFlag, exists_showFlag), F/ShowOps.lean (rep, repFits, show_rep, show_inf, show_sup, show_add, addPoint_mono, constant, show_const, show_scale, and the legalPoint lemmas), F/ShowPair.lean (weight, weight_eq, pairing, pairing_show, pairing_superadd, pairing_sort, show_box, boundedPoint, and the legalPoint lemmas); the opening, (a), (b) and (d) are proved in the collection's Lean development, and (c) is boundedPoint, whose steps the outline names.

*Status:* the opening, (a), (b) and (d) T1; (c) T2; (e) T2.

**Checks.**
- *Points are down-closed, not classes.* Every flag Z ≤ X lies in ⟨X⟩, since over(Z, X) = 0; for instance const_(−M) ∈ ⟨X⟩ for every G-moderate M with const_(−M) ≤ X, even when const_(−M) does not fit g. Defining ⟨X⟩ by chart-tiny d₁ instead would make the points equivalence classes, and inclusion of points would then be equality: the order of (a) would be trivial.
- *Tiny shifts are invisible.* For a G-tiny ε, d₁(const_0, const_ε) = |res ε|·dim V = 0, so ⟨const_0⟩ = ⟨const_ε⟩ = constant(0).
- *The box clause.* For X = 1_u (box 1), constant(−1) ≤ ⟨1_u⟩ ≤ constant(1), and pairing(⟨1_u⟩, ⟨1_w⟩) = read(dim(u ⊓ w)).

Comparison: the collection's own: the passage, in one sentence of OAI26TSF Section 7.3.6 after Definition 7.21 (p. 141), to residues of rescaled distances with points at tiny distance identified. HyperfiniteLengthCategoriesPartVI builds its arena of views on it. OAI26TSF Section 7.3.6 states no counterpart of (c).

### Examples

The chart of the scale itself (g = G, u = 1), where reading changes nothing; the points of constants and their scalar multiples; the box clause for indicators.

### Dependencies

4.12 uses 1.2, 1.3, 1.4, 2.7, 3.10, 3.11, HyperfiniteLengthCategoriesPartII §1.2, HyperfiniteLengthCategoriesPartII §2.6 and HyperfiniteLengthCategoriesPartIII §1.1. 4.13 uses 1.2, 1.4, 2.7, 3.10, 3.11, 4.12, HyperfiniteLengthCategories §3.8 (for (e)), HyperfiniteLengthCategories §4.9, HyperfiniteLengthCategories §4.11, HyperfiniteLengthCategories §4.12, HyperfiniteLengthCategoriesPartII §1.2, HyperfiniteLengthCategoriesPartII §2.6, HyperfiniteLengthCategoriesPartII §2.7, HyperfiniteLengthCategoriesPartII §3.8 and HyperfiniteLengthCategoriesPartII §3.9.

## Downstream consumers

A citation "§n" or "§n(x)" of this roadmap refers to the section with minor id n (Conventions).
- *HyperfiniteLengthCategoriesPartV* uses grains, flags, the cutwise operations and the cone operations (1.1–1.4, among them 1.2(b)), pieces and lifts (2.5(b), 2.6(a)), trace, overlap and leakage (2.7), the pairing (3.10, 3.10(c)), charts (4.12, 4.12(d)) and points (4.13 with its opening, (a), (b), (d) and (c)) for rich flags and chart points.
- *HyperfiniteLengthCategoriesPartVI* builds its arena of views on the points of 4.13, taking the opening, (a), (b) and (d) at status T1 for the operations, their legality and its axioms (A), (S), (O), and (c) at status T2 for its bound (B); it uses 1.2–1.4, 2.5 (with 2.5(d), (f)), 2.7(a), 3.8–3.10 (with 3.8(a), (c), (d), 3.9(a), (b), 3.10(d)) and 4.12(a), (c) for the geometry of flags.
- *SamplingFromExpandingNets* uses flags and "within" (1.2), span and the cut criterion of the sum (1.4(a), (d)), layer lifts (2.6), frames and codes (3.8(c)), the joint frame (3.9), moment and pair (3.10) and feed (3.11(d)).
- *SamplingFromExpandingNetsPartII* uses this roadmap through 3.10, and the Lovász extension along chains that this roadmap adds to MatroidOptimization.
- *ExtractionOfGaussianFlags* uses 1.1–2.6 (with 1.1(a), 1.2(a), 1.4(e), 2.5(c), (e) and 2.6(a)), 2.7, frames and the joint frame (3.8, 3.8(d), 3.9) and the pairing (3.10, 3.10(e)). ExtractionOfGaussianFlagsPartII uses 1.4 (with 1.4(d)), 3.8 (with 3.8(d)), 3.9 and 3.11 (with 3.11(a)); ExtractionOfGaussianFlagsPartIII uses 1.2–1.4; ExtractionOfGaussianFlagsPartIV uses 1.2–1.4, 2.5, 3.9 and 3.10 (with 3.10(c), (d)).
- *RestrictionToSynchronizedIntervals* uses 1.1, 1.2 (with 1.2(a)), 1.4(a), 2.5–2.7 (with 2.5(c), (e), 2.6(a)) and charts (4.12).
- Through these, the three results of the Summary: ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness.

## Scope and ownership

This roadmap owns:
- grains and their constructions (1.1); flags, "within", boxes, constants and the law of flags (1.2); zips, the modular lattice of flags, cut maps, box maps and indicators (1.3); spans, combine with its characterisation, rescoring, the sum, shift, scale, seg, clamp, clip and moves (1.4);
- the mesh measure, line(a, b), pieces with their integral, mix, pulses, stairs and the levelwise comparison (2.5); cross densities, cross and lifts (2.6); trace, overlap, d₁ and integrated leakage along maps (2.7);
- frames, steps, masses, gaps, defects, marks and codes, with the summation formula for lifts (3.8); the joint frame of two flags (3.9); supermodular lifts, moments and the pairing (3.10); the cone identities, the distance bounds, passing through a map and feed (3.11); the calculus of two finite chains in a modular lattice (3.14), which belongs in ContinuousRankLatticesAndFiltrationsPartIII Layer 3;
- fitting a scale and charts at it (4.12); points of a chart with their lattice, sum, scalar multiplication, weight and pairing, and the uniform bound over a probe and over every testable index type (4.13).

It cites and does not restate:
- the universe, transfer, internal maps and finiteness, ℝˢ, testable types, probes and retracts, laws, legal and presented families and the closure rules of legality (HyperfiniteLengthCategories §§2.5, 3.6–3.8 and 4.9–4.12);
- growth relations, scales, moderate and tiny elements, R_G with res, val and square roots, legality on R_G and G-small types, moderate bounds and legal choices of extrema, the testable mesh, internal measures, residue integrals and residue sums with their telescoping (HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6, 2.7, 3.8, 3.9 and 4.10–4.13);
- precisions, length categories, Sub V with dim and D, the leakage of zones, maps with images, preimages and rank, isomorphisms and hyperfinite joins (HyperfiniteLengthCategoriesPartIII §§1.1, 2.4, 2.8, 3.9, 3.12–3.14 and 4.16);
- the relative-rank inequalities of an isotone valuation (ContinuousRankLatticesAndFiltrationsPartIII §2.1), for 2.7(b);
- the homomorphism from the upper sets of the grid of two chains and the distributivity of its image (ContinuousRankLatticesAndFiltrations §2.2), for 3.14(ii);
- submodular functions on a lattice (GraphConnectivityAndFlows §4.1, Tau Ceti `TauCeti.IsSubmodular`), for 3.10.

It adds one section to a supplier: the Lovász extension along chains of a lattice, MatroidOptimization §4.7 (Exact supplier contracts), compared in 3.10.

Compared only: the real-valued filtrations of a complete continuous rank lattice, their reparametrisation, sup-convolution and integrated degrees (ContinuousRankLatticesAndFiltrations §§3.2, 3.3, 7.1, 7.2(a), 8.2 and 8.3 and the opening of its Layer 8; ContinuousRankLatticesAndFiltrationsPartIV §§4.2 and 5.1), in 1.2, 1.4, 2.6, 3.10 and 3.11; the identification, on the subsets of a finite set, of step maps with functions and of the step integral with the Lovász extension (ContinuousRankLatticesAndFiltrationsPartIV §5.3), in 3.10.

Boundaries:
- Rich flags and chart points are the subject of HyperfiniteLengthCategoriesPartV, and arenas, views, the CAT(0) geometry of flags and products of flags that of HyperfiniteLengthCategoriesPartVI; this roadmap takes nothing from them.
- The tactics of the formal library are not stated: the levelwise comparison 2.5(f) with the linearity of 2.5(c) is the rule its layer tactic implements, and the side conditions it closes by tactics are the closure rules of HyperfiniteLengthCategories §4.11 and the laws of HyperfiniteLengthCategoriesPartII §§1.1 and 1.2.
- No step of the collection's argument on ranks is stated here.

## Exact supplier contracts

### From Mathlib

- `Finset.min'`, `Finset.max'` (Mathlib/Data/Finset/Max.lean), for 1.1.
- `Finset.card_image_le` (Mathlib/Data/Finset/Card.lean: the image of a finite set has at most as many elements), for 1.1(b).
- `IsModularLattice` (Mathlib/Order/ModularLattice.lean: x ≤ z implies (x ⊔ y) ⊓ z = x ⊔ (y ⊓ z)) and `sup_inf_assoc_of_le` (the same file: the modular law as an equation), for 1.3, 3.9 and 3.14.
- `Int.floor` (Mathlib/Algebra/Order/Floor/Defs.lean), `Int.floor_le` (the same file) and `Int.lt_floor_add_one` (Mathlib/Algebra/Order/Floor/Ring.lean), for 2.5(a).
- `Finset.sum_range_sub` (Mathlib/Algebra/BigOperators/Group/Finset/Basic.lean: Σ_(i<n) (f(i + 1) − f(i)) = f(n) − f(0)), for the telescoping of 3.14.

### From Tau Ceti

- `TauCeti.IsSubmodular` (TauCeti/Order/Lattice/Submodular.lean: f(a ⊔ b) + f(a ⊓ b) ≤ f(a) + f(b) for all a, b of a lattice, with values in any type with addition and order), for 3.10; supermodular means `TauCeti.IsSubmodular` of the negative.

### From TauCetiRoadmap.HyperfiniteLengthCategories

Part I of the family, cited at the ids of its sections (minor id = the number the family cites it by):
- §2.5: transfer at a stage and its rules; §3.6: internal maps, internal predicates and subtypes, internal finiteness and internal cardinality; §3.7: ℝˢ as a linearly ordered field with floor and square roots; §3.8: the horizon, testable types and probes, with every testable type an internal retract of a probe (§3.8(d)).
- §4.9: spaces, laws, plots and legality, presented laws (§4.9(c)–(d)); §4.10: on a testable type legal maps are internal (§4.10(c)); §4.11: the closure rules of legality; §4.12: packing and presented families over a testable type (§4.12(d)).

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartII

- §1.1: the growth relations ≼_g, ≺_g, ≤ₐ_g, =ₐ_g with their laws; §1.2: the horizon and scales, v(G), the order of scales, G-moderate and G-tiny elements with their closure laws (§1.2(a)–(b), (d)).
- §2.6: R_G, val and res with their laws (§2.6(a)–(b)) and square roots (§2.6(c)); §2.7: legality on R_G and G-small types (§2.7(b), (d)).
- §3.8: moderate bounds of legal families (§3.8(c)), maxima on testable supports (§3.8(e)) and legal choices of minima (§3.8(f)); §3.9: the testable mesh and its points c(t) ∈ [0, v(G)] (§3.9(b), (e)).
- §4.10: internal finite sets and internal measures with testable support (§4.10(b)–(c)); §4.11: residue integrals of G-moderate mass, their laws and exchange (§4.11(d)–(e)); §4.12: G-light sets and residue sums over G-small types (§4.12(a)); §4.13: telescoping along a strict total order (§4.13(a)).

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartIII

- §1.1: precisions; §1.2: signatures; §2.4: length categories at a scale; §2.8: the leakage of zones, with the reading of ContinuousRankLatticesAndFiltrationsPartIII §2.1 for values in an ordered abelian group.
- §3.9: objects and subobjects; the bounded modular lattice Sub V (§3.9(b)) with dim ≥ 0, dim ⊥ = 0, dim strictly increasing and modular, and D (§3.9(c)); §3.12: maps, images, preimages, the Galois connection, images of joins and meets, rank (§3.12(a), (b), (d)); §3.13: isomorphisms, with images giving order isomorphisms of subobject lattices (§3.13(c)); §3.14: leakage of subobjects (§3.14(b)).
- §4.16: hyperfinite joins over G-small types, ⋁_i u_i ≤ p iff every u_i ≤ p (§4.16(d)).

### From TauCetiRoadmap.ContinuousRankLatticesAndFiltrations

- §2.2: for a modular lattice with ⊥ and decreasing maps of two linearly ordered sets into it, U ↦ ⋁_(p∈U) x(p₁) ⊓ y(p₂) is a lattice homomorphism from the finitely generated upper sets of the product, with distributive image; for 3.14(ii).

### From TauCetiRoadmap.ContinuousRankLatticesAndFiltrationsPartIII

- §2.1(b), (d), (e), (h): the relative-rank inequalities of an isotone valuation, for 2.7(b), read with values in R_G through HyperfiniteLengthCategoriesPartIII §2.8.

### From TauCetiRoadmap.GraphConnectivityAndFlows

- §4.1: submodular functions on a lattice are Tau Ceti `TauCeti.IsSubmodular`; for 3.10.

### From TauCetiRoadmap.MatroidOptimization

Compared: §4.2 (the Lovász extension of a set function on a finite type, with its values at indicators, homogeneity and constants) and §4.4 (Lovász's theorem: the extension is convex iff the function is submodular), in the Comparison of 3.10, where ContinuousRankLatticesAndFiltrationsPartIV §5.3 links them to the section below.

This roadmap adds one section at the end of MatroidOptimization Layer 4, with its own setting:

**4.7 The Lovász extension along chains of a lattice.** Let L be a lattice with ⊥ and ⊤ (no modular law is assumed), K a linearly ordered field and h : L → K. A *step map* is a decreasing X : K → L with a finite nonempty S ⊆ K such that X(t) = ⊤ for t ≤ min S, X(t) = ⊥ for t > max S and X(t) = X(min{a ∈ S : a ≥ t}) otherwise (Y likewise with T). 0 is the step map with S = {0}; 1_a is ⊤ for t ≤ 0, a for 0 < t ≤ 1 and ⊥ after; (X + Y)(t) is the join of the X(a) ⊓ Y(b) over the (a, b) ∈ S × T with a + b ≥ t, which does not depend on the finite sets S and T chosen (enlarging S by a point a′ adds only terms below the term at the least point of S at or above a′, or terms equal to ⊥); the sum is commutative and not associative in general; (cX)(t) = X(t/c) for c > 0, and 0X = 0; (X + c)(t) = X(t − c) for c ∈ K. The integral of a function K → K that is constant on each of finitely many intervals (c, d] and 0 elsewhere is the sum of the (d − c)·value, and Λ_h(X) = ∫(h(X(t)) − h(0(t)))dt. For every h: Λ_h(1_a) = h(a) − h(⊥); Λ_h(cX) = c·Λ_h(X) for c ≥ 0; Λ_h(X + c) = Λ_h(X) + c·(h(⊤) − h(⊥)); and Λ_h(1_a + 1_b) − Λ_h(1_a) − Λ_h(1_b) = h(a ⊓ b) + h(a ⊔ b) − h(a) − h(b). *Theorem:* Λ_h(X) + Λ_h(Y) ≤ Λ_h(X + Y) for all step maps X, Y if and only if h is supermodular (that is, −h is `TauCeti.IsSubmodular`); then (1 − s)·Λ_h(X) + s·Λ_h(Y) ≤ Λ_h((1 − s)X + sY) for 0 ≤ s ≤ 1; for submodular h the inequalities reverse.

Route: "only if" by the identity for 1_a + 1_b, which is a ⊔ b on (0, 1] and a ⊓ b on (1, 2] in any lattice. One step: let Z be a step map, b ∈ L, w > 0 in K and E the step map that is ⊤ for t ≤ 0, b for 0 < t ≤ w and ⊥ after; then (Z + E)(t) = Z(t) ⊔ (b ⊓ Z(t − w)), and supermodularity at the pair Z(t), b ⊓ Z(t − w), whose meet is b ⊓ Z(t), gives h((Z + E)(t)) − h(Z(t)) ≥ h(b ⊓ Z(t − w)) − h(b ⊓ Z(t)); the right side has integral w·(h(b) − h(⊥)) = Λ_h(E), being h(b) − h(⊥) times the indicator of an interval of length w plus differences of translates of indicators of intervals, so Λ_h(Z) + Λ_h(E) ≤ Λ_h(Z + E). Induction on the number of steps of Y: if Y′ has greatest score τ, b ≤ Y′(τ), and Y is Y′ with the value b on (τ, τ + w], then Y = Y′ + E, Λ_h(Y) = Λ_h(Y′) + Λ_h(E), and X + Y = (X + Y′) + E, both sides being (X + Y′)(t) ⊔ (b ⊓ X(t − w − τ)), as (X + Y′)(t − w) lies between X(t − w − τ) ⊓ Y′(τ) and X(t − w − τ), and b ≤ Y′(τ). The induction starts at Y = 0 + c, where X + Y = X + c. The identities hold for every h by evaluating the step integrals, and segments follow from superadditivity and dilations. *Checks:* in the pentagon {0 < a < c < 1, b}, which is not modular, h(0) = 0, h(a) = 1, h(c) = 3, h(b) = 2, h(1) = 7 is supermodular (the incomparable pairs give 1 + 2 ≤ 7 + 0 and 3 + 2 ≤ 7 + 0), and Λ_h(1_c + 1_b) − Λ_h(1_c) − Λ_h(1_b) = h(0) + h(1) − h(c) − h(b) = 2 ≥ 0; with h(1) = 4 instead, h is not supermodular and the same difference is −1 < 0. On the subsets of {1, 2} with f ∅ = f {1, 2} = 0 and f {1} = f {2} = 1 (submodular; the function of the first Check of §4.2) and the step map X_w(t) = {i : t ≤ w_i} for w : {1, 2} → K, Λ_f(X_w) = |w 1 − w 2|: for w 1 ≥ w 2 the integrand is 1 on (w 2, w 1] and 0 elsewhere. Comparison: for a modular lattice of finite length the "if" direction is the concavity of the extension of a degree function (Cor18 Section 2.2.10, Lemma 3). *Needs:* Tau Ceti `TauCeti.IsSubmodular`.

### Compared only

- ContinuousRankLatticesAndFiltrations §§3.2, 3.3, 7.1, 7.2(a), 8.2, 8.3 and the opening of its Layer 8, and ContinuousRankLatticesAndFiltrationsPartIV §§4.2 and 5.1: the real-valued counterparts over a complete continuous rank lattice, in the Comparison paragraphs of 1.2, 1.4, 2.6, 3.10 and 3.11.
- ContinuousRankLatticesAndFiltrationsPartIV §5.3: on the subsets of a finite set, step maps as functions and the step integral as the Lovász extension of MatroidOptimization §4.2, in the Comparison of 3.10, which through it reads the theorem of MatroidOptimization §4.7 on the subsets as Lovász's theorem, MatroidOptimization §4.4.
- Cor18 Section 2 and Gra11 Theorem 363: the classical theory of filtrations of a modular lattice of finite length and the theorem of Birkhoff and Dedekind, in the Comparison paragraphs.

## References

- [OAI26TSF] OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, OpenAI Math Release preprint, December 19, 2026 edition (repository openai/math, folder preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026, paper.pdf). Machine-written, not peer reviewed. Cited by printed numbers: Section 3, p. 42; Definitions 3.1 and 3.3, p. 43; Section 3.1, p. 44; Definition 3.5 and Proposition 3.7, p. 44; Example 3.8, Lemma 3.9 and Definition 3.10, p. 45; Definition 3.15 and Lemma 3.16, p. 47; Definition 5.1, p. 73; Section 7.3.6, Definition 7.17, Lemma 7.18 and Definition 7.19, p. 138; Definitions 7.20 and 7.21, p. 139; the sentence after Definition 7.21 on rescaled distances, p. 141; Section 7.3.7 and Definition 7.24, p. 142; Definition 7.26, p. 143.
- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math, folder lean/OAI/NumberTheory/RankCircuits/Flags, commit 25d68c0 (Lean 4 with Mathlib; machine-written, not refereed). Consulted as text for definitions and routes; the sections name the files and declarations.
- [Cor18] C. Cornut, *On Harder–Narasimhan filtrations and their compatibility with tensor products*, Confluentes Mathematici 10 (2018), no. 2, 3–49; read in HAL hal-01494169, version 2, whose numbering is used. Cited: Section 2.1.2 (apartments and the theorem of Birkhoff and Dedekind), Section 2.1.5, Sections 2.2.1, 2.2.3, 2.2.5, 2.2.6, 2.2.9 and 2.2.10 with Lemma 3, Sections 2.3.1, 2.3.4 and 2.3.6, and Lemma 5 (Section 2.3.5).
- [Gra11] G. Grätzer, *Lattice Theory: Foundation*, Birkhäuser/Springer Basel, 2011. Theorem 363 (two chains of a modular lattice generate a distributive sublattice), as quoted in Cor18 Section 2.1.2.
