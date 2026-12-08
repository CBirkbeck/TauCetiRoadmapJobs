# Review of EnrichedCategories (pull request #4664 at 99b674b)

**Verdict:** accepted

**Summary.** Accepted: the finding of the previous review is repaired (no definition of `Suggested.lean` admits a field any more), its four small corrections are applied, and a full pass over the mathematics found no false or unsupported statement. There are one small correction (the two stated headline theorems fix the universe of `V` more tightly than the README does) and two format notes, none blocking, and one question on a locator. Kelly's book, which carries most locators, the Kelly–Lack article and Hovey's book could not be read and are left to the human reviewers.

## C01 — The two stated headline theorems exclude a small base `V`

`hasColimits_enrichedCat` and `isLocallyPresentable_enrichedCat` take `(V : Type (u + 1)) [Category.{u} V]`, so the type of objects of `V` must live exactly one universe above its morphisms. §7.2.1 and §7.2.2 ask only for `V` cocomplete (locally presentable) with `⊗` cocontinuous in each variable, and that includes small bases: Lawvere's `[0, ∞]` and every quantale are thin categories with objects and morphisms in the same universe, and they are not instances of the Lean statements without a `ULift`. The proof route of §7.2.1 never uses the size of the type of objects.

With `(V : Type v) [Category.{u} V]` and conclusions `HasColimits (EnrichedCat.{u, v, u} V)` and `IsLocallyPresentable.{u} (EnrichedCat.{u, v, u} V)`, both statements elaborate at this head with the same instance arguments (checked on a copy of the file). Replace `Type (u + 1)` by `Type v` and `EnrichedCat.{u, u + 1, u}` by `EnrichedCat.{u, v, u}`.

## N01 — §5.2.3 compares only the limits with the unenriched notion

For `V` sets, §5.2.3 identifies weighted limits with Mathlib's. The weighted colimit of §5.1.1 at `V` sets is the coend `W ∗_A X` that ModelCategoryTheory, Part ReedyCategories §2.1.1 defines for ordinary categories; the two roadmaps own different objects (enriched here, set-weighted there), and a sentence in §5.2.3 or in the Scope section saying that the colimit case is that coend would let a reader connect them. Offered, not required.

## N02 — Bookkeeping

The References entry for Muro lists §3, which no target cites. The third headline of the Summary says "restriction of diagrams along a `V`-functor" where §6.2.1 has a `V`-functor between small `V`-categories. The docstring of `IsEnrichedFullyFaithful` cites Kelly, §1.2, and §1.3.1 cites §1.3 and §1.11 for the same notion; one of the two is presumably meant in both places.

## Questions for the author

- §4.2.2 now cites only "Kelly, §1.11, §3.7" for its three clauses; the earlier head also cited HTT, §A.3.1 (the discussion before Rem. A.3.1.9) for the comparison maps `K ⊙ F X ⟶ F (K ⊙ X)`, and that passage does construct them. Does Kelly state, in §1.11 or §3.7, that a functor with compatible comparison maps underlies a unique `V`-functor, and that a `V`-functor with an ordinary left adjoint has a left `V`-adjoint exactly when it preserves cotensors? I recall the last statement from Kelly's Chapter 4 rather than §3.7, and could not check: Kelly's text is on a host the project's source service does not read. The three clauses themselves are true (the last by `Hom(K, C(X, G Y)) ≅ Hom(X, G(K ⋔ Y)) ≅ Hom(K, D(L X, Y))`).

## Previous findings

