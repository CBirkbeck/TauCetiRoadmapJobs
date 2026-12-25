# Roadmap: hyperfinite length categories, part V — the selection oracle and rich families

**Summary.** This roadmap ultimately serves three arithmetic results, each stated given named inputs: for elliptic curves over ℚ, all zeros of the completed L-function lie on the central line Re s = 1 (ZerosOfEllipticLFunctions) and the rank equals the order of vanishing at s = 1 (RankAndOrderOfVanishing), and abelian varieties over number fields have finite Tate–Shafarevich groups (TateShafarevichFiniteness). They are reached through HyperfiniteLengthCategoriesPartVI, whose arena of views takes the rich chart points of this part as one of its axioms and gives the metric on flags in a sampling theorem of the collection's formal proofs of all three. This fifth part of HyperfiniteLengthCategories builds the device that lets the collection maximise payoffs with values in the residue field R_G of a scale G exactly, with maximisers chosen by internal maps, over index types that are internal but not testable and over types that are not internal, such as the subobjects of an object of a length category.

A *reader* is an internal real function on finite sets of tickets, called worlds. An *observer* gives every reader a hyperreal value so that each small internal list of readers is evaluated by one internal positive normalised form. Its *specification* asks one internal map to pick, from every small internal list of menus of readers whose values lie robustly in a window, a member that is best up to a relative error. Everything depends on a parameter triple (ν, ρ, γ) with ρ ≥ 2 and γ ≥ 2ρ, and Layers 2–4 are stated for any observer that satisfies the specification; the collection's parameters and its master oracle are one instance. The headline theorems:

- *The oracle exists without hypothesis.* Some observer whose fullness is the proposition "ready" satisfies the specification; when ready fails, evaluation at the empty world is one.
- *Exact maxima.* Let f : I → R_G be a reward (a family offered by internal menus of readers), J a testable type and p an internal relation on J × I whose fibres are nonempty. Some internal g : J → I chooses in every fibre a point at which f is largest. For a global family (one with an internal family of representatives) J may be any internal type.
- *Optimisation over stocked families.* If I is testable, the types α(i) have a token rack and f is a reward-like payoff, some legal choice of x(i) ∈ α(i) maximises f(i) on α(i) for every i. In a length category with full stock this applies to the subobjects of a legal family of objects.
- *Richness of the operations.* In a length category with wealth, the dimensions, leakages, traces, distances and pairings of rich families of zones, of subobjects of a petit family of objects, and of flags are two-way (rewards and penalties at once), and the points that rich flags show on petit charts are rich.

The roadmap works in the bounded universe of HyperfiniteLengthCategories, which gives internal types, transfer and legality. HyperfiniteLengthCategoriesPartII gives the scales, the residue fields and the residue integrals in which payoffs take values, HyperfiniteLengthCategoriesPartIII the length categories whose zones and subobjects are optimised, and HyperfiniteLengthCategoriesPartIV the flags and charts of Layer 4. The planned roadmap SimultaneousNearMinimizers proves that the oracle is ready, and HyperfiniteLengthCategoriesPartVI builds its arena on Layer 4.

## How to read the build

Layer 1 defines readers, forms, observers and the specification, proves that an observer with fullness "ready" satisfying the specification exists, fixes the master oracle, and develops the evaluation calculus of an observer. Layer 2 defines safe readers, offers, rewards, penalties, two-way and global families relative to an observer satisfying the specification; it selects winners of menus, proves the closure rules and the arithmetic of rewards, their integrals, and exact maxima attained by internal selectors. Layer 3 defines petit, boxed and rich families over internal index types that need not be testable, token racks with optimisation over stocked families, and the classes wealth and full stock of a length category. Layer 4 proves that the operations on zones, subobjects, relations, maps, flags and chart points preserve richness.

## Conventions

