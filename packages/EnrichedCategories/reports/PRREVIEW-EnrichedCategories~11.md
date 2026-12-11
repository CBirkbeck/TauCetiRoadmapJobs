# Review of EnrichedCategories (pull request #5440 at 73d024a)

**Verdict:** accepted

**Summary.** Accepted. A full pass over every statement found none that is false, misstated or unsupported, and this round Kelly's book was read, so its locators, wording and table of contents were checked for the first time. The two headline theorems that can be stated elaborate with the hypotheses the README gives, and the route of §7.2.2 meets the hypotheses of ModelCategoryTheory, Part AccessibleLimits §5.2.2 on main. There are four small corrections and no format notes, none blocking:
- §1.3.1 cites Kelly §1.11 for a statement made for `V` monoidal, while Kelly's proof uses the representability criterion of §2.2.1.
- The Scope section does not record that GeneralizedCohomology §G2.11 plans the simplicial case of §3.2.1, §3.3.1 and §6.2.1.
- One Check of §7.2 claims more for `V` sets than §7.2.2 states.
- The needs line of §8.1.4 omits the closed symmetric structure on cochain complexes.

Kelly–Lack and Hovey could not be read; the licence status of the journal site that hosts Kelly and Kelly–Lack is left to the human reviewers.

## C01 — §1.3.1 states the characterisation of `V`-equivalences for `V` monoidal, but the proof at its locator needs closed `V` and §2.2.1

An implementer who follows the citation cannot carry out Kelly's argument inside Layer 1. Kelly §1.11 proves "fully faithful and essentially surjective implies equivalence" by observing that `A(S B, A) ⟶ B(B, T A)` is an isomorphism `V`-natural in `A`, "so that `S` becomes automatically a `V`-functor left adjoint to `T`" (Kelly line 1151–1154). That step is the representability criterion for adjoints, which is §2.2.1 here: Layer 2, `V` symmetric monoidal closed. The needs line of §1.3.1 (line 135) lists only §1.1.1 and §1.1.2, and the Conventions give Layer 1 `V` monoidal only.

The statement is true as written. For `V` monoidal, choose `G Y` and an isomorphism `η_Y : Y ≅ F (G Y)` in the underlying category, and define `G` on hom objects by `D(Y, Y') ≅ 𝟙 ⊗ D(Y, Y') ⊗ 𝟙 ⟶ D(F G Y, Y) ⊗ D(Y, Y') ⊗ D(Y', F G Y') ⟶ D(F G Y, F G Y') ≅ C(G Y, G Y')`; only unitors are used. One clause would settle it, for example: "(Kelly, §1.11, where the quasi-inverse is obtained from §2.2.1 for closed `V`; for `V` monoidal it is built directly by conjugating with the chosen isomorphisms.)"

## C02 — The Scope section does not say that GeneralizedCohomology §G2.11 plans the simplicial case of the functor `V`-category, the Yoneda embedding and the adjoints of restriction

Without that sentence a reader of either roadmap cannot tell that the case `V` simplicial sets of §3.2.1, §3.3.1 and §6.2.1 is planned twice, and an implementer of G2.11 would build simplicial functor categories of their own rather than specialise these.

GeneralizedCohomology on main, §G2.11, paragraph "Enriched diagram foundations before straightening", plans for a small simplicial category `C` "free/evaluation and enriched Kan-extension adjunctions", says of Mathlib's `enrichedHom` "Extend it to simplicial enriched indices and prove agreement on the ordinary specialization", and plans "the enriched Yoneda embedding into the projective Kan-presheaf model". These are §3.2.1 (whose last sentence is the same agreement with `enrichedHom`), §6.2.1 and §3.3.1 at `V` simplicial sets. The Scope section (lines 512–516) records the same situation for §7.2.2 and §7.2.3 only. Extending that sentence is enough, for example: "… and its enriched diagram foundations plan, for simplicial indices, the functor `V`-category, the enriched Yoneda embedding and the adjoints of restriction, which §3.2.1, §3.3.1 and §6.2.1 state for every `V`."

## C03 — The first Check of §7.2 attributes to §7.2.2 a stronger conclusion for `V` sets than §7.2.2 states

