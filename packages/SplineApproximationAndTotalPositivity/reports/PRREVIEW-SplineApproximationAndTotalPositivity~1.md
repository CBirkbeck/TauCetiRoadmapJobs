# Review of SplineApproximationAndTotalPositivity (pull request #3499 at 0c57a94)

**Verdict:** needs changes

**Summary.** Changes are needed for one reason: the modulus form of Jackson's estimate (§5.3) is stated only for `p = ∞`, while the README itself records that the cited theorems hold for `1 ≤ p < ∞` and sets that range aside because one classical ingredient has no owner. Every other statement survived the adversarial pass: all numerical Checks were recomputed exactly and agree, and no counterexample turned up in several thousand random trials of Layers 1–3. There are two small corrections and three format notes, none blocking. None of the four cited books could be read legally here, so no source locator was verified against its text; that is recorded for the human reviewers.

## R01 (P2) — The modulus form of Jackson's estimate is stated only in the uniform norm, although the cited theorems hold for every `1 ≤ p ≤ ∞`

A reader who needs `‖f − S‖_p ≤ C ω_{k+1}(f, h)_p` on arbitrary knots for `p < ∞` (the form every consumer named under "Downstream consumers" for Layers 4–5 uses: approximation spaces and Besov spaces on arbitrary meshes) finds that the roadmap stops one step short of it, and a library built from this roadmap has the estimate for `p = ∞` only. That is a statement narrowed below its sources for the sake of the route, which the project's planning principles exclude.

The evidence is the README's own text. §5.3 (line 476) states `exists_spline_sup_sub_le_intervalModulus` for continuous `f` and `L_∞`, citing [S, Thm 6.27] "`p = ∞`" and [DL, Ch. 7, Thm 7.3]. "Beyond this roadmap" (line 718) then lists "The modulus form of §5.3 for `1 ≤ p < ∞`" under the same two locators and says its route "needs the equivalence of the K-functional of `(L_p, W^{k+1}_p)` on an interval with the modulus, which no roadmap states on an interval". I confirmed the second half: ClassicalApproximationSpaces CA-A07 proves the equivalence on `ℝ^d` and `𝕋^d` only, CA-A08 carries CA-A03, CA-A05 and CA-A06 to intervals but not CA-A07, and no other roadmap on main or in an open pull request states it. So the missing ingredient is an unowned prerequisite, and the rule for one is that it becomes a target here. The step from it to the theorem is short, and needs only one direction: for `1 ≤ p ≤ ∞`, `r ≥ 1`, `f ∈ L_p[a, b]` and `0 < t ≤ (b − a)/r` there is `g = taylorRep r a d u` with `‖f − g‖_p + t^r ‖u‖_p ≤ C(r) ω_r(f, t)_{p,[a,b]}` (Johnen's theorem; it is in the chapter of DeVore–Lorentz on K-functionals that ClassicalApproximationSpaces cites). With `r = k + 1` and `t = h`, §5.2 applied to `g` (`j = k + 1`, derivative order `0`) gives `‖f − S‖_p ≤ ‖f − g‖_p + C h^{k+1} ‖u‖_p ≤ C' ω_{k+1}(f, h)_p`; for `h > (b − a)/(k + 1)` take `t = (b − a)/(k + 1)` and use monotonicity of the modulus.

The smallest change: add that one-directional estimate on an interval as a target of Layer 5 (with its locator), state §5.3 and its Lean form for `1 ≤ p ≤ ∞` and `f ∈ L_p[a, b]` (the hypothesis `MemLp (fun x => (f x : ℂ)) p` on `[t k, t n]`, the norm and `intervalModulus` at `p`), and delete the first bullet of "Beyond this roadmap". The present Whitney route can stay as the route for `p = ∞`. The Summary bullet and the sentence comparing §5.3 with CA-E04 then no longer need the restriction to `p = ∞`.

## C01 — The opening sentence says the roadmap builds on the dual functionals of SplinesAndMultiresolution, but no layer consumes them

A reader placing the roadmap would conclude that the quasi-interpolants of Layer 4 are built from the de Boor–Fix functionals of SplinesAndMultiresolution §2.4. They are not: the supplier contract for §2.4 (line 703) lists "the partition of unity and Marsden's identity" only, and §4.1 constructs different functionals, integrals against `D^{k+1} ψ_j`, which are bounded on `Lᵖ` where the point functionals of §2.4 are not. In the first sentence of the Summary (line 4), "the B-splines, their dual functionals and the Schoenberg–Whitney theorem" would be right as "the B-splines, Marsden's identity and the Schoenberg–Whitney theorem"; a clause in §4.1 saying how its functionals differ from those of §2.4 would also help.

## C02 — The route of §2.2 derives the Desnanot–Jacobi identity again, although TotalNonnegativityAndBidiagonalFactorization §1.3 states it as a target

