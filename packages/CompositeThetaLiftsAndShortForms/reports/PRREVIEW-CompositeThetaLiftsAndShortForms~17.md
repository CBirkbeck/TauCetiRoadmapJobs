# Review of CompositeThetaLiftsAndShortForms (pull request #3298 at 11fa869)
Folder: `TauCetiRoadmap/ShortGRH/CompositeThetaLiftsAndShortForms/`
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since the previous review of `c985849` (0 lines), so this round reads the pull request's title and description against this head, at which eight files of sibling roadmaps changed (three names replaced, one *Origin:* locator added). Accepted, with no findings and no small corrections: every sentence of the description about this roadmap agrees with the folder's change against `main`, this README uses none of the three replaced names and cites no heading that was renamed, and the description's counts (22 roadmaps, 122 sections, 243 paragraphs) and its account of the renaming are right at this head. Two format notes are carried from the previous review; neither blocks. The scope and licence questions about the formal proof the family follows remain for the human reviewers.

## N01 — The *Origin:* line of 6.1 uses none of the five forms the family index prescribes.

"this roadmap's own formulation:", which OneSidedPrimeSumBoundsAndAdmissibleData §7.3 uses for a section of the same kind, would fit line 1556.

## N02 — In the *Needs:* line of 6.1 and in the contract from OneSidedPrimeSumBoundsAndAdmissibleData, `N` names a submodule.

Lines 1608–1609 and 1671. Elsewhere in this README `N` is the level prime; `M′`, as in the statement of 6.1, would avoid the clash.

## Previous findings

- The review of `c985849` had no finding (no R01) and no small correction: it accepted with two format notes.
- Its N01 and N02 — not repaired (the folder is unchanged); carried under the same numbers.

## Verified sound

| Statement | Instances tried | Values on each side | Result |
|---|---|---|---|
| Title: "in 22 roadmaps" | folders changed against `main` at this head | 30 files: 29 in 22 roadmap folders under `TauCetiRoadmap/ShortGRH/`, plus the family index; none elsewhere | title correct |
| Description: "(122 sections in all)", "(243 in all)" | per-folder counts at this head | sections of the 22 last layers sum to 122 (this roadmap: 1); paragraphs opening **In standard terms** sum to 243 (this roadmap: 2) | correct |
| Description: "replaces three names"; "changes … no section number" | diff of the eight sibling files since `c985849` | nine headings reworded (Congruences Layer 4, 4.1, 4.2, 8.6; Galois 5.3, 10.8; ThetaFunctions Layer 1, 1.2, 6.1), every number kept; no *Needs:* line changed | correct |
| The renaming against this README | old and new names searched in this folder | 0 occurrences of "sigma", "even class", "profinite"; its citations of DivisibilityOfThetaDerivatives §2.1, §3.1, §4.8, §4.11 (d) resolve to headings the change did not touch | nothing made wrong |
| Description: "gains one supplier, AdelicUnitaryGroupsAndAlgebraicModularForms (§6.6 (a), (b), on main), cited only by its Layer 6 … (§2.10 (a))" | merge-base README against head | base: 0 mentions of either; head: §6.6 at lines 1564, 1610, 1694; §2.10 (a) at 1571, 1613, 1683 (6.1 and the contracts "for Layer 6") | correct |
| Description: §7.3 (b), (d) "in its Summary, Conventions, 4.9 and Layer 6"; §9.3 with §10.7 (b) in 3.5 | every mention at head | §7.3 at lines 52, 100, 1334, 1545–1607 and the scope and contract entries; §9.3 paragraph and §10.7 (b) at 1023–1026 (3.5); the four supplier READMEs unchanged since `c985849` | correct |
| Description: "(Composite 6.1)"; no removal stated | headings and `Suggested.lean` against `main` | 0 headings removed, 2 added (Layer 6, 6.1); 142 insertions, 12 deletions; `Suggested.lean` identical to `main` | correct |
| 6.1 (a), elementary divisors (a statement the description cites) | rank 0; `M = O²`, `M′ = zO ⊕ wO`, `O` a valuation domain | rank 0: empty product 1 divides every `z`, and `M′ = M = 0`; rank 2: standard basis with `α = (z, w)` gives colength dividing `zw` | consistent |

The rows of the previous reviews for untouched statements stand as in the previous review, of `c985849`.

- Source locators checked against the text: none; no passage of the folder changed, and the description's sentences on this roadmap carry no source locator.
- Library declarations opened: none; `Suggested.lean` declares nothing.
- Cross-roadmap citations resolved (10): DivisibilityOfThetaDerivatives §2.1, §3.1, §4.8, §4.11 (headings at this head, lines 359, 609, 1172, 1294); OneSidedPrimeSumBoundsAndAdmissibleData §7.3 (line 1394); AdelicUnitaryGroupsAndAlgebraicModularForms §6.6, ThetaLiftChainsAndTheSeesawIdentity §2.10, WeilRepresentationsOnBanachSpacesOfData §9.3, §10.7 (files unchanged since the previous review, which resolved them); CongruencesOfTwistedThetaLifts (named as a consumer only, line 1628).
- The record: against the merge base `30bd232` the head keeps Layers 1–5 with their titles and adds Layer 6 with 6.1.
- Automatic checks: the worker's all pass at this head. Dependency check: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exits with status 0 and no output; the file has the single line `import Mathlib`, an empty namespace and no declaration, so there were no signatures to compare and no one-tactic probe to run. Its docstring names the three headlines (4.9, 5.4, 5.7) as not statable and the carriers they lack.
- Overlap check: read OneSidedPrimeSumBoundsAndAdmissibleData, ThetaLiftChainsAndTheSeesawIdentity, DeterminantsOfThetaLiftChains (on `main`) and LocalGainOfThetaChains (open); nothing shared beyond what the previous reviews record (the colength and its comparison are owned by OneSidedPrimeSumBoundsAndAdmissibleData §1.1, §7.3 and cited here). No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 0 passages compared with 0 sources (no passage changed); largest share [ShortProof], 47 of the 51 pointer lines, as the previous reviews counted; no layer was added, removed or reordered since the previous review, so the arrangement was not compared again.

Research link: Layers 1–5 are the divisibility and size half of Theorem A of OneSidedPrimeSumBoundsAndAdmissibleData, part of the formal proof [ShortProof] (2026) of a zero-free half-plane for Dirichlet L-functions; inputs adapt Stepanov's method (Bombieri 1973), Borel 1963, Green 1980 and Benson–Doty 2009. Rests on the README and its References.

## Not verifiable

- The seeded targets (1.1, 1.10, 1.12, 1.13, 2.6, 2.8, 2.11, 3.1, 3.4, 3.6, 4.4, 4.6, 5.1, 5.6, 5.7) lie in text unchanged since the previous review; under the rules of an incremental re-review they were not re-checked.
- The description is quoted cut off inside the bullet on CohomologyOfFunctorsOnTestRings; what follows the cut was not read.

## Source issues

- none

## For the human reviewers

- Scope: 47 of the README's 51 source pointers go to [ShortProof], an unpublished formal Lean proof in a GitHub repository (`lsernau/grh-lean`, commit `72fead1`), the route this family follows; the four published works are cited for adapted lemmas only.
- Licence: files of that repository were read, in earlier rounds, through the sources service as its owner's page, the class the family's other manifests record; the repository's licence was not checked.
