# Review of ChernoffBoundsForBoundedSums (pull request #4668 at 6e01a89)

**Verdict:** accepted

**Summary.** Accepted: every statement of Layers 1–6 was recomputed on degenerate and boundary instances (`m ≤ 0`, `δ ∈ {0, 1}`, `p, q ∈ {0, 1}`, empty index sets, `r ∈ {0, 1}`, the zero measure without replacement) and none failed; the Lean file elaborates with `sorry` as its only warning and agrees with the README. There are four small corrections (a page number, a scope sentence that predates the vector-space form of 5.1, an open roadmap with the binomial case that is not named, a sharper exponent available in 2.1) and three format notes, none blocking. Two things are left to the humans: the Lean statements run parallel to a public Apache-2.0 formalisation the README credits, and the source cited most (Mitzenmacher–Upfal through course slides) could not be read.

## C01 — Impagliazzo–Kabanets, Theorem 1.1 is on page 3 of the author's copy, not page 2

The Sources lines of 1.2 (line 122) and 4.2 (line 322) give "Theorem 1.1, p. 2". In the author's copy the References name (dated 24 August 2010), page 2 is introduction only and the theorem is stated on the page numbered 3 (ImpagliazzoKabanets line 111, after the page break at line 101). The theorem number and the description (Boolean variables, one common bound `δ`, attributed to Panconesi and Srinivasan) are right. Write "p. 3", or drop the page and keep the theorem number, which also holds for the LNCS pagination.

## C02 — Scope and Conventions still describe 5.1 for real populations

"Owned here" (line 487) says "Hoeffding's comparison theorem for real populations", and the Sampling convention (lines 72–75) fixes "a population is `x : κ → ℝ`" with laws on `ι → ℝ`. Target 5.1 and `integral_sum_sampleWithoutReplacement_le` are stated for `x : κ → E` in a real vector space with measurable points, and the Summary says so. A reader of Scope would conclude the vector case is not owned. In line 487 write "for populations in a real vector space"; in the convention say that a population is `x : κ → E` (with `E = ℝ` from 5.2 on).

## C03 — The open roadmap BallsIntoBinsAndTwoChoices states the binomial case of 2.1 and 3.1 and is not named

The "Open roadmaps" paragraph of Scope names CombinatorialDiscrepancy only. BallsIntoBinsAndTwoChoices 1.1 (`binomial_chernoff`, in its open pull request, README lines 73–76) proves for `B ~ Bin(N, p)`, `μ = Np`: `P(B ≥ t) ≤ (μ/t)^t e^(t−μ)` for `t ≥ μ` and the same bound for `P(B ≤ t)`, `0 ≤ t ≤ μ`, and its Scope says it owns "the Chernoff bounds for Mathlib's binomial law". With `t = (1 ± δ)μ` these are exactly the exact forms of 2.1 and 3.1 applied to the Layer 1 example (a binomial count has both predicates with parameter `np`). The statements differ in carrier (a law on `ℕ` there, any variable with the predicate here), so there is one owner for each; but neither text mentions the other. Add a sentence beside the one on CombinatorialDiscrepancy saying that 1.1 there is the binomial-law form and 2.1/3.1 here the general one.

## C04 — The middle bound of 2.1 can be `exp(-δ²m/(2 + 2δ/3))`, which the credited formalisation proves

2.1 states `exp(-δ²m/(2 + δ))`. The inequality `klFun(1 + δ) ≥ δ²/(2 + 2δ/3)` holds for all `δ ≥ 0` (computed: at `δ = 1/2`, `0.1082 ≥ 0.1071 ≥ 0.1000`; at `δ = 1`, `0.3863 ≥ 0.3750 ≥ 0.3333`; at `δ = 5`, `5.751 ≥ 4.688 ≥ 3.571`), and it implies both the `2 + δ` form and, for `δ ≤ 1`, the `δ²/3` form (`2 + 2δ/3 ≤ 8/3`). PaperLib's `measureReal_sum_ge_one_add_mul_le_exp`, which Scope lists under 2.1, has this exponent (`MultiplicativeChernoff.lean` at the cited commit), so the roadmap as written restates that result with a weaker constant. Nothing stated is false. The roadmap would be stronger with the `2 + 2δ/3` exponent as the simplified form (the `2 + δ` form kept as a corollary if wanted); otherwise say in "Relation to PaperLib" that the exponent here is the weaker textbook one.

