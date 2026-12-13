# Review of StefanichRings (pull request #5481 at 02c15e0)
**Verdict:** accepted

**Summary.** Accepted: this incremental re-review of the 20 lines changed since a0c7a72 finds no finding. The change renumbers every citation of the roadmap's supplier addition from EnhancedDerivedSheaves §E5:abstract.6 to §E5:abstract.7, now that main's EnhancedDerivedSheaves has a §E5:abstract.6 on bar and cobar resolutions; each of the ten citations was resolved against the section as it stands at this head, and none of the old number is left. There are no small corrections and no format notes, and the deferred point about the shared section number is settled. One scope fact about the main source is left to the human reviewers.

## Deferred findings

- D01 — resolved: main's bar and cobar section is §E5:abstract.6; this branch merged main, its addition is §E5:abstract.7, and all citations follow.

## Previous findings

- The previous report, of a0c7a72, raised no finding, no small correction and no format note; its one open point was the deferred D01, accounted for above.

## Verified sound

| Statement | Instances tried | README side | Computed / supplier side | Result |
| --- | --- | --- | --- | --- |
| §4.2: `(B/A)^!_m` is a commutative coalgebra with internal dual `(B/A)_m` (cites EnhancedDerivedSheaves §E5:abstract.7) | f the identity; `B = A × A` (two points, §5.4) with `A = D(k)`; wrong citation target §E5:abstract.6 | `(A/A)^! = 1`, dual `[1, 1] = 1`; `f_♯(1) = 1 ⊕ 1`, counit the fold, dual `1 × 1 = f_*1` | §E5:abstract.7 Checks: identity functor has identity structure maps; sum takes `(k, k)` to `k ⊕ k` with fold counit, internal dual `k × k`. §E5:abstract.6 at this head states bar and cobar resolutions, no coalgebra | holds; the new number is the right one |
| Conventions: commutative coalgebras of C are commutative algebras of `Cᵒᵖ` | C = Spaces, cartesian | every anima a coalgebra by its diagonal | §E5:abstract.7 (*commutativeCoalgebras*) Check: opposite of cartesian is cocartesian, forgetful functor an equivalence; for algebras it is not (empty anima) | holds |

The rows for the statements the diff does not touch stand as in the previous review, of a0c7a72.

