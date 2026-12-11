<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/31142#issuecomment-7625107323 -->
Review (claude) of 01f0e25

Verdict: needs_changes

**Source independence:** 12 passages compared with 3 sources (Gest, Aok25, HA), none shared beyond formulas; largest share Gest, 53 of about 157 locators; contents compared with Gest: independent.

**Research link:** Layers 0–5 are the fixed-κ presentable n-categories of Aoki (2025) and of Scholze's 2026 lecture notes on joint work with Stefanich, which build Stefanich rings and Gestalten on them; Layer 9 is Aoki's comparison with Stefanich (2020) and his counterexample to Stefanich's Conjecture 5.5.1. Rests on the README's sources, read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) In §9.3 the reason given for `c_λ(F) ≥ κ` is false as written, and "α-nilpotent" is used in two statements without a definition

   An implementer of §9.3 is asked to prove a lower bound "since every object of `T^α_λ` is 2α-nilpotent while the constant diagram `Y(0)` is not α-nilpotent for any α < κ" (§9.3, line 1224), and to prove a restatement of Aoki's Lemma 4.17 "on α-nilpotent objects" (line 1227); the README nowhere says what α-nilpotent means, and with the source's definition both halves of the quoted sentence fail.

   How I know. Aok25 Example 4.13 (Aok25 lines 546–558) defines `D : κ^op → Sp` to be α-nilpotent when `D(β + α) → D(β)` is zero whenever `β + α ∈ κ`. (a) At α = 0 the README's claim says every object of `T^0_λ(F(C^λ)) = F(C^λ)` is 0-nilpotent, i.e. zero; but `X(0) = Y(0) ≠ 0` lies there. The source's bound is `2^α` (ordinal exponentiation): `2^0 = 1` and the `X(α)` are 1-nilpotent, the inductive step doubles (`2^α · 2 = 2^(α+1)`), and the source's closing remark `|2^α| = |α|` for infinite α only makes sense for the exponential. The superscript was lost. (b) With Y the Yoneda embedding of the ordinal κ into `Fun(κ^op, Sp)`, as the README says, `Y(α)(β) = 𝕊` for β ≤ α and 0 otherwise. So `Y(0)` is the skyscraper at 0: it is not a constant diagram, it equals `X(0)`, and it is 1-nilpotent. The object that works is `Y(β)`: the map `Y(β)(0 + γ) → Y(β)(0)` is the identity for γ ≤ β, so `Y(β)` is γ-nilpotent exactly for γ > β; for α < κ infinite take `β = 2^α < κ`, then `Y(β) ∈ D^λ` is compact and not `2^α`-nilpotent. (The genuinely constant diagram would not do either: for λ = κ it is a κ-indexed colimit of the `Y(α)` and is not λ-compact.) The stated result `c_λ(F) ≥ κ` is true; its stated reason is not.

   Smallest change: define the term where it first appears ("call `D : κ^op → Sp` α-nilpotent when `D(β + α) → D(β)` is zero for all β with `β + α < κ`"), write `2^α`-nilpotent (ordinal exponentiation), and replace the witness by "`Y(β)` is not γ-nilpotent for γ ≤ β, so for α < κ the object `Y(2^α)` is not in `T^α_λ(F(C^λ))`". Tested on the refuting instance: at α = 0 the bound reads "1-nilpotent", which `X(0)` satisfies, and `Y(1)` (𝕊 at 0 and 1 with identity transition) is not 1-nilpotent, so it is not in `T^0_λ`. A Check with these two values would pin the convention.

**Summary.** The design is mathematically careful and its sources, supplier citations and library names resolve; one finding blocks it. In §9.3 the sentence that justifies the lower bound `c_λ(F) ≥ κ` is false as written (a lost exponent and a wrong witness object, both traceable to the source), and the notion it rests on, α-nilpotence, is never defined although a target of the section is stated in terms of it. Besides that there are seven small corrections and four format notes, none blocking. Two ownership questions (the overlap with RationalAnalyticPrismatization Layer 0 on main and with the open PresentableInfinityCategories) follow a decision recorded at triage and are put to the human reviewers, not raised as findings.

