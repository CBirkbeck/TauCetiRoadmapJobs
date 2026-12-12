# Review of StefanichRings (pull request #5481 at 0b329ad)
**Verdict:** needs changes

**Summary.** Changes are needed for one finding. The new §1.8 now proves the two facts about local systems that the previous review asked for, and its statements and proof route hold up. The classifying anima `B^j(G)` themselves are still neither defined nor cited, though §1.8 (iv) and the headline of §5.5 are stated about them and the induction uses `ΩB^{j+1}(G) ≃ B^j(G)`. There are two small corrections and one format note, none blocking. One scope fact about the main source is left to the human reviewers.

## R01 (P2) — The anima `B^j(G)`, on which §1.8 (iv) and the headline of §5.5 are stated, are defined nowhere, and the loop identification that drives the induction has no provider

An implementer cannot write the classifying-anima headline, nor carry out the induction of §1.8 (iv), from what the roadmap and its suppliers state. §1.8 (iv) (lines 458–464) takes K = B(G) and `B^j(G)` for j ≥ 2, and §5.5 (lines 1020–1043) is stated about `B^{n+1}(G)`. Neither section says what these anima are. Three properties of them are used:

1. each `B^j(G)`, j ≥ 1, is a pointed, connected, κ-small anima, which is the standing hypothesis on K in §1.8;
2. the loop anima of B(G) at its point is G with composition the group law, which is what makes `e_!R` the regular representation `R[G]` and ε its augmentation;
3. `ΩB^{j+1}(G) ≃ B^j(G)` (line 479), which is the inductive step of (iv) and gives the fibres `B^j(G)` of the iterated diagonals in §5.5 (a).

The *Needs:* line of §1.8 (lines 481–483) lists PresentableNCategories §§0.1, 1.3, GeneralizedCohomology §2.11 and EnhancedDerivedSheaves §§E5:abstract.5, E5:presentability.6, E1.3 and E5:abstract.4. None of these defines a classifying anima or a loop anima. The *Needs:* line of §5.5 (lines 1045–1047) adds nothing on them. Scope and ownership (lines 1241–1243) says that AlgebraicTopology §§8.8c–8.8d, the Eilenberg–MacLane models for topological spaces, are compared and not consumed, and that no comparison of anima with topological spaces is needed. At the pin, Tau Ceti has Eilenberg–MacLane spaces only for topological spaces (`IsEilenbergMacLaneSpace` in TauCeti/AlgebraicTopology/EilenbergMacLane/HomotopyEquiv.lean), not as objects of `SSet.spaces`. So the clause "the classifying anima `B^{n+1}(G)`" of the third headline has no provider.

The smallest change is a definition and one statement in §1.8, with a locator or a supplier citation. For an abelian group G, put `B^0(G) = G` and let `B^{j+1}(G)` be the geometric realization in `Ani` of the bar construction of `B^j(G)`, or whichever model the authors prefer. Then prove that `B^{j+1}(G)` is pointed and connected with `ΩB^{j+1}(G) ≃ B^j(G)` compatibly with the group structures, and is κ-small for countable G and uncountable κ. For non-abelian finite G only B(G) is needed. Alternatively, cite a section that states this for anima.

## Deferred findings

- D01 — stands

## C01 — The description still says that Suggested.lean states definitions and theorems with `sorry`, and the file declares nothing

The description says "the Lean states only real-bodied definitions and theorems statable against the pinned Mathlib and Tau Ceti", and its validation clause says the build "succeeds with `sorry` as the only warning". At this head the file is a module docstring and an empty namespace, and it elaborates with no output. It would read: "Suggested.lean states nothing: no headline theorem is statable at the pins, and its module docstring names each headline and the carriers it lacks; the targeted build succeeds with no warnings."

## C02 — §1.8 (ii) cites the interchange of κ-filtered colimits and κ-small limits for V, and the cited section states it for anima and spectra only

The proof route of §1.8 (ii) (lines 472–473) says that limits over `ΩK` "commute with κ-filtered colimits in V", for an arbitrary commutative algebra V of `1Pr`. Its provider, EnhancedDerivedSheaves §E5:presentability.6 (*kappaFiltered_limit_interchange*), states the interchange for `Spaces` and `Sp`. The supplier contract (lines 1311–1312) says correctly "of anima". The step to V is short: map out of a κ-compact object c, which turns both sides into the interchange for the anima `Map(c, −)`, and use that the κ-compact objects detect equivalences (PresentableNCategories §0.1, already on the *Needs:* line). The route would say so in a clause, so that a reader does not look for the statement in V in the cited section.

## N01 — Two wordings

