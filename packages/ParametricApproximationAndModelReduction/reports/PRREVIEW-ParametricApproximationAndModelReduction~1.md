# Review of ParametricApproximationAndModelReduction (pull request #3325 at cba2635)

**Verdict:** needs changes

**Summary.** Changes are needed, for two statements. The greedy empirical-interpolation theorem of §4.3 is false as written on the empty space with `M = 0`, and the Besov headline of §8.2 has an exponent that is undefined at `τ = p` and unsupported for `τ > p`. There are two small corrections and three format notes, none blocking. The texts of [BGW], [QMN], [Su] and [LPS] could not be read, so Layers 3 to 7 were checked as mathematics but not against their locators; that and one licence fact are left to the human reviewers.

## R01 (P2) — The greedy construction of §4.3 is false when the space `X` is empty and `M = 0`

An implementer cannot prove `exists_eim_greedy` as stated, and the same gap is in the prose ("For a compact set G of continuous functions whose span has dimension at least M", README line 327, on "a compact space X", line 295). The theorem asks for points `t : ℕ → X` whatever `M` is. Take `X = Empty`, which is a compact space, `G = ∅` and `M = 0`: `G` is compact, the rank hypothesis reads `0 ≤ 0`, and no map `ℕ → Empty` exists. I confirmed it at the pins: from `exists_eim_greedy (X := Empty) (G := ∅) isCompact_empty (M := 0) (by simp)` one obtains `t` and `(t 0).elim` proves `False`, with no error.

For `M ≥ 1` the statement is sound: the rank hypothesis makes `G` nonempty and not contained in `X_m` for `m < M`, so the residual is nonzero and `X` is nonempty. The smallest repair is the binder `[Nonempty X]` on `exists_eim_greedy` (or the hypothesis `0 < M`), with "nonempty compact space" in §4.3. The empty space is then a natural negative-control Check beside the one for `G = {1, 2}`.

## R02 (P2) — The Besov headline of §8.2 is stated for all `τ`, but its exponent `β` divides by `s − δ = d/τ − d/p`

The headline (README lines 532–536) allows `0 < q, τ ≤ ∞`, `1 ≤ p ≤ ∞`, `δ = s − d/τ + d/p > 0` and sets `β = max(1, 2d/(s − δ))`. At `τ = p` one has `s − δ = 0`, so `β` is undefined. For `τ > p` the quotient is negative and the formula gives `β = 1`, that is, depth of order `n log₂ n` for every `s`.

The source does not support that. Its proof assumes `τ < p` at the outset (DHP line 3645) and works with `λ = (1/τ − 1/p)⁻¹`, the exponent arising as `2λ = 2d/(s − δ)` (DHP lines 3795–3813). For `τ ≥ p` the only route the source offers is the embedding into a space with some `τ' < p`, and then `s − δ' = d/τ' − d/p < s`, so the exponent obtained exceeds `2d/s`, which is larger than 1 whenever `s < 2d`. The smallest repair is the hypothesis `τ < p` in the headline. If the range `τ ≥ p` is wanted, state it separately with the exponent the embedding gives.

## C01 — The module docstring does not name the Besov headline as not statable

The Besov theorem of §8.2 is a headline with no Lean statement. The docstring of `TauCetiRoadmap/ParametricApproximationAndModelReduction/Suggested.lean` says only that "the README's other headlines are targets of the same standing, stated in prose" (lines 13–14), so a reader cannot tell which headline is missing or why. The pinned Tau Ceti has no Besov space (no file under `TauCeti/` mentions one), and the carrier is ClassicalApproximationSpaces CA-E10, a roadmap. One sentence would do: the Besov-class rate of §8.2 is not stated because Besov spaces on the cube do not exist at the pins.

## C02 — The "negative control" in the Checks of §8.1 does not show that the hypothesis is needed

