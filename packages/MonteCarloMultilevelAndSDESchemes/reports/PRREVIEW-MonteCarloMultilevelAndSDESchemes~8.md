# Review of MonteCarloMultilevelAndSDESchemes (pull request #6410 at 50b31be)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `4a630a4` (0 lines), so this round read the pull request's title and description against this head and resolved again the supplier sections the roadmap cites, since StochasticCalculus and GeneralTheoryOfProcesses changed in between. Accepted: the description's paragraph on this roadmap agrees with the head sentence by sentence, every cited section still exists and states what is used, and the local `IsItoIntegral` is still textually identical to the one of StochasticCalculus. No finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

The previous review, of `4a630a4`, had no finding, no small correction and no format note; there is nothing to account for.

## Supplier citations of the changed passages

The folder has no changed passage. The citations below are resolved again because the cited folders changed since `4a630a4`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, Brownian bullet; "From StochasticCalculus" | StochasticCalculus, Conventions | yes | yes: `nnvolume` as the comap of Lebesgue measure, `timeMeasure T` its restriction to `(0, T]` | untouched since `4a630a4` |
| same | StochasticCalculus §1.3 | yes, "1.3 filtered laws" | yes: `IsFilteredBrownian` | heading and number unchanged |
| same; §§3.1, 4.3 | StochasticCalculus §3.2 | yes, "3.2 simple-process completion" | yes: `IsItoIntegral`, existence, uniqueness, congruence, isometry | since `4a630a4` only its `*Needs:*` line gained §2.4 and one Check was restated with a bounded height; neither is used here |
| §§3.1, 3.3 | StochasticCalculus §5.1 | yes, "5.1 Itô formula" | yes | unchanged |
| Conventions | StochasticCalculus §6.4 | yes, "6.4 spatial behavior" | yes: `IsBrownianVector` | unchanged |
| Conventions; §§2.4, 4.1, 5.1; Scope | StochasticCalculus §§9.1, 9.4, 9.6 | yes: "9.1 solution theory", "9.4 named examples", "9.6 numerical supplier" | yes | unchanged |
| docstring of `IsItoIntegral` | GeneralTheoryOfProcesses §1.12 | yes, "1.12 Simple processes and the elementary integral" | yes: `SimpleProcess.ofGridSeq τ n a`, whose process and elementary integral are `simpleHolding` and `simpleGains` | a description in a docstring, not a `*Needs:*` item |

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `IsItoIntegral` (cited by the description: "written with Tau Ceti's `Finance.simpleHolding` and `Finance.simpleGains`") | grid `s = (1, 3)`, `n = 1`, height 2, at the pinned bodies | `simpleHolding`: 0 at `u = 1`, 2 at `u = 2` and `u = 3`, 0 at `u = 4`; `simpleGains` at `t = 5`: `2(B 3 − B 1)`, at `t = 1`: 0 | left-open, right-closed steps; agrees with the docstring and with StochasticCalculus §3.2's Check | none |
| same, degenerate | `n k = 0`, `H = 0`, `I = 0` | holding 0, gains 0, square error 0; every clause holds | zero integrand has integral zero | none |
| "its local copy of `IsItoIntegral` follows the StochasticCalculus change" | the two definition bodies at this head | 13 lines each, no differing line | true | none |
| "The local `ElementaryIntegrand`, `toProcess` and `integral` are removed … (one new import)" | diff against the merge base | 3 declarations removed, 0 added; one import line added (`TauCeti.Probability.Finance.SimpleStrategy.Basic`) | true | none |
| "The README drops `ElementaryIntegrand` from two lines, names these two declarations among the Tau Ceti suppliers, and relates the copy to `TauCeti.Probability.IsItoIntegral`" | README at this head | 0 occurrences of `ElementaryIntegrand`; the supplier bullet and the Conventions sentence are present | true | none |
| "No statement changes" | the 22 `sorry`'d theorems against the merge base | diff touches the module docstring, one import, three removed declarations and the body of `IsItoIntegral` only; no theorem line | true | none |
| "No section number changes. Every external citation of a StochasticCalculus section still finds its content" (as far as this roadmap cites it) | Conventions, §§1.3, 3.2, 5.1, 6.4, 9.1, 9.4, 9.6 | 8 of 8 found under the same number and subject | true for this roadmap's citations | none |

The rows for the untouched statements stand as in the previous review, of `4a630a4`.

- Source locators checked against the text: none; no passage changed, so no target of the seeded sample (§§1.1–5.2) lies in a changed or affected passage.
- Library declarations opened at the pin: `TauCeti.Finance.simpleHolding`, `TauCeti.Finance.simpleGains` (`TauCeti/Probability/Finance/SimpleStrategy/Basic.lean`); `TauCeti.Probability.isItoIntegral_iff_exists_elementaryIntegrand_approx` (`TauCeti/Probability/BrownianMotion/Integral/Ito/Basic.lean`, with `[IsFiniteMeasure P]`, as the README says).
- Cross-roadmap citations resolved: 11 sections of 2 roadmaps (the table above); no dropped id and no id that only an open revision defines.
- Dependency check: `depcheck: 40 roadmaps, 150 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: exit 0, 22 `sorry` warnings, no error and no other warning.
- Record: the README at the merge base and at this head have the same 5 layers; no heading added, removed or renamed.
- The pull request's text: the title and the paragraph on this roadmap were read against this head; no sentence is contradicted and no change of the folder is left unstated. The description says the pull request revises this roadmap (it does not add it), and names the three removed declarations, the new import and the two Tau Ceti declarations added to the supplier list; no roadmap supplier is added or dropped. The description has no generated summary block.
- Changes outside the folder: only the three folders the pull request owns besides this one (GeneralTheoryOfProcesses, SemimartingaleIntegration, StochasticCalculus); nothing else.

Overlap check: read ImportanceSamplingAndVarianceReduction, MarkovChainMonteCarloGuarantees, DysonBrownianMotion (and StochasticCalculus, GeneralTheoryOfProcesses §1.12 at this head); nothing shared: `IsItoIntegral` is owned by StochasticCalculus §3.2 and copied here by name, and the other open pull request that touches this folder merges cleanly with this one.

Source independence: changed passages only; 0 passages compared with 0 sources, since the folder has no changed passage; largest share KP, 24 of 66 locators, unchanged; contents not compared, no layer added, removed or reordered.

Research link: Layer 2 is the multilevel complexity theorem of Giles (2008, 2015) in the form of Cliffe–Giles–Scheichl–Teckentrup (2011); Layers 3–4 are the Itô–Taylor expansion and the Milstein strong order of Kloeden–Platen (1992), which Giles's Milstein multilevel method uses; rests on the README and [G].

## Not verifiable

- No locator was read again, the folder being unchanged; the earlier reports' list ([KP], [LPS], [AG], [DKS] unread, the printed pagination of [G]) stands for the untouched text.
- The description's sentence that the project's own graph script reports no cycle was not run here; the dependency check above found none.

Automatic checks set aside as false positives: the rule that a section comment in the Lean file must have a declaration under it flags the last section, which holds only the `#check` pins of library declarations; the rule against changes outside the folder flags the three other roadmap folders, which are this pull request's own and are reviewed separately.

## Source issues

- none

## For the human reviewers

- none
