# Review of StefanichRings (pull request #5481 at 94d6163)
**Verdict:** needs changes

**Summary.** Changes are needed for one finding. The proof plan of §5.5 (classifying anima, one of the four headline theorems) rests on two facts about local systems on Eilenberg–MacLane anima. No target here and no cited section provides them, though AlgebraicTopology §§8.8c–8.8d on main supplies one. Every sampled locator, every supplier citation, the EnhancedDerivedSheaves addition and the computed Checks hold up. There are three small corrections and one format note, none blocking. One scope fact about the main source is left to the human reviewers.

## R01 (P2) — The proof of §5.5 rests on two facts about local systems on Eilenberg–MacLane anima that no target here and no cited section provides

The classifying-anima headline cannot be implemented from the roadmap as written. That headline is §5.5 (a)–(c), and through (c) the claim that no level of affineness covers all Stefanich rings. Its route needs two facts:

1. D(R)-valued local systems on a connected κ-small anima K are modules over the R-chains of the loop anima ΩK. This is used at j = 1: the invariants are the retract cut out by `e` in `R[G]`-modules, and (b) at n = 0 needs `Fun(B(G), D(R)) ≠ D(R)`. It is used again at j ≥ 2 for the equivalence `D(R) ≃ Fun(B^j(G), D(R))` (lines 986–993).
2. The reduced R-homology of `B^i(G)` vanishes when |G| is invertible in R (line 993).

The *Needs:* line of §5.5 (lines 1003–1005) lists §§1.3, 2.1–2.2, 3.1, 3.3, 5.2–5.4, PresentableNCategories §3.1 and Layer 0, and EnhancedDerivedSheaves §§E1.3, E5:abstract.4. None of these states either fact. The text calls both "proved here", but its proof sketch only invokes them.

Fact 2 is owned on main. AlgebraicTopology §8.8d proves that `H̃_*(K(A,n); ℤ)` lies in C for A in a Serre class C. For the class of groups annihilated by a power of |G|, the universal-coefficient step then gives fact 2. It works on the Eilenberg–MacLane models of §8.8c, which also give `ΩK(A,n) ≃ K(A,n−1)`, the identification behind the fibres of the iterated diagonals in (a). Fact 1 is stated by no roadmap on main or in the open pull requests that I could find. DGFloer Layer 3 defines DG local systems as modules over `C_*(Ω_b B)`, which is not this statement. The smallest change has two parts. First, cite AlgebraicTopology §§8.8c–8.8d on the *Needs:* line of §5.5. Second, either state fact 1 as a target of this roadmap with a source locator (for D(R), or for any stable V of `CAlg(1Pr)`), or cite a section that states it.

## C01 — The description says Suggested.lean states definitions and theorems with `sorry`, but the file declares nothing

The description says "the Lean states only real-bodied definitions and theorems statable against the pinned Mathlib and Tau Ceti". Its validation clause says the build "succeeds with `sorry` as the only warning". Both lead a reader to expect sorried statements. At this head the file is a module docstring and an empty namespace, and it elaborates with no output. It would read: "Suggested.lean states nothing: no headline theorem is statable at the pins, and its module docstring names each headline and the carriers it lacks; the targeted build succeeds with no warnings."

## C02 — EnhancedDerivedSheaves §E5:abstract.6 is added both here and by another open pull request

This pull request adds §E5:abstract.6 (opposite symmetric monoidal structures, oplax left adjoints and internal duals) to EnhancedDerivedSheaves. The open revision #3923 adds a different §E5:abstract.6 (bar and cobar resolutions of an adjunction, TauCetiRoadmap/EnhancedDerivedSheaves/README.md line 1554 at its head). The second to merge renumbers its addition and its citations. Here those are the citations in the Conventions, in §§4.2, 4.3 and 4.5, in Scope and ownership and in the supplier contracts.

## C03 — Statement (c) of §6.3 holds by unfolding the definitions

Statement (c) is at lines 1085–1086. For A = Gest(V), `A_1 = V`, and a 0-affine B with relative algebra S has `(B/A)_0 = S`. §6.3 defines f to be descendable when `1 → (B/A)_0` is descendable in `A_1`. So (c) is that definition read at this A and B, and as a target it asks an implementer for nothing. If it is a sanity check, would mark it as one or move it to the Checks.

