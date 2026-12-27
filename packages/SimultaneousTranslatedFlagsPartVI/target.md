Verdict: part-ii
Name: SimultaneousTranslatedFlagsPartVI
Base: SimultaneousTranslatedFlags
Owner: none

# Simultaneous translated flags, Part VI: the displacement of a gate product across divisors of the master order, the normalised loss at a slot, coarser resolutions chosen by density, payment with two small constants, and the conditions on a family at one slot and on one legal family of outputs

Filed as board issue #46808. The filed text (`packages/SimultaneousTranslatedFlagsPartVI/filed.md`)
is the specification, and the design reads all of it. This brief records the verdict. It binds the
design to the corrections and conventions C1–C10 and to the general targets G1–G3 below. The report
(`reports/TARGET-SimultaneousTranslatedFlagsPartVI.md`) records the searches, the locator checks and
the clause-by-clause checks of the filed routes. The filed routes check out: no filed statement is
false as written. One step of two routes rests on a fact that a supplier proves only inside a route;
C2 says how to write it out.

| Part | Roadmap | State on the board (2026-12-27) |
| --- | --- | --- |
| I | SimultaneousTranslatedFlags | target #46270, triaged `design` (brief on board main); DESIGN #47923 blocked, held by the operator |
| II | SimultaneousTranslatedFlagsPartII | target #46360, triaged `part-ii` (brief on board main); DESIGN #47953 blocked, held |
| III | SimultaneousTranslatedFlagsPartIII | target #46405, triaged `part-ii` (brief on board main); DESIGN #47982 blocked, held |
| IV | SimultaneousTranslatedFlagsPartIV | target #46449, triaged `part-ii` (brief on board main); DESIGN #47986 blocked, held |
| V | SimultaneousTranslatedFlagsPartV | target #46648, triaged `part-ii` (brief on board main); DESIGN #47996 blocked, held |
| VI | this roadmap | target #46808 |

**Why `part-ii`.** The filing calls itself Part VI of SimultaneousTranslatedFlags. It continues the
earlier parts in their direction:
- It uses Part II's two-way bounded tests (2.10(d)) and Part III's resolutions, densities, labels,
  tickets and thin functions (2.4, 2.5, 3.6, 3.7, 3.9). It uses Part IV's levels with an action, the
  vertical ticket, global automorphisms, constant families and torsion shifts (1.1, 1.2, 1.4, 2.6,
  3.8, 3.9). From Part V it takes the tails of a pair, actions with a cost, tests, the action at a
  slot, calibration, admissibility, payment at an index and the losses of displacement (1.1–1.3, 1.5,
  2.6, 3.8, 3.9, 4.11–4.14).
- It starts where Part V stops. Part V ends with payment at one index (its 4.13) and the losses of
  displacement (4.14). This part carries payment across every divisor of the master order. It
  normalises the loss of the action at a slot, chooses the resolution by its density, and writes the
  conditions on families that the manuscript's Theorem 4.16 concerns.
- Part I's brief asks for exactly this verdict ("each should be triaged `part-ii` on the part before
  it"), and the briefs of Parts II–V list this part as a consumer. Its base is the family's first
  part, as for Parts II–V. Its nearest supplier inside the family is Part V.

This part states no clause of M1 Theorem 4.16 and no existence of a family, as filed.

**No merge, not a duplicate.** I compared the target object by object with every open target and
design on the board, with main, with the open roadmap pull requests and with the pinned Mathlib and
Tau Ceti. The report has the detail.
- *No other filing restates any of the six files* (RankCircuits/Freeze/{Climb, Tide, Badge,
  Glowstick, Beacon, Flare}). In the board's target and design texts they occur only here. Other
  board packages cite files called Badge, Beacon or Tide, but in other folders (AX/Burke, Prism, Euc,
  Amb/Tide), with other content. `roadmaps grep` finds no SimultaneousTranslatedFlags, "allowed
  coarsening", "master order" or "Freeze/" on main or in any open roadmap pull request.
- *One open target cites this part by filed id* (Consumers): CalibrationOfShiftedHeightPartII. It
  restates nothing of it.
