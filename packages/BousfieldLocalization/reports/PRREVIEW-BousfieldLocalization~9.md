# Review of BousfieldLocalization (pull request #5440 at 928ca29)
Folder: `TauCetiRoadmap/ModelCategoryTheory/BousfieldLocalization/`
**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 114 lines changed since `73d024a`: the four small corrections and the format note on imports of the previous review are repaired, the repairs introduce no new problem, and the description of the pull request now agrees with this head for this folder. One format note is carried over (the letter `S` against `T`, and the theorem names absent from the README); it does not block. Two points are left for the humans.

## N01 — The first headline theorem calls the set of maps `S`; the rest of the README calls it `T`

README lines 17–19 use `S`, §2.1.1 onwards `T`; one letter throughout would help. The names of the five theorems of `Suggested.lean` appear nowhere in the README, so a prose statement is matched to its formal one only through the Lean docstrings.

## Previous findings

The previous review had no finding (no R-numbered point). Its small corrections and format notes, at this head:

- C01 — repaired: Conventions (line 46) reads "`SSet.IsWeakHomotopyEquivalence` (see the supplier contracts)"; "From Tau Ceti" (line 382) reads "At the pinned revision, under `TauCeti/AlgebraicTopology/SimplicialSet/`". The pin `f98bd9c` declares the class.
- C02 — repaired: the third Check after §3.3.4 (line 339) reads "The second clause of §3.3.1 is about homotopy colimits, not colimits".
- C03 — repaired: §1.1.3 adds Part KanQuillen §2.3.2; §3.2.2 adds Part ModelCategories §3.2.6, §3.3.5; §3.3.2 adds §3.1.1, §3.1.4, §6.2.2 and Dugger II Cor. 4.4, Props 4.2, 4.6; §3.3.3 adds §3.3.1, §4.1.2, Part AccessibleLimits §7.1.2.
- C04 — repaired: the description lists how this folder differs from the one approved in #4667 (imports, three restated classes, the class at the pin, the *Needs* lines and the locator of §3.3.2).
- N01 (imports of sibling `Suggested` modules) — repaired: the header imports Mathlib and `TauCeti.AlgebraicTopology.SimplicialSet.WeakHomotopyEquivalence` only; three classes are restated in the file.
- N02 (`S` against `T`, theorem names) — not repaired: raised again as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `IsLeftQuillenBifunctor` (restated) | token comparison with Part MonoidalModelCategories' declaration; bifunctor constant in the first variable | five fields identical; constant bifunctor: all pushout-products isomorphisms, `F(∅, Y)` not initial, excluded by `isInitial_left` | same class | none |
| `IsModelCategoryOver` (restated) | comparison with Part MonoidalModelCategories; `V` simplicial sets, `Q = 𝟙`, `q = id` | two fields identical; unit clause gives an identity, so no extra condition, as README of §3.1.1 there says | same class | none |
| `IsCombinatorialModel` (restated) | comparison; universes at `M : Type u'`, `Category.{u} M`; simplicial sets | fields identical; `.{u}` sets the size universe `w` to `u`; `I` boundary inclusions, `J` horns, both small: holds for Kan–Quillen | same class, non-vacuous | none |
| `levelwiseWeakEquivalences` | old body `KanQuillen.weakHomotopyEquivalences`, new body the explicit predicate | Part KanQuillen defines its class as `fun _ _ f ↦ IsWeakHomotopyEquivalence f`: the two bodies are the same term | unchanged meaning | none |
| `exists_leftBousfieldLocalization`, `exists_isQuillenEquivalence_localization`, `_simplicial`, `_leftLinear` | elaborated types after the renaming | each mentions the local classes with the explicit model structures `MS`, `MA`, `N`; action and adjointness binders present in `mapSpace`, `mapSpaceMap`, `IsFibrantLocal` | agree with README §2.1.1, §3.3.3, §3.3.4 | none |
| §1.1.3 *Needs* | `n = 0`; fibrant `Z`, cofibration `t` between cofibrants | `Map(t, Z)` is a Kan fibration; it is a weak equivalence iff a trivial fibration (Part KanQuillen §2.3.2) iff lifting against `∂Δ[n] ⊆ Δ[n]`, by adjunction the stated pushout-products | input is used and now listed | none |
| §3.2.2 *Needs* | copower of `Γ(c)` against a horn inclusion | induction over simplices needs pushouts and transfinite composites of weak equivalences: Part ModelCategories §3.3.5 (gluing), §3.2.6 (transfinite form) state these | listed | none |
| §3.3.2 locator and *Needs* | Dugger II Cor. 4.4, Props 4.2, 4.6 | Cor. 4.4: homotopically surjective iff `hocolim(C × Δ ↓ X) ⟶ X` weak equivalence for fibrant `X`; Prop. 4.2 identifies it with `Re Q Sing X`; Prop. 4.6 compares with `hocolim(C ↓ X)`; both proofs of Prop. 3.3 open with Cor. 4.4 | source supports the statement | none |
| §3.3.3 *Needs* | Dugger II Prop. 3.2, proof conditions (1)–(5) | (2) is §3.3.1 first clause; (3), (4) are Part ModelCategories §4.1.2; (5) is Part AccessibleLimits §7.1.2, last clause (`U C` and `M` locally presentable) | listed | none |
| Check after §3.3.4 | which clause of §3.3.1 concerns `hocolim (C ↓ X)` | clauses: filtered colimits; homotopy colimit over `C ↓ X`; factorizations. The Check tests the second | true | none |

