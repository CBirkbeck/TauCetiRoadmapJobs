# Review of AccessibleCopresheaves (pull request #4989 at 15aa773)

**Verdict:** needs changes

**Summary.** Changes are needed for one reason only: `Suggested.lean` carries four `set_option … in` lines, which the acceptance file may not contain; the file elaborates unchanged without them, so the repair is to delete four lines. The mathematics is sound: every statement of the README is proved in the Lean file with no `sorry` and only the standard axioms, and the Lean signatures agree with the README. There are three small corrections (the import of another roadmap's module, proof-step declarations in the acceptance file, layer statements without locators) and four format notes, none blocking. One question is left to the human reviewers: whether a fully proved prototype is what the roadmap's Lean file should be.

## R01 (P2) — `Suggested.lean` contains four `set_option` lines, and none of them is needed

The acceptance file must elaborate under the default options, since a statement that is accepted only under an override is not known to hold as the library will read it. The four lines `set_option backward.isDefEq.respectTransparency false in` stand before the relation cocone (line 93), the well-definedness of the descent on images (line 116), the descent transformation (line 137) and the colimit property (line 157) of `TauCetiRoadmap/AccessibleCopresheaves/Suggested.lean`.

I elaborated a copy of the file with exactly these four lines removed, against the pinned Mathlib and the built module of SmallPresheaves: it elaborates with no error and no warning. Delete the four lines; nothing else changes.

## C01 — The Lean file imports another roadmap's module and declares everything in that roadmap's namespace

`Suggested.lean` opens with `public import TauCetiRoadmap.SmallPresheaves.Suggested` (line 3) and puts all 34 declarations in `TauCetiRoadmap.SmallPresheaves` (lines 24, 202, 329, 351, 382, 477). A roadmap's Lean file is meant to be stated against the pinned Mathlib and Tau Ceti alone, so that it can be checked on its own and its names cannot collide with its supplier's; as written, a later declaration in SmallPresheaves named, say, `smallCorepresentable` or `colimit_isAccessible` breaks this file, and a reader searching the namespace `TauCetiRoadmap.AccessibleCopresheaves` finds nothing.

The headlines need only four carriers of the supplier: the presentation structure, the predicate "small copresheaf", the full subcategory with its inclusion, and admissibility (SmallPresheaves §1.1, §3.1). Two repairs would do: move the declarations into `namespace TauCetiRoadmap.AccessibleCopresheaves` and keep the import while the two roadmaps travel in one pull request, saying so in the module docstring; or restate those four short definitions here, in this roadmap's namespace, with a docstring citing SmallPresheaves §1.1 and §3.1, and drop the import.

## C02 — Most of the 34 declarations are steps of a proof, not targets

The file is a complete proof development, so it reads as an API catalogue: an implementer cannot tell the five results the roadmap is for from the plumbing. Declarations that ask for nothing as targets: the chosen representation and its specification (lines 56–62, a `Classical.choose` and its `choose_spec`), the descent value, its image formula, the descent and the cocone (lines 95–183), the decoding maps `element` and `relation` and the Yoneda formula for a covering leg (lines 215, 246, 258, closed by one library lemma), the theorem at line 193 (the anonymous constructor applied to `presentation`), and the instance at line 469 (`inferInstance`).

The statements that carry the roadmap are: the two structures of §1.1 with `CopresheafRelationFamily.isSmallCopresheaf`; `isSmallCopresheaf_of_isAccessible` (§1.2); `isSmallCopresheaf_iff_isAccessible` (§2.1); `isSmallCopresheaf_smallLimit_of_accessible`, `smallCopresheaves_hasSmallLimits_of_accessible` and `smallCopresheavesInclusion_preservesLimits` (§2.2); `pAdmissible_of_isAccessible` (§2.3). It would help to mark the rest as private proof steps, or to move the proofs out and leave the file with these statements; the module docstring would then list them as the headline theorems.

## C03 — No layer statement carries a locator, and the cited section of Day–Lack does not state §2.1 for accessible bases

The five subsections give no source at the claim; the only locators are in the reference list. A reader cannot tell which reference supports which statement, and for §2.1 would look in the wrong place: Day and Lack, §2, prove "small if and only if accessible" for a locally presentable base only, and their Remark 2.1 says that the accessible case is not formulated there. Di Liberti uses the accessible case inside the proof of Proposition 2.2.14, with that same section as its source.

What I found at the locators: §2.2 is Di Liberti, Corollary 2.2.7 (also Day–Lack, Proposition 3.4 with Remark 3.5, for the opposite variance); §2.3 is Di Liberti, Proposition 2.2.14; the test by corepresentables behind it is Day–Lack, Proposition 3.3; the definition of a small functor is Day–Lack, §2, first paragraph. Put each of these at its claim, and say in §2.1 that the accessible case is proved here (the route of §1.2 is complete in the Lean file), with Day–Lack §2 cited for the locally presentable case only. If Adámek–Rosický, Chapter 2, is meant to support §1.2 or §2.1, give the theorem number.

## N01 — TeX delimiters in the README

Lines 9, 15, 35 and 41 use `$…$` (and `\kappa`, `\colon`, `\mathcal P`); the house style is Unicode, with code spans for formulas (`f : X → Y`, `Y(y, −)`, `κ`, `P(Y) → P(X)`).

## N02 — Names

The README names none of this file's declarations, so a prose statement cannot be matched to its formal one; the seven names of C02 would do. The Mathlib names in the supplier contracts lack their namespace (`CategoryTheory.Limits.MultispanShape`, `CategoryTheory.IsAccessibleCategory`, `CategoryTheory.Functor.IsAccessible`, `CategoryTheory.IsCardinalAccessibleCategory.uniformization_of_small`, `CategoryTheory.Functor.isCardinalAccessible_of_isLimit`). The instance at line 459 has no docstring, and the module docstring does not list the headline theorems.

## N03 — A Check that would pin the hypothesis on the base

The README has no Checks. One that separates the statement from a plausible wrong one: on a discrete category whose set of objects is large, the constant functor at a one-point set preserves every filtered colimit (a filtered diagram in a discrete category is constant), yet it is not a small copresheaf (SmallPresheaves, worked examples). So "accessible implies small" fails without accessibility of the base, although §1.1 and the limit-preservation statement of §2.2 need no such hypothesis. A second, degenerate one: on the empty category the unique functor is both small (empty presentation) and accessible.

## N04 — The README names no consumer

Nothing says what the three results are for. One sentence would place the roadmap: Di Liberti uses §2.2 and §2.3 for generalized ionads and their morphisms (Corollary 2.2.7, Definition 2.2.13 and Proposition 2.2.14 of the cited paper).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 presentation from cover and relations | empty cover; one generator, no relations needed; F = corepresentable | empty cover forces F empty = colimit of empty diagram; coequaliser map onto F surjective by `covers`, injective by `factors` | true; proved, `CopresheafRelationFamily.isSmallCopresheaf` | none |
| 1.2 accessible ⇒ small | X empty; X small; X large discrete (not accessible) | empty: both hold; large discrete: constant point functor accessible, not small, base has no small generator | true with accessible base; proved, axioms propext, choice, Quot.sound | Check suggested (N03) |
| 2.1 small ⇔ accessible | both directions; X = one point; corepresentable at non-presentable object | point: every F small and accessible; corepresentable accessible iff object presentable, automatic on accessible base | true; elaborated type has `[IsAccessibleCategory X]`, F : X ⥤ Type w | locator (C03) |
| 2.2 pointwise small limits | J empty; J discrete two points; J with large arrow set excluded | empty limit = terminal functor, accessible (constant); product: κ above both ranks and above 2; `HasCardinalLT (Arrow J) κ` used | true; `HasLimitsOfSize.{w,w}`; inclusion preserves all existing limits, no base hypothesis | none |
| 2.3 accessible precomposition | f = identity; X small; Y not accessible | identity: Y(y,−) accessible; needs Y accessible for corepresentables, in signature; composite instance from Mathlib | true; `PAdmissible f`, restriction functor from SmallPresheaves §3.2 | none |
| R01 options | file without the four option lines | elaborates, exit 0, no message | options unnecessary | delete (R01) |
| Day–Lack §2 against 2.1 | locally presentable vs accessible | source proves locally presentable case; Remark 2.1 leaves accessible case unformulated | source narrower than README | C03 |

- Source locators checked against the text: 6 (Day–Lack §2 first paragraph, the locally presentable equivalence in §2, Remark 2.1, Proposition 3.3, Proposition 3.4 with Remark 3.5; Di Liberti Definition 2.2.4, Corollary 2.2.7, Proposition 2.2.14), in DayLack2007 lines 121–139, 195–215 and DiLiberti2020 lines 309–336, 367–387.
- Library declarations opened at the pin: `Functor.isCardinalAccessible_of_isLimit` (Mathlib/CategoryTheory/Presentable/Limits.lean), `IsCardinalAccessibleCategory.uniformization_of_small` (Presentable/Uniformization.lean), `IsAccessibleCategory` (Presentable/LocallyPresentable.lean), `Functor.IsAccessible` (Presentable/Basic.lean), `MultispanShape`, `MultispanIndex` (Limits/Shapes/Multiequalizer.lean). No statement of small copresheaves in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: SmallPresheaves §1.1, §§3.1–3.2 and the names `SmallCopresheafPresentation`, `IsSmallCopresheaf`, `pAdmissible_iff_corepresentables`, at this pull request's head: all present.
- Elaboration: the file elaborates with no error, no warning and no `sorry`; elaborated types of eight declarations compared with the README (no binder lost; the `include` line carries the generator and the accessibility hypothesis in §1.2).
- Dependency check: `depcheck: 34 roadmaps, 155 edges, 0 problem(s)`; no change outside the pull request's three folders.
- Automatic checks: the option lines (R01), the roadmap import (C01), the choice in a definition (C02) and the TeX delimiters (N01) are all real.
- Downstream use: small ⇔ accessible, 5 clauses: base category → Mathlib `Category`; accessible base → Mathlib `IsAccessibleCategory`; F : X ⥤ Type w → Mathlib; small copresheaf → SmallPresheaves §1.1; accessible functor → Mathlib `Functor.IsAccessible`.
- Downstream use: restriction along an accessible functor, 4 clauses: accessible X, Y → Mathlib; accessible f → Mathlib; admissibility → SmallPresheaves §3.1 with §2.3 here; the functor P(Y) → P(X) → SmallPresheaves §3.2. Statements taken from the README summary; the README names no consumer (N04).

Overlap check: read AccessibleInfinityCategories (scope and ownership) and AccessibleLimits under ModelCategoryTheory (summary and layers); PresentableInfinityCategories and WeakFactorizationSystems searched for small presheaves only; nothing shared (those read own accessible ∞-categories and limits of accessible categories; none states small copresheaves or accessibility of set-valued functors as a characterisation).

Source independence: 7 passages compared with 2 sources, none shared; largest share DiLiberti2020, 2 of 4 locators; contents compared with DiLiberti2020 §2.2: independent (the source has no counterpart of Layer 1; §2.2 and §2.3 here both rest on §2.1 only). Adámek–Rosický, Chapter 2, was not read.

Research link: Di Liberti (2020) uses completeness of small copresheaves on accessible categories and stability under accessible restriction (Corollary 2.2.7, Proposition 2.2.14) to define generalized ionads and their morphisms; Day and Lack (2007) study limits of small functors. Rests on the two sources read.

## Not verifiable

- Adámek and Rosický, *Locally Presentable and Accessible Categories*, Chapter 2: no legal copy read; the README gives only the chapter, and no statement depends on it alone.
- Agreement of the arXiv numbering of Day–Lack with the published version: only the arXiv text (v1) was read.

## Source issues

- **Gap** in DiLiberti2020 at the proof of Proposition 2.2.14, printed page 8: the source says small copresheaves on any accessible category are the accessible set-valued functors, citing Day–Lack §2; it should cite or give a proof for accessible bases, since Day–Lack §2 treats locally presentable ones and Remark 2.1 leaves the rest unformulated; affects the proof.

## For the human reviewers

- `TauCetiRoadmap/AccessibleCopresheaves/Suggested.lean` is a complete proof development (490 lines, no `sorry`), which the description says was drafted with an AI assistant; whether such a prototype stays in a roadmap or goes to the library is yours to decide.
- The reference to Adámek–Rosický, Chapter 2, was not read; wording and arrangement were not compared with it.
