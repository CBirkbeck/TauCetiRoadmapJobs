# Review of HypothesisTestingExponents (pull request #2993 at eb80063)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement was recomputed at its degenerate cases, the routes of 1.2–1.5 and 2.1–2.3 were read step by step (including the lower bound of Chernoff's theorem at a boundary minimizer), and all thirteen source locators were read in the cited prepublication text and agree. There are three small corrections, none blocking: the Lean file redeclares two definitions that the pinned Tau Ceti now has, the README says of three supplier items that they have no Lean declaration although Tau Ceti declares them, and the credit to one outside development omits its randomized-test converses. One licence question and one unreachable repository are left to the human reviewers.

## C01 — `Suggested.lean` redeclares `IsStatisticalTest` and `hellingerIntegral`, which the pinned Tau Ceti declares with the same bodies

The headline theorems of Layer 2 are stated about a private copy of the Hellinger integral, and those of Layer 1 about a private copy of the test predicate, so whoever proves them in the library must first identify the copies with the library's objects. At the pin, `TauCeti.IsStatisticalTest` (`TauCeti/Statistics/Experiments/Tests.lean`) is `Measurable φ ∧ ∀ x, φ x ∈ Icc 0 1` and `TauCeti.hellingerIntegral` (`TauCeti/InformationTheory/Hellinger/Integral.lean`) is `∫⁻ x, P.rnDeriv (P + Q) x ^ α * Q.rnDeriv (P + Q) x ^ (1 - α) ∂(P + Q)`; a probe file importing the two modules proves both identifications with the copies by `Iff.rfl` and `rfl`.

The smallest change: import `TauCeti.Statistics.Experiments.Tests` and `TauCeti.InformationTheory.Hellinger.Integral`, drop the two copied definitions (lines 29–37 and 102–112 of `Suggested.lean`), and state the six theorems and `steinBeta`, `chernoffCoefficient` on the library's declarations; in the README, "Copy verbatim from …" in 1.1 and 2.1 and "(copied verbatim)" in the two supplier contracts then become citations of the Tau Ceti declarations, and the module docstring's "copied verbatim" sentences go with them.

## C02 — The *Range* and *Skew symmetry* items are said to have "no Lean declaration", but the pinned Tau Ceti declares them

In the *Range* bullet of 2.1 (line 298), the last Check of 2.1 (line 340), the scope paragraph (line 471) and the supplier contract (line 592) the README says these items of RenyiDivergenceAndPrivacy §1.1 are "an item of its README with no Lean declaration" and keeps their proofs for that reason. A reader concludes that an implementer must prove them. At the pin, `TauCeti/InformationTheory/Hellinger/Integral.lean` has `TauCeti.hellingerIntegral_le_one` (probability measures, `0 ≤ α ≤ 1`), `TauCeti.hellingerIntegral_eq_zero_iff` (σ-finite measures, `0 < α < 1`: zero exactly for mutually singular laws) and `TauCeti.hellingerIntegral_one_sub` (`hellingerIntegral (1 - α) P Q = hellingerIntegral α Q P`, every order). The finite-product form of §3.2 is indeed not in Tau Ceti at the pin, so that sentence (line 307) stands.

The smallest change: replace the three "no Lean declaration" clauses for the range and the skew symmetry by the three names, and list them under "From Tau Ceti". The same list would also name the declarations that already realise the other cited supplier items, which the README cites by roadmap section only: `TauCeti.klDiv_pi` and `MeasureTheory.Measure.klDiv_pi_const` (`TauCeti/InformationTheory/KullbackLeibler/Pi.lean`), `MeasureTheory.Measure.ofReal_klBin_le_klDiv` (`TauCeti/InformationTheory/KullbackLeibler/Bernoulli.lean`), `TauCeti.NeymanPearson.neyman_pearson` (`TauCeti/Statistics/Testing/NeymanPearson.lean`) and `TauCeti.renyiDiv` (`TauCeti/InformationTheory/RenyiDivergence/Basic.lean`).

