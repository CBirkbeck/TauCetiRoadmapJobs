# Review of RandomMatrices (pull request #9510 at cc39791)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 42 changed lines since `2aad708`. The change adds §2.7, a Lindeberg-type bound comparing the sum of a row of martingale differences with a Gaussian: its inequality, route and four Checks hold when recomputed (including a case where the bound is attained and a two-step example with non-constant conditional variances), its one supplier citation, MartingaleCentralLimitTheorem §1.1, states what it uses, it can be written in Lean against the pinned Mathlib, and no roadmap, Mathlib or Tau Ceti states it already. Accepted with no finding and four small corrections: two on this change's bookkeeping and text, and two on untouched text, for a separate pull request. One fact is left for the human reviewers: §2.7's only citer uses it on no route.

## Previous findings

The previous review of this folder was of another pull request (#5420). It raised no finding, and its one small correction was about that pull request's description, so nothing carries over to this one.

## C01 — Neither the Dependencies of Layer 2 nor the supplier contracts name MartingaleCentralLimitTheorem, which §2.7 now needs

A reader of the Dependencies of Layer 2 ("Layers 0–1; SSP-D06, SSP-D13; Mathlib `HasSubgaussianMGF`.", line 453) or of the list under "From TauCetiRoadmap roadmaps" (lines 1613–1627) does not learn that RandomMatrices now rests on MartingaleCentralLimitTheorem §1.1. Yet the *Needs:* line of §2.7 (line 430) cites it. The dependency tools read the *Needs:* line, so only the record a reader consults is incomplete. A supplier addition may add both entries: a sentence at the end of the Dependencies line, "§2.7 also needs MartingaleCentralLimitTheorem §1.1.", and a bullet under "From TauCetiRoadmap roadmaps", "MartingaleCentralLimitTheorem: §1.1 (martingale difference arrays), for §2.7." If wanted, `ProbabilityTheory.gaussianReal_conv_gaussianReal` could also join the "Laws" bullet of "From Mathlib" (line 1487).

## C02 — The description does not say what RandomMatrices gains, or that it gains a supplier

The description says only "Supplier additions: `TauCetiRoadmap/RandomMatrices` (new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes)". A reader learns neither that the one new section is §2.7, at the end of Layer 2, nor that it makes MartingaleCentralLimitTheorem a supplier of RandomMatrices, nor that ExtractionOfGaussianFlagsPartV only compares it. Text that would be right: "Supplier additions: `TauCetiRoadmap/RandomMatrices` gains §2.7 (the replacement inequality for a row of martingale differences against Gaussians) at the end of its Layer 2; it cites MartingaleCentralLimitTheorem §1.1, a new supplier of RandomMatrices, and this roadmap compares it at 4.24 and uses it on no route; nothing else in that folder changes." If C01 is applied, the last clause should name its list entries too.

## C03 — Untouched text: §2.5 does not name the Tau Ceti declaration that proves its replacement inequality

§2.5 (line 375) asks for a finite-dimensional Lindeberg replacement inequality: when independent coordinates whose moments agree through degree `r` are swapped, the expectation of a `C^(r+1)` test changes by at most a sum of derivative bounds times `(r+1)`st absolute moments. The pinned Tau Ceti proves exactly this for product measures on `ℝ^ι` as `TauCeti.Probability.abs_integral_pi_sub_integral_pi_le` (`TauCeti/Probability/Moments/Lindeberg.lean`). Its bound is `∑ᵢ Mᵢ/(r+1)! · (E|Xᵢ|^(r+1) + E|Yᵢ|^(r+1))`, with `Mᵢ` bounding the `(r+1)`st derivative of each coordinate slice, and `…_of_bounded` is the variant for bounded continuous tests. An *In Tau Ceti:* line after §2.5's statement naming both would record this. The rest of §2.5 (Gaussian integration by parts, Wick, the localised and resolvent forms) stays a target. This belongs in a separate pull request; it is raised here because §2.7 sends the reader to §2.5.

## C04 — Untouched text: the SpecialFunctionsAiry contract names two Tau Ceti declarations that do not exist at the pin under those names

Lines 1619–1624 name `TauCeti.Real.airyAi` and `TauCeti.airyKernel`. At the pinned Tau Ceti the real Airy function is `Real.airyAi`, in the root namespace (`TauCeti/Analysis/SpecialFunctions/Airy/Real.lean`), and the library declares no Airy kernel. SpecialFunctionsAiry's `Suggested.lean` declares the kernel as `TauCetiRoadmap.SpecialFunctionsAiry.airyKernel`, and this roadmap's `Suggested.lean` keeps a local copy, `airyKernel`. Writing `Real.airyAi`, and naming the kernel as SpecialFunctionsAiry 8.5's `airyKernel`, would let a reader find both. This belongs in a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §2.7 main bound, `n = 0` | empty row | `S = 0`, `s = 0`; left `|φ(0) − φ(0)| = 0`; right `0` | holds | none |
| §2.7 main bound, constant `α/2` | `n = 1`, Rademacher `ξ₁`, `σ₁ = 0`, `φ = x²` | `v₁ = 1`; left `1`; right `1·1 + 0 + 0 = 1`; with `α/4` the right side would be `1/2` | equality; `α/2` sharp | none |
| §2.7 main bound, non-constant `vⱼ` | `ξ₁ = ε₁`, `ξ₂ = ε₂(1 + ε₁/2)`, `σ = (1,1)`, `φ = cos` | left `|0.2562 − e⁻¹| = 0.1117`; right `0.5 + 0.1667 + 0.2917 + 0.5319 = 1.490` | holds | none |
| same array, `φ = x²/2` (`α = 1`, `κ = 0`) | `E S² = 2.25`, `s² = 2` | left `0.125`; right `(1/2)(0 + 1.0) = 0.5`, remainders `0` | holds | none |
| Taylor remainder `min(αy², κ|y|³/6)` | `C²` `h`, `|h''| ≤ α`, `h''` κ-Lipschitz | Lagrange: `½|h''(c) − h''(x)|y² ≤ αy²`; integral form: `∫₀¹ (1−t)κt|y|³ dt = κ|y|³/6` | correct | none |
| Route: `hₙ`, `h₀(0)`, recursion | `τₙ = 0`, `τ₀² = s²`, `τⱼ₋₁² = σⱼ² + τⱼ²` | `hₙ = φ`; `h₀(0) = Eφ(sZ)`; `N(0,σⱼ²) ∗ N(0,τⱼ²) = N(0,τⱼ₋₁²)` (`gaussianReal_conv_gaussianReal`) | correct | none |
| Route: first- and second-order terms | `hⱼ'(Sⱼ₋₁) ∈ L²`, `hⱼ''(Sⱼ₋₁)` bounded, `Fⱼ₋₁`-measurable | `E[hⱼ'ξⱼ] = 0`; `E[hⱼ''ξⱼ²] = E[hⱼ''vⱼ]`; `E[hⱼ''σⱼ²Zⱼ²] = σⱼ²E hⱼ''`; gap `≤ (α/2)E|vⱼ − σⱼ²|` | correct | none |
| Corollaries (constant `vⱼ`; third moments) | `vⱼ = σⱼ²` a.s. | first sum `0`; `min(a,b) ≤ b` gives `(κ/6)∑(E|ξⱼ|³ + σⱼ³E|Z|³)`; `E|Z|³ = 2√(2/π) ≈ 1.596` | correct | none |
| Check 1 | `n = 1`, `ξ₁ = σ₁Z'`, `F₀` independent of `Z'` | `S ~ N(0,σ₁²)`, the law of `sZ`; left `0` | true | none |
| Check 2 | `φ = x²`, `α = 2`, `κ = 0` | remainders `min(2y², 0) = 0`; `E S² = ∑σⱼ² = s²` | true | none |
| Check 3 | as stated | `v₁ = 1`; left `1`; right `1` | true | none |
| Check 4 | as stated | left `|0.54030 − 0.60653| = 0.06623`; right `1/6 + 0.26596 = 0.43263` | true | none |
| §2.7 statable at the pins | Lean statement of 15 lines against the pinned Mathlib | elaborates with `IsProbabilityMeasure`, `Filtration ℕ`, `MemLp _ 2`, `condExp`, `gaussianReal`; no hypothesis beyond the README's | statable | none |
| C03: §2.5 against Tau Ceti | `r`, laws `μᵢ`, `νᵢ`, bounds `Mᵢ` | moments equal through degree `r`; bound `∑ Mᵢ/(r+1)!·(E|Xᵢ|^(r+1) + E|Yᵢ|^(r+1))` | realises §2.5's replacement | name it |
| C04: Airy names at the pin | grep of the pinned Tau Ceti | `Real.airyAi` (root) in `Airy/Real.lean`; no `airyKernel`; SpecialFunctionsAiry declares `TauCetiRoadmap.SpecialFunctionsAiry.airyKernel` | names absent | rename |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.7 | MartingaleCentralLimitTheorem §1.1 | yes, on main, heading "1.1 Martingale difference arrays" | yes: entries measurable for the next σ-algebra, integrable, conditional mean `0` given the previous one | indices shifted by one; §2.7 adds square integrability itself; Tau Ceti has `TauCeti.MeasureTheory.IsMartingaleDiffArray` |

Downstream use: §2.7, 7 clauses: filtration `F₀ ⊆ ⋯ ⊆ Fₙ` → Mathlib `MeasureTheory.Filtration`; martingale difference row → MartingaleCentralLimitTheorem §1.1; conditional variance `vⱼ` → Mathlib `MeasureTheory.condExp`; standard Gaussian and `N(0,s²)` → Mathlib `ProbabilityTheory.gaussianReal`; the new Gaussians `Z₁, …, Zₙ` → §0.1 (Tau Ceti `ProbabilityTheory.HasLaw.prod_extension`, Mathlib `exists_iid`); Gaussian convolution → Mathlib `gaussianReal_conv_gaussianReal`; Taylor remainder → Mathlib `taylor_mean_remainder_lagrange` and the mean value inequality (the `κ` bound needs only `h''` Lipschitz).

Overlap check: read FreeProbability, DysonBrownianMotion and MathematicalStatisticsHighDimensional, and searched RandomPerceptrons and ZerosWithVaryingRecurrenceCoefficients; none of them shares anything with §2.7. MartingaleCentralLimitTheorem (on main) owns martingale difference arrays and puts rates outside its scope; SteinsMethodForNormalApproximation places Lindeberg replacement in RandomMatrices §2.5; Tau Ceti has only the replacement for independent coordinates; RandomPerceptrons uses Chatterjee's principle on a route and states no martingale bound. RandomMatrices owns §2.7.

- Source locators checked: §2.7 carries none, and the change touches none. I read Chatterjee (2006), Theorem 1.1 (§1 of the arXiv v3 reprint, whose pagination differs from the journal's) and its §2 as the nearest published form.
- Seeded sample: no sampled target lies in the changed passage. §0.1, which §2.7 cites, was read for what §2.7 uses: extension by countably many new coordinates, independent of the old σ-algebra.
- Library declarations opened at the pins: Mathlib `gaussianReal_conv_gaussianReal` (`Probability/Distributions/Gaussian/Real.lean`) and `taylor_mean_remainder_lagrange`; Tau Ceti `HasLaw.prod_extension`, `abs_integral_pi_sub_integral_pi_le`, `IsMartingaleDiffArray`, `abs_sub_taylorWithinEval_le` and `Real.airyAi`.
- README at the merge base against the head: 11 layers, none removed, retitled or added; one heading added (§2.7) and none removed; no Lean declaration changed; nothing changed outside this folder and ExtractionOfGaussianFlagsPartV.
- Overlap facts: no cited id is dropped by an open pull request, none is defined only by an open revision, and no other open pull request adds §2.7 here. #5447 and #6810 change this roadmap and merge cleanly with this one. The citation resolver's one lead, `TauCeti.airyKernel`, is C04.
- Automatic checks: all pass at this head. Dependency check `depcheck: 174 roadmaps, 1011 edges, 0 problem(s)`; section check `sections: 0 finding(s) against 2aad708ff872`. The fingerprint report finds no changed unit in this folder.
- Elaboration of `TauCetiRoadmap/RandomMatrices/Suggested.lean` (unchanged): exit 0, 19 `declaration uses sorry` warnings and nothing else. Headline theorems are unchanged, and §2.7 is no headline, so it needs no signature.
- Filed text: none found.

Source independence: changed passages only. §2.7's statement and route were compared with Chatterjee 2006, Theorem 1.1 and §2 (2 passages, 1 source): no shared wording, and the route (heat-smoothed tests `hⱼ`) differs from Chatterjee's hybrid vectors. The largest share of the README's locators is AGZ's, about 47, as in earlier reviews. The arrangement was not compared, since the change adds, removes or reorders no layer.

Research link: Layers 4–10 state the semicircle, Marchenko–Pastur, Tracy–Widom, large-deviation and circular laws of Anderson–Guionnet–Zeitouni (2010), Bai (1999), Rudelson–Vershynin (2008) and Tao–Vu (2008, 2010). §2.7 is a dependent Lindeberg principle of the kind Chatterjee (2006, §1) motivates by Stieltjes transforms of random matrices. This rests on the README's sources and Chatterjee's text.

Scope: mainstream mathematics — the headline targets are in Anderson–Guionnet–Zeitouni (Cambridge University Press, 2010), Tao (AMS GSM 132, 2012) and Tao–Vu (Ann. Probab. 38, 2010), as the README cites them; the added §2.7 is close to Chatterjee (Ann. Probab. 34, 2006, Theorem 1.1), venue read on its arXiv reprint.

## Not verifiable

- Chatterjee's printed article and its page numbers: I read the arXiv v3 reprint, whose header gives Ann. Probab. 34 (2006), 2061–2076 and says its pagination differs; the publisher's copy was not opened.

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- RandomMatrices §2.7 is used by no section of RandomMatrices. Its one citer, ExtractionOfGaussianFlagsPartV, compares it at its 4.24 and uses it on no route (see that README's Scope and ownership).
