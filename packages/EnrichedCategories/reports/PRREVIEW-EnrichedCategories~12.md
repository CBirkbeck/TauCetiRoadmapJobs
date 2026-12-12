# Review of EnrichedCategories (pull request #5440 at efc5d69)

**Verdict:** accepted

**Summary.** Accepted. A full pass over the mathematics found no false, misstated or unsupported statement, and this head repairs the three small corrections of the previous review that concerned the roadmap. Kelly's book, which the previous review could not read, was read this round, and every sampled Kelly locator supports its statement, including the new clause of §1.3.1 on the quasi-inverse. There is one small correction (the description does not say how this folder differs from the one approved earlier) and one format note, neither blocking. Kelly–Lack and Hovey remain unread; that and the licence status of the journal's site are left to the human reviewers.

## C01 — The description lists how five Parts differ from their approved folders, but not how EnrichedCategories does

The description says the pull request "collects the state of these pull requests when they were approved", and then gives a list of differences for Parts MonoidalModelCategories, ReedyCategories, EnrichedHomotopyTheory, BousfieldLocalization and KanQuillen. A reader concludes that EnrichedCategories is the approved folder unchanged. It is not: since the combining commit the README changed in four places (25 lines).

A paragraph in the form of the others would cover it, for example: "EnrichedCategories differs from the folder approved in #4664 as follows: §1.3.1 says that for `V` monoidal the quasi-inverse of a fully faithful, essentially surjective `V`-functor is built directly, where Kelly's §1.11 uses closedness; the first Check of §7.2 says that §7.2.2 gives local presentability only; the *Needs* line of §8.1.4 and the "From Tau Ceti" contract name `TauCeti.koszulSymmetricCategory` and `TauCeti.tensorLeftInternalHomComplexAdjunction`; the Scope section records that GeneralizedCohomology §G2.11 plans the simplicial case of §3.2.1, §3.3.1 and §6.2.1. No statement changes."

## N01 — Four names in code font in §4.1.1 are declared nowhere

`HasTensor K X`, `HasCotensor K X`, `HasTensors V C` and `HasCotensors V C` (§4.1.1, line 232) are in code font like the declared names of Layer 1, but `Suggested.lean` does not declare them, so a reader who searches for them finds nothing. Writing them as proposed names ("classes we call …") would tell the two kinds apart.

## Questions for the author

- §7.2.2 (line 398) takes from Kelly–Lack, Prop. 2.4 an uncountable regular `κ` with `V` locally κ-presentable, `𝟙_ V` κ-presentable and κ-presentable objects closed under `⊗`, for `V` not assumed symmetric. Does Prop. 2.4 state it without symmetry? The article could not be read (below). The fact holds at this generality by a direct argument, so only the wording of the citation is in question.

## Previous findings

