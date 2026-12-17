# Review of GraphDirectedSystemsAndSchiefsTheorem (pull request #7019 at 635f4b1)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 15 changed lines since `cb36662`. The folder is identical to the head the previous review read, and its three edits were checked again: the setting added to the 4.2 locator is the one Mauldin and Williams assume, the 5.2 docstring's "finite by 5.1" holds under 5.2's hypotheses (the combination elaborates), and the six Mathlib names stand in the files named at the pin. No finding remains. There are two small corrections, both about untouched text and neither blocking, and no format notes. Only the licence observations of earlier rounds are left for a human.

## C01 — Untouched text: 3.2 is called "not a target" although the library has no graph-directed system

Not repaired since the previous review; the description leaves it to a maintainer on purpose. The Summary (README line 23), the guide to the layers (lines 46–47), 3.2 (lines 387–388), Scope (lines 638 and 712–713) and the module docstring of `Suggested.lean` (lines 28–29) say that existence and uniqueness of the attractor family "is not a target". The pinned Tau Ceti declares no `GraphIFS` and has no graph-directed statement (the whole `TauCeti/` tree was searched: no hit). An implementer of Layer 3 therefore still has to state the theorem in the library and carry the proof over. "A target whose proof is supplied in `Suggested.lean`" would be accurate; so would keeping the phrase and saying where the library is to receive the statement. This belongs in a separate pull request.

## C02 — Untouched text: the docstring of `GraphIFS.strictAnti_perronRoot` cites Theorem 2 without the setting the README's 4.2 locator now gives

In `Suggested.lean`, lines 213–217, the statement is for multigraphs with ratios in `(0, 1)` and is followed by "(Mauldin and Williams 1988, Theorem 2; …)" with no qualifier, while the README's 4.2 now adds "there for graphs with one edge per ordered pair and cycle products below `1`". Appending that clause to the docstring would make the two agree. This belongs in a separate pull request.

## Previous findings

- The previous review had no finding (P1 or P2).
- C01 (previous), 3.2 called "not a target": **not repaired**, untouched text; restated above as C01.
- C02 (previous), the docstring of 4.2 without the source's setting: **not repaired**, untouched text; restated above as C02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 4.2 `GraphIFS.strictAnti_perronRoot`, new locator setting | source's setting; golden mean; one vertex, two loops of ratio `1/3`; 2-cycle with ratios `2`, `1/4` | source: edges are pairs `(i,j)`, Lemma I gives cycle product `< 1`. `Φ(0) = 1.618`, `s = 0.4812/0.6931 = 0.6942`. Two loops: `Φ = 2·3^(−β)`, `s = 0.6309`, a multigraph. 2-cycle: `Φ = (1/2)^(β/2)`, `s = 0`, excluded here by ratio `< 1` | qualifier true | C02 (docstring) |
| 5.2 `GraphIFS.hausdorffMeasure_pos_of_openSetCondition`, new docstring | golden mean with `U₁ = (0,1)`, `U₂ = (0,1/2)`; two disconnected loops; scratch term `⟨pos, 5.1, dim⟩` | images `(0,1/2)`, `(1/2,3/4)` disjoint, `dim = 0.6942`; disconnected: `Φ(1) = max(2/3, 1) = 1` but `dimH K₁ = 0.6309`; term elaborates | "finite by 5.1" true | none |
| 5.1 `GraphIFS.hausdorffMeasure_lt_top` (cited by the new docstring) | one cycle; hypotheses against 5.2's | cycle: `s = 0`, `μH[0]` of a point `= 1 < ∞`; 5.1 needs strong connectivity, attractor, `Φ(s) = 1`: all among 5.2's | applies | none |
| 3.2 `GraphIFS.existsUnique_isAttractor` (C01) | `X = (0,1]`, one loop `x/2`; pinned Tau Ceti | `K = K/2` with `m = min K > 0` forces `m/2 ∈ K`, no attractor: completeness needed; `GraphIFS`: 0 hits in `TauCeti/` | true; not in library | C01 |
| 2.1 `IFS.tfae_openSetCondition` (headline, unchanged) | `3x/4`, `(3x+1)/4` on `ℝ` | `2(3/4)^s = 1`, `s = 2.409 > 1`: `μH[s] K = 0`; images `[0,3/4]`, `[1/4,1]` overlap: all three false | consistent | none |
| 2.2 `IFS.closure_interior_eq_of_hausdorffMeasure_pos` (headline, unchanged) | `(x+d)/3`, `d = 0,1,2` | `3·(1/3) = 1`, `K = [0,1]`, `closure (0,1) = [0,1]` | true | none |
| 1.1 words (sample, unchanged) | `x/3`, `(x+2)/3`, word `[0,1]` at `0` | `F₀(F₁ 0) = F₀(2/3) = 2/9` | true | none |
| 1.2 `IFS.hausdorffMeasure_le_tsum` (sample, unchanged) | Cantor set covered by `[0,1]` | bound `1^s = 1`; `μH[s] C = 1` | true, sharp | none |
| 1.3 null overlaps (sample, unchanged) | `x/2` twice | `2(1/2)^s = 1`, `s = 1`, `K = {0}`, `μH[1]{0} = 0` | true | none |
| 3.1 golden-mean system (sample, unchanged) | invariant interval `[0,a]` | `a = a/4 + 1/2`, `a = 2/3` | true | none |
| 4.1 matrix (sample, unchanged) | `A₀ = [[1,1],[1,0]]` | `λ² − λ − 1 = 0`, `λ = 1.618`, `Φ(β) = 2^(−β)·1.618` | true | none |

