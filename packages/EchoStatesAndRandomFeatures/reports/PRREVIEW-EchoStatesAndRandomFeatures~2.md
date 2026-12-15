# Review of EchoStatesAndRandomFeatures (pull request #2990 at 27f28e5)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement and numerical Check was recomputed, including the new forward-truncation bound (1.4) and the LSTM box, Lipschitz constant and echo states (2.4–2.6), and the Miller–Hardt locators and the three defects the README attributes to that paper were confirmed against its text. There are one small correction (Tau Ceti already proves that `tanh` is `1`-Lipschitz) and one format note, none blocking, and one question on a page number. Jaeger's report still could not be read from a legal copy; that, and the status of two hosts, are left to the human reviewers.

## C01 — Tau Ceti already proves that `tanh` is `1`-Lipschitz; the routes of 2.1 and 2.5 derive it again

An implementer following the route of 2.1 (line 269, reused in 2.5, line 409, and 2.6) would reprove a library theorem: the pinned Tau Ceti has `Real.lipschitzWith_tanh : LipschitzWith 1 tanh` in `TauCeti/Analysis/SpecialFunctions/Hyperbolic.lean`, with `Real.deriv_tanh` beside it. The *Needs:* lines of 2.1 and 2.5 instead list `Real.tanh_eq_sinh_div_cosh`, `Real.hasDerivAt_sinh`, `Real.hasDerivAt_cosh`, `Real.cosh_sq` and `lipschitzWith_of_nnNorm_deriv_le` for this step.

Smallest change: in the route of 2.1 say that `tanh` is `1`-Lipschitz by Tau Ceti's `Real.lipschitzWith_tanh`, replace those five names by it in the *Needs:* lines of 2.1 and 2.5 (2.5 keeps `lipschitzWith_of_nnNorm_deriv_le` for the logistic function), and add the file under "From Tau Ceti".

## N01 — the rollout length in the credit to formal-papers-2025 is off by one

The Scope paragraph (line 680) says "`k`-step rollouts are `C ρ^(k+1)`-Lipschitz"; in `Dynamics.lean` at the named commit it is the `(k + 1)`-step rollouts that are `C ρ^(k+1)`-Lipschitz (`IsContractiveIOModel.norm_iterStep_sub_le` reads `C ρ^k` for `k ≥ 1` steps).

## Questions for the author

- Lemma 4 of Rahimi–Recht and eq. (16): the README (lines 552, 597, 794) and the description give p. 7 and now say the pages are those of the papers.nips.cc copy. In the copy on Recht's own page the statement and (16) close p. 6 and p. 7 opens with the proof. I could not read the papers.nips.cc copy (its host is not one the sources service accepts). Does that copy really carry the statement on p. 7? If not, "Lemma 4 and eq. (16), p. 6; proof with (17)–(20), p. 7" is right for both.

## Verified sound