## N01 — The "Tau Ceti main" paragraph and "open roadmap" date the text

Scope lines 500–504 report what "Tau Ceti's current main, beyond the pin" proves, and lines 510–513 call CombinatorialDiscrepancy "the open roadmap". Neither can be checked at the pins and both go stale at the next bump. State what the pinned library has, and cite CombinatorialDiscrepancy by name and section only.

## N02 — Mitzenmacher–Upfal is cited by chapter, and the slide numbers belong to one year's course file

2.1, 2.2, 3.1, 3.2 and 6.1 cite "Chapter 4" with slide numbers of the 2025 slides. A reader holding the book cannot find the statement from that. The book's theorem numbers would be the durable locator.

## N03 — The Lean signatures of 5.1 and 5.2 carry `[MeasurableSpace κ] [MeasurableSingletonClass κ]`, which the README does not mention

Tau Ceti's `sampleWithoutReplacement` requires them. One clause in the Sampling convention ("`κ` carries a measurable structure with measurable points") would make prose and signature agree.

## Questions for the author

- 6.1's Source line says Mitzenmacher–Upfal treat "a `{0, 1}` matrix with `r = n`". Is the book's set-balancing theorem not already for a rectangular `n × m` matrix with threshold `√(4m ln n)`? I could not read the book or the slides, so I could not check which the source states.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions: predicates, `t = 0`, monotonicity | `t = 0`; `m' ≥ m` upper, `m' ≤ m` lower; `m < 0` | `mgf S μ 0 = μ.real univ ≤ e⁰ = 1`; `eᵗ−1 ≥ 0` (upper), `≤ 0` (lower); bounds `≥ 1` for `m < 0` | holds | none |
| `klBin` junk values | `(1,0)`, `(q,0)`, `(0,1)`, `(p,p)`, `(0,0)` | `0`; `(1−q)log(1−q) ≤ 0`; `0`; `0`; `0`; body identical to MathematicalStatisticsNonparametric `klBin` | holds | none |
| 1.1 Independent sums | Bernoulli `p`; constant `1/2`; `t < 0`; `s = ∅` | equality `1 + p(eᵗ−1)`; `e^{t/2} ≤ (1+eᵗ)/2`; factors `≥ 1 − pᵢ ≥ 0`; `1 ≤ 1` | holds | none |
| 1.2 Panconesi–Srinivasan condition | `T = ∅`; `T = {i}`; balls `{1,1,0,0}`; `X₁ = X₂` coin | `1 ≤ 1`; `qᵢ ≥ E Xᵢ ≥ 0`; `1/6 ≤ 1/4`; `1/2 > 1/4` (hypothesis fails) | holds | C01 (page) |
| 2.1 Multiplicative upper tail | two coins `m = 1, δ = 1`; `δ = 0`; `m < 0`; `δ = 1/2, 5` | `1/4 ≤ e/4`; all bounds `1`; bounds `≥ 1`; `klFun(1+δ)`: `0.108 ≥ 0.100`, `5.75 ≥ 3.57` | holds | C04 |
| 2.2 Far upper tail | Poisson(1), `R = 6`; `R ≤ 0`; `m ≤ 0 < R`; `e/6` | `1 − (163/60)/e = 0.00059 ≤ 1/64`; `2^{−R} ≥ 1`; `P ≤ e^{−tR} → 0`; `0.453 < 0.5` | holds | none |
| 3.1 Multiplicative lower tail | two coins `δ = 1`; `δ = 0`; `m < 0` | `P(S ≤ 0) = 1/4 ≤ e⁻¹`; bound `1`; bound `≥ 1`; `klFun 0 = 1` | holds | none |
| 3.2 Quadratic lower tail | `δ = 1/2` coins; `δ > 1`, `m > 0`; `m = 0`; `g(1)` | `1/4 ≤ e^{−1/8} = 0.88`; `P ≤ e^{−tc} → 0`; bound `1`; `g(1) = 1/2`, `g' = −log(1−δ) − δ ≥ 0` | holds | none |
| 4.1 Relative-entropy bound | coins `p = 1/2, q = 1`; `p = 0 < q`; `p = q`; `n = 0`; lower `q = 0` | `1/4 = e^{−2 log 2}` (attained); bound `≥ 1`, event null; `1`; `1 ≤ 1`; `(1−p)ⁿ` | holds | none |
| 4.2 Relative entropy, cylinder condition | `X₁ = X₂` coin, `q = 1`; `p = 0` | bound `1/4`, `P = 1/2` (hypothesis fails, as stated); `rᵢ = 0 ⇒ Xᵢ = 0` a.s. | holds | C01 (page) |
| 5.1 Hoeffding's comparison | `(1,1,0)`, size 2, `y²`; `−y²`; `\|ι\| = 2, \|κ\| = 1`, `f = −1`; `k = 0`; Lemma 2 probabilities | `2 ≤ 20/9`; `−2 > −20/9`; `0 > −1` (embedding needed); `f(0) = f(0)`; `1/N` in both cases | holds | C02 |
| 5.2 Without replacement | `(1,1,0,0)`, size 2; `κ = ι = ∅` | `m = 1`, `1/6 ≤ e/4`; `m = 0·(0/0) = 0`, mgf `1 ≤ 1` | holds | N03 |
| 6.1 Set balancing | `r = 0`; `r = 1`; `n = 0, r = 3`; `r = 2, n = 1`; `100 × 100` | event empty, `2/0 = 0`; bound `2`; `1 > 2/3` (so `n ≥ 1` needed); threshold `1.665 > 1`; `42.92 < 43`, `1/50` | holds | none |
| Scope: Bennett gives exact 2.1 for independent sums | `b = 1`, `v = m`, `ε = δm` | `(v/b²) h(bε/v) = m((1+δ)log(1+δ) − δ) = m·klFun(1+δ)` | holds | none |

