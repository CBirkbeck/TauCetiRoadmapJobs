# Review of HilbertTransformOnTheLine (pull request #5883 at a6a8a4b)

**Verdict:** needs changes

**Summary.** Changes are needed, for two findings about prerequisites: the routes of 2.1 and 5.3 rest on an approximate-identity theorem and a convolution theorem that the README attributes to Mathlib, and the pinned Mathlib has neither in the form used (the first is owned by two roadmaps on main and should be cited there; the second has no owner and should be stated here). Every stated theorem, identity and Check that I recomputed is correct, and `Suggested.lean` elaborates with `sorry` as its only warning. There are four small corrections and three format notes, none blocking. King and Grafakos could not be read legally, so no page locator was checked against the text; that and the stated reuse of two outside formalisations are left to the human reviewers.

## R01 (P2) — The approximate-identity theorem that 2.1 uses is not in Mathlib; two roadmaps on main own it and are not cited

The route for the two convergence theorems of 2.1 (line 242) applies "the approximate-identity theorem" to `y⁻¹ ψ(x/y)` with `ψ(x) = π⁻¹(x/(x² + 1) − x⁻¹ 1_{|x| > 1})`, and the *Needs* line (line 261) gives its source as "Mathlib's approximate identities". An implementer who looks there finds nothing usable: `ψ` is not compactly supported, changes sign and has integral `0`, while the pinned Mathlib's limit theorems for convolutions (`convolution_tendsto_right` in `Mathlib/Analysis/Convolution.lean`, and the `ContDiffBump` versions in `Mathlib/Analysis/Calculus/BumpFunction/Convolution.lean`) require kernels whose supports shrink to the origin.

Both halves are stated on main. BochnerSpaces §5.2 proves `k_ε ∗ f → (∫ k) f` in `Lᵖ`, `1 ≤ p < ∞`, for every integrable kernel with arbitrary support; OperatorsOnBochnerSpaces §5.1 proves the pointwise limit at Lebesgue points when `|φ| ≤ Φ` for an integrable radially decreasing `Φ` and `Mf(x) < ∞`. The smallest change: in the *Needs* line of 2.1 replace "Mathlib's approximate identities" by these two sections, and list them in the supplier contracts.

## R02 (P2) — The convolution theorem invoked in 2.1 and 5.3 is Mathlib's only for two integrable functions, and neither use meets that hypothesis

The semigroup bullet of 2.1 (line 256) derives `Q_y ∗ P_s = Q_{y+s}` and `Q_y ∗ Q_s = −P_{y+s}` from "the products of the Fourier transforms … and Mathlib's convolution theorem", and Bedrosian's route in 5.3 (line 532) starts from `𝓕(fg) = 𝓕 f ∗ 𝓕 g` for `f, g ∈ L²`, with "the convolution theorem for `𝓕`" in its *Needs* line. Mathlib's theorem at the pin (`Real.fourier_bilin_convolution_eq` and `Real.fourier_mul_convolution_eq`, `Mathlib/Analysis/Fourier/Convolution.lean`) assumes `Integrable f₁` and `Integrable f₂`. `Q_y(x) ~ 1/(πx)` is not integrable, so neither semigroup identity is an instance, and a product of two `L²` functions is not covered at all. I found no roadmap on main and no Tau Ceti declaration that states the `L²` forms.

The smallest change is to state the needed forms here as one bullet of 2.1 and cite it from the semigroup bullet and from the *Needs* line of 5.3: for `f ∈ L²` and `g ∈ L¹`, `𝓕(f ∗ g) = 𝓕 g · 𝓕 f` almost everywhere; for `f, g ∈ L²`, `(f ∗ g)(x) = ∫ 𝓕 f(ξ) 𝓕 g(ξ) e^{2πixξ} dξ` at every `x`, and `𝓕(fg) = 𝓕 f ∗ 𝓕 g`. Each follows from Plancherel and the `L¹` theorem by density.

## C01 — The multiplier description of translation-invariant operators is promised in 5.1 but stated nowhere

