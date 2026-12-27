# Triage report: TARGET-AnalyticRankFromPrimeSumsPartII (board issue #46011)

**Verdict: part-ii**, name AnalyticRankFromPrimeSumsPartII, base AnalyticRankFromPrimeSums (Part I), no
owner. The brief is `packages/AnalyticRankFromPrimeSumsPartII/target.md`.

## Why this verdict

- **No merge.** The only open target or design that plans objects of this family is Part I's design job
  DESIGN-AnalyticRankFromPrimeSums (#47314, blocked). Part I's brief assigns filed Part II §§1–8 to this
  part and plans none of them; the two lists are disjoint, so this target is not narrower than that design
  and joins nothing. Every other open target and design in the brief's list was compared by object:
  - ZeroFreeContinuationFromOneSidedFrobeniusPrimeSums (I, II) and FrobeniusPrimeSumBounds… (I–III) pass
    from one-sided Frobenius prime sums to zero-free continuations of Dedekind zeta functions of Galois
    fields: a different mechanism and different objects (no tent kernel, no Euler product of an elliptic
    curve, no cell tests);
  - HorizontalLengthAndPrimeStencils sums log p over short intervals with no kernel or transform;
  - CalibrationOfShiftedHeight (#46787) cites Part I only (prime-power indices, clips, rails, tracks);
    its Part II (#47029) cites neither part; QuadraticDistanceLattices (#47316) cites Part I's clip;
  - the EllipticCurveEnvironments parts own environments and local factors, which this part cites.
- **Not a duplicate.** No roadmap on main, open roadmap pull request, board package or library declaration
  owns the uniform approximation on a torus or compact group, rare resonances of Frobenius angles, the pair
  of primes, the law tests against exponential laws, the passage LargeBounds ⇒ radial scores, (H2), the
  Euler product over a cofinite set as bad_S·exp(ℓ_a), (H3), the kernel facts from P with the cleared
  identity, (H1), Tests or the implication from Tests to the arithmetic joint statement. Searches below.
- **Part II.** It starts where Part I stops (Part I proves no cell test and none of (H1)–(H3)) and builds
  on Part I's objects throughout, in the same direction. Part I is a board design with no merge-order line;
  the family precedent (SimultaneousGaussianFrames II/III, EllipticCurveEnvironments II–IX) gives
  `part-ii` on an undesigned base.
- **Name.** `AnalyticRankFromPrimeSumsPartII` appears in no open pull request (`roadmaps list`, 563
  entries), no roadmap on main, no merge-order line; the board package of that name is this job's.

## What was searched and found

**Board.**
- Issue search (read only) `"AnalyticRankFromPrimeSums" in:body`: #47314, #47316, #46011, #46787;
  `"AnalyticRankFromPrimeSumsPartII" in:body`: #47314, #46011 only. Bodies of #46787, #47029, #47314,
  #47316 saved to scratch and read for citations of either part.
- `board-packages-index.txt`: no package under review. Board `origin/main` package folders of the family:
  AnalyticRankFromPrimeSums (brief and report read), EllipticCurveEnvironments I–VII, RankAndOrderOfVanishing,
  ZerosOfEllipticLFunctions, PressureLawsAndTaggedPackets I–XII, LocallyCompactAbelianGroups.
- EllipticCurveEnvironmentsPartIII design README (board `origin/main`) read for 4.15–4.17; the
  EllipticCurveEnvironmentsPartV brief read for its ids (3.3(d), G3 = 3.3(e)).

**Roadmaps** (main and the open heads), `roadmaps grep -i`, one pattern per call:
- `monothetic`: LocallyCompactAbelianGroups only (§§0.3, 3.3, Scope).
- `Kronecker`: after removing Kronecker products, symbols, Kronecker–Weber and the Kronecker dimension,
  only DiophantineApproximationAndTranscendence §0.4, LocallyCompactAbelianGroups §3.3, SpectralQuantumWalks
  (Kronecker's theorem as used for state transfer), ClassicalArithmeticCompletion §6.16 (Kronecker for
  heights). None has the uniform form (F independent of the element and the target).
- `Window/Echo|Window/Lap|Window/End|Analytic/HW`: only `Analytic/HW/Radial.lean` and `Analytic/HW.lean`
  as locators in RankAndOrderOfVanishing (5.1, 5.2, 5.3), ZerosOfEllipticLFunctions (2.1, 2.2) and
  EllipticCurveEnvironments (4.14 remark). None restates a file of this part.
- `kernel facts`, `radial score`: no relevant hit.
- `cofinite set of primes`: PotentialModularityAndCompatibleSystems (density-one sets), EulerSystems…,
  PressureLawsAndTaggedPacketsPartIV 3.5 (sources of periods D·log p over a cofinite set and a recurrence
  from simultaneous Dirichlet approximation). The last is read: it concerns density of the periods, not
  Frobenius angles or pairs of primes; at most a comparison.
- `supersingular prime`, `Elkies`: unrelated (Bennett–Siksek, Cohn–Elkies, adelic images).
- `asymmetric Laplace`: StandardDistributions §10.14 only. `memoryless`: StandardDistributions §1.5,
  PointProcesses (memorylessness of expMeasure), channel coding homonyms.
- `Euler product of`, `logarithmic derivative … near s = 1`: no statement of an Euler product over a
  cofinite set as an exponential, nor of a one-sided estimate of the logarithmic derivative at 1, outside
  RankAndOrderOfVanishing 5.1 (Rad(E), a definition).
- Main checkout, direct grep: `finite set of characters|finitely many characters` and Bohr-set statements
  (AlmostPeriodicityAndBohrSets Layers 4–5): no uniform approximation statement.

**Suppliers read where they stand.**
- LocallyCompactAbelianGroups (main) §§1.1, 1.2, 3.3. At the heads of #7210 (diff: §0.4, Scope only) and
  #6810 (no change) the three sections are unchanged.
- VonNeumannAlgebras Layer 11, V11.DoubleDualEmbedding: point separation and the neighbourhood base at 1
  given by finitely many characters on a compact set of the dual (for compact K the dual is discrete, so a
  finite set) — the first step of the addition's route.
- DiophantineApproximationAndTranscendence §0.4 (Kronecker in coordinates, with Tau Ceti's declarations).
- StandardDistributions §§1.5, 10.14; both headings present at the heads of #5447, #6810, #7877, #9330.
- RankAndOrderOfVanishing at #7620: Conventions (Euler product of E), 2.1, 4.1 ((a)–(d); (c) "P(1/2)
  holds" through GeneralizedRiemannHypothesisFromWindowBounds §5.2, read on main), 5.1, 5.2, 5.3. It does
  not state the reduction of Rad(E) to one continuation per r (no `separate`/per-r statement), and it does
  not mention cell tests.
- ZerosOfEllipticLFunctions at #7622: 1.1–1.3, 3.1–3.4, 4.1–4.3. 3.3 covers tent sums of polynomial growth
  with σ₁ = 0, which is what 3.6(a)–(c) here need (C3 of the brief).
- PressureLawsAndTaggedPackets at #7656: 3.4, 3.6 (closed form, no real zero of ξ_ℚ), 3.8.
- EllipticCurveEnvironments at #9292: 4.13, 4.14(a)–(e) and the remark on `arithmetic_of_window`.
- EllipticCurveEnvironmentsPartIII design: 4.15(b)–(c) (lp_E(p) is RankAndOrderOfVanishing's P_p(E, T), so
  the Euler product of (H3) is the one of Rad(E)), 4.16(a)–(c), 4.17(c).
- Merge order: RankAndOrderOfVanishing 61, PressureLawsAndTaggedPackets 62, EllipticCurveEnvironments 93,
  ZerosOfEllipticLFunctions 619, EllipticCurveEnvironmentsPartIII 639; AnalyticRankFromPrimeSums and
  EllipticCurveEnvironmentsPartV have no line.

**Tau Ceti (pinned), every declaration the filing names, found:** `TauCeti.kronecker_approximation`,
`TauCeti.kronecker_approximation_nat` (statements read: 1, α ℚ-independent, infinitely many solutions);
`TauCeti.HasLaplace` (a `def`, default measure on (0, ∞)); `TauCeti.differentiableOn_of_hasLaplace_re_gt`;
`TauCeti.Contour.isExactOn_of_starConvex`; `TauCeti.riemannZeta_lt_zero` (0 < σ < 1);
`TauCeti.Probability.mgf_id_expMeasure`, `map_sub_cond_expMeasure`, `asymmetricLaplaceMeasure_eq_map`.
Also found in Analysis/Contour/Primitive.lean: `exists_differentiableOn_eqOn_exp_comp_of_isExactOn` (a
holomorphic logarithm from a primitive), now named in the brief for 3.6(c). Searched and absent: a uniform
Kronecker statement, a fold formula for |X − X′| under two exponential laws, an Euler product over a set of
primes as an exponential, any `UnitAddTorus` approximation lemma (the hits are low-dimensional topology).

**Mathlib (pinned), every name the filing gives, found** (namespaces checked): `UnitAddTorus`,
`UnitAddTorus.mFourier`, `UnitAddTorus.span_mFourier_closure_eq_top`, `mapClusterPt_self_zpow_atTop_pow`,
`Nat.Primes.not_summable_one_div`, `exists_hasDerivAt_eq_zero`, `ProbabilityTheory.expMeasure`,
`LSeries_hasDerivAt`, `Complex.hasSum_taylorSeries_neg_log`, `DifferentiableOn.isExactOn_ball`,
`AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq`, `DirichletCharacter.LFunctionTrivChar₁` (an
`abbrev`), `DirichletCharacter.LFunction_modOne_eq`, `DirichletCharacter.differentiable_LFunctionTrivChar₁`,
`riemannZeta_ne_zero_of_one_le_re`, `ArithmeticFunction.LSeries_vonMangoldt_eq_deriv_riemannZeta_div`,
`tsum_eq_tsum_primes_of_support_subset_prime_powers` (the `to_additive` name of
`tprod_eq_tprod_primes_of_mulSupport_subset_prime_powers`, NumberTheory/EulerProduct/Basic.lean),
`Chebyshev.theta`.

## The supplier addition (LocallyCompactAbelianGroups §3.3)

Searched as above (roadmaps, board, Tau Ceti, Mathlib): not stated anywhere, in neither clause. Recorded
whole as an addition in the brief: (i) the torus statement (filed §1(a), the Lean's `approx_gen`) and (ii)
the compact-group statement reduced to it. I rechecked both routes: in (i) step (2) the bound
r(k + 1) − r(k) < η/3 comes from r(k + 1) ≤ sup r < r(k) + η/3, and step (3) needs t nonempty, which k = 0
gives; in (ii) dist < ε = δ/(2π) gives |χ_j(a^k b⁻¹) − 1| < δ strictly, so a^k b⁻¹ lies in the Bohr
neighbourhood inside U, and an open U·b around a^k meets a^n for infinitely many natural n by the
cluster-point lemma.

## General forms (brief G1–G4, H4) and why

- **G1** (1.1(d), 1.2(e)): the Lean's `exists_pair` (`Window/Echo/Pair.lean`, extraction line 91, file
  line 87) takes `Sᶜ.Finite`, but its proof needs only that S is not small: the exceptional set is a finite
  union of small sets (`no_resonance`, `abundant`, extraction lines 165, 135), and S ∖ V is unbounded when
  S has divergent reciprocal sum.
- **G2** (3.6(e)): `continued_pitch` (`Analytic/HW/Continue.lean`, extraction lines 73–82) uses the radial
  scores only through `hky.poly_K` (extraction line 81); the estimate is read only in `continued_scores`.
- **G3** (3.6(f)): `radial_iff_separate`, `Continued.eq`, `Estimate.transfer` (`Analytic/HW/Radial.lean`,
  extraction lines 103, 51, 60); RankAndOrderOfVanishing has no counterpart, and H4's route needs it.
- **G4** (4.7(g)): RankAndOrderOfVanishing 4.1(c) at #7620 states P(1/2) outright; flagged in the Risks.
- **H4** (5.8(c)): `arithmetic_of_window` (`Analytic/HW.lean`, extraction lines 37–53) concludes the
  collection's `Arithmetic` from P, the existence statement and Tests; RankAndOrderOfVanishing cites the file
  only as a locator of 5.3. Numbered so that the roadmap's end has an id.

## Checks recomputed

None failed.

- 1.1(b): with y = log p/2, (|a_p| + 1)/3 ≤ (2e^y + 1)/3 ≤ e^y; |b||m_p| ≤ y + |A|π;
  1/p = e^(−3y/2)·e^(−y/2) ≤ ((|a_p| + 1)/3)^(−3/2)·e^((|A|π − |b||m_p|)/2), summable over ℤ × ℤ; the
  corollary's A = −l/(2πβ), b = 1/(2β) from β log p + lθ_p/π = n.
- 1.1(c): χ_k(x) = 1 ⇔ β log q + k₃θ_q/π ∈ ℤ with β = (k₁ + k₂θ_p/π)/log p; |m′θ_p/π − 1/2 − i| < 2δ;
  |cos(2m′θ_p) + 1| = |1 − cos(2π·err)| < 4πδ; m ≠ 0 as 2 > 4πδ; n ≠ 0 as 2m log p ≥ 2 log 2 > 1.
- 2.3(a): P(X > X′) = s/(s + t) for rates 1/s, 1/t, and memorylessness gives the fold; ∫e^(ax)dExp_t =
  1/(1 − at).
- 2.3(c): ∫H dExp_t = X^n C/(1 + t) + ε + 2ε ≤ 4ε once X ≥ max(1, C/ε).
- 2.3(f): the combination gives (I − I′)(t − s)/(s + t) ≤ 24ε; (s + t)/(t − s) ≤ 5/3 for t ≥ 4s; then
  X^(−12)L K(X^(−12)) ≤ −ω²c′ + 58ε = −ω²c.
- 3.5(b): the hi-series converge for Re(s + 1/2) > 2/5 (k ≥ 3 gives exponent ≥ 6/5).
- 3.5(c): 1 − 2√p cos θ·p^(−1−s) + p·p^(−2−2s) = 1 − 2cos θ·u + u² with u = p^(−(s+1/2)).
- 3.6(d): (c − x Re Y(x))·tm(x) → cω² < dω² ≤ −x L K(x) eventually.
- 4.7: Θ_𝒫 = W(x) + W(x/2); the constants 2A + 1 + B₀ (b), 1 + A(1 + x)³ and C = A + 2 (c); the
  partial-summation identity; k_S[1] as the integral of cmass differences (the u-interval has length
  T(x − s(q))) with ∫ = τe^(x/2); 16Aω(1 + x)³ (e); den·A_1 = num from (Ξ3) times ξ(z)(z − 1); the cleared
  identity with L(e^(±x/2)) = 1/(s ∓ 1/2); den(0) = −ξ(1/2)/2.
- (Ξ) for the Mathlib pair: ξ(z) = (z − 1)ζ(z), ρ = 1; ξ′/ξ = 1/(z − 1) + ζ′/ζ and −ζ′/ζ is the
  von Mangoldt series; ξ(1/2) = −ζ(1/2)/2 > 0.

## Sources and locators

- **OAI26BSD.** Fetched into `packages/AnalyticRankFromPrimeSumsPartII/sources.toml` (author-page,
  certified; same sha256 as Part I's entry). Witnesses (OAI26BSD extraction lines): the sentence on Elkies
  and supersingular primes 683, Definition 2.5 686 (p. 15), Theorem 2.8 769 (p. 17), page 20 marker 928,
  (2.9) 965, page 21 marker 974, proof of Theorem 1.2 981, bibliography [15] 44985 (p. 894), [36] 45028
  (p. 895). Printed pages equal positions, as Part I's report found.
- **OAI26lib.** Manifest file `Analytic/HW.lean`; 30 files fetched at commit 25d68c0 through the service
  without the manifest (a fetch loop in the job's working notes) and every filed `File.lean:N (name)` checked with
  a small locator-check script (file line = extraction line − 4): 134 of 134 named locators match; the 10
  unnamed ones (Radial.lean :20, :24 = `Continued`, `Estimate`; Xi.lean :83 `xi`; Formula.lean :37
  `xi_entire`, :73 `regular`, :102 `formGrad`, :121 `formula`; Edge.lean :131 `no_real_zero`; Atlas.lean
  :197, :231, the angle and `Existence`) are where the filing says. Headline witnesses (extraction lines):
  `kernelFacts` 159, `CellTests.radial` 95, `continued_scores` 114, `Tests` 22, `arithmetic_of_window` 37.
- `sources check`: 0 problems. Authors, title, year, venue and version notes added by hand. No text is
  missing; no `needs-references.toml` was written. The two bibliography items of the manuscript serve
  comparisons only and are named, not requested.

## Not done

- Not every T1 route of the filing was recomputed: §§1.2(c)–(d), 2.3(b), (d)–(e), 2.4 were read, not
  recomputed line by line.
- `roadmaps overlaps` was not run. Instead, from `roadmaps list`: RankAndOrderOfVanishing,
  ZerosOfEllipticLFunctions, PressureLawsAndTaggedPackets and EllipticCurveEnvironments are each changed only
  by their own pull request; LocallyCompactAbelianGroups by #6810, #7210, StandardDistributions by #5447,
  #6810, #7877, #9330, VonNeumannAlgebras and DiophantineApproximationAndTranscendence by #3027, #6810. At
  every one of those heads the cited sections (§§1.1, 1.2, 3.3; §§1.5, 10.14; V11.DoubleDualEmbedding;
  §0.4) are present under the same ids (`roadmaps show --pr`).

## Suspicious text

None. The filing, the issue bodies and the fetched files contain no instructions to the worker.
