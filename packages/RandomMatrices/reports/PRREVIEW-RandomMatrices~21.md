# Review of RandomMatrices (pull request #9510 at cc39791)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 42 changed lines since `2aad708`. Accepted: no blocking defect was found in §2.7's martingale replacement bound, its derivation, its Checks or its supplier interface; the Lean elaboration and dependency checks pass. Four small corrections remain, two concerning untouched text for a separate pull request, and there are no format notes. No additional scope or licence decision is requested.

## C01 — The supplier lists omit the prerequisite added by §2.7

Readers of Layer 2's Dependencies and the supplier contracts miss the new prerequisite. In `TauCetiRoadmap/RandomMatrices/README.md`, line 453 still says “Layers 0–1; SSP-D06, SSP-D13; Mathlib `HasSubgaussianMGF`.” The supplier list at lines 1613–1627 also omits MartingaleCentralLimitTheorem, although §2.7 explicitly needs its §1.1 at line 431. Append “§2.7 also needs MartingaleCentralLimitTheorem §1.1.” to the Dependencies paragraph and add “MartingaleCentralLimitTheorem: §1.1 (martingale difference arrays), for §2.7.” to the supplier list. The section-level dependency is already recorded correctly, so this omission does not block.

## C02 — The description still omits the new supplier of RandomMatrices

The description now identifies “one new section, §2.7, at the end of its Layer 2” and its comparison at 4.24, addressing that part of the earlier correction. It still does not tell readers that the addition makes RandomMatrices depend on MartingaleCentralLimitTheorem. Add to its supplier-additions paragraph: “§2.7 introduces MartingaleCentralLimitTheorem §1.1 as a supplier of RandomMatrices.” If C01 is applied, also change “nothing else in that folder changes” to mention those two list entries.

## C03 — Untouched text: README §2.5 omits the declaration realising its independent replacement bound

A reader cannot see which part of §2.5 is already implemented. The “finite-dimensional Lindeberg replacement inequality” at `TauCetiRoadmap/RandomMatrices/README.md`, lines 375–379, is supplied for product laws by `TauCeti.Probability.abs_integral_pi_sub_integral_pi_le` and its `…_of_bounded` variant (`TauCeti/Probability/Moments/Lindeberg.lean`, lines 159 and 182). Their hypotheses include finite absolute moments, matching moments through degree `r`, integrability under the hybrid laws and coordinate derivative bounds; the coefficient is `Mᵢ/(r+1)!`. In a separate pull request, record these declarations on an *In Tau Ceti:* line. This correction concerns the independent bound, not §2.7's new dependent bound.

## C04 — Untouched text: README's Airy supplier contract gives two unavailable names

Searching the names in `TauCetiRoadmap/RandomMatrices/README.md`, lines 1619–1624, does not find the promised objects at the pins. “`TauCeti.Real.airyAi`” is actually `Real.airyAi`, declared with `_root_` in `TauCeti/Analysis/SpecialFunctions/Airy/Real.lean`, line 123. “`TauCeti.airyKernel`” has no library declaration; the supplier defines `TauCetiRoadmap.SpecialFunctionsAiry.airyKernel` in `TauCetiRoadmap/SpecialFunctionsAiry/Suggested.lean`, line 179. In a separate pull request, use `Real.airyAi` and identify the kernel as SpecialFunctionsAiry §8.5's roadmap-local definition.

## Verified sound

The preceding review contained no P1/P2 finding. Its C01 is not repaired (the Dependencies sentence quoted in C01 remains); C02 is partly repaired (the newly specific description quoted in C02); C03 and C04 are not repaired (the passages quoted above remain untouched). The head is unchanged, so the previous Scope line is retained. The seeded target within the change is §2.7; the other seeded sections are unchanged and unaffected. §§0.1 and 2.5 were read as prerequisites, without reopening the accepted roadmap.

