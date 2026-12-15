# Review of FourierCosineSineAndHankelTransforms (pull request #6097 at f95c1e1)

**Verdict:** needs changes

**Summary.** One change is needed, and it is small: the new prose target of 5.1 that writes the Hankel convolution through the translation, `(f # g)(x) = ∫ τ_x f(y) g(y) dm_ν(y)`, is stated for all `f`, `g` and `x`, and it fails for a non-integrable `f`. Every finding of the previous review is repaired, every Lean statement and every Check I recomputed holds, and `Suggested.lean` elaborates with `sorry` as its only warning. There are two small corrections and one format note. None of the six books cited can be read legally, so their locators remain unchecked; that and the relation of the Lean file to the author's own formalization are left to the human reviewers.

## R01 (P2) — The second form of "Convolution through the translation" in 5.1 has no hypothesis on `f` and `g`, and it is false without one.

The bullet says "`(f # g)(x) = ∫ τ_x f(y) g(y) dm_ν(y)` by Fubini and the symmetry of `D_ν` (5.2)" (5.1, line 508), with no condition on `f`, `g` or `x`. Both sides are Bochner integrals with the junk value `0`, and the Conventions promise that every statement carries an integrability hypothesis; a consumer who rewrites a convolution by this bullet has nothing to check.

An instance on which it fails: `ν = 1/2`, where `D_ν(x, y, z) dm_ν(z) = z dz/(2xy)` on `|x − y| < z < x + y`; `f(z) = 1/|z − 1|`, `g = 1_(0,1)`, `x = 1/2`. By the first form, `(f # g)(1/2) = ∫ f(y) τ_y g(1/2) dm_ν(y)`, and `τ_y g(1/2)` is continuous in `y` with value `3/8` at `y = 1`, so the integrand is not integrable near `y = 1` and the left side is `0`. On the right, for `0 < y < 1/2` the kernel lives on `(1/2 − y, 1/2 + y) ⊂ (0, 1)`, so `τ_{1/2} f(y) = y⁻¹ ∫ z/(1 − z) dz > 0` is a genuine value, and for `1/2 < y < 1` it is the junk `0`; the right side is `∫₀^{1/2} τ_{1/2} f(y) dm_ν(y) > 0`.

