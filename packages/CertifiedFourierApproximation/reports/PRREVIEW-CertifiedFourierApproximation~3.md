# Review of CertifiedFourierApproximation (pull request #4975 at cd0b686)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 46 lines changed since `c0b5d9b`; the previous review had no finding, and its five small corrections and two format notes are all applied correctly, with no new problem introduced: the new Check of 1.1 was recomputed, the newly named Mathlib and Tau Ceti declarations were opened at the pins, and `Suggested.lean` elaborates with `sorry` as its only warning. There is one format note, not blocking. One question of scope is left to the human reviewers.

## N01 — 3.2 now gives the norm conventions twice in consecutive sentences

"The vector and matrix norms retain their sup and induced row-sum conventions. Supply … in the complex infinity vector and induced row-sum matrix norms" (3.2, lines 189–191). Either clause alone would do.

## Previous findings

The previous report had no finding (R); its small corrections and format notes are accounted for here.

- C01 — repaired: the module docstring reads "All proofs are `sorry` placeholders"; the "not been elaborated (UNRUN)" clause is gone.
- C02 — repaired: 3.2 says "The same perturbation-and-enclosure statement holds over every normed field and is stated in that generality in `Suggested.lean`; ℂ is the case used here."
- C03 — repaired (by the offered alternative): the docstring says the nonnegativity hypotheses "are redundant consequences of the accompanying norm bounds" and that `hM0` follows from `hM`.
- C04 — repaired: "Cauchy's formula for derivatives, DLMF (1.9.31), gives the coefficient estimate"; the expansion is now attributed to `DiffContOnCl.hasFPowerSeriesOnBall`.
- C05 — repaired: the supplier row gives §5.1 as "Residual bounds for `A,R : E →L[ℝ] E` on a finite-dimensional real normed space … and the matrix specialization in the largest absolute row-sum norm", the normed-field form to Tau Ceti.
- N01 — repaired: the closing paragraph reads "They are specifications to implement, not newly proved theorems"; the hosted-validation sentence, the pin sentence and the commit link to the aliasing owner are gone.
- N02 — repaired: the Check of 1.1 computes `c_1 = 1` for `g(x) = e(x/w)` and `0` under the reversed exponent.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 Check (new) | `g(x) = e(x/w)`, `n = 1`, both signs of the exponent | negative exponent: integrand `1`, `c_1 = 1 = B`; reversed: `w⁻¹∫₀ʷ e(2x/w) dx = (e(2) − 1)/(4πi) = 0` | true, and it separates the two conventions | none |
| Conventions, identification of the series (changed) | `DiffContOnCl.hasFPowerSeriesOnBall` at the pin | hypothesis `DiffContOnCl ℂ f (ball c R)`, `0 < R`; conclusion `HasFPowerSeriesOnBall f (cauchyPowerSeries f c R) c R`: exactly the Conventions' hypothesis | holds | none |
| Conventions, Cauchy estimate (re-attributed) | `H = 1/(1−q)`, `ρ = 1/2` | `a_n = 1 ≤ Mρ^(−n) = 2·2ⁿ` | holds | none |
| 3.2 / `coefficient_enclosure_of_approximate_system`, generality sentence (changed) | `𝕜 = ℝ`: `A = A₀ = R = 1`, `b = b₀ = c = 1`, `c₀ = 0`; redundancy of `ha0 … hσ0` | `η = 0`, `δ = 1`, `‖c − c₀‖ = 1 ≤ 1`; `0 ≤ ‖A − A₀‖ ≤ a` etc. give all five nonnegativities | holds; docstring claim true | none |
| Disk statements, `hM0` redundant (docstring, changed) | `ρ > 0` | `ρ ∈ sphere 0 ρ`, so `0 ≤ ‖H ρ‖ ≤ M` | docstring claim true | none |
| Supplier row, Tau Ceti residual theorems (changed) | the two declarations at the pin | `Matrix.norm_sub_le_of_norm_one_sub_mul_lt_one`: `[SeminormedRing α]`, rectangular `A : Matrix m n α`; `Matrix.det_ne_zero_and_norm_inv_mulVec_sub_le`: `[NormedField 𝕜]`, square | as the row says | none |
| Supplier row, IntervalArithmeticAndVerifiedEnclosures §5.1 (changed) | §5.1 on main | second bullet: `A, R` in `E →L[ℝ] E`, finite-dimensional, `‖I − RA‖ < 1`; third bullet: matrices, largest absolute row sum | as the row says | none |

The rows for the untouched statements stand as in the previous review, of `c0b5d9b`; no Lean statement changed (the diff of `Suggested.lean` is in the module docstring only).

- Source locators checked against the text: 0 new; the diff moves DLMF (1.9.31) to the sentence the previous review verified it supports (Cauchy's formula for derivatives) and adds no locator.
- Library declarations opened at the pins: 4 (Mathlib `DiffContOnCl.hasFPowerSeriesOnBall` and `DifferentiableOn.hasFPowerSeriesOnBall` in `Mathlib/Analysis/Complex/CauchyIntegral.lean`; Tau Ceti `Matrix.norm_sub_le_of_norm_one_sub_mul_lt_one` and `Matrix.det_ne_zero_and_norm_inv_mulVec_sub_le` in `TauCeti/Analysis/Matrix/ApproximateInverse.lean`).
- Cross-roadmap citations resolved on main: 1 changed (IntervalArithmeticAndVerifiedEnclosures §5.1); the others are untouched.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 34 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: `Suggested.lean` elaborates, four `sorry` warnings only; no `set_option`, no sorried data. The four elaborated signatures are those of `c0b5d9b`.
- Pull request text: read against this head; nothing contradicted (it adds a new roadmap with four `Suggested.lean` statements, and says the statements are unchanged by the last commit, which the diff confirms).

Overlap check: read CertifiedModularFunctionComputation, ExponentialRieszBasesAndKadec, ModularCovariantDifferentialEquations, FastAndNonequispacedFourierTransforms, IntervalArithmeticAndVerifiedEnclosures (as in the previous review; the diff changes no ownership); the aliasing identity is owned by FastAndNonequispacedFourierTransforms §5.1 and the residual theorem by IntervalArithmeticAndVerifiedEnclosures §5.1, both cited here; nothing else shared.

Source independence: changed passages only; 3 passages compared with 2 sources (DLMF §1.9, Rump 2010 through the supplier's §5.1), none shared; largest share DLMF, 3 of 5 locators; no layer added, removed or reordered, so the contents were not compared again (independent in the previous review).

Research link: Layer 3 is a conditional form of the residual enclosure of Rump 2010, Theorem 10.2; Layers 1–2 give the tail and sampling bounds that the open roadmap CertifiedModularFunctionComputation uses for certified Fourier collocation of modular functions. Rests on the README's references and that roadmap's text.

## Not verifiable

- Serre, *A Course in Arithmetic*, Chapter VII §3.2: no legal copy; untouched by this change, and no target rests on it.
- The description's statement that hosted CI is pending at this head: not checked.

## Source issues

- **Gap** in Rump2010 at Theorem 10.2, p. 339: the source says the bound holds when the defect has norm below one in some matrix norm; it should be a matrix norm compatible with the vector norm of the error; affects nothing.

## For the human reviewers

- **Scope.** The README calls its bounds "explicit elementary deductions"; no refereed source states them. Sources: DLMF §§1.8–1.9, Rump 2010 Theorem 10.2, Serre for one example. Consumers found: three open roadmaps by the same author.
