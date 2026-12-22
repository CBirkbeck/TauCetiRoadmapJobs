Verdict: design
Name: SimultaneousNearMinimizers
Base: none
Owner: none

# Simultaneous near minimizers: the sparse obstruction of a challenge game, the selection lemma on feasible convex systems, trees of local responses, and the readiness of the selection oracle

Filed as board issue #41572. The design reads the whole filed text in
`packages/SimultaneousNearMinimizers/filed.md`, which is the specification. This brief records the
verdict and binds the design to the items G1–G9 below. The most important:
- G1: other filed targets cite this roadmap by its filed numbers (`§17`, `§17(d)`, `§21`), so the
  numbers stay;
- G2: the separation step of §11 is statement (2) of the addition that SimultaneousFeasibilityOfPrices
  plans for ConvexAnalysisAndDuality Layer 1. This roadmap cites that addition and does not state it
  again;
- G3: the selection lemma and the responses (§§9–14) also hold for a compact convex set in any real
  topological vector space with continuous affine queries. That is the generality of the manuscripts'
  definitions, and it is a final target beside the filed coordinate form.

**Why `design`.** This roadmap stands alone: the filing has one part and continues no roadmap.
- Layers 1–3 (§§1–15) are ordinary finite mathematics: a game on rows, a deterministic flow,
  Carathéodory thinning, Helly pins, separation, and a selection lemma for convex systems.
- Layer 4 (§§16–21) applies them in the universe of HyperfiniteLengthCategories. There it proves the
  proposition `ready` that HyperfiniteLengthCategoriesPartV §2(d) defines.
- That family states the class and leaves the proof to this roadmap. HyperfiniteLengthCategoriesPartV's
  brief (G3) names this roadmap as the consumer that owns the proof of ready. So this is not a Part II
  of HyperfiniteLengthCategories, and it is not a duplicate.

