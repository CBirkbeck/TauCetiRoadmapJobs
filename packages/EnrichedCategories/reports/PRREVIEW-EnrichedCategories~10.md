# Review of EnrichedCategories (pull request #5440 at 73d024a)

**Verdict:** accepted

**Summary.** Accepted. A full pass over the mathematics found no false, misstated or unsupported statement. The two stated headline theorems elaborate with every hypothesis the README gives, and the proof route of §7.2.2 checks step by step against ModelCategoryTheory, Part AccessibleLimits §5.2.2 on main. There are four small corrections and no format notes, none of them blocking:
- GeneralizedCohomology §G2.11 plans the simplicial case of §3.2.1, §3.3.1 and §6.2.1, and the Scope section does not record this.
- One Check of §7.2 claims more for `V` sets than §7.2.2 gives.
- The needs line of §8.1.4 omits the closed symmetric structure on cochain complexes.
- The pull request's title and description do not say that it adds this roadmap.

Kelly's book carries most of the locators and still could not be read, so its wording and arrangement are left to the human reviewers.

## C01 — The Scope section does not say that GeneralizedCohomology §G2.11 plans the simplicial case of the functor `V`-category, the Yoneda embedding and the adjoints of restriction

Without that sentence, a reader of either roadmap cannot tell that the case `V` simplicial sets of §3.2.1, §3.3.1 and §6.2.1 is planned twice. When G2.11 is implemented, it would build its own simplicial functor categories rather than specialising these.

GeneralizedCohomology on main, §G2.11, paragraph "Enriched diagram foundations before straightening" (lines 1083–1092), plans for a small simplicial category `C` "free/evaluation and enriched Kan-extension adjunctions". It also says, of Mathlib's `enrichedHom`: "Extend it to simplicial enriched indices and prove agreement on the ordinary specialization". At line 1122 it plans "the enriched Yoneda embedding into the projective Kan-presheaf model". These are §3.2.1 (whose last sentence is the same agreement with `enrichedHom`), §6.2.1 and §3.3.1 at `V = SSet`. The Scope section (lines 512–516) records the same situation for §7.2.2 and §7.2.3 only. Extending that sentence settles it, for example: "… and its enriched diagram foundations plan, for simplicial indices, the functor `V`-category, the enriched Yoneda embedding and the adjoints of restriction, which §3.2.1, §3.3.1 and §6.2.1 state for every `V`."

## C02 — The first Check of §7.2 attributes to §7.2.2 a stronger conclusion for `V` sets than §7.2.2 gives

The Check reads: "For `V` sets these are the statements that the category of small categories is locally finitely presentable …" (lines 424–425). For `V` sets, §7.2.2 says only that `Cat` is locally presentable, and its route gives no better than ℵ₁: the route takes `κ` uncountable. That choice is forced, because the free category on one loop has endomorphism set ℕ, so the monad does not preserve finitely presentable graphs. AccessibleLimits draws the same conclusion in its own example (main, line 456: "ℵ₁-accessible … hence locally ℵ₁-presentable"). `Cat` is in fact locally finitely presentable, so nothing false is asserted, but a reader who specialises §7.2.2 does not obtain that. Suggested wording: "For `V` sets §7.2.2 gives that the category of small categories is locally presentable (it is in fact locally finitely presentable, which the uncountable `κ` of the route does not reach), and §7.2.3 that adjoining a morphism …".

## C03 — The needs line of §8.1.4 omits the closed symmetric monoidal structure on cochain complexes that instantiating Layer 3 requires

§8.1.4 applies §3.2.1 and §3.3.1 at `V` cochain complexes of `R`-modules, and Layers 2–6 take `V` to be `SymmetricCategory` and `MonoidalClosed`. At the pin Mathlib has neither structure on `CochainComplex`: `Algebra/Homology/` contains no braided, symmetric or closed instance. Tau Ceti has the Koszul symmetry `TauCeti.koszulSymmetricCategory` (`TauCeti/Algebra/Homology/Monoidal/Braiding.lean`) and the adjunctions `TauCeti.tensorLeftInternalHomComplexAdjunction` (`TauCeti/Algebra/Homology/InternalHomComplex/Adjunction.lean`). It has no `MonoidalClosed` instance on cochain complexes.

The sign convention matters here: `[C, D]` has to be built with the Koszul symmetry for it to match `DGFunctor.instDGCategory`. The needs line (line 463) cites only `DGCategory`. Adding both declarations to that line and to the Tau Ceti contracts would tell an implementer where the structure lives and that the closed instance is assembled from the adjunctions.

## C04 — The pull request's title and description do not say that it adds the roadmap EnrichedCategories

