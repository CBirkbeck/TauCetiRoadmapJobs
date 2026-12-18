# Review of AutomorphicCongruences (pull request #4629 at d6ad8f0)

**Verdict:** accepted

**Summary.** An incremental re-review of one changed line since `2722446`: the supplier contract from Mathlib now names the commit the manifest pins, which repairs the previous review's small correction, and the pull request's description states that change. There are no findings and no small corrections; one format note, carried from the previous review in untouched text, does not block. Nothing is left for a human to decide.

## N01 — §3.5's text names PadicLocalLanglandsForGL2Qp §5.9, its *Needs:* line does not

Carried unchanged: the hypothesis paragraph of §3.5 (line 1212) takes the projective envelope and its removal from `Hom` from PadicLocalLanglandsForGL2Qp §§5.8–5.9; the *Needs:* line (line 1224) lists §§5.5 and 5.8 only. Add §5.9 there, or say that the removal from `Hom` is used in §3.7 only.

## Deferred findings

- D01 — stands

## Previous findings

The previous review, of `2722446`, had no findings (no R-numbered remark); its small correction and its format note are accounted for here.

- C01 — repaired: line 2233 now reads "The dependency pin is Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52`", the commit of the manifest at this head; nothing else in the paragraph changed.
- N01 — not repaired: line 1224 still lists PadicLocalLanglandsForGL2Qp §§5.5 and 5.8 only; written again as N01 above.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Contract from Mathlib (line 2233): the named pin and the declarations it lists | manifest at this head; the pinned Mathlib checkout | manifest `9a422c5b…8e52` = README `9a422c5b…8e52` = checkout head; `coeff_charpolyRev_eq_neg_trace` in `LinearAlgebra/Matrix/Charpoly/Coeff.lean`; `quotientKerEquivOfSurjective`, `…_apply_mk` in `RingTheory/Ideal/Quotient/Operations.lean`; `span_singleton_mul_left_unit`, `mem_comap`, `map_span`, `IsRegularLocalRing` found | hash and names agree with the pin | none |
| Contract from Tau Ceti (line 2239): the named pin | manifest at this head | manifest `f98bd9c3…3008` = README `f98bd9c3…3008` | equal | none |
| Record (layers and items) | merge base `05dde72` against head | 9 layers both sides, 0 ids lacking, 0 retitled; folder diff 9 insertions, 9 deletions (eight citation items and the Mathlib hash) | kept | none |

The diff since `2722446` changes no statement; the rows of the previous reviews for untouched statements stand as in the previous review, of `2722446`.

No section's *Needs:* line or supplier citation changed since `2722446`, so there is no row to add to the table of supplier citations; the four rows of the previous review (§§1.8, 2.6, 3.2, 3.3) stand.

- Pull request text: the title, the opening paragraphs and the entry for this roadmap were read against the head and against the folder's change from the merge base. The entry's last sentence, "Its supplier contract for Mathlib names the pinned Mathlib commit, `9a422c5`, in place of `f6090c7`", states the one change made since `2722446`; the citation clauses were matched to lines by the previous review and those lines are unchanged. "No layer is divided" agrees with 0 headings added or removed. No sentence is contradicted and no change of the folder is unstated.
- Source locators checked against the text: 0; the changed line cites no source, so none of the fifteen seeded targets falls in it, and the README flags no locator as unverified.
- Library declarations opened at the pin: 7 by name and file (the row above); the 18 names of the paragraph's list were all found at `9a422c5` by the previous review, and the checkout is that commit.
- Cross-roadmap citations resolved: none changed; the tool that lists citations found nowhere lists none for this README.
- Automatic checks: all pass on this head; the notes are the bare `import Mathlib` and the nineteen inherited supplier gaps (D01). Dependency check: `depcheck: 41 roadmaps, 166 edges, 0 problem(s)`, no UPWARD or CYCLE line. `lake env lean` on `Suggested.lean` exits 0 with no message; the file declares nothing, so there is no signature to compare and no one-tactic probe to run.
- Changes outside the folder: the pull request's 108 changed files against its merge base all lie under `TauCetiRoadmap/`, in roadmap folders reviewed on their own; none in the repository's tooling or top-level files.
- Overlap: one other open pull request changes this roadmap and merges cleanly with this one; no cited id is dropped by an open pull request; this pull request drops no id of this roadmap. The ids two open pull requests both add (IgusaVarietiesAndTorsionConcentrationPartII §§9.7, 11.10, 11.11; ReductiveGroups §3A.8) belong to other folders' reviews: the second to merge renumbers its addition and its citations.
- Overlap check: read ModularIwasawaMainConjectures, ModularIwasawaMainConjecturesPartII, BeilinsonFlach; shared objects are the SU and FW divisibilities and Nakamura's zeta morphism (owner: this roadmap, §§1.11, 2.21, 3.7–3.9) and the general Beilinson–Flach classes (owner: BeilinsonFlach; §§2.15–2.16 here are the CM specialization). Nothing changed since the previous review.

Source independence: changed passages only; 1 passage compared (the Mathlib contract's opening sentence, which is about the library and has no source), 0 sources, none shared; largest share FW, 44 of 178 linked locators (as counted at `0c812c7`); contents not compared, since no layer is added, removed or reordered.

Research link: Layers 1–3 carry the Eisenstein-congruence divisibilities of Skinner–Urban (2014), Castella–Liu–Wan (2021) and Fouquet–Wan (2021) towards the Iwasawa main conjectures for GL₂; Layers 5–7 those of Wan (2015) and Burungale–Castella–Skinner (2024). Rests on the README and the previous review's reading of FW p. 24.

Scope: mainstream mathematics — number theory (Iwasawa main conjectures for GL₂). Wan, Forum Math. Sigma 3 (2015), e18, venue read on the article's first page; Skinner–Urban, Invent. Math. 195 (2014), and Kato, Astérisque 295 (2004), as the README gives them; Castella–Liu–Wan, Fouquet–Wan and Burungale–Castella–Skinner read as arXiv preprints resting on these.

The scope check was made in full, since the previous report has no such line. Field: number theory. Published mathematics: the venues above; the three preprints (arXiv:2109.08375v1, 2107.13726v3, 2405.00270v2, each identified from its first page) state their results in the notions of the refereed sources. Personal mathematics: none of the cited authors is the pull request's author. Importance and fit: the headline targets are the divisibilities in the Iwasawa main conjectures that Kato's Euler system bounds from the other side; the lowest rung rests on continuous cohomology and characteristic ideals, which the pinned Tau Ceti has, while Selmer groups over Iwasawa towers and p-adic L-functions are not yet formalised. The diff adds no section, target or source.

## Not verifiable

- The description is quoted to this review up to a cut; the opening paragraphs and the entry for this roadmap lie before it, and what follows the cut was not read.
- The journal of Skinner–Urban could not be read from the text held (an author manuscript without a journal header), nor that of Burungale–Castella–Skinner (the arXiv version); both are given as the README's references give them.

## Source issues

- none

## For the human reviewers

- none
