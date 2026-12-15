# Review of BunGAndNewtonStrata (pull request #4629 at 2722446)

**Verdict:** accepted

**Summary.** An incremental re-review of 4 changed lines since `cfadc92`: the two small corrections of the previous review are repaired, and both repairs are correct. The supplier contract now lists "Slope-dependent cohomology vanishing" under VectorBundlesAndIsocrystals Layer 5, where the unit stands at this head, and the Kot97 reference cites the published article by its DOI. Accepted, with one small correction (the description's entry for this folder does not mention these two changes) and one format note, none blocking; nothing is left for a human to decide.

## C01 — The description's entry for BunGAndNewtonStrata does not state the two passages this head corrects

The entry reads "BunGAndNewtonStrata: no layer is divided. Its citations of VectorBundlesAndIsocrystals Layers 4 and 6 in §§1.20, 2.8, 3.10 and 4.8 name §4.2 and §6.1. Its other citations of that roadmap stay layer citations, …". Each of these claims holds at this head, but the folder now differs from `main` in two further lines that the entry leaves out, so a reader of the description does not learn of them: the supplier contract for VectorBundlesAndIsocrystals (line 1881) and the Kot97 entry of the References (line 1902).

A sentence at the end of the entry, in the form the other entries use, would cover it: "Two passages are also corrected: the supplier contract lists “Slope-dependent cohomology vanishing” under VectorBundlesAndIsocrystals Layer 5, where this pull request moves it, and the References cite Kot97 as published (Compositio Mathematica 109 (1997), 255–339) by its DOI, in place of a link to a third party's copy."

## N01 — Untouched text: the *Needs:* lines of §§1.46 and 1.47 leave out sections that their Checks cite

- §1.46: its Checks cite §§1.11, 1.36 and 1.38 and EndoscopicTransferAndUnitaryTraceComparison §1.14; none is in its *Needs:* line (line 1045).
- §1.47: its first Check cites §1.42, which is not in its *Needs:* line (line 1064).

List them, or mark them "(Checks only)". This pull request touches neither section.

## Previous findings

The previous review, of `cfadc92`, had no finding.

- C01 (contract lists “Slope-dependent cohomology vanishing” under Layer 6) — repaired: "Layer 5, “Two-term Banach–Colmez geometry”, “Ordinary Banach–Colmez properness”, “Quotients by contracting automorphisms” and “Slope-dependent cohomology vanishing”: …"; the Layer 6 list ends at "“Slope-zero bundles and E-local systems”: the family inputs".
- C02 (Kot97 link to a third party's copy) — repaired: "Robert Kottwitz, *Isocrystals with additional structure II*, Compositio Mathematica 109 (1997), 255–339, DOI 10.1023/A:1000102604688".
- N01 (*Needs:* lines of §§1.46 and 1.47) — not repaired; untouched text. Raised again as N01.

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| Contract line for VectorBundlesAndIsocrystals Layer 5: "the vanishing of `H⁰` for negative slopes and the local vanishing of `H¹` for nonnegative slopes" (the supplier's “Slope-dependent cohomology vanishing”, FS II.3.4) | `O(−1)`, `O`, `O(1)` on `X_C`; `O` on `X_S` for general `S` | `H⁰(O(−1))=0`; `H¹(X_C,O)=0`; `H¹(X_C,O(1))=0`; `H¹(O(−1))=C/E≠0`; `H¹(X_S,O)=H¹_proét(S,E)` can be nonzero, zero after a pro-étale cover | holds; "local" is needed and is there; negative slope gives no `H¹` vanishing and none is claimed |
| Kot97 entry of the References | Crossref record of the DOI | title "Isocrystals with additional structure. II", Compositio Mathematica, volume 109, pages 255–339, print date 1997, author Kottwitz | entry agrees on every field |
| The README's page locators into Kot97 after the change of link | §4.3–4.4 pp. 268–269; §4.13 pp. 274–275; §5.1 pp. 278–280; 6.5.1 p. 287 | all lie in 255–339, the printed range of the journal article | the locators are printed pages of the version now listed |

The rows for the other statements stand as in the previous review, of `cfadc92`: the diff changes no statement.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| supplier contract | VectorBundlesAndIsocrystals Layer 5, “Slope-dependent cohomology vanishing” | yes: a `####` unit of Layer 5 at this head, after “Étale positive-slope presentations” | yes: `H⁰=0` for negative slopes, `H¹=0` after a pro-étale cover for nonnegative slopes | repaired |
| supplier contract | VectorBundlesAndIsocrystals Layer 5, “Two-term Banach–Colmez geometry”, “Ordinary Banach–Colmez properness”, “Quotients by contracting automorphisms” | yes, all three in Layer 5 (the last two under §5.2) | yes | unchanged |
| supplier contract | VectorBundlesAndIsocrystals Layer 6, “Upper semicontinuity of geometric HN polygons”, “Relative HN filtration and pro-étale splitting”, “Slope-zero bundles and E-local systems” | yes, the three units of §6.1 | yes | list now ends here |

- Changed lines read: 2 of 2 (lines 1881 and 1902), word by word against `cfadc92`; nothing else in the folder changed, and `Suggested.lean` is unchanged since the merge base.
- Titles of the changed contract line resolved in VectorBundlesAndIsocrystals at this head: 7 of 7 in the layer the line names.
- Description against the head, the entry for this folder: "no layer is divided" (0 headings removed or added); the six rewritten citations in §§1.20, 2.8, 3.10 and 4.8 are the six hunks' lines there; the two further changed lines are not mentioned (C01). The title describes the pull request as a whole and nothing in this folder contradicts it.
- Record: no layer, heading or id removed or retitled against the merge base (16 changed lines, 8 insertions and 8 deletions, all in the README).
- Seeded sample: every target is untouched text that the earlier reviews read; none falls in the two changed lines.
- Automatic checks: all passed. Dependency check output: `depcheck: 32 roadmaps, 133 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/BunGAndNewtonStrata/Suggested.lean` gives two `declaration uses sorry` warnings (lines 102 and 131) and nothing else.
- Other open pull request changing this folder: the meta pull request marking the core roadmaps; its head and this one merge cleanly.

Overlap check: read HeckeStacksAndLocalShtukas, IgusaVarietiesAndTorsionConcentration and AdmissiblePairsAndPadicHodgeStructures; nothing shared. The change adds no object; the three roadmaps cite this one for `B(G)`, `J_b` and `Bun_G` without owning them.

Source independence: changed passages only. 1 passage compared with 1 source (the contract's clause on `H⁰` and `H¹` against FS Proposition II.3.4 as the supplier states it), none shared: a dozen words that the mathematics forces. Largest share of the README's source lines: FS, 30 of 81. Arrangement not compared: no layer is added, removed or reordered.

Research link: Layers 2–4 build the geometry of Bun_G from Fargues–Scholze (Geometrization of the local Langlands correspondence, 2021, Chapters III and V) on Kottwitz's B(G) (1985, 1997); HeckeStacksAndLocalShtukas consumes them. This rests on the README's summary and on FS Chapters III and V as read in an earlier review.

## Not verifiable

- Kot97's text at the journal: not opened (the published article is cited by its locators); only the bibliographic record of the DOI was compared.
- FS page numbers in the copy the References list (the author's page): not compared. In arXiv v4 the cited items fall on the pages the README gives.
- The description beyond the point where its quoted text is cut (inside the list of folders, after this folder's entry): not read.

## Source issues

- none

## For the human reviewers

- none
