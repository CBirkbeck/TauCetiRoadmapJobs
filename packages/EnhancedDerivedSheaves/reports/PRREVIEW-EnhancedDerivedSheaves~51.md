# Review of EnhancedDerivedSheaves (pull request #5481 at 02c15e0)

**Verdict:** accepted

**Summary.** An incremental re-review of the 113 lines changed since `0b329ad`. The pull request's own change to this folder is unchanged in substance: `main`, which now holds the bar and cobar section as §E5:abstract.6, was merged, the supplier addition became §E5:abstract.7 (heading, consumer entry and every citation in StefanichRings), and one sentence was added that repairs the previous small correction on the structure of `Cᵒᵖ`. The sentence was checked against HA and is correct; the rest of the 113 lines is `main`'s text. Accepted, with no finding, no small correction and one format note. The question of ownership against an open pull request stays with the human reviewers.

## N01 — The locators for pairings and twisted arrows still stand only in the new section, and the new sentence cites none

The entry for §E5:abstract.7 in StefanichRings' supplier contracts gives six HA locators; the twelve for pairings, twisted arrows and the duality pairing stand only in the section (all were verified in the previous review). The sentence added to the paragraph on pairings (README line 1626) takes its step from HA Example 5.2.2.23, p. 829, without naming it; "(HA Example 5.2.2.23, p. 829)" after "taking its second factor `C ↦ Cᵒᵖ`" would let a reader find it.

## Previous findings

- none: the previous report, of `0b329ad`, had no finding. Its other remarks:
- C01 (source structure of `D_λ`) — repaired: "it is that of *oppositeSymmetricMonoidal*, since this second factor and R are both induced by the opposite functor on simplicial sets (for R, through `(C^♮)ᵒᵖ = (Cᵒᵖ)^♮`)."
- N01 (two adders of §E5:abstract.6) — repaired: the other section is on `main` as §E5:abstract.6; this one is §E5:abstract.7, and the description says so.
- N02 (twelve locators only in the section) — not repaired: written again as N01, a point of form.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| Added sentence: the twisted-arrow structure on `Cᵒᵖ` is that of *oppositeSymmetricMonoidal* | HA Example 5.2.2.23 (HA line 31437); Remark 5.2.2.22; C a commutative monoid in `Cat∞` | inverse of `CPair^perf → Cat∞` is `C ↦ (TwArr(C) → C × Cᵒᵖ)`, an equivalence, so product-preserving; monoid in `CPair^perf` projects to second factor | true |
| Same: second factor and R agree as functors | strict models: `TwArr(K)_n = K_{2n+1}`, projections to `K` and `Kᵒᵖ`; R from `X ↦ Xᵒᵖ` on marked simplicial sets | second projection is `K ↦ Kᵒᵖ` strictly natural in K; R on `C^♮` gives `(Cᵒᵖ)^♮` | same functor; structures agree |
| Same, degenerate cases | `C = ∗`; C a Kan complex; cartesian `Spaces` | `∗ᵒᵖ = ∗`; `Kᵒᵖ ≃ K` with both structures the given one up to this equivalence; both give cocartesian `Spacesᵒᵖ` | consistent with the Checks of the section |
| *pairingDualityFunctor* (statement touched by the sentence) | HA Remark 5.2.2.25 (HA line 31463) | β : `(C⁰_λ)^{op,⊗} → (Cᵒᵖ)^⊗` is an equivalence onto the structure of Example 5.2.2.23, now identified with R's | statement as written is reached |

The rows for the untouched statements stand as in the previous review, of `0b329ad`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| E5:abstract.7 | E5:abstract.1 (*OMonoidalCategory*, *laxMonoidalFunctors*) | yes, line 1441 | yes | unchanged by the merge |
| E5:abstract.7 | E5:abstract.2 (*commutativeAlgebras*) | yes, line 1457 | yes | |
| E5:abstract.7 | E5:abstract.3 → BordismFormalGroups F6.5 → GeneralizedCohomology G2.11 | yes, on main (§6.5, §2.11) | yes | relative adjunctions, tensor-compatible localization |
| E5:abstract.7 | E0.7, E0.5, E0.3, E0.2 → F6.5 → G2.11 | yes, lines 227, 142, 99, 95 | yes | straightening, `Cat∞`, marked model, Joyal model |
| E5:abstract.7 | Mathlib `SSet.opFunctor` | yes | yes | as in the previous review |