## C01 — §5.3 hands the colimit of the tower to "StefanichRings", which exists nowhere, while the Scope section hands it to RationalAnalyticPrismatization Layer 0

§5.3 (line 795) says the name and further theory of the colimit "belong to StefanichRings (Scope and ownership)"; the Scope section (line 1336) says Stefanich rings are the subject of RationalAnalyticPrismatization Layer 0, and no roadmap called StefanichRings is on main, in an open pull request or on the board. RationalAnalyticPrismatization §0.1 on main defines `StRing` as exactly this colimit in `Pr^L_κ`, "equivalently the limit along the right adjoints", with the same description by sequences. A reader following the pointer finds nothing. Replace the clause by "this colimit is the ∞-category `StRing` of RationalAnalyticPrismatization §0.1, which owns its name and further theory", and say in one clause what §5.3 adds (existence for every regular κ from §§1.4 and 5.2).

## C02 — The Summary and "Downstream consumers" say RationalAnalyticPrismatization and AnalyticStacks cite this roadmap; on main they do not

The overview (line 37) says they "use the objects built here" and the consumers list (lines 1275–1281) says §0.1 "cites Layers 0–5", §0.3 "cite §7.4", and so on. RationalAnalyticPrismatization §0.1 on main has `*Needs:*` EnhancedDerivedSheaves §§E0.8, E5:presentability.1–.2, E5:abstract.2, E5:abstract.5 only, and no README on main mentions PresentableNCategories. Say what is true now: those sections state these objects themselves (for uncountable κ) and the sections named here are the ones they would cite.

## C03 — The module-category headline of the Summary asks that the tensor product be "κ-good in each variable", which is not the hypothesis of Layer 3

Read literally (line 20) it asks that `c ⊗ −` preserve κ-compact objects for every c, which fails already for `C = Ani`, `κ = ℵ₀`, c an infinite set (`c × ∗ = c` is not compact). Layer 3's standing hypothesis (line 529) is the right one: the tensor product preserves colimits in each variable and carries pairs of κ-compact objects to κ-compact objects. Use that wording in the headline.

## C04 — `Mod_B(Mod_A(C)) ≃ Mod_B(C)` in §3.4 is HA Corollary 3.4.1.9, not 3.4.1.8

§3.4 (line 623) cites "HA Corollaries 3.4.1.7 and 3.4.1.8, p. 402". Corollary 3.4.1.8 (HA line 15289) is the fibre-product description of `Mod^O(Mod^O_A(C))`; the equivalence with `Mod_B(C)` for `A → B` is Corollary 3.4.1.9 (HA line 15293, same page). Cite 3.4.1.7 and 3.4.1.9.

## C05 — In §5.5 "for these n" refers to n = 0, 1, but the displayed identities hold for levels 1 and 2

The statement is about `((n+1)Pr)^κ` for n = 0, 1; the next sentence (line 830) then asserts `(nPr)^κ ≃ nRex^κ_κ` "for these n", which at n = 0 names an undefined `0Rex^κ_κ`. Write "for n = 1, 2".

## C06 — "maps to the colimit fully faithfully, with left adjoint `A_n ↦ (…, A_n, Mod_{A_n}(nPr), …)`" in §5.3 describes the map itself, not an adjoint of it

The displayed formula (line 795) is the functor `CAlg(nPr) → colim`; it is left adjoint to the projection `A ↦ A_n`. As written it reads as if the embedding had a further left adjoint. Say "given by … , left adjoint to the projection `A ↦ A_n`".

## C07 — The three statements planned for suppliers are referred to as "gaps" in six `*Needs:*` and Dependencies lines, and the third is also a target of §1.1

