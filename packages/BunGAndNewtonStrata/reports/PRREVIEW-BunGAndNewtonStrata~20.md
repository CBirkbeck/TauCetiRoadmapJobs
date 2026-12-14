# Review of BunGAndNewtonStrata (pull request #4629 at cfadc92)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has 0 changed lines since `0c812c7`, and this round reads the title and description against the head. The description now has an entry for BunGAndNewtonStrata, and each of its claims holds at this head, so the earlier remark on the description is repaired. One new point comes from a change elsewhere in the pull request: VectorBundlesAndIsocrystals moves "Slope-dependent cohomology vanishing" from its Layer 6 to its Layer 5, and this README's supplier contract still lists the unit under Layer 6. Accepted, with two small corrections and one format note, none blocking; nothing is left for a human to decide.

## C01 — The supplier contract lists “Slope-dependent cohomology vanishing” under VectorBundlesAndIsocrystals Layer 6, but at this head the unit stands in Layer 5

In the contract for VectorBundlesAndIsocrystals under "Exact supplier contracts" (line 1881), the Layer 6 list ends with "“Slope-zero bundles and E-local systems” and “Slope-dependent cohomology vanishing”: the family inputs". On `main` that unit is in Layer 6. This pull request moves it (FS Proposition II.3.4) into the undivided block of Layer 5, between "Étale positive-slope presentations" and "Two-term Banach–Colmez geometry", as the description's entry for VectorBundlesAndIsocrystals says. A reader who looks for the title in Layer 6 no longer finds it there. No section of this README cites the unit outside this contract line, so no *Needs:* line is affected.

The smallest repair is in that one line: move the title into the Layer 5 list ("Layer 5, “Two-term Banach–Colmez geometry”, “Ordinary Banach–Colmez properness”, “Quotients by contracting automorphisms” and “Slope-dependent cohomology vanishing”: …") and end the Layer 6 list at "“Slope-zero bundles and E-local systems”: the family inputs".

## C02 — Untouched text: in the References, the Kot97 entry links to a third party's copy, not the author's

The Kot97 link (line 1902) points to a teaching directory at Pisa (`people.dm.unipi.it/maffei/didattica/…/Kottwitz.pdf`), not to the author or the journal. That is not a legal place for the text. Cite the article as published (Compositio Mathematica 109, 1997) by its DOI or journal page instead. This pull request does not touch the entry; the repair may go in a separate pull request.

## N01 — Untouched text: the *Needs:* lines of §§1.46 and 1.47 leave out sections that their Checks cite

- §1.46: its Checks cite §§1.11, 1.36 and 1.38 and EndoscopicTransferAndUnitaryTraceComparison §1.14; none is in its *Needs:* line (line 1045).
- §1.47: its first Check cites §1.42, which is not in its *Needs:* line (line 1064).

List them, or mark them "(Checks only)". This pull request touches neither section.

## Previous findings

The previous review, of `0c812c7`, had no finding.

- C01 (description sentence on citations) — repaired: the description now has the entry "BunGAndNewtonStrata: no layer is divided. Its citations of VectorBundlesAndIsocrystals Layers 4 and 6 in §§1.20, 2.8, 3.10 and 4.8 name §4.2 and §6.1. Its other citations … stay layer citations", which the head bears out.
- C02 (Kot97 link) — not repaired; untouched text. Raised again as C02.
- N01 (*Needs:* lines of §§1.46 and 1.47) — not repaired; untouched text. Raised again as N01, corrected for §1.47: only §1.42 is missing there.

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| VectorBundlesAndIsocrystals “Slope-dependent cohomology vanishing” (FS II.3.4), cited by the contract line of C01 | `O(−1)`, `O`, `O(1)` on `X_C` | `H⁰(O(−1))=0`; `H¹(O)=0`, `H⁰(O)=E`; `H¹(O(1))=0`; `H¹(O(−1))=C/E≠0`, so negative slope gives no `H¹` vanishing | statement as moved is unchanged and true on these; only its layer changed |
| §2.8 against §6.1, “Slope-zero bundles and E-local systems”, at this head | `GL₁`, `S=Spa C`; `O(1)⊕O(−1)` | `Aut(O)=H⁰(X_C,O)^×=E^×=G(E)`; degree `0` but slopes `±1`, excluded by "every slope zero" | holds; the subsection still stands under §6.1 |
| §4.8 against Layer 5, “Ordinary Banach–Colmez properness” and “Two-term Banach–Colmez geometry”, at this head | `0→O→E→O(1)→0` | rank `2`, degree `1`; slopes `(1,0)` or `(1/2,1/2)`; `Ext¹(O(1),O)=H¹(O(−1))≠0`, so both occur | holds; first title is now in §5.2, second in Layer 5's undivided block |
| Headline `wittGL_newton_classification` (§1.11) | `n=2`: `(1/2,1/2)`, `(1/2,0)`; `b=[[0,1],[p,0]]` | multiplicity `2` divisible by denominator `2`: admissible; `(1/2,0)`: `2∤1`, excluded; `bσ(b)=p·I`, slopes `(1/2,1/2)` | unchanged; consistent |

