Verdict: design
Name: CalibrationOfShiftedHeight
Base: none
Owner: none

## Scope

This is Part I of the roadmap CalibrationOfShiftedHeight, filed as board issue #46787. The filed text
(`packages/CalibrationOfShiftedHeight/filed.md`) is the specification, and the design reads all of it.
This brief records the verdict and binds the design to the corrections C1–C9 and the general targets
G1–G4 below. The report (`reports/TARGET-CalibrationOfShiftedHeight.md`) records the searches, the
locator checks and the hand checks of the filed routes. The filed routes check out. No filed
statement is false as written. One consequence of the r ≤ 0 convention needs a Check (C5).

| Part | Roadmap | State on the board (2026-12-27) |
| --- | --- | --- |
| I | CalibrationOfShiftedHeight | this target, #46787 |
| II | CalibrationOfShiftedHeightPartII | target #47029, available; no triage file yet |
| later | palettes with a family of isometric charts | named in both filed scopes; not filed |

**Why `design`.** The target opens a roadmap. It continues no existing roadmap in that roadmap's
direction. It builds on suppliers by section:
- GeometryOfPositiveFormsPartII: the space M, rigidity of pseudodistances, profiles;
- HyperfiniteLengthCategoriesPartVI: arenas, distance, tails;
- SimultaneousTranslatedFlagsPartV: uniformly small tails, the point of a segment;
- AnalyticRankFromPrimeSums: clips, rails, tracks, hues.

None of them plans calibration, test data, allowances, gears, strips or layouts. GeometryOfPositiveFormsPartII
§13 names this roadmap as the one that *applies* its §§1–5. That makes this roadmap a consumer of it, not
its Part II.

