# Review of MarkovRandomFieldsAndAutoModels (pull request #3228 at c847633)

**Verdict:** accepted

**Summary.** Accepted: this incremental re-review of the 26 lines changed since `fbfc754` finds the one finding and the one format note of the previous review repaired, and the new paragraph on two further public formalizations accurate against those repositories at the commits it names, except for two descriptions of them. There is one small correction and one format note, neither blocking. The source locators remain unverified (no source could be read legally), which is left to the human reviewers.

## C01 — The two-block Gibbs sampler of the MCMC repository is not "stated there with `sorry`": its definitions are complete and its theorems are commented out

The last sentence of "Prior formalization" (README line 936–937) says that the two-block Gibbs sampler of `MCMC/Finite/Gibbs.lean` "is stated there with `sorry`". At commit 581afc0 that file defines the marginal, the conditional law and the kernel updating the first of two components with real bodies (lines 30–54), and every theorem about them (stochasticity, the Metropolis–Hastings comparison) stands inside a comment block marked as to do (lines 56–67, 72–106), where the 22 occurrences of `sorry` are. A reader who takes the sentence literally expects compiled statements to port and finds none.

The smallest change: "…is not the single-site sampler of Layer 6; the file defines the kernel and proves nothing about it."

## N01 — "an infinite set of sites" understates the GibbsMeasure theorems

In the same section (line 928–929) the results of `GibbsMeasure/Potential/GibbsRepresentation.lean` are said to be "for specifications on an infinite set of sites rather than for a finite density". At commit 5700da9 the site type there is an arbitrary type (`variable {S E : Type*} [DecidableEq S]`, line 59; `Countable S` for the uniqueness statements, line 1156), finite ones included. "On an arbitrary, possibly infinite, set of sites" would be exact.

## Previous findings

