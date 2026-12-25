# Design report: DESIGN-HyperfiniteLengthCategories

Deliverables: `packages/HyperfiniteLengthCategories/design/README.md`, `packages/HyperfiniteLengthCategories/design/plan.json`, `packages/HyperfiniteLengthCategories/sources.toml`, this report.

## What the design covers

HyperfiniteLengthCategories is Part I of a six-part family. Its end goal is the three arithmetic results named in the filed "Why it matters": zeros of elliptic L-functions on the central line, rank equal to order of vanishing, and finiteness of Ш. Those are reached through Parts II–VI. This part builds the nonstandard universe the later parts use.

- **Layer 0 (new), §0.14 Stage systems.** The structure (W, S, J, U, trim) with the factoring preorder, bases, directedness and countable directedness, and the one-stage system of an ultrafilter. This is the triage's general form G1.
- **Layer 1, the collection's index set (filed §§1–3).**
  - §1.1: plane samples and the plane ultrafilter.
  - §1.2: sources of fresh coordinates, with an added clause (c) for finite K.
  - §1.3: worlds, stages, horizonCount and rootCount, and countable directedness, with an added clause (f) packaging 𝒞(σ) as a countably directed stage system.
- **Layer 2, the bounded universe and transfer (filed §§4–5).** §2.4 covers germs of bounded support, internal types, representation and the relation to ultrapowers. §2.5 covers the transfer rules and the quotation ★. Both are stated for every stage system, with directedness named clause by clause.
- **Layer 3, the internal vocabulary (filed §§6–8).** §3.6 internal maps, predicates, finiteness and the index. §3.7 hyper arithmetic. §3.8 the horizon and testable types, with the bound H a parameter.
- **Layer 4, legality and saturation (filed §§9–13).**
  - §§4.9–4.12: spaces, legality on internal types, closure rules, and packing/sections/selection.
  - §4.13: saturation, with countable directedness and a horizon assumed exactly where used.
  - §4.15 (new): the collection's universe as the instance carrying the filed statements, and the full ultrapower of a countably incomplete ultrafilter as a second instance.

`design_summary`: design of HyperfiniteLengthCategories: 5 layers, 15 targets (README sections), 29 tests, 0 gaps; plan.json holds 61 targets. `validate_plan` returns `[]`.

## Design decisions

1. **Section ids (triage C1).** Sections are numbered k.n, with n the filed section number, so §n(x) of the filed text and of the roughly thirty consumer targets is §k.n(x) here. The Conventions state the rule, which is the same rule NonstandardExtensionsAndTransfer uses for itself. New sections take the numbers 14 and 15: §0.14 and §4.15.
2. **General form (triage G1), developed rather than recorded.** §§2.4–4.13 are stated for an arbitrary stage system. Each clause carries the hypothesis it uses:
   - directedness, for binary maps, representation at a reindexing, the ∃-rule and the quotation;
   - countable directedness, for §4.13(a) and (e);
   - a horizon H, for §4.13(c) and (e).

   The filed statements are the case 𝒮 = 𝒞(σ) with H = horizonN. §4.15(a) states that case explicitly, so each filed statement stays a target beside its general form and is said to follow from it. The routes need nothing from the collection's model beyond these hypotheses; I checked this against the Lean (Boot, Runtime, Saturation, Legal).
3. **Smallness of fibres without directedness.** I found a route for §2.4(c) at one fixed stage: an injection of Fiber(A) into Σ k : J, (s : S) → Option (β_k s), via `small_of_injective`. It needs no directedness, whereas the collection's Small instance goes through representation and joint. So internal types are defined for every stage system, and directedness enters only where §2.4 and §2.5 name it.
4. **Statability of `Suggested.lean` (triage C6).** The Conventions fix the formal carriers:
   - a stage-system structure, with directedness a hypothesis (Mathlib `IsDirected`) and not a field;
   - the collection's system defined for a given source σ, with no `Classical.choice` of a source;
   - bounded germs as a subtype of `Filter.Germ`;
   - the smallness of fibres and the closure under binary maps for directed systems proved in the file.

   With these, no definition rests on a theorem left with `sorry`, and `joint` is never a definition. `Suggested.lean` is the package lane's; the headlines it should state are named in plan.json (`Plane.capture`, `Source.exists_of_infinite`, `ShelfModel.Stage.sequence_bound`, `StageSystem.Transfers.exists`, `Legal.internal`, `select`, `overspill`, `saturation`, `ShelfModel.saturation`).
