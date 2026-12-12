# Review of EnrichedHomotopyTheory (pull request #5440 at 928ca29)
Folder: `TauCetiRoadmap/ModelCategoryTheory/EnrichedHomotopyTheory/`
**Verdict:** accepted

**Summary.** Accepted. The two small corrections and the import note of the previous review are repaired: the README and the module docstring now list the four Tau Ceti declarations at the pinned revision, and `Suggested.lean` states essential surjectivity and isomorphism lifting through Tau Ceti's homotopy category, in forms equivalent to the earlier vertex forms, so the headline is unchanged. The pull request's title and description agree with this head for this folder. There are no findings and no small corrections; two format notes are carried over. Two ownership questions remain for the human reviewers.

## N01 — The README names none of the eight declarations of `Suggested.lean`

A reader of §4.4.3 cannot find its formal statement. One closing sentence there, "In `Suggested.lean`, `exists_modelCategory_simplicialCategories`", with the predicates it uses, would do.

## N02 — §5.3.1 has a locator only for excellent `V`; Guillou–May, Prop. 2.4 would cover the general base

§5.3.1 is stated for every base but cites only HTT, Prop. A.3.3.8, "for excellent `V`". Guillou–May, Def. 2.3 and Prop. 2.4, prove the Quillen equivalence for any `V`-model category under a hypothesis that cofibrant hom objects and a local weak equivalence give. Adding that locator would be an option.

## Previous findings

The previous review (of `73d024a`, accepted) had no findings, two small corrections and three format notes.

- C01 — repaired: the supplier contracts list `EnrichedCat.lean`, `SimplicialCategory/HomotopyCategory.lean` and `SimplicialSet/WeakHomotopyEquivalence.lean` under "At the pinned revision"; the scope section and the docstring no longer say "not yet at the pinned revision".
- C02 — repaired: `essSurj : F.mapHomotopyCategory.EssSurj`, and `HasIsoLifting` quantifies over isomorphisms of `TauCeti.SimplicialHomotopyCategory`; the two vertex predicates are gone.
- N01 — repaired: the file imports Mathlib and three `TauCeti.*` modules, no roadmap module.
- N02 — not repaired: the README still names no declaration of `Suggested.lean`. Written again as N01.
- N03 — not repaired: §5.3.1 keeps the single locator. Written again as N02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| `IsDwyerKanEquivalence.essSurj`, new form against the old | objects `of X`; morphisms of the homotopy category through `homEquiv`, `homMk` | `EssSurj`: every `Y` has `X` with `F X ≅ Y`; an isomorphism there = classes of inverse vertices `f`, `g` (every morphism is a `homMk`) | equivalent to the vertex form | none |
| `HasIsoLifting`, new form against the old and §4.1.1 | identity functor; `C` empty; point ↪ two objects with all homs `Δ[0]` | identity: `X′ = Y`, `e′ = e`, `h = rfl`; empty: vacuous; inclusion: `F X ≅ Y` for the second object, no `X′` with `F X′ = Y`, fails | isofibration of `π₀ F`, as §4.1.1 | none |
| Headline clause 4 against clause 2 | same inclusion, target locally Kan | Dwyer–Kan equivalence and local Kan fibration; not surjective on objects, so not a trivial fibration; `HasIsoLifting` fails, so not a fibration | consistent | none |
| §2.2.2 against the Lean class | Tau Ceti `SimplicialHomotopyCategory`: hom `≃ SSet.π₀ (X.as ⟶[SSet] Y.as)` | README: weak homotopy equivalences on mapping spaces and `F.mapHomotopyCategory` essentially surjective; Lean: the same two fields | agrees | none |
| Scope sentence on Tau Ceti's own class | `DwyerKan.lean` at the pin | field `weakEquivalence_map : WeakEquivalence (F.map X Y)`, not `SSet.IsWeakHomotopyEquivalence`; file exists at the pin | sentence true | none |
| "At the pinned revision" list | Tau Ceti at `f98bd9c` | `EnrichedCat.category` and `bicategory.strict`, `SimplicialHomotopyCategory`, `mapHomotopyCategory`, `SSet.IsWeakHomotopyEquivalence`, `DGHomotopyCategory`, `IsQuasiEquivalence`: all in the files named | list true | none |