- Change since `0b329ad`, by word diff of the section: the id `.6 → .7` in the heading and one added sentence; nothing else in the section differs. The consumer entry (README line 3094) names §E5:abstract.7; StefanichRings cites §E5:abstract.7 at all eight places (Conventions, §§4.2, 4.3, 4.5, Dependencies, scope, supplier contracts) and nowhere §E5:abstract.6.
- The other changed lines (overview table, layer introduction, §E5:abstract.6, the layer's Dependencies, a consumer entry, the scope sentence, four lines of the `Suggested.lean` docstring, `PROGRESS.md`, `STATUS.md`) are `main`'s, identical to `origin/main`: against the base the folder's change is 36 inserted README lines, 0 deleted.
- Record: no layer, item or id removed or renumbered against the merge base; §E5:abstract.7 is the next free id after `main`'s §E5:abstract.6, at the end of the layer before its Examples; no record line.
- Source locators checked: 3 (HA Example 5.2.2.23, Remark 5.2.2.25, Remark 2.4.2.7; HA lines 31437, 31463, 11127). The seeded sample (Sections 0.1–0.4) lies outside the change.
- Pull request text: title and description agree with this head (new section named §E5:abstract.7, the merge of `main` stated, the consumer entry stated).
- Automatic checks: all passed. Dependency check: `depcheck: 30 roadmaps, 133 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: 10 warnings, each `declaration uses sorry`; no declaration added or changed (the docstring gained `main`'s sentence on bar and cobar resolutions).
- Changes outside the two folders the pull request owns: none.

Overlap check: read PresentableNCategories, QuasicoherentSheavesOnPrestacks and Straightening (open), DerivedModuleAlgebra, AnalyticStacks (main), as in the previous review. Shared: twisted arrows and the involution of `Cat∞`, with the open Straightening §§7.1–7.2; EnhancedDerivedSheaves is on main and cannot cite an open roadmap, so the object stays stated here. No id is added twice any more, none cited is dropped, and this pull request drops none. The heads of #4629, #5417 and #5451 merge cleanly with this one; the draft #1330 conflicts in this folder and no order against it is fixed.

Source independence: changed passages only, 1 passage compared with 1 source (HA Example 5.2.2.23 with Remark 2.4.2.7); nothing shared beyond the formula `TwArr(C) → C × Cᵒᵖ`. Largest share as in the previous report: Stacks. Contents not compared, since the change adds no layer.

Research link: the completion and descent layers carry out Bhatt–Scholze's pro-étale theory (2015) and perfect h-descent (2017). The added section supplies Lurie's opposite symmetric monoidal structures, coalgebras, pairings and duality functors (Higher Algebra, 2017, §§2.4.2, 5.2, 7.3.2), used by StefanichRings for the coalgebras of suave maps of Scholze–Stefanich Gestalten. Rests on the README, HA and StefanichRings' README.

## Not verifiable

- The conflict with the draft #1330 was not examined beyond the computed overlap report: that head is not available here.

## Source issues

- **Misprint** in HA at Remark 5.2.2.25, p. 830: the source says a pairing whose underlying pairing is "left dualizable" has a lax duality functor; it should be "left representable", as in the remark's first sentence; affects nothing.

## For the human reviewers

- Ownership: the open pull request #5273 (new roadmap Straightening, §§7.1–7.2) also plans twisted arrows and the involution `C ↦ Cᵒᵖ` of `Cat∞`, by another route (Kerodon §8.6.7). §E5:abstract.7 here constructs both too (README lines 1608 and 1626).
- Form: twelve HA locators of the new section (README line 1626) are given by neither README outside the section; all were verified in HA, and the point was treated as form (N01), not as a finding.