The smallest repair is the hypothesis under which Fubini applies: for `f ∈ L^p(dm_ν)` and `g ∈ L^q(dm_ν)` with `1 ≤ p, q ≤ ∞` and `1/p + 1/q ≥ 1`, the identity holds for almost every `x > 0` (by Young's inequality of 5.3 for `|f|`, `|g|`, the double integral converges absolutely for those `x`). With these hypotheses the statement elaborates against the file as it stands (`∀ᵐ x ∂hankelMeasure ν, hankelConvolution ν f g x = ∫ y, hankelTranslation ν x f y * g y ∂hankelMeasure ν`). The first form of the bullet, `∫ f(y) τ_y g(x) dm_ν(y)`, needs nothing: it closes by unfolding the two definitions and pulling the constant `f(y)` out of the inner integral.

## C01 — The module docstring gives "a one-step corollary" as the reason the `L²` agreement of 1.3 has no Lean name; the reason is a missing carrier, and an existential form can be stated.

The Summary lists "the agreement of their unitary extensions to `L²(0, ∞)` with the integrals" among the results, and the docstring files it with the prose headlines that are "a one-step corollary of a stated theorem or of a supplier". As 1.3 states it, `U_c` is the unitary extension of SpecialFunctionsMotionGroupsBessel §5.2, which has no declaration at the pins or in that roadmap's Lean file; that is what the docstring should say of this headline.

If a Lean statement is wanted, the existence form elaborates against the file: there is `U : Lp ℂ 2 (volume.restrict (Ioi 0)) ≃ₗᵢ[ℂ] Lp ℂ 2 (volume.restrict (Ioi 0))` with `U (U g) = g` for all `g` and `U (hf.toLp f) =ᵐ fourierCos f` for every `f` in `L¹ ∩ L²` of the half-line. By the density argument of 1.3 such a `U` is unique, so the statement loses nothing; the same for the sine.

## C02 — The README cites Sneddon (5-2-8) for the kernel bound at complex `ν`; the docstring of the same statement says Sneddon has real `ν`.

In 2.1 (line 240) the bound is stated "for complex `ν` with `Re ν ≥ −1/2`" with the locator "(Sneddon (5-2-8), p. 301)"; the docstring of `exists_sqrt_mul_norm_besselJ_le` adds "for real `ν`". Add the same three words in the README, as 1.5 does for the complex-parameter pairs; the proof route already treats complex `ν` separately.

## N01 — The bullet of 5.1 on the convolution through the translation cites 5.2 for the symmetry of `D_ν`, and the needs line of 5.1 lists nothing of 5.2.

The symmetry is immediate from the definition of the kernel (Heron's expression and the triangle condition are symmetric), so the reference "(5.2)" can go; or move the bullet to 5.3, whose needs line has 5.1 and 5.2 and whose Young inequality the repaired statement uses.

## Verified sound

Earlier findings (the review at `ada8ff2`).

| earlier remark | passage at this head | status |
|---|---|---|
| R01 no translation operator | 5.1: "`τ_y f(x) = ∫ f(z) D_ν(x, y, z) dm_ν(z)`"; 5.3 adds the transform rule and the contraction, both in Lean | repaired; one new bullet is R01 above |
| R02 kernel of 2.2 | "`π (r r₀)^{1/2} D_K(r) = sin(K(r − r₀))/(r − r₀) + sin(K(r + r₀) − 2φ)/(r + r₀)`" | repaired |
| R03 sign of the exponent in 4.2 | "four Gamma functions times `(b/a)^{s}`" | repaired |
| C01 first step of the route of 4.2 | "Take first `Re μ, Re ν > −1/2` and `Re λ > 0`" and the continuation in `(μ, ν, λ)` | repaired |
| C02 build order | "with one exception. 1.3 uses the orders `±1/2` of 2.1" | repaired |
| C03 count of consumed bullets | description: "7 bullets are marked consumed" | repaired |
| N01 Parseval forms of 1.3 | route by the bridge and Tau Ceti's Parseval identity, with its own needs clause | applied |

Adversarial table (recomputed in floating point: power series and Hankel expansion for `J_ν`, series for `𝐅` and `₀𝐅₁`, Simpson quadrature).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 bridge, definitions | `1_(0,1)` at `ξ = 1/4`, `1/2`; `e^{−2πx}` at `1/2`; Debnath–Bhatta scaling at `k = 1.3`; odd fold | `1.273240` thrice; `0.254648`; `0.296611` vs `0.743494`, ratio `2.506628`; `I·𝓕f_o = fourierSin f` | holds | none |
| 1.2 inversion | `1_(0,1)` at `x = 1` by the Dirichlet integral; `e^{−2πx}` at `x = 1`; `δ > x` in the Lean hypothesis | `(1/π)(π/2) = 1/2`; `e^{−2π}` by the Cauchy pair; a larger window implies the smaller one | holds | none |
| 1.3 `L²` transforms | `e^{−2πx}`; Gaussians at `ξ = 0.6`; conjugation `g ↦ r^{−1/2} g`, `k = 2πξ` | `0.0795775` both sides; `0.193631` (quadrature and value), `0.322719`; conjugate is `fourierCos g(ξ)` exactly | holds | C01 |
| 1.4 convolution | `e^{−x}`, `1_(0,1)`, `ξ = 0.3`; extension by zero; sine–sine sign | `0.4432636` by quadrature and product; control `0.1655950`; `𝓕(f_o ⋆ g_o) = −fourierSin f·fourierSin g` | holds | none |
| 1.5 pairs | `a = 0.7 + 0.4i`, `ξ = ±0.35`, `0` | `0.332061 − 0.129570i`, `0.097254 − 0.120359i`, `0.143069 − 0.823555i` (quadrature too); `0.429570 − 0.519261i`; `16.997452 + 6.407591i` | holds | none |
| 2.1 kernel bound, convergence | `ν = 1`, `−1/2`, `−3/4`; orders `±1/2` at `k = 1.7` | `0.825031` at `2.1659`; `0.797885`; `1.46672`, `4.63865`, `14.6687`; `0.1573135`, `0.2674330` two ways | holds | C02 |
| 2.1 Mellin form | supplier statement at `t f(t)`; DLMF 10.22.43 at `μ = s − 1` | `H = 2^{s−1} Γ((ν + s)/2)/Γ((ν − s)/2 + 1)`; `mellin(t f)(1 − s) = mellin f(2 − s)` | holds | none |
| 2.2 inversion | `D_K` at `ν = 0.3`, `r₀ = 1/2`, `K = 400`, `r = 0.51`; `ν = −1/2`; DLMF 10.22.63 | closed form `−48.07685`, direct quadrature `−48.07686`, leading form `−48.07613`, bare Dirichlet `−24.08977`; `1`, `1/2`, `0` | holds | none |
| 2.3 Parseval | `ν = 0`, Gaussian; domination | `H_0 e^{−r²/2}(1.3) = 0.4295574 = e^{−0.845}`; `A² r^{1/2}|f| k^{1/2}|g|` | holds | none |
| 3.1 rules | `f = r² e^{−r}`, `ν = 0.6`, `k = 1.3`, `c = 1.8`; `ν = 1`; `ν = 0` | `0.418280` both; `0.215106` both; `0.430724` both; `0.375033` both; `0 = 0` | holds | none |
| 3.2 Bessel operator | same `f`; `f = r^{−ν} e^{−r}`; simplified conditions for `0 < ν < 1` | `−0.0597238` both; `0.463385`, `−0.573730`, difference `1.037116`; `f = o(log(1/r))`, `r J′_ν = O(r^ν)` | holds | none |
| 4.1 Ferrers form | four parameter sets incl. `ν = −2, −1`; `μ = 0`; `μ = ν + 1`; degree-two identity; complex `a` | `0.3484837`, `0.3571705`, `0.2058390`, `0.1310113` (formula and quadrature); `0.4295960`; `0.4398487` both; `0.6466950` both; `x ∈ D` | holds | none |
| 4.2 Weber–Schafheitlin | `(1.3, 0.6, 0.7, 2, 1)`; `(3, −0.9, 0.5, 2, 1)`; `ν = −1`; `λ = 1`; Sonine; exchanged | `0.368158` both; `−0.197681` both; `−0.240697` both; `0.415337`; `0.265165` both; `0.099790` both | holds | none |
| 4.3 radial pairs | Poisson kernel at `n = 2`; `α = 0`, `1` | `0.606531`, `0.135335`; `0.165729` both; `0.102252` both; control `0.226963` | holds | none |
| 5.1 definitions, translation | `ν = ±1/2`, `0.3`; mass of `D_ν`; `τ_{0.9} e^{−r²/2}(1.4)`; kernel at nonpositive arguments | `0.583332`, `−0.128844`, `0.525413`; mass `1` at four `ν`; `0.322020`, `0.333614` (angle and kernel forms); kernel `0` | holds | none |
| 5.1 convolution through the translation | Gaussians at `x = 1.4`; `f = 1/|z − 1|`, `g = 1_(0,1)`, `x = 1/2`, `ν = 1/2` | `0.216596`, `0.24880`; left side `0` (junk), right side `> 0` | second form fails without hypotheses | R01 |
| 5.2 product formula | `x = 1`, `y = 1.5`, `t = 0.7`, `ν = 0.5, 0.3, −0.2, 2`; constant by `z dz = xy sin θ dθ` | `0.760285`, `0.726904`, `0.580216`, `0.874589` both sides; constant product `1`; control `2.641` | holds | none |
| 5.3 translate, contraction, convolution, Young | Gaussian, `y = 0.9`, `k = 1.1`; `p = 1, 2, ∞`; `1_(0,1)` at `k = 2.3`; `r = ∞` | `0.461144` both, `0.44849`/`0.44850`; `1.000000`; `0.242311 ≤ 0.353553`; Euclidean `3.432656`; `0.0223190`; `0.0707355` | holds | none |
| 6.1 finite transform | `f = r²(1 + r)` at `ν = 0, 1, 2.5`; `r(1 − r²)` at `j_{1,2}`; `1 + r²`; Fourier–Bessel sum | `1.854930`, `1.379407`, `−0.0635345` both; `0.342227` both; `0.863510` vs `−1.633409`; `0.215877`, `0.611396`; `0.99986` | holds | none |

Supplier citations (each opened this round: on main, or at the head of the open pull request that adds the roadmap).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | FourierTransformPositivityInversionAndClassicalPairs §1.1 | yes (open head) | yes | `L¹ → C₀`, norm one |
| 1.2 | AnalyticNumberTheoryPartIII §7.3 | yes | yes | integrable, bounded variation on a window |
| 1.2 | FourierTransformPositivityInversionAndClassicalPairs §1.3 | yes (open head) | yes | Fourier form of §7.3, consumed there |
| 1.3, 2.3 | SpecialFunctionsMotionGroupsBessel §5.2 | yes | yes | unitary involution for `ν > −1`; definition identical line for line |
| 1.5 | FourierTransformPositivityInversionAndClassicalPairs §2.2 | yes (open head) | yes | `n = 1` |
| 2.1 | SpecialFunctionsBessel §§6.2, 6.5, 11.2 | yes | yes | 10.7.8; 10.14.4 for `ν ≥ −1/2`; 10.22.43 |
| 2.1 | MellinTransformOnWeightedSpaces §5.1 | yes (open head) | yes | Hankel kernel named there as an instance |
| 2.2 | SpecialFunctionsBessel §§6.2, 11.1 | yes | yes | 10.22.5 among the primitives 10.22.3–10.22.7 |
| 2.2 | AnalyticNumberTheoryPartIII §7.3 | yes | yes | its Dirichlet-kernel route |
| 3.1, 6.1 | SpecialFunctionsBessel §1.5 | yes | yes | 10.6.1–10.6.2 |
| 4.1 | SpecialFunctionsBessel §11.2 | yes | yes | 10.22.49 on `Re(μ + ν) > 0`, used at `μ + 1` |
| 4.1 | SpecialFunctionsHypergeometric §§5.1, 7.1 | yes | yes | 15.8.1; 15.8.13–15.8.28, third parameter outside `{0, −1, …}` |
| 4.1 | SpecialFunctionsLegendre §§1.1–1.2 | yes | yes | `ferrersP`, holomorphic on `D` |
| 4.2 | SpecialFunctionsBessel §§6.2, 11.2 | yes | yes | 10.22.43; the Mellin–Parseval route of 10.22.64; 10.22.56 listed as not treated there |
| 4.2 | AnalyticNumberTheoryPartIII §8.1 | yes | yes | rectangles with finitely many poles |
| 4.2 | MellinTransformOnWeightedSpaces §4.1 | yes (open head) | yes | polarized form on `X_c ∩ X²_c` |
| 4.3 | SpecialFunctionsMotionGroupsBessel §5.3 | yes | yes | radial formula with weight `r^{n/2}` |
| 4.3 | SpecialFunctionsBessel §11.1 | yes | yes | 10.22.19 among 10.22.13–10.22.26 |
| 4.3 | FourierTransformPositivityInversionAndClassicalPairs §§2.1–2.2 | yes (open head) | yes | constants recomputed: `e^{−k}`, `2^α Γ(α + 1) k^{−α−1} J_{ν+α+1}(k)` |
| 5.2 | SpecialFunctionsBessel §4.3 | yes | yes | 10.23.8 for `J`, `ν ∉ {0, −1, …}` |
| 5.2 | LaguerreJacobi §6.2 | yes | yes | orthogonality for `−1/2 < λ`, `λ ≠ 0` |
| 5.3 | SpecialFunctionsBessel §6.5 | yes | yes | 10.14.4 |
| 6.1 | SpecialFunctionsBessel §10.7 | yes | yes | `ν ≥ −1/2`, bounded variation |

- Source locators checked against the text: DLMF 10.22.19, 10.22.43, 10.22.49, 10.22.56, 10.22.63 (DLMF10.22 lines 786–790, 1781–1786, 2002–2006, 2274–2278, 2526–2528) and 15.8.17 (DLMF15.8 lines 874–879); the README's forms agree, 10.22.56 after the stated exchange. No book locator could be checked.
- Library declarations opened at the pins (Mathlib `9a422c5`, Tau Ceti `f98bd9c`): Mathlib `Real.fourier_mul_convolution_eq` (`Mathlib/Analysis/Fourier/Convolution.lean`), `integral_comp_mul_left_Ioi`, `Complex.besselJ`, `Complex.regularizedGaussHGFun`, `Complex.regularizedHGFun`; Tau Ceti `MeasureTheory.Integrable.integral_inner_fourier_fourier`, `fourier_exp_neg_mul_abs`, `besselJ_neg_one_half`, `besselJ_one_half`, `hasDerivAt_besselJ`, `besselJ_sub_one_sub_besselJ_add_one`, `besselJ_ode`. Tau Ceti has no cosine, sine or Hankel transform.
- Cross-roadmap citations resolved: 23 rows above, 17 on main and 6 at the heads of the two open pull requests the description names as suppliers; the three consumer roadmaps named under Downstream consumers cite the sections this README says they use.
- Dependency check: `depcheck: 30 roadmaps, 120 edges, 0 problem(s)`; no UPWARD or CYCLE line. The pull request changes nothing outside the folder.
- Elaboration: `Suggested.lean` elaborates with 24 `sorry` warnings and nothing else. Each of the 24 theorems was tried with `first | rfl | simp | infer_instance | simp [the definitions]` on a scratch copy; none closes. The 35 elaborated signatures were compared with the README statements; every hypothesis is an explicit binder.
- Headline theorems (from the Summary): bridge, cosine and sine inversion, cosine convolution, the four pairs, kernel bound, absolute convergence, continuity, Hankel inversion, Parseval, derivative rule, Bessel operator, Ferrers form, Weber–Schafheitlin, product formula, transform of a translate, contraction, convolution theorem, Young, finite Bessel operator: all stated. The `L²` agreement: C01.
- Downstream use: Hankel inversion (Downstream consumers, the wavelet and index-transform roadmaps), 7 clauses: `ν ≥ −1/2` → hypothesis; `r^{1/2} f ∈ L¹` → `IntegrableOn`; bounded variation → Mathlib `BoundedVariationOn`; one-sided limits → hypotheses; `H_ν` → `hankelTransform` (2.1); `J_ν` → Mathlib `Complex.besselJ`; truncated integral → interval integral.
- Downstream use: Bessel wavelet transform on the Hankel translation and convolution (Downstream consumers), 7 clauses: `ν > −1/2` → hypothesis; `dm_ν` → `hankelMeasure`; `D_ν` → `hankelTriangleKernel`; `f̃` → `hankelTransformNormalized`; `#` → `hankelConvolution`; `τ_y` → `hankelTranslation` with its transform rule and contraction (5.3); `#` through `τ` → 5.1, hypotheses missing (R01).

Overlap check: read ContinuousWaveletAndWeinsteinTransforms, KontorovichLebedevTransform, MehlerFockAndOtherIndexTransforms, FractionalIntegralsAndAbelIntegralEquations, StieltjesTransform, MellinTransformOnWeightedSpaces, FourierTransformPositivityInversionAndClassicalPairs, SpecialFunctionsBessel, SpecialFunctionsConfluent, SpecialFunctionsStruve; shared objects: `hankelTransform` and its `L²` theory, owner SpecialFunctionsMotionGroupsBessel §5.2 (copied and consumed here); the Layer 5 definitions, owner this roadmap (copied verbatim, and cited by section, in ContinuousWaveletAndWeinsteinTransforms); the Mellin form of `H_ν`, owner MellinTransformOnWeightedSpaces §5.1 (consumed); DLMF 10.22.56, which SpecialFunctionsBessel lists as not treated, owner this roadmap (4.2). Nothing has two owners.

Source independence: 6 formulas compared with 1 source (DLMF), none shared beyond the formula; no prose passage could be compared, since none of the six books is readable; largest share Debnath–Bhatta, 16 of 39 paged book locators; contents not compared with Debnath–Bhatta (table of contents not readable); by its locators' numbering Layer 1 draws on its §§2.13–2.14 in another order, 3.2 on §7.3 and 6.1 on Ch. 13, while Layers 2, 4 and 5 cite other books.

Research link: Layer 5 is the Hankel convolution structure that Upadhyay–Maurya (2025) use for the Bessel wavelet transform and that the README's Beyond section relates to the Hankel hypergroup (Kingman, Hirschman); Layers 1, 2 and 4 are prerequisites of the index transforms named under Downstream consumers. Rests on the README only.

## Not verifiable

- Debnath–Bhatta 2015 (all locators of Layer 1, 3.2, 6.1): the publisher's page is not open; no legal copy found.
- Sneddon 1972 (2.1, 2.2, 3.1, 3.2, 6.1) and Lebedev 1965 (2.2, 6.1): no legal copy found by title.
- Oberhettinger 1972, entry 5.6, p. 45 (4.1) and Upadhyay–Maurya 2025 (2.2, 2.3, Layer 5): paywalled publisher.
- Erdélyi et al., vol. 2, 8.11 (9), p. 48 (4.2): no file could be fetched from the Caltech repository.
- Checks not recomputed: the nested quadratures `0.1760860` of 2.3 and `0.0214740`, `0.0219903` of 5.3; the value `0.970394 + 0.632530i` of the continued `𝐅` in the control of 4.2; the value `0.281929 + 0.204834i` in the control of 4.1.

Automatic checks set aside as false positives: the comment that heads the `#check` lines pinning Mathlib declarations in `Suggested.lean` was reported as a section heading with no declaration under it; the lines under it pin library declarations, which the file may do, and the heading is not a layer of the roadmap.

## Source issues

- none

## For the human reviewers

- Not tested: Debnath–Bhatta 2015 has the largest share of the book locators (16 of 39); neither its text nor its table of contents could be read, so wording and arrangement were not compared with it, nor with the other five books.
- Licence: the README's Prior formalization section says lean-SFIT (Apache 2.0, the pull request author's repository, commit `33d8c89`) holds the definitions of 5.1 and proofs of Layers 1–3 and 6; whether `Suggested.lean` is adapted from it was not checked.
- Scope: all six references are textbooks or tables (1954–2025); the only research-level link the README gives is the Bessel wavelet and Hankel hypergroup line in Layer 5 and its Beyond section.