The lines at 274, 383, 401, 454, 524, 947 and 968 say "gap: …" or "the gap on …". In the package these must be citations of the new supplier sections by their ids, since a roadmap leaves no gap. Two points for whoever writes the additions. (a) The compactness statement planned for GeneralizedCohomology is phrased with "κ-compact object", a notion that roadmap does not define: it is EnhancedDerivedSheaves §E0.8 (*IsKappaCompact*), and EnhancedDerivedSheaves consumes GeneralizedCohomology §2.11, so the new section must either be phrased in GeneralizedCohomology's own terms (mapping anima commuting with κ-filtered colimits) or be placed in EnhancedDerivedSheaves, where both `Cat∞` (§E0.5) and compactness are available; citing §E0.8 from GeneralizedCohomology would make a cycle. (b) §1.1's fourth bullet (line 264) already states the same fact as a target of this roadmap with the same source; keep one of the two. The plan records the statement as needed by 1.1 and 2.1, the README also by §2.3. I found none of the three statements in EnhancedDerivedSheaves, GeneralizedCohomology, another roadmap on main or an open one (search for the internal Hom of `PrL`, `Mod_{Sp}(PrL)` and idempotent algebras of `PrL`: no match).

## N01 — Gest Proposition 4.1 begins on p. 29; §7.1 (line 996) and §3.2 cite its statement as "p. 30" (the proof is on p. 30; §7.4 has "pp. 29–30").

## N02 — §7.4's last Check refers to "`t₀ ⊣ p` of the Conventions", but the Conventions state only `p ⊣ t₁` and the failure of `p ⊣ t₀`; add `t₀ ⊣ p` there or drop "of the Conventions".

## N03 — In §9.3 "κ-good functors carry `T^α_κ(S)` into …" (line 1213): Aok25 Lemma 4.2 is about morphisms of `Rex_κ`, functors of small ∞-categories preserving κ-small colimits; "κ-good" is this roadmap's word for functors of the large ∞-categories.

## N04 — A possible extra sentence in the proof route of §1.1: at `κ = ℵ₀` monadicity also needs `Fun(Idem, −)` applied to the split realization, since `Rex_{ℵ₀}` asks for idempotent completeness.

## Questions for the author

- §7.3 assumes F and G κ-compact. For n ≥ 3 the argument given seems to show more: `id_F` is a κ-compact object of `Hom_{Hom_M(X,Y)}(F, F)` for every F (it is the image of the unit under `1 → Hom(F, F)`), so unit and counit would be κ-compact 2-cells with no hypothesis on F and G, and the hypothesis would only serve to place the 1-cells in `h₂^κM`. Is that intended? I checked it on `M = 2Pr`, `F = Ani^I` with `|I| ≥ κ`, where the triangle identity fails in `h₂M` (the composite is the formal colimit of the `e_J`, not `e_I`), so there is no contradiction, but I did not prove the general claim.
- §6.4's route uses §2.3 for an object that is κ-compact in `Pr^L_{κ,st}`; §2.3 needs κ-compactness in `Pr^L_κ`. I believe the passage holds for uncountable κ because `Sp` is κ-compact in `Pr^L_κ`; should the route say so?

## Verified sound

**Dependency check** (output): `candidate: PresentableNCategories is not in the merge order yet; checked as if placed after WeakFactorizationOfBirationalMaps (the intake inserts it when its design is accepted)`; `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`. No UPWARD or CYCLE line. Suppliers are EnhancedDerivedSheaves and GeneralizedCohomology, both on main; nothing is consumed from RationalAnalyticPrismatization, AnalyticStacks, QuasicoherentSheavesOnPrestacks or PresentableInfinityCategories.

**Elaboration.** not available (this lane does not elaborate; a design has no `Suggested.lean`). The README says no headline is statable at the pins; I confirmed that the pinned Tau Ceti has `SSet.HasCardinalFilteredColimits`, `SSet.IsLocallySmall`, `SSet.catInfty`, `SSet.spaces`, `SSet.SymmetricMonoidal`, `SSet.InfinityOperad` but no compact objects, Ind-completion or presentable quasicategories (the file on cardinal filtered colimits only announces them).

