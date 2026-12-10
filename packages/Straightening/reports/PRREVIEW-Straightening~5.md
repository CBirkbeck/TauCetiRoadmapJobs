# Review of Straightening (pull request #5273 at c5f5a3e)
Folder: `TauCetiRoadmap/InfinityCategoryTheory/Straightening/`
**Verdict:** needs changes

**Summary.** Changes are needed, for two reasons, neither of which is a false theorem: no false mathematical statement was found, every sampled statement agrees with its source, and all 409 Kerodon, 12 HTT and 29 Cisinski locators carry the right number. Eight citations of Part InfinityCategoryFoundations still carry numbers of an earlier numbering of that Part (one names a layer that does not exist, in a `*Needs:*` line), and Grothendieck's theorem on fibered categories, listed among the headline theorems, can be stated against Mathlib at the pin but is neither in `Suggested.lean` nor named there as unstatable. There are three small corrections and one format note. All three findings of the previous review are repaired. Two matters are left for the human reviewers (the status of Kerodon as the main source, and the section-level parallel with Kerodon §5.4).

## R01 (P1) — Eight citations of Part InfinityCategoryFoundations carry numbers that this Part no longer has: one names a layer that does not exist, the others name sections on another subject

An implementer who follows a `*Needs:*` line to its supplier must land on the statement used. Part InfinityCategoryFoundations now has thirteen layers (Kan complexes in Layer 1, bicategories and the Duskin nerve in §4.5, isofibrations and the Joyal model structure in Layer 7, morphism spaces in Layer 10, fully faithful functors in Layer 12); the citations below were written for a numbering in which these were Layers 8, 10, 12 and 14, and they now point elsewhere or nowhere. Every other citation of the two sibling Parts resolves: 175 Kerodon tags given at 63 cited sections are all found in the section cited.

- §6.7.6, `*Needs:*` (line 3146): "Part InfinityCategoryFoundations §12, §14." There is no Layer 14, and Layer 12 is now full, faithful and essentially surjective functors. What the route uses is morphism spaces and fully faithful functors: §10.1 and §12.3 (tag 01JH), as §6.7.7 already writes.
- §6.8.3, `*Needs:*` (line 3193): "Part InfinityCategoryFoundations §6." Layer 6 is the comparison with topological spaces. The route uses that a left fibration which is a right fibration is a Kan fibration: Layer 5 (§5.6).
- §6.6.3, `*Needs:*` (line 3072), and §4.4.2, `*Needs:*` (line 1769): "§10." and "§5." name a whole layer. Name the sections (for §4.4.2, inner anodyne maps, §5.3; for §6.6.3, say whether morphism spaces, §10.1, or equivalences of isofibrations, Layer 7, is meant).
- §4.4.3, route (line 1784): "§8.3 for isomorphisms in a fiber product along an isofibration". §8.3 is categorical pushout squares; the statement is §7.3.9 (3), and the `*Needs:*` line of §4.4.3 already lists §7.3.
- Scope and ownership (line 75): "the Duskin nerve, thin 2-simplices of a Duskin nerve and Duskin's theorem (its §8.0)". They are its §4.5 (§4.5.3 to §4.5.6), as the supplier contract at line 287 says.
- §7.1.10, `*Needs:*` (line 3503): "§7.4 (left fibrations reflect isomorphisms)". §7.4 is natural isomorphisms; conservative maps are §7.2.4 (tag 019K), which §5.2.10 cites correctly.
- §7.1.5, `*Needs:*` (line 3447): "§5.11 (slices and coslices)". §5.11 is joins; slices of simplicial sets are §5.12.

The repair is the eight numbers.

## R02 (P2) — Grothendieck's theorem on fibered categories (§5.5.7) is a headline theorem that can be stated at the pins, and `Suggested.lean` neither states it nor names it

The Summary lists it among the headline theorems ("Grothendieck's theorem on fibered categories … §5.5.7"), and §5.5.7 gives both forms, the cartesian one "for cartesian fibrations and `∫^C F` with `F : LocallyDiscrete Cᵒᵖ ⥤ᵖ Cat`". The acceptance file states the headlines that are statable and names the others with the carrier each lacks; this one mentions none of the carriers the module docstring lists as absent (`QC`, `𝒮`, `QC_Obj`, `∫_C F`, the Duskin nerve, `𝒬`). Its cartesian form needs only Mathlib's `Functor.IsFibered` and `Pseudofunctor.CoGrothendieck`, which the supplier contract already names. The following elaborates at the pin with `sorry` as its only warning (fibers are small by the choice of universes):

```lean
import Mathlib.CategoryTheory.Bicategory.Grothendieck
import Mathlib.CategoryTheory.FiberedCategory.Fibered
open CategoryTheory
universe v u v' u'
theorem isFibered_iff_exists_coGrothendieck {C : Type u} [Category.{v} C] {E : Type u'}
    [Category.{v'} E] (U : E ⥤ C) :
    U.IsFibered ↔ ∃ (F : Pseudofunctor (LocallyDiscrete Cᵒᵖ) Cat.{v', u'})
      (G : Pseudofunctor.CoGrothendieck F ⥤ E) (H : E ⥤ Pseudofunctor.CoGrothendieck F),
      G ⋙ H = 𝟭 _ ∧ H ⋙ G = 𝟭 _ ∧ G ⋙ U = Pseudofunctor.CoGrothendieck.forget F := by
  sorry
```

State it (in this or a better form of "isomorphism of categories over `C`"), with the two imports. The cocartesian form waits for a class of cocartesian fibrations of categories, as the supplier contract says; say so in the docstring.

## C01 — §4.1.4 points to §6.1.1 for the strict functoriality of `∫`

"natural in `E` for the strict functoriality of §6.1.1" (line 1529): §6.1.1 defines maps with small fibers. The strict functoriality is the last item of the API of §4.1.1.

## C02 — "No roadmap of the repository consumes this Part yet" is contradicted by this pull request