In the second Check of §5.3 (line 992), "the initial ring 𝟙 = Gest(Ani)" writes a ring as its Gestalt, the last instance of the notation the other Checks now keep apart. In §1.8 (iv) (line 460), "If G and R are nonzero" is said of a finite group that need not be abelian; "G nontrivial" would fit.

## Earlier findings

- R01 — partly repaired: "§1.8 Local systems on connected anima" now states and proves the retract of `p_*`, the equivalence `D(R) ≃ Fun(B^j(G), D(R))` for j ≥ 2 and the vanishing of the reduced R-homology, and §5.5 cites "§1.8 (ii), (iv)" and "§1.8 (iii)–(iv)". The anima `B^j(G)` and `ΩB^{j+1}(G) ≃ B^j(G)` still have no provider (R01 above).
- C01 — not repaired: the description is unchanged (C01 above).
- C02 — not repaired: deferred (D01)
- C03 — repaired: §6.3 now ends at (b), "`B_1 = Mod_{(B/A)_0}(A_1)` being stable."
- N01 — repaired but for one place: the Checks now write "A = O(Gest(D(R)))"; one instance remains in §5.3 (N01 above).

## Verified sound

| Statement | Instances tried | README side | Computed / source side | Result |
| --- | --- | --- | --- | --- |
| §0.4 κ-presented algebras | `k[x]`; `k[x_i : i ∈ I]`, `\|I\| ≥ κ`; κ = ℵ₀ | κ-presented; not κ-presented; iff stated for uncountable κ only | `⊕_ℕ k` countable colimit of compacts; dimension `\|I\|` ≥ κ; at ℵ₀ `k[x]` compact as algebra, not as object; Gest p. 48, p. 60 | holds |
| §1.1 initial ring, Gest(C) | C = Ani; C = `1Pr`; C = D(k) | `(∗, Ani, 1Pr, …)`; 0-th term `(Ani^κ)^≃`; 0-th term (k, ·) | `Map(∗,∗) = ∗`; `Map_{1Pr}(Ani, Ani)` = κ-compact anima; `Map(k,k)` discrete k; Gest p. 47, Remark 3.14 p. 28 | holds |
| §1.2 limits | empty limit; `lim_j` of `k[t]/t^j` | `(∗, 0, 0, …)`; `(B/A)_0 = k[[t]]`, first term ≠ `D(k[[t]])` | End of the object of 0 is ∗; `k((t)) ⊗ k[t]/t^j = 0`; Gest §6.2 p. 50, pp. 62, 65 | holds |
| §1.5 dualizable objects | n = 1, A = O(Gest(V)); n = 0, V = D(k) | identity functor; `Mod_{(k,·)}(Ani) → D(k)` | `A_2 = Mod_V(1Pr)`; unit ↦ `End(1) = k`, so `1 → G(1)` iso; Gest Lemma 6.3 p. 49, p. 51 | holds |
| §1.6 shifting | C ∈ CAlg(1Pr); C = Ani | `σO(Gest(C)) = O(Gest(Mod_C(1Pr)))`; `σ𝟙 = O(Gest(1Pr))` | 0-th term `Map_{Mod_C(1Pr)}(C, C) = (C^κ)^≃` on both sides; Gest Prop. 6.4 p. 49; pp. 53, 55, 58 | holds |
| §1.8 (i)–(ii) | V = D(R), K = B(G); κ = ℵ₀, K = S¹ | `e_!M = e_!1 ⊗ p^*M`; `p_*` retract of `e^*` when ε splits | `colim_{Path} M = (colim_{Path} 1) ⊗ M`; `Hom(p^*1, F) → Hom(e_!1, F) → Hom(p^*1, F)` is precomposition with `ε ∘ s = id`; `ΩS¹ = ℤ` not finite, so κ uncountable needed | holds |
| §1.8 (iii) | V = D(ℚ), K = B²(ℤ/2); V = Ani, K = S¹; V = Set, K simply connected | `p^*` equivalence; hypothesis fails; `p^*` equivalence | `colim_{Bℤ/2} ℚ = ℚ`; `colim_ℤ ∗ = ℤ ≠ ∗`; `π_0 ΩK = ∗` and local systems of sets constant | holds |
| §1.8 (iv) | G = ℤ/2, R = ℚ; G = S₃, R = ℚ; G = ℤ/3, R = 𝔽₂; G = ℤ/2, R = 𝔽₂ | section `\|G\|⁻¹Σg`; fold equivalence; no section in the last case | `ε(s(1)) = 1`; `p_!(sε)` on coinvariants R is multiplication by 1; invariants of `𝔽₂[ℤ/2]` spanned by 1 + g, augmentation 0; `H_n(Bℤ/2; 𝔽₂) = 𝔽₂` | holds; carrier unowned (R01) |
| §2.2 n-affine stability | R = ℤ, S = T = ℤ/p; formal completion | relative algebra `S ⊗^L_R T`; not 0-affine | `π_1(ℤ/p ⊗^L ℤ/p) = ℤ/p ≠ 0`; `k((t))` killed, (i) fails; Gest Prop. 6.6 p. 51 | holds |
| §3.2 n-prim stability | formal completion of the line | not 0-prim | `(t^i)_i ∈ lim_j ⊕_ℕ k[t]/t^j`, ∉ `⊕_ℕ k[[t]]`; Gest Prop. 6.10 pp. 52–53, (ii) prints `CAlg(A_m)` | holds; source misprint |
| §3.3 iterated diagonals | k = 1, 2; Y = X; Δ an isomorphism | `Y → Y ×_X Y`; `Y → Y^{S¹/X}`; identities | `S¹ = ∗ ⊔_{S⁰} ∗` gives `Y ×_{Y ×_X Y} Y`; Gest Def. 6.12 p. 54 | holds |
| §3.6 rigid algebras | `D(k[x])`; `Fun(Δ[1], D(k))` | rigid; (i) holds, (ii) fails | Koszul resolution of `k[x]` over `k[x, y]` of length 1; `δ_*F(a,b) = F(max(a,b))`, at (0,1) with G = h_{(1,1)}: `0 → k`; Gest Prop. 6.14 p. 55 | holds |
| §4.2 n-suave maps | identity; `k × k` over k; `k[x]` over k | `(B/A)^!_0 = k ⊕ k`, dual `k × k`; `G_a` not 0-suave | sum left adjoint to diagonal; `(∏_ℕ k) ⊗ k[x]` = bounded-degree sequences ≠ `∏_ℕ k[x]`; Gest Def. 6.16 p. 56 | holds |
| §4.3 n-suave stability | `ℕ_X` over Gest(D(ℚ)), g to `ℚ[x]` | comparison misses `(x^i)_i` at m = 0 | `(∏_ℕ ℚ) ⊗ ℚ[x]` has bounded degree; `[⊕_ℕ ℚ[x], ℚ[x]] = ∏_ℕ ℚ[x]`; Gest Prop. 6.18 pp. 57–58 | holds |
| §4.4 n-étale maps | identity; ∅ | 0-étale | all diagonals identities; `∅ → ∅ ×_X ∅` iso; Gest Def. 6.19, Prop. 6.20 p. 58 | holds |
| Headline: limits of suave algebras (§4.5) | empty limit; `A × A` | `(∅/X)^!_m` initial; `1 ⊔ 1 = 1 × 1` for m ≥ 1 | empty colimit; `A_{m+1}`, m ≥ 1, object of `2Pr`, semiadditive by §1.4; Gest Prop. 7.5 p. 62, Lemma 7.6 pp. 62–63 | holds |
| Headline: lowering (§§3.5, 5.2) | `s_0, s_1` for `Fun(Δ[1], D(k))`; redundancy of (n+1)-affine f | `s_1` not 0-prim, not 0-affine; `s_0` 0-affine | `Map(F(1), M) = Map(F, (M = M))`, lax map at 0 is `0 → k`; `Map(F(0), M) = Map(F, (M → 0))`; §2.2 (iii) with first map g; Gest Lemma 6.15 p. 55, Prop. 8.1 (1) p. 67 | holds |
| Headline: Gestalten of anima (§§5.3–5.5) | G = ℤ/2, R = ℚ; R = 0; G = 0; ℕ over D(ℚ) | 0-proper, not n-affine; trivial; ℕ 1-affine, not 0-affine | fibres `B^jG`, G, ∅ or ∗, ∗ each pass §5.3 (d) by §1.8; n = 0: `R^{hG} = R` and `R[G]` not constant; `(∏ℚ)/(⊕ℚ)` killed by every `e_j`; Gest §8.5 pp. 66–67 | holds; `B^j(G)` unowned (R01) |
| Headline: two-level classes (§6.2) | `ℤ[T]` over ℤ; `Λ × Λ` over Λ; identity | 0-prim, 1-suave, not 0-suave; 0-étale, 0-proper | `(∏ℤ) ⊗ ℤ[T] ≠ ∏ℤ[T]`; sum two-sided adjoint of the diagonal; AnalyticStacks §7.3 present on main | holds |
| §6.3 descendable maps | (a), (b) after removal of (c) | two statements, each with a proof input | (a) uses §3.2 (iii) at m = 0; (b) uses `B_1 = Mod_{(B/A)_0}(A_1)` from §2.2 (i) | holds |

