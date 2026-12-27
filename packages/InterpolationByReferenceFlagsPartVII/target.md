Verdict: part-ii
Name: InterpolationByReferenceFlagsPartVII
Base: InterpolationByReferenceFlags
Owner: none

# Interpolation by reference flags, Part VII: the interpolation problem (boards, validity, local stability, routes and awards) with the statement of the interpolation theorem, and the opening of its proof (precision comparisons, the tableau and its sweep, poses and targets, grid references, edges as pairings, studies)

Filed as board issue #46490. The filed text (`packages/InterpolationByReferenceFlagsPartVII/filed.md`,
identical word for word with the issue body) is the specification, and the design reads all of it.
This brief records the verdict and binds the design to the corrections and conventions C1–C10 and to
the general targets G1–G3 below. The report (`reports/TARGET-InterpolationByReferenceFlagsPartVII.md`)
records the searches and the checks. Every filed Source line lands on the declaration it names. Every
route I re-derived holds. No filed statement is false as written.

| Part | Roadmap | State on the board |
| --- | --- | --- |
| I | InterpolationByReferenceFlags | target #46008 triaged `design`; DESIGN #47862 blocked |
| II | InterpolationByReferenceFlagsPartII | target #46158 triaged `part-ii`; DESIGN #47900 blocked |
| III | InterpolationByReferenceFlagsPartIII | target #46240 triaged `part-ii`; DESIGN #47929 blocked |
| IV | InterpolationByReferenceFlagsPartIV | target #46374 triaged `part-ii`; DESIGN #47969 available |
| V | InterpolationByReferenceFlagsPartV | target #46375, submitted (triage in review) |
| VI | InterpolationByReferenceFlagsPartVI | target #46420, claimed (triage in progress); supplier |
| VII | this roadmap | target #46490 |
| VIII | InterpolationByReferenceFlagsPartVIII | target #46622, available; the only consumer (proves 1.5) |

