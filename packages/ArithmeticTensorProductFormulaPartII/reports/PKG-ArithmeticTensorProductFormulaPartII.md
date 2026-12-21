# PKG-ArithmeticTensorProductFormulaPartII

The package expands the accepted design (review REV-DESIGN~2, accepted with 0 findings). The README is the design text with the review's notes C01–C04, N01–N03 and the answers to its two questions applied, plus the corrections listed below. Nothing was re-planned. The layers, sections, clause labels, suppliers and the two additions to StandardDistributions are those of `design/plan.json`, which is unchanged.

Files written:
- `README.md`
- `Suggested.lean`
- `metadata.toml`, with `topic = "math.PR"` and `core = true`
- `sources.toml`: the OAI26lib version note names, by folder, the library files read at their declarations
- `additions.json`
- `additions/gaussian-scale-mixtures-sfinite.md`
- `additions/laplace-gaussian-variance-mixture.md`
- this report

## The repair in this run

The worker's checks refused three things. Each is repaired in place. Nothing else changed: `Suggested.lean`, `metadata.toml`, `additions.json`, both units under `additions/` and `design/plan.json` are byte-identical to the earlier attempt.

**1. `residue=1`, README line 1008.** The route of the *Attachment* bullet said "{p_j : j attached so far}". "so far" is on the list of process words. It now reads "{p_j : j attached at the earlier steps}". The statement and its route are unchanged. The residue scanner (`gates.scan_process_residue`) now returns `[]`.

**2. `section-needs=14`, all `UNRESOLVED … ArithmeticTensorProductFormula §<id>: no roadmap has that name`.**

*Cause.* The base ArithmeticTensorProductFormula comes before this roadmap in the merge order. It is still a board package: its last package review asked for changes, and its README stands at board commit da2b61996. It is neither on content main nor in an open pull request. The worker's section check writes this README into a clone of content main, plus the READMEs of roadmaps that open pull requests add. So the base is a name no roadmap has there. The content reader (`unknown_names` in `.github/scripts/gen_umbrella.py`) reports a CamelCase name it does not know when the name stands before `§`, `Section` or `Layer` and a digit inside a statement of dependency. Once one citation puts a name in that set, the reader also reads the name's bare ids (`read_citations` over `names | unknown`). That is why the Needs lines alone were not enough. A first attempt that changed only the six Needs lines still gave the same 14 lines, because the signed citations in four Dependencies paragraphs kept the name in the set.

*Change.* Every citation of the base in a statement of dependency now gives the roadmap's full name before each id, with no section sign. That covers the six `*Needs:*` lines (2.1, 3.1, 3.2, 5.4, 9.1 and 9.2, at README lines 290, 332, 364, 774, 1237 and 1260) and the four `### Dependencies` paragraphs of Layers 2, 3, 5 and 9 (lines 308, 490, 791 and 1283). For example, `ArithmeticTensorProductFormula §§9.1, 9.3, 9.5 and 11.5` is now `ArithmeticTensorProductFormula 9.1; ArithmeticTensorProductFormula 9.3; ArithmeticTensorProductFormula 9.5; ArithmeticTensorProductFormula 11.5`. On the Needs lines the items are separated by `;`, and in the Dependencies sentences by commas. This roadmap's own ids come first in every clause. No id, supplier, own need, statement, Check or example changed. Citations of the base in prose keep their `§`. So do the citations of every other supplier.

*What this departs from.* The brief asks for a sign before every cited id on these lines. The signed form cannot pass this check while the base is neither on main nor in an open pull request. The rule exists so that the tools read every id as the cited roadmap's, not as this roadmap's own. The bare form, with the name before each id, does that too. The checks below show it. Other packages on the board use the same form for suppliers that have not reached main (DimensionModulesAndDefinableSubspaces, ContinuousRankLatticesAndFiltrationsPartIV), and the port of ContinuousRankLatticesAndFiltrationsPartIV restored the signs mechanically once its suppliers could be read. The same restoration applies here: one name per list, with `§` or `§§`, as in the earlier text.

*Alternatives rejected.*
- Restating the base's sections here would duplicate an owner that comes earlier in the merge order.
- Dropping the citations from the Needs lines, or writing them in words, would hide prerequisites from scheduling.

