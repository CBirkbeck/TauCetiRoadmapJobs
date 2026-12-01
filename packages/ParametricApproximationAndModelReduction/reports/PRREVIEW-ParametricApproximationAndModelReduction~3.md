# Review of ParametricApproximationAndModelReduction (pull request #3325 at db278e2)

**Verdict:** needs changes

**Summary.** Changes are needed for one point: the first target of §2.1, invertibility of an operator with coercive real part and the bound `‖T⁻¹ f‖ ≤ ‖f‖/r`, is already in the pinned Mathlib, while the README plans its proof and says that the library does not cover the case. Both findings of the previous review are repaired, and every numerical Check that was rewritten with explicit data was recomputed and agrees, with one exception recorded as a small correction; there are no format notes. The texts of [BGW], [QMN], [Su] and [LPS] are still unread, which with one licence fact is left to the human reviewers.

## R01 (P2) — The first target of §2.1 restates a Mathlib theorem, and the scope section says that the library does not cover it

An implementer who follows §2.1 would prove again what Mathlib has, by the same argument. The README plans `isUnit_of_re_coercive` with the route "T is bounded below by r, and so is its adjoint, so the range is closed and dense" (line 189), and the scope section says "§2.1 is the complex case with a coercive real part and no symmetry, which neither covers" (lines 631–632), naming only Mathlib's real `IsCoercive` and OperatorTheory/UnboundedOperators §4.7.

The pinned Mathlib has `ContinuousLinearMap.isUnit_of_forall_le_norm_inner_map` (`Mathlib/Analysis/InnerProductSpace/Positive.lean`, line 444): on a complete inner product space over `RCLike 𝕜`, an operator with `‖x‖² c ≤ ‖⟪f x, x⟫‖` for some `c > 0` is a unit. Its hypothesis is weaker than a coercive real part, since `re ⟪v, T v⟫ ≤ ‖⟪T v, v⟫‖`, and no symmetry is assumed. The lemma before it, `ContinuousLinearMap.antilipschitz_of_forall_le_inner_map` (line 433), gives `AntilipschitzWith c⁻¹ f`, which is the bound `‖T⁻¹ f‖ ≤ ‖f‖/r`. I checked it at the pins: in a scratch file the full statement of `isUnit_of_re_coercive`, both conjuncts, follows from these two lemmas in fifteen lines, with no error.

The smallest change: cite the two lemmas in §2.1 and under "From Mathlib", replace the route of the first bullet by that citation, and correct the scope sentence (Mathlib covers the complex case without symmetry; what §2.1 adds is the holomorphy statement). The Lean statement would then either leave `Suggested.lean` or stay as a proved Check, as `residual_bounds`, `errorEstimator_bounds` and `eimMatrix_spec` already do. The second bullet of §2.1, openness and holomorphy of `T ↦ T⁻¹ f`, is not in Mathlib and stands.

## C01 — The Check of §5.3 gives the supremum of the error, not its largest value on the grid it names

"the largest error over 8001 frequencies in [−1000, 1000] is 0.047620" (lines 424–425). For the system of §5.1 with `r = 1` I get `A_r = −0.276740`, the bound `2(η₁ + η₂) = 0.055518`, and a supremum of the error over all real `ω` of `0.0476204`, attained near `ω = ±0.927`. On 8001 equally spaced frequencies in `[−1000, 1000]` (step 0.25) the largest value is `0.047554`, at `ω = ±1`. The conclusions of the Check hold either way (the error exceeds `η₁ = 0.025647` and is below the bound). A wording a reader can recompute: "the error is largest near ω = 0.927, where it is 0.047620".

## Questions for the author

- The README cites [DHP] Theorem 3.13 (bit extraction), Theorem 3.12 (VC dimension) and Proposition 3.9. The arXiv version (v1) numbers them Theorem 3.10, Theorem 3.9 and Proposition 3.6, while the equation numbers (3.28), (5.14)–(5.15), (8.29), (8.42), (8.45), (8.49) agree. Are the README's numbers those of the printed Acta Numerica text? The publisher's page could not be read here.

