# Review of BicategoriesOfRelations (pull request #3574 at 9d4da31)

**Verdict:** needs changes

**Summary.** Changes are needed. The README's mathematics survived the adversarial pass (every law, Check and convention was recomputed, most of them in relations between types and in the meet-semilattice model), but the Lean class `CartesianBicategory` omits the counit laws and the other axioms of 1.1, and five of the sorried theorems are false of the class as declared; the Tau Ceti biequivalence the README builds on does not exist at the pin; the Beck–Chevalley equality for `Subobject.exists` has a second owner in an open roadmap; and one statable headline is missing from `Suggested.lean`. There are three small corrections and four format notes. The Carboni–Walters paper could not be read, so its item numbers and the comparison of wording and arrangement are left to the human reviewers.

## R01 (P1) — Five theorems of `Suggested.lean` are false for the class `CartesianBicategory` as it is declared there

The acceptance test would ask an implementer to prove statements that have a counter-model. The class lists the tensor, associator and symmetry naturality, the adjunctions, coassociativity and the two lax cells, and leaves out (as its module docstring says) the counit laws, cocommutativity, unitor naturality, the coherence isomorphisms and the diagonal–tensor compatibility of README 1.1. The theorems after it need them.

Counter-model: one object, 1-cells the propositions ordered by implication, composition `∧`, identity `True`, and the *constant* tensor `r ⊗ s := True`, with `Δ = Δ^* = t = t^*` and every structural equivalence `True`. Every field of the class holds, and so does `IsBicategoryOfRelations` (both sides of the Frobenius law are `True`). There `localMeet r s = True` and `conv r = True` for all `r`, `s`, so:

- `le_localMeet_iff` at `r = s = False`, `u = True`: left side true, right side false;
- `modular_law` at `r = t = True`, `s = False`: `True ≤ False`;
- `conv_conv` at `r = False`: `True ≅ False`;
- `untranspose_transpose` at `r = False`: `True ≅ False`;
- `diag_tensor_le` at `r = False`: `True ≤ False`.

I built this instance against the file at this head and proved the negations of the first three in Lean with no `sorry` (axioms `propext`, `Classical.choice`, `Quot.sound`); the last two are the same computation by hand. `le_localTop`, `codiag_diag_le` and `nonempty_adjunction_iff` do follow from the fields present.

The smallest repair: add the missing fields to the class, so that it is the structure of 1.1 — naturality of both unitors, the pentagon, triangle and hexagon isomorphisms, the two counit laws, cocommutativity, and `Δ_{X ⊗ Y} ≅ (Δ_X ⊗ Δ_Y) ≫ m`. All are `≅` between composites of fields already present, so they are real bodies on existing carriers.

## R02 (P1) — The Tau Ceti biequivalence that 0.4, 2.2 and 5.2 rest on does not exist at the pinned Tau Ceti, and no roadmap owns it

An implementer of 0.4 is told to construct a `Bicategory.Biequivalence` "of Tau Ceti" and finds no such declaration. At the pinned Tau Ceti (`2fd255d`) there is no file `TauCeti/CategoryTheory/Bicategory/Biequivalence.lean` (the directory holds `Functor`, `FunctorBicategory`, `NaturalTransformation`, `Strict`), and a search of the pinned Tau Ceti and Mathlib for `Biequivalence` returns nothing. No roadmap on main or in an open pull request defines biequivalences as a target; Equipments and DoubleCategoriesOfRelations cite the same absent file. The pull-request description says the contracts follow a newer Tau Ceti than the pin; the roadmap is read against the pin.

0.4 already defines a biequivalence of locally thin bicategories in elementary form, and 2.2 and 5.2 use only that form. The smallest change: drop `Bicategory.Biequivalence` from the `*Needs:*` line of 0.4 and from "From Tau Ceti", and either delete the sentence "Construct from this data a `Bicategory.Biequivalence` of Tau Ceti" or make the general notion a target of 0.4 with its definition stated. The other two Tau Ceti contracts are fine at the pin (`TauCeti/CategoryTheory/Thin.lean`; `Subobject.factors_iff_existsUnique` in `TauCeti/CategoryTheory/Subobject/FactorThru.lean`).

## R03 (P2) — The Beck–Chevalley equality for `Subobject.exists` in a regular category is a target here (4.1) and in LogicFibrations (5.3)

