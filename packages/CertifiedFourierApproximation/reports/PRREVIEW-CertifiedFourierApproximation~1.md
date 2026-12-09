# Review of CertifiedFourierApproximation (pull request #4975 at 2e9c539)

**Verdict:** needs changes

**Summary.** Changes are needed, though no stated inequality is wrong: every bound in Layers 1–3 was recomputed and holds. The three findings are about ownership and the acceptance test: the alias identity and error bound of 2.1 are a special case of the aliasing theorem that FastAndNonequispacedFourierTransforms §5.1 owns on main and is not cited; the sup bound of 1.1 and the realification of 3.1 with its multiplicativity are already proved in the pinned Tau Ceti and are restated as targets; and the folder has no `Suggested.lean` although its headline bounds are statable at the pins. There are eight small corrections and four format notes, none blocking; one question of scope is left to the human reviewers.

## R01 (P2) — The alias identity and alias error of 2.1 are the case `f(x) = H(r·e(x/2π))` of the aliasing theorem FastAndNonequispacedFourierTransforms §5.1 owns, and that roadmap is never cited

An implementer following 2.1 would prove the aliasing formula a second time, and the scope paragraph claims ownership of "disk-series alias-error" statements whose first half already has an owner on main. FastAndNonequispacedFourierTransforms §5.1 (`hasSum_sampleDFT_and_norm_sub_le`, in its `Suggested.lean`) states: for continuous `f` with absolutely summable Fourier coefficients, `N⁻¹ Σ_j f(2πj/N) e(−jk/N) = Σ_{l∈ℤ} c(f, k + lN)`, with distance to `c_k(f)` at most `Σ_{l≠0} |c(f, k + lN)|`. With `f(x) = H(r e^{ix})` the coefficients are `c_n = a_n rⁿ` for `n ≥ 0` and `0` for `n < 0` (the pinned Tau Ceti has both facts: `DiffContOnCl.fourierCoeffOn_circleMap_eq_of_hasSum` and `DiffContOnCl.fourierCoeff_comp_toCircle_eq_zero` in `TauCeti/Analysis/Complex/PowerSeries/FourierCoeff.lean`), so that theorem gives exactly `d_k = Σ_{ℓ≥0} a_{k+ℓN} r^(k+ℓN)` and `|d_k − a_k r^k| ≤ Σ_{ℓ≥1} |a_{k+ℓN}| r^(k+ℓN)`; both use the same negative-exponent normalized DFT. The supplier table mentions only the real-line aliasing of SamplingAndDiscreteFourierAnalysis Layer 5.

The smallest change: in 2.1 obtain the identity and the first error bound from FastAndNonequispacedFourierTransforms §5.1 (add it to the *Needs:* line and as a row of the supplier table), and keep as this roadmap's own target only what is new, the geometric bound `M (r/ρ)^(k+N)/(1−(r/ρ)^N)` from the Cauchy estimate; reword the ownership sentence to "the geometric alias-error bound for disk series".

## R02 (P2) — The sup bound of 1.1 and the realification of 3.1 with its multiplicativity are already in the pinned Tau Ceti and are restated as targets

A new roadmap cites what Tau Ceti already has; as written, 1.1 and 3.1 ask for proofs that exist, and 3.1 would introduce a second realification next to the library's. At the pin:

- `TauCeti.norm_fourierCoeffOn_le` (`TauCeti/Analysis/Fourier/FourierCoeffOn.lean`): if `‖g x‖ ≤ M` on `(a, b]` then `‖fourierCoeffOn hab g n‖ ≤ M` for every `n`. This is the second statement of 1.1 with a pointwise bound; I checked that it closes `|c_n| ≤ B` on `[0, w]` in one step.
- `Matrix.realify` (`TauCeti/LinearAlgebra/Matrix/Realify.lean`): `A.realify = [[Re A, −Im A], [Im A, Re A]]`, with `Matrix.realify_mul`, `Matrix.realify_one`, `Matrix.realify_add` and the algebra homomorphism `Matrix.realifyAlgHom`. This is the block matrix `Aᴿ` of 3.1 and its "compatibility with multiplication".

