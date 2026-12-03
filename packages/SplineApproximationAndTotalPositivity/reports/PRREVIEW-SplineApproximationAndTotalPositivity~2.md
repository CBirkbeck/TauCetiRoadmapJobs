# Review of SplineApproximationAndTotalPositivity (pull request #3499 at d9ecc2a)

**Verdict:** accepted

**Summary.** Accepted: no finding. The one finding of the previous review is repaired: the modulus form of Jackson's estimate (§5.3) is now stated for `1 ≤ p ≤ ∞`, with the Steklov-mean estimate on subintervals as a new target, and I checked that route step by step and its three new Checks by hand. Every other numerical Check was recomputed in exact arithmetic and agrees, and no statement failed a degenerate case. There are two small corrections and one format note, none blocking. None of the four cited books could be read legally, so no source locator was checked against its text; that is left to the human reviewers.

## C01 — The two Mathlib declarations named for the Steklov route of §5.3 do not give the steps they are named for

An implementer who follows the *Needs* line of §5.3 (line 535) reaches for `intervalIntegral.integral_hasDerivAt_right` to differentiate `x ↦ ∫_0^1 φ(x + sσ) dσ` "almost everywhere" for `φ ∈ Lᵖ`, and for the Jensen inequality of the supplier contracts (`ConvexOn.map_sum_le`, line 745) to bound `‖∫ Δ^r_{t(σ_1+⋯+σ_r)} f dσ‖_p`. Neither fits. At the pin, `integral_hasDerivAt_right` (`Mathlib/MeasureTheory/Integral/IntervalIntegral/FundThmCalculus.lean`, line 725) assumes `ContinuousAt f b`, which an `Lᵖ` integrand does not have; the almost-everywhere statement is `IntervalIntegrable.ae_hasDerivAt_integral` (`Mathlib/MeasureTheory/Integral/IntervalIntegral/LebesgueDifferentiationThm.lean`, line 67). `ConvexOn.map_sum_le` (`Mathlib/Analysis/Convex/Jensen.lean`, line 66) is Jensen for finite sums, which is what §4.1 uses; the step in §5.3 is Jensen for a probability measure, `ConvexOn.map_integral_le` (`Mathlib/Analysis/Convex/Integral.lean`, line 196).

The mathematics of the route is right as written. The smallest change is to name `IntervalIntegrable.ae_hasDerivAt_integral` and `ConvexOn.map_integral_le` for §5.3 in the *Needs* line, in "From Mathlib" and in the `#check` lines of `Suggested.lean` (the finite-sum Jensen stays for Layer 4). The representation `g = taylorRep r a d u` can also be had without differentiating, from `∫_a^x (φ(y + s) − φ(y)) dy = ∫_x^{x+s} φ − ∫_a^{a+s} φ`; the route could say so.

## C02 — The guide to the build disagrees with the *Needs* lines in two places

"Layer 3 uses Layers 1–2" (line 84): the *Needs* lines of §§3.1–3.3 name §§1.1–1.2, §3.1, §3.2 and SplinesAndMultiresolution §§2.2, 2.4, and nothing of Layer 2; the Summary also says that knot insertion alone carries variation diminution. As written, the guide puts Layer 3 behind the positive-minor criterion and its supplier TotalNonnegativityAndBidiagonalFactorization §1.3, which it does not need. It would read "Layer 3 uses Layer 1 and SplinesAndMultiresolution §§2.2, 2.4".

"Layer 6 uses … none of the earlier layers" (lines 88–90): every statement of Layer 6 is written with `taylorRep`, which §5.1 introduces and `Suggested.lean` declares in its Layer 5 section. Either say that Layer 6 uses only the definition `taylorRep` of §5.1 (Conventions), or keep the sentence and add that exception.

## N01 — The reference list omits two places the text cites

[DL] is listed for "Chapter 5 (§§4, 6, 9–11) and Chapter 7, §7", but §5.3 cites [DL, Ch. 6, Thm 2.4]; [S] is listed without Chapter 3, but §2.2 cites [S, Remark 3.2, pp. 105–106]. The pull request's "Sources" sentence has the same two gaps.

## Earlier findings