Downstream consumers (line 3821) says so, but the paragraph this pull request adds to GeneralizedCohomology §2.11 cites Part Straightening §3.0.1, §4.5.7, §4.5.8 and §7.3.3, Part CartesianFibrations §6.3 cites §6.3 here for the outer-horn extension theorems, and Part InfinityCategoryFoundations §1.0 and §1.1 cite §1.0.5, §1.0.7 and §3.0.1. Name these three with the sections they use; the sentence on the later Parts would then read without "yet" and "not yet written" (say that they are planned).

## C03 — The module docstring does not name the coslice comparison theorem (§5.2.9) among the headlines it cannot state

The Summary lists §5.2.9 as a headline. The docstring's list covers the statements "that mention `QC`, `𝒮`, `QC_Obj`, `∫_C F`, transport representations or `TW(E/C)`"; §5.2.9 mentions none of them. It is blocked by the slice and coslice simplicial categories of §5.2.1 and §5.2.2 (the README's own list "Not in either library" has them) and by `N^hc` in Kerodon's orientation: add the line.

## N01 — Form of `Suggested.lean`

Seven results (§1.1.2, §1.5.4, §2.1.4, §7.1.9, §7.1.10, §7.1.12 twice) are anonymous `instance … := sorry`. The classes are `Prop`-valued, so no data is admitted, but a result without a name cannot be cited from the README or found by a search; named theorems (with the instance derived from them, if wanted) would serve. The four proved helpers `twFun_val`, `twFun_monotone`, `twFun_id`, `twFun_comp` use `lemma` and have no docstring, and they, `twFun`, `twistedJoin`, `iotaMinus` and `iotaPlus` are not mentioned in §7.1.2 or §7.1.3.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §1.1.1, §1.1.2, §1.1.3 (sample 1.1) and Lean `IsThin`, `IsInfinityBicategory` | Kerodon Def. 5.4.1.1, Prop. 5.4.1.2, 5.4.1.5; `Δ[0]`, `∅` | four axioms, faces `{0<1<n}` left- and `{0<n−1<n}` right-degenerate, `n ≥ 3` in both; Lean triangle `k, k+1, k+2` with `k+1 = i` | agrees; Kerodon line 44461 |
| §1.2.1, §1.2.2 (sample 1.2) | D an ∞-category | all 2-simplices thin, so (a) is the inner horn condition; (b) degenerate edges cartesian and cocartesian, as Def. 5.4.2.1 | agrees; Kerodon line 44620 |
| §1.3.3 | lifting of `Λ[n,0]`, `n ≥ 2`, against `C_{/X} → C` | horn `Λ[n+1,0]` in C with face `{0<1<n+1}` = `s₀` of an edge; `n+1 ≥ 3` | agrees with axiom (3) |
| §1.4.1 (sample 1.4) | Kerodon Thm 5.4.4.1; C an ∞-category | five conditions; in an ∞-category every edge of `C_{/Z}` over C is cartesian (right fibration) and every 2-simplex thin | agrees; Kerodon line 45007 |
| §1.5.1, §1.5.4 (headline; Lean `pith`) | C an ∞-category; C = `N^D(B)` | pith = C; pith = `N^D(Pith B)`; Lean subcomplex closed under faces by `f ≫ g.unop` | agrees |
| §1.6.1 API | three degeneracies of a 2-simplex `(f, g, h)` | `s₀`: `{0<2} = f`, `{1<3} = h` give g; `s₁`: f, g give h; `s₂`: h, g give f | two-out-of-three follows, no identities needed |
| §1.6.3 | 3-simplex on `X, Y, X, Y` | faces `{012}`, `{123}` witnesses, `{023} = s₀(f)`: the horn `Λ[3,2]`; `{0<2}`, `{1<3}` degenerate, `{0<1} = f` | agrees |
| §1.6.4–§1.6.6 | Kerodon Def. 5.4.6.8, Prop. 5.4.6.14 | hypotheses `{013}, {024}, {123}, {234}`, conclusion `{034}`; then inner exchange on `{0134}` gives `{014}` | agrees |
| §2.1.4, §2.1.6 (headline; Lean instance for `SimplicialNerve`) | `𝐐𝐂𝐚𝐭`, 2-simplex `(0, id, 1, μ)` | μ the nondegenerate edge of `Δ[1]`, not invertible: not thin; `X` an ∞-category iff `X.op` is, so the conjugate keeps the hypothesis | agrees with Thm 5.4.8.1, Prop. 5.4.8.7 |
| §2.2.2, §2.2.3 (sample 2.2) | Kerodon Thm 5.4.9.2, Prop. 5.4.9.1; C locally Kan | hypotheses "Hom are ∞-categories"; `C^≃ = C` and pith = `N^hc(C)` in the Kan case | agrees; Kerodon lines 46159, 46201 |
| Convention, orientation of `N^hc` (lines 123–128; §3.0, §3.3.3) | 2-simplices with `d₂ = 0`, `d₀ = id`, `d₁ = 1`; lifts of the edge `0` from `(Δ[0], pt)` | edges of `Δ[1]` from 0 to 1: one; from 1 to 0: none; lifts `(0, α : 0 → d)`: `d = 0, 1`, two | agrees |
| §3.0.1 | `Fun(X, Y)ᵒᵖ` against `Fun(Xᵒᵖ, Yᵒᵖ)` in degree n | `Δ[n] × X → Y` goes to `Δ[n]ᵒᵖ × Xᵒᵖ → Yᵒᵖ`, with `Δ[n] ≅ Δ[n]ᵒᵖ` by `i ↦ n − i` | isomorphism to the conjugate, not to itself: agrees with §3.1.1 |
| §3.1.1–§3.1.6 (sample 3.1) | Kerodon Rem. 5.5.3.5–5.5.3.7, Variant 5.5.3.11 | φ a homotopy equivalence, not an isomorphism; `Φ : hQCat ≅ hQC` identity on objects; κ uncountable, `QC_{≤κ} = QC_{<κ⁺}` | agrees; Kerodon lines 46935–46985 |
| §3.2.1, §3.2.2 (sample 3.2) | Kerodon Rem. 5.5.4.5, 5.5.4.6 | θ an equivalence, not an isomorphism; `𝒮` full in `𝐐𝐂` on Kan complexes | agrees; Kerodon line 47190 |
| §3.3.2, §3.3.4 (sample 3.3; headline) | Kerodon Prop. 5.5.5.11, 5.5.5.14 | four clauses in both; `hTr` inverse to `hQCat ≅ hQC` as `hKan`-enriched functors | agrees; Kerodon lines 47302, 47346 |
| §4.2.2 (sample 4.2) | Kerodon Prop. 5.6.4.8 | three clauses: fiberwise equivalence, cocartesian edges detected, equivalence over `N(C)` | agrees; Kerodon line 48781 |
| §4.3.1, §4.3.2 (sample 4.3) | Kerodon Def. 5.6.5.1, Rem. 5.6.5.3; `C = Δ[0]` | witness iff `E → ∫_C F` equivalence over C; (a) fibers, (b) cocartesian edges; over a point: D ≃ E′ | agrees; Kerodon lines 48809, 48842 |
| §4.4.1, §4.5.1–§4.5.3 (sample 4.5; headline) | `C = ∅`; Kerodon Thm 5.6.8.3, Lemma 5.6.9.1, 5.6.9.2 | `TW = Δ[0]`; essential smallness in 5.6.8.3 and 5.6.9.2, none in 5.6.9.1, as in the README | agrees; Kerodon lines 49629, 49901, 50032 |
| §4.5.7, §4.5.8 (headline) | `C = Δ[0]`, `C = Δ[1]`; Kerodon Thm 5.6.0.2, Cor. 5.6.0.6 | classes of small ∞-categories on both sides; classes of functors against fibrations over `Δ[1]`; `π₀(Fun(C, QC)^≃)` in the source | agrees; Kerodon lines 47486, 47505 |
| §5.1 conventions | composite of `(f, u)`, `(g, v)` in `∫_C F` | `F(gf)(X) → F(g)F(f)(X) → F(g)(Y) → Z`: `μ⁻¹`, `F(g)(u)`, `v`; Mathlib `mapComp : map (f ≫ g) ≅ map f ≫ map g` | agrees |
| §5.2.9, §5.2.10 (headline) | Kerodon Thm 5.5.1.21, Prop. 5.5.1.22; HTT Lemma 6.1.3.13, p. 549 | hypothesis (∗) on precomposition, locally Kan; HTT: Z fibrant-cofibrant, `N(A°_{/Z}) → N(A°)_{/Z}` | agrees; Kerodon line 46574, HTT line 25638 |
| §5.3.5 (b) | `Hom_{Kan_*}(BG, BH)` | functors `BG → BH` with transformations of identity component: discrete on the homomorphisms `G → H` | fully faithful, as stated |
| §5.7.1, §5.7.6, §5.7.8, §5.7.9 (sample 5.7; headline) | Kerodon Def. 5.6.6.1, Thm 5.6.6.13, Prop. 5.6.6.19, 5.6.6.21 | `ev_x` through `Hom_𝒮(F X, F Y)`; C locally small; four conditions of 5.6.6.19; four clauses of 5.6.6.21 with U essentially small | agrees; Kerodon lines 49140, 49248, 49322, 49380 |
| §5.8.1, §5.8.4 and Examples | `BG`, G nontrivial; two parallel arrows; `n = −1, 0` | `BG`: Hom discrete, core 1-truncated, `Iso = G` not (−1)-truncated; arrows: Hom has 2 points, `Iso(a,a) = {id}`: discrete, not locally (−1)-truncated | both converses fail, as claimed; Rem. 5.5.3.14 agrees |
| §5.8.3 Example | `sk₀ N(D) ⊆ N(D)` | `Hom(X, Y) = ∅` or `{id}` must contain every isomorphism `X → Y` | monomorphism iff isomorphisms are identities |
| §6.2.6 | Cisinski–Nguyen Prop. 3.11; edge `∅ → Δ[0]` | classifying map into the core iff cartesian with the same edges; transport `∅ → Δ[0]` not an equivalence | agrees; CisinskiNguyen line 511 |
| §6.3.1, §6.3.2 (sample 6.3) and its Example | `n = 2`, `X = Δ^{1,2}`, `Y = X ⊔ pt` over 2 | both cocartesian over `Δ[2]`; over `Δ^{0,1}` only degenerate edges; `1 ↦ 1`, `2 ↦ pt` needs an edge `1 → pt`: none | cartesian lifts needed; README has them; see Source issues |
| §6.4.5 | f degenerate on `Δ^{0,1}` | `(f^*E)_{Δ^{0,1}} = E_b × Δ[1]`: cartesian and cocartesian, same edges; only X needs the hypothesis | §6.3.1 applies with `X = f^*E` |
| §6.5.1–§6.5.6 (sample 6.5) | Cisinski–Nguyen 5.1–5.9; `(Δ[n])♯ × X♮ → Y♮` | marked maps are the simplices with cocartesian vertices and invertible edges: the core of the cocartesian functors | agrees; CisinskiNguyen lines 647–770 |
| §6.6.2, §6.7.1, §6.7.2, §6.7.4, §6.7.6 (headline) | Cisinski–Nguyen Thm 6.3, Prop. 7.2, Cor. 7.3, Thm 7.6, Thm 7.10 | diagonal a trivial cofibration; `ho Fun(A, Cat) → coCart(A)` an equivalence; mapping spaces; fully faithful iff directed univalent | agrees; CisinskiNguyen lines 805, 848, 881, 911, 942 |
| §6.9.3 (headline) | `Φ ∘ Ψ`, `Ψ ∘ Φ`; `K = 𝒬`, `K = QC` | `∫_K (Ψ F) = F^*(∫_𝒬 Ψ) ≃ F^*𝒬_•`; `(Φ G)^*𝒬_• ≅ G^*QC_Obj`; both act as the identity on classes | both composites ≅ identity |
| Direction in `𝒬` (line 153; Layer 6 Examples) | `{1} ⊆ Δ[1]`, `{0} ⊆ Δ[1]`, `{n} ⊆ Δ[n]` | first: cocartesian fibration, edge `∅ → Δ[0]`; second: no lift of `0 → 1`; third: left fibration, horns `Λ[m,k]`, `k < m`, constant at n | agrees |
| §7.0.1 (sample 7.0) | `α = id`; Kerodon Cor. 2.4.4.4 | `N^hc` a right adjoint, so `N^hc([1] × E) = Δ[1] × N^hc(E)`; Mathlib `EnrichedNatTrans` exists at the pin | agrees; Kerodon line 10814 |
| §7.1.2, §7.1.3 and Lean `twFun`, `Tw`, `Tw.lamMinus`, `Tw.lamPlus` | `Tw(Δ[1])`; `C = Δ[0] ⊔ Δ[0]`, `D = Δ[1]`; `Tw(BG)` | cospan `(0,0) ≤ (0,1) ≥ (1,1)`: `Λ[2,2]`; 7 maps against 9; action transitive, stabilizer G; Lean position i is `(a − i)ᵒᵖ` | agrees |
| §7.1.9, §7.1.12, §7.1.15 (headline; Lean) | `λ₊ : Tw(Δ[1]) → Δ[1]` | fiber over 1 is `Δ[1]`: cocartesian, not a left fibration, not trivial; Kan hypothesis in §7.1.15 needed | agrees with Prop. 8.1.1.11, Cor. 8.1.1.14, 8.1.2.3 |
| §7.2.7, §7.2.8, §7.2.10 (headline) | the vertices `0, 1 : Δ[0] → Δ[1]` | `[F] ↦ [Fᵒᵖ]` exchanges them; a natural isomorphism `id ≅ σ` would give a self-equivalence of `Δ[1]` exchanging them: none | σ ≇ id; ≅ id on `𝒮` as Prop. 8.6.7.11 (Kerodon line 79664) |
| §7.3.1, §7.3.3 (sample 7.3; headline) | `C = Δ[0]`, `E = Λ[2,2]`; Kerodon Def. 8.6.8.1, Prop. 8.6.8.3, Rem. 8.6.8.7 | `σ(Tr_{Eᵒᵖ}) = σ(Λ[2,0]) ≃ Λ[2,2]`; `F ≅ σ Tr` iff `σ F ≅ Tr`; fiber of `∫^C F` over c is `σ(F c)ᵒᵖ ≃ F(c)` | agrees; definition differs from Kerodon's as the README says |
| §7.3.4, §7.3.5 | fiber of `V^†` over C; right fibration `C_{/X} → C` | `(fiber of V over σ(C))ᵒᵖ ≃ (Cᵒᵖ)ᵒᵖ`; `Eᵒᵖ` has an initial object over c iff E has a final one | agrees with Rem. 8.6.8.8 |
| R01 | every citation of the two sibling Parts | 108 cited sections or layers; 175 of 175 tags found where cited; 8 places stale, one naming a layer that does not exist | finding |
| R02 | the statement of §5.5.7 written out against Mathlib | elaborates at the pin, one `sorry` warning; no carrier of the docstring's list occurs | finding |
| C01, C02 | §6.1.1; the three citing texts | §6.1.1 is "maps with small fibers"; 3 texts of this pull request cite 8 sections of this Part | corrections |