The smallest change: in 1.1 cite `TauCeti.norm_fourierCoeffOn_le` for the pointwise sup bound and keep as targets the `L¹` bound `|c_n| ≤ w⁻¹∫|g|` and the almost-everywhere form; in 3.1 define nothing, cite `Matrix.realify` and `Matrix.realify_mul`, and keep as targets the compatibility with matrix-vector products (the library has only `dotProduct_realify_mulVec`) and the four norm inequalities, which the library does not have. Add a Tau Ceti row to the supplier table.

## R03 (P2) — The folder has no `Suggested.lean`, although the headline bounds are statable at the pins

The acceptance test of the roadmap is missing, so nothing fixes the carriers and binder forms of the tail, alias and enclosure bounds that the open roadmap CertifiedModularFunctionComputation already consumes by section number. The statements elaborate against the pinned Mathlib and Tau Ceti with `sorry` as the only warning; for example the tail bound of 1.2:

```lean
theorem norm_sub_taylor_partialSum_le (H : ℂ → ℂ) (ρ M r : ℝ) (hρ : 0 < ρ)
    (hH : DiffContOnCl ℂ H (Metric.ball 0 ρ))
    (hM : ∀ z ∈ Metric.sphere (0 : ℂ) ρ, ‖H z‖ ≤ M) (hr : 0 ≤ r) (hrρ : r < ρ)
    (N : ℕ) (q : ℂ) (hq : ‖q‖ ≤ r) :
    ‖H q - ∑ n ∈ Finset.range N, (iteratedDeriv n H 0 / n.factorial) * q ^ n‖
      ≤ M * (r / ρ) ^ N / (1 - r / ρ) := by sorry
```

I elaborated this, the alias bound of 2.1 on `ZMod.dft` with `[NeZero N]` and `k < N`, the enclosure of 3.2 for `Matrix n n ℝ` in the `∞` operator norm (`open scoped Matrix.Norms.Operator`), and `‖A‖ ≤ ‖A.realify‖ ∧ ‖A.realify‖ ≤ √2 * ‖A‖` for `A : Matrix n n ℂ`; none needed a definition. The smallest change: add `Suggested.lean` with these four headline statements (after R01 and R02, the geometric alias bound and the norm inequalities) and the module docstring in the usual form; README Checks and the one-lemma facts of 3.3 do not belong in it.

## C01 — 2.1 names SamplingAndDiscreteFourierAnalysis §1.1 as a need, but that section is Parseval's identity, which the route does not use

The route of 2.1 interchanges a summable series with a finite sum and applies orthogonality of characters, which is Mathlib's. SamplingAndDiscreteFourierAnalysis §1.1 is `dft_inner`, `∑ conj(Φ̂) Ψ̂ = N ∑ conj(Φ) Ψ`. Cite that roadmap's Conventions for the DFT normalization, as the supplier table already does, and drop §1.1 from the *Needs:* line.

## C02 — Two supplier rows are consumed by no target

QSeriesPartitionsAndMockModularForms §§8.1, 8.4a and ModularFormsPartII §7.3 exist as cited, but no *Needs:* line mentions them. The only place they could enter is the sentence of 1.3, "The factorization is a hypothesis, or an output consumed from an exact expansion theorem", which names no theorem. Either name §8.4a there as the expansion theorem meant, or say in the table that the two rows describe where consumers obtain the hypothesis of 1.3 and are not prerequisites.

## C03 — The residual theorem 3.2 consumes is not real-only at the pin, so the complex enclosure does not need realification or the factor `√2`

3.2 calls it "the exact real residual theorem" and bounds complex coordinates by `√2 δ/(1−η)`. The pinned realisation, `Matrix.det_ne_zero_and_norm_inv_mulVec_sub_le` (`TauCeti/Analysis/Matrix/ApproximateInverse.lean`), is stated for square matrices over any normed field; I checked that it applies verbatim to `Matrix n n ℂ`. With the bounds `a, β, η₀, δ₀, s` taken in the complex `∞`-norms the same argument gives disks of radius `δ/(1−η)`. If the realified route is kept because the certificates are real rational data, say so, and state the direct complex form beside it.

