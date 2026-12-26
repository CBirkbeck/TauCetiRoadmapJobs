# Review of SmallPresheaves (pull request #4989 at 15aa773)

**Verdict:** needs changes

**Summary.** Changes are needed on two points of library discipline; the mathematics is sound: every statement of the three layers was recomputed on degenerate instances and holds, and both cited sources support them. `Suggested.lean` carries five `set_option` overrides, none of which it needs (it elaborates without them), and §2.1 with its Lean rebuilds the total category of a family of colimit presentations that the pinned Mathlib already has, without citing it. There are six small corrections and three format notes, none blocking, and three facts for the human reviewers.

## R01 (P2) — `Suggested.lean` carries five `set_option` overrides, and none of them is needed

A roadmap's Lean file has to elaborate under the default options: a definition shown to elaborate only under a `backward.*` compatibility override is not known to be writable in the library, and whoever ports the definitions inherits the overrides.

The overrides stand before `SmallCopresheafPresentation.corepresentable` (line 56, `backward.defeqAttrib.useBackward true`) and before `innerCocone`, `outerCocone`, `compositeLegs` and `bind` (lines 260, 270, 288 and 299, `backward.isDefEq.respectTransparency false`). I removed the five lines from a copy of the file and elaborated the copy against the pinned Mathlib and Tau Ceti: no error and no warning. The repair is to delete the five lines; nothing else changes.

## R02 (P2) — §2.1 builds again Mathlib's total category of a family of colimit presentations and does not cite it

An implementer who follows §2.1 and the Lean file adds to Tau Ceti a second copy of a construction Mathlib owns, and a reader cannot tell which part of §2.1 is new.

At the pin, `Mathlib/CategoryTheory/Limits/Presentation.lean` has `CategoryTheory.Limits.ColimitPresentation` (fields `diag`, `ι`, `isColimit`; with `cocone`, `self`, `ofIso`), and `Mathlib/CategoryTheory/Presentable/ColimitPresentation.lean` has `ColimitPresentation.Total` (the type `Σ j, I j`), `Total.mk`, `Total.Hom` (fields `base`, `hom`, `w`), `Total.Hom.comp`, the category instance on `Total P`, `Total.exists_hom_of_hom` and `ColimitPresentation.bind`. The Lean file here declares `Total`, `Total.mk`, `Total.Hom` (fields `base`, `repr`, `comm`, the same square), `Total.Hom.comp`, `totalCategory`, `total_exists_lift` and `bind` in the same shapes, and `SmallCopresheafPresentation.cocone`, `ofIso`, `corepresentable` repeat `ColimitPresentation.cocone`, `ofIso`, `self`. Neither §2.1 nor the Mathlib table of the supplier contracts names any of them. What §2.1 adds is real: Mathlib's `Total.exists_hom_of_hom` and `bind` assume filtered inner diagrams of finitely presentable objects, whereas here the inner diagrams are arbitrary small ones and the lift over an outer arrow comes from the Yoneda lemma and joint surjectivity of the colimit legs at the representing object.

The smallest repair: cite `ColimitPresentation` and `ColimitPresentation.Total` in §2.1 and in the supplier table; say in one clause how a presentation of §1.1 differs from a `ColimitPresentation J F` (its diagram is given in `Xᵒᵖ` before the functor of corepresentables is applied, which §1.2 uses); and state as the target of §2.1 the one thing Mathlib lacks, the composite presentation under the hypothesis that every map from an inner generator into a presented object factors through a leg. The Lean then uses Mathlib's `Total` and its category structure and no longer declares its own.

## C01 — No statement carries a locator, and "§§1–2" of Day–Lack does not contain the corepresentable test