- R01 — repaired: "the law of 2.1's Check, with `V_{12}(1,1) = log (2/3)`, is not" (2.2, line 364–365); it agrees with the Check of 2.1, `log (0.4 · 0.1 / (0.3 · 0.2)) = −0.405465`.
- N01 — repaired: "No other roadmap consumes this one. Its natural consumers are two bodies of mathematics outside it" (line 748).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.2 negative control (cites 2.1's Check) | the law `.1, .2, .3, .4` of 2.1's Check | README: `log (2/3)`; computed `log (0.04/0.06) = −0.4054651`; nonzero, so not a product law | true; agrees with 2.1 | none |
| 6.4 `tvToStationary_le_of_minorization` as the case `ν = π` of the cited external bound | law of 6.2's Check, sweep `[1, 2]`, `N = 1`; `ε ≤ 0`; `N = 0` | `ε = min κ(x,y)/π(y) = 0.5`; `d(1) = 0.25 ≤ 0.5`; `d(5) = 1.929 · 10⁻⁴ ≤ 0.03125`; external bound `(1 − α)^(n / m)`, natural division, same exponent | true; the comparison holds for `0 ≤ ε`, the rest is trivial | none |
| "Prior formalization", GibbsMeasure sentence | the four names at 5700da9 | `gasPotential_eq_neg_mobius` l. 735, `eq_of_isGasPotential_…` l. 1170, `exists_unique_isGasPotential_…` l. 1204, `gasPotential_eq_zero_of_not_isClique` l. 2384; 0 `sorry` in the file | names, locators (2.30), (2.32), (2.35)(a) as described | N01 |
| "Prior formalization", MCMC sentence | the two names and the Gibbs file at 581afc0 | `existsUnique_invariant_of_forall_smul_le_pow` l. 152 (needs `0 < α`), `abs_measureReal_comp_pow_sub_le_of_forall_smul_le_pow` l. 175; 0 `sorry` in `Doeblin.lean`; 22 in `Gibbs.lean`, all inside comments | Doeblin sentence accurate; Gibbs sentence not | C01 |

The rows for the untouched statements stand as in the previous review, of `fbfc754`.

- Source locators checked against the text: 0; the change adds no locator into the roadmap's eight references, which were found unreadable at the earlier reviews and not asked for again. The Georgii equation numbers in the new paragraph were compared with the docstrings of the cited file only.
- External declarations opened: 6, in three files of two public repositories at the commits the README names; both repositories carry an Apache-2.0 licence and `leanprover/lean4:v4.34.1`, and each named commit is the latest on its default branch.
- Library declarations opened at the pin: none new; the change touches no library name.
- Cross-roadmap citations resolved: none new; the change adds none.
- Elaboration of `TauCetiRoadmap/MarkovRandomFieldsAndAutoModels/Suggested.lean` at the pins: 37 `sorry` warnings, no error, no other warning. The file is unchanged since `fbfc754`, so `#check @name` and the padding probes were not repeated.
- Automatic checks: all pass at this head. Dependency check output: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`.
- Nothing changed outside the roadmap folder.
- Pull-request text: the title and description describe the head (a new roadmap, 37 `sorry`, suppliers on main, no open supplier) and name both newly cited repositories with their commits.

Overlap check: read FiniteGibbsPointProcesses, SecondOrderRandomFields, GlauberDynamicsOfTheIsingModel, RestrictedBoltzmannMachines, SimulatedAnnealing (open), GraphicalModelsAndConditionalIndependence, MarkovChainMixing, GibbsMeasuresAndTheIsingModel (main), as in the previous reviews, the change touching none of the shared objects; the finite Hammersley–Clifford theorem and Moussouris' law: GraphicalModelsAndConditionalIndependence (cited); the Glauber kernel and the distances `d`, `d̄`: MarkovChainMixing (cited); contraction under a minorization: HiddenMarkovModels 6.1 on main (cited); nothing else shared.

Source independence: changed passages only; 2 passages compared with 2 files of the cited public repositories (module docstrings), none shared; 0 passages compared with the eight references (none could be read legally); largest share Gaetan–Guyon, 23 of 80 locators, then Besag 21 and van Lieshout 16; contents not compared with any source; the change adds, removes or reorders no layer.

Research link: Layers 1–3 and 5 state the conditional-specification theory of Besag (1974): Brook's lemma, the Hammersley–Clifford theorem, auto-models and coding; Layer 4 the Gaussian autoregressions of Rue–Held (2005); Layer 6 the Gibbs sampler of Winkler (2003). Rests on the README's references only; no source text was read.

## Not verifiable

- The source locators of the roadmap (van Lieshout, Besag, Gaetan–Guyon, Cressie, Winkler, Rue–Held, the Handbook, Spodarev): unchanged by the diff; the texts resolved only to paywalled pages at the first review and were not requested again.
- The Georgii equation numbers (2.30), (2.32), (2.35)(a) of the new paragraph against Georgii's book: the book was not read; they agree with the docstrings of the cited Lean file.
- "prove related material without `sorry`" for the two repositories as wholes: only the three named files were opened, and nothing was compiled.

## Source issues

- none

## For the human reviewers

- **Not tested.** Gaetan–Guyon (2010) has the largest share of locators (23 of 80), then Besag (1974) with 21; neither text nor table of contents could be read, so wording and arrangement were not checked against them.
- **Licence.** `Suggested.lean` shares declaration names (`brook_factorization`, `exists_autoModel`, `isMarkovRandomField_iff_factorization`, and others) with lean-MSSS, `MSSS/Lattice/MarkovField.lean`, commit 6826ba2, which README "Prior formalization" names as Apache-2.0 and by the roadmap's author; I did not open that repository.
- **Licence.** README "Prior formalization" now also cites or4nge19/GibbsMeasure (5700da9) and or4nge19/MCMC (581afc0), both Apache-2.0 on GitHub; `Suggested.lean` is unchanged and shares no declaration name with the three files opened.