## N01 — In several Checks a Stefanich ring is written as its Gestalt

Examples are `A = Gest(D(R))` in the Checks of §0.2 and `Gest(D(k[x])) ⊗_A Gest(D(k[y]))` in §0.5, although the Conventions define Gest(C) as a Gestalt. Writing the ring, or `O(Gest(D(R)))`, would keep ring and Gestalt apart.

## Verified sound

| Statement | Instances tried | README side | Computed / source side | Result |
| --- | --- | --- | --- | --- |
| §0.1 Stefanich rings, Gestalten | X = Gest(D(k)); terminal ring | `O_0` = (k, ·), `O_1 = D(k)`, `O_2 = Mod_{D(k)}(1Pr)`; ∅ ↔ (∗, 0, 0, …) | `Map_{D(k)}(k,k)` discrete k; Gest Def 6.1 p. 47, Def 1.26 p. 14, §8.2 p. 66 agree | holds |
| §1.2 limits | lim of Gest(D(k[t]/t^j)) over Gest(D(k)) | `(B/A)_0 = k[[t]]`, first term ≠ D(k[[t]]) | surjective tower, lim = k[[t]]; `k((t)) ⊗ k[t]/t^j = 0`; Gest §6.2 p. 50 levelwise | holds |
| §1.3 constant Gestalten | K = B(ℤ/2), X = Gest(D(ℚ)); K = ∗ | `O_1 = D(ℚ)²`, `(K_X/X)_0 = ℚ`; `∗_X = X` | `ℚ[ℤ/2] = ℚ × ℚ`; `H^*(ℤ/2; ℚ) = ℚ` in degree 0 | holds |
| §1.4 local systems in 2Pr | N = 1Pr, two-point L; κ = ℵ₀, L = S¹ | fold ⊣ diagonal; limit `Ind(Fun(S¹, Ani^ω))` ≠ colimit | `Map(L(∗),(∗,∗)) = ∗ ≠ ∗ ⊔ ∗`; free ℤ-anima compact, no equivariant map from finite ℤ-sets; Gest Ex 3.5 p. 23 | holds |
| §1.6 shifting | C ∈ CAlg(1Pr), C = Ani | σGest(C) = Gest(Mod_C(1Pr)); `(Gest(C)/𝟙)_1 = C` | `Mod_D(2Pr) = Mod_D(1Pr)` (PNC §3.4); Gest Prop 6.4 p. 49 | holds |
| §1.7 adjoints in 2Pr | (c) I two points; (a) `X_i = D(k[x_1..x_i])` | `F F^R(a) = a ⊔ a`; `F^R F = − ⊗ k[x_1, x_2, …]` | colimit of identities; filtered colimit formula; Gest Lemmas 6.11 p. 54, 7.6 pp. 62–63 | holds |
| §2.1 n-affine | ∅ over 𝟙; base change to Gest(Ani_∗) | 1-affine, not 0-affine; 0-affine after base change | `(∅/𝟙)_0 = ∗`, unit of CAlg(Ani); Gest Def 6.5 p. 50, §8.2 p. 66 | holds |
| §3.2 n-prim stability | formal completion of the affine line | not 0-prim: `(t^i)_i ∈ lim_j ⊕_ℕ k[t]/t^j`, ∉ `⊕_ℕ k[[t]]` | computed; Gest Prop 6.10 pp. 52–53, (ii) printed `CAlg(A_m)`, proof uses `CAlg(A_{m+1})` | holds; source misprint |
| §3.3 iterated diagonals | k = 0, 1, 2; Y = X | Y → X; Y → Y ×_X Y; Y → Y^{S¹/X} | `S¹ = ∗ ⊔_{S⁰} ∗` gives `Y ×_{Y×_XY} Y`; Gest Def 6.12 p. 54 | holds |
| §3.5 lowering along a section | `s_0, s_1 : X → X′`, C = Fun(Δ[1], D(k)) | `s_1` not 0-prim, not 0-affine; `s_0` 0-affine, algebra (k → 0) | lax map at vertex 0 is `0 → k` for G = h₁; Ran of ev₀ is M ↦ (M → 0); Gest Lemma 6.15 p. 55 | holds; redundancy confirmed by 6.6 (iii) |
| §3.6 rigid algebras | Fun(Δ[1], D(k)); D(k[x]) in Mod_{D(k)}(1Pr) | (i) holds, (ii) fails; D(k[x]) rigid | `δ_*F(a,b) = F(max(a,b))`, at (0,1) with G = h_{(1,1)}: `0 → k`; k[x] perfect over k[x,y]; Gest Prop 6.14 p. 55 | holds |
| §4.4 n-étale | identity; empty Gestalt | 0-étale | `∅ → ∅ ×_X ∅` iso; Gest Def 6.19, Prop 6.20 p. 58 | holds |
| §4.6 linear adjoints | D(k) → D(k × k); D(k) → D(k[x]) | ⊕ keeps perfects; restriction: k[x] ↦ `⊕_ℕ k` not dualizable | `[f_♯N, 1] = f_*N^∨` by projection formula; Gest Lemma 6.22 p. 59 | holds |
| §4.7 ambidexterity | G_a over Gest(D(k)), m = 0, 1 | `f_{1♯} ≅ f_{1,*}`; fails at m = 0 | `(∏_ℕ k) ⊗ k[x] ≠ ∏_ℕ k[x]`; Gest Prop 6.21 p. 58, Cor 4.6 p. 32 | holds |
| §6.3 descendable maps | ℤ → ℤ/p; ℤ → ℤ[1/p] × ℤ_p; Fun(Δ[1], D(k)) | no; yes; yes, not iso | `ℤ[1/p] ⊗ ℤ/p = 0`; fracture fibre sequence; `End_C(1) = k`; Gest Cor 8.15–8.16 p. 75; Mat16 Def 3.18 | holds; (c) is the definition (C03) |
| Headline: lowering (§§3.5, 5.2) | `B^{n+1}(G)_X`, n ≥ 1 | Δf 0-prim ⇒ (n−1)-affine | Δ is a section of `Y ×_X Y → Y`; Gest Prop 8.1 (1) p. 67 via Lemma 6.15 | holds |
| Headline: limits of suave algebras (§4.5) | empty limit; A × A | `(∅/X)^!_m` initial; `1 ⊔ 1 = 1 × 1` for m ≥ 1 | empty colimit; κ-semiadditivity of objects of 2Pr (§1.4); Gest Prop 7.5 p. 62 | holds |
| Headline: Gestalten of anima (§§5.3–5.5) | G = ℤ/2, R = ℚ; R = 0; G = 0; two points over 𝟙 | 0-proper, not n-affine; trivial cases; 0-étale, not 0-prim | fibres of `Δ^{(k)}`: `B^{n+1−k}G` (k ≤ n+1), ∅ or ∗ (k = n+2); `e = |G|⁻¹Σg`; Gest §8.5 pp. 66–67 | holds; inputs unowned (R01) |
| Headline: two-level classes (§6.2) | ℤ[T] over ℤ; Λ × Λ over Λ; identity | 0-prim, 1-suave, not 0-suave; 0-étale, 0-proper | AnalyticStacks §7.3 Checks agree; RC26a Def 2.5.1, Rem 2.5.2 (1)–(3) p. 19 | holds |
| §5.5 proof route (R01) | j = 1; j ≥ 2 | invariants via R[G]; `D(R) ≃ Fun(B^jG, D(R))` | needs `Fun(K, D(R)) ≃ Mod_{C_*(ΩK;R)}` and `H̃_*(B^{j−1}G; R) = 0`; no provider cited; AlgebraicTopology §8.8d has the second | change: R01 |
| EnhancedDerivedSheaves §E5:abstract.6 | Spaces cartesian; diagonal D(k) → D(k)²; X = Y = `⊕_ℕ k` | coalgebras = Spaces; `k ⊕ k`, `e_i ↦ e_i ⊗ e_i`; image finite-rank, misses identity | HA Rem 2.4.2.7 p. 294, 5.2.2.19 p. 828, Cor 7.3.2.7 p. 1292, 5.2.2.25 p. 830, 5.2.5.8/10 pp. 860–861 read | holds |