- C01 of the previous review (Scope did not record that GeneralizedCohomology §G2.11 plans the simplicial case of §3.2.1, §3.3.1, §6.2.1): repaired. The Scope section now ends "The enriched diagram foundations of GeneralizedCohomology §G2.11 plan, for a small simplicial category of indices, the simplicial functor category … which §3.2.1, §3.3.1 and §6.2.1 state for every `V`." (lines 520–524); checked against GeneralizedCohomology on main, §2.11.
- C02 (first Check of §7.2 claimed local finite presentability from §7.2.2): repaired. It now reads "§7.2.2 gives that the category of small categories is locally presentable (it is in fact locally finitely presentable, which the uncountable `κ` of the route does not reach)" (lines 426–428).
- C03 (needs line of §8.1.4 omitted the closed symmetric structure on cochain complexes): repaired. The needs line (lines 465–467) and the "From Tau Ceti" contract (lines 561–565) name `koszulSymmetricCategory` and `tensorLeftInternalHomComplexAdjunction`; both exist at the pin, and no `MonoidalClosed` instance on cochain complexes exists in either library, as the contract says.
- C04 (title and description did not say that the pull request adds this roadmap): repaired in the description, which now lists "EnrichedCategories (`EnrichedCategories`, with its own `metadata.toml`)" among seven new roadmaps. The title is unchanged. What the description still omits is C01 above.
- The question on Kelly–Lack, Prop. 2.4: the text is unchanged and the question stands.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Conventions: `V`-natural = `GradedNatTrans` at `𝟙_ (Center V)` | Mathlib structure field; Kelly (1.7), Kelly line 492–506 | half-braiding `λ_ U ≪≫ (ρ_ U).symm` (definitions `id`, `whiskerLeft` elaborate against it); Kelly's square with `l⁻¹`, `r⁻¹` | same square | none |
| Conventions Check, `A = k[x]/(x²)`, `B = M₂(k) ⊗ A` | `F(x) = e₁₁ ⊗ x`, `F(x)² = 0`; commutant of `e₁₁` | underlying: all of `M₂(k)` (commute with scalars); `V`-natural: `m e₁₁ = e₁₁ m`, diagonal | true | none |
| 1.1 (§1.1.1, §1.1.2) | braided `V`; `𝟙` separator; `V = Ch(k)` | `β_{𝟙,X} = λ ≫ ρ⁻¹` (Tau Ceti proof uses `braiding_tensorUnit_left`); Kelly line 553–554: equivalent when `V₀(I,−)` faithful; Check above non-surjective | true | none |
| 1.2 (§1.2.1, §1.2.2) | Kelly §1.4; HTT Rem. A.1.4.3; `V → Set` | symmetric used for `(Aᵒᵖ)ᵒᵖ = A` (`c² = 1`), Kelly line 612–647; lax monoidal `G` gives `G(D)`, HTT line 36949–36963 | true | none |
| 1.3 (§1.3.1), new clause | one-object Ab-categories; `V` monoidal, not closed | Kelly line 1149–1155 uses representability (1.10, closed `V`); direct `G` on homs: conjugate by `φ_d`, apply `F⁻¹`; ring iso ⇔ equivalence | true; clause accurate | none |
| 2.1 (§2.1.1, §2.1.2) | `V` itself; Kelly §1.6–1.8 | `V(X,Y) = [X,Y]`, representables `A(A,−)` (Kelly line 756–770); extraordinary families §1.7 | true | none |
| 2.2 (§2.2.1) | `V = Ab`, ring `R`, module `M` | `Nat(R, M) ≅ M = Ab(ℤ, M)`; Kelly (1.46)–(1.47), (1.51), line 1112–1113 for adjoints by representability | true | none |
| 3.2 (§3.2.1, §3.2.2) | free `V`-category, `V = Ab`; `C` unit | homs `ℤ[J(i,j)]`, `(E×F)·I ≅ (E·I)⊗(F·I)` (Kelly (2.39)); `[I, D] ≅ D`; underlying category (2.16) | true | none |
| 3.3 (§3.3.1) | `V = Ab`, ring `R`; unit `V`-category | `Hom_R(R, M) ≅ M`; `[𝟙, F∗] ≅ F∗`; Kelly (2.31), (2.34) fully faithful | true | none |
| 4.1 (§4.1.1) and Checks | `V` itself; groups over sets; one-object `R`, `K = ℤ/2` | `K ⊗ X`, `[K, X]`; free product / product; `Hom(ℤ/2, ℤ) = 0 ≇ ℤ`, `Hom(ℤ/2, 𝔽₂) = 𝔽₂` | true | none |
| 4.2 (§4.2.1–§4.2.3) | action ⇒ enrichment; Kelly Thm 4.85 | `V(L, C(K⊙X,Y)) = C₀((L⊗K)⊙X, Y) = V(L, [K, C(X,Y)])`; 4.85 (Kelly line 3414–3419): left adjoint ⇔ `T₀` has one and cotensors preserved | true | none |
| 5.1 (§5.1.1, §5.1.2) | `J` unit, `W = K`; representable weight | `{K, F} = K ⋔ F∗`; `{J(j,−), F} ≅ F j` (Kelly (3.1), (3.10)) | true | none |
| 5.2 (§5.2.1–§5.2.3) | (3.69); sSet cospan weight | `C(X, ∫ Wj ⋔ Fj) ≅ ∫ [Wj, C(X,Fj)]`; triples `(x, γ, y)` with `γ(0) = fx`, `γ(1) = gy`; Thm 3.73 | true | none |
| 6.1 (§6.1.1) | `u` identity; `u` fully faithful | `C(−,c') ∗ F ≅ F c'`; unit iso (Kelly Prop. 4.23); 2-categorical property (Thm 4.38) | true | none |
| 6.2 (§6.2.1, §6.2.2) | `C` empty; `V = Set`, `C` a point | `u_!` initial functor; cocontinuous `Set → D` ≃ objects of `D`; Kelly Thm 4.50, 4.51 | true; README's ordinary equivalence is weaker than 4.51 | none |
| 7.1 (§7.1.1, §7.1.2) | `V = Set`; reflexive pairs; codiscrete graphs | one loop gives `ℕ`; `⊗_S` preserves reflexive coequalizers; Muro line 228–304 (fibres, (2.5), Prop. 2.6) | true | none |
| 7.2 (§7.2.1–§7.2.3), second Check | `V = Ab`, `K = 0`, `L = ℤ`, `R = ℤ[t]`; `[1]_K` | pushout `R⟨x⟩`, `ℤ⟨t,x⟩ ≠ ℤ[t,x]`; homs `(𝟙, K, ∅, 𝟙)` = HTT `[1]_A` (HTT line 39918–39931); `∅ ⊗ K ≅ ∅` needed and assumed | true | none |
| §7.2.2 route | `|Ob| < κ`, path length `n`; `κ = ℵ₀` control; codiscrete right adjoint | `|Ob|^(n−1) < κ`, countably many `n`; `ℵ₀`: one loop gives infinite hom; filtered colimit of terminal objects is terminal | true; uncountable `κ` needed and stated | none |
| 8.1 (§8.1.1–§8.1.5) | declarations at the pins | `DGCategory R C := EnrichedCategory (CochainComplex (ModuleCat R) ℤ) C`; `DGFunctor.instDGCategory`; all thirteen names of §8.1.5 present | true | none |
| Headline 1 (§3.2, §3.3) | Lean | needs the end-based `[C, D]`, a construction; named in the module docstring | not statable; correctly declared | none |
| Headline 2 (§4.2) | Lean | needs `V`-natural representability (tensors) and the inverse constructions; named in docstring | not statable without an ad hoc encoding | none |
| Headline 3 (§6.2) | Lean | needs `[C', D]`; named in docstring | not statable; correctly declared | none |
| Headline 4a `hasColimits_enrichedCat` | `#check @`; `infer_instance`; `V` terminal | `HasColimits V`, both `PreservesColimits` binders present; probe fails; `EnrichedCat V ≃ Type u` cocomplete | true, not padding | none |
| Headline 4b `isLocallyPresentable_enrichedCat` | `#check @`; `infer_instance` | `IsLocallyPresentable.{u}` on `V`; conclusion `.{u, u, max (u+1) v}`; probe fails | true, not padding | none |
| Description (C01) | commits of the folder since the combining commit | one commit, 19 insertions and 6 deletions in the README; description lists differences for five other folders only | omission | C01 |
| §4.1.1 names (N01) | `Suggested.lean` | `HasTensor`, `HasCotensor`, `HasTensors`, `HasCotensors`: 0 declarations | form | N01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.2.2 | ModelCategoryTheory, Part AccessibleLimits §5.2.2 | yes, on main | yes: under `(κ, λ)` with `T` preserving κ-presentables, algebras for a monad are κ-accessible | `(κ, ℵ₀)`: graphs locally κ-presentable, `T` preserves filtered colimits and κ-presentables; route supplies each |
| Layer 7 Dependencies; supplier contracts | Part AccessibleLimits §5.2.2 | yes, on main | yes | the same use; main's consumer list already names EnrichedCategories |
| Scope | GeneralizedCohomology §G2.11 | yes, on main (§2.11) | yes: free composition on enriched graphs, word filtration, enriched diagram foundations, enriched Yoneda | not a supplier |
| Scope | ModelCategoryTheory, Part ReedyCategories §2.1.1 | yes, this pull request | yes: `W ∗_A X` for cocomplete `M` | not a supplier |
| Downstream consumers | Parts MonoidalModelCategories, EnrichedHomotopyTheory, BousfieldLocalization | yes, this pull request | their needs lines cite the sections listed (§4.2.3 at EnrichedHomotopyTheory §5.1.1, §6.2.2 at BousfieldLocalization) | consumers |