The Check reads "For `V` sets these are the statements that the category of small categories is locally finitely presentable …" (lines 424–425). §7.2.2 states local presentability with no cardinal, and its route takes `κ` uncountable; that choice is forced, since the free category on one loop has endomorphism set `ℕ`, so the monad does not preserve finitely presentable graphs. The category of small categories is locally finitely presentable, so nothing false is said, but a reader who specialises §7.2.2 does not obtain it. Suggested wording: "For `V` sets §7.2.2 gives that the category of small categories is locally presentable (it is in fact locally finitely presentable, which the uncountable `κ` of the route does not reach), and §7.2.3 that adjoining a morphism …".

## C04 — The needs line of §8.1.4 omits the closed symmetric monoidal structure on cochain complexes that instantiating Layer 3 requires

§8.1.4 applies §3.2.1 and §3.3.1 at `V` cochain complexes of `R`-modules, and Layers 2–6 take `V` to be `SymmetricCategory` and `MonoidalClosed`. At the pins neither library has a `MonoidalClosed` instance on `CochainComplex (ModuleCat R) ℤ`. Tau Ceti has the Koszul symmetry `TauCeti.koszulSymmetricCategory` (`TauCeti/Algebra/Homology/Monoidal/Braiding.lean`) and the adjunction `TauCeti.tensorLeftInternalHomComplexAdjunction` (`TauCeti/Algebra/Homology/InternalHomComplex/Adjunction.lean`), from which the closed instance is assembled.

The sign convention matters: `[C, D]` has to be formed with the Koszul symmetry to match `TauCeti.DGFunctor.instDGCategory`. The needs line (line 463) cites only `DGCategory`. Adding the two declarations to that line and to the Tau Ceti contracts tells an implementer where the structure lives and that the closed instance is still to be assembled.

## Questions for the author

- §7.2.2 (line 397) takes from Kelly–Lack, Prop. 2.4 a regular `κ` for which `V` is locally κ-presentable, `𝟙_ V` is κ-presentable and κ-presentable objects are closed under `⊗`, for `V` not assumed symmetric, and says its proof allows `κ` uncountable. Does Prop. 2.4 state this without symmetry? The article could not be read. The fact holds at this generality (take `κ ≥ λ` uncountable regular with `𝟙_ V` and the tensors of λ-presentables κ-presentable; κ-presentables are retracts of κ-small colimits of λ-presentables, which `⊗` preserves in each variable), so only the wording of the citation is in question.

## Previous findings