The Check (README lines 522–523) offers the data `y_i = i`, `i ≤ 4`, for `n = 4`, and says they violate `y_4 = 0`. That is true, but the conclusion of the theorem holds for these data anyway: continuing `y_i = i` up to `i = 16`, the affine function `S(t) = 16 t` interpolates every `y_i` at `i/16`, moves by exactly 1 between consecutive nodes, and is computed by a ReLU network of any depth. So the example does not separate the statement from the one without hypothesis (i). Either call it an example of excluded data, or replace it by data for which no network of the stated size can exist, if one is known.

## N01 — TeX-style subscripts and superscripts stand outside code spans in about 85 places

For example `∏_{i=1}^{k} σ_{N+i}²` (line 154), `γ^{−2k}`, `d_m^{2k−2m}`, `2^{4s+1}` (lines 154–163) and `e_{n−1}` (line 124). The house style is Unicode, or ASCII inside a code span.

## N02 — Several Checks quote digits from unnamed random data

The Checks of §§1.2, 1.3 (the 100 random runs), 3.1, 3.2, 5.1–5.3, 6.1–6.3 and 7.2 report values such as 2.8718, 38.425447 or 2.60892 for "random" matrices or points that are not given, so a reader cannot recompute them. A small explicit instance (as §§4.2, 4.3, 5.1 and 8.3 already have) would be a test; the digits alone are not.

## N03 — Checks in §§3.2 and 4.1 are written as names of Lean declarations

`residual_bounds`, `errorEstimator_bounds` and `eimMatrix_spec` appear as Check bullets. Checks are prose. The three statements could stay as they are in the Lean file, already marked as proved sanity checks, with the Check bullets giving the mathematics only. The term "family roadmap" (lines 34, 651 and after) is also used without being defined.

## Questions for the author