- R01 (modulus form of Jackson only for `p = ∞`): repaired. §5.3 now states `exists_spline_eLpNorm_sub_le_intervalModulus` "For `1 ≤ p ≤ ∞` … `f ∈ Lᵖ[a, b]`", with the new target `exists_taylorRep_eLpNorm_add_le_intervalModulus`; the first bullet of "Beyond this roadmap" is gone; the Lean statements carry `MemLp f p` and `intervalModulus p`.
- C01 (dual functionals in the opening sentence): repaired. The Summary reads "the B-splines, Marsden's identity and the Schoenberg–Whitney theorem", and §4.1 says its functionals "are not the de Boor–Fix functionals of SplinesAndMultiresolution §2.4".
- C02 (Desnanot–Jacobi derived again): repaired. §2.2 cites "the Desnanot–Jacobi identity of TotalNonnegativityAndBidiagonalFactorization §1.3", with a supplier contract and a *Needs* entry; the Tau Ceti import is removed.
- N01 (Hölder misnamed): repaired ("the comparison of `Lᵖ` norms on a finite measure").
- N02 (Checks reporting random samples): repaired; the Checks are now deterministic families, which I reran (table below).
- N03 (`t k < t n` only in Lean): repaired ("The Lean form assumes `a < b`").

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 Boehm's formula (`bSpline_eq_boehm`, `insertKnot`, `boehmWeight`) | integer knots, `k=2`, `u=5/2`, `l=2`, `x=9/4`; all 84 knot lists in `{0..3}`, `k≤3`; `k=0` | weights `1,3/4,1/4,0,0`; `9/32 = 1/12 + (1/4)(19/24)`; wrong denominator `23/48`; `u=3,l=1`: `−1/4` vs `0`; 228480 cases, 0 bad | holds | none |
| 1.2 Sign changes (`signVariations_convexCombination_le`) | `c=(1,−1)`, `ω=1/2`; `ω=2`, `c=(1,1)`; all `c∈{−1,0,1}^n`, `n≤4`, `ω∈{0,1/2,1}` | `d=(1/2,0,−1/2)`: 1 vs 1; `d=(2,1,−1)`: 1 vs 0; 22143 cases, 0 bad | holds | none |
| 2.1 Nonnegative minors (`det_bSpline_collocation_nonneg`) | `ν=(0,2)`, sites `(1/2,5/2)` and reversed; `p=0`; the README's family | `1/4`; `−1/4`; empty det `1`; 291312 minors, 0 negative | holds | none |
| 2.2 Positive minors (`det_bSpline_collocation_pos_iff`) | sites `(5/2,11/4)`; equal sites `(3/2,3/2)`; `p=0`; strict sites of the family | rows `(0,1/2),(0,1/4)`, det `0`; diagonal `1/2,1/2`, det `0`; `1>0` vacuous; 150192 minors, 5835 positive, 0 iff failures | holds both directions | none |
| 3.1 Variation diminution (`signVariations_bSpline_sum_le`) | `c=(1,−1,1,−1)` on `p/4`; `c=(1,1,−1,−1)` at `1,5,2`; the family | 3 vs 3; `1/2,−1/2,1`: 2 vs 1; 30240 expansions, 0 bad | holds | C02 (guide) |
| 3.2 Strong form (`exists_strictMono_coeff_of_alternating`) | sites `1,5/2,7/2,5`; maximal and random alternations on the family, both starting signs; `q=0`, `n=0` | values `±1/2`, `N_{ι r}(τ r)=1/2,3/4,3/4,1/2`; 118248 alternations, 0 without indices; trivial | holds | none |
| 3.3 Shape preservation (`monotoneOn_bSpline_sum`) | `c=−1`, `c=1` on knots `0..6`, `k=2`; the family at `q/8`; `n≤k` | `s(0)=0, s(1/2)=−1/8`; `s(4)=1, s(5)=1/2`; 4368 cases, 0 decreases; empty interval | holds | none |
| 4.1 Coefficient bound (`abs_coeff_le_eLpNorm`) | `k=0`; `k=1`, knots `0,0,1,1`, `p=1,∞`; degenerate `N_j`; `p=∞` exponent | constant `1≤3`; ratio `≤2.5≤45`, `1≤45`; right side `0`; `h^0=1` | consistent | none |
| 4.1 Stability (`bSpline_stability`, `IsClamped`, `coeffMeasure`) | `k=0`; knots `0,1,1+ε,2`, `c=(1,1)`; hat on `0,1,3`; all B-splines of the 84 lists; `k=1,p=∞` | equality; `‖S‖₁=ε`, `‖c‖₁=1+ε/2`, ratio `201/2`; `∫N=3/2`; 1176 integrals equal `(t_{j+k+1}−t_j)/(k+1)`; `max\|c_j\|` both sides | holds | none |
| 4.2 Quasi-interpolants (`exists_quasiInterpolant`) | `k=0` means; `f=x` on `[0,1)`; `L_j f` for `f` not integrable outside the window; near-best constant | `C=1` in (ii), `2` in (iii); `1/2=1/2`; such `N_j` vanish on `I_l`; `‖Q‖≤C`, so `1+C ≤ 1+C(k+1)` | holds | none |
| 5.1 Local approximation (`taylorRep`) | `m=1,u=1`; `x²` on `[0,1]`; `x` on `[0,h]`; exponent count | `d₀+(x−a)`; `1≤2`; `h/2`; `\|I\|^{j−1}·\|I\|^{1−1/p}·\|I\|^{1/p}=\|I\|^j` | holds | none |
| 5.2 Sobolev form (`exists_spline_eLpNorm_iteratedDeriv_sub_le`) | `k=1`, `x²`, `h=1/10`; `k=0`, `j=2`; `h>b−a`; `r=k` on simple knots; `r≤j−1` | `1/400=h²/4`; `19/4`, `199/4`; Taylor polynomial gives `(b−a)^{j−r}≤h^{j−r}`; piecewise constant a.e.; `iteratedDeriv` exists on `(a,b)` | consistent | none |
| 5.3 Steklov means (`exists_taylorRep_eLpNorm_add_le_intervalModulus`) | `r=1,p=1`, step at `1/2`; `r=2,p=∞`, `\|x−1/2\|`, `t=1/20`; `t=0`; `r²t>b−a`; reach of `f` | `ω₁=t`, `t/2`, `t`; `ω₂=2t`, `4t−t/2=7t/2≤24t`; right side `0`, left `>0`; empty interval; `x+r²t≤b`; constants `r^r`, `2^r−1` | holds | C01 |
| 5.3 Modulus form (`exists_spline_eLpNorm_sub_le_intervalModulus`) | window inclusion at `h≤(b−a)/(2r(r+1))`; large `h`; `k=0` examples; order `k+2` | `(b−a)/2 ≥ rh+r²h`; `2(r+1)h'=(b−a)/r`; `ω₁=h`, error `h/2` (both); `ω₂=0`, error `1/20` | holds | none |
| 6.1 Natural splines (`IsNaturalSplineDeriv`) | `m=1`; hat with `v(1)=−3`; `v=2−s` on `[0,2]`; `n=0,1` | step function; accepted; rejected (jump at `0`); `v=0` off the site | determines object | none |
| 6.2 Minimum-norm interpolation (`naturalSpline_interpolant_isLeast`) | `m=1`, sites `0,1` in `[−1,2]`; `m=2`, one site; route formula on `m=2,3` | `1` vs `3`; all lines `0`; penalty `β²/G`, `G=1/2`, `4/9` reproduces §6.3 values | holds; `m≤n` needed | none |
| 6.3 Smoothing splines (`smoothingCriterion`, `exists_smoothingSpline`) | `m=1,λ=1`; `m=2`, weights `(1,2,1)`; `m=3`; `m=2` unit weights; `n<m`; `a=b` | `(1/3,2/3)`, `1/3`; `(4/7,4/7,2/7)`, `6/7`; `(−9/44,487/352,1011/352,731/352)`, `81/352`; `(−3/20,13/10,57/20)`; `u=0` | all Checks reproduce | none |
| 6.3 Uniqueness (`smoothingSpline_unique_iff`) | `n≥m`; `n<m`; `a=b` with `n≤1` | strictly convex in `u`, evaluation of degree `<m` injective iff `n≥m`; kernel polynomial free; unique only for `m=n=1` | iff holds both ways | none |
| 6.3 Limits (`tendsto_smoothingSpline_fitted`) | `m=1` example; `n<m` | slope `1/(1+2λ)`: `(0,1)` and `(1/2,1/2)`; fitted `=y` for all `λ` | holds | none |

