# Review of EnrichedCategories (pull request #4663 at a271281)

**Verdict:** needs changes

**Summary.** Changes are needed, and all of them come from the move of the pinned Tau Ceti to `f98bd9c`: no mathematical statement of the roadmap was found false. The pinned library now contains the category of `V`-categories that `Suggested.lean` re-declares as a stand-in and that the README calls absent from the pin, and it contains the cotensor of symmetric spectra that §8.1.5 still asks to construct; these are the two findings. There are three small corrections and two format notes, none blocking. Kelly's book, which carries most locators, could not be read, and three points are left to the human reviewers.

## R01 (P2) — The fourth headline theorem is stated on a stand-in for an instance the pinned Tau Ceti has, and the README says that instance is not at the pin

A reader of the supplier contracts is told that the category of small `V`-categories exists only on Tau Ceti's main branch, and the acceptance test states cocompleteness and local presentability for a second, locally declared `Category` instance on `EnrichedCat V` instead of the library's. Once both are imported there are two instances on one type, and the headline is not literally about the category the consumers (Part EnrichedHomotopyTheory, Layer 7) use.

At the pinned revision `f98bd9c`, `TauCeti/CategoryTheory/Enriched/EnrichedCat.lean` declares `CategoryTheory.EnrichedCat.bicategory.strict` and `instance category : Category (EnrichedCat.{w, v, u} V)`. The README says "At Tau Ceti `main`, not yet at the pinned revision" (supplier contracts, line 517) and "which is on Tau Ceti's main branch only" (Scope, line 477); the Lean file declares `enrichedCatCategory` "until that instance is available at the pinned revision" (line 220) and its module docstring says the file is written "against Mathlib only". I checked the repair on a copy: with `public import TauCeti.CategoryTheory.Enriched.EnrichedCat` added and the section `EnrichedCat` (the instance `enrichedCatCategory`) deleted, the file elaborates with the same six `sorry` warnings and `hasColimits_enrichedCat` then has conclusion `@HasColimits (EnrichedCat V) (EnrichedCat.category V)`. The stand-in and the library instance are equal by `rfl`, so no statement changes.

The smallest change: import that module, delete `enrichedCatCategory` and its mention in the module docstring, and in the README move `CategoryTheory.EnrichedCat.category` into the ordinary Tau Ceti contracts, dropping "not yet at the pinned revision", "on Tau Ceti's main branch only" and the sentence about `enrichedCatCategory`.

## R02 (P2) — §8.1.5 asks to construct the cotensor of a symmetric spectrum by a pointed simplicial set, which the pinned Tau Ceti already has

An implementer following §8.1.5 (line 449: "Construct the cotensor of a symmetric spectrum by a pointed simplicial set, levelwise the pointed mapping space") would build a second copy of a library object. At the pin, `TauCeti/AlgebraicTopology/Spectra/Cotensor.lean` has `TauCeti.SymmetricSpectrum.cotensor (K : PointedSSet)`, the adjunction `levelSmashCotensorAdjunction K : levelSmashRight K ⊣ cotensor K`, and the level formula `cotensorLevelIso : ((cotensor K).obj E)_n ≅ (ihom K).obj E_n`. This is exactly the adjunction `K ⊙ − ⊣ K ⋔ −` that §4.2.1 needs.

The smallest change: drop the "Construct …" clause, say that the cotensors are `TauCeti.SymmetricSpectrum.cotensor` with `levelSmashCotensorAdjunction` and `cotensorLevelIso`, and add that file to the Tau Ceti contracts and to the Scope list of what is cited and not planned. The remaining target of §8.1.5 (that these data form a tensored and cotensored `V`-category by §4.2.1) stays.

## C01 — `UnitGradedNatTrans.unitComp` is not a declaration of the pinned Tau Ceti

§1.1.1 (line 93) and the Tau Ceti contracts (line 522) cite `UnitGradedNatTrans.unitComp`. In `TauCeti/CategoryTheory/Enriched/NaturalTransformation.lean` at the pin the vertical composite is `TauCeti.UnitGradedNatTrans.comp` (with `comp_app`, `comp_app_homOf`); no declaration named `unitComp` exists there. Write `UnitGradedNatTrans.comp` in both places. The other three names of that contract (`UnitGradedNatTrans`, `id`, `toOrdinary`) resolve.

## C02 — The pull request's title and description do not mention this folder

