# Review of ModelCategories (pull request #4660 at 216ed23)
Folder: `TauCetiRoadmap/ModelCategoryTheory/ModelCategories/`
**Verdict:** accepted

**Summary.** Accepted: this head repairs the one finding of the previous review (the model structure on `Under X` is now cited as Mathlib's `ModelCategory.under` and no longer planned) and its two small corrections, and the repairs introduce no new problem; the rewritten route of §4.1.3 was checked step by step. One small correction remains, on a sentence of the description; there is no format note. The relation to pull request #2269 and the unread books remain for a human.

## C01 — One sentence of the description's "Series" paragraph still says the pull request is stacked on the previous branch

"They are stacked in merge order, each PR based on the branch of the previous one, so each diff shows only its own roadmap" is followed, two paragraphs later, by "Based on `main`, which has Parts AccessibleLimits and WeakFactorizationSystems", and the second is what the head shows. A reader of the first sentence looks for a base branch that is not there. Text that would be right: "They merge in this order; this one is based on `main`."

## Previous findings

- R01 — repaired: "Here `Over X` and `Under X` carry Mathlib's model structures `ModelCategory.over` and `ModelCategory.under`"; scope now lists "`Cᵒᵖ`, `Over X` and `Under X`"; `Over.opEquivOpUnder` and `opOpEquivalence` are gone from the contracts.
- C01 — repaired: the description says "Based on `main`", names the line of Part WeakFactorizationSystems, drops the paragraph on the pin and states the combinatorial scope of §4.1.3. One sentence of the series paragraph remains (C01 above).
- C02 — repaired: "*Needs:* §4.1.1, §4.1.2; Part AccessibleLimits §6.2.1, §6.2.2, and the surjections of `Arrow (Type w)` (a Check of its §6.2); Mathlib `Comma.isCardinalAccessibleCategory`".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §2.1.2, Quillen adjunctions on `Over`, `Under`; pushout along `x` | Mathlib `ModelCategory.under`, `ModelCategory.over` at the pin; `x = 𝟙 X` | README classes: created by the forgetful functor; Mathlib: `(cofibrations C).under` etc. by `rfl`. `x = 𝟙`: both functors the identity, Quillen. `x^*` preserves fibrations and trivial fibrations since both are created by forgetting | cites the library; consistent | none |
| §3.3.1, *Needs:* without §2.1.2 | the statement's inputs | statement uses the model structures on `Cᵒᵖ`, `Over X`, `Under X` only, all three Mathlib instances; no Quillen adjunction | *Needs:* line complete | none |
| §3.3.2 route, citation of §2.1.2 | `x_! ⊣ x^*` | §2.1.2 still states this Quillen adjunction; §3.3.2 *Needs:* lists §2.1.2 | citation resolves | none |
| §4.1.3 route: lifting as surjectivity | `i = ∅ ⟶ pt` in sets; `i = 𝟙 B`; `I = ∅` | `∅ ⟶ pt`: comparison map is `X ⟶ Y`, surjective iff `p` surjective = rlp. `𝟙 B`: comparison map the identity of `Hom(B, X)`, always surjective; every map has the rlp. Empty family: intersection is all of `Arrow C`; rlp of `∅` is all maps | both sides agree | none |
| §4.1.3 route: accessibility of the functor to `Arrow (Type w)` | `A`, `B` κ-presentable | `Hom(A, −)`, `Hom(B, −)` preserve κ-filtered colimits; the fibre product is a finite limit, which commutes with filtered colimits of sets; colimits in `Arrow` are computed on source and target | functor κ-accessible | none |
| §4.1.3 route: the supplier steps | Part AccessibleLimits §6.2.1, §6.2.2 and the Check of §6.2 on main | §6.2.1: preimage under an accessible functor between accessible categories of a replete, accessible, accessibly embedded full subcategory; §6.2.2: small intersections; the Check states the surjections of the arrow category of sets are such a subcategory. `Arrow C` accessible: Mathlib instance for `Arrow` | hypotheses of each step met | none |

The rows for the untouched statements stand as in the previous review, of `1d4f7ae`.

- Change since `1d4f7ae`: 81 lines of the README (§2.1.2, the *Needs:* line of §3.3.1, the route and *Needs:* line of §4.1.3, "Scope and ownership", "From Mathlib", "From … Part AccessibleLimits"); `Suggested.lean` unchanged; nothing changed outside the folder.
- Source locators checked against the text: HTT Cor. A.2.6.8 (HTT line 38125, statement and proof, for §4.1.3) and HTT Def. A.2.4.1 (HTT line 37810, for §3.3.1); both support the statements as written. §2.1.2 carries "(Standard.)" and no locator.
- Library declarations opened at the pins: `HomotopicalAlgebra.ModelCategory.under`, `ModelCategory.over` and the `_under_def` equalities in `Mathlib/AlgebraicTopology/ModelCategory/Over.lean`; `ModelCategory.transport` in `Mathlib/AlgebraicTopology/ModelCategory/Transport.lean` (still used by §6.2.2); `Comma.isCardinalAccessibleCategory` and the instance for `Arrow` in `Mathlib/CategoryTheory/Presentable/Comma.lean`.
- Cross-roadmap citations resolved: Part AccessibleLimits §6.2.1, §6.2.2 and the Check of §6.2, on main. Part MonoidalModelCategories (open) cites this Part's §2.1.2, which keeps its id and still names the structure on `Under X` and the Quillen adjunctions.
- Elaboration: `Suggested.lean` elaborates with 20 `sorry` warnings and nothing else. Every automatic check passed.
- Dependency check: `depcheck: 34 roadmaps, 156 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Outside the folder the pull request changes the family index (12 lines) and one line of Part WeakFactorizationSystems' downstream consumers, as before and as the description now says.

Overlap check: read MonoidalModelCategories, ReedyCategories, EnrichedHomotopyTheory, SimplicialCategories and the ModelCategories folder of #2269 (open), WeakFactorizationSystems, AccessibleLimits and the family index (main), as in the previous review. Quillen functors, properness, homotopy colimit cocones, accessible and combinatorial model categories, induced and diagram structures: owner this Part. Accessible weak factorization systems: owner WeakFactorizationSystems. Preimages and intersections of accessibly embedded subcategories: owner AccessibleLimits, cited. The model structure on `Under X`: owner Mathlib, now cited. Main has no ModelCategories folder: no second copy.

Source independence: changed passages only: 2 passages compared with 1 source (the route of §4.1.3 and the sentence of §3.3.1 with HTT), none shared: the route takes the same mathematical steps as the proof of HTT Cor. A.2.6.8 in its own sentences, the displayed map being forced; no layer added, removed or reordered, so the arrangement stands as before (largest share Cisinski, 34 of 96 locators; contents compared with Cisinski and HTT: independent). Hovey and Hirschhorn could not be read.

Research link: The headlines are Smith's recognition theorem (Beke 2000), the acyclicity theorem for induced model structures (Hess–Kędziorek–Riehl–Shipley 2017; Garner–Kędziorek–Riehl 2020) and accessible model categories (Rosický 2017), prerequisites of the model-categorical foundations of higher category theory (Lurie 2009; Cisinski 2019). Rests on the README's references and the texts read.

## Not verifiable

- Hovey, *Model Categories* (15 locators) and Hirschhorn (Prop. 8.5.4, Thm 11.6.1): no legal copy; as in the previous review.
- Joyal–Tierney, *Strong stacks*; Rezk's note; Crans; Joyal's CRM notes: not read; as in the previous review.
- Simpson, Thm 8.7.3 of the printed book: only the arXiv numbering (Thm 9.9.7) was read.
- HTT, Prop. A.2.3.1 (diagram lost in the text read) and Def. A.2.6.1 (not opened).

## Source issues

- **Misprint** in GKR at Proposition 2.3 (2), arXiv version: the source says the left-lifted model structure exists on `C`; it should be on `K`, the source of the left adjoint `V`; affects nothing.
- **Gap** in Rosicky at Remark 5.2 (2), arXiv v2: the source says the weak equivalences of an accessible model category are accessible and accessibly embedded, as a pullback of the trivial fibrations; it should justify that the trivial fibrations are closed under sufficiently filtered colimits; affects nothing.

## For the human reviewers

- **Scope.** Open pull request #2269 adds the same folder and conflicts with this one in `ModelCategories/README.md`, `ModelCategories/Suggested.lean` and the family index; the description says this series "will eventually supersede #2269". Which text merges is decided in neither.
- **Licence.** Cisinski and HTT were read from their authors' pages; Rezk's note and Joyal's CRM notes are unpublished and are cited for §4.3.2 and §2.3.2.
- **Not tested.** Hovey (15 locators) and Hirschhorn could not be read: wording and arrangement were not compared with them. The source with the largest share, Cisinski, was read.
