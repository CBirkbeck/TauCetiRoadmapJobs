# Review of CircularDataInference (pull request #4682 at 13896d7)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement of the four layers was recomputed in its degenerate cases (`n = 0, 1`, `κ = 0`, `d = 0, 1, 2, 3`, ties, atoms, `x ≤ 0`), every numerical Check was reproduced, and the three supplier roadmaps were read at the cited sections; nothing false was found. There are one small correction (the `n = 0` case of the route of 1.3) and three format notes, none blocking. Two of the three cited texts (Banerjee–Dhillon–Ghosh–Sra and Hornik–Grün) could not be read from a place the tools accept, so their locators are unverified; that and the outside Lean proof of 1.1 are left to the human reviewers.

## C01 — The route of 1.3 contradicts itself for the empty sample

For `n = 0` one has `S = 0` and `‖S‖ = n` at once, so both of the route's last two cases apply, and each says something that fails there. "If `‖S‖ = n` then `g' > 0` everywhere and … no maximizer exists" (line 165) gives `g' = 0 - 0 = 0` and every `(m, κ)` is a maximizer; "the likelihood is `-n c(κ)`, maximal exactly at `κ = 0`" (line 167) gives the constant `0`, maximal at every `κ`. The closing "This includes `n = 0`" can only refer to the conclusion (no unique maximizer), which is right: the theorem and its Lean form hold for `n = 0`, both sides of the equivalence being false.

The smallest change: restrict the case `‖S‖ = n` to `n ≥ 1`, and replace "This includes `n = 0`" by a sentence for the empty sample: the likelihood is identically `0`, every `(m, κ)` with `κ ≥ 0` is a maximizer, so there is no unique one.

## N01 — Five targets carry no source locator

1.1, 3.4, 3.5, 4.1 and 4.3 are marked "(Proved here.)" with no locator. For 4.1 the text already cited at 4.2 serves: [GPV], §2.2, states the limit of the tail probability of `U²` under uniformity. For 4.3, [GPV], §2.1, gives Kuiper's series for the tail of `√n V`, whose leading term is the law of the range of the bridge. A published theorem behind a paywall may be cited by its locator alone, so Kuiper (1960) and Watson (1961) need not be left out because their texts could not be opened.

## N02 — The `*Needs:*` line of 3.5 omits what its route uses

The route of 3.5 uses the probability integral transform of Tau Ceti and Parseval's identity on `AddCircle`, which the line "nothing beyond the definitions" (line 368) does not list; the layer's Dependencies paragraph has both. Listing them at 3.5 would let an implementer see the inputs at the target.

## N03 — The comparison with [GPV] §2.1 in 3.3 leaves out the factor `√n`

