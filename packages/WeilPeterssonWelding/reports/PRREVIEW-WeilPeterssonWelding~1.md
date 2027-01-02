# Review of WeilPeterssonWelding (pull request #10938 at a2d4079)
**Verdict:** needs changes

**Summary.** The exponential estimate and the claim that the length coordinate is onto need the finite-energy hypothesis made explicit in §§1.2–1.3. Both fail under measurability alone, and both Lean statements already carry the needed hypothesis. There are two small corrections and two format notes. The Shen–Tang–Wu (STW) locators remain for human verification.

## R01 (P2) — Measurability alone does not give the exponential bound or surjectivity.

The conventions at lines 35–38 require a.e. measurability. The summary assumes finite energy for the matching problem, but the separate assertions for a single density in §§1.2–1.3, lines 87–98 and 114–119, do not say where that hypothesis applies. Take u(x) = x. On [−R,R] the mean is zero and the exponential average is (exp(pR) − 1)/(pR), unbounded as R grows. The coordinate exp(x) − 1 misses (−∞,−1]. For each clipping height N, the excess still has energy integrand 1 off the diagonal on (N,∞)².

Add “Throughout §§1.2–1.3 assume `HasHalfEnergy u`” at line 87, matching `Suggested.lean` lines 76 and 83. The linear function would also make a useful negative Check.

## C01 — Several proved declarations duplicate sanity checks.

The first two proofs in `Suggested.lean`, lines 59–65, simplify the constant-shift and constant-density Checks of §§1.1 and 1.3 directly. The identity matching at lines 127–128 is reflexivity in both fields, and line 199 tests the identity again for log derivatives. I would keep these as README Checks and mark any retained Lean examples explicitly as sanity checks.

## C02 — The STW link points to a third party’s course copy.