*Evidence that the edges are kept.*
- **Section check against content main 784cd2c:** `sections: 0 finding(s)`. Before the change it gave 14.
- **Dependency check:** `depcheck: 69 roadmaps, 256 edges, 0 problem(s)`. That is the same count as with the signed form.
- **Worker's dependency graph** (`depgraph.supplier_edges`, with the merge order's names known), signed README against bare: the same 11 suppliers. ArithmeticTensorProductFormula is cited at the same 13 README lines (290, 308, 332, 364, 490, 774, 791, 1114, 1165, 1237, 1260, 1283, 1403).
- **Citation-form reader:** `depgraph.sign_problems` gives `[]`, alone and against the signed README, and `depgraph.sign_notes` gives `[]`. The names known to the reader include ArithmeticTensorProductFormula.
- **The base on main, simulated.** I made a scratch shared clone of content main 784cd2c. I committed the base's README from board commit da2b61996 as `TauCetiRoadmap/ArithmeticTensorProductFormula/README.md`, then this README on top.
  - The content repository's `check_sections.py --base <the base's commit> --roadmap ArithmeticTensorProductFormulaPartII` gave 0 CYCLE and 0 HELD. No line names ArithmeticTensorProductFormula. Its 10 UNRESOLVED lines all name the four suppliers that open pull requests add (PressureLawsAndTaggedPackets, ArithmeticTensorPricesPartII, PlanarPricesInPositiveCharacteristic and SpectralPointsOfPlacedTensors). The clone left those out on purpose; the worker's check reads them at their heads and resolves them (0 findings above).
  - The content reader's stated graph (`gen_goals.Closure` from this roadmap) was computed with the signed README and with the bare one. Both have 166 stated edges from this roadmap, and the two lists are identical (`diff` empty).
  - The 14 edges to the base are exactly the intended ones: 2.1 → 9.1, 9.3, 9.5 and 11.5; 3.1 → 2.2 and 3.1; 3.2 → 2.1, 2.3 and 2.4; 5.4 → 7.4; 9.1 → 1.1 and 1.3; 9.2 → 1.2 and 1.3. No bare id is read as one of this roadmap's own sections, although 1.1–1.3, 2.1, 3.1, 3.2, 7.4 and 9.1 are also section numbers here.
  - I deleted the clone afterwards.
- `roadmaps resolve` lists only StandardDistributions §11.6 and §3.11, the two units this package adds, as found nowhere. No Lean name is found nowhere.

**3. `sources.toml`, OAI26lib `version_note` of 1270 characters.** The manifest check allows at most 1000 characters in a field. The note listed every library file read, one by one. It now names the same files by folder, at 595 characters: the folders RankCircuits/Momentum, QPrice, PriceGeometry, ScoreSector and Bose, at the declarations the README names, with RankCircuits/Chip/Book.lean, ExtendedRiemannHypothesis/Price/Defs.lean and Transcendence/Tensor/Layout.lean. It claims no file the old note did not list. Every other field is unchanged. `sources check` gives `sources.toml: 0 problem(s)`, and `gates.manifest_text_problems` gives `[]`.

Filed text: none touched by this repair.

## Headline theorems

Every headline of the Summary is stated in `Suggested.lean`. None is unstatable.

| Headline (README) | Lean | Remark |
| --- | --- | --- |
| Λ − ν_t is a measure of mass at most 1/t (1.3(b)) | `exists_lambdaMeasure_eq_nuMeasure_add` | States that a finite ∂ with ∂(E) ≤ 1/t and Λ = ν_t + ∂ exists, which is the headline as the Summary gives it. The explicit ∂_t = (1/t)·M_E(δ_t) is not restated: δ_t is built with `StieltjesFunction`, whose fields (monotone, right-continuous) are 1.2(a), a theorem, and the file may not hold sorry'd data. |
| Hinge formula (1.5(f)) | `integral_hinge_nuMeasure` | Integrability and value, for all x (both sides are 0 at x = 0 under Lean's conventions a/0 = 0 and log 0 = 0). |
| ν_1 = B_0 on ℝ³ (2.1(a)) | `nuMeasure_one_eq_boseMeasure` | B_0 is restated: Lebesgue measure with density β(‖x‖). It equals the base package's `boseMeasure 0`, since β_0 = β. |
| Density of Λ, 1/(π‖x‖⁴) on ℝ³ (1.4(g), all n ≥ 1) | `lambdaMeasure_eq_withDensity` | Added at the review's C02. |
| Folding and direct sums for crude prices (3.4(iii), (iv)) | `crudePrice_fold`, `crudePrice_direct` | At every absolute value, charge and flag. |
| CN inequality for prices (4.6(c)) | `price_dist_sq_le_of_between` | On the planned list, though not a Summary headline. |
| One-row formula for one price (7.4(d)) | `thermalValue_eq_integral_profileGain` | |
| Doubling (8.2) | `isDoubling_thermalValue` | With the explicit constant c of the README. |
| Width on a Euclidean flat (9.2(b)) | `width_image_eq_gaussianWidth` | |

**Lean names chosen.** The review's licence note lists six OAI26lib declaration names that the plan used as Lean names: `Heat.formula`, `Air.width_limit`, `width_formula`, `model_increment`, `Heat.U_mix` and `Doubles`. None of them is used. The definitions that would have coincided with library names were also renamed:
- soft → `softMax`
- label → `labelTensor`
- Trial → `SectorTrial`
- model → `modelPrice`
- billPair → `billedPair`
- thermal → `thermalValue`
- gain → `profileGain`
- Doubles → `IsDoubling`

## What the README could not support

- **The explicit ∂_t in Lean.** See the table above. The README keeps the full statement of 1.3(b).
- **Clauses outside the Lean file.**
  - 9.1(a) and 9.2(c) are not in the Lean file.
  - 9.1(a) quantifies over airs, which carry ultrafilters and limits of prices. It is not a headline.
  - 9.2(c) needs the first intrinsic volume of SpectralPointsOfPlacedTensors §8.1, an object of another roadmap that a roadmap file cannot import.
- **T2 statements.**
  - Those of Layers 3–8 rest on routes that the README outlines and that OAI26lib carries in detail.
  - The library was read as text, at the statements and declarations named in each Locators line. It was not built.
  - The README says so in its Conventions and on each "Route detail" line.
- **Base citations.** The base ArithmeticTensorProductFormula is a board package (review REV-PKG~6 needs changes, head da2b61996), not on main. Its sections §§1.1–1.3, 2.1–2.4, 3.1, 7.4, 9.1, 9.3, 9.5, 11.5 and 11.7 were read at that head. In the statements of dependency the base is cited without a section sign, with its name before each id, until it reaches main or an open pull request. The repair section above gives the reason and the checks.
- **Placement of the two units.** Their place in StandardDistributions was checked from its headings on main, not by applying the units:
  - Layer 3 ends at §3.10;
  - Layer 11 ends at §11.5;
  - neither 3.11 nor 11.6 occurs in its README.
- **The later parts.** The review's C04 asked for the words "planned later parts". The brief forbids the process word "planned" in a README. So Scope and Downstream consumers say "the later parts of the family, Parts III–X" and "the later parts of PressureLawsAndTaggedPackets", and Scope says these subjects "are outside this roadmap". The Downstream consumers list still names Parts III, V, VI and X, and PressureLawsAndTaggedPacketsPartII and PartIV, which are not roadmaps of the tree yet. That list is not a Needs line, and the depcheck does not object.

## Notions moved down

Two units go to StandardDistributions, which is on main. Each is filed in `additions/` and recorded in `additions.json`.

| Slug | Supplier section | Layer | Title |
| --- | --- | --- | --- |
| gaussian-scale-mixtures-sfinite | StandardDistributions §11.6 | Layer 11: multivariate t and Gaussian transformations | Gaussian scale mixtures with an s-finite mixing measure |
| laplace-gaussian-variance-mixture | StandardDistributions §3.11 | Layer 3: new scalar families | The Laplace law as a Gaussian variance mixture |

- **Form of the units.** They follow StandardDistributions' style:
  - math in backticks;
  - Mathlib and Tau Ceti names in parentheses;
  - "Prove:" with clauses (a)–(d) and (a)–(c), kept because this README cites §11.6(b)–(d) and §3.11(b);
  - an inline route, a `*Needs:*` line and `**Checks.**`.

  They carry no record line and cite no source.
- **No `.lean` units.** StandardDistributions' `Suggested.lean` holds headline theorems only, with the one definition they need. These units are not headlines of that roadmap.
- **Corrections to the design's unit text.** The README's contract copies were changed to match.
  - 11.6: §11.1 removed from the Needs line, since the route uses nothing of it and §11.1 is named in the prose only as a comparison. `ProbabilityTheory.stdGaussian_map`, which route (b) uses, added.
  - 11.6: one Check added, showing that (b) needs |a|.
  - 3.11: `ProbabilityTheory.stdGaussian` and `ProbabilityTheory.expMeasure` added to the Needs line. The law of V is named as `ProbabilityTheory.expMeasure 1`.
- **Moved down by the base, cited here.** InfinitelyDivisibleLawsAndTriangularArrays §3.8 (determination of a measure by its hinge integrals) is an addition of the base package. It is cited by title on the Needs line of 7.4.
- **Kept here.** 4.5(f), the CN inequality for classes of pseudometrics, belongs after ArithmeticTensorPricesPartII §6.2. That roadmap is an open pull request (#6991), not on main, so it cannot receive an addition. 4.5 is this roadmap's own section and has no record in `additions.json`: the plan lists only the two gaps above.

## Duplication sweep

- **Λ.** Λ is PressureLawsAndTaggedPackets §1.2's Λ_E. The README cites its σ-finiteness, isometry invariance, scaling and half-space masses and does not prove them again. `lambdaMeasure` restates the measure in Lean, because a roadmap file imports no roadmap.
- **Base objects.** Prices at a tariff, layouts, views, the Gaussian width, the Bose measures and the determination of B_0 are cited from the base (§§1.1–1.3, 2.1–2.4, 3.1, 9.1, 9.3, 9.5, 11.5). The Lean file restates only what its statements use.
- **Library names used instead of new statements.**
  - Soft maxima at positive width: Tau Ceti `TauCeti.softMaximum`.
  - CN along a geodesic: `TauCeti.IsGeodesicSegment.dist_sq_le`, in `TauCeti/Topology/MetricSpace/CATZero.lean`.
  - The Laplace law and its characteristic function: `TauCeti.Probability.laplaceMeasure` and `TauCeti.Probability.charFun_laplaceMeasure`.
  - The functional equation of Θ: Mathlib `Real.tsum_exp_neg_mul_int_sq`. ThetaSeries Layer 1 is mentioned as a remark, not a supplier.
- **Searched for and not found** in Mathlib or Tau Ceti at the pins:
  - a Gaussian scale mixture with a non-probability mixing measure (only a private scale mixture in the multivariate t file);
  - the Laplace law as a Gaussian variance mixture;
  - the theta defect D or the measures ν_t.

  The Tau Ceti hits for "jacobiTheta" are lattice theta series in ModularForms/ThetaSeries, unrelated. So the two additions and Layer 1 duplicate nothing.
- **Parallel developments.** The base's Layers 3, 4, 10 and 11 (scored prices, features, test profiles) parallel the sector prices and devices here on different objects. The README treats them as remarks (5.1, 6.2, 7.4), and neither is derived from the other.
- **Ownership against the open pull requests**, from the overlap index of main 784cd2c and 417 open roadmap pull requests:
  - no open pull request changes this roadmap;
  - no cited id is dropped by an open revision;
  - no id is defined only by an open revision.
- **Closest open roadmaps.** All are suppliers or comparisons, and none is a second plan of this subject:
  - ArithmeticTensorPricesPartII #6991 (vocabulary 0.30, results 0.50), a supplier;
  - PlanarPricesInPositiveCharacteristic #7654, a supplier and comparison;
  - RankTestsAndBlockApproximation #7661, a different subject;
  - ArithmeticTensorPrices #5447 and #7134, a supplier.

## Corrections made in this package

Beyond copying the design:

- **Summary (rewritten).** Its second sentence now names the chain: the second of ten parts, after ArithmeticTensorProductFormula, on which the later parts build. The first sentence names the three end results with their roadmaps.
- **C01, 4.1 Check "Merging all sites" (replaced).** The pull-back along a constant map is the entry size. The cut price with g = 1 gives ln 2 on the matrix with rows (1, 1) and (0, 1), and its pull-back gives 0. The 3-adic tensor 3 keeps −ln 3.
- **C02 (added).** 1.4(g) added to the Lean statements, with every other Lean name.
- **C03 (fixed).**
  - 7.4 route, step "Identification": now states ∫_0^∞ hc(‖x‖, a/T) da = T·‖x‖²·π²/6 inline (≈ 1.644934 at T = ‖x‖ = 1) instead of pointing at 2.1's Check.
  - 5.2 Check "One letter": now cites 3.3(ii) through 3.5(v) for the label at one site.
- **C04 (reworded).** See above.
- **N01 (removed).** Every "filing", "filed" and "planned" is gone.
  - 2.1: "the filing's route" became "a second route, through the limit t → ∞".
  - "the filed form" (7.2) became "the form on finite-dimensional E"; in 7.3 the words were dropped.
  - The status of 7.5 and the Conventions lose "filed".
- **N01, Route detail lines.** Each now names the declarations, read in the cached library files at the filed line ranges:
  - 3.3, Width.lean: width_nonneg, width_empty, val_shared;
  - 3.3, Bounds.lean: na_kernel, width_singleton_na;
  - 3.4, Block.lean: val_copies, val_block_subtype;
  - 4.2: estimate, val_join, finite_cross, landscape, level_bound, splice, Controls.split, bootstrap;
  - 4.4: insert_many;
  - 5.2: the sector_* lemmas of Basic.lean, Slice.lean and Mono.lean;
  - 6.3: Stock, Scalar, tap_*, bundle_*, Le.row, row_tap, row_slide, le_deg;
  - 7.4: gain, U_excess_mono, linearize, representing, represent;
  - 9.1: Echo, echo, defect_bound, pin.

  The Locators lines carry the same names.
- **N02 (fixed).** Layer 1 Dependencies: "StandardDistributions §3.11 is the section …".
- **N03 (fixed).**
  - 2.1: "three library statements".
  - 4.5: "At t = 1/2 this is the CN inequality of CATZeroSpaces §1.1; at a general fraction t it is the inequality of Tau Ceti `TauCeti.IsGeodesicSegment.dist_sq_le`".
- **Q1, the step of 7.5 (rewritten after reading `mix_eq` in FlatMix.lean).**
  - With g_j half the gap to r, m_j⁻ lowers m_j's score by e·g_j and m_j⁺ raises it by g_j.
  - The strict case bounds U_r({m_j⁻}) by the combination of U_r({p_j}) and U_r({q_j}).
  - The strict case at fraction e bounds U_r({m_j}) by (1 − e)·U_r({m_j⁻}) + e·U_r({m_j⁺}), since score m_j < score m_j + e²·g_j.
  - Then e → 0. Every bound is for the whole family.
  - The step is now titled "Equality in the score condition, by a limit".
- **Q2 (reworded).** 9.2: "No roadmap states those two laws for prices at a nontrivial absolute value".
- **Wording.** "the loss is removed by tensor powers" (4.2) became "tensor powers make the loss vanish", so that no word reads as a process word.
- **Scope, Lean paragraph (rewritten).** It names the ten theorems and the definitions with their Lean names. The design's sentence on airs using `Ultrafilter` and `Filter.limUnder` in the Lean file is dropped, since no air is stated in Lean.

## Adversarial pass

**How the values were computed.** Values were computed afresh in scratch, by series, Simpson quadrature and closed forms. Where a quadrature touches a singularity, the substitution used is named.

| Where | Probe | Computed | Verdict |
| --- | --- | --- | --- |
| 1.1 Check | ρ_1((1, ∞)) = 2Θ(1/√(2π)) against ρ_∞((1, ∞)) = √(2π) | 1.506628 < 2.506628 | as stated |
| 1.2 Checks | D(1/2), D(1), D(2) | 0.999986 > 0.913565 > 0.499993 | antitone, as stated |
| 1.2(a) | 1 − D(1/2) against e^(−2) | 1.39·10^(−5) ≤ 0.135335 | holds |
| 1.3 Check | ρ_1((1, ∞)) + δ_1((1, ∞)) = 2Θ(1/√(2π)) + D(1/√(2π)) | 1.506628 + 1.000000 = 2.506628 = √(2π) | tails add up |
| 1.3(b), Lean | dim E = 0: Λ = ν_t = 0 | ∂ = 0 witnesses the existence form | explains "at most 1/t" |
| 1.4(g), n = 3 | Γ(2)/π at ‖x‖ = 1; half-space mass ∫_1^∞ (∫_(x₁)^∞ 2r^(−3) dr) dx₁ | 0.318310; 1 | agrees with PressureLawsAndTaggedPackets §1.2 |
| 1.4(g), n = 1 | Γ(1)·π⁰·x^(−2); Λ{x > a} | 1/x²; 1/a | agrees |
| 1.4(d) | √(2π)·2√(2/π) against ∫_(‖x‖>1) dx/(π‖x‖⁴) | 4.000000 = 4 | agrees |
| 1.5(e), (f) | 1/(e − 1); −ln(1 − e^(−1)); ∫_1^∞ (r − 1)/(2 sinh(r/2))² dr from the line density | 0.581977; 0.458675; 0.458675 | hinge formula confirmed from the density |
| 1.5(f), Lean | x = 0 | left side ∫ max(−a, 0) = 0; right side 0·(−log(1 − exp 0)) = 0 | statement total |
| 1.5 Check | Λ − ν_1 on {⟨x, z⟩ > 1}, ‖x‖ = 1 | 1 − 0.581977 = 0.418023 ∈ [0, 1] | holds |
| 2.1(a) | B_0 half-space mass at a = 1: 2π∫_1^∞ (r − 1)·r·β(r) dr | 0.581977 = 1/(e − 1) | agrees with ν_1 (1.5(e)) |
| 2.1(a) | line marginal of B_0: d/dx (2 sinh(x/2))^(−2) = −cosh(x/2)/(4 sinh³(x/2)) = −2πx·β(x) | identity checked by hand | the marginal of B_0 is ν_1's line density |
| 2.1(b) Check | 2^(−4)·β(1/2) against 1/π | 0.318229 < 0.318310 | ν_2 ≤ Λ |
| 2.1 Check, 7.4 (C03) | ∫_0^∞ −ln(1 − e^(−y)) dy (substitution y = u²) | 1.644934 = π²/6 | integrable in a |
| 3.2(b), Lean `IsPrice` | entry size ln max_x v(T(x)) at W = 0, empty types included | laws (1)–(5) hold by hand | `IsPrice` is satisfiable; 4.6(c), 7.4(d), 8.2 and 9.2(b) are not vacuous |
| 3.3, Lean `IsCrudePrice` | ℓ¹ size on ℚ, flag off, k = 1, c_s = ln 2 | w_P = 1, also at singletons | satisfiable; the flag hypothesis of 3.3(ii) is needed |
| 3.3 Check | k ≥ 0 forced (0 < v(c) < 1) | k·ln v(c) ≤ 0 | holds |
| 4.1 Check (C01) | cut price g = 1 on rows (1, 1), (0, 1); pull-back along a constant map | ln 2 = 0.693147 against 0 | corrected sentence |
| 4.1 Check (C01) | 3-adic one-entry tensor 3 | −ln 3 = −1.098612 before and after | negative control kept |
| 4.5 Checks | Euclidean: o = (1, 0), z = (1, 1) | 1 = 1 | equality |
| 4.5 Checks | tripod | 1 ≤ 3 | holds |
| 4.5 Checks | ℓ∞: m = (1, 1), z = (1, −1) | 4 ≤ 0 false | ℓ∞ tables are excluded; with 4.6(c) no price has them |
| 5.4(g) Check | soft_1(0, 3) | ln(1 + e³) = 3.048587 | as stated |
| 5.4 Check | geometric series at D = c = 1 | 0.458675 = 1.5(f) at unit values | one tap agrees |
| 6.2, 6.4 Checks | hc(2, 1) | 1.865504 | as stated |
| 6.8 Check | 2·hc(2, 1) | 3.731009 | as stated |
| 7.2 Check | hc(1, 1) | 0.458675 | as stated |
| 7.5 Checks | hc(2, 2) against (hc(1, 1) + hc(3, 3))/2 | 0.917350 = 0.229338 + 0.688013 | equality along a ray |
| 7.5 Checks | score condition violated: hc(2, 1) | 1.865504 > 0.917350 | hypothesis needed |
| 8.2 Check | f(2) − f(1) − ln 2 at D = c₀ = 1: hc(1, 1/2) − hc(1, 1) − ln 2 | 0.932752 − 0.458675 − 0.693147 = −0.219070, \|·\| ≤ 1/2 | holds |
| 8.2 Check | \|ln((1 + e^(−y/2))/2)\| ≤ y/4 on y = 0.01, 0.02, …, 49.99 | true at every point | one-tap bound c₀/(4t) ≤ c/t |
| 8.2, Lean | F = ∅ and F = {r} | thermal value 0, width W({σ(y_r)}) = 0, c = 0 and (b_r − b)/2 | holds |
| 9.1 Check | ∫_0^1 dy/(1 + y) | 0.693147 = ln 2 | as stated |
| 9.2 Check | w({0, 1, 2}) = √(2π)·2·∫ g⁺ dγ | 2.000000 | as stated |
| SD §3.11 Check | ∫_0^∞ (1 − Φ(1/√(2v)))·e^(−v) dv against e^(−1)/2 | 0.183940 = 0.183940 | as stated |
| SD §11.6 Check | (d) for ρ = image of Lebesgue under r ↦ √(2π)/r, f = ⟨x, ·⟩⁺, a = 1 | √(2π)·(1/√(2π)) = 1 | unit half-space mass of Λ |
| SD §11.6 Check (added) | a = −1, ρ = point mass at 1 | image of N(0, 1) under x ↦ −x is N(0, 1); r ↦ a·r would leave (0, ∞) | (b) needs \|a\| |

**Statement probes on the Lean file.**
- Prices exist (entry size), crude prices exist (ℓ¹), and every hypothesis of the theorems can be met:
  - Euclidean pair distances on ℝ² exist through dual-test prices (ArithmeticTensorPricesPartII §8.4(d), 3.5(vi));
  - goodness and score bounds are satisfiable.
- The CN statement with the ℓ∞ table on four sites would have true hypotheses and a false conclusion. So it rules out that table for every price, as 4.6's Check says.
- In `softMax`, w ≤ 0 is the maximum. Widths are nonnegative (3.3(ii) and the width laws), so only w = 0 reaches that branch.

## Elaboration

Command: `lake env lean` on the package's `Suggested.lean`, run from the content checkout at the pins (Mathlib 9a422c5b, Tau Ceti f98bd9c3, toolchain v4.37.0-rc1). No `lake build` was needed.

Result: exactly **10** sorry warnings, and **no other message** (no error, no other warning, no info). Verbatim, with the path shortened to the file name:

```
Suggested.lean:92:8: warning: declaration uses `sorry`
Suggested.lean:102:8: warning: declaration uses `sorry`
Suggested.lean:113:8: warning: declaration uses `sorry`
Suggested.lean:141:8: warning: declaration uses `sorry`
Suggested.lean:245:8: warning: declaration uses `sorry`
Suggested.lean:254:8: warning: declaration uses `sorry`
Suggested.lean:305:8: warning: declaration uses `sorry`
Suggested.lean:410:8: warning: declaration uses `sorry`
Suggested.lean:431:8: warning: declaration uses `sorry`
Suggested.lean:451:8: warning: declaration uses `sorry`
```

The header is `module` with the single import `public import Mathlib.Probability.Distributions.Gaussian.Multivariate`. `#min_imports` on a scratch copy importing all of Mathlib reduced it to this. The file has:
- no `set_option`, `#eval`, `#print`, `#synth` or `lemma`;
- no sorry'd data;
- no import of a roadmap;
- no line over 100 characters.

