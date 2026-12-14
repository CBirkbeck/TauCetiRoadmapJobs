# Review of HilbertTransformOnTheLine (pull request #5883 at 6b9ebd3)

**Verdict:** accepted

**Summary.** Accepted: this head repairs both findings of the previous review (the approximate-identity theorems of 2.1 are now cited from BochnerSpaces §5.2 and OperatorsOnBochnerSpaces §5.1, and the `L²` convolution theorems are stated in 2.1 and in Lean), and I found no new one. Every theorem, identity and Check was recomputed and holds, apart from one printed value of a negative control that is wrong in its sixth decimal and a sign in one route sentence; neither touches a stated result. There are five small corrections and two format notes, none blocking. King and Grafakos could not be read legally, so no page locator was checked against the text; that and the stated reuse of two outside formalisations are left to the human reviewers.

## C01 — One value of the Bedrosian negative control is wrong in the sixth decimal

In the Checks of 5.3 (line 601) the overlapping case `g(t) = cos(πt/2) f(t)` is given as "`0.6184141` against `0.4231891`". The first value, `H(f g)(0.3)`, is right. The second, `f(0.3) · H g(0.3)`, is `0.4231874`: `𝓕 g` is piecewise linear, so `H g(0.3) = 2 ∫_0^∞ 𝓕 g(ξ) sin(0.6πξ) dξ = 0.5743277` in closed form, and `f(0.3) = 0.7368397`. The two sides still differ, so the control stands; only the digits need changing.

## C02 — The route of 3.1 folds the power functions by 1.2, whose parity rules assume `f ∈ Lᵖ`

The power-function bullet of 3.1 (line 305) says "by 1.2 reduce to `x = ±1`; the folded integrals are Beta integrals". The reduction by dilation is fine, since the affine rule has no hypothesis. The folding is not an instance of 1.2: the even and odd rules there, and `hasHilbertTransformAt_iff_of_even` and `hasHilbertTransformAt_iff_of_odd`, assume `f ∈ Lᵖ`, and `|t|^{−a}` lies in no `Lᵖ(ℝ)` (it fails at `0` when `pa ≥ 1` and at infinity when `pa ≤ 1`). The proof of the parity rules uses only that `f(y)/(x − y)` is integrable on each `{ε < |x − y|}` and that `f` is locally integrable, which the power functions satisfy. Either state the parity rules under that hypothesis, or say in 3.1 that the folding argument is repeated for the power functions.

## C03 — The sharpness route of 3.1 covers no function at `p = 2`

The route (line 322) treats `1 < p ≤ 2` with `π/(2p′) < γ < π/(2p)` and sends `p ≥ 2` to duality. At `p = 2` the interval is `π/4 < γ < π/4`, which is empty, and duality maps `2` to itself. The statement is true there (`A_2 = 1` and `H` is an isometry, 1.4). Write `1 < p < 2` for the family and `p > 2` for duality, and add that `p = 2` is the isometry of 1.4.

## C04 — The Cayley transform named in 4.2 carries `φ_n` to `(−1)^n e^{inθ}`, not to `e^{inθ}`

In the basis bullet (line 489) the map is `x ↦ (x − i)/(x + i)`. Since `(1 + ix)/(1 − ix) = −(x − i)/(x + i)`, one has `(1 − ix) φ_n(x) = (−1)^n ((x − i)/(x + i))^n`. The basis property is unaffected. Either use `x ↦ (1 + ix)/(1 − ix)`, for which `x = tan(θ/2)` gives `e^{inθ}` exactly, or write "to `(−1)^n e^{inθ}`".

## C05 — The Hölder-point theorem assumes `f` integrable, but the pointwise targets of 4.2 concern functions that are not

`hasHilbertTransformAt_cayley` asserts the principal value of `φ_n` at every point, and `|φ_n(x)| = (1 + x²)^{−1/2}` is in `L²` but not in `L¹`; the same holds for `Q_1` in the Check `H Q_1 = −P_1` of 1.4. The only pointwise existence theorem, the Hölder bullet of 1.1 and `hasHilbertTransformAt_of_holderOnWith`, assumes `Integrable f`, so the route of 4.2 ("4.1 applies pointwise through partial fractions in `1/(x + i)`") has no statement to draw existence from for the term `1/(x + i)`. The proof of the Hölder bullet works for `f ∈ Lᵖ`, `1 ≤ p < ∞`: beyond `δ` the odd difference is integrable against `1/t` by Hölder's inequality, as in the absolute-convergence bullet. The theorem would cover 4.2 if its hypothesis were `f ∈ Lᵖ`, `1 ≤ p < ∞`; otherwise 4.2 should say how existence at each point is obtained for `φ_n`.

