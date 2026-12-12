# Review of CylinderModelStructures (pull request #5440 at 928ca29)
Folder: `TauCetiRoadmap/ModelCategoryTheory/CylinderModelStructures/`
**Verdict:** accepted

**Summary.** Accepted. This is an incremental re-review of the 16 lines changed since `73d024a`: both small corrections of the previous review are repaired, the new sentence of §1.2.3 on the two-sided anodyne class is correct and is what Cisinski's Ex. 2.4.13 constructs, and the Mathlib names added to §1.1.2 exist at the pin. There is one small correction (the pull request's description does not say that this folder now differs from the one approved in #4662) and one format note carried over on needs lines; neither blocks. Three points are left for the human reviewers.

## C01 — The description presents this folder as the state approved in #4662, but the head differs from it in §1.1.2, §1.2.3 and §2.2.5

The description says the pull request "collects the state of these pull requests when they were approved", and then lists, folder by folder, how MonoidalModelCategories, ReedyCategories, KanQuillen, EnrichedHomotopyTheory, BousfieldLocalization and EnrichedCategories differ from the approved folders. For CylinderModelStructures it has only "approved in #4662" and no such list, so a reader takes the folder to be unchanged. It is not: against the head of #4662 (`68fc8d2`) the README differs by 12 added and 4 removed lines, and one of them adds a statement (the two-sided construction in §1.2.3).

A paragraph of the same form as the others would make the text right, for example: "Part CylinderModelStructures differs from the folder approved in #4662 as follows: §1.2.3 also constructs the smallest class containing `S` that is both right and left anodyne (Cisinski, Ex. 2.4.13), and §2.2.5 names that class; the *Needs* line of §1.1.2 and the "From Mathlib" contract cite `ParametrizedAdjunction.hasLiftingProperty_iff` and `Functor.PushoutObjObj`. No other statement changes, and its `Suggested.lean` is unchanged."

## N01 — Four needs lines leave out what their statements use

§1.2.2 has no needs line although it uses §1.2.1; §3.2.1 has none although it refers to the structure of §3.1.1; §3.2.2 applies §2.1.3 and §2.1.4 inside `Over Y` without listing §3.1.1; in §2.2.3 the description of the homotopy category rests on Mathlib's localization at bifibrant objects (`AlgebraicTopology/ModelCategory/BifibrantObjectHomotopy.lean`), which the needs line does not name.

## Previous findings

The previous review, of `73d024a`, had no finding; its two small corrections and its format note are accounted for here.

- C01 (previous) — repaired: §1.2.3 now adds "With `S` enlarged by the maps `∂₀ ⊠ i` for `i ∈ M`, the same construction generates the smallest class containing `S` that is both right and left anodyne", and §2.2.5 reads "right and left anodyne extensions".
- C02 (previous) — repaired: §1.1.2 reads "*Needs:* Part AccessibleLimits §7.1.2; Mathlib `ParametrizedAdjunction.hasLiftingProperty_iff`, `Functor.PushoutObjObj`", and "From Mathlib" states the lemma with both file names.
- N01 (previous) — not repaired: §1.2.2 and §3.2.1 still have no needs line; §3.2.2 still reads "*Needs:* §2.1.3, §2.1.4, §3.2.1."; §2.2.3 "*Needs:* §2.2.1, §1.3.2." Written again as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §1.2.3, new sentence (two-sided class) | `Λ` = closure of `S ∪ {∂₀ ⊠ i, ∂₁ ⊠ i : i ∈ M}` under `∂I ⊠ −`; sets with `I = {0,1} × −`, `M = {∅ ⟶ ∗}`, `S = ∅`; simplicial sets with `Δ[1] ⊗ −` | For `p ∈ Λ.rlp` the map to `Y^I ×_Y X` at `ε = 0` lifts against `M`, so against `L`: `∂₀ ⊠ i ∈ Λ.rlp.llp` for all `i ∈ L`. Any right-and-left class containing `S` contains `Λ`, hence `Λ.rlp.llp`. Sets: `{0} ⊆ {0,1}` and `{1} ⊆ {0,1}` generate the same class (injections with non-empty source, `𝟙_∅`). Simplicial sets: all horns against right horns only; `{0} ⊆ Δ[1]` separates them | true; equals Cisinski (2.4.13.1)–(2.4.13.3) with `ε = 0, 1` | none |
| §2.2.5, reworded | right, left, two-sided readings for `Ω × −` | `Ω × X ⟶ X` a trivial fibration, so each `∂_ε` is a trivial cofibration and `TC` is a right and a left class; `J ⊆ An ⊆ TC` gives `An = TC`; needs line §1.2.3 now builds the class named | true; Cisinski Rem. 2.4.20 | none |
| §1.1.2, needs line and "From Mathlib" | `ParametrizedAdjunction.hasLiftingProperty_iff` at the pin | statement there: `HasLiftingProperty sq₁₂.ι f₃ ↔ HasLiftingProperty f₂ sq₁₃.π` for `adj₂ : F ⊣₂ G`, `sq₁₂ : F.PushoutObjObj f₁ f₂`, `sq₁₃ : G.PullbackObjObj f₁ f₃`; with `f₁ = ∂_ε`, `sq₁₂.ι = ∂_ε ⊠ i`, `sq₁₃.π` the map to `Y^I ×_Y X` | names, files and the prose description agree with the pin | none |