## Previous findings

- R01 (the greedy construction of §4.3 on the empty space) — repaired: "theorem exists_eim_greedy [Nonempty X] {G : Set C(X, ℝ)} (hG : IsCompact G) {M : ℕ}", "On a nonempty compact space X" (README line 339), and the empty space as a negative control (lines 355–357).
- R02 (the range of `τ` in the Besov headline of §8.2) — repaired: "For s > 0, 0 < q ≤ ∞, 0 < τ < p ≤ ∞, 1 ≤ p and δ = s − d/τ + d/p > 0" (line 558), with the case `τ ≥ p` treated in the paragraph after it (lines 566–571) and a Check at `τ = p = 2`.
- C01 (docstring and the Besov headline) — repaired: "One of them is the Besov-class rate of §8.2, which has no Lean statement because the pinned Mathlib and Tau Ceti have no Besov space on the cube".
- C02 (the "negative control" of §8.1) — repaired: "Excluded data … This shows what the hypothesis excludes, not that it is needed".
- C03 (§2.3 and CompressedSensingRecovery §2.2) — repaired: "Its finite case p = 1 implies CompressedSensingRecovery §2.2 for q > 1: extend the vector by zero and take s = n ≥ 1".
- C04 (the description and CompressedSensingRecovery) — repaired: the description has the paragraph "Cross-reference, not a supplier."
- N01 (TeX-style subscripts), N02 (digits from unnamed random data), N04 (a pull-request number in §2.3) — repaired; the Checks now give their data. N03 — the Check bullets of §§3.2 and 4.1 are prose; the sentences before them name the three proved declarations, which is accurate.
- The second question of the earlier reviews (the ceiling in the exponent `β`) is settled by the text: the README derives `2d/(s − δ)` from the last estimate of the proof, which I read (it bounds the count by `C L^(2λ) 2^L` with `λ = d/(s − δ)`, no ceiling).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `kolmogorovWidth_spec` | `K = ∅`; `{e₀, e₁}`; rank 0 | all widths 0; `d₀ = 1`, `d₁ = 1/√2`; only `⊥` has rank ≤ 0, so `d₀ = sup ‖v‖` | true | none |
| 1.2 `exists_isWeakGreedy`, `greedyError_spec` | `K = {(2,0,0),(1,1,0),(1,1,1)}`, `γ = 1`; `K = {e₀}`, `γ = 2` | `σ = 2, √2, 1/√2, 0`; `2 ≤ 1` fails | true | none |
| 1.3 `prod_greedyError_sq_le` | ellipsoid `aᵢ = 2⁻ⁱ`, `N ≤ 3`, `2 ≤ k ≤ 7`, `γ = 1, 1/2`; `γ > 1` | largest ratio `0.0625`, `0.00390625`; `(γ − 1)σₙ ≤ 0` forces `σₙ = 0` | true; CD Theorem 8.3 | none |
| 1.3 `greedyError_le_widths` | same ellipsoid, `2 ≤ n ≤ 10`, all `m`; `σ₂ₙ` form, `n ≤ 5` | largest ratio `0.25` and `0.25` (`γ = 1`), `0.125` (`γ = 1/2`) | true; CD (8.26) | none |
| 1.3 rate transfers | `C₀ < 0`; `C₀ = 0`; `c₀ ≤ 0`, `n = 0` and `n ≥ 1`; `γ > √2` | hypothesis fails; `K = {0}`; right side `≥ C₀ ≥ d₀ ≥ σₙ`; `σ = 0 ≤ C₀·…` | true; constants as CD (8.27), (8.28) | none |
| 2.1 `isUnit_of_re_coercive` | `T = 1 + i`; `T = i`; Mathlib at the pin | `r = 1`, `|T⁻¹f| = |f|/√2`; no `r`; derived from two Mathlib lemmas in a scratch file | true, already in Mathlib | R01 |
| 2.1 `differentiableOn_inverse_apply` | `V = 0`; perturbation `‖S‖ < r/2` | set is everything; coercivity `r/2` kept | true | none |
| 2.2 `paramSolution_polydisc` | `A₀ = 1`, `Ψ₀ = 1`; `a = (.3, .15, .08, .04)`; `Ψⱼ = 0` | `T(−1) = 0`; `r = 0.43`; any `ρ`; else `(ρ − 1)‖Ψⱼ‖ < r/2`; CD (2.90)–(2.97), Theorem 2.8 | true | none |
| 2.3 `tsum_rpow_compl_le` | `cₖ = (k+1)⁻³`, `k < 30`, `p = 1/2`, `q = 1`; one term; `Λ` everything; `q < 1` | largest ratio `0.23729`; both sides equal; left side 0; same proof | true; CD Lemma 3.6 with its sign slip | none |
| 2.3 `exists_taylorCoeff` | scalar model at `y = (1, −1, 1, −1)`, `n = 1, 5, 20, 80` | errors `0.15966, 0.00966, 0.01960, 0.00138`; quasi-norm `235.20`; bounds `117.6, 39.2, 11.2, 2.90` | true; CD Theorem 3.9 (i), Corollary 3.10 | none |
| 2.3 against CompressedSensingRecovery §2.2 | `q > 1`, `s = n ≥ 1` | `(n+1)^(1/q−1) ≤ n^(1/q−1)`; that section names §2.3 here as owner | consistent | none |
| 3.1 `isLeast_podError`, `podBasis_spec` | the `5 × 4` example, `N = 2`; `N > nₛ`; index past the rank | singular values `6.5559, 3.3923, 1.6668, 0.8565`; tail `3.511745`; first columns of `R⁻¹` give `38`; tail 0 attained; `uᵢ = 0` at the pin | true | none |
| 3.2 `residual_bounds`, `errorEstimator_bounds` | `A = diag(1, 2)`, `u = (1,1)`, `u_N = 0`, `β_LB = 0.9` | `√5/2 ≤ √2 ≤ √5`; `2.4845`, `1.7568 ≤ 2.2222`; proved in the file | true | none |
| 4.2 `lebesgueConst_le`, `norm_sub_eimInterp_le` | `M = 0, 1`; all subdiagonal entries `−1` | `Λ = 0`; `Λ₁ ≤ 1`; inverse entries `2^(j−i−1)`, column sums `2^(M−1−i)`, total `2^M − 1` | true | none |
| 4.3 `exists_eim_greedy` | `X = ∅` (now excluded); `M = 0`; `G = {1, x}`; `G = {1, 2}` | `Nonempty X` in the type; vacuous; `t₀ = 1`, `ρ₁ = 1 − x`, `B₂ = I`; residual 0 at `m = 1` | true | none |
| 5.1 `posDef_gramians`, `charpoly_mul_gramians` | the `3 × 3` example; `A = 1/2`; `η = −1`, `Y = −1` | `η = (0.106869, 0.025647, 0.002111)`, `η² = (0.011421, 0.000658, 0.0000045)`, trace `PQ = 0.0120833`; `P = −1`; factorisation holds | true | none |
| 5.2 `balancedTruncation_spec` | `r = 1, 2` on the example; algebra | `WᵀV = 1` to `10⁻¹⁵`; `PW = V Sᵣ`, `QV = W Sᵣ` give both reduced equations | true | none |
| 5.3 `isHurwitz_balancedTruncation` | example `r = 1, 2`; `A = 0`, `η = (2, 1)` | `A_r = −0.27674`; `A₂` has trace `−1.7775`, determinant `1.1055`; `A_r = 0` not Hurwitz | true | none |
| 5.3 `norm_realTransfer_sub_le` | `r = 1`; `r = 2`; `r = n`; `r = 0` | sup error `0.047620` at `ω ≈ 0.927` against `0.055518`; `0.0042227 = 2η₂` at `ω = 0`; `0 ≤ 0`; `‖H‖ ≤ 2Ση` | true | C01 |
| 6.1 tangential interpolation | example at `s = 1 + i` | `H b = (0.7 − 0.3i, 0.3 − 0.1i)`; `lᵀH = (0.3 − 0.1i, 0.535294 − 0.158824i)` | true | none |
| 6.2 Hermite and gradients | example; `W = (1,1,1)ᵀ` | `−1/(3+i)² = −0.08 + 0.06i`; parameter derivative `0.164706 − 0.141176i`; one-sided: `−0.09 + 0.08i` | true | none |
| 6.3 `iteratedDeriv_transfer_eq_of_krylov_le` | `k = 2`, orders 0, 1, 2; `k = 0` | orders 0, 1 agree (`1 − 0.4i`, `−0.28 + 0.28i`); order 2: `0.104 − 0.28i` against `0.102733 − 0.300452i`; vacuous | true | none |
| 7.1 `stochasticForm_spec` | one atom; `A(θ) = θ⁻¹`; `U = 0` | `α = A`; `∫θ⁻¹ = ∞`; all zero | true | none |
| 7.2 existence, Céa, energy | three atoms, constant fields; `S = ⊥`; symmetric case | `C = 3.6180`, `c = 1/2`, errors `0.83354` and `0.75645`, bound `5.4738`; `α(X−Y, X−Y) = α(e, e) + α(X_N−Y, X_N−Y)` | true | none |
| 8.1 `reluClass`, `exists_bitExtraction` | output layer at the pin; `n` odd | no activation on the output, so negative values are reached; `yⱼₙ = 0` with steps `±1` forces `n` even | true; DHP (3.28) | none |
| 8.2 `exists_reluClass_lipBall_approx` | `n = 2`; even `n ≥ 4` | `S = 0`, `|f| ≤ 1 < 1.5`; source proof gives class `(11, 16n + 2)` and `6/n²` | true; DHP (8.45) | none |
| 8.2 Besov headline | `d = s = τ = 1`, `p = 2`; `τ = p`; `τ ≥ p` by embedding | `δ = 1/2`, `β = 4`; excluded; `δ′ ∈ (0, s)`, exponent `> 2d/s` | supported by DHP's proof | none |
| 8.3 `exists_lipBall_far_of_vcDimSet_le` | `m = 0`; `F = ∅`; general `m` | tent `1/3` at `1/2`; vacuous; norm `h + 2(m+1)h = 1`, distance `≥ h` at an unrealised pattern | true | none |

