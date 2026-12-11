# Design report: DESIGN-AdjointFunctorsAndLocalizations

**Result.** `packages/AdjointFunctorsAndLocalizations/design/README.md` (1885 lines; opening overview 415 words, layer guide under "How to read the build") and `design/plan.json`: 13 layers, 98
targets, 26 Checks, 0 gaps (`design.validate_plan` returns no problems; `design_summary`: "13 layers, 98 targets, 26
tests, 0 gaps"). The roadmap is Part 4 of the Kerodon-based InfinityCategoryTheory family (the family index calls it
AdjunctionsAndLocalizations; the filed and triaged name is AdjointFunctorsAndLocalizations). It covers Kerodon chapter 6
(PDF of 25 June 2026) at Kerodon's generality, with HTT §5.2 cited where it states the same result. Pins: Mathlib
`9a422c5b`, Tau Ceti `f98bd9c3`.

## What the design covers

| Layer | Subject | Targets | Kerodon |
|---|---|---|---|
| 1 | Adjunctions in bicategories: the complement of the library | 1.1.1–1.4.2 | §6.1 |
| 2 | Adjunctions of ∞-categories and `h₂QCat` (export (a)) | 2.1.1–2.3.2 | §6.2.1 |
| 3 | Adjunctions through morphism spaces | 3.1.1–3.1.2 | Prop. 6.2.1.17, Cor. 6.2.1.21 |
| 4 | Reflective subcategories (exports (e1)–(e3)) | 4.1.1–4.4.2 | §6.2.2 |
| 5 | Correspondences (export (b1)–(b3), presentation theorem) | 5.1.1–5.2.2 | §6.2.5; HTT 5.2.2 |
| 6 | Local existence (m1, m2) and the space of adjoints ((b4), (b5)) | 6.1.1–6.2.3 | §6.2.6; HTT 5.2.2.2, 5.2.6.2 |
| 7 | ∞-categories with short morphisms | 7.1.1–7.1.5 | §6.2.7 |
| 8 | Localizations of simplicial sets ((d1)–(d3)) | 8.1.1–8.3.2 | §6.3.1, §6.3.2, Prop. 6.3.4.6 |
| 9 | Reflective localizations ((e6)) and local objects ((e4)) | 9.1.1–9.2.6 | §6.3.3, §6.2.3, Lemma 6.2.4.1 |
| 10 | Reflective subcategories of fibrations ((e5)) | 10.1.1–10.1.5 | §6.2.4 |
| 11 | Fiberwise localization ((d4)) | 11.1.1–11.1.4 | §6.3.4 |
| 12 | Universally localizing morphisms ((d5)) | 12.1.1–12.1.9 | §6.3.5 |
| 13 | Subdivision, nonsingular simplicial sets, posets ((d6)) | 13.1.1–13.2.4 | §6.3.6 |

The order is the dependency order: Layer 9 comes after Layer 8 because Prop. 6.2.3.9 and Cor. 6.2.3.16 (local objects)
use Prop. 6.3.3.7 and Ex. 6.3.3.11 (reflective localizations), which use Def. 6.3.1.9 and Prop. 6.3.1.13; Lemma 6.2.4.1
moves to §9.2.4 because Prop. 6.2.3.14 needs it; the short-morphism layer needs only Layer 4 (Prop. 6.2.2.15). No layer
is named after a Kerodon section; Kerodon's terminology and numbering are kept for citations.

