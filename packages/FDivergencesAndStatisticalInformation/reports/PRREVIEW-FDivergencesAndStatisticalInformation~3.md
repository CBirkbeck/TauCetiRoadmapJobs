# Review of FDivergencesAndStatisticalInformation (pull request #9237 at da7b5c8)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 1873 changed lines since `ef0d3d9`. Every statement of the README and all 74 declarations of `Suggested.lean` were read, the numerical Checks recomputed, the cited theorems opened in the five sources that can be read legally, and the file elaborated (only `sorry` warnings). One finding: target 3 of §6.3 states the values of the left and right `f`-mutual informations of a bit without saying that `f` is the Kullback–Leibler function, and is false for other `f`. There are five small corrections and four format notes, none blocking. For a human to decide: the folder at this head is byte-identical to the one `main` gained when #9236 merged, so the repair is a change to text already on `main`; and the licence statements about Statlib.

## R01 (P2) — §6.3 target 3 gives the left and right informations of a bit for an arbitrary divergence function, but the stated values hold only for the Kullback–Leibler function

The section opens "For a divergence function `f`", target 2 is labelled *Kullback–Leibler*, and target 3 (README line 1063) then says, with no restriction on `f`, that "the right information is `jensenShannon π{false} (κ false) (κ true)` and the left information is `π{true} · renyiDiv π{false} (κ false) (κ true)`". An implementer who states it as written, for every `f`, states something false.

