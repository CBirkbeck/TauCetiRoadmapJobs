# Review of ArithmeticDirichletSeriesPartII (pull request #6696 at 7ef63cc)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `9fa97cc`, where it was accepted, so this round reads the pull request's title and description against the head. Both corrections the previous review made to the description are repaired: it no longer names `hasLaplace_landau`, it says the pinned Tau Ceti proves §0.1b and §4.1a, and it has a paragraph on PositivityOfDirichletSeriesWithKernels §§6.3 and 6.9 (c). Every sentence of the description about this roadmap agrees with the head. Accepted, with two small corrections (one line the description leaves out, one carried remark on untouched text) and three carried format notes, none blocking; nothing is left for the human reviewers to decide.

## C01 — The description does not mention the corrected library name in §2.2a

The description's account of this roadmap is its two new sections, yet the diff against `main` also changes §2.2a (step 1 of the proof sketch and its *Needs* line) and the *From Tau Ceti* contract: Abel's inequality is now cited as `TauCeti.sum_range_smul_le_sum_range_smul` in place of `TauCeti.sum_range_mul_le_sum_range_mul`. The new name is the one the pinned Tau Ceti declares (`TauCeti/Algebra/Order/BigOperators/Sum/ByParts.lean`); the old one is declared nowhere at the pin. A reader who meets these hunks cannot tell from the description that they are intended.

A clause in the "Alongside" paragraph would cover it, for example: "ArithmeticDirichletSeriesPartII §2.2a and its Tau Ceti contract cite Abel's inequality under its name at the pin, `TauCeti.sum_range_smul_le_sum_range_smul`."

## C02 — Untouched text: Layers 0, 1, 4 and 5 name no Tau Ceti declaration, although the pin realises several of their items

Carried from the previous review, for a separate pull request. Only §0.1b and §4.1a carry an *In Tau Ceti:* line. At the pin, `TauCeti.HasLaplace` (`TauCeti/Analysis/LaplaceTransform/Basic.lean`) realises §0.1; `PoleBoundary`, `squaredSinc` with `squaredSinc_mass`, `delangeWeight`, and `dyadicWeight` with `not_tendsto_summatory_dyadicWeight_div` (`TauCeti/NumberTheory/LSeries/HigherPole/`) realise parts of §§0.2, 1.1, 1.2 and 5.2; `TauCeti.hasLaplace_logSummatory_ofReal`, `TauCeti.logSummatory_nonneg` and `TauCeti.logSummatory_mono` (`SummatoryMellin.lean`) realise §4.1. Each item would keep its statement and gain an *In Tau Ceti:* line, and the restatements with `sorry` of what the pin proves would leave `Suggested.lean`.

## N01 — Untouched text: the headings *From Mathlib (pinned 1b1ccf4b)* and *From Tau Ceti (pinned 2fd255d9)* name older pins than the folder builds against

The folder builds against Mathlib `9a422c5b` and Tau Ceti `f98bd9c`. Update the two hashes, or drop them.

## N02 — Untouched text: three locators are line numbers a reader cannot use

The Scope and the Tau Ceti contract cite `SharpCutoff.lean`, "line 125" (lines 1422 and 1559), which moves with the next commit of the library; §0.1 (lines 147–148), the Osele reference (lines 1662–1663) and the docstring of `HasLaplace` in `Suggested.lean` (line 53) carry "osele-laplace line …", a place in a private text extraction. The declaration names and files are enough.

## N03 — §0.1b and §4.1a are also added by #3027

The second of the two pull requests to merge renumbers its addition and its citations; the description says that #3027 drops these files once this part is on `main`.

## Previous findings

The previous report (of `9fa97cc`) had no finding; its small corrections and format notes are accounted for here.