- Source locators checked against the text: about 72 (Gest about 50, at pp. 14, 22–23, 28, 30–33, 46–67, 73–75; RC26a 3; HA 6; Gai15 5; Ste23 7; Mat16 1). The README flags none as unverified.
- Library declarations opened at the pins, Mathlib: `SSet.opFunctor` (AlgebraicTopology/SimplicialSet/Op.lean:43), `Bicategory.Opposite.bicategory` (CategoryTheory/Bicategory/Opposites.lean:154), `CategoryTheory.Bicategory.Adjunction` and `CategoryTheory.Pseudofunctor.mapAdjunction` (CategoryTheory/Bicategory/Adjunction/Basic.lean:89, 376), `Cardinal.IsRegular` (SetTheory/Cardinal/Regular.lean:40), `SSet.Quasicategory` (AlgebraicTopology/Quasicategory/Basic.lean:40).
- Library declarations opened at the pins, Tau Ceti: `TauCeti.Biequivalence` (CategoryTheory/Bicategory/Biequivalence.lean:41), `SSet.spaces` (AlgebraicTopology/Quasicategory/Spaces/Basic.lean:53), `SSet.catInfty` (…/CatInfty.lean:188), `SSet.SymmetricMonoidal` and `SSet.SymmetricMonoidalFunctor` (…/SymmetricMonoidal.lean:123, 160), `SSet.HasLimitsOfSize` and `SSet.HasColimitsOfSize` (…/HasLimits.lean:101, 107), `SSet.HasCardinalFilteredColimits` (…/CardinalFilteredColimit.lean:71). Neither library has κ-compact objects, `Pr^L_κ` or a quasicategory CAlg(C), so the docstring's "not statable" holds.
- Cross-roadmap citations resolved (table below): PresentableNCategories at its open head, 28 sections; RationalAnalyticPrismatization Conventions and §§0.1–0.4; EnhancedDerivedSheaves §§E1.3, E5:abstract.2/.4/.6, E5:presentability.2/.4, E5:descent; GeneralizedCohomology §2.11; AnalyticStacks §§0.12, 7.3; ChromaticHomotopyTheory §4.2. All were found and state what is used.
- Automatic checks: all passed; none set aside.
- Elaboration: `lake env lean` on Suggested.lean exits 0 with no output. The file declares nothing, so the `#check @name` comparison and the one-tactic padding probe had nothing to test. No headline is statable at the pins, and the docstring names all four with their missing carriers.
- Dependency check output: `depcheck: 35 roadmaps, 153 edges, 0 problem(s)`. The merge order lists StefanichRings directly after PresentableNCategories.
- Supplier addition EnhancedDerivedSheaves §E5:abstract.6 is at the end of layer E5:abstract, before its Examples, with the next free id. It has no record line and no gap, and its HA locators are those this README gives. It is not stated elsewhere (HabiroCohomologyFoundations §5.1 has only a special oplax left adjoint), and its four Checks were computed.

