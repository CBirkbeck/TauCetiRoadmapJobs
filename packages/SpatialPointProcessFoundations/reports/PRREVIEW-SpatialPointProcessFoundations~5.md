# Review of SpatialPointProcessFoundations (pull request #3223 at 829694e)

**Verdict:** accepted

**Summary.** Accepted: the two remarks of the previous review are repaired (the docstring of the window form of reduced Palm kernels now agrees with its statement and with the README, and the heading "Beyond this roadmap" no longer carries a status note), and the two changed lines introduce no new defect. There are no findings, no small corrections and no format notes. No source text could be read, so every locator remains unverified; that, the overlap with the open PointProcesses roadmap and the local copies of library definitions newer than the pin are for the human reviewers.

## Previous findings

- C01 — repaired: the docstring of `IsReducedPalmKernel.lintegral_factorialCountMoment` reads "satisfies the factorial-count-moment form on relatively compact windows, disjoint or not", as README 3.2 does.
- N01 — repaired: the heading is "## Beyond this roadmap"; nothing in the folder, on main or at an open head links to the old anchor of this README.

The previous report had no finding (R), so none is carried.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| 3.2 window form, `IsReducedPalmKernel.lintegral_factorialCountMoment` (docstring changed) | `ξ = 3δ_a + δ_b`, overlapping `B = ({a,b}, {a})`, `c = (0, 1)`; `x = a`, then `x = b` | `x = a`: Lean side `(4−1)·(3−1) = 6`, counts of `ξ − δ_a` are `(3, 2)`, product `6`; `x = b`: `(4−1)·(3−0) = 9`, counts of `ξ − δ_b` are `(3, 3)`, product `9` | holds for overlapping windows; docstring, statement and README agree | none |

The rows for the untouched statements stand as in the previous review, of `2ffc9e8`.

- Source locators checked against the text: 0 (no source text could be read; the changed lines carry no locator).
- Library declarations opened at the pin: none new; the local `IsReducedPalmKernel` and `factorialCountMoment` read in `TauCetiRoadmap/SpatialPointProcessFoundations/Suggested.lean` beside the changed docstring (lines 527–540). The natural-number subtraction in the statement has no junk value on the support: the indicator is `1` only at an atom of `N` lying in `Bⱼ`, where the count is at least `1`.
- Cross-roadmap citations: none in the changed lines; the tools report no id dropped by an open pull request and no other pull request changing this roadmap.
- Dependency check: `depcheck: 45 roadmaps, 387 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with exit 0 and 57 `sorry` warnings, nothing else; the diff changes a docstring only, so no signature changed and the one-tactic probe of the previous review stands.
- No change outside the roadmap folder.
- The pull request's text against this head: it adds a new roadmap, 57 `sorry` and one proved sanity check, both suppliers on main; the two changed lines alter nothing it states.

Overlap check: read PointProcesses (open), ShotNoiseAndCampbellTheorem (open), LevyProcesses (open), MarkovChainsAndRenewal, DimerModelsAndLozengeTilings, PoissonApproximation (main), as in the previous review; the change adds no object. PointProcesses plans the same substrate (its Layers 0–4 and 6–8) and is on the project's list of roadmaps not to be cited as suppliers, so this roadmap is the owner here and the question goes to the human reviewers; nothing else is shared. The newer open neighbours DeterminantalPointProcesses and FiniteGibbsPointProcesses were not read in this incremental round.

Source independence: changed passages only; 2 changed lines (a heading and a docstring), 0 passages compared with 0 sources (no source text could be read); largest share LP, 84 of 212 locators; no layer added, removed or reordered, so the comparison of contents with LP's chapter list stands: independent.

Research link: The README places the roadmap as the common base of determinantal, Gibbs, Cox and cluster processes, random closed sets and tessellations, with the Mecke equation, Palm kernels and the refined Campbell theorem as in Last–Penrose (2018), Kallenberg (2017) and Baccelli–Błaszczyszyn–Karray (2024). This rests on the README only.

## Not verifiable

- The locators of the sampled targets: no legal copy of LP, BBK, K, DVJ1, DVJ2, CSKM or SW could be read. The mathematics was checked independently in the earlier rounds; theorem numbers and pages were not.
- The claims about the Tau Ceti library beyond the pin (reference [TC], commit `d395922`) and about the lean-MSSS repository.

Automatic checks set aside as false positives: the four hits on a dropped roadmap name are a directory name inside file paths of an external repository in the Prior formalization section, not a citation of that roadmap; the section comment of `Suggested.lean` reported as having no declaration under it is followed by the `#check` lines that pin the consumed library declarations.

## Source issues

- none

## For the human reviewers

- **Scope / ownership.** The open roadmap PointProcesses plans the same substrate (its Layers 0–4 and 6–8); the description says this roadmap covers that part so the spatial family need not wait. Which of the two owns it is settled in neither text.
- **Library newer than the pin.** `Suggested.lean` lines 62–156 copy eight definitions of a Tau Ceti commit newer than the pin; by the README (Prior formalization) that commit already proves about ten targets of Layers 2, 5 and 6. Not checked beyond the pin.
- **Not tested.** LP has the largest share of locators (84 of 212); neither its text nor any other source was read, so wording was not compared; only its chapter list was.
- **Licence.** BBK is cited as a 2024 manuscript (README, References), not a published book; 49 locators rest on it.
- **Reuse.** The README says lean-MSSS (Apache-2.0, by the roadmap's author) proves several targets; whether `Suggested.lean` adapts its declarations was not checked.
