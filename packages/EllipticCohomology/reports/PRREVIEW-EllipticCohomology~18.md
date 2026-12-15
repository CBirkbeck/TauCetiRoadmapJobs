# Review of EllipticCohomology (pull request #4629 at 161049f)

**Verdict:** accepted

**Summary.** Accepted. The folder is unchanged since the review of `1fc077c` (0 changed lines), so this round read the pull request's title and description against the folder's change from `main` and against this head: every sentence about this roadmap holds, and the description leaves out no change to it. There is no finding, no small correction and no format note. One licence question stays with the human reviewers, and the id clash with #5314 stays deferred to whichever of the two merges second.

## Deferred findings

- D01 — stands

## Previous findings

- The review of `1fc077c` raised no finding, small correction or format note of its own.
- C01 (of an earlier review, listed there) — not repaired: deferred (D01).

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Description: "EllipticCohomology: 1 → 6, 2 → 7, 5 → 3" | headings of Layers 1, 2, 5 at the head; diff from the merge base `72435ad` | 1.1–1.6, 2.1–2.7, 5.1–5.3: 6+7+3=16 headings added, 0 removed; each section has 1–3 *Needs:* paragraphs | holds | none |
| Description: the duality paragraph and its Check move from E1.2 to the end of E1.4 | P(4,6) over ℤ[1/6], k=0, 4, 12 | H¹(ω^(−10−k)) basis c₄^(−a)c₆^(−b), 4a+6b=10+k, a,b≥1: ranks 1, 1, 2; H⁰(ω^k) ranks 1, 1, 2. Paragraph at lines 341–363; E1.2 cites no later section | holds | none |
| Description: "E2.2 uses E2.3, which follows it", recorded in the Dependencies | 2.2 *Needs:*; Layer 2 Dependencies | "Layer 2 item 3's obstruction machinery for the realization proof"; "The obstruction machinery in E2.3 precedes its realization applications in E2.2 and E2.4–E2.5" | holds | none |
| Description: the BString and bstring Checks stand in E5.1 | Σ⁸ko, Σ⁸ku | lines 1551–1558; π₈..π₁₂ of Σ⁸ko = ℤ, ℤ/2, ℤ/2, 0, ℤ; Σ⁸ku: π₉=0, π₁₀=ℤ | holds | none |
| Description: "Text is moved, not rewritten, except the *Needs:* paragraphs" | all 245 changed lines against the merge base | changed wording lies in *Needs:* paragraphs (among it Goerss §1.3 in 1.3, §§1.3–1.4 in 1.6, the new *Needs:* of the duality paragraph) and in three single-section citations (E1.3, E1.2, E5.2 in Layers 6 and after) | holds | none |
| Description: the clash with #5314 | #5314 at `8bada82` | it adds Layer 2 item 6 and Layer 5 items 1–3 here; its ChromaticHomotopyTheory cites "E2, including E2.6", its GeneralAlgebraicKTheoryPartII "E5 item 1" and "Layer 5 item 2"; trial merge: no conflict in this README | holds | none |
| `isIntegralModularForm_iff` (headline, cited by 1.4) | C=(u,0,0,0); c₄+Δ | c₄↦u⁻⁴c₄; c₄+Δ↦u⁻⁴c₄+u⁻¹²Δ, no single weight; elaborated type as in 1.4 | holds | none |

The rows for the statements of the folder stand as in the previous review, of `1fc077c`: no statement changed.

- No section of the folder changed since `1fc077c`, so the table of supplier citations of changed sections has no row; the cited supplier units (SchemeAndStackFoundations §4.15, ModularCurves §5.2, PadicMeasuresIwasawaAlgebras §§1.6 and 2.1, GeneralizedCohomology G3.8 and G5.5, BordismFormalGroups F5.5 and F6.4) were found again at this head and on `main` (`4d6027c`).
- Source locators checked this round: none new (no passage changed); the seeded sample falls in no changed passage.
- Dependency check: `depcheck: 33 roadmaps, 127 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. `Suggested.lean` elaborates with two `sorry` warnings (lines 52 and 63) and nothing else; the four elaborated types are those of the previous review.
- Record: no layer, item or Lean declaration removed against the merge base; Layers 1–6 keep ids and subjects; the pull request changes nothing outside `TauCetiRoadmap/`.
- Overlaps: no id this README cites is dropped by an open pull request, and no id it defines is dropped here; #5314 is the only open pull request that changes this README.
- Overlap check: read BordismFormalGroups, StringOrientation, ChromaticHomotopyTheory; nothing shared.

Source independence: 0 passages compared (changed passages only: none changed since `1fc077c`); largest share Carrick–Davies–van Nigtevecht, 32 of about 120 source mentions, as in the previous review; contents not compared (no layer added, removed or reordered).

Research link: Layer 1 is Deligne's computation of integral modular forms (Bauer 2008 §3; Goerss 2009 §1.3) with the Serre-type duality of Goerss §4.6; Layer 2 realizes Goerss–Hopkins–Miller; Layer 4 is the Carrick–Davies–van Nigtevecht Gap Theorem (2024); Layer 5 is the Ando–Hopkins–Rezk orientation. Rests on the README and the texts read.

## Not verifiable

- DFHH Chapters 6–8 and 12 (locators of 2.1, 2.3, 2.4, 2.5, 2.7): no readable legal copy, as in the previous review; the text is unchanged.
- The description's tree-wide counts (48 layers; 3188 → 3142 unresolved; 446 unresolved and 2 cycles after the merge of 2026-12-08) come from a checker that is not in the tree; they are outside this folder and were not recomputed.
- The description is longer than the part read; what follows its entry for RelativeFarguesFontainePartII was not read, and none of it is this roadmap's entry.

## Source issues

- none

## For the human reviewers

- The References entry for Douglas–Francis–Henriques–Hill links an AMS volume with many chapter authors to a copy on one editor's university page; the sources service classes that host in no licence class (`TauCetiRoadmap/EllipticCohomology/README.md`, References).
