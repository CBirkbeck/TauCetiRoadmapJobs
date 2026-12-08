# Review of ModelCategories (pull request #4660 at 4845bb9)
Folder: `TauCetiRoadmap/ModelCategoryTheory/ModelCategories/`
**Verdict:** needs changes

**Summary.** Changes are still needed for §3.1.5, and for one clause only: with the added hypothesis that `G` preserves colimits of shape `J` the statement remains false, because a functor that preserves cofibrations and trivial cofibrations need not preserve the initial object, hence need not preserve cofibrant diagrams (the functor from the terminal category that picks the one-point category in `Cat`, with `J` the parallel pair, is a counterexample). The hypothesis added at this head is the one the previous report proposed; that proposal was insufficient. The other four points of the previous report are repaired and the reworded passages (§1.1.1, the pasting laws of §3.2.4 and §3.2.7, §4.1.2) are correct. No small correction or format note; the relation to pull request #2269 and the Tau Ceti pin remain for a human.

## R01 (P2) — §3.1.5 is still false: a left Quillen functor in the sense of §2.1.1 that preserves colimits of shape `J` need not preserve the initial object, and the conclusion fails for a connected `J`

An implementer of §3.1.5 (lines 308–317) is asked to prove the statement for every `G` that "preserves cofibrations and trivial cofibrations" (§2.1.1) and "preserves colimits of shape `J`". The route cites §1.1.3, whose hypothesis is that the functors "preserve cofibrant objects"; postcomposition with `G` sends the initial diagram to the constant diagram at `G(∅)`, so it preserves cofibrant diagrams only when `G(∅)` is initial, which neither hypothesis gives when `J` is connected.

Take `C` the terminal category with its only model structure, `C' = Cat` with the canonical structure of §4.3, `J` the parallel pair, and `G` the functor that picks the one-point category `pt`. `G` sends the only map to an identity, so it preserves cofibrations and trivial cofibrations, and so does postcomposition with `G`; it preserves colimits of shape `J`, the coequalizer of `id, id : pt ⇉ pt` being `pt`. On `J ⥤ C = C` take the only structure and on `J ⥤ Cat` the projective one; all objects of `C` and of `Cat` are cofibrant. The only cocone in `C` exhibits a homotopy colimit (the homotopy categories are points). Its image is the identity cocone on the constant diagram `pt ⇉ pt` with point `pt`. A projectively cofibrant replacement of that diagram is `F' = (pt ⇉ I)`, with `I` the category with two objects and one isomorphism between them and the two maps its two objects (`pt ⊔ pt ⟶ I` is injective on objects, and `I ⟶ pt` is an equivalence). Its colimit is `I` with the two objects identified, the group `ℤ` as a one-object category, and `ℤ ⟶ pt` is not faithful, so not a weak equivalence. By §3.1.4 the image cocone does not exhibit a homotopy colimit.

Smallest change: in §3.1.5 read "that preserves the initial object and colimits of shape `J` (for instance a left adjoint)". Then `G` and postcomposition with `G` preserve cofibrant objects, §1.1.3 applies to both composites `colim ∘ (G ∘ −) = G ∘ colim`, `F' ⋙ G` is cofibrant, `F' ⋙ G ⟶ F ⋙ G` is a levelwise weak equivalence by §1.1.1, and `colim (F' ⋙ G) ≅ G (colim F') ⟶ G X` is a weak equivalence between images of cofibrant objects.

## Previous findings

- R01 — partly repaired: "a left Quillen functor `G : C ⥤ C'` between model categories that preserves colimits of shape `J` (for instance a left adjoint)". This excludes `X ↦ X × X` on a discrete `J` but not a functor with `G(∅)` not initial; see R01 above.
- C01 — repaired: "Then `F` sends weak equivalences between cofibrant objects into `W_D`; in particular, `(CofibrantObject.localizerMorphism C).Derives (F ⋙ L_D)`."
- C02 — repaired: "the functors `Arrow C ⥤ Arrow C` giving the two factors are accessible, and so are the induced functorial cofibrant and fibrant replacements `C ⥤ C`."
- N01 — repaired: "of two squares sharing an edge, if the one containing the initial corner of the composite rectangle is homotopy cocartesian, the other is homotopy cocartesian exactly when the composite rectangle is", and its dual in §3.2.7.
- N02 — repaired: the docstring breaks after "as §3.1.4 gives." and the sentence on model structures is its own paragraph.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §3.1.5 | `C` terminal, `C' = Cat`, `J` parallel pair, `G` picks `pt` | `colim (pt ⇉ pt) = pt` preserved; replacement `pt ⇉ I` has colimit `ℤ`; `ℤ ⟶ pt` not faithful | false | R01 |
| §3.1.5 with the initial object preserved | same `J`; `G` then sends `∅` to `∅` | constant diagram at `∅` is initial; `F' ⋙ G` cofibrant; `colim (F' ⋙ G) ≅ G colim F'` | true | R01's repair |
| §1.1.1 | Cisinski 2.2.7 reread; sets, `F = id`, `W_D` identities | hypothesis fails, `Derives` holds: "in particular" is the right connective | sound | none |
| §3.2.4 pasting law | sets, trivial structure: `∅ ⟶ 2 ⟶ pt` over `∅ ⟶ pt ⟶ pt` | right square and rectangle pushouts (`pt`), left not (`2 ≠ pt`): the converse form fails, the stated form holds | sound | none |
| §3.2.7 pasting law | the opposite of the instance above | square at the terminal corner cartesian: other ⇔ rectangle; reversed roles fail | sound | none |
| §4.1.2 | `E : Arrow C ⥤ C` accessible; `X ↦ (∅ ⟶ X)`, `X ↦ (X ⟶ ∗)` | factors have components `dom`, `E`, `cod`; both sections preserve filtered colimits (constant filtered diagram has colimit its value) | sound | none |

