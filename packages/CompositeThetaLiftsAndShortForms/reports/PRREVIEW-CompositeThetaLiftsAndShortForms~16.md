# Review of CompositeThetaLiftsAndShortForms (pull request #3298 at c985849)
Folder: `TauCetiRoadmap/ShortGRH/CompositeThetaLiftsAndShortForms/`
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since the previous review of `9b3fcb6` (0 lines), so this round reads the pull request's title and description against this head, at which eight files of sibling roadmaps changed. Accepted, with no findings and no small corrections: every sentence of the description about this roadmap agrees with the folder's change against `main`, the sibling sections it cites are unchanged, and the title's and the description's counts (22 roadmaps, 122 sections, 243 paragraphs) are right at this head. Two format notes are carried from the previous review; neither blocks. The scope and licence questions about the formal proof the family follows remain for the human reviewers.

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
| Title: "in 22 roadmaps" | folders changed against `main` at this head | 27 files in 22 folders under `TauCetiRoadmap/ShortGRH/`, this one among them; no file outside those folders | title correct |
| Description: "a last layer … (122 sections in all)" and "paragraphs 'In standard terms' (243 in all)" | per-folder counts at this head | sections of the 22 last layers sum to 122 (this roadmap: 1); paragraphs opening with **In standard terms** sum to 243 (this roadmap: 2), all 0 at the merge base | correct |
| Description: "gains one supplier, AdelicUnitaryGroupsAndAlgebraicModularForms (§6.6 (a), (b), on main), cited only by its Layer 6" | merge-base README against head; supplier on `main` and at head | base: 0 mentions; head: 3 (lines 1564, 1610, 1694: 6.1 *Method*, *Needs:*, contract "for Layer 6"); §6.6 on `main` (line 1191), head line 1333, untouched since `9b3fcb6` | correct |
| Description: "also cites one more section of ThetaLiftChainsAndTheSeesawIdentity (§2.10 (a))" | base against head | base 37 mentions of the roadmap, none of §2.10; head 39, §2.10 (a) at lines 1571, 1613, 1683; §2.10 (a) states trivial stabilisers for `K_0` (supplier line 880) | correct |
| Description: OneSidedPrimeSumBoundsAndAdmissibleData §7.3 (b), (d) "in its Summary, Conventions, 4.9 and Layer 6" | every mention of §7.3 at head | lines 52 (Summary), 100 (Conventions), 1334 (4.9), 1545–1607 (Layer 6), scope and contract entries; supplier §7.3 at its line 1394 with items (b), (d) as cited; no hunk of the supplier's change since `9b3fcb6` touches §7.3 | correct |
| Description: WeilRepresentationsOnBanachSpacesOfData §9.3 *In standard terms* with §10.7 (b), "in the paragraph *In standard terms* of its 3.5" | head lines 1016–1027 | paragraph under 3.5 cites §9.3's paragraph and §10.7 (b); supplier has the paragraph at line 2598 and item (b) at line 2984 | correct |
| Description: "(Composite 6.1)"; no removal stated | headings and `Suggested.lean` against `main` | 0 headings removed, 2 added (Layer 6, 6.1); 142 insertions, 12 deletions in the README; `Suggested.lean` identical to `main` | correct |
| OneSidedPrimeSumBoundsAndAdmissibleData §7.3 (d) as 6.1 (a) uses it (a statement the changed text cites) | `O` a valuation domain, `M = O`, basis `1`, `N = zO` | colength divides `w` iff some `a` with `a | w`, `a ∈ zO`, i.e. `z | w`; `z = 0`: only `w = 0`; `z` a unit: every `w` | consistent with the supplier's Check |

The rows of the previous reviews for untouched statements stand as in the previous review, of `9b3fcb6`.

- Source locators checked against the text: none; no passage changed, and the description's sentences on this roadmap carry no source locator.
- Library declarations opened: none; `Suggested.lean` declares nothing.
- Cross-roadmap citations resolved (6): AdelicUnitaryGroupsAndAlgebraicModularForms §6.6 (on `main` and at this head); OneSidedPrimeSumBoundsAndAdmissibleData §1.1, §7.3 (this head); WeilRepresentationsOnBanachSpacesOfData §9.3, §10.7 (this head); ThetaLiftChainsAndTheSeesawIdentity §2.10 (on `main` and at this head). Supplier names compared between the merge base and the head: only AdelicUnitaryGroupsAndAlgebraicModularForms is new.
- The record: against the merge base `30bd232` the head keeps Layers 1–5 with their titles and adds Layer 6 with 6.1.
- Automatic checks: the worker's all pass at this head. Dependency check: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exits with status 0 and no output; the file has the single line `import Mathlib`, an empty namespace and no declaration, so there were no signatures to compare and no one-tactic probe to run. Its docstring names the three headlines (4.9, 5.4, 5.7) as not statable and the carriers they lack.
- Overlap check: read OneSidedPrimeSumBoundsAndAdmissibleData, ThetaLiftChainsAndTheSeesawIdentity, DeterminantsOfThetaLiftChains (on `main`) and LocalGainOfThetaChains (open); nothing shared beyond what the previous reviews record (the colength and its comparison are owned by OneSidedPrimeSumBoundsAndAdmissibleData §1.1, §7.3 and cited here). No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 0 passages compared with 0 sources (no passage changed); largest share [ShortProof], 47 of the 51 pointer lines, as the previous reviews counted; no layer was added, removed or reordered since the previous review, so the arrangement was not compared again.

Research link: Layers 1–5 are the divisibility and size half of Theorem A of OneSidedPrimeSumBoundsAndAdmissibleData, part of the formal proof [ShortProof] (2026) of a zero-free half-plane for Dirichlet L-functions; inputs adapt Stepanov's method (Bombieri 1973), Borel 1963, Green 1980 and Benson–Doty 2009. Rests on the README and its References.

## Not verifiable

- The seeded targets (1.4–1.6, 1.9, 1.14, 2.3, 2.4, 2.7, 2.9, 3.4, 3.7, 4.2, 4.8, 4.9, 5.7) lie in text unchanged since the previous review; under the rules of an incremental re-review they were not re-checked.
- The description is quoted cut off inside the bullet on OneSidedPrimeSumBoundsAndAdmissibleData; what follows the cut was not read.

## Source issues

- none

## For the human reviewers

- Scope: 47 of the README's 51 source pointers go to [ShortProof], an unpublished formal Lean proof in a GitHub repository (`lsernau/grh-lean`, commit `72fead1`), the route this family follows; the four published works are cited for adapted lemmas only.
- Licence: files of that repository were read, in earlier rounds, through the sources service as its owner's page, the class the family's other manifests record; the repository's licence was not checked.
