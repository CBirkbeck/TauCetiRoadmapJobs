# TARGET-InterpolationByReferenceFlagsPartIII (#46240): triage report

**Verdict: `part-ii`**, name InterpolationByReferenceFlagsPartIII, base InterpolationByReferenceFlags.
The entry is Part III of a family of eight parts on the board; it cites Part I by its triaged ids
and is cited by nine open targets, none of which restates it. No merge and no duplicate. Binding
points of the brief: the family's id convention (1.1, 1.2, 2.3, 3.4, 3.5, 4.6; C1), the suppliers'
id schemes (C2), the split of the filed addition (clause (i) to ConvexAnalysisAndDuality §2.3 as A1,
clause (ii) stated here as 0.7; C3), and one general target G1 (the Huber penalty and the clamp in a
pair-law cone, 0.8). No source is missing; `needs-references.toml` is not written.

## 1. What was read

- The whole filed text (`packages/InterpolationByReferenceFlagsPartIII/filed.md`): six sections with
  routes, Checks, Classifications, Relations, Needs, Source lines and statuses, and the addition to
  ConvexAnalysisAndDuality §2.3.
- Part I's triage brief and report (`packages/InterpolationByReferenceFlags/target.md`, its report
  and `sources.toml`), for the family convention, the supplier ids and the manifest keys; Part I's
  filed §6 (interleaving) for the clauses this part cites.
- The bodies of the 129 open board targets (read-only, `gh issue list` on the board repository),
  scanned for this part's name, "RFL III", "Part III §", "Huber", "clamp", "recoil", "ladder",
  "uniform grain", "window", "Meter"; the full text of the hits read where they cite this part.
- Supplier designs on the board: HyperfiniteLengthCategoriesPartII, PartIII, PartIV, PartVI
  (`design/README.md`), ExtractionOfGaussianFlags (`README.md`; open pull request #9330 through
  `roadmaps show`), InternalWeakCurves (`target.md`, for its addition A2).
- Roadmaps on main: ConvexAnalysisAndDuality (§2.3, Layer 2 Checks, Conventions),
  MathematicalStatisticsFoundations §9.2, OptimalTransport §10.4, VariationalAnalysisAndMetricRegularity
  §2.4, MathematicalStatisticsNonparametric §6.4, FirstOrderOptimization §§1.1, 3.2,
  StochasticOrders §4.1, CATZeroSpaces §1.3.
- The pinned Tau Ceti and Mathlib files named in the filed Sources, and the eleven library files
  RC/SQ/Meter/{Lattice, Telescope, Dial, Beat, Span, Strip, Cut, Clamp, Junction, Kinetic, Recoil}.lean
  at openai/math commit 25d68c0 and M1 (§§5–6 below).
- The merge order, the board package index and the list of open roadmap pull requests.

## 2. Consolidation (step 0)

Compared by object (structures, statements, library files restated, suppliers):

