# Review of PresentableNCategories (pull request #5451 at cf1c256)

**Verdict:** needs changes

**Summary.** Changes are needed for one finding: §6.1 defines dualizable objects as Mathlib exact pairings in "the symmetric monoidal homotopy category", a structure that no target here, no supplier section and nothing at the pins provides for non-stable symmetric monoidal ∞-categories, and all of Layer 6 rests on it. Everything else in the sample held up under recomputation (the sampled sections, their locators, the Checks and the two EnhancedDerivedSheaves additions); several errors in Gest and Aok25 that the README already works around are listed under source issues. There are three small corrections (one in the ownership record against RationalAnalyticPrismatization, two in the pull request's text) and no format notes. Left to the human reviewers: which roadmap owns `Pr^L_κ` and the module-category embedding (this one or RationalAnalyticPrismatization on main), and an open roadmap family that plans `Pr^L_κ` on other carriers.

## R01 (P2) — §6.1 defines dualizability through a monoidal structure on the homotopy category that nothing in the plan provides

An implementer cannot write the definition of §6.1 as stated. Everything after it rests on that definition: §6.2 (full faithfulness on dualizable objects), §6.3 (self-duality of module categories), §6.4, and the Checks on `Ani` and `Pr^L_κ`. §6.1 (lines 954–959) asks for "an exact pairing of X and `X^∨` in the symmetric monoidal homotopy category in the sense of Mathlib's `CategoryTheory.ExactPairing`". At the pinned Mathlib, `ExactPairing` is declared under `[MonoidalCategory C]` (`CategoryTheory/Monoidal/Rigid/Basic.lean`), so the homotopy category of a symmetric monoidal quasicategory must first be made a monoidal category.

The *Needs:* line (969) cites EnhancedDerivedSheaves §E5:abstract.1, Tau Ceti `SSet.SymmetricMonoidal` and Mathlib `ExactPairing`, and none of them supplies that structure:
- §E5:abstract.1 has the ∞-operadic data only.
- The pinned Tau Ceti file for `SSet.SymmetricMonoidal` has the Segal condition and symmetric monoidal functors, and no monoidal structure on a homotopy category anywhere in `AlgebraicTopology/Quasicategory`.
- The only such statement in the repository is EnhancedDerivedSheaves' *stableMonoidal_homotopyCategory* (§E5:abstract.2). It is for a stable C whose tensor product is exact in each variable.

§6.1 is applied to non-stable cases: `Ani` with the cartesian product (second Check), `Pr^L_κ` (third Check), and a general commutative algebra V of `Pr^L_κ` in §6.3. HA asserts the structure without proof (Remark 4.1.1.12, p. 457).

The smallest change is to add to §6.1 the statement that, for a symmetric monoidal ∞-category C, the tensor product, the unit and the associativity, unit and symmetry equivalences make the homotopy category hC a symmetric monoidal category, and that symmetric monoidal functors induce symmetric monoidal functors on homotopy categories (HA Remark 4.1.1.12, p. 457). Cite it in §6.1's *Needs:*. Alternatively, it could be added to EnhancedDerivedSheaves as a new section at the end of layer E5:abstract, next to its stable case, and cited from there.

## C01 — The ownership record calls RationalAnalyticPrismatization's statements special cases of this roadmap's, which is not so for §0.4 and §4.2

The bullet "RationalAnalyticPrismatization §§0.1–0.4 restate results that the layers above prove in greater generality" (line 1468) does not hold for §0.4. RationalAnalyticPrismatization §0.4 states the ambidexterity criterion for an arbitrary (∞, 3)-category. §8.2 states it only for objects of `nPr`, n ≥ 3, as the table's own row (line 1480) and the "Not part of this roadmap" bullet (lines 1497–1498) say.

The row for §4.2 (line 1477) gives the relation as "the same statement", whereas §4.2 is stated for every regular κ and that roadmap's law for its uncountable κ.

Suggested wording: "state, for the cardinal they fix, results that the layers above prove for every regular κ, and §0.4 states for any (∞, 3)-category the criterion that §8.2 proves for objects of `nPr`", with "every regular κ" in the §4.2 row.

## C02 — The pull request's description says RationalAnalyticPrismatization and AnalyticStacks rest on this roadmap

The description says "These are the foundations on which Stefanich rings and Gestalten (RationalAnalyticPrismatization Layer 0) and the categorical statements of AnalyticStacks §§7.2–7.3 rest". Both roadmaps are on main and state the cases they use themselves, and the README says "Neither consumes this roadmap" (line 1505). A correct version would be: "RationalAnalyticPrismatization Layer 0 and AnalyticStacks §§7.2–7.3, on main, state for their own κ the cases they use; this roadmap states the general results for every regular κ, and neither roadmap consumes the other."

## C03 — The summary block says the roadmap "follows Scholze's notes"

"Approach and generality. It follows Scholze's notes: …" describes the roadmap as following a source. The README does not follow Gest's arrangement: its layers draw on Gest, HTT, HA and Aok25 in an order that the *Needs:* lines force, and Layer 6 comes before Layers 7–8 although Gest treats the material of Layers 7–8 first. It would read correctly as "Like Scholze's notes, it works at a fixed κ: …".

## Verified sound

| statement | instances tried | values computed (one side / other side) | result | change |
| --- | --- | --- | --- | --- |
| §1.5 products and coproducts | `\|I\| ≥ κ`, `(∗)_I` in `∏_I Ani`; `\|I\| < κ` | `Map((∗)_I, e_J) = ∅` for J ≠ I, `colim_J e_J = (∗)_I`: Ind side ∅ / naive side ∗ | comparison fails exactly for `\|I\| ≥ κ`; Gest Ex. 3.5 (1κ), (2κ) | none |
| §2.1 `Pr^L_κ` κ-compactly generated | κ = ℵ₀; `F(Δ[0])` | `F(Δ[0])` = retracts of finite anima; `Map(F(Δ[0]), D) ≃ D^≃` | holds; Gest Thm 2.9, Aok25 Prop. 2.3 | none |
| §2.3 internal Hom | κ = ℵ₀, `C = Fun(Bℕ, Ani)`; `\|I\| ≥ κ` coproduct | free ℕ-anima compact, underlying ℕ not compact, so outside `Fun(Bℕ, Ani^ω)`; `Ind_κ(∏ Ani^κ)` ≠ `∏ Ani` | uncountable κ needed; Gest Prop. 3.8 overstated | none |
| §2.4 `Pr^L_κ` κ-compact in itself | κ = ℵ₁: 𝒦 = {∅, Λ²₀, countable set}; κ weakly inaccessible | three countable shapes, fewer than ℵ₁; `(Pr^L_{λ⁺})^λ = {0}`, not λ-compactly generated | holds; Gest Prop. 2.11, Cor. 2.12 | none |
| §2.5 compact objects under change of κ | κ < λ, C = Ani, `\|I\| = κ` | diagonal through `⊕_{I₀}`, `\|I₀\| < κ`: projection outside I₀ forces `id_Ani` constant ∅ / impossible; 0 initial, so compact | holds; Aok25 Prop. 2.12 | none |
| §3.1 choosing the cardinal | `Fun(BC_p, Sp)` pointwise | `π_0` of fixed points of `⊕_n Σ^n Hℤ/p`: `∏_ℕ ℤ/p` / sum of fixed points `⊕_ℕ ℤ/p`; `BC_p` countable | unit not compact, ℵ₁-compact | none |
| §3.3 commutative algebras | free E∞ on 𝕊; `ℚ[t] ⊔ ℚ[t]` | `⊕_n Σ^∞_+ BΣ_n`, `π_0 = ⊕ℤ`, not compact, ℵ₁-compact; `ℚ[t₁, t₂]` in CAlg / `ℚ⟨t₁, t₂⟩` in Alg | holds | none |
| §4.1 module-category embedding | `C = D(k)`; `R_m = ℤ[x_1, …, x_m]` | `End(1)`: `D(k)` / Ani for `1Pr`; on ℤ, `x_{m+1}` acts by 0 / injectively on extended modules | holds; HA Cor. 4.8.5.21 (b)–(e) | none |
| §5.5 κ-compact objects along the tower | κ = ℵ₁, `A = k[x_i : i ∈ I]`, `\|I\| ≥ ℵ₁` | A compact in `D(A)` as unit / underlying dimension `\|I\|`, not ℵ₁-compact | hypothesis needed; Gest Rem. 3.16 misprint | none |
| §6.2 full faithfulness on dualizables | `Sp → Mod_{𝕊[1/p]}(Sp)`; F an equivalence | `G(1) = 𝕊[1/p]`; `π_0 End(𝕊)`: ℤ / `ℤ[1/p]` | unit hypothesis needed; Gest Lemma 6.3 | none |
| §6.3 self-duality | V semiadditive, `R = 1 ⊕ 1`; V = Ani; κ = ℵ₀, `R = k[x]` | evaluation `(a_ij) ↦ a_11 ⊕ a_22`; `∗ × ∗ = ∗` gives `Mod_R(Ani) = Ani`; `k[x] ↦ ⊕_ℕ k` | holds; fails at ℵ₀ as the Check says | none |
| §7.2 functoriality | M = 2Pr, W = X = Y = 1Pr; C = `Ani^{2}`, C = 0 | whiskering `D ↦ C ⊗ D`: Ani ↦ Ani × Ani / constant 0 | depends on F | none |
| §9.1 Aoki's presentable n-categories | n = 0, 1 | constant at Ani; n = 1 union is PrL, `Map(Ani, Ani) = Ani^≃` not essentially small | holds; Aok25 Def. 1.2, Rem. 2.9 | none |
| §9.3 dominant morphisms | `Y(0)`; `Y(2^α)`, α < κ; `F_{λ+λ}` | `Y(0) = X(0)` 1-nilpotent, in `T^0`; `Y(β)` γ-nilpotent iff γ > β; `Map(X(λ), colim Y(j))` = `Σ^{-1}𝕊` / terms 0 | witness repaired; `F_{λ+λ}` not λ-good | none |
| §9.4 no pullback | `ρ = 2^{κ+ω+2}·ω`, θ = `2^{κ+ω+2}` | `\|ρ\| = κ`; δ < θ·n gives δ + θ < θ·(n+1) < ρ; `Y(ρ)` transition 𝕊 → 𝕊 / 0 in `j_!D ⊕ i_*E` | morphism lies in `Dom_{κ⁺}`, not an equivalence | none |
| Headline: `Pr^L_κ ∈ CAlg(Pr^L_κ)` (§2.2) | S, T three-point sets; unit Ani | `Ani^S ⊗ Ani^T = Ani^9` / product, coproduct `Ani^6`; `Map(Ani, colim C_i) = colim (C_i^κ)^≃` | holds | none |
| Headline: ambidexterity (§8.2) | diagonal `X → X × X`, V stable / V = Ani; `k → k[x]` | right adjoints of `(η, ε)` triangles give `(ε^R, η^R)` triangles; stable: ⊕, 0; Ani: × fails, dual form holds; `k[x]` perfect over `k[x, y]` | holds in both forms | none |
| Headline: size (§§9.2, 9.4) | G free on K generators, finite quotient Q | `G → π_0 Aut` not injective (u-small target) / right multiplication by `φ(g) ≠ 1` nontrivial on Q | local smallness cannot be asked | none |
| §6.1 dualizable objects | Ani with ×; `D(k)`; Mathlib `ExactPairing` | triangle composite constant at `c₁`, identity only for contractible X; `ExactPairing` needs `MonoidalCategory` on hC | statement true; carrier unowned | R01 |
| Conventions, bicategory witness | `p ⊣ t₁`, `t₀ ⊣ p` in `SSet.QCat.bicategory` | unit `id ⇒ const_1` (i ≤ 1); counit `const_0 ⇒ id` (0 ≤ i); Mathlib unit `𝟙 a ⟶ f ≫ g` | holds | none |
| Scope record vs RationalAnalyticPrismatization | its §0.4 / §8.2; its §0.1 law / §4.2 | any (∞, 3)-category / objects of `nPr`, n ≥ 3; uncountable κ / every regular κ | "greater generality", "same statement" inaccurate | C01 |
| Supplier addition §E0.9 | `N(ℕ)`; discrete ℕ; walking isomorphism | `N(ℕ) ≃ Δ[1]/∂Δ[1]` (graph to free category); ℕ ω₁- not ω-compact; objects 2 / invertible edges 4, not complete | holds | none |
| Supplier additions §E5:presentability.7–.8 | `Fun^L(Δ[0], D)`; `Spaces ⊗ Sp` | Δ[0] initial and terminal in PrL, so `Fun^L(Δ[0], D)` contractible; ∅ ≠ ∗ in Spaces, not stable | holds; HA Rem. 4.8.1.18, 4.8.1.24, Ex. 4.8.1.23 | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §0.1 | EnhancedDerivedSheaves §E0.8 | yes | yes | *IsKappaCompact*, *IsKappaAccessible*, *IsPresentable* |
| §0.1 | EnhancedDerivedSheaves §E3.2 | yes | yes | *representable_iff_preservesLimits* gives small limits |
| §0.1 | EnhancedDerivedSheaves §E5:presentability.1 | yes | yes | *compactObjects* |
| §0.1 | GeneralizedCohomology §2.11 | yes | yes | `Ind_κ` with universal property |
| §0.2 | EnhancedDerivedSheaves §E5:presentability.2 | yes | yes | *PrL*, *presentableLeftFunctors* |
| §0.2 | EnhancedDerivedSheaves §E5:presentability.3 | yes | yes | criterion for C κ-accessible |
| §0.2 | GeneralizedCohomology §2.11 | yes | yes | `Ind_κ` universal property |
| §0.3 | EnhancedDerivedSheaves §E5:presentability.2 | yes | yes | *PrR*, `PrL ≃ PrRᵒᵖ` |
| §0.3 | EnhancedDerivedSheaves §E5:presentability.3 | yes | yes | |
| §0.3 | EnhancedDerivedSheaves §E3.2 | yes | yes | *adjointFunctorTheorem* |
| §0.4 | EnhancedDerivedSheaves §E0.8 | yes | yes | *IsAccessibleFunctor* |
| §0.4 | EnhancedDerivedSheaves §E3.2 | yes | yes | accessible right adjoints |
| §1.1 | EnhancedDerivedSheaves §E0.5 | yes | yes | `Cat∞` |
| §1.1 | EnhancedDerivedSheaves §E5:abstract.4 | yes | yes | *idemCompletion* |
| §1.1 | EnhancedDerivedSheaves §E5:abstract.5 | yes | yes | *barrBeckLurie* with G-split realizations |
| §1.1 | EnhancedDerivedSheaves §E0.8 | yes | yes | |
| §1.1 | GeneralizedCohomology §2.11 | yes | yes | `Cat∞` cocomplete, generated by `Δ[0]`, `Δ[1]` |
| §1.1 | EnhancedDerivedSheaves §E0.9 | yes (added) | yes | κ-small simplicial sets κ-compact |
| §1.2 | GeneralizedCohomology §2.11 | yes | yes | compact-representable comparison |
| §1.2 | EnhancedDerivedSheaves §E5:presentability.1 | yes | yes | *indCompactComparison* |
| §1.2 | EnhancedDerivedSheaves §E5:abstract.4 | yes | yes | |
| §1.3 | EnhancedDerivedSheaves §E5:presentability.2 | yes | yes | *presentable_limit*, any small index |
| §1.3 | EnhancedDerivedSheaves §E0.4 | yes | yes | *IsFinal*, *isFinal_iff_colimit* |
| §1.4 | EnhancedDerivedSheaves §E5:presentability.2 | yes | yes | *presentable_limit_right* |
| §2.1 | EnhancedDerivedSheaves §E0.9 | yes (added) | yes | `Δ[1]` compact generator |
| §2.1 | EnhancedDerivedSheaves §E5:presentability.3 | yes | yes | |
| §2.2 | EnhancedDerivedSheaves §E0.9 | yes (added) | yes | `Δ[1] × Δ[1]` compact |
| §2.2 | EnhancedDerivedSheaves §E5:presentability.2 | yes | yes | *presentableTensor*, *presentableTensorUniversal* |
| §2.2 | EnhancedDerivedSheaves §E5:abstract.1–.2 | yes | yes | |
| §2.2 | GeneralizedCohomology §2.11 | yes | yes | Day convolution on Ind |
| §2.3 | EnhancedDerivedSheaves §E5:presentability.7 | yes (added) | yes | `Fun^L` as internal Hom |
| §2.4 | EnhancedDerivedSheaves §E0.9 | yes (added) | yes | compactness and complete Segal presentation |
| §2.4 | EnhancedDerivedSheaves §E3.2 | yes | yes | *accessibleLocalization* |
| §3.1 | EnhancedDerivedSheaves §E5:abstract.2 | yes | yes | |
| §3.1 | EnhancedDerivedSheaves §E5:presentability.6 | yes | yes | K with fewer than κ nondegenerate simplices, `Sp` |
| §3.2 | EnhancedDerivedSheaves §E5:abstract.2 | yes | yes | *leftModuleObjects*, *moduleObjects*, *extensionScalars*, *moduleUnit* |
| §3.2 | GeneralizedCohomology §2.11 | yes | yes | relative adjunctions, lax structures |
| §3.3 | EnhancedDerivedSheaves §E5:abstract.2 | yes | yes | *operadicAlgebras*, *commutativeAlgebras*, *algebraForget* |
| §3.4 | EnhancedDerivedSheaves §E5:presentability.2 | yes | yes | *categoricalModuleBaseChange* |
| §3.4 | EnhancedDerivedSheaves §E5:abstract.2 | yes | yes | |
| §3.5 | EnhancedDerivedSheaves §E3.2 | yes | yes | *adjointFunctorTheorem* (line 1166 at head) |
| §3.5 | EnhancedDerivedSheaves §E5:abstract.2 | yes | yes | |
| §4.1 | EnhancedDerivedSheaves §E5:abstract.2 | yes | yes | *moduleObjects* |
| §4.1 | EnhancedDerivedSheaves §E5:presentability.2 | yes | yes | *categoricalModuleBaseChange* |
| §4.2 | EnhancedDerivedSheaves §E5:presentability.2 | yes | yes | |
| §5.3 | RationalAnalyticPrismatization §0.1 | yes | yes | name `StRing` only |
| §6.1 | EnhancedDerivedSheaves §E5:abstract.1 | yes | partly | no monoidal structure on hC (R01) |
| §6.3 | EnhancedDerivedSheaves §E5:presentability.2 | yes | yes | |
| §6.4 | EnhancedDerivedSheaves §E5:presentability.2 | yes | yes | *spectra*, *presentableTensor* |
| §6.4 | EnhancedDerivedSheaves §E5:presentability.4 | yes | yes | *IsDualizablePresentable* |
| §6.4 | EnhancedDerivedSheaves §E5:presentability.8 | yes (added) | yes | `Sp`-modules are the stable ones |
| §7.4 | GeneralizedCohomology §2.11 | yes | yes | relative adjunctions |
| §9.1 | GeneralizedCohomology §2.11 | yes | yes | nested universes |
| §9.2 | EnhancedDerivedSheaves §E5:presentability.2 | yes | yes | *presentable_limit*, *presentable_limit_right* |
| §9.3 | EnhancedDerivedSheaves §E3.1 | yes | yes | Kan extensions |
| §9.3 | EnhancedDerivedSheaves §E0.4 | yes | yes | stability |
| §E0.9 (added) | EnhancedDerivedSheaves §E0.5, §E0.8; GeneralizedCohomology G2.11 | yes | yes | consumed through BordismFormalGroups F6.5 as the supplier writes it |
| §E5:presentability.7–.8 (added) | EnhancedDerivedSheaves §E5:presentability.2 | yes | yes | *presentableTensor*, *spectra*, *stabilization* |

Downstream use: `A ↦ Mod_A(C)` is a fully faithful κ-good functor `CAlg(C) → CAlg(Mod_C(Pr^L_κ))` with right adjoint `End(1)` (§4.1; the Summary's second headline; RationalAnalyticPrismatization §0.1 and AnalyticStacks §7.3 use it), 7 clauses: regular κ → Mathlib `Cardinal.IsRegular`; C a commutative algebra of `Pr^L_κ` → §2.2 with EnhancedDerivedSheaves §E5:abstract.2 *commutativeAlgebras*; `Mod_A(C)` symmetric monoidal → §3.2, §E5:abstract.2 *moduleObjects*; `Mod_C(Pr^L_κ)` → §3.4; κ-good → §0.2 with §E5:presentability.3; right adjoint → §E3.2 *adjointFunctorTheorem*; `End_D(1)` → §3.5.

Downstream use: ambidexterity, `F^R ⊣ F` when unit and counit have right adjoints (§8.2; the Summary's third headline; RationalAnalyticPrismatization §0.4), 7 clauses: n ≥ 3 and M in `nPr` → §5.1; `Hom_M`, `End_M` → §3.5; `h₂M`, `h₂(End_M(X))` → §7.1 on Mathlib `CategoryTheory.Bicategory`; adjunctions → Mathlib `CategoryTheory.Bicategory.Adjunction`; whiskering → §7.2 with Mathlib `CategoryTheory.Pseudofunctor.mapAdjunction`; right adjoints of composites → §8.1 with Mathlib `CategoryTheory.Bicategory.Adjunction.comp`; the conclusion → Mathlib `CategoryTheory.Bicategory.Adjunction`.

Downstream use: full faithfulness on dualizable objects (§6.2; the source of RationalAnalyticPrismatization §0.2's route per the Scope table), 5 clauses: symmetric monoidal F → Tau Ceti `SSet.SymmetricMonoidal`; right adjoint G and the unit `1 → G(1)` → EnhancedDerivedSheaves §E3.2; dualizable Y → §6.1 → monoidal structure on hC: no provider (R01); closure under κ-filtered colimits → §0.2, Tau Ceti `SSet.IsCardinalFiltered`; mapping anima → EnhancedDerivedSheaves §E0.5. No probe statement written: none of the three is statable at the pins (no κ-compact objects, no ∞-category `CAlg(C)`, no tricategory or monoidal homotopy category in the pinned Mathlib or Tau Ceti).

Overlap check: read EnhancedDerivedSheaves (on main and its open revisions, none of which adds an id this pull request adds), RationalAnalyticPrismatization and AnalyticStacks. Shared objects and their owners:
- `Pr^L_κ`, Gabriel–Ulmer duality, ⊗ on `Pr^L_κ`, `A ↦ Mod_A(C)`, the tower, `StRing` and the relative tensor law: RationalAnalyticPrismatization §0.1 on main for its κ, kept here for every regular κ (a question for the human reviewers).
- The ambidexterity criterion: RationalAnalyticPrismatization §0.4 for (∞, 3)-categories; §8.2 here for objects of `nPr`.
- `Mod_{D(S)}(Pr^L_κ)`, CAlg of it and `A ↦ Mod_A(V)`: used by AnalyticStacks §§7.2–7.3 without being stated there; owned here.
- κ-compactness in `Cat∞`, the complete Segal presentation, `Fun^L` as internal Hom and `Sp` idempotent: EnhancedDerivedSheaves §§E0.9 and E5:presentability.7–.8, which this pull request adds.

- Source locators checked against the cached texts: about 135 (Gest 38, Aok25 37, HA 31, HTT 28, Ste20 8, Ara26 3). All of them, and all fifteen sampled sections, are correct. Printed pages were confirmed from running heads: HTT is the PDF page minus 18; HA and Gest equal the PDF page.
- Library declarations opened at the pins, all present: Mathlib `SSet.QCat.bicategory`, `CategoryTheory.ExactPairing`, `CategoryTheory.Bicategory.Adjunction` and `.comp`, `CategoryTheory.Pseudofunctor.mapAdjunction`, `CategoryTheory.Pseudofunctor`, `Cardinal.IsRegular`, `Cardinal.univ`, `SSet.Quasicategory`; Tau Ceti `SSet.spaces`, `SSet.catInfty`, `SSet.IsLocallySmall`, `SSet.IsCardinalFiltered`, `SSet.HasCardinalFilteredColimits`, `SSet.PreservesCardinalFilteredColimits`, `SSet.HasColimitsOfSize`, `SSet.SymmetricMonoidal`, `SSet.InfinityOperad` and `.Hom`, `TauCeti.Biequivalence`, `TauCeti.Assoc.infinityOperad`, `TauCeti.LM.infinityOperad`. No κ-compact objects, presentable quasicategories or monoidal homotopy category exist at the Tau Ceti pin.
- Cross-roadmap citations resolved: 58 rows above, one partial (R01). The supplier additions are placed at the ends of layers E0 and E5:presentability under the next free ids, change no old line and add no list line. Their locators are given in this README.
- Automatic checks: all passed at this head, and a re-run of the gate passed. Dependency check output: `depcheck: 27 roadmaps, 118 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/PresentableNCategories/Suggested.lean` exits 0 with no output. The file declares nothing, so there is no `#check @` comparison and no one-tactic probe to run. Its docstring names each headline and its missing carrier, which I checked at the pins.
- Ownership against open pull requests: the 30 sibling checkouts were searched. QuasicoherentSheavesOnPrestacks uses dualizable objects without defining them, so §6.1 has no second owner there. The InfinityCategoryTheory family was read through the roadmaps tool.

Source independence: 21 passages compared with 5 sources (Gest, Aok25, HA, HTT, Ste20). None shares wording beyond runs the mathematics forces: the longest is five words, in §1.1's proof route against Gest's proof of Theorem 2.9, and §2.5's three-step route is the only argument of Aok25 Proposition 2.12. Largest share: Gest, about 55 of 175 locators. Contents compared with Gest Lectures II–VI: independent. Layers 1–2 mix Lectures II and III, Layer 6 draws on Lectures IV and VI before Layers 7–8 (Lecture IV), and Layer 9 is from Aok25. The order of Layers 0–5 is forced by the *Needs:* lines of §§2.1, 3.1–3.5, 4.1 and 5.1–5.3.

Research link: Layers 0–5 are the fixed-κ foundations of Scholze–Stefanich's Stefanich rings and Gestalten (Gest, 2026) and of Aoki's presentable n-categories (Aok25, 2025). Layer 9 proves Aoki's Theorems A and B, refuting Stefanich's limit conjecture (Ste20, 2020). This rests on the README's Summary and on Gest and Aok25.

## Not verifiable

- none: every sampled locator and every locator of the additions was read in its cached text.

## Source issues

- **Error** in Gest at Proposition 3.8, p. 26: the source says the comparison `Ind_κ Fun^{κ-rex}(C^κ, D^κ) → Fun^L(C, D)` is an equivalence for κ-compact C and every regular κ; it should be for uncountable κ only: at ℵ₀ it fails for `C = Fun(Bℕ, Ani)`; affects nothing.
- **Misprint** in Gest at Example 3.5 (1κ), p. 23: the source says the comparison is an equivalence "of" `|I| < κ`; it should be "if" `|I| < κ`; affects nothing.
- **Misprint** in Gest at Remark 3.16, p. 28: the source says `(nPr^L_κ)^κ` equals `Ind_κ(nRex^κ_κ)`, a large category; it should be `nPr^L_κ = Ind_κ(nRex^κ_κ)`, equivalently `(nPr^L_κ)^κ = nRex^κ_κ`; affects nothing.
- **Gap** in Gest at Remark 3.16, p. 28: the source says `Mod_{nRex^κ_κ}(Rex^κ_κ)` lies in `CAlg(Rex^κ_κ)` for every n; it should justify that `nPr` is κ-compact in `1Pr` for n ≥ 2, which is not shown; affects a stated result.
- **Misprint** in Gest at Remark 4.3, p. 31: the source says the right adjoints `(n+1)Pr → nPr` are forgetful functors for every n ≥ 0; it should exclude n = 0, where the right adjoint of `Ani → 1Pr` is `C ↦ (C^κ)^≃`; affects nothing.
- **Error** in Aok25 at Example 4.13, p. 12: the source says the constant diagram `Y(0)` is not α-nilpotent; `Y(0)` is 𝕊 at 0 only, equals `X(0)`, and is 1-nilpotent; it should use `Y(2^α)`, which is not `2^α`-nilpotent; affects the proof.
- **Error** in Aok25 at the proof of Proposition 4.16, p. 12: the source says the ordinal sum λ + λ equals λ and uses X for λ + λ in `Dom_λ`; it should use an ordinal of cardinality κ closed under adding `2^{κ+ω+2}`, since `X(λ)` is not λ-compact; affects the proof.
- **Error** in Aok25 at Lemma 2.11 and Remark 2.10, p. 5: the source says `Mod_(−)(C)` is a morphism of `CAlg(Pr_κ)`; with its coproduct tensor product `CAlg(C)` is not a commutative algebra of `Pr_κ`; it should say a coproduct-preserving morphism of `Pr_κ`; affects nothing.
- **Misprint** in Aok25 at the proof of Proposition 4.10, p. 11: the source concludes `E_n ∈ T^n_κ` and `D ∈ T^{ω+1}_κ`; it should be `T^n_λ` and `T^{ω+1}_λ`, the coproducts used being λ-small; affects nothing.
- **Misprint** in Ste20 at Notation 5.5.4, p. 84: the source calls `Pr^L_κ` and `Cat^{rex(κ)}` full subcategories while restricting their morphisms; it should say non-full subcategories; affects nothing.
- **Misprint** in HTT at Definition 4.4.5.2, printed p. 304: the source says `Idem^+` is the nerve of J; it should be the nerve of the category R just defined; affects nothing.

## For the human reviewers

- Ownership: RationalAnalyticPrismatization §§0.1, 0.4 (on main, earlier in the merge order) state `Pr^L_κ`, Gabriel–Ulmer duality, `A ↦ Mod_A(C)`, the tower, `StRing`, ambidexterity; this roadmap owns them (line 1445), per an operator decision that RationalAnalyticPrismatization later cite it.
- Ownership: PresentableInfinityCategories §§5.3–5.5, 5.8, 6.7.1 and AccessibleInfinityCategories §§3.1.3–3.1.4, 8.4 (open pull request #2270, another author, not in the merge order) plan `Pr^L_κ`, its duality and compactness in `Cat∞` on other carriers (README lines 1454–1461).
- Scope: the main sources Gest (lecture notes, 2026), Aok25 (arXiv, 2025), Ste20 (arXiv, 2020) and Ara26 (arXiv, 2026) are not refereed as cited. HTT is published (Annals of Mathematics Studies 170), and HA is Lurie's book manuscript.
- Scope: §§9.3–9.4 replace Aoki's ordinal λ + λ in the proof of Aok25 Proposition 4.16 and Theorem 4.14 by the roadmap's own ordinal of cardinality κ. I recomputed the steps; no published source states this repair.
