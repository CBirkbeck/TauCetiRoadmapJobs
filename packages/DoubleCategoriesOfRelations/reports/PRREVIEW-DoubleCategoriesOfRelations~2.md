# Review of DoubleCategoriesOfRelations (pull request #3575 at 56b137e)

**Verdict:** needs changes

**Summary.** Changes are needed: three findings, each repaired by a sentence or a few lines. The first target of 4.3 states an adjunction between two functors whose types do not allow one; 1.6 asks for a second proof of a theorem that CartesianDoubleCategories 4.3 states for every cartesian equipment; and the power-object form of 4.3, which the Lean file calls not statable, is statable with a five-line definition. All five findings of the previous review are repaired. There are two small corrections and two format notes, none blocking; three facts are left for the human reviewers.

## R01 (P2) — The first target of 4.3 makes an endofunctor of `D₀` right adjoint to a functor out of `D₀`

An implementer cannot prove the bullet as written, because it is not well typed. In 4.3 (lines 898–900): "`a ↦ P a` with `f ↦ χ_{∈_a ⊙ f_!}` for `f : a ⟶ b` is a functor on the tight category, right adjoint to the functor `f ↦ f_!` from `D₀` to the category of objects and loose arrows modulo isomorphism". Write `L` for that category and `J : D₀ ⥤ L` for `f ↦ f_!`. A right adjoint of `J` is a functor `L ⥤ D₀`; the functor described is `D₀ ⥤ D₀`. What the definition of powers gives is the bijection `D₀(x, P a) ≅ L(x, a)`, `χ ↦ χ_! ⊙ ∈_a`, natural in `x`, so the right adjoint is `P` with the action `R ↦ χ_{∈_a ⊙ R} : P a ⟶ P b` on a loose arrow `R : a ⇸ b`; in `RelDbl` this is `S ↦ {y | ∃ x ∈ S, R x y}`. The functor of the bullet is the composite `J ⋙ P`.

The smallest change: "`a ↦ P a` with `R ↦ χ_{∈_a ⊙ R}` for `R : a ⇸ b` is a functor from the category of objects and loose arrows modulo isomorphism to `D₀`, right adjoint to `f ↦ f_!`; composed with `f ↦ f_!` it gives the covariant functor `f ↦ χ_{∈_a ⊙ f_!}` on `D₀`". The contravariant functor of the same bullet is then its value on `f^*` and needs no change.

## R02 (P2) — 1.6 asks for a proof of a theorem that CartesianDoubleCategories 4.3 already states, without citing it

Two roadmaps would own the same theorem. 1.6 (lines 421–424) says: for a tight arrow `f` "prove … that it is a comonoid homomorphism: `f_! ⊙ (Δ_b)_! ≅ (Δ_a)_! ⊙ (f_! × f_!)` … and `f_! ⊙ (!_b)_! ≅ (!_a)_!`". CartesianDoubleCategories 4.3, at the head of its open pull request, defines a comonoid homomorphism by the invertibility of exactly these two canonical cells and has the theorem "In a cartesian equipment every companion `f_!` is a comonoid homomorphism", with its proof from 4.2 and 1.1 there. The *Needs* line of 1.6 names no section of CartesianDoubleCategories, and the supplier contract lists its Layer 4 only for 4.1 and 4.2, "consumed in 1.1".

The smallest change, as 2.1, 2.2 and 2.4 now do for tabulators: say that `f_!` is a comonoid homomorphism by CartesianDoubleCategories 4.3, add 4.3 to the *Needs* line of 1.6 and to the contract, and keep as targets of 1.6 what is specific here: the converse through BicategoriesOfRelations 3.1, the functor to `Map(LooseBicat D)` and its faithfulness.

## R03 (P2) — The power-object form of 4.3 is statable at the pins, and the Lean file says it is not

The module docstring of `Suggested.lean` (lines 49–50) lists "README 4.3, powers correspond to power objects of the tight category" among the headline theorems not stated, with the reason "power objects in a category". The missing carrier is a predicate on Mathlib's `Subobject`, which 4.3 itself defines in one sentence and the Mathlib contract says 4.3 defines. Added to a copy of the file, the following elaborates with `sorry` as its only warning:

