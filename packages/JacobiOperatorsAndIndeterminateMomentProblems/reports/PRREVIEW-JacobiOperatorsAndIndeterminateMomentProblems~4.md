# Review of JacobiOperatorsAndIndeterminateMomentProblems (pull request #3487 at 830c91c)

**Verdict:** accepted

**Summary.** Accepted: no finding. The head replaces the local copies and several roadmap citations by declarations of the newly pinned Tau Ceti and sharpens the moment bound of 3.5 from `2e` to `e`; every stated theorem, identity and numerical Check was recomputed and holds, each cited Tau Ceti declaration was opened at the pin and says what the README uses, and `Suggested.lean` elaborates with 30 `sorry` warnings and nothing else. There are two small corrections and two format notes, none blocking. The four cited books are still not legally readable, so the page locators and the comparison of wording and section arrangement with Schmüdgen 2017 are left to the human reviewers.

## C01 — The module docstring says the decomposition of the maximal domain lacks a carrier at the pins, but the statement can be written with the file's own definitions

The module docstring of `Suggested.lean` (lines 29–32) gives, as the one target "whose carrier is not in the pinned libraries", the decomposition of the maximal domain with the self-adjoint extensions in `ℓ²` as a one-parameter family (the prose target of 4.4). A reader concludes that it cannot be stated. It can: the following elaborates against the file as it stands (`sorry` the only warning).

```lean
theorem scratch_extensions {a : ℕ → ℝ} (ha : ∀ n, 0 < a n) (b : ℕ → ℝ)
    (hind : ¬ (jacobiMeasures a b).Subsingleton) :
    ∃ P Q : (jacobiMax a b).domain, ⇑(P : ℓ²(ℕ, ℂ)) = firstKindSeq a b 0 ∧
      ⇑(Q : ℓ²(ℕ, ℂ)) = secondKindSeq a b 0 ∧
      (jacobiMax a b).domain =
        (jacobiMin a b).closure.domain ⊔ Submodule.span ℂ {(P : ℓ²(ℕ, ℂ)), (Q : ℓ²(ℕ, ℂ))} ∧
      Disjoint (jacobiMin a b).closure.domain
        (Submodule.span ℂ {(P : ℓ²(ℕ, ℂ)), (Q : ℓ²(ℕ, ℂ))}) ∧
      ∀ A : ℓ²(ℕ, ℂ) →ₗ.[ℂ] ℓ²(ℕ, ℂ), (jacobiMin a b ≤ A ∧ IsSelfAdjoint A) ↔
        (∃ t : ℝ, A = (jacobiMax a b).domRestrict ((jacobiMin a b).closure.domain ⊔
          Submodule.span ℂ {(Q : ℓ²(ℕ, ℂ)) + (t : ℂ) • (P : ℓ²(ℕ, ℂ))})) ∨
        A = (jacobiMax a b).domRestrict
          ((jacobiMin a b).closure.domain ⊔ Submodule.span ℂ {(P : ℓ²(ℕ, ℂ))}) := by
  sorry
```

Every carrier here (`LinearPMap.closure`, the domains as submodules, `domRestrict`, the two sequences) is in Mathlib or in the file; what is not at the pin is the proof input, the extension theory of UnboundedOperators §4.3. The headline of 4.4, `vonNeumann_solutions`, already states the existence of the extensions between the minimal and the maximal operator, so the smallest repair is in the docstring: move this item to the corollaries kept in prose ("a step of the route of 4.4", as the README has it), or state it.

## C02 — The description calls two roadmaps that are on main "open proposals"

The description says "Open proposals on finite Jacobi matrices (#3349) and on Nevanlinna–Pick interpolation in the disc (#2846) do not overlap; the rational-approximation proposal (#3260) …". Of the three numbers only #3349 is still an open pull request; NevanlinnaPickInterpolation and ChebyshevSeriesAndRationalApproximation are roadmaps on main, and the README's own scope section already treats the first as one ("belongs to the roadmap NevanlinnaPickInterpolation"). The sentence would read: "NevanlinnaPickInterpolation (disc only) and ChebyshevSeriesAndRationalApproximation (its Carleman case is stated against Baker–Graves-Morris), both on main, and the open proposal on finite Jacobi matrices do not overlap."

## N01 — The *Needs:* line of 3.3 omits §1.4

The route of Riesz's criterion takes the Jacobi matrix of the normalized measure and applies 3.2, which needs that the measure solves the moment problem of that matrix: the orthonormality characterization of 1.4, as the *Needs:* line of 3.5 lists for the same step. No order changes (3.1 already needs 1.4).

