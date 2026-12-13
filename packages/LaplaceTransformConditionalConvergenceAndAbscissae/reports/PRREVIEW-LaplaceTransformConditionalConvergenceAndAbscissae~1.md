# Review of LaplaceTransformConditionalConvergenceAndAbscissae (pull request #5744 at 71d80b1)

**Verdict:** needs changes

**Summary.** Changes are needed, for one reason: uniqueness (the corollary of 4.1), the support theorem (4.2) and inversion by residues (4.3) are stated for scalar functions only, and the README says the vector-valued forms need separability arguments, which is false: each follows from the scalar statement by applying continuous linear functionals, and a companion roadmap already uses 4.2 for a Banach-valued function. Every stated theorem, formula and Check I recomputed is correct, the file elaborates with `sorry` as the only warning, and no sorried statement closes in one tactic. There are three small corrections and two format notes, none blocking. None of the four cited books could be read, so no locator was checked against its text; that and two further points are left to the human reviewers.

## R01 (P2) — Uniqueness, the support theorem and inversion by residues hold for Banach-valued functions by a reduction that needs no separability, so the sentence that excludes them is false and the three statements are narrower than they need be

The roadmap's subject is the transform of functions "with values in a complex Banach space" (Summary, line 5), but the Conventions (lines 64–65) restrict 4.1–4.3 to `f : ℝ → ℂ`, and "Beyond this roadmap" (lines 876–878) gives the reason: "the reduction by continuous linear functionals needs separability arguments that the scalar statements avoid". A reader concludes that vector-valued uniqueness is out of reach here. It is not, and it is the statement a consumer needs: AbelianAndTauberianTheoremsForLaplaceIntegrals §5.1 cites §4.2 for the uniqueness of an `E`-valued `Φ`.

How I know. Let `x*` be a continuous linear functional on `E`. It commutes with interval integrals and limits, so `x* ∘ f` has improper transform `x*(F)` wherever `f` has transform `F`.

- Uniqueness: if the transforms of `f` and `g` agree on a half-plane, the scalar corollary gives `∫₀^t x*(f) = ∫₀^t x*(g)` for every `t`, that is `x*(∫₀^t f − ∫₀^t g) = 0` for every `x*`. Hence `∫₀^t f = ∫₀^t g` for every `t` (the dual separates points), and `f = g` a.e. by the Mathlib lemma the corollary already cites, which is stated for Banach-valued functions. The exceptional null set never depends on `x*`, because the argument passes through the primitives.
- 4.2: for entire `G : ℂ → E` with the two bounds, `x* ∘ G` satisfies the scalar hypotheses for `x* ∘ f` (the two agree on `Re s > σ_c(f)`, hence on `Re s > σ_c(x* ∘ f)` by the identity theorem). So `∫_h^t x*(f) = 0` for all `t > h`, and as above `f = 0` a.e. on `(h, ∞)`. The converse direction is the same computation as for scalars.
- 4.3: the conclusion is an equality of two vectors, so it holds once it holds after every `x*`; continuity at `t`, bounded variation, the bound on `F` and `TauCeti.HasLaplace` (by the pinned `ContinuousLinearMap.hasLaplace`) all pass to `x* ∘ f` and `x* ∘ F`.

Only 4.1 itself does not reduce this way: functionals give weak convergence of the truncated Bromwich integrals, not norm convergence. That is not a matter of separability either.

The smallest change: state the uniqueness corollary of 4.1, 4.2 and 4.3 for `f : ℝ → E` (in `Suggested.lean`, `ae_eq_zero_Ioi_iff_exists_entire` and `eq_sum_circleIntegral_of_hasLaplace` with `E` in place of `ℂ`), with the reduction above as the route; replace the sentence at lines 876–878 by what is true (the integrated inversion formula 4.1 for `E`-valued `f` needs norm convergence of the Bromwich integrals, which the scalar supplier section does not give); and adjust lines 64–65 to match.