- Downstream use: local presentability of small `V`-categories (§7.2.2; Summary headline 4; Part EnrichedHomotopyTheory), 7 clauses: `V` monoidal → Mathlib `MonoidalCategory`; locally presentable → Mathlib `IsLocallyPresentable`; `⊗` cocontinuous → Mathlib `PreservesColimits (tensorLeft X)`, `(tensorRight X)`; small `V`-categories → Tau Ceti `EnrichedCat.category`; monad and algebras → §7.1.1; cocompleteness → §7.2.1; accessibility of algebras → AccessibleLimits §5.2.2. Stated in `Suggested.lean`.
- Downstream use: tensored and cotensored `V`-categories as closed actions (§4.2.1; headline 2; Part MonoidalModelCategories), 6 clauses: `V` symmetric monoidal closed → Mathlib `SymmetricCategory`, `MonoidalClosed`; tensors and cotensors → §4.1.1; action → Mathlib `MonoidalLeftAction`; right adjoints → Mathlib `Adjunction`; enrichment on a given underlying category → Mathlib `EnrichedOrdinaryCategory`; uniqueness → §2.2.1. Not stated; the docstring names it.
- Downstream use: adjoints of restriction (§6.2.1; headline 3; Parts EnrichedHomotopyTheory, BousfieldLocalization), 6 clauses: `u` between small `V`-categories → Mathlib `EnrichedFunctor`; `[C', D]` → §3.2.1; small weighted (co)limits in `D` → §5.2.2; `u_!` → §6.1.1; `V`-adjunction → §1.3.1, §2.2.1; fully faithful → §1.3.1. Not stated; the docstring names it.
- Source locators checked against the text: 31. Kelly (TAC reprint): (1.7)–(1.9) and §1.2, §1.3, §1.4, §1.6, §1.9–§1.11, §2.1, §2.2, §2.4, §2.5, §3.1 with (3.10), §3.2, §3.3, §3.4, §3.7, §3.8, §3.10 with Thm 3.73, §4.1, §4.2 (Prop. 4.23), §4.3 (Thm 4.38), §4.4 (Thms 4.50, 4.51), Thm 4.85, (3.14), the Introduction on change of base. Muro §2 with (2.5) and Prop. 2.6, §5. HTT Rem. A.1.4.3, §A.1.4, §A.3.2 with the proof of Prop. A.3.2.4.
- Library declarations opened at the pins: Mathlib `GradedNatTrans`, `EnrichedNatTrans`, `EnrichedFunctor.category` (`CategoryTheory/Enriched/Basic.lean`), `IsLocallyPresentable` (`CategoryTheory/Presentable/LocallyPresentable.lean`), `MonoidalClosed.enrichedCategorySelf`, and the remaining names of the Mathlib contract by file (all present). Tau Ceti `EnrichedCat.category`, `bicategory.strict`; `UnitGradedNatTrans` with `toOrdinary`; `tensorEnrichedCategory`; `DGCategory`, `DGFunctor.instDGCategory`, `dgYoneda`; `koszulSymmetricCategory`, `tensorLeftInternalHomComplexAdjunction`; the thirteen pointed and spectral declarations of §8.1.5.
- Ownership: the open pull requests and main were searched for Kelly–Lack, free `V`-categories, tensored and cotensored classes, the enriched Yoneda lemma and this file's declaration names. Outside this pull request only consumers turned up (InfinityCategoryFoundations §1.0.4 cites §7.2.1; Straightening cites §1.1.1) and the items of GeneralizedCohomology §G2.11 that the Scope records. No `Suggested.lean` declaration shares a fully qualified name with a roadmap that could be read.
- Dependency check: `depcheck: 36 roadmaps, 153 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; the one note (a bare `import Mathlib`) is form only. The pull request's other changes are the ModelCategoryTheory folders and their family index, which are its own.
- Elaboration: `lake env lean` on `Suggested.lean` gives six `sorry` warnings (lines 140, 192, 200, 209, 217, 225, all theorems) and no error; no `set_option`, no admitted data. `#check @` on the thirteen public declarations: every instance binder the README's statements need is present; no declaration lost a section hypothesis. One-tactic probes: `infer_instance` fails on both headlines; `simp` fails on `vcompApp_naturality`, `toEnrichedNatTrans_bijective` and `full_and_faithful_forget`; `toEnrichedNatTrans_injective` closes by extensionality, as its docstring says (it is marked a sanity check).

