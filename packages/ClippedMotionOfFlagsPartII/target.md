Verdict: part-ii
Name: ClippedMotionOfFlagsPartII
Base: ClippedMotionOfFlags
Owner: none

# Clipped motion of flags, Part II: motion data, costs and the statement of the motion theorem; interleaving at a real radius, marked pairs, the height term with the step bound, and averages over the lane

## Scope

This target is Part II of the roadmap ClippedMotionOfFlags, filed as board issue #47379. The filed
text (`packages/ClippedMotionOfFlagsPartII/filed.md`) is the specification, and the design reads all
of it. This brief gives the verdict and binds the design to the conventions C1–C10 and the general
targets G1–G3 below. The report (`reports/TARGET-ClippedMotionOfFlagsPartII.md`) records the searches,
the locator checks and the hand checks of the filed routes. The filed routes check out, and no filed
statement is false as written.

| Part | Roadmap | Subject (from its issue title) | State on the board (2026-12-27) |
| --- | --- | --- | --- |
| I | ClippedMotionOfFlags | averaging over packed families of points, striped flags, the rail, the midpoint grid, the lane and the vote, sums over registers, products of flags | target #47030, triaged `design` (brief submitted) |
| II | ClippedMotionOfFlagsPartII | this target | #47379 |
| III | ClippedMotionOfFlagsPartIII | the update by a flag, runs, and the reduction of the motion theorem to the existence of runs | target #47492, available, no triage file |
| IV | ClippedMotionOfFlagsPartIV | the tangent lattice of an object of weight one at a base point, pushes and flows, the plane of the ideal family | target #47705, available, no triage file |
| later | not filed | the run itself, through the approximation theorem for clipped paths (QuadraticDistanceLattices 4.9–4.10) | named in every filed Scope |

**Why `part-ii`.** The target continues ClippedMotionOfFlags in that roadmap's own direction. It is
filed under the name `ClippedMotionOfFlagsPartII`, it works "on the notions of Part I", and it uses
Part I's packed points, parcels, striped flags, the lane, the vote, the registers and the products of
flags while restating none of Part I's items. It starts where Part I stops: Part I builds the objects;
this part assembles them into motion data, states the motion theorem, and proves the calculus that
Part III uses to reduce the theorem to runs.

**No merge, not a duplicate.** I compared the target by mathematical object with every open target
and design on the board, with main, with the open roadmap pull requests and with the pinned Mathlib
and Tau Ceti (report, "Searches").
- *Parts III and IV* (#47492, #47705) restate other files of the same library folder (Part III:
  Alignment, Kick, Run, Budget, Spots, Keys, Threshold, Session, Chain; Part IV: the Velocity files and
  Ballet/Line, Ballet/Plane). They cite this part by filed § (Consumers). They are its consumers, not
  overlaps.
- *Part I* (#47030) owns the objects this part assembles. Part I's 1.3(c), (d) (closure and averaging
  of parcels) are read at unit points in 2.10(c), (d); that is a use, recorded in C9, not a second
  owner.
- *Supplier statements this part reads at flags.* 2.7(a) is HyperfiniteLengthCategoriesPartVI 2.6(a) at
  the points (pt X, pt Y, ι(r)•pt Z, 0); the k-interleaving laws are InterpolationByReferenceFlags
  2.6 at standard constants; the move invariances of 2.8(c) are InterpolationByReferenceFlags 3.9(d);
  the height is CalibrationOfShiftedHeightPartII 2.7. The filing lists these as instances, not
  restated, and the design keeps them so (C9).
