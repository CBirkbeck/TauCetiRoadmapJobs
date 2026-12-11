# Review of Straightening (pull request #5273 at e854e6b)
Folder: `TauCetiRoadmap/InfinityCategoryTheory/Straightening/`
**Verdict:** needs changes

**Summary.** Changes are still needed, for the one reason of the previous review: the folder is identical to the head that review read, so §4.2.5 and the rectification theorem §5.6.1 still use the classification of cocartesian fibrations over the nerve of a category at a size Part CartesianFibrations does not state, and §4.2.5 still places a functor in a universe its values need not lie in. The changes made since then to the two sibling Parts leave every section this roadmap cites in place, with the statements it uses. Five small corrections and one format note are carried over unchanged, none blocking; three matters are left for the human reviewers.

## R01 (P2) — §4.2.5 and §5.6.1 use the strict-transport classification over `N(C)` for fibrations whose total space is not in `SSet.{u}`, which Part CartesianFibrations does not state

An implementer who follows the two `*Needs:*` lines finds a supplier statement whose hypotheses do not cover the use, and in §4.2.5 a functor whose values are not in the universe the statement gives. The text of both sections is as the previous review read it.

Part CartesianFibrations, at this head, still fixes one universe: its §4.1.10 defines `sTr_{E/C}(C)` as the cocartesian sections `N(C_{C/}) → E`, and its §4.3.12 (tag 037P) is a bijection onto "equivalence classes of cocartesian fibrations `E → N(C)` with `E` in `SSet.{u}`".

- §4.2.5 (line 1597) assumes only "a cocartesian fibration of ∞-categories with fibers in `SSet.{u}`" and writes `sTr_{E/C} : C ⥤ SSet.{u}`. Take a category `C` whose set of objects is not `u`-small, with an initial object `c` and otherwise only identities, a nontrivial group `G` in `Type u`, and `E = N(C) × BG`. Every fiber is `BG`, and every edge of `E` is cocartesian. The vertices of `sTr_{E/C}(c)` are the functors `C_{c/} → BG`, that is the families in `G^S` with `S` the set of the other objects: not `u`-small. So `sTr_{E/C}` does not take values in `SSet.{u}` and `N^hc(sTr_{E/C})` is not a map to `QC`.
- §5.6.1 (line 2416) cites the same section for "the bijection `G ↦ N^G(C)` onto equivalence classes of essentially small cocartesian fibrations over `N(C)`". The supplier's bijection is onto classes with `E` in `SSet.{u}`; §4.3.11 is about essentially small `E` in `SSet.{u+1}`. The two sets agree once one knows that an essentially small cocartesian fibration over a `u`-small base is equivalent over the base to one with total space in `SSet.{u}`. This roadmap proves that in §6.9.1 with the API of §6.1.1, but neither is in the route or the `*Needs:*` line of §5.6.1.

The smallest change: in §4.2.5 replace "with fibers in `SSet.{u}`" by "with `E` in `SSet.{u}`" (and say that `C` is then `u`-small); in §5.6.1 add one sentence to the route, that every essentially small cocartesian fibration over `N(C)` is equivalent to one with total space in `SSet.{u}`, citing §6.9.1 and §6.1.1, and add both to its `*Needs:*` line. No cycle arises: §6.9.1 needs only §3.2, §4.1 and §4.3.

## C01 — §5.1.4 calls a subcategory with all objects and fewer morphisms "full"

"the full subcategory on the morphisms with `u` an isomorphism is the category of pointed categories" (line 1942). A full subcategory is determined by its objects; this one has every object of `Cat_*^lax` and only the morphisms `(G, u)` with `u` invertible. Write "the wide subcategory on the morphisms with `u` an isomorphism".

## C02 — Scope and ownership gives three statements to a Part that exists nowhere

"That planned Part also owns three statements this roadmap mentions" (line 3903). Part YonedaEmbedding is neither on main, nor an open roadmap pull request, nor a package under review. It would be accurate as "These three statements are outside this roadmap and belong to the planned Part YonedaEmbedding, which no roadmap states yet".

## C03 — §6.4.4 points to §10.4 of Part InfinityCategoryFoundations for a statement of its §10.3