- C01 of the previous review (Scope and G2.11): not repaired, the text is unchanged; C02 above.
- C02 of the previous review (first Check of §7.2): not repaired; C03 above.
- C03 of the previous review (needs line of §8.1.4): not repaired; C04 above.
- C04 of the previous review (title and description): the description read this round lists "EnrichedCategories (`EnrichedCategories`, with its own `metadata.toml`)" among the seven new roadmaps, which the head confirms (three files, 816 lines). Not raised again.
- The previous question on Kelly–Lack, Prop. 2.4: unchanged, kept above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Conventions: `V`-natural = `GradedNatTrans` at `𝟙_ (Center V)` | Mathlib `Center.tensorUnit_β`; Kelly (1.7) | half-braiding `λ_ U ≪≫ (ρ_ U).symm`; field `naturality` = Kelly's hexagon with `l⁻¹`, `r⁻¹` | same square | none |
| Conventions Check: `A = k[x]/(x²)`, `B = M₂(k) ⊗ A`, `x ↦ e₁₁ ⊗ x` | `Z⁰(B)`; commutant of `e₁₁` | underlying: `F(k)` scalars, all of `M₂(k)` commute; `V`-natural: `m e₁₁ = e₁₁ m`, diagonal only | true | none |
| 1.1 (§1.1.1, §1.1.2) | braided `V`; `𝟙` separator; `V = Ch(k)` | `β_{𝟙,U} = λ ≫ ρ⁻¹`, same components; maps `Hom ⟶ Hom` equal iff equal on all `𝟙 ⟶ Hom`; Kelly §1.3 "when V is faithful"; `Ch(k)`: Check above not surjective | true | none |
| 1.2 (§1.2.1, §1.2.2) | `V = Set`; `(Cᵒᵖ)ᵒᵖ`; `Hom(𝟙, −)` | product categories; double opposite composes with `β²`, identity iff symmetric (assumed); HTT Rem. A.1.4.3 base change, unit `𝟙 ⟶ G(𝟙) ⟶ G(Map)` | true | none |
| 1.3 (§1.3.1) | one-object `Ab`-categories `k`, `M₂(k)`; `V` monoidal only | equivalence ⇔ ring iso; dimensions 1 vs 4; direct quasi-inverse by conjugation uses unitors only; Kelly's proof uses representability | true; locator generality | C01 |
| 2.1 (§2.1.1, §2.1.2) | `V = Set`; `V = Ab`, ring `R` | hom functor `Cᵒᵖ × C ⟶ Set`; `R`–`R` bimodule `R`; needs symmetry, assumed in Layer 2 | true | none |
| 2.2 (§2.2.1) | `V = Ab`, ring `R`, module `M` | `Nat(R, M) ≅ M = Ab(ℤ, M)` | true | none |
| 3.1 (§3.1.1) | `C` empty; `C` unit `V`-category | end = terminal object; equalizer of two equal maps `T(∗,∗) ⇉ [𝟙, T(∗,∗)]` is `T(∗,∗)`; Kelly (2.8) Fubini | true | none |
| 3.2 (§3.2.1, §3.2.2) | free `V`-category, `V = Ab`; Kelly §2.5 | homs `ℤ[J(i,j)]`; `(E·𝟙) ⊗ (F·𝟙) ≅ (E×F)·𝟙` (Kelly (2.39)); end over free category = `∏_{i,j} ∏_{J(i,j)} D(Fi, Gj)` equalizer = `enrichedHom` | true | none |
| 3.3 (§3.3.1) | `V = Ab`, ring `R`; unit `V`-category | `Hom_R(R, M) ≅ M`; `[𝟙, V] ≅ V` | true | none |
| 4.1 (§4.1.1) and Checks | `V` itself; groups over sets; one-object `R`, `K = ℤ/2` | `[K,[L,Z]] ≅ [L⊗K, Z] ≅ [K⊗L, Z]` needs symmetry; free product / product; `Hom(ℤ/2, ℤ) = 0 ≇ ℤ`, `Hom(ℤ/2, 𝔽₂) = 𝔽₂` | true | none |
| 4.2 (§4.2.1–§4.2.3) | converse of §4.2.1; Kelly Thm 4.85 | `V(L, C(K⊙X, Y)) = C₀((L⊗K)⊙X, Y) = V(L, [K, C(X,Y)])`; underlying hom `C₀(𝟙⊙X, Y) ≅ C₀(X, Y)`; Thm 4.85 needs only the source cotensored | true; hypotheses stronger than needed | none |
| 5.1 (§5.1.1, §5.1.2) | `J` unit, `W = K`; representable weight | `{K, F} = K ⋔ F∗`; `{J(j,−), F} ≅ F j` | true | none |
| 5.2 (§5.2.1–§5.2.3) | §5.2.2 formula; cospan weight `Δ[0] ⟶ Δ[1] ⟵ Δ[0]` | `C(X, ∫ Wj ⋔ Fj) ≅ ∫ [Wj, C(X, Fj)]`; triples `(x, γ, y)` with `γ(0) = f x`, `γ(1) = g y`; constant weight: pullback | true | none |
| 6.1 (§6.1.1) | `u` identity; `u` fully faithful | `C(−, c') ∗ F ≅ F c'`; `(Lan F)(u c) = C'(u−, u c) ∗ F = C(−, c) ∗ F ≅ F c` | true | none |
| 6.2 (§6.2.1, §6.2.2) | `C` empty; `V = Set`, `C` a point; Kelly Thm 4.50, 4.51 | `u_!` = constant at initial object; cocontinuous `Set ⟶ D` ≃ objects of `D`; unit iso ⇒ `u_!` fully faithful | true | none |
| Summary headline 3 ("small limits and colimits") | conical vs underlying | for tensored and cotensored `C` the two notions agree (Kelly §3.8), so with §5.2.2 all weighted ones exist | unambiguous | none |
| 7.1 (§7.1.1, §7.1.2) | `V = Set`, one loop; split pairs; Muro §2 | free hom `ℕ`; `X ↦ X ⊗ X` preserves split coequalizers, so monadic once free monoid exists; `f_!` on graphs `∐_{f x' = x, f y' = y} M(x', y')` (Muro line 273) | true | none |
| 7.2 (§7.2.1, §7.2.3) and second Check | coproducts; `V = Ab`, `K = 0`, `L = ℤ`, `R = ℤ[t]` | off-diagonal blocks initial, `∅ ⊗ X ≅ ∅`; object pushout `{∗}`; `R ∗ ℤ[x]`, `ℤ⟨t, x⟩ ≠ ℤ[t, x]`; `[1]_K` = HTT's `[1]_A` (HTT line 39918) | true | none |
| §7.2.2 route | `|Ob| < κ`, path length `n`; `κ = ℵ₀` control; AccessibleLimits `(κ, λ)` | fewer than κ paths per length, countably many lengths, κ uncountable regular; `ℵ₀`: one loop gives infinite hom; `(κ, ℵ₀)`: graphs κ-accessible cocomplete, `T` finitary, preserves κ-presentables | true | none |
| §7.2 first Check | `V = Set` through §7.2.2 | statement: locally presentable, route ℵ₁ at best; Check says locally finitely presentable | Check overstates | C03 |
| §8.1.4 | instances on `CochainComplex (ModuleCat R) ℤ` at the pins | `DGCategory R C := EnrichedCategory (CochainComplex (ModuleCat R) ℤ) C` (abbrev); Koszul symmetric instance yes; `MonoidalClosed` instance none | prerequisite uncited | C04 |
| §8.1.5 | Tau Ceti instances on `PointedSSet` | `monoidalCategory`, `symmetricCategory`, `monoidalClosed` present; thirteen cited declarations present | carriers exist | none |
| Scope against G2.11 | GeneralizedCohomology on main | simplicial `enrichedHom` extension, enriched Kan-extension adjunctions, enriched Yoneda = §3.2.1, §6.2.1, §3.3.1 at `V = SSet` | unrecorded double plan | C02 |
| Headline 1 (§3.2, §3.3) | Lean | needs the end-based `[C, D]`, a construction; named in the module docstring | not statable; declared so | none |
| Headline 2 (§4.2) | Lean | a correspondence of structures with inverse constructions; named in docstring | not statable without an ad hoc encoding | none |
| Headline 3 (§6.2) | Lean | needs `[C', D]`; named in docstring | not statable; declared so | none |
| Headline 4a `hasColimits_enrichedCat` | `#check @`; `infer_instance`; `V` terminal; `V = Type u` | binders `HasColimits V`, both `PreservesColimits` present; probe fails; `EnrichedCat ≃ Type u`; `Cat.{u,u}`, both cocomplete | true, not padding | none |
| Headline 4b `isLocallyPresentable_enrichedCat` | `#check @`; `infer_instance` | `IsLocallyPresentable.{u}` on `V`; conclusion `IsLocallyPresentable.{u, u, max (u+1) v}`; probe fails | true, not padding | none |
| `toEnrichedNatTrans_bijective` | `#check @`; `simp` | `IsSeparator (𝟙_ V)` explicit hypothesis; `simp` makes no progress | matches §1.1.2 | none |
| `full_and_faithful_forget`, `vcompApp_naturality` | `simp` with unfolding | both leave the goal unsolved | not padding | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.2.2 | ModelCategoryTheory, Part AccessibleLimits §5.2.2 | yes, on main | yes: under `(κ, λ)` with `T` preserving κ-presentables, algebras for a monad are κ-accessible, presentables detected on underlying objects | route supplies `λ = ℵ₀`, κ-accessibility of graphs, finitary `T`, preservation of κ-presentables |
| Layer 7 Dependencies; supplier contracts | Part AccessibleLimits §5.2.2 | yes, on main | yes | same use; main already lists this roadmap as a consumer of §5.2.2 |
| Scope | GeneralizedCohomology §G2.11 | yes, on main | yes for §7.2.2, §7.2.3 | not a supplier; C02 |
| Scope | ModelCategoryTheory, Part ReedyCategories §2.1.1 | yes, this pull request | yes: `W ∗_A X` for `M` with small colimits, set-valued weights | not a supplier |
| Downstream consumers | Parts MonoidalModelCategories, EnrichedHomotopyTheory, BousfieldLocalization | yes, this pull request | their contracts list exactly §1.3.1, §2.2.1, §4.2.1, §4.2.2; §1.2.2, §3.2.1, §4.2.3, §6.2.1, §7.1.1, §7.1.2, §7.2.1–§7.2.3; §4.2.1, §4.2.2, §6.2.2 | consumers |