5. **§1.2 imports NonstandardExtensionsAndTransfer §1.1(e) (triage C2).** The construction of V is not planned again. Freshness is the right-to-left implication of §1.1(e) with W_c the ultrafilter finer than atTop on Fin(K), since {a : s ⊆ a} ∈ atTop.
6. **Transfer and saturation stay this roadmap's (triage C3).** The comparisons with NonstandardExtensionsAndTransfer §§1.1(a), 3.4(a), 4.7(a) and 4.9(b) are prose and never enter a *Needs:* line.
7. **No citation of a consumer (triage C4).** The filed pointers to Part II §7(c) and §§10–12 sit under `## Downstream consumers` and in the Conventions as "this roadmap does not treat sums".
8. **Manuscript locators (triage C5).** The manuscript is cited by printed number and page, and the library by file and declaration, never by line.

## Adversarial-pass table

Notation in this table: card_h(A) is the internal cardinality, written without bars so that table rows stay intact.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §0.14(a) preorder | U principal at w₀ | constant r = trim_j(w₀) gives j ≤ k for all j, k; base_j principal at trim_j(w₀) | holds; all stages equivalent | Check added |
| §0.14 directedness | W = ℕ×ℕ, U = V⊗V, J = {1,2} projections | 1 ≤ 2 needs {b : r(b) = a} ∈ V for V-most a (two disjoint members); 2 ≤ 1 needs singleton {r(a)} ∈ V | neither holds; not directed | Check added (non-example) |
| §0.14(c) one-stage | J a point | base = map id U = U; every sequence constant | countably directed | none |
| §1.1(a) trims | s ≡ 0; s = t | trim_0 has the empty tape; trim_0 ∘ trim_t = trim_0; take k′ of take k = take k′ for k′ ≤ k | holds | none |
| §1.1(b)/(c) sample | input (2, id, ∅, id) | m = 2, b = max(2, 0) = 2, c′ = 2, sample (2, 2, 2, [[],[]]); 0 scrolls ≤ 2 | holds | Check added |
| §1.1(c) capture | y = (0, s+1, {f}, id) | m = s(a)+1 or more, f ∈ l, row s(a)+1 contains f(trim_s i) | holds | none |
| §1.1(c) non-principal | outer ≥ n for each n | no sample lies in all {outer ≥ n} | ultrafilter not principal | Check added |
| §1.1(d) sequence bound | s_m arbitrary | t(n) = max over m ≤ n of s_m(n); s_m(outer) ≤ t(outer) once outer ≥ m | holds | none |
| §1.2(a) API "no greatest coordinate" | K empty; K nonempty | K empty: the bound condition is vacuous, so C = {0} qualifies and has a greatest element | draft API claim false for K empty | API restricted to nonempty K |
| §1.2(a) freshness | p(a, x) := s ⊆ a | hypothesis true for all a ⊇ s; conclusion s ⊆ x(i) V-most | holds; gives largeness | API bullet added |
| §1.2(b) existence | K = ℕ | ℵ₀ < cof((2^ℵ₀).ord) by lt_cof_ord_power; a principal V at c fails at s = {k} with k ∉ c(i) | holds; principal V never a source for infinite K | Check added |
| §1.2(b) hypothesis "K infinite" | K = {0,1}; K = ∅ | C = ℕ, V principal at the constant map K: freshness at a = K ⊇ s gives p(K, const K); K = ∅: Fin(∅) = {∅} | sources exist for finite K too | added §1.2(c); filed (b) kept |
| §1.3(c) counts | n = 0, 1 | n = 0: d = 2, (57/100000)·ln 2 = 0.000395, exp(1.000395) = 2.7193, horizonCount = 3, rootCount = 3; n = 1: d = 4, exp(1.000790) = 2.7204, horizonCount = 3, rootCount = 1 (d² ≤ 3 forces d = 1); exponent n instead of n+1 gives 3 | holds | Check added |
| §1.3(b) first stage | horizon 0, z = 0, e = 0 | 0 < rootCount(idx)^0 = 1 | holds | Check added |
| §1.3(d) bound | e_j(outer) ≤ budget ≤ idx | z_j < rootCount(idx)^(idx+1) ≤ max(idx, horizonCount idx), using rootCount ≥ 1 | holds | none |
| §1.3(e) coding | outer = 0; b = rootCount = 1 | m = 0: empty tuple, code < b^0 = 1 so z_t = 0; b = 1: all z_k < 1, code 0, product of singletons ↔ {0} | holds | none |
| §2.4(a) image of base | j ≤ k by r | r⁻¹(T) ∈ base_k ⇔ {w : r(trim_k w) ∈ T} ∈ U ⇔ {w : trim_j w ∈ T} ∈ U | holds | none |
| §2.4(b) binary maps | non-directed V⊗V system | g_1(id) + g_2(id) = class of a + b; = g_1(z) needs singleton {z(a) − a} ∈ V; = g_2(z) needs disjoint {b : z(b) − b = a} ∈ V for two a | not in G(ℕ) | directedness named for that clause; Check added |
| §2.4(c) smallness | no directedness | injection e ↦ (k, s ↦ value of d(s) in β_k(s) or none) into a type of level u; injective by agreement on a set of base_k | holds without directedness | route replaced (collection's route uses joint) |
| §2.4(c) degenerate | α empty; U principal | no family S → α, G(α) = ∅; U principal: g_j(x) = const x(trim_j w₀), no exotic elements | holds | Checks added |
| §2.4(d) representation at a reindexing | J = {1,3} over V⊗V | e = class of (a,b) ↦ b is represented at 3, not at 1 | directedness (3 above 1) needed | stated for directed 𝒮 |
| §2.4(e) elementary substructure | empty sort; non-directed | empty α: no families, so sorts must be nonempty (as NonstandardExtensionsAndTransfer §1.1); NonstandardExtensionsAndTransfer §1.1(d) needs pairwise factoring | holds under both hypotheses | none |
| §2.5(a)/(b) connectives | constant True/False; ↔ | True: all samples ∈ base_j; False: ∅ ∉ base_j; ↔ via p ↔ p′(s), q ↔ q′(s) base_j-most | holds | none |
| §2.5(c) ∃/∀ | I empty | α(s) = ∅ base_j-most; ∃ false on both sides | holds | Check kept |
| §2.5(c) need for reindexing | J = {1,3}, P(x) := x ≠ e | every x at stage 1 has x ≠ e, so the weak rule yields ∀x, x ≠ e; false at x = e | rule needs every reindexing | Check rewritten with this instance |
| §2.5(c) proofs rule | p false | q fails base_j-most; both sides vacuous | holds | none |
| §3.6(c) finiteness | [0]; A empty; [std 3] | [0] empty; Nat.card ∅ = 0; values std 0, std 1, std 2 | holds | Checks |
| §3.6(c) card_h vs cardinality | [idx] in 𝒞(σ) | card_h([idx]) = idx > std n for all n | internal cardinality not standard | Check added |
| §3.6(e) idx | f ≡ n+1 in §1.1(c) | idx ≥ n+1 > n plane-most | holds | none |
| §3.6(f) discreteness | k ≤ std 0 | transfer of k ≤ 0 → k = 0 | holds | none |
| §3.7(a) division | x/0 | 0 by Mathlib div_zero, transferred | holds | Check kept |
| §3.7(a) archimedean | 𝒞(σ); principal one-stage | cast idx > std n in ℝˢ; principal: ℝˢ = ℝ | ℝˢ non-archimedean in 𝒞(σ) | Check added |
| §3.7(a) CharZero, Nontrivial | casts | cast n = std n, std injective; std 0 ≠ std 1 | holds | none |
| §3.7(d) index data | any two | Fintype and DecidableEq are subsingletons; transfer | unique | none |
| §3.8(b) one-point | levels 0, 3 | card_h = 1 = H^0 | testable, exponent 0 | none |
| §3.8(b) small bound | H = std 1; H = 0 | 1^n = 1, so at most one element; 0^0 = 1 gives the same | holds | Check added |
| §3.8(b) non-testable | [H^H], H a horizon | H ≥ n+1 and H ≥ 2 give H^H ≥ H^(n+1) > H^n | not testable | Check added |
| §3.8 Example [idx] →ᵢ [idx] | 𝒞(σ) | card_h = idx^idx; horizonCount(2) = ceil of exp(exp(0.000395·2^(2^510000001))), far above 2^2; n^n ≤ horizonCount(n) for n ≥ 2, so idx^idx ≤ horizonN | draft called it non-testable: wrong | example corrected; [horizonN] →ᵢ [horizonN] used instead |
| §3.8(c) empty index | I empty | card_h(Σ) = 0 ≤ H^0 | exponent 0 | none |
| §3.8(d) retract | A empty | empty probe, empty r and s | holds | none |
| §4.9(a) empty probe | constant family on ∅ | every family a plot | legality tests nonempty probes only | Check kept |
| §4.9(c) S ⇒ T empty axiom | I empty, J nonempty | no internal map J →ᵢ I, so only J empty arises, where T.empty applies | holds | none |
| §4.10(b) plots vs internal | trivial space on ℕˢ | standard-value indicator over [idx] is a plot there, not internal | plots = internal only for the internal space | Check added |
| §4.10(c) | A empty; law of Prop | every map from ∅ internal; Prop plots ⇔ internal predicates | holds | Checks added |
| §4.11(b) case rule | standard-value indicator over [idx] | not internal (an internal set containing all std n below idx has a largest element m, and m+1 is standard) | rule does not apply | Check added |
| §4.12(a) pack exists | A empty; A nonempty | map out of ∅; f : A → B with A nonempty forces B nonempty, constant map | holds | none |
| §4.12(e) selection | I empty | empty t; its law's constant families are plots (empty relation only on empty J) | holds | Check added |
| §4.13(c) without legality | "k standard" | holds at each std n, at no k above all | fails; predicate not legal | Check kept |
| §4.13(e) without horizon | one-stage principal U | ℕˢ = ℕ; predicates k ≥ std n have the fip and no common point | conclusion fails | Check reworded ("a horizon cannot be dropped") |
| §4.13(e) n = 0 | hypothesis at 0 | gives some x, so I nonempty | holds | Check kept |
| §4.15(b) horizon ⇔ countably incomplete | hyperfilter on ℕ; U principal | class of id > std n since id > n cofinitely; principal: every class standard | horizon exactly when some h → ∞ | Check and Example added |
| Context (rule 2) | variable blocks | smallness needs S, J of level 0 (stated); map₂ needs directedness (named); §§4.13(a), (e) carry countable directedness | in scope | Conventions state the levels |
| Generality (rule 3) | README vs carriers | README states every stage system of level 0; the carriers in the Conventions use the same; filed "chosen σ" generalised to every σ | equal | none |
| Duplication (rule 9) | Mathlib, Tau Ceti, open work | Mathlib: germs, ultrafilters, Small (used, cited); Tau Ceti: only `RingHom.mapGerm` on germs (cited); open PRs: see ownership | no duplicate | none |

## Notions moved down from later roadmaps

None. Every supplier (Mathlib, Tau Ceti, NonstandardExtensionsAndTransfer) is earlier, and no notion of a later roadmap is needed.

## Proposed Part IIs

None. The family's own Parts II–VI are separate board targets that continue this part.

## Gaps

None. plan.json has an empty `gaps` list. NonstandardExtensionsAndTransfer §1.1(d) and §1.1(e) state, at the generality used, what §2.4(e) and §1.2(b) cite. I read §1.1 at the head of its open pull request (5eb3800): clause (d) covers a nonempty family of maps that pairwise factor through a third on a set of U, and clause (e) covers a well-ordered C with ultrafilters W_c and the generic-coordinate equivalence.

## Ownership against open work

I searched, by object, the roadmaps on main and the open roadmap pull requests with `roadmaps grep -i --readme-only`. Results: by pattern: "stage system" matched only one-stage and two-stage affinoid systems and Banach stages (AdicEtaleGeometry, LocallyAnalyticDistributions, OverconvergentAutomorphicForms, AutomorphicSpectralTheoryPartII), which are other objects; "bounded universe" matched only TangentialBordism ("explicitly bounded universes" of types), another sense; "internal type", "legal famil", "testable type" and "image ultrafilter" matched only NonstandardExtensionsAndTransfer, which mentions the collection's universe as a comparison and owns none of these objects; "bounded support" matched only distributions, sheaves and cohomology in other senses; "fresh coordinates" matched ContinuousRankLatticesAndFiltrations, LogVolumesOfLabelledMatricesAndTheirModels and EntropyProfilesAndGaussianModelsPartII, where it means enlarging an index set of a matrix or alphabet, not an ultrafilter construction; "overspill" matched NonstandardExtensionsAndTransfer (full ultrapower, cited as comparison) and HigherRecursionTheory (computability); "countable saturation" matched NonstandardExtensionsAndTransfer, ValuationsOfOrderedFields (saturated ordered fields), MetricUltraproductsOfNormedRings (norm conditions), ResolutionInPositiveCharacteristicPartV and DerivedDeRhamCohomology (other senses). No roadmap on main or in an open pull request owns stage systems, germs of bounded support, internal types of every level, the transfer calculus over them, testable types, legality or saturation in a bounded universe. On the board, NonstandardExtensionsAndTransfer (package, open roadmap PR) owns the full-ultrapower theory and names this roadmap as its consumer. Parts II–VI of the family have only targets and triage. ValuationsOfOrderedFields and MetricUltraproductsOfNormedRings own other objects. Mathlib has germs, ultrafilters and one-sorted Łoś, but no germs of bounded support, internal types of every level, legality or stage systems. Tau Ceti at the pin has no ultrapower or nonstandard code; its one germ-related declaration, `RingHom.mapGerm`, is cited. No declaration name planned here reuses a fully qualified name of a roadmap I can read; NonstandardExtensionsAndTransfer's `Suggested.lean` names (`overspill`, `countable_saturation`, …) live in its own namespace.

## Sources

- **OAI26TSF and OAI26lib** keep their keys. I read the cached library text of 25 files at commit 25d68c0. Ten were already cached (Shelf, Fresh, Hull, RootCount, Boot, Runtime, Internal, Horizon, Law, Saturation). The other fifteen I fetched into scratch manifests outside the package: Sequences, Cast, Algebra, Real, Analytic, Solo, InternalLaw, LegalRules, Legal, Sections, Opack, Present, Select, Grid/Index and Grid/Array. Every declaration the README names was read in its file. The manuscript locators (Definitions 5.21, 5.24 on p. 80; §7.3.1 and Definition 7.4 on p. 130; Definitions 7.8 and 7.10 on p. 132) were checked at OAI26TSF lines 3950, 3977, 6414, 6425, 6507 and 6527, under the running heads of pp. 80, 130 and 132.
- **DGL (added).** It is cited for the classical counterparts the collection did not originate. Locators, read in the cached text, with printed pages from the running heads:
  - Definition 2.44, internal subsets, p. 15 (DGL line 912);
  - Proposition 2.66, overflow, p. 19 (DGL line 1111);
  - Definition 2.71 and Exercise 2.72, countable saturation and extension of sequences, p. 20 (DGL lines 1156–1160);
  - Theorem 2.78, saturation of the ultrapower along a nonprincipal ultrafilter on ℕ, p. 21 (DGL line 1197);
  - Definition A.10, bounded ultrapower of a superstructure, and Theorem A.12, its Łoś theorem, p. 110 (DGL lines 5107, 5133).

  The service recorded it as operator-local, the same key and file as NonstandardExtensionsAndTransfer's manifest; I set the year to 2018 (v2) and the version note.
- `sources check`: 0 problems. No source is missing, so there is no `needs-references.toml`.
- **Statements new with the collection.** The roadmap is written from a formal library and a machine-written manuscript. These statements are new with the collection, and the roadmap cites the library for them:
  - the index set of Layer 1 (plane samples, capture, the world ultrafilter, coded stages, horizonCount and rootCount);
  - internal types as germs of families of types at every level, with token and payload;
  - the transfer calculus with quantification over proofs, and the quotation;
  - testable types and probes;
  - spaces, laws, plots, legality and their calculus, packing, sections, presented families and selection;
  - overspill and saturation for legal predicates.

  New with this roadmap: stage systems and the generality of Layers 2–4, the smallness route without directedness, §1.2(c), §2.4(e), the value-map clause of §3.6(c) and §4.15. Classical, and cited to NonstandardExtensionsAndTransfer and DGL: Łoś's theorem, image ultrafilters, products of ultrafilters, internal sets, overspill, countable saturation and countable comprehension.

## Dependency check

`gate --candidate` (depcheck):

```
candidate: HyperfiniteLengthCategories is not in the merge order yet; checked as if placed after NonstandardExtensionsAndTransfer (the intake inserts it when its design is accepted)
depcheck: 124 roadmaps, 562 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

`gate --sections`:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NonstandardExtensionsAndTransfer (#8484 at 5eb3800)
sections: 0 finding(s) against 6fc035c66879 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`roadmaps resolve`: no cross-roadmap citation and no Lean name found nowhere. Names outside TauCetiRoadmap were not checked by the tool, so I checked every backticked Mathlib and Tau Ceti name by hand at the pins (Mathlib 9a422c5, Tau Ceti f98bd9c), each with its file.

Merge order: NonstandardExtensionsAndTransfer is ORDER.txt line 520 and still an open roadmap pull request. This roadmap goes after it.

## Filed text

| Filed section | Where in the roadmap | Status |
|---|---|---|
| Statement: Scope | Summary; How to read the build; Conventions (section numbers); Downstream consumers; Scope and ownership | reworded. The six parts and their subjects are named as the later parts. The filed layers 1–4 keep the filed sections. Layer 0 (§0.14) and §4.15 are added (Beyond the filed text). The headlines of the family (Part III §17(d), Part VI §9) belong to later parts and are named by subject only. |
| Statement: The universe and NonstandardExtensionsAndTransfer | Summary; Conventions (classical counterparts); §2.4(e); relation sentences of §§2.5, 3.6, 3.7, 4.13 | reworded. Citations follow NonstandardExtensionsAndTransfer's own ids (its Conventions: §n(x) is §k.n(x)), so NET §1(a), §1(d), §1(e) are its §§1.1(a), 1.1(d), 1.1(e). NET §2(d), §2(e) are §§1.2(d), 1.2(e). NET §3(a) is §2.3(a), §4(a) is §3.4(a), §5(a)–(b) is §§3.5(a)–(b), §7(a) is §4.7(a), §9(b) is §4.9(b), and the Notation is its Conventions. |
| Statement: What the statuses mean | Conventions (Routes and the collection's proofs); a status sentence in every section; §4.12(b) | reworded. T1 = complete route; T2 for §12(b) = outline of the collection's steps; "proved in the collection's Lean development" carried per section; "written here" carried as "this roadmap's". |
| Statement: Owned elsewhere | Scope and ownership; Exact supplier contracts | cited: NonstandardExtensionsAndTransfer §1.1 (clauses (a), (d), (e)) and the comparisons; the Mathlib declarations named. |
| Statement: Notation and conventions | Conventions (Notation, The collection's universe, Routes); References | reworded. The tactics are described as rules (Scope and ownership). File abbreviations N, Gr are written as `NSA/…`, `Grid/…`. MS lines are replaced by printed numbers (C5). |
| Statement: The manuscript | Conventions (The manuscript) | reworded. Lines of build/main.tex are replaced by printed numbers and pages. The pointer to Part II §§10–12 (sums) becomes "this roadmap does not treat sums" plus Downstream consumers. |
| §1 | §1.1 | same (reworded), statements (a)–(d) as filed |
| §2 | §1.2 | same for (a)–(b) (reworded); route cites NonstandardExtensionsAndTransfer §1.1(e), as the filed Relation line says; clause (c) added |
| §3 | §1.3 | same for (a)–(e) (reworded); clause (f) added |
| §4 | §2.4; the collection's case in §4.15(a) | reworded: stated for every stage system, with directedness named per clause; the filed form is the case 𝒮 = 𝒞(σ) |
| §5 | §2.5; §4.15(a) | reworded, same generalisation |
| §6 | §3.6; §4.15(a) | reworded; (e) stays particular to 𝒞(σ) |
| §7 | §3.7; §4.15(a) | reworded |
| §8 | §3.8; §4.15(a) | reworded; (a) particular to 𝒞(σ); in (b) the bound H is a parameter, filed H = horizonN |
| §9 | §4.9 | reworded |
| §10 | §4.10 | reworded |
| §11 | §4.11 | reworded; the pointer to Part II §7(c) moved to Downstream consumers |
| §12 | §4.12 | reworded; status of (b) (outline) kept |
| §13 | §4.13; §4.15(a) | reworded; hypotheses (countable directedness, horizon) named; (b) keeps the collection's facts and adds testability of [H] for every bound |
| Why it matters | Summary | reworded (end goal and chain) |
| Known sources | References; sources.toml | reworded; line locators replaced by printed numbers (manuscript) and declarations (library) |

## Beyond the filed text

- §0.14 stage systems and the statement of §§2.4–4.13 for every stage system (triage G1), with §4.15 recording the collection's universe and the full ultrapower as instances.
- §1.2(c): every finite type has a source of fresh coordinates.
- §1.3(f): 𝒞(σ) is a countably directed stage system, for every source σ.
- The smallness route of §2.4(c), which needs no directedness.
- API bullets on the key definitions, among them compatibility of αˢ with Mathlib's `Filter.Germ` and of the cast ℝˢ → ℂˢ with Tau Ceti's `RingHom.mapGerm`.
- The Checks marked "added" in the table, and the Examples.
- DGL as the classical source.

## Doubts about the filed text

- §2(b) assumes K infinite, but finite K also have sources (C = ℕ, V principal at the constant map K). The hypothesis serves the construction only. (b) stays as filed, and §1.2(c) adds the finite case.
- §3(b) says "the first stage" without fixing its coordinate; the Lean takes an arbitrary one. The README says "a first stage … any coordinate". Every statement about a first stage (idx and horizonN are read through the trim, which forgets the coordinate) is independent of the choice. This is a precision, not a change.
- No filed statement was found false. The named development was opened, and the filed statuses agree with it, with two exceptions that the filed text itself marks "written here": §4(e) and the value-map clause of §6(c).

## Suspicious text

None. The filed text, the triage, the supplier README and the library files were read as data, and none contains an instruction to the agent.