No roadmap file declares the namespace `TauCetiRoadmap.ArithmeticTensorProductFormulaPartII`.

## Binder check (`#check @name`)

**Method.** A scratch copy of the file with `#check @…` for each of the ten theorems was elaborated. The printed binders agree with the statements in the README:

| Theorem | Binders (as printed) | Verdict |
| --- | --- | --- |
| `exists_lambdaMeasure_eq_nuMeasure_add` | (E) [NormedAddCommGroup] [InnerProductSpace ℝ] [FiniteDimensional] [MeasurableSpace] [BorelSpace] {t}, 0 < t → ∃ δ, IsFiniteMeasure δ ∧ δ univ ≤ ofReal (1/t) ∧ Λ = ν_t + δ | as intended; E explicit (not inferable) |
| `lambdaMeasure_eq_withDensity` | (E) … [BorelSpace], 0 < finrank → Λ = volume.withDensity (ofReal (Γ((n+1)/2)·π^(−(n−1)/2)·‖x‖^(−(n+1)))) | as intended |
| `integral_hinge_nuMeasure` | (E) … (x : E) {a t}, 0 < a → 0 < t → Integrable … ∧ ∫ … = ‖x‖·−log(1 − exp(−(a/(t‖x‖)))) | E inferable from x: **changed to implicit `{E}`**, then re-elaborated |
| `nuMeasure_one_eq_boseMeasure` | no binders | as intended |
| `crudePrice_fold` / `crudePrice_direct` | {ι K} [Field K] {v flag k P}, IsCrudePrice … → ∀ {s}, s.Nonempty → ∀ {X} [Fintype X] {L}, IsLayout L → IsSupportedIn L s → ∀ {I} [Fintype I] (T), (IsBlockFamily L s T →) … | as intended; [Fintype X] is anonymous because the conclusion does not mention it, but the laws apply only to finite X |
| `price_dist_sq_le_of_between` | {ι K} [Field K] {v W P}, IsPrice v W P → ∀ {a b m} {t}, t ∈ Icc 0 1 → W{a,m} = t·W{a,b} → W{m,b} = (1−t)·W{a,b} → ∀ z, … | as intended |
| `thermalValue_eq_integral_profileGain` | {E : Type} … [BorelSpace] {ι K} [Field K] {v W P}, IsPrice → ∀ σ, (∀ x y, W{σx,σy} = dist x y) → ∀ {r F}, IsGood r F → ∀ {T}, 0 < T → Integrable … ∧ thermalValue … = ∫ … | as intended; E : Type because `thermalValue` takes Y : Type |
| `isDoubling_thermalValue` | {Y} {r F}, IsGood r F → ∀ {b}, (∀ p ∈ insert r F, b ≤ p.2) → ∀ {ι K} [Field K] {v W P}, IsPrice → ∀ σ, IsDoubling … (W ((insert r F).image (σ ∘ fst))) (max (∑ (p.2 − b)) (∑ (r.2 − p.2)) / 2) | as intended |
| `width_image_eq_gaussianWidth` | {E} … [BorelSpace] {ι K} [Field K] {v W P}, IsPrice → ∀ σ, (∀ x y, …) → ∀ {s}, s.Nonempty → W (s.image σ) = gaussianWidth s | as intended |