```lean
def HasPowerObjects (C : Type u) [Category.{v} C] [HasFiniteProducts C] [HasPullbacks C] : Prop :=
  ∀ a : C, ∃ (P : C) (mem : Subobject (P ⨯ a)), ∀ {x : C} (R : Subobject (x ⨯ a)),
    ∃! χ : x ⟶ P, (Subobject.pullback (prod.map χ (𝟙 a))).obj mem = R

theorem hasPowers_iff_hasPowerObjects [IsDoubleCategoryOfRelations D]
    [HasSubobjectComprehension D] [HasPullbacks D] : HasPowers D ↔ HasPowerObjects D :=
  sorry
```

The smallest change: state it (the `[HasPullbacks D]` binder is needed for `Subobject.pullback`, as in the theorem on division) and remove the bullet from the docstring. The other five entries of that list are right: each needs a functor between double categories, the loose bicategory, or the double category `Rel(E)` as data.

## C01 — `companion`, `conjoint` and `prodLoose` are chosen by `Nonempty.some`, where the supplier's file takes the data as arguments

`Suggested.lean` lines 240–245 and 306–308 pick a companion, a conjoint and a product of loose arrows out of an existence statement, and every later definition (`IsDiscrete`, `localProd`, `reverse`) is built on the choice. No statement is affected: companions, conjoints and products are unique up to invertible globular cells, and every theorem of the file is stated up to `LooseIso` or `LooseLE`. But the `Suggested.lean` of CartesianDoubleCategories passes `Companion` and `Conjoint` structures explicitly (its `Tabulator.IsStrong`, `IsInclusion`), so the two files state strong tabulators in two shapes. A sentence in the module docstring saying that the choice is harmless because the statements are invariant under isomorphism, or the same explicit arguments as the supplier, would settle it.

## C02 — Two Carboni–Walters item numbers are not among those the reference entry says they come from

The entry for [CW] says "Item numbers are those cited by [La22] and [La26]". For six of the eight this holds: Theorem 1.6, Theorem 2.4, Lemma 2.5, Remark 2.9(ii) and Theorem 3.5 are given in [La22], Definition 2.1 in [La26]. "[CW, Definition 1.2]" in the references of 1.1 and "[CW, Definition 3.1]" in 2.1 appear in neither: [La22, Definition 4.8] refers to "§3" only, and no source read here gives a "Definition 1.2". Cite "§1" and "§3", or say where the two numbers were read.

## N01 — `HasDivision` and `HasPowers` are more general in Lean than in the README

4.1 and 4.3 define division and powers for "a double category of relations `D`"; the Lean classes are on any pseudo double category and on any equipment (as [La22, Definition 11.4] has it for powers). One clause in each definition ("the definition uses only loose composition and the order") would make the two agree.

## N02 — The *Needs* line of 2.3 omits 1.5

The proof of unit-purity in 2.3 uses "`g_! ≤ f_!` (1.5)"; the line lists 2.1, 2.2 and Equipments 3.1, 3.4.

## Verified sound

