# Review of SmallPresheaves (pull request #4989 at 15aa773)

**Verdict:** needs changes

**Summary.** Changes are needed, for two reasons of library discipline rather than of mathematics: every statement of the three layers was recomputed on degenerate instances and holds, and both sources support them. `Suggested.lean` carries five `set_option` overrides that it does not need (it elaborates without them), and §2.1 with its Lean builds again the total category of a family of colimit presentations that the pinned Mathlib already has, without citing it. There are four small corrections and three format notes, none blocking, and three facts for the human reviewers.

## R01 (P2) — `Suggested.lean` carries five `set_option` overrides, and none of them is needed

A roadmap's Lean file must elaborate under the default options: a statement or a definition that is only shown to elaborate under a `backward.*` compatibility override is not known to be writable in the library, and a contributor who copies the definitions inherits the overrides.

The overrides stand before `SmallCopresheafPresentation.corepresentable` (line 56, `backward.defeqAttrib.useBackward`) and before `innerCocone`, `outerCocone`, `compositeLegs` and `bind` (lines 260, 270, 288, 299, `backward.isDefEq.respectTransparency false`). I removed all five lines from a copy of the file and elaborated it against the pinned Mathlib and Tau Ceti: no error and no warning. So the repair is to delete the five lines; nothing else changes.

## R02 (P2) — §2.1 builds again Mathlib's total category of a family of colimit presentations and does not cite it

An implementer who follows §2.1 and the Lean file adds to Tau Ceti a second copy of a construction that Mathlib owns, and a reader cannot tell which part of §2.1 is new.

At the pin, `Mathlib/CategoryTheory/Limits/Presentation.lean` has `CategoryTheory.Limits.ColimitPresentation` (a diagram, a cocone and its colimit property, with `self`, `ofIso`, `map`, `reindex`), and `Mathlib/CategoryTheory/Presentable/ColimitPresentation.lean` has `ColimitPresentation.Total`, `Total.mk`, `Total.Hom` (fields `base`, `hom`, `w`), `Total.Hom.comp`, the category instance, `Total.exists_hom_of_hom` and `ColimitPresentation.bind`. The Lean file here declares `Total`, `Total.mk`, `Total.Hom` (fields `base`, `repr`, `comm`), `Total.Hom.comp`, `totalCategory`, `total_exists_lift` and `bind` with the same shapes, and `SmallCopresheafPresentation.ofIso`, `cocone`, `corepresentable` repeat `ColimitPresentation.ofIso`, `cocone`, `self`. Neither §2.1 nor the Mathlib table of the supplier contracts names any of these. What is new here is real: Mathlib's `bind` and its lifting lemma assume filtered inner diagrams of finitely presentable objects, while §2.1 needs arbitrary small inner diagrams, with the lift obtained from Yoneda and joint surjectivity.

The smallest repair: cite `ColimitPresentation` and `ColimitPresentation.Total` in §2.1 and in the supplier table; say in one clause how the presentation of §1.1 differs from a `ColimitPresentation J F` (its diagram is given in `Xᵒᵖ` before composing with the Yoneda functor, which §1.2 uses); and state as the target of §2.1 the one thing Mathlib lacks, the composite presentation under the hypothesis that maps from each inner generator into a presented object factor through a leg. The Lean then uses Mathlib's `Total` rather than redeclaring it.

## C01 — No statement carries a locator, and the reference "§§1–2" does not contain the corepresentable test

The layers cite nothing at the claims; the only locators are the two lines of the reference list. Read against the texts: the definition of §1.1 is Day–Lack §2, first paragraph (small means a small colimit of representables) and Di Liberti Definition 2.2.4; local smallness (§1.2) is asserted in Day–Lack's introduction (p. 1) and in the sentence after Di Liberti's Definition 2.2.4, not in §§1–2; cocompleteness (§2.1) and the small-base case (§2.2) are Day–Lack §2, the paragraph after Remark 2.1; the corepresentable test of §3.1 and the restriction functor of §3.2 are Day–Lack Proposition 3.3, which is in §3; the second worked example is Day–Lack Examples 2.2 and 3.1; admissibility as a condition is Di Liberti Definition 2.2.13 (2). Putting these at the claims, and widening "§§1–2" to include Proposition 3.3, would let a reader check each statement.

