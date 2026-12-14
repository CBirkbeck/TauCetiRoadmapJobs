# Review of LaplaceTransformConditionalConvergenceAndAbscissae (pull request #5744 at a9ab4c1)

**Verdict:** accepted

**Summary.** Accepted: no finding. The one finding of the previous review is repaired: uniqueness, the support theorem 4.2 and inversion by residues 4.3 are now stated for Banach-valued functions, with the reduction through continuous linear functionals written out, and its three small corrections and two format notes are repaired as well. Every statement, formula and Check was recomputed and agrees, the file elaborates with `sorry` as the only warning, and no sorried statement closes in one tactic. There is one format note and one question for the author, neither blocking. None of the four cited books could be read, so no locator was checked against its text; that and two further points are left to the human reviewers.

## Previous findings

- R01 (uniqueness, 4.2 and 4.3 scalar only, with a false reason): repaired. Conventions now read "The uniqueness corollary of 4.1, the support theorem 4.2 and inversion by residues 4.3 are `E`-valued and reduce to the scalar case by continuous linear functionals"; `ae_eq_zero_Ioi_iff_exists_entire` and `eq_sum_circleIntegral_of_hasLaplace` take `f : ℝ → E`; "Beyond this roadmap" now gives the true obstruction for 4.1 ("continuous linear functionals give only weak convergence of the truncated Bromwich integrals"). I rechecked the three reductions, including the passage from `Re s > σ_c(f)` to `Re s > σ_c(ℓ ∘ f)` by the identity theorem in 4.2.
- C01 (reason for `e^{t²}`): repaired. The Check of 1.1 now argues through 1.4: "the primitive `Φ(t) = ∫₀^t e^{u²} du ≥ e^{(t−1)²}` for `t ≥ 1` has no limit and grows faster than every exponential, so `σ_c = ω(Φ) = ⊤`".
- C02 (decay contract weaker than its use): repaired. The contract and the corollary of 2.1 now state the pinned theorem: limit `0` "along `cocompact ℂ ⊓ 𝓟 {z | 0 ≤ Re z}`", which is what the declaration says.
- C03 (unnamed companion roadmaps): repaired. The consumers and the scope section name AbelianAndTauberianTheoremsForLaplaceIntegrals, StieltjesTransform and MellinTransformOnWeightedSpaces, each an open roadmap whose text I read or located, and say that the Kontorovich–Lebedev transform is outside this roadmap.
- N01 (process wording) and N02 (files named where declarations are meant): repaired; the routes and contracts now name the declarations, and the README no longer speaks of pull requests or of moving a declaration.

## N01 — The last step of the uniqueness route in 4.1 names a lemma whose hypothesis the route has not yet reached

The route ends with `MeasureTheory.ae_eq_zero_of_forall_setIntegral_eq_of_sigmaFinite` "applied on intervals". That lemma asks for vanishing integrals over every measurable set of finite measure, while the route has `∫_a^b (f − g) = 0` for intervals only. One clause closes it: either the passage from intervals to measurable sets (a π-system argument), or Lebesgue differentiation of the primitive `∫₀^t (f − g) = 0`. The same sentence serves 4.2, which ends "as before".

## Questions for the author