Downstream use: multiplicative Chernoff for an independent `[0, 1]` sum, `δ ≤ 1` (Summary), 4 clauses: independence and a.e. range on `s` → 1.1 hypotheses; predicate with `m = ∑ pᵢ` → 1.1 second conjunct at `le_rfl`; `δ ∈ [0, 1]` → 2.1; tail `exp(-δ²m/3)` → 2.1 third conjunct. Written and elaborated; no extra hypothesis needed.

Downstream use: lower tail of a sample sum without replacement (Layer 5 example), 4 clauses: population in `[0, 1]` and embedding → 5.2; lower predicate with `m = |ι|(∑x)/|κ|` → 5.2 second conjunct; `δ ≥ 0` → 3.2; measurable points on `κ` → Tau Ceti `sampleWithoutReplacement` (N03). Written and elaborated.

- Source locators checked against the text: 7 (Vershynin Theorem 2.3.1 pp. 18–19 and Exercise 2.3.2; Goemans Theorem 4 (i), (ii), pp. 3–5; Gross–Nesme Section D, Lemma 2, pp. 2–3; Impagliazzo–Kabanets Theorem 1.1, twice); 6 correct, 1 with the wrong page (C01, counted once for its two uses).
- Library declarations opened at the pins: 24 in Mathlib (among them `measure_ge_le_exp_mul_mgf` and `measure_le_le_exp_mul_mgf` in `Probability/Moments/Basic.lean`, `iIndepFun.mgf_sum₀`, `hasSubgaussianMGF_of_mem_Icc`, `HasSubgaussianMGF.measure_sum_ge_le_of_iIndepFun`, `klFun_nonneg`, `Real.le_log_one_add_of_nonneg`) and 8 in Tau Ceti (`PopulationSampling/Finite.lean`, `PopulationSampling/Basic.lean`, `Moments/Bernstein.lean`); all exist with the hypotheses the README states.
- Cross-roadmap citations resolved: 6 (MathematicalStatisticsNonparametric 1.3; EntropyMethodAndProductConcentration 1.2; RandomMatrices 2.3; RandomProjectionsAndSketching 3.1; LargeDeviations; CombinatorialDiscrepancy 1.2 at its open head), all found as described.
- Duplication by object: neither pinned library has a multiplicative Chernoff tail, a binary-relative-entropy tail or a with/without-replacement comparison; no roadmap on main states them.

