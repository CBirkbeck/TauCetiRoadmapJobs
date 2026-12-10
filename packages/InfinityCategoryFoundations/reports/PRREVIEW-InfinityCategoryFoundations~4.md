# Review of InfinityCategoryFoundations (pull request #5273 at 42a5d0f)
Folder: `TauCetiRoadmap/InfinityCategoryTheory/InfinityCategoryFoundations/`
**Verdict:** needs changes

**Summary.** Changes are needed. The mathematics of the sampled sections is sound and every Kerodon and HTT locator resolves, but five points block: the Lean file admits three model structures as data; the layers reproduce the contents of Kerodon chapters 3 and 4 section for section, and the text says so; the Joyal, covariant and contravariant structures and the comparison with simplicial categories are already planned by GeneralizedCohomology §2.11 on main, which is not cited; three sections identify Tau Ceti's realization-based predicates with Kerodon's without citing the comparison that makes this true; and two headline theorems statable at the pins are absent from the Lean file. There are five small corrections and three format notes, and three questions for the human reviewers (ownership against main, the second open pull request for this folder, the status of the main source).

## R01 (P1) — Three model structures are admitted as data in the Lean file

In `Suggested.lean`, `joyalModelCategory` (line 144), `contravariantModelCategory` (line 232) and `covariantModelCategory` (line 249) are definitions of type `ModelCategory …` whose body is `sorry`, and seven theorems are stated about them. A theorem about an admitted term tests nothing: the term is not determined, so "its cofibrations are the monomorphisms" is a statement about an unknown object, and an implementer cannot discharge it without first replacing the definition.

The three results are statable with no admitted data, as existence statements. On a copy of the file, the following elaborates at the pins with `sorry` as the only warning:

      theorem exists_joyalModelCategory :
          ∃ M : ModelCategory SSet.{u},
            @cofibrations SSet.{u} _ M.categoryWithCofibrations = MorphismProperty.monomorphisms SSet.{u} ∧
            @weakEquivalences SSet.{u} _ M.categoryWithWeakEquivalences = categoricalEquivalences ∧
            @fibrations SSet.{u} _ M.categoryWithFibrations = isofibrations := by sorry

and likewise `∃ M : ModelCategory (Over A), cofibrations = (fun _ _ f ↦ Mono f.left) ∧ ∀ X, IsFibrant X ↔ SSet.RightFibration X.hom` for the contravariant structure and its dual. Replace the three terms and their seven theorems by these three statements (uniqueness, where wanted, is ModelCategoryTheory, Part ModelCategories §2.3.2), and adjust the module docstring's sentence "model structures are terms".

## R02 (P2) — The layers are the table of contents of Kerodon chapters 3 and 4, and the text says that they are

A roadmap's organisation is its own: it does not say that it follows a source, and no layer is a source's chapter. The Summary says the roadmap develops the theory "following Kerodon, chapters 3 and 4, in Kerodon's order and terminology"; Scope says "This roadmap owns Kerodon §3.1–§4.9" and that sections mirroring a fully supplied Kerodon subsection "remain in place"; Conventions fixes "section `L.S` mirrors Kerodon x.y.S". Set beside the contents pages of the Kerodon PDF, the mapping is one to one, in order, with the same scope: Layer 1 ↔ §3.1–§3.3, Layer 2 ↔ §3.4, Layer 3 ↔ §3.5, Layer 4 ↔ §3.6, Layer 5 ↔ §4.1, Layer 6 ↔ §4.2, Layer 7 ↔ §4.3, Layer 8 ↔ §4.4, Layer 10 ↔ §4.5, Layer 12 ↔ §4.6, Layer 13 ↔ §4.7, Layer 14 ↔ §4.8, Layer 15 ↔ §4.9; inside these layers the 86 subsection headings are Kerodon's subsection titles in Kerodon's order (2.5 ↔ 3.4.5, 12.2 ↔ 4.6.2, 14.6 ↔ 4.8.6, each with its "Digression:"). Only Layers 9 and 11 are arranged independently. Sections such as §2.7 state no target and exist only to hold the place of Kerodon §3.4.7.

