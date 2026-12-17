# Review of GraphDirectedSystemsAndSchiefsTheorem (pull request #7019 at 56298b1)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 15 changed lines since `cb36662`. The change makes three edits, and all three are correct. The new setting in the 4.2 locator is what Mauldin and Williams assume: one edge per ordered pair, and cycle products below `1` by their Lemma I. The 5.2 docstring now attributes finiteness to 5.1, and 5.1 does apply under 5.2's hypotheses (this elaborates). The six Mathlib names now sit with the files that declare them at the pin. No finding remains. There are two small corrections, both about untouched text and neither blocking, and no format notes. The only things left for a human are the licence observations made in earlier rounds.

## C01 — Untouched text: 3.2 is still called "not a target" although the library has no graph-directed system

This is the previous review's C01, and it has not been repaired. The pull request's description leaves it to a maintainer on purpose. The Summary (README line 23), the guide to the layers (lines 46–47), 3.2 (lines 387–388), Scope (lines 638 and 712–713) and the module docstring of `Suggested.lean` (lines 28–29) all say that existence and uniqueness of the attractor family "is not a target". But the pinned Tau Ceti declares no `GraphIFS` and has no graph-directed statement (searched the whole `TauCeti/` tree). An implementer of Layer 3 therefore still has to state the theorem in the library and carry over the proof from `Suggested.lean`. One accurate wording would be "a target whose proof is supplied in `Suggested.lean`". Another option is to keep "not a target" and say where the library is to receive the statement. This belongs in a separate pull request.

## C02 — Untouched text: the docstring of `GraphIFS.strictAnti_perronRoot` cites Theorem 2 without the setting the README's 4.2 locator now gives

In `Suggested.lean` lines 213–217, the statement is for multigraphs whose ratios lie in `(0, 1)`. It is followed by "(Mauldin and Williams 1988, Theorem 2; …)" with no qualifier. The README's 4.2 now adds "there for graphs with one edge per ordered pair and cycle products below `1`", and the docstring of 3.2 qualifies its locator the same way. Appending the README's clause to the docstring would make the two agree. This belongs in a separate pull request.

## Previous findings

