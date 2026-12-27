# Review of DeHaanTheory (pull request #9548 at ffebf25)
**Verdict:** accepted

**Summary.** Accepted with no blocking findings, one small correction and two format notes. The adversarial examples, supplier interfaces and elaborated signatures revealed no mathematical contradiction. Exact source verification remains incomplete: human reviewers should check the BGT text and the two external formalization comparisons before final approval.

## C01 — The admitted exponential example duplicates a README Check

The theorem `exp_sub_one` in `TauCetiRoadmap/DeHaanTheory/Suggested.lean`, line 180, is the example already identified as a Check in `TauCetiRoadmap/DeHaanTheory/README.md`, lines 257–259. Its quotient is `(exp(x+u)−1)/(exp x−1) → exp u`; it supplies no additional headline beyond the general Γ theory. Keep it as the README Check, or as a proved sanity-check example, rather than an admitted acceptance target.

## N01 — The two displayed calculations use TeX syntax

In `TauCetiRoadmap/DeHaanTheory/README.md`, lines 12–16 and 117–123, use Unicode or code spans for the increment limit and the Fubini calculation, including the inline inequalities.

## N02 — The acceptance test imports another roadmap module

`TauCetiRoadmap/DeHaanTheory/Suggested.lean`, line 5, imports `TauCetiRoadmap.InfinitelyDivisibleLawsAndTriangularArrays.Suggested`. Use simple definitions of slow variation and cumulative mass on the native carriers, tied explicitly to that supplier's contracts, so the acceptance test imports only library modules.

## Verified sound

The table records computed instances, including negative controls; it does not certify the unavailable source text. Functions specified on a tail are extended measurably elsewhere. Within the Π rows, unspecified auxiliaries are `L=1`.