The title is "Roadmap: Model Category Theory, combining #4661 through #4667". The description refers the reader to the original pull requests. Neither says that the change adds a new top-level roadmap, `TauCetiRoadmap/EnrichedCategories/` (three files, 816 lines), outside the ModelCategoryTheory family, with a supplier citation of ModelCategoryTheory, Part AccessibleLimits §5.2.2 on main.

The subject of the combining commit, "Roadmap: ModelCategoryTheory Parts 4–9 and EnrichedCategories (total of #4661–#4667)", would serve as the title. One more sentence in the description would cover the rest: "It also adds the roadmap EnrichedCategories (new, outside the ModelCategoryTheory family), which uses Part AccessibleLimits §5.2.2."

## Questions for the author

- §7.2.2 (line 397) takes from Kelly–Lack, Prop. 2.4 a regular `κ` such that `V` is locally κ-presentable, `𝟙_ V` is κ-presentable and κ-presentable objects are closed under `⊗`, for `V` not assumed symmetric. Does Prop. 2.4 state it without symmetry? The article's host is not one the source service reads. The fact holds at this generality: take `κ ≥ λ` uncountable regular with `𝟙_ V` and the tensors of λ-presentables κ-presentable; κ-presentables are retracts of κ-small colimits of λ-presentables, and `⊗` preserves these. So only the wording of the citation is in question.

## Previous findings

