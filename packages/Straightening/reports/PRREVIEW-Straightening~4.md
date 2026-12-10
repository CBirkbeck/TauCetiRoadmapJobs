# Review of Straightening (pull request #5273 at 42a5d0f)
Folder: `TauCetiRoadmap/InfinityCategoryTheory/Straightening/`
**Verdict:** needs changes

**Summary.** Changes are needed, for three reasons, none of which is a false theorem: no false mathematical statement was found, and all 415 Kerodon locators carry the right number and tag. `Suggested.lean` gives fourteen definitions the body `sorry` and states almost every headline about them; the README is arranged section for section on Kerodon §5.4–§5.6 and on Cisinski–Nguyen §2–§7, with their titles, and says so; and the classification of cocartesian fibrations by functors to the ∞-category of ∞-categories already has an owner on main that the README does not name. There are four small corrections and three format notes; two questions are left for the human reviewers (which of the two open pull requests carries this folder, and the status of Kerodon as a source).

## R01 (P1) — Fourteen definitions of `Suggested.lean` have the body `sorry`, and every headline of Layers 2 to 5 is stated about them

A theorem about a constant whose value is `sorry` tests nothing: whoever builds the library must replace `QC`, `QCObj`, `transportWitnesses`, `universalCoCartesian`, `Tw` or `opposition` by a construction, and then the statement that was accepted is no longer the statement that is proved. The file is the roadmap's acceptance test, so its statements have to be about objects that exist.

In `Suggested.lean` the body is `sorry` for `duskinNerve` (line 68), `QC` (135), `spaces` (143), `spaces.ι` (146), `QCObj` (149), `QCObj.proj` (152), `transportWitnesses` (205), `universalCoCartesian`, `universalCoCartesianTotal` and `universalCoCartesian.proj` (252–259), `Tw`, `Tw.lamMinus` and `Tw.lamPlus` (297–304) and `opposition` (329); `pith` (117) leaves its closure proof `map _ := sorry` inside a definition. The module docstring says as much ("are stated with `sorry` bodies"). Of the remaining declarations only `IsThin`, `IsInfinityBicategory`, the two instances for ∞-categories and for `SimplicialNerve`, `IsEquivalenceOverBase` and `HasSmallFibers` mention none of them.