- Equation (1.10) of Arendt–Batty–Hieber–Neubrander is cited for two different things: in 1.3 for the inequality `abs(f) ≤ abs(‖f‖)` (p. 29), and in the docstring of `expGrowthBound` in `Suggested.lean` for the definition of the exponential growth bound, which 1.4 places "on p. 29" without a number. Which of the two is (1.10)? I could not read the book.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 bridge, definitions | `(1+t)⁻¹` at `s=i`, `s=0`; `sin t/t`; `1/t`; `e^{t²}`; pinned `TauCeti.HasLaplace` read | `e^i E₁(i)` = 0.3433780 − 0.6214496i (series); `∫₀^{1000π}|sin t|/t` = 6.23931; `∫_{t−1}^t e^{u²} ≥ e^{(t−1)²}` | agrees | none |
| 1.2 representation | `f=1, s₀=1`; `(1+t)⁻¹, s₀=i, s=1+i`; `s=s₀` | `(s−1)/((s−1)s)=1/s`; `e^{1+i}E₁(1+i)` = 0.4105925 − 0.2627287i; `φ→F₀≠0` not integrable | agrees | none |
| 1.3 half-plane, `σ_c ≤ σ_a`, nonnegative case | `eᵗ sin eᵗ`; `(1+t)⁻¹`; `e^{2t}`; `e^{±t²}`; `f` not locally integrable | `σ_c=0`, `σ_a=1` (5.29322 at `1000π`); `0=0`; `2`; `⊥`, `⊤`; both `⊤` | agrees | none |
| 1.3 Doetsch's example | substitution `v = exp(eᵗ)`; blocks at `x = 0, −5, 10`; values at `log log 4`, `log log 5` | block `(log v)^{−x−1} v^{−1/2}`; 0.43206, 0.13134, 0.021637, 0.0045764; 75.02 at 2980, 72.01, 71.96; `2`, `−√5` | `σ_c=⊥`, `σ_a=⊤` | none |
| 1.4 growth bound | `e^{−t}`; `cos`; `1`; `0`; compact support; `g=t`; `g=2` without `C` | `−1=ω(Φ−1)`, `ω(Φ)=0`; `0=0`; `0=0`; `⊥=⊥`; `⊥=⊥`; `0` not attained; `⊤` vs `0` | agrees | none |
| 1.5 holomorphy, derivatives | `sin t/t` at `½`; `f=1`; sign `tⁿ`; `σ_c=⊤` | `arctan 2`, derivative `−0.8 = −𝓛sin(½)`; `(−1)ⁿn!/s^{n+1}`; `1/s² = −(1/s)′`; empty domain | agrees | none |
| 2.1 sector decay | `δ>1`; vertex left of `σ_c`; `eᵗ sin eᵗ` on `Re s=0.1` | filter `⊥`; sector eventually in `Re s>σ_c`; `√(2π)y^{0.4}/2` = 7.908, 13.768, 23.972, 41.738 | agrees | none |
| 2.2 `o(|y|)` | uniformity as `Re s→∞`; `F=1/s`; `F=s` | sector part bounded (contains `s₁`, limit 0); outside `|s−s₁| ≤ 2|Im s|`; decay theorem at `e^{−εt/2}φ` | agrees | none |
| 3.1 substitutions | advance `f=1,b=1`; dilation `e^{−t},a=2`; delay `b=2`; wrong sign; `f` not integrable on `[0,b]` | `e^s·e^{−s}/s=1/s`; `1/(s+2)`; `e^{−2s}/s`; `e^{−2s}/s≠1/s`; backward direction needs `hf` | agrees | none |
| 3.2 primitive | `cos` at 1; `sin t/t` at `½`; `1_{[0,1]}` at 0; kernel identity | `½=½/1`; `2 arctan 2`; `min(t,1)` diverges; `e^{−sT}Φ = g − s∫e^{−s(T−u)}g`, mass `|s|/Re s` | agrees | none |
| 3.3 differentiation | `n=0`; `n=1` cos; `n=2` sin at 2; `Si` at `x₀=0`; `s=x₀` | trivial; `−½=½−1`; `−1/5=4/5−0−1`; diverges; converges by 3.2 at `x₀>0` | agrees | none |
| 3.4 convolution | `e^{−t}∗sin t/t` at 0; `J₀∗J₀`; reduction to `s=0`; Mathlib `posConvolution` read | `π/2`; `1/(s²+1)`, diverges at 0; `e^{−st}(f₁∗f₂)=(e^{−s·}f₁)∗(e^{−s·}f₂)` | agrees | none |
| 4.1 integrated inversion | `sin t/t`, `x=1`, `t=2, −1`; `f=1`; `e^{−t}` at `x=−½`; `t=0` | 1.605515 (`T=100`), 1.605412 (`T=1000`), `Si(2)`=1.605413; `−9.7·10⁻⁸`; `t`; `−e^{−t}`; `0` | agrees | none |
| 4.1 uniqueness, `E`-valued | reduction by `ℓ`; null set | `ℓ(∫₀^t f)=ℓ(∫₀^t g)` for all `t`, `ℓ`; passes through primitives, no `ℓ`-dependent null set | true | N01 (last step) |
| 4.2 support theorem, `E`-valued | `1_{[0,1]}`, `h=1`, `h=½`; `h=0`; `G=1`; `e^{−t}`; contour estimate | 0.19865, 0.10000, 0.05000; 2.4201, 14.841, 1101.3; bounded entire transform is 0; arc `≤ πC/((t−h)ω)` | agrees | none |
| 4.3 residues, `E`-valued | `1/(s(s−½))`, `t=1`; `1/(s²+1)`; `e^{−s}/s`; `Z=∅`; `w∈Z` right of `x₀`; `M<0` | `−2+3.297443=1.297443=f(1)`; `sin t`; bound fails, `e^x/x`; `F≡0`, `f(t)=0`; circle integral 0 | agrees | none |
| 4.4 Post–Widder | `sin`, `t=1`; `f=1`; exponent `k`; jump of `1_{[0,1]}` | 0.842174, 0.842549, 0.841589, 0.841483 → 0.841471; `1`; `t/k→0`; Gamma mass → ½ | agrees | none |
| 5.1 Parseval | `e^{−t}`, `x=0`; kept `(2π)⁻¹`; Cauchy–Schwarz | `½=½`; `1/(4π)`=0.0796; `∫e^{−xt}|f| ≤ (2(x−x₂))^{−½}‖e^{−x₂t}f‖₂` | agrees | none |
| 6.1 sine, cosine | `a=0.7+0.3i`, `s=1.5+0.8i`; `a=s=1`; `a=2i,s=1`; `sinh` | 0.187867 − 0.114321i; 0.439525 − 0.218637i; `½,½`; `(e^{10}−1)/2 − …` ≈ 1.10·10⁴; `a/(s²−a²)` | agrees | none |
| 6.2 logarithms | `ν=0.5+0.2i`, `s=1.5+0.8i`; `ν=0`, `s=1,2`; sign of `log s`; pinned real-rate form | −0.236780 + 0.064195i; `−γ`, −0.635181; 0.386106 + 0.009804i; `(Γ′−Γ log x)x^{−z}` at `z=ν+1` | agrees | none |
| 6.3 Laguerre | `n=1` by hand; `n=5` at `s=2`; `α=1,n=2`; pinned definition read | `1/s−1/s²=(s−1)/s²`; `1/64`; `3/2−3/4+1/8=7/8` | agrees | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ArithmeticDirichletSeriesPartII §0.1 | yes, on main | yes | predicate with default measure `volume.restrict (Ioi 0)`, convergence, value, uniqueness |
| 3.3 | ArithmeticDirichletSeriesPartII §0.1a | yes, on main | yes | comparison only |
| 4.1 | AnalyticNumberTheoryPartIII §7.3 | yes, on main | yes | two-sided Laplace form, `g : ℝ → ℂ`, `e^{−cu}g` integrable, bounded variation near `u₀`; met by the zero-extended primitive |
| 4.3 | AnalyticNumberTheoryPartIII §7.3 | yes, on main | yes | applied to `ℓ ∘ 1_{(0,∞)} f`; the interval lies in `(0, ∞)` because `δ < t` |
| 5.1 | ProbabilisticAndMetricNumberTheoryPartII §2.5 | yes, on main | yes | two-sided predicate, splitting, zero extension |
| 6.1 | ArithmeticDirichletSeriesPartII §0.1 | yes, on main | yes | additivity and scalar multiplication |
| 6.2 | AsymptoticExpansions §4.1 | yes, on main | yes | `Γ(s) z^{−s}` for `Re s, Re z > 0`, principal power |