The *Needs* line of 5.1 (line 498) says that the description of operators commuting with translations (Grafakos, Theorem 2.5.2) is "proved here for the dimension one case at hand", yet no bullet states it, so an implementer does not know which statement is owed: for which `p`, where `T f = 𝓕⁻¹(m 𝓕 f)` holds, and that `m` is bounded. HilbertTransformAndLittlewoodPaleyTheory §1.1 has the `p = 1` representation only, and I found no other owner. A bullet in 5.1 would settle it, for example: a bounded operator on `Lᵖ(ℝ)`, `1 < p < ∞`, commuting with translations agrees on `L² ∩ Lᵖ` with the Fourier multiplier of some `m ∈ L^∞` with `‖m‖_∞ ≤ ‖T‖`.

## C02 — The hypothesis `t^n f ∈ Lᵖ` of the moment formula follows from the moment hypothesis

In 5.2 and in `HasHilbertTransformAt.pow_mul` (`hfn`) the formula assumes `t^n f ∈ Lᵖ` besides the integrability of `t^m f` for `m < n`. For `n ≥ 1` the truncated integrand of `t^n f` is `t^{n−1} f(t) · t/(x − t)`, and `|t/(x − t)| ≤ 1 + |x|/ε` on `{ε < |x − t|}`, so it is integrable as soon as `t^{n−1} f` is; for `n = 0` the conclusion is the hypothesis. The algebra `(x^n − t^n)/(x − t) = Σ x^k t^{n−1−k}` then needs nothing more. The hypothesis could be dropped, or kept with a clause saying it is King's.

## C03 — The scope section gives ownership to a companion roadmap that does not exist yet

"Boundaries with companion roadmaps" (lines 591–598) says the conjugate function on the circle, the finite Hilbert transform, the tables of pairs and the symmetric doubly truncated limit "belong to" a companion roadmap, which "also owns" the last of these. No roadmap on main and no open pull request covers these, so a reader looking for the owner finds none. Say instead that they are outside this roadmap and planned for a companion; the same holds for the first item of "Downstream consumers".

## C04 — The supplier contracts omit a section the layers cite

The *Needs* lines of 1.3 and 3.2 cite RealVariableHarmonicAnalysis §1.2 (the Hardy–Littlewood maximal inequality), but "From RealVariableHarmonicAnalysis" lists only §1.4 and §8.1. Add §1.2 there (the description of the pull request already names it).

## N01 — LaTeX in a code span

In 4.2 (line 460) the code span has `\overline{φ_n}`; write `conj φ_n`.

## N02 — Process sentences in "Prior formalization"

"This is a per-declaration scan; `#print axioms` has not been run on these declarations" (line 672) describes how the section was written, not the mathematics; a timeless wording would be "proves without `sorry`", or the sentence could go.

## N03 — The last Check of 3.4 is unclear

