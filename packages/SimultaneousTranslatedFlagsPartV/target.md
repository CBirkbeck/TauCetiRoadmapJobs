Verdict: part-ii
Name: SimultaneousTranslatedFlagsPartV
Base: SimultaneousTranslatedFlags
Owner: none

# Simultaneous translated flags, Part V: uniformly small tails of a pair of points, actions of board functions with a cost and their displacements, ratios of theta sections along lifts, quotients with light coefficients, proximal comparison along a ray, calibration of families indexed by W(n) under drops of precision and at near-standard parameters, and the losses of displacement

Filed as board issue #46648. The filed text (`packages/SimultaneousTranslatedFlagsPartV/filed.md`) is
the specification, and the design reads all of it. This brief records the verdict. It binds the
design to the corrections and conventions C1–C11 and to the general targets G1–G4 below. The report
(`reports/TARGET-SimultaneousTranslatedFlagsPartV.md`) records the searches, the locator checks and the
clause-by-clause checks of the filed routes. The filed routes check out: no filed statement is false
as written.

| Part | Roadmap | State on the board (2026-12-27) |
| --- | --- | --- |
| I | SimultaneousTranslatedFlags | target #46270, triaged `design` (brief on board main); DESIGN #47923 blocked |
| II | SimultaneousTranslatedFlagsPartII | target #46360, triaged `part-ii` (brief on board main); DESIGN #47953 blocked |
| III | SimultaneousTranslatedFlagsPartIII | target #46405, triage submitted; no file on board main |
| IV | SimultaneousTranslatedFlagsPartIV | target #46449, triage submitted; no file on board main |
| V | this roadmap | target #46648 |
| VI | SimultaneousTranslatedFlagsPartVI | target #46808, available; no triage file |

**Why `part-ii`.** The filing calls itself Part V of SimultaneousTranslatedFlags and continues the
earlier parts in their direction:
- it uses Part I's cells and containment up to a factor (1.2), images of evaluation and readings
  (1.4), basic tests (1.5), the descent of readings (1.9) and the Weil height (2.13); Part II's tests
  and basic tests (2.10(d)); Part III's stamps, the board, board functions, gate products and thin
  functions (§§2, 5–9); and Part IV's levels with an action, global automorphisms and constant
  families (§§1–2, 6, 8);
- it starts where Part IV stops: Part IV ends with constant families, thin functions and torsion
  shifts of gate products, and this part turns those functions into automorphisms of the views of a
  slot with a cost, bounds their displacements, and adds the calibration tools the conditions of
  Parts VI and later are written in;
- Part I's brief asks for exactly this verdict ("each should be triaged `part-ii` on the part before
  it"), and Parts I–II list this part as a consumer. Its base is the family's first part, as for
  Part II; its nearest supplier inside the family is Part IV.

This part states no flag and no clause of M1 Theorem 4.16, as filed.

**No merge, not a duplicate.** I compared the target object by object with every open target and
design on the board, with main, with the 182 open roadmap pull requests and with the pinned Mathlib
and Tau Ceti. The report has the detail.
- *No other filing restates any of the fifteen files* (RankCircuits/Flags/UI and Freeze/{Reef, Wick,
  Cards, Query, Wharf, Cut, Mine, Geode, Slat, Erosion, Refract, Refraction, Rung, Quartz}). In the
  board's target and design texts they occur only here. Two open targets name Flags/UI as support
  (PresentationsOfRampStatesPartIII, CalibrationOfShiftedHeight) and one names Freeze/Query as support
  (FrobeniusShearsOnGridsPartVI); all three are consumers.
