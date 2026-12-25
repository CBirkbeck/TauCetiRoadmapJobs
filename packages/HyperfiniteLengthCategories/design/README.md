# Roadmap: hyperfinite length categories

**Summary.** This roadmap ultimately serves three arithmetic results, each stated given named inputs. For elliptic curves over ℚ, all zeros of the completed L-function lie on the central line Re s = 1 (ZerosOfEllipticLFunctions), and the rank equals the order of vanishing at s = 1 (RankAndOrderOfVanishing). Abelian varieties over number fields have finite Tate–Shafarevich groups (TateShafarevichFiniteness). The route runs through the later parts of this roadmap, HyperfiniteLengthCategoriesPartII to HyperfiniteLengthCategoriesPartVI, which build scales, length categories, flags, a selection principle and an arena of views; the arena's metric on flags enters a sampling theorem of the collection's formal proofs of all three results. This first part builds the nonstandard universe in which the later parts work, and proves no arithmetic.

A *stage system* is an ultrafilter U on a set W of worlds with a family of maps trim_j : W → S, the stages, preordered by factorisation U-almost everywhere. Its *bounded universe* holds, for each type α, the classes in the ultrapower of α along U of the families x ∘ trim_j. When the stages are directed (any two have a common upper bound), it is a directed union of the ultrapowers along the image ultrafilters base_j = trim_j(U), and an elementary substructure of the full ultrapower. In it the roadmap builds internal types (classes of families of types, at every universe level) and a transfer calculus. It also builds internal maps, predicates, finiteness and hyper arithmetic, and testable types: internally finite types of internal cardinality at most a standard power of a bound H. Probes are the testable types of level 3. Legality is a notion of admissible family defined through spaces of plots over probes. The internal vocabulary, testable types and legality are built for directed stage systems. The collection's own universe is one stage system, built from samples, fresh coordinates and coded stages. The headline theorems:

- *Transfer.* Let the stage system be directed and let an internal type I be represented at a stage j by types α(s). Suppose a property P of elements of I transfers, after every reindexing, to a samplewise property Q. Then some x ∈ I has P(x) exactly when, for base_j-most samples s, some b ∈ α(s) has Q(s, b); likewise for ∀ and the connectives.
- *Legal maps on testable types are internal.* If A is testable, every legal map from A to an internal type is the action of an internal map, and every legal predicate on A is internal. A family over a probe is legal exactly when it is internal.
- *Overspill and countable saturation.* Let the stage system be countably directed and H exceed every standard natural number. A legal predicate on ℕˢ that holds at every standard n holds at some k above all of them. Countably many legal predicates on an internal type, any finitely many of which have a common point, have a common point.
- *The collection's universe.* Every infinite type has a source of fresh coordinates. The collection's stages built from one are countably directed, and its bound horizonN exceeds every standard natural number, so all of the above holds there.

NonstandardExtensionsAndTransfer supplies Łoś's theorem with image ultrafilters and directed unions, which make the bounded universe of a directed stage system an elementary substructure of the full ultrapower. It also supplies products of ultrafilters along a well-order, which give the sources of fresh coordinates. Its overspill and countable saturation for the full ultrapower are the classical counterparts of the forms proved here. Mathlib supplies ultrafilters, germs along a filter and small types.

## How to read the build

Layer 0 defines stage systems. Layer 1 builds the collection's index set and its stage system. Layer 2 builds the bounded universe of a stage system, its internal types and transfer. Layer 3 builds the internal vocabulary: maps, predicates, finiteness, the index, hyper arithmetic, the horizon and testable types. Layer 4 builds legality and saturation, and ends by recording the collection's universe and the full ultrapower as instances. Sections 2.4–4.13 are stated for a stage system with the hypotheses each clause names; §4.15 states their case in the collection's universe.

## Conventions

- **Section numbers.** Sections are numbered k.n, where k is the layer and n runs once through the whole roadmap, so that n alone names one section. The sections 1.1, 1.2, 1.3, 2.4, 2.5, 3.6, 3.7, 3.8, 4.9, 4.10, 4.11, 4.12 and 4.13 carry the numbers 1–13, and 0.14 and 4.15 carry 14 and 15. A clause (x) of section k.n is cited as §k.n(x). The later parts of the family cite this roadmap by the short form §n(x), which means §k.n(x) here: §4(c) is §2.4(c), §8(d) is §3.8(d) and §12(e) is §4.12(e).
- **Stage systems.** A stage system 𝒮 = (W, S, J, U, trim) is defined in 0.14. "For U-most w" means that the set of worlds at which the statement holds lies in U, and "for base_j-most s" means the same for the ultrafilter base_j on samples. Sections 2.4 and 2.5 say clause by clause where directedness of 𝒮 is used, and from Layer 3 on 𝒮 is directed. Countable directedness and a horizon are assumed exactly where a clause names them.
- **Universe levels.** W, S and J are types of level 0. Internal types exist at every level u. The type D_u of pairs (T, t), with T a type of level u and t ∈ T, has level u + 1. Probes have the fixed level 3, so that they form a type.
- **Notation.** For a type α, αˢ is the standard internal type of α (2.4) and std : α → αˢ the standard embedding, as in ℕˢ, ℤˢ, ℚˢ, ℝˢ, ℂˢ and Propˢ. A →ᵢ B and A ×ᵢ B are the internal map and product types (3.6). [n] is the internal type of the naturals below n ∈ ℕˢ, |A|ₕ is internal cardinality, Truth(p) is the truth of p ∈ Propˢ, and x ∈ p is membership in an internal predicate. ★(t) is the quotation of 2.5. "By transfer" means by 2.5, from the ordinary statement named.
- **The collection's universe.** For a source σ of fresh coordinates for requests, 𝒞(σ) is the collection's stage system (§1.3(f)), and the collection's bound is H = horizonN (§3.8(a)). Sample, stage, world, trim, probe, space, law, plot, legal, testable and box are the collection's terms, each defined where it first appears.
- **Routes and the collection's proofs.** Every route is complete from Mathlib, the cited Tau Ceti declaration, the cited section of NonstandardExtensionsAndTransfer and earlier sections, with one exception. The route of §4.12(b) is an outline that names the steps of the collection's proof in order, and its detailed proof is the collection's, in the files that section names. The collection's Lean development (OAI26lib, folder `lean/OAI/NumberTheory/RankCircuits`, files `NSA/…` and `Grid/…`) proves most statements of Layers 1–4 in its own universe, the case 𝒮 = 𝒞(σ). Where it does, the section names the file and the declarations, and its routes use no feature of that universe beyond the hypotheses stated here. Where it does not, the section says that the statement is this roadmap's. The collection's Lean automates the rules of 2.5 and of 4.9–4.12 with tactics; the roadmap states the rules and not the tactics.
- **Formal statements.** In `Suggested.lean` a stage system is a structure. It holds its three types of level 0, the nonemptiness of its stages, its ultrafilter and its maps trim. The preorder on stages is defined from these, and directedness is a hypothesis on it, Mathlib's `IsDirected`. The collection's stage system is defined for a given source of fresh coordinates. The bounded germs form a subtype of Mathlib's `Filter.Germ`. Internal types and their elements follow §2.4(c). The file proves the smallness of fibres, whose route needs no directedness, and the closure of bounded germs under binary maps for a directed system. So no definition there rests on a theorem left with `sorry`.
- **The manuscript.** OAI26TSF works in another setting than the collection's Lean, and the differences are these. Its Definition 5.21 (p. 80) takes an elementary extension of the membership structure on V_(ω+ω2), with internal finiteness given by internal bijections with {1, …, k}. Here the universe is the bounded universe of a stage system, internal types are classes of families of types, and finiteness and cardinality are quotations (§3.6(c)). Its Definition 5.24 (p. 80) takes a possibly iterated ultrapower with Łoś's theorem. Here there is one ultrafilter of the collection's own construction (Layer 1), and transfer is proved for the bounded universe (2.5); standard parts are not treated in this roadmap. Its §7.3.1 (p. 130) transfers finite summation and induction to internal arrays and predicates; internal predicates and arrays are in 3.6 and 3.7, and this roadmap does not treat sums. Countable saturation of a first-order structure, its Definition 7.4 (p. 130), is compared with 4.13. Its Definition 7.10 (p. 132) allows internally finite index sets I with log(1 + |I|) in a given additive initial segment of the internal reals containing log G, G its scale. Here testable types satisfy log |A|ₕ ≤ n·log H for a standard n (3.8). The legality axioms of its Definition 7.10(ii) are compared in 4.9. Its Definitions 5.21–5.24 describe no index set; Layer 1 is the collection's.
- **Classical counterparts.** The ultrapower of a many-sorted structure, Łoś's theorem, internal sets, overspill and countable saturation for the full ultrapower are NonstandardExtensionsAndTransfer's, and DGL treats them for ultrapowers of superstructures. The bounded universe of a stage system is not the bounded ultrapower of a superstructure of DGL, Definition A.10 (p. 110): that one bounds the level of a set in a superstructure, while this one bounds the stage at which a family is read.

## Layer 0: Stage systems

The bounded universe of Layers 2–4 needs an ultrafilter on worlds, maps from worlds to samples, a preorder of these maps by factorisation, and, in places, directedness of that preorder. This layer defines the structure that carries these data.

### 0.14 Stage systems

A *stage system* 𝒮 = (W, S, J, U, trim) consists of three types W (worlds), S (samples) and J (stages) of level 0, with J nonempty, an ultrafilter U on W, and a map trim : J → W → S. For stages j and k and a map r : S → S, say that *j ≤ k by r* if r(trim_k(w)) = trim_j(w) for U-most w; such a pair (k, r) is a *reindexing* of j. Write j ≤ k if j ≤ k by some r. The image ultrafilter base_j = trim_j(U) on S (Mathlib `Ultrafilter.map`) is the *base* at j. 𝒮 is *directed* if any two stages have a common upper bound. It is *countably directed* if every sequence of stages has an upper bound. Prove:

(a) ≤ is a preorder on J: j ≤ j by the identity, and if j ≤ k by r and k ≤ l by r′, then j ≤ l by r ∘ r′.

(b) A countably directed stage system is directed: bound the sequence j, k, k, ….

(c) *The one-stage system of an ultrafilter.* For an ultrafilter U on a type W of level 0, let J be a point, S = W and trim the identity. This is a countably directed stage system with base U.

API:

- The preorder is reflexive and transitive as in (a). If j ≤ k by r and two maps r, r′ agree on a set of base_k, then j ≤ k by r′ as well.
- A reindexing composes with a reindexing of its target stage, as in (a).
- Directedness and countable directedness are invariant under replacing J by a cofinal subset, since only upper bounds enter them.

Route. (a) The identity has r(trim_j(w)) = trim_j(w) everywhere. For the composite, the two sets where r ∘ trim_k = trim_j and r′ ∘ trim_l = trim_k lie in U, and so does their intersection, on which r ∘ r′ ∘ trim_l = trim_j. Agreement on a set of base_k pulls back along trim_k to a set of U. (b) An upper bound of j, k, k, … bounds j and k. (c) The only stage is ≤ itself by the identity, and every sequence is constant.

*Needs:* Mathlib `Ultrafilter`, `Ultrafilter.map`.

**Checks.**

- *A principal ultrafilter collapses the preorder.* If U is principal at w₀, then for any stages j and k, the constant map with value trim_j(w₀) has j ≤ k by it. So all stages are equivalent, and each base_j is principal at trim_j(w₀).
- *A stage system that is not directed.* Let V be an ultrafilter on ℕ that is not principal, W = ℕ × ℕ with U = V ⊗ V (a set A ∈ U when, for V-most a, (a, b) ∈ A for V-most b), S = ℕ, and J = {1, 2} with the two projections as trims. Then 1 ≤ 2 would need r(b) = a for V-most a and V-most b. Two distinct such a would give disjoint sets {b : r(b) = a} in V, which is impossible. And 2 ≤ 1 would need, for V-most a, the singleton {r(a)} in V. So the two stages have no common upper bound in J.

### Examples

- The one-stage system of `Filter.hyperfilter` on ℕ has base the hyperfilter and one stage.
- The collection's stage system 𝒞(σ) is constructed in §1.3(f).

### Dependencies

0.14 needs Mathlib only (its *Needs:* line).

## Layer 1: The collection's index set

This layer builds the collection's stage system. Samples are drawn along an ultrafilter that forces every standard bound, and fresh coordinates make room for countably many stages. Stages read a truncated sample and a small code, and the coding makes every sequence of stages bounded. Later parts of the family use the particular features built here: capture (§1.1(c)), the coordinates of stages (§1.3(b)) and the formula of horizonCount (§1.3(c)).

### 1.1 Samples and the plane ultrafilter

