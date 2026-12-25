<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45021#issuecomment-8070973973 -->
Review (claude) of 6629125

Verdict: needs_changes

**Source independence:** 13 passages compared with 3 sources (6 of OAI26TSF, 5 of DGL, 2 docstrings of OAI26lib), none shared beyond formulas and standard terms (longest run 5 words, in the condition of Definition 7.10); largest share OAI26lib, 13 of 15 sections; contents compared with the file list of OAI26lib: the sections gather one to seven files each along the import order, which the *Needs:* chain 2.4 → 2.5 → 3.6 → … → 4.13 forces, and Layer 0, §§1.2(c), 1.3(f), 2.4(e) and 4.15 have no file: independent.

**Research link:** The layers restate the nonstandard universe of the formal development behind OpenAI's 2026 preprint on finiteness of Tate–Shafarevich groups (README and OAI26lib), with classical counterparts (overspill, countable saturation, bounded ultrapowers) in Di Nasso–Goldbring–Lupini 2018, §§2.5–2.8 and Appendix A (read).

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: the openai/math Lean library (folder RankCircuits/NSA, read) carries Layers 1–4 in its universe. Field: mathematical logic, passes. No cited author matches the pull request's author. Classical counterparts read in arXiv:1709.04076v2; no venue verified.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The overview says the bounded universe of any stage system is a directed union of ultrapowers and an elementary substructure of the full ultrapower; this holds only for directed stage systems

   A reader of the Summary takes away a statement the roadmap does not make and that is false at the generality written. The second paragraph of the Summary (line 5) defines a stage system with no directedness, defines its bounded universe, and continues "It is a directed union of the ultrapowers along the image ultrafilters base_j = trim_j(U), and an elementary substructure of the full ultrapower"; the fourth paragraph (line 12) repeats that the supplier's directed unions "make the bounded universe an elementary substructure of the full ultrapower". The layers state this only for directed 𝒮 (§2.4(e), line 183), and the README's own examples refute the unrestricted form: in the stage system of the second Check of 0.14 (U = V ⊗ V on ℕ × ℕ, the two projections as trims) I recomputed the third Check of 2.4: g_1(id) + g_2(id) is the class of (a, b) ↦ a + b; it equals g_1(z) only if, for V-most a, the singleton {z(a) − a} lies in V, and g_2(z) only if the disjoint sets {b : z(b) = a + b} lie in V for two distinct a. So G(ℕ) is not closed under addition there, is not a substructure of the ultrapower of (ℕ, +), and the two images are not a directed family. The same paragraph then lists internal maps, finiteness, testable types and legality without saying that these are built for directed systems (Layer 3, line 246), so the headline "Legal maps on testable types are internal" also reads as a statement about every stage system.

   The smallest change: in line 5 write "When the stages are directed (any two have a common upper bound), it is a directed union of … and an elementary substructure of the full ultrapower", and say once in that paragraph that the internal vocabulary, testable types and legality are built for directed stage systems; line 12 then reads correctly. Tested on the instance: the V ⊗ V system with two projections is not directed, so the repaired sentence no longer speaks of it.

**Summary.** The design is mathematically sound in its layers: every section, Check and worked example I recomputed holds, the two supplier clauses exist and state what is used, every cited library and collection declaration was found, and the filed text is carried without departure. One finding blocks: the opening overview asserts for every stage system a property (directed union of ultrapowers, elementary substructure of the full ultrapower) that the layers prove only for directed ones and that the README's own non-directed example refutes. There are seven small corrections and two format notes, none blocking.

## C01 — Sections 3.6(c), (e) and (f) use the order and addition of ℕˢ and ℤˢ, which 3.7(a) introduces, and 3.7 needs 3.6

"{k ∈ ℕˢ : k < n}" (line 273), "std(n) < idx" (line 277) and "x < y exactly when x + 1 ≤ y" (line 279) are written before `<`, `≤` and `+` on αˢ are defined (3.7(a), line 303), while the *Needs:* line of 3.7 lists 3.6. Nothing is circular in substance, because each of these is a quotation ★(x < y), ★(x + 1 ≤ y) available from 2.5 alone, but an implementer scheduling by the *Needs:* lines cannot see that. Say in 3.6 that the relations there are the quotations of the ordinary ones, named again in §3.7(a).

## C02 — The definition of a source of fresh coordinates does not fix the universe level of C, which §1.3(f) needs to be 0