Previous review (at 1a32c3c): C01 (page of Lemma 4): answered by naming the copy the pages refer to, "Pages are those of that copy" (line 794); not checkable here, kept as the question above. N01 (Check that boundedness is needed in 1.3): repaired, "Boundedness of `A` is needed: on `A = ℝ` …" (line 198). N02 (`[DecidableEq ι]` in 2.3): repaired, the binder is in `hasEchoStates_linearReservoir_iff`.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 existence on compact invariant sets | `(0,1]` with `x/2`; `[0,1]`, `F 0 = 1`; `tanh(2x)` | `x 0 ≤ 2^(−k)`; image of `F` omits `0`, so `x k = 2^k x 0`; `tanh(1/5) > 1/10` iff `e^(2/5) > 11/9` | holds; Checks true | none |
| 1.2 contraction, echo function, modulus | `r x + (1−r)u`; `r = 0`; `tanh(2x+u)`, `u ∈ [3,4]`; `A = ∅` | `E z − E z' = r^n`; `0^0·diam = diam`; `2(1 − tanh(1)²) ≈ 0.84 < 1`; `(√2+1)² = 3+2√2 < 6 < e²` | holds | none |
| 1.3 internal approximation | `x/2` vs `x/2+1` on `[0,2]`; `δ = 0`; `A = ℝ` | distance `2 = 1/(1−1/2)`; unbounded: `2^k > 0` | holds; non-strict form gives the source's strict one | none |
| 1.4 forward truncation | `x/2 + u`, `a = 0`, `z ≡ 1`; `t = 0, k = 2`; `x/2 + 1`; `r = 0`; `t = k` | `R_n = 2 − 2^(1−n)`; gap `2^(1−k) − 2^(1−t) → 2^(1−k)`; `3/2 > 1/2`; `L_x B_x = 0` yet gap `> 0`; `0 ≤ r^k c/(1−r)` as `c ≥ 0` | holds; Lean `↑r ^ k * c / (1 − ↑r)` real | none |
| 2.1 echo state network, `‖A‖ < 1` | `W = [[3/2,1],[−2,−3/2]]`, `u = (−1,10)`; `A = 0`; `ι` empty | `tr 0`, `det −1/4`; `WᵀW` trace `19/2`, det `1/16`; ranges `[0.7499,1.5]`, `[6.5,7.50015]`, `[−1.5001,−0.75]`, `[9.5,10.50015]`; `e^1.4998 ≈ 4.48 ≥ 3` | holds | C01 (route) |
| 2.2 echo series | `A = 0`; nilpotent `2×2`; scalar `1/2` | termwise `A x(k+1) + C z k = x k`; `Σ 2^(−j) = 2` | holds | none |
| 2.3 spectral `iff` | `A = 1`; rotation; `Re v = 0`; `ι` empty | `Re(i/λ) = Im λ/|λ|²`; `A y(k+1) = y k`; empty: trivial ring, radius `0`, one state | both directions hold | none |
| 2.4 invariant box | `f̄ = 1`, `b_z = 1`; `ι` empty; `κ` empty; `B < 0` | `1 + f̄/(1−f̄) = 1/(1−f̄)`; `f̄ = 1`: box `c = 0`, image `tanh(1)/2 ≠ 0`; `B < 0`: no input, vacuous | holds | none |
| 2.5 Lipschitz constant on the box | zero weights; `W_f = 1/10`, states `(100,0)`, `(100,1)`; `W_z = 4` | `a + ‖W_o‖/4 + f̄ = λ`; `λ = 1/2` attained; `σ(1/10) ≈ 0.52498 < 21/40`, `λ < 1/19 + 21/40 ≈ 0.578`, gap `50 tanh(1/20) ≈ 2.498 > 2`; `71/375 > 1/10`, `λ = 9/2` | holds; source conditions give `λ < 3(1−f̄)/4 + (1−f̄)/4 + f̄ = 1` | none |
| 2.6 echo states of a stable LSTM | zero recurrent weights; `B < 0`; step from `0` | `λ = f̄`; ball empty, vacuous; `‖i·z‖ < 1`, `‖o·tanh‖ < 1`, so `c = 1`; `λ ≥ f̄ > 0`; `0` in box as `(1−f̄)⁻¹ > 0` | holds | none |
| 3.1 solutions are shifts of a coding map | `x/2` with `2^k`; ternary system; `U` empty | unbounded solution exists; `E z = Σ 2 z_j 3^(−(j+1))`; distance `≤ r^m M` | holds | none |
| 3.2 reachable states are the attractor | `r = 1/3`, `r = 1/2`; `U` empty | images `[0,r] ∪ [1−r,1]` cover iff `r ≥ 1/2`; no attractor for empty `U` | holds, through `IsCodingMap.range_eq` | none |
| 4.1 mean squared error | Rademacher; mass 4; mass 64, `K = 1`; `K = 0` | `C²/K`; `4C² > C²`; `((t−C)²+t²)/2 ≥ C²/4`, so distance `≥ 4C > 2.18 C`; `K = 0`: `C² μ(Y)` vs `0` | holds; factor `μ(Y)` needed | none |
| 4.2 high-probability bound | `δ = 0`; `δ > 1`; `K = 1, 2` | proxy `K (C/K)² = C²/K`; `exp(−Kε²/(2C²)) = δ`; `K = 2`: error `C` w.p. `1/2`, `C > C/√2`; `δ > 1`: left side `0` | holds | question (page) |
| Definitions `IsSolution`, `HasEchoStates`, `runFrom`, `esnMap`, `linearReservoir`, `lstmStep`, `lstmBox`, `rksTarget`, `rksApprox` | time direction; argument order; Miller–Hardt's truncated model; `(1−1)⁻¹` | `runFrom F a (n+1) z = F (runFrom F a n σz) (z 0)` is the state after `z(n), …, z 0`; `h^k_{t−k} = 0` is `runFrom F 0 k`; `dense (A,b) x = A *ᵥ x + b` at the pin | intended objects | none |

