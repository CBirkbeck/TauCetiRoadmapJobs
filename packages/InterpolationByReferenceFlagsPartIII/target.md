Verdict: part-ii
Name: InterpolationByReferenceFlagsPartIII
Base: InterpolationByReferenceFlags
Owner: none

# Interpolation by reference flags, Part III: uniform grains and windows, threshold integrals of hinge functionals of flags, the Huber penalty, the clamp about a flag, and the recoil inequality

Filed as board issue #46240. The filed text (`packages/InterpolationByReferenceFlagsPartIII/filed.md`)
is the specification, and the design reads all of it. This brief records the verdict and binds the
design to the conventions C1–C9 and the general target G1 below. The report
(`reports/TARGET-InterpolationByReferenceFlagsPartIII.md`) records the searches and the checks.
Every filed route was re-derived and holds; no filed statement is false as written.

| Part | Roadmap | State on the board |
| --- | --- | --- |
| I | InterpolationByReferenceFlags | triaged (design, `packages/InterpolationByReferenceFlags/target.md`); DESIGN #47862, blocked |
| II | InterpolationByReferenceFlagsPartII | target #46158; uses nothing of Part I, and this part uses nothing of it |
| III | this roadmap | target #46240 |
| IV–VIII | InterpolationByReferenceFlagsPartIV, …, PartVIII | targets #46374, #46375, #46420, #46490, #46622; all cite this part |

**Why `part-ii`.** This entry is a later part of the roadmap InterpolationByReferenceFlags and
continues it in its own direction. Its statements are tools of the family's sweeps: integration on
the line and in the threshold (uniform grains, windows, threshold integrals of hinge functionals of
flags), the Huber penalty of two flags, the clamp of a flag about a flag and the ladder penalty with
the recoil inequality. It cites Part I by its ids (Part I 1.1(a)(1), 1.1(b)(3) named only; 2.6
interleaving; 3.9 the laws of the normalised functionals). Part I's brief lists it as a consumer,
and Parts IV–VIII consume it. Its filed description of the family (I; II; III; "further parts")
agrees with the eight parts on the board, so no correction of the family table is needed.

**No merge, not a duplicate** (report §§2–3).
- *Same family.* Parts IV–VIII and four other open targets cite this part's filed ids and restate
  none of it (Consumers). Part II neither cites it nor is cited by it.