- Downstream use: `E`-valued uniqueness for AbelianAndTauberianTheoremsForLaplaceIntegrals §5.1 (from its README), 3 clauses: improper transform → 1.1; vanishing transform on a half-plane → 4.2 at `h = 0` (`G = 0`); values in `E` → 4.2 as now stated.
- Downstream use: the conditional half-plane theory for StieltjesTransform (from its README), 5 clauses: improper transform → 1.1; representation → 1.2; growth of the primitive → 1.4; holomorphy → 1.5; uniqueness → corollary of 4.1.
- Source locators checked against the text: 0 of 62 page locators (all four books are paywalled; the sources service returns each DOI as uncertified).
- Library declarations opened at the pin, 9 read: `TauCeti.HasLaplace` and `ContinuousLinearMap.hasLaplace` (`TauCeti/Analysis/LaplaceTransform/Basic.lean`), `TauCeti.tendsto_integral_Ici_smul_cexp_neg_mul_cocompact` (`Decay.lean`), `TauCeti.hasLaplace_cexp_mul`, `TauCeti.hasLaplace_pow` (`Elementary.lean`), `TauCeti.HasLaplace.fourierIntegral_probChar_eq` (`Fourier.lean`), `TauCeti.norm_smul_iteratedDeriv_sub_le_of_hasLaplace` (`PostWidder.lean`), `Complex.integral_cpow_mul_log_mul_exp_neg_mul_Ioi`, `Polynomial.laguerre`; all 31 `#check` lines resolve.
- Duplication by object: the pinned Tau Ceti has no improper Laplace transform, no abscissa of a Laplace integral, no complex-rate sine or cosine pair, no Laguerre pair and no one-sided convolution rule; no roadmap on main or open states them (searched for the improper transform, the abscissae and Post–Widder).
- Cross-roadmap citations resolved: 7 in `*Needs:*` lines (table above) and 6 in the summary and scope section (PositivityOfDirichletSeriesWithKernels Layer 6 §§6.1–6.4, SpecialFunctionsGamma §3.4, TauberianBoundaryConvergence N1, AsymptoticExpansions §§3.3, 4.2, 4.4), all present on main; §4.4a of AsymptoticExpansions is in its open revision only, is not consumed, and the description names that revision.
- Dependency check: `depcheck: 28 roadmaps, 119 edges, 0 problem(s)`; no change outside the folder.
- Elaboration: `Suggested.lean` elaborates, 27 `sorry` warnings and no error; the elaborated types of the 35 declarations agree with the README (the definitions and the proved lemma do not need `[CompleteSpace E]`, every theorem carries it); the one-tactic probe (`rfl`, `simp`, `infer_instance`) closes none of the 27.
- Pull request text: the counts (24 headlines, 27 statements, 27 `sorry`, seven definitions, one proved statement), the pins (Lean 4.37.0-rc1, Mathlib 9a422c5, Tau Ceti f98bd9c), the suppliers and the two consumers with their sections agree with the head.