| Statement | Instances tried | Left-hand value | Right-hand value | Result; change |
|---|---|---|---|---|
| §1.1 `IsPiVariation` | `f=log`, `u=e`; wrong model `f=t` | `1`; `(e−1)t → ∞` | `1` | Correct model passes; wrong model excluded |
| §1.1 zero coefficient Check | `f=7`; any allowed `L` | Normalized increment `0/L(t)=0` | `0 log u=0` | Pass; none |
| §1.1 logarithm-squared Check | `f=log²`, `L=log`, `t=e¹⁰`, `u=e,e⁻¹` | `2.1`, `−1.9` | Limits `2`, `−2` | Pass; none |
| §1.1 `compare` | `f=log²`, `L=log`, `g=2log`, `c=2,b=1` | `g/L=2` | `c/b=2` | Pass; none |
| §1.1 `compare`, zero limit | `f=log`, `L=log`, `g=1`, `c=0,b=1` | `1/log t → 0` | `c/b=0` | Pass; none |
| §1.1 `perturb` | `f=log`, `g=log+1/t`, `u=2` | `log 2−1/(2t) → log 2` | `c log 2=log 2` | Pass; none |
| §1.1 `add_const` | `f=log`, added constant `7` | `log(tu)+7−log t−7=log u` | `log u` | Pass; none |
| §1.1 `congr_aux` | `g(t)=1+1/t` | `log u/(1+1/t) → log u` | `log u` | Pass; none |
| §1.1 addition and scalar multiplication | `log+2log`; scalar `−2` on `log` | Increments `3log u`, `−2log u` | Coefficients `3`, `−2` | Pass; none |
| §1.1 bounded initial changes | `f=log` for `t≥1`, changed below `1` | Increment `log u` once `t,tu≥1` | `log u` | Pass; none |
| §1.2 `uniform` | `f=log²`, `L=log`, `u∈[e⁻¹,e]` | Supremum error `1/log t → 0` | `0` | Pass; none |
| §1.2 moving multipliers | `f=log`, `u(t)=2+1/t`; empty interval `a>b` | `log(2+1/t) → log 2`; no points | `log 2`; vacuous uniformity | Pass; none |
| §1.2 Egorov overlap route | Each bad set has length `<1/8`; dilation `v→1` | Total forbidden length `<(1+v)/8 → 1/4` | Overlap interval length `→1` | Nonempty intersection eventually |
| §1.3 `bound` | `f=log`, `δ=C=1`, ratios `2,1/2,1` | Absolute increments `log 2,log 2,0` | Bounds `2,2,1` | Pass; none |
| §1.3 `growth` | `f=log`, `δ=1`; constant `f=7`, `L=1/log²t` | `log t/t →0`; `7log²t/t →0` | Finite eventual bounds | Pass; none |
| §1.3 local boundedness and cutoff Check | Fixed `t≥X`; modified `f(y)=exp(1/y)` near zero | Compact tail increments bounded; at `y=1/n`, growth `eⁿ` | Unrestricted bound grows only as `n^δ` | Tail cutoff is necessary |
| §2.1 `residual` | `f=log`, `X=1`; totalized argument `x=0` | `r₁(t)=1−1/t`; `r₁(0)=0` | Definition gives the same values | Pass; none |
| §2.1 `residual_limit` | `f=log`, arbitrary positive fixed `X` | `r_X(t)=1+X(log X−1)/t →1` | `c=1` | Pass; none |
| §2.1 `residual_zero` | `f=log`; `f=log²,L=log` | `r₀=1`; `r₀/L=2−2/log t` | Limits `1`, `2` | Pass; none |
| §2.2 `pi_iff_representation` | `f=log`, `X=1`, `r=1−1/t` | `r(x)+∫₁ˣr/t=log x` | `f(x)=log x`; `r/L→1` | Both directions compatible |
| §2.2 Fubini identity | Same `f,X,r` | `∫₁ˣr/t=log x−1+1/x` | `(∫₁ˣlog t)/x=log x−1+1/x` | Pass; none |
| §2.2 `exists_pi` | `L=1`, coefficients `0,1,−1`, `r=c` | `f=c(1+log x)` on `x≥1` | Increment `c log u` | Pass for every tested sign |
| §2.3 `primitive_pi_iff` | `a=1`, `g=1/t,−1/t,0` | Primitive increments `log u,−log u,0` | `tg(t)=1,−1,0` | Both monotonicity directions pass |
| §2.3 oscillatory density Check | `g=(1+sin t)/t`, `a=1` | Extra primitive increment is `O(1/t)` on a fixed ratio interval | `tg(t)` oscillates between `0` and `2` | Monotonicity cannot be omitted |
| §3.1 `moment` | `μ=δ₀,δ₂`; `t≥2`; `t<0` | `Q=0,2`; negative cutoff gives `0` | Direct integrals `0,2,0` | Pass; none |
| §3.1 Tonelli identity | `μ=δ₂`, `t≥2` | `Q(t)=2` | `tU(t)−∫₀ᵗU=t−(t−2)=2` | Pass; none |
| §3.1 `mass_pi_iff` | `μ=Σₙ≥₁δₙ/n`; also `δ₀` and zero measure | Harmonic increment `→log u`; other increments `0` | `Q/t=⌊t⌋/t→1`; others `0` | Both directions compatible |
| §3.1 reconstruction constant | `μ=δ₀`, cutoff `X>0` | `Q/t=0`; `r_X=X/t` | Difference `−X/t`; missing mean `X/X=1` | Constant and sign agree |
| §3.2 `profile` | `μ=δ₂`, `t>0`; `t=0` | `H(t)=exp(−2/t)`; `H(0)=1` | Integral at parameter `1/t`; at zero, total mass `1` | Totalized endpoint harmless |
| §3.2 `laplace_pi_iff` | Harmonic atoms; zero measure; `δ₀` | `H(t)=−log(1−exp(−1/t))`; other profiles `0,1` | Π coefficients `1,0,0` for both `U,H` | Both directions compatible |
| §3.2 `nonneg` | `U` for harmonic atoms and `δ₀`; negative control `−log` | Coefficients `1,0`; negative control `−1` | `c≥0`; `−log` is decreasing | Hypothesis excludes negative control |
| §3.2 derivative route | Harmonic atoms | `D(s)=Σₙ≥₁e^(−sn)=1/(eˢ−1)` | `−Ĥ′(s)`; `D(1/t)/t→1` | Signs and index-one normalization agree |
| §3.2 average bounds | `c=1`, multiplier `u=2` | `log 2/(2−1)=0.693147` | `1` lies below `log 2/(1−1/2)=1.386294` | Both bounds tend to `1` as `u↓1` |
| §3.3 `mass_sub_profile` | Harmonic atoms, `t=100,10000` | `U−H=0.577211498315,0.577215664485` | `γ=0.577215664902…` | Positive correction confirmed |
| §3.3 `mass_sub_of_profile` | Same harmonic profile; `μ=δ₀` | Same two differences; atom gives `1−1=0` | `γ`; `0γ=0` | Pass; none |
| §3.3 small-cutoff domination | Harmonic atoms, fixed `X` | `XU(t)/t ∼ Xlog t/t →0` | Negligible contribution `0` | Pass; none |
| §4.1 `Profile` | `F=exp x−1`; negative control constant `1` | `F(0)=0`, unbounded; constant limit `1` | Nonnegative origin and limit `∞` | Constant excluded |
| §4.1 `SelfNeglecting` | `g=1`; wrong models `g=x,−1` | `1/x→0`, shift ratio `1`; wrong sublinear ratio `1`, wrong sign `−1` | Sublinear limit `0`, positive auxiliary | Wrong models excluded |
| §4.1 `IsGammaVariation` | `F=exp x−1,g=1`; wrong scale `g=2` | Shift ratios `→eᵘ`; wrong scale `→e²ᵘ` | `eᵘ` | Scale normalization distinguished |
| §4.1 `shift` | `F=exp x−1,g=1`; `u=2` for dilation | `x+u→∞`; shift error `O(e⁻ˣ)`; dilation ratio `∼eˣ` | Self-neglect ratio `1`; rapid limit `∞` | Pass; none |
| §4.1 Γ `compare` | `g=1`, alternative `L=1+1/x` | `L/g→1` | `1` | Pass; none |
| §4.1 Γ `congr_aux` | Same `F,g,L` | Ratio `F(x+uL(x))/F(x)→eᵘ` | `eᵘ` | Pass; none |
| §4.1 `SelfNeglecting.congr` | `g=1`, `L=1+1/x` | `L(x+uL(x))/L(x)→1` uniformly for bounded `u` | `1`; `L(x)/x→0` | Pass; none |
| §4.1 `exp_sub_one` | `x=10,20`, shift `u=1/2` | Ratios `1.648750723937,1.648721272037` | `e^(1/2)=1.648721270700…` | True Check; C01 |
| §4.1 staircase negative Check | `F=exp(floor x),g=1`, shift `1/2` | Ratios `1` at integers, `e` at integers plus `3/4` | Required `√e` | Correctly rejected |
| §4.2 `quant` and its order rules | `F=exp x−1`; levels `t=−1,0,3` | `V(t)=0,0,log 4`; `F(V(3))=3` | Nonnegative inverse; crossing level `3` | Pass; none |
| §4.2 jumps and flat stretches | `F=floor(exp x)`, `t≥1` | `V(t)=log(⌊t⌋+1)`; at `t=2`, `F(V)=3` | `F(V)≥t`; equality is not required | Strict upper inverse handles ties |
| §4.2 `overshoot` | Same staircase `F` | `F(V(t))/t=(⌊t⌋+1)/t→1` | `1` | Pass; none |
| §4.2 `inverse` | `F=floor(exp x),g=1` | `V(tu)−V(t)=log((⌊tu⌋+1)/(⌊t⌋+1))→log u` | Auxiliary `1`, coefficient `1` | Pass; none |
| §4.2 `gamma_of_inverse` | Same `F`, inverse auxiliary `L=1` | `F(x+u)/F(x)→eᵘ` | Composite auxiliary `L(F(x))=1` | Converse compatible |
| §4.2 inverse error squeeze | Same staircase `F` | `0<V(F(x))−x≤log(1+e⁻ˣ)→0` | `o(g(x))=o(1)` | Flat-stretch error controlled |
| §4.3 `meanScale` | `F=exp x−1`, `x=10,20,0` | `0.999545980090,0.999999958777,0` | `(eˣ−1−x)/(eˣ−1)`; totalized `0/0=0` | Pass; none |
| §4.3 `meanScale_limit` | `F=exp x−1,g=1` | Mean scale `→1`; `G=eˣ−1−x`, `G(x+u)/G(x)→eᵘ` | `g=1`; same Γ law | Both conclusions pass |
| §4.3 layer-cake identity | `F=exp x−1`, `V(t)=log(1+t)` | `∫₀ˣF/F(x)=1−x/(eˣ−1)` | `x−∫₀^(eˣ−1)log(1+t)dt/(eˣ−1)` gives the same value | Pass; none |
| §4.3 measurable auxiliary | Same `F` | `V(eF(x))−x=log(e(eˣ−1)+1)−x→1` | `g=1` | Pass; none |
| §4.3 `gamma_iff_representation` | `F=exp x−1`, `g=b=1`, `X=1` | `r(x)=1+log(1−e⁻ˣ)→1`; exponentiation gives `eˣ−1` | `F(x)` exactly; reciprocal integrable | Both directions compatible |
| §4.3 representation derivative | `a=J/G`, `d=1−JF/G²` | `(log J−2log a)′=(1−2d)/a` | `1/b`, with `b=a/(1−2d)` | Algebra and sign agree |