Previous findings, at this head: R01 (3.4 adjunction) repaired: "`G : D ⥤ Rel(D₀)` is a normal lax double functor", with the one-loose-arrow double category as the last Check. R02 (Tau Ceti biequivalence file) repaired: "No declaration of Tau Ceti is used", and 3.5 states essential surjectivity and the equivalence on hom-categories. R03 (2.1, 2.2 against CartesianDoubleCategories) repaired: "states, and this section uses without a second proof". R04 (`relComp` block) repaired: the five declarations are gone. R05 (no headline in Lean) repaired: lawful copies of the supplier classes, 17 theorems, and a list of what is not statable (one entry wrong, R03 above). C01–C06 and N01 repaired; both questions answered in 0.3 and 3.5.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 0.1 Frobenius equation; Lean `IsDiscrete` | `RelDbl`; types of `dupSnd`, `dupFst` | Left `a=b=c=d`; right `(a,b,b)=(c,c,d)`, same; matches [La22, (3.2)] | holds | none |
| 0.1 half of Frobenius, Lean | square `Δ≫δ₁ = Δ≫δ₂` | both `x ↦ (x,x,x)`; comparison `u^*v_! ≤ h_!e^*` | holds | none |
| 1.1 loose bicategory (sampled) | item 4 in `RelDbl`; σ types | `p x y ∧ y=y'` ≤ `p x y ∧ p x y'`; `(m×n)⊙σ_!`, `σ_!⊙(n×m)` both `a×c ⇸ d×b` | holds | none |
| 1.2 reverse (sampled); Lean `reverse` | `RelDbl` through `b×1, b×(a×a), (b×a)×a, (b×b)×a, 1×a` | `y ~ x` iff `r x y`; same formula as [HN, Remark 3.1.12] | holds | none |
| 1.2 cells, Lean `nonempty_cell_reverse_iff` | `m ≤ f_! n g^*` | `m° ≤ g_! n° f^* = (f_! n g^*)°` | holds | none |
| 1.3 tight laws, Lean | `RelDbl` | both `∃x, f x=y ∧ m x z ∧ n y z` | holds | none |
| 1.3 general laws, Check | `X` two points, `Y,Z` one, `r,s` top, `t` one point | first: 1 pair ≤ 2 pairs; second: 1 and 1 | holds | none |
| 1.4 Frobenius reciprocity (sampled), Lean | `RelDbl`; types of the chain | both `(∃x y, f x=z ∧ g y=w ∧ m x y) ∧ p z w`; `m⊙g_! : x⇸w` | holds | none |
| 1.5 `≈` | `U ≤ f_!g^*` against `g_! ≤ f_!` | `g_! ≤ f_!g^*g_! ≤ f_!`; back by `U ≤ g_!g^*` | holds | none |
| 1.6 companions (sampled) | [La22, Cor. 3.5, Rem. 3.6]; CartesianDoubleCategories 4.3 | same two isomorphisms stated there as a theorem | duplicate | R02 |
| 2.2 inclusions (sampled) | `j = ⟨l,r⟩`; setoid identity discrete→total | `j_!j^* = Δ^*`-restriction of `l_!l^* × r_!r^*`; kernel total ≠ `U` | holds | none |
| 2.3 comprehension (sampled); Lean `eq_of_cell_looseId` | setoids; `⟨𝟙,f⟩`, `⟨𝟙,g⟩` | diagonal and equivalent pairs both extend to `U_a`; `φ=𝟙`, `φ≫f=g` | holds | N02 |
| 2.4 pullbacks, BC (sampled) | `RelDbl`; CartesianDoubleCategories 3.2 | `{p // h p.1 = e p.2}`; item 2 there gives `IsPullback` | holds | none |
| 3.2 `Rel(E)` (sampled) | `f_!f^*`, `f^*f_!`, graphs | kernel pair; image of `⟨f,f⟩`; `⟨𝟙,f⟩⊙⟨𝟙,g⟩ = ⟨𝟙,f≫g⟩` | holds | none |
| 3.3 regularity (sampled), Lean | [La22, 9.1, 9.3, 9.4, 10.1]; `Regular` at the pin | three fields: finite limits, coequalizers of kernel pairs, stability; `f^*⊙!_! : b⇸1` | holds | none |
| 3.4 adjunction (sampled) | one-loose-arrow `D` on `Type u` | cells `F R ⇒ m`: 1; `R ⇒ G m`: 1; `G(U_a)=⊤≠Δ`; excluded by normality | holds | none |
| 3.5 hom-categories | `H : Rel(E) ⥤ Rel(E')` cartesian | pullback iff image of `⟨u,v⟩` is `A×_C B` and `⟨u,v⟩` monic; `H(l^*r_!) = Rel(H₀)(R)` | holds | none |
| 4.1 division (sampled) | `RelDbl`; `q/f^*`; right division; Heyting | `∀x, p x y → q x z`; `f^*n ≤ q` iff `n ≤ f_!q`; `c⊙k = M∩K` | holds | N01 |
| 4.2 quantification (sampled), Lean | `Type u`; `p = l^*r_!` | `∃_{l×1}(r×1)^*n ≤ q` iff `n ≤ ∀_{r×1}(l×1)^*q` | holds | none |
| 4.3 powers (sampled) | `RelDbl`; setoids; adjunction types | `χ_R x = {a | R x a}`; right adjoint of `D₀ ⥤ L` must be `L ⥤ D₀` | bullet ill-typed | R01, R03 |
| 5.2 queries (sampled) | instance in `RelDbl` | select `∃y, R (x,y) z`; join `R (x,y) z ∧ S y w`; `d=1`: `R⊙ρ⁻¹_!` | holds | none |
| 5.3 partial maps (sampled) | frames in the proof | cells `(u≫r,u≫l)`, `(v≫l,v≫r)` compose to frames `(u≫r, v≫r)`; `r^*l_!l^*r_! ≅ r^*r_!` | holds | none |
| Layer 4 example, abelian groups | division gives Heyting semilattices | a Heyting semilattice with joins is distributive; `Sub(ℤ/2×ℤ/2)` is not | holds | none |

