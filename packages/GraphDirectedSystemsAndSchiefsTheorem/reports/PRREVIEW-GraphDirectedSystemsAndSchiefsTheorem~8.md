# Review of GraphDirectedSystemsAndSchiefsTheorem (pull request #7019 at 2793730)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review in which the folder is unchanged since `635f4b1` and the pull request's title and description were read against this head. The title's count of fifteen roadmaps, the row for this roadmap (the 4.2 locator, the 5.2 docstring, six Mathlib names with their files) and "Nothing here changes what a target states" all agree with the diff against `main`. No finding; two small corrections carried from the previous review, both about text the pull request does not touch, and no format notes. Only the licence observations of earlier rounds are left for a human.

## C01 — Untouched text: 3.2 is called "not a target" although the library has no graph-directed system

Not repaired since the previous review; the description leaves it to a maintainer on purpose ("Left out, on purpose", last bullet). The Summary (README line 23), 3.2 (line 387), Scope (lines 639 and 712) and the docstring in `Suggested.lean` (line 153) say that existence and uniqueness of the attractor family is "not a target". The pinned Tau Ceti declares no `GraphIFS`, so an implementer of Layer 3 still has to state the theorem in the library and carry the proof over. "A target whose proof is supplied in `Suggested.lean`" would be accurate. This belongs in a separate pull request.

## C02 — Untouched text: the docstring of `GraphIFS.strictAnti_perronRoot` cites Theorem 2 without the setting the README's 4.2 locator now gives

In `Suggested.lean`, lines 213–217, the statement is for multigraphs with ratios in `(0, 1)` and is followed by "(Mauldin and Williams 1988, Theorem 2; …)" with no qualifier, while the README's 4.2 now adds "there for graphs with one edge per ordered pair and cycle products below `1`". Appending that clause to the docstring would make the two agree. This belongs in a separate pull request.

## Previous findings

- The previous review, of `635f4b1`, had no finding (P1 or P2).
- C01 (previous), 3.2 called "not a target": **not repaired**, untouched text; restated above as C01.
- C02 (previous), the docstring of 4.2 without the source's setting: **not repaired**, untouched text; restated above as C02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 5.2 `GraphIFS.hausdorffMeasure_pos_of_openSetCondition` (the description's row: docstring "no longer claims finiteness, which is 5.1") | Lean conclusion at this head; golden-mean system, ratios `1/2`; one vertex, two loops of ratio `1/3` | conclusion is `0 < μH[s] (K v) ∧ dimH (K v) = ofReal s`, no finiteness clause; docstring: "(finite by 5.1)". `Φ(β) = 2^(−β)·1.618`, `s = 0.4812/0.6931 = 0.6942`; two loops `2·3^(−s) = 1`, `s = 0.6309` | description true | none |
| 5.1 `GraphIFS.hausdorffMeasure_lt_top` (cited by that docstring) | hypotheses against 5.2's; single loop of ratio `1/2` | 5.1 needs strong connectivity, attractor, `Φ(s) = 1`: all among 5.2's. Loop: `(1/2)^s = 1`, `s = 0`, `K` a point, `μH[0] = 1 < ∞` | applies | none |
| 4.2 `GraphIFS.strictAnti_perronRoot` (the description's row: locator gives the source's setting) | README line 463–464 against the description; 2-cycle with ratios `2`, `1/4` | README has "there for graphs with one edge per ordered pair and cycle products below `1`"; 2-cycle: `Φ(β) = (1/2)^(β/2)`, `Φ(0) = 1`, `s = 0`, excluded here by ratios `< 1` | description true | C02 (docstring) |

The rows for the untouched statements stand as in the previous review, of `635f4b1`.

No section the change adds or changes cites another roadmap (the folder is unchanged since `635f4b1`; against `main` the changed text is the 4.2 locator, the 5.2 docstring and lines of "From Mathlib"), so there is no supplier-citation table.

- Folder against `635f4b1`: no difference (0 lines). Against the merge base `cb36662`: 15 lines (9 insertions, 6 deletions) in `README.md` and `Suggested.lean`; 0 headings, layers or Lean declarations removed, added or restated.
- Pull request text against the head: title "fifteen roadmaps": 15 READMEs changed against `main` (17 files with two `Suggested.lean`), one table row each; "Six Mathlib names": six counted in the diff; "The two `Suggested.lean` edits are inside docstrings": both diffs opened (this folder's 5.2 docstring, PolynomialsOverFiniteFields' 3.3 docstring); "SolvingPolynomialEquationsByRadicals" left out: no file of it in the diff against `main`; no change outside `TauCetiRoadmap/`. No sentence contradicted, no change of this folder left unstated.
- Library declarations opened at the pin: 6, each in the file the README names: `MeasureTheory.measure_union_add_inter` (`Mathlib/MeasureTheory/Measure/Basic.lean`), `IsOpen.measure_pos` (`Measure/OpenPos.lean`), `Bornology.IsBounded.measure_lt_top` (`Measure/Typeclasses/Finite.lean`), `Real.rpow_add`, `Real.rpow_le_rpow` (`Analysis/SpecialFunctions/Pow/Real.lean`), `intermediate_value_Icc'` (`Topology/Order/IntermediateValue.lean`).
- Source locators: none new; the six of `MauldinWilliams1988` checked by the previous review stand.
- Elaboration: `lake env lean` on `Suggested.lean`: 7 `sorry` warnings and nothing else.
- Dependency check: `depcheck: 42 roadmaps, 136 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all pass.
- Overlaps: no other open pull request changes this roadmap; no cited id dropped; no id of this roadmap dropped.

Overlap check: read FractalGeometry (main and its open copy), SelfAffineCarpets (open), ProjectionsSlicesAndKakeya, AnalysisOnTheSierpinskiGasket (main), DimensionOfMeasuresAndDigitSets (open); the open set condition and the Moran–Hutchinson theorem are shared, owner FractalGeometry, cited here; nothing else shared, and the change adds no object.

Source independence: changed passages only; no passage changed since `635f4b1`, so the 3 comparisons with 1 source of the previous review stand (4.2 qualifier and 5.2 docstring against `MauldinWilliams1988`), none shared; largest share `MauldinWilliams1988`, 10 of 18 locators; contents not compared again, no layer added, removed or reordered.

Research link: Layer 2 is Schief's theorem (Schief 1994, after Bandt and Graf 1992), whose corollary Bishop and Peres relate to self-similar tilings (Kenyon 1997); Layers 3–5 are the dimension theorem of Mauldin and Williams (1988) for strongly connected graph-directed constructions. Rests on the README and on Bishop and Peres, Section 9.6.

Scope: mainstream mathematics — Mauldin and Williams, Trans. Amer. Math. Soc. 309 (1988), 811–829, verified from the scan's first page; Schief, Proc. Amer. Math. Soc. 122 (1994), from Bishop and Peres's bibliography; Bishop and Peres, book draft (Cambridge University Press, 2017; publisher's page not opened).

## Not verifiable

- Schief 1994 (Proc. Amer. Math. Soc. 122) was not read: the README cites it through Bishop and Peres, and the change does not touch it.
- The description's "Checks run on the branch" paragraph (the repository's section, goal and id scripts) was not rerun; it reports no fact about this folder that the head contradicts.

## Source issues

- none

## For the human reviewers

- Licence: the Bishop and Peres text cited is the draft of 1 December 2015 on the first author's course page; its numbering may differ from the published book (README References). Unchanged by this pull request.
- Licence: the Mauldin and Williams text is a journal scan on the first author's page (README References). Unchanged by this pull request.