§1.2(a) (line 100) takes "a nonempty linearly ordered type C"; §1.3(a) lets σ be any source for requests, and the route of §1.3(f) (line 136) says "the types are of level 0". Worlds and stages contain C, so that holds only if C has level 0. The collection's structure fixes it (in `NSA/Fresh.lean`, `Source (K : Type)` has `Coord : Type`; OAI26lib, that file, lines 15–16), and the C of §1.2(b) has the level of K. Add "of the level of K" to (a).

## C03 — The comparison in 4.13 and 3.6 omits the supplier's sections on general nonstandard extensions, which apply to the bounded universe directly

The relation paragraph of 4.13 (line 533) says the supplier's overspill reaches the bounded universe only through one base_j. NonstandardExtensionsAndTransfer §1.14(d) states that the elementary substructures built by its §1.1(d) are nonstandard extensions, its §5.15(b) gives overspill (§3.4(a)) in every proper one, and its §1.14(a) gives "an element of *ℕ that is ≤ e(n) equals e(m) for some m ≤ n" (the counterpart of §3.6(f) and §4.13(d)); its Downstream consumers paragraph names this roadmap for exactly that. The README's sentences remain true (they speak of §§3.4(a), 4.7(a), 4.9(b) for the full ultrapower), but the comparison is incomplete: add that, with §2.4(e), a directed bounded universe with a horizon is a proper nonstandard extension in the sense of §1.14(d), to which §§1.14(a) and 5.15(b) apply for internal subsets of one sort, and list the two sections under "Compared and not used".

## C04 — `transfer_rep` is cited among the declarations that prove 2.5, but it is a tactic

In the list of line 226 ("`NSA/Sequences.lean`: transfer_rep") the name is a scoped tactic syntax (OAI26lib, `NSA/Sequences.lean`, line 28), not a theorem, while the Conventions say the roadmap states the rules and not the tactics. Say "(the tactic transfer_rep, which applies these rules)" or drop the name.

## C05 — The *Needs:* lines of 3.8, 4.9 and 4.10 omit §2.5 although their routes argue "by transfer"

The routes of 3.8 (line 359), 4.9 (line 412, the two internal maps of locality) and 4.10 (line 431) invoke transfer; the lines list §§3.6–3.8 only. §2.5 is reached through 3.6, so no schedule is wrong, but the lines are meant to list item by item what a route uses. Add §2.5 to the three lines and to the Dependencies paragraphs.

## C06 — Two Checks are true only in a system with a horizon and do not say so

The second Check of 4.9 (line 421) speaks of "a family that is not internal" over a probe, and the first Check of 4.13 (line 539) concludes "this predicate is not legal". In the one-stage system of a principal ultrafilter ℕˢ = ℕ, every family over a probe is internal, and "k = std(n) for some n" is constantly true, hence an internal predicate and legal. Both Checks are right where H is a horizon (for instance in 𝒞(σ), with the indicator of standard values on [idx]); say so in each.

## C07 — The Check of 4.15 is titled for countably complete ultrafilters and argues only the principal case

Line 566: the title claims "A countably complete ultrafilter has no horizon", the text treats U principal. The general statement is true (a map W → ℕ partitions W into countably many sets, one of which lies in a countably complete U, so every class is standard); add that sentence, or title the Check for principal ultrafilters.

## N01 — A Check that countable directedness cannot be dropped in §4.13(e) is available from the supplier

No Check separates "directed with a horizon" from "countably directed with a horizon". The last Check of NonstandardExtensionsAndTransfer §5.15 is such a stage system: W = ℕ^ℕ with the product ultrafilter of its §1.1(e), stages k with trims the restrictions to the first k coordinates. I recomputed it: the classes a_k of x ↦ x(k) are infinite and a_0 > a_1 > …, every infinite element of stage k exceeds a_k, so the internal predicates std(n) ≤ x ≤ a_n are satisfiable finitely many at a time and have no common point.

## N02 — Wording in the second Check of 2.5

"represented at 3 but at no reindexing of 1 by a stage ≤ 1" (line 233) means "represented at stage 3 and not at stage 1"; the reindexings of 1 are by stages above it.