- Source locators checked against the text: 13 in [CD] (HAL preprint) and 9 in [DHP] (arXiv v1), by theorem and equation number.
- Library declarations opened at the pin: `ContinuousLinearMap.isUnit_of_forall_le_norm_inner_map` and `antilipschitz_of_forall_le_inner_map` (`Mathlib/Analysis/InnerProductSpace/Positive.lean:444`, `:433`), `IsCoercive` (`Mathlib/Analysis/Normed/Operator/NormedSpace.lean:321`), Mathlib's Lax–Milgram file, `MLPSpec` and `MLPSpec.realize` (`TauCeti/Geometry/Neuromanifold/MLP/Basic.lean:56`, `:171`), `LinearMap.leftSingularVector` (`TauCeti/Analysis/InnerProductSpace/SingularValues.lean:377`).
- Cross-roadmap citations resolved: 11 roadmaps, 24 sections, each read under its number on main or at the open head; the ten copied definitions agree with their owners' files.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line; nothing changed outside the folder.
- Elaboration: `Suggested.lean` elaborates with 36 `sorry` warnings and the two `#check` outputs; the elaborated types were compared with the README statements; the binders reported as dropped are on definitions that do not need them.
- One-tactic probe on the 36 sorried theorems (`rfl`, `simp`, `infer_instance`, `simp_all`): none closes.
- Automatic checks: all passed on this head.
- Numerical Checks recomputed: §§1.2, 1.3, 2.3, 3.1, 3.2, 4.2, 4.3, 5.1, 5.3, 6.1–6.3, 7.2, 8.2, 8.3; all agree except the grid value of C01.

