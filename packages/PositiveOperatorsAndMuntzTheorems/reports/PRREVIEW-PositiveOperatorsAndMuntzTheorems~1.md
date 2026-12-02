# Review of PositiveOperatorsAndMuntzTheorems (pull request #3468 at 27e08fa)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every stated result, Check value and proof-route identity was recomputed (degenerate cases, exact arithmetic for the Bernstein, Cauchy and `L²`-distance formulas) and none failed; `Suggested.lean` elaborates with 30 `sorry` warnings and nothing else, and no statement closes in one tactic. There are two small corrections and two format notes, none blocking. None of the five cited books could be read legally, so no locator, wording or table of contents was checked against a text; that, the reliance of §5.2 on Tau Ceti declarations newer than the pin, and the relation to the author's earlier formalization are left to the human reviewers.

## C01 — The Gram-determinant input of §5.2 is named by directory only, and at the pinned Tau Ceti that directory does not contain it

A reader who opens the pinned library to find the distance formula that the route of 5.2 "consumes, not restates" finds nothing, and cannot tell which declaration is meant. In *Scope and ownership* (README lines 710–714) the results are given as "Tau Ceti `TauCeti/Analysis/InnerProductSpace/Gram/`"; at the pinned revision that directory holds `Factor.lean`, `Fischer.lean`, `Hadamard.lean`, `Perturbation.lean` and `Rigidity.lean`, none of which states the determinant of a completed family or the inverse Gram matrix as reciprocal squared distances. The supplier contracts (lines 767–768) do say the results are after the pin, and on Tau Ceti's main branch they exist: `Matrix.det_gram_sumElim_eq_mul_det_gram_starProjection` in `TauCeti/Analysis/InnerProductSpace/Gram/Projection.lean` and `gram_inv_apply_self_eq_inv_infDist_sq` in `TauCeti/Analysis/InnerProductSpace/Gram/Distance.lean`.

The smallest change: name these two declarations with their files in the Scope bullet and in the *Needs* line of 5.2 (lines 521–523), and say in the Scope bullet, as the contracts already do, that they are newer than the pin.

## C02 — The remark that PolynomialInterpolationAndBestApproximation §5.3 "can be proved from 1.4" points supply in the wrong direction

In *Scope and ownership* (lines 717–719) the text says of the supplier's Popoviciu rate that "that section can be proved from 1.4 rather than built independently". Section 1.4 here consumes §5.1 of that roadmap, and that roadmap's §5.3 has its own route (Cauchy–Schwarz and the variance of the Bernstein weights); a reader who followed the remark would make the supplier depend on its consumer. The mathematics of the remark is right (`5/4 < 3/2`, and 1.4 with `δ = 1/√n` gives `(1 + x(1 − x)) ω(f, 1/√n)`). It would be enough to say that the instance of 1.4 is sharper than the rate of §5.3, without proposing a route for the other roadmap.

## N01 — The prose targets are called "headlines of the same standing"

README lines 50–52 and the module docstring of `Suggested.lean` (lines 11–17) call the prose targets (the norm of a positive map, Korovkin on compact subsets of `ℝᵈ`, the tail bound, the Taylor expansion, the pointwise forms, the localization principle) "headlines"; they are corollaries or auxiliary forms of the stated theorems. Calling them "targets" would avoid the reading that statable headlines were left out of the Lean file.

## N02 — Provenance bookkeeping in *Prior formalization* and a process phrase in a heading

The sentence on "the entries 47.13–47.18 of its synopsis file" (README lines 806–809) refers to numbering in an outside file a reader of this roadmap cannot interpret, and the heading "Beyond this roadmap (a roadmap for a roadmap; do not implement)" carries an instruction, not a description. Dropping the entry numbers and the parenthesis would lose nothing.

## Questions for the author