- C01 (previous), 3.2 called "not a target": **not repaired**. The text is untouched and the description leaves it to a maintainer; it is restated above as C01.
- C02 (previous), the setting of the 4.2 locator: **repaired**. The README now reads "(Mauldin and Williams, Theorem 2, p. 812, there for graphs with one edge per ordered pair and cycle products below `1`)".
- N01 (previous), "positive and finite" in the 5.2 docstring: **repaired**. It now reads "positive `s`-dimensional Hausdorff measure (finite by 5.1) and Hausdorff dimension `s`".
- N02 (previous), six Mathlib names without their files: **repaired**. `Measure/Basic.lean`, `Measure/OpenPos.lean`, `Measure/Typeclasses/Finite.lean`, `SpecialFunctions/Pow/Real.lean` and `Order/IntermediateValue.lean` are each named. Every declaration is in the named file at the pin, in the stated namespace.
- The previous review had no finding (P1 or P2).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 4.2 `GraphIFS.strictAnti_perronRoot`, new locator setting | source setting; golden mean; one vertex with two loops of ratio `1/3`; 2-cycle with ratios `2`, `1/4` | edges are pairs `(i,j)`; Lemma I gives every cycle product `< 1`. `Φ(0) = 1.618`, `s = 0.4812/0.6931 = 0.6942`. Multigraph: `Φ = 2·3^(−β)`, `s = 0.6309`, outside the source's setting. 2-cycle: `Φ = (1/2)^(β/2)`, `s = 0`, excluded here by ratio `< 1` | qualifier true | C02 (docstring) |
| 5.2 `GraphIFS.hausdorffMeasure_pos_of_openSetCondition`, new docstring | golden mean, `U₁ = (0,1)`, `U₂ = (0,1/2)`; two disconnected loops; scratch term `⟨pos, 5.1, dim⟩` | images `(0,1/2)`, `(1/2,3/4)` disjoint, `(0,1/2) ⊆ U₂`, `dim = 0.6942`; `Φ(1) = max(2/3, 1) = 1` but `dimH K₁ = 0.6309`; 5.1 applied to 5.2's binders elaborates | "finite by 5.1" true | none |
| 5.1 `GraphIFS.hausdorffMeasure_lt_top` (cited by the new docstring) | first Check of 5.1; one cycle | not strongly connected: `2ⁿ · 2^(−n−1) μH[s] C = μH[s] C/2` per level, sum `∞`; cycle: `s = 0`, `μH[0] = 1 < ∞` | hypotheses inside 5.2's | none |
| 3.2 `GraphIFS.existsUnique_isAttractor` (C01) | `X = (0,1]`, loop `x/2`; pinned Tau Ceti | `K = K/2` forces `m/2 ∈ K` with `m = min K > 0`; `GraphIFS`/graph-directed: 0 hits in `TauCeti/` | proof complete; not in library | C01 |
| 2.1 `IFS.tfae_openSetCondition` (headline, unchanged) | `3x/4`, `(3x+1)/4` on `ℝ` | `2(3/4)^s = 1`, `s = 2.409 > 1`: `μH[s] K = 0`, images `[0,3/4]`, `[1/4,1]` overlap: all three false | consistent | none |
| 2.2 `IFS.closure_interior_eq_of_hausdorffMeasure_pos` (headline, unchanged) | `(x+d)/3`, `d = 0,1,2` | `3·(1/3)^1 = 1`, `K = [0,1]`, `closure (0,1) = [0,1]` | true | none |
| 1.1 words (sample, unchanged) | `x/3`, `(x+2)/3`, word `[0,1]` at `0` | `F0(F1 0) = F0(2/3) = 2/9` | true | none |
| 1.2 `IFS.hausdorffMeasure_le_tsum` (sample, unchanged) | Cantor set covered by `[0,1]` | bound `1^s = 1`; known `μH[s] C = 1` | true, sharp | none |
| 1.3 null overlaps (sample, unchanged) | exact overlap `x/2` twice | `2(1/2)^s = 1`, `s = 1`, `K = {0}`, `μH[1]{0} = 0` | true | none |
| 3.1 golden-mean system (sample, unchanged) | invariant interval `[0,a]` | `a = a/4 + 1/2`, `a = 2/3` | Check true | none |
| 4.1 matrix (sample, unchanged) | golden mean `A₀ = [[1,1],[1,0]]` | `λ² − λ − 1`, `λ = 1.618`, `Φ(β) = 2^(−β)·1.618` | true | none |

No section the change adds or changes cites another roadmap. The changed text consists of the 4.2 locator, the 5.2 docstring and the "From Mathlib" lines. 4.2's `*Needs:*` line, which is unchanged, cites 4.1, Tau Ceti and Mathlib only. So there is no supplier-citation table this round.