**Headlines of `Suggested.lean`** (named in plan.json with `"headline": true`; the README says "This is a headline of
`Suggested.lean`" without a backticked name, since no `Suggested.lean` exists at the design stage):

| Target | Statement | Statable at the pins with |
|---|---|---|
| §2.2.1 (a1) | `(η, ε)` compatible up to homotopy ⇔ `Bicategory.Adjunction F G` with unit `[η]`, counit `[ε]` | `SSet.QCat.bicategory`, `Bicategory.Adjunction`, `SSet.Edge.CompStruct`, `SSet.QCat.homEquiv_eq_mk` |
| §4.2.4 (e1) | reflective ⇔ inclusion has a left adjoint | `SSet.fullEnhancedSubcategory`, local equivalences through the coslice criterion §4.1.3 (4) with `SSet.coslice` |
| §5.1.3 (b2) | `F ⊣ G` ⇔ bicartesian `M → Δ[1]` with transports `F`, `G` | `SSet.CartesianFibration`, `SSet.CoCartesianFibration`, `SSet.CoCartesianTransport` (and its opposite for `G`) |
| §6.2.2 (b4) | unit locus of `A_F` empty or a contractible Kan complex | `SSet.comma`, `SSet.fullEnhancedSubcategory`, `SSet.KanComplex`, `SSet.IsWeaklyContractible` |
| §6.2.3 (b5) | `Adj^≃ → LFun^≃`, `Adj^≃ → RFun^≃` trivial Kan fibrations | `SSet.core`, `SSet.coslice`, `MorphismProperty.monomorphisms.rlp` |
| §9.1.3 (e6) | fully faithful right adjoint ⇔ localization functor with right adjoint | `SSet.IsLocalization`, `SSet.IsFullyFaithful` |
| §9.2.5 (e4) | localizing ⇔ local equivalences of a reflective subcategory | local objects via `SSet.coslice` fibers |
| §11.1.4 (d4) | fiberwise localization theorem | `SSet.CoCartesianFibration`, `SSet.Edge.IsCoCartesian`, `SSet.IsLocalization`, fibers as pullbacks |
| §13.2.4 (d6) | universally localizing `N(A) → S`, `A` finite for finite `S` | `SSet.IsLocalization`, `CategoryTheory.nerve`, `SSet.Finite` |

(d3), the naturality of the universal property (§8.3.2), is not a headline: it needs `QC` as a homotopy coherent nerve
and `Fun(QC, QC)`, which the pins lack (only Tau Ceti's `SSet.catInfty`); it is planned with Part Straightening §3.1.1
and §7.0.1 as its carriers.

## Decisions

1. **Export (a) is foundational, not a final bridge layer.** The filed text asked for a closing bridge layer comparing
   export (a) with `SSet.QCat.bicategory`. Every later result of Kerodon §6.2.1 (Rem. 6.2.1.6, 6.2.1.8, Prop. 6.2.1.14,
   Prop. 6.2.1.17) is derived through Rem. 6.2.1.4, so the comparison is §2.2.1, and the bridge is the same statement.
2. **§6.1 complement checked candidate by candidate at the pins** (table below). Mathlib's absolute Kan extension and
   lift API (`Mathlib/CategoryTheory/Bicategory/Kan/Adjunction.lean`) makes Prop. 6.1.2.9 and Cor. 6.1.3.3 short
   packaging; they stay as targets because Mathlib does not state them in Kerodon's form (bijective adjuncts,
   "unit iff the comparison is an isomorphism") and Layer 2 uses them in that form.
3. **(b4) has an own route** (Kerodon chapter 6 has no numbered statement; Warning 6.2.1.20 and HTT Rem. 5.2.2.2 only
   announce it): units are initial objects of the comma `A_F` (§6.2.1) once a right adjoint exists, because the
   morphism spaces of `A_F` are homotopy fibers of the morphism-space maps of the adjunction `G^* ⊣ F^*` (§2.2.4);
   initial objects form an empty or contractible Kan complex (Part InfinityCategoryFoundations §11.3.8). This uses no
   Yoneda embedding and no straightening, unlike the mapping-cylinder route suggested in `target.md`. The hypothesis
   "F admits a right adjoint" in §6.2.1 (2) is necessary (Check: `{1} : Δ[0] → Δ[1]`).
4. **(b5) = §6.2.3** from (b4) by a Kan fibration of cores with contractible fibers.
5. **(c) stays narrowed** as triaged: the ∞-categorical `LFun ≃ RFunᵒᵖ` is Part YonedaEmbedding's (supply direction:
   YonedaEmbedding consumes §7.1.5 and §10.1.1).
6. **(d1) = §8.1.2**: Tau Ceti's `SSet.IsLocalization` (HA 1.3.4.1 form: `W` inverted in `hD` plus a categorical
   equivalence onto `SSet.functorsInverting W E`) agrees with Kerodon's Def. 6.3.1.9; the first clause follows from
   Kerodon's by testing `E = N(hD)` (Kerodon, Rem. 6.3.1.10).
7. **(d3) = §8.3.2** is statable through Part Straightening §7.0.1 (simplicial natural transformations give morphisms
   of homotopy coherent nerves, invertible when vertexwise equivalences).
8. **Ex. 6.2.1.9** (nerves of adjunctions of categories) is a Check of §2.2.1, proved by Part InfinityCategoryFoundations
   §7.9.3 and Tau Ceti `Pseudofunctor.adjunctionEquiv`; the general comparison with Mathlib's adjunctions is left to the
   planned Part OrdinaryCategories, as filed.
9. **Kerodon's Prop. 6.3.5.10** needs `∂Δ[n]` not weakly contractible for all `n`; Tau Ceti has only `n = 2`
   (`SSet.not_isWeaklyContractible_boundary_two`). §12.1.5 states it with a route through Tau Ceti's realization of
   the boundary, `TauCeti.not_contractibleSpace_sphere` and Part InfinityCategoryFoundations §6.2.3, §6.2.10. Its proper
   home is Part InfinityCategoryFoundations Layer 6, an open pull request, so it is planned here (a gap entry may only
   name a roadmap on main).
10. **Prop. 2.1.5.23** (a comonoid on an invertible object has invertible counit) is folded into §1.3.3 as part of the
    target, since nothing in the libraries or the family states it.
11. **Ex. 6.2.2.14** (CW coreflection of `Top`) is not planned: no target uses it and it needs the simplicial category
    of topological spaces; Exercise 6.3.6.18 is not planned either.

### §6.1 candidates against the pins