The smallest repair has two parts. Give a real body where the definition is short on carriers that exist at the pins: `Tw` is precomposition with `[n] ↦ [n]ᵒᵖ ⋆ [n]` on `SimplexCategory`, with `λ₋`, `λ₊` the two restrictions, and the `map` field of `pith` follows from functoriality of `C.map`; then §1.1.2, §1.5.4, §1.8.4, §5.1.9, §5.1.10, §5.1.12 and §5.1.15 stay as honest statements. For each of the others (the Duskin nerve, `QC` in Kerodon's orientation, `QC_Obj` and `V`, `TW(E/C)`, `𝒬`, `σ`), either write the construction or delete the definition and every statement that mentions it, and name the headline in the docstring's list of statements that cannot be stated at the pins, with the carrier it lacks. The README keeps all of them as targets.

## R02 (P2) — Layers 1 to 3 and 5 reproduce the table of contents of Kerodon §5.4–§5.6, §8.1.1, §8.6.7–§8.6.8, and Layer 4 that of Cisinski–Nguyen §2–§7; the README says that it follows them

A roadmap's layers are what its end theorems need, worked backwards; the selection and arrangement of a text belong to its author. Here the plan is the source's: each section holds the numbered items of one Kerodon subsection, in Kerodon's order, under Kerodon's title, including items that no later target of this roadmap uses.

The README states it four times: "It follows Kerodon §5.4 to §5.6" (Summary, line 6); "In Layers 1 to 3 the section `L.S` mirrors the Kerodon subsection `5.(L+3).S`" (Conventions, line 95); "The order is Kerodon's" (line 318); "The sections follow Kerodon's subsections" (line 1729); the title of the pull request says the same. Against the contents pages of the Kerodon PDF of 25 June 2026 (Kerodon lines 254–280, 368, 422–423) the pairs are: Layer 1 ↔ §5.4, with §1.1–§1.9 ↔ §5.4.1–§5.4.9; Layer 2 ↔ §5.5, with §2.1–§2.5 ↔ §5.5.1–§5.5.5; Layer 3 ↔ §5.6, with §3.1–§3.9 ↔ §5.6.1–§5.6.9; §5.1 ↔ §8.1.1, §5.2 ↔ §8.6.7, §5.3 ↔ §8.6.8. All 25 section titles of §1.1–§1.9, §2.1–§2.5, §3.1–§3.9, §5.1 and §5.2 are Kerodon's, letter for letter up to capitals ("Definitions", "Digression: slicing and the homotopy coherent nerve", "Application: extending cocartesian fibrations", "Proof of the universality theorem"), and the layer titles "∞-bicategories", "The ∞-category QC", "Classification of cocartesian fibrations" are those of §5.4, §5.5, §5.6. For Layer 4: §4.1 ↔ §2, §4.3 ↔ §3, §4.4 ↔ §4, §4.5 ↔ §5, §4.6 ↔ §6, §4.7 ↔ §7 of Cisinski–Nguyen, with the same six titles (CisinskiNguyen lines 13–18).

Part of the order is forced and is no objection: the `*Needs:*` lines give the chain §1.4.1 → §1.5.3 → §1.5.4, §1.5.8 → §1.6.5 → §1.6.6 → §1.7.2 → §1.8.5 → §1.8.6 → §1.9.2, then §2.4.1 and §2.5.3–§2.5.7, then §3.2 → §3.5 → §3.8 → §3.9. The scope of the sections is not forced. §2.1, §2.2 and §2.5.1–§2.5.2 (the coslice comparison, `𝒮_*`, `QC_*`) are not needed by `QC_Obj`, `V` or the universality theorem: §2.5.3–§2.5.7 cite Layer 1 and §2.4 only. §2.2.7, §2.3.5, §2.3.9 and §3.3.3 are cited by no other target, and §2.3.8–§2.3.10 only by one another. §3.6 and §3.9.14 split one subject (corepresentable functors) because the source states it before it proves the theorem it rests on.

The repair: delete the four sentences and the "(Layer k; Kerodon §…)" labels of the Summary, keeping every locator at its claim; give the sections titles that name their mathematics; and regroup by use. One arrangement that respects the forced chain: (i) ∞-bicategories, their slices and the pith (§1.0–§1.7); (ii) homotopy coherent nerves of categories enriched in ∞-categories (§1.8, §1.9); (iii) `QC`, `𝐐𝐂` and the universal fibration `V` (§2.0, §2.3.1–§2.3.4, §2.4, §2.5.3–§2.5.7); (iv) elements and transport representations up to the universality theorem (§3.2, §3.4, §3.5, §3.8, §3.9.1–§3.9.9); (v) its consequences, each with what it alone needs: Grothendieck's theorem and rectification with §3.1 and §3.3, corepresentable functors (§3.6 with §3.9.14), pointed objects and the coslice comparison (§2.1, §2.2, §2.5.1–§2.5.2, §3.2.5–§3.2.6), sizes and truncations in `QC` (§2.3.5–§2.3.10); then `𝒬` and the cartesian case. For the end theorems cite beside Kerodon the texts that prove them independently: HTT, Thm 3.2.0.1, p. 169 and Thm 2.2.1.2, p. 74 (the classification of cocartesian and of right fibrations through the straightening equivalences), and Cisinski–Nguyen, Cor. 6.7 and Thm 8.13 (already the source of Layer 4), at §3.9.7, §3.9.8 and §5.3.3.

## R03 (P2) — The classification of cocartesian fibrations over `S` by functors `S → Cat∞`, and of right fibrations by `Sᵒᵖ → Spaces`, is owned on main by GeneralizedCohomology §2.11, which the README does not name

An implementer reading both roadmaps finds the same theorem planned twice, by two routes and for two models of the ∞-category of ∞-categories, with nothing saying which one a consumer should cite. A roadmap on main is earlier than an open one, so the open one cites it or says how its statement differs.

`TauCetiRoadmap/GeneralizedCohomology/README.md`, §2.11, unit "Marked fibrations and Kan extensions" (line 1439) plans the cocartesian model structure over `S` and "the straightening/unstraightening adjunction" (lines 1471–1473) as a Quillen equivalence; the unit "Coherent model diagrams and stable enhancements" plans "its identification with Fun(S,Cat∞), natural under pullback", and "identifying right fibrations with Fun(S^op,Spaces)" (lines 1580–1584). BordismFormalGroups F6.5 and EnhancedDerivedSheaves E0.7 on main consume exactly these. Here §3.9.7, §3.9.8, §5.3.3 and §5.3.5 state the same classification on isomorphism classes, and Scope and ownership (lines 57–87) names only this family, ModelCategoryTheory and the libraries; it hands the equivalence `Fun(A, QC) ≃ coCart(A)` to a Part LimitsAndKanExtensions that is not in this pull request. The earlier review raised the same point about the earlier text of this folder; it is not repaired.

The repair is a paragraph in Scope and ownership: GeneralizedCohomology §2.11, "Marked fibrations and Kan extensions" and "Coherent model diagrams and stable enhancements", owns marked straightening as a Quillen equivalence and the resulting equivalence with `Fun(S, Cat∞)`; this roadmap owns Kerodon's model `QC = N^hc(QCat)` with the explicit fibration `V : QC_Obj → QC`, the classification on isomorphism classes proved without marked straightening, and `𝒬` with univalence; say in one clause how the two models are compared (§2.0.1 gives `QC ≅ SSet.catInfty` through `C ↦ Cᵒᵖ`), and cite §2.11 wherever the equivalence of ∞-categories natural in the base is meant.

## C01 — Four Parts named as owners and consumers exist nowhere

The README gives statements to "Part YonedaEmbedding §3.3" (line 2585), "§6.7" (line 3564) and "§6.8" (line 3600), and to "Part LimitsAndKanExtensions Layer 8" (lines 80, 2640, 3259), and lists Parts AdjunctionsAndLocalizations and AccessibleAndPresentable as consumers (lines 3724–3731). No roadmap YonedaEmbedding or AccessibleAndPresentable is on main or in an open pull request; the family index says that members 4 to 7 are not part of this pull request; and the LimitsAndKanExtensions of the other open pull request has a Layer 8 on colimits in functor ∞-categories, not on `Fun(A, QC) ≃ coCart(A)`. A reader who follows these numbers finds nothing.

Say instead that these statements are outside this roadmap and planned, without section numbers, and say what is then owned by nobody: the agreement of §5.3.1 with Kerodon's definition through cartesian conjugates (Kerodon, Rem. 8.6.8.7, tag 05WK), on which the attribution of §5.3.3 to Kerodon's Prop. 8.6.8.3 rests, and the functor `Cᵒᵖ × C → 𝒮` of morphism spaces. None of them stands in a `*Needs:*` line, so no target is blocked.

## C02 — The description does not say how this pull request stands to the other open pull request that adds the same folder

"This work builds on the InfinityCategoryTheory roadmap family of #2270" leaves out what a reader must know: #2270 adds `TauCetiRoadmap/InfinityCategoryTheory/Straightening/` too, with another text (marked straightening after HTT, five layers), and the two heads conflict in all seven files of the family they share. State which is meant to merge: for instance "This replaces the Parts InfinityCategoryFoundations, CartesianFibrations and Straightening of #2270; that pull request is rebased on this one, or closed, before either merges."

## C03 — `duskinNerve_quasicategory_iff` is another Part's target

Duskin's theorem is §8.0.6 of Part InfinityCategoryFoundations, and the docstring says so ("stated here as the form of the supplier contract"). As a statement of this file it asks the implementer of this roadmap for nothing. State it in that Part's `Suggested.lean`, where the Duskin nerve is planned, and cite the section here.

## C04 — The Lean forms of §3.9.7, §3.9.8 and §5.3.3 are narrower than the README's, and the README does not say so

The README proves existence of transport representations for every essentially small cocartesian fibration over a base "in an arbitrary universe at least `u + 1`"; `exists_isCovariantTransportRepresentation`, its two analogues and `exists_isPullback_universalCoCartesian` assume `HasSmallFibers` and a base in `SSet.{u + 1}`. The docstring records it; §3.9.7 does not, so the prose statement cannot be matched to its formal one. Essential smallness of a map can be written from Tau Ceti's `IsCategoricalEquivalence` in a few lines; either state the hypothesis of §3.9.7, or add to §3.9.7 the sentence that the Lean form is the case of small fibers, which §4.9.1 shows to lose nothing up to equivalence.

## N01 — TeX subscripts outside code spans

About 218 places in Layer 1 and in the Conventions write `_{…}` or `^{…}` in running text (`f_{ij}`, `C_{/f}`, `Hom^L_C`, `x_{m−1}`; lines 348–350, 426, 578, 592 and after). Layers 2 to 5 put the same expressions in code spans; do the same in Layer 1.

## N02 — Twelve Lean names are absent from the README, and the layer comments carry no titles

`duskinNerve`, `IsThin`, `IsInfinityBicategory`, `QCObj`, `HasSmallFibers`, `transportWitnesses`, `universalCoCartesian`, `Tw.lamMinus`, `Tw.lamPlus`, `IsCovariantTransportRepresentation`, `IsContravariantTransportRepresentation` and `IsEquivalenceOverBase` occur nowhere in the README, so a target cannot be matched to its declaration; name each at its target. The comments `/-! ## Layer 1 -/` to `/-! ## Layer 5 -/` would carry the layers' titles.

## N03 — Two reference entries

The HTT entry lists "Cor. 3.3.1.2, p. 205", which no statement cites; the HA entry gives Prop. 5.2.1.3 without a page, while every HTT locator has one.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| Convention, `N^hc` orientation (line 104; §2.0) | 2-simplices of `N^hc(𝐐𝐂𝐚𝐭)` with `d₂ = 0`, `d₀ = id`, `d₁ = 1`, and with 0, 1 exchanged | edges of `Fun(Δ[0], Δ[1]) = Δ[1]` from 0 to 1: one; from 1 to 0: none | agrees |
| §2.5.6 witness (sample 2.5) | lifts of the edge `0 : Δ[0] → Δ[1]` to `QC_Obj` from `(Δ[0], pt)` | pairs `(0, α : 0 → d)` in `Δ[1]`: `d = 0` and `d = 1`, two | agrees |
| §1.2.1, §1.2.6 (sample 1.2) | D an ∞-category; Kerodon Def. 5.4.2.1, Prop. 5.4.2.10 | all 2-simplices thin, so (a) is the inner horn condition; source has (1), (2); (3) follows as the targets are Kan | agrees; Kerodon lines 44618 ff. |
| §1.5.1, §1.5.2, §1.5.8 (sample 1.5; headline §1.5.4) | C an ∞-category; `N^D(B)`; Kerodon Def. 5.4.5.7, Prop. 5.4.5.14 | Pith = C; faces `{012}`, `{123}` given, `{013}` iff `{023}`: same four faces in source; (1), (2) same | agrees |
| §1.6.1, §1.6.3, §1.6.4 | nerve of a category with W the identities; 3-simplex `f, g, f` | identities are closed under 2-of-3 and miss isomorphisms; `{0<2}`, `{1<3}` degenerate force `f ∈ W`; hypotheses `{013},{024},{123},{234}`, conclusion `{034}` | agrees with Def. 5.4.6.1, 5.4.6.8 |
| §1.7.1, §1.7.2 (sample 1.7) | D an ∞-category; C, D both ∞-categories | every map a functor; criterion needs one thin filler per composable pair with thin image | agrees with Def. 5.4.7.1, Prop. 5.4.7.9 |
| §1.8.4, §1.8.6 (headline) | `𝐐𝐂𝐚𝐭`, 2-simplex `(0, id, 1, μ)` | μ the nondegenerate edge of `Δ[1]`, not an isomorphism: not thin; hypothesis "Hom are ∞-categories" as in Thm 5.4.8.1 | agrees |
| §2.1.9 (headline) | hypotheses against Kerodon Thm 5.5.1.21 | locally Kan; precomposition with every `f : X → Y` a Kan fibration; conclusion for `c'` | agrees; dual added by opposites |
| §2.2.3, §2.2.6 (sample 2.2) | `Kan`, object `Δ[0]`; `B G` | `Hom_Kan(Δ[0], X) = X`; `Fun_*(BG, BH)` discrete on homomorphisms | agrees with Prop. 5.5.2.6, 5.5.2.13 |
| §2.3.7, §2.3.10 and its Examples | `B G`, G nontrivial; two parallel arrows | `BG`: locally 0-truncated, core 1-truncated, so 1-truncated and not discrete; parallel arrows: Hom has 2 points, core discrete: discrete, not locally (−1)-truncated | both converses fail, as claimed |
| §2.4.1–§2.4.3 (sample 2.4) | Kerodon Constr. 5.5.4.1, Rem. 5.5.4.5, 5.5.4.8 | `Hom = Fun(C, D)`; θ an equivalence, not an isomorphism; `C ↦ hC` simplicial to `Cat_Δ` | agrees |
| §2.5.4, §2.5.7 (sample 2.5; headline) | Kerodon Prop. 5.5.5.11, 5.5.5.14 | four clauses in both; `hTr` inverse to `hQCat ≅ hQC` | agrees |
| §3.1.8 (sample 3.1) | `(f, u)` with `u` invertible; Mathlib `mapComp` direction | `u : F(f)(X) → Y` iso iff cocartesian, as Prop. 5.6.1.16; `μ_{g,f}` inverse of `mapComp` | agrees |
| §3.2.2, §3.2.10 (sample 3.2) | C = Δ[0]; F ≅ F′ | `∫` is the fiber of V, equivalent to F(c); equivalent fibrations | agrees with Prop. 5.6.2.2, 5.6.2.21 |
| §3.3.1, §3.3.2, §3.3.5 (sample 3.3) | Kerodon Prop. 5.6.3.1, 5.6.3.2, Cor. 5.6.3.5 | T identity on objects, `(f, u) ↦ (f, [u])`; iso on homotopy categories; inner covering | agrees |
| §3.5.1, §3.9.4, §3.9.7 (sample 3.5; headline) | C = ∅; C = Δ[0]; C = Δ[1] | `TW = Δ[0]`; classes of small ∞-categories on both sides; classes of functors against fibrations over `Δ[1]` | agrees with Def. 5.6.5.1, Thm 5.6.5.12, Thm 5.6.0.2 |
| §3.7 (sample 3.7) | five bullets against Prop. 5.6.7.2, Cor. 5.6.7.3, 5.6.7.5–5.6.7.8 | hypotheses "categorical equivalence and monomorphism", "κ uncountable regular, C essentially κ-small" present | agrees; cited to Part CartesianFibrations §4.7.1–§4.7.6, which exist |
| §4.1.2 and its Example (headline §4.4.5) | n = 2, `X = Δ^{1,2}`, `Y = X ⊔ pt` over 2 | both cocartesian over `Δ[2]`; over `Λ[2,0]` X is two points; `1 ↦ 1`, `2 ↦ pt` needs an edge `1 → pt`: none | the lift hypothesis is needed; see Source issues |
| §4.3.1–§4.3.3, §4.3.6 (headline) | edge `{1} ⊆ Δ[1]`; `{0} ⊆ Δ[1]` | first is a cocartesian fibration (no lift needed), edge `∅ → Δ[0]`; second has no lift of `0 → 1` | agrees with Def. 3.3, Prop. 3.5, Thm 3.8, Prop. 3.11 |
| §4.4.2, §4.4.5 (sample 4.4) | Cisinski–Nguyen Prop. 4.4, 4.7, Thm 4.8 | Joyal fibration; bifibration with the two degenerate-edge conditions; README applies §4.1.2 to `f^*E` only | agrees; one-sided form needed |
| §4.6.1, §4.6.2 (sample 4.6; headline) | Prop. 6.2, Thm 6.3 | t trivial fibration; diagonal a section of t, a monomorphism and Joyal equivalence | agrees |
| §4.9.3 (headline; Lean) | `Φ ∘ Ψ` and `Ψ ∘ Φ` | `(Φ∘Ψ)^*𝒬_• = Ψ^*QC_Obj ≃ 𝒬_•`, so ≅ id by §4.6.4; `∫(Ψ∘Φ) ≃ Φ^*𝒬_• ≅ QC_Obj`, so ≅ id by §3.9.6; Lean square `t ≫ proj = V ≫ Φ` | agrees |
| §5.0.1 (sample 5.0) | α = id; Kerodon Cor. 2.4.4.4, Thm 4.4.4.4 | `N^hc` a right adjoint, so `N^hc([1] × E) = Δ[1] × N^hc(E)`; pointwise isomorphisms give an isomorphism | agrees |
| §5.1.2, §5.1.6 and Examples | `Tw(Δ[1])`; `C = Δ[0] ⊔ Δ[0]`, `D = Δ[1]`; `Tw(BG)` | poset `(0,0) ≤ (0,1) ≥ (1,1)`: `Λ[2,2]`; 7 monotone maps (4 + 3) against 3² = 9; action of `Gᵒᵖ × G` transitive with stabilizer G | agrees; `d_i = d_{n−i} d_{n+1+i}` checked on positions |
| §5.1.9, §5.1.15 (headline) | `λ₊ : Tw(Δ[1]) → Δ[1]` | fiber over 1 is `Δ[1]`: not a left fibration, not trivial; Kan hypothesis needed | agrees with Prop. 8.1.1.11, Cor. 8.1.2.3 |
| §5.2.6–§5.2.10 (sample 5.2; headline) | functors `0, 1 : Δ[0] → Δ[1]` | `[F] ↦ [Fᵒᵖ]` exchanges them; the only self-equivalence of `Δ[1]` is the identity: σ ≇ id | agrees with Constr. 8.6.7.6, Prop. 8.6.7.7, 8.6.7.9, 8.6.7.11 |
| §5.3.1, §5.3.3 (headline; Lean) | C = Δ[0], `E = Λ[2,2]` | value E, not `Eᵒᵖ = Λ[2,0]`; `F` contravariant iff `σ ∘ F ≅ Tr_{Eᵒᵖ/Cᵒᵖ}`, as Rem. 8.6.8.7; Lean `F ≫ opposition` | agrees |
| R01 | one-tactic probe of the 13 theorems | `first \| rfl \| simp \| infer_instance` closes none; 14 data bodies are `sorry` | finding |
| R02 | titles and numbers against two contents pages | 25 of 25 titles and 6 of 6 titles equal; shared runs of ≥ 9 words: 75, in all 778 of 34,913 words, longest 18, all statement formulas | finding (arrangement), no copied passage |
| R03 | main's owner of straightening | GeneralizedCohomology §2.11 lines 1439, 1471–1473, 1580–1584; Scope lines 57–87 name no roadmap outside the family | finding |

- Earlier findings (the review of the former text of this folder): R01 repaired (the file elaborates at the pins); R02 not repaired (R03 above); R03 repaired (55 Tau Ceti names of the supplier contract found at the pin); R04 repaired (all 14 imports resolve); R05, R06, R07, R09 concern passages that the new text no longer has, and its citations resolve; R08 partly (the narrative sentence is gone; names and titles are N02).
- Source locators checked against the text: 415 Kerodon locators (kind, number and tag) against the PDF of 25 June 2026, 415 with the right kind and number, 414 with the tag adjacent and the last (Rem. 8.1.0.3, tag 03JC) by reading; statements read for the 15 sampled sections (38 Kerodon statements); 14 Cisinski–Nguyen statements; 11 HTT locators with their printed pages (5, 18, 22, 56, 74, 130, 139, 140, 143, 204, 549), all right.
- Library declarations opened at the pins: 55 Tau Ceti names and 7 Mathlib names of the supplier contracts, all present, among them `SSet.Quasicategory.hornFilling_zero` (`TauCeti/AlgebraicTopology/Quasicategory/OuterHorn/Basic.lean`), `SSet.existsUnique_horn_extension_of_isCoskeletal` (`TauCeti/AlgebraicTopology/SimplicialSet/Coskeletal.lean`), `SSet.horn.primitiveTriangle` (`Mathlib/AlgebraicTopology/SimplicialSet/Horn.lean`), `SSet.stdSimplex.triangle`. No twisted arrow construction, Duskin nerve, ∞-bicategory or transport representation exists in either library.
- Cross-roadmap citations resolved: 75 sections of the two sibling Parts with 181 tags (table below; a looser reading of the text gives 99 sections and 458 tags, no miss); ModelCategoryTheory Part WeakFactorizationSystems §2.1.1, §2.1.2 on main; Part KanQuillen §1.2.1, §2.3.2, Part MonoidalModelCategories §3.1.1, §5.1.4, Part CylinderModelStructures and EnrichedCategories §1.1.1 at the heads of the open pull requests that add them.
- Dependency check: `depcheck: 31 roadmaps, 141 edges, 0 problem(s)`; no upward or cyclic edge.
- Elaboration: `Suggested.lean` elaborates at the pins with 41 warnings, all `declaration uses sorry`; no `set_option`, no `lemma`; the elaborated types of the 38 declarations were compared with the README (differences: C04), and none has lost a binder.
- Description read against the head: the folder is new (4107 lines added, nothing outside `TauCetiRoadmap/InfinityCategoryTheory/`); no sentence is contradicted; what it leaves out is C02.
- Downstream use: the universality theorem §3.9.7, 7 clauses: simplicial set C → Mathlib `SSet`; `QC` → §2.3.1 with Part InfinityCategoryFoundations §1.0; `Fun(C, QC)^≃` and `π₀` → Tau Ceti internal hom and `SSet.core`; `∫_C F` → §3.2.1 with §2.5.3; cocartesian fibration → Tau Ceti `SSet.CoCartesianFibration`; essentially small → Part InfinityCategoryFoundations §15.8; equivalence over C → Part CartesianFibrations §1.7.1. In Lean: stated over `sorry` carriers (R01).
- Downstream use: the classification of cartesian fibrations §5.3.3, 4 clauses: cartesian fibration → Tau Ceti `SSet.CartesianFibration`; `Cᵒᵖ` → Mathlib `SSet.op`; σ → §5.2.6; the bijection → §3.9.7 with §5.2.8. Downstream use: `𝒬 ≃ QC` §4.9.3, 3 clauses: `𝒬`, `q_univ` → §4.3.1; `QC`, V → §2.3.1, §2.5.4; the two equivalences → §4.6.4, §3.9.6.

Supplier citations of the two sibling Parts, one row for each cited section (the first column names the citing sections):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Exact supplier contracts, §1.0, §1.0.6 and 24 more | Part InfinityCategoryFoundations §1.0 | yes | yes | 21 of 21 tags there; “Prerequisites” |
| §2.1.10, §2.2, §2.2.1 and 10 more | Part InfinityCategoryFoundations §1.1 | yes | yes | 8 of 8 tags there; “The homotopy theory of Kan complex” |
| §2.2.4, §3.9.1, §3.9.2 | Part InfinityCategoryFoundations §1.2 | yes | yes | 2 of 2 tags there; “Homotopy groups” |
| §5.1.15 | Part InfinityCategoryFoundations §1.3 | yes | yes | 1 of 1 tags there; “The Ex^∞ functor” |
| Exact supplier contracts | Part InfinityCategoryFoundations Layer 2 | yes | yes | no tag given; “Homotopy pullback and homotopy pus” |
| §2.1.8, §2.2.7, §3.9.1 | Part InfinityCategoryFoundations §2.1 | yes | yes | 1 of 1 tags there; “Homotopy pullback squares” |
| §3.9.2 | Part InfinityCategoryFoundations §3.1 | yes | yes | no tag given; “Connectivity” |
| §2.3.8 | Part InfinityCategoryFoundations §3.7 | yes | yes | no tag given; “Truncated Kan complexes” |
| §2.3.8, §2.3.10 | Part InfinityCategoryFoundations §3.9 | yes | yes | 1 of 1 tags there; “Truncated morphisms” |
| §2.2.7 | Part InfinityCategoryFoundations §4.5 | yes | yes | 1 of 1 tags there; “Comparison of homotopy categories” |
| Exact supplier contracts | Part InfinityCategoryFoundations Layer 5 | yes | yes | no tag given; “Inner fibrations” |
| §2.3.8 | Part InfinityCategoryFoundations §5.0 | yes | yes | no tag given; “Prerequisites” |
| §5.1.8, §5.1.10 | Part InfinityCategoryFoundations §5.1 | yes | yes | 1 of 1 tags there; “Inner fibrations of simplicial set” |
| §3.3.2, §5.1.8 | Part InfinityCategoryFoundations §5.3 | yes | yes | 1 of 1 tags there; “Inner anodyne morphisms” |
| §3.3.4, §3.3.5, §3.9.11 and 1 more | Part InfinityCategoryFoundations §5.5 | yes | yes | 4 of 4 tags there; “Inner covering maps” |
| §5.1.13 | Part InfinityCategoryFoundations §6.1 | yes | yes | 1 of 1 tags there; “Left and right fibrations of simpl” |
| §3.9.13 | Part InfinityCategoryFoundations §6.2 | yes | yes | 1 of 1 tags there; “Fibrations in groupoids” |
| §3.2.5, §3.3.3, §5.1.1 | Part InfinityCategoryFoundations §6.3 | yes | yes | 4 of 4 tags there; “Left and right covering maps” |
| §3.6.6 | Part InfinityCategoryFoundations §6.5 | yes | yes | 1 of 1 tags there; “Exponentiation for left and right ” |
| §2.1.3 | Part InfinityCategoryFoundations §7.2 | yes | yes | 1 of 1 tags there; “Joins of categories” |
| §5.1.5, §5.1.6 | Part InfinityCategoryFoundations §7.3 | yes | yes | no tag given; “Joins of simplicial sets” |
| §2.1.7 | Part InfinityCategoryFoundations §7.5 | yes | yes | 1 of 1 tags there; “Slices of simplicial sets” |
| §1.3.1, §1.3.3, §1.3.6 and 8 more | Part InfinityCategoryFoundations §7.6 | yes | yes | 3 of 3 tags there; “Slices of ∞-categories” |
| Exact supplier contracts, §1.0, §1.0.1 and 19 more | Part InfinityCategoryFoundations §8.0 | yes | yes | 8 of 8 tags there; “Prerequisites” |
| §1.1.2, §2.1.10, §3.8.3 and 2 more | Part InfinityCategoryFoundations §8.2 | yes | yes | 3 of 3 tags there; “Isomorphisms and lifting propertie” |
| §1.2.6, §1.5.7, §2.1.8 and 4 more | Part InfinityCategoryFoundations §8.3 | yes | yes | 3 of 3 tags there; “The core of an ∞-category” |
| §2.3.8, §3.8.3, §3.9.6 and 2 more | Part InfinityCategoryFoundations §8.4 | yes | yes | 1 of 1 tags there; “Natural isomorphisms” |
| §1.8.1, §1.8.4, §2.3.8 and 5 more | Part InfinityCategoryFoundations §8.5 | yes | yes | 3 of 3 tags there; “Exponentiation for isofibrations” |
| Exact supplier contracts, §2.3.8, §4.4.2 | Part InfinityCategoryFoundations Layer 9 | yes | yes | no tag given; “The Joyal model structure” |
| §1.9.1, §2.1.9, §2.3.2 and 3 more | Part InfinityCategoryFoundations §10.1 | yes | yes | 3 of 3 tags there; “Equivalences of ∞-categories” |
| §4.6.1 | Part InfinityCategoryFoundations §10.5 | yes | yes | no tag given; “Categorical pushout squares” |
| §3.8.4, §5.1.13 | Part InfinityCategoryFoundations §10.6 | yes | yes | 3 of 3 tags there; “Isofibrations of simplicial sets” |
| §4.8.4 | Part InfinityCategoryFoundations Layer 11 | yes | yes | no tag given; “The covariant and contravariant mo” |
| §4.8.4 | Part InfinityCategoryFoundations §11.5 | yes | yes | no tag given; “Invariance under categorical equiv” |
| §2.3.8, §3.6.1, §3.6.2 and 1 more | Part InfinityCategoryFoundations §12.1 | yes | yes | 1 of 1 tags there; “Morphism spaces” |
| §3.6.8, §4.4.4 | Part InfinityCategoryFoundations §12.4 | yes | yes | 1 of 1 tags there; “Oriented fiber products” |
| §1.2.6, §1.3.5, §2.1.8 and 3 more | Part InfinityCategoryFoundations §12.5 | yes | yes | 3 of 3 tags there; “Pinched morphism spaces” |
| §5.1.5 | Part InfinityCategoryFoundations §12.6 | yes | yes | 2 of 2 tags there; “Digression: diagrams in slice ∞-ca” |
| §1.9.2, §2.1.8, §2.2.2 and 7 more | Part InfinityCategoryFoundations §12.7 | yes | yes | 5 of 5 tags there; “Morphism spaces in the homotopy co” |
| §1.9.2, §2.3.2, §3.2.11 and 2 more | Part InfinityCategoryFoundations §12.8 | yes | yes | 2 of 2 tags there; “Composition of morphisms” |
| §2.3.10 | Part InfinityCategoryFoundations §13.1 | yes | yes | 1 of 1 tags there; “Truncated objects” |
| §2.3.8, §2.3.9 | Part InfinityCategoryFoundations §13.2 | yes | yes | 1 of 1 tags there; “Truncated morphisms” |
| §3.6.6, §3.6.7, §3.6.8 and 3 more | Part InfinityCategoryFoundations §13.3 | yes | yes | 6 of 6 tags there; “Initial and final objects” |
| §2.3.10 | Part InfinityCategoryFoundations §13.4 | yes | yes | 2 of 2 tags there; “Discrete and subterminal objects” |
| §2.3.10 | Part InfinityCategoryFoundations §13.6 | yes | yes | 1 of 1 tags there; “Locally truncated ∞-categories” |
| §2.1.9 | Part InfinityCategoryFoundations §14.1 | yes | yes | 1 of 1 tags there; “Essentially surjective functors” |
| §2.1.8, §2.3.9, §3.6.1 and 2 more | Part InfinityCategoryFoundations §14.3 | yes | yes | 1 of 1 tags there; “Faithful functors” |
| §2.1.9, §2.1.10, §2.2.6 and 4 more | Part InfinityCategoryFoundations §14.4 | yes | yes | 3 of 3 tags there; “Detecting equivalences of ∞-catego” |
| §3.3.5 | Part InfinityCategoryFoundations §14.6 | yes | yes | 1 of 1 tags there; “Digression: `n`-categorical fibrat” |
| §2.3.7 | Part InfinityCategoryFoundations §15.3 | yes | yes | 1 of 1 tags there; “Small sets” |
| §2.3.6, §2.3.7, §5.1.2 | Part InfinityCategoryFoundations §15.4 | yes | yes | 2 of 2 tags there; “Small simplicial sets” |
| §2.3.6, §2.3.7, §3.5.4 | Part InfinityCategoryFoundations §15.5 | yes | yes | 4 of 4 tags there; “Essential smallness” |
| Layer 2: The ∞-category QC, §2.3.7, §3.9.14 | Part InfinityCategoryFoundations §15.7 | yes | yes | no tag given; “Local smallness” |
| Layer 3: Classification of c, §3.5.1, §4.1.1 and 2 more | Part InfinityCategoryFoundations §15.8 | yes | yes | 1 of 1 tags there; “Small fibrations” |
| Exact supplier contracts, §3.9.14 | Part CartesianFibrations Layer 1 | yes | yes | no tag given; “Cartesian fibrations” |
| §1.2, §1.2.1, §1.2.2 and 13 more | Part CartesianFibrations §1.1 | yes | yes | 7 of 7 tags there; “Cartesian edges of simplicial sets” |
| §1.5.3, §1.6.5, §3.8.2 and 3 more | Part CartesianFibrations §1.2 | yes | yes | 2 of 2 tags there; “Cartesian morphisms of ∞-categorie” |
| §1.2, §1.4.1, §1.4.2 and 4 more | Part CartesianFibrations §1.3 | yes | yes | 5 of 5 tags there (01T5 belongs to the §1.1 named beside it, where it is found); “Locally cartesian edges” |
| §1.5.8, §1.7.5, §2.5.5 and 24 more | Part CartesianFibrations §1.4 | yes | yes | 8 of 8 tags there; “Cartesian fibrations” |
| Layer 3: Classification of c, §3.2.2, §3.3.5 | Part CartesianFibrations §1.5 | yes | yes | 2 of 2 tags there; “Locally cartesian fibrations” |
| §3.4.2, §3.5.2, §4.4.4 | Part CartesianFibrations §1.6 | yes | yes | 2 of 2 tags there; “Fiberwise equivalence” |
| §3.2.9, §3.2.10, §3.5.1 and 9 more | Part CartesianFibrations §1.7 | yes | yes | 6 of 6 tags there; “Equivalence of inner fibrations” |
| Exact supplier contracts | Part CartesianFibrations Layer 2 | yes | yes | no tag given; “Covariant transport” |
| §3.2.9, §3.5.8, §3.9.1 | Part CartesianFibrations §2.1 | yes | yes | 2 of 2 tags there; “Exponentiation for cartesian fibra” |
| §1.6.5, §3.1.10, §3.2.12 and 3 more | Part CartesianFibrations §2.2 | yes | yes | 2 of 2 tags there; “Covariant transport functors” |
| §3.2.12, §3.5.3, §3.5.9 and 2 more | Part CartesianFibrations §2.5 | yes | yes | 3 of 3 tags there; “The homotopy transport representat” |
| §3.2.5, §3.3.3 | Part CartesianFibrations §2.6 | yes | yes | 3 of 3 tags there; “Elements of set-valued functors” |
| §3.3.3, §3.5.3 | Part CartesianFibrations §2.7 | yes | yes | 2 of 2 tags there; “Covering space theory” |
| §1.9.2, §1.9.3, §2.2.3 and 8 more | Part CartesianFibrations §2.8 | yes | yes | 8 of 8 tags there; “Parametrized covariant transport” |
| §3.5.6, §4.5.1 | Part CartesianFibrations §3.1 | yes | yes | 1 of 1 tags there; “The strict transport representatio” |
| §3.1.3, §3.4, §3.4.1 and 2 more | Part CartesianFibrations §3.3 | yes | yes | 5 of 5 tags there; “The weighted nerve” |
| §3.5.6, §3.9.10 | Part CartesianFibrations §3.5 | yes | yes | 1 of 1 tags there; “Classification of cocartesian fibr” |
| §3.3.2, §3.8.4 | Part CartesianFibrations §3.6 | yes | yes | 2 of 2 tags there; “Relative exponentials” |
| Exact supplier contracts, Layer 3: Classification of c, Layer 4: The universal cocar and 16 more | Part CartesianFibrations Layer 4 | yes | yes | 3 of 3 tags there; “Marked simplicial sets and the coc” |
| §3.7 | Part CartesianFibrations §4.7 | yes | yes | no tag given; “Extension properties of cocartesia” |
| Exact supplier contracts, §2.1.10, §3.3.2 and 2 more | ModelCategoryTheory, Part WeakFactorizationSystems §2.1.1, §2.1.2; Part KanQuillen §1.2.1, §2.3.2; Part MonoidalModelCategories §3.1.1, §5.1.4 | yes | yes | the first on main, the others at the heads of the open pull requests that add them; §5.1.4 is the statement on fibrant-cofibrant objects |
| §5.0, §5.0.1 | EnrichedCategories §1.1.1 | yes | yes | defines `CenterUnitGradedNatTrans`; at the head of the open pull request that adds it |

Overlap check: read Straightening and LimitsAndKanExtensions of the other open pull request of this family (layer lists), and on main GeneralizedCohomology §2.11, EnhancedDerivedSheaves E0.7, BordismFormalGroups F6.5 and Equipments; the classification of cocartesian and right fibrations by functors to `Cat∞` and to spaces: owner GeneralizedCohomology §2.11 (R03); the folder itself is added by two open pull requests (C02); nothing shared with Equipments; the open pull request's CartesianFibrations, InfinityCategoryFoundations, AdjunctionsAndLocalizations and PresheavesAndCompletions were not read beyond their titles.

Source independence: 52 statements read beside 2 sources (Kerodon 38, Cisinski–Nguyen 14) and the whole README searched for word runs shared with Kerodon, none copied (75 runs of 9 words or more, all statement formulas, longest 18 words); largest share Kerodon, 403 of 535 source mentions; contents compared with Kerodon and with Cisinski–Nguyen: not independent, sections one to one with the same titles (R02).

Research link: Layer 3 is Lurie's universality theorem for cocartesian fibrations (Kerodon, Thm 5.6.0.2), the form of straightening of Lurie 2009 (HTT, Thm 3.2.0.1); Layer 4 is Cisinski–Nguyen 2022 (arXiv:2210.08945), univalence and directed univalence of the universal cocartesian fibration; rests on the README's sources and the texts read.

## Not verifiable

- The 27 locators into Cisinski's book (Def. 5.2.3 to Rem. 5.3.22, Thm 5.4.5): only the existence of Thm 5.4.5 was confirmed; the statements were not compared.
- Nguyen, Thm 4.45 (arXiv:1908.06879), on which §4.1.2, §4.1.3 and §4.3.6 rest through Part CartesianFibrations Layer 4, and HA, Prop. 5.2.1.3: not opened.
- Ownership against unpublished packages of the board: the index lists none; only main and the open pull requests were searched.

Automatic checks set aside as false positives: thirteen instances of proposition-valued classes (`SSet.Quasicategory`, `SSet.CoCartesianFibration`, `SSet.LeftFibration`, `IsInfinityBicategory`) written with the term `sorry` were counted as definitions with a `sorry` body; they are theorems stated as instances, and their `sorry` is a proof's, not data.

## Source issues

- **Error** in CisinskiNguyen at Thm 2.9, pp. 10–11, and Thm 2.11, p. 12: the source says an extension exists when cocartesian and cartesian edges of both restrictions coincide; it should also assume that the restriction of the first (for 2.11, the second) fibration is a cartesian fibration; affects a stated result.
- **Gap** in CisinskiNguyen at the proof of Thm 4.8, pp. 19–20: the source says the extension follows from Thm 2.9 after checking its hypothesis for the pullback along f alone; it should use a form of Thm 2.9 with the hypothesis on that one fibration; affects the proof.
- **Misprint** in CisinskiNguyen at Thm 4.8, p. 19: the source says the target of the map is the product of the total space with itself; it should be the product of the base with itself; affects nothing.
- **Misprint** in Kerodon at Def. 8.6.8.1 (tag 019V), p. 2103: the source says "vibration"; it should be "fibration"; affects nothing.

## For the human reviewers

- **Scope.** Two open pull requests, #2270 and #5273, add `TauCetiRoadmap/InfinityCategoryTheory/Straightening/` with different plans (HTT's marked straightening; Kerodon's transport representations). Which one carries the family is not stated in either description.
- **Scope.** GeneralizedCohomology §2.11 on main (README lines 1439–1600) already plans straightening and `Fun(S, Cat∞)`; R03 asks this roadmap to cite it. Whether the family should instead take these over from main is a maintainers' choice.
- **Licence.** Kerodon, an online text with no printed edition, has 403 of the README's 535 source mentions; the project's source fetcher puts `kerodon.net` in no licence class, and the text read was a copy already held (the PDF of 25 June 2026).
- **Licence.** Cisinski–Nguyen is cited as arXiv:2210.08945 (v1 was read) with no journal reference in `README.md` lines 3749–3750.
