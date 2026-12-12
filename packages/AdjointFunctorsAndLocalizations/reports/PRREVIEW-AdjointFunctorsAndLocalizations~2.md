# Review of AdjointFunctorsAndLocalizations (pull request #5464 at bd0b9dc)

**Verdict:** accepted

**Summary.** Accepted: no finding. The earlier finding and both earlier corrections are repaired, the fifteen sampled sections agree with Kerodon and HTT at their locators, every worked example and Check recomputed is correct, and `Suggested.lean` elaborates with all ten headline sections stated at the README's generality. There is one format note, not blocking. Left for a human: which of the two open ∞-category families (and so which of the two roadmaps on adjunctions and localizations) merges.

## N01 — §12.1.5 names Layer 6 of Part InfinityCategoryFoundations by another layer's subject

In §12.1.5 (line 1688) the statement is said to belong "with the homotopy theory of Kan complexes of Part InfinityCategoryFoundations Layer 6". At that Part's head Layer 6 is "Comparison with topological spaces" and Kan complexes are Layer 1. The number is the right one (the route uses its §6.2.3 and §6.2.10); "with the comparison with topological spaces of Part InfinityCategoryFoundations Layer 6" would match the title a reader finds there.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §1.1.2–§1.1.3 units and counits by adjuncts (sample; Kerodon Prop. 6.1.2.9, Prop. 6.1.2.13, Variant 6.1.2.12) | Mathlib `homEquiv₂`, `homEquiv₁`; `T = D`, `c = g`, `d = 𝟙` | `(g≫l ⟶ h) ≃ (g ⟶ h≫r)` is condition (1); `(g ⟶ l≫h) ≃ (r≫g ⟶ h)` is §1.1.3 (2); counit: preimage of the unitor | holds | none |
| §1.2.1 other units and counits (sample; Cor. 6.1.3.3, Cor. 6.1.3.7, Prop. 6.1.3.1) | Kerodon's four formulas in Mathlib's order; `⌈−⌉ ⊣ ι`, `g′(n) = n + 1` | `(β∘id_f)η = η ≫ f ◁ β`; `ε(id_f∘γ) = γ ▷ f ≫ ε`; `1/2 ≤ g′(0) = 1` but `⌈1/2⌉ = 1 ≰ 0` | holds | none |
| §1.2.2 `LHom ≃ RHomᵒᵖ` (sample; Notation 6.1.3.5, 6.1.3.8) | Mathlib `conjugateEquiv_comp`, `conjugateIsoEquiv` | contravariant in `β : f ⟶ f′`, giving `βᴿ : f′ᴿ ⟶ fᴿ`, as the source | holds | none |
| §1.4.1–§1.4.2 duals (sample; Prop. 6.1.6.5) | `MonoidalSingleObj` with `g = X`, `f = Y`; `End(Type)`, `A = Bool` | source (1) is §1.1.3 (2), (2) is §1.1.3 (1); `Bool → (1⊔1)` has 4 elements, `(Bool → 1)⊔(Bool → 1)` has 2 | holds | none |
| §2.1.1–§2.1.2 units (sample; Def. 6.2.1.1) | faces of the two 2-simplices in Lean; `ℤ ⊆ ℝ` | faces `(δ₂, δ₀, δ₁) = (Fη, εF, s₀F)`; `(pre F).app D` maps `Fun(D,D)` to `Fun(C,D)`; `x ≤ ⌊x⌋` fails at `1/2` | holds | none |
| §2.2.1 headline (Rem. 6.2.1.4) | Mathlib `Bicategory.Adjunction F G` in `SSet.QCat.bicategory`; one-tactic probe | unit `𝟙 ⟶ F ≫ G`, counit `G ≫ F ⟶ 𝟙` match the edge types of `η`, `ε`; probe does not close | holds | none |
| §4.1.1–§4.1.4 local equivalences, reflections (sample; Def. 6.2.2.1, Def. 6.2.2.6, Prop. 6.2.2.15, Cor. 6.2.2.16–17) | `1/2 ≤ 1` in `ℝ`; `ℚ ⊆ ℝ`; groupoid `{a ≅ b}`, `C′ = {a}` | `⌈1/2⌉ = ⌈1⌉`, `⌊1/2⌋ = 0 ≠ 1`; no least rational `≥ √2`; `a → b` local, `b ∉ C′` | holds | none |
| §4.2.1–§4.2.3 reflection functors (sample; Def. 6.2.2.19, Lemma 6.2.2.22, Prop. 6.2.2.23) | `{1} ⊆ N([1])`, `L = const 1` | `η₀ = (0 ≤ 1)`, `L(η₀) = id₁`, `η₁ = id₁`: (3) holds; counit `id` | holds | none |
| §4.2.4 headline (Prop. 6.2.2.18; HTT Prop. 5.2.7.8, p. 367) | `P` empty with `C ≠ ∅`; `C = ∅`; one-tactic probe | no map `C → ∅` and no reflection: both false; both true; probe does not close | holds | none |
| §4.3.1–§4.3.3 fully faithful adjoints (sample; Cor. 6.2.2.25) | `{1} ⊆ N([1])`; `L(x) = x + 1` on `ℝ` | counit `id₁`, unit `0 ≤ 1` not invertible; `η_{Lx} : x + 1 ≤ x + 2` not invertible | holds | none |
| §5.1.1–§5.1.3 headline (sample; Prop. 6.2.5.4; HTT Def. 5.2.2.1, Prop. 5.2.2.8) | relative join of `{1} : Δ[0] → Δ[1]`; `C = D = ∅` | poset `{a, 0, 1}`, `Hom(a, 0) = Hom(1, 0) = ∅`: no cartesian lift of `0`; `M = ∅` satisfies (2) | holds | none |
| §5.2.1 Check | poset `x < z > y` over `[2]` | `Hom(x, y) = ∅` against `Hom(x, z) ×_{Hom(0,2)} Hom(0,1) = pt` | holds | none |
| §6.1.1–§6.1.4 pointwise existence (sample; Prop. 6.2.6.1) | `D = {⊥, d, e, x, y}`, `C = [1]` | `F(0) = ⊥`, `F(1) = e`; slice at `d`: `0 ↦ ⊥`; coslice at `d`: `{x, y}` has no least element | holds | none |
| §6.2.1–§6.2.2 headline (Warning 6.2.1.20; HTT Rem. 5.2.2.2, p. 340) | `F = {1} : Δ[0] → Δ[1]`; `N(B ℤ/2)`, `F = id` | `A_F = pt`, `Hom(1, 0) = ∅` so no counit; right adjoints alone have `π₁ = Z(ℤ/2) = ℤ/2` | holds | none |
| §6.2.3 headline, changed since the last review (HTT Prop. 5.2.6.2, p. 360) | `C ≠ ∅`, `D = ∅`; `C = ∅`, `D ≠ ∅`; HTT text | `Fun(C, ∅) = ∅` and no `C → ∅`: both cores empty; again both empty; HTT states `Fun^L(C, D) ≃ Fun^R(D, C)ᵒᵖ` | holds; locator now says so | none |
| §7.1.5 headline (Def. 6.2.7.4, Thm 6.2.7.10) | `Δ[2]`, `S` = identities, `01`, `12`; Lean clause (2) | `C^short` is the spine `Λ[2, 1]`; `δ 1 σ, δ 0 σ ∈ S → δ 2 σ ∈ S` is the source's (2) | holds | none |
| §8.1.1–§8.1.5 universal property (sample; Prop. 6.3.1.13) | `N(ℕ) → Δ[0]`; `∂Δ[2] → Δ[0]`; `Q = Δ[3]/(02, 13)` | initial vertex, so a localization at all edges; not weakly contractible, so not; `2 + 4 + 4 + 1 = 11` simplices | holds | none |
| §8.3.1 products (sample; Prop. 6.3.4.6) | `K × Δ[1] → K` | marked edges `(degenerate, w)`, the source's `W_K` | holds | none |
| §9.1.3 headline (Prop. 6.3.3.7; HTT Prop. 5.2.7.12, p. 368) | `{z < x, z < y} → Δ[1]`; `∅ → D`, `D ≠ ∅` | a localization (collapse `z ≤ y`) with no right adjoint: no greatest element; both sides false | holds | none |
| §9.1.4 Check (Warning 6.3.3.14) | poset `p < q > r < s`; bicyclic monoid `⟨x, y ∣ yx = 1⟩` | collapsing `r < q` gives the spine; `0 → 2 ↦ yx = 1`, `xy ≠ 1` | holds | none |
| §9.2.1–§9.2.6 with §9.2.5 headline (sample; Def. 6.2.3.11, Prop. 6.2.3.14, Lemma 6.2.4.1) | `ℝ`: `W` ceilings, `W′` floors; `Δ[0]` with `W = ∅`; `N([1])`, all edges | `W`-local objects `ℤ`; `W′` has none, colocal `ℤ`; (a)–(d) all false; local `{1}`, colocal `{0}` | holds | none |
| §11.1.4 headline (Thm 6.3.4.1) | `C = C′`, `F̄ = id`, `W = ∅`; source hypotheses (1)–(4) | reduces to §11.1.1; Lean has both fibrations, edge preservation, fiberwise and base localizations, `W⁻ ∪ W⁺` | holds | none |
| §12.1.1–§12.1.9 universally localizing maps (sample; Def. 6.3.5.1, Props. 6.3.5.3, 6.3.5.4, 6.3.5.9–6.3.5.14) | `Δ[n] → Δ[0]`; `∂Δ[2] → Δ[0]`; `∂Δ[0]`, `∂Δ[1]` | weakly contractible: yes; not: no, though surjective; empty and two points: not weakly contractible | holds | N01 (wording of a pointer in §12.1.5) |
| §13.1.1–§13.1.2 subdivision (sample; Prop. 6.3.6.2) | `Sd(Δ[1])`; `Chain[n] → [n]` | `{0} ↦ 0`, `{1}, {0,1} ↦ 1`; section `i ↦ {0..i}`, `σ ⊆ {0..max σ}` over `[n]` | holds | none |
| §13.2.1–§13.2.4 headline (sample; Thm 6.3.6.1, Variant 6.3.6.17) | product of nonsingular sets; `S = ∅`; `Δ[1]/∂Δ[1]` | nondegenerate `(σ, τ)` has `(α, β)` injective, so mono; `A = ∅` works; circle's edge not mono | holds | none |
| Earlier R01, two owners (Scope and ownership, lines 1908–1917) | AdjunctionsAndLocalizations at the head of #2270 | now "This roadmap owns the results the two state in common", naming five HTT propositions and Layer 8; the other's suppliers are its own family's | repaired here; the choice of family is the humans' | none |
| Earlier C01, description | description against the supplier heads | now names the three Parts "as added by #5273" and Part KanQuillen "as added by #5440; both must merge before this one" | repaired | none |
| Earlier C02, HTT Prop. 5.2.6.2 "on cores" (§6.2.3, docstring) | HTT p. 360 | now "a consequence on cores of the equivalence `LFun(C, D) ≃ RFun(D, C)ᵒᵖ`" | repaired | none |
| Earlier N01, `leftAdjointFunctors`, `rightAdjointFunctors` | instance probe | both are `abbrev`s; `(leftAdjointFunctors C D).toSSet.Quasicategory` is found by `inferInstance` | repaired | none |