**Library names opened at the pins (15, all found).** Mathlib: `SSet.QCat.bicategory` (`Mathlib/AlgebraicTopology/Quasicategory/StrictBicategory.lean`), `CategoryTheory.Bicategory.Adjunction.comp` with `f₁ ≫ f₂ ⊣ g₂ ≫ g₁` and `Pseudofunctor.mapAdjunction` (`Mathlib/CategoryTheory/Bicategory/Adjunction/Basic.lean`), `Cardinal.IsRegular` (`Mathlib/SetTheory/Cardinal/Regular.lean`), `Cardinal.univ` (used in `Mathlib/SetTheory/Ordinal/Univ.lean`). Tau Ceti: `TauCeti.Biequivalence`, `SSet.IsLocallySmall`, `SSet.IsCardinalFiltered`, `SSet.HasCardinalFilteredColimits`, `SSet.PreservesCardinalFilteredColimits`, `SSet.HasColimitsOfSize`, `SSet.SymmetricMonoidal`, `SSet.InfinityOperad`, `SSet.spaces`, `SSet.catInfty`.

**Supplier citations of the sampled sections** (resolved on main).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.3 | EnhancedDerivedSheaves §E5:presentability.2 (*PrR*, `PrL ≃ PrRᵒᵖ`) | yes | yes | "Taking adjoints identifies *PrL* with the opposite of *PrR*" |
| 0.3 | EnhancedDerivedSheaves §E5:presentability.3, §E3.2 (*adjointFunctorTheorem*) | yes | yes | *rightAdjoint_preservesKappaFiltered_iff* is stated for C κ-accessible |
| 0.4 | EnhancedDerivedSheaves §E0.8 (*IsAccessibleFunctor*), §E3.2 | yes | yes | |
| 1.1 | EnhancedDerivedSheaves §E0.5, §E5:abstract.4 (*idemCompletion*), §E5:abstract.5 (*barrBeckLurie*), §E0.8 | yes | yes | *idemCompletion* stands under the heading "Stable monoidal structures" |
| 1.1 | GeneralizedCohomology §2.11 (`Cat∞` colimits, generation by `Δ[0]`, `Δ[1]`) | yes | yes | |
| 1.3 | EnhancedDerivedSheaves §E5:presentability.2 (*presentable_limit*), §E0.4 (*IsFinal*, *isFinal_iff_colimit*) | yes | yes | |
| 1.4 | EnhancedDerivedSheaves §E5:presentability.2 (*presentable_limit_right*) | yes | yes | limits in *PrR* computed in `Cat∞` |
| 2.2 | EnhancedDerivedSheaves §E5:presentability.2 (*presentableTensor*, *presentableTensorUniversal*), §E5:abstract.1–.2 | yes | yes | |
| 2.2 | GeneralizedCohomology §2.11 (monoidal Ind by Day convolution) | yes | yes | |
| 3.2 | EnhancedDerivedSheaves §E5:abstract.2 (*leftModuleObjects*, *moduleObjects*, *extensionScalars*, *moduleUnit*) | yes | yes | |
| 3.2, 7.4 | GeneralizedCohomology §2.11 (relative adjunctions) | yes | yes | "relative adjunctions over a simplicial base" |
| 3.4, 4.2, 6.3 | EnhancedDerivedSheaves §E5:presentability.2 (*categoricalModuleBaseChange*) | yes | yes | `M ⊗_C RMod_A(C) ≃ RMod_A(M)` |
| 1.2 Check | GeneralizedCohomology §2.11, Checks (even Euler characteristic) | yes | yes | |
| Scope | AnalyticStacks §0.7, §§7.2–7.3; RefinedTraceMethods §4.1; QuasicoherentSheavesOnPrestacks §1.2 (open); PresentableInfinityCategories §§5.3–5.5, 5.8 (open) | yes | yes | comparisons only, not supply |

All 31 italic EnhancedDerivedSheaves names cited in the README occur in that roadmap on main.

