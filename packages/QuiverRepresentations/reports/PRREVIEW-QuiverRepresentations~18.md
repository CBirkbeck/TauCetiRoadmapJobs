# Review of QuiverRepresentations (pull request #7141 at 5bcaac4)
Folder: `TauCetiRoadmap/RepresentationTheory/QuiverRepresentations/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 38 changed lines since `1268013`. Accepted: the two paragraphs, two Checks and the example sentence that the change adds to §1.1 (the pointwise symmetric monoidal category `Paths Q ⥤ FGModuleCat k`, its inclusion into `QuiverRep k Q`, and the A₂ unit `k → k` as an indecomposable, non-simple object) were computed and written against the pinned libraries, and the one new source locator was read at its place; no statement is false and nothing is unsupported. There are three small corrections (the new source is missing from the References; part of the new target is already a Mathlib instance; one on untouched text) and two format notes, none blocking. One licence question, about untouched text, stays with the human reviewers.

## C01 — §1.1 cites "EGNO, Example 4.3.12", and the References have no entry for EGNO

A reader who looks the key up in `## References` finds only "Etingof v5", which is a different work (the introductory lecture notes, with no Example 4.3.12), so the new locator in §1.1 (line 158) cannot be followed from the README. The locator itself is right: Example 4.3.12 on printed p. 70 of the book describes the finite-dimensional representations of the A₂ quiver as triples with the componentwise tensor product and unit `(k, k, id)`, as a ring category whose unit is not semisimple. Add the entry, for example: "**EGNO:** P. Etingof, S. Gelaki, D. Nikshych, V. Ostrik, *Tensor Categories*, Mathematical Surveys and Monographs 205, American Mathematical Society, 2015. Example 4.3.12, p. 70."

## C02 — The monoidal structure of the inclusion and its full faithfulness are already Mathlib instances; only the braiding and the essential image remain to be proved

The sentence "make that inclusion strong symmetric monoidal" (§1.1, lines 150–151) reads as if the whole structure were to be built, so an implementer cannot tell what is asked. At the pin, with `k` a field and `Q` a quiver in one universe, instance search finds `SymmetricCategory (Paths Q ⥤ FGModuleCat k)`, `SymmetricCategory (QuiverRep k Q)`, and for the whiskering `(Functor.whiskeringRight _ _ _).obj (ModuleCat.isFG k).ι` the instances `Functor.Monoidal`, `Functor.Full` and `Functor.Faithful` (the unnamed whiskering instance of `Mathlib/CategoryTheory/Monoidal/FunctorCategory.lean` together with `ObjectProperty.monoidalι` of `Mathlib/CategoryTheory/Monoidal/Subcategory.lean`); the same search fails for `Functor.Braided`. So what the paragraph leaves to do is the compatibility with the braiding, which is vertexwise, and the description of the essential image. Saying so would make the target exact, for example: "The inclusion is monoidal, full and faithful by Mathlib's instances for whiskering and for full monoidal subcategories; prove that it is braided, and that its essential image consists exactly of …".

## C03 — Untouched text: the supplier contract "From Tau Ceti" (README line 894) names a declaration the pinned library does not have

`TauCeti.isSemiperfectRing_of_finiteDimensional` occurs nowhere in the pinned Mathlib or Tau Ceti. The declaration that makes every finite-dimensional algebra semiperfect at the pin is `TauCeti.IsSemiperfectRing.of_finite` (`TauCeti/RingTheory/Jacobson/Semiperfect.lean`: a ring finite over an Artinian ring is semiperfect). This pull request did not write the line; a separate pull request would replace the name.

## N01 — The three Mathlib modules of the Layer 1 Dependencies are written without `Mathlib.`, and "From Mathlib" does not list them