(a) Let Alphabet_0 = ℕ, and let Alphabet_(n+1) be the set of subsets of Alphabet_n. A *letter* is a pair (n, a) with a ∈ Alphabet_n, and a *scroll* is a finite list of letters. A *plane sample* i = (outer, budget, idx, tape) consists of three naturals and a finite list (of rows) of finite lists of scrolls. A *plane stage* is a map s : ℕ → ℕ. The trim trim_s(i) is i with its tape cut to its first s(outer(i)) rows. Prove that if s(outer i) ≤ t(outer i), then trim_s(trim_t(i)) = trim_s(i), and that the flattened tape of trim_s(i) is a prefix of the flattened tape of i.

(b) An *input* is a quadruple (a, n, l, c) of a natural a, a map n : ℕ → ℕ, a finite set l of maps from plane samples to scrolls, and a map c : ℕ → ℕ. Inputs are ordered componentwise, pointwise on maps and by inclusion on finite sets. An input gives a plane sample as follows. List l in some order, put m = n(a), b = max(m, m·#l) and c′ = c(b), and build tapes T_0 = empty and T_(k+1) = T_k followed by the row (f(a, b, c′, T_k))_(f∈l). The sample is (a, b, c′, T_m). The *plane ultrafilter* is the image under this map of `Ultrafilter.of` of `Filter.atTop` on inputs. The order on inputs is directed and inputs exist, so `Filter.atTop_neBot` makes atTop proper.

(c) Prove that the following hold for plane-most samples i:

- outer(i) ≥ n, for each n ∈ ℕ;
- budget(i) ≥ f(outer(i)) and idx(i) ≥ f(budget(i)), for each f : ℕ → ℕ;
- the flattened tape has at most budget(i) scrolls;
- *capture*: for every plane stage s and every map f from plane samples to scrolls, f(trim_s(i)) occurs in the flattened tape of trim_(s+1)(i), where s + 1 is the plane stage n ↦ s(n) + 1.

(d) Plane stages are preordered by s ≤ t if s(outer i) ≤ t(outer i) for plane-most i. Prove that this preorder is total, that the stage 0 is least, that s ≤ s + 1, that max(s, t) is above s and t, and that every sequence (s_m) is bounded by t(n) = max_(m≤n) s_m(n).

Route. A property true at the sample of every input above one input y holds for plane-most samples, since `Ultrafilter.of` of atTop is finer than atTop (`Ultrafilter.of_le`). For outer take y = (n, id, ∅, id). For the budget take y = (0, f, ∅, id), as m = n(a) ≥ f(a) and b ≥ m. For idx take y = (0, id, ∅, f), as c′ = c(b) ≥ f(b). The flattened T_m has m·#l ≤ b scrolls, by induction on m. For capture take y = (0, s + 1, {f}, id), which gives m ≥ s(a) + 1 and f ∈ l. The first k ≤ m rows of T_m form T_k, by induction, so trim_s(i) = (a, b, c′, T_(s(a))), and the row added in T_(s(a)+1) contains f(trim_s(i)). (a) Cutting a list to k rows and then to k′ ≤ k rows cuts it to k′ rows, and trims keep outer. (d) The sets where s(outer i) ≤ t(outer i) and where t(outer i) ≤ s(outer i) cover all samples, so one of them lies in the ultrafilter. For the sequence, s_m(outer i) ≤ t(outer i) once outer(i) ≥ m, which holds for plane-most i by (c).

The collection's Lean development proves (a)–(d) (OAI26lib, `NSA/Shelf.lean`: Plane.Sample, Plane.trim, Plane.trim_trim, Plane.trim_prefix, Plane.sample, Plane.uf, Plane.outer_ge, Plane.budget_ge, Plane.idx_ge, Plane.short, Plane.capture, Plane.Stage.total, Plane.Stage.first_le, Plane.Stage.le_next, Plane.Stage.le_joint_left, Plane.Stage.sequence_bound).

*Needs:* Mathlib `Ultrafilter.of`, `Ultrafilter.of_le`, `Ultrafilter.map`, `Filter.atTop`, `Filter.atTop_neBot`.

**Checks.**

- *A computed sample.* The input (2, id, ∅, id) gives m = 2, b = max(2, 0) = 2, c′ = 2 and two empty rows. Its sample is (2, 2, 2, [[], []]), whose flattened tape has 0 ≤ 2 scrolls. The trim at the constant plane stage 1 keeps one empty row, and the trim at the stage 0 has the empty tape.
- *The plane ultrafilter is not principal.* By (c), outer(i) ≥ n for plane-most i, for every n, so no single sample carries the ultrafilter.

### 1.2 Fresh coordinates

(a) For a type K, a *source of fresh coordinates* for K consists of two data. The first is a nonempty linearly ordered type C of the level of K, the *coordinates*, such that every map K → C has a strict upper bound in C. The second is an ultrafilter V on the maps C → Fin(K), where Fin(K) is the set of finite subsets of K, with the following *freshness* property. Let i ∈ C, let p(a, x) be a predicate of a ∈ Fin(K) and x : C → Fin(K) that, for each a, depends only on the values of x below i, and let s ∈ Fin(K). If, for every a ⊇ s, p(a, x) holds for V-most x, then p(x(i), x) holds for V-most x.

(b) If K is infinite, a source of fresh coordinates for K exists, with C the well-ordered type of the initial ordinal of the cardinal 2^#K.

(c) For every finite K a source exists as well, so every type has one.

API:

- When K is nonempty, the coordinates of a source have no greatest element, since a constant map K → C has a strict upper bound. For K empty the bound on maps K → C says nothing.
- *Coordinates are large.* For every i ∈ C and every s ∈ Fin(K), s ⊆ x(i) for V-most x (freshness with p(a, x) the predicate s ⊆ a).

Route. (b) Let C be the well-ordered type of the initial ordinal of 2^#K. Since ℵ₀ ≤ #K and 1 < 2, Mathlib `Cardinal.lt_cof_ord_power` with `Ordinal.cof_toType` gives #K < cof(C). So C is nonempty, and a map K → C with no strict upper bound would have a cofinal range of cardinality at most #K (`Order.cof_le`), which is impossible. Let W be `Ultrafilter.of` of atTop on Fin(K), and let V be the ultrafilter on the product of the copies Fin(K) along the well-order C, with W at every coordinate, given by NonstandardExtensionsAndTransfer §1.1(e). For freshness, the set of the a with p(a, x) for V-most x contains every a ⊇ s. That is the set {a : s ⊆ a}, which lies in atTop and hence in W (`Ultrafilter.of_le`). So it holds for W-most a, and NonstandardExtensionsAndTransfer §1.1(e), from right to left, gives p(x(i), x) for V-most x. (c) Take C = ℕ, lifted to the level of K, where every map from a finite K has a strict upper bound (the maximum plus one, or 0 when K is empty). Take V the principal ultrafilter at the constant map with value K. The hypothesis of freshness at a = K ⊇ s says that p(K, x) holds at that constant map, which is the conclusion there.

The collection's Lean development proves (a) and (b) (OAI26lib, `NSA/Fresh.lean`: Source, Fresh.source, Source.exists). Its construction of V (Fresh.addCoord, Fresh.combine, Fresh.before, Fresh.through) is the construction of NonstandardExtensionsAndTransfer §1.1(e) for X_c = Fin(K) and W_c = W, and freshness is the implication from right to left of that clause. The structure of (a), with its bound on the maps K → C, is the collection's own. Clause (c) is this roadmap's.

*Needs:* NonstandardExtensionsAndTransfer §1.1; Mathlib `Ultrafilter.of`, `Ultrafilter.of_le`, `Filter.atTop`, `Cardinal.lt_cof_ord_power`, `Ordinal.cof_toType`, `Order.cof_le`.

**Checks.**

- *No principal ultrafilter is a source for an infinite K.* If V were principal at a map c : C → Fin(K), the API's largeness would give s ⊆ c(i) for every finite s ⊆ K. For infinite K, a finite c(i) misses some point, so it fails at s = {that point}.
- *Finite K, computed.* For K = {0, 1}, C = ℕ and V principal at the constant map with value {0, 1}, freshness with p(a, x) the predicate {0} ⊆ a holds: the hypothesis holds for every a ⊇ {0}, and the conclusion {0} ⊆ x(i) holds at that constant map.

### 1.3 Worlds, stages and trims

(a) *Requests* are the maps ℕ → ℕ. Fix a source σ of fresh coordinates for requests, with coordinates C and ultrafilter V. One exists by §1.2(b), as requests are infinite; the collection fixes one by choice, and every statement below holds for every σ. A *world* w is a pair of a plane sample head(w) and a coordinate assignment a(w) : C → Fin(requests); outer(w), budget(w) and idx(w) are those of head(w). The *world ultrafilter* is the limit along V (Mathlib `Ultrafilter.bind`) of the plane ultrafilters paired with each assignment. So a property P holds for most worlds when, for V-most assignments a, P(h, a) holds for plane-most samples h. Prove that a property of plane-most samples holds of head(w) for most worlds.

(b) From here on a *sample* is a pair (h, z) of a plane sample and a natural. A *stage* j consists of a plane stage s_j (its horizon), a map z_j from worlds to ℕ, a coordinate c_j ∈ C and a map e_j : ℕ → ℕ, subject to two conditions. First, z_j(w) < rootCount(idx w)^(e_j(outer w)) for all w. Second, z_j(h, a) = z_j(h, a′) whenever a and a′ agree at all coordinates ≤ c_j. The trim at j is trim_j(w) = (trim_(s_j)(head w), z_j(w)). Write j ≤ k if some map r from samples to samples has r(trim_k(w)) = trim_j(w) for most worlds; this is the preorder of 0.14. A *first stage* has horizon 0, z = 0, e = 0 and any coordinate.

(c) Define horizonCount(n) = ⌈exp(exp((57/100000)·log d))⌉, with d = 2^(2^(n^510000001)) and the real exp and log; it is a positive natural. Define rootCount(n) as the greatest d ≤ max(n, horizonCount(n)) with d^(n+1) ≤ max(n, horizonCount(n)) (Mathlib `Nat.findGreatest`). Prove three facts: rootCount(n) ≥ 1; rootCount(n)^(n+1) ≤ max(n, horizonCount(n)); and every d with d^(n+1) ≤ max(n, horizonCount(n)) is ≤ rootCount(n).

(d) For every stage j, z_j(w) < max(idx w, horizonCount(idx w)) for most worlds.

(e) Every sequence of stages has an upper bound. In particular any two stages j and k have a common upper bound.

(f) The worlds, the samples, the stages, the world ultrafilter and the trims form a stage system 𝒞(σ) (0.14), and it is countably directed.

Route. (a) The limit along V of ultrafilters each containing the set of worlds whose head satisfies the property contains that set. (c) The value horizonCount(n) is the ceiling of a positive real, so it is ≥ 1, and d = 1 qualifies. Every qualifying d has d ≤ d^(n+1) ≤ max(n, horizonCount(n)), so it lies in the range searched (`Nat.le_findGreatest`), and the greatest one qualifies (`Nat.findGreatest_spec`). (d) For most worlds e_j(outer) ≤ budget ≤ idx, by §1.1(c) with f = e_j and then f = id. So z_j < rootCount(idx)^(e_j(outer)) ≤ rootCount(idx)^(idx+1) ≤ max(idx, horizonCount(idx)), by rootCount ≥ 1 and (c). (e) Let j_0, j_1, … be stages. Their horizons have an upper bound s (§1.1(d)). The map requests → C sending f to c_(j_(f(0))) has a strict upper bound c (§1.2(a)), which lies above every c_(j_m), by the constant request m. Put E_m(k) = e_(j_k)(m) for k < m, and N = b^(Σ_(k<m) E_m(k)). Code the tuples (z_k)_(k<m) with z_k < b^(E_m(k)) injectively by the naturals below N, through a bijection between the product of the sets {0, …, b^(E_m(k)) − 1} and {0, …, N − 1}. The stage t has horizon s, coordinate c and exponent map m ↦ Σ_(k<m) E_m(k). Its z_t(w) is the code of (z_(j_k)(w))_(k<m) at m = outer(w) and b = rootCount(idx w), both read off the sample, and it depends only on coordinates ≤ c. For each n, the map r_n(h, z) = (trim_(s_(j_n))(h), the n-th entry decoded from z) has r_n(trim_t(w)) = trim_(j_n)(w) whenever s_(j_n)(outer) ≤ s(outer) and outer ≥ n + 1, and these hold for most worlds (§1.1(a), (c) and (d), carried to worlds by (a) of this section). For two stages use the sequence j, k, k, …. (f) A first stage exists, as C is nonempty, so the stages form a nonempty type; the types are of level 0; and (e) is countable directedness.

The collection's Lean development proves (a)–(e) (OAI26lib, `NSA/Hull.lean`: World, uf, plane, Stage, trim, the preorder on stages, Stage.first, Stage.small, Stage.sequence_bound, Stage.joint_exists; `NSA/RootCount.lean`: horizonCount, horizonCount_pos, rootCount, le_rootCount, rootCount_pos, root_pow). Clause (f) is this roadmap's packaging of (b) and (e). Clause (e) gives the directedness that NonstandardExtensionsAndTransfer §1.1(d) asks of the maps trim_j (§2.4(e)), and §4.13 uses its countable form.

*Needs:* §§0.14, 1.1 and 1.2; Mathlib `Ultrafilter.bind`, `Nat.findGreatest`, `Nat.le_findGreatest`, `Nat.findGreatest_spec`, `Real.exp`, `Real.log`, `Nat.ceil`.

**Checks.**

- *Computed values of the counts.* At n = 0, d = 2^(2^0) = 2, and (57/100000)·log 2 ≈ 0.000395, so horizonCount(0) = ⌈exp(1.000395…)⌉ = ⌈2.7193…⌉ = 3. At n = 1, d = 4, and horizonCount(1) = ⌈exp(1.000790…)⌉ = ⌈2.7204…⌉ = 3. So rootCount(0) = 3, the greatest d ≤ 3 with d ≤ 3, and rootCount(1) = 1, the greatest d ≤ 3 with d² ≤ 3. A reading with exponent n in place of n + 1 would give rootCount(1) = 3.
- *The first stage.* At a first stage the size condition reads 0 < rootCount(idx w)^0 = 1, and trim_first(w) is head(w) with the empty tape, paired with 0.

### Examples

- Two stages with horizons s and t and z = 0 are bounded by the stage with horizon max(s, t) and z = 0, by §1.1(d), without the coding of (e).

### Dependencies

1.1 needs Mathlib only. 1.2 needs NonstandardExtensionsAndTransfer §1.1. 1.3 needs 0.14, 1.1 and 1.2.

## Layer 2: The bounded universe and transfer

Throughout this layer 𝒮 = (W, S, J, U, trim) is a stage system (0.14). Each clause names the cases in which 𝒮 must be directed. This layer builds the germs of bounded support, the internal types of every level, representation at a stage, the relation to ultrapowers, and the transfer calculus with its quotation.

### 2.4 Germs at bounded support; internal types

(a) If j ≤ k by r, the image of base_k under r is base_j. If a property holds for base_j-most samples, then some map r has j ≤ j by r and the property holds at every r(s). Take r equal to the identity where the property holds and to one sample where it holds elsewhere.

(b) *Germs.* For a type α, G(α) is the set of the classes, in Mathlib's `Filter.Germ` of α along U, of the families x ∘ trim_j, for a stage j and a map x : S → α; g_j(x) is that class. Prove:

- g_j(x) = g_j(y) exactly when x(s) = y(s) for base_j-most s;
- g_k(x ∘ r) = g_j(x) if j ≤ k by r;
- every map α → β acts on classes (`Filter.Germ.map`) and preserves G;
- if 𝒮 is directed, any two elements of G(α) and G(β) are g_j(x) and g_j(y) for one j, and every map α × β → γ acts on classes (`Filter.Germ.map₂`) and preserves G.

(c) *Internal types.* D_u is the type of pairs (T, t) of a type T of level u and t ∈ T. The map tok : G(D_u) → G(Type u) applies the first projection. For A ∈ G(Type u), the *fibre* Fiber(A) is {e ∈ G(D_u) : tok(e) = A}. Prove that Fiber(A) is in bijection with a type of level u (Mathlib `Small`); this needs no directedness. For a type α, the elements of αˢ are the elements of α, called *standard*, together with the elements of G(α) that are not classes of constant families, called *exotic*. Prove that αˢ → G(α), sending a standard x to the class of the constant family x, is a bijection. An *internal type of level u* is an element of (Type u)ˢ, that is, a type α of level u (standard) or an exotic class A. Its *token* in G(Type u) is the constant class of α, respectively A, and token is a bijection. Its elements are those of αˢ, respectively of a copy of Fiber(A) of level u (Mathlib `Shrink`). Prove that for every internal type I, the *payload* x ↦ payload(x) is a bijection from the elements of I onto Fiber(token I). On αˢ it sends x to the class of the pairs (α, x).

(d) *Representation.* An element x ∈ I is *represented at j* by a family y with y(s) ∈ α(s) if payload(x) = g_j(s ↦ (α(s), y(s))). I is represented at j by α if token(I) = g_j(α). Prove the following:

- if x is represented by y, then I is represented by α;
- after j ≤ k by r, y ∘ r represents x at k;
- every y with y(s) ∈ α(s) represents exactly one element when I is represented at j by α;
- two elements represented at j by y and y′ are equal exactly when y(s) = y′(s) for base_j-most s;
- std(x) is represented at every stage by the constant family x;
- for x : S → α, germ_j(x) ∈ αˢ is the element represented at j by x.

If 𝒮 is directed, two further facts hold. First, if I is represented at j by α, every element of I is represented, at some reindexing (k, r) of j, by some y with y(s) ∈ α(r(s)). Second, every element of αˢ, and every pair in αˢ × βˢ, is represented at one stage by families of α (and β).

(e) *Relation to ultrapowers.* Let 𝒮 be directed. Let M be a structure for a many-sorted first-order language whose sorts are nonempty types, and M^U its ultrapower along U (NonstandardExtensionsAndTransfer §1.1). Prove that the classes g_j(x), over all stages j, form an elementary substructure of M^U containing the standard elements. Prove also that for each stage j, [x] ↦ g_j(x) is an elementary embedding into M^U of the ultrapower of M along base_j. Through (c), αˢ is the sort α of this substructure. The elements of an internal type I of level u are the elements e of the sort D_u with tok(e) = token(I), for the structure with sorts D_u and Type u and the map tok.

API:

- G(α) ⊆ Germ U α contains the constant classes, and the inclusion commutes with the actions of maps of (b).
- αˢ ≅ G(α) commutes with std and the constant classes, and transports the actions of maps of (b) to αˢ.
- token and payload are bijections as in (c), and payload(x) has token token(I) (that is, tok(payload x) = token I).
- germ_j(x) = germ_j(y) exactly when x = y for base_j-most samples, and germ_j(const a) = std a.

Route. (a) For a set T of samples, r⁻¹(T) ∈ base_k exactly when {w : r(trim_k(w)) ∈ T} lies in U. As r ∘ trim_k = trim_j for U-most w, that holds exactly when {w : trim_j(w) ∈ T} lies in U. For the second claim, a sample where the property holds exists. (b) Mathlib `Filter.Germ.coe_eq`: g_j(x) = g_j(y) exactly when x ∘ trim_j = y ∘ trim_j for U-most w, that is, x = y for base_j-most samples. The second claim follows by (a). For the third, f ∘ (x ∘ trim_j) = (f ∘ x) ∘ trim_j. For the fourth, take a common upper bound l of the stages of the two classes and reindex both to l. (c) Smallness, with no directedness. For each stage k at which A = g_k(β) for some β, choose one such β_k. For e ∈ Fiber(A), choose k and d : S → D_u with e = g_k(d). Then tok(e) = A gives that the types of d(s) equal β_k(s) for base_k-most s. Send e to the pair of k and the family s ↦ the value of d(s) in β_k(s) where its type is β_k(s), and nothing elsewhere. This is a map into the type of the pairs of a stage k and a family assigning to each s either an element of β_k(s) or nothing (Option β_k(s)), which has level u. It is injective: two classes sent to the same pair agree on the set of base_k where both types are β_k(s), so they are equal by (b) (Mathlib `small_of_injective`). The constant classes are injective in their value (`Filter.Germ.const_inj`, U being proper), which gives the bijection αˢ → G(α) and the bijectivity of token. On αˢ, payload is the classwise map x ↦ (α, x), injective as t ↦ (α, t) is. It is onto Fiber(constant α): reindex an element g_k(d) at k by the second claim of (a), so that the types of d(r(s)) are α everywhere, and read off the values. On an exotic A, payload is the bijection with the copy of the fibre. (d) The first claims unfold the definitions with (b). For a representative of x: payload(x) is some g_k(d). For directed 𝒮, take k above j and the stage of d. Then d(s) = (α(r(s)), y(s)) for base_k-most s by (b), and (a) repairs the other samples. Uniqueness is the injectivity of payload. (e) Apply NonstandardExtensionsAndTransfer §1.1(d) to the index set W, the ultrafilter U and the family of maps (trim_j)_(j∈J). The family is nonempty, and in it trim_j and trim_k both factor, for U-most w, through the trim at a common upper bound of j and k. The elements at stage j are the image of the ultrapower along the image ultrafilter base_j.

The collection's Lean development proves (a)–(d) in its universe (OAI26lib, `NSA/Boot.lean`: base, Reidx, reindex_of_eventually, GermKit.G, GermKit.g, GermKit.geq, GermKit.g_reidx, GermKit.pair_surj, GermKit.D, GermKit.tok, GermKit.Fiber with its Small instance, GermKit.U, GermKit.image_bijective, GermKit.Carrier, Obj, Obj.token, payload, payload_inj, germEquiv, germ, germ_eq, germ_const, Rep, rep_obj, Rep.type, Rep.reidx, Rep.exists_rep, Rep.exists_represented, Rep.eq_iff; `NSA/Sequences.lean`: exists_rep_hy, pair_rep_hy). Its smallness of fibres passes through representation and so uses directedness. The route above, at one stage, and clause (e) are this roadmap's. NonstandardExtensionsAndTransfer states its Layers 2–5 for the classes of all families, the full ultrapower, and not for a bounded universe.

*Needs:* §0.14; NonstandardExtensionsAndTransfer §1.1; Mathlib `Filter.Germ`, `Filter.Germ.coe_eq`, `Filter.Germ.map`, `Filter.Germ.map₂`, `Filter.Germ.const_inj`, `Small`, `Shrink`, `small_of_injective`.

**Checks.**

- *An empty type.* For empty α there is no family S → α, so G(α) and αˢ are empty. This is why (e) asks for nonempty sorts, as NonstandardExtensionsAndTransfer §1.1 does.
- *A principal ultrafilter has no exotic elements.* If U is principal at w₀, then g_j(x) is the constant class of x(trim_j(w₀)), so every element of αˢ is standard and every internal type is a type.
- *Directedness is needed for binary maps.* In the stage system of the second Check of 0.14, g_1(id) + g_2(id) is the class of (a, b) ↦ a + b. It is not g_1(z) for any z, since that would need, for V-most a, the singleton {z(a) − a} in V. It is not g_2(z) either, since that would need disjoint sets {b : z(b) − b = a} in V for two distinct a. So addition does not preserve G(ℕ) there.

### 2.5 Transfer and the quotation

For a stage j, a proposition p *transfers at j* to a family q of propositions on samples if p holds exactly when q(s) holds for base_j-most s. Prove:

(a) A proposition transfers to its constant family. If x, y ∈ I are represented at j by x′, y′, then x = y transfers to s ↦ (x′(s) = y′(s)).

(b) If p and q transfer to p′ and q′, then p ∧ q, p ∨ q, ¬p, p → q and p ↔ q transfer to the samplewise ∧, ∨, ¬, → and ↔. Fact p transfers as p does.

(c) Let 𝒮 be directed, let I be represented at j by α, and let P(x) be a proposition for x ∈ I and Q(s, b) one for b ∈ α(s). Suppose that, for every reindexing j ≤ k by r, every y with y(s) ∈ α(r(s)) and every x represented at k by y, P(x) transfers at k to s ↦ Q(r(s), y(s)). Then ∃x ∈ I P(x) transfers at j to s ↦ ∃b Q(s, b), and ∀x ∈ I P(x) transfers at j to s ↦ ∀b Q(s, b). Also "I is nonempty" transfers to s ↦ (α(s) ≠ ∅). There is also a rule for the universal quantifier over the proofs of a proposition p that transfers at j to q. Suppose that, for every proof h of p, every reindexing j ≤ k by r and every family y of proofs of the q(r(s)), B(h) transfers at k to s ↦ C(r(s), y(s)). Then ∀h B(h) transfers at j to s ↦ ∀y C(s, y), y over the proofs of q(s).

(d) If p transfers at j to q and q(s) holds for every s, then p holds.

(e) *The quotation ★*, for directed 𝒮. An element e ∈ (Option Γ)ˢ *models* a family γ of elements of Γ at j if e = g_j(s ↦ some(γ(s))); the value none marks malformed data. Extending a model of γ by an element x represented by y gives a model of s ↦ (γ(s), y(s)). Let F be a map from Γ to types or to propositions, and f a map with f(c) ∈ α(c). Read from a model of γ, the internal type is represented at j by s ↦ F(γ(s)), and the proposition transfers to s ↦ F(γ(s)). The element read lies in an internal type represented by s ↦ α(γ(s)), and is represented by s ↦ f(γ(s)). For a term t written with ordinary operations in variables standing for internal elements x_1, …, x_n (and proofs of propositions that transfer), ★(t) is what is read from the model of the data. It is the internal element represented, at any stage j at which the x_k are represented by y_k, by s ↦ t(y_1(s), …, y_n(s)). For a proposition, it is the proposition that transfers at j to s ↦ t(y_1(s), …, y_n(s)). ★[x := e](t) names an internal expression e as the variable x. A definition written as ★(t) is called *internal*.

API:

- Transfer is invariant under reindexing: if p transfers at j to q and j ≤ k by r, then p transfers at k to q ∘ r.
- Transfer of a proposition determines its truth: if p transfers at j to q and to q′, then q(s) ↔ q′(s) for base_j-most s.
- ★ commutes with the actions of maps of §2.4(b): under αˢ ≅ G(α), ★(f(x, y)) is the classwise image of f.

Route. (a) The set of samples where a constant proposition holds is everything or empty. Equality is §2.4(d). (b) An ultrafilter is closed under finite intersections and contains exactly one of a set and its complement. Read p → q as ¬p ∨ q. For ↔, p ↔ p′(s) and q ↔ q′(s) both hold for base_j-most s. (c) The step for ∃ is the step for ∃ in Łoś's theorem, with reindexing. If P(x), represent x at some reindexing (k, r) of j by y (§2.4(d)); then Q(r(s), y(s)) holds for base_k-most s, so ∃b Q(t, b) holds for base_j-most t (§2.4(a)). Conversely, reindex by §2.4(a) so that ∃b Q(s, b) holds at every r(s), choose witnesses y(s), and let x be the element y represents (§2.4(d)); then P(x). The quantifier ∀ is ¬∃¬ with (b), and nonemptiness is ∃ with Q true. For proofs: if p holds, reindex by §2.4(a) so that q holds at every r(s), apply the hypothesis to that family of proofs (two proofs of one proposition are equal), and return to base_j by §2.4(a). If p fails, q(s) fails for base_j-most s and both sides hold vacuously. (d) The set of all samples lies in base_j. (e) An extended model is the classwise binary map of §2.4(b) applied to the model and to payload(x). Reading applies a map to the model (§2.4(b), (d)). For the API: q holds for base_j-most samples exactly when q ∘ r holds for base_k-most samples, by §2.4(a). If p holds, q and q′ both hold for base_j-most samples, and if p fails, both fail there, so q ↔ q′ for base_j-most s.

The collection's Lean development proves (a)–(e) in its universe (OAI26lib, `NSA/Runtime.lean`: Transfer.Tr, Transfer.tr_const, Transfer.tr_eq, Transfer.tr_and, Transfer.tr_or, Transfer.tr_not, Transfer.tr_arrow, Transfer.tr_iff, Transfer.tr_fact, Transfer.tr_ex, Transfer.tr_all, Transfer.tr_nonempty, Transfer.tr_imp, Transfer.finish, Transfer.Prog.Models, Transfer.Prog.models_push, Transfer.Prog.rep_readType, Transfer.Prog.tr_readProp, Transfer.Prog.rep_read; `NSA/Sequences.lean`: the tactic transfer_rep, which applies these rules). Clauses (a)–(d) are Łoś's theorem along base_j (NonstandardExtensionsAndTransfer §1.1(a)), proved again in the bounded universe with the reindexing of NonstandardExtensionsAndTransfer §1.1(d) in the step for ∃. Here they are stated for propositions about internal types of every level, including quantification over proofs. With §2.4(e), a first-order statement in finitely many sorts, with parameters represented at j, holds in the bounded universe exactly when it holds for base_j-most samples. For the bounded ultrapower of a superstructure, Łoś's theorem is DGL, Theorem A.12 (p. 110).

*Needs:* §2.4.

**Checks.**

- *An empty internal type.* If I is empty, α(s) is empty for base_j-most s, and both sides of the rule for ∃ are false.
- *The rule for ∀ needs every reindexing.* Let V be an ultrafilter on ℕ that is not principal, W = ℕ × ℕ with U = V ⊗ V as in the second Check of 0.14, S = ℕ, and J = {1, 3}, with trim_1(a, b) = a and trim_3(a, b) = 2^a·3^b. Then 1 ≤ 3 by decoding, so 3 is the top stage. The element e of ℕˢ given by the class of (a, b) ↦ b is represented at stage 3 and not at stage 1. Let P(x) be x ≠ e on I = ℕˢ, represented at 1 by the constant family ℕ. Every x represented at 1 differs from e, so P(x) transfers at 1 to the constant True for those x. A rule asking only that would conclude ∀x P(x), which fails at x = e. The hypothesis of (c) fails here at the reindexing (3, decoding), where e is represented.

### Examples

- In the one-stage system of an ultrafilter U (§0.14(c)), G(α) is all of Mathlib's `Filter.Germ` of α along U. The transfer rules of 2.5 are then Łoś's theorem for germs, and internal types are germs of families of types.
- In the collection's stage system, std 3 < idx (§3.6(e)) transfers at a first stage to s ↦ 3 < idx(s), which holds for base_first-most s by §1.1(c).

### Dependencies

2.4 needs 0.14 and NonstandardExtensionsAndTransfer §1.1. 2.5 needs 2.4.

## Layer 3: The internal vocabulary

From here on 𝒮 is a directed stage system. Each claim of this layer is obtained by transfer (2.5) of the ordinary fact named in its route, and the bijections are built from the internal maps so obtained. The index idx and the horizon horizonN are particular to the collection's stage system 𝒞(σ). The bound H of testable types is a parameter, and the collection's bound is horizonN.

### 3.6 Internal maps, predicates, finiteness, the index

Let A and B be internal types. The order and the successor of ℕˢ and ℤˢ used in (c), (e) and (f) are the quotations ★(x < y), ★(x ≤ y) and ★(x + 1) of the ordinary ones (§2.5(e)); §3.7(a) names them again as part of the arithmetic of αˢ.

(a) *Internal maps.* A →ᵢ B = ★(A → B) is the internal type represented by s ↦ (α(s) → β(s)), and f ∈ A →ᵢ B acts by f(x) = ★(f x). Prove:

- internal maps that agree at every element are equal;
- identity, composites and constant maps are internal maps acting as expected;
- an external map A → B is *internal* if it is the action of some f ∈ A →ᵢ B;
- A ×ᵢ B = ★(A × B) has internal pairing and projections, and A × B ≅ A ×ᵢ B;
- for an internal map B from A to internal types of level v, the internal dependent maps ★(∀x, B(x)) act by evaluation and are equal if they agree everywhere;
- the internal dependent pairs ★(Σx, B(x)) have pairing and projections, and if the internal pairs of (i, x) and (i′, x′) are equal, then (i, x) = (i′, x′).

(b) *Predicates.* For p ∈ Propˢ, Truth(p) = ★(p). Then Truth(std P) ↔ P, and p = q exactly when Truth(p) ↔ Truth(q). An *internal predicate* on A is an element of A →ᵢ Propˢ, with x ∈ p when Truth(p(x)). Prove:

- internal predicates with the same members are equal;
- the internal subtype ★({x // p(x)}) has an injective internal inclusion into A with values in p, and is in bijection with {x ∈ A : x ∈ p};
- the internal conditional cond(p, x, y) = ★(if p then x else y) has (if P then x else y) = cond(std P, x, y) for an ordinary decidable P;
- internal transport along an equality of internal types is the identity after rewriting.

(c) *Finiteness.* A is *internally finite* if ★(A is finite) holds. Prove:

- the standard types of finite types, products ×ᵢ and map types →ᵢ of internally finite types, and internal subtypes of internally finite types are internally finite;
- the *internal cardinality* |A|ₕ = ★(Nat.card A) ∈ ℕˢ is defined for every A (Mathlib `Nat.card`, 0 on infinite types);
- for n ∈ ℕˢ, [n] = ★(Fin n) is internally finite with |[n]|ₕ = n;
- the value map [n] → ℕˢ, the quotation of the value of an element of Fin n, is injective with image {k ∈ ℕˢ : k < n}, so through it [n] is the set of the k < n in ℕˢ.

(d) *The dynamic type.* Dyn is the standard internal type of D_u. For x ∈ A, box(x) = ★((A, x)) ∈ Dyn. Prove that box is injective on A and that type(box(x)) = A for the internal type map type = ★(first projection).

(e) *The index, in the collection's universe.* In 𝒞(σ), idx ∈ ℕˢ is represented at a first stage by s ↦ idx(s). Prove that for P ⊆ ℕ, ★(P(idx)) holds exactly when P(idx(w)) for most worlds, and that std(n) < idx for every n ∈ ℕ. In every stage system, αˢ is nonempty for nonempty α.

(f) *Discreteness.* In ℕˢ and in ℤˢ, x < y exactly when x + 1 ≤ y. An element of ℕˢ that is ≤ std(n) is std(m) for some m ∈ ℕ, with m ≤ n by §4.13(d).

API:

- The internal maps of (a) form a category with identity and composites, and the action A →ᵢ B → (A → B) is injective.
- Membership in an internal predicate is extensional and is the transfer of membership in the representatives: x ∈ p transfers at j to s ↦ p′(s)(x′(s)).
- |·|ₕ is monotone along internal injections between internally finite types and multiplicative on ×ᵢ, by transfer of `Nat.card_le_card_of_injective` and `Nat.card_prod`.

Route. Each claim is transfer of the ordinary fact: function extensionality, the projections of a pair, Subtype.ext, finiteness of products, function types and subtypes, and `Nat.card_fin`. The three facts on Fin n behind the value map are that an element is determined by its value, that the value is below n, and that every k < n is a value. Box uses injectivity of t ↦ (T, t) for a fixed T. (e) ★(P(idx)) transfers at a first stage to P(idx(s)), and base_first-most samples are the trims of most worlds. For std(n) < idx take P = {k : n < k} and §1.1(c) with f constant n + 1. Nonemptiness of αˢ is transfer of the nonemptiness of α, or std of an element. (f) Transfer of the facts on ℕ and ℤ. The second claim is by induction on n, each step by transfer of k ≤ 0 → k = 0 and of k < n + 1 → k ≤ n.

The collection's Lean development proves (a)–(f) in its universe (OAI26lib, `NSA/Internal.lean`: Arr, ieval, arr_ext, iid, icomp, iconst, ProdObj, ipair, ifst, isnd, prodEquiv, Truth, truth_std, truth_ext, IPred, ipred_ext, IsHFinite, hcard, ISub, ival, ival_mem, ival_inj, isub, subEquiv, HFin, hval, hcard_hFin, DArr, deval, darr_ext, icond, ite_internal, itransport_eq; `NSA/Legal.lean`: ISigma, ISigma.mk_inj; `NSA/InternalLaw.lean`: Dyn, ibox, ibox_inj; `NSA/Sections.lean`: Dyn.type, Dyn.type_ibox; `NSA/Sequences.lean`: idx, atIndex_idx; `NSA/Cast.lean`). The exception is the last bullet of (c), the injectivity and image of the value map of [n], which is this roadmap's. The collection's `NSA/Saturation.lean` transfers only the existence of an element of [horizonN] with value std(n) (its private lemma idx_std).

Clauses (a)–(c) are the counterparts in the bounded universe, proved here by transfer, of the internal maps and hyperfinite sets of NonstandardExtensionsAndTransfer §§2.3(a), 3.5(a) and 3.5(b), and of DGL, Definition 2.44 (p. 15). Internal types here are classes of families of types, not internal subsets of one sort. Clause (e) says that w ↦ idx(w) tends to infinity along the world ultrafilter, which is therefore countably incomplete in the sense of the Conventions of NonstandardExtensionsAndTransfer. Each base_j is countably incomplete as well, as every trim keeps idx. The second claim of (f), with the bound of §4.13(d), is the counterpart of the last claim of NonstandardExtensionsAndTransfer §1.2(d), proved here by induction and transfer. For the full structure of a standard universe (NonstandardExtensionsAndTransfer §1.2), §2.4(e) makes the bounded universe a nonstandard extension in the sense of NonstandardExtensionsAndTransfer §1.14(d), and there the same claim is the one of NonstandardExtensionsAndTransfer §1.14(a) on elements of *ℕ below e(n).

*Needs:* §§2.4 and 2.5; for (e) §§1.1 and 1.3; Mathlib `Nat.card`, `Nat.card_fin`, `Nat.card_prod`, `Nat.card_le_card_of_injective`, `Finite`.

**Checks.**

- *Degenerate finiteness.* [0] is empty, and |A|ₕ = 0 for A empty.
- *Internal cardinality is not cardinality.* In 𝒞(σ), [idx] is internally finite with |[idx]|ₕ = idx, which exceeds every std(n) by (e), so [idx] is an infinite set whose internal cardinality is no standard natural.
- *The value map, standard case.* For n = std 3, [std 3] is the standard internal type of Fin 3, and the value map sends its three standard elements to std 0, std 1 and std 2, the k < std 3 of (f).

### 3.7 Hyper arithmetic and internal arrays

(a) For a type α with the operation or relation named, αˢ carries it by ★. Here 0 = std 0 and 1 = std 1, and the casts of naturals, integers and rationals are std of the ordinary casts. Further x + y = ★(x + y), and likewise for −, ·, /, mod, negation, inverse, ≤, <, min, max, multiples and powers with ordinary exponents, the absolute value and divisibility; x^y = ★(x^y) for y ∈ βˢ. Prove that each of the following Mathlib classes passes from α to αˢ:

- the additive and multiplicative monoid and group classes AddMonoid, AddCommMonoid, AddGroup, AddCommGroup, Monoid, CommMonoid, AddMonoidWithOne, AddGroupWithOne, DivInvMonoid, Group and CommGroup;
- the ring classes MonoidWithZero, CommMonoidWithZero, Semiring, CommSemiring, Ring, CommRing, Nontrivial, DivisionRing, Field and NoZeroDivisors, and (with AddMonoidWithOne) CharZero;
- the order classes Preorder, PartialOrder, LinearOrder (decidability by choice), IsOrderedAddMonoid, IsOrderedCancelAddMonoid, ZeroLEOneClass, IsStrictOrderedRing, ExistsAddOfLE, CanonicallyOrderedAdd and OrderedSub.

Prove that std is injective, preserves and reflects ≤ and <, and commutes with 0, 1, the casts, +, −, ·, /, negation, inverse, powers and |·|; for a semiring α it is a ring homomorphism. In particular ℝˢ is a linearly ordered field.

(b) *Internal casts.* The internal casts ℕˢ → αˢ, ℤˢ → αˢ and ℚˢ → αˢ are ★ of the casts. Prove that they agree with the ordinary casts on standard values. They are ring homomorphisms when α is a semiring, a ring and a field of characteristic 0 respectively. They respect powers with exponents in ℕˢ, and the cast from ℚˢ respects division. They commute with one another: casting ℕˢ → ℤˢ → ℚˢ → αˢ in steps or at once gives the same element. They are injective in characteristic 0, and strictly monotone when α is a linearly ordered strict ordered ring (for ℚˢ, such a field).

(c) *Analytic functions.* ℝˢ carries ★ of the square root, of ⌊·⌋ and ⌈·⌉ with values in ℤˢ and in ℕˢ, of exp and of log. ℂˢ carries the cast from ℝˢ, an injective ring homomorphism commuting with the casts and operations and making ℂˢ an ℝˢ-algebra, and ★ of the real and imaginary parts, of i, of conjugation, of exp and of log. For a normed α, αˢ carries ★ of the norm.

(d) *Index data and internal vectors.* *Index data* on an internal type I are a pair of an element of the internal type ★(Fintype I) and an element of ★(DecidableEq I). Prove:

- any two index data on I are equal;
- index data exist on [n], on the standard types of finite types with decidable equality, on products, and by choice on every internally finite I, and they make I internally finite;
- ★ᵢ[I](t) is ★(t) with the index data of I supplied;
- for a type R, the internal vectors I →ᵢ Rˢ carry pointwise 0, 1, +, −, negation, ·, multiples and powers;
- they carry the classes AddCommMonoid, AddCommGroup, Semiring, Ring, CommSemiring and CommRing as R does, and that of a module over Aˢ when R is a module over a semiring A;
- evaluation at i ∈ I commutes with 0, 1, +, −, negation and ·, and (a·x)(i) = a·x(i) for a ∈ Rˢ, R a semiring.

API:

- *Compatibility with Mathlib's germs.* Under αˢ ≅ G(α) ⊆ Germ U α (2.4), each operation of (a) is the restriction of Mathlib's operation on `Filter.Germ`, so αˢ is a subring of the germ ring for a ring α, and an ordered subfield of `Filter.Germ` along U with `Filter.Germ.instField`, `Filter.Germ.instLinearOrder` and `Filter.Germ.instIsStrictOrderedRing` for α = ℝ.
- The cast ℝˢ → ℂˢ is the restriction of Tau Ceti's `RingHom.mapGerm` of the cast ℝ → ℂ.

Route. Each law is transfer of the same law in α, or in Pi types and Fintype, for instance add_assoc, left_distrib, le_total, mul_inv_cancel for division rings, Nat.cast_pow, Int.cast_lt, Rat.cast_lt, and the uniqueness of Fintype and DecidableEq structures. The operations of (a) are the classwise operations: under αˢ ≅ G(α), ★(f(x, y)) is `Filter.Germ.map₂` f of the classes (§2.5, API), which gives the compatibility with Mathlib's germs.

The collection's Lean development proves (a)–(d) in its universe (OAI26lib, `NSA/Algebra.lean`, `NSA/Cast.lean`, `NSA/Real.lean`, `NSA/Analytic.lean`, `Grid/Index.lean`, `Grid/Array.lean`, `NSA/LegalRules.lean`: LegalRules.map_eq, LegalRules.map₂_eq). By §2.4(e), ℝˢ is the ordered subfield of the classes of bounded support in Mathlib's germs of ℝ along U, and an elementary substructure of it. NonstandardExtensionsAndTransfer §1.2(e) states the ordered field for the whole of that germ type.

*Needs:* §§2.4, 2.5 and 3.6; Mathlib `Filter.Germ`, `Filter.Germ.map₂`, `Filter.Germ.instField`, `Filter.Germ.instLinearOrder`, `Filter.Germ.instIsStrictOrderedRing`, `Real.exp`, `Real.log`, `Real.sqrt`, `Int.floor`, `Int.ceil`, `Nat.floor`, `Nat.ceil`; Tau Ceti `RingHom.mapGerm`.

**Checks.**

- *Powers and division by zero.* For an ordinary n, ★(x^n) and the power with exponent std(n) agree by transfer, and x/0 = 0 in αˢ, as in a Mathlib field.
- *ℝˢ is not archimedean in the collection's universe.* The cast of idx to ℝˢ exceeds std(n) for every n ∈ ℕ (§3.6(e) and the monotone cast of (b)). For the one-stage system of a principal ultrafilter, ℝˢ = ℝ.

### 3.8 The horizon and testable index types

(a) *The horizon, in the collection's universe.* horizonN = ★(max(idx, horizonCount(idx))) ∈ ℕˢ, represented at a first stage by s ↦ max(idx(s), horizonCount(idx(s))).

(b) *Testable types.* Fix a *bound* H ∈ ℕˢ; in the collection's universe H = horizonN. An internal type A is *testable* if it is internally finite and |A|ₕ ≤ H^n for some n ∈ ℕ (internal power, ordinary exponent). A *probe* is a testable internal type of level 3; this one fixed level makes probes form a type. The bound H is a *horizon* if std(n) < H for every n ∈ ℕ. Prove that the standard one-point types of levels 0 and 3 are testable, with exponent 0. The second is the probe *solo*.

(c) Prove that testable types are closed under:

- ×ᵢ, with exponents adding;
- internal subtypes, with the same exponent;
- internal dependent pairs over a testable index with testable fibres, with exponent that of the index plus that of a fibre of largest internal cardinality (0 for an empty index).

(d) Prove that every testable A is an internal retract of a probe: some probe I and internal maps r : I →ᵢ A and s : A →ᵢ I have r(s(a)) = a for all a ∈ A.

API:

- Testability is invariant under internal bijections, and monotone along internal injections into a testable type (transfer of `Nat.card_le_card_of_injective`).
- [H] is testable with exponent 1, and [H^n] with exponent n.

Route. (b) The one-point type has internal cardinality 1 = H^0. (c) For products, transfer of `Nat.card_prod` with pow_add and monotonicity of products. For subtypes, transfer of `Nat.card_le_card_of_injective` for the inclusion of a subtype. For pairs, internally finite by transfer of the finiteness of a sum of finite types over a finite type, over a nonempty index: transfer of `Finite.exists_max` for i ↦ |A_i|ₕ, then `Nat.card_sigma` and `Finset.sum_le_sum`, give |Σ|ₕ ≤ |I|ₕ·|A_(i₀)|ₕ ≤ H^m·H^n. (d) By transfer, a finite type is in bijection with the lift to level 3 of Fin of its cardinality. The internal version I of that type has |I|ₕ = |A|ₕ.

The collection's Lean development proves (a)–(d) in its universe, with H = horizonN (OAI26lib, `NSA/Horizon.lean`: horizonN, underN, Testable, Probe; `NSA/Solo.lean`: Solo, Probe.solo; `NSA/Legal.lean`: testable_prod, testable_sigma; `NSA/InternalLaw.lean`: Testable.exists_retract). The manuscript's Definition 7.10 (OAI26TSF, p. 132) allows internally finite index sets I with log(1 + |I|) in a given additive initial segment of the internal reals containing log G, G the scale. The collection's Lean fixes one bound and asks log |A|ₕ ≤ n·log H for a standard n.

*Needs:* §§2.5, 3.6 and 3.7; for (a) §1.3; Mathlib `Nat.card_prod`, `Nat.card_sigma`, `Nat.card_le_card_of_injective`, `Finite.exists_max`, `Finset.sum_le_sum`.

**Checks.**

- *Internally finite but not testable.* If H is a horizon, [H^H] is internally finite, and it is not testable: for each n ∈ ℕ, H ≥ std(n + 1) and H ≥ 2 give H^H ≥ H^(n+1) > H^n.
- *A small bound.* For H = std 1 the testable types are the internally finite types with at most one element, since 1^n = 1, and the probes are the internal types of level 3 with at most one element.

### Examples

- In the collection's universe, [horizonN] and [idx] are probes, after lifting to level 3, with exponent 1, as idx ≤ horizonN. The internal map type [horizonN] →ᵢ [horizonN] has internal cardinality horizonN^horizonN and is not testable, by the first Check of 3.8. The map type [idx] →ᵢ [idx], of internal cardinality idx^idx, is testable: idx^idx ≤ horizonCount(idx) ≤ horizonN for idx ≥ 2 by transfer, horizonCount(n) exceeding n^n for every n ≥ 2.

### Dependencies

3.6 needs 2.4 and 2.5, and for (e) 1.1 and 1.3. 3.7 needs 2.4, 2.5 and 3.6. 3.8 needs 2.5, 3.6 and 3.7, and for (a) 1.3.

## Layer 4: Legality and saturation

Throughout this layer 𝒮 is a directed stage system and H ∈ ℕˢ a bound (3.8), on which probes depend. This layer builds spaces with their plots, laws, legal elements and the calculus of legality. It identifies legality with internality on testable types and proves the closure rules, packing, sections and selection. It ends with countable saturation and overspill, and with the instances of the collection's universe and of the full ultrapower.

### 4.9 Spaces, laws, plots, legal elements

(a) A *space* S is a type |S| with, for every probe I, a class of families x : I → |S|, called *plots*. The families are arbitrary maps on the elements of I. They are subject to three axioms:

- every family on an empty probe is a plot;
- x ∘ r is a plot for every plot x on I and every internal map r : J →ᵢ I between probes;
- for plots x and y on I and an internal predicate p on I, every z with z = x on p and z = y off p is a plot.

Prove *locality*: x is a plot if x ∘ r is one for every internal r : I →ᵢ I with values in p, and for every internal r with values outside p.

(b) A *law* of a type α in S is a map code : α → |S|. Let I be a probe and x a family of elements x(i) ∈ α(i), with each α(i) having a law in one S. The family is a plot if i ↦ code(x(i)) is one. An element x ∈ α is *legal* if, for every probe, the constant family x is a plot, and α is *all-legal* if all its elements are legal. Prove that plots are stable under internal reindexing, that their members are legal, and that locality holds for them.

(c) *Constructions.* Define the following, and prove that each satisfies the three axioms or carries the stated law:

- the *trivial space* on a type, in which every family is a plot;
- every proposition, as the type of its proofs, has the law into the trivial space on one point, so proofs are legal and families of proofs are plots;
- the law pulled back along f : α → β is code ∘ f;
- a subtype has the law of its ambient type, and is all-legal if that is; the legal elements of α form an all-legal subtype;
- the product S × T, with plots componentwise, carries the laws of α × β and of dependent pairs, given by the codes of the components, and these are all-legal with the components;
- the *relation space* S ⇒ T has as carrier the relations between |S| and |T|. A family f over I is a plot if, for every probe J, internal r : J →ᵢ I, plot x over J and family y over J with f(r(j))(x(j))(y(j)) for all j, the family y is a plot;
- a function type ∀x ∈ α, β(x), with α having a law in S and each β(x) a law in T, has the law in S ⇒ T sending f to the relation {(code x, code f(x))};
- the *witness space* of S has as carrier the predicates on |S|, and c is a plot if some plot w has c(i)(w(i)) for all i. For relations R ⊆ α × β, with α having a law in S, the *presented law* of β in it sends b to {code a : R(a, b)}.

(d) *Calculus.* Prove:

- a family (f_i) of functions over I is a plot if, for every probe J, internal r : J →ᵢ I and plot x of arguments over J, (f_(r(j))(x(j)))_j is a plot;
- a plot of functions applied to a plot of arguments is a plot;
- so a function carrying plots to plots is legal, and a legal function sends legal elements to legal elements and plots to plots;
- under presented laws, b is a plot exactly when some plot a has R(a(i), b(i)) for every i, and if a is legal and R(a, b), then b is legal.

Route. Locality: if p holds everywhere or nowhere, take r = id. Otherwise choose j in p and j′ off p, and the internal maps i ↦ (i if i ∈ p, else j) and i ↦ (j′ if i ∈ p, else i), which exist by transfer. Then x is the patch of the two plots. Members: reindex along the constant internal map at i. The constructions check the three axioms componentwise. For S ⇒ T, the empty case uses that no internal map goes from a nonempty probe to an empty one, reindexing composes internal maps, and patching is locality in T along the pulled-back predicate p ∘ r. The calculus takes r = id and chooses preimages witnessing the relations.

The collection's Lean development proves (a)–(d) in its universe (OAI26lib, `NSA/Law.lean`: Space, Space.locality, Law, Plot, Legal, AllLegal, Plot.reindex, Plot.legal, plot_locality, trivialSpace, Law.trivial, Law.pull, Space.prod, Space.hom, Space.witness, Law.present, plot_fun, Plot.app, legal_fun, Legal.app, Legal.map, plot_present, legal_present). The manuscript's Definition 7.10(ii) (OAI26TSF, p. 132) asks legal families of a category to be preserved by internal reindexing and by patching along an internal bipartition, and all families on a singleton to be legal. The axioms of (a) are of that kind for any carrier, with probes as index types and the empty probe in place of the singleton, and legality of an element is defined by its constant families.

*Needs:* §§2.5, 3.6 and 3.8.

**Checks.**

- *Legality is a condition on nonempty probes only.* On the empty probe every family is a plot, so a constant family there tests nothing. On the trivial space every element is legal.
- *Plots are not the internal families in general.* Let H be a horizon, as in 𝒞(σ). On the trivial space on ℕˢ every family over a probe is a plot, including a family that is not internal: over [H], lifted to a probe, the family that is std 1 at the elements of standard value and std 0 elsewhere. Were it internal, the elements at which it is std 1 would form an internal predicate, nonempty as it holds at the element of value std 0, with an element of largest value (transfer of `Finite.exists_max`), a standard std(m), while the element of value std(m + 1) < H lies in it too. The horizon is needed: in the one-stage system of a principal ultrafilter every internal type is a type, and every family over a probe is internal. So the identification of plots with internal families (§4.10(b)) is a property of the internal space and not of every space.

### 4.10 Legality on internal types

(a) Composites and constants of internal maps are internal. The *internal space* of an internal type A has carrier A, and its plots are the internal families. Every internal type A has the law box in the internal space of Dyn and is all-legal. Prop has the law std in the internal space of Propˢ and is all-legal.

(b) Prove that a family x : I → A over a probe is a plot exactly when it is internal, that internal maps are legal, and that a family over a probe is a plot exactly when it is legal as a function on the probe.

(c) Let A be testable. Prove three facts. A legal f : A → B is internal. A legal predicate p on A is internal: p(a) ↔ a ∈ q for an internal predicate q. A legal dependent map x with x(a) ∈ B(a), where B is an internal map from A to internal types, is an internal dependent map. On any A, prove that internal predicates are legal, and that std on propositions and Truth are legal.

Route. (a) An internal map out of an empty internal type exists by transfer. Patching is transfer of a definition by cases. (b) If box ∘ x is the internal family g, each g(i) is box(a) for some a ∈ A. By transfer and choice some internal f has box(f(i)) = g(i), and box is injective (§3.6(d)). Conversely box ∘ x is x followed by ★(a ↦ (A, a)). An internal f carries plots, which are the internal families, to plots by (a), so it is legal (§4.9(d)). A plot x over I is legal, as x ∘ r is a plot for every plot r into I (r is internal; §4.9(b)), and a legal x is the plot x ∘ id (§4.9(d)). (c) With §3.8(d), f = (f ∘ r) ∘ s, and f ∘ r is a plot on the probe I, hence internal by (b). Predicates go through a ↦ std(p(a)), and dependent maps through box, (b), transfer and choice. For an internal predicate p, a ↦ std(p(a)) is an internal map (§3.6(b)), so p carries plots to plots by (a), (b) and the law of Prop. std is legal by that law and (b), and Truth is legal because std(Truth(p)) = p (§3.6(b)).

The collection's Lean development proves (a)–(c) in its universe (OAI26lib, `NSA/InternalLaw.lean`: IsInternal.comp, isInternal_const, internalSpace, Dyn, ibox, plot_internal, Plot.internal, plot_arr, plot_id, IsInternal.legal, plot_iff_legal, Legal.internal, IsPredicate, predicate_iff, plot_prop, legal_std_prop, legal_truth, Legal.predicate, IsPredicate.legal, Legal.dinternal; `NSA/Law.lean`: IsInternal). On a testable type the legal families of elements of internal types are the internal maps, the counterparts in the bounded universe of the internal maps of NonstandardExtensionsAndTransfer §2.3(a).

*Needs:* §§2.5, 3.6, 3.8 and 4.9.

**Checks.**

- *An empty testable type.* For A empty, every map A → B is internal, being the internal map out of an empty internal type, and (c) holds trivially.
- *The law of propositions.* Under the law std of Prop, a family of propositions over a probe is a plot exactly when i ↦ std(p(i)) is internal, that is, when p is an internal predicate (by (b)). So the plots of Prop are the internal predicates, and not the families of propositions in general.

### 4.11 Closure rules of legality

Families are over a probe; for a function, "legal" is the case of constant families.

(a) *The quotation preserves plots.* Prove:

- extending a plot of models (§2.5(e)) by a plot of data gives a plot;
- the internal types, propositions and elements read from a plot of models are plots;
- evaluation (A, B, f, x) ↦ f(x) of internal maps is legal, as is the action of one internal map;
- ordinary maps applied classwise (§2.4(b)) to plots in αˢ and βˢ give plots.

So a family given by ★ from plots is a plot.

(b) *Logic.* Prove:

- internal equality (A, x, y) ↦ (x = y) and nonemptiness of internal types are legal;
- every proposition-valued function of one or two propositions is legal (∧, ∨, ¬, ↔, Fact, equality of propositions), and so is any function on propositions whose values at True and False are legal;
- universal quantification over the proofs of a proposition is legal;
- std on propositions and Truth are legal (§4.10(c));
- a definition by cases on a decidable condition, plain or dependent, whose condition and branches are plots, is a plot.

(c) *Data.* Prove that pairing, projections, dependent pairs and their projections, subtype formation and values preserve plots. The absolute value on αˢ is legal, and so are the maps of index data of §3.7(d).

Route. (a) Plots into internal types are internal families (§4.10(b)). A classwise map f applied to an internal family x is the internal family ★(i ↦ f(x(i))), by transfer. The class of box(x) is payload(x) (§§2.4(d), 2.5(e), 3.6(d)). So the extended model is a classwise map of the model and of the box of the datum, and the internal type read is a classwise map of the model. The proposition read is Truth of one (Truth is legal, §4.10(c)), and the box of the element read is one (§§2.4(b), 2.5(e)). Evaluation is given by ★, and the action of one internal map is legal by §4.10(b). (b) Equality and nonemptiness are ★ of the ordinary ones, and (a) applies. f(p) = (if p then f(True) else f(False)) with the case rule. ∀ over the proofs of p is a dependent case distinction on p. In the case rule, the condition is an internal predicate (§4.10(b)), along which the patching axiom applies. The dependent case uses locality (§4.9(a)): after a reindexing with values in the condition, or outside it, the branch is applied to a family of proofs, which is a plot (§4.9(c), (d)). (c) The definitions of the product and pair spaces and of subtype laws. |x| = max(x, −x), both operations given by ★ (§3.7(a)), and (a) applies. Index data have the law pulled back from the pair of their two components (§4.9(c)).

The collection's Lean development proves (a)–(c) in its universe (OAI26lib, `NSA/LegalRules.lean`: germEquiv_ibox, LegalRules.plot_map, LegalRules.plot_map₂, plot_push, plot_assumeProof, plot_readType, plot_readProp, plot_read, legal_ieval, plot_ite, plot_dite, plot_pair, plot_fst, plot_snd, plot_sigma_mk, plot_sigma_fst, plot_sigma_snd, plot_subtype_mk, plot_val, legal_prop_cases, legal_truth_unary, legal_truth_binary, legal_and, legal_or, legal_not, legal_iff, legal_fact, legal_prop_eq, legal_forall_proof, legal_internal_eq, legal_internal_nonempty; `NSA/Algebra.lean`; `Grid/Index.lean`). The manuscript's Definition 7.8 (OAI26TSF, p. 132) and the second paragraph after it list closure properties of legal families of residues, which belong to the second part of the family.

*Needs:* §§2.4, 2.5, 3.6, 3.7, 4.9 and 4.10.

**Checks.**

- *A case split on a non-internal condition is not covered.* The case rule asks the condition to be a plot, that is, an internal predicate. The family over [idx], lifted to a probe in the collection's universe, that is std 1 at the elements of standard value and std 0 elsewhere is not internal, by the first Check of §4.13. So the rule does not apply to it.

### 4.12 Packing, quantifiers over testable types, sections, selection

Families are over a probe.

(a) *Packing.* Every map f : A → B between internal types has a packed internal map pack(f). It is a chosen internal map whose action is f if f is internal, and some internal map otherwise; one exists, a constant map or the map out of an empty type. Prove:

- pack(f)(a) = f(a) if f is internal, in particular if A is testable and f is legal;
- for a legal predicate p on a testable A, a ∈ pack(std ∘ p) exactly when p(a);
- if A and B are represented at j by α and β and f acts samplewise through g, then f is internal and pack(f) is represented at j by g. Here "acts samplewise" means that for every reindexing j ≤ k by r and every x represented at k by y, f(x) is represented at k by s ↦ g(r(s))(y(s));
- if some internal map agrees with f on an internal predicate p, a variant pack_p(f) agrees with f on p, and under the samplewise hypothesis pack_p(f) is represented at j by g, for every p;
- the pack of the action of an internal map is that map.

(b) *Quantifiers and packing of plots.* For a plot (A_i) of testable internal types and a plot (p_i) of predicates on them, (∀x ∈ A_i p_i(x))_i and (∃x ∈ A_i p_i(x))_i are plots. For a plot (B_i) of internal types and a plot of functions f_i : A_i → B_i, (pack(f_i))_i is a plot, and so is (pack(std ∘ p_i))_i.

(c) *Sections.* For a testable internal type I and a map A from I to internal types, the internal sections of A are the internal dependent maps of pack(A). For legal A, a section y evaluates to (y(i))_(i∈I), with y(i) ∈ A(i). Prove:

- if x with x(i) ∈ A(i) is legal, then A is legal and x is the evaluation of an internal section;
- sections with equal evaluations are equal;
- evaluation and packing of sections are legal.

(d) *Presented families.* Let R_i ⊆ α(i) × β(i) for i in an internal type I, with the α(i) having laws in S and the β(i) the presented laws. Prove that b is legal if some legal a has R_i(a(i), b(i)) for all i, and that the converse holds if I is testable.

(e) *Selection.* Let I be testable, J(i) testable internal types forming a legal family, α(i, j) types with laws in one space and P(i, j, ·) properties of their elements. Suppose that, for every testable K (of the larger of the levels of I and of the J(i)) and all legal k ↦ i(k) ∈ I and k ↦ j(k) ∈ J(i(k)), some legal z has P(i(k), j(k), z(k)) for all k. Prove that some legal t has P(i, j, t(i, j)) for all i, j.

Route. (a) Choice and §4.10(c). For the stage form, A →ᵢ B is represented at j by s ↦ (α(s) → β(s)) (§3.6(a)), and g represents some e (§2.4(d)). For each x, represented at some k by y, f(x) and e(x) are represented by the same family (§2.5(e)), so f = e. The pack of the action of an internal map agrees with it everywhere, so equals it (§3.6(a)).

(b) The route is an outline naming the steps of the collection's proof in order.

- *Packing.* As (A_i) is a plot, A_i = A(i) for an internal map A from I to internal types (§4.10(b)). The map (i, x) ↦ box(f_i(x)) is legal on the internal dependent pairs of A (§§4.9(b), 4.9(d), 4.10(b), 4.11(a)). These pairs are testable (§3.8(c)), so the map is the action of an internal g (§4.10(c)). For each i, ★ gives from g, i and B_i an internal u_i : A_i →ᵢ B_i with g(i, x) = box(u_i(x)) for all x, by a transferred choice of preimages under box. Then f_i = u_i by injectivity of box (§3.6(d)), so pack(f_i) = u_i by (a). The family (u_i)_i is given by ★ from g and the plots i ↦ i and (B_i), hence is a plot (§4.11(a)).
- *Predicates.* (std ∘ p_i)_i is a plot of functions, std being legal (§4.10(c)). ∀x ∈ A_i p_i(x) is the proposition ★(∀x, q_i(x)) for q_i = pack(std ∘ p_i), by (a), each p_i being legal (§4.9(b)) on the testable A_i. Then §4.11(a) applies, (q_i)_i being a plot by the packing step. Finally ∃ = ¬∀¬, with §4.11(b).

The detailed proof is the collection's (OAI26lib, `NSA/Legal.lean`: plot_ipack, plot_ppred, iAll, plot_internal_forall, plot_internal_exists).

(c) The family of the boxes of x(i) is legal (§§4.9(d), 4.10(b)), hence internal (§4.10(c)), and A = type ∘ box ∘ x is legal (§4.11(a)). Unpack the internal family along type (§3.6(d)) and transport along pack(A)(i) = A(i). Equal evaluations give equal sections by §3.6(a), (b). Evaluation and packing of sections are built from ★, pack and transport, so they are legal by §4.11(a) and by (b). (d) For the first claim, take a plot r into I over a probe; then a ∘ r is a plot, and so is b ∘ r, hence b is legal (§4.9(d)). For the converse, reindex along the retract of §3.8(d) and transport along r ∘ s = id. (e) J is the action of an internal map (§4.10(c)). Apply the hypothesis to its internal dependent pairs, which are testable (§3.8(c)), with the two projections, which are legal (§4.11(a)). Read the selected z at the pair of (i, j), whose projections are i and j (§3.6(a)). Then t(i, j) = z(pair of (i, j)) is legal by §§4.9(d) and 4.11(a).

The collection's Lean development proves (a)–(e) in its universe (OAI26lib, `NSA/Legal.lean`: ipack, ipack_apply_of_internal, ipack_apply, unboxMap, unboxMap_spec, ppred, mem_ppred; `NSA/Opack.lean`: opack, opack_apply, plot_opack, opack_rep, opackOn, opackOn_spec, opackOn_rep, opack_arr; `NSA/Sections.lean`: ISections, evalSec, Legal.boxed, Dyn.unpack, Dyn.unpack_apply, packSec, eval_pack_sec, evalSec_ext, Legal.sections, legal_evalSec, legal_packSec; `NSA/Present.lean`: legal_family_present, legal_family_present_iff; `NSA/Select.lean`: select2).

*Needs:* §§2.4, 2.5, 3.6, 3.8, 4.9, 4.10 and 4.11.

**Checks.**

- *Packing of a non-internal map.* For the non-internal predicate "k is standard" on [idx] in the collection's universe (§4.13, first Check), pack(std ∘ p) is some internal predicate, and it differs from p at some element. Only for internal, or legal on testable, maps does the first bullet of (a) apply.
- *Selection over an empty index.* For I empty, t is the empty family and is legal (§4.9(a)), and the conclusion holds with no hypothesis used.

### 4.13 Countable saturation, overspill, extension of sequences

(a) *Extension of sequences.* Let 𝒮 be countably directed. Prove that every sequence (x_n) of elements of an internal type I is the restriction of an internal map f : ℕˢ →ᵢ I, that is, f(std n) = x_n for all n.

(b) For every bound H, [H] is testable with exponent 1. In the collection's universe, std(n) ≤ idx and std(n) < horizonN for every n ∈ ℕ, so horizonN is a horizon.

(c) *Overspill.* Let H be a horizon. Prove that if a legal predicate p on ℕˢ holds at std(n) for every n, it holds at some k with std(n) ≤ k for all n.

(d) If k ∈ ℕˢ and k ≤ std(n), then k = std(m) for some m ≤ n.

(e) *Countable saturation.* Let 𝒮 be countably directed and H a horizon. Let P_0, P_1, … be internal predicates on an internal type I such that, for every n, some x satisfies P_0, …, P_n. Prove that some x satisfies all P_m. Prove the same for legal predicates P_m on any internal type I.

Route. (a) For I = αˢ: the classes of the x_n are at stages with a common upper bound j, by countable directedness. With representatives a_n at j, s ↦ (n ↦ a_n(s)) represents some f in ℕˢ →ᵢ αˢ, which is represented at j by s ↦ (ℕ → α) (§3.6(a)). Then f(std n) is represented by a_n (§2.5(e)), so equals x_n (§2.4(d)). For any I, nonempty as x_0 ∈ I, extend n ↦ box(x_n) into Dyn. By transfer, take an internal f with f(n) = a whenever the extension takes the value box(a) at n. (b) |[H]|ₕ = H (§3.6(c)). In the collection's universe, §3.6(e) gives std(n) ≤ idx, and horizonN ≥ idx. (c) The predicate i ↦ p(value of i) on the testable [H] is legal (§§4.9(d), 4.11(a)), hence an internal predicate P (§4.10(c)). P contains an element of value std(n) for every n, by std(n) < H and §3.6(c). Being nonempty, it has an element of largest value (transfer of `Finite.exists_max`), which is ≥ std(n) for every n. (d) §3.6(f) gives m, and m ≤ n because std reflects ≤ (§3.7(a)). (e) Extend (P_n) to an internal sequence (p_k) by (a). Then q(k) = ★(∃x ∀m ≤ k, p_m(x)) is legal (§4.11(a)) and holds at every std(n), by the hypothesis and (d). Overspill gives k ≥ every std(n) and x in every p_m with m ≤ k, so in every P_m. For legal predicates, choose witnesses a_n of the n-th condition, extend them to an internal f by (a), and consider the predicates i ↦ P_m(f(value of i)) on [H]. These are legal by §§4.9(d) and 4.11(a), so membership in their packs is the predicate (§4.12(a)). Apply the first claim to the packs. The i of value std(n) (§3.6(c)) satisfies the first n + 1 of them, as f(std n) = a_n. A common i gives x = f(value of i).

The collection's Lean development proves (a)–(e) in its universe, with H = horizonN (OAI26lib, `NSA/Saturation.lean`: extend_fixed, extend_seq, idx_large, horizonN_gt, the testable instance of HFin horizonN, overspill, initial_std, saturation_ipred, saturation). Clauses (a), (c) and (e) are the counterparts, proved again in the bounded universe, of countable comprehension (NonstandardExtensionsAndTransfer §4.9(b); DGL, Exercise 2.72, p. 20), overspill (NonstandardExtensionsAndTransfer §3.4(a); DGL, Proposition 2.66, p. 19) and countable saturation (NonstandardExtensionsAndTransfer §4.7(a); DGL, Definition 2.71, p. 20, and Theorem 2.78, p. 21). §2.4(e) does not carry them over from those sections for the full ultrapower: an elementary substructure inherits statements with finitely many parameters, and countable saturation of the full ultrapower gives a common point with no stage. Applied to the ultrapower along one base_j, those sections do give (a), (c) for an internal predicate, and the first claim of (e). Take base_j countably incomplete (§3.6, relation) and j a stage at which the countably many data are represented, by (a); the elementary embedding of §2.4(e) then carries the conclusions over. NonstandardExtensionsAndTransfer's sections on nonstandard extensions in general apply to the bounded universe directly. For the full structure of a standard universe (NonstandardExtensionsAndTransfer §1.2), §2.4(e) makes the bounded universe a nonstandard extension in the sense of NonstandardExtensionsAndTransfer §1.14(d), proper when H is a horizon, as H is then not standard. For internal subsets of one sort, NonstandardExtensionsAndTransfer §5.15(b) then gives overspill there (its §3.4(a)), which is (c) for an internal predicate on ℕˢ, and the claim of NonstandardExtensionsAndTransfer §1.14(a) on elements of *ℕ below e(n) is (d). The routes here do not use those sections. Countable directedness puts a sequence at one stage, and saturation follows from overspill on the testable type [H]. Clause (c) and the second claim of (e) are stated for legal predicates (4.9). The manuscript states countable saturation for a first-order structure (OAI26TSF, Definition 7.4, p. 130).

*Needs:* §§2.4, 2.5, 3.6, 3.7, 3.8, 4.9, 4.10, 4.11 and 4.12; for (b) §1.3; Mathlib `Finite.exists_max`.

**Checks.**

- *Overspill fails without legality.* Let H be a horizon, as in 𝒞(σ). The predicate "k = std(n) for some n" holds at every std(n) and at no k ≥ all std(n), since std(n + 1) > std(n). So (c) fails without legality, and this predicate is not legal. The horizon is needed: in the one-stage system of a principal ultrafilter, ℕˢ = ℕ and the predicate is constantly true, hence internal and legal.
- *A horizon cannot be dropped.* The one-stage system of a principal ultrafilter is countably directed, and there ℕˢ = ℕ, so no bound is a horizon. The internal predicates k ≥ std(n) on ℕˢ are satisfiable finitely many at a time and not all at once, so the conclusion of (e) fails there.
- *Countable directedness cannot be weakened to directedness.* Let V be an ultrafilter on ℕ that is not principal, W = ℕ^ℕ with the ultrafilter U that NonstandardExtensionsAndTransfer §1.1(e) gives for C = ℕ and V at every coordinate, S the finite sequences of naturals, J = ℕ and trim_k(x) = (x(0), …, x(k − 1)): the system of the last Check of NonstandardExtensionsAndTransfer §5.15. Truncation gives j ≤ k whenever j ≤ k, so the system is directed. Let a_k be the class of x ↦ x(k), at stage k + 1. By NonstandardExtensionsAndTransfer §1.1(e) at c = k, a_k exceeds every std(n). At c = k + 1, applied to the property x(k) > a, it gives a_k > a_(k+1). At c = k, applied to y(x(0), …, x(k − 1)) ≤ a, it shows that an element g_k(y) exceeding every std(n) exceeds a_k, since g_k(y) ≤ a_k would need g_k(y) ≤ std(a) for V-most a. Take the horizon H = a_0. The internal predicates std(n) ≤ x ≤ a_n on ℕˢ are satisfied finitely many at a time, the first n + 1 by a_n. A common point would exceed every std(n) and lie below a_k at its own stage k, which is impossible. So the conclusion of (e) fails, and the system is not countably directed.
- *The first condition gives nonemptiness.* In (e) the hypothesis at n = 0 makes I nonempty.

### 4.15 The collection's universe and the full ultrapower

(a) For every source σ of fresh coordinates for requests, 𝒞(σ) is a countably directed stage system (§1.3(f)), and with H = horizonN the bound is a horizon (§4.13(b)). Hence every statement of 2.4–4.13 holds in the collection's universe, with its hypotheses of directedness, countable directedness and a horizon satisfied. In particular:

- the transfer rules of 2.5 hold;
- on a testable type legal maps, legal predicates and legal dependent maps are internal (§4.10(c));
- selection holds (§4.12(e));
- every sequence in an internal type extends to an internal map on ℕˢ (§4.13(a));
- a legal predicate on ℕˢ that holds at every std(n) holds at some k above all of them (§4.13(c));
- countably many internal, or legal, predicates on an internal type that are satisfiable finitely many at a time have a common point (§4.13(e)).

These are the statements that the collection's Lean development proves in its universe, at the files each section names, except those each section calls this roadmap's.

(b) *The full ultrapower.* Let U be an ultrafilter on a type W of level 0, and h : W → ℕ a map tending to infinity along U, so that U is countably incomplete. In the one-stage system of U (§0.14(c)), G(α) is all of Mathlib's `Filter.Germ` of α along U, which is the ultrapower *α of NonstandardExtensionsAndTransfer. The class of h is a horizon. Conversely, if a bound H is a horizon, a representative of H tends to infinity along U. So the internal types, transfer rules, legality calculus, overspill and countable saturation of Layers 2–4 hold in that ultrapower whenever U is countably incomplete.

Route. (a) §1.3(f) and §4.13(b) give the hypotheses, and the statements are those of 2.4–4.13 for 𝒮 = 𝒞(σ). (b) The one stage reads every family, so G(α) is all germs (§2.4(b)). If h tends to infinity, then h > n for U-most w, so the class of h exceeds std(n) (§2.5(a), (b)). If H = g(h) exceeds std(n) for every n, then {h > n} lies in U for every n, which is what tending to infinity means. The one-stage system is countably directed (§0.14(c)), so 2.4–4.13 apply.

This section is this roadmap's. Its clause (a) collects the statements in the collection's universe, which is where the collection's Lean proves them, and clause (b) is the comparison with the full ultrapower. For an ultrafilter on ℕ that is not principal, countable saturation of the full ultrapower for internal sets is DGL, Theorem 2.78 (p. 21); clause (b) adds the form for legal predicates and internal types of every level.

*Needs:* §§0.14, 1.3, 2.4, 2.5, 3.6, 3.7, 3.8, 4.9, 4.10, 4.11, 4.12 and 4.13.

**Checks.**

- *A countably complete ultrafilter has no horizon.* If U is countably complete, every map h : W → ℕ is constant on a set of U: the countably many sets {h = n} cover W, and if none lay in U, their complements would lie in U with empty intersection. So every class of a map W → ℕ is standard, no bound is a horizon, and (b) does not apply; a principal U is the simplest case (§2.4, Check). The second Check of §4.13 applies unchanged: the internal predicates k ≥ std(n) are satisfiable finitely many at a time and have no common point, so saturation indeed fails there.

### Examples

- Along `Filter.hyperfilter` on ℕ, the class of the identity of ℕ is a horizon of the one-stage system, and [that class] is a probe after lifting to level 3. By (b), countable saturation for legal predicates holds in Mathlib's germs along the hyperfilter, read as a bounded universe.

### Dependencies

4.9 needs 2.5, 3.6 and 3.8. 4.10 needs 2.5, 3.6, 3.8 and 4.9. 4.11 needs 2.4, 2.5, 3.6, 3.7, 4.9 and 4.10. 4.12 needs 2.4, 2.5, 3.6, 3.8, 4.9, 4.10 and 4.11. 4.13 needs 2.4, 2.5, 3.6, 3.7, 3.8 and 4.9–4.12, and for (b) 1.3. 4.15 needs 0.14, 1.3 and 2.4–4.13.

## Downstream consumers

The later parts of this roadmap and other roadmaps of the family that work in the collection's universe cite this roadmap by the short form §n(x) of the Conventions.

- HyperfiniteLengthCategoriesPartII to HyperfiniteLengthCategoriesPartVI are the later parts: scales, residue fields and residue sums (Part II), length categories at a scale (Part III), flags of an object (Part IV), the selection oracle and rich families (Part V), and the flag arena, its views and flag geometry (Part VI). Each rests on this part. HyperfiniteLengthCategoriesPartII states the closure properties of legal families of residues (its §7(c), compared in §4.11) and hyperfinite sums (its §§10–12, compared in the Conventions).
- RestrictionToSynchronizedIntervals, Parts I–VIII, cite §§2.4, 2.5, 3.7(d), 3.8, 4.9, 4.12 and 4.13.
- VerticalFluxReduction, Parts I–III, cite §§1.1, 1.3(c), 2.5, 3.7(c), 3.8, 4.9, 4.10(c) and 4.11.
- ExtractionOfGaussianFlags, Parts I and V, cite §§2.5, 3.8 and 4.12.
- InterpolationAtRetainedPlaces, Parts I–II, cite §§2.4, 2.5, 4.9 and 4.12.
- ObstructionToMixing, Parts I–III, cite §§2.5, 3.6(e) and 4.10(c).
- GlobalAndLocalRegisters, Parts II–III, cite §2.4; RestrictionSpacesOfStationsPartV cites §§2.4 and 2.5; SamplingFromExpandingNets cites §§2.5–3.7; InternalWeakCurves, Parts I–II, cite §4.9.
- SimultaneousNearMinimizers cites §§1.1, 1.3–3.8 and §4.13(b), with §4.13(e) for comparison.

## Scope and ownership

This roadmap owns two groups of objects. The first is the collection's index set: plane samples, the plane ultrafilter, capture, sources of fresh coordinates, worlds and the world ultrafilter, the collection's stages with horizonCount and rootCount, and their countable directedness (1.1–1.3). The second is stage systems (0.14) and their bounded universes: germs of bounded support, internal types of every level with token and payload, representation, the relation to ultrapowers (2.4), and the transfer calculus with its quotation (2.5). It owns the internal vocabulary: internal maps, predicates, finiteness, internal cardinality, the index and discreteness (3.6), hyper arithmetic and internal arrays (3.7), and the horizon with testable types and probes (3.8). It owns the legality calculus: spaces, laws, plots and legality (4.9), legality on internal types (4.10), its closure rules (4.11), and packing, sections, presented families and selection (4.12). It owns countable saturation, overspill and extension of sequences in bounded universes (4.13), and the instances of the collection's universe and the full ultrapower (4.15).

Stated by NonstandardExtensionsAndTransfer and cited, not restated:

- in its §1.1, Łoś's theorem for many-sorted structures (clause (a)), image ultrafilters with their elementary embeddings and directed unions of elementary substructures (clause (d)), and products of ultrafilters along a well-order (clause (e));
- as comparisons, its properness and the ordered field *ℝ (§§1.2(d), 1.2(e)), internal sets and maps (§2.3(a)), overspill (§3.4(a)), hyperfinite sets (§§3.5(a)–(b)), countable saturation (§4.7(a)), countable comprehension (§4.9(b)), nonstandard extensions in general with their transfer (§§1.14(a), 1.14(d)) and overspill in a proper one (§5.15(b)), and countable incompleteness (its Conventions).

Already in the library and cited, not restated:

- Mathlib: ultrafilters with images, limits and ultrafilters finer than a proper filter; the filter atTop; germs along a filter with their actions of maps and their field and order structure along an ultrafilter; small types and their copies; cofinality of the initial ordinal of a power; Nat.findGreatest; Nat.card with its laws for products, sigma types, Fin and injections; Finite.exists_max; the algebraic and order classes of §3.7(a); the real exponential, logarithm, square root, floor and ceiling.
- Tau Ceti: the ring homomorphism on germs given by a ring homomorphism (`RingHom.mapGerm`), used in the API of 3.7.

This roadmap does not treat standard parts, scales, residue fields and residue sums, length categories, flags, the selection oracle or arenas. Those are the subjects of the later parts of the family. It states the rules that the collection's tactics implement (2.5 and 4.9–4.12), and not the tactics.

## Exact supplier contracts

### From Mathlib

- `Mathlib/Order/Filter/Ultrafilter/Defs.lean`: `Ultrafilter`, `Ultrafilter.map` (image ultrafilters, the bases of 0.14), `Ultrafilter.bind` (the world ultrafilter of §1.3(a)), `Ultrafilter.of` with `Ultrafilter.of_le` (an ultrafilter finer than a proper filter, for §1.1(b) and §1.2(b)); `Mathlib/Order/Filter/Ultrafilter/Basic.lean`: `Filter.hyperfilter` (examples).
- `Mathlib/Order/Filter/AtTopBot/Defs.lean` and `Mathlib/Order/Filter/AtTopBot/Basic.lean`: `Filter.atTop`, `Filter.atTop_neBot` (atTop is proper on a nonempty directed preorder).
- `Mathlib/Order/Filter/Germ/Basic.lean`: `Filter.Germ`, `Filter.Germ.coe_eq` (two families have one class exactly when they agree along the filter), `Filter.Germ.map`, `Filter.Germ.map₂`, `Filter.Germ.const_inj` (constant classes are injective along a proper filter); `Mathlib/Order/Filter/FilterProduct.lean`: `Filter.Germ.instField`, `Filter.Germ.instLinearOrder`, `Filter.Germ.instIsStrictOrderedRing` along an ultrafilter (API of 3.7).
- `Mathlib/Logic/Small/Defs.lean` and `Mathlib/Logic/Small/Basic.lean`: `Small`, `Shrink`, `small_of_injective` (a type injecting into a small type is small), for §2.4(c).
- `Mathlib/SetTheory/Cardinal/Cofinality/Ordinal.lean`: `Cardinal.lt_cof_ord_power` (for ℵ₀ ≤ a and 1 < b, a < cof (b^a).ord) and `Ordinal.cof_toType`; `Mathlib/SetTheory/Cardinal/Cofinality/Basic.lean`: `Order.cof_le` (a cofinal set has cardinality at least the cofinality), for §1.2(b).
- `Mathlib/Data/Nat/Find.lean`: `Nat.findGreatest`, `Nat.le_findGreatest`, `Nat.findGreatest_spec`, for §1.3(c).
- `Mathlib/SetTheory/Cardinal/Finite.lean`: `Nat.card` (0 on infinite types), `Nat.card_fin`, `Nat.card_prod`, `Nat.card_sigma`, `Nat.card_le_card_of_injective`; `Mathlib/Data/Fintype/Lattice.lean`: `Finite.exists_max`; `Finset.sum_le_sum`; `Finite`, `Fintype`, `Fin`.
- `Real.exp`, `Real.log`, `Real.sqrt`, `Nat.ceil`, `Nat.floor`, `Int.floor`, `Int.ceil`, and the algebraic and order classes listed in §3.7(a), each as Mathlib defines it.

### From Tau Ceti

- `TauCeti/Order/Filter/Germ/RingHom.lean`: `RingHom.mapGerm`, postcomposition by a ring homomorphism as a ring homomorphism of germs along a filter; the cast ℝˢ → ℂˢ of §3.7(c) is its restriction to bounded germs.

### From TauCetiRoadmap.NonstandardExtensionsAndTransfer

- §1.1(d): for a map p from the index set, the image ultrafilter and the elementary embedding [y] ↦ [y ∘ p] of the ultrapower along it into the ultrapower along U; and, for a nonempty family of maps in which any two factor through a third on a set of U, the classes [y ∘ p] form an elementary substructure of the ultrapower containing the diagonal image. Used in §2.4(e), for many-sorted structures with nonempty sorts of any level.
- §1.1(e): for a well-ordered C and ultrafilters W_c on sets X_c, an ultrafilter V on the product in which, for every c and every property p(a, x) that for each a depends only on the coordinates below c, p(x(c), x) holds for V-most x exactly when, for W_c-most a, p(a, x) holds for V-most x. Used in §1.2(b), with X_c = Fin(K) and W_c the ultrafilter finer than atTop.
- Compared and not used: §1.1(a), Łoś's theorem (2.5); §§1.2(d) and 1.2(e) (3.6, 3.7); §2.3(a) (3.6, 4.10); §3.4(a) (4.13); §§3.5(a)–(b) (3.6); §4.7(a) (4.13); §4.9(b) (4.13); §§1.14(a) and 1.14(d), nonstandard extensions in general (3.6, 4.13); §5.15(b), overspill in a proper one (4.13); its Conventions on countable incompleteness (3.6).

## References

- [OAI26TSF] OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, preprint (OpenAI Math Release, edition of December 19, 2026), in the authors' repository openai/math at commit 25d68c0 (Apache License 2.0), machine-written and not refereed: Definitions 5.21 and 5.24 (p. 80), §7.3.1 and Definition 7.4 (p. 130), Definitions 7.8 and 7.10 (p. 132). Compared in the Conventions and in 3.8, 4.9, 4.11 and 4.13; no route uses it.
- [OAI26lib] OpenAI, formal library of the repository openai/math, folder `lean/OAI/NumberTheory/RankCircuits`, at commit 25d68c0 (Apache License 2.0), machine-written and not refereed, consulted as text and cited by file and declaration: `NSA/Shelf.lean`, `NSA/Fresh.lean`, `NSA/Hull.lean`, `NSA/RootCount.lean`, `NSA/Boot.lean`, `NSA/Sequences.lean`, `NSA/Runtime.lean`, `NSA/Internal.lean`, `NSA/Cast.lean`, `NSA/Algebra.lean`, `NSA/Real.lean`, `NSA/Analytic.lean`, `NSA/Horizon.lean`, `NSA/Solo.lean`, `NSA/Law.lean`, `NSA/InternalLaw.lean`, `NSA/LegalRules.lean`, `NSA/Legal.lean`, `NSA/Sections.lean`, `NSA/Opack.lean`, `NSA/Present.lean`, `NSA/Select.lean`, `NSA/Saturation.lean`, `Grid/Index.lean`, `Grid/Array.lean`.
- [DGL] Mauro Di Nasso, Isaac Goldbring and Martino Lupini, *Nonstandard Methods in Ramsey Theory and Combinatorial Number Theory*, arXiv:1709.04076v2 (2018), with the page numbers printed in that version: Definition 2.44 (p. 15), Proposition 2.66 (p. 19), Definition 2.71 and Exercise 2.72 (p. 20), Theorem 2.78 (p. 21), Definition A.10 and Theorem A.12 (p. 110).
- Mathlib and Tau Ceti, at the pinned commits: the files named under Exact supplier contracts.