- Source locators checked against the text: about 40 in Gest (pp. 28, 46–63, 65–67, 74), all those of the sampled sections; printed page equals the extraction's page marker on every page read. The README flags none as unverified, and §1.8 cites no source.
- Library declarations opened at the pins: Mathlib `Cardinal.IsRegular` (SetTheory/Cardinal/Regular.lean:40); Tau Ceti `TauCeti.Biequivalence` (CategoryTheory/Bicategory/Biequivalence.lean:41), `SSet.HasLimitsOfSize` (AlgebraicTopology/Quasicategory/HasLimits.lean:101), `SSet.HasCardinalFilteredColimits` (…/CardinalFilteredColimit.lean:71), `SSet.SymmetricMonoidalFunctor` (…/SymmetricMonoidal.lean:160), `IsEilenbergMacLaneSpace` (AlgebraicTopology/EilenbergMacLane/HomotopyEquiv.lean:80, topological spaces). The quasicategory files at the pin define no κ-compact objects, presentable quasicategories or `CAlg`, so the docstring's "not statable" holds.
- Cross-roadmap citations resolved: every section of PresentableNCategories cited (at its open head, every cited section heading present), RationalAnalyticPrismatization §§0.1–0.4, AnalyticStacks §§0.12, 7.3, GeneralizedCohomology §2.11, EnhancedDerivedSheaves §§E1.3, E5:abstract.2/.4/.5/.6, E5:presentability.2/.4/.6, E5:descent, ChromaticHomotopyTheory §4.2, AlgebraicTopology §§8.8c–8.8d. The citations of the changed sections are in the table below.
- Automatic checks: all passed; none set aside.
- Elaboration: `lake env lean` on Suggested.lean exits 0 with no output. The file declares nothing, so the `#check @name` comparison and the one-tactic probe had nothing to test; the docstring names all four headlines with their missing carriers.
- Dependency check output: `depcheck: 34 roadmaps, 147 edges, 0 problem(s)`. The merge order lists StefanichRings directly after PresentableNCategories. No change outside the two folders.
- Supplier addition EnhancedDerivedSheaves §E5:abstract.6 at this head states *oppositeSymmetricMonoidal*, *commutativeCoalgebras*, *oplaxLeftAdjoint* and *internalDualLax* as §§4.2, 4.3 and 4.5 use them; the open revision of that roadmap still adds another §E5:abstract.6 (D01).