## N01 — The module docstring calls one-line corollaries "headlines of the same standing"

The docstring of `Suggested.lean` lists twelve "prose headlines" (the Schwartz case, Parseval's formula, the elementary bounds and so on) and says they are "targets of the same standing". Each is a corollary or a step of a route, as the reasons given there show; calling them targets or corollaries would say so and would not suggest that statable headlines were left out.

## N02 — Two section comments of the Lean file carry other titles than the README

`### 1.3 Maximal truncation and almost everywhere existence` and `### 3.1 M. Riesz's theorem with Pichorides' constant` are "1.3 Maximal truncation, almost everywhere existence and M. Riesz's theorem" and "3.1 Pichorides' constant" in the README.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 truncation, sign | `1_{[0,1]}` at `2`, `0.3`, `0`; `1_{[−1,0]}` at `2` | `log 2/π = 0.220636`; `π⁻¹ log(3/7) = −0.269703`; `−π⁻¹ log 100 = −1.46587`; `π⁻¹ log(3/2) = 0.129064` | agree | none |
| 1.1 Hölder points | fold `y = x ∓ t`; `f ∈ L² \ L¹` | integrand `O(t^{r−1})` near `0`, `≤ ‖f‖/δ` beyond; proof also works for `Lᵖ` | true as stated | C05 |
| 1.1 absolute convergence | `p = 1`, `1 < p < ∞` | kernel bounded on the set; in `L^{p′}` iff `p′ > 1`; `p = ∞` excluded in Lean | true | none |
| 1.1 maximal function | `1_{[0,1]}` at `2`, `0` | `π⁻¹ log(2/ε)` on `1 ≤ ε < 2`, sup `π⁻¹ log 2`; `∞` at `0` | agree | none |
| 1.2 affine rule | `u = ay + b`; `a = −1` | `H^{(ε)}[f(a· + b)](x) = sign a · H^{(|a|ε)} f(ax + b)`; `0.129064 = −(−0.129064)` | iff both ways | none |
| 1.2 even, odd | `x > 0`, `x < 0`, `x = 0` (odd); `|t|^{−a}` | kernels `2x/(x² − y²)`, `2y/(x² − y²)`; excised error `π⁻¹∫_{|x−y|≤ε} f/(x+y) → 0`; `|t|^{−a} ∉ Lᵖ` | true as stated | C02 |
| 1.3 weak type, Checks | `E = [0,1]`, `α = 1/2`, `0.1` | `2/sinh(π/2) = 0.869074 ≤ 2.693771`; `(π²/8)/G = 1.346885`; `0.2/sinh(0.1π) = 0.626267`; limit `2/π` | agree | none |
| 1.4 bridge, sign | Tau Ceti symbol, kernel, `v = 1` | `rieszSymbol_real`: `−i sign ξ`; `rieszKernel_real`: `1/(πz)`; `e^{−0.6π} = 0.151836` | same convention | none |
| 2.1 imaginary part | `(i/π)/(x − t + iy)` | `= P_y(x − t) + i Q_y(x − t)`; Tau Ceti `(πi)⁻¹ ∫ h/(t − z)` equals `(i/π) ∫ h/(z − t)` | agree | none |
| 2.1 truncation comparison | `ψ` at `|x| ≤ 1`, `> 1`; `y = 0.01`, `x = 2` | `|ψ| ≤ 1/(2π)`; `ψ = −1/(πx(x²+1))`, `≤ π⁻¹|x|⁻³`; `−7.5·10⁻⁵/(2π) = −1.19·10⁻⁵` | agree | none |
| 2.1 `H P_y = Q_y`, `𝓕 Q_y` | inverse transform of `−i sign ξ e^{−2πy|ξ|}` | `x/(π(x² + y²))`; `Q_1(2) = 2/(5π) = 0.127324` | true | none |
| 2.1 convolution theorems | `h = conj g(x − ·)`, `h = conj g · e^{2πiξ·}` | `conj 𝓕h = e^{2πixξ} 𝓕g(ξ)`; `𝓕h(η) = conj 𝓕g(ξ − η)` | both true | none |
| 2.1 semigroup | `x = 0.7` | `−P_2 = −2/(4.49π) = −0.141786 = −8/(17.96π)`; `Q_2 = 0.7/(4.49π) = 0.049625` | agree | none |
| 3.1 constant | `p = 3/2, 3, 4/3, 4, 2` | `tan(π/3) = cot(π/6) = 1.732051`; `tan(3π/8) = cot(π/8) = 2.414214`; `1` | agree | none |
| 3.1 power functions | `a = 1/3, 2/3`; Fourier side | `𝓕|t|^{−a} ∝ sin(πa/2)|ξ|^{a−1}`, `𝓕(sign·|t|^{−a}) ∝ −i cos(πa/2) sign ξ |ξ|^{a−1}`: ratios `tan`, `−cot`; `0.577350`, `−1.732051` | true | C02 |
| 3.1 sharpness | `f_γ` near `±1`, `∞`; `p = 2` | `e^{iγ}G`: `f = m cos γ`, `Hf = ±m sin γ`; in `Lᵖ` iff `π/(2p′) < γ < π/(2p)`; empty at `p = 2` | true; route gap at `2` | C03 |
| 3.1 elementary bounds | `p = 4`, `4/3` | `cot(π/(2p)) ≤ 2p/π`; `tan(π/(2p)) = cot(π/(2p′)) ≤ 2p′/π`; `2.4142 ≤ 8` | true | none |
| 3.2 skew-symmetry, `f ∗ Q_y = (Hf) ∗ P_y` | `g = P_y(x − ·)`; `1_{[0,1]}` at `2`, `y = 1` | `Hg(t) = −Q_y(x − t)`; `log(5/2)/(2π) = 0.145832`; `∫P_1² = 1/(2π)` | true | none |
| 3.2 maximal inequality | `p = 3/2, 4, 1.1` | `H^* f ≤ M(Hf) + ‖Φ‖₁ Mf`; `p′ A_p ~ (p−1)^{−2}`; `4, 4, 100` | agree | none |
| 3.3 level-set law | `[0,1]` at `α = 1/2, 1`; two intervals, `0.3` | `0.869074`, `0.173179`; `4/1.08833 = 3.67534` | agree | none |
| 3.4 Kober, Pitt | shell `[r, 2r]`; Pitt's `f` | bad set `≤ 8πCδr/|c| < r/2`, shell integral `≥ |c|/(8π)`; `∫_0^{1/2} dx/(x log²x) = 1/log 2`; `log 4/π = 0.441271` | true | none |
| 4.1 conjugate pairs | `1/(x + 1 ± 2i)` at `1/2`; `P_1 + iQ_1`; `e^{−z²}` | `0.24 ∓ 0.32i`; `2e^{−0.8π} = 0.162005`; `9.260808`; `0.365397`; `HF = −iF ⇔ Hu = v ⇔ Hv = −u` | four conditions equivalent | none |
| 4.2 eigenfunctions | `n ≥ 0`, `n < 0`; decay | pole at `z = −i`; `conj φ_n = φ_{−n−1}`; `|φ_n| = (1+x²)^{−1/2} ∉ L¹` | true; existence route thin | C05 |
| 4.2 basis | `x = tan(θ/2)` | `φ_n conj φ_m = w^{n−m}/(1+x²)`, integral `π δ_{nm}`; `w = −(x−i)/(x+i)` | true; sign in route | C04 |
| 4.2 spectrum | `H² = −I` | spectrum in `{±i}`; both eigenvalues | true | none |
| 5.1 multiplier, uniqueness | `H`, `I`, `P₊`, reflection, translation | `(Tf ∗ Rg)(0) = ∫Tf·g`, `(f ∗ TRg)(0) = ∫f·RTRg`; `θ = 1/2` gives `L²`; `(0,1)`, `(1,0)`, `(1/2, i/2)` | true | none |
| 5.2 moment formula | `n = 1`, `P_1`, `x = 0.7`; `n = 0` | `0.104679 − 0.318310 = −0.213631`; `|t/(x−t)| ≤ 1 + |x|/ε` | agree | none |
| 5.3 Bedrosian | shifts `3` and `1/4`, `t = 0.3` | `−0.3191279` both sides; overlap: `0.6184141` against `0.4231874` (README `0.4231891`) | theorem and control hold; one digit string wrong | C01 |
| 5.3 Tricomi, Cotlar | `P_1, P_2` and `P_1` at `0.7` | `−1.51/(π²·6.6901) = −0.022869`; `Q_1(0.7)² = 0.022363` | agree | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | HilbertTransformAndLittlewoodPaleyTheory §1.2 | yes | yes | truncations converge in `Lᵖ` and a.e. for UMD targets, limit bounded by `2β⁻β⁺` |
| 1.3 | UMDSpaces §3.2 | yes | yes | Hilbert-space subordination with constant `p* − 1` |
| 1.3, 3.2 | RealVariableHarmonicAnalysis §1.2 | yes | yes | weak `(1,1)` and strong type of `M` |
| 1.3 | RealVariableHarmonicAnalysis §1.4 | yes | yes | decomposition; weak type and `Lᵖ` bounds of Calderón–Zygmund operators |
| 1.3, 1.4 | RealVariableHarmonicAnalysis §8.1 | yes | yes | Cotlar's inequality with `M_δ`, `0 < δ ≤ 1`; `Lᵖ` bound of `T_*`; weak type of `T_*` is this roadmap's target |
| 1.4 | HilbertTransformAndLittlewoodPaleyTheory §2.2 | yes | yes | principal value on `𝓕⁻¹(L¹)` has symbol `−i sgn ξ` |
| 2.1 | BochnerSpaces §5.2 | yes | yes | `k_ε ∗ f → (∫k) f` in `Lᵖ`, every integrable kernel, arbitrary support |
| 2.1, 3.2 | OperatorsOnBochnerSpaces §5.1 | yes | yes | majorant bound at every `x`; convergence at Lebesgue points with `Mf(x) < ∞`; finite for `f ∈ Lᵖ` |
| 3.1 | HilbertTransformAndLittlewoodPaleyTheory §1.1 | yes | yes | conjugate-symmetric scalar symbols, same norm in the Gaussian complexification |
| 4.1 | DiracScatteringAndNonlinearFourierTransform §2.6 | yes | yes | boundary map of `H²` onto `{𝓕g = 0 on (−∞, 0)}`; `F(z) = ∫_0^∞ φ(s) e^{isz} ds` |

Earlier findings at this head: R01 repaired (2.1 now reads "The `Lᵖ` mollification theorem of BochnerSpaces §5.2 … the approximate-identity theorem of OperatorsOnBochnerSpaces §5.1", with both in the contracts); R02 repaired (bullet "Convolution theorems on `L²`" with two Lean statements, cited by the semigroup bullet and by the *Needs* line of 5.3; the `L¹`-kernel form is cited as `TauCeti.coeFn_fourier_convolutionLp`, opened at the pin); C01 repaired (first bullet of 5.1); C02 repaired (hypothesis dropped, with the reason); C03 repaired (the roadmap named is an open pull request); C04 repaired; N01–N03 repaired.

- Source locators checked against the text: 0 of 57 page locators (King and Grafakos not readable; Pichorides, Kober, Davis, Stein–Weiss not readable through an accepted host).
- Library declarations opened at the pin: 19 (Tau Ceti: `rieszSymbol`, `rieszSymbol_real`, `rieszKernel_real`, `rieszTransform`, `rieszProjection`, `rieszProjectionSymbolLp`, `upperHalfPlaneSchwarzIntegralFun`, `upperHalfPlaneSchwarzIntegralFunNormalized`, `upperHalfPlanePoissonMeasure`, `fourier_upperHalfPlanePoissonKernel_mul_I`, and the elaborated types of the 17 pinned `#check` lines, among them `coeFn_fourier_convolutionLp`, `adjoint_rieszTransform`, `ae_rieszTransform_eq_integral`, `hasStandardKernel_rieszTransform`; modules `Normed/Interpolation/ComplexMethod/RieszThorin` and `Fourier/L2Multiplier/Basic` exist).
- Cross-roadmap citations resolved: 10 supplier citations (table) and 3 scope-only ones (RealVariableHarmonicAnalysis §3.2 and §9.2, PDE §2.3), all on main; the three open roadmaps named as owners or consumers exist as open pull requests and name this roadmap as owner of the copied definitions.
- Dependency check: `depcheck: 28 roadmaps, 117 edges, 0 problem(s)`; no UPWARD or CYCLE line. All automatic checks passed; no change outside the folder.
- Elaboration: `Suggested.lean` gives 35 `sorry` warnings and no other warning or error. One-tactic probe (`rfl`, `trivial`, `simp`, `infer_instance`) on a copy: none of the 35 theorems closes. Elaborated types compared with the README: the four definitions of 1.1 do not carry `[CompleteSpace E]`, which their bodies do not need; every theorem keeps its binders.
- Headline theorems: the 35 Lean-named statements are stated; the twelve prose items are corollaries or route steps and are named in the module docstring (N01); the four consumed bullets are named there.
- Pull request text: title, supplier list, counts (35 theorems, 12 prose, 4 consumed, 6 definitions), imports and pins (Lean 4.37.0-rc1, Mathlib `9a422c5`, Tau Ceti `f98bd9c`) agree with the head.
- Duplication by object: no Mathlib or Tau Ceti declaration and no roadmap on main or open states the pointwise principal value, its maximal function, Pichorides' constant, the `L²` convolution theorems, or the multiplier theorem for operators commuting with translations in the form of 5.1.

Downstream use: the principal value is the `L²` operator (1.4), 4 clauses: `f ∈ L²` → Mathlib `MemLp`; principal value → 1.1 `hilbertTransform`; `L²` operator → Tau Ceti `TauCeti.rieszTransform ℂ 1`; almost everywhere equality → Mathlib; stated in Lean and elaborates.

Downstream use: `‖H f‖_p ≤ A_p ‖f‖_p`, sharp (3.1), 4 clauses: `1 < p < ∞`, `f ∈ Lᵖ` → Mathlib; `A_p` → 3.1 `pichoridesConstant`; `H f` → 1.1, with almost everywhere existence from 1.3 and HilbertTransformAndLittlewoodPaleyTheory §1.2; sharpness → 3.1; both stated in Lean.

Downstream use: what ConjugateFunctionAndFiniteHilbertTransform consumes (its scope section), 7 clauses: truncations and existence → 1.1, 1.3; affine rules → 1.2; `H P_y = Q_y` → 2.1; constant, bound, sharpness → 3.1; skew-symmetry, inversion → 3.2; eigenfunctions → 4.2; moments, Tricomi → 5.2, 5.3; each a Lean-named statement here.

Overlap check: read ConjugateFunctionAndFiniteHilbertTransform, TemperedDistributionsHomogeneousAndPrincipalValue, FourierTransformPositivityInversionAndClassicalPairs, StieltjesTransform, HilbertTransformAndLittlewoodPaleyTheory, RealVariableHarmonicAnalysis, DispersiveHarmonicAnalysis; `H φ = π⁻¹ (p.v. 1/x) ∗ φ` on Schwartz functions → TemperedDistributionsHomogeneousAndPrincipalValue (not stated here); the circle, the finite transform and the tables of pairs → ConjugateFunctionAndFiniteHilbertTransform (not stated here); the Poisson kernel's transform and semigroup in `ℝⁿ` → FourierTransformPositivityInversionAndClassicalPairs (here the one-dimensional transform is Tau Ceti's); doubly truncated limit and UMD bound → HilbertTransformAndLittlewoodPaleyTheory §1.2 (consumed); Cotlar's inequality → RealVariableHarmonicAnalysis §8.1 (consumed); the definitions of 1.1 and Pichorides' constant → this roadmap, copied under other namespaces by the three later roadmaps, which name it as owner.