## C02 — The small-base statements are stated only for a base whose objects form a type in the universe `w`

§2.2 and the last sentence of §3.1 say "small at `w`", and the Lean (`isSmallCopresheaf_of_smallBase`, `pAdmissible_of_smallBase`, `smallBaseCompletionEquivalence`) takes `C : Type w`. A base that is only essentially `w`-small, such as a full subcategory of presentable objects of a large category (its objects live in the large universe), is not covered, and the roadmap has no statement that smallness of a copresheaf is invariant under an equivalence of bases to bridge the gap. Di Liberti's remark 2.2.12 is phrased for essentially small bases. Would you either state §2.2 for an essentially small base, or add the invariance under equivalence as an item of Layer 1 and say that §2.2 is the strict case?

## C03 — The scope paragraph does not say who owns the universal property of `𝒫(X)`

Both sources introduce the category of small (co)presheaves as the free completion under small colimits (Day–Lack §2, after Remark 2.1; Di Liberti, after Definition 2.2.4), and a later user of `𝒫(X)` will look for it: a functor from `Xᵒᵖ` to a cocomplete category extends, uniquely up to isomorphism, to a colimit-preserving functor on `𝒫(X)`. The README proves the closure under colimits that this needs but neither states the property nor says where it is planned. One sentence in the scope section would settle it: either a section of this roadmap, or the name of the roadmap that owns it.

## C04 — Two declarations hold by `rfl` and two restate structure fields

`smallBaseCompletionEquivalence_functor` and `rawFunctorToSmallCopresheaf_inclusion` are proved by `rfl` (lines 412–417), and `SmallCopresheafPresentation.cocone` and `coconeIsColimit` (lines 49–54) repackage the fields `legs` and `isColimit`. As targets they ask an implementer for nothing. If the two `rfl` statements are kept as sanity checks that the equivalence is the inclusion on the nose, mark them as such in their docstrings.

## N01 — The README's mathematics is in TeX delimiters

Every formula of the README is written `$…$` with `\mathcal`, `\colon`, `\mathbf`, `^{\mathrm{op}}`; the house style is Unicode with code spans (`𝒫(X)`, `Y(y, f(−))`, `Xᵒᵖ`).

## N02 — Three instances have no docstring

`totalCategory` (line 206), `smallCopresheaf_colimitsClosed` (line 340) and `rawFunctorToSmallCopresheaf_isEquivalence` (line 407).

## N03 — The symbol `𝒫(X)` means the opposite variance in both cited sources

Day–Lack write `PK` and Di Liberti `P(X)` for small presheaves; Di Liberti writes `¶(X)` for small copresheaves. The Conventions fix the covariant reading, so nothing is wrong; one clause there saying that `𝒫(X)` here is Day–Lack's `P(Xᵒᵖ)` would spare a reader the comparison (the folder name says presheaves as well).

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §1.1 small copresheaf | `J = ∅`; one-object `J`; constant singleton on a large discrete `X`; `X(x,−) ⊔ X(y,−)` | empty functor: small; `X(x,−)`: small; support of a small colimit ⊆ image of `J` (w-small) vs all of `X`: not small; coproduct small but not a filtered colimit of corepresentables | definition is the intended one; differs from ind-objects | none |
| §1.2 local smallness | `F = X(x,−)`; `F` = constant singleton on large discrete `X`, `G` = constant 2 | `Hom(F,G) = G(x)` = the one-factor product; `Hom = 2^X`, not w-small | true; hypothesis needed | C01 (locator) |
| §2.1 closure under small colimits | outer `J = ∅`; binary coproduct of corepresentables; lift over an outer arrow | total category empty, colimit initial; two objects, no cross arrows; lift exists by Yoneda and joint surjectivity at the representing object | true | R02 |
| §2.2 small base | `X` terminal; `X` large discrete | `𝒫(X) ≃ Set_w`, a set `S` is the `S`-fold coproduct of the corepresentable; constant singleton not small, so no equivalence | true; smallness needed | C02 |
| §3.1 corepresentable test | `f = id`; `f : X → 1`, `X` large discrete; `X` small | both sides true; `1(•, f−)` = constant singleton, not small, both sides false; both true | iff holds both ways | C01 (Prop. 3.3) |
| §3.2 restriction | `X = ∅` with any `Y`; composite with inclusion | `𝒫(∅)` is the terminal category, restriction constant, colimits preserved; `restriction ⋙ inclusion = inclusion ⋙ precomposition` holds by `rfl` | true | none |
| Worked example 2 | `X` discrete, not w-small | restriction of the terminal corepresentable = constant singleton; agrees with Day–Lack Example 2.2 (`A → X` small iff `A` small, here `A = X`) | true, consistent with §3.1 | C01 |
| `set_option` lines (R01) | file as is; copy with the five lines removed | 0 errors, 0 warnings; 0 errors, 0 warnings | overrides unneeded | R01 |
| Total category (R02) | Mathlib `ColimitPresentation.Total.Hom` vs `Total.Hom` here | fields `base`, `hom`, `w` vs `base`, `repr`, `comm`; Mathlib `bind` assumes `IsFiltered` and `IsFinitelyPresentable`, here neither | same object, new hypothesis | R02 |

