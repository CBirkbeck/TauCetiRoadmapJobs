# Review of KontorovichLebedevTransform (pull request #6135 at 307fe63)

**Verdict:** needs changes

**Summary.** Changes are needed for one statement: the inversion theorem of the Lebedev–Skalskaya transform (8.1) is false in `L_{ν,p}` norm for `−1 < ν ≤ 0`, by a one-line counterexample built from the roadmap's own closed form; the range that the argument of 5.2 supports is `0 < ν < 1/2`. Everything else that could be computed agrees with the text (the other 21 Lean statements, the Checks, the supplier citations). There are no small corrections and two format notes. None of the five cited books could be read legally, so their locators are unverified and the wording and arrangement checks against them are left to the human reviewers.

## R01 (P1) — The inversion of the Lebedev–Skalskaya transform in `L_{ν,p}` fails for `−1 < ν ≤ 0`

The statement at stake is the "Inversion" bullet of 8.1 (README line 617) and `tendsto_lebedevSkalskayaRegularizedInverse` in `Suggested.lean`, whose first conjunct says `‖I^{Re}_ε 𝓚^{Re} f − f‖_{ν,p} → 0` for `−1 < ν < 1/2`. An implementer would be asked to prove a false theorem.

Take `ν = −1/2`, `p = 1` and `f(y) = y` on `(0, 1)`, `0` elsewhere; `‖f‖_{ν,1} = ∫₀¹ y · y^{−3/2} dy = 2`. By the closed form of 8.1 (which I rederived from the two cosine representations and confirmed numerically, see below), `(I^{Re}_ε 𝓚^{Re} f)(x) = (x^ε sin ε/π) ∫₀¹ (K_0(R) + (x + y) K_1(R)/R) y dy` with every term positive. For `x < 1/4` and `2x < y < 1` one has `R ≤ x + y ≤ 3y/2 ≤ 3/2`, and `z K_1(z)` decreases, so `K_1(R) ≥ 0.416/R` and `(x + y) K_1(R)/R ≥ 0.416/(x + y) ≥ 0.277/y`. Hence `(I^{Re}_ε 𝓚^{Re} f)(x) ≥ 0.044 x^ε sin ε` on `(0, 1/4)`, while `f(x) = x`. Then `∫₀^{1/4} |I^{Re}_ε 𝓚^{Re} f − f| x^{−3/2} dx ≥ 0.044 sin ε ∫₀^{1/4} x^{ε−3/2} dx − 1 = ∞` for every `ε < 1/2`: the norm is infinite for all small `ε` and does not tend to `0`. Numerically, at `ε = 0.1` the closed form is `0.0329`, `0.0202`, `0.0155` at `x = 10⁻², 10⁻³, 10⁻⁴`, that is `≈ 0.039 x^{0.1}`, against `f(x) = x`. The same lower bound gives failure at `ν = 0`, `p = 1`. The cause is the tail of the kernel: for `y ≫ x` it is `≈ 1/y`, exactly as for the kernel `y K_1(R)/R` of 5.2, so after `y = xt` the weighted mass `∫ (1 + t) t^{−ν}/(1 + t² − 2t cos 2ε) dt` converges at infinity only for `ν > 0`, as in 5.2, not for `ν > −1`. The kernel with `Im K_{1/2+iτ}` is `(x + y) K_1(R)/R − K_0(R)` times the same factor and has the same tail, so the prose bullet on `𝓚^{Im}` (line 620) carries the same range and the same defect.

The smallest change: replace `−1 < ν < 1/2` by `0 < ν < 1/2` in the Inversion bullet, in the `𝓚^{Im}` bullet and in the last sentence of the proof route of 8.1, and `(hν₀ : -1 < ν)` by `(hν₀ : 0 < ν)` (with the docstring) in `tendsto_lebedevSkalskayaRegularizedInverse`; add the instance above as a negative-control Check. If Yakubovich's Theorem 6.3 prints `−1 < ν < 1/2`, then either his (6.39) carries a power of `x` that the definition here lacks or the printed range is an error; I could not read the book, so please compare (6.39) and (6.40) with the definition and say which. The almost-everywhere conjunct is not affected by this instance.