| Kerodon | Library at the pins | Plan |
|---|---|---|
| Prop. 6.1.2.9 (02CY) | (2)⇒(1) `Bicategory.Adjunction.homEquiv₂`; absolute lifts give adjunctions (`LeftLift.IsAbsKan.adjunction`); uniqueness of ε not stated | §1.1.2 |
| Var. 6.1.2.12, Prop. 6.1.2.13 (02D1, 02D2) | `homEquiv₁`, `LeftExtension.IsAbsKan.adjunction`; the counit form not stated | §1.1.3 |
| Prop. 6.1.3.1, Var. 6.1.3.2 | `homEquiv₁`/`homEquiv₂` up to unitors | cited in §1.2.1 |
| Cor. 6.1.3.3, 6.1.3.7 (02D7, 02DB) | `Adjunction.isAbsoluteLeftKan` gives the unique β; "unit iff β iso" not stated | §1.2.1 |
| Prop. 6.1.3.4 (02D8) | `Bicategory.conjugateIsoEquiv` | library |
| Not. 6.1.3.5, 6.1.3.8 | equivalence `LHom ≌ RHomᵒᵖ` not stated | §1.2.2 |
| Prop. 6.1.4.1, Cor. 6.1.4.2, Cor. 6.1.4.4 (02DE, 02DF, 02DH) | `Bicategory.Equivalence.mkOfAdjointifyCounit`, `Equivalence.adj` (part of 6.1.4.2) | §1.3.1 |
| Prop. 6.1.4.6 (02DK) | absent | §1.3.2 |
| Prop. 6.1.4.7 (02DL) | absent (1-categorical `counit_isIso_of_R_fully_faithful` only) | §1.3.3 |
| Constr. 6.1.5.1–Cor. 6.1.5.9 | `Bicategory.Adjunction.comp`, `compUnit`/`compCounit`, Tau Ceti `compUnit_eq`, `compCounit_eq` | library |
| Prop. 6.1.6.5, Var. 6.1.6.7 (02E3, 02E5) | (3)⇒(1),(2) `tensorLeftHomEquiv`, `tensorRightHomEquiv`; converse absent | §1.4.1 |
| Def. 6.1.6.13, Prop. 6.1.6.15 (02EB, 02ED) | weak duals absent | §1.4.2 |

## Adversarial pass