- C01 of the previous review (the title does not name this roadmap): not repaired. The new pull request's title, "Roadmap: Model Category Theory, combining #4661 through #4667", still does not name it (C04 above).
- The previous question on Kelly–Lack, Prop. 2.4: the text is unchanged and the question stands (above).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Conventions: `V`-natural = `GradedNatTrans` at `𝟙_ (Center V)` | Mathlib `Center.tensorUnit_β`; the field `naturality` | half-braiding `λ_ U ≪≫ (ρ_ U).symm` (rfl); square reads `α_Y ∘ F f = G f ∘ α_X` | Kelly's square | none |
| Conventions Check, `A = k[x]/(x²)`, `B = M₂(k) ⊗ A` | `Z⁰(B)`; commutant of `e₁₁ ⊗ x` | underlying: all of `M₂(k)` (commute with `k·I`); `V`-natural: `m e₁₁ = e₁₁ m`, diagonal | true | none |
| 1.1 (§1.1.1, §1.1.2) | braided `V`; `V = Ab`; `V = Ch(k)` | `braiding_tensorUnit_left`: `β_{𝟙,X} = λ ≫ ρ⁻¹`, same square; `ℤ` separator: bijective; `k[0]` not: Check above non-surjective | true | none |
| 1.2 (§1.2.1, §1.2.2) | `V = Set`; `Hom(𝟙, −)`; `Ab → Set` | product of categories, `(C×D)ᵒᵖ = Cᵒᵖ×Dᵒᵖ`; base change along `Hom(𝟙,−)` is the underlying category (HTT Rem. A.1.4.3) | true | none |
| 1.3 (§1.3.1) | one-object Ab-categories; `k`, `M₂(k)` | `V`-equivalence ⇔ ring iso; dimensions 1 and 4, Morita equivalent; `forget.map f = f ≫ F.map` bijective | true | none |
| 2.2 (§2.2.1) | `V = Ab`, ring `R`, module `M`; `V = Set` | `Nat(R, M) ≅ M = Ab(ℤ, M)`; ordinary Yoneda | true | none |
| 3.1 (§3.1.1) | `C` empty; `C` the unit `V`-category | end = terminal; equalizer of `T(∗,∗) ⇉ [𝟙, T(∗,∗)]` (equal maps) = `T(∗,∗)`; `ihom K` right adjoint commutes with ends | true | none |
| 3.2 (§3.2.1, §3.2.2) | free `V`-category, `V = Ab`; `V = Ch(k)` | homs `ℤ[J(i,j)]`, `(J(i,j)·𝟙)⊗(J(j,l)·𝟙) ≅ (J(i,j)×J(j,l))·𝟙` by closedness; `Z⁰` of hom = `V`-natural | true | none |
| 3.3 (§3.3.1) | `V = Ab`, ring `R`; unit `V`-category | `Hom_R(R, M) ≅ M`; `[𝟙, V] ≅ V`, `ihom 𝟙 F ≅ F` | true | none |
| 4.1 (§4.1.1) and its Checks | `V` itself; groups; one-object `R`, `K = ℤ/2` | `ihom (K⊗X) Y ≅ ihom X (ihom K Y)`, symmetric needed and assumed; free product / product; `Hom(ℤ/2, ℤ) = 0 ≇ ℤ`, `𝔽₂` works | true | none |
| 4.2 (§4.2.1–§4.2.3) | Kelly Thm 4.85 direction; `V = Ab`, `F = Hom(ℤ/2,−)`, `X = ℤ` | `V(K, B(b,Ga)) ≅ V(K, A(Fb,a))` via cotensors, only `A` cotensored needed; `K ⊙ FX = 0`, `F(K ⊙ X) = ℤ/2` | true; hypotheses stronger than needed | none |
| 5.1 (§5.1.1, §5.1.2) | `J` unit, `W = K`; representable weight | `{K, F} = K ⋔ F∗` (the Check); `{J(j,−), F} ≅ F j` | true | none |
| 5.2 (§5.2.1–§5.2.3) | §5.2.2 formula; sSet cospan weight `Δ[0]→Δ[1]←Δ[0]` | `C(X, ∫ Wj ⋔ Fj) ≅ ∫[Wj, C(X,Fj)]`; triples `(x, γ, y)`, `γ(0)=f x`, `γ(1)=g y`: path-object homotopy pullback; constant `Δ[0]`: pullback | true | none |
| 6.1 (§6.1.1) | `u` identity; `u` fully faithful | `C(−,c') ∗ F ≅ F c'`; `(Lan F)(u c) = C(−,c) ∗ F ≅ F c` | true | none |
| 6.2 (§6.2.1, §6.2.2) | `C` empty; `V = Set`, `C` a point | `u_!` gives the initial functor, homs terminal; cocontinuous `Set → D` ≃ objects of `D`; `F ≅ F ∗ Y` | true | none |
| 7.1 (§7.1.1, §7.1.2) | `V = Set`; injective `f`; reflexive pairs of monoids | one loop gives `ℕ`; Muro (2.7): `∅` off diagonal, `𝟙` on new objects; `⊗_S` preserves reflexive coequalizers each variable, computed on homs | true | none |
| 7.2 (§7.2.1–§7.2.3) and second Check | coproducts; `V = Ab`, `K = 0`, `L = ℤ`, `R = ℤ[t]` | block-disjoint union with `∅` between blocks (`∅⊗X ≅ ∅`); pushout `R ∗ ℤ[x]`, `ℤ⟨t,x⟩ ≠ ℤ[t,x]`; `[1]_K` homs `(𝟙, K, ∅, 𝟙)` = HTT's `[1]_A` | true | none |
| §7.2.2 route | `|Ob| < κ`, path length `n`; `κ = ℵ₀` control | `|Ob|^(n−1) < κ`, countably many `n`, `κ` uncountable regular: fewer than κ summands; `ℵ₀`: one loop gives infinite hom | true; uncountable needed and stated | none |
| §7.2 first Check (C02) | `V = Set` through §7.2.2; AccessibleLimits, Examples | route gives ℵ₁ at best; AccessibleLimits: "locally ℵ₁-presentable"; `Cat` is in fact l.f.p. | Check overstates the specialisation | C02 |
| §8.1.4 (C03) | instances on `CochainComplex` at the pin | Mathlib: none; Tau Ceti: `koszulSymmetricCategory`, `tensorLeftInternalHomComplexAdjunction`, no `MonoidalClosed` | prerequisite uncited | C03 |
| Scope against G2.11 (C01) | main lines 1083–1092, 1122 | simplicial `enrichedHom` extension, enriched Kan-extension adjunctions, enriched Yoneda = §3.2.1, §6.2.1, §3.3.1 at `V = SSet` | unrecorded double plan | C01 |
| Headline 1 (§3.2, §3.3) | Lean | needs the end-based `[C, D]`, a construction; named in the module docstring | not statable; correctly declared | none |
| Headline 2 (§4.2) | Lean | correspondence of structures, needs `HasTensors`, `HasCotensors` and the inverse constructions; named in docstring | not statable without an ad hoc encoding | none |
| Headline 3 (§6.2) | Lean | needs `[C', D]`; named in docstring | not statable; correctly declared | none |
| Headline 4a `hasColimits_enrichedCat` | `#check @`; `infer_instance`; `V` terminal, `V = Set` | all instance arguments present, conclusion on `EnrichedCat.category`; probe fails (no instance); `EnrichedCat ≃ Type u`, `Cat` | true, not padding | none |
| Headline 4b `isLocallyPresentable_enrichedCat` | `#check @`; `infer_instance` | `IsLocallyPresentable.{u}` on `V`, conclusion `IsLocallyPresentable.{u, u, max (u+1) v}`; probe fails | true, not padding | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.2.2 | ModelCategoryTheory, Part AccessibleLimits §5.2.2 | yes, on main (line 331) | yes: under `(κ, λ)` with `T` preserving κ-presentables, algebras for a monad are κ-accessible | `(κ, ℵ₀)`: `κ` regular uncountable, graphs locally κ-presentable, `T` preserves filtered colimits and κ-presentables; route supplies each |
| Layer 7 Dependencies; supplier contracts | Part AccessibleLimits §5.2.2 | yes, on main | yes | the same use |
| Scope | GeneralizedCohomology §G2.11 | yes, on main (and at the head of the open revision of GeneralizedCohomology, unchanged there) | yes for §7.2.2, §7.2.3 | not a supplier; C01 |
| Scope | ModelCategoryTheory, Part ReedyCategories §2.1.1 | yes, this pull request (line 146) | yes: `W ∗_A X` for ordinary cocomplete `M` | not a supplier |
| Downstream consumers | Parts MonoidalModelCategories, EnrichedHomotopyTheory, BousfieldLocalization | yes, this pull request | their needs lines cite exactly the sections listed | consumers |