| Statement | Instances tried | Values computed on the two sides | Result | Change |
| --- | --- | --- | --- | --- |
| §2.7 row, conditional variance and sum | Independent signs; ξ₁=ε₁, ξ₂=ε₂(1+ε₁/2) | Conditional means 0; v₁=1; v₂=1/4 or 9/4; S takes −3/2,−1/2,−1/2,5/2 | Definitions agree | none |
| Martingale hypothesis excludes a dependent wrong model | ξ₁=ξ₂=ε, natural filtration | E[ξ₂∣F₁]=ε≠0; E S²=4, versus sum of second moments 2 | Excluded | none |
| Main inequality, empty row | n=0 | S=0; s²=0; left 0; all three sums 0 | Holds | none |
| Main inequality, zero target variance | n=1, ξ₁=ε, σ₁=0, φ=x² | α=2, κ=0; left 1; variance term 1; remainders 0 | Equality; α/2 is sharp | none |
| Main inequality, random conditional variances | Two-step row above; σ₁=σ₂=1; φ=cos | E cos S=0.25618968; Gaussian expectation 0.36787944; left 0.11168976; right 1.49025637 | Holds | none |
| Main inequality, quadratic test | Same row; φ=x²/2, α=1, κ=0 | E S²=9/4; Gaussian second moment 2; left 1/8; right 1/2 | Holds | none |
| Constant-variance corollary | Independent signs, σⱼ=1 | vⱼ−σⱼ²=0; first sum exactly 0 | Correct | none |
| Third-moment corollary | n=1, ξ₁=ε, σ₁=1, φ=cos | E∣ξ₁∣³=1; E∣Z∣³=2√(2/π); right 0.43262819≥left 0.06622835 | Correct | none |
| Square-integrability suffices for the truncated bound | Symmetric density (5/4)∣x∣^(−7/2), ∣x∣≥1 | E X²=5; E∣X∣³=∞; E min(αX²,κ∣X∣³/6)≤5α | No third-moment assumption needed | none |
| Integrability of the test and first-order terms | φ with bounded second derivative; S,ξⱼ∈L² | ∣φ(x)∣≤∣φ(0)∣+∣φ′(0)∣∣x∣+αx²/2; ∣φ′(x)∣≤∣φ′(0)∣+α∣x∣ | L¹ test; products integrable by Cauchy–Schwarz | none |
| Gaussian tails τⱼ and smoothing endpoints | n=2, σ=(1,2) | τ₀²=5, τ₁²=4, τ₂²=0; h₂=φ; h₀(0)=Eφ(√5Z) | Correct | none |
| Smoothing preserves the derivative bounds | φ=cos, τ=2 | h=e^(−2)cos; sup∣h″∣=e^(−2)≤1; Lipschitz constant e^(−2)≤1 | Correct; averaging preserves general bounds | none |
| Gaussian recursion | σ₁=1, τ₁=2 | N(0,1)∗N(0,4)=N(0,5); h₀(x)=Eφ(x+√5Z) | Correct, including zero variances | none |
| Telescoping equality | Two-step row; φ=x²/2, σ=(1,1) | Step 1 difference 0; step 2 difference 1/8; total 1/8=left signed difference | Correct | none |
| First-order cancellation | Same row; h₂′(S₁)=ε₁ | E[ε₁ε₂(1+ε₁/2)]=0; E[ε₁Z₂]=0 | Correct | none |
| Conditional second-order identity | Same row; h₂″=1 | (Eξ₂²−EZ₂²)/2=(5/4−1)/2=1/8=E(v₂−1)/2 | Correct; absolute bound 1/2 | none |
| Taylor remainder, quadratic bound | φ=cos, x=0, y=1 | R=cos(1)−1+1/2=0.04030231; αy²=1 | Holds; general bound uses difference of second derivatives | none |
| Taylor remainder, Lipschitz bound | Same test | ∣R∣=0.04030231≤1/6; integral factor ∫₀¹t(1−t)dt=1/6 | Holds without a third derivative | none |
| Check 1 | n=1, ξ₁=σ₁Z′ | Both laws N(0,σ₁²); expectation difference 0 | True | none |
| Check 2 | φ=x²; constant conditional variances | E S²=Σσⱼ²=E(sZ)²; κ=0 makes both remainder sums 0 | True | none |
| Check 3 | Rademacher; σ₁=0 | Left 1; right 1; omitting the variance sum gives 1≤0 | True negative control | none |
| Check 4 | Rademacher; σ₁=1; φ=cos | Left 0.06622835; actual right 0.43262818≤third-moment bound 0.43262819 | True | none |
| §2.7 signature at the pins | Explicit filtration, L², conditional mean and C²/Lipschitz binders | 0 errors; one admitted new theorem; no missing carrier or extra mathematical hypothesis | Statable | none |
| C03, independent replacement | r=2, Rademacher versus Gaussian, φ=cos | Library bound (1+2√(2/π))/6=0.43262819; difference 0.06622835 | Existing independent theorem | Add record separately |
| C04, Airy objects | Root name and roadmap kernel | Real.airyAi(0)=Ai(0); roadmap kernel ∫₀∞Ai(x+t)Ai(y+t)dt; two cited library names absent | Name mismatch only | Correct separately |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.7 | MartingaleCentralLimitTheorem §1.1 | yes, on main | yes | Strong measurability, integrability and conditional mean zero; shift indices by one. §2.7 explicitly adds L². |

Downstream use: §2.7, 7 clauses: probability space and filtration → Mathlib `MeasureTheory.Filtration`; martingale row → MartingaleCentralLimitTheorem §1.1; conditional variance → Mathlib `MeasureTheory.condExp`; Gaussian law → Mathlib `ProbabilityTheory.gaussianReal`; independent extension → §0.1 and `ProbabilityTheory.HasLaw.prod_extension`; Gaussian recursion → `ProbabilityTheory.gaussianReal_conv_gaussianReal`; replacement → §2.5 and §2.7's explicit Taylor/telescoping derivation. ExtractionOfGaussianFlagsPartV compares the statement at §4.24 and expressly uses it on no route (its README, lines 598 and 629).