**Sources: the seeded sample (15 targets) and what else I opened.** Read at the locator in the extractions: Gest Fact 1.14, Definitions 1.15, 2.2, 2.7, Theorems 2.4, 2.9 with footnote 9, Proposition 2.11 and its sketch, Corollary 2.12, Corollary 3.2, Proposition 3.3 with proof, Theorem 3.4, Example 3.5, Definition/Proposition 3.6, Proposition 3.8, Definition 3.9, Remark 3.10, Theorem 3.11, Example 3.12, Definition 3.13, Remark 3.16, Proposition 4.1, Definition 4.2, Remark 4.3, Proposition 4.4, Remark 4.5, Corollaries 4.6–4.7, Theorem 4.19, Definition 6.1, Lemma 6.3, Theorem 7.1 (pages agree except N01); Aok25 Example 1.1, Definition 1.2, Theorems A–B, Lemmas 2.1, 2.2, 2.4, 2.5, 2.11, Propositions 2.3, 2.7, 2.12, 2.15, Remarks 2.9, 2.10, Definition 2.17, Theorem 2.18, Lemmas 2.19–2.20, Propositions 3.1–3.2, Remark 3.3, all of §4 through the proof of Theorem 4.14; Ste20 Conjecture 5.5.1, Definition 5.5.2, Proposition 5.5.3, Lemma 5.5.5; Ara26 Corollary B.6, Theorem B.8, Corollaries B.10–B.11; HA and HTT: 44 items located and their printed pages computed (HA printed = PDF; HTT printed = PDF − 18), all as cited except C04. No locator was flagged by the author as unverified.

