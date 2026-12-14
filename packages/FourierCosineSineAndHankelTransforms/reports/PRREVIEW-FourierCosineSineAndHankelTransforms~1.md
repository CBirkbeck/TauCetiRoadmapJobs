# Review of FourierCosineSineAndHankelTransforms (pull request #6097 at ada8ff2)

**Verdict:** needs changes

**Summary.** Changes are needed, all of them small: every stated theorem and every Check I recomputed holds, and `Suggested.lean` elaborates with `sorry` as its only warning. The three findings are that Layer 5 announces a Hankel translation and never defines the operator, and that two proof routes each contain one false sentence (a missing factor `(r r₀)^{−1/2}` in the kernel of 2.2, and the sign of the exponent of `b/a` in 4.2). There are three small corrections and one format note. None of the six books cited could be read legally, so their locators are unchecked; that and the relation of the Lean file to the author's own formalization are left to the human reviewers.

## R01 (P2) — Layer 5 is called the Hankel translation, but no translation operator is defined and none of its properties is a target.

The Summary says the roadmap "builds the Hankel translation for `ν > −1/2`", Layer 5 is titled "Hankel translation and convolution", and the Downstream consumers section says a companion roadmap "builds the Bessel wavelet transform on the Hankel translation and convolution of Layer 5". A reader who wants to write a Bessel wavelet `ψ_{b,a}`, which is a dilate of a translate of `ψ`, finds in 5.1 the kernel `D_ν`, the measure, the normalized transform and the convolution as a double integral, and no operator `τ_y`; 5.2 and 5.3 state nothing about one. The consumer would have to define it and prove its transform rule and its bound itself.

The smallest repair is a bullet in 5.1 defining `τ_y f(x) = ∫ f(z) D_ν(x, y, z) dm_ν(z)` for `x, y > 0`, with `(f # g)(x) = ∫ τ_x f(y) g(y) dm_ν(y)`, and in 5.3 the two facts the proof routes already contain: `(τ_y f)~(k) = 𝔧_ν(ky) f̃(k)` for `f ∈ L¹(dm_ν)` (Fubini and the product formula of 5.2), and `‖τ_y f‖_p ≤ ‖f‖_p` for `1 ≤ p ≤ ∞` (the normalization of 5.2 and Jensen). Both statements can be written at the pins: a scratch definition `hankelTranslation ν y f x := ∫ z, f z * hankelTriangleKernel ν x y z ∂hankelMeasure ν` and the transform rule with hypotheses `-1/2 < ν`, `Integrable f (hankelMeasure ν)`, `0 < y` elaborate against the file as it stands. If the operator is not wanted here, the alternative is to say "the triangle kernel" in the Summary, the guide, the title of Layer 5 and the consumer bullet, and to leave the translation to the consumer.

## R02 (P2) — In the proof route of 2.2, `D_K` does not reduce to the Dirichlet kernel; `(r r₀)^{1/2} D_K(r)` does.

The route says the leading forms "reduce `D_K` to the Dirichlet kernel `sin(K(r − r₀))/(π(r − r₀))` up to an error that vanishes in the limit" (line 284). An implementer who follows it gets the limit `(f(r₀⁻) + f(r₀⁺))/2` multiplied by `r₀`, since the integral is `∫ f(r) D_K(r) r dr`.

Inserting `J_ν(x) ≈ (2/(πx))^{1/2} cos(x − φ)` and `J_{ν+1}(x) ≈ (2/(πx))^{1/2} sin(x − φ)`, `φ = νπ/2 + π/4`, into the closed form of `D_K` stated two lines above gives

    D_K(r) ≈ (π (r r₀)^{1/2})⁻¹ ( sin(K(r − r₀))/(r − r₀) + sin(K(r + r₀) − 2φ)/(r + r₀) ),

