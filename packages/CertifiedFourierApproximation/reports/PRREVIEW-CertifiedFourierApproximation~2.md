# Review of CertifiedFourierApproximation (pull request #4975 at c0b5d9b)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every bound of Layers 1–3 and all four statements of `Suggested.lean` were recomputed on instances and hold, the three findings of the previous review are repaired, and the file elaborates with `sorry` as its only warning. There are five small corrections and two format notes, none blocking. One question of scope is left to the human reviewers.

## C01 — The module docstring of `Suggested.lean` says the file has not been elaborated, and it has

"All proofs are `sorry`; this draft has not been elaborated (UNRUN)" (module docstring, line 11) tells an implementer that the signatures may not typecheck. At this head the file elaborates against the pinned Mathlib and Tau Ceti with the four `sorry` warnings and nothing else. Delete the clause after the semicolon.

## C02 — 3.2 states the enclosure for a complex system, and `coefficient_enclosure_of_approximate_system` is stated over any normed field

The README says "For a square complex system let an exact vector c satisfy Ac=b" (3.2, line 182), while the Lean statement takes `[NormedField 𝕜]`. The general form is true (the two perturbation bounds are the triangle inequality and submultiplicativity of the row-sum norm, and `Matrix.norm_sub_le_of_norm_one_sub_mul_lt_one` needs only a seminormed ring), so nothing is wrong; but a reader cannot tell which generality is the target. One sentence in 3.2 would settle it: "the same statement holds over every normed field, and is stated so in `Suggested.lean`; ℂ is the case used here".

## C03 — The nonnegativity hypotheses of two Lean statements follow from the others

In `coefficient_enclosure_of_approximate_system` each of `ha0`, `hβ0`, `hη0`, `hδ0`, `hσ0` is implied by the bound beside it (`0 ≤ ‖A − A₀‖ ≤ a`, and so on), and in both disk statements `hM0` follows from `hM`, since the sphere of radius `ρ > 0` is nonempty. A consumer must supply six proofs that carry no information. They can be dropped; if they are kept to mirror the README's "nonnegative bounds", a word in the docstring saying they are redundant is enough.

## C04 — DLMF (1.9.31) is cited for the identification of the Taylor series with H, and it is Cauchy's formula for derivatives

"Taylor/Cauchy interfaces identify the series with H inside the disk (DLMF (1.9.31))" (Conventions, line 24). Equation (1.9.31) is the contour-integral formula for `f⁽ⁿ⁾(z₀)`; it is the source of the estimate `|a_n| ≤ Mρ^(−n)` one sentence earlier, not of the expansion. Move the locator to the coefficient estimate, and cite for the expansion the place in DLMF that states Taylor's theorem (or Mathlib's `DifferentiableOn.hasFPowerSeriesOnBall`, which the References already name).

## C05 — The supplier table gives IntervalArithmeticAndVerifiedEnclosures §5.1 a generality that section does not state

The row says "For square matrices over a normed field in an induced norm". §5.1 of that roadmap states the residual bound for `A, R` in `E →L[ℝ] E` on a finite-dimensional real normed space, and then for matrices in the largest-row-sum norm; the normed-field form is that of the pinned Tau Ceti theorem `Matrix.det_ne_zero_and_norm_inv_mulVec_sub_le`, which 3.2 already cites by name. Describe the row as §5.1 states it, and attribute the normed-field form to the Tau Ceti declaration.

## N01 — The closing paragraphs of the README describe the pull request, not the mathematics

"Hosted validation must be reported at the exact changed head" and "Native source references use the actual PR dependency …" (lines 323–330) will be meaningless after the merge; and the link to FastAndNonequispacedFourierTransforms §5.1 points at one commit of this repository, where naming the roadmap and section (as 2.1 does) stays valid.

## N02 — The Check of 1.1 is a caution rather than a test

It computes nothing. One that could fail: for `g(x) = e(x/w)` the coefficient `c_1` is `1`, so the bound `|c_n| ≤ B` with `B = 1` is attained, and the opposite sign convention in the exponent would give `c_1 = 0`.

## Earlier findings