Overlap check: read FiniteSamplingDiscrepancy, PACBayesBounds, EntropyMethodAndProductConcentration, BallsIntoBinsAndTwoChoices, CombinatorialDiscrepancy; shared: Bennett's inequality (owner EntropyMethodAndProductConcentration, cited), `klBin` (owner MathematicalStatisticsNonparametric, cited), the binomial-law Chernoff bound (owner BallsIntoBinsAndTwoChoices, not named: C03), the sampling laws (Tau Ceti, cited).

- Supplier order: the dependency check prints `depcheck: 45 roadmaps, 191 edges, 0 problem(s)`; the one roadmap supplier is on main.
- Automatic checks: all passed. `Suggested.lean` elaborated with `sorry` as the only warning; all 15 elaborated types compared with the README statements, no binder lost. One-tactic probe (`simp`, `rfl`, `simp` with the three definitions unfolded) closed none of the 12 theorems.
- Pull-request text read against the head: no sentence contradicted (12 theorems, 3 definitions, one Tau Ceti import, new roadmap).

Source independence: 9 passages compared with 4 sources (Goemans, Vershynin, Gross–Nesme, Impagliazzo–Kabanets), none shared beyond formulae; largest share Mitzenmacher–Upfal through Upfal's slides, 6 of 13 locators, whose text and contents could not be read; contents compared with Goemans §§1–4 and Vershynin §2.3: independent.

Research link: Hoeffding (1963) for the relative-entropy bound and the comparison theorem; Panconesi–Srinivasan (1997), as restated by Impagliazzo–Kabanets (2010, Theorem 1.1), for the negative-dependence form; Gross–Nesme (2010) use the comparison for operator Bernstein bounds in low-rank matrix recovery. Rests on the README and on the last two texts as read.

## Not verifiable

- Upfal's slides (1.1, 2.1, 2.2, 3.1, 3.2, 6.1): the sources service did not accept the course URL as an author's page; slide numbers unchecked.
- Mitzenmacher–Upfal, *Probability and Computing*, Chapter 4: no open copy; the publisher's page is in no licence class.
- Hoeffding (1963) and Panconesi–Srinivasan (1997): publisher pages returned HTTP 403; the README cites both without locators and proves 4.1, 5.1 and 5.2 itself.
- The claims about Tau Ceti beyond the pin (Scope, "Tau Ceti main") and about PaperLib files other than `ChernoffKL.lean` and `MultiplicativeChernoff.lean`, cslib-frontier, formal_podc and overfull-lean: not opened.
- Ownership against open pull requests was checked through the roadmap index only for the closest five; the others were searched by keyword.

## Source issues

- **Error** in Goemans at Section 3.2, end of the proof of Theorem 4, p. 6: the source says the lower tail follows from `ln(1−δ) ≥ −δ + δ²/2` on `0 < δ < 1`; it should be `(1−δ) ln(1−δ) ≥ −δ + δ²/2`; affects the proof.
- **Gap** in Gross–Nesme at Section D, proof of Lemma 2, p. 3: the source says a new value has conditional probability `(1 − |D|/|C|)/(|C| − |D|)` directly from the second rule; it should first show that, given the history, the undrawn sample values are uniform in the complement of `D`; affects the proof.

## For the human reviewers

- **Licence.** `measureReal_sum_ge_le_exp_klBin` and its lower-tail twin have the hypotheses, event and mean bound of PaperLib's `…measureReal_sum_ge_le_exp_neg_card_mul_binaryKLDiv` (google-deepmind/formal-papers, `PaperLib/Probability/Concentration/ChernoffKL.lean`, Apache-2.0 per the README), extended to `p ∈ {0, 1}`; README Scope credits it.
- **Licence.** Upfal's Brown CS155 slides (README References) are on a course page the sources service could not classify as an author's page.
- **Not tested.** Mitzenmacher–Upfal Chapter 4, read by the author through those slides, has 6 of 13 locators; neither text nor contents could be read, so wording and arrangement were not compared with it.
- **Scope.** The located sources are a textbook, course slides and lecture notes (Vershynin, Mitzenmacher–Upfal, Goemans); the refereed papers are Hoeffding 1963, Panconesi–Srinivasan 1997, Impagliazzo–Kabanets 2010, and the Gross–Nesme arXiv note.