- **Same family.** Parts IV–VIII (#46374, #46375, #46420, #46490, #46622) cite this part's filed ids
  throughout (Part IV about 50 citations, Part VI about 30) and restate none of it. Part II
  (#46158) names this part only in its description of the family and uses nothing of Part I; this
  part uses nothing of Part II.
- **CalibrationOfShiftedHeightPartII** (#47029) §6 restates RC/Assembly/Grab.lean: the truncated hinge
  tcut_c, the truncated L¹ distance gap_c and the clamp cl_c(X; Y) = shift(X, −c) ⊔ (Y ⊓ shift(X, c))
  for points of an arena, "the formula by which RFL III §5 clamps a flag about another, here for
  points". Its Comparison paragraph cites this part's §§4, 5 and its Needs list "For the comparison:
  RFL III §§4, 5". It is later than this part in the supply direction and its roadmap is about
  integer matrix actions at a slot, heights and transport: a consumer, not an overlap to merge. Its
  point clamp is the clamp of G1 read in an arena; the brief records that its triage should cite G1
  for the clamp and its two-point laws (R3).
- **GaugeChangeByExchange** (#47419) uses clamp_k(Q, R) = R for interleaved flags (filed §5(b)(2)) and
  doubles §2(c) and §3(a) for its layer densities. Consumer.
- **ClippedMotionOfFlags I–III** (#47030, #47379, #47492) use the clamp of §5 and §5(b)(1)–(4).
  Consumers. Part IV (#47705) cites nothing here.
- **PointInsertionForFlagsPartIII** (#46194) uses clamp(X, a, b) of HyperfiniteLengthCategoriesPartIV
  §4(d), between two constants: another object.
- No board package other than this one names a Meter file or the objects of this part: `grep -r` over
  `packages/` (excluding reports) for "Huber (penalty|loss|function|score)", "SQ/Meter",
  "recoil inequality", "ladder penalty", "uniform grain", "huberScore", "infConv" finds only Part I's
  brief (which lists this part as a consumer), InternalWeakCurves (its A2), MinimalCostLifts and
  OptimizationAlongIncreasingPathsPartII (which cite `TauCeti.infConv`-type declarations for other
  statements), ExtractionOfGaussianFlags (its uniform(a, b, n)) and SwitchActivationAndDetectionPartII
  (which notes that it shares words with this family).

So no merge.

## 3. Is it planned already? (step 1)

- **Main and open roadmap pull requests** (`roadmaps grep`): "InterpolationByReferenceFlagsPartIII"
  (and `roadmaps overlaps`: "no roadmap … on main or in an open roadmap pull request");
  `huber (loss|score|function|penalty|estimat)|huberScore|huber_|H_r\(|infimal convolution`
  (case-insensitive; the bare "huber" matches "Schubert" and Huber rings and was refined). Hits:
  ConvexAnalysisAndDuality §2.3 (infConv; its Layer 2 Check "infConv |·| (x²/2) is the Huber
  function", radius one on ℝ), MathematicalStatisticsFoundations §9.2 (the Huber score as derivative of
  the real Huber loss), MathematicalStatisticsAsymptotic (Huber's estimator, a local copy of the
  score), RelativeFarguesFontainePartII (infConv of Newton polygons). None states the Huber penalty of
  two flags or points, the infimal-convolution identity for general r or a normed space, or anything
  of §§1–3, 5–6.
- **Libraries.** Tau Ceti has `TauCeti.huberScore` with `abs_huberScore_le` and
  `sub_huberScore_mul_huberScore_sub_nonneg` (Statistics/Estimation/HuberScore.lean; real, no loss),
  `TauCeti.infConv` (Analysis/Convex/InfimalConvolution.lean), `TauCeti.moreauYosida`
  (Analysis/GradientFlow/MoreauYosida/Basic.lean; its listed results include ‖·‖²/2 only),
  `TauCeti.infConv_mul_norm_eq_of_mem_subdifferential` (Analysis/Convex/Subgradient/Lipschitz.lean),
  `TauCeti.softThreshold` and `TauCeti.sub_softThreshold_eq_max_min`
  (Statistics/Nonparametric/GaussianSequence/SoftThreshold.lean), `TauCeti.abs_max_min_le`. Mathlib
  has no file mentioning a Huber loss (`grep -rli huber` finds only unrelated names). No Huber loss, no
  Moreau envelope of r‖·‖, no ℝˢ, R_G, flags or arenas.

Not a duplicate.

## 4. Suppliers: each cited section checked

| Filed citation | Owner id | Content checked |
| --- | --- | --- |
| HLC II §§1, 2(d), 6(a)–(c), 7(c), (d) | 1.1, 1.2(d), 2.6, 2.7 | relations; moderate/tiny and change of scale; R_G, val, res, √; legal maps of R_G (max, min, products), small types |
| HLC II §8(e) | 3.8(e) | a legal map on a nonempty testable type attains max and min |
| HLC II §§11(c)–(e), 12(a), (b), 13(a), (e) | 4.11, 4.12, 4.13 | residue integrals (slim, moderate mass, approximation, laws); small types and residue sums; telescoping over internal subsets and over [n] |
| HLC III §§9(c), 14(b) | 3.9(c), 3.14(b) | D(U, V) = dim U − dim(U ⊓ V) and its laws |
| HLC IV §§1, 2(a), (c), 3, 4(d) | 1.1–1.4 | grains, lo, hi, ceil_s; grained by, lies on, within [a, b], box, const; lattice; shift and clamp(X, a, b) |
| HLC IV §5(a)–(f) | 2.5 | mesh measure, line(a, b) with res(mass) = max(res b − res a, 0) and ∫ res = …·(res a + res b)/2, pieces, pulse, ∫_(a,b], the levelwise comparison |
| HLC IV §§6(a), 7, 8–9, 10(d) | 2.6(a), 2.7, 3.8–3.9, 3.10(d) | window formula of lifts; tr, over, d₁; frames, codes, joint frame with x + y ordered and ordered codes; pair, over and d₁ in codes |
| HLC VI §§1, 2(b) | 1.1, 1.2(b) | arenas; joint calculus (two elements) |
| HLC VI §§5(a)–(e), 6(a), (b), (e), 7(a), (c), (e) | 2.5–2.7 | tail² + tail² = d(shift(X, a), Y)²; box ⇒ tail = 0; d(shift)² expansion and shift isometry; four-point estimate; sorting; monotonicity/sorting of tail²; \|owe − owe\| ≤ d₁ + d₁, d₁ ≤ d·√m; mean-value bounds |
| HLC VI §10(a)–(c) | 3.10 | volume unit, unit view of weight ≤ 1, fine and unit points commuting with ⊓, ⊔, shift; owe(X, Y, res a) = over(shift(X, a), Y), tail via ⊔; nowe = owe/u etc. |
| HLC VI §13(d) | 4.13(d) | excess(X, Y, r) = tail(X, Y, −r)² + tail(Y, X, −r)² |
| HLC VI Layer 0 (for G1) | 0.17–0.20 | pair-law cones over an ordered field with √; joint calculus; 0.18(d), (e), 0.19(a), (c), (e) |
| EGF I §10(a)–(d) | 3.10 (open PR #9330) | cells, left/right, width, mass, cellAt; sums over cells and Σ mass = res hi − res lo; picks, snap, fine at d; mesh (a, b, d, e), line(a, r, n) with at most n + 1 points, uniform(a, b, n) |
| Part I §§1(a)(1), 1(b)(3) | 1.1 | named only |
| Part I §6(1), (4) | 2.6 | symmetry; inclusions in shifts, converse, d₁ ≤ max(res k, 0)·dim V |
| Part I §9(a) | 3.9(a) | laws of normalised functionals, T2 at Part I; the facts used are T1 in HLC VI 2.5(d), 2.7(c) |
| ConvexAnalysisAndDuality §2.3 | main | infConv, convexity and conjugate; Check at radius one; Conventions (EReal functions on real vector spaces; Normed tier) |
| MathematicalStatisticsFoundations §9.2 | main | Huber score; derivative of the loss x²/2 / k\|x\| − k²/2 |
| OptimalTransport §10.4; VAMR §2.4 | main | Moreau–Yosida resolvents (Check: resolvent of \|·\| is soft thresholding); Moreau envelopes in finite dimension |
| MathematicalStatisticsNonparametric §6.4 | main | softThreshold λ y = sign y·(\|y\| − λ)₊ |
| FirstOrderOptimization §§1.1, 3.2 | main | quadratic upper bound for K-smooth f; proximal map and its soft-threshold case |
| StochasticOrders §4.1 | main | stop-loss form of the increasing convex order |
| CATZeroSpaces §1.3 | main | Reshetnyak's quadruple inequality (`IsCATZeroSpace.dist_sq_add_dist_sq_le`) |
| InternalWeakCurves §7 (A2) | board triage | A2, the Lipschitz envelope of offers, filed after ConvexAnalysisAndDuality §2.3 with fallback to IWC §7; the remark of addition (i) cites its maximality clause |

Merge-order positions: HLC II 528, III 531, IV 532, VI 534, EGF 627; Part I is not in ORDER.txt. No
supplier's design, filing or triage file cites this part except Part I's brief, which lists it as a
consumer; so the supply direction has no cycle. Citation forms: EGF has an open pull request
(#9330, whose §3.10 is the cited section); the HLC parts and Part I are board-only.

## 5. Lean locators

The eleven Meter files were fetched through the sources service at commit 25d68c0 (Recoil.lean after
one HTTP 503 retry), into a scratch manifest; the package manifest keeps the key OAI26lib on
Meter/Cut.lean. Extraction line = file line + 4. None of the files contains `sorry`, an `axiom` or
`native_decide`. Every filed file:line checked lands on the declaration the filing names, for
example: Lattice.lean:19 `def Mark`, :51 `def Together`, :60 `structure Rail` (six fields: grid,
spec, wide, pos, mem, card), :70 `def line`, :92 `def make`, :125 `compare_mark`;
Telescope.lean:26 `atMark`, :52 `telescope`; Dial.lean:30 `slot`, :36 `snap`, :113 `slot_afford`,
:149 `difference`, :158 `area_left`; Beat.lean:19 `grained`, :54 `snap_mono`; Span.lean:15
`structure Span`, :64 `clip`, :71 `clock`, :94 `hinge`; Strip.lean:23, :34 (private route lemmas
`tail`, `owed`), :44 `strip`, :55 `strip_unit`, :62 `moment`; Cut.lean:23 `trace`, :29 `over`, :34
`float`, :41 `float_unit`, :51 `huber`, :56 `tail_add`, :63 `huber_eq`, :72 `Span.huber_strip`;
Clamp.lean:20 `lower`, :21 `upper`, :24 `clamp`, :27 `swing`, :52 `swing_bound`, :59 `clamp_of`,
:62 `nudged_of_box`, :81 `tilt`; Junction.lean:20 `huber_clamp`; Kinetic.lean:20 `step_square`, :26
`step`, :30 `scatter`, :46 `clamp_move`, :52 `huber_move`, :74 `Nudged.nd_step`, :80
`Nudged.ntail_stop`, :86 `nd_square_diff_val`; Recoil.lean:24 `structure Ladder` (four fields h, n,
nn, finite), :36 `level`, :37 `total`, :38 `cap`, :70 `toll`, :100 `cost`, :115 `plus`, :126 `minus`,
:139 `clamping`, :159 `penalty`, :164 `positive`, :167 `upper`, :187 `recoil`. The statements read
there agree with the filing (huber = (nd² − ntail(X, Y, −r)² − ntail(Y, X, −r)²)/2; tail_add with
r²·mass of the unit view; recoil with `T.Nudged R (r/2)`, boxes a, b and res a + res b ≤ cap).
Witnesses: OAI26lib (Meter/Cut.lean) lines 55–56, 60–62, 67–70, 76–78.

## 6. M1

OAI26BSD (certified, author-page). Printed page = page position (running heads read on pp. 431,
432, 434, 436). In my own words: Definition 7.11 (p. 431) names, for r > 0, the Huber function
(d² − (|d| − r)₊²)/2 of a score difference and gives the average of (d − δ)₊ over δ uniform in
[−r, r] as H_r(d)/(2r) + d/2 + r/4 — the filed Relation of 3.4 checks this from
`TauCeti.intervalIntegral.integral_max_sub_zero_pow` at exponent one, and I re-derived it; Theorem 7.12
(p. 432) asks R_i − r_i/2 ≤ F_i ≤ R_i + r_i/2 of its flags; Definition 7.14 (p. 433) takes the
directed distance E(F − G)₊ of the joint law normalised to a probability, equivalently the integral of
normalised leakages of upper cuts; Definition 7.17 (pp. 435–436) is the excess beyond a margin with
the first power; §7.4.3 (p. 440) clamps a response score z at a target u by min(u + r_i, max(u − r_i,
z)) and uses that the Huber term's derivative is the clamped difference, 1-Lipschitz; §7.4.4 (p. 441)
bounds the excess of the clamp by that of the reference through subadditivity of directed leakage on
joins and its dual on meets. The filed comparisons match. The filed "l." numbers are not used.
Witnesses: OAI26BSD lines 21459, 21492–21500, 21505–21510, 21601–21605, 21705–21712, 21918–21927,
22001–22004.

## 7. The filed mathematics

I re-derived every route; all hold.
- 1.1(b)(1): a multiple t ∈ [−A, A] has t + A = kε with k a hypernatural (1.1(a)(1)) and k ≤ 2n;
  2n + 1 points = 2A/ε + 1. (b)(3): if x ≤ t < right(i), t is a point of s in [−A, A] below
  right(i), so t ≤ left(i) < x. (d)(2) from (b)(3) for the multiple right′(i). (e)(6): the integrand
  is [x ≤ w] on (−A, A], integral res w + res A. (f): G-tiny implies g-tiny for g ≤ G and moderate at
  g implies moderate at G, so val(res ε) > ε/2 and the bound (2/ε)(val b − val q + δ) is moderate at
  g. Observation (C9 Check): x ∼_ε y if and only if ⌈x/ε⌉ = ⌈y/ε⌉, and ⌈x⌉_s = ε⌈x/ε⌉ on (−A, A].
- 1.2(c): for a < t ≤ b the integrand is [t ≤ c]·(x − res t) with c = clip(val x); the value
  (γ − α)x − (γ² − α²)/2 matches the three cases; its real counterpart is
  ∫_a^b (x − t)₊ dt = ((x − a)₊² − (x − b)₊²)/2.
- 2.3: owe and tail² as Σ_i max(res x_i − res y_i + c, 0)^(1 or 2)·mass(i) in a joint frame;
  termwise 1.2(c). (c): ∫_(a,b] res t·[t ≤ x_i] = ((res x_i)² − (res a)²)/2 when a ≤ x_i ≤ b. (f):
  over(X, shift(Y, r)) = Σ max(x_i − y_i − r, 0)·mass(i) = owe(X, Y, −res r).
- 3.4: for r ≥ 0, (u² − (u − r)₊² − (−u − r)₊²)/2 is u²/2 on [−r, r] and r|u| − r²/2 outside; (a)
  is HLC VI 2.5(d) then 2.6(a) at the unit points; (c) from 2.3(b) at d = 0 and (a). Check X = Y
  gives huber(X, X, r) = −max(−r, 0)²·m_V.
- 3.5: in a joint law the clamp is k + ψ_ρ(f − k) for ρ ≥ 0. (c) ∫|ψ| ≤ ρ m_V ≤ ρ; (d) from
  H_ρ(u + τ) ≤ H_ρ(u) + τψ_ρ(u) + τ²/2; (e) H_ρ(u) = c²/2 + ρ|u − c|; (g) c(c − u) + ρ|u − c| = 0
  by the three cases; (h) sorting twice gives d² ≤ a² + 2b² ≤ (a + 2b)² (a + √2·b would also do);
  (i) |nowe(X, Y, c) − nowe(T, Y, c)| ≤ nd₁(X, T) ≤ nd(X, T) integrated over a window of length 2ρ,
  plus ρ·|ntr X − ntr T| ≤ ρ·nd(X, T); (j) HLC VI 2.6(b) at (X, Y, T, Z), halved.
- 4.6: (5) by level_(i+1) = level_i + h and telescoping; (6) sums four instances of (5), each
  ≤ tail(X, Y, 0)²; (e) shift(T°, −2h) ≤ shift(R°, −h), (2) and (5), tails at −top vanish by the boxes;
  adding the two clamping bounds and nd² = tail(·, ·, 0)² + tail(·, ·, 0)² gives the inequality. The
  identity K = (X ⊔ shift(T, −2h)) ⊓ shift(T, 2h) is a two-element joint-law fact for h ≥ 0.
- Statuses as filed; the T2 notes on Part I 3.9(a) are right (Part I's brief: 3.9 (a) T2).
No filed statement is false as written; no route needs a hypothesis it lacks. 3.5(b)(3), (5) allow
r < 0, harmless and vacuous on objects of positive dimension (Part I's report, 2.6).

## 8. Generality (step 3) and the addition (step 5)

- **G1 (0.8).** The routes of 3.4(b) and 3.5(c)–(h) are scalar facts integrated in a joint law of two
  elements (or sorting and shift isometry for (h)); they hold in every pair-law cone over an ordered
  field with √ (HyperfiniteLengthCategoriesPartVI 0.17–0.20), hence for points of every arena; the
  filed flag statements are the unit-point instances with m_V ≤ 1 (3.5(a) by lattice laws). The
  library needs the point form: CalibrationOfShiftedHeightPartII §6 restates a clamp of arena points.
  G1 is statable against Mathlib with a local copy of the pair-law cone structures (C8). Not
  generalised: 3.5(i) (threshold integration and three elements), 3.5(b) (interleaving of flags),
  3.5(j) (already HLC VI 0.19(b)), 4.6(b) (residue sums over [n], R_G-specific), 2.3 (frames of
  flags), 1.1–1.2 (already for every grain or window).
- **The addition.** Searched by object (§3): only the radius-one real case (ConvexAnalysisAndDuality
  Layer 2 Check), the value ‖x‖²/2 for ‖x‖ ≤ r on inner product spaces (Tau Ceti
  `infConv_mul_norm_eq_of_mem_subdifferential`), the real loss as antiderivative (MSF §9.2), and
  soft thresholding as resolvent/minimiser (OT §10.4 Check, `sub_softThreshold_eq_max_min`) are
  stated. So clause (i) is recorded whole as A1 to ConvexAnalysisAndDuality §2.3 (Normed tier, which
  its Conventions allow), with a fallback. Clause (ii) is over a linearly ordered field, which those
  Conventions exclude ("a statement that departs from them is a different target"), and is what
  3.4–3.5 use in R_G: it is stated here as 0.7, its real case compared with A1 at E = ℝ.

## 9. Sources and requests

`packages/InterpolationByReferenceFlagsPartIII/sources.toml`: OAI26BSD and OAI26lib (author-page,
openai/math at 25d68c0, keys reused from Part I's manifest), both certified; `sources check` reports
0 problems. Roadmaps and pinned libraries are cited by section and declaration. No text was
unreadable; `needs-references.toml` was not written. Mathlib and Tau Ceti names were checked in the
pinned sources by grep (the brief gives no Lean command, so nothing was elaborated):
`ConvexOn.le_slope_of_hasDerivAt`, `ConvexOn.slope_le_of_hasDerivAt` (Analysis/Convex/Deriv.lean),
`Set.projIcc`, `MeasureTheory.lintegral_comp_eq_lintegral_meas_le_mul`, `oneLePart_def`,
`TauCeti.intervalIntegral.integral_max_sub_zero_pow`, `MeasureTheory.Integrable.max_sub_zero`,
`MeasureTheory.Integrable.integral_max_sub_zero_eq_integral_measureReal_Ioi`,
`TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le` and the Tau Ceti names of §3 all exist.

## 10. Untrusted text

The filing and the other issue bodies contain no instruction addressed to the worker; nothing
suspicious was found.
