# Review of EnrichedCategories (pull request #4664 at 329b710)

**Verdict:** needs changes

**Summary.** The three findings of the previous review are repaired in the mathematics: `V`-natural transformations are now `GradedNatTrans` at the unit of the Drinfeld center, the category of small `V`-categories has a real carrier, and the fourth headline theorem is stated. One finding remains, and the repair introduced it: five definitions of `Suggested.lean` admit their naturality field with `sorry`, which the acceptance test does not allow inside a definition. There are four small corrections and three format notes, none blocking; Kelly's book and the Kelly–Lack article are still unread and are left to the human reviewers.

## R01 (P2) — Five definitions of `Suggested.lean` admit their `naturality` field with `sorry`

A definition in the acceptance test has to be complete: a theorem stated about a definition with an admitted field is a theorem about an object nobody has shown to exist, and here `toEnrichedNatTrans_injective` and `toEnrichedNatTrans_bijective` are stated about `CenterUnitGradedNatTrans.toEnrichedNatTrans`, whose `naturality` is `sorry` (line 101). The same holds for `CenterUnitGradedNatTrans.id`, `vcomp`, `whiskerLeft` and `whiskerRight` (lines 69, 77, 85, 93), which no stated theorem uses.

The admitted obligations are true, so the repair is a proof, not a change of statement. For `toEnrichedNatTrans` I checked it at this head: after `apply_fun ForgetEnrichment.homTo V`, `simp only [ForgetEnrichment.homTo_comp, EnrichedFunctor.forget_map]` and `rw [Center.tensorUnit_β]` in `α.naturality`, the goal is `((λ_ (𝟙_ V)).inv ≫ (f ≫ F.map X Y ⊗ₘ α.app Y)) ≫ eComp … = ((λ_ (𝟙_ V)).inv ≫ (α.app X ⊗ₘ f ≫ G.map X Y)) ≫ eComp …`, which follows from the hypothesis by `leftUnitor_inv_naturality`, `rightUnitor_inv_naturality` and `unitors_inv_equal` (about twenty lines in all; it elaborates with no `sorry`). For the identity and the vertical composite the pinned Tau Ceti has the braided case (`UnitGradedNatTrans.id`, `UnitGradedNatTrans.unitComp` in `TauCeti/CategoryTheory/Enriched/NaturalTransformation.lean`), and the same computations go through with `Center.tensorUnit_β` in place of the braiding. So: prove the five fields; or prove the one in `toEnrichedNatTrans` and leave the four operations to the README, where §1.1.1 already states them (the module docstring of EnrichedHomotopyTheory mentions the identity and the vertical composite by description only).

## C01 — The description still says the supplier contracts cite nothing else from the series

"Its supplier contracts cite nothing else from this series" is contradicted by the README, which now has a section `From TauCetiRoadmap.ModelCategoryTheory` naming Part AccessibleLimits §5.2.2 for §7.2.2 (lines 375 and 505). The sentence should read: "Its only supplier in this series is Part AccessibleLimits (§5.2.2, for §7.2.2)."

## C02 — §3.2.1 uses the free `V`-category on an ordinary category, which no target defines and which needs coproducts in `V`

The last clause of §3.2.1 (line 186), "for `C` the free `V`-category on an ordinary small category `J`, `[C, D]` is `J ⥤ D` with Mathlib's `enrichedHom`", cannot be written as it stands: the free `V`-category on `J` has hom objects the copowers `J(i, j) · 𝟙_ V`, the Conventions give `V` colimits only from Layer 4 on, and the only free construction the roadmap defines is the free `V`-category on a `V`-graph in §7.1.1. Add "for `V` with small coproducts" to the clause and define the object there (hom objects `J(i, j) · 𝟙_ V`, composition by that of `J`), or cite §7.1.1 for it and list that section in the `*Needs:*` line.

## C03 — The Check of §1.3 on Morita equivalence reads as a universal statement

"Morita equivalent rings are not `V`-equivalent as one-object categories" (line 136) is false as written for a ring and itself. What the Check tests is that `V`-equivalence of one-object categories is isomorphism of rings, strictly finer than Morita equivalence: a field `k` and `M₂(k)` are Morita equivalent and not isomorphic. Write "need not be", with that pair.

## C04 — `toEnrichedNatTrans_injective` holds by extensionality

Both sides have the same components, so the statement closes in four lines (`intro a b h; ext X;` then the component of `h` at `ForgetEnrichment.of V X`; checked at this head on a copy of the definition) and asks an implementer for nothing. `toEnrichedNatTrans_bijective` is the statement with content. Mark the injectivity as a sanity check in its docstring, or keep only the bijectivity.

