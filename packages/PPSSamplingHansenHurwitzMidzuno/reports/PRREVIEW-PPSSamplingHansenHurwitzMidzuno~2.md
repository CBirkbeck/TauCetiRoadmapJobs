# Review of PPSSamplingHansenHurwitzMidzuno (pull request #4388 at c1f429a)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the six lines changed since `f65d07f` (the adaptation to the new pins): the new import and the two sentences about Tau Ceti are correct at the pinned Tau Ceti, `Suggested.lean` elaborates with `sorry` as the only warning, and no statement changed. Two small corrections and three format notes are carried or new, none blocking. The one cited source ([SH7]) still could not be read from a legal place; that, the scope and the definitions shared with an outside library remain for the human reviewers.

## C01 — `MeasureTheory.integral_fintype` is not in the file the supplier contract names

In "From Mathlib" (README line 562) the contract places `MeasureTheory.integral_fintype` in `Mathlib/MeasureTheory/Integral/Bochner/Basic.lean`. At the pinned Mathlib it is in `Mathlib/MeasureTheory/Integral/Bochner/SumMeasure.lean` (`theorem integral_fintype [Fintype X] (hf : Integrable f μ)`), so a reader who opens the named file does not find it. Replace the file name; the statement quoted for it is right. (Unchanged since the previous review.)

## C02 — Part 1 of 5.3 does not use `1 ≤ n ≤ N`

In 5.3 (README line 426; `sygEstimator_midzunoDesign`) nonnegativity of the Sen–Yates–Grundy estimator is stated under `1 ≤ n ≤ N`, but it holds for every `n`: for `n = 0`, `midzunoDesign p 0 = midzunoDesign p 1` (natural subtraction); for `n > N` every set `{t | |t| = n − 1, i ∉ t}` is empty, the design is the zero measure, every `πᵢ`, `πᵢⱼ` is `0` and the estimator is `0`. Only part 2 needs the bounds. Either say in one clause that part 1 holds for every `n`, or note that the bounds are there for part 2. (Unchanged since the previous review.)

## N01 — The Check of 1.1 on simple random sampling could now name the pinned Tau Ceti declarations

The repaired Scope sentence (README line 539) is true at the pin: `TauCeti/Probability/Distributions/Uniform/Finite/Inclusion.lean` has `TauCeti.Probability.uniformOn_powersetCard_mem` (`n / s.card`) and `TauCeti.Probability.uniformOn_powersetCard_pair` (`n(n−1)/(s.card (s.card − 1))`), the values the Check of 1.1 (lines 96–98) quotes from MathematicalStatisticsFoundations 9.5. Naming them there, or under "From Tau Ceti", would give the implementer the lemma that proves the Check.

## N02 — Only lecture notes are cited for results that have primary papers

All page locators go to [SH7]; a second, published locator for each headline (the original paper or a standard monograph) would help a reader who holds the journal literature. None is required by a stated result, since each route is written out. (Unchanged.)

## N03 — One docstring line of `Suggested.lean` is 120 characters

Line 130 (the docstring of `moments_hansenHurwitz`) exceeds the 100-character limit; break it. (Unchanged.)

## Previous findings

- The previous report (of `f65d07f`) had no finding (no R01): nothing to repair. Its remarks: C01 — not repaired (line 562 still names `Bochner/Basic.lean`); C02 — not repaired (line 426 unchanged); N01 — repaired ("Tau Ceti at the pin has the inclusion probabilities of uniform samples", true at the pin); N02, N03 — not repaired. Each is written again above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 2.1 `moments_hansenHurwitz` (rests on the re-imported `categoricalMeasure`) | `n = 1`, `p = (¼, ¾)`, `y = (1, 1)`, with `integral_categoricalMeasure` as at the pin (`∑ᵢ pᵢ • g i`) | Estimator values `4`, `4/3`; mean `¼·4 + ¾·4/3 = 2 = Y`; `E[t²] − Y² = 16/3 − 4 = 4/3`; formula `¼·2² + ¾·(2/3)² = 4/3` | true | none |
| Scope sentence on Tau Ceti's uniform inclusion probabilities, against the Check of 1.1 | `N = 5, n = 3`; `N = 2, n = 1` in `uniformOn_powersetCard_mem`, `_pair`, `_subset_eq_choose_div` | `3/5`, `3·2/(5·4) = 3/10 = C(3,2)/C(5,2)`; `1/2`, `1·0/(2·1) = 0`: equal to README `n/N`, `n(n−1)/(N(N−1))` | true | N01 |
| Copied definitions `popMean`, `sampleMean`, `ratioEstimator` | bodies against RatioAndRegressionEstimators at its open head | identical bodies (Conventions; 3.1) | agree | none |