The rows for untouched statements stand as in the previous review, of `73d024a`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| "From Tau Ceti" contract, scope section | KanQuillen §1.2.1 and Conventions | this head | yes | weak equivalences of the Kan–Quillen structure are `SSet.IsWeakHomotopyEquivalence` |
| `Suggested.lean` docstrings | this roadmap §2.2.2, §4.1.1 | this head | yes | essential surjectivity of `F.mapHomotopyCategory`; isofibration of `π₀ f` |

- Source locators: none in the changed passages; the seeded sample falls in untouched sections and stands as checked at `73d024a`.
- Library declarations opened at the pin: seven (listed in the table), plus `CategoryTheory.EnrichedFunctor.IsDwyerKanEquivalence` in `SimplicialCategory/DwyerKan.lean`.
- Cross-roadmap citations resolved in the changed passages: one (KanQuillen); the tool lists no citation or Lean name found nowhere.
- Elaboration of `Suggested.lean` at the pins: one warning, the `sorry` of the headline. The elaborated types of the eight declarations show no lost binder. Padding: the single theorem is unchanged in shape and asserts the existence of a model structure; decided by reading, no one-tactic closure.
- Dependency check: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; the note on `import Mathlib` takes no remark. Outside the folder: only the six other folders the pull request adds and the family index, whose entry 8 is this roadmap.
- Pull request text, for this folder: adds a new roadmap (not on the base, 695 lines, eight declarations); the three Tau Ceti imports, the two predicates dropped, the homotopy-category forms and the README citations are each as the description says. No summary block.
- Changes against the approved folder (`491388a`): the README's two passages and the Lean changes above, all named in the description.

Overlap check: read InfinityCategoryFoundations, DerivedInfinityCategories, Straightening, AdjunctionsAndLocalizations (open), ModelCategories, the ModelCategoryTheory index, AccessibleLimits (main); shared objects and owners unchanged from the previous review: simplicial-category model structure — GeneralizedCohomology §G2.11 for its fixed base, this roadmap for a general base (scope section); model-category foundations — ModelCategories, AccessibleLimits, cited. No change bears on them.

Source independence: changed passages only; 3 passages (the scope bullet, the contract list, the docstrings of `IsDwyerKanEquivalence` and `HasIsoLifting`) compared with 2 sources (HTT Def. A.3.2.7, Muro §1), none shared; largest share HTT and Muro, 27 each of 71 locators; no layer added, removed or reordered, contents comparison stands: independent.

Research link: The headline is Muro's Dwyer–Kan model structure (2015), with Berger–Moerdijk (2013) and Lurie (HTT, 2009) for fibrant objects and Bergner (2007) for simplicial categories; these are HTT §A.3 inputs of ∞-category theory, and BousfieldLocalization consumes §5.1.1. Rests on the README's references and the texts read.

## Not verifiable

- Dwyer–Kan, *Simplicial localizations of categories* (1980), §§4–7 (behind §1.1.2, §4.4.1, §4.4.2): no legal copy in the cache; cited by locator only. Untouched by this change.
- Schwede–Shipley, Thm 4.1 (§1.1.2, one object): not in the cache; cited by locator only. Untouched by this change.

## Source issues

- **Gap** in HTT at the construction before Lemma A.3.2.26, printed page 865: the source treats `C^K`, with hom objects `Map_C(X,Y)^K`, as an `S`-enriched category for every excellent `S`; it should require a diagonal `K → K ⊗ K` for the composition, which a Cartesian structure supplies; affects the proof.

## For the human reviewers

- **Scope (ownership).** GeneralizedCohomology §G2.11 on main plans, for its own fixed Kan–Quillen base, the Bergner structure, invertibility, local fibrations and simplicial diagram structures. §4.4.1–§4.4.3, the Lean headline and Layer 5 at simplicial sets state the same structures (README scope section).
- **Scope (citations elsewhere).** The open ∞-category roadmaps (InfinityCategoryFoundations, CartesianFibrations, Straightening and others) cite "ModelCategoryTheory, Part SimplicialCategories" and "Part EnrichedLocalization" for results stated here (§4.3.2, §4.4.3, §4.5, Layer 5). Neither Part exists on main or in an open pull request.
- **Licence.** HTT was read from its author's own page, the URL the README gives.