[GPV] §2.1 defines `D_n^±` and `V_n` with the factor `√n` included, so its `V_n` is `√n` times the `V` of 3.3. "with a one-based index" (line 314) would read more exactly as "with a one-based index and the factor `√n` included".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 mean resultant length | `A_2(1)`; `A_3(2)`, `A_3(20)`; `κ = 0`, `d = 2, 3` in Lean | `0.446390`, reversed `2.240194`; Bessel ratio `0.537315` = `coth 2 - 1/2`; `0.95`; `0/1 = 0`, `0/0 = 0` by `besselI_zero` | true; image `[0,1)` needs `κ = 0` included, which it is | none |
| 1.2 maximum entropy | `κ = 0`; `κ = 0.8`, `d = 2`, cardioid; `klDiv P σ = ∞` | Gibbs `0 ≤ klDiv P σ`; von Mises `0.142840` < cardioid `0.149583`; both sides of the iff false | true | none |
| 1.3 maximum likelihood (both theorems) | `n = 0`; `n = 1`; antipodal pair; `‖S‖/n = 0.638`, `d = 3` | `0 < 0` false, all points maximal; `g = κ - c(κ) → ∞`; maximizers `(m, 0)`; root `2.69409` | Lean statements true; route wrong at `n = 0` | C01 |
| 1.4 Gaussian origin | `ν = 0`; planar `ν = 1.7(0.8, -0.6)`, `σ = 0.9`, `r = 0.3, 1, 2.5`; `d = 0, 1` | kernel constant `σ`; max density error `≤ 1e-15` against von Mises at `r‖ν‖/σ²`; vacuous (no `e`), two-point tilt | true | none |
| 2.1 Rayleigh limit | `d = 0, 1`; `n = 0`; mean for `n ≥ 1`; `d = 2` critical value | `Ω` empty, vacuous; `(1/n)(∑ ±1)² → χ²(1)`; `(d/0)·0 = 0`; `(d/n)·n = d`; `2 log 20 = 5.99146` | true | none |
| 3.1 independence of the origin | `n = 0`; `n = 1`, Haar; three atoms, seven points, origins `-π, 0, 0.5, 2.2, 3, 5.9, 7` | `V = 1`, `U² = 0`; `V = 1`, `U² = 1/12`; `V = 0.28803`, `U² = 0.03911` at all seven origins | true, atoms included | none |
| 3.2 Watson and Cramér–von Mises | `n = 0`; `n = 1`; against [GPV] §2.2 order-statistic form | `0 = 0 - 0`; `1/12`; `∑ aᵢ² - n b²` with `∑ aᵢ = n b` equals GPV's sum of squares | true | none |
| 3.3 Kuiper's formula | `n = 1`; ties `(0.1, 0.3, 0.3, 0.7)` uniform | `(1-u) + u = 1`; formula `0.45 + 0.1`, definition on a grid `0.54999` | true | N03 |
| 3.4 distribution-freeness | mixture of `U[0,1]`, `U[2,3]`, `x = (1.5, 1.7)`; `n = 0` | `V(P, x) = 1/2 + 1/2 = 1 = V(U, (0.5, 0.5))`; `1 = 1`, `0 = 0` | true | none |
| 3.5 Fourier form | `n = 0`; `n = 1`; coefficient `ĝ(j)` recomputed; wrong normalization | `0 = 0`; `(2π²)⁻¹ π²/6 = 1/12`; `(2πi j n)⁻¹ ∑ e^{-2πi j uᵢ}`; `2/(π² n)` gives `4 U²` | true | N02 |
| 4.1 Watson's limit theorem | mean for `n ≥ 1`; remainder bound; covariance of `(cos, sin)` | `(2π² n)⁻¹ n π²/6 = 1/12`; `(2π²)⁻¹ ∑_{j>J} j⁻²` on both sides; `1/2 I` | true | N01 |
| 4.2 Watson's limit law | mean, variance; `x = 0`, `x < 0`; `x = 0.187`; `x = 0.05`, `J = 10, 100, 1000`; product for `1 ≤ k ≤ J ≤ 11` | `1/12`, `1/360`; `0 = 0`; `0.950118`; `0.348546, 0.298798, 0.293493 ↓ 0.292900`; exact equality in rationals | true | none |
| 4.3 Kuiper's limit theorem | `n = 1`; `m = 0` marginal; covariance PSD; hypothesis on `B` against supplier | `√1 · 1 = 1`; trivial; `min - st` is PSD so no Dirac junk value; identical to MathematicalStatisticsAsymptotic 3.4 | true | N01 |