## N01 — "at Tau Ceti `main` after the pinned revision `2fd255d`" will go stale

The phrase stands five times (lines 344, 399, 454, 490 and the module docstring). I confirmed that Tau Ceti's main branch has `CategoryTheory.EnrichedCat.category` and `bicategory.strict` in `TauCeti/CategoryTheory/Enriched/EnrichedCat.lean`, so the citation is right today; a commit hash in the README is wrong the day the pin moves. Say it once, in the supplier contracts, without the hash, and when the pin moves cite the declaration plainly and delete `enrichedCatCategory`, which would otherwise be a second `Category` instance on `EnrichedCat V`.

## N02 — Bookkeeping

`enrichedCatCategory`, `hasColimits_enrichedCat`, `isLocallyPresentable_enrichedCat`, `IsEnrichedFullyFaithful.full_and_faithful_forget` and the two `toEnrichedNatTrans_*` theorems are declared in Lean and not named in the README. §2.1.2, §5.2.3, §8.1.1 and §8.1.3 have no `*Needs:*` line; §4.2.3 has no locator. In §6.2.2, "an equivalence from `[C, D]` to the cocontinuous `V`-functors" should say that it is an equivalence of ordinary categories from the underlying category of `[C, D]`, since `[[Cᵒᵖ, V], D]` is not formed under the Conventions.

## N03 — The branch needs restacking on its base

Against the base branch as it is now, the pull request shows nine files of Parts ModelCategories, ReedyCategories, CylinderModelStructures and KanQuillen as changed. Its own two commits touch only `TauCetiRoadmap/EnrichedCategories/`; the rest appears because the branch below was rewritten after this one was cut.

## Previous findings

