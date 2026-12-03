# Review of AsymptoticExpansions (pull request #3508 at 44509cf)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 961 changed lines since `4fb50d2`. Every added statement of 4.4a, 5.6–5.9 and 6.3–6.5 was recomputed (coefficients in exact arithmetic, the numerical Checks by quadrature), the nine new Lean statements were elaborated and probed, and the three supplier sections and the Tau Ceti declarations were opened; all of that holds. One finding remains, in the mathematics of a proof route: the Taylor remainder bound in the route of the quadratic phase (6.3) omits a constant depending on `Q` and is false as written. There are two small corrections and no format note; one fact about overlap and one untested source are left for the human reviewers.

## R01 (P2) — The remainder bound in the route of 6.3 is false without a constant depending on `Q`

An implementer who takes the route of the quadratic phase at its word will try to prove an inequality that fails. In the route of 6.3 (README line 1018) the text says that Taylor's formula for `e^{−iξᵀQ⁻¹ξ/(2λ)}` to order `k` in `1/λ` has "remainder bounded by `|ξ|^{2k} λ^{−k}/k!`". The remainder of `e^{iθ}` after `k` terms is at most `|θ|^k/k!` with `θ = −ξᵀQ⁻¹ξ/(2λ)`, so the bound is `(‖Q⁻¹‖/2)^k |ξ|^{2k} λ^{−k}/k!`, and the factor cannot be dropped when `‖Q⁻¹‖ > 2`. Instance: `m = 1`, `Q = (1/10)`, `λ = 1`, `k = 1`, `ξ = 0.1` gives `θ = −0.05` and `|e^{iθ} − 1| = 0.049995`, against the stated bound `0.01`.

The statement `isBigO_integral_fresnel_quadratic_sub` is not affected: the constant is absorbed by the `O`. The smallest change is "with remainder bounded by `(‖Q⁻¹‖/2)^k |ξ|^{2k} λ^{−k}/k!`", or "by a constant times `|ξ|^{2k} λ^{−k}`", as the route of 5.7 already says for its Taylor remainder.

## C01 — The boundary bullet on Laplace-transform foundations points at two roadmaps that are not on `main`, and the description does not say so

In "What it does not own" (README lines 2101–2106) the new bullet says that BorelSummabilityAndResurgence §4.2 states the product formula for Laplace integrals of segment convolutions and that FractionalCalculusAndMittagLeffler §1.3 states the Laplace rule of the Riemann–Liouville integral. Both sections exist and say what the bullet says (`rayLaplace_borelConv` in the first, `hasLaplace_fractionalIntegral` in the second), but both roadmaps are only in open pull requests, so after this one merges a reader of `main` who follows the two names finds no folder. The description's "No open PR is consumed" is true (neither is a supplier), but a reader of the description is not told of the two pointers. Either add one sentence to the description ("the boundary bullet of 4.4a names BorelSummabilityAndResurgence §4.2 and FractionalCalculusAndMittagLeffler §1.3, which are in open pull requests; nothing is consumed from them"), or move the two sentences into those roadmaps' own scope sections, which already cite this roadmap.

## C02 — Untouched text: the Mathlib supplier contract says the layers' Laplace integrand has "exactly" the shape of the Mathlib pull request's `laplace`, but the two differ by `neg_mul`

Carried from the previous review; the passage is unchanged and this pull request does not affect it. In `## Exact supplier contracts`, under "From Mathlib" (README lines 2276–2279), `laplace` is quoted with the integrand `Complex.exp ((−s) * t) • f t`, and the next sentence says the layers write their integrals "in exactly this shape, `∫ t in Ioi 0, cexp (−(z * t)) • q t`", so that adopting the API is "a rewrite by definition". The previous review's probe at the pins: `rfl` between the two integrals times out, `simp only [neg_mul]` closes the goal. A wording that would be right: "… in this shape up to `neg_mul`, so that adopting that API when it lands is one rewrite." This belongs in a separate pull request.