The rows for the untouched statements stand as in the previous review, of `73d024a`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions (Lean names) | MonoidalModelCategories §3.1.1 | yes | yes | `V`-model and simplicial model categories |
| Conventions (Lean names) | ModelCategories §2.4.1 | yes | yes | left Quillen bifunctor, with the condition on initial objects |
| Conventions (Lean names) | ModelCategories §4.1.1 | yes | yes | combinatorial |
| Conventions (Lean names) | ModelCategories §2.2.1 | yes | yes | adjunct form of a Quillen equivalence |
| §1.1.3 | KanQuillen §2.3.2 | yes | yes | Kan fibration + weak homotopy equivalence = trivial fibration |
| §1.1.3 | MonoidalModelCategories §3.1.1 | yes | yes | hom-object form of the axiom |
| §3.2.2 | ReedyCategories §4.2.1 (i) | yes | yes | weighted colimit left Leibniz |
| §3.2.2 | ModelCategories §1.1.1 | yes | yes | K. Brown's lemma |
| §3.2.2 | ModelCategories §3.2.6 | yes | yes | transfinite gluing |
| §3.2.2 | ModelCategories §3.3.5 | yes | yes | gluing lemma |
| §3.3.2 | ModelCategories §3.1.1 | yes | yes | homotopy colimit of a cocone |
| §3.3.2 | ModelCategories §3.1.4 | yes | yes | detection by a cofibrant replacement of the diagram |
| §3.3.2 | ModelCategories §4.1.2 | yes | yes | accessible replacements |
| §3.3.2 | ModelCategories §6.2.2 | yes | yes | `Lcolim` for an accessible model category |
| §3.3.3 | ModelCategories §2.2.1 | yes | yes | Quillen equivalence |
| §3.3.3 | ModelCategories §4.1.2 | yes | yes | accessible replacements |
| §3.3.3 | AccessibleLimits §7.1.2 | yes | yes | right adjoints between locally presentable categories are accessible |

- Elaboration: `lake env lean` on `Suggested.lean`, exit 0, five `sorry` warnings (lines 86, 181, 243, 256, 274) and nothing else. The elaborated types of the 17 declarations were compared with the README: no binder lost (the three definitions and the theorem of the section on a general `A` keep the category, the action and the adjointness instances).
- Source locators checked against the text (changed passages): DuggerPresentations lines 205–232 (Prop. 3.2 and its proof), 310–321 (Prop. 4.2), 353–357 (Cor. 4.4), 383–387 (Prop. 4.6), 448–456 and 557–572 (the two proofs of Prop. 3.3). The seeded sample falls in the changed passages only at §3.3 (these locators) and §1.1, §3.2 (*Needs* lines, no locator changed).
- Library declarations opened at the pins: Tau Ceti `SSet.IsWeakHomotopyEquivalence` (`TauCeti/AlgebraicTopology/SimplicialSet/WeakHomotopyEquivalence.lean`, pin `f98bd9c`). The restated classes were compared with Part MonoidalModelCategories' `Suggested.lean` at this head; the fully qualified names differ by namespace, so no name is declared twice.
- Cross-roadmap citations resolved: the 17 rows above; ModelCategories and AccessibleLimits are identical on main and at this head, the other Parts were read at this head.
- Dependency check: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks pass; their one note is the bare `import Mathlib`, which is not raised.
- Pull request text: title and description read against this head. For this folder every sentence holds (a new roadmap; imports; the three restated classes; the class at the pin; the *Needs* lines and the locator of §3.3.2; no statement changed). The family index does gain entries 4 to 9 and the three scope bullets. No change outside the pull request's own folders.
- Overlap check: read PresentableInfinityCategories and DerivedInfinityCategories (#2270), InfinityCategoryFoundations (#5273), ModelCategories, AccessibleLimits and the ModelCategoryTheory index (main and this head). Shared objects: left Bousfield localization and Dugger's theorem; owner is this roadmap (ModelCategories on main hands Bousfield localization to it); #2270 and #5273 consume and do not restate. Nothing is owned twice.
- Source independence: changed passages only: 4 passages compared with 1 source (DuggerPresentations), none shared; the diff adds, removes or reorders no layer, so the arrangement stands as compared in the previous review (largest share DuggerPresentations, 18 of 43 locators there, to which the change adds Cor. 4.4 and Props 4.2, 4.6: independent).
- Research link: Layer 3 is Dugger's presentation theorem (Dugger 2001, both papers); with Layers 1–2 (HTT §A.3.7) it is what Lurie uses in HTT, Prop. A.3.7.6 to identify presentable ∞-categories with combinatorial simplicial model categories, planned in PresentableInfinityCategories §8.1 (#2270). Rests on the sources read and that README.

## Not verifiable

- Adámek–Rosický, Thm 1.66, which Part AccessibleLimits §7.1.2 cites and Dugger II's proof of Prop. 3.2 uses for condition (5): no text in the cache; the supplier section was read, not its source.
- Hovey, *Model categories*, Cor. 5.1.4, behind the route of §3.2.2: no text in the cache (as in the previous review).

Automatic checks set aside as false positives: when I ran the checks again without telling them which sibling folders belong to the pull request, they reported the six other roadmap folders this pull request adds as changes outside the folder; they are the pull request's own.

## Source issues

- none

## For the human reviewers

- PresentableInfinityCategories and DerivedInfinityCategories in #2270 cite "ModelCategoryTheory, Part EnrichedLocalization" for these theorems; no such Part exists on main or in an open pull request. The objects are this roadmap's §1.1.1, §2.1.1, §3.3.3–§3.3.4.
- HTT is cited from the author's PDF of 9 April 2017 on the author's page, not from the published book; the README says so under References.
- Part AccessibleLimits on main lists its consumers (README line 469): "Part BousfieldLocalization uses §6.2.1". This roadmap now also cites its §7.1.2 (§3.3.3); that line on main is outside this pull request.