The dependency lines force the order 5 → 6 → 7 → 8 → 9 and 9 → 10 → 12 → 13 → 14; they do not force the scope of any layer. A reorganisation derived from what Layers 9, 11, §14.4, §14.9 and §15.7 need: (i) gather the statements about ordinary categories (§6.2, §6.3.1–§6.3.2, §7.1, §7.2, §8.0) into one prerequisite layer; (ii) merge Layers 5 and 6 with §7.3 and §7.5–§7.7 into one layer on lifting classes, joins and slices; (iii) merge Layer 8 into Layer 9 together with §10.1, §10.4 and §10.6, since §8.5 exists to feed Joyal's theorem and those three sections are properties of the model structure; (iv) put the two calculi of squares together (§2.1–§2.4 with §10.3, §10.5): both are instances of ModelCategoryTheory, Part ModelCategories §3.2; (v) put truncation together (Layer 3 with Layer 13); (vi) put the comparisons with topology together (Layer 4, §2.6, §7.4); (vii) move sections with no target of their own (§2.7, the supplied openings of §6.5, §7.6, §7.7) to the supplier contracts. Then delete the sentences quoted above and the label rule, and give the main results their second sources beside the Kerodon locator: Cisinski, Thm 3.1.8 and Thm 3.1.29 (the Kan–Quillen structure, for Layer 1), Thm 3.5.11 (§8.5.3 on cores), Thm 3.9.7 (§14.4.2); HTT, Prop. 2.1.2.1, p. 60 (§7.6), Prop. 5.4.1.2, p. 419 (§15.7.2).

## R03 (P2) — The Joyal, covariant and contravariant structures and the comparison with simplicial categories have an owner on main that the text does not cite

Scope says "This roadmap owns Kerodon §3.1–§4.9, the Joyal model structure and the covariant and contravariant model structures", and §14.9 proves that `Path ⊣ N^hc` is a Quillen equivalence. On main, `TauCetiRoadmap/GeneralizedCohomology/README.md` §2.11 (G2.11, line 1027: these foundations "are construction targets of this item") plans the same objects: the rigidification and coherent-nerve adjunction (lines 1049–1051), categorical equivalences (line 1313, defined there through rigidification, here through `π₀` of cores of functor complexes), the unmarked left and right fibration models over a base (lines 1316–1320), the Joyal model, its fibrant objects and the Quillen equivalence with simplicial categories (lines 1418–1422, 1876–1884). BordismFormalGroups F6.5 and EnhancedDerivedSheaves consume them from there. This README cites GeneralizedCohomology only for its §2.1.

Two roadmaps then own one object, with two definitions of categorical equivalence, and a roadmap on main is earlier than an open one. Either add to "Boundaries with other roadmaps" a paragraph citing GeneralizedCohomology §2.11 for each shared statement (§9.1.3, §9.4.1, §9.4.3, §9.5.2, §11.1.4, §11.1.5, §14.9.8, §14.9.10, §14.9.11) and keep here only what it does not state, saying in one clause how each kept statement differs; or revise GeneralizedCohomology §2.11 in this pull request so that it cites this Part, as Part KanQuillen §6.1.1 does for the Kan–Quillen structure of its §2.1. Which of the two is for the human reviewers.

## R04 (P2) — §12.1.5, §14.3.1 and §14.4.6 identify Tau Ceti's realization-based predicates with Kerodon's notions by a lemma that does not give it

§14.3.1 defines `F` fully faithful when every `F_{X,Y}` "is a homotopy equivalence of Kan complexes. This is Tau Ceti's `SSet.IsFullyFaithful` … the agreement for ∞-categories is `SSet.isFullyFaithful_iff_weakEquivalence_mappingSpace_map`". At the pin, `SSet.IsFullyFaithful` (`TauCeti/AlgebraicTopology/Quasicategory/FullyFaithful.lean`) asks for `WeakEquivalence (rightMappingSpace.map x y f)`, where the class is the inverse image of the weak equivalences of spaces under realization (`TauCeti/AlgebraicTopology/SimplicialSet/WeakEquivalence.lean`), and the cited lemma only exchanges right-pinched for two-sided morphism spaces inside that class. The pin proves one direction between the two classes (`SSet.modelCategoryQuillen.weakEquivalence_of_isWeakHomotopyEquivalence`); the converse is ModelCategoryTheory, Part KanQuillen §6.1.1, which the supplier contract lists as "used in Layer 4" only. The same step is taken in §12.1.5 (a homotopy equivalence is concluded from `IsFullyFaithful`), in §14.4.6 (the field of `IsDwyerKanEquivalence` is `WeakEquivalence (F.map X Y)`, called there a weak homotopy equivalence), and in the Lean form of §14.4.2, whose hypothesis is `[SSet.IsFullyFaithful f.hom]` while the route uses Kerodon's notion.