- R01 (five definitions admitted `naturality` with `sorry`) — repaired. `CenterUnitGradedNatTrans.id`, `whiskerLeft`, `whiskerRight` and `toEnrichedNatTrans` now prove the field (`naturality X Y := naturality_eId F X Y`, and three proved private lemmas for the others); the vertical composite is the plain map `vcompApp` together with the stated theorem `vcompApp_naturality`. The file elaborates with six `sorry` warnings, all on theorems.
- C01 (description sentence on suppliers) — applied: "Its only supplier in this series is Part AccessibleLimits (#4658; §5.2.2, for §7.2.2)".
- C02 (free `V`-category on an ordinary category) — applied: §3.2.1 now reads "For `V` with small coproducts, define the free `V`-category on an ordinary small category `J`: … hom objects the copowers `J(i, j) · 𝟙_ V`".
- C03 (Morita Check) — applied: "need not be `V`-equivalent …: a field `k` and the matrix ring `M₂(k)`".
- C04 (injectivity by extensionality) — applied: the docstring says "A sanity check: both have the same components".
- N01 — applied: the commit hash is gone from the README, the statement about Tau Ceti's main branch stands in the supplier contracts and is pointed to from the Scope section. N02 — applied: the six Lean names are in §1.1.2, §1.3.1, §7.2.1, §7.2.2 and the supplier contracts; §2.1.2, §5.2.3, §8.1.1, §8.1.3 have `*Needs:*` lines; §4.2.3 has a locator; §6.2.2 says "an equivalence of ordinary categories from the underlying category of `[C, D]`". N03 — settled: the pull request now changes nothing outside its folder.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Conventions, `V`-natural transformations; 1.1 | cochain complexes, `A = k[x]/(x²)`, `B = M₂(k) ⊗ A`, `F : x ↦ e₁₁ ⊗ x` | underlying: `Z⁰(B) = M₂(k)`, dim 4; `V`-natural: matrices commuting with `e₁₁`, diagonal, dim 2 | Check true; `Center.tensorUnit_β` gives `λ_ U ≪≫ (ρ_ U).symm` | none |
| 1.1 `vcompApp_naturality`, `toEnrichedNatTrans_*` | precompose the square with `f : 𝟙 ⟶ C(X,Y)`; separator | gives `F f ≫ α_Y = α_X ≫ G f`; `IsSeparator` is joint faithfulness of maps from `𝟙`, so the converse holds | true; none closes by `rfl`, `simp`, `infer_instance`, `simp_all` | none |
| 1.2 Tensor, opposite, change of base | HTT Rem. A.1.4.3; `V(𝟙, −)` to sets | HTT defines `G(D)` with homs `G(Map(X,Y))` for right-lax `G`; underlying category is the case `W` sets | supported | none |
| 1.3 Adjunctions, equivalences; `full_and_faithful_forget` | `V = Ab`, one object; `k`, `M₂(k)`; `V` not braided | equivalence = bijective ring map; dims 1 ≠ 4; inverse built by conjugation, no braiding used | sound in Layer 1's generality | none |
| 2.1 Representables | `V` sets | `C(X, −)` the hom functor; `eHomFunctor` at the pin | sound; Kelly unread | none |
| 2.2 Weak Yoneda | `C` one object, monoid `A`, `F` an `A`-module `M` | module maps `A ⟶ M` ↔ elements of `M` | sound; Kelly unread | none |
| 3.1 Ends in `V` | one-object `C` | equalizer of `T ⇉ [A, T]`: the invariants | sound; Kelly unread | none |
| 3.2 Functor `V`-category; headline 1 | `C` free on `J`, `D` enriched ordinary | end = equalizer `∏_j D(Fj,Gj) ⇉ ∏_{i,j} ∏_{J(i,j)} D(Fi,Gj)`, the ordinary end of `enrichedHom` | sound; coproduct hypothesis now stated | none |
| 3.3 Yoneda | `V` sets | `[C, Set](C(X,−), F) ≅ F X` | sound; Kelly unread | none |
| 4.1 Definitions | `V = Ab`, `R = ℤ`, `K = ℤ/2`; `(K ⊗ L) ⊙ X` | `Hom(ℤ/2, ℤ) = 0 ≠ ℤ`; `[K ⊗ L, Z] ≅ [L, [K, Z]]`, so `(K ⊗ L) ⊙ X ≅ L ⊙ (K ⊙ X)`, equal to the stated form by symmetry | true for symmetric `V`; HTT §A.1.4 defines both | none |
| 4.2 Closed actions; headline 2 | `V` itself; cotensor clause of 4.2.2 | `K ⊙ X = K ⊗ X`; `Hom(K, C(X,GY)) ≅ Hom(X, G(K ⋔ Y)) ≅ Hom(K, D(LX,Y))` | sound; Hovey unread | question |
| 5.1 Definitions | `J` a point, `W = K`; representable weight | `{K, F} = K ⋔ F`; `{J(j,−), F} = F j` | sound; Kelly unread | none |
| 5.2 Calculus | sSet cospan, weight `Δ[0] → Δ[1] ← Δ[0]` | `X ×_Z Z^{Δ[1]} ×_Z Y` against conical `X ×_Z Y` | Check true | N01 |
| 6.1 Pointwise Kan extensions | `u` the identity | `C(−, c) ∗ F ≅ F c` by 5.1.1 | sound | none |
| 6.2 Adjoints of restriction; headline 3 | `C` empty; tensored with conical colimits | `u_!` constant at the initial object; 5.2.2 gives weighted colimits | hypotheses match 6.2.1 | N02 |
| 7.1 Graphs and free categories | `V` sets; Muro Def. 2.3, (2.5), Prop. 2.6; algebra map on objects | algebra structure is a retraction of an identity-on-objects map, so fiberwise: monoids in `S × S` matrices | monadic; supported | none |
| 7.2 Colimits; headline 4; both Lean theorems | `V` terminal; `V = Type u`; `V = Ab`, `R = ℤ[t]`; `V = [0, ∞]` | `Type u`; `Cat`; `ℤ⟨t,x⟩ ≠ ℤ[t,x]`; `[0,∞] : Type` is not `Type 1` | true; universe narrower than README | C01 |
| `enrichedCatCategory` | body read; Tau Ceti main | `Hom`, `id`, `comp` from `EnrichedFunctor`, three laws proved; main has `EnrichedCat.category` | complete definition | none |

