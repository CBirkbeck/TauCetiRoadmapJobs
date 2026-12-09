# Review of ModelCategories (pull request #4660 at d6824a2)
Folder: `TauCetiRoadmap/ModelCategoryTheory/ModelCategories/`
**Verdict:** needs changes

**Summary.** One change is needed: the model structure on `Under X` that §2.1.2 asks to prove, with a route through `Cᵒᵖ` and two transports, is an instance of the pinned Mathlib (`ModelCategory.under`), so the target must be cited and not planned, and the scope paragraph that claims it corrected. The finding of the previous review (§3.1.5) is repaired, and the statements rewritten at this head (§3.1.3, §3.2.5, §3.3.2, §3.3.5, §4.1.3, §4.2.3 and the compatible derived adjunction in `Suggested.lean`) are correct. There are two small corrections (the description is written for an earlier head; the *Needs:* line of §4.1.3) and no format note; the relation to pull request #2269 and the unread books remain for a human.

## R01 (P2) — The model structure on `Under X` of §2.1.2 is an instance of the pinned Mathlib, so the README plans, and claims as its own, a second construction of it

An implementer who follows §2.1.2 (lines 187–198) builds a `ModelCategory (Under X)` from `ModelCategory.over` on `Over (op X)` in `Cᵒᵖ`, `Over.opEquivOpUnder`, the structure on opposites and `opOpEquivalence`, beside the instance Mathlib already places on the same type; §3.3.1, §3.3.2 and the Parts that cite §2.1.2 then cannot tell which structure is meant, and the work is done twice.

At the pinned Mathlib, `Mathlib/AlgebraicTopology/ModelCategory/Over.lean` declares `HomotopicalAlgebra.ModelCategory.under : ModelCategory (Under S)` for every model category `C` and object `S`, with `cofibrations (Under S) = (cofibrations C).under`, `fibrations (Under S) = (fibrations C).under` and `weakEquivalences (Under S) = (weakEquivalences C).under` holding by `rfl` in the same file: exactly the classes "that the forgetful functor sends to such". The README says the opposite in two places: "Scope and ownership" lists, as already in the library, only "its model structures on `Cᵒᵖ` and `Over X`" (line 843), and states "§2.1.2 is the model structure on `Under X` for every model category" (lines 851–852).

Smallest change: in §2.1.2 replace the first sentence and the proof route by a citation of Mathlib's `ModelCategory.under`, keeping the clauses on Quillen adjunctions (identities, composites, opposites, `Over` and `Under`, pushout along `x`); in its *Needs:* line and in "From Mathlib" put `ModelCategory.under` in place of `Over.opEquivOpUnder` and `opOpEquivalence`, which nothing else uses (`ModelCategory.transport` stays, for §6.2.2); in "Scope and ownership" read "its model structures on `Cᵒᵖ`, `Over X` and `Under X`" and, in the paragraph on GeneralizedCohomology, "Mathlib's `ModelCategory.under` is the model structure on `Under X` for every model category".

## C01 — Three sentences of the description describe an earlier head

"Stacked on #4659 (base `mct/02-weak-factorization-systems`); to be retargeted to `main` once that merges": the pull request is based on `main`, which contains Part WeakFactorizationSystems. "Besides its own directory it touches only `TauCetiRoadmap/ModelCategoryTheory/README.md`": the head also changes one line of `TauCetiRoadmap/ModelCategoryTheory/WeakFactorizationSystems/README.md` (the sections Part ModelCategories uses, §4.1.1 in place of §3.3.2). The paragraph "Tau Ceti declarations not yet at the pinned revision `2fd255d`": the pin is now `f98bd9c`, whose `TauCeti/CategoryTheory/Localization/DerivabilityStructure/Derives.lean` has the three lemmas, and the README says "At the pinned revision".

Text that would be right: "Based on `main`. Besides its own directory it touches the family index `TauCetiRoadmap/ModelCategoryTheory/README.md` and the line of Part WeakFactorizationSystems' downstream consumers that names this Part." and no paragraph on the pin. The description also does not say that §4.1.3 and its headline are now stated for combinatorial model categories only; one sentence would tell a reader of the series.