"so the conclusion `∫ f = 0` cannot be dropped from the hypotheses' consequences" (lines 411–413) does not parse, and the instance (`1_{[0,1]}`, mean `1`, transform not integrable) is an instance of Kober's theorem in contrapositive form, not a negative control. Suggested: "as Kober's theorem requires of a function of non-zero mean".

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 truncation, sign | `1_{[0,1]}` at `x = 2`, `0.3`, `0`; `1_{[−1,0]}` at `2` | `log 2/π = 0.220636`; `π⁻¹ log(3/7) = −0.269703`; `−π⁻¹ log(1/ε)`: `−1.4659` at `10⁻²`; `0.129064` | agree | none |
| 1.1 Hölder points | fold `y = x ∓ t` | truncation `= π⁻¹∫_ε^∞ (f(x−t) − f(x+t))/t dt`; integrand `O(t^{r−1})` near `0`, `≤ |f|/δ` beyond | true | none |
| 1.1 absolute convergence | `p = 1`, `1 < p < ∞`, `p = ∞` | kernel bounded; in `L^{p'}` iff `p' > 1`; `p = ∞` excluded in Lean | true | none |
| 1.1 maximal function | `1_{[0,1]}` at `2` and `0` | `π⁻¹ log(2/ε)` for `1 ≤ ε < 2`, sup `π⁻¹ log 2`; `∞` at `0` | agree | none |
| 1.2 affine rule | `u = ay + b` | `H^{(ε)}[f(a· + b)](x) = sign a · H^{(|a|ε)} f(ax + b)`; `a = −1`: `0.129064 = −(−0.129064)` | iff both ways | none |
| 1.2 even and odd | `P_1`, `Q_1` at `±2`; `x < 0` | kernels `2x/(x² − y²)`, `2y/(x² − y²)`; `±2/(5π) = ±0.127324`; `−1/(5π) = −0.063662`; excised difference `→ 0` | true | none |
| 1.3 weak type, Checks | `E = [0,1]`, `α = 1/2`, `0.1` | `2/sinh(π/2) = 0.869074 ≤ 2.693771`; Davis `(π²/8)/G = 1.346885`; `0.2/sinh(0.1π) = 0.626267` | agree | none |
| 1.4 bridge, sign | Tau Ceti symbol and kernel at `v = 1` | `rieszSymbol_real`: `−i sign ξ`; `rieszKernel_real`: `1/(πz)` applied to `x − y`; `𝓕 Q_1(0.3)`: `−0.151836 i` | same convention | none |
| 2.1 imaginary part | `(i/π)/(x − t + iy)` | `= P_y(x − t) + i Q_y(x − t)`; Tau Ceti `(πi)⁻¹/(t − z)` equals `(i/π)/(z − t)` | agree | none |
| 2.1 `H P_y = Q_y`, `𝓕 Q_y` | inverse transform of `−i sign ξ e^{−2πy|ξ|}` | `−i/(2π) · 2ix/(x² + y²) = x/(π(x² + y²))` | true | none |
| 2.1 truncation comparison | `ψ` at infinity; `y = 0.01`, `x = 2` | `ψ(x) = −1/(πx(x² + 1))`, odd, integrable; `½ log(4.0001/1.0001)/π − log 2/π = −1.19·10⁻⁵` | agree | R01 |
| 2.1 semigroup | `Q_y ∉ L¹` | `(−i sign)² = −1`; Mathlib theorem needs both integrable | identity true, route unsupported | R02 |
| 3.1 constant | `p = 3/2, 3, 4/3, 4, 2` | `tan(π/3) = cot(π/6) = 1.732051`; `tan(3π/8) = cot(π/8) = 2.414214`; `1`; proxy: `cot(π/(2 max(p, p′)))` | agree | none |
| 3.1 power functions | `a = 1/3, 2/3`, `x = ±1` | `p.v.∫_0^∞ s^{μ−1}/(1 − s) ds = π cot πμ`: `tan(πa/2)`, `−cot(πa/2)`; `0.577350`, `−1.732051` | true | none |
| 3.1 sharpness | `f_γ` near `±1`, `∞`; boundary argument | in `Lᵖ` iff `π/(2p′) < γ < π/(2p)`; `e^{iγ}G` gives `|H f_γ| = tan γ |f_γ|` | true | none |
| 3.2 skew-symmetry, `f ∗ Q_y = (Hf) ∗ P_y` | `g = P_y(x − ·)`; `1_{[0,1]}` at `2`, `y = 1` | `H g(t) = −Q_y(x − t)`; `½ log(5/2)/π = 0.145832` | true | none |
| 3.2 maximal inequality | `p = 3/2, 4, 1.1` | `max(p, (p−1)^{−2}) = 4, 4, 100` | agree | none |
| 3.3 level-set law | `[0,1]` at `α = 1/2, 1`; `[0,1] ∪ [2,3]`, `0.3` | level set length `4λ/(λ² − 1)`, `λ = e^{πα}`: `0.869074`, `0.173179`; `4/sinh(0.3π) = 3.6754` | agree | none |
| 3.4 Kober, Pitt | `P_1 − P_2`; Pitt's `f` | `∫|Q_1 − Q_2| = log 4/π = 0.441271`; `∫_0^{1/2} dx/(x log² x) = 1/log 2`; `−Hf(−x) ≥ 1/(2πx|log x|) − O(log(1/x))` | true | none |
| 4.1 conjugate pairs | `1/(x + 1 ± 2i)` at `1/2`; `P_1 + iQ_1`; `e^{−z²}` | `0.24 ∓ 0.32i`; `2e^{−0.8π} = 0.162005`; `√(π/2) e² = 9.260808`; `√π e^{−0.16π²} = 0.365397`; `P₊F = F ⇔ HF = −iF` | four conditions equivalent | none |
| 4.2 eigenfunctions, basis | `n = 0`, `n = −1` | `φ_0 = πP_1 + iπQ_1`, `Hφ_0 = −iφ_0`; `conj φ_n = φ_{−n−1}`; `‖φ_n‖² = π`; `x = tan(θ/2)` gives `e^{i(n−m)θ} dθ/2` | true | none |
| 4.2 spectrum | `H² = −I` | spectrum inside `{±i}`; both are eigenvalues | true | none |
| 5.1 uniqueness | `H`, `I`, `P₊`, reflection | `(0,1)`, `(1,0)`, `(1/2, i/2)`; `m(aξ) = m(ξ)` forces `m = c − i d sign ξ` | true | C01 |
| 5.2 moment formula | `n = 1`, `P_1`; `n = 2`, `1/(π(1+t²)²)`; `x = 0.7` | `0.104679 − 0.318310 = −0.213631 = −P_1(0.7)`; `0.085816 − 0.111408 = −0.025592` both ways | agree | C02 |
| 5.2 convolution | `1_{[0,1]} ∗ P_1` at `0.3` | `½ log(1.09/1.49)/π = −0.049753` | agree | none |
| 5.3 Bedrosian | shifts `3` and `1/4`, `t = 0.3` | `−0.3191279` and `−0.3191279`; overlap: `0.6184150` against `0.4231875` | agree | R02 |
| 5.3 Tricomi, Cotlar | `P_1, P_2` and `P_1` at `0.7` | `(0.49 − 2)/(π² · 1.49 · 4.49) = −0.022869`; `Q_1(0.7)² = 0.022363` | agree | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | HilbertTransformAndLittlewoodPaleyTheory §1.2 | yes | yes | truncations converge in `Lᵖ` and a.e. for UMD targets, limit bounded by `2β⁻β⁺` |
| 1.3 | UMDSpaces §3.2 | yes | yes | Hilbert-space subordination with constant `p* − 1`, so `ℂ` is UMD |
| 1.3, 3.2 | RealVariableHarmonicAnalysis §1.2 | yes | yes | weak `(1,1)` and strong type of the maximal function |
| 1.3 | RealVariableHarmonicAnalysis §1.4 | yes | yes | decomposition and weak type; the Hilbert kernel is a Check there |
| 1.3, 1.4 | RealVariableHarmonicAnalysis §8.1 | yes | yes | Cotlar's inequality with `M_δ`, `0 < δ ≤ 1`; `Lᵖ` bound of `T_*`; weak type of `T_*` is this roadmap's target |
| 1.4 | HilbertTransformAndLittlewoodPaleyTheory §2.2 | yes | yes | principal value on `𝓕⁻¹(L¹)` has symbol `−i sgn ξ` |
| 3.1 | HilbertTransformAndLittlewoodPaleyTheory §1.1 | yes | yes | conjugate-symmetric scalar symbols, same norm in the Gaussian complexification |
| 4.1 | DiracScatteringAndNonlinearFourierTransform §2.6 | yes | yes | `H²` with the uniform bound; boundary map onto `{𝓕g = 0 on (−∞, 0)}`; `φ(s) = (2π)⁻¹ 𝓕F(s/2π)` recomputed |