The link at README line 465 goes to Bishop’s course directory, which readers following the source rules cannot use. The [journal’s own record](https://www.acadsci.fi/mathematica/Vol43/ShenTangWu.html) lists Shen, Tang and Wu, volume 43, pages 935–943. I would link that record instead.

## N01 — The Lean header imports another roadmap’s prototype.

Line 5 of `Suggested.lean` imports `TauCetiRoadmap.PlanarQuasiconformalMaps.Suggested`. Keep the supplier citations in the README and use pinned imports only. Identify any signatures that need unavailable carriers in the module docstring.

## N02 — The README uses TeX delimiters and commands throughout.

Use Unicode or code spans for the formulas, starting with the two densities at line 4 and the display at lines 10–12.

## Verified sound

| Statement | Instance | Computed left | Computed right | Result | Change |
|---|---|---|---|---|---|
| 1.1 energy, diagonal, zero iff | u = 3 except u(0) = 7 | diagonal 0/0 = 0, exceptional axes null, E = 0 | u = 3 a.e., global squared integral ∞ | both directions | — |
| 1.1 zero iff, local square | tent T(x) = max(1−abs(x),0) | E ≥ 1 on [0,1]² alone | no constant a.e., ∫T² = 2/3 | passes | — |
| 1.1 linearity of class, affine invariance | T + 2T, x ↦ 1−2x | E(3T) = 9E(T) | transformed kernel factor 4 times Jacobian 1/4 gives 1 | passes | — |
| 1.1 variance, BMO | T on [0,1] | mean 1/2, variance 1/12, mean deviation 1/4 | pair integral 1/6, half localized energy 1/2 | 1/12 ≤ 1/2 | — |
| 1.1 energy_add_const | T + log 2 | difference at 0,1 equals 1 | T difference 1, density ratio 2 | passes | C01 |
| 1.2 exponential_average | u = x, I = [−R,R], p = 1 | (exp R − 1)/R → ∞ | one finite C required | fails without energy | R01 |
| 1.2 clipping, John–Nirenberg | u = T, N = 1, p = 2 | excess 0, exponential average of excess 1 | 12pM = 0 ≤ log 2, full average ≤ 2 exp 4 | passes | — |
| 1.2 lengthMeasure, adjacent intervals | u = log 2 | masses [−1,0], [0,1], {0} are 2,2,0 | exp(mean) = 2, adjacent ratio 1, both rays ∞ | passes | — |
| 1.3 length_coordinate | u = x | U(−R) → −1 | onto requires limit −∞ | fails without energy | R01 |
| 1.3 coord_const, inverse, Nonsingular | u = log 2 | U(−2) = −4, U′ = 2 | inverse at −4 is −2, derivative 1/2, null masses 0 both ways | passes | C01 |
| 1.3 jump | positive-ray indicator | slopes 1 and e | cross integral ∫₀¹(1/s − 1/(1+s)) ds = ∞ | excluded | — |
| 1.4 matching_exists, match_coord, coord_sub | u = log 2, v = 0, [−1,2] | U(−1) = −2, mass 4−(−2) = 6 | V(h(−1)) = −2, image length 6 | h = 2x unique | — |
| 1.4 Matches, match_id | u = v = 0, h = x or x+1 | both send [0,1] to length 1 | origins 0 and 1 respectively | only identity passes | C01 |
| 1.4 matching_map, bounded_matching | h = 2x, u = log 2, v = 0 | pushforward on [0,2] is 2, derivative 2 | target mass 2, unit distance bounds [1/2,2], ratio 1 | passes | — |
| 1.4 match_inverse, match_trans | densities 2,1,4 | slopes 2 then 1/4, inverse first slope 1/2 | composite slope 2/4, round trip 1 | passes | — |
| 2.1 levelValue, horizontal, vertical, dyadic_recovery | a(k,j) = 1 for j ≥ 0, else 0 | A₀(−1/2) = 0, A₀(0) = 1, E = ∞ | Bₖ = 0, Dₖ = 1, sum ∞, real tsum 0 | passes | — |
| 2.1 recovery at zero cost | all a(k,j) = 5 | E(5) = 0 | C times sum of zeros = 0 | passes | — |
| 2.2 energy_comp | h = 2x, w = T | E(T ∘ h) = E(T) | M = 1, factor 4/4 = 1, null preimages have mass 0 | passes | — |
| 2.2 dyadic estimates | h = id, children 0,2, parent 1 | parent contribution to Bₖ = 1 | sibling contribution to Dₖ₊₁ = 4, child fraction 1/2 | passes | — |
| 2.2 representative control | PlanarQuasiconformalMaps §7.2, lines 1063–1065, restrict a positive-measure set A to a bounded interval with null image N | E(1_N) = 0 | pullback 1_A nonconstant, E > 0 | null preimages essential | — |
| 2.3 matching_log, log_coordinate | h = 2x, densities 2,1 | log h′ = log 2, E = 0 | u − v ∘ h = log 2, energy bound 0 | passes | — |
| 2.3 log_id, positivity | identity versus derivative 0 | log 1 = 0, total log 0 = 0 | 1 > 0 true, 0 > 0 false | positivity separates | C01 |
| 2.3 log_group | h = 2x, k = x+1 | k ∘ h at 0 gives 1, reverse gives 2 | log slopes log 2 + 0, inverse −log 2 | passes | — |
| 3.1 oscillation_integral | d = 2, y ≥ 1 | ∫₁^∞ (2y−2)/(8y⁴) dy = 1/24 | 1/(6·2²) = 1/24 | passes | — |
| 3.1 hyperbolicIntegral | constant u = 3, y > 0 | mean 3, V = 9−9 = 0 | E/6 = 0 | passes | — |
| 3.2 extensionCoeff, coeff_bound | h = 2x+1 | Fₓ = 2, Fᵧ = 2i, F_z = 2, F_z̄ = 0 | squared ratio 0, C V = 0, halving imaginary part gives μ = 1/3 | passes | — |
| 3.2 derivative signs | h′(t) = 1+max(1−abs(t),0), z = i | Fₓ = 3/2, Fᵧ = 4i/3 | F_z = 17/12, F_z̄ = 1/12, μ = 1/17 | passes | — |
| 3.3 dilatation_le, wp_extension | h = 2x | coefficient 0, hyperbolic integral 0 | C E(log 2)/6 = 0, essential bound 0 < 1 | passes | C02 |
| 4.1 Welds, weld_quasisymmetric | h = 2x+1, f = id, g = (z−1)/2 | g(h(x)) = x, f(0) = 0, f(1) = 1 | same two open sides, union of closed sides ℂ, glued map id | passes | — |
| 4.1 uniqueness and normalization | postcompose both charts by 2z | matching still holds, new f(1) = 2 | required f(1) = 1 | excluded | — |
| 4.1 reflection, quotient | test μ = i/2 | reflected −i/2, modulus 1/2 | equal coefficients give quotient numerator 0, denominator 3/4 | passes | — |
| 4.1 weld_atInfinity, seam_quasiline | h = 2x, f = id, g = z/2 | chart moduli R and R/2 → ∞ | seam ℝ = id(ℝ), ambient μ = 0 | passes | — |
| 4.2 weld_lengths, weld_measure | densities 2,1, f = id, g = z/2 | upper mass on [0,1] = 2 | lower preimage [0,2] mass 2, support ℝ, μ = 0 | passes | — |
| 4.2 worked tent | c = 2, v = 0 | h(1) = 1+2(1−1/2) = 2 | right formula 1+2/2 = 2, h(−1) = −2, f(1) = 1 | passes | — |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | PlanarQuasiconformalMaps §7.2 | yes | yes | README lines 1021–1027, both adjacent inequalities |
| 1.4 | PlanarQuasiconformalMaps §7.2 | yes | yes | line 1039, inverse and composition |
| 2.2 | PlanarQuasiconformalMaps §7.2 | yes | yes | lines 1023–1027, null preimages separately assumed here |
| 3.2 | PlanarQuasiconformalMaps §7.2 | yes | yes | lines 1033–1038, imaginary part has factor 1 |
| 3.3 | PlanarQuasiconformalMaps §2.1 | yes | yes | lines 285–291, weak and classical derivatives agree a.e. |
| 3.3 | PlanarQuasiconformalMaps §2.2 | yes | yes | lines 327–339, coefficient calculus |
| 3.3 | PlanarQuasiconformalMaps §7.2 | yes | yes | lines 1033–1038, C¹ quasiconformal diffeomorphism onto upper half-plane |
| 4.1 | PlanarQuasiconformalMaps §2.1 | yes | yes | lines 285–296, inverse and null sets |
| 4.1 | PlanarQuasiconformalMaps §2.2 | yes | yes | lines 331–339, quotient and conformal postcomposition |
| 4.1 | PlanarQuasiconformalMaps §2.3 | yes | yes | lines 359–366, same coefficient gives conformal transition |
| 4.1 | PlanarQuasiconformalMaps §3.2 | yes | yes | lines 532–542, normalized sphere uniqueness |
| 4.1 | PlanarQuasiconformalMaps §6.1 | yes | yes | lines 878–892, σ-finite length removal and reflection |
| 4.1 | PlanarQuasiconformalMaps §7.2 | yes | yes | lines 1033–1038, boundary limits and surjectivity |
| 4.1 | TeichmullerGeometry §7.4 | yes | yes | README line 743, Suggested.lean lines 681–688, plane solution without support restriction |

- All 12 sections sampled. VW v2 §2, pp. 8–10, Lemmas 2.3–2.4, (2.4), (2.6) and Proposition 2.5 checked. The all-scale estimate, dyadic argument and factor 1/6 have direct derivations here.
- 10 pinned Tau Ceti declarations in Analysis/Sobolev/Fractional/{Basic.lean:101,111,149,262, ChangeOfVariables.lean:58}, Analysis/Complex/Wirtinger/Basic.lean:187,196, Analysis/Quasiregular/Beltrami.lean:126, MeasureTheory/Function/BoundedMeanOscillation.lean:148 and MeasureTheory/Integral/JohnNirenberg/ExponentialAverage.lean:93.
- 9 pinned Mathlib declarations in Analysis/Oscillation.lean:40, MeasureTheory/Function/AbsolutelyContinuous.lean:159, MeasureTheory/Integral/IntervalIntegral/{Basic.lean:1145, AbsolutelyContinuousFun.lean:229} and MeasureTheory/Measure/{QuasiMeasurePreserving.lean:40,115, WithDensity.lean:45, Map.lean:206, Support.lean:59}. Mathlib oscillation uses neighborhood diameters.
- 14 citations resolved on main across 7 supplier sections. The two derivative norms in §4.1 agree on finiteness by testing 1 and i. No new supplier gap, no existing fingerprint changes, no outside edits. Core flag present.
- `depcheck: 159 roadmaps, 1118 edges, 0 problem(s)`
- `sections: 0 finding(s) against c11bd46dc781 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`
- Targeted build passed. Direct elaboration gave only 17 sorry warnings. All 45 `#check @` types retained their binders. Zero of 17 closed by simp, rfl, infer_instance or assumption. The 12 proofs split as 9 independent and 3 using admissions. Form checks covered by N01–N02.
- Filed text: none found.

Downstream use: marked matching with finite log energy (Summary, lines 7–16), 5 clauses: both a.e. measurable finite-energy inputs → §1.1; unique order isomorphism fixing zero and matching every interval → §1.4 matching_exists; transport, two-sided absolute continuity and quasisymmetry → §1.4 matching_map; nonsingular pullback → §2.2 energy_comp; a.e. log identity and finite energy → §2.3 matching_log.

Downstream use: explicit Weil–Petersson extension (Summary, lines 16–18), 5 clauses: every locally absolutely continuous increasing homeomorphism with positive derivative a.e. and finite log energy → §2.3; actual extension and boundary values → PlanarQuasiconformalMaps §7.2; quotient bound → §3.2 coeff_bound; hyperbolic integral with the same constant → §§3.1–3.3 oscillation_integral and dilatation_le; quasiconformality and finiteness → §3.3 wp_extension.

Downstream use: normalized welding and seam measure (Summary, lines 18–20, §4.2), 5 clauses: every quasisymmetric order isomorphism → §4.1 weld_quasisymmetric; covering, separation, holomorphic charts, boundary equation and marks → §4.1 Welds; uniqueness on closed sides and limits → §4.1 weld_quasisymmetric and weld_atInfinity; ambient quasiline for matched data → §§4.1–4.2 seam_quasiline and weld_lengths; equal locally finite pushes with full seam support → §4.2 weld_measure. Combining weld_lengths and weld_measure elaborated with the real-to-complex coercion and no extra hypotheses.

Overlap check: read PlanarQuasiconformalMaps (main and #6810, owns quasisymmetry, Beurling–Ahlfors and planar calculus), QuasiconformalDeformationsOfRationalMaps (main and #6810, consumes the same calculus), PlanarLoopSoupIsomorphism, LiouvilleQuantumGravityArea, ChordalConformalRestriction and AndersonWeakDisorder. No competing owner of the matching, variance estimate or welding. TeichmullerGeometry owns plane normalization.

Source independence: 12 passages compared with 1 source, no reused prose or examples. VW has 6 of 9 distinct locators counting §2 once. VW §§2.1–2.3 treat chord-arc traces, welding and Loewner energy. The roadmap derives pullback before §2.3 and variance before §3.3, then uses the extension in §4.2. Independent arrangement. STW full text unavailable.

Research link: Viklund and Wang (2020), Theorem 1.2 and §2.2, use the marked matching to weld Dirichlet traces and study Loewner energy. Shen, Tang and Wu (2018) study the real-line Weil–Petersson characterization in universal Teichmüller theory. No cited author matches igor-kortchemski. §1.1 starts directly from pinned fractional energy and BMO.

Scope: mainstream mathematics — Complex analysis. Publisher records verified [Viklund–Wang, Geometric and Functional Analysis 30 (2020)](https://link.springer.com/article/10.1007/s00039-020-00521-9) for isometric welding and [Shen–Tang–Wu, Annales Academiæ Scientiarum Fennicæ Mathematica 43 (2018)](https://www.acadsci.fi/mathematica/Vol43/ShenTangWu.html) for real-line Weil–Petersson theory.

## Not verifiable

- STW Theorems 1.2–1.3 and (2.1), including the factor 1/4. The source service could not classify the DOI landing page or the journal PDF host. VW Theorem 2.9, p. 12, independently gives the qualitative characterization.

## Source issues

- **Gap** in VW v2 at Lemma 2.3, p. 8: the source says quasisymmetric pullback preserves half-energy without specifying representatives; it should be interpreted on suitable trace representatives or require null preimages for pointwise composition, as in §2.2; affects nothing.

## For the human reviewers

- Can STW Theorems 1.2–1.3 and (2.1) be checked against the journal edition? README lines 465–469 link a course copy. The journal record was accessible but the source service could not retrieve the paper.
