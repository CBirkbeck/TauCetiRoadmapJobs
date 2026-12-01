# Review of MarkovRandomFieldsAndAutoModels (pull request #3228 at 05c992c)

**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the previous review of `05c992c`, and this round read the pull request's title and description against that head. The one small correction of the previous review (the description's phrase on the site sets of the GibbsMeasure repository) is repaired, and every other sentence of the description agrees with the head. There is no finding, no small correction and no format note. The source locators remain unverified (no source could be read legally), which is left to the human reviewers.

## Previous findings

The previous report had no finding (R); its one remark is accounted for here.

- C01 (previous) — repaired: the description now reads "related to §§2.1–2.2, for specifications on an arbitrary, possibly infinite, set of sites, countable for the uniqueness", as the README does (Prior formalization, lines 928–929).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 6.4 Doeblin's bound `tvToStationary_le_of_minorization` (the description's "Doeblin's bound", "§6.4's bound"), `N = 1` | two-state kernel, rows `(0.7, 0.3)`, `(0.2, 0.8)`; `π = (0.4, 0.6)`, second eigenvalue `0.5` | ratios `κ(x,y)/π(y)`: `1.75, 0.5, 0.5, 1.33`, so `ε = 0.5`; `d(n) = 0.6 · 0.5ⁿ`; `d(1) = 0.3 ≤ 0.5`, `d(3) = 0.075 ≤ 0.125` | holds | none |
| the same, `N = 2`, `n = 3` | the same kernel; `κ²` rows `(0.55, 0.45)`, `(0.3, 0.7)` | ratios `1.375, 0.75, 0.75, 1.167`, so `ε = 0.75`; bound `0.25^⌊3/2⌋ = 0.25`; `d(3) = 0.075` | holds | none |
| the same, `N = 0` and `ε > 1` | `κ⁰ = id`; sum of the hypothesis over `y` | `y ≠ x` gives `ε π{y} ≤ 0`, so `ε ≤ 0`, bound `(1 − ε)⁰ = 1 ≥ d(n)`; summing over `y` gives `ε ≤ 1` always | no junk case: the README's remark on `N = 0`, `ε > 1` is right | none |

The rows for the untouched statements stand as in the previous review, of `05c992c`.

- Source locators checked against the text: 0; the folder did not change, and the roadmap's eight references could not be read legally at the earlier reviews and were not asked for again. The seeded sample falls in no changed passage.
- Library declarations opened at the pin: 1, `tvDist` (`Mathlib/MeasureTheory/Measure/TotalVariation/Defs.lean`, line 62), for the normalisation `tvDist / 2` of the row above; pins confirmed as Mathlib `1b1ccf4` and Tau Ceti `2fd255d`, as the description says.
- Cross-roadmap citations resolved on main (`b8a3244`): GraphicalModelsAndConditionalIndependence 1.1, 2.2, 2.3, 2.4, 3.1, 3.2, 3.3; MarkovChainMixing 1.2, 6.1; HiddenMarkovModels 6.1 (a comparison, not a supplier); all present under those numbers. No cited id is dropped or defined only by an open revision.
- Elaboration of `TauCetiRoadmap/MarkovRandomFieldsAndAutoModels/Suggested.lean` at the pins: 37 `sorry` warnings, no error, no other warning; 37 theorems and 21 definitions, no `set_option`, imports `Mathlib` and the three Tau Ceti Gaussian modules the description names. The file is unchanged, so `#check @name` and the padding probes were not repeated.
- Automatic checks: all pass at this head. Dependency check output: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`.
- Nothing changed outside the roadmap folder.
- Pull-request text, read sentence by sentence against the head: a new roadmap (not on main); the six layers as summarised; suppliers on main with the sections above and where each is consumed (§1.2, §2.2, §6.3, §6.4); the Mathlib and Tau Ceti names, all in the supplier contracts; "Suppliers, open PRs: none"; 37 Lean-named headlines and 37 `sorry`; the three cited repositories with the commits and descriptions the README gives. No sentence is contradicted and no change is left unstated.

Overlap check: read FiniteGibbsPointProcesses, RestrictedBoltzmannMachines, GlauberDynamicsOfTheIsingModel, SimulatedAnnealing, SecondOrderRandomFields (open), GraphicalModelsAndConditionalIndependence, SecondOrderRandomFields, GibbsMeasuresAndTheIsingModel, MarkovChainMixing (main), by the scope comparison of the earlier reviews, nothing in the folder having changed; the finite Hammersley–Clifford theorem and Moussouris' law: GraphicalModelsAndConditionalIndependence (cited); the Glauber kernel and the distances `d`, `d̄`: MarkovChainMixing (cited); contraction under a minorization: HiddenMarkovModels 6.1 on main (cited); nothing else shared.

Source independence: changed passages only; no passage changed, so 0 passages compared with 0 sources (none of the eight references could be read legally); largest share Gaetan–Guyon, 23 of 80 locators, then Besag 21 and van Lieshout 16; contents not compared with any source; no layer added, removed or reordered.

Research link: Layers 1–3 and 5 state the conditional-specification theory of Besag (1974): Brook's lemma, the Hammersley–Clifford theorem, auto-models and coding; Layer 4 the Gaussian autoregressions of Rue–Held (2005); Layer 6 the Gibbs sampler of Winkler (2003). Rests on the README's references only; no source text was read.

## Not verifiable

- The source locators of the roadmap (van Lieshout, Besag, Gaetan–Guyon, Cressie, Winkler, Rue–Held, the Handbook, Spodarev): unchanged; the texts resolved only to paywalled pages at the first review and were not requested again.
- The description's account of what lean-MSSS proves (commit 6826ba2): it agrees with the README's "Prior formalization", but that repository was not opened.
- The Georgii equation numbers (2.30), (2.32), (2.35)(a) of "Prior formalization" against Georgii's book: the book was not read; unchanged.

## Source issues

- none

## For the human reviewers

- **Not tested.** Gaetan–Guyon (2010) has the largest share of locators (23 of 80), then Besag (1974) with 21; neither text nor table of contents could be read, so wording and arrangement were not checked against them.
- **Licence.** `Suggested.lean` shares declaration names (`brook_factorization`, `exists_autoModel`, `isMarkovRandomField_iff_factorization`, and others) with lean-MSSS, `MSSS/Lattice/MarkovField.lean`, commit 6826ba2, which README "Prior formalization" names as Apache-2.0 and by the roadmap's author; I did not open that repository.
- **Licence.** README "Prior formalization" also cites or4nge19/GibbsMeasure (5700da9) and or4nge19/MCMC (581afc0), both Apache-2.0 on GitHub; `Suggested.lean` shares no declaration name with the files the earlier review opened.