## C01 — The reason given in the Check that `e^{t²}` has no convergent transform would also rule out the roadmap's own convergent example

In the Checks of 1.1 (lines 130–131) divergence at every `s` is justified by "`e^{−st + t²}` is unbounded on every half-line". An unbounded integrand does not prevent improper convergence: for `f(t) = eᵗ sin(eᵗ)` at `s = 1/2` the integrand `e^{t/2} sin(eᵗ)` is unbounded and the integral converges (`σ_c = 0`, Checks of 1.3). The claim itself is true. A reason that proves it: `Φ(t) = ∫₀^t e^{u²} du` has no limit and `ω(Φ) = ⊤`, so `σ_c = ⊤` by 1.4.

## C02 — The supplier contract for the decay theorem describes a weaker statement than the one the routes of 2.1 and 2.2 use

Under "From Tau Ceti" (lines 833–834) the module `TauCeti/Analysis/LaplaceTransform/Decay.lean` is said to give that the transform "tends to `0` as `|Im s| → ∞` on a line". The corollary of 2.1 needs the limit in the whole closed half-plane, and the route of 2.2 needs it uniformly in `Re s ≥ Re s₀ + ε`. The pinned theorem `TauCeti.tendsto_integral_Ici_smul_cexp_neg_mul_cocompact` does give this: for `f` integrable on `[0, ∞)` the transform tends to `0` along `cocompact ℂ ⊓ 𝓟 {z | 0 ≤ z.re}`. Naming that declaration and its statement in the contract makes the two routes checkable.

## C03 — Two of the four "companion roadmaps" exist under names the README does not give, and two exist nowhere

"Downstream consumers" (lines 726–734) and the last bullet of "Not owned here" (lines 794–795) hand Abelian and Tauberian theorems, the Mellin transform, the Stieltjes transform and the Kontorovich–Lebedev transform to unnamed companion roadmaps. The first two are AbelianAndTauberianTheoremsForLaplaceIntegrals and MellinTransformOnWeightedSpaces, both open pull requests; a roadmap on the Stieltjes transform or on the Kontorovich–Lebedev transform is neither on main nor among the open pull requests. Name the two that exist, and say of the other two that they are outside this roadmap and planned.

## N01 — Process wording in the README

"The open pull request *Add Dunkl–Laplace injectivity and inversion interfaces*" (line 791), "The revision *AsymptoticExpansions: Lerch's theorem (§4.4a) …*" (lines 782–784) and "is to be moved as it stands" (lines 74–75, and the module docstring of `Suggested.lean`) date the text. Citing JackIntegralTransforms and AsymptoticExpansions by roadmap and section says the same without the state of a pull request.

## N02 — Pinned results named by file rather than by declaration

Several routes and contracts name a Tau Ceti file where a declaration is meant, for example `Elementary.lean` for `TauCeti.hasLaplace_const`, `TauCeti.hasLaplace_cexp_mul` and `TauCeti.hasLaplace_pow`, `Fourier.lean` for `TauCeti.HasLaplace.fourierIntegral_probChar_eq`, `LpSpace.lean` for `MeasureTheory.Integrable.eLpNorm_fourier_two_eq`, and `IntegralComplexRate.lean` for `Complex.integral_cpow_mul_log_mul_exp_neg_mul_Ioi`. The declaration names are what an implementer searches for.

## Questions for the author