## C04 — The first paragraph of 3.3 is two Mathlib lemmas, so as a target it asks an implementer for nothing

"Infer `FiniteDimensional ℂ V`" is `FiniteDimensional.of_injective` and "prove `finrank ℂ V ≤ d`" is `LinearMap.finrank_le_finrank_of_injective` (it closed in one step for `S : V →ₗ[ℂ] (Fin d → ℂ)`). Name the two lemmas in the sentence and present the paragraph as the citation it is; the contraction argument and the cautions that follow are the content of 3.3.

## C05 — The Conventions ask for holomorphy on a neighbourhood of the closed disk, more than the library's Cauchy estimate needs

"We require a neighborhood of the closed disk, rather than merely holomorphy on the open disk" narrows every statement of Layers 1–2. Mathlib's `Complex.norm_iteratedDeriv_le_of_forall_mem_sphere_norm_le` (`Mathlib/Analysis/Complex/Liouville.lean`) gives `‖iteratedDeriv n f c‖ ≤ n! · C / Rⁿ`, that is `|a_n| ≤ M ρ^(−n)`, for `f` holomorphic on the open disk and continuous on its closure (`DiffContOnCl`). State the hypothesis in that form and cite this lemma for the coefficient estimate; the References cite only the circle-integral formula.

## C06 — The Check on `E4Discriminant.lean` attributes the hypothesis `4 ∣ k` to both declarations

At the pin, `ModularForm.linearIndepOn_E₄_pow_mul_discriminant_pow` holds for every integer weight `k` with no divisibility hypothesis; only `ModularForm.existsUnique_finsupp_E₄_discriminant` assumes `4 ∣ k`. Say so, and give both names with their namespace.

## C07 — "The checker" is never defined

1.1 speaks of "a rational checker input", the Checks of "this checker" and "the checker yields **no certificate**". The roadmap states theorems, and no procedure is specified anywhere in it, so the reader cannot tell what object these sentences are about. Phrase them as statements about the hypotheses: "when `η ≥ 1` the hypothesis of 3.2 fails and nothing is concluded; in particular singularity of `A` does not follow".

## C08 — In 3.2 the hypothesis `η < 1` is attached to two inequalities that do not use it

"When `η < 1`, prove `|I−RA|∞ ≤ η`, `|R(b−Ac̃)|∞ ≤ δ`": both follow from the triangle inequality and submultiplicativity for all nonnegative data (`|I−RA| ≤ |I−RA₀| + |R||A₀−A| ≤ η₀ + sa`). Only the conclusion `|c−c̃|∞ ≤ δ/(1−η)` needs `η < 1`; move the hypothesis there.

## N01 — Library names and process words

`fourierCoeffOn` is deprecated at the pin in favour of `AddCircle.fourierCoeffOn`; `normalizedDerivOfComplex_E₄` is `Derivative.normalizedDerivOfComplex_E₄`. "The inspected Tau Ceti …", "the inspected native …" and "source-checked" describe how the text was written and would be dropped.

## N02 — The layer statements carry no locators

The sources are cited only in the References. The claims they support could carry the numbers: DLMF (1.9.31) for the Cauchy formula for derivatives and (1.9.48) for `a_n = f⁽ⁿ⁾(z₀)/n!` in the Conventions, the complex coefficient formula of DLMF §1.8(i) in 1.1, and Rump, Theorem 10.2, p. 339 in 3.2.

## N03 — The Summary states no headline theorem

It lists topics; one or two of the bounds with their hypotheses (the tail bound of 1.2, the enclosure of 3.2) would let a reader see what is proved. The Checks collected under "Dependency DAG and checks" would be easier to use beside the sections they test.

## N04 — Two terms are used without definition