The statements are true, but their route has an input that no cited section provides. Add "ModelCategoryTheory, Part KanQuillen §6.1.1" to the `*Needs:*` of §12.1.5, §14.3.1, §14.4.2 and §14.4.6, with one sentence in §14.3.1 saying that Tau Ceti's predicate uses the realization class and that §6.1.1 with `SSet.isWeakHomotopyEquivalence_iff_exists_homotopy_inverse` gives the agreement; and extend the contract's note on §6.1.1 to Layers 12 and 14.

## R05 (P2) — Milnor's theorem and the small-simplices form of excision are statable at the pins and absent from the Lean file

The headline list names "Milnor's theorem" (§4.4.1) and "excision" (§2.6.1, §2.6.2). The module docstring says Layer 2 and Layer 4 are not stated because their objects "have no declaration in the libraries". For these two that is not so: every carrier exists at the pins. On a test file importing `Mathlib.AlgebraicTopology.SingularSet`, `TauCeti.AlgebraicTopology.SimplicialSet.WeakHomotopyEquivalence` and `TauCeti.AlgebraicTopology.Singular.Subdivision.Small.Chains`, both of the following elaborate:

      theorem isWeakHomotopyEquivalence_unit (X : SSet.{u}) :
          SSet.IsWeakHomotopyEquivalence (sSetTopAdj.unit.app X) := by sorry
      theorem isWeakHomotopyEquivalence_smallSingularSubcomplex_ι (X : TopCat.{u}) {ι : Type u}
          (U : ι → Set X) (h : ⋃ i, interior (U i) = Set.univ) :
          SSet.IsWeakHomotopyEquivalence (X.smallSingularSubcomplex U).ι := by sorry

State them (§4.4.1 and §2.6.1), and narrow the docstring's sentence to the statements of Layers 2 and 4 that do need homotopy pullback squares or the simplicial category of spaces.

## C01 — The description does not say how this folder relates to main and to the other open pull request that adds it

The description says "This work builds on the InfinityCategoryTheory roadmap family of #2270". Pull request #2270 adds the same folder with a different text, and the two heads conflict in both of its files; the description gives no order. It also does not mention GeneralizedCohomology §2.11 (R03). Text that would be right: "This replaces the InfinityCategoryFoundations, CartesianFibrations and Straightening folders of #2270, which is to be closed or rebased on this one; it overlaps GeneralizedCohomology §2.11 on main, which is handled as follows: …".

## C02 — Four statements are handed to Parts that are in no pull request

Scope and §10.8.3 give the reduction of exponentiability to inner horns to "Part YonedaEmbedding §7.5"; Conventions, §2 (Examples), §11.3 and Scope cite "Part LimitsAndKanExtensions" §2.1, §2.3 and §6.3. Neither Part is on main or in this pull request (the family index says their directories are not part of it), and the LimitsAndKanExtensions of #2270 has another numbering. A reader who follows the citation finds nothing. Say that the statement is outside this roadmap and belongs to a planned Part, keep the Kerodon tag, and drop the section number.

## C03 — Three definitions of the Lean file are used by no statement in it

`coveringMaps`, `IsHomotopyEquivalence` and `IsConservative` appear in no theorem of `Suggested.lean`, so they make no headline statable and ask an implementer for nothing. Either state a result that uses each, or leave them to the README, which already defines them.

## C04 — The docstring of `rlp_categoricalAnodyneGenerators_iff` attributes the statement to Cisinski, Thm 3.5.11 alone

That theorem says that for an isofibration of ∞-categories and a monomorphism the map on the groupoid cores of the pullback-hom is a Kan fibration between Kan complexes. README §9.3.1 gives the right composite locator ("Thm 3.5.11, Cor. 3.5.13 and the proof of Thm 3.6.1, with Rem. 3.3.17"); use it in the docstring.

## C05 — §15.5.3 cites §15.4.2 for the smallness of a subcomplex, which is in §15.4.1

The route of §15.5.3 says a minimal model "is κ-small as a subcomplex (§15.4.2)", and its `*Needs:*` lists §15.4.2; §15.4.2 is closure under colimits, and the subcomplex clause is the third API bullet of §15.4.1. Repoint both.