- Is the integrated inversion formula of 4.1 for `E`-valued `f` the complex inversion theorem of Arendt–Batty–Hieber–Neubrander, §2.3? If so, 4.1 can be stated for `E` as well, with that locator. I could not read the book, so I do not know its exact statement.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 bridge and definitions | `(1+t)⁻¹` at `s=i`; `1/t`; pinned `TauCeti.HasLaplace` opened | `e^i E₁(i)` = 0.343378 − 0.621450i by hand; `HasLaplace` = integrable ∧ integral = z; `1/t` interval integrals 0 | agrees | none |
| 1.1 Check `e^{t²}` | `e^{t/2} sin(eᵗ)` | integrand unbounded, integral converges (`σ_c = 0`) | claim true, reason invalid | C01 |
| 1.2 representation | `f=1, s₀=1`; `(1+t)⁻¹, s₀=i, s=1+i` | `(s−1)/((s−1)s) = 1/s`; `e^{1+i}E₁(1+i)` = 0.410594 − 0.262728i | agrees | none |
| 1.3 half-plane, `σ_c ≤ σ_a`, nonnegative case | `eᵗ sin eᵗ`; non-locally-integrable `f` | `σ_c=0`, `σ_a=1`; both abscissae `⊤` for `1/t` | agrees | none |
| 1.3 Doetsch's example | substitution `v = exp(eᵗ)`; `x=0, −5` | block `∫ (log v)^{−x−1} v^{−1/2}`; `I₁₀(0)`≈0.131, `I₁₀₀₀(0)`≈0.00458; max 75.02 at `log n = 8` | `σ_c=⊥`, `σ_a=⊤` | none |
| 1.4 growth bound | `e^{−t}`; `(1+t)^{−2}`; `cos`; `f=0`; `g=2` without `C` | `σ_c=−1=ω(Φ−1)`, `ω(Φ)=0`; `0=0`; `0=0`; `⊥=⊥`; `⊤` vs `0` | agrees | none |
| 1.5 holomorphy, derivatives | `sin t/t` at `1/2`; `f=1`; sign `tⁿ` | `arctan 2`=1.107149, derivative −0.8 = −𝓛sin(½); `(−1)ⁿn!/s^{n+1}` | agrees | none |
| 2.1 sector decay | `δ>1` (sector is a point); `eᵗ sin eᵗ` on `Re s=0.1` | filter `⊥`, trivially true; stationary phase gives `√(2π) y^{0.4}/2` = 7.908 at `y=100` | agrees | none |
| 2.2 `o(|y|)` | uniformity as `Re s → ∞`; `F=1/s` | sector part bounded by 2.1; elsewhere `|s−s₁| ≤ 2|Im s|` times a transform tending to 0 on a closed half-plane | agrees | C02 |
| 3.1 substitutions | advance `f=1,b=1`; dilation `e^{−t}, a=2`; wrong sign | `e^s·e^{−s}/s=1/s`; `1/(s+2)`; `e^{−2s}/s ≠ 1/s` | agrees | none |
| 3.2 primitive | complex `s`; `1_{[0,1]}` at `s=0`; `sin t/t` at `½` | kernel mass `|s|/Re s` finite iff `Re s>0`; `Φ=min(t,1)` diverges; `2 arctan 2` | agrees | none |
| 3.3 differentiation | `n=0`; `n=1` cos; `n=2` sin at `s=2`; junk integrals | trivial; `−½ = ½−1`; `−1/5 = 4/5−0−1`; `g k` continuous on `(0,∞)` by descent, no junk | agrees | none |
| 3.4 convolution | `e^{−t}∗sin t/t` at 0; `J₀∗J₀` | `π/2`; `1/(s²+1)` = 𝓛sin, diverges at 0; Mathlib `posConvolution` body opened | agrees | none |
| 4.1 integrated inversion | `f=1,x=1`; `e^{−t}`, `x=−½`; `t=0` | residue `t`; `−e^{−t} ≠ 1−e^{−t}`; `Φ(0)=0` continuous | agrees | R01 (scalar only) |
| 4.2 support theorem | `1_{[0,1]}`, `h=1` and `h=½`; `h=0`; `E`-valued via functionals | 0.199, 0.100, 0.050 bounded; 2.42, 14.8, 1101 unbounded; bounded entire ⇒ 0; reduction valid | scalar true, `E`-valued true | R01 |
| 4.3 residues | `1/(s(s−½))`, `t=1`; `e^{−s}/s`; `M<0`; `Z=∅`; `R<0` | −2 + 3.297443 = 1.297443 = `f(1)`; bound fails on left; `F≡0`, `f(t)=0` | scalar true, `E`-valued true | R01 |
| 4.4 Post–Widder | `sin`, `t=1`, `k=10`; `f=1`; exponent `k`; jump | 0.8421; 1; `t/k→0`; Gamma(k+1, k) ≤ 1 tends to ½ | agrees | none |
| 5.1 Parseval | `e^{−t}`, `x=0`; kept `(2π)⁻¹` | `½ = ½`; `1/(4π)` = 0.0796 ≠ ½ | agrees | none |
| 6.1 sine, cosine | `a=0.7+0.3i`, `s=1.5+0.8i`; `a=2i, s=1` | 0.18787 − 0.11432i; 0.43953 − 0.21864i; truncated integral 1.10·10⁴ | agrees | none |
| 6.2 logarithms | `ν=0`, `s=1, 2`; real-rate pinned form at `z=ν+1` | `−γ`; −0.635181; `(Γ′−Γ log x)x^{−z} = Γ x^{−z}(ψ−log x)` | agrees | none |
| 6.3 Laguerre | `n=0,1,2,5` at `s=2`; `α=1`, `n=2`; pinned definition opened | `1/2, 1/4, 1/8, 1/64`; `3/2−3/4+1/8 = 7/8`; coefficients `(−1)ᵏ C(n,k)/k!` at `α=0` | agrees | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ArithmeticDirichletSeriesPartII §0.1 | yes, on main | yes | predicate with default measure, convergence, value, uniqueness |
| 3.3 | ArithmeticDirichletSeriesPartII §0.1a | yes, on main | yes | comparison only |
| 4.1 | AnalyticNumberTheoryPartIII §7.3 | yes, on main | yes | two-sided Laplace form, `g : ℝ → ℂ`, bounded variation near `u₀`; hypotheses met by `Φ` |
| 4.3 | AnalyticNumberTheoryPartIII §7.3 | yes, on main | yes | applied to `1_{(0,∞)} f`, interval inside `(0, ∞)` |
| 5.1 | ProbabilisticAndMetricNumberTheoryPartII §2.5 | yes, on main | yes | two-sided predicate, splitting, zero extension |
| 6.1 | ArithmeticDirichletSeriesPartII §0.1 | yes, on main | yes | additivity |
| 6.2 | AsymptoticExpansions §4.1 | yes, on main | yes | `Γ(s) z^{−s}` for `Re s, Re z > 0` |

