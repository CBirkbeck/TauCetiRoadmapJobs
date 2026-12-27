Verdict: part-ii
Name: InterpolationByReferenceFlagsPartIV
Base: InterpolationByReferenceFlags
Owner: none

# Interpolation by reference flags, Part IV: the randomized threshold sweep of a setup, its outputs with their clean flags, answers and portraits, optimality for the Huber objective among teams, the balance, and the first-order inequality

Filed as board issue #46374. The filed text (`packages/InterpolationByReferenceFlagsPartIV/filed.md`)
is the specification, and the design reads all of it. This brief records the verdict. It binds the
design to the corrections and conventions C1–C10 and to the general targets G1–G5 below. The report
(`reports/TARGET-InterpolationByReferenceFlagsPartIV.md`) records the searches and the checks. Every
filed Source line lands on the declaration it names, every route I re-derived holds, and no filed
statement is false as written.

| Part | Roadmap | State on the board |
| --- | --- | --- |
| I | InterpolationByReferenceFlags | target #46008 triaged `design`; DESIGN #47862 blocked |
| II | InterpolationByReferenceFlagsPartII | target #46158 triaged `part-ii`; DESIGN #47900 blocked |
| III | InterpolationByReferenceFlagsPartIII | target #46240 triaged `part-ii`; DESIGN #47929 blocked |
| IV | this roadmap | target #46374 |
| V | InterpolationByReferenceFlagsPartV | target #46375, claimed; consumer |
| VI | InterpolationByReferenceFlagsPartVI | target #46420; consumer (the joint optimum) |
| VII | InterpolationByReferenceFlagsPartVII | target #46490; consumer (states the interpolation theorem) |
| VIII | InterpolationByReferenceFlagsPartVIII | target #46622; consumer (proves it) |