- Downstream use: Part EnrichedHomotopyTheory's base (cocomplete, locally presentable category of small `V`-categories), 4 clauses: carrier → `enrichedCatCategory`; colimit hypotheses → Mathlib `HasColimits`, `PreservesColimits (tensorLeft X)`, `(tensorRight X)`; local presentability → Mathlib `IsLocallyPresentable`; accessibility of algebras → Part AccessibleLimits §5.2.2 on main. Stated in Lean; the form with `V : Type v` also elaborates (C01).
- Downstream use: Part MonoidalModelCategories' tensored and cotensored `V`-category as a closed action, 4 clauses: tensors, cotensors → §4.1.1; action → Mathlib `MonoidalLeftAction`; the two right adjoints → §4.2.1; `V`-adjoints → §1.3.1 with §2.2.1. Not statable at the pin (the classes are this roadmap's), as the docstring says.
- Downstream use: restriction along `u` on `[C, D]` with both `V`-adjoints (Parts EnrichedHomotopyTheory, BousfieldLocalization), 4 clauses: `[C, D]` → §3.2.1; weighted limits and colimits → §5.1.1, §5.2.2; `u_!`, `u_*` → §6.1.1, §6.2.1; `V`-adjunction → §1.3.1. Not statable at the pin.
- Source locators checked against the text: 8 (Muro §2 with Def. 2.3, (2.5), Prop. 2.6 and the paragraph after it, Muro line 228–313; Muro §5, line 622–640; HTT Rem. A.1.4.3, line 36949; HTT §A.1.4 tensors and cotensors, line 37010–37034; HTT §A.3.2 `[1]_A`, `[0]_S`, line 39917–39931; proof of Prop. A.3.2.4, line 39970–39995).
- Library declarations opened at the pin: Mathlib `GradedNatTrans`, `Center.tensorUnit_β`, `EnrichedCat`, `enrichedCategoryTypeEquivCategory`, `eHomFunctor`, `end_`, `HasConicalLimit`, `WeightedCone`, `HasWeightedLimit`, `MonoidalLeftAction`, `IsSeparator`, `IsLocallyPresentable`, `Functor.IsLeftKanExtension`, `Bicategory.Strict`, `Bicategory.Adjunction`, `Bicategory.Equivalence`, `MonObj`, `Mon`, the `SimplicialCategory` instances on `SSet` and `SimplicialObject D`; Tau Ceti `UnitGradedNatTrans` with `id`, `unitComp`, `toOrdinary`, `tensorEnrichedCategory`, `DGCategory`, `DGFunctor`, `dgYoneda`, the four `PointedSSet` declarations, `levelSmash`, `mappingSpace`, `levelSmashMappingSpaceAdjunction`. All present. `EnrichedCat.category` and `bicategory.strict` are on Tau Ceti's main branch (read there today), not at the pin.
- Cross-roadmap citations resolved: 1 (ModelCategoryTheory, Part AccessibleLimits §5.2.2, on main: algebras for a monad under its cardinal hypotheses). The 13 sections the three consumer Parts cite (§1.2.2, §1.3.1, §2.2.1, §3.2.1, §4.2.1–§4.2.3, §6.2.1, §6.2.2, §7.1.1, §7.1.2, §7.2.1–§7.2.3) all exist.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 48 roadmaps, 177 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with six `sorry` warnings (all theorems) and no error; no `set_option`, no admitted data. Signature pass with `#check @name`: every elaborated type carries the binders of its README statement (the instance arguments reported as lost are present); nothing changed. One-tactic probe on a copy: none of the six sorried theorems closes with `rfl`, `simp`, `infer_instance` or `simp_all`.