- Source locators checked against the text: 0 of 75 (37 [S], 27 [DL], 6 [W], 5 [E]); none of the four books is readable legally.
- Library declarations opened at the pin: 9 (`List.signVariations`, `Matrix.IsTotallyNonneg`, `eLpNorm_le_eLpNorm_mul_rpow_measure_univ`, `ConvexOn.map_sum_le`, `ConvexOn.map_integral_le`, `integral_hasDerivAt_right`, `IntervalIntegrable.ae_hasDerivAt_integral`, `lintegral_lintegral_swap`, `integral_integral_swap`); no B-spline, knot-insertion, quasi-interpolant or smoothing-spline declaration exists in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: SplinesAndMultiresolution §§1.1–1.3, 2.1–2.4, 3.2, 3.3, 4.2 and TotalNonnegativityAndBidiagonalFactorization §1.3 at their open heads; ClassicalApproximationSpaces CA-A03, A07, A08, A09, E03, E04, PolynomialInterpolationAndBestApproximation §4.3, MathematicalStatisticsNonparametric §5.8, SobolevPolynomialApproximation Layer 4 on main. Both local copies (`bSpline`, `intervalModulus`) agree with their owners' definitions. CA-A08 gives CA-A03 only for `t ≤ (b − a)/r`; every use in §5.3 stays in that range.
- Dependency check: `depcheck: 19 roadmaps, 248 edges, 0 problem(s)`; no UPWARD or CYCLE line. Both open suppliers add new roadmaps. The pull request changes nothing outside the folder.
- Elaboration: `Suggested.lean` elaborates with 17 `sorry` warnings and nothing else. One-tactic probe (`rfl`, `simp`, `infer_instance`, `exact le_rfl`) on a copy: none of the 17 statements closes. The file has no section variables, so no declaration can lose a binder; each elaborated type was compared with its README statement.
- Headlines: the six Summary bullets are covered by the 17 Lean statements; the eight prose targets are one-step corollaries named in the module docstring.
- Pull request text: title, supplier list, counts (17 theorems, 7 definitions, 2 copies) and the ownership paragraph agree with the head (N01 for the source list).
- Automatic checks: all passed at this head.