- Source locators checked against the text: 0 of 58 (King 31, Grafakos 27; neither readable). One value checked against a readable proxy: the norm `cot(π/(2 max(p, p′)))` attributed to Pichorides (hal-00451399 line 891).
- Library declarations opened at the pin: 15 (12 in Tau Ceti: `RieszTransform/Hilbert.lean`: `rieszSymbol_real`, `rieszKernel_real`, `norm_rieszTransform_real_apply`, `ae_rieszTransform_indicatorConstLp_eq_log_smul`; `RieszTransform/Basic.lean`: `adjoint_rieszTransform`, `rieszTransform_rieszTransform_apply`, `exists_eLpNorm_rieszTransform_le`; `RieszTransform/Kernel.lean`: `ae_rieszTransform_eq_integral`, `hasStandardKernel_rieszTransform`; `RieszTransform/RieszProjection.lean`: `rieszProjection_eq_smul_add`; `Poisson/Function.lean`: `upperHalfPlaneSchwarzIntegralFunNormalized`; `Poisson/Fourier.lean`: `fourier_upperHalfPlanePoissonKernel_mul_I`; 3 in Mathlib: `cauchyPDFReal`, `Real.fourier_bilin_convolution_eq`, `convolution_tendsto_right`).
- Cross-roadmap citations resolved: 8 supplier citations (table) and 3 scope-only ones (RealVariableHarmonicAnalysis §3.2 and §9.2, PDE §2.3), all on main.
- Dependency check: `depcheck: 29 roadmaps, 122 edges, 0 problem(s)`; no UPWARD or CYCLE line. All automatic checks passed.
- Elaboration: `Suggested.lean` gives 33 `sorry` warnings and no other warning. One-tactic probe (`simp`, `rfl`, `infer_instance`, `trivial`) on a copy: none of the 33 theorems closes. Elaborated types compared with the README: the four definitions do not carry `[CompleteSpace E]`, which their bodies do not need; the three `E`-valued theorems keep it; no statement changes.
- Headline theorems: all 33 Lean-named statements are stated; the 11 prose headlines and the 4 consumed bullets are named in the module docstring with a reason each.
- Downstream use: the principal value is the `L²` operator (1.4), 4 clauses: `f ∈ L²` → Mathlib `MemLp`; principal value → 1.1 `hilbertTransform`; `L²` operator → Tau Ceti `TauCeti.rieszTransform ℂ 1`; almost everywhere equality → Mathlib; stated in Lean and elaborates.
- Downstream use: `‖H f‖_p ≤ A_p ‖f‖_p`, sharp (3.1), 4 clauses: `1 < p < ∞`, `f ∈ Lᵖ` → Mathlib; `A_p` → 3.1 `pichoridesConstant`; `H f` → 1.1 with almost everywhere existence from 1.3 and HilbertTransformAndLittlewoodPaleyTheory §1.2; sharpness → 3.1; both stated in Lean.