- *GaugeChangeByExchange* (#47419) cites Part I only (its §§11–12); it does not use this part.
  *PresentationsOfRampStates* (#47431) compares two points moved by two different moves; 2.8(c)
  uses one move on both points, through InterpolationByReferenceFlags 3.9(d). *MinimalCostLifts*
  (#47009) has its own cost of lifts. None of these plans motion data, the cost cost_m, centred
  probes, gates or marked pairs.
- No roadmap on main or in an open pull request mentions motion data, phased families, centred probes,
  the comparator family, the ramp flag or the motion theorem (searches in the report).

**What this part owns.** Two layers and the relation section, under the filed numbers (C1). The layers
are forced by the dependencies: 2.8, 2.9 and 2.11 use the definitions of Layer 1 (motion data, the
height term, wideness, the ambient hypothesis), and Layer 1 uses nothing of Layer 2.
- *Layer 1, motion data, costs and the statement of the motion theorem (1.1–1.6).* Phased families,
  motion data, registers, the height term h_ε and the cost cost_m, interleaving radii, the vote of the
  data, ideal flags, comparators and targets (1.1). The conclusion Concl (1.2). The packing hypothesis
  (1.3). The metric hypothesis with the tempo τ (1.4). Gates at a round and the price hypothesis (1.5).
  The ambient hypothesis, wideness, the two admissible forms, the statement of the motion theorem and
  its three consequences of Amb (1.6, the headline).
- *Layer 2, interleaving, marked pairs, the height term and averages over the lane (2.7–2.11).*
  Interleaving at a real radius and one-sided bounds for nd (2.7). Products of flags and marked pairs
  (2.8). The laws of the height term and of the cost, centred probes and the step bound (2.9). Averages
  up to infinitesimals over the lane, and the parcel of a flag (2.10). The two phased families read on
  the lane (2.11).
- *Relation to the manuscript* (filed §12), a comparison without status.

Dependencies inside the part: 1.2–1.4 use 1.1; 1.5 uses 1.1 and 1.4; 1.6 uses 1.1–1.5; 2.7 uses no
section of this part and 2.10 uses 2.7 only; 2.8 uses 1.5, 1.6(b) and 2.7; 2.9 uses 1.1, 1.6 and 2.7–2.8; 2.11 uses
1.3–1.6, 2.7 and 2.10. No section cites a later one.

**Not in this part.** Any proof of the motion theorem 1.6: the filing states it and proves no part of
it. The update by a flag, runs and the reduction to runs are Part III. The tangent lattice and the
plane of the ideal family are Part IV. The run itself is the later part through QuadraticDistanceLattices
4.9–4.10. Clause (3) of the manuscript's Theorem 6.8 (laws of labels) is not part of the statement.

### Corrections and conventions (binding on the design)

- **C1, ids.** Consumers cite this part by filed §k(x): Part III cites §§1, 1(v), 2, 4, 5, 6, 6(a), 7,
  7(a)–(d), 8, 8(a)–(f), 9, 9(b), (c), (e), (f), 10, 10(b)–(e), 11, 11(b)–(d) and §12 in prose; Part
  IV cites §§1(i), 3, 4, 6, 6(b), 7(c), 11, 11(b), (c) and §12 ("Units") in prose. So item L.k is filed
  §k, with every clause letter, the numbered definitions (i)–(viii) of §1 and the conditions
  (P1)–(P5) of §3 kept.

  | Filed | Id | Subject |
  | --- | --- | --- |
  | §§1–6 | 1.1–1.6 | motion data and costs; the conclusion; packing; metric; gates and prices; the ambient hypothesis and the statement |
  | §§7–11 | 2.7–2.11 | interleaving at a real radius; marked pairs; the height term and the step bound; averages over the lane; the two families on the lane |
  | §12 | — | the closing section "Relation to the manuscript", with its labelled items (Units, Phases, Markers and comparators, Interleaving radii, Costs, Probes, One operation, Centring and the switch, The cue, Hypotheses) |

  - The Conventions carry this table once and say that "§k(x)" in the family's numbering is clause
    (x) of the item with minor id k, and that "§12" is the relation section.
  - New clauses take the next free letter of their item and are never inserted between filed
    clauses: G1 is 2.10(f), G2 is 2.8(g), G3 is 2.9(g).
- **C2, supplier ids.** The filing cites each supplier family in its short numbering. In the family's
  designs and briefs, filed §k of a part is item L.k of that part, clause letters kept. Write
  `Supplier L.k(x)`:

  | Filed | Cite as | Where the ids stand (2026-12-27) |
  | --- | --- | --- |
  | Part I §§1, 3(b)–(d), 4(a), (c), (d)(2), 5(c), 8(a)–(c), (e), 9, 10, 11(a)–(d)(4), 12(c), (e), 13(a)(2), 14 | ClippedMotionOfFlags 1.1; 1.3(b)–(d); 2.4(a), (c), (d)(2); 2.5(c); 3.8(a)–(c), (e); 3.9; 4.10; 5.11(a)–(d)(4); 5.12(c), (e); 5.13(a)(2); its "Relation to the manuscript" | its triage brief, C1 (submitted) |
  | HLC I §§5–11, 7(b), 7(d), 8(b), 8(c) | HyperfiniteLengthCategories 2.5, 3.6–3.8, 4.9–4.11; 3.7(b); 3.7(d); 3.8(b); 3.8(c) | accepted design, in ORDER |
  | HLC II §§1(a), (b), 2(b)–(d), 6(a), (b), 7(b), (d), 8(e), 10(c), 11(a), (d), 12(a), (d), 14(b), (c) | HyperfiniteLengthCategoriesPartII 1.1(a), (b); 1.2(b)–(d); 2.6(a), (b); 2.7(b), (d); 3.8(e); 4.10(c); 4.11(a), (d); 4.12(a), (d); 5.14(b), (c) | accepted design, in ORDER |
  | HLC III §§9, 10(b), 13 | HyperfiniteLengthCategoriesPartIII 3.9; 3.10(b); 3.13 | accepted design, in ORDER |
  | HLC IV §§2, 3, 4, 4(e), 9(b), 11(a), 12, 12(a) | HyperfiniteLengthCategoriesPartIV 1.2; 1.3; 1.4; 1.4(e); 3.9(b); 3.11(a); 4.12; 4.12(a) | accepted design, in ORDER |
  | HLC VI §§1, 2, 5(a)–(c), (e), 6(a)–(d), 10, 10(a)–(c) | HyperfiniteLengthCategoriesPartVI 1.1; 1.2; 2.5(a)–(c), (e); 2.6(a)–(d); 3.10; 3.10(a)–(c) | accepted design, in ORDER |
  | IBS II §§3, 6 | IndexBoundsOnSubquotientsPartII 1.3; 2.6 | its triage brief, C1 |
  | RSI I §7(a) | RestrictionToSynchronizedIntervals §3.7(a) | open pull request #9486 |
  | IWC I §§3, 13 | InternalWeakCurves 1.3; 3.13 | its triage brief |
  | RFL I §§2(a), (c)(4), (5), 6(1)–(3), (5), (7), 9(c)(4), (d) | InterpolationByReferenceFlags 1.2(a), (c)(4), (5); 2.6(1)–(3), (5), (7); 3.9(c)(4), (d) | its triage brief, C1 |
  | RFL III §5(b)(3), (4) | InterpolationByReferenceFlagsPartIII 3.5(b)(3), (4) | its triage brief, C1 |
  | CSH I §§1, 1(a)–(d), 7, 10, 11 | CalibrationOfShiftedHeight 1.1, 1.1(a)–(d); 3.7; 3.10; 3.11 | its triage brief, C1 |
  | CSH II §7 | CalibrationOfShiftedHeightPartII 2.7 | its triage brief, C1 (board pull request #48052, open) |
  | STF V §2, 2(g) | SimultaneousTranslatedFlagsPartV 1.2, 1.2(g) | its triage brief, C1 |
  | QDL I §9 | QuadraticDistanceLattices 4.9(a) | its triage brief (§§9–10 → 4.9–4.10) |
  | ValuationsOfOrderedFields §2 | ValuationsOfOrderedFields §1.2(b) | open pull request #8690 |

  Recheck each id against the supplier's README when the design is written; for the briefs whose
  designs are not written the ids are recommendations. "QDL I" is QuadraticDistanceLattices, a
  roadmap of one part: write its name without a part number.
- **C3, the citation form.** On 2026-12-27 ClippedMotionOfFlags, the HyperfiniteLengthCategories parts
  I–IV and VI, IndexBoundsOnSubquotientsPartII, InternalWeakCurves, InterpolationByReferenceFlags and
  its Part III, CalibrationOfShiftedHeight and its Part II, SimultaneousTranslatedFlagsPartV and
  QuadraticDistanceLattices are board packages or briefs only, with no roadmap pull request.
  - Cite these in the board's bare form (`Name 2.6; Name 2.7`, the full name before every id) on every
    Needs line and in every Dependencies paragraph. Do not write a board-only name followed by
    ", Part …" or another locator word, and do not give a signed example of such a name in a
    Conventions bullet that contains the Needs marker.
  - Sign RestrictionToSynchronizedIntervals (#9486) and ValuationsOfOrderedFields (#8690).
  - Prose citations may keep `§`. Recheck each round, since supplier pull requests open.
- **C4, one symbol, one meaning.** The filing reuses letters and words, against Part I and against its
  suppliers. Resolve each clash once in the Conventions:
  - *stripe.* Part I's stripe(b, f) of a paint (used in 1.5, 2.11) and QuadraticDistanceLattices'
    "stripe of slope κ" of a card meet in 1.5, where cards and band stripes appear together. Keep
    stripe(b, f) and line(u, v) for flags, and call the card's object "the array function of slope κ"
    or cite it by its id only.
  - *packed.* "s is packed for (b, P) at z" (1.3, a property of a phased family) versus Part I's
    packed families of points (1.1) and the packing of HyperfiniteLengthCategories 4.12. Say once that
    (P3) is where Part I's parcels enter, and keep the word "packed" for 1.3 with its arguments written.
  - *band, cost, tail, fee.* band(u, v) is a paint here; band(q) = (x, x + ℓ] is CalibrationOfShiftedHeight
    3.7's interval of a strip. cost_m(F; W) here versus cost(d) of a recipe there. ntail versus the
    strip's tail = (1 + C)⁻². The library's `fee` is h_ε here, while CalibrationOfShiftedHeight 3.7
    has the fee of a recipe (η² or 1): never write "fee" for h_ε.
  - *r.* A roof scale (⊥ < r < h < G), a register r (1.1, 1.2), and a real radius r (2.7–2.9). Say
    once which is meant in each item; the roof scale r is never used outside the notation of t. G3's
    radius of a probe is ρ.
  - *T.* The output family (T_r) of 1.2 and the relation T(p, q) of SimultaneousTranslatedFlagsPartV
    1.2 used in 2.8(e), 2.10(e).
  - *σ, s, b, m, C, h.* σ = res v(h) in the route of 1.6, σ(l) = st(col(l)) in 2.11, the strip's sign
    σ. s is a phased family, a sign, a real, and the strip's s = e^x. b is the representation datum and
    the strip's bank b. m is the real weight of the cost and the strip's m. C is the length category
    and the strip's C > 0, as filed. h is the roof scale and QuadraticDistanceLattices' margin h.
  - *step, gate, probe, register, round, vote, parcel, lane, ramp.* step(u, v, a) (1.5) versus "the step
    bound" (2.9(e)) and QuadraticDistanceLattices' one small step; gates here versus the gates of
    GaugeChangeByExchange; the centred probe versus the manuscript's subbundle probes; registers and
    rounds as in Part I 4.10, not GlobalAndLocalRegisters; the ramp flag P versus ramp_q and the
    SmoothedRampStates family.
- **C5, borrowed vocabulary.**
  - "C compact" is RestrictionToSynchronizedIntervals §3.7(a), which writes "C has full stock" (the
    library's one-field class): write it that way. "w graded" is InternalWeakCurves 3.13; the product
    bundle a × a is InternalWeakCurves 1.3.
  - Automorphisms of V and moves M·X are HyperfiniteLengthCategoriesPartIII 3.13 and
    HyperfiniteLengthCategoriesPartIV 1.4(e). The unit view, unit points pt X and nd, npair, ntail,
    nnorm, ntr are HyperfiniteLengthCategoriesPartVI 3.10. "Fits h" is HyperfiniteLengthCategoriesPartIV
    4.12(a).
  - x ⊴ a is CalibrationOfShiftedHeight 1.1. The standard part st is ValuationsOfOrderedFields §1.2(b),
    which rests on Mathlib `ArchimedeanClass.stdPart`, `ArchimedeanClass.stdPart_add`,
    `ArchimedeanClass.stdPart_mul`, `ArchimedeanClass.stdPart_monotoneOn` and
    `ArchimedeanClass.stdPart_map_real` (pinned source, Algebra/Order/Ring/StandardPart.lean).
  - The two indices main and store are QuadraticDistanceLattices' indices 1 and 2; cards, directions
    and "sorted with margin h" are its 4.9(a).
- **C6, statuses.**
  - The filed statuses stand: definitions for 1.1–1.5; "definitions; statement; T1 for (a)–(c)" for
    1.6; "definition; T1" for 2.7, 2.8 and 2.9; T1 for 2.10; "definitions; T1" for 2.11. The status
    word "Statement" means what the filing says: a proposition is defined and nothing of it is proved
    here.
  - 2.7's interleaving instances rest on InterpolationByReferenceFlags 2.6(7), 2.8(c) on its 3.9(d),
    and 2.9(a)(4), (5) on its 1.2(a); its brief gives these the status T2 or "instances". Say "T1
    relative to sections that are T2 where they stand", as Part I's brief does for its 5.12.
  - The triage checked by hand (report): 1.6(a)–(c); 2.7(a)–(d); 2.8(a), (e); 2.9(a)(2), (d)–(f);
    2.10(b), (e); 2.11(a) (the average of mix and the zero card), (d). The design checks the rest line
    by line.
- **C7, locators.**
  - The filed `file:line` Source lines must not appear in the roadmap. Cite OAI26lib by folder, file and
    declaration name in plain type. The folder is lean/OAI/NumberTheory/RankCircuits/Torque/Ballet, and
    the declarations at the filed lines are:
    - Seams (1.1–1.6): Spin, Play, fee, cost, no, budget, Play.vote, Play.center, Play.ante, Play.post,
      Play.goal, Play.Perform, Spin.Packs, Play.Packs, tempo, Play.Y, Play.X, Play.Angle, riff, reg,
      wind, band, cue, couple, Play.step, Play.applyStep, Play.pose, Play.setting, Play.sorted,
      Play.Setting, Play.Gate, Play.Quota, Floor, Theorem;
    - Base (1.6): Wide, Floor.wide, Floor.pair, Wide.vol, Wide.mass, Wide.pair, Wide.double,
      Floor.res_pos, Floor.factor, Fit, Laws;
    - Flags (2.7): Jog, unit_seg, unit_scale, nd_triangle, nd_comm, nd_self, nd_add, lift_sq, and in
      Jog: nn, refl, mono, symm, trans, nd, cap, fits, zero_box, add, add_right, install, scale, scale₀,
      norm, diag, drift, zero_ui, half, move; Span, Jog.span, and in Span: cap, nn, of_tiny, refl, mono,
      symm, trans, mul, square;
    - Duet (2.8): Wide.ntr, Wide.npair, Wide.nd_sq, Wide.ntail_sq, Wide.seat_bound, Wide.span, Jog.prod,
      move_pair, move_nd, move_ntr, move_ntail_sq, Span.move, Play.duet and duet_change, duet_zero,
      duet_add, duet_scale, duet_inf, duet_sup, duet_seg, duet_pair, duet_ntr, duet_nd_sq, duet_span,
      duet_jog, duet_jog₀, duet_uitail, duet_ui;
    - Prices (2.9): slope, and in Floor: positive, slope_mul, fee_eq, fee_add, fee_mid, fee_scale,
      fee_cancel, fee_zero, duo_slope, fee_prod, fee_grade, cost_mid, cost_prod, cost_grade, cost_drag;
      Key, and in Key: centered, gain, step, pair, zero;
    - Pack (2.10): Across with mk', const, add, sub, mul, bound, eq, tiny, cmp; Shows, unit_shift, and in
      Shows: parcel, bound, tr, scale, shift, add, sup, inf, seg, pair, sq, tail_sq, span, same, uitail,
      ui;
    - Signals (1.4, 2.11): wind_eq, wind_abs, band_eq, band_abs, band_print, mix, mix_eq, mix_mean, σ,
      air, air_st, air_abs, mix_st, σ_st, σ_sign, σ_rank, jitter_st, tempo_fin, timing, timing_st,
      cue_eq, cue_fin, Play.turn (the family at a time), Play.swivel, Play.line, Play.Live, and in Fit:
      ramp, stacked, stripe, line, step, const, jog_P, jog_line, spin, base, turn_zero, turn,
      turn_trace, turn_neutral, run, swivel, pose, line_zero, swivel_neutral, swivel_step, swivel_line;
      blank, blank_sorted, Fit.blank_pose.
  - The manuscript OAI26BSD (the filing's M1) is cited by printed number and page, never by line.
    Printed pages equal page positions:
    - Theorem 6.8 (Local motion), pp. 356–358: δ, the phases, the grid midpoints and the common
      marker on p. 356; parts (1) and (2), and the start of (3), on p. 357; the first two paragraphs
      of the proof on p. 358, where the duration 8C₀ of a round is stated;
    - §6.4.2, pp. 399–405: coordinates for the registers and Definition 6.51 on p. 399, the text after
      it continuing on p. 400; Definition 6.52 and (6.12), with the averaging over the participating
      registers, the threshold slack aδ and the 1-Lipschitz pairing, on p. 400; the duration of a round
      at most 8C on p. 404; "Uniformity in the input" (centring, the switch of the storage comparator,
      the substep bound) on pp. 404–405; the factor two from a pair's average to its sum and the end
      of the proof of Theorem 6.8(2) on p. 405.
- **C8, `Suggested.lean`.**
  - Every statement of this part lives in the hyperreal universe of the HyperfiniteLengthCategories
    family (scales, R_G, legality, length categories, weak curves, flags, unit points) and uses Part
    I's objects. Neither pinned library has any of these (report). No headline is statable at the pins.
  - `Suggested.lean` therefore states no theorem. Its module docstring names the statements that
    become statable once the HyperfiniteLengthCategories family, InternalWeakCurves,
    InterpolationByReferenceFlags, CalibrationOfShiftedHeight (both parts) and Part I are on main:
    1.6 (the motion theorem, as a Prop with its quantifier order), 2.7(a), 2.8(a), 2.9(e) and
    2.10(b). It imports nothing beyond what the docstring needs, has no sorry'd data and no
    `set_option` (every restated file sets one; do not copy it).
  - Do not substitute real-number shadows (inner-product forms of 2.7(a) or 2.9(d)) for the
    headlines: they are other statements. A Check in the README may compute such a shadow.
- **C9, relations stay comparisons or instances.** Below the items concerned, one sentence each:
  - 2.7(a) is HyperfiniteLengthCategoriesPartVI 2.6(a) at the points pt X, pt Y, ι(r)•pt Z and 0, with
    the homogeneity of 2.5(c) and 2.6(a) there; the last bound of 2.7(d) is the second form of the
    four-point estimate 2.6(b) at the four unit points. Do not restate the arena geometry.
  - 2.10(c) and (d) are ClippedMotionOfFlags 1.3(c), (d) read at unit points
    (HyperfiniteLengthCategoriesPartVI 3.10(a)), with =ₐ_z weakened to =ₐ by 2.10(a). Keep them as
    items (consumers cite them), with routes through Part I; do not restate parcels.
  - 2.8(c) cites InterpolationByReferenceFlags 3.9(d) at V′ = V for npair, nd and ntr; only the ntail
    identity is proved here.
  - The relation section compares, line by line, with no constant of one side identified with one
    of the other, as filed.
- **C10, Checks the design adds** (each worked in the report):
  - *Wideness is needed for the means.* If dim V < res(1/v(G))/2, then u_V = u_(V×V) = res(1/v(G)), so
    θ_V = 1 in G2 and npair(X × Y, X′ × Y′) is the sum, not the mean, of the two pairings.
  - *The step bound at r = 0.* X + scale(Q, std 0) = X + 0 = X (HyperfiniteLengthCategoriesPartIV 3.9(b),
    3.11(a)), so both sides of 2.9(e) are 0.
  - *G3 at ρ = 4.* ρ(ρ + 4) = 32 and (m/2)·32 = 16·m, which are the filed constants of 2.9(d), (e).
  - *The average of mix.* At v = 0, mix(u, 0) is the constant ι(u), and 2.11(a) gives avg = ι(u)
    exactly; for v ≠ 0 the exact value rests on ClippedMotionOfFlags 3.8(c) (E(U·col) = 0).
  - *The zero card.* |0| + |0| ≤ ς·(0 − 0) and 0 ≤ e_i·0, so the card with all entries 0 is sorted by
    every direction with margin 0, and pose(j, k, s, A₀, 0, i) = swivel(s, j, k, i) (2.11(d)).
  - *The quantifier order of 1.6.* K′ is chosen after m and K and before the scale and all data. The
    form "for all data there is K′" is weaker (non-uniform) and is not the headline.

## Final targets

**Filed targets** (C1 ids; statuses C6; class arguments as filed: C with full stock, w graded, and,
for the lane, index data, nonemptiness and testability). Each restates the declarations C7 lists for
its file.

| Id | Content | Status |
| --- | --- | --- |
| 1.1 | (i) phased families; (ii) motion data p = (b, P, y, x, (M_n)); (iii) registers with no(∗) = 0, no(j) = j + 1; (iv) h_ε(F) = height_a(F)/res ε and cost_m(F; W) = h_ε(F) + ι(m/2)·nd(F, W)²; (v) rad(∗) = N·8(1 + C)·δ, rad(j) = 8(1 + C)·δ; (vi) vote_p(n); (vii) Id_r, Cb_r, Ca_r; (viii) Tg_j | definitions |
| 1.2 | Concl(p, a, m, K): (1) interleaving within rad(r); (2) nd(T_j, Tg_j) ≺ 1; (3) Σ_r (cost_m(T_r; Ca_r) − cost_m(F_r; Cb_r)) ⊴ K·loss(d) | definition |
| 1.3 | packed for (b, P) at z: (P1)–(P5); Pack(p, z) | definitions |
| 1.4 | τ = ε/std(N), s⟨u⟩; Metric(p, K): (line), (tail), (Lipschitz), (switch) | definitions |
| 1.5 | o_j, n_j, ω = col·U, band, cue, step, pose, setting, sorted, Set(j, k, D); gates at j; Price(p, a, K) (1)–(3) | definitions |
| 1.6 | Amb(t, V, ε), wide; the motion theorem; the two admissible forms; (a) Amb gives wide and Amb on V × V; (b) wide gives u_V = dim V, weight 1, V × V wide, u_(V×V) = 2u_V; (c) res ε > 0 and (u_V)⁻¹(res ε)⁻¹ ≼_h 1 | definitions; statement; T1 for (a)–(c) |
| 2.7 | r-interleaving at a real radius r ≥ 0; instances; (a) the step inequality; (b) nd ⊴ r; (c) flags r-interleaved with 0; (d) one-sided bounds | definition; T1 |
| 2.8 | (a), (e) means over the two factors for wide V; (b), (f) interleaving of products and marked pairs; (c) move invariances; mp_j(F); (d) mp_j commutes with the operations | definition; T1 |
| 2.9 | slope; (a)(1)–(6); (b) the height term; (c) costs; centred probes; (d) the probe bounds; (e) the step bound; (f) products of probes and the zero probe | definition; T1 |
| 2.10 | x =ₐ avg f; (a) linear rules; (b) comparison rules; (c) parcels of flags; (d) statistics as averages; (e) bounds and tails from pointwise bounds | T1 |
| 2.11 | mix, σ, air, timing, swivel, line, live families; (a) bounds, printability, the average of mix, standard parts, the zero card; (b) parcels of P, stripes, lines, steps, constants; (c) parcels of the live families at a cue and of a pose; (d) pairings with P, steps and lines | definitions; T1 |

**Headlines, stated precisely.**

- **1.6, the motion theorem (status "statement": this part defines it and proves no part of it).** For every real
  m > 0 and every real K ≥ 1 there is a real K′ ≥ 1 such that the following holds for every scale G,
  all length categories C and H at G with C of full stock, every roof t over G with scales
  ⊥ < r < h < G, every graded weak curve w over (C, H, t), every object V of C and family V′ of
  objects of H indexed by the internal primes, every recipe d, strip q and ε ∈ ℝˢ, all motion data p
  for (d, q, ε) on V, every z ∈ R_G and every bundle a of w on (V, V′): if Amb(t, V, ε), Pack(p, z),
  Metric(p, K) and Price(p, a, K) hold, then for every family (F_r) of flags on V indexed by the N + 1
  registers, each fitting h with nd(F_r, Id_r) ≺ 1, there is a family (T_r) with T_r and F_r
  std(rad(r))-interleaved for every r, nd(T_j, Tg_j) ≺ 1 for every round j, and
  Σ_r (cost_m(T_r; Ca_r) − cost_m(F_r; Cb_r)) ⊴ K′·loss(d). OAI26lib Ballet/Seams, Theorem.
- **2.7(a), the step inequality.** For flags X, Y, Z on V and real r ≥ 0:
  nd(X + scale(Z, std r), Y)² − nd(X, Y)² ≤ ι(r)·(2·(npair(Z, X) − npair(Z, Y)) + ι(r)·npair(Z, Z)).
  OAI26lib Ballet/Flags, lift_sq.
- **2.7(d), one-sided bounds.** If nd(X, Y) ⊴ r and nd(Z, W) ⊴ s, then r ≥ 0,
  nd(X, Y)·nd(Z, W) ⊴ r·s, and (nd(X, W)² − nd(X, Z)²) − (nd(Y, W)² − nd(Y, Z)²) ⊴ 2·r·s. OAI26lib
  Ballet/Flags, Span.nn, Span.mul, Span.square.
- **2.8(a), means over a product.** For wide V: ntr, npair, nd² and ntail² of products are the means of
  the two factors'; (nd(left Z, X)² + nd(right Z, Y)²)/2 ≤ nd(Z, X × Y)². OAI26lib Ballet/Duet, the
  Wide lemmas.
- **2.9(d), (e), the step bound.** Let Q be a centred probe for (S, T) at price F (Q and 0
  4-interleaved, h_ε(Q) ⊴ F, npair(Q, S) =ₐ npair(Q, T)), and nd(X, S) ⊴ B, nd(Y, T) ⊴ B. Then
  npair(Q, X) − npair(Q, Y) ⊴ 4B + 4B and, for 0 ≤ r ≤ B, nd(X + scale(Q, std r), Y)² − nd(X, Y)² ⊴ 32·r·B;
  under Amb(t, V, ε), with C of full stock, w graded, m ≥ 0 and X fitting h:
  cost_m(X + scale(Q, std r); Y) − cost_m(X; Y) ⊴ r·(F + 16·m·B). OAI26lib Ballet/Prices, Key.centered,
  Key.gain, Key.step.
- **2.10(b), comparison of averages.** For x =ₐ avg f over the lane and y ∈ R_G: pointwise f ≤ₐ y gives
  x ≤ₐ y; pointwise f =ₐ y gives x =ₐ y; pointwise f ≺ 1 gives x ≺ 1; and x =ₐ x′ when x′ =ₐ avg g
  with f =ₐ g pointwise. OAI26lib Ballet/Pack, Across.bound, eq, tiny, cmp.
- **2.11(d), the pairings at a cue.** For a live family s and (p, z, K) admissible:
  npair(P, swivel(s, j, k, i)) ≺ 1, npair(step(u, v, r), swivel(s, j, k, i)) =ₐ ntr(s₀)·ι(u), and
  npair(line(0, v), swivel(s, j, k, i)) ≺ 1. OAI26lib Ballet/Signals, Fit.swivel_neutral, swivel_step,
  swivel_line.

**New general targets** (each a final target beside the filed one, which stays as filed).

- **G1 (2.10(f), averages over any testable index type).** Let S be a nonempty testable internal type
  of level 0 with index data (HyperfiniteLengthCategories 3.7(d), 3.8(b)), and in (c)–(e) b a
  representation datum of the integer matrices on S in V, parcels being those of ClippedMotionOfFlags
  1.3 over S. Then 2.10(a)–(e), with the convention of 2.10, hold with S in place of L. The filed
  2.10(a)–(e) are the case S = L (L nonempty and testable by ClippedMotionOfFlags 3.8(a)). Route (T1):
  the filed route, which uses of L only its nonemptiness, its testability (for
  HyperfiniteLengthCategoriesPartII 3.8(e) and 4.12(d)) and its index data. HyperfiniteLengthCategoriesPartII
  4.12(d) has only the exact laws of avg; the rules up to infinitesimals, for possibly infinite x, are
  owned nowhere.
- **G2 (2.8(g), products of flags on any object).** For every object V put
  θ_V = u_V/u_(V×V). Then 1/2 ≤ θ_V ≤ 1, θ_V = 1/2 if and only if V is wide, and for flags X, Y, X′, Y′
  on V, Z on V × V and a ∈ R_G: ntr(X × Y) = θ_V·(ntr X + ntr Y); npair(X × Y, X′ × Y′) =
  θ_V·(npair(X, X′) + npair(Y, Y′)); nd(X × Y, X′ × Y′)² = θ_V·(nd(X, X′)² + nd(Y, Y′)²);
  ntail(X × Y, X′ × Y′, a)² = θ_V·(ntail(X, X′, a)² + ntail(Y, Y′, a)²);
  θ_V·(nd(left Z, X)² + nd(right Z, Y)²) ≤ nd(Z, X × Y)²; and the identities of 2.8(e) for marked pairs
  with θ_V in place of 1/2. Route (T1): that of 2.8(a) without 1.6(b), since tr and pair are additive on
  products (ClippedMotionOfFlags 5.11(c), (d)(4)) and the normalisation divides by u_V and u_(V×V);
  u_(V×V) = max(2·dim V, res(1/v(G))) with dim(V × V) = 2·dim V (HyperfiniteLengthCategoriesPartIII
  3.10(b), HyperfiniteLengthCategoriesPartVI 3.10). The bound "nd ⊴ r" of 2.8(a) needs θ_V = 1/2 and
  stays filed only.
- **G3 (2.9(g), centred probes of any radius).** For real ρ ≥ 0 call Q a centred probe of radius ρ for
  (S, T) at price F if Q and 0 are ρ-interleaved, h_ε(Q) ⊴ F and npair(Q, S) =ₐ npair(Q, T). With the
  hypotheses of 2.9(d), (e) otherwise unchanged: npair(Q, X) − npair(Q, Y) ⊴ ρB + ρB; for 0 ≤ r ≤ B,
  nd(X + scale(Q, std r), Y)² − nd(X, Y)² ⊴ r·ρ(ρ + 4)·B; the cost increase is ⊴
  r·(F + (m/2)·ρ(ρ + 4)·B); and 2.9(f) holds at every radius. The filed centred probe is radius 4.
  Route (T1): the filed route with 2.7(c) at radius ρ (drift ρ·B, npair(Q, Q) ≤ ι(ρ)²).

**Considered and rejected** (report, "Generality"):
- *1.6 without the threshold QS_400000 < G.* The threshold is what makes the band paints printable at
  G (2.11(a), through ClippedMotionOfFlags 3.8(e): 2κ ≤ κ² < v(G) with κ = Q_400000). It is the
  hypothesis of the collection's theorem, which Part III reduces to runs under exactly these
  hypotheses; a weaker form would be a different statement with no route.
- *2.7(a) and 2.7(d) for points of any arena.* They are HyperfiniteLengthCategoriesPartVI 2.6(a), (b) at
  particular points, so a point form would restate that roadmap (C9).

## Suppliers

All must be earlier in the merge order (Risks R1). Ids per C2.

- **ClippedMotionOfFlags** (base; triage brief submitted, board issue #47030): stacking, wrapped points
  and packed families (1.1); parcels and their averages (1.3(b)–(d)); paints, printability, striped
  flags and stripe(b, f) (2.4(a), (c), (d)(2)); the parcel of a stripe (2.5(c)); the lane L with U,
  col and κ (3.8(a)–(c), (e)); the vote (3.9); rounds and registers (4.10); products of flags with left
  and right (5.11(a)–(d)(4)); degrees on a product (5.12(c), (e)); fitting at finite interleaving
  (5.13(a)(2)); its relation section for the averages over the lane.
- **HyperfiniteLengthCategories** (accepted design, in ORDER): internal types, transfer, internal maps,
  legality (2.5, 3.6, 4.9–4.11); the internal casts respecting powers (3.7(b)); index data (3.7(d));
  testable types and their products (3.8(b), (c)).
- **HyperfiniteLengthCategoriesPartII** (accepted design, in ORDER): the four relations at a scale and
  their laws (1.1(a), (b)); scales, v(G), moderate and tiny elements (1.2(b)–(d)); R_G, res, val
  (2.6(a), (b)); legal residue families and small types (2.7(b), (d)); extrema of legal families (3.8(e));
  slim measures (4.10(c)); residue integrals (4.11(a), (d)); averages (4.12(a), (d)); Q_i and QS_i
  (5.14(b), (c)).
- **HyperfiniteLengthCategoriesPartIII** (accepted design, in ORDER): dim (3.9); binary products with
  dim(V × V) = 2·dim V (3.10(b)); automorphisms (3.13).
- **HyperfiniteLengthCategoriesPartIV** (accepted design, in ORDER): flags, cuts, boxes, const_a, 0 (1.2);
  ⊓, ⊔ (1.3); +, shift, scale, seg (1.4) and moves (1.4(e)); X + 0 = X (3.9(b)); the cone identities
  (3.11(a)); fitting a scale (4.12, 4.12(a)).
- **HyperfiniteLengthCategoriesPartVI** (accepted design, in ORDER): arenas and derived operations (1.1,
  1.2); identities, order and boxes (2.5(a)–(c), (e)); the metric, the four-point estimate and the
  CAT(0) inequality (2.6(a)–(d)); the volume unit, the unit view, unit points and the normalised
  functionals (3.10, 3.10(a)–(c)).
- **IndexBoundsOnSubquotientsPartII** (brief): the sizes QN_i (1.3); representation data of the integer
  matrices (2.6).
- **RestrictionToSynchronizedIntervals** (open pull request #9486): full stock (§3.7(a)).
- **InternalWeakCurves** (brief): weak curves, bundles and product bundles at a roof (1.3); grading (3.13).
- **InterpolationByReferenceFlags** (brief): dg_a of scales and constants (1.2(a)); superadditivity and
  midpoint concavity of dg (1.2(c)(4), (5)); k-interleaving and its laws (2.6(1)–(3), (5), (7));
  x² ≤ₐ y² gives x ≤ₐ y (3.9(c)(4)); move invariance of the normalised functionals (3.9(d)).
- **InterpolationByReferenceFlagsPartIII** (brief): interleaving from boxes and nd ≤ res r at
  interleaving (3.5(b)(3), (4)).
- **CalibrationOfShiftedHeight** (brief): the calculus of ⊴ (1.1, 1.1(a)–(d)); recipes and strips (3.7);
  δ_q and ramp_q (3.10); premium and loss (3.11).
- **CalibrationOfShiftedHeightPartII** (brief at board pull request #48052): the height of a flag on a
  bundle, height_a(X) = −dg_a(X)/u_V (2.7).
- **SimultaneousTranslatedFlagsPartV** (brief): T(p, q) and p ∼ q with their laws (1.2, 1.2(g)).
- **QuadraticDistanceLattices** (brief): the two indices, signs, cards, directions and sorting with a
  margin (4.9(a)).
- **ValuationsOfOrderedFields** (open pull request #8690): the standard part on finite elements
  (§1.2(b)).
- **Mathlib** (names checked in the pinned source): `ArchimedeanClass.stdPart` and its lemmas listed in
  C5, behind ValuationsOfOrderedFields §1.2(b).

No addition is asked of any supplier. The filing asks for none, and every cited statement stands where
it says, with the content used (report, "Supplier checks"). Note for QuadraticDistanceLattices' design:
its brief lists only ClippedMotionOfFlags as a consumer, but it is this part that cites 4.9(a).

## Consumers

On the board, by filed § of this part, with ids per C1:
- **ClippedMotionOfFlagsPartIII** (#47492): 1.1, 1.1(v), 1.2, 1.4, 1.5, 1.6, 1.6(a); 2.7, 2.7(a)–(d);
  2.8, 2.8(a)–(f); 2.9, 2.9(b), (c), (e), (f); 2.10, 2.10(b)–(e); 2.11, 2.11(b)–(d); the relation
  section.
- **ClippedMotionOfFlagsPartIV** (#47705): 1.1(i), 1.3, 1.4, 1.6, 1.6(b), 2.7(c), 2.11, 2.11(b), (c);
  the relation section ("Units").
- The later part that builds the run (not filed) is expected to use 1.4, 1.5 and 2.11 with
  QuadraticDistanceLattices 4.9–4.10.
- In prose only, as the filing's end goals: ZerosOfEllipticLFunctions and RankAndOrderOfVanishing.
- GaugeChangeByExchange (#47419) cites Part I only and is not a consumer of this part.

## Sources

| Key | Work | Where read | Licence class | Use |
| --- | --- | --- | --- | --- |
| OAI26BSD | OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*, OpenAI Math Release preprint, December 19, 2026 edition (the filing's M1) | the authors' repository openai/math at commit 25d68c0, folder preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026, paper.pdf | author-page (Apache-2.0) | Relation to the manuscript only; locators in C7 |
| OAI26lib | OpenAI, formal library of the same repository, lean/OAI/NumberTheory | the same repository and commit; the seven files of RankCircuits/Torque/Ballet listed in C7 | author-page (Apache-2.0) | Source locators of 1.1–2.11 |

Both are recorded in `packages/ClippedMotionOfFlagsPartII/sources.toml` under the family's keys (as in
ClippedMotionOfFlags, CalibrationOfShiftedHeight, QuadraticDistanceLattices and
SimultaneousTranslatedFlagsPartV). Both are machine-written and unrefereed. No text is missing and
nothing is requested. The roadmaps cited are read on the board, at their pull-request heads, or (for
CalibrationOfShiftedHeightPartII) at the head of its board pull request.

## Risks

- **R1, board-only suppliers and placement.**
  - The base and eight further suppliers are triage briefs whose designs are not written:
    ClippedMotionOfFlags, IndexBoundsOnSubquotientsPartII, InternalWeakCurves,
    InterpolationByReferenceFlags and its Part III, CalibrationOfShiftedHeight and its Part II (brief in
    open board pull request #48052), SimultaneousTranslatedFlagsPartV and QuadraticDistanceLattices.
    None of them is in the merge order.
  - This part must come after all of them, after HyperfiniteLengthCategories I–IV and VI, and after
    RestrictionToSynchronizedIntervals and ValuationsOfOrderedFields. It must come before
    ClippedMotionOfFlagsPartIII and ClippedMotionOfFlagsPartIV.
  - No supplier cites this part (each brief lists it, if at all, as a consumer), so there is no cycle.
  - Their ids (C2) are recommendations until their designs are written.
- **R2, the headline is a statement only.** 1.6 is a Prop that this part defines and does not prove.
  Its proof is spread over Part III (the reduction to runs), Part IV and an unfiled later part (the run,
  through QuadraticDistanceLattices 4.9–4.10). Until those are triaged and designed, the headline
  stays open, and no consumer may cite it as proved. The design must keep its quantifier order (C10).
- **R3, the acceptance test is empty.** No headline is statable at the pins (C8). `Suggested.lean`
  states no theorem until the HyperfiniteLengthCategories family, its other suppliers and Part I are
  on main.
- **R4, homonyms.** stripe, packed, band, cost, fee, tail, r, T, σ, s, b, m, C, h, step, gate, probe
  (C4). Layer 1 combines Part I's objects with CalibrationOfShiftedHeight's strips and
  QuadraticDistanceLattices' cards in 1.5; an unresolved clash there makes the gate unreadable.
- **R5, the sources.** Both texts are machine-written and unrefereed. The filed "l.N" manuscript
  locators come from another text extraction and are offset by about 714 to 810 lines from the PDF's
  text; the README cites printed numbers and pages only (C7).
- **R6, statuses inherited from T2 sections.** 2.7's interleaving instances, 2.8(c) and 2.9(a)(4), (5)
  rest on clauses that are T2 or instances where they stand (C6). If those owners change the
  clauses, these items follow.