- *Neighbours, not overlaps.*
  - SimultaneousVerticalRestrictionPartII (triage brief) owns outputs, Wide widths, the score grid,
    compatible outputs (D1)–(D12) and the height on a section (its 1.2–1.5). 3.7 here lists
    conditions on a family of outputs; it states no law of an output.
  - Part V owns calibration and its passage under drops (its 3.8, 4.11, 4.12); 1.3(f) here applies
    4.11(d) to one loss. Part V's 4.13 owns payment at one index; 1.2 and 2.5 here chain it.
  - Part III owns enc and the resolution c_l(h) (its 2.4(a)–(c)). 2.4(f) here adds that the selected
    resolution is a multiple of c_T; G2 is its real form.
  - ArithmeticTensorProductFormulaPartIV (PR #8033) has a "calculus of payments", another object.
    SmoothedRampStatesPartIV (#47430) has a "bounded step x", a real parameter of a chord, not the
    bounded steps of 2.4.
- *Libraries.* Neither library has the doubling-chain bound of G1 or the divisor clause of G2. I
  searched Mathlib and Tau Ceti for sums under doubling weights and for every use of
  `Nat.findGreatest` with powers. Mathlib has the pieces the routes use: `dist_le_range_sum_dist`,
  `Nat.dvd_prime_pow`, `pow_dvd_pow`, `Nat.findGreatest` with `Nat.findGreatest_spec`,
  `Nat.le_findGreatest` and `Nat.findGreatest_is_greatest`.

## Corrections and conventions (binding)

- **C1 — ids.** One open target cites this part by filed § and numbered definition (Consumers):
  CalibrationOfShiftedHeightPartII cites "STF VI §6" (the shear parameter θ(u, j), Definition (2)),
  "§7, Definition (1)", "§7, Definition (2)" and "§§6, 7". Number the sections `L.k` with the filed
  number k as minor id. Keep every clause letter and every numbered definition: §3 Definitions
  (1)–(3); §4 Definitions (1)–(5); the Definition of §5; §6 Definitions (1)–(6) with (6)(i)–(v); §7
  Definitions (1)–(2) with (F1)–(F6). Say in the Conventions that "§n(x)" in the family's numbering
  is clause (x) of the section with minor id n, and "§n(m)" its Definition (m).
  - Three layers, contiguous in k and named by their mathematics, never "Layer 1 (§§1–3)":
    - Layer 1, *displacement of gate products across divisors of the master order, and the
      normalised loss at a slot* = 1.1–1.3. Filed §1, the setting and notation, is section 1.1.
    - Layer 2, *coarser resolutions chosen by density, and payment with two small constants* =
      2.4–2.5.
    - Layer 3, *conditions on a family at one slot and on one legal family of outputs* = 3.6–3.7.
  - The dependencies force the filed order (report, "Dependencies"):
    - 1.2 and 1.3 need only suppliers;
    - 2.4 needs 1.2(b); 2.5 needs 1.2(b), (c) and 2.4(b), (e);
    - 3.6 needs 1.2(b), 1.3, 2.4(g) and 2.5; 3.7 needs 3.6.

    1.3 is used first by 3.6. It sits in Layer 1 because the ids are contiguous in k, and it needs
    nothing of 1.2.
  - Filed §8 becomes the section "Relation to the manuscript" after Layer 3, as in Parts I–V. Keep its
    items (1)–(7) and say once that it is filed §8.
  - The Conventions carry the table "filed §k(x) ↦ L.k(x)" once.
  - New clauses take the next free letter of their section and are never inserted between filed
    clauses: G1 is 1.2(d), G2 is 2.4(h), G3 is 1.3(g), 3.6(e) and 3.7(d).
- **C2 — supplier ids.** The filed text cites its suppliers in the family's §k numbering. Translate
  each citation once, to the ids in the Suppliers table. Every cited id exists there with the content
  the filing uses (report). Three points need care:
  - *A fact from a route.* The routes of 2.4(f) and of the paragraph after §6 Definition (6) use
    b_T·M² ≥ M ("Part III §4, Route (c)"). Part III states the definition of b_l(h) in 2.4(c), but not
    this bound. Write the step out in 2.4 with its citations:
    - b_T·M² = depthRate(l)·boost(ver)·columnBase²·M by the definition in Part III 2.4(c);
    - depthRate(l) ≥ 1 by Part II 1.3(e), boost(ver) = 1 by Part II 1.3(c), and columnBase =
      expU(6143) ≥ 1 by RestrictionToSynchronizedIntervalsPartII 1.2.

    Add Part II 1.3(c), (e) and RestrictionToSynchronizedIntervalsPartII 1.2 to the needs of 2.4.
    3.6 then cites 2.4 for the bound.
  - *Near-standard points in the collection's universe.* 3.6 and 3.7 read the near-standard notions
    of GeometryOfPositiveForms §§1, 6(g) in the universe of HyperfiniteLengthCategories. Add
    NonstandardExtensionsAndTransfer §1.14(d) to their needs, as GeometryOfPositiveForms' brief (C5)
    and Part V's C2 (for its 4.12) say.
  - *Parts II–V.* Their briefs are on board main, and their C1 fix the ids used here (minor id =
    filed number). Recheck if a design of theirs renumbers (Risks).
- **C3 — one symbol, one meaning.** The filing reuses letters inside this part and against its
  suppliers. The Conventions rename each clash once, mention the filed letter, and keep the letters
  that consumers cite in the sense they cite.
  - *Keep, because a consumer cites them or a supplier froze them:* θ(u, j), disp(s, o), (T, 𝒴) and
    (F1)–(F6) (CalibrationOfShiftedHeightPartII); W(n), D, *D, κ_θ, σ, Q, N_x, Φ (GeometryOfPositiveForms);
    outputs o = (Y, K), Wide, height_x and (D1)–(D12) (SimultaneousVerticalRestrictionPartII); B =
    Q_27000000, stamps, ticket_l(c, j), η_T, c_T, λ_T, b_l (Parts III–IV); R_g, val, res_g, ofReal
    (HyperfiniteLengthCategoriesPartII); the drop δ_g (MinimalCostLiftsPartII 1.4(c)); ε = 1/Q_1800
    and ε′ = 1/Q_1700.
  - *Rename here:*
    - k is the depth of the master order d = ℓ^k (1.1, 1.2, 2.5) and the steps of Part IV (2.4(a)).
      Part IV's C3 keeps k for steps, so rename the depth (the Lean's depthN(E)) as Part IV's design
      does.
    - d is the master order (1.2, 2.4–2.5, 3.6(6)(v)) and the distance on Pt(V(s)) (3.6(5)), both in
      one section. Keep d for the distance of arenas (HyperfiniteLengthCategoriesPartVI 1.2) and write
      the master order masterN(E), with its cast M, as RestrictionToSynchronizedIntervalsPartII 1.3(c)
      names it; or the reverse. Choose once.
    - n is the exponent in b = a·ℓ^n (1.2), the finite index set of W(n) (1.3(f)), n_E (3.6) and a
      standard natural in the route of 2.5. Keep n for index sets, as GeometryOfPositiveForms does.
    - K is the coefficient of the uniform payment bound (2.5, 3.6(d)), the flags K_x of an output (3.7),
      the field K_E and the second loss in Part V 4.11(d) as quoted in the route of 1.3(f). Rename the
      coefficient (the Lean writes it inside Banked).
    - Y is the family of points of 1.3(f) and 3.6 and the slot flags Y_s, Y^p of an output (3.7). Keep
      SimultaneousVerticalRestrictionPartII's (Y, K) for outputs and rename the family of points.
    - ρ is the coefficient of 1.2(c) and 2.5(d) and the Galois family ρ_T(j̄) of Part IV (3.6(5)); ϱ is
      the bound in 2.5(a). Rename the coefficient.
    - θ is the cost of an action with a cost R = (α, θ) (1.2, 2.5), the shear parameter θ(u, j) and
      the index of κ_θ. Keep θ for the shear and κ_θ. Write the cost with the letter Part V's design
      adopts for it.
    - t is the function of 1.2(a), a torsion tuple in Pad(E) and a spectator family of them (2.4), and
      a two-way bounded test (3.6(6)(iv)). Rename the test or the torsion tuples.
    - δ is the additive constant of 1.2(c) and the drop δ_g (1.3). Part V's C3 already renames
      δ-calm. Rename the constant.
    - x is the vector of 1.3(f) and 3.6(6)(iv), the target of 2.4(f), (g), a real number in
      3.6(6)(iii), the width of a section in 3.7, and 1/(2η) in the route of 1.3(e). Keep x for widths
      and calibration vectors (SimultaneousVerticalRestrictionPartII, Part V), and rename the target of
      2.4.
    - c abbreviates c_T in 2.4–3.6, while (a, b, c) are the coordinates of W(n) and (a_s, b_s) the band
      of a slot in the same section. Keep the subscript T throughout 3.6.
    - J is the size Q_200 and the loss J of Part V 4.11(d) and 4.12 Definition (2), quoted in 1.3(f)
      and 3.6(6)(iv). Say once that the quoted letters are Part V's.
    - Q_i are the sizes, Q is GeometryOfPositiveForms' trace functional, QS_i the scales. Keep all
      three; the subscript separates them. σ here is the swap of GeometryOfPositiveForms §6, never a
      Galois element (Part IV's C3 letter) nor the Gaussian parameter of gtail(σ, a) (rename the
      latter, or say so).
  - *Words.* Keep the filed words with one Conventions sentence each, or rename where said:
    - *level*: Part V's C3 lists four senses (a level l, a level with an action, "of the master
      level", a stamp of level N₀). This part adds a fifth: "the gate product at the level r" and "the
      choice of a level by its density", for r ∈ ℕˢ dividing d. Call such r a *resolution*, as Part
      III calls c_l(h), and title 2.4 accordingly ("coarser resolutions", "the choice of a resolution
      by its density").
    - *bounded step*: a single j ∈ ℤˢ with |j| ≤ shearBase·Q_26000000, not a family of *steps*
      (Part IV's internal maps Spect →ᵢ ℤˢ), nor Part IV's *tunable* steps (shearBase·Q_80000000).
      Say so, or rename it (the Lean calls it Jet).
    - *paid*, *payment*: Part V 4.13, payment at an index; not ArithmeticTensorProductFormulaPartIV's
      calculus of payments.
    - *calibrated*: Part V 3.8 and 4.12; not the calibration of CalibrationOfShiftedHeight §6,
      ExtractionOfGaussianFlagsPartV §13 or SmoothedRampStatesPartIV §7.
    - *tracks*: MinimalCostLiftsPartII 1.3, not MinimalCostLifts 3.3.
- **C4 — the class of place data.** It is LocalDifferentsThroughEmbeddings §3.8(b). Keep it, as
  filed, on exactly 1.3(c), 3.6 Definition (6) with 3.6(b), (d), and 3.7 Definition (2) with 3.7(b),
  (c). 3.6 Definition (5), 3.6(a), (c) and 3.7 Definition (1), 3.7(a) take no class. SimultaneousVerticalRestrictionPartII
  states its Definition 2 (compatible outputs) given the class, so (F2) needs it too. No statement may
  discharge the hypothesis silently. G3 records the unconditional forms through LocalDifferentsThroughEmbeddings
  §3.8(g), whose collection instance is OAI26lib Place/Complete (placeAPI). No item takes box stock.
- **C5 — locators.**
  - The manuscript (OAI26BSD) is cited by printed number and page. Definition 4.3 is on p. 119, and
    the squared distance on pairs before Theorem 4.16, with Theorem 4.16, on p. 125. Its clauses
    (1)–(4) with displays (4.2)–(4.4) are on p. 126, Definition 4.73 and Theorem 4.74 on p. 207,
    Theorem 4.75 with display (4.5) on p. 209, and Section 7.6.1 on p. 479. Definition 3.18 and
    Lemma 3.19 enter only through Part V's "Relation to the manuscript".
  - The filed `file:line` Source lines are lines of Lean files and may not appear in the roadmap. Cite
    OAI26lib by folder, file and declaration name in plain type, as Parts I–V do. For example:
    Climb (ladder_aux, rung, climb_to, rung_le, levelCharge, doubles, Reef.climb); Tide (skim, toll,
    tideAt, tide, legal_tideAt, legal_tide, tideAt_eq, tide_apply, skim_dock, skim_tide,
    tide_calibrated); Badge (Jet, badgeAt, badge, badgeWith, heat, High, billAt, billAt_formula,
    High.bill_le, High.buoy, High.batten, select, select_limited, select_spec, …); Glowstick (chill,
    drip, Reef.Banked, Banked.standard, jitter, badge_add, climb_small, badge_coarse); Beacon (idir,
    idir_spike, phase, antiTest, Dome, Remote, Beacon, Beacon.single, charge_rate, Beacon.banked);
    Flare (display, legal_display, Flare, Flare.pt, legal_pt, beacon, remote).
  - The filed Mathlib file-and-line pointers become declaration names: `dvd_prime_pow`,
    `Nat.dvd_prime_pow`, `pow_dvd_pow`, `pow_lt_pow_iff_right₀`, `pow_le_pow_iff_right₀`, `add_smul`,
    `Pi.single`, `Pi.basisFun`, `Pi.basisFun_apply`, `ProbabilityTheory.gaussianReal`,
    `MeasureTheory.UnifIntegrable`, `MeasureTheory.UniformIntegrable`,
    `MeasureTheory.uniformIntegrable_iff`, `Matrix.PosDef`,
    `FirstOrder.Language.Ultraproduct.boundedFormula_realize_cast`, `ArchimedeanClass.stdPart`,
    `ArchimedeanClass.mk_sub_pos_iff`. Lean core supplies `Nat.le_of_dvd` and `Nat.pos_of_dvd_of_pos`.
    Tau Ceti supplies `Matrix.riemDist` and `Matrix.riemDist_sq_eq_sum_roots`. All were found at the
    pins (report).
- **C6 — the conventions of Parts I–V apply.** Follow the C1 ids of Parts I–V, and the renamings of
  their C3 where this part uses their objects. Part V's renamings of s_X, the tests T_c(v, t) and the
  action at a slot R_g(T, s) carry over to every formula here.
- **C7 — status words and Suggested.lean.**
  - The statuses are the filed ones. 1.2: T1. 1.3: definitions; T1. 2.4: definitions; (a), (d)
    cited; otherwise T1. 2.5: definition; T1. 3.6: definitions; T1. 3.7: definitions; T1. G1–G3 are
    argued here.
  - `Suggested.lean` states G1 and G2. Both are statable at the pins with Mathlib alone:
    `PseudoMetricSpace`, `dist`, `Nat.Prime`, `Nat.findGreatest` and the reals. Import
    `Mathlib.Topology.MetricSpace.Pseudo.Basic`, `Mathlib.Data.Nat.Prime.Basic`, `Mathlib.Data.Nat.Find`
    and, if the reals are needed separately, `Mathlib.Basic.Real.Basic`. `Mathlib.Data.Real.Basic` is
    a deprecated module at the pin. No definition of its own is needed beyond the selected exponent,
    a `Nat.findGreatest` term.
  - The filed headlines need R_g, arenas, boards, slots and the internal universe: 1.2(c), 1.3(f),
    2.4(f), 2.5(d), (e), 3.6 Definitions (5), (6) and 3.7 Definition (2). These are roadmap
    definitions far from simple, so the headlines stay in the README, and "How to read the build"
    says so. G3 likewise.
- **C8 — boundaries in the Summary.** Say what this part does not state:
  - any clause of M1 Theorem 4.16 and the existence of a family as in 3.7 Definition (2) (later
    assertions, outside this part);
  - arenas, points, tails, owe, d, d₁, views, volume views and unit points (HyperfiniteLengthCategoriesPartVI
    1.1–1.2, 2.5, 3.9–3.10); scales, R_g, legal residues and the descent of a legal function
    (HyperfiniteLengthCategoriesPartII 1.1–1.2, 2.6–2.7, 4.13(e), 5.14); transfer and legality
    (HyperfiniteLengthCategories 2.5, 3.6–3.7, 4.9–4.11); fitting (HyperfiniteLengthCategoriesPartIV
    4.12(a));
  - losses and isomorphisms of arena objects (RestrictionToSynchronizedIntervals §§1.2, 2.4); act,
    fitting, tracking, drops and refinement (MinimalCostLiftsPartII 1.2–1.4);
  - W(n), D, κ_θ, σ, Q and near-standard points (GeometryOfPositiveForms §§1, 3(c), 6); the Gaussian
    hinge (ExtractionOfGaussianFlags §1.2); slots and Good (RestrictionSpacesOfStations §1.6); the
    low palette (SimultaneousVerticalRestriction 1.6); outputs and compatibility
    (SimultaneousVerticalRestrictionPartII 1.2–1.5); named sizes, the master order and the camp
    (RestrictionToSynchronizedIntervalsPartII 1.2, 1.3(c), 3.9(a));
  - tests (Part II); resolutions, labels, tickets and thin functions (Part III); levels with an
    action, the vertical ticket, gl_T, pl and torsion shifts (Part IV); actions with a cost,
    calibration, admissibility, payment at an index and L_u (Part V);
  - the class of place data (LocalDifferentsThroughEmbeddings §3.8).
- **C9 — the comparison with the manuscript.** Filed §8 checks out against M1 (report). Theorem 4.16
  has the parameter box W⁻¹ ≤ h, v ≤ W and the score grid of ⌈Q(1.131)⌉ intervals. Its clause (1)
  has the bound 2^(r_alg)·h·Tr C + o(1), with the improvement for diagonal C. Clause (2) has
  display (4.2) and its remote minimum, clause (3) has (4.3) with θ = j/(B·√u), and clause (4) has
  J_l(Z) = d₁(Z, T_l Z)/(4η), a_l = v·lᵀCl and (4.4). Theorem 4.75 states the stationary
  calibration with display (4.5), the coefficient tending to 1/2 and the midpoint error O(W^(−1.96)).
  Section 7.6.1 drops the factor 2^(r_alg) for scalar C. The section stays a comparison in the
  author's words, with the locators of C5 and no status. Item (7) stays: 1.2, 2.4 and 2.5 have no
  counterpart in Theorems 4.16 and 4.75.
- **C10 — sizes.** Keep the collection's constants as filed: J = Q_200, the depth with cast J⁸,
  ε = 1/Q_1800, ε′ = 1/Q_1700, QS_3000, gS = QS_1000000, B = Q_27000000, bounded steps at
  shearBase·Q_26000000, the coefficient 20 in 3.6(6)(v), and G = SlackS_600000000. Write every size
  inequality, as the filed routes do, citing HyperfiniteLengthCategoriesPartII 5.14(b)–(d) and
  RestrictionToSynchronizedIntervalsPartII 1.2 for the gaps. Keep the remark of 2.4(g) that x ≤ 1 is
  a hypothesis and not a consequence of x ≼ 1. Keep the paragraph after 3.6 Definition (6): its
  range h_T(r) ≼ 1 is strictly wider than h_T(r) ≤ 1, and (5), (6) are independent conditions. Keep
  the Check of 3.7: (F5) and (F6) concern disjoint sets of slots.

## Scope

**What this part owns.** Three layers, in the filed order (C1).

1. *Layer 1, displacement of gate products across divisors of the master order, and the normalised
   loss at a slot* (1.1–1.3).
   - 1.1: the setting, with the notation taken from each supplier (C2, C3) and the sizes of C10.
   - 1.2: (a) legal descent against a moderate majorant, (b) divisors of the master order and the
     doubling inequality, (c) the headline; G1 as (d).
   - 1.3: the volume views and the drop δ_g (Definition (1)), the rate τ_g (2), the normalised loss
     nl_g(s, u) (3); legality (a), the formula (b), the identification with L_u given the class (c),
     commutation with the drop (d), tracking (e), the headline (f); G3 as (g).
2. *Layer 2, coarser resolutions chosen by density, and payment with two small constants* (2.4–2.5).
   - 2.4: bounded steps, the gate products m_T(r, j), m_T(j), m_T(j, t), allowed coarsenings, tickets
     and sel_T (Definitions (1)–(5)). The clauses are (a), (b), the ticket formula (c), the stamps (d),
     safety (e), the headline (f) and (g), with b_T·M² ≥ M written out (C2); G2 as (h).
   - 2.5: the uniform payment bound; (a)–(c) and the headlines (d), (e).
3. *Layer 3, conditions on a family at one slot and on one legal family of outputs* (3.6–3.7).
   - 3.6: internal extensions of integer directions, the shear parameter, the point (−1, 1, I), the
     parameter space (Definitions (1)–(4)), the headlines (5) and (6) with the paragraph after (6);
     (a)–(d); G3 as (e).
   - 3.7: disp(s, o) (Definition (1)) and the headline Definition (2), with (F1)–(F6); (a)–(c), the
     Check; G3 as (d).
4. *Relation to the manuscript* (filed §8), items (1)–(7) (C9).

**What it does not own** (C8). Everything the filed "Owned elsewhere" paragraph lists, at the ids of
the Suppliers table.

**Additions to suppliers.** None. The filing asks none. Every object the routes take from a
supplier is stated where the filed text cites it, at the ids of the Suppliers table (report). The
one exception is the bound b_T·M² ≥ M, which Part III proves only in a route: this part writes it
out from statements (C2) rather than asking Part III for a clause.

## Final targets

Notation is the filed text's after C3. z is an archive with environment E, T a level with an action,
g a scale, V an object of an arena at g, and ≼, ≺, ≲, ≈ and st are those of Part V 1.1. Locators
are files and declarations of OAI26lib under `lean/OAI/NumberTheory/RankCircuits`.

1. **Displacement between two divisors of the master order** (filed §2(c), item 1.2(c); headline).
   Let R be an action with a cost on V for E with pairwise displacement Δ_X (Part V 1.3), a | b and
   b | d, ρ, δ ∈ ℝˢ nonnegative with the depth, ρb² and δ g-moderate, and y a tuple of lifts. Suppose
   that for every r with a | r and r | b, X is paid at r with bound res_g(δ + ρr²) and y is admissible
   at r (Part V 3.9, 4.13). Then Δ_X(mark(a, y), mark(b, y)) ≤ res_g(C′_E·(depth·δ + ρb²)). Status:
   T1. Locator: Freeze/Climb (Reef.climb).
2. **Calibration under a drop of precision** (filed §3(f), item 1.3(f); headline). Let gS ≤ g ≤ G, n
   a finite set, Y : W(n) → Pt(V(s)) with every Y(p) fitting g, x ∈ ℝⁿ and u a board function. If
   δ_g∘Y is calibrated for (x, nl_g(s, u)) (Part V 3.8 Definition (4)), then Y is calibrated for
   (x, nl(s, u)). This holds at every slot, live or not, and for x = 0. Status: T1. Locator:
   Freeze/Tide (tide_calibrated).
3. **The choice of a resolution by its density** (filed §4(f), item 2.4(f); headline). If η_T ≤ x and
   x ≼ 1, then r = sel_T(x) = enc(b_T, x) satisfies c_T | r, r | d and h_T(r) ≤ x < h_T(r)·ℓ̂², where
   h_T(r) = b_T·r². With x ≤ 1 in place of x ≼ 1 it is 2.4(g). Status: T1. Locator: Freeze/Badge
   (select_limited, select_spec).
4. **Displacement between divisors under the uniform payment bound** (filed §5(d), item 2.5(d);
   headline). Let X satisfy the uniform payment bound for R and T (QS_3000 ≤ g, and one K ≥ 0 with
   K ≼ 1 such that X is paid at every r | d with h_T(r) ≤ 1 with bound res_g(ε + K·h_T(r))). Let a | b,
   b | d, h_T(b) ≤ 1 and y a tuple of lifts admissible at every r with a | r | b. Then val Δ_X(mark(a,
   y), mark(b, y)) ≼ depth·ε + h_T(b). Status: T1. Locator: Freeze/Glowstick (climb_small).
5. **Displacement at a coarsening** (filed §5(e), item 2.5(e); headline). Under the uniform payment
   bound, for a bounded step j and an allowed coarsening b with h_T(b) ≤ 1: val Δ_X(m_T(j),
   m_T(b, j)) ≼ ε′ + h_T(b). Status: T1. Locator: Freeze/Glowstick (badge_coarse).
6. **The one-sided shear bound** (filed §6 Definition (5), item 3.6 Definition (5); headline
   definition, no class). Y : *W(n_E) → Pt(V(s)) satisfies it if for all near-standard p, q and every
   j ∈ ℤˢ with θ = θ(a_s, j) ≼ 1: d(α_G(s, ρ_T(j̄))Y(p), Y(q)) ≲ res_G(*D(*κ_θ(p), *κ_0(q))). Locator:
   Freeze/Beacon (phase, Remote).
7. **The five slot conditions** (filed §6 Definition (6), item 3.6 Definition (6); headline
   definition, given the class). (i) isometry on near-standard points (Part V 4.12 Definition (1));
   (ii) Y(p) ∼ Y(q) (Part V 1.2); (iii) the hinge from Y(0) to Y(std(−1, 1, I)) at every real shift x
   is ≈ ofReal(gtail(√2, x)), with gtail the real Gaussian hinge tail of ExtractionOfGaussianFlags
   §1.2; (iv) calibration on near-standard points for (std(v_ℝ), nl(s, T_c(v̂, t))) for every nonzero
   v : n_E → ℤ and every two-way bounded test t, both clauses of Part V 4.12 Definition (2); (v) at a
   live slot, payment at every r | d with h_T(r) ≼ 1 with bound res_G(ε + 20·*Q(*σ(p))·h_T(r)).
   Locator: Freeze/Beacon (Beacon, Beacon.single, charge_rate, Beacon.banked).
8. **One legal family of outputs with its conditions** (filed §7 Definition (2), item 3.7
   Definition (2); headline definition, given the class). A level with an action T and a map 𝒴 from
   *W(n_E) to the outputs for z with (F1) legality, (F2) compatibility at near-standard p, (F3)
   height_x(K^p_x) ≲ res_G(2^(r_E)·*Q(p)) for Wide x, (F4) height_x(K^p_x) ≲ res_G(*Q(p)) at diagonal
   p, (F5) Definition (6) at every slot Good at gS, (F6) Definition (5) at every slot of the low
   palette. One T serves all p and all slots. Locator: Freeze/Flare (Flare, Flare.pt, legal_pt,
   beacon, remote).
9. **G1 — displacement along a doubling chain and across divisors of a prime power, real form** (new
   clause 1.2(d); Suggested.lean). Let X be a pseudometric space (Mathlib `PseudoMetricSpace`) and
   C, δ, ρ ≥ 0 real numbers.
   - (i) *Chains.* Let n ∈ ℕ, x : ℕ → X and s : ℕ → ℝ with s(0) ≥ 0 and 2·s(i) ≤ s(i + 1) for every
     i < n. If dist(x(i), x(i + 1)) ≤ C·(δ + s(i)) for every i < n, then dist(x(0), x(n)) ≤
     C·(n·δ + s(n)).
   - (ii) *Divisors of a prime power.* Let ℓ be a prime, k ∈ ℕ, a, b ∈ ℕ with a ∣ b and b ∣ ℓ^k, and
     f : ℕ → X. If dist(f(r), f(r·ℓ)) ≤ C·(δ + ρ·r²) for every r with a ∣ r and r·ℓ ∣ b, then
     dist(f(a), f(b)) ≤ C·(k·δ + ρ·b²).

   Routes (checked in the report).
   - (i): s(i) ≥ 0 for i ≤ n by induction, so s(i) ≤ s(i + 1) − s(i) and Σ_(i<n) s(i) ≤ s(n) − s(0)
     ≤ s(n). With `dist_le_range_sum_dist`, dist(x(0), x(n)) ≤ Σ_(i<n) C·(δ + s(i)) ≤ C·(n·δ + s(n)).
   - (ii): b = a·m with m ∣ ℓ^k, so m = ℓ^n with n ≤ k (`Nat.dvd_prime_pow`), and a > 0 as b > 0.
     Apply (i) to x(i) = f(a·ℓ^i) and s(i) = ρ·(a·ℓ^i)². Here 2·s(i) ≤ s(i + 1) because ℓ² ≥ 2
     (`Nat.Prime.two_le`), and for i < n both a·ℓ^i and a·ℓ^(i+1) divide b (`pow_dvd_pow`). Then n·δ
     ≤ k·δ.

   Filed 1.2(c) is (ii) for the displacement Δ_X of an action with a cost, at d = ℓ^k, with values in
   R_g. There the legal descent 1.2(a) (HyperfiniteLengthCategoriesPartII 4.13(e)) replaces induction
   over a hyperfinite chain, and Part V 4.13(b) supplies the step bound. The design may also state
   (i) for a function with values in a linearly ordered field that vanishes on the diagonal and
   satisfies the triangle inequality, by the same route. Only the real form is statable at the pins.
10. **G2 — the choice of a resolution, real form** (new clause 2.4(h); Suggested.lean). Let p be a
    prime, k ∈ ℕ, β > 0 and T real, and c ∈ ℕ with c ∣ p^k and β·c² ≤ T < β·(p^k)². Let i be the
    greatest i ≤ k with β·(p^i)² ≤ T (Mathlib `Nat.findGreatest`) and r = p^i, so that r is
    P(β, T, p, k) of Part III 2.4(a). Then c ∣ r, r ∣ p^k and β·r² ≤ T < β·r²·p².

    Route (checked in the report). c = p^j with j ≤ k (`Nat.dvd_prime_pow`). The condition holds at
    j, so j ≤ i (`Nat.le_findGreatest`) and c ∣ r (`pow_dvd_pow`). It holds at i
    (`Nat.findGreatest_spec`). It fails at k, so i < k and it fails at i + 1
    (`Nat.findGreatest_is_greatest`), which is T < β·r²·p². Part III 2.4(a) states the last two
    clauses under β ≤ T. The new clause is c ∣ r, and filed 2.4(f) is its transfer at p = ℓ, the
    depth, β = b_T and c = c_T, where x ≼ 1 gives x < b_T·M² (C2).
11. **G3 — the items given the class, unconditionally** (new clauses 1.3(g), 3.6(e), 3.7(d); README
    only). LocalDifferentsThroughEmbeddings §3.8(g) proves the class of place data. Read at that
    instance:
    - 1.3(g): for every live slot s, scale g ≤ G, board function u and X ∈ Pt(V_g(s)),
      nl_g(s, u)(X) = τ_g·s_X(u) for the action at a slot. That action is an action with a cost by
      Part V's G4 (its 2.6(e)).
    - 3.6(e): 3.6(b) and (d) hold for every family satisfying Definition (6) at that instance.
    - 3.7(d): 3.7(b) and (c) hold for every family as in Definition (2) at that instance.

    Route: C4. The filed clauses stay as filed, with the hypothesis.

## Suppliers

**Merge order** (ORDER.txt, 664 lines).
- Placed: HyperfiniteLengthCategoriesPartII (528), NonstandardExtensionsAndTransfer (529),
  HyperfiniteLengthCategories (530), HyperfiniteLengthCategoriesPartIV (532),
  HyperfiniteLengthCategoriesPartVI (534), RestrictionSpacesOfStations (625), ExtractionOfGaussianFlags
  (627), LocalDifferentsThroughEmbeddings (638), RestrictionToSynchronizedIntervals (644),
  RestrictionToSynchronizedIntervalsPartII (656).
- Not placed yet: SimultaneousTranslatedFlagsPartII–V, MinimalCostLiftsPartII, GeometryOfPositiveForms,
  SimultaneousVerticalRestriction and SimultaneousVerticalRestrictionPartII.
- Place this roadmap after all of them and before CalibrationOfShiftedHeightPartII. No supplier
  cites this roadmap as a supplier: the briefs of Parts I–V, MinimalCostLiftsPartII,
  GeometryOfPositiveForms, SimultaneousVerticalRestriction and SimultaneousVerticalRestrictionPartII
  list it as a consumer, and the filed texts of the placed suppliers do not mention it. So there is no
  cycle.

| Supplier | Where it is | Filed citation → id at the supplier |
| --- | --- | --- |
| SimultaneousTranslatedFlagsPartII | triage brief on board main; DESIGN #47953 held | §10(d) → 2.10(d) (two-way bounded tests); §3(c), (e) → 1.3(c), (e) for the bound of C2 |
| SimultaneousTranslatedFlagsPartIII | triage brief on board main; DESIGN #47982 held | §1 → 1.1; §2(f) → 1.2(f); §4(b)–(d) → 2.4(b)–(d); §5(f) → 2.5(f); §6 → 3.6; §7, (a), (e), (f) → 3.7, (a), (e), (f); §9(e) → 3.9(e) |
| SimultaneousTranslatedFlagsPartIV | triage brief on board main; DESIGN #47986 held | §1 → 1.1; §2, (a) → 1.2, (a); §4 → 1.4; §6 → 2.6; §8 → 3.8; §9, (d) → 3.9, (d) |
| SimultaneousTranslatedFlagsPartV | triage brief on board main; DESIGN #47996 held | §1 → 1.1; §2 → 1.2; §3, (a) → 1.3, (a); §5 Definition (4) → 1.5 Definition (4); §6 Definitions (1), (2) → 2.6 Definitions (1), (2); §8 Definition (4) → 3.8 Definition (4); §9 → 3.9; §11(c), (d) → 4.11(c), (d); §12 Definitions (1), (2) → 4.12 Definitions (1), (2); §13, (b), (c) → 4.13, (b), (c); §14 → 4.14; §15 → its "Relation to the manuscript"; G4 → 2.6(e) |
| HyperfiniteLengthCategories | accepted board design; ORDER 530 | §5 → 2.5; §§6, 7 → 3.6, 3.7; §9(b)–(d) → 4.9(b)–(d); §10(b) → 4.10(b); §11(a), (c) → 4.11(a), (c) |
| HyperfiniteLengthCategoriesPartII | accepted board design; ORDER 528 | §1 → 1.1; §2, (b), (d) → 1.2, (b), (d); §6, (a), (b) → 2.6, (a), (b); §7, (a)–(c) → 2.7, (a)–(c); §13(e) → 4.13(e); §14, (b)–(d) → 5.14, (b)–(d) |
| HyperfiniteLengthCategoriesPartIV | accepted board design; ORDER 532 | §12(a) → 4.12(a) (every flag fits G) |
| HyperfiniteLengthCategoriesPartVI | accepted board design; ORDER 534 | §§1, 2 → 1.1, 1.2; §5(d) → 2.5(d); §9, (a) → 3.9, (a); §10 → 3.10 |
| RestrictionToSynchronizedIntervals | open PR #9486; ORDER 644 | §2(b), (c) → §1.2(b), (c); §4(c) → §2.4(c) |
| RestrictionToSynchronizedIntervalsPartII | board package; ORDER 656; no PR | §2 → 1.2; §3(c) → 1.3(c); §9(a) → 3.9(a) |
| MinimalCostLiftsPartII | triage brief; DESIGN #47010 available | §2(d) → 1.2(d); §3(a), (c) → 1.3(a), (c); §4, (c), (d) → 1.4, (c), (d) |
| GeometryOfPositiveForms | triage brief; DESIGN #47315 blocked | conventions; §§1, 3(c), 6, 6(b), (e), (g) as filed (its C1 freezes the filed ids); through NonstandardExtensionsAndTransfer §1.14(d) (C2) |
| ExtractionOfGaussianFlags | open PR #9330; ORDER 627 | §2 → §1.2 (the real Gaussian hinge tail(σ, a)) |
| RestrictionSpacesOfStations | open PR #9131; ORDER 625 | §6(a) → §1.6(a) (slots, bands, Good_g) |
| SimultaneousVerticalRestriction | triage brief; DESIGN #47932 blocked | §6, Definitions (2), (3), (b) → 1.6, Definitions (2), (3), (b) (the low palette) |
| SimultaneousVerticalRestrictionPartII | triage brief; DESIGN #47947 blocked | §2 → 1.2 (outputs); §3(3), (5) → 1.3 Definitions (3), (5) (score grid, Wide); §4 Definition 2, (D1)–(D12) → 1.4 Definition 2 (given the class); §5(1) → 1.5 Definition (1) (height_x) |
| LocalDifferentsThroughEmbeddings | open PR #9539; ORDER 638 | §8(b) → §3.8(b) (the class); §3.8(g) for G3 |
| NonstandardExtensionsAndTransfer | open PR #8484; ORDER 529 | §1.14(d) for 3.6 and 3.7 (C2) |

**Citation form.** Follow Parts I–V's briefs.
- Sign the names that have an open PR: `RestrictionToSynchronizedIntervals §1.2(b)`,
  `RestrictionSpacesOfStations §1.6(a)`, `ExtractionOfGaussianFlags §1.2`,
  `LocalDifferentsThroughEmbeddings §3.8(b)`, `NonstandardExtensionsAndTransfer §1.14(d)`.
- Board-only suppliers take the board's bare form on the Needs lines and in the Dependencies together,
  while they have no PR: Parts II–V, HLC I, II, IV and VI, RestrictionToSynchronizedIntervalsPartII,
  MinimalCostLiftsPartII, GeometryOfPositiveForms, SimultaneousVerticalRestriction and
  SimultaneousVerticalRestrictionPartII.
- If the section check refuses a bare name of a supplier that is neither in ORDER.txt nor in a PR,
  take it off the Needs lines. That covers Parts II–V, MinimalCostLiftsPartII, GeometryOfPositiveForms
  and SimultaneousVerticalRestriction I–II. List it signed in that layer's per-section Dependencies
  paragraph, with a Conventions sentence that says so.
- Re-check `open-pull-requests.md` each round and sign a name once its PR opens.

**Library, cited and not restated** (each name found at the pins).
- Mathlib: `dist_le_range_sum_dist`, `Nat.dvd_prime_pow`, `dvd_prime_pow`, `pow_dvd_pow`,
  `Nat.Prime.two_le`, `Nat.findGreatest`, `Nat.findGreatest_spec`, `Nat.le_findGreatest`,
  `Nat.findGreatest_is_greatest` (G1, G2, 1.2(b), 2.4(f)); `pow_lt_pow_iff_right₀`,
  `pow_le_pow_iff_right₀` (2.4(f)); `add_smul` (2.5(c)); `Pi.single`, `Pi.basisFun`,
  `Pi.basisFun_apply` (3.6(a)); `ProbabilityTheory.gaussianReal` (through ExtractionOfGaussianFlags
  §1.2); `MeasureTheory.UnifIntegrable`, `MeasureTheory.UniformIntegrable`,
  `MeasureTheory.uniformIntegrable_iff` and `Matrix.PosDef` (comparisons in the Relation to the
  manuscript).
- Lean core: `Nat.le_of_dvd`, `Nat.pos_of_dvd_of_pos` (1.2(b)).
- Tau Ceti: `Matrix.riemDist`, `Matrix.riemDist_sq_eq_sum_roots` (comparison in the Relation to the
  manuscript).

## Consumers

These board targets cite this part by filed id. Each is open and comes later than this roadmap, and
none restates a clause of it. Its design should translate the ids by C1.
- **CalibrationOfShiftedHeightPartII** (#47029, "STF VI"): §6 (the shear parameter θ(u, j), 3.6
  Definition (2)); §7 Definitions (1) and (2) (disp(s, o) and the legal families of outputs (T, 𝒴)
  with (F1)–(F6), 3.7); §§6, 7 on several Needs lines.

The filed "Why it matters" paragraph names further downstream assertions that use 3.7 Definition
(2) and obtain 3.6 Definition (6) under further inputs. No board target files them yet. Further up,
the programme ends in ZerosOfEllipticLFunctions and RankAndOrderOfVanishing, which are named only.

## Sources

- **OAI26BSD.** OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*,
  OpenAI Math Release preprint, December 19, 2026 edition (M1). Repository openai/math, commit
  25d68c0, file paper.pdf, Apache-2.0. Recorded in `sources.toml` as author-page, certified (same key
  and file as in the manifests of Parts I, II and V). Locators of C5, checked against the printed
  running heads. Comparison only, never a route input.
- **OAI26lib.** The formal library in the same repository, lean/OAI/NumberTheory/RankCircuits, commit
  25d68c0, Apache-2.0. Recorded in `sources.toml` as author-page, certified, keyed by Freeze/Climb.lean
  (same key as in Parts I, II and V).
  - The six restated files are Freeze/{Climb, Tide, Badge, Glowstick, Beacon, Flare}, with the support
    file Place/Complete (placeAPI). Each was read through the sources service.
  - None of the six contains `sorry`, `admit`, `native_decide` or an axiom. Every one of the 70 filed
    declaration locators points at the declaration it names, and so does Place/Complete's (report).
  - The six files have the same blob hashes at 25d68c0 and at the repository's head 0364b3e
    (2026-12-27).
  - Cited by path and declaration name, never by line.
- Mathlib and Tau Ceti, by declaration, at the pins (Suppliers).
- No book or paper is cited, and none is needed: every route is written out, and G1–G3 are proved
  from the libraries and the suppliers. Nothing was missing, so no `needs-references.toml` was
  written.

## Risks

- **R1 — the operator's hold on the family.** The designs of Parts I–V (#47923, #47953, #47982,
  #47986, #47996) are blocked with the same comment: they follow the collection's December 19 proofs,
  and the family is being re-planned to follow its December 25 proof for abelian varieties over number
  fields. This part follows the same December 19 manuscript, so its design job will most likely be
  held too. The verdict does not depend on the hold, and the six restated Lean files are unchanged at
  the repository's head. A re-plan may still renumber or regroup Parts I–V, and then C2's table must
  be redone.
- **R2 — supplier readiness (a merge-order hold, not a design defect).** Eight suppliers have no ORDER
  line yet: Parts II–V, MinimalCostLiftsPartII, GeometryOfPositiveForms, SimultaneousVerticalRestriction
  and SimultaneousVerticalRestrictionPartII. All have briefs with frozen ids, so this part can be
  designed against them, but it cannot merge before them.
- **R3 — the internal universe.** Everything except G1 and G2 needs R_g, arenas, boards, slots and
  transfer, far above the libraries, so Suggested.lean carries only G1 and G2 (C7).
- **R4 — notation.** The filing has more than a dozen letter and word clashes (C3). Several fall
  inside one section: d in 3.6, K and Y between 2.5, 3.6 and 3.7, and k between 1.2 and 2.4(a). A
  design that leaves one unresolved will be sent back.
- **R5 — the class of place data.** G3 depends on LocalDifferentsThroughEmbeddings §3.8(g) and on
  Part V's G4. If Part V's design drops G4 or discharges the class itself, 1.3(g) cites 3.8(g)
  directly. Keep the filed forms in either case (C4).
- **R6 — near-standard points in the collection's universe.** 3.6 and 3.7 read GeometryOfPositiveForms
  §§1, 6(g) through NonstandardExtensionsAndTransfer §1.14(d), as GeometryOfPositiveForms' brief
  (C5) says. If that design drops the remark, this design must check that the bounded universe of
  HyperfiniteLengthCategories is such an extension, or restate the clauses it uses.
- **R7 — sources.** Both sources are author-page and certified. The formal library is machine-written
  and unrefereed. That does not matter here: every route is written out (T1, or cited), and the
  library is cited only as a locator.