- Earlier findings (the review of 42a5d0f). R01, fourteen `sorry` definitions: repaired ("no definition has a `sorry` body"; `pith`, `Tw`, `Tw.lamMinus`, `Tw.lamPlus` have real bodies, the others are gone and named in the docstring). R02, arrangement on Kerodon's contents: repaired at the level of layers (seven layers by use; the four sentences are gone; second sources at §4.5.7, §4.5.8, §7.3.3); the remaining section-level parallel is under "For the human reviewers". R03, ownership against GeneralizedCohomology §2.11: repaired (Scope and ownership, lines 84–97). C01, C02, C03 repaired; C04 no longer applies (the statements left the Lean file); N01 repaired (no TeX outside code spans); N02 partly (N01 here); N03 repaired.
- Source locators checked against the text: 409 Kerodon locators (kind, number and tag adjacent in the PDF of 25 June 2026), all right; 44 Kerodon statements read for the 15 sampled sections and the headlines; 12 HTT locators with their printed pages (PDF page − 18), all right; HA Prop. 5.2.1.3 on p. 805; 16 Cisinski–Nguyen statements read; 29 Cisinski locators found with the right kind in the author's online text.
- Library declarations checked at the pins: `SSet.LeftFibration`, `SSet.CoCartesianFibration`, `SSet.Quasicategory` are `Prop`-valued; `SSet.op`, `SimplexCategory.rev`, `SSet.horn.primitiveTriangle`, `SSet.stdSimplex.triangle`, `CategoryTheory.EnrichedNatTrans` (`Mathlib/CategoryTheory/Enriched/Basic.lean`), `Pseudofunctor.Grothendieck`, `Pseudofunctor.CoGrothendieck` (`Mathlib/CategoryTheory/Bicategory/Grothendieck.lean`), `Functor.IsFibered` (`Mathlib/CategoryTheory/FiberedCategory/Fibered.lean`), `EnrichedFunctor.IsDwyerKanEquivalence` (`TauCeti/AlgebraicTopology/SimplicialCategory/DwyerKan.lean`). No backticked library name of the README is missing at the pins; neither library has thin 2-simplices, ∞-bicategories or twisted arrows.
- Cross-roadmap citations resolved: the table below; ModelCategoryTheory Part WeakFactorizationSystems §2.1.1, §2.1.2 on main; Part KanQuillen §1.2.1, §2.3.2, Part MonoidalModelCategories §3.1.1, §5.1.4 and EnrichedCategories §1.1.1 at the heads of the open pull requests that add them; GeneralizedCohomology §2.11, units "Marked fibrations and Kan extensions" and "Coherent model diagrams and stable enhancements", on main.
- Dependency check: `depcheck: 30 roadmaps, 140 edges, 0 problem(s)`; no upward or cyclic edge. Nothing outside `TauCetiRoadmap/InfinityCategoryTheory/` and the paragraph of GeneralizedCohomology §2.11 is changed.
- Elaboration: `Suggested.lean` elaborates at the pins with 9 warnings, all `declaration uses sorry`; no `set_option`. One-tactic probe of the 9 admitted statements (`infer_instance`, `rfl`, `simp`, `constructor <;> simp`): none closes. The elaborated types of the 17 declarations were compared with the README; none has lost a binder.
- Description read against the head: the folder is new (4092 lines added); no sentence is contradicted, and the relation to the other open pull request that adds the same folder is stated.
- Downstream use: the universality theorem §4.5.7, 7 clauses: simplicial set C → Mathlib `SSet`; `QC` → §3.1.1 with Part InfinityCategoryFoundations §1.0; `π₀(Fun(C, QC)^≃)` → Tau Ceti `SSet.core`; `∫_C F` → §4.1.1 with §3.3.1; cocartesian fibration → Tau Ceti `SSet.CoCartesianFibration`; essentially small → Part InfinityCategoryFoundations §13.8 (tag 047C); equivalence over C → Part CartesianFibrations §2.3 (tag 0281). In Lean: not statable, named in the docstring (`QC`, `QC_Obj`).
- Downstream use: the classification of cartesian fibrations §7.3.3, 4 clauses: cartesian fibration → Tau Ceti `SSet.CartesianFibration`; `Cᵒᵖ` → Mathlib `SSet.op`; σ → §7.2.6; the bijection → §4.5.7 with §7.2.8. Downstream use: `𝒬 ≃ QC` §6.9.3, 3 clauses: `𝒬`, `q_univ` → §6.2.1; `QC`, V → §3.1.1, §3.3.2; the two equivalences → §6.6.4, §4.5.6. In Lean: not statable, named in the docstring. Statement written out and elaborated: §5.5.7 (R02).