Overlap check: read TemperedDistributionsHomogeneousAndPrincipalValue, FourierTransformPositivityInversionAndClassicalPairs, HilbertTransformAndLittlewoodPaleyTheory, RealVariableHarmonicAnalysis; `H φ = π⁻¹ (p.v. 1/x) ∗ φ` on Schwartz functions → TemperedDistributionsHomogeneousAndPrincipalValue (not stated here); the Poisson kernel's transform and semigroup law in `ℝⁿ` → FourierTransformPositivityInversionAndClassicalPairs (here the one-dimensional transform is taken from Tau Ceti); the vector-valued truncations and the UMD bound → HilbertTransformAndLittlewoodPaleyTheory §1.2 (consumed); Cotlar's inequality → RealVariableHarmonicAnalysis §8.1 (consumed); the pointwise principal value, its maximal function and Pichorides' constant → this roadmap, found nowhere else.

Source independence: 0 passages compared with the 2 main sources (neither King nor Grafakos could be read); largest share King, 31 of 58 page locators; contents not compared with King's table of contents; by the README's own King page numbers the sections run 146/155, 203/170/148/212, 215/195, 157/160/168/184/187, which is not King's order.

Research link: 3.1 is the theorem of Pichorides (1972), 3.3 the law of Stein and Weiss (1959), 3.4 Kober (1942); 1.3 is the scalar case of the UMD characterization consumed from HilbertTransformAndLittlewoodPaleyTheory; Davis's (1974) weak type constant is named as open ground. This rests on the README's references and supplier sections.

## Not verifiable

- King, *Hilbert Transforms*, vol. 1 (31 page locators): Cambridge University Press, no open copy; the publisher's page is the only location found.
- Grafakos, *Classical Fourier Analysis*, 3rd ed. (27 page locators, including Corollary 5.3.6, Theorem 5.1.12 and Exercises 5.1.4, 5.1.8, 5.1.12): Springer, paywalled.
- Pichorides (1972): the journal's page could not be read through an accepted host; the constant was checked against a proxy only.
- Kober (1942) and Davis (1974): the publisher's pages refused the request. Stein and Weiss (1959): the journal's page is on no accepted host.
- The README's remark that King's printed condition (4.454) is weaker than what his proof uses: not checked, for the same reason.

## Source issues

- none

## For the human reviewers

- **Not tested.** King (31 of 58 page locators) and Grafakos (27) could not be read; wording and arrangement were not compared with either, and no page locator was checked.
- **Licence.** The docstring of `hilbertTruncated` in `TauCetiRoadmap/HilbertTransformOnTheLine/Suggested.lean` says its form is that of lean-SFIT's `SFIT.Hilbert.Basic.PrincipalValue`; the README (lines 665–679) says lean-SFIT has the same `conjugatePoissonKernel` and lean-DLMF an identical constant. Neither repository's licence was read.