Overlap check: read MatrixFunctionsAndMatrixEquations, MinimalRealizationsOfLinearSystems, LowRankRandomizedAndTensorApproximation, LinearSystemsAndControl, ReLUNetworkExpressivity, UniversalApproximation, and CompressedSensingRecovery; nothing shared. Gramians, `reluSpec`, `krylov`, `tailSq` and `vcDimSet` are cited from their owners; MinimalRealizationsOfLinearSystems leaves transfer functions and balanced truncation out by name; Stechkin's inequality for `0 < p < q` is owned here, as CompressedSensingRecovery §2.2 says.

Source independence: 10 passages compared with 2 sources (CD, DHP), none shared beyond formulas; largest share QMN, 14 of 57 citations, with CD and BGW at 13 each; contents compared with CD (Layer 1 from its §8, Layer 2 from its §§2–3, in the opposite order): independent; the texts and contents of QMN and BGW could not be read.

Research link: Layer 1 is the width and greedy comparison of DeVore, Petrova and Wojtaszczyk as in Cohen–DeVore 2015, Theorem 8.3; Layer 2 the summability theory of CD Theorem 3.9; Layer 8 Yarotsky's super-convergence as in DeVore–Hanin–Petrova 2021, Theorems 8.10 and 8.11. Rests on the two texts read and the README's references.