- Source locators checked against the text: 58 (La22 34, HN 15, LP 5, La26 4) plus Al Proposition 5.2.3 and Theorem 5.3.2; every sampled target included. The [FS] locators agree with those [La22, §11] gives.
- Library declarations opened at the pin: `CategoryTheory.Regular` and its four named declarations (`CategoryTheory/RegularCategory/Basic.lean`), `Subobject.exists`, `existsPullbackAdj`, `exists_iso_map` (`Subobject/Basic.lean`), `pullback_top` (`Subobject/Lattice.lean`), `Types.subobjectEquivSet` (`Subobject/Types.lean`), `Classifier`, `HasSubobjectClassifier`, `SubobjectRepresentableBy` (`Subobject/Classifier/Defs.lean`), `Subobject.presheaf`, `Relation.Comp`, `Functor.IsLeftAdjoint`. No power objects, elementary topos, double category or biequivalence in the pinned Mathlib or Tau Ceti; no `Regular (Type u)` instance.
- Cross-roadmap citations resolved at the open heads: Equipments 0.1, 0.3, 0.4, 1.1–1.5, 2.1–2.5, 3.1–3.6, 4.1, 4.2; CartesianDoubleCategories 0.1, 0.2, 1.1, 1.2, 1.4, 2.1–2.4, 3.1, 3.2, 4.1, 4.2; BicategoriesOfRelations 0.1, 0.3, 0.4, 1.1–1.3, 2.1–2.5, 3.1, 3.2, 4.1–4.4, 5.1. All exist with the cited content. The copies of `PseudoDoubleCategory`, `Companion`, `Conjoint`, `LooseProduct` and `Tabulator` in the Lean file agree field by field with those of the two supplier files, in a different namespace.
- Dependency check: `depcheck: 22 roadmaps, 96 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration of `Suggested.lean`: 17 `sorry` warnings and nothing else; one `import Mathlib`; no `set_option`. `#check @name` for all 44 declarations compared with the README: every theorem carries `[HasFiniteProducts D]` and its class hypotheses; nothing lost.
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `constructor`, `trivial`) on a copy: none of the 17 theorems closes.
- Downstream use: characterization theorem of 3.5 (README summary; [La22, Theorem 10.2]), 6 clauses: double category → Equipments 0.1; equivalence → Equipments 1.4; `Rel(E)` → 3.1, 3.2; regular → Mathlib `Regular`; double category of relations → 0.1; comprehension scheme → 2.3. In Lean the hypotheses are `IsDoubleCategoryOfRelations` and `HasSubobjectComprehension`; the conclusion needs `Rel(E)` as data and is rightly listed as not statable; `regular_of_hasSubobjectComprehension` states the half that is.
- Downstream use: Frobenius reciprocity as DoubleCategoricalQuantification 3.2, 3.4 and 5.1 consume it, 5 clauses: `f, g` tight → Equipments; `∐_{f,g}`, `(f,g)^*` → Equipments 3.4; `∧` → CartesianDoubleCategories 1.2; comparison cell → CartesianDoubleCategories 1.4; invertibility → 1.3 and 1.4. In Lean: `frobenius_reciprocity` elaborates with `[HasFiniteProducts D] [IsDoubleCategoryOfRelations D]` and no further hypothesis.