Downstream use: lowering the level of affineness (README Summary, §§3.5, 5.2), 6 clauses: map of Gestalten → §0.1 with PresentableNCategories §5.3; (n+1)-affine → §2.1; n-prim → §3.1; section of an (n+1)-affine map → §2.1 and §2.2 (iii); diagonal and its retraction → Conventions, §3.3, §2.2 (base change); conclusion n-affine → §2.1; route inputs → §1.6, §2.2 (i).

Downstream use: limits of suave algebras (§4.5), 5 clauses: Stefanich ring A → §0.1; κ-small diagram of n-suave A-algebras → §4.2; its limit → §1.2; coalgebra `(B/A)^!_m` → §4.2 with EnhancedDerivedSheaves §E5:abstract.6 (*commutativeCoalgebras*, *oplaxLeftAdjoint*); colimit of coalgebras, computed underlying since coalgebras are `CAlg(Cᵒᵖ)ᵒᵖ` → EnhancedDerivedSheaves §E5:abstract.6; route → §1.7 (b)–(c).

Downstream use: two-level comparison (§6.2), 6 clauses: stable V in `CAlg(1Pr)` → PresentableNCategories §§3.1, 6.4; `1Aff_V`, `D(X)`, `Pr_X` → §6.1, AnalyticStacks §7.3; κ-presented → AnalyticStacks §7.3, §§0.4, 6.1; the six classes there → AnalyticStacks §7.3; the classes here → §§3.1, 3.3, 4.2, 4.4; the corresponding map → §6.1.

