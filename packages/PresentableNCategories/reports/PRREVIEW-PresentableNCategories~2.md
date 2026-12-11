# Review of PresentableNCategories (pull request #5451 at 6da1302)

**Verdict:** accepted

**Summary.** Accepted: no finding. The one finding of the previous review is repaired: §6.1 now states the symmetric monoidal structure on the homotopy category as a target of its own, with a route, on declarations that exist at the pins, and Layer 6 rests on it; the three earlier small corrections are repaired as well. The sampled sections, their locators, the Checks and the three sections added to EnhancedDerivedSheaves held up under recomputation. There are one small correction and one format note, neither blocking. Left to the human reviewers: the ownership of `Pr^L_κ` and the module-category embedding against RationalAnalyticPrismatization and an open roadmap family, a dependency block that names a roadmap the README says it does not use, and the unrefereed main sources.

## C01 — §6.1 writes the tensor product as a transport `C × C → C`, while a transport along `⟨2⟩ → ⟨1⟩` starts at the fibre over `⟨2⟩`

An implementer who takes the sentence literally has no functor to apply `SSet.hoFunctor` to. In §6.1 (lines 957–959) the tensor product of hC "is induced by the coCartesian transport `C × C → C` along the active map `⟨2⟩ → ⟨1⟩` (Tau Ceti `SSet.CoCartesianTransport`), through `h(C × C) ≃ hC × hC`". At the pin, `SSet.CoCartesianTransport p e` has as its functor a map from the fibre over the source of `e` to the fibre over its target, so here `C_⟨2⟩ → C`; the passage to `C × C` is the Segal map `SSet.CoCartesianTransport.piFunctor`, a categorical equivalence by `SSet.SymmetricMonoidal`, which must be inverted in the homotopy category. The same applies to the associator, whose two composites start at `C_⟨3⟩`. HA Remark 2.1.2.20 makes the same abbreviation, so nothing stated is false; the text would be exact with "the transport `C_⟨2⟩ → C` along the active map, composed in the homotopy category with an inverse of the Segal equivalence `C_⟨2⟩ → C × C`", and with `SSet.CoCartesianTransport.piFunctor` named beside `SSet.CoCartesianTransport` in the *Needs:* line.

## N01 — §5.4 indexes the inductive step of the change of cardinal one level low

In §5.4 (lines 903–904) the functor `nPr_κ → nPr_λ` is defined "inductively `M ↦ nPr_λ ⊗_{nPr_κ} M`"; an object M with an action of `nPr_κ` is an object of `(n+1)Pr_κ`, as the later sentence on `2Pr_κ` and the first Check use it. It would read correctly as "and `(n+1)Pr_κ → (n+1)Pr_λ` is `M ↦ nPr_λ ⊗_{nPr_κ} M`".

## Earlier findings

