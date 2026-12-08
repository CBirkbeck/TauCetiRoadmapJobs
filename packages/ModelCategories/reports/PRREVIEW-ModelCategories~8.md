# Review of ModelCategories (pull request #4660 at 156f42c)
Folder: `TauCetiRoadmap/ModelCategoryTheory/ModelCategories/`
**Verdict:** needs changes

**Summary.** Changes are needed, for one statement: §3.1.5 says a left Quillen functor preserves cocones exhibiting homotopy colimits, but §2.1.1 defines "left Quillen" without an adjoint, and a functor that preserves cofibrations and trivial cofibrations need not commute with colimits (the endofunctor `X ↦ X × X` of sets with the trivial structure is a counterexample). The finding and the five small corrections of the previous review are all repaired at this head, in particular §6.2.2 is now true as stated; every locator that could be read supports its statement. Two small corrections and two format notes are attached, none blocking; the relation to pull request #2269 and the Tau Ceti pin are left for a human.

## R01 (P2) — §3.1.5 is false for a left Quillen functor in the sense of §2.1.1: the hypothesis that `G` preserves colimits of shape `J` is missing

An implementer of §3.1.5 (lines 308–312) is asked to prove that `G` sends a cocone exhibiting a homotopy colimit to one that does, for every functor `G` that "preserves cofibrations and trivial cofibrations" (§2.1.1, and `IsLeftQuillen` in `Suggested.lean`), under hypotheses on the diagram categories that say nothing about `G` and colimits. §2.4.1 uses the same adjoint-free sense on purpose ("left Quillen in the sense of preserving cofibrations and trivial cofibrations").

Take `C = C'` the category of sets with the trivial structure, `J` the discrete category on two objects, and on `J ⥤ Set = Set × Set` the structure with weak equivalences the levelwise bijections and all maps cofibrations and fibrations; `colim ⊣ const` is Quillen, and every diagram is cofibrant and levelwise cofibrant. Let `G(X) = X × X`. It preserves cofibrations (all maps) and trivial cofibrations (bijections), and so does postcomposition with `G`. The coproduct cocone on `(∗, ∗)` with point `∗ ⊔ ∗` exhibits a homotopy colimit (first Check of §3.1). Its image is a cocone on `(∗, ∗)` with a four-element point; for a two-element `Y`, maps out of the point number `2⁴ = 16` and maps from the diagram to the constant diagram number `2² = 4`, so the image does not exhibit a homotopy colimit.

Smallest change: add to §3.1.5 "that preserves colimits of shape `J` (for instance a left adjoint)". The route through §1.1.3 and §3.1.4 then goes through: `G (colim F') ≅ colim (G F')` for a cofibrant replacement `F'`.

## C01 — In §1.1.1, "that is, `(CofibrantObject.localizerMorphism C).Derives (F ⋙ L_D)`" is a consequence of the preceding clause, not a restatement

Line 92. Mathlib's `LocalizerMorphism.Derives` (`Mathlib/CategoryTheory/Localization/DerivabilityStructure/Derives.lean`) is `W₁.IsInvertedBy (Φ.functor ⋙ F)`: the composite with `L_D` inverts the weak equivalences between cofibrant objects. That follows from "`F` sends them into `W_D`" and is weaker when `W_D` is not the class `L_D` inverts: for sets with the trivial structure, `F` the identity and `W_D` the identities alone (they contain the identities and have two out of three), the hypothesis of §1.1.1 fails and `Derives` holds. "In particular" in place of "that is" would be exact; the Lean statement already states the membership in `W`.

## C02 — The first clause of §4.1.2 is the definition of §4.1.1

Line 438: by §4.1.1 and Part WeakFactorizationSystems §3.2.1, an accessible model category is one whose two weak factorization systems have functorial factorizations with accessible middle-object functors, so "has functorial factorizations with accessible middle-object functors" asks an implementer for nothing. The content is the second clause (accessible functorial cofibrant and fibrant replacements). Would you keep only that, or state the form §4.1.3 uses (the functors `Arrow C ⥤ Arrow C` giving the two factors are accessible)?

