# Review of WeakFactorizationSystems (pull request #4660 at 216ed23)
Folder: `TauCetiRoadmap/ModelCategoryTheory/WeakFactorizationSystems/`
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `d6824a2`, and this round reads the pull request's title and description against the head. The one sentence this pull request changes in the roadmap, the list of sections Part ModelCategories uses, still matches every citation in the ModelCategories README, which did change since. Accepted with no finding; one small correction to the description's paragraph on the series and no format note, not blocking, and nothing is left for a human to decide.

## C01 — The series paragraph says each pull request is based on the previous one's branch and shows only its own roadmap, which is not so for this one

A reader who takes the paragraph "Series" at its word expects a base other than `main` and a diff confined to one folder. The sentence is "They are stacked in merge order, each PR based on the branch of the previous one, so each diff shows only its own roadmap". This pull request's base is `main`, as the description itself says two lines below, and its diff also has the family index and one line of `TauCetiRoadmap/ModelCategoryTheory/WeakFactorizationSystems/README.md`, as the description's third paragraph says. Text that would be right: "They are stacked in merge order: each PR is based on the branch of the previous one until that one merges, and then on `main`; apart from the changes named above, each diff shows only its own roadmap."

The rest of the description agrees with the head: the roadmap added, the two files touched outside its directory, the change of §3.3.2 to §4.1.1 with no section, statement or declaration of this roadmap changed, and the base.

## Previous findings

- C01 (a small correction of the previous report, which had no finding) — repaired: the description now reads "and one line of Part WeakFactorizationSystems, whose list of the sections Part ModelCategories uses now names §4.1.1 instead of §3.3.2".
- C02 (a small correction) — repaired: the description now reads "Based on `main`, which has Parts AccessibleLimits and WeakFactorizationSystems"; the series sentence beside it is C01 above.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| "Downstream consumers", the list for Part ModelCategories, against the ModelCategories README at this head (42 lines added, 39 removed there since `d6824a2`) | every `Part WeakFactorizationSystems §…` citation in its Needs lines and its supplier contract | cited: §1.1.1, §1.1.2, §1.1.3, §2.1.1, §2.1.2, §3.2.1, §3.2.2, §3.2.3, §4.1.1, §4.2.3, §4.2.4; listed here: the same eleven; §3.3.2 cited nowhere | equal as sets | none |
| §4.1.1, `(L.inverseImage V).rlp.llp = L.inverseImage V` (cited by the changed sentence) | sets, `(L, R)` = (injections, surjections): `V = 𝟭`; `V = (−) × ∅` | `V = 𝟭`: `inj.rlp = surj`, `surj.llp = inj`. `V = (−) × ∅`: every `V f = id_∅`, inverse image `⊤`; `⊤.rlp` = isomorphisms, whose `llp` is `⊤` | holds in both | none |
| ModelCategories §5.1.1, the statement citing §4.1.1 | its hypothesis "both weak factorization systems of `M` have right-liftings along `U`" | the right-lifted pair `((U⁻¹R).llp, U⁻¹R)` is defined in §4.1.1; §1.1.3 is cited beside it | §4.1.1 exists and states what is used | none |

The rows for the untouched statements stand as in the previous review, of `d6824a2`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (none) | (the folder changed by 0 lines; no changed section cites another roadmap) | — | — | the one line changed against `main` is a consumer list, not a supplier citation |

- Source locators read at the text: 0 new (no passage changed; the sampled sections lie in text the previous review passed).
- Library declarations opened at the pin: `MorphismProperty.llp_rlp_llp` and `MorphismProperty.rlp_llp_rlp` in `Mathlib/CategoryTheory/MorphismProperty/LiftingProperty.lean`, as the route of §4.1.1 uses them.
- Cross-roadmap citations resolved: the eleven sections Part ModelCategories cites exist under those numbers in this README (§4.1.1 at its bold label in Layer 4).
- Record: README at the merge base `75253ee` against the head: 5 layers, none removed, retitled or added; no heading and no Lean declaration changed; the folder's change against `main` is one line.
- Dependency check: `depcheck: 34 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- The automatic checks pass at this head. `Suggested.lean` elaborates with five `sorry` warnings, one per theorem, and nothing else.
- Changes outside the folder since `d6824a2`: the ModelCategories README only, the pull request's own. Against `main`: the ModelCategories folder and the family index, both the pull request's own.
- The pull request's text: title and five paragraphs of prose read against the head and the diff against `main`; base confirmed `main`; one sentence contradicted (C01).

Overlap check: read ModelCategories and MonoidalModelCategories (open, same family) and AccessibleLimits (main); nothing shared: the change adds no object, and no open pull request other than this one changes this roadmap.

Source independence: changed passages only; 0 passages compared, since the folder did not change since `d6824a2` (the one sentence changed against `main` is a list of this roadmap's section numbers); largest share GKR, 22 of 32 locators; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layer 4 is the lifting theorem of Garner–Kędziorek–Riehl (2018 preprint, published 2020), used for left- and right-induced model structures (Hess–Kędziorek–Riehl–Shipley 2017), which Part ModelCategories Layer 5 states; Layers 3 and 5 are Rosický's accessible and Bourke–Garner's algebraic weak factorization systems. Rests on the README's sources and Downstream consumers and on GKR.

## Not verifiable

- The consumer lists for Parts ReedyCategories, CylinderModelStructures, MonoidalModelCategories and BousfieldLocalization (untouched) were not compared with those roadmaps' open heads.
- The description's sentence on §4.1.3 of ModelCategories was checked only as far as that section's opening words ("in a combinatorial model category"); its `Suggested.lean` headline belongs to the review of that folder.

## Source issues

- none

## For the human reviewers

- none