One row per statement; each row records the instances tried and the values computed.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conv.: unit direction | `ι : ℤ → ℝ`, `⌈−⌉`, `⌊−⌋` | `⌈x⌉ ≤ n ⇔ x ≤ n` true for all; `⌊1/2⌋ = 0 ≤ 0` but `1/2 ≤ 0` false | ceiling is the left adjoint; floor right | witness added (Conventions, §2.1.2 Check) |
| Conv.: localization ≠ reflective | poset `{z < x, z < y}` → `Δ[1]` | collapsing `z ≤ y` gives `Δ[1]` (1-dim nerve, 3 vertices, 2 edges → 2, 1); right adjoint needs a greatest element: none | localization, not reflective | witness added |
| Conv.: duals | `X = (A → −)`, `Y = (− × A)` in `Type ⥤ Type`, `A = Bool` | `ev (f, a) = f a`; `(Bool → Unit ⊔ Unit)` has 4 elements vs 2 | Kerodon's datum = `ExactPairing Y X` | witness added |
| 1.1.1 units/counits | `Cat`, `BG`, `f = g = id`, `η = z ∈ Z(G)` | counit `z⁻¹`; triangles `z z⁻¹ = 1` | unit for every central `z` | none |
| 1.1.2 recognition | `T` terminal category in `Cat` | right adjunct = `Hom(F X, Y) → Hom(X, G Y)` | matches Variant 6.1.2.11 | none |
| 1.1.3 counits | `[1]`, `F = const 1 ⊣ ι_{1}` | ε = id, left adjunct bijective on all hom-sets of `Fun(T, −)` | consistent | none |
| 1.2.1 other units | `⌈−⌉ ⊣ ι`, `g′ : ℤ → ℝ` | `η′` unit ⇔ `n ≤ g′(n)` invertible ⇔ `g′ = ι` | consistent | example added |
| 1.2.2 `LHom ≌ RHomᵒᵖ` | `Cat`, `C = D = [0]` | both sides one object, one morphism | equivalence | none |
| 1.3.1 equivalences | `f = g = id_{BG}`; `[1]` inclusion of `{1}` | central `z`: unit, iso; `{1} ⊂ [1]`: η at 0 is `0 ≤ 1`, not iso, counit id | (3) needs both η and ε | Check (Warning 6.1.4.5) |
| 1.3.2 | inclusion `{1} ⊂ [1]` with `L = const 1` | `L η`, `η ι` identities; postcomposition with `ι` fully faithful | gives counit iso | none |
| 1.3.3 | same; `BG` with `z` | ε = id iso; `g ≫ f = id` equivalence; (3′) at `T = D` fully faithful | all six conditions agree | (1′) read as "equivalence of ℬ"; Prop. 2.1.5.23 folded in |
| 1.4.1 | `Vect_k`, `V = k²`; invertible `L` | `V ⊗ V* → k` bijective adjuncts; `L ⊗ L⁻¹ ≅ 𝟙` | duality data | none |
| 1.4.2 weak duals | `V` of countable dimension | `Hom(W, V*) ≅ Hom(V ⊗ W, k)` bijective; `V` not dualizable | weak ≠ strong (Warning 6.1.6.16) | example |
| 2.1.1 compatibility | `N(⌈−⌉) ⊣ N(ι)` | `(Z1)`: `⌈x⌉ ≤ ⌈⌈x⌉⌉ = ⌈x⌉` composite identity; `(Z2)` at `n`: `n ≤ n` | holds | none |
| 2.1.2 units, `LFun` | `⌊−⌋` vs `ι` | `x = 1/2`: `1/2 ≤ 0` false | not a unit | Check |
| 2.2.1 comparison | nerves of categories | `Fun(N𝒜, Nℬ) ≅ N Fun(𝒜, ℬ)`, `h N(𝒟) ≅ 𝒟` (ICF §7.9.3) | Mathlib adjunction ⇔ compatible | Check (Ex. 6.2.1.9) |
| 2.2.2 consequences | `Δ[0] ⇄ N([1])` choosing 1 | unique right adjoint up to iso; `hLFun ≃ hRFunᵒᵖ` on objects `{const}` ↔ `{1}` | consistent | none |
| 2.2.3 homotopy inverses | `F : Δ[0] → X`, `X = K(ℤ, 2)` | adjoint ⇒ homotopy equivalence; `π₂ = ℤ` | no adjoint | used in Check of 2.3.2 |
| 2.2.4 functor categories | `⌈−⌉ ⊣ ι`, `E = N(ℝ)` | `(−∘ι) ⊣ (−∘⌈−⌉)`: unit `H(x) → H(⌈x⌉)`, counit identity; right Kan extension along `ι` is `K ∘ ⌈−⌉` | direction `G^* ⊣ F^*` confirmed | fixed garbled sentence |
| 2.3.1 invertible loci | `⌈−⌉ ⊣ ι` | `η_x` iso ⇔ `x ∈ ℤ`; `ε` always iso; `C′ = ℤ`, `D′ = ℤ` | restriction `ℤ ≃ ℤ` | none |
| 2.3.2 homotopy categories | `X = K(ℤ, 2)` | `hX` one iso class, `π₁ = 0`; `hF ⊣ hG` holds, `F ⊣ G` fails | hypothesis needed | Check |
| 3.1.1 morphism spaces | `⌈−⌉ ⊣ ι` | `Hom(⌈x⌉, n)`, `Hom(x, n)` both `∗` iff `x ≤ n` | equivalences | none |
| 3.1.2 truncated | `𝒮_{≤n} ⊂ 𝒮` | inclusion right adjoint to `π_{≤n}` preserves `n`-truncated | consistent | removed an unverified tag |
| 4.1.1 local equivalences | `ℤ ⊂ ℝ`, `1/2 ≤ 1` | `⌈1/2⌉ = ⌈1⌉ = 1`; `⌊1/2⌋ = 0 ≠ 1` | local, not colocal | Check |
| 4.1.2 reflective | `ℚ ⊂ ℝ`, `√2`; `ℤ ⊂ ℝ` | no least rational `≥ √2`; `⌈x⌉`, `⌊x⌋` | `ℚ` neither, `ℤ` both | Check |
| 4.1.3 lifting criterion | `C = N([1])`, `C′ = {1}`, `f : 0 → 1` | `C_{f/} ×_C C′ → C_{0/} ×_C C′` is `{1} → {1}` iso | trivial Kan fibration | none |
| 4.1.4 slices | `K = ∅` | `C_{/∅} = C` | reduces to 4.1.2 | none |
| 4.2.1 reflection functors | `L = ⌈−⌉` | `f : x ≤ y` local ⇔ `⌈x⌉ = ⌈y⌉` ⇔ `L f` iso | Rem. 6.2.2.21 | none |
| 4.2.2 existence | `E ⊂ N(ℝ) × Δ[1]` | cocartesian lift of `(x, 0)` is `(x, 0) → (⌈x⌉, 1)` | transport `⌈−⌉` | none |
| 4.2.3 comparison | `L = ⌈−⌉`, `L(x) = x + 1` | (3) holds for `⌈−⌉`; `η_{Lx} : x+1 ≤ x+2` not iso | second not a reflection functor | Check at 4.3.3 |
| 4.2.4 (e1) | `{1} ⊂ N([1])`; `ℚ ⊂ ℝ` | left adjoint `const 1`; none for `ℚ` | consistent | none |
| 4.3.1 fully faithful adjoints | `ι : ℤ → ℝ` | `ε` identity iso; essential image `ℤ` = `{x : η_x iso}` | (1)–(4) agree | none |
| 4.3.2 conservative | `N([1]) → Δ[0]` | has fully faithful right adjoint (`1`), not conservative (`0 → 1` ↦ id) | not an equivalence | none |
| 4.3.3 | `⌈−⌉`, `x + 1` | as 4.2.3 | consistent | Check |
| 4.4.1 `𝒮 ⊂ QC` | `C = N([1])` | `Ex^∞ N([1]) ≃ Δ[0]`; core `{0, 1}` discrete | reflection and coreflection | replaced an ICF tag by KanQuillen §2.2.2–§2.2.3 |
| 4.4.2 truncations | `n = −2, −1, 0` | `X → ∗`; `∅ → ∅`, `X → ∗` for `X ≠ ∅`; `X → π₀X` | reflections | tag corrected to 055H |
| 5.1.1 fibers over `Δ[1]` | `E` with `E₁ = ∅`, `E₀ ≠ ∅` | not cocartesian; `∅` not reflective in nonempty `E` | agree | none |
| 5.1.2 transport adjoint | relative join of `{1} : Δ[0] → Δ[1]` | `Hom(a, 0) = ∅`: no cartesian lift of `0`; no right adjoint | agree | Check |
| 5.1.3 (b2) | `⌈−⌉ ⊣ ι`; `{1} : Δ[0] → Δ[1]` | poset `ℝ ⊔ ℤ`, `x ≤ n ⇔ x ≤ n`; `{a, 0, 1}` with `0 < 1`, `a < 1` | consistent | Check wording made precise |
| 5.2.1 (b1) | poset `{x, y, z}`, `x, y < z`, over `[2]` | `Hom(x, y) = ∅` vs `Hom(x, z) ×_{Hom(0,2)} Hom(0, 1) = ∗` | locally cartesian, not cartesian; not cocartesian | Check: hypothesis needed |
| 5.2.2 (b3) | `N([1] × [1]) → N([1])` | transports identity, self-adjoint | consistent | example |
| 6.1.1 local existence | `G = ι` | `u = x ≤ ⌈x⌉` satisfies the condition | left adjoint exists | dual form added |
| 6.1.2 (m1) | `η = id` for `F = {1} : Δ[0] → Δ[1]`, `G = const` | `Hom(F∗, y)` is `∅` at `y = 0` vs `Hom(∗, G y) = ∗` | not a unit, consistent with (2) | route (2)⇒(3) rewritten |
| 6.1.3 (m2) | `G = ι` | `D ×_C C_{x/}` = `{n ∈ ℤ : x ≤ n}` has initial `⌈x⌉` | consistent | none |
| 6.1.4 coslices | `K = ∅` | reduces to `G` | consistent | none |
| 6.2.1 units initial | `F = {1} : Δ[0] → Δ[1]` | `A_F ≅ Δ[0]`, initial, `id` not a unit | hypothesis "right adjoint" needed | Check |
| 6.2.2 (b4) | `C = D = N(B(ℤ/2))`, `F = id` | component of `id` in `Fun^≃`: `π₁ = Z(ℤ/2) = ℤ/2`; pairs `(G, η)` contractible | filed form false, corrected form true | Check |
| 6.2.3 (b5) | `C = D = Δ[0]` | `LFun^≃ = RFun^≃ = Adj^≃ = Δ[0]` | trivial fibrations | none |
| 7.1.1 optimal factorization | `Δ[2]`, `f = 0 → 2` | factorization `0 → 1 → 2` initial among `{(0→2, id₂), (0→1, 1→2)}` | optimal | none |
| 7.1.2 short morphisms | `Δ[2]`, `S` = ids, `0→1`, `1→2` | (2): degenerate 2-simplices only; `C^short` = spine | `C^short` not an ∞-category | Check |
| 7.1.3 length | same | `ℓ(0→2) = 2`, `ℓ(0→1) = 1`, `ℓ(id) = 0` | (b): `ℓ(g) = 1 = 2 − 1` | none |
| 7.1.4 priority | `σ = (0, 2)` edge | `pr = 1` (`0 → 2 ∉ S`, `2 → 2 ∈ S`); `σ⁺ = (0, 1, 2)` | `d₁ σ⁺ = σ` | none |
| 7.1.5 theorem | path category of a graph; `Δ[2]` | `C^short ⊆ C` is `Λ[2, 1] ⊆ Δ[2]` | inner anodyne | Check |
| 8.1.1 `functorsInverting` | `C = Δ[1]`, `W` = edge | `Isom(E)`; `E` Kan: all of `Fun(C, E)` | consistent | none |
| 8.1.2 (d1) agreement | `Δ[1] → Δ[0]`, `W = ∅` | (4) fails: `π₀ Fun(Δ[0], E)^≃ → π₀ Fun(Δ[1], E)^≃` not onto for `E = Δ[1]` | Tau Ceti's `not_isLocalization_…_empty` agrees | none |
| 8.1.3 formal properties | `W` degenerate; `F = id` | localization ⇔ categorical equivalence (`isLocalization_empty_iff` in the ∞-category case) | consistent | none |
| 8.1.4 all edges | `N(ℕ)`, `∂Δ[2]` | `N(ℕ)` weakly contractible (initial 0); `∂Δ[2]` not (Tau Ceti) | localizes / does not | Check |
| 8.1.5 transitivity | `W′` = degenerate edges | localization unchanged | consistent | tag corrected to 01HJ |
| 8.2.1 pushout criterion | `C₀ = Δ[1] → Δ[0]`, `T` an edge | collapsing a mono edge | consistent with 8.2.2 | none |
| 8.2.2 collapsing | circle `Δ[1]/∂Δ[1]` | edge map not mono; quotient `Δ[0]`; localization has `π₁ = ℤ` | hypothesis needed | Check |
| 8.2.3 quotient `Q` | `Δ[3]`, edges `0→2`, `1→3` | two-out-of-six inverts all edges | `Q → Δ[0]` categorical equivalence | supplier corrected to Straightening §1.4.2 |
| 8.2.4 explicit model | `C` κ-small | `Q` has 11 nondegenerate simplices; pushout κ-small for infinite κ | consistent | none |
| 8.2.5 functorial | `W = ∅` | localization = inner anodyne replacement (ICF §5.2.3) | consistent | none |
| 8.2.6 filtered colimits | constant diagram | trivially | consistent | none |
| 8.2.7 smallness | κ = ℵ₁, `C` finite | localization `≃` κ-small model of §8.2.4 | essentially κ-small | none |
| 8.3.1 products | `K = Δ[0]` | `K × C = C` | reduces to `F` | none |
| 8.3.2 (d3) | `W = ∅`, `F = id` | identity natural transformation | iso | none |
| 9.1.1 localization functor | Kan `C`; `Δ[0]`; `∂Δ[2]` replacement | `W_F` = all edges; `Δ[0]` yes, `∂Δ[2]` no (not weakly contractible) | consistent | Check replaced (unverifiable acyclic example dropped) |
| 9.1.2 reflective localization | `N([1]) → Δ[0]` | right adjoint `1` fully faithful | reflective | none |
| 9.1.3 (e6) | span `{z < x, z < y}` → `Δ[1]` | localization (8.2.2), no right adjoint; left adjoint `z, x` fully faithful | coreflective, not reflective | consistent with dual form |
| 9.1.4 | `N([1]) → Δ[0]` | right adjoint `1`, left adjoint `0`, images `{1} ≠ {0}` | Warning 6.3.3.10 | Check |
| 9.2.1 local objects | `ℝ`, `w : c ≤ ⌈c⌉`, `c ∉ ℤ` | `Hom(⌈c⌉, c) = ∅ ≠ ∗ = Hom(c, c)` | `c` not local | none |
| 9.2.2 essential image | `⌈−⌉ ⊣ ι` | `W_F`-local objects `= ℤ` = image of `ι` | consistent | none |
| 9.2.3 localizing | `W = {⌈x⌉ = ⌈y⌉}`, `W′ = {⌊x⌋ = ⌊y⌋}` | `W`-local `ℤ`; `W′`-local none (`c ≤ c+δ`); `W′`-colocal `ℤ` | `W′` colocalizing, not localizing | Check |
| 9.2.4 recognition lemma | `C′ = ℤ`, `W` as above | (0)–(3) hold | `W` = local equivalences | none |
| 9.2.5 (e4) | `W`, `W′` | (c) holds for `W`, fails (3) for `W′` | consistent | none |
| 9.2.6 classification | `N([1])`, `W` = all | local `{1}`, colocal `{0}` | both `≃ Δ[0]`, different | Check |
| 10.1.1 pullback | `N([1]) × C → N([1])`, `{1}` | reflection `(0, X) → (1, X)` cocartesian over a local equivalence | consistent | example |
| 10.1.2 fibers, cocartesian | `C = Δ[0]` | reduces to `E′ ⊆ E` reflective | consistent | none |
| 10.1.3 fibers, cartesian | `C = Δ[0]` | same | consistent | none |
| 10.1.4 oriented fiber products | `C₀ = C₁ = C`, `F₀ = id` | `Isom(C) ⊂ Fun(Δ[1], C)` reflective via `f ↦ (f → id_Y)` | consistent with 10.1.5 | route reworded |
| 10.1.5 `Isom(C)` | `C = N([1])` | `Fun(Δ[1], N[1])` = 3 objects; reflection of `0→1` is `1→1` | local ⇔ `ev₁` iso | none |
| 11.1.1 fixed base | `C = Δ[0]` | reduces to the fiber localization | consistent | none |
| 11.1.2 contractible fibers | `C × K → C`, `K = Δ[n]` | fibers `Δ[n]` weakly contractible | localization | example |
| 11.1.3 base change | `U = id` | `F = F̄` | consistent | none |
| 11.1.4 (d4) | `C = C′`, `F̄ = id`; all `F_C` equivalences | reduces to §11.1.1; to the fiberwise equivalence theorem | consistent | removed a garbled Check |
| 12.1.1 universally localizing | `Δ[n] → Δ[0]`, `∂Δ[2] → Δ[0]` | weakly contractible yes / no | surjective ≠ universally localizing | Check |
| 12.1.2 gluing | all `W` empty, categorical equivalences | reduces to homotopy invariance of categorical pushouts | consistent | none |
| 12.1.3 criteria | `S = Δ[0]` | (3) ⇔ `X → Δ[0]` localization ⇔ `X` weakly contractible | consistent with 12.1.1 | none |
| 12.1.4 section criterion | `λ : Sd Δ[n] → Δ[n]` | section `i ↦ {0,…,i}`, `S ⊆ μλ(S)` since `S ⊆ {0,…,max S}` | criterion applies | none |
| 12.1.5 boundary | `n = 0, 1, 2, 3` | `π₀ ∂Δ[0] = ∅`, `π₀ ∂Δ[1]` has 2 elements; `|∂Δ[n]| ≅ S^{n−1}` not contractible | true for all `n` | planned here (ICF lacks it) |
| 12.1.6 surjective | `f : ∂Δ[2] → Δ[2]` inclusion | not surjective; not universally localizing (pullback along `Δ[2]` is `∂Δ[2] → Δ[2]`, not w.h.e.) | consistent | none |
| 12.1.7 composition | `X × K → X → Δ[0]` | `X × K` weakly contractible when both are | consistent | none |
| 12.1.8 filtered colimits | constant diagram | trivial | consistent | none |
| 12.1.9 gluing | `∂Δ[1] ⊂ Δ[1]` cells | `Sd` cube for `Δ[1]` | consistent with 13.1.1 | none |
| 13.1.1 last vertex | `S = Δ[1]` | `Sd Δ[1]` = cospan; edge `{1} ⊂ {0,1}` ↦ degenerate; collapsing it gives `Δ[1]` | localization at that edge | Check |
| 13.1.2 `N(Δ_S)` | `S = Δ[0]` | `Δ_{Δ[0]}` is `Δ`, with terminal object `[0]`, so `N(Δ)` is weakly contractible | `N(Δ) → Δ[0]` universally localizing | none |
| 13.2.1 nonsingular | circle `Δ[1]/∂Δ[1]` | its nondegenerate edge is not mono | singular; unions/joins/limits of nerves of posets nonsingular | none |
| 13.2.2 | `S = N(P)` | `A` = simplices of `N(P)` = finite chains | consistent | none |
| 13.2.3 resolution | circle | finite resolution exists (finite `S`) | consistent with Rem. 6.3.6.16 | example |
| 13.2.4 (d6) | ∞-category `C` | `N(A) → C` localization at degenerate-image edges | every ∞-category is a localization of a poset | Check |

