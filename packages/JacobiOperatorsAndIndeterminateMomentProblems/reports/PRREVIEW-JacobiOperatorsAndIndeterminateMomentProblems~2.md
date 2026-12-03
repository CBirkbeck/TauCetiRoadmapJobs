# Review of JacobiOperatorsAndIndeterminateMomentProblems (pull request #3487 at 46d5b1f)

**Verdict:** accepted

**Summary.** Accepted: no finding. Both findings of the previous review are repaired (the symmetrization formula of 3.5 and the sentence on junk values in the module docstring), and every stated theorem, definition and numerical Check again survived recomputation; `Suggested.lean` elaborates with 30 `sorry` warnings and nothing else. There are two small corrections and no format note, none blocking. The four cited books are still not legally readable, so page locators were checked only through two open texts, and the comparison of wording and section arrangement with Schmüdgen 2017 is left to the human reviewers.

## C01 — The module docstring files the existence of the spectral measure under "carrier not in the pinned libraries", but the statement needs no missing carrier

The module docstring of `Suggested.lean` (lines 31–35) lists, among the targets "whose carrier is not in the pinned libraries", the existence of the spectral measure at `e₀` of a self-adjoint extension. With the file's own predicate the statement is `∃! ν, IsSpectralMeasureAt A ξ ν` for a self-adjoint `A : ℓ²(ℕ, ℂ) →ₗ.[ℂ] ℓ²(ℕ, ℂ)`, and every carrier in it is declared in the file or in Mathlib. What is absent at the pin is the proof input, the spectral theorem for unbounded operators; and the statement is SelfAdjointSpectralTheory SA-E05 with SA-E44 read through the resolvent, as the Conventions of the README say. A reader of the docstring would conclude that it cannot be written down.

The docstring would say that this item is the supplier's theorem (SA-E05, SA-E44) in the resolvent form and is consumed, not owned; only its companion, the representation of every solution by a self-adjoint extension in a larger Hilbert space, lacks a carrier, since `IsSpectralMeasureAt` is defined on `ℓ²(ℕ, ℂ)` alone.

## C02 — Two theorems carry the positivity hypothesis `ha` without needing it

`firstKind_eq_monicThreeTerm` (1.1) and `abs_le_of_norm_jacobiMin_le` (2.5) assume `∀ n, 0 < a n`, and both hold for every real sequence `a`. For the monic form: if `aₙ = 0`, then `pₙ₊₁ = C(0⁻¹) · … = 0`, hence `pₙ₊₂ = aₙ₊₁⁻¹((X − bₙ₊₁) · 0 − 0 · pₙ) = 0` and all later ones vanish, while the right side carries the factor `(a₀ ⋯ aₙ)⁻¹ = 0` from `n + 1` on; the same for the second kind. For the converse bound: the hypothesis at `u = e₀` gives `0 ≤ ‖T e₀‖ ≤ c`, and `‖T eₙ‖² = aₙ₋₁² + bₙ² + aₙ²` gives `|bₙ| ≤ c` and `aₙ ≤ |aₙ| ≤ c` with no sign condition. The other theorems that carry `ha` use it (`mem_jacobiMeasures_iff` fails at `a₀ = 0`: `δ_{b₀}` has the moments `b₀ⁿ` and `∫ p₁² = 0`).

The hypothesis is the standing convention for a Jacobi matrix and does no harm; it would be dropped from these two, or kept with a word in the docstring that it is the convention and not an input.

## Verified sound