## N01 — Subscripts written with braces stand outside code spans in §1.1

Nine formulas between lines 808 and 1191 (for instance `Fun(B, X) ⟶ Fun(B, S) ×_{Fun(A, S)} Fun(A, X)` at line 808) are bare text; put them in code spans as the rest of the README does.

## N02 — Three proposed names are in code font but declared nowhere

`F.IsIsofibration` (§8.1), `SSet.categoricalAnodyneExtensions` (§9.2.3) and `SSet.categoricallyExponentiable` (§10.8.3) are neither in the pinned libraries nor in `Suggested.lean`; say that they are proposed names. ModelCategoryTheory, Part ReedyCategories is cited in §10.7.3 and §10.7.9 and is missing from the supplier contracts.

## N03 — Wording

§11.4.7 repeats "Proper base change." after its title sentence. The module docstring of `Suggested.lean` is titled "suggested forms" and its layer comments carry no titles.

## Questions for the author

- §15.4.7 says the hypothesis that κ is uncountable "is necessary: see the Examples". Is the intended example a finite simplicial set `S` with `Fun(Δ[1], S)` infinite? I did not open the Examples of Layer 15 at that item.

## Verified sound

| Statement | Instances tried | Value on one side | Value on the other | Result / change |
|---|---|---|---|---|
| 2.1 (sampled): §2.1.3, §2.1.8–§2.1.13 | `{x} → X ← {y}`, x ≠ y, X Kan; f₀ a path fibration | fiber product ∅ | homotopy fiber product: vertices the edges x → y | Fibration hypothesis needed and stated; Kerodon lines 18185–18300, 18443, 18448 |
| 2.1.20 | X = Δ[0]; X = ∅ | `X₀ ×ʰ X₁ = X₀ × X₁` | ∅ is not weakly contractible, excluded | Agrees |
| 2.5 (sampled): §2.5.2 | C = [0]; C with r ∘ s = id, r, s non-identities | `N(C)⁺`: nerve of the monoid {1, e}, e² = e, contractible | hypothesis fails, statement silent | Agrees; Kerodon line 19705 |
| 2.7 (sampled) | circle as two arcs | A ∩ B disconnected: group form does not apply | groupoid form gives ℤ | Agrees; Kerodon lines 20012, 20025; pinned theorems opened |
| 3.0 (sampled): §3.0.1 | A = 0; A = ℤ[n] | K(0) = Δ[0] | m-simplices: chain maps `N_*(Δ[m]) → ℤ[n]` | Agrees |
| 6.2 (sampled) | E → ∗; [1] → ∗ | (B) says every g is invertible | Δ[1] → Δ[0] is not a right fibration | Agrees with §6.2.4 |
| 6.3 (sampled) | E → ∗; `{0} ⊆ Δ[1]` | unique lift of id: only identities, E discrete | no lift of 0 → 1 with source 0: right covering, not left | Agrees |
| 6.5 (sampled): §6.5.3 | f = `{1} → Δ[1]`; i = `{0} ⊆ Δ[1]`, then `{1} ⊆ Δ[1]` | source: 1 vertex; target: 1 vertex | wrong variance: target has 2 vertices | Isomorphism only for left anodyne i |
| 7.1 (sampled): §7.1.1 | `Over.forget S`, u : X → Y, target Y → S | exactly one lift, X → Y → S | lifts with prescribed source: one per Y → S' factorisation, not unique | Right covering, not left |
| 7.6 (sampled): §7.6.2, horn formulas | `{1} ⊆ Δ[1]` and `{0} ⊆ Δ[1]` joined with ∅ ⊆ Δ[0]; (n, i, m) = (1, 0, 0); (n, m, j) = (0, 1, 1) | Λ[2, 1], inner; Λ[2, 0] | Λ[2, 0], not inner; Λ[2, 2] | Variance as stated |
| 7.7 (sampled): §7.7.3 | X = Y = Δ[0] | cone point of `X▷`: `{1} ⊆ Δ[1]`, right anodyne | `join.inl`: `{0} ⊆ Δ[1]`, left anodyne | Agrees |
| 10.7 (sampled): §10.7.1, §10.7.3 | 𝒞 terminal; tower with ℱ(0) = Λ[2, 1] | isofibrant iff the value is an ∞-category | not isofibrant | Agrees |
| 11.4 (sampled): §11.4.2, §11.4.4, §11.4.7 | p = `{1} → Δ[1]`, `{0} → Δ[1]`; v′ = `{1} → Δ[1]` | left fibration: pullback pt → pt, final | right fibration: ∅ → pt, not final; base change of Δ[1] over 1: pt against ∅ | Left fibrations proper; Cisinski lines 6203, 6230, 6355, 6543 |
| 15.4 (sampled): §15.4.1, §15.4.4 | Δ[0]; κ = ℵ_ω with ℵ_n nondegenerate n-simplices | κ-small iff 1 < κ | each `S_n` small, `S.N` of size ℵ_ω: (2) without (1) | cofinality hypothesis needed and stated |
| 15.5 (sampled): §15.5.1, §15.5.5 | countable C; minimal M | least cardinal ℵ₁ | `succ #M.N`, a successor | Agrees; Kerodon lines 37099–37121 |
| 15.7 (sampled; headline): §15.7.2 and its Lean form | ∅; κ points; BG, #G ≥ κ; G countable, κ = ℵ₁ | essentially κ-small: true, false, false, true | locally small and π₀ small: true, false (π₀), false (Hom), true | Agrees; Kerodon line 37303 |
| Joyal structure (headline; R01) | Λ[2, 1] ⊆ Δ[2]; existence form | monomorphism and categorical equivalence, so Λ[2, 1] is not fibrant | `∃ M : ModelCategory SSet, …` elaborates | Terms admitted: R01 |
| Joyal's theorem, §9.3.1 | Y = Δ[0], X = Δ[1]; X = Λ[2, 1] | generators lift: true; false | `CategoricalFibration`: true; false | Agrees |
| Minimal models, §10.2 | J; Δ[0]; J → Δ[0] | J: two isomorphic vertices, not minimal | Δ[0] minimal; equivalence, not an isomorphism | Consistent with §10.2.4 |
| `IsNFull`, §14.2.2, §14.7.2 | nerve of a functor, n = 0, 1, 2, ≥ 3; n < 0 | essentially surjective, full, faithful, automatic | Kerodon Ex. 4.8.2.8: same four; n < 0: G an equivalence, D′ = D | Agrees; Kerodon line 34538 |
| §14.4.2 (headline; R04) | pinned `IsFullyFaithful` | field: realization class on right-pinched spaces | README: homotopy equivalence of Kan complexes | Agreement needs Part KanQuillen §6.1.1 |
| Fiberwise criterion, §1.3.13 (headline) | S = ∅; v = id | both sides vacuous | fibers compared at s and v(s) = s | Agrees with Kerodon Prop. 3.3.7.1 |
| Milnor, excision (headlines; R05) | scratch statements | both elaborate at the pins | docstring: carriers missing | Statable and absent |
| Layers against Kerodon contents (R02) | 15 layers | 13 map one to one, in order | Layers 9, 11 independent | Follows the source |
| Ownership (R03) | GeneralizedCohomology §2.11 on main | 5 passages state the same objects | this README: no citation of §2.11 | Two owners |
| Conventions: directions | `{1} ⊆ Δ[1]`; n = 0 | left fibration, not right | `(∂Δ[0])▷` = the vertex 1 = Λ[1, 1] | Pinned as written |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.1.1, §2.1.10 | Part ModelCategories §3.1.2, §3.2.2, §3.2.7, §3.3.4 | yes | yes | invariance, definition, transposition and pasting, pullbacks along fibrations |
| §2.1.1, §2.1.10 | Part KanQuillen §1.2.1, §2.3.1, §2.3.2 | yes | yes | structure, right properness, fibrations are Kan fibrations |
| §2.1.4, §2.1.22 | Part KanQuillen §1.3.1 | yes | yes | finite products |
| §2.5.1, §2.5.3 | Part KanQuillen §3.3.2 | yes | yes | filtered colimits |
| §2.6.1 | Part KanQuillen §2.1.3 | yes | yes | ρ is a weak homotopy equivalence |
| §3.0 | Part KanQuillen §5.3.1 | yes | yes | Eilenberg–MacLane complexes |
| §4.4.1 | GeneralizedCohomology §2.1 | yes | yes | `sSetTopAdj_unit_weakEquivalence`, README line 445 |
| §4.4.1 | Part KanQuillen §6.1.1 | yes | yes | the two classes of weak equivalences agree |
| §4.4 | CharacteristicClasses §1.2b | yes | yes | counit weak equivalence, README line 720 |
| §4.1.6, §4.2.4, §4.3.1 | AlgebraicTopology §4.7, §4.9, §8.2 | yes | headings read | statements under the headings not opened |
| §7.7.3 | Part KanQuillen §2.3.2 | yes | yes | trivial cofibrations are the anodyne maps |
| §10.7.2 | Part ModelCategories §6.1.2 | yes | yes | injective structures |
| §10.7.5 | Part ModelCategories §1.1.1 | yes | yes | Ken Brown |
| §10.7.3, §10.7.9 | Part ReedyCategories §4.1.4, §4.2.3 | yes | first lines read | alternative routes; not in the contracts (N02) |
| §11.4.1, §11.4.6 | Part CylinderModelStructures §2.2.4 | yes | yes | left Quillen criterion |
| §11.4.1 | Part ModelCategories §2.1.1, §2.1.3 | yes | yes | Quillen and derived adjunctions |
| §11.4.4 | Part CylinderModelStructures §1.3.4, §3.3.2 | yes | yes | deformation retracts and their pullbacks |
| §11.4.10 | Part ModelCategories §1.3.1 | yes | yes | derived bifunctors |
| §15.4.8 | Part KanQuillen §2.1.1, §2.2.1 | yes | yes | subdivision, `Ex^∞` |
| §1.0.4 | EnrichedCategories §7.2.1 | yes | yes | cocompleteness of `V`-categories |
| §1.1.25 | Part WeakFactorizationSystems §2.1.4 | yes | yes | factorization preserving filtered colimits when sources and targets are finitely presentable; used at ℵ₀ for the horn inclusions |
| §1.1.30 | Part WeakFactorizationSystems §2.1.1, §2.1.2 | yes | yes | small object argument for a small set in a locally presentable category; `(I.rlp.llp, I.rlp)` is a weak factorization system |
| §4.5.3 | CharacteristicClasses §1.2b | yes | yes | counit weak equivalence, the same statement as the §4.4 row |
| §4.5.3 | AlgebraicTopology §4.7 | yes | yes | §4.7 owns the CW structure on `SSet.toTop.obj K`, one cell per nondegenerate simplex; §4.5.3 uses only that realizations have CW type |
| §5.3.2 | Part WeakFactorizationSystems §2.1.1, §2.1.2, §2.1.4 | yes | yes | small object argument and the filtered-colimit-preserving factorization, at ℵ₀ for the inner horns |
| §6.4.3 | Part WeakFactorizationSystems §2.1.4 | yes | yes | same use for the left and right horn inclusions, at ℵ₀ |
| §9.2.4 | Part WeakFactorizationSystems §1.1.1, §1.2.1, §2.1.1 | yes | yes | `I ≤ J.rlp.llp ⇒ I.rlp.llp ≤ J.rlp.llp`; pushout-products of generated classes; small object argument for the countable generating set |
| §9.4.3 | Part WeakFactorizationSystems §2.1.4 | yes | yes | functorial factorization for a small set with κ-presentable sources and targets; clause (d) uses it for both generating sets |
| §9.6.1 | Part AccessibleLimits §3.2.1 | yes | yes | §3.2.1 defines `Functor.IsIsofibration`, the fibrations of the canonical structure on `Cat` that §9.6.1 names |
| §10.2 (opening) | Part CartesianFibrations §3.8 | yes | yes | forward pointer in prose, no *Needs:* edge; §3.8.1–§3.8.9 are the minimal fibrations and cite §10.2 back as supplier |
| §11.2.4 | Part WeakFactorizationSystems §2.1.1, §2.1.2 | yes | yes | small object argument for the right horn inclusions |
| §11.5.3 | Part WeakFactorizationSystems §2.1.1, §2.1.2 | yes | yes | small object argument giving the transfinite composition of right anodyne maps |
| §15.8 (opening), Layer 15 Dependencies | Part CartesianFibrations §3.8 | yes | yes | forward pointer in prose; §3.8.8 and §3.8.9 state Prop. 4.9.8.10 and Variant 4.9.8.11 with the hypotheses named here |
| §12.1.5, §14.3.1, §14.4.2, §14.4.6 | (none for the realization class) | — | no | R04 |
| Scope, §10.8.3 | Part YonedaEmbedding §7.5; Part LimitsAndKanExtensions §2.1, §2.3, §6.3 | no | — | C02 |
| all other sections | 95 distinct labels of AccessibleLimits, WeakFactorizationSystems, ModelCategories, CylinderModelStructures, KanQuillen, MonoidalModelCategories, EnrichedHomotopyTheory, BousfieldLocalization, EnrichedCategories, CartesianFibrations, Straightening | yes, all 95 | not opened beyond the rows above | 655 occurrences matched to a label of the cited README |

