# Review of WeakFactorizationSystems (pull request #4660 at d6824a2)
Folder: `TauCetiRoadmap/ModelCategoryTheory/WeakFactorizationSystems/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `75253ee`. The one changed sentence, the list of sections Part ModelCategories uses in "Downstream consumers", was checked against every citation of this roadmap in `TauCetiRoadmap/ModelCategoryTheory/ModelCategories/README.md` at this head and against the newly listed §4.1.1 and the no longer listed §3.3.2; it is now exact. Accepted with no finding; two small corrections to the pull request's description and no format note, none blocking, and nothing is left for a human to decide.

## C01 — The description says the pull request touches only its own directory and the family index, but it also changes one line of this roadmap

A reader of the description does not learn that a roadmap on `main` is revised. The sentence is "Besides its own directory it touches only `TauCetiRoadmap/ModelCategoryTheory/README.md`"; the head also changes `TauCetiRoadmap/ModelCategoryTheory/WeakFactorizationSystems/README.md`, in "Downstream consumers" (line 424), where the list for Part ModelCategories has §4.1.1 in place of §3.3.2. Text that would be right: "Besides its own directory it touches `TauCetiRoadmap/ModelCategoryTheory/README.md` (this Part's entry in the family index and the section "Scope and boundaries") and one line of Part WeakFactorizationSystems, whose list of the sections Part ModelCategories uses now names §4.1.1 instead of §3.3.2; no section, statement or declaration of that roadmap changes."

## C02 — The description still says the pull request is stacked on the WeakFactorizationSystems branch

The sentence "Stacked on #4659 (base `mct/02-weak-factorization-systems`); to be retargeted to `main` once that merges" describes an earlier state: the pull request's base is `main`, and Part WeakFactorizationSystems is on `main` (its README at the merge base `75253ee` is the text this pull request revises). Text that would be right: "Based on `main`, which has Parts AccessibleLimits and WeakFactorizationSystems."

## Previous findings

The previous review, of this folder as it merged into `main`, had no finding, no small correction and no format note; nothing was to be repaired. The folder's text at the merge base is identical to `main`'s.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| "Downstream consumers", the list for Part ModelCategories (changed) | every `Part WeakFactorizationSystems §…` citation in the ModelCategories README at this head | cited there: §1.1.1, §1.1.2, §1.1.3, §2.1.1, §2.1.2, §3.2.1, §3.2.2, §3.2.3, §4.1.1, §4.2.3, §4.2.4; listed here: the same eleven; §3.3.2 cited nowhere there | equal as sets; also equal to that README's supplier contract | none |
| §4.1.1 (newly listed; untouched) | `V = 𝟭` on sets with (injections, surjections); `K` the terminal category, `V` the initial object | `inj.rlp.llp = surj.llp = inj`; on the terminal category `L.inverseImage V = ⊤`, `⊤.rlp.llp = ⊤` | true in both; `llp_rlp_llp : T.llp.rlp.llp = T.llp` at the pin as the route uses it | none |
| ModelCategories §5.1.1 against §4.1.1 (the citing statement) | its hypothesis "both weak factorization systems of `M` have right-liftings along `U`" | the right-lifted pair `((U⁻¹R).llp, U⁻¹R)` is defined in §4.1.1 and nowhere in §3.3.2 (local presentability of cloven maps) | §4.1.1 is the section used | none |
| Conventions, directions of lifting, against GKR (2.2) | GKR line 226, printed p. 5 | left: `(V⁻¹L, (V⁻¹L).rlp)`; right: `((U⁻¹R).llp, U⁻¹R)`, for a weak factorization system | agrees with §4.1.1 | none |

- Source locators read at the text: 1 (GKR (2.2), GKR line 226; the running head of that page reads 5, as cited).
- Library declarations opened at the pin: `MorphismProperty.llp_rlp_llp` and `MorphismProperty.rlp_llp_rlp` in `Mathlib/CategoryTheory/MorphismProperty/LiftingProperty.lean`.
- Cross-roadmap citations resolved: the eleven sections Part ModelCategories cites exist under those numbers in this README; this README's other consumer lists and its supplier citations are untouched and name no roadmap off `main` as a supplier.
- Record: README at the merge base against the head: 5 layers, none removed, retitled or added; no item removed; no heading and no Lean declaration changed.
- Dependency check: `depcheck: 34 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- The automatic checks pass at this head. `Suggested.lean` is unchanged and elaborates with five `sorry` warnings, one per theorem, and nothing else; its signatures and the one-tactic probe stand as in the previous review, since no declaration changed.
- Changes outside the folder: the ModelCategories folder and the family index only, both the pull request's own. The live head is one empty commit ("Re-trigger CI") ahead of the head reviewed and changes no file.
- Downstream use: not rerun (a review of a change; the changed sentence is the consumer list itself, matched clause by clause in the first row).

Overlap check: read ModelCategories and MonoidalModelCategories (open, same family) and AccessibleLimits (main); nothing shared: the change adds no object, and no open pull request other than this one changes this roadmap.

Source independence: changed passages only; 1 passage compared with 1 source (GKR), none shared (the changed sentence is a list of this roadmap's section numbers); largest share GKR, 22 of 32 locators; the diff adds, removes and reorders no layer, so the arrangement was not compared.

Research link: Layer 4 is the lifting theorem of Garner–Kędziorek–Riehl (2018 preprint, published 2020), used for left- and right-induced model structures (Hess–Kędziorek–Riehl–Shipley 2017), which Part ModelCategories Layer 5 states; Layers 3 and 5 are Rosický's accessible and Bourke–Garner's algebraic weak factorization systems. Rests on the README's sources and Downstream consumers and on GKR.

## Not verifiable

- The consumer lists for Parts ReedyCategories, CylinderModelStructures, MonoidalModelCategories and BousfieldLocalization (untouched) were not compared with those roadmaps' open heads.
- The sampled sections other than §4.1 lie in text the change neither alters nor affects; their locators were not read again.

## Source issues

- none

## For the human reviewers

- none