so near `r₀` the kernel is the Dirichlet kernel divided by `r₀`; at `r₀ = 1/2`, the point of the Check, it is twice the Dirichlet kernel. The repair is to write that `(r r₀)^{1/2} D_K(r)` reduces to the Dirichlet kernel (the second term goes by Riemann–Lebesgue), so that `f(r) D_K(r) r = f(r) (r/r₀)^{1/2}` times it, and `(r/r₀)^{1/2} → 1` at `r₀`. The theorem is unaffected.

## R03 (P2) — In the proof route of 4.2, the power is `(b/a)^{s}`, not `(b/a)^{−s}`, for the poles the route then uses.

The route says the Plancherel identity gives "a ratio of four Gamma functions times `(b/a)^{−s}`" and that, since `b < a`, the contour closes to the side of the poles of `Γ((ν − λ + 1 − s)/2)` (lines 430–431). Those poles are at `s = ν − λ + 1 + 2n`, to the right, where `(b/a)^{−s}` grows; with that factor the residues would be powers of `a/b` and could not sum to a series in `b²/a²`.

By DLMF 10.22.43 the transforms are `M[J_μ(a·)](s) = a^{−s} 2^{s−1} Γ((μ + s)/2)/Γ((μ − s)/2 + 1)` and `M[J_ν(b·)](1 − λ − s) = b^{s+λ−1} 2^{−λ−s} Γ((ν − λ + 1 − s)/2)/Γ((ν + λ + 1 + s)/2)`, whose product carries `b^{λ−1} (b/a)^{s}`. The residue at `s = ν − λ + 1 + 2n` then has `b^{ν+2n} a^{−(ν−λ+1)−2n}`, which is the stated prefactor times `(b²/a²)ⁿ`. Replace `(b/a)^{−s}` by `(b/a)^{s}`.

## C01 — The first step of the route of 4.2 exists only for `Re μ > −1/2` and `Re ν > −1/2`.

The route starts "for `0 < Re λ` and `c` in the common strip". `J_μ(a·)` lies in `X_c ∩ X²_c` for `−Re μ < c < 1/2`, and `J_ν(b·) t^{−λ}` pairs with it for `1/2 − Re λ < c < 1 − Re λ + Re ν`; the two intervals meet only if `Re μ > −1/2`, `Re ν > −1/2` and `Re λ > 0`. The theorem allows, for instance, `(μ, ν, λ) = (3, −0.9, 0.5)`, where there is no such `c`. The route continues in `λ` only. One sentence would close it: both sides are holomorphic in `(μ, ν)` on the set of the theorem, by the same integration by parts of the tail, and the identity theorem extends the formula from `Re μ, Re ν > −1/2`.

## C02 — "Each layer needs only earlier layers" is contradicted by 1.3, whose needs line lists 2.1.

The sentence closing the guide to the build (line 41) says the layers are in build order, but 1.3 uses the closed forms of the orders `±1/2` from 2.1 and lists 2.1 in its needs. There is no cycle, since 2.1 uses nothing of Layer 1. Either say that 1.3 uses the half-order forms of 2.1, or move the bullet "The orders `±1/2`" to Layer 1, where its only input is Tau Ceti's closed forms of `J_{∓1/2}`.

## C03 — The description counts eight bullets marked consumed; the README at this head has seven.

"8 bullets are marked consumed" should read 7: the unitary transforms (1.3), the real-parameter pairs (1.5), the Mellin form (2.1), the `L²` theory (2.3), the Poisson kernel and Bochner–Riesz (4.3), and inversion of the finite transform (6.1). If the verbatim copy of `hankelTransform` in 2.1 is counted as the eighth, say so.

## N01 — The Parseval forms of 1.3 do not need the supplier's `L²` extension.

For `f, g ∈ L¹ ∩ L²(0, ∞)` they follow from the bridge of 1.1 applied to `f_e`, `g_e` and Tau Ceti's Plancherel identity on `L¹ ∩ L²`; the needs line of 1.3 could list that route for this bullet, so that it does not wait for SpecialFunctionsMotionGroupsBessel §5.2. The statement elaborates at the pins with `IntegrableOn` and `MemLp _ 2` on `(0, ∞)` as hypotheses.

