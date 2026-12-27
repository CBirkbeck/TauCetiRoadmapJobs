Verdict: part-ii
Name: InterpolationByReferenceFlagsPartVIII
Base: InterpolationByReferenceFlags
Owner: none

# Interpolation by reference flags, Part VIII: the proof of the interpolation theorem (a study against the proximal minimiser, the account of a study, references and tests, the route reward, and the theorem that every family of references is an award)

Filed as board issue #46622. The filed text (`packages/InterpolationByReferenceFlagsPartVIII/filed.md`,
identical word for word with the issue body) is the specification, and the design reads all of it.
This brief records the verdict. It binds the design to the corrections and conventions C1–C11 and to
the general targets G1–G2 below. The report
(`reports/TARGET-InterpolationByReferenceFlagsPartVIII.md`) records the searches and the checks.
- Every filed Source line (ten files of RC/SQ/Endgame and two of EllipticRank/Down) lands on the
  declaration it names.
- Every filed route I re-derived holds.
- No filed statement is false as written.

| Part | Roadmap | State on the board (2026-12-27) |
| --- | --- | --- |
| I | InterpolationByReferenceFlags | target #46008 triaged `design`; DESIGN #47862 blocked; supplier |
| II | InterpolationByReferenceFlagsPartII | target #46158 triaged `part-ii`; DESIGN #47900 blocked; not cited here |
| III | InterpolationByReferenceFlagsPartIII | target #46240 triaged `part-ii`; DESIGN #47929 blocked; supplier |
| IV | InterpolationByReferenceFlagsPartIV | target #46374 triaged `part-ii`; DESIGN #47969 blocked; supplier |
| V | InterpolationByReferenceFlagsPartV | target #46375 triaged `part-ii` (board commit 4abcbdd); DESIGN #47972 blocked; supplier |
| VI | InterpolationByReferenceFlagsPartVI | target #46420; brief in board pull request #47978 (head a93fef4), not yet merged; supplier |
| VII | InterpolationByReferenceFlagsPartVII | target #46490 triaged `part-ii` (board commit 9e4fd28); DESIGN #47981 blocked; supplier (states the theorem) |
| VIII | this roadmap | target #46622; proves the theorem |

**Why `part-ii`.** The filing is the last of eight parts of one roadmap. Part I's brief (its C3)
fixes the eight parts, and every later part takes Part I as its Base.
- Part VII states the interpolation problem and the interpolation statement (its 1.5). It builds the
  objects the proof runs on: tableaux and their sweeps (2.7, 2.8), poses and targets (3.9),
  references as exact minimisers on a grid (3.10), edges as families of pairings (3.11) and
  studies (3.12).
- Part VII's brief (its C4, C9 and R4) assigns the proof of 1.5(b) to this part, and lists this
  part as its only consumer.
- This part reads every item of Part VII by its id and restates none of them. It runs the estimates
  of the proof:
  - for one study against the approximate proximal minimiser (§§1–2);
  - for the account of a study (§§3–5);
  - for references and for arbitrary tests, and for one slot (§§6–8);
  - for the route reward (§9).
- It proves the two headlines (§10): given Soundness and Tight, EVERY family of references of every
  tableau is an award, and hence the interpolation statement holds.
- So the part continues the family in its own direction. It cites Parts I and III–VII and supplies
  nothing back to them.