- Source sample: all 12 named sections read; 0 BGT theorem locators certified against full text; 3 source retrievals attempted.
- Signatures: 36 declarations inspected with `#check @name`; all required hypotheses retained; 27 admitted theorem proofs, no admitted data and no `set_option`.
- Padding probes: `simp`, `rfl` and `infer_instance` tried on all 27 admitted theorems; none closed; the explicit README Check gives C01.
- Supplier audit: 11 section-level uses and 4 convention/contract pointers resolve to 3 units in 2 suppliers on main; no added supplier gap found.
- Library audit: 12 principal interfaces opened at Mathlib `9a422c5` and Tau Ceti `f98bd9c`, listed below; no matching Π/Γ headline found.
- Automatic checks: no targeted-build, dependency, section or supplier-gap failure reported; independent elaboration succeeds with only 27 `sorry` warnings; the three reported form failures are covered by N01–N02.
- Change audit: 3 new files, no outside-folder change, no fingerprint transition; `core = true` is appropriate; title and description agree with the head.
- Filed text: none found.

Principal pinned interfaces inspected:

| Interface | File and line at the pin | Relevant constraint or distinction |
|---|---|---|
| `ProbabilityTheory.hasDerivAt_integral_pow_mul_exp_real` | `Mathlib/Probability/Moments/MGFAnalytic.lean:42` | Interior exponential-integrability hypothesis; no finite-total-mass hypothesis |
| `Real.eulerMascheroniConstant_eq_neg_integral_log` | `Mathlib/NumberTheory/Harmonic/GammaDeriv.lean:99` | Negative of the logarithmic exponential integral |
| `AbsolutelyContinuousOnInterval.integral_deriv_eq_sub` | `Mathlib/MeasureTheory/Integral/IntervalIntegral/AbsolutelyContinuousFun.lean:228` | Absolute continuity on the interval |
| `MeasureTheory.tendstoUniformlyOn_of_ae_tendsto` | `Mathlib/MeasureTheory/Function/Egorov.lean:240` | Strong measurability and finite measure of the set |
| `MeasureTheory.StronglyMeasurable.integral_prod_right` | `Mathlib/MeasureTheory/Integral/Prod.lean:65` | S-finite integration measure; also covers totalized integrals |
| `MeasureTheory.Integrable.integral_eq_integral_meas_lt` | `Mathlib/MeasureTheory/Integral/Layercake.lean:534` | Integrability and almost-everywhere nonnegativity |
| `MeasureTheory.IsLocallyFiniteMeasure` | `Mathlib/MeasureTheory/Measure/Typeclasses/Finite.lean:298` | Finite measure in a neighborhood of each point |
| `residual` | `Mathlib/Topology/GDelta/Basic.lean:173` | A filter of residual sets, unrelated to the running-mean residual |
| `TauCeti.laplaceTransform` | `TauCeti/Analysis/CompletelyMonotone/Laplace/Representation.lean:72` | Real Bochner integral on `ℝ≥0`; divergent integrals are totalized |
| `TauCeti.bernsteinLevyDerivativeMeasure` | `TauCeti/Analysis/CompletelyMonotone/Bernstein/LevyKhintchine/Basic.lean:217` | Coordinate weighting, for arbitrary measures |
| `TauCeti.laplaceTransform_bernsteinLevyDerivativeMeasure` | `TauCeti/Analysis/CompletelyMonotone/Bernstein/LevyKhintchine/Basic.lean:252` | Unconditional integral identity; the roadmap separately proves integrability |
| `TauCeti.IsSlowlyVarying` | `TauCeti/Analysis/SpecificLimits/FrequencyEnvelope.lean:73` | A dyadic bound on integer-indexed sequences, not Karamata slow variation |

