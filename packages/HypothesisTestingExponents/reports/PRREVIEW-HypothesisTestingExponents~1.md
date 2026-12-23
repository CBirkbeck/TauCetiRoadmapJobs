# Review of HypothesisTestingExponents (pull request #2993 at d9d5da8)
**Verdict:** needs changes

**Summary.** Changes are needed for one finding, which is about the supplier citations and not about the mathematics: the `*Needs:*` line of 2.1 and the Dependencies paragraph of Layer 2 list RenyiDivergenceAndPrivacy's sections without a section sign, and three of the listed numbers (1.2, 2.1, 2.2) are also sections of this roadmap, so the supplier edges are lost. Every statement, route and Check was recomputed and none was found false; `Suggested.lean` elaborates with `sorry` as its only warning. There are no small corrections and three format notes. The locators into Polyanskiy–Wu could not be checked against the text, which is left to the human reviewers.

## R01 (P2) — The supplier sections of RenyiDivergenceAndPrivacy are listed without a section sign, and three of them carry numbers this roadmap also uses, so the edges to that roadmap are dropped

The project schedules work and builds the merge order from these lines. In the `*Needs:*` line of 2.1 (line 336) the list reads "RenyiDivergenceAndPrivacy 1.1 (definition; range and skew symmetry), 1.2 (`renyiDiv`), 2.1, 2.2, 3.1, 3.2", and the Dependencies paragraph of Layer 2 (line 439) reads "RenyiDivergenceAndPrivacy 1.1, 1.2, 2.1, 2.2, 3.1, 3.2". An id after the first that has no sign of its own is read as possibly this roadmap's, and this roadmap has sections 1.2, 2.1 and 2.2: the content repository's reader drops those three as supplier citations in both places (the sign check of the content repository's tools, run on the README, reports exactly these two lines, with those ids). The need of 2.1 for the Rényi divergence, its limit at order 1 and its monotonicity then appears nowhere in the scheduled graph, and 2.1 reads as needing itself and 2.2, which needs 2.1.

The smallest change is the sign: "RenyiDivergenceAndPrivacy §§1.1 (definition; range and skew symmetry), 1.2 (`renyiDiv`), 2.1, 2.2, 3.1 and 3.2" on line 336 and "RenyiDivergenceAndPrivacy §§1.1, 1.2, 2.1, 2.2, 3.1 and 3.2" on line 439. The single citations on the other `*Needs:*` lines and in the two Dependencies paragraphs would take `§` in the same pass (`MathematicalStatisticsFoundations §1.3`, `§6.2`, `MathematicalStatisticsNonparametric §1.3`); in the Dependencies paragraph of Layer 1 the name `MathematicalStatisticsNonparametric` ends line 254 and its `1.3` opens line 255, where a reader of single lines sees a bare `1.3`, this roadmap's own achievability section, so keep the name and the id on one line there.

## N01 — A docstring line of `Suggested.lean` opens with the word `class`

Line 47 of `Suggested.lean`, inside the docstring of `steinBeta`, begins "class is empty and the value is the junk `0`". Tools that list declarations by the first word of a line read a declaration named `is` there. Reflow the docstring so that no line starts with `class` (for example, break after "the class").

## N02 — The docstring of `hellingerIntegral` cites a source the References do not list

The copied docstring (lines 106–108 of `Suggested.lean`) cites van Erven–Harremoës, Definition 2 and Remark 1; the README's References hold Polyanskiy–Wu only. Either add the entry, or let the docstring cite RenyiDivergenceAndPrivacy §1.1 alone, which carries that locator.

## N03 — The `*Needs:*` line of 1.2 lists a Tau Ceti declaration under Mathlib

Line 131–132 reads "Mathlib `klDiv_self`, `klDiv_ne_top_iff`, `Measure.AbsolutelyContinuous.pi` (Tau Ceti)". The last is Tau Ceti's (`TauCeti/MeasureTheory/Measure/PiWithDensity.lean`); move it beside `klDiv_prod_prod_eq_add` on the same line.

## Verified sound

Adversarial table (P₀ = (1/2, 1/2), Q₀ = (1/4, 3/4); "swapped" = (1/4, 3/4) against (3/4, 1/4)).

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 `steinBeta`, ε = 1/2 | P₀, Q₀, n = 0…6, Neyman–Pearson order | 1/2; 1/4, 1/4, 10/64, 40/256, 106/1024, 424/4096 = README's 1/4, 1/4, 5/32, 5/32, 53/512, 53/512 | agree | none |
| 1.1 `steinBeta`, ε = 1/4 | P₀, Q₀, n = 1…6 | 5/8, 7/16, 28/64, 94/256, 322/1024, 1180/4096 = README's 5/8, 7/16, 7/16, 47/128, 161/512, 295/1024 | agree | none |
| 1.1 degenerate levels | P = Q; ε = 0; ε = 1; ε < 0 | 1 − ε; 1 (full supports); 0; empty class, `sInf ∅ = 0` | agree | none |
| 1.2 weak converse | ε = 1/2: 1/β ≤ 4(4/3)ⁿ; ε = 1/4: (1/β)³ ≤ 16(4/3)^(2n) | n = 6: 9.66 ≤ 22.5; n = 1: 4.096 ≤ 28.4; n = 0: (1−ε)log(1/(1−ε)) ≤ 1/e < log 2 | holds | none |
| 1.2 junk values | D = ∞, n = 0 (`0 * ∞ = 0`); D = ∞, n ≥ 1, β = 0; ε = 0 | right side log 2, left (1−ε)log(1/(1−ε)); right side ∞; klBin(1, b) = log(1/b) ≤ nD | holds | none |
| 1.3 achievability | P not ≪ Q: (1/2,1/2,0), (0,1/2,1/2); P ≪ Q, D = ∞: 1/(k(k+1)) vs 2^(−k); P = Q | Pⁿ(Aₙ) = 2^(−n), Qⁿ(Aₙᶜ) = 0; Σ P(k)k = Σ 1/(k+1) = ∞, negative part of llr integrable (∫ dQ/dP dP ≤ 1); hypothesis empty | holds | none |
| 1.3 route, Markov step | Aₙᶜ = {g > e^(nτ)} | e^(nτ) Qⁿ(Aₙᶜ) ≤ Pⁿ(Aₙᶜ) ≤ 1 | holds | none |
| 1.4 strong converse | ε = 1 (excluded); ε < 0; P = Q | always-reject: errors 1 and 0; no admissible test, vacuous; type II ≥ 1 − ε ≥ e^(−nE) eventually | holds | none |
| 1.4 no second moment | P(k) = 4/(k(k+1)(k+2)), Q(k) = 2^(−k) | Σ P = 4·(1/4) = 1; D ~ Σ 4 log 2/k² < ∞; second moment ~ Σ 4(log 2)²/k = ∞ | as stated | none |
| 1.5 Stein's lemma | ε ∈ {0, 1}; P = Q; n = 6 rate | exponents 0 and junk 0 ≠ ½log(4/3); −log(1−ε)/n → 0; 512·729 = 373248 > 53·4096 = 217088, ratio 0.378/0.144 = 2.6 | agree | none |
| 1.5 infinite case, E < 0 | E' = max(E, 0) | e^(−nE) ≥ 1 ≥ β | holds | none |
| 2.1 Hellinger integral | P = Q; δ₀, δ₁; swapped; (1/2,1/2,0) vs (1/4,1/4,1/2); s = 0 | 1; 0; H_(1/2) = 2√(3/16) = √3/2; 2·2^(−s)·4^(s−1) = 2^(s−1) ↓ 1/2; `0^0 = 1` gives Q(X) = 1 | agree | none |
| 2.1 products via `renyiDiv` | n = 0; H = 0, n ≥ 1; H > 0 | Dirac: 2·(1/2)^s(1/2)^(1−s) = 1 = H⁰; both sides ∞ so Hₙ = 0 = Hⁿ; log Hₙ = n log H | holds | none |
| 2.1 least Bayes error via `npTest` | t = π₁/π₀, η = 0 | where test is 1: p = 0 or tq > p, integrand p = min(p, tq); elsewhere tq ≤ p | holds | none |
| 2.1 C ≤ min(D, D′) | swapped pair | C = ½log(4/3) = 0.144; D = ¼log(1/3) + ¾log 3 = ½log 3 = 0.549 | holds | none |
| 2.2 Hellinger bound | swapped, equal priors, n = 0…6 | Σmin/2: 1/2, 1/4, 8/32, 20/128, 80/512, 212/2048, 848/8192 = README's values; n = 6: 0.0107 ≤ 0.0445; n = 0: 1/4 ≤ 1/4 | holds | none |
| 2.2 extended weights | π₀ = 0; π₀ = ∞, π₁ = 0; π₀ = ∞, π₁ = 1, H = 0, n ≥ 1; same, H > 0 | 0 ≤ 0; risk 0, bound ∞·0 = 0; risk 0 (perfect test), bound 0; bound ∞ | holds | none |
| 2.3 Chernoff's theorem | swapped, n = 6; non-attained pair; singular laws; π₀ = 0; π₀ = ∞ | 53·64 = 3392 < 27·512 = 13824; Pe = min(π₀, π₁2^(−n)), (1/10, 9/10): 1/10 for n < 4; 0 → 0; 0 vs √3/2; Qⁿ(pⁿ > 0) = 1 vs √3/2 | agree | none |
| 2.3 route, s* = 0 | (h(s) − h(0))/s = ∫_S q(t^s − 1)/s, t = p/q | ≥ 0, decreasing in s to ∫_S q log t, bounded by ∫(p − q) at s = 1; so E_R[L] ≤ 0, L integrable | holds | none |
| 2.3 route, tilting | min(e^a, e^b) vs e^(s*a + (1−s*)b − \|b − a\|) | s*a + (1−s*)b ≤ max(a, b) = min(a, b) + \|b − a\| | holds | none |
| R01 lines 336, 439 | the tools' sign check on the README | 2 problems; ids 1.2, 2.1, 2.2 dropped on each line | defect | add `§§` |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | MathematicalStatisticsFoundations 1.3 | yes, on main | yes | `IsStatisticalTest`, identical body; 6.2 constrained form gives the attained infimum |
| 1.2 | MathematicalStatisticsNonparametric 1.3 | yes, on main | yes | `klDiv_pi` (families over `Fin n`), `ofReal_klBin_le_klDiv` (probability measures, measurable set), `klBin` |
| 2.1 | MathematicalStatisticsFoundations 6.2 | yes, on main | yes | `neyman_pearson` for finite measures, `t > 0`, `η ∈ [0, 1]`; `npSumError`, `npTest` as quoted |
| 2.1 | RenyiDivergenceAndPrivacy 1.1 | yes, on main | yes | definition identical; Range and Skew symmetry are items there |
| 2.1 | RenyiDivergenceAndPrivacy 1.2 | yes, on main | yes | `renyiDiv`: ∞ at H ∈ {0, ∞}, else `ofReal (log H / (α − 1))` |
| 2.1 | RenyiDivergenceAndPrivacy 2.1, 2.2 | yes, on main | yes | limit from below; monotone for `0 < α ≤ β`, both ≠ 1 |
| 2.1 | RenyiDivergenceAndPrivacy 3.1, 3.2 | yes, on main | yes | `renyiDiv_comp_le`, `renyiDiv_prod` (`0 < α`, `α ≠ 1`); the finite form is stated in 3.2's prose |
| 2.3 | MathematicalStatisticsFoundations 6.2 | yes, on main | yes | through 2.1 |

- Source locators checked against the text: 0 of 9 citation places (Polyanskiy–Wu unreadable through the sources service; see Not verifiable).
- Library declarations opened at the pin: 27 (Mathlib `klDiv_ne_top_iff` and `toReal_klDiv_of_measure_eq` in `InformationTheory/KullbackLeibler/Basic.lean`, `bayesRisk`, `avgRisk` in `Probability/Decision/Risk/Defs.lean`, `Kernel.boolKernel` in `Probability/Kernel/Basic.lean` with `false ↦ μ`, `strong_law_ae`, `infinitePi_map_restrict`, `iIndepFun_infinitePi`, the Radon–Nikodym lemmas, the parametric-integral and extremum lemmas; Tau Ceti `pi_withDensity`, `AbsolutelyContinuous.pi`, `klDiv_prod_prod_eq_add`); all exist as described. Neither pin has a Hellinger integral, a Chernoff coefficient, a least type II error or Stein's lemma.
- Cross-roadmap citations resolved: 8 rows above, all on main.
- Dependency check: `depcheck: 91 roadmaps, 372 edges, 0 problem(s)`; no UPWARD or CYCLE line. The section check is unavailable in this checkout and was not run.
- Elaboration: `lake env lean` on `Suggested.lean`, six `sorry` warnings and nothing else. One-tactic probe (`simp`, `rfl`, `infer_instance`, `le_top`, `bot_le`) closes none of the six theorems. The 12 elaborated signatures were compared with the README statements: same hypotheses (`Ico 0 1` in 1.2, `Ioo 0 1` in 1.5, `ε < 1` in 1.4, `E : ℝ≥0`, finite prior with both weights nonzero in 2.3, any prior in 2.2).
- Headline theorems: 1.2–1.5, 2.2, 2.3; all statable and stated; nothing is padding.
- Downstream use: Stein's lemma, 5 clauses: randomized tests → 1.1 (MathematicalStatisticsFoundations 1.3); product laws → Mathlib `Measure.pi`; least type II error → 1.1 `steinBeta`; divergence → Mathlib `klDiv`; limit and infinite case → 1.5 from 1.3, 1.4. Chernoff's theorem, 4 clauses: Bayes error → Mathlib `bayesRisk`, `Kernel.boolKernel`, `testLoss` (2.1); prior finite and charging both → hypotheses of 2.3; coefficient → 2.1 `chernoffCoefficient` over RenyiDivergenceAndPrivacy 1.1; n-th root limit → 2.3 from 2.1, 2.2. The README names no consuming roadmap; its headlines are its own results.
- Filed text: none found.

Overlap check: read RenyiDivergenceAndPrivacy, MathematicalStatisticsFoundations, MathematicalStatisticsNonparametric, ChannelCoding (main), RefinedMinimaxLowerBounds, EntropyAndSourceCoding (open); nothing shared. The Hellinger integral is RenyiDivergenceAndPrivacy's, the tests and Neyman–Pearson lemma MathematicalStatisticsFoundations', the testing affinity MathematicalStatisticsNonparametric's, each cited; ChannelCoding places error exponents outside its scope; no roadmap states Stein's lemma or Chernoff's theorem.

Source independence: 0 passages compared with 1 source (the text could not be read); largest share Polyanskiy–Wu, all 9 citation places; contents not compared with Polyanskiy–Wu.

Research link: Stein's lemma and Chernoff's theorem are the two asymptotic regimes of binary hypothesis testing as treated in Polyanskiy–Wu, *Information Theory* (2025), Chapters 14 and 16, by the README's own citations; the text was not read. The README names no consuming roadmap.

Scope: mainstream mathematics — information theory and statistics; headline targets cited to Polyanskiy–Wu, *Information Theory: From Coding to Learning*, Cambridge University Press (Crossref record of doi 10.1017/9781108966351: publisher and print date 2024-12-31 verified). No cited manuscript or repository is the pull request author's. Lowest rung: Mathlib's `klDiv`, `bayesRisk`, strong law.

## Filed text

Filed text: none found.

## Not verifiable

- Every Polyanskiy–Wu locator (Theorems 14.3, 14.8, 14.10, 14.14, Lemma 14.9, Corollary 14.12, Definition 14.13, (14.1), (14.18), §14.4, Corollary 16.2, with their pages): the sources service refused the prepublication PDF on the first author's MIT page (the address names no author) and the DOI's landing page (host in no licence class); no other place was tried.
- The comparison of wording and of arrangement with Polyanskiy–Wu, for the same reason.
- The section check: unavailable in this checkout.

## Source issues

- none

## For the human reviewers

- Not tested: Polyanskiy–Wu carries every locator of the README and could not be read through the sources service, so the locators, the wording and the arrangement (Layers 1 and 2 against its Chapters 14 and 16) were not compared.
- Licence: the README cites the authors' prepublication PDF of a Cambridge University Press book, on the first author's MIT page, "free to view and download for personal use" (README References).
- Reuse: an open roadmap (EntropyAndSourceCoding) names a public Lean development, gokhanmergen/agentic-information-theory, as proving a strong converse of Stein's lemma; `Suggested.lean` was not compared with it. The description says no outside formalization was used.