## C02 — The *Needs:* line of §4.1.3 does not list what makes a class of maps with a right lifting property accessible

The route (lines 496–497) says the fibrations and the trivial fibrations, having the right lifting property against a small set, are "hence closed under filtered colimits of large enough rank and accessible", and lists only Part AccessibleLimits §6.2.1. A map has the right lifting property against `i : A ⟶ B` exactly when the map `Hom(B, X) ⟶ Hom(B, Y) ×_{Hom(A, Y)} Hom(A, X)` is surjective, so the class is the intersection, over the small set, of preimages of the surjections of `Arrow (Type w)` under accessible functors: this uses Part AccessibleLimits §6.2.2 (small intersections), which that Part's consumer line already attributes to this roadmap, and the accessibility of the surjections, which is a Check of its §6.2 and not a target. Would you add §6.2.2 to the *Needs:* line and to the contract, and name the surjections as the input?

## Previous findings

- R01 (§3.1.5 false for a functor not preserving the initial object) — repaired: "a left Quillen functor `Φ : C ⥤ C'` between model categories that preserves the initial object and colimits of shape `J` (for instance a left adjoint)". The route no longer uses §1.1.3: `F' ⋙ Φ` is cofibrant because the initial diagram goes to the constant diagram at `Φ(∅)`, which is initial, and the two applications of §1.1.1 are to maps between cofibrant objects. The functor that picks `pt` in `Cat` is excluded (`pt` is not initial).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.1.1, `map_mem_of_weakEquivalence_of_isCofibrant` | `W_E` the identities of a groupoid (identities, two of three, not all isomorphisms) | route uses `F(p) F(i_Y) = id` and two of three only; Cisinski 2.2.7 asks all isomorphisms | sound, slightly more general than the source | none |
| §1.1.2 and the Conventions Check | sets, all maps weak equivalences, `F(∅) = ∅`, `F(X) = pt` otherwise | left derived = `lim F = ∅`; right derived = `colim F = F(pt) = pt` | sound | none |
| §1.1.4, `weakEquivalence_iff_isIso_map` | trivial structure (`L = id`); injective–surjective (`L` to a point) | bijection ⇔ isomorphism; every map on both sides | sound; `exact?` finds no library proof | none |
| §1.3.1 | cofibrant `X, X', Y, Y'` | `F(f, g) = F(f, Y') ∘ F(X, g)`, each factor in `W_E` by §1.1.1; composition by two of three | sound | none |
| §2.1.1, §2.1.4 | identity, injective–surjective → trivial, on sets | `G` sends the fibration `∅ ⟶ pt` between fibrant objects to a non-surjection; `F` sends trivial cofibration `∅ ⟶ pt` to a non-bijection | criterion and definition agree | none |
| §2.1.2 | Mathlib `ModelCategory.under` at the pin | classes `(cofibrations C).under` etc. by `rfl` | duplicate of the library | R01 |
| §2.1.3, `exists_derived_adjunction` | types of the two compatibilities | unit: `LC X ⟶ RG (LD (F X))` both sides; counit: `LF (LC (G Y)) ⟶ LD Y` both sides | well typed, as `Adjunction.derived` | none |
| §2.2.1, §2.2.2 | identity from trivial to (all weak equivalences, all cofibrations) on sets | `X = ∅`, `Y = pt`: `F X ⟶ Y` weak equivalence, adjunct `∅ ⟶ pt` not; derived functor `Set ⟶ pt` not an equivalence | agree | none |
| §2.3.1 | trivial structure on sets | homotopy category is `Set`; `g = ḡ`, `i ≫ g = f` | sound; HTT A.2.3.1 | none |
| §2.3.2 | trivial structure vs (all weak equivalences, all cofibrations) on sets | same cofibrations; fibrant objects: all sets vs `pt` only | hypothesis needed, no contradiction | none |
| §2.4.1 | `F(X, Y) = X ⊔ Y` on sets; `F = ×` | `F(∅, Y) = Y` not initial: excluded; for `×`, pushout-product of `∅ ⟶ X` and `j` is `X × j` | sound | none |
| §3.1.1, `IsHomotopyColimit` | `J` empty; finite sets with `J` infinite discrete | terminal diagram category: bijection ⇔ `L X` initial; `2^|X|` finite vs `2^J` infinite | sound | none |
| §3.1.3 | adjunct of `α_F ≫ L(colim F ⟶ X)` | `unit ≫ Ho(const)(α_F) ≫ Ho(const) L(d) = L_J(unit_F ≫ const d) = L_J(c)` | sound with the compatibility | none |
| §3.1.5 | `C` terminal, `C' = Cat`, `Φ` picks `pt`, `J` parallel pair | `Φ(∅) = pt ≠ ∅`: hypothesis fails; homotopy coequalizer `ℤ ≠ pt` | counterexample excluded | none |
| §3.2.5, §3.3.5 | spans `D' ⟵ S ⟶ D'` and `0 ⟵ S ⟶ 0` in bounded-below complexes | components quasi-isomorphisms; pushouts: `H^{n−1} = ℤ` vs `0`; `S ⟶ 0` not a monomorphism | cofibration hypothesis needed and present | none |
| §3.2.6 | `T` one point; `T = ω` | `∅ ⟶ X₀` cofibration; successor step `X_n ⟶ X_{n+1}` cofibration: Cisinski 2.3.13, 2.3.19 | sound | none |
| §3.3.1, `IsLeftProper`, `IsRightProper` | orientation of `IsPushout f i j g` | `g : B ⟶ Y` is the pushout of `f` along `i`; `f : A ⟶ X` the pullback of `g` along `j` | as README | none |
| §3.3.2, both Lean statements | `D ⟶ 0` along `D ⟶ S` in complexes | `D ⟶ S` not a monomorphism; pushout `S ⟶ 0` not a quasi-isomorphism | cofibration hypothesis needed and present | none |
| §3.3.2 route | `x` a trivial cofibration; `x` a weak equivalence between cofibrant objects | pushout of `x` trivial cofibration ⇒ `Lx_!` fully faithful; Brown into (categories up to isomorphism of functors)ᵒᵖ | sound | none |
| §4.1.1 Checks | `I = {∅ ⟶ pt, pt ⊔ pt ⟶ pt}`, `J = ∅`; `I = J = {∅ ⟶ pt}` | `I.rlp` = bijections, `J.rlp.llp` = isomorphisms; `I.rlp` = surjections, `I.rlp.llp` = injections | sound | none |
| §4.1.3, two Lean statements | trivial and injective–surjective structures on sets | weak equivalences: bijections, resp. all arrows, both closed under filtered colimits in `Arrow Set` | sound; Rosický Rem. 5.2 (2) asserts the accessible case without proof | C02 |
| §4.2.1, §4.2.2, `exists_modelCategory_of_smith` | `W` all maps, `I = {∅ ⟶ pt}`; `W` bijections, same `I` | solution set `{∅ ⟶ pt}`, fibrations `= injections.rlp =` surjections, `J = I`; `I.rlp` = surjections `≰` bijections | sound | none |
| §4.2.3 | `I` the two maps, `Λ = ∅` | weak equivalences = maps isomorphic to one of `I.rlp` = bijections; trivial fibrations `I.rlp` | trivial structure; Simpson 9.9.7 | none |
| §4.3.2 | the three generating cofibrations and `pt ⟶ I` | `rlp`: surjective on objects, full, faithful; `rlp` of `pt ⟶ I`: isofibrations | sound | none |
| §5.1.1, §5.1.2, `exists_rightInduced_iff` | diagonal `Set ⟶ Set × Set`, trivial × injective–surjective | induced fibrations surjections, `llp` = injections `⊄` bijections; no model structure has these classes | both sides false | none |
| §5.2.1, §5.2.2 | groups over sets, injective–surjective; `RX = X` | all maps weak equivalences: hypotheses and acyclicity both hold | consistent; path-object argument rechecked with two of six | none |
| §5.3.1 | identity monad and comonad | algebras, coalgebras, bialgebras all `M` | consistent with HKRS 2.3.5 | none |
| §6.1.2, `exists_projective`, `exists_injective` | `D = Bℤ/2`, `M` sets injective–surjective | `pt` not projectively cofibrant (`ℤ/2 ⟶ pt` has no equivariant section); injectively cofibrant | two structures differ, both exist | none |
| §6.1.3 | acyclicity for `D(d, −) · j` | cell complexes computed levelwise; coproducts of trivial cofibrations are trivial cofibrations | holds without extra hypothesis | none |
| §6.2.2, three Lean statements | span `0 ⟵ S ⟶ 0` in complexes | replacement `D' ⟵ S ⟶ D'`, colimit has `H^{n−1} = ℤ`; every cocone factors through `0` | no cocone on `F` exhibits; `F'` does | none |
| §6.2.4 route | projection `f ↓ d' ⟶ D` | discrete fibration; right Kan extension along it is a product over fibres, preserves levelwise trivial fibrations | sound | none |
| §6.2.5 | `J` with terminal `t`, trivial structure on sets | `colim F = F(t)`; cocone exhibits ⇔ component at `t` bijective | sound | none |

