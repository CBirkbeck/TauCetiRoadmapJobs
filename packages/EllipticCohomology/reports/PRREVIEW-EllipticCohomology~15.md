# Review of EllipticCohomology (pull request #5314 at 6874ec7)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder `TauCetiRoadmap/EllipticCohomology/` has not changed since `c153c4a` (0 lines), so this round read the pull request's title and description against the head. The one small correction of the previous review, that the description stated no order with the open pull request #4629, which divides this README's layers into sections, is repaired: the description now has a paragraph on it, and each of its claims was checked against the two heads. There is no finding, no small correction and no format note; the folder is accepted, and nothing is left for a human to decide.

## Previous findings

- The previous review (of `c153c4a`) had no finding (no R-numbered point).
- C01 of that review — repaired: the description's paragraph "Other open pull requests that edit these READMEs" names #4629, says the EllipticCohomology READMEs of the two heads merge without conflict, and says "Whichever of this pull request and #4629 merges second gets `main` merged in".

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| E4.U Check, change of κ̄_S (seeded sample; untouched text) | ℤ/8 with generator g; κ̄_S↦5κ̄_S | 4·5g=20g=4g; 4z=0 in ℤ/8 iff z∈{0,2,4,6}, so 4y=4g has the 4 solutions g,3g,5g,7g; 5 is a unit mod 8 | holds; agrees with CDvN Proposition 5.9 and Lemma 5.7 | none |
| Description: the two README heads merge without conflict | three-way merge of this head's README and #4629's over `main`'s | merge completes with 0 conflict hunks | description true | none |
| Description: after such a merge Layer 2 item 6 lies in #4629's §2.7, Layer 5 items 1–3 in its §5.3 | headings of the merged text | item 6 lies between `### 2.7 … (E2.7)` and Layer 2's Examples; items 1–3 between `### 5.3 … (E5.3)` and Layer 5's Examples | description true | none |
| Description: labels E2.6, E5.1–E5.3 collide with #4629's tags | both READMEs | this head: "E2.6" in Layers 3, 6 and the consumers paragraph, "E5.1–E5.3" in the consumers and contracts; #4629: `### 2.6 Landweber-exact … (E2.6)`, `### 5.1`–`### 5.3 (E5.1–E5.3)`; ChromaticHomotopyTheory's contract says "E2.6's at every finite height" | description true | none |
| Description: counts for this folder | change against the merge base | 314 insertions, 0 deletions; 6 units (E2 item 6, E3 item 1, E5 items 1–3, E6 item 1); 1 heading added (`From TauCetiRoadmap.EnhancedDerivedSheaves`); 0 Lean declarations changed | description's table and "New supplier row" note agree | none |
| Description: totals | 12 citations of new units + 2 stated by ChromaticHomotopyTheory + 9 tokens kept + 10 not closed | 33, the description's figure; 12+1+2 citations and 2 = 17, the title's figure | consistent | none |

The rows of the previous review for the untouched statements stand as in the previous review, of `c153c4a`. No section of the folder changed, so there is no new supplier citation to tabulate; the 19 rows of the previous review's citation table stand.

Dependency check output: `depcheck: 35 roadmaps, 146 edges, 0 problem(s)`; no UPWARD or CYCLE line.

- Source locators read against the text: 5 for the sample (CDvN Propositions 5.4 and 5.9, Lemma 5.7, Notation 5.10, Corollary 5.11; `cdvn-dss` lines 1792, 1825, 1836, 1860, 1868). Each is where the README says and supports the use made.
- Library declarations opened at the pin: none this round (no statement changed); `Suggested.lean` is byte-identical to the file read at `c153c4a`.
- Cross-roadmap citations resolved: the README's citations were resolved against `main` and the open heads by the worker's citation search, with none found nowhere; the README of #4629 was read for its Layer 1, 2 and 5 headings.
- Record: against the merge base 314 insertions and no deletion; no layer or item removed or retitled.
- Automatic checks: all passed on this head. Elaboration of `TauCetiRoadmap/EllipticCohomology/Suggested.lean`: two `sorry` warnings (lines 52 and 63) and nothing else. The four elaborated signatures were compared with the README; none lost a binder (the file has no section variable).
- Files changed outside the folder since `c153c4a`: `TauCetiRoadmap/GeometricTopology/README.md` (10 lines), one of the nine other folders the pull request owns; against `main` nothing outside those ten folders changes.
- Title and description against the head: every sentence that names EllipticCohomology was compared with the head (the table row, the same-height restriction of E2 item 6, the operadic left Kan extension of E5 item 3, the sources of E2 item 6, the new supplier subsection, the level-three Galois declaration left open, the paragraph on #4629 and the shared-folder list). None is contradicted; no removed section, renumbering, dropped declaration or supplier change is left unstated.
- Overlap check: read BordismFormalGroups, StringOrientation, GeneralAlgebraicKTheoryPartII; unchanged since the previous review: Lubin–Tate deformations belong to BordismFormalGroups §5.5, R-lines and Thom R-modules belong here, BString belongs to StringOrientation; nothing has two owners.

Source independence: no passage changed since `c153c4a` (changed passages only: 0 compared this round; the previous review compared 6 passages with 2 sources, none shared); largest share Carrick–Davies–van Nigtevecht, 27 of about 110 source mentions; contents not compared (no layer added, removed or reordered).

Research link: E2 item 6 is the Goerss–Hopkins–Miller theorem (Goerss 2009, Theorem 3.6; Lurie 2018, Theorem 5.0.2); E3 item 1 and E6 item 1 are the K(2)-local descriptions of TMF at 3 and 2; the roadmap aims at the Carrick–Davies–van Nigtevecht descent computation (2024) and the Ando–Hopkins–Rezk orientation. Rests on the README and the texts read.

## Not verifiable

- The description's notes on the other nine folders were read only where they name EllipticCohomology; each folder has its own review.
- The quoted description is cut inside its Notes for review; the paragraph on #4629 lies after the cut and was read from the pull request's live description, whose head is this one.
- E3 item 1, E5 items 1–3 and E6 item 1 cite no source; as in the previous review they rest on computation and on the supplier sections their needs lines cite.

## Source issues

- none

## For the human reviewers

- none