## N02 — *Downstream consumers* names no roadmap that cites this one

MultivariateMomentProblemsAndPositivstellensatze §4.1 on main consumes the Riesz criterion of 3.3 and the Carleman criterion of 3.5, and AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials and OrthogonalPolynomialsOnTheUnitCircle name this roadmap as the owner of the Jacobi operator on `ℓ²`; a line for them would tell a reader which statements are already relied on.

## Verified sound

Earlier review, of `16021d3`: it had no finding, no small correction and no format note, so there is nothing to repair. This head is a full review.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 monic form, eigen-relations | `n = 1, 2`; `a ≡ −1`; `a = (1, 0, 1, …)` | `q₁ = Q₁/a₀`; `p₂ = X² − 1 = P₂`; both sides `0` for `n ≥ 2`; `(τq)₀ = 1 + z·0` | holds | none |
| 1.2 Wronskian, Green sum (sampled) | `n = 0`; README vectors; `γ = q_z, β = p_z`; pinned Casoratian | `a₀(γ₁β₀ − γ₀β₁)`; `2.52 − 0.7i`, `1.3i`, `−1.05`; summand `δₖ₀`; `β₁⋯βₙ/(πₙ²aₙ) = 1/aₙ` | holds | none |
| 1.3 `Aₙ, Bₙ, Cₙ, Dₙ` (sampled) | `n = 0`; `z = w`; pinned Christoffel–Darboux with `w = 1` | `(0, −1, 1, z − w)`, determinant `1`; `0 − (−1)(1) = 1`; `D₀ = a₀(p₁(z) − p₁(w)) = z − w` | holds | none |
| 1.4 moments, orthonormality, Favard, moment bound | `s₃` by paths; lognormal `s₁…s₅`; `aₙ = n + 1` | `b₀³ + 2a₀²b₀ + a₀²b₁`; `e^(n²/2)` to 15 digits from `aₙ² = e^(4n+2)(1 − e^(−n−1))`; `s₄ = 5` | holds | none |
| 2.1 minimal and maximal operators (sampled) | `τe₀`, `τe₁`; domain of `domRestrict` | `(b₀, a₀, 0, …)`, `(a₀, b₁, a₁, 0, …)`; domain is `S ⊓ dom T_max`, so the first conjunct has content | holds | none |
| 2.2 adjoint, Green's formula (sampled) | `γ = ū`, `β = v`; no positivity | summand `conj((τu)ₖ)vₖ − conj(uₖ)(τv)ₖ`, limit `⟪Tu, v⟫ − ⟪u, Tv⟫`; `⟪T eₙ, v⟫ = (τv)ₙ` for every real `a` | holds | none |
| 2.3 eigensolutions, deficiency (sampled) | pinned `deficiencySubspace`; `u₀ = 0` | `N_z(S) = ker(S* − z)` by `mem_deficiencySubspace_iff_adjoint`, so `{c p_z}`; recursion forces `u = 0` | holds | none |
| 2.4 alternative (sampled) | (5.53) for 8 random coefficients, `n ≤ 5`; Gaussian at `z = i`; Simon1998 Theorem 3 | residual `< 10⁻¹³`; partial sums `68.56, 939.4, 3.81·10⁴, 7.16·10⁶`; same three criteria | holds | none |
| 2.5 bounded coefficients (sampled) | `a ≡ 1/2, b = 0`; `a ≡ b ≡ 1`; `a ≡ −1` | `cos(π/151) = 0.999784`; `1 + 2cos(π/151) = 2.99957`; `‖Teₙ‖² = aₙ₋₁² + bₙ² + aₙ²` | holds | none |
| 3.1 spectral measures of extensions (sampled) | `A = c·id`; semicircle at `z = 0.3 + 0.5i`; pinned resolvent formula | `1/(c − z)`; `2(√(z² − 1) − z) = −0.32368 + 1.17171i`; `−⟪ξ, R(z)ξ⟫ = resolventTransform (diag ξ) z` | holds | none |
| 3.2 determinacy ⇔ essential self-adjointness | Gaussian; lognormal | divergent sums above; `∑|pₙ(i)|² = 2.4502522746`, `∑ 1/aₙ = 0.5242239504` | holds | none |
| 3.3 M. Riesz | `μ = 0`; finite support; SchmudgenTenLectures Theorem 6.1 | both sides true; both sides true; same iff with weight `1 + x²` | holds | N01 |
| 3.4 Carleman for Jacobi matrices (sampled) | lognormal; Simon1998 Corollary 4.5 | `∑ 1/aₙ = 0.52422 < ∞`, indeterminate; `∑ 1/aₙ = ∑(pₙqₙ₊₁ − pₙ₊₁qₙ)` | holds | none |
| 3.5 moment bound with `e` (sampled) | `N = 0, 1, 5, 17`; pinned Carleman inequality | `0 ≤ 0`; `(b₀² + a₀²)^(−1/2) ≤ 1/a₀`; `0.57806 ≤ 1.42494`; `0.58198 ≤ 1.42499`; weights `(1 + 1/(k+1))^(k+1) ≤ e` | holds | none |
| 3.5 Hamburger, Stieltjes (sampled) | `μ = 0`; `δ₀`; `(2n)!`; `(4n+1)!`; lognormal | terms `⊤`, `0` determinate; `ν = δ₀`; `2.7337, 5.6457, 9.6854`; `0.2076, 0.2402, 0.2445`; `1/(e^(1/4) − 1) = 3.5208` | holds | none |
| 4.1 Nevanlinna functions (sampled) | `z = 0`; three points; Simon1998 Theorem 4.9 | `(0, −1, 1, 0)`; `|AD − BC − 1| < 2·10⁻¹⁵` in doubles; same four series | holds | none |
| 4.2 zeros (sampled) | `z = i`; `B = −ζD`; boundary form | both sides `4.9005045i`; left `−2i Im ζ |D|²`, right `2i Im z ‖p_z‖²`; `W(p_z, p_w) = B(z)D(w) − D(z)B(w)` | holds | none |
| 4.3 Weyl inequality, criterion | lognormal at `0.5 + i`; `μ_0`, `μ_{−1.5}`, `μ_∞` | `0.5521832794 < 0.6470315977`; both sides `0.2413510531`, `0.3556260026`, `0.4637129328` | holds | none |
| 4.4 von Neumann solutions | `z → 0`; two-point identity at `w = −1 + 0.5i` | `−(0 + t)/(−1) = t`; lognormal `0.20383 + 0.73959i ≠ 0.20565 + 0.64703i`; `μ_0`: `0.16895 + 0.24135i` both | holds | C01 |
| 4.5 atoms, maximal masses (sampled) | zeros of `B`; `x = 0`; Christoffel bound | `−0.9016500763, 2.4554138277, 27.3672873, 228.998136`; masses sum `1.0000000000`, moments `e^(1/2)`, `e²`; `D(0) = 0`, `B(0) = −1` | holds | none |
| 4.6 Hamburger–Nevanlinna (sampled) | `F = 0`; real constant; kernel; pinned expansion at `r = n + 1` | forces `s = 0`, `μ = 0`; `y·c` unbounded; `(1 + x²)/(x − z) − x = (1 + xz)/(x − z)`; remainder `O(1/y)` | holds | none |
| 4.7 parametrization (sampled) | inversion; real constant `t`; Simon1998 Theorem 4.14 | `φ = −(A + IB)/(C + ID)`; `μ_t`; `−(CΦ + A)/(DΦ + B)` | holds | none |
| Junk values (Conventions, Checks of Layer 4) | Gaussian parity; real `0^(−1/2)` | `pₙ(0)qₙ(0) = 0`; terms of order `n^(−1/2)`, not summable: `(0, −1, 1, 0)`; real `rpow` gives `0`, `ℝ≥0∞` gives `⊤` | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 | SpecialFunctionsOrthogonalPolynomialsGeneral §2.5 | yes, on main | yes: `monic μ n` minimizes `∫ q² dμ` over monic `q` of degree `n` | |
| 1.4 | SpecialFunctionsOrthogonalPolynomialsGeneral §3.3 | yes | yes: orthonormal recurrence with `√β`, `h_n = h₀β₁⋯β_n` | |
| 1.4 | SpecialFunctionsOrthogonalPolynomialsGeneral §7.1 | yes | yes: `L(p_m p_n) = δ β₁⋯β_n` for `β_{n+1} > 0` | |
| 1.4 | SpecialFunctionsOrthogonalPolynomialsGeneral §7.2 | yes | yes: a probability orthogonality measure for every `α`, `β_{n+1} > 0` | |
| 3.3 | SpecialFunctionsOrthogonalPolynomialsGeneral §3.4 | yes, on main | yes: symmetric `J_n` with diagonal `α_k`, off-diagonal `√β_k` | needs infinite support; the route splits off finite support |
| 3.5 | SpecialFunctionsOrthogonalPolynomialsGeneral §3.4 | yes, on main | yes: symmetric `J_n` with diagonal `α_k`, off-diagonal `√β_k` | needs infinite support; the route splits off finite support |
| 4.3 | SpecialFunctionsOrthogonalPolynomialsGeneral §9.1 | yes | yes: associated polynomials as the integral of the divided difference | |
| 4.5 | SpecialFunctionsOrthogonalPolynomialsGeneral §4.3 | yes | yes: `1/K_n(y, y) ≤ ∫ q² dμ` for `q(y) = 1` | |
| Checks of Layer 3 | SpecialFunctionsOrthogonalPolynomialsGeneral §8.1 | yes | yes: completeness under an exponential moment | Check only |
| 3.2 | UnboundedOperators §4.3 (UO-D02) | yes | yes: symmetric extensions by partial isometries with the deficiency spaces of the extension | self-adjointness of the extension is the pinned von Neumann criterion |
| 4.4 | UnboundedOperators §4.3 (UO-D02) | yes | yes: symmetric extensions by partial isometries with the deficiency spaces of the extension | self-adjointness of the extension is the pinned von Neumann criterion |
| Conventions | SelfAdjointSpectralTheory SA-E05 | yes | yes: `⟪ξ, R(z)ξ⟫ = ∫ (z − s)⁻¹ dμ_ξ`, `R(z) = (z − A)⁻¹` | sign agrees with `IsSpectralMeasureAt` |