- Downstream use: conditional half-plane theory (1.1–1.5), 6 clauses: improper transform → 1.1; representation → 1.2; `σ_c`, `σ_a` → 1.3; growth bound → 1.4; holomorphy → 1.5; absolutely convergent transform → pinned `TauCeti.HasLaplace`.
- Downstream use: uniqueness for the consumer AbelianAndTauberianTheoremsForLaplaceIntegrals §5.1, 3 clauses: improper transform → 1.1; equality on a half-plane → 4.1 corollary and 4.2; values in `E` → no provider (R01).
- Source locators checked against the text: 0 of 48 (all four books are paywalled).
- Library declarations opened at the pin, 6 read in full: `TauCeti.HasLaplace` (`TauCeti/Analysis/LaplaceTransform/Basic.lean`), `TauCeti.tendsto_integral_Ici_smul_cexp_neg_mul_cocompact` (`Decay.lean`), `TauCeti.norm_smul_iteratedDeriv_sub_le_of_hasLaplace` (`PostWidder.lean`), `Polynomial.laguerre`, `Complex.integral_cpow_mul_log_mul_exp_neg_mul_Ioi`, Mathlib `MeasureTheory.posConvolution`; the signatures of the other cited Tau Ceti declarations were read in `Basic.lean`, `Elementary.lean`, `Fourier.lean` and `Fourier/LpSpace.lean`, and all 26 `#check` lines of the file resolve.
- Duplication by object: the pinned Tau Ceti and Mathlib have no improper Laplace transform, no abscissa for Laplace integrals, no complex-rate sine or cosine pair and no Laguerre pair; nothing on main states them.
- Cross-roadmap citations resolved: 7 in `*Needs:*` lines (table above) and 5 in the scope section (PositivityOfDirichletSeriesWithKernels Layer 6, SpecialFunctionsGamma §3.4, TauberianBoundaryConvergence N1, AsymptoticExpansions §§3.3, 4.2, 4.4), all present.
- Dependency check: `depcheck: 29 roadmaps, 124 edges, 0 problem(s)`; no change outside the folder.
- Elaboration: `Suggested.lean` elaborates, 27 `sorry` warnings and nothing else; the elaborated types of all 35 declarations were compared with the README (the five definitions and the proved lemma do not carry `[CompleteSpace E]`, every theorem does); one-tactic probe (`rfl`, `simp`, `exact?`) closes none of the 27.
- Pull request text: the counts (24 headlines, 27 statements, 27 `sorry`, seven definitions, one proved statement) and the pins (Lean 4.37.0-rc1, Mathlib 9a422c5, Tau Ceti f98bd9c) agree with the head.