Downstream use: Smith's theorem (§4.2.2; headline list), 9 clauses: locally presentable → Mathlib `IsLocallyPresentable`; two of three, retracts → Mathlib; `I` small → Mathlib `IsSmall`; `I.rlp ≤ W` → Mathlib `rlp`; pushouts, transfinite composition → Mathlib `IsStableUnderCobaseChange`, `IsStableUnderTransfiniteComposition`; solution sets → §4.2.1; model structure → Mathlib `ModelCategory`; combinatorial → §4.1.1. Stated in `Suggested.lean`; elaborates.
Downstream use: projective and injective structures (§6.1.2; headline list, cited by five later Parts), 5 clauses: accessible model category → §4.1.1 with Part WeakFactorizationSystems §3.2.1 (same form as its `IsAccessibleWFS`); small `D` → Mathlib; levelwise classes → Mathlib `functorCategory`; existence → §5.1.2, §6.1.1; accessibility → §5.1.2. Stated; elaborates with the universe `w` explicit.
Downstream use: derived adjunction of a Quillen adjunction (§2.1.3; headline list), 4 clauses: Quillen adjunction → §2.1.1; derived functors → §1.1.2 and Mathlib `IsLeftDerivedFunctor`; adjunction → Mathlib `Adjunction.derived`; compatibility → the two equations. Stated; elaborates.