Overlap check: read the Parts InfinityCategoryFoundations, CartesianFibrations and Straightening of this pull request, the Straightening, CartesianFibrations and LimitsAndKanExtensions of the other open pull request that adds this family, and GeneralizedCohomology, EnhancedDerivedSheaves and Equipments on main. Marked straightening and the equivalence with `Fun(S, Cat∞)` natural in the base: owner GeneralizedCohomology §2.11 (BordismFormalGroups F6.5 and EnhancedDerivedSheaves E0.7 point to it), named in Scope and ownership. The folder `Straightening` itself is also added by the other open pull request; the description says that one is rebased on this or closed. Thin 2-simplices and the Duskin nerve: owner Part InfinityCategoryFoundations §4.5; the Lean `IsThin` here is the definition the headlines need. Nothing else shared.

Source independence: 33 passages compared with 4 sources (Kerodon, Cisinski–Nguyen, HTT, Cisinski), none copied; word runs of 9 or more shared with Kerodon cover 1653 of 46,484 words, the longest 26, all statement formulas; largest share Kerodon, 409 of about 490 locators; contents compared with Kerodon §5.4–§5.6, §8.1, §8.6 and Cisinski–Nguyen §1–§8: the layers are the roadmap's own; §1.1–§1.7 and §2.1–§2.2 run parallel to Kerodon §5.4.1–§5.4.9, an order the `*Needs:*` chain §1.3.1 → §1.4.1 → §1.5.3 → §1.5.8 → §1.6.5 → §1.6.6 → §1.7.2 → §2.1.5 → §2.1.6 → §2.2.2 forces.