The layers cite nothing at the claims; the only locators are the two lines of the reference list, so a reader cannot check a statement against its source. Read at the texts (arXiv versions): the definition of §1.1 is Day–Lack §2, first paragraph, and Di Liberti Definition 2.2.4; local smallness (§1.2) is asserted in Day–Lack's introduction (p. 1) and in the sentence after Di Liberti's Definition 2.2.4; cocompleteness (§2.1) and the small-base case (§2.2) are the paragraph after Day–Lack Remark 2.1; the corepresentable test of §3.1 and the restriction of §3.2 are Day–Lack Proposition 3.3, which is in §3, not in §§1–2; the second worked example is Day–Lack Examples 2.2 and 3.1; admissibility as a condition is Di Liberti Definition 2.2.13 (2). Would you put these at the claims and widen "§§1–2" to include Proposition 3.3? Both papers appeared in the Journal of Pure and Applied Algebra (210 (2007) and 226 (2022)); the reference list could say so and say which version's numbering it uses.

## C02 — The small-base statements cover only a base whose object type lies in the universe `w`

§2.2 and the last sentence of §3.1 say "small at `w`", and the Lean (`isSmallCopresheaf_of_smallBase`, `pAdmissible_of_smallBase`, `smallBaseCompletionEquivalence`) takes `C : Type w`. A base that is only essentially `w`-small, such as a full subcategory of presentable objects of a large category, whose objects live in the large universe, is not covered, and the roadmap has no statement that smallness of a copresheaf is invariant under an equivalence of bases to bridge the two. Would you either state §2.2 for an essentially small base, or add the invariance under equivalence to Layer 1 and say that §2.2 is the strict case?

## C03 — The scope paragraph does not say who owns the universal property of `𝒫(X)`

Both sources introduce the category as a free completion under small colimits (Day–Lack §2, after Remark 2.1; Di Liberti, after Definition 2.2.4), and a later user of `𝒫(X)` will look for it: a functor from `Xᵒᵖ` to a cocomplete category extends, uniquely up to isomorphism, to a colimit-preserving functor on `𝒫(X)`. The README proves the closure under colimits this rests on but neither states the property nor says where it is planned. One sentence in the scope section would settle it: a section of this roadmap, or that it is outside this roadmap and owned by nobody yet.

## C04 — Two declarations hold by `rfl`, two restate structure fields, and most of the file is proof scaffolding

`smallBaseCompletionEquivalence_functor` and `rawFunctorToSmallCopresheaf_inclusion` are proved by `rfl` (lines 412–417), and `SmallCopresheafPresentation.cocone` and `coconeIsColimit` (lines 49–54) repackage the fields `legs` and `isColimit`; as targets they ask an implementer for nothing. If the two `rfl` statements are kept as sanity checks that the equivalence is the inclusion on the nose, would you mark them so in their docstrings? More generally the file is a full proof rather than the statements the roadmap is tested against: of its 45 declarations, about eight are the headline statements (local smallness, closure under small colimits and its two instances, the small-base equivalence, the corepresentable test, the restriction functor and its preservation of colimits), and the rest are steps of the proofs.

## C05 — `metadata.toml` does not say that the roadmap is core

The file has only `topic = "math.CT"`. Category-theory roadmaps on main in the core areas carry `core = true` on the next line (for instance AlgebraicWeakFactorizationSystems, ModelCategoryTheory); without it, workers that choose a roadmap for themselves pass this one over. Add `core = true`.

## C06 — The Summary does not say what the roadmap is for

The scope section says the presentation data and the full subcategory are the common interface of SmallCopresheafKanExtensions and AccessibleCopresheaves, but the Summary opens with the construction and never names them. Would you open it with the results it serves, as those two READMEs state them: that on an accessible base the small copresheaves are exactly the accessible functors (AccessibleCopresheaves), and the adjunction between left Kan extension and restriction on small copresheaves (SmallCopresheafKanExtensions)?

## N01 — The README's mathematics is in TeX delimiters

Every formula is written `$…$` with `\mathcal`, `\colon`, `\mathbf`, `^{\mathrm{op}}`; the house style is Unicode with code spans (`𝒫(X)`, `Y(y, f(−))`, `Xᵒᵖ`).