- R01 (`EnrichedNatTrans` taken for `V`-natural transformations) — repaired: the Conventions now read "In Lean it is `CenterUnitGradedNatTrans V F G`, Mathlib's `GradedNatTrans` at the unit `𝟙_ (Center V)`" and "Mathlib's `EnrichedNatTrans F G` is a natural transformation `F.forget ⟶ G.forget` … none of these is used"; §1.1.1 builds the strict 2-category on a type synonym; the Scope paragraph says so. At the pin `Center.tensorUnit_β` gives the half-braiding `λ_ U ≪≫ (ρ_ U).symm`, so the `naturality` field of `GradedNatTrans` is Kelly's square.
- R02 (`EnrichedCat.category` absent at the pin) — repaired: the README cites it as being on Tau Ceti's main branch (confirmed there), and `Suggested.lean` gives the same category with a complete body as `enrichedCatCategory`. See N01.
- R03 (no headline stated) — repaired: `hasColimits_enrichedCat` and `isLocallyPresentable_enrichedCat` are stated, and the docstring names the other three headlines and the constructions they lack. The added definitions bring R01 above.
- C01 (injectivity and the separator) — applied (line 100). C02 (involution under symmetric `V`) — applied (line 108). C03 (§8.1.4 first clause) — applied ("is by definition"). C04 (HTT locator in §4.2.2) — applied; the passage is where the README now says. C05 — the README part applied (line 505), the description not: C01 above. C06 (docstring) — applied.
- N01 — Kelly–Lack now has "Thm 4.5", Wolff is no longer cited, `[0]_V` is defined. N02 — applied.
- Questions: change of base is now cited to HTT, Rem. A.1.4.3 (verified); §8.1.5 names its declarations, all present at the pin.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Conventions, `V`-natural transformations; 1.1 | cochain complexes, `A = k[x]/(x²)`, `B = M₂(k) ⊗ A`, `F: x ↦ e₁₁ ⊗ x` | underlying: `Z⁰(B) = M₂(k)`, dim 4; `V`-natural: commutant of `e₁₁`, diagonal, dim 2 | Check true; `GradedNatTrans` at Center unit = Kelly's square | none |
| 1.1.2, `toEnrichedNatTrans_*` | precompose both sides of the `V`-square with `f : 𝟙 ⟶ C(X,Y)` | gives `F f ≫ α_Y = α_X ≫ G f`; separator ⇒ converse; injective by `ext` in 4 lines | true; injectivity asks nothing | R01, C04 |
| 1.2 (tensor, opposite, change of base) | `q`-braided graded spaces; HTT Rem. A.1.4.3 | `(Aᵒᵖ)ᵒᵖ` product `q^{2ab}·ab`: involution only under symmetric, as now stated; HTT defines `G(D)` for right-lax `G` | sound | none |
| 1.3, `full_and_faithful_forget` | `V = Ab`, one-object categories; `k` vs `M₂(k)` | `V`-equivalence = ring iso; `k`, `M₂(k)` Morita equivalent, dims 1 ≠ 4 | theorem sound; Check wording | C03 |
| 2.1 Representables | `V` sets | `C(X, −)` is the ordinary hom functor; `eHomFunctor` present at pin | sound; Kelly unread | none |
| 3.1 Ends in `V` | `C` one object, monoid `A` | end of `T` = equalizer of `T ⇉ [A, T]`, the invariants | sound; Kelly unread | none |
| 3.2 Functor `V`-category; headline 1 | `V` cochain complexes; `C` free on `J` | `Z⁰` of hom complex = `V`-natural transformations; free category needs `J(i,j) · 𝟙_ V`, coproducts absent in Layer 3 | sound; one clause unwritable | C02 |
| 3.3 Yoneda | `V` sets | `[C, Set](C(X,−), F) ≅ F X` | sound; Kelly unread | none |
| 4.1 Tensors, cotensors | `V = Ab`, ring `R`, `K = ℤ/2`; groups over sets | `Hom(ℤ/2, ℤ) = 0 ≠ ℤ`: no tensor; `K ⊙ G` = `K`-fold free product | Checks true; HTT §A.1.4 defines both | none |
| 4.2 Closed actions; headline 2 | `V` itself; HTT §A.3.1 before Rem. A.3.1.9 | `K ⊙ X = K ⊗ X`, adjoints `ihom`; HTT builds `S ⊗ F X → F(S ⊗ X)` for left adjoint `F` of enriched `G` | sound; Hovey unread | none |
| 5.1 Weighted limits | `J` a point, `W = K`; representable weight | `{K, F} = K ⋔ F`; `{J(j,−), F} = F j` | sound; Kelly unread | none |
| 5.2 Calculus | sSet cospan, weight `Δ[0] → Δ[1] ← Δ[0]` | `X ×_Z Z^{Δ[1]} ×_Z Y` vs conical `X ×_Z Y` | Check true | none |
| 6.1 Pointwise Kan extensions | `u` identity | `C(−, c) ∗ F ≅ F c` by 5.1.1: unit iso | sound | none |
| 6.2 Adjoints of restriction; headline 3 | `C` empty; tensored + ordinary colimits | `u_!` constant initial; conical colimits + tensors give weighted colimits (5.2.2) | headline hypotheses match 6.2.1 | N02 |
| 7.1 Graphs, free categories | `V` sets; Muro §2, (2.5), Prop. 2.6 | monoids in `S × S`-matrices = categories on `S`; Muro has fibration, graphs, `T_S ⊣` forget, `f_* ⊣ f^*` | supported | none |
| 7.2 Colimits; headline 4; two Lean theorems | `V = Type u`; `V` terminal; `V = Ab`, `R ∗ ℤ[x]`, `R = ℤ[t]` | `Cat` cocomplete, lfp; `EnrichedCat` ≃ `Type u`; `ℤ⟨t,x⟩ ≠ ℤ[t,x]`; universes `HasColimits.{u,u}` on `Category.{u, u+1}` | sound; neither closes by one tactic | none |
| `enrichedCatCategory` | body read; Tau Ceti main | Hom, id, comp as `EnrichedFunctor`, laws proved; main has the same via `StrictBicategory.category` | complete definition | N01 |