The rows for the other statements stand as in the previous review, of `0c812c7`: the folder's text is the same.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §§1.20, 4.8 | VectorBundlesAndIsocrystals §4.2, “Stable-bundle division endomorphism comparison”, “Geometric classification of vector bundles” | yes, both under `### 4.2` at this head | yes | as in the previous review |
| §§2.8, 3.10, 4.8 | VectorBundlesAndIsocrystals §6.1, “Slope-zero bundles and E-local systems”, “Geometric family filtrations and cohomology” | yes: the heading of §6.1 and a subsection of it | yes | §6.1 lost “Slope-dependent cohomology vanishing”, which none of the three cites |
| §§3.10, 4.8, Dependencies of Layers 3 and 4 | VectorBundlesAndIsocrystals Layer 5, “Two-term Banach–Colmez geometry”, “Ordinary Banach–Colmez properness” | yes, in Layer 5 (the second now under §5.2) | yes | layer form, as the description says |
| supplier contract | VectorBundlesAndIsocrystals Layer 6, “Slope-dependent cohomology vanishing” | no: in Layer 5 at this head, in Layer 6 on `main` | yes, by title | C01 |

- Titled layer citations of VectorBundlesAndIsocrystals resolved at this head and on `main`: 51 occurrences over 20 titles; 50 stand in the layer cited, 1 does not (C01).
- Description against the head, entry by entry for this folder: "no layer is divided" (0 headings removed or added); six citations rewritten in §§1.20, 2.8, 3.10 and 4.8 (12 changed lines against `main`, all six pairs read); "Layer 1 in §1.20" (lines 615–625), "Layer 4 in §2.19" (line 1364), "Layer 6 in the Dependencies of Layers 3 and 4" (lines 1580, 1620): all true. "against `main` it changes 87 READMEs": 87 README files in the diff.
- Record: no layer, heading or id removed or retitled; `Suggested.lean` unchanged since the merge base.
- Seeded sample: every target is untouched text that the previous reviews read; §2.8 and §4.8 are rechecked above because their supplier changed.
- Automatic checks: all passed on the folder; a run without the list of the pull request's other folders reports only those folders as outside changes. Dependency check output: `depcheck: 24 roadmaps, 112 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/BunGAndNewtonStrata/Suggested.lean` gives two `declaration uses sorry` warnings (lines 102 and 131) and nothing else; the seven signatures are unchanged.
- Other open pull request changing this folder: the meta pull request marking the core roadmaps; its head and this one merge cleanly.

Overlap check: read HeckeStacksAndLocalShtukas, IgusaVarietiesAndTorsionConcentration and AdmissiblePairsAndPadicHodgeStructures; nothing shared. The folder adds no object since the previous review; the three roadmaps cite this one for `B(G)`, `J_b` and `Bun_G` without owning them.

Source independence: changed passages only. 0 passages compared: the folder's text is unchanged since `0c812c7`, where 2 passages were compared with 1 source (FS), none shared. Largest share of the README's source lines: FS, 30 of 81. Arrangement not compared: no layer is added, removed or reordered.

Research link: Layers 2–4 build the geometry of Bun_G from Fargues–Scholze (Geometrization of the local Langlands correspondence, 2021, Chapters III and V) on Kottwitz's B(G) (1985, 1997); HeckeStacksAndLocalShtukas consumes them. This rests on the README's summary and on FS Chapters III and V as read in the previous review.

## Not verifiable

- FS page numbers in the copy the References list (the author's page): not compared. In arXiv v4 the cited items fall on the pages the README gives.
- The description beyond the point where its quoted text is cut (inside the merge-order paragraph): not read.

## Source issues

- none

## For the human reviewers

- none