Supplier citations, each checked at the open head of its family (InfinityCategoryFoundations, CartesianFibrations and Straightening in #5273; Part KanQuillen in #5440; none is on main). A tag in the "found" column was found inside the cited section's text; the note is the cited unit's title.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | CartesianFibrations Layers 1–3 | yes | yes | Cartesian edges and fibrations; locally cartesian fibrations; covariant transport and fibrations over `Δ[1]` |
| Conventions | InfinityCategoryFoundations Layer 14 | yes | yes | Smallness, essential smallness and the recognition theorem |
| Layer 3 | InfinityCategoryFoundations Layer 10 | yes | yes | Morphism spaces and their comparison theorems |
| §12.1.5 | InfinityCategoryFoundations Layer 6 | yes | yes (see N01 for its title) | Comparison with topological spaces |
| Conventions | InfinityCategoryFoundations §7.9.1 | yes | yes | Construct the homotopy category of ∞-categories `hQCat` |
| Conventions | InfinityCategoryFoundations §10.1 | yes | yes | Morphism spaces and relative morphism spaces |
| Conventions | InfinityCategoryFoundations §10.4 | yes (tag 01PQ there) | yes | Pinched morphism spaces and the composition law |
| Conventions | InfinityCategoryFoundations §14.3.6 | yes | yes | Define locally small ∞-categories and compare with the library |
| Conventions | Straightening §5.7.9 | yes | yes | Prove the existence and uniqueness of corepresentable functors |
| Conventions | CartesianFibrations §3.1 | yes (tag 01VS there) | yes | Covariant and contravariant transport |
| §2.2.1 | InfinityCategoryFoundations §7.9.1 | yes (tags 02BZ, 02C0 there) | yes | Construct the homotopy category of ∞-categories `hQCat` |
| §2.2.1 | InfinityCategoryFoundations §7.9.3 | yes (tag 02C2 there) | yes | Prove that the nerve embeds the bicategory of categories into `h₂QCat` |
| §2.2.3 | InfinityCategoryFoundations §1.1 | yes (tag 00U2 there) | yes | Kan fibrations, covering maps and homotopy equivalences |
| §2.2.3 | InfinityCategoryFoundations §7.9.1 | yes (tag 01DY there) | yes | Construct the homotopy category of ∞-categories `hQCat` |
| §2.2.3 | InfinityCategoryFoundations §7.9.5 | yes (tag 01E2 there) | yes | Prove that the homotopy category of Kan complexes `hKan` of §1.1 |
| §2.2.4 | InfinityCategoryFoundations §5.2 | yes | yes | Inner anodyne maps and exponentiation for inner fibrations |
| §2.2.4 | InfinityCategoryFoundations §7.9.1 | yes (tag 01HA there) | yes | Construct the homotopy category of ∞-categories `hQCat` |
| §2.3.1 | InfinityCategoryFoundations §7.2 | yes (tag 01DK there) | yes | Cores, natural isomorphisms and exponentiation for isofibrations |
| §2.3.1 | InfinityCategoryFoundations §7.3 | yes (tag 01DY there) | yes | Equivalences, categorical equivalences and isofibrations |
| §2.3.2 | InfinityCategoryFoundations §7.2 | yes (tag 01DK there) | yes | Cores, natural isomorphisms and exponentiation for isofibrations |
| §2.3.2 | InfinityCategoryFoundations §1.2.1 | yes | yes | Define homotopy relative to a simplicial subset |
| §2.3.2 | InfinityCategoryFoundations §7.9.4 | yes (tag 01P0 there) | yes | Prove that the nerve induces a fully faithful functor from the 1-trunc |
| §3.1.1 | InfinityCategoryFoundations §10.1.1 | yes (tag 01JA there) | yes | Construct the basic isomorphisms of morphism spaces |
| §3.1.1 | InfinityCategoryFoundations §1.1.2 | yes | yes | Prove that vertex inclusions of simplices are anodyne |
| §3.1.1 | InfinityCategoryFoundations §2.2.1 | yes | yes | Construct the homotopy pushout |
| §3.1.1 | InfinityCategoryFoundations §10.1 | yes (tags 01J5, 01JA, 01JD there) | yes | Morphism spaces and relative morphism spaces |
| §3.1.1 | InfinityCategoryFoundations §10.4 | yes (tags 01PQ, 01TP there) | yes | Pinched morphism spaces and the composition law |
| §3.1.2 | InfinityCategoryFoundations §11.2 | yes (tag 05EC there) | yes | Truncated objects and truncated morphisms |
| §3.1.2 | InfinityCategoryFoundations §3.3.9 | yes (tag 054P there) | yes | Define `n`-truncated Kan complexes |
| §3.1.2 | InfinityCategoryFoundations §3.3.10 | yes (tag 06QJ there) | yes | Prove that truncatedness passes to homotopy retracts |
| Layer 3 Dependencies | InfinityCategoryFoundations §3.3 | yes | yes | Fundamental `n`-groupoids and `n`-truncations |
| Layer 3 Dependencies | InfinityCategoryFoundations §10.1 | yes | yes | Morphism spaces and relative morphism spaces |
| Layer 3 Dependencies | InfinityCategoryFoundations §10.4 | yes | yes | Pinched morphism spaces and the composition law |
| Layer 3 Dependencies | InfinityCategoryFoundations §11.2 | yes | yes | Truncated objects and truncated morphisms |
| §4.1.1 | InfinityCategoryFoundations §10.1 | yes (tag 01J5 there) | yes | Morphism spaces and relative morphism spaces |
| §4.1.1 | InfinityCategoryFoundations §10.4 | yes (tags 01PQ, 01TP there) | yes | Pinched morphism spaces and the composition law |
| §4.1.1 | InfinityCategoryFoundations §7.2 | yes (tag 01H3 there) | yes | Cores, natural isomorphisms and exponentiation for isofibrations |
| §4.1.2 | InfinityCategoryFoundations §10.1 | yes (tags 01JB, 01JD there) | yes | Morphism spaces and relative morphism spaces |
| §4.1.2 | InfinityCategoryFoundations §11.3 | yes (tag 02HM there) | yes | Final, subterminal and discrete objects and monomorphisms |
| §4.1.3 | InfinityCategoryFoundations §10.4.9 | yes (tag 02LL there) | yes | Prove the description of precomposition through coslices |
| §4.1.3 | CartesianFibrations §2.3 | yes (tags 0285, 028C there) | yes | Equivalences of inner fibrations over a base |
| §4.1.3 | InfinityCategoryFoundations §5.6 | yes (tag 018K there) | yes | Slices of ∞-categories and of left and right fibrations |
| §4.1.3 | InfinityCategoryFoundations §7.6 | yes (tag 01G7 there) | yes | The Joyal model structure |
| §4.1.4 | InfinityCategoryFoundations §5.6 | yes (tag 01NT there) | yes | Slices of ∞-categories and of left and right fibrations |
| §4.2.1 | InfinityCategoryFoundations §7.2 | yes (tag 01DK there) | yes | Cores, natural isomorphisms and exponentiation for isofibrations |
| §4.2.2 | CartesianFibrations §1.2.3 | yes (tag 01TQ there) | yes | Prove the criterion over a partially ordered set |
| §4.2.2 | CartesianFibrations §3.1.6 | yes (tag 01VS there) | yes | Prove existence and uniqueness of covariant transport |
| §4.2.2 | CartesianFibrations §1.3.1 | yes (tag 01UA there) | yes | Define cartesian and cocartesian fibrations |
| §4.2.2 | CartesianFibrations §3.1.3 | yes (tag 019N there) | yes | Define covariant transport along an edge |
| §4.2.3 | InfinityCategoryFoundations §7.2 | yes (tag 01DK there) | yes | Cores, natural isomorphisms and exponentiation for isofibrations |
| §4.2.3 | InfinityCategoryFoundations §1.3.2 | yes | yes | Construct the free simplicial set `S⁺` on a semisimplicial set and pro |
| §4.2.3 | InfinityCategoryFoundations §10.1 | yes (tag 01JD there) | yes | Morphism spaces and relative morphism spaces |
| §4.2.3 | InfinityCategoryFoundations §12.1 | yes (tag 01JH there) | yes | Essential surjectivity, fullness and faithfulness |
| §4.3.1 | InfinityCategoryFoundations §12.3 | yes (tag 01K0 there) | yes | Recognition of equivalences of ∞-categories |
| §4.3.1 | InfinityCategoryFoundations §4.2.4 | yes | yes | Construct the equivalence between the slice over a diagram and the sli |
| §4.3.1 | InfinityCategoryFoundations §4.2.3 | yes | yes | Construct the equivalence between slices over a one-object diagram and |
| §4.3.1 | InfinityCategoryFoundations §1.3.3 | yes | yes | Prove that braced simplicial sets are the free simplicial sets on semi |
| §4.3.1 | InfinityCategoryFoundations §12.1 | yes (tags 01JH, 06S2 there) | yes | Essential surjectivity, fullness and faithfulness |
| §4.3.2 | InfinityCategoryFoundations §7.2 | yes (tag 01DK there) | yes | Cores, natural isomorphisms and exponentiation for isofibrations |
| §4.3.2 | InfinityCategoryFoundations §12.1.7 | yes (tag 01JN there) | yes | Prove that a fully faithful functor of ∞-categories is conservative |
| §4.3.3 | InfinityCategoryFoundations §7.2 | yes (tag 01H3 there) | yes | Cores, natural isomorphisms and exponentiation for isofibrations |
| §4.4.1 | Straightening §3.1 | yes (tags 020D, 020F, 0209 there) | yes | The ∞-category QC and the ∞-bicategory 𝐐𝐂 |
| §4.4.1 | InfinityCategoryFoundations §7.2.13 | yes (tag 01DA there) | yes | Prove that the core commutes with exponentiation by a Kan complex |
| §4.4.1 | ModelCategoryTheory, Part KanQuillen §2.2.2, §2.2.3 | yes (open head of the ModelCategoryTheory family) | yes | `Ex^∞(X)` is a Kan complex; `X → Ex^∞(X)` is a monomorphism and a weak homotopy equivalence |
| §4.4.2 | InfinityCategoryFoundations §3.3.19 | yes (tag 055H there) | yes | Prove the universal property of `n`-truncations |
| §4.4.2 | InfinityCategoryFoundations §12.3 | yes (tag 058M there) | yes | Recognition of equivalences of ∞-categories |
| §4.4.2 | InfinityCategoryFoundations §13.1 | yes (tags 058S, 059P there) | yes | `n`-categories and homotopy `n`-categories |
| §4.4.2 | InfinityCategoryFoundations §10.5 | yes (tag 01LE there) | yes | Morphism spaces of homotopy coherent and differential graded nerves |
| §4.4.2 | Straightening §3.1 | yes (tags 020D, 020F there) | yes | The ∞-category QC and the ∞-bicategory 𝐐𝐂 |
| Layer 4 Dependencies | InfinityCategoryFoundations §3.3 | yes | yes | Fundamental `n`-groupoids and `n`-truncations |
| Layer 4 Dependencies | InfinityCategoryFoundations §5.6 | yes | yes | Slices of ∞-categories and of left and right fibrations |
| Layer 4 Dependencies | InfinityCategoryFoundations §7.2 | yes | yes | Cores, natural isomorphisms and exponentiation for isofibrations |
| Layer 4 Dependencies | InfinityCategoryFoundations §7.6 | yes | yes | The Joyal model structure |
| Layer 4 Dependencies | InfinityCategoryFoundations §10.1 | yes | yes | Morphism spaces and relative morphism spaces |
| Layer 4 Dependencies | InfinityCategoryFoundations §10.4 | yes | yes | Pinched morphism spaces and the composition law |
| Layer 4 Dependencies | InfinityCategoryFoundations §10.5 | yes | yes | Morphism spaces of homotopy coherent and differential graded nerves |
| Layer 4 Dependencies | InfinityCategoryFoundations §11.3 | yes | yes | Final, subterminal and discrete objects and monomorphisms |
| Layer 4 Dependencies | InfinityCategoryFoundations §12.1 | yes | yes | Essential surjectivity, fullness and faithfulness |
| Layer 4 Dependencies | InfinityCategoryFoundations §12.3 | yes | yes | Recognition of equivalences of ∞-categories |
| Layer 4 Dependencies | InfinityCategoryFoundations §13.1 | yes | yes | `n`-categories and homotopy `n`-categories |
| Layer 4 Dependencies | CartesianFibrations §1.2.3 | yes | yes | Prove the criterion over a partially ordered set |
| Layer 4 Dependencies | CartesianFibrations §1.3.1 | yes | yes | Define cartesian and cocartesian fibrations |
| Layer 4 Dependencies | CartesianFibrations §2.3 | yes | yes | Equivalences of inner fibrations over a base |
| Layer 4 Dependencies | CartesianFibrations §3.1.3 | yes | yes | Define covariant transport along an edge |
| Layer 4 Dependencies | CartesianFibrations §3.1.6 | yes | yes | Prove existence and uniqueness of covariant transport |
| Layer 4 Dependencies | Straightening §3.1 | yes | yes | The ∞-category QC and the ∞-bicategory 𝐐𝐂 |
| Layer 4 Dependencies | ModelCategoryTheory, Part KanQuillen §2.2.2, §2.2.3 | yes (open head of the ModelCategoryTheory family) | yes | `Ex^∞(X)` is a Kan complex; `X → Ex^∞(X)` is a monomorphism and a weak homotopy equivalence |
| §5.1.1 | CartesianFibrations §1.2.3 | yes (tag 01TQ there) | yes | Prove the criterion over a partially ordered set |
| §5.1.1 | CartesianFibrations §4.2.2 | yes | yes | Prove functoriality of the homotopy colimit |
| §5.1.1 | CartesianFibrations §1.3.1 | yes (tag 01UA there) | yes | Define cartesian and cocartesian fibrations |
| §5.1.1 | CartesianFibrations §3.1.3 | yes (tag 019N there) | yes | Define covariant transport along an edge |
| §5.1.1 | CartesianFibrations §3.1.8 | yes (tag 01VN there) | yes | Define contravariant transport along an edge |
| §5.1.2 | CartesianFibrations §3.1.9 | yes (tag 019X there) | yes | Prove existence and uniqueness of contravariant transport |
| §5.1.2 | CartesianFibrations §1.2.3 | yes (tag 01TQ there) | yes | Prove the criterion over a partially ordered set |
| §5.1.2 | CartesianFibrations §3.1.6 | yes (tag 01VS there) | yes | Prove existence and uniqueness of covariant transport |
| §5.1.3 | CartesianFibrations §3.2 | yes | yes | The relative join and cocartesian fibrations over `Δ[1]` as mapping cy |
| §5.1.3 | CartesianFibrations §3.2.10 | yes (tag 024J there) | yes | Prove that every functor is a covariant transport functor |
| §5.1.3 | CartesianFibrations §5.1.2 | yes | yes | Construct the functor `μ : sSet⁺ ⥤ SSet` and the adjunction `(−)^♯ ⊣ μ |
| §5.1.3 | CartesianFibrations §2.2.2 | yes | yes | Prove the fiberwise criterion for full faithfulness |
| §5.1.3 | CartesianFibrations §3.1.9 | yes (tag 019X there) | yes | Prove existence and uniqueness of contravariant transport |
| §5.1.3 | CartesianFibrations §2.2.3 | yes | yes | Prove the fiberwise equivalence theorem |
| §5.1.3 | CartesianFibrations §3.2.15 | yes (tag 024P there) | yes | Prove that a cocartesian fibration over `Δ[1]` is the mapping cylinder |
| §5.1.3 | CartesianFibrations §3.1.6 | yes (tag 01VS there) | yes | Prove existence and uniqueness of covariant transport |
| §5.1.3 | CartesianFibrations §3.2.1 | yes (tag 0242 there) | yes | Construct the relative join |
| §5.2.1 | CartesianFibrations §1.1.4 | yes (tag 01TE there) | yes | Prove that cartesian edges are detected after base change to simplices |
| §5.2.1 | CartesianFibrations §1.2.3 | yes (tag 01TQ there) | yes | Prove the criterion over a partially ordered set |
| §5.2.1 | CartesianFibrations §1.2.12 | yes (tag 01U8 there) | yes | Prove the morphism-space criterion for locally cartesian edges |
| §5.2.1 | CartesianFibrations §1.2.1 | yes (tag 01TL there) | yes | Prove the morphism-space criterion |
| §5.2.1 | CartesianFibrations §1.2.7 | yes (tag 01TX there) | yes | Define locally `q`-cartesian and locally `q`-cocartesian edges |
| §5.2.1 | CartesianFibrations §1.3.1 | yes (tag 01UA there) | yes | Define cartesian and cocartesian fibrations |
| §5.2.2 | CartesianFibrations §2.1.1 | yes (tag 01UX there) | yes | Define locally cartesian and locally cocartesian fibrations |
| §5.2.2 | CartesianFibrations §5.1.2 | yes | yes | Construct the functor `μ : sSet⁺ ⥤ SSet` and the adjunction `(−)^♯ ⊣ μ |
| §5.2.2 | CartesianFibrations §5.2.1 | yes | yes | Construct the cylinder `I = (Δ[1])^♯ × − : sSet⁺ ⥤ sSet⁺` with `∂₀, ∂₁ |
| §5.2.2 | CartesianFibrations §3.1.3 | yes (tag 019N there) | yes | Define covariant transport along an edge |
| §5.2.2 | CartesianFibrations §3.1.8 | yes (tag 01VN there) | yes | Define contravariant transport along an edge |
| Layer 5 Dependencies | CartesianFibrations §1.1.4 | yes | yes | Prove that cartesian edges are detected after base change to simplices |
| Layer 5 Dependencies | CartesianFibrations §1.2 | yes | yes | The morphism-space criterion, transitivity and locally cartesian edges |
| Layer 5 Dependencies | CartesianFibrations §1.3.1 | yes | yes | Define cartesian and cocartesian fibrations |
| Layer 5 Dependencies | CartesianFibrations §2.1.1 | yes | yes | Define locally cartesian and locally cocartesian fibrations |
| Layer 5 Dependencies | CartesianFibrations §3.1 | yes | yes | Covariant and contravariant transport |
| Layer 5 Dependencies | CartesianFibrations §3.2 | yes | yes | The relative join and cocartesian fibrations over `Δ[1]` as mapping cy |
| §6.1.1 | CartesianFibrations §3.2.11 | yes (tag 024K there) | yes | Prove that every functor is a contravariant transport functor |
| §6.1.1 | CartesianFibrations §1.2.3 | yes (tag 01TQ there) | yes | Prove the criterion over a partially ordered set |
| §6.1.1 | CartesianFibrations §3.2.7 | yes (tag 024F there) | yes | Prove the formula for morphism spaces in a relative join |
| §6.1.1 | CartesianFibrations §5.1.2 | yes | yes | Construct the functor `μ : sSet⁺ ⥤ SSet` and the adjunction `(−)^♯ ⊣ μ |
| §6.1.2 | InfinityCategoryFoundations §10.4 | yes (tag 01PQ there) | yes | Pinched morphism spaces and the composition law |
| §6.1.3 | Straightening §5.7.3 | yes (tag 02FR there) | yes | Define corepresentable `hKan`-enriched functors |
| §6.1.3 | Straightening §5.7.1 | yes (tag 038A there) | yes | Define corepresentable functors |
| §6.1.3 | Straightening §5.7.8 | yes (tag 02J8 there) | yes | Prove |
| §6.1.3 | Straightening §4.2.1 | yes (tag 028V there) | yes | Define |
| §6.1.3 | CartesianFibrations §7.3 | yes (tag 02GX there) | yes | Parametrized transport and the `hKan`-enriched transport representatio |
| §6.1.3 | Straightening §5.7.4 | yes (tag 038H there) | yes | Prove |
| §6.1.3 | Straightening §5.7.9 | yes (tag 038J there) | yes | Prove the existence and uniqueness of corepresentable functors |
| §6.1.3 | InfinityCategoryFoundations §5.6 | yes (tag 018K there) | yes | Slices of ∞-categories and of left and right fibrations |
| §6.1.3 | InfinityCategoryFoundations §11.3 | yes (tag 02HM there) | yes | Final, subterminal and discrete objects and monomorphisms |
| §6.1.4 | InfinityCategoryFoundations §11.3.11 | yes (tag 02HG there) | yes | Prove that final objects lift to final objects of coslices |
| §6.2 | InfinityCategoryFoundations §10.3.9 | yes (tag 01KU there) | yes | Prove that the slice and coslice diagonal morphisms are equivalences |
| §6.2.1 | InfinityCategoryFoundations §10.4.10 | yes (tag 02R3 there) | yes | Prove the description of morphism spaces of a coslice as homotopy fibe |
| §6.2.1 | InfinityCategoryFoundations §5.6 | yes (tag 018K there) | yes | Slices of ∞-categories and of left and right fibrations |
| §6.2.1 | InfinityCategoryFoundations §12.1.8 | yes (tag 046S there) | yes | Prove the criterion for homotopy fiber products |
| §6.2.1 | InfinityCategoryFoundations §12.1.9 | yes (tag 05P5 there) | yes | Prove that for an inner fibration of ∞-categories `U : E → C` and a fu |
| §6.2.1 | InfinityCategoryFoundations §11.3.1 | yes (tag 02H7 there) | yes | Prove the comparison of final and initial objects with the morphism-sp |
| §6.2.1 | InfinityCategoryFoundations §10.3.9 | yes (tag 01KU there) | yes | Prove that the slice and coslice diagonal morphisms are equivalences |
| §6.2.1 | InfinityCategoryFoundations §11.3.9 | yes (tag 02HN there) | yes | Prove uniqueness of final objects up to isomorphism |
| §6.2.2 | InfinityCategoryFoundations §11.3.8 | yes (tag 02HM there) | yes | Prove that final objects form a contractible Kan complex |
| §6.2.3 | InfinityCategoryFoundations §7.2.20 | yes (tag 01F4 there) | yes | Prove that exponentiation of isofibrations induces Kan fibrations on c |
| §6.2.3 | InfinityCategoryFoundations §1.3.15 | yes (tag 00ZP there) | yes | Prove the characterization of trivial Kan fibrations among Kan fibrati |
| §6.2.3 | InfinityCategoryFoundations §5.6 | yes (tag 018K there) | yes | Slices of ∞-categories and of left and right fibrations |
| §6.2.3 | InfinityCategoryFoundations §7.1 | yes (tag 01H0 there) | yes | Isofibrations of ∞-categories and lifting of isomorphisms |
| Layer 6 Dependencies | InfinityCategoryFoundations §1.3.15 | yes | yes | Prove the characterization of trivial Kan fibrations among Kan fibrati |
| Layer 6 Dependencies | InfinityCategoryFoundations §5.6 | yes | yes | Slices of ∞-categories and of left and right fibrations |
| Layer 6 Dependencies | InfinityCategoryFoundations §7.1 | yes | yes | Isofibrations of ∞-categories and lifting of isomorphisms |
| Layer 6 Dependencies | InfinityCategoryFoundations §7.2 | yes | yes | Cores, natural isomorphisms and exponentiation for isofibrations |
| Layer 6 Dependencies | InfinityCategoryFoundations §10.3 | yes | yes | Oriented fiber products and the slice diagonal |
| Layer 6 Dependencies | InfinityCategoryFoundations §10.4 | yes | yes | Pinched morphism spaces and the composition law |
| Layer 6 Dependencies | InfinityCategoryFoundations §11.3 | yes | yes | Final, subterminal and discrete objects and monomorphisms |
| Layer 6 Dependencies | InfinityCategoryFoundations §12.1 | yes | yes | Essential surjectivity, fullness and faithfulness |
| Layer 6 Dependencies | CartesianFibrations §1.2.3 | yes | yes | Prove the criterion over a partially ordered set |
| Layer 6 Dependencies | CartesianFibrations §3.2.7 | yes | yes | Prove the formula for morphism spaces in a relative join |
| Layer 6 Dependencies | CartesianFibrations §3.2.11 | yes | yes | Prove that every functor is a contravariant transport functor |
| Layer 6 Dependencies | CartesianFibrations §7.3 | yes | yes | Parametrized transport and the `hKan`-enriched transport representatio |
| Layer 6 Dependencies | Straightening §4.2.1 | yes | yes | Define |
| Layer 6 Dependencies | Straightening §5.7 | yes | yes | Corepresentable functors and corepresented left fibrations |
| §7.1.1 | InfinityCategoryFoundations §10.1 | yes (tag 01J5 there) | yes | Morphism spaces and relative morphism spaces |
| §7.1.1 | InfinityCategoryFoundations §10.4 | yes (tag 01PQ there) | yes | Pinched morphism spaces and the composition law |
| §7.1.4 | InfinityCategoryFoundations §5.6 | yes (tag 02LJ there) | yes | Slices of ∞-categories and of left and right fibrations |
| §7.1.5 | InfinityCategoryFoundations §14.0 | yes (tag 03QV there) | yes | Prerequisites: ordinals, cardinals and small sets |
| §7.1.5 | InfinityCategoryFoundations §1.1 | yes (tag 03X4 there) | yes | Kan fibrations, covering maps and homotopy equivalences |
| §7.1.5 | InfinityCategoryFoundations §7.1.3 | yes | yes | Prove the homotopy category criterion |
| §7.1.5 | InfinityCategoryFoundations §5.2 | yes (tag 01BP there) | yes | Inner anodyne maps and exponentiation for inner fibrations |
| Layer 7 Dependencies | InfinityCategoryFoundations §1.1 | yes | yes | Kan fibrations, covering maps and homotopy equivalences |
| Layer 7 Dependencies | InfinityCategoryFoundations §5.2 | yes | yes | Inner anodyne maps and exponentiation for inner fibrations |
| Layer 7 Dependencies | InfinityCategoryFoundations §5.6 | yes | yes | Slices of ∞-categories and of left and right fibrations |
| Layer 7 Dependencies | InfinityCategoryFoundations §10.1 | yes | yes | Morphism spaces and relative morphism spaces |
| Layer 7 Dependencies | InfinityCategoryFoundations §10.4 | yes | yes | Pinched morphism spaces and the composition law |
| Layer 7 Dependencies | InfinityCategoryFoundations §14.0 | yes | yes | Prerequisites: ordinals, cardinals and small sets |
| §8.1.1 | InfinityCategoryFoundations §7.2 | yes (tags 01DK, 02BY there) | yes | Cores, natural isomorphisms and exponentiation for isofibrations |
| §8.1.1 | InfinityCategoryFoundations §7.9.4 | yes (tag 01P0 there) | yes | Prove that the nerve induces a fully faithful functor from the 1-trunc |
| §8.1.2 | InfinityCategoryFoundations §7.3 | yes (tags 01E8, 01DY there) | yes | Equivalences, categorical equivalences and isofibrations |
| §8.1.2 | InfinityCategoryFoundations §8.1.1 | yes | yes | Define isomorphism relative to a simplicial subset |
| §8.1.2 | InfinityCategoryFoundations §12.3 | yes (tag 01K0 there) | yes | Recognition of equivalences of ∞-categories |
| §8.1.2 | InfinityCategoryFoundations §7.9.4 | yes (tag 01P0 there) | yes | Prove that the nerve induces a fully faithful functor from the 1-trunc |
| §8.1.3 | InfinityCategoryFoundations §7.7.5 | yes (tag 01EF there) | yes | Prove the characterization of categorical equivalences by function com |
| §8.1.3 | InfinityCategoryFoundations §8.2.16 | yes (tag 01HK there) | yes | Prove |
| §8.1.3 | InfinityCategoryFoundations §8.1.1 | yes | yes | Define isomorphism relative to a simplicial subset |
| §8.1.3 | InfinityCategoryFoundations §7.9.8 | yes | yes | Prove the closure properties of equivalences of ∞-categories |
| §8.1.4 | InfinityCategoryFoundations §7.2.13 | yes (tag 01DA there) | yes | Prove that the core commutes with exponentiation by a Kan complex |
| §8.1.4 | InfinityCategoryFoundations §8.1.2 | yes | yes | Define minimal ∞-categories |
| §8.1.4 | InfinityCategoryFoundations §7.9.8 | yes | yes | Prove the closure properties of equivalences of ∞-categories |
| §8.1.4 | ModelCategoryTheory, Part KanQuillen §2.2.2, §2.2.3 | yes (open head of the ModelCategoryTheory family) | yes | `Ex^∞(X)` is a Kan complex; `X → Ex^∞(X)` is a monomorphism and a weak homotopy equivalence |
| §8.1.4 | InfinityCategoryFoundations §11.3.15 | yes | yes | Prove that a simplicial set with an initial or a terminal vertex is we |
| §8.1.5 | InfinityCategoryFoundations §8.2.17 | yes (tag 01HJ there) | yes | Prove that equivalences are stable under base change along isofibratio |
| §8.1.5 | InfinityCategoryFoundations §8.1.3 | yes | yes | Prove that an equivalence out of a minimal ∞-category is a monomorphis |
| §8.2.1 | InfinityCategoryFoundations §8.2 | yes (tags 033J, 033M, 033R there) | yes | Categorical pullback and pushout squares |
| §8.2.1 | InfinityCategoryFoundations §8.2.10 | yes (tag 033J there) | yes | Prove transitivity |
| §8.2.1 | InfinityCategoryFoundations §8.2.12 | yes (tag 033M there) | yes | Prove |
| §8.2.1 | InfinityCategoryFoundations §8.2.14 | yes (tags 033P, 033R there) | yes | Prove the criterion for squares containing an isofibration |
| §8.2.2 | InfinityCategoryFoundations §8.2.31 | yes (tags 01FJ, 01FF there) | yes | Prove the criterion for squares containing a monomorphism |
| §8.2.2 | InfinityCategoryFoundations §8.2.1 | yes | yes | Construct the homotopy fiber product of ∞-categories |
| §8.2.3 | Straightening §1.4.2 | yes (tag 0051 there) | yes | Prove the two-out-of-six property of isomorphisms |
| §8.2.4 | InfinityCategoryFoundations §8.2.31 | yes (tag 01FJ there) | yes | Prove the criterion for squares containing a monomorphism |
| §8.2.4 | InfinityCategoryFoundations §14.1.2 | yes (tag 03S6 there) | yes | Prove that small simplicial sets are closed under small colimits |
| §8.2.5 | InfinityCategoryFoundations §5.2.3 | yes (tag 01BQ there) | yes | Construct the functorial replacement of a simplicial set by an ∞-categ |
| §8.2.6 | InfinityCategoryFoundations §13.3.7 | yes (tags 06T2, 01HH there) | yes | Prove stability under filtered colimits |
| §8.2.6 | InfinityCategoryFoundations §8.1.3 | yes | yes | Prove that an equivalence out of a minimal ∞-category is a monomorphis |
| §8.2.7 | InfinityCategoryFoundations §14.2.2 | yes | yes | Prove invariance of essential smallness under categorical equivalence |
| §8.2.7 | InfinityCategoryFoundations §8.2.4 | yes | yes | Prove that a commutative square of ∞-categories is a categorical pullb |
| §8.2.7 | InfinityCategoryFoundations §14.2.4 | yes (tag 03SN there) | yes | Prove that κ-small simplicial sets are essentially κ-small |
| §8.3.1 | InfinityCategoryFoundations §7.2 | yes (tag 01DK there) | yes | Cores, natural isomorphisms and exponentiation for isofibrations |
| §8.3.2 | Straightening §3.1.1 | yes (tag 0209 there) | yes | Define the simplicial category `QCat` and the ∞-category of ∞-categori |
| §8.3.2 | Straightening §7.0.1 | yes (tags 00L4, 00KZ there) | yes | Construct the natural transformation of homotopy coherent nerves induc |
| Layer 8 Dependencies | InfinityCategoryFoundations §5.2.3 | yes | yes | Construct the functorial replacement of a simplicial set by an ∞-categ |
| Layer 8 Dependencies | InfinityCategoryFoundations §7.2 | yes | yes | Cores, natural isomorphisms and exponentiation for isofibrations |
| Layer 8 Dependencies | InfinityCategoryFoundations §7.3 | yes | yes | Equivalences, categorical equivalences and isofibrations |
| Layer 8 Dependencies | InfinityCategoryFoundations §7.7.5 | yes | yes | Prove the characterization of categorical equivalences by function com |
| Layer 8 Dependencies | InfinityCategoryFoundations §7.9 | yes | yes | Equivalences of ∞-categories and the homotopy category `hQCat` |
| Layer 8 Dependencies | InfinityCategoryFoundations §8.2 | yes | yes | Categorical pullback and pushout squares |
| Layer 8 Dependencies | InfinityCategoryFoundations §11.3.15 | yes | yes | Prove that a simplicial set with an initial or a terminal vertex is we |
| Layer 8 Dependencies | InfinityCategoryFoundations §12.3 | yes | yes | Recognition of equivalences of ∞-categories |
| Layer 8 Dependencies | InfinityCategoryFoundations §13.3.7 | yes | yes | Prove stability under filtered colimits |
| Layer 8 Dependencies | InfinityCategoryFoundations §14.1.2 | yes | yes | Prove that small simplicial sets are closed under small colimits |
| Layer 8 Dependencies | InfinityCategoryFoundations §14.2 | yes | yes | Essential smallness of simplicial sets and Kan complexes |
| Layer 8 Dependencies | Straightening §1.4.2 | yes | yes | Prove the two-out-of-six property of isomorphisms |
| Layer 8 Dependencies | Straightening §3.1.1 | yes | yes | Define the simplicial category `QCat` and the ∞-category of ∞-categori |
| Layer 8 Dependencies | Straightening §7.0.1 | yes | yes | Construct the natural transformation of homotopy coherent nerves induc |
| Layer 8 Dependencies | ModelCategoryTheory, Part KanQuillen §2.2.2, §2.2.3 | yes (open head of the ModelCategoryTheory family) | yes | `Ex^∞(X)` is a Kan complex; `X → Ex^∞(X)` is a monomorphism and a weak homotopy equivalence |
| §9.1.3 | InfinityCategoryFoundations §7.2 | yes (tag 01DK there) | yes | Cores, natural isomorphisms and exponentiation for isofibrations |
| §9.1.4 | InfinityCategoryFoundations §12.1 | yes (tag 01JH there) | yes | Essential surjectivity, fullness and faithfulness |
| §9.1.4 | InfinityCategoryFoundations §7.6.2 | yes | yes | Prove that every categorical anodyne extension, and in particular ever |
| §9.1.4 | InfinityCategoryFoundations §8.1.3 | yes | yes | Prove that an equivalence out of a minimal ∞-category is a monomorphis |
| §9.2.1 | InfinityCategoryFoundations §10.4.10 | yes (tag 02R3 there) | yes | Prove the description of morphism spaces of a coslice as homotopy fibe |
| §9.2.1 | InfinityCategoryFoundations §10.1 | yes (tags 01J5, 01JB there) | yes | Morphism spaces and relative morphism spaces |
| §9.2.1 | InfinityCategoryFoundations §10.4 | yes (tags 01PQ, 02R3 there) | yes | Pinched morphism spaces and the composition law |
| Layer 9 Dependencies | InfinityCategoryFoundations §7.2 | yes | yes | Cores, natural isomorphisms and exponentiation for isofibrations |
| Layer 9 Dependencies | InfinityCategoryFoundations §7.6.2 | yes | yes | Prove that every categorical anodyne extension, and in particular ever |
| Layer 9 Dependencies | InfinityCategoryFoundations §10.1 | yes | yes | Morphism spaces and relative morphism spaces |
| Layer 9 Dependencies | InfinityCategoryFoundations §10.4 | yes | yes | Pinched morphism spaces and the composition law |
| Layer 9 Dependencies | InfinityCategoryFoundations §12.1 | yes | yes | Essential surjectivity, fullness and faithfulness |
| §10.1.1 | CartesianFibrations §1.2.1 | yes (tag 01TL there) | yes | Prove the morphism-space criterion |
| §10.1.1 | InfinityCategoryFoundations §2.1.13 | yes | yes | Prove the criterion for squares with a weak homotopy equivalence |
| §10.1.1 | CartesianFibrations §1.1.3 | yes (tag 01TB there) | yes | Prove that isomorphisms are the cartesian edges over isomorphisms |
| §10.1.1 | CartesianFibrations §4.1.1 | yes | yes | Define the weak transport representation |
| §10.1.1 | CartesianFibrations §1.2.4 | yes (tag 01TS there) | yes | Prove the two-out-of-three property for composites |
| §10.1.1 | CartesianFibrations §1.3.1 | yes (tag 01UA there) | yes | Define cartesian and cocartesian fibrations |
| §10.1.1 | InfinityCategoryFoundations §10.4.5 | yes (tag 01PK there) | yes | Prove the Segal condition for chains |
| §10.1.2 | InfinityCategoryFoundations §1.3.13 | yes (tag 00ZN there) | yes | Prove the fiberwise criterion for weak homotopy equivalences of Kan fi |
| §10.1.2 | CartesianFibrations §1.2.3 | yes (tag 01TQ there) | yes | Prove the criterion over a partially ordered set |
| §10.1.2 | CartesianFibrations §3.1.6 | yes (tag 01VS there) | yes | Prove existence and uniqueness of covariant transport |
| §10.1.2 | CartesianFibrations §1.2.9 | yes (tag 01U5 there) | yes | Prove uniqueness of locally cartesian lifts |
| §10.1.2 | InfinityCategoryFoundations §10.1.9 | yes | yes | Prove that an inner fibration of ∞-categories induces Kan fibrations o |
| §10.1.2 | InfinityCategoryFoundations §10.4.5 | yes (tag 01PK there) | yes | Prove the Segal condition for chains |
| §10.1.3 | CartesianFibrations §1.2.3 | yes (tag 01TQ there) | yes | Prove the criterion over a partially ordered set |
| §10.1.3 | CartesianFibrations §3.1.9 | yes (tag 019X there) | yes | Prove existence and uniqueness of contravariant transport |
| §10.1.4 | InfinityCategoryFoundations §10.3.1 | yes (tag 01KF there) | yes | Define the oriented fiber product |
| §10.1.4 | InfinityCategoryFoundations §2.1.2 | yes (tag 010B there) | yes | Construct the homotopy fiber product |
| §10.1.4 | CartesianFibrations §7.4.3 | yes (tag 0478 there) | yes | Prove that the projections of an oriented fiber product are fibrations |
| §10.1.4 | InfinityCategoryFoundations §11.3.12 | yes (tag 02J2 there) | yes | Prove the characterization of isomorphisms as final and initial object |
| §10.1.4 | InfinityCategoryFoundations §4.1.2 | yes | yes | Define opfibrations in groupoids |
| §10.1.4 | InfinityCategoryFoundations §10.1.1 | yes | yes | Construct the basic isomorphisms of morphism spaces |
| §10.1.4 | InfinityCategoryFoundations §10.1.2 | yes | yes | Prove that relative diagram spaces with all vertices fixed are Kan com |
| §10.1.5 | CartesianFibrations §1.1.1 | yes (tag 01T7 there) | yes | Define `q`-cartesian and `q`-cocartesian edges |
| §10.1.5 | CartesianFibrations §7.4.3 | yes (tag 0478 there) | yes | Prove that the projections of an oriented fiber product are fibrations |
| Layer 10 Dependencies | CartesianFibrations §1.1 | yes | yes | Cartesian edges and their elementary calculus |
| Layer 10 Dependencies | CartesianFibrations §1.2 | yes | yes | The morphism-space criterion, transitivity and locally cartesian edges |
| Layer 10 Dependencies | CartesianFibrations §1.3.1 | yes | yes | Define cartesian and cocartesian fibrations |
| Layer 10 Dependencies | CartesianFibrations §3.1.6 | yes | yes | Prove existence and uniqueness of covariant transport |
| Layer 10 Dependencies | CartesianFibrations §3.1.9 | yes | yes | Prove existence and uniqueness of contravariant transport |
| Layer 10 Dependencies | CartesianFibrations §7.4.3 | yes | yes | Prove that the projections of an oriented fiber product are fibrations |
| Layer 10 Dependencies | InfinityCategoryFoundations §1.3.13 | yes | yes | Prove the fiberwise criterion for weak homotopy equivalences of Kan fi |
| Layer 10 Dependencies | InfinityCategoryFoundations §2.1 | yes | yes | Homotopy fiber products and homotopy pullback squares |
| Layer 10 Dependencies | InfinityCategoryFoundations §10.1 | yes | yes | Morphism spaces and relative morphism spaces |
| Layer 10 Dependencies | InfinityCategoryFoundations §10.3 | yes | yes | Oriented fiber products and the slice diagonal |
| Layer 10 Dependencies | InfinityCategoryFoundations §10.4 | yes | yes | Pinched morphism spaces and the composition law |
| Layer 10 Dependencies | InfinityCategoryFoundations §11.3 | yes | yes | Final, subterminal and discrete objects and monomorphisms |
| Layer 11 | CartesianFibrations §2.2.3 | yes | yes | Prove the fiberwise equivalence theorem |
| §11.1.1 | InfinityCategoryFoundations §8.3.10 | yes (tag 046N there) | yes | Construct the relative exponential `Fun(C/B, D)` |
| §11.1.1 | CartesianFibrations §6.1.6 | yes (tag 0472 there) | yes | Prove that `Fun(C/B, D) → B` is a cartesian fibration |
| §11.1.1 | CartesianFibrations §1.3.12 | yes (tag 02R5 there) | yes | Prove stability under passage to full simplicial subsets |
| §11.1.1 | CartesianFibrations §6.1.7 | yes (tag 0473 there) | yes | Prove the description of contravariant transport for relative exponent |
| §11.1.1 | CartesianFibrations §7.3.3 | yes (tag 02RR there) | yes | Prove that parametrized transport is functorial in the fibration |
| §11.1.1 | CartesianFibrations §2.3.10 | yes (tag 028B there) | yes | Prove the fiberwise criterion for equivalences of fibrations |
| §11.1.3 | InfinityCategoryFoundations §5.2.3 | yes (tag 01BQ there) | yes | Construct the functorial replacement of a simplicial set by an ∞-categ |
| §11.1.3 | CartesianFibrations §6.3.1 | yes (tag 029E there) | yes | Prove the extension of cocartesian fibrations along categorical equiva |
| §11.1.3 | CartesianFibrations §6.1.4 | yes (tag 025H there) | yes | Prove that cartesian and cocartesian fibrations of ∞-categories are ex |
| §11.1.3 | CartesianFibrations §6.1.6 | yes (tag 0472 there) | yes | Prove that `Fun(C/B, D) → B` is a cartesian fibration |
| §11.1.3 | CartesianFibrations §1.1.3 | yes (tag 01TB there) | yes | Prove that isomorphisms are the cartesian edges over isomorphisms |
| §11.1.3 | CartesianFibrations §1.3.9 | yes (tag 01UM there) | yes | Prove the characterization of right fibrations |
| §11.1.3 | InfinityCategoryFoundations §8.3.10 | yes (tag 046N there) | yes | Construct the relative exponential `Fun(C/B, D)` |
| §11.1.4 | CartesianFibrations §1.3.3 | yes (tag 01UF there) | yes | Prove stability under base change, with cartesian edges |
| §11.1.4 | CartesianFibrations §2.2.3 | yes | yes | Prove the fiberwise equivalence theorem |
| Layer 11 Dependencies | CartesianFibrations §1.1.3 | yes | yes | Prove that isomorphisms are the cartesian edges over isomorphisms |
| Layer 11 Dependencies | CartesianFibrations §1.3.3 | yes | yes | Prove stability under base change, with cartesian edges |
| Layer 11 Dependencies | CartesianFibrations §1.3.9 | yes | yes | Prove the characterization of right fibrations |
| Layer 11 Dependencies | CartesianFibrations §1.3.12 | yes | yes | Prove stability under passage to full simplicial subsets |
| Layer 11 Dependencies | CartesianFibrations §2.2.3 | yes | yes | Prove the fiberwise equivalence theorem |
| Layer 11 Dependencies | CartesianFibrations §2.3.10 | yes | yes | Prove the fiberwise criterion for equivalences of fibrations |
| Layer 11 Dependencies | CartesianFibrations §6.1.4 | yes | yes | Prove that cartesian and cocartesian fibrations of ∞-categories are ex |
| Layer 11 Dependencies | CartesianFibrations §6.1.6 | yes | yes | Prove that `Fun(C/B, D) → B` is a cartesian fibration |
| Layer 11 Dependencies | CartesianFibrations §6.1.7 | yes | yes | Prove the description of contravariant transport for relative exponent |
| Layer 11 Dependencies | CartesianFibrations §6.3.1 | yes | yes | Prove the extension of cocartesian fibrations along categorical equiva |
| Layer 11 Dependencies | CartesianFibrations §7.3.3 | yes | yes | Prove that parametrized transport is functorial in the fibration |
| Layer 11 Dependencies | InfinityCategoryFoundations §5.2.3 | yes | yes | Construct the functorial replacement of a simplicial set by an ∞-categ |
| Layer 11 Dependencies | InfinityCategoryFoundations §8.3.10 | yes | yes | Construct the relative exponential `Fun(C/B, D)` |
| §12.1.2 | InfinityCategoryFoundations §8.2 | yes (tag 01F7 there) | yes | Categorical pullback and pushout squares |
| §12.1.2 | InfinityCategoryFoundations §2.1.21 | yes (tag 01GN there) | yes | Prove stability under passage to summands |
| §12.1.2 | InfinityCategoryFoundations §8.1.2 | yes | yes | Define minimal ∞-categories |
| §12.1.2 | InfinityCategoryFoundations §2.1.19 | yes (tag 0111 there) | yes | Prove homotopy invariance |
| §12.1.3 | InfinityCategoryFoundations §8.2.31 | yes (tag 01FF there) | yes | Prove the criterion for squares containing a monomorphism |
| §12.1.3 | InfinityCategoryFoundations §6.1 | yes | yes | Finite simplicial sets and exactness of geometric realization |
| §12.1.5 | InfinityCategoryFoundations §6.2.3 | yes (tag 0142 there) | yes | Prove Milnor's theorem in Kerodon's form |
| §12.1.5 | InfinityCategoryFoundations §6.2.10 | yes (tag 012Z there) | yes | Prove Milnor's comparison of homotopy categories |
| §12.1.9 | InfinityCategoryFoundations §8.2.31 | yes (tag 01FF there) | yes | Prove the criterion for squares containing a monomorphism |
| §12.1.9 | InfinityCategoryFoundations §12.1.2 | yes | yes | Prove that essential surjectivity is stable under categorical pullback |
| Layer 12 Dependencies | InfinityCategoryFoundations §2.1 | yes | yes | Homotopy fiber products and homotopy pullback squares |
| Layer 12 Dependencies | InfinityCategoryFoundations §6.1 | yes | yes | Finite simplicial sets and exactness of geometric realization |
| Layer 12 Dependencies | InfinityCategoryFoundations §6.2 | yes | yes | Weak homotopy equivalences, Milnor's theorem and Serre fibrations |
| Layer 12 Dependencies | InfinityCategoryFoundations §8.2 | yes | yes | Categorical pullback and pushout squares |
| §13.1.1 | InfinityCategoryFoundations §1.3 | yes | yes | Subdivision, Ex^∞ and the fiberwise criteria |
| §13.1.1 | InfinityCategoryFoundations §12.1.4 | yes | yes | Define the essential image |
| §13.1.2 | InfinityCategoryFoundations §1.3.6 | yes (tags 04HN, 04HQ there) | yes | Construct the comparison `ψ_X : N(Δ_X) ⟶ Sd(X)` from the nerve of the  |
| §13.2.1 | InfinityCategoryFoundations §1.3.7 | yes (tag 00YL there) | yes | Prove that the subdivision of a braced simplicial set is the nerve of  |
| §13.2.1 | InfinityCategoryFoundations §5.5 | yes | yes | Joins and slices of simplicial sets |
| §13.2.3 | InfinityCategoryFoundations §11.3.15 | yes | yes | Prove that a simplicial set with an initial or a terminal vertex is we |
| §13.2.3 | InfinityCategoryFoundations §13.2.1 | yes | yes | Define categorically `n`-connective functors |
| §13.2.3 | InfinityCategoryFoundations §12.1.8 | yes | yes | Prove the criterion for homotopy fiber products |
| Layer 13 Dependencies | InfinityCategoryFoundations §1.3 | yes | yes | Subdivision, Ex^∞ and the fiberwise criteria |
| Layer 13 Dependencies | InfinityCategoryFoundations §5.5 | yes | yes | Joins and slices of simplicial sets |
| Layer 13 Dependencies | InfinityCategoryFoundations §11.3.15 | yes | yes | Prove that a simplicial set with an initial or a terminal vertex is we |
| Scope and ownership | CartesianFibrations §5.2.1 | yes | yes | Construct the cylinder `I = (Δ[1])^♯ × − : sSet⁺ ⥤ sSet⁺` with `∂₀, ∂₁ |
| From TauCetiRoadmap.InfinityCategoryFoundations | InfinityCategoryFoundations §1.1 | yes | yes | Kan fibrations, covering maps and homotopy equivalences |
| From TauCetiRoadmap.InfinityCategoryFoundations | InfinityCategoryFoundations §1.3 | yes | yes | Subdivision, Ex^∞ and the fiberwise criteria |
| From TauCetiRoadmap.InfinityCategoryFoundations | InfinityCategoryFoundations §1.3.6 | yes | yes | Construct the comparison `ψ_X : N(Δ_X) ⟶ Sd(X)` from the nerve of the  |
| From TauCetiRoadmap.InfinityCategoryFoundations | InfinityCategoryFoundations §1.3.7 | yes | yes | Prove that the subdivision of a braced simplicial set is the nerve of  |
| From TauCetiRoadmap.InfinityCategoryFoundations | InfinityCategoryFoundations §1.3.13 | yes | yes | Prove the fiberwise criterion for weak homotopy equivalences of Kan fi |
| From TauCetiRoadmap.InfinityCategoryFoundations | InfinityCategoryFoundations §1.3.15 | yes | yes | Prove the characterization of trivial Kan fibrations among Kan fibrati |
| From TauCetiRoadmap.InfinityCategoryFoundations | InfinityCategoryFoundations §2.1 | yes | yes | Homotopy fiber products and homotopy pullback squares |
| From TauCetiRoadmap.InfinityCategoryFoundations | InfinityCategoryFoundations §2.1.2 | yes | yes | Construct the homotopy fiber product |
| From TauCetiRoadmap.InfinityCategoryFoundations | InfinityCategoryFoundations §2.1.13 | yes | yes | Prove the criterion for squares with a weak homotopy equivalence |
| From TauCetiRoadmap.InfinityCategoryFoundations | InfinityCategoryFoundations §2.1.19 | yes | yes | Prove homotopy invariance |
| From TauCetiRoadmap.InfinityCategoryFoundations | InfinityCategoryFoundations §2.1.21 | yes | yes | Prove stability under passage to summands |
| From TauCetiRoadmap.InfinityCategoryFoundations | InfinityCategoryFoundations §3.3.9 | yes | yes | Define `n`-truncated Kan complexes |
| From TauCetiRoadmap.InfinityCategoryFoundations | InfinityCategoryFoundations §3.3.10 | yes | yes | Prove that truncatedness passes to homotopy retracts |
| From TauCetiRoadmap.InfinityCategoryFoundations | InfinityCategoryFoundations §3.3.19 | yes | yes | Prove the universal property of `n`-truncations |
| From TauCetiRoadmap.InfinityCategoryFoundations | InfinityCategoryFoundations §5.2 | yes | yes | Inner anodyne maps and exponentiation for inner fibrations |
| From TauCetiRoadmap.InfinityCategoryFoundations | InfinityCategoryFoundations §5.2.2 | yes | yes | Prove that the factorization commutes with filtered colimits (second a |
| From TauCetiRoadmap.InfinityCategoryFoundations | InfinityCategoryFoundations §5.2.3 | yes | yes | Construct the functorial replacement of a simplicial set by an ∞-categ |
| From TauCetiRoadmap.InfinityCategoryFoundations | InfinityCategoryFoundations §5.5 | yes | yes | Joins and slices of simplicial sets |
| From TauCetiRoadmap.InfinityCategoryFoundations | InfinityCategoryFoundations §5.6 | yes | yes | Slices of ∞-categories and of left and right fibrations |
| From TauCetiRoadmap.InfinityCategoryFoundations | InfinityCategoryFoundations §6.1 | yes | yes | Finite simplicial sets and exactness of geometric realization |
| From TauCetiRoadmap.InfinityCategoryFoundations | InfinityCategoryFoundations §6.2.3 | yes | yes | Prove Milnor's theorem in Kerodon's form |
| From TauCetiRoadmap.InfinityCategoryFoundations | InfinityCategoryFoundations §6.2.10 | yes | yes | Prove Milnor's comparison of homotopy categories |
| From TauCetiRoadmap.InfinityCategoryFoundations | InfinityCategoryFoundations §7.1 | yes | yes | Isofibrations of ∞-categories and lifting of isomorphisms |
| From TauCetiRoadmap.InfinityCategoryFoundations | InfinityCategoryFoundations §7.3 | yes | yes | Equivalences, categorical equivalences and isofibrations |
| From TauCetiRoadmap.CartesianFibrations | CartesianFibrations §1.1.1 | yes | yes | Define `q`-cartesian and `q`-cocartesian edges |
| From TauCetiRoadmap.CartesianFibrations | CartesianFibrations §1.1.3 | yes | yes | Prove that isomorphisms are the cartesian edges over isomorphisms |
| From TauCetiRoadmap.CartesianFibrations | CartesianFibrations §1.1.4 | yes | yes | Prove that cartesian edges are detected after base change to simplices |
| From TauCetiRoadmap.CartesianFibrations | CartesianFibrations §1.2.1 | yes | yes | Prove the morphism-space criterion |
| From TauCetiRoadmap.CartesianFibrations | CartesianFibrations §1.2.3 | yes | yes | Prove the criterion over a partially ordered set |
| From TauCetiRoadmap.CartesianFibrations | CartesianFibrations §1.2.4 | yes | yes | Prove the two-out-of-three property for composites |
| From TauCetiRoadmap.CartesianFibrations | CartesianFibrations §1.2.7 | yes | yes | Define locally `q`-cartesian and locally `q`-cocartesian edges |
| From TauCetiRoadmap.CartesianFibrations | CartesianFibrations §1.2.9 | yes | yes | Prove uniqueness of locally cartesian lifts |
| From TauCetiRoadmap.CartesianFibrations | CartesianFibrations §1.2.12 | yes | yes | Prove the morphism-space criterion for locally cartesian edges |
| From TauCetiRoadmap.CartesianFibrations | CartesianFibrations §1.3.1 | yes | yes | Define cartesian and cocartesian fibrations |
| From TauCetiRoadmap.CartesianFibrations | CartesianFibrations §1.3.3 | yes | yes | Prove stability under base change, with cartesian edges |
| From TauCetiRoadmap.CartesianFibrations | CartesianFibrations §1.3.9 | yes | yes | Prove the characterization of right fibrations |
| From TauCetiRoadmap.CartesianFibrations | CartesianFibrations §1.3.12 | yes | yes | Prove stability under passage to full simplicial subsets |
| From TauCetiRoadmap.CartesianFibrations | CartesianFibrations §2.1.1 | yes | yes | Define locally cartesian and locally cocartesian fibrations |
| From TauCetiRoadmap.CartesianFibrations | CartesianFibrations §2.2.3 | yes | yes | Prove the fiberwise equivalence theorem |
| From TauCetiRoadmap.CartesianFibrations | CartesianFibrations §2.3 | yes | yes | Equivalences of inner fibrations over a base |
| From TauCetiRoadmap.CartesianFibrations | CartesianFibrations §3.1.3 | yes | yes | Define covariant transport along an edge |
| From TauCetiRoadmap.CartesianFibrations | CartesianFibrations §3.1.6 | yes | yes | Prove existence and uniqueness of covariant transport |
| From TauCetiRoadmap.CartesianFibrations | CartesianFibrations §3.1.8 | yes | yes | Define contravariant transport along an edge |
| From TauCetiRoadmap.CartesianFibrations | CartesianFibrations §3.1.9 | yes | yes | Prove existence and uniqueness of contravariant transport |
| From TauCetiRoadmap.CartesianFibrations | CartesianFibrations §3.2.1 | yes | yes | Construct the relative join |
| From TauCetiRoadmap.CartesianFibrations | CartesianFibrations §3.2.7 | yes | yes | Prove the formula for morphism spaces in a relative join |
| From TauCetiRoadmap.CartesianFibrations | CartesianFibrations §3.2.10 | yes | yes | Prove that every functor is a covariant transport functor |
| From TauCetiRoadmap.CartesianFibrations | CartesianFibrations §3.2.11 | yes | yes | Prove that every functor is a contravariant transport functor |
| From TauCetiRoadmap.CartesianFibrations | CartesianFibrations §3.2.15 | yes | yes | Prove that a cocartesian fibration over `Δ[1]` is the mapping cylinder |
| From TauCetiRoadmap.CartesianFibrations | CartesianFibrations §6.1.4 | yes | yes | Prove that cartesian and cocartesian fibrations of ∞-categories are ex |
| From TauCetiRoadmap.CartesianFibrations | CartesianFibrations §6.1.6 | yes | yes | Prove that `Fun(C/B, D) → B` is a cartesian fibration |
| From TauCetiRoadmap.CartesianFibrations | CartesianFibrations §6.1.7 | yes | yes | Prove the description of contravariant transport for relative exponent |
| From TauCetiRoadmap.CartesianFibrations | CartesianFibrations §6.3.1 | yes | yes | Prove the extension of cocartesian fibrations along categorical equiva |
| From TauCetiRoadmap.CartesianFibrations | CartesianFibrations §7.3 | yes | yes | Parametrized transport and the `hKan`-enriched transport representatio |
| From TauCetiRoadmap.CartesianFibrations | CartesianFibrations §7.4.3 | yes | yes | Prove that the projections of an oriented fiber product are fibrations |
| From TauCetiRoadmap.Straightening | Straightening §1.4.2 | yes | yes | Prove the two-out-of-six property of isomorphisms |
| From TauCetiRoadmap.Straightening | Straightening §3.1 | yes | yes | The ∞-category QC and the ∞-bicategory 𝐐𝐂 |
| From TauCetiRoadmap.Straightening | Straightening §4.2.1 | yes | yes | Define |
| From TauCetiRoadmap.Straightening | Straightening §5.7.1 | yes | yes | Define corepresentable functors |
| From TauCetiRoadmap.Straightening | Straightening §5.7.3 | yes | yes | Define corepresentable `hKan`-enriched functors |
| From TauCetiRoadmap.Straightening | Straightening §5.7.4 | yes | yes | Prove |
| From TauCetiRoadmap.Straightening | Straightening §5.7.8 | yes | yes | Prove |
| From TauCetiRoadmap.Straightening | Straightening §5.7.9 | yes | yes | Prove the existence and uniqueness of corepresentable functors |
| From TauCetiRoadmap.Straightening | Straightening §7.0.1 | yes | yes | Construct the natural transformation of homotopy coherent nerves induc |

- Source locators checked against the text: all 232 Kerodon locators of the README that carry a tag agree with the cached PDF of 25 June 2026 in kind, number and tag; about 60 statements were read in full (§6.1.2, §6.1.3, §6.2.2, §6.2.3, Lemma 6.2.4.1, §6.3.5, and the main statement of each other sampled section); HTT Prop. 5.2.6.2 was read and the printed pages of eight HTT locators recomputed (pp. 340–368).
- Library declarations opened at the pin: 11 in Mathlib (among them `Bicategory.Adjunction.homEquiv₁`, `homEquiv₂`, `isAbsoluteLeftKan`, `isAbsoluteLeftKanLift`, `LeftLift.IsAbsKan.adjunction`, `tensorRightHomEquiv`) and 14 in Tau Ceti (among them `SSet.mappingSpace.comp`, `SSet.rightMappingSpace.postcomp`, `SSet.IsLocalization`, `SSet.comma`, `Bicategory.Adjunction.postcomp_counit_app`, `TauCeti.Bicategory.Co`). Neither library has adjunctions, reflective subcategories or universally localizing maps of quasicategories, nor a relative join.
- Cross-roadmap citations resolved: the 393 rows above (272 distinct Part–section pairs of the #5273 family, with the layer-level and Part KanQuillen citations), all found at the open heads with their tags; GeneralizedCohomology §2.11, EnhancedDerivedSheaves §E0.3 and §E3.4 and BordismFormalGroups F6.5 on main; LocalizationOfDGCategories and PresentableNCategories at their open heads.
- Automatic checks: all passed. Dependency check output: `depcheck: 36 roadmaps, 161 edges, 0 problem(s)`, with no UPWARD or CYCLE line; nothing outside the roadmap folder is changed.
- Elaboration: `Suggested.lean` gives 16 `sorry` warnings and nothing else. The elaborated types of the 40 declarations agree with the README statements, quasicategory binders included. The one-tactic probe (`rfl`, `simp`, `infer_instance`, `simp_all`, `Iff.rfl`) closes none of the 16 theorems.
- Earlier remarks: R01, C01, C02 and N01 of the previous review are repaired (rows above).

Overlap check: read Straightening, CartesianFibrations and InfinityCategoryFoundations (#5273); AdjunctionsAndLocalizations, PresheavesAndCompletions and LimitsAndKanExtensions (#2270); EnhancedDerivedSheaves, MatesDoubleCategories and GeneralizedCohomology (main). Adjunctions of ∞-categories, reflective subcategories, reflective localizations and `C[W⁻¹]`: this roadmap, by its Scope paragraph, against #2270's AdjunctionsAndLocalizations, which still states them on its own family's foundations (for the human reviewers). Kerodon Lemma 6.2.5.6: this roadmap, as CartesianFibrations assigns. Mapping-space adjunctions, the unit-map form of HTT Prop. 5.2.7.12 and relative localization with its colimit property: GeneralizedCohomology §2.11; the sections here are declared variants. Coherent mates: EnhancedDerivedSheaves §E3.4. Nothing else shared.

Downstream use: LimitsAndKanExtensions' cofinality theorem (Kerodon Cor. 7.2.1.12; README Downstream consumers), 4 clauses: simplicial set → Mathlib `SSet`; poset → `PartialOrder` and Mathlib `nerve`; universally localizing map → §12.1.1 `IsUniversallyLocalizing` and §13.2.4 `exists_isUniversallyLocalizing_nerve`; universally localizing implies left cofinal → Kerodon Cor. 7.2.1.11, the planned consumer's own statement.

Downstream use: AccessibleAndPresentable's reflection onto local objects (README Downstream consumers), 6 clauses: ∞-category → `SSet.Quasicategory`; set of morphisms → `Set (C _⦋1⦌)`; local objects → §9.2.1 `IsLocalObject`; full subcategory → Tau Ceti `SSet.fullEnhancedSubcategory`; reflective → §4.1.2 `IsReflective` with §9.2.5 `isLocalizing_tfae`; left adjoint of the inclusion → §4.2.4 `hasLeftAdjoint_ι_iff_isReflective`.

Downstream use: YonedaEmbedding's `LFun(C, D) ≃ RFun(D, C)ᵒᵖ` (README Downstream consumers and Scope), 5 clauses: `LFun`, `RFun` → §2.1.2 `leftAdjointFunctors`, `rightAdjointFunctors`; quasicategory structure → Tau Ceti's instance on `fullEnhancedSubcategory`, found by instance search in a scratch probe; opposite → Mathlib `SSet.opFunctor`; equivalence → Tau Ceti `SSet.QCat.IsCategoricalEquivalence`; the map `F ↦ Fᴿ` → §2.2.2 (3) and §6.2.3.

Source independence: 17 passages compared with 2 sources (Kerodon, HTT), none shared beyond forced mathematical phrasing; largest share Kerodon, 232 of 242 distinct numbered locators; contents compared with Kerodon chapter 6: independent in arrangement, though close in coverage (L1↔§6.1.2–6.1.4, 6.1.6; L2–L3↔§6.2.1; L4↔§6.2.2; L5↔§6.2.5; L6↔§6.2.6 with its own §6.2; L7↔§6.2.7; L8↔§6.3.1–6.3.2; L9↔§6.3.3 with §6.2.3; L10↔§6.2.4; L11↔§6.3.4; L12↔§6.3.5; L13↔§6.3.6): one split, two merges, and §6.2.3–§6.2.4 moved after §6.3.3 because §9.2.2 needs §9.1.3 and §10.1 needs §9.2.4.

Research link: Layers 2–6 and 8–9 are the adjunction and localization theory of Lurie's Higher Topos Theory §5.2 (2009) and of Kerodon chapter 6, prerequisites of presentable ∞-categories and their localizations in HTT and of Kerodon's cofinality results (Cor. 7.2.1.11–12); rests on the README's Downstream consumers and on HTT §5.2 as read.

## Not verifiable

- none. Every sampled locator was read in the cached Kerodon and HTT texts, and the supplier and neighbouring roadmaps at their open heads or on main.

## Source issues

- **Misprint** in Kerodon at Variant 6.1.2.12 (p. 1324): the source introduces both `f` and `g` as 1-morphisms from `C` to `D`; it should be `g : D → C`, as the composite `g ∘ f` in the statement requires; affects nothing.
- **Misprint** in Kerodon at Cor. 6.1.3.7 (p. 1329): the source calls `f : C → D` and `g : D → C` 2-morphisms; it should say 1-morphisms; affects nothing.
- **Misprint** in Kerodon at Ex. 6.2.2.12 (p. 1354): the source concludes that the `n`-truncated spaces form a reflective subcategory of `C`; it should say of the ∞-category of spaces; affects nothing.
- **Misprint** in Kerodon at Def. 6.2.2.19 (p. 1356): the source says the unit at `X` exhibits `L(X)` as a reflection of `C`; it should say a reflection of `X`; affects nothing.

## For the human reviewers

- Scope: #2270's AdjunctionsAndLocalizations (HTT-based family) still states HTT Props. 5.2.2.8, 5.2.4.2, 5.2.7.4, 5.2.7.8, 5.2.7.12; this README (Scope and ownership, lines 1908–1917) now owns them. Which family, and which of the two roadmaps, merges is undecided.
- The description's generated dependency list names #2270's CartesianFibrations, InfinityCategoryFoundations and Straightening beside #5273's folders of the same names; the README's citations carry Kerodon tags and resolve in #5273's texts, and #5273 states that it replaces those Parts.
- Licence: the layers cover nearly every numbered result of Kerodon chapter 6 that the libraries lack, in an order close to Kerodon's (pairs under Source independence, in the report on the board); Kerodon is recorded as an author-page source.