The nearby `Measure.upperQuantile` in `TauCeti/Probability/Quantile.lean:526` inverts a probability CDF at levels below one; it does not supply the unbounded-profile asymptotics here. The zeta-residue/logarithmic-mean theorem in `TauCeti/Analysis/SpecificLimits/LogarithmicTauberian.lean` concerns first-order normalized sums, not Π increments or the Euler correction.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | InfinitelyDivisibleLawsAndTriangularArrays §6.1 | yes, main | yes | `TauCetiRoadmap/InfinitelyDivisibleLawsAndTriangularArrays/README.md:630`; eventual positivity, index zero |
| 1.1 | InfinitelyDivisibleLawsAndTriangularArrays §6.1 | yes, main | yes | Same section; ratio predicate and uniformity |
| 1.2 | InfinitelyDivisibleLawsAndTriangularArrays §6.1 | yes, main | yes | Uniformity for measurable auxiliaries |
| 1.3 | StableLocalLimitTheorems §1.4 | yes, main | yes | `TauCetiRoadmap/StableLocalLimitTheorems/README.md:248`; arbitrary positive slack, both arguments large |
| 2.1 | StableLocalLimitTheorems §1.4 | yes, main | yes | Tail bounds for `L` and its reciprocal |
| 2.2 | InfinitelyDivisibleLawsAndTriangularArrays §6.1 | yes, main | yes | Uniformity on compact multiplier intervals |
| 2.2 | StableLocalLimitTheorems §1.4 | yes, main | yes | Local boundedness on a sufficiently late tail |
| 2.3 | InfinitelyDivisibleLawsAndTriangularArrays §6.1 | yes, main | yes | Uniform slow variation for integration |
| 3.1 | InfinitelyDivisibleLawsAndTriangularArrays §6.4 | yes, main | yes | `TauCetiRoadmap/InfinitelyDivisibleLawsAndTriangularArrays/README.md:671`; mass-function definition; local finiteness is explicit here |
| 3.2 | InfinitelyDivisibleLawsAndTriangularArrays §6.1 | yes, main | yes | Uniformity for measurable `L` |
| 3.2 | InfinitelyDivisibleLawsAndTriangularArrays §6.4 | yes, main | yes | Karamata with `ρ=1`, any real `c`, and kernels integrable at all positive parameters |
| 3.3 | InfinitelyDivisibleLawsAndTriangularArrays §6.4 | yes, main | yes | Integration by parts with the required positive parameter and integrable kernel |
| Supplier contracts | InfinitelyDivisibleLawsAndTriangularArrays §6.1 | yes, main | yes | Predicate also read in its `Suggested.lean:444–448` |
| Supplier contracts | InfinitelyDivisibleLawsAndTriangularArrays §6.4 | yes, main | yes | Mass and transform signatures read in its `Suggested.lean:494–532` |
| Supplier contracts | StableLocalLimitTheorems §1.4 | yes, main | yes | Two-argument Potter estimate at index zero |