- **Section numbers.** Sections are numbered k.n, where k is the layer and n runs once through the roadmap: 1.1–1.4, 2.5–2.10, 3.11–3.14 and 4.15–4.17. A clause (x) of section k.n is cited as §k.n(x). Other roadmaps of the family cite this one by the short form §n(x), which means §k.n(x) here: §2(d) is §1.2(d), §10(a) is §2.10(a), §13(c) is §3.13(c) and §17(b) is §4.17(b).
- **The other parts.** HyperfiniteLengthCategories is cited by its section ids k.n. HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartIII and HyperfiniteLengthCategoriesPartIV are cited by section number and clause letter in the short form §n(x) by which the parts of the family cite each other.
- **The universe.** As in HyperfiniteLengthCategories: internal types of every level, the standard internal type αˢ of a type α, the quotation ★ and transfer (HyperfiniteLengthCategories §§2.4–2.5), internal maps A →ᵢ B, internal products ×ᵢ, internal predicates and subtypes ISub(q), the dynamic type Dyn with box (HyperfiniteLengthCategories §3.6), ℝˢ with exp and log (HyperfiniteLengthCategories §3.7), testable types and probes, the internal types of level 3 that are testable (HyperfiniteLengthCategories §3.8), and spaces, laws, plots and legality (HyperfiniteLengthCategories §§4.9–4.12). The *probes' level* is level 3. A family x(i), i ∈ I, over an internal type I is an external map. H is the horizon of HyperfiniteLengthCategoriesPartII §2(a).
- **Scales and residues.** As in HyperfiniteLengthCategoriesPartII: the relations ≼_g, ≺_g, ≤ₐ_g and =ₐ_g with s_g = max(2, |g|) (HyperfiniteLengthCategoriesPartII §1); scales G with value v(G) below the horizon, and moderate and tiny elements at G (HyperfiniteLengthCategoriesPartII §2); the residue field R_G with val : R_G → ℝˢ and res : ℝˢ → R_G (HyperfiniteLengthCategoriesPartII §6). G is a scale; ≤ₐ and =ₐ are at G, and "moderate" and "tiny" are at G, unless another scale is named.
- **Parameters.** A *parameter triple* (ν, ρ, γ) consists of a budget ν, a precision ρ and a ceiling γ in ℝˢ with ρ ≥ 2 and γ ≥ 2ρ. One parameter triple is fixed throughout; low scales, thin and guarded elements, the window, the comparison Wins, observers, the specification, ready, the master oracle and every notion of Layers 2–4 depend on it. The collection's triple (width, precision, ceiling) is defined in §1.1(c), and §1.1(d) proves that it is a parameter triple; a statement naming width, precision or ceiling is about that triple.
- **The observer of Layers 2–4.** From 2.5 on, ω is an observer, of some fullness, that satisfies the specification (§1.2(c)). Sites, safe readers, offers, viable menus, winners, rewards, penalties, two-way families, reward-like and penalty-like payoffs, rich families whose liveness mentions these, wealth, full stock and lively chart points are relative to ω. Read with ω the master oracle (§1.3(d)) and the collection's triple, the statements of Layers 2–4 are the collection's.
- **Homonyms.** A *world* here is a finite set of tickets (§1.1(a)); the worlds of the stage systems of HyperfiniteLengthCategories do not occur. The *window* of §1.1(c) is an interval of ℝˢ (the collection's Lean calls the predicate Box); the *box* of an element of an internal type (HyperfiniteLengthCategories §3.6(d)), *boxed* families (§3.11(b)) and the *box* of a flag (HyperfiniteLengthCategoriesPartIV §12(a)) are other objects. The layer integrals of 4.16 are taken against the *line measure* line(a, b) of HyperfiniteLengthCategoriesPartIV §5(b), the mesh measure of step 1/H on (a, b]; the *mesh* mesh(a, b) of HyperfiniteLengthCategoriesPartII §9(b), used in 2.10, is a map from a testable internal type onto [a, b] for a ≤ b. A *site* (§1.3(d)) is a neighbourhood of an observer, not a Grothendieck site; *tokens* (§3.13) are elements of an internal type.
- **Routes and the collection's proofs.** Every route is complete from Mathlib, the cited sections of the other parts and earlier sections, with these exceptions, whose routes are outlines naming the collection's steps in order, the detailed proofs being the collection's in the files named there: §2.10(g), §3.11(c), §3.11(e), §3.11(f), §4.15(c), §4.15(d), 4.16, §4.17(a) and §4.17(b). Section 2.5 and §3.14(a) are definitions. The collection's Lean development (OAI26lib) proves every statement of this roadmap at the master oracle and the collection's triple, in the files each section names, which contain no sorry, axiom or native_decide; its routes use no feature of either beyond the hypotheses stated here. Files are named relative to `lean/OAI/NumberTheory` of the repository.
- **Tactics.** The collection automates the rules of Layers 2–4 with tactics (is_internal for families written by ★, rich for petit, rich, reward, penalty, two-way and global goals, small_hoist for factoring finitely many knotted families through one probe, trop and rtrop for the relations of HyperfiniteLengthCategoriesPartII §1). This roadmap states the rules, not the tactics.
- **The manuscript.** OAI26TSF (M2) states a selection principle and legal scalar families in another form, compared in 1.2, 1.3, 2.5, 2.10 and 3.12. No route uses it.

## Layer 1: The selection oracle

This layer builds the oracle on readers of worlds. Observers are defined by local realisation through internal forms (1.2), their existence with the specification is proved without hypothesis by falling back to evaluation at the empty world (1.3), and their values form a positive normalised linear functional on internal readers (1.4).

### 1.1 Tickets, worlds, readers, forms; the parameters

(a) A *ticket* is an element of the alphabet Alphabet_32 of HyperfiniteLengthCategories §1.1(a), the 32nd iterated power set of ℕ. A *world* is a finite set of tickets, a *reader* a map from worlds to ℝ, and a *form* an ℝ-linear map from readers to ℝ. A form σ is *supported on* a property P of worlds if σ(constant reader x) = x for every real x, and σ(f) ≥ 0 for every reader f that is bounded (|f(w)| ≤ M for all worlds w, for some real M) and nonnegative at the worlds with P. Prove that a form supported on P is supported on every property Q implied by P.

(b) Worlds is the standard internal type of worlds (HyperfiniteLengthCategories §2.4(c)), Read = Worlds →ᵢ ℝˢ is the type of *internal readers*, and a *menu* is an internal predicate on Read (HyperfiniteLengthCategories §3.6(b)). An internal form σ, an element of the standard internal type of forms, acts on internal readers by σ(f) = ★(σ f). For an internal finite set s ∈ Finset(α)ˢ, |s| = ★(card s) ∈ ℝˢ, and s *fits* if |s| ≼_H 1, that is, |s| ≤ H^n for some standard n.

(c) *The parameters.* The collection's triple is width = exp(exp((17/16)·log log H)), precision = max(2, exp(l/log log l)) with l = log log H, and ceiling = exp(precision), with the exponential and logarithm of ℝˢ (HyperfiniteLengthCategories §3.7(c)). At the fixed parameter triple (ν, ρ, γ):

- a scale G is *low* if 1 ≺_v(G) ρ, that is, ρ > v(G)^n for every standard n;
- x ∈ ℝˢ is *thin* if 1 ≺_x γ, and *guarded* if it is thin and 1 ≺_max(x,0) ρ;
- the *window* is the open interval (ρ − γ, ρ − 1), so x lies in the window exactly when 1 < ρ − x < γ;
- Wins(x, y) means ρ − x ≤ (1 + ρ^(−2))·(ρ − y): x is at least y, up to a relative error ρ^(−2) in the distances to ρ.

(d) Prove that precision ≥ 2 and ceiling ≥ 2·precision, so that the collection's triple is a parameter triple. Prove that the empty set and internal singletons fit, that the internal union of two fitting sets fits, and that for a testable I and an internal f : I →ᵢ αˢ some fitting s has x ∈ s exactly when x = f(i) for some i.

API:

- Support is monotone in the property, as in (a); a form supported on any P has σ(1) = 1.
- Fitting sets are closed under the internal unions of (d), and the range of an internal map on a testable type is a fitting set.

Route. (a) Positivity for P gives positivity for every Q implied by P, as a reader nonnegative on the Q-worlds is nonnegative on the P-worlds. (d) For real x ≥ 0, 2x ≤ (x/2 + 1)², which is (x/2 − 1)² ≥ 0, and (x/2 + 1)² ≤ exp(x/2)² = exp x by Mathlib `Real.add_one_le_exp`; transfer this at x = precision. Cardinalities 0 and 1 are ≤ H^0. |s ∪ t| ≤ |s| + |t| by transfer of Mathlib `Finset.card_union_le`, and elements ≼_H 1 are closed under sums of nonnegative elements (HyperfiniteLengthCategoriesPartII §1(b)). The range is the transfer of the image of the whole finite type, of internal cardinality at most |I|ₕ (Mathlib `Finset.card_image_le`), and |I|ₕ ≼_H 1 for testable I (HyperfiniteLengthCategoriesPartII §2(e)).

The collection's Lean development proves (a)–(d) (OAI26lib, `EllipticRank/Oracle/Spec.lean`: Ticket, World, Reader, Form, Supports, Supports.mono, width, precision, ceiling, Low, Thin, Worlds, Read, Menu, Fits, Box, Wins, fits_empty, fits_singleton, Fits.union, fits_range; `EllipticRank/Oracle/Select.lean`: precision_ge, ceiling_ge; `EllipticRank/Oracle/Defs.lean`: Guarded). The parameter triple is this roadmap's: the routes after (d) use the collection's triple only through ρ ≥ 2 and γ ≥ 2ρ.

*Needs:* HyperfiniteLengthCategories 1.1, HyperfiniteLengthCategories 2.4, HyperfiniteLengthCategories 2.5, HyperfiniteLengthCategories 3.6, HyperfiniteLengthCategories 3.7 and HyperfiniteLengthCategories 3.8; HyperfiniteLengthCategoriesPartII 1 and HyperfiniteLengthCategoriesPartII 2; Mathlib `Real.add_one_le_exp`, `Real.exp`, `Real.log`, `Finset.card_union_le`, `Finset.card_image_le`.

**Checks.**

- *Support at one world.* Evaluation at a world w₀ is a form with σ(constant x) = x, and it is supported on P exactly when P(w₀). If P(w₀) fails, the reader equal to −1 at w₀ and 0 elsewhere is bounded and nonnegative at the P-worlds and has value −1.
- *Normalisation without positivity is not support.* For distinct worlds w₀, w₁, σ(f) = 2f(w₀) − f(w₁) is linear with σ(constant x) = x, and the reader equal to 1 at w₁ and 0 elsewhere is nonnegative with σ-value −1. So σ is not supported on all worlds; a definition asking only linearity and normalisation would admit it.
- *The window, computed.* For ρ = 10 and γ = 100, the window is (−90, 9): 5 lies in it, 9.5 does not (ρ − x = 0.5) and −95 does not (ρ − x = 105).
- *The direction of Wins.* For ρ = 10, Wins(9, 5) holds, as 1 ≤ 1.01·5, and Wins(5, 9) fails, as 5 > 1.01·1. So Wins(x, y) says that x is not much smaller than y; a selector winning against every member of a menu picks a nearly largest member, and the reading with the arguments exchanged would pick a nearly smallest one.
- *The parameter inequality, computed.* At precision = 2, ceiling = e² ≈ 7.389 ≥ 4 = 2·precision. The bound 2x ≤ exp x is strict everywhere: exp x − 2x is smallest at x = log 2 ≈ 0.693, where it is 2 − 1.386 ≈ 0.614.
- *A set that does not fit.* The internal set of the naturals below H^H has |s| = H^H > H^n for every standard n, so it does not fit; the set of the naturals below H fits.

### 1.2 Observers, nearness, the specification, ready

Let full be a proposition.

(a) An *observer with fullness full* is a map eval : Read → ℝˢ such that, for every fitting internal finite set s of internal readers and every fitting t ∈ Worlds, some internal form σ

- is internally supported on all worlds,
- is internally supported, if full holds, on the worlds w with card w ≤ ν and t ⊆ w, and
- has eval(f) = σ(f) for every f ∈ s.

(b) *Nearness.* A property of observers with fullness full holds *near* an observer ω if, for some fitting set s of internal readers, it holds at every observer t with t.eval f = ω.eval f for all f ∈ s. Prove that these properties form a filter on the observers with fullness full (Mathlib `Filter`), and that what holds near ω holds at ω. Prove that near ω, t.eval f = ω.eval f for one given reader f, and, for a testable I and an internal f : I →ᵢ Read, t.eval f(i) = ω.eval f(i) for all i at once.

(c) *The specification.* An observer ω satisfies the *specification* if the following holds for every fitting internal finite set s of menus such that, near ω, every m ∈ s has a member and every member f of every m ∈ s has t.eval f in the window: some internal p : Menu →ᵢ Read has p(m) ∈ m and Wins(ω.eval p(m), ω.eval f) for all m ∈ s and f ∈ m.

(d) *Ready* is the proposition that some observer with fullness True satisfies the specification.

API:

- The filter of (b) is the neighbourhood filter of ω; it is generated by the agreement sets of fitting sets of readers.
- The specification is a property of ω alone; ready is a proposition about the parameter triple.

Route. (b) The empty set fits and gives the whole set; the defining sets are closed under supersets; two defining sets of s and s′ contain the defining set of s ∪ s′, which fits (§1.1(d)). At ω take t = ω. For one reader take its singleton, and for a testable family its fitting range (§1.1(d)).

The collection's Lean development proves (a)–(d) (OAI26lib, `EllipticRank/Oracle/Spec.lean`: Observer, Observer.around, Observer.of_around, Observer.agree, Observer.agreeAll, Spec, Ready). M2 compares as follows (OAI26TSF, §7.3.2, Definition 7.5, p. 130). Its queries are internal continuous affine functions on an internally compact convex set with internal constraints, and an assignment of answers is local through N when every internal list of at most N queries and constraints is realised at one point. Here the queries are internal readers of worlds, and an observer agrees on each fitting set of readers with one internal positive normalised form, supported, when the observer is full, on the worlds of at most ν tickets that contain a given fitting world.

*Needs:* §1.1; HyperfiniteLengthCategories 2.4, HyperfiniteLengthCategories 2.5 and HyperfiniteLengthCategories 3.6; Mathlib `Filter`.

**Checks.**

- *Evaluation at one world is an observer without fullness and never with it.* For an internal world w₀, eval(f) = f(w₀) is an observer with fullness False: σ = ★ of evaluation at w₀ is internally supported on all worlds (Check of 1.1) and realises every reader. With fullness True it is no observer. Choose, by transfer, an internal ticket a ∉ w₀, and let t = {a} and s = {f}, both fitting, with f the reader equal to −1 at w₀ and 0 elsewhere. A form realising eval on (s, t) has σ(f) = f(w₀) = −1, while f is bounded and nonnegative at every world containing a, so support on those worlds gives σ(f) ≥ 0.
- *Degenerate menus.* For s empty the specification asks nothing. A menu without members never satisfies the hypothesis of (c), since near ω every m ∈ s has a member.

### 1.3 The fallback and the master oracle

(a) Let ι be a type, p a predicate on ι, f : ι → ℝ and ε > 0 real. If p(x) for some x and f is bounded above on the x with p(x), then some x with p(x) has f(y) ≤ f(x) + ε whenever p(y).

(b) Let blank = ★(∅) ∈ Worlds. For every ε > 0 in ℝˢ, some internal p : Menu →ᵢ Read has, for every menu m that has a member and on which f ↦ f(blank) is bounded above, p(m) ∈ m and f(blank) ≤ p(m)(blank) + ε for every f ∈ m.

(c) If ready fails, eval(f) = f(blank) is an observer with fullness "ready" that satisfies the specification.

(d) Some observer with fullness "ready" satisfies the specification. The *master oracle* is one such observer, fixed by choice. A *site* for an observer ω is a property S of observers of the fullness of ω that holds near ω; the property true of all observers is a site, written "all", and the conjunction S ∩ T of two sites is a site. Sites without mention of ω are those of the master oracle.

Route. (a) Mathlib `exists_lt_of_lt_csSup`, applied to the nonempty set {f(x) : p(x)} and sup − ε, gives x with sup − ε < f(x), and f(y) ≤ sup by `le_csSup`. (b) For each predicate m on readers, (a) at the empty world gives a reader with the property when m has a member and is bounded above there, and any reader otherwise; choice makes this a function, and the statement transfers (HyperfiniteLengthCategories §2.5). (c) σ is ★ of evaluation at the empty world (Mathlib `LinearMap.proj`): it is linear, σ(constant x) = x and σ(f) ≥ 0 for f ≥ 0; the clause for full is void, as ready fails. For the specification, take ε = ρ^(−2) > 0 and p from (b). The hypothesis holds at the fallback itself (§1.2(b)), so every m ∈ s has a member and every f ∈ m has f(blank) in the window, whence f(blank) < ρ − 1 and m is bounded above at blank. Then ρ − p(m)(blank) ≤ ρ − f(blank) + ε ≤ (1 + ε)(ρ − f(blank)), as ρ − f(blank) > 1. (d) If ready holds, the propositions "ready" and True are equal, and ready gives the observer; otherwise (c). Sites: "all" holds everywhere, and S ∩ T is the intersection in the filter of §1.2(b).

The collection's Lean development proves (a)–(d) (OAI26lib, `EllipticRank/Oracle/Fallback.lean`: approx_exists, blank, optimizeBlank, fallback, has; `EllipticRank/Oracle/Defs.lean`: master, spec, Site, Site.all, Site.inter). Clause (a) is a fact on suprema of sets of reals. Clause (b) is the near-maximum of an internal function bounded above, for all internal predicates on readers at once, proved in the collection's universe by transfer and choice; NonstandardExtensionsAndTransfer §3.5(e) states the near-maximum of one internal map in an ultrapower, and HyperfiniteLengthCategoriesPartII §8(b) states it for one internal function in the collection's universe. The fallback, the master oracle and sites are the collection's own. The master oracle exists without hypothesis, and it is full exactly when ready holds. Ready is proved in the collection's Lean development (`EllipticRank/Particle/Ready.lean`: ready), outside this roadmap, and no statement here assumes it. M2 compares as follows (OAI26TSF, Theorem 7.6, p. 130). If every internal list of at most S constraints has a common point, for an infinite integer S, and N ≥ 2 is an internal integer with log N ≤ (log S)^a for a standard 0 < a < 1, its answers local through N exist in a further elementary extension whose expansion by their graph is countably saturated. Here the master oracle exists in the collection's universe without hypothesis, its fullness is the proposition ready, and its specification is an optimisation of menus up to the factor 1 + ρ^(−2), which M2's Definition 7.5 does not contain.

*Needs:* §§1.1 and 1.2; HyperfiniteLengthCategories 2.5, HyperfiniteLengthCategories 3.6 and HyperfiniteLengthCategories 3.7; Mathlib `exists_lt_of_lt_csSup`, `le_csSup`, `LinearMap.proj`.

**Checks.**

- *ε = 0 fails in (a).* For ι = ℝ, p(x) the predicate x < 1 and f(x) = x, f is bounded above by 1 on p, and no x < 1 has f(y) ≤ f(x) for every y < 1.
- *The fallback's specification, computed.* For ρ = 10 and γ = 100, let a menu have two members with blank values 0 and 5, both in the window. With ε = ρ^(−2) = 0.01, the selector of (b) picks a member with blank value at least 4.99, the one with value 5, and Wins(5, 0) and Wins(5, 5) hold. The other member would not do: Wins(0, 5) asks 10 ≤ 1.01·5 = 5.05, which fails.
- *Fullness of the master oracle.* If ready holds, the master oracle has fullness True and the full clause of §1.2(a) applies to it. If ready fails, its fullness is false, the full clause is void, and the master oracle may be the fallback, which by the Check of 1.2 could not have fullness True.

### 1.4 Realisation and the evaluation calculus

Let ω be an observer with fullness full.

(a) An internal form with the three properties of §1.2(a) for (s, t) *realises* ω on (s, t). Prove that the sets of internal forms that contain every realisation of ω on some pair (s, t) of a fitting set of readers and a fitting world form a proper filter (Mathlib `Filter.NeBot`), so that finitely many such requirements are met by one form. Prove that ω.eval is legal.

(b) Prove that ω.eval(constant x) = x for x ∈ ℝˢ, and that ω.eval is additive and ℝˢ-homogeneous: an ℝˢ-linear functional on Read.

(c) A reader f is *bounded* if internally |f(w)| ≤ b for all w, for some b; this is an internal predicate. Prove that constants, negatives, sums, differences and multiples of bounded readers are bounded; that ω.eval f ≥ 0 for bounded f ≥ 0; that ω.eval is monotone on bounded readers; and that |f(w)| ≤ b for all w gives |ω.eval f| ≤ b.

(d) Let Good(t, w) mean card w ≤ ν and t ⊆ w. Prove that if full holds and t fits, every bounded f with f(w) ≥ 0 whenever Good(t, w) has ω.eval f ≥ 0, and that ω.eval is monotone, on bounded readers, for the order "f(w) ≤ g(w) whenever Good(t, w)".

(e) For an internal finite-support measure μ on an internal type I (HyperfiniteLengthCategoriesPartII §10(b)) and an internal r : I →ᵢ Read, the *blend* blend(μ, r) = ★(w ↦ ∫ r(i)(w) dμ(i)) is a reader with blend(μ, r)(w) = ∫ r(i)(w) dμ(i). Prove that if μ is slim, ω.eval blend(μ, r) = ∫ ω.eval r(i) dμ(i).

API:

- ω.eval is an ℝˢ-linear functional, normalised and positive on bounded readers: on bounded readers, the counterpart in the collection's universe of a mean.
- Realisation is monotone: a realisation on (s′, t′) realises on (s, t) for s ⊆ s′ and t ⊆ t′.

Route. (a) The family of sets is nonempty by §1.2(a). Two requirements (s, t) and (s′, t′) are met by every realisation on (s ∪ s′, t ∪ t′), which fit (§1.1(d)): support on the worlds of at most ν tickets containing t ∪ t′ implies support on those containing t (§1.1(a)). Legality: a plot of readers over a probe is an internal family (HyperfiniteLengthCategories §4.10(b)), and one realisation σ on its fitting range gives ω.eval f(i) = σ(f(i)), internal in i. (b) One σ realising f + g, f and g (respectively x·f and f; the constant); transfer of the linearity and normalisation of σ. (c) Transfer of the positivity of a supported form, at a σ realising f; for the bound, b − f and b + f are bounded and nonnegative, so b − ω.eval f ≥ 0 and b + ω.eval f ≥ 0 by positivity and (b). (d) The same, with a σ supported on the worlds of at most ν tickets containing t. (e) The support of μ is testable; one σ realises the blend and every r(i) on the support (§1.2(b)); by transfer the blend is the finite sum of μ(i)·r(i) over the support (HyperfiniteLengthCategoriesPartII §10(a)), σ is linear, and ∫ depends only on the support (HyperfiniteLengthCategoriesPartII §10(d)).

The collection's Lean development proves (a)–(e) (OAI26lib, `EllipticRank/Oracle/Realize.lean`: Normal, Honors, Observer.Realizes, Observer.realizations, Observer.see, Observer.seeAll, Observer.legal_eval; `EllipticRank/Oracle/Eval.lean`: Observer.eval_const, Observer.eval_add, Observer.eval_smul, Observer.functional, Bounded with its closure lemmas, Observer.eval_nonneg, Observer.eval_mono, Observer.abs_eval_le, Good, Observer.eval_nonneg_on, Observer.eval_mono_on; `EllipticRank/Oracle/Blend.lean`: blend, blend_apply, Observer.eval_blend). The observer and its calculus are the collection's own. On bounded readers a form supported on all worlds is a positive linear functional with value 1 at the constant 1, hence monotone; the bound of (c) is then the bound of a positive functional by its value at an order unit, which Tau Ceti states as `PositiveLinearMap.abs_apply_le_mul_norm` for the bounded functions on a set with unit 1, the fact AmenableGroups §1.3 uses for means.

*Needs:* §§1.1 and 1.2; HyperfiniteLengthCategories 2.5, HyperfiniteLengthCategories 3.6, HyperfiniteLengthCategories 3.8, HyperfiniteLengthCategories 4.9 and HyperfiniteLengthCategories 4.10; HyperfiniteLengthCategoriesPartII 10; Mathlib `Filter`, `Filter.NeBot`.

**Checks.**

- *A blend, computed.* For the slim probability μ = ½δ_a + ½δ_b on a two-point type with r(a) the constant reader 2 and r(b) the constant reader 4, the blend is the constant reader 3, and ω.eval of it is 3 = ½·2 + ½·4, by (b) and (e).
- *The bound is attained.* For f the constant reader b ≥ 0, |ω.eval f| = b by (b), so the bound of (c) cannot be improved.
- *The full clause is needed in (d).* Let t be a nonempty fitting world and f the reader equal to −1 at blank and 0 elsewhere. It is bounded and nonnegative at every w with t ⊆ w, as blank does not contain t; evaluation at blank, an observer with fullness False (Check of 1.2), has value −1 at f.

### Examples

- If ready fails, the fallback of §1.3(c) is an observer satisfying the specification whose evaluation calculus is the evaluation at the empty world: (b)–(c) of 1.4 are then linearity and positivity of evaluation at a point.
- For the master oracle with ready true, §1.4(d) says that its values are those of forms concentrated on the worlds of at most width tickets containing any given fitting world.

### Dependencies

1.1 needs HyperfiniteLengthCategories 1.1, HyperfiniteLengthCategories 2.4, HyperfiniteLengthCategories 2.5, HyperfiniteLengthCategories 3.6, HyperfiniteLengthCategories 3.7 and HyperfiniteLengthCategories 3.8, and HyperfiniteLengthCategoriesPartII 1 and HyperfiniteLengthCategoriesPartII 2. 1.2 needs 1.1 and HyperfiniteLengthCategories 2.4, HyperfiniteLengthCategories 2.5 and HyperfiniteLengthCategories 3.6. 1.3 needs 1.1, 1.2 and HyperfiniteLengthCategories 2.5, HyperfiniteLengthCategories 3.6 and HyperfiniteLengthCategories 3.7. 1.4 needs 1.1, 1.2, HyperfiniteLengthCategories 2.5, HyperfiniteLengthCategories 3.6, HyperfiniteLengthCategories 3.8, HyperfiniteLengthCategories 4.9 and HyperfiniteLengthCategories 4.10, and HyperfiniteLengthCategoriesPartII 10.

## Layer 2: Rewards

Throughout this layer ω is an observer, of some fullness, that satisfies the specification, and sites are sites for ω. Families with values in R_G that are offered by internal menus of readers are rewards; the specification of ω selects winners of their menus (2.6), which yields the closure rules (2.7–2.9) and exact maxima attained by internal selectors (2.10).

### 2.5 Safe readers, offers, rewards, global families

Let S be a site and G a scale.

(a) A reader f is *safe* for S and G if, when G is low, t.eval f is guarded for every observer t in S, and, when G is not low, ω.eval f = f(w) for every world w ∈ Worlds.

(b) A menu m *offers* x ∈ R_G at S if every f ∈ m is safe, ω.eval f ≤ₐ val x for every f ∈ m, and ω.eval f =ₐ val x for some f ∈ m. Prove that an offer at S is an offer at every site T contained in S, in particular at S ∩ T.

(c) Let I be an internal type and f : I → R_G. Then f is a *reward* if, for some site S and some internal m : I →ᵢ Menu, every m(i) offers f(i) at S; a *penalty* if −f is a reward; *two-way* if it is a reward and a penalty; and *global* if some internal r : I →ᵢ ℝˢ has r(i) =ₐ val f(i) for all i. Being global does not involve ω.

(d) A menu m is *viable* for S and G if every f ∈ m is safe, max(ω.eval f, 0) is moderate for every f ∈ m, and ω.eval f is moderate for some f ∈ m. A reader f is a *winner* of m if f ∈ m, ω.eval f is moderate and ω.eval g ≤ₐ ω.eval f for every g ∈ m.

API:

- Offers shrink along sites as in (b); a winner is a member.
- Rewards, penalties, two-way and global families form the classes whose closure rules 2.7–2.10 prove.

Route. (b) Safety at T follows from safety at S for the observers in T; the two inequalities do not mention the site.

The collection's Lean development states these definitions at the master oracle (OAI26lib, `EllipticRank/Oracle/Defs.lean`: Safe, Offers, Offers.shrink, Offers.left, Offers.right, Reward, Global; `RankCircuits/Rich/Tokens.lean`: Penalty, TwoWay; `EllipticRank/Oracle/Select.lean`: Viable, Winner). They are the collection's own. M2's legal scalar families have one internal moderate representative (OAI26TSF, Definition 7.8, p. 132); they are the global families of (c).

*Needs:* §§1.1–1.3; HyperfiniteLengthCategoriesPartII 1, HyperfiniteLengthCategoriesPartII 2 and HyperfiniteLengthCategoriesPartII 6.

**Checks.**

- *Safety at a scale that is not low forces constant readers.* A safe reader has f(w) = ω.eval f for every world w, so it is constant. The reader equal to 1 on nonempty worlds and 0 at blank is not safe at such a scale, while every constant reader is, ω.eval of the constant x being x (§1.4(b)).
- *Offers, degenerate and minimal.* A menu without members offers nothing, as an offer has an attaining member. At a scale that is not low, the menu whose one member is the constant reader val x offers x at every site.
- *A family that is no reward.* On the internal type of the naturals below idx (HyperfiniteLengthCategories §3.6(e)), lifted to the probes' level, the family in R_G equal to 1 at the standard elements and 0 elsewhere is no reward and not global. A global family would have an internal r with r(i) =ₐ 1 at the standard i and r(i) =ₐ 0 elsewhere, so the internal predicate r(i) > 1/2 would hold exactly at the standard elements, which overspill excludes (HyperfiniteLengthCategories §4.13(c)); rewards on a testable type are global (§2.7(b)).

### 2.6 Selecting winners

Let v = v(G).

(a) Prove that if G is low and x is moderate, x is thin and guarded; that a guarded x lies in the window; and that if Wins(x, y), G is low and y is moderate, then y ≤ₐ x.

(b) Prove that a menu offering x is viable, and that every winner f of it has ω.eval f =ₐ val x. Prove that if m is viable, f ∈ m and ω.eval g ≤ₐ ω.eval f for every g ∈ m with ω.eval g moderate, then f is a winner. Viable menus have members.

(c) Prove that some internal p : Menu →ᵢ Read has the following property: for every scale G, site S and menu m viable for S and G whose members g all have ω.eval g = g(blank), p(m) is a winner of m.

(d) Prove that for a testable I and an internal m : I →ᵢ Menu with every m(i) viable for S and G, some internal p : Menu →ᵢ Read makes p(m(i)) a winner of m(i) for every i.

(e) Prove that for a testable I and an internal m with m(i) offering x(i) at S for every i, some internal p : I →ᵢ Read has p(i) ∈ m(i) and ω.eval p(i) =ₐ val x(i) for every i.

Route. (a) Rule (∗): if c > max(2, |a|)^k and c > max(2, |b|)^k for all standard k, then c > (max(2, |a|)·max(2, |b|))^k for all standard k (compare squares: the product is at most the square of the larger factor). Let |x| ≤ v^n with n ≥ 1; then max(2, |x|)^k ≤ v^(nk) < ρ ≤ γ, and max(2, max(x, 0)) ≤ max(2, |x|). Window: with s = max(2, max(x, 0)), ρ > s² ≥ s + 2 > x + 1; with s′ = max(2, |x|), γ > s′² ≥ 2|x|, so ρ − x < ρ + γ/2 ≤ γ, as γ ≥ 2ρ. Wins: y − x ≤ 1/ρ − y/ρ², both tiny as ρ > v^k for all standard k; so max(y − x, 0) is tiny. (b) The members are ≤ₐ val x, which is moderate; the attaining member is moderate; a winner f has val x =ₐ (attaining member) ≤ₐ ω.eval f ≤ₐ val x. Criterion: with a moderate member g, ω.eval f ≥ ω.eval g − 1 ≥ −v^n − 1, and max(ω.eval f, 0) is moderate, so ω.eval f is moderate; a member g whose value is not moderate while max(value, 0) is lies below −v^k for every k, hence below ω.eval f. (c) §1.3(b) with ε = 1/H: for such m, g(blank) = ω.eval g ≤ max(ω.eval g, 0) ≤ v^n < H, as v is below the horizon (HyperfiniteLengthCategoriesPartII §2(b)); then ω.eval g ≤ ω.eval p(m) + 1/H, 1/H is tiny at every scale, and (b) applies. (d) If G is not low, (c) by the second clause of safety. If G is low, let s be the fitting range of m (§1.1(d)). S holds near ω, and there every m(i) has a member and its members are guarded, hence in the window by (a). The specification of ω gives p with Wins(ω.eval p(m(i)), ω.eval f) for f ∈ m(i); then (a) and (b). (e) (d) and (b), with i ↦ p(m(i)).

The collection's Lean development proves (a)–(e) at the master oracle (OAI26lib, `EllipticRank/Oracle/Select.lean`: Low.thin, Wins.res, Offers.viable, Winner.attains, Viable.winner, Low.guarded, Guarded.box, Viable.nonempty, select_blank, select, attain).

*Needs:* §§1.1–1.4 and 2.5; HyperfiniteLengthCategoriesPartII 1, HyperfiniteLengthCategoriesPartII 2 and HyperfiniteLengthCategoriesPartII 6.

**Checks.**

- *Moderate elements at a low scale, computed.* At a low G, x = v³ is moderate; max(2, |x|)^k = v^(3k) < ρ ≤ γ for every standard k, so x is thin and guarded, and x lies in the window by (a).
- *Wins needs a moderate y.* At a low G let y = −ρ⁴, which is not moderate as ρ exceeds every power of v, and x = −ρ⁴ − ρ². Then Wins(x, y) holds, since y − x = ρ² ≤ ρ^(−2)·(ρ + ρ⁴) = ρ^(−1) + ρ², but y ≤ₐ x fails, y − x = ρ² not being tiny. So the last claim of (a) needs y moderate.

### 2.7 Global families and rewards

Let I be an internal type and f, g : I → R_G.

(a) Prove: on a testable I legal families are global, and global families are legal. If r is internal with r(i) =ₐ val f(i), f is global; i ↦ res r(i) is global for an internal r with moderate values; constants are global. Global families pull back along internal maps J → I, and are closed under +, −, max, min, ·, negation, |·|, natural powers, division by a fixed element, inversion and division where the denominator never vanishes, √, and definition by cases along an internal predicate. A global f is res ∘ r for an internal r with moderate values, and a nonnegative global f has an internal approximation r ≥ 0.

(b) Prove: rewards pull back along internal maps and are closed under definition by cases along internal predicates; rewards are legal; on a testable I rewards are global; if ω.eval g = g(blank) for every member g of the offering menus, in particular if G is not low, a reward is global; global families, in particular constants, are rewards; on a testable I legal families are rewards.

(c) single(r) = {r} is an internal menu, and it offers x when ω.eval r =ₐ val x and r is safe. Prove that if G is low, r : I → Read is internal, ω.eval r(i) =ₐ val f(i) for all i and, near ω, t.eval r(i) is guarded for all i, then f is a reward, and so is i ↦ res ω.eval r(i) when the values are moderate.

Route. (a) HyperfiniteLengthCategoriesPartII §7(b) for testable I and for global ⇒ legal. Operations: tiny elements form an ideal of the moderate ones (HyperfiniteLengthCategoriesPartII §2(d)) and val respects the field operations (HyperfiniteLengthCategoriesPartII §6(a)); inversion and √ go through res (HyperfiniteLengthCategoriesPartII §6(b)–(c)) of a moderate approximation, which is not tiny where f(i) ≠ 0; cases: the internal case distinction of the approximations; nonnegative: max(0, r). (b) Pullback and cases: the same along internal maps, at the site S ∩ T. Legality: over a probe J a plot x : J → I is internal, f ∘ x is a reward on the testable J, hence global, hence legal (HyperfiniteLengthCategories §4.9(d)). Testable I: §2.6(e) gives p, and i ↦ ω.eval p(i) is legal on a testable type (§1.4(a)), hence internal (HyperfiniteLengthCategories §4.10(c)). Blank: §2.6(c) gives winners, which attain (§2.6(b)). Global ⇒ reward: the menus single(constant reader r(i)) at the site "all", safe by §1.4(b) and §2.6(a). (c) The definitions; the site is "t.eval r(i) is guarded for all i".

The collection's Lean development proves (a)–(c) at the master oracle (OAI26lib, `EllipticRank/Oracle/Global.lean`: Legal.global, Global.of_approx, Global.res, Global.legal, Global.const, Global.pull, Global.add, Global.sub, Global.max, Global.min, Global.mul, Global.neg, Global.abs, Global.pow, Global.div_const, Global.lift, Global.sqrt, Global.inv, Global.div, Global.lift_nonneg, Global.ite; `EllipticRank/Oracle/Base.lean`: Reward.of_menus, Reward.pull, Reward.ite, Reward.global, Reward.legal, Reward.global_of_blank, Reward.global_of_high, single, offers_single, Reward.of_eval, Reward.res_eval, Global.reward, Reward.const, Legal.reward; `RankCircuits/Rich/Tactic/Arithmetic.lean`).

*Needs:* §§1.4, 2.5 and 2.6; HyperfiniteLengthCategories 3.6, HyperfiniteLengthCategories 4.9 and HyperfiniteLengthCategories 4.10; HyperfiniteLengthCategoriesPartII 1, HyperfiniteLengthCategoriesPartII 2, HyperfiniteLengthCategoriesPartII 6 and HyperfiniteLengthCategoriesPartII 7.

**Checks.**

- *The empty index.* For I empty every family is global and a reward, with the empty internal maps.
- *Constants on both sides.* The constant family c is global with r the constant val c, and a reward through the menus single(constant reader val c); at a scale that is not low these readers are constant, as safety there requires.
- *A triple with no low scale.* For the parameter triple (1, 2, 4), no scale is low, as v(G) ≥ 2 = ρ. So safety asks constant readers, and every reward is global by (b).

### 2.8 Arithmetic of rewards; coarsening; refinement

(a) Prove that safe readers are closed under sums and under multiplication by an a ≥ 0 that is guarded when G is low. For menus m, n and a ∈ ℝˢ, the internal menus m + n = {f + g : f ∈ m, g ∈ n}, a·m = {a·f : f ∈ m} and m ∨ n (union) satisfy: if m offers x and n offers y at S, then m + n offers x + y, a·m offers y·x when a ≥ 0 and a =ₐ val y, and m ∨ n offers max(x, y).

(b) Prove for f, g : I → R_G: f + g and max(f, g) are rewards for rewards f, g; f − g, g·f and f·g are rewards for a reward f and a global g (g ≥ 0 for the products). Penalties are closed under sums and min; a reward minus a penalty is a reward, and a penalty minus a reward a penalty; two-way families are closed under sums, differences, negation and products with global families; global families are two-way; |f| is a reward for two-way f; multiplication by a global g ≤ 0 exchanges rewards and penalties; division by g with g⁻¹ global obeys the same sign rules.

(c) *Coarsening.* Prove that for scales G ≤ G′, f : I → R_G′ and g : I → R_G with val f(i) =ₐ_G val g(i) for all i: if f is global (a reward, a penalty, two-way), so is g.

(d) *Refinement.* Prove that every low scale has a low scale strictly above it; that a menu viable for S and G offers some x ∈ R_G at S, and is viable for S and every low G′ ≥ G; and that if G ≤ G′ and m offers x ∈ R_G and y ∈ R_G′ at S, then val y =ₐ_G val x. Hence for a reward f : I → R_G and a low G′ ≥ G, some reward g : I → R_G′ has val g(i) =ₐ_G val f(i) for all i.

Route. (a) §1.4(b) and rule (∗) of §2.6(a), with c = γ and with c = ρ: |a + b| and |ab| are at most max(2, |a|)·max(2, |b|), max(a + b, 0) ≤ max(2, max(a, 0))·max(2, max(b, 0)), and max(ab, 0) = a·max(b, 0) for a ≥ 0. Offers: ≤ₐ and =ₐ add, and multiply by moderate nonnegative factors (HyperfiniteLengthCategoriesPartII §1(b)); max: the larger value is attained in one of the two menus. (b) Pointwise menus at S ∩ T; f − g = f + (−g) with −g global; a two-way family times a global g: g = max(g, 0) − (max(g, 0) − g), with both parts nonnegative and global. (c) Global: an approximation of f at G′ approximates g at G, as tiny at G′ implies tiny at G ≤ G′ (HyperfiniteLengthCategoriesPartII §2(d)). Reward: if G′ is not low, f is global (§2.7(b)), so g is global, hence a reward (§2.7(b)); if G′ is low, so is G (ρ exceeds every power of v(G′), hence of v(G) ≤ v(G′)^k), and the same menus and site serve. Penalties through −f. (d) Take G″ > G (HyperfiniteLengthCategoriesPartII §4(a)); if it is not low, ρ ≤ v(G″)^k for some k, so ρ is below the horizon, G < of(ρ), and a scale strictly between them is low (HyperfiniteLengthCategoriesPartII §§2(b) and 4(a)). Viable at G′: the guards at G, which is low as G′ is ((c)); moderate at G is moderate at G′. Offer: a winner f (§2.6(d), one-point index) and x = res ω.eval f. Comparison: for r attaining x and s attaining y, val y =ₐ ω.eval s ≤ₐ val x =ₐ ω.eval r ≤ₐ val y at G, relations at G′ holding at G (HyperfiniteLengthCategoriesPartII §2(d)). Rewards: the same site and menus.

The collection's Lean development proves (a)–(d) at the master oracle (OAI26lib, `EllipticRank/Oracle/Ops.lean`: Safe.add, Safe.smul, plus, times, either, Offers.plus, Offers.times, Offers.either, Reward.add, Reward.sub, Reward.mul_left, Reward.mul_right, Reward.const_mul, Reward.mul_const, Reward.max, Global.coarsen, Reward.coarsen; `RankCircuits/Rich/Tactic/Arithmetic.lean`; `RankCircuits/Rich/Chart.lean`: Penalty.coarsen, TwoWay.coarsen; `RankCircuits/Rich/Tactic/Refine.lean`: Low.exists_gt, Viable.refined, Viable.exists_offers, Offers.compare, Reward.refined).

*Needs:* §§1.4 and 2.5–2.7; HyperfiniteLengthCategoriesPartII 1, HyperfiniteLengthCategoriesPartII 2, HyperfiniteLengthCategoriesPartII 4 and HyperfiniteLengthCategoriesPartII 6.

**Checks.**

- *Signs, computed.* For a reward f and the global constant g = −1, g·f = −f is a penalty, as the definition of a penalty requires; and f·g with g = 1 is f. A rule letting a reward times a global g ≤ 0 stay a reward would make −f a reward for every reward f, so every reward would be two-way.
- *Coarsening to ⊥.* At the least scale ⊥, moderate means finite, tiny means infinitesimal and R_⊥ = std(ℝ) (HyperfiniteLengthCategoriesPartII §§2 and 6, Checks). So (c) says that the standard parts of a reward at G′ whose values are finite form a reward at ⊥; for a reward at G′ with an infinite value no g in R_⊥ meets the hypothesis.

### 2.9 Integrals of rewards

(a) Let μ be a slim internal finite-support measure of moderate mass on I and r : I →ᵢ Read with r(i) safe for every i in the support. Prove that blend(μ, r) is safe. For an internal m : I →ᵢ Menu, mix(μ, m) is the internal menu of the blends blend(μ, r) over the internal r with r(i) ∈ m(i) on the support. Prove that if m(i) offers x(i) at S for every i in the support, some internal p has p(i) ∈ m(i) and ω.eval p(i) =ₐ val x(i) on the support, and mix(μ, m) offers ∫ᴿ x dμ.

(b) Let μ : I → (measures on J) be internal, with every μ(i) slim of moderate mass, and let f : I → J → R_G be such that (i, j) ↦ f(i)(j) is global (respectively a reward) on I ×ᵢ J. Prove that i ↦ ∫ᴿ f(i) dμ(i) is global (respectively a reward). Prove the same for residue expectations under an internal family of probabilities with slim supports, for sums over an internal family of light sets s(i), and for sums over a G-small J.

Route. (a) Guard: when the mass is positive, mass·t.eval r(i) ≤ t.eval blend(μ, r) ≤ mass·t.eval r(j) for some i, j in the support (§1.4(e), HyperfiniteLengthCategoriesPartII §11(b)), the mass is moderate, and rule (∗) of §2.6(a) applies; mass 0 gives 0. Second clause of safety: ω.eval blend = ∫ ω.eval r(i) dμ = ∫ r(i)(w) dμ = blend(w). Offer: §2.6(d) on the testable support gives p; a member blend(μ, r) has ω.eval = ∫ ω.eval r(i) dμ ≤ₐ ∫ ω.eval p(i) dμ (HyperfiniteLengthCategoriesPartII §11(b)) =ₐ val ∫ᴿ x dμ (HyperfiniteLengthCategoriesPartII §11(d)); blend(μ, p) attains. (b) Global: ∫ of the internal approximation (HyperfiniteLengthCategoriesPartII §11(d)). Reward: the menus mix(μ(i), j ↦ m(i, j)), with m curried by transfer (HyperfiniteLengthCategories §2.5). Expectations and sums are the integrals against the probabilities, the counting measures of the light sets and the counting measure of J (HyperfiniteLengthCategoriesPartII §§11(c) and 12(a)–(b)).

The collection's Lean development proves (a)–(b) at the master oracle (OAI26lib, `EllipticRank/Oracle/Blend.lean`: safe_blend, mix, mem_mix, attain_supp, offers_mix; `EllipticRank/Oracle/Sum.lean`: Global.reval, Reward.reval, Global.rexpect, Global.sumOn, Global.sum, Reward.rexpect, Reward.sumOn, Reward.sum).

*Needs:* §§1.4 and 2.6–2.8; HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategoriesPartII 10, HyperfiniteLengthCategoriesPartII 11 and HyperfiniteLengthCategoriesPartII 12.

**Checks.**

- *A Dirac measure.* For μ = δ_a, blend(δ_a, r) = r(a), so mix(δ_a, m) = m(a), and (a) gives back that m(a) offers x(a) = ∫ᴿ x dδ_a.
- *Mass zero.* For the zero measure every blend is the zero reader, mix(0, m) = {0}, and it offers ∫ᴿ x d0 = 0.

### 2.10 Exact maxima; tangents

(a) Let J be testable, f : I → R_G a reward, and p(j, i) a relation such that (j, i) ↦ p(j, i) is an internal predicate on J ×ᵢ I and every fibre {i : p(j, i)} has an element. Prove that some internal g : J →ᵢ I has p(j, g(j)) and f(i) ≤ f(g(j)) whenever p(j, i).

(b) Prove that a reward attains its maximum on every internal predicate that has an element, and on I when I is nonempty, and that a reward is bounded above.

(c) Prove that for a global f, (a) holds for every internal type J.

(d) Let f be a reward (respectively global), J any internal type, p as in (a), and g : J → R_G with f(i) ≤ g(j) whenever p(j, i), each g(j) being f(i) for some i with p(j, i). Prove that g is a reward (respectively global).

(e) Prove that for a testable I, a nonempty J and f : I → J → R_G jointly a reward on I ×ᵢ J, some internal t : I →ᵢ J has f(i)(y) ≤ f(i)(t(i)) for all i and y. Prove that for any I and J, if h : I → J → R_G is jointly a reward, h(i)(j) ≤ g(i) and each g(i) is attained, then g is a reward.

(f) *Tangents.* Let f be a reward, a ≤ b in R_G with f(i) ∈ [a, b] for all i, and φ, s : R_G → R_G with s ≥ 0 on [a, b], φ(x) + s(x)(y − x) ≤ φ(y) for x, y ∈ [a, b], and t ↦ φ(mesh(a, b)(t)), t ↦ s(mesh(a, b)(t)) legal (HyperfiniteLengthCategoriesPartII §9(b)). Prove that φ ∘ f is a reward. Prove that for a nonnegative reward f and n ∈ ℕ, fⁿ is a reward, and for a two-way f and even n, fⁿ is a reward.

(g) *Square roots.* Prove that for a reward f ≤ 0, i ↦ −√(−f(i)) is a reward, and for a penalty f ≥ 0, √f is a penalty.

Route. (a) Transfer curries p to an internal q : J →ᵢ IPred(I) (HyperfiniteLengthCategories §§2.5 and 3.6); the pools pool(j) = ∪_(i ∈ q(j)) m(i) are internal menus, viable by §2.6(b); §2.6(d) gives a winner selector s; transfer and choice give an internal g with g(j) ∈ q(j) and s(pool(j)) ∈ m(g(j)). For i ∈ q(j), val f(i) =ₐ (attaining member of m(i)) ≤ₐ ω.eval s(pool(j)) ≤ₐ val f(g(j)), so f(i) ≤ f(g(j)) (HyperfiniteLengthCategoriesPartII §6(a)). (b) (a) with J one point; bounded: the maximum, or I is empty. (c) An internal approximation r has r(i) ≤ H, as val f(i) is moderate and v(G) is below the horizon; §1.3(a) transferred with ε = 1/H gives an internal near-maximiser in every fibre, and 1/H is tiny. (d) The pools offer g(j); global: (c) and pullback. (e) (a) and (d) with the fibres {z ∈ I ×ᵢ J : first coordinate i}. (f) φ(f(i)) is the maximum over mesh points t of φ(m_t) + s(m_t)(f(i) − m_t), m_t = mesh(a, b)(t): it is at most φ(f(i)) by the tangent inequality, with equality at a mesh point of value f(i), the mesh being onto [a, b]. The inner family is a reward on I ×ᵢ mesh by §§2.7 and 2.8(b): a global φ(m_t), plus a global s(m_t) ≥ 0 times the reward f(i), minus the global s(m_t)·m_t, legal families on the testable mesh being global. Then (e). Powers: n = 0 is a constant. For n + 1 take a = 0, b = max(c, 0) for an upper bound c of f ((b)), φ(x) = x^(n+1) and s(x) = (n + 1)xⁿ. The tangent inequality x^(n+1) + (n + 1)xⁿ(y − x) ≤ y^(n+1) for x, y ≥ 0 is Mathlib `pow_add_mul_le_add_pow` in the ordered field R_G, applied to x ≥ 0 and y − x with exponent n + 1, whose hypothesis 2x + (y − x) = x + y ≥ 0 holds; s ≥ 0 on [0, max(c, 0)], and φ and s composed with the mesh are legal as powers and multiples of the legal mesh (HyperfiniteLengthCategoriesPartII §§7(c) and 9(b)). Even n: |f| is a nonnegative reward (§2.8(b)) and fⁿ = |f|ⁿ. (g) The route is an outline of the collection's steps. Empty I, or G not low (f global, §2.7(b)): clear. Otherwise take a low G′ > G and a reward g at G′ with val g =ₐ_G val f (§2.8(d)), a maximum g(j) ((b)), c = max(g(j), 0) and e = res_G′(−1/v(G′)) < 0, both with values tiny at G (as f(j) ≤ 0 and G < G′). Then z = g − c + e is a reward at G′ with val z =ₐ_G val f and res_G′(−v(G′)) ≤ z ≤ e. There (f) applies with φ(x) = −√(−x) and s(x) = 1/(2√(−x)): for u = √(−x) > 0 and w = √(−y), its tangent inequality is (u − w)² ≥ 0. Coarsen −√(−z) by §2.8(c), √ respecting =ₐ_G (HyperfiniteLengthCategoriesPartII §6(b)–(c)). Penalties: −f.

The collection's Lean development proves (a)–(g) at the master oracle (OAI26lib, `EllipticRank/Oracle/Maximize.lean`: curry_pred, pool, mem_pool, viable_pool, offers_pool, Reward.maximize, Reward.exists_maxOn, Reward.exists_max, Global.maximize, Reward.of_max, Global.of_max; `RankCircuits/Rich/Optimization.lean`: Reward.which_max, Reward.is_max; `RankCircuits/Rich/Tactic/Convex.lean`; `RankCircuits/Rich/Tactic/Sqrt.lean`). Clauses (a), (b), (d), (e) and (g) are the collection's own. Clause (c) is the near-maximum of an internal function on internal fibres, as in §1.3(b), read in R_G. Clause (f) specialises Bernoulli's inequality. M2 compares as follows (OAI26TSF, the second paragraph after Definition 7.8, p. 132): internal choice gives maximisers of legal scalar families, up to negligible error, simultaneously on the nonempty fibres of an internal partition. Here (c) gives the same for global families on any internal family of nonempty internal fibres, a maximiser of the representatives up to a tiny error being an exact maximiser in R_G, and (a) gives exact maxima of rewards, which are global only over testable types or when G is not low (§2.7(b)), on fibres indexed by a testable type, attained by an internal selector.

*Needs:* §§1.3 and 2.6–2.8; HyperfiniteLengthCategories 2.5 and HyperfiniteLengthCategories 3.6; HyperfiniteLengthCategoriesPartII 2, HyperfiniteLengthCategoriesPartII 6, HyperfiniteLengthCategoriesPartII 7 and HyperfiniteLengthCategoriesPartII 9; Mathlib `pow_add_mul_le_add_pow`.

**Checks.**

- *A tangent, and a wrong slope.* For φ(x) = x² and s(x) = 2x on [0, b], φ(x) + s(x)(y − x) = 2xy − x² ≤ y², which is (y − x)² ≥ 0. With the slope s(x) = x instead, x = 2 and y = 1 give 4 + 2·(−1) = 2 > 1 = φ(y), so the hypothesis of (f) fails and (f) does not apply.
- *The square-root tangent, computed.* For φ(x) = −√(−x) and s(x) = 1/(2√(−x)), at x = −4 and y = −1: φ(x) + s(x)(y − x) = −2 + (1/4)·3 = −1.25 ≤ −1 = φ(y). At x = 0 the slope is undefined, which is why the route of (g) moves the family below e < 0.
- *The empty fibre.* If some fibre {i : p(j, i)} is empty, no g with p(j, g(j)) exists; the hypothesis of (a) excludes this.

### Examples

- At a scale that is not low, every safe reader is constant, every reward is global (§2.7(b)), and §2.10(c) gives the conclusion of §2.10(a) for every internal J.
- If ready fails, for the fallback of §1.3(c) as ω, offers are read at the empty world, and §2.6(c) selects winners of all viable menus at once.

### Dependencies

2.5 needs 1.1–1.3 and HyperfiniteLengthCategoriesPartII 1, HyperfiniteLengthCategoriesPartII 2 and HyperfiniteLengthCategoriesPartII 6. 2.6 needs 1.1–1.4, 2.5 and HyperfiniteLengthCategoriesPartII 1, HyperfiniteLengthCategoriesPartII 2 and HyperfiniteLengthCategoriesPartII 6. 2.7 needs 1.4, 2.5, 2.6, HyperfiniteLengthCategories 3.6, HyperfiniteLengthCategories 4.9 and HyperfiniteLengthCategories 4.10, and HyperfiniteLengthCategoriesPartII 1, HyperfiniteLengthCategoriesPartII 2, HyperfiniteLengthCategoriesPartII 6 and HyperfiniteLengthCategoriesPartII 7. 2.8 needs 1.4, 2.5–2.7 and HyperfiniteLengthCategoriesPartII 1, HyperfiniteLengthCategoriesPartII 2, HyperfiniteLengthCategoriesPartII 4 and HyperfiniteLengthCategoriesPartII 6. 2.9 needs 1.4, 2.6–2.8, HyperfiniteLengthCategories 2.5, and HyperfiniteLengthCategoriesPartII 10, HyperfiniteLengthCategoriesPartII 11 and HyperfiniteLengthCategoriesPartII 12. 2.10 needs 1.3, 2.6–2.8, HyperfiniteLengthCategories 2.5 and HyperfiniteLengthCategories 3.6, and HyperfiniteLengthCategoriesPartII 2, HyperfiniteLengthCategoriesPartII 6, HyperfiniteLengthCategoriesPartII 7 and HyperfiniteLengthCategoriesPartII 9.

## Layer 3: Petit and rich families

Index types in this layer are internal types; they need not be testable, and from 3.12 on they are of the probes' level. Petit families are the legal families that factor through a probe (3.11); rich families are legal families that pass a further test given by a rich law (3.12). Token racks present a family of types by one internal type of tokens, which turns optimisation over the types into optimisation over tokens (3.13). Wealth and full stock are hypotheses on a length category that make its zones and subobjects rich and stocked (3.14).

### 3.11 Kernels; knotted, petit and boxed families; contexts; integrals over varying domains

(a) A relation R on an internal type I *holds on a kernel* if some probe P and internal r : I →ᵢ P have R(i, j) whenever r(i) = r(j). A family x (x(i) ∈ α(i), the α(i) having laws in one space) is *knotted* if "x(i) and x(j) are equal, their types included" holds on a kernel, and *petit* if it is moreover legal. Prove:

- relations on a kernel are closed under weakening, pullback along internal maps and conjunction; f(i) = f(j) holds on a kernel for an internal f into a testable type, and so does every relation true everywhere; if R holds on a kernel on ISub(q) and on ISub(¬q) for an internal predicate q, it holds on a kernel; if R holds on a kernel, some probe P and internal u : P →ᵢ I and r : I →ᵢ P have R(u(r(i)), i) for all i;
- on a testable I every family is knotted and every legal family petit;
- petit families pull back along internal maps; valued in one type, they are y ∘ r with r internal into a probe and y legal on it; valued in an internal type, they are internal; valued in R_G, they are global; and they are petit when petit on ISub(q) and ISub(¬q);
- legality splits along ISub(q) and ISub(¬q) likewise, and so do, for a family on I, being internal (into one internal type), boxed, an internal predicate, global, a reward, a penalty and two-way;
- a predicate is petit exactly when it is an internal predicate.

(b) A family x(i) ∈ D(i) of elements of internal types is *boxed* if i ↦ box(x(i)) is internal (HyperfiniteLengthCategories §3.6(d)). Prove that then D is internal and x is the evaluation of an internal section; that boxed families are legal and pull back; that on a testable I legal families are boxed; that a family in one internal type is boxed exactly when it is internal; that a petit x with knotted D is boxed; and that a boxed x with knotted D and every D(i) testable is petit.

(c) *Contexts.* For an internal D, Extend(D) is the internal type of the internal dependent pairs (i, k) with k ∈ D(i), with the maps index, slot and pairing. Prove:

- a statement for all i and k ∈ D(i) is one for all points of Extend(D), and families of statements curry along it; Extend(D) is testable if I and every D(i) are;
- for internal E and f(i) : D(i) → E(i), if j ↦ f(r(j))(k(j)) is boxed for every internal r and boxed k, then i ↦ pack(f(i)) is boxed (HyperfiniteLengthCategories §4.12(a));
- equality of two boxed families is an internal predicate; internal predicates are closed under ¬, ∧, ∨, → and ↔, and under ∃ and ∀ over D(i) under the same reindexing hypothesis;
- families read by ★ from internal models are internal or boxed (HyperfiniteLengthCategories §4.11(a)).

(d) Prove that two families given on ISub(q) and on ISub(¬q) are the restrictions of one family on I.

(e) *Integrals over varying domains.* Let D be internal, μ a boxed family of slim measures μ(i) of moderate mass on D(i), and f(i) : D(i) → R_G such that j ↦ f(r(j))(k(j)) is global (respectively a reward, a penalty, two-way) for every internal r : J → I and boxed k(j) ∈ D(r(j)). Prove that i ↦ ∫ᴿ f(i) dμ(i) is global (respectively a reward, a penalty, two-way), and likewise for residue expectations under a boxed family of probabilities with slim supports, for sums over a boxed family of light sets and for sums over G-small D(i).

(f) *Masks.* Prove that for μ of moderate mass, ∫ᴿ f dμ depends only on the values of f on the support of μ. Let D and μ be petit, every μ(i) slim of moderate mass, and j ↦ f(r(j))(k(j)) global (respectively a reward, a penalty, two-way) for every internal r : J → I and petit k(j) ∈ D(r(j)). Prove that i ↦ ∫ᴿ f(i) dμ(i) is global (respectively a reward, a penalty, two-way).

API:

- Kernels give the factorisation of the last item of the first bullet of (a): this is how a petit family is moved to a probe, where legality is internality.
- Boxed families are the evaluations of internal sections; contexts turn statements over varying domains into statements over one internal type.

Route. (a) Conjunction: the internal pair map into the product of the two probes, which is testable (HyperfiniteLengthCategories §3.8(c)). Splitting: the internal sum of the two probes, testable since its internal cardinality is the sum, with i ↦ (left, r(i)) on q and (right, r′(i)) off q. Factoring: the internal subtype of the range of r as probe, with u a chosen preimage (transfer of choice). Testable targets: the retract of HyperfiniteLengthCategories §3.8(d). Petit families: y = x ∘ u is legal on the probe; internal and global: a legal family on a probe is internal (HyperfiniteLengthCategories §4.10(c)), respectively global (§2.7(a)); predicates: an internal predicate splits along itself, and a legal predicate on a probe is internal; legality splits by locality (HyperfiniteLengthCategories §4.9(a)). Splitting of rewards and of global families: if q holds everywhere, or nowhere, pull the restriction back along the internal inverse of the inclusion of ISub(q), respectively ISub(¬q); otherwise choose, by transfer, internal a : I → ISub(q) and b : I → ISub(¬q) that fix the points of q, respectively of ¬q; x is then x ∘ a on q and x ∘ b off q, a definition by cases of two pullbacks (§2.7(a)–(b)); penalties through −x; internal maps likewise, boxed families through their boxes, predicates through their truth values. (b) HyperfiniteLengthCategories §§3.6(d), 4.10(c) and 4.12(c). A petit x with knotted D: the boxes form a petit family in Dyn, hence internal. A boxed x with D factored through a probe P: i ↦ (r(i), x(i)) is internal into Extend(D ∘ u), which is testable, and this gives the kernel. (c) The route is an outline of the collection's steps. Index, slot and pairing are ★ of the projections and of the pairing of dependent pairs, inverse to each other by transfer; the rule for ∀ and currying follow; testability by HyperfiniteLengthCategories §3.8(c). Packing: the hypothesis at r = index and k = slot gives an internal a on Extend(D) with a(i, k) = box(f(i)(k)); transfer and choice give an internal family of boxes of internal maps g(i) with box(g(i)(k)) = a(i, k), so g(i) acts as f(i) and is pack(f(i)) (HyperfiniteLengthCategories §4.12(a)). Equality: box is injective (HyperfiniteLengthCategories §3.6(d)). Connectives: an internal predicate is petit ((a)), truth functions are legal (HyperfiniteLengthCategories §4.11(b)), and a petit predicate is internal ((a)). ∃: the hypothesis on Extend(D) gives an internal q with p(i, k) exactly when (i, k) ∈ q, and ★ of the quantifier over the fibre is internal; ∀ as ¬∃¬. Reading by ★: the reading maps act classwise on internal families of models (HyperfiniteLengthCategories §§2.4(b) and 2.5(e)). (d) Definition by cases. (e) The route is an outline of the collection's steps: the joint family on Extend(D) ((c)). Global: the integrals, along the internal sections of μ ((b)), of an internal approximation on Extend(D) (HyperfiniteLengthCategoriesPartII §11(d)). Rewards: the menus mix(μ(i), k ↦ m(i, k)) of §2.9(a), with m internal on Extend(D). Penalties through −f, as ∫ᴿ(−f) = −∫ᴿ f for legal f (HyperfiniteLengthCategoriesPartII §11(e)). Expectations and sums through the boxed families of their measures. (f) The route is an outline of the collection's steps. ∫ᴿ is defined through a chosen approximation on the support (HyperfiniteLengthCategoriesPartII §11(c)); replace f(i) by its restriction to the support of μ(i), extended by 0. For internal r and boxed k, split J along the internal predicate "k(j) lies in the support of μ(r(j))" ((a)). On it the index into the supports, testable types forming a knotted family, is petit ((b)), and the hypothesis applies; off it the family is 0. Then (e).

The collection's Lean development proves (a)–(f) at the master oracle (OAI26lib, `RankCircuits/Rich/Petit.lean`: OnKernel, Petit, OnKernel.mp, OnKernel.pull, OnKernel.test, OnKernel.all, OnKernel.and, OnKernel.factor, Legal.petit, Petit.pull, Petit.factor, Petit.internal; `RankCircuits/Rich/Space.lean`: otherSide, Legal.split, OnKernel.split, Petit.split; `RankCircuits/Rich/Tactic/Knotted.lean`; `RankCircuits/Rich/Tactic/Small.lean`; `EllipticRank/Oracle/Context.lean`: Boxed, Extend; `EllipticRank/Oracle/AutoInt.lean`; `RankCircuits/Rich/Tactic/Internal.lean`; `RankCircuits/Rich/Tactic/Primitives.lean`; `RankCircuits/Rich/Tactic/Split.lean`; `RankCircuits/Rich/Glue.lean`: reunite; `RankCircuits/Rich/Tactic/Sums.lean`; `RankCircuits/Rich/Mask.lean`).

*Needs:* §§2.5 and 2.7–2.9; HyperfiniteLengthCategories 2.4, HyperfiniteLengthCategories 2.5, HyperfiniteLengthCategories 3.6, HyperfiniteLengthCategories 3.8, HyperfiniteLengthCategories 4.9, HyperfiniteLengthCategories 4.10, HyperfiniteLengthCategories 4.11 and HyperfiniteLengthCategories 4.12; HyperfiniteLengthCategoriesPartII 10, HyperfiniteLengthCategoriesPartII 11 and HyperfiniteLengthCategoriesPartII 12.

**Checks.**

- *Internal does not imply petit.* Let I be the internal type of the naturals below H^H, lifted to the probes' level; it is internally finite and not testable (HyperfiniteLengthCategories §3.8, Check). The identity family i ↦ i is internal, hence legal, but not knotted: a kernel would be an internal r : I →ᵢ P with r(i) = r(j) only for i = j, so |I|ₕ ≤ |P|ₕ ≤ H^n for some standard n, while |I|ₕ = H^H. On a testable I the same family is petit by (a).
- *Masks, computed.* For μ = δ_a, ∫ᴿ f dμ = f(a), which depends only on f at the support {a}, as (f) says.

### 3.12 Rich spaces, rich laws, rich families

Index types are internal types of the probes' level; they need not be testable.

(a) A *rich space* U is a type |U| with a property "live" of families x : I → |U| that is preserved by pullback along internal maps and holds for x when it holds for the restrictions of x to ISub(q) and to ISub(¬q), for an internal predicate q. A *rich law* of α in U is a map mark : α → |U|. A family x (x(i) ∈ α(i), with laws in one space and rich laws in U) is *rich* if it is legal and i ↦ mark(x(i)) is live. Prove that rich families pull back along internal maps and are rich when rich on ISub(q) and ISub(¬q).

(b) Prove: the product U × V is live componentwise; pairs of rich families are rich, and so are the components of a rich family of pairs. A subtype carries the rich law of its values, and x is rich exactly when its values are. The *tuple space* of U has as carrier the pairs (D, φ) of an internal type D and φ : D → |U|; a family is live if the D(i) form a petit family and, for every internal r : J → I and petit k(j) ∈ D(r(j)), j ↦ φ_(r(j))(k(j)) is live. Dependent functions x(i) on D(i) carry this rich law; x is rich if D is petit and every such reindexed evaluation is rich, and then x(i)(k(i)) is rich for petit k.

(c) A family of maps f(i) : α(i) → β(i) *sends rich to rich* if j ↦ f(r(j))(x(j)) is rich for every internal r : J → I and rich x.

Route. (a) Locality (HyperfiniteLengthCategories §4.9(a)) for legality, the axioms for liveness. (b) Splitting the tuple space: for internal r : J → I, the internal predicate q ∘ r splits J, and the restrictions of r map into ISub(q) and ISub(¬q); legality of tuples: a plot over a probe evaluated at a legal argument is a reindexed evaluation at a petit argument (§3.11(a)).

The collection's Lean development proves (a)–(c) (OAI26lib, `RankCircuits/Rich/Space.lean`: RSpace, RLaw, Richly, Richly.pull, Richly.split, RLaw.pull; `RankCircuits/Rich/Supply.lean`: RSpace.prod, SendsRich; `RankCircuits/Rich/Tuple.lean`: RSpace.tuple; `RankCircuits/Rich/Tactic/Families.lean`; `RankCircuits/Rich/Tactic/Split.lean`). The axioms are those of the spaces of HyperfiniteLengthCategories §4.9(a), with arbitrary internal index types of the probes' level in place of probes. M2 allows internally finite index sets whose size has its logarithm in a given additive initial segment of the internal reals containing log G (OAI26TSF, Definition 7.10, p. 132); here, besides the legal families of HyperfiniteLengthCategories §4.9 over probes, petit and rich families are indexed by internal types of the probes' level that need not be testable.

*Needs:* §3.11; HyperfiniteLengthCategories 4.9.

**Checks.**

- *The trivial rich space.* On the rich space with one point in which every family is live, a family is rich exactly when it is legal. A rich space whose liveness is preserved by pullback but not by splitting (say "the family is constant" on a nonempty probe) is excluded by the second axiom: a family constant on ISub(q) and on ISub(¬q) with two values is not constant.

### 3.13 Token racks; optimisation over stocked families

Let α(i) (i ∈ I) carry laws and rich laws.

(a) A *token rack* for α is a nonempty internal type T of the probes' level with surjections get(i) : T → α(i) such that j ↦ get(f(j))(t(j)) is rich for all internal f : J → I and t : J → T; α is *stocked* if it has a token rack. A *token mint* is a token rack such that every rich family x(j) ∈ α(f(j)), with f internal, is j ↦ get(f(j))(t(j)) for some internal t : J → T; α is *minted* if it has one. Prove:

- minted families are stocked; both properties pull back along internal maps; for a testable I, α is minted (stocked) if α ∘ r is for every probe P and internal r : P → I; get is legal; each α(i) of a stocked family is nonempty;
- images of stocked families under surjective families of maps that send rich to rich are stocked, and minted under the same maps if every rich family of the image along an internal map lifts to a rich family; a retract of a minted family (f, g sending rich to rich, f ∘ g = id) is minted; products of minted (stocked) families are minted (stocked).

(b) A payoff f(i) : α(i) → R_G is *reward-like* if j ↦ f(u(j))(x(j)) is a reward for every internal u : J → I and rich x(j) ∈ α(u(j)), and *penalty-like* if the same families are penalties.

(c) Prove that for a testable I, a stocked α and a reward-like f, some legal x(i) ∈ α(i) has f(i)(y) ≤ f(i)(x(i)) for all i and y ∈ α(i); for penalty-like f, minima likewise.

(d) Prove that for I of the probes' level, a stocked α, a reward-like f and g : I → R_G with f(i)(y) ≤ g(i) and g(i) attained, g is a reward; with a penalty-like f, g ≤ f(i)(y) and g(i) attained, g is a penalty.

Route. (a) Pullbacks and images: compose get; products: tokens in T ×ᵢ T′; minted products: lift the components; testable I: the retract of HyperfiniteLengthCategories §3.8(d). (c) Take a probe P with internal r : P → I and u : I → P, r(u(i)) = i. Then (p, t) ↦ f(r(p))(get(r(p))(t)) is a reward on P ×ᵢ T, by reward-likeness along the internal p ↦ r(p) and the rich token family. §2.10(e) gives an internal t* : P →ᵢ T, and x(i) = get(i)(t*(u(i))) is legal. Each y is get(i)(w) for some w, and f(i)(get(i)(w)) ≤ f(i)(x(i)). Minima: −f. (d) §2.10(e) on I ×ᵢ T, with surjectivity of get.

The collection's Lean development proves (a)–(d) at the master oracle (OAI26lib, `RankCircuits/Rich/Tokens.lean`: TokenRack, Stocked, TokenMint, Minted, Minted.stocked, TokenRack.pull, Stocked.pull, TokenMint.pull, Minted.pull, Minted.of_probe; `RankCircuits/Rich/Supply.lean`; `RankCircuits/Rich/Optimization.lean`: RewardOn, PenaltyOn, Stocked.max, Stocked.min, Stocked.reward, Stocked.penalty). They are the collection's own.

*Needs:* §§2.10, 3.11 and 3.12; HyperfiniteLengthCategories 3.8.

**Checks.**

- *An empty type is not stocked.* If some α(i) is empty, no surjection from a nonempty T onto it exists, so α is not stocked, and (c) indeed has no x(i) ∈ α(i).
- *A rack, and when it is a mint.* For a nonempty index type I and one nonempty internal type A of the probes' level, let α(i) = A for every i, with its law as an internal type and the rich law into the trivial rich space. Then T = A and get(i) the identity form a token rack, since j ↦ t(j) is internal for internal t, hence legal and rich. The rack is a mint exactly when every legal family into A over every internal J of the probes' level is internal (for the forward direction take f constant at one point of I), which HyperfiniteLengthCategories §4.10(c) gives on testable J only. Both nonemptiness hypotheses are needed: for A empty, T = A is no rack, as (a) asks T nonempty; for I empty, the only internal maps into I have empty domain, so every rack is a mint whatever the legal families into A are.

### 3.14 Wealth and full stock

Let C be a length category at G with signature kx and predicate O (HyperfiniteLengthCategoriesPartIII §4).

(a) C has *wealth* if, for internal types I, J of the probes' level, families A of wires and families x of zones of the A(i), the following hold:

- (pull) if A is petit and O(x), then O(x ∘ f) for every internal f : J → I;
- (split) if A is petit and O holds on ISub(q) and on ISub(¬q), then O(x);
- (probe) over a probe with A legal, O(x) holds exactly when x is legal;
- (length) for a probe P, internal g : I → P, legal a : P → wires and zones x(i) of a(g(i)) with O(x), i ↦ dim x(i) is two-way;
- (prod) with g, legal a, b and O(x), O(y): O(i ↦ x(i) × y(i));
- (image and kernel) with g, legal a, b and a legal family of arrows f(p) : a(p) → b(p), O(x) gives O of the images of the x(i) under f(g(i)) and O of their kernels;
- (product) for a probe P, a legal family of G-small index types D(p), legal wires a(p, k) and internal g : I → P: if j ↦ x(u(j), k(j)) satisfies O for every internal u : J → I and boxed k, then O(i ↦ Π_k x(i, k)).

(b) The *zone space* of C has as carrier the pairs (wire, zone of it); a family is live if its wires are petit and, when C has wealth, O holds. Zones carry this rich law, and subobjects carry it through their zones. Prove that if C has wealth, a family of zones is rich exactly when its wires are petit and O holds, and that a family of subobjects is rich exactly when its zones are.

(c) C has *full stock* if it has wealth and, for every probe P and legal family X of objects on P, the subobjects of the X(p) form a minted family. Prove that then, for a testable I and a legal X, the subobjects of the X(i) form a minted, hence stocked, family.

Route. (b) (pull) and (split) with §3.11(a) give the axioms of a rich space; legality over probes by (probe) and locality. (c) §3.13(a) for testable I.

The collection's Lean development states (a) and proves (b)–(c) at the master oracle (OAI26lib, `RankCircuits/Rich/Wealth.lean`: Wealth, rzoneSpace, rich_zone_iff, rich_sub_iff, FullStock, minted_sub, stocked_sub; the predicate (O) is rplot of `RankCircuits/HX/Basic.lean`). Wealth and full stock are hypotheses on a length category; no statement of this roadmap asserts them of a given one.

*Needs:* §§2.5 and 3.11–3.13; HyperfiniteLengthCategoriesPartIII 4.

**Checks.**

- *Wealth with the default predicate.* For O the default predicate, true of every family (HyperfiniteLengthCategoriesPartIII §4), (probe) says that every family of zones of a legal family of wires over a probe is legal, and (length) that the dimensions of every such family over every internal I of the probes' level, factored through a probe, are two-way. So wealth is a real condition on C and on O, not a consequence of the axioms of a length category.
- *Full stock and optimisation.* With full stock and a testable I, §3.13(c) applies to the subobjects of a legal family X(i) of objects and to any reward-like payoff on them, which is the optimisation over a type that is not internal named in the overview.

### Examples

- For a testable index type, petit, legal and boxed families coincide with the internal families valued in one internal type (§§3.11(a)–(b)), and rich families over it are the legal families whose marks are live.
- In a length category with full stock, every reward-like payoff on subobjects has a legal maximiser on every legal family of objects over a testable type (§§3.13(c) and 3.14(c)).

### Dependencies

3.11 needs 2.5, 2.7–2.9, HyperfiniteLengthCategories 2.4, HyperfiniteLengthCategories 2.5, HyperfiniteLengthCategories 3.6, HyperfiniteLengthCategories 3.8, HyperfiniteLengthCategories 4.9, HyperfiniteLengthCategories 4.10, HyperfiniteLengthCategories 4.11 and HyperfiniteLengthCategories 4.12, and HyperfiniteLengthCategoriesPartII 10, HyperfiniteLengthCategoriesPartII 11 and HyperfiniteLengthCategoriesPartII 12. 3.12 needs 3.11 and HyperfiniteLengthCategories 4.9. 3.13 needs 2.10, 3.11, 3.12 and HyperfiniteLengthCategories 3.8. 3.14 needs 2.5, 3.11–3.13 and HyperfiniteLengthCategoriesPartIII 4.

## Layer 4: Richness of the operations

Index types are of the probes' level. Let C be a length category at G (HyperfiniteLengthCategoriesPartIII §4). This layer proves that the constructions of the length categories of HyperfiniteLengthCategoriesPartIII and of the flags and charts of HyperfiniteLengthCategoriesPartIV preserve richness, and that their numerical invariants of rich families are two-way.

### 4.15 Rich zones, subobjects, relations and maps

Let C have wealth; the two clauses of (b) marked as such need none.

(a) *Zones.* Let A, B be petit families of wires and f a petit family of arrows A(i) → B(i). Prove that petit families of zones are rich; that i ↦ dim U(i) is two-way for rich U; and that for rich U, V, W the families U × W, f(U), ker(U, f), U ⊓ V, U ⊔ V and where(U, f, W) are rich.

(b) *Subobjects* of a family X of objects. Prove, without wealth, that a family of subobjects is rich exactly when its zones are, and that rich zones between den and num give rich subobjects. Prove that ⊓ and ⊔ preserve richness. For petit X, prove that petit families of subobjects are rich, that the hull of a rich family of zones of the wires of X is rich, and that for rich U, V, dim U and the leakage of U at V (HyperfiniteLengthCategoriesPartIII §9(c)) are two-way.

(c) *Relations and maps.* Let X, Y, Z be petit, U, V rich families of subobjects of X, Y, and R, S rich families of relations from X to Y and from Y to Z. Prove that the push of U and the pull of V along a petit family of descending wire maps, U × V, dom R, range R, R⁻¹, vert R, ker R, R(U), the preimage of V under R, S ∘ R and the pairing of R with a rich family of relations from X to Z are rich; and that for maps f with rich graphs, f(U), f⁻¹(V), ker f and range f are rich and rank f is two-way.

(d) *Hyperfinite products, meets and joins.* For G-small index types D(i), petit wires A(i, k) and zones U(i, k) rich as a tuple (§3.12(b)), prove that Π_k U(i, k) is rich; for subobjects of petit families of objects (X(i, k) for Π, X(i) for ⋀ and ⋁), prove that Π, ⋀ and ⋁ over D(i) of a family rich as a tuple are rich.

Route. (a) Petit: factor A and U through one probe (§3.11(a)); there U is legal, so O holds by (probe); §3.14(b); pull back. dim, products, images, kernels: the wealth axioms after factoring wires and arrows through one probe. U ⊓ V = fst(ker(U × V, sub)), U ⊔ V = add(U × V) and where(U, f, W) = fst(ker(U × W, f ∘ fst − snd)) (HyperfiniteLengthCategoriesPartIII §6(b), (d)); the arrows sub, add, fst and snd of the wires A(i), B(i) form petit families: legal, and knotted because they depend on i only through the wires. (b) Through zones (HyperfiniteLengthCategoriesPartIII §9): dim U = dim U(zone) − dim den, and the leakage is dim U − dim(U ⊓ V) (§2.8(b)). (c) The route is an outline of the collection's steps: the Lean unfolds each construction of HyperfiniteLengthCategoriesPartIII §§10–12 into products, images, kernels, meets and joins of zones and subobjects and applies (a)–(b). (d) The route is an outline of the collection's steps. A(i), U(i) are legal, so Π is the product zone (HyperfiniteLengthCategoriesPartIII §15(a)); factor D and A through one probe (§3.11(a)) and apply the (product) axiom. Its hypothesis holds because a boxed index into the G-small D(i), a knotted family of testable types, is petit (§3.11(b)), and a family rich as a tuple is rich when evaluated at a petit index (§3.12(b)). Π, ⋀ and ⋁ of subobjects are the hull of the product zone, the preimage of Π under the diagonal and the image of Π under the codiagonal (HyperfiniteLengthCategoriesPartIII §§15(d)–(e) and 16(d)); then (a)–(c).

The collection's Lean development proves (a)–(d) at the master oracle (OAI26lib, `RankCircuits/Rich/Zone.lean`, `RankCircuits/Rich/Image.lean`, `RankCircuits/Rich/Meet.lean`, `RankCircuits/Rich/Join.lean`).

*Needs:* §§2.8 and 3.11–3.14; HyperfiniteLengthCategoriesPartIII 6, HyperfiniteLengthCategoriesPartIII 9, HyperfiniteLengthCategoriesPartIII 10, HyperfiniteLengthCategoriesPartIII 11, HyperfiniteLengthCategoriesPartIII 12, HyperfiniteLengthCategoriesPartIII 13, HyperfiniteLengthCategoriesPartIII 14, HyperfiniteLengthCategoriesPartIII 15 and HyperfiniteLengthCategoriesPartIII 16.

**Checks.**

- *The zero arrow.* For the zero arrows A(i) → B(i), a petit family since it depends on i only through the wires, the axiom (Z) of HyperfiniteLengthCategoriesPartIII §4 gives f(U) = ⊥ and ker(U, f) = U. Both are rich, as (a) says: the first is a petit family, the second is U.
- *Leakage at itself.* For rich U, the leakage of U at U is dim U − dim(U ⊓ U) = 0, and the two-way family 0 is what (b) gives.

### 4.16 Rich flags

The routes of this section are outlines of the collection's steps.

(a) The *flag space* of C has as carrier the pairs (V, X) of an object and a flag of V. A family is live if the objects are petit, the cut functions t ↦ cut_t(X(i)) are rich in the tuple space of the zone space over ℝˢ (§3.12(b)), and X(i) lies on s(i) for some petit family of grains s (HyperfiniteLengthCategoriesPartIV §2). Prove: cuts at petit thresholds are rich; a family with petit objects, petit grains and rich cuts is rich, also for flags made from grained cut functions; if C has wealth, petit flags of petit objects are rich; two rich families have a common petit family of grains; and the flags of a rich family have one common box b ≥ 0, which is moderate.

(b) Prove that the following are rich: zips of rich flags under families of maps of subobjects that send rich pairs to rich (target objects petit); images of rich flags under cut maps that send rich to rich (target objects petit); box maps of rich flags under families of monotone legal maps of subobjects that send rich to rich, with petit moderate bounds (target objects petit), when the target category has wealth; and, when C has wealth, x ⊓ y, x ⊔ y, indicator flags of rich subobjects, spans over G-small nonempty D(i) with petit moderate weights and a rich subobject family of join ⊤ (objects petit in both), combinations with a petit family of combining functions, x + y, rescorings by petit monotone moderate-preserving functions, shifts and scalings by a petit moderate a, segments with a petit parameter, and clamps and clips with petit moderate bounds.

(c) *Lifts*, both categories having wealth. Let x, z be rich and f(i) a function on pairs of subobjects such that j ↦ f(r(j))(u(j), y(j)) is a reward for every internal r and rich u, y, and such that i ↦ f(i)(⊤, ⊤) and i ↦ f(i)(⊥, ⊥) are two-way. Prove that the two-flag layer lift i ↦ cross(x(i), z(i), f(i)) (HyperfiniteLengthCategoriesPartIV §6(a)) is a reward; likewise for penalties, and, for two-way f, without the hypothesis on f(⊤, ⊤) and f(⊥, ⊥). Prove that lift(x(i), g(i)) is a reward (a penalty) for reward-like (penalty-like) g with g(⊤), g(⊥) two-way, and two-way for two-way g.

(d) For rich flags, C having wealth, prove that the trace, over, d₁, the leak along maps with rich graphs, the moment at rich subobjects, and the pairing are two-way.

Route. (a) The definitions; a family with petit objects, petit grains and rich cuts is legal by the criterion of HyperfiniteLengthCategoriesPartIV §2(b). Petit flags: factor objects and flags through one probe (§3.11(a)), where the family has legal grains (HyperfiniteLengthCategoriesPartIV §2(b)) and its cuts at petit thresholds are petit, hence rich (§4.15(b)). Common grains: unions (HyperfiniteLengthCategoriesPartIV §1). The box: factor the grains through a probe (§3.11(a)) and bound max(−lo, hi) by HyperfiniteLengthCategoriesPartII §8(c). (b) Take a common petit grain; each operation's cut at t is written through cuts of x and y by meets, joins, images and hyperfinite joins (HyperfiniteLengthCategoriesPartIV §§3–4); then 4.15. (c) With a common moderate box b, cross(x, z, f) = res(−b)·f(⊤, ⊤) − res(b)·f(⊥, ⊥) + ∫ᴿ of t ↦ f(cut_t x, cut_t z) against line(−b, b) (HyperfiniteLengthCategoriesPartIV §5(b)), the mesh measure of step 1/H on (−b, b], by the formula for cross of HyperfiniteLengthCategoriesPartIV §6(a) on the interval (−b, b] and the integral over (−b, b] of HyperfiniteLengthCategoriesPartIV §5(e); then §§2.8(b) and 3.11(f), cuts at petit thresholds being rich. (d) HyperfiniteLengthCategoriesPartIV §§7 and 10(c) define these as lifts and two-flag lifts of dim, of the leakage and of the moment; (c) with 4.15.

The collection's Lean development proves (a)–(d) at the master oracle (OAI26lib, `RankCircuits/Rich/Flag.lean`, `RankCircuits/Rich/Zip.lean`, `RankCircuits/Rich/Cone.lean`, `RankCircuits/Rich/Lift.lean`: reward_cross, penalty_cross, twoway_cross, reward_lift; `RankCircuits/Rich/Pair.lean`: twoway_tr, twoway_over, twoway_d₁, twoway_leak, twoway_moment, twoway_pair).

*Needs:* §§2.8–2.10, 3.11–3.14 and 4.15; HyperfiniteLengthCategoriesPartII 8; HyperfiniteLengthCategoriesPartIV 1, HyperfiniteLengthCategoriesPartIV 2, HyperfiniteLengthCategoriesPartIV 3, HyperfiniteLengthCategoriesPartIV 4, HyperfiniteLengthCategoriesPartIV 5, HyperfiniteLengthCategoriesPartIV 6, HyperfiniteLengthCategoriesPartIV 7 and HyperfiniteLengthCategoriesPartIV 10.

**Checks.**

- *d₁ of a flag with itself.* d₁(x, x) = over(x, x) + over(x, x) = 0, as the leakage D(X_t, X_t) vanishes (HyperfiniteLengthCategoriesPartIII §8(a)); the two-way family 0 is what (d) gives.

### 4.17 Rich chart points

Let g be a scale and v(i) charts of C at g (HyperfiniteLengthCategoriesPartIV §12(b); every chart carries g ≤ G).

(a) A family p(i) of points of v(i) is *lively* if the charts are petit, if C has wealth then p(i) is the point shown by X(i) for a rich family X of flags fitting g, and if C has no wealth then p is petit. The *chart space* has as carrier the pairs (chart, point), and its live families are the lively ones. Prove that liveliness is preserved by pullback and splitting.

(b) Prove: if C has wealth, the points of petit charts shown by a rich family of flags fitting g are rich, and every rich family of points is so shown. Petit charts with petit points give rich points; rich points are closed under +, ⊔, ⊓ and multiplication by a petit a(i) ∈ R_g; the pairing of two rich families of points is two-way (with values in R_g).

(c) Prove that for petit charts and a reward (penalty, two-way family) x : I → R_G over any internal I, i ↦ x(i)/unit(v(i)) is one; that if every x(i) is small for v(i), i ↦ read_(v(i))(x(i)) ∈ R_g is one; and that a petit family in R_g has a petit moderate family of representatives with residues equal to it.

Route. (c) x/unit = x·unit⁻¹, with unit⁻¹ petit (HyperfiniteLengthCategoriesPartIV §12(d); HyperfiniteLengthCategoriesPartII §7(c)), hence global (§3.11(a)), and positive (§2.8(b)); read is res_g of the value of x/unit, and §2.8(c) with g ≤ G applies (I empty: the empty family). (a) The route is an outline of the collection's steps: pullbacks termwise; splitting by gluing (§3.11(d)). (b) The route is an outline of the collection's steps. With wealth, petit points: over a probe (§3.11(a)) legal points are shown by legal fitting flags (HyperfiniteLengthCategoriesPartIV §13), rich by §4.16(a); the representatives combine by the rules of HyperfiniteLengthCategoriesPartIV §13(a)–(b) (sums, joins, meets, scaling and pairing of shown flags) and §§4.16 and 4.17(c). Without wealth, petit throughout (§3.11(a)).

The collection's Lean development proves (a)–(c) at the master oracle (OAI26lib, `RankCircuits/Rich/Chart.lean`: Petit.represent, Lively, rspace, rich_showFlag, and the closure lemmas of that file). Clauses (a)–(b) are the axiom (R) of the arena of views of HyperfiniteLengthCategoriesPartVI.

*Needs:* §§2.8, 3.11–3.14, 4.15 and 4.16; HyperfiniteLengthCategoriesPartII 7; HyperfiniteLengthCategoriesPartIV 12 and HyperfiniteLengthCategoriesPartIV 13.

**Checks.**

- *Unit one.* For charts with unit 1, x/unit = x and (c) returns x; read is then res_g of the representative of x, and (c) is coarsening (§2.8(c)) from G to g.
- *The empty index.* For I empty every family of points is lively and rich, and (c) holds with the empty family.

### Examples

- In a length category with wealth, let v be a petit family of charts at g and X, Y rich families of flags on their carriers fitting g. The trace tr X(i), over(X(i), Y(i)), d₁(X(i), Y(i)) and the pairing pair(X(i), Y(i)) are chart-small for v(i) (HyperfiniteLengthCategoriesPartIV §12(c)), and their readings on v(i) are two-way families in R_g, by 4.16(d) and 4.17(c).
- For a testable index type, every legal family of points of a legal family of charts is lively, and the pairing of two such families is two-way.

### Dependencies

4.15 needs 2.8, 3.11–3.14 and HyperfiniteLengthCategoriesPartIII 6, HyperfiniteLengthCategoriesPartIII 9, HyperfiniteLengthCategoriesPartIII 10, HyperfiniteLengthCategoriesPartIII 11, HyperfiniteLengthCategoriesPartIII 12, HyperfiniteLengthCategoriesPartIII 13, HyperfiniteLengthCategoriesPartIII 14, HyperfiniteLengthCategoriesPartIII 15 and HyperfiniteLengthCategoriesPartIII 16. 4.16 needs 2.8–2.10, 3.11–3.14, 4.15, HyperfiniteLengthCategoriesPartII 8, and HyperfiniteLengthCategoriesPartIV 1, HyperfiniteLengthCategoriesPartIV 2, HyperfiniteLengthCategoriesPartIV 3, HyperfiniteLengthCategoriesPartIV 4, HyperfiniteLengthCategoriesPartIV 5, HyperfiniteLengthCategoriesPartIV 6, HyperfiniteLengthCategoriesPartIV 7 and HyperfiniteLengthCategoriesPartIV 10. 4.17 needs 2.8, 3.11–3.14, 4.15, 4.16, HyperfiniteLengthCategoriesPartII 7, and HyperfiniteLengthCategoriesPartIV 12 and HyperfiniteLengthCategoriesPartIV 13.

## Downstream consumers

The planned roadmaps below cite this roadmap by the short form §n(x) of the Conventions.

- HyperfiniteLengthCategoriesPartVI takes §§4.17(a)–(b) as the axiom (R) of its arena of views, and cites §§2.5(c), 3.11(a) and 3.12(a).
- SimultaneousNearMinimizers proves that the oracle is ready; it cites 1.1 and 1.2, with §§1.1(a)–(d), 1.2(a), 1.2(c) and 1.2(d).
- GlobalAndLocalRegisters, Parts I and III–V, cite Layer 1 (§§1.1(a), 1.1(b), 1.1(d), 1.2(a), 1.2(b), 1.2(d), 1.3(d) and 1.4(a)–(e)) and §3.11(b).
- InterpolationAtRetainedPlaces, Parts I–V, cite §1.2(d), and Part II also 1.1, 1.2 and §1.1(c).
- VerticalFluxReductionPartII cites 1.1, §1.1(a), 1.3 and 1.4: forms supported on worlds and the master oracle.
- RestrictionToSynchronizedIntervals, Parts I, IV and VIII, cite §1.1(c), §1.2(d), 2.5, 2.7, 2.8, 3.11–3.14, §3.14(c) and 4.16.
- InternalWeakCurves, Parts I and II, cite 2.5, §2.8(b), 3.11–4.15 and their clauses, among them §§3.11(a), 3.11(e), 3.13(a), 3.13(c), 3.13(d), 3.14(c), 4.15(b) and 4.15(c).

Through HyperfiniteLengthCategoriesPartVI and these roadmaps, the family's arithmetic results named in the overview use this roadmap.

## Scope and ownership

This roadmap owns the selection oracle on readers of worlds: tickets, worlds, readers, forms supported on a property of worlds, internal readers, menus and fitting sets, the parameter triples with the collection's triple, low scales, thin and guarded elements, the window and the comparison Wins (1.1); observers with a fullness, nearness, the specification and the proposition ready (1.2); near-maxima of real functions, the internal selector at the empty world, the fallback, the existence of an observer with fullness ready satisfying the specification, the master oracle and sites (1.3); and the evaluation calculus of an observer with blends against slim measures (1.4). It owns rewards: safe readers, offers, rewards, penalties, two-way and global families, viable menus and winners (2.5), the selection of winners (2.6), the closure rules (2.7), the arithmetic of rewards with coarsening and refinement (2.8), integrals of rewards (2.9), and exact maxima with tangents and square roots (2.10). It owns kernels, knotted, petit and boxed families, contexts, gluing, integrals over varying domains and masks (3.11), rich spaces, laws and families (3.12), token racks and mints with optimisation over stocked families (3.13), the classes wealth and full stock of a length category (3.14), and the richness of the operations on zones, subobjects, relations, maps (4.15), flags (4.16) and chart points (4.17).

Left to named roadmaps:

- the proof that the oracle is ready, at the collection's triple, belongs to the planned roadmap SimultaneousNearMinimizers; ready is a definition here (§1.2(d)), and no statement of this roadmap assumes it;
- the arena of views on flags and flag geometry belong to HyperfiniteLengthCategoriesPartVI;
- the bounded universe, transfer and legality belong to HyperfiniteLengthCategories; scales, residue fields, extrema, meshes and residue integrals to HyperfiniteLengthCategoriesPartII; length categories, zones, subobjects, relations, maps and hyperfinite products to HyperfiniteLengthCategoriesPartIII; grains, flags, cuts, the mesh measure and the line measures, lifts, trace, distances, moments, pairings, charts and their points to HyperfiniteLengthCategoriesPartIV. This roadmap cites them, section by section, at the places named above.

Compared, not used in any route: NonstandardExtensionsAndTransfer §3.5(e), the near-maximum of one internal map in an ultrapower (compared in 1.3 and 2.10); AmenableGroups §1.3 and Tau Ceti `PositiveLinearMap.abs_apply_le_mul_norm`, the bound of a positive functional by its value at an order unit (compared in 1.4); and OAI26TSF, Definitions 7.5, 7.8 and 7.10 and Theorem 7.6 (compared in 1.2, 1.3, 2.5, 2.10 and 3.12).

When ready fails, the master oracle may be the fallback of §1.3(c), evaluation at the empty world, and every statement of Layers 2–4 holds for it. The locality of answers of the manuscript's Theorem 7.6 enters the collection only through ready, and this roadmap asserts no form of it.

This roadmap does not treat the collection's tactics; it states the rules they apply (Layers 2–4). The files `RankCircuits/Rich/Tactic/Signs.lean` (ordinary sign facts of ordered fields registered for the tactic rich), `RankCircuits/Rich/Hoist.lean`, `RankCircuits/Rich/Tactic.lean` and the tactic files Attr, Base, Congr, Match, Rich, Rules, Scope and Search of `RankCircuits/Rich/Tactic` are tactic code and are not restated.

Already in the library and cited, not restated: Mathlib's filters with proper filters, suprema of sets of reals bounded above, the real exponential with x + 1 ≤ exp x, Bernoulli's inequality in an ordered commutative semiring, the cardinality bounds for unions and images of finite sets, and evaluation at a point as a linear map.

## Exact supplier contracts

### From Mathlib

- `Mathlib/Order/Filter/Defs.lean` and `Mathlib/Order/Filter/Basic.lean`: `Filter`, `Filter.NeBot` (the neighbourhood filter of §1.2(b) and the filter of realisations of §1.4(a)).
- `Mathlib/Order/ConditionallyCompleteLattice/Basic.lean`: `exists_lt_of_lt_csSup` (for a nonempty s and b < sup s, some a ∈ s has b < a) and `le_csSup` (an element of a set bounded above is at most its supremum), for §1.3(a).
- `Mathlib/Analysis/Complex/Exponential.lean`: `Real.exp` and `Real.add_one_le_exp` (x + 1 ≤ exp x for real x), for §1.1(c)–(d); `Mathlib/Analysis/SpecialFunctions/Log/Basic.lean`: `Real.log`, transferred in §1.1(c).
- `Mathlib/Algebra/Order/Ring/Pow.lean`: `pow_add_mul_le_add_pow` (in a linearly ordered commutative semiring with ExistsAddOfLE, for 0 ≤ a and 0 ≤ 2a + b, a^n + n·a^(n−1)·b ≤ (a + b)^n), for §2.10(f).
- `Mathlib/Data/Finset/Card.lean`: `Finset.card_union_le` (#(s ∪ t) ≤ #s + #t) and `Finset.card_image_le` (#(s.image f) ≤ #s), transferred in §1.1(d).
- `Mathlib/Algebra/Module/Pi.lean`: `LinearMap.proj` (evaluation at one coordinate as a linear map), the form of §1.3(c).

### From TauCetiRoadmap.HyperfiniteLengthCategories

- §1.1(a): the alphabets Alphabet_n (tickets, 1.1).
- §§2.4–2.5: standard internal types, transfer and the quotation ★ (1.1–1.4, 2.9, 2.10, 3.11).
- §3.6: internal maps, products, predicates, subtypes, dependent pairs, Dyn and box (1.1–1.4, 2.7, 2.10, 3.11).
- §3.7(c): exp and log on ℝˢ (1.1, 1.3).
- §3.8: testable types, probes and their level, closure under products, subtypes and dependent pairs (§3.8(c)), retracts onto probes (§3.8(d)) (1.1, 1.4, 3.11, 3.13).
- §§4.9–4.12: spaces, laws, plots, legality with locality (§4.9(a), (d)), legality on internal types (§4.10(b)–(c)), the closure rules (§4.11(a)–(b)), packing and sections (§4.12(a), (c)) (1.4, 2.7, 3.11, 3.12).
- §4.13(c): overspill, in the Check of 2.5.

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartII

- §1(b): the laws of ≼_g, ≺_g, ≤ₐ_g and =ₐ_g.
- §2(a)–(e): the horizon, scales with their values below the horizon, the order of scales, moderate and tiny elements, and testability as |I|ₕ ≼_H 1.
- §4(a): density of scales without a largest element (2.8(d)).
- §6(a)–(c): R_G, val, res and √ (2.5–2.10).
- §7(a)–(d): legal residue families and their legal maps; small types (2.7, 2.10, 4.17).
- §8(b)–(c): near-maxima of one internal function (compared in 1.3) and the moderate bound of a legal family (4.16).
- §9(b): the mesh mesh(a, b) onto [a, b] (2.10).
- §§10(a)–(d), 11(a)–(e) and 12(a)–(b): internal finite-support measures, slim measures, ∫, moderate mass, residue integrals and expectations, light sets and residue sums (1.4, 2.9, 3.11).

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartIII

- §4: length categories at a scale with signature kx and the predicate (O) on families of zones over internal types of the probes' level (3.14).
- §§6(b), 6(d), 8(a), 9(c): ⊓, ⊔ and where of zones, the leakage and dim of subobjects (4.15).
- §§10–16: descending wire maps with push and pull, relations, maps with graph, image, preimage, kernel, range and rank, products Π, meets ⋀ and joins ⋁ over G-small index types (§§15(a), 15(d)–(e), 16(d)) (4.15).

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartIV

- §§1–4: grains, flags and their cuts, a flag lying on a grain, the legality criterion of §2(b), cutwise and cone operations (4.16).
- §§5(b), 5(e), 6(a), 7, 10(c): the line measures line(a, b), mesh measures of step 1/H, with the integral over (a, b] against them, the two-flag layer lift cross, lift, trace, over, d₁, the leak along a map, moment and pairing (4.16).
- §§12(a)–(d) and 13(a)–(b): flags fitting a scale, charts with carrier and unit, rel, read, chart-small elements, points of a chart and their operations (4.17).

## References

- [OAI26TSF] OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, preprint (OpenAI Math Release, edition of December 19, 2026), in the authors' repository openai/math at commit 25d68c0 (Apache License 2.0), machine-written and not refereed: §7.3.2 with Definition 7.5 and Theorem 7.6 (p. 130), Definition 7.8 with the second paragraph after it, and Definition 7.10 (p. 132). Compared in 1.2, 1.3, 2.5, 2.10 and 3.12; no route uses it.
- [OAI26lib] OpenAI, formal library of the repository openai/math, folder `lean/OAI/NumberTheory`, at commit 25d68c0 (Apache License 2.0), machine-written and not refereed, consulted as text and cited by file and declaration: `EllipticRank/Oracle/Spec.lean`, `Select.lean`, `Fallback.lean`, `Defs.lean`, `Realize.lean`, `Eval.lean`, `Blend.lean`, `Global.lean`, `Base.lean`, `Ops.lean`, `Sum.lean`, `Maximize.lean`, `Context.lean`, `AutoInt.lean` (in that folder); `RankCircuits/Rich/Tokens.lean`, `Optimization.lean`, `Petit.lean`, `Space.lean`, `Supply.lean`, `Tuple.lean`, `Glue.lean`, `Mask.lean`, `Wealth.lean`, `Zone.lean`, `Image.lean`, `Meet.lean`, `Join.lean`, `Flag.lean`, `Zip.lean`, `Cone.lean`, `Lift.lean`, `Pair.lean`, `Chart.lean` (in that folder); `RankCircuits/Rich/Tactic/Arithmetic.lean`, `Refine.lean`, `Sums.lean`, `Convex.lean`, `Sqrt.lean`, `Knotted.lean`, `Small.lean`, `Primitives.lean`, `Internal.lean`, `Split.lean`, `Families.lean` (in that folder); and, located only, `RankCircuits/HX/Basic.lean` (rplot) and `EllipticRank/Particle/Ready.lean` (ready).
- Mathlib and Tau Ceti, at the pinned commits: the files named under Exact supplier contracts.