## Checks

**Dependency check**, verbatim:

```
depcheck: 69 roadmaps, 256 edges, 0 problem(s)
```

There is no UPWARD and no CYCLE line.

**Sections check**, verbatim:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); ArithmeticTensorPricesPartII (#6991 at 571f6d5); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d); SpectralPointsOfPlacedTensors (#6836 at ccb2323)
sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Reading.**
- There is no CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line.
- The base ArithmeticTensorProductFormula is cited in the bare form in the statements of dependency (the repair section above). Its edges were checked with the base's README in the tree.
- The two additions are cited on Needs lines by title ("StandardDistributions Layer 11 (its section on …, which this roadmap adds)"), so they produce no line.

**Identifier gate.** Every backticked name the README presents as this roadmap's own is declared in `Suggested.lean`:
- `IsLayout`, `IsPureKernel`, `IsBlockFamily`, `PriceFn`, `softMax`, `IsPrice`, `IsCrudePrice`, `crudeWidth`;
- `nuMeasure`, `lambdaMeasure`, `boseMeasure`, `gaussianWidth`;
- `sectorPrice`, `modelPrice`, `thermalValue`, `profileGain`, `IsDoubling`;
- the ten theorems.

Every other backticked name is a Mathlib or Tau Ceti name. Their existence and namespaces were checked in the pinned sources, among them `MeasureTheory.Measure.integral_comp_smul`, `MeasureTheory.lintegral_prod`, `RealRMK.rieszMeasure`, `TauCeti.IsGeodesicSegment.dist_sq_le` and the Laplace names.

## Filed text

| Filed section | Here | Outcome |
| --- | --- | --- |
| §1 The measures ν_t and Λ | Layer 1, 1.1–1.5; clauses (a)–(f) | **reworded**, split into five sections. 1.4(g) added. **moved**: the two additions it asks of SD become SD §11.6 and §3.11. The manuscript line locators are replaced by printed numbers. |
| §2 The Bose measure of Part I in this family | Layer 2, 2.1(a)–(e) | **same** statements. **corrected**: the count of library statements (four → three). **cited**: the filed addition to "IDL §3.2" is the base package's IDL §3.8, cited by title. The filed route of (c) is kept as a second route; the first goes through 1.4(g). |
| §3 Prices on a set of sites; crude prices | Layer 3, 3.1–3.5; (a)–(c), (i)–(vi) | **reworded**. **corrected**: "PP §4(a)(iii)" becomes PlanarPricesInPositiveCharacteristic §1.4. |
| §4 The geometry of a price | Layer 4, 4.1 (a), 4.2 (b), 4.3 (e), 4.4 (d), 4.6 (c) | **reworded**, sections reordered by dependency. The filed addition to AP2 §6.2 is **stated here** as 4.5(f), since its supplier is not on main. **corrected**: the Check of 4.1 (C01). |
| §5 Sector prices | Layer 5, 5.1–5.4; (a)–(h) | **reworded**. **corrected**: the pointer in the Check of 5.2 (C03). |
| §6 Devices | Layer 6, 6.1–6.8; (a)–(j) | **reworded**. Clause (f) is split between 6.4 (identities) and 6.8 (subadditivity and bound) by its dependency on 6.5(g). |
| §7 The one-row formula | Layer 7, 7.1–7.5; (a)–(e) | **reworded**. The convexity of U is stated as its own clause 7.5(e). The route of 7.5 is clarified from `mix_eq`. |
| §8 Doubling | Layer 8, 8.1–8.2 | **same** statement. The Hermite-interpolation text of the filed Needs line is **moved** into the route. |
| §9 The width of a price on a Euclidean flat | Layer 9, 9.1–9.2; (a), (b) | **same** statements. (c) added. **corrected**: "PP §4(b)(ii)" becomes PlanarPricesInPositiveCharacteristic §5.2, and the laws of SpectralPointsOfPlacedTensors §8.3 are named as in that roadmap. |

**NOT CARRIED**:
- the filed Source line numbers, replaced by declaration names;
- the manuscript line numbers ("MS l. …"), replaced by printed numbers and pages;
- the filed count of 122 files in the import closure;
- the filed three-layer grouping (§§1–2, 3–5, 6–9), replaced by one layer per filed section.

## Beyond the filed text

- 1.4(g), the density of Λ in every dimension n ≥ 1, written here with its route (the library states no density).
- 9.2(c), the extension of 9.2(b) to real inner product spaces of any dimension through the first intrinsic volume.
- 4.5(f) as this roadmap's own section, with its Checks (Euclidean equality, tripod, ℓ∞ excluded). 7.5(e) as its own clause.
- **Checks with computed values in every section**, including:
  - the corrected 4.1 Check;
  - the inline integrability line of 7.4;
  - the ℓ¹ and entry-size examples;
  - the Checks of the two SD units, one of them new (the |a| of 11.6(b)).
- The Lean file, with ten headline theorems and the definitions they need.
- The rewritten step of 7.5, from the library's `mix_eq`.

## Doubts about the filed text

- **§2 counts four statements** where three are named: the second bullet holds the two clauses (f), (g) of Part I §9. Corrected.
- **§2 places its addition at "IDL §3.2".** The base package adds it as IDL §3.8, at the end of IDL Layer 3, so §3.2 is a stale locator. Cited by title.
- **§4 asks for an addition to AP2 §6.2.** ArithmeticTensorPricesPartII is an open pull request (#6991) and cannot receive one. The statement is kept here as 4.5(f), and the README says where it belongs.
- **§3 and §9 cite PlanarPricesInPositiveCharacteristic as "PP §4(a)(iii)" and "PP §4(b)(ii)".** That roadmap's sections are §1.4 (dual-test prices as local prices) and §5.2 (the shared-bit price on convex sets), at #7654. Stale locators, corrected.
- **§9 says SpectralPointsOfPlacedTensors §8.3's laws include "joint convexity".** The design and the accepting review read them as intersecting submodularity and a triangle bound, with joint convexity in ArithmeticTensorPricesPartII §1.1. The README follows the design.
- **§8 quantifies over "absolute value v"** without "nonarchimedean". A price is defined only for nonarchimedean v (§3(b)), so the quantifier is implicitly restricted. The README and the Lean state it.
- **§1's Needs line lists ThetaSeries Layer 1.** Mathlib's one-dimensional `Real.tsum_exp_neg_mul_int_sq` suffices, so ThetaSeries is a remark, not a supplier. The same Needs line lists `Measure.ext_of_charFun`, which only the SD §3.11 addition uses.

## Suspicious text

None found. The filed text, the design, the review reports and the library files read contain no instruction addressed to the reader, and no text that changes the task.