Overlap check: read EnrichedHomotopyTheory, MonoidalModelCategories, BousfieldLocalization (consumers; they plan none of this), SimplicialCategories and ModelCategories of the older open series (announced as superseded), GeneralizedCohomology and AccessibleLimits on main, and Part ReedyCategories; ReedyCategories owns the set-weighted colimit `W ∗_A X` of ordinary categories (§2.1.1), this roadmap the `V`-enriched weighted limits and colimits (N01); GeneralizedCohomology owns only the simplicial tensors of its own models, cited through Tau Ceti in §8.1.5; nothing else shared.

Source independence: 13 passages compared with 2 sources (Muro, HTT), none shared (longest common run four words, in the proof route of §7.2.1 against Muro line 308–310); largest share Kelly, 26 of 31 locator groups in the layers; contents not compared with Kelly, whose text and table of contents could not be read. By the README's own locators Layers 1–2, 3, 5, 6 cite Kelly's Chapters 1, 2, 3, 4 in that order; that order is forced by §5.1.1 needing §3.2.1 and §6.1.1 needing §5.1.1, and Layers 4, 7 and 8 are not units of Kelly's.

Research link: Layer 7 (bifibration over sets, pushouts along free functors, local presentability) is what Muro 2015 and Lurie's HTT §A.3.2 use for the Dwyer–Kan model structure on enriched categories, with Kelly–Lack 2001; Layers 1–6 are Kelly's enriched category theory. Rests on the README's references and on Muro §2, §5 and HTT §A.3.2 as read.

## Not verifiable

- Kelly, all cited sections and equations: the reprint is on the journal's site, which the project's source service does not read.
- Kelly–Lack, Thm 4.5: same site; Muro §2 confirms only that the article proves local presentability of the category of small `V`-categories.
- Hovey, Defs 4.1.6, 4.1.12, 4.1.13: no legal copy found.
- Dwyer–Kan, §7: paywalled, recorded as uncertified.

## Source issues

- none

## For the human reviewers

- **Not tested.** Kelly, *Basic Concepts of Enriched Category Theory*, carries 26 of 31 locator groups; its text and contents could not be read, so wording and arrangement were not compared with it.
- **Licence.** The Kelly reprint and the Kelly–Lack article are on the journal's own site, `tac.mta.ca`, which the source service does not classify; whether it counts as a publisher open archive is yours to decide.
- **Scope.** §7.1.1 depends on Tau Ceti's `CategoryTheory.EnrichedCat.category`, which is on the library's main branch and not at this repository's pin; whether to move the pin before merging is a maintainers' decision.