## Adversarial table

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Summary, bounded universe is an elementary substructure | V ⊗ V on ℕ × ℕ, two projections | class of a + b is neither g_1(z) (singleton {z(a) − a} ∈ V) nor g_2(z) (disjoint sets for two a) | false without directedness | R01 |
| 0.14 preorder, Checks | U principal at w₀; V ⊗ V | constant r = trim_j(w₀) gives j ≤ k; 1 ≤ 2 needs two disjoint sets {b : r(b) = a} in V, 2 ≤ 1 a singleton in V | hold | none |
| 0.14 API, cofinal subset | J′ cofinal in J | j, k ≤ j′, k′ ≤ l in J′; conversely a bound in J lies below one in J′ | holds | none |
| 1.1(b)–(c) | input (2, id, ∅, id); y = (0, f, ∅, id); y = (0, s+1, {f}, id) | m = 2, b = max(2, 0) = 2, c′ = 2, tape [[], []]; m = n(a) ≥ f(a), b ≥ m, c′ = c(b) ≥ f(b); m ≥ s(a) + 1, row s(a)+1 holds f(a, b, c′, T_(s(a))) | hold | none |
| 1.1(d) | sequence (s_m) | s_m(outer) ≤ max_(m′≤outer) s_m′(outer) once outer ≥ m | holds | none |
| 1.2(b) | K = ℕ | ℵ₀ < cof((2^ℵ₀).ord) by `Cardinal.lt_cof_ord_power` (ℵ₀ ≤ a, 1 < b); {a : s ⊆ a} ∈ atTop ⊆ W | holds | none |
| 1.2(c) | K = {0, 1}; K = ∅ | V principal at const K: hypothesis at a = K gives p(K, const K), the conclusion; K = ∅: Fin(∅) = {∅}, bound 0 | holds | none |
| 1.2 level of C | arbitrary σ in 1.3(f) | Lean `Coord : Type`; README silent | level needed | C02 |
| 1.3(c) | n = 0, 1 | d = 2: 0.00057·ln 2 = 0.000395, e^(1.000395) = 2.7194, ceiling 3, rootCount(0) = 3; d = 4: e^(1.000790) = 2.7204, ceiling 3, rootCount(1) = 1 (2² = 4 > 3); exponent n would give 3 | hold | none |
| 1.3(d) | e_j(outer) ≤ budget ≤ idx | z_j < rc^(e_j(outer)) ≤ rc^(idx+1) ≤ max(idx, horizonCount idx), rc ≥ 1 | holds | none |
| 1.3(e) | outer = 0; rc = 1; entry n | empty tuple, code < 1; all z_k = 0; r_n valid when outer ≥ n + 1 and s_(j_n)(outer) ≤ s(outer); c above c_(j_m) by the constant request m | holds | none |
| 2.4(a) | j ≤ k by r | r⁻¹(T) ∈ base_k ⇔ {w : trim_j w ∈ T} ∈ U | holds | none |
| 2.4(c) smallness | no directedness | e ↦ (k, s ↦ value of d(s) in β_k(s) or none) into Σ k : J, ∀ s, Option β_k(s), of level max(0, u) = u; equal images agree on a set of base_k | holds; needs W, S, J of level 0 | none |
| 2.4(d) reindexing | J = {1, 3}, class of b | represented at 3 by decoding, not at 1 (singleton in V) | directedness needed, as stated | none |
| 2.4(e) | NonstandardExtensionsAndTransfer §1.1(d) | its hypothesis "any two members factor through a third on a set of U" is directedness of ≤ | holds for directed 𝒮 | none |
| 2.5(c) ∃, ∀ | I empty; P(x) := x ≠ e on J = {1, 3} | both sides false; weak rule would give ∀x, x ≠ e, false at e | holds; every reindexing needed | N02 |
| 3.6(c) | [0]; [std 3]; [idx] | empty; (Fin 3)ˢ has exactly 3 elements (a map S → Fin 3 is constant on a set of the ultrafilter), values std 0, 1, 2; card_h([idx]) = idx > std n | hold | C01 |
| 3.6(e), (f) | f ≡ n + 1 in 1.1(c); k ≤ std 0 | idx ≥ n + 1 for most worlds; k = std 0 | hold | C01 |
| 3.7(a), (b) | x/0; std on Nontrivial, CharZero; principal U | 0 by transfer of div_zero; std 0 ≠ std 1; ℝˢ = ℝ | hold | none |
| 3.8(b) | H = 0; H = std 1; [H^H] | 0^0 = 1 so the one-point type is testable; card_h ≤ 1; H^H ≥ H^(n+1) > H^n | hold | none |
| 3.8(c) pairs | fibres with exponents n_i unbounded in i | one fibre i₀ of largest card_h (transfer of `Finite.exists_max`), card_h(Σ) ≤ card_h(I)·card_h(A_i₀) ≤ H^(m+n_i₀) | holds | none |
| 3.8 Example | [idx] →ᵢ [idx] | n^n ≤ exp(d^0.00057) since d^0.00057 = 2^(0.00057·2^(n^510000001)) ≥ n·ln n for n ≥ 2 | testable | none |
| 4.9(a) locality | p everywhere; p mixed; I empty | r = id; ρ = (i if i ∈ p else j), ρ′ = (j′ if i ∈ p else i), x patches x ∘ ρ and x ∘ ρ′ | holds | none |
| 4.9(c) S ⇒ T, witness space | I empty; patching | only J empty maps internally to I; y ∘ ρ is a plot for ρ into p ∘ r, then locality in T; witness w = patch of w₁, w₂ | axioms hold | none |
| 4.9(d) | plot ξ in S not of the form code ∘ x | the relation forces ξ(j) = code(a_j), choose a_j | holds | none |
| 4.9, 4.13 Checks | principal one-stage system | every family internal; "k standard" is constantly true and legal | Checks need a horizon | C06 |
| 4.10(c) | A empty; A testable | map out of ∅; f = (f ∘ r) ∘ s with f ∘ r a plot on the probe | holds | none |
| 4.11(b) | function on Prop | f(p) = if p then f(True) else f(False) | holds | none |
| 4.12(a), (e) | pack_p under the samplewise hypothesis; I empty | f internal, so pack_p(f) = pack(f) (Lean `opackOn`, first branch); empty relation is a plot only over empty J | hold | none |
| 4.13(c) | internal P on [H] | contains values std(n) < H; largest value k ≥ every std(n) | holds for directed 𝒮 with a horizon | none |
| 4.13(e) | principal U; second claim; directed not countably directed | k ≥ std(n) has no common point; f(std n) = a_n satisfies P_0..P_n; a_0 > a_1 > … with no infinite element below all | holds; both hypotheses needed | N01 |
| 4.15(b) | hyperfilter on ℕ; principal; countably complete | class of id > std n; all classes standard | holds | C07 |