Downstream use: lowering the level of affineness (Summary, §§3.5, 5.2), 6 clauses: map of Gestalten → §0.1 with PresentableNCategories §5.3; (n+1)-affine → §2.1; n-prim → §3.1; section of an (n+1)-affine map → §§2.1, 2.2 (iii); diagonal and its retraction → Conventions, §3.3, §2.2; conclusion n-affine → §2.1.

Downstream use: limits of suave algebras (§4.5), 5 clauses: Stefanich ring A → §0.1; κ-small diagram of n-suave A-algebras → §4.2; its limit → §1.2; coalgebra `(B/A)^!_m` → §4.2 with EnhancedDerivedSheaves §E5:abstract.6; colimit of coalgebras → EnhancedDerivedSheaves §E5:abstract.6, route §1.7 (b)–(c).

Downstream use: two-level comparison (§6.2), 6 clauses: stable V in `CAlg(1Pr)` → PresentableNCategories §§3.1, 6.4; `1Aff_V`, `D(X)`, `Pr_X` → §6.1, AnalyticStacks §7.3; κ-presented → §§0.4, 6.1; the six classes there → AnalyticStacks §7.3; the classes here → §§3.1, 3.3, 4.2, 4.4; the corresponding map → §6.1.

Downstream use: classifying anima (§5.5), 8 clauses: G finite abelian, R with `|G|` invertible → Mathlib; `D(R) ∈ CAlg(1Pr)` → EnhancedDerivedSheaves §§E1.3, E5:abstract.4, PresentableNCategories §3.1 (Checks); Gest(D(R)) → §1.1; `B^{n+1}(G)` as a pointed connected κ-small anima with its loop identification → none (R01); constant Gestalt → §1.3; 0-proper → §3.3 with §5.3 (d) and §1.8 (ii)–(iv); not n-affine → §2.1, §5.2, §1.8 (iv); the union → §§5.4, 2.2 (iii). The carriers are absent at the pins, so no trial statement was written in Lean.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Summary | RationalAnalyticPrismatization Layer 0; PresentableNCategories; EnhancedDerivedSheaves; AnalyticStacks | yes (main); PresentableNCategories at its open head | yes | placement only: the four roadmaps own what the overview says they supply |
| Conventions | PresentableNCategories §§0.2, 3.4, 3.5, 5.1, 5.2, 7.1–7.2, 7.4 | yes (open head) | yes | `Pr^L_κ`, κ-good, the tower, `Mod_R(nPr) = Mod_R(1Pr)`, `End(1)` right adjoint, `Hom_M`, `h₂^κ`, linear adjoints |
| Conventions | EnhancedDerivedSheaves §§E5:abstract.2, E5:abstract.6 | yes (main); E5:abstract.6 added by this pull request | yes | *commutativeAlgebras*; *commutativeCoalgebras* as algebras of the opposite |
| Conventions | RationalAnalyticPrismatization §0.1 | yes (main) | yes | the uncountable κ fixed there |
| §0.1 | PresentableNCategories §§5.2–5.3, §1.4 (Checks) | yes (open head) | yes | `StRing` as the colimit with sequences `A_n ≃ End_{A_{n+1}}(1)`, every regular κ; Check: sequential colimit is not the union |
| §0.1 | RationalAnalyticPrismatization §0.1 | yes (main) | yes, for uncountable κ | Stefanich rings and Gestalten defined there; cited as the uncountable case |
| §0.2 | GeneralizedCohomology §2.11 | yes (main) | yes | relative right adjoint of a monoidal left adjoint over `N(Fin_*)` preserves inert edges, that is, is lax |
| §0.2 | EnhancedDerivedSheaves §E5:abstract.2 | yes (main) | yes | *commutativeAlgebras* |
| §0.2 | PresentableNCategories §§3.4, 5.1 | yes (open head) | yes | `CAlg(Mod_A(C)) ≃ CAlg(C)_{A/}` and the maps `(n−1)Pr → nPr` |
| §0.2 | RationalAnalyticPrismatization §0.1 | yes (main) | yes, for uncountable κ | the maps `(n−1)Pr → A_n` of its first law |
| §0.3 | RationalAnalyticPrismatization §0.1 | yes (main) | yes | Proposition 6.2 and its route (limit description of `StRing_{A/}`) |
| §0.3 | PresentableNCategories §§1.4, 3.3, 3.4, 4.1, 5.3 (Checks), 6.3 | yes (open head) | yes | module-category embedding fully faithful with right adjoint `End(1)`; image of the initial object; κ-filtered colimits of dualizable `Mod_{R_i}` |
| §0.4 | PresentableNCategories §3.3, §5.5 (Checks) | yes (open head) | yes | κ-compact algebra iff κ-compact underlying object, uncountable κ; Check: `k[x_i]`, `|I| ≥ ℵ₁` |
| Layer 0 Examples | PresentableNCategories §5.3 | yes (open head) | yes | the insertions `CAlg(nPr) → StRing` |
| Layer 0 Dependencies | PresentableNCategories §§1.4, 3.3–3.4, 4.1, 5.1–5.3, 5.5, 6.3; GeneralizedCohomology §2.11; EnhancedDerivedSheaves §E5:abstract.2; RationalAnalyticPrismatization §0.1 | yes | yes | matches the *Needs:* lines of §§0.1–0.4 |
| §1.1 | PresentableNCategories §§3.4, 5.1, 5.3, §0.2 (Checks only) | yes (open head) | yes | image of `∗` is `(∗, Ani, 1Pr, …)`; `Map(Ani, C) ≃ (C^κ)^≃` for the Check |
| §1.1 | RationalAnalyticPrismatization §0.1 | yes (main) | yes, for uncountable κ | initial ring and Gest(C), its first two laws |
| §1.2 | PresentableNCategories §§1.3, 3.3, 5.3 | yes (open head) | yes | limits in `Pr^L_κ`; `CAlg` κ-compactly generated; terminal sequence `(∗, 0, 0, …)` |
| §1.2 | EnhancedDerivedSheaves §E5:presentability.2 | yes (main) | yes | *presentable_limit* |
| §1.2 | RationalAnalyticPrismatization §0.1 | yes (main) | yes, for uncountable κ | levelwise limits, its fourth law |
| §1.3 | PresentableNCategories §1.3 | yes (open head) | yes | κ-small limits in `Pr^L_κ` created in `PrL`, uncountable κ |
| §1.4 | PresentableNCategories §§1.3, 1.4, 1.5, 2.2, 3.4, 3.5 (first bullet), 5.1, 7.1–7.2, 7.4 | yes (open head) | yes | each use is named on the *Needs:* line and stated in the section cited |
| §1.5 | PresentableNCategories §§5.2, 6.2, 6.3 | yes (open head) | yes | §6.2 is Gest Lemma 6.3 with its closure under κ-filtered colimits |
| §1.6 | PresentableNCategories §§3.4, 5.1, 7.1–7.2 | yes (open head) | yes | `CAlg((n+1)Pr) ≃ CAlg(1Pr)_{nPr/}`; forgetful pseudofunctors `nPr → kPr` |
| §1.6 | RationalAnalyticPrismatization §0.1 | yes (main) | yes, for uncountable κ | shifting, its fifth law |
| §1.7 | PresentableNCategories §§1.3–1.4, 3.5, 7.1–7.4 | yes (open head) | yes | limits and colimits of `Pr^L_κ`, internal Homs, adjunctions in `h₂^κ` |
| §1.8 | PresentableNCategories §0.1 | yes (open head) | yes | κ-compact objects closed under retracts; every object a κ-filtered colimit of κ-compact ones |
| §1.8 | PresentableNCategories §1.3 | yes (open head) | yes | κ-small limits in `Pr^L_κ` computed in `Cat∞` for uncountable κ, for `Fun(K, V)` |
| §1.8 | GeneralizedCohomology §2.11 | yes (main) | yes | left and right Kan extensions with the pointwise comma-category formulas |
| §1.8 | EnhancedDerivedSheaves §E5:abstract.5 | yes (main) | yes | *barrBeckLurie*: conservative right adjoint preserving the split realizations |
| §1.8 | EnhancedDerivedSheaves §E5:presentability.6 | yes (main) | for `Spaces` and `Sp`; the use is in V | C02: the step to V goes through PresentableNCategories §0.1 |
| §1.8 | EnhancedDerivedSheaves §§E1.3, E5:abstract.4 | yes (main) | yes | `D(R)` and its tensor product |
| §§1.8, 5.5 | none, for `B^j(G)` and `ΩB^{j+1}(G) ≃ B^j(G)` | no | no | R01 |
| §2.1 | RationalAnalyticPrismatization §0.2 | yes (main) | yes, for uncountable κ | Definition 6.5 and affine truncation |
| §2.1 | PresentableNCategories §5.2 (Checks), §5.3 | yes (open head) | yes | Checks only: `Sp` outside the image of `CAlg(Ani)`; insertion of `CAlg(Ani)` fully faithful |
| §2.2 | RationalAnalyticPrismatization §0.2 | yes (main) | yes | Proposition 6.6 (i)–(iv) |
| Layer 2 Dependencies | RationalAnalyticPrismatization §0.2; PresentableNCategories §5.2 (Checks), §5.3 | yes | yes | matches §§2.1–2.2 |
| §3.1 | RationalAnalyticPrismatization §0.3 | yes (main) | yes, for uncountable κ | Definition 6.9 |
| §3.1 | PresentableNCategories §§7.1–7.2, 7.4 | yes (open head) | yes | adjunctions and whiskering in `h₂^κ`; adjoints of linear functors |
| §3.2 | RationalAnalyticPrismatization §0.3 | yes (main) | yes | Proposition 6.10 (i)–(iv); the level in (ii) is the Source issue on Proposition 6.10 |
| §3.3 | RationalAnalyticPrismatization §0.3 | yes (main) | yes, for uncountable κ | Definition 6.12 |
| §3.4 | RationalAnalyticPrismatization §0.3 | yes (main) | yes | stability of n-proper maps |
| §3.5 | PresentableNCategories §7.4 | yes (open head) | yes | Check only: strictness of the lax linear structure |
| §3.6 | RationalAnalyticPrismatization §0.3 | yes (main) | yes | rigidity, its last law (Proposition 6.14) |
| §3.6 | EnhancedDerivedSheaves §§E5:presentability.4, E5:abstract.2 | yes (main) | yes | *IsRigid*, *IsDualizablePresentable*; algebras |
| §3.6 | PresentableNCategories §§3.2, 3.4, 6.4, 7.1, 7.4 | yes (open head) | yes | restriction linear and colimit-preserving; dualizable iff κ-compact and dualizable in the stable case |
| §3.7 | RationalAnalyticPrismatization §0.3 | yes (main) | yes | Proposition 6.14 |
| §3.7 | PresentableNCategories §§2.1, 3.3 | yes (open head) | yes | Check only: `Fun(Δ[1], −)` generator κ-compact |
| Layer 3 Dependencies | RationalAnalyticPrismatization §0.3; PresentableNCategories §§2.1, 3.2–3.4, 6.4, 7.1–7.4; EnhancedDerivedSheaves §§E5:abstract.2, E5:presentability.4 | yes | yes | matches §§3.1–3.7 |
| §4.1 | PresentableNCategories §§3.5, 5.1, 6.1, 7.1–7.2 | yes (open head) | yes | enrichment and its composition; dualizable objects; pseudofunctors `h₂^κ` |
| §4.2 | RationalAnalyticPrismatization §0.4 | yes (main) | yes, for uncountable κ | Definition 6.16 |
| §4.2 | EnhancedDerivedSheaves §§E5:abstract.2, E5:abstract.6 | yes (main); E5:abstract.6 added by this pull request | yes | *commutativeCoalgebras*, *oplaxLeftAdjoint*, *internalDualLax* |
| §4.2 | PresentableNCategories §§3.5, 7.1–7.4 | yes (open head) | yes | internal Homs and adjunctions in `h₂^κ` |
| §4.3 | RationalAnalyticPrismatization §0.4 | yes (main) | yes | Proposition 6.18 |
| §4.3 | EnhancedDerivedSheaves §E5:abstract.6 | yes (added by this pull request) | yes | coalgebra structures and naturality of the oplax left adjoint |
| §4.3 | PresentableNCategories §§1.5, 6.1 | yes (open head) | yes | Check only: `⊕_ℕ = ∏_ℕ` in `Pr^L_κ` for `ℵ₀ < κ`; dualizable objects |
| §4.4 | RationalAnalyticPrismatization §0.4 | yes (main) | yes | Definition 6.19, Proposition 6.20 |
| §4.5 | EnhancedDerivedSheaves §E5:abstract.6 | yes (added by this pull request) | yes | *commutativeCoalgebras* |
| §4.6 | EnhancedDerivedSheaves §§E5:abstract.2, E5:presentability.2 | yes (main) | yes | modules; *categoricalModuleBaseChange* |
| §4.6 | PresentableNCategories §6.1 | yes (open head) | yes | symmetric monoidal functors preserve dualizable objects and duals |
| §4.6 | GeneralizedCohomology §2.11 | yes (main) | yes | relative adjunctions (lax linear structure of the adjoint) |
| §4.7 | RationalAnalyticPrismatization §0.4 | yes (main) | yes | ambidexterity, its third law |
| §4.7 | PresentableNCategories §8.2 | yes (open head) | yes | the criterion in `h₂^κM`; Example `k → k[x]` for the Check |
| Layer 4 Dependencies | RationalAnalyticPrismatization §0.4; PresentableNCategories §§1.5, 3.5, 5.1, 6.1, 7.1–7.4, 8.2; EnhancedDerivedSheaves §§E5:abstract.2, E5:abstract.6, E5:presentability.2; GeneralizedCohomology §2.11 | yes | yes | matches §§4.1–4.7 |
| §5.3 | PresentableNCategories §7.4 | yes (open head) | yes | adjunctions of `h₂^κ(1Pr)` are adjunctions with both functors κ-good |
| §5.4 | PresentableNCategories §§1.5, 6.3 | yes (open head) | yes | products against coproducts for `|I| < κ`; self-duality of module categories (Checks, two factors) |
| §5.5 | PresentableNCategories §3.1 (Checks), Layer 0 (Examples) | yes (open head) | yes | `D(R)` a commutative algebra of `1Pr` |
| §5.5 | EnhancedDerivedSheaves §§E1.3, E5:abstract.4 | yes (main) | yes | |
| Layer 5 Dependencies | PresentableNCategories §§1.5, 3.1, 6.3, 7.4, Layer 0 (Examples); EnhancedDerivedSheaves §§E1.3, E5:abstract.4 | yes | yes | matches §§5.3–5.5 |
| §6.1 | PresentableNCategories §§3.4, 4.1 | yes (open head) | yes | module-category embedding and its naturality in C |
| §6.1 | AnalyticStacks §7.3 | yes (main) | yes | `1Aff_V = CAlg(Pr_V)^op` |
| §6.2 | AnalyticStacks §7.3 | yes (main) | yes | the two-level definitions; Check `Spec ℤ[T] → Spec ℤ` 1-suave, 0-prim, not 0-suave |
| §6.3 | EnhancedDerivedSheaves §E5:descent | yes (main) | yes | *IsDescendable*, permanence |
| §6.3 | AnalyticStacks §0.12 (Checks) | yes (main) | yes | Check only |
| Layer 6 Examples | EnhancedDerivedSheaves §E5:descent (Examples) | yes (main) | yes | finite Zariski cover descendable, *descendableCover_zariski* |
| Layer 6 Dependencies | AnalyticStacks §§0.12, 7.3; EnhancedDerivedSheaves §E5:descent; PresentableNCategories §§3.4, 4.1 | yes | yes | matches §§6.1–6.3 |
| Scope and ownership | RationalAnalyticPrismatization Layer 0, §§0.3, 0.4 | yes (main) | yes | owner of the definitions for uncountable κ |
| Scope and ownership | PresentableNCategories §5.3, Layer 7 | yes (open head) | yes | `StRing`; homotopy bicategories |
| Scope and ownership | EnhancedDerivedSheaves §§E5:abstract.6, E5:presentability.4 | yes (main) | yes | coalgebras; rigid categories, compared |
| Scope and ownership | AnalyticStacks §§0.8–0.10, 0.12 (d), 7.3 | yes (main) | yes (compared, not consumed) | six-functor suave and prim; !-covers |
| Scope and ownership | ChromaticHomotopyTheory §4.2 | yes (main) | yes (compared, not consumed) | Hopkins–Lurie norms along π-finite maps |
| Scope and ownership | AlgebraicTopology §§8.8c–8.8d | yes (main) | yes (compared, not consumed) | topological Eilenberg–MacLane models and Serre classes |
| Exact supplier contracts | PresentableNCategories; EnhancedDerivedSheaves; GeneralizedCohomology; AnalyticStacks; RationalAnalyticPrismatization | yes | yes | each subsection lists the sections the *Needs:* lines cite, as resolved in the rows above |
| Layer 1 Dependencies | EnhancedDerivedSheaves §§E1.3, E5:abstract.4–5, E5:presentability.2, E5:presentability.6; GeneralizedCohomology §2.11; PresentableNCategories §§0.1–0.2 | yes | yes | matches the *Needs:* lines of §§1.1–1.8 |