Take `f = |1 − x|`, the uniform prior and `κ = boolKernel δ₀ δ₁`. Then `mutualInfoRight f π κ = inf_ξ (½ · etvDist δ₀ ξ + ½ · etvDist δ₁ ξ) = inf_ξ ((1 − ξ{0}) + (1 − ξ{1})) = 1`, while `jensenShannon (1/2) δ₀ δ₁ = log 2 = 0.693` (the README's own Check of §4.5). For `f = klDivFun` both values are right: the right information is the infimum of §6.2 target 2, and the left one is `inf_ξ (a · klDiv ξ (κ false) + (1 − a) · klDiv ξ (κ true)) = (1 − a) · renyiDiv a` by §5.4 target 3, with `0 · ∞ = 0` at `a = 1`; the hypothesis `π{false} ≠ 0` is needed for the left one only.

Smallest change: begin target 3 with "For `klDivFun`," (and the Check below it, line 1070, likewise).

## C01 — Four Tau Ceti names in the supplier contracts are not in Tau Ceti at the pin

"From Tau Ceti" (lines 1179–1188) and the `*Needs:*` lines of §§4.3, 5.1 and 5.3 name `TauCeti/MeasureTheory/Integral/EReal/Basic.lean` with `erealIntegral`, `TauCeti/InformationTheory/ChiSquaredDivergence/` with `chiSqDiv`, and `convexOn_log_toReal_hellingerIntegral`. None occurs in the pinned Tau Ceti (searched by name over the whole library; `TauCeti/InformationTheory/` has `Hellinger`, `KullbackLeibler`, `RenyiDivergence` and no chi-squared folder; `TauCeti/MeasureTheory/Integral/` has no `EReal` folder). The pinned `TauCeti.renyiDiv` (`TauCeti/InformationTheory/RenyiDivergence/Basic.lean`) is the bare formula, without the orders `0` and `1` or the normalization. The docstring of `Suggested.lean` already says that `erealIntegral` "is not in the version of Tau Ceti used here"; the README says the opposite.

No stated result is affected: §5.1 writes the definition out, `chiSqDiv` is MathematicalStatisticsNonparametric §1.2 and the Rényi divergence is RenyiDivergenceAndPrivacy §1.2, all cited. The repair is to say of each name that it is not at the pin, and for the log-convexity of the Hellinger integral in the order (the input of the route of §5.3 target 2) to cite Mathlib's Hölder inequality or make it part of the target.

## C02 — Chernoff's formula (§5.7 target 2) is attributed to van Erven–Harremoës without a locator, and their theorem is narrower

Their Theorem 32 assumes `KL(P ‖ Q) < ∞`, and its inf–sup side takes the supremum over all orders in `(0, ∞)`, so that it is an infimum over the `R` with `KL(R ‖ P) ≤ KL(R ‖ Q)`; the equality with `sup_{(0,1)} (1 − a) D_a` in the form (56) is stated when an order with equal divergences exists. The README's statement, for all finite measures and with `max(klDiv ξ μ, klDiv ξ ν)`, is true (minimax over the compact interval `[0, 1]` on the convex set of `ξ` with both divergences finite, then §5.3 target 3; checked also on `μ = 0`, `ν = 0`, mutually singular pairs and `δ_false` against `Ber (1/2)`, where both sides are `log 2`), but it is the route's own result. Write "(van Erven–Harremoës, Theorem 32, when `klDiv μ ν < ∞`; in general by the route)".

## C03 — In §6.2 target 2 the infimum formula after "Hence" holds for probability measures only

The identity is labelled "for finite measures" and is true for them. The sentence that follows, "Hence `jensenShannon α μ ν = inf_ξ …`" over probability measures `ξ`, is not: for `μ = ν = 2 • δ₀` the left side is `0` and the infimum is `klDiv (2 • δ₀) δ₀ = 2 log 2 − 1`. Under the section's heading ("For probability measures `μ`, `ν`") it is true; say "Hence, for probability measures `μ` and `ν`,".

## C04 — `deGrootInfo_comp_le` follows from Mathlib in one line

`simpa [deGrootInfo] using riskIncrease_comp_le zeroOneLoss (Kernel.boolKernel μ ν) π κ` closes it at the pin (Mathlib's `Kernel.comp_boolKernel` is a `simp` lemma), as the route of §3.3 itself says. As a target it asks an implementer for nothing; mark it as a sanity check of the definition, or keep it in the README only.

## C05 — The description's dependency paragraph is out of date

"#9236 should merge first, and this branch is then rebased on `main`", and the open box for #9236 in the block of dependencies: #9236 has merged, and the folders FDivergencesAndStatisticalInformation and RenyiDivergenceAndPrivacy at this head are identical to `main`'s. The text that would be right: "#9236 has merged; after a rebase on `main` this pull request changes only `TauCetiRoadmap/EValues/`."

## N01 — Mathlib pull-request numbers in the README

Line 796 (§5.1) and lines 1172–1175 name two Mathlib draft pull requests by number and say the roadmap "does not wait for them"; a reader a year from now cannot tell what they became. Naming the notions ("the statistical information as Mathlib's decision-theory files would state it") would do.

## N02 — Thirteen names in code font are declared nowhere

For example `DivFunction.map_laverage_le` (§1.1), `fDiv_map_le` (§2.3), `condFDiv_measure_compProd` (§2.6), `jensenShannon_eq_fDiv` (§4.5), `fDiv_eq_lintegral_deGrootInfo_prior` (§3.5), and `fDiv_eq_lintegral_statInfo` in the provenance example. They are Statlib's names (or renamings of them), not declarations of `Suggested.lean`; saying so once in the Conventions would let a reader tell them from the declared ones.

## N03 — `Suggested.lean` imports another roadmap's module

Line 3 imports `TauCetiRoadmap.RenyiDivergenceAndPrivacy.Suggested` for `renyiDiv` and `hellingerIntegral`. The house rule is Mathlib and Tau Ceti modules only; the alternative is to repeat the two definitions with their bodies.

## N04 — Two places where the notation misleads

In the second Check of §5.2 (line 854), "`1 + (a − 1) H`" uses `H` for the Hellinger divergence, three lines after target 1 fixed `H` as the Hellinger integral. In the route of §2.8 (line 443) the second term of `D_f` is written "`O(ε) f(1 − ε(t − 1)/(1 − ε))/ε`"; it is `(1 − ε) f(1 − ε(t − 1)/(1 − ε))`, and only its nonnegativity is used.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §1.1 `ofReal`, proof fields | `x log x`; limit at `∞` of a convex `φ⁺` with `φ(1) = 0` | `ofReal` gives `0` on `(0,1]`; limit is `0` or `∞`, so convexity at `∞` holds | true | none |
| §1.2 slope, mixture | `|1−x|`, `(√x−1)²`, KL | slopes `1`, `1`, `∞`; mixture `|1−2p|`; `mixtureFun (1/2) = 0` | true | none |
| §1.3 conjugate | `|1−x|`, `(√x−1)²`, KL; `x = ∞` with `f 0 = 0` | self-conjugate twice; `x − 1 − log x`; `∞ · 0 = 0` and `x f(1/x) = 0` for `x ≥ 1` | true | none |
| §1.4 `measure_Ioc`, sum | `F a = F b = ⊤`; `⊥`; two step functions | `(⊤ − ⊤).toENNReal = 0`; `∞δ₀ + ∞δ₁` restricted to `[1,∞)` is `∞δ₁` | true | none |
| §1.5 Taylor at `1` | `|1−x|` at `b = 3`, `b = 0`; `b < xmin` | `2 = 2 + 0`; `1 + 1 = 2`; both sides `∞` | true | none |
| §2.1 definition, extremes | `Ber ½, Ber ¼`; `δ₀, δ₁`; `2δ₀, δ₀`; `ν = 0` | `1/2`; `2`; `0.3863`; `f'(∞) μ(X)` | true | none |
| §2.2 positivity (Lean) | `μ = ν = 0`; `μ = 0`; `ν = 0`; `max(0, 3x−4)` | `0`; `f 0 · ν(X) > 0`; `f'(∞) μ(X) > 0`; ratios `10/9`, `10/11` give `0` | true | none |
| §2.2 target 4 | truncation by `ofReal` | `φ ≤ cψ` gives `φ⁺ ≤ cψ⁺` | true | none |
| §2.4 exchange, mixtures | KL on `Ber ½, Ber ¼`; `μ = 0`, `ν(X) = ∞` | `0.14384`, `0.13081`; both sides `f'(∞) · ∞` | true | none |
| §2.6 conditional | constant kernels | `μ(X) · fDiv f P Q` | true | none |
| §2.7 Bernoulli | `q = 0`, KL | `d(0,0) = 0`, `d(p,0) = ∞`: discontinuous only at `p = q` | true | none |
| §2.8 best constant | KL against `χ²`; `|1−x|` against `(x−1)⁺`; `g = 0`; `∞/∞` | sup `1`, `0.14384 ≤ 1/3`; ratio `1/2 < 1`; `∞ = ∞`; ratio `0` when `fDiv g = ∞` | true | none |
| §3.1–3.3 risks | `Ber ½, Ber ¼`, weights `(1,1)`, `(1,3/2)`, `(1,3)`, `(½,½)` | risk `3/4`, `7/8`, `1`, `3/8`; information `1/4`, `1/8`, `0`, `1/8` | true | none |
| §3.4 hockey stick | `γ ≤ β` and `γ > β` at equal masses; `y = 3/2` | `∫(b − ap)⁺dν`; `∫(ap − b)⁺dν + aμ_s`; `1/8` | true | none |
| §3.5 Liese–Vajda | KL on `Ber ½, Ber ¼`; `|1−x|` (atom `∞` at `0`); `xmax < ∞`; `2δ₀, δ₀` | `(¼ − ½log 1.5) + (½log 2 − ¼) = 0.14384`; integrand `0` at `y = 0`; `0 ≠ 0.3863` | true | none |
| §3.6 Bayes risks | bit, `ζ = Ber ⅜`; near-optimal estimators on either side | `0.03158 ≤ 0.03382`; monotonicity of `d_f` in each argument gives the limit | true | none |
| §4.1 total variation | `Ber ½, Ber ¼`; `2δ₀, δ₀` | `1/2 = 2 · 1/4`; `1 = 0 + |2 − 1|` | true | none |
| §4.3 Hellinger | orders `1/2`, `2`, `1/4`, `3/4`; `δ₀, δ₁` | `0.06815`, `1/3`, `0.033329`, `0.099987`; `0.024997` both sides; `1/(1−a)` | true | none |
| §4.4 comparisons | `Ber ½, Ber ¼`; `δ₀, δ₁`; conjugate of order `1+a` | `0.25 ≤ 0.26795`; `0.0632`, `0.0645 ≤ 0.1438`; `((1+t)^−a + (1−t)^−a − 2)/a` | true | none |
| §4.5 Jensen–Shannon bound | sup of the ratio of second derivatives; `β = 1−α`; `β → 1`; `Ber ½, Ber ¼` | `α^β(1−α)^(1−β)(1−β)^(1−β)/β^(1−β)`, equal to Cheng–Hirche–Rouzé (3.55); `α`; `α`; `0.03382 ≤ 0.03407` | true | none |
| §5.1 extended integral | `∫u = ∞`; `∫v = ∞`; `μ = 0`; `δ_false, Ber ½` | `⊤`; `⊥`; `ν(X) = ν(X)`; `log 2 + 1` both sides | true | none |
| §5.2 formula, testing | `Ber ½, Ber ¼`, `n = 1` | `R = 0.06934`; `0.4665 ≤ 0.75 ≤ 0.9659` | true | none |
| §5.3 order zero, continuity | `μ = 0`; `ν = 0`; `Ber ½, δ_false` | `∞ → ∞`; at `μ = 0` order `1` is `1 ≠ ∞`, so `μ ≠ 0` is needed; `a log 2/(1−a) → 0` | true; source Theorem 7 | none |
| §5.4 variational formula | `Ber ½, Ber ¼`; Gaussians; singular pair | Rényi measure `Ber 0.36603`, `0.034668`; `a(1−a)/2`; `∞ = ∞` | true; source Theorem 30 | none |
| §5.5 chain rule | `μ = 0`, `ν = 0`, both; `a = 1`; singular; README example | `1 = 1 + 0`; `∞ = ∞`; `0 = 0`; Rényi measure is `μ`; `log(7/6) = 0.15415` | true | none |
| §5.6 countable products | Gaussians `c_i = 1` at order `0`; empty index set | factors `0`, product `∞`; `0 = 0` | true; source Theorem 28 | none |
| §5.7 Chernoff | `Ber ¼, Ber ½`; product example; zero measures | `r = 0.36907`, `0.034688 > 0.034668`; `0.14676 < 0.14707`, orders `0.488`, `0.542`; `∞ = ∞` | true | C02 |
| §6.1–6.2 mutual information | finite `ξ` of mass `≠ 1`; `μ = ν = 2δ₀` | mass terms cancel; `0` against `2 log 2 − 1` | identity true | C03 |
| §6.3 target 3 | `f = |1−x|`, uniform prior, `δ₀, δ₁`; `f` = KL; `a = 1`; `a = 0` | `1 ≠ 0.693`; `0.03382`, `0.03467`; `0 = 0 · ∞`; fails, so `π{false} ≠ 0` is needed | false as written | R01 |
| §6.4 Fano | `klBin` at `R₀ ∈ {0,1}`; `Fin M`; bit | junk value only when the true divergence is `∞` or `0`; `R₀ = 1 − 1/M`; `0.03158 ≤ 0.03382` | true | none |
| `deGrootInfo_comp_le` | one-tactic probe | closes by `simpa` from `riskIncrease_comp_le` | padding | C04 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.3 | RenyiDivergenceAndPrivacy §1.1 | yes | yes | the Hellinger integral, integration against `Q` |
| 4.3 | MathematicalStatisticsNonparametric §§1.1–1.2 | yes | yes | `sqHellinger`, `chiSqDiv` |
| 5.2 | RenyiDivergenceAndPrivacy §§1.1–1.3, §3.2 | yes | yes | definition, scaling, finite products on `Fin n` |
| 5.2 | MathematicalStatisticsNonparametric §1.4 | yes | yes | Le Cam's inequalities |
| 5.3 | RenyiDivergenceAndPrivacy §1.2, §§2.1–2.2 | yes | yes | order `0`, limit at `1`, monotonicity |
| 5.4 | RenyiDivergenceAndPrivacy §§1.1–1.3 | yes | yes | singular pairs give `∞` for `a < 1` |
| 5.6 | RenyiDivergenceAndPrivacy §3.1, §3.2 | yes | yes | data processing, finite products |
| 5.7 | RenyiDivergenceAndPrivacy §§2.1–2.2, §3.2 | yes | yes | stated for probability measures, extended by its Conventions |
| 6.1 | ProbabilisticAndMetricNumberTheory §5.2 | yes | yes | `finiteMutualInformation` is defined under that heading |
| 6.1 | MathematicalStatisticsNonparametric §2.4 | yes | yes | `mutualInfoUniform` |

- Source locators checked against the text: 9 (Sason–Verdú Theorem 1; van Erven–Harremoës Theorems 7, 28, 30, 32; Chen–Guntuboyina–Zhang Theorem 3.2 and Lemma 3.3; Gerchinovitz–Ménard–Stoltz Corollary 2; Cheng–Hirche–Rouzé Lemma 3.7), all supporting the statements; seeded sample: §§1.1, 1.2, 1.3, 1.5, 2.2, 2.4, 2.6, 4.1, 4.4 carry no locator and were computed, §§2.8, 5.3, 6.4 read, §§3.3, 5.5, 6.3 not readable.
- Library declarations opened at the pin: 34 Mathlib names of the contracts found (among them `etvDist` in `MeasureTheory/Measure/TotalVariation/Defs.lean`, `riskIncrease_comp_le`, `klDiv_compProd_eq_add`, `Kernel.boolKernel`, `condLExp`, `posterior`); Tau Ceti `klBin`, `klDiv_bernoulliMeasure` (needs `b ∈ (0,1)`), `sqHellinger`, `hellingerIntegral`, `klDiv_infinitePi`, `klDiv_smul_add_smul_le`, `measurable_klDiv`, `iInf_kernel_test_eq_one_sub_tvDist` found; four not found (C01). Mathlib has no `DivFunction`, `fDiv`, `ERealStieltjes`, `deGrootInfo`, `boolMeasure`, nor a scalar action of `ℝ≥0` on `EReal`.
- Cross-roadmap citations resolved: 10 rows above, and the five roadmaps of the scope section are on `main`.
- Dependency check: `depcheck: 169 roadmaps, 1027 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. Elaboration of `Suggested.lean`: exit 0, `sorry` warnings only; the elaborated types of eleven headline declarations compared with the README, no difference.
- One-tactic probe: `deGrootInfo_comp_le` closes (C04); `fDiv_tvDivFun` and `fDiv_comp_right_le` do not close by `simp`.
- Downstream use: Liese–Vajda (§3.5 target 3), 4 clauses: curvature measure → §1.5; statistical information → §3.3; equal masses → hypothesis; integral → Mathlib `lintegral`. Fano (§6.4 target 2), 4 clauses: Bayes risks → Mathlib `bayesRisk`, `Kernel.discard`; `klBin` → Tau Ceti; mutual information → §6.1; loss `≤ 1` → hypothesis. Chain rule (§5.5 target 2), 3 clauses: `renyiDiv` → RenyiDivergenceAndPrivacy §1.2; Rényi measure → §5.4; conditional divergence → §5.5. All in `Suggested.lean`.
- Overlap check: read RenyiDivergenceAndPrivacy, MathematicalStatisticsNonparametric, PACBayesBounds, HypothesisTestingExponents, RefinedMinimaxLowerBounds; the Chernoff information of the open HypothesisTestingExponents (`−log` of the infimum of the Hellinger integral) is the number `chernoffDiv 1` of §5.7, owner this roadmap, on `main`; nothing else shared.
- Filed text: none found. `metadata.toml` has `topic = "math.ST"` and no `core` key, as a statistics roadmap should. No fingerprint changes.

Source independence: 9 passages compared with 5 sources (changed passages only, which are the whole folder against the merge base), none shared; largest share van Erven–Harremoës, 4 of about 17 locators; contents compared with van Erven–Harremoës: independent (no chain rule or extended integral there, additivity before the variational formula).

Research link: The integral representation is Liese–Vajda (2006); the variational formula, countable additivity and Chernoff information are van Erven–Harremoës (2014); the Bayes-risk bounds are those of Chen–Guntuboyina–Zhang (2016) and Gerchinovitz–Ménard–Stoltz (2020), used for minimax lower bounds (Tsybakov 2009). Rests on the README's sources, four of them read.

Scope: mainstream mathematics — Liese–Vajda, IEEE Trans. Inform. Theory 52 (2006) (DOI resolves to IEEE Xplore); van Erven–Harremoës, same journal 2014, and Sason–Verdú, 2016 (arXiv texts read); Chen–Guntuboyina–Zhang, JMLR 2016, and Gerchinovitz–Ménard–Stoltz, Statist. Sci. 2020 (venues as the README gives them); Cheng–Hirche–Rouzé, arXiv, short version ISIT 2024.

## Filed text

Filed text: none found.

## Not verifiable

- Liese–Vajda (2006), the source of the headline of §3.5: the publisher's page is not open; the statement was checked by computation only.
- DeGroot (1962), cited in §3.3: the journal's landing page offered no readable text.
- Csiszár (1972), cited in §6.3: paywalled; cited by its locator alone.
- Polyanskiy–Wu, §7.12, Definition 7.24, (7.77) and (7.78), cited in §5.5: no copy on a host the sources service accepts; the chain rule was checked by computation.
- Lin (1991), Bretagnolle–Huber (1979) and Tsybakov (2009): not opened; no stated result rests on a locator into them.
- The Statlib repository and the two Mathlib draft pull requests were not opened: that "almost every target" is proved there, and what the drafts define, are not checked.
- Whether a Tau Ceti newer than the pin has the four names of C01.

Automatic checks set aside as false positives: the scan for `sorry` inside definitions flagged nine definitions, and in each the `sorry` proves a proposition (convexity, continuity, monotonicity, right-continuity, the two side conditions of the outer measure and the measure, the hypotheses passed to `ofReal`), all of which I checked to be true, while the data are written out; the scan for changes outside the roadmap folders flagged the fingerprint record of the RenyiDivergenceAndPrivacy revision, which the repository's rules require for that revision and which is identical to the file on `main`.

## Source issues

- none

## For the human reviewers

- The folder at this head is byte-identical to `TauCetiRoadmap/FDivergencesAndStatisticalInformation/` on `main` (it landed with #9236). R01 and the corrections therefore concern text already on `main`; a rebase removes the folder from this pull request's diff.
- Licence: the README says `Suggested.lean` and the targets follow Statlib (Apache 2.0, commit `8c95743`), whose authors include the pull request's author, and that L. Luccioli and G. Serré agree to copying (README lines 1217–1219). Neither the repository nor that agreement was checked.
- Scope: a maintainer's decision that the pull request is in scope was given to this review. The earlier ground for doubt, the bound of §4.5 target 3, now cites Cheng–Hirche–Rouzé, Lemma 3.7 (arXiv:2406.18658), which states it with the same constant.
- Not tested: Liese–Vajda and Polyanskiy–Wu could not be read; wording and locators were not compared with them.
