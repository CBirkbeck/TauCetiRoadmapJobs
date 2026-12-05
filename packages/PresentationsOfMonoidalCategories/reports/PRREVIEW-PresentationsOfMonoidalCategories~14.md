# Review of PresentationsOfMonoidalCategories (pull request #3307 at 7d84234)

**Verdict:** accepted

**Summary.** An incremental re-review of the 11 lines changed since `8e4ad79`: the three proposed names in 1.4 and 4.4 that stood in code font are now written in prose, which settles the previous format note, and the rewording changes no statement (the first-slot reduction was recomputed on `ℤ/2`). There is no finding, so the change is accepted. There is one small correction, to the pull request's description, which does not mention this rewording; no format note, and nothing is left for a human to decide.

## C01 — The description does not say that three proposed names leave 1.4 and 4.4

The description lists the changes one by one (the two references, the extended Downstream consumers bullet, the rename of `d` to `s` in 4.4) and so reads as complete, but the head also replaces the proposed names `PreFSymbols.pentagonAt_of_generators'`, `FSymbols.ofGenerators'` and `RSymbols.ofGenerators` (README on main, lines 290, 293 and 493) by prose descriptions (head, lines 289–290, 293–294 and 492). A reader who had seen those names on main would not learn from the description that they are gone.

One sentence would do, for example: "In 1.4 and 4.4 the first-slot reduction, the first-slot constructor and the constructor of `RSymbols`, which `Suggested.lean` does not declare, are now described in prose instead of by proposed names in code font." The closing sentence "No layer, target or Lean declaration changes" remains true.

## Previous findings

- The previous report (at `8e4ad79`) had no finding (no R01) and no small correction.
- Its N01 (three proposed names in code font that `Suggested.lean` does not declare) — repaired: "the first-slot analogue of `PreFSymbols.pentagonAt_of_generators`, not stated in `Suggested.lean`"; "An analogous constructor does the same from the first-slot pentagons"; "A constructor of `RSymbols`, analogous to `FSymbols.ofGenerators G`, packages this." The repair introduced no new problem: the two names still in code font in these sentences are declared in `Suggested.lean`.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.4, first-slot reduction (lines 287–290): pentagons at `(v,b,c,d,e)`, `v ∈ G`, give `(a,b,c,d,e)`, `a ∈ S(G)` | `K₅` on `(a,v,b,c,d)` | Target face `Pent (a⊗v) b c d`; other five: `Pent a v b c`, `Pent a (v⊗b) c d`, `Pent a v (b⊗c) d`, `Pent a v b (c⊗d)` (first `a`, induction), `Pent v b c d` (hypothesis) | True; "first object `a` or `v`" holds for all five | none |
| Same, computed | `ι = ℤ/2`, `G = {1}`, `S(G) = {0,1}`, `F^{111}_1 = ω`, other blocks 1 | Hypothesis at `(1,1,1,1)`: `ω² = 1`. Conclusion at `a = 0`: both sides `ω(b,c,d)`. With `ω = i` hypothesis fails (`−1 ≠ 1`) | Holds; no contradiction | none |
| 1.4, Constructors (lines 292–294): the first-slot constructor "does the same", with `F^{ubc}_d = 1` if `u ∉ S(G)` | Slot bookkeeping | Fourth-slot version misses `d = u`, needs `F^{abu}_d = 1`; first-slot version misses `a = u`, needs `F^{ubc}_d = 1`; "respectively" matches | True | none |
| 1.4 against `Suggested.lean` | `PreFSymbols.pentagonAt_of_generators`, `FSymbols.ofGenerators` | Lean: generator in slot 4, `N.Reach G D` on slot 4, `A B C E` arbitrary; `ofGenerators` takes `∀ d, N.Reach G d` (the case `S(G) = ι`); docstring names the first-slot version as README-only | Agree with lines 284–294 | none |
| 4.4, line 492: a constructor of `RSymbols` "analogous to `FSymbols.ofGenerators G`" | Names in the sentence | `FSymbols.ofGenerators` is declared (a `def` with a real body); no `RSymbols.ofGenerators` is declared or claimed | True | none |

The rows for untouched statements stand as in the previous review, of `8e4ad79`.

- Source locators checked against the text: 0. The changed passages carry no locator; 1.4, the one seeded target the diff touches, is stated as the roadmap's own and cites no source.
- Declarations opened: `PreFSymbols.pentagonAt_of_generators`, `FSymbols.ofGenerators`, `FSymbols` in `TauCetiRoadmap/PresentationsOfMonoidalCategories/Suggested.lean` (unchanged since `8e4ad79`).
- Cross-roadmap use of the three former names: searched main and the open heads; they occur only in this roadmap's own README on main, so no other roadmap's citation breaks.
- Record: 7 layers at the merge base and at this head; no layer, item, heading or id removed or retitled; `Suggested.lean` unchanged; nothing changed outside the folder.
- Automatic checks at this head: all pass. Dependency check output: `depcheck: 49 roadmaps, 240 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Lean: `Suggested.lean` elaborates with five `sorry` warnings (the three generator reductions and the two extraction theorems) and nothing else. No declaration changed, so the one-tactic probe and the binder comparison were not repeated.

Overlap check: read OcneanuRigidity, PivotalSpherical, CategoricalOperatorAlgebras (main) and QuantumGroupsAtRootsOfUnity, TemperleyLieb (open) as in the previous review; the change adds no object and removes no declared name; F-symbols, R-symbols, model, gauge, extraction, classification: owner this roadmap; dual bases of split simple families: owner PivotalSpherical 3.3, cited here; nothing else shared.

Source independence: changed passages only; 3 passages compared (the first-slot bullet and the Constructors bullet of 1.4, the constructor bullet of 4.4) with Kitaev2006 and EGNO2015, none shared and none citing a source; largest share Kitaev2006, 17 of 28 bracketed citations; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layers 1–3 are the skeletal (6j-symbol) presentation of fusion categories and its classification modulo gauge, as in Kitaev 2006, Appendix E, and Etingof–Gelaki–Nikshych–Ostrik 2015; the OcneanuRigidity roadmap on main builds formal rigidity and finiteness on them. Rests on the README overview and the OcneanuRigidity README.

## Not verifiable

- none: the changed lines cite no source.

Automatic checks set aside as false positives:
- The citation scan lists `IsSplitSimpleFamily.exists_homDual` as found nowhere: it searches the pinned libraries, and the name is declared in PivotalSpherical's `Suggested.lean` on main and cited here as a PivotalSpherical target.
- The same scan lists four names that `Suggested.lean` of this roadmap declares, or that structure extension generates (`FSymbols.toPreFSymbols`), as found nowhere in the pinned libraries; they are this roadmap's own.
- The signature scan says two declarations lost section binders: the instance hypotheses are present, unnamed, in the elaborated types.

## Source issues

- none

## For the human reviewers

- none