"The real-period slice" in 1.3 (apparently the part of the strip with `0 ≤ Re τ ≤ w`) and "Jordan logarithmic expansions" in the Conventions.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions, Cauchy estimate | `H = 1/(1−q)`, `ρ = 1/2` | `a_n = 1`, `M = 2`, `M ρ^(−n) = 2·2ⁿ ≥ 1` | holds | C05 (hypothesis) |
| 1.1 `L¹` and sup bounds | `g = 1`, `n = 0`; `g = e(x/w)`, `n = 1` | `c_0 = 1 ≤ 1`; `c_1 = 1 ≤ B = 1` (sharp) | holds | R02 |
| 1.2 tail bound | `H = 1/(1−q)`, `ρ = 1/2`, `r = 1/4`; `N = 0`; `r = 0` | bound `4·2^(−N)`, exact tail `(4/3)·4^(−N)`; `N = 0`: `M/(1−t) ≥ M`; `r = 0, N ≥ 1`: both `0` | holds | none |
| 1.2 differentiated remainder | `N = 1`, `t = 1/2` | `Σ_{n≥1} n t^(n−1) = 4`; formula `1/(1/2) + (1/2)/(1/4) = 4` | holds | none |
| 1.3 shifted tail | `α = −1`, `α = 1`, `y ∈ [y₀, y₁]` | `sup e^(−2παy/w)` is at `y₁` for `α < 0`, at `y₀` for `α ≥ 0`; equals `Cα` | holds | C02 |
| 2.1 alias identity | `H = q^N`, `k = 0`; `N = 1` | `d_0 = r^N`, `a_0 = 0`, series gives `a_N r^N`; `N = 1`: `d_0 = H(r) = Σ a_n rⁿ` | holds | R01, C01 |
| 2.1 alias bound | `H = 1/(1−q)`, `ρ = 1/2`, `r = 1/4`, `N = 2`, `k = 0` | error `r²/(1−r²) = 1/15`; bound `2·(1/4)/(3/4) = 2/3` | holds | R01 |
| 2.2 perturbed samples | triangle inequality, `ε_j = ε` | `|d̃_k − d_k| ≤ N⁻¹Σε_j = ε`; factor `r^(−k)` on both terms | holds | none |
| 2.3 demodulation | `τ_j = wj/N + iy` | `e(τ_j/w) = rζ^j`, `|e(−ατ_j/w)| = e^(2παy/w)`; stated bound is an equality | holds | none |
| 3.1 norm inequalities | `v = (1+i)`; `A = [1+i]`; empty matrix | `|vᴿ| = 1 ≤ √2 ≤ √2·1`; `|A| = √2 ≤ |Aᴿ| = 2 = √2·√2`; empty: all `0` | holds, sharp | R02 |
| 3.2 enclosure | `A₀ = R = I`, `a = 0`, `η₀ = 0`; `A = 0` | `η = 0`, `δ = δ₀ + β`, bound `|b₀−c̃| + β`; `A = 0`: `|I| = 1`, not `< 1` | holds | C03, C08 |
| 3.3 injectivity from contraction | `Sv = 0` | `|v| ≤ η|v|`, `η < 1`, so `v = 0`; finrank bound by one Mathlib lemma | holds | C04 |
| Checks: `E₄`, `Δ` coefficients | first three terms | `1 + 240q + 2160q²`; `q − 24q² + 252q³` | hold | C06 |