**Adversarial table** (sampled targets, headlines, and the target of R01).

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.3 `Pr^L_κ ≃ (Pr^R_κ)^op` | free/forgetful `Set ⇄ Ab` at ℵ₀; `⊕_ℕ ⊣ ∏_ℕ` on `D(ℤ)` | forgetful preserves filtered colimits, free sends finite sets to compact groups; `∏_ℕ` fails filtered colimits and `⊕_ℕ ℤ` is not compact, on both sides | consistent | none |
| 0.4 inclusion `Pr^L_κ ⊆ Pr^L_λ` not full | `X ↦ X × ℕ` on `Ani` | sends `∗` to ℕ: not ℵ₀-compact, ℵ₁-compact | holds | none |
| 1.1 G does not preserve coproducts | `Δ[0] ⊔ Δ[0]` | in `Rex_{ℵ₀}`: `0 × 0 = 0 ↔ Δ[0]`; in `Cat∞`: two points, no initial object | holds | none |
| 1.3 κ-small products | `∏_I Ani`, `|I| < κ` and `|I| ≥ κ` | `(∗)_I` is a κ-small coproduct of generators when `|I| < κ`; for `|I| ≥ κ`, `Map((∗)_I, colim_J e_J) = ∗` but `colim_J Map((∗)_I, e_J) = ∅` | holds; hypothesis needed | none |
| 1.3 pullbacks, cofinality lemma | HTT Lemma 5.4.6.5 hypotheses | asks `τ > κ` regular; used with `τ = κ`, second cardinal ℵ₀, so κ > ℵ₀ | uncountability is in the statement | none |
| 1.4 colimit = limit along right adjoints | `C_n = Ani^n` extended by `∅` | limit along projections `Ani^ℕ` contains `(∗)_i`; the union does not and has no terminal object | holds | none |
| 2.2 tensor product | `Ani^3 ⊗ Ani^3`; unit | `Ani^9` against product = coproduct `Ani^6`; `Map(Ani, C) = (C^κ)^≃` commutes with κ-filtered colimits | holds | none |
| 2.3 comparison of internal Homs | `C = Fun(Bℕ, Ani)`, κ = ℵ₀; `C = ⊔_I Ani`, `|I| ≥ κ` | free ℕ-anima is compact in `Fun(Bℕ, Ani)` with underlying anima ℕ, not a retract of an object of `Fun(Bℕ, Ani^{ℵ₀})`; `Ind_κ(∏_I Ani^κ) ≠ ∏_I Ani` | both hypotheses (uncountable κ, C κ-compact) needed, as stated | none |
| 2.4 successor κ | `κ = ℵ₁`; κ uncountable limit | shapes `∅`, span, ℕ give all countable colimits (HTT 4.4.2.6); number of regular λ < κ is κ, so the diagram is κ-filtered and not κ-small | holds | none |
| 3.2 compact modules | `k[ε]/ε²` over k, κ = ℵ₀ and ℵ₁; `k[x]` | k has compact underlying object, infinite free resolution: not compact, ℵ₁-compact; restriction sends `k[x]` to `⊕_ℕ k` | uncountability needed, as stated | none |
| 3.4 `Mod_C(Pr^L_κ)` | `C = Ani` | `Mod_Ani(Pr^L_κ) = Pr^L_κ`, not full in `PrL` (`X ↦ X × A`, `|A| ≥ κ`) | holds | C04 (locator) |
| 4.1 embedding is a morphism of `Pr^L_κ` only | `CAlg(D(ℚ))` with coproduct `⊗` | `ℚ[t] ⊗ (ℚ[t] ⊔ ℚ[t])` has 3 variables, `(ℚ[t] ⊗ ℚ[t]) ⊔ (ℚ[t] ⊗ ℚ[t])` has 4; `ℚ[t] ⊗ ℚ = ℚ[t]` is not initial | the README's reading is right; the source's is not | source issue |
| 4.2 relative tensor | `B = B′ = k[x]` over k; `B′ = A` | `D(k[x, y])` with unit endomorphisms `k[x, y]` against `k[x] × k[x]`; both sides `Mod_B(C)` | holds | none |
| 5.5 compact objects of `(n+1)Pr` | n = 0; `A = k[x_i : i ∈ I]`, `|I| ≥ ℵ₁` | `(1Pr)^κ = Mod_Ani((1Pr)^κ)`; A is ℵ₁-compact as a module over itself, underlying dimension `|I|` | holds; indexing slip | C05 |
| 6.2 full faithfulness on dualizables | `Sp → Mod_{𝕊[1/p]}(Sp)` | `G(1) = 𝕊[1/p]`, `π_0 End(𝕊)`: ℤ against `ℤ[1/p]` | unit hypothesis needed | none |
| 6.3 self-duality | `R = 1`; `R = 1 × 1`; `k[x]` at ℵ₀ and ℵ₁ | identity; diagonal pairing on `V × V`; restriction `D(k[x]) → D(k)` not ℵ₀-good, ℵ₁-good | holds | none |
| 7.4 adjoints in `h₂^κ` | `ev_1 ⊣ const ⊣ ev_0` on `Fun(Δ[1], Ani)`; `− ⊗ ℤ[T]` | right adjoints of all three preserve filtered colimits; restriction sends `ℤ[T]` to `⊕_ℕ ℤ` | holds; orientation agrees with `p ⊣ t₁`, `t₀ ⊣ p` | N02 |
| 8.2 criterion, direction of cells | Gest 4.4 in applicative order against the diagrammatic statement; diagonal `X → X × X` for V stable and `V = Ani` | `η : 𝟙 X ⟶ F ≫ F^R` is `id → F^R F`; `ε^R : 𝟙 Y ⟶ F^R ≫ F` and `η^R : F ≫ F^R ⟶ 𝟙 X` are unit and counit of `F^R ⊣ F`; for `Ani` the right adjoints `a × b`, `(a, ∗)` fail coproducts and `∅`, the left adjoints `a ⊔ b`, `(a, ∅)` exist | holds; the two forms do not mix | none |
| 9.3 nilpotence bound | α = 0; `Y(0)`, `Y(1)` | "2α-nilpotent" at α = 0 means zero, but `X(0) ≠ 0`; `Y(0)` is supported at 0 and 1-nilpotent; `Y(1)` is not 1-nilpotent | the stated reason fails | R01 |
| 9.3 Lemma 4.17 | Kan extensions along `κ ⊆ κ + γ` and the final segment | both are extension by zero on presheaves; `j_! D → j_* D` is an equivalence since `lim_{β<κ} D(β) = 0` for nilpotent D | holds | none |
| 9.4 `Dom_κ` | identity of C; `0 → C` | cofibre 0; cofibre `C ≠ 0` | holds | none |
| headline: tower embeddings | `M = ℤ` in `CAlg(Ani)`; `Sp` | `Mod_ℤ(Ani) = Fun(Bℤ, Ani)`, unit endomorphisms ℤ; `Sp` not in the image (`∅ ≠ ∗` in every `Mod_M(Ani)`) | holds | none |