No section the change adds or changes cites another roadmap: the changed text is the 4.2 locator, the 5.2 docstring and lines of "From Mathlib"; the unchanged `*Needs:*` line of 4.2 names 4.1, Tau Ceti and Mathlib only. So there is no supplier-citation table.

- Source locators checked against the text: 6, all in `MauldinWilliams1988`: the setting (1)–(2), p. 811 (lines 41–53); `A_β` and `Φ`, (5) (lines 88–92); Theorem 2, p. 812 (lines 93–95); Theorem 3 (lines 127–130); Lemma I (lines 179–187); Lemma V, p. 820 (lines 398–402).
- Library declarations opened at the pin: 6. `MeasureTheory.measure_union_add_inter` (`Mathlib/MeasureTheory/Measure/Basic.lean`), `IsOpen.measure_pos` (`Measure/OpenPos.lean`, `_root_`), `Bornology.IsBounded.measure_lt_top` (`Measure/Typeclasses/Finite.lean`, `_root_`), `Real.rpow_add`, `Real.rpow_le_rpow` (`Analysis/SpecialFunctions/Pow/Real.lean`), `intermediate_value_Icc'` (`Topology/Order/IntermediateValue.lean`).
- Elaboration: `lake env lean` on `Suggested.lean`: 7 `sorry` warnings and nothing else. A scratch copy with `#check @` of 4.2, 5.1 and 5.2 shows every binder of the README statements; the term combining 5.2 with 5.1 elaborates; `simp`, `rfl`, `infer_instance` and `aesop` do not close 4.2.
- Record: README at `cb36662` against the head: 0 headings, layers or items removed or retitled; 0 Lean declarations added, removed or restated.
- Dependency check: `depcheck: 40 roadmaps, 130 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all pass. Nothing changes outside the folder except the other roadmaps of this pull request.
- Folder against the head the previous review read: no difference.
- Pull request text: the row for this roadmap describes the three edits as the head has them; "Nothing here changes what a target states" holds for this folder; the 3.2 question is stated under "Left out, on purpose". The description's sentences on PolynomialsOverFiniteFields and SolvingPolynomialEquationsByRadicals do not match the reviewed head but do match the pull request's later commits, which leave this folder unchanged: no remark.

Downstream use: 5.2 with finiteness, 3 clauses: `0 < μH[s](K v)` → 5.2; `μH[s](K v) < ∞` → 5.1 (hypotheses among 5.2's; scratch term elaborates); `dimH (K v) = s` → 5.2.

Overlap check: read FractalGeometry (main and its open copy), SelfAffineCarpets (open), ProjectionsSlicesAndKakeya, AnalysisOnTheSierpinskiGasket (main), DimensionOfMeasuresAndDigitSets (open); the open set condition and the Moran–Hutchinson theorem are shared, owner FractalGeometry, cited here; nothing else shared, and the change adds no object.

Source independence: changed passages only, 3 compared with 1 source (the 4.2 qualifier against `MauldinWilliams1988` lines 41–53 and 179–187; the 5.2 docstring against lines 127–130; the supplier-contract lines are file names), none shared; largest share `MauldinWilliams1988`, 10 of 18 locators; contents not compared again, the diff adding, removing and reordering no layer.

Research link: Layer 2 is Schief's theorem (Schief 1994, after Bandt and Graf 1992), whose corollary Bishop and Peres relate to self-similar tilings (Kenyon 1997); Layers 3–5 are the dimension theorem of Mauldin and Williams (1988) for strongly connected graph-directed constructions. Rests on the README and on Bishop and Peres, Section 9.6.

Scope: mainstream mathematics — Mauldin and Williams, Trans. Amer. Math. Soc. 309 (1988), 811–829, verified from the scan's first page; Schief, Proc. Amer. Math. Soc. 122 (1994), from Bishop and Peres's bibliography; Bishop and Peres, book draft (Cambridge University Press, 2017; publisher's page not opened).

## Not verifiable

- Schief 1994 (Proc. Amer. Math. Soc. 122) was not read: the README cites it through Bishop and Peres, and the change does not touch it.

## Source issues

- none

## For the human reviewers

- Licence: the Bishop and Peres text cited is the draft of 1 December 2015 on the first author's course page; its numbering may differ from the published book (README References). Unchanged by this pull request.
- Licence: the Mauldin and Williams text is a journal scan on the first author's page (README References). Unchanged by this pull request.