The `*Needs:*` line of §6.4.4 (line 2929) ends "§10.4 (the comparison of slices with oriented fiber products)". In that Part the comparison is the slice diagonal, §10.3.6 (tag 02GH); §10.4 is pinched morphism spaces. Since §10.3 is already listed, move the parenthesis to it.

## C04 — The Layer 4 example on `E ↦ Eᵒᵖ` quotes the classical formula without the opposite on `F`, and §7.3.5 uses the quoted expression

"so the formula `∫^C F = (∫_{Cᵒᵖ} F)ᵒᵖ` does not hold" (line 1836). The classical formula, as §5.1.1 and Kerodon's Warning 5.6.2.6 have it, is `∫^C F = (∫_{Cᵒᵖ} Fᵒᵖ)ᵒᵖ`, with `Fᵒᵖ` the valuewise opposite; and `F ↦ (∫_{Cᵒᵖ} F)ᵒᵖ` is the construction §7.3.5 uses for `𝒮`-valued `F`. What fails is that `F ↦ Fᵒᵖ` is not composition with a simplicial functor on `QCat`. Suggested text: "so the classical formula `∫^C F = (∫_{Cᵒᵖ} Fᵒᵖ)ᵒᵖ` has no direct analogue: `Fᵒᵖ` is not the composite of `F` with a functor `QC → QC` induced by a simplicial functor; §7.2 supplies `σ` and §7.3.3 the formula `(∫_{Cᵒᵖ} (σ ∘ F))ᵒᵖ`".

## C05 — The description's list of sources for Straightening leaves out material the head has

The description gives "(the material of Kerodon, §5.4–§5.6 except §5.6.7, §8.1.1, parts of §8.6.7–§8.6.8, and of Cisinski–Nguyen)". The head also proves, in §1.0, Kerodon's Thm 2.3.4.1, Cor. 2.3.4.5, Thm 2.3.5.6, Ex. 2.4.3.11 and Constr. 2.4.6.16; in §7.1.1 and §7.1.14 to §7.1.15, §8.1.0, Prop. 8.1.2.1 and Cor. 8.1.2.3; and it leaves Ex. 5.6.1.9 to Part CartesianFibrations (§5.1.3). Text that would be right: "(Kerodon, §5.4–§5.6 except §5.6.7 and Ex. 5.6.1.9; §2.3.4, §2.3.5 and parts of §2.4; §8.1.0, §8.1.1, Prop. 8.1.2.1, Cor. 8.1.2.3; parts of §8.6.7–§8.6.8; Cisinski–Nguyen, §1 to §7)". No other sentence of the description is contradicted by this head.

## N01 — Ten targets carry neither a source locator nor the note used elsewhere for statements proved here

§2.1.7, §2.2.1, §3.0.1, §4.2.9, §6.9.1, §6.9.2, §6.9.4, §6.9.5, §6.9.6 and §7.3.4 cite no source; §5.1.3, §6.7.7 and §6.9.3 say "no locator; proved here" or "proved here from its *Needs:* items". The same note on the ten would tell a reader that no locator is missing.

## Previous findings