- Downstream use: maximum likelihood (1.3, the summary's second headline), 6 clauses: sphere and `σ` → Tau Ceti `uniformSphereMeasure`; likelihood → `vmfLogLikelihood`; `κ ≥ 0` → binder; `d ≥ 2` → `hd`; `A_d` → `vmfMeanResultantLength`; uniqueness of root → 1.1.
- Downstream use: Rayleigh limit (2.1), 4 clauses: i.i.d. uniform → `IsIndependentIdenticallyDistributed` with `uniformSphereMeasure`; statistic → explicit; convergence → Mathlib `TendstoInDistribution`; limit `χ²(d)` → Tau Ceti `stdGaussian_map_norm_sq`.
- Downstream use: Watson's limit (4.1 with 4.2), 5 clauses: continuous `F` → `hP`; i.i.d. → copied definition; statistic → `watsonU2`; limit → `watsonSeries`, `watsonLimitLaw`; distribution function → copied `kolmogorovCdf`.
- Source locators checked against the text: 5 of 8 in-text locators, all in [GPV] (§2.1 twice, §2.2 three times counting 4.2, §2.5, §3.1 eq. (10)); the 3 in [BDGS] and [HG] not read.
- Library declarations opened at the pins: 14 (among them `integral_coe_vonMisesFisherMeasure`, `klDiv_tilted_neg_add_ofReal_neg_log`, `cdf_map_eq_volume_restrict` with its `NullSingletonClass` hypothesis, `besselI_zero`, `stdGaussian_map_sphereDirection_prod_norm`, `cdf_hypoexponentialMeasure_of_injective`, Mathlib `TendstoInDistribution`, `multivariateGaussian`); no global `Fact (0 < 2 * π)` instance exists at either pin, as the Conventions say.
- Cross-roadmap citations resolved on main: 10 (Foundations 8.5; Nonparametric Foundations section, 3.5, 3.6, `cvmStatistic_eq`; Asymptotic 1.2, 2.2, 2.3, 3.1, 3.4; StochasticCalculus 1.4); the five copied definitions agree character for character with their owners.
- Outside Lean credits: the PaperLib file and the three names plus `besselIRatioInv` confirmed at commit `91adefe64`, no `sorry` in the file; the relative-entropy file confirmed.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning; the elaborated types were compared with the README statements, nothing lost that a statement uses (the copied `firstN` drops an unused `[MeasurableSpace Ω]`, as its owner's does). One-tactic probe: none of the 15 theorems closes by `rfl`, `simp`, `infer_instance` or `simp_all`.
- Dependency check output: `depcheck: 45 roadmaps, 191 edges, 0 problem(s)`. The worker's automatic checks all passed; no change outside the folder.
- Overlap check: read MathematicalStatisticsAsymptotic, StandardDistributions, MathematicalStatisticsNonparametric (main) and FriedmanAndBlockedRankTests (open); nothing shared. No roadmap on main or open states Kuiper's or Watson's statistics, the Rayleigh limit, or the maximum-entropy, likelihood or Gaussian-conditioning theorems for the von Mises–Fisher law; StandardDistributions 12.2 stops at the law, its normalizer, mean and second moment.

Source independence: 10 passages compared with 1 source ([GPV]), none shared; largest share GPV, 5 of 8 in-text locators; contents compared with GPV (§2.1 Kuiper, §2.2 Watson, §2.5 Rayleigh, §3 Sobolev tests against Layers 3, 3–4, 2): independent. [BDGS] and [HG] could not be read.

Research link: Layers 2–4 are the classical uniformity tests (Rayleigh 1919, Kuiper 1960, Watson 1961) surveyed by García-Portugués and Verdebout (2018), §§2–3; Layer 1 gives the likelihood equations Banerjee, Dhillon, Ghosh and Sra (2005) use for clustering. Rests on [GPV] as read and on the README's references.

## Not verifiable

- [BDGS], §2.1 p. 1349, equations (2.4)–(2.5) and Appendix A.1 pp. 1373–1374 (1.2, 1.3): the journal's host is in no licence class for the sources service, and two author-page addresses tried gave 404 or a certificate error.
- [HG], §1, p. 2 (1.4): the DOI resolves to a host in no licence class.
- The credits to `formal-papers-2025`, `formal-papers-2023` and `DGR-Collab-Public`: the commits of the first two exist, but the README names a folder, not a file, and no owner for the third; the declarations were not opened.
- "No Lean development found" in the Prior formalization paragraph: a negative over public repositories; the pinned Mathlib and Tau Ceti were searched and have none.

## Source issues

- **Misprint** in García-Portugués–Verdebout arXiv:1804.00286v1 at the heading of §2.3, p. 3: the source says the test is named after "Hodjes" and Ajne; it should be Hodges and Ajne; affects nothing.

## For the human reviewers

- Scope: classical directional statistics. The sources read or cited are a survey (arXiv v1), a JMLR article and a J. Stat. Softw. article; the primary papers (Kuiper 1960, Watson 1961) and Mardia–Jupp are not cited (README References).
- Licence: [BDGS] and [HG] are open-access journals whose hosts the sources service does not classify; neither text was read in this review.
- Reuse: 1.1 is proved without `sorry` in google-deepmind/formal-papers, `PaperLib/Analysis/SpecialFunctions/ModifiedBessel/Ratio.lean` at `91adefe64` (`besselIRatio ν`); the roadmap's statement uses its own definition and name, in a different form.