- R01 (alias identity not cited from its owner): repaired. 2.1 now reads "Consume FastAndNonequispacedFourierTransforms §5.1's owned `hasSum_sampleDFT_and_norm_sub_le`" and keeps only the geometric bound; the supplier table has the row.
- R02 (sup bound and realification restated): repaired. 1.1: "directly consume the already native `TauCeti.norm_fourierCoeffOn_le`; do not prove it again"; 3.1: "Use the native `Matrix.realify`".
- R03 (no `Suggested.lean`): repaired. Four headline statements, elaborated here.
- C01–C08 and N01–N04 of the previous review: all applied (Parseval dropped from the needs of 2.1; the two consumer rows marked as context; direct complex enclosure without `√2`; the two Mathlib lemmas of 3.3 named; `DiffContOnCl` hypothesis; `4 ∣ k` attributed to one declaration only; no undefined "checker"; `η < 1` attached to the enclosure only; names, locators and summary).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 `L¹` and a.e. bounds | `g = e(x/w)`, `n = 1`; `g = 1`, `n = 0` | `c_1 = 1 ≤ w⁻¹∫|g| = 1`; `c_0 = 1 ≤ 1` | holds, sharp | N02 |
| 1.2 / `norm_sub_taylor_partialSum_le` | `H = 1/(1−q)`, `ρ = 1/2`, `M = 2`, `r = 1/4`; `N = 0`; `N = 1`; `r = 0` | bound `4·2^(−N)`, exact tail `(4/3)·4^(−N)`; `N = 1`: `1/3 ≤ 2`; `N = 0`: `|H| ≤ M ≤ M/(1−t)`; `r = 0, N ≥ 1`: `0 ≤ 0` | holds | C03 |
| 1.2 differentiated remainder | `N = 1`, `t = 1/2` | `Σ_{n≥1} n t^(n−1) = 4`; formula `1/(1/2) + (1/2)/(1/4) = 4` | holds, equality | none |
| 1.3 shifted tail | `α = 1`, `α = −1` on `y₀ ≤ y ≤ y₁` | sup of `e^(−2παy/w)` at `y₀` for `α ≥ 0`, at `y₁` for `α < 0`; both equal `Cα` | holds | none |
| 2.1 / `norm_normalizedDFT_sub_taylorCoeff_le` | `H = 1/(1−q)`, `ρ = 1/2`, `r = 1/4`: `N = 2, k = 1`; `N = 1, k = 0`; `H = q^N, k = 0` | `d_1 = 4/15`, `a_1 r = 1/4`, error `1/60 ≤ 1/3`; `N = 1`: error `1/3 ≤ 2`; `q^N`: `d_0 = r^N`, bound `M(r/ρ)^N/(1−(r/ρ)^N) ≥ r^N` | holds | C03 |
| 2.1 normalization against the supplier | `sampleDFT N f k` of §5.1 with `f(x) = H(r e^{ix})` | both are `N⁻¹ · ZMod.dft (j ↦ H(r e^{2πi j/N})) k`, negative exponent | agree | none |
| 2.2 perturbed samples | `ε_j = ε` | `|d̃_k − d_k| ≤ ε`; `r^(−k)` multiplies both terms; needs `r > 0`, which 2.1 has | holds | none |
| 2.3 demodulation | `τ_j = wj/N + iy` | `e(τ_j/w) = r ζ^j`, `|e(−ατ_j/w)| = e^(2παy/w)`; the stated bound is an equality | holds | none |
| 3.1 / `norm_le_realify_norm_le_sqrt_two_mul` | `A = [1+i]`; `A = [1]`; empty index | `√2 ≤ 2 ≤ √2·√2`; `1 ≤ 1 ≤ √2`; `0 ≤ 0 ≤ 0` | holds, sharp | none |
| 3.1 vector comparison | `v = (1+i)` | `|vᴿ| = 1 ≤ √2 ≤ √2·1` | holds, sharp | none |
| 3.2 / `coefficient_enclosure_of_approximate_system` | `A = A₀ = R = 1`, `b = b₀ = c = 1`, `c₀ = 0`; empty index; `A = 0` | `η = 0`, `δ = 1`, `|c − c₀| = 1 ≤ 1`; empty: `0 ≤ δ/(1−η)`; `A = 0`: `|I| = 1`, so `η ≥ 1` | holds | C02, C03 |
| 3.2 perturbation bounds | general | `|I−RA| ≤ |I−RA₀| + |R||A−A₀|`; `R(b−Ac̃) = R(b₀−A₀c̃) + R(b−b₀) − R(A−A₀)c̃` | hold without `η < 1` | none |
| 3.3 injectivity from contraction | `Sv = 0` | `|v| ≤ η|v|`, `η < 1`, so `v = 0` | holds | none |
| Conventions, Cauchy estimate | `H = 1/(1−q)`, `ρ = 1/2` | `a_n = 1 ≤ Mρ^(−n) = 2·2ⁿ` | holds | C04 |
| Checks on `E₄`, `Δ` | first terms | `1 + 240q + 2160q²`; `q − 24q² + 252q³`; `4 ∣ k` only in `existsUnique_finsupp_E₄_discriminant` | hold | none |