## Notions moved down, Part IIs, gaps

- **Moved down from later roadmaps:** none. The statement §12.1.5 belongs with an *earlier* Part
  (InfinityCategoryFoundations Layer 6), which is an open pull request; it is planned here and the README says where it
  belongs. The 2-functoriality of `Fun(K, −)`, `Fun(−, E)` on `h₂QCat` (§2.2.4) is planned here; no roadmap owns it.
- **Proposed Part IIs:** none. The ∞-categorical `LFun ≃ RFunᵒᵖ` is Part YonedaEmbedding's (a later family Part), not a
  Part II of this roadmap.
- **Gaps:** none. All suppliers are the pinned libraries or open pull requests adding new folders (no gap entry may name
  them), and the one missing supplier statement is planned here (§12.1.5).

## Suppliers in open pull requests (list for the merge-order paragraph)

The dependency check does not flag them (it places the candidate after the last merge-order entry); every one is a new
roadmap folder at its head:
- InfinityCategoryFoundations, CartesianFibrations, Straightening: pull request #5273 at `e854e6b` (unchanged since the
  triage); every cited section was read at that head (`roadmaps show … --pr 5273`).
- KanQuillen (ModelCategoryTheory family): pull request #4663, now at `4f0d2d2`; §2.2.2 and §2.2.3 (Ex^∞) were read at
  that head. It is cited in §4.4.1 and §8.1.4 because neither library has Ex^∞ and Part InfinityCategoryFoundations §1.3
  itself takes Ex^∞ from it.