- C01 (description named `hasLaplace_landau`) — repaired: "The pinned Tau Ceti proves both; the sections state them, name the declarations that prove them, and add no declaration to `Suggested.lean`."
- C02 (description silent on PositivityOfDirichletSeriesWithKernels §§6.3, 6.9 (c)) — repaired: the paragraph "Two statements on `main` that this part states a second time" says so, and `main` and the head of #3027 bear it out.
- C03 (untouched layers name no declaration) — not repaired (untouched): carried as C02.
- N01 (pin hashes in two headings) — not repaired (untouched): carried as N01.
- N02 (line-number locators) — not repaired (untouched): carried as N02.
- N03 (two adders of §0.1b and §4.1a) — stands: carried as N03.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
| --- | --- | --- | --- |
| §0.1b Landau's theorem (cited by the description) | `g = e^(−2u)`, `A = 0`, `H = 1/(s+2)`, `r = 1` | `A′ = −1/2`: `∫₀^∞ e^(u/2) e^(−2u) du = 2/3 < ∞`; value `1/(s+2) = F` on `Re s > 0` | holds |
| §0.1b at a true singularity | `g = e^u`, `A = 1` | `F = 1/(s−1)`; no `H` analytic on a disc about `1` agrees with it on the right half | hypothesis unsatisfiable, as it must be |
| §4.1a first identity (cited by the description) | `c 1 = −1`, others `0`, `s = 2` | `∫₀^∞ −e^(−2t) dt = −1/2`; `F(2)/2 = −1/2` | holds |
| §4.1a second identity | `c 2 = 1`, others `0`, `s = 1` | `∫₂^∞ y^(−2) dy = 1/2`; `F(1)/1 = 2^(−1) = 1/2` | holds |
| Description: "derived from its §4.1 by linearity" | §4.1a proof sketch at the head | `c = c₁ − c₂ + i(c₃ − c₄)`, each `c_j ≥ 0` and `≤ |c|`; §4.1 on each, then additivity | description agrees |
| Description: Positivity §6.3 and §6.9 (c) on `main` | PositivityOfDirichletSeriesWithKernels README on `main` | §6.3 states Landau's theorem for `HasLaplace` with `F₁` on `B(a, r)`; §6.9 (c) real `c`, value `F(s)/s`, from §4.1 with `c⁺`, `c⁻` | description agrees |

Rows for the untouched statements stand as in the previous review, of `9fa97cc`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §0.1b and Layer 0 Dependencies | Completed/ArithmeticDirichletSeries §8.1 | yes, on `main` (bold label 8.1) | yes: Landau's theorem for Dirichlet series with nonnegative coefficients | a comparison, not a need; no section changed this round |

- **Change since `9fa97cc`:** none in the folder; the pull request's only change since is to return `TauCetiRoadmap/ZerosOfLFunctions/` to its state on `main`, so nothing is changed outside the pull request's five listed folders.
- **Description against the head:** 9 files changed (as stated); 2 headings added (§0.1b, §4.1a), none removed; no Lean declaration added or removed (two docstring lines); no layer removed or retitled against `2eed295`.
- **Tau Ceti declarations opened at the pin (`f98bd9c`):** the two Landau theorems (`Analysis/LaplaceTransform/Landau.lean`), `hasLaplace_comp_exp_iff` (`Mellin.lean`), `differentiableOn_of_hasLaplace_re_gt` (`Basic.lean`), five declarations of `NumberTheory/LSeries/SummatoryMellin.lean`, `LSeries.landau` (`Landau/Basic.lean`), `sum_range_smul_le_sum_range_smul` (`ByParts.lean`); `sum_range_mul_le_sum_range_mul` is absent.
- **Cross-roadmap citations resolved:** Completed §8.1; PositivityOfDirichletSeriesWithKernels §§6.3, 6.9 (c) on `main`, and at the head of #3027, where §6.3 cites §0.1b and §6.9 cites §4.1a.
- **Source locators:** none rechecked (no changed passage; the seeded sample falls in untouched text, read by the previous review).
- **Automatic checks and elaboration:** all checks passed. `Suggested.lean` elaborates at the pins with 19 `sorry` warnings and nothing else; no `set_option`.
- **Dependency check:** `depcheck: 42 roadmaps, 150 edges, 0 problem(s)`; no upward line and no cycle.
- **Overlap check:** read AnalyticNumberTheoryPartIII, PositivityOfDirichletSeriesWithKernels, ProbabilisticAndMetricNumberTheoryPartII; the shared objects are Landau's theorem for Laplace transforms (Positivity §6.3 = §0.1b) and the real case of §4.1a inside Positivity §6.9 (c); both are proved in Tau Ceti, are open targets of neither roadmap, and the description now states the double statement on `main`.

Source independence: changed passages only; no passage of the folder changed since `9fa97cc`, so none was compared this round (the previous review compared 6 passages with 3 sources, none shared; largest share in those passages landau1905, 4 of 5 locators); arrangement not compared (no layer added, removed or reordered).

Research link: Delange's Tauberian theorem for poles of integer order (Delange 1954) underlies counts with higher-order poles such as Wood 2019 and Gamburd–Magee–Ronan 2019; §0.1b is Landau's 1905 theorem, which Montgomery–Vaughan 2007 apply to one-sided bounds for prime sums. Rests on the README's sources and on landau1905, read by the previous review.

## Not verifiable

- Montgomery–Vaughan (2007), chapter 15, Lemma 15.1 (§0.1b): no legal open copy; cited by its locator alone. Landau (1905) supports the statement independently.
- The description's statements about the other four folders and about the files of #3027 other than PositivityOfDirichletSeriesWithKernels and this roadmap: outside this folder's review.

## Source issues

- none

## For the human reviewers

- none
