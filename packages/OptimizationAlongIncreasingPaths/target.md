Verdict: design
Name: OptimizationAlongIncreasingPaths
Base: none
Owner: none

# Optimization along increasing paths, Part I: cables and the wire signature at a lower scale; halls, films and their sizes; budgets of a compiler; the shoot; the category of increasing paths and its wealth; rolls on steady halls

This target was filed as board issue #45305. The filed text (`packages/OptimizationAlongIncreasingPaths/filed.md`)
is the specification, and the design reads all of it. This brief records the verdict. It binds the
design to conventions C1–C10 and to the generality notes G1–G3 below. The report
(`reports/TARGET-OptimizationAlongIncreasingPaths.md`) records three things: the searches, the checks
of the filed mathematics against the formal library and the manuscripts, and the consumer census.

## Scope

This is a new roadmap, Part I of a three-part family. Parts II and III have their own board targets
(available, no triage file yet). They become Part II and Part III roadmaps on this base:

| Part | Roadmap | Board issue | Subject (filed) |
| --- | --- | --- | --- |
| I | this roadmap | #45305 | cables, films of a hall and their sizes, compiler budgets, the delay of a shoot, the category of increasing paths at the lower scale and its wealth |
| II | OptimizationAlongIncreasingPathsPartII | #45306 | hot films and their rolls, the booth, lamps, dyes and gates between two scales, totals and bids, heights at the lower scale by auction with their gauge |
| III | OptimizationAlongIncreasingPathsPartIII | #45307 | facets and their stability under rolls, the booth of an ask, portals for the plates, the transfer of the pages, the render and the outcome; the optimization theorem (its §21) and the proof of the rendering contract (its §22) |

The family's two headlines are both in Part III. The headline of this part is §27. Take a reel r, a
cold compiler q of its length category C and a shoot S for q (§16(b)). Then the category low(S) is a
length category at the lower scale L, with signature sig(r) (§4(d)), and it has wealth in the sense
of HLC V §14(a). The zones of a cable a in low(S) are the ∼-classes of films of bay(a) that are ∼ to
a cheap film. Here a film is a time-indexed family of subobjects indexed by [n], and ∼ means having
the same elements at the precision of scale L and unit count·unit_S. The general theorem behind §27
is §26, together with §§22 and 23(c) (G2). It holds for every hall h sized for a tune t, every spool
s ready for t, and L low.

**Why `design`.** No roadmap on main, no open roadmap pull request, no board package and neither
pinned library states any object of this part (report, "Searches"). The target is Part I of its own
family and goes first, so it is a design, not a Part II.

It does not continue an existing roadmap in that roadmap's direction:

- HyperfiniteLengthCategories (all six parts, board designs) builds length categories at one scale.
  It treats wealth as a hypothesis: HLC V §14(a) asserts it of no given category.
- This part constructs a category at a lower scale from a reel, a cold compiler and a shoot, and
  proves that it has wealth. It imports HLC's sections. It extends none of them.

There is no merge. Each related target or design was compared by mathematical object:

- **RestrictionToSynchronizedIntervals** (RSI, design #43245):
  - It owns the tunes t from G to L with Span and Fix (§13(a)). This part cites them.
  - It also owns film/cell/shot of a tune (§13(b), the constant-hall case of this part's
    box/montage/shift, C6), portals, renders, asks and outcomes (§§13(c)–16), and the statement of
    the rendering contract (§17).
  - RSI's triage, Risks R1, found that no roadmap owned the contract's proof. Part III of this family
    now proves it, as a consumer of RSI. Part I shares only §13(a) with RSI, as its consumer.
- **GlobalAndLocalRegisters** Part I (GLR I, design #42955) owns readouts, compilers, catalogues and
  cold compilers (§12(a)–(d), file `ER/Low/Compiler.lean`). §§9–10 here derive costs and drawers
  from them and restate none of them.
- **HyperfiniteLengthCategories** I, II, III, V and **RestrictionSpacesOfStations** I are suppliers
  (see Suppliers).
- **InternalWeakCurves** (IWC, design #43396):
  - Its §1(a) rank distance is only compared, in §15 here.
  - Part II of this family takes IWC §1(b)–(c) and the ConvexAnalysisAndDuality §2.3 addition
    named in IWC §7's Needs. Part I takes nothing from IWC.
  - InternalWeakCurvesPartII is used by no part of the family.
- **ExistenceOfInitialSquares** (#45308) is a consumer: it cites §§5–6, 11–12, 16–18 and 24.
  **SlotBundlesOfStations** (#45309) cites no part of this family.
- The other overlaps are homonyms only: cables, halls, theaters and spools in
  InterpolationAtRetainedPlaces II–V; theaters and reels in SimultaneousArithmeticRealization; ready
  reels in PressureLawsAndTaggedPacketsPartIV; frames in GLR; playbills in
  PressureLawsAndTaggedPacketsPartII (C5). They name other objects.
- The census of the formal library directory `ER/Low` covers the 31 files that this part restates.
  None of them is restated or located by any other board filing, any open roadmap pull request or
  any roadmap on main. The only `ER/Low` files that other filings use are these: Compiler (GLR I
  §12); Tune, Portal, Frames, Twin, Render and Result (RSI §§13–16); and Final (located by RSI).

**What this part owns.** It has six layers, named by their mathematics. Their order is forced by
the dependencies:

- §4 needs §§1–3, and §5 needs §4.
- §8 needs §§6–7, and §§12–15 need §§8–11.
- §§16–19 need §§2, 4–18.
- §§20–26 need §§5–8 and 11–13, and §27 needs §§16, 19, 23 and 26.

The six layers:

1. Cables and the wire signature at the lower scale (§§1–4). Reels and cables, coded as internal
   data. Edges of zones. Products of cables (stitched, pi, send, prod). Partial sums of a constant
   product. Links, and the signature sig(r) at L.
2. Halls, films and their sizes (§§5–8). Walls, halls, rooms, boxes, step, shift and boost. Films,
   montages, frames, and image, pre, ker, prod, show and pi of films. Amounts at two scales
   (further laws of Fix and Span, fit, score, zoom). Sizing, len, and sameness ∼.
3. Budgets (§§9–15). The costs of operations under a compiler. Drawers. Rushed families. Spools
   with stocked, cheap and dubbing films and readiness. Lengths are two-way. Clipping is a
   penalty. Fed families, gap, shelves and fitting.
4. The shoot (§§16–19). The shoot and hall(S); the meter and the tune of S. Ticks, the cyclic
   predecessor and budgets. Rising films, the lag and the delay (§18(b)). Development, the shelf,
   and readiness of spool(S).
5. The category of increasing paths (§§20–27). Playbills, seats and slides. Operations on slides.
   The theater as a length category at L. Round families, the playbill of a ready spool, and
   low(s, t). Screens, project and roof. Joins and betweenness. Wealth (§26). The headline (§27).
6. Rolls on steady halls (§28). Climb, steady halls, and rolls at nearby times.
   - §28 sits outside the filed layers. It needs only §§7–8 and RSS I §§8–9, and only Part II
     uses it. It is not an input of §27.
   - The design gives it this layer, or places it as the last section of Layer 2 and keeps id 28
     in either case (C1).

§29 is the comparison with the manuscripts. It is not a target, and it becomes the README's
comparison section (C9).

**Boundaries.** The following are imported by name and section and never restated. The ids are
the filed ones, and each supplier design maps them through its Conventions table (C1).

- HLC I §§4–12: internal types, transfer, internal maps and dependent pairs, [n], testable types
  and probes, the probes' level, spaces, plots, legality, sections and selection.
- HLC II §§1, 2, 6, 7, 12, 13: orders of magnitude, scales and v(G), R_G with val and res, small
  types, residue sums, telescoping.
- HLC III §§1–2, 4, 6–12 and 15–17: precisions, signatures, length categories with (T), (L),
  (LI) and (O), zones, D, subobjects, descending maps, lifting, maps, Π, eval, single, codiag,
  subtotal and product dimensions.
- HLC V §§1(c), 5–8, 10(e), 11(c), 14(a): low scales and thin numbers, rewards, penalties, two-way
  and global families, exact maxima, Extend, wealth.
- GLR I §12(a)–(d): readouts, compilers, catalogues, cold compilers with constant A_q.
- RSS I §§8–9: rolling actions, free bars, depth.
- RSI §13(a): tunes, Span, Fix.

**Not in this part** (as filed):

- any statement of Parts II–III;
- the proof of the rendering contract;
- M1's Serre quotient of the time-product category;
- the premium and slope-bound assertions of M1 Theorem 3.75(3).

### Conventions (binding on the design)

- **C1. Section ids.** Parts II–III and ExistenceOfInitialSquares cite this part by the filed
  numbers §1–§28 and the filed clause letters (Consumers). The design keeps them.
  - Recommended scheme: the minor id is the filed number. Layer 1 gives 1.1–1.4, Layer 2 gives
    2.5–2.8, Layer 3 gives 3.9–3.15, Layer 4 gives 4.16–4.19, Layer 5 gives 5.20–5.27 and Layer 6
    gives 6.28.
  - If a check refuses ids that are not contiguous, use 1.1–1.4, 2.1–2.4, 3.1–3.7, 4.1–4.4,
    5.1–5.8 and 6.1.
  - Either way, Conventions carries one table from every filed `§k(x)` to its place. The family's
    other triages arrange it the same way (RSI C1, GLR I C1, HLC III C1, RSS C1).
  - Cite suppliers by the ids their designs adopt, through their Conventions tables. Recheck them
    when a supplier design renumbers.
- **C2. Locators.**
  - M1 (`OAI26BSD`) and M2 (`OAI26TSF`) are cited by printed number and printed page. The pages,
    read in the PDFs' running heads, are listed in Sources. The filed "PDF l." and "TEX" line
    numbers never appear in the README.
  - The formal library (`OAI26lib`, commit 25d68c0) is cited by file path and declaration name.
    Every filed `file:line` range and all 143 named declaration lines are correct (report), but
    they are not README locators.
- **C3. One owner per notion.**
  - RSI §13(a) owns the tunes (unit, total, idx), Span and Fix, with Span(0, 0) and Span's
    closure under + and −. §7 states only the further laws of its (a)–(c).
  - GLR I §12 owns readouts, compilers (mono, pull, piece, split, sparse, bot, prod,
    image/kernel, window, pi), catalogues, cold compilers and the cold supply. §§9–10 state only
    the derived costs and drawers.
  - HLC V owns wealth (§14(a)), rewards, penalties and two-way families (§5), Extend (§11(c)), and
    low and thin (§1(c)).
  - RSS I owns rolling actions, free bars and depth (§§8–9).
  - None of these is redefined.
- **C4. Statuses as filed.**
  - §§1, 2, 4–8, 10–12, 15, 16, 20 and 28 are "definitions; T1". §§3, 9, 13, 14, 17–19 and 21–27
    are T1. §29 is a comparison.
  - The design keeps the filed note on HLC V §11(c), whose status there is T2. §§23(a), 26 and 27
    use only these clauses of Extend(D): index, slot, pairing, currying, the boxed slot and
    testability. HLC V derives them by transfer from HLC I §6(a) and §8(c), both T1. If HLC V's
    design splits §11(c) and gives those clauses status T1, the design cites that clause.
- **C5. Homonyms** (each meaning is fixed in Notation):
  - film (§6), a time-indexed family of subobjects, is not RSI §13(b)'s film(X) = Π_idx X (C6).
    Nor is it RSS II §4's film.
  - hall (§5) is not the hall of InterpolationAtRetainedPlaces III. cable (§1) is not the cables
    of IARP III, of NoPatchRuleByDiagonalization or of ArithmeticTensorProductFormula VI–VII.
  - reel (§1) is not the reels of SimultaneousArithmeticRealization or PressureLawsAndTaggedPackets.
  - spool, theater, slide, screen and playbill (§§12, 20–24) are not the like-named objects of
    IARP, SAR, GLR IV or PLTP II. shelf (§15(d)) is not HLC I's `NSA/Shelf`.
  - frame (the frame U_j of a film) is not GLR's frames.
  - ready (a spool ready for t) is not AP II §15's Ready, nor a ready reel of PLTP IV.
  - "L is low" (HLC V §1(c)) differs from the category low(s, t). The design always writes the
    category with its arguments, low(s, t) or low(S).
  - gap (§15(b)) is the same expression as IWC §1(a)'s δ and CRLF III 2.2(a)'s rd, compared only
    (C7).
  - pi and prod of cables (§2), of films (§6) and of slides (§21) are three operations. Distinct
    subscripts or names keep them apart.
- **C6. Constant halls and RSI §13(b).**
  - In hall(S) every room room(a, j) is bay(a). So box(a), shift(f), and the montage Π_J U of a
    constant film are, for the tune of S (idx = J), RSI §13(b)'s film(bay(a)), shot(step f) and
    cell(U).
  - §5's box is stated once, for halls whose rooms vary in time. RSI §13(b) is cited as its
    constant case in one Classification line, in §5 or §16. The laws of shot and cell are not
    stated a second time for hall(S).
- **C7. Comparisons stay in prose and put nothing on Needs lines.**
  - §15(b)'s gap is the rank distance of ContinuousRankLatticesAndFiltrationsPartIII 2.2(a) for
    val = len (open pull request #7443). It is read in R_L, as HLC III §8's addition to that
    roadmap's Conventions reads it in an ordered group. Only the definition is used.
  - IWC §1(a) has the same expression in dim. IWC is a board design, so the citation goes in
    prose only: a board-only supplier is unresolved on a Needs line.
  - ValuationsOfOrderedFields 2.1(d), 2.2(d) and 2.3(a) are cited for §7(a) (G1).
- **C8. Forward references go under Downstream consumers.**
  - The filed Scope and §§14, 27, 28 and 29 name Part II, Part III, RSI §17,
    ConvexAnalysisAndDuality §2.3, IWC §§1(b)–(c) and 7, ZerosOfEllipticLFunctions,
    RankAndOrderOfVanishing and TateShafarevichFiniteness. None of them is an input of this part.
  - The README names them only under Downstream consumers. A roadmap named in Scope or in a
    section is read as a supplier, and Parts II and III come later in the merge order.
  - "ice(S)" is Part II §2(d)'s name for §27's category, and it is recorded there.
  - "Used by Part II §§…" (§§14, 28) moves to Downstream consumers.
- **C9. Comparison with the manuscripts.**
  - §29 becomes the README's comparison with M1 Theorem 3.75 and its Definitions 3.66, 3.69–3.71
    and 3.73–3.79, and with M2 Definitions 7.13, 7.15 and Lemma 7.16. Every filed difference is
    kept.
  - The comparison says that the formal counterpart of Theorem 3.75 is stated in the family's
    Part III, named under Downstream consumers, and that the two are different statements.
  - No layer is named after a manuscript section, and the README does not say it follows a source.
- **C10. The acceptance test** (Risks R3).

## Final targets

Each filed section §1–§28 is a final target at the filed generality, with its filed status (C4). The
locator `filed §k(x)` is the section and clause of the filed text. The statements are the filed
ones and are not repeated here. Library locators are files and declarations of OAI26lib at commit
25d68c0, under `lean/OAI/NumberTheory/EllipticRank/Low`. Every filed Source line was matched to its
declarations (report).

| Target | Filed | Content | Status | Library |
| --- | --- | --- | --- | --- |
| T1 | §1(a)–(c) | reels; cables and their internal coding; edges; the tape cable tin | definitions; T1 | `Cable.lean` (`stdPair`, `zip`, `Reel`, `Cable`, `plot_iff`, `edge`, `edge_mono`, `tin`, `tin_edge`) |
| T2 | §2(a)–(c) | fabric, comb, stitched, pi of cables and edge_(pi a) = Π edge; send, prod and their edges | definitions; T1 | `SplicePi.lean` (`force`, `fabric`, `comb`, `stitched`, `stitched_edge`, `draft`, `pi`, `pi_edge`), `SpliceProd.lean` (`send`, `send_edge`, `both`, `both_edge`, `prod`, `prod_edge`) |
| T3 | §3(a)–(b) | telescoping to every internal predicate; subtotal_q(Π_I U) ≤ U | T1 | `SpliceArr.lean` (`telescope_to`, `image_subtotal_le`) |
| T4 | §4(a)–(d) | arrows that take; links; the operations; up commutes with them; the knobs of r and the signature sig(r) at L | definitions; T1 | `SpliceArr.lean` (`Takes`, `Link`, `touch`, `subtotal_map`), `SpliceSig.lean` (`knobs`, `up`, the `Coherent` instance, `sig`) |
| T5 | §5(a)–(b) | walls; halls; rooms, step, box, shift, boost | definitions; T1 | `Hall.lean` (`Wall`, `Hall`, `room`, `box`, `shift`, `boost`) |
| T6 | §6(a)–(c) | films, frames, montages; image, pre, ker, prod with montage and frame formulas; show, pi of films, joint, tuple | definitions; T1 | `Film.lean` (`Film`, `montage`, `frame`, `image`, `pre`, `ker`, `prod`), `FilmPi.lean` (`showFrames`, `pi`, `montage_pi`, `Hall.mem_pi`, `joint`, `tuple`) |
| T7 | §7(a)–(c) | further laws of Fix and Span (G1); fit and score; zoom and vanishing | definitions; T1 | `Amounts.lean` (`Fix.eq`, `Span.eq`, `Fix.le`, `Span.le`, `Fix.add` … `Fix.half`, `Fix.times`, `fix_res`, `lift_fix`), `Score.lean` (`Fits`, `score`, `legal_score`, `zoom`, `Span.vanish`) |
| T8 | §8(a)–(c) | sized halls; len; sameness ∼; detection; rank–nullity; ∼ preserved by the operations | definitions; T1 | `FilmSize.lean` (`Sized`, `len`, `Same`, `detect`, `rank`) |
| T9 | §9(a)–(c) | costs: +4 for ×, images and kernels; +8 for ⊔; +12 for ⊓ and where; +4 for hyperfinite products | T1 | `Fast.lean` (`Fast.pull`, `Fast.relax`, `Fast.legal`, `Fast.product`, `Fast.image`, `Fast.ker`, `Fast.sup`, `Fast.inf`, `Fast.whereIn`, `fast_pi`) |
| T10 | §10(a)–(b) | drawers and pair drawers; their existence for cold compilers | definitions; T1 | `Drawer.lean` (`Drawer`, `open_section`, `fill_section`, `Cold.drawer`, `PairDrawer`, `Cold.pairDrawer`) |
| T11 | §11(a)–(e) | rushed families: pullback, relaxing, products, meets, images and kernels, montage zones, pi, split | definitions; T1 | `Rush.lean` (`Rush` and its `pull`, `relax`, `legal`, `product`, `inf`, `io`, `montage`, `pi`, `split`) |
| T12 | §12(a)–(c) | spools; stocked, cheap and dubbing films; readiness; the lag of Scripts is stocked | definitions; T1 | `Spool.lean` (`Spool`, `Stock`, `Cheap`, `Dubs`, `Ready`, `lag_stock`, `lag_prod`, `lag_io`) |
| T13 | §13(a)–(b) | lengths of films with fast montages, and of stocked families, are two-way | T1 | `Read.lean` (`twoway`, `norm_approx`, `length_diff`, `Compiler.twoWay`, `Stock.twoWay`) |
| T14 | §14(a)–(b) | clip_C and its laws; clipped readouts are penalties | T1 | `Clip.lean` (`clip`, `clip_span`, `penalty_clip`) |
| T15 | §15(a)–(e) | fed families; gap and U ∼ V ⇔ gap ≤ 0; gap is a penalty; shelves; fitting | definitions; T1 | `Fitting.lean` (`Fed`, `gap`, `le_gap`, `Fed.inf`, `Fed.penalty`, `Shelf`, `Shelf.fit`) |
| T16 | §16(a)–(d) | quick zones; shoots; bay, hall(S); the meter and the tune of S; sizing; thin slices | definitions; T1 | `Shoot.lean` (`Quick`, `Shoot`, `bay`, `hall`, `meter`, `tune`, `bay_size`, the `Sized` instance, `thin_slice`) |
| T17 | §17(a)–(d) | prev and tick; budget(j) = start + 16 + 64·tick(j); edges fast at start + 8 and walls rushed; the cyclic reindexing | T1 | `Ticker.lean` (`prev`, `tick`, `budget`, `budget_ok`, `edge_fast`, `wall`, `lag_sum`) |
| T18 | §18(a)–(c) | rising films; lag; the delay lag(U) ∼ U; spool(S) | T1 | `Lag.lean` (`Rising`, `lag`, `frame_lag`, `rise_lag`, `delay`, `spool`) |
| T19 | §19(a)–(d) | mask, plate, develop; negative families; the shelf of spool(S); spool(S) is ready for the meter | T1 | `Develop.lean` (`mask`, `plate`, `develop`, `positive`, `Negative`, `stock`), `Cans.lean` (`shelf`, the `Ready` instance) |
| T20 | §20(a)–(d) | playbills; seats; slides, players, out, cast; their laws | definitions; T1 | `Playbill.lean` (`Playbill`, `seat`, `Slide`, `Plays`, `by_top`) |
| T21 | §21 | bot, image, ker, prod and pi of slides, played by the operations on films; legality | T1 | `Slides.lean` (`bot`, `image`, `ker`, `prod`, `pi` with their `plays_*` and `legal_*` lemmas) |
| T22 | §22 | the theater of a playbill is a length category at L with signature sig(r) | T1 | `Theater.lean` (`zoomSmall`, `theater`) |
| T23 | §23(a)–(c) | round families; bill(s, t); low(s, t) | T1 | `Schedule.lean` (`Round`, `round_choose`, `lag_pi`, `round_joint`, `Dubs.io`, `bill`, `low`) |
| T24 | §24(a)–(b) | screens and their laws; project; roof | T1 | `Screens.lean` (`Screens` with `size`, `le_iff`, `eq_iff`, `unique`, `rplot`, `piZone`, …; `project`, `roof`, `roof_all`) |
| T25 | §25 | joins of films and betweenness | T1 | `Layers.lean` (`Film.frame_sup`, `sup`, `le`, `between`) |
| T26 | §26 | wealth of low(s, t) for h sized for t, s ready for t, L low (G2) | T1 | `Wealth.lean` (`paste`, `Spool.wealth`) |
| T27 | §27 | **Headline**: low(S) is a length category at L with signature sig(r), with wealth | T1 | `Cans.lean` (the `Ready` instance), `Schedule.lean` (`bill`, `low`), `Wealth.lean` (`Spool.wealth`) |
| T28 | §28(a)–(c) | climb and lifts of L-values; steady halls; rolls at nearby times at zoom(⊤) | definitions; T1 | `Steady.lean` (`climb`, `legal_lift_fix`, `Span.pinch`, `Steady`, `roll_near`, `back_near`) |

### Generality (principle 3)

- **G1. §7(a) is an instance of the composite of two convex rings.**
  - Take K = ℝˢ and L ≤ G. Then v(L) ∈ P_v(G), so P_v(L) ⊆ P_v(G) and m_v(G) ⊆ m_v(L)
    (ValuationsOfOrderedFields 2.3(a), open pull request #8690).
  - By ValuationsOfOrderedFields 2.2(d), the image of P_v(L) in the residue field k_v(G) is a convex
    ring, and its residue field is k_v(L) as ordered fields.
  - HLC II §6 identifies R_G and R_L with k_v(G) and k_v(L), as HLC II's triage (its G3) arranges.
    Then Fix(A, x) says exactly that A lies in that convex ring and has residue x.
  - So every law in §7(a) is a property of a surjective, order-preserving ring map from a convex
    subring of R_G onto R_L (ValuationsOfOrderedFields 2.1(d)). These laws are uniqueness, order,
    the small integer constants, closure under +, −, ·, max, min and halving, residues of
    L-moderate a, and surjectivity.
  - The general statement is ValuationsOfOrderedFields', already planned there. No new final target
    is added. §7(a) stays a final target as filed (T7), with the filed route, which is the Lean's.
  - The design cites ValuationsOfOrderedFields 2.1(d) and 2.2(d) in §7(a)'s Classification line.
    It plans no second residue calculus.
- **G2. §§20–26 are already general; §27 is their instance.**
  - Playbills, slides, the theater, round families, bill(s, t), low(s, t), screens and wealth are
    filed for every hall, every tune from G to L, every spool and every playbill. §26 is the
    general theorem.
  - §27 instantiates §26 at hall(S), spool(S) and the meter, through §§16(d) and 19(d). Both are
    final targets. The design presents §26 as the theorem and §27 as the headline instance, as
    filed.
- **G3. §3 is more general than the supplier statements its route uses.**
  - §3(a) is HLC II §13(c) (case g′ = G) transported to an arbitrary target predicate q, through
    p ↦ μ(q ∩ p). §3(b) is HLC III §16(a), stated for every internal predicate q in place of the
    whole of I.
  - Neither supplier states the every-q form, so §3 stays here, as filed. If HLC II's or HLC III's
    design states the every-q form, §3 becomes a citation of it, and the Conventions table maps §3
    there.
- No other filed statement is a special case of a more general one that the sources support:
  - §§9–15 are stated for every compiler, hall, tune and spool;
  - §28 is stated for every hall with a rolling action;
  - §§16–19 are the shoot, a construction whose hypotheses (§16(b)) are the data the headline
    needs.
  - The finite shadows of §§17(d) and 18(b) (reindexing along the cyclic predecessor of Fin n; the
    telescoping of a monotone family) are immediate from Mathlib Finset sums, so they are not
    library targets.

## Suppliers

All the suppliers are board designs. None of them is in `merge-order/ORDER.txt` yet, and each must
precede this roadmap there. The ids are filed ids, and each was checked in the supplier's filed
text (report, "Supplier ids").

- **HyperfiniteLengthCategories** (design #42849): §5 (transfer), §6 and §6(a) (internal maps, [n],
  dependent pairs), §8 and §8(c) (testable types, probes, closure under dependent pairs), §§9–11
  (spaces, plots, legality), §12 (sections, selection).
- **HyperfiniteLengthCategoriesPartII** (design #42868): §1(b) (orders of magnitude), §2 (scales,
  v(G), moderate, tiny), §6 and §6(a) (R_G, val, res), §7 and §7(d) (legal residue families; small
  types are testable), §12(a)–(d) (residue sums), §13(c) (telescoping over internal predicates).
- **HyperfiniteLengthCategoriesPartIII** (design #42875): §1, §2(b)–(c), §4 with (T), (L), (LI)
  and (O), §6(e), §7(b), §8(e), §9(a) and §9(c), §10(a), §11(c), §12(a)–(c) and §12(f), §15(a)–(f),
  §16(a)–(b), §17(c)–(d).
- **HyperfiniteLengthCategoriesPartV** (design #42890): §1(c) (low, thin, guarded), §5(b)–(c)
  (offers, rewards, penalties, two-way, global), §6(a), §7(a) and §7(c), §8 (sums of rewards),
  §10(e) (exact maxima), §11(c) (Extend; C4), §14(a) (wealth).
- **GlobalAndLocalRegisters** (design #42955): §12(a) (Readout), §12(b) (compilers, with mono,
  pull, piece, split, sparse, window, pi), §12(c) (catalogues), §12(d) (cold compilers, the
  constant A_q, the cold supply).
- **RestrictionSpacesOfStations** (design #42910): §8(c) (Galois connection of ρ_t and ρ_t⁻¹,
  antitone in time), §9(a)–(b) (free bars, depth, monotonicity of depth).
- **RestrictionToSynchronizedIntervals** (design #43245): §13(a) (tunes from G to L, Span, Fix).
  This is its last supplier in the merge order: RSI itself follows HLC I–VI, ExtractionOfGaussianFlags
  I, RSS I–III and GLR I.

These are compared and not imported (C7). They put nothing on Needs lines:

- ContinuousRankLatticesAndFiltrationsPartIII 2.2(a) (open pull request #7443, in the merge order);
- InternalWeakCurves §1(a) (design #43396);
- ValuationsOfOrderedFields 2.1(d), 2.2(d) and 2.3(a) (open pull request #8690, in the merge order;
  G1).

The libraries:

- Mathlib `Cardinal.mul_eq_self` (`Mathlib/SetTheory/Cardinal/Arithmetic.lean`) is used for the
  coding of cables, §1(b).
- Mathlib `Function.update` is used for the cover clause of drawers, §10(b), transferred.
- Neither pinned library has hyperreal scales, length categories, compilers or films (report,
  "Searches").

**Additions.** This part asks no supplier for an addition. The one addition the family's filing
names is the largest Lipschitz minorant for ConvexAnalysisAndDuality §2.3, through InternalWeakCurves
§7's Needs. It belongs to Part II and is that target's triage to settle.

## Consumers

These filed targets cite this part by section (C1). Each row lists the ids it cites:

| Target | Ids cited |
| --- | --- |
| OptimizationAlongIncreasingPathsPartII (#45306) | §§2(c), 7(a), 7(b), 8(b), 12(c), 14(a), 14(b), 15, 15(a)–(d), 16(b), 16(d), 17(d), 19(c), 24(a), 24(b), 26, 28(a)–(c); §27's category as ice(S) (its §2(d)) |
| OptimizationAlongIncreasingPathsPartIII (#45307) | §§1, 4, 7(a), 7(b), 15, 16(a), 16(b), 24, 24(a), 24(b), 25 |
| ExistenceOfInitialSquares (#45308) | §§5–6, 11–12, 16–18, 24 (halls, films, still, frame, montage, shoots, budgets, rushed families, lag, screens) |

None of them asks this part for an addition. Every id they cite exists in the filed text (checked).

Through Part III the family proves the rendering contract that RSI §17 states. RSI Part II §14(b)
and RSI Part VIII §§20–21 take that contract as a hypothesis. So the family's end goals depend on
it, as the filed "Why it matters" names them: ZerosOfEllipticLFunctions and RankAndOrderOfVanishing
(open pull requests) and TateShafarevichFiniteness (on main). Per C8, they are named only under
Downstream consumers.

## Sources

All three works are in `packages/OptimizationAlongIncreasingPaths/sources.toml`. They were fetched
through the sources service from the authors' repository `openai/math` at commit 25d68c0 (licence
class author-page, Apache-2.0) and are certified. No text is missing, so no `needs-references.toml`
is needed.

- **OAI26BSD = M1**: OpenAI, "On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over
  Q", OpenAI Math Release preprint, December 19, 2026 edition, `paper.pdf`. It is machine-written
  and not refereed, and it is used for comparisons only.
  - Printed pages equal page positions; the running heads were read on pp. 89–92, 96 and 102.
  - The pages for C2 and C9:
    - §3.7.3 "Optimization along increasing paths", p. 90, with the telescoping paragraph that
      §18(b) is compared with;
    - Definitions 3.66 "Coarsening and strictification" and 3.69 "Rewards", p. 91;
    - Definitions 3.70 "Tokenizations and relation operations" and 3.71 "Score condition Q", p. 92;
    - Definition 3.73 "Basic rewards from affine queries", p. 94;
    - Definition 3.74 "Roots and constant relations", p. 95;
    - Theorem 3.75 "Optimization along increasing paths", p. 96;
    - Definition 3.76 "Path tokens", p. 97, followed by the paragraph on the path delayed by one
      step;
    - Definitions 3.77 "Token relations" and 3.78 "Presented objects and arrows", p. 98;
    - Definition 3.79 "Degree envelope", p. 100;
    - Theorem 3.80 "Final restriction theorem", p. 102.
  - Every title that §29 names matches the text.
- **OAI26TSF = M2**: OpenAI, "Finiteness of Tate–Shafarevich groups of abelian varieties over number
  fields", same repository and edition. Definitions 7.13 "Coarsening the length scale" and 7.15
  "Strictification" and Lemma 7.16 "Strictification" are on p. 137 (running head read). It is used
  for comparison only.
- **OAI26lib**: the formal library in the same repository, `lean/OAI/NumberTheory/EllipticRank/Low`
  at commit 25d68c0. It is machine-written and not refereed. It was consulted as text, and nothing
  was built.
  - The manifest key is `Wealth.lean`.
  - The 30 other restated files were read at the same commit through the sources service, and their
    declarations were matched to the filed Source lines (report).
- No book or paper beyond these is needed. The filing writes the routes in full, with every budget
  count.

## Risks

- **R1. Every supplier is an unwritten design.**
  - None of HLC I, II, III, V, GLR I, RSS I and RSI has a README yet, so their ids may change. The
    Conventions table absorbs renumbering (C1).
  - The family needs the suppliers in the merge order before this part. RSI must precede it: RSI
    §13(a) is a supplier, and RSI §17 is proved in Part III.
  - Neither RSI nor any of the other suppliers cites this family, so the order has no cycle.
- **R2. Status dependence on HLC V §11(c) (T2).** §§23(a), 26 and 27 use only the clauses of Extend
  that HLC V derives from T1 sections of HLC I (C4). If HLC V's design leaves §11(c) as one T2
  section, the design records the filed explanation in §§23, 26 and 27 and keeps them T1, as filed.
- **R3. The acceptance test.**
  - Every object of this part is built on definitions of the HLC, GLR, RSS and RSI designs. Reels,
    halls, films, compilers, spools, R_G, R_L and length categories are in neither pinned library.
  - `Suggested.lean` can therefore state no headline of this part at the pins. The design records
    which statements are not statable until the suppliers exist, as the sibling parts record theirs.
    It adds no sorry'd data and no `set_option`.
  - G1's general form belongs to ValuationsOfOrderedFields' test, not to this one.
  - Finite shadows (§§17(d), 18(b) on `Fin n`) are composable from Mathlib and are not headlines. They
    are not offered as a substitute test.
- **R4. Forward references** (C8). The filed text names Parts II–III, RSI §17 and the end-goal
  roadmaps in its Scope and in §§14, 27, 28 and 29. If the README keeps them there, the reader of
  supplier edges would make the later parts suppliers of this one, which creates a cycle. They move
  under Downstream consumers.
- **R5. Unrefereed sources.** Everything rests on a machine-written, unrefereed manuscript and
  library.
  - Triage checked these routes by hand: §17(b) (budget ≼ A_q), §17(d), §18(b) (the delay), the lag
    rule of §18(c), the budget count of §19(b) (+4, +8, +20, +28 ≤ +64), §15(e) (fitting through
    HLC V §10(e)) and §28(c) (rolls at nearby times).
  - It found no error (report, "Checks").
  - All 143 filed declaration locators match their declarations at commit 25d68c0.