The title is "Roadmap: ModelCategoryTheory/KanQuillen (the Kan–Quillen model structure)" and the description says "Besides its own directory it touches only `TauCetiRoadmap/ModelCategoryTheory/README.md`", listing EnrichedCategories as the separate, later pull request #4664 of the series. The head adds `TauCetiRoadmap/EnrichedCategories/` (three files, 812 lines) through a commit titled "Roadmap: EnrichedCategories (enriched categories) (#4664)". Either take that commit out of this branch, or say in the description that this pull request now also adds the roadmap EnrichedCategories and that its only supplier in the series is Part AccessibleLimits §5.2.2.

## C03 — The Scope section does not say how §7.2.2 and §7.2.3 relate to GeneralizedCohomology §G2.11, which plans their simplicial case

GeneralizedCohomology §G2.11, on main, plans for simplicial categories the local presentability of the category of simplicial categories "by free composition on enriched graphs" and the word filtration of pushouts of free cells. §7.2.2 and §7.2.3 are these statements for a general base `V`, and the Scope section names GeneralizedCohomology nowhere. One sentence there would settle ownership, as the Scope of Part EnrichedHomotopyTheory does for the same item: for instance, that GeneralizedCohomology §G2.11 plans the case `V` simplicial sets by proofs specific to that base, and that this roadmap proves the statements for every `V` with the stated colimit hypotheses.

## N01 — Two locator details

In §4.2.2 (line 251) the first two clauses are marked "Standard" with no locator; HTT, §A.3.1 (the discussion before Rem. A.3.1.9) constructs the comparison maps and would serve for the first. The Kelly entry of the References lists Thm 4.85 and then says "Cited by section and equation number".

## N02 — §7.2.2 names its supplier but no route