## Verified sound

Adversarial table (values recomputed in floating point with power series for `J_ν` and `𝐅`, Simpson quadrature where an integral is named).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 bridge, Lean signs | even/odd fold; `1_(0,1)` at `ξ = 1/4`; `e^{−x}` vs Debnath–Bhatta scaling at `k = 1.3` | `𝓕 f_o = −i fourierSin f`; `4/π`; `0.296611` vs `0.743494`, ratio `(2π)^{1/2}` | holds | none |
| 1.2 inversion | `1_(0,1)` at `x = 1`; `e^{−2πx}` at `x = 1`; truncation `∫_{−R}^{R}` vs `2∫₀^R` | `(1/π)(π/2) = 1/2`; `e^{−2π}`; equal by parity of `fourierCos`, `fourierSin` | holds | none |
| 1.3 `L²` transforms | unitarity of `g ↦ r^{−1/2} g` with `k = 2πξ`; `e^{−2πx}` | `‖fourierCos g‖₂² = ‖g‖₂²`; both sides `1/(4π) = 0.0795775`; `0.193631`, `0.322719` | holds | N01 |
| 1.4 convolution | `f = e^{−x}`, `g = 1_(0,1)`, `ξ = 0.3`; extension by zero | `0.439265 × 1.009102 = 0.443264`; control `0.443264 − 0.277669 = 0.165595` | holds | none |
| 1.5 pairs | `a = 0.7 + 0.4i`, `ξ = ±0.35`, `ξ = 0`; `a = i` | `0.332062 − 0.129570i`; `0.097254 − 0.120358i`; `0.143067 − 0.823555i`; `0.429569 − 0.519261i`; `16.99747 + 6.40759i` | holds | none |
| 2.1 kernel bound | `ν = −1/2`, `1`, `−3/4`; orders `±1/2` at `k = 1.7` | `0.797885`; `0.8250309` at `2.16587`; `0.46387 x^{−1/4}`; `0.157313`, `0.267433` | holds | none |
| 2.1 Mellin form | supplier statement applied to `t f(t)` | `H · mellin(t f)(1 − s) = H · mellin f (2 − s)`, `H` from DLMF 10.22.43 at `μ = s − 1` | holds | none |
| 2.2 inversion | `ν = −1/2` reduction; leading form of `D_K` | limit `r₀^{−1/2} · (r^{1/2} f)(r₀^±)` mean; `D_K ≈ Dirichlet/(r r₀)^{1/2}` | theorem holds; route sentence false | R02 |
| 2.3 Parseval | domination; `ν = 0`, `f = g = e^{−r²/2}` | `A² r^{1/2}|f| k^{1/2}|g|`; both sides `1/2` | holds | none |
| 3.1 rules | `f = r² e^{−r}`, `ν = 0.6`, `k = 1.3`; `ν = 1`; `ν = 0` | `0.418280` (two ways); `0.215106`; `0.430724`; `0.375033`; `0 = 0` | holds | none |
| 3.2 Bessel operator | `W′` from Bessel's equation; same `f`; `f = r^{−ν} e^{−r}` | `W′ = r J Δ_ν f + k² r J f`; `−0.0597238` both sides; boundary `−1.037119` | holds | none |
| 4.1 Ferrers form | `(0.7, 0.4, 1.2, 0.9)`; `(−0.3, 1.5, 0.5, 2)`; `μ = 0`; `ν = −2`, `−1`; degree-two identity | `0.3484836564` by formula, 10.22.49 form and quadrature; `0.357170`; `0.429596`; `0.205839`, `0.131011`; `0.6466949638` | holds | none |
| 4.2 Weber–Schafheitlin | five parameter sets; `μ = ν`, `λ = 1`; `λ = μ − ν − 1`; `λ = 0`, `μ = ν + 1`; exchanged | `0.368158`; `−0.0140226`; `0.295376`; `0.415337`; `0.265165` twice; `b^ν/a^{ν+1}`; `0.0997906` | theorem holds; route | R03, C01 |
| 4.3 radial pairs | Poisson kernel at `n = 2`; `α = 0` | `P₁ = (2π)⁻¹(1 + r²)^{−3/2}` gives `e^{−k}`; `∫₀¹ r² J₁(kr) dr = J₂(k)/k` | holds | none |
| 5.1 definitions | `ν = ±1/2`, `0.3`; mass of `D_{1/2}`; `e^{−r²}` at `k = 1.2` | `0.583332`, `−0.128844`, `0.525413`; `1`; `0.208886`; `0.348838`, `0.283344`, `0.123333` | holds | R01 |
| 5.2 product formula | substitution `z dz = xy sin θ dθ`; `t = 0.7`, four `ν`; exponent `2ν − 2` | `c_ν 2^{2ν−1}` on both sides; `0.760285`, `0.726904`, `0.580216`, `0.874589`; `2.64106` | holds | none |
| 5.3 convolution, Young | `ν = 1/2`, `1_(0,1)`, `k = 2.3`; `p = 1, q = r = ∞`; `p = q = ∞` | `f̃ = 0.149395`, square `0.022319`; `‖f‖₁² = 0.0707358`; bound by `‖f‖₁‖g‖_∞`; excluded by `hpqr` | holds | none |
| 6.1 finite transform | `f = r²(1 + r)` at `ν = 0, 1, 2.5`; `r(1 − r²)` at `j_{1,2}`; `1 + r²` | `1.854930`, `1.379407`, `−0.0635345` both sides; `0.342227`; `0.863510` vs `−1.633409`; `0.611396` | holds | none |