- The README cites [DHP] Theorem 3.13 (bit extraction), Theorem 3.12 (VC dimension) and Proposition 3.9. The arXiv version I could read (v1) numbers them Theorem 3.10, Theorem 3.9 and Proposition 3.6, while the equation numbers (3.28), (5.14)–(5.15), (8.29), (8.45), (8.49) agree. Are the README's numbers those of the printed Acta Numerica text? I could not read the printed version.
- In the same preprint, Theorem 8.10 has `β = max{1, ⌈2d/(s − δ)⌉}`, with a ceiling (DHP line 3642); the README has no ceiling, which is a smaller exponent and so a stronger claim. Does the printed version drop the ceiling? Same obstacle.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `kolmogorovWidth_spec` | `K = ∅`; `K = {e₀, e₁}`; ellipsoid | all sides 0; `d₀ = 1`, `d₁ = 1/√2`, `d₂ = 0`; `d_n = a_n`; matches CD line 396 | true | none |
| 1.2 `exists_isWeakGreedy` | `K = {e₀}`, `γ = 2`; `γ ≤ 0` | needs `2 ≤ 1`, fails, so `γ ≤ 1` is needed; `γ σ_n ≤ 0 ≤ dist` | true | none |
| 1.2 `greedyError_spec` | `n = 0`; `K = ∅` | span of `∅` is `⊥`, so `σ₀ = sup ‖f‖ = d₀`; all 0 | true | none |
| 1.3 `prod_greedyError_sq_le` | ellipsoid `a_i = 2^(−i)`, `γ = 1`, `N ≤ 3`, `2 ≤ k ≤ 7`; `γ > 1` | largest ratio 0.0625; `γ > 1` forces every `σ_n = 0`; CD lines 5826–5837 | true | none |
| 1.3 `greedyError_le_widths` | `n = 2`, `m = 1`; scaling `K → λK`; ellipsoid | `σ₂ ≤ √2 γ⁻¹ √(d₀ d₁)`; both sides scale by `λ`; largest ratio 0.25; CD lines 5879–5889 | true | none |
| 1.3 `greedyError_le_of_widths_le_rpow` | powers of 2; `n = 0`; `K = {M e₀}` | induction gives `2^(3s+1) γ⁻² C₀`, general `n` a factor `2^s` more; `σ₀ = d₀ ≤ C₀`; CD line 5892 | true | none |
| 1.3 `greedyError_le_of_widths_le_exp` | even, odd `N ≥ 3`, `N = 0, 1`; `c₀ < 0` | `n ≥ N/3` gives `3^(−s)`; `N = 1`: `C₀ e^(c₁) e^(−c₁)`; `c₀ < 0`: right side `≥ C₀ ≥ d₀` | true | none |
| 2.1 `isUnit_of_re_coercive` | `ℂ`, `T = 1 + i`; `T = i`; incomplete `V` | `r = 1`, `|T⁻¹ f| = |f|/√2`; no `r`; `I + εS` on finite sequences fails, but `[CompleteSpace V]` is in the elaborated type | true | none |
| 2.2 `paramSolution_polydisc` | `A₀ = 1`, `Ψ₀ = 1`; scalar `a = (.3, .15, .08, .04)` | `T(−1) = 0` excluded; `r = 0.43`, `|u| ≤ 1/0.43`; `(ρ − 1)‖Ψ_j‖ < r/2` gives `ρ > 1`; CD lines 1300–1340, 1387–1400 | true | none |
| 2.3 `tsum_rpow_compl_le` | one term, `n = 0`; `Λ = ∅`; `Λ` everything | both sides `c`; `‖c‖_q ≤ ‖c‖_p`; left side 0; re-derived exponent `−(1/p − 1/q)`, constant 1 | true; source sign slip confirmed | none |
| 2.3 `exists_taylorCoeff` | scalar model; abstract operators | `|ν|!/ν! = Σ_j (|ν|−1)! ν_j/ν!`; `Σ (ρ_j − 1)‖Ψ_j‖ ≤ r/2` keeps coercivity `r/2`; CD lines 1891–1912 | true | none |
| 3.1 `isLeast_podError` | `N = 0`; `N > n_s`; `X = RᵀR` | error `‖RS‖_F² = Σ σ_i²`; tail 0, attained; error equals `‖RS − (RW)(RW)ᵀRS‖_F²` | true | none |
| 3.1 `podBasis_spec` | `N ≤ rank S`; past the rank | `σ_i(RS) > 0` for `i < N`; `u_i = 0` when `σ_i = 0` (pin definition) so the hypothesis is needed | true | none |
| 3.2 `residual_bounds`, `errorEstimator_bounds` | elaborated | proved in the file, no `sorry` | true | N03 |
| 4.2 `lebesgueConst_le`, `norm_sub_eimInterp_le` | `M = 0`, `M = 1`; all subdiagonal entries `−1` | `Λ = 0 ≤ 0`; `Λ₁ = ‖ρ₀‖ ≤ 1`; column sums `2^(M−1), …, 1`, total `2^M − 1` (1, 7, 63) | true | none |
| 4.3 `exists_eim_greedy` | `X = Empty`, `M = 0`; `G = {1, x}`; `G = {1, 2}` | hypotheses hold, no `t : ℕ → Empty`, `False` derived in Lean; `ξ₀ = x`, `t₀ = 1`, `ρ₁ = 1 − x`, `B₂ = I` | false at the empty space | R01 |
| 5.1 `posDef_gramians` | `A = 1/2`, `B = 1`; `n = 0` | `P = −1`; trivially definite | true | none |
| 5.1 `charpoly_mul_gramians` | `n = 1`, `A = −1/2`, `Y = −1` | `P = Q = 1`, `η = −1` satisfies the factorisation, so `η ≥ 0` is needed; `ker P` is `Aᵀ`-invariant inside `ker Bᵀ` | true | none |
| 5.2 `balancedTruncation_spec` | `r = 0`, `r = n`; general | `WᵀV = S_r^(−1/2) Y_rᵀ Y S Zᵀ Z_r S_r^(−1/2) = I`; `PW = V S_r`, `QV = W S_r` give both reduced equations | true | none |
| 5.3 `isHurwitz_balancedTruncation` | `A = 0`, `B = C = 0`, `η = (2, 1)`, `r = 1`; unsorted `η` | `A_r = 0`, not Hurwitz; eigenvector argument ends in `(σ² − S₂²) A₂₁ v = 0`, needs only disjoint values | true | none |
| 5.3 `norm_realTransfer_sub_le` | `r = n`; `r = 0` | both sides 0; `‖H(iω)‖ ≤ 2 Σ η_j`; the one-step bound for an unsorted removal was not re-derived in full | consistent | none |
| 6.1 tangential interpolation | `r = 0`; general | range `V = {0}` forces `Bb = 0`, both sides 0; `x = K_r⁻¹WᵀBb` gives `CVx = Cv` | true | none |
| 6.2 Hermite and gradients | general | both `s`-derivatives equal `−yᵀWᵀEVx`; the three terms of the parameter derivative match one by one | true | none |
| 6.3 `iteratedDeriv_transfer_eq_of_krylov_le` | `k = 0`; induction | vacuous; derivative `(−1)^j j! C M^j v`; `x_{j+1} = M_r x_j` uses `V` only | true | none |
| 7.1 `stochasticForm_spec` | one atom; `A(θ) = θ⁻¹` on `(0, 1]`; `C < 0` | `α = A`; `∫ θ⁻¹ = ∞`, so the bound is needed; impossible under a probability measure | true | none |
| 7.2 existence, Céa, energy | `S = ⊥`; incomplete `U`; symmetric case | `‖X‖ ≤ (C/c)‖X‖`, `c ≤ C`; fails, but `[CompleteSpace U]` is in the type; `α(X−Y, X−Y) = α(e, e) + α(X_N−Y, X_N−Y)` | true | none |
| 8.1 `reluClass`, `exists_bitExtraction` | `L = 0`; `n = 4`, `y_i = i` | widths `(d, 1)`, affine; `S(t) = 16t` satisfies the conclusion although (i) fails; DHP lines 1561–1569 | true | C02 |
| 8.2 `exists_reluClass_lipBall_approx` | `n = 2`; even `n ≥ 4` | `S = 0`, `|f| ≤ 1 < 1.5`; source proof, DHP lines 3845–3893, class `16n + 2` | true | none |
| 8.2 Besov headline | `τ = p`; `τ > p` | `s − δ = 0`, `β = 2d/0`; `β = 1`; proof uses `λ = (1/τ − 1/p)⁻¹` | unsupported for `τ ≥ p` | R02 |
| 8.3 `exists_lipBall_far_of_vcDimSet_le` | `m = 0`; `F = ∅`; general `m` | tent of height `1/3` at `1/2`; vacuous; norm `h + 2(m+1)h = 1` at `h = 1/(2m+3)` | true | none |

