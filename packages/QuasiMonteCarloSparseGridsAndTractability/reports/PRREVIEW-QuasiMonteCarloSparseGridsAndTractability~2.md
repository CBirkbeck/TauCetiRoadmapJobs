# Review of QuasiMonteCarloSparseGridsAndTractability (pull request #3238 at 7e76ac4)

**Verdict:** accepted

**Summary.** Accepted: no statement, Check or route of this head was found false in any instance computed, and the three findings of the previous review are repaired (the negative control of 4.3, the interpolation Check of 6.2, and the missing link between the multi-index count and the tensor product of operators, now a stated theorem with a prose target for the tensor power). There are three small corrections and two format notes, none blocking. Two of the six sources could be read this round (Bungartz–Griebel and Caflisch, from their authors' pages) and their 24 locators were checked; Dick–Kuo–Sloan, which carries about half of the locators, and Novak–Woźniakowski could not be read legally, which is left to the human reviewers.

## C01 — Caflisch's variation (5.8) is not the sum over faces that 1.2 and 1.3 attribute to it

A reader who opens Caflisch to match the definition finds a different quantity. In 1.2 (line 182) the smooth variation `∑_{u ≠ ∅} ∫ |∂^{|u|} f(y_u; 1)| dy_u` is cited to "[Caf, (5.8), p. 26]", and 1.3 (line 213) says of the grid-defined Hardy–Krause variation "This is the variation of [DKS, p. 176] and [Caf, Theorem 5.1, p. 26]". Caflisch defines the variation only for differentiable `f`, and recursively: the integral of the full mixed derivative plus the variations of the `d` restrictions to `xᵢ = 1` (Caf lines 877–890). The recursion reaches a face of codimension `k` in `k!` ways. For `s ≤ 2` the two agree; for `f = xyz` the sum over faces is `1 + 3 + 3 = 7` and the recursion gives `1 + 3·3 = 10`.

No stated result is affected: the roadmap's definition is the sum over faces, and Caflisch's inequality, with the larger quantity, follows from it. The smallest change: cite Caflisch with "cf." in both places and say that his recursive form agrees for `s ≤ 2` and is larger for `s ≥ 3`.

## C02 — The hypothesis `λ₂ > 0` of the tensor-product equivalence in 4.4 is not needed

`tensorComplexity_tractable_iff` (README line 594; `h₁ : 0 < lam 1` in the Lean statement) keeps the source's `λ₂ > 0`. With `lam 1 = 0` and `lam 0 < 1`, antitone and nonnegative, every multi-index other than `(0, …, 0)` has product `0`, so the count is at most `1`: both tractability notions hold, and `lam j ≤ (j + 1)^{−r}` holds for every `r`. The three statements are then all true and the equivalence holds without the hypothesis. Either drop it, or say in one clause that it is the source's and only excludes the trivial case.

## C03 — The description names QuadratureRulesAndPeanoKernels as an open pull request and counts 60 definitions

"CombinatorialDiscrepancy (#2999), QuadratureRulesAndPeanoKernels (#3216) and MonteCarloMultilevelAndSDESchemes (#3236) are Scope boundaries" under "Suppliers, open PRs": QuadratureRulesAndPeanoKernels is now on main, so it belongs with ImportanceSamplingAndVarianceReduction in the sentence that follows. "`Suggested.lean` has 42 `sorry` … and 60 definitions": the file has 42 theorems and 59 definitions (101 declarations).

## N01 — One page number in 6.3

"[BG, Lemma 3.7, (3.66), p. 174]" (line 750): the lemma and (3.66) open the page after (3.65), printed p. 175 (BG lines 1299–1313; the other eleven Bungartz–Griebel pages agree with the text).

## N02 — A formula outside a code span in 3.4

Line 448: "c_λ = 2ζ(2λ)/(2π²)^λ" stands in running text; the same line's bound is in a code span.

## Verified sound

Earlier findings (review at d3661d1), against this head:

| Earlier remark | Passage at this head | State |
|---|---|---|
| R01, negative control of 4.3 | "and also with `q₁ = 0`, `τ = 1`, `q₂ = 1` (`C₂ = 1` for `C₁ = 1`); the strong criterion (`q₁ = q₂ = 0`) fails for every `C₁` and `τ`" | repaired; recomputed `d·d⁻¹ = 1` |
| R02, interpolation Check of 6.2 | "For `u` zero on the boundary of the cube the interpolant interpolates … Without the boundary condition interpolation fails: for `u ≡ 1`" | repaired |
| R03, count versus tensor product | `encard_singularValue_completion_mapL` and the prose target "Complexity of a tensor power"; module docstring names the missing family of types | repaired |
| C01, reason in the negative control of 4.4 | "`1 + d` at `ε = 1/2` and `1 + d + C(d, 2) + C(d, 3)` … at `ε = 1/4`" | repaired; recomputed |
| C02, empty sample | "for nonempty such samples … For the empty sample they differ: here `D* = 1`" | repaired |
| C03, spectral theorem unnamed | named in 4.1 and under "From Tau Ceti" | repaired |
| C04, deferrals without a roadmap | MonteCarloMultilevelAndSDESchemes named; widths "are not targets here" | repaired |
| C05, two range lemmas | docstrings: "kept as a sanity check of the definition" | repaired |
| N01–N06 | code spans, "above", no "open roadmap", five points listed, zero-based `lam`, comment without heading | repaired |

Adversarial table:

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `localDiscrepancy`, `starDiscrepancy`, `starDiscrepancy_le_one` | `n = 0`; `s = 0`; point `0`; point `1/2`; point `1` | `sup x = 1`; `n/n − 1 = 0`; `1`; `1/2`; closed `1`, strict `1` | holds | none |
| 1.1 negative control | `s = 2`, point `(0, 1)`, `f = x` | error `−1/2`; closed boxes `−1/2`; strict boxes `+1/2` | holds | none |
| 1.2 `hlawkaZaremba` | five listed points, `f = x²y + sin(x + 2y)`; `s = 1`; `s = 0`; `n = 0`, `f ≡ 1` | both sides `−0.01038293`; `−∫ f′Δ`; `0 = 0`; `−1 ≠ 0` | holds | none |
| 1.2 `koksmaHlawka_of_contDiffOn`, `smoothVariation` | same points; `f = xyz` | `D* = 0.36` at `(0.8, 0.7)` from the left, `V = 1.96876`, `0.0104 ≤ 0.709`; `V = 7` | holds | C01 |
| 1.3 `hardyKrauseVariation_fin_one` | grid with `m = 0`; `u = {0}` | no admissible grid; `∑ |f(p_{k+1}) − f(p_k)|` | holds | none |
| 1.3 `hardyKrauseVariation_eq_smoothVariation` | `s = 0`; `f = x` on `[0,1]²` | `0 = 0`; Vitali `0`, faces `1 + 0`, smooth `1` | holds | none |
| 1.3 `koksmaHlawka` | indicator of `[1/2, 1]` with `{1/4}`, `{1/2}`; indicator of `{1}` with `{1}`; `s = 0`; `V = ∞` | `1/2 ≤ 3/4`; `1/2 = 1/2`; `1 ≤ 1·1`; `0 ≤ 0`; `D* ≥ 1/(2n)` gives `∞` | holds | none |
| 2.1 `radicalInverse`, `halton`, `hammersley` | `φ₃(3)`, `φ₃(4)`; `t₃`; reversed digits of `6`, of `1` and `2`; Hammersley `s = 1` | `1/9`, `4/9`; `(3/4, 1/9, 3/5)`; `3/4` vs `3/8`, both `1/2`; `D* = 1/n` | holds | none |
| 2.2 `IsNet`, `IsTSSequence`, `isTSSequence_vanDerCorput` | `m = t`; `s = 0`; diagonal `k/4`; block of `b^m` indices | count `b^m = b^t`; no `(t, 0)`-sequence for `b ≥ 2`; box `[0,1/2)×[1/2,1)` empty; one point per interval | holds | none |
| 2.3 four bounds | `s = 0`; Hammersley `s = 1`; net `m = t`; closed versus half-open boxes on `[0,1)^s` | `D* = 0`; `1/n ≤ C/n`; `C ≥ b^t (t log b)^{1−s}`; suprema equal | holds | none |
| 2.4 rates | composition with `koksmaHlawka` | Caf (5.25): `(log N)^d N⁻¹` times the variation | holds | none |
| 3.1 kernels, one-variable norms | `γ = 0.7`: `K(y, y)`; reproducing property of both inner products; `c = 1` | `1.1213, 1.0583, 1.1703`; `1.14, 1.21`; `⟨f, K_y⟩ = f(y)`; `2 − max` | holds | none |
| 3.2 `worstCaseError_sq_eq` | lattice `n = 7`, `z = (1, 3)`; constant kernel; `s = 0` | `0.00979453`; `1 − 2 + 1 = 0`; `c − 2c + c = 0` | holds | none |
| 3.3 `lintegral_sq_error_shift_le`, `shiftAveragedError_latticePoints_sq` | `f = 0`; `n = 0`; same lattice; `s = 1`, `z = 1` | `0 ≤ 0`; rule `0`, bound holds; criterion `0.00542482`; `γ/(6n²)` | holds | none |
| 3.4 CBC bounds | `s = 0`; `s = 1`; `λ = 1`; `λ = 1/2`; `δ = 1/2` | `0 ≤ 0`; `γ/(6n²) ≤ γ/(6φ(n))`; constant `1/6`; `tsum = 0`; `λ = 1`, `(n−1)^{−1/2} ≤ 2n^{−1/2}` | holds | N02 |
| 4.1 minimal error, optimal algorithm, complexity | `n = 0`; rank `r`; identity of dimension `r`; `ε = ⊤` | `‖S‖ = a₀`; `a_r = 0`; `n(ε) = r`, one-based reading `r + 1`; `0` | holds | none |
| 4.2 tractability notions | `2^d`; `⌈d⁵ε⁻³⌉`; `N ≡ ⊤`; `max(N, 1)` | fails for `η < log 2`; `≤ 2d⁵ε⁻³`; rejected; `≤ max(C, 1) d^q ε^{−p}` | holds | none |
| 4.3 criterion, bound, strong criterion | `λ_j = j⁻²`; ones up to `d` with `(q₁, q₂) = (1, ·), (0, 1), (0, 0)`; `S_d = 0` | `π²/6`, counts `1, 9, 33`; empty tail, `C₂ = 1`, `d − ⌈C₁⌉ + 1` unbounded; `0` | holds | none |
| 4.4 `encard_singularValue_completion_mapL` | singular values `(1, 1/2)`, `(1/2, 1/3)`; `ε < 0`; `ε = 0` | counts `2, 3, 4` at `0.3, 0.2, 0.1`, `1` at `1/3`; both `⊤`; rank product | holds | none |
| 4.4 tensor power (prose) | `ε ≥ 0`, induction step with `a_j = 0` | `ε < ∏ a` iff `ε² < ∏ a²`; zero factor contributes none | holds | none |
| 4.4 `two_pow_le_tensorComplexity` | `d = 0`; `lam j = (j+1)⁻²/2` for `j ≥ 2`, `ε = 0.9` | `1 ≥ 2⁰`; other products `≤ 1/18 < 0.81`, exactly `2^d` | holds | none |
| 4.4 `tensorComplexity_tractable_iff` | `(j+1)⁻²/2`, `ε = 0.1`; `lam = (1, 1/2, 0, …)`; `lam 1 = 0` | `7, 8, 7, 5, 1, 1, 0, 0`; `1 + d`, cubic at `1/4`; all three hold | holds | C02 |
| 5.1 `integrationComplexity` | carrier and information class | `Set.range (RKHS.eval H)` in `StrongDual ℝ H` elaborates | holds | none |
| 5.2 four characterizations | upper bound constants; `e₀`; `γ = 1`, `1/j`, `j^{−3/2}` | `2B = c² − c + 1/2`, `1/6`; `∫∫η_c = c² − c + 1/3 ≥ 1/12`, so `e₀ ≥ 1`; `s`, `≤ 1 + log s`, summable | upper bounds hold; necessity rests on unread sources | none |
| 6.1 `finrank_incrementSpace`, `enorm_surplus_le` | `d = 0`; `l = 0`, `d = 1`; `u = x²`; `x(1 − x)` | `1 = 2⁰`; `0` vs junk `1`; `−4^{−l}`; `4^{−l}` equal to the bound | holds | none |
| 6.2 dimensions | `d ≤ 4`, `n ≤ 6`; `d = 2`; `d = 3`; `n = 0`; `d = 0`; full grid `n = 0` | two formulas equal; `1, 5, 17, 49, 129`; `−n/2 + 1 − 2^{−n}`; `0 = 0`; `1` vs `2ⁿ − 1`; `0` | holds | none |
| 6.3 error bounds | BG Theorem 3.8 constants; `n = 0`; `d = 0`; energy sum | `2/8^d`, `2/12^d`, `d/(2·3^{(d−1)/2}4^{d−1})`; `1/4 ≤ 1/2`; `0 ≤ 0`; `d·2^{−n−d+1}` | holds | N01 |

- Source locators checked against the text: 24 of about 104 (BG 17, one page off by one; Caf 7); DKS (about 54), NW (19), NW01 and SW02 (7) not readable.
- Library declarations opened at the pin: `ContinuousLinearMap.singularValue` (`ApproximationNumber/Basic.lean`:77), `singularValue_eq_iInf_nnnorm_comp_orthogonal` (`MinMax.lean`:226, complete source, seminormed target), `isCompactOperator_iff_tendsto_singularValue` (`Compact.lean`:171, Hilbert target), `exists_hilbertBasis_forall_hasEigenvector` (`Spectrum.lean`:152), `integrable_kolmogorovFeature`, `norm_kernelMeanEmbedding_sub_sq` (`Kernel/MeanEmbedding.lean`:123, 186), `TensorProduct.mapL` (`InnerProductSpace/TensorProduct.lean`:603), `ContinuousLinearMap.completion` (`LinearMapCompletion.lean`:44).
- Objects searched in the pinned Mathlib and Tau Ceti: star discrepancy, radical inverse, van der Corput sequence, Hardy–Krause, Koksma–Hlawka, sparse grids, singular values of `mapL`: none present.
- Cross-roadmap citations resolved: ProbabilisticAndMetricNumberTheory §2.7 (strict cuts, empty sample `0`; also at its open revision), KernelsAndSpectralMethods §7.2 (`mmd_eq_iSup`), FiniteSamplingDiscrepancy, ImportanceSamplingAndVarianceReduction, QuadratureRulesAndPeanoKernels (main), CombinatorialDiscrepancy, MonteCarloMultilevelAndSDESchemes (open heads).
- Dependency check: `depcheck: 45 roadmaps, 387 edges, 0 problem(s)`; no UPWARD or CYCLE line; no change outside the folder.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 42 `sorry` warnings and no other; none of the 42 theorems closes with `rfl`, `simp`, `norm_num` or `infer_instance`.
- Elaborated types compared with the README for all 101 declarations: four definitions drop instance binders their bodies do not use; every theorem about them carries the binders (for example both `CompleteSpace` families in `isPolynomiallyTractable_iff_tailConstant`); nothing to change.
- The automatic checks all passed on this head.

Overlap check: read MonteCarloMultilevelAndSDESchemes, RotationDiscrepancy, ScatteredDataKernelInterpolation, LowRankRandomizedAndTensorApproximation, RegularizationOfLinearIllPosedProblems (open), KernelsAndSpectralMethods, MathematicalStatisticsNonparametric (main), also QuadratureRulesAndPeanoKernels and SNumbers; the one-dimensional star discrepancy and Koksma's inequality: ProbabilisticAndMetricNumberTheory; the supremum form of the maximum mean discrepancy: KernelsAndSpectralMethods; approximation numbers: Tau Ceti; the multidimensional star discrepancy, Koksma–Hlawka, van der Corput, Halton and Hammersley points, and sparse grids: this roadmap, to which RotationDiscrepancy and MonteCarloMultilevelAndSDESchemes leave them; nothing owned twice.

Source independence: 23 passages compared with 2 sources (BG and Caf), none shared beyond formulas; largest share DKS, about 54 of 104 locators, text and contents not readable; by the README's own page numbers the layers do not run in its order (Layer 1 pp. 165–176, Layer 2 pp. 140–146, Layer 3 pp. 179–202, Layer 5 pp. 186–190); contents compared with BG: Layer 6 is three subsections of one layer against its §3, independent.

Research link: Layers 3 and 5 state the weighted-space lattice-rule and tractability theory of Dick–Kuo–Sloan (2013), Novak–Woźniakowski (2001) and Sloan–Woźniakowski (2002); Layer 4 the linear-information tractability of Novak–Woźniakowski (2008); Layer 6 the estimates of Bungartz–Griebel (2004, read). Rests on the README's references and on BG.

## Not verifiable

- DKS (Dick–Kuo–Sloan, Acta Numerica 2013), about 54 locators in 1.1–1.3, 2.1–2.4, 3.1–3.4, 4.2, 5.1, 5.2: the DOI resolves to a publisher page that is not an open copy; two addresses on an author's site returned nothing; the only copies a search found are on third parties' pages.
- NW (Novak–Woźniakowski, EMS Tracts 6, 2008), 19 locators in 4.1–4.4, 5.1, 5.2: no legal copy found.
- NW01 and SW02 (J. Complexity 2001, 2002): paywalled; cited by locator only.
- The necessity directions of the four theorems of 5.2 for arbitrary algorithms, and the README's account of where DKS §4.7 attributes them: they rest on DKS, NW01 and SW02.

Automatic checks set aside as false positives: none.

## Source issues

- **Error** in Caf at (5.8), p. 26: the source says the variation is the integral of the full mixed derivative plus the variations of the restrictions to each face `xᵢ = 1`, recursively; it should be a sum over the faces through `(1, …, 1)`, each once (the recursion counts codimension `k` faces `k!` times); affects nothing.
- **Misprint** in BG at the proof of Lemma 3.6, p. 174: the source says the binomial coefficient counts the ways to write `i` as a sum of `d` nonnegative integers; it should be `d` positive integers; affects nothing.

## For the human reviewers

- Not tested: DKS, the source with the largest share (about 54 of 104 locators), and NW could not be read legally; wording and arrangement were compared only with BG and Caf (`TauCetiRoadmap/QuasiMonteCarloSparseGridsAndTractability/README.md`, References).
- Licence: the README (Prior formalization) names the author's lean-NASC repository (Apache-2.0 by the README). Its `NASC/MonteCarlo.lean` declares `starDiscrepancy` and `faceDerivative`, names `Suggested.lean` also uses, with different binders; the file carries no licence header.
- Scope: three of the six sources are survey articles (Acta Numerica 1998, 2004, 2013); the necessity halves of 5.2 are cited to two primary papers that are behind a paywall.