- Source locators checked against the text: 4 (DLMF §1.8(i) coefficient formula, DLMF §1.8 text line 214; DLMF (1.9.31) and (1.9.48), DLMF §1.9 text lines 1345 and 1995; Rump Theorem 10.2, Rump2010 line 2057, page 53 of the author’s copy of an article starting at p. 287, so printed p. 339).
- Library declarations opened at the pins: 14 (Mathlib `AddCircle.fourierCoeffOn`, `ZMod.dft_apply`, `ZMod.dft_dft`, `DifferentiableOn.hasFPowerSeriesOnBall`, `DifferentiableOn.circleIntegral_one_div_sub_center_pow_smul`, `Complex.norm_iteratedDeriv_le_of_forall_mem_sphere_norm_le`, the four `Complex` norm lemmas of `Analysis/Complex/Norm.lean`, `Derivative.normalizedDerivOfComplex_E₄`, `FiniteDimensional.of_injective`; Tau Ceti `TauCeti.norm_fourierCoeffOn_le`, `Matrix.realify`, `Matrix.det_ne_zero_and_norm_inv_mulVec_sub_le`, the two `ModularForm` declarations of `LevelOne/E4Discriminant.lean`).
- Cross-roadmap citations resolved on main: 6 (SamplingAndDiscreteFourierAnalysis Conventions, §1.1, Layer 5; IntervalArithmeticAndVerifiedEnclosures §5.1; QSeriesPartitionsAndMockModularForms §§8.1, 8.4a; ModularFormsPartII §7.3).
- Dependency check: `depcheck: 34 roadmaps, 157 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: one failed, the folder has no `Suggested.lean` (R03); there is no module to build.
- Elaboration: a probe with four `sorry` statements (1.2, 2.1, 3.2, 3.1 norms) and three one-lemma examples (complex residual bound, sup bound of 1.1, `finrank ≤ d`) elaborates with `sorry` as the only warning; `#check` comparison of signatures does not apply, the folder declaring nothing.
- Downstream use: tail bound of 1.2, 6 clauses: `H` holomorphic → Mathlib `DiffContOnCl`; `a_n` → `iteratedDeriv`; `M` on the circle → hypothesis; `r < ρ` → hypothesis; partial sum → `Finset.range`; bound → 1.2.
- Downstream use: coefficient extraction of 2.2 (consumed by CertifiedModularFunctionComputation §2.1), 5 clauses: samples → 2.1; normalized DFT → Mathlib `ZMod.dft`; alias identity → FastAndNonequispacedFourierTransforms §5.1 (R01); geometric bound → 2.1; perturbation → 2.2.
- Downstream use: enclosure of 3.2 (consumed by CertifiedModularFunctionComputation §3.1), 5 clauses: exact solution `Ac = b` → hypothesis; the five bounds → hypotheses; `η`, `δ` → 3.2; residual theorem → IntervalArithmeticAndVerifiedEnclosures §5.1, realised by `Matrix.det_ne_zero_and_norm_inv_mulVec_sub_le`; norm → `Matrix.Norms.Operator`.

Overlap check: read CertifiedModularFunctionComputation, ModularCovariantDifferentialEquations, FastAndNonequispacedFourierTransforms, SamplingAndDiscreteFourierAnalysis; the aliasing formula for equispaced samples is shared with FastAndNonequispacedFourierTransforms §5.1, which owns it (R01); CertifiedModularFunctionComputation consumes this roadmap's §§1.1, 2.1–2.2, 3.1–3.2 and owns nothing of it; nothing else shared. Ownership against the open pull requests was searched by object (realification, sampled DFT, aliasing) with the roadmap search; no other owner found.

Source independence: 6 passages compared with 3 sources (DLMF §1.8, DLMF §1.9, Rump 2010), none shared; largest share DLMF, 2 of 4 locators; contents compared with DLMF Chapter 1 §§1.8–1.9: independent.

Research link: Layer 3 is a conditional form of the residual enclosure of Rump 2010, Theorem 10.2; Layers 1–2 supply the tail and sampling bounds that the open roadmap CertifiedModularFunctionComputation uses for the Fourier collocation of Berghaus–Monien–Radchenko 2022. Rests on the README's references and that roadmap's text; the 2022 paper was not read.

## Not verifiable

- Serre, *A Course in Arithmetic*, Chapter VII §3.2: no legal copy was looked for beyond the sources service; the locator agrees with the one in the docstring of `TauCeti/NumberTheory/ModularForms/LevelOne/E4Discriminant.lean`, and no target rests on it.
- The description's statement that hosted CI passed at this head: not checked.

## Source issues

- **Gap** in Rump2010 at Theorem 10.2, p. 339: the source says the bound holds whenever the defect has norm below one in some matrix norm; it should be a matrix norm compatible with the vector norm in which the error is measured; affects nothing.

## For the human reviewers

- **Scope.** The README says its bounds are "explicit elementary deductions"; no refereed source is cited that states them. Its sources are DLMF §§1.8–1.9, Rump 2010 (Theorem 10.2) and Serre for one example; the one consumer found is the open roadmap CertifiedModularFunctionComputation.