- R01 — not repaired: §4.2.5 still reads "a cocartesian fibration of ∞-categories with fibers in `SSet.{u}`, and `sTr_{E/C} : C ⥤ SSet.{u}`"; the `*Needs:*` line of §5.6.1 is still "§4.2.4, §4.3.11; Part CartesianFibrations §4.3 (tag 037P)". Written again as R01.
- C01 — not repaired: "the full subcategory on the morphisms with `u` an isomorphism" (§5.1.4). Written again as C01.
- C02 — not repaired: "That planned Part also owns three statements this roadmap mentions". Written again as C02.
- C03 — not repaired: "§10.3 (tag 01KF), §10.4 (the comparison of slices with oriented fiber products)". Written again as C03.
- C04 — not repaired: "so the formula `∫^C F = (∫_{Cᵒᵖ} F)ᵒᵖ` does not hold". Written again as C04.
- C05 — not repaired: the description still reads "§5.4–§5.6 except §5.6.7, §8.1.1, parts of §8.6.7–§8.6.8, and of Cisinski–Nguyen". Written again as C05.
- N01 — not repaired: the ten targets are unchanged. Written again as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §4.2.5 | `E = N(C) × BG`, `C` = a non-`u`-small set of objects with identities plus an initial `c`, `G ≠ 1` | fibers `BG`, `u`-small; all edges cocartesian; vertices of `sTr(c)` = functors `C_{c/} → BG` = `G^S`, not `u`-small | fails as stated: R01 |
| §5.6.1 | Part CartesianFibrations §4.3.12 at this head against §4.3.11 here | supplier: classes with `E` in `SSet.{u}`; §4.3.11: essentially small `E` in `SSet.{u+1}`; bridge §6.9.1 with §6.1.1, not cited | statement agrees with Kerodon Cor. 5.6.5.18; route: R01 |
| §6.2.3, §6.8.2 (cite the changed Part CartesianFibrations §6.3.1) | statement of §6.3.1 before and after the change; `κ` uncountable regular | statement word for word the same (monic categorical equivalence `K → L`, `κ`-small pullbacks to simplices kept); only the route for arbitrary `L` changed | use covered |
| §5.8.1 (cites the changed Part InfinityCategoryFoundations §14.0, tag 03RT) | §14.0.3 before and after | definition of exponential cofinality unchanged; one remark on HTT's second notation dropped | use covered |
| §3.1.6, §5.3.5, §7.2 (cite Part InfinityCategoryFoundations §12.4, tags 01Q0, 01Q1) | §12.4.5 before and after | statement unchanged; route now through `Δ[m−1] ⋆ Δ[n] ≅ Δ[m+n]` and a pushout-join; tags 01Q0, 01Q1 still in §12.4 | use covered |
| C03 | Part InfinityCategoryFoundations §10.3, §10.4 at this head | slice diagonal still §10.3.6 (tag 02GH); §10.4 pinched morphism spaces | correction stands |

The rows for the statements this change does not touch stand as in the previous review, of `f0bcaf7`.

- The folder: 0 lines changed since `f0bcaf7` (README 4130 lines, `Suggested.lean` 320 lines, 24 declarations).
- Changes outside the folder since `f0bcaf7`: the READMEs and Lean files of Parts CartesianFibrations and InfinityCategoryFoundations. Compared paragraph by paragraph after removing line breaks: 14 and 8 paragraphs differ; no heading and no numbered label is added, removed or renumbered; the cited paragraphs that differ are Part CartesianFibrations §6.3.1 and Part InfinityCategoryFoundations §10.5.3, §12.4.5, §14.0.3, §14.3.4 (statements unchanged except `min` corrected to `max` in §10.5.3, which no statement here uses).
- Library declarations opened: none new; the changed sibling text names Mathlib `MorphismProperty.llp_rlp_of_hasSmallObjectArgument` and Tau Ceti `SSet.join.stdSimplexIso`, which this folder does not use.
- Cross-roadmap citations resolved: the six rows below, for the cited sections that changed or that a remark touches; the remaining rows stand as in the previous review, since no cited heading or label moved.
- Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no upward or cyclic edge. Nothing outside `TauCetiRoadmap/InfinityCategoryTheory/` and `TauCetiRoadmap/GeneralizedCohomology/` is changed.
- Elaboration: `Suggested.lean` elaborates at the pins with 10 warnings, all `declaration uses sorry`; no `set_option`, no `lemma`.
- Automatic checks: one reported, on TeX syntax outside code spans; set aside (below).
- Description read against the head: no sentence contradicted; one list incomplete (C05).

Overlap check: read the Parts InfinityCategoryFoundations, CartesianFibrations and Straightening of this pull request, the Straightening, CartesianFibrations and LimitsAndKanExtensions of the other open pull request that adds this family, and GeneralizedCohomology, EnhancedDerivedSheaves and ModelCategories on main. Marked straightening and the equivalence with `Fun(S, Cat∞)` natural in the base: owner GeneralizedCohomology §2.11, named in Scope and ownership. The folder `Straightening` is also added by the other open pull request; the description says that one is rebased on this or closed. Thin 2-simplices and the Duskin nerve: owner Part InfinityCategoryFoundations §4.3. Nothing else shared.