**Why `part-ii`.** The filing is the seventh of eight parts of one roadmap. The briefs of Parts I–IV
fix the eight-part family (Part I's C3), and every later part takes Part I as its Base. This part
does two things.
- It states the family's second headline: the interpolation problem and the interpolation statement
  (filed §§1–5). Reference flags of moderate energy are chosen before the tests, the routes, the
  stability slack and the ideal displacements, and they bound every test.
- It builds, from Parts I–VI, the objects on which the proof runs (filed §§6–12): a precision
  calculus, the tableau of a valid configuration, its sweep on two anchor indices, poses and
  targets, exact minimisers on a grid, edges read as families of pairings, and studies.

Part VIII proves the statement. It reads every item here by its filed id, and this part reads
nothing of Part VIII. So the part continues the family in its own direction and supplies forward
only.

**No merge, not a duplicate** (report, §§2–3).
- *Same family.* Part VIII (#46622) states that it holds the proof of the statement of this part's
  §5 and takes "everything of its §§1–12" as owned here. It restates none of them: its §§1–10 are
  estimates for a study, for arbitrary tests, for one slot and for rewards, and its headline is
  §10. Parts I–VI are suppliers. The Part IV brief lists this part only as a consumer.
- *Other open targets and designs.* I read the issue text of every open target. Only Part VIII cites
  this part. None restates a file of the collection's folders SQ/Eng or SQ/Endgame. The one other
  "Endgame" hit, SwitchActivationAndDetectionPartV, is ShaAV/SF/Activation/Endgame.lean, another
  object.
- *Neighbouring owners.* Each of these owns an object that a route here uses, and none of them plans
  the objects of this part:
  - RestrictionToSynchronizedIntervals 2.6 (box stock and the proximal point on arena objects): a
    proximal point of a loss. This part's 1.2(b) is a hypothesis on flags on space against
    prox_λ, not that construction.
  - RestrictionToSynchronizedIntervals 3.9(c) and 1.1(c): exact minima on the flags of a grain, and
    two-way functionals. 3.10(b) applies them.
  - InterpolationByReferenceFlagsPartIII 4.6: ladders and pen_l. 3.10 uses them in the objective.
- *No roadmap, pull request, package or library* has boards of slots with activation
  probabilities, the anchor allowance, approximate proximal minimisers of prox_λ, ideal
  displacements, local stability in this form, edges with the polar term, routes, awards, an
  interpolation statement of this kind, tableaux, poses, grid references with a ladder penalty, or
  studies. The phrase hits are unrelated: "interpolation theorem" (p-adic, Riesz bases, Hilbert
  interpolation), "tableau" (Young tableaux), "local stability" (fluids, domain decomposition) and
  "reference flag" (AutomorphicBundles, a parabolic fibre).

## Corrections and conventions (binding)

- **C1. Section ids.** The family convention is "item L.k = filed §k, clause letters and numbers
  kept" (Part I's brief C1; Parts II–IV, C1). Three layers, named by their mathematics:
  - Layer 1, the interpolation problem:
    - 1.1 (filed §1, boards, weights and the conditions on slots);
    - 1.2 (§2, objectives, approximate proximal minimisers, the anchor allowance, validity);
    - 1.3 (§3, ideal displacements and local stability);
    - 1.4 (§4, edges, routes and their reward);
    - 1.5 (§5, awards and the interpolation statement).
  - Layer 2, the tableau and its sweep:
    - 2.6 (§6, comparisons up to a precision);
    - 2.7 (§7, the tableau and the rounded radii);
    - 2.8 (§8, the sweep of a tableau).
  - Layer 3, the objects of the proof:
    - 3.9 (§9, poses and targets);
    - 3.10 (§10, references: exact minimisers on a grid);
    - 3.11 (§11, edges as families of pairings);
    - 3.12 (§12, studies).
  - So filed §2(d)(3) is 1.2(d)(3), §7(5) is 2.7(5), §8(b) is 2.8(b), §10(b) is 3.10(b) and §12(d)
    is 3.12(d). Part VIII cites these ids (Consumers); renumbering would break them. The design
    labels the two parts of filed §5 as 1.5(a) (awards) and 1.5(b) (the interpolation statement).
  - New ids collide with none:
    - 0.13 (G2) and 0.14 (G3) in a Layer 0. If a check refuses a Layer 0, 0.13 becomes 2.6(e) and
      0.14 becomes 3.10(e).
    - 1.5(c) (G1, the statement at one setup).
    - The Summary carries the filed → id table.
  - The order is forced:
    - 1.2 uses 1.1;
    - 1.3 uses 1.1 and 1.2;
    - 1.4 uses 1.1;
    - 1.5 uses 1.1–1.4;
    - 2.6 uses 0.13;
    - 2.7 uses 1.1, 1.2 and 2.6;
    - 2.8 uses 2.6 and 2.7;
    - 3.9 uses 1.2(d), 2.7 and 2.8;
    - 3.10 uses 2.7(5), 3.9 and 0.14;
    - 3.11 uses 1.3, 1.4, 2.7(5) and 2.8;
    - 3.12 uses 1.3, 2.8 and 3.9.
- **C2. Supplier ids.** Write `Supplier L.k(x)` where the filing has `Supplier §k(x)`. Every id
  below was read at its owner (report, §4).

  | Filed | Id to write | Content used |
  | --- | --- | --- |
  | HLC I §§4(c), 5(d), (e), 6(a)–(c), 7(a)–(c), 8(b) | HyperfiniteLengthCategories 2.4(c), 2.5(d), (e), 3.6(a)–(c), 3.7(a)–(c), 3.8(b) | internal types; transfer; internal maps and finiteness; hyper arithmetic with ⌈·⌉; testable types |
  | HLC II §§1(a), (b), 2(b)–(d), 6(a), (b), 7(a)–(d), 8(e), (f), 12(a), (b) | HyperfiniteLengthCategoriesPartII 1.1(a), (b), 1.2(b)–(d), 2.6(a), (b), 2.7(a)–(d), 3.8(e), (f), 4.12(a), (b) | ≼, ≺, ≤ₐ, =ₐ and their laws; scales, v, moderate, tiny; R_G, val, res; legal maps, small types; legal extrema; residue sums |
  | HLC IV §§1, 2, 3(a), 4(d), 11(a), 12(a) | HyperfiniteLengthCategoriesPartIV 1.1, 1.2, 1.3(a), 1.4(d), 3.11(a), 4.12(a) | grains; flags, cuts, "lies on", boxes; ⊓, ⊔, cut maps; shift and its laws; fitting a scale |
  | HLC V §§5(c), 8(b), 11(a), (e), 12(a), 13(b), (c), 14(c), 16(a), (c) | HyperfiniteLengthCategoriesPartV 2.5(c), 2.8(b), 3.11(a), (e), 3.12(a), 3.13(b), (c), 3.14(c), 4.16(a), (c) | reward and penalty families, two-way families; petit and rich families; stock; extrema of reward-like and penalty-like payoffs; rich flags and lifts |
  | HLC VI §§1, 2, 5–7, 6(b), 9(a), 10 | HyperfiniteLengthCategoriesPartVI 1.1, 1.2, 2.5–2.7, 2.6(b), 3.9(a), 3.10 | arenas and points; d, d₁; the four-point estimate; projection of rich flags; unit points, nd, nd₁, ntr |
  | RSI I §§1(c), 7(a), (b), 9(c), 12(b), (c) | RestrictionToSynchronizedIntervals 1.1(c), 3.7(a), (b), 3.9(c), 4.12(b), (c) | two-way functionals of rich points; full stock and repair; minima on the flags of a grain; solvency and stations |
  | RSS I §§5(b), 6(a), (b) | RestrictionSpacesOfStations 1.5(b), 1.6(a), (b) | log p ≤ num(p); slots, a_s, b_s, t_s, ℓ_s, μ_s, ν_s, ≤, apart, good |
  | RSS II §§1(a), 4(b), 7 | RestrictionSpacesOfStationsPartII 1.1(a), 1.4(b), 2.7 | live slots; X(s); Lens(s, t, p) and Pairing(s, t, p, n) |
  | HPS I §1(c) | HorizontalLengthAndPrimeStencils 1.1(c) | radial sub-slots, sides, the stencil error E |
  | HPS II §1(a) | HorizontalLengthAndPrimeStencilsPartII 1.1 (letter scheme of its brief) | lens crossings |
  | IWC I §6(b), (c) | InternalWeakCurves 2.6(b), (c) | the clipped degree, its values at ⊥ and ⊤, the reward property |
  | SCQ II §§1(a), (d), (e), (f), 2(b), (f), 3, 4(a)–(d) | SpecializationToCommonQuotientsPartII 1.1, 1.4, 1.5, 1.6, 2.2, 2.6, 3.1, 4.1–4.4 (letter scheme: §N(x) = N.m) | fixtures and setups; coat; tax′; finite index types; roof(k) and its paying primes; body(s, x); Passage; space, fixed, paid, depicts; Soundness; clean; Tight |
  | SCQ III §4(b); SCQ IV §6(b) | SpecializationToCommonQuotientsPartIII 4.2; SpecializationToCommonQuotientsPartIV 6.2 | named only: where Soundness and Tight are proved (C4, C9) |
  | Part I §§2 (opening, (a)), 6(1)–(5), 8(a), (c), (d), 9(a), (b), 11(a)–(c), 12(c)(4), (5), 14(a)(1)–(3), 15(c), 16(a)(1)–(3) | InterpolationByReferenceFlags 1.2, 1.2(a), 2.6(1)–(5), 2.8(a), (c), (d), 3.9(a), (b), 3.11(a)–(c), 3.12(c)(4), (5), 3.14(a)(1)–(3), 4.15(c), 4.16(a)(1)–(3) | dg; c-interleaving; weave; laws of nd, nd₁, ntr; height, energy, hEnergy, fixed, paid, clean, portraits; portrait distances; units, pitch, grid; pool crossings; pools and their cut maps |
  | Part II §6(a), (b) | InterpolationByReferenceFlagsPartII 3.6(a), (b) | groups, sides, draws |
  | Part III §§1(a)(1), 1(b), 1(c)(3), 4, 5(b)(4), 6, 6(d)(1), (2) | InterpolationByReferenceFlagsPartIII 1.1(a)(1), 1.1(b), 1.1(c)(3), 3.4, 3.5(b)(4), 4.6, 4.6(d)(1), (2) | multiples of a step and uniform grains; the Huber penalty of two flags; nd of interleaved flags; ladders, top(l), pen_l |
  | Part IV §§1, 1(b), 3(b), 5, 6(b)(2), 6(c), 6(d), 11, 11(a), 13 | InterpolationByReferenceFlagsPartIV 1.1, 1.1(b), 2.3(b), 2.5, 2.6(b)(2), 2.6(c), 2.6(d), 4.11, 4.11(a), 4.13 | sweeps and their conditions, grains S, F_i, residues, C_q; sheets; outputs and payment; clean flag, answers, portraits; replies; "selected" |
  | Part V §§1, 2, 4(b), 5, 6, 7, 8, 10 | InterpolationByReferenceFlagsPartV 1.1, 1.2, 2.4(b), 3.5, 3.6, 4.7, 4.8, 5.10 | lit primes; dp; payment of replies; links; polarization prices, templates; cargo; families of pairings; systems of pairings |
  | Part VI §§1, 3(d), 4, 5(b), 6(a), (c), 7(a)–(d), 8 | InterpolationByReferenceFlagsPartVI L.1, L.3(d), L.4, L.5(b), L.6(a), (c), L.7(a)–(d), L.8: minor id = filed §, L the layer its brief fixes | whole, tall; rate(i, j); ridges; act, stip; outputs for families of targets; rounding and energy bounds; deep links, affordable flags |

  - *Part VI's layers.* Part VI is being triaged in parallel and has no brief yet. Its minor ids are
    its filed numbers (family convention). The design writes the layer its brief fixes and
    re-checks the clause letters then. Part VI §§10, 11(d) (the joint optimum) are named in the
    Summary only; no item here uses them.
  - *Citation form at the time of triage.*
    - Five suppliers have open pull requests and are cited signed:
      - RestrictionToSynchronizedIntervals (#9486);
      - RestrictionSpacesOfStations (#9131);
      - RestrictionSpacesOfStationsPartII (#9230);
      - RankAndOrderOfVanishing (#7620, C3);
      - ValuationsOfOrderedFields (#8690, for G2).
    - The others are board-only: the HLC parts, HPS I and II, InternalWeakCurves, the SCQ parts and
      Parts I–VI. They take the bare form `Name 1.2; Name 3.9` on the *Needs:* lines and in the
      Dependencies paragraphs together.
    - Re-check at design time against the open pull requests, and sign a name as soon as it has
      one.
- **C3. The estimate P is RankAndOrderOfVanishing 4.1, P(1/2), not "§5".** As in the briefs of
  Parts I–IV and of SCQ II: at the head of #7620, RankAndOrderOfVanishing 4.1 defines P(σ), and the
  fixture's field is P(1/2); its §5 is another statement (the rank bound and the joint statements).
  The Conventions say once that every setup carries P(1/2) (SpecializationToCommonQuotientsPartII
  1.1). No statement of this part names it, and none of the fourteen library files restated or
  used here (C5) names it.
- **C4. Statuses.** Keep the filed statuses and write their meanings once in the Conventions.
  - 1.1–1.4 are definitions. 1.5 is definitions and a statement: the interpolation statement is a
    proposition (in the Lean a class with one field and no class premise). This part neither
    proves it nor assumes it; Part VIII proves it, given Soundness and Tight. The README presents 1.5(b)
    as a definition of a proposition, never as a theorem, and no `sorry`'d theorem asserts it.
  - 2.6 and 2.7: T1. 2.8, 3.11: T2, the side conditions being the Lean's. 3.9: T2, (b) given
    Soundness. 3.10: T2, (d) given Soundness. 3.12: definitions and T2, given Soundness and Tight
    throughout (the structure carries both).
  - "No class" marks what holds without either. "Given Soundness" and "given Tight" are hypotheses:
    SpecializationToCommonQuotientsPartII 4.2 and 4.4. Soundness is proved in
    SpecializationToCommonQuotientsPartIII 4.2, and Tight, given Soundness, in
    SpecializationToCommonQuotientsPartIV 6.2; these two places are named in the Summary and the
    Conventions only, never on a *Needs:* line (C9).
  - The class placements were checked in the library (report, §5). Targets.lean takes Soundness
    only for Pose.paid, Target.paid and Target.afford (3.9(b)). Reference.lean takes it only for
    cost, price_mod and target (3.10(d)). Study.lean and Close.lean take both.
  - A cited statement keeps its owner's status: Part I 3.11, 3.12 and 2.8 are T2 there; HLC V 4.16
    is an outline of the collection's steps there; RSI 3.9(b) is T2 there.
- **C5. Locators.**
  - M1 (manifest key OAI26BSD) is cited by printed number and printed page. Printed pages equal page
    positions (the running heads carry them):
    - §7.3.2 with the standard finite layout, Definitions 7.10 and 7.11 and the order of the
      limits, p. 431;
    - Theorem 7.12 with conditions (1), (2), the rule for crossings and (7.4), p. 432;
    - §7.4 with Definition 7.14, p. 433;
    - the anchor and the three properties of the flags, p. 434;
    - Definitions 7.16 and 7.17 with the ensuing minimisation, pp. 435–436;
    - §7.4.2 with the anchor rule and Definition 7.19, p. 438;
    - §7.4.4, pp. 441–442.

    The filed "l." numbers are lines of the filer's own text and never appear in the roadmap.
  - The library (key OAI26lib, openai/math at commit 25d68c0) is cited by folder, file and
    declaration name, never by line. Folder RC/SQ/Eng: Board.lean, Routes.lean, Contract.lean.
    Folder RC/SQ/Endgame: Money.lean, Tableau.lean, Game.lean, Targets.lean, Reference.lean,
    Canals.lean, Study.lean, Close.lean. Folder RC/WFlags: Rich.lean (G3). Some Lean names
    differ from the filed words:
    - the problem: Board, Weather (the scale conditions W), Anchor (A), α, v, h, blemish, j, Fair,
      Clear; prox, price (price_λ), Prox, AnchorRecovery (Rec), AnchorPay (Pay), score, Alignment
      (Al), Valid (V); Ideal, hd, echoCost (echo), Echo (St); polar, Edge, node, readLow,
      readHigh, rate, reward, Routes, Routes.reward; Award, Engine (the interpolation statement);
    - comparisons: Leeway (≲), Nearby (≐), Leeway.trans, Nearby.le, Nearby.ge, ascendSum,
      lower_sum, upper_sum, growth_sum, tiny_sum, recover_mod, recover_mod';
    - the tableau and its sweep: Tableau, vw, hw, blot, H, V, J, gain, score_eq, η, r, r_eq, r_mark,
      mark; pack, main, anchor, stack, peg, force, game (q_t), ridge, whole, tall, peg_eq,
      activation_eq, rate_hh, rate_ha, stipend_h, stipend_a, stipend, pool_height;
    - poses and targets: global, view, row, share, horiz, Pose, pose, Target, Pose.paid,
      Target.paid, Target.afford, afford, link;
    - references: rangeRail (S₁₀), ladder, objective (obj_i), toll, Reference, reference,
      zero_feasible, price_size, price_zero, box, fits, compare, cost, price_mod, target,
      References, references, Tests, Checks, net, checks_self, net_self;
    - edges: canal, lines, depth, tag, tag_ok, ideal_box, ideal_fits, template, rateTag,
      edge_value, value;
    - studies: Study, paid, T, D, Z, P, Pa, C, ρ, main_h, main_v, anchor_h, anchor_v, C_paid,
      Sharp, study;
    - Close.lean's award and engine are Part VIII's (the filed §5 Source line names them as the
      conditional theorem); cite them in 1.5 only as "proved in Part VIII".
    - RC/Rich/Stock.lean (min_on_stock) and RC/Rich/Plots.lean (the two-way lemmas), named in the
      filed §10 Source line, are restated by RestrictionToSynchronizedIntervals 3.9(c) and 1.1(c).
      Cite them there; this part does not restate them.

    All filed file:line pairs land on the declarations they name (report, §5). The README uses the
    filed words and gives the Lean names only in locators.
- **C6. One symbol, one meaning.** Keep the filing's Notation and its list of letters with two
  kinds of argument (v, rate, d_i). Write them once in the Conventions, and settle these collisions,
  each by a choice written once:
  - *"reward".* The reward of an edge and of routes (1.4) is a number in R_G. A reward family
    (HyperfiniteLengthCategoriesPartV 2.5) is a property of a family; 3.10(b) and G3 use it.
    Write "the route reward reward(y, L)" for the first, always with its arguments, and "a reward
    family" for the second.
  - *"price", "gain", "net", "toll", "score".* The following collide with suppliers' words:
    - price_λ(s, x; F) (1.2(a)) vs Part IV 3.7's price and Part V 3.6's polarization price;
    - gain_i(T, R) (2.7(4)) vs Part V 2.3's gain;
    - net(T, R) (3.10) vs Part IV 2.4's net_x;
    - toll_i(F) (3.10) vs Part IV 3.8's toll_i;
    - score_i (1.2(e)) vs InternalWeakCurves 2.6(b)'s score(U, V).

    Keep the subscript λ on price_λ and the indices and arguments on the others, or rename. Each
    word is defined once with its section.
  - *Totals and scales.* H, V, J (2.7(3)) collide with the horizon H, the hot category H, the setup
    scale J (SpecializationToCommonQuotientsPartII 1.1) and Part IV's centre tilt H. Write them
    H_t, V_t, J_t, or rename.
  - *Tests and targets.* T is a test in 1.5 and 3.10 and a target in 3.9 and 3.12 (Part VIII uses
    both). Keep T for tests (the quantifier of 1.5(a)) and give targets another letter.
  - *a.* a is the anchor slot, the band end a_s of a slot, and the precision of 2.6. Write the
    precision with another letter (ω, say) in 2.6 and 0.13.
  - *b.* b is the stability parameter, the band end b_s and a box. Write boxes with their value
    ("box 20·v(m)") and band ends with their subscript.
  - *E.* E is the index type of routes (1.4(c), 1.5) and the stencil error E of (lo, a, s_i)
    (1.1(e)). Write the latter with its arguments, always.
  - *Further collisions:*
    - C: the constant of 1.2(d)(3), the clamped replies C_i (3.12), C_(q_t) (3.12(a)) and the cold
      category (3.10(b));
    - δ: the stability slack (1.3, 1.5), Part IV's fine step and the rank distance of
      InternalWeakCurves;
    - τ: the allowance (1.2(d)) and Part IV's test families;
    - ρ: val nd(Z, Y) (3.12) and Part IV's rebate ρ_t;
    - P: answers P_i, P(1/2), P^tot and a radial view;
    - p_i: an activation probability and an internal prime p;
    - x, y: flags (x_i, y_i) and reals (2.6);
    - k: the setup and a speed (G3);
    - ideal: an ideal family L (1.3) and the maximal ideal m_g (G2's route).

    Fix each once by section.
  - *Part III's ε.* Part III 1.1 writes its step as ε. Here the step is η and ε is the board's
    parameter. Write "multiples of the step η (InterpolationByReferenceFlagsPartIII 1.1(a))".
- **C7. Instances and generality inside the filed items.**
  - 2.6 is G2 (0.13) at K = ℝˢ, the scale 2 for ≺ and moderation at v(m).
  - The reward step of 3.10(b)'s route is G3 (0.14). Its exact grid minimum is
    RestrictionToSynchronizedIntervals 3.9(c), and its two-way functionals are 1.1(c) there; both
    are cited.
  - 1.5(b) is the universal closure of G1's 1.5(c) over the setups that carry P(1/2).
  - 2.8 instantiates Part IV 1.1 (a sweep) and Part VI's ridges.
  - 3.11(a), (d) instantiate Part V 4.8 and 5.10 (families and systems of pairings).
  - 3.12(d) instantiates Part VI's outputs for families of targets (its filed §6(c)).
  - The constants 1000, 100, 40, 20, 12, 10 and 6 are the collection's and stay as filed.
- **C8. Suggested.lean.**
  - *What cannot be stated at the pins.* The carriers of 1.1–3.12 come from board roadmaps and are
    not in the pinned Mathlib or Tau Ceti: ℝˢ, R_G and scales, stations and setups, slots, flags,
    arenas, sweeps and outputs. The module docstring says so. The family's headline here, 1.5(b), is one of these
    statements, and Suggested.lean does not state it.
  - *What can be stated: G2 (0.13)* over a linearly ordered field (Mathlib `Field`, `LinearOrder`,
    `IsStrictOrderedRing`). The relations of HyperfiniteLengthCategoriesPartII 1.1(a) are simple
    local definitions, as Part IV's C8 does for its G2: s_g = max(2, |g|), x ≼_g y, x ≺_g y,
    ≲_ω, ≐_ω. The theorems to state:
    - transitivity;
    - the finite-sum law over a `Finset`;
    - the three moderation laws;
    - recovery of moderation from a sum over a `Fintype`;
    - the archimedean case: in an `Archimedean` field, x ≲_ω y ↔ x ≤ y.
  - Import only the Mathlib modules these need (order of a field, big operators), with no `sorry`'d
    data and no `set_option`. The README says why the acceptance test is thin.
- **C9. Owners by id; later parts and end goals out of Scope and Needs.**
  - Cite each notion at its owner's id (C2), never through the filing's "Owned elsewhere"
    paragraph, so that the edges are visible. Where the filing cites a whole section, write the
    clauses used:
    - Part I §9 (3.9(a), (b));
    - Part IV §§1–4 in the scope sentence (Part IV 1.1, 2.3(b));
    - Part VI §§1, 8 (its L.1, L.8 clauses used in 2.8(b) and 3.9(a)).
  - Name these only in the Summary, the Conventions and Downstream consumers:
    - Part VIII (the proof of 1.5(b));
    - SpecializationToCommonQuotientsPartIII 4.2 and SpecializationToCommonQuotientsPartIV 6.2;
    - Part VI §§10, 11(d) (the other headline);
    - ZerosOfEllipticLFunctions and RankAndOrderOfVanishing's joint statements (the end goals of the
      filing's "why").
- **C10. Relations and Classifications stay comparisons.**
  - The filed Relation paragraphs of 1.1–1.5, 2.8, 3.10 and 3.12 compare with M1 in the author's
    words, at the pages of C5. They check out against this edition (report, §6): the layout and
    (H₁, V₁), J₀ (p. 431); cap 10A, ρ(R_i, Y′_i) = O(ε/b′) and the choice before the sublist; tests of cap 12A
    within r_i/2; the single-slot bound and (7.4) (p. 432); the anchor rule r_a = 50M,
    α_a = (b + λ)/ν_a (p. 438).
  - Classifications, cited by section and declaration name:
    - OptimalTransport §10.4 (`TauCeti.moreauYosida`, `TauCeti.moreauYosidaResolvent`);
    - CATZeroSpaces §1.3 (`TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le`) and §3.2 (the variance
      inequality);
    - TopologicalDataAnalysis §2.3 (`TauCeti.IsInterleaved`, `TauCeti.Interleaving`);
    - MathematicalStatisticsFoundations §9.2 (`TauCeti.huberScore`);
    - ConvexAnalysisAndDuality §2.3, through Part III's addition A1 as Part III's brief cites it.
  - The 1.4 remark is checked (report, §6): Reshetnyak's inequality at (x₁, x₂, x₃, x₄) = (A, W, U, B)
    gives (d(A, U)² + d(B, W)² − d(U, W)²)/2 ≤ d(A, W)·d(U, B) + d(A, B)²/2. Its ordered-field form for
    arena points is HyperfiniteLengthCategoriesPartVI 2.6(b).
  - The Mathlib steps of the routes are cited by name:
    - `Finset.sum_induction`, `Finset.add_sum_erase` (2.6);
    - `Fintype.sum_sum_type`, `Fintype.sum_bool` (2.8);
    - `Nat.le_ceil`, `Nat.ceil_lt_add_one` (2.7(5)).

    `Set.exists_min_image`, named in the filed Source line of §10, is a comparison only: the route
    of 3.10(b) says that finite minimisation does not give the step.
  - Checks to add (the filed ones stay):
    - 2.6 in ℝ: ≲_ω is ≤ and ≐_ω is = for every ω, since ≺ is exact (HyperfiniteLengthCategoriesPartII
      1.1, Checks).
    - 2.7(2): (hw_i·d_i)·(vw_i·d_i) = p_i²·μ_i·ν_i/4 ≤ p_i²·tax′(s_i)/2 ≤ p_i·tax′(s_i). The last
      step needs only p_i ≤ 2, not the p_i ≤ 1/4 that the filed route cites. The bound p_i ≤ 1/4 of
      1.1(d) is what 2.8(a) uses: 2·alpha·radius = p_i·r_i/d_i ≤ 1/3 at a main index. The Relation of
      1.1 ("p_i ≤ 1/4 where M1 allows 1") should say so.
    - 1.4(a): polar(0, 0; A, B, A, B) = max(0, (d(A, A)² + d(B, B)² − d(A, B)²)/2) = 0, as U = A and
      W = B at zero radii.

## Scope

**What this part owns.** Three layers (C1) and a Layer 0 of two general statements (G2, G3).
0. *Layer 0.*
   - 0.13 (G2): comparisons up to a precision in an ordered field.
   - 0.14 (G3): the degree of flags is a reward family.
1. *The interpolation problem* (1.1–1.5).
   - 1.1: boards Q = (s, d, p) and their weights α_i, v(ε), h(ε), blemish_i(ε), j(ε); the scale
     conditions W(m, ε, λ, b); the anchor conditions A(m, a); fair boards; clear boards.
   - 1.2: prox_λ and price_λ; approximate proximal minimisers; recovery; the anchor allowance Pay;
     the score; alignment; validity V.
   - 1.3: ideal families; hd_i and echo; local stability St.
   - 1.4: polar; edges with nodes, readings, rate_r and the edge reward; routes and the route reward.
   - 1.5: awards (five clauses), the interpolation statement, and its form at one setup (G1).
2. *The tableau and its sweep* (2.6–2.8).
   - 2.6: ≲_ω, ≐_ω and their finite sums; moderation of sums and its recovery.
   - 2.7: tableaux; goodness and the sizes of μ_i, ν_i, tax′; vw, hw, blot; H, V, J; gain;
     the pitch η and the rounded radii r_i.
   - 2.8: the sweep q_t on I ⊕ {0, 1}; its conditions; the ridge; whole and tall indices; rates,
     activations and stipends.
3. *The objects of the proof* (3.9–3.12).
   - 3.9: poses and targets; existence of poses; fitting, affordability and deep links; payment
     given Soundness.
   - 3.10: S₁₀, ladders, obj_i, toll_i; references and families of references; existence; box,
     fitting and comparison; moderation and targets given Soundness; tests and checks; net.
   - 3.11: an edge as a family of pairings of q_t; tags; ideal flags as templates; rate, edge reward
     and route reward as polarization prices, family values and system values.
   - 3.12: studies, their boxes, portraits and nearness bounds; sharp studies; existence of a study
     with prescribed targets.

**What this part does not own.** The parts below own the following, and the right column says what
this part does with them.

| Owner | What it owns | Used here |
| --- | --- | --- |
| HyperfiniteLengthCategories and PartII, IV, V, VI | internal types, transfer, ceilings, testable types; orders of magnitude, scales, R_G, residue sums; flags, boxes, cut maps, shift; reward, penalty and two-way families, petit and rich families, stock, rich flags; arenas, d, d₁, unit points, nd, nd₁, ntr | cited |
| RestrictionToSynchronizedIntervals | two-way functionals; full stock and repair; minima on the flags of a grain; stations | cited (3.10(b)) |
| RestrictionSpacesOfStations and PartII | slots and their constants; live slots, X(s), lenses and pairings | cited |
| HorizontalLengthAndPrimeStencils and PartII | radial sub-slots and the stencil error; lens crossings | cited |
| InternalWeakCurves 2.6 | the clipped degree and its reward property | cited (G3) |
| SpecializationToCommonQuotientsPartII | fixtures, setups, coat, tax′, roof(k), body; Passage, Soundness, Tight; fixed, paid, clean | cited; Soundness and Tight as hypotheses |
| ValuationsOfOrderedFields 2.3 | P_g, m_g and the four relations | cited (G2's route) |
| Parts I–VI | dg, interleaving, the weave, portraits, pools; draws; grains, Huber penalty, ladders; sweeps, outputs, answers, replies; lit primes, links, templates, families and systems of pairings; ridges, rates, outputs for targets, rounding, deep links | cited |
| Part VIII | the proof of 1.5(b) | not used |

## Final targets

**Filed targets** (C1 ids, statuses C4). Each restates the declarations its filed Source line names.
The filed text states them in full, and they are not repeated here.

| Id | Content | Status |
| --- | --- | --- |
| 1.1 | boards; (a) α_i, v(ε), h(ε), blemish_i, j; (b) W(m, ε, λ, b), four clauses; (c) A(m, a), four clauses; (d) fair at ε, six clauses; (e) clear for (m, a) | definitions; no class |
| 1.2 | (a) prox_λ, price_λ; (b) Prox; (c) Rec; (d) Pay, (1)–(3); (e) score_i; (f) Al, eight clauses; (g) V, eight clauses | definitions; no class |
| 1.3 | (a) ideal families, three clauses; (b) hd_i, echo; (c) St, (1), (2) | definitions; no class |
| 1.4 | (a) polar; (b) edges, nodes, low and high readings, rate_r, the edge reward; (c) routes, (1), (2), the route reward | definitions; no class |
| 1.5 | (a) awards, (1)–(5); (b) the interpolation statement (R found before E, routes, δ, L, T) | definitions and statement only; proved in Part VIII given Soundness and Tight |
| 2.6 | ≲_ω, ≐_ω; (a) transitivity; (b) finite sums; (c) moderation and tininess of sums; (d) recovery | definitions; T1; no class |
| 2.7 | tableaux; (1) goodness, μ_i, ν_i, tax′; (2) vw, hw, blot; (3) H, V, J; (4) gain; (5) η and r_i | definitions; T1; no class |
| 2.8 | the sweep q_t; (a) its conditions; (b) the ridge, whole and tall; (c) rates, activations, stipends | definitions; T2; no class |
| 3.9 | poses, targets; (a) existence of poses, boxes and fitting, affordability, deep links; (b) payment | definitions; T2; (a) no class; (b) given Soundness |
| 3.10 | S₁₀, ladders, obj_i, toll_i, references, tests, checks, net; (a) toll and objective; (b) existence; (c) box, fitting, comparison; (d) moderation, targets | definitions; T2; (a)–(c) no class; (d) given Soundness |
| 3.11 | (a) a family of pairings, a system over E; (b) tag_e; (c) boxes, fitting, templates; (d) rate, edge and route rewards as prices and values | T2; no class |
| 3.12 | studies; (a) payment, boxes, portraits, interleaving; (b) the four nearness bounds; (c) sharp studies; (d) existence with prescribed targets | definitions; T2; given Soundness and Tight |

**New general targets** (fresh ids, C1; each T1 by the route named, which uses nothing more).

- **G1 (bare setups, and the statement at one setup; Conventions and 1.5(c)).** This follows SCQ
  II's G1, SCQ IV's G2 and Parts II–IV.
  - A *bare setup* is a setup without the field P(1/2) (SpecializationToCommonQuotientsPartII G1).
    Boards, the conditions, validity, the anchor allowance, stability, edges, routes and awards
    (Layer 1), comparisons, tableaux and sweeps (Layer 2), poses, targets, references and edges as
    pairings (3.9–3.11) are defined over bare setups. The no-class clauses hold for every bare setup
    with the filed route, and the filed forms follow by forgetting P(1/2).
  - *1.5(c).* For a bare setup k over a station z, Interp(k) is the proposition: for every finite
    type I, every board Q of z on I, all m, ε, λ, b, τ, every slot a and all flags with V(…) and
    Pay(…), some family R is an award. The filed statement 1.5(b) is "Interp(k) for every station z
    and every setup k over z". No class is involved.
  - The "given Soundness" and "given Tight" clauses (3.9(b), 3.10(d), 3.12) keep the filed
    hypotheses. SCQ IV's brief (its G2) defines soundness at one bare setup, at which Tight's
    clauses hold. The design may add the forms at a sound bare setup where the cited clauses of
    Parts IV–VI hold there.
  - Evidence: none of the fourteen library files names P(1/2) (`PNT.Effective`) or the fixture's
    field. Soundness and Tight enter only as class variables of Targets.lean, Reference.lean,
    Study.lean and Close.lean, at the clauses listed in C4. The class Engine quantifies over all
    stations and setups.
  - Why: the library must not carry a hypothesis of the strength of the Riemann hypothesis on
    definitions that do not use it. And a per-setup statement is what a proof at one sound setup
    (Part VIII, after SCQ IV's G2) can reach.
- **G2 (comparisons up to a precision in an ordered field; 0.13).**
  - *Statement.* Let K be an ordered field, g, M, ω ∈ K, and ≼_g, ≺_g the relations of
    HyperfiniteLengthCategoriesPartII 1.1(a). Put x ≲_ω y if x ≤ y or x − y ≺_g ω, and x ≐_ω y if
    x = y or x − y ≺_g ω. Call x moderate (tiny) at M if x ≼_M 1 (x ≺_M 1). Then:
    - (a) ≲_ω is transitive, and x ≐_ω y gives x ≲_ω y and y ≲_ω x;
    - (b) for a finite set s, x_i ≲_ω y_i for all i ∈ s gives Σ_s x_i ≲_ω Σ_s y_i, and likewise
      for ≐_ω;
    - (c) for f : I → K and a finite set s:
      - if every min(f_i, 0) is moderate at M, so is min(Σ_s f, 0), and likewise with max;
      - f_i ≼_g ω for all i gives Σ_s f ≼_g ω;
      - if every f_i is tiny at M, so is Σ_s f;
    - (d) for finite I, if every min(f_i, 0) and max(Σ_I f, 0) are moderate at M, every f_i is
      moderate at M; the same with min and max exchanged.
  - *Route* (T1):
    - At ω = 0 the relations are ≤ and =, since nothing is ≺_g 0.
    - For ω ≠ 0, x ≲_ω y says max(x − y, 0)/|ω| ∈ m_g, and x ≐_ω y says (x − y)/|ω| ∈ m_g
      (ValuationsOfOrderedFields 2.3(d)). So ≲_ω is ≤ₐ_g after division by |ω|, and (a), (b)
      follow from the laws of HyperfiniteLengthCategoriesPartII 1.1(b) and `Finset.sum_induction`.
    - (c) and (d) are the filed route of 2.6 with HyperfiniteLengthCategoriesPartII 1.1(b) in place
      of 1.2(d).
  - *Instances.* 2.6 is K = ℝˢ, g = 2, M = v(m), with 1.2(d) there identifying moderation at a scale
    with ≼_v(m) 1. In an archimedean field, ≲_ω is ≤ and ≐_ω is = for every ω (C10, Checks).
  - *Comparison.* Big-O and little-o along a filter (Mathlib `Asymptotics.IsBigO`,
    `Asymptotics.IsLittleO`) are the analytic counterparts; here the comparison is algebraic, at
    one element.
  - *Why.* Nothing in 2.6 uses ℝˢ, a scale or a setup, and Part VIII uses its laws at the three
    precisions ε²/b, ε², ε. Statable at the pins (C8).
- **G3 (the degree of flags is a reward family; 0.14).**
  - *Statement.* Let W be a weak curve (InternalWeakCurves) whose cold category C is compact, that
    is, has full stock (RestrictionToSynchronizedIntervals 3.7(a)), which includes wealth
    (HyperfiniteLengthCategoriesPartV 3.14(c)). Nothing is asked of the hot category; the Lean's
    `reward_dg` assumes only that C is compact. Let A_i, B_i be petit families of
    cold and hot objects, a_i a petit family of bundles on them, k_i a petit family of speeds, and F_i
    a rich family of flags on A_i. Then i ↦ dg_(a_i)(F_i; k_i) (InterpolationByReferenceFlags 1.2)
    is a reward family (HyperfiniteLengthCategoriesPartV 2.5).
  - *Route* (T1, the middle of the filed route of 3.10(b), which is also the Lean's `reward_dg`):
    - d_(a_i)(·; k_i) is a reward for petit data and rich U (InternalWeakCurves 2.6(c));
    - its values at ⊥ and ⊤, 0 and vol (2.6(b) there), are petit, hence global and two-way
      (HyperfiniteLengthCategoriesPartV 2.8(b), 3.11(a));
    - the lift of a reward along rich flags is a reward (HyperfiniteLengthCategoriesPartV 4.16(c)).
  - *Instance.* 3.10(b) uses it for the constant bundle body(s_i, 0) at the fastest speed. Then
    energy is a penalty family, by the negative global factor −1/res μ_i.
  - *Home.* Its natural place is the degree's item, InterpolationByReferenceFlags 1.2. If Part I's
    design states it, cite it there and keep 0.14 as a recall; it is never stated twice.

## Suppliers

**On the board, earlier in the merge order than this roadmap** (ids by C2).
- *HyperfiniteLengthCategoriesPartII* (accepted design; entry 528 of ORDER.txt): 1.1(a), (b),
  1.2(b)–(d), 2.6(a), (b), 2.7(a)–(d), 3.8(e), (f), 4.12(a), (b).
- *HyperfiniteLengthCategories* (530): 2.4(c), 2.5(d), (e), 3.6(a)–(c), 3.7(a)–(c), 3.8(b).
- *HyperfiniteLengthCategoriesPartIV* (532): 1.1, 1.2, 1.3(a), 1.4(d), 3.11(a), 4.12(a).
- *HyperfiniteLengthCategoriesPartV* (533): 2.5(c), 2.8(b), 3.11(a), (e), 3.12(a), 3.13(b), (c),
  3.14(c), 4.16(a), (c).
- *HyperfiniteLengthCategoriesPartVI* (534): 1.1, 1.2, 2.5–2.7, 2.6(b), 3.9(a), 3.10.
- *ValuationsOfOrderedFields* (open pull request #8690; 527): 2.3(d) (G2's route).
- *RestrictionSpacesOfStations* (open pull request #9131; 625): 1.5(b), 1.6(a), (b).
- *RestrictionSpacesOfStationsPartII* (open pull request #9230; 636): 1.1(a), 1.4(b), 2.7.
- *RestrictionToSynchronizedIntervals* (open pull request #9486; 644): 1.1(c), 3.7(a), (b), 3.9(c),
  4.12(b), (c).
- *RankAndOrderOfVanishing* (open pull request #7620; 61): 4.1, P(1/2), carried by every setup;
  named in the Conventions only (C3).

**On the board, not yet in ORDER.txt** (triage briefs; designs blocked, held or not yet written).
- *HorizontalLengthAndPrimeStencils* (DESIGN #47802): 1.1(c).
- *HorizontalLengthAndPrimeStencilsPartII* (DESIGN #47807): 1.1.
- *InternalWeakCurves* (DESIGN #43396, held by the operator): 2.6(b), (c).
- *SpecializationToCommonQuotientsPartII* (DESIGN #47855): 1.1, 1.4, 1.5, 1.6, 2.2, 2.6, 3.1,
  4.1–4.4.
- *InterpolationByReferenceFlags* (Part I; DESIGN #47862): 1.2, 1.2(a), 2.6(1)–(5), 2.8(a), (c), (d),
  3.9(a), (b), 3.11(a)–(c), 3.12(c)(4), (5), 3.14(a)(1)–(3), 4.15(c), 4.16(a)(1)–(3).
- *InterpolationByReferenceFlagsPartII* (DESIGN #47900): 3.6(a), (b).
- *InterpolationByReferenceFlagsPartIII* (DESIGN #47929): 1.1(a)(1), 1.1(b), 1.1(c)(3), 3.4,
  3.5(b)(4), 4.6, 4.6(d)(1), (2).
- *InterpolationByReferenceFlagsPartIV* (DESIGN #47969): 1.1, 1.1(b), 2.3(b), 2.5, 2.6(b)(2), (c),
  (d), 4.11, 4.11(a), 4.13.
- *InterpolationByReferenceFlagsPartV* (#46375, triage submitted): 1.1, 1.2, 2.4(b), 3.5, 3.6, 4.7,
  4.8, 5.10.
- *InterpolationByReferenceFlagsPartVI* (#46420, triage in progress): L.1, L.3(d), L.4, L.5(b),
  L.6(a), (c), L.7(a)–(d), L.8 (C2).
- Named only: SpecializationToCommonQuotientsPartIII 4.2 and SpecializationToCommonQuotientsPartIV
  6.2 (C4, C9).

**On main, compared only.** CATZeroSpaces §§1.3, 3.2; OptimalTransport §10.4;
TopologicalDataAnalysis §2.3; MathematicalStatisticsFoundations §9.2; ConvexAnalysisAndDuality §2.3
(C10).

**Pinned libraries** (searched; C10). These exist at the pins and are cited:
- Tau Ceti: `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le`
  (`TauCeti/Topology/MetricSpace/CATZero.lean`), `TauCeti.moreauYosida` and
  `TauCeti.moreauYosidaResolvent` (`TauCeti/Analysis/GradientFlow/MoreauYosida/Basic.lean`),
  `TauCeti.Interleaving` and `TauCeti.IsInterleaved`
  (`TauCeti/AlgebraicTopology/Persistence/Interleaving.lean`), and `TauCeti.huberScore`
  (`TauCeti/Statistics/Estimation/HuberScore.lean`);
- Mathlib: `Finset.sum_induction`, `Finset.add_sum_erase`, `Fintype.sum_sum_type`,
  `Fintype.sum_bool`, `Nat.le_ceil`, `Nat.ceil_lt_add_one`, `Set.exists_min_image`.

Neither library has ℝˢ, R_G, setups, flags of this kind, sweeps or precision comparisons at one
element.

**Additions.** The filing asks no supplier for an addition. G3 has a natural home in Part I 1.2.
Part I's design is blocked, so G3 is stated here with a sentence naming its home, and is cited there
instead if that design states it first. It is never stated twice.

**Merge order.** This roadmap comes after every supplier above and before Part VIII. Parts I–VI,
HorizontalLengthAndPrimeStencils and its PartII, InternalWeakCurves and
SpecializationToCommonQuotientsPartII are not yet in ORDER.txt and must enter it before this
roadmap. No supplier cites this roadmap: the briefs of Parts I–IV and the filings of Parts V and VI
list it only as a consumer or not at all. So there is no cycle.

## Consumers

By the ids its filing cites (C1):
- *InterpolationByReferenceFlagsPartVIII* (#46622): every item, 1.1–3.12. Among them:
  - 1.1(c); 1.2(b), (d)(1), (f), (g);
  - 1.3(a), (b), (c), (c)(1);
  - 1.5 with its Relation;
  - 2.6, 2.6(a)–(d);
  - 2.7(1)–(5), 2.8, 2.8(b), (c);
  - 3.9(a), (b), 3.10, 3.10(b), (c), 3.11(b), (c);
  - 3.12, 3.12(a)–(d).

  Its headline (§10) is that, given Soundness and Tight, every family of references (3.10) of
  every tableau (2.7) is an award (1.5(a)), hence 1.5(b).
- Through Part VIII, the assembly of ZerosOfEllipticLFunctions and RankAndOrderOfVanishing (the
  filing's "why"; named only).
- Not consumers: Parts I–VI (suppliers); SimultaneousVerticalRestriction III–IV, which cite Part VI
  only; CalibrationOfShiftedHeight II (Part III only); StabilityCriterionForTranslations I (Part V
  only); PresentationsOfRampStates II (Part II only).

## Sources

- **OAI26BSD.** OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*,
  OpenAI Math Release preprint, December 19, 2026 edition (M1; machine-written, not refereed).
  - Where: the authors' repository openai/math at commit 25d68c0, `paper.pdf`; licence class
    author-page (Apache-2.0); fetched and certified (`sources.toml`).
  - Use: the locators of C5, for comparisons only.
- **OAI26lib.** The collection's Lean library in the same repository (lean/OAI, commit 25d68c0),
  author-page, certified.
  - Keyed by RC/SQ/Eng/Board.lean. The other thirteen files (Routes, Contract; Money, Tableau,
    Game, Targets, Reference, Canals, Study, Close; WFlags/Rich; Rich/Stock, Rich/Plots) were read
    at the same commit through the sources service.
  - Cited by folder, file and declaration name. None of the fourteen files contains sorry, an axiom
    or native_decide.
- Roadmaps compared: CATZeroSpaces, OptimalTransport, TopologicalDataAnalysis,
  MathematicalStatisticsFoundations, ConvexAnalysisAndDuality (main).
- No other text is needed; `needs-references.toml` is not written.

## Risks

- **R1. Suppliers not yet ordered.** Eleven suppliers have blocked, held or unwritten designs and
  are not in ORDER.txt: Parts I–VI, HorizontalLengthAndPrimeStencils and its PartII,
  InternalWeakCurves and SpecializationToCommonQuotientsPartII. The design cites their briefs' ids
  (C2). Gating it needs them in the order first, and an id that a supplier's design changes must be
  followed. InternalWeakCurves is held by the operator for a re-plan, and 0.14 and 3.10(b) depend
  on its 2.6(c).
- **R2. Part VI's layers.** Part VI is being triaged in parallel. Its minor ids are fixed by the
  family convention, but its layers are not yet (C2). Re-read its brief before writing the *Needs:*
  lines.
- **R3. Board-only supplier ids.** The HLC parts, HPS I and II, InternalWeakCurves, the SCQ parts and
  Parts I–VI are unresolved for the section check until they have pull requests. Use the bare form
  for them, and sign each name once it has an open pull request (C2).
- **R4. A statement whose proof is elsewhere.** 1.5(b) is the family's headline, but it is proved in
  Part VIII, given Soundness and Tight. Those are proved in SCQ III 4.2 and SCQ IV 6.2, and every
  setup carries P(1/2) (C3, C4, G1). A reviewer may read 1.5 as a missing proof. The README must
  say, in the Summary and at 1.5, that it is a definition of a proposition whose proof is Part
  VIII's.
- **R5. A thin acceptance test.** Only G2 can be stated at the pins (C8). Every filed statement uses
  board carriers.
- **R6. Notation load.** The filing reuses letters and has words that collide with suppliers' (C6).
  The worst are "reward", "price", T, a and E. A design that leaves them unfixed will be refused by
  reviewers.
- **R7. Status.** The filed routes of 2.6 and 2.7 are written out (T1). 2.8 and 3.9–3.12 are T2,
  their side conditions the Lean's, and the Lean is machine-written and unrefereed. Several routes
  rest on T2 statements of suppliers: Part I 2.8, 3.11, 3.12; HLC V 4.16 (an outline there); RSI
  3.9(b). Keep the owners' statuses and promote nothing.
- **R8. Sources.** Both cited texts were read legally (the authors' repository); none is missing.