- In 2.3, the pointwise target (README lines 273–276) does not say whether `x₀` is interior or may be an endpoint, and it rests on the claim that the proof of DeVore–Lorentz, Theorem 2.1 (ii) uses continuity away from `x₀` only through the tail bound. I could not read that proof. Note that the route written for the uniform form does not adapt: with only `f⁽ᵏ⁾(x₀)` existing, the mean-value step gives `Δₕᵏ f(ν/n)/hᵏ = f⁽ᵏ⁾(x₀) + o(n |ν/n − x₀| + 1)`, and `n ∑ᵥ |ν/n − x₀| bₙ₋ₖ,ᵥ(x₀)` is of order `√n`. Is the intended route the Taylor expansion at `x₀` with the derivatives of the basis polynomials, and is `x₀ ∈ (0, 1)` meant?
- In 1.4 the estimate with `L1(x) + δ⁻² L((t − x)²)(x)` is described as a variant of the Shisha–Mond estimate, which is said to carry the Cauchy–Schwarz factor. Is the `δ⁻²` form not the one of Shisha and Mond's paper itself? I could not read the paper; if it is, the attribution sentence should say so.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `abs_apply_le_apply_abs`, `norm_apply_le` | `X` or `Y` empty; `f = 1`; route `−L|f| ≤ Lf ≤ L|f|`, `|f| ≤ ‖f‖·1` | Empty spaces: both norms 0. `f = 1`: equality `‖L1‖ = ‖L1‖·1`. | holds | none |
| 1.2 `tendsto_of_forall_tendsto_test` | one-point `X` with empty family, `Lₙ = 0`; empty `ι` on two points; filter `⊥`; non-Hausdorff `X` | One point: hypotheses hold, `Lₙ1 = 0 ≠ 1`, excluded by `Nontrivial`. Empty `ι`: `P = 0` off diagonal, vacuous. `P` continuous with zero set the diagonal forces T2. | holds | none |
| 1.3 interval and circle | `a > b`, `a = b`; `L f = (1−x)f(0) + x f(1)`; `Pᵧ = 1 − cos(x − y)` | `a ≥ b`: both sides reduce to `Lₙ1 → 1`. Interpolation map: `L x² = x ≠ x²`. `1 − cos θ = 0` only at `θ = 0` in `Real.Angle`. | holds | none |
| 1.4 `abs_apply_sub_le` | `δ = 0`; Bernstein, `f = |x − 1/2|`, `n = 1, 4`; step `1 + λ ≤ 1 + λ²` for `λ ≥ 1` | `δ = 0`: right side 0, left `1/2`. `n = 1`: `1/2 ≤ 5/8`. `n = 4`: `B₄f(1/2) = 3/16 ≤ 5/8`. | holds | none |
| 2.1 moments, recurrence, growth | `n = 0..5`, `s = 0..6` exactly; `n = 0` | Recurrence identity zero in all 30 cases. `T₅,₄(1/2) = 65/16`, `T₅,₃(1/4) = 15/32`. `T₀,ₛ = 0ˢ`, bound `A·0^⌊s/2⌋` consistent. | holds | none |
| 2.2 derivative formula, degrees | `n = 0..5`, `k = 0..6`, three `f` (cubic, `|t − 1/3|`, `t⁵`); quartic `p`, `n = 0..6` | Both sides equal in all 126 cases, zero for `k > n`. Degrees of `Bₙp`: `0,1,2,3,4,4,4`. `Bₙx³` formula exact for `n = 1..6`. | holds | none |
| 2.3 simultaneous approximation | `k = 0`; `n·descFactorial/nᵏ`; node shift | `k = 0` is Mathlib's theorem. `n(n−1)⋯(n−k+1)/nᵏ → 1`; `|ξ − ν/(n−k)| ≤ 2k/n`. | holds | none |
| 3.1 monotone, strictly monotone, convex | `n = 0`, `n = 1`; `f = x` | `B₀f` constant: monotone and convex, not strictly monotone (hypothesis `n ≥ 1`). `B₁f` affine. | holds | none |
| 3.2 variation and zeros | `f = |x − 1/2|`, `n = 2`; `f = (x − 1/3)(x − 2/3)`, `n = 3`; all grid values 0 | Variation `1/2 ≤ 1`. `B₃f = (2/9)(3x² − 3x + 1)`, discriminant `−3`, 0 roots, 0 sign changes. Zero polynomial: `roots = 0`. | holds | none |
| 3.3 Averbach, monotone decrease | `n = 1..5`, three `f` exactly; `n = 0`, `f = x`; `f = x²` | Identity exact in 15 cases. `n = 0`: left `−x`, right 0. `x²`: both sides `X/(n(n+1))`. | holds | none |
| 4.1 Voronovskaya | `f = x², x³`; endpoints; `f = exp(t⁻²)` | `x²`: `n(Bₙf − f) = x(1−x)` constant. `x³`: limit `3x·x(1−x)`. Unbounded `f`: term `n e^{n²} 2⁻ⁿ → ∞`. | holds | none |
| 4.2 Videnskij | `f = x⁴`, `n = 1`, `x = 1/2`; `n = 0`; constant of the route on a grid | Left `|7/16 − 3/8| = 1/16`, right 3. `n = 0`: left `1/4`, right 0. `1/2 + 3X/4 + (1 − 6X)/(4n) ≤ 3/4`. | holds | none |
| 4.3 converse and saturation | `a ≥ b`; `f = −x²`; parabola `Q`; affine `f` | Empty or one-point interval convex. `n(BₙQ − Q)(z) = −ε z(1−z) < 0` exactly. Affine: defect 0 for `n ≥ 1`. | holds | none |
| 5.1 `det_cauchy` | `n = 0, 1`; `2×2`, Hilbert `3×3`, a `4×4` rational case; `a = (0,1), b = (0,−1)` | `1 = 1`; `1/12`; `1/2160`; `57/6878300` both sides. Zero denominator: left 1, right 0. | holds | none |
| 5.2 `iInf_integral_sq_rpow_sub_sum` | Gram ratio against the product for `q = 1/2, 3`, `λ = (0,1,2)`; negative exponents; `n = 0`; `λ = (0,0)` | `1/2450`, `1/2800`, `162/3025` both sides; `n = 0`: `1/(2q+1)`; repeated exponent: `1/12` against `1/48`. Parses as `(⨅ …) = …`. | holds | C01 |
| 5.3 `L²` Müntz | `λₖ = k`, `k²`, `−1/2 + 2⁻ᵏ`; product rewriting | Series diverges, converges, converges (`∑ 2^{1−k}/(4^{1−k}+1)`). Factors `1 − (2m+1)/(m+λ+1)` and `1 − (2λ+1)/(m+λ+1)` agree. | holds | none |
| 6.1 Golitschek | `q = 1/2, 3` with `λ = (1,2)`; `q = 0`; `q = λₖ`; `λ = (1,1,1)` | `Q₂ = √x + x²/2 − 3x/2`, norm `0.174 ≤ 3/8`; `x(1−x)²`, `4/27 ≤ 1`; `q = 0`: error 1 = bound. Repeats: `0.207 > 1/8`. | holds | none |
| 6.2 Müntz–Szász | `λₖ = k+1`, `2ᵏ`, `2⁻ᵏ`, `1 + 1/(k+1)`; three inequalities for `λ ≥ 1` | Inequalities hold on 2331 rationals in `[1, 1000)`. Products for `q = 3`: `1.3125, 16.40, 6260, 2.38·10⁹`. | holds | none |
| 6.3 `Lᵖ` Müntz | one zero exponent; `λₖ = 2⁻ᵏ`; `p = ∞`; comparison with the full condition `(λ + 1/p)/((λ + 1/p)² + 1)` | Zero exponent adds one finite term. Terms `≍ 1/λ` for `λ ≥ δ`; for `λ → 0` both series diverge. | holds | none |
| 6.4 Clarkson–Erdős | `λ₀ = 0`; `λₖ = k²`, `f = x²`; converse direction | `1/0 = 0` keeps summability; `x⁰ = 1`. `x²` excluded by uniqueness of coefficients. `f(θx)` is a uniform limit of partial sums. | holds | none |