**Downstream use.**

- Downstream use: the module-category embedding as RationalAnalyticPrismatization §0.1 states it, 5 clauses: C symmetric monoidal κ-compactly generated with κ-compact unit and tensor → Layer 3 standing hypothesis, §3.1; `CAlg(C)` → §3.3; `CAlg(Mod_C(Pr^L_κ))` → §3.4; fully faithful with right adjoint `End_D(1)` → §4.1 (EnhancedDerivedSheaves §E5:abstract.2 for `Mod_A`); a morphism of `Pr^L_κ` → §4.1 with §§1.1, 3.5.
- Downstream use: "f has a right (left) adjoint in `A_{m+1}`" of RationalAnalyticPrismatization §§0.3–0.4 and "adjoint in `Pr_X`" of AnalyticStacks §7.3, 4 clauses: `A_{m+1}` an object of `(m+1)Pr`, m ≥ 1 → §5.1; its 1-morphisms and 2-morphisms → §7.1 (`h₂^κ`, the κ-good cells); adjunction → Mathlib `CategoryTheory.Bicategory.Adjunction`; V-linear colimit-preserving right adjoint at level two → §7.4.
- Downstream use: the ambidexterity criterion as RationalAnalyticPrismatization §0.4 applies it, 4 clauses: an object of `nPr`, n ≥ 3 (there `A_{m+2}`, m ≥ 1) → §5.1; F with right adjoint → §7.1; unit and counit with right adjoints in the endomorphism objects → §8.2 (i) with §7.1 for `h₂(End_M(X))`; conclusion `F^R ⊣ F` → §8.2. That section states it for an arbitrary (∞, 3)-category; the form here covers its use.

**Duplication audit.** By object: κ-compact objects, `PrL`, the tensor product, algebras and modules are cited from EnhancedDerivedSheaves and not restated; `Ind_κ` and `Cat∞` from GeneralizedCohomology §2.11; bicategories and adjunctions from Mathlib. Dualizable objects of a symmetric monoidal ∞-category (§6.1): EnhancedDerivedSheaves §E5:presentability.4 defines dualizability only for presentable stable ∞-categories, and QuasicoherentSheavesOnPrestacks (open) uses the notion and states detection in limits; §6.1 states the definition and says so. No id this README cites is dropped by an open pull request, no other open pull request changes this roadmap, and it is not a second copy of a roadmap on main.

Overlap check: read EnhancedDerivedSheaves, RationalAnalyticPrismatization, AnalyticStacks (main), QuasicoherentSheavesOnPrestacks and PresentableInfinityCategories (open); `Pr^L_κ`, Gabriel–Ulmer duality, `A ↦ Mod_A(C)`, the tower and the ambidexterity criterion are stated both here and in RationalAnalyticPrismatization §§0.1, 0.4 (owner on main: RationalAnalyticPrismatization, for uncountable κ; here for every regular κ, with the coincidences tabulated in Scope); `StRing` is RationalAnalyticPrismatization's (C01); `Pr^L_κ`, `Pr^R_κ` and their duality are also planned by PresentableInfinityCategories §§5.3–5.5 on other carriers (no owner on main; this design keeps them on EnhancedDerivedSheaves' carriers, as the triage records); `A ↦ Mod_A` over `D(ℤ)` is QuasicoherentSheavesOnPrestacks §1.2, a special case not consumed. These two overlaps are for the human reviewers.

