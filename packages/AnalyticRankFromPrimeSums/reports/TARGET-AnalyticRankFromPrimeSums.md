# Triage report: TARGET-AnalyticRankFromPrimeSums (board issue #45719)

**Verdict: design**, name AnalyticRankFromPrimeSums (Part I of a two-part roadmap; Part II is board target
#46011). No base, no owner.

## Why this verdict

- **No merge.** The only open target or design that plans the same objects is the sequel,
  AnalyticRankFromPrimeSumsPartII (#46011). It states a disjoint list of sections (Part II §§1–8) and cites
  Part I for the shared ones. Two open targets cite this one as a supplier and plan none of its theory:
  - CalibrationOfShiftedHeight (#46787) cites "ARP I" notation, §§2(a), 2(b), 3(a), 3(f);
  - QuadraticDistanceLattices (#45720) cites §2(a), the clip.
- **Not a duplicate.** No roadmap on main, no open roadmap pull request, no board package and no library
  declaration owns any of the following:
  - the tent sums over prime-power indices with the kernel facts and radial scores;
  - the clipped covariance with its heat identity;
  - rails and the Gaussian law of a strip;
  - shift and twin means;
  - the cell tests;
  - sets in ℤ/pℤ free of small weighted averages;
  - the hashing and sparsification of pair sums;
  - the lift to laws.

  The searches are below.
- **Not a Part II.** It extends no existing roadmap in the same direction. Its nearest neighbours are
  ZerosOfEllipticLFunctions (tent sums of Dirichlet series, zeros) and RankAndOrderOfVanishing (the rank
  statements). This roadmap builds new objects on the first and feeds the second only through its own
  Part II. So it is a new roadmap.
- **Name.** The suggested name is free. It appears in no roadmap or pull request (`roadmaps grep --fixed`:
  no match), and the board's only package of that name is this one.

## What was searched and found

**Board.**
- Every open target and design listed in the brief was compared by object. Full issue bodies were read
  with `gh issue view` (read only) for #46011, #46787, #45720, #45867–#45869 (SimultaneousGaussianFrames),
  #45774–#45775 (HorizontalLengthAndPrimeStencils), #47030 (ClippedMotionOfFlags) and #46258
  (GaussianFamiliesOfFlags).
- An issue search for "AnalyticRankFromPrimeSums in:body" among open board issues returned #45719, #45720,
  #46011 and #46787.
- No overlap was found:
  - SimultaneousGaussianFrames clips Gaussian *matrices* for an almost-invariant law;
  - ClippedMotionOfFlags' "rail" is a Cartesian factor strip, a homonym;
  - GaussianFamiliesOfFlags' clip(x, a, b) is a lattice truncation, a homonym;
  - HorizontalLengthAndPrimeStencils sums log p over short intervals with no kernel or Gaussian pair.
- `board-packages-index.txt` lists no package under review.

**Roadmaps** (main and the 549 open pull-request heads), with `roadmaps grep`:
- `RankCircuits/Window|Window/(Kernel|Heat|Rail|Cell|Thin|Echo)`: no match anywhere.
- `clipped covariance|clip_a|clipped Gaussian|saturation at ±`: only the clipped Gaussian *law* in
  MalliavinSteinAndFourthMoment and StandardDistributions (cdf of a clipped variable). No clipped
  covariance of a pair.
- `heat identity`: RandomPerceptrons and AnalyticNumberTheoryPartII, both unrelated.
- `shift mean|twin mean`: no match.
- `Behrend`: SidonSetsAndLinearEquations §4.2 and ShortGRH/OneSidedPrimeSumBoundsAndAdmissibleData §3.5
  (read; cited), and Behrend–Fantechi homonyms.
- `free of (small )?weighted|sparsif`: only spectral sparsification, which is different.
- `Motzkin.Straus`: GraphSpectra §3.5 only.
- `Gaussian pair|bivariate (normal|Gaussian)`: GaussianTailsAndOrthantProbabilities (read §2.0), and
  others unrelated.
- `rail|plane velocity`: only "trailing" words.
- `Frobenius angle`: CurvesOverFiniteFields §1.7, AbelianVarietiesOverFiniteFields,
  EllipticCurveEnvironments 4.14 (angles α_p with flipped primes, a special colouring; Part II's Tests uses
  environments, Part I does not) and ZerosOfEllipticLFunctions (prose).

**Siblings of the family.**
- ZerosOfEllipticLFunctions is read at #7622: Layers 1–6, Scope, consumers.
- RankAndOrderOfVanishing is read at #7620: Layers 4–6.
- Their board packages TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions and
  RankAndOrderOfVanishingForRationalEllipticCurves are their former names; the triage of the first gives
  the filed-section map of board issue #40269.
- From these, the filing's sibling citations translate as follows (also in target.md):
  - "ZerosOfEllipticLFunctions §4/§4(a)" is 3.1 (tents, tent sums T_h[a], tent kernel K_h) and 3.2 (the
    transform);
  - "ZerosOfEllipticLFunctions §7" is filed #40269 §7, which that triage put out of scope; #7622 has no
    counterpart;
  - "RankAndOrderOfVanishing §5" is 4.1 (P(σ));
  - "RankAndOrderOfVanishing §6" is 5.1 (Rad(E)) and 5.3 (the arithmetic joint statement).
  - #7620 does not mention cell tests (grep "cell": no hit).

**Suppliers on main, read where they stand.**
- GaussianTailsAndOrthantProbabilities §2.0: the representation of the bivariate normal at |ρ| < 1.
- OrnsteinUhlenbeckSemigroup §1.1 (composition) and §1.3 (reversibility).
- SidonSetsAndLinearEquations §4.2.
- StandardDistributions §5.3, paragraph *Quadratic forms*: the scalar factor (1 − 2tλ)^(−1/2) through
  `TauCeti.Probability.mgf_mul_sq_gaussianReal`, stated in §4.1. §§4.1 and 5.3 are unchanged at the heads
  of #5447, #6810, #7877 and #9330.
- CurvesOverFiniteFields §1.7 with conventions 9, 10 and 13. In genus 1 at q = p, supersingular means
  p | a, and angle rank zero means θ/π rational. §1.7 is unchanged at the heads of #4629 and #6810.
- GraphSpectra §3.5.
- ShortGRH/OneSidedPrimeSumBoundsAndAdmissibleData §3.5. It is nested and on main, and the open-PR list
  does not carry it; its reviews in the board package are of the old content PR #3533.
- `roadmaps overlaps` for StandardDistributions and CurvesOverFiniteFields: no cited id is dropped.

**Tau Ceti (pinned), every declaration the filing names, found with namespace:**
- `TauCeti.HasLaplace` (default measure on (0, ∞));
- `TauCeti.Probability.mgf_mul_sq_gaussianReal`;
- `TauCeti.Probability.gaussianReal_map_linear_combination`;
- `TauCeti.Probability.map_affine_multivariateGaussian`;
- `AddCircle.denseRange_nsmul_coe_iff`;
- `WeierstrassCurve.frobeniusAngle` with `cos_frobeniusAngle`, `frobeniusAngle_nonneg`,
  `frobeniusAngle_le_pi`;
- `TauCeti.exists_large_modular_behrend_set`, whose statement matches the filing's: n ≠ 0, Lⁿ ≤ W,
  o ≤ W^(n+1), o ≤ #S·n·2ⁿ·W³.

Also found:
- `TauCeti.abs_max_min_le`, `abs_max_min_le_abs` and `max_neg_min_eq_self_of_abs_le`, the clip at a ≥ 0 in
  max–min form, now cited in target.md;
- `TauCeti.Probability.clippedGaussianL2`, a clipped observable in L²(γ), not a covariance; no roadmap
  names it.
- Absent: no clip with the (|a + x| − |a − x|)/2 formula for all a, no Gaussian pair with correlation cos θ
  as a measure, and no `angleRank_eq_zero_iff`, `frobeniusAngles` or `angleRank`.

**Mathlib (pinned), every name the filing gives:**
- `integral_map`, `norm_integral_le_of_norm_le`, `Integrable.mono'`, `norm_integral_le_of_norm_le_const`;
- `IsBigO.add/mul/pow`, `isLittleO_pow_exp_pos_mul_atTop`;
- `iIndepFun_pi`, `indepFun_iff_map_prod_eq_prod_map_map`, `measurePreserving_eval`;
- `gaussianReal`, `charFun_gaussianReal`, `Measure.ext_of_charFunDual`;
- `AddCircle.denseRange_zsmul_coe_iff`, `denseRange_zpow_iff_pow`;
- `Real.isIntegral_two_mul_cos_rat_mul_pi`;
- `Behrend.sphere`, `Behrend.map`, `Behrend.exists_large_sphere`, `Behrend.map_injOn`;
- `Nat.exists_prime_lt_and_le_two_mul`.

All are found. `denseRange_zsmul_iff_nsmul` is the `@[to_additive]` form of `denseRange_zpow_iff_pow`
(Topology/Algebra/Group/SubmonoidClosure.lean). `Chebyshev.theta_le_log4_mul_x` was found for G1.

## Generality decisions (target.md G1–G5) and why

- **G1.** The kernel-fact hypothesis of filed §2(e)–(f) is used only through (KF1), as the filing says.
  The Lean's `transfer` destructures `hf.patch_mass` and nothing else (OAI26lib `Window/Heat/Transfer.lean`,
  extraction lines 128–134). (KF1) holds for every S ⊆ 𝒫 by Chebyshev's bound: mass_S(d) ≤
  (log 4)(e^(3/2) + e)e^(d/2), computed in target.md. The general forms drop the hypothesis, and Part II's
  §7(d) becomes a citation.
- **G2.** The filing itself derives the closed form u·Cv(θ′, a, b), with cos θ′ = cos θ/u, "not in the
  Lean". It is the natural general statement, and u ≥ 1 makes θ′ defined.
- **G3.** The irrationality of Frobenius angles holds in the form "θ/π ∈ ℚ ⇔ p | a" at every prime. It
  follows from CurvesOverFiniteFields §1.7, or elementarily from Niven's integrality, the Lean's route.
- **G4.** The bound 8 on a + b is a parameter of the library declaration, so it costs nothing to keep it
  general.
- **G5.** The tent sum k_S[f] is ZerosOfEllipticLFunctions 3.1's T_ω[a_f], and τ = K_ω(1/2). Tent sums are
  owned there and should be imported, not re-planned. The filing had only "comparison".

## Checks recomputed

These were recomputed to judge the filing's reliability. None failed.

- τ = (∫_(0,ω] e^(x/2))(∫_(0,ω] e^(−x/2)) = 4(e^(ω/2) − 1)(1 − e^(−ω/2)) = 16 sinh²(ω/4) = K_ω(1/2).
- ∫ e^(x²/8) dγ = √2: the integrand times the N(0, 2) density is e^(−x²/8)/√(4π), whose integral is
  √(8π)/√(4π).
- Product tail: with u = z/8 − a²/16 ≥ z/16, 32e^u ≥ 32(1 + u) ≥ 2z. Then 32e^(−a²/16)·2√2 ≈ 90.5·e^(−a²/16)
  ≤ 128e^(−a²/16).
- Gain: 2g − 2 = ∫(x·clip_a(x) − x²) dγ with |·| ≤ 2x², which gives 64e^(−a²/16).
- Characteristic functions:
  - G_θ: s·x + t(cos θ·x + sin θ·z) has variance 2(s² + 2st cos θ + t²);
  - H(θ, t, u): φ_G(a, b/u)·e^(−(bt/u)²) = exp(−(a² + b² + 2(cos θ/u)ab)) when u² = 1 + t².
- Transfer: a′ ≥ 2tX⁴ − tX ≥ X⁷, so a′²/16 ≥ 4X^13 for X ≥ 64, and d/2 − a′²/16 ≤ −3.5X^13 ≤ −X;
  u ≤ 3t, so b ≥ X.
- Hashing (filed §4(b)):
  - E = a⌊x⌋ + b⌊y⌋ − (a + b)⌊z⌋ ∈ (−18, 18), and |off_f(x) − cx| < 28;
  - the three cases c = b, c = a + b and c = 1 cancel exactly;
  - in §4(c), (α, β) ↦ (αu + β, αw + β) is bijective with α ≠ 0 exactly when the images differ.
- Frobenius angles: p = 2, a = ±2 gives π/4, 3π/4; p = 3, a = ±3 gives π/6, 5π/6; 2√5 < 5.
- (KF1) for every S: the e = 2 terms are absent for d < 2 log 2 − 1 ≈ 0.386.

## Sources

- **OAI26BSD.** Fetched through the sources service (author-page, certified). It is cached and its
  extraction checked. Witnesses, as OAI26BSD extraction lines:
  - page markers: p. 13 at line 567, p. 15 at 654, p. 16 at 698, p. 17 at 764, p. 18 at 819, p. 19 at 864,
    p. 20 at 928;
  - Chapter 2 at line 575; §2.1 at 656;
  - Definition 2.3 at 667, (2.1) at 672, Example 2.4 at 677, Definition 2.5 at 686;
  - Definition 2.6 at 709, Definition 2.7 at 724, (2.4) at 753, (2.5) at 763;
  - Theorem 2.8 at 769, Definition 2.9 at 797, Lemma 2.10 at 805, Example 2.11 at 825;
  - Definition 2.12 at 836, (2.6) at 844, Lemma 2.13 at 850;
  - §2.4 at 866, (2.7) at 880, (2.8) at 885, Definition 2.14 at 892, Proposition 2.16 at 918;
  - §2.5 at 954.

  So the filed printed-page locators hold, with pages equal to positions.
- **OAI26lib.** The manifest file is `Window/Kernel.lean`. Seven more Window files were fetched into a
  scratch manifest to check the filed Source lines: Heat/Cov.lean, Heat/Transfer.lean, Rail/Gaussian.lean,
  Echo/Angle.lean, Cell/Tests.lean, Thin/Behrend.lean and Thin/Lift.lean. Every declaration line the filing
  gives agrees with commit 25d68c0 (file line = extraction line − 4). Examples:
  - `KernelFacts` at OAI26lib extraction line 110 (file 106), `RadialScores` 116 (112), `kernel_eq_sum` 133
    (129), `kernel_eq_near` 145 (141);
  - `clipCov_heat` 195 (191);
  - `TraceAngle` 20 (16);
  - `Rail.strip_gaussian` 67 (63);
  - `Thin.behrend` 105 (101);
  - `transfer` 128 (124);
  - `CellTests` 145 (141);
  - `lift_law` 68 (64).
- `sources.toml` has the two entries with authors, title, year, venue and version notes, and `sources
  check` reports 0 problems. The keys are reused from the family (RankAndOrderOfVanishing and
  ZerosOfEllipticLFunctions use OAI26BSD and OAI26lib).
- No text is missing, and no `needs-references.toml` was written. The sources service refused nothing.
- Licence: Apache-2.0 per the filing. The README restates in its own words, with no passage copied.

## Overlaps of the suppliers

`roadmaps overlaps` was run for StandardDistributions, CurvesOverFiniteFields, ZerosOfEllipticLFunctions,
OneSidedPrimeSumBoundsAndAdmissibleData and GaussianTailsAndOrthantProbabilities.

- ZerosOfEllipticLFunctions and OneSidedPrimeSumBoundsAndAdmissibleData: no other open pull request
  changes them.
- The other three are changed by open pull requests:
  - StandardDistributions by #5447, #6810, #7877 and #9330;
  - CurvesOverFiniteFields by #4629 and #6810;
  - GaussianTailsAndOrthantProbabilities by #6810.
- No cited id is dropped. At those heads, StandardDistributions §§4.1/5.3, CurvesOverFiniteFields §1.7 and
  GaussianTailsAndOrthantProbabilities §2.0 keep their ids and statements, as read with `roadmaps show --pr`.

## Not done

- Not every T1 route of the filing was recomputed; the list above is what was.

## Suspicious text

None. The filing and the issue bodies read contain no instructions to the worker.