Supplier citations.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | FourierTransformPositivityInversionAndClassicalPairs §1.1 | yes (open head) | yes | `L¹ → C₀`, norm one |
| 1.2 | AnalyticNumberTheoryPartIII §7.3 | yes | yes | integrable, bounded variation on a window |
| 1.2 | FourierTransformPositivityInversionAndClassicalPairs §1.3 | yes (open head) | yes | Fourier form of §7.3 |
| 1.3, 2.3 | SpecialFunctionsMotionGroupsBessel §5.2 | yes | yes | unitary involution for `ν > −1`; definition identical |
| 1.5 | FourierTransformPositivityInversionAndClassicalPairs §2.2 | yes (open head) | yes | `n = 1`, after dilation |
| 2.1 | SpecialFunctionsBessel §§6.2, 6.5, 11.2 | yes | yes | 10.7.8, 10.14.4 for `ν ≥ −1/2`, 10.22.43 |
| 2.1 | MellinTransformOnWeightedSpaces §5.1 | yes (open head) | yes | Hankel kernel named there as an instance |
| 2.2 | SpecialFunctionsBessel §§6.2, 11.1 | yes | yes | 10.22.5 in the range 10.22.3–10.22.7 |
| 2.2 | AnalyticNumberTheoryPartIII §7.3 | yes | yes | route by its Dirichlet-kernel argument |
| 3.1, 6.1 | SpecialFunctionsBessel §1.5 | yes | yes | 10.6.1–10.6.2 |
| 4.1 | SpecialFunctionsBessel §11.2 | yes | yes | 10.22.49 on `Re(μ + ν) > 0` there, at `μ + 1` |
| 4.1 | SpecialFunctionsHypergeometric §§5.1, 7.1 | yes | yes | 15.8.1; 15.8.13–15.8.28 with third parameter not in `{0, −1, …}` |
| 4.1 | SpecialFunctionsLegendre §§1.1–1.2 | yes | yes | `ferrersP`, holomorphic on `D` |
| 4.2 | SpecialFunctionsBessel §§6.2, 11.2 | yes | yes | 10.22.43, 10.22.62 inside 10.22.59–10.22.64 |
| 4.2 | AnalyticNumberTheoryPartIII §8.1 | yes | yes | rectangles with finitely many poles |
| 4.2 | MellinTransformOnWeightedSpaces §4.1 | yes (open head) | yes | polarized form on `X_c ∩ X²_c`; see C01 |
| 4.3 | SpecialFunctionsMotionGroupsBessel §5.3 | yes | yes | radial formula with weight `r^{n/2}` |
| 4.3 | SpecialFunctionsBessel §11.1 | yes | yes | 10.22.19 among the trigonometric integrals |
| 4.3 | FourierTransformPositivityInversionAndClassicalPairs §§2.1–2.2 | yes (open head) | yes | Bochner–Riesz, Poisson kernel |
| 5.2 | SpecialFunctionsBessel §4.3 | yes | yes | 10.23.8 for `J`, `ν ∉ {0, −1, …}` |
| 5.2 | LaguerreJacobi §6.2 | yes | yes | orthogonality for `−1/2 < λ`, `λ ≠ 0` |
| 5.3 | SpecialFunctionsBessel §6.5 | yes | yes | 10.14.4 |
| 6.1 | SpecialFunctionsBessel §10.7 | yes | yes | `ν ≥ −1/2`, bounded variation |