Overlap check: read GeneralizedCohomology, ModelCategories, WeakFactorizationSystems and AccessibleLimits on main, and InfinityCategoryFoundations and Straightening at their open head. GeneralizedCohomology §G2.11 plans the simplicial case of §3.2.1, §3.3.1, §6.2.1, §7.2.2 and §7.2.3; this roadmap owns the general base and the Scope says so. Part ReedyCategories owns the set-weighted `W ∗_A X`. Nothing else shared.

Source independence: 18 passages compared with 3 sources (Kelly, Muro, HTT), none shared beyond forced statements: §1.1.1, §1.1.2, §1.3.1, §2.2.1, §3.1.1, §3.2.1 twice, §3.3.1, §4.1.1, §4.2.2, §5.1.1, §5.2.2, §6.2.1, §6.2.2, §1.2.2, §7.1.2, §7.2.1, §7.2.3. Largest share Kelly, 31 of 44 locators; contents compared with Kelly's table of contents: Layers 1–2 split Ch. 1 with §1.11 moved ahead of §1.6 and proved without closedness, Layer 3 ↔ §§2.1–2.5, Layer 4 (§3.7, Thm 4.85, closed actions from Hovey) precedes Layer 5 (§§3.1–3.4, 3.8, 3.10), Layer 6 ↔ §§4.1–4.4, Layers 7–8 have no counterpart, Ch. 5–6 are not used. Not one to one; the order ends → functor categories → weighted limits → Kan extensions is forced by the needs lines of §3.1.1, §3.2.1, §5.1.1 and §6.1.1. Independent. Kelly–Lack and Hovey could not be read.