Research link: The universality theorem (§4.5.7) is Lurie's straightening equivalence on isomorphism classes (HTT, 2009, Thm 3.2.0.1; Kerodon, Thm 5.6.0.2); Layer 6 is the univalence and directed univalence of the universal cocartesian fibration (Cisinski–Nguyen, 2022), after Cisinski (2019), §5.2–§5.3. Rests on the README's locators and on these texts as read.

Supplier citations of the two sibling Parts, one row for each cited section or layer (the first column names the citing sections):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Exact supplier contracts, §1.0, §1.0.6 and 23 more | Part InfinityCategoryFoundations §1.0 | yes | yes | 21 of 21 tags there; “Simplicial categories and the homotopy c” |
| §3.1.4, §3.4, §3.4.1 and 9 more | Part InfinityCategoryFoundations §1.1 | yes | yes | 8 of 8 tags there; “Kan fibrations, covering maps and homoto” |
| §4.5.1, §4.5.2, §5.3.3 | Part InfinityCategoryFoundations §1.2 | yes | yes | 2 of 2 tags there; “Homotopy groups” |
| §7.1.15 | Part InfinityCategoryFoundations §1.3 | yes | yes | 1 of 1 tags there; “Subdivision, Ex^∞ and the fiberwise crit” |
| §4.5.1, §5.3.6 | Part InfinityCategoryFoundations §2.1 | yes | yes | 1 of 1 tags there; “Homotopy pullback squares” |
| §4.5.2 | Part InfinityCategoryFoundations §3.1 | yes | yes | no tag given; “Connectivity” |
| §5.8.2 | Part InfinityCategoryFoundations §3.7 | yes | yes | no tag given; “Truncated Kan complexes” |
| §5.8.2, §5.8.4 | Part InfinityCategoryFoundations §3.9 | yes | yes | 1 of 1 tags there; “Truncated morphisms” |
| §5.5.8 | Part InfinityCategoryFoundations §4.1 | yes | yes | 1 of 1 tags there; “Fibrations in groupoids” |
| §5.5.3, §7.1.1 | Part InfinityCategoryFoundations §4.2 | yes | yes | 1 of 1 tags there; “Covering functors” |
| §5.2.3 | Part InfinityCategoryFoundations §4.4 | yes | yes | 1 of 1 tags there; “Joins of categories” |
| §1.0, §1.0.1, §1.0.2 and 18 more | Part InfinityCategoryFoundations §4.5 | yes | yes | 8 of 8 tags there; “Bicategories and the Duskin nerve” |
| §4.4.2 | Part InfinityCategoryFoundations §5 | yes | no | bare layer number, no section named: R01 |
| §5.8.2 | Part InfinityCategoryFoundations §5.0 | yes | yes | no tag given; “Prerequisites” |
| §7.1.10 | Part InfinityCategoryFoundations §5.1 | yes | yes | 1 of 1 tags there; “Inner fibrations of simplicial sets” |
| §5.5.2 | Part InfinityCategoryFoundations §5.3 | yes | yes | 1 of 1 tags there; “Inner anodyne morphisms” |
| §5.5.4, §5.5.5, §5.5.6 | Part InfinityCategoryFoundations §5.5 | yes | yes | 4 of 4 tags there; “Inner covering maps” |
| §7.1.13 | Part InfinityCategoryFoundations §5.6 | yes | yes | 1 of 1 tags there; “Left and right fibrations of simplicial ” |
| §5.5.3 | Part InfinityCategoryFoundations §5.7 | yes | yes | 3 of 3 tags there; “Left and right covering maps” |
| §5.7.6 | Part InfinityCategoryFoundations §5.9 | yes | yes | 1 of 1 tags there; “Exponentiation for left and right fibrat” |
| §7.1.5, §7.1.6 | Part InfinityCategoryFoundations §5.11 | yes | partly | joins; cited once (§7.1.5) for slices, which are §5.12: R01 |
| §5.2.7 | Part InfinityCategoryFoundations §5.12 | yes | yes | 1 of 1 tags there; “Slices of simplicial sets” |
| §1.7.5, §2.2.3, §5.7.6 and 1 more | Part InfinityCategoryFoundations §5.13 | yes | yes | 1 of 1 tags there; “Slices of ∞-categories” |
| §6.8.3 | Part InfinityCategoryFoundations §6 | yes | no | Layer 6 is the comparison with topological spaces; left and right fibrations are §5.6: R01 |
| Exact supplier contracts, §5.3.6 | Part InfinityCategoryFoundations §6.5 | yes | yes | 1 of 1 tags there; “Comparison of homotopy categories” |
| §1.1.2, §4.4.3, §5.2.10 and 1 more | Part InfinityCategoryFoundations §7.2 | yes | yes | 3 of 3 tags there; “Isomorphisms and lifting properties” |
| §1.2.6, §1.5.7, §4.4.3 and 4 more | Part InfinityCategoryFoundations §7.3 | yes | yes | 3 of 3 tags there; “The core of an ∞-category” |
| §4.4.3, §4.5.6, §5.8.2 and 1 more | Part InfinityCategoryFoundations §7.4 | yes | partly | tag 01DK there; cited once (§7.1.10) for conservativity of left fibrations, which is §7.2.4: R01 |
| §2.1.1, §2.1.4, §4.4.3 and 5 more | Part InfinityCategoryFoundations §7.5 | yes | yes | 3 of 3 tags there; “Exponentiation for isofibrations” |
| §3.1.3, §5.2.9, §7.1.13 | Part InfinityCategoryFoundations §7.6 | yes | yes | 4 of 4 tags there; “Equivalences, categorical equivalences a” |
| §2.2.1, §3.1.2, §7.2.10 | Part InfinityCategoryFoundations §7.12 | yes | yes | 2 of 2 tags there; “Equivalences of ∞-categories and the hom” |
| Exact supplier contracts, §6.8.4 | Part InfinityCategoryFoundations §9.5 | yes | yes | no tag given; “Invariance under categorical equivalence” |
| §6.6.3 | Part InfinityCategoryFoundations §10 | yes | no | bare layer number, no section named: R01 |
| §5.7.1, §5.7.2, §6.5.3 | Part InfinityCategoryFoundations §10.1 | yes | yes | 1 of 1 tags there; “Morphism spaces” |
| §5.7.8 | Part InfinityCategoryFoundations §10.4 | yes | yes | 1 of 1 tags there; “Oriented fiber products” |
| §1.2.6, §1.3.5, §4.1.4 and 1 more | Part InfinityCategoryFoundations §10.5 | yes | yes | 3 of 3 tags there; “Pinched morphism spaces” |
| §7.1.5 | Part InfinityCategoryFoundations §10.6 | yes | yes | 2 of 2 tags there; “Diagrams in slice ∞-categories” |
| §2.2.2, §3.1.2, §3.2.2 and 6 more | Part InfinityCategoryFoundations §10.7 | yes | yes | 5 of 5 tags there; “Morphism spaces in the homotopy coherent” |
| §2.2.2, §3.1.2, §5.7.4 and 1 more | Part InfinityCategoryFoundations §10.8 | yes | yes | 3 of 3 tags there; “Composition of morphisms” |
| §5.8.4 | Part InfinityCategoryFoundations §11.1 | yes | yes | 1 of 1 tags there; “Truncated objects” |
| §5.8.2, §5.8.3 | Part InfinityCategoryFoundations §11.2 | yes | yes | 1 of 1 tags there; “Truncated morphisms” |
| §5.7.6, §5.7.7, §5.7.8 and 2 more | Part InfinityCategoryFoundations §11.3 | yes | yes | 6 of 6 tags there; “Initial and final objects” |
| §5.8.4 | Part InfinityCategoryFoundations §11.4 | yes | yes | 2 of 2 tags there; “Discrete and subterminal objects” |
| §5.8.4 | Part InfinityCategoryFoundations §11.6 | yes | yes | 1 of 1 tags there; “Locally truncated ∞-categories” |
| §6.7.6 | Part InfinityCategoryFoundations §12 | yes | no | bare layer number of the earlier numbering: R01 |
| §5.2.9 | Part InfinityCategoryFoundations §12.1 | yes | yes | 1 of 1 tags there; “Essentially surjective functors” |
| §5.7.1, §5.8.3, §6.7.7 and 1 more | Part InfinityCategoryFoundations §12.3 | yes | yes | 1 of 1 tags there; “Faithful functors” |
| §3.1.6, §5.2.9, §5.2.10 and 3 more | Part InfinityCategoryFoundations §12.4 | yes | yes | 2 of 2 tags there; “Detecting equivalences of ∞-categories” |
| §5.5.5 | Part InfinityCategoryFoundations §12.6 | yes | yes | 1 of 1 tags there; “`n`-categorical fibrations” |
| §5.8.1 | Part InfinityCategoryFoundations §13.3 | yes | yes | 1 of 1 tags there; “Small sets” |
| §3.1.6, §5.8.1, §7.1.2 | Part InfinityCategoryFoundations §13.4 | yes | yes | 2 of 2 tags there; “Small simplicial sets” |
| §3.1.6, §4.3.3, §5.8.1 | Part InfinityCategoryFoundations §13.5 | yes | yes | 4 of 4 tags there; “Essential smallness” |
| §4.3.1, §6.1.1, §7.3 and 1 more | Part InfinityCategoryFoundations §13.8 | yes | yes | 1 of 1 tags there; “Small fibrations” |
| §6.7.6 | Part InfinityCategoryFoundations §14 | no | no | no such layer: R01 |
| Exact supplier contracts | Part InfinityCategoryFoundations Layer 2 | yes | yes | “Homotopy pullback and pushout squares of Kan ” |
| Exact supplier contracts | Part InfinityCategoryFoundations Layer 3 | yes | yes | “Truncation of Kan complexes” |
| Exact supplier contracts | Part InfinityCategoryFoundations Layer 4 | yes | yes | “Ordinary categories and bicategories” |
| Exact supplier contracts | Part InfinityCategoryFoundations Layer 5 | yes | yes | “Inner, left and right fibrations, joins and s” |
| Exact supplier contracts, §6.4.2 | Part InfinityCategoryFoundations Layer 7 | yes | yes | “Isofibrations, equivalences and the Joyal mod” |
| Exact supplier contracts, §6.8.4 | Part InfinityCategoryFoundations Layer 9 | yes | yes | “The covariant and contravariant model structu” |
| Exact supplier contracts | Part InfinityCategoryFoundations Layer 10 | yes | yes | “Morphism spaces” |
| Exact supplier contracts | Part InfinityCategoryFoundations Layer 11 | yes | yes | “Truncated objects and higher homotopy categor” |
| Exact supplier contracts | Part InfinityCategoryFoundations Layer 13 | yes | yes | “Size conditions on ∞-categories” |
| Dependencies | Part CartesianFibrations §1 | yes | yes | no tag given; “Cartesian edges and cartesian fibrations” |
| §1.2, §1.2.1, §1.2.2 and 11 more | Part CartesianFibrations §1.1 | yes | yes | 7 of 7 tags there; “Cartesian edges and their elementary cal” |
| §1.5.3, §1.6.5, §4.4.2 and 3 more | Part CartesianFibrations §1.2 | yes | yes | 2 of 2 tags there; “The morphism-space criterion and transit” |
| §1.2, §1.4.1, §1.4.2 and 4 more | Part CartesianFibrations §1.3 | yes | yes | 5 of 5 tags there; “Locally cartesian edges” |
| §1.5.8, §1.7.5, §3.4.3 and 23 more | Part CartesianFibrations §1.4 | yes | yes | 8 of 8 tags there; “Cartesian fibrations: stability and rela” |
| §4.1.8, §4.3.7, §4.5.1 | Part CartesianFibrations §1.5 | yes | yes | 2 of 2 tags there; “Exponentiation” |
| Dependencies | Part CartesianFibrations §2 | yes | yes | no tag given; “Locally cartesian fibrations and equival” |
| Dependencies, §4.1.2 | Part CartesianFibrations §2.1 | yes | yes | 1 of 1 tags there; “Locally cartesian fibrations and their c” |
| §4.2.2, §4.3.2, §6.4.4 | Part CartesianFibrations §2.2 | yes | yes | 2 of 2 tags there; “Equivalences detected on fibers” |
| §4.1.8, §4.1.9, §4.3.1 and 7 more | Part CartesianFibrations §2.3 | yes | yes | 5 of 5 tags there; “Equivalences of inner fibrations over a ” |
| §1.6.5, §4.1.11, §4.5.1 and 3 more | Part CartesianFibrations §3.1 | yes | yes | 2 of 2 tags there; “Covariant and contravariant transport” |
| §4.1.11, §4.3.8, §4.4.3 and 2 more | Part CartesianFibrations §3.4 | yes | yes | 3 of 3 tags there; “The homotopy transport representation `h” |
| §4.3.5, §6.5.1 | Part CartesianFibrations §4.1 | yes | yes | 2 of 2 tags there; “Weak and strict transport representation” |
| §4.2.1, §4.2.2, §5.1.3 and 1 more | Part CartesianFibrations §4.3 | yes | yes | 5 of 5 tags there; “The weighted nerve and its fibrations” |
| §4.3.5, §5.6.1 | Part CartesianFibrations §4.5 | yes | yes | 1 of 1 tags there; “Classification over `N(C)` by diagrams o” |
| §6.4.1 | Part CartesianFibrations §5.1.4 | yes | yes | no tag given; “Marked simplicial sets” |
| §6.3.1, §6.3.2 | Part CartesianFibrations §5.2 | yes | yes | no tag given; “Marked anodyne extensions and marked fib” |
| §6.7.1 | Part CartesianFibrations §5.2.4 | yes | yes | no tag given; “Marked anodyne extensions and marked fib” |
| §4.4.4, §5.5.2 | Part CartesianFibrations §6.1 | yes | yes | 2 of 2 tags there; “Exponentiability and relative exponentia” |
| Dependencies | Part CartesianFibrations §6.2 | yes | yes | no tag given; “Base change” |
| §6.2.6, §6.3.1, §6.3.2 | Part CartesianFibrations §6.2.2 | yes | yes | no tag given; “Base change” |
| §6.2.6, §6.6.1 | Part CartesianFibrations §6.2.6 | yes | yes | no tag given; “Base change” |
| Dependencies | Part CartesianFibrations §6.3 | yes | yes | no tag given; “Extension properties of cocartesian fibr” |
| §6.2.3, §6.8.2, §6.9.6 | Part CartesianFibrations §6.3.1 | yes | yes | no tag given; “Extension properties of cocartesian fibr” |
| §6.2.4, §7.1.13 | Part CartesianFibrations §6.3.3 | yes | yes | 1 of 1 tags there; “Extension properties of cocartesian fibr” |
| §6.4.2 | Part CartesianFibrations §6.3.4 | yes | yes | 1 of 1 tags there; “Extension properties of cocartesian fibr” |
| §6.4.2 | Part CartesianFibrations §6.3.5 | yes | yes | 1 of 1 tags there; “Extension properties of cocartesian fibr” |
| §6.4.2 | Part CartesianFibrations §6.3.7 | yes | yes | no tag given; “Extension properties of cocartesian fibr” |
| §5.4.1 | Part CartesianFibrations §7.1 | yes | yes | 2 of 2 tags there; “Categories of elements as left covering ” |
| §5.4.2, §5.5.3 | Part CartesianFibrations §7.2 | yes | yes | 2 of 2 tags there; “Classification of left covering maps and” |
| §2.2.2, §2.2.3, §3.3.4 and 8 more | Part CartesianFibrations §7.3 | yes | yes | 8 of 8 tags there; “Parametrized transport and the `hKan`-en” |
| Exact supplier contracts | Part CartesianFibrations Layer 1 | yes | yes | “Cartesian edges and cartesian fibrations” |
| Exact supplier contracts | Part CartesianFibrations Layer 2 | yes | yes | “Locally cartesian fibrations and equivalences” |
| Exact supplier contracts | Part CartesianFibrations Layer 3 | yes | yes | “Covariant transport and fibrations over `Δ[1]” |
| Exact supplier contracts | Part CartesianFibrations Layer 4 | yes | yes | “Cocartesian fibrations over the nerve of a ca” |
| Exact supplier contracts, Dependencies, §6.5.2 and 1 more | Part CartesianFibrations Layer 5 | yes | yes | “Marked simplicial sets and the cocartesian an” |
| Exact supplier contracts, Dependencies | Part CartesianFibrations Layer 6 | yes | yes | “Exponentiability, base change and extension” |
| Exact supplier contracts | Part CartesianFibrations Layer 7 | yes | yes | “Discrete fibrations, parametrized transport, ” |
| §4.4.3 | Part InfinityCategoryFoundations §8.3 | yes | no | §8.3 is categorical pushout squares; the statement used is §7.3.9: R01 |
| Scope and ownership | Part InfinityCategoryFoundations §8.0 | no | no | the Duskin nerve is §4.5: R01 |
| Exact supplier contracts, §5.5.2, Dependencies of Layer 5 | ModelCategoryTheory, Part WeakFactorizationSystems §2.1.1, §2.1.2 | yes | yes | on main; the small object argument |
| Exact supplier contracts, §4.5.1, §4.5.3, §4.5.4, §5.2.10 | ModelCategoryTheory, Part KanQuillen §1.2.1, §2.3.2 | yes | yes | at the head of the open pull request that adds it; fibrations are the Kan fibrations |
| Exact supplier contracts, §5.2.10 | ModelCategoryTheory, Part MonoidalModelCategories §3.1.1, §5.1.4 | yes | yes | at the head of the open pull request that adds it; simplicial model categories, fibrant-cofibrant objects |
| Exact supplier contracts, §7.0, §7.0.1 | EnrichedCategories §1.1.1 | yes | yes | at the head of the open pull request that adds it; `CenterUnitGradedNatTrans` |
| Scope and ownership, Layer 6, Layer 7 | GeneralizedCohomology §2.11 | yes | yes | on main; a boundary, not a supplier |