- Source locators checked against the text: DLMF 10.22.56, 10.22.62, 10.22.63, 10.22.64 and 15.8.17 (DLMF10.22 lines 2276–2278, 2493, 2528, 2559; DLMF15.8 lines 876–879); the README's forms agree. No book locator could be checked.
- Library declarations opened at the pins: Mathlib `Complex.besselJ` (`Mathlib/Analysis/SpecialFunctions/Bessel.lean`), `regularizedHGFunCoeff`, `regularizedHGFun`, `regularizedGaussHGFun` (`Mathlib/Analysis/SpecialFunctions/RegularizedHypergeometric.lean`); Tau Ceti `fourier_exp_neg_mul_abs`, `besselJ_neg_one_half`, `besselJ_one_half`, `hasDerivAt_besselJ`, `besselJ_sub_one_sub_besselJ_add_one`, `besselJ_ode`, `fourier_radial`. Tau Ceti has no cosine, sine or Hankel transform.
- Cross-roadmap citations resolved: 23 rows above, 17 on main and 6 at the heads of the two open supplier roadmaps the description names.
- Dependency check: `depcheck: 28 roadmaps, 117 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with 22 `sorry` warnings and nothing else. Each of the 22 theorems was tried with `first | rfl | simp | infer_instance` on a scratch copy; none closes. The 31 elaborated signatures were compared with the README statements; every hypothesis is an explicit binder and nothing is lost.
- Headline theorems (from the Summary): bridge, cosine and sine inversion, cosine convolution, the four pairs, kernel bound, absolute convergence, continuity, Hankel inversion, Parseval, derivative rule, Bessel operator, Ferrers form, Weber–Schafheitlin, product formula, convolution theorem, Young, finite Bessel operator: all stated. The agreement of the `L²` extensions with the integrals has no carrier for the extension at the pins and is named in the docstring.
- Downstream use: Hankel inversion (README Downstream consumers, index transforms), 7 clauses: `ν ≥ −1/2` → hypothesis; `r^{1/2} f ∈ L¹` → `IntegrableOn`; bounded variation → Mathlib `BoundedVariationOn`; one-sided limits → hypotheses; `H_ν` → `hankelTransform` (2.1); `J_ν` → Mathlib `Complex.besselJ`; truncated integral → interval integral.
- Downstream use: Bessel wavelet transform on the Hankel translation and convolution (README Downstream consumers), 6 clauses: `ν > −1/2` → hypothesis; `dm_ν` → `hankelMeasure`; `D_ν` → `hankelTriangleKernel`; `f̃` → `hankelTransformNormalized`; `#` → `hankelConvolution`; translation `τ_y` → no provider (R01).
- Downstream use: Weber–Schafheitlin integral (README Downstream consumers, Layer 4), 4 clauses: `J_μ`, `J_ν` → Mathlib; `𝐅` → Mathlib `Complex.regularizedGaussHGFun` at `b²/a² < 1`; parameter range → hypotheses; improper integral → limit of interval integrals.

