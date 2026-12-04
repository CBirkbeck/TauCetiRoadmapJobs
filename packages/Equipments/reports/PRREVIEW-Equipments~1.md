# Review of Equipments (pull request #3572 at 17fe49f)

**Verdict:** needs changes

**Summary.** Changes are needed, all in `Suggested.lean` and the supplier contracts; the mathematics of the README survived the adversarial pass. The one theorem of `Suggested.lean` is false as stated, because the class it is stated over carries the operations of a pseudo double category and none of its laws (a counterexample elaborates); the characterization of equipments, the roadmap's main theorem, is not stated and not named as unstatable; and the Tau Ceti supplier contract names three files that the pinned Tau Ceti does not contain, one of which is the only carrier for the biequivalences of 3.6 and 4.2. There are five small corrections and four format notes, none blocking, and two points for the human reviewers.

## R01 (P1) — The theorem `nonempty_restriction_of_companion_of_conjoint` is false: its class has no axioms, and a model of the bare operations has companions and conjoints but no restriction

An implementer handed this file is asked to prove a statement that has a counterexample, and the file's own docstring concedes the point ("this signature records only the shape of the target"). An acceptance test must be a statement we are sure of.

`PseudoDoubleCategoryStruct` (`TauCetiRoadmap/Equipments/Suggested.lean`, line 37) has the operations `vcomp`, `hcomp`, `unitCell`, the unitors, and no law. Take `D = Discrete PUnit`, `Loose _ _ = Unit`, `Cell _ _ _ _ = Bool`, and every operation constantly `false`. Then `⟨(), false, false, rfl, rfl⟩` is a `Companion (𝟙 a)` and a `Conjoint (𝟙 a)` (both axioms read `false = false`), and `IsEquipment` holds. A `Restriction (𝟙 a) () (𝟙 a)` would give, by `lift_vcomp` at `θ = true`, the equation `vcomp (lift … true) cell … = true`, whose left side is `false`. I elaborated this instance and the proof of the negation of the theorem's statement against the pins: no error, no `sorry`.

The smallest change: add the laws of Layer 0.1 as `Prop`-valued fields (a class `PseudoDoubleCategory` extending the present one: unit and associativity of `vcomp`, functoriality of `unitCell` and `hcomp`, interchange, naturality of the unitors and associator against all cells, inverse laws, pentagon and triangle), and state the theorem over that class. The four unitor fields then need their inverse laws in any case: at present `leftUnitorInv` is unrelated to `leftUnitor`.

## R02 (P2) — The characterization of equipments (3.2), the roadmap's main theorem, is neither stated in `Suggested.lean` nor named in its docstring as unstatable

The file tests one implication of one direction (companions and conjoints give restrictions), through a class that cannot support it (R01). The README's headline is the equivalence of 3.2: `srcTgt : D₁ ⥤ D × D` is a fibration iff its opposite is iff every tight arrow has a companion and a conjoint. The module docstring lists what is "not prototyped" (the category of loose arrows, the loose bicategory, Layer 1, extensions, the examples) without saying which headline theorems cannot be stated at the pins and what each lacks.

Once the class of R01 exists, the equivalence is statable with definitions that have real bodies on native carriers: the structure `LooseArrow D` of 0.2 with its `Category` instance (its laws are the unit and associativity fields), the functor `srcTgt`, and Mathlib's `Functor.IsFibered` (`Mathlib/CategoryTheory/FiberedCategory/Fibered.lean`). State `IsEquipment D ↔ (srcTgt D).IsFibered` and `IsEquipment D ↔ (srcTgt D).op.IsFibered`; the present theorem can stay beside them as the explicit formula. For the other headlines of the summary (`f_! ⊣ f^*` in the loose bicategory, `∐_{f,g} ⊣ (f, g)^*`, strictness of `DblCat`), either state them or say in the docstring which carrier each one lacks (for instance the `Bicategory` instance on `LooseBicat D`).

## R03 (P2) — The Tau Ceti supplier contract names three files that the pinned Tau Ceti does not contain; the biequivalences of 3.6 and 4.2 have no carrier at the pins