- Downstream use: local presentability of small `V`-categories (§7.2.2; README Summary headline 4; consumed by Part EnrichedHomotopyTheory §2.x), 7 clauses: `V` monoidal → Mathlib `MonoidalCategory`; locally presentable → Mathlib `IsLocallyPresentable`; `⊗` cocontinuous → Mathlib `PreservesColimits (tensorLeft X)`, `(tensorRight X)`; small `V`-categories → Tau Ceti `EnrichedCat.category`; monad and algebras → §7.1.1; cocompleteness → §7.2.1; accessibility of algebras → AccessibleLimits §5.2.2. Stated in `Suggested.lean`.
- Downstream use: tensored and cotensored `V`-categories as closed actions (§4.2.1; headline 2; consumed by Part MonoidalModelCategories), 6 clauses: `V` symmetric monoidal closed → Mathlib `SymmetricCategory`, `MonoidalClosed`; tensors and cotensors → §4.1.1; action → Mathlib `MonoidalLeftAction`; right adjoints → Mathlib `Adjunction`; enrichment with given underlying category → Mathlib `EnrichedOrdinaryCategory`; uniqueness → §2.2.1. Not stated; the docstring names it.
- Downstream use: adjoints of restriction (§6.2.1; headline 3; consumed by Parts EnrichedHomotopyTheory and BousfieldLocalization), 6 clauses: `u` between small `V`-categories → Mathlib `EnrichedFunctor`; `[C', D]` → §3.2.1; small weighted (co)limits in `D` → §5.2.2 from cotensors and Mathlib `HasConicalLimitsOfShape`; `u_!` → §6.1.1; `V`-adjunction → §1.3.1, §2.2.1; fully faithful → §1.3.1. Not stated; the docstring names it.
- Source locators checked against the text: 9. Muro §2 (fibration (2.1)–(2.2), Muro line 232–247; Def. 2.4, (2.5), Prop. 2.6, line 278–304; colimits through fibres, line 305–313), Muro §5 (line 622–637), HTT Rem. A.1.4.3 (line 36949–36963), HTT §A.1.4 tensors (line 37007–37023), HTT §A.3.2 `[1]_A` and the proof of Prop. A.3.2.4 (line 39917–40015).
- Library declarations opened at the pins: Mathlib `GradedNatTrans`, `EnrichedNatTrans`, `EnrichedFunctor.category` (`Enriched/Basic.lean`); `Center.tensorUnit_β` (`Monoidal/Center.lean`); `braiding_tensorUnit_left` (`Monoidal/Braided/Basic.lean`); `Enriched.HasConicalLimit` (`Enriched/Limits/HasConicalLimits.lean`); 45 Mathlib names of the contracts by `#check` (all resolve, `HasConicalLimit` in namespace `Enriched`). Tau Ceti `EnrichedCat.category`, `bicategory.strict`; `UnitGradedNatTrans` (+`id`, `comp`, `toOrdinary`); `tensorEnrichedCategory`; `DGCategory`, `DGFunctor.instDGCategory`, `dgYoneda`; the pointed and spectral tensors, cotensors and adjunctions of §8.1.5 (all thirteen); `koszulSymmetricCategory`, `tensorLeftInternalHomComplexAdjunction`.
- Ownership: the open pull requests were searched for enriched functor categories, weighted limits, enriched Yoneda, tensored and cotensored categories, free `V`-categories and Kelly–Lack; only consumers and the planned items named in C01 turned up. No `Suggested.lean` declaration shares a fully qualified name with a roadmap I could read.
- Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; the one note (a bare `import Mathlib`) is form only. The only other changes of the pull request are the ModelCategoryTheory folders and their family index, which are its own.
- Elaboration: `lake env lean` on `Suggested.lean` gives six `sorry` warnings (lines 140, 192, 200, 209, 217, 225, all theorems) and no error. It has no `set_option` and no admitted data. `#check @` was run on the six sorried theorems and on `whiskerLeft` and `toEnrichedNatTrans`, and the elaborated types of all seventeen declarations were compared with the README: every instance binder is present, and the leads that report binders as "dropped" are false. One-tactic probes: `infer_instance` fails on both headlines, and `simp` fails on `vcompApp_naturality` and `full_and_faithful_forget`. `toEnrichedNatTrans_injective` closes by extensionality, as its docstring says (marked as a sanity check).