Source independence: 0 passages compared with the sources (none of the six could be read); largest share King, about 30 of 57 page locators; contents not compared with King's table of contents; by the README's own King page numbers the sections run 146/155, 203/170/148/212, 215/195, 157/160/168/184/187, which is not King's order.

Research link: 3.1 is the theorem of Pichorides (1972), 3.3 the law of Stein and Weiss (1959), 3.4 Kober (1942); 1.3 is the scalar case of the UMD theory consumed from HilbertTransformAndLittlewoodPaleyTheory; Davis's (1974) weak type constant is named as open ground. This rests on the README's references and supplier sections.

## Not verifiable

- King, *Hilbert Transforms*, vol. 1 (about 30 page locators): Cambridge University Press; the publisher's page is the only location found and is not an accepted host.
- Grafakos, *Classical Fourier Analysis*, 3rd ed. (about 27 page locators, including Corollary 5.3.6, Theorems 5.1.5, 5.1.7, 5.1.12, 2.5.2, 2.5.10 and Exercises 5.1.4, 5.1.8, 5.1.11, 5.1.12): Springer, paywalled.
- Pichorides (1972) and Stein and Weiss (1959): the journals' pages are on no accepted host. Kober (1942) and Davis (1974): the publisher's pages refused the request.
- The README's remark in 4.1 that King's printed condition (4.454) asks less than his proof uses: not checked, for the same reason. The mathematics of the remark was checked (`e^{−z²}` has finite but unbounded horizontal `L²` norms and `𝓕G(−0.4) = 0.365397 ≠ 0`).
- The README's and the description's account of what lean-SFIT and lean-DLMF prove: those repositories were not read.

## Source issues

- none

## For the human reviewers

- **Not tested.** King (about 30 of 57 page locators) and Grafakos (about 27) could not be read; wording and arrangement were not compared with either, and no page locator was checked against the text.
- **Licence.** The docstring of `hilbertTruncated` in `TauCetiRoadmap/HilbertTransformOnTheLine/Suggested.lean` says its form is that of lean-SFIT's `SFIT.Hilbert.Basic.PrincipalValue`; the README's "Prior formalization" says lean-SFIT has the same `conjugatePoissonKernel` and lean-DLMF an identical constant. Neither repository's licence was read.