| Previous finding (review of #2270 at a6d7928) | Passage at this head | Disposition |
|---|---|---|
| R01 absent imports | `Suggested.lean` lines 7–31; the file elaborates | Repaired |
| R02 contract names absent at the pin | "### From Tau Ceti", lines 286–462; all library names resolve | Repaired |
| R03 outer-horn rigidification | §1.0.8: "For `0 < i < n` the simplicial functor `Path[Λ[n, i]] → Path[Δ[n]]`" | Repaired: only inner horns and boundaries are described |
| R04 owner on main uncited | line 70: "This roadmap owns Kerodon §3.1–§4.9, the Joyal model structure" | Not repaired; R03 |
| R05 agreement of weak-equivalence classes | line 102: "is ModelCategoryTheory, Part KanQuillen §6.1.1"; §14.3.1 | Partly: supplied for Layer 4, not cited in Layers 12 and 14; R04 |
| R06 "planned Tau Ceti declaration" | no such sentence | Repaired |
| R07 colimit argument for straightening | not in this folder | Repaired by removal |
| R08 `IsTruncated` for k ≥ 0 | not in `Suggested.lean` | Repaired by removal |
| R09 Checks and needs of the universal fibrations | not in this folder | Repaired by removal |
| R10 empty section | none in `Suggested.lean` | Repaired |

- Sources: 1,831 distinct Kerodon locators (kind, number and tag; 2,061 occurrences) matched to a statement header of the cached Kerodon text carrying that tag; 22 of them read at their lines (among them Kerodon lines 18185, 18219, 18244, 18256, 18282, 18443, 18448, 18655, 18679, 19705, 19854, 20012, 20025, 34538, 34827, 35339, 35994, 37099, 37108, 37303, 37372, 37386). 111 distinct HTT locators with printed page matched to the cached text (printed page = file page − 18). Cisinski read at lines 3350, 3747, 4007, 4622, 5441, 6203, 6230, 6355, 6380, 6543, 6584, 8160. The README flags no locator as unverified.
- Pinned declarations opened: `TauCeti/AlgebraicTopology/Quasicategory/FullyFaithful.lean` (`IsFullyFaithful`), `…/CategoricalFibration.lean` (`CategoricalFibration`), `…/MappingSpace/RightComparison.lean`, `TauCeti/AlgebraicTopology/SimplicialCategory/DwyerKan.lean`, `…/SimplicialSet/WeakEquivalence.lean`, `…/WeakHomotopyEquivalence/TrivialFibration.lean` (Kan target only: not a duplicate of §1.3.15), `…/WeakHomotopyEquivalence/Realization.lean`, `…/FundamentalGroupoid/Pushout.lean`, `…/FundamentalGroup/VanKampen/Basic.lean`, `…/Singular/Excision.lean`, `…/Singular/MayerVietoris/Basic.lean`, `…/Singular/Subdivision/Small/Chains.lean`, `…/AnodyneExtensions/LeftRight/Slice.lean` and `Join.lean`, `…/Join/StdSimplex.lean`; `Mathlib/CategoryTheory/Limits/Cones.lean`.
- Dependency check: `depcheck: 31 roadmaps, 141 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates at the pins, `sorry` the only warning (26 warnings: 23 theorems and the 3 admitted definitions). None of the 23 theorems closes with `rfl`, `simp` or `infer_instance`. The file has no `variable`, so no binder can be lost; the 39 elaborated signatures were read against the README (§1.3.13, §1.3.15, §1.3.16, §8.5.3, §9.1–§9.5, §10.2, §11.1, §11.5.6, §14.1–§14.7, §15.5, §15.7): same hypotheses and generality.
- Automatic checks: the build and the dependency check pass; admitted definitions: real (R01); brace subscripts: partly real (N01).
- No `set_option`, no route-specific restriction, no computational algorithm, no process words or pull-request numbers in the folder; nothing changes outside `TauCetiRoadmap/InfinityCategoryTheory/`.
- Downstream use: the Joyal model structure exists with the stated classes, 4 clauses: `ModelCategory SSet` → Mathlib; cofibrations → Mathlib `monomorphisms`; weak equivalences → §9.1.3; fibrations → §9.1.5 (existence: Part CylinderModelStructures §2.2.1). The statement written out in R01 elaborates.
- Downstream use: a functor of ∞-categories is an equivalence iff fully faithful and essentially surjective, 4 clauses: `SSet.QCat` → Mathlib; equivalence → Tau Ceti `IsCategoricalEquivalence`; fully faithful → Tau Ceti `IsFullyFaithful`, through Part KanQuillen §6.1.1 (uncited: R04); essentially surjective → §14.1.1.
- Downstream use: essential smallness is local smallness with small π₀, 5 clauses: κ uncountable regular → Mathlib; essentially κ-small → §15.5.1; morphism spaces → Tau Ceti `SSet.mappingSpace`; locally κ-small → §15.7.1; `π₀(C^≃)` → Mathlib `SSet.π₀`, Tau Ceti `SSet.core`.

Overlap check: read GeneralizedCohomology and EnhancedDerivedSheaves (main), WeakFactorizationSystems (main), KanQuillen (#4663), and InfinityCategoryFoundations, LimitsAndKanExtensions and CartesianFibrations of #2270. The Joyal, covariant and contravariant structures, categorical equivalences and the Quillen equivalence with simplicial categories: GeneralizedCohomology §2.11 on main (R03). The Kan–Quillen structure, `Ex^∞`, homotopy groups, connectivity, Postnikov sections: KanQuillen, cited. The whole folder: also added by #2270 (C01). EnhancedDerivedSheaves and WeakFactorizationSystems share nothing that this roadmap states. No second copy on main.

Source independence: 31 passages compared with 2 sources (Kerodon 22, Cisinski 9), none reproduced; the closest is the definition of §2.1.8 against Kerodon line 18443, which the mathematics forces. Largest share Kerodon, about 2,790 of about 3,120 locators. Contents compared with Kerodon: 13 of 15 layers and 86 subsection headings follow its contents pages (R02). HTT was compared by locator only.

Research link: the headlines are the foundations of Joyal's and Lurie's theory of quasicategories (Lurie, *Higher Topos Theory*, 2009, Chapters 1–2 and §5.4.1; Cisinski, *Higher Categories and Homotopical Algebra*, 2019, Chapters 3–5), prerequisites of the family's Parts on fibrations and straightening; this rests on the README's Summary and References and on the texts read.

## Not verifiable

- The statements under AlgebraicTopology §4.7, §4.9 and §8.2: only the headings were opened.
- Nguyen (arXiv:1908.06879) and the two Dugger–Spivak papers: locators not read against the text.
- The sections outside the seeded sample (about 85% of the README) were checked by locator and by citation only, not statement by statement.
Automatic checks set aside as false positives: the brace-subscript scanner also flags formulas that are inside a code span continued over a line break (§3.1, §4.5, §7.3, §7.5, the Examples of Layer 7, §12.1), which render correctly.

## Source issues

- **Gap** in Kerodon at Corollary 4.9.7.8 (tag 03UR), proof, printed p. 980: the source says the full subcategory on the essential images is essentially λ-small by Proposition 4.9.7.7, which is stated for regular cardinals; it should first pass to an uncountable regular λ′ ≤ λ for which the finitely or fewer-than-κ many morphism spaces are essentially λ′-small; affects the proof.

## For the human reviewers

- **Scope.** GeneralizedCohomology §2.11 on main (README lines 1027–1422, 1876–1884) plans the Joyal model, the unmarked fibration models and the Quillen equivalence with simplicial categories that this folder says it owns (README line 70); which roadmap keeps them is yours to decide.
- **Scope.** Pull requests #2270 and #5273 both add this folder, with different texts (HTT-based and Kerodon-based); the description of #5273 says it "builds on" #2270 and states no order.
- **Licence.** About 89% of the locators and the arrangement of 13 layers come from Kerodon (kerodon.net, PDF of 2026-06-25), an online text under revision and not a refereed publication; its reuse licence was not read.
