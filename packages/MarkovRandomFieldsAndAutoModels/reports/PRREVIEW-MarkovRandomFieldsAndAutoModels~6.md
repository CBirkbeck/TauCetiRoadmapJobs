# Review of MarkovRandomFieldsAndAutoModels (pull request #3228 at 05c992c)

**Verdict:** accepted

**Summary.** Accepted: this incremental re-review of the 8 lines changed since `c847633` finds both remarks of the previous review (a small correction and a format note, on the description of two external formalizations) repaired, each sentence now agreeing with the cited repository at the commit it names. No finding remains; there is one small correction, to the pull request's description, and no format note. The source locators remain unverified (no source could be read legally), which is left to the human reviewers.

## C01 — The pull request's description still says the GibbsMeasure results are "on infinite site sets"

The description says of or4nge19/GibbsMeasure: "related to §§2.1–2.2 on infinite site sets". The README at this head was corrected to "an arbitrary, possibly infinite, set of sites (countable for the uniqueness)" (Prior formalization, lines 928–929), which is what the cited file has at commit 5700da9: the site type is an arbitrary type (`variable {S E : Type*} [DecidableEq S]`, line 59), with `[Countable S]` from line 1156 for the two uniqueness theorems (lines 1170, 1204). The description would read "…related to §§2.1–2.2, for specifications on an arbitrary, possibly infinite, set of sites".

## Previous findings

The previous report had no finding (R); its two remarks are accounted for here.

- C01 (previous) — repaired: "Its two-block Gibbs sampler (`MCMC/Finite/Gibbs.lean`) is not the single-site sampler of Layer 6; the file defines the kernel and proves nothing about it." (lines 936–938).
- N01 (previous) — repaired: "for specifications on an arbitrary, possibly infinite, set of sites (countable for the uniqueness) rather than for a finite density" (lines 927–929).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.1 `canonicalPotential`, vanishing off cliques (the content the changed GibbsMeasure sentence equates with 2.1–2.2) | binary chain 1–2–3, `log π = 0.7 x₁x₂ − 0.3 x₂x₃ + 0.2 x₁ + const`, `a = 0`, `x = (1,1,1)` | `V_{13} = 0.2 − 0.2 − 0 + 0 = 0`; `V_{12} = 0.7`; `V_{23} = −0.3`; `V_{1} = 0.2`; `V_{123} = 0` (sum below) | nonzero only on cliques `{1}`, `{1,2}`, `{2,3}`; agrees with 2.2 | none |
| "Prior formalization", GibbsMeasure sentence as changed | the cited file at 5700da9 | `S : Type*` l. 59; `[Countable S]` l. 1156; uniqueness theorems l. 1170, 1204; no `Infinite S` or `Fintype S` binder found | "arbitrary, possibly infinite … (countable for the uniqueness)" exact | none |
| "Prior formalization", MCMC sentence as changed | `MCMC/Finite/Gibbs.lean` at 581afc0, block comments stripped | uncommented: `marginal_β`, `marginal_β_nonneg`, `gibbs_conditional_α`, `gibbs_kernel_α` (l. 30–54); 0 theorems mentioning the kernel; 0 `sorry` outside comments | "defines the kernel and proves nothing about it" exact | none |

In the first row, `V_{123}` in full: `log π(1,1,1) − log π(1,1,0) − log π(1,0,1) − log π(0,1,1) + log π(1,0,0) + log π(0,1,0) + log π(0,0,1) − log π(0,0,0) = 0.6 − 0.9 − 0.2 + 0.3 + 0.2 + 0 + 0 − 0 = 0` (constants cancel).

The rows for the untouched statements stand as in the previous review, of `c847633`.

- Source locators checked against the text: 0; the change adds no locator into the roadmap's eight references, which earlier reviews found unreadable and which were not asked for again. The seeded sample falls in no changed passage.
- External declarations and files opened: 2 files of two public repositories at the commits the README names (`GibbsMeasure/Potential/GibbsRepresentation.lean`, 2583 lines; `MCMC/Finite/Gibbs.lean`, 301 lines).
- Library declarations opened at the pin: none new; the change touches no library name.
- Cross-roadmap citations resolved: none new; the change adds none, and no cited id is dropped or defined only by an open revision.
- Elaboration of `TauCetiRoadmap/MarkovRandomFieldsAndAutoModels/Suggested.lean` at the pins: 37 `sorry` warnings, no error, no other warning. The file is unchanged since `fbfc754`, so `#check @name` and the padding probes were not repeated.
- Automatic checks: all pass at this head. Dependency check output: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`.
- Nothing changed outside the roadmap folder.
- Pull-request text: title and description describe the head (a new roadmap, 37 `sorry`, suppliers on main, no open supplier, the three cited repositories with their commits), except the phrase of C01.

Overlap check: read FiniteGibbsPointProcesses, RestrictedBoltzmannMachines, GlauberDynamicsOfTheIsingModel, SimulatedAnnealing, HopfieldModelThermodynamics (open), GraphicalModelsAndConditionalIndependence, SecondOrderRandomFields, MarkovChainMixing (main), by the scope comparison of the earlier reviews, the change touching none of the shared objects; the finite Hammersley–Clifford theorem and Moussouris' law: GraphicalModelsAndConditionalIndependence (cited); the Glauber kernel and the distances `d`, `d̄`: MarkovChainMixing (cited); contraction under a minorization: HiddenMarkovModels 6.1 on main (cited); nothing else shared.

Source independence: changed passages only; 2 passages compared with 2 files of the cited public repositories, none shared; 0 passages compared with the eight references (none could be read legally); largest share Gaetan–Guyon, 23 of 80 locators, then Besag 21 and van Lieshout 16; contents not compared with any source; the change adds, removes or reorders no layer.

Research link: Layers 1–3 and 5 state the conditional-specification theory of Besag (1974): Brook's lemma, the Hammersley–Clifford theorem, auto-models and coding; Layer 4 the Gaussian autoregressions of Rue–Held (2005); Layer 6 the Gibbs sampler of Winkler (2003). Rests on the README's references only; no source text was read.

## Not verifiable

- The source locators of the roadmap (van Lieshout, Besag, Gaetan–Guyon, Cressie, Winkler, Rue–Held, the Handbook, Spodarev): unchanged by the diff; the texts resolved only to paywalled pages at the first review and were not requested again.
- The Georgii equation numbers (2.30), (2.32), (2.35)(a) of "Prior formalization" against Georgii's book: the book was not read; unchanged by the diff.
- "prove related material without `sorry`" for the two repositories as wholes: only the named files were opened, and nothing was compiled.

## Source issues

- none

## For the human reviewers

- **Not tested.** Gaetan–Guyon (2010) has the largest share of locators (23 of 80), then Besag (1974) with 21; neither text nor table of contents could be read, so wording and arrangement were not checked against them.
- **Licence.** `Suggested.lean` shares declaration names (`brook_factorization`, `exists_autoModel`, `isMarkovRandomField_iff_factorization`, and others) with lean-MSSS, `MSSS/Lattice/MarkovField.lean`, commit 6826ba2, which README "Prior formalization" names as Apache-2.0 and by the roadmap's author; I did not open that repository.
- **Licence.** README "Prior formalization" also cites or4nge19/GibbsMeasure (5700da9) and or4nge19/MCMC (581afc0), both Apache-2.0 on GitHub; `Suggested.lean` shares no declaration name with the files opened.