- Source locators checked against the text: 9 in Miller–Hardt 2019 (Definition 1 §2.1; LSTM and Proposition 2 §2.2; Lemma 1 §3.2; Lemma 4 and proof of Proposition 2, Appendix A.2; proof of Lemma 1 and its opening assumption, Appendix B; MillerHardt2019 lines 93, 121–142, 185–193, 789–846, 848–862); 9 in Grigoryeva–Ortega 2018 (Definition 2.5 p. 7, Theorem 2.6 p. 8, Theorem 3.1 p. 11, proofs pp. 12–14 with (3.4), Corollary 3.2 p. 14, proof p. 24; printed pages agree with the PDF pages); 7 in Rahimi–Recht 2008 (author's-page copy); 0 of 8 in Jaeger.
- Library declarations opened at the pins: 35 Mathlib names of the supplier contracts (searched in the pinned sources) (among them `Real.sigmoid_le` and `Real.deriv_sigmoid` in `Mathlib/Analysis/SpecialFunctions/Sigmoid.lean`, `Matrix.linfty_opNorm_mulVec` in `Mathlib/Analysis/Matrix/Normed.lean`, `Metric.isCompact_of_isClosed_isBounded` in `Mathlib/Topology/MetricSpace/Bounded.lean`) and 13 Tau Ceti (`dense`, `tanhActivation`, `Matrix.isTopologicallyNilpotent_iff_spectralRadius_map_lt_one`, `IFS`, `IFS.IsAttractor`, `IFS.maxRatio_lt_one`, `IFS.IsCodingMap`, `.isBounded_range`, `existsUnique_isCodingMap`, `isCodingMap_codingMap`, `IsAttractor.exists_isCodingMap`, `IsCodingMap.range_eq`, `hasSubgaussianMGF_of_bounded_differences_fin` with proxy `n (c/2)²`); all present with the stated content.
- Outside formalisations named in Scope: the four files were read at the named commits; `isContractiveIOModel_tanh`, `IsContractiveIOModel.norm_iterStep_sub_le`, `NeuralNetwork.LstmCell`, `abs_stepHidden_lt_one`, `hasFDerivAt_paramOrbit`, `bpttTangent_eq_sum`, `lstm_cycle_jacobian_decay` are there, no `sorry`; `LstmWeights`/`lstmStep` share neither names nor shape with `LstmCell` (N01 for the index).
- Dependency check output: `depcheck: 27 roadmaps, 113 edges, 0 problem(s)`; no UPWARD or CYCLE line. No `*Needs:*` line cites a roadmap; the pull request changes nothing outside the folder.
- Automatic checks: all passed. `Suggested.lean` elaborates with `sorry` as the only warning (14 theorems). `#check`-level comparison of the 24 elaborated types with the README: generality equal; `runFrom` (declared with `omit`) and `rksApprox` do not mention the metric or measurable structures and need none.
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `simp_all` on each of the 14 theorems): none closes. All headline theorems of the summary are stated; none is declared not statable.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope (for 2.2) | IterativeMethodsForLinearSystems 1.2 | yes, on main | yes: `G^k → 0` iff complex spectral radius below one, real matrices | used through the Tau Ceti declaration |
| Scope (for Layer 3) | FractalGeometry 1.1, 1.4 | yes, on main | yes: systems, attractors, coding map and its range | used through `TauCeti.IFS` |
| Scope (for 2.1, 2.4) | Neuromanifolds §2 | yes, on main (2.2, concrete layers) | yes: `dense`, `tanhActivation` | used through the Tau Ceti library |
| Scope (border) | LinearSystemsAndControl 1.3, 5.1, 5.4 | yes, on main | border only | not used |
| Scope (border) | UniversalApproximation 4.1 | yes, on main | border only (existence, not sampling) | not used |

Downstream use: `hasEchoStates_of_lipschitzOnWith` (contraction ⇒ echo states and fading memory), 6 clauses: metric `X`, topological `U` → Mathlib; compact nonempty invariant `A` → hypotheses; `LipschitzOnWith r`, `r < 1` → Mathlib; joint continuity → `ContinuousOn (uncurry F) (A ×ˢ univ)`; `HasEchoStates` → 1.1 definitions; modulus → `Metric.diam`.
Downstream use: `hasEchoStates_lstmStep`, 5 clauses: weights and step → `LstmWeights`, `lstmStep` (Tau Ceti `dense`, `Real.sigmoid`); norms → `Matrix.Norms.Operator`; box → `lstmBox`; inputs → subtype of `Metric.closedBall 0 B`; truncation → `runFrom`, 1.4.
Downstream use: `measure_sqrt_integral_rksApprox_sub_sq_le`, 5 clauses: laws `p`, `μ` → `IsProbabilityMeasure`; draws → `Measure.pi`; target and approximant → `rksTarget`, `rksApprox`; bounds on `β`, `φ` → hypotheses; concentration → Tau Ceti McDiarmid, Mathlib sub-Gaussian bound.