Downstream use: classifying anima (§5.5), 8 clauses: G finite abelian, R with |G| invertible → Mathlib; `D(R) ∈ CAlg(1Pr)` → EnhancedDerivedSheaves §§E1.3, E5:abstract.4, PresentableNCategories §3.1 (Checks); Gest(D(R)) → §1.1; `B^{n+1}(G)` as κ-small anima → none cited (AlgebraicTopology §8.8c); constant Gestalt → §1.3; 0-proper → §3.3; not n-affine → §2.1; local systems as loop-chain modules and vanishing reduced homology → none (R01). The carriers are absent at the pins, so no trial statement was written in Lean.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions | EnhancedDerivedSheaves §§E1.3, E5:abstract.2, E5:abstract.4, E5:abstract.6 | yes (main; .6 added here) | yes | D(R), algebras and modules, derived tensor, coalgebras |
| Conventions | PresentableNCategories §§0.2, 3.1 (Checks), 3.4, 3.5, 5.1, 5.2, 7.1, 7.2, 7.4, Layer 0 Examples, Conventions | yes (open head) | yes | tower, `Hom_M`, `h₂^κ`, D(R) in every `Pr^L_κ` |
| Conventions | RationalAnalyticPrismatization Conventions, §0.1 | yes | yes | fixed uncountable κ |
| §0.1 | PresentableNCategories §§1.4 (Checks), 5.2–5.3 | yes | yes | existence of StRing, insertions, colimit larger than union |
| §0.1 | RationalAnalyticPrismatization §0.1 | yes | yes | uncountable case |
| §0.2 | GeneralizedCohomology §2.11 | yes | yes | relative right adjoint is lax monoidal (HA 7.3.2.6/7) |
| §0.2 | EnhancedDerivedSheaves §E5:abstract.2 | yes | yes | *commutativeAlgebras* |
| §0.2 | PresentableNCategories §§3.4, 5.1 | yes | yes | `CAlg((n+1)Pr) ≃ CAlg(1Pr)_{nPr/}` |
| §0.2 | RationalAnalyticPrismatization §0.1 | yes | yes | maps, relative algebras |
| §0.3 | RationalAnalyticPrismatization §0.1 | yes | yes | Gest Prop 6.2 |
| §0.3 | PresentableNCategories §§1.4, 3.3, 3.4, 4.1, 5.3 (Checks), 6.3 | yes | yes | colimits as limits, initial ring |
| §0.4 | PresentableNCategories §3.3, §5.5 (Checks) | yes | yes | underlying κ-compactness; `k[x_i : i ∈ I]` |
| §1.1 | PresentableNCategories §§0.2, 3.4, 5.1, 5.3 | yes | yes | `Map(Ani, C) ≃ (C^κ)^≃` |
| §1.1 | RationalAnalyticPrismatization §0.1 | yes | yes | laws of the initial ring and Gest(C) |
| §1.2 | PresentableNCategories §§1.3, 3.3, 5.3 | yes | yes | limits, terminal sequence |
| §1.2 | EnhancedDerivedSheaves §E5:presentability.2 | yes | yes | *presentable_limit* |
| §1.2 | RationalAnalyticPrismatization §0.1 | yes | yes | levelwise limits law |
| §1.3 | PresentableNCategories §1.3 | yes | yes | κ-small limits in Cat∞, κ uncountable |
| §1.4 | PresentableNCategories §§1.3, 1.4, 1.5 (Examples), 2.2, 3.4, 3.5, 5.1, 7.1–7.2, 7.4 | yes | yes | `Fun(S, Ani) ⊗ D ≃ Fun(S, D)`; internal-Hom maps |
| §1.5 | PresentableNCategories §§5.2, 6.2, 6.3 | yes | yes | Lemma 6.3 in general form |
| §1.6 | PresentableNCategories §§3.4, 5.1, 7.1–7.2 | yes | yes | forgetful pseudofunctors |
| §1.6 | RationalAnalyticPrismatization §0.1 | yes | yes | shifting law |
| §1.7 | PresentableNCategories §§1.3–1.4, 3.5, 4.1 (Checks), 7.1–7.4 | yes | yes | the §4.1 Check is over ℤ; same argument over k |
| §2.1 | RationalAnalyticPrismatization §0.2 | yes | yes | |
| §2.1 | PresentableNCategories §5.2 (Checks), §5.3 | yes | yes | Sp against `Mod_M(Ani)` |
| §2.2 | RationalAnalyticPrismatization §0.2 | yes | yes | Gest Prop 6.6 |
| §3.1 | PresentableNCategories §§7.1–7.2, 7.4 (Checks) | yes | yes | restriction not ℵ₀-good |
| §3.1 | RationalAnalyticPrismatization §0.3 | yes | yes | n-primness (Gest Def. 6.9) and the law that n-prim maps are (n + 1)-prim |
| §3.2 | RationalAnalyticPrismatization §0.3 | yes | yes | Gest Prop. 6.10 (i)–(iv). Proved here, not taken from §0.3: (ii) in `CAlg(A_{m+1})`, where §0.3 prints `CAlg(A_m)`, and (iii) at the unit |
| §3.3 | RationalAnalyticPrismatization §0.3 | yes | yes | n-properness (Gest Def. 6.12); laws n-proper ⇒ n-prim and (n + 1)-proper; iterated-diagonal formula proved here |
| §3.4 | RationalAnalyticPrismatization §0.3 | yes | yes | Gest Prop. 6.13 (i)–(iv) |
| §3.7 | RationalAnalyticPrismatization §0.3 | yes | yes | Gest Prop. 6.14, the rigidity criterion |
| §3.5 | PresentableNCategories §7.4 | yes | yes | strict linearity |
| §3.6 | PresentableNCategories §§3.2, 3.4, 6.4, 7.1, 7.4 | yes | yes | `Pr^L_{κ,st} = Mod_Sp(Pr^L_κ)` |
| §3.6 | EnhancedDerivedSheaves §§E5:presentability.4, E5:abstract.2 | yes | yes | *IsRigid*: dualizable, linear continuous `m^R`, compact unit |
| §3.7 | PresentableNCategories §§2.1, 3.3 | yes | yes (Check only) | `F(Δ[1])` κ-compact via its proof route |
| §4.1 | PresentableNCategories §§3.5, 5.1, 6.1, 7.1–7.2 | yes | yes | |
| §4.2 | PresentableNCategories §§3.5, 7.1–7.4 | yes | yes | |
| §4.2 | EnhancedDerivedSheaves §§E5:abstract.2, E5:abstract.6 | yes (.6 added here) | yes | *oplaxLeftAdjoint*, *internalDualLax* |
| §4.2 | RationalAnalyticPrismatization §0.4 | yes | yes | n-suaveness (Gest Def. 6.16); the affine-line Check (not 0-suave) |
| §4.3 | RationalAnalyticPrismatization §0.4 | yes | yes | Gest Prop. 6.18: base change with `f_{m♯}` commuting for m ≥ n; composition. Coalgebra and internal-dual statements proved here |
| §4.4 | RationalAnalyticPrismatization §0.4 | yes | yes | n-étaleness (Gest Def. 6.19), Gest Prop. 6.20 |
| §4.7 | RationalAnalyticPrismatization §0.4 | yes | yes | Gest Prop. 6.21 with Lemma 6.22 |
| §4.3 | EnhancedDerivedSheaves §E5:abstract.6; PresentableNCategories §§1.5, 6.1 | yes | yes | |
| §4.5 | EnhancedDerivedSheaves §E5:abstract.6 | yes | yes | |
| §4.6 | PresentableNCategories §6.1; EnhancedDerivedSheaves §§E5:abstract.2, E5:presentability.2; GeneralizedCohomology §2.11 | yes | yes | |
| §4.7 | PresentableNCategories §8.2 (with Examples), Conventions | yes | yes | criterion for objects of nPr, n ≥ 3 |
| §5.3 | PresentableNCategories §7.4 | yes | yes | |
| §5.4 | PresentableNCategories §§1.5, 6.3 (Checks) | yes | yes | splitting stated for two factors |
| §5.5 | PresentableNCategories §3.1 (Checks), Layer 0 (Examples); EnhancedDerivedSheaves §§E1.3, E5:abstract.4 | yes | yes for D(R); nothing cited for the two homotopy facts | R01 |
| §6.1 | PresentableNCategories §§3.4, 4.1; AnalyticStacks §7.3 | yes | yes | |
| §6.2 | AnalyticStacks §7.3 | yes | yes | six classes and their Checks |
| §6.3 | EnhancedDerivedSheaves §E5:descent; AnalyticStacks §0.12 (Checks) | yes | yes | permanence; fracture square |
| Scope and ownership | ChromaticHomotopyTheory §4.2 | yes | yes (compared, not consumed) | norms along π-finite maps |