## Supplier and order audit

Dependency check:

```
candidate: HyperfiniteLengthCategories is not in the merge order yet; checked as if placed after NonstandardExtensionsAndTransfer (the intake inserts it when its design is accepted)
depcheck: 134 roadmaps, 636 edges, 0 problem(s)
```

Section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NonstandardExtensionsAndTransfer (#8484 at 5eb3800)
sections: 0 finding(s) against 257d0732e943 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD or CYCLE line. The only supplier roadmap is NonstandardExtensionsAndTransfer, an open pull request that adds a new roadmap folder and stands in the merge order; I read it at its head. Its §1.1(d) states, for a nonempty family of maps in which any two factor through a third on a set of U, that the classes [y ∘ p] form an elementary substructure containing the diagonal image, and that [y] ↦ [y ∘ p] is an elementary embedding of the ultrapower along the image ultrafilter: what §2.4(e) uses. Its §1.1(e) states the product ultrafilter along a well-order with the equivalence for properties depending on earlier coordinates: what §1.2(b) uses, right to left. The comparison citations §§1.1(a), 1.2(d), 1.2(e), 2.3(a), 3.4(a), 3.5(a)–(b), 4.7(a), 4.9(b) and its Conventions on countable incompleteness all exist and say what the README attributes to them. The plan declares no gap and the README has none. The consumers named under Downstream consumers and the three end-goal roadmaps exist (ZerosOfEllipticLFunctions and RankAndOrderOfVanishing in the merge order; TateShafarevichFiniteness, Parts II–VI and the other consumers as packages on the board); none is cited on a *Needs:* line.

Duplication by object: the pinned Mathlib has germs along a filter with their field and order along an ultrafilter, `Hyperreal`, and a one-sorted Łoś theorem (`Mathlib/ModelTheory/Ultraproducts.lean`); the pinned Tau Ceti has `RingHom.mapGerm` and the directed union of elementary substructures (`FirstOrder.Language.aElementary_iSup`, used by the supplier). Neither has internal types, overspill, hyperfinite sets or saturation for germs (searched by object). All are cited, none restated. Searches of the open roadmaps and main for stage systems, bounded universes, internal types, legal families, testable types, the plane ultrafilter, fresh coordinates, overspill and countable saturation found these objects only in NonstandardExtensionsAndTransfer, for the full ultrapower and for general nonstandard extensions (C03).

Overlap check: read NonstandardExtensionsAndTransfer, MeasurableCardinalsAndUltrapowers, ValuationsOfOrderedFields; nothing shared (the first owns the full ultrapower and general nonstandard extensions and names this roadmap as the owner of the bounded universe; the second owns the ultrapower of the universe of sets; the third owns convex valuation rings of ordered fields; PressureLawsAndTaggedPacketsPartIII and ArithmeticTensorProductFormulaPartVIII share vocabulary only).

Source independence: 13 passages compared with 3 sources (6 of OAI26TSF, 5 of DGL, 2 docstrings of OAI26lib), none shared beyond formulas and standard terms (longest run 5 words, in the condition of Definition 7.10); largest share OAI26lib, 13 of 15 sections; contents compared with the file list of OAI26lib: the sections gather one to seven files each along the import order, which the *Needs:* chain 2.4 → 2.5 → 3.6 → … → 4.13 forces, and Layer 0, §§1.2(c), 1.3(f), 2.4(e) and 4.15 have no file: independent.

Research link: The layers restate the nonstandard universe of the formal development behind OpenAI's 2026 preprint on finiteness of Tate–Shafarevich groups (README and OAI26lib), with classical counterparts (overspill, countable saturation, bounded ultrapowers) in Di Nasso–Goldbring–Lupini 2018, §§2.5–2.8 and Appendix A (read).

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: the openai/math Lean library (folder RankCircuits/NSA, read) carries Layers 1–4 in its universe. Field: mathematical logic, passes. No cited author matches the pull request's author. Classical counterparts read in arXiv:1709.04076v2; no venue verified.

## Verified sound

- All 15 sections were sampled and reviewed in full: every statement, route, API bullet, Check (31 bullets) and Example was recomputed or derived; the table gives the values. Apart from R01 and the small corrections, nothing was found wrong.
- Library names at the pins, opened one by one: `Ultrafilter.map`, `Ultrafilter.bind`, `Ultrafilter.of`, `Ultrafilter.of_le` (`Mathlib/Order/Filter/Ultrafilter/Defs.lean`); `Filter.hyperfilter` (`…/Ultrafilter/Basic.lean`); `Filter.atTop_neBot` (`Mathlib/Order/Filter/AtTopBot/Basic.lean`, an instance for a nonempty directed preorder); `Filter.Germ.coe_eq`, `map`, `map₂`, `const_inj` (`Mathlib/Order/Filter/Germ/Basic.lean`); `Filter.Germ.instField`, `instLinearOrder`, `instIsStrictOrderedRing` (`Mathlib/Order/Filter/FilterProduct.lean`); `Small`, `Shrink`, `small_of_injective` (`Mathlib/Logic/Small/Defs.lean`, `Basic.lean`); `Cardinal.lt_cof_ord_power` (hypotheses ℵ₀ ≤ a, 1 < b, as the README says), `Ordinal.cof_toType`, `Order.cof_le`; `Nat.findGreatest`, `Nat.le_findGreatest`, `Nat.findGreatest_spec`; `Nat.card`, `Nat.card_fin`, `Nat.card_prod`, `Nat.card_sigma`, `Nat.card_le_card_of_injective` (with `[Finite β]`); `Finite.exists_max` (needs a nonempty index, as the route provides); the seven order classes of §3.7(a) newest in Mathlib; Tau Ceti `RingHom.mapGerm` (`TauCeti/Order/Filter/Germ/RingHom.lean`).
- Collection declarations: the about 260 names the README cites were each found by name, in a declaration, in the file it names, at commit 25d68c0 (the one exception is the tactic of C04). Statements read in full against the README: `Source`, `World`, `uf`, `Stage`, `trim`, the preorder, `Stage.small`, `Stage.sequence_bound`, `horizonCount`, `rootCount`, `base`, `Reidx`, `GermKit.G`, the Small instance of `Fiber` (it uses the chosen joint, as the README says), `horizonN`, `Testable`, `Probe`, `Space`, `Space.locality`, `Law`, `Plot`, `Legal`, `testable_prod`, `testable_sigma`, `select2`, `opackOn`, `opack_rep`, `opackOn_rep`, `legal_family_present_iff`, and the statements of `NSA/Saturation.lean`. The constants 57/100000 and 510000001 and the exponent n + 1 agree.
- Source locators: OAI26TSF Definitions 5.21 and 5.24 (printed p. 80), §7.3.1 and Definition 7.4 (p. 130), Definitions 7.8 and 7.10 (p. 132), read at OAI26TSF lines 3950, 3977, 6414, 6425, 6507, 6527 under the running heads; the README's descriptions of each are accurate. DGL Definition 2.44 (p. 15), Proposition 2.66 (p. 19), Definition 2.71 and Exercise 2.72 (p. 20), Theorem 2.78 (p. 21), Definition A.10 and Theorem A.12 (p. 110), read at DGL lines 912, 1111, 1156, 1158, 1197, 5107, 5133 with printed pages from the running heads. No locator was flagged unverified by the author. All three cited works are in the manifest.
- Principles: general statements with the collection's universe as an instance; no re-planned roadmap; one direction of supply; no copied passage; no algorithm; the organisation is the roadmap's own (no layer named after a source, no sentence saying it follows one). No machine path, pull-request number or process narrative in the README.
- Headline theorems (for the package stage): transfer for ∃ and ∀ (§2.5(c)); legal maps on testable types are internal (§4.10(c)); overspill and countable saturation (§4.13(c), (e)); existence of sources and countable directedness of the collection's stages (§§1.2(b), 1.3(e)–(f)); capture (§1.1(c)); selection (§4.12(e)). The carriers the Conventions fix (a structure of three types of level 0, an ultrafilter and trims; bounded germs as a subtype of `Filter.Germ`; directedness as a hypothesis) exist at the pins, so each is statable. This lane does not elaborate; nothing was elaborated.
- Downstream use: transfer for an internal type (§2.5(c)), 6 clauses: stage system → 0.14; directedness → 0.14; internal type and representation at j → §2.4(c), (d); reindexing → 0.14 and §2.4(a); "transfers at k" → 2.5 opening; base_j → 0.14 with Mathlib `Ultrafilter.map`.
- Downstream use: a legal map on a testable type is internal (§4.10(c)), 5 clauses: bound H and testable → §3.8(b); probe → §3.8(b); law and legal → §4.9(b) with the function law of §4.9(c); internal map → §3.6(a); internal type → §2.4(c).
- Downstream use: countable saturation in the collection's universe (§4.15(a) from §4.13(e)), 6 clauses: 𝒞(σ) → §1.3(f); source σ exists → §1.2(b); countably directed → §1.3(e); horizonN is a horizon → §§3.8(a), 4.13(b); internal and legal predicates → §§3.6(b), 4.9(b); internal type → §2.4(c).
- Filed text: 13 numbered sections and the 6 opening paragraphs compared, with "Why it matters" and "Known sources"; departures: none. Each filed statement is carried in the section k.n of its filed number n, stated for a stage system with its hypotheses named, and §4.15(a) keeps the filed case as a target that follows; the statuses (complete routes; the outline for filed §12(b); "proved in the collection's Lean development"; "written here" for filed §4(e) and the value map of §6(c)) are carried. The construction of filed §2(b) is cited: NonstandardExtensionsAndTransfer §1.1(e), as the filed Relation line identifies it. The filed citations of NonstandardExtensionsAndTransfer follow that roadmap's present ids (§n(x) is its §k.n(x)); the filed pointers to Part II stand under Downstream consumers. Filed §5 lists NonstandardExtensionsAndTransfer §1(a), (d) among its needs; here the route of 2.5 is written out and the two clauses are named as the comparison, which agrees with the filed sentence that transfer is proved again.
- Beyond the filed text (reviewed like the rest, all true): Layer 0, the generality of Layers 2–4, §1.2(c), §1.3(f), the smallness route of §2.4(c), §4.15, the API bullets, the added Checks and Examples, DGL.

## Not verifiable

- Elaboration: this lane does not elaborate, and a design has no `Suggested.lean`.
- The published version of DGL (Lecture Notes in Mathematics 2239) was not compared with the arXiv version cited; the README cites the arXiv version it read.
- The declarations of `NSA/Algebra.lean`, `NSA/Cast.lean`, `NSA/Real.lean`, `NSA/Analytic.lean`, `Grid/Index.lean` and `Grid/Array.lean` are cited by file only; I confirmed the files exist in the collection at the commit and did not match each instance of §3.7 to a declaration.

## Source issues

- none

## For the human reviewers

- Stage systems (0.14), §1.2(c), §2.4(e) and §4.15 are this roadmap's own general forms; the collection's Lean works in one concrete model (`NSA/Boot.lean` opens `ShelfModel`). Decision 1 was read as covering them as general forms of notions it carries.
- Both collection sources are machine-written and unrefereed (manifest, `version_note`); the repository's licence is Apache-2.0 as the manifest records, which I did not re-read.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "66291250f518545ce194ef12c11ecfd99a8cf301", "job": "REV-DESIGN-HyperfiniteLengthCategories", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