- Source locators checked against the text: 22 in [CD] (HAL preprint) and 9 in [DHP] (arXiv v1), by equation and theorem number; printed pages not checked.
- Library declarations opened at the pin: `MLPSpec` (`TauCeti/Geometry/Neuromanifold/MLP/Basic.lean:56`), `LinearMap.leftSingularVector` (`TauCeti/Analysis/InnerProductSpace/SingularValues.lean:377`), `IsCoercive` and `differentiableAt_inverse` (Mathlib, through the file's `#check` lines), Mathlib's Lax–Milgram file.
- Cross-roadmap citations resolved: 10 roadmaps, 22 sections, each found under its number (the text read for 15 of them); the ten copied definitions agree character for character with their owners' files.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no change outside the folder.
- Elaboration: `Suggested.lean` elaborates with 36 `sorry` warnings and nothing else; every elaborated type compared with its README statement; the binders reported as dropped are on definitions that do not need them, and every theorem keeps `[CompleteSpace V]`, `[CompleteSpace U]`, `[CompactSpace X]`.
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `constructor <;> simp`) on all 36 sorried theorems: none closes.
- Overlap check: read MatrixFunctionsAndMatrixEquations, LowRankRandomizedAndTensorApproximation, LinearSystemsAndControl, ReLUNetworkExpressivity, UniversalApproximation; nothing shared. Gramians, `reluSpec`, `krylov`, `tailSq`, `vcDimSet` are cited from their owners, and no other roadmap, open or on main, states Kolmogorov widths, weak greedy sequences, Stechkin's inequality, empirical interpolation, balanced truncation, transfer functions, moment matching, the stochastic Galerkin method or bit extraction.
- Source independence: 13 passages compared with 2 sources, none shared beyond formulas; largest share tied, CD, QMN and BGW with 15 of 65 locators each; contents compared with CD (Layer 1 from its §8, Layer 2 from its §§2–3, in the opposite order): independent; the contents of QMN and BGW could not be read.
- Research link: Layer 1 is the width and greedy comparison of DeVore, Petrova and Wojtaszczyk as in Cohen–DeVore 2015, Theorem 8.3; Layer 2 the summability theory of CD Theorem 3.9; Layer 8 Yarotsky's super-convergence as in DeVore–Hanin–Petrova 2021, Theorem 8.11. Rests on the two texts read and the README's references.