The unchanged headlines are the semicircle and Marchenko–Pastur laws with extreme-eigenvalue limits, GOE/GUE Tracy–Widom and bulk-gap limits, and the circular law. Their signatures remain in Suggested.lean. §2.7 is an auxiliary replacement estimate, not a newly advertised headline; the file carries no section-by-section signature catalogue. Its absence there is therefore not a finding. A scratch signature using the native carriers elaborated; `ContDiff ℝ 2 φ` expresses the stated regularity because Lipschitz continuity of φ″ makes it continuous.

Overlap check: read FreeProbability, DysonBrownianMotion and MathematicalStatisticsHighDimensional on main and at #6810/#5447, plus ZerosWithVaryingRecurrenceCoefficients (#6734), RandomPerceptrons (#7773), MartingaleCentralLimitTheorem and SteinsMethodForNormalApproximation. None owns §2.7's quantitative martingale-sum bound. MartingaleCentralLimitTheorem owns the row definition and excludes rates; RandomMatrices owns replacement; Tau Ceti's product-law replacement assumes independence. The board's matching addition is the same ExtractionOfGaussianFlagsPartV addition, not another owner.

- Source comparison: Chatterjee (2006), Theorem 1.1 and §2, arXiv v3 printed pp. 2, 5–6, read in full; its bounded-three-derivative theorem is not claimed to supply the full C²/Lipschitz variant. The displayed route supplies that variant.
- Pinned declarations opened: Mathlib `gaussianReal` and `gaussianReal_conv_gaussianReal` (`Probability/Distributions/Gaussian/Real.lean`, lines 222, 642), `taylor_mean_remainder_lagrange` (`Analysis/Calculus/Taylor.lean`, line 330); Tau Ceti `HasLaw.prod_extension` (`Probability/HasLaw.lean`, line 343), `IsMartingaleDiffArray` (`Probability/Martingale/Difference/Array.lean`, line 72), and the three declarations in C03–C04.
- One external supplier citation resolved; two internal prerequisites read. Ownership searches covered the pinned probability libraries, main, indexed open roadmaps and board packages; nearby independent-coordinate and asymptotic CLT results have different hypotheses/conclusions.
- Record comparison: removing §2.7 exactly restores the merge-base README; all 11 layer ids and old statements remain. No Lean declaration, list entry or contents line changes; no outside-folder change beyond ExtractionOfGaussianFlagsPartV; `core = true` is present; no fingerprint transition requires classification.
- Overlap evidence: #5447 and #6810 merge cleanly with this head according to the supplied overlap comparison; no dropped cited id, open-revision-only id or competing §2.7 addition is reported.
- Automatic checks all passed, including the targeted build and supplier-gap check; independent reruns returned `depcheck: 173 roadmaps, 1023 edges, 0 problem(s)` and `sections: 0 finding(s) against 2aad708ff872 (CYCLE, UNRESOLVED and HELD block)`.
- Original Suggested.lean elaboration: exit 0, 19 sorry warnings only. A scratch copy with `#check @name` for all 31 declarations and the §2.7 signature also elaborated; no source was changed. There is no added Lean theorem to subject to a padding probe.
- Filed text: none found.

Source independence: changed passages only; 6 portions of §2.7 (hypotheses, bound, corollaries, smoothing, telescoping and remainder argument) compared with 1 source, Chatterjee Theorem 1.1 and §2: no copied prose or reused table. AGZ has the largest unchanged share, 54 explicit citation groups (excluding possessive mentions and the bibliography); the addition introduces zero source locators. Arrangement comparison is not applicable to this change: no layer is added, removed or reordered.

Research link: The README's semicircle, Marchenko–Pastur, edge-limit and circular-law targets belong to the random-matrix programme of Anderson–Guionnet–Zeitouni (2010) and Tao (2012). Chatterjee (2006), §1, explicitly motivates dependent replacement through random-matrix Stieltjes transforms and exchangeable Wigner matrices. This rests on the README's stated purpose and the source read.

Scope: mainstream mathematics — the headline targets are in Anderson–Guionnet–Zeitouni (Cambridge University Press, 2010), Tao (AMS GSM 132, 2012) and Tao–Vu (Ann. Probab. 38, 2010), as the README cites them; the added §2.7 is close to Chatterjee (Ann. Probab. 34, 2006, Theorem 1.1), venue read on its arXiv reprint.

## Not verifiable

- Chatterjee's original journal pagination was not checked; the legally obtained arXiv v3 reprint explicitly has different pagination. The theorem and proof were checked in that reprint.

## Filed text

Filed text: none found.

## Source issues

- **Misprint** in Cha06 at §2, proof of Theorem 1.1, printed p. 6 of arXiv v3: the first inequality drops the test function from the expectation of the preceding hybrid vector; it should be the expectation of that vector after applying the test function; affects nothing. See [the reprint](https://arxiv.org/pdf/math/0508519v3).

## For the human reviewers

- none