The rows for the untouched statements stand as in the previous review, of `f65d07f`.

- Changed passages checked: 3 (the import line; README line 539; README line 590). `TauCeti/Probability/Distributions/Categorical/Basic.lean` at the pin declares `categoricalMeasure (p : StdSimplex NNReal I)`, the instance `isProbabilityMeasure_categoricalMeasure` and `integral_categoricalMeasure` (under `[MeasurableSingletonClass I]`), as the contract says.
- Library declarations opened at the pin: 7 Tau Ceti (the three above; `uniformOn_powersetCard_subset`, `_subset_eq_choose_div`, `_mem`, `_pair` in `Uniform/Finite/Inclusion.lean`), 1 Mathlib (`integral_fintype`, `Bochner/SumMeasure.lean`); the other Mathlib names of the contract were located by name at the new pin (`Integrable.of_finite`, `sum_measureReal_singleton`, `variance_eq_sub`, `MemLp.of_discrete`, `Measure.map_dirac`, `integral_condVar_add_variance_condExp`, `isProbabilityMeasure_uniformOn`, `uniformOn_apply_finset`, `Fin.prod_univ_castSucc`, `Finset.card_powersetCard`, `StdSimplex`).
- "Nothing on unequal-probability designs": a case-insensitive search of the pinned Tau Ceti for Horvitz, Hansen–Hurwitz, Midzuno, Des Raj, Murthy, Yates–Grundy, `inclusionProb`, "proportional to size" returns no file.
- Source locators checked against the text: 0 (see Not verifiable); the diff changes no locator.
- Cross-roadmap citations resolved: 2 (RatioAndRegressionEstimators Conventions and 3.1 at its open head; its scope still lists the Midzuno–Sen design as not treated; MathematicalStatisticsFoundations is on main).
- Dependency check: `depcheck: 34 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line. The pull request changes nothing outside the roadmap folder against its merge base (three files, 938 insertions, all in the folder).
- Automatic checks: all passed. Elaboration of `Suggested.lean` at this head: 13 `sorry` warnings, nothing else.
- Pull request text read against this head: no sentence contradicted; the six-line pin adaptation changes nothing the title or description describes.

Overlap check: read RatioAndRegressionEstimators, ClusterAndSystematicSampling, MathematicalStatisticsFoundations; simple random sampling and its inclusion probabilities: MathematicalStatisticsFoundations 9.5 (cited, used only in a Check; the pinned Tau Ceti now proves them); `popMean`, `sampleMean`, `ratioEstimator`: RatioAndRegressionEstimators (cited); unequal-probability designs, the Horvitz–Thompson and Sen–Yates–Grundy estimators: this roadmap alone. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only: 3 changed passages, none a statement from a source (a file path, an import, a sentence about the library), so 0 passages compared with 1 source; largest share SH7, all page locators; the text and contents of SH7 could not be read; arrangement not compared again (no layer added, removed or reordered).

Research link: classical design-based survey sampling: the estimators of Horvitz–Thompson, Hansen–Hurwitz, Des Raj and Murthy, the Midzuno–Sen design and the Sen–Yates–Grundy variance estimator, as the README names them (it gives no years and no later research that uses them). Rests on the README alone; scope flagged to the human reviewers.

## Not verifiable

- The sampled locators (1.1–1.3, 2.1, 3.1–3.3, 4.1, 4.2, 5.1–5.4) into SH7, pp. 6–31: as in the previous review, the text could not be read from a legal place; none falls in a changed passage.
- The outside formalisations credited in Scope were not opened; untouched by the change.

## Source issues

- none

## For the human reviewers

- **Scope.** The only source is a set of lecture notes (SH7, a course chapter on an institutional page); no refereed source is cited. The subject is classical textbook survey-sampling theory; the README names no later theory or current research that uses the headline results.
- **Licence.** SH7's host is in no licence class known to the sources service, and the URL was not accepted as an author's own page; whether the notes may be read and cited from there is undecided.
- **Licence.** The README (Scope, lines 516–520) says `inclusionProb`, `pairInclusionProb` and `horvitzThompson` of `Suggested.lean` have the same bodies as `CKSD.inclusionProb`, `CKSD.jointInclusionProb`, `CKSD.horvitzThompson` in bjbraams/lean-CKSD, `CKSD/LinearModels/SurveySampling.lean` (stated Apache-2.0).
- **Not tested.** SH7 carries every locator and its text and table of contents were not read: wording and arrangement were not compared. By the page ranges the pull request gives, Layers 2, 3, 4 follow the notes' order (pp. 6–8, 9–17, 18–24); Layer 1 (pp. 24–29) is moved first.