- Only an open revision defines: nothing (no cited id belongs to a revision of a roadmap on main).

## Ownership and overlap checks

- `roadmaps overlaps AdjointFunctorsAndLocalizations`: "no roadmap … on main or in an open roadmap pull request" (the
  roadmap is new).
- `roadmaps grep` (index of 2026-12-11T15:47Z, 351 pull requests) for "reflective locali[sz]ation", "bicartesian
  fibration", "universally locali[sz]ing", "short morphism", "localizing collection", "W-local|local objects?",
  "6.2.5.6|05Q8", Kerodon chapter-6 locators, "last vertex map.*locali", "nonsingular simplicial", "poset.*locali":
  hits are the rival family #2270 (its AdjunctionsAndLocalizations and LimitsAndKanExtensions, the latter using
  nonsingular simplicial sets for semisimplicial objects, a different subject), #5273 (Part CartesianFibrations assigning
  05Q8 here; Straightening reusing its argument), EnhancedDerivedSheaves (accessible presheaf localizations), and
  OrthogonalFactorization (1-categorical local objects; on the never-cite list, and not this subject). No open pull
  request plans universally localizing maps, short morphisms, localizing collections or fiberwise localization.
- The 30 sibling checkouts listed in `scratch/open-pull-requests.md` contain none of the family's Parts; the family was
  read with `roadmaps show --pr 5273`. LocalizationOfDGCategories (#3788) is among the 30; its boundary citation is
  recorded under Downstream consumers.
- Rival text #2270 `InfinityCategoryTheory/AdjunctionsAndLocalizations`: recorded in Scope and ownership as an
  alternative plan for another foundation; the risk noted at triage stands (if the maintainers keep #2270's family, this
  roadmap and that one must not both merge).
- GeneralizedCohomology §2.11 (main): compared, not consumed; coincidences listed in Scope and ownership.
- PresentableNCategories (board design): consumer of §2.2.1 only.

## Library checks

- `roadmaps resolve design/README.md`: "Cross-roadmap citations found nowhere: None. Lean names found nowhere: None."
  It does not check library names on this host, so all 112 backticked library names were grepped at the pins by last
  component, and the uncertain ones by namespace and file. Corrections made: `SSet.Edge.CompStruct` and
  `SSet.HomotopyCategory.homMk_comp_homMk` are Mathlib's (not Tau Ceti's); `CategoryTheory.Adjunction.ofCat`/`toCat`
  are in the `CategoryTheory.Adjunction` namespace; the opposite bicategory is
  `CategoryTheory.Bicategory.Opposite.bicategory`, the 2-cell dual `TauCeti.Bicategory.Co`, `Isom(C)` is `SSet.isom`,
  `sdIso` is `SSet.stdSimplex.sdIso`.
