# Review of AutomorphicCongruences (pull request #4629 at 7bbc75a)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `d6ad8f0`, and this round read the pull request's title and description against the head. Every clause of the description's entry for this roadmap, and the general statements that bear on it, agree with the folder's change from the merge base. There are no findings and no small corrections; one format note, carried from the previous review in untouched text, does not block. Nothing is left for a human to decide.

## N01 — §3.5's text names PadicLocalLanglandsForGL2Qp §5.9, its *Needs:* line does not

Carried unchanged: the hypothesis paragraph of §3.5 (line 1212) takes the projective envelope and its removal from `Hom` from PadicLocalLanglandsForGL2Qp §§5.8–5.9; the *Needs:* line (line 1224) lists §§5.5 and 5.8 only. Add §5.9 there, or say that the removal from `Hom` is used in §3.7 only.

## Deferred findings

- D01 — stands

## Previous findings

The previous review, of `d6ad8f0`, had no findings (no R-numbered remark) and no small correction; its format note is accounted for here.

- N01 — not repaired: line 1224 still lists PadicLocalLanglandsForGL2Qp §§5.5 and 5.8 only; written again as N01 above.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Description: "citations of … Layer AG2.5 by the title of §AG2.5.4, in §1.8's *Needs:* paragraph, Layer 1's Dependencies and the supplier contract, name that section" | folder diff from merge base `05dde72` | lines 509, 572, 2285: `Layer AG2.5` → `§AG2.5.4`, 3 of 3; supplier heading "AG2.5.4 Unramifiedness and the good-prime polynomial" on main | agrees | none |
| Description: "*Needs:* paragraphs of §§1.8 and 2.6 cite §AG2.6.3" | same diff | lines 509, 714: `Layer AG2.6` → `§AG2.6.3`, 2 of 2; heading "AG2.6.3 Polarized admissibility at the coefficient prime" on main | agrees | none |
| Description: §S6.3 "in §3.2's hypotheses and *Needs:* paragraph, in the scope table and in the import sentence of the supplier contract" | same diff | lines 1144, 1154, 2218, 2357: 4 of 4; heading "S6.3 Serre's modularity conjecture, strong form" at this head | agrees | none |
| Description: citations that "stay layer citations" | head README | `Layer AG2.6` at 572, 1099, 2285; scope row 2215 "Layers AG2.2, AG2.5, AG2.6"; `Layer S6` at 1172 (§3.3), 1387 (Layer 3 Dependencies), 2357 (residual modularity); `Layer AG2.2` 5 times, no `AG2.2.n` | agrees | none |
| Description: Mathlib contract names `9a422c5` in place of `f6090c7`; "no layer is divided" | diff line 2233; manifest | README `9a422c5b…8e52` = manifest Mathlib rev; headings removed 0, added 0; 9 insertions, 9 deletions = the nine lines above | agrees | none |
| Description, general: "91 changed READMEs", "merge base `05dde72`", main "last merged on 2026-12-16" | `git diff --name-only`, `git merge-base`, merge log | 91 README files changed; merge base `05dde72c`; last merge of main dated 16 Dec 2026 | agrees | none |

The folder did not change since `d6ad8f0`, so no statement changed; the rows of the previous reviews for untouched statements stand as in the previous review, of `d6ad8f0`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (none changed since `d6ad8f0`) | — | — | — | the rows of the earlier review for §§1.8, 2.6, 3.2, 3.3 stand; the three section headings they rest on were found again (rows above) |

- Pull request text: the title, the two opening paragraphs and the entry for this roadmap were read clause by clause against the nine changed lines and the head; no sentence is contradicted and no change of the folder is unstated (it revises a roadmap on main, changes nine citation lines, removes no section, headline or declaration, adds no supplier). The title describes the pull request as a whole; the entry says that no layer of this roadmap is divided.
- Source locators checked against the text: 0; no line changed, so none of the fifteen seeded targets falls in a changed passage, and the README flags no locator as unverified.
- Library declarations opened at the pin: 0 new; the Mathlib and Tau Ceti hashes of the manifest were compared with the README's again (equal).
- Cross-roadmap citations resolved: 3 section headings (AutomorphicGaloisRepresentationsPartII §§AG2.5.4 and AG2.6.3 on main, SerreModularityByCompatibleSystems §S6.3 at this head); the tool that lists citations found nowhere lists none for this README.
- Automatic checks: all pass on this head; the notes are the bare `import Mathlib` and the nineteen inherited supplier gaps (D01). Dependency check: `depcheck: 43 roadmaps, 176 edges, 0 problem(s)`, no UPWARD or CYCLE line. `lake env lean` on `Suggested.lean` exits 0 with no message; the file declares nothing, so there is no signature to compare and no one-tactic probe to run.
- Changes outside the folder since `d6ad8f0`: three files, in DiamondsAndVStacksPartII and EllipticCurveModularity, folders of this pull request reviewed on their own; this README cites neither roadmap's changed passages. No changed file lies outside `TauCetiRoadmap/`.
- Overlap: one other open pull request changes this roadmap and merges cleanly with this one; no cited id is dropped by an open pull request; this pull request drops no id of this roadmap. The ids two open pull requests both add (IgusaVarietiesAndTorsionConcentrationPartII §§9.7, 11.10, 11.11; ReductiveGroups §3A.8) belong to other folders' reviews: the second to merge renumbers its addition and its citations.
- Overlap check: read ModularIwasawaMainConjectures, ModularIwasawaMainConjecturesPartII, BeilinsonFlach; shared objects are the SU and FW divisibilities and Nakamura's zeta morphism (owner: this roadmap, §§1.11, 2.21, 3.7–3.9) and the general Beilinson–Flach classes (owner: BeilinsonFlach; §§2.15–2.16 here are the CM specialization). Nothing changed since the previous review.

Source independence: changed passages only; 0 passages compared with 0 sources, since no line of the folder changed; largest share FW, 44 of 178 linked locators (as counted at `0c812c7`); contents not compared, since no layer is added, removed or reordered.

Research link: Layers 1–3 carry the Eisenstein-congruence divisibilities of Skinner–Urban (2014), Castella–Liu–Wan (2021) and Fouquet–Wan (2021) towards the Iwasawa main conjectures for GL₂; Layers 5–7 those of Wan (2015) and Burungale–Castella–Skinner (2024). Rests on the README and the previous review's reading of FW p. 24.

Scope: mainstream mathematics — number theory (Iwasawa main conjectures for GL₂). Wan, Forum Math. Sigma 3 (2015), e18, venue read on the article's first page; Skinner–Urban, Invent. Math. 195 (2014), and Kato, Astérisque 295 (2004), as the README gives them; Castella–Liu–Wan, Fouquet–Wan and Burungale–Castella–Skinner read as arXiv preprints resting on these.

## Not verifiable

- The description is quoted to this review up to a cut; the opening paragraphs and the entry for this roadmap lie before it, and what follows the cut was not read.
- The counts the description reports from the repository's section checker (CYCLE, UNRESOLVED, HELD, NO-NEEDS, UNSECTIONED and SLUG lines) were not recomputed; none of the lines it singles out concerns this roadmap.

## Source issues

- none

## For the human reviewers

- none