**No merge, not a duplicate.** I compared the target, object by object, with every open target and
design on the board, with main and the open roadmap pull requests, and with the pinned Mathlib and
Tau Ceti. The objects were: challenge games, budgets, cost tables and claims; product laws and
thinning of finite-support laws; reference and presented flows, bills, certificates and dockets;
lines of slopes on a discrete torus, panels, diagonal panels; desks, cells, ledgers, deduction with n
cells, feasibility through n; pins by Helly; separation from the nonpositive orthant; the selection
lemma; clocks, queries, menus and responses; trees of responses; the schedule; tickets as a desk; the
shelf queue; trails and their observers; the proposition ready. The report has the detail.
- *HyperfiniteLengthCategoriesPartV* (design #42890). It owns tickets, worlds, readers, forms,
  fitting sets, width, precision, ceiling, Box, Wins (its §1), and observers, nearness, the
  specification and ready (its §2). This roadmap cites them. It is a supplier, not an overlap.
- *GlobalAndLocalRegisters* (triage submitted, board PR #42951). It carries ready as a field of its
  inputs and names this roadmap as its owner. Here only its §1 (levels of cardinality) is used. It is
  a supplier.
- *SimultaneousFeasibilityOfPrices* (design #42751). Its triage (G4) plans the separation lemma as an
  addition A1 to ConvexAnalysisAndDuality and records that this roadmap's §11 uses A1 (2). It is a
  supplier through that addition (G2).
- *NonstandardExtensionsAndTransfer* (design #42755). It lists this roadmap as a consumer of its §7(a)
  (countable saturation), as a comparison only. The manuscripts' route uses countable saturation; this
  roadmap's route does not (filed preamble, 1).
- *Main and the open heads.* `roadmaps grep` finds:
  - no "feasible through", "local answers", "selection oracle", challenge game, docket or shelf queue;
  - "first selection lemma" only in HellyTypeTheoremsAndPiercing 3.1 (open PR #3400). That is
    Bárány's lemma (some point lies in a positive fraction of the simplices spanned by n points),
    another statement with the same name;
  - "near-minimizers" only for variational problems (VariationalMethods, Poincare3D,
    StatisticalLearningTheory, all on main);
  - "thinning" only for point processes (PointProcesses, #417), and "observer" only in control theory
    (KalmanLQGAndSeparation, #3303).

  ConvexAnalysisAndDuality (main) names Mathlib's Carathéodory and Helly theorems in its opening. Its
  1.4 states Farkas' lemma and names Gordan's alternative for a finite family. It has no convex-set
  form; that is SimultaneousFeasibilityOfPrices' addition. MultivariateMomentProblemsAndPositivstellensatze
  5.1 (Richter–Tchakaloff) and ApproximateNashEquilibria 3.1 (the sampling theorem) are on main and
  stay comparisons, as filed.
- *The source files.* No other filed target restates any of the 27 files of
  `EllipticRank/Particle` or `RankCircuits/NSA/ShelfQueue.lean`. Only `Particle/Ready.lean` is named
  elsewhere, as a pointer: HyperfiniteLengthCategoriesPartV, GlobalAndLocalRegisters I and V.
- *Libraries.*
  - Mathlib has every named tool at the pin: Carathéodory, Helly with compactness, the Hahn–Banach
    separations, `closedConvexHull`, `LinearMap.leftInverse`, `ContinuousAffineMap`, Tychonoff,
    exp/log bounds and `Cardinal.beth`.
  - Tau Ceti has Gordan's alternative for finite families (`TauCeti.exists_forall_dual_pos_iff`).
  - Neither has the strict separation of a compact convex set from the nonpositive orthant by a
    probability vector, a selection lemma for convex systems, or anything of the collection's
    universe.

## Scope

**What this roadmap owns.** Four layers, as filed and named by their mathematics. The order is
forced: §12 is proved by contradiction through the obstruction §8(c); §13(c) applies §12 at each
level; Layer 4 transfers §14 and §15(b).

1. *The challenge game and its obstruction* (filed §§1–8).
   - Finite-support laws: permutation invariance of uniform laws, support of bind, thinning to
     #K + 1 atoms with matched integrals (Carathéodory), the product law of a family with its
     resampling identity (§1).
   - Budgets, games, cost tables with values in [1, M], incurred and rival cost, claims, Q and its
     identities (§2).
   - The reference flow, presented flows, support bounds, matching of tests, the bill (§3).
   - Certificates, the predicate "the game can (B, H)", the start (§4(b)) and the finish (§4(c)).
   - Lines of slopes on (ℤ/R³ℤ)², their incidence, panels, installation, diagonal and tested panels
     (§5).
   - Energy and exposure (§6); presentation of the pooled laws (§7); rounds dividing the bound by
     1 + e, and the sparse obstruction: a docket of at most R^(2+20T) rows that no cost table with
     values in [1, M] claims on (§8).
2. *Desks and the selection lemma* (filed §§9–12).
   - Cells, ledgers, desks, deduction with n cells, feasibility through n, and their rules (§9).
   - Pins by Helly's theorem (§10).
   - Separation (§11, a citation, G2).
   - The selection lemma (§12): for a ledger feasible through R^(7+20T) with the box deductions, one
     choice per task can be fixed by comparison cells, keeping feasibility through R.
3. *Responses and the schedule* (filed §§13–15). Clocks and the levels span(n); queries, menus,
   answers, breaks and responses (§13); trees of responses to all short lists of queries at once
   (§14); the explicit schedule sched(p, n) and the window bound (§15).
4. *The passage to the collection's universe* (filed §§16–21).
   - Tickets as a desk (§16).
   - The shelf queue, with two-stage transfer (§17).
   - The parameters size and dial, and the coding of requests (§18).
   - Trails (§19), the observer of a trail (§20), and the headline (§21): some observer with fullness
     True satisfies the specification, so ready holds.

**Headlines** (what the consumers take): the headline §21; the shelf queue §17 (VerticalFluxReductionPartII
cites it); the selection lemma §12 and its general form G-A; the obstruction §8(c); trees of
responses §14; trails §19(b).

**Imported by name and section, never restated** (filed "Owned elsewhere", by the filed ids of each
supplier until its design maps them, G8):
- *HyperfiniteLengthCategories* (HLC). Cited:
  - §1 (alphabets, letters, scrolls, samples with budget and idx, tapes, plane stages and trims;
    §1(c) plane-most properties and capture; §1(d) the preorder);
  - §3 (§3(a) most worlds; §3(b) stages and trims; §3(d) the bound on z_j; §3(e) common upper
    bounds);
  - §§4–5 (representation §4(d), transfer and ★); §§6–7 (internal maps and predicates, hyper
    arithmetic, §7(c) exp, log and ceilings);
  - §8(a) (horizonN) and §13(b).

  §13(e) is a comparison only.
- *HyperfiniteLengthCategoriesPartII*: §1(a) (≼_g; its G2 moves it to ValuationsOfOrderedFields
  §5(d)), §2(a) (the horizon H), §10(a) (finite-support measures and probabilities, with Cauchy–Schwarz).
- *HyperfiniteLengthCategoriesPartV*: §1(a)–(d) and §2(a)–(d).
- *GlobalAndLocalRegisters*: §1(a)–(b), the levels of cardinality.
- *ConvexAnalysisAndDuality*, Layer 1: statement (2) of the section that SimultaneousFeasibilityOfPrices
  adds (G2).
- *Mathlib*: the declarations named in the routes (Suppliers).

**Not in this roadmap:**
- the class itself, which is HyperfiniteLengthCategoriesPartV §§1–2;
- the separation lemma (G2);
- countable saturation, and the manuscripts' model-theoretic route of M1 Theorem 3.26 and M2
  Theorem 7.6. Those are comparisons, as filed;
- every use of ready by later roadmaps.

## Corrections and conventions (binding on the design)

- **G1. Filed numbers stay readable.**
  - Consumers cite the filed numbers: InterpolationAtRetainedPlaces I–V and
    RestrictionToSynchronizedIntervalsPartVIII cite §21; VerticalFluxReductionPartII cites §17 and
    §17(d).
  - Recommended scheme, the family's arrangement (SimultaneousFeasibilityOfPrices G1,
    GlobalAndLocalRegisters C1): the minor id is the filed number. Layer 1 gives 1.1–1.8, Layer 2
    2.9–2.12, Layer 3 3.13–3.15, Layer 4 4.16–4.21.
  - If a check refuses ids that are not contiguous, use 1.1–1.8, 2.1–2.4, 3.1–3.3 and 4.1–4.6.
  - Either way, Conventions carries one table from every filed `§k(x)` to its heading, clause letters
    kept.
  - The filed preamble ("The manuscripts, one line per difference", items 1–7) states nothing. Its
    items become Relation lines (G7). No consumer cites them.
- **G2. Separation is SimultaneousFeasibilityOfPrices' addition, cited.**
  - The filed Needs of §11 reads "SimultaneousFeasibilityOfPrices §16, Needs (statement (2))".
  - That triage (its G4) moves the statement to a new section of ConvexAnalysisAndDuality Layer 1,
    "Alternatives for convex sets" (recommended id 1.5). Statement (2) there reads: for ι finite and
    nonempty, a compact convex K ⊆ ℝ^ι with no point whose coordinates are all ≤ 0 has a probability
    vector p with ⟨p, x⟩ > 0 for all x ∈ K. The route is `geometric_hahn_banach_compact_closed`.
  - That triage also records that this roadmap's §11 uses (2) and should cite it directly. So §11
    cites the ConvexAnalysisAndDuality section and not SimultaneousFeasibilityOfPrices §16, and plans no
    second unit.
  - On *Needs:* lines, use the layer form: "ConvexAnalysisAndDuality Layer 1 (convex sets and cones),
    statement (2) of the section SimultaneousFeasibilityOfPrices adds on alternatives for convex
    sets". Put no bare id inside the parenthesis. Use the exact id elsewhere.
  - ActivationOfProjectedProductsPartII plans two more sections at the end of the same layer (its
    R4), so ids can collide. Take the id that SimultaneousFeasibilityOfPrices' accepted design
    records.
  - The library's own proof (`Particle/Separate.lean`: the private lemma orthant, through Mathlib
    `geometric_hahn_banach_closed_compact`) is named in §11's Relation line. So are Gordan's
    alternative (`TauCeti.exists_forall_dual_pos_iff`) and ConvexAnalysisAndDuality 1.4.
- **G3. The selection lemma in its natural generality (principle 3).**
  - M1 Definition 3.25 and M2 Definition 7.5 allow continuous affine queries on a compact convex
    domain in a product of real lines. The filed §§9–14, like the Lean, take a coordinate set X with
    coordinate queries only.
  - The routes of §§9–14 use no coordinate structure. Locus(s) is closed ∩ compact, hence compact
    and convex. For §10, π : E → ℝ^s, x ↦ (q(x))_(q∈s), is continuous affine: π(locus(t)) is compact
    convex, Helly works in ℝ^s, and π⁻¹(u) is closed and convex. For §11 the map p is continuous
    affine and A1 (2) is applied in ℝ^I. For §12, cmp_e(f, g) = {x : f(x) ≤ (1 + e)·g(x)} is closed
    and convex for continuous affine f, g, and clip reads the values f(x).
  - So the general statement is final target G-A below. Its setting:
    - E is a real topological vector space, Ω ⊆ E is compact and convex;
    - cells are closed convex subsets of E;
    - queries are continuous affine maps E → ℝ (Mathlib `ContinuousAffineMap`, `E →ᴬ[ℝ] ℝ`);
    - keys, pins, menus and responses are read through queries.

    The filed sections are the instance E = ℝ^X with the coordinate evaluations, which Layer 4 uses.
  - The design either develops Layers 2–3 for E and derives the filed forms (recommended), or states
    the filed sections and records G-A with routes that read verbatim.
- **G4. Finite-support laws are HyperfiniteLengthCategoriesPartII's.**
  - Layer 1 reads finite-support measures and probabilities as HLC-II §10(a) states them. That
    triage (G5) puts them through Mathlib's `Finsupp` and Finset sums, and no second calculus is
    developed here.
  - joint(x) (§1(c)) is the law with weights a ↦ ∏_i x_i(a_i) on the finitely many rows with
    a_i ∈ supp x_i. That is an explicit definition (Mathlib `Finset.prod_univ_sum` gives its mass and
    the resampling identity), not a choice; the filed inductive route may stay as a second route.
  - If HLC-II's design states the product of a finite family, §1(c) cites it and keeps only the
    resampling identity and the support clause.
  - §1(b) (thinning) stays here, proved from Mathlib `eq_pos_convex_span_of_mem_convexHull`.
    MultivariateMomentProblemsAndPositivstellensatze 5.1, of which it is the finitely supported case,
    stays a comparison, as filed.
- **G5. The acceptance test.**
  - The Lean defines joint, the bounds b_f of desk_p, clamp, decode, residual and the trail by choice.
    In `Suggested.lean` no definition may rest on `.choose` or on a sorried proof. So joint is
    explicit (G4). The existence clauses of §§16(a), 18(b), 19 and 20(a) are theorems, and the objects
    they give appear only inside the statements of §§19–21.
  - `Suggested.lean` states, with only the definitions they need:
    - Layers 1–3: §1(b), §1(c), §8(c), §10, §12 (filed form and G-A), §13(c), §14, §15(b);
    - Layer 4: §17(b)–(d), §19(b), §20(b), and the headline §21 as `Ready`, read from
      HyperfiniteLengthCategoriesPartV's own declaration.
  - It imports the Mathlib modules these need (Analysis/Convex/Caratheodory, Analysis/Convex/Radon,
    Analysis/LocallyConvex/Separation, Analysis/Convex/Topology, Topology/Algebra/ContinuousAffineMap,
    the exp/log files), and the `Suggested` modules of HLC I, II and V once they are on main. Layers
    1–3 need nothing of HLC but the finite-support measures of HLC-II §10(a).
  - No `set_option`. Elaboration time must be watched in §§5–8 (long arithmetic) and in Layer 4
    (transfer).
- **G6. Homonyms.** Conventions names each once and renames where this roadmap collides with its own
  suppliers.
  - *tape*: §2(b)'s sequence of lots vs. HLC §1's tapes of a sample, which §17 uses. Rename §2's (for
    example "lot sequence").
  - *world*: HLC §3's points of the world ultrafilter (§17(d)) vs. HLC-V §1(a)'s finite sets of
    tickets (§§16, 20). Follow HyperfiniteLengthCategoriesPartV G7.
  - *Box, boxed, window*:
    - "boxed" cost tables (§2(b), values in [1, M]) vs. HLC-V's boxed families and HLC's box of
      `Dyn`. Say "a cost table with values in [1, M]".
    - Box(x) is HLC-V's; HLC-V G7 may rename it "window".
    - Avoid "window" for §18(a)'s bound (the library's lemma window).
  - *request*: §18(b)'s requests (queries over readers) vs. HLC §3(a)'s requests (maps ℕ → ℕ).
  - *base*: §16(c)'s ledger base(p, W, N) vs. HLC §4's ultrafilters base_j.
  - *span, level*: §13(a)'s span(n) collides with linear span (§1's Relation). §13(b)'s "level n" of a
    response is neither GlobalAndLocalRegisters' level of cardinality nor a universe level. Rename
    both (for example "reach(n)" and "at tier n").
  - *capacity*: §17's capacity ∈ ℕˢ vs. the register capacity of GlobalAndLocalRegisters.
  - *Words used with another meaning elsewhere on the board:*
    - cell and pin (SimultaneousArithmeticRealization I); desk (PressureLawsAndTaggedPackets IV, V,
      X, XI; InterpolationAtRetainedPlaces I); ledger (PressureLawsAndTaggedPacketsPartXI);
    - panel (ObstructionToMixingPartII, NoPatchRuleByDiagonalization's panel certificate); clock
      (SamplingFromExpandingNets); schedule (SimultaneousFeasibilityOfPricesPartII's doubling
      schedule);
    - game (ApproximateNashEquilibria's normal-form games); certificate (LocalCertificationOfGraphProperties);
      thinning (PointProcesses); observer (KalmanLQGAndSeparation); "selection lemma"
      (HellyTypeTheoremsAndPiercing 3.1).
- **G7. Citations.**
  - The manuscripts are cited by printed number and page, never by lines of `build/main.tex`,
    which the filing uses (`MS1 l.…`, `MS2 l.…`). Printed pages equal page positions, checked on the
    running heads.
    - M1 (OAI26BSD): §3.3.2 "Simultaneous choice of near minimizers", p. 45. Definition 3.25,
      Theorem 3.26 with (3.9) and Lemma 3.27, p. 46. The proof of Lemma 3.27, pp. 47–49 (Brouwer's
      fixed point theorem p. 47). The proof of Theorem 3.26, pp. 49–50 (the prescription of a cost
      outside [1, M] p. 50).
    - M2 (OAI26TSF): §7.3.2 "Compatible choices on overlapping lists", Definition 7.5, Theorem 7.6
      with (7.1), p. 130. The proof, pp. 130–131 (R_(j+1) = ⌊√R_j⌋ p. 131).
  - The seven preamble items become Relation lines at the sections each names (among §§8, 10, 12,
    13, 16–19 and 21). Each was checked against these pages (report).
  - The formal library (OAI26lib) is cited by file path and declaration name at commit 25d68c0,
    never by line numbers, as the family's briefs prescribe. Abbreviations as filed:
    P = `lean/OAI/NumberTheory/EllipticRank/Particle`, NS = `lean/OAI/NumberTheory/RankCircuits/NSA`.
  - The filed Mathlib list was read in "a copy that is not the revision the collection pins". Every
    name exists at the pin (Suppliers).
- **G8. Direction of supply.**
  - *Needs:* lines cite only: earlier sections; HLC I, II and V; GlobalAndLocalRegisters §1; the
    ConvexAnalysisAndDuality addition (G2); Mathlib.
  - Never InterpolationAtRetainedPlaces, VerticalFluxReduction, RestrictionToSynchronizedIntervals
    or any other consumer.
  - Comparisons never enter a Needs line: NonstandardExtensionsAndTransfer §7(a), HLC §13(e),
    MultivariateMomentProblemsAndPositivstellensatze 5.1, ApproximateNashEquilibria 3.1, Tau Ceti's
    Gordan theorem and the manuscripts.
  - Supplier ids go through each supplier's Conventions table once its design maps them:
    - HLC-II §1(a) to ValuationsOfOrderedFields §5(d) (HLC-II G2);
    - GlobalAndLocalRegisters §1 to 1.1 under its recommended scheme (its C1);
    - HLC and HLC-V keep `§k`.

    Every cited id exists in the filed text of its supplier (report).
- **G9. Statuses.** As filed:
  - T1 throughout;
  - "definitions and T1" for §§2, 3, 4, 5, 9, 13, 16, 17, 19 (G5 for the definitions by choice).

  Triage checked the T1 routes of §§4(b)–(c), 6(a), 8, 12, 13(a), 13(c) and 15 by hand (report).

## Final targets

Each filed section is a final target at the filed generality, with the changes of G2–G6. The
locator is the filed section. The Lean locators are files and declarations of OAI26lib at commit
25d68c0, every one checked (report).

1. **Finite-support laws: thinning and the product law** (filed §1; P/Basic.lean: card_bind, fair,
   fair_perm; P/Thin.lean; P/Joint.lean: partial_joint, joint, resample, supported).
   - (a) avg_A is invariant under permutations; #supp bind(μ, ν) ≤ #supp μ·n.
   - (b) Thinning: some Q with supp Q ⊆ supp P, #supp Q ≤ #K + 1 and E_Q[f_k] = E_P[f_k].
   - (c) The product law with its resampling identity and support clause.
2. **The challenge game** (filed §2; P/Game.lean: Budget, Game, Box, hit, incur, rival, Claim, Q,
   eval_Q, eq_Q, incur_joint). (a)–(b) definitions; (c) the identities of Q.
3. **Flows and the bill** (filed §3; P/Flow.lean: rise, x, float, card_float, due; P/Bill.lean: bill,
   bill_flat, bill_float). Clauses (a)–(d) as filed.
4. **Certificates** (filed §4; P/Certificate.lean: Cert, Can, can_zero, finish).
   - (a) definitions; (b) the game can (M + 1/2, R);
   - (c) "can (B, H)" with B < 1 gives a docket of ≤ 2H rows on which no cost table with values in
     [1, M] claims at every row.
5. **Lines of slopes and panels** (filed §5; P/Design.lean: line, incident; P/Panel.lean: install, err,
   cross, polar, Diagonal, polar_step, vertexWidth, Tested, panel). (a) incidence; (c) installation;
   (e) diagonal tested panels with vertex certificates (B, vw(#K, H)).
6. **Energy and exposure** (filed §6; P/Energy.lean: offset, variance, error, pool, exposure).
7. **Presentation** (filed §7; P/Scatter.lean: scatter, keys, card_keys, rowWidth, docketWidth,
   present; P/Widths.lean).
8. **Rounds and the obstruction** (filed §8; P/Round.lean: step, many_rounds, obstruct).
   - (a) a round;
   - (b) the game can (M/(1 + e)^T + 1/2, R^(1+20T));
   - (c) if 2M < (1 + e)^T, some docket of ≤ R^(2+20T) rows has no cost table with values in [1, M]
     claiming at all its rows.
9. **Desks and feasibility** (filed §9; P/Ledger.lean: Cell, Desk, locus, Ded, Viable, gather, fail,
   fail_one). (a) definitions; (b) the deduction rules; (c) infeasibility gives a deduction.
10. **Pins** (filed §10; P/Pin.lean). If L is feasible through (#s + 1)·n, some L′ ⊇ L is feasible
    through n and pins s.
11. **Separation** (filed §11; P/Separate.lean: separate). If L is feasible through n and deduces
    with n cells that some p(x)_i > 0, then it deduces with n cells E_π[p(x)] > 0 for some probability
    π on I. Route: G2.
12. **The selection lemma** (filed §12; P/Picks.lean: compares, split, clip, contest, picks). Let I be
    finite, C nonempty and key : I × C → X. Let T ∈ ℕ, e, M real and R ∈ ℕ with 2M < (1 + e)^T and
    (e, M, #I, R) a budget. Let L be feasible through R^(7+20T) and deduce x_key(i,c) ∈ [1, M] with
    2R cells for all i, c. Then some a : I → C makes L ∪ {cmp_e(key(i, a_i), key(i, c))} feasible
    through R.
13. **Clocks, queries, responses** (filed §13; P/Clock.lean: Clock, OK, span, split; P/Response.lean:
    Query, Answer, Break, Response, Response.lift, safe, respond). (a) the laws of span; (b)
    persistence; (c) respond.
14. **Trees of responses** (filed §14; P/Tree.lean).
15. **The schedule** (filed §15; P/Schedule.lean: schedule, schedule_ok, scheduled).
    - (a) sched(p, n) is good for p ≥ 2, n ≥ 16 and exp p ≤ n;
    - (b) for k ≥ 1 and H ≥ ⌈exp⁴(1000k)⌉, sched(p, H^k) is good with span(2k)·H^k ≤ exp(exp((17/16)·l)),
      where l = log log H and p = max(2, exp(l/log log l)).
16. **Tickets as a desk** (filed §16; P/Tickets.lean: clamp, run, desk, filterCell, realizes, holds,
    base, honored, feasible). (a)–(c) as filed.
17. **The shelf queue** (filed §17; NS/ShelfQueue.lean: the two-stage transfer, queue, capacity,
    capacity_large, capacity_small, queue_short, queue_bound, queue_mono, queue_hits). (a)–(d) as
    filed; (d) is the two-stage transfer.
18. **The window and the coding of requests** (filed §18; P/Params.lean: size, dial, size_bound,
    horizon, window; P/Scroll.lean: exists_decode, bundle, bundle_contains, bundle_below).
19. **Trails** (filed §19; P/Trail.lean: origin, desk, viable, cost, response, Trail, trail, first).
    (a) a trail from any internal ledger containing origin and feasible through cost(r + capacity);
    (b) some trail of reserve capacity exists.
20. **The observer of a trail** (filed §20; P/Observe.lean: Knows, query, pinned, consistent3,
    atExists, residual, at_pin, observer). (a) responses, pins, three known events, residuals;
    (b) eval = precision − residual is an observer with fullness True.
21. **Headline: the oracle is ready** (filed §21; P/Ready.lean: lost, won, loses, wins, Won, Escape,
    reply, witness, Trail.spec, and the headline Oracle.ready in the namespace
    OAI.NumberTheory.RankCircuits.NSA). Some observer with fullness True (HLC-V §2(a)) satisfies
    the specification (HLC-V §2(c)). So the proposition ready of HLC-V §2(d) holds, with no
    hypothesis and no class argument.

### General statements beside the filed ones (principle 3)

- **G-A, the selection lemma and responses on a compact convex set in a topological vector space**
  (G3). The setting: E a real topological vector space, Ω ⊆ E compact and convex, cells closed and
  convex, queries the continuous affine maps E → ℝ. Stated there:
  - §9 (deduction and feasibility);
  - §10 (a ledger feasible through (#s + 1)·n has an extension feasible through n that pins a
    finite set s of queries at values);
  - §11 (p : E → ℝ^I continuous affine);
  - §12 (key : I × C → queries);
  - §§13–14 (queries are finite sets of queries and finite sets of menus, where a menu is a set of
    queries).

  The filed sections are the instance E = ℝ^X with the coordinate evaluations. This is the
  generality of M1 Definition 3.25 and M2 Definition 7.5 without the internal setting.
- **G-B, the parameters, conditional.** This applies only if HyperfiniteLengthCategoriesPartV's
  design states its class at a parameter triple (w, p, c) with p ≥ 2 and c ≥ 2p (its G-B). The routes
  of §§19–21 use the filed triple only through two facts:
  - (i) the internal clock (p^(−2), c, T, size², r) is good for some internal T, r. The filed dial
    has c = ceiling = exp(precision), T = ⌈8p³⌉ and r = size⁶ (§§15(b), 18(a)).
  - (ii) reach(2·capacity)·size ≤ w, with reach the renamed span (G6).

  Then §§19–21 hold at every triple satisfying (i) and (ii): Box and Wins are read at (p, c), desk_p
  at p, and the worlds of §16(c) are bounded by w. The filed headline is the instance at (width,
  precision, ceiling). If HLC-V does not adopt its G-B, this item is a remark.

## Suppliers

On main:
- **ConvexAnalysisAndDuality**, Layer 1: statement (2) of the section that SimultaneousFeasibilityOfPrices
  adds (G2). 1.4 and the opening paragraph's naming of Carathéodory and Helly appear in Relation lines
  only.
- Comparisons only: **MultivariateMomentProblemsAndPositivstellensatze** 5.1 (§1(b)) and
  **ApproximateNashEquilibria** 3.1 (§8's Relation).

On the board. All must precede this roadmap in the merge order; none is in `merge-order/ORDER.txt`
yet:
- **HyperfiniteLengthCategories** (design #42849): §§1, 1(c)–(d), 3(a)–(b), 3(d)–(e), 4(d), 5, 6,
  7(c), 8(a), 13(b). §13(e) is a comparison.
- **HyperfiniteLengthCategoriesPartII** (design #42868): §§1(a), 2(a), 10(a).
- **HyperfiniteLengthCategoriesPartV** (design #42890): §§1(a)–(d), 2(a)–(d). Its brief lists this
  roadmap as a consumer of exactly these ids.
- **GlobalAndLocalRegisters** (target #41566; triage brief at board PR #42951, verdict design):
  §1(a)–(b). Its brief lists this roadmap as a consumer of §§1, 1(a)–(b).
- **SimultaneousFeasibilityOfPrices** (design #42751): the planned addition A1 to
  ConvexAnalysisAndDuality (its G4). This roadmap cites the addition, not SimultaneousFeasibilityOfPrices
  §16.
- Comparison only: **NonstandardExtensionsAndTransfer** §7(a) (design #42755).

**Libraries**, checked at the pin:
- Mathlib:
  - `eq_pos_convex_span_of_mem_convexHull` (Analysis/Convex/Caratheodory.lean);
  - `Convex.helly_theorem_compact'` (Analysis/Convex/Radon.lean);
  - `geometric_hahn_banach_closed_compact` and `geometric_hahn_banach_compact_closed`
    (Analysis/LocallyConvex/Separation.lean);
  - `closedConvexHull` (Analysis/Convex/Topology.lean);
  - `LinearMap.leftInverse` (LinearAlgebra/Basis/VectorSpace.lean);
  - `IsCompact.inter_right`, `isCompact_univ_pi` (Topology/Compactness/Compact.lean);
  - `Real.add_one_le_exp` (Analysis/Complex/Exponential.lean);
  - `Real.one_sub_inv_le_log_of_pos`, `Real.log_le_sub_one_of_pos`
    (Analysis/SpecialFunctions/Log/Basic.lean);
  - `ContinuousAffineMap` (Topology/Algebra/ContinuousAffineMap.lean, for G-A);
  - `Finset.prod_univ_sum` (Algebra/BigOperators/Ring/Finset.lean, for G4);
  - `Cardinal.beth`.
- Tau Ceti: `TauCeti.exists_forall_dual_pos_iff` (Geometry/Convex/Cone/Alternative.lean), in a
  Relation line only.

**Additions to suppliers:** none planned here. The one statement the filing asks of a supplier is
A1 (2), which SimultaneousFeasibilityOfPrices already plans (G2). I searched Mathlib, Tau Ceti,
ConvexAnalysisAndDuality and the open heads for it (report). Mathlib has only the two Hahn–Banach
separations it is proved from; Tau Ceti has only the finite-family Gordan theorem.

**Merge order.** After HLC I, II and V and their suppliers (HLC III–IV, NonstandardExtensionsAndTransfer,
ValuationsOfOrderedFields and the rest listed in HLC-V's brief). After GlobalAndLocalRegisters Part I,
which needs no part of this roadmap (ready is a field there). After SimultaneousFeasibilityOfPrices
Part I if A1 lands with its port. Before every consumer below.

## Consumers

These filed targets cite this roadmap by section (their issue texts, read as data):
- **InterpolationAtRetainedPlaces** I–V (#41808–#41812): §21. Part III names §21 as the place where
  Ready, one hypothesis of its headline Delivered, is proved. Parts I, II, IV and V cite §21 in their
  scope paragraphs.
- **RestrictionToSynchronizedIntervalsPartVIII** (#42334): §21, through Delivered.
- **VerticalFluxReductionPartII** (#42192): §17 and §17(d), the shelf queue. An internal list of
  length ≤ capacity contains ★x for every x, and capture puts x on it.
- In prose, never in Needs: HyperfiniteLengthCategoriesPartV, GlobalAndLocalRegisters I and V name
  this roadmap as the owner of the proof of ready.
- Through these, the family's top-level statements (ZerosOfEllipticLFunctions,
  RankAndOrderOfVanishing, TateShafarevichFiniteness).

None of them asks this roadmap for an addition.

## Sources

- **OAI26BSD (M1).** OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over
  ℚ*, OpenAI Math Release preprint, December 19, 2026 edition.
  - Where: the authors' repository openai/math at commit 25d68c0, `paper.pdf` in the preprint's
    folder. Apache-2.0, licence class author-page, certified. Machine-written, not refereed.
  - Locators checked in the text: §3.3.2, p. 45; Definition 3.25, Theorem 3.26 with (3.9) and
    Lemma 3.27, p. 46; the proof of Lemma 3.27, pp. 47–49; the proof of Theorem 3.26, pp. 49–50.
- **OAI26TSF (M2).** OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number
  fields*, same release, same repository and commit, same licence.
  - Locators checked: §7.3.2 with Definition 7.5 and Theorem 7.6, p. 130; the proof, pp. 130–131.
- **OAI26lib.** The formal library of openai/math, `lean/OAI/NumberTheory`, at 25d68c0. Apache-2.0,
  author-page, certified. Keyed by `EllipticRank/Particle/Ready.lean`.
  - The folder holds exactly the 27 files the filing names.
  - Besides the key, eleven of them (Picks, Round, Separate, Schedule, Tickets, Joint, Pin, Trail,
    Observe, Panel, Params) and `NSA/ShelfQueue.lean` were read at the same commit through the
    sources service.
  - Every filed declaration locator in them matches, and none contains `sorry`, `axiom` or
    `native_decide` (report).
- **The tree.** The filed texts and triage briefs of HLC I, II and V, GlobalAndLocalRegisters,
  SimultaneousFeasibilityOfPrices and NonstandardExtensionsAndTransfer. ConvexAnalysisAndDuality,
  MultivariateMomentProblemsAndPositivstellensatze and ApproximateNashEquilibria on main.
- No book or paper is needed, and every text could be read, so there is no `needs-references.toml`
  request.

## Risks

- **R1. Sequencing.**
  - HLC I, II and V are designs on the board, available, with none accepted and none in the merge
    order. GlobalAndLocalRegisters Part I has a submitted triage only.
  - Layer 4 waits until they are accepted and ordered, then maps G8's ids through their Conventions
    tables.
  - Layers 1–3 need only Mathlib, the ConvexAnalysisAndDuality addition and HLC-II §10(a). So they
    can be designed first.
  - Planning internal types, transfer or the observer class again here is not an option.
- **R2. A1 at the design stage** (G2).
  - A1 is a planned addition to an active roadmap on main, owned by another board design. The section
    gate applies no addition, so the exact id may read UNRESOLVED until the unit lands. That is why
    the layer form goes on *Needs:* lines.
  - If SimultaneousFeasibilityOfPrices' design changes A1's id, follow it. If it drops statement (2),
    that design must be asked to keep it: SimultaneousFeasibilityOfPrices' own brief records this
    consumer.
  - Never plan a second unit of the same statement.
- **R3. The acceptance test** (G5).
  - Layer 4 rests on HLC's universe (ℝˢ, internal types, transfer, ★), which neither Mathlib nor
    Tau Ceti has. If HLC I's design takes the stage system as a parameter (its G1), this roadmap's
    Layer 4 statements take the same parameters.
  - Definitions by choice in the library (joint, clamp, decode, residual, the trail) must become
    explicit definitions or stay inside existence statements.
- **R4. Unrefereed source.** The library and the manuscripts are machine-written and unrefereed,
  consulted as text, nothing built. Triage checked by hand the mathematics of §§4(b)–(c), 6(a), 8,
  12, 13(a), 13(c) and 15, and the seven comparisons with M1 and M2. It found no error. The design
  rechecks what it rewrites.
- **R5. Citers use filed numbers** (G1). Renumbering without the Conventions table would leave
  InterpolationAtRetainedPlaces, RestrictionToSynchronizedIntervalsPartVIII and VerticalFluxReductionPartII
  citing ids that do not exist.
- **R6. §17 is a device of HLC's universe.**
  - VerticalFluxReductionPartII uses the shelf queue apart from the selection lemma.
  - HLC Part I's filing does not contain it, so it stays here as filed.
  - If HLC Part I's design adds it, §17 becomes a citation and the consumer's pointer follows.
- **R7. GlobalAndLocalRegisters for one cardinal fact.** §18(b) uses only that requests have level of
  cardinality 34 (GlobalAndLocalRegisters §1(a)–(b)). If that roadmap stalls, a maintainer may let
  §18(b) compute this bound directly from Mathlib's `Cardinal` and `Cardinal.beth`. It would state no
  general rule, so GlobalAndLocalRegisters' rules would not be planned twice.
- **R8. Homonyms** (G6): tape, world, Box/boxed/window, request, base, span, level, capacity, and the
  board-wide words listed there.
- No foundation far above the library is needed. Layers 1–3 use only Mathlib (Carathéodory, Helly,
  Hahn–Banach, Tychonoff, exp/log bounds), and Layer 4 uses only the HLC family's universe.
