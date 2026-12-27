Verdict: part-ii
Name: ClippedMotionOfFlagsPartIII
Base: ClippedMotionOfFlags
Owner: none

# Clipped motion of flags, Part III: the update by a flag and runs; the reduction of the motion theorem to the existence of runs

## Scope

This target is Part III of the roadmap ClippedMotionOfFlags, filed as board issue #47492. The filed
text (`packages/ClippedMotionOfFlagsPartIII/filed.md`) is the specification, and the design reads all
of it. This brief gives the verdict and binds the design to the conventions C1–C10 and the general
targets G1–G4 below. The report (`reports/TARGET-ClippedMotionOfFlagsPartIII.md`) records the
searches, the locator checks and the hand checks of the filed routes. The filed routes check out, and
no filed statement is false as written.

| Part | Roadmap | Subject (from its issue title) | State on the board (2026-12-27) |
| --- | --- | --- | --- |
| I | ClippedMotionOfFlags | averaging over packed families of points, striped flags, the lane and the vote, sums over registers, products of flags | target #47030, triaged `design` (brief on main of the board) |
| II | ClippedMotionOfFlagsPartII | motion data, costs and the statement of the motion theorem; interleaving at a real radius, marked pairs, the height term, averages over the lane | target #47379, triaged `part-ii` (brief submitted) |
| III | ClippedMotionOfFlagsPartIII | this target | #47492 |
| IV | ClippedMotionOfFlagsPartIV | the tangent lattice of an object of weight one at a base point, pushes and flows, the plane of the ideal family | target #47705, available, no triage file |
| later | not filed | the construction of a run for every admissible (p, z, K), through the approximation theorem for clipped paths (QuadraticDistanceLattices 4.9–4.10) | named in the filed Scope and in 2.9 |

**Why `part-ii`.** The target continues ClippedMotionOfFlags in that roadmap's own direction. It is
filed under the name `ClippedMotionOfFlagsPartIII`, it works "on the notions of Parts I and II", and
it restates none of their items. It starts where Part II stops: Part II states the motion theorem
(its 1.6) and proves the calculus of interleaving, marked pairs, costs and averages; this part defines
the update by a flag and runs, and proves that a run gives the conclusion of the motion theorem
(2.9(d)) and that the existence of runs gives the motion theorem (2.9(e)). Base is the roadmap's
Part I, as for Part II.

**No merge, not a duplicate.** I compared the target by mathematical object with every open target
and design on the board, with main, with the open roadmap pull requests and with the pinned Mathlib
and Tau Ceti (report, "Searches").
- *Parts I, II and IV* restate other files of the same library folder (Part I: the Pas, Prism, Game
  and Assembly files; Part II: Ballet/Seams, Base, Flags, Duet, Prices, Pack, Signals; Part IV: the
  Velocity files with Ballet/Line and Ballet/Plane). This part restates Ballet/Alignment, Kick, Run,
  Budget, Spots, Keys, Threshold, Session and Chain; no file is shared. Parts I and II are its
  suppliers. Part IV cites this part's 2.5(a) (the standard parts of distances along the ideal
  family) and its relation section, so it is a consumer.
- *The nearest owned statements are cited, not restated* (C9): the clamp cl_r of 2.7(a) is
  InterpolationByReferenceFlagsPartIII 3.5 at radius std r; the minimisers of penalty-like families on
  flags on a grain are RestrictionToSynchronizedIntervals §3.9(c) (2.7(b) is for a merely legal
  objective, which that clause does not cover); optimisation over stocked families is
  HyperfiniteLengthCategoriesPartV 3.13(c) (reward- and penalty-like payoffs over a testable index,
  not a sequence of a legal objective); countable comprehension and extrema on hyperfinite sets are
  NonstandardExtensionsAndTransfer §§4.9(b), 3.5(d), compared only, as filed; cards, directions, the
  ranking, the pulse and the kick are QuadraticDistanceLattices 4.9(a).