## C03 — The credit to google-deepmind/formal-papers omits its converses for randomized tests, so "the randomized form is new here" is too wide

The Prior formalization paragraph describes `PaperLib/Statistics/HypothesisTesting/SteinLemma.lean` as "on a general measurable space and for deterministic tests" (lines 504–510), 1.2 says "the randomized form is new here" (line 116), 1.4 says "the form for randomized tests is new here" (line 204), and the description says "deterministic tests throughout". At the commit the description names (`6fbdced1`) that file has a third part on randomized tests: `stein_randomized_converse_nonasymptotic` (for laws `P Q : PMF V` with measurable singletons, a `DiscreteChannel (Fin n → V) Z` and a measurable event `A` of the joint law of input and output: `P`-joint`(A) · (−log Q`-joint`(A)) ≤ n D(P ‖ Q) + log 2`) and `stein_randomized_converse` (the limsup bound `≤ D(P ‖ Q)` for such events with `limsup` of the type I error at most `ε < 1`), with variants for events of the output alone.

What is new in 1.2 and 1.4 is therefore the randomized converse for arbitrary probability measures (that development's randomized results take discrete laws, given as `PMF`), not the randomized form as such. The text that would be right: in the PaperLib bullet, add "and, for discrete laws and tests run through a discrete channel, the same two bounds for randomized tests (`stein_randomized_converse_nonasymptotic`, `stein_randomized_converse`)"; in 1.2 and 1.4, "the randomized form for arbitrary probability measures is new here"; in the description, drop "deterministic tests throughout".

## Previous findings

- N01 of the previous review (the sentences "no Lean declaration" describe the supplier's Lean file rather than its mathematics) — not changed at this head (lines 298, 307, 340, 471, 592, 606). For the range and the skew symmetry it is now C02; for the finite-product form the sentence is true at the pin.
- The previous review had no finding and no small correction.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions: finite divergence without second moment | `P(k) = 4/(k(k+1)(k+2))`, `Q(k) = 2^(−k)` | `Σ P = 1` (partial sum 0.9999995 at 2000 terms); `Σ P(k) k ~ Σ 4/k²` finite; `Σ P(k) k² ~ Σ 4/k = ∞` | true | none |
| 1.1 `steinBeta` and its Checks | `P = (1/2,1/2)`, `Q = (1/4,3/4)`, `n = 0…6`, `ε = 1/2, 1/4`; `ε < 0`; `P = Q` | `ε=1/2`: 1/2, 1/4, 1/4, 5/32, 5/32, 53/512, 53/512; `ε=1/4`: 3/4, 5/8, 7/16, 7/16, 47/128, 161/512, 295/1024; empty class gives 0; `1 − ε` | all README values reproduced | none |
| 1.2 weak converse | same pair, `n = 0…6`; `n = 0`; `D = ∞`, `n = 0` and `n ≥ 1`; `a = 1` | `1/β ≤ 4(4/3)ⁿ` and `(1/β)³ ≤ 16(4/3)^(2n)` hold; `(1−ε)log(1/(1−ε)) ≤ 1/e < log 2`; `0·∞ = 0` side fine; `klBin 1 b = log(1/b)` | true in every case | none |
| 1.3 achievability | `P = (1/2,1/2,0)`, `Q = (0,1/2,1/2)`; `P(k) = 1/(k(k+1))`; `P = Q` | `Pⁿ(Aₙ) = 2^(−n)`, `Qⁿ(Aₙᶜ) = 0`; `Σ 1/(k+1) = ∞` so `D = ∞` with `P ≪ Q`, negative part of `llr` bounded by `dQ/dP − 1`; hypothesis empty | true; truncation step sound | none |
| 1.4 strong converse | same two-point pair, `ε ∈ {1/4,1/2}`, `n = 1…6`, six `γ`; `ε = 1`; `ε < 0`; `P = Q` | `(1−ε) − γβ ≤ Pⁿ(dPⁿ/dQⁿ > γ)` in all 72 cases; always-reject has errors (1, 0); no admissible test; `β = 1−ε ≥ e^(−nE)` eventually | true; `ε < 1` needed | none |
| 1.5 Stein's lemma | `ε = 0`, `ε = 1`; `P = Q`; `n = 6` | exponents 0 and junk 0 against `½ log(4/3) = 0.1438`; `−log(1−ε)/n → 0`; `−(1/6)log(53/512) = 0.378 > 2 · 0.1438` | both bounds on `ε` needed; statement true | none |
| 2.1 Bayes error, range, products, Chernoff coefficient | swapped pair `(1/4,3/4)`, `(3/4,1/4)`; `δ₀, δ₁`; `(1/2,1/2,0)`, `(1/4,1/4,1/2)`; `n = 0`, `H = 0` | `H_(1/2) = √3/2`; `H_s = 0`; `H_s = 2^(s−1)`, infimum 1/2 not attained, endpoints 1; `H₀ = 1 = 0⁰`; `npTest` integrand is `min(p, tq)` | true | none (C02 on the commentary) |
| 2.2 Hellinger bound | swapped pair, equal priors, `n = 0…6`; `π₀ = 0`; `π₀ = ∞` with `π₁ = 0` and with `H = 0` | errors 1/2, 1/4, 1/4, 5/32, 5/32, 53/512, 53/512, each with `Pe² ≤ ¼(3/4)ⁿ`; both sides 0; `min(a,b) ≤ a^s b^(1−s)` with `0·∞ = 0` | true for every measure `π` | none |
| 2.3 Chernoff's theorem | swapped pair `n = 6`; priors `(1/10, 9/10)` on the three-point pair; singular laws; `π₀ = 0`; `π₀ = ∞`; `P = Q`; minimizer at `s* = 0` | `53·64 < 27·512`; errors 1/10 (n ≤ 3), 9/160, 9/320, 9/640, root → 1/2; 0 and 0; 0 against √3/2; 1 against √3/2; root of `min(π₀,π₁)` → 1; `E_R[L] ≤ 0` from `(t^s−1)/s ↓ log t` | true; both hypotheses on `π` needed | none |
| `Suggested.lean`, six theorems | one tactic each (`simp`, `rfl`, `simp` with the definitions unfolded, `infer_instance`) | six "unsolved goals", none closes | no padding | none |
| `Suggested.lean`, copied definitions (C01) | probe importing the two Tau Ceti modules | copy of the test predicate `↔` library's by `Iff.rfl`; copy of the Hellinger integral `=` library's by `rfl` | duplicates of pinned declarations | C01 |
| Prior formalization, PaperLib (C03) | the file at commit `6fbdced1` | deterministic `stein_converse_nonasymptotic`, `stein_converse` as the README says; also `stein_randomized_converse_nonasymptotic`, `stein_randomized_converse` for `PMF` laws | credit incomplete | C03 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | MathematicalStatisticsFoundations §1.3 | yes, on main | yes: `IsStatisticalTest`, measurable with values in `[0, 1]` | also `TauCeti.IsStatisticalTest` at the pin (C01) |
| 1.2 | MathematicalStatisticsNonparametric §1.3 | yes, on main | yes: `klDiv_pi` for `Fin n` families of probability measures, `ofReal_klBin_le_klDiv`, `klBin` | realised in Tau Ceti at the pin (C02) |
| 2.1 | MathematicalStatisticsFoundations §6.2 | yes, on main | yes: `neyman_pearson` for finite measures, `t > 0`, `η ∈ [0, 1]`, with `npSumError`, `npTest` as quoted | realised in Tau Ceti at the pin |
| 2.1 | RenyiDivergenceAndPrivacy §1.1 | yes, on main | yes: definition; *Range* and *Skew symmetry* for probability measures and `0 < α < 1` | Tau Ceti declares all three (C02) |
| 2.1 | RenyiDivergenceAndPrivacy §1.2 | yes, on main | yes: `renyiDiv` is `∞` at Hellinger integral `0` or `∞`, else `ofReal (log H / (α − 1))` | |
| 2.1 | RenyiDivergenceAndPrivacy §2.1 | yes, on main | yes: `tendsto_renyiDiv_nhdsLT_one`, probability measures | used by a Check only |
| 2.1 | RenyiDivergenceAndPrivacy §2.2 | yes, on main | yes: `renyiDiv_le_renyiDiv_of_le`, `0 < α ≤ β`, both `≠ 1` | used by a Check only |
| 2.1 | RenyiDivergenceAndPrivacy §3.1 | yes, on main | yes: `renyiDiv_comp_le` for Markov kernels | |
| 2.1 | RenyiDivergenceAndPrivacy §3.2 | yes, on main | yes: `renyiDiv_prod` and the finite form over `Fin n`, value `0` at `n = 0` | finite form not in Tau Ceti at the pin |
| 2.3 | MathematicalStatisticsFoundations §6.2 | yes, on main | yes, as for 2.1 | |

- Source locators checked against the text: 13 of 13, all in the prepublication version of 16 August 2024 (PolyanskiyWu lines 15078, 15160, 15323, 15340, 15353, 15386, 15536, 15589, 15609, 15647, 15660, 16915–16946), with the printed pages 277, 279, 282, 283, 284, 285–288 and 315 read from the running lines; each supports its statement, and Corollary 16.2 is described correctly (mutual absolute continuity assumed for the section, proofs only under a finite log-moment generating function).
- Library declarations opened at the pin: 36 (Mathlib: `klDiv_ne_top_iff`, `toReal_klDiv_of_measure_eq`, `klDiv_self`, `llr`, `bayesRisk`, `avgRisk`, `Kernel.boolKernel`, `strong_law_ae`, `Measure.infinitePi`, `Measure.infinitePi_map_restrict`, `iIndepFun_infinitePi`, `tendstoInMeasure_of_tendsto_ae`, `Measure.withDensity_rnDeriv_eq`, `Measure.rnDeriv_pos`, `Measure.inv_rnDeriv`, `Measure.rnDeriv_mul_rnDeriv`, `lintegral_tendsto_of_tendsto_of_monotone`, `measurePreserving_piFinSuccAbove`, `MeasurableEquiv.piFinSuccAbove`, `Real.geom_mean_le_arith_mean2_weighted`, `hasDerivAt_integral_of_dominated_loc_of_deriv_le`, `IsCompact.exists_isMinOn`, `IsLocalMin.hasDerivAt_eq_zero`; Tau Ceti: `pi_withDensity`, `Measure.AbsolutelyContinuous.pi`, `klDiv_prod_prod_eq_add` (stated there for finite measures with `μ' univ = ν' univ`; the README's form is its case of probability second factors), and the declarations named in C01 and C02). No pinned declaration states any of the six headline theorems (searched `TauCeti/Statistics`, `TauCeti/InformationTheory`, `TauCeti/Probability`, `TauCeti/MeasureTheory` for the Hellinger integral, the Rényi divergence, `boolKernel` and the test predicate, and Mathlib for Stein and Chernoff).
- Cross-roadmap citations resolved on main: 10 (table above); the three declarations quoted from MathematicalStatisticsNonparametric §§1.1 and 1.4 in the scope paragraph also resolve.
- Automatic checks: all passed. Dependency check: `depcheck: 96 roadmaps, 413 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. Elaboration of `TauCetiRoadmap/HypothesisTestingExponents/Suggested.lean`: six `sorry` warnings, nothing else; the eleven elaborated types were compared with the README statements and agree (no section binder lost).
- Headline theorems: Stein's lemma with its weak converse, achievability and strong converse, the Hellinger bound, Chernoff's theorem; all six are stated in `Suggested.lean`.
- Downstream use: Stein's lemma (the README's first headline), 6 clauses: probability measures on a measurable space → Mathlib; `Pⁿ` → `Measure.pi`; randomized tests → MathematicalStatisticsFoundations §1.3; least type II error → 1.1; divergence → Mathlib `klDiv`; the limit and the infinite case → 1.5 from 1.3, 1.4. Downstream use: Chernoff's theorem (the README's third headline), 5 clauses: Bayes error → Mathlib `bayesRisk`, `Kernel.boolKernel`; zero-one loss → 2.1; finite prior charging both hypotheses → hypotheses of 2.3; Hellinger integral → RenyiDivergenceAndPrivacy §1.1; infimum over `(0, 1)` → 2.1. The README names no consuming roadmap, and its own headlines are its end goal.
- Pull request text: agrees with the head (new roadmap, six theorems, five definitions, three suppliers on main, nothing outside the folder), except the phrase taken up in C03. `metadata.toml` has `topic = "math.ST"` and no `core` key, as a statistics and information-theory roadmap should.
- Filed text: none found.

Overlap check: read RenyiDivergenceAndPrivacy, MathematicalStatisticsFoundations, MathematicalStatisticsNonparametric, ChannelCoding, RefinedMinimaxLowerBounds, LargeDeviations; Hellinger integral and Rényi divergence: RenyiDivergenceAndPrivacy (cited); randomized tests and Neyman–Pearson: MathematicalStatisticsFoundations (cited); testing affinity of one pair, `klDiv_pi`: MathematicalStatisticsNonparametric (cited); error exponents are outside ChannelCoding's scope, and LargeDeviations states Cramér, Sanov and the tail form of Chernoff's bound, not the testing exponents; least type II error, Stein's lemma, Chernoff coefficient and Bayes exponent: this roadmap only.

Source independence: 13 passages compared with 1 source (the 8 sampled locators and 5 further passages: the Tests convention, the routes of 1.3 and 1.4, the closing remark of 2.3, the docstring of 1.3), none shared; largest share PolyanskiyWu, 13 of 13 locators; contents compared with PolyanskiyWu: independent (Layer 1 takes parts of §§14.3–14.5 in another order, Layer 2 one corollary of §16.1).

Research link: Stein's lemma and the Chernoff exponent of the Bayes error are the two asymptotic regimes of binary hypothesis testing in Polyanskiy–Wu 2025, §14.5 and §16.1, where Stein's exponent is the change-of-measure tool for large deviations (Remark 14.3 and after). Rests on the source read here; the README names no later research.

Scope: mainstream mathematics — information theory and statistics; Stein's lemma (Theorem 14.14) and the Chernoff exponent (Corollary 16.2) in Polyanskiy–Wu, *Information Theory*, Cambridge University Press, 2025 (publisher's running line read in the authors' copy). No cited work is the pull request author's. Lowest rung: Mathlib's `klDiv`, `bayesRisk`, strong law.

## Not verifiable

- The description of gokhanmergen/agentic-information-theory in the Prior formalization paragraph (four theorem names, finite type, `P ≪ Q`, base 2): the repository page and the file at commit `8608a93c` both answered "not found"; I looked nowhere else.
- The Stein files of FujiHaruka/information-theory (three theorem names under `InformationTheory/Shannon/Stein/` and `StrongStein.lean`): the directory and the file exist at commit `46d27638`, the statements were not opened. Its `Chernoff/Basic.lean` and `Chernoff/Converse.lean` were read and agree with the README (finite alphabet, full support, interior minimizer assumed in `chernoff_converse`).

## Source issues

- **Misprint** in PolyanskiyWu at the proof of Lemma 14.9, p. 283: the source says, in the last display, that the difference of the two probabilities is "at most, equal" to its restriction to the event above the threshold (both relation signs printed); it should be an equality there, followed by the inequality; affects nothing.

## For the human reviewers

- **Licence.** The cited text is the authors' prepublication copy, which the first author's page offers for personal use only, not for redistribution or derivative works (README, References); the README gives locators and no passage.
- **Licence.** The repository gokhanmergen/agentic-information-theory, credited as Apache-2.0 prior work in the scope section (README lines 496–503), could not be opened; its licence and the four named theorems were not confirmed.
