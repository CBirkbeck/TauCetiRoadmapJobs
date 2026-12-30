# Review of EnhancedDerivedSheaves (pull request #4629 at 84b73bd)
**Verdict:** accepted

**Summary.** Accepted: this incremental re-review finds no finding, no small correction and no format note. Since `5ec944d` the folder changed only through a merge of `main`: one file path in the Tau Ceti supplier contracts and the generated progress and status files; the pull request's own 40 lines are as the previous review read them, and the title and description still describe them. The merge moved the Tau Ceti pin, and the `Suggested.lean` docstring's statements about what the pins have and lack hold at the new pin. Fingerprint classifications could not be verified; nothing is left for a human to decide.

## Previous findings

- The review of `5ec944d` had no findings, small corrections or format notes; there is nothing outstanding to repair.

## Verified sound

| Statement | Instances tried | Slice side computed | Join side computed | Result | Change |
| --- | --- | --- | --- | --- | --- |
| Universal property of the slice, `SSet.slice.homEquiv`, cited in the changed line of the Tau Ceti supplier contracts (E0.1, E0.3, E0.7) | K = ∅; X = K = Δ[0] with p a vertex c of C | K = ∅: `C_{/p}` = C, so maps X → C. K = Δ[0]: vertices of `C_{/c}` | K = ∅: X ⋆ ∅ = X, maps X → C. K = Δ[0]: maps Δ[1] → C with final vertex c, the edges into c | Agree; the pinned statement is `(X ⟶ slice p) ≃ {τ : join X K ⟶ C // join.inr X K ≫ τ = p}`, restriction along the K-side as the README says | None |

The rows for untouched statements stand as in the previous review, of `5ec944d`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Exact supplier contracts, From Tau Ceti (the changed line) | BordismFormalGroups F6.5 | yes, on main | yes: the generic quasicategorical foundations, as before | prose citation, not a `*Needs:*` clause; unchanged by the diff |

- Change verified: 105 lines since `5ec944d`, all from the merge of `main`: README.md 1 line (the file of `SSet.slice` is now `TauCeti/AlgebraicTopology/SimplicialSet/Slice/Basic.lean`), PROGRESS.md and STATUS.md (generated). Against the merge base `47be388` the folder differs by the same 40 lines in README.md and Suggested.lean as before; no layer, section or Lean declaration is removed.
- Library declarations opened at the pin (Tau Ceti `9843f4f`, which the merge brought; the previous head had `f98bd9c`): `SSet.slice` and `SSet.slice.homEquiv` in `TauCeti/AlgebraicTopology/SimplicialSet/Slice/Basic.lean`; `SSet.coslice.homEquiv` in `.../SimplicialSet/Coslice.lean`; `SSet.join` in `.../SimplicialSet/Join/Basic.lean`; `SSet.slice.IsLimit` and `SSet.coslice.IsColimit` in `.../Quasicategory/Limit/Basic.lean`; `SSet.IsStable` in `.../Quasicategory/Stable.lean`; Mathlib `SSet.QCat.bicategory` in `Mathlib/AlgebraicTopology/Quasicategory/StrictBicategory.lean`. 8 opened.
- Docstring of Suggested.lean against the new pin: the three names it says Tau Ceti has exist; `Quasicategory/Stable.lean` at the pin holds pullback and pushout squares and the predicate only (no cofibre or shift functor, no triangulated structure); no presentability predicate for quasicategories and no bar construction were found by search of `TauCeti/AlgebraicTopology`.
- Pull request text: the EnhancedDerivedSheaves entry ("E5:spectra-comparison → 2", the added E3 dependency, §§E4.1–E4.2, the docstring) matches headings at README lines 1931 and 1947 and the diff against the merge base. No file changes outside the roadmap folders the pull request owns and its fingerprint record; `metadata.toml` has `core = true`.
- Source locators: none added or changed; the seeded sample §§0.1–0.4 does not fall in the changed passages (the one line the pull request changes in 0.3 is a renamed internal reference, read in the earlier review).
- Automatic checks at this head: all passed, including the targeted build, the dependency check, the section check and the supplier-gap check; none set aside.
- Rerun: `depcheck: 169 roadmaps, 1176 edges, 0 problem(s)`; `sections: 0 finding(s) against 47be388ce256 (CYCLE, UNRESOLVED and HELD block)`. Direct elaboration of Suggested.lean at the new pin: ten `sorry` warnings and nothing else; no signature changed since `5ec944d`.
- Filed text: none found.

Overlap check: carried forward from the review of `ff00df2`, which read QuasicoherentSheavesOnPrestacks, PresentableNCategories, DerivedInfinityCategories, PresheavesAndCompletions, DerivedModuleAlgebra, AnalyticStacks and DiamondEtaleCohomology; nothing shared, and this round adds no object. No cited id is dropped by an open pull request; this pull request drops none. The other open pull request that conflicts in this folder is covered by the description's rebasing arrangement, as before.

Source independence: changed passages only: 1 passage (a file path), 0 sources, nothing shared; no locator added, so no source has a largest share in this change. No layer is added, removed or reordered; the previous arrangement comparison stands.

Research link: the changed layer states Lurie's identification of `D(R)` with `HR`-module spectra (Higher Algebra, 2017, Theorem 7.1.2.13) and its comparison with symmetric spectra (Nikolaus–Scholze, 2018, Theorem A.7); the README names PrismaticCohomology, HabiroRings, RefinedTraceMethods and StableHomotopyKTheory among its consumers. Rests on the README and on HA as read.

Scope: mainstream mathematics — Lurie, Higher Topos Theory (Princeton University Press, 2009); Bhatt–Scholze, Invent. Math. 209 (2017); Nikolaus–Scholze, Acta Math. 221 (2018): publishers and volumes read from Crossref. Bhatt–Scholze, Astérisque 369 (2015), as the README gives it. Higher Algebra is an author manuscript, used with these. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Fingerprint classifications: the fingerprint report could not be made for this head, so the kinds the pull request's record gives were not assessed.
- Description-wide counts of fingerprint changes concern all folders and were not verified in this single-folder review.
- Bhatt–Scholze, Astérisque 369: the carried scope line uses the README's volume and year; the publisher's page was not read.

## Source issues

- none

## For the human reviewers

- none