- *CalibrationOfShiftedHeightPartII* (#47029) §6 defines, for points of an arena, the clamp
  cl_c(X; Y) = shift(X, −c) ⊔ (Y ⊓ shift(X, c)), "the formula by which RFL III §5 clamps a flag
  about another, here for points", with a truncated hinge and a truncated L¹ distance. It restates
  another library file (Assembly/Grab.lean), cites this part's 3.4 and 3.5 for its comparison and
  so comes later in the merge order. It is a consumer, not an overlap to merge; see G1 and R3.
- *PointInsertionForFlagsPartIII* (#46194) uses clamp(X, a, b) of HyperfiniteLengthCategoriesPartIV
  1.4(d), a flag clamped between two constants: another object.
- *No roadmap, pull request, package or library* has uniform grains in this sense, windows with the
  clipped parameter θ, threshold integrals of owe/nowe of flags, the Huber penalty of two flags or
  of two points, the clamp of a flag about a flag, ladders or the recoil inequality. The libraries
  have the real Huber score (Tau Ceti `TauCeti.huberScore`), infimal convolution
  (`TauCeti.infConv`), Moreau–Yosida (`TauCeti.moreauYosida`) and soft thresholding
  (`TauCeti.softThreshold`), but no Huber loss and no infimal-convolution identity for it (C3).

## Conventions and corrections (binding)

- **C1. Section ids.** The family convention (Part I's brief, C1): item L.k = filed §k, clause letters
  and numbers kept.
  - Layer 1, integration on the line: 1.1 (uniform grains, filed §1), 1.2 (windows, filed §2).
  - Layer 2, threshold integrals of hinge functionals of flags: 2.3 (filed §3).
  - Layer 3, the Huber penalty and the clamp: 3.4 (filed §4), 3.5 (filed §5).
  - Layer 4, ladders and recoil: 4.6 (filed §6).
  - So filed §1(e)(5) is 1.1(e)(5), §3(g) is 2.3(g), §5(b)(4) is 3.5(b)(4), §6(d)(2) is 4.6(d)(2).
    Nine consumers cite these ids (Consumers); renumbering would break them.
  - New ids collide with none: 0.7 (the Huber loss over a linearly ordered field, C3) and 0.8 (G1)
    in a Layer 0. If a check refuses a Layer 0, 0.7 becomes 3.4(d) and 0.8 becomes 3.5(k). The
    Summary carries the filed → id table.
  - The order is forced: 2.3 uses 1.2; 3.4 uses 1.2, 2.3 and 0.7; 3.5 uses 1.2, 3.4, 0.7 and 0.8;
    4.6 uses 3.4 and 3.5. 1.1 is used by no later section of this part (it is used by Parts IV–VIII)
    and sits with 1.2 as integration on the line.
- **C2. Supplier ids.** Every family supplier keeps its filed number as minor id (Part I's C4 and
  HyperfiniteLengthCategoriesPartVI's Conventions). Write `Supplier L.k(x)` for the filing's
  `Supplier §k(x)`:
  - HyperfiniteLengthCategoriesPartII: §1 = 1.1, §2 = 1.2, §6 = 2.6, §7 = 2.7, §8 = 3.8,
    §11 = 4.11, §12 = 4.12, §13 = 4.13;
  - HyperfiniteLengthCategoriesPartIII: §9 = 3.9, §14 = 3.14 (D(U, V) = dim U − dim(U ⊓ V), the
    leakage leak of this part);
  - HyperfiniteLengthCategoriesPartIV: §§1–4 = 1.1–1.4, §§5–7 = 2.5–2.7, §§8–10 = 3.8–3.10;
  - HyperfiniteLengthCategoriesPartVI: §1 = 1.1, §2 = 1.2, §5 = 2.5, §6 = 2.6, §7 = 2.7,
    §10 = 3.10, §13 = 4.13; its Layer 0 (0.17–0.20, pair-law cones over an ordered field) is cited
    by G1;
  - ExtractionOfGaussianFlags: §10 = 3.10;
  - InterpolationByReferenceFlags (Part I): §1 = 1.1, §6 = 2.6, §9 = 3.9.
  - Roadmaps on main keep their own ids: ConvexAnalysisAndDuality §2.3, MathematicalStatisticsFoundations
    §9.2, OptimalTransport §10.4, VariationalAnalysisAndMetricRegularity §2.4,
    MathematicalStatisticsNonparametric §6.4, FirstOrderOptimization §§1.1, 3.2, StochasticOrders §4.1,
    CATZeroSpaces §1.3.
  - Citation form at the time of triage: ExtractionOfGaussianFlags has an open pull request (#9330,
    whose §3.10 is the cited section), so it is cited signed; the HyperfiniteLengthCategories parts and
    Part I are board-only and take the bare form the section check accepts for board-only suppliers
    (`HyperfiniteLengthCategoriesPartIV 2.5; HyperfiniteLengthCategoriesPartVI 3.10`), on Needs lines
    and Dependencies paragraphs together. Re-check at design time against the open pull requests.
  - Part I 1.1(a)(1) and 1.1(b)(3) are named only (the filing says so): prose, not Needs.
- **C3. The addition to ConvexAnalysisAndDuality §2.3 is clause (i) only; clause (ii) is stated here
  as 0.7.**
  - *A1 (filed §4, addition (i)), host ConvexAnalysisAndDuality §2.3, Normed tier.* For r ≥ 0 and a
    real normed space E, infConv (y ↦ r‖y‖) (z ↦ ‖z‖²/2) (x) = H_r(‖x‖) in EReal, with H_r(a) = a²/2
    for a ≤ r and r·a − r²/2 for a ≥ r; at time τ > 0 the Moreau envelope
    inf_y (r‖y‖ + ‖x − y‖²/(2τ)) is H_(τr)(‖x‖)/τ. Route as filed (reverse triangle inequality and the
    minimiser y = ((a − r)/a)·x for a = ‖x‖ > r). The whole statement is the addition: only special
    cases or neighbours are stated, namely
    - ConvexAnalysisAndDuality §2.3, Layer 2 Checks: infConv |·| (x²/2) on ℝ, radius one;
    - Tau Ceti `TauCeti.infConv_mul_norm_eq_of_mem_subdifferential`: on a real inner product space,
      the k-Lipschitz regularisation of f equals f at a point with a subgradient of norm ≤ k; with
      f = ‖·‖²/2 this is the value ‖x‖²/2 for ‖x‖ ≤ r;
    - MathematicalStatisticsFoundations §9.2: the real Huber loss as the antiderivative of the Huber
      score (no infimal convolution);
    - OptimalTransport §10.4, Checks: the resolvent of |·| on ℝ is soft thresholding; Tau Ceti
      `TauCeti.sub_softThreshold_eq_max_min`: u − softThreshold r u = max(−r, min(r, u)), the Huber
      score;
    - VariationalAnalysisAndMetricRegularity §2.4: Moreau envelopes of proper closed convex functions
      in finite dimension (gradient formula, a target in prose).
    The remark that the envelope is the greatest r-Lipschitz function below ‖·‖²/2 cites
    InternalWeakCurves' addition A2 (the Lipschitz envelope of offers) where it is hosted, after
    ConvexAnalysisAndDuality §2.3 or, by its fallback, InternalWeakCurves §7; it is a remark, not a
    dependency of a numbered statement. *Fallback:* if ConvexAnalysisAndDuality does not take A1,
    this part states it as 0.7(i) with its filed route; it is never stated twice.
  - *0.7 (filed §4, addition (ii)), stated here.* ConvexAnalysisAndDuality's Conventions fix
    extended-real functions on real vector spaces ("a statement that departs from them is a
    different target"), and 3.4–3.5 use the identities in the ordered field R_G. So the
    ordered-field form lives in this part (final target 0.7 below). Its real case is compared with
    A1 at E = ℝ, `TauCeti.huberScore`, `TauCeti.sub_softThreshold_eq_max_min` and
    FirstOrderOptimization §1.1 at K = 1; FirstOrderOptimization §3.2 is named only, as filed.
- **C4. Statuses.** As filed: 1.1 definitions, instances as said, T1 the rest; 1.2 definitions,
  instances in (a) except the first moment for arbitrary f, T1 there and in (b), (c); 2.3 T1 (a)–(c),
  (f), (g), instances (d), (e); 3.4 definition, T1; 3.5 definitions, instance (j), T1 the rest; 4.6
  definitions, instance (a), sums of instances (b)(2), (3), T1 the rest. Two notes stay as filed:
  where a route names Part I 3.9(a), an outline (T2) there, the fact is taken from
  HyperfiniteLengthCategoriesPartVI 2.5(d) and 2.7(c) (T1 there). 3.4(a) is the combination of
  HyperfiniteLengthCategoriesPartVI 2.5(d) and 2.6(a) at the unit points. If the design routes
  3.4(b), 3.5(c)–(h) through G1, their Status reads "T1: instance of 0.8 at the unit points".
- **C5. Locators.**
  - M1 (manifest key OAI26BSD) by printed number and printed page (printed page = page position):
    Definition 7.11, p. 431 (Relation of 3.4); Theorem 7.12 and its hypothesis on R_i and F_i,
    p. 432 (Relation of 4.6); Definition 7.14, p. 433 (Classification of 2.3); Definition 7.17,
    pp. 435–436 (Relation of 4.6); the clamp min(u + r_i, max(u − r_i, z)) and the 1-Lipschitz
    derivative of the Huber term in §7.4.3, p. 440 (Classification of 3.5); the subadditivity of
    directed leakage under joins and its dual under meets in §7.4.4, p. 441 (Relation of 4.6). The
    filed "l." numbers are the filer's and never appear in the roadmap.
  - The library (key OAI26lib, openai/math at commit 25d68c0) by folder RC/SQ/Meter, file and
    declaration name, never by line. Its names: Mark (multiple of ε), Together (∼_ε), Rail (uniform
    grain; six fields), line and make (1.1(b)(1), (2)); atMark, telescope; slot, snap, area,
    slot_afford, difference, area_left; grained, fine, snap_mono; Span (window), clip, clock (θ),
    hinge; strip, strip_unit, moment; trace, over, float, float_unit; huber, tail_add, huber_eq,
    Span.huber_strip; lower, upper, clamp, swing, swing_bound, clamp_of, nudged_of_box, tilt;
    huber_clamp; step_square, step, scatter, clamp_move, huber_move, Nudged.nd_step,
    Nudged.ntail_stop, nd_square_diff_val; Ladder (four fields), level, total (Σ_l), cap (top), toll
    (the ladder sum S_l), drop, cost, plus, minus, clamping, penalty, positive, upper, recoil.
    `Nudged` is Part I 2.6's interleaving. Every filed file:line was checked and lands on the
    declaration named (report §5).
- **C6. One symbol, one meaning.** Fix each once in Conventions:
  - *K* is the clamp in 3.5(g) and the ordered field of HyperfiniteLengthCategoriesPartVI 0.17 used
    by G1: write the field as 𝕂 (or F) and keep K for the clamp, or the reverse, once;
  - *u* is the volume unit u_V and the scalar argument of H_r and ψ_r in 0.7; *d* is the argument of
    owe in 2.3(a), (b) and the distance d; *r* is a radius (3.4, 3.5), a shift (2.3(f)) and the
    window end of 3.5 and 4.6(e); *h* is the ladder step here and a roof scale in Part I 1.2–1.5;
    *s* is a grain; *level* is a ladder level, not the level of an internal type;
  - *clip(t)* of 1.2(b) (a number clipped to [a, b]) is not clip(X, b) of
    HyperfiniteLengthCategoriesPartVI 1.2 (a point clipped to a constant band); *clamp_r(Y, X)* of
    3.5 (about a flag) is not clamp(X, a, b) of HyperfiniteLengthCategoriesPartIV 1.4(d) (between
    constants);
  - *mass* is said of a cell, *weight* of a view (m_V) or a pair-law cone (m); line(a, b) is the
    measure of HyperfiniteLengthCategoriesPartIV 2.5(b), line(a, r, n) the grain of
    ExtractionOfGaussianFlags 3.10(d);
  - *penalty* only in "Huber penalty" and "ladder penalty"; neither is M1 Definition 7.11's
    "penalty for a uniform offset" nor a penalty of another roadmap.
- **C7. Comparisons stay comparisons.** Mathlib `Set.projIcc` (1.2(b)),
  `MeasureTheory.lintegral_comp_eq_lintegral_meas_le_mul` (Classification of 2.3),
  `ConvexOn.le_slope_of_hasDerivAt`, `ConvexOn.slope_le_of_hasDerivAt` (alternative route of 3.5(d)),
  `oneLePart_def` (additive form, the positive part); Tau Ceti
  `TauCeti.intervalIntegral.integral_max_sub_zero_pow` (Classification of 1.2(c), Relation of 3.4),
  `MeasureTheory.Integrable.max_sub_zero` and
  `MeasureTheory.Integrable.integral_max_sub_zero_eq_integral_measureReal_Ioi` (layer cake for the
  stop-loss transform, Notation), `TauCeti.abs_max_min_le` (3.5(f)), `TauCeti.abs_huberScore_le`,
  `TauCeti.sub_huberScore_mul_huberScore_sub_nonneg`, `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le`
  (Classification of 3.5(j), through HyperfiniteLengthCategoriesPartVI 2.6(b)). The M1 paragraphs
  (C5) are comparisons. ExtractionOfGaussianFlags 3.10(b)'s Σ_i mass(i) = res hi s − res lo s is the
  case f = res of 1.1(e)(4), which holds for every grain and is stated here (EGF does not state it).
  CalibrationOfShiftedHeightPartII is later in the order and is not cited here.
- **C8. Suggested.lean.** The carriers of 1.1–4.6 (ℝˢ, R_G and scales, grains, length categories,
  flags, arenas, unit points) come from board roadmaps and are not in the pinned Mathlib or Tau Ceti;
  those statements cannot be stated at the pins, and the module docstring says so. What can:
  - 0.7 over a linearly ordered field (Mathlib `Field`, `LinearOrder`, `IsStrictOrderedRing`), with
    ψ_r and H_r as simple local definitions;
  - G1 over a pair-law cone, with a local copy of HyperfiniteLengthCategoriesPartVI 0.17's joint law
    and pair-law cone as that roadmap's companion file states them against Mathlib alone, marked as a
    copy; if the design judges the copy too heavy for an acceptance test, it omits G1 from the file
    and the README says why;
  - A1 only under the fallback of C3 (otherwise it belongs to ConvexAnalysisAndDuality), with
    `TauCeti.infConv` and the import of `TauCeti.Analysis.Convex.InfimalConvolution`.
  Imports name only the Mathlib and Tau Ceti modules used; no sorry'd data, no `set_option`.
- **C9. Checks to add** (the filed Checks stay).
  - 1.1: for ε > 0, x ∼_ε y if and only if ⌈x/ε⌉ = ⌈y/ε⌉ (internal ceiling, by transfer of
    Mathlib `Int.ceil`), and ⌈x⌉_s = ε·⌈x/ε⌉ for −A < x ≤ A: the multiples of ε are the kε, k a
    hyperinteger, and x ≤ kε if and only if ⌈x/ε⌉ ≤ k.
  - G1 in the one-point weighted model of HyperfiniteLengthCategoriesPartVI 0.17 (P = 𝕂, weight 1),
    ρ = 1, x = 3, y = 0: the clamp is 1, huber = 9/2 − 2 = 5/2 = 1·3 − 1/2; (e) reads
    1/2 + 1·2 = 5/2; (g) reads ((1 − 3)² − 9 + 1)/2 + 2 = 0; (d) at t = −1 reads
    3/2 ≤ 5/2 − 1 + 1/2. Negative control for ρ ≥ 0 in (c): at ρ = −1 the clamp is shift(Y, 1) and
    the swing is m > ρ·m.
  - 3.5(b)(3), (5) allow r < 0; as Part I's report observes for 2.6, a flag is r-interleaved with
    another at r < 0 only on an object of dimension 0, so these cases are harmless and vacuous
    otherwise.

## Scope

**What this part owns.** Four layers as filed (C1) and a Layer 0 of two general statements.
0. *Layer 0.* 0.7, the Huber loss and score over a linearly ordered field (the filed addition (ii));
   0.8, the Huber penalty and the clamp in a pair-law cone (G1).
1. *Integration on the line* (1.1–1.2).
   - 1.1: multiples of ε and ∼_ε; the uniform grain of step ε on [−A, A] (definition, existence by
     line(−A, ε, 2n), cells of width ε and mass res ε); flags on it; the cell map and the ceiling
     ⌈x⌉_s; integrals ∫_s, sums over cells, telescoping over the cells of any grain, the difference
     formula and the integral of [⌈x⌉_s ≤ w]; moderation of cell values; picks and their snaps.
   - 1.2: windows (a, b]; the window formulas; the clipped parameter θ(t) = res clip(t); the hinge
     integral ∫_(a,b] max(x − θ(t), 0) dt = (max(x − res a, 0)² − max(x − res b, 0)²)/2.
2. *Threshold integrals of hinge functionals of flags* (2.3): owe and nowe in the threshold as
   differences of squared tails, θ(t)·dim X_t, dim X_t, leak(X_t, Y_t), leak(X_t, Y_(t−r)) and its
   normalised form.
3. *The Huber penalty and the clamp* (3.4–3.5).
   - 3.4: huber(X, Y, r) = (nd(X, Y)² − ntail(X, Y, −r)² − ntail(Y, X, −r)²)/2 for r ∈ R_G of either
     sign; its joint-law reading as the integral of H_r of the score difference; (a) the tail identity,
     (b) the box case, (c) the window integral; the Relation with M1 Definition 7.11.
   - 3.5: clamp_r(Y, X) and swing_r(Y, X); order, interleaving (1)–(5), the swing bound, the shift
     inequality, the splitting at the clamp, the second-moment bound, the three-point identity, the
     Lipschitz bounds (h), (i), and the four-point estimate in values (j).
4. *Ladders and recoil* (4.6): ladders (h, n), levels and top, Σ_l; the ladder sum S_l of two points
   of an arena with its laws (1)–(8); clamping; the ladder penalty pen_l of two flags with
   0 ≤ pen_l ≤ res n·nd²; the recoil inequality.

**What this part does not own.** Scales, R_G, val, res, legality, residue integrals and sums,
telescoping (HyperfiniteLengthCategoriesPartII); length categories, dim and leakage D
(HyperfiniteLengthCategoriesPartIII); grains, flags, boxes, shift, the line measure, integrals over
windows, lifts and their window formula, tr, over, d₁, frames, codes and pair
(HyperfiniteLengthCategoriesPartIV); pair-law cones, arenas, joint laws, owe, tail, d and their laws,
the four-point estimate, sorting, the volume unit, unit and fine points, nd, nd₁, nowe, ntail, ntr,
the excess (HyperfiniteLengthCategoriesPartVI); cells, picks, meshes, line(a, r, n)
(ExtractionOfGaussianFlags 3.10); interleaving and the laws of normalised functionals (Part I 2.6,
3.9); the real Huber score and loss (MathematicalStatisticsFoundations §9.2); infimal convolution
(ConvexAnalysisAndDuality §2.3, which receives A1); the Moreau envelope and resolvent
(OptimalTransport §10.4, VariationalAnalysisAndMetricRegularity §2.4); soft thresholding
(MathematicalStatisticsNonparametric §6.4); the stop-loss transform (StochasticOrders §4.1);
Reshetnyak's inequality (CATZeroSpaces §1.3). The randomized threshold sweep, the sweeps along
pairings and through pools, the joint optimum and the interpolation theorem are Parts IV–VIII.

## Final targets

**Filed targets** (C1 ids; statuses C4; each restates the declarations its filed Source line names,
C5).

| Id | Content | Status |
| --- | --- | --- |
| 1.1 | (a) multiples of ε, ∼_ε, (1)–(2); (b) uniform grains of step ε on [−A, A], (1) line(−A, ε, 2n), (2) existence when A is a multiple of ε and A, 1/ε are moderate, with lo, hi, cells, width ε, mass res ε, fineness, (3), (4); (c)(1)–(4) flags on a uniform grain; (d) cell_s, ⌈x⌉_s, (1)–(2); (e) ∫_s, (1)–(6), smallness of points and cells, (4) telescoping over the cells of any grain; (f) moderation of cell values at any scale g at which A and 1/ε are moderate; (g) picks | definitions; instances as said; T1 the rest |
| 1.2 | window (a, b]; (a) window formulas; (b) clip(t), θ(t); (c) the hinge integral | definition; (a) instances except the first moment for arbitrary f, T1 there; (b), (c) T1 |
| 2.3 | (a), (b) ∫_(a,b] owe/nowe(X, Y, d − θ(t)) dt as differences of squared tails/ntails; (c) ∫ θ(t)·dim X_t = (pair(X, X) − (res a)²·dim V)/2; (d) ∫ dim X_t = tr X − res a·dim V; (e) ∫ leak(X_t, Y_t) = over(X, Y); (f) ∫ leak(X_t, Y_(t−r)) = owe(X, Y, −res r); (g) its normalised form = nowe(X, Y, −res r) | T1 (a)–(c), (f), (g); instances (d), (e) |
| 3.4 | huber(X, Y, r); joint-law reading; (a) ntail(X, Y, r)² + ntail(Y, X, −r)² = nd² + 2r(ntr X − ntr Y) + r²m_V; (b) huber = nd²/2 for boxes a, b with res a + res b ≤ r; (c) ∫_(−a,a] nowe(X, Y, −θ(t)) dt = huber(X, Y, res a) + res a·(ntr X − ntr Y) + (res a)²m_V/2 | definition; T1 |
| 3.5 | clamp_r(Y, X) = (X ⊓ shift(Y, r)) ⊔ shift(Y, −r), swing_r(Y, X); (a) order; (b)(1)–(5) interleaving; (c) \|swing\| ≤ ρ; (d) huber(shift(X, t), Y, ρ) ≤ huber(X, Y, ρ) + res t·swing + (res t)²/2; (e) huber = nd(clamp, Y)²/2 + ρ·nd₁(X, clamp); (f) nd(clamp, Y)² ≤ ρ²m_V, nd(clamp, Y) ≤ ρ; (g) the three-point identity; (h) nd(clamp_r(Y, X), clamp_r(Z, T)) ≤ nd(X, T) + 2nd(Y, Z); (i) huber(X, Y, ρ) − huber(T, Y, ρ) ≤ 3ρ·nd(X, T); (j) the four-point estimate in values | definitions; instance (j); T1 the rest |
| 4.6 | ladders, levels, top, Σ_l; (a) telescoping; (b) S_l and (1)–(8); (c) clamping; (d) pen_l, (1) pen_l ≥ 0, (2) pen_l ≤ res n·nd², remark; (e) the recoil inequality: for (−r, r] a window with res r = 2h, T and R (r/2)-interleaved, R with box a, Y with box b, res a + res b ≤ top(l): pen_l(clamp_r(T, X), Y) ≤ pen_l(R, Y) − nd(R, Y)² + 4·nd(X, Y)² | definitions; instance (a); sums of instances (b)(2), (3); T1 the rest |

**0.7. The Huber loss over a linearly ordered field** (the filed addition (ii), C3). Let F be a
linearly ordered field, r ∈ F with r ≥ 0, ψ_r(u) = max(−r, min(r, u)) and
H_r(u) = (u² − max(u − r, 0)² − max(−u − r, 0)²)/2. For u, t ∈ F and c = ψ_r(u):
- (a) r·|y| + (u − y)²/2 ≥ H_r(u) for every y ∈ F, with equality at y = u − c (for r = 0, at y = u);
  so H_r(u) is the minimum of y ↦ r·|y| + (u − y)²/2;
- (b) H_r(u) = u²/2 if |u| ≤ r and r·|u| − r²/2 otherwise; H_r(u) = (u² − max(|u| − r, 0)²)/2;
- (c) |c| ≤ r; c·(u − c) = r·|u − c|; H_r(u) = c²/2 + r·|u − c|;
- (d) H_r(u + t) ≤ H_r(u) + t·c + t²/2.
Route (T1) as filed: the two bounds with absolute values, the three cases of c, and the minimiser
tested at u + t. Under the fallback of C3, (i) (A1) is 0.7(i). Real case: A1 at E = ℝ,
`TauCeti.huberScore` (= ψ_r on ℝ), `TauCeti.sub_softThreshold_eq_max_min` (the minimiser u − c is
soft thresholding), FirstOrderOptimization §1.1 at K = 1 for (d).

**New general target.**

- **G1 (the Huber penalty and the clamp in a pair-law cone; 0.8).** Let P be a pair-law cone over a
  linearly ordered field 𝕂 with square roots (HyperfiniteLengthCategoriesPartVI 0.17), with weight m;
  X, Y, Z, T ∈ P and r, ρ, t ∈ 𝕂. Put huber(X, Y, r) = (d(X, Y)² − tail(X, Y, −r)² −
  tail(Y, X, −r)²)/2, cl_ρ(Y, X) = (X ⊓ shift(Y, ρ)) ⊔ shift(Y, −ρ) and
  sw_ρ(Y, X) = tr cl_ρ(Y, X) − tr Y. Then:
  - (a) huber(X, Y, r) = huber(Y, X, r); in a joint law of X, Y with coordinates f, k, huber(X, Y, r)
    is the integral of H_r(f − k) (0.7(b)) when r ≥ 0; if X has box a, Y has box b and a + b ≤ r,
    then huber(X, Y, r) = d(X, Y)²/2;
  - for ρ ≥ 0: (b) shift(Y, −ρ) ≤ cl_ρ(Y, X) ≤ shift(Y, ρ), and cl_ρ(Y, X) is represented by
    k + ψ_ρ(f − k); (c) |sw_ρ(Y, X)| ≤ ρ·m; (d) huber(shift(X, t), Y, ρ) ≤ huber(X, Y, ρ) +
    t·sw_ρ(Y, X) + t²·m/2; (e) huber(X, Y, ρ) = d(cl_ρ(Y, X), Y)²/2 + ρ·d₁(X, cl_ρ(Y, X));
    (f) d(cl_ρ(Y, X), Y)² ≤ ρ²·m; (g) (d(cl, X)² − d(Y, X)² + d(cl, Y)²)/2 + ρ·d₁(X, cl) = 0 for
    cl = cl_ρ(Y, X);
  - for every ρ ∈ 𝕂: (h) d(cl_ρ(Y, X), cl_ρ(Z, T)) ≤ d(X, T) + 2·d(Y, Z).
  The filed 3.4(b) and 3.5(c)–(h) are G1 at the unit points (the object V of the unit view,
  weight m_V ≤ 1, HyperfiniteLengthCategoriesPartVI 3.10(a), (c)) with ρ = res r, the unit point of
  clamp_r(Y, X) being cl_(res r)(Y°, X°); m_V ≤ 1 turns (c), (d), (f) into the filed forms. The
  filed 3.5(a) is the order clause of G1(b) read in the lattice of flags, where it follows from the
  lattice laws alone (unit points are monotone but do not reflect order). Route
  (T1): (a)–(g) concern two elements and constants, so they are the scalar facts of 0.7 at every
  point of a joint law (HyperfiniteLengthCategoriesPartVI 0.17(b)), the box clause by 0.18(e); (h)
  as the filed route of 3.5(h), by sorting and shift isometry (0.19(a), (e)) and the triangle
  inequality (0.19(c)). 3.4(a) for points is 0.18(d) with 0.19(a). Not in G1: 3.5(i) (its route
  integrates in the threshold over a window, which a pair-law cone lacks, and it uses three
  elements), 3.5(b) (interleaving of flags) and 3.5(j) (HyperfiniteLengthCategoriesPartVI 0.19(b)
  already). Points of every object of every arena at a scale are pair-law cones
  (HyperfiniteLengthCategoriesPartVI 1.1), so G1 covers the points that
  CalibrationOfShiftedHeightPartII §6 clamps (R3).

## Suppliers

**On the board, earlier in the merge order** (ids by C2).
- *HyperfiniteLengthCategoriesPartII* (accepted design; order 528): 1.1 (≤ₐ, =ₐ), 1.2(d) (moderate,
  tiny, change of scale), 2.6(a)–(c) (R_G, val, res, √), 2.7(c), (d) (legal maps of R_G, small
  types), 3.8(e) (attained minima on testable types), 4.11(c)–(e) (residue integrals), 4.12(a), (b)
  (small types, residue sums), 4.13(a), (e) (telescoping over internal subsets and over [n]).
- *HyperfiniteLengthCategoriesPartIII* (order 531): 3.9(c), 3.14(b) (D(U, V) = dim U − dim(U ⊓ V)).
- *HyperfiniteLengthCategoriesPartIV* (order 532): 1.1 (grains, lo, hi, ceil_s), 1.2(a), (c)
  (flags, grained by, lies on, within [a, b], boxes), 1.3 (lattice of flags), 1.4(d) (shift; the
  clamp between constants, compared), 2.5(a)–(f) (the mesh measure, line(a, b), pieces, ∫_(a,b]),
  2.6(a) (window formula of lifts), 2.7 (tr, over, d₁), 3.8, 3.9(a), (b) (frames, codes, joint and
  ordered frames), 3.10(d) (pair, over and d₁ in codes).
- *HyperfiniteLengthCategoriesPartVI* (order 534): 0.17–0.20 (pair-law cones; for G1), 1.1, 1.2(b)
  (arenas, joint laws), 2.5(a)–(e), 2.6(a), (b), (e), 2.7(a), (c), (e) (owe, tail, d and their laws,
  four-point estimate, sorting, mean-value bounds), 3.10(a)–(c) (volume unit, unit view and weight
  m_V ≤ 1, fine and unit points, nd, nd₁, nowe, ntail, ntr), 4.13(d) (excess).
- *ExtractionOfGaussianFlags* (open pull request #9330; order 627): 3.10(a)–(d) (cells, left, right,
  width, mass, cellAt, sums over cells, picks and snaps, fine at d, meshes, line(a, r, n),
  uniform(a, b, n)).
- *InterpolationByReferenceFlags* (Part I; triage on the board, DESIGN #47862 blocked; not yet in
  ORDER.txt): 2.6(1), (4) (interleaving: inclusions in shifts, the bound d₁ ≤ r·dim V), 3.9(a) (laws
  of the normalised functionals, T2 there; C4); 1.1(a)(1), 1.1(b)(3) named only.

**On main.** ConvexAnalysisAndDuality §2.3 (infimal convolution; receives A1, C3);
MathematicalStatisticsFoundations §9.2 (real Huber score and loss); OptimalTransport §10.4 and
VariationalAnalysisAndMetricRegularity §2.4 (Moreau envelopes, compared); MathematicalStatisticsNonparametric
§6.4 (soft thresholding, compared); FirstOrderOptimization §§1.1, 3.2 (compared; §3.2 named only);
StochasticOrders §4.1 (the stop-loss form, the classification of owe and tail² as in
HyperfiniteLengthCategoriesPartVI); CATZeroSpaces §1.3 (Reshetnyak, compared through
HyperfiniteLengthCategoriesPartVI 2.6(b)). Each was read on main and has the content the filing
uses (report §4).

**Board, through a remark only.** InternalWeakCurves' addition A2 (after ConvexAnalysisAndDuality
§2.3, or InternalWeakCurves §7 by its fallback): the greatest-Lipschitz-minorant reading of A1.

**Pinned libraries** (searched; C7). Tau Ceti `TauCeti.huberScore`, `TauCeti.abs_huberScore_le`,
`TauCeti.sub_huberScore_mul_huberScore_sub_nonneg`, `TauCeti.abs_max_min_le`, `TauCeti.softThreshold`,
`TauCeti.sub_softThreshold_eq_max_min`, `TauCeti.infConv`, `TauCeti.infConv_mul_norm_eq_of_mem_subdifferential`,
`TauCeti.moreauYosida`, `TauCeti.intervalIntegral.integral_max_sub_zero_pow`,
`MeasureTheory.Integrable.max_sub_zero`, `MeasureTheory.Integrable.integral_max_sub_zero_eq_integral_measureReal_Ioi`,
`TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le`; Mathlib `Set.projIcc`,
`MeasureTheory.lintegral_comp_eq_lintegral_meas_le_mul`, `ConvexOn.le_slope_of_hasDerivAt`,
`ConvexOn.slope_le_of_hasDerivAt`, `oneLePart_def`, `Int.ceil`. All exist at the pins (checked in
the pinned sources). None states a filed clause; neither library has a Huber loss, ℝˢ, R_G or flags.

**Additions.** One: A1 to ConvexAnalysisAndDuality §2.3 (C3), with the fallback 0.7(i). The filed
addition's clause (ii) is 0.7 here.

**Merge order.** This roadmap comes after HyperfiniteLengthCategoriesPartII–IV and PartVI,
ExtractionOfGaussianFlags and Part I; Part I is not yet in ORDER.txt and must enter it first. No
supplier cites this part (checked in their designs, triage files and filings; Part I's brief lists it
as a consumer only), so there is no cycle.

## Consumers

By the ids each consumer's filing cites (C1):
- *InterpolationByReferenceFlagsPartIV* (#46374): 1.1(a)(2), (b)(1)–(3), (c)(1), (4), (d), (d)(2),
  (e), (e)(2), (3), (5), (6), (f), (g); 1.2, 1.2(a), (b); 2.3, 2.3(c), (d), (g); 3.4, 3.4(b), (c);
  3.5, 3.5(a), (b)(1), (c), (d).
- *InterpolationByReferenceFlagsPartV* (#46375): 1.2, 1.2(b); 2.3(a), (e); 3.5.
- *InterpolationByReferenceFlagsPartVI* (#46420): 1.1(b), (b)(1), (c), (c)(1), (3); 1.2, 1.2(a);
  2.3(d), (e); 3.4, 3.4(b), (c); 3.5, 3.5(b)(2)–(4), (e), (f)(2), (g), (j).
- *InterpolationByReferenceFlagsPartVII* (#46490): 1.1(a)–(c), (a)(1), (c)(3); 3.4; 3.5(b)(4); 4.6,
  4.6(d)(1), (2).
- *InterpolationByReferenceFlagsPartVIII* (#46622): 1.1(a)(2), (c)(1), (2); 3.4; 3.5, 3.5(b)(2),
  (4), (5), (h), (i), (j); 4.6(e).
- *GaugeChangeByExchange* (#47419): 1.2(b), (c); 2.3(a); 3.5, 3.5(b)(2).
- *CalibrationOfShiftedHeightPartII* (#47029): 3.4, 3.5, for the comparison of its §6; its point
  clamp cl_c is G1's cl read in an arena (R3).
- *ClippedMotionOfFlags* (#47030): 3.5, 3.5(b)(4); *PartII* (#47379): 3.5(b), (b)(3), (4);
  *PartIII* (#47492): 3.5, 3.5(b)(1), (2).
- Through these, the assembly of ZerosOfEllipticLFunctions and RankAndOrderOfVanishing (the filing's
  "why"; named only).
- Not consumers: InterpolationByReferenceFlagsPartII (#46158), which names this part only in its
  description of the family; PointInsertionForFlagsPartIII (#46194), whose clamp is
  HyperfiniteLengthCategoriesPartIV 1.4(d)'s.

## Sources

- **OAI26BSD** — OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*,
  OpenAI Math Release preprint, December 19, 2026 edition (machine-written, not refereed). Authors'
  repository openai/math at commit 25d68c0, `paper.pdf`; licence class author-page (Apache-2.0);
  fetched and certified (`sources.toml`). Locators C5; comparisons only.
- **OAI26lib** — the collection's Lean library in the same repository (lean/OAI, commit 25d68c0),
  author-page; keyed by RC/SQ/Meter/Cut.lean, the other ten Meter files read at the same commit.
  Cited by folder, file and declaration name. No sorry, axiom or native_decide in the eleven files.
- Roadmaps compared or cited on main: ConvexAnalysisAndDuality §2.3, MathematicalStatisticsFoundations
  §9.2, OptimalTransport §10.4, VariationalAnalysisAndMetricRegularity §2.4,
  MathematicalStatisticsNonparametric §6.4, FirstOrderOptimization §§1.1, 3.2, StochasticOrders §4.1,
  CATZeroSpaces §1.3.
- No other text is needed; `needs-references.toml` is not written.

## Risks

- **R1. Suppliers not yet in the order or on main.** Part I has a blocked design and is not in
  ORDER.txt; the HyperfiniteLengthCategories parts are accepted board designs (in ORDER.txt, not on
  main); ExtractionOfGaussianFlags is an open pull request. The design cites their ids (C2) in the
  forms the section check accepts, follows any id a supplier's revision changes, and cannot be gated
  before Part I enters the order.
- **R2. A1 may be declined.** ConvexAnalysisAndDuality may not take A1; the fallback states it here
  as 0.7(i) (C3). Its remark on the Lipschitz minorant follows wherever InternalWeakCurves' A2 lands.
- **R3. A second owner of the point clamp.** G1 makes this part (earlier in the order) the owner of
  the clamp and the Huber penalty for every pair-law cone, hence for points of arenas.
  CalibrationOfShiftedHeightPartII §6 defines the same clamp for arena points and proves other laws
  (tcut, gap, contraction for gap); its triage should cite G1 for the clamp and its two-point laws
  ((e), (f) here) rather than define them again. If the design drops G1, it says so and the filed
  flag statements stand alone.
- **R4. Layer 0 rests on a board design.** G1 uses HyperfiniteLengthCategoriesPartVI 0.17–0.20; if
  that Layer 0 changes, G1 follows it. If a check refuses a Layer 0, use the fallback ids of C1.
- **R5. Notation load.** The filing reuses letters across sections and with its suppliers (C6); fix
  them once.
- **R6. Status.** The filed routes are written out (T1) except where the filing says instance; the
  Lean is machine-written and unrefereed. The design keeps the filed statuses (C4).
- **R7. Sources.** All cited texts were read legally (authors' repository; roadmaps on main and on the
  board; pinned libraries); none is missing.