**No merge, not a duplicate** (report, §§2–3).
- *Same family.* Part VII (DESIGN #47981) owns the statement and the objects of the proof, and this
  part owns the proof. These are distinct items in a fixed direction of supply, and Part VII's
  brief records the split. No other part of the family restates a file of RC/SQ/Endgame beyond
  Part VII's eight: Money, Tableau, Game, Targets, Reference, Canals, Study, Close. This part's ten
  files are Anchor, Echo, Winter, Cashout, Settlement, Tighten, Tests, Solo, Ship and Close.
  Close.lean holds the theorem `award` and the instance `engine`. Part VII's brief (its C5) says to
  cite them in its 1.5 only as "proved in Part VIII".
- *Other open targets and designs.* I read the issue bodies of all 260 open target and design
  issues of the board.
  - Only this target names InterpolationByReferenceFlagsPartVIII.
  - Only this target and Part VII's design name SQ/Endgame.
  - No other issue states an interpolation theorem of this kind. The hits for "interpolation
    statement" or "interpolation theorem" are the family's own issues.
  - SimultaneousVerticalRestrictionPartIII and PartIV (#46491, #46554) cite Part VI's joint optimum,
    not this part. ClippedMotionOfFlags I–III, StabilityCriterionForTranslations I–II,
    GaugeChangeByExchange I and III, CalibrationOfShiftedHeightPartII,
    PresentationsOfRampStatesPartII and PointInsertionForFlagsPartIV cite Parts I, II, III or V
    only. They share suppliers, not objects.
- *Roadmaps, pull requests and libraries.* No roadmap on main and no open roadmap pull request names
  InterpolationByReferenceFlags or SQ/Endgame (fixed-string search). Neither pinned library has ℝˢ,
  R_G, flags of this kind, sweeps, studies, tableaux or awards. The three standard notions the filing
  names have owners on main: Reshetnyak's quadruple inequality (CATZeroSpaces 1.3), the Huber score
  (MathematicalStatisticsFoundations 9.2) and the Moreau–Yosida functional (OptimalTransport 10.4).
  Each is compared, never restated (C10).

## Corrections and conventions (binding)

- **C1. Section ids.** The family convention is "item L.k = filed §k, clause letters and numbers
  kept" (Part I's brief C1; Parts II–VII, C1). There are five layers, each named by its mathematics:
  - Layer 1, a study against the approximate proximal minimiser:
    - 1.1 (filed §1, the comparison of a study with the approximate minimiser);
    - 1.2 (§2, the bound under local stability).
  - Layer 2, the account of a study:
    - 2.3 (§3, the term of pairs of main indices);
    - 2.4 (§4, the cash-out of a study);
    - 2.5 (§5, invoices).
  - Layer 3, references and tests:
    - 3.6 (§6, tightening at the references and their nearness);
    - 3.7 (§7, arbitrary tests);
    - 3.8 (§8, one slot).
  - Layer 4, the route reward: 4.9 (§9, a reserve and a rent).
  - Layer 5, the interpolation theorem: 5.10 (§10, the two headlines).
  - Under this map, filed §1(g) is 1.1(g), §2(c)(3) is 1.2(c)(3), §4(d) is 2.4(d), §6(d) is 3.6(d),
    §7(e) is 3.7(e), §9(e) is 4.9(e) and §10(a)(5) is 5.10(a)(5).
  - New ids collide with none:
    - 0.11 (G2) sits in a Layer 0. If a check refuses a Layer 0, it becomes the new clause 1.1(h).
    - 5.10(c) (G1(ii)).
    - G1(i) lives in the Conventions.
    - The Summary carries the filed → id table once.
  - The order is forced:
    - 1.1 uses 0.11; 1.2 uses 1.1;
    - 2.3 uses 1.1(g) and 1.2(b), (c)(1); 2.4 uses 1.1(g) and 2.3(a);
    - 2.5 uses 1.1(g), 1.2(c)(3), 2.3(a), (c) and 2.4;
    - 3.6 uses 1.1(g) and 2.5(e); 3.7 uses 2.5(e), (f) and 3.6(c); 3.8 uses 3.7(d);
    - 4.9 uses 1.1(g), 1.2(c)(1) and 2.4(e);
    - 5.10 uses 3.6(d), 3.7(e), 3.8(b), 4.9(d) and (e).
  - No consumer cites this part's ids yet (Consumers). Still, keep the filed numbers: the filing
    cross-references its own sections by them.
- **C2. Supplier ids.** Write `Supplier L.k(x)` where the filing has `Supplier §k(x)`. Every id
  below was read at its owner (report, §4).

  | Filed | Id to write | Content used |
  | --- | --- | --- |
  | HLC I §7(a) | HyperfiniteLengthCategories 3.7(a) | ℝˢ, a linearly ordered field |
  | HLC II §§1(a), (b), 2(d), 6(a), (b) | HyperfiniteLengthCategoriesPartII 1.1(a), (b), 1.2(d), 2.6(a), (b) | ≼, ≺, ≤ₐ, =ₐ and their laws (≺ is the failure of the reverse ≼); moderate, tiny; R_G, val, res |
  | HLC IV §§2, 3(a), 4(d), 7(a), 11(a), (b) | HyperfiniteLengthCategoriesPartIV 1.2, 1.3(a), 1.4(d), 2.7(a), 3.11(a), (b) | flags, cuts, boxes; ⊓, ⊔, cut maps; shift; over ≤ d₁ and the monotonicity of over; shift laws; invariance of over and d₁ under a common shift |
  | HLC VI §§6(b), 6(c), 7(c), 10, 10(c) | HyperfiniteLengthCategoriesPartVI 2.6(b), 2.6(c), 2.7(c), 3.10, 3.10(c) | the four-point estimate; the triangle inequality; \|tr X − tr Y\| ≤ d₁ and continuity of tails; unit points, nd, nd₁, ntr, ntail; nd₁ = d₁/u |
  | SCQ II §§1(a), 2(b), 4(a), 4(b), 4(c), 4(d) | SpecializationToCommonQuotientsPartII 1.1, 2.2, 4.1, 4.2, 4.3, 4.4 (letter scheme §N(x) = N.m) | setups and the setup scale W > f; roof(k) and its paying primes; fixed and paid; Soundness; clean; Tight |
  | SCQ III §4(b); SCQ IV §6(b) | SpecializationToCommonQuotientsPartIII 4.2; SpecializationToCommonQuotientsPartIV 6.2 | named only: where Soundness and Tight are proved (C4, C9) |
  | RankAndOrderOfVanishing §5 | RankAndOrderOfVanishing 4.1 | P(1/2), carried by setups; Conventions only (C3) |
  | Part I §§6(1)–(3), (5), 8(c), 8(d)(2), 9, 9(a), (b), 11(b)(1), (4), 11(c), 12, 12(c)(7) | InterpolationByReferenceFlags 2.6(1)–(3), (5), 2.8(c), 2.8(d)(2), 3.9, 3.9(a), (b), 3.11(b)(1), (4), 3.11(c), 3.12, 3.12(c)(7) | interleaving; the weave bound and res(b_s/a_s) ≤ 2; laws of nd, nd₁, ntr, ntail and moderation; clean flags are fixed, height ≥ 0; 0 ≤ₐ_W deficit given Tight; u_(X(s)) = res μ_s; portrait distances at low heights |
  | Part III §§1(a)(2), 1(c)(1), (2), 4, 5, 5(b)(2), (4), (5), 5(h), (i), (j), 6(e) | InterpolationByReferenceFlagsPartIII 1.1(a)(2), 1.1(c)(1), (2), 3.4, 3.5, 3.5(b)(2), (4), (5), 3.5(h), (i), (j), 4.6(e) | multiples of η and ∼_η; flags on uniform grains; huber; clamp and swing; the clamp lemmas; the four-point estimate in values; the recoil inequality |
  | Part IV §§6(c), 9, 10, 11, 11(a), 13 | InterpolationByReferenceFlagsPartIV 2.6(c), 3.9, 3.10, 4.11, 4.11(a), 4.13 | answers; teams; hor_i; T_i of box wall_i, rep_i, vert_i, exp_i; "selected" |
  | Part V §§2(a), 3(a), 6, 7, 8, 10, 10(a), (b) | InterpolationByReferenceFlagsPartV 1.2(a), 2.3(a), 3.6, 4.7, 4.8, 5.10, 5.10(a), (b) | dp ≥ 0 and its size; fund_i(p) ≥ 0; templates; loss(d; a); rent_c; systems of pairings, P_w, total value and rent |
  | Part VI §§1, 1(a), 2(b), 3, 3(d), 4, 5(c)–(f), 7(a)–(c), 8, 9(b), (c) | InterpolationByReferenceFlagsPartVI 1.1, 1.1(a), 1.2(b), 1.3, 1.3(d), 2.4, 2.5(c)–(f), 3.7(a)–(c), 4.8, 4.9(b), (c) | whole and tall, A₀; rep = ans at a whole index; prize ≼ A₀²; err, short, rate, hp; the shortage bound; ridges, loss(d; P), stash; ct, tc, optimality in values, tw_d, spend, purse, winter, summer, the cash-out; moderation, energy against −dg, rounding; deep links, affordable flags; tethers and the two prize bounds |
  | Part VII §§1–12 | InterpolationByReferenceFlagsPartVII 1.1–3.12 by its C1 (§k = L.k with layers 1.1–1.5, 2.6–2.8, 3.9–3.12) | among them 1.1(c); 1.2(b), (d)(1), (f), (g); 1.3(a)–(c), (c)(1); 1.4(c); 1.5; 2.6(a)–(d); 2.7(1)–(5); 2.8, 2.8(b), (c); 3.9, 3.9(a), (b); 3.10, 3.10(a)–(d); 3.11(a)–(d); 3.12, 3.12(a)–(d); and 0.13 (its G2) for 0.11 here |

  - *Part VI's ids* are those of its brief in board pull request #47978. Its layers are 1.1–1.3,
    2.4–2.5, 3.6–3.7, 4.8–4.9 and 5.10–5.11. If the brief that merges numbers differently, follow it
    (R2). The filing's "Part VI §§6, 7, 10" in its list of roadmaps cited is
    HyperfiniteLengthCategoriesPartVI, not this family's Part VI.
  - *Part VII's Layer 0.* If Part VII's design moves its 0.13 to the fallback 2.6(e), follow it.
  - *Citation forms at the time of triage.*
    - Two suppliers have open roadmap pull requests and are cited signed: RankAndOrderOfVanishing
      (#7620; Conventions only) and, through Part VII only, RestrictionToSynchronizedIntervals.
    - All the others are board-only: the HLC parts (in ORDER.txt), SCQ II–IV and Parts I and III–VII
      (not in ORDER.txt). Write them in the form the section check accepts for board-only suppliers
      when the design is written, as the family's packages do: the bare form, or a needs line naming
      them without ids with the ids signed in the layer's Dependencies paragraph.
    - Re-check at design time, and sign a name as soon as it has a pull request.
- **C3. The estimate P is RankAndOrderOfVanishing 4.1, P(1/2), not "§5".** This follows the briefs
  of Parts I–VII and of SCQ II. At the head of #7620, RankAndOrderOfVanishing 4.1 defines P(σ), and
  the fixture's field is P(1/2); the filed "§5" is another statement.
  - The Conventions say once that every setup carries P(1/2) (SpecializationToCommonQuotientsPartII
    1.1). No declaration of this part takes it as an argument, and none of the ten Endgame files
    names it (G1).
  - Down/Finish.lean and Down/Test.lean, named in the Use paragraph of 5.10, take it (PNT.Effective)
    as an argument of the collection's assembly. That assembly is outside this roadmap.
- **C4. Statuses.** Keep the filed statuses and write their meanings once in the Conventions. They
  agree with the class variables of the Lean (report, §5).
  - 1.1: definitions; T1; (c) given Soundness only, the rest given Soundness and Tight.
  - 1.2: (a) T1, no class; (b) an instance, no class; (c) T1 given Soundness and Tight.
  - 2.3: definitions; T1; (b) no class; (a), (c) given Soundness and Tight.
  - 2.4: definitions; T1; given Soundness and Tight. "Funded" and "∅ is funded" take no class.
  - 2.5: definitions; T1; given Soundness and Tight.
  - 3.6: the definition of the release takes no class; T1 given Soundness and Tight.
  - 3.7: T1. These take Soundness: (a) and the second sentence of (b). The first sentence of (b)
    takes no class. (c)–(e) take Soundness and Tight.
  - 3.8: definition; T1; (a) no class; (b) given Soundness and Tight.
  - 4.9: definitions; the first sentence of (a) is a class-free instance; the rest is T1 given
    Soundness and Tight.
  - 5.10: T1 given Soundness and Tight; 5.10(c) is G1(ii). 0.11: T1, no class.
  - "Given Soundness" and "given Tight" mean that SpecializationToCommonQuotientsPartII 4.2, resp. 4.4,
    is a hypothesis. Name SpecializationToCommonQuotientsPartIII 4.2 and
    SpecializationToCommonQuotientsPartIV 6.2 (where they are proved) only in the Summary and the
    Conventions, never on a needs line.
  - A cited statement keeps its owner's status. Several routes rest on T2 statements of suppliers:
    - Part VII 2.8, 3.9–3.12 (T2 there);
    - Part I 2.8, 3.11, 3.12 (T2 there).

    Say so where they enter (R6).
- **C5. Locators.**
  - M1 (manifest key OAI26BSD) is cited by printed number and printed page. Printed pages equal page
    positions; I read the running heads on pp. 432, 435, 440, 448 and 450. The pages:
    - Theorem 7.12 and display (7.4), p. 432;
    - Definition 7.14, p. 433;
    - the replacement of the tests by the ideal targets on ordinary crossings (filed
      "l.20792–20799"), top of p. 435;
    - §7.4.3, pp. 439–441:
      - the shift t = eH/(b + λ), p. 440;
      - the balance (7.6) and the recovery of the global squared distances, pp. 440–441;
      - ρ(Z, Y) = o(e/b) under stability, p. 441;
    - §7.4.4, pp. 441–442;
    - §7.4.5 with Definitions 7.20 (p. 442) and 7.21 (p. 443); Definition 7.22 (p. 444);
      Definition 7.23 (p. 445);
    - §7.4.6, pp. 445–447;
    - §7.4.7, pp. 447–448;
    - §7.4.8, pp. 448–450:
      - the endpoint comparison and the bound e²·J₀, p. 448;
      - the three squares, the trace errors e²·H·V and the bound 2e²·H·V for one slot, p. 449;
      - the identity 0 = e²D + e²L − e²HV + e²Cross − λ(x − y) + O(e²J₀) + o(e²) and the passage
        to (7.4), p. 450.

    The filed "l." numbers are lines of the filer's own text and never appear in the roadmap.
  - The library (key OAI26lib, openai/math at commit 25d68c0) is cited by folder, file and
    declaration name, never by line, unbackticked so that the gate does not read them as pinned
    names. Folder RC/SQ/Endgame, file by file:
    - Anchor: clampback (ca_j), boost (cm_i), thrust (Θ; this Lean name is NOT Part IV's thrust(d),
      as the filing warns), comparison, boost_eq, boost_lo, thrust_lo, dist (private, hd_a),
      clampback_eq (private), D_close (private), global_sq (private), lower (private), height,
      clampback_lo, proxGap (gap), stabilizer, tighten, coarse, rho, Pa_near, P_near;
    - Echo: huber_lower (private; 1.2(a)), hd_le, Sharp.step, Sharp.echo_le, Sharp.tight;
    - Winter: winter, vert, hor, stripe, stripe_bound, winter_bound, tiny_swing (private; 2.3(b)),
      Sharp.tiny_vert, Sharp.tiny_hor, Sharp.winter_eq;
    - Cashout: chip (hp_(i,j)), summer_low, loss_low, chip_size, out, charge, bounty, bounty_mod,
      main_out, anchor_out, spend_lower, purse_eq, Funded, empty_funded, stash, stash_nn, cashout,
      charge_lo, charge_hi, C_energy, C_afford, stash_mod;
    - Settlement: tether, polar (sq_i; not Part VII's polar), polar_pay, stabilizer_pay, settle_card,
      invoice, settlement, coarse_invoice, Sharp.invoice;
    - Tighten: release, release_nn, P_grid, C_eq, C_feasible, recoil, tightened, net_release, net_le,
      References.study, References.near;
    - Tests: round, Tests.box, Tests.fits, Tests.ceiling, Tests.cost, Tests.probe, Tests.coarse,
      Tests.joint;
    - Solo: oneBoard, oneAlignment, solo, Reference.solo, Reference.single;
    - Ship: loss, over_le (private), loss_le, loss_size, Sharp.C_near, loss_small, due, due_le, rent,
      rent_sum, rent_size, rent_small, ship, reward_bound, Sharp.ship;
    - Close: Tableau.award, engine (the instance of Part VII's class Engine).

    Folder EllipticRank/Down: Finish.lean (finish) and Test.lean (arithmetic), named in the Use
    paragraph of 5.10 only. The private declarations are stated as numbered results, as filed. The
    README uses the filed words and gives the Lean names only in locators.
- **C6. One symbol, one meaning.** Keep the filing's Notation and write it once in the Conventions.
  Where Part VII's design settles a collision that this part shares (its C6), use Part VII's choice
  word for word. Settle these collisions, each by a choice written once:
  - *Inherited from Part VII.* These follow Part VII's README:
    - H, V, J (Part VII 2.7(3)) against the hot category H, the setup scale J and Part IV's tilt H;
    - T as a test (5.10(a)(4), (5)) and T_i as a target (1.1–4.9), and F as a test in 3.7;
    - a as the anchor slot and as the precision index of ≲_a (write the precision with Part VII's
      letter);
    - the band end b_s against the stability parameter b;
    - ρ = val nd(Z, Y) against ρ_s (Part I 2.8(b)) and Part IV's ρ_t;
    - price_λ, gain_i, net, toll_i and score_i against suppliers' words of the same spelling.
  - *loss.* §4 uses Part VI 2.4's shortage sum loss(d; hp). §9 defines loss_i from Part V 4.7's
    loss(d; a). Write "the shortage sum loss(d; hp) (Part VI 2.4)" and "the template loss loss_i
    (Part V 4.7)", never a bare "loss".
  - *w.* w ∈ ℝˢ is the reward allowance of 3.7(e); w is the system of pairings of 4.9. Rename one,
    for instance ω_rew or W_E. Note that W > f is also the setup scale.
  - *s.* s is the study (1.1–4.9), while s_i and s are slots (X(s_i), "s good at f"). Give the study
    another letter or always write "the study".
  - *u.* u is the study's output, while u_V and u_(X(s)) are volume units. Keep the subscripts on the
    units.
  - *e.* e is the precision in 1.2(a) and the edge e in 4.9. Rename the former.
  - *c.* c is the constant of 1.1(f) and of 0.11, the precision in 1.2(a), and appears in C_i,
    C_(q_t). Write each with its section.
  - *probe.* The filed label "Probe" of §7(c) collides with Part V 2.4's probes and Part VI 1.1's
    pb_i. Call 3.7(c) "from a test to a study".
  - *rounding.* "Rounding" (3.7(a)) is Part VI 3.7(c) applied at a main face; say "an instance of
    Part VI 3.7(c)".
  - *Θ, gap, sq_i.* Θ = Σ_i cm_i is not Part IV's thrust(d). gap is not a gap of a tether (Part VI
    4.9). sq_i is not Part VII 1.4's polar. Keep the filing's words.
  - *stash, rent, due.* stash(Π) is Part VI 2.4's stash for the ridge of Part VII 2.8(b), at a set Π.
    rent is Part V 5.10's total rent, due_e is Part V 4.8's rent_c of one edge. Each has its
    section.
  - *Funded.* "A funded set of primes" is this part's word (2.4). Write it with its definition once.
- **C7. Instances and recalls are cited, not restated.**
  - 1.1(f) is the instance of 0.11 with q = gap + Θ. Its hypothesis on q is 1.1(e), weakened from
    ≤ₐ_m to ≲_(ε²/b) by the Notation. 1.1(g) and 1.2(c)(3) apply 1.1(f).
  - 1.2(b) is the instance of InterpolationByReferenceFlags 2.8(c), (d)(2) at weavable s_i.
  - The first sentence of 4.9(a) is the instance of HyperfiniteLengthCategoriesPartIV 2.7(a) with
    InterpolationByReferenceFlags 3.9(a), 3.12 and HyperfiniteLengthCategoriesPartVI 3.10(c).
  - Each of the following applies a supplier's theorem ONCE:
    - 2.4(d): InterpolationByReferenceFlagsPartVI 2.5(f), for the ridge of Part VII 2.8(b);
    - 4.9(c): InterpolationByReferenceFlagsPartV 5.10(b), for the system of Part VII 3.11(a);
    - 2.5(b): InterpolationByReferenceFlagsPartVI 4.9(b), (c), for the tethers of 2.5(a).
  - 3.7(a) applies InterpolationByReferenceFlagsPartVI 3.7(c) at the face F_(main i). 3.6(b)
    applies InterpolationByReferenceFlagsPartIII 4.6(e). 3.8 applies 3.7(d) to the restriction t|i.
  - The finite-sum steps are Mathlib, cited by name:
    - `Fintype.sum_sum_type` and `Fintype.sum_bool` (the sum over I ⊕ {0, 1});
    - `Finset.sum_sub_distrib`, `Finset.sum_congr`, `Fintype.sum_unique` (the one-element index of
      3.8);
    - `Finset.sum_nonneg`, `Finset.single_le_sum` (3.6(d));
    - `Finset.sum_mul`, `Finset.mul_sum`, `Finset.sum_div` (2.3(a), 5.10).

    Write the names, not the filed file:line pairs. `Finset.sum_nonneg` and `Finset.single_le_sum`
    are the current names; their multiplicative forms `one_le_prod'` and `single_le_prod'` are
    deprecated aliases at the pin.
- **C8. Suggested.lean.**
  - *What cannot be stated at the pins.* The carriers of 1.1–5.10 come from board roadmaps and are
    not in the pinned Mathlib or Tau Ceti: ℝˢ, R_G and scales, length categories, flags, stations
    and setups, slots, sweeps and outputs, tableaux, studies and references. So 5.10(a), (b) cannot
    be stated there, and the module docstring says so.
  - *What can be stated: 0.11 (G2)* over a field with a linear order (Mathlib `Field`,
    `LinearOrder`, `IsStrictOrderedRing`).
    - Write the relations as simple local definitions, as Part VII's C8 does: s_g = max(2, |g|),
      x ≼_g y, x ≺_g y (the failure of y ≼_g x) and x ≲_ω y.
    - State the tightening lemma with `sorry`.
    - Optionally add the archimedean Check of G2 (its hypotheses cannot hold in an `Archimedean`
      field).
  - Import only the Mathlib modules these need (the order of a field), with no Tau Ceti import, no
    `sorry`'d data and no `set_option`. The README says why the acceptance test is thin (R5).
- **C9. Owners by id; later uses and end goals out of Scope and Needs.**
  - Cite each notion at its owner's id (C2), never through the filing's "Owned elsewhere"
    paragraph. Where the filing cites a whole section, write the clauses used:
    - Part VII "§§1–12" (the list in C2);
    - Part I §9 (3.9(a), (b));
    - Part III §5 (3.5(b)(2), (4), (5), (h)–(j));
    - Part VI §5 (2.5(c)–(f)).
  - Name these only in the Summary, the Conventions and Downstream consumers:
    - SpecializationToCommonQuotientsPartIII 4.2 and SpecializationToCommonQuotientsPartIV 6.2;
    - Part VI 5.10 and 5.11(d), the joint optimum. The filing says that no item here cites it.
    - the collection's assembly (Down/Finish, Down/Test) and the end goals ZerosOfEllipticLFunctions
      and RankAndOrderOfVanishing's joint statements (the filing's "why").
- **C10. Relations stay comparisons.**
  - The filed Relation paragraphs compare with M1 in the author's words, at the pages of C5. All ten
    check out against this edition (report, §6). Among them:
    - the shift t = eH/(b + λ) and o(e/b) of §7.4.3;
    - Definitions 7.20–7.23;
    - the trace errors and 2e²·H·V of §7.4.8;
    - the identity before (7.4).
  - Classifications are cited by section and declaration name, with no identification asserted:
    - CATZeroSpaces 1.3 (`TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le`), for the four-point steps
      of 1.1(d) and 1.2(a);
    - MathematicalStatisticsFoundations 9.2 (`TauCeti.huberScore`), for the Huber penalties of
      1.1(b) and 1.2(a);
    - OptimalTransport 10.4 (`TauCeti.moreauYosida`), for prox_λ.
  - *Checks to add* (the filed ones stay):
    - 0.11 over ℝ (archimedean): b·ε ≺ 1 forces b·ε = 0, so the hypotheses are inconsistent for
      ε > 0 and b ≥ 1. At precision 0, where ≲_0 is ≤, the lemma reads: q + bρ²/2 ≤ Kρ and
      0 ≤ q + cρ give bρ ≤ 2(c + K) for ρ > 0. That is its exact analogue.
    - The constant of 3.8(b): 2·blot_i + 15·(hw_i·d_i)·(vw_i·d_i) ≤ 17·blot_i ≤ 1000·blot_i, by
      Part VII 2.7(2). The filed Check says 17.
    - 2.4(c) holds for EVERY finite Π, funded or not. Funding enters only in 2.4(d), through Part VI
      2.5(f).
- **C11. The headline is a proof of Part VII's statement, not a second statement.**
  - 5.10(a) proves that every family of references (Part VII 3.10) of every tableau (Part VII 2.7) is
    an award (Part VII 1.5(a)). Its five conclusions are Part VII's five clauses, cited, not
    restated.
  - Keep the stronger bound before relaxation as a separate numbered conclusion:
    net(T, R) + val reward(y, L) ≲_(ε²) τ·ε² + (1 + 4δ)·H·V + 2J.
  - 5.10(b) is "Soundness and Tight imply the interpolation statement (Part VII 1.5(b))". The README
    neither repeats the definitions of 1.5 nor states 1.5(b) a second time.
  - The Use paragraph (the instance of Part VII's class Engine in the collection's assembly) is a
    remark, not a numbered result.

## Scope

**What this part owns.** It owns the proof of Part VII 1.5(b), given Soundness and Tight. The proof
comes in five layers (C1), with a Layer 0 holding one general lemma (G2).
0. *Layer 0.* 0.11 (G2): the tightening lemma in an ordered field.
1. *A study against the approximate proximal minimiser* (1.1–1.2).
   - 1.1:
     - the changes ca_j, cm_i, Θ, gap and hd_a;
     - (a) the comparison of one output with the team of Y;
     - (b) the main changes as Huber differences, bounded below;
     - (c) global squared distances from anchor portraits (given Soundness only);
     - (d) the anchor changes in values, height(Z) moderate;
     - (e) the stabilizer inequality;
     - (f) tightening (instance of 0.11);
     - (g) b·ρ ≲_ε 6H, ρ ≼ ε/b and the nearness of the answers.
   - 1.2:
     - (a) the Huber lower bound by half squared distances, for any length category;
     - (b) hd_i ≤ 2·val nd;
     - (c) for a sharp study: interleaving of L_i and y_i, echo ≲ Θ, and b·ρ ≲_ε 2δ·H.
2. *The account of a study* (2.3–2.5).
   - 2.3:
     - vs_i, hs_i, wint;
     - (a) tw_d and wint ≤ₐ_m 3·V·H;
     - (b) the small-swing lemma, for any length category;
     - (c) wint ≐_(ε²) V·H for a sharp study.
   - 2.4:
     - hp_(i,j), ch_i, bt_i, funded sets, stash(Π);
     - (a) summer and the shortage sum ≤ₐ_m 0;
     - (b) the spend bound;
     - (c) the purse and stash(Π) ≥ 0;
     - (d) the cash-out;
     - (e) moderation of charges, energies and stashes, and affordability of C_i.
   - 2.5:
     - sq_i and the invoice;
     - (a) tethers;
     - (b) the two prize bounds;
     - (c) one main index;
     - (d)–(f) the invoice with a reserve, coarse, and sharp.
3. *References and tests* (3.6–3.8).
   - 3.6:
     - rel_i;
     - (a) the clamped reply lies on S₁₀;
     - (b) recoil at the reference;
     - (c) net + releases ≲ invoice;
     - (d) every family of references has a study, and val nd(R_i, y_i) ≺ ε.
   - 3.7:
     - (a) rounding a test of moderate energy to a target;
     - (b) box, fitting and moderation of tests;
     - (c) from a test to a study;
     - (d) the coarse bound for any test;
     - (e) the joint bound with a reward allowance.
   - 3.8: the restriction t|i; (a) it is a tableau; (b) the one-slot bound.
4. *The route reward* (4.9):
   - loss_i, due_e, rent;
   - (a) over ≤ res μ_i·nd and the size of loss_i;
   - (b) due_e and rent;
   - (c) coverage of the route reward by stash(P_w) + rent;
   - (d) moderation of its positive part;
   - (e) for a sharp study, rent ≐_(ε²) 0 and a funded Π paying the reward.
5. *The interpolation theorem* (5.10):
   - (a) every family of references is an award, with the stronger bound;
   - (b) Soundness and Tight imply the interpolation statement;
   - (c) G1(ii).

**What this part does not own.** The parts below own the following, and the right column says what
this part does with them.

| Owner | What it owns | Used here |
| --- | --- | --- |
| HyperfiniteLengthCategories and PartII, IV, VI | ℝˢ; orders of magnitude, moderate and tiny, R_G, val, res; flags, cut maps, shift, over, d₁; the four-point estimate, the triangle inequality, continuity of tails, unit points | cited |
| SpecializationToCommonQuotientsPartII | setups, roof(k), fixed, paid, clean; Soundness and Tight as statements | cited; Soundness and Tight as hypotheses |
| SpecializationToCommonQuotientsPartIII 4.2, PartIV 6.2 | the proofs of Soundness and of Tight | named only |
| RankAndOrderOfVanishing 4.1 | P(1/2), carried by setups | Conventions only |
| Part I | interleaving, the weave, nd laws, height, deficit, portraits | cited |
| Part III | uniform grains, huber, the clamp and its lemmas, ladders and recoil | cited |
| Part IV | answers, teams, hor_i, the slot statements, "selected" | cited |
| Part V | dp, fund, templates, loss(d; a), rent_c, systems of pairings and their theorem | cited |
| Part VI | whole and tall, prizes, shortage, ridges, stash, cost terms, the cash-out, rounding, deep links, tethers | cited |
| Part VII | the interpolation problem and statement (1.1–1.5); comparisons, tableaux, sweeps (2.6–2.8); poses, targets, references, edges as pairings, studies (3.9–3.12) | cited; 1.5(b) proved here |
| Part VI 5.10–5.11 | the joint optimum (the family's other headline) | named only |
| CATZeroSpaces 1.3, MathematicalStatisticsFoundations 9.2, OptimalTransport 10.4 | Reshetnyak's inequality, the Huber score, the Moreau–Yosida functional | compared |

## Final targets

**Filed targets** (C1 ids, statuses C4). Each restates the declarations its filed Source line names
(C5). The filed text states them in full, and they are not repeated here.

| Id | Content | Status |
| --- | --- | --- |
| 1.1 | ca_j, cm_i, Θ, gap, hd_a; (a) val height(Z) + Θ + ca_0 + ca_1 ≤ₐ_m val height(Y); (b) cm_i as a Huber difference, −3·(hw_i·d_i)·ρ ≤ₐ_m cm_i, −3·H·ρ ≤ₐ_m Θ; (c) hd_a(F, xa_j)² =ₐ_m (val nd(X′, X_j))² for portraits at low height; (d) ca_j in values, hd_a(xa_j, D_j) ≤ₐ_m 2ε³, height(Z) moderate, the lower bound of ca_j; (e) gap + Θ + b·ρ²/2 ≤ₐ_m (λ + b)·2ε³·ρ; (f) 0 ≲_(ε²/b) gap + Θ + c·ρ ⇒ b·ρ ≲_ε 2c; (g) b·ρ ≲_ε 6H, ρ ≼ ε/b, val nd(Pa_j, ya) ≺ 1/b, val nd(P_i, y_i) ≼ ε/b | definitions; T1; (c) given Soundness, the rest given Soundness and Tight |
| 1.2 | (a) half squared distances ≲_(c·e) the Huber difference, for L, Y r-interleaved, c ≺ e, val nd(P, Y) ≼ c, val nd(T, L) ≺ e; (b) 0 ≤ hd_i ≤ 2·val nd; (c) for a study sharp for (δ, L): (1) L_i, y_i r_i-interleaved, (2) echo(y, L; P) ≲_(ε²/b) Θ, (3) b·ρ ≲_ε 2δ·H | (a) T1, (b) instance, no class; (c) T1 given Soundness and Tight |
| 2.3 | vs_i, hs_i, wint; (a) the formula of tw_d, tw_d ≤ₐ_m 3·(vw_i·d_i)·(hw_i′·d_i′), wint ≤ₐ_m 3·V·H; (b) val swing_r(T, P) ≺ e under interleaving and nearness, any length category; (c) vs_i, hs_i ≺ ε and wint ≐_(ε²) V·H for a sharp study | definitions; T1; (b) no class; (a), (c) given Soundness and Tight |
| 2.4 | hp_(i,j), ch_i, bt_i, funded Π, stash(Π); (a) summer(d) ≤ₐ_m 0, val loss(d; hp) ≤ₐ_m 0, sizes of hp and bt; (b) Σ ch_i − τ·ε² ≲_(ε²) spend(d); (c) purse(hp) = Σ bt_i, 0 ≤ stash(Π) for every finite Π; (d) Σ ch_i + Σ bt_i + stash(Π) ≲_(ε²) τ·ε² + 2J + wint for funded Π; (e) moderation of min(ch_i, 0), max(Σ ch_i, 0), energies and stash, C_i affordable | definitions; T1; given Soundness and Tight |
| 2.5 | sq_i, inv; (a) tethers (x_(j,i), xa_j, ε³); (b) sq_i ≲_(ε²) val hp_(i,0), 0 ≲_(ε²/b) val hp_(i,1) + d_i·2ρ; (c) gain_i(T_i, C_i) = ch_i + vw_i·λ·sq_i and its bound; (d) inv + stash(Π) ≲_(ε²) τ·ε² + 2J + wint + V·2b·ρ; (e) inv ≲_(ε²) τ·ε² + 2J + 15·H·V; (f) for a sharp study, inv + stash(Π) ≲_(ε²) τ·ε² + (1 + 4δ)·H·V + 2J | definitions; T1; given Soundness and Tight |
| 3.6 | rel_i; (a) C_i = clamp and C_i lies on S₁₀; (b) b·toll_i(C_i) ≲_(ε²) b·toll_i(R_i) − b·(val nd(R_i, y_i))²; (c) gain_i(T_i, R_i) + rel_i(R_i) ≲_(ε²) gain_i(T_i, C_i), net + Σ rel ≲_(ε²) inv; (d) every family of references has a study, and val nd(R_i, y_i) ≺ ε | definition; T1; given Soundness and Tight |
| 3.7 | (a) rounding: a target T η-interleaved with F′ with gain_i(F′, R′) ≤ₐ_m gain_i(T, R′); (b) box 12·v(m) and fitting; moderation of max(gain, 0) and of energies; (c) a study with val nd(T_i, F_i) ≺ ε and net ≲_(ε²) inv; (d) net(F, R) ≲_(ε²) τ·ε² + 2J + 15·H·V; (e) net(F, R) + w ≲_(ε²) τ·ε² + (1 + 4δ)·H·V + 2J | T1; classes as in C4 |
| 3.8 | t\|i; (a) t\|i is a tableau with H, V, J = hw_i·d_i, vw_i·d_i, blot_i and gain gain_i; (b) score_i(x_i; R, T) ≤ₐ τ + 1000·blemish_i(ε) | definition; T1; (a) no class; (b) given Soundness and Tight |
| 4.9 | loss_i, due_e, rent; (a) over ≤ (res μ_i)·nd on X(s_i), 0 ≤ loss_i, its bound and size; (b) due_e ≼ loss_low + loss_high, rent moderate; (c) val reward(y, L) ≤ₐ_g stash(P_w) + rent, P_w funded; (d) max(val reward(y, L), 0) moderate; (e) for a sharp study, loss_i ≺ ε², rent ≐_(ε²) 0 and a funded Π with val reward ≲_(ε²) stash(Π) | definitions; first citation class-free, then T1 given Soundness and Tight |
| 5.10 | (a) every family of references of a tableau is an award, clauses (1)–(5), and the stronger bound (C11); (b) the interpolation statement (Part VII 1.5(b)) | T1; given Soundness and Tight |

**Headline.** 5.10(b): given Soundness and Tight, the interpolation statement of Part VII 1.5(b)
holds. It holds because 5.10(a) makes every family of exact minimisers on the grid S₁₀ an award,
which is more than the statement asks.

**New general targets** (fresh ids, C1; each T1 by the route named, which uses nothing more).

- **G1 (bare setups, and the theorem at one sound setup; Conventions and 5.10(c)).** This follows
  Part VII's G1, SCQ II's G1, SCQ IV's G2 and Parts IV–VI.
  - *(i) Bare setups.* A *bare setup* is a setup without the field P(1/2)
    (SpecializationToCommonQuotientsPartII G1). Part VII's G1 defines its boards, tableaux, sweeps,
    poses, targets, references and edges over bare setups. Every statement of this part that takes
    no class then holds over bare setups, with the filed route:
    - 1.2(a), 1.2(b) and 2.3(b) (the first and last need no setup at all);
    - "funded" and "∅ is funded" (2.4);
    - the release and rel_i ≥ 0 (3.6);
    - the first sentence of 3.7(b);
    - the restriction t|i and 3.8(a);
    - the first sentence of 4.9(a).

    The filed forms follow by forgetting P(1/2).
  - *(ii) The theorem at one sound setup (5.10(c)).* Let k be a sound bare setup in the sense of
    SpecializationToCommonQuotientsPartIV G2: Passage holds at k, and every slot good at f has a
    carrier for k. By that G2, Tight's clauses hold at k. Then Interp(k) holds (Part VII 1.5(c), its
    G1), and every family of references of every tableau of k is an award. The filed 5.10(b) follows,
    because Soundness makes every setup with P(1/2) sound.
    - *Route.* The filed route of 1.1–5.10, reading each "given Soundness" or "given Tight" clause
      it cites in its sound-setup form. The clauses through which the two enter are:
      - InterpolationByReferenceFlags 3.11(c) (Tight) and 3.12(c)(7);
      - InterpolationByReferenceFlagsPartV 2.3(a) and 5.10(b);
      - InterpolationByReferenceFlagsPartVI 1.1(a), 1.2(b), 1.3(d), 2.5(d), (f), 3.7(a), 4.8 and
        4.9;
      - InterpolationByReferenceFlagsPartVII 3.9(b), 3.10(d) and 3.12.
    - *Condition.* The design states 5.10(c) as a theorem only if each of these has its sound-setup
      form at its owner when the design is written. SCQ IV's G2 gives Tight's clauses. The G1s of
      Parts IV–VII are written for this purpose. If any is missing, the design records 5.10(c) as a
      Remark that names the missing forms (R4).
    - *Evidence.*
      - In all ten Endgame files the setup k is fixed, and Soundness and Tight enter only as class
        variables.
      - No declaration of them names another setup. None names P(1/2) (C3).
      - The universal quantifier over stations and setups appears only in the instance engine,
        which closes over the per-tableau theorem Tableau.award.
    - *Why.* The library must not carry a hypothesis of the strength of the Riemann hypothesis on
      statements that do not use it. A per-setup theorem is also what a proof of soundness at one
      setup can feed.
- **G2 (the tightening lemma in an ordered field; 0.11).**
  - *Statement.* Let K be a field with a linear order that is a strictly ordered ring, and g ∈ K.
    Let ≼, ≺ and ≲_ω be the relations at g (HyperfiniteLengthCategoriesPartII 1.1(a);
    InterpolationByReferenceFlagsPartVII 0.13). Let ε, b, λ, c, q, ρ ∈ K, and assume:
    - 0 < ε, 1 ≤ b and 0 ≤ c;
    - λ ≼ 1 and b·ε ≺ 1;
    - q + b·ρ²/2 ≲_(ε²/b) (λ + b)·2ε³·ρ.

    If 0 ≲_(ε²/b) q + c·ρ, then b·ρ ≲_ε 2c.
  - *Route* (T1, the filed route of §1(f), which is also the Lean's tighten):
    - The two hypotheses give ω ≲_(ε²/b) 0 for ω = (b·ρ − 2c − 2(λ + b)·2ε³)·ρ, by transitivity and
      sums (Part VII 0.13(a), (b)).
    - Suppose that σ = b·ρ − 2c > 0 and that ε ≼ σ. Then ρ ≥ σ/b > 0.
    - Next, ε ≤ b·ε ≺ 1, so (λ + b)·ε³ ≺ ε ≼ σ. Hence 4(λ + b)·ε³ ≤ σ/2, since s_g ≥ 2.
    - So ω ≥ σ²/(2b) > 0 and ε²/b ≼ σ²/(2b) ≤ ω. This contradicts ω ≲_(ε²/b) 0. Hence σ ≤ 0 or
      σ ≺ ε.
  - *Instance.* 1.1(f) is K = ℝˢ, g = 2, q = gap + Θ. Its hypothesis is 1.1(e), and an error tiny at
    m is ≺ ε²/b (the filed Notation). The numbers satisfy 1 ≤ b, λ ≼ 1 and b·ε ≺ 1 by W(m, ε, λ, b)
    (Part VII 1.1(b)).
  - *Comparison.* At precision 0 it is the exact implication (C10, Checks). Over an archimedean
    field the hypotheses are inconsistent.
  - *Why.* The filed 1.1(f) uses nothing of a study beyond 1.1(e), and three routes rest on it
    (1.1(f), 1.1(g), 1.2(c)(3)). It can be stated at the pins (C8). Its home is here, as only this
    part uses it. Part VII's 0.13 holds the laws of the relations, not this lemma.

## Suppliers

**On the board, earlier in the merge order than this roadmap** (ids by C2; positions in ORDER.txt).
- *HyperfiniteLengthCategoriesPartII* (accepted design; 528): 1.1(a), (b), 1.2(d), 2.6(a), (b).
- *HyperfiniteLengthCategories* (530): 3.7(a).
- *HyperfiniteLengthCategoriesPartIV* (532): 1.2, 1.3(a), 1.4(d), 2.7(a), 3.11(a), (b).
- *HyperfiniteLengthCategoriesPartVI* (534): 2.6(b), (c), 2.7(c), 3.10, 3.10(c).
- *RankAndOrderOfVanishing* (open pull request #7620; 61): 4.1, P(1/2), carried by every setup;
  named in the Conventions only (C3).

**On the board, not yet in ORDER.txt** (triage briefs; designs blocked, available or not yet written).
- *SpecializationToCommonQuotientsPartII* (DESIGN #47855): 1.1, 2.2, 4.1–4.4; its G1 (bare setups).
- *SpecializationToCommonQuotientsPartIV* (DESIGN #47885): its G2 (sound bare setups), for G1(ii)
  only. Its 6.2 is named only, with SpecializationToCommonQuotientsPartIII 4.2 (C4, C9).
- *InterpolationByReferenceFlags* (Part I; DESIGN #47862): 2.6(1)–(3), (5), 2.8(c), (d)(2), 3.9,
  3.9(a), (b), 3.11(b)(1), (4), 3.11(c), 3.12, 3.12(c)(7).
- *InterpolationByReferenceFlagsPartIII* (DESIGN #47929): 1.1(a)(2), 1.1(c)(1), (2), 3.4, 3.5,
  3.5(b)(2), (4), (5), (h), (i), (j), 4.6(e).
- *InterpolationByReferenceFlagsPartIV* (DESIGN #47969): 2.6(c), 3.9, 3.10, 4.11, 4.11(a), 4.13.
- *InterpolationByReferenceFlagsPartV* (DESIGN #47972): 1.2(a), 2.3(a), 3.6, 4.7, 4.8, 5.10, 5.10(a),
  (b).
- *InterpolationByReferenceFlagsPartVI* (target #46420; brief in board pull request #47978): 1.1,
  1.1(a), 1.2(b), 1.3, 1.3(d), 2.4, 2.5(c)–(f), 3.7(a)–(c), 4.8, 4.9(b), (c).
- *InterpolationByReferenceFlagsPartVII* (DESIGN #47981): 0.13 and 1.1–3.12 as listed in C2; its G1
  for G1 here.

Through Part VII only, and not cited here: RestrictionToSynchronizedIntervals,
RestrictionSpacesOfStations and its PartII, HorizontalLengthAndPrimeStencils and its PartII,
InternalWeakCurves, HyperfiniteLengthCategoriesPartV, ValuationsOfOrderedFields and Part II.

**On main, compared only.** CATZeroSpaces 1.3; MathematicalStatisticsFoundations 9.2;
OptimalTransport 10.4 (C10).

**Pinned libraries** (searched; C7, C10). These exist at the pins:
- Tau Ceti: `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le`
  (`TauCeti/Topology/MetricSpace/CATZero.lean`), `TauCeti.huberScore`
  (`TauCeti/Statistics/Estimation/HuberScore.lean`) and `TauCeti.moreauYosida`
  (`TauCeti/Analysis/GradientFlow/MoreauYosida/Basic.lean`). These are compared only.
- Mathlib, cited as steps of routes:
  - `Fintype.sum_sum_type`, `Fintype.sum_bool`, `Fintype.sum_unique`;
  - `Finset.sum_sub_distrib`, `Finset.sum_congr`, `Finset.sum_nonneg`, `Finset.single_le_sum`;
  - `Finset.sum_mul`, `Finset.mul_sum`, `Finset.sum_div`.
- Compared, as the filing does: `posPart` and `Set.projIcc` (Part III's scalar clamp).

Neither library has ℝˢ, R_G, setups, flags of this kind, sweeps, studies or awards, nor a
precision comparison at one element.

**Additions.** The filing asks no supplier for an addition, and none is planned. G2 uses Part VII's
0.13 relations and laws and adds one lemma of its own, here, where it is used. G1(ii) reads the
suppliers' sound-setup forms and adds nothing to them.

**Merge order.** This roadmap comes after every supplier above, Part VII last. Parts I and III–VII
and SpecializationToCommonQuotientsPartII and PartIV are not yet in ORDER.txt, and they must enter it
before this roadmap. No supplier cites this roadmap:
- The briefs of Parts I–VII list it only as a consumer.
- SCQ II and SCQ IV do not name it.
- RankAndOrderOfVanishing (#7620) and ZerosOfEllipticLFunctions (#7622) do not mention the
  interpolation theorem, reference flags, Soundness or Tight. Their READMEs at the heads were
  searched.

So there is no cycle. The two end goals sit early in the order (61 and 619). They do not consume
this part as roadmaps. The collection's assembly of the end goals from this part's headline lies
outside the board's roadmaps and is named only (C9).

## Consumers

- *No roadmap or board item cites this part by id.* Of the 260 open target and design issues, only
  this target names InterpolationByReferenceFlagsPartVIII.
- *Named only:* the collection's assembly. It installs 5.10(b) as the instance of Part VII's class,
  with Soundness and Tight among its inputs (Down/Finish.lean, finish; Down/Test.lean, arithmetic).
  Through it come the end goals ZerosOfEllipticLFunctions and RankAndOrderOfVanishing's joint
  statements, as the filing's "why" says. Write them in the Downstream consumers only.
- *Not consumers:*
  - Parts I–VII (suppliers);
  - SimultaneousVerticalRestrictionPartIII and PartIV, which cite Part VI's joint optimum;
  - the other open targets that cite Parts I, II, III or V (No merge).

## Sources

- **OAI26BSD.** OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*,
  OpenAI Math Release preprint, December 19, 2026 edition (M1; machine-written, not refereed).
  - Where: the authors' repository openai/math at commit 25d68c0, `paper.pdf`; licence class
    author-page (Apache-2.0); fetched and certified (`sources.toml`).
  - Use: the locators of C5, for comparisons only.
- **OAI26lib.** The collection's Lean library in the same repository (lean/OAI, commit 25d68c0),
  author-page, certified.
  - Keyed by RC/SQ/Endgame/Anchor.lean. The other nine Endgame files (Echo, Winter, Cashout,
    Settlement, Tighten, Tests, Solo, Ship, Close) and EllipticRank/Down/Finish.lean and Test.lean
    were read at the same commit through the sources service.
  - Cited by folder, file and declaration name (C5). None of the twelve files contains sorry, an
    axiom or native_decide.
- Roadmaps compared: CATZeroSpaces, MathematicalStatisticsFoundations, OptimalTransport (main).
- No other text is needed, and `needs-references.toml` is not written.

## Risks

- **R1. Suppliers not yet ordered.** These have blocked, available or unwritten designs and are not
  in ORDER.txt: Parts I and III–VII and SpecializationToCommonQuotientsPartII and PartIV.
  - The design cites their briefs' ids (C2).
  - Gating it needs them in the order first, Part VII immediately before this part.
  - An id that a supplier's design changes must be followed. Part VII is the heaviest supplier
    (every one of its twelve sections), and Part VI comes next.
- **R2. Ids still moving.**
  - Part VI's brief is in board pull request #47978 and has not merged.
  - Part VII's design (#47981) will fix letters that this part shares (C6), and may move its 0.13 to
    2.6(e).
  - Re-read both before writing the needs lines.
- **R3. Board-only supplier ids.** The HLC parts, SCQ II and IV and Parts I and III–VII are
  unresolved for the section check until they have pull requests. Use the forms of C2, and sign
  each name once it has an open pull request.
- **R4. G1(ii) depends on per-setup forms at the owners.** The theorem at one sound setup needs every
  "given Soundness / given Tight" clause the route cites in its sound-setup form (G1(ii) lists them).
  If one owner does not state it, 5.10(c) stays a Remark naming the missing form, and the filed
  5.10(b) is unaffected.
- **R5. A thin acceptance test.** Only G2 can be stated at the pins (C8). The headline and every
  filed statement use board carriers.
- **R6. Status.** Every filed route is written out (T1). Several rest on T2 statements of suppliers
  (Part VII 2.8, 3.9–3.12; Part I 2.8, 3.11, 3.12). The Lean is machine-written and unrefereed.
  Keep the owners' statuses and promote nothing.
- **R7. Notation load.** The filing reuses letters across sections and with its suppliers (C6). The
  worst are loss, w, s, u, e and T. A design that leaves them unfixed will be refused by reviewers.
- **R8. Sources.** Both cited texts were read legally (the authors' repository); none is missing.