An implementer following §2.2 (lines 235–238) proves Desnanot–Jacobi from `Matrix.det_mul_det_submatrix_adjugate` "divided by the determinant as an identity of polynomials in the entries". That is the same derivation the open roadmap TotalNonnegativityAndBidiagonalFactorization plans for its target `desnanot_jacobi` (§1.3, over any commutative ring; its Scope: "from which 1.3 is derived by cancelling `det A` on the generic matrix"), so the library would get the same identity twice. The README names that section under "Not owned" and says it is not used. A pull request that adds a new roadmap may be a supplier: the route would cite §1.3 for the identity and keep the Tau Ceti theorem as what §1.3 rests on. If independence from that pull request is wanted, say in the route that the identity is the one of that §1.3 and is to be shared with it.

## N01 — `MeasureTheory.eLpNorm_le_eLpNorm_mul_rpow_measure_univ` is not Hölder's inequality

In "From Mathlib" (line 687) and the module docstring of `Suggested.lean` (line 35) it is named as Hölder's inequality; at the pin (`Mathlib/MeasureTheory/Function/LpSeminorm/CompareExp.lean`, line 65) it is the comparison `‖f‖_p ≤ ‖f‖_q μ(univ)^{1/p − 1/q}` for `p ≤ q`. That is what §§4.1 and 5.1 use; call it by that description.

## N02 — Checks that report a random experiment cannot be recomputed by a reader