## N02 — Three instances have no docstring, and the module docstring does not have the usual form

`totalCategory` (line 206), `smallCopresheaf_colimitsClosed` (line 340) and `rawFunctorToSmallCopresheaf_isEquivalence` (line 407) have none. The module docstring would usually be titled "…: target signatures" and say which headline theorems it states.

## N03 — `𝒫(X)` has the opposite variance in both sources, and the folder is named for presheaves

Day–Lack write `PK` and Di Liberti `P(X)` for small presheaves; Di Liberti writes `¶(X)` for small copresheaves. The Conventions fix the covariant reading, so nothing is wrong; one clause there saying that `𝒫(X)` here is Day–Lack's `P(Xᵒᵖ)` would spare a reader the comparison.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §1.1 small copresheaf | `J = ∅`; one-object `J`; constant singleton on a large discrete `X`; `X(x,−) ⊔ X(y,−)` | empty functor small; `X(x,−)` small; support of a small colimit lies in a `w`-small set of objects vs all of `X`: not small; coproduct small, not an ind-object | intended object; differs from ind-objects | none |
| §1.2 local smallness | `F = X(x,−)`; `F` constant singleton on large discrete `X`, `G` constant 2 | `Hom(F,G) = G(x)`, the one-factor product; `Hom = 2^X`, not `w`-small | true; hypothesis needed | C01 |
| §2.1 closure under small colimits | outer `J = ∅`; binary coproduct of corepresentables; lift over an outer arrow | total category empty, colimit initial; two objects, no cross arrows; lift exists by Yoneda plus joint surjectivity at the representing object | true | R02 |
| §2.2 small base | `X` terminal; `X` large discrete | `𝒫(X) ≃ Set_w` (a set `S` is the `S`-fold coproduct of the corepresentable); constant singleton not small, inclusion not essentially surjective | true; smallness needed | C02 |
| §3.1 corepresentable test | `f = id`; `f : X → 1` with `X` large discrete; `X` small | both sides true; `1(•, f−)` is the constant singleton, not small: both sides false; both true | iff holds both ways; agrees with Day–Lack Prop. 3.3 | C01 |
| §3.2 restriction | `X = ∅`, any `Y`; composite with the inclusion | `𝒫(∅)` terminal, restriction constant, colimits preserved; `restriction ⋙ inclusion = inclusion ⋙ precomposition` by `rfl` in the file | true | none |
| Worked example 2 | `X` discrete, not `w`-small | restriction of the terminal corepresentable is the constant singleton; Day–Lack Example 2.2: an `X`-indexed set `A → X` is small iff `A` is, here `A = X` | true, consistent with §3.1 | C01 |
| The five overrides (R01) | file as is; copy without the five lines | 0 errors, 0 warnings; 0 errors, 0 warnings | overrides unneeded | R01 |
| Total category (R02) | Mathlib `ColimitPresentation.Total.Hom` vs `Total.Hom` here | fields `base`, `hom`, `w` vs `base`, `repr`, `comm`, same square; Mathlib `bind` assumes `IsFiltered` and `IsFinitelyPresentable`, here neither | same object, new hypothesis | R02 |

