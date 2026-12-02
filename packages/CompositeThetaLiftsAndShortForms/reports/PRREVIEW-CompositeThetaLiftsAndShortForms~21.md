# Review of CompositeThetaLiftsAndShortForms (pull request #3415 at 59c91a9)
Folder: `TauCetiRoadmap/ShortGRH/CompositeThetaLiftsAndShortForms/`
**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `14d8d67`, in which the pull request's title and description were read against this head. The folder is unchanged, and the description now counts five corrected passages and lists each, which repairs the small correction of the previous review; what it says of this folder (the table row on the chain identity and the bullet on the Summary) agrees with the head. Accepted with no findings, no small corrections and two format notes carried from the previous review, none blocking. The scope and licence questions about the formal proof the family follows are left to the human reviewers.

## N01 — Untouched text: the *Origin:* line of 6.1 uses none of the five forms the family index prescribes.

`README.md` line 1557 ("the reading of 4.8 and 4.9 (d) on the standard notions; not part of the formal proof"). The index (`TauCetiRoadmap/ShortGRH/README.md`) lists five forms; "this roadmap's own formulation:" would fit.

## N02 — Untouched text: in the *Needs:* line of 6.1 and in the contract from OneSidedPrimeSumBoundsAndAdmissibleData, `N` names a submodule.

`README.md` lines 1609–1610 and 1672. Everywhere else in this README `N` is the level prime; `M′`, which the statement of 6.1 uses (line 1602), would avoid the clash.

## Deferred findings

- D01 — stands

## Previous findings

- The previous report (of `14d8d67`) had no findings (no R01); its remarks are accounted for here.
- C01 of the previous report — repaired: the description now reads "apart from five passages that it corrects (the last five bullets below)", with bullets for the oddness clause and for 5.1 (2) of IdelicReciprocityCountsAndCyclotomicClassGroups.
- N01, N02 of the previous report — not repaired (untouched text); carried above as format notes.

## Verified sound

| Statement | Instances tried | Values on each side | Result |
|---|---|---|---|
| Summary, lines 8–13 (cited by the description; unchanged since `14d8d67`): chain of `m` lifts of the image of `φ` under the Poincaré map is a nonzero constant times `B_ϑ φ` | description's bullet against the head | description: image under the Poincaré map, projection of a Poincaré series to principal level; head lines 9–11: the same words | agree |
| Description: "five passages that it corrects (the last five bullets below)" | diff against the base, all ten folders and the index | Summary here; DeterminantsOfThetaLiftChains 5.9; 7.3 locator (c)→(b); oddness for `e > 0`; openness in 5.1 (2): 5, each in one of the last five bullets | agree |
| Description: fifteen section headings retitled and one title | changed heading lines in the diff | 15 `##`/`###` headings (5, 5.6, 5.8, 5.9; 10.1, 10.7, 11.3; 7.3; Layer 3, 3.18, 3.19, 3.20, 4.1; 7.4, 8.8) plus the title | agree |
| Description: the family index follows in four places | diff of the index | upper-bound paragraph; entry of ThetaLiftChainsAndTheSeesawIdentity; title and body of the entry of CrystallineRepresentationsAndKisinModules: 4 | agree |
| Description: five `Suggested.lean` files change, module docstrings only | diff of the Lean files | 5 files; every changed line is docstring prose; 0 declarations added, removed or restated | agree |
| Description: 5.1 (2) now assumes the image of `Γ` open; groups over `G_p` have open image | sibling README at this head | 5.1 (2): "When the image of `Γ` in `G_{ℚ_p}` is open, a lattice … is potentially crystalline"; Conventions of the supplier, line 61: "whose image is open" | agree |
| Description, table row on the chain identity, and this folder's change against the base | folder diff against the base | 9 lines (5 insertions, 4 deletions): the Summary sentence and one scope bullet, "seesaw identity" → "chain identity"; 0 headings, 0 declarations | agree |
| Description: generated target list and status files print the former titles | `umbrellas/GRH-targets.md`, `TauCetiRoadmap/ShortGRH/STATUS.md` | former heading "The frame theorem for Kisin modules" still at 5.8 in the target list; status file has 2 such lines | agree |

The rows for the untouched statements stand as in the previous review, of `14d8d67`.

- Source locators checked against the text: 0. The folder did not change, and none of the fifteen seeded targets lies in changed or affected text.
- Library declarations opened: 0. `Suggested.lean` is unchanged and declares nothing (its docstring names the headlines as not statable); no signature comparison or one-tactic probe applies.
- Cross-roadmap citations resolved: 2 (the Conventions and 5.1 (2) cited by the description's last bullet, at this head); the four of the previous review stand.
- The record: 6 layers at the merge base and at the head; no heading removed, retitled or added in this folder.
- Automatic checks: all of the worker's checks pass at this head. Dependency check: `depcheck: 35 roadmaps, 261 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exits with status 0 and prints nothing.
- Changes outside the folder: against the base, none beyond the nine sibling folders and the family index, which are the pull request's own (16 files in all).

Overlap check: read ThetaLiftChainsAndTheSeesawIdentity, OneSidedPrimeSumBoundsAndAdmissibleData and the ShortGRH index (at this head), and LocalGainOfThetaChains (open) as in the previous review; nothing shared beyond the Poincaré map and the chain identity, owned by ThetaLiftChainsAndTheSeesawIdentity (2.19, 3.20, 4.2) and cited from here. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 0 passages compared with 0 sources (the folder has no changed passage); largest share [ShortProof], as in the previous review (not recounted). No layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 1–5 are the divisibility and size half of Theorem A of OneSidedPrimeSumBoundsAndAdmissibleData, part of the formal proof [ShortProof] (2026) of a zero-free half-plane for Dirichlet L-functions; inputs adapt Stepanov's method (Bombieri 1973), Borel 1963, Green 1980, Benson–Doty 2009. Rests on the README and its References.

## Not verifiable

- The fifteen seeded targets (1.2, 1.6, 1.14, 2.1, 2.5, 2.9, 3.2, 3.6, 3.7, 4.2, 4.3, 4.6, 4.7, 5.4, 5.7) lie in text the change neither touches nor affects; under the rules of an incremental re-review they were not checked against [ShortProof].
- The description's figures for the GRH target list (102 areas, 149 roadmaps, 2,705 items) concern the umbrella files, not this folder, and were not recomputed.
- The description's account of how the change was checked (two readers) cannot be checked from the files.

## Source issues

- none

## For the human reviewers

- Scope: the README's locators go overwhelmingly to [ShortProof], an unpublished formal Lean proof in a public repository, the route this family follows; the four published works are cited for adapted lemmas only (README, References).
- Licence: the licence of the [ShortProof] repository was not checked in this review.
- Naming: the supplier titled "theta lift chains and the seesaw identity" calls its main identity "the chain identity" and says it is not the seesaw identity of the literature; the description leaves renaming the folder to reviewers.