Two roadmaps would each have the same lemma implemented. 4.1 says "Prove the Beck–Chevalley property of direct images in `E`" and the supplier contracts list it as a Tau Ceti target of 4.1. The open roadmap LogicFibrations (pull request #3576), `TauCetiRoadmap/LogicFibrations/README.md` §5.3, API, states the same identity, `(Subobject.pullback u).obj ((Subobject.exists s).obj A) = (Subobject.exists r).obj ((Subobject.pullback v).obj A)` for a pullback square in a regular category, as its own result, and cites this roadmap nowhere. Neither is in the merge order relative to the other. (§5.3 also needs `Type u` to be regular, which 4.4 proves here.)

One owner is needed. Since DoubleCategoriesOfRelations already cites 4.1 for the equality, the natural choice is that this roadmap keeps it: say so in "Scope and ownership" (one sentence naming the equality and `Regular (Type u)` as owned here), and LogicFibrations 5.3 cites 4.1 and 4.4. If the author prefers the other direction, 4.1 cites LogicFibrations 5.3 and the supply order follows.

## R04 (P2) — The headline "the maps of `Rel(E)` are exactly the graphs" is statable with the definitions already in `Suggested.lean` and is absent; the docstring does not say which headlines are not stated

The fourth headline of the Summary is represented in the Lean file only by associativity, a unit law and two facts about graphs. With `RelHom`, `RelHom.comp` and `RelHom.graph` as declared, the classification elaborates at the pins (only the `sorry` warning):

```lean
theorem isMap_iff_exists_graph {E : Type u} [Category.{v} E] [Regular E] {X Y : E}
    (r : RelHom X Y) :
    (∃ s : RelHom Y X, RelHom.graph (𝟙 X) ≤ r.comp s ∧ s.comp r ≤ RelHom.graph (𝟙 Y)) ↔
      ∃ f : X ⟶ Y, r = RelHom.graph f :=
  sorry
```

Add it (or the author's form of it). The module docstring should also name the headlines that are not stated and the carrier each lacks: finite products in `Map(B)` (the category of maps, a quotient category, is a README target), "`Rel(E)` is a bicategory of relations" (needs the bicategory instance on `Rel(E)`), and the characterisation theorem of 5.2 (needs both, and biequivalences). At present it says only that the file "is not exhaustive".

## C01 — The description says the roadmap "depends only on Mathlib's bicategories and regular categories", but the README has a "From Tau Ceti" contract

The README's supplier contracts name three Tau Ceti files, one of which is absent at the pin (R02). The sentence would be right as: "It depends on Mathlib's bicategories and regular categories and on Tau Ceti's `CategoryTheory/Thin.lean` and `CategoryTheory/Subobject/FactorThru.lean`", adjusted to whatever R02 leaves.

## C02 — The closing `example` of `Suggested.lean` is Mathlib's `Types.subobjectEquivSet` applied to `X × Y`

It holds by the library term itself, so it tests nothing about the roadmap's definitions, and it is about `Subobject (X × Y)` with the type-theoretic product while `RelHom X Y` is `Subobject (X ⨯ Y)`. If a sanity check of 4.4 is wanted, state the comparison it stands for (`RelHom X Y ≃o SetRel X Y` for types, through the product comparison); otherwise the README's 4.4 already carries it.

## C03 — "they are the subject of a separate roadmap" (Scope and ownership, on cartesian bicategories that are not locally thin) names a roadmap that does not exist

No roadmap on main or in an open pull request plans general cartesian bicategories; CartesianDoubleCategories lists them as outside its scope too. Say that they are outside this roadmap and not yet planned, rather than owned elsewhere.

## N01 — Five theorems conclude `Nonempty (_ ≅ _)` under names without `nonempty_`

`cup_cap_zigzag`, `conv_conv`, `conv_comp`, `untranspose_transpose`, `conv_iso_rightAdjoint`. In a locally thin bicategory the isomorphism is a proposition, as the Conventions explain, so the form is right; the names would be `nonempty_*`, or each could be stated as the two inequalities.

## N02 — `MapCat B` and `MapCat.mk` (0.3, 1.3) are in code font but declared nowhere

A reader searching `Suggested.lean` finds nothing. Write them as proposed names in prose.

## N03 — The links to `../DoubleCategoriesOfRelations/README.md` and `../DoubleCategoricalQuantification/README.md` point at folders that are not on main

They resolve only once those pull requests merge; naming the two roadmaps without a link is safe in either order.

## N04 — [Gran] is cited in 4.1 without a locator

Two that I checked in arXiv:2004.08964v1: Theorem 2.3 (associativity of composition of relations in a regular category) for 4.1, and Lemma 3.1 (monomorphisms and regular epimorphisms through `f° ∘ f` and `f ∘ f°`) for the last API bullet of 4.2.

## Questions for the author

- 1.2–1.4, 4.1–4.3, 5.1 and 5.2 cite [CW] by section only, and 5.2 is the roadmap's main theorem. Can each carry the item number (definition of functional completeness, the characterisation theorem, the theorem characterising cartesian structures)? I could not read the paper, so I cannot supply or check them.
- On the question in the description (is `Δ_{X ⊗ Y} ≅ (Δ_X ⊗ Δ_Y) ≫ m` derivable?): I checked that it suffices, with items 1, 2 and 4, for `X ⊗ Y` to be the product in `Map(B)` and for `t_I ≅ 𝟙_I`, and that it is derivable in one-object commutative models; I did not settle independence in general. Keeping it as an axiom is safe.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 0.2 adjunction as two inequalities; Galois connections | general; `LocallyDiscrete C` | `r≫f ≤ s ⇒ r ≤ r f f^* ≤ s f^*`; converse via counit; in `LocallyDiscrete` map ⇔ iso | true | none |
| 0.3 category of maps | `LocallyDiscrete C` | iso classes trivial, maps = isos, so core of `C` | true | N02 |
| 0.4 homomorphisms, biequivalence | pin search | `Biequivalence` absent in Tau Ceti and Mathlib at pins | supplier missing | R02 |
| 1.1 definition | meet-semilattice model; constant-tensor model | README axioms: `r ≤ r⊓r`, `r ≤ ⊤` hold; Lean class also admits `r⊗s := ⊤` | README sound; Lean class too weak | R01 |
| 1.1 `t_I ≅ 𝟙_I` follows | general | `Δ_I ρ t_I ≅ 𝟙`, End(I) commutative, so `t_I` invertible; lax cell at its inverse gives `𝟙 ≤ t_I`, at `r` gives `r ≤ 𝟙` | true | none |
| 1.2 local meets | general; Unit/Bool | `Δ(r⊗s)p ≤ Δ(r⊗t)ρ ≅ r`; `u ≤ uΔΔ^* ≤ Δ(r⊗s)Δ^*`; `r(s∧t)=∅`, `(rs)∧(rt)=⊤` for non-map `r` | true | none |
| 1.3 maps and products | semilattice; general | `⟨f,g⟩p ≅ Δ(f⊗t)ρ ≅ f`; uniqueness uses `Δ_{X⊗Y}(p⊗q) ≅ 𝟙` from compatibility; `Δ(r⊗s)p = r⊓s` | true | none |
| 1.4 characterisation, uniqueness | one-object monoid; CKWW §1.1 | forces `1` top and `ab` a meet (End(I): `r∧s ≅ rs`); CKWW recalls the same three conditions | true | none |
| 2.1 Frobenius, automatic half | general; Bool | `Δ^*(Δ(1⊗Δ)) ≤ (Δ⊗1)α` by adjunction, then mate; both sides `a=b=c=d` in types | `≤` direction as stated | none |
| 2.2 bicategories of relations | sub-bicategory of infinite-or-singleton types | contains `Unit`, closed under `×`; two-element subset of ℕ has no tabulation | true | none |
| 2.3 zigzag | general; types | with Frobenius LHS `≅ q^*Δ^*Δp ≅ 𝟙`; without, `≥ 𝟙`; `η` = pairs `(x,x)` | true | none |
| 2.4 involution | types; semilattice | formula gives `y r° x ⇔ x r y`; semilattice `r° = r`; Lean `conv` matches | true | R01 (Lean) |
| 2.5 transpose | `Y = I`; types | `r̂ ≅ ρ ≫ r`; round trip is `r ≫` second zigzag; `(r≫v)̂ ≅ (𝟙⊗v°)≫r̂` by sliding | true | R01 (Lean) |
| 3.1 maps | types; semilattice | total ⇔ `t ≤ r t` (modular law with `⊤`); semilattice: only map `⊤`, all single-valued | true | none |
| 3.2 modular law, sliding | Bool, `r=s=⊤`, `t=𝟙`; `s=𝟙` | LHS `𝟙`, RHS `⊤` (strict); `s=𝟙`: `r∧t` both sides; sliding LHS ⊆ RHS in types | true | R01 (Lean) |
| 3.3 allegory laws, unit | general | greatest element `u_X u_Y°`: `r u_Y ≤ u_X u_X° r u_Y ≤ u_X` | true | none |
| 4.1 composition, Beck–Chevalley | ℕ; semilattice `P` | `{(0,1)}≫{(1,2)}={(0,2)}`, reverse `∅`; in `P`, `r≫s = r⊓s` | true | R03 |
| 4.2 graphs and maps | Gran Lemma 3.1; the statement of R04 | mono ⇔ `graph f ≫ (graph f)† = 𝟙`; classification elaborates | true | R04 |
| 4.4 relations between types | Bool, Unit | `⊤` total ⇔ `Y` nonempty or `X` empty; `Δ^*Δ` misses `(true,false)` | true | C02 |
| 5.1 tabulations | types | subtype inclusion: `i i° = 𝟙`, `i° t` = the subset; factor ⇔ `t_Z ≤ f r` | true | none |
| 5.2 characterisation | `B = Rel(E)` | tabulation = graph of a representing mono; not statable in Lean without `Rel(E)` and `Map(B)` | true | R04 |
| Lean `le_localTop`, `codiag_diag_le`, `nonempty_adjunction_iff` | fields of the class only | `r ≤ r t t^* ≤ t_X t_Y^*`; coassociativity + adjunctions | provable from the class | none |
| Lean `le_localMeet_iff`, `modular_law`, `conv_conv` | constant-tensor model, in Lean | negations proved, no `sorry` | false | R01 |

- Downstream use: "the loose bicategory of a double category of relations is a bicategory of relations" (DoubleCategoriesOfRelations 1.1), 4 clauses: locally thin → 0.1; cartesian structure → 1.1; discrete objects → 2.1; the class → 2.2 (`IsBicategoryOfRelations`, sound once R01 is repaired).
- Downstream use: characterisation of `Rel(E)` (5.2), 5 clauses: functional completeness → 5.1; `Map(B)` → 0.3; `Rel(E)` → 4.1–4.3; regular category → Mathlib `Regular`; biequivalence → 0.4 elementary form (the Tau Ceti notion: R02).
- Source locators checked against the text: 3 (Gran Theorem 2.3, Lemma 3.1; CKWW §1.1); 16 [CW] and 2 [FS] reference lines not checkable.
- Library declarations opened at the pins: `Regular`, `exists_inf_pullback_eq_exists_inf`, `frobeniusMorphism`, `hasStrongEpiMonoFactorisations` (`RegularCategory/Basic.lean`); `Subobject.exists`, `existsPullbackAdj`, `exists_comp` (`Subobject/Basic.lean`); `pullback_top`; `Types.subobjectEquivSet`; `Bicategory.Adjunction`, `Equivalence`, `IsLeftAdjoint`, `rightAdjoint`, `Adjunction.ofIsLeftAdjoint`; `FreeBicategory.locally_thin`; `RelCat`, `graphFunctor`, `opEquivalence`; Tau Ceti `Thin.lean`, `Subobject.factors_iff_existsUnique`. No `Regular` instance and no Beck–Chevalley equality for `Subobject.exists` at the Mathlib pin, as the README says.
- Cross-roadmap citations resolved: the roadmap cites no roadmap as supplier; the two consumers named exist as open pull requests and cite sections 0.1–5.1 that exist here.
- Dependency check: `depcheck: 22 roadmaps, 96 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with 18 `sorry` warnings and nothing else; single `import Mathlib`, no `set_option`, no sorried data. Every elaborated signature keeps its instance binders (`IsLocallyThin`, `CartesianBicategory`, `IsBicategoryOfRelations`, `Regular`).
- One-tactic probe (`rfl`, `simp`, `infer_instance`) on all 18 sorried theorems: none closes.
- Overlap check: read DoubleCategoriesOfRelations, DoubleCategoricalQuantification, LogicFibrations, Equipments, CartesianDoubleCategories, MatesDoubleCategories, GeometricRepresentationCategories; shared: Beck–Chevalley for `Subobject.exists` (this roadmap 4.1 and LogicFibrations 5.3, owner to be settled, R03); the modular laws for loose arrows are DoubleCategoriesOfRelations 1.3, derived from 3.2 here (owner of the bicategorical law: this roadmap); nothing shared with the two on main.
- Source independence: 5 passages compared with 2 sources (Gran, CKWW), none shared; largest share CW, 16 of 19 reference lines; contents of CW not readable, so wording and arrangement were not compared with it.
- Research link: the headline is the Carboni–Walters (1987) characterisation of relations in a regular category, with the allegory laws of Freyd–Scedrov (1990); it is the prerequisite of double categories of relations (Lambert 2022, as cited by DoubleCategoriesOfRelations). Rests on the README and that roadmap's README.

## Not verifiable

- [CW] Carboni–Walters 1987: the DOI resolves only to a paywalled page; Definition 2.1, Theorem 2.4, Lemma 2.5 and the §1, §2, §3 citations (all sampled targets of Layers 1–3 and 5) were checked as mathematics, not against the text.
- [FS] Freyd–Scedrov 1990, Chapter 2: no legal copy found; the allegory axioms and the definition of a unit in 3.3 were checked as mathematics only.

Automatic checks set aside as false positives: the lead that 29 declarations lost a section binder (each elaborated type shows its instance binders; the scanner compares the source spelling `[Bicategory.{w, v} B]` with the printed one).

## Source issues

- none

## For the human reviewers

- Not tested: Carboni–Walters, the source of 16 of 19 reference lines, could not be read; wording and arrangement were not compared with it. The README's reference entry itself assigns §1 to Layer 1, §2 to Layers 2–3, §3 to Layers 4–5.
- Licence: [CW] is behind a publisher paywall and [FS] is a book with no open copy; both are cited by locator only.