Overlap check: read DoubleCategoricalQuantification, CartesianDoubleCategories, Equipments, BicategoriesOfRelations, LogicFibrations, MatesDoubleCategories; companions as comonoid homomorphisms are owned by CartesianDoubleCategories 4.3 (R02); tabulators, inclusions against monomorphisms and pullbacks from tabulators are owned by CartesianDoubleCategories 2.1, 2.4, 3.2 and cited; relations in a regular category by BicategoriesOfRelations 4.1 and cited; division and double ologs are owned here and DoubleCategoricalQuantification cites them; nothing shared with LogicFibrations or MatesDoubleCategories.

Source independence: 15 passages compared with 4 sources, none shared beyond formulas and definitions the mathematics forces; largest share La22, 33 of 84 citations; contents compared with La22 (§§2–11 against Layers 0–4): independent, Layer 2 regroups §4, §7 and §8, Layer 3 regroups §2, §6, §9 and §10, and Layers 1 and 5 rest on HN, La26 and LP. CW, GP99 and FS could not be read.

Research link: The headline is Lambert's characterization of `Rel(E)` (2022), refined by Hoshino–Nasu (2025); Layer 1 supplies the modular laws and Frobenius reciprocity that Lambert (2026, preprint) uses for regular fibrations of loose arrows; Layer 5 is the double ologs of Lambert–Patterson (2025). Rests on the README and the four texts read.

## Not verifiable

- [CW] Carboni–Walters, all eight locators: recorded as uncertified (paywalled); six of the numbers agree with what [La22] and [La26] cite (C02).
- [GP99] Grandis–Paré §5: no legal copy in the sources cache; not read.
- [FS] Freyd–Scedrov §I, 7, §II, 2.31 and 2.32: the book was not read; the locators are those [La22, §11] gives.
- The journal data of [HN] (Applied Categorical Structures 33 (2025), no. 2) and the page range of [La22]: only the arXiv versions were read.
- Ownership against open pull requests was checked through the roadmap index for the five closest roadmaps; the fourteen other checkouts available share no object with this roadmap by name and were not read in full.

Automatic checks set aside as false positives: the note that 42 declarations look to have lost a section binder (each elaborated type carries the `Category`, `PseudoDoubleCategory`, `HasFiniteProducts` and class binders its statement uses; the classes `HasDivision` and `HasPowers` do not need products).

## Source issues

- **Error** in La22 at Theorem 6.5, p. 19 of the arXiv version: the source says an oplax/lax adjunction over the identity exists iff the double category is a unit-pure equipment with monic tabulators and covers; it should be a normalized adjunction, as Lemma 6.1 assumes; affects a stated result.
- **Gap** in La22 at Theorem 9.4, p. 25: the source says that if `D` is cartesian then `D₀` is regular; it should be stated under the section's standing hypotheses, a double category of relations with a subobject comprehension scheme; affects a stated result.
- **Gap** in La22 at Theorem 11.2, p. 28: the source says the equivalence for any double category of relations, while the proof invokes Theorem 10.2; it should assume a subobject comprehension scheme; affects a stated result.
- **Misprint** in La26 at Proposition 10.4, proof, p. 28: the source says the middle term of the chain contains `m ⊙ g^*`; it should be `m ⊙ g_!`, the only composite that typechecks; affects the proof.
- **Gap** in LP at Theorem A.1, proof, p. 189: the source says the argument forms the pullback of the left leg of the tabulator along itself; it should first establish that this pullback exists, or argue directly from the tabulator; affects the proof.

## For the human reviewers

- **Licence/scope.** [La26] (arXiv:2608.00913v2) is an unpublished preprint; it is the only source for 1.4 and a source of 1.2 and 1.3 (README, the *Reference* lines of 1.2–1.4).
- **Not tested.** [CW], cited eight times as the origin of the calculus of Layer 1, could not be read; two of its item numbers appear in no text read (C02).
- **Scope.** The roadmap, its three suppliers and its consumer are open pull requests by one author; `Suggested.lean` here and in two suppliers each carry their own copy of the pseudo double category classes, in separate namespaces.