- *Eight open targets cite this part by filed id* (Consumers). None restates a clause of it.
- *Neighbours, not overlaps.*
  - MinimalCostLifts (Part I, triage brief) owns envelopes of losses with the proximal point P_L and
    the value D_L (its 2.2). §7 here uses them; it states no envelope law.
  - MinimalCostLiftsPartII (triage brief) owns leakage, act, fitting, tracking and drops (its
    1.1–1.3). §§6, 11 here apply them to the views of a slot.
  - RestrictionToSynchronizedIntervals owns losses, box stock and proximal points of arena objects
    (its 2.4, 2.6). §14 here builds one loss from a displacement.
  - HyperfiniteLengthCategoriesPartVI owns arenas, tails, owe and the CAT(0) inequality (its 1.1–2.7,
    0.17–0.20). §2 here builds one relation from tails at infinite cutoffs; nobody else states it.
  - CalibrationOfShiftedHeight (#46787) has its own "calibration hypotheses" (six fields, a gauge)
    and compares them with §8 here; SmoothedRampStatesPartIV (#47430) extends ∼ of §2 to a size c.
    Both are consumers.
  - QuadraticDistanceLattices (design #47316) has squared tail curves of laws on ℝ, another object.
- *Libraries.*
  - Mathlib has uniform integrability in Lᵖ (`MeasureTheory.UniformIntegrable`,
    `MeasureTheory.uniformIntegrable_iff`) for real-valued functions on a measure space; T and ∼ are
    conditions on one pair of points with values and cutoffs in R_g (comparison only).
  - Tau Ceti has the Moreau–Yosida value and resolvent with the discrete variational inequality
    (`TauCeti.moreauYosida`, `TauCeti.moreauYosidaResolvent`,
    `TauCeti.PenalizedConvex.apply_add_le_of_mem_moreauYosidaResolvent`) and the CAT(0) inequality
    along segments (`TauCeti.IsGeodesicSegment.dist_sq_le`), all with real distances. Neither library
    has the comparison along a ray, in any form; G1 below states its real form at the pins.

## Corrections and conventions (binding)

- **C1 — ids.** Eight consumers cite this part by filed §k(x) and by the numbered definitions of a
  section (Consumers): STF VI cites "§5(4)", "§6(1)", "§6(2)", "§8(4)", "§12(1)", "§12(2)";
  CalibrationOfShiftedHeight cites "§8(1)", "§8(4)"; CalibrationOfShiftedHeightPartII cites "§6,
  Definition (1)". Number the sections `L.k` with the filed number k as minor id, keep every clause
  letter and every numbered definition, and say in the Conventions that "§n(x)" in the family's
  numbering is clause (x) of the section with minor id n and "§n(m)" its Definition (m).
  - The layers are contiguous in k, by dependency depth (report, "Dependencies"), and are named by
    their mathematics, never "Layer 1 (§§1–5)":
    - Layer 1, *tails of a pair, displacements of an action with a cost, ratios along lifts and
      light quotients* = 1.1–1.5. Filed §1, the setting and notation, is section 1.1 (STF VI cites
      "§1"). 1.2–1.5 need only suppliers.
    - Layer 2, *the action at a slot, containment in four factors, and proximal comparison along a
      ray* = 2.6–2.7. 2.6 needs 1.3 and 1.5 (Definition (1)); 2.7 needs only suppliers.
    - Layer 3, *calibration from proximal values, the factors of a gate product, and displacement
      from a containment* = 3.8–3.10. 3.8 needs 2.7; 3.9 needs 1.4–1.5 and 2.6; 3.10 needs 1.3, 1.5
      and 2.6.
    - Layer 4, *calibration under drops of precision and at near-standard parameters, payment and
      the losses of displacement* = 4.11–4.14. 4.11 needs 3.8; 4.12 needs 1.2 and 3.8; 4.13 needs
      1.3, 1.5, 3.9 and 3.10; 4.14 needs 1.3, 2.6 and 3.10.
    - Layer 0, *tails and clipping in pair-law cones* = 0.16 (G2), before Layer 1, as in
      HyperfiniteLengthCategoriesPartVI 0.17–0.20 and RestrictionToSynchronizedIntervals 0.19–0.23.
  - Filed §15 becomes the section "Relation to the manuscript" after Layer 4, as in Parts I–II. STF VI
    cites "Part V §15" in prose, so say there that it is filed §15.
  - The Conventions carry the table "filed §k(x) ↦ L.k(x)" once.
  - New clauses take the next free letter of their section and are never inserted between filed
    clauses: G1 is 2.7(g), G3 is 1.3(e), G4 is 2.6(e). G2 is section 0.16; if the design keeps no
    Layer 0, G2 becomes 1.2(j) and 4.11(e).
- **C2 — supplier ids.** The filed text cites its suppliers in the family's §k numbering. Translate
  each citation once, to the ids in the Suppliers table. Every cited id exists there with the content
  the filing uses (report). Three citations need a correction or a completion:
  - "ValuationsOfOrderedFields §2(b)" (standard parts, in filed §1 and the Needs of §12) is
    ValuationsOfOrderedFields §1.2(b): st on the finite elements is a monotone ring homomorphism onto
    ℝ. That roadmap numbers 1.1, 1.2, 2.1, …; it has no section with minor id 2 in another sense.
  - "the addition to CATZeroSpaces §3.4 in MinimalCostLifts I §2" (Owned elsewhere, filed §7
    Classification) is MinimalCostLifts' addition *Envelope of a penalised point, values in an
    ordered field*. MinimalCostLifts' brief (its C6) places it as a new section at the end of
    CATZeroSpaces Layer 3, after RestrictionToSynchronizedIntervals' addition CATZeroSpaces §3.5
    (*Penalised barycentres with values in an ordered field*). CATZeroSpaces §3.4 on main is the
    section on barycentres with real values; it stays a comparison. Cite the addition by its title
    until it has an id on a pull request, and its items (1), (3), (4) as filed.
  - Filed §12 reads the near-standard notions of GeometryOfPositiveForms §§1, 6(g) in the universe of
    HyperfiniteLengthCategories. GeometryOfPositiveForms states §1 for every nonstandard extension,
    and its brief (C5) says that consumers working in that universe apply §§1 and 6(g) through
    NonstandardExtensionsAndTransfer §1.14(d). Add NonstandardExtensionsAndTransfer §1.14(d) to the
    needs of 4.12.
- **C3 — one symbol, one meaning.** The filing reuses letters inside this part and against its
  suppliers. The Conventions rename each clash once, mention the filed letter, and keep the letters
  that consumers cite in the sense they cite.
  - *Keep, because consumers cite them:* T(X, Y) and X ∼ Y (1.2; CMF II, CMF IV, SRS III, SRS IV,
    PRS III and CSH I cite them); the level with an action T = (l, A) (Part IV's letter); B = Q_27000000
    and light/thin (Part III); B_T (Part IV); D_L and P_L (MinimalCostLifts); D, *D, N_x, Φ_t^x, c_t
    and W(n) (GeometryOfPositiveForms, frozen there); R_g, val, res_g, ofReal (HyperfiniteLengthCategoriesPartII);
    the drop δ (MinimalCostLiftsPartII §1.3, cited as δ_g by STF VI).
  - *Rename here* (the Lean's names in brackets may help):
    - the tests T_c(v, t) of 1.5 clash with T(X, Y) and with the level T [query, test];
    - the action at a slot R_g(T, s) of 2.6 clashes with the field R_g, and a generic action with a
      cost R = (α, θ) with R(n, t; x) of Part I 1.4 [Reef, reefAt]. STF VI writes "R_g(T, s)";
      say once that it is this action;
    - N(k) = (2(k + 1))² of 2.6 clashes with N_x and N₀;
    - B_J(X, P) of 3.8 Definition (5) clashes with B and B_T [Burst];
    - s is a slot (2.6), the displacement s_X(u) (1.3), the Boolean s ∈ ★Bool of a basic test (1.5,
      4.13, where "s_X(p_c(i, s)) for every s" puts two of them in one formula), the scaling s in
      s•L_a (4.14) and s = 1/t in 2.7's route [splash for s_X]. Keep s for slots;
    - δ-calm (1.3) clashes with the drop δ (4.11(d)) and with δ(D, D′) of §15 [Calm];
    - k is the level of a job (d = ℓ^k, k^100 in 1.5(f), k⁴ in 3.9) and the exponent k ∈ ℕ of 2.6,
      3.10 and 4.14 (Part I's C3 flags the same clash);
    - the board functions a, b, c, e of 2.6, 3.10 and 4.14 clash with a, b, c ∈ R_g (1.2), c ∈ ℕˢ
      (1.5, 3.9), the constants c(a) of an arena, e_i (1.5) and Euler's e (3.8);
    - W is W(n), W₀, a point (1.2) and X ⊓ α(b)⁻¹X (3.10's route); U is U_k(…) (2.6) and a point
      (1.2); C is C_j, C★ (1.5), C_E (4.13) and Part III's constant; r is the cutoff (1.2), r ∈ R_g
      (4.13–4.14), r_E and the radius r(X) (2.7's route); m is m(V), m ∈ ℕ (1.4) and m ∈ R_g (4.14);
      α is the action and a finite type (1.5(b)).
  - *Words.* Keep the filed words with one Conventions sentence each, or rename where said:
    - *page_i* (2.6) is not a page of RestrictionSpacesOfStationsPartII 3.8–3.16, which 2.6's route
      uses ("the cold page"): rename page_i [paper];
    - *level*: a stamp of a level (Part III §2), a level with an action (Part IV), "of the master
      level" (Part III §5) and "clear at level n" (ECE III) are four senses; "payment at a level"
      (4.13) is payment at an index c ∈ ℕˢ — say so in its title;
    - *reads*: read_t (Part II's tests) is not Part I's "p reads u at x" (Part I's C3);
    - *ratio*: always "ratio along x" (1.4), never bare "ratio", which is EllipticCurveEnvironmentsPartVI
      3.3(d);
    - *calibrated* (3.8, 4.11–4.12) is not the calibration of CalibrationOfShiftedHeight §6,
      ExtractionOfGaussianFlagsPartV §13 or SmoothedRampStatesPartIV §7;
    - *tracks* (4.11, MinimalCostLiftsPartII §1.3) is not the tracks of MinimalCostLifts 3.3;
    - *multiplier*: follow Part I's C4. The k of a containment cell(·) ⊑ V is a *nowhere-zero factor*,
      never a "multiplier" (the routes of 1.4(b) and 1.5(a) say "multiplier").
- **C4 — the class of place data.** It is LocalDifferentsThroughEmbeddings §3.8(b). It enters this
  part only through Part IV §8(h)–(j), which are stated given the class. Keep 2.6(a), (b) "given the
  class of place data", as filed; G4 records the unconditional form as a new clause. No statement may
  discharge the hypothesis silently. LocalDifferentsThroughEmbeddings §3.8(g) proves the class; the
  collection's instance is OAI26lib Place/Complete (`placeAPI`).
- **C5 — box stock.** It is RestrictionToSynchronizedIntervals §2.6(a). Keep it, as filed, on
  exactly 2.7(d)–(f), 3.8(a), (c), the second sentence of 3.8(d), and 4.14(b)–(d). Say once that
  RestrictionToSynchronizedIntervals §3.10(c) supplies it for the views at g < G of a length category
  with full stock, and RestrictionToSynchronizedIntervalsPartII 3.11(c) for the views at g < G of the
  cold category of main(z) of an archive. This is a remark, not a new clause.
- **C6 — locators.**
  - The manuscript (OAI26BSD) is cited by printed number and page: Definition 3.18 and Lemma 3.19
    (p. 38); the squared distance on pairs before Theorem 4.16 and Theorem 4.16 (p. 125), its clauses
    (3), (4) and display (4.4) (p. 126); Theorem 4.75 with display (4.5) (p. 209).
  - The filed `file:line` Source lines are lines of Lean files and may not appear in the roadmap.
    Cite OAI26lib by folder, file and declaration name in plain type, as Parts I–II do: UITail, UI,
    UITail.cut, of_cut, sq_bound, tiny, Reef, spray, splash, d₁_eq, cancel, replace, spray_prod,
    thru_sum, Calm, calm_iff, spray_le_of_scalar, Wick, wick_lamp, wick_gate, wick_pair, wick_step,
    Keys.deck, Dealt, std_covers, Dealt.print, query, test_eq_listen, query_buoy, pin, wharfAt,
    reefAt, reefAt_calm, Cuts, Cut, paper, paper_buoy, d_sq_close, D_close, near_seg, evi_of_equal,
    retract, Mirror, BelowPrice, SupportLine, Calibrated, Burst, calibrated_of_burst, envelope_price,
    slat, mark_prod, mark_buoy, cut_pair, cut_step, Job.gate_stamp, expand, erode, spray_bound,
    cut_bound, cut_bound_unary, clip_error, replacement, tracks_mul, calibrated_pull, HMirror,
    HCalibrated, HCalibrated.std_calibrated, Calibrated.extend, Paid, Paid.step, Paid.jitter, loss,
    act_comm, splash_envelope, prox_bridge, cut_price, cut_std, and so on.
- **C7 — the conventions of Parts I–IV apply.** Follow Part I's brief C1 and Part II's brief C1 for
  their ids (table below), Part I's C3–C4 renamings, and the ids of Parts III–IV's briefs once they are
  on board main. Until then cite Parts III–IV by filed §k(x), translated by the family's rule (minor id
  = filed number), and recheck when their briefs land.
- **C8 — status words and Suggested.lean.**
  - The statuses are the filed ones: T1 except 1.2(e) (cited), 1.5(c), 1.5(f), 2.6(a), 2.6(b), 3.9(b)
    and 4.12(f) (T2). G1–G4 are argued here.
  - `Suggested.lean` states G1 (2.7(g)): all three items are statable at the pins with Tau Ceti's
    CAT(0) spaces, geodesic convexity and Moreau–Yosida value (`TauCeti.IsCATZeroSpace`,
    `TauCeti.GeodesicallyConvex`, `TauCeti.moreauYosida`), imports of the Tau Ceti and Mathlib modules
    it uses, and no definition of its own.
  - The filed headlines (1.2(c), (f), 1.3(d), 1.5(c), 2.7(f), 3.8(a), 3.10(a), 4.12(f), 4.14(d)) need
    R_g, arenas, boards and the internal universe. These are roadmap definitions far from simple, so
    the headlines stay in the README, and "How to read the build" says so. G2–G4 likewise.
- **C9 — boundaries in the Summary.** Say what this part does not state:
  - flags and every clause of M1 Theorem 4.16 (Parts VI and later);
  - arenas, points, tails, owe, d, d₁, views and volume views (HyperfiniteLengthCategoriesPartVI
    1.1–3.10, 0.17–0.20); scales, R_g, the cut lemma (HyperfiniteLengthCategoriesPartII 1.1–3.9);
    the internal universe and transfer (HyperfiniteLengthCategories, NonstandardExtensionsAndTransfer);
  - losses, automorphisms, box stock and proximal points (RestrictionToSynchronizedIntervals 1.2, 2.4,
    2.6); envelopes (MinimalCostLifts 2.2 and its addition); leakage, act, fitting, tracking and
    drops (MinimalCostLiftsPartII 1.1–1.3);
  - W(n), D, c_t, N_x, Φ_t^x, near-standard points and the comparison theorem for convex functions
    (GeometryOfPositiveForms §§1, 6);
  - theta sections, lamps, gates, ratios at every lift and stamps of price h (EllipticCurveEnvironments
    2.6, EllipticCurveEnvironmentsPartVI 1.1, 3.3); the board and sense (EllipticCurveEnvironmentsPartVII
    4.4(e));
  - cells, readings, tests and the Weil height (Parts I–II); stamps, the board functions, thin
    functions (Part III); levels with an action, gl_T, pl, em_T (Part IV); archives, slots and ver
    (RestrictionToSynchronizedIntervalsPartII 3.9–3.11, RestrictionSpacesOfStationsPartII,
    RestrictionSpacesOfStationsPartIII 1.4);
  - the class of place data (LocalDifferentsThroughEmbeddings §3.8).
- **C10 — the comparison with the manuscript.** Filed §15 checks out against M1 (report): clause (3)
  of Theorem 4.16 asks uniform integrability of the squared score differences of unsheared flags;
  clause (4) defines J_l(Z) = d₁(Z, T_l Z)/(4η), bounds J_l(Y) above and states (4.4); Theorem 4.75
  states (4.5) under its stationary hypotheses; the squared distance on pairs before Theorem 4.16 has
  the factor 1/2; Definition 3.18 starts from σ(p − b + z)/σ(p − b) and removes a normalized frame.
  The identification J_l = loss of 4.14 at r = 1/(2η) uses d₁ = 2Δ (1.3(a)) and is right. Item (5),
  that 3.10, 4.13 and 4.14(c), (d) have no counterpart in Theorems 4.16 and 4.75, stays. The section
  stays a comparison in the author's words, with the locators of C6 and no status.
- **C11 — 1.5(b) and its home.** "Every element of ★α is std(a) for a finite type α" is a fact about
  the universe of HyperfiniteLengthCategories, which no supplier states (HyperfiniteLengthCategories
  2.4–2.5 and 3.6 do not; NonstandardExtensionsAndTransfer 1.2 has the ultrapower counterpart only as
  an Example, "finite sets are not enlarged"). State it here as filed, with that comparison.

## Scope

**What this part owns.** Four layers and one Layer 0 section, in the filed order (C1).

0. *Layer 0, tails and clipping in pair-law cones* (0.16): G2.
1. *Layer 1, tails of a pair, displacements of an action with a cost, ratios along lifts and light
   quotients* (1.1–1.5).
   - 1.1: the setting; the notation taken from each supplier (C2), with ≲, ≈ and st.
   - 1.2: the one-sided relation T(X, Y) and the two-sided X ∼ Y; criteria (a), closure rules (b),
     the cutoff headline (c), boundedness (d), the cited lower bound (e), the headline (f), the
     closure rules of ∼ (g), (h), (i).
   - 1.3: actions with a cost (seven clauses), the displacements Δ_X and s_X, calmness; (a)–(c), the
     headline (d); G3 as (e).
   - 1.4: ratios of degree n and label z along a family of points; (a)–(f).
   - 1.5: C_j and C★, Σ_a f, directions, sense, reads, q_c and the pins; (a) from Part I 1.9(c),
     (b) (C11), the headline (c), (d)–(f).
2. *Layer 2, the action at a slot, containment in four factors, and proximal comparison along a ray*
   (2.6–2.7).
   - 2.6: the volume views V_g(s), α_g(s, u), the action at a slot (C3), A_k, U_k, F_k, the page
     count and the pages (C3), U★_k; (a)–(d); G4 as (e).
   - 2.7: (a)–(e) and the headline (f); G1 as (g).
3. *Layer 3, calibration from proximal values, the factors of a gate product, and displacement from
   a containment* (3.8–3.10).
   - 3.8: isometric in standard parts, below the value along x, Supp, calibrated, the burst
     condition (C3); the headline (a), (b)–(d).
   - 3.9: γ(c, i, y₀), admissibility, k₀; (a)–(d).
   - 3.10: the headline (a) and (b).
4. *Layer 4, calibration under drops of precision and at near-standard parameters, payment and the
   losses of displacement* (4.11–4.14).
   - 4.11: (a)–(d).
   - 4.12: isometric on near-standard points, calibrated on near-standard points; (a)–(e) and the
     headline (f).
   - 4.13: C_E, C′_E, paid at c; (a)–(c).
   - 4.14: L_u, ρ_k; (a)–(c) and the headline (d).

**What it does not own** (C9). Everything the filed "Owned elsewhere" paragraph lists, at the ids of
the Suppliers table.

**Additions to suppliers.** None. The filing asks none of its own: the one addition it names is
MinimalCostLifts' addition to CATZeroSpaces, which MinimalCostLifts records and owns (C2). I checked
every object the routes take from a supplier, and each is stated where the filed text cites it, at
the ids of the Suppliers table (report).

## Final targets

Notation is the filed text's after C3. V is an object of an arena at a scale g, points are in Pt(V),
and ≼, ≺, ≲, ≈ and st are those of 1.1. Locators are files and declarations of OAI26lib under
`lean/OAI/NumberTheory/RankCircuits`.

1. **The cutoff** (filed §2(c), item 1.2(c); headline). T(X, Y) means tail(X, Y, −a) ≺ 1 for every
   a ≥ 0 with 1 ≺ a. If T(X, Y), r > 0 and 1 ≼ r, then some a ≥ 0 with a ≼ 1 has
   tail(X, Y, −a) ≤ r. Conversely, if for every r > 0 with 1 ≼ r some a ≼ 1 has tail(X, Y, −a) ≤ r,
   then T(X, Y). Status: T1 (the forward direction by the cut lemma, HyperfiniteLengthCategoriesPartII
   3.9(d)). Locator: Flags/UI (UITail.cut, of_cut).
2. **The tail at shift 0** (filed §2(f), item 1.2(f); headline). T(X, Y) and owe(X, Y, 0) ≺ 1 give
   tail(X, Y, 0) ≺ 1. Status: T1. Locator: Flags/UI (tiny).
3. **Displacement between constant multiples** (filed §3(d), item 1.3(d); headline). Let (α, θ) be an
   action with a cost on V for an environment E and X be δ-calm. If u, v are nowhere-zero thin board
   functions and u = v·const(b) for some b ∈ K_E, then Δ_X(u, v) = owe(α(u)X, α(v)X, 0) ≤ δ.
   Status: T1. Locator: Freeze/Reef (spray_le_of_scalar).
4. **A quotient with light coefficients** (filed §5(c), item 1.5(c); headline). Let I be a nonempty
   finite set of the lowest universe, f : ★I →ᵢ (Bd(E) →ᵢ K_E) internal with every f(std i) thin, and
   u, v nowhere-zero thin with C★(f; u, v). Then there are a, b : I → K_E with all entries light such
   that A = Σ_a (f∘std) and A′ = Σ_b (f∘std) are nowhere-zero thin and u·A = v·A′. Status: T2.
   Locator: Freeze/Cards (Dealt.print).
5. **Comparison along a ray** (filed §7(f), item 2.7(f); headline). Given box stock. Let L be a loss on
   V and t > 0 real; let st d(X, Y)² = 3, st d(X, Z)² = 3t², st d(Z, Y)² = 3(1 − t)², 5/2 ≲ D_L(Y),
   L(X) ≲ 1 and d(X, F) ≼ 1. Then 3t² + d(X, F)² − d(Z, F)² ≲ 2t·(L(F) − 1). Status: T1. Locator:
   Freeze/Mine (retract).
6. **Calibration from lower bounds of proximal values** (filed §8(a), item 3.8(a); headline). Given box
   stock. Let n be a finite set with decidable equality, x ∈ ℝⁿ nonzero, J a loss on V and
   Y : W(n) → Pt(V) isometric in standard parts (st d(Y(p), Y(q))² = D(p, q)²). If J(Y(p)) ≲ N_x(p)
   and 5/2 ≲ D_L(Y(p)) for L = (e³/N_x(p))•J, for every p, then Y is calibrated for (x, J): st J(Y(p))
   = N_x(p) and Supp(Y(p), Y(Φ_t^x(p)); N_x(p), t; J) for every p and real t > 0. Status: T1.
   Locator: Freeze/Geode (calibrated_of_burst).
7. **Displacement from a containment** (filed §10(a), item 3.10(a); headline). Let (α, θ) be an action
   with a cost on V, k ∈ ℕ, a, b, c, e, u, v nowhere-zero thin, X δ-calm and U★_k(a, b, c, e; u, v).
   Then Δ_X(u, v) ≤ k·s_X(a) + 2·(s_X(b) + N(k)·(δ + k·s_X(c) + s_X(e))), with N(k) = (2(k + 1))²
   renamed under C3. Status: T1. Locator: Freeze/Erosion (cut_bound).
8. **Extension to near-standard parameters** (filed §12(f), item 4.12(f); headline). Let n be finite
   with decidable equality, Y : *W(n) → Pt(V) isometric on near-standard points, J a loss on V and
   x ∈ ℝⁿ with Y∘std calibrated for (x, J). Then the support clause (ii) of 4.12 Definition (2) holds
   for ξ = std x. If moreover x ≠ 0 and J(Y(p)) ≲ res_g(*N_(std x)(p)) for every near-standard p, then
   Y is calibrated on near-standard points for (std x, J). Status: T2. Locator: Freeze/Refraction
   (Calibrated.extend, Calibrated.supports_near).
9. **Comparison of proximal values** (filed §14(d), item 4.14(d); headline). Given box stock. Let
   (α, θ) be an action with a cost on V, r ≥ 0, k ∈ ℕ, a, b, c, e, u nowhere-zero thin with
   U★_k(a, b, c, e; u, 1), X δ-calm with rδ ≺ 1, and m, z, w positive reals with m ≤ kz. If
   5/2 ≲ D_((w/m)•L_u)(X), D_((w/z)•L_a)(X) ≲ S for a real S, L_b(X) ≲ z and L_c(X), L_e(X) ≲ ρ_k =
   1/(N(k)(k + 1)), where L_u = r•owe(α(u), 0), then 5m/2 ≤ kzS + 2w(z + 1). Status: T1. Locator:
   Freeze/Quartz (cut_std).
10. **G1 — comparison along a ray in a CAT(0) space** (new clause 2.7(g); Suggested.lean). Let X be a
    pseudometric space, L : X → ℝ, and D_L = moreauYosida L 1, the Moreau–Yosida value at time 1
    (Tau Ceti `TauCeti.moreauYosida`, values in EReal).
    - (i) *Any space, any L.* If 0 < t < 1, d(z, y)² = 3(1 − t)² and 5/2 ≤ D_L(y), then
      t + 3t²/2 ≤ D_(tL)(z).
    - (ii) *CAT(0).* Let X be CAT(0) (`TauCeti.IsCATZeroSpace`), 0 ≤ t ≤ 1 and w ≥ 0 with
      d(x, y)² = w, d(x, z)² = t²w and d(y, z)² = (1 − t)²w. Then d(z, γ(t)) = 0 for every geodesic
      segment γ from x to y.
    - (iii) *The comparison.* Let X be CAT(0) and L geodesically convex (`TauCeti.GeodesicallyConvex 0`
      of L read in EReal). If t > 0, d(x, y)² = 3, d(x, z)² = 3t², d(z, y)² = 3(1 − t)², L(x) ≤ 1 and
      5/2 ≤ D_L(y), then 3t² + d(x, F)² − d(z, F)² ≤ 2t·(L(F) − 1) for every F ∈ X.

    No completeness, lower semicontinuity or existence of minimisers is assumed.

    Routes (checked in the report).
    - (i): for every Q, 5/2 ≤ L(Q) + d(Q, y)²/2 and d(Q, y) ≤ a + b with a = d(Q, z), b = d(z, y); then
      t(1 − t)(a + b)² ≤ (1 − t)a² + t·b², the difference being ((1 − t)a − t·b)². This is filed
      2.7(e) exactly, with D ≤ value replaced by the infimum.
    - (ii): the CAT(0) inequality (`TauCeti.IsGeodesicSegment.dist_sq_le`) at the point z gives
      d(z, γ(t))² ≤ (1 − t)t²w + t(1 − t)²w − t(1 − t)w = 0. This is filed 2.7(c) exactly.
    - (iii), 0 < t < 1: tL(x) + d(x, z)²/2 ≤ t + 3t²/2 ≤ D_(tL)(z) by (i), so x lies in the resolvent
      of tL at z (`TauCeti.mem_moreauYosidaResolvent_iff`). tL is geodesically convex, hence penalized
      convex with parameter 0 (`TauCeti.GeodesicallyConvex.penalizedConvex`), and the discrete
      variational inequality (`TauCeti.PenalizedConvex.apply_add_le_of_mem_moreauYosidaResolvent`, at
      τ = 1, v = F) gives t + 3t²/2 + d(x, F)²/2 ≤ tL(F) + d(z, F)²/2.
    - (iii), t = 1: then z = y, x lies in the resolvent of L at y because L(x) + 3/2 ≤ 5/2 ≤ D_L(y),
      and the same inequality gives 3 + d(x, F)² − d(y, F)² ≤ 2(L(F) − 1).
    - (iii), t > 1: with s = 1/t, (ii) for (x, z; y) and a geodesic γ from x to z puts y at γ(s); the
      CAT(0) inequality at F along γ, times t, gives 3t² + d(x, F)² − d(z, F)² ≤
      t(3 + d(x, F)² − d(y, F)²), and the case t = 1 bounds the bracket by 2(L(F) − 1).

    This is the exact real form of filed 2.7(c), (e), (f). The filed clauses are its approximate form
    at K = R_g in an arena, where the minimiser comes from box stock. The design may also state the
    exact form over an ordered field with a pseudometric and points satisfying the CAT(0) inequality
    (the setting of MinimalCostLifts' addition), by the same route; only the real form is statable at
    the pins.
11. **G2 — tails and clipping in pair-law cones** (section 0.16; fallback 1.2(j) and 4.11(e)). Let P
    be a pair-law cone over a linearly ordered field K with a square root
    (HyperfiniteLengthCategoriesPartVI 0.17), and read x ≼ 1 and x ≺ 1 as "x is finite" and "x is
    infinitesimal" in K (ValuationsOfOrderedFields §1.2). Define T and ∼ in P as in 1.2. Then:
    - (a) the clauses 1.2(a), (b), (e) and (g) hold in P;
    - (b) the clause 4.11(a) holds in P: for X with box a, |(d(X, F)² − d(X, clip(F, b))²) −
      (norm(F)² − norm(clip(F, b))²)| ≤ 2a·d₁(F, clip(F, b)), and (b − a)·d₁(F, clip(F, b)) ≤ d(X, F)²
      when a ≤ b.

    Route: the filed routes of 1.2(a), (b), (g) use only HyperfiniteLengthCategoriesPartVI §§1.2,
    2.5(d), (e), 2.6, 2.7(a), (c), which are 0.18–0.20 read in arenas; 1.2(e) is 0.20(e) at the shifts
    0 and −a; 4.11(a) is pointwise in the joint law (0.17(b)), as its filed route says. The clauses
    1.2(c), (d), (f), (h), (i) are not claimed in P: they use the cut lemma, which needs legality.
    Filed 1.2 and 4.11(a) are the case P = Pt(V), K = R_g (HyperfiniteLengthCategoriesPartVI 1.1,
    "x ≼ 1" in R_g being finiteness by HyperfiniteLengthCategoriesPartII 1.1(a) and
    ValuationsOfOrderedFields §2.3). README only (C8).
12. **G3 — displacements of a commutative monoid** (new clause 1.3(e)). Let M be a commutative monoid
    and α : M → Aut(V) a monoid homomorphism into the automorphisms of V
    (RestrictionToSynchronizedIntervals §1.2(c)). Put Δ_X(u, v) = owe(α(u)X, α(v)X, 0) and
    s_X(u) = Δ_X(u, 1). Then the laws of 1.3(a) hold for all u, v, w ∈ M, and the laws of 1.3(b) that
    do not mention θ hold for all u, v, w, a, b ∈ M (cancellation, exchange, products, finite products
    and powers). Route: the filed routes of (a), (b) use only that α is multiplicative and that
    automorphisms keep tr, owe and the order. Filed 1.3(a), (b) are the case M = the nowhere-zero
    thin functions (Part III §9(e)), with the θ-clauses from the axioms (4)–(6). README only.
13. **G4 — the action at a slot without the class** (new clause 2.6(e)). For every archive z, level
    with an action T, live slot s and scale g ≤ G, the action at a slot (C3) is an action with a cost
    on V_g(s), and X is δ-calm iff leak_f(X, X) ≤ δ with f = ver(s, scalar(a)) for every light a.
    Route: LocalDifferentsThroughEmbeddings §3.8(g) proves the class of place data, so 2.6(a), (b)
    apply (C4). Filed 2.6(a), (b) stay as filed. README only.

## Suppliers

**Merge order** (ORDER.txt, 664 lines).
- Placed: EllipticCurveEnvironments (93), ValuationsOfOrderedFields (527), HyperfiniteLengthCategoriesPartII
  (528), NonstandardExtensionsAndTransfer (529), HyperfiniteLengthCategories (530),
  HyperfiniteLengthCategoriesPartVI (534), RestrictionSpacesOfStationsPartII (636),
  RestrictionSpacesOfStationsPartIII (637), LocalDifferentsThroughEmbeddings (638),
  RestrictionToSynchronizedIntervals (644), RestrictionToSynchronizedIntervalsPartII (656).
- On main: CATZeroSpaces (comparison; host of MinimalCostLifts' addition) and OptimalTransport
  (comparison).
- Not placed yet: SimultaneousTranslatedFlags (Parts I–IV), MinimalCostLifts, MinimalCostLiftsPartII,
  GeometryOfPositiveForms, EllipticCurveEnvironmentsPartVI and EllipticCurveEnvironmentsPartVII.
- Place this roadmap after all of them and before every consumer below. No supplier cites this
  roadmap as a supplier: the briefs of Parts I–II, MinimalCostLifts, MinimalCostLiftsPartII and
  GeometryOfPositiveForms list it as a consumer, and the filed texts of Parts III–IV and the briefs
  of the other suppliers do not mention it. So there is no cycle.

| Supplier | Where it is | Filed citation → id at the supplier |
| --- | --- | --- |
| SimultaneousTranslatedFlags (Part I) | triage brief on board main; DESIGN #47923 blocked | §2(b)–(e) → 1.2(b)–(e); §4(a), (e) → 1.4(a), (e); §5(a)–(c), (f) → 1.5(a)–(c), (f); §9(a), (c) → 1.9(a), (c); §13(b) → 2.13(b) (weil) |
| SimultaneousTranslatedFlagsPartII | triage brief on board main; DESIGN #47953 blocked | §10(d) → 2.10(d) (Pick(E), read_t, basic tests) |
| SimultaneousTranslatedFlagsPartIII | target #46405, triage submitted, no file on main | §1; §2(d)–(f); §5; §6; §7, 7(a); §8, 8(a); §9, 9(a), (b), (d), (e), as filed (C7) |
| SimultaneousTranslatedFlagsPartIV | target #46449, triage submitted, no file on main | §§1–2; §6, 6(b), (d); §8, 8(a), (d), (h), (i), (j), as filed (C7) |
| HyperfiniteLengthCategories | accepted board design (#45021); ORDER 530 | §§5, 6(a), (c) → 2.5, 3.6(a), (c); §§9(d), 10–11 → 4.9(d), 4.10, 4.11 |
| HyperfiniteLengthCategoriesPartII | accepted board design (#45038); ORDER 528 | §1(a) → 1.1(a); §2, (b)–(d) → 1.2, (b)–(d); §6, (a), (b) → 2.6, (a), (b); §9(d) → 3.9(d) (the cut lemma); §14(b) → 5.14(b) |
| HyperfiniteLengthCategoriesPartVI | accepted board design; ORDER 534 | §§1–2 → 1.1–1.2; §5(d), (e) → 2.5(d), (e); §6(a), (d), (e) → 2.6(a), (d), (e); §7(a), (c), (e) → 2.7(a), (c), (e); §§9–10 → 3.9–3.10; 0.17–0.20 for G2 |
| RestrictionToSynchronizedIntervals | open PR; board package; ORDER 644 | §2(b), (c) → §1.2(b), (c); §4, (b), (c) → §2.4, (b), (c); §6(a) → §2.6(a); §10(c) → §3.10(c) |
| RestrictionToSynchronizedIntervalsPartII | board package; ORDER 656; no PR | §9(a) → 3.9(a); §10(a) → 3.10(a); §11(a), (c) → 3.11(a), (c) |
| MinimalCostLifts | triage brief; DESIGN #47009 blocked | §2(a)–(d) → 2.2(a)–(d); "the addition to CATZeroSpaces §3.4" → its addition *Envelope of a penalised point, values in an ordered field*, items (1), (3), (4) (C2) |
| MinimalCostLiftsPartII | triage brief; DESIGN #47010 available | §1(a), §1(b)(3), (4) → 1.1(a), 1.1(b)(3), (4); §2, (c), (d) → 1.2, (c), (d); §3, (a), (c) → 1.3, (a), (c) |
| GeometryOfPositiveForms | triage brief; DESIGN #47315 blocked | §§1, 1(d), 6, 6(a), (c), (d), (g) as filed (its C1 freezes the filed ids); through NonstandardExtensionsAndTransfer §1.14(d) (C2) |
| EllipticCurveEnvironments | open PR #9292; ORDER 93 | §6(b), (c) → §2.6(b), (c); §12 → §4.12; §13(c), (d) → §4.13(c), (d) |
| EllipticCurveEnvironmentsPartVI | triage brief; DESIGN #47825 blocked | §1(a), (c) → 1.1(a), (c); §3(b)–(d) → 3.3(b)–(d) |
| EllipticCurveEnvironmentsPartVII | triage brief; DESIGN #47832 blocked | §4(e) → 4.4(e) (the board, sense) |
| LocalDifferentsThroughEmbeddings | open PR #9539; ORDER 638 | §8(b) → §3.8(b) (the class); §3.8(g) for G4 |
| RestrictionSpacesOfStationsPartII | open PR; ORDER 636 | §1(a) → §1.1(a) (live slots); §16(a) → §3.16(a) (Pages, the cold page) |
| RestrictionSpacesOfStationsPartIII | open PR; ORDER 637 | §4(a) → §1.4(a) (ver additive and multiplicative on Cheap matrices) |
| NonstandardExtensionsAndTransfer | open PR #8484; ORDER 529 | §2(a) → §1.2(a) (transfer, comparison in 1.1); §1.14(d) for 4.12 (C2) |
| ValuationsOfOrderedFields | open PR; ORDER 527 | §2(b) → §1.2(b) (C2); §2.3 for G2 |
| CATZeroSpaces | main | §§3.2, 3.4 (comparison); host of MinimalCostLifts' addition |
| OptimalTransport | main | §10.4 (comparison) |

**Citation form.** Follow Parts I–II's briefs.
- Sign the names that have an open PR or are on main: `RestrictionToSynchronizedIntervals §2.6(a)`,
  `LocalDifferentsThroughEmbeddings §3.8(b)`, `ValuationsOfOrderedFields §1.2(b)`, `CATZeroSpaces §3.4`.
- Board-only suppliers take the board's bare form on the Needs lines and in the Dependencies together,
  while they have no PR: Parts I–IV, HLC I, II and VI, RTSI II, MCL I and II, GeometryOfPositiveForms,
  ECE VI and VII.
- If the section check refuses a bare name of a supplier that is neither in ORDER.txt nor in a PR
  (Parts I–IV, MCL I–II, GeometryOfPositiveForms, ECE VI–VII), take it off the Needs lines and list it
  signed in that layer's per-section Dependencies paragraph, with a Conventions sentence that says so.
- Re-check `open-pull-requests.md` each round and sign a name once its PR opens.

**Library, cited and not restated** (each name found in the pinned sources).
- Mathlib: `MeasureTheory.UniformIntegrable`, `MeasureTheory.uniformIntegrable_iff` and the lattice
  positive part (`instOneLePart`, additive version) (comparison in 1.2); `Submodule.span`,
  `Finite.exists_max` (1.5); `Subsemiring.closure` (1.1); `MulAction` (1.3).
- Tau Ceti: `TauCeti.moreauYosida`, `TauCeti.moreauYosidaResolvent`,
  `TauCeti.mem_moreauYosidaResolvent_iff`, `TauCeti.PenalizedConvex.apply_add_le_of_mem_moreauYosidaResolvent`,
  `TauCeti.GeodesicallyConvex`, `TauCeti.GeodesicallyConvex.penalizedConvex`, `TauCeti.IsCATZeroSpace`,
  `TauCeti.IsGeodesicSegment.dist_sq_le` (comparison in 2.7; route of G1).

## Consumers

These board targets cite this part by filed id. All are open and come later than this roadmap, and
none restates a clause of it. Their designs should translate the ids by C1.
- **SimultaneousTranslatedFlagsPartVI** (#46808): §§1, 2, 3(a), 5 Definition (4), 6 Definitions (1),
  (2), 8 Definition (4), 9, 11(c), (d), 12 Definitions (1), (2), 13, 13(b), (c), 14, 15.
- **CalibrationOfShiftedHeight** (#46787): §§2, 7(c), 8, 8 Definitions (1), (4) (its §8 citations are
  comparisons).
- **CalibrationOfShiftedHeightPartII** (#47029): §6 Definition (1) (the volume view V(s)).
- **ClippedMotionOfFlagsPartII** (#47379): §§2, 2(g).
- **ClippedMotionOfFlagsPartIV** (#47705): §2(f), (g), (h).
- **SmoothedRampStatesPartIII** (#47025): §§2, 2(a).
- **SmoothedRampStatesPartIV** (#47430): §§2, 2(g); §8 as a comparison.
- **PresentationsOfRampStatesPartIII** (#47658): §2.
- FrobeniusShearsOnGridsPartVI (#47367) names Freeze/Query as support "through the entries that
  restate them", that is 1.5(e), (f) here, without an id.

Further up, the programme ends in ZerosOfEllipticLFunctions and RankAndOrderOfVanishing, which are
named only.

## Sources

- **OAI26BSD.** OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*,
  OpenAI Math Release preprint, December 19, 2026 edition (M1). Repository openai/math, commit
  25d68c0, file paper.pdf, Apache-2.0. Recorded in `sources.toml` as author-page, certified (same key
  and file as Parts I–II). Locators of C6. Comparison only, never a route input.
- **OAI26lib.** The formal library in the same repository, lean/OAI/NumberTheory/RankCircuits,
  commit 25d68c0, Apache-2.0. Recorded in `sources.toml` as author-page, certified, keyed by
  Freeze/Erosion.lean (same key as Parts I–II).
  - The fifteen restated files: Flags/UI and Freeze/{Reef, Wick, Cards, Query, Wharf, Cut, Mine,
    Geode, Slat, Erosion, Refract, Refraction, Rung, Quartz}; support: EC/Flame (Job.gate_stamp) and
    Place/Complete (`placeAPI`). Each was read through the sources service.
  - None of them contains `sorry`, `admit`, `native_decide` or an axiom, and every one of the 107
    filed line locators points at the declaration it names (report).
  - Cited by path and declaration name, never by line.
- Mathlib and Tau Ceti, by declaration, at the pins (Suppliers).
- No book or paper is cited, and none is needed: every route is written out, and G1–G4 are proved
  from the libraries and the suppliers. Nothing was missing, so no `needs-references.toml` was
  written.

## Risks

- **R1 — supplier readiness (a merge-order hold, not a design defect).** Nine suppliers have no ORDER
  line yet: Parts I–IV, MinimalCostLifts, MinimalCostLiftsPartII, GeometryOfPositiveForms, ECE VI and
  ECE VII. Parts III–IV have no brief on board main yet (C7), so their ids are the family's rule until
  then. This part can be designed against the briefs' frozen ids, but it cannot merge before them.
- **R2 — the chain of additions under 2.7.** 2.7(b), (d)–(f), 3.8 and 4.14 use MinimalCostLifts 2.2,
  whose routes use MinimalCostLifts' addition to CATZeroSpaces, which in turn needs
  RestrictionToSynchronizedIntervals' CATZeroSpaces §3.5 and HyperfiniteLengthCategoriesPartVI's
  Layer 1 addition. If either is refused, MinimalCostLifts keeps its filed routes (its C6), and
  nothing here changes. Cite the addition by title until it has an id (C2).
- **R3 — the internal universe.** Everything except G1 needs R_g, arenas, boards and transfer, far
  above the libraries, so Suggested.lean carries only G1 (C8).
- **R4 — notation.** The filing has more than a dozen letter and word clashes (C3), several of them
  inside one formula (s in 4.13, R_g in 2.6). A design that leaves one unresolved will be sent back.
- **R5 — the class of place data and box stock.** G4 depends on Part IV stating §8(h)–(j) given the
  class, and on LocalDifferentsThroughEmbeddings §3.8(g). If Part IV's design discharges the class
  itself, 2.6(a), (b) lose the hypothesis and G4 becomes their restatement; keep the filed forms in
  either case (C4).
- **R6 — near-standard points in the collection's universe.** 4.12 reads GeometryOfPositiveForms
  §§1, 6(g) through NonstandardExtensionsAndTransfer §1.14(d), as GeometryOfPositiveForms' brief
  (C5) says. If that design does not keep the remark, 4.12's design must check that the bounded
  universe of HyperfiniteLengthCategories is such an extension, or restate the clauses it uses.
- **R7 — sources.** Both sources are author-page and certified. The formal library is machine-written
  and unrefereed. That does not matter here: every route is written out (T1, or T2 with the Lean's
  steps named) and the library is cited only as a locator.