- *Other board targets.* PresentationsOfRampStatesPartIII (#47658) has a "reachability with a cap"
  for rules of weighted steps and subharmonic functions; its reach relation is unrelated to the
  relation ℛ of a run. ActivationOfProjectedProductsPartIV (#9036) 2.4 has "reaches and the midpoint
  step" of a convex engine on tapes, also unrelated. GaugeChangeByExchange (#47419, #47576, #47618),
  SmoothedRampStates (#47430, #47528, #47626), StabilityCriterionForTranslations (#47513, #47628) and
  MinimalCostLifts (#47009) plan none of the objects below.
- No roadmap on main or in an open pull request mentions the alignment condition, the update by a flag,
  runs, reference pairs, storage comparators, the settlement of a round or the reduction to runs
  (searches in the report).

**What this part owns.** Two layers and the relation section, under the filed numbers (C1). The layers
are forced by the dependencies: Layer 2 uses the definitions of Layer 1 (the update, runs and the
constants of a round), and Layer 1 uses nothing of Layer 2.
- *Layer 1, updates and runs (1.1–1.4).* The alignment condition Al(X, Y; u, W) with its four laws
  (1.1). The jitter and constant pairs J_j(s), E_j(s, t, h), the update upd_j(W; s, t, h), the pulse
  and kick of a card at every real s, and the accuracy of the update on settings (1.2). φ, Θ, the
  midpoint step mid_r, the opening and ending flags Op_r(S), En_r(S), and runs with (R1)–(R3) (1.3).
  The constants ρ, Γ, ψ, Ξ and K′(m, K) of a round with their bounds (1.4).
- *Layer 2, the reduction to runs (2.5–2.9).* Reference pairs Ref_r(c) and storage comparators Cs_k
  (2.5). The probe Pr_r and centred probes of a round (2.6). A flag at infinitesimal distance: the
  clamp, the countable lower bound, the selection theorem (2.7). One round: reached flags, one update,
  the settlement theorem (2.8). The chain over the rounds, telescoping, the conclusion from a run and
  the reduction (2.9).
- *Relation to the manuscript* (filed §10), a comparison without status.

Dependencies inside the part: 1.2 uses 1.1; 1.3 uses 1.2; 1.4 uses 1.3; 2.5 uses 1.3; 2.6 uses 1.2,
1.3 and 2.5; 2.7 uses no section of this part; 2.8 uses 1.2–1.4 and 2.5–2.7; 2.9 uses 1.2–1.4, 2.5
and 2.8. No section cites a later one.

**Not in this part.** The statement of the motion theorem (Part II 1.6). The construction of a run (a
later, unfiled part: the collection's Ballet/Finale, through QuadraticDistanceLattices 4.9–4.10, whose
clipped steps have the accuracy 1.2(f)). The tangent lattice and the plane of the ideal family (Part
IV). Clause (3) of the manuscript's Theorem 6.8 (laws of the labels). So the motion theorem is not
proved by this part: 2.9(e) proves it from a hypothesis that the later part discharges.

### Corrections and conventions (binding on the design)

- **C1, ids.** Consumers cite this part by filed §k(x): Part IV cites §5(a) and §10 in prose. So item
  L.k is filed §k, with every clause letter, the numbered definitions (i)–(v) of §3, the conditions
  (R1)–(R3), (start), (idle), (step) and the sub-items (1)–(6) of §6(b) kept.

  | Filed | Id | Subject |
  | --- | --- | --- |
  | §§1–4 | 1.1–1.4 | the alignment condition; the update by a flag and its accuracy on settings; runs; the constants of a round |
  | §§5–9 | 2.5–2.9 | reference pairs and storage comparators; centred probes of a round; a flag at infinitesimal distance; one round; the reduction to runs |
  | §10 | — | the closing section "Relation to the manuscript", with its labelled items (The update, Accuracy, Time steps, Start of a round, Durations, References and comparators, The switch, Distance to the references, Substeps and the sum, The factor two) |

  - The Conventions carry this table once and say that "§k(x)" in the family's numbering is clause
    (x) of the item with minor id k, and that "§10" is the relation section.
  - New clauses take the next free letter of their item and are never inserted between filed
    clauses: G4 is 1.1(e), G1 is 2.7(h), G2 is 2.7(i), G3 is 2.9(f).
- **C2, supplier ids.** The filing cites each supplier in its short numbering. In the family's designs
  and briefs, filed §k of a part is item L.k of that part, clause letters kept. Write
  `Supplier L.k(x)`:

  | Filed | Cite as | Where the ids stand (2026-12-27) |
  | --- | --- | --- |
  | Part I §§8(d), 11, 11(b), 12(a), 13(a)(3), (4) | ClippedMotionOfFlags 3.8(d); 5.11, 5.11(b); 5.12(a); 5.13(a)(3), (4) | its brief, C1 (on the board's main) |
  | Part II §§1, 1(iv)–(viii), 2, 4, 5, 6, 6(a), 7, 7(a)–(d), 8, 8(a)–(f), 9, 9(a)(5), (6), 9(b), (c), (e), (f), 10, 10(a)–(e), 11, 11(a)–(d), 12 | ClippedMotionOfFlagsPartII 1.1, 1.1(iv)–(viii); 1.2; 1.4; 1.5; 1.6, 1.6(a); 2.7, 2.7(a)–(d); 2.8, 2.8(a)–(f); 2.9, 2.9(a)(5), (6), 2.9(b), (c), (e), (f); 2.10, 2.10(a)–(e); 2.11, 2.11(a)–(d); its relation section | its brief, C1 (submitted) |
  | HLC I §§4(c), 5–11, 6(c), 8(b), 9(b)–(d), 10(a), (b), 11(a), (c), 13(a), (b) | HyperfiniteLengthCategories 2.4(c), 2.5, 3.6–3.8, 4.9–4.11; 3.6(c); 3.8(b); 4.9(b)–(d); 4.10(a), (b); 4.11(a), (c); 4.13(a), (b) | accepted design, in ORDER |
  | HLC II §§1, 1(a), (b), 2, 2(b)–(d), 6, 6(a), (b), 7, 7(a), (c), 8, 8(e) | HyperfiniteLengthCategoriesPartII 1.1, 1.1(a), (b); 1.2, 1.2(b)–(d); 2.6, 2.6(a), (b); 2.7, 2.7(a), (c); 3.8, 3.8(e) | accepted design, in ORDER |
  | HLC III §9(a) | HyperfiniteLengthCategoriesPartIII 3.9(a) | accepted design, in ORDER |
  | HLC IV §§1, 1(c), 2, 2(b), (c), 3, 3(a), 4, 4(e), 11(a), 12, 12(a) | HyperfiniteLengthCategoriesPartIV 1.1, 1.1(c); 1.2, 1.2(b), (c); 1.3, 1.3(a); 1.4, 1.4(e); 3.11(a); 4.12, 4.12(a) | accepted design, in ORDER |
  | HLC V §13(a) | HyperfiniteLengthCategoriesPartV 3.13(a) | accepted design, in ORDER |
  | HLC VI §§1, 2, 2(b), 10 | HyperfiniteLengthCategoriesPartVI 1.1, 1.2, 1.2(b); 3.10 | accepted design, in ORDER |
  | RSI I §§7(a), 9(c) | RestrictionToSynchronizedIntervals §§3.7(a), 3.9(c) | open pull request #9486 |
  | RestrictionSpacesOfStations §7(a) | RestrictionSpacesOfStations §1.7(a) | open pull request #9131 |
  | IWC I §§3, 3(1), 6, 6(a), 13 | InternalWeakCurves 1.3, 1.3(1); 2.6, 2.6(a); 3.13 | its brief, C1 |
  | RFL I §§2, 2(c)(1), 6, 6(1), (3)–(6) | InterpolationByReferenceFlags 1.2, 1.2(c)(1); 2.6, 2.6(1), (3)–(6) | its brief, C1 |
  | RFL III §5, Definitions, 5(b)(1), (2) | InterpolationByReferenceFlagsPartIII 3.5, its definitions, 3.5(b)(1), (2) | its brief, C1 |
  | EGF I §10(b)–(d) | ExtractionOfGaussianFlags §3.10(b)–(d) | open pull request #9330 |
  | CSH I Notation, §§1, 1(a)–(c), 7, 10, 10(a), 11, 11(a), (c) | CalibrationOfShiftedHeight Conventions (its filed Notation); 1.1, 1.1(a)–(c); 3.7; 3.10, 3.10(a); 3.11, 3.11(a), (c) | its brief, C1 |
  | CSH II §7 | CalibrationOfShiftedHeightPartII 2.7 | its brief (on the board's main) |
  | QDL I §9(a) | QuadraticDistanceLattices 4.9(a) | its brief (§§9–10 → 4.9–4.10); design not written |
  | ValuationsOfOrderedFields §2, 2(b) | ValuationsOfOrderedFields §1.2, §1.2(b) | open pull request #8690 |
  | NonstandardExtensionsAndTransfer §§5(d), 9(b) | NonstandardExtensionsAndTransfer §§3.5(d), 4.9(b) | open pull request #8484 (compared only) |

  Recheck each id against the supplier's README when the design is written; for the briefs whose
  designs are not written the ids are recommendations. "CSH I §11(c), fourth inequality" is the last
  inequality of CalibrationOfShiftedHeight 3.11(c), N·(1 + C)·(δ_q·premium + δ_q²·(1 + C + N·tail)) ≤
  loss; cite it so. "QDL I" is QuadraticDistanceLattices, a roadmap of one part: write its name
  without a part number.
- **C3, the citation form.**
  - On 2026-12-27 ClippedMotionOfFlags and its Part II, the HyperfiniteLengthCategories parts I–VI,
    InternalWeakCurves, InterpolationByReferenceFlags and its Part III, CalibrationOfShiftedHeight and
    its Part II and QuadraticDistanceLattices are board designs or briefs only, with no roadmap pull
    request. Cite these in the board's bare form (`Name 2.6; Name 2.7`, the full name before every id)
    on every Needs line and in every Dependencies paragraph. Do not write a board-only name followed
    by ", Part …" or another locator word, and do not give a signed example of such a name in a
    Conventions bullet that contains the Needs marker.
  - Sign RestrictionToSynchronizedIntervals (#9486), RestrictionSpacesOfStations (#9131),
    ExtractionOfGaussianFlags (#9330) and ValuationsOfOrderedFields (#8690).
  - NonstandardExtensionsAndTransfer (#8484) is compared in the prose of 2.7, never on a Needs line.
  - Prose citations may keep `§`. Recheck each round, since supplier pull requests open.
- **C4, one symbol, one meaning.** The filing reuses letters and words against Parts I and II and
  against its suppliers. Resolve each clash once in the Conventions:
  - *P.* The ramp flag P (ClippedMotionOfFlagsPartII 1.1) and the generic target flag P of 2.7(e)–(g)
    (obj(Y) = max(nd(Y, P), …)). Give the flag of 2.7 another letter; 2.8(g) then applies 2.7(g) with
    that flag equal to En_r(S).
  - *ρ.* ρ(x) = δ·(C + 5x) is the interleaving allowance (not the radius rad of
    ClippedMotionOfFlagsPartII 1.1(v), not the probe radius ρ of its G3 2.9(g), not ρ = res r of
    InterpolationByReferenceFlagsPartIII 3.5, not CalibrationOfShiftedHeight's pseudometric ρ_r).
  - *r, h, d, C.* r is a round in 1.3, 2.5, 2.6, 2.8 and a real radius in 2.7, as filed; the roof
    scale r is never used outside the notation of t. h is a duration in 1.2, 1.3, 2.8 and the roof
    scale in "fits h" and in 2.7(e)(3); in 2.8, where both occur, the roof scale is H₀, as filed; QDL's
    margin h is the duration h of 1.2. d is the recipe, the fine radius d ∈ ℝˢ of 2.7(c)–(e) and G2,
    and the distance d(·, ·) of points in 1.1(d); say once which is meant in each item. C is the
    length category and the strip's C > 0, as in Parts I and II.
  - *S, A, U, e, k, t.* S is a run and, in the route of 1.2(f), a setting: rename the route's letter.
    A is a card and the real A of 2.5(a) (Part IV writes "the real of Part III §5(a)"). U is the cost
    comparator flag of 2.7(e)–(g), U₀, U the storage flags of 2.8 and Part I's lane U. e is a direction's
    second entry (D = (ς, e)), the real e of 2.7(f)–(g) and the precision e > 0 of (R3). k is the cue
    index of setting(j, k, …), a natural number in 1.3 and 2.5, and the radius of "k-interleaved
    (InterpolationByReferenceFlags 2.6)". t is the roof and a time.
  - *E, J, Pr, pr.* E_j is the constant pair, not Part I's expectation E (3.8(c)); J_j the jitter pair,
    not Part I's centred-grid jitter (3.7); Pr_r the probe flag of 2.6 and pr(X) the price of 2.8.
  - *kick, tick, fit, mesh, run, round.* The kick of a card (QuadraticDistanceLattices 4.9(a)) is not
    the collection's Lean `kick` of Ballet/Kick (which is upd_j); the Lean `tick` is mid_r; the Lean
    `fit` of Ballet/Threshold is cl_r, not "fits h"; the Lean `mesh` lemma is 2.7(d), not the grain
    mesh(a, b, d) of ExtractionOfGaussianFlags §3.10(d) nor HyperfiniteLengthCategoriesPartII 3.9. A
    run (1.3) is a sequence of flags; a round is an element of {0, …, N − 1} (Part I 4.10; the
    collection's `d.Run` is the type of rounds).
  - *probe.* "Centred probe" (ClippedMotionOfFlagsPartII 2.9, here 2.6) is never shortened to "probe",
    which is HyperfiniteLengthCategories 3.8(b)'s testable type, used in the route of 2.7(b).
  - *tail, Λ, σ, s, m, b.* tail is the strip's (1 + C)^(−2), not ntail; Λ = 1 + C + N·tail in 1.4 is
    not the manuscript's penalty parameter Λ; σ(l) is ClippedMotionOfFlagsPartII 2.11's; s is a real,
    a sign, and the strip's s = e^x; m is the cost weight and the strip's m; b the datum of p and the
    strip's bank.
- **C5, borrowed vocabulary.**
  - "C compact" is RestrictionToSynchronizedIntervals §3.7(a), which writes "C has full stock" (the
    collection's one-field class): write it that way. "w graded" is InternalWeakCurves 3.13; the
    product bundle a × a is InternalWeakCurves 1.3.
  - x ⊴ a is CalibrationOfShiftedHeight 1.1, and a quotient by 0 is 0 by its Conventions. The standard
    part st is ValuationsOfOrderedFields §1.2(b), which rests on Mathlib `ArchimedeanClass.stdPart`.
  - Unit points, nd, npair, ntr are HyperfiniteLengthCategoriesPartVI 3.10; the joint calculus is its
    1.2(b). Moves are HyperfiniteLengthCategoriesPartIV 1.4(e); "fits h" is its 4.12(a); the modular
    law of flags is its 1.3(a) (Mathlib `sup_inf_assoc_of_le`).
  - r-interleaving at a real radius, marked pairs, centred probes, parcels and the families on the
    lane are ClippedMotionOfFlagsPartII 2.7–2.11; k-interleaving at k ∈ ℝˢ is
    InterpolationByReferenceFlags 2.6; the clamp is InterpolationByReferenceFlagsPartIII 3.5.
  - Token racks and stocked families are HyperfiniteLengthCategoriesPartV 3.13(a); flags on a grain
    form one when C has full stock (RestrictionToSynchronizedIntervals §3.9(c)). Extension of sequences
    and the horizon are HyperfiniteLengthCategories 4.13(a), (b); extrema of legal maps on a nonempty
    testable type are HyperfiniteLengthCategoriesPartII 3.8(e). Meshes and rounding by the pick of
    right ends are ExtractionOfGaussianFlags §3.10(b)–(d). Roofs are RestrictionSpacesOfStations
    §1.7(a).
  - Cards, directions, "sorted by D with margin h" and the ranking are QuadraticDistanceLattices
    4.9(a); its indices 1, 2 are main, store.
- **C6, statuses.**
  - The filed statuses stand: "definition; T1" for 1.1; "definitions; T1" for 1.2, 1.4, 2.5, 2.6, 2.8;
    "definitions; T1 for (a)" for 1.3; T1 for 2.7 and 2.9; the relation section is a comparison only.
  - 2.6(b)(3), (5), (6) and 2.8(c)–(f) use the interleaving laws of ClippedMotionOfFlagsPartII 2.7–2.8,
    which rest on InterpolationByReferenceFlags 2.6(7) (T2 where it stands); 2.7(e)(3) uses
    InterpolationByReferenceFlags 1.2(c)(1) (T1) and InternalWeakCurves 2.6(a) (definitions). Say "T1
    relative to sections that are T2 where they stand" for 2.6 and 2.8, as Parts I and II do.
  - The triage checked by hand (report): 1.1(a), (d) (the scalar identity); 1.2(b)–(f) (the card
    arithmetic against QuadraticDistanceLattices 4.9(a) and the collection's Card.pulse, Card.rank,
    Card.revert, Card.kick); 1.3(a); 1.4(a)–(c), with the expansion of Ξ; 2.5(c), (d) (the constants
    21/10 and 11/10), (f), (g); 2.6(b)(3), (c); 2.7(a), (c), (f), (g); 2.8(a), (c), (e), (f), (h);
    2.9(d), (e). The design checks the rest line by line.
- **C7, locators.**
  - The filed `file:line` Source lines must not appear in the roadmap. Cite OAI26lib by folder, file and
    declaration name in plain type, with RC = lean/OAI/NumberTheory/RankCircuits. The restated files
    are in RC/Torque/Ballet, and the declarations at the filed lines are:
    - Alignment (1.1): Aligned, replace, span, duet, hit, pack;
    - Kick (1.2): Span.add_right, Span.touch, shake, dip, kick, setting_duet, sorted_duet, pulse_hit,
      revert_hit, rank_aligned, rank_hit, kick_hit; and RC/Torque/Sticky/Rank: Card.rank, bump,
      Card.pulse, Card.revert, Card.kick;
    - Run (1.3): nr, φ, room, room_bounds, tick, lead, store, opening, ending, Run;
    - Budget (1.4): radius, rate, toll, bill, factor, radius_mono, radius_final, rate_pos, toll_mono,
      factor_one, total_bill; and RC/Assembly/Price: sticky_budget;
    - Spots (2.5): live_y, live_x, pin, spot, spot_prod, compare, pos, line_st, turn_span, spot_setting,
      spot_zero, pin_span, pin_main, pin_store, centered, compare_zero, compare_final, compare_span,
      compare_switch;
    - Keys (2.6): prime, Working, preload, dip_prod, dip_cancel, Jog.const, Jog.move₀, Play.dip_jog,
      Play.dip_small, Play.Gate.jog, prime_jog, shake_jog, and the lemmas gate, prime, shake, dip_cancel;
    - Threshold (2.7): fit, fit_jog, fit_self, fit_nudge, listed, sturdy, mesh, nudge_d, square,
      fee_mesh, best, close;
    - Session (2.8): Session, origin, target, price, Reach, fits, close, ori, tgt, idle, charge, start,
      half, dip_charge, kick, paid, paid_grade, settle;
    - Chain (2.9): Jog.chain, telescope, Span.tiny, choose_chain, Laws.perform, of_run;
    - Finale (named only, the later part): tick, drive, performance.
  - The collection's dictionary, for the README's Locator lines: `Span X Y r` is nd(X, Y) ⊴ r, `Jog`
    is r-interleaving, `Nudged` is k-interleaving; room = Θ, radius = ρ, rate = Γ, toll = ψ, bill = Ξ,
    factor = K′; spot = Ref_r, pin its factors, compare = Cs_k, prime = Pr_r, Working = "a centred probe
    of the round", shake = J_j, dip = E_j.
  - The manuscript OAI26BSD (the filing's M1) is cited by printed number and page, never by line.
    Printed pages equal page positions:
    - Theorem 6.8 (Local motion), pp. 356–358, with parts (1) and (2) on p. 357 and the first two
      paragraphs of the proof (the round duration 8C₀, the sum over rounds) on p. 358;
    - §6.4.2, pp. 399–405: Definition 6.52 (update by a probe) on p. 400; Definition 6.53 (full
      selection of a sector) on p. 401; Lemma 6.55 (accuracy of a sorted update) on p. 402; the linear
      function added at the start of a round by centred suffix steps of total duration at most 2C on
      p. 403; the time steps shorter than the minimum gap, the round duration at most 8C, the
      references and comparators with time changes at most 4ε/N, the switch of the storage comparator
      and the distance O(C₊ + Nτ + β_in) to the references on p. 404; the mixed term from the
      four-point inequality on pp. 404–405; the substep bound, the sum over 8CN, the factor two and
      the end of the proof of Theorem 6.8(2) on p. 405.
- **C8, `Suggested.lean`.**
  - Every statement of this part lives in the universe of the HyperfiniteLengthCategories family and
    uses the objects of Parts I and II. Neither pinned library has that universe (report). No headline
    is statable at the pins.
  - `Suggested.lean` therefore states no theorem. Its module docstring names the statements that
    become statable once the HyperfiniteLengthCategories family, InternalWeakCurves,
    InterpolationByReferenceFlags (both parts), CalibrationOfShiftedHeight (both parts),
    QuadraticDistanceLattices and Parts I and II are on main: 2.9(d), 2.9(e) with G3, 2.8(i), 2.7(g)
    with G2, 2.7(h) (G1) and 1.2(f). It has no sorry'd data and no `set_option` (every restated file
    sets one; do not copy it).
  - Do not substitute the real-number shadow of 1.4 (inequalities between reals) for a headline: it
    is a Check, not the acceptance test.
- **C9, relations stay comparisons or citations.** Below the items concerned, one sentence each:
  - *Cards at a real s (1.2).* QuadraticDistanceLattices 4.9(a), as filed there, defines the pulse
    and the kick for a sign s; the collection's own file for it (RC/Torque/Sticky/Rank: Card.pulse,
    Card.revert, Card.kick) takes s real. This part states the real-s pulse and kick in 1.2's
    "Cards" paragraph, as filed, with a sentence that at a sign s they are 4.9(a)'s and that the
    definitions belong in QuadraticDistanceLattices 4.9(a) (see Suppliers). The ranking is cited, not
    restated.
  - *2.7(a)* is InterpolationByReferenceFlagsPartIII 3.5 at radius std r, after the modular law: write
    cl_r(X, Z) = clamp_(std r)(X, Z) and cite 3.5(b)(1), (2); only the last sentence of 2.7(a) is proved
    here.
  - *2.7(b)* is the case of flags on a grain of G1 (2.7(h)); RestrictionToSynchronizedIntervals §3.9(c)
    gives a global minimiser for penalty-like families, which a legal objective need not be.
  - *2.7, Relation to known theory.* Compare NonstandardExtensionsAndTransfer §4.9(b) (countable
    comprehension) and §3.5(d) (extrema of internal functions on hyperfinite sets); the counterparts in
    this universe are HyperfiniteLengthCategories 4.13(a), (b) and HyperfiniteLengthCategoriesPartII
    3.8(e). Comparison only.
  - *1.1* is ClippedMotionOfFlagsPartII 2.7(a) read as a condition: for u ≥ 0 its left side bounds
    nd(X + scale(W, std u), Y)² from above; 1.1(d) uses the joint calculus of
    HyperfiniteLengthCategoriesPartVI 1.2(b). Do not restate the arena geometry.
  - *2.9(b)*: the telescoping identity is Mathlib `Finset.sum_range_sub` (or the splittings
    `Fin.sum_univ_succ`, `Fin.sum_univ_castSucc`, as filed); the storage index is split off by
    `Fintype.sum_option`.
  - The relation section compares, line by line, with no constant of one side identified with one of
    the other, as filed.
- **C10, Checks the design adds** (each worked in the report):
  - *The scalar identity of 1.1(d).* (cω)² + c·(2·(ωξ − ω·(ξ + cω)) + c·ω²) = c²ω² − 2c²ω² + c²ω² = 0.
  - *The constants of 1.4.* Ξ = 8·K·C·δ·premium + 12800·m·K·C·δ²·Λ + (41/2)·m·K²·δ²·Λ, termwise at
    most K′(m, K)·(1 + C)·(δ·premium + δ²·Λ); with exact rationals at C = 1, N = 2, δ = 1/10,
    premium = 1, m = 1, K = 2, tail = 1/4: Λ = 5/2, Θ = 1/2, Γ = 802, Ξ = 8/5 + 640 + 41/20 =
    12873/20, K′ = 25698 and K′·(1 + C)·(δ + δ²·Λ) = 25698·2·(1/8) = 12849/2 ≥ Ξ; so N·Ξ = 12873/10
    is at most K′·loss for every loss allowed by CalibrationOfShiftedHeight 3.11(c).
  - *The bounds of 2.5(d) at the extremes.* η = 1/10 and air(l) = ±1 give |2 + η·air(l)| ≤ 21/10 and
    |1 ∓ η| ≤ 11/10, both ≤ 4.
  - *The allowances of 2.8(f).* ρ(x) + δ·h + 4·δ·h = ρ(x + h) and ψ(x) + 2·δ·h·Γ = ψ(x + h), the
    first two terms being the jitter and the gate scaled by δ·h.
  - *2.6(b)(3) is sharp.* At t = 0, h = C and a sign s, |δ·s·(t + 2h)| = 2·δ·C.
  - *The quantifiers of (R3).* The precision e > 0 is chosen after ℛ and W; the relation is arbitrary
    (a family of sets of flags indexed by time), and the collection's `Run` has this order.
  - *G3 uses its hypothesis once.* The route of 2.9(e) applies the hypothesis only to the data of the
    statement, where C has full stock and K is the given one.

## Final targets

**Filed targets** (C1 ids; statuses C6; class arguments as filed: C with full stock and w graded,
each only where stated; for the lane, the index data, nonemptiness and testability of
ClippedMotionOfFlagsPartII 2.10). Each restates the declarations C7 lists for its file.

| Id | Content | Status |
| --- | --- | --- |
| 1.1 | Al(X, Y; u, W): nd(X, Y)² + ι(u)·(2·(npair(W, X) − npair(W, Y)) + ι(u)·npair(W, W)) ≤ₐ 0; (a) replacement of W; (b) u ≥ 0 gives nd(X + scale(W, std u), Y) ⊴ 0; (c) marked pairs over wide V; (d) parcels with f + ι(u)•h = g | definition; T1 |
| 1.2 | (a) nd ⊴ under adding a flag and composition; J_j(s), E_j(s, t, h), upd_j(W; s, t, h); setting and sorted as marked pairs; the pulse and kick of a card at real s; (b) jitter and constant pair give the pulse; (c) the opposite constant pair; (d) alignment with sorted(j, D); (e) the gate step; (f) accuracy of the update | definitions; T1 |
| 1.3 | φ(k), Θ = K·δ·(1 + C + N·tail), mid_r(W; t, h), Op_r(S), En_r(S); runs (R1)–(R3); (a) bounds of Θ | definitions; T1 for (a) |
| 1.4 | ρ, Γ, ψ, Ξ, K′(m, K); (a) ρ monotone, ρ(C) ≤ 8(1 + C)δ; (b) Γ > 0, ψ monotone, K′ ≥ 1; (c) N·Ξ ≤ K′(m, K)·loss | definitions; T1 |
| 2.5 | Ref_r(c), Cs_k; (a) the line along y; (b) Lipschitz bound along live families; (c) Ref_r(c) is a sorted setting with small pairing; (d) distances to the reference pair ⊴ 4Θ; (e) gates see Ref_r(y), Ref_r(x) alike; (f) Cs_0, Cs_N, steps of Cs; (g) the switch at an actual flag | definitions; T1 |
| 2.6 | Pr_r; centred probes of a round; (a) identities; (b)(1)–(6) interleaving with 0; (c) a gate is one; (d) Pr_r and J_(r+1)(s) are ones, and the constant pairs cost nothing | definitions; T1 |
| 2.7 | (a) the clamp cl_r; (b) a lower bound of a sequence on a grain; (c) on a clamped mesh; (d) a fine radius d; (e) d-interleaved flags; (f) obj attained up to infinitesimals; (g) the selection theorem | T1 |
| 2.8 | Org, Trg, pr, reached at time x; (a) start bounds; (b) cost of a centred probe; (c) start; (d) midpoints; (e) the constant pairs; (f) one update; (g) the end of a round; (h) the round's cost; (i) settlement of a round | definitions; T1 |
| 2.9 | (a) chains of interleaving; (b) telescoping; (c) ⊴ 0 gives ≺ 1; (d) the conclusion from a run; (e) the reduction | T1 |

**Headlines, stated precisely.**

- **2.9(d), the conclusion from a run.** Let C have full stock and w be graded. If (p, a, m, K, z) is
  admissible with prices (ClippedMotionOfFlagsPartII 1.6) and S is a run for (p, K) (1.3), then
  Concl(p, a, m, K′(m, K)) (ClippedMotionOfFlagsPartII 1.2), with K′(m, K) = 8K + 12800·m·K +
  (41/2)·m·K². OAI26lib Ballet/Chain, Laws.perform.
- **2.9(e), the reduction.** Suppose that for every scale G, every length category C at G (with or
  without full stock), every object V of C, every recipe d, strip q and ε ∈ ℝˢ, all motion data p for
  (d, q, ε) on V, every z ∈ R_G and every real K with (p, z, K) admissible, there is a run for (p, K).
  Then the motion theorem (ClippedMotionOfFlagsPartII 1.6) holds, with K′ = K′(m, K) for the given
  m > 0 and K ≥ 1. The hypothesis names no roof, weak curve, bundle or m. OAI26lib Ballet/Chain,
  of_run.
- **2.8(i), settlement of a round.** With the standing data of 2.8 (C with full stock, w graded,
  (p, a, m, K, z) admissible with prices, S a run for (p, K), r a round, F₀, U₀ fitting h with
  nd(F₀, Id_r) ⊴ 0 and nd(U₀, M_0·S_r) ⊴ 0): there are flags F, U on V, ρ(C)-interleaved with F₀ and
  U₀ respectively, with nd(F, Tg_r) ⊴ 0, nd(U, M_0·S_(r+1)) ⊴ 0 and
  (cost_m(F; Cb_r) − cost_m(F₀; Cb_r)) + (cost_m(U; Cs_(r+1)) − cost_m(U₀; Cs_r)) ⊴ Ξ. OAI26lib
  Ballet/Session, settle.
- **2.7(g), selection.** Let C have full stock and w be graded, X, U and a target flag P° on V (the
  filed P, renamed per C4), a a bundle, m, e reals, ε ∈ ℝˢ, base ∈ R_G, r ≥ 0. If for every real
  c > 0 some Y r-interleaved with X has nd(Y, P°) ⊴ c and cost_m(Y; U) − base ⊴ e, then some Y
  r-interleaved with X has nd(Y, P°) ≺ 1 and cost_m(Y; U) − base ⊴ e. OAI26lib Ballet/Threshold,
  close.
- **1.2(f), accuracy of the update.** With (p, z, K) admissible, c a live family, W a gate at j, h ≥ 0,
  u ≥ 0 and the pulse of the card A by (s, t, h) sorted by D with margin h:
  nd(upd_j(W; s, t, h)(setting(j, k, c, A, u)), setting(j, k, c, A₄, u + 2h/N)) ⊴ 0, A₄ the kick of A
  by (s, t, h, D). OAI26lib Ballet/Kick, kick_hit.

**New general targets** (each a final target beside the filed one, which stays as filed).

- **G1 (2.7(h), the countable lower bound).** (1) Let T be a nonempty internal type and F : T → R_G
  legal. Then every sequence (t_n)_(n∈ℕ) in T has some t ∈ T with F(t) ≤ F(t_n) for every n.
  (2) Let α be stocked over the one-point index type (HyperfiniteLengthCategoriesPartV 3.13(a)), with a
  token rack (T, get), and f : α → R_G with t ↦ f(get t) legal. Then every sequence in α has a member
  z with f(z) ≤ f(y_n) for every n. The filed 2.7(b) is (2) for the flags on a grain s of V, stocked
  when C has full stock (RestrictionToSynchronizedIntervals §3.9(c)), and f legal on the flags of V.
  Route (T1): the filed route of 2.7(b): extend (t_n) to an internal g : ℕˢ → T and use
  std n < horizonN (HyperfiniteLengthCategories 4.13(a), (b)); the map i ↦ F(g(v(i))) on the testable
  [horizonN] is legal and attains its minimum (HyperfiniteLengthCategoriesPartII 3.8(e)); for (2) lift
  y_n along the surjection get. Owned nowhere: HyperfiniteLengthCategoriesPartV 3.13(c) needs a
  reward- or penalty-like payoff over a testable index, and HyperfiniteLengthCategories 4.13(e) is
  saturation for predicates. It belongs with HyperfiniteLengthCategoriesPartV 3.13; the README says so
  in one sentence.
- **G2 (2.7(i), selection for objectives continuous at a fine radius).** Let C have full stock, X a
  flag on V, r ≥ 0 real, f a legal map from the flags on V to R_G, and d ∈ ℝˢ with d > 0, d and d⁻¹
  moderate at G, such that f(W) =ₐ f(Y) whenever Y is r-interleaved with X and W is d-interleaved
  with Y. Then (1) for every sequence (Y_n) of flags on V some Z r-interleaved with X has
  f(Z) ≤ₐ f(Y_n) for every n with Y_n, X r-interleaved; (2) if moreover f ≥ 0 on the flags
  r-interleaved with X, and for every real c > 0 some Y r-interleaved with X has f(Y) ⊴ c, then some Z
  r-interleaved with X has f(Z) ≺ 1. The filed 2.7(f) is (1) at f = obj with d from 2.7(d), the
  continuity being 2.7(e)(1)–(3); 2.7(g) is (2) at f = obj (obj ≥ nd ≥ 0). Route (T1): 2.7(c) and the
  hypothesis give (1); (2) is the filed route of 2.7(g) (choose Y_n at c = 1/(n + 1), apply (1), and
  for real c > 0 take 1/(n + 1) < c/2, Mathlib `exists_nat_one_div_lt`).
- **G3 (2.9(f), the reduction at one K over categories with full stock).** Let K ≥ 1. Suppose that for
  every scale G, every length category C at G with full stock, every object V of C, every recipe d,
  strip q and ε ∈ ℝˢ, all motion data p for (d, q, ε) on V and every z ∈ R_G with (p, z, K)
  admissible, there is a run for (p, K). Then for every m > 0 the clause of the motion theorem at
  (m, K) holds with K′ = K′(m, K): for all data of ClippedMotionOfFlagsPartII 1.6 with Amb, Pack,
  Metric and Price(p, a, K), Concl(p, a, m, K′(m, K)). The filed 2.9(e) follows, its hypothesis giving
  this one at every K ≥ 1. Route (T1): that of 2.9(e) (C10).
- **G4 (1.1(e), alignment on marked pairs over any object).** 1.1(c) holds for every object V, not only
  wide ones: by ClippedMotionOfFlagsPartII 2.8(g) (its G2), with θ_V = u_V/u_(V×V) ∈ [1/2, 1], the left
  side of Al at the marked pairs is θ_V times the sum of the two left sides, and θ_V·(a + b) ≤ₐ 0 when
  a, b ≤ₐ 0. Route (T1): that of 1.1(c) with θ_V in place of 1/2. The filed 1.1(c) is the case of wide V.

**Considered and rejected** (report, "Generality"):
- *A run defined through the reach relation of 2.8.* (R3) quantifies over every relation ℛ, so a run
  involves no bundle, no m and no prices; the later part constructs runs without them. Fixing ℛ to
  "reached at time x" would tie runs to a cost and is a different notion.
- *The point form of 1.1(d) for any arena.* It is the joint calculus of HyperfiniteLengthCategoriesPartVI
  1.2(b) at three points; a point form would restate that roadmap (C9).
- *2.9(a), (b) at internal radii and over internal index sets.* (a) at k ∈ ℝˢ is
  InterpolationByReferenceFlags 2.6(2) iterated; internal telescoping is
  HyperfiniteLengthCategoriesPartII 4.13. The filed standard-n forms are what 2.9(d) uses.
- *The pulse and kick at real s as an addition to QuadraticDistanceLattices.* QDL is a board design
  that is not written (DESIGN #47316, blocked) and has no pull request, so no addition can be delivered
  to it; the definitions stay in 1.2 with the "belongs in" sentence (C9).

## Suppliers

All must be earlier in the merge order (Risks R1). Ids per C2.

- **ClippedMotionOfFlags** (base; brief on the board's main): the bounds of ramp_q (3.8(d)); products
  of flags with left and right (5.11, 5.11(b)); fitting of products (5.12(a)); flags at finite
  interleaving (5.13(a)(3), (4)).
- **ClippedMotionOfFlagsPartII** (brief submitted, board issue #47379): motion data and everything of
  its 1.1 (phased families, P, y, x, M_n, registers, h_ε, cost_m, rad, Id_r, Cb_r, Ca_r, Tg_j); Concl
  (1.2); Metric with (line), (Lipschitz), (switch) (1.4); step, pose, setting, sorted, Set(j, k, D),
  gates (1.5); Amb, wide, the motion theorem and the admissible forms (1.6); interleaving at a real
  radius (2.7); marked pairs (2.8, and its G2 2.8(g) for G4); the height term, costs and centred probes
  (2.9); averages and parcels (2.10); mix, timing, swivel, line, live families (2.11).
- **HyperfiniteLengthCategories** (accepted design, in ORDER): internal types, transfer, internal maps
  and values, testable types and legality (2.4(c), 2.5, 3.6–3.8, 4.9–4.11); extension of sequences and
  the horizon (4.13(a), (b)).
- **HyperfiniteLengthCategoriesPartII** (accepted design, in ORDER): ≼, ≺, ≤ₐ, =ₐ (1.1); scales, v(G),
  moderate (1.2); R_G, res, val (2.6); legal residue operations (2.7); extrema of legal maps (3.8(e)).
- **HyperfiniteLengthCategoriesPartIII** (accepted design, in ORDER): legality of objects (3.9(a)).
- **HyperfiniteLengthCategoriesPartIV** (accepted design, in ORDER): grains (1.1(c)); flags, boxes,
  const_a, 0 (1.2); ⊓, ⊔ and the modular law (1.3(a)); +, shift, scale, seg, moves (1.4, 1.4(e)); cone
  identities (3.11(a)); fitting (4.12(a)).
- **HyperfiniteLengthCategoriesPartV** (accepted design, in ORDER): token racks and stocked families
  (3.13(a)).
- **HyperfiniteLengthCategoriesPartVI** (accepted design, in ORDER): the joint law and calculus (1.1,
  1.2(b)); unit points with nd and npair (3.10).
- **RestrictionToSynchronizedIntervals** (open pull request #9486): full stock (§3.7(a)); the flags on a
  grain form a minted, hence stocked, family (§3.9(c)).
- **RestrictionSpacesOfStations** (open pull request #9131): roofs, giving ⊥ < G (§1.7(a)).
- **InternalWeakCurves** (brief): weak curves, bundles and product bundles (1.3, 1.3(1)); speeds (2.6,
  2.6(a)); grading (3.13).
- **InterpolationByReferenceFlags** (brief): dg_a and its Lipschitz bound (1.2, 1.2(c)(1)); k-interleaving
  and its laws (2.6(1), (3)–(6)).
- **InterpolationByReferenceFlagsPartIII** (brief): the clamp (3.5, 3.5(b)(1), (2)).
- **ExtractionOfGaussianFlags** (open pull request #9330): step flags, rounding by a pick, meshes
  (§3.10(b)–(d)).
- **CalibrationOfShiftedHeight** (brief): quotients by 0 (Conventions); ⊴ (1.1, 1.1(a)–(c)); recipes and
  strips with tail (3.7); δ_q and ramp_q (3.10, 3.10(a)); premium and loss (3.11, 3.11(a), (c)).
- **CalibrationOfShiftedHeightPartII** (brief): the height and its legality (2.7).
- **QuadraticDistanceLattices** (brief; design not written): cards, directions, sorting with a margin,
  the ranking (4.9(a)).
- **ValuationsOfOrderedFields** (open pull request #8690): the standard part (§1.2(b)).
- **Mathlib** (names checked in the pinned source): `sup_inf_assoc_of_le` (Order/ModularLattice.lean),
  `exists_nat_one_div_lt` (Algebra/Order/Archimedean/Basic.lean), `Fin.sum_univ_succ`,
  `Fin.sum_univ_castSucc` (Algebra/BigOperators/Fin.lean), `Fintype.sum_option`
  (Data/Fintype/BigOperators.lean), `Finset.sum_range_sub` (Algebra/BigOperators/Group/Finset/Basic.lean),
  `ArchimedeanClass.stdPart` behind ValuationsOfOrderedFields §1.2(b).

No addition is asked of any supplier: the filing asks for none, and every cited statement stands where
it says, with the content used (report, "Supplier checks"). Two notes for supplier designs:
- *QuadraticDistanceLattices.* Its 4.9(a) defines the pulse and the kick for a sign s, while its own
  source file (RC/Torque/Sticky/Rank) defines them for every real s. If its design writes 4.9(a) at real
  s, this part's "Cards" paragraph in 1.2 becomes a citation. Its brief lists only ClippedMotionOfFlags
  as a consumer; this part and Part II cite 4.9(a).
- *Consumer lists.* The briefs of InterpolationByReferenceFlags and its Part III, InternalWeakCurves,
  CalibrationOfShiftedHeightPartII and QuadraticDistanceLattices do not list this part as a consumer;
  CalibrationOfShiftedHeight's does (Notation, 1.1, 1.1(a), 3.7, 3.10, 3.10(a), 3.11, 3.11(a), 3.11(c)).

## Consumers

On the board, by filed § of this part, with ids per C1:
- **ClippedMotionOfFlagsPartIV** (#47705): 2.5(a) (the real A with st nd(y⟨u⟩, y⟨v⟩) = A·δ·|st u − st v|),
  in its Notation and its §§7(d), 7(f), 8(b) (with the Needs lines of §§7, 8); the relation section
  in prose (its §11).
- **The later part that builds the run** (not filed; the collection's Ballet/Finale: tick, drive,
  performance): 1.2(f) and 1.3 (its clipped steps and the run it constructs), 2.9(e) or G3 (the
  application).
- In prose only, as the filing's end goals: ZerosOfEllipticLFunctions and RankAndOrderOfVanishing.
- GaugeChangeByExchange (#47419) cites Part I only and is not a consumer of this part.

## Sources

| Key | Work | Where read | Licence class | Use |
| --- | --- | --- | --- | --- |
| OAI26BSD | OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*, OpenAI Math Release preprint, December 19, 2026 edition (the filing's M1) | the authors' repository openai/math at commit 25d68c0, folder preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026, paper.pdf | author-page (Apache-2.0) | Relation to the manuscript only; locators in C7 |
| OAI26lib | OpenAI, formal library of the same repository, lean/OAI/NumberTheory | the same repository and commit; the nine files of RankCircuits/Torque/Ballet listed in C7, with Sticky/Rank, Assembly/Price and Ballet/Finale | author-page (Apache-2.0) | Source locators of 1.1–2.9 |

Both are recorded in `packages/ClippedMotionOfFlagsPartIII/sources.toml` under the family's keys (as in
ClippedMotionOfFlags and its Part II, CalibrationOfShiftedHeight and QuadraticDistanceLattices). Both
are machine-written and unrefereed. No text is missing and nothing is requested. The roadmaps cited are
read on the board, at their pull-request heads, or in the board's history (the accepted
HyperfiniteLengthCategories designs).

## Risks

- **R1, board-only suppliers and placement.**
  - The base, Part II and seven further suppliers are briefs whose designs are not written:
    ClippedMotionOfFlags, ClippedMotionOfFlagsPartII, InternalWeakCurves, InterpolationByReferenceFlags
    and its Part III, CalibrationOfShiftedHeight and its Part II, and QuadraticDistanceLattices (whose
    design job #47316 is blocked). None of them is in the merge order.
  - This part must come after all of them, after HyperfiniteLengthCategories I–VI, and after
    RestrictionToSynchronizedIntervals, RestrictionSpacesOfStations, ExtractionOfGaussianFlags and
    ValuationsOfOrderedFields. It must come before ClippedMotionOfFlagsPartIV and the later part.
  - No supplier cites this part, so there is no cycle. Their ids (C2) are recommendations until their
    designs are written.
- **R2, the motion theorem stays open.** 2.9(e) and G3 prove the motion theorem from the existence of
  runs, which is their hypothesis. The construction of runs is an unfiled later part (the collection's
  Ballet/Finale with QuadraticDistanceLattices 4.9–4.10). Until it is filed and designed, no consumer
  may cite the motion theorem as proved; 2.9(d), the conclusion from a given run, is unconditional.
- **R3, the acceptance test is empty.** No headline is statable at the pins (C8).
- **R4, homonyms.** P, ρ, r, h, d, C, S, A, U, e, k, t, E, J, Pr/pr, kick, tick, fit, mesh, run, probe
  (C4). 2.7 and 2.8 use most of them together; an unresolved clash there makes the routes unreadable.
- **R5, the sources.** Both texts are machine-written and unrefereed. The filed "l.N" manuscript
  locators come from another text extraction and are offset by about 714 to 810 lines from the PDF's
  text; the README cites printed numbers and pages only (C7).
- **R6, statuses inherited from T2 sections.** 2.6 and 2.8 rest, through ClippedMotionOfFlagsPartII 2.7,
  on InterpolationByReferenceFlags 2.6(7), which is T2 where it stands (C6). G4 rests on Part II's G2,
  which its design may still reshape.