## Not verifiable

- Nguyen, arXiv:1908.06879, Thm 4.29, Lemma 4.33, Thm 4.45: cited through Part CartesianFibrations §5.2 and §6.2.2 only; not read for this folder.
- The published page numbers of Cisinski's book: the statements were found by number in the text on the author's page; the README cites no page of it.
- Kerodon Rem. 8.6.8.7 and Prop. 8.6.7.12, on which the attribution of §7.3.3 to Kerodon's Prop. 8.6.8.3 rests: read, but their proofs use cartesian conjugates and cocartesian duals (Kerodon §8.6.1–§8.6.6), which no roadmap states; the README says so, and §7.3.3 does not depend on them.

Automatic checks set aside as false positives: the 82 reported uses of `_{` and `^{` all stand inside code spans that run over a line break; the seven "`sorry` in the body of an instance" are instances of `Prop`-valued classes, that is theorems; the signature listing read the anonymous instance of §2.1.4 as a declaration named `for`. The four uses of `lemma` are real (N01).

## Source issues

- **Gap** in Cisinski–Nguyen at Thm 2.9 and Thm 2.11, pp. 10–11: the source says the two restrictions over the edge have the same cartesian and cocartesian edges, while its proof uses them as marked right fibrations; it should be that the restriction is also a cartesian fibration (`X = Δ^{1,2}`, `Y = X ⊔ pt` over `Δ[2]` otherwise contradicts Thm 2.9); affects a stated result.
- **Misprint** in Kerodon at Def. 5.6.6.1 (tag 038A), p. 1284: the source says the comparison map goes from `Fun(F(X), F(Y))` to `Hom_𝒮(X, Y)`; it should be to `Hom_𝒮(F(X), F(Y))`; affects nothing.
- **Misprint** in Kerodon at Def. 8.6.8.1 (tag 019V), p. 2103: the source says "cartesian vibration"; it should be "cartesian fibration"; affects nothing.

## For the human reviewers

- **Licence.** Kerodon (kerodon.net, PDF of 25 June 2026) carries 409 of about 490 locators; it is an online text with stable tags and no printed edition. Its terms of use were not settled here; no passage is copied.
- **Scope of sections.** README §1.1–§1.7 and §2.1–§2.2 treat the subjects of Kerodon §5.4.1–§5.4.9 in the same order; the `*Needs:*` chain forces the order. Whether nine sections with the scope of nine subsections is acceptable is a human's call.
- **Licence.** Layer 6 rests on Cisinski–Nguyen, arXiv:2210.08945, cited as a preprint; the README gives no journal reference.