- Downstream use: `PAdmissible f ↔ ∀ y, IsSmallCopresheaf (f ⋙ coyoneda.obj (op y))`, 3 clauses: admissible → §3.1 `PAdmissible`; small copresheaf → §1.1 `IsSmallCopresheaf`; corepresentable → Mathlib `coyoneda`.
- Downstream use: restriction `𝒫(Y) ⥤ 𝒫(X)` preserving small colimits, 3 clauses: `𝒫` → §1.1 `SmallCopresheaves`; functor → §3.2 `smallCopresheafRestriction`; preservation → Mathlib `PreservesColimitsOfSize`, §2.1 for the colimits.
- Downstream use (SmallCopresheafKanExtensions §§1.1–1.2, AccessibleCopresheaves §§1.1–2.2 cite §§1.1, 2.1, 2.2, 3.1–3.2 here): every cited section exists and states what is used; the small-source clause is `isSmallCopresheaf_of_smallBase` at `C : Type w` (C02).
- Source locators: the 3 of the reference list read at the text, and the 6 sampled sections located (DayLack2007 lines 26–33, 121–126, 140–145, 176, 195–204; DiLiberti2020 lines 309–312, 359, 367–370).
- Library declarations opened at the pin: `ColimitPresentation`, `ColimitPresentation.cocone`, `self` (Limits/Presentation.lean); `Total`, `Total.mk`, `Total.Hom`, `Total.Hom.comp`, `Total.exists_hom_of_hom`, `bind` (Presentable/ColimitPresentation.lean); the two Tau Ceti files the Summary links exist at the pin; the Mathlib names of the supplier table resolve, since the file using them elaborates.
- Cross-roadmap citations: no `*Needs:*` line cites another roadmap (so no table of supplier citations is owed); the two links of the scope section resolve to the sibling folders at this head. No change outside the three folders.
- Dependency check output: `depcheck: 153 roadmaps, 791 edges, 0 problem(s)`; no UPWARD or CYCLE line. Elaboration of `Suggested.lean`: no error, no warning, no `sorry`; elaborated signatures read for all 45 declarations, the category instance on the base is present in each and none lost a hypothesis.
- Filed text: none found. Headline theorems (local smallness; closure under small colimits and preservation by the inclusion; equivalence on a small base; the corepresentable test; restriction preserves small colimits): all in `Suggested.lean`, proved. One-tactic probe: two statements close by `rfl` (C04).

Overlap check: the three closest-roadmap lists are empty; nothing shared. A search by object (small presheaves or copresheaves, small functors, small colimits of (co)representables, Day–Lack) over main and the open heads found only this pull request's three folders and ∞-categorical texts on other carriers.

Source independence: 9 passages compared with 2 sources, none shared; largest share DiLiberti2020, 2 of 3 locators; contents compared with DiLiberti2020 and DayLack2007: independent, the three layers map onto no run of sections of either.

Research link: small presheaves as the free cocompletion and their limits (Day and Lack, J. Pure Appl. Algebra 2007), and small copresheaves with admissible functors in generalized ionads (Di Liberti, J. Pure Appl. Algebra 2022, Definitions 2.2.4 and 2.2.13); rests on the two sources as read.

Scope: mainstream mathematics — category theory; Day and Lack, Limits of small functors, J. Pure Appl. Algebra 210 (2007) 651–683, and Di Liberti, Towards higher topology, J. Pure Appl. Algebra 226 (2022) 106838, both venues read from the arXiv records' journal references; neither author is the pull request's author; rests directly on Mathlib's Yoneda and colimit API.

## Filed text

Filed text: none found.

## Not verifiable

- The check of the needs of the sections is unavailable in this checkout, so it was not run; the `*Needs:*` lines were read by hand (each section has one, own sections only, no cycle).
- The published versions' numbering was not compared with the arXiv versions read (math/0610439v1, 2009.14145v3).

## Source issues

- none

## For the human reviewers

- **Scope.** `Suggested.lean` proves every target of the README (456 lines, no `sorry`); what the roadmap leaves for a contributor is the port into Tau Ceti. The description says the roadmaps and proofs were drafted with OpenAI Codex.
- **Licence.** Both references are cited by their arXiv preprints; the journal versions (J. Pure Appl. Algebra 2007 and 2022) were not read.
- **Not tested.** The sibling folders' `Suggested.lean` files import this roadmap's module `TauCetiRoadmap.SmallPresheaves.Suggested` and declare into its namespace; whether a roadmap may import another roadmap's module is for their reviews and for you.