§7.2.2 needs Part AccessibleLimits §5.2.2 (algebras for a monad on an accessible category), which applies once the category of `V`-graphs is known to be locally presentable and the free-`V`-category monad of §7.1.1 to be accessible; neither is a stated target. A one-sentence proof route naming where these two facts are proved would help an implementer.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 `V`-natural transformations (§1.1.1, Conventions Check) | `A = k[x]/(x²)`, `B = M₂(k) ⊗ A`, `x ↦ e₁₁ ⊗ x` | underlying: `b·λ = λ·b`, all of `M₂(k)`; `V`-natural: `b e₁₁ = e₁₁ b` forces `b₁₂ = b₂₁ = 0`, diagonal | true; half-braiding `λ ≫ ρ⁻¹` matches `GradedNatTrans.naturality` | C01 |
| 1.1 `toEnrichedNatTrans_bijective` (§1.1.2) | `𝟙` separator; `V` complexes | separator: maps out of `C(X,Y)` agree iff they agree on all `𝟙 ⟶ C(X,Y)`; complexes: `M₂(k)` vs diagonal, not surjective | true; hypothesis needed | none |
| 1.3 `V`-equivalences (§1.3.1) | `V` abelian groups, one object: `k`, `M₂(k)` | fully faithful means the ring map is bijective; `dim k = 1 ≠ 4` | true; Check true | none |
| `full_and_faithful_forget` | `Hom(𝟙, −)` applied to an isomorphism | bijection `Hom(𝟙, C(X,Y)) → Hom(𝟙, D(FX,FY))` | true; not closed by one tactic | none |
| 2.1 Representables (§2.1.1) | `V` itself | `V(X, −) = (ihom X).obj`; needs symmetry for `Cᵒᵖ ⊗ C` | consistent with Conventions | none |
| 2.2 Weak Yoneda (§2.2.1) | `V` sets; one-object `R` in abelian groups | `Nat(C(X,−), F) ≅ F X`; `R`-linear maps `R → M` ≅ underlying set of `M` | true | none |
| 3.1 Ends (§3.1.1) | `C` empty; `C` unit `V`-category | empty: terminal object; unit: equalizer of `T ⇉ [𝟙, T]`, both the same map, so `T` | true | none |
| 3.3 Yoneda (§3.3.1) | `V` sets; `V` complexes | ordinary Yoneda; degree-0 cycles of the hom complex are the `V`-natural maps | true | none |
| 4.1 Tensors (§4.1.1, Conventions) | `V` itself; `V` abelian groups, `R = ℤ`, `𝔽₂` | `[K⊗X, Y] ≅ [K,[X,Y]]`; `Hom(ℤ/2, ℤ) = 0 ≠ ℤ`; `Hom(ℤ/2, 𝔽₂) = 𝔽₂` | true; Check distinguishes | none |
| 4.2 Closed actions (§4.2.1, headline 2) | Yoneda in `V₀` | `V₀(L, C(K⊙X,Y)) ≅ C₀((L⊗K)⊙X, Y) ≅ V₀(L, [K, C(X,Y)])` | true | none |
| 5.1 Weighted limits (§5.1.1) | representable weight; `J` a point, `W = K` | `{J(j,−), F} ≅ F j` by §3.3.1; `{K, X} = K ⋔ X` | true | none |
| 5.2 Calculus (§5.2.2) | cospan in simplicial sets weighted by `Δ[0] → Δ[1] ← Δ[0]` | end of `W j ⋔ F j` = `X ×_Z Z^{Δ[1]} ×_Z Y` | true | none |
| 6.1 Kan extensions (§6.1.1) | `u` identity; `u` fully faithful | `C(−, c) ∗ F ≅ F c`; `C'(u−, u c) ≅ C(−, c)`, unit an isomorphism | true | none |
| 6.2 Adjoints of restriction (§6.2.1, headline 3) | `C` empty; ordinary limits vs conical | `u_!` constant at the initial object; limits in `C₀` are conical when `C` is tensored | Summary and §6.2.1 agree | none |
| 7.1 Graphs, fibres (§7.1.1, §7.1.2) | `S` empty; `S` a point | one category; monoids in `V`, free monoid `∐ Kⁿ` | true; Muro §2, (2.5), Prop. 2.6 read | none |
| 7.2 `hasColimits_enrichedCat` (§7.2.1, headline 4) | `V` terminal; `V` sets | `V`-categories = sets; `Cat`; coproduct has initial cross-homs | true; README generality = signature | R01 |
| 7.2 `isLocallyPresentable_enrichedCat` (§7.2.2) | `V` terminal; cocontinuous vs biclosed | category of sets; cocontinuous on locally presentable gives a right adjoint | true; signature `IsLocallyPresentable.{u,u,max (u+1) v}` | R01, N02 |
| 7.2 Pushouts (§7.2.3 and Check) | `V` abelian groups, `K = 0`, `L = ℤ`, `R = ℤ[t]` | `R ∗ ℤ[x]`, words `r₀ x r₁ ⋯ x rₙ`; `ℤ⟨t,x⟩`, where `tx ≠ xt` | true; HTT §A.3.2 read | C03 |
| 8.1 Comparisons (§8.1.4, §8.1.5) | pinned `DGCategory`; pinned `SymmetricSpectrum.cotensor` | `DGCategory R C` is an `abbrev` of `EnrichedCategory (CochainComplex (ModuleCat R) ℤ) C`; cotensor exists with level formula | §8.1.4 true; §8.1.5 restates the library | R02 |
| Headline 1 (§3.2.1, §3.3.1) | free `V`-category on ordinary `J` | end over `J_V` = equalizer of `∏ D(Fj,Gj) ⇉ ∏_{J(i,j)} D(Fi,Gj)`, Mathlib's `enrichedHom` | true; not statable (carrier `[C, D]` is the roadmap's) | none |

