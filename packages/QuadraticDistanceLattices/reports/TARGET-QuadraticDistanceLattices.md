# Triage report: TARGET-QuadraticDistanceLattices (board issue #45720)

**Verdict: `design`. Name: QuadraticDistanceLattices.** The target is a new abstract theory. Its
object is a lattice with a squared distance, segments, shifts and a trace, under seventeen laws
that axiomatise L² of a probability space. It builds flats, a probability law on each plane, the
squared-tail determination of laws on ℝ, tilts and pushes, and an approximation theorem for clipped
paths.

- No roadmap, open pull request, board package or library owns this class or any of its headlines.
- No open target or design on the board plans the same theory.
- It continues no roadmap in the same direction. CATZeroSpaces is a supplier, not a base.

I read the whole filed text, `packages/QuadraticDistanceLattices/filed.md` (§§1–11, why, sources
and licence).

## 1. Consolidation with the board

I compared the target with the open targets and designs by mathematical object. The objects were:
lattice-ordered CAT(0) spaces, squared distances with shifts and a trace, flats and parallel lines,
positive functionals on piecewise linear functions and representing measures, stop-loss and
squared-hinge transforms, supermodular functionals, order contractions, and clipped paths with
screens and ticks. I read the full bodies of the issues nearest in vocabulary, read-only with
`gh issue view`: #47030, #47029, #46787, #45719, #46011, #45867, #45868, #45757 and #45758. I read
the board files of HyperfiniteLengthCategoriesPartVI and SlopeLawsAndMaximisers, and the
ExtractionOfGaussianFlags package (additions and README). A board-wide search for the name found
#45720 and #47030 only.