## Previous findings

- none: the previous review (of another pull request's head, with this folder as on `main`) had no finding. Its one small correction on untouched text is not repaired and is kept as C02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 4.4a Lerch (`ae_eq_of_integral_exp_mul_eq`) | `f = (1−3t)e^{−t}`, `g = 0`; indicator of `{1}`; `f = e^{t²}` | `F(s) = (s−2)/(s+1)²`: `F(2) = 0`, `F(1) = −1/4`; a.e. only; all Bochner integrals `0` without integrability | holds; Checks true; hypotheses needed | none |
| 4.4a Lerch route | image measures under `t ↦ bt`, `b > 0` | `∫ e^{−nx} dμ± = ∫ e^{−(σ+nb)t} u±(t) dt`; Tau Ceti lemma needs finite measures on `ℝ≥0`, has them | route closes | none |
| 4.4a convolution theorem | `(1, t)`; `(e^{t/2}, cos)` at `z = 1.5+0.8i`; `e^{−|t|}` without zero extension | `z⁻³ = 0.0205074504−0.2025058944i`; both sides `0.2243353023−0.2997345458i`; `3/4` against `1/4` | holds | none |
| 4.4a uniqueness on half-planes; integration | `σ′+1+n > σ′`; `f ∗ 1`, `Re z > 0` | progression inside `s > σ′`; `e^{−t Re z}` integrable, `∫e^{−zt} = 1/z` | holds | none |
| 4.4a derivatives with jumps | `1+t` on `[0,1)`, `0` after, `z = 1.5+0.8i`; `e^{−2t}(1+t)`, `z = 0`; route with `e_k` | both sides `0.4826528042−0.1507056426i`; without jump `0.1717402449+0.1694219163i`; `2e^{−2}−1 = −0.7293294335`; `λ`-terms cancel | holds | none |
| 4.4a inversion at jumps | `1_{[0,1)}` at `t = 1`, `t = 0`, `t < 0` | zero extension is of bounded variation near `t`; means `1/2`, `1/2`, `0`; supplier form matches | holds | none |
| 5.6 `criticalPointCoeff` against Hörmander's `L_j` | `ζ = −1` and `ζ = i`; factor `i^{−j}(−i/ζ)^{j+μ}(−iζ)^μ` | equals `(−ζ)^{−j}(−1)^μ`; `2ν ≥ 3μ ⇔ μ ≤ 2j` | definition is the intended operator | none |
| 5.6 coefficient Checks | quartic, `ζ = −1`; Gaussian amplitude, `ζ = i`; `m = 2` example | `1, −3/4, 105/32`; `1, −i/2, −3/8`; `2, −5/2` (exact rational arithmetic) | as stated; sign `(−1)^μ` pinned | none |
| 5.6 `hessianMatrix_spec` | `m = 0`; `x₁x₂`; `½xᵀMx` | empty determinant `1`, invertible; `[[0,1],[1,0]]`, `det = −1`; `(M+Mᵀ)/2` | four conjuncts hold; criticality used by the iff only | none |
| 5.7 Gaussian integral | `H = [[2,1],[1,2]]`, `c = 0` and `c = (1, i)`; `m = 0` | `2π/√3 = 3.6275987`; `cᵀH⁻¹c = −2i/3`; both sides `1` | holds | none |
| 5.7 quadratic model | `m = 1`, `u = e^{−x²/2}` | `√(2π/(λ+1))`: coefficients `1, −1/2, 3/8` on both sides | holds | none |
| 5.8 Morse lemma in integral form | `H = DψᵀHDψ` | `det Dψ(x₀)² = 1`, so `J(0) = 1`; Tau Ceti chart has this normal form | holds | none |
| 5.9 expansion and leading term | quartic at `λ = 400`; `m = 0`; half-line; double well at `λ = 400`; `|x|³` | `−0.741961` against `−0.741797`; `A(x₀)` both sides; half; ratio `2.0077`; second term `→ −4/λ` (`−3.94` at `10⁵`) | holds; Checks true | none |
| 6.3 quadratic phase | `Q = 1, −1, diag(1,−1)` (`m = 2`); `Q = ±1` (`m = 1`) | `2π/(1∓iλ)`, `2π/√(1+λ²)`; term `j = 1`: `2π/λ²`; `∓i/(2λ)` | statement holds | none |
| 6.3 route, Taylor remainder | `Q = (1/10)`, `λ = 1`, `k = 1`, `ξ = 0.1` | `|e^{iθ}−1| = 0.049995`; stated bound `0.01` | sentence false | R01 |
| 6.3 weighted integration by parts | `k = 0`; `S < 0`; `f = x/4`, `B = 1/4` | `C = vol K`; `C ≤ 0` forced, then contradicted by `cos(1/8)∫u > 0` | holds; `S ≥ 0` needed and present | none |
| 6.4 remainder estimate | `k′ = k + ⌈m/2⌉`; `m = 0`; `x₀ ∉ K`; factorized example at `λ = 640` | `2k′ ≤ 2k+m+1`; `A(pt)` both sides; coefficients vanish; `1, −3i/4, −265/32`; `−0.012936−0.749844i` against `−0.012939−0.75i` | holds | none |
| 6.5 parametric form | `(x−y)²/2`; `x²/2 + xy`; `(1−y)x²/2` | `xc = y`, `σ = 1`; `xc = −y`, value `−y²/2`; signature `±1` either side of `y = 1` | holds; binder scope of the iff confirmed in the elaborated type | none |
| Scope paragraph, 6.4 against PositivityOfDirichletSeriesWithKernels §8.1(c) | `m = 2n`, `k = 1` | `2k+m+1 = 2n+3` here, `2n+2` there; remainder `λ^{−n−1}` both | boundary as stated | none |

- Source locators checked against the text: DLMF §1.14(iii), 6 (1.14.20, 1.14.27, 1.14.28, 1.14.30, 1.14.31, Uniqueness), all as cited. Of the seeded sample, 4.4a, 5.6 and 5.7 lie in the change and 4.4 is affected by one sentence of 4.4a (differentiability bounds the Dini quotient: holds); the other targets are in untouched, unaffected text.
- Library declarations opened at the pins: `TauCeti/Probability/Moments/LaplaceDeterminacy.lean:94`; `TauCeti/Analysis/Calculus/Morse/Basic.lean:137`, `:178`; `Index.lean:76`, `:81`, `:128`, `:162`, `:166`; `LocalNormalForm.lean:47`; `CriticalPointContinuation.lean:60`; `TauCeti/LinearAlgebra/Matrix/Signature.lean:70`, `:74`, `:107`, `:136`, `:164`; `TauCeti/Probability/Distributions/Gaussian/Density.lean:82`, `:265`; `Transforms.lean:198`. The 44 pinned `#check`s elaborate. No Fresnel integral, stationary phase or Lerch theorem at either pin.
- Cross-roadmap citations resolved: ArithmeticDirichletSeriesPartII §0.1a, AnalyticNumberTheoryPartIII §7.3, QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups §1.3(i), PseudodifferentialOperators §3.1, PositivityOfDirichletSeriesWithKernels §§7.1, 8.1, 8.2 (all on `main`, anchors present); BorelSummabilityAndResurgence §4.2 and FractionalCalculusAndMittagLeffler §1.3 (open pull requests only: C01).
- Record: 13 layers at the merge base, 13 at the head, same titles; 0 headings and 0 Lean declarations removed; nothing changed outside the folder.
- Dependency check: `depcheck: 34 roadmaps, 261 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AsymptoticExpansions/Suggested.lean` gives 48 `sorry` warnings and nothing else. One-tactic probe (`first | rfl | simp | infer_instance`) on the 9 new theorems: none closes. Elaborated types of the 12 new declarations compared with the README: same hypotheses, no lost binder.
- Pull request text: counts agree with the head (8 imports, 44 `#check`s, 3 definitions, 9 theorems, 39 → 48 `sorry`, pins `1b1ccf4` and `2fd255d`); sections listed as edited are the ones edited; the only omission is C01.
- Prior-formalization paragraph: the cited `lean-DLMF` file at `621d29d1` was opened: no `sorry`, and it has the four results named (1.14.20, 1.14.28, 1.14.31, uniqueness for continuous functions). The Lerch statement here is not that file's.

Overlap check: read TurningPointsAndUniformAiryExpansions, PositivityOfDirichletSeriesWithKernels, BorelSummabilityAndResurgence, FractionalCalculusAndMittagLeffler, SpecialFunctionsAiry (as in the previous review), ArithmeticDirichletSeriesPartII and AnalyticNumberTheoryPartIII. Lerch's theorem and the Laplace convolution theorem for functions: stated nowhere else, owner this roadmap. `HasLaplace` and the derivative rule: ArithmeticDirichletSeriesPartII. Pointwise inversion: AnalyticNumberTheoryPartIII. Stationary phase for holomorphic phases on `ℂ^n` with phase-uniform constants: PositivityOfDirichletSeriesWithKernels §8.1; real phases on `ℝ^m` with the full expansion: this roadmap; the two statements are independent, as the scope paragraph says. The other open pull request that changes this folder merges cleanly with this one in this folder.

Source independence: changed passages only; 11 passages compared with 2 texts (DLMF §1.14(iii), 6 passages; the docstrings of the `lean-DLMF` file, 5), none shared beyond formulas; largest share in the changed passages Hörmander, 18 of 52 source mentions, text not readable; arrangement not compared, since the diff adds, removes or reorders no layer.

Research link: 5.9 and 6.3–6.5 are the Laplace and stationary-phase theorems of Wong 1989 (Ch. IX) and Hörmander 1983 (Theorems 7.7.1–7.7.6), in the form Zworski 2012 uses for semiclassical analysis; PositivityOfDirichletSeriesWithKernels §8.1 and QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups §1.3 use neighbouring forms. Rests on the README's references and those roadmaps' text.

## Not verifiable

- Hörmander, *The Analysis of Linear Partial Differential Operators I* ((3.4.1)″, Theorems 7.6.1, 7.7.1, 7.7.5, 7.7.6, Lemma 7.7.3, pages 85–222): paywalled; no legal copy. The statements were checked as mathematics, the page numbers and equation labels were not.
- Wong, *Asymptotic Approximations of Integrals* (Chapter IX, (2.7), Theorem 3, (5.2)–(5.3), Exercise 5; Chapter VIII, §10): paywalled.
- Zworski, *Semiclassical Analysis* (Theorems 3.1, 3.13, 3.16, (3.5.8), (3.5.10)): the author's page was tried and returned no file.
- Grigis–Sjöstrand (Chapter 2, (2.4)–(2.6), Proposition 2.3), Arendt–Batty–Hieber–Neubrander (Propositions 1.6.4, 1.7.2, Corollary 1.6.5, Theorem 1.7.3) and Cohen (Theorem 2.1, (2.14)): paywalled.

Automatic checks set aside as false positives: the scan for TeX-only syntax reported 19 hits on README lines 882–883, 1084–1085 and 1098–1099; all are inside fenced `text` blocks that are indented under a list item, where `^{…}` and `_{…}` are allowed.

## Source issues

- none

## For the human reviewers

- Not tested: Hörmander's volume has the largest share of the locators in the changed passages (18 of 52 mentions) and its text could not be read; the wording of 5.6–5.9 and 6.3–6.5 was not compared with it.
- Scope: after this change two roadmaps on `main` each plan a proof of Hörmander's Theorem 7.7.5: PositivityOfDirichletSeriesWithKernels §8.1(c) (its README line 744) and 6.4 here. The scope paragraph (README lines 2124–2130) states that neither contains the other.