- Source locators checked against the text: 4 (DLMF §1.8(i), equation (1.8.4), DLMF §1.8 text line 212; DLMF (1.9.31), DLMF §1.9 text line 1343; DLMF (1.9.48), line 1993; Rump Theorem 10.2, Rump 2010 author's copy line 2057, file page 53 of an article beginning on p. 287, so printed p. 339).
- Library declarations opened at the pins: 17 (Mathlib `Complex.norm_iteratedDeriv_le_of_forall_mem_sphere_norm_le`, `AddCircle.fourierCoeffOn_eq_integral`, `ZMod.dft_apply`, `DifferentiableOn.hasFPowerSeriesOnBall`, `DifferentiableOn.circleIntegral_one_div_sub_center_pow_smul`, four `Complex` norm lemmas, `FiniteDimensional.of_injective`, `LinearMap.finrank_le_finrank_of_injective`; Tau Ceti `TauCeti.norm_fourierCoeffOn_le`, `Matrix.realify`, `Matrix.dotProduct_realify_mulVec`, the two residual theorems of `Analysis/Matrix/ApproximateInverse.lean`, the two `DiffContOnCl` boundary-coefficient theorems, the two `ModularForm` declarations of `LevelOne/E4Discriminant.lean`).
- Cross-roadmap citations resolved on main: 5 (FastAndNonequispacedFourierTransforms §5.1 with `hasSum_sampleDFT_and_norm_sub_le` and `sampleDFT`; SamplingAndDiscreteFourierAnalysis Conventions; IntervalArithmeticAndVerifiedEnclosures §5.1; QSeriesPartitionsAndMockModularForms §§8.1, 8.4a; ModularFormsPartII §7.3).
- Dependency check: `depcheck: 34 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: `Suggested.lean` elaborates, four `sorry` warnings only; no `set_option`, no sorried data, no definitions. The four elaborated types were compared with the README statements: no binder lost; 3.2 differs in generality only (C02).
- One-tactic probe: none of the four statements closes by `simp`, `rfl`, `aesop` or one library lemma; no padding. Duplication by object: no Taylor-tail, realification-norm or geometric alias bound in the pinned libraries (Mathlib's `HasFPowerSeriesOnBall.uniform_geometric_approx` is existential in its constants, a weaker statement).
- Downstream use: tail bound of 1.2 (summary; consumed by CertifiedModularFunctionComputation), 6 clauses: `H` → `DiffContOnCl`; `a_n` → `iteratedDeriv`; `M` on the circle → hypothesis; `r < ρ` → hypothesis; partial sum → `Finset.range`; bound → 1.2. Coefficient extraction of 2.1–2.2, 5 clauses: samples → 2.1; normalized DFT → Mathlib `ZMod.dft`; alias identity → FastAndNonequispacedFourierTransforms §5.1; boundary coefficients → Tau Ceti `DiffContOnCl` theorems; geometric bound and perturbation → 2.1, 2.2.
- Downstream use: enclosure of 3.2, 5 clauses: `Ac = b` → hypothesis; five bounds → hypotheses; `η`, `δ` → 3.2; residual theorem → `Matrix.norm_sub_le_of_norm_one_sub_mul_lt_one`; norms → `Matrix.Norms.Operator` and the sup norm on `n → 𝕜`. All three statements are in `Suggested.lean`.

Overlap check: read CertifiedModularFunctionComputation, ExponentialRieszBasesAndKadec, ModularCovariantDifferentialEquations, FastAndNonequispacedFourierTransforms, IntervalArithmeticAndVerifiedEnclosures, SamplingAndDiscreteFourierAnalysis; the aliasing identity is owned by FastAndNonequispacedFourierTransforms §5.1 and the residual theorem by IntervalArithmeticAndVerifiedEnclosures §5.1, both cited here; CertifiedModularFunctionComputation consumes §§1.1, 2.1–2.3, 3.1–3.2 of this roadmap and owns nothing of it (its text still credits this roadmap with finite orthogonality, which this roadmap leaves to Mathlib: a matter for that pull request); nothing else shared.

Source independence: 6 passages compared with 3 sources (DLMF §1.8, DLMF §1.9, Rump 2010), none shared; largest share DLMF, 3 of 5 locators; contents compared with DLMF Chapter 1 §§1.8–1.9: independent.

Research link: Layer 3 is a conditional form of the residual enclosure of Rump 2010, Theorem 10.2; Layers 1–2 give the tail and sampling bounds that the open roadmap CertifiedModularFunctionComputation uses for certified Fourier collocation of modular functions. Rests on the README's references and that roadmap's text.

## Not verifiable

- Serre, *A Course in Arithmetic*, Chapter VII §3.2: no legal copy; the locator agrees with the docstring of the Tau Ceti file it is cited from, and no target rests on it.
- The place in DLMF that states Taylor's theorem for analytic functions (for C04): the page fetched held no text, so the report names no equation number.
- The description's statement that hosted CI passed at this head: not checked.

## Source issues

- **Gap** in Rump2010 at Theorem 10.2, p. 339: the source says the bound holds when the defect has norm below one in some matrix norm; it should be a matrix norm compatible with the vector norm of the error; affects nothing.

## For the human reviewers

- **Scope.** The README calls its bounds "explicit elementary deductions"; no refereed source states them. Sources: DLMF §§1.8–1.9, Rump 2010 Theorem 10.2, Serre for one example. Consumers found: three open roadmaps by the same author.
