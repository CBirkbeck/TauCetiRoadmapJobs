# Review of AutomorphicCongruences (pull request #4629 at ff00df2)

**Verdict:** accepted

**Summary.** An incremental re-review of 51 changed lines since `7bbc75a`: all of them are in `PROGRESS.md`, `STATUS.md` and `metadata.toml` and came in with a merge of `main`; `README.md` and `Suggested.lean` did not change, and the pull request's own change to the folder is still the nine citation lines of the README. The description's sentences about this roadmap agree with the head. There are no findings and no small corrections; one format note, on text the pull request does not touch, does not block. Nothing is left for a human to decide.

## N01 — Untouched text: README.md §3.5, line 1224: the text names PadicLocalLanglandsForGL2Qp §5.9, the *Needs:* line does not

The hypothesis paragraph of §3.5 (line 1212) takes the projective envelope and its removal from `Hom` from PadicLocalLanglandsForGL2Qp §§5.8–5.9; the *Needs:* line (line 1224) lists §§5.5 and 5.8 only. Adding §5.9 there, or saying that the removal from `Hom` is used in §3.7 only, would settle it. This pull request does not change §3.5; the point is for a separate pull request.

## Deferred findings

- D01 — stands

## Previous findings

The previous review, of `7bbc75a`, had no finding and no small correction; its format note is accounted for here.

- N01 — not repaired: line 1224 still lists PadicLocalLanglandsForGL2Qp §§5.5 and 5.8 only; written again as N01 above, as untouched text.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Supplier contract for Mathlib (line 2233): "The dependency pin is Mathlib `9a422c5…`" | manifest at this head; manifest diff since `7bbc75a` | manifest Mathlib rev `9a422c5b…8e52` = README; Tau Ceti rev `f98bd9c3…3008` = README line 2239; manifest unchanged since `7bbc75a` | agrees | none |
| `metadata.toml`: `core = true` | topic and subject | topic `math.NT`; number theory is a core area; file identical to `main`'s | correct | none |
| Description: "Against `main` this pull request changes 91 READMEs and 15 `Suggested.lean` files and adds the classification file" | three-dot diff against `origin/main` | 91 `README.md`, 15 `Suggested.lean`; one file outside `TauCetiRoadmap/`, the fingerprint-change record | agrees | none |
| Description: "AutomorphicCongruences' contract for Mathlib names the current pin"; "In the other changed READMEs only citations change" | folder diff from merge base `b25317f` | 9 insertions, 9 deletions: line 2233 the pin; lines 509, 572, 714, 1144, 1154, 2218, 2285, 2357 citations (`§AG2.5.4`, `§AG2.6.3`, `§S6.3`); headings 0 removed, 0 added | agrees | none |

`README.md` and `Suggested.lean` did not change since `7bbc75a`, so no statement changed; the rows of the previous reviews for untouched statements stand as in the previous review, of `7bbc75a`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (none changed since `7bbc75a`) | — | — | — | the headings the pull request's nine lines cite were found again at this head: AutomorphicGaloisRepresentationsPartII "AG2.5.4 Unramifiedness and the good-prime polynomial" and "AG2.6.3 Polarized admissibility at the coefficient prime", SerreModularityByCompatibleSystems "S6.3 Serre's modularity conjecture, strong form"; the earlier rows for §§1.8, 2.6, 3.2 and 3.3 stand |

- Changed files since `7bbc75a`: `PROGRESS.md` (9 lines added), `STATUS.md` (41 lines) and `metadata.toml` (1 line); each is identical to `main`'s copy at this head, so none is the pull request's text. `STATUS.md` and `PROGRESS.md` are generated progress records and add no section, target or source.
- Pull request text: the title, the opening paragraphs, the sentence on this roadmap's Mathlib contract, the paragraph on citations and the closing count were read against the head and the folder's change from the merge base `b25317f`; no sentence is contradicted and no change of the folder is unstated (it revises a roadmap on main, removes no section, headline or declaration, adds no supplier).
- Source locators checked against the text: 0; no line of the README changed, so none of the fifteen seeded targets falls in a changed passage, and the README flags no locator as unverified.
- Library declarations opened at the pin: 0 new; the pins of the manifest were compared with the README's (equal).
- Cross-roadmap citations resolved: 3 section headings (above); the tool that lists citations found nowhere lists none for this README.
- Automatic checks: all pass on this head; the notes are the bare `import Mathlib` and the nineteen supplier gaps inherited from main (D01). Dependency check: `depcheck: 110 roadmaps, 533 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`. `lake env lean` on `Suggested.lean` exits 0 with no message; the file declares nothing, so there is no signature to compare and no one-tactic probe to run.
- Overlap: one other open pull request changes this roadmap; the two conflict in PeriodsAndSpecialValues' README, another folder with a review of its own, and the description gives the rule for the order. No cited id is dropped by an open pull request, none is defined only by an open revision, and this pull request drops no id of this roadmap. The ids that several open pull requests add (ReductiveGroups §3A.8; SchemeAndStackFoundations §§0.32–0.34) belong to other folders' reviews: the second to merge renumbers its addition and its citations.
- Overlap check: read ModularIwasawaMainConjectures, ModularIwasawaMainConjecturesPartII, BeilinsonFlach; shared objects are the SU and FW divisibilities and Nakamura's zeta morphism (owner: this roadmap, §§1.11, 2.21, 3.7–3.9) and the general Beilinson–Flach classes (owner: BeilinsonFlach; §§2.15–2.16 here are the CM specialization). Nothing changed since the previous review.

Source independence: changed passages only; 0 passages compared with 0 sources, since no line of the README or of `Suggested.lean` changed and the changed files cite no source passage; largest share FW, 44 of 178 linked locators (as counted at `0c812c7`); contents not compared, since no layer is added, removed or reordered.

Research link: Layers 1–3 carry the Eisenstein-congruence divisibilities of Skinner–Urban (2014), Castella–Liu–Wan (2021) and Fouquet–Wan (2021) towards the Iwasawa main conjectures for GL₂; Layers 5–7 those of Wan (2015) and Burungale–Castella–Skinner (2024). Rests on the README and the previous review's reading of FW p. 24.

Scope: mainstream mathematics — number theory (Iwasawa main conjectures for GL₂). Wan, Forum Math. Sigma 3 (2015), e18, venue read on the article's first page; Skinner–Urban, Invent. Math. 195 (2014), and Kato, Astérisque 295 (2004), as the README gives them; Castella–Liu–Wan, Fouquet–Wan and Burungale–Castella–Skinner read as arXiv preprints resting on these.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint report could not be made, so the kinds the pull request's fingerprint-change record gives were not checked.
- The counts the description reports of sections and roadmaps whose fingerprint changed (2468 sections, 86 roadmaps, 2420 editorial and 48 strengthened) were not recomputed; none of the sections it singles out is this roadmap's.

## Source issues

- none

## For the human reviewers

- none