Overlap check: read GeneralizedCohomology, ModelCategories, WeakFactorizationSystems and AccessibleLimits on main. Also read InfinityCategoryFoundations and Straightening (open revision of GeneralizedCohomology and the ∞-category family), PresentableInfinityCategories, AdjunctionsAndLocalizations, PresheavesAndCompletions (∞-category family) and LocalizationOfDGCategories. GeneralizedCohomology §G2.11 plans the simplicial case of §3.2.1, §3.3.1, §6.2.1, §7.2.2 and §7.2.3; this roadmap owns the general base (C01). InfinityCategoryFoundations §1.0.4 cites §7.2.1 (a consumer). The ∞-category Parts and LocalizationOfDGCategories plan nothing shared. Part ReedyCategories owns the set-weighted `W ∗_A X`, as the Scope says.

Source independence: 10 passages compared with 2 sources (HTT, Muro), none shared beyond forced phrases: §1.2.2, §4.1.1, the Conventions' `V`-natural transformations, §7.1.1, §7.1.2, §7.2.1 and its route, §7.2.3 twice, and the two docstrings of Layer 7. The largest share is Kelly, 31 of 44 locators. Contents were compared with Kelly only through the section numbers the README cites, because its text is unreadable: Layers 1–2 ↔ Ch. 1, 3 ↔ Ch. 2, 4–5 ↔ Ch. 3, 6 ↔ §§4.1–4.4. This is not one to one, and the needs lines of §2.1.1, §3.1.1, §5.1.1 and §6.1.1 force the order. Layers 7–8 have no Kelly counterpart. Result: independent as far as checked.

Research link: Layer 7 is the categorical input of Muro (2015) and of Lurie, HTT §A.3.2, for the Dwyer–Kan model structure on enriched categories, with Kelly–Lack (2001). Layer 7 covers the bifibration over sets, pushouts along free `V`-functors and local presentability. Layers 1–6 are Kelly's theory, which Parts MonoidalModelCategories and EnrichedHomotopyTheory use. This rests on the README's references and on Muro §2, §5 and HTT §A.3.2 as read.

## Not verifiable

- Kelly, every locator (§§1.2–1.11 with (1.7)–(1.9), §§2.1–2.5, §§3.1–3.4 with (3.14), §3.7, §3.8, §3.10, §§4.1–4.4, Thm 4.85): the reprint's host, tac.mta.ca, is in no licence class of the source service (tried again this round), and no other legal copy is known. This covers the sampled 1.1, 1.3, 2.2, 3.1–3.3, 5.1, 5.2, 6.1 and 6.2 and part of 1.2, 4.1, 4.2. Those statements were checked as mathematics (table).
- Kelly–Lack, Prop. 2.4, Thm 3.3, Lemmas 4.2, 4.3, Prop. 4.4, Thm 4.5 (§7.2.2): same host.
- Hovey, Defs 4.1.6, 4.1.12, 4.1.13 (§4.2.1): AMS monograph, no legal copy.
- Dwyer–Kan, §7 (§7.1.2): paywalled, recorded as uncertified.
- Muro's numbering in the journal version: only arXiv v4 was read.

## Source issues

- none

## For the human reviewers

- **Not tested.** Kelly, *Basic Concepts of Enriched Category Theory*, carries 31 of the 44 locators. Its text and table of contents could not be read, so the wording and arrangement of Layers 1–6 were not compared with it, except through the section numbers the README cites.
- **Licence.** The Kelly reprint and the Kelly–Lack article are on the journal's own site, tac.mta.ca, which the source service does not classify. Whether that site counts as a publisher's open archive is yours to decide.
- **Scope.** The description says that #4661–#4667 were merged into one another's branches and that this pull request collects them. This folder's text and pins are those the earlier AI review under #4663 accepted. Whether that history carries over to this pull request is yours to decide.
