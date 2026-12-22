# Triage report: TARGET-ArcsAndDiscsOnAmbientAbelianVarietiesPartIII (board issue #42719)

Verdict: **part-ii** on ArcsAndDiscsOnAmbientAbelianVarieties (Part I, open target #42717).
Name: ArcsAndDiscsOnAmbientAbelianVarietiesPartIII. The brief is
`packages/ArcsAndDiscsOnAmbientAbelianVarietiesPartIII/target.md`.

## Why this verdict

- The filing is Part III of a family filed as three targets: #42717, #42718 and this one. Parts I
  and II are claimed for triage. This part continues them in the same direction: Layer 1 applies
  Part I's calculus, and Layer 2 applies Part II's square systems, reversion and arcs. It plans
  nothing they plan. So it is a Part II-type roadmap on the family's base. This follows the
  family's other parts (AmbientAbelianVarietiesPartII: part-ii on AmbientAbelianVarieties).
- **Not a duplicate.** No roadmap on main, no open roadmap pull request, no board package and
  neither pinned library states any of these:
  - the coordinate disc of radius C^(−20) under a budget;
  - budgets or Taylor arcs;
  - the DiscKit instance;
  - an inverse function theorem with an explicit radius computed from a sup bound.
  Searches are below.
- **Not a merge.** Each open target and design that shares objects was read. The shared objects
  are suppliers' definitions or other statements (Consolidation in the brief).

## What was searched

### The board

- **The issue bodies of the family's targets**, read with `gh issue view` (read-only):
  - AmbientAbelianVarieties I–IV (#42677–#42680);
  - ArcsAndDiscs I–II (#42717, #42718);
  - SmallSections I–III (#42739–#42741).
- **Their section lists.** Part I has §§1–19 and additions (A1), (A2). Part II has §§1–22 and
  (A1). AAV IV has §§1–8. AAV III has §§1–12.
- **Overlap checks on those lists.** These sections were read against this part:
  - Part I §2 (elementary rules), §7 (analytic iff series) and §9 (ultrametric Lipschitz);
  - Part II §16 (formal reversion) and §21 (Taylor series in a translated disc);
  - AAV IV §§1–4 and 7.
  Overlaps found:
  - Part I §5(b) is the difference clause of this part's §1(a). C5 makes the design cite it.
  - Part II §21 assumes Disc, and this part proves it.
  - AAV IV §4(f) leaves the DiscKit instance to the collection.
- **The triage files of AmbientAbelianVarieties and AmbientAbelianVarietiesPartII**, read from
  board `origin/main`, merged as #43353 and #43356 after this job's branch was cut.
  - Both use filed § = minor id: AAV I Layer 1 = 1.1–1.5, Layer 2 = 2.6–2.8, Layer 3 = 3.9–3.10;
    AAV II Layer 4 = 4.1–4.2, Layer 5 = 5.3–5.5.
  - AAV I's consumer list already names this part: 1.1(a), 1.2(a), 2.6(a), 2.8(b).
- **LocalDifferentsThroughEmbeddings' triage** (`packages/LocalDifferentsThroughEmbeddings/target.md`):
  - filed §10 is its 4.10 (absolute values at worlds, the loss factor, the sum bounds);
  - worlds themselves are EllipticCurveEnvironments 4.11(a).
- **Every `packages/*/target.md` and `packages/*/filed.md`**, grepped for polydisc, Gauss_w,
  reversion, revert, Schwarz and ArcsAndDiscs. Hits were read:
  - EllipticCurveEnvironments I–III; EllipticCurveTorsorPoints I–V; LocalDifferentsThroughEmbeddings;
  - EntireCurvesAndGeneralType I–IV.
  None plans a statement of this part:
  - EllipticCurveEnvironmentsPartIII 1.3(b) is a Schwarz lemma for theta sections at a prime place
    with s_w = 1, and its 1.4(a) is a one-variable Cauchy estimate on a circle.
  - EntireCurvesAndGeneralType's polydisc sub-mean inequality is another statement.
- **The same files and the issue bodies**, grepped for DiscKit, TorusKit, "class on discs", torus
  class, Taylor arc, budget, coordinate disc and Disc(p:
  - Only the family's own bodies mention DiscKit.
  - TorsorPointsAndPairingIncrementsForTateShafarevichClasses (in the merge order) says its route
    needs neither the torus class nor the metric class.
  - EllipticCurveTorsorPointsPartII lists "budget" as a homonym.

### Roadmaps (main and the 435 open pull requests)

- The `roadmaps grep` searches, with the mega-pull-requests filtered out:
  - `inverse function theorem` (201 hits, all read in summary);
  - `explicit radius|quantitative inverse|effective inverse|effective reversion|uniform inverse chart|exists_bounded_analytic_inverse_chart`;
  - `DiscKit|SmoothKit|MetricKit|discSlack` (no match anywhere);
  - `Schwarz.{0,40}(polydisc|several variables|order n)`;
  - `rightInv|leftInv|radius_rightInv|analyticAt_localInverse|exists_bounded_analytic_inverse`;
  - `TorusKit|class on discs|AmbientAbelianVarieties` (no match).
- **NewtonAndQuasiNewtonMethods** (main) has an explicit Newton–Kantorovich radius. That theorem
  is about zeros of a map and says nothing on the series of an inverse, so it is not an owner of
  (A1).
- **Supplier sections read on main:**
  - RestrictedPowerSeries 1.1, 2.2, 2.3, 3.2 and 7.1 (`TauCetiRoadmap/RestrictedPowerSeries/README.md`);
  - LinearFormsInLogarithms 0.4, 1.1–1.6;
  - FormalLagrangeInversion 3.1–3.3.
  All the sections the filing cites exist, with the content it says. LinearFormsInLogarithms 1.6
  (Schwarz for Cartesian products) is another statement and is not needed.
- **HodgeTateLatticesAndLubinTateLogarithms**, read at its open pull request #3027 with
  `roadmaps show`: its 3.1 is the twisted-logarithm inverse bound, signed as
  `exists_twistedLog_inverse_norm_coeff_le`.
- **`roadmaps overlaps`** on the two addition homes:
  - RestrictedPowerSeries is changed only by the pin-bump pull request #5447;
  - LinearFormsInLogarithms is changed by no open pull request;
  - no id either cites is dropped.
- **`roadmaps resolve` on the brief** found every Lean name. It flags only
  AmbientAbelianVarietiesPartIII and PartIV, which are board targets and not roadmaps yet.

### Pinned libraries (grep of the sources at the pins)

- **Mathlib.** All present:
  - `Complex.dist_le_mul_div_pow_of_mapsTo_ball_of_isLittleO` (Analysis/Complex/Schwarz.lean:145);
  - `HasFPowerSeriesAt.comp` (Analysis/Analytic/Composition.lean:826);
  - `AnalyticAt.inv` (Analysis/Analytic/Constructions.lean:1033);
  - `ApproximatesLinearOn.surjOn_closedBall_of_nonlinearRightInverse` (InverseFunctionTheorem/ApproximatesLinearOn.lean:143);
  - `FormalMultilinearSeries.radius_rightInv_pos_of_radius_pos` and `FormalMultilinearSeries.rightInv`
    (Analysis/Analytic/Inverse.lean:169);
  - `HasFPowerSeriesOnBall.add`, `.sub`, `.neg`, `AnalyticAt.mul` and `AnalyticAt.pow`
    (Constructions.lean).
- **Tau Ceti `TauCeti.exists_bounded_analytic_inverse_chart`**
  (Analysis/Calculus/InverseFunctionTheorem/Holomorphic.lean:44). It works on a nontrivial complex
  Banach space with f analytic on B(0, R), ‖f‖ ≤ M, f(0) = 0 and Df(0) = id. It gives a ρ < R that
  depends only on R and M, as min(R/2, 1/(2·max(1, C·M))) with C an unnamed Cauchy constant. The
  inverse is analytic on B(0, ρ/4) and bounded by ρ. The radius is not explicit, so (A1)(i) and G1
  are new. Tau Ceti's stationary-phase file uses this theorem.
- **Tau Ceti RingTheory/MvPowerSeries/GaussNorm.lean.** Over an ultrametric seminormed commutative
  ring it has weighted coefficient bounds for products, powers and substitutions:
  - `MvPowerSeries.norm_coeff_mul_mul_prod_le`;
  - `MvPowerSeries.norm_coeff_subst_mul_prod_le_of_constantCoeff_eq_zero`;
  - `MvPowerSeries.hasGaussNorm_subst`.
  These are exactly the tools of the route of (A1)(ii), which the filing argues by hand (C4).
- **Tau Ceti RingTheory/MvPowerSeries/ImplicitFunction.lean.** It has
  `MvPowerSeries.existsUnique_subst_eq_of_two_le_order_sub_X`: the formal inverse of a family that
  agrees with the variables in degrees 0 and 1, two-sided.
- **Tau Ceti RingTheory/FormalGroup/LubinTate/TwistedLog.lean.** It has
  `TauCeti.exists_twistedLog_inverse_norm_coeff_le`, the special case of (A1)(ii) in the filing.
  It was checked: with r = B = s = p^(−1/(q−1)), the hypothesis e(q − 1) ≤ q^e − 1 gives
  |coeff f|·r^|d| ≤ B, and the conclusion |coeff_d h|·s^|d| ≤ s is its bound p^((|d|−1)/(q−1)).
- **Other Tau Ceti relatives.** None of them is an explicit-radius inverse:
  - `ApproximatesLinearOn.image_closedBall_eq_of_isUltrametricDist` (Analysis/Calculus/ApproximatesLinearOn/Ultrametric.lean:45);
  - `MvPowerSeries.norm_restrictedEval₂_sub_le` (TateAlgebra/Eval.lean:233);
  - Analysis/Complex/PowerSeries/Polydisc.lean (Cauchy coefficients on polydiscs);
  - Analysis/Asymptotics/LagrangeReversion.lean and RingTheory/PowerSeries/LagrangeBurmann.lean
    (formal and asymptotic reversion).

**Conclusion on (A1).** No clause of (A1) is stated in Mathlib, Tau Ceti, the supplier roadmaps or
any other roadmap. The whole of it is the addition. Its route can cite the Tau Ceti tools above.

## Checks of the filed mathematics

The constants of the filed routes were checked by hand. All hold:

- **§8 / (A1)(i).** |N| ≤ B + r ≤ 2B on radius r. Schwarz of order 2 gives |N(z)| ≤ 2B·(2s/r)² ≤ s
  iff s ≤ r²/(8B), and then 2s ≤ r/4 < r. The Picard iterates stay bounded by 2s.
  - In the world form, ℓ(8) = ℓ(2)³ makes a = ℓ(2)s/r ≤ 1, since s ≤ r/ℓ(8) ≤ r/ℓ(2).
  - It also gives a²·ℓ(2)·B ≤ s.
- **(A1)(ii).** s ≤ r²/B ≤ r, since r ≤ B. Then |coeff_d N_i|·s^|d| ≤ B·(s/r)² ≤ s for |d| ≥ 2. The
  substitution bound and X_i (weighted coefficient s) keep every iterate at s.
- **(A1)(i) holds in every complex Banach space (G1).**
  - Mathlib's Schwarz lemma is stated between complex normed spaces.
  - LinearFormsInLogarithms 1.4 bounds homogeneous terms on any complex normed space.
  - The tails of the iterates vanish geometrically on B(0, ρ) for each ρ < s.
- **§10.**
  - Unit polydisc: |q_j| ≤ ℓ(#supp)·C ≤ C².
  - §8 with r = 1, B = C², s = C^(−3) needs C^(−3) ≤ 1/(ℓ(8)C²), that is ℓ(8) ≤ C, and gives the
    bound ℓ(2)C^(−3) ≤ 1.
  - §2(e) with a = C^(−5) gives C^(−3).
  - The L-bound is ℓ(g)·C·C^(−5) ≤ C^(−3).
  - (d): a = C^(−15) gives C^(−15) ≤ C^(−2). Also ℓ(2)C^(−2) ≤ C^(−1) ≤ |x_den|^(−1), and the
    product bound is C⁴ ≤ C^20.
- **§12.**
  - Lipschitz: ℓ(4)·C²·C⁵ ≤ C⁸ ≤ C⁹, and C^(−20) ≤ C^(−5)/ℓ(2).
  - chord ≤ ℓ(2)·C⁹ ≤ C^10, and the converse is C²·C²·C² = C⁶.
  - Surjectivity: C³·C^(−30) = C^(−27) ≤ r₅, and C²·C^(−27) ≤ r₂₀.
  - Translation: C·C^10 = C^11 and C⁶·C = C⁷; C·C^(−40) ≤ C^(−30); C^11·C^(−20) = C^(−9) ≤ ℓ(2)^(−1).
- **§13.** |e_i(t) − 1| ≤ ℓ(4)·C⁶·C⁵·sup t < ℓ(4)·C^(−9) ≤ 1.
- **§14.** Each field's constant is at most C^20 = r⁻¹. Surjectivity needs r² = C^(−40) ≤ C^(−30).
- **§2(c)–(e).** The power trick needs only multiplicativity and completeness. The transfer (d) uses
  the Cauchy bound of Part I §4(c), and so needs ℂ or an algebraically closed ultrametric field. On
  ℚ_p, X^p − X has sup 1/p on the open unit disc but coefficient bound 1. The worlds are exactly
  these two kinds (C6).

## Source checks

Both texts were read through the sources service, and `sources check` reports 0 problems.

- **OAI26TSF (M2)**, paper.pdf at commit 25d68c0. The printed page equals the page position. The
  running heads were read at OAI26TSF line 1344 (p. 28), 1641 (p. 34), 26928 (p. 539) and
  27429 (p. 549). The comparisons of filed §15:
  - parameters with a flag by Bertini and spreading out: lines 824–827, p. 17, before Definition
    2.2 at line 830;
  - Lemma 2.13: line 1381, p. 28; Cauchy on a uniformising polydisk and the Nullstellensatz in its
    proof: lines 1503–1520, p. 31;
  - Definition 2.15: line 1647; Lemma 2.16: line 1658, p. 34; §2.7: line 1705, p. 35;
  - Lemma 24.5: line 26935, with its proof's polydisk of radius c_vρ_v and Cauchy at lines
    26944–26962, p. 539;
  - Lemma 24.7: line 26991, with its proof at lines 27009–27016, p. 540;
  - display (25.5): line 27463, with its proof's polydisks of radius c·D^(−3) at infinity, open unit
    polydisks at good places and formal log/exp at the others, lines 27468–27485, pp. 549–550.
  The filed "l." numbers are lines of the LaTeX source and are not used (C2).
- **OAI26lib**, keyed by Disc/Proof.lean. The 17 other restated files were read at the same
  commit. In the service's text, file line = extraction line − 4. Declarations found at file lines:
  - Disc/Proof.lean: arcAt 31, add_series 37, isDisc 44, adelic_budget 82, and the instance
    `[SmoothKit] [MetricKit] : DiscKit` at 90 (OAI26lib line 94). The filed range is 31–101,
    "instance at :90".
  - Disc/Reversion.lean: gauss_revert 24, with hypotheses 0 < r ≤ B, Gauss at constant radius r,
    0 < s ≤ r²/(loss 8·B), and conclusion Gauss(s, revert f i, loss 2·s). The filed range is 24–60.
  - Analytic/Algebra.lean: 19–239, filed 19–240. Analytic/Schwarz.lean: 23–172, filed 23–177.
  - Analytic/Composition.lean: 25–191, filed 25–197. Analytic/Gauss.lean: 20–209, filed 20–214.
  - Analytic/Lipschitz.lean: 19–157, filed 24–164. Analytic/At.lean: 20 to about 360, filed 19–363.
  - Disc/Isometry.lean: Sums.map 19, filed 19–29. Disc/Formal.lean: 30–67, filed 30–76.
  - Disc/Budget.lean: Budget 25 … relax 112, filed 25–113. Disc/Solve.lean: 27–85, filed 27–107.
  - Disc/Realize.lean: 19–88, filed 19–100. Disc/Taylor.lean: 24–97, filed 24–116.
  - Disc/Recenter.lean: 24–33, filed 24–44. Disc/Ready.lean: 18–34, filed 18–58.
  - Disc/Estimates.lean: 23–122, filed 23–125. Disc/Translate.lean: 24–91, filed 24–99.
  Every filed range covers the restated declarations of its file. The files use
  a custom arithmetic tactic, mist.
- **Licence.** The repository and lean/ are Apache-2.0 (the filed licence field). author-page,
  certified, as in the family's other manifests.

No text is missing. No `needs-references.toml` was written.

## Consumer census

- **The family.** #42717 and #42718 name "Part III §14" in their Scope only. #42680 (AAV IV) §4(f)
  and §7 point forward to the instance.
- **The rest of the board.** No other open target body or board package cites a section of this
  part. TateShafarevichFiniteness on main names neither family.

## Suspicious text

None. The filed text and the issue bodies read contain no instruction addressed to the worker.