- Downstream use: admissibility test `PAdmissible f ↔ ∀ y, IsSmallCopresheaf (f ⋙ coyoneda.obj (op y))`, 3 clauses: admissible → §3.1 `PAdmissible`; small copresheaf → §1.1 `IsSmallCopresheaf`; corepresentable → Mathlib `coyoneda`.
- Downstream use: restriction `𝒫(Y) ⥤ 𝒫(X)` preserving small colimits, 3 clauses: `𝒫` → §1.1 `SmallCopresheaves`; functor → §3.2 `smallCopresheafRestriction`; preservation → Mathlib `PreservesColimitsOfSize`, §2.1 for the colimits.
- Downstream use (SmallCopresheafKanExtensions): every copresheaf on a base in `Type w` is small, 2 clauses: base → `SmallCategory`; small → §2.2 `isSmallCopresheaf_of_smallBase`; the sibling calls it at that generality.
- Source locators: the 3 of the reference list read at the text, and the 6 sampled sections located (DayLack2007 lines 26–33, 121–143, 144–145, 176, 195–204; DiLiberti2020 lines 309–312, 359, 367–370).
- Library declarations opened at the pin: 7 (`ColimitPresentation`, `ColimitPresentation.Total`, `Total.Hom`, `ColimitPresentation.bind`, `ObjectProperty.ColimitOfShape`, `ObjectProperty.colimitsClosure`, `Limits.IndObjectPresentation`); the 9 Mathlib names of the supplier table resolve, since the file that uses them elaborates.
- Cross-roadmap citations resolved: 2 (the two sibling folders of this pull request, both present at the head). No change outside the three folders.
- Dependency check output: `depcheck: 34 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: no error, no warning, no `sorry`. Elaborated signatures compared with the README for all 45 declarations: the category instance on `X` is present in each; none lost a hypothesis.
- Headline theorems (local smallness; closure under small colimits and preservation by the inclusion; equivalence on a small base; the corepresentable test; restriction preserves small colimits): all five are in `Suggested.lean`, proved.

Overlap check: read EllAdicRealization, CohomologicalPointCounting, EtaleBaseChange, FrobeniusGeometry, ConstructibleEtale (the only list with entries); nothing shared. A search by object (small presheaves or copresheaves, small functors, colimits of corepresentables) over main and the open heads found only this pull request's three folders and ∞-categorical or prestack texts on other carriers.

Source independence: 9 passages compared with 2 sources, none shared; largest share DiLiberti2020, 2 of 3 locators; contents compared with DiLiberti2020 (and DayLack2007): independent, the three layers map onto no run of sections of either.

Research link: The category of small presheaves as free cocompletion and its limits (Day and Lack, 2006 preprint), and small copresheaves with admissible morphisms in generalized ionads (Di Liberti, 2020 preprint, Definitions 2.2.4 and 2.2.13); rests on the two sources as read.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- **Scope.** `Suggested.lean` proves every target of the README (456 lines, no `sorry`); what the roadmap leaves for a contributor is the port into Tau Ceti. The description says it was drafted with OpenAI Codex.
- **Licence.** Both references are cited as arXiv preprints (math/0610439v1, 2009.14145v3); the published versions and their numbering were not compared.
- **Not tested.** The sibling folders' `Suggested.lean` files import this roadmap's module `TauCetiRoadmap.SmallPresheaves.Suggested`; whether a roadmap may import another roadmap's module is for their reviews and for you.
