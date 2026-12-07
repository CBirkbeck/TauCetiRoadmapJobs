# Review of EnrichedCategories (pull request #4664 at 1fa5f48)

**Verdict:** needs changes

**Summary.** Changes are needed: three findings. The README identifies `V`-natural transformations with Mathlib's `EnrichedNatTrans`, which at the pin is a natural transformation of underlying functors, so §1.1.1 as stated is false and the 2-category the roadmap builds on is not the one in the library; the category of small `V`-categories that Layer 7 rests on is cited from a Tau Ceti file that is not at the pin; and `Suggested.lean` states none of the four headline theorems, although the fourth is statable. There are six small corrections and two format notes, none blocking. Kelly's book, which carries 23 of the 37 locators, could not be read through the project's source service, so its locators are unverified and two points are left to the human reviewers.

## R01 (P1) — Mathlib's `EnrichedNatTrans` is a natural transformation of underlying functors, not a `V`-natural transformation, so the Conventions and §1.1.1 are false at the pin

Everything from §1.1.1 on (the 2-category, `V`-adjunctions in §1.3.1, the underlying category of `[C, D]` in §3.2.1) is built on the 2-cells, and an implementer who follows the Conventions (line 56) and takes `EnrichedNatTrans` gets the wrong ones. At the pinned Mathlib, `CategoryTheory/Enriched/Basic.lean` has `structure EnrichedNatTrans (F G : EnrichedFunctor V C D) where out : F.forget ⟶ G.forget`, and `EnrichedFunctor.category` and the bicategory `EnrichedCat` use it as their morphisms and 2-cells. That is exactly the notion the README's own Check (lines 59–61) says is *not* `V`-naturality. So "Mathlib's `EnrichedNatTrans` … a family of maps `𝟙_ V ⟶ (F X ⟶[V] G X)` with the `V`-naturality square. It is not a natural transformation of the underlying ordinary functors" misdescribes the declaration, and the bijection of §1.1.1 between `EnrichedNatTrans`, `GradedNatTrans` at the unit and `UnitGradedNatTrans` fails. An instance: `V` graded vector spaces over a field `k` with the Koszul braiding, `A = k[x]/x²` with `x` in degree 1, `B = M₂(k) ⊗ A`, both as one-object `V`-categories, and `F = G : A ⥤ B` sending `x` to `e₁₁ ⊗ x`. The underlying category of `A` has endomorphisms `k`, so `EnrichedNatTrans F F` is all of `B⁰ = M₂(k)`, of dimension 4; a unit-graded transformation must commute with `e₁₁ ⊗ x`, which leaves the diagonal matrices, of dimension 2. Tau Ceti's `NaturalTransformation.lean` accordingly has only the map `UnitGradedNatTrans.toOrdinary`, in one direction.