Under "From Tau Ceti" (README lines 897–901) the contract cites `TauCeti/CategoryTheory/Bicategory/Biequivalence.lean`, `TauCeti/CategoryTheory/Bicategory/Adjunction/Basic.lean` and `…/Adjunction/Mate.lean`. At the pin of `lake-manifest.json`, `TauCeti/CategoryTheory/Bicategory/` contains `Functor/`, `FunctorBicategory/`, `NaturalTransformation/` and `Strict/Pseudofunctor.lean` only; the string `Biequivalence` occurs nowhere in the pinned Tau Ceti or Mathlib; the only mates file in Tau Ceti is `TauCeti/CategoryTheory/Adjunction/Mates.lean`, about functors, not bicategories. The pull request's description says as much ("as they stand on current Tau Ceti `main`, which is ahead of the pin"), but a supplier contract is read at the pin.

The consequence is real for one notion: 3.6 ("an identity-on-objects biequivalence of proarrow equipments") and 4.2 ("by an identity-on-objects biequivalence that is an isomorphism on hom-categories") are stated with a biequivalence that nothing at the pins defines and no layer here defines. The smallest change: keep the line for `Strict/Pseudofunctor.lean`, which exists; for adjunctions and mates cite Mathlib's `Bicategory/Adjunction/Basic.lean` and `Adjunction/Mate.lean`, already in the Mathlib contract, and drop the two Tau Ceti lines; for biequivalence, define the notion used in 3.6 and 4.2 as a target of this roadmap (4.2 needs only the stronger and simpler notion it already describes: a pseudofunctor that is the identity on objects and an isomorphism on each hom-category), or cite the files again once the pin contains them.

## C01 — The second Check of 1.4 does not say which data of CartesianDoubleCategories 0.1 it means, and under the natural reading it is false

"The diagonal `D ⥤ D × D` has a right adjoint in `DblCat` exactly when the data of CartesianDoubleCategories 0.1 exist" (line 377). Section 0.1 of that roadmap, at its open head, defines cartesian as: both `Δ` and `! : D ⥤ 1` have right adjoints in `DblCat`. The empty double category has a right adjoint to `Δ` (the functor `∅ × ∅ ⥤ ∅`) and none to `!`. Say "exactly when the right adjoint `×` of CartesianDoubleCategories 0.1 exists", or drop the bullet: as a Check of this roadmap's 1.4 it computes nothing.

## C02 — The first half of the Check of 2.2 holds for every isomorphism

"The comparison `(f ≫ g)_! ≅ f_! ⊙ g_!` followed by its inverse is the identity cell" (line 456) cannot tell the comparison from any other globular isomorphism. One that could fail: in `RelDbl` the comparison is the equality of `fun x z => g (f x) = z` with `fun x z => ∃ y, f x = y ∧ g y = z`; or the associativity coherence for three composable arrows. The second half (agreement with the left unitor) does test something.

## C03 — "A pseudo double category on `PUnit`" needs the tight category to be discrete