- Downstream use: local presentability of small `V`-categories (§7.2.2; Summary headline 4; used by Part EnrichedHomotopyTheory), 7 clauses: `V` monoidal → Mathlib `MonoidalCategory`; locally presentable → Mathlib `IsLocallyPresentable`; `⊗` cocontinuous → Mathlib `PreservesColimits (tensorLeft X)`, `(tensorRight X)`; small `V`-categories → Tau Ceti `EnrichedCat.category`; monad and algebras → §7.1.1; cocompleteness → §7.2.1; accessibility of algebras → AccessibleLimits §5.2.2. Stated in `Suggested.lean`; elaborates.
- Downstream use: tensored and cotensored `V`-categories as closed actions (§4.2.1; headline 2; used by Parts MonoidalModelCategories and BousfieldLocalization), 6 clauses: `V` symmetric monoidal closed → Mathlib `SymmetricCategory`, `MonoidalClosed`; tensors and cotensors → §4.1.1; action → Mathlib `MonoidalLeftAction`; right adjoints → Mathlib `Adjunction`; enrichment with given underlying category → Mathlib `EnrichedOrdinaryCategory`; uniqueness → §2.2.1. Not stated; the docstring names it.
- Downstream use: adjoints of restriction (§6.2.1; headline 3; used by Part EnrichedHomotopyTheory), 6 clauses: `u` between small `V`-categories → Mathlib `EnrichedFunctor`; `[C', D]` → §3.2.1; small weighted (co)limits in `D` → §5.2.2 with Mathlib `HasConicalLimitsOfShape`; `u_!` → §6.1.1; `V`-adjunction → §1.3.1, §2.2.1; fully faithful → §1.3.1. Not stated; the docstring names it.
- Source locators checked against the text: 27. Kelly (1.7)–(1.9) (Kelly line 492–511), §1.3 (line 520–554), §1.4, §§1.6–1.11 (equivalences at line 1146–1155), §§2.1–2.5 (Fubini (2.8) line 1318; free `V`-category line 1608–1632), §§3.1–3.4 with (3.14) (line 1768), §3.7 (line 2137–2160), §3.8, §3.10, §§4.1–4.4 (Thm 4.50, 4.51, line 2972–2990), Thm 4.85 (line 3414). Muro §2 with (2.5), Prop. 2.6 (Muro line 228–313), §5 (line 622). HTT Rem. A.1.4.3 (HTT line 36949), §A.1.4 tensors (line 37007), §A.3.2 `[1]_A` and the proof of Prop. A.3.2.4 (line 39917–40020).
- Library declarations opened at the pins: Mathlib `GradedNatTrans`, `EnrichedNatTrans`, `EnrichedFunctor.category`, `TransportEnrichment`, `ForgetEnrichment`, `enrichedCategoryTypeEquivCategory` (`CategoryTheory/Enriched/Basic.lean`); `EnrichedCat` and its `bicategory`; `EnrichedOrdinaryCategory`, `eHomEquiv`, `eHomFunctor`; `enrichedHom`, `functorEnrichedHom`; `HasConicalLimit`, `HasConicalLimitsOfShape`; `Center.tensorUnit_β`; `Bicategory.Strict`, `Bicategory.Adjunction`, `Bicategory.Equivalence`; `IsSeparator`; `MonoidalLeftAction`; `MonObj`, `Mon`; `end_`, `coend`; `WeightedCone`; `IsLocallyPresentable`; `Linear`, `Functor.Linear`; `enrichedCategorySelf`; the `SimplicialCategory` instance on `SimplicialObject D`. Tau Ceti `EnrichedCat.category`, `bicategory.strict`; `UnitGradedNatTrans` with `id`, `comp`, `toOrdinary`; `tensorEnrichedCategory`; `DGCategory`, `DGFunctor.instDGCategory`, `dgYoneda`; the thirteen declarations of §8.1.5; `koszulSymmetricCategory`, `tensorLeftInternalHomComplexAdjunction`.
- Ownership: the open pull requests and main were searched for enriched functor categories, weighted limits, enriched Yoneda, tensored and cotensored categories, free `V`-categories and Kelly–Lack. Outside this pull request only consumers (InfinityCategoryFoundations and Straightening cite §1.1.1 and §7.2.1) and the planned items of G2.11 turned up. No `Suggested.lean` declaration shares a fully qualified name with a roadmap that could be read.
- Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line. The pull request changes nothing outside this folder, the ModelCategoryTheory Parts it adds and their family index.
- Automatic checks: all passed; the one note (a bare `import Mathlib`) is form only.
- Elaboration: `lake env lean` on `Suggested.lean` gives six `sorry` warnings (lines 140, 192, 200, 209, 217, 225, all theorems) and no error; no `set_option`, no admitted data. `#check @` on the sorried theorems, `whiskerRight` and `IsEnrichedFullyFaithful`: every instance binder the README statement needs is present, so the leads reporting lost binders are false. One-tactic probes: `infer_instance` fails on both headlines; `simp` fails on `vcompApp_naturality`, `toEnrichedNatTrans_bijective` and `full_and_faithful_forget`. `toEnrichedNatTrans_injective` is marked as a sanity check in its docstring.