- Source locators checked against the text: 61 (Cisinski 25, HTT 16, HKRS 8, GKR 2, Beke 3, Simpson 3, Joyal–Tierney 1, Muro 1, Berger–Moerdijk 2); all support the statements as written.
- Library declarations opened at the pins: all names of "From Mathlib" resolve (among them `Derives.hasPointwiseLeftDerivedFunctor`, `Derives.isLeftDerivedFunctor_iff_isIso`, `IsLeftDerivabilityStructure.mk'`, `Adjunction.derived`, `bijective_leftHomotopyClassToHom`, `ModelCategory.transport`, `ParametrizedAdjunction.hasLiftingProperty_iff`); the three Tau Ceti lemmas are in `TauCeti/CategoryTheory/Localization/DerivabilityStructure/Derives.lean`; Mathlib has no Quillen functor, properness or homotopy colimit cocone, and `ModelCategory.under` (R01).
- Cross-roadmap citations resolved: 11 sections of Part WeakFactorizationSystems and 7 of Part AccessibleLimits, on main, each with the subject the README gives it.
- Elaboration: `Suggested.lean` elaborates with 20 `sorry` warnings and nothing else. One-tactic probe (`rfl`, `infer_instance`, `simp`, `assumption`) on the 20 theorems: none closes. `#check` of the declarations: every binder of the README statements is present.
- Dependency check: `depcheck: 34 roadmaps, 156 edges, 0 problem(s)`; no UPWARD or CYCLE line. Every automatic check passed.
- Outside the folder the pull request changes the family index (12 lines) and one line of Part WeakFactorizationSystems' downstream consumers.