Overlap check: read PresentableNCategories (open), RationalAnalyticPrismatization (main), AnalyticStacks (main), EnhancedDerivedSheaves (main and the open revision #3923) and QuasicoherentSheavesOnPrestacks (open); StRing and the tower are owned by PresentableNCategories §5.3 and cited; Stefanich rings, relative algebras and the five classes for uncountable κ are owned by RationalAnalyticPrismatization Layer 0 and cited, the every-regular-κ definitions here agreeing with it; the two-level classes are owned by AnalyticStacks §7.3 and compared in §6.2; descendable algebras and coalgebras are owned by EnhancedDerivedSheaves (§E5:descent, and the §E5:abstract.6 added here); QuasicoherentSheavesOnPrestacks shares nothing.

Source independence: 22 passages compared with 4 sources (Gest, RC26a, HA, Mat16). None was shared beyond forced statements: the restatements of Lemmas 6.15 and 6.22 share at most about 12 words. The largest share is Gest, about 71 of 85 locators. Contents compared with Gest: independent. Layers 2–4 follow Gest §§6.3–6.6 in the order forced by the Needs lines of §§3.2 and 3.4 (n-affine inputs) and of §4.7 (n-prim and n-proper inputs). Their scopes are the roadmap's own: Lemma 6.11 moves to §1.7, Proposition 7.5 joins Layer 4, and §§4.1 and 4.6 are general. Layers 0, 1, 5 and 6 mix Lectures III and VI–VIII with RC26a and Mat16.

Research link: the roadmap states the algebra of Scholze–Stefanich Gestalten (Gest, lectures on joint work with Stefanich, 2026, Lectures VI–VIII), which RationalAnalyticPrismatization uses for transmutation; §6.2 identifies its classes with the two-level classes of Rodríguez Camargo's Cartier duality for gerbes of vector bundles (RC26a §2.5, 2025). Rests on the README and on Gest and RC26a.

## Not verifiable

- none: every sampled locator and every other locator checked was read in the cached texts.

## Source issues

- **Misprint** in Gest at Proposition 6.10 (ii), p. 52: the source says countable filtered colimits of n-prim algebras commute with the functor to `CAlg(A_m)` for m ≥ n; it should be `CAlg(A_{m+1})` for m ≥ n, where the proof on p. 53 forms the colimit; affects a stated result.
- **Misprint** in Gest at Lemma 6.3, p. 49: the source says the functor `Mod_{A_n}(1Pr) → A_{n+1}` is fully faithful on dualizables for every n ≥ 0; it should be `Mod_{A_n}(nPr)`, at n = 0 modules over `A_0` in anima; affects a stated result.
- **Gap** in Gest at Proposition 8.1 (2), p. 67: the source says Δf n-affine and f (n+1)-prim give f (n+1)-affine, its proof applying Corollary 8.14; it should state or derive the eventual suaveness Corollary 8.14 requires of that map; affects the proof.
- **Gap** in Gest at Remark 5.6, p. 46: the source says it will later show that the infinite-dimensional affine space is n-affine for no n; it should give that argument, which no later section does; affects nothing.

## For the human reviewers

- Scope: the main source, Gest (about 71 of 85 locators), is Scholze's unpublished lecture notes on joint work with Stefanich (author copy, February 2026, on the author's page). Of the texts I read, RC26a (arXiv:2512.24967, §2.5) takes it up.