## N01 — Two `*Needs:*` lines omit inputs their routes name

The route of 2.1 uses `K_0(y) = O(log(1/y))` at `0` (SpecialFunctionsBessel §2.2, which 5.1 already cites for it), and the route of 5.2 uses Minkowski's integral inequality and a maximal-function bound; the pinned Tau Ceti has both (`TauCeti/Analysis/Inequalities/WeightedHardy.lean`, `TauCeti/Analysis/Sobolev/GagliardoNirenberg/MaximalFunction.lean`). Listing them would let an implementer find them.

## N02 — In step 4 of the route of 5.1 the letter `φ` is both the function being inverted and the phase

"`|φ″| ≍ 1/T`" and "`|φ′|` is bounded below" (lines 441–444) refer to the phase `r ± T α(r)`; another letter would avoid the clash.

## Questions for the author

- What do Yakubovich's Theorem 6.3 and (6.39) print (the range of `ν` and the power of `x` in front of the integral)? The book is not legally readable online, so I could not tell a transcription slip from an error in the source.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 cosine form, realness | `K_0(1)`, `K_i(1)`, `K_{2i}(1/2)`, `K_{0.7i}(3)`, `K_1(1)` by quadrature of the cosine form | `0.421024`, `0.289428`, `0.016502`, `0.032341`, `0.601907`; README the same | agrees | none |
| 1.2 shifted contour and bound | `τ=1.3, x=0.8, δ=0.9`; `δ=1.4` at `τ=x=1`; `δ=π/2` | `K=0.259636`; bound `0.288308`; `e^{−1.4}K_0(cos 1.4)=0.4707 ≥ 0.2894`; `e^{−1.4}K_0(1)=0.103823` fails | agrees | none |
| 2.1 convergence, decay | Hölder exponent; `𝓚[e^{−x}](0.8)`, `𝓚[e^{−2x}](0.8)`, `𝓚[xe^{−x}](0.8)`; `δ=0` | `(1/p−ν)q=(1−ν)q−1`; `0.409853`, `0.2571`, `0.224053` (derivative of 3.3); `∫K_0e^{−y}=1` | agrees | none |
| 3.1 cosine index integral, Lebedev's expansion | `w=0`, `0.8`, `0.8+i`, `1.2i`; `θ=0.5`; derivative in `φ` | `0.428092`, `0.276075`, `0.346307/0.506972`, `0.624337`, `0.415408`; `d/dφ` gives `(π/2)x sin θ e^{−x cos θ}` | agrees | none |
| 3.2 product formula, Macdonald | `x=0.7, y=1.9, τ=1.7`; `α=0, 1.1`; `x=y`; `d/dα` | both sides `0.0090902`; `0.087019`; LHS quadrature `0.123777` = `(π/2)K_0(R)`; DLMF 10.32.17 at `x=y`; `0.076420` | agrees | none |
| 3.3 Laplace pairs, composition | `(τ,θ)=(0.9,0.6)`, `(0.9,2.5)`; `α=0.5, 1.7`; `θ=0`, `τ=0` junk | `0.374360`, `2.924160`; `0.311388`, `0.140888`; Lean RHS `0` at `θ=0` vs integral `πτ/sinh πτ` | agrees; `θ≠0`, `τ≠0` needed and present | none |
| 4.1 Mellin–Barnes | `s=1, τ=0.8`; `mellinInv` at `x=1`; `𝓜K(1−s)` | `0.827128`; `(2π)⁻¹∫F(ν+iy)dy=(2πi)⁻¹∫F ds`; `2^{−1−s}Γ·Γ`, needs `ν<1` | agrees | none |
| 5.1 Lebedev inversion | `φ=e^{−x}`; hypotheses vs DLMF 10.43.31(b) with `g=xφ`; `J_0` identity LHS; `K_0(−ir)−K_0(ir)` | `∫τ²K=(π/2)xe^{−x}` gives `e^{−x}`; `∫|φ|log(1/x)`, `∫|φ|x^{1/2}` match; `0.509174`; `πiJ_0(r)` | agrees | none |
| 5.2 regularized inverse | `f=e^{−x}, x=1.3`, `ε=1, 0.3, 0.05`; `cos 2ε` control; `ν≤0` tail | closed form `0.076870`, `0.181345`, `0.254305`; `0.059721`; tail `x^ε sin ε ∫f/y` needs `ν>0` | agrees, range `0<ν<1` sharp | none |
| 6.1 Plancherel | `f=e^{−x}`; exponentials `(0.4,1.1)`, `(1.2,1.2)`; weight at `1` | `2∫τ³/sinh πτ=1/4=∫xe^{−2x}`; `0.529190`, `1.903991`; `2.340264` | agrees | none |
| 7.1 operational rule | `W′` from the equation; `f=xe^{−x}, τ=0.9` | `W′=K(xf″+f′−xf)+τ²x⁻¹Kf`; quadrature `−0.27189`, formula `−0.271952`; `−0.164077` control | agrees | none |
| 8.1 kernel, closed form | `x=0.9, τ=1.4`; `f=e^{−x}`, `ε=0.6, 0.1`; rederivation with `ξ=i(π−2ε)` | `0.200949`, `0.141672`; definition `0.205646` = closed form `0.205646`; `0.354338`; `cosh(ξ/2)=sin ε` | agrees | none |
| 8.1 inversion (R01) | `ν=−1/2, p=1, f=y·1_{(0,1)}`, `ε=0.1` | closed form `0.0329, 0.0202, 0.0155` at `x=10⁻²,10⁻³,10⁻⁴`; `f(x)=x`; norm of difference `∞` | FALSE for `−1<ν≤0` | R01 |
| `powerMeasure`, weight | `L_{1/2,1}`, `L_{1,2}` norms of `e^{−x}`; `1_{(0,1)}∉L_{0,1}` | `Γ(1/2)`, `1/4`; `∫₀¹x⁻¹=∞` | agrees | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | SpecialFunctionsBessel §5.1 | yes (main) | yes | agreement `K_ν(x) = positiveAxisBesselK ν x` |
| 3.1 | FourierCosineSineAndHankelTransforms §§1.1–1.2 | yes (open) | yes | `fourierCos g(ξ) = 2K_{2πiξ}(x)`; inversion at `x>0` under local bounded variation |
| 3.2 | FourierCosineSineAndHankelTransforms §1.2 | yes (open) | yes | same |
| 3.3 | FourierTransformPositivityInversionAndClassicalPairs §2.4 | yes (open) | yes | ratio pair, `|a|<1`; substitution gives `π sinh(θτ)/sinh(πτ)` |
| 4.1 | SpecialFunctionsBessel §11.4 | yes (main) | yes | DLMF 10.43.19, `|Re ν|<Re μ` |
| 4.1 | MellinTransformOnWeightedSpaces §4.2 | yes (open) | yes | transform on `X²_c`, unitarity consumed there; `c=ν` |
| 5.1 | SpecialFunctionsBessel §§1.4, 2.2, 5.1, 6.1, 6.2 | yes (main) | yes | 10.27.8, 10.4.4; 10.30.3; Bessel's integral; Hankel in `|ph z|≤π−δ`; 10.17.3 |
| 5.1 | AnalyticNumberTheoryPartIII §7.3 | yes (main) | yes | two-sided Laplace form at `c=0`, `u₀=0` |