Overlap check: read MellinTransformOnWeightedSpaces, FourierTransformPositivityInversionAndClassicalPairs, FractionalIntegralsAndAbelIntegralEquations, StieltjesTransform, SpecialFunctionsBessel (main and its open revision), SpecialFunctionsConfluent, SpecialFunctionsStruve; shared objects: `hankelTransform` and its `L²` theory, owner SpecialFunctionsMotionGroupsBessel §5.2 (copied and consumed here); the Mellin form of `H_ν`, owner MellinTransformOnWeightedSpaces §5.1 (consumed); DLMF 10.22.56, which SpecialFunctionsBessel's scope excludes, owner this roadmap (4.2). Nothing has two owners.

Source independence: 5 formulas compared with 1 source (DLMF), none shared beyond the formula; no prose passage could be compared, since none of the six books is readable; largest share Debnath–Bhatta, 14 of 37 book locators; contents not compared with Debnath–Bhatta (table of contents not readable); by its locators' numbering Layer 1 draws on its §§2.13–2.14, 3.2 on §7.3 and 6.1 on Ch. 13, while Layers 2, 4 and 5 cite other books.

Research link: Layer 5 is the Hankel convolution structure that Upadhyay–Maurya (2025) use for the Bessel wavelet transform and that the README's Beyond section relates to the Hankel hypergroup (Kingman, Hirschman); Layers 2 and 4 are prerequisites of the index transforms named under Downstream consumers. Rests on the README only.

## Not verifiable

- Debnath–Bhatta 2015 (all locators of Layer 1, 3.2, 6.1): the DOI resolves to a publisher page that is not open; no legal copy found.
- Sneddon 1972 (2.1, 2.2, 3.1, 3.2, 6.1) and Lebedev 1965 (2.2, 6.1): no legal copy found by title.
- Oberhettinger 1972, entry 5.6, p. 45 (4.1): paywalled publisher.
- Erdélyi et al., vol. 2, 8.11 (9), p. 48 (4.2): the Caltech repository record was found but its file could not be fetched.
- Upadhyay–Maurya 2025 (2.2, 2.3, Layer 5): no legal copy found.
- Checks not recomputed: the nested quadrature `0.1760860` of 2.3; the control `0.0214740`, `0.0219903` of 5.3; the partial sum `0.99986` of 6.1; the value `0.970394 + 0.632530i` of the continued `𝐅` in the control of 4.2; the values attributed to mpmath's Legendre functions in 4.1.

Automatic checks set aside as false positives: the comment that heads the `#check` lines pinning Mathlib declarations in `Suggested.lean` was reported as a section heading with no declaration under it; the lines under it pin library declarations, which the file may do, and the heading is not a layer of the roadmap.

## Source issues

- none

## For the human reviewers

- Not tested: Debnath–Bhatta 2015 has the largest share of the book locators (14 of 37); neither its text nor its table of contents could be read, so wording and arrangement were not compared with it, nor with the other five books.
- Licence: the README's Prior formalization section says lean-SFIT (Apache 2.0, the pull request author's repository, commit `33d8c89`) holds the definitions of 5.1 and proofs of Layers 1–3 and 6; whether `Suggested.lean` is adapted from it was not checked.
- Scope: all six references are textbooks or tables (1954–2025); the only research-level link the README gives is the Bessel wavelet and Hankel hypergroup line in Layer 5 and its Beyond section.