"all 73644 cases" (§1.1), "480 positive minors" (§2.2), "the largest ratio … is `4.41`" (§4.1) depend on an unstated sample. The mathematical content is what a Check should carry (my own exact runs: 40800 instances of Boehm's identity, 4000 minors, 2500 expansions, no failure); the sample-specific figures would be better dropped or replaced by a deterministic family.

## N03 — The Lean forms of §5.2 and §5.3 assume `t k < t n`, which the prose does not mention

The excluded case `a = b` is trivially true (both norms are over a null set), so nothing is lost; one clause in §5.2 would make prose and Lean agree.

## Questions for the author

- §5.2 cites [S, Thm 6.25, Cor. 6.26] "with `σ = j`, `q = p`". If the cited theorem has two exponents `p ≤ q`, is the case `q > p` meant to be outside the roadmap, and where is that said? I could not read the text, so I do not know what the theorem states beyond what this locator implies.
- §4.1 says of [S, Thm 4.41] that "the printed constant `(2m + 1) 9^{m−1}` is used, although the proof on p. 147 gives `(2m − 1) 9^{m−1}`". Is that a discrepancy in the source that should be recorded as such? I could not read pp. 145–147. The constant used is the weaker one, so the target is not affected.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 Boehm (`bSpline_eq_boehm`) | uniform knots, `k=2`, `u=5/2`, `l=2`, `x=9/4`; `k=0`; 150 random sequences with repeated knots | weights `1,3/4,1/4,0,0`; `N₀=9/32 = 1/12 + (1/4)(19/24)`; wrong denominator `23/48`; `u=3,l=1`: `−1/4` vs `0`; 40800 cases, 0 bad | holds; both controls separate | none |
| 1.1 `insertKnot`, `boehmWeight` | `k=0`: `ω_j=1` for `j≤l`, else `0` | `N_l = N'_l + N'_{l+1}` = `[t_l,u)+[u,t_{l+1})` | determines object | none |
| 1.2 `signVariations_convexCombination_le` | `c=(1,−1)`, `ω=1/2`; `ω=2`, `c=(1,1)`; `n=0` | `d=(1/2,0,−1/2)`: 1 vs 1; `d=(2,1,−1)`: 1 vs 0; `n=0`: `d=(0)`, 0 ≤ 0 | holds; control fails as stated | none |
| 2.1 `det_bSpline_collocation_nonneg` | `ν=(0,2)`, sites `(1/2,5/2)` and reversed; `p=0`; 4000 random minors, `k≤3`, repeated knots and sites | `1/4`; `−1/4`; empty det `1`; 0 negative | holds | none |
| 2.2 `det_bSpline_collocation_pos_iff` | sites `(5/2,11/4)`; equal sites `(3/2,3/2)`; knots `0,1,1,2` site at the double knot; random | rows `(0,1/2),(0,1/4)`, det `0`, diagonal `0`; diag `1/2,1/2`, det `0`; det `1/2`; 0 failures of the iff, 237 positive | holds; strictness of sites needed | none (C02 on the route) |
| 3.1 `signVariations_bSpline_sum_le` | `c=(1,−1,1,−1)` on `p/4`; `c=(1,1,−1,−1)` at `1,5,2`; 2500 random | 3 vs 3; values `1/2,−1/2,1`: 2 vs 1; 0 failures | holds | none |
| 3.2 `exists_strictMono_coeff_of_alternating` | sites `1,5/2,7/2,5`; brute force over all index choices on 1400 alternations | values `±1/2`; `N_{ι r}(τ r)=1/2,3/4,3/4,1/2`; 0 failures | holds | none |
| 3.3 `monotoneOn_bSpline_sum` | `c=(−1,…)`, `c=(1,…)`, knots `0..6`, `k=2`; 600 random; `n ≤ k` | `s(0)=0, s(1/2)=−1/8`; `s(4)=1, s(5)=1/2`; 0 decreases on `[t k,t n)`; interval empty | holds; interval needed | none |
| 4.1 `abs_coeff_le_eLpNorm` | `k=0`; `k=1`, `p=1`, uniform; degenerate `N_j`; `p=∞` exponent | constant `1 ≤ 3`; extremal ratio `≈2.41 ≤ 45`; right side `⊤·0=0`; `h^0=1` | consistent; hypothesis `hsupp` needed | none |
| 4.1 `bSpline_stability`, `coeffMeasure` | `k=0`; knots `0,1,1+ε,2`, `c=(1,1)`; hat on `0,1,3`; constant `t` | equality, `D₀=1`; `‖S‖₁=ε`, `‖c‖₁=1+ε/2`, ratio `201/2` at `ε=1/100`; `∫N=3/2`; both sides `0` | holds; clamping needed | none |
| 4.2 `exists_quasiInterpolant` | `k=0` mean functional; (i) against (ii) on a degenerate `N_i`; constant in (iii) | `C=1` in (ii), `2` in (iii); `1+(k+1)C` in general; (i),(ii) contradict without nondegeneracy | holds; one `C` serves by taking the maximum | C01 |
| 5.1 `taylorRep`, local estimate | `m=1,u=1`; `x²` on `[0,1]`; `x` on `[0,h]` | `d₀+(x−a)`; `1 ≤ 2`; error `h/2`, not `O(h²)` | holds | N01 |
| 5.2 `exists_spline_eLpNorm_iteratedDeriv_sub_le` | `k=1`, `x²`, `h=1/10`; `k=0`, `j=2`; one interval; `h>b−a`; `r=k` at multiple knots | `1/400=h²/4`; ratio `19/4`, `199/4`; Taylor polynomial; bound weakens; piecewise derivative a.e. | consistent | N03, question |
| 5.3 `exists_spline_sup_sub_le_intervalModulus` | `k=0`, `f=\|x−1/2\|`; `f=x` with order 2; step `\|I_l\|/(k+1)` | `ω₁=h`, error `h/2`; `ω₂=0`, error `1/20`; `(2k+1)h/(k+1) < 2h` | holds as stated for `p=∞` | R01 |
| 6.1 `IsNaturalSplineDeriv` | `m=2`, sites `0,1,2`, hat with `v(1)=−3`; `v=2−s` on `[0,2]`; `n=0`; dimension count | accepted; rejected (jump at `0`); `v=0`; `(n−1)m−(n−2)(m−1)−2(m−1)=n−m` | determines object | none |
| 6.2 `naturalSpline_interpolant_isLeast` | `m=1`, sites `0,1` in `[−1,2]`; `m=2`, one site; `m=2,3` penalty constants | `∫u²=1` vs `3`; all lines give `0`; `K=9/2·q qᵀ` and `225/4·q qᵀ` | holds; `m ≤ n` needed | none |
| 6.3 `exists_smoothingSpline`, `smoothingCriterion` | `m=1` `λ=1`; `m=2` weights `(1,2,1)`, `λ=1/2`; `m=3`; `a=b`; `n<m` | `(1/3,2/3)`, `1/3`; `(4/7,4/7,2/7)`, `6/7`; `(−9/44,487/352,1011/352,731/352)`, `81/352`; trivial; `u=0` | all four Checks reproduce | none |
| 6.3 `smoothingSpline_unique_iff` | `a=b` with `n=0,1`, `m=1,2`; `n<m` | unique only for `m=n=1`; two interpolating polynomials at criterion `0` | iff holds in both directions | none |
| 6.3 `tendsto_smoothingSpline_fitted` | `m=1` example; `n<m`; comparison with MathematicalStatisticsNonparametric §5.8 | limits `(0,1)` and `(1/2,1/2)`; fitted `= y`; `(−3/20,13/10,57/20)`, hat matrix `I−(3/20)vvᵀ` | holds; agrees with the supplier's normalisation | none |

- Source locators checked against the text: 0 of 70 (33 [S], 26 [DL], 6 [W], 5 [E]); none of the four books is readable legally here.
- Library declarations opened at the pin: 5 (`TauCeti/LinearAlgebra/Matrix/Determinant/Jacobi.lean` line 54; `Mathlib/Data/List/SignVariations.lean` line 47; `Mathlib/LinearAlgebra/Matrix/Determinant/TotallyNonneg.lean` line 48; `Mathlib/MeasureTheory/Function/LpSeminorm/CompareExp.lean` line 65; `Mathlib/MeasureTheory/Integral/Prod.lean` line 481). No spline, B-spline or knot declaration exists in either pinned library.
- Cross-roadmap citations resolved: 23 (SplinesAndMultiresolution §§1.1–1.3, 2.1–2.4, 3.2, 3.3, 4.2 at its open head; ClassicalApproximationSpaces CA-A03, A08, A09, E03, E04; PolynomialInterpolationAndBestApproximation §4.3; MathematicalStatisticsNonparametric §5.8; SobolevPolynomialApproximation Layer 4; the four open neighbours). Both local copies (`bSpline`, `intervalModulus`) agree character for character with their owners.
- Dependency check: `depcheck: 34 roadmaps, 257 edges, 0 problem(s)`; no UPWARD or CYCLE line. The pull request changes nothing outside the folder.
- Elaboration: `Suggested.lean` elaborates with 16 `sorry` warnings and nothing else; the ten `#check` lines resolve. One-tactic probe (`rfl`, `simp`) on a copy: none of the 16 statements closes. Elaborated types compared with the README statements: no lost binder; the exponent of `IsNaturalSplineDeriv.smooth` elaborates as `↑m - 2` in `WithTop ℕ∞`, equal to `↑(m − 2)` by `rfl` for `m ≥ 2`.
- Headlines: the six Summary bullets are covered by the 16 Lean statements; the eight prose targets are one-step corollaries and are named in the module docstring. `taylorRep` is an exact description of `W^{m,p}[a, b]` in one variable, the device MathematicalStatisticsNonparametric §5.8 already uses, not a stand-in.
- Pull request text: title, supplier list, counts (16 theorems, 7 definitions, 2 copies), pins (Mathlib 1b1ccf4, Tau Ceti 2fd255d) agree with the head.
- Automatic checks: all passed at this head.

Overlap check: read SplinesAndMultiresolution, PositiveOperatorsAndMuntzTheorems, TotalNonnegativityAndBidiagonalFactorization, OscillationMatricesAndSmallVibrations, ChebyshevSeriesAndRationalApproximation, ClassicalApproximationSpaces, PolynomialInterpolationAndBestApproximation, ApproximationSpaces; B-splines, de Boor–Fix functionals, Schoenberg–Whitney, cubic minimum curvature: SplinesAndMultiresolution; moduli, Whitney, dyadic stability and Jackson: ClassicalApproximationSpaces; cubic smoothing spline: MathematicalStatisticsNonparametric §5.8 (generalized here, stated so); Desnanot–Jacobi: TotalNonnegativityAndBidiagonalFactorization §1.3 (C02); nothing else shared.

Source independence: 0 passages compared with 0 sources (no text readable); largest share S, 33 of 70 locators; contents of S not opened: by the section numbers the README gives, Layers 1–6 correspond to Supplement, §4.8, §4.9, §4.6, §6.4, §8.2, not a run in the source's order.

Research link: Layers 2–3 are Karlin's total positivity of B-spline collocation and Schoenberg's variation diminution, Layers 4–5 de Boor's stability and the de Boor–Fix quasi-interpolant estimates (Schumaker 2007; DeVore–Lorentz 1993), Layer 6 the Kimeldorf–Wahba smoothing splines (Wahba 1990); used by shape-preserving approximation, Besov spaces on arbitrary meshes and penalized regression. Rests on the README.

## Not verifiable

- Every locator into [S] Schumaker, *Spline Functions: Basic Theory*: the publisher's page did not answer and no open copy exists; not in the operator's local texts.
- Every locator into [DL] DeVore–Lorentz, *Constructive Approximation*: paywalled.
- Every locator into [W] Wahba and [E] Eubank: paywalled; no legal copy found.
- This covers all fifteen sampled targets (1.1–6.3): theorem numbers, pages and hypotheses were not checked against any text. The statements themselves were checked by computation and by argument (table above).
- The README's remark that the proof of [S, Thm 4.41] gives a smaller constant than the printed one.
- The commit and contents of lean-NASC and lean-CKMA named under "Prior formalization" (not opened).

## Source issues

- none

## For the human reviewers

- **Not tested.** [S] carries 33 of the README's 70 locators and could not be read, nor could [DL], [W], [E]: wording and arrangement were compared with no source text. By the README's own section numbers the layers do not follow [S] in order.
- **Licence.** `bSpline` in `TauCetiRoadmap/SplineApproximationAndTotalPositivity/Suggested.lean` (line 64) is a copy of the definition of SplinesAndMultiresolution, whose README says its recurrence is that of lean-NASC (Apache-2.0, by the same author). The repository was not opened.
