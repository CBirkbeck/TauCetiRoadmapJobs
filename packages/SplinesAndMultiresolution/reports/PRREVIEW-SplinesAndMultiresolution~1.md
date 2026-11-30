# Review of SplinesAndMultiresolution (pull request #3317 at 17c618d)

**Verdict:** needs changes

**Summary.** Changes are needed for one reason only: a numerical value in the Check of §7.4 is wrong (0.728 where the series sums to 0.776). Every stated theorem and definition survived the adversarial pass, most of them by exact recomputation, and `Suggested.lean` elaborates with `sorry` as its only warning. There are one small correction and four format notes, none blocking. None of the five cited texts could be read legally, so no locator was checked against its source; that, and two ownership and licence facts, are left to the human reviewers.

## R01 (P2) — The Check of §7.4 gives 0.728 for the dyadic sum at τ = 1/2; the series sums to 0.776

In the first Check of §7.4 (README line 657) the sum `∑_{j ≥ 0} (2^{jα} σ_{2^j})^τ` for the `ℓ³` sequence of §7.2 is reported as `0.728, 0.760, 1.095` for `τ = 1/2, 1, 2`. A reader who recomputes the first value does not get it, and cannot tell whether the sequence, the exponent or the sum is meant differently.

With `c_k = k⁻²(1 + ln k)⁻⁴`, `α = 5/3` and `σ_n = (∑_{k>n} c_k³)^{1/3}`, the terms are `0.17462, 0.13579, 0.09602` for `j = 0, 1, 2` and decay like `0.77/(1 + j ln 2)²`. The partial sums are `0.7012` (j ≤ 19), `0.7253` (j ≤ 29), `0.7452` (j ≤ 49), `0.7605` (j ≤ 99), `0.7723` (j ≤ 399), `0.7746` (j ≤ 999), and the remaining tail is about `0.0016`: the sum is `0.776`. The value `0.728` is the partial sum near `j = 31`. Two independent evaluations of the tails (direct summation to `2·10⁵` plus an integral, and Euler–Maclaurin from `3000`) agree. The same computation reproduces the other two values (`0.760` and `1.096`) and `‖c‖_τ^τ = 1.6928`, so only the first number is affected; the conclusion of the Check (the sum stays below a multiple of `1.693`) is unchanged.

Replace `0.728` by `0.776`.

## C01 — The route of the mean value theorem in §1.3 uses the continuity of the divided difference in its nodes, which nothing supplies

In §1.3 (README lines 132–135) the case of repeated nodes is obtained "by continuity of the divided difference in the nodes", with a source locator only. For the recursive definition of §1.1 that continuity (for `f` of class `C^n`, along nondecreasing tuples) is a theorem in its own right: it is what makes the derivative branch of the definition the correct limit, and Leibniz's rule and the Peano form at repeated knots lean on the same fact. It is not a target of Layer 1, not a section of a supplier, and not a pinned declaration, so an implementer following the route meets an unplanned lemma. It does hold only on nondecreasing tuples: at the nodes `(0, 1, 0)` the definition takes the derivative branch although the nodes are not all equal.

Adding one bullet to §1.3 would close it: for `f` of class `C^n` on an open set `U`, the map `x ↦ [x₀, …, xₙ] f` is continuous on the nondecreasing tuples in `U`. The Hermite–Genocchi integral form would serve equally and gives the mean value theorem directly.

## N01 — The module docstring of `Suggested.lean` does not say which prose headline is not statable

The interpolation statement of §7.4, `A^γ_q = (E, ℓ_τ(E))_{γ/α,q}`, needs approximation spaces and real interpolation spaces, and the pinned Tau Ceti has neither (no declaration of an approximation scheme, an approximation quasi-norm or a K-functional). The docstring says only that the other headlines are "stated in prose"; naming this one and the missing carriers would tell a reader that its absence is forced, unlike the three corollaries of §§3.2, 3.3 and 4.3, which are left in prose by choice.

## N02 — Several Checks report runs that a reader cannot repeat

The Checks of §§2.2, 2.3, 2.4, 3.3 and 4.3 cite outcomes of random or tool-specific runs ("1872 random nondegenerate configurations", "Exact check (sympy)", "agreement to `10⁻¹⁵`", "Random meshes with `K = 22.2, 50.8, 3210`"). One explicit instance with its value beside each, as §3.3 already has for the negative control, would make them checkable.

## N03 — Three of the four proved theorems in `Suggested.lean` ask an implementer for nothing

`dividedDifference_zero` holds by `rfl`, `deBoorFix_zero` by `simp`, and `bSpline_natCast_one_half` computes one value; each mirrors a README Check and is already labelled as one. They would sit more naturally as proved `example`s, or in the README alone. `dividedDifference_one_eq_dslope` compares the definition with Mathlib's `dslope` and earns its place.

