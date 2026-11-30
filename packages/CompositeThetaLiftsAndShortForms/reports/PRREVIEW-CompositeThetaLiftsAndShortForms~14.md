# Review of CompositeThetaLiftsAndShortForms (pull request #3298 at 9b3fcb6)
Folder: `TauCetiRoadmap/ShortGRH/CompositeThetaLiftsAndShortForms/`
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since the previous review of `9b3fcb6` (0 lines), so this round reads the pull request's title and description against this head. Accepted, with no findings and no small corrections: every sentence of the description about this roadmap agrees with the folder's change against `main`, and the title's count of 22 roadmaps is right. Two format notes are carried from the previous review; neither blocks. The scope and licence questions about the formal proof the family follows remain for the human reviewers.

## N01 — The *Origin:* line of 6.1 uses none of the five forms the family index prescribes.

"this roadmap's own formulation:", which OneSidedPrimeSumBoundsAndAdmissibleData §7.3 uses for a section of the same kind, would fit line 1556.

## N02 — In the *Needs:* line of 6.1 and in the contract from OneSidedPrimeSumBoundsAndAdmissibleData, `N` names a submodule.

Lines 1608–1609 and 1671. Elsewhere in this README `N` is the level prime; `M′`, as in the statement of 6.1, would avoid the clash.

## Previous findings

- The review of `9b3fcb6` had no finding (no R01) and no small correction: it accepted with two format notes.
- Its N01 and N02 — not repaired (the folder is unchanged); carried under the same numbers.

## Verified sound

| Statement | Instances tried | Values on each side | Result |
|---|---|---|---|
| Title: "in 22 roadmaps" | folders changed against `main` | 26 files in 22 folders under `TauCetiRoadmap/ShortGRH/`, this one among them; no file outside those folders | title correct |
| Description: "gains one supplier, AdelicUnitaryGroupsAndAlgebraicModularForms (§6.6 (a), (b), on main), cited only by its Layer 6" | merge-base README against head; supplier on `main` | base: 0 mentions; head: 3, in 6.1 (*Method*, *Needs:*) and its contract line "for Layer 6"; §6.6 is on `main` (its line 1191) | correct |
| Description: "also cites one more section of ThetaLiftChainsAndTheSeesawIdentity (§2.10 (a))" | base against head; supplier on `main` | base: 0 mentions of §2.10; head: 3, all for Layer 6; §2.10 "Free levels and the orders of stabilisers" on `main` and at head | correct |
| Description: OneSidedPrimeSumBoundsAndAdmissibleData §7.3 (b), (d) "in its Summary, Conventions, 4.9 and Layer 6" | every mention of §7.3 at head | base 0; head: lines 52 (Summary), 100 (Conventions), 1334 (4.9), 1545–1607 (Layer 6), and the scope and contract entries; §7.3 exists at this head | correct |
| Description: WeilRepresentationsOnBanachSpacesOfData §9.3 *In standard terms* with §10.7 (b), "in the paragraph *In standard terms* of its 3.5" | head lines 1016–1026 | paragraph added under 3.5; cites §9.3 and §10.7 (b); both headings exist at this head (supplier lines 2562, 2928) | correct |
| Description: "No numbered statement of the route is removed"; "no Lean declaration is added, removed or restated" | the 12 lines the folder's diff deletes; `Suggested.lean` | 0 headings removed, 2 added; deleted lines are reflowed or extended in place (Summary (1), Conventions, 1.7 (f), 1.11 (a), scope bullet, two contract lines); `Suggested.lean` identical to `main` | correct |
| 6.1 *Needs:* entry for §7.3 (b), degenerate case (a statement the changed text cites) | `z = 0`; `z` a unit, over a DVR | `z = 0`: length of `O/(z)` is `∞`, bound vacuous, as line 1602 says; `z` unit: length 0, forces `M ∩ N = M` | consistent |

The rows of the previous reviews for untouched statements stand as in the previous review, of `9b3fcb6`.

- Source locators checked against the text: none; no passage changed, and the description's sentences on this roadmap carry no source locator.
- Library declarations opened: none; `Suggested.lean` declares nothing.
- Cross-roadmap citations resolved (6): AdelicUnitaryGroupsAndAlgebraicModularForms §6.6 (on `main` and at this head); OneSidedPrimeSumBoundsAndAdmissibleData §1.1, §7.3 (this head); WeilRepresentationsOnBanachSpacesOfData §9.3, §10.7 (this head); ThetaLiftChainsAndTheSeesawIdentity §2.10 (on `main` and at this head).
- The record: against the merge base `30bd232` the head keeps Layers 1–5 with their titles and adds Layer 6 with 6.1.
- Automatic checks: the worker's all pass at this head. Dependency check: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exits with status 0 and no output; the file has the single line `import Mathlib`, an empty namespace and no declaration, so there were no signatures to compare and no one-tactic probe to run. Its docstring names the three headlines (4.9, 5.4, 5.7) as not statable and the carriers they lack.
- Overlap check: read OneSidedPrimeSumBoundsAndAdmissibleData, ThetaLiftChainsAndTheSeesawIdentity, DeterminantsOfThetaLiftChains (on `main`) and LocalGainOfThetaChains (open); nothing shared beyond what the previous review records (the colength and its comparison are owned by OneSidedPrimeSumBoundsAndAdmissibleData §1.1, §7.3 and cited here). No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 0 passages compared with 0 sources (no passage changed); largest share [ShortProof], 47 of the 51 pointer lines, as the previous review counted; no layer was added, removed or reordered since that review, so the arrangement was not compared again.

Research link: Layers 1–5 are the divisibility and size half of Theorem A of OneSidedPrimeSumBoundsAndAdmissibleData, part of the formal proof [ShortProof] (2026) of a zero-free half-plane for Dirichlet L-functions; inputs adapt Stepanov's method (Bombieri 1973), Borel 1963, Green 1980 and Benson–Doty 2009. Rests on the README and its References.

## Not verifiable

- The seeded targets (1.2, 1.5–1.11, 2.1, 2.3, 2.8, 4.6–4.8, 5.3) lie in text unchanged since the previous review; under the rules of an incremental re-review they were not re-checked.
- The description is quoted cut off inside its section on how the change was checked; what follows the cut was not read. Its statement about the counts of the generated umbrella was not recomputed: it concerns no file of this folder.

Automatic checks set aside as false positives: when the checks are run without telling them which other folders belong to the pull request, the check for changes outside the roadmap folder reports the 25 files of the 21 sibling roadmaps of the family, which are the pull request's own and each have a review.

## Source issues

- none

## For the human reviewers

- Scope: 47 of the README's 51 source pointers go to [ShortProof], an unpublished formal Lean proof in a GitHub repository (`lsernau/grh-lean`, commit `72fead1`), the route this family follows; the four published works are cited for adapted lemmas only.
- Licence: files of that repository were read, in earlier rounds, through the sources service as its owner's page, the class the family's other manifests record; the repository's licence was not checked.
