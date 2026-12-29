# Review of ClassicalGroups (pull request #4629 at 5ec944d)
Folder: `TauCetiRoadmap/RepresentationTheory/ClassicalGroups/`
**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines in the folder since `ff00df2`, which this round spends on the pull request's title and description: what they say of this roadmap ("RepresentationTheory/ClassicalGroups: 6A → 6", text moved and only the *Needs:* paragraphs rewritten, sections in the order of their needs) agrees with the folder's change against `main`, and the counts the description gives for the whole pull request were recomputed and agree. Accepted, with no finding. One small correction and two format notes of the previous review are not taken up and are written again; none blocks, and nothing is left for a human to decide.

## C01 — In the *Needs:* paragraph of §6A.6 (README line 1890), "SemisimpleAlgebras Layers 1/3" is read as Layer 1 alone, so the density theorem the section uses is not among its recorded needs.

§6A.6 proves the external restriction to `H_det` irreducible "by Burnside's density theorem" and identifies the generated image with `End(V)⊗End(W)`; that is SemisimpleAlgebras Layer 3 (§3.1, Density). Read with the repository's citation reader, line 1890 gives one supplier citation, SemisimpleAlgebras Layer 1; with the words changed to "SemisimpleAlgebras Layers 1 and 3" on a trial copy it gives Layer 1 and Layer 3. The words are `main`'s, but this pull request made §6A.6 a section that is scheduled alone and wrote the opening of this paragraph, so the section would be scheduled without its density input. Writing "SemisimpleAlgebras Layers 1 and 3" repairs it.

## N01 — The *Needs:* line of §6A.2 (line 1678) writes `SpecialLinearGroup.diagonal_transvection_induction'` without its namespace.

The Mathlib name is `Matrix.SpecialLinearGroup.diagonal_transvection_induction'` (`Mathlib/LinearAlgebra/Matrix/SpecialLinearGroup.lean`).

## N02 — Three bold labels no longer fit the headings above them.

The labels opening §6A.1 (line 1619) and §6A.6 (line 1835) repeat their new headings word for word, and the label opening §6A.4, "Category and complete classification" (line 1721), names a classification that now stands in §6A.5. The two repeated labels could go and the third could read "The analytic category".

## Previous findings

- The previous review, of `ff00df2`, had no finding (no R-numbered remark). Its C01 — not repaired: line 1890 still reads "and SemisimpleAlgebras Layers 1/3 on the actual two module carriers"; written again as C01. Its N01 and N02 — not taken up: lines 1678, 1619, 1721 and 1835 are unchanged; written again.

## Verified sound

| Statement | Instances tried | Values computed (left / right) | Result | Change |
|---|---|---|---|---|
| Description: "RepresentationTheory/ClassicalGroups: 6A → 6" | headings `### 6A.n` at this head and at the merge base | head: 6 (6A.1–6A.6) / merge base: 0; layers removed, retitled or added: 0 | agrees | none |
| Description: "Text is moved, not rewritten, except the *Needs:* paragraphs" | the 38 changed lines of the folder against `b25317f` | 28 added: 6 headings with blank lines, the §6A.2 sentence (the 4 lines deleted from §6A.5, word for word), 6 *Needs:* lines; 10 removed: those 4 and 6 *Needs:* lines | agrees | none |
| Description: "A section comes after the ones it needs" | *Needs:* edges of §§6A.1–6A.6 | 6A.3→6A.1, 6A.2; 6A.4→6A.1; 6A.5→6A.1–6A.4; 6A.6→6A.1, Layer 3; forward edges: 0 | agrees | none |
| Description: 2469 fingerprints in 86 roadmaps, 2421 editorial and 48 strengthened | the pull request's record file | 85 roadmap entries, `sections` summing to 2421, all editorial (ClassicalGroups: 1) / 48 section entries, all strengthened; 2421+48 = 2469; 86 distinct roadmaps | agrees | none |
| Description: "changes 91 READMEs and 15 `Suggested.lean` files and adds the classification file" | changed paths against `main` | 91 / 15 / 1 other path, the record file | agrees | none |
| §6A.6 *Needs:* "SemisimpleAlgebras Layers 1/3" (C01) | the citation reader on line 1890, head and trial wording | head: Layer 1 only / "Layers 1 and 3": Layers 1 and 3; SemisimpleAlgebras on `main` has §3.1 Density | edge to Layer 3 not read | C01 |

The rows of the previous review for the statements and Checks of §§6A.1–6A.6 stand as in the previous review, of `ff00df2`: the folder has not changed since.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6A.6 | SemisimpleAlgebras Layers 1/3 | yes, on main (§1.1 Schur's lemma, §3.1 Density) | yes | Layer 3 edge not read: C01 |

- Folder against `ff00df2`: 0 changed lines; `Suggested.lean` and the family index equal `main`'s. The files changed elsewhere since `ff00df2` all lie in folders named as the pull request's own; no path changes outside them.
- Automatic checks: all passed. Dependency check: `depcheck: 170 roadmaps, 1171 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean`: 25 `declaration uses sorry` warnings, nothing else.
- Library declarations opened at the pin: 2, `Matrix.diagonal_transvection_induction_of_det_ne_zero` (`Mathlib/LinearAlgebra/Matrix/Transvection.lean`) and `Matrix.SpecialLinearGroup.diagonal_transvection_induction'` (`Mathlib/LinearAlgebra/Matrix/SpecialLinearGroup.lean`).
- Cross-roadmap citations resolved: 1 (table); the citation tool lists none of the README's as found nowhere.
- Source locators checked: 0. No passage changed, so none of the seeded sample falls in a changed passage, and the README flags no locator as unverified.
- Pull request text: the title and the general paragraph hold for this folder; the entry for this roadmap names no change of statement, and there is none. `metadata.toml` of the family has `core = true`.
- Filed text: none found.

Overlap check: read SchurWeyl, LieHighestWeight, TensorProductCombinatorics; only TensorProductCombinatorics shares objects with Layer 6A: the diagonal-overgroup classification and restrictions are owned here and consumed by its §2.7. Of the two other open pull requests that change this roadmap, one merges cleanly with this head and the other conflicts in other folders and is named in the merge-order block.

Source independence: changed passages only; 0 passages compared with 0 sources, since the folder has not changed since `ff00df2`; no layer added, removed or reordered, so contents not compared; largest share of the README's locators: Molev (2002); independent.

Research link: Layer 6A supplies the subgroup and restriction comparison that TensorProductCombinatorics §2.7 combines with hive counts; the Gelfand–Tsetlin layers state the bases surveyed by Molev (2002). Rests on the README's References and on TensorProductCombinatorics' README.

Scope: mainstream mathematics — the change adds no target and no source (a division of one layer into sections). The roadmap's headlines are the classical highest-weight, character and branching theorems of Fulton–Harris (Springer GTM 129, 1991) and Molev's survey (Handbook of Algebra, Elsevier; the arXiv copy read says so); venues as the README's References give them, Molev's from its first page.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds given in the pull request's fingerprint-change record: the head conflicts with `main` (in the READMEs of PadicHodgeTheory, PeriodsAndSpecialValues, ReductiveGroups and SchemeAndStackFoundations, none in this folder), so no fingerprint report could be made and the kinds were not compared; only the record's counts were added up.
- The description's count of thirty-nine divided layers: its list can be counted in more than one way (Layer 5 of VectorBundlesAndIsocrystals, the two halves of EllipticCurves 4.5), so it was not confirmed or refuted; it does not bear on this folder.

## Source issues

- none

## For the human reviewers

- none