Overlap check: read AbelianAndTauberianTheoremsForLaplaceIntegrals, StieltjesTransform, AsymptoticExpansions (main and its open revision), SpecialFunctionsGamma, PositivityOfDirichletSeriesWithKernels; the improper transform and its abscissae are owned here and cited by the first two (which copy the three definitions under their own namespaces); absolutely convergent uniqueness, convolution and integration are owned by AsymptoticExpansions §4.4a in its open revision and the conditional forms here; nothing else shared.

Source independence: 0 passages compared with 0 sources (Doetsch, Arendt–Batty–Hieber–Neubrander, Schiff and Oberhettinger–Badii are all unreadable); largest share Doetsch, 41 of 62 page locators; contents not compared, since no contents page of Doetsch could be read. By the theorem numbers the README cites, 3.1–3.4 run parallel to Doetsch §§7–10, where `*Needs:*` forces 3.2 before 3.3 and 3.1 before 3.4; Layers 1, 2, 4 and 6 do not follow its order (Layer 2 uses §23 before Layer 3 uses §§7–10, and Layer 4 uses §27 before §§24 and 26).

Research link: the conditional half-plane theory, the growth characterization of the abscissa and the Post–Widder formula are Chapter 1 of Arendt, Batty, Hieber and Neubrander (2011), where they serve vector-valued Cauchy problems; the remaining statements are from Doetsch (1974). This rests on the README's references; neither text was read.

## Not verifiable

- Doetsch (Springer, 1974): every locator of the sample (Theorems 3.1–3.5, 6.1, 6.2, 7.1–7.7, 8.1, 9.1–9.3, 10.4, 23.2, 23.6–23.8, 24.4, 27.1, 27.3, 31.7, 31.8, §3 and §26, table nos. 19, 25, 37); the DOI resolves only to a paywalled page and no copy is cached.
- Arendt–Batty–Hieber–Neubrander (Birkhäuser, 2011): Proposition 1.4.1, Example 1.4.2, Theorems 1.4.3, 1.5.1, 1.7.7, (1.10), and the new locators Theorem 2.3.4, p. 75, and §2.4, p. 79, in "Beyond this roadmap"; paywalled.
- Schiff (Springer, 1999): Theorem 4.3 and (2.6); paywalled.
- Oberhettinger–Badii (Springer, 1973): 3.3, 6.37, 7.1–7.2, 11.40; paywalled.
- Whether Doetsch's example in §3 is the function `doetschExample` as defined here; its two abscissae were verified independently of the source.

## Source issues

- none

## For the human reviewers

- **Not tested.** Doetsch carries 41 of the README's 62 page locators; neither its text nor its table of contents could be read, so wording and arrangement were not compared with it or with the other three books.
- **Licence.** The README ("Prior formalization") says the definitions agree with the author's own project lean-SFIT (Apache-2.0, commit 33d8c89, directory `SFIT/Laplace/`); the repository and its licence exist as described, and the Lean file was not compared with it line by line.
- **Scope.** The four sources are a 1974 textbook, a 2011 research monograph, a 1999 undergraduate text and a 1973 table of transforms; the README cites no research article.