The smallest repair: in the Conventions take `GradedNatTrans` at the unit of the centre (Tau Ceti's `UnitGradedNatTrans` for braided `V`) as the `V`-natural transformations, and say that Mathlib's `EnrichedNatTrans`, `EnrichedFunctor.category` and the bicategory `EnrichedCat` have the natural transformations of underlying functors as morphisms. In §1.1.1 replace the three-way bijection by: unit-graded transformations embed in `EnrichedNatTrans` by `toOrdinary`, bijectively when `𝟙_ V` is a separator. In the Scope paragraph (line 398) the bicategory `EnrichedCat` is then not "already in the library" for this purpose: the 2-category of §1.1.1 is a new object, and §1.3.1 and §3.2.1 should name it, not Mathlib's.

## R02 (P1) — The category of small `V`-categories is cited from Tau Ceti, but neither the file nor the declaration exists at the pinned Tau Ceti

Layer 7 is about this category and has nothing to stand on: §7.1.1 needs "Tau Ceti `EnrichedCat.category`" (line 314), the Scope paragraph lists it as already in the library (line 400), and the supplier contracts give `TauCeti/CategoryTheory/Enriched/EnrichedCat.lean`: `CategoryTheory.EnrichedCat.category` (line 429). At the pinned Tau Ceti the directory `TauCeti/CategoryTheory/Enriched/` contains `NaturalTransformation.lean`, `OppositeFunctor.lean` and `TensorProduct.lean` only, and the string `EnrichedCat` occurs nowhere in the library. The pinned Mathlib has the bundled type `CategoryTheory.EnrichedCat` with a `Bicategory` instance (`CategoryTheory/Enriched/EnrichedCat.lean`) and no `Category` instance.

The smallest repair: make the 1-category a target of §7.1.1 ("define the category of small `V`-categories on Mathlib's `EnrichedCat V`, with `EnrichedFunctor` as morphisms"), and drop the Tau Ceti line from the Scope paragraph and the contracts; or, if the declaration has landed in Tau Ceti since, move the pin so that the citation resolves. The definition is fifteen lines at the pin (see R03).

## R03 (P2) — `Suggested.lean` states no headline theorem, and its docstring names none as not statable; the fourth headline is statable at the pin

The file is the roadmap's acceptance test and at present tests nothing: it holds one definition, `IsEnrichedFullyFaithful`, used by no statement, and its docstring does not say which of the four headline theorems of the README (lines 20–26) cannot be stated or what each lacks. The fourth can be stated now. I elaborated the following against the pinned Mathlib (only the two `sorry` warnings):

```lean
instance (V : Type v) [Category.{w} V] [MonoidalCategory V] :
    Category (EnrichedCat.{w, v, u} V) where
  Hom C D := EnrichedFunctor V C D
  id C := EnrichedFunctor.id V C
  comp F G := EnrichedFunctor.comp V F G
  id_comp F := by change EnrichedFunctor.comp V (EnrichedFunctor.id V _) F = F
                  cases F; simp [EnrichedFunctor.comp, EnrichedFunctor.id]
  -- comp_id and assoc in the same way
theorem hasColimits_enrichedCat (V : Type (u + 1)) [Category.{u} V] [MonoidalCategory V]
    [HasColimits V] [∀ X : V, PreservesColimits (tensorLeft X)]
    [∀ X : V, PreservesColimits (tensorRight X)] :
    HasColimits (EnrichedCat.{u, u + 1, u} V) := sorry
theorem isLocallyPresentable_enrichedCat (V : Type (u + 1)) [Category.{u} V]
    [MonoidalCategory V] [MonoidalClosed V] [IsLocallyPresentable.{u} V] :
    IsLocallyPresentable.{u} (EnrichedCat.{u, u + 1, u} V) := sorry
```

The repair: state §7.2.1 and §7.2.2 in this form (with whatever names the author prefers), and say in the module docstring that the functor `V`-category and Yoneda (§3.2, §3.3), the closed-action comparison (§4.2) and the Kan adjoints (§6.2) are not statable at the pin because the functor `V`-category `[C, D]` and the tensor and cotensor classes are constructions of this roadmap. `IsEnrichedFullyFaithful` may stay if a stated theorem uses it.

## C01 — In §1.1.2 the separator hypothesis is attached to injectivity, which holds without it

A `V`-natural transformation and its underlying natural transformation have the same components `𝟙_ V ⟶ (F X ⟶[V] G X)`, so the passage is injective for every `V` (line 77). What a separator gives is the converse: every natural transformation of the underlying functors is then `V`-natural. With R01 this is the sentence that tells the two notions apart, so it should read "injective, and bijective when `𝟙_ V` is a separator".

## C02 — In §1.2.1 "the opposite is an involution" stands under "for braided `V`", where it fails

The sentence (lines 84–86) opens "Prove, for braided `V`" and restricts to symmetric `V` only the clause on symmetry and associativity. For a braided, non-symmetric `V` the composition of `(Cᵒᵖ)ᵒᵖ` is that of `C` twisted by the double braiding: for graded vector spaces with braiding `a ⊗ b ↦ q^{|a||b|} b ⊗ a` and a one-object `C` with algebra `A`, the product of `(Aᵒᵖ)ᵒᵖ` is `q^{2|a||b|} ab`, which is not that of `A` unless `q² = 1`. Put the involution clause under "for symmetric `V`".

## C03 — The first clause of §8.1.4 holds by definition

At the pin, `TauCeti/CategoryTheory/DG/Basic.lean` has `abbrev DGCategory R C := EnrichedCategory (CochainComplex (ModuleCat R) ℤ) C`, so "`V`-categories are Tau Ceti's `DGCategory`" asks an implementer for nothing. The content of §8.1.4 is the comparison of `[C, D]` with the `DGCategory` instance on `DGFunctor R C D` and of §3.3.1 with `TauCeti.dgYoneda`; say that the first clause is the definition.

## C04 — The locator "HTT, Rems A.3.1.8, A.3.1.9" in §4.2.2 does not point at the comparison maps

Remark A.3.1.8 is about mapping spaces from cofibrant to fibrant objects, and Remark A.3.1.9 says the map is a weak equivalence for simplicial sets, which §4.2.2 does not state. The maps `S ⊗ F X ⟶ F (S ⊗ X)` are constructed in the unnumbered passage between the two remarks, and there for the left adjoint `F` of an enriched functor `G`, not for a `V`-functor `F`. Cite "HTT, §A.3.1, the discussion before Rem. A.3.1.9" and say that the construction there is for an adjoint.

## C05 — The description says the supplier contracts cite nothing else from the series, and the README's own contract says "None", but §7.2.2 uses AccessibleLimits §5.2.2

"Its supplier contracts cite nothing else from this series" is contradicted by line 335 (`*Needs:* … ModelCategoryTheory, Part AccessibleLimits §5.2.2`) and by line 438, which reads "None. §7.2.2 uses ModelCategoryTheory, Part AccessibleLimits §5.2.2." A reader of either sentence concludes the roadmap can merge without the first roadmap of the series. The description should say "Its only supplier in this series is AccessibleLimits (§5.2.2, for §7.2.2)", and line 438 should open a `From TauCetiRoadmap.ModelCategoryTheory` entry instead of "None".

## C06 — The docstring of `Suggested.lean` describes a declaration the file does not contain

It says the file "suggests a form for `V`-adjunctions between `V`-functors (README §1.3.1)"; the file declares only `V`-full faithfulness. Describe what is there.

## N01 — Three papers are cited whole

Wolff and Kelly–Lack (§7.1.1, §7.2.1, §7.2.2) are cited with no theorem or section, although the References call them "cited by locator only"; a theorem number for local presentability and for cocompleteness would let a reader find them. `[0]_V` in §7.2.3 is named and not defined (in HTT, §A.3.2 it is the one-object category on the unit).

## N02 — Two bookkeeping lines

The Dependencies of Layer 7 list Layer 4, which no target of the layer uses, and omit AccessibleLimits. §5.2.3 and §8.1.1 both state that weighted limits over sets are Mathlib's.

## Questions for the author

- Is "Kelly, §1.10" the right place for change of base in §1.2.2? As I remember the book, §1.10 is about representability and the functor of passive variables, and change of base is not treated in Chapter 1 beyond the underlying-category 2-functor of §1.3. I could not open the text to check (see below).
- §8.1.5 speaks of "the tensors and cotensors of pointed simplicial sets and of symmetric spectra constructed in Tau Ceti" and the contracts list no declaration for them. Which declarations are meant? At the pin I found `TauCeti/AlgebraicTopology/SimplicialSet/Pointed/Tensor.lean` and `TauCeti/AlgebraicTopology/Spectra/MappingSpace.lean` but could not tell which construction the comparison is with.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Conventions, `V`-natural transformations; §1.1.1 (sampled 1.1) | graded `k`-spaces, `A = k[x]/x²`, `B = M₂(k) ⊗ A`, `F = G: x ↦ e₁₁x` | `EnrichedNatTrans F F = M₂(k)`, dim 4; unit-graded = diagonal, dim 2 | false at the pin | R01 |
| §1.1.2 | any `V` | components of `α` and of its underlying transformation are the same maps `𝟙 ⟶ D(FX, GX)` | injective always | C01 |
| §1.2.1 (sampled 1.2) | `q`-braided graded spaces, one-object `A` | `(Aᵒᵖ)ᵒᵖ` product `q^{2|a||b|}ab` vs `ab` | involution needs `q² = 1` | C02 |
| §1.2.2 | HTT Rem. A.1.4.3 (HTT line 36949) | hom objects `G(Map(X,Y))`, composition by lax structure then `G` | construction supported; 2-functoriality rests on Kelly, unread | question |
| §1.3.1 (sampled 1.3); `IsEnrichedFullyFaithful` | `V = Ab`, one-object categories `R ⟶ S` | fully faithful = bijective ring map; essential surjectivity automatic; so equivalence ⇔ isomorphism; `k`, `M₂(k)` Morita, not isomorphic | consistent with Check | none |
| §2.1.1 (sampled 2.1) | `V` itself | `eHomFunctor : Cᵒᵖ ⥤ C ⥤ V` exists in `Enriched/Ordinary/Basic.lean`; `enrichedCategorySelf` in `Monoidal/Closed/Enrichment.lean` | carriers exist | none |
| §2.2.1 (sampled 2.2) | `V = Set` | transformations `C(X,−) ⟶ F` ↔ elements of `F X`: ordinary Yoneda | agrees | none |
| §3.1.1 (sampled 3.1) | `C` one object with monoid `M` in `V = Set`, `T` = `M`-biset | end = `{t : m·t = t·m}`; equalizer of `T ⇉ ∏_M T` gives the same | agrees | none |
| §3.3.1 (sampled 3.3); headline 1 | `V = Ab`, `C` = ring `R`, `F` = module `N` | `Hom_R(R, N) ≅ N`; left side is hom of `[C, V]` | agrees; not statable (needs `[C, D]`) | R03 docstring |
| §4.1.1 (sampled 4.1) | `C = V`; HTT §A.1.4 (HTT line 37010) | `[K ⊗ X, Y] ≅ [K, [X, Y]]`, so `K ⊙ X = K ⊗ X`, `K ⋔ X = [K, X]` | agrees with Conventions and HTT Ex. A.1.4.5 | none |
| §4.2.1 (sampled 4.2); headline 2; Checks of Layer 4 | groups over `Set`; `V = Ab`, `R = ℤ`, `K = ℤ/2`; `R = 𝔽₂` | copower = free product, power = product; `Hom(ℤ/2, ℤ) = 0 ≠ ℤ`; `Hom(ℤ/2, 𝔽₂) = 𝔽₂` | Checks true and discriminating | none |
| §4.2.2 | HTT lines 39755–39790 | A.3.1.8 = mapping space is Kan; maps `β` built after it for left adjoint; A.3.1.9 = weak equivalence | locator off | C04 |
| §5.1.1 (sampled 5.1) | `W = J(j, −)` | `[J,V](J(j,−), C(X, F−)) ≅ C(X, F j)` by §3.3.1, so `{W, F} = F j` | agrees | none |
| §5.2.2 (sampled 5.2); Checks of Layer 5 | `J` a point, `W = K`; cospan in `SSet` weighted by `Δ[0] ⟶ Δ[1] ⟵ Δ[0]` | end of `K ⋔ F` = `K ⋔ F`; limit = `X ×_Z Z^{Δ[1]} ×_Z Y` | agrees | none |
| §6.1.1 (sampled 6.1) | `u` fully faithful, `c' = u c` | `C'(u−, u c) ∗ F ≅ C(−, c) ∗ F ≅ F c` by §5.1.1 | unit iso, agrees | none |
| §6.2.1, §6.2.2 (sampled 6.2); headline 3 | `V = Set`, `C` one object | `u_!` = left Kan extension, induced `G`-set for a group map | agrees; not statable (needs `[C, D]`) | R03 docstring |
| §7.1.1, §7.1.2 (sampled 7.1) | Muro §2 (Muro lines 228–330) | `Cat_S(V)` = monoids in `Graph_S(V)` under `∐_z M ⊗ N`; `Ob` a bifibration by Prop. 2.6; cartesian lift `K(f x, f y)` | supported; carrier category missing at pin | R02 |
| §7.2.1, §7.2.2 (sampled 7.2); headline 4 | probe elaborated at the pin | `HasColimits (EnrichedCat V)`, `IsLocallyPresentable (EnrichedCat V)` elaborate with a 15-line `Category` instance | statable, absent | R03 |
| §7.2.3 and its Check | `V = Ab`, `K = 0`, `L = ℤ`, `C` = ring `R`; HTT lines 39970–40030; Muro (5.1) | filtration pieces `R ⊗ (ℤ ⊗ R)^{⊗k}`; colimit `R ∗ ℤ[x] = R⟨x⟩` graded by `x`-degree | agrees with HTT's `M^k` | none |
| §8.1.4 | pinned `DG/Basic.lean`, `DG/Functor/Category.lean`, `DG/Yoneda.lean` | `DGCategory` is an `abbrev` of `EnrichedCategory`; `instDGCategory` on `DGFunctor`; `dgYoneda` exists | first clause definitional | C03 |
| Order of composition (Conventions) | pinned `Enriched/Basic.lean` | `eComp : (X ⟶[V] Y) ⊗ (Y ⟶[V] Z) ⟶ (X ⟶[V] Z)` | diagrammatic, as stated | none |

- Source locators checked against the text: 9 (HTT Rem. A.1.4.3, §A.1.4, Rems A.3.1.8, A.3.1.9, §A.3.2, proof of Prop. A.3.2.4; Muro §2, §3, §5). Kelly, Kelly–Lack, Hovey, Wolff, Dwyer–Kan: not read.
- Library declarations opened at the pin: 24 in Mathlib (`CategoryTheory/Enriched/Basic.lean`, `EnrichedCat.lean`, `FunctorCategory.lean`, `Ordinary/Basic.lean`, `Limits/HasConicalLimits.lean`, `Monoidal/Closed/Enrichment.lean`, `Monoidal/Action/Basic.lean`, `Monoidal/Mon.lean`, `Limits/Shapes/End.lean`, `Limits/Weighted/`, `Presentable/LocallyPresentable.lean`, `SimplicialCategory/`), 6 in Tau Ceti; one cited Tau Ceti declaration absent (R02).
- Cross-roadmap citations resolved: 1 (ModelCategoryTheory, Part AccessibleLimits §5.2.2, present at the head of its pull request: algebras for an accessible monad).
- Dependency check: `depcheck: 50 roadmaps, 217 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `Suggested.lean` elaborates with no message; `#check`-level comparison of the one declaration: all four instance binders are in its type, nothing lost.
- One-tactic probe: no sorried theorem in the file, nothing to probe.
- Downstream use: "a `V`-model category is a tensored and cotensored `V`-category with a compatible model structure" (MonoidalModelCategories, citing §4.2.1), 4 clauses: `V` symmetric monoidal closed → Mathlib `MonoidalClosed`; `V`-category → Mathlib `EnrichedCategory`; tensors, cotensors → §4.1.1; action and adjunctions → §4.2.1 with Mathlib `MonoidalLeftAction`.
- Downstream use: "the category of small `V`-categories is locally presentable" (EnrichedHomotopyTheory, citing §7.2.2), 4 clauses: the category → no provider at the pin (R02); cocompleteness → §7.2.1; local presentability → Mathlib `IsLocallyPresentable`; accessibility of algebras → AccessibleLimits §5.2.2. "`[C, D]` has underlying category the `V`-functors and `V`-natural transformations" (EnrichedHomotopyTheory, citing §3.2.1), 3 clauses: `[C, D]` → §3.2.1; `V`-functors → Mathlib `EnrichedFunctor`; `V`-natural transformations → provider named is the wrong object (R01).

Overlap check: read EnrichedHomotopyTheory, MonoidalModelCategories (both cite this roadmap and plan none of it) and SimplicialCategories with its companion ModelCategories in the older open series; tensors and cotensors (§4.1.1 here, §8.2.1 of that ModelCategories) are planned in both, owner this roadmap once the older series is withdrawn as the description announces; GeneralizedCohomology on main shares nothing.

Source independence: 8 passages compared with 2 sources (HTT, Muro), none shared; largest share Kelly, 23 of 37 locators; contents not compared with Kelly, whose text and table of contents could not be read. By the README's own locators Layers 3 and 6 each cite one run of Kelly's sections (§§2.1–2.5, §§4.1–4.4); the order of Layers 3, 5, 6 is forced by the Needs lines of §3.2.1, §5.1.1 and §6.1.1; Layers 4, 7 and 8 are not Kelly's.

Research link: Layer 7 (bifibration over sets, pushouts along free functors, local presentability) is what Muro 2015 and Lurie's HTT §A.3.2 use for the Dwyer–Kan model structure on enriched categories, with Kelly–Lack 2001; Layers 1–6 are Kelly's enriched category theory. Rests on the README's references and on Muro §2, §5 and HTT §A.3.2 as read.

## Not verifiable

- Kelly, all cited sections (§§1.2–1.11, §§2.1–2.5, §§3.1–3.4, §3.7, §3.8, §3.10, §§4.1–4.4): the source service does not classify the journal's reprint host and found no other legal copy.
- Kelly–Lack: the journal page did not resolve through the source service; no locator inside the paper is given in the README.
- Hovey, Defs 4.1.6, 4.1.12, 4.1.13: no legal copy found.
- Wolff; Dwyer–Kan, §7: paywalled, recorded as uncertified.

## Source issues

- none

## For the human reviewers

- **Not tested.** Kelly, *Basic Concepts of Enriched Category Theory*, carries 23 of 37 locators; its text and contents could not be read (reprint host of Theory and Applications of Categories unclassified), so wording and arrangement were not compared with it.
- **Licence.** The Kelly reprint and the Kelly–Lack article are on the journal's own site, `tac.mta.ca`; whether that host counts as a publisher open archive for the project is yours to decide.
- **Scope.** The older open series containing ModelCategories §8.2.1 also plans tensors and cotensors; the description says this series will supersede it. Which of the two is withdrawn is a decision for the maintainers.
