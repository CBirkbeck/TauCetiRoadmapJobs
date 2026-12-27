Verdict: part-ii
Name: InterpolationByReferenceFlagsPartVI
Base: InterpolationByReferenceFlags
Owner: none

# Interpolation by reference flags, Part VI: the round trip of two cards, the gain at a link, ridges and the cash-out, legal outputs and rounding of targets, deep links and tethers, and the joint optimum for one high and two low slots

Filed as board issue #46420. The filed text (`packages/InterpolationByReferenceFlagsPartVI/filed.md`)
is the specification, and the design reads all of it; it agrees word for word with the issue as it
stands. This brief records the verdict. It binds the design to the corrections and conventions
C1–C11 and to the general targets G1–G2 below. The report
(`reports/TARGET-InterpolationByReferenceFlagsPartVI.md`) records the searches and the checks.
Every filed Source line (fourteen library files) lands on the declaration it names. Every filed
route was re-derived against the library and holds. No filed statement is false as written.

| Part | Roadmap | State on the board |
| --- | --- | --- |
| I | InterpolationByReferenceFlags | target #46008 triaged `design`; DESIGN #47862 blocked; supplier |
| II | InterpolationByReferenceFlagsPartII | target #46158 triaged `part-ii`; DESIGN #47900 blocked; supplier |
| III | InterpolationByReferenceFlagsPartIII | target #46240 triaged `part-ii`; DESIGN #47929 blocked; supplier |
| IV | InterpolationByReferenceFlagsPartIV | target #46374 triaged `part-ii` (board commit d8a61e7, after this job's branch point); supplier |
| V | InterpolationByReferenceFlagsPartV | target #46375 triaged `part-ii`, submitted in board pull request #47963, not yet merged; supplier |
| VI | this roadmap | target #46420; holds the joint optimum |
| VII | InterpolationByReferenceFlagsPartVII | target #46490; consumer (states the interpolation theorem) |
| VIII | InterpolationByReferenceFlagsPartVIII | target #46622; consumer (proves it) |

**Why `part-ii`.** The filing is the sixth of eight parts of one roadmap. Part I's brief (its C3)
fixes the eight parts, and this filing's description of the family agrees with them. Part IV builds
the randomized threshold sweep, its outputs and the first-order inequality; Part V reads an output
through cut maps into a common object and bounds the signals by refunds at one prime and through a
pool. This part puts those two together:
- for two cards of a sweep, one tall over the other, the two signals between them pay for a
  symmetric profile and a prize (the round trip), and at a link the shortfall is a finite multiple of
  the link's tolerance (the gain);
- summed along a complete pattern of links (a ridge), the first-order inequality of Part IV becomes
  the cash-out, in the residue field and in values;
- it supplies legal outputs for families of targets, rounding of targets, the high pool map as an
  approximate isometry at deep links, and lower bounds of the prize through tethers;
- from one sweep on three cards it proves the family's first headline, the joint optimum for one high
  and two low slots (stated in 5.10, proved in 5.11(d)).

Parts VII and VIII and SimultaneousVerticalRestrictionPartIII and PartIV read these by their filed
ids. The part cites Parts I–V by id and restates none of their objects; no earlier part cites it, so
supply runs one way.

**No merge, not a duplicate** (report §§2–3).
- *Same family.* Parts VII and VIII cite this part by filed ids and list its objects as this part's
  (whole and tall cards, prizes, err, short, rate, hp, ridges, loss, stash, act, stip, ct_i, tc_T,
  tw_d, spend, purse, winter, summer, rounding, deep links, affordable flags, tethers). Parts I–V list
  it only as a consumer. Part V 3.6 also bounds a quantity (the polarization price of two templates)
  by two signals; that is another statement about other objects, cited by neither part, and stays
  Part V's.