**Why `part-ii`.** The filing is the fourth of eight parts of one roadmap. Part I was triaged
`design`, and the briefs of Parts I–III fix the same eight-part family (Part I's C3). This part takes
the tools of the three earlier parts and builds from them the randomized threshold sweep:
- Part I: degrees of flags, interleaving, the weave, the canvas of a setup;
- Part II: games, wins, the account, receipts and slides;
- Part III: uniform grains, windows, threshold integrals, the Huber penalty and the clamp.

The sweep has its outputs, their optimality among teams, the balance and the first-order inequality.
Parts V–VIII read these by their filed ids. So the part continues the family in its own direction and
supplies forward only. It has no headline of its own; the family's headlines are in Parts VI–VIII.

**No merge, not a duplicate** (report, §§2–3).
- *Same family.* Parts V–VIII cite this part by its filed ids (Consumers). Their "Owned elsewhere"
  paragraphs list its objects as this part's: sweeps, sheets, outputs, answers, teams, obj_T, web_i,
  hor_i, rep_i, vert_i, exp_i, sl_q, joint, pair_d, al(d), credit_i and "selected". None of them
  restates a clause of this part. Parts I–III are suppliers. Their briefs list this part only as a
  consumer.
- *Other open targets.* No other open target or design names the collection's folder SQ/Sweep or a
  sweep of thresholds. I read the full issue text of ClippedMotionOfFlags I–IV, GaugeChangeByExchange
  I–III, CalibrationOfShiftedHeight I–II, StabilityCriterionForTranslations I–II and
  SimultaneousVerticalRestriction II–IV. None cites this part.
- *Neighbouring owners.* Each of these owns an object this part uses and does not plan it again:
  - SpecializationToCommonQuotients 2.2(h): the schedule of nested best subobjects for one family;
  - SpecializationToCommonQuotientsPartIV: banks, wheels, matched pairs and the exchange inequality;
  - InterpolationByReferenceFlagsPartII: games, wins, nested wins, test families, the account B_a,
    receipts and slides.

  This part cites all of them by id. The schedule over a testable parameter (G3) and the uniform law
  as a robust law (G5) are stated by none of them; see G3 and G5 for where each belongs.
- *No roadmap, pull request, package or library* has a threshold sweep, uniform offsets of slots, a
  tilt linear in the threshold, sheets, walks, outputs in this sense, the price or cost of a flag
  against an output, the ribbon, teams and the Huber objective obj_T, the balance (thrust), slot
  statements, the allowance of pairs or the first-order inequality. The hits for "first-order
  inequality" are the convexity inequality of FirstOrderOptimization and its users. The hits for
  "uniform offset" are unrelated: CountableModelCounting and an M1-comparison sentence of
  ExtractionOfGaussianFlagsPartIV.

## Corrections and conventions (binding)

- **C1. Section ids.** The family convention is "item L.k = filed §k, clause letters and numbers
  kept" (Part I's brief, C1; Parts II and III, C1). Four layers, named by their mathematics:
  - Layer 1, the sweep: 1.1 (filed §1, sweeps), 1.2 (§2, offsets and forced ends).
  - Layer 2, outputs of a sweep: 2.3 (§3, sheets), 2.4 (§4, walks), 2.5 (§5, outputs), 2.6 (§6, the
    clean flag, the answers and the portraits).
  - Layer 3, optimality of an output: 3.7 (§7, crossing, price, cost), 3.8 (§8, the ribbon),
    3.9 (§9, teams, the objective, optimality), 3.10 (§10, the balance).
  - Layer 4, the first-order inequality: 4.11 (§11, slot statements), 4.12 (§12, the slack and the
    allowance of pairs), 4.13 (§13, the first-order inequality).
  - So filed §1(d)(3) is 1.1(d)(3), §3(c)(4) is 2.3(c)(4), §6(b)(2) is 2.6(b)(2), §9(c) is 3.9(c)
    and §13(c) is 4.13(c). Four consumers cite these ids (Consumers); renumbering would break them.
  - New ids collide with none.
    - In a Layer 0: 0.14 (G2) and 0.15 (G3). If a check refuses a Layer 0, 0.14 becomes 3.10(b)
      and 0.15 becomes 2.3(d).
    - New clauses: 1.1(f) (G5) and 3.8(e) (G4).
    - The Summary carries the filed → id table.
  - The order is forced:
    - 1.2 uses 1.1;
    - 2.3 uses 1.1, 1.2 and 0.15; 2.4 uses 2.3; 2.5 uses 2.3–2.4; 2.6 uses 2.3 and 2.5;
    - 3.7 uses 2.3, 2.5 and 2.6; 3.8 uses 1.2, 2.3, 2.5 and 3.7; 3.9 uses 2.6, 3.7 and 3.8;
      3.10 uses 1.1, 2.6, 3.9 and 0.14;
    - 4.11 uses 1.1, 2.3 and 2.6; 4.12 uses 1.1, 2.5, 3.10 and 4.11; 4.13 uses 2.5, 4.11 and 4.12.

    So Layer 4 needs Layer 3 through 4.12(c).
- **C2. Supplier ids.** Write `Supplier L.k(x)` where the filing has `Supplier §k(x)`. Every id
  below was read at its owner (report, §4).

  | Filed | Id to write | Content used |
  | --- | --- | --- |
  | HLC II §§1, 2(d), 6, 6(b), 7, 8(f), 12(b), 12(d) | HyperfiniteLengthCategoriesPartII 1.1, 1.2(d), 2.6, 2.6(b), 2.7, 3.8(f), 4.12(b), 4.12(d) | ≤ₐ, =ₐ; moderate, tiny; R_G, val, res; legal maps, small and testable types; legal choice of minimisers; residue sums; the uniform law (averages) |
  | HLC III §§8(a), 8(b), 9(c), 14(b) | HyperfiniteLengthCategoriesPartIII 2.8(a), 2.8(b), 3.9(c), 3.14(b) | leakage: monotonicity, triangle law; dim; leak(U, V) of subobjects. HLC III has no 3.8: the filed §8 is its 2.8 (SCQ IV brief, C5) |
  | HLC IV §§2, 4(d), 5(b), 5(d), 5(e), 12 | HyperfiniteLengthCategoriesPartIV 1.2, 1.4(d), 2.5(b), 2.5(d), 2.5(e), 4.12(a) | flags, cuts, lies on, box; shift; the window measure and exchange of integrals; fits f |
  | HLC VI §§5(a), 6(a), 7(a), 10, 10(a) | HyperfiniteLengthCategoriesPartVI 2.5(a), 2.6(a), 2.7(a), 3.10, 3.10(a); for G4 its 0.17, 0.18(d), 0.20(a) | owe and its laws; the metric identity at unit points; volume unit, unit view and weight, nowe, nnorm, ntr |
  | EGF I §10(b), (c) | ExtractionOfGaussianFlags 3.10(b), 3.10(c) | step flags over cells; picks, snaps, legal minimising picks |
  | RSS I §§6(a), 6(b), 7(b) | RestrictionSpacesOfStations 1.6(a), 1.6(b), 1.7(b) | slots, μ_s, ν_s, self_s, good at f; K0 ≥ 1 |
  | RestrictionSpacesOfStationsPartII §§1(c), 16(b) | RestrictionSpacesOfStationsPartII 1.1(c), 3.16(b) | live slots; dim X(s) |
  | HorizontalLengthAndPrimeStencils §3(a), (b) | HorizontalLengthAndPrimeStencils 3.3(a), 3.3(b) | scalar-stable subobjects (fixedness under meets and joins at J) |
  | SCQ I §2(g), (h)(ii)–(vi) | SpecializationToCommonQuotients 2.2(g), 2.2(h)(ii)–(vi) | wheels, best; pinned masks, closing a schedule, the schedule |
  | SCQ II §1(a), (b), (e), (f) | SpecializationToCommonQuotientsPartII 1.1, 1.2, 1.5, 1.6 | fixtures and setups; len; tax′(s); finite index types and combined legal choices |
  | SCQ II §2 | its 2.3 (P^tot(s)), 2.6 (read(s, U), body(s, x)) | the port total; readings and bodies |
  | SCQ II §3, consequence (ii) | its 3.1(ii) | the bound on vol body(s, 0), through Passage |
  | SCQ II §4(a)–(d) | its 4.1–4.4 | space, globalSec, sky, fixed, paid, scan, depicts; Soundness; debt, regular, clean; Tight |
  | SCQ II §5(a)(i)–(iii), (b)(iii), (c) | its 5.1(i)–(iii), 5.2(iii), 5.3 | the calculus without the statements, given Soundness, given Tight |
  | SCQ III §4(b) | SpecializationToCommonQuotientsPartIII 4.2, named only | where Soundness is proved |
  | SCQ IV §1(b)(iv), (c), (d), (d)(iii); §2(b)(ii); §5(a)(i); §6(b) | SpecializationToCommonQuotientsPartIV 1.2(iv), 1.3, 1.4, 1.4(iii), 2.2(ii), 5.1(i); 6.2 named only | exchange inequality; the wheel w°_s; safe cuts; matched pairs; read at a matched pair; where Tight is proved |
  | Part I §§1(a)(1), 1(a)(2), 1(b)(3), 2(a), 6, 8(a), 9(a), 10, 11(a), 11(b)(1), (2), (4), 12, 12(a), 12(c)(1), 14(a)(1) | InterpolationByReferenceFlags 1.1(a)(1), 1.1(a)(2), 1.1(b)(3), 1.2(a), 2.6, 2.8(a), 3.9(a), 3.10, 3.11(a), 3.11(b)(1), (2), (4), 3.12, 3.12(a), 3.12(c)(1), 3.14(a)(1) | windows, rank distance, ≤ₐ under integrals; dg; interleaving; weft, weaver, weave; nnorm and ntr bounds; equimeasurable flags; height, deficit, fixed, paid, clean flags, portraits; the volume unit u_X(s) = μ_s; units at g |
  | Part II §§3(a), 6(a), (b), 8(b)(1), (2), (7), 8(d), 9(b), 10(b), 11(a), (b), 14(a), 15(a), (b), 16(b), 16(c)(5), (6), 17(a), (d), 18(a), (d) | InterpolationByReferenceFlagsPartII 2.3(a), 3.6(a), (b), 4.8(b)(1), (2), (7), 4.8(d), 4.9(b), 4.10(b), 4.11(a), (b), 5.14(a), 5.15(a), (b), 6.16(b), 6.16(c)(5), (6), 6.17(a), (d), 6.18(a), (d) | robust laws; games and draws; profiles, masks, the value formula; regularity of wins; nested wins; wins at ⊥ and ⊤; net; B_a; previews; receipts, rebates, sweep weights, sp, bill; slides and their gain |
  | Part III §§1(a)(2), 1(b)(2), (3), 1(c)(1), (4), 1(d)(2), 1(e)(2), (3), (5), (6), 1(f), 1(g), 2(a), (b), 3(c), (d), (g), 4(c), 5(a), (b)(1), (c), (d) | InterpolationByReferenceFlagsPartIII 1.1(a)(2), 1.1(b)(2), (3), 1.1(c)(1), (4), 1.1(d)(2), 1.1(e)(2), (3), (5), (6), 1.1(f), 1.1(g), 1.2(a), (b), 2.3(c), (d), (g), 3.4(c), 3.5(a), (b)(1), (c), (d) | multiples and ∼_η; uniform grains, flags on them, cell and ceiling, ∫_s and telescoping, moderation of cell values, picks; windows and θ; threshold integrals; the window integral of the Huber penalty; clamp and swing |

  - *Citation form at the time of triage.* Three suppliers have open pull requests and are cited
    signed:
    - ExtractionOfGaussianFlags (#9330);
    - RestrictionSpacesOfStations (#9131);
    - RestrictionSpacesOfStationsPartII (#9230).

    Two are on main: FirstOrderOptimization and ConvexAnalysisAndDuality.
  - The other suppliers are board-only (the HLC parts, the SCQ parts, HorizontalLengthAndPrimeStencils,
    Parts I–III). They take the bare form `Name 1.2; Name 3.9` on the Needs lines and in the
    Dependencies paragraphs together. Re-check at design time against the open pull requests, and
    sign a name as soon as it has one.
- **C3. The estimate P is RankAndOrderOfVanishing 4.1, P(1/2), not "§5".** As in the briefs of
  Parts I and II and of SCQ II: at the head of #7620, RankAndOrderOfVanishing 4.1 defines P(σ), and
  the fixture's field is P(1/2). Its §5 is another statement. The Conventions say once that every
  setup carries P(1/2) (SpecializationToCommonQuotientsPartII 1.1). No statement of this part names
  it, and none of the fourteen Sweep files uses it.
- **C4. Statuses.** Keep the filed statuses and write their meanings once in the Conventions.
  - T1 throughout, with the clauses the filing calls instances: 2.5(a), and 1.1's uses of
    Part III 1.1(a), (b).
  - "Given Soundness" and "given Tight" are hypotheses: SpecializationToCommonQuotientsPartII 4.2
    and 4.4. Soundness is proved in SpecializationToCommonQuotientsPartIII 4.2, and Tight, given
    Soundness, in SpecializationToCommonQuotientsPartIV 6.2. Name those two places only in the
    Summary and the Conventions, never on a Needs line (C9).
  - Keep the filed placement of the classes:
    - 1.1 and 1.2 without classes, except 1.1(e) and 1.2(d);
    - Layers 2–4 given Soundness;
    - 2.6(b), (d), 3.9(d), 3.10(a), 4.12(c), 4.13(c) also given Tight;
    - the no-class clauses of 3.7(b), 3.8(b)(2), 3.9 and 4.12 as filed.
  - A cited statement keeps its owner's status.
- **C5. Locators.**
  - M1 (manifest key OAI26BSD) is cited by printed number and printed page. Printed pages equal
    page positions, as Parts I–III record:
    - §7.3.2, p. 431;
    - Definition 7.16 and the three uses of a sweep, p. 435;
    - §7.4.2 with Definitions 7.18 and 7.19, rounding to a mesh and the fine steps, p. 438;
    - the anchor margin and the choice of a fine step, p. 439;
    - §7.4.3, pp. 439–440, with the display (7.6) and the clamp on p. 440;
    - §7.4.5, "Tightening one slot" and Definition 7.22, p. 444;
    - §7.4.6, pp. 445–446;
    - §7.4.8, pp. 448–450 ("Cancellation of the linear terms", p. 449).

    The filed "l." numbers are lines of the filer's own text and never appear in the roadmap.
  - The library (key OAI26lib, openai/math at commit 25d68c0) is cited by folder RC/SQ/Sweep, file
    and declaration name, never by line. Some Lean names differ from the filed words:
    - offsets and the game: Sweep, dt (δ), tape (S), ticks (S′), roll (S_i), face (F_i), offset,
      game, speeds (v_q), H, clock (clk), tilt (c_t), cap (C_q), regular; o, toss (cell_i), mean,
      mean_shift, left (L_q), right (R_q), covers, forced_top, forced_bot;
    - sheets, walks and outputs: stores, Sheet, Paid, gate (γ_i), play, high (Hi), low (Lo), slide,
      top, bot; bill, balance (the Lean's name for net_x), Best ("wins at t", C6), Walk, walks,
      Walk.total; Run (output), time (π), runs; fits, regular, bill_mod, clean, old, new, answer,
      portrait;
    - optimality: value_sky, value_tilt, Win.crossing; raw, tax (tx), price, time_clock, value, gap,
      cost, cost_le; web, fee (the theorem of 3.8(a) and the def fee_i), toll, ribbon, ribbon_eq,
      owe_lip, ribbon_close, fee_area, tax_eq, tax_ribbon, penalty (pen_i), component, component_diff;
      Team, base, objective, core, core_diff, breakdown, represents, optimal, team; roster,
      horizontal (hor_i), thrust, critical, balance;
    - the first-order inequality: target, floor (fl_i), ceiling (ce_i), reply (rep_i), vertical,
      expense (exp_i), debit (deb_i), slip (rec_t), chip (ρ_t), statement (stm_i), tip, swing_eq,
      slip_bound, statement_bound; j, slack, self_le_tax, joint, pair, trace (al(d)), pair_bounds,
      restore; credit, burden, Select, select_family, euler.

    All filed file:line pairs land on the declarations named (report, §5). The README uses the filed
    words and gives the Lean names only in locators.
- **C6. One symbol, one meaning.** Keep the filing's Notation and its list of fixed words. Write them
  once in Conventions, and settle these collisions:
  - *"best".* "Best for read(s, U)" (SpecializationToCommonQuotients 2.2(g), 2.3) and "Z is best at
    t" (filed §4, a win for (play_t, c_t)) are two notions. Write "Z wins at t" for the second.
  - *"statement".* The collection's word for stm_i(d) collides with the ordinary word, which the
    README uses everywhere. Write "the slot statement stm_i(d)", always with its symbol.
  - *"balance".* The filed "balance" is 3.10 (thrust); the Lean's `balance` is net_x of 2.4. Use
    the filed meaning only.
  - *"penalty".* pen_i(V) is "the weighted Huber penalty". "Penalty" stays bare only in "Huber
    penalty" (Part III's C6), never for Part II's resampling penalty.
  - *Other collisions with suppliers' words.* price and cost (3.7) vs SCQ I's price(A) and cost_w,
    SCQ II's cost(s, U); toll_i vs SCQ I's toll; fee_i vs Part I 1.5's fee; tx vs the fixture's
    tax′(s); credit_i vs SCQ I's credit; deb_i (debit) vs SCQ II's debt. Each word is defined once
    with its section.
  - *Letters.* The scales u, d, r, h, T, W, g, f are also, respectively:
    - u: an output u, and the volume units u_space, u_(weft(s));
    - d: a draw, a family of draws, and the degree d(b; L);
    - r: the residues r_i, and the displacement r of 3.7(b)(2), (c);
    - h: the offset variable of 3.8(b), (c);
    - T: the targets T_i of a sheet x = (T, M);
    - W: the second flag family of a team (Q, W) in 3.9;
    - g, f: profiles in 3.7(a), and functions.

    Further collisions:
    - δ is the fine step, and in the route of 3.8(a) the rank distance of Part I 1.1(a)(2);
    - π is the pick, and HyperfiniteLengthCategoriesPartVI's pairing;
    - ρ is the rebate ρ_t, and the argument of rib_i;
    - τ is a test family (1.2(c)), and the scalar of 3.10's route;
    - A is the sweep's half-width, an arena, and the family A of G3;
    - B is a testable type, and B_a;
    - P is a flag, P(1/2), and P^tot;
    - M is a store, and the manuscript M1;
    - S is a grain, and the apart set S of Part II;
    - e is a draw in 3.10, and Part II's tilt e in 3.7(a);
    - x is a sheet, and the scalar x of 3.7(c), 3.9(c).

    Fix each once by section, as the filing does for o_i and c_t.
- **C7. Instances and generality inside the filed items.**
  - 3.7(a) (crossing) is stated for every game of k on I (Part II 3.6), not only for a_q; keep it
    at that generality. It is the uncrossing step that Part II 4.10 classifies, here between two
    tilts. It stays here as filed; Part II's brief does not plan it.
  - 3.8(b)(2)'s Lipschitz bound is G4 at the unit points.
  - 3.10's scalar step is G2.
  - 2.3(a) is G3 with a step flag and the exterior pairs.
  - 1.1(c)'s robustness claim is G5.
- **C8. Suggested.lean.** The carriers of 1.1–4.13 come from board roadmaps and are not in the
  pinned Mathlib or Tau Ceti: ℝˢ, R_G and scales, stations and setups, flags, arenas, games. Those
  statements cannot be stated at the pins, and the module docstring says so. What can:
  - G2 (0.14) over a linearly ordered field (Mathlib `Field`, `LinearOrder`, `IsStrictOrderedRing`),
    with HyperfiniteLengthCategoriesPartII 1.1(a)'s relations ≼_g, ≺_g, ≤ₐ_g, =ₐ_g as simple local
    definitions (s_g = max(2, |g|)), as Part I's C9 does for its G1;
  - its exact case: in a linearly ordered field, 0 ≤ τa + τ²b/2 for all |τ| ≤ 1 gives a = 0.

  Import only the Mathlib modules these need, with no sorry'd data and no `set_option`. This part
  has no headline, so these are its whole acceptance test; the README says why.
- **C9. Owners by id; later parts and end goals out of Scope and Needs.**
  - Cite each notion at its owner's id (C2), never through the filing's "Owned elsewhere"
    paragraph, so that the edges are visible. Where the filing cites a whole section (Part I §§9,
    12; SCQ II §§3, 5; Part III §3), write the clauses used.
  - Name these only in the Summary, the Conventions and Downstream consumers:
    - SCQ III 4.2 and SCQ IV 6.2 (where Soundness and Tight are proved);
    - ZerosOfEllipticLFunctions and RankAndOrderOfVanishing's joint statements (the end goals);
    - Parts V–VIII.
- **C10. Relations stay comparisons; Checks to add.**
  - The filed Relation and Classification paragraphs compare with M1 in the author's words, with
    the locators of C5. Those of 1.1, 1.2, 2.5, 3.7, 3.9, 3.10, 4.11, 4.12 and 4.13 check out
    against this edition (report, §6). These stay comparisons, cited by name:
    - FirstOrderOptimization §1.1 ("gradient bound at a lower bound");
    - Tau Ceti `IsLocalMinOn.hasFDerivWithinAt_apply_eq_zero_of_mem_direction`,
      `ConvexOn.isMinOn_iff_forall_apply_sub_nonneg`,
      `IsLocalMinOn.nonneg_of_hasDerivWithinAt_add_smul_sub`
      (`TauCeti/Analysis/Variational/FirstVariation.lean`) and
      `MeasureTheory.Integrable.integral_max_sub_zero_eq_integral_measureReal_Ioi`
      (`TauCeti/MeasureTheory/Integral/LayerCake.lean`);
    - Part III's addition A1 to ConvexAnalysisAndDuality §2.3, the Huber loss as an infimal
      convolution, cited by title as Part III's brief does (or its fallback, Part III 0.7(i)).

    Cite the declarations by name, not by line.
  - Checks to add (the filed Checks stay):
    - 0.14, the hypothesis b ≼_g 1 is needed. In ℝ(t) ordered with t above ℝ, take g = 2, a = 1
      and b = t. Then τ + τ²t/2 ≥ −1/(2t) ≺_2 1 for every τ, so the hypothesis holds, while 1 is not
      ≺_2 1.
    - 0.14 in ℝ: the relations are exact (HyperfiniteLengthCategoriesPartII 1.1, Checks) and the
      conclusion is a = 0.
    - 1.2(c)(1) by counting cells. S_i has 2·radius_i/δ cells, and (radius_i + bias_i)/δ of them have
      o_i ≤ bias_i; as many have o_i > −bias_i.
    - 4.12(b) is attained at both ends: vert = hor = r gives 3r_i·r_(i′), and vert = −r_i,
      hor = −r_(i′) gives −r_i·r_(i′).

## Scope

**What this part owns.** Four layers (C1) and a Layer 0 of two general statements (G2, G3).
0. *Layer 0.*
   - 0.14 (G2): the approximate first-order condition in an ordered field.
   - 0.15 (G3): schedules of nested best subobjects over a testable parameter.
1. *The sweep* (1.1–1.2).
   - 1.1: sweeps of a setup on a finite index type, with their thirty-two fields:
     - slots with groups and sides; the end A, stop, the step η, walls and radii; speeds κ, α_i;
       biases;
     - the fine step δ = η/N and the grains S, S′, S_i, F_i; residues;
     - uniform offsets and the game a_q with its sweep weights;
     - the centre tilt H, the clock and the tilts c_t;
     - the regularity constant C_q.

     Also the uniform law of a small type as a robust law (G5, 1.1(f)).
   - 1.2: the offset map; the mean and its shift (telescoping in the offset); the test families
     L_q, R_q with the cover bound; forced ends.
2. *Outputs of a sweep* (2.3–2.6).
   - 2.3: stores, sheets, gates and the profiles play_t, Hi_t, Lo_t; slides; forced wins.
   - 2.4: bills and nets of a sheet; walks, their legal existence, and the total.
   - 2.5: outputs (x, π, Z) and their legal existence.
   - 2.6: fitness and regularity; given Tight, moderate bills and the clean flag; answers;
     portraits.
3. *Optimality of an output* (3.7–3.10).
   - 3.7: the crossing inequality for every game; the price raw_t + Σ_i tx_t of a cut; the cost of a
     flag and the cost inequality with the gain κ·x·nowe(P, Z, −x).
   - 3.8: charges through the weave; the ribbon; fees; components and the weighted Huber penalty.
     With G4.
   - 3.9: teams, base, obj_T, core; cost against obj_T; optimality among teams.
   - 3.10: the balance thrust(d) =ₐ_g 0.
4. *The first-order inequality* (4.11–4.13).
   - 4.11: floors, ceilings, replies, swings, expenses, debits, receipts and rebates along an output;
     slot statements and tips; the statement bound.
   - 4.12: j_i, the slack sl_q, joint rates, pair terms and the allowance al(d).
   - 4.13: credits, burdens, selected families; the integral of the bill; selection; the
     first-order inequality.

**What this part does not own.** The parts below own the following, and the right column says what
this part does with them.

| Owner | What it owns | Used here |
| --- | --- | --- |
| HyperfiniteLengthCategoriesPartII–IV and PartVI | scales, R_G, legality, residue sums, the uniform law; length categories, leakage; flags, boxes, shift, window measures; arenas, owe and its laws, unit points, nowe, nnorm, ntr | cited |
| ExtractionOfGaussianFlags 3.10 | cells, step flags, picks | cited |
| RestrictionSpacesOfStations and PartII | slots and their constants | cited |
| SpecializationToCommonQuotients 2.2 | wheels, pinned masks, the schedule for one family | cited; G3 is the parametrised schedule |
| SpecializationToCommonQuotientsPartII | setups, P^tot, read, body; Passage, Soundness, Tight; the calculus of fixed, paid, regular and clean cuts | cited |
| SpecializationToCommonQuotientsPartIV | the exchange inequality, w°_s, safe cuts, matched pairs | cited |
| HorizontalLengthAndPrimeStencils 3.3 | scalar-stable subobjects | cited |
| Part I | dg, interleaving, the weave, the canvas of a setup | cited |
| Part II | robust laws, games, wins, the account, receipts, slides | cited |
| Part III | grains, windows, threshold integrals, the Huber penalty, clamp and swing | cited |
| Parts V–VIII | the sweep along pairings of slots and through pools, the joint optimum, the interpolation theorem | not used |

## Final targets

**Filed targets** (C1 ids, statuses C4). Each restates the declarations its filed Source line names.
The filed text states them in full, and they are not repeated here.

| Id | Content | Status |
| --- | --- | --- |
| 1.1 | sweeps q of k on I, (1)–(4); (a) δ = η/N, grains S, S′, S_i, F_i, θ_A, θ_i; (b) residues ε, κ, α_i, r_i, p_i and their moderation; (c) offsets D_i with the uniform law, the game a_q, sweep weights v_q; (d) H, clk, c_t and (1)–(3); (e) C_q, regularity of wins | definitions; T1; (e) given Soundness |
| 1.2 | o_i, cell_i; (a) the mean; (b) its shift; (c) L_q, R_q, (1)–(3); (d) forced ends | definitions; T1; (d) given Soundness |
| 2.3 | (a) stores; (b) sheets (five fields), legal families of sheets, paid sheets; (c) gates γ_i, (1) laws, (2) play_t, Hi_t, Lo_t, (3) slides, (4) forced wins | definitions and T1, given Soundness |
| 2.4 | bill_x, net_x, "wins at t", walks (four fields); (a) legal walks; (b) the total ∫_(S′) bill_x ≤ₐ_f B_a | definitions; T1; given Soundness |
| 2.5 | outputs (seven fields), bill_u; (a) the pick; (b) legal families of outputs | definition; instance (a); T1 (b); given Soundness |
| 2.6 | (a) Z fits f, cuts regular with C_q; (b) bill_u f-moderate, Z clean; (c) answers ans_i(d); (d) portraits | definitions; T1; (b), (d) given Tight |
| 3.7 | (a) the crossing inequality for every game of k; (b) the masses, u_space, raw_t, tx_t, price_t, (1), (2); (c) cost and the cost inequality | definitions and T1, given Soundness except the windows, mass bounds, volume unit bound and raw |
| 3.8 | web_i; (a) charges through the weave; (b) rib_i, toll_i, (1), (2); (c) fee_i, (1), (2); (d) pen_i, comp_i and their difference | definitions; T1 given Soundness for the output and charge arguments; the weave and the Lipschitz bound need neither class |
| 3.9 | teams (four fields), base, obj_T, core; (a) core difference; (b) cost = core + Σ comp_i and its difference; (c) optimality; (d) (Z, answers) is a team | definitions; T1; (a) no class; (b)–(d) given Soundness, (d) also Tight |
| 3.10 | hor_i, thrust; (a) the balance | definitions; T1 given Soundness and Tight; the norm identity and the scalar step (0.14) need neither class |
| 4.11 | fl_i, ce_i, rep_i, vert_i, exp_i, deb_i, rec_t, ρ_t, stm_i, tip_i; (a) boxes, interleaving, order, traces, the gates of Hi and Lo; (b) the receipt bound; (c) the statement bound | definitions; T1; given Soundness |
| 4.12 | j_i, sl_q, joint; (a) μ_s·ν_s ≤ tax′(s) and units; pair_d, al(d); (b) bounds; (c) the pair row bound | definitions; T1; (a) no class; (b), (c) given Soundness, (c) also Tight |
| 4.13 | credit_i, burden_i, selected families; (a) ∫_S bill_u = κ·deficit(Z) + Σ_i α_i·burden_i; (b) selection; (c) the first-order inequality κ·deficit(Z) + Σ_i α_i·(exp_i(d_i) + credit_i) ≤ₐ_g sl_q + al(d) | definitions; T1; given Soundness, (c) also Tight |

**New general targets** (fresh ids, C1; each T1 by the route named, which uses nothing more).

- **G1 (bare setups; Conventions, beside every filed statement).** This follows SCQ II's G1 and
  Part II's G3.
  - A *bare setup* is a setup without the field P(1/2) (SpecializationToCommonQuotientsPartII G1).
    Sweeps, their data and their games are defined over bare setups.
  - The clauses that use no class hold for every sweep of a bare setup, with the filed route, and the
    filed form follows by forgetting P(1/2). These clauses are:
    - 1.1(a)–(d), (f) and 1.2(a)–(c);
    - 3.7(b)'s windows, mass bounds, volume unit bound and raw;
    - the weave and G4 in 3.8;
    - the definitions of 3.9 and 3.9(a);
    - the definitions of 4.12 and 4.12(a), which holds for every bare fixture.
  - The "given Soundness" and "given Tight" statements keep the filed hypotheses. SCQ IV's brief
    (its G2) defines soundness at one setup, and there Tight's clauses hold at every sound bare
    setup. Where the cited clauses of Part II hold at a sound bare setup (Part II's G3), the design
    may add the forms at a sound bare setup. 4.13(c) needs Passage at k (through SCQ II 3.1(ii)),
    which is part of that soundness.
  - Evidence: none of the fourteen SQ/Sweep files names P(1/2) (`PNT.Effective`) or the fixture's
    field. Soundness and Tight enter as class variables, and through SCQ IV's wheel `cog`, the
    exterior matched pairs, Part II's wins and previews, and `body_vol_upper`.
  - Why: the library must not carry a hypothesis of the strength of the Riemann hypothesis on
    statements that do not use it.
- **G2 (the approximate first-order condition in an ordered field; 0.14).**
  - *Statement.* Let K be an ordered field, g ∈ K, and ≼_g, ≺_g, ≤ₐ_g, =ₐ_g the relations of
    HyperfiniteLengthCategoriesPartII 1.1(a). Let a, b ∈ K with b ≼_g 1. If 0 ≤ₐ_g τ·a + τ²·b/2
    for every τ ∈ K with |τ| ≤ 1, then a =ₐ_g 0.
  - *Route* (T1, the filed route of 3.10 and the Lean's `critical`):
    - put c = 1 + |a| + |b| and τ = −a/c; then |τ| ≤ 1 and τa + τ²b/2 ≤ −a²/(2c), so
      a²/(2c) ≺_g 1;
    - if |a| ≥ 1 + |b|, then a²/(2c) ≥ |a|/4 ≥ 1/4, which is not ≺_g 1 since s_g ≥ 2;
    - otherwise c < 2(1 + |b|) ≼_g 1, so a² ≺_g 1 and a ≺_g 1, by the laws of
      HyperfiniteLengthCategoriesPartII 1.1(b).
  - *Instances.* The scalar step of 3.10(a) is the case K = R_G with parameter res v(g);
    HyperfiniteLengthCategoriesPartII 2.6(a) identifies the relations in R_G with those of the
    values. In an archimedean field the relations are exact, and G2 reads: if 0 ≤ τa + τ²b/2 for
    all |τ| ≤ 1, then a = 0.
  - *Comparison.* FirstOrderOptimization §1.1's gradient bound at a lower bound (C10).
  - *Why.* Nothing in the step uses R_G, a setup or a flag. Statable at the pins (C8).
- **G3 (schedules over a testable parameter; 0.15).**
  - *Statement.* Use the setting of SpecializationToCommonQuotients 2.2(h): a wheel w on a port with
    total P^tot, the roof scale h ≤ G. Let B be a testable internal type and J a partially ordered
    internal type, small at G and at h, with legal order. Let d : J → R_G be legal, every d_j
    moderate at h, with d_j + 1 ≤ d_i whenever i < j. Let A : B × J → Sub P^tot be legal with
    j ↦ A(b, j) antitone for every b. Then some legal M : B × J → Sub P^tot has j ↦ M(b, j)
    antitone and M(b, j) best for A(b, j) for all b and j.
  - *Route* (T1, the filed route of 2.3(a)):
    - 2.2(h)(iv) there gives a legal family N on the testable B × J with N(b, j) pinned for
      (d_j, A(b, j));
    - (ii) there gives D(N(b, j), N(b, i)) tiny at h for i < j;
    - M(b, i) is the join over j ≥ i of N(b, j), legal in (b, i) (HyperfiniteLengthCategoriesPartIII
      4.16–4.17);
    - D(M(b, i), N(b, i)) is at most the sum over j ≥ i of those leaks. That sum is h-tiny by a
      uniform tiny bound (HyperfiniteLengthCategoriesPartII 3.8(d)) over a type small at h;
    - best passes from N(b, i) to M(b, i) by 2.2(g) and (iii) there.
  - *Instances.* SpecializationToCommonQuotients 2.2(h)(vi) is the case of a one-point B. The filed
    2.3(a) is the case where:
    - J is the cells of F_i ordered by right ends y_p, with d_p = res(−y_p/η);
    - A(b, p) = read(s_i, (T_b)_(y_p)), antitone by SCQ II 5.1(ii);
    - w = w°_(s_i);

    followed by the step flag (ExtractionOfGaussianFlags 3.10(b)) and the exterior matched pairs
    (SCQ IV 2.2(ii)).
  - *Why.* The filing itself identifies 2.3(a) as this schedule over a testable B. The Lean's
    `stores` uses the sweep only through F_i, the goodness of s_i and the bounds on η.
  - *Home.* Its natural place is SpecializationToCommonQuotients 2.2(h), as a clause (vii). If that
    design states it before this one, cite it there and keep 0.15 as a recall; it is never stated
    twice.
- **G4 (the hinge is monotone and m-Lipschitz in its threshold; 3.8(e)).**
  - *Statement.* Let P be a pair-law cone over an ordered field with weight m
    (HyperfiniteLengthCategoriesPartVI 0.17), X, Y ∈ P and a ≤ b. Then
    owe(X, Y, a) ≤ owe(X, Y, b) ≤ owe(X, Y, a) + (b − a)·m, so |owe(X, Y, a) − owe(X, Y, b)| ≤
    |a − b|·m.
  - *Route* (T1): monotonicity and the triangle inequality of 0.20(a) there, with Z = Y, and
    owe(Y, Y, c) = max(c, 0)·m (0.18(d) there).
  - *Instance.* The points of every object of an arena form a pair-law cone
    (HyperfiniteLengthCategoriesPartVI 1.1), and the unit view has weight ≤ 1 (its 3.10). So nowe
    is 1-Lipschitz in its last argument, which is the step of 3.8(b)(2) (the Lean's `owe_lip`,
    stated for arenas). This is the arena form; the cone form is the general one.
- **G5 (the uniform law of a small type is robust; 1.1(f)).**
  - *Statement.* Let W ≤ G be scales and D a nonempty internal type small at W. The uniform law of
    D (HyperfiniteLengthCategoriesPartII 4.12(d)) is a robust law (InterpolationByReferenceFlagsPartII
    2.3(a); at (W, G) in the sense of Part II's G1) with W-moderate constant res(|D|ₕ) ≥ 1. Under
    it, E f = Σ_u f(u)/res(|D|ₕ) for legal f.
  - *Route* (T1): the filed route of 1.1(c). For legal f ≥ 0, f(u) ≤ Σ f = res(|D|ₕ)·E f
    (HyperfiniteLengthCategoriesPartII 4.12(b), (d)).
  - *Instance.* 1.1(c) is the case D = the cells of S_i. The Lean's `Trial.uniform` takes any such D.
  - *Home.* Part II states no uniform law. If Part II's design adds this to its 2.3, cite it there
    instead.

## Suppliers

**On the board, earlier in the merge order than this roadmap** (ids by C2).
- *HyperfiniteLengthCategoriesPartII* (accepted design; order 528): 1.1, 1.2(d), 2.6, 2.6(a), (b),
  2.7, 3.8(d), (f), 4.12(b), (d).
- *HyperfiniteLengthCategoriesPartIII* (order 531): 2.8(a), (b), 3.9(c), 3.14(b), 4.16–4.17 (joins,
  for G3).
- *HyperfiniteLengthCategoriesPartIV* (order 532): 1.2, 1.4(d), 2.5(b), (d), (e), 4.12(a).
- *HyperfiniteLengthCategoriesPartVI* (order 534): 0.17, 0.18(d), 0.20(a) (G4), 1.1, 2.5(a),
  2.6(a), 2.7(a), 3.10, 3.10(a).
- *RestrictionSpacesOfStations* (open pull request #9131; order 625): 1.6(a), (b), 1.7(b).
- *ExtractionOfGaussianFlags* (open pull request #9330; order 627): 3.10(b), (c).
- *RestrictionSpacesOfStationsPartII* (open pull request #9230; order 636): 1.1(c), 3.16(b).
- *RankAndOrderOfVanishing* (open pull request #7620; order 61): 4.1, P(1/2), carried by every setup;
  named in Conventions only (C3).

**On the board, not yet in ORDER.txt** (triage briefs; designs blocked).
- *HorizontalLengthAndPrimeStencils* (DESIGN #47802): 3.3(a), (b).
- *SpecializationToCommonQuotients* (DESIGN #47856): 2.2(g), 2.2(h)(ii)–(vi).
- *SpecializationToCommonQuotientsPartII* (DESIGN #47855): 1.1, 1.2, 1.5, 1.6, 2.3, 2.6, 3.1(ii),
  4.1–4.4, 5.1(i)–(iii), 5.2(iii), 5.3.
- *SpecializationToCommonQuotientsPartIV* (DESIGN #47885): 1.2(iv), 1.3, 1.4, 1.4(iii), 2.2(ii), 5.1(i).
- *InterpolationByReferenceFlags* (Part I; DESIGN #47862): 1.1(a)(1), (a)(2), (b)(3), 1.2(a), 2.6,
  2.8(a), 3.9(a), 3.10, 3.11(a), (b)(1), (2), (4), 3.12, 3.12(a), (c)(1), 3.14(a)(1).
- *InterpolationByReferenceFlagsPartII* (DESIGN #47900): 2.3(a), 3.6(a), (b), 4.8(b)(1), (2), (7),
  4.8(d), 4.9(b), 4.10(b), 4.11(a), (b), 5.14(a), 5.15(a), (b), 6.16(b), (c)(5), (6), 6.17(a), (d),
  6.18(a), (d); its Conventions (Notation).
- *InterpolationByReferenceFlagsPartIII* (DESIGN #47929): 1.1(a)(2), (b)(2), (3), (c)(1), (4),
  (d)(2), (e)(2), (3), (5), (6), (f), (g); 1.2(a), (b); 2.3(c), (d), (g); 3.4(c); 3.5(a), (b)(1), (c),
  (d).
- Named only: SpecializationToCommonQuotientsPartIII 4.2 and SpecializationToCommonQuotientsPartIV
  6.2 (where Soundness and Tight are proved; C4, C9).

**On main, compared only.** FirstOrderOptimization §1.1 (the gradient bound at a lower bound; with
0.14 and 3.10). ConvexAnalysisAndDuality §2.3 (infimal convolution), through Part III's addition A1
(3.8's Classification).

**Pinned libraries, compared only** (searched; C10). The four declarations listed in C10 are in
Tau Ceti:
- `IsLocalMinOn.hasFDerivWithinAt_apply_eq_zero_of_mem_direction`,
  `ConvexOn.isMinOn_iff_forall_apply_sub_nonneg` and
  `IsLocalMinOn.nonneg_of_hasDerivWithinAt_add_smul_sub` in
  `TauCeti/Analysis/Variational/FirstVariation.lean`;
- `MeasureTheory.Integrable.integral_max_sub_zero_eq_integral_measureReal_Ioi` in
  `TauCeti/MeasureTheory/Integral/LayerCake.lean`.

All exist at the pins. Neither library has ℝˢ, R_G, setups, flags of this kind or games.

**Additions.** The filing asks no supplier for an addition. G3 and G5 have natural homes in
SpecializationToCommonQuotients 2.2(h) and InterpolationByReferenceFlagsPartII 2.3. Both designs are
blocked or not yet written, so each is stated here, with a sentence naming its home, and is cited
there instead if that design states it first. Neither is ever stated twice.

**Merge order.** This roadmap comes after every supplier above. The following are not yet in
ORDER.txt and must enter it before this roadmap:
- Parts I–III;
- SpecializationToCommonQuotients and its PartII and PartIV;
- HorizontalLengthAndPrimeStencils.

No supplier cites this roadmap. I checked their filings, briefs and designs: the briefs of
SpecializationToCommonQuotients (its Consumers), SpecializationToCommonQuotientsPartIV and Parts
I–III list it only as a consumer. So there is no cycle.

## Consumers

By the ids each consumer's filing cites (C1):
- *InterpolationByReferenceFlagsPartV* (#46375): 1.1, 1.2, 1.2(a), 2.3(b), (c), (c)(2), 2.5, 2.5(a),
  2.6, 2.6(b)(2), (c), (d), 4.11, 4.11(a), 4.13.
- *InterpolationByReferenceFlagsPartVI* (#46420): 1.1, 1.1(b), (d), (e), 2.3(b), 2.5, 2.5(b), 2.6,
  2.6(b)(2), (c), (d), 3.8, 3.9, 3.9(c), (d), 3.10, 4.11, 4.11(a), 4.12, 4.12(a), (b), 4.13(b), (c).
- *InterpolationByReferenceFlagsPartVII* (#46490): 1.1, 1.1(b), 1.2, 2.3, 2.3(b), 2.4, 2.5, 2.6,
  2.6(b)(2), (c), (d), 4.11, 4.11(a), 4.12, 4.13.
- *InterpolationByReferenceFlagsPartVIII* (#46622): 1.2, 2.3, 2.4, 2.6, 2.6(c), 3.7, 3.9, 3.10,
  4.11, 4.11(a), 4.13.
- Through these, the assembly of ZerosOfEllipticLFunctions and RankAndOrderOfVanishing (the filing's
  "why"; named only).
- Not consumers: Parts I–III (suppliers), and the open targets ClippedMotionOfFlags I–IV,
  GaugeChangeByExchange I–III, CalibrationOfShiftedHeight I–II, StabilityCriterionForTranslations
  I–II and SimultaneousVerticalRestriction II–IV, which cite no id of this part.

## Sources

- **OAI26BSD.** OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*,
  OpenAI Math Release preprint, December 19, 2026 edition (M1; machine-written, not refereed).
  - Where: the authors' repository openai/math at commit 25d68c0, `paper.pdf`; licence class
    author-page (Apache-2.0); fetched and certified (`sources.toml`).
  - Use: locators C5, comparisons only.
- **OAI26lib.** The collection's Lean library in the same repository (lean/OAI, commit 25d68c0),
  author-page, certified.
  - Keyed by RC/SQ/Sweep/Config.lean. The thirteen other Sweep files (Offset, Tape, Pass, Run, Echo,
    Slack, Price, Ribbon, Objective, Balance, Statement, Trace, Euler) were read at the same commit
    through the sources service.
  - Cited by folder, file and declaration name. None of the fourteen files contains sorry, an axiom
    or native_decide.
- Roadmaps compared: FirstOrderOptimization §1.1 and ConvexAnalysisAndDuality §2.3 (main).
- No other text is needed; `needs-references.toml` is not written.

## Risks

- **R1. Suppliers not yet ordered.** Seven suppliers have blocked designs and are not in ORDER.txt:
  Parts I–III, SpecializationToCommonQuotients, its PartII and PartIV, and
  HorizontalLengthAndPrimeStencils. The design cites their briefs' ids (C2). Gating it needs them in
  the order first, and an id that a supplier's design changes must be followed. Part II is the
  heaviest supplier: twenty-one of its clauses are cited.
- **R2. Board-only supplier ids.** The HLC parts, the SCQ parts, HorizontalLengthAndPrimeStencils and
  Parts I–III are unresolved for the section check until they have pull requests. Use the bare form
  for them, and sign each name once it has an open pull request (C2).
- **R3. Hypotheses.** Soundness and Tight are hypotheses here, proved in SCQ III 4.2 and SCQ IV 6.2
  (named only), and P(1/2) is carried by every setup (C3, G1). A consumer that discharges them must
  come after those parts.
- **R4. G3 and G5 may move.** If SpecializationToCommonQuotients or Part II states them first, this
  part cites them there (Additions). The filed 2.3(a) and 1.1(c) stand either way.
- **R5. Notation load.** The filing reuses scale letters for objects and has several words that
  collide with suppliers' (C6). A design that keeps them unfixed will be refused by reviewers.
- **R6. Status.** The filed routes are written out (T1), but the Lean is machine-written and
  unrefereed. Several routes rest on T2 statements of suppliers: SCQ II 5.2(iii), and Part I 3.11,
  3.12 and 2.8 (T2 there). Keep the owners' statuses and promote nothing.
- **R7. Sources.** Both cited texts were read legally (the authors' repository); none is missing.