Research link: Layer 7 is the categorical input of Muro (2015) and Lurie, HTT §A.3.2, for the Dwyer–Kan model structure on enriched categories, with Kelly–Lack (2001) for local presentability; Layers 1–6 are Kelly's (1982, reprint 2005) theory that Parts MonoidalModelCategories and EnrichedHomotopyTheory use. Rests on the README's references and on Kelly, Muro and HTT as read.

## Not verifiable

- Kelly–Lack, Prop. 2.4, Thm 3.3, Lemmas 4.2, 4.3, Prop. 4.4, Thm 4.5 (§7.2.2): the journal's host is in no licence class of the source service (tried with and without `www`), and no other legal copy is known. The route of §7.2.2 was checked as mathematics (table).
- Hovey, Defs 4.1.6, 4.1.12, 4.1.13 (§4.2.1): AMS monograph, no legal copy. The statement was checked as mathematics.
- Dwyer–Kan, §7 (§7.1.2): paywalled, recorded as uncertified.
- Muro's numbering in the journal version: only arXiv v4 was read.

## Source issues

- none

## For the human reviewers

- **Licence.** The Kelly reprint and the Kelly–Lack article are on the journal's own site, tac.mta.ca. The source service holds a copy of the reprint from that host but classifies the host in no licence class, so Kelly–Lack could not be fetched.
- **Not tested.** Kelly–Lack (six locators, all in §7.2.2) and Hovey (three definitions in §4.2.1) could not be read; wording was not compared with them.
- **Scope.** The description says this folder was approved in #4664 and that the pull request collects approved states; the folder has changed in four places since the combining commit (C01). Whether the earlier approval carries over is yours to decide.