- *SimultaneousVerticalRestrictionPartIII* (#46491) forms the trio τ_p of a pair of low slots and
  takes the responses of 5.10 for its runs (its §§9–10); PartIV (#46554) assumes the joint optimum.
  Both cite this part (RFL VI §§10, 11(d)) and restate nothing of it: consumers.
- *Homonyms, not overlaps.* A *tether* of SimultaneousVerticalRestriction (its 2.13, an automorphism
  tied to a cab; its brief records the clash) and of FrobeniusShearsOnGridsPartII (Crystal/Lift) is
  another object. A *trio* is also three commands (ActivationOfProjectedProductsPartIV 2.4), a matrix
  triple (CalibrationOfShiftedHeightPartII §4, Pas/Cockpit/Trio) and a gate triple
  (PressureLawsAndTaggedPacketsPartVIII, Gate/Triform). "Cash-out script" (SimultaneousArithmeticRealizationPartIII
  1.3), "affordable at budget b" (ArithmeticTensorPricesPartII) and the folders AX/Relay and
  Shuttle/Relay of other packages are unrelated.
- *No roadmap, pull request, board package or library* has whole or tall cards, the round-trip
  inequality, marginal cut maps, the prize, the tolerance of a link with the gain, ridges, the
  cash-out, deep links, affordable flags, tethers, trios, responses or the joint optimum. No other
  package restates a file of SQ/Relay, SQ/Trio or SQ/VF. The pinned libraries have the Mathlib
  instances the filing names and Reshetnyak's quadruple inequality (compared, C9); nothing else.

## Corrections and conventions (binding)

- **C1. Section ids.** The family convention (Part I's brief, C1; Parts II–V, C1) is "item L.k =
  filed §k, clause letters and numbers kept". Five layers, named by their mathematics:
  - Layer 1, two cards of a sweep and a link: 1.1 (filed §1, whole and tall cards, the two strips),
    1.2 (§2, the round trip and the prize), 1.3 (§3, the tolerance of a link, the margins, the gain).
  - Layer 2, ridges and the cash-out: 2.4 (§4, ridges), 2.5 (§5, cone relations, values, the
    objective of a team, the cash-out).
  - Layer 3, targets: 3.6 (§6, outputs for legal families of targets), 3.7 (§7, rounding a target;
    moderation at a lower scale).
  - Layer 4, deep links and tethers: 4.8 (§8), 4.9 (§9).
  - Layer 5, the joint optimum: 5.10 (§10, trios, responses, the statement), 5.11 (§11, the sweep of
    a trio and the proof).
  - So filed §1(d) is 1.1(d), §3(c)(2) is 1.3(c)(2), §5(f) is 2.5(f), §7(c) is 3.7(c), §9(b) is
    4.9(b) and §11(d) is 5.11(d). Four consumers cite these ids (Consumers); renumbering would break
    them. The Summary carries the table filed → id once.
  - New ids collide with none: G2 is the new clause 3.7(e). G1 lives in Conventions.
  - Dependencies (the order is forced where an arrow exists): 1.2 uses 1.1; 1.3 uses 1.1–1.2; 2.4
    uses 1.3; 2.5 uses 1.3 and 2.4; 3.6 and 3.7 use nothing of this part; 4.8 uses 1.3 and 3.7;
    4.9 uses 1.2, 1.3 and 4.8; 5.10 uses nothing of this part; 5.11 uses 1.1, 1.3, 2.4, 2.5, 3.6
    and 5.10.
- **C2. Supplier ids.** Write `Supplier L.k(x)` where the filing has `Supplier §k(x)`. Every id below
  was read at its owner (report §4); the right column is what this part uses.

  | Filed | Id to write | Content used |
  | --- | --- | --- |
  | HLC I §8(b), §§9, 10 | HyperfiniteLengthCategories 3.8(b), 4.9, 4.10 | testable types (the one-point type, exponent 0); plots, legal maps |
  | HLC II §§1, 2, 6, 6(a), (b), 7(c), 8(e), 11(e) | HyperfiniteLengthCategoriesPartII 1.1, 1.2, 2.6, 2.6(a), (b), 2.7(c), 3.8(e), 4.11(e) | ≼, ≺, ≤ₐ, =ₐ (1.1(a) defines ≺ as the failure of the reverse ≼); moderate, tiny; R_G, val, res; legality; legal extrema; residue integrals |
  | HLC III §§8, 9 | HyperfiniteLengthCategoriesPartIII 2.8, 3.9, and 3.14(b) for leak of subobjects | leakage, dim; D(U, V) of subobjects is 3.14(b) (HLC III has no 3.8) |
  | HLC IV §§2, 3, 4, 5(b), 7, 12 | HyperfiniteLengthCategoriesPartIV 1.2, 1.3(a), 1.4, 2.5(b), 2.7, 4.12(a) | flags, cuts, boxes; ⊓, ⊔, cut maps; shift; the window measure; tr, over; fits m |
  | HLC VI §§5(c, d), 6(a), 6(b), 10, 10(a, c) | HyperfiniteLengthCategoriesPartVI 2.5(c), (d), 2.6(a), 2.6(b), 3.10, 3.10(a)–(c) | trace and owe under shifts; the shifted metric identity; the four-point estimate; volume unit, unit view, weight, nd, nd₁, nowe, nnorm, ntr. The filed "§10(a,c) at zero" is 3.10(a)–(c): owe(X, Y, 0) = over(X, Y) is 3.10(b) |
  | EGF I §10(c) | ExtractionOfGaussianFlags 3.10(c) | picks and rounding on a grain |
  | RSI I §7(b), §12(c); "C compact" | RestrictionToSynchronizedIntervals 3.7(b), 4.12(c); 3.7(a) | repair on a grain; stations; "compact" is the library's word for full stock (Part I's C4) |
  | RSS I §§5, 5(b), 6, 6(a), (b) | RestrictionSpacesOfStations 1.5, 1.5(b), 1.6, 1.6(a), (b) | internal primes, num, log; slots, bands, t_s, ℓ_s, μ_s, ν_s, good at g, apart |
  | RSS II §4 | RestrictionSpacesOfStationsPartII 1.4 | X(s) |
  | HPS I §1(c) | HorizontalLengthAndPrimeStencils 1.1(c) | the side lo, ℓ, N, the error E, stencils |
  | HPS II §1(a), §1(a)(1) | HorizontalLengthAndPrimeStencilsPartII 1.1, 1.1(1) | lens crossings; the readings |
  | IWC I §1(b), §12, §13(c) | InternalWeakCurves 1.1(b), 3.12, 3.13(c) | stop, pass; refunds and rebates; the rebate bound at fast with degrees moderate at r |
  | InternalWeakCurvesPartII §12 | InternalWeakCurvesPartII 2.12 | the graded curve of a station |
  | SpecializationToCommonQuotients §2(a, c) | SpecializationToCommonQuotients 2.2(a), (c) | correction keeps scales and grading |
  | SCQ II §1(a), (d), (e), (f); §2(b), (f); §3 (ii), (iii); §4(a)–(d); §5(a)(iii), (b)(iii) | SpecializationToCommonQuotientsPartII 1.1, 1.4, 1.5, 1.6; 2.2, 2.6; 3.1(ii), (iii); 4.1–4.4; 5.1(iii), 5.2(iii) | setups; coat; tax′; finite types and combined legal choices; roof(k), paying primes, body(s, x); Passage and its consequences; paid, depicts, Soundness, clean, debt, Tight; regular and clean pass to a larger constant; paid U are stable, U ⊓ V and U ⊔ V paid |
  | SCQ III §4(b); SCQ IV §6(b) | SpecializationToCommonQuotientsPartIII 4.2; SpecializationToCommonQuotientsPartIV 6.2 | named only: where Soundness and Tight are proved |
  | RankAndOrderOfVanishing §5 | RankAndOrderOfVanishing 4.1 | P(1/2), carried by setups (C3) |
  | Part I §§1(b)(3), 2, 2(a), 2(b)(1), 6, 6(3), 8(a), (c), (d)(3), 9(a)–(c), 10, 11(a), (b)(1), 12, 12(c)(1), 14(a), (a)(1), (b), 15(c), 16(a), (b)(2), (4), (c)(1), 17(a)(4), (b), 18(a)–(c) | InterpolationByReferenceFlags 1.1(b)(3), 1.2, 1.2(a), 1.2(b)(1), 2.6, 2.6(3), 2.8(a), (c), (d)(3), 3.9(a)–(c), 3.10, 3.11(a), (b)(1), 3.12, 3.12(c)(1), 3.14(a), (a)(1), (b), 4.15(c), 4.16(a), (b)(2), (4), (c)(1), 4.17(a)(4), (b), 4.18(a)–(c) | comparison in R_G; dg and its windows; interleaving; weave, weavability, the weave bound; nd laws; equimeasurable flags; energy, hEnergy, height, deficit, paid, fixed, clean, portraits; units, ticks, pitch, grid, paid flags on grains; pool crossings; pool, poolLow, poolHigh, depthRatio; leak constants; lengths on the pool and rebates |
  | Part II §6(a) | InterpolationByReferenceFlagsPartII 3.6(a) | games: one card per group and side (sides are Boolean), cards of different groups on apart slots |
  | Part III §§1(b)(1), 1(c)(1), (3), 2, 2(a), 3(d), (e), 4(b), (c), 5(b)(2)–(4), (e), (f)(2), (g), (j) | InterpolationByReferenceFlagsPartIII 1.1(b)(1), 1.1(c)(1), (3), 1.2, 1.2(a), 2.3(d), (e), 3.4(b), (c), 3.5(b)(2)–(4), (e), (f)(2), (g), (j) | uniform grains and passing between them; windows, ∫ of a constant; ∫ dim = tr − res a·dim V, ∫ leak = over; Huber as a full square, the window integral of nowe; clamp, splitting, scatter, the four-point estimate in values |
  | Part IV §§1, 1(b), (d), (e), 3(b), 5, 5(b), 6, 6(b)(2), (c), (d), 8, 9, 9(c), (d), 10, 11, 11(a), 12, 12(a), (b), 13(b), (c) | InterpolationByReferenceFlagsPartIV 1.1, 1.1(b), (d), (e), 2.3(b), 2.5, 2.5(b), 2.6, 2.6(b)(2), (c), (d), 3.8, 3.9, 3.9(c), (d), 3.10, 4.11, 4.11(a), 4.12, 4.12(a), (b), 4.13(b), (c) | sweeps and residues; C_q; legal sheets and outputs; clean Z, answers, portraits; web_i; teams, obj_T, optimality; hor_i; fl_i, rep_i, vert_i, exp_i; sl_q, joint, pair_d, al(d); selection; the first-order inequality |
  | Part V §§3, 4, 4(b), (c), 5, 5(a, b), (c), (d), 9, 9(b), (c) | InterpolationByReferenceFlagsPartV 2.3, 2.4, 2.4(b), (c), 3.5, 3.5(a), (b), (c), (d), 5.9, 5.9(b), (c) | fund_i; frames, probes, pg, sg, boxes and payment; links, down, up and their sums; pool(i, j), poolH, poolL and the two inequalities through a pool |

  - *Citation forms at the time of triage.* Five suppliers have open pull requests and are cited
    signed: RankAndOrderOfVanishing (#7620), RestrictionSpacesOfStations (#9131), its PartII (#9230),
    ExtractionOfGaussianFlags (#9330) and RestrictionToSynchronizedIntervals (#9486). The others are
    board-only (the HLC parts are in ORDER.txt; HPS I–II, IWC I–II, SCQ I–IV and Parts I–V are not).
    They take the form the section check accepts for board-only suppliers when the design is
    written (the bare form, or a needs line naming them without ids with the ids signed in the
    layer's Dependencies paragraph, as the family's packages do). Re-check at design time and sign a
    name as soon as it has a pull request.
  - Part IV's ids are those of its brief on the board (commit d8a61e7). Part V's are those of its
    submitted brief (#47963, its C1); if the merged brief numbers differently, follow it (R2).
- **C3. The estimate P is RankAndOrderOfVanishing 4.1, P(1/2), not "§5".** As in the briefs of Parts
  I, II, IV and V and of SCQ II: at the head of #7620, RankAndOrderOfVanishing 4.1 defines P(σ) and
  the fixture's field is P(1/2). The filed "§5" is another statement. The Conventions say once that
  every setup carries P(1/2) (SpecializationToCommonQuotientsPartII 1.1) and that a pool crossing
  carries its own (Part I 4.15(c)); no statement of this part names it, and none of the fourteen
  library files uses it (G1).
- **C4. Statuses.** Keep the filed statuses and write their meanings once in the Conventions.
  - 1.1: definitions; T1; given Soundness from (a). 1.2: definitions; T1; Soundness except for the
    definition of marginality, also Tight in (a). 1.3: definitions; T1; the high margin, the
    shortage and (b) given Soundness; (c), (d) given Soundness and Tight; the rest of (a) no class.
  - 2.4: definitions; T1; Soundness through (b) except win; (c) also Tight. 2.5: definitions; (a)
    an instance with T1 checks; T1 (b)–(f); (e) given Soundness; (d), (f) given Soundness and Tight.
  - 3.6: T1; (b), (c) given Soundness. 3.7: T1 (a)–(c); (d) an instance; (a), (d) given Soundness.
  - 4.8: definitions; T1; (b)–(d) given Soundness. 4.9: definition; T1, given Soundness.
  - 5.10: definitions and a statement, no class. 5.11: definition; T1; (b)–(d) given Soundness and
    Tight.
  - "Given Soundness", "given Tight": SpecializationToCommonQuotientsPartII 4.2, resp. 4.4, is a
    hypothesis. Name SpecializationToCommonQuotientsPartIII 4.2 and SpecializationToCommonQuotientsPartIV
    6.2 (where they are proved) only in the Summary and the Conventions, never on a needs line.
  - A cited statement keeps its owner's status. Several routes rest on T2 statements of suppliers
    (Part I 3.9(a), (b), 3.11, 3.12, 4.16–4.18; SCQ II 5.2(iii)); say so where they enter (R4).
- **C5. Locators.**
  - M1 (manifest key OAI26BSD) is cited by printed number and printed page. Printed pages equal page
    positions (running heads read on pp. 310, 315, 431, 435 and 445–450):
    - Theorem 4.14, p. 123 (named in 3.7's and 5.11's Relations);
    - §5.1.2.5: the monotone rounding by a uniform threshold common to all scores, p. 310 (Relation
      of 3.7); "Choosing one sample for all remote slots", pp. 313–314 (Relation of 5.11);
    - Definition 7.11 (the averaged offset integral, divided by 2r), p. 431, and Theorem 7.12, p. 432
      (Relation of 1.2);
    - Definition 7.16 and the three sweeps that follow it, p. 435 (Relation of 5.11);
    - Definition 7.23, p. 445, and §7.4.6 (modularity and the projection onto the disjoint source
      pieces), pp. 445–446 (Relation of 2.4);
    - §7.4.7 (the combined anchor mass m∗ = μ_i·ν_a and the passage to stars), pp. 447–448
      (Relation of 4.8);
    - §7.4.8, pp. 448–450: the three squares, pp. 448–449 (Relation of 1.2); the sum before positive
      parts and the passage to (7.4), pp. 448–450 (Relation of 2.4); the paragraph "The unshifted
      squares", p. 449 (Relation of 4.9).
    The filed "l." numbers are lines of the filer's own text and never appear in the roadmap.
  - The library (key OAI26lib, openai/math at commit 25d68c0) is cited by folder, file and
    declaration name, never by line, unbackticked so the gate does not read them as pinned names.
    The names, file by file (folder RC/SQ unless said):
    - Relay/Height: Whole, Tall, A₀, A₀_ok, wall_le, r_le, answer_inside, reply_eq, reply_wide,
      floor_wide, floor_probe, now (private; the lemma nowe = over/u), backward, bStrip,
      forward_strip (private), pendulum (pend), forward;
    - Relay/Roundtrip: Marginal, profile (prof), profile_symm, prize, drift, deltaN, offsetCost and
      inequality (private), drift_bound, roundtrip, prize_bound;
    - Relay/Margin: err, err_eq, tolerance (tol), normal (private), width, Link.tolerance_ok,
      tol_live, reads, logs, distortion, unit, volume, margin (private), marginal_low, marginal_high;
    - Relay/Gain: shortage (short), web_whole, reply_d₁, whole_difference, diff, net and compound
      (private), highPrize (hp), lowPrize (lp), high_gain, low_gain;
    - Relay/Ridge: Ridge (cover, link, co), hi, lo, hi_inj, lo_inj, split, north, south, win, loss,
      bridge and trace (private), stash, cover_bridge (private), euler;
    - Relay/Open: SumPlus.cone with the two scoped instances (the relations of RankCircuits/Tally/Cone:
      ConeRel, PlusBound, TotLittle), activation (act), rate, active_ok, rate_ok, stipend (stip),
      slack_eq, cap_eq, costTerm (ct_i), fullTerm, totalCost (tc_T), objective_eq, wins, twine
      (tw_d), twine_eq, twine_bound, spend, spend_eq, purse, winter, summer, the three comparisons
      (two private), cashout, winter_bound, summer_bound, high_short, low_short;
    - Relay/Family: pitchRail, pitchRail_grid, apart_cross, family, one_run;
    - Relay/Bound: body_volume_mod, body_positive, degree_positive, energy_lower, energy_degree,
      horiz_degree, round, paid_face;
    - Relay/Deep: DeepLink, Affordable, tiny_tol, huge, length, rebate and cut ((c), private),
      bill_mod, match_zero and shift (private), nowe, nd, square;
    - Relay/Lip: low_nd (private), Tether, match_gap (private), pendulum_bound, prize_polar,
      prize_anchor;
    - Trio: Trio (sixteen fields), pH, pL, grid, both, C, error (err_τ), through (thr_i), objective
      (ob), Target, Team, Response, the class VFSweep (the joint optimum);
    - VF/Pile: pile, high, low, fan, game (q_τ), ridge, whole, tall, activation_high,
      activation_low, two_sum, pile_sum, plume, plume_ok, cap_bound, target_on, public_on;
    - VF/Account: stipend_bound, winter_bound, summer_bound, loss_bound (private), tickets, account,
      ticket_eq (private), purse_eq;
    - VF/Close: bundle, cost_eq and team_bundle (private), response, vfSweep.
    The README uses the filed words and gives the Lean names only in locators. 4.8(c) is private in
    the Lean and is stated here as a numbered result, as filed.
- **C6. One symbol, one meaning.** Keep the filing's Notation and its fixed words, write them once in
  Conventions, and settle these collisions:
  - *err.* err(i, j) (1.3, the error E of the side lo, HorizontalLengthAndPrimeStencils 1.1(c)) is not
    Part V 3.6's template error err(d; a, R), and neither is the allowance err_τ of 5.10. Write
    "err(i, j)", "the template error of Part V 3.6" and "the allowance err_τ".
  - *prize* (1.2) is not Part V 3.6's polarization price nor Part IV 3.7's price_t.
  - *loss.* loss(d; P) (2.4) is not Part V 4.7's loss(d; a) nor SCQ II 4.3's loss(b, Z). *stash(Π)*
    (2.4) is not the Lean name stash of Part V's Carriage. Give each its section.
  - *act.* act_i = 2·alpha_i·radius_i (2.5(b)) and act_H, act_i of a trio (5.10) are not Part II
    3.6(b)'s set act(d) of cards active at d. Write "the activation act_i".
  - *rate.* rate(i, j) (1.3(d)) is not the rate grid and rate(s) of HorizontalLengthAndPrimeStencils
    2.2 and Part I 2.8, nor Part VII's rate of an arc.
  - *C.* C_τ (5.10) is not Part IV's C_q (1.1(e)), Part I's clean constant C₀, nor the length
    categories C, C′. In 4.9's route the filing writes C = rep_i(d_i): use another letter.
  - *tether, trio, ridge, team, response, target.* Tethers and trios are this part's words (homonyms
    above). "Team" and "target" (of a trio, 5.10) are not Part IV 3.9's teams nor Part IV 2.3's
    targets T_i of a sheet; "target of τ at s" always carries τ.
  - *Letters.* A is the sweep's half-width, a trio's A and an arena; H is a trio's high slot, a type
    of a ridge, Part IV's centre tilt and the length category of a station; L is a low slot, a type
    of a ridge and poolL in 4.9; P is a map H × L → R_G, a flag of a team, P(1/2) and the pool in
    4.8; F is poolH in 4.8–4.9 and the grains F_i; X is an object of C′ in 1.1–1.2 and a flag in
    4.9; e is a draw, the gap of a tether and the error of 1.2(a); d is a family of draws and the
    degree d(b; U); m is a scale and μ_i·ν_j in 1.3's route; s is a slot and the signals s₁, s₂;
    τ is a trio and tol(i, j) in 1.3's route; c is a ridge's bijection and the constant of 5.10(4);
    u is an output and the volume units; B is a testable type and the bound in 1.2's route. Fix each
    once by section.
- **C7. Instances and recalls are cited, not restated.**
  - 2.4's opening identity Σ_I f = Σ_a f(hi a) + Σ_b f(lo b) is Mathlib `Equiv.sum_comp` with
    `Fintype.sum_sum_type` for the bijection H ⊕ L ≃ I, and injectivity of hi, lo is
    `Equiv.injective` composed with `Sum.inl_injective`, `Sum.inr_injective`.
  - 2.5(a)'s finite sums are Mathlib `Finset.sum_induction` for the pairs (x_i, y_i) in K × K
    (equivalently `AddSubmonoid.sum_mem` for the graph). The two claims that ≼₊ and the relation
    "(x = 0 or x ≺_t y) with y ≥ 0" are cone relations are this part's, proved from
    HyperfiniteLengthCategoriesPartII 1.1; state them in an ordered field (C10).
  - The lemma of 1.1's route, nowe(F, Y, −res c) = over(F, shift(Y, c))/u, is a recall of
    HyperfiniteLengthCategoriesPartVI 3.10(b), (c) with its 2.5(d).
  - 3.7(d) is the instance of Part I 3.14(b) for the grain F_i; 4.9 uses the four-point estimate of
    Part III 3.5(j) (HyperfiniteLengthCategoriesPartVI 2.6(b)), not restated.
- **C8. Owners by id; later parts and end goals out of Scope and Needs.**
  - Cite each notion at its owner's id (C2), never through the filing's "Owned elsewhere" paragraph.
    Where the filing cites a whole section (Part I §§9, 12, 17, 18; Part III §§2, 4, 5; Part IV §§1,
    6, 11; Part V §4; SCQ II §3), write the clauses used.
  - Name these only in the Summary, the Conventions and Downstream consumers: SCQ III 4.2 and SCQ IV
    6.2; Parts VII and VIII; SimultaneousVerticalRestrictionPartIII and PartIV; the end goals
    ZerosOfEllipticLFunctions and RankAndOrderOfVanishing's joint statements.
- **C9. Relations stay comparisons.** The filed Relation and Classification paragraphs compare with
  M1 in the author's words, with the locators of C5. Those of 1.2, 2.4, 3.7, 4.8, 4.9 and 5.11 check
  out against this edition (report §6). Also comparisons, cited by name, no identification asserted:
  - Tau Ceti `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le` (Reshetnyak's quadruple inequality in a
    CAT(0) space, `TauCeti/Topology/MetricSpace/CATZero.lean`), with 4.9's four-point steps;
  - Mathlib `PointedCone` (`Mathlib/Geometry/Convex/Cone/Pointed.lean`): over an ordered field the
    cone relations of 2.5(a) are exactly the relations whose graph is a pointed cone of K × K. This
    needs `IsOrderedRing`; the definition of a cone relation itself asks only a field with a linear
    order, as filed and as in the Lean.
  - Mathlib `posPart_def` (the additive form of `oneLePart_def`) for the positive part in 1.3.
- **C10. Suggested.lean.** The carriers of 1.1–5.11 (ℝˢ, R_G and scales, length categories, flags,
  stations, slots, setups, sweeps, outputs, pools, trios) are board definitions, not in the pinned
  Mathlib or Tau Ceti, so those statements, the joint optimum included, cannot be stated at the
  pins; the module docstring says so. What can be stated is 2.5(a):
  - a cone relation on a field with a linear order, and finite sums along it;
  - with HyperfiniteLengthCategoriesPartII 1.1(a)'s ≼_t and ≺_t as simple local definitions in a
    linearly ordered field (s_t = max(2, |t|); x ≺_t y meaning that y ≼_t x fails), the two cone
    relations of the filing;
  - optionally the comparison with `PointedCone` (C9).
  Import only the Mathlib modules these need; no Tau Ceti import, no sorry'd data, no `set_option`.
  The split identity of 2.4 is a Mathlib instance (C7) and is not restated.
- **C11. The joint optimum is a statement first, a theorem second.** 5.10 defines the statement (in
  the Lean the class VFSweep with one field) for every station, setup, trio, testable internal type
  of the lowest universe and legal families of flags; 5.11(d) proves it given Soundness and Tight.
  Write 5.10's Statement as a named proposition and 5.11(d) as "Soundness and Tight imply it", so
  that SimultaneousVerticalRestrictionPartIII and PartIV can assume the proposition (as they do) or
  cite 5.11(d). Keep the filed Check of 5.10 (nothing is claimed at a b where a flag is not a
  target; err_τ does not depend on b).

## Scope

**What this part owns.** Five layers as filed (C1).
1. *Two cards of a sweep and a link* (1.1–1.3).
   - 1.1: whole cards, a card tall over another; pend(d; R, S); (a) boxes of answers, floors and
     replies, rep = ans at a whole card; (b) the floor of the tall card below every probe of the other
     and the pointwise backward bound; (c) the window integral of an answer against its own probes;
     (d) the forward bound through the frames of the tall card.
   - 1.2: Δ-marginal cut maps, the profile prof_d(i, j) (symmetric), the prize; (a) the round-trip
     inequality with an error e ≼ Δ·A₀²; (b) prize ≼ A₀².
   - 1.3: err(i, j) and tol(i, j); (a) the width of a slot, readings, log p moderate, tolerance and
     distortion bounds at a link, weight and volume of the pool, marginality of poolL and (given
     Soundness) of poolH; the shortage, hp and lp; (b) nd₁(rep, T) ≤ r, hor at a whole card and
     |hor − vert|; (c) the gain at a link, for hp and for lp; (d) the same in values with rate(i, j).
2. *Ridges and the cash-out* (2.4–2.5).
   - 2.4: ridges (three fields), hi and lo injective, the split of a finite sum; north, south, bridge,
     win, loss, stash; (a) al(d) = north + bridge + south; (b) the credits pay bridge, win and stash up
     to the loss; (c) the first-order inequality along a ridge.
   - 2.5: (a) cone relations and finite sums; (b) act_i, stip_i, val sl_q and C_q in values;
     (c) ct_i, tc_T and val obj_T; (d) optimality of an output in values; (e) tw_d, spend, purse,
     winter, summer, their comparisons and bounds; (f) the cash-out.
3. *Targets* (3.6–3.7).
   - 3.6: (a) grid(A) as a uniform grain; apartness from a pool crossing; (b) legal outputs with
     selected draws for a legal family of targets, off-grid coordinates repaired; (c) one output.
   - 3.7: (a) moderation at a lower scale of vol body(s, 0), of positive parts of degrees and of the
     negative part of energy; (b) energy and hEnergy against −dg in values; (c) rounding a target to
     F_i without raising either energy; (d) paid flags on F_i; (e) G2.
4. *Deep links and tethers* (4.8–4.9).
   - 4.8: deep links (five fields), affordable flags (three fields); (a) tol and 1/val u_P tiny at m;
     (b) normalised dimensions under poolH; (c) the two-sided bound of the change of normalised
     leakage; (d) poolH an isometry for nowe and nd on affordable flags, up to m-tiny errors.
   - 4.9: tethers (five fields); (a) the pendulum term transferred from the pool; (b), (c) the two
     bounds of the high prize.
5. *The joint optimum* (5.10–5.11).
   - 5.10: trios (sixteen fields), act_H, act_i, C_τ, err_τ, thr_i, ob; targets and teams of a trio;
     responses (1)–(4); the statement of the joint optimum (C11).
   - 5.11: the sweep q_τ on the cards high, low 0, low 1; (a) q_τ is a sweep, the identity a ridge,
     every card whole and high tall over the lows, C_(q_τ) ≤ C_τ, grids; (b) the account; (c) the
     response of a paid output; (d) the joint optimum, given Soundness and Tight.

**What this part does not own.**

| Owner | What it owns | Used here |
| --- | --- | --- |
| HyperfiniteLengthCategories I–IV, VI | testable types, legality; orders of magnitude, R_G, residue integrals; leakage; flags, cut maps, shift, tr, over; arenas, the four-point estimate, unit points | cited |
| ExtractionOfGaussianFlags 3.10; RestrictionToSynchronizedIntervals 3.7, 4.12 | picks and rounding; repair, full stock, stations | cited |
| RestrictionSpacesOfStations and PartII; HorizontalLengthAndPrimeStencils and PartII | primes, slots, X(s); the side lo and its error, lens crossings, readings | cited |
| InternalWeakCurves and PartII; SpecializationToCommonQuotients I–II | stop, pass, rebates, grading; setups, bodies, paid and clean cuts, Passage, Soundness, Tight | cited |
| Part I | dg, interleaving, weave, the canvas, grids, pools and their maps | cited |
| Part II | games | cited |
| Part III | grains, windows, threshold integrals, Huber, clamp, the four-point estimate in values | cited |
| Part IV | sweeps, outputs, answers, teams, the first-order inequality | cited |
| Part V | refunds, frames, probes, signals, links, the inequalities through a pool | cited |
| SCQ III 4.2, SCQ IV 6.2 | proofs of Soundness and Tight | named only |
| Parts VII–VIII | the interpolation theorem | not used |

## Final targets

**Filed targets** (C1 ids, C4 statuses). Each restates the declarations its filed Source line names
(C5). The filed text states them in full; the table recalls them.

| Id | Content | Status |
| --- | --- | --- |
| 1.1 | Whole: stop + wall_i ≤ radius_i; j tall over i: j whole and wall_i + radius_i + wall_j ≤ radius_j; wall_i ≤ A, r_i ≤ A₀, A live with val A₀ =ₐ A; pend; (a) boxes, rep_i(e) = ans_i(e) at whole i; (b) S(fl_j) ≤ R(pb_i(e, h)) and ntr S(ans_j(d_j)) − ntr R(pb_i(d_i, h)) ≤ pg_h(d; S, R)/u_X; (c) ∫_i (ntr ans_i − ntr pb_i(h)) dh = nd(rep_i, T_i)²/2 + r_i·nd₁(ans_i, rep_i) + r_i·(ntr ans_i − ntr T_i) + r_i²/2; (d) pend + r_i·(ntr R(T_i) − ntr S(T_j)) − r_i²/2 + r_j·(ntr R(rep_i) − ntr R(T_i) + r_i) ≤ sg(d; R, S)/u_X, unit view of X of weight 1 | definitions; T1; given Soundness from (a) |
| 1.2 | Marginal; prof_d(i, j) symmetric; prize; (a) given Tight, paid u, j tall over i, weight 1, Δ live, R, S Δ-marginal: some e ≼ Δ·A₀² with prof + prize ≤ (sg(d; R, S) + sg(d; S, R))/u_X + e; (b) prize ≼ A₀² | definitions; T1; Soundness except marginality, Tight in (a) |
| 1.3 | err, tol; (a) b_s/a_s − 1 ≼ ℓ_s, readings at f, log p f-moderate, at a link err and tol live, err ≺ 1, val tol =ₐ err, res(b/a) − 1 ≼ tol, weight 1, u_pool − μ_i·ν_j ≼ μ_i·ν_j·tol, poolL tol-marginal, poolH tol-marginal given Soundness; short, hp, lp; (b) nd₁(rep_i, T_i) ≤ r_i, hor_j at whole j, abs(hor_j − vert_j) ≤ (res(b/a) − 1)·r_j; (c) paid u, link (i, j): (1) j tall over i: short(hp) ≼ joint·tol·A₀²; (2) j whole, i tall over j: short(lp) ≼ joint·tol·A₀²; (d) val short ≼₊ rate·err·A² | definitions; T1; as in C4 |
| 2.4 | ridges, split; north, south, bridge, win, loss, stash; (a) al(d) = north + bridge + south; (b) bridge + win + stash ≤ Σ_i α_i·credit_i + loss for Π of paying primes with num(p) ≼ 1; (c) κ·deficit(Z) + Σ_i α_i·exp_i(d_i) + win + stash ≤ₐ_g sl_q + north + south + loss | definitions; T1; (c) given Soundness and Tight |
| 2.5 | (a) cone relations, sums, the two instances; (b) val sl_q =ₐ Σ stip_i, C_q in values; (c) ct_i, tc_T, val obj_T =ₐ tc_T; (d) tc_T(Z, answers) + kappa·val x·val nowe(P, Z, −x) ≤ₐ_g tc_T(P, Y); (e) tw_d, spend, purse, winter, summer, comparisons, bounds; (f) spend + purse + val stash ≤ₐ_g Σ stip_i + winter + summer + val loss | definitions; instance (a); T1; (d), (f) given Soundness and Tight |
| 3.6 | (a) grid(A) is a uniform grain of step pitch(A); a pool crossing gives b_L ≤ a_H and apartness; (b) legal (u_b), (d_b) with d_b selected and targets T_(b,i) where these lie on F_i; (c) one output with targets on the F_i | T1; (b), (c) given Soundness |
| 3.7 | (a) m ≤ f, s good at m: moderation at m; (b) μ_s·val energy =ₐ −val dg and ν_s·val hEnergy =ₐ −val dg; (c) rounding: T on F_i, η-interleaved with Y, energies not larger; (d) Y on F_i with dg f-moderate is paid | T1 (a)–(c); (d) instance; (a), (d) given Soundness |
| 4.8 | deep links, affordable flags; (a) tol, 1/val u_P m-tiny; (b) val(dim F(U)/u_P) =ₐ_m val(dim U/u_X(s_i)); (c) 0 ≤ₐ_m D ≤ₐ_m val(−(d(b_i; U) + d(b_i; V))/u_P); (d) nowe and nd of F-images =ₐ at res v(m), squares =ₐ_m | definitions; T1; (b)–(d) given Soundness |
| 4.9 | tethers; for a tether (X, Y, e), radius_i m-moderate, T_i and rep_i affordable: (a) (val nd(rep_i, X)² − val nd(T_i, X)²)/2 ≤ₐ_m val pend(d; F, L) + radius_i·2e; (b) the same with val hp; (c) 0 ≤ₐ_m val hp + radius_i·2e + radius_i·val nd(ans_i, X) | definition; T1, given Soundness |
| 5.10 | trios; act_H, act_i, C_τ, err_τ, thr_i, ob; targets, teams, responses (1)–(4); the statement of the joint optimum | definitions; a statement (C11) |
| 5.11 | q_τ; (a) its properties; (b) some c with 0 ≤ c ≼ 1 and spend + purse ≤ₐ_g c·err_τ, and the formula of purse; (c) (Z, ans_high, a_0, a_1) is a response to the targets of u; (d) the joint optimum | definition; T1; (b)–(d) given Soundness and Tight |

**Headline.** 5.11(d), the joint optimum: given Soundness and Tight, the statement of 5.10 holds. It
is the family's first headline (the interpolation theorem is Part VII's statement, Part VIII's
proof).

**New general targets** (fresh ids, C1; each T1 by the route named, which uses nothing more).

- **G1 (bare setups; Conventions, beside every filed statement).** As in Parts IV (its G1) and V (its
  G2) and SpecializationToCommonQuotientsPartII (its G1).
  - A *bare setup* is a setup without the field P(1/2) (SpecializationToCommonQuotientsPartII G1);
    Part IV's brief defines sweeps over bare setups.
  - Every statement of this part that uses neither Soundness nor Tight holds for every sweep of a bare
    setup, with the filed route; the filed form follows by forgetting P(1/2). These are: the
    definitions and the opening bounds of 1.1; the definitions of marginality and of prof in 1.2;
    err, tol and 1.3(a) except the high margin; the definition of a ridge, the split and win in 2.4;
    2.5(a) (no setup at all), (b), (c) and the comparison of win with purse; 3.6(a); 3.7(b), (c);
    the definitions of 4.8 and 4.8(a); 5.10 entire (a trio of a bare setup); the definition of q_τ
    and 5.11(a).
  - A link keeps P(1/2) through its pool crossing (Part I 4.15(c)), which carries its own copy; G1
    removes only the setup's field. The "given Soundness" and "given Tight" statements, and the
    joint optimum, keep the filed hypotheses.
  - Evidence: none of the fourteen files names the estimate or the fixture's field; Soundness and
    Tight enter as class variables.
  - Why: the library must not carry a hypothesis of the strength of the Riemann hypothesis on
    statements that do not use it.
- **G2 (rounding to any uniform grain; 3.7(e)).**
  - *Statement.* Let k be a setup (bare allowed), s a slot good at g, η > 0 and a ≤ b with a, b
    multiples of η, all moderate at G, F the uniform grain of step η on [a, b] (Part III 1.1(b)), and
    Y a flag on X(s) within [a, b]. Then some flag T on X(s) lies on F, is η-interleaved with Y, and
    has energy(s, T) ≤ energy(s, Y) and hEnergy(s, T) ≤ hEnergy(s, Y). The design writes the
    hypotheses on F and η exactly as ExtractionOfGaussianFlags 3.10(c) asks of the grain.
  - *Route* (T1; the filed route of 3.7(c)). Among the picks of F take one minimising
    −d(body(s, 0); Y_t) on each cell (ExtractionOfGaussianFlags 3.10(c), the legal negative degree of
    Part I 1.2(a)); its rounding T lies on F and has −dg(T) ≤ −dg(Y); the cells have width η, so
    shift(Y, −η) ≤ T ≤ shift(Y, η), which is η-interleaving (Part I 2.6); divide by res μ_s > 0 and
    res ν_s > 0.
  - *Instance.* The filed 3.7(c) is the case F = F_i, the grain of step η_q on [−wall_i, wall_i], s =
    s_i (Part IV 1.1(a)).
  - *Why.* The filed route uses the sweep only through F_i, the slot s_i and the step; the Lean's
    round works with any grid of the library. Parts VII and VIII apply 3.7(c) at the faces of their
    own sweeps.

## Suppliers

**On the board, earlier in the merge order than this roadmap** (ids by C2).
- *HyperfiniteLengthCategories* (accepted design; order 530): 3.8(b), 4.9, 4.10.
- *HyperfiniteLengthCategoriesPartII* (order 528): 1.1, 1.2, 2.6, 2.6(a), (b), 2.7(c), 3.8(e), 4.11(e).
- *HyperfiniteLengthCategoriesPartIII* (order 531): 2.8, 3.9, 3.14(b).
- *HyperfiniteLengthCategoriesPartIV* (order 532): 1.2, 1.3(a), 1.4, 2.5(b), 2.7, 4.12(a).
- *HyperfiniteLengthCategoriesPartVI* (order 534): 2.5(c), (d), 2.6(a), (b), 3.10, 3.10(a)–(c).
- *RestrictionSpacesOfStations* (open pull request #9131; order 625): 1.5, 1.5(b), 1.6, 1.6(a), (b).
- *ExtractionOfGaussianFlags* (open pull request #9330; order 627): 3.10(c).
- *RestrictionSpacesOfStationsPartII* (open pull request #9230; order 636): 1.4.
- *RestrictionToSynchronizedIntervals* (open pull request #9486; order 644): 3.7(a), (b), 4.12(c).
- *RankAndOrderOfVanishing* (open pull request #7620; order 61): 4.1, P(1/2); Conventions only (C3).

**On the board, not yet in ORDER.txt** (triage briefs; designs blocked or not yet written).
- *HorizontalLengthAndPrimeStencils* (DESIGN #47802): 1.1(c). *Its PartII* (DESIGN #47807): 1.1,
  1.1(1).
- *InternalWeakCurves* (DESIGN #43396): 1.1(b), 3.12, 3.13(c). *Its PartII* (DESIGN #43399): 2.12.
- *SpecializationToCommonQuotients* (DESIGN #47856): 2.2(a), (c).
- *SpecializationToCommonQuotientsPartII* (DESIGN #47855): 1.1, 1.4, 1.5, 1.6, 2.2, 2.6, 3.1(ii),
  (iii), 4.1–4.4, 5.1(iii), 5.2(iii); its G1 (bare setups) for G1.
- *InterpolationByReferenceFlags* (DESIGN #47862): the ids of C2.
- *InterpolationByReferenceFlagsPartII* (DESIGN #47900): 3.6(a).
- *InterpolationByReferenceFlagsPartIII* (DESIGN #47929): the ids of C2.
- *InterpolationByReferenceFlagsPartIV* (brief on the board): the ids of C2; its G1 for G1.
- *InterpolationByReferenceFlagsPartV* (brief submitted, #47963): 2.3, 2.4, 2.4(b), (c), 3.5,
  3.5(a)–(d), 5.9, 5.9(b), (c).
- Named only: SpecializationToCommonQuotientsPartIII 4.2 and SpecializationToCommonQuotientsPartIV
  6.2 (C4, C8).

**Pinned libraries** (searched; C7, C9).
- Cited as instances: Mathlib `Equiv.sum_comp` (`Mathlib/Algebra/BigOperators/Group/Finset/Defs.lean`,
  additive form of `Equiv.prod_comp`), `Fintype.sum_sum_type` (`Mathlib/Data/Fintype/BigOperators.lean`),
  `Finset.sum_induction` (additive form of `Finset.prod_induction`, same Defs file),
  `Fintype.sum_unique`, `Finset.sum_add_distrib`, `Finset.sum_comm`, `Finset.sum_mul`,
  `Finset.mul_sum`, `Fintype.sum_bool` (routes of 2.4, 2.5, 5.11).
- Compared only: Mathlib `PointedCone`, `posPart_def`; Tau Ceti
  `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le`.
- All exist at the pins. Neither library has ℝˢ, R_G, flags of this kind, setups, sweeps or pools.

**Additions.** The filing asks no supplier for an addition, and none is planned. 2.5(a)'s two cone
relations are laws of HyperfiniteLengthCategoriesPartII 1.1's relations; that design is accepted
and does not state them, so they stay here (as Part I's G1 and Part IV's G2 keep their
ordered-field steps in their own parts).

**Merge order.** This roadmap comes after every supplier above. Not yet in ORDER.txt, and needed
before it: Parts I–V, SpecializationToCommonQuotients and its PartII, HorizontalLengthAndPrimeStencils
and its PartII, InternalWeakCurves and its PartII. No supplier cites this roadmap: the briefs of
Parts I–V, of SpecializationToCommonQuotients I–IV and of HorizontalLengthAndPrimeStencils I–II list
it as a consumer only, and the InternalWeakCurves briefs do not name it (report §4). So there is no
cycle.

## Consumers

By the ids each consumer's filing cites (C1):
- *InterpolationByReferenceFlagsPartVII* (#46490): 1.1 (whole, tall), 1.3(d) (rate), 2.4 (ridges),
  2.5(b) (act, stip), 3.6(a), (c), 3.7(a)–(d), 4.8 (deep links, affordable flags), and 5.10, 5.11(d)
  named as the other headline.
- *InterpolationByReferenceFlagsPartVIII* (#46622): 1.1, 1.1(a), 1.2(b), 1.3, 1.3(d), 2.4, 2.5(c)–(f),
  3.7(a)–(c), 4.8, 4.9(b), (c). (Its "Part VI §§6, 7, 10" in the list of roadmaps cited is
  HyperfiniteLengthCategoriesPartVI, not this part.)
- *SimultaneousVerticalRestrictionPartIII* (#46491): 5.10 (trios, teams, responses, the joint
  optimum as a hypothesis), 5.11(d).
- *SimultaneousVerticalRestrictionPartIV* (#46554): 5.10, 5.11(d).
- Through these, the assembly of ZerosOfEllipticLFunctions and RankAndOrderOfVanishing, which
  installs 5.11(d) after Soundness and Tight (the filing's "why"; named only).
- Not consumers: Parts I–V (suppliers); SimultaneousVerticalRestriction, whose brief names this part
  only to record the homonym "tether", and its PartII, whose brief names it only as an input of the
  proofs in Parts III–IV; the other open targets of the board, which cite no id of this part.

## Sources

- **OAI26BSD.** OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*,
  OpenAI Math Release preprint, December 19, 2026 edition (machine-written, not refereed). Authors'
  repository openai/math at commit 25d68c0, `paper.pdf`; licence class author-page (Apache-2.0);
  fetched and certified (`sources.toml`). Locators C5; comparisons only.
- **OAI26lib.** The collection's Lean library in the same repository (lean/OAI, commit 25d68c0),
  author-page, certified. Keyed by RC/SQ/Relay/Height.lean; the other thirteen files (Relay/Roundtrip,
  Margin, Gain, Ridge, Open, Family, Bound, Deep, Lip; Trio; VF/Pile, Account, Close) were read at the
  same commit through the sources service. Cited by folder, file and declaration name. None of the
  fourteen files contains sorry, an axiom or native_decide.
- Pinned Mathlib and Tau Ceti, by declaration (Suppliers).
- No other text is needed; `needs-references.toml` is not written.

## Risks

- **R1. Suppliers not yet ordered or merged.** Parts I–V, SpecializationToCommonQuotients and its
  PartII, HorizontalLengthAndPrimeStencils (I, II) and InternalWeakCurves (I, II) have blocked
  designs or only briefs and are not in ORDER.txt; the HLC parts are in the order but on no branch of
  main. The design cites their ids (C2) in the forms the section check accepts; until they merge it
  will see UNRESOLVED for board-only names, which is sequencing, not a defect, and it cannot be gated
  before they enter the order. Part I is the heaviest supplier (thirty clauses), Part IV next
  (twenty-three).
- **R2. Part V's ids are not yet on the board.** C2 uses the ids of Part V's submitted brief (#47963).
  If the brief that merges numbers differently, every Part V citation here follows it. Part IV's
  brief merged after this job's branch point (board commit d8a61e7); read it on the board's main.
- **R3. Hypotheses.** Soundness and Tight are hypotheses, proved in SCQ III 4.2 and SCQ IV 6.2 (named
  only); P(1/2) is carried by setups and pool crossings (C3, G1). The joint optimum is proved here
  only given both; a consumer that discharges them must come after those parts.
- **R4. Status.** Every filed item is T1, but several routes rest on T2 statements of suppliers
  (Part I 3.9(a), (b), 3.11, 3.12, 4.16–4.18; SCQ II 5.2(iii)), and the Lean is machine-written and
  unrefereed. Keep the owners' statuses and promote nothing.
- **R5. Notation load.** The filing reuses letters and words that collide with its suppliers' (C6).
  A design that keeps them unfixed will be refused by reviewers.
- **R6. A thin acceptance test.** Only 2.5(a) can be stated at the pins (C10); the headline lives on
  board carriers.
- **R7. Sources.** Both cited texts were read legally (the authors' repository); none is missing.