Earlier findings, at this head. R01 (symmetrization in 3.5): repaired, the route now reads "`σ(B) = (μ({x ≥ 0 : √x ∈ B}) + μ({x ≥ 0 : −√x ∈ B}))/2`"; for `μ = δ₄` this gives `σ{2} = σ{−2} = 1/2`. R02 (junk values in the module docstring): repaired, "outside the indeterminate case the series need not converge". C01 (determinacy lemmas constrain both measures): repaired in the routes of 3.3 and 3.5 and in the Gaussian Check. C02 (four missing contract entries): repaired. C03 (2.4 uses 4.3, 4.5 uses 4.7): the numbering is kept and both Dependencies lines now state the two edges, the option offered. C04 (20 owned definitions): repaired in the description. N01–N04: repaired.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 monic form, eigen-relations | `n = 1, 2`; `a₀ = 0`; `a₁ = 0` | `P₂ = (X − b₁)P₁ − a₀²`; both sides `0` from the first vanishing `aₙ` on; `(τp)₀ = z`, `(τq)₀ = 1` | holds | C02 |
| 1.2 Green sum, Wronskian of the two kinds | `n = 0`; README vectors; `γ = q_z, β = p_z` | `a₀(γ₁β₀ − γ₀β₁)`; `2.52 − 0.7i`, `1.3i`, `−1.05`; sum `= p₀ = 1`; Casoratian `/((a₀⋯aₙ₋₁)²aₙ) = 1/aₙ` | holds | none |
| 1.3 `Aₙ, Bₙ, Cₙ, Dₙ` | `n = 0`; (5.53) from closed forms | `(0, −1, 1, z − w)`, determinant `1`; `q′Dₙ − p′Bₙ = aₙP′(q′p − p′q) = P′` | holds | none |
| 1.4 moments, orthonormality | `s₃` by paths; `b₁ → b₀`; `aₙ = n + 1`; `a₀ = 0` | `b₀³ + 2a₀²b₀ + a₀²b₁`; off by `0.49 · 1.3 = 0.637`; `s₄ = 5` vs `3`; iff fails without positivity | holds | none |
| 2.2 adjoint, Green's formula | `γ = ū`, `β = v`; Simon 1998 Thm 2.7 | summand `conj((τu)ₖ)vₖ − conj(uₖ)(τv)ₖ`; limit `⟪Tu, v⟫ − ⟪u, Tv⟫`; same Wronskian as Simon (2.8) | holds | none |
| 2.3 eigensolutions, deficiency | `u₀ = 0`; Simon Lemma 2.8, Cor 2.9 | recursion forces `u ≡ 0`; indices `(0,0)` or `(1,1)` | holds | none |
| 2.4 alternative, essential self-adjointness | (5.53) at `n = 0`; Gaussian at `z = i`; Simon Thm 3 | `(z − b₀)/a₀ + (x − z)/a₀ = p₁(x)`; partial sums `68.56, 939.4, 3.81·10⁴, 7.16·10⁶` | holds | none |
| 2.5 bounded coefficients and converse | `a ≡ 1/2, b = 0`; `a ≡ b ≡ 1`; converse without positivity | `cos(π/151) = 0.99978`; `1 + 2cos(π/151) = 2.99957`; `c ≥ ‖Te₀‖ ≥ 0`, `aₙ ≤ |aₙ| ≤ c` | holds | C02 |
| 3.1 spectral measures of extensions | `A = c·id`; sign against SA-E05; existence statement | `⟪e₀, u⟫ = 1/(c − z)`; `u = −R(z)ξ`, so `∫(x − z)⁻¹`; `∃! ν` statable with file carriers | holds | C01 |
| 3.2 determinacy ⇔ essential self-adjointness | Gaussian; lognormal; Simon Thms 2.10–2.12 | divergent sums above; `∑ 1/aₙ = 0.5242239504` with `aₙ² = e^(4n+2)(1 − e^(−(n+1)))` | holds | none |
| 3.3 M. Riesz | `μ = 0`; finite support; SchmudgenTenLectures Thm 6.1 | both sides true; `∫∏(x − xᵢ)² dν = 0` carries `ν` on the support; source states the same iff | holds | none |
| 3.4 Carleman for Jacobi matrices | lognormal | `∑ 1/aₙ = 0.52422 < ∞`, indeterminate: consistent | holds | none |
| 3.5 moment bound, Hamburger, Stieltjes | `N = 0, 1, 5, 17`; `(2n)!`; `(4n+1)!`; lognormal; `δ₄` | `0 ≤ 0`; `s₂^(−1/2) ≤ 1/a₀`; `0.57806 ≤ 2.84987`, `0.58198 ≤ 2.84998`; `2.7337, 5.6457, 9.6854`; `0.2076, 0.2402, 0.2445`; `3.5208`; `σ{±2} = 1/2` | holds | none |
| 4.1 Nevanlinna functions | `z = 0`; Gaussian absolute sums; Simon Thm 4.9 | `(0, −1, 1, 0)`; `nevD` at `0.3`: `11.99, 23.80, 46.27`; at `2 + i`: `4.2·10⁹, 2.2·10¹⁹, 5.9·10³⁸` | holds | none |
| 4.2 zeros | identity from closed forms; `B = −ζD` | `BD̄ − B̄D = −aₙ(P̄′P − P′P̄) = Dₙ(z, z̄)`; left `−2i Im ζ |D|²`, right `2i Im z ‖p_z‖²` | holds | none |
| 4.3 Weyl inequality, criterion | `Im z < 0`; Simon Thm 4.3, Prop 4.15 | `Im I/Im z > 0` in both half-planes; `‖(x − z)⁻¹‖² = Im I/Im z`; equality iff dense | holds | none |
| 4.4 von Neumann solutions | `z → 0`; `t = ∞` near `0`; Simon Thm 4.10 | `−(0 + t)/(−1) = t`; `−C/D ≈ (∑pₙ(0)²)⁻¹/(0 − z)`; Simon: `−(Ct + A)/(Dt + B)` | holds | none |
| 4.5 atoms, maximal masses, removing an atom | `x = 0`; common zeros; Simon Thms 4.11, 4.17 | `B(0) + tD(0) = −1`, only `μ_∞`; `AD − BC = 1` excludes; mass `(∑pₙ(x)²)⁻¹`, strict for others | holds | none |
| 4.6 Hamburger–Nevanlinna | `F = 0`; kernel; pinned expansion `r = n + 1`; Simon Prop 4.13 | `μ = 0`; `(1 + x²)/(x − z) − x = (1 + xz)/(x − z)`; remainder `O(1/y)`; `(iy)^(−(k+1)) = (−i)^(k+1)y^(−k−1)` | holds | none |
| 4.7 parametrization | inversion; real constant; Simon Thm 4.14 | `φ = −(A + IB)/(C + ID)`; constant `t` gives `μ_t`; Simon (4.36) same form | holds | none |
| Gaussian Check of Layer 3 | `a = 0.7` | `2∑a²ⁿ(2n − 1)!!/(2n)! = 2.5552426 = 2e^(a²/2)` | holds | none |