- Downstream use: Carleman's criterion for a measure (MultivariateMomentProblemsAndPositivstellensatze §4.1), 4 clauses: measure on `ℝ` → Mathlib; finite moments → hypothesis; divergent sum in `ℝ≥0∞` → Mathlib `rpow`; moment-determinate → Tau Ceti `IsMomentDeterminate`. Stated as `isMomentDeterminate_of_tsum_eq_top`.
- Downstream use: Riesz's density criterion (same consumer), 3 clauses: finite moments → hypothesis; `IsMomentDeterminate` → Tau Ceti; density in `L²((1 + x²)μ)` → `PolynomialsDense` of 3.3 with Mathlib `withDensity`. Stated as `isMomentDeterminate_iff_polynomialsDense`.
- Downstream use: Nevanlinna's parametrization (the Summary), 5 clauses: Jacobi matrix → Conventions; indeterminacy → 1.4; Pick function → Mathlib `upperHalfPlaneSet`; `A, B, C, D` → 4.1; transform → Mathlib `resolventTransform`. Stated as `nevanlinna_parametrization`.
- Source locators checked against the text: 0 pages of the four cited books (not legally readable). Fifteen sampled statements compared with two open texts: Simon1998 lines 491, 1273, 1367, 1683, 1769, 1852, 1973, 2048; SchmudgenTenLectures lines 546, 555–558, 664, 672, 1492, 1497 (which confirm that Theorem 4.3 (i), (ii), Theorem 6.10 with Corollary 6.11 and the operator proof in §6.4 of the book are what the README cites them for).
- Library declarations opened at the pin (Tau Ceti `f98bd9c`, Mathlib `9a422c5`): 22, among them `Polynomial.monicThreeTerm_mul_corecursive_sub_mul_corecursive` and `TauCeti.christoffelDarboux_of_recurrence` (`TauCeti/RingTheory/Polynomial/ThreeTermRecurrence.lean`), `TauCeti.carleman_sum_range_le_sum_one_add_inv_pow`, `LinearPMap.deficiencySubspace`, `LinearPMap.mem_deficiencySubspace_iff_adjoint`, the von Neumann criterion in `LinearPMap.IsFormalAdjoint`, `LinearPMap.isSelfAdjoint_of_surjective_addSub`, `LinearPMap.spectralPVM`, `IsSelfAdjoint.neg_inner_resolvent_apply_eq_resolventTransform`, `IsSelfAdjoint.spectralIntegral_ofReal_spectralPVM`, `TauCeti.ProjValMeasure.diag_spectralIntegral`, `MeasureTheory.Measure.ext_of_resolventTransform`, `MeasureTheory.tendsto_mul_im_resolventTransform`, `MeasureTheory.tendsto_mul_I_pow_mul_resolventTransform_add_sum`, `TauCeti.exists_isFiniteMeasure_eq_nevanlinnaKernel_add` with `nevanlinnaKernel`, `MeasureTheory.Measure.IsMomentDeterminate` with its compact, Gaussian and lognormal results, `MeasureTheory.Lp.maximalMultiplication`, Mathlib `resolventTransform`, `LinearPMap.domRestrict`, `Real.one_add_inv_pow_le_exp`. Each states what the README uses. No statement of the roadmap is already in either library; the half-plane Hardy files at the pin have no `H¹` boundary Fourier statement, as *Beyond* says.
- Cross-roadmap citations resolved on main: 10 (the table above); the README's link targets all exist; FiniteJacobiMatricesAndInverseSpectralProblems is an open new roadmap, NevanlinnaPickInterpolation is on main.
- Dependency check output: `depcheck: 29 roadmaps, 121 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing outside the roadmap folder is changed.
- Elaboration: no error, 30 `sorry` warnings, no other warning. One-tactic probe on a copy (`rfl`, `simp`, `simp` with the definitions unfolded, `infer_instance`, `constructor <;> rfl`): none of the 30 theorems closes. `#check @name` for the 50 declarations on a copy: the file has no `variable` line, and each type agrees with its README statement. Every Lean name is in the README.
- Numerical Checks recomputed in double precision from the closed-form lognormal coefficients (`bₙ = e^(2n+1/2)(1 + e⁻¹ − e^(−n−1))`, `aₙ² = e^(4n+2)(1 − e^(−n−1))`, confirmed by `s₁…s₅`) and the Gaussian recurrence: all values of the Checks of Layers 1–4 agree to the digits available.
- The pull request's title and description read against this head: counts (30 theorems, 20 definitions, no local copies), pins and suppliers agree; one stale sentence (C02).
- Overlap check: read HankelFormsAndRealMomentProblems, SpecialFunctionsOrthogonalPolynomialsGeneral (main and its open revision), MultivariateMomentProblemsAndPositivstellensatze, UnboundedOperators (main and its open revision); nothing shared (General and Hankel name the indeterminate problem, Riesz's theorem and Carleman's criterion as outside their scope; Multivariate consumes 3.3 and 3.5; UnboundedOperators treats the continuous limit-point/limit-circle alternative only).
- Source independence: 10 passages compared with 2 open texts, none shared; largest share Schmudgen2017, 75 of 89 locator mentions, text and table of contents not readable; by the README's own page numbers Layer 3 (pp. 121–123, 126–127, 131–133, 80) and Layer 2 (pp. 123–124, 130–131, 133) interleave its Chapter 6 and Layer 4 draws on Chapters 5, 6 and 7: not one to one.
- Research link: Layers 2–4 are the operator-theoretic treatment of the Hamburger problem (Carleman's criterion, M. Riesz's density theorem, von Neumann solutions, Nevanlinna's parametrization) as in Simon (1998) and Schmüdgen (2017, Chs. 6–7); rests on Simon1998 and SchmudgenTenLectures, read here, and on the README's citations.

## Not verifiable

- Every page and theorem locator into Schmüdgen 2017 (all fifteen sampled sections): the book resolves only to a paywalled page; three of its theorem numbers and its §6.4 were confirmed through the author's arXiv lectures.
- That Schmüdgen's constants are `2e` in (6.12)–(6.13) and `3 max(α, β)` in Proposition 6.21, as 3.5 and 2.5 say: same book.
- The locators into Schmüdgen 2012 (2.1, 2.2, 2.3, 3.2, 4.4, 4.7), Ismail 2005 (Conventions, 1.3, 4.1, 4.7) and Koosis 1988 (3.5, *Beyond*): no legal copy.
- The Check that for the Gaussian none of the four series is absolutely summable at any `z ≠ 0`: argued from parity and the Hermite asymptotics, not proved for every `z`.

Automatic checks set aside as false positives: the section comment that introduces the `#check` lines at the end of `Suggested.lean` was reported as a heading with no declaration under it; the lines under it pin library declarations, which is what such lines are for.

## Source issues

- none

## For the human reviewers

- **Not tested.** Schmüdgen 2017 carries 75 of 89 locator mentions and could not be read: wording and section-level arrangement were not compared with it; only the page ranges the README itself gives were set against its chapters.
- **Licence.** The README's *Prior formalization* names lean-CKMA (the author's project, Apache 2.0, commit f2c08ab) as a starting point for 3.5; `Suggested.lean` was not compared with that repository.