Source independence: changed passages only; the folder has none, so 0 passages compared; largest share Kerodon, 469 of about 590 locators; no layer added, removed or reordered, so the arrangement was not compared again (independent in the previous review).

Research link: The universality theorem (§4.3.11) is Lurie's straightening equivalence on isomorphism classes (HTT, 2009, Thm 3.2.0.1; Kerodon, Thm 5.6.0.2); Layer 6 is the univalence and directed univalence of the universal cocartesian fibration (Cisinski–Nguyen, 2022), after Cisinski (2019), §5.2–§5.3. Rests on the README's locators and on Kerodon and Cisinski–Nguyen as read.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.2.5, §6.5.1 | Part CartesianFibrations §4.1 | yes | partly | §4.1.10 gives `sTr` in the universe of `E` and `C`; §4.2.5 asks only for small fibers: R01 |
| §4.2.5, §5.6.1 | Part CartesianFibrations §4.3 | yes | partly | §4.3.12 (tag 037P) is stated for `E` in `SSet.{u}`; §5.6.1 uses it for essentially small `E`: R01 |
| Layer 6, §6.2.3, §6.8.2, §6.7 | Part CartesianFibrations §6.3.1 | yes | yes | statement unchanged; smallness clause for arbitrary `L` now has a route |
| §6.4.4 | Part InfinityCategoryFoundations §10.4 (comparison of slices with oriented fiber products) | yes | no | that comparison is §10.3.6; §10.3 is cited in the same line: C03 |
| §3.1.6, §5.3.5, §5.3.6, §7.2 | Part InfinityCategoryFoundations §12.4 | yes | yes | tags 01Q0, 01Q1 there; §12.4.5 changed in its route only |
| §5.8.1 | Part InfinityCategoryFoundations §14.0, §14.3 | yes | yes | tag 03RT there; §14.3.4 changed in its route only |

## Not verifiable

- Cisinski, *Higher Categories and Homotopical Algebra*, §5.2–§5.3 and Thm 5.4.5 (28 locators): not read; as in the previous review.
- Nguyen, arXiv:1908.06879, Thm 4.45: cited through Part CartesianFibrations §6.2.2 only; not read for this folder.
- The printed pages of the HTT and HA locators: only the arXiv text of HTT was read in the previous review, for the statements, not the pages.
- Kerodon Rem. 8.6.8.7 and Prop. 8.6.7.12: their proofs use cartesian conjugates, which no roadmap states; the README says so, and §7.3.3 is proved without them.

Automatic checks set aside as false positives: the reported uses of `_{` and `^{` (583 occurrences in the README) every one stand inside a code span, some of which run over a line break.

## Source issues

- **Gap** in Cisinski–Nguyen at Thm 2.9 and Thm 2.11, pp. 10–11: the source says the two restrictions over the edge have the same cartesian and cocartesian edges, while its proof uses them as marked right fibrations; it should be that the restriction is also a cartesian fibration (`X = Δ^{1,2}`, `Y = X ⊔ pt` over `Δ[2]` otherwise contradicts Thm 2.9); affects a stated result.
- **Misprint** in Kerodon at Def. 5.6.6.1 (tag 038A), p. 1284: the source says the comparison map goes from `Fun(F(X), F(Y))` to `Hom_𝒮(X, Y)`; it should be to `Hom_𝒮(F(X), F(Y))`; affects nothing.
- **Misprint** in Kerodon at Def. 8.6.8.1 (tag 019V), p. 2103: the source says "cartesian vibration"; it should be "cartesian fibration"; affects nothing.

## For the human reviewers

- **Licence.** Kerodon (kerodon.net, PDF of 25 June 2026) carries 469 of about 590 locators; it is an online text with stable tags and no printed edition. Its terms of use were not settled here; no passage is copied.
- **Licence.** Layer 6 rests on Cisinski–Nguyen, arXiv:2210.08945, cited as a preprint; the README gives no journal reference.
- **Scope of sections.** README §1.1–§1.5 and §2.1–§2.2 treat the subjects of Kerodon §5.4.1–§5.4.9 in the same order (eight sections against nine); the `*Needs:*` chain forces the order. Whether that parallel is acceptable is a human's call.