The rows for the untouched statements stand as in the previous review, of `156f42c`.

- Source locators checked against the text this round: 2 (Cisinski Prop. 2.2.7, `Cisinski` line 1761; Prop. 2.3.26, `Cisinski` line 2298, which covers the first assertion of §3.2.4 only, as the README says).
- Cross-roadmap citations resolved again at this head, the supplier's text having changed since the previous review: the 11 sections of Part WeakFactorizationSystems (§1.1.1–§1.1.3, §2.1.1, §2.1.2, §3.2.1–§3.2.3, §3.3.2, §4.2.3, §4.2.4) keep their subjects; §3.2.1 still defines an accessible weak factorization system by an accessible middle-object functor, which §4.1.2 uses.
- Elaboration: `Suggested.lean` elaborates with 20 `sorry` warnings and nothing else; the diff changes its module docstring only, no statement. §3.1.5 has no Lean counterpart.
- Dependency check output: `depcheck: 49 roadmaps, 187 edges, 0 problem(s)`; no UPWARD or CYCLE line. Every automatic check passed.
- Against its base the pull request changes its folder and the family index (12 lines) only; the changes to Part WeakFactorizationSystems since the previous review are the base's.
- The title and description still describe this head.

Overlap check: read MonoidalModelCategories, ReedyCategories, WeakFactorizationSystems, EnrichedHomotopyTheory, SimplicialCategories and the ModelCategories folder of #2269 (open), AccessibleLimits and GeneralizedCohomology (main), as in the previous review; the change adds no object. Quillen functors, properness, homotopy colimit cocones, accessible model categories: owner this Part. Model structures on `Under Δ[0]` and symmetric spectra: owner GeneralizedCohomology. Main has no ModelCategories folder: no second copy.

Source independence: changed passages only: 5 passages compared with 1 source (Cisinski, at Props 2.2.7, 2.3.25, 2.3.26), none shared; the arrangement is unchanged (no layer added, removed or reordered); largest share HTT, 19 of 72 locators, contents independent as in the previous review. Hovey and Hirschhorn could not be read.

Research link: The headlines are Smith's recognition theorem (Beke 2000), the acyclicity theorem for induced model structures (Hess–Kędziorek–Riehl–Shipley 2017; Garner–Kędziorek–Riehl 2020) and accessible model categories (Rosický 2017), prerequisites of the model-categorical foundations of higher category theory (Lurie 2009; Cisinski 2019). Rests on the README's references and the texts read.

## Not verifiable

- Hovey, *Model Categories* (14 citations): no legal copy at hand; none of its locators is in a changed passage except Lemma 1.1.12 for §1.1.1, checked against Cisinski instead.
- The three lemmas of "From Tau Ceti": absent at the pinned revision, as the README says; their presence on Tau Ceti's main branch was not confirmed.

## Source issues

- none

## For the human reviewers

- **Scope.** Open pull request #2269 adds the same folder with the same declaration names and conflicts with this one; the description says this series "will eventually supersede #2269". Which text merges is decided in neither.
- **Scope.** §1.1.2 and §1.3.1 use three lemmas that the README places on Tau Ceti's main and the pinned revision `2fd255d` lacks; whether to move the pin before merging is the operators' decision.
- **Licence.** Cisinski and HTT were read from their authors' pages; Rezk's note and Joyal's CRM notes are unpublished and are cited for §4.3.2 and §2.3.2.
- **Not tested.** Hovey (14 citations) and Hirschhorn could not be read: wording and arrangement were not compared with them.