- Downstream use: Part EnrichedHomotopyTheory's base category (cocomplete, locally presentable `Cat(V)`), 4 clauses: carrier → `enrichedCatCategory`; colimit hypotheses → Mathlib `HasColimits`, `PreservesColimits (tensorLeft X)`, `(tensorRight X)`; local presentability → Mathlib `IsLocallyPresentable`; accessibility of algebras → AccessibleLimits §5.2.2 on main. Stated in Lean; elaborates.
- Downstream use: Part MonoidalModelCategories' `V`-model categories (tensored and cotensored `V`-category = closed action), 4 clauses: tensors, cotensors → §4.1.1; action → Mathlib `MonoidalLeftAction` on `ForgetEnrichment V C`; the two right adjoints → §4.2.1; enriched adjoints → §1.3.1 with §2.2.1. Not statable at the pin (the classes are this roadmap's), as the docstring says.
- Downstream use: restriction along `u` on `[C, M]` with both adjoints (EnrichedHomotopyTheory, BousfieldLocalization), 4 clauses: `[C, D]` → §3.2.1; weighted (co)limits → §5.1.1, §5.2.2; `u_!`, `u_*` → §6.1.1, §6.2.1; `V`-adjunction → §1.3.1. Not statable at the pin.
- Source locators checked against the text: 8 (Muro §2 with Def. 2.3, (2.5), Prop. 2.6 and the paragraph after it, §5; HTT Rem. A.1.4.3, §A.1.4, §A.3.1 before Rem. A.3.1.9, proof of Prop. A.3.2.4 with the definition of `[1]_A`, `[0]_S`). Muro line 228–306, 622–637; HTT line 36949, 37019, 39760–39782, 39913–39932, 39971–40020.
- Library declarations opened at the pin: Mathlib `GradedNatTrans`, `EnrichedNatTrans`, `Center.tensorUnit_β`, `EnrichedCat` and its `bicategory`, `IsLocallyPresentable`, `IsSeparator`, `MonoidalLeftAction`, `end_`, `enrichedHom`, `enrichedCategorySelf`; Tau Ceti `UnitGradedNatTrans` with `id`, `unitComp`, `toOrdinary`, `tensorEnrichedCategory`, `DGCategory`, `DGFunctor` and its `instDGCategory`, `dgYoneda`, the four `PointedSSet` declarations, `levelSmash`, `mappingSpace`, `levelSmashMappingSpaceAdjunction`. All present. `EnrichedCat.category` is on Tau Ceti's main branch, not at the pin.
- Cross-roadmap citations resolved: 1 (ModelCategoryTheory, Part AccessibleLimits §5.2.2, on main). Consumers' citations of this roadmap (MonoidalModelCategories, EnrichedHomotopyTheory, BousfieldLocalization) all point at sections that exist.
- Dependency check: `depcheck: 46 roadmaps, 162 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with ten `sorry` warnings and no error. Signature pass: the 13 elaborated types carry every binder of their README statements (the instance arguments reported as lost are all present); nothing changed.
- One-tactic probe on a scratch copy: none of the five sorried theorems closes with `rfl`, `simp`, `infer_instance` or `simp_all`.

Overlap check: read EnrichedHomotopyTheory, MonoidalModelCategories, BousfieldLocalization (consumers; they plan none of this), SimplicialCategories and ModelCategories of the older open series, GeneralizedCohomology, AccessibleLimits and MatesDoubleCategories on main; tensors and cotensors in general are owned here (the older series' §8.2.1 is announced as superseded), GeneralizedCohomology owns only the simplicial tensors of its own models, which §8.1.5 cites from Tau Ceti; nothing else shared.

Source independence: 8 passages compared with 2 sources (Muro, HTT), none shared; largest share Kelly, 26 of 37 locators in the layers; contents not compared with Kelly, whose text and table of contents could not be read. By the README's own locators Layers 3, 5, 6 cite Kelly Chs. 2, 3, 4 in that order; the order is forced by §5.1.1 needing §3.2.1 and §6.1.1 needing §5.1.1, and Layers 4, 7, 8 are not Kelly's units.

Research link: Layer 7 (bifibration over sets, pushouts along free functors, local presentability) is what Muro 2015 and Lurie's HTT §A.3.2 use for the Dwyer–Kan model structure on enriched categories, with Kelly–Lack 2001; Layers 1–6 are Kelly's enriched category theory. Rests on the README's references and on Muro §2, §5 and HTT §A.3.2 as read.

## Not verifiable

- Kelly, all cited sections and equations: the reprint's host is not one the project's source service reads.
- Kelly–Lack, Thm 4.5: same host; Muro §2 confirms only that the article proves local presentability of `Cat(V)`.
- Hovey, Defs 4.1.6, 4.1.12, 4.1.13: no legal copy found.
- Dwyer–Kan, §7: paywalled, recorded as uncertified.

Automatic checks set aside as false positives: the check that the pull request changes nothing outside the roadmap folder listed nine files of earlier Parts of ModelCategoryTheory; they come from the rewritten base branch, and this pull request's own two commits touch only its folder (N03).

## Source issues

- none

## For the human reviewers

- **Not tested.** Kelly, *Basic Concepts of Enriched Category Theory*, carries 26 of 37 locators; its text and contents could not be read, so wording and arrangement were not compared with it.
- **Licence.** The Kelly reprint and the Kelly–Lack article are on the journal's own site, `tac.mta.ca`, which the source service does not classify; whether it counts as a publisher open archive is yours to decide.
- **Scope.** §7.1.1 depends on a Tau Ceti declaration that is on the library's main branch and not at this repository's pin (`TauCeti/CategoryTheory/Enriched/EnrichedCat.lean`); whether to move the pin before merging is a maintainers' decision.