- Source locators checked against the text: 8 (Muro §2, Def. 2.3–2.4, (2.5), Prop. 2.6 and the paragraph after it, `Muro` lines 232–313; Muro §5, lines 622–680; Muro's standing hypotheses, lines 208–220; HTT Rem. A.1.4.3, §A.1.4, Ex. A.1.4.5, §A.3.2 with the proof of Prop. A.3.2.4, `HTT` lines 36949–37037 and 39917–40021).
- Library declarations opened at the pins: Tau Ceti `EnrichedCat.category`, `UnitGradedNatTrans` (`comp`, `id`, `toOrdinary`), `tensorEnrichedCategory`, `DGCategory`, `DGFunctor.instDGCategory`, `dgYoneda`, `PointedSSet.simplicialTensor` with its two equivalences, `SymmetricSpectrum.levelSmash`, `mappingSpace`, `levelSmashMappingSpaceAdjunction`, `cotensor`; Mathlib `GradedNatTrans`, `EnrichedNatTrans`, `EnrichedFunctor.category`, `EnrichedCat`, `IsSeparator`, `IsLocallyPresentable`, `WeightedCone`, `HasConicalLimit`, `MonoidalLeftAction`, `Bicategory.Strict` and the files named in the Mathlib contract.
- Cross-roadmap citations resolved: Part AccessibleLimits §5.2.2 (main; algebras for a monad, as cited), Part ReedyCategories §2.1.1 (this branch; `W ∗_A X`), the three consumer Parts (open; they cite §4.2.1, §3.2.1 and Layer 7 of this roadmap and plan none of it).
- Automatic checks: all passed at this head. Dependency check: `depcheck: 32 roadmaps, 149 edges, 0 problem(s)`; no UPWARD or CYCLE line. Changes outside the folders this pull request owns: none.
- Elaboration: `Suggested.lean` elaborates with six `sorry` warnings (all theorems), no error, no `set_option`, no admitted data. `#check @name` on the sorried theorems: every instance argument present, types agree with the README. One-tactic probe (`infer_instance`, `rfl`, `simp`, `aesop_cat`, extensionality): none of the six closes; `toEnrichedNatTrans_injective` is already marked a sanity check.
- Downstream use: cocompleteness of small `V`-categories (Part EnrichedHomotopyTheory), 5 clauses: `V` monoidal → Mathlib; cocomplete → Mathlib `HasColimits`; `⊗` cocontinuous → `PreservesColimits (tensorLeft X)`, `(tensorRight X)`; the category → Tau Ceti `EnrichedCat.category` at the pin (R01); conclusion → Mathlib. Written against the library instance in a probe: elaborates.
- Downstream use: tensored and cotensored `V`-categories as closed actions (Part MonoidalModelCategories), 5 clauses: `V` symmetric closed → Mathlib; tensors and cotensors → §4.1.1; action → Mathlib `MonoidalLeftAction`; adjoints → Mathlib `Adjunction`; uniqueness up to isomorphism → §1.1.1, §1.3.1. Not statable: `HasTensors` is this roadmap's, as the docstring says.
- Downstream use: `V`-adjoints of restriction (Parts EnrichedHomotopyTheory, BousfieldLocalization), 5 clauses: small `V`-categories → Conventions; `[C, D]` → §3.2.1; weighted colimits → §5.1.1, §5.2.2; `V`-adjunction → §1.3.1; formula → §6.1.1. Not statable: `[C, D]` is this roadmap's.

Overlap check: read EnrichedHomotopyTheory, MonoidalModelCategories, BousfieldLocalization (consumers, plan none of this), ModelCategories and SimplicialCategories of the older open series, GeneralizedCohomology, WeakFactorizationSystems and AccessibleLimits on main; GeneralizedCohomology owns the simplicial case of §7.2.2 and §7.2.3 (its §G2.11) and this roadmap the general base (C03); ReedyCategories owns the set-weighted `W ∗_A X`, as Scope says; the older series' ModelCategories §8.2.1 (tensors, cotensors) and SimplicialCategories §5.2.1 (colimits and presentability of `Cat_S`) plan the same objects and are announced as superseded: left to the human reviewers.

Source independence: 7 passages compared with 2 sources (Muro, HTT), none shared; largest share Kelly, 26 of 31 locator groups; contents not compared with Kelly, whose text and table of contents could not be read.

Research link: Layer 7 (bifibration over sets, pushouts along free functors, local presentability) is the categorical input of Muro 2015 and of Lurie's HTT §A.3.2 for the Dwyer–Kan model structure on enriched categories, with Kelly–Lack 2001; Layers 1–6 are the standard theory of Kelly's book. Rests on the README's references and on Muro §2, §5 and HTT §A.3.2 as read.

## Not verifiable

- Kelly, every cited section, equation and Thm 4.85: the reprint is on the journal's site, which the project's source service does not classify as a legal place.
- Kelly–Lack, Thm 4.5 (§7.2.2): same site.
- Hovey, Defs 4.1.6, 4.1.12, 4.1.13 (§4.2.1): no legal copy held.
- Dwyer–Kan, §7 (§7.1.2): paywalled, cited by locator only.

## Source issues

- none

## For the human reviewers

- **Not tested.** Kelly, *Basic Concepts of Enriched Category Theory*, carries 26 of 31 locator groups; its text and contents could not be read, so wording and arrangement (Layers 1–6) were not compared with it.
- **Licence.** The Kelly reprint and the Kelly–Lack article are on the journal's own site `tac.mta.ca`, which the source service does not classify; whether it counts as a publisher open archive is yours to decide.
- **Scope.** Open pull request #2269 plans tensors and cotensors (its ModelCategories §8.2.1) and colimits and presentability of `Cat_S` (its SimplicialCategories §5.2.1); this series announces it will supersede #2269. Which lands is yours to decide.
- **Scope.** This folder was reviewed and accepted under pull request #4664 at an identical text; it now also sits in #4663 through a commit titled for #4664. Which pull request carries it is yours to decide.