- Source locators checked against the text: 4 (`MauldinWilliams1988`: the setting (1)–(2) on p. 811, lines 41–53; Theorem 2 on p. 812, lines 93–95; Lemma I on p. 814, lines 179–187; the ratio setting and the remark that only Lemma I uses the geometry, p. 826, lines 647–674). The 5.2 docstring locators, Theorem 3 on p. 813 (line 127) and Lemma V on p. 820 (line 398), were rechecked as well.
- Library declarations opened at the pin: `MeasureTheory.measure_union_add_inter` (`Mathlib/MeasureTheory/Measure/Basic.lean`:100, in `namespace MeasureTheory`); `IsOpen.measure_pos` (`Measure/OpenPos.lean`:46, `_root_`); `Bornology.IsBounded.measure_lt_top` (`Measure/Typeclasses/Finite.lean`:361, `_root_`); `Real.rpow_add` and `Real.rpow_le_rpow` (`Analysis/SpecialFunctions/Pow/Real.lean`:207 and :550, `namespace Real`); `intermediate_value_Icc'` (`Topology/Order/IntermediateValue.lean`:592).
- Elaboration: `lake env lean` on `Suggested.lean` gives 7 `sorry` warnings and nothing else. A scratch copy with `#check @` of 4.2, 5.1 and 5.2 shows the same signatures as before, with no binder lost. In the same copy, a term that combines 5.2 with 5.1 under 5.2's hypotheses elaborates. One-tactic probe on 4.2 and 5.2 (`simp`, `rfl`, `infer_instance`, `simp_all`, `aesop`): none closes either.
- Record: README at `cb36662` against the head: 0 headings, 0 layers and 0 items removed or retitled; 0 Lean declarations added, removed or restated. Every statement is unchanged.
- Dependency check: `depcheck: 42 roadmaps, 149 edges, 0 problem(s)`; no UPWARD or CYCLE line. The worker's automatic checks all pass. Nothing changes outside the folder except the other roadmaps of this pull request, which are reviewed separately.
- Pull request text: the row for this roadmap describes the three edits as the head has them. "Nothing here changes what a target states" holds for this folder, and the deferral of the 3.2 question is stated under "Left out, on purpose".

Downstream use: 5.2's conclusion with finiteness, 3 clauses: `0 < μH[s](K v)` → 5.2; `μH[s](K v) < ∞` → 5.1 (its hypotheses are a subset of 5.2's, as the scratch term elaborates); `dimH (K v) = s` → 5.2.

Overlap check: read FractalGeometry (main, and its copy at the head of the open pull request that also carries it), SelfAffineCarpets (open), ProjectionsSlicesAndKakeya, AnalysisOnTheSierpinskiGasket (main) and DimensionOfMeasuresAndDigitSets (open). A search of every README on main and at the open heads for graph-directed systems, Schief and Mauldin hits only FractalGeometry's list of what lies outside it. The shared objects are the open set condition and the Moran–Hutchinson theorem; their owner is FractalGeometry, and this roadmap cites them. Nothing else is shared, and the change adds no object.

Source independence: changed passages only, 3 compared with 1 source (the 4.2 qualifier against `MauldinWilliams1988` lines 41–53 and 179–187; the 5.2 docstring against lines 127–130; the supplier-contract lines, which are file names). No wording is shared. Largest share: `MauldinWilliams1988`, 10 of the README's 18 source citations. Arrangement not compared again, since the diff adds, removes or reorders no layer.

Research link: Layer 2 is Schief's theorem (Schief 1994, after Bandt and Graf 1992), whose corollary Bishop and Peres relate to self-similar tilings (Kenyon 1997). Layers 3–5 are the dimension theorem of Mauldin and Williams (1988) for strongly connected graph-directed constructions. This rests on the README and on Bishop and Peres, Section 9.6.

Scope: mainstream mathematics — Mauldin and Williams, Trans. Amer. Math. Soc. 309 (1988), verified from the scan's p. 811 imprint (AMS, ISSN 0002-9947); Schief, Proc. Amer. Math. Soc. 122 (1994), 111–115, verified from Bishop and Peres's bibliography; Bishop and Peres, a book draft (published by Cambridge University Press, 2017; publisher's page not opened).

## Not verifiable

- Schief 1994 (Proc. Amer. Math. Soc. 122) was not read. The README cites it only through Bishop and Peres, and the change does not touch it.

## Source issues

- none

## For the human reviewers

- Licence: the Bishop and Peres text cited is the draft of 1 December 2015 on the first author's course page. Its numbering and pages may differ from the published book (README References). This is unchanged by this pull request.
- Licence: the Mauldin and Williams text is a journal scan on the first author's page (README References). This is unchanged by this pull request.