**No merge.** I compared the target object by object with every open target and design on the board.
- *CalibrationOfShiftedHeightPartII* (#47029, filed after this one) is the next part. Its content is
  disjoint: integral representations at a slot, tuned diagonal actions, the clamp around a second
  point, flag height, graph transport, translates, and the recovery and existence conditions. It cites
  this part's Notation and §§1, 2, 2(b), 2(c), 2(c)(iii), 5, 6, 12(a), 13 and 13(2). Two parts of one
  roadmap are not an overlap.
- *SimultaneousTranslatedFlagsPartV* (#46648) has its own "calibrated" families indexed by W(n),
  with losses and support inequalities (its 3.8). The filed §§3 and 6 here *compare* with it and use
  only its 1.2 and 2.7(c). Its triage brief lists this roadmap among the neighbours, not the overlaps.
- *MinimalCostLifts* (#47009) and *QuadraticDistanceLattices* (#47316) own envelopes of losses and
  abstract L² lattices. Their triage briefs record that this roadmap shares an area with them, not a
  theory, and I agree. §5 here takes no infimum and asserts no attainment.
- *AnalyticRankFromPrimeSums* (#47314) owns cell tests, rails and its own "layouts" and "layout
  bound" (its Layer 4), all different objects. §9 here uses only its clips, rotations, rails, tracks
  and hues.
- *ClippedMotionOfFlags* I–IV (#47030, #47379, #47492, #47705) cite this part by section
  (Consumers). None of them restates it.

No other filing on the board restates the ten Assembly files restated here.

**Not a duplicate.** Main, the 182 open roadmap pull requests and the pinned Mathlib and Tau Ceti
own none of these objects (report, "Ownership"): the calibration hypotheses, approximation within
allowances, penalized lower bounds of test data, distance bounds and equality in standard part over
M, gears, strips, layouts, the budget requirement, the clipped label and the prices of a strip. The
only overlaps are the comparisons the filing itself makes:
- CATZeroSpaces §1.3 (Reshetnyak's inequality, real distances);
- ConvexAnalysisAndDuality §2.3 (infimal convolution);
- OptimalTransport §10.4 (Moreau–Yosida);
- Tau Ceti `TauCeti.moreauYosida`, `TauCeti.infConv` and `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le`.

**What the roadmap owns.** The layers are those the dependencies force. Each is named by its
mathematics.
- *Layer 1, one-sided bounds up to infinitesimals and the parameter space* (1.1–1.2): the calculus
  of x ⊴ a in an ordered field containing ℝ, the topology of M and its internal points.
- *Layer 2, distance bounds, test data and the calibration hypotheses* (2.3–2.6): the
  standard-part pseudodistance of a family Ψ : M → Pt(V) and the two rigidity criteria through
  GeometryOfPositiveFormsPartII §4, tails of such families, approximation within (D, H), and the
  six calibration hypotheses with their four consequences (2.6, the headline).
- *Layer 3, strips, gears and layouts* (3.7–3.12): recipes and strips, the gain of a small shear and
  gears, layouts with legality and the budget requirement, the clipped label and the polarization
  identity, the prices of a strip, and strips as slots. This layer uses nothing from Layers 1–2. Its
  internal order is 3.7 and 3.8 (suppliers only), then 3.9, 3.10, 3.11 and 3.12, each on the ones
  before. The design may split it into two layers, for example *strips, gears and layouts*
  (3.7–3.9) and *labels, prices and slots of a strip* (3.10–3.12), if it keeps the ids.
- *Layer 0, calibration over an ordered field* (0.14, G1): §§3, 5 and 6 for a pseudometric with
  values in any ordered field containing ℝ, of which Layer 2 is the case of an arena.
- *Relation to the manuscript*: filed §13, with no status.

**Boundaries.** This part does not do the following:
- construct a family satisfying (R1)–(R6) in an arena (G2 gives a real model only);
- prove any instance of the budget requirement;
- state GeometryOfPositiveFormsPartII's rigidity theorems, HyperfiniteLengthCategoriesPartVI's
  geometry of arenas, SimultaneousTranslatedFlagsPartV's tails, or AnalyticRankFromPrimeSums' rails;
- state any statement of the manuscript: Corollary 7.32 and Proposition 7.9 are compared, never
  used;
- infer a score estimate from §9.

### Corrections and conventions (binding on the design)

- **C1, ids.** Consumers cite this part by filed §k(x) (Consumers):
  - CalibrationOfShiftedHeightPartII cites the Notation and §§1, 2(b), 2(c), 2(c)(iii), 5, 6, 12(a),
    13, 13(2);
  - ClippedMotionOfFlags I–IV cite the Notation and §§1, 1(a)–(d), 7, 10, 10(a), 11, 11(a), 11(c).

  So number the sections `L.k` with the filed number k as minor id, keep every clause letter, and
  say in the Conventions that "§k(x)" in the family's numbering is clause (x) of the section with
  minor id k.

  | filed | id | layer |
  | --- | --- | --- |
  | §§1–2 | 1.1–1.2 | one-sided bounds up to infinitesimals and the parameter space |
  | §§3–6 | 2.3–2.6 | distance bounds, test data and the calibration hypotheses |
  | §§7–12 | 3.7–3.12 | strips, gears and layouts |
  | — | 0.14 | calibration over an ordered field (G1) |
  | §13 | section "Relation to the manuscript" | after Layer 3 |

  - The filed Notation becomes the Conventions. CMF III cites "Notation", so the Conventions say that
    they are the filed Notation.
  - New clauses take the next free letter of their section and are never inserted between filed
    clauses: G3 is 2.5(d) and G4 is 1.2(d).
  - If the design keeps no Layer 0, G1 becomes clauses 2.3(f), 2.5(e) and 2.6(e), and G2 becomes
    2.6(f).
  - The Conventions carry the table above once. Never name a layer "Layer 1 (§§1–2)".
- **C2, supplier ids.** The filing cites its suppliers in their families' short numbering. Translate
  each citation once, to the ids in the Suppliers section. Every cited id exists there with the
  content the filing uses (report, "Supplier ids").
  - HyperfiniteLengthCategories §§5(c–e), 6(a), 7(a,c) are 2.5(c)–(e), 3.6(a) and 3.7(a), (c).
  - HyperfiniteLengthCategoriesPartII: §1(a) is 1.1(a), which recalls ValuationsOfOrderedFields
    §2.3; §1(b) is 1.1(b); §2 and §2(d) are 1.2 and 1.2(d); §6 is 2.6.
  - HyperfiniteLengthCategoriesPartVI §§1, 2, 2(b), 5(a), 5(d), 6(b), 6(c), 7(a), 7(c) are 1.1, 1.2,
    1.2(b), 2.5(a), 2.5(d), 2.6(b), 2.6(c), 2.7(a) and 2.7(c). That design states this numbering in
    its Conventions.
  - ValuationsOfOrderedFields §2(b) is §1.2(b): st on the finite elements is a monotone ring
    homomorphism onto ℝ. §5(d) is §2.3(d): for x, y in the ring at the scale, x ≤ₐ y says
    π(x) ≤ π(y). At g = 2 that ring is O_fin, and with §1.2(b) this gives the filed "x ≤ₐ y iff
    st x ≤ st y".
  - AnalyticRankFromPrimeSums: §2(a) is 2.1, §2(b) is 2.2, §3(a) is 3.1, §3(f) is 3.6, and "its
    notation" is its Conventions (that triage's table: filed letter n is minor id n).
  - SimultaneousTranslatedFlagsPartV: §2 is 1.2 and §7(c) is 2.7(c); §8(1) and §8(4) are 3.8,
    Definitions (1) and (4). That part's triage, C1, keeps the numbered definitions.
  - RestrictionSpacesOfStations §6(a) is §1.6(a) at the head of #9131.
  - PressureLawsAndTaggedPackets "Notation and conventions" is the bullet *Bands* of its
    Conventions, which gives c·b = (ca, cb) for c > 0.
  - GeometryOfPositiveForms and GeometryOfPositiveFormsPartII keep the filed ids; their triages froze
    them (their C1). "The Remark of GPF II §1" is GeometryOfPositiveFormsPartII §1(e), by that brief's
    C3.
  - The filing reads GeometryOfPositiveForms §1 (near and near-standard points) in the universe of
    HyperfiniteLengthCategories. GeometryOfPositiveForms states §1 for every nonstandard extension,
    and its brief (C5) says that consumers in that universe apply it through
    NonstandardExtensionsAndTransfer §1.14(d). Add NonstandardExtensionsAndTransfer §1.14(d) to the
    needs of 1.2.
- **C3, the citation form of board-only suppliers.** On 2026-12-27 the following are board packages
  only, with no roadmap pull request:
  - GeometryOfPositiveForms;
  - GeometryOfPositiveFormsPartII;
  - AnalyticRankFromPrimeSums;
  - HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartVI;
  - SimultaneousTranslatedFlagsPartV.

  The section check refuses a signed citation of such a name, and then reads none of its bare ids.
  Cite them in the board's bare form (`Name 2.6; Name 2.7`) on every Needs line and in every
  Dependencies paragraph. Sign only the names with an open pull request:
  - RestrictionSpacesOfStations (#9131);
  - ValuationsOfOrderedFields (#8690);
  - NonstandardExtensionsAndTransfer (#8484);
  - PressureLawsAndTaggedPackets (#7656);
  - and the roadmaps on main.

  Recheck each round, since supplier pull requests open. Prose citations may keep `§`. Never write
  a board-only name followed by ", Part …", "Theorem" or a similar locator word: the section check
  then reads the name as a source key and drops its citations.
- **C4, one symbol, one meaning.** The filing reuses words and letters against its suppliers and
  inside this part. The Conventions rename each clash once and mention the filed word.
  - *strip.* AnalyticRankFromPrimeSums 3.1 has the "strip of a rail over s", and §9's reward
    integrates against that strip. Keep "strip" for the objects of 3.7, which ClippedMotionOfFlags
    II–III cite as "strips". Call the supplier's object "the restriction of the track at p to
    meet(q, q′, 𝔭)".
  - *layout, layout bound.* AnalyticRankFromPrimeSums has both, as other objects (data (n, s, x, m, σ)
    and the bound LB of its Layer 4). Say so in the Conventions. "Strip layout" is a fine name here.
  - *tail.* The tail (1 + C)^(−2) of a strip (3.7, used in lin and loss) clashes with
    tail(X, Y, u) of HyperfiniteLengthCategoriesPartVI 1.2, used in 2.4. Rename the strip's tail.
  - *slot.* The slots j ∈ I × {main, echo} of a layout (3.9) clash with the slots of
    RestrictionSpacesOfStations 1.6, and 3.12(d) uses both in one sentence. Rename the layout's
    slots.
  - *band.* band(q) = (x, x + ℓ] is a band in log coordinates. B(x, l) = (e^x, e^{x+l}) is a band
    of RestrictionSpacesOfStations 1.6 and of PressureLawsAndTaggedPackets (Conventions), and
    AnalyticRankFromPrimeSums 3.6 has "the band (0, ω]". Keep them apart.
  - *lies in.* B*(x, l) "lies in" B*(y, m) (3.12(a)) means non-strict inclusion of endpoints. It is
    not the strict "inside" of PressureLawsAndTaggedPackets.
  - *gain, charge, loss.* HyperfiniteLengthCategoriesPartVI lists these as collection words for other
    objects. gain_r and charge(G) (3.8) and loss(d) (3.11) are this roadmap's own.
  - *calibrated.* The calibration hypotheses of 2.6 are not "calibrated for (x, J)" of
    SimultaneousTranslatedFlagsPartV 3.8, Definition (4), nor the calibration of SmoothedRampStatesPartIV.
  - *Letters.* Rename what is ambiguous. Keep the letters that GeometryOfPositiveFormsPartII freezes:
    M, σ_r, ρ_r, c_t, J_r, L_r, λ_r, p^k, s_t, y_v, x_{m,v}, y_0, o.
    - d is the arena distance, the recipe d of 3.7–3.11, d° the standard-part pseudodistance, and the
      cone distance of GeometryOfPositiveForms in 3.8's route.
    - D is the allowance (2.5–2.6), the distance of V(n), and D_q (3.10).
    - c is the scale coordinate of p, the cost c(f), the clip constant C of a strip, and the real c
      of 3.8(c).
    - m is the weight m(V), the strip parameter m, and the m of x_{m,v} and of a gear.
    - b is the coordinate of p and the bank b of a strip. The library writes b r for λ_r.
    - s is the vertical step s_t, s = e^x of a strip, the shift s(𝔭), and a point in 2.4(a)'s
      route.
    - t is a time, the point t = (x_{m,0})^k of 3.8, and the thickness of a slot (3.12).
    - σ is σ_r and the sign of a strip.
    - w is the weight w(𝔭), the penalty weight of 2.5, and the w of 2.4(f).
  - *Standard parts.* Mathlib's `ArchimedeanClass.stdPart_eq_sSup` uses sup{r : ι(r) < x}, and the
    filing uses sup{a : ι(a) ≤ x}. The two agree on finite elements, where alone st is used. Say so
    once.
- **C5, the convention "every real r" and its Check.** The filing reads GeometryOfPositiveFormsPartII
  §1 at every real r, with ρ_r = √σ_r for the total square root. That brief's C2 binds its design to
  state §1 this way, and its §1(d) holds at every r because a shear leaves c unchanged. Keep r > 0
  exactly where filed: 2.3(b) second half, (c)–(e); 2.6 through (R1); 3.8(a)–(c). The design adds
  one Check.
  - For r < 0, ρ_r is not a pseudometric. Take p = (0, 0, 0, 0), p′ = (0, 0, 0, 1) and
    q = (1, 0, 0, 1). Then ρ_r(p′, p) = 0, because σ_r(p′, p) = r/2 < 0. Also
    ρ_r(p′, q) = d(h_p, h_q) = 1 and ρ_r(p, q) = √max(1 + r/2, 0) < 1, so the triangle inequality
    fails at (p′, p, q).
  - st d_Ψ is a pseudometric (HyperfiniteLengthCategoriesPartVI 2.5(a), 2.6(c)). So equality in
    standard part for r < 0 holds for no Ψ, and 2.4(d)–(f) are vacuous there. The convention has
    content at r = 0, where ρ_0(p, q) = d(h_p, h_q) ignores the scale coordinate.
  - The distance bound for r < 0 is satisfiable (by a constant Ψ). It forces d_Ψ(p, p′) ≺ 1 whenever
    h_p = h_{p′}.
- **C6, statuses.**
  - The filed statuses stand: T1 for 1.1–2.6, 3.7, 3.8 and 3.10–3.12; "definitions" for 3.9; no
    status for the relation to the manuscript.
  - G1–G4 are argued here (Final targets), and the design writes their routes out.
  - The calibration hypotheses (R1)–(R6) and the budget requirement enter as hypotheses only. No
    statement may discharge them silently, and the design says once that this part verifies
    neither.
  - The triage checked the following by hand (report): 1.1; 2.3(a)–(e); 2.4(a)–(f); 2.5(a)–(c) and
    the Comparison; 2.6(a)–(d); 3.8(a)–(c); 3.10(b), (d); 3.11(a)–(e); 3.12(b).
  - The design checks the rest line by line: 1.2(a)–(c), 3.7's bounds and 3.12(a), (c), (d).
- **C7, locators.** The filed `file:line` Source lines are lines of Lean files and may not appear in
  the roadmap.
  - Cite OAI26lib by folder, file and declaration name in plain type, as the sibling roadmaps do,
    with RC = lean/OAI/NumberTheory/RankCircuits. The declarations are:
    - Assembly/Capped: Capped and its lemmas;
    - Assembly/HParam: vec, panel, HParam, mk, near_iff, ns_iff, dsq_near, dsq_bdd, panel_near,
      shear_near;
    - Assembly/Sheet: Short, Sheet, Slip, shadow, null, cone, uitail, ui, finite_tail, TailSlip,
      chord, profile, shear_law, TailSlip.slip;
    - Assembly/Reach: Bench, Reach, Recovery, Floor, Moreau, Reach.of_test, Moreau.lower,
      Floor.moreau, Recovery.reach, Rig, Rig.cone, Rig.recovery, Rig.sheet, Rig.moreau;
    - Assembly/Recipe: Recipe, Strip;
    - Assembly/Gain: gain, Gear, Gear.charge, Gear.charge_nonneg, Gear.choose;
    - Assembly/Layout: meet, pay, reward, Return, Return.Pair, Step, Layout, Layout.Legal,
      Layout.Bound, Budget, Budgets;
    - Assembly/Paint: δ, D, paint, polar_paint;
    - Assembly/Price: invWidth, store, premium, loss, blemish and the lemmas;
    - Assembly/Realize: logBand, fence, model, slot_good, stamps_apart.
  - The manuscript OAI26BSD is cited by printed number and page: Definition 2.5 (p. 15); Definitions
    2.6–2.7 with displays (2.3) and (2.4) (p. 16); Definition 7.8 and Proposition 7.9 (p. 430);
    Definition 7.31 and Corollary 7.32 (p. 452). Never by line of build/main.tex.
- **C8, `Suggested.lean`.** The filed statements live in arenas at a scale, with R_g, legality and the
  internal universe. Those are roadmap definitions far from simple, so the filed forms of 2.3–2.6
  and 3.12 stay in the README, and "How to read the build" says so. Their real case (G1 at K = ℝ)
  and the real-valued sections are statable at the pins with simple definitions. `Suggested.lean`
  states these, each with `sorry`, with no `set_option` and no sorry'd data:
  1. the real headline, 0.14(c) at K = ℝ: for a Mathlib `PseudoMetricSpace` X, a map
     Ψ : ℝ → M → X and real test data under the real (R1)–(R6), J_r(q)·exp(−√λ_r·D) ≤ H for every
     (D, H) within which some Ψ_α(q) is approximated;
  2. the real model 0.14(e) (G2);
  3. the Moreau–Yosida reading 2.5(d) at K = ℝ (G3), through `TauCeti.moreauYosida`;
  4. 3.8(c), the existence of gears;
  5. 3.10(d), the polarization of the product.

  The simple definitions are exactly the ones these need:
  - M as ℝ × ℝ × ℝ × ℝ or a four-field structure, and h_p as the real 2 × 2 matrix with entries
    e^a + e^bθ², e^bθ, e^b;
  - σ_r through `Matrix.riemDist`, and ρ_r, J_r, L_r, λ_r, p^k, s_t, y_v, x_{m,v};
  - test data with approximation within (D, H), recovery, floor and the penalized lower bound;
  - the clip clip_a(x) = (|a + x| − |a − x|)/2 and the weight of a prime-power index;
  - Recipe, Strip, the label and the payoff.

  The imports are the Mathlib modules used, `TauCeti.Analysis.Matrix.AffineInvariantDistance` and
  `TauCeti.Analysis.GradientFlow.MoreauYosida.Basic`. These definitions repeat
  GeometryOfPositiveFormsPartII's simple definitions of M, which are not at the pins. Keep them
  identical in form to that roadmap's `Suggested.lean`.
- **C9, Checks the design adds.**
  - The real model of G2, worked at p = (0, 0, 1, 0), r = 2, t = 1: L_2(p) = 2, λ_2 = 2, and the
    bound reads 2·(1 + 1) = 4 ≤ J_2(f) + ρ_2(f, s_1 p)² for every f.
  - The r < 0 witness of C5.
  - A gear for r = 1 and c = 0, from 3.8(c)'s route: g = 3/4. Take m with 2e^{2/m} < 3 and
    (3/4)e^{1/m} < 1 (m = 6: 2e^{1/3} ≈ 2.79 < 3 and (3/4)e^{1/6} ≈ 0.886 < 1). Then take v with
    6e^{−v/2} < 1 − 0.886 (v = 8 gives 6e^{−4} ≈ 0.110). Charge 6(e^{1/3} − 1) ≈ 2.37, and
    charge − 4g ≈ −0.63 < 0.
  - A computed strip: x = 0, ℓ = 1/10, m = 1, C = 1, b = 2000, σ = 1, with the recipe rank = false,
    N = 1, η = 1/10. Check 3.11(b) buy·loss = 8N·diag + lin and 3.11(d) mass(q) = m·s·inv
    numerically.
  - Polarization at h = 0. Then Q₁ = 0, the payoff loses its middle term, and A = Φ·∫P₁Q₂ dμ, with
    Φ = m·s·m′·s′·log p·e^{−y}.

## Final targets

**Notation, as filed.**
- K is a linearly ordered field with an ordered ring embedding ι : ℝ → K (Mathlib `ℝ →+*o K`).
  ≼, ≺, ≤ₐ, =ₐ are the relations at g = 2 (HyperfiniteLengthCategoriesPartII 1.1(a)).
- st is the standard part on finite elements (ValuationsOfOrderedFields §1.2(b); Mathlib
  `ArchimedeanClass.stdPart`). x ⊴ a means x ≤ₐ ι(a), for x ∈ K and real a, even for infinite x.
- V is an object of an arena at a scale g (HyperfiniteLengthCategoriesPartVI 1.1), with points Pt(V),
  weight m(V), distance d, segments seg and tails tail(X, Y, u) (its 1.2), all in R_g
  (HyperfiniteLengthCategoriesPartII 2.6).
- M, p = (a, b, θ, c), h_p, σ_r, ρ_r, c_t(p, q), J_r, L_r, p^k, λ_r = 1 + 2/r, s_t, y_v and x_{m,v}
  are those of GeometryOfPositiveFormsPartII §1, at every real r. y_0 = (0, 0, 0, 0) and
  o = (−1, 1, 0, 0). Division by zero gives 0.
- A prime-power index is 𝔭 = (p, e) with e ∈ {1, 2}, shift s(𝔭) = e·log p, weight
  w(𝔭) = log p·e^{−s(𝔭)/2} and angle θ_𝔭 = e·θ_p. γ = N(0, 2) (AnalyticRankFromPrimeSums,
  Conventions).

**The filed targets** (filed §k(x) = L.k(x); OAI26lib file in brackets):

1. **1.1, one-sided bounds** (filed §1; Assembly/Capped). Prove the following.
   - (a) ι(a) ⊴ a and 0 ⊴ 0. x with standard part a has x ⊴ a. x ⊴ a and a ≤ b give x ⊴ b. x ⊴ a
     and y ≤ₐ x give y ⊴ a.
   - (b) ⊴ is additive, also over finite sums.
   - (c) If x ⊴ a, y ≥ 0 and st y = b, then yx ⊴ ba. For real b ≥ 0, ι(b)x ⊴ ba and
     x/ι(b) ⊴ a/b, both 0 at b = 0.
   - (d) x ⊴ a with st x = b gives b ≤ a, and 0 ⊴ a gives 0 ≤ a.
2. **1.2, the parameter space and its internal points** (filed §2; Assembly/HParam). Prove the
   following.
   - (a) M carries the topology of ℝ⁴. The coordinates, p ↦ h_p, the tuple of four continuous
     functions, (x ↦ p(x)^{k(x)}) and (x ↦ σ_{r(x)}(p(x), q(x))) are continuous.
   - (b) Put pan_n(p) = (a, b, e^c·I) ∈ W(n) for a finite set n. Then pan_n(p^k) = pan_n(p), pan_n
     is continuous, and D(κ_{θ_p}(pan_n p), κ_{θ_q}(pan_n q))² = σ_{|n|}(p, q), also for n = ∅. No
     injectivity is claimed.
   - (c) For the extended maps on *M, with p, q ∈ *M, p′, q′ ∈ M and r, k ∈ *ℝ:
     - (i) p is near p′ iff each coordinate of p has standard part the coordinate of p′;
     - (ii) p is near-standard iff its coordinates are finite;
     - (iii) st r = r′ and p, q near p′, q′ give st σ_r(p, q) = σ_{r′}(p′, q′), and σ_r(p, q) is finite
       for finite r and near-standard p, q;
     - (iv) pan_n and shears preserve nearness.
3. **2.3, distance bounds and the standard-part pseudodistance** (filed §3; Assembly/Sheet). For
   Ψ : M → Pt(V) write d_Ψ(p, q) = d(Ψp, Ψq).
   - *Definitions.* Ψ satisfies the distance bound for r if d_Ψ(p, q) ⊴ ρ_r(p, q) for every pair.
     Ψ has equality in standard part for r if st d_Ψ(p, q) = ρ_r(p, q) for every pair. Ψ is
     shear-invariant if d_Ψ(p^k, q^k) =ₐ d_Ψ(p, q) for all p, q and real k.
   - (a) Equality in standard part gives the distance bound and shear invariance.
   - (b) Under the distance bound every d_Ψ is finite and 0 ≤ d°_Ψ := st d_Ψ ≤ ρ_r. For r > 0,
     d°_Ψ² = σ_r at a pair iff st d_Ψ = ρ_r there.
   - (c) For r > 0, the distance bound with shear invariance makes d°_Ψ satisfy (i)–(vii) of
     GeometryOfPositiveFormsPartII §4.
   - (d) **Theorem.** Let r > 0, and let Ψ be shear-invariant and satisfy the distance bound. Suppose
     st d_Ψ(p, q) = ρ_r(p, q) for every pair with J_r(c_t(p, q)) = J_r(p) for all real t. Then Ψ has
     equality in standard part for r.
   - (e) **Theorem.** Let r > 0, and let Ψ be shear-invariant and satisfy the distance bound. Suppose
     J_r(p)·e^{−√λ_r·d°_Ψ(p, q)} ≤ J_r(q) for all p, q, and st d_Ψ(p, q) = ρ_r(p, q) whenever
     θ_p = θ_q. Then Ψ has equality in standard part for r.
4. **2.4, one-sided tails** (filed §4; Assembly/Sheet). Here r is any real number. T and ∼ are those
   of SimultaneousTranslatedFlagsPartV 1.2. Ψ is tail-invariant if
   tail(Ψp^k, Ψq^k, u) =ₐ tail(Ψp, Ψq, u) for all p, q and real k, u.
   - (a) The distance bound together with T(Ψp, Ψq) for all pairs with θ_p = θ_q gives T(Ψp, Ψq) for
     all pairs. The same holds for ∼.
   - (b) The distance bound with m(V) finite makes every tail(Ψp, Ψq, u) finite.
   - (c) The distance bound with tail invariance gives shear invariance.
   - (d) Equality in standard part gives d(seg(Ψp, Ψq, t), Ψc_t(p, q)) ≺ 1 for 0 ≤ t ≤ 1.
   - (e) Equality in standard part, tail invariance and m(V) finite make
     F(p, q, u) = st tail(Ψp, Ψq, u) satisfy the three laws of a shear-invariant profile for r
     (GeometryOfPositiveFormsPartII §5).
   - (f) Under (e)'s hypotheses, for every p and real k ≠ 0 some real w > 0 has σ_r(p, p^k) = 2w² and
     tail(Ψp, Ψp^k, w·u) =ₐ ι(w)·tail(Ψy_0, Ψo, u) for every real u.
5. **2.5, test data and approximation within allowances** (filed §5; Assembly/Reach). Test data on V
   indexed by a set F are pt : F → Pt(V), an admissibility predicate on F and a cost c : F → R_g.
   - *Definitions.*
     - X is approximated within (D, H) if, for every real ε > 0, some admissible f has
       d(pt f, X) ⊴ D + ε and c(f) ⊴ H + ε.
     - X is recovered at H if it is approximated within (0, H).
     - The data have a floor if 0 ≤ₐ c(f) for every admissible f.
     - The penalized lower bound (w, β) holds at X if ι(β) ≤ₐ c(f) + ι(w)·d(pt f, X)² for every
       admissible f.
   - (a) The closure facts of filed §5(a): a single test, D ≥ 0, transport along d(X, Y) ⊴ R,
     monotonicity in H, and weakening of the predicate.
   - (b) If the penalized lower bound (w, β) holds at X with w ≥ 0 and X is approximated within
     (D, H), then β ≤ H + w·D².
   - (c) Conversely, if the data have a floor, w > 0 and β ≤ H + w·D² for every (D, H) within which
     X is approximated, then the penalized lower bound (w, β) holds at X.
6. **2.6, the calibration hypotheses (the headline)** (filed §6; Assembly/Reach, Rig). Let r be real,
   Ψ : ℝ × M → Pt(V), (α, p) ↦ Ψ_α(p), and test data on V. The calibration hypotheses are:
   - (R1) r > 0;
   - (R2) a floor;
   - (R3) every Ψ_α satisfies the distance bound for r;
   - (R4) for θ_p ≠ 0 and real t > 0, the penalized lower bound (L_r(p)/(2t), L_r(p)(1 + λ_r t/2))
     holds at Ψ_{θ_p}(s_t(p));
   - (R5) Ψ_{θ_p}(p) is recovered at J_r(p);
   - (R6) for all α, D, H and q, Ψ_0(q) is approximated within (D, H) iff Ψ_α(q) is.

   Under (R1)–(R6):
   - (a) **Theorem.** If Ψ_α(q) is approximated within (D, H), then J_r(q)·e^{−√λ_r·D} ≤ H.
   - (b) Every Ψ_α(q) is recovered at J_r(q).
   - (c) **Theorem.** If Ψ_α is shear-invariant and st d(Ψ_αp, Ψ_αq) = ρ_r(p, q) whenever θ_p = θ_q,
     then Ψ_α has equality in standard part for r.
   - (d) **Theorem.** For real m > 0, v and α, the penalized lower bound
     (m/2, r + (m/2)·λ_r·(r/m)²) holds at Ψ_α(x_{m,v}).
7. **3.7, recipes and strips** (filed §7; Assembly/Recipe, Assembly/Layout).
   - A recipe is (rank, N, η) with N ≥ 1, N = 1 off rank mode, 0 < η ≤ 1/10 and η = 1/(2k) for a
     natural k. Its fee is η² in rank mode and 1 otherwise.
   - A strip is (x, ℓ, m, C, b, σ) with 0 < ℓ ≤ 1/10, m > 0, C > 0, 1000(1 + C) ≤ b and
     σ ∈ {±1}.
   - Put s = e^x, band(q) = (x, x + ℓ], amp = 8bm√s, the strip's tail (1 + C)^{−2} (rename it, C4),
     tax, diag, lin and cost(d) as filed.
   - f_q(z) = m·e^{x−z}, C_q(z) = C·e^{(z−x)/2}, b_q(z) = b·e^{(z−x)/2}, mass(q) and mom_a(q).
   - Prove b ≥ 1, s > 0, amp > 0 and k ≥ 5.
8. **3.8, the gain of a small shear and gears** (filed §8; Assembly/Gain). Put t = (x_{m,0})^k and
   gain_r(m, v, k) = (m/2)(σ_r(t, y_v) − σ_r(t, x_{m,v}) − σ_r(x_{m,v}, y_v)), which is 0 at m = 0.
   - (a) For r > 0 and m > 0: (r − m·e^{−v/2})·k²/(e^{r/m} + k²) ≤ gain_r(m, v, k).
   - A gear for r is (m, v, g) with m ≥ 1, g > 0 and g·k² ≤ gain_r(m, v, k) for k near 0. Its
     charge is m·r·(e^{2/m} − 1).
   - (b) For r > 0, every charge is ≥ 0.
   - (c) **Theorem.** For r > 0 and every real c < r, some gear G has charge(G) − 4g < −2c.
9. **3.9, layouts, legality and the budget requirement** (filed §9; Assembly/Layout; definitions).
   - meet(q, q′, 𝔭), the payoff pay_d, and the reward rew_d(q, q′; R, χ, 𝔭). The reward integrates
     against the restriction of the track at p to meet(q, q′, 𝔭); it is zero for p ∉ S.
   - Returns (p₀, k ≥ 1, ζ = ±1), with gap 2k·log p₀ and error
     err(d, θ) = √(1 + ζ·cos(2kθ_{p₀})) + ((1 − ζ)/2)·η. Echoes.
   - Steps; layouts over I and E; legality (L1)–(L8) for S.
   - mom_a, cover, mass and cost of a layout, and debit(G).
   - The layout bound for (G, R, χ, K): reward(R, χ) − cover ≤ charge(G)(1 + 30/N) − debit(G) +
     K·(cost + err(d, θ)·cover).
   - The budget condition: the layout bound for every legal layout over finite I, E, with χ clear
     in rank mode.
   - The budget requirement for (S, θ, χ, r): for every gear G for r there are tracks R for (S, θ)
     and K ≥ 1 satisfying the budget condition for (G, R, clear, K) and for (G, R, χ, K).
10. **3.10, the clipped label and polarization** (filed §10; Assembly/Paint). δ_q = 1/(N√s),
    D_q = b·δ_q, ramp_q(j) and paint_q(i, u, z, v) as filed.
    - (a) Positivity, the bound δ_q·C(|i| + |u|), continuity in v and mean zero under γ.
    - (b) The rewriting in z.
    - (c) Integrability of products on a probability space.
    - (d) **Theorem (polarization of the product).** Let q, q′ be strips, 𝔭 = (p, e) a prime-power
      index, h and z real with y = z + s(𝔭), and V, W measurable on a probability space, not
      necessarily independent. Then there are reals A, B such that, for i ∈ {±1} and every real u,
      m·s·m′·s′·log p·e^{−y}·(D_q·D_{q′} + ∫ paint_q(i, u, z, V)·paint_{q′}(h·i, u, y, W) dμ)
      = (w(𝔭)/N²)·∫ pay_d(q, q′; σσ′h; z, y, V, W) dμ + i·u·A + (u² − 1/3)·B.
11. **3.11, the prices of a strip** (filed §11; Assembly/Price). Define inv, vol, hor, blemish, α, buy,
    store, premium(d) and loss(d) as filed.
    - (a) The positivity and comparison facts.
    - (b) store = N·D_q, α·amp = m·s, α·vol = buy, buy·loss = 8N·diag + lin, and
      buy·loss + fee ≤ 8·cost.
    - (c) blemish/vol ≤ premium, blemish ≤ 64·cost, and the bound by loss.
    - (d) The integrals: mass(q) = m·s·inv, mom_{1/2} = vol/8 and mom_{−1/2} = hor/8.
    - (e) Echoes keep hor and scale amp by e^{−gap}; err ≥ 0; the cover, mass and cost of a layout
      are ≥ 0.
12. **3.12, strips as slots** (filed §12; Assembly/Realize). B(x, l) and B*(x, l), the stamp S(q, e)
    and slot(q, ε).
    - (a) Endpoints, ℓ = l, inclusion, dilation and apartness of the internal bands.
    - (b) The band and the quantities t, μ = ε·vol, ν = ε·hor and self = ε²·blemish of slot(q, ε)
      for ε > 0.
    - (c) slot(q, ε) is Good at G when ε and 1/ε are moderate at G.
    - (d) **Theorem.** In a layout legal for some S, the slots of two distinct layout positions are
      apart, for every ε ∈ *ℝ.

**General targets** (each beside the filed ones, which stay final targets as filed):

- **G1, 0.14: calibration over an ordered field.** Let K and ι be as in the Notation. A K-pseudometric
  on a set X is d : X × X → K with d ≥ 0, d(x, x) = 0, symmetry and the triangle inequality. It has
  the four-point property if, for all x₁, …, x₄,
  d(x₁, x₃)² + d(x₂, x₄)² ≤ d(x₂, x₃)² + d(x₄, x₁)² + 2·d(x₁, x₂)·d(x₃, x₄).
  - (a) 2.3(a)–(e) hold verbatim for every Ψ : M → X, assuming the four-point property in (c)–(e).
  - (b) 2.5(a)–(d) hold for test data pt : F → X, admissible, c : F → K.
  - (c) 2.6(a), (b), (d) hold for Ψ : ℝ × M → X under (R1)–(R6) read in (K, ι, X). 2.6(c) holds when
    d has the four-point property.

  *Instances.*
  - K = R_g, ι = ofReal and X = Pt(V) give 2.3, 2.5 and 2.6. Use HyperfiniteLengthCategoriesPartVI
    2.5(a), 2.6(c) and 2.6(b), whose second form is the four-point property.
  - Pair-law cones over K (that roadmap's 0.19).
  - Real pseudometric spaces (K = ℝ, ι = id, where ⊴ is ≤ and st is the identity). For these,
    Reshetnyak's inequality gives the four-point property in CAT(0) spaces
    (`TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le`).

  *Route.* The filed routes use only nonnegativity, symmetry, the triangle inequality and, for (c)–(e)
  of 2.3, the four-point estimate (HyperfiniteLengthCategoriesPartVI 2.5(a), 2.6(b), (c)), with §1
  over K. Name the four-point property after HyperfiniteLengthCategoriesPartVI's addition to
  CATZeroSpaces, *Metrics with values in an ordered field* (its item (ii) concludes it). Cite that
  addition by its title until it has an id on a pull request.
- **G2, 0.14(e): the calibration hypotheses are consistent.** At K = ℝ, for every r > 0, take:
  - X = M with ρ_r, a metric by GeometryOfPositiveForms (K1), as a product metric;
  - Ψ_α = id for every α;
  - F = M, pt = id, every f admissible, c = J_r.

  Then (R1)–(R6) hold. *Route.*
  - (R2) J_r > 0 (GeometryOfPositiveFormsPartII §1(c)). (R3) Equality. (R5) f = p. (R6) Ψ does not
    depend on α.
  - (R4). GeometryOfPositiveForms (K3) gives |log h_p(e_0) − log h_q(e_0)| ≤ d(h_p, h_q).
    Cauchy–Schwarz then gives |log J_r(f) − log J_r(q)| ≤ √λ_r·ρ_r(f, q).
  - J_r(s_t p) ≥ L_r(s_t p) = L_r(p)·e^{λ_r t} (GeometryOfPositiveFormsPartII §1(c)). With
    D = ρ_r(f, s_t p), e^y ≥ 1 + y and D²/(2t) − √λ_r·D ≥ −λ_r t/2, this gives
    J_r(f) + (L_r(p)/(2t))·D² ≥ L_r(p)(1 + λ_r t/2).

  So the theorems of 2.6 are not vacuous at K = ℝ, and in this model 2.6(a) is the cone inequality
  itself. No arena model is claimed.
- **G3, 2.5(d): the Moreau–Yosida reading as a statement.** The filed Comparison of §5 becomes a
  clause. Suppose the data have a floor. Then the pairs (D, H) within which X is approximated form a
  closed subset of [0, ∞)², upward closed in both coordinates. It is the epigraph of
  φ(D) = inf{H : X is approximated within (D, H)} (∞ when empty), and φ is lower semicontinuous and
  nonincreasing.
  - For w > 0, the penalized lower bound (w, β) holds at X iff
    β ≤ `TauCeti.moreauYosida` φ̃ (1/(2w)) 0, where φ̃ is φ on [0, ∞) and ⊤ on (−∞, 0), with
    values in `EReal`.
  - Equivalently, iff β ≤ (`TauCeti.infConv` φ̃ (z ↦ w·z²))(0).
  - *Route.* 2.5(a)–(c) and `TauCeti.le_moreauYosida_iff`. Closedness from the ε in the definition;
    D ≥ 0 by 2.5(a); H ≥ 0 by the floor and 1.1(d).
  - It holds wherever 2.5 holds, so in 0.14(b) too. OptimalTransport §10.4 and
    ConvexAnalysisAndDuality §2.3 stay comparisons.
- **G4, 1.2(d): internal points in every nonstandard extension.** 1.2(c)(i)–(iv) hold in every
  nonstandard extension of the standard universe in the sense of NonstandardExtensionsAndTransfer
  §1.14, for the extended maps on *M. The collection's universe is the case given by its §1.14(d).
  The route is the filed one: GeometryOfPositiveForms §1 is stated for every nonstandard extension.

## Suppliers

All are earlier in the merge order or must be placed before this roadmap. GeometryOfPositiveForms,
GeometryOfPositiveFormsPartII, AnalyticRankFromPrimeSums and SimultaneousTranslatedFlagsPartV are
not yet in `merge-order/ORDER.txt`, and this roadmap goes after all of them.

- **GeometryOfPositiveForms** (board design #47315, blocked; triage brief on board main; filed ids):
  - its conventions with (K1), (K2) and (K3) (G2);
  - §§1(b) and 1(d)(ii): near and near-standard points;
  - §3(c)(i), (ii), (v): the forms h(a, b, θ) with exchange of variables and the distance bounds
    used in 3.8;
  - §6: W(n), V(n), κ_θ and D.
- **GeometryOfPositiveFormsPartII** (board design #47783, blocked; triage brief on board main; filed
  ids):
  - §1(a)–(d) at every real r (its C2) and §1(e), the Remark (its C3);
  - §2(a), the vertical test, and §2(b), the horizontal minimum, used in 2.6;
  - §4 (i)–(vii), §4(a) and §4(b), used in 2.3;
  - the profile laws of §5 and §5(b), used in 2.4.
- **AnalyticRankFromPrimeSums** (board design #47314, blocked; triage brief on board main):
  - Conventions: prime-power indices with e ∈ {1, 2}, s, w, θ_𝔭 and γ;
  - 2.1, clips; 2.2, symmetry of γ;
  - 3.1, rotations and rails with their strips; 3.6, colourings, hues and tracks.
- **HyperfiniteLengthCategories** (board design, ORDER line 530): 2.5(c)–(e), transfer; 3.6(a),
  internal maps; 3.7(a), (c), hyper arithmetic and the internal exp and log. Used in 3.12.
- **HyperfiniteLengthCategoriesPartII** (board design, ORDER line 528):
  - 1.1(a), (b), the relations and their laws in every ordered field;
  - 1.2 and 1.2(d), scales and the closure of moderate elements;
  - 2.6, R_g with ofReal.
- **HyperfiniteLengthCategoriesPartVI** (board design, ORDER line 534):
  - 1.1, arenas;
  - 1.2 and 1.2(b), shift, seg, d, tail and the joint calculus;
  - 2.5(a) and 2.5(d), symmetry, and d² as the sum of the two tails at 0;
  - 2.6(b), the four-point estimate; 2.6(c), the triangle inequality;
  - 2.7(a) and 2.7(c), subadditivity, tail ≤ d at 0, and the Lipschitz bound of tails;
  - 0.19, pair-law cones, as an instance of G1 only;
  - its CATZeroSpaces addition *Metrics with values in an ordered field*, item (ii), for G1.
- **SimultaneousTranslatedFlagsPartV** (target #46648; triage submitted, brief not on board main):
  - 1.2, T(X, Y) and X ∼ Y;
  - 2.7(c), the point of a segment at prescribed standard-part distances;
  - 3.8, Definitions (1) and (4), as a comparison in 2.3 and 2.6 only.
- **RestrictionSpacesOfStations** (#9131, ORDER line 625): §1.6(a), stamps, slots, ℓ, μ, ν, self,
  apartness, Mod_g and Good_g.
- **PressureLawsAndTaggedPackets** (#7656, ORDER line 62): Conventions, the bullet *Bands*, positive
  dilation c·b.
- **ValuationsOfOrderedFields** (#8690, ORDER line 527): §1.2(b), st; §2.3(d), the relations in
  P_g.
- **NonstandardExtensionsAndTransfer** (#8484, ORDER line 529): §1.14 and §1.14(d) (1.2, G4).
- **Comparisons only** (main): CATZeroSpaces §1.3 (Reshetnyak, quadrilateral characterization);
  ConvexAnalysisAndDuality §2.3 (infimal convolution); OptimalTransport §10.4 (Moreau–Yosida
  resolvents).
- **Mathlib** (names checked in the pinned source):
  - `ArchimedeanClass.stdPart`, `ArchimedeanClass.stdPart_monotoneOn`, `ArchimedeanClass.stdPart_add`,
    `ArchimedeanClass.stdPart_mul`, `ArchimedeanClass.stdPart_map_real`,
    `ArchimedeanClass.mk_sub_pos_iff`, `ArchimedeanClass.stdPart_eq_sSup`;
  - `continuous_induced_dom`, `continuous_induced_rng`;
  - `Real.add_one_le_exp`, `Real.one_sub_inv_le_log_of_pos`, `integral_exp`;
  - `ProbabilityTheory.gaussianReal_map_neg`, `MeasureTheory.integral_map`,
    `MeasureTheory.Integrable.mono'`;
  - `Real.sqrt_eq_zero_of_nonpos`, `Real.sqrt_sq_eq_abs`, `Real.sqrt_mul`, `Real.sqrt_le_sqrt`;
  - `QuadraticMap.polar`, `QuadraticMap.map_add`;
  - comparisons: `PseudoMetricSpace`, `LipschitzWith`, `Isometry`, `MeasureTheory.UniformIntegrable`,
    `MeasureTheory.uniformIntegrable_iff`.
- **Tau Ceti**: `Matrix.riemDist` and `TauCeti.wgm`, the carriers of d and c_t on P(2), through
  GeometryOfPositiveForms; `TauCeti.moreauYosida` and `TauCeti.le_moreauYosida_iff` (G3);
  `TauCeti.infConv` (G3); `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le` (comparison, G1
  instance).
- **Additions.** The filing asks no supplier for a new statement. Two conditions it needs are
  already binding on GeometryOfPositiveFormsPartII's design:
  - §1 at every real r (its C2);
  - §1(e), the Remark with status T1 (its C3).

  If that design drops either, 1.2(b), 2.3(a), 2.4(a), (d) and (f) lose a supplier (Risks).

## Consumers

On the board, by filed § of this part:
- **CalibrationOfShiftedHeightPartII** (#47029): Notation, 1.1, 1.2(b), (c), (c)(iii), 2.5, 2.6,
  3.12(a), and the relation to the manuscript (filed §13, 13(2)).
- **ClippedMotionOfFlags** (#47030): 3.7, 3.10, 3.10(a).
- **ClippedMotionOfFlagsPartII** (#47379): 1.1, 1.1(a)–(d), 3.7, 3.10, 3.11.
- **ClippedMotionOfFlagsPartIII** (#47492): Notation, 1.1, 1.1(a), 3.7, 3.10, 3.10(a), 3.11,
  3.11(a), 3.11(c).
- **ClippedMotionOfFlagsPartIV** (#47705): 1.1, 3.7, 3.10 and 3.10(a). It calls what it uses "the
  strip unit".
- **The later part on palettes and isometric charts** (not filed). Both filed scopes name it, and it
  derives the shifted bounds from the unshifted ones.

In prose only, since they are earlier in the merge order: ZerosOfEllipticLFunctions (#7622) and
RankAndOrderOfVanishing (#7620), the end goals named in the filing.

## Sources

- **OAI26BSD (M1).** OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*,
  OpenAI Math Release preprint, December 19, 2026 edition, not peer reviewed.
  - Repository openai/math, commit 25d68c0, folder
    `preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026`,
    file paper.pdf.
  - Apache-2.0, licence class author-page, certified (`sources.toml`).
  - Locators, read in the text: Definition 2.5 (p. 15); Definitions 2.6–2.7 with (2.3), (2.4)
    (p. 16); Definition 7.8 and Proposition 7.9 (p. 430); Definition 7.31 and Corollary 7.32
    (p. 452). Printed pages equal page positions.
  - Used only in the relation to the manuscript (filed §13).
- **OAI26lib.** The formal library in the same repository, lean/OAI/NumberTheory/RankCircuits/Assembly:
  Capped, HParam, Sheet, Reach, Recipe, Gain, Layout, Paint, Price, Realize.
  - Commit 25d68c0, Apache-2.0, author-page, certified.
  - The ten files were read at that commit. None contains `sorry`, an axiom or `native_decide`, and
    every filed locator names the declaration the filing says (report).
  - Machine-written and unrefereed; consulted as text.
- No other text is needed. `needs-references.toml` is not written.

## Risks

- **R1, board-only suppliers.** Seven suppliers are board packages without a roadmap pull request
  (C3). Four of them are not yet in the merge order:
  - GeometryOfPositiveForms and GeometryOfPositiveFormsPartII, designs blocked;
  - AnalyticRankFromPrimeSums, design blocked;
  - SimultaneousTranslatedFlagsPartV, triage only.

  The section check and the depcheck cannot see them. The bare form keeps the README clean, but this
  roadmap cannot be merged before them. Placement is the intake's job.
- **R2, supplier ids may still move.** SimultaneousTranslatedFlagsPartV's ids (1.2, 2.7(c), 3.8)
  come from its triage brief, which is not on board main. GeometryOfPositiveFormsPartII's §1(e)
  exists only by its brief's C3. The design rechecks each cited id against the supplier's design
  README when it lands.
- **R3, conditions on GeometryOfPositiveFormsPartII.** If its design states §1 only for r > 0, the
  r = 0 and r < 0 readings of 2.3–2.4 lose their supplier. If its design gives the Remark no status,
  1.2(b) does. Fall back to stating the needed identities here, with the routes the filing gives.
- **R4, hypotheses only.** The headline 2.6 and the budget requirement of 3.9 are conditional, and no
  arena family satisfying (R1)–(R6) is constructed anywhere on the board yet. G2 shows that the
  hypotheses are consistent at K = ℝ. A reviewer may still ask what the arena form buys. The
  answer is the consumers: CalibrationOfShiftedHeightPartII applies 2.5–2.6 to test data on the
  views of a slot, a setting this part cannot supply.
- **R5, route-specific objects.** Recipes, strips, returns, layouts and the budget requirement are
  definitions of one development's tests at primes, with its constants: 1/10, 1000(1 + C), 30/N and
  64. They are definitions, not shortcuts, and AnalyticRankFromPrimeSums' triage records that a
  maintainer ruled the same question in scope there. Keep them as defined objects with their own
  names (C4), and recheck every constant.
- **R6, unrefereed sources.** Both texts are machine-written. The triage recomputed 2.3–2.6, 3.8,
  3.10(b), (d), 3.11 and 3.12(b) and found no error (report). The design rechecks 1.2 and 3.12(a),
  (c), (d) line by line (C6).
- **R7, homonyms.** "Strip", "layout", "tail", "slot", "band", "gain", "charge", "loss" and
  "calibrated" each have another meaning in a supplier or neighbour (C4). A README that keeps them
  unglossed will be read wrongly by the section check's readers and by reviewers.