Overlap check: read SplinesAndMultiresolution, PositiveOperatorsAndMuntzTheorems, TotalNonnegativityAndBidiagonalFactorization, OscillationMatricesAndSmallVibrations, ChebyshevSeriesAndRationalApproximation, ClassicalApproximationSpaces, ApproximationSpaces, PolynomialInterpolationAndBestApproximation; B-splines, de Boor–Fix functionals, Schoenberg–Whitney, cubic minimum curvature: SplinesAndMultiresolution (which lists variation diminution and quasi-interpolants as beyond it); moduli, Whitney, dyadic stability and Jackson: ClassicalApproximationSpaces; Desnanot–Jacobi and matrix variation diminution: TotalNonnegativityAndBidiagonalFactorization; cubic smoothing spline with unit weights: MathematicalStatisticsNonparametric §5.8, generalized here as a stated variant; nothing else shared.

Source independence: 0 passages compared with 0 sources (no text readable); largest share S, 37 of 75 locators; contents of S not opened: by the locators the README gives, Layers 1–6 correspond to the Supplement, §4.8, §4.9, §4.6, §6.4 with part of Chapter 2, and §8.2, not a run in the source's order.

Research link: Layers 2–3 are Karlin's total positivity of B-spline collocation and Schoenberg's variation diminution; Layers 4–5 de Boor's stability, de Boor–Fix quasi-interpolants and Johnen's K-functional estimate (Schumaker 2007; DeVore–Lorentz 1993); Layer 6 Kimeldorf–Wahba smoothing splines (Wahba 1990). Used by Besov spaces on arbitrary meshes and penalized regression. Rests on the README.

## Not verifiable

- Every locator into [S] Schumaker, *Spline Functions: Basic Theory*: the publisher's page is on a host with no open licence; no legal copy found.
- Every locator into [DL] DeVore–Lorentz, *Constructive Approximation*: paywalled.
- Every locator into [W] Wahba and [E] Eubank: publisher pages refused or not open; no legal copy found.
- This covers all fifteen sampled targets (1.1–6.3): theorem numbers, pages and source hypotheses were not checked against any text; the statements were checked by computation and argument (table above).
- The README's remarks on [S]: that the proof of Thm 4.41 and (4.99) give `(2m − 1) 9^{m−1}` against the printed `(2m + 1) 9^{m−1}`, and the constants `r^{r+1}`, `r^r (2^r − 1)` of Lemma 2.66.
- The contents of lean-NASC and lean-CKMA named under "Prior formalization" (not opened).

## Source issues

- none

## For the human reviewers

- **Not tested.** [S] carries 37 of the README's 75 locators and could not be read, nor could [DL], [W], [E]: wording and arrangement were compared with no source text. By the README's own locators the layers do not follow [S] in order.
- **Licence.** `bSpline` in `TauCetiRoadmap/SplineApproximationAndTotalPositivity/Suggested.lean` (line 68) copies the definition of SplinesAndMultiresolution, whose README relates its recurrence to lean-NASC; that repository was not opened.