Dependency-check output:

```text
depcheck: 180 roadmaps, 1073 edges, 0 problem(s)
```

Section-check output:

```text
sections: 0 finding(s) against 3fe6229f85dd (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Headline inventory: uniform Π increments and their integral representation (§§1.2–2.2); monotone density (§2.3); the positive-moment and Laplace equivalences with Euler correction (§§3.1–3.3); uniform Γ shifts, inverse equivalence, canonical auxiliary and representation (§§4.1–4.3). All are statable and present in `Suggested.lean`; none is represented by a free predicate or admitted data.

Downstream use: Laplace equivalence and signed correction, from the Summary and §§3.2–3.3, 6 clauses: positive half-line measure → Mathlib `Measure ℝ≥0`; finite transforms → explicit kernel integrability; auxiliary → supplier §6.1 plus `IsPiVariation.aux`; cumulative mass → supplier §6.4; reciprocal transform → `profile`; equivalence and correction → `laplace_pi_iff`, `mass_sub_profile`, `mass_sub_of_profile`. A combined Lean statement elaborated without additional hypotheses.

Downstream use: Γ/Π inversion, from §4.2, 6 clauses: monotone right-continuous unbounded profile → `Profile`; positive auxiliary and shift law → `IsGammaVariation`; strict upper inverse → `quant`; auxiliary measurability on the nonnegative half-line → explicit subtype hypothesis; forward increments → `IsGammaVariation.inverse`; reverse law → `Profile.gamma_of_inverse`. A composition of the two directions elaborated using exactly these hypotheses.

Downstream use: canonical auxiliary and Γ representation, from §4.3, 5 clauses: primitive ratio → `meanScale`; asymptotic equivalence and closure under integration → `meanScale_limit`; equivalent self-neglecting positive scale → `SelfNeglecting` and explicit binders of `gamma_iff_representation`; compact reciprocal integrability → its `IntegrableOn` binder; finite logarithmic remainder and exact tail equality → its `Tendsto` and universal-equality binders. The complete signature elaborates.

Overlap check: read SecondOrderRegularVariation (#9551), AdvancedTauberianTheory (#9553), RenewalTheoryInInfiniteMean (main and #6810), StrongRenewalTheoremBelowOneHalf (main and #6810), InfinitelyDivisibleLawsAndTriangularArrays (main and #6810), and StableLocalLimitTheorems (main). Shared first-order variation and cumulative-mass theory belong to InfinitelyDivisibleLawsAndTriangularArrays §§6.1, 6.4; Potter bounds belong to StableLocalLimitTheorems §1.4. Second-order normalized ratio errors, Mercerian/exponential transforms and renewal limits remain in their respective roadmaps. DeHaanTheory owns the additive Π and Γ targets; no second owner of these targets was found.

Scope evidence: the field is real asymptotic analysis. The headline source is Bingham, Goldie and Teugels; neither their names nor the two comparison-repository owners, google-deepmind and lambdaclass, match igor-kortchemski. The comparisons are not the source of a new central notion. The lowest rung uses real limits, logarithms, measurability and the supplier's explicit first-order predicate. CondensationInRandomTrees §7.1 supplies a concrete boundary-tail application: sums over `(aₙ,Kaₙ]` asymptotic to `L(aₙ) log K`.

## Not verifiable

- BGT: the source service could not retrieve the Cambridge chapter legally; exact hypotheses and numbering for the 12 sampled targets, including Theorems 3.6.6, 3.6.8, 3.7.1, 3.7.3, 3.9.1, 3.10.4, 3.10.8, Propositions 3.10.2–3, 3.10.6 and Corollaries 3.10.5, 3.10.7, remain unverified.
- BGT wording and arrangement: neither the full chapter nor its detailed contents was available; the seeded wording comparisons and five further prose comparisons could not be completed.
- PaperLib at a83cc06: the source service refused the cited GitHub host; the claim about `IsDeHaanAtZero.tendsto_laplace_sub_div` and possible code resemblance were not verified.
- ExtremeValueTheory at 9718823: the same retrieval restriction prevented verification of the tail-quantile comparison in `THEOREMS.md`.

Source independence: 0 source passages compared with 0 full source texts; BGT has 9 of 11 inline source-citation groups, excluding the bibliography. Its detailed contents could not be compared. The README's dependency lines order the uniformity, integration and transform arguments, but source independence is not certified.

Research link: the README connects logarithmic increments to Cauchy-boundary tail summation in CondensationInRandomTrees §7.1 and to renewal-function differences. Bingham–Goldie–Teugels (1987) treats de Haan theory and probability applications in Chapters 3 and 8; Cambridge's public contents confirms those topics, not the unavailable theorem text.

Scope: mainstream mathematics — real asymptotic analysis; Bingham–Goldie–Teugels, *Regular Variation*, Cambridge University Press, 1987, carries the cited headline theory. Publisher, year and chapter title were verified on [Cambridge's chapter page](https://www.cambridge.org/core/books/abs/regular-variation/de-haan-theory/5A9FB5AF3E08025D102703BA167F24A4); exact theorem text remains unverified.

## Source issues

- none

## For the human reviewers

- BGT, the principal source, was unavailable beyond publisher metadata. Check its theorem locators, wording and detailed contents against the roadmap before final approval; these checks remain incomplete.
- The external-formalization comparisons in `TauCetiRoadmap/DeHaanTheory/README.md`, lines 330–335, remain unverified because the source service refused both cited GitHub URLs.