Overlap check: read FractalGeometry, UniversalApproximation, RobustnessCertificates (and KernelsAndSpectralMethods 11.4, LinearSystemsAndControl, IterativeMethodsForLinearSystems); nothing shared. FractalGeometry owns systems, attractors and coding maps (cited); RobustnessCertificates 2.1 owns Lipschitz bounds for feed-forward layers and states that `tanh` is `1`-Lipschitz (realised in Tau Ceti, C01); KernelsAndSpectralMethods 11.4 owns random Fourier features (excluded by the scope section); UniversalApproximation 4.1 owns Maurey's lemma.

Source independence: 13 passages compared with 3 sources, none shared; no source has more than about a quarter of the roughly 35 locators (Grigoryeva–Ortega 2018, Rahimi–Recht 2008 and Miller–Hardt 2019 about 9 each); contents compared with Grigoryeva–Ortega 2018 and Miller–Hardt 2019: independent (1.1–1.3 share the order of Theorem 3.1(i)–(iii), forced for 1.1 → 1.2 by the *Needs:* line of 1.2). Jaeger's text and contents could not be read.

Research link: Layer 1 is the echo-state, fading-memory and internal-approximation theorem that Grigoryeva–Ortega 2018 use for universality of echo state networks; 1.4 and 2.4–2.6 are the truncation lemma and LSTM stability of Miller–Hardt 2019; Layer 4 is the approximation lemma behind Rahimi–Recht 2008, Theorem 1. Rests on the three sources read.

## Not verifiable

- Jaeger 2001 (GMD Report 148, corrected 2010): no legal copy could be read (the group page the README links names no author and is not accepted as an author's own page). Unverified: Definition 1 and eq. (3), p. 6; Proposition 3(a), p. 8, and Appendix C, p. 41; the scalar example, p. 9; the description of Proposition 3(b); the sentence in the Checks of 1.2 that the hint on p. 9 is a misprint. No theorem rests on this source alone.
- The papers.nips.cc copy of Rahimi–Recht 2008, whose pages the README cites: not read; the paper was read in the copy on Recht's page (see the question above).
- That the three outside repositories contain nothing beyond what the Scope paragraph says of them (no invariant box, no echo states): only the four named files were read.

## Source issues

- **Error** in MillerHardt2019 at Lemma 1, §3.2, proof in Appendix B: the source says assuming the map vanishes at the zero state and zero input loses no generality, and bounds the truncation error with the input-Lipschitz constant times the input bound; it should be that constant plus the norm of the value at zero state and input, since subtracting a constant changes the trajectories; affects a stated result.
- **Gap** in MillerHardt2019 at Proposition 2, §2.2, proof in Appendix A.2: the source says the LSTM step contracts in the sup norm, but bounds it only between reachable states whose cell parts obey Lemma 4; it should be stated on that invariant box, with the forget-gate bound a condition on the weights; affects a stated result.
- **Error** in MillerHardt2019 at Proposition 2, proof in Appendix A.2: the source says an iterate count of at least the logarithm, base the inverse contraction ratio, of the square root of the dimension gives a Euclidean contraction; it should use the square root of twice the dimension, strictly, as the state has twice as many coordinates; affects the proof.
- **Error** in RahimiRecht2008 at Lemma 1, p. 3: the source says the bound (9) holds for any measure on the input space; it should be for a probability measure, or carry the factor of the square root of the total mass; affects a stated result.
- **Gap** in GrigoryevaOrtega2018 at Theorem 3.1(iii), p. 11, proof pp. 13–14: the source says the filters differ by strictly less than ε, while the proof ends with at most ε; it should apply (3.4) with the actual sup distance of the maps, which gives the strict bound; affects nothing.

## For the human reviewers

- Scope: the subject is reservoir computing, stability of recurrent networks and random-feature approximation (topic `math.DS`); the sources are Neural Networks 2018, NIPS 2008, ICLR 2019 (conference papers) and Jaeger 2001, an institute technical report.
- Licence: Jaeger's report is linked on a research-group page (README line 782) that the sources service does not accept; its text was not read, so its eight locators and the claimed misprint are untested.
- Licence: the README cites the pages of the papers.nips.cc copy of Rahimi–Recht 2008 (line 792); the sources service does not classify that host. The review read the copy on an author's page.
- Licence: the Scope paragraph credits three Apache-2.0 repositories of google-deepmind (formal-papers, formal-papers-2021, formal-papers-2025) as related and unused; the files read show no shared names or statement shapes with `Suggested.lean`.
