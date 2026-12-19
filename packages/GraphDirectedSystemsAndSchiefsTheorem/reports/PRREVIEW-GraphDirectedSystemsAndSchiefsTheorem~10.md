# Review of GraphDirectedSystemsAndSchiefsTheorem (pull request #7019 at 2d49d2d)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review; the folder has not changed since `9d49247` (0 lines), and the previous review had no finding and no open correction. This round read the pull request's title and description against the head: every sentence about this roadmap matches a hunk of the folder's change against `main`, and no hunk is left unstated. No finding, no small correction and no format note; only the licence observations of earlier rounds are left for a human.

## Previous findings

- The previous review, of `9d49247`, had no finding (P1 or P2), no small correction and no format note; nothing is carried.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 5.2 `GraphIFS.hausdorffMeasure_pos_of_openSetCondition` (the description: its docstring "no longer claims finiteness, which is 5.1") | one vertex, two loops `x/3`, `x/3 + 2/3` on `ℝ`, `U = (0,1)`; Lean conclusion read against the docstring | `Φ(β) = 2·3^(−β) = 1` at `s = log 2/log 3 ≈ 0.6309`; `K` the Cantor set, `μH[s](K) > 0`, `dimH = s`. Lean concludes `0 < μH[s] (K v) ∧ dimH (K v) = ofReal s`: no `< ∞` clause; finiteness is `hausdorffMeasure_lt_top` (5.1) | docstring and description true | none |
| 4.2 `GraphIFS.strictAnti_perronRoot` (the description: locator and docstring "give the setting of the source's theorem") | same system; one vertex with one loop of ratio `1/2` | two loops: `Φ(0) = 2 ≥ 1`, `Φ` strictly decreasing, one root `0.6309`. One loop: `Φ(β) = 2^(−β)`, `Φ(0) = 1`, root `s = 0`. README and docstring both carry "one edge per ordered pair and cycle products below `1`" | description true | none |

The rows for the untouched statements stand as in the previous review, of `9d49247`.

No section changed since `9d49247`, so no changed section cites another roadmap and there is no supplier-citation table.

- Changed passages since `9d49247`: none in the folder (the two files changed since belong to PCurvature). Against the merge base `cb36662`: 41 lines (22 insertions, 19 deletions), 8 hunks in `README.md` and 4 in `Suggested.lean`, all four inside docstrings; 0 headings and 0 Lean declarations removed, added or restated; 5 layers kept.
- Pull request text against the head. Title "fifteen roadmaps": 15 READMEs and 3 `Suggested.lean` files changed against `main`, nothing outside `TauCetiRoadmap/`; the table has 15 rows ("fourteen merged roadmaps" and PolynomialsOverFiniteFields). This roadmap's row: the 4.2 locator and the docstring of `GraphIFS.strictAnti_perronRoot`; the 5.2 docstring; six Mathlib names given files; 3.2 called a target in the Summary, the guide to the layers, 3.2, Scope and ownership, and two docstrings (the README hunk under Prior formalization also drops "not a target" from the same sentence family). Each matched to a hunk; no hunk unstated. "Nothing here changes what a target states" and "the edits of the `Suggested.lean` files of GraphDirectedSystemsAndSchiefsTheorem … are all inside docstrings": true of this folder. The merge-order block names no other pull request for this folder, and none changes it.
- Library declarations opened at the pin: 6, each in the file the contracts now name (`MeasureTheory.measure_union_add_inter` in `Mathlib/MeasureTheory/Measure/Basic.lean`; `IsOpen.measure_pos` in `Mathlib/MeasureTheory/Measure/OpenPos.lean`; `Bornology.IsBounded.measure_lt_top` in `Mathlib/MeasureTheory/Measure/Typeclasses/Finite.lean`; `Real.rpow_add`, `Real.rpow_le_rpow` in `Mathlib/Analysis/SpecialFunctions/Pow/Real.lean`; `intermediate_value_Icc'` in `Mathlib/Topology/Order/IntermediateValue.lean`). No `GraphIFS` in the pinned Tau Ceti.
- Elaboration: `lake env lean` on `Suggested.lean`: 7 `sorry` warnings and nothing else.
- Dependency check: `depcheck: 51 roadmaps, 174 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against cb366628780b`. The automatic checks all pass.
- Overlaps: no other open pull request changes this roadmap; no cited id dropped; no id of this roadmap dropped.

Overlap check: read FractalGeometry (main), SelfAffineCarpets (open), ProjectionsSlicesAndKakeya, AnalysisOnTheSierpinskiGasket (main), DimensionOfMeasuresAndDigitSets (open) as in the previous review; the open set condition and the Moran–Hutchinson theorem are shared, owner FractalGeometry, cited here; nothing else shared, and nothing changed.

Source independence: changed passages only; 0 passages changed since `9d49247`, so none compared anew (the previous review compared 2 passages with 1 source, none shared); largest share `MauldinWilliams1988`, 10 of 18 locators; contents not compared again, no layer added, removed or reordered.

Research link: Layer 2 is Schief's theorem (Schief 1994, after Bandt and Graf 1992), whose corollary Bishop and Peres relate to self-similar tilings (Kenyon 1997); Layers 3–5 are the dimension theorem of Mauldin and Williams (1988) for strongly connected graph-directed constructions. Rests on the README and on Bishop and Peres, Section 9.6.

Scope: mainstream mathematics — Mauldin and Williams, Trans. Amer. Math. Soc. 309 (1988), 811–829, verified from the scan's first page; Schief, Proc. Amer. Math. Soc. 122 (1994), from Bishop and Peres's bibliography; Bishop and Peres, book draft (Cambridge University Press, 2017; publisher's page not opened).

## Not verifiable

- Schief 1994 (Proc. Amer. Math. Soc. 122) was not read: the README cites it through Bishop and Peres, and nothing changed touches it.
- The description's "Checks run on the branch" paragraph (the repository's goal, topic and id scripts) was not rerun; it reports no fact about this folder that the head contradicts.
- The description's rows for the other fourteen roadmaps were not checked here; each has a review of its own.

## Source issues

- none

## For the human reviewers

- Licence: the Bishop and Peres text cited is the draft of 1 December 2015 on the first author's course page; its numbering may differ from the published book (README References). Unchanged by this pull request.
- Licence: the Mauldin and Williams text is a journal scan on the first author's page (README References). Unchanged by this pull request.