- Source locators checked against the text: 3 of DLMF (10.32.9, 10.43.19, 10.43.30–10.43.31 with condition (b)); 10.27.8 and 10.4.4 only as SpecialFunctionsBessel §1.4 states them; 0 of the five books (none readable).
- Library declarations opened at the pin: `Complex.positiveAxisBesselK` and seven of its theorems (`TauCeti/Analysis/SpecialFunctions/Bessel/PositiveAxisK.lean`), `TauCeti.integral_mul_comp_mul_eq_mellinInv`, `TauCeti.differentiableOn_of_hasLaplace_re_gt`, the two van der Corput lemmas, `Complex.hasMellin_integral_cpow_mul_exp_neg_add_div_Ioi`, `ae_eq_zero_of_fourier_eq_zero`; no Kontorovich–Lebedev object in Tau Ceti or Mathlib.
- Cross-roadmap citations resolved: 8 rows above, all found; companion roadmap MehlerFockAndOtherIndexTransforms read as a consumer.
- Dependency check: `depcheck: 28 roadmaps, 117 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with 22 `sorry` warnings and nothing else; on a scratch copy none of the 22 theorems closes with `rfl`, `simp` or `infer_instance`; the 29 elaborated signatures were compared with the README statements, no binder lost.
- Downstream use: Lebedev's inversion (5.1), 7 clauses: kernel → 1.1; transform → 2.1; bounded variation → Mathlib `BoundedVariationOn`; two integrability conditions → Lean `h₀`, `h₁` (match DLMF 10.43.31(b)); one-sided limits → `hm`, `hp`; truncated integral → interval integral; limit → 5.1.
- Downstream use: Plancherel (6.1), 5 clauses: `L²(x dx)` → `powerMeasure 1`; target space → `kontorovichLebedevWeight`; isometry onto → `≃ₗᵢ`; agreement under the `K_0` condition → 2.1; inverse by truncations → 6.1.
- Downstream use: inversion on `L_{ν,p}` (5.2), 4 clauses: `L_{ν,p}` → `powerMeasure`; `I_ε` → definition in 5.2; closed form → 3.2; norm and a.e. limits → 5.2.

Overlap check: read MehlerFockAndOtherIndexTransforms, FourierCosineSineAndHankelTransforms, MellinTransformOnWeightedSpaces, SpecialFunctionsBessel; `K_{iτ}` and the transform are owned here (MehlerFock consumes them, SpecialFunctionsBessel lists the transform as outside it), the Mellin transform of `K_ν` by SpecialFunctionsBessel §11.4, cosine inversion by FourierCosineSineAndHankelTransforms §1.2; nothing has two owners.

Source independence: 3 passages compared with 1 source (DLMF), none shared beyond the formulas; largest share Yakubovich, 31 of 71 locators, then Sneddon 27; neither text nor table of contents could be read, so wording and arrangement were not compared with them. The README's own page numbers for Yakubovich run 40, 54, 63, 42, 54, 171 across Layers 2–8, not in the book's order.

Research link: Lebedev's inversion theorem (5.1) is the transform pair DLMF 10.43.30–10.43.31, which cites Lebedev (1965); Layers 2, 5.2, 6 and 8 are the `L_{ν,p}` and `L²` theory the README attributes to Yakubovich (1996); the open roadmap MehlerFockAndOtherIndexTransforms uses Layers 1–2. Rests on the README and DLMF §10.43.

## Not verifiable

- Yakubovich, *Index Transforms* (1996): publisher page refuses access, no legal copy found; all 31 locators unverified, including Theorem 6.3.
- Sneddon, *The Use of Integral Transforms* (1972): no legal copy found; 27 locators unverified.
- Lebedev, *Special Functions and Their Applications* (1965): no legal copy found; (5.14.14)–(5.14.16) and footnote 35 unverified (the hypotheses of 5.1 were checked against DLMF 10.43.31(b) instead).
- Oberhettinger, *Tables of Bessel Transforms* (1972), and Davies, *Integral Transforms and Their Applications* (2002): paywalled; locators unverified.
- The Checks of 5.1 on the jump and on `φ ≡ 1`, and the 20-digit agreement of 1.1, were not recomputed.

Automatic checks set aside as false positives: the section comment "Mathlib and Tau Ceti suppliers named in the README" of `Suggested.lean` was reported as having no declaration under it; it heads the `#check` lines that pin library declarations, which is what such a header is for.

## Source issues

- none

## For the human reviewers

- Not tested: Yakubovich's *Index Transforms* has the largest share of the locators (31 of 71) and Sneddon the next (27); neither text nor table of contents was readable, so wording and arrangement were not compared with them.
- Licence: the README's "Prior formalization" section says the author's project lean-SFIT (Apache 2.0, commit `33d8c89`) states the same targets; I did not compare `Suggested.lean` with it.