Overlap check: read GeneralizedCohomology, ModelCategories, WeakFactorizationSystems and AccessibleLimits on main, and Straightening, InfinityCategoryFoundations, PresentableInfinityCategories, AdjunctionsAndLocalizations and PresheavesAndCompletions among the open ones. GeneralizedCohomology §G2.11 plans the simplicial case of §3.2.1, §3.3.1, §6.2.1, §7.2.2 and §7.2.3; this roadmap owns the general base and the Scope should say so for all five (C02). Part ReedyCategories owns the set-weighted `W ∗_A X`, as the Scope says. The others are consumers or share nothing.

Source independence: 10 passages compared with 3 sources (Kelly, HTT, Muro), none shared beyond forced definitions: §1.1.2, §1.3.1, the free `V`-category of §3.2.1, §4.1.1, the last clause of §4.2.2, §1.2.2, §7.1.2, the route of §7.2.1, §7.2.3 and the docstring of `CenterUnitGradedNatTrans`. Largest share Kelly, 28 of 41 citations. Contents compared with Kelly: Layers 1–2 ↔ Ch. 1, Layer 3 ↔ Ch. 2, Layers 4–5 ↔ Ch. 3 with §3.7 moved ahead of §§3.1–3.4, Layer 6 ↔ §§4.1–4.4 of ten; Layers 7–8 and the closed actions of §4.2 have no counterpart; Ch. 5–6 are excluded. Not one to one, and the needs lines of §3.1.1, §3.2.1, §5.1.1 and §6.1.1 force the order: independent. Kelly–Lack and Hovey were not read.