## Not verifiable

- [BGW], every locator of Layers 5 and 6: the publisher's page refuses the request and no open copy was found; the statements were checked as mathematics and numerically.
- [QMN], every locator of Layers 3 and 4, and the README's remarks on its Theorem 10.1, (10.6) and (10.8): paywalled book, not in the sources cache.
- [Su], Theorem 12.13 and Lemma 12.11, and [LPS], Theorems 9.43, 9.45, 9.46 (Layer 7): paywalled books, not in the sources cache.
- Printed page numbers of [CD] and [DHP], and the printed theorem numbers of [DHP]: both were read as preprints.

## Source issues

- **Misprint** in CD at Lemma 3.6, (3.11), HAL preprint: the source says the rate exponent is s = 1/q − 1/p, which is negative; it should be 1/p − 1/q, as Remark 3.7 and Corollary 3.10 use it; affects nothing.
- **Misprint** in CD at (8.31), HAL preprint: the source says the chain of inequalities ends in a bound by n to the power −s alone; it should be C times that power; affects nothing.
- **Gap** in DHP at Theorem 8.10, (8.29), arXiv v1: the source says the theorem holds for every 0 < τ ≤ ∞ with an exponent that divides by s − δ; it should assume τ < p, as its proof does at the outset; affects a stated result.
- **Gap** in DHP at Theorem 8.11, (8.45), arXiv v1: the source says the bound holds for every n ≥ 1; it should be for even n, since the proof takes n even and at least 4 and n = 2 is trivial; affects a stated result.
- **Misprint** in DHP at §8.8, arXiv v1: the source says the class of Theorem 8.11 has 16n + 1 hidden layers; it should be 16n + 2, as in the theorem; affects nothing.

## For the human reviewers

- **Licence.** The README's section "Prior formalization" names lean-NASC (Apache-2.0, by the roadmap's author) as proving several statements; `existsUnique_stochasticGalerkin` has the same name there. I did not open that repository.
- **Not tested.** [QMN], the source with the largest share of the locators (14 of 57), and [BGW] (13) could not be read: wording and contents were not compared with them.
- **Sources.** [BGW], [QMN], [Su] and [LPS] are cited by locator alone; Layers 3 to 7 were checked as mathematics, not against their texts.