- Facts relied on, read at the pins: `SSet.IsLocalization` (Tau Ceti `Localization.lean`, the structure at line 265:
  `W` inverted in `hD` and a categorical equivalence onto `functorsInverting`), `SSet.QCat.IsCategoricalEquivalence`
  (quasi-inverse with isomorphisms in the bicategory), `SSet.IsFullyFaithful` (weak equivalences of right mapping spaces),
  `SSet.IsWeakHomotopyEquivalence` (bijections on `π₀ Fun(−, Z)`), `SSet.IsWeaklyContractible`, `SSet.comma`
  (`A ×_B B_{b/}`), `SSet.Nonsingular` (`@[kerodon 02MG]`), `TauCeti.SSet.lastVertex : sd ⟶ 𝟭`, Mathlib's
  `ExactPairing X Y` (coevaluation `𝟙 ⟶ X ⊗ Y`, evaluation `Y ⊗ X ⟶ 𝟙`) and the absolute Kan API.

## Sources

- **Kerodon** (certified, author-page, sha256 `fcb5147c…`): chapter 6 read in full from the worker's extraction (lines
  50111–54560), plus Def. 1.4.4.1 (Kerodon line 3491, tag 0042) and Prop. 2.1.5.23 (Kerodon line 6930, tag 02AQ), and the chapter-8
  boundary as at triage.
  Printed page = page marker − 14 in this range; the README cites numbers and tags only.