- Source locators checked against the text: 0 of the 15 sampled targets (no cited text is legally readable; see below).
- Library declarations opened at the pin: `PositiveLinearMap` (`Mathlib/Algebra/Order/Module/PositiveLinearMap.lean`, lines 50–206), `PositiveLinearMap.exists_norm_apply_le` (`Mathlib/Analysis/CStarAlgebra/PositiveLinearMap.lean:63`, complex C⋆-algebras only, not a match for 1.1), `Matrix.det_gram_mul_det_gram_sumElim_le` (`TauCeti/Analysis/InnerProductSpace/Gram/Fischer.lean:64`); the 47 `#check` lines of `Suggested.lean` all resolve. No Cauchy determinant, Korovkin, Voronovskaya, Müntz or modulus-of-continuity declaration exists in either pinned library.
- Cross-roadmap citations resolved on main: 7 (PolynomialInterpolationAndBestApproximation §§5.1, 5.2, 5.3; RungePhenomenonAndLebesgueConstants §§2.1, 2.5; ToeplitzOperators §1.2; HankelFormsAndRealMomentProblems §3.3). The local `modulusOfContinuity` is character for character the definition of PolynomialInterpolationAndBestApproximation `Suggested.lean` line 162.
- Dependency check: `depcheck: 1 roadmaps, 0 edges, 0 problem(s)`; no UPWARD or CYCLE line. Both named suppliers are on main. Nothing changes outside the roadmap folder.
- Automatic checks: all passed at this head. Elaboration: 0 errors, 30 `sorry` warnings, no other warning.
- One-tactic probe (`simp`, `rfl`, `exact?`, `simp` with the definitions unfolded) on a copy: 0 of 30 theorems close.
- Elaborated types of all 33 declarations compared with the README statements: no binder lost, no difference in generality; nothing changed.
- Overlap check: read ChebyshevSeriesAndRationalApproximation, SplinesAndMultiresolution, GaussQuadratureErrorsAndExtrapolation, PolynomialInterpolationAndBestApproximation, HankelFormsAndRealMomentProblems, HardyHilbertAndCarlemanInequalities; the modulus of continuity is shared and owned by PolynomialInterpolationAndBestApproximation §5.1 (cited here, with a local copy to state 1.4 and 4.2); nothing else shared.