Overlap check: read MonoidalModelCategories, ReedyCategories, EnrichedHomotopyTheory, SimplicialCategories and the ModelCategories folder of #2269 (open, as in the previous review), WeakFactorizationSystems, AccessibleLimits, the family index, GeneralizedCohomology, AlgebraicTopology, EtaleHomotopyTypes, RationalHomotopyModels and StableHomotopyKTheory (main). Quillen functors, properness, homotopy colimit cocones, accessible and combinatorial model categories, induced and diagram structures: owner this Part. Accessible weak factorization systems and their lifting: owner WeakFactorizationSystems. Model structures on `Under Δ[0]` and symmetric spectra: owner GeneralizedCohomology. The model structure on `Under X`: owner Mathlib (R01). Main has no ModelCategories folder: no second copy.

Source independence: 12 passages compared with 6 sources (Cisinski, HTT, HKRS, Simpson, Beke, Joyal–Tierney), none shared (the route of §3.3.2 follows the idea of Cisinski's proof of 2.3.27 in other words and with added steps); largest share Cisinski, 34 of 96 locators; contents compared with Cisinski (Chapter 2, sections 2.1–2.5) and HTT (A.2.1–A.2.9): independent, Layers 1–3 all draw on Cisinski §2.3 and Layers 4–6 on other sources. Hovey and Hirschhorn could not be read.

Research link: The headlines are Smith's recognition theorem (Beke 2000), the acyclicity theorem for induced model structures (Hess–Kędziorek–Riehl–Shipley 2017; Garner–Kędziorek–Riehl 2020) and accessible model categories (Rosický 2017), prerequisites of the model-categorical foundations of higher category theory (Lurie 2009; Cisinski 2019). Rests on the README's references and the texts read.

## Not verifiable

- Hovey, *Model Categories* (15 locators) and Hirschhorn (Prop. 8.5.4, Thm 11.6.1): no legal copy; the statements they are cited for were checked against Cisinski, HTT and Joyal–Tierney where those are cited beside them, and as mathematics otherwise (§1.3.1, §4.1.4, §6.1.3).
- Joyal–Tierney, *Strong stacks*; Rezk's note; Crans; Joyal's CRM notes (Prop. E.1.10 confirmed only as cited in Muro, §1): not read; §2.3.2, §4.3.2 and §5.1.3 were checked as mathematics.
- Simpson, Thm 8.7.3 of the printed book: only the arXiv numbering (Thm 9.9.7) was read.
- HTT, Prop. A.2.3.1: the diagram of the statement is lost in the text read; the surrounding text agrees with §2.3.1. HTT, Def. A.2.6.1: not opened.

## Source issues

- **Misprint** in GKR at Proposition 2.3 (2), arXiv version: the source says the left-lifted model structure exists on `C`; it should be on `K`, the source of the left adjoint `V`; affects nothing.
- **Gap** in Rosicky at Remark 5.2 (2), arXiv v2: the source says the weak equivalences of an accessible model category are accessible and accessibly embedded, as a pullback of the trivial fibrations; it should justify that the trivial fibrations are closed under sufficiently filtered colimits; affects nothing.

## For the human reviewers

- **Scope.** Open pull request #2269 adds the same folder and conflicts with this one in `ModelCategories/README.md`, `ModelCategories/Suggested.lean` and the family index; the description says this series "will eventually supersede #2269". Which text merges is decided in neither.
- **Licence.** Cisinski and HTT were read from their authors' pages; Rezk's note and Joyal's CRM notes are unpublished and are cited for §4.3.2 and §2.3.2.
- **Not tested.** Hovey (15 locators) and Hirschhorn could not be read: wording and arrangement were not compared with them. The source with the largest share, Cisinski, was read.