**Copyright and arrangement.** Passages set beside the source: the route of §1.1 against Gest's proof of Theorem 2.9 (6 consecutive words shared, "applying this to I and I▷"), the route of §1.3 against the proof of Proposition 3.3, the route of §2.4 against the sketch of Proposition 2.11, §2.3 against Proposition 3.8, §6.2 against Lemma 6.3, §8.2 against Proposition 4.4 and Remark 4.5, §6.3 against the proof of Corollary 4.7, §4.1 against Aok25 Lemma 2.11, §9.3 against Aok25 Definition 4.1 to Lemma 4.17, §9.4's route against the proof of Theorem 4.14, §3.1 against HA Lemma 5.3.2.12, §2.2 against HA Lemma 5.3.2.11. All are restatements in the README's own words; what coincides is formulas and lists of hypotheses. Arrangement: Gest's lectures II (self-membership), III (limits, colimits, tensor, modules, Stefanich rings), IV (pushforward, ambidexterity, dualizable categories) and VI do not map onto the layers: Layer 1 joins the proof of Theorem 2.9 with Lecture III's limits and colimits, Layer 2 places Theorem 2.9 and Proposition 2.11 after them (§2.1 needs §1.4), Layer 6 draws on Lectures IV and VI, Layers 7–8 split Lecture IV's §4.2, and Layer 9 is Aoki's. §9.3 lists the results of Aok25 §§4.1–4.3 in their order, which the proof of Proposition 4.16 forces.

Source independence: 12 passages compared with 3 sources (Gest, Aok25, HA), none shared beyond formulas; largest share Gest, 53 of about 157 locators; contents compared with Gest: independent.

Research link: Layers 0–5 are the fixed-κ presentable n-categories of Aoki (2025) and of Scholze's 2026 lecture notes on joint work with Stefanich, which build Stefanich rings and Gestalten on them; Layer 9 is Aoki's comparison with Stefanich (2020) and his counterexample to Stefanich's Conjecture 5.5.1. Rests on the README's sources, read.

## Not verifiable

- Elaboration and the one-tactic probe: no `Suggested.lean` at the design stage.
- Campion's note cited by Gest for Theorem 2.9 and Proposition 2.11 is not a source of the README and was not read; the README relies on Aok25 Proposition 2.3 and Gest's sketch instead.
- HTT Definitions 5.5.7.1 and 5.5.7.5: the second was read (HTT line 23608, printed p. 503); the first was located only by its neighbours (Proposition 5.5.7.2 on printed p. 501).
- Layers 3.5, 7.1–7.3 and 8.1 construct bicategories from enrichment up to homotopy; I checked the cells, the directions and the instances above, not the coherence of the construction.

## Source issues

- **Misprint** in Aok25 at Example 4.13, printed p. 12: the source says the constant diagram `Y(0)` is not α-nilpotent; it should be a representable `Y(β)` with β large, since `Y(0)` is supported at 0 and is 1-nilpotent; affects the proof.
- **Error** in Aok25 at Remark 2.10 and Lemma 2.11, printed p. 5: the source says `Mod_(−)(C)` is a morphism in `CAlg(Pr_κ)`; it should be a morphism of `Pr_κ` preserving coproducts, `CAlg(C)` with its coproduct not being an algebra of `Pr_κ`; affects nothing.
- **Gap** in Gest at Proposition 3.8, p. 26: the source says the two internal Homs agree for every κ-compact C; its proof needs κ uncountable, and at `ℵ₀` it fails for `Fun(Bℕ, Ani)`; affects a stated result.
- **Misprint** in Gest at Remark 3.16, p. 28: the source says the κ-compact objects of `nPr` are `Ind_κ(nRex^κ_κ)`; it should be `nRex^κ_κ`, with `nPr` its `Ind_κ`; affects nothing.

## For the human reviewers

- Scope: the source with the largest share of locators, Gest, is unpublished lecture notes (author page, February 2026, no arXiv version); the results taken from it are also in Aok25 (arXiv, 2025), HTT and HA. Whether that suffices is yours.
- Ownership: RationalAnalyticPrismatization §§0.1 and 0.4 on main state `Pr^L_κ`, the embedding, the tower and the ambidexterity criterion as their own targets; this design restates them in general and expects that roadmap to cite it later (`design/README.md`, Scope table).
- Ownership: PresentableInfinityCategories §§5.3–5.5 (open) plans `Pr^L_κ`, `Pr^R_κ` and their duality on other carriers; the design states them on EnhancedDerivedSheaves' carriers and names the coincidence without a citation either way.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "01f0e25bad3bd06ca43280640429faf2b7bc22f4", "job": "REV-DESIGN-PresentableNCategories", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