Overlap check: read PresentableNCategories (open), RationalAnalyticPrismatization (main), AnalyticStacks (main), EnhancedDerivedSheaves (main and its open revision) and QuasicoherentSheavesOnPrestacks (open); `StRing` and the tower are owned by PresentableNCategories §5.3 and cited; Stefanich rings, relative algebras and the five classes for uncountable κ are owned by RationalAnalyticPrismatization Layer 0 and cited, the every-regular-κ definitions here agreeing with it; the two-level classes are owned by AnalyticStacks §7.3 and compared in §6.2; descendable algebras and coalgebras are owned by EnhancedDerivedSheaves (§E5:descent and the §E5:abstract.6 added here); the homology of Eilenberg–MacLane spaces modulo a Serre class is owned by AlgebraicTopology §8.8d for topological spaces and §1.8 (iv) states a different, direct result for anima; QuasicoherentSheavesOnPrestacks shares nothing.

Source independence: about 20 passages compared with 1 source (Gest; §1.8 and the other new text cite none), none shared beyond forced statements: the restatements of Lemmas 6.15 and 6.22 share about a dozen words each. The largest share is Gest, 67 of 80 locators. Contents compared with Gest: independent. Layers 2–4 follow Gest §§6.3–6.6 in the order forced by the *Needs:* lines of §§3.2 and 3.4 (n-affine inputs) and of §4.7 (n-prim and n-proper inputs); their scopes are the roadmap's own (Lemma 6.11 is in §1.7, Proposition 7.5 in Layer 4, §§1.4, 1.8, 4.1 and 4.6 are general), and Layers 0, 1, 5 and 6 mix Lectures III and VI–VIII with RC26a and Mat16.