The rows for the untouched statements stand as in the previous review, of `73d024a`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1.2 | AccessibleLimits §7.1.2 | yes (main) | yes: a functor out of a locally presentable category is a left adjoint exactly when it preserves small colimits | gives `X ↦ X^I` |
| 1.2.3 | WeakFactorizationSystems §1.1.1 | yes (main) | yes: `I ≤ J.rlp.llp` gives `I.rlp.llp ≤ J.rlp.llp` | used for minimality, on both sides |

- Source locators checked against the text: Cisinski Ex. 2.4.13 with (2.4.13.1)–(2.4.13.4) (printed pp. 54–55; Cisinski lines 2504–2545) and Rem. 2.4.20 (Cisinski lines 2623–2631). The example takes both ends `ε = 0, 1` and calls the result the smallest class of anodyne extensions containing `S`; the remark uses that class for `Ω`.
- Library declarations opened at the pin: `CategoryTheory.ParametrizedAdjunction.hasLiftingProperty_iff` (`Mathlib/CategoryTheory/LiftingProperties/ParametrizedAdjunction.lean`), `CategoryTheory.Functor.PushoutObjObj` and `PullbackObjObj` (`Mathlib/CategoryTheory/Limits/Shapes/Pullback/PullbackObjObj.lean`).
- Citations of the changed sections by other roadmaps, read at their heads: KanQuillen §1.1.3 (this pull request) uses §1.2.3 for "the smallest class that is both", now stated; InfinityCategoryFoundations and CartesianFibrations (#5273) cite §1.2.3 for the two-sided class, now stated. No id changed.
- Automatic checks: the worker's all passed at this head. Run again by hand they report only the pull request's other roadmap folders as changes outside this one; these are the pull request's own. Outside the roadmap folders and the family index the pull request changes nothing.
- Elaboration of `Suggested.lean`: `sorry` the only warning (two declarations); the file is unchanged since `73d024a`.
- Dependency check output: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- The pull request's text: title and prose read against the head. For this folder they are right (a new roadmap, seven folders and the family index) except for the omission in C01; the folder at the pull request's first commit is identical to the head of #4662, and the head differs from it by the 16 lines reviewed here.

Overlap check: read ModelCategories, WeakFactorizationSystems, the family index (main), KanQuillen (this pull request), InfinityCategoryFoundations and CartesianFibrations (#5273); nothing shared. The change adds no object: the two-sided class of §1.2.3 is owned here and consumed by KanQuillen §1.1.3 and #5273.

Source independence: changed passages only; 2 passages compared with 1 source (Cisinski, Ex. 2.4.13 and Rem. 2.4.20), none shared beyond what the mathematics forces; largest share Nguyen, 44 of 75 locators, as in the previous review; the diff adds, removes and reorders no layer, so the contents were not compared again.

Research link: §2.2.1 is Nguyen's existence theorem (Nguyen 2019, Thm 2.17), the directed form of Cisinski (2019, Thm 2.4.19) and Olschok (2011, Thm 3.16); Nguyen applies it to the covariant, contravariant and (co)Cartesian model structures (Thms 4.5, 4.29). Rests on the README's sources; Part KanQuillen and the open ∞-category foundations consume it.

## Not verifiable

- Simpson, Thm 9.9.7 (arXiv) = Thm 8.7.3 (print): cited only through Part ModelCategories §4.2.3; not opened.
- Joyal, Prop. E.1.10 (uniqueness): cited only through Part ModelCategories §2.3.2; not opened.
- Whether Nguyen's article has appeared in a journal: the README cites arXiv version 1 only; not looked up.

Automatic checks set aside as false positives: run by hand against the base, the check for changes outside the folder lists the files of the pull request's six other roadmap folders, which are its own roadmaps and not changes outside it; the leads that eleven Lean declarations lost a binder (each names a category or colimit instance that the elaborated type carries or does not need); a declaration `on` that does not exist, read out of the docstring phrase "structure on"; and the namespace of the Lean file, named in the Conventions and reported as a Lean name found nowhere.

## Source issues

- none

## For the human reviewers

- **Scope.** The source with the largest share of the locators (Nguyen, 44 of 75) is cited in its arXiv version 1 only, with no journal reference. Cisinski (Cambridge, 2019) and Olschok (Appl. Categ. Structures, 2011) are refereed.
- **Licence.** The copy of Cisinski's book linked in the References (the author's page) states that it is free to view and download for personal use only and not for derivative works. No passage of it was found reproduced.
- **Order.** The open pull request #5273 (InfinityCategoryFoundations, CartesianFibrations) cites this roadmap in many sections, §1.2.3 among them. #2270 plans the simplicial covariant and contravariant model structures by Lurie's route; no object is shared with this roadmap at present.