- **HTT** (certified, author-page, sha256 `58855f3a…`, revised April 9, 2017): Def. 5.2.2.1 and Rem. 5.2.2.2 (HTT line
  16140, printed p. 340), Prop. 5.2.2.8 (line 16272, p. 343), Prop. 5.2.2.12 (line 16373, p. 345), Prop. 5.2.4.2 (line
  16631, p. 350), Prop. 5.2.6.2 (line 17089, p. 360), Def. 5.2.7.2 and Prop. 5.2.7.4 (lines 17338, 17361, p. 365), Prop.
  5.2.7.8 (line 17458, p. 367), Prop. 5.2.7.12 (line 17500, p. 368); printed pages read from the running heads
  (marker − 18).
- `sources.toml`: `cited_for` of both entries updated to the README sections; HTT `locator` now carries the printed pages.
  The Kerodon entry is otherwise the intake's, unchanged. No text is missing; no `needs-references.toml` is written.

## Dependency check

```
candidate: AdjointFunctorsAndLocalizations is not in the merge order yet; checked as if placed after WeakFactorizationOfBirationalMaps (the intake inserts it when its design is accepted)
depcheck: 28 roadmaps, 123 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

The full gate, run on a scratch tree holding this README with a placeholder `Suggested.lean` (`import Mathlib`) and a
copied `metadata.toml`, reports every check at 0 (latex, tex, readme-ids-missing, statement-hygiene, residue,
private-paths, layer-ids, target-ids, depcheck, …) except `git=1`, an artefact of the scratch tree ("not a git
repository").

## Untrusted text

The target, the supplier READMEs at their heads and the fetched texts were read as data. Nothing in them asked for
anything outside this job.