Research link: the roadmap states the algebra of Scholze–Stefanich Gestalten (Gest, lectures on joint work with Stefanich, 2026, Lectures VI–VIII), which RationalAnalyticPrismatization uses for transmutation; §6.2 identifies its classes with the two-level classes of Rodríguez Camargo's Cartier duality for gerbes of vector bundles (RC26a §2.5, 2025). Rests on the README and on Gest.

## Not verifiable

- none: every sampled locator was read in the cached text of Gest.

## Source issues

- **Misprint** in Gest at Proposition 6.10 (ii), p. 52: the source says countable filtered colimits of n-prim algebras commute with the functor to `CAlg(A_m)` for m ≥ n; it should be `CAlg(A_{m+1})` for m ≥ n, where the proof on p. 53 forms the colimit; affects a stated result.
- **Misprint** in Gest at Lemma 6.3, p. 49: the source says the functor from `Mod_{A_n}(1Pr)` to `A_{n+1}` is fully faithful on dualizables for every n ≥ 0; it should be `Mod_{A_n}(nPr)`, at n = 0 modules over `A_0` in anima; affects a stated result.
- **Gap** in Gest at Proposition 8.1 (2), p. 67: the source says Δf n-affine and f (n+1)-prim give f (n+1)-affine, its proof applying Corollary 8.14; it should state or derive the eventual suaveness that Corollary 8.14, p. 74, requires; affects the proof.
- **Gap** in Gest at Remark 5.6, p. 46: the source says it will later show that the infinite-dimensional affine space is n-affine for no n; it should give that argument, which no later passage of the text does; affects nothing.

## For the human reviewers

- Scope: the main source, Gest (67 of 80 locators), is Scholze's unpublished lecture notes on joint work with Stefanich (author copy, February 2026, on the author's page). The README's other sources that take it up: RC26a (arXiv:2512.24967, §2.5).