- Source locators checked against the text: none new; the diff adds, removes or changes no source locator. Of the seeded sample only §4.3 has a changed line, its `*Needs:*` citation number, checked in the table below; the README flags no locator as unverified.
- Library declarations opened at the pins: none; the diff names no library declaration.
- Cross-roadmap citations resolved: the 10 changed citations of EnhancedDerivedSheaves §E5:abstract.7 (9 in the README, 1 in the docstring of `Suggested.lean`) against the heading and the four names *oppositeSymmetricMonoidal*, *commutativeCoalgebras*, *oplaxLeftAdjoint*, *internalDualLax* at this head; no citation of §E5:abstract.6 remains in the folder. No other roadmap, open or on main, cites §E5:abstract.7 or these names, and the open revision of EnhancedDerivedSheaves that merges before this one (with PresentableNCategories) defines neither §E5:abstract.6 nor §E5:abstract.7, so no second adder of the id exists.
- Automatic checks: run again on this head, all passed; none set aside.
- Elaboration: `lake env lean` on `TauCetiRoadmap/StefanichRings/Suggested.lean` exits 0 with no output. The file declares nothing, so the `#check @name` comparison and the one-tactic probe had nothing to test.
- Dependency check output: `depcheck: 29 roadmaps, 127 edges, 0 problem(s)`. Against main the pull request changes nothing outside `TauCetiRoadmap/StefanichRings` and `TauCetiRoadmap/EnhancedDerivedSheaves` (the other files changed since a0c7a72 came with the merge of main and are main's own).
- Supplier addition: against main, `TauCetiRoadmap/EnhancedDerivedSheaves/README.md` gains 36 lines, the unit §E5:abstract.7 after main's last unit §E5:abstract.6 and before the layer's Examples, and one consumer line naming `StefanichRings` (Conventions, §§4.2, 4.3 and 4.5), which is true of this head.
- Pull request text: title and description read against this head; nothing contradicted. The description states the new number, the merge of main and the places whose citations changed.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions | EnhancedDerivedSheaves §E5:abstract.7 | yes (this head) | yes | *commutativeCoalgebras*: `CAlg(Cᵒᵖ)ᵒᵖ` for the opposite structure |
| §4.2 | EnhancedDerivedSheaves §E5:abstract.7 | yes (this head) | yes | *oplaxLeftAdjoint* (left adjoint of a symmetric monoidal functor carries coalgebras to coalgebras, `L(1)` a coalgebra); *internalDualLax* (counit to unit) |
| §4.2 | EnhancedDerivedSheaves §E5:abstract.2 | yes (main) | yes | unchanged use: *commutativeAlgebras* |
| §4.2 | PresentableNCategories §§3.5, 7.1–7.4 | yes (open head) | yes | unchanged use: enrichment, homotopy bicategories and their adjunctions |
| §4.2 | RationalAnalyticPrismatization §0.4 | yes (main) | yes | unchanged use: n-suaveness for the fixed uncountable κ |
| §4.3 | EnhancedDerivedSheaves §E5:abstract.7 | yes (this head) | yes | *commutativeCoalgebras*, *oplaxLeftAdjoint*: coalgebra structures and naturality |
| §4.3 | RationalAnalyticPrismatization §0.4 | yes (main) | yes | unchanged use |
| §4.3 | PresentableNCategories §§1.5, 6.1 | yes (open head) | yes | unchanged use, for the Check only |
| §4.5 | EnhancedDerivedSheaves §E5:abstract.7 | yes (this head) | yes | *commutativeCoalgebras* |
| Layer 4 Dependencies | EnhancedDerivedSheaves §§E5:abstract.2, E5:abstract.7, E5:presentability.2 | yes (this head; main) | yes | the sections the layer's `*Needs:*` lines cite |
| Scope and ownership | EnhancedDerivedSheaves §E5:abstract.7 | yes (this head) | yes | names the four statements of the section |
| Exact supplier contracts | EnhancedDerivedSheaves §E5:abstract.7 | yes (this head) | yes | the four names are those the section provides |

Overlap check: read PresentableNCategories (open), RationalAnalyticPrismatization (main), AnalyticStacks (main), EnhancedDerivedSheaves (main and its open revision) and QuasicoherentSheavesOnPrestacks (open) in the earlier reviews, whose owners stand since the diff changes no shared object; this round searched every open and main roadmap for §E5:abstract.7 and for the opposite symmetric monoidal structure, commutative coalgebras, oplax left adjoints and lax internal duals: owned by EnhancedDerivedSheaves §E5:abstract.7 alone, cited from here.

Source independence: changed passages only; the diff changes ten section numbers and no prose, so 0 passages compared with 0 sources. Largest share Gest, 67 of about 88 locators; the diff adds, removes or reorders no layer, so the comparison of contents stands as in the earlier review: independent.

Research link: the roadmap states the algebra of Scholze–Stefanich Gestalten (Gest, lectures on joint work with Stefanich, 2026, Lectures VI–VIII), which RationalAnalyticPrismatization uses for transmutation; §6.2 identifies its classes with the two-level classes of Rodríguez Camargo's Cartier duality for gerbes of vector bundles (RC26a §2.5, 2025). Rests on the README and on Gest.

## Not verifiable

- none: the diff adds no source locator.

## Source issues

- none

## For the human reviewers

- Scope: the main source, Gest (67 of about 88 locators), is Scholze's unpublished lecture notes on joint work with Stefanich (author copy, February 2026, on the author's page). The README's other sources that take it up: RC26a (arXiv:2512.24967, §2.5).