Source independence: 0 passages compared with 0 sources (no text readable); largest share devore-lorentz, 48 of 73 source citations in the layers; its contents could not be opened. By the README's own locators, Layers 3 and 4 each draw on Chapter 10 §§3–5 crosswise and Layers 5–6 interleave Borwein–Erdélyi §4.2 with Chapter 11 §§5–6, so no layer run maps one to one.

Research link: the Müntz layers are the base cases of the full Müntz theorems in `C[0, 1]` and `Lᵖ[0, 1]` (Borwein and Erdélyi, 1995, Theorems 4.2.1–4.2.4) and Layer 4 of higher-order Voronovskaya expansions (Gupta and Tachev, 2017) and Ditzian–Totik characterizations; rests on the README's "Beyond this roadmap" section, not on a text read.

## Not verifiable

- DeVore–Lorentz, *Constructive Approximation* (1993): paywalled Springer book, no legal copy found; all its locators (Chapters 1, 10, 11) unchecked.
- Borwein–Erdélyi, *Polynomials and Polynomial Inequalities* (1995): paywalled; §4.1 E.3–E.4 and §4.2 locators unchecked.
- de Villiers, *Mathematics of Approximation* (2012): publisher page paywalled; Chapter 3 locators unchecked.
- Gupta–Tachev (2017), Theorems 4.1–4.2: paywalled; the constant of 4.2 was instead rederived from the README's route.
- Tikhomirov, *Approximation Theory* in *Analysis II* (1990): no legal source found; locators unchecked.
- The claims about what the proofs of DeVore–Lorentz, Theorem 2.1 (ii) and (3.3) use (2.3 and 4.1, prose targets): not checkable without the text.

## Source issues

- none

## For the human reviewers

- **Not tested.** The source with the largest share of locators, DeVore–Lorentz (48 of 73 citations in the layers), and the other four books could not be read legally: wording and arrangement were not compared with any text.
- **Licence.** README "Prior formalization" names lean-CKMA (the author's project, Apache 2.0, commit f2c08ab) as the starting point for §1.3, §§5.2 and 6.2; the Lean statements were not compared with that repository.
- **Pin.** The route of §5.2 uses Tau Ceti declarations added after the pinned revision (`Gram/Projection.lean`, `Gram/Distance.lean` on main); README lines 767–768 say so. Whether a roadmap may rely on library content newer than its pin is yours to decide.