## Not verifiable

- [BGW], every locator of Layers 5 and 6: the publisher's page refused the request and no open copy was found; the text has been asked for.
- [LPS], Theorems 9.43, 9.45, 9.46 (§7.2): no legal copy found; the text has been asked for.
- [QMN], every locator of Layers 3 and 4, and the README's remarks on its Theorem 10.1 and its (10.6), (10.8): paywalled book.
- [Su], Theorem 12.13 and Lemma 12.11 (Layer 7): paywalled book.
- Printed page numbers of [CD] and [DHP]: both were read as preprints, whose pages differ from Acta Numerica's.
- Theorem and proposition numbers of [DHP]: the preprint's differ from the README's (first question above).

## Source issues

- **Misprint** in CD at Lemma 3.6, (3.11) and (3.14), preprint p. 38: the source says the rate exponent is 1/q − 1/p and the tail bound grows like (n+1) to the power q/p − 1; it should be 1/p − 1/q and the power 1 − q/p; affects nothing.
- **Misprint** in CD at (3.13), preprint p. 38: the source says the sum of the rearranged terms runs from index 0 to n + 1; it should be from 1 to n + 1, the rearrangement being indexed from 1; affects nothing.
- **Misprint** in CD at (8.31), preprint p. 127: the source says the chain of inequalities ends in a bound by n to the power −s alone; it should be C times that power; affects nothing.
- **Gap** in DHP at Theorem 8.11, (8.45), preprint p. 92: the source says the bound holds for every n ≥ 1; it should be for even n, since the proof takes n even and at least 4 and n = 2 is trivial; affects a stated result.
- **Gap** in DHP at Theorem 8.10, (8.29), preprint pp. 87–88: the source says the exponent β is defined for all τ, with a quotient by s − δ; it should be restricted to τ < p, which the proof assumes; affects a stated result.
- **Misprint** in DHP at §8.8, preprint p. 95: the source says the class of Theorem 8.11 has 16n + 1 hidden layers; it should be 16n + 2, as in the theorem; affects nothing.

## For the human reviewers

- **Licence.** The README's section "Prior formalization" (lines 692–706) names lean-NASC, Apache-2.0, by the roadmap's author, as proving several statements; `existsUnique_stochasticGalerkin` has the same name there. I did not open that repository.
- **Not tested.** [QMN] and [BGW], which tie with [CD] for the largest share of locators (15 of 65 each), could not be read: wording and contents were not compared with them.
- **Sources.** [BGW] and [LPS] have been asked for; [QMN] and [Su] are cited by locator alone.