- R01 (§6.1 defined dualizability through a monoidal structure on the homotopy category that nothing provided): repaired. §6.1 now opens "Prove that the homotopy category hC (Mathlib `SSet.hoFunctor`) is a symmetric monoidal category", gives the tensor product, unit, associator, unitors and symmetry through coCartesian transports, the independence of the choices and the functoriality in symmetric monoidal functors (HA Remark 2.1.2.20, p. 183; Remark 4.1.1.12, p. 457), with a proof route, and lists the inputs in *Needs:*. All of them exist at the pins (table below). The Scope section records the difference from the stable case of EnhancedDerivedSheaves §E5:abstract.4.
- C01 (ownership record against RationalAnalyticPrismatization): repaired. The bullet now reads "its §0.4 states for an arbitrary (∞, 3)-category the ambidexterity criterion that §8.2 proves for objects of `nPr`, n ≥ 3", and the row for §4.2 reads "every regular κ".
- C02 (the description said the two roadmaps on main rest on this one): repaired. The description now says "Neither of those roadmaps consumes this one, and this one consumes neither."
- C03 (the summary block said the roadmap follows Scholze's notes): repaired. It now reads "Like Scholze's notes, it works at a fixed κ".

## Verified sound

| statement | instances tried | values computed (one side / other side) | result | change |
| --- | --- | --- | --- | --- |
| §0.1 κ-compactly generated | discrete ℕ in `Ani`; HTT Def. 5.5.7.1 | identity of ℕ factors through no finite subset; countable coproduct of points for κ > ℵ₀ | κ-compact exactly for κ > ℵ₀; definition is HTT's | none |
| §1.1 `Rex_κ` and G | `Δ[0] ⊔ Δ[0]` at ℵ₀; finite nonempty sets | coproduct in `Rex_{ℵ₀}`: `Δ[0]` (zero category, `0 × 0 = 0`) / in `Cat∞`: two points, no initial object | G does not preserve coproducts; monadicity as Aok25 Prop. 2.7 | none |
| §1.4 colimits in `Pr^L_κ` | `C_n = ∏_{i<n} Ani`, extension by ∅ | limit along restrictions `∏_ℕ Ani` / union: eventually-∅ sequences, no terminal object | colimit is not the union; HTT 5.5.3.18, 5.5.7.6 | none |
| §2.3 internal Hom | κ = ℵ₀, `C = Fun(Bℕ, Ani)`; finite poset A | free ℕ-anima: compact, infinitely many components / retracts of finite anima: finitely many | fails at ℵ₀ for compact C; holds for `N(A)` by HTT 5.3.5.15 | none |
| §2.4 κ-compact in itself | κ = ν⁺; λ = ℵ₀ < κ; κ weakly inaccessible | 𝒦 = {∅, `Λ²₀`, ν}: 3 shapes, each κ-small; with `Idem` countably many simplices; `(Pr^L_{λ⁺})^λ = {0}` | successor case holds; limit case fails; Gest Prop. 2.11 | none |
| §3.2 modules | `k[ε]/ε²` over k; `k → k[x]` | k: compact underlying / infinite free resolution over `k[ε]/ε²`; `k[x] ↦ ⊕_ℕ k` not compact, ℵ₁-compact | uncountable κ needed; restriction ℵ₁-good only | none |
| §3.3 commutative algebras | free E∞ on 𝕊; `ℚ[t] ⊔ ℚ[t]` | `⊕_n Σ^∞_+ BΣ_n`, `π_0 = ⊕_ℕ ℤ` not compact; `ℚ[t₁, t₂]` in CAlg / `ℚ⟨t₁, t₂⟩` in Alg | holds; HA 3.2.3.1, 3.2.3.5 | none |
| §4.1 module-category embedding | `CAlg(D(ℚ))` with ⊔; `C = D(k)` vs `1Pr` | `ℚ[t] ⊗ (ℚ[t] ⊔ ℚ[t])`: 3 variables / 4 variables; `End(1)`: `D(k)` / `Ani` | holds; HA Cor. 4.8.5.21 (a)–(e), Gest Thm 3.11 | none |
| §5.1 the tower | n = 1 unit; right adjoint at n = 0 | `End_{nPr}(1) = Hom` of the unit `(n−1)Pr` = `(n−1)Pr`; `Ani → 1Pr` has right adjoint `(C^κ)^≃`, not forgetful | holds; Gest Rem. 4.3 read with the exception | none |
| §5.2 the embeddings | M = ℤ; `Sp` | unit of `Mod_ℤ(Ani)`: free ℤ-anima, endomorphisms ℤ; `∅ ≠ ∗` in every `Mod_M(Ani)` / `Sp` stable | recovers A; not essentially surjective | none |
| §6.1 homotopy category and dualizability | `Ani` with ×; swap of `⟨2⟩`; Mathlib `ExactPairing X X^∨` | triangle composite `x ↦ (c₁, e(c₂, x))` = constant `c₁`; `m ∘ σ = m`; coevaluation `1 → X ⊗ X^∨`, evaluation `X^∨ ⊗ X → 1` | only the point dualizable; conventions agree with HA 4.6.1.6 | C01 |
| §7.1 `h₂M`, `h₂^κM` | M = `2Pr`, X = Y = `1Pr`, f = g = id | `Hom_{1Pr}(Ani, Ani) = Ani`: all anima / κ-compact anima; `Map_E(f, g) = (Hom_E(f, g)^κ)^≃` | locally full for n = 2 only | none |
| §7.3 adjunctions in both | n = 2; n ≥ 3 with `α ↦ (εF)∘(Fα)` | n = 2: same 2-cells; n ≥ 3: η ↦ `id_F`, image of the unit under a κ-good map | unit and counit κ-compact | none |
| §7.4 adjoints of linear functors | `− ⊗ ℤ[T]`; `Fun(Δ[1], Ani)` | restriction: `ℤ[T] ↦ ⊕_ℕ ℤ`, ℵ₁-good not ℵ₀-good; `ev_1 ⊣ const ⊣ ev_0` = images of `p ⊣ t₁`, `t₀ ⊣ p` reversed | holds; Ste20 Def. 5.5.2, Prop. 5.5.3(ii) | none |
| §9.4 no pullback | `ρ = 2^{κ+ω+2}·ω`, θ = `2^{κ+ω+2}` | θ = κ·ω·4, `\|ρ\| = κ`; δ < θ·n gives δ + θ ≤ θ·(n+1) < ρ; Aoki's `λ + λ ≠ λ` as ordinals | morphism in `Dom_{κ⁺}`; Aok25 Prop. 4.16 repaired | none |
| §9.3 nilpotence witness | `Y(0)`; `Y(1)` | `Map(β, 0) ≠ ∅` iff β = 0, so `Y(0) = X(0)`, 1-nilpotent; `Y(1)`: identity `E(1) → E(0)` | witness `Y(2^α)`, not `Y(0)` | none |
| Headline: `Pr^L_κ ∈ CAlg(Pr^L_κ)`, κ-compact for successor κ (§§2.1, 2.2, 2.4) | unit `Ani`; S, T three points | `Map(Ani, C) = (C^κ)^≃`, core commutes with κ-filtered colimits; `Ani^S ⊗ Ani^T = Ani^9` / product `Ani^6` | holds | none |
| Headline: module categories and the tower (§§4.1, 5.2) | `R_m = ℤ[x_1, …, x_m]` | colimit `D(ℤ[x_1, x_2, …])`; ℤ with all `x_i = 0` extended from no `D(R_m)` | colimit larger than union | none |
| Headline: ambidexterity (§8.2) | diagonal `X → X × X`, V stable / `Ani`; `k → k[x]` | stable: right adjoints ⊕ and `0 → V`; `Ani`: × not coproduct-preserving; `k[x] ⊗ ∏_ℕ k ≠ ∏_ℕ k[x]` | (i) for stable V, dual form for `Ani`; unit `ε^R : 𝟙 Y ⟶ F^R ≫ F` typed correctly | none |
| Headline: size (§§9.2, 9.4) | `Cardinal.univ` | Mathlib `Cardinal.IsInaccessible.univ`: K regular in universe v | carrier of §9.2 exists | none |
| §5.4 change of cardinal | unit of `2Pr_κ` | `Pr^L_λ ⊗_{Pr^L_κ} Pr^L_κ = Pr^L_λ ≠ Pr^L_κ` for κ < λ; M carries an `nPr_κ`-action, so lies in `(n+1)Pr_κ` | statement right, index low by one | N01 |
| §2.5 change of cardinal | right adjoint of `Pr^L_κ ⊆ Pr^L_λ` | `D ↦ Ind_κ(D^λ)`, commutes with λ-filtered colimits; so λ-compact, hence μ-compact, preserved | holds for μ ≥ λ only | none |
| Supplier additions §E0.9, §E5:presentability.7–.8 | walking isomorphism; `G(Δ[1])`; `FunL(Δ[0], D)` | objects 2 / invertible edges 4; 3 functors `Δ[1] → Δ[1]`; initial object only, contractible | hold; unchanged since the previous review | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §0.1 | EnhancedDerivedSheaves §E0.8 | yes | yes | *IsKappaCompact*, *IsKappaAccessible*, *IsPresentable* |
| §0.1 | EnhancedDerivedSheaves §E3.2 | yes | yes | *representable_iff_preservesLimits* |
| §0.1 | EnhancedDerivedSheaves §E5:presentability.1 | yes | yes | *compactObjects* |
| §0.1 | GeneralizedCohomology §2.11 | yes | yes | `Ind_κ`, universal property |
| §0.2 | EnhancedDerivedSheaves §E5:presentability.2 | yes | yes | *PrL*, *presentableLeftFunctors* |
| §0.2 | EnhancedDerivedSheaves §E5:presentability.3 | yes | yes | *rightAdjoint_preservesKappaFiltered_iff* |
| §0.2 | GeneralizedCohomology §2.11 | yes | yes | `Ind_κ` |
| §0.3 | EnhancedDerivedSheaves §E5:presentability.2 | yes | yes | *PrR* |
| §0.3 | EnhancedDerivedSheaves §E5:presentability.3 | yes | yes | |
| §0.3 | EnhancedDerivedSheaves §E3.2 | yes | yes | *adjointFunctorTheorem* |
| §0.4 | EnhancedDerivedSheaves §E0.8 | yes | yes | *IsAccessibleFunctor* |
| §0.4 | EnhancedDerivedSheaves §E3.2 | yes | yes | |
| §1.1 | EnhancedDerivedSheaves §E0.5 | yes | yes | `Cat∞` |
| §1.1 | EnhancedDerivedSheaves §E5:abstract.4 | yes | yes | *idemCompletion*, read |
| §1.1 | EnhancedDerivedSheaves §E5:abstract.5 | yes | yes | *barrBeckLurie*, G-split realizations, read |
| §1.1 | EnhancedDerivedSheaves §E0.8 | yes | yes | |
| §1.1 | EnhancedDerivedSheaves §E0.9 | yes (added) | yes | κ-small simplicial sets κ-compact, read |
| §1.1 | GeneralizedCohomology §2.11 | yes | yes | colimits of `Cat∞`, `Δ[0]`, `Δ[1]` |
| §1.2 | GeneralizedCohomology §2.11 | yes | yes | |
| §1.2 | EnhancedDerivedSheaves §E5:presentability.1 | yes | yes | *indCompactComparison* |
| §1.2 | EnhancedDerivedSheaves §E5:abstract.4 | yes | yes | |
| §1.3 | EnhancedDerivedSheaves §E5:presentability.2 | yes | yes | *presentable_limit* |
| §1.3 | EnhancedDerivedSheaves §E0.4 | yes | yes | *IsFinal*, *isFinal_iff_colimit* |
| §1.4 | EnhancedDerivedSheaves §E5:presentability.2 | yes | yes | *presentable_limit_right* |
| §2.1 | EnhancedDerivedSheaves §E0.9 | yes (added) | yes | `Δ[1]` compact generator |
| §2.1 | EnhancedDerivedSheaves §E5:presentability.3 | yes | yes | |
| §2.2 | EnhancedDerivedSheaves §E0.9 | yes (added) | yes | `Δ[1] × Δ[1]` compact |
| §2.2 | EnhancedDerivedSheaves §E5:presentability.2 | yes | yes | *presentableTensor*, *presentableTensorUniversal* |
| §2.2 | EnhancedDerivedSheaves §E5:abstract.1–.2 | yes | yes | |
| §2.2 | GeneralizedCohomology §2.11 | yes | yes | Day convolution |
| §2.3 | EnhancedDerivedSheaves §E5:presentability.7 | yes (added) | yes | `FunL` as internal Hom, read |
| §2.4 | EnhancedDerivedSheaves §E0.9 | yes (added) | yes | complete Segal presentation, read |
| §2.4 | EnhancedDerivedSheaves §E3.2 | yes | yes | *accessibleLocalization* |
| §3.1 | EnhancedDerivedSheaves §E5:abstract.2 | yes | yes | |
| §3.1 | EnhancedDerivedSheaves §E5:presentability.6 | yes | yes | *kappaFiltered_limit_interchange_spectra*, Check only |
| §3.2 | EnhancedDerivedSheaves §E5:abstract.2 | yes | yes | *leftModuleObjects*, *moduleObjects*, *extensionScalars*, *moduleUnit* |
| §3.2 | GeneralizedCohomology §2.11 | yes | yes | relative adjunctions, lax structures |
| §3.3 | EnhancedDerivedSheaves §E5:abstract.2 | yes | yes | *operadicAlgebras*, *commutativeAlgebras*, *algebraForget* |
| §3.4 | EnhancedDerivedSheaves §E5:presentability.2 | yes | yes | *categoricalModuleBaseChange* |
| §3.4 | EnhancedDerivedSheaves §E5:abstract.2 | yes | yes | |
| §3.5 | EnhancedDerivedSheaves §E3.2 | yes | yes | *adjointFunctorTheorem* |
| §3.5 | EnhancedDerivedSheaves §E5:abstract.2 | yes | yes | |
| §4.1 | EnhancedDerivedSheaves §E5:abstract.2 | yes | yes | *moduleObjects* |
| §4.1 | EnhancedDerivedSheaves §E5:presentability.2 | yes | yes | *categoricalModuleBaseChange* |
| §4.2 | EnhancedDerivedSheaves §E5:presentability.2 | yes | yes | |
| §5.3 | RationalAnalyticPrismatization §0.1 | yes | yes | the name `StRing` only |
| §6.1 | EnhancedDerivedSheaves §E5:abstract.1 | yes | yes | the ∞-operadic data; the monoidal structure on hC is now §6.1's own target |
| §6.3 | EnhancedDerivedSheaves §E5:presentability.2 | yes | yes | |
| §6.4 | EnhancedDerivedSheaves §E5:presentability.2 | yes | yes | *spectra*, *presentableTensor* |
| §6.4 | EnhancedDerivedSheaves §E5:presentability.4 | yes | yes | *IsDualizablePresentable*, read |
| §6.4 | EnhancedDerivedSheaves §E5:presentability.8 | yes (added) | yes | `Sp`-modules are the stable ones, read |
| §7.4 | GeneralizedCohomology §2.11 | yes | yes | relative adjunctions |
| §9.1 | GeneralizedCohomology §2.11 | yes | yes | nested universes |
| §9.2 | EnhancedDerivedSheaves §E5:presentability.2 | yes | yes | Check only |
| §9.3 | EnhancedDerivedSheaves §E3.1 | yes | yes | Kan extensions |
| §9.3 | EnhancedDerivedSheaves §E0.4 | yes | yes | stability |
| Scope | EnhancedDerivedSheaves §E5:abstract.4 | yes | yes | *stableMonoidal_homotopyCategory*, stable case only, read |
| Scope | PresentableInfinityCategories §§5.3–5.5, 5.8, 6.7.1 | yes (open) | yes | comparison only |
| Scope | AccessibleInfinityCategories §§3.1.3–3.1.4, 8.4 | yes (open) | yes | comparison only |
| §E0.9 (added) | EnhancedDerivedSheaves §E0.5, §E0.8; GeneralizedCohomology G2.11 | yes | yes | |
| §E5:presentability.7–.8 (added) | EnhancedDerivedSheaves §E5:presentability.2 | yes | yes | *presentableTensor*, *spectra* |

Downstream use: `A ↦ Mod_A(C)` is a fully faithful κ-good functor `CAlg(C) → CAlg(Mod_C(Pr^L_κ))` with right adjoint `End(1)` (§4.1; the Summary's second headline; RationalAnalyticPrismatization §0.1 and AnalyticStacks §7.3 state cases), 7 clauses: regular κ → Mathlib `Cardinal.IsRegular`; C a commutative algebra of `Pr^L_κ` → §2.2 with EnhancedDerivedSheaves §E5:abstract.2; `Mod_A(C)` symmetric monoidal → §3.2; `Mod_C(Pr^L_κ)` → §3.4; κ-good → §0.2; right adjoint → EnhancedDerivedSheaves §E3.2; `End_D(1)` → §3.5.

Downstream use: ambidexterity, `F^R ⊣ F` when unit and counit have right adjoints (§8.2; the Summary's third headline; RationalAnalyticPrismatization §0.4), 7 clauses: n ≥ 3 and M in `nPr` → §5.1; `Hom_M`, `End_M` → §3.5; `h₂M`, `h₂(End_M(X))` → §7.1 on Mathlib `CategoryTheory.Bicategory`; adjunctions → Mathlib `CategoryTheory.Bicategory.Adjunction`; whiskering → §7.2; right adjoints of composites → §8.1; the conclusion → Mathlib `CategoryTheory.Bicategory.Adjunction`.

Downstream use: full faithfulness on dualizable objects (§6.2; the route of RationalAnalyticPrismatization §0.2), 5 clauses: symmetric monoidal F → Tau Ceti `SSet.SymmetricMonoidalFunctor`; right adjoint G and the unit → EnhancedDerivedSheaves §E3.2; dualizable Y → §6.1, whose monoidal structure on hC is §6.1's first target on Mathlib `SSet.hoFunctor` (monoidal) and Tau Ceti `SSet.CoCartesianTransport`; closure under κ-filtered colimits → §0.2; mapping anima → EnhancedDerivedSheaves §E0.5. None of the three is statable at the pins (no κ-compact objects, no ∞-category `CAlg(C)`); a probe elaborated against the pins confirmed by `#check` that every pinned name of §6.1 exists and that `SSet.hoFunctor` has its `Monoidal` instance.

Overlap check: read EnhancedDerivedSheaves (on main and at this head), RationalAnalyticPrismatization and AnalyticStacks. Shared objects and their owners:
- `Pr^L_κ`, Gabriel–Ulmer duality, ⊗ on `Pr^L_κ`, `A ↦ Mod_A(C)`, the tower, `StRing`: RationalAnalyticPrismatization §0.1 on main for its κ; here for every regular κ, with the coincidence recorded in Scope (for the human reviewers).
- The ambidexterity criterion: RationalAnalyticPrismatization §0.4 for (∞, 3)-categories; §8.2 here for objects of `nPr`.
- `Mod_{D(S)}(Pr^L_κ)` and `A ↦ Mod_A(V)`: used by AnalyticStacks §§7.2–7.3 without being stated there; owned here.
- The symmetric monoidal homotopy category: EnhancedDerivedSheaves §E5:abstract.4 for stable C with exact tensor product; §6.1 here in general. No other roadmap on main states it.
- Dualizable objects of a symmetric monoidal ∞-category: used by several roadmaps on main, defined by none; EnhancedDerivedSheaves §E5:presentability.4 defines only dualizable presentable stable ∞-categories.

- Source locators checked against the cached texts this round: 82 (HTT 22, HA 27, Gest 16, Aok25 14, Ste20 3), all correct, covering the fifteen sampled sections. Printed pages confirmed from running heads for HTT (PDF page minus 18), HA and Gest.
- Library declarations opened at the pins, all present: Mathlib `SSet.hoFunctor` and its `Monoidal` instance (`AlgebraicTopology/SimplicialSet/HoFunctorMonoidal.lean`), `CategoryTheory.SymmetricCategory`, `CategoryTheory.Functor.Braided`, `CategoryTheory.ExactPairing`, `SSet.QCat.bicategory`, `Cardinal.IsInaccessible.univ`; Tau Ceti `SSet.SymmetricMonoidal`, `SSet.SymmetricMonoidalFunctor`, `SSet.CoCartesianTransport` and `.piFunctor`, `SSet.IsLocallySmall`, `SSet.IsCardinalFiltered`, `TauCeti.Biequivalence`. No κ-compact objects or presentable quasicategories at the Tau Ceti pin.
- Cross-roadmap citations resolved: 61 rows above; every cited heading exists and every named target was found in its cited section; the sections marked "read" were read in full.
- Automatic checks: all passed at this head, and a re-run passed. Dependency check output: `depcheck: 27 roadmaps, 117 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/PresentableNCategories/Suggested.lean` exits 0 with no output. The file declares nothing, so there is no `#check @` comparison and no one-tactic probe.
- The change since the previous review is confined to the README (§6.1, Layer 6 Dependencies, Scope, supplier contracts); the pins and the supplier additions are unchanged.
- Ownership against open pull requests: the sibling checkouts were searched for `Pr^L_κ`, Gabriel–Ulmer duality and the symmetric monoidal homotopy category; hits are only the open revisions of AnalyticStacks and RationalAnalyticPrismatization, which keep main's text, and the family named in Scope.

Source independence: 13 passages compared with 5 sources (HA, HTT, Gest, Aok25, Ste20), none shared beyond runs the mathematics forces (the longest five words, in §1.1's route against Gest's proof of Theorem 2.9); largest share Gest, 53 of 172 locators; contents compared with Gest Lectures II–VI: independent (Layers 1–2 mix Lectures II and III, Layer 6 draws on Lectures IV and VI ahead of Layers 7–8, Layer 9 is from Aok25; the order of Layers 0–5 is forced by the *Needs:* lines of §§2.1, 3.1–3.5, 4.1, 5.1–5.3).

Research link: Layers 0–5 are the fixed-κ foundations of Scholze–Stefanich's Stefanich rings and Gestalten (Gest, 2026) and of Aoki's presentable n-categories (Aok25, 2025); Layer 9 proves Aoki's Theorems A and B, refuting Stefanich's limit conjecture (Ste20, 2020). Rests on the README's Summary and on Gest and Aok25 as read.

## Not verifiable

- none: every sampled locator was read in its cached text.

## Source issues

- **Error** in Gest at Proposition 3.8, p. 26: the source says the comparison `Ind_κ Fun^{κ-rex}(C^κ, D^κ) → Fun^L(C, D)` is an equivalence for κ-compact C and every regular κ; it should be for uncountable κ: at ℵ₀ it fails for `C = Fun(Bℕ, Ani)`; affects nothing.
- **Misprint** in Gest at Remark 4.3, p. 31: the source says the right adjoints of all the maps `nPr → (n+1)Pr` are forgetful functors, for every k ≤ n; it should exclude `Ani → 1Pr`, whose right adjoint is `C ↦ (C^κ)^≃`; affects nothing.
- **Error** in Aok25 at Example 4.13, p. 12: the source says the diagram `Y(0)` is not α-nilpotent; `Y(0)` is 𝕊 at 0 only, equals `X(0)` and is 1-nilpotent; it should use `Y(2^α)`, which is not `2^α`-nilpotent; affects the proof.
- **Error** in Aok25 at the proof of Proposition 4.16, p. 12: the source says the ordinal sum λ + λ equals λ and uses its functor for λ + λ inside `Dom_λ`; it should use an ordinal of cardinality κ closed under adding `2^{κ+ω+2}`; affects the proof.
- **Error** in Aok25 at Lemma 2.11 and Remark 2.10, p. 5: the source says `Mod_(−)(C)` is a morphism of `CAlg(Pr_κ)`; with the coproduct as tensor product `CAlg(C)` is not a commutative algebra of `Pr_κ`; it should say a coproduct-preserving morphism of `Pr_κ`; affects nothing.

## For the human reviewers

- Ownership: RationalAnalyticPrismatization §§0.1, 0.4 (on main) state `Pr^L_κ`, Gabriel–Ulmer duality, `A ↦ Mod_A(C)`, the tower, `StRing` and ambidexterity for its κ; this roadmap owns them for every regular κ (README Scope, lines 1499–1515) and neither cites the other as supplier.
- Ownership: PresentableInfinityCategories §§5.3–5.5, 5.8, 6.7.1 and AccessibleInfinityCategories §§3.1.3–3.1.4, 8.4 (open pull request #2270, another author) plan `Pr^L_κ`, its duality and compactness in `Cat∞` on other carriers (README lines 1481–1488).
- Dependency: the description's `depends-on` and `merge-order` blocks hold this pull request behind #2270 (AccessibleInfinityCategories); the README says "AccessibleInfinityCategories is not a supplier" (line 1488) and cites it for comparison only.
- Scope: the main sources Gest (lecture notes, 2026), Aok25, Ste20 and Ara26 (arXiv) are not refereed as cited; HTT is published, HA is Lurie's book manuscript.
- Scope: §§9.3–9.4 replace the ordinal λ + λ of Aok25's proof of Proposition 4.16 by the roadmap's own ordinal; the steps recompute, and no published source states this repair.
