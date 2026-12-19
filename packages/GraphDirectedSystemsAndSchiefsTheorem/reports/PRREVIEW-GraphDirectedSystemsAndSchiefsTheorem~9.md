# Review of GraphDirectedSystemsAndSchiefsTheorem (pull request #7019 at 9d49247)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 26 lines changed since `2793730`. Both small corrections of the previous review are repaired: 3.2 is now called a target whose proof `Suggested.lean` supplies, in all seven places, and the docstring of `GraphIFS.strictAnti_perronRoot` gives the setting of the source's Theorem 2 as the README's 4.2 does. The pull request's title and description agree with this head. No finding, no small correction and no format note; only the licence observations of earlier rounds are left for a human.

## Previous findings

- The previous review, of `2793730`, had no finding (P1 or P2).
- C01 (previous), 3.2 called "not a target" — repaired: "it is a target whose proof is given in full here" (Summary); "a target whose proof is supplied in `Suggested.lean`" (3.2); likewise the guide to the layers, Scope and ownership (two places) and two docstrings. No "not a target" remains in the folder.
- C02 (previous), the docstring of 4.2 without the source's setting — repaired: "Theorem 2, there for graphs with one edge per ordered pair and cycle products below `1`", the words of the README's 4.2.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 3.2 `GraphIFS.existsUnique_isAttractor` (now called a target; statement and proof unchanged) | one vertex, one loop of ratio `1/2` on `ℝ`, `T x = x/2`; empty `V` and `ι`; pinned Tau Ceti searched for `GraphIFS` | loop: `K = T(K)` nonempty compact forces `K = {0}`, one family. Empty: one function `V → Set X`, attractor vacuously. Pin: no `GraphIFS` declaration; proof elaborates with no `sorry` | "a target whose proof is supplied" true | none |
| 4.2 `GraphIFS.strictAnti_perronRoot` (docstring qualifier) | source's construction against the Lean; two loops of ratio `1/3` at one vertex; 2-cycle with ratios `2`, `1/4` | source: `G` a set of pairs `(i, j)`, condition (2) on cycles; Lean: multigraph, ratios in `(0,1)`. Two loops: `Φ(β) = 2·3^(−β)`, `Φ(0) = 2 ≥ 1`, `s = 0.6309`. 2-cycle: `Φ(0) = 1`, `s = 0`, excluded here | qualifier true | none |

The rows for the untouched statements stand as in the previous review, of `2793730`.

No section the change adds or changes cites another roadmap (the changed text is wording about 3.2 and one docstring), so there is no supplier-citation table.

- Changed passages: 8 hunks since `2793730` (5 in `README.md`; 3 in `Suggested.lean`, all inside docstrings: the module docstring, 3.2 and 4.2); no statement, heading, `*Needs:*` line or Lean signature changed. Against the merge base `cb36662`: 41 lines, 0 headings and 0 Lean declarations removed, added or restated; 5 layers kept.
- Source locators checked against the text: 2 (`MauldinWilliams1988` line 41–54, the construction with `(i, j) ∈ G` and the cycle condition (2), printed p. 811; lines 73 and 93, Theorems 1 and 2, printed p. 812).
- Library at the pin: `LipschitzWith.hausdorffEDist_image_le` in `TauCeti/Topology/MetricSpace/HausdorffDistance.lean`; no `GraphIFS` or graph-directed system anywhere in the pinned Tau Ceti.
- Pull request text against the head: title "fifteen roadmaps": 15 READMEs and 3 `Suggested.lean` files changed against `main`, nothing outside `TauCetiRoadmap/`, 15 table rows ("fourteen merged roadmaps" plus PolynomialsOverFiniteFields). This roadmap's row: the 4.2 locator and docstring, the 5.2 docstring, six Mathlib names with files, and 3.2 called a target in "the Summary, the guide to the layers, 3.2, Scope and ownership, and two docstrings": each matched to a hunk of the diff against `main`, and no hunk is left unstated. "The edits of the `Suggested.lean` files of GraphDirectedSystemsAndSchiefsTheorem … are all inside docstrings": true of all four hunks. "Nothing here changes what a target states": true of this folder.
- Elaboration: `lake env lean` on `Suggested.lean`: 7 `sorry` warnings and nothing else.
- Dependency check: `depcheck: 50 roadmaps, 171 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)` against `cb36662`. The automatic checks all pass.
- Overlaps: no other open pull request changes this roadmap; no cited id dropped; no id of this roadmap dropped.

Overlap check: read FractalGeometry (main and its open copy), SelfAffineCarpets (open), ProjectionsSlicesAndKakeya, AnalysisOnTheSierpinskiGasket (main), DimensionOfMeasuresAndDigitSets (open); the open set condition and the Moran–Hutchinson theorem are shared, owner FractalGeometry, cited here; nothing else shared, and the change adds no object.

Source independence: changed passages only; 2 passages compared with 1 source (the 4.2 docstring qualifier and the 3.2 wording against `MauldinWilliams1988`), none shared; largest share `MauldinWilliams1988`, 10 of 18 locators; contents not compared again, no layer added, removed or reordered.

Research link: Layer 2 is Schief's theorem (Schief 1994, after Bandt and Graf 1992), whose corollary Bishop and Peres relate to self-similar tilings (Kenyon 1997); Layers 3–5 are the dimension theorem of Mauldin and Williams (1988) for strongly connected graph-directed constructions. Rests on the README and on Bishop and Peres, Section 9.6.

Scope: mainstream mathematics — Mauldin and Williams, Trans. Amer. Math. Soc. 309 (1988), 811–829, verified from the scan's first page; Schief, Proc. Amer. Math. Soc. 122 (1994), from Bishop and Peres's bibliography; Bishop and Peres, book draft (Cambridge University Press, 2017; publisher's page not opened).

## Not verifiable

- Schief 1994 (Proc. Amer. Math. Soc. 122) was not read: the README cites it through Bishop and Peres, and the change does not touch it.
- The description's "Checks run on the branch" paragraph (the repository's goal, topic and id scripts) was not rerun; it reports no fact about this folder that the head contradicts.

## Source issues

- none

## For the human reviewers

- Licence: the Bishop and Peres text cited is the draft of 1 December 2015 on the first author's course page; its numbering may differ from the published book (README References). Unchanged by this pull request.
- Licence: the Mauldin and Williams text is a journal scan on the first author's page (README References). Unchanged by this pull request.
