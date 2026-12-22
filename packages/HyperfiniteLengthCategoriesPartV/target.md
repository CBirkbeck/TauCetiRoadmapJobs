Verdict: part-ii
Name: HyperfiniteLengthCategoriesPartV
Base: HyperfiniteLengthCategories
Owner: none

# Hyperfinite length categories, Part V: the selection oracle on readers of worlds, rewards with exact maxima in the residue field, petit and rich families, token racks, and the wealth and full stock of a length category

Filed as board issue #41556. The design reads the whole filed text in
`packages/HyperfiniteLengthCategoriesPartV/filed.md`, which is the specification. This brief records
the verdict and binds the design to the items G1–G10 below. The most important:
- G1: seventeen other filed targets cite this part by its filed numbers (`§1(c)`, `§2(d)`,
  `§11(a)`, `§13(c)`, `§17(a)–(b)`, …), so the numbers stay;
- G4: the master oracle is a choice on an existence theorem. Layers 2–4 are stated for any observer
  that satisfies the specification, and the master oracle is the instance. This is both the
  general form (principle 3) and what makes the acceptance test statable;
- G3: `ready` is proved by a consumer (SimultaneousNearMinimizers), so it stays out of every Needs
  line.

| Part | Roadmap | State on the board |
| --- | --- | --- |
| I | HyperfiniteLengthCategories | triaged `design` (board PR #42847); design job #42849 available |
| II | HyperfiniteLengthCategoriesPartII | triaged `part-ii` (board PR #42853); design job #42868 available |
| III | HyperfiniteLengthCategoriesPartIII | triaged `part-ii` (board PR #42874) |
| IV | HyperfiniteLengthCategoriesPartIV | triaged `part-ii` (board PR #42871) |
| V | this roadmap | target #41556 |
| VI | HyperfiniteLengthCategoriesPartVI | target #41557, available |

**Why `part-ii`.** The target is a filed part of a six-part family and continues it in the same
direction. Parts I–IV build the collection's universe and legality (I), scales and the residue
field R_G with residue integrals (II), length categories at a scale (III) and the flags of an
object (IV). This part adds the device that lets the collection maximise payoffs with values in
R_G exactly, over families that Parts I–II cannot reach: index types that are internal but not
testable, and types that are not internal, such as the subobjects of an object. Part VI takes this
part's rich chart points (§17) as its axiom (R). By the board's convention for the later parts of a
family, Part I is the Base, as in the briefs of Parts II–IV.

**No merge, not a duplicate.** I compared the target, object by object, with every open target
and design on the board, with main and the open roadmap pull requests, and with the pinned Mathlib
and Tau Ceti. The objects compared were: tickets, worlds and readers; forms supported on a property
of worlds; fitting sets; the parameters width, precision and ceiling; low scales, thin and guarded
elements; observers with a fullness, nearness and the specification; the proposition ready; the
fallback and the master oracle; sites; safe readers, menus, offers, winners; rewards, penalties,
two-way and global families; exact maxima and near-maxima; tangents and square roots of rewards;
kernels, knotted, petit and boxed families; contexts; rich spaces, laws and families; token racks
and mints; wealth and full stock; rich zones, subobjects, relations, maps, flags and chart points.
The report has the detail.
- *SimultaneousNearMinimizers* (target #41572). It proves that the oracle is ready (its filed §21,
  which restates the declaration `ready` of `EllipticRank/Particle/Ready.lean`). It cites §§1–2 here
  as "cited and not restated". It is a consumer, not an overlap: it owns the proof of ready, this
  part owns the class, the fallback, the master oracle and everything built on them (G3).
- *NonstandardExtensionsAndTransfer* (design #42755). Its filed §5(e) is the near-maximum of one
  internal map in an ultrapower. Filed §3(b) here is the same fact for all internal predicates on
  readers at once, with one internal selector, in the collection's universe; §10(c) is its reading
  in R_G. NET's triage lists this part as a consumer of §5(e) "as comparison". It stays a
  comparison (G6).
- *AmenableGroups* §1.3 (main). It states the bound of a positive functional by its value at an
  order unit, through Tau Ceti's `PositiveLinearMap.abs_apply_le_mul_norm`. Filed §4(c) names it as
  a comparison for the bound of a supported form; it stays one (G6).
- *HyperfiniteLengthCategories Parts I–IV.* Suppliers. Their triages list this part among their
  consumers. Part IV's brief names "rich flags and chart points (Part V §§16–17)" as owned here.
  None of them restates the oracle, rewards, petit or rich families.
- *HyperfiniteLengthCategoriesPartVI* (#41557) and the other targets listed under Consumers cite
  this part by section and restate other files of the library. None restates a file restated here.
- *Main and the open heads.* `roadmaps grep` finds no selection or master oracle, observer with a
  fullness, positive normalised form, token rack or mint, full stock, reward-like or penalty-like
  payoff, two-way family or legal family. "Rich famil" occurs only as the extension-rich families of
  model theory (RandomGraphs, a homonym); "near-maxim" only for real functionals in
  EntireCurvesAndGeneralTypePartII, ContinuousRankLatticesAndFiltrationsPartII and
  ArakelovDegreesOnArithmeticGaussianGeometriesPartII (other objects); "internal form" only in its
  group-theoretic sense.
- *Libraries.* Mathlib has `PositiveLinearMap`, Finset cardinalities, `exists_lt_of_lt_csSup`,
  `Real.add_one_le_exp` and `pow_add_mul_le_add_pow`; Tau Ceti has
  `PositiveLinearMap.abs_apply_le_mul_norm`. Neither has internal types, readers of worlds,
  observers, rewards or rich families.

## Scope

**What this part owns.** Four layers, as filed and named by their mathematics.

1. *The selection oracle* (filed §§1–4).
   - Tickets (elements of the alphabet of 32 letters of Part I §1(a)), worlds (finite sets of
     tickets), readers and forms; forms supported on a property of worlds; the internal readers,
     menus and fitting sets; width, precision and ceiling; low scales, thin and guarded elements,
     the window Box and the comparison Wins (§1).
   - Observers with a fullness, nearness to an observer (a filter), the specification and the
     proposition ready (§2).
   - Near-maxima of a real function on a predicate; the internal selector at the empty world; the
     fallback observer; the existence, without hypothesis, of an observer with fullness ready that
     satisfies the specification; the master oracle and sites (§3).
   - Realisation by one internal form; the evaluation calculus: legality, linearity, positivity,
     the bound by a uniform bound, the full clause, and blends against slim measures (§4).
2. *Rewards* (filed §§5–10).
   - Safe readers, offers, rewards, penalties, two-way and global families, viable menus and
     winners (§5).
   - Selecting winners (§6).
   - Global families and rewards: closure rules and the passages between legal, global and reward
     (§7).
   - Arithmetic of rewards, coarsening to a smaller scale and refinement to a larger low scale
     (§8).
   - Integrals of rewards against slim measures of moderate mass (§9).
   - Exact maxima on fibres, attained by internal selectors; maxima of global families over every
     internal type; tangents; powers and square roots (§10).
3. *Petit and rich families* (filed §§11–14).
   - Relations on a kernel; knotted, petit and boxed families; contexts Extend(D); gluing; integrals
     over varying domains; masks (§11).
   - Rich spaces, rich laws and rich families over index types of the probes' level that need not be
     testable; products, subtypes and the tuple space (§12).
   - Token racks and mints, stocked and minted families; reward-like and penalty-like payoffs;
     optimisation over stocked families (§13).
   - The classes wealth and full stock of a length category; the zone space (§14).
4. *Richness of the operations* (filed §§15–17). Rich zones, subobjects, relations and maps (§15);
   rich flags, with lifts and two-flag lifts (§16); rich chart points (§17).

The order is forced. Offers are read through the evaluation calculus (§4) and selected by the
specification (§3(d)). Petit families are global and split like rewards (§11(a) uses §7). Rich
spaces need kernels (§11). Token racks need rich laws (§12) and exact maxima (§10(e)). Wealth needs
two-way families (Layer 2) and rich spaces (§12). Layer 4 needs §14 and Parts III–IV.

**Headlines of this part** (what Part VI and the other consumers take): the class of observers and
the specification (§2), the existence of the master oracle without hypothesis (§3(d)), the
evaluation calculus (§4), selection of winners (§6(d)–(e)), the reward calculus (§§7–9), exact
maxima (§10(a)–(e)), petit families and their splitting rules (§11(a)), optimisation over stocked
families (§13(c)–(d)), wealth and full stock (§14), and rich chart points (§17(a)–(b), the axiom
(R) of Part VI).

**Imported by name and section, never restated** (the filed "Owned elsewhere" list, by the filed
ids of each part until its design maps them, G1):
- *HyperfiniteLengthCategories* (Part I): §1(a) (alphabets); §§4–6 (internal types, αˢ, transfer
  and ★, internal maps, predicates and subtypes, `Dyn` and box, internal products and dependent
  pairs; cited ids §§4(b), 5, 5(e), 6(d)); §7(c) (exp and log on ℝˢ); §8 (testable types, probes,
  retracts; §8(c)–(d)); §§9–12 (spaces, laws, plots, legality, closure rules, packing, sections;
  cited ids §§9(a), 9(d), 10(b)–(c), 11(a)–(b), 12(a), 12(c)).
- *HyperfiniteLengthCategoriesPartII*: §1(b) (laws of ≼_g, ≺_g, ≤ₐ_g, =ₐ_g); §2(b), (d), (e)
  (horizon, scales, moderate and tiny, testable iff |I|ₕ ≼_H 1); §4(a) (density); §6(a)–(c)
  (R_G, val, res, √); §7(b)–(c) (legal residue families, small types); §8(b)–(c) (extrema); §9(b)
  (the mesh); §10(a), (d), §11(b)–(e), §12 (measures, residue integrals and sums).
- *HyperfiniteLengthCategoriesPartIII*: §4 (length categories at G with signature and the predicate
  (O)); §6(b), (d) (⊓, ⊔, where); §9(c) (dim of subobjects and leakage); §§10–12 (descending wire
  maps, relations, maps); §15(a), (d)–(e), §16(d) (Π, ⋀, ⋁).
- *HyperfiniteLengthCategoriesPartIV*: §1 (grains); §2(b) (the legality criterion for flags);
  §§3–4 (cutwise and cone operations); §5(b), §6(a) (the mesh measure, the two-flag lift "cross");
  §7 (trace, over, d₁, leak); §10(c) (moment, pairing); §12, §12(d) (charts, unit); §13(a)–(b)
  (points of a chart and their operations).
- *Mathlib*: `Real.add_one_le_exp`, `exists_lt_of_lt_csSup`, `pow_add_mul_le_add_pow`,
  `Finset.card_union_le`, `Finset.card_image_le`. All are present at the pin
  (`Analysis/Complex/Exponential.lean`, `Order/ConditionallyCompleteLattice/Basic.lean`,
  `Algebra/Order/Ring/Pow.lean`, `Data/Finset/Card.lean`).

Every one of these ids exists in the filed text of its part (report, "Supplier ids").

**Not in this part** (as filed):
- the proof that the oracle is ready (SimultaneousNearMinimizers, a consumer, G3);
- the flag arena, its views and flag geometry (Part VI);
- the tactics `is_internal`, `rich`, `small_hoist`, `trop` and `rtrop`. They are described in words;
  the roadmap states the rules they apply (§§7–17), never the tactics. `Rich/Tactic/Signs.lean`
  (ordinary sign facts registered for `rich`) and the tactic code files are not restated.

## Corrections and conventions (binding on the design)

- **G1. Filed numbers stay readable.** Seventeen other filed targets (Part VI and sixteen outside
  the family) cite this part by its filed `§k(x)` (Consumers). The design keeps the section numbers §1–§17 and the clause
  letters, numbers its headings `### k.n` with k the filed section, and records one Conventions
  table that maps every filed `§k(x)` to its heading. It may split a long section (§§7, 8, 11, 15,
  16) into several `k.n` in its layer, keeping k. Every id the citers use exists in the filed text
  (checked: §§1(a)–(d), 2(a)–(d), 3(d), 4(a)–(e), 5, 7(a), 8(b), 11(a)–(c), 11(e), 12(a)–(b),
  13(a)–(d), 14(c), 15(b)–(c), 17(a)–(b) among them).
- **G2. Citations.**
  - The manuscript M2 (OAI26TSF) is cited by printed number and printed page, never by lines of
    `build/main.tex`, which the filing uses (`MS l.…`): §7.3.2 "Compatible choices on overlapping
    lists" with Definition 7.5 and Theorem 7.6, p. 130; Definition 7.8 with the second paragraph
    after it, and Definition 7.10, p. 132. Printed pages equal page positions at commit 25d68c0
    (running heads read on pp. 131–132).
  - The formal library (OAI26lib) is cited by file path and declaration name at commit 25d68c0,
    never by line numbers, as Part I (C5), Part III (C2) and Part IV (C3) prescribe. Abbreviations
    as filed: `Or` = `lean/OAI/NumberTheory/EllipticRank/Oracle`, `Ri` =
    `lean/OAI/NumberTheory/RankCircuits/Rich`, `RT` = `Ri/Tactic`. The filed line ranges were all
    checked against the files (report) and serve only as working references.
- **G3. Direction of supply.**
  - Needs lines cite only earlier sections, Parts I–IV, Mathlib and Tau Ceti. Never Part VI,
    SimultaneousNearMinimizers or any other consumer.
  - The filed §3 Relation names `EllipticRank/Particle/Ready.lean` (declaration `ready`). That file
    is restated by SimultaneousNearMinimizers §21 (filed), which cites §§1–2 here. The mention stays
    a prose pointer ("ready is proved in SimultaneousNearMinimizers"); ready stays a definition
    here, and no statement of this part assumes it (filed Scope).
  - NonstandardExtensionsAndTransfer, AmenableGroups and the manuscript are comparisons (G6) and
    never enter a Needs line.
- **G4. The oracle as a parameter.** The library defines the master oracle by a choice on the
  existence theorem of §3(d) (`Or/Defs.lean`: `master`, by `has.choose`), and `Site`, `Safe`,
  `Offers`, `Reward` and `Global` read it. In `Suggested.lean` no definition may rest on a sorried
  proof, and the gate rejects `.choose` in a definition. The routes of §§5–17 use the master oracle
  only as an observer that satisfies the specification. Its fullness matters only through the full
  clause of §2(a), which only §4(d) uses, and no section after §4 uses §4(d) (report, "What Layers
  2–4 use of the oracle"). So:
  - §3(d) is stated as a theorem: some observer with fullness ready satisfies the specification;
  - sites, safe readers, offers, viable menus, winners, rewards, penalties and two-way families
    (§5), and everything of §§6–17 that mentions them, are stated relative to an observer ω, of any
    fullness, that satisfies the specification, given as a parameter (sites are properties that
    hold near ω);
  - the master oracle is the instance at one observer given by §3(d), and the filed statements
    about master are that instance. Consumers that cite "reward" or "master" read them there.

  This is the general final target G-A below. Wealth (§14) contains a two-way clause and so is
  relative to ω as well.
- **G5. The parameters.** width, precision and ceiling are the collection's fixed elements of ℝˢ
  (§1(c)), and the consumers need exactly these (SimultaneousNearMinimizers uses width). The routes
  of §§2–17 use precision and ceiling only through two facts, precision ≥ 2 and
  ceiling ≥ 2·precision (§1(d)), and width only in the full clause of §2(a) and in §4(d) (report). The design therefore records the general
  form G-B below, beside the filed one: Layers 1–4 for a parameter triple (w, p, c) in ℝˢ with
  p ≥ 2 and c ≥ 2p, with "low", "thin", "guarded", Box and Wins read at (p, c). It either develops
  the layers at a triple and derives the filed sections as the instance (recommended, with G4), or
  states the filed sections and records G-B with routes that read verbatim at a triple.
- **G6. Comparisons, not inputs.**
  - NonstandardExtensionsAndTransfer §5(e) (one internal map in an ultrapower) is the counterpart of
    §3(b) and §10(c), as filed. If Part I's design establishes the universe as an elementary
    extension of a full structure (Part II's G6), the Relation line may say that §3(b) is NET §5(e)
    at each menu together with internal choice; the route stays as filed.
  - §4(c): for an ordinary form supported on all worlds, |σ(f)| ≤ B when |f| ≤ B follows from
    σ(constant B) = B and positivity at B − f and B + f, two lines. The design writes this route
    and names, in the Relation line, Tau Ceti's `PositiveLinearMap.abs_apply_le_mul_norm`, the
    declaration that AmenableGroups §1.3 states, for the bounded functions on worlds with unit 1.
  - The manuscript lines of the filed preamble ("The manuscript, one line per difference") become
    Relation lines at §§2, 3, 5, 10 and 12 with the printed locators of G2. They were checked
    against the text (report).
- **G7. Homonyms.** The README's Conventions name these once:
  - *world*: Part I's worlds are the points of its world ultrafilter (Part I §3); here a world is a
    finite set of tickets. Use a distinct word (for example "ticket world") or say so.
  - *box*: the window Box(x) of §1(c), the box of an element of `Dyn` and boxed families (Part I
    §6(d), §11(b) here), and the box of a flag (Part IV; §16(a) here) are three objects. Rename the
    window (for example "x is in the window").
  - the "line measure" of the filed §16(c) route is Part IV §5's *mesh measure*; use Part IV's name.
  - *site*, *token*, *menu*, *reader*, *observer*, *reward*, *penalty*, *petit*, *rich*, *wealth*,
    *full stock* are the collection's words, defined at first use. A site is not a Grothendieck
    site; the tokens here are not those of PressureLawsAndTaggedPacketsPartIX's token lemma.
- **G8. Statuses.** As filed: T2 for §10(g), §11(c), (e), (f), §15(c)–(d), §16 and §17(a)–(b);
  definitions for §5 and §14(a); T1 elsewhere. Part VI §9 takes §17(a)–(b) at T2, and its filing
  says so. The Check-free T1 routes are complete from the cited sections (report).
- **G9. The fallback.** By §3(c), when ready fails the master oracle is evaluation at the empty
  world, and every statement of this part holds for that observer too. The README says so in its
  Scope: the locality of answers of M2 Theorem 7.6 enters the collection only through ready,
  proved in SimultaneousNearMinimizers, and no statement here asserts it.
- **G10. The acceptance test.** `Suggested.lean` imports the `Suggested` modules of Parts I–IV
  once they are on main, as 31 `Suggested.lean` files on main import another roadmap's (Part III's
  C6 plans the same). It states, with only the definitions they need:
  - the definitions of §§1–2 (worlds, readers, supported forms, fitting sets, observers, nearness,
    the specification, ready);
  - §3(d) as an existence theorem, G-A and G-B;
  - §6(d), §10(a)–(c), §13(c)–(d), §14(c), §15(a), §16(c)–(d) and §17(b).

  No definition rests on a sorried proof (G4), no `.choose` in a definition, no `set_option`.

## Final targets

Each filed section is a final target at the filed generality, with the changes of G2–G7. The
locator is the filed section; the Lean locators are files and declarations of OAI26lib at commit
25d68c0 (triage checked every named declaration and every line range of the filing). Notation: G is
a scale, ≤ₐ and =ₐ are at G, ω an observer satisfying the specification (G4), "safe", "offers" and
"reward" at ω.

1. **Tickets, worlds, readers, forms; the parameters** (filed §1(a)–(d); `Or/Spec.lean`: `Ticket`,
   `World`, `Reader`, `Form`, `Supports`, `Supports.mono`, `width`, `precision`, `ceiling`, `Low`,
   `Thin`, `Worlds`, `Read`, `Menu`, `Fits`, `Box`, `Wins`, `fits_empty`, `fits_singleton`,
   `Fits.union`, `fits_range`; `Or/Select.lean`: `precision_ge`, `ceiling_ge`; `Or/Defs.lean`:
   `Guarded`).
   - (a)–(c) the definitions, with monotonicity of support in the property.
   - (d) precision ≥ 2 and ceiling ≥ 2·precision; the empty set and singletons fit; unions of two
     fitting sets fit; the range of an internal map on a testable type is a fitting set.
2. **Observers, nearness, the specification, ready** (filed §2(a)–(d); `Or/Spec.lean`: `Observer`,
   `Observer.around`, `of_around`, `agree`, `agreeAll`, `Spec`, `Ready`).
   - (a) observers with fullness full; (b) nearness is a filter, what holds near ω holds at ω, and
     agreement near ω on one reader and on a testable family; (c) the specification; (d) ready.
3. **The fallback and the master oracle** (filed §3(a)–(d); `Or/Fallback.lean`: `approx_exists`,
   `blank`, `optimizeBlank`, `fallback`, `has`; `Or/Defs.lean`: `master`, `spec`, `Site`).
   - (a) near-maxima of a real function bounded above on a nonempty predicate;
   - (b) one internal selector near-maximises the value at the empty world on every nonempty menu
     bounded above there, for any ε > 0;
   - (c) if ready fails, evaluation at the empty world is an observer with fullness ready that
     satisfies the specification;
   - (d) some observer with fullness ready satisfies the specification (a theorem, G4); master is
     one; sites, "all" and S ∩ T.
4. **Realisation and the evaluation calculus** (filed §4(a)–(e); `Or/Realize.lean`: `Realizes`,
   `realizations`, `legal_eval`; `Or/Eval.lean`: `Observer.eval_const`, `eval_add`, `eval_smul`,
   `Bounded` and its closure, positivity and the bound; `Or/Blend.lean`: `blend`, `blend_apply`,
   `Observer.eval_blend`).
   - (a) realisations form a proper filter; ω.eval is legal; (b) ℝˢ-linear with eval(constant x) =
     x; (c) bounded readers, positivity, monotonicity, |ω.eval f| ≤ b; (d) the full clause;
     (e) blends against slim measures.
5. **Safe readers, offers, rewards, global families** (filed §5(a)–(d), definitions;
   `Or/Defs.lean`: `Safe`, `Offers`, `Offers.shrink`, `Reward`, `Global`; `Ri/Tokens.lean`:
   `Penalty`, `TwoWay`; `Or/Select.lean`: `Viable`, `Winner`).
6. **Selecting winners** (filed §6(a)–(e); `Or/Select.lean`: `Low.thin`, `Wins.res`,
   `Offers.viable`, `Winner.attains`, `Viable.winner`, `Low.guarded`, `Guarded.box`,
   `select_blank`, `select`, `attain`).
7. **Global families and rewards** (filed §7(a)–(c); `Or/Global.lean`, `Or/Base.lean`,
   `RT/Arithmetic.lean`): the closure rules of global families and rewards, and the passages legal
   ⇒ global on testable types, global ⇒ legal, reward ⇒ legal, reward ⇒ global on testable types or
   on blank-evaluated menus, global ⇒ reward.
8. **Arithmetic of rewards; coarsening; refinement** (filed §8(a)–(d); `Or/Ops.lean`,
   `RT/Arithmetic.lean`, `Ri/Chart.lean`: `Penalty.coarsen`, `TwoWay.coarsen`; `RT/Refine.lean`:
   `Low.exists_gt`, `Viable.refined`, `Viable.exists_offers`).
9. **Integrals of rewards** (filed §9(a)–(b); `Or/Blend.lean`: `safe_blend`, `mix`, `offers_mix`;
   `Or/Sum.lean`: `Global.reval`, `Reward.reval`, `rexpect`, `sumOn`, `sum`).
10. **Exact maxima; tangents; square roots** (filed §10(a)–(g); `Or/Maximize.lean`:
    `Reward.maximize`, `exists_maxOn`, `exists_max`, `Global.maximize`, `Reward.of_max`,
    `Global.of_max`; `Ri/Optimization.lean`: `Reward.which_max`; `RT/Convex.lean`; `RT/Sqrt.lean`).
    (a)–(f) T1, (g) T2.
11. **Kernels; knotted, petit and boxed families; contexts; varying domains; masks** (filed
    §11(a)–(f); `Ri/Petit.lean`: `OnKernel`, `Petit`; `Ri/Space.lean`; `RT/Knotted.lean`:
    `Knotted`; `RT/Small.lean`; `Or/Context.lean`: `Boxed`, `Extend`; `Or/AutoInt.lean`;
    `RT/Internal.lean`; `RT/Primitives.lean`; `RT/Split.lean`; `Ri/Glue.lean`: `reunite`;
    `RT/Sums.lean`; `Ri/Mask.lean`). (a), (b), (d) T1; (c), (e), (f) T2.
12. **Rich spaces, laws and families** (filed §12(a)–(c); `Ri/Space.lean`: `RSpace`, `RLaw`,
    `Richly`; `Ri/Supply.lean`: `RSpace.prod`, `SendsRich`; `Ri/Tuple.lean`: `RSpace.tuple`;
    `RT/Families.lean`; `RT/Split.lean`).
13. **Token racks; optimisation over stocked families** (filed §13(a)–(d); `Ri/Tokens.lean`:
    `TokenRack`, `Stocked`, `TokenMint`, `Minted`; `Ri/Supply.lean`; `Ri/Optimization.lean`:
    `RewardOn`, `PenaltyOn`, `Stocked.max`, `Stocked.min`, `Stocked.reward`, `Stocked.penalty`).
14. **Wealth and full stock** (filed §14(a)–(c); `Ri/Wealth.lean`: `Wealth`, `rzoneSpace`,
    `rich_zone_iff`, `rich_sub_iff`, `FullStock`, `minted_sub`, `stocked_sub`; the predicate (O) is
    `rplot` of `RankCircuits/HX/Basic.lean`, Part III §4). (a) definitions; (b)–(c) T1. Wealth and
    full stock are hypotheses on a length category; no statement asserts them of a given one.
15. **Rich zones, subobjects, relations and maps** (filed §15(a)–(d); `Ri/Zone.lean`,
    `Ri/Image.lean`, `Ri/Meet.lean`, `Ri/Join.lean`). (a)–(b) T1; (c)–(d) T2.
16. **Rich flags** (filed §16(a)–(d), T2; `Ri/Flag.lean`, `Ri/Zip.lean`, `Ri/Cone.lean`,
    `Ri/Lift.lean`: `reward_cross`, `penalty_cross`, `twoway_cross`, `reward_lift`, …;
    `Ri/Pair.lean`: `twoway_tr`, `twoway_over`, `twoway_d₁`, `twoway_leak`, `twoway_moment`,
    `twoway_pair`).
17. **Rich chart points** (filed §17(a)–(c); `Ri/Chart.lean`: `Petit.represent`, `Lively`,
    `rspace`, `rich_showFlag`, …). (c) T1; (a)–(b) T2. (a)–(b) is the axiom (R) of Part VI §9.

### General statements beside the filed ones (principle 3)

- **G-A, rewards relative to an oracle** (G4). For every observer ω, of any fullness, that
  satisfies the specification: the definitions of §5 read at ω (sites are the properties that hold
  near ω), and the statements of §§6–17 at ω, with the routes as filed (master replaced by ω). The
  filed statements are the instance at the master oracle. Fullness and width enter none of them.
- **G-B, parameters** (G5). Layers 1–4 for a triple (w, p, c) in ℝˢ with p ≥ 2 and c ≥ 2p: the
  definitions of §§1(c), 2 and 5 at (w, p, c), and §§1(d) (the fitting clauses), 2(b), 3(a)–(d),
  4 and 6–17 at every such triple. The filed triple is an instance by §1(d).

Every filed route was checked by hand where it is T1 (report, "Checks of the filed mathematics"),
and every restated file contains no `sorry`, `axiom` or `native_decide` (triage grepped all 46).
The manuscript comparisons are Relation lines, not targets.

## Suppliers

On the board (must precede this roadmap in the merge order; none is in `merge-order/ORDER.txt`
yet):
- **HyperfiniteLengthCategories** (Part I; triaged `design`, design job #42849): §§1(a), 4–12, as
  under Scope. The Base.
- **HyperfiniteLengthCategoriesPartII** (triaged, design job #42868): §§1(b), 2(b), 2(d), 2(e),
  4(a), 6(a)–(c), 7(b)–(c), 8(b)–(c), 9(b), 10(a), 10(d), 11(b)–(e), 12.
- **HyperfiniteLengthCategoriesPartIII** (triaged, board PR #42874): §§4, 6(b), 6(d), 9(c),
  10–12, 15(a), 15(d)–(e), 16(d). Its triage lists this part as a consumer of §§4, 6, 9–17.
- **HyperfiniteLengthCategoriesPartIV** (triaged, board PR #42871): §§1, 2(b), 3–4, 5(b), 6(a),
  7, 10(c), 12, 12(d), 13(a)–(b). Its triage lists this part as a consumer of these ids.

Comparisons, never inputs (G6): NonstandardExtensionsAndTransfer §5(e) (design #42755);
AmenableGroups §1.3 (main) with Tau Ceti `PositiveLinearMap.abs_apply_le_mul_norm`
(`TauCeti/Analysis/Normed/Order/PositiveLinearMap.lean`).

Mathlib, at the pin: as under Scope.

Additions to suppliers: none. The filing asks no supplier for an addition, and none is needed:
every input is stated in the supplier's filed text at the id cited (report, "Supplier ids").

Merge order: after Parts I–IV, and so after their suppliers (NonstandardExtensionsAndTransfer,
ValuationsOfOrderedFields, MetricUltraproductsOfNormedRings at line 512 of `merge-order/ORDER.txt`,
ContinuousRankLatticesAndFiltrationsPartIII, MatroidOptimization); before Part VI,
SimultaneousNearMinimizers and the other consumers below.

## Consumers

Filed targets that cite this part by section, read from their issue texts (data). Each item lists
the ids it cites.

- **HyperfiniteLengthCategoriesPartVI** (#41557): §§5(c), 11(a), 12(a), 17, 17(a)–(b) (the axiom
  (R) of its arena of views, §9 there, at T2).
- **SimultaneousNearMinimizers** (#41572): §§1, 1(a)–(d), 2, 2(a), 2(c), 2(d). It proves ready.
- **GlobalAndLocalRegisters** (#41566): §§1–4, 1(a), 1(d), 2(b), 2(d), 3, 4(b)–(d), 11(b);
  **GlobalAndLocalRegistersPartIII** (#41568): §§1(b), 2(a), 2(d), 3(d), 4, 4(a)–(c), 4(e);
  **GlobalAndLocalRegistersPartIV** (#41569): §2(d); **GlobalAndLocalRegistersPartV** (#41571):
  §§2–4, 2(b), 2(d), 4(e), 11(b).
- **InterpolationAtRetainedPlaces** I–V (#41808–#41812): §2(d); Part II also §§1–2, 1(c).
- **VerticalFluxReductionPartII** (#42192): §§1, 1(a), 3–4 (forms supported on worlds, the master
  oracle).
- **RestrictionToSynchronizedIntervals** (#42327): §§1(c), 5, 7–8, 7(a), 8(b), 11, 11(a), 11(c),
  12, 12(a), 12(b), 13, 13(a)–(c), 14, 14(c), 16; **RestrictionToSynchronizedIntervalsPartIV**
  (#42330): §1(c); **RestrictionToSynchronizedIntervalsPartVIII** (#42334): §§1(c), 2(d).
- **InternalWeakCurves** (#42777): §§5, 8(b), 11–15, 11(a), 13(a), 13(c), 13(d), 14, 14(c), 15(b);
  **InternalWeakCurvesPartII** (#42778): §§5, 8(b), 11–15, 11(a), 11(e), 15(b)–(c).
- Through these and Part VI, the family's top-level statements (TateShafarevichFiniteness,
  RankAndOrderOfVanishing, ZerosOfEllipticLFunctions, open pull requests); none cites this part
  directly.

None of them asks this part for an addition.

## Sources

- **OAI26TSF (M2).** OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over
  number fields*, OpenAI Math Release preprint, December 19, 2026 edition.
  - Where: the authors' repository openai/math at commit 25d68c0, `paper.pdf` in the preprint's
    folder. Apache-2.0; licence class author-page; certified in `sources.toml` under the same key as
    the manifests of Parts I and II. Machine-written, not refereed.
  - Locators checked in the text (printed pages equal page positions): §7.3.2 "Compatible choices on
    overlapping lists", Definition 7.5 "Local answers" and Theorem 7.6 "Simultaneous selection",
    p. 130; Definition 7.8 "Legal scalar families" with the second paragraph after it (closure,
    internal choice of simultaneous maximisers up to negligible error on the nonempty fibres of an
    internal partition) and Definition 7.10 "Family axioms" (allowed index sets), p. 132. Every claim
    of the filed preamble about them agrees with the text.
- **OAI26lib.** The formal library of openai/math, `lean/OAI/NumberTheory`, at 25d68c0. Apache-2.0;
  author-page; certified; keyed by `EllipticRank/Oracle/Spec.lean`. The other 45 files named in
  the filing (the 13 other `Oracle` files, the 19 `Rich` files, the 11 `Rich/Tactic` files restated,
  `RankCircuits/HX/Basic.lean` and `EllipticRank/Particle/Ready.lean`) were read at the same commit
  through the sources service. Every filed declaration locator matches its declaration, and every
  filed line range lies in its file (report).
- **The tree.** The filed texts and triage briefs of Parts I–IV and VI, of NonstandardExtensionsAndTransfer
  and of SimultaneousNearMinimizers (board issues and packages); AmenableGroups on main.
- No book or paper is needed, and every text could be read, so there is no `needs-references.toml`
  request.

## Risks

- **R1. Sequencing.** Parts I–IV are triaged; none has a design yet and none is in the merge order.
  The design waits until they are accepted and ordered, then maps G1's ids through their
  Conventions tables. Re-planning internal types, residue fields, length categories or flags here is
  not an option.
- **R2. The acceptance test.** Every object here rests on Parts I–IV (ℝˢ, internal types, legality,
  scales, R_G, length categories, flags, charts), and neither Mathlib nor Tau Ceti has any of them.
  G4 removes the one definition that would rest on a sorried existence (the master oracle); G10
  lists what to state. If Parts I–IV choose a structure of parameters instead of definitions (Part
  I's G1, Part IV's Risks), this part's statements take the same structure. Elaboration time must be
  watched: §§7, 8 and 11 have long clause lists.
- **R3. Unrefereed source.** The library and the manuscript are machine-written and unrefereed,
  consulted as text, nothing built. Triage checked by hand the mathematics of §§1(d), 3, 4(a),
  4(c), 6(a)–(d), 8(d), 10(a), 10(f) and the comparisons with M2 (report). It found no error. The
  design rechecks what it rewrites.
- **R4. Citers already use filed numbers** (G1). Renumbering without the Conventions table would
  leave seventeen targets citing ids that do not exist.
- **R5. The fallback** (G9). A reader may take the master oracle for M2's local answers. The README
  must say that it is the fallback unless ready holds.
- **R6. Universe levels.** Rich spaces and token racks quantify over internal types of the probes'
  level (level 3 in Part I §8(b)). If Part I's design changes that level or generalises the universe
  (its G1, stage systems), this part follows.
- **R7. Homonyms** (G7): world, box, mesh/line measure, site, token.
- No foundation far above the library is needed. Every route uses Mathlib (sSup, exp, Bernoulli's
  inequality, Finset cardinalities), Parts I–IV and earlier sections.