## N04 — §2.3 uses "Peano kernel" without a boundary to the roadmap that owns the Peano kernel theorem

QuadratureRulesAndPeanoKernels, on main, owns the Peano kernel of a quadrature rule and its theorem (its Layer 1, §1.1), with the same convention for the truncated power of degree `0`. The statement of §2.3 is a different one (the functional is a divided difference, with derivative terms at repeated knots, and the kernel is identified with the B-spline), so nothing is duplicated; a clause under "Not owned" would say so.

## Questions for the author

- §4.3 says of the constant-two bounds "The mesh ratio `K` enters only the third-derivative bound" and cites [SB, (2.4.3.3), p. 109]. As far as I recall that theorem, its displayed bound carries `K` for all four derivatives. The statement here is true without `K` (already `|f'' − s''| ≤ (3/4 + 1/8) L h²` from (2.4.3.2) and linear interpolation of `f''`, and the Hall–Meyer constants are below `2`). Does the source state the `K`-free form, or is it a sharpening read off its proof? If the latter, the sentence should say so. I could not open the book.
- §6.3 cites [C, (2.10.27), p. 106] for decay of every order `s < N(1 − ½ log₂ 3)` at each `N ≥ 1`. Is the bound stated there for each `N`, or only asymptotically in `N`? The statement itself is safe (Daubechies' two-step estimate gives the larger exponent `N − (N − 1)·½ log₂ 3`). I could not open the book.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 `dividedDifference` | nodes (0,0,1), `y³`; (0,0,0), `y²`; non-monotone (0,1,0) | 1 and 1 (README: 1, 1); (0,1,0) takes derivative branch wrongly, excluded by "nondecreasing" | sound | none |
| 1.2 explicit formula, Newton coefficient | (0,1,3), `y³`; `n = 0`; repeated (0,0) | `0 − 1/2 + 27/6 = 4`; empty product 1 gives `f(x₀)`; weights `0⁻¹ = 0` vs `f'(0) = 1` | sound; injectivity needed | none |
| 1.3 polynomial rule, mean value, Leibniz | all-equal nodes; `|y|` at (−1,0,1); (0,1), `f = g = id` | `p⁽ⁿ⁾/n! = coeff n`; dd `= 1`, `iteratedDeriv 2 = 0` everywhere; `0 + 1 = 1 = [0,1]y²` | sound | C01 (route) |
| 2.1 `bSpline`, `bSplinePoly` | hat at 1/2; uniform cubic at 3.5; knots 0,0,1; 1416 points piece vs function | `1/2`; `1/48, 23/48, 23/48, 1/48`; `1 − x`; 0 mismatches | sound | none |
| 2.2 support, positivity, smoothness | knots 0,0,0,1,2 cubic; knots 0,1,1 degree 1; multiplicity `k` interior (0,1,1,2) | piece `7x³/4 − 9x²/2 + 3x`, slope 3 vs 0; values `999/1000 → 0` at 1; value 1, continuous | sound; `μ ≤ k` needed | none |
| 2.3 dd form, derivative, Peano | knots 0,0,0,1,2,2,3,4,4,4,4,5, degrees 0–3, points `p/7`; Peano on (0,1,3), (0,½,½,2), (0,0,1,1,4) | 0 mismatches of 1944 (dd) and 1416 (derivative); `4 = 4`, `27/4 = 27/4`, `27 = 27`; `tᵢ = t_{i+n+1}` gives `f⁽ⁿ⁺¹⁾/(n+1)!` vs `0` | sound; `hne` needed | none |
| 2.4 partition of unity, Marsden, de Boor–Fix | same knots, degrees 0–3; uniform cubic on [0,1) | 0 mismatches of 616; duality `δᵢⱼ` in 1500 of 1500 cases; sum `= x³/6` (`1/48` at 1/2) | sound; sign `(−1)^ν` confirmed | none |
| 3.1 `splineSpace`, dimension | `K = 0`; cubic (1,1,1), (1,2,4); `m = n + 2`; `m = 0` | `n + 1`; 7; 11; exponent truncates to 0, dimension `n + 1` per break; pieces equal | sound | none |
| 3.2 Curry–Schoenberg | 4000 random cases, degrees 0–3, `K ≤ 3`, `mᵢ ∈ [0, n+1]`, left knots below `x₀` | membership by jets and rank `= n + 1 + ∑mᵢ` in 4000 of 4000 | sound | none |
| 3.3 Schoenberg–Whitney | 30000 random cases, degrees 0–3, knot multiplicities up to `k + 2`, half-integer sites; `N = 0`; equal sites | determinant ≠ 0 iff diagonal ≠ 0 in 30000 of 30000 (25043 invertible); empty det 1; rows equal, det 0 | sound without `t_r < t_{r+k+1}` | none |
| 4.1 existence, uniqueness | `n = 1` natural, periodic; `n = 0` complete with slope 1 | `p'' ≡ 0`, line; `p'' , p'` constant then 0, constant; `derivWithin` on a point is 0 ≠ 1 | sound; `n ≥ 1` needed | none |
| 4.2 Holladay, minimum curvature | `eʸ sin 3y`, six points of [0,2]; `n = 0`; periodic boundary term | natural `1218.1`, complete `1757.7`, `f` `1764.8`; both sides `546.6682` and `7.0568`; `0 = 0`; term cancels with `f'(a) = f'(b)` | sound | none |
| 4.3 error bounds, sharpness | `y⁴` uniform mesh; `h` larger than the mesh; `n = 0`, `h < 0` | error is `u²(h−u)²`: ratios `1/384, 0.00802, 1/12, 1/2`; bounds monotone in `h`, `K`; `0 ≤ 2Lh³ < 0` false | sound; `n ≥ 1` needed | question on the `K`-free citation |
| 5.1 `waveletAtom`, `IsOrthonormalMRA` | pinned formulas of translation and dilation; indicator of [0,1), [0,2) | `r^{−1/2} g(r⁻¹x − k)` at `r = 2^{−j}` is `2^{j/2} g(2^j x − k)`; `√2·1_{[0,1/2)}`; inner product 1 | sound | none |
| 5.2 refinement mask | Haar; normalization without `√2` | `h = (1,1)`, `∑h² = 2`; `⟨φ, φ(·−k)⟩ = ½∑ hₙh_{n−2k}`; mask `1/√2`, sum `√2` | sound | none |
| 5.3, 5.4 wavelet, bases | Haar with and without the sign | `ψ = 1_{[0,½)} − 1_{[½,1)}`; unsigned sum is `φ`; `{ψ_{j,k}}_{j≥0}` orthogonal to `φ` | sound | none |
| 6.1 Daubechies masks | `N = 0, 1, 2` | no mask (empty sum ≠ 2); `h₀ = h₁ = 1` forced; `(1+√3, 3+√3, 3−√3, 1−√3)/4`: sum 2, `∑h² = 2`, `h₀h₂ + h₁h₃ = 0`, two zeros at −1 | sound | none |
| 6.2 scaling function, wavelet support and moments | index range of `h_{1−n}`; `N = 2` moments from the mask | `n ∈ [2−2N, 1]`, support `[1−N, N]`; moments `0, 0, ∓0.2165` | sound | none |
| 6.3 Fourier decay, Hölder | `N = 1..6`; Haar | `0.2075, 0.4150, 0.6226, 0.8301, 1.0376, 1.2451`; Haar decay 1 > 0.2075; first `μ` at `N = 6` | sound (weaker than Daubechies' exponent) | question on locator |
| 6.4 Haar case | multiples `c·1_{[0,1)}`; `∫φ = 1` | all solve the equation; `φ̂(0) = 1` and the product fix `c = 1` | sound | none |
| 7.1 Temlyakov property, `Σ_N`, `σ_N`, `ℓ_τ` | `p = 0`; `Λ = ∅`; `M < 0`; `ℓᵖ`, 100 unit vectors | `0⁰ = 1` makes the property false; `0^{1/p} = 0`, `0 ≤ 0`; vacuous; `100^{1/p}` | sound | none |
| 7.2 Jackson, Bernstein | `ℓ³`, `τ = ½, 1, 2`, `N = 1, 10, 100, 1000`; equal coefficients | `0.0106, 0.1066, 0.3826`; `0.2121, 0.1389, 0.1033`; ratio 1; Hilbert exponent gives `N^{1/6}` | sound | none |
| 7.3 thresholding, lower estimate | `N = 0`; `ℓ³`, `τ = ½`, `N = 1000` | `‖f‖ ≤ C‖f‖`; `0^{1/p}·M = 0`; ratio `≈ 0.34` (README 0.33) | sound | none |
| 7.4 `ℓ_τ` as approximation space | dyadic sums for `τ = ½, 1, 2`; `τ = p = 2` | `0.776, 0.760, 1.096` against `1.6928`; README has `0.728` first; `∑ 1/(1 + j ln 2)` diverges | statement sound, Check value wrong | R01 |

- Source locators checked against the text: 0 of 83 (no cited text is legally readable; see below).
- Library declarations opened at the pins: `MeasureTheory.Measure.dilateLp` and `coeFn_dilateLp` (TauCeti/MeasureTheory/Function/Lp/Dilation.lean:106, 127), `translateLp` and `coeFn_translateLp` (TauCeti/MeasureTheory/Function/Lp/Translation.lean:108, 115), `UnconditionalSchauderBasis.exists_norm_proj_le` and `proj` (Mathlib/Analysis/Normed/Module/Bases.lean:223, 157).
- Duplication by object at the pins: no divided difference beyond `dslope`, no B-spline, spline space, cubic spline, multiresolution analysis, wavelet or `n`-term declaration in Mathlib or Tau Ceti; the Irwin–Hall files state cardinal densities only.
- Cross-roadmap citations resolved on main: 18 (ApproximationSpaces AS-A02, A03, A05, A06, A09, A13, B06; ClassicalApproximationSpaces CA-E02, E03, E07, E08; RungePhenomenonAndLebesgueConstants 1.1, 1.2; BanachSpaceTheory 3.3–3.5; MathematicalStatisticsNonparametric 5.8; ArithmeticInterpolationDeterminants 1.1).
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; every supplier is on main; nothing outside the folder is changed.
- Elaboration of `Suggested.lean`: 41 `sorry` warnings, no error, no other warning. One-tactic probe (`rfl`, `simp`, `infer_instance`): 0 of 41 closed.
- Elaborated signatures compared with the README for all 69 declarations: the only binder lost is `[CompleteSpace E]` on the four definitions of §7.1, whose bodies do not use it; every theorem keeps it. No change.
- Automatic checks: all passed.

Overlap check: read ClassicalApproximationSpaces, ApproximationSpaces, PolynomialInterpolationAndBestApproximation (main), QuadratureRulesAndPeanoKernels (main), FastAndNonequispacedFourierTransforms, ScatteredDataKernelInterpolation, GaussQuadratureErrorsAndExtrapolation, ChebyshevSeriesAndRationalApproximation, ParametricApproximationAndModelReduction (open); dyadic B-spline basis: ClassicalApproximationSpaces CA-E03, cited and not restated; Hilbert-basis `n`-term spaces: ApproximationSpaces AS-A13, cited; Peano kernel of a quadrature rule: QuadratureRulesAndPeanoKernels, a different statement (N04); centred cardinal B-spline: FastAndNonequispacedFourierTransforms, which declares it a different object; nothing else shared.

Source independence: 0 passages compared with 0 sources, because no cited text could be read; largest share DL, 20 of 83 locators (C 19, S 18, SB 16, D98 10); contents not compared with DL, whose table of contents could not be read.

Research link: Layers 5–7 supply the abstract Jackson, Bernstein and thresholding theorems that wavelet characterizations of Besov spaces and `n`-term wavelet approximation in `Lᵖ(ℝ^d)` (DeVore 1998; Cohen 2003; Temlyakov's property) rest on; rests on the README's "Downstream consumers" and "Beyond this roadmap", no source read.

## Not verifiable

- [S] Schumaker, *Spline Functions: Basic Theory* (all locators of Layers 1–3): no legal copy; the publisher's page is not open.
- [DL] DeVore–Lorentz, *Constructive Approximation* (Layers 1–3, §4.2): paywalled publisher.
- [SB] Stoer–Bulirsch, *Introduction to Numerical Analysis* (Layers 2–4, including footnote 6, p. 109): no legal copy found.
- [C] Cohen, *Numerical Analysis of Wavelet Methods* (Layers 5–7): no legal copy found.
- [D98] DeVore, *Nonlinear approximation*, Acta Numerica 1998 (Layers 5, 7): the journal page is not open; one guess at an author page returned "not found", and I did not search further.
- Hall–Meyer 1976: paywalled; the constants `5/384, 1/24, 3/8, (K + K⁻¹)/2` and the optimality of the first two were not checked against it.
- Checks not recomputed: the not-a-knot and periodic values of §4.2 (`297.8`, `208.97`, `33.2519`, `2.62`, `−2.10`), the random-mesh and sharpness values of §4.3, the numerical ranks of §§3.1–3.2, the cascade values of §6.2 other than the moments.
- Ownership against open pull requests was checked with the search over open heads for the objects named above, not by reading every open roadmap.

## Source issues

- none

## For the human reviewers

- **Not tested.** None of the five cited texts (S, DL, SB, C, D98) could be read legally; no locator, no wording and no table of contents was compared. DL has the largest share, 20 of 83 locators.
- **Scope.** ClassicalApproximationSpaces on main says in its scope that it "owns … dyadic splines and B-splines" (its README, line 734); this roadmap owns B-splines on arbitrary knots and cites CA-E03 as the dyadic instance (README lines 713–714).
- **Licence.** The README (lines 786–799) says the B-spline recurrence and several statements match the author's own repository lean-NASC (Apache-2.0, commit 609a366, `NASC/SplinesAndKernels.lean`); I did not open that repository.