Overlap check: read AbelianAndTauberianTheoremsForLaplaceIntegrals, AsymptoticExpansions, SpecialFunctionsGamma, PositivityOfDirichletSeriesWithKernels; the improper transform and its abscissae are owned here and cited (with the definitions copied under its own namespace) by AbelianAndTauberianTheoremsForLaplaceIntegrals; nothing else shared.

Source independence: 0 passages compared with 0 sources (Doetsch, Arendt–Batty–Hieber–Neubrander, Schiff and Oberhettinger–Badii are all unreadable); largest share Doetsch, 33 of 48 locators; contents not compared, since the contents page is behind a login. By the theorem numbers the README cites, 3.1–3.4 run parallel to Doetsch §§7–10, where `*Needs:*` forces 3.2 before 3.3 and 3.1 before 3.4; Layers 1, 2, 4 and 6 do not follow its order.

Research link: the conditional half-plane theory, the growth characterization of the abscissa and the Post–Widder formula are Chapter 1 of Arendt, Batty, Hieber and Neubrander (2011), where they serve vector-valued Cauchy problems; the remaining statements are from Doetsch (1974). This rests on the README's references; neither text was read.

## Not verifiable

- Doetsch (Springer, 1974): every locator of the sample (Theorems 3.4, 3.5, 6.1, 7.1–7.7, 8.1, 9.1–9.3, 10.4, 23.2, 23.8, 24.4, 27.1, 27.3, 31.7, 31.8, the example of §3, table nos. 19, 25, 37); the DOI resolves only to a paywalled page.
- Arendt–Batty–Hieber–Neubrander (Birkhäuser, 2011): Proposition 1.4.1, Example 1.4.2, Theorems 1.4.3, 1.5.1, 1.7.7, (1.10); paywalled.
- Schiff (Springer, 1999): Theorem 4.3 and (2.6); paywalled.
- Oberhettinger–Badii (Springer, 1973): 3.3, 6.37, 7.1–7.2, 11.40; paywalled.
- Whether Doetsch's example in §3 is the function `doetschExample` as defined here; its two abscissae were verified independently of the source.

## Source issues

- none

## For the human reviewers

- **Not tested.** Doetsch carries 33 of the README's 48 source locators; neither its text nor its table of contents could be read, so wording and arrangement were not compared with it or with the other three books.
- **Licence.** The README ("Prior formalization") says the definitions agree with the author's own project lean-SFIT (Apache 2.0, commit 33d8c89); the Lean file was not compared with that repository.
- **Scope.** The four sources are a 1974 textbook, a 2011 research monograph, a 1999 undergraduate text and a 1973 table of transforms; the README cites no research article.
