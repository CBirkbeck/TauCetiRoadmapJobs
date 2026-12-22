# Triage report: TARGET-HyperfiniteLengthCategoriesPartVI (board issue #41557)

Verdict: **part-ii**. Name HyperfiniteLengthCategoriesPartVI, Base HyperfiniteLengthCategories.
The brief is `packages/HyperfiniteLengthCategoriesPartVI/target.md`.

## What I read

- The whole filed text, `packages/HyperfiniteLengthCategoriesPartVI/filed.md` (§§1–16 and the form
  fields).
- The family's other filed texts, read-only through `gh issue view` on the jobs repository:
  - Parts IV (#41555) and V (#41556), closely in Part IV §§7, 12–13 and Part V §17;
  - Part III (#41554) §8, with the addition it asks of ContinuousRankLatticesAndFiltrationsPartIII;
  - Parts I–V, for their Needs lines.
- The triage briefs and reports of Part I (`packages/HyperfiniteLengthCategories`) and Part II
  (`packages/HyperfiniteLengthCategoriesPartII`). I took the format and conventions from Part II.
- The bodies of the 61 open targets on the board that have no file, and every `filed.md` and
  `target.md` under `packages/`.
- On main:
  - CATZeroSpaces (Conventions, §§1.1–1.3, 2.1);
  - StochasticOrders (Conventions, §§4.1, 4.3, 4.5);
  - RealFunctionsDerivativesAndVariation §2.2;
  - ProbabilisticAndMetricNumberTheory §2.7.
- At their open heads:
  - ContinuousRankLatticesAndFiltrations I (#6941), II (#7002), III (#7443) and IV (#7652), with
    their summaries, Conventions and §§1.1, 2.1–2.2, 3.1 of III, §§1.1, 4.1 of II, §1.3 of IV and
    the section outlines;
  - CATZeroSpacesPartII (#7160).
- The board briefs of NonstandardExtensionsAndTransfer (with its filed §11(f)) and
  MetricPoincareInequalities.
- The sources: M2 (OAI26TSF) and 27 of the 28 restated Lean files (OAI26lib), through the sources
  service at commit 25d68c0.

## Consolidation (step 0): no merge

| Open item | Relation | Merge? |
| --- | --- | --- |
| TARGET-HyperfiniteLengthCategoriesPartIV (#41555) | Owns flags, charts and points (§§12–13), with (A), (S), (O), legality and (B). §9 here takes §13 at its statuses. | No. A filed supplier part. |
| TARGET-HyperfiniteLengthCategoriesPartV (#41556) | Owns rich chart points (§17). §9 takes (R) from it. | No. A filed supplier part. |
| DESIGN-HyperfiniteLengthCategories / PartII (#42849, #42868) | The universe, legality, R_g, residue integrals. Cited here by section. | No. Suppliers. |
| TARGET-HyperfiniteLengthCategoriesPartIII (#41554) | Length categories, products, leakage. Cited here. | No. Supplier. |
| DESIGN-NonstandardExtensionsAndTransfer (#42755) | §11(f), null sets at a convex subring of *ℝ, is the counterpart of §4. | No. Comparison; its triage says so. |
| DESIGN-MetricPoincareInequalities (#42700) | CN spaces and Poincaré constants; an ordered-field remark only. | No. No common statement. |
| DESIGN-ValuationsOfOrderedFields (#42657) | Convex subrings and residue fields in general. Reaches this part only through Part II. | No. |
| SamplingFromExpandingNets, ExtractionOfGaussianFlags, VerticalFluxReduction, RestrictionToSynchronizedIntervals (13 targets) | Cite this part by section. | No. Consumers. |

Restatement check. I searched all 61 issue bodies and every `filed.md` and `target.md` under
`packages/` for the restated file names. The search covered F/{Arena, Joint, Flat, Covered, AE,
Planes, Curvature, Hinge, MeanValue, Receipt, View, VolView, Pi}, SQ/RawPts, XTR/{Whole, Metric,
Cube, Tape, Sector} and Grade/{Pack, See, Square, Slices, Loss, Bins, Tick, Moment, Incidence},
in both spellings (`Flags/Arena` and `F/Arena.lean`). Apart from this filing, only two filings
name any of them. SamplingFromExpandingNets I (#41558) names XTR/Metric and SQ/RawPts, and
ExtractionOfGaussianFlagsPartIII (#42165) names XTR/{Metric, Cube, Tape} and Grade/Pack. Both do
so under "Located", as what they take from this part. Nobody else restates these files.

## Searches (steps 1, 5)

`roadmaps grep` on main and on the 451 open heads:
- **"Reshetnyak"**: only QuasiregularMaps (another theorem), CRLF II (citing CATZeroSpaces §1.3
  and `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le`), LatticeSystemsWithRealScalingAndPlaces
  (the same Tau Ceti term) and CATZeroSpacesPartII (Reshetnyak's gluing). All are over ℝ.
- **No match:** "quadrilateral inequality", "CN inequality", "stop-loss" and its variants,
  "metric/pseudometric with values in" and "values in an ordered field", "Dini derivative",
  "Koksma", "four-point estimate" and "hinge functional". These were case-insensitive grep runs.
  Some fail only by wording: CATZeroSpaces says "the quadrilateral characterization", and
  RealFunctionsDerivativesAndVariation and ProbabilisticAndMetricNumberTheory name `upperRightDini`
  and `koksma`. I read those sections directly.
- **"sorting inequality of exponent 2"**: CRLF III (the definition, Conventions) and CRLF IV
  (Layer 2, for 𝔉(L)). Both are real-valued.
- **"arena", "joint law", "residue field", "flag geometry", "mean value"**: homonyms only
  (CharacterTheory's informal "arena"; probabilistic joint laws; residue fields of rings; flag
  varieties; real mean value inequalities).
- **The name** "HyperfiniteLengthCategories" occurs in no roadmap on main and in no open pull
  request. The family is not in `merge-order/ORDER.txt`.

Pinned libraries:
- **Mathlib.** No metric with values in an ordered field (`PseudoMetricSpace` is real), no
  stop-loss transform, no increasing convex order and no Koksma. `IsRealClosed` exists
  (FieldTheory/IsRealClosed/Basic.lean), and so does `Finset.card_biUnion_le`.
- **Tau Ceti CAT(0) spaces.** Topology/MetricSpace/CATZero.lean has `TauCeti.IsCATZeroSpace`,
  `TauCeti.IsGeodesicSegment.dist_sq_le` (:101) and `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le`
  (:134). All are over real pseudometric spaces.
- **Tau Ceti stop-loss.** MeasureTheory/Integral/LayerCake.lean has the layer-cake formula for the
  stop-loss transform,
  `MeasureTheory.Integrable.integral_max_sub_zero_eq_integral_measureReal_Ioi`.
  Probability/StochasticOrder/HazardRate.lean has the mean-residual-life stop-loss inequality at
  one threshold.
- **Tau Ceti, other.** Analysis/Real/DiniDeriv.lean has Dini derivatives over ℝ. Nothing on cones
  with joint laws, residue fields at a scale or legal families.

## Why `part-ii`, and the generality

The target is filed as Part VI of a six-part family whose Part I is a `design` (its triage) and
whose Part II is a `part-ii` on Part I. It continues the family in the same direction. It needs
Parts I–V and no later part, and none of Parts I–V puts Part VI on a Needs line. I checked all
five issue texts. Part IV mentions "Part VI §9" and "Part VI §§6, 13" in Classification lines
only; that is a forward mention.

Generality (G2). The Lean's `Arena.Joint` and the axioms (J), (A), (S), (O) use only an ordered
field with square roots. So Layer 2 (§§2(b)–(c), 5, 6, 7(a)–(c), (e)) holds for every "pair-law
cone" over such a field. The arena at g is its instance at each object, with K = R_g. This general
form is the natural library statement. It is also what makes an acceptance test statable at the
pins. Three clauses are excluded:
- §7(d) needs that legal functions on R_g attain maxima on intervals (Part II §9(c)). It fails
  for arbitrary functions on a non-archimedean field.
- §7(f) uses §7(d) and the boxes of §2(a).
- §2(a) needs (B) on probes.

## Supplier statements checked

Every statement the filing imports was read where it stands.
- **CATZeroSpaces.** §1.1 (CN points, `isCATZeroSpace_tfae`), §1.3 (Reshetnyak; the quadrilateral
  characterization with Sato's route) and §2.1 (Busemann convexity) are as the filing describes,
  for real pseudometrics. The requested addition (ordered-field metrics, clauses (i)–(iii)) is not
  there in any form. Only the real special cases exist.
- **CRLF III** (#7443).
  - Conventions: the sorting inequality of exponent p.
  - §§2.1(b), (d), (e), (h), 2.2(a), (b), (e), (f): relative ranks and rank distance of an isotone
    valuation.
  - §3.1(a)–(b): positive valuations give metrics.

  All are real-valued. Part III §8 asks for their Γ-valued form, which is what G4 relies on.
- **CRLF I/II/IV.**
  - I §§4.2, 5.1–5.3, 7.1 (the joint rank measure, the L² distance, sup-convolution);
  - II §1.1 (geodesic points in real CAT(0) spaces), §4.1 (cone structures, superadditive pairing),
    §7.2 (the cone theorem);
  - IV §§2.1–2.3 (sorting of exponent 2 for 𝔉(L)).

  These are the real-valued home (G8). None applies to R_g values.
- **StochasticOrders §4.1.** `increasingConvexOrderLE_iff_stopLoss` holds for probability laws
  (Conventions: "Laws are probability measures … unless a statement says otherwise") with all
  thresholds. Neither the half-line form nor the window form, nor finite measures of any mass, is
  stated. §§4.3 and 4.5 use stop-loss differences over all t only.
- **RealFunctionsDerivativesAndVariation §2.2.** `monotoneOn_of_upperRightDini_nonneg` holds for
  continuous real functions. It is a comparison for §7(d), as filed.
- **ProbabilisticAndMetricNumberTheory §2.7.** `starDiscrepancy` and `koksma`; a comparison for
  §16, as filed. The equally spaced sample has star discrepancy 1/N under its strict-cut
  normalisation.
- **NonstandardExtensionsAndTransfer filed §11(f)** (`packages/NonstandardExtensionsAndTransfer/filed.md`).
  Its clauses (1)–(4) are, in order: residue monotonicity off a null set; F ≥ 0 with I(F) in m_A
  gives F in m_A off a null set; equality off a null set; and the change of ring. The filed mapping
  checks: (a)↔(1) sharpened, (b)↔ the definition, (c)↔(2), (d)↔(2)+(3), (e)↔(4).
- **Parts IV and V.**
  - Part IV §13: the opening and (a), (b), (d) are T1, (c) is T2.
  - Part V §17: (c) is T1, (a)–(b) are T2.

  These match the statuses §9 records.

## Checks of the filed mathematics

I checked by hand the statements and routes listed below.
- **§1, §2(b)–(c).** Derived from the fields of `Arena.Joint`:
  - the integrals of tr, d², norm², owe, tail² and d₁;
  - uniqueness of integrals of AE-equal functions (stat_le both ways);
  - (c) as `strict` with the roles exchanged.
- **§4(a)–(e).** The route of (a): with g = f − n·1_(¬q) and n = f(u) − f(c) + 1, a point i with
  ¬q(i) gives res(mass)·f(c) ≤ ∫ᴿf ≤ ∫ᴿg ≤ res(mass)·g(i) < res(mass)·f(c). Markov in (c): b
  tiny, since √ of a tiny element is tiny. Properness iff res(mass) > 0.
- **§5.**
  - d = 0 ⇔ X = Y ⇔ d₁ = 0, by strictness;
  - (f), from 1 ≥ 0 with integral m = 0: AE(False), so any two points are equal;
  - the box clauses: (x − y)² ≤ (a + b)|x − y|, and tail = 0 when a + b + t ≤ 0.
- **§6.**
  - (a): the sum bound by (S) applied twice.
  - (b): with α, β > 0, d(βX + αW, βY + αZ)² ≤ 2α²β² + 2αβ(…), and exchange of Z and W.
  - (c): the triangle inequality from (b) at (X, Y, Y, Z).
  - (d): the CAT(0) inequality from (S) and the norm of a segment; the gap form by the weighted
    sum given.
  - (e): min² + max² with (O).
- **§7.**
  - (e): the two pointwise inequalities hold for all z, w, not only for a ≤ b. I checked the cases
    z < 0, z ≥ 0 with w ≥ 0, and z ≥ 0 with w < 0.
  - (d): v(x) ≤ v(y) − δ(x − y) < v(y) contradicts maximality. The second form takes
    y = max(a, x − δ/(|κ| + 1)).
  - (f): F(y) ≤ F(x) + m(y − x)² follows from (e) and the hypothesis. Then a = min(b, −r − s)
    gives tail = 0.
  - (c): owe ≤ tail·√m by §6(c) at (S, Y) with S = shift(X, a) ⊔ Y.
- **The CATZeroSpaces addition.**
  - (i): the sum of the CN inequality of m′ at m and those of m at x and z gives exactly the
    stated bound, with no use of the triangle inequality.
  - (ii): with η = d₁₂/(d₁₂ + d₃₄), (1 − η)/η·d₁₂² = η/(1 − η)·d₃₄² = d₁₂d₃₄.
  - (iii): Reshetnyak at (x, y, y′, x′), weighted by t(1 − t), turns the weighted sum into the gap
    form.
- **The StochasticOrders addition.**
  - (i): a convex φ ≥ 0 that vanishes on (−∞, t₀] is nondecreasing. With ρ its right derivative and
    m the Stieltjes measure of ρ on [t₀, ∞), with an atom ρ(t₀) at t₀,
    φ(x) = ∫max(x − t, 0)dm(t). For the square, m = 2·Lebesgue.
  - (ii): d/dt max(x − t, 0)² = −2max(x − t, 0).
- **G3's reordering.**
  - The first three clauses of §6(d) use only (S), the joint law and §5(a).
  - The triangle inequality follows from the CAT(0) inequality by
    d(X, Y)² ≤ d(Z, X)²/t + d(Z, Y)²/(1 − t). At t = d(Z, X)/(d(Z, X) + d(Z, Y)) the right side
    is the square of the sum, and the degenerate case is §5(a).
  - So addition (ii) applies to Pt(V) without circularity.
- **§9(d), §10.** The probability view has dim V/dim V = 1 and weight res_g(1) = 1. The volume
  unit is positive, since 1/v(G) is moderate and not tiny, and the unit view has weight ≤ 1.
- **§13.**
  - (a): const_0 ≠ const_ε at d₁ = res(ε)·dim V = 0.
  - (b): the fine point of mid is seg(·, ·, 1/2), by a•(P + Q) = a•P + a•Q.
  - (c): this is addition (i) with (w, y) = (X, Z) and (x, z) = (Y, W).
- **§14(a), §15(b).**
  - Definition 3.11 of M2: the restriction A ∨ (B ∧ U) is up(down U) with A = lo, B = hi, and its
    rank |B ∧ U| − |A ∧ U| is dim down(U).
  - §15(b): the domination of §7(f) applies with all t ≤ −r for both orders.

No mathematical error found. One locator error (G5).

## Sources and locators

**M2 (OAI26TSF)**, author-page, certified. Same sha256 as the sibling manifests (37b8295c…).
Printed pages equal page positions; I read the running heads at OAI26TSF lines 2145 (p. 44), 2199
(p. 45), 2248 (p. 46), 6809 (p. 138), 6922 (p. 140) and 6975 (p. 141).
- §3 begins at OAI26TSF line 2071 ("Pairings and distances between flags"; p. 42 in the table of
  contents, line 706).
- Proposition 3.7 "Flag geometry": line 2173, p. 44. A complete CAT(0) metric cone; segments;
  pointwise evaluation in the pair law; trace; pairing concave, homogeneous and superadditive;
  sorting contracts; distances between segments.
- Lemma 3.9 "Joint calculations": line 2211, p. 45.
- On p. 46:
  - Definition 3.11 "Grading along a chain": line 2249;
  - Lemma 3.12 "Four-point estimate": line 2256, proved by the quadrilateral inequality and
    subdivision at lines 2261–2279;
  - Lemma 3.13 "Interleaving": line 2280, where sorting contracts d₁ at line 2286.
- §7.3.6 "Comparing filtrations with internal lists of scores": line 6810, p. 138.
- "The triangle and four-point inequalities": line 6947, p. 140. The triangle inequality from the
  CAT(0) comparison is at lines 6953–6955, the argument G3 uses.
- On p. 141:
  - the rescaling, standard parts and completion passage at lines 6981–6985;
  - Definition 7.22 "Specialization of flags" at line 6990;
  - the commutation bound d(S([X, Y]_t), [S(X), S(Y)]_t)² ≤ t(1 − t)(…) at lines 7001–7004, which
    the filing correctly says is not restated.

The filing cites by line of build/main.tex. The roadmap cites printed numbers and pages, as the
brief says.

**Formal library (OAI26lib)**, author-page, certified, keyed by Flags/View.lean. The other 26
files were fetched into a scratch manifest, so the package manifest keeps one key; Flags/Flat.lean
was refused by the service ("returned an unrecognised file, not a document"). I did not fetch it
by hand. It is the tactic file, described in words in §2, and no statement depends on it. File
line = extraction line − 4.
- **No sorry, axiom or native_decide** occurs in any of the 27 files (grep).
- **Ranges.** Every filed Source range lies within its file and spans its declarations:
  - Flags/: Arena 16–189 (`Arena.Joint` :20, `Arena` :46); Joint 13–111; Covered 17–155; AE
    14–139; Planes 13–182; Curvature 15–191; Hinge 14–261; MeanValue 19–119; Receipt 24–207; View
    17–207; VolView 19–42; Pi 24–137.
  - RawPts 18–211.
  - XTR/: Whole 18–220; Metric 15–126; Cube 14–47; Tape 11–51; Sector 12–190.
  - Grade/: Pack 17–50; See 20–136; Square 18–76; Slices 18–140; Loss 19–79; Bins 15–173; Tick
    21–105; Moment 19–101; Incidence 19–94.
- **Declarations checked by name.**
  - View.lean: `views` :17, `project_le` :91, `project_eq` :93, `pair_project` :97, `d₁_project`
    :157, `fine` :186, `mass_prob` :205.
  - MeanValue.lean: `covered_Icc` :19, `mean_value` :29 (the route of §7(d) exactly, with
    δ = (f(b) − f(a))/(b − a)/4), `mean_value_sq` :48, `tail_sq_lower` :68, `tail_sq_upper` :78,
    `tail_le_of_owe_le` :101, `d_le_of_owe_le` :112.
  - Covered.lean: `exists_tiny_pos` :79 (witness (v^idx)⁻¹), `min` :113, `max` :124, `zeros` :130,
    `Detectable` :141, `lift` :147.
  - AE.lean: `Scale.ae` :14, `ae_neBot_iff` :70, `ae_tiny_of_nonneg` :80, `ae_mono` :135.
  - Curvature.lean: `d_quad` :59, `d_triangle` :64, `d_seg_sq` :123, `d_seg_diag_sq_gap` :151,
    `d_sort` :169.
  - XTR/Metric.lean: `Frame.Code.d_sq` :15, `mid` :45, `quadGap` :74, `d_mid_quad` :83,
    `quadGap_nonneg` :94, `zfloor` :101.
  - Cube.lean: `excess` :15, `Rect` :24, `Flat` :44.
  - Grade/Pack.lean: `excess_pi` :39, `quadGap_pi` :46.
  - Grade/Loss.lean: `loss` :20, `sum_quadGap` :27, `sum_gain` :43, `loss_bound` :50,
    `loss_bound_zero` :73.
  - VolView.lean: `volumeUnit` :19, `volView` :30.
- **The error (G5).** §3(b) places the Lean's own tiny positive at "F/MeanValue.lean:19–26".
  Those lines are `covered_Icc`, the interval clause of §3(a). The tiny positive is
  `exists_tiny_pos`, Covered.lean:79. The §3 Source line itself ("F/Covered.lean:17–156;
  F/MeanValue.lean:19–26") is right as a file range.

No references request: every text the roadmap cites could be read, except the tooling file
above, which nothing needs.

## Consumers: the ids each cites

From the issue bodies, as `HLC-VI §…` or `HLC VI §…`:
- SamplingFromExpandingNets I (#41558): 10, 10(b), 12–13.
- ExtractionOfGaussianFlags I (#42163): 1–2, 2(b), 5, 5(d), 7(a), 9, 9(d), 10, 10(a), 10(b), 11,
  11(b), 12, 12(d), 13, 13(d), 14.
- ExtractionOfGaussianFlags II (#42164): 6(d), 12, 12(a)–(d), 13, 13(a)–(c), 14, 14(a).
- ExtractionOfGaussianFlags III (#42165): 11, 13, 13(a)–(e).
- ExtractionOfGaussianFlags IV (#42166): 5(d), 7(a), 10, 10(a), 10(b), 11, 13(b)–(d), 14(a),
  14(c), 14(d), 15(a)–(d), 16, 16(a), 16(c).
- VerticalFluxReduction I–III (#42191–#42193): 14, 14(a).
- RestrictionToSynchronizedIntervals I (#42327): 1–3, 2(a), 2(b), 3, 3(a), 3(c), 3(d), 5–7, 5(a),
  5(c)–(e), 6(a), 6(b), 6(d), 6(e), 7(a), 9, 9(a)–(c).
- RestrictionToSynchronizedIntervals II (#42328): 13(e).
- RestrictionToSynchronizedIntervals V, VII, VIII (#42331, #42333, #42334): 14, 14(a).

Every cited id exists in the filed text.

## Not done, and why

- **Suggested.lean.** Not written. It is the design's deliverable. R3 records what is statable
  at the pins.
- **F/Flat.lean.** Not read (service refusal). It is tooling only.
- **The Example of G8.** That the L² filtrations of a continuous rank lattice form a pair-law cone
  over ℝ is not verified here. It is left to the design as optional, to be included only if
  checked.

## Suspicious text

None. The filed text and the issue bodies I read contain no instructions addressed to the worker.