The Layer 1 Dependencies (lines 192–194) name `Algebra.Category.FGModuleCat.Basic`, `CategoryTheory.Monoidal.Subcategory` and `CategoryTheory.Monoidal.FunctorCategory`; the modules are `Mathlib.Algebra.Category.FGModuleCat.Basic` and so on (all three exist at the pin). The list `### From Mathlib` of the supplier contracts could take one line for them, with what is assumed: the monoidal structure of `FGModuleCat k`, the pointwise symmetric monoidal structure of a functor category, and the monoidal inclusion of a full monoidal subcategory.

## N02 — Untouched text: two passages keep the old form "Layers 1.5–2"

The scope paragraph (line 783) and `### From TauCetiRoadmap.SemisimpleAlgebras` (line 1077) write "Layers 1.5–2" while §3.1 writes "§1.3 and Layer 2". Both resolve; a separate pull request could make them uniform.

## Previous findings

- The previous review of this folder read another pull request (a revision of section identifiers) and had no finding. Its small correction and its format note concern text that this pull request does not touch either; they stand at this head and are C03 and N02 above. Its licence question stands as well, below.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §1.1: pointwise finite-dimensional representations as `Paths Q ⥤ FGModuleCat k`; postcomposition fully faithful into `QuiverRep k Q` | pinned definition; empty quiver; A₁ | `QuiverRep k Q` is the abbreviation `Paths Q ⥤ ModuleCat k`; `Full`, `Faithful` synthesised; empty quiver: one object both sides; A₁: `FGModuleCat k` in `ModuleCat k` | sound | none |
| §1.1: essential image = representations with finite-dimensional vertex spaces | one-loop regular module; zero representation | loop module: vertex space `k[X]`, infinite-dimensional, outside; zero: inside; over a field finitely generated = finite-dimensional | sound | none |
| §1.1: pointwise symmetric monoidal structure, inclusion strong symmetric monoidal | instance search at the pin, one universe | `SymmetricCategory` on both categories found; inclusion `Monoidal` found; `Braided` not found; unit at a vertex equals the unit of `FGModuleCat k` by `rfl` | sound; partly already Mathlib | C02 |
| §1.1: A₂ unit is `k → k` by the identity | vertexwise unit | vertex 1: `k`; vertex 2: `k`; arrow: identity of `k`; dimension vector (1,1) = that of P₁ in the first Check | sound | none |
| §1.1: unit not simple, via `0 → k` | subspaces (0, k) | arrow sends 0 into k: subrepresentation; vector (0,1) ≠ (0,0) and ≠ (1,1); it is S₂ = P₂ | sound | none |
| §1.1: unit indecomposable, endomorphism ring `k` | pair (λ, μ) | μ·id = id·λ gives λ = μ; End = k, local; idempotents 0 and 1 only | sound | none |
| §1.1: not the pushout-product structure | `f` against `id_k`; unit of the pushout-product | pointwise: `f ⊗ id_k ≅ f`; pushout-product of `f` with `id_k`: identity of `V₂`; pushout-product unit is `0 → k`, not `k → k` | sound | none |
| Check: pointwise tensor of arrows and the unitor | `f : V₁ → V₂`, `g = id_k` | source `V₁ ⊗ k ≅ V₁`, target `V₂ ⊗ k ≅ V₂`, map `f` | true, and separates the two structures | none |
| Check: `0 → k` proper and nonzero; `k → 0` not a complement | subspaces (k, 0) | identity arrow sends k to k, not into 0: (k, 0) is no subrepresentation; the only subrepresentations have vectors (0,0), (0,1), (1,1) | true | none |
| Examples: identity-arrow representation is the unit; zero-arrow (1,1) is S₁⊕S₂ | End rings | identity arrow: End = k; zero arrow: End = k × k, two idempotents | sound | none |
| Locator EGNO Example 4.3.12 (the changed text's only source) | `egno` line 3820, printed p. 70 | source: finite-dimensional A₂ representations as triples, componentwise tensor, unit (k, k, id), unit not semisimple; README: same category, unit indecomposable and not simple | supports the statement | C01 |

No citation table: the changed section cites no other roadmap (its `*Needs:*` line names Layer 0, pinned contracts and Mathlib).

- Source locators checked against the text: 1 of 1 in the changed passages (EGNO Example 4.3.12, in the author-hosted final version of the book). The sampled target 1.1 also carries ASS III.1.6, III.2.4 and III.2.6, in untouched text: see Not verifiable. The other sampled targets lie outside the change.
- Library declarations opened at the pin: `TauCeti.QuiverRep` (`TauCeti/RepresentationTheory/Quiver/Representation/Basic.lean`), `FGModuleCat` and its `IsMonoidal` instance (`Mathlib/Algebra/Category/FGModuleCat/Basic.lean`), `functorCategorySymmetric` and the whiskering instances (`Mathlib/CategoryTheory/Monoidal/FunctorCategory.lean`), `monoidalι`, `fullSymmetricSubcategory` (`Mathlib/CategoryTheory/Monoidal/Subcategory.lean`), `TauCeti.IsSemiperfectRing.of_finite`.
- Probe statement, elaborated against the pins: `(Functor.whiskeringRight (Paths Q) (FGModuleCat k) (ModuleCat k)).obj (ModuleCat.isFG k).ι` with `k Q : Type u`, `[Field k] [Quiver.{u} Q]`; seven instance queries, six succeed, `Braided` fails.
- Record against the merge base: 0 headings, 0 layers, 0 Lean declarations removed or changed; the six deleted lines are the `*Needs:*` line, the Examples paragraph and the Dependencies line, each kept with additions.
- Pull request text against this head: title and four bullets agree with the diff; the live title and head equal those reviewed. No file outside the folder changes.
- Automatic checks: all passed. Dependency check: `depcheck: 44 roadmaps, 152 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` (unchanged by the pull request): succeeds, 4 `sorry` warnings (lines 54, 73, 83, 96) and nothing else; no `set_option`, no sorry'd data. No new headline: the addition is an example-level target of §1.1 and needs no declaration there.
- Duplication: "Example 4.3.12" of EGNO and the A₂ pointwise tensor category are stated in no other roadmap, on main or at the open heads, and not in the pinned Tau Ceti.

Overlap check: read ArtinAlgebras, BiserialAlgebras, SpeciesAndHereditaryArtinianRings; nothing shared (none states a monoidal structure on quiver representations). The other open pull request that changes this roadmap (references cite the work) merges cleanly with this head.

Source independence: changed passages only; 5 passages compared with 1 source (EGNO), none shared; the source's description is two sentences and a formula, the README's is its own construction through the pinned carriers; arrangement not compared, since the diff adds, removes or reorders no layer.

Research link: the headline targets are Gabriel's quiver presentation of basic algebras, heredity of path algebras, and the root-system bridge of Bernstein–Gelfand–Ponomarev (1973), with Auslander–Reiten theory after Auslander–Reiten–Smalø (1995) and Assem–Simson–Skowroński (2006); the added example is the non-rigid ring category of Etingof–Gelaki–Nikshych–Ostrik (2015), Example 4.3.12. Rests on the README and on EGNO as read.

Scope: mainstream mathematics — the change adds one example, stated in Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories, AMS Mathematical Surveys and Monographs 205 (2015), read in the authors' final version bearing the AMS notice; the roadmap's headlines rest on Cambridge monographs (2006, 1995) and Russian Math. Surveys 28 (1973), as its References give them.

## Not verifiable

- ASS III.1.6, III.2.4 and III.2.6 (the locators of the untouched first paragraph of §1.1): the book is recorded as uncertified and cited by locator alone; no legal text was read. The change touches none of them.
- The description's two validation lines (the section and goal tools run against the previous commit): not rerun; nothing in the folder depends on them.

## Source issues

- none

## For the human reviewers

- Licence: the References entries for ASS and ARS (README lines 1087 and 1092, untouched by this pull request) each link an "Institutional teaching copy" on a third party's page, not the publisher's or an author's; another open pull request on references addresses such links.