Research link: Layer 7 is the categorical input of Muro (2015) and Lurie, HTT §A.3.2, for the Dwyer–Kan model structure on enriched categories, with Kelly–Lack (2001) for local presentability; Layers 1–6 are Kelly's theory, used by Parts MonoidalModelCategories and EnrichedHomotopyTheory. Rests on the README's references and on Kelly, Muro §2, §5 and HTT §A.3.2 as read.

## Not verifiable

- Kelly–Lack, Prop. 2.4, Thm 3.3, Lemmas 4.2, 4.3, Prop. 4.4, Thm 4.5 (§7.2.2): the journal's site is in no licence class of the source service, the DOI's landing page returns 404, and no other legal copy was found. The route of §7.2.2 was checked as mathematics.
- Hovey, Defs 4.1.6, 4.1.12, 4.1.13 (§4.2.1): AMS monograph, no legal copy. §4.2.1 was checked as mathematics.
- Dwyer–Kan, §7 (§7.1.2): paywalled, recorded as uncertified.
- Muro's numbering in the journal version: only arXiv v4 was read.

## Source issues

- none

## For the human reviewers

- **Licence.** Kelly's book was read from a copy the sources cache holds, taken from the journal's reprint page (tac.mta.ca). The source service puts that site in no licence class, so Kelly–Lack on the same site was not fetched. Whether the site counts as a publisher's open archive is yours to decide.
- **Not tested.** Kelly–Lack (6 locators, all of §7.2.2's citations) and Hovey (3 definitions, §4.2.1) were not read; their wording was not compared.
- **Scope.** The description says #4661–#4667 were merged into one another's branches, that this pull request collects them, and that this folder was approved in #4664. Whether that approval carries over is yours to decide.