- Source locators checked against the text: 0 pages of the four cited books (not legally readable). Three theorem numbers of Schmüdgen 2017 confirmed through the author's own restatement (SchmudgenTenLectures lines 556, 673, 1498: Theorem 4.3 (i), (ii), Theorem 6.10 with Corollary 6.11); chapter page ranges of Schmüdgen 2017 from Crossref (Ch. 4 pp. 79–91, Ch. 5 pp. 93–119, Ch. 6 pp. 121–144, Ch. 7 pp. 145–175) contain every cited page of those chapters.
- Fourteen statements compared with two open texts: Simon 1998, its text, lines 583, 1008, 1027, 1055, 1068, 1076, 1122, 1525, 1564, 1957, 2012, 2084, 2149, 2217, 2297; SchmudgenTenLectures lines 546, 664, 1492.
- Library declarations opened at the pin: `resolventTransform` (`Mathlib/MeasureTheory/Measure/ResolventTransform.lean:108`), `Orthonormal.tsum_inner_products_le` (`Mathlib/Analysis/InnerProductSpace/Orthonormal.lean:456`), `Measure.ext_of_forall_integral_pow_eq_of_support` (`TauCeti/Probability/Moments/CompactDeterminacy.lean:154`), `Measure.ext_of_forall_integral_pow_eq_of_exists_integrable_exp` (`TauCeti/Probability/Moments/Determinacy.lean:246`), `exists_isFiniteMeasure_eq_nevanlinnaKernel_add` and `nevanlinnaKernel` (`TauCeti/Analysis/Complex/Pick/Nevanlinna.lean:436, 218`), `tendsto_mul_I_pow_mul_resolventTransform_add_sum` (`…/ResolventTransform/Expansion.lean:186`), `tendsto_mul_im_resolventTransform` (`…/Atoms.lean:78`). `IsMomentDeterminate`, `monicThreeTerm` and Carleman's theorem are absent from both pins; `IsMomentDeterminate` on Tau Ceti's main branch is word for word the local copy.
- Cross-roadmap citations resolved on main: SpecialFunctionsOrthogonalPolynomialsGeneral §§1.1, 1.2, 2.5, 3.3, 3.4, 4.1, 4.3, 7.1, 7.2, 8.1, 9.1 and its *Beyond*; UnboundedOperators §1.1 (UO-A01), §4.1 (UO-D01), §4.3 (UO-D02); SelfAdjointSpectralTheory E.1 (SA-E01, SA-E05, SA-E44); HankelFormsAndRealMomentProblems lines 484–485. All exist with the statements used; the local copies of `monicThreeTerm` and `corecursive` agree with the owner's.
- Dependency check output: `depcheck: 34 roadmaps, 257 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing outside the roadmap folder is changed.
- Elaboration: no error, 30 `sorry` warnings, no other warning. One-tactic probe on a copy (`rfl`, `simp`, `simp` with all definitions unfolded, `infer_instance`, `constructor` then these): none of the 30 theorems closes. The file has no `variable` line, so every declaration carries its binders; the signatures were read against the README and agree.
- Numerical Checks recomputed in double precision from the closed-form lognormal coefficients and the Gaussian recurrence; every recomputed value agrees to the digits available.
- Overlap check: read FiniteJacobiMatricesAndInverseSpectralProblems, ChebyshevSeriesAndRationalApproximation, AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials, QuantumHarmonicOscillator, HankelFormsAndRealMomentProblems, SpecialFunctionsOrthogonalPolynomialsGeneral, UnboundedOperators; nothing shared (AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials hands the Jacobi operator to this roadmap; ChebyshevSeriesAndRationalApproximation and RandomMatrices §3.2 consume a Carleman condition and own none; NevanlinnaPickInterpolation leaves moment problems on the line outside).
- Source independence: 9 passages compared with 2 open texts, none shared; largest share Schmudgen2017, 73 of 89 locator mentions; contents compared with Schmudgen2017 at chapter level only (Crossref): Layer 1 draws on Ch. 5, Layers 2 and 3 interleave Ch. 6 with Ch. 4, Layer 4 draws on Chs. 5, 6 and 7, not one to one; its section-level contents and text were not readable.
- Research link: Layers 2–4 are the operator-theoretic treatment of the Hamburger problem (Carleman's criterion, M. Riesz's density theorem, the von Neumann solutions, Nevanlinna's parametrization) as in Simon (1998) and Schmüdgen (2017, Chs. 6–7); rests on Simon1998 and SchmudgenTenLectures, which were read, and on the README's citations.

## Not verifiable

- Every page locator into Schmüdgen 2017 (all fifteen sampled sections): the book resolves only to a paywalled page; three of its theorem numbers were confirmed through the author's arXiv lectures.
- The locators into Schmüdgen 2012 (2.1, 2.2, 2.3, 3.2, 4.4, 4.7), Ismail 2005 (Conventions, 1.3, 4.1, 4.7) and Koosis 1988 (3.5, *Beyond*): no legal copy found (paywalled, the publisher's host unreachable or in no licence class).
- The Check that for the Gaussian none of the four series is absolutely summable at any `z ≠ 0`: reproduced numerically at the five points the README names, and argued from the Hermite asymptotics; not proved for every `z`.

Automatic checks set aside as false positives: the section comment that introduces the `#check` lines at the end of `Suggested.lean` was reported as a heading with no declaration under it; the lines under it pin library declarations, which is what such lines are for.

## Source issues

- none

## For the human reviewers

- **Not tested.** Schmüdgen 2017 carries 73 of 89 locator mentions and could not be read: wording and section-level arrangement were not compared with it. At chapter level the layers regroup its Chapters 4–7 (Crossref chapter list).
- **Licence.** The README's *Prior formalization* names lean-CKMA (the author's project, Apache 2.0, commit f2c08ab) as a starting point for 3.5; `Suggested.lean` was not compared with that repository.