- **ClippedMotionOfFlags (#47030) is a consumer.** Its Scope applies "the approximation theorem for
  clipped paths of QuadraticDistanceLattices (§§9–10)" to classes of flags. Its list of roadmaps
  cited has "QuadraticDistanceLattices §§9–10 (Scope)". It plans no part of §§1–10. The filed
  numbering must therefore stay readable (G1).
- **CalibrationOfShiftedHeight I/II (#46787, #47029).** These treat points of arenas over R_g
  (one-sided bounds, the clipped label, polarization, d² ≤ c·d₁). They have no abstract lattice
  class, so there is no overlap.
- **HyperfiniteLengthCategoriesPartVI** (board design; line 533 of the merge order). It treats
  arenas over R_g that come with joint laws and every operation legal. The filed §11(a) uses the
  standard-part space of such an arena as the model. Here the law of a plane is derived from the
  axioms. So this is a comparison only.
- **SimultaneousGaussianFrames I (#45867).** Metric cones with a pairing, axial spaces and products
  Z × F₀, with no lattice order. No overlap.
- **GeometryOfPositiveForms I/II (#45757, #45758).** The cone of forms, and rigidity of
  shear-invariant pseudodistances. No overlap.
- **SlopeLawsAndMaximisers I** (design #47119). Determination by the stop-loss transform of degree
  one, for finite laws with a first moment. The degree here is two, with an upper-tail moment, so
  this is a comparison (G7).
- **AnalyticRankFromPrimeSums I (#45719, claimed).** It is a supplier: its §2(a) defines the clip
  with all the facts §9 uses. Its body does not cite this target, so there is no cycle.

## 2. Is it planned already?

I ran `roadmaps grep` (READMEs, main and every open head; the mega pull requests were filtered).
These patterns had no match anywhere:

- "lattice(s) with a squared distance";
- "QuadraticDistanceLattices";
- "parallel runs | runs with squared speed";
- "order contraction";
- "isometry on a plane";
- "piecewise linear label".

These patterns found only unrelated uses:

- "squared tail": chi-squared tails, and tails of singular values;
- "Hilbert lattice": a Hilbert modular lattice;
- "Banach lattice": MarcinkiewiczSpaces and others, normed and complete, with no CAT(0) axioms;
- "Kakutani": Markov–Kakutani, and Riesz–Markov–Kakutani in Mathlib;
- "vector lattice": ConvexAnalysisAndDuality and others.

The searches that found related owners:

- "flat strip" found CATZeroSpaces §5.2 (main) and its users. It also found §5.3, which
  ArithmeticTensorProductFormulaPartV adds at #8409 (two isometric flats at bounded distance), and
  CATZeroSpacesPartII (#7160). All are comparisons or suppliers.
- "riesz_extension" and "rieszMeasure" found MultivariateMomentProblemsAndPositivstellensatze §2.1
  (main). It states the representation of a nonnegative functional on an adapted space by a
  measure, by the same Mathlib route as the filed §5(b). E = C_c(ℝ²) ∩ PL is adapted. So §5(b) is
  an application of §2.1, and G5 makes it one, as the "never planned again" rule asks. Others use
  the same Mathlib pair: ArithmeticTensorProductFormula §11.7 (#7719), Part II §7.4 (#7877) and
  Part IX (#8262), and PressureLawsAndTaggedPacketsPartII (#8410). They apply it to other
  functionals, so they are not owners.
- "supermodular" found ContinuousRankLatticesAndFiltrations (#6941), whose convention is "−f is
  `TauCeti.IsSubmodular`". That is the same convention as the filed §8(a). No owner of tilts.
- `roadmaps overlaps CATZeroSpaces` found four open pull requests changing its README: #6810,
  #8408, #8409 and #9380. None drops an id cited here (1.3, 2.1, 5.2, Conventions). The closest
  roadmap by vocabulary is ContinuousRankLatticesAndFiltrationsPartII (#7002), whose cone facts
  are on Euclidean cones, not lattices.
- ContinuousRankLatticesAndFiltrationsPartIII (#7443, merge-order line 7) §1.1, read in full. It
  defines the sorting inequality of exponent p in a lattice with a pseudometric
  (`SatisfiesSortingInequality`). (a) is the unsquared sum bound. (b) is uniform continuity of ⊓
  and ⊔, so the lattice is a `TopologicalLattice`. (c) gives `OrderClosedTopology` for a metric.
  (K7) is exactly this inequality at p = 2 for d = D^(1/2). So I recommend a bridge beside the
  CAT(0) bridge of §1(b0) (final target 2). The squared bound §1(b4) is not given by (a) there and
  stays this roadmap's own.
- The ExtractionOfGaussianFlags package adds StochasticOrders §4.6, now at the head of #9330
  (`eq_of_integral_max_sub_pow_eq`): degree-n stop-loss determination under finite two-sided n-th
  moments. The filed §7(b) asks for degree 2 and only ∫ (x₊)² < ∞. Neither implies the other, so
  §7(b) stays here as filed, with a prose comparison (G7).
  - I considered stating the general degree-n, upper-tail form as a final target here. I chose not
    to: stop-loss determination in general degree belongs to StochasticOrders (§4.1 on main, §4.6
    planned), and a second owner would duplicate it. The route generalises, since the n-th
    difference of (u₊)^n over n!·d^n is a B-spline bounded by 1 that tends to 1[u > 0]. A later
    StochasticOrders job can take it.

## 3. Libraries and supplier sections, checked at the pins

**Tau Ceti.** Every filed locator agrees with the pin.

- TauCeti/Topology/MetricSpace/CATZero.lean: line 70 is `class IsCATZeroSpace`; line 101 is
  `IsGeodesicSegment.dist_sq_le`; line 134 is `IsCATZeroSpace.dist_sq_add_dist_sq_le`.
- CATZero/Geodesic.lean: line 62 is `IsGeodesicSegment.dist_le_of_isCATZeroSpace`; line 81 is
  `IsGeodesicSegment.eqOn_of_isCATZeroSpace`.
- SoftThreshold.lean, lines 64, 71, 88, 105 and 159: `softThreshold` (sign y · max(|y| − λ, 0)),
  `softThreshold_of_le`, `softThreshold_of_abs_le`, `softThreshold_neg`,
  `sub_softThreshold_eq_max_min`.
- Submodular.lean, line 56: `def IsSubmodular`.

I searched Tau Ceti for `flat_strip` and for `IsAdapted` / `nonneg_iff_exists_measure_of_isAdapted`
and found neither. Both are roadmap targets not yet in the library (Risks). Tau Ceti has no
`clip` of this kind; the only hit was an unrelated `clip` in AffineBoundTightening.

**Mathlib.** All present, with these namespaces:

- `riesz_extension` (Analysis/Convex/Cone/Extension.lean:144);
- `RealRMK.rieszMeasure` and `RealRMK.integral_rieszMeasure` (RieszMarkovKakutani/Real.lean:66,
  343);
- `MeasureTheory.lintegral_tendsto_of_tendsto_of_monotone`;
- `MeasureTheory.tendsto_integral_of_dominated_convergence`;
- `MeasureTheory.Measure.ext_of_Iic`;
- `IsCompact.finite_cover_balls`, a root alias of `finite_cover_balls_of_compact`;
- `MeasureTheory.ext_of_generate_finite`, for G4;
- `QuadraticForm`.

**Roadmaps.** I opened each cited section and found it at its heading on main:

- CATZeroSpaces §§1.3, 2.1, 5.2;
- MathematicalStatisticsNonparametric §6.4;
- FirstOrderOptimization §3.2;
- GraphConnectivityAndFlows §4.1;
- StochasticOrders §4.1;
- MultivariateMomentProblemsAndPositivstellensatze §§2.1, 5.2;
- ReLUNetworkExpressivity §§1.2, 2.2;
- MeansMajorizationAndDiscreteInequalities §6.1.

AnalyticRankFromPrimeSums Part I §2(a) is in the issue body of #45719: the clip
(|a + x| − |a − x|)/2 and its facts. Every clip fact used in the filed §9(b) is listed there.

**Additions.** The filing asks no supplier for an addition. Its "added here" facts on soft_t are
lemmas on its own function v − clip_t(v), defined for all real t. They follow from the clip facts of
AnalyticRankFromPrimeSums §2(a). I checked the filed counterexample: at t = −1, v = 1/2,
v − clip_t(v) = 1, while `softThreshold` gives 3/2.

## 4. Generality

- **Flats of every finite dimension (G3).** The filing treats planes only, following the source's
  Lean. The manuscript states the joint law for flats with any finite-dimensional parameter space
  (OAI26BSD Definition 6.43 and Corollary 6.44, p. 395; OAI26BSD line 19695 and line 19699). The
  routes carry over with n coordinates. The plane statements stay as filed (n = 2).
- **Uniqueness of the joint law (G4).** The filing proves uniqueness of each marginal only (§7(d))
  and leaves λ_A a chosen measure. The manuscript claims joint uniqueness (Corollary 6.44). The
  collection proves the measure step for ℝ² in RankCircuits/Por/Determine.lean (`determine`, at the
  filed line 69; OAI26lib line 73 of that file's extraction). A route by PL tents and closed boxes
  is short. It also removes the chosen data from the acceptance test (G10).
- I found no restriction of the "good primes" kind. The class is the source's. The probability
  normalisation (K12) is intrinsic, as the filed Model notes.

## 5. Sources

- **OAI26lib.** Fetched at commit 25d68c0 through the sources service (author-page, Apache-2.0),
  keyed by Torque/Velocity/Kit.lean. The other thirteen restated files, Realize.lean and
  Por/Determine.lean were read at the same commit without the manifest. In each extraction, file
  line N is extraction line N + 4. Spot checks of the filed locators:
  - Kit.lean: `UnitSeg` and `fold` within file lines 15–25 (OAI26lib lines 19–29, `fold` at
    line 26); `class Kit` at file line 28 (line 32),
    with the seventeen fields in the filed order through file line 61 (line 65); `Runs.parallel`
    at 198 (line 202); `Runs.parallel_shift` at 215 (line 219).
  - Flat.lean: `Flat.grid` at 155 (line 159).
  - Branch.lean: `Core.le_of_dense` at 215 (line 219).
  - Labels.lean: `reads_dir` at 132 and `reads_pl` at 154 (lines 136, 158).
  - Law.lean: `exists_functional` at 94 and `law` = `RealRMK.rieszMeasure` of a chosen functional
    at 115 (lines 98, 119); the probability instance at 176 (line 180).
  - Distance.lean: `mean_hinge` at 89 (line 93).
  - Marginal.lean: `TailTest.unique` at 82 and `marginal` at 121 (lines 86, 125).
  - Tilt.lean: `active_of_odd`, `active_of_aff`, `active_of_axes` at 89, 125, 145.
  - Push.lean: `sharp` at 100 and `sup` at 108.
  - Machine.lean: `Screen` at 17.
  - Finish.lean: `Machine.band` at 17 and `Machine.drive` at 109.

  None of the fourteen files contains sorry, admit or axiom.
- **OAI26BSD.** paper.pdf at the same commit; the key is shared with the family. The cited numbers
  are found at these pages, each printed page agreeing with its running head:
  - 6.4.1 at p. 392 (OAI26BSD line 19527);
  - Definitions 6.35–6.37, Lemma 6.38 and Proposition 6.39 at pp. 392–393 (lines 19539–19605);
  - Definition 6.43 and Corollary 6.44 at p. 395;
  - 6.4.2 and Definition 6.51 at p. 399 (line 19872);
  - 6.52 at p. 400, 6.53 at p. 401, Lemma 6.55 at p. 402 (line 20035);
  - Theorem 6.8 at p. 356 (line 17717).
- `packages/QuadraticDistanceLattices/sources.toml` records both, and `sources check` reports
  0 problems. No text is missing, so `needs-references.toml` was not written.

## 6. Merge order and edges

- **Suppliers on Needs:**
  - CATZeroSpaces, MathematicalStatisticsNonparametric and
    MultivariateMomentProblemsAndPositivstellensatze (all main);
  - ContinuousRankLatticesAndFiltrationsPartIII (line 7), recommended;
  - AnalyticRankFromPrimeSums Part I (not in the merge order yet; this roadmap goes after it).
- **Comparisons that may come later in the order** must stay prose:
  - HyperfiniteLengthCategoriesPartVI (line 533);
  - ExtractionOfGaussianFlags (line 626, where StochasticOrders §4.6 is planned);
  - ArithmeticTensorProductFormulaPartV (#8409);
  - CATZeroSpacesPartII (#7160);
  - SlopeLawsAndMaximisers (board).
- The consumer ClippedMotionOfFlags appears only as a downstream consumer.
- `roadmaps resolve` on target.md listed three citations found nowhere: AnalyticRankFromPrimeSums,
  SlopeLawsAndMaximisers and HyperfiniteLengthCategoriesPartVI. They are all expected, because
  these exist only on the board and not in an open roadmap pull request. It found no unresolved
  Lean name; it does not check Mathlib or Tau Ceti names, and I checked those by hand (§3).

## 7. Untrusted text

The filed text and the issue bodies I read contain no instruction addressed to the agent: no
command, no request to change files, no credential. Nothing suspicious to quote.