## N01 — §3.2.4 and §3.2.7 name "the pasting law" without stating it; one clause saying which square is assumed homotopy cocartesian and which two are then equivalent (the outer rectangle and the second square) would fix the quantifiers.

## N02 — In the module docstring of `Suggested.lean`, line 25 runs two sentences together past the line limit ("… as §3.1.4 gives. Model structures are terms …"); a line break after "gives." restores it.

## Previous findings

- R01 (§6.2.2 claimed a cocone exhibiting a homotopy colimit on every diagram) — repaired: "every diagram `F` receives a levelwise trivial fibration `F' ⟶ F` from a projectively cofibrant `F'`, so that `Lcolim F` is isomorphic to `L (colim F')`", with "A cocone on `F` itself need not exhibit a homotopy colimit" and a negative-control Check (the span `0 ⟵ S ⟶ 0`), which I recomputed (table). `Suggested.lean` states the corrected clause.
- C01 (Tau Ceti lemmas cited at a revision) — repaired: "In Tau Ceti `main`, not yet at the pinned revision", once, under "From Tau Ceti"; the *Needs:* lines carry names only.
- C02 (Smith's theorem without combinatoriality) — repaired: the conclusion has "`∃ J : MorphismProperty C, J.IsSmall.{w} ∧ J.rlp.llp = I.rlp.llp ⊓ W`".
- C03 (last clause of §6.2.5) — repaired: "if `F ⟶ pr^* G` exhibits `G : J ⥤ M` as a homotopy left Kan extension of `F : J × J' ⥤ M` along the projection".
- C04 (route of §6.2.6) — repaired: "through the adjunction of two variables, which needs no generators".
- C05 (description) — repaired: "(this Part's entry in the family index and the section "Scope and boundaries")".
- N01, N02 — repaired: §2.3.2 lists §1.1.4; the definition is `SolutionSetConditionAt`.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §3.1.5 | sets, trivial structure, `J` two points, `G(X) = X × X` | image cocone: point of 4 elements; `Hom(pt, Y) = 16`, `Hom(F, const Y) = 4` for `|Y| = 2` | false | R01 |
| §1.1.1 | Cisinski 2.2.7 read; `W_D` = identities, `F = id` on sets | source asks isomorphisms + two of three; `Derives` holds, membership fails | sound; gloss inexact | C01 |
| §1.1.2–§1.1.4 | Cisinski 2.3.3, 2.3.4, 2.3.6, 2.2.19 read | hypotheses agree; Lean has both localizations and `α : LC ⋙ LF ⟶ F ⋙ LD` | sound | none |
| §1.2.1, §1.2.2 | two structures on sets with all maps weak equivalences; Mathlib searched for the bifibrant derivability instances | Kan extension along `Set ⟶ pt`: limit `∅`, colimit `pt` for both; only `IsLocalizedEquivalence` at the pin | sound, not duplicated | none |
| §1.3.1 | `Hom(ℤ/2, −)` on `ℤ ⟶ (ℚ ⟶ ℚ/ℤ)` | image `0 ⟶ (0 ⟶ ℤ/2)`, not a quasi-isomorphism; dual hypothesis holds | sound | none |
| §2.1 | Cisinski 2.3.7–2.3.9, Joyal–Tierney 7.15 read; two identity functors on sets | `∗ ⊔ ∗ ⟶ ∗` not injective; `∅ ⟶ ∗` not bijective | sound | none |
| §2.2 | HTT A.2.5.1 read; identity trivial ⟶ (all, all, isos) | Quillen; derived functor `Set ⟶ pt`, not an equivalence | sound | none |
| §2.3 | HTT A.2.3.1 read; Muro §1 cites Joyal E.1.10 | hypotheses agree (cofibrant `A`, `B`, fibrant `X`) | sound | none |
| §2.4.1 | `∅ ⟶ X` against `j : K ⟶ L` | source of pushout-product `F(X,K) ⊔_{F(∅,K)} F(∅,L) = F(X,K)`; map is `F(X, j)` | sound | none |
| §3.1.1–§3.1.4 | sets trivial; `J = ∅` with all maps weak equivalences; finite sets, `J = ℕ` discrete | colimit cocones; singleton ↔ singleton; finite `Hom(X, Y)` against infinite `Y^J` | sound | none |
| §3.2 | Cisinski 2.3.11–2.3.13, 2.3.17–2.3.26, 2.3.29 read | span cofibrant ⇔ objects cofibrant and legs cofibrations; 2.3.13 has "initial element" | sound | N01 |
| §3.3 | `D = (ℤ = ℤ)` in degrees `n, n+1`, `S = ℤ` in degree `n`; Cisinski 2.3.27, 2.3.28; HTT A.2.4.2, A.2.4.4 | projection is a chain map; pushout of `D ⟶ 0` is `S ⟶ 0`; Lean: `g` is the cobase change of `f` | sound | none |
| §4.1 | Rosický 5.1, 5.2 (2) read; sets with `I = J = {∅ ⟶ ∗}`; `I` = two maps, `J = ∅` | `I.rlp` surjections, `I.rlp.llp` injections; `I.rlp` bijections, `J.rlp.llp` isomorphisms | sound | C02 |
| §4.2 | Beke 1.5, 1.7, 1.15; Simpson 9.9.7; HTT A.2.6.12, A.2.6.15 read | c0–c3 agree; Simpson's "contains inj(I)" holds by identity horizontals; `I = {∅ ⟶ ∗}`: surjections ≰ bijections | sound | none |
| §4.3 | `I.rlp` for the four generators | surjective on objects, full, faithful = trivial fibrations; all objects cofibrant and fibrant | sound | none |
| §5.1 | HKRS 2.1.4, 3.3.4; GKR 2.3, 2.7 read; diagonal `Set ⟶ Set × Set` | induced `W` bijections, fibrations surjections; `llp` = injections ≰ bijections | sound | none |
| §5.3 | HKRS 2.3.5 read | law `TK ⇒ KT`; left-induced from algebras, right-induced from coalgebras | sound | none |
| §6.1 | `G`-sets, both structures on sets | trivial: structures coincide; injective–surjective: projectively cofibrant ⇔ free | sound | none |
| §6.2.2 | span `0 ⟵ S ⟶ 0`, replacement `D' ⟵ S ⟶ D'` | colimit `ℤ ⊕ ℤ ⟶ ℤ` (sum): cohomology `ℤ` in degree `n − 1` only; cocones factor through `0` | sound | none |
| §6.2.1, §6.2.3–§6.2.6 | HTT A.2.8.7–A.2.8.9, A.2.9.27 read; projection `f ↓ d' ⟶ D` | discrete fibration: right Kan extension is a product over the fibre; right adjoints are final | sound | none |
| Lean headlines (20 theorems) | `rfl`, `infer_instance`, `simp`, `constructor <;> infer_instance` on each | 20 `sorry` remain; none closes | no padding | none |

- Source locators checked against the text: 51 (Cisinski 25, HTT 11, HKRS 5, Beke 3, GKR 2, Rosický 2, Simpson 1, Joyal–Tierney 1, Muro 1); all support their statements.
- Library declarations opened at the pins (Mathlib `1b1ccf4`, Tau Ceti `2fd255d`): 22 names of "From Mathlib" (among them `LocalizerMorphism.Derives`, `ModelCategory.over`, `ModelCategory.transport`, `Over.opEquivOpUnder`, `BifibrantObject.toHoCat`, `IsClosedUnderCardinalFilteredColimits`, the cofibrations of `CochainComplex.Plus`), all present; no Quillen functor, properness or homotopy colimit declaration in either library.
- Cross-roadmap citations resolved at this head: 11 sections of Part WeakFactorizationSystems and 7 of Part AccessibleLimits, each with the subject the contract gives.
- Elaboration: `Suggested.lean` elaborates with 20 `sorry` warnings and nothing else; the elaborated types carry every instance their README statements need.
- Dependency check output: `depcheck: 48 roadmaps, 178 edges, 0 problem(s)`; no UPWARD or CYCLE line. The other automatic checks passed.
- Against its base the pull request changes its folder and the family index (12 lines) only.
- Downstream use: projective structure with `colim` left Quillen (§6.1.2, §6.2.1, §6.2.2; used by five later Parts), 5 clauses: accessible `M` → §4.1.1 `IsAccessibleModel`; small `J` → Mathlib; levelwise classes → Mathlib `MorphismProperty.functorCategory`; model structure as a term → Mathlib `ModelCategory`; `colim` left Quillen → §2.1.1 `IsLeftQuillen`. Written against the file, it elaborates with `[HasColimitsOfShape J M]` as the only extra instance.
- Downstream use: acyclicity theorem (§5.1.2), 5 clauses: accessible `M` → §4.1.1; locally presentable `C` → Mathlib `IsLocallyPresentable`; right adjoint → Mathlib; created classes → `inverseImage`; acyclicity → Mathlib `llp`. Derived adjunction (§2.1.3), 3 clauses: left Quillen → §2.1.1; localizations → Mathlib; derived functors and adjunction → Mathlib `Adjunction.derived`.

Overlap check: read MonoidalModelCategories, ReedyCategories, WeakFactorizationSystems, EnrichedHomotopyTheory, SimplicialCategories and the ModelCategories folder of #2269 (open), AccessibleLimits and GeneralizedCohomology (main). Quillen functors, properness, homotopy colimit cocones, accessible model categories: owner this Part, no other definition outside #2269. Model structures on `Under Δ[0]` and symmetric spectra: owner GeneralizedCohomology, as "Scope and ownership" says. The whole folder is also added by #2269 (for the human reviewers). Main has no ModelCategories folder: no second copy.

Source independence: 51 passages compared with 9 sources, none shared beyond formulas and standard names; largest share HTT, 19 of 72 locators (Cisinski 18, Hovey 14); contents compared with HTT §A.2 and Cisinski §2.3: independent (HTT's A.2.3, A.2.4, A.2.5, A.2.6, A.2.8 appear as §2.3, §3.3, §2.2, Layer 4, Layer 6; the order of Layers 1–3 is forced by §2.1.3 needing §1.1.2, §3.1.4 needing §2.1.3 and §3.3.2 needing §2.1.2, §2.1.3, §3.2.3). Hovey and Hirschhorn could not be read.

Research link: The headlines are Smith's recognition theorem (Beke 2000), the acyclicity theorem for induced model structures (Hess–Kędziorek–Riehl–Shipley 2017; Garner–Kędziorek–Riehl 2020) and accessible model categories (Rosický 2017), prerequisites of the model-categorical foundations of higher category theory (Lurie 2009; Cisinski 2019). Rests on the README's references and the texts read.

## Not verifiable

- Hovey, *Model Categories* (14 citations, among them Thm 2.1.19 for §4.1.4 and Prop. 4.3.1 for §1.3.1): no legal copy at hand; the statements were checked as mathematics.
- Hirschhorn (Prop. 8.5.4, Thm 11.6.1); Crans; Joyal–Tierney, *Strong stacks*; Rezk's note; Joyal's CRM notes (Prop. E.1.10, confirmed only as cited by Muro, §1); Berger–Moerdijk §2.5, §2.6 (not reopened this round): not read.
- The three lemmas of "From Tau Ceti": absent at the pinned revision, as the README says; Tau Ceti's main branch could not be read here, so their presence there was not confirmed this round.

Automatic checks set aside as false positives: the report that 28 of the 30 declarations lost a section binder; the elaborated types carry every instance, and the difference is in universe names only.

## Source issues

- none

## For the human reviewers

- **Scope.** Open pull request #2269 adds the same folder with the same declaration names and conflicts with this one; the description says this series "will eventually supersede #2269". Which text merges is decided in neither.
- **Scope.** §1.1.2 and §1.3.1 use three lemmas that the README places on Tau Ceti's main and the pinned revision `2fd255d` lacks; whether to move the pin before merging is the operators' decision.
- **Licence.** Cisinski and HTT were read from their authors' pages; Rezk's note and Joyal's CRM notes are unpublished and are cited for §4.3.2 and §2.3.2.
- **Not tested.** Hovey (14 citations) and Hirschhorn could not be read: wording and arrangement were not compared with them.