In 0.5, 1.3, 3.2 and the Layer 0 examples the tight category is written `PUnit`. By the Conventions a pseudo double category is a structure on a type carrying `[Category D]`; Mathlib puts no `Category` instance on `PUnit`, and with a one-object category that has non-identity endomorphisms the sentence "a monoidal category `C` is the same as a pseudo double category on `PUnit`" (line 240) fails. Write `Discrete PUnit` (as Shulman's "`D₀` is the terminal category" after Definition 2.1).

## C04 — `IsFibered.of_exists_isCartesian'` is not a declaration of the pinned Mathlib

It is cited in the *Needs* line of 3.2 and in the Mathlib contract. In `Mathlib/CategoryTheory/FiberedCategory/Fibered.lean` at the pin the name occurs only in the module docstring; the declared constructor is `Functor.IsFibered.of_exists_isStronglyCartesian`, which is also the one 3.2 wants, since 3.1 produces strongly cartesian cells.

## C05 — The description leaves out the three open roadmaps the README links to, and misdescribes 0.5

The README's summary and its "Downstream consumers" link to `../CartesianDoubleCategories/`, `../DoubleCategoriesOfRelations/` and `../DoubleCategoricalQuantification/`, and 1.4, 3.4 and 3.6 cite sections of the first. None is on main: they are the open pull requests #3573, #3575 and #3577, and the links are dead until those merge. The description names only #2269 and #2270. Add a sentence naming the three and saying that this roadmap is their supplier and merges first. Also, "asks for a comparison functor from the strict double categories of that roadmap" should read "constructs" (0.5 builds the comparison here and the contract says it "adds nothing to that roadmap's definitions").

## N01 — Three locators

The equivalence criteria of 1.4 and 3.5 carry no locator: they are [Sh, Theorem 7.8] and the statement that follows it (with Propositions 7.5 and 7.7). In 2.5, "the paragraph before Proposition 6.8" is the paragraph after Example 6.4 (equations (6.5)–(6.7) lie between). In 1.4, adjunctions with both functors pseudo are [GP04, §4.1 and Theorem 4.3]; §3 is the colax/lax case.

## N02 — Proposed names in code font

About forty names in backticks (`LooseArrow`, `LooseBicat`, `DblCat`, `HasCompanions`, `Extension`, `restrict`, `RelDbl`, `PseudoDoubleCategory.ofInternal`, …) are declared nowhere, so a reader cannot tell a proposal from a declaration. Say once that they are proposed names, or write them in prose.

## N03 — `(D × D)ᵒᵖ ⥤ Cat` in 3.4

A Mathlib `Pseudofunctor` has a bicategory as its source: `LocallyDiscrete (D × D)ᵒᵖ`, as 2.2 already writes for `LocallyDiscrete D`.

## N04 — Dated narrative in the Conventions and the Mathlib contract

"the Lean Zulip thread … (December 2025 – January 2026)" and "it produced no pull request" describe a moment, not the mathematics; "Mathlib has no double categories" at the pin says what is needed.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Lean theorem `nonempty_restriction_of_companion_of_conjoint` | `Discrete PUnit`, `Cell = Bool`, all operations `false` | Companion, conjoint exist; `lift_vcomp` at `true` gives `false = true`; negation elaborates | false | R01 |
| 0.1 Checks | bicategory identities | `λ_{U} = ρ_{U}`; `U_f ⊙ U_f` to `U_f` by unitor naturality at `α = U_f` | true | none |
| 0.2 `D₁`, fiber of `srcTgt` | terminal double category; Mathlib `Fiber p S = {a // p.obj a = S}` | `D₁` terminal; fiber over `(a, b)` has objects `m : a ⇸ b`, maps globular cells | true | none |
| 0.3 loose bicategory, flatness | commutative squares of `C`; `RelDbl` | globular cell `m ⇒ n` exists iff `m = n`; `Cell` is a `Prop` so flat | true | none |
| 0.4 duals | boundary of `Cell m n f g` in each dual | tight op: `(n, m, f.op, g.op)`; loose op: `(m, n, g, f)`; Mathlib `Bᵒᵖ` reverses 1-cells only | true | none |
| 0.5 monoidal case | tight category a nontrivial monoid on one object | cells with frames `(f, g)`, `f ≠ 𝟙`, are not morphisms of a monoidal category | needs `Discrete PUnit` | C03 |
| 1.3 `DblCatLax` on one object | tight transformation with identity tight part | cells `F m ⇒ G m`, natural, compatible with `mapComp`, `mapUnit`: monoidal transformations ([Sh, Remark 6.18]) | true | none |
| 1.4 unpacked adjunction, equivalence | spans, `L ⊣ R` with `L` preserving pullbacks; [GP04, §§3.1, 4.1], [Sh, Thm 7.8] | both functors pseudo; unit, counit tight transformations | true | N01 |
| 1.4 Check on `Δ` | empty double category | `Δ` has a right adjoint, `!` has none | ambiguous | C01 |
| 2.1 companion, conjoint (README and Lean) | frames of each composite; commutative squares | `vcomp unit counit`: frames `(f, f)`; `hcomp unit counit : U_a ⊙ f_! → f_! ⊙ U_b`; conjoint in squares: `f^* f = 1`, `f f^* = 1` | true; Lean fields match README | none |
| 2.2 functoriality | [Sh, Prop 4.16] at its locator | pseudofunctor `D₀ → D`, identity on objects, stated without proof | true | C02 |
| 2.3 `f_! ⊣ f^*` | types of unit and counit | `hcomp unit_! unit^* : U_a ⊙ U_a → f_! ⊙ f^*`; `hcomp counit^* counit_! : f^* ⊙ f_! → U_b ⊙ U_b`; [Sh, Prop 5.3] | true | none |
| 2.4 sliding | endpoints of all four forms; [Sh, Prop 5.5, Prop C.3] | `m ⊙ g_!`, `f_! ⊙ n : a ⇸ d`; `f^* ⊙ m`, `n ⊙ g^* : c ⇸ b`; mate `n' ⊙ f^* ⇒ g^* ⊙ m' : d ⇸ a` | true | none |
| 2.5 normal lax functors | lax axioms; terminal → monoid `A ≇ I` | `(1 ⊙ mapUnit) ; mapComp = ρ ; F(ρ⁻¹)` invertible gives second axiom; companion of `𝟙` in a monoidal category is `≅ I` | true | N01 |
| 3.1 Checks | arbitrary pseudo double category | lift of `θ` through counit is `hcomp (U_h ; unit) θ` with unitors; unique by companion axioms | true | none |
| 3.2 main theorem | [Sh, Thm 4.1, Def 4.8]; squares of `C`; `Dᵗᵒᵖ` | restriction `f_! ⊙ n ⊙ g^* : a ⇸ b`, extension `f^* ⊙ m ⊙ g_! : c ⇸ d`; squares: equipment iff groupoid | true | R02 (Lean), C04 |
| 3.3 calculus | `RelDbl`, `SpanDbl`; [Sh, Cor 4.13], [La22, Def 2.4], [HN, Def 3.1.3] | Rel: kernel `f x = f x'`, cokernel `y = y' ∧ y ∈ range f`; Span: kernel pair, cokernel `b ← a → b` | true | none |
| 3.4 adjunction, Beck–Chevalley map | `RelDbl`; pullback square in spans | `∐ R = ∃ x y, f x = z ∧ g y = w ∧ R x y`; `f^* ⊙ h_! = (x' ← a' → a)`, `u_! ⊙ p^* = x' ×_x a` | true | N03 |
| 3.5 equivalence criterion | squares of the contractible groupoid on `{a, a'}` with only unit loose arrows; one-object monoid with cells `f = g` versus all | first: equivalence in `DblCat`, `D(a, a') = ∅`, `E(a, a') ≠ ∅`; second: local equivalences, `F₁` not full | true, both failures confirmed | N01 |
| 3.6 proarrow equipments | [Sh, Def C.1, Props C.2, C.3]; [Wo, Axioms 1–3]; `RelDbl`, profunctors | `K(f, g) = (f_! ⇒ g_!)`; Rel: cell `= → =` over `(f, g)` iff `f = g` | true | R03 (biequivalence) |
| 4.1 `RelDbl` | companion, conjoint, `RelCat` at the pin | `f_! = (f x = y)`, `f^* = (f x = y)` swapped; `RelCat.graphFunctor` exists | true | none |
| 4.2 `SpanDbl` | `PUnit ← Bool → PUnit`; projections span; [Sh, Ex 2.4, 5.6(ii), 6.4, 6.20] | four endomorphisms; one; `SpanBicat`, `πₗ`, `πᵣ`, `compLift`, `isLimitCompPullbackCone` exist at the pin | true | R03 (biequivalence) |
| 4.3, 4.4 | `X ⊔ Y`, `Y ⊔ Z` cospans; monoid `ℕ` | pushout `X ⊔ Y ⊔ Z`; endomorphisms of `Profunctor.id` = centre | true | none |
| Layer 4 example `SpanDbl (Type u) ⥤ RelDbl` | image of a composite span; graph span of `R ⊙ S` | images compose (pseudo); `G R ⊙ G S → G (R ⊙ S)` not invertible (lax right adjoint) | true | none |

- Downstream use: characterization of equipments (README 3.2; taken from the summary and from CartesianDoubleCategories 0.1), 5 clauses: pseudo double category → 0.1; `D₁`, `srcTgt` → 0.2; fibration → Mathlib `Functor.IsFibered`; opfibration → `IsFibered` of the opposite functor (Mathlib has no opfibration class at the pin); companions and conjoints → 2.1. In Lean: not writable over `PseudoDoubleCategoryStruct`, which has no laws, so `LooseArrow D` has no `Category` instance (R01, R02).
- Downstream use: `∐_{f,g} ⊣ (f, g)^*` (README 3.4; taken from DoubleCategoricalQuantification's *Needs* lines), 4 clauses: equipment → 3.2; `D(a, b)` → 0.3; the two functors → 3.4 with 3.2's formulas; adjunction → Mathlib `CategoryTheory.Adjunction`. In Lean: absent, not named in the docstring (R02).
- Downstream use: `DblCat` is a strict 2-category with finite products (README 1.3; taken from CartesianDoubleCategories 0.1), 4 clauses: functors → 1.1; transformations → 1.2; `Bicategory.Strict` → Mathlib; products → 0.4 and 1.3.
- Source locators checked against the text: 24 in [Sh] (arXiv v2), 3 in [GP04], 2 in [GP99], 1 each in [Wo], [HN], [La22], [La26], [Ni].
- Library declarations opened at the pin: 21 in Mathlib (`Bicategory/Span/Basic.lean`, `Bicategory/Opposites.lean`, `Bicategory/SingleObj.lean`, `Bicategory/Adjunction/Basic.lean`, `Mate.lean`, `Bicategory/Functor/Pseudofunctor.lean`, `FiberedCategory/Fibered.lean`, `Fiber.lean`, `Cocartesian.lean`, `Profunctor/Basic.lean`, `Comp.lean`, `Bicategory.lean`, `Category/RelCat.lean`); 4 Tau Ceti files looked for, 1 found.
- Cross-roadmap citations resolved: MatesDoubleCategories M1.1 (main); CartesianDoubleCategories 0.1, 2.3, Layer 3 (open head); the citations of this roadmap by DoubleCategoriesOfRelations and DoubleCategoricalQuantification read against sections 0.3–4.2.
- Dependency check: `depcheck: 2 roadmaps, 0 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/Equipments/Suggested.lean`: one warning, the `sorry` at line 132. `#check @name` types of the seven declarations compared with the README: both instance binders present in each; no change. One-tactic probe: not applicable, the only sorried theorem is false.
- Overlap check: read CartesianDoubleCategories, DoubleCategoriesOfRelations, DoubleCategoricalQuantification, BicategoriesOfRelations, MatesDoubleCategories; nothing shared (each of the first three names Equipments as owner of pseudo double categories, companions, restriction and the four example double categories; MatesDoubleCategories owns strict double categories, consumed in 0.5).
- Source independence: 13 passages compared with 6 sources, none shared beyond what the mathematics forces (the three conditions of the main theorem); largest share Sh, 27 of 37 locators; contents compared with Sh: independent (Layer 1 draws on Sh §6–7, Layers 2–3 on Sh §4–5 and Appendix C, Layer 0 on §2; the order differs and each layer mixes sections).
- Research link: Layers 2–3 are Theorem 4.1 and Appendix C of Shulman (2008) with Wood's proarrow equipments (1982); they are prerequisites of the double categories of relations of Lambert (2022) and Hoshino–Nasu (2025); rests on the README's references and the texts read.

## Not verifiable

- The numbering of the Theory and Applications of Categories version of [Sh] (the README's four "In the Theory and Applications of Categories version …" notes): the journal's host is not one the sources service reads from; the arXiv v2 numbering the README uses was verified.
- The Zulip thread named in the Conventions and the sentence "it produced no pull request": not a source that can be read here.
- Whether the three Tau Ceti files of R03 exist on a later Tau Ceti: only the pin was read.
- Whether the description's "does not overlap #2269 or #2270" holds: those pull requests' files were not among those given; ownership was checked against the five roadmaps of the overlap line only.

Automatic checks set aside as false positives: the signature comparison's report that six declarations lost the section binders `[Category D]` and `[PseudoDoubleCategoryStruct D]`; each elaborated type carries both.

## Source issues

- **Misprint** in Sh at Definition 2.1: the source says the right frame of a composite `M ⊙ N` is that of `M`; it should be that of `N`; affects nothing.

## For the human reviewers

- Licence: [La26] (arXiv:2608.00913v2), cited once for 3.4, is a preprint with no journal reference in the README; no target depends on it alone.
- Not tested: the published (journal) numbering of [Sh] was not read; wording and arrangement were compared with the arXiv v2 text.
