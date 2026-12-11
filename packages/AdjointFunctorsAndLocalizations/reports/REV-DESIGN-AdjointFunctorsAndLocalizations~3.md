<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/31198#issuecomment-7631469703 -->
Review (claude) of fe7c731

Verdict: accepted

**Source independence:** 24 passages compared with 2 sources, none shared beyond forced clauses of about a dozen words; largest share Kerodon, 232 of 245 locators; contents compared with Kerodon chapter 6: independent (not one to one; coinciding runs forced by the dependency lines named).

**Research link:** Layers 2–6 are the adjunction theory of Lurie (Higher Topos Theory, 2009, §5.2) in the unit–counit form of Lurie's Kerodon, chapter 6; Layers 8–13 are Kerodon's localization theory, which its chapters 7 and 8 use for cofinality and the Yoneda embedding. Rests on the README's Downstream consumers and on Kerodon and HTT as read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: the one finding of the second round (§6.1.4, slices against coslices) is repaired, and so are its two small corrections and its format note. The repaired passages, and the layers the earlier round had not checked with computed values (Layers 7, 11, 12, §1.1, §1.4, §8.1, §13.2, §2.3, §4.2, §4.3), were read against Kerodon and recomputed on small instances; no stated result and no sentence beside one was found false. There are two small corrections and one format note, none blocking.

## Repairs of the second round

- **F01 (P1), §6.1.4 stated for coslices: repaired.** The section now reads "Prove that adjoints pass to slices … the induced functor `D_{/u} → C_{/(G ∘ u)}` admits a left adjoint. Dually, if `F : C → D` admits a right adjoint and `u : K → C` is a diagram, the induced functor `C_{u/} → D_{(F ∘ u)/}` admits a right adjoint." Its route names the fiber product as the slice `(D ×_C C_{X/})_{/ũ}` and uses the initial-vertex form of Part InfinityCategoryFoundations §11.3.11; its *Needs:* line lists `SSet.slice`, `SSet.coslice`, `SSet.coslice.opSliceIso`; the poset of the earlier review is a negative-control Check. The plan's target 6.1.4 agrees (name `SSet.QCat.isRightAdjoint_slice`, statement, prerequisites, one test). I reread Kerodon Cor. 6.2.6.6 (Kerodon line 52664): slice notation `D_{/u} → C_{/(G∘u)}` and a proof through the slice `(D ×_C C_{X/})_{/u}`. Recomputed in the table below.
- **C01 (whiskerings in Kerodon's order): repaired.** §1.3.2 now has "`η ▷ f : 𝟙 C ≫ f ⟶ (f ≫ g) ≫ f` and `g ◁ η : g ≫ 𝟙 C ⟶ g ≫ f ≫ g`", §1.3.3 (2), (2′) follow, the route of §1.3.3 has the counit at `d : T ⟶ D` as "`d ◁ ε` up to the associator and the right unitor (Tau Ceti `Bicategory.Adjunction.postcomp_counit_app`)", and the route of §1.1.2 names "the inverse left unitor `(λ_ g).inv : g ⟶ 𝟙 D ≫ g` (Kerodon's `ρ_g⁻¹`…)". Each typechecks in Mathlib's order (table), and the Tau Ceti lemma says exactly `(α_ q g f).hom ≫ q ◁ adj.counit ≫ (ρ_ q).hom` (`TauCeti/CategoryTheory/Bicategory/Adjunction/Postcomp.lean`).
- **C02 (Layer 11 example cited §11.1.2 outside its range): repaired.** "for a weakly contractible simplicial set `K` … `K → Δ[0]` is a localization at all edges (§8.1.4), and §8.3.1 takes the product with `C`. When `K` is an ∞-category the projection is a cocartesian fibration with fibers `K`, and §11.1.2 gives the same." The layer's Dependencies line names §8.3.1.
- **N01 (ambiguous "§1.2.3 and §3.1.1" in §5.1.2): repaired.** "by §3.1.1 and the criterion of Part CartesianFibrations §1.2.3".

The repaired patterns in the rest of the design. Slices against coslices: §4.1.3 (coslices `C_{f/}`, precomposition), §4.1.4 and §7.1 (slices over the target), §6.2 (coslice under `id_C`), §10.1.4 are each on the side their statement needs. Whiskering order: §1.1.1 (`η ≫ f ◁ β.hom`), §1.1.2 (`c ◁ η`, `β ▷ g`), §1.1.3 (`g ◁ γ`, `ε ▷ d`), §1.2.1 (`f ◁ β`, `γ ▷ f`, `β ▷ g`), §1.4.1 (`X ◁ φ`, `ev ▷ B`), §2.3.2 (`F ◁ γ`) all typecheck with `η : 𝟙 C ⟶ f ≫ g`, `ε : g ≫ f ⟶ 𝟙 D`. One more slip of the same family, in a route, is C01 below.

## C01 — The route of §1.4.1 pairs the monoidal conditions (1), (2) with the wrong conditions of §1.1.3

An implementer who follows the route literally applies the wrong half of §1.1.3. In Mathlib's `CategoryTheory.MonoidalSingleObj` composition is the tensor product in the same order (`comp X Y := tensorObj X Y`, `Mathlib/CategoryTheory/Bicategory/SingleObj.lean`), so `ev : X ⊗ Y ⟶ 𝟙` is a counit `g ≫ f ⟶ 𝟙` with `g = X`, `f = Y`. Then §1.1.3 (1), `(c ⟶ d ≫ g) → (c ≫ f ⟶ d)`, is `(c ⟶ d ⊗ X) → (c ⊗ Y ⟶ d)`, which is condition (2) of §1.4.1, and §1.1.3 (2), `(c ⟶ f ≫ d) → (g ≫ c ⟶ d)`, is `(c ⟶ Y ⊗ d) → (X ⊗ c ⟶ d)`, which is condition (1). The route (line 250) says "(1) ⇒ (3) is §1.1.3 (1) ⇒ (3) in `MonoidalSingleObj 𝒞`, and (2) ⇒ (3) is §1.1.3 (2) ⇒ (3) there". The statement itself is right (it is Kerodon Prop. 6.1.6.5, whose bicategory composes in the other order, which is where the labels cross). Exchange the two labels: "(1) ⇒ (3) is §1.1.3 (2) ⇒ (3) …, and (2) ⇒ (3) is §1.1.3 (1) ⇒ (3)".

## C02 — In §1.1.1 the clause on the 1-cell opposite cites the remark on the conjugate bicategory

"passage to the 1-cell opposite `ℬᵒᵖ` … sends units to units (Kerodon, Rem. 6.1.1.4, tag 02CK)" (line 119). Rem. 6.1.1.4 is about the conjugate bicategory, which reverses 2-morphisms and exchanges unit and counit (Kerodon line 50276): it supports the next clause, on the 2-cell dual. The opposite bicategory is Rem. 6.1.1.3, tag 02CJ (Kerodon line 50270). Cite Rem. 6.1.1.3 (tag 02CJ) for the 1-cell opposite and move Rem. 6.1.1.4 (tag 02CK) to the clause on `TauCeti.Bicategory.Co`. Both clauses are true as stated.

## N01 — The first example of Layer 11 does not parse

"For a left fibration `U : E → C` and a localization `C → C′`, the pullback of a left fibration over `C′` is a localization at `U⁻¹(W)`" (line 1504): say that `U` is the pullback of a left fibration `U′ : E′ → C′` along a localization `C → C′` at `W`, and that `E → E′` is then a localization at `U⁻¹(W)`.

## The adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §6.1.4 slice form (repaired) | `D = {⊥, d, e, x, y}`, `C = [1]`, `G(⊥) = G(d) = 0`, `G(e) = G(x) = G(y) = 1`; `u = d` | `F(0) = min D = ⊥`, `F(1) = min{e, x, y} = e`; `D_{/d} = {⊥, d} → C_{/0} = {0}`, left adjoint `0 ↦ ⊥` | true | none |
| §6.1.4 Check (coslices) | same, `u = d` | `D_{d/} = {d, x, y} → C_{0/} = [1]`, `d ↦ 0`, `x, y ↦ 1`; `F′(1) = min{x, y}` does not exist | Check true | none |
| §6.1.4 dual form | `u = 1 ∈ C` | `C_{1/} = {1} → D_{e/} = {e, x, y}`, `1 ↦ e`; right adjoint `z ↦ max{c : F(c) ≤ z} = 1` for all three `z` | true | none |
| §6.1.4 route | general | `X̃ : Δ[0] ⋆ K → C` over `G ∘ u` is a map `K → C_{X/}`, so `ũ = (u, X̃) : K → D ×_C C_{X/}`; both sides have `n`-simplices the maps `Δ[0] ⋆ Δ[n] ⋆ K → C` with a lift of the last two factors to `D` | identification holds; §11.3.11 (initial vertex lifts to `C_{/f}`) applies | none |
| §1.3.2, §1.3.3 (repaired) | types with `η : 𝟙 C ⟶ f ≫ g`; `[1]`, `const ⊣ incl₁` | `η ▷ f : 𝟙 C ≫ f ⟶ (f ≫ g) ≫ f`; `g ◁ η : g ≫ 𝟙 C ⟶ g ≫ f ≫ g`; `d ◁ ε : d ≫ g ≫ f ⟶ d ≫ 𝟙 D`; on `[1]`: `(η ▷ f)_0 = f(0 ≤ 1) = id_1`, counit `id` | typed; conclusion holds | none |
| §1.1.2 uniqueness (repaired) | `T = D`, `c = g`, `d = 𝟙 D` | right-adjunct map `(g ≫ f ⟶ 𝟙 D) → (g ⟶ 𝟙 D ≫ g)`; target `(λ_ g).inv`, by `right_triangle` | inverse left unitor | none |
| §1.1.1 | `⌈−⌉ ⊣ ι`; 1-cell opposite; Kerodon Rem. 6.1.1.3–6.1.1.5 | `η ≫ f ◁ β.hom : 𝟙 C ⟶ f ≫ g′`; in `ℬᵒᵖ`, `(f ≫ g)ᵒᵖ = gᵒᵖ ≫ fᵒᵖ`, so `η` is a unit with `gᵒᵖ` left adjoint | true; locator of one clause off | C02 |
| §1.1.2 (1) ⇔ (2) ⇔ (3) | Mathlib `LeftLift.IsAbsKan`; `ℤ ⊆ ℝ`; `⌊−⌋` | `(f, η)` is a lift of `𝟙 C` along `g` with unit `𝟙 C ⟶ f ≫ g`; absoluteness at `c : T ⟶ C` is the bijection `(c ≫ f ⟶ d) ≅ (c ⟶ d ≫ g)`; `⌈x⌉ ≤ n ⇔ x ≤ n`; for `⌊−⌋`, `x ≤ ⌊x⌋` fails at `1/2` | agrees with Kerodon Prop. 6.1.2.9; (2) is the library's form | none |
| §1.1.3 | 2-cell dual; Kerodon Prop. 6.1.2.13 | in the dual, `ε` is a unit `𝟙 D ⟶ g ≫ f` for `g ⊣ f`; §1.1.2 (1) there is `(d ⟶ c ≫ g) → (d ≫ f ⟶ c)`; the Kan-extension form is `(c ⟶ f ≫ d) ≅ (g ≫ c ⟶ d)` | three conditions match | none |
| §1.2.1 (1), (3) | `adj.homEquiv₁`, `homEquiv₂`; posets | `Hom(g, g′) ≅ Hom(𝟙, f ≫ g′)` (`c = 𝟙`, `d = g′`); `Hom(f, f′) ≅ Hom(𝟙, f′ ≫ g)`; `x ≤ f′(x) ⇒ ⌈x⌉ ≤ f′(x)` | unique `β` exists without `g′`, `f′` being adjoints | none |
| §1.4.1 | Mathlib `tensorLeftHomEquiv`, `tensorRightHomEquiv`, `MonoidalSingleObj` | with `ExactPairing Y X`: `(X ⊗ A ⟶ B) ≃ (A ⟶ Y ⊗ B)`, inverse `X ◁ f ≫ α⁻¹ ≫ ε ▷ _ ≫ λ`; `(A ⊗ Y ⟶ B) ≃ (A ⟶ B ⊗ X)`; `comp X Y := X ⊗ Y` | statement right; route labels crossed | C01 |
| §1.4.2 and the Layer 1 example | `Vect_k`, `V = k^(ℕ)` | `Hom(W, V*) ≅ Hom(V ⊗ W, k)` for every `W`; §1.4.1 (1) at `A = k`, `B = V`: the image of `V* ⊗ V → End(V)` is the finite-rank maps, `id_V` not among them | weak right dual, not a right dual | none |
| Conventions, duals | endofunctors of `Type`, `A = Bool` | `ev : (A → T) × A → T`; `coev : T → (A → T × A)`; `(Bool → Unit ⊔ Unit)` has `2² = 4` elements, `(Bool → Unit) ⊔ (Bool → Unit)` has `2` | correct | none |
| Conventions, localization witness | poset `{z < x, z < y} → [1]` | collapsing `z ≤ y` leaves one edge `z → x`; right adjoint at `1` would be `max{z, x, y}`, none; left adjoint exists (`0 ↦ z`, `1 ↦ x`) | correct | none |
| §2.1.1, §2.1.2 | `N(⌈−⌉)`, `N(⌊−⌋)`; `[1] → pt` | unit `x ≤ ⌈x⌉`; `1/2 ≤ ⌊1/2⌋ = 0` false; right adjoint of `[1] → pt` is `1`, unit `0 ≤ 1` | supported (Def. 6.2.1.1, 6.2.1.2) | none |
| §2.3.1, §2.3.2 | Kerodon Prop. 6.2.1.13, 6.2.1.14; `K(ℤ, 2)` | `π₁ = 0`, so `hX ≃ pt`; `π₂ = ℤ ≠ 0`, so `Δ[0] → X` is no homotopy equivalence | supported; Check true | none |
| §4.1.1, §4.1.2 | `ℤ, ℚ ⊆ ℝ` | `1/2 ≤ 1`: `1 ≤ n ⇔ 1/2 ≤ n` (local); `n ≤ 1/2 ⇔ n ≤ 1` fails at `n = 1` (not colocal); no least rational `≥ √2` | supported | none |
| §4.2.2–§4.3.3 | Kerodon Lemma 6.2.2.22 – Cor. 6.2.2.28; `L(x) = x + 1` | `η_{L x} : x + 1 ≤ x + 2` not invertible; replete `C′` forced: `Y ∈ C′ ⇒ η_Y` invertible `⇒ Y ≅ L(Y)` | supported; uniqueness clause true | none |
| §4.4.1, §4.4.2 | `Δ[1] → Δ[0]` | weak homotopy equivalence; cores `{0, 1} → pt` | local, not colocal | none |
| §5.1.3 Check | `{1} : Δ[0] → Δ[1]` | relative join `{a, 0, 1}`, `a ≤ d ⇔ 1 ≤ d`; no edge `a → 0` | no cartesian lift at `0` | none |
| §5.2.1, §5.2.2 | poset `x, y < z` over `[2]` | `Hom(x, y) = ∅`; `Hom(x, z) ×_{Hom(0, 2)} Hom(0, 1) = pt`; `x` has no lift of `0 → 1` | Check true; hypothesis needed | none |
| §7.1.1–§7.1.5 | `C = Δ[2]`, `S` = identities, `0 → 1`, `1 → 2`; Kerodon Def. 6.2.7.1, 6.2.7.4, Notation 6.2.7.12, 6.2.7.14, Lemma 6.2.7.13, 6.2.7.15 | `C^short` = spine, `Λ[2, 1]` unfilled; `ℓ(0 → 2) = 2`, optimal factorization through `1`, `ℓ(g) = 1 = 2 − 1`; `pr(012) = 1` (`1 → 2 ∈ S`, `0 → 2 ∉ S`) | conditions (1)–(4) and (a), (b) match | none |
| §8.1.1–§8.1.3 | `C = ∅`; `W` degenerate; Kerodon Notation 6.3.1.1 – Rem. 6.3.1.20 | `∅ → D` at `∅`: localization iff `D = ∅`; Tau Ceti's first field from (2) at `E = N(hD)` | (0)–(4) match Prop. 6.3.1.13 | none |
| §8.1.4, §8.1.5 | `N(ℕ)`; `∂Δ[2]`; `Δ[2] → Δ[1] → Δ[0]` with `W = {01}`, `W′ = {12}` | `N(ℕ)` has an initial vertex; composite is a localization at `{01, 12}`, and inverting these inverts `02`, as §8.1.4 gives for all edges | consistent | none |
| §8.2.2–§8.2.4 | `Q`; the circle | `Q`: `2 + 4 + 4 + 1 = 11` nondegenerate simplices (edges `01, 03, 12, 23` survive); circle: quotient `Δ[0]`, `π₁ = ℤ` | supported | none |
| §8.3.1, §8.3.2 | `K × Δ[1] → K`; Part Straightening §7.0.1 | marked edges `(k, w)` with `k` degenerate; §7.0.1 itself concludes "isomorphism" when the components are equivalences | supported | none |
| §9.1.1–§9.1.4 | `N([1]) → Δ[0]`; 1-cell opposite | right adjoint `1`, left adjoint `0`; in `ℬᵒᵖ` §1.3.3 (3) is full faithfulness of precomposition with `F` | supported | none |
| §9.2.1–§9.2.6 | `W = {⌈x⌉ = ⌈y⌉}`, `W′ = {⌊x⌋ = ⌊y⌋}` on `ℝ`; `N([1])` | `W`-local `= ℤ`; `W′`: `Z = c` fails for `c ≤ c + δ`; `W′`-colocal `= ℤ` (`Z ≤ y ⇒ Z ≤ ⌊y⌋ = ⌊x⌋ ≤ x`); `N([1])`: local `{1}`, colocal `{0}` | supported | none |
| §9.2.4 | general | `f` local, `u′ : X′ → Y′` in `W`: `u′ ∘ f ≃ v ∘ u` with `v` invertible, so `u′ ∘ f ∈ W` by (2⁻), then `f ∈ W` by (2⁻) | (2⁻) is the side needed | none |
| §10.1.5 | `Fun(Δ[1], N([1]))`, objects `00, 01, 11` | `01 → 11`: `Hom(11, Z) → Hom(01, Z)` is `∅ → ∅` at `00`, `pt → pt` at `11` | reflection; `ev₁` invertible | none |
| §11.1.1–§11.1.4 | Kerodon Prop. 6.3.4.2, Cor. 6.3.4.3, Prop. 6.3.4.4, Thm 6.3.4.1; `W = ∅`, all `W_C = ∅` | then `F̄` and the `F_C` are equivalences and the conclusion is "categorical equivalence" (§8.1.3 (1)) | hypotheses match; Check true | none |
| Layer 11 example (repaired) | `K = Λ[2, 1]` | not an ∞-category, weakly contractible: §8.1.4 with §8.3.1 applies, §11.1.2 does not | true as restated | N01 (other example) |
| §12.1.1–§12.1.4, §12.1.7–§12.1.9 | Kerodon Def. 6.3.5.1 – Prop. 6.3.5.14; `∂Δ[2] → Δ[0]` | surjective, not a weak homotopy equivalence; conditions (a)–(d) of Prop. 6.3.5.3 are "`W₀ ⊇ G(W₀₁)`, `W₁ ⊇ H(W₀₁)`" | supported | none |
| §12.1.5, §12.1.6 | `n = 0, 1, 2` against Tau Ceti `SSet.IsWeaklyContractible` | `∂Δ[0] = ∅`: `Fun(∅, Z) = Δ[0]`, and `Z → Δ[0]` is no equivalence for `Z` two points; `∂Δ[1]`: `Fun = Z × Z`; `n = 2`: the library's theorem | true for all `n ≥ 0`; §12.1.6 at `n = 0` is covered | none |
| §13.1.1 Check | `S = Δ[1]` | `Sd` is `{0} ⊂ {0, 1} ⊃ {1}`; collapsing `{1} ⊂ {0, 1}` leaves one edge | true | none |
| §13.2.1–§13.2.4 | Kerodon Rem. 6.3.6.10 – Variant 6.3.6.17; empty limit; the circle | empty limit `Δ[0]` nonsingular; a limit embeds in the product; circle's edge not a monomorphism | supported | none |

## Duplication and overlap

Library. A sweep of the 126 backticked names of the README finds a declaration for each at the pins except the notations `QC` and `Sd`. Opened this round: `SSet.IsLocalization` (two fields, quantified over quasicategories `E : SSet.{u}`) and `SSet.IsLocalization.comp_iff`, `fullyFaithfulMapHomotopyCategoryPreApp` (`TauCeti/AlgebraicTopology/Quasicategory/Localization.lean`); `SSet.isLocalization_empty_iff` (`…/Localization/Uniqueness.lean`); `SSet.IsWeaklyContractible`, `SSet.not_isWeaklyContractible_boundary_two` (`TauCeti/AlgebraicTopology/SimplicialSet/WeaklyContractible.lean`); `TauCeti.not_contractibleSpace_sphere` (finite-dimensional `E`; `TauCeti/AlgebraicTopology/Sphere/Contractible.lean`); `TauCeti.SSet.lastVertex` (`TauCeti/AlgebraicTopology/SimplicialSet/Subdivision.lean`); `SSet.coslice.opSliceIso` (`TauCeti/AlgebraicTopology/SimplicialSet/Coslice.lean`); `Bicategory.Adjunction.postcomp_counit_app`; Mathlib `LeftLift.IsAbsKan.adjunction`, `LeftExtension.IsAbsKan.adjunction` (`Mathlib/CategoryTheory/Bicategory/Kan/Adjunction.lean`), `MonoidalSingleObj` (`Mathlib/CategoryTheory/Bicategory/SingleObj.lean`), `tensorLeftHomEquiv`, `tensorRightHomEquiv` (`Mathlib/CategoryTheory/Monoidal/Rigid/Basic.lean`), `SSet.Nonsingular` with its instances for subcomplexes, nerves of partial orders and standard simplices and `Nonsingular.of_mono` (`Mathlib/AlgebraicTopology/SimplicialSet/Nonsingular.lean`), `SSet.stdSimplex.sdIso`, `Bicategory.postcomp`. What the libraries have is cited, not planned; §13.2.1 plans only the closure properties Mathlib lacks (unions, joins, limits).

Roadmaps. GeneralizedCohomology §2.11 on main still has the sentences the boundary paragraph quotes ("adjunctions by the corresponding representable mapping-space pairing … contractible space of choices"; the relative localization "by the categorical homotopy pushout"), and the revision of that roadmap in #5273 leaves them unchanged while adding a paragraph that cites the three Parts; the kept-variant clauses of "Scope and ownership" still describe both sides correctly. The AdjunctionsAndLocalizations of #2270 (two layers: adjoint functors; localizations, factorization systems and derived functors) plans the subject on its own family's foundations, as the design says; neither supplies the other. No open pull request changes this roadmap and none drops an id it cites.

Overlap check: read AdjunctionsAndLocalizations (#2270), InfinityCategoryFoundations, CartesianFibrations, Straightening and the family index (#5273), GeneralizedCohomology §2.11 (main and #5273), MatesDoubleCategories and EnhancedDerivedSheaves §E0.3 (main); adjunctions by the mapping-space pairing and HTT Prop. 5.2.7.12 in its form: GeneralizedCohomology §2.11, the unit–counit variants here; localization of a simplicial set at edges: Tau Ceti; locally cartesian edges of cocartesian fibrations (§5.2.1): this roadmap, assigned by CartesianFibrations' scope; mates: MatesDoubleCategories and Mathlib, cited only; the whole subject is planned a second time in #2270's family (for the human reviewers).

## Supplier order

    candidate: AdjointFunctorsAndLocalizations is not in the merge order yet; checked as if placed after WeakFactorizationOfBirationalMaps (the intake inserts it when its design is accepted)
    depcheck: 28 roadmaps, 123 edges, 0 problem(s)

No UPWARD or CYCLE line, no gap, no supplier addition. All 245 citations of the Parts (section, and tag where one is given) resolve to a labelled statement carrying that tag at the heads of the pull requests that add the Parts (InfinityCategoryFoundations, CartesianFibrations, Straightening: #5273; KanQuillen: #5440). Citations of the sections the repair changed, and those read in full this round:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.1.4 | InfinityCategoryFoundations §11.3.11 (tag 02HG) | yes | yes | "Dually, an initial vertex of `C` lifts to `C_{/f}` and every lift is initial" |
| §5.1.2 | CartesianFibrations §1.2.3 (tag 01TQ) | yes | yes | criterion over a partially ordered set, by morphism spaces |
| §5.1.2 | CartesianFibrations §3.1.6 (tag 01VS), §3.1.9 (tag 019X) | yes | tags match | transport; unchanged by the repair |
| Layer 11 example | none outside this roadmap | – | – | §8.1.4, §8.3.1, §11.1.2 are its own |
| §11.1.1 | CartesianFibrations §6.1.6 (tag 0472), §6.1.7 (tag 0473), §1.3.12 (tag 02R5), §2.3.10 (tag 028B), §7.3.3 (tag 02RR) | yes | yes | relative exponential is a cartesian fibration; transport is precomposition; full subsets; fiberwise criterion |
| §11.1.1, §11.1.3 | InfinityCategoryFoundations §8.3.10 (tag 046N), §5.2.3 (tag 01BQ) | yes | yes | `Fun(C/B, D)`; functorial inner anodyne replacement preserving filtered colimits |
| §11.1.3 | CartesianFibrations §6.3.1 (tag 029E), §6.1.4 (tag 025H) | yes | yes | extension along a monomorphic categorical equivalence; exponentiability |
| §10.1.4 | CartesianFibrations §7.4.3 (tag 0478) | yes | yes | projections of oriented fiber products and their cocartesian edges |
| §12.1.5 | InfinityCategoryFoundations §6.2.3 (tag 0142), §6.2.10 (tag 012Z) | yes | yes | `X → Sing|X|` a weak homotopy equivalence; `hKan ≌ hTop_CW` |
| §12.1.2, §12.1.3, §12.1.9 | InfinityCategoryFoundations §2.1.21 (tag 01GN), §8.2.31 (tags 01FF, 01FJ) | yes | yes | summands of homotopy pullbacks; pushouts along monomorphisms |
| §13.1.2, §13.2.1 | InfinityCategoryFoundations §1.3.6 (tags 04HN, 04HQ), §1.3.7 (tag 00YL) | yes | yes | `ψ_X`; `N(Δ^nd_X) ≅ Sd(X)` for braced `X` |
| §8.2.6 | InfinityCategoryFoundations §13.3.7 (tags 06T2, 01HH) | yes | yes | filtered colimits of categorical equivalences |
| §8.3.2 | Straightening §3.1.1 (tag 0209), §7.0.1 (tags 00L4, 00KZ) | yes | yes | `QCat`, `QC`; §7.0.1 includes the isomorphism clause for componentwise equivalences |
| §8.2.3 | Straightening §1.4.2 (tag 0051) | yes | yes | two-out-of-six |
| §6.1.3 | Straightening §5.7.8 (tag 02J8), §5.7.9 (tag 038J) | yes | yes | initial objects of left fibrations; corepresentable functors |
| §5.1.3, §6.1.1 | CartesianFibrations §3.2.10 (tag 024J), §3.2.11 (tag 024K) | yes | yes | relative joins as cocartesian, cartesian fibrations over `Δ[1]` |
| §5.2.1, §5.2.2 | CartesianFibrations §1.2.12 (tag 01U8), §2.1.1 (tag 01UX) | yes | yes | locally cartesian edges by morphism spaces; locally cartesian fibrations |
| §4.4.1, §8.1.4 | ModelCategoryTheory, Part KanQuillen §2.2.2, §2.2.3 | yes | yes | `exInfty.obj X` Kan; `toExInfty.app X` a monomorphism and weak homotopy equivalence |

Straightening uses the argument of Kerodon Lemma 6.2.5.6 inside one of its own routes without citing this roadmap, so §5.2.1 creates no upward edge.

## Completeness, headline theorems and downstream use

This is a design: there is no `Suggested.lean`, and this lane does not elaborate. The 98 labelled statements of the README are the 98 targets of the plan, each with hypotheses, a locator (or the words "no numbered statement in the sources" with the neighbouring locator, §6.2.1, §8.3.2, §12.1.5) and a *Needs:* line; the plan has no gap, no machine path and no `set_option`, and its nine headline flags (§2.2.1, §4.2.4, §5.1.3, §6.2.2, §6.2.3, §9.1.3, §9.2.5, §11.1.4, §13.2.4) are the nine the guide lists. The README has no pull-request number, date, LaTeX delimiter or local path. The organisation is the roadmap's own (next section).

## Copyright and sources

Wording. I set the README beside Kerodon at 22 places (the statements of §1.1.1–§1.1.3, §1.4.1, §1.4.2, §2.3.1, §2.3.2, §4.2.2, §4.2.3, §4.3.1–§4.3.3, §6.1.4, §7.1.1–§7.1.4, §8.1.2–§8.1.5, §9.2.4, §11.1.1–§11.1.3, §12.1.2–§12.1.4, §12.1.6, §13.2.1–§13.2.4) and beside HTT at two (Prop. 5.2.6.2, Prop. 5.2.7.4). The README restates each in Mathlib's diagrammatic order with its own labels, merges remarks into API lists and adds conditions of its own (the absolute Kan lift in §1.1.2, condition (0) in §8.1.2); shared runs are the forced ones (a definition's clause of about a dozen words, a list of hypotheses). The passages the repair added are the author's. No table, figure or list of exercises is taken over.

Arrangement. Kerodon carries 232 of the 245 source locators, HTT 13. Against Kerodon chapter 6: Layer 1 ↔ 6.1; Layers 2, 3 ↔ 6.2.1 (split); Layer 4 ↔ 6.2.2; Layer 5 ↔ 6.2.5; Layer 6 ↔ 6.2.6 with the README's own §6.2; Layer 7 ↔ 6.2.7; Layer 8 ↔ 6.3.1, 6.3.2 and Prop. 6.3.4.6; Layer 9 ↔ 6.3.3, 6.2.3 and Lemma 6.2.4.1; Layer 10 ↔ 6.2.4; Layers 11–13 ↔ 6.3.4–6.3.6. Not one to one: one section split over two layers, three sections merged into Layer 9, two moved behind the localization layer, one proposition moved forward. The runs that coincide are forced: §3.1.1 needs §2.2.1; §4.2.3 needs §3.1.1; §5.1.1 needs §4.2.2; §6.1.1 needs §5.1.2; §9.1.1 needs §8.1.1; §10.1.1 needs §9.2.4; §11.1.2 needs §8.1.4; §12.1.1 needs §11.1.2; §13.1.1 needs §12.1.4, §12.1.8, §12.1.9. No layer is named after a chapter and the README does not say it follows a source.

Source independence: 24 passages compared with 2 sources, none shared beyond forced clauses of about a dozen words; largest share Kerodon, 232 of 245 locators; contents compared with Kerodon chapter 6: independent (not one to one; coinciding runs forced by the dependency lines named).

Research link: Layers 2–6 are the adjunction theory of Lurie (Higher Topos Theory, 2009, §5.2) in the unit–counit form of Lurie's Kerodon, chapter 6; Layers 8–13 are Kerodon's localization theory, which its chapters 7 and 8 use for cofinality and the Yoneda embedding. Rests on the README's Downstream consumers and on Kerodon and HTT as read.

## Verified sound

- The four repairs of the second round, each read at its place and recomputed (first section and table).
- Kerodon: all 232 number-and-tag pairs of the README match the PDF of 25 June 2026; the fifteen sampled targets (§1.1, §1.2, §1.4, §2.1, §4.1, §4.4, §5.2, §8.1, §8.2, §8.3, §9.1, §9.2, §10.1, §13.1, §13.2) read at their locators, §1.1, §1.4, §8.1 and §13.2 statement by statement this round together with Layers 7, 11 and 12, §2.3, §4.2 and §4.3; the others rest on the second round's rows and were recomputed on the instances above.
- HTT: Prop. 5.2.6.2 on printed p. 360 and Prop. 5.2.7.4 on printed p. 365, read from the running heads.
- 245 supplier citations resolved by section and tag; 32 sections read in full (table).
- 31 Checks and worked examples recomputed (table, with the Checks of §6.2.1, §7.1.5 and the examples of Layers 5 and 9); none false.
- Downstream use: the comparison §2.2.1, 6 clauses: `C`, `D` ∞-categories → Mathlib `SSet.QCat`; `F`, `G` → 1-morphisms of Mathlib `SSet.QCat.bicategory`; `η`, `ε` as edges of `Fun(C, C)`, `Fun(D, D)` → Mathlib `ihom`, Tau Ceti `SSet.ihomObj₀Equiv`; the 2-simplices (Z1), (Z2) → Mathlib `SSet.Edge.CompStruct` (§2.1.1); `[η]`, `[ε]` → Tau Ceti `SSet.QCat.homEquiv_eq_mk`; the adjunction → Mathlib `Bicategory.Adjunction`.
- Downstream use: §9.1.3, 5 clauses: right adjoint → §2.1.2; fully faithful → Tau Ceti `SSet.IsFullyFaithful`; localization → Tau Ceti `SSet.IsLocalization`; "at some collection", `W_F` → §9.1.1; isomorphisms → Mathlib `SSet.Edge.IsEquivalence`.
- Downstream use: §13.2.4, 4 clauses: `S` → Mathlib `SSet`; nerve of a partial order → Mathlib `nerve`; universally localizing → §12.1.1 over Tau Ceti `SSet.IsLocalization`; finiteness → Part InfinityCategoryFoundations §6.1.
- Downstream use: §12.1.3 with §13.2.4 (cofinality in Part LimitsAndKanExtensions), 3 clauses: base change `T ×_S X → T` → Mathlib pullbacks of `SSet`; the edges `W_T` with degenerate image → a set of 1-simplices of the pullback; localization → Tau Ceti `SSet.IsLocalization`.

## Not verifiable

- Elaboration: not available in this lane, and a design has no Lean file.
- The eight HTT locators other than the two above were not reread this round; the second round read all ten with their printed pages.
- The supplier sections cited but not in the table were matched by label and tag, not reread.

Automatic checks set aside as false positives: none.

## Source issues

- **Misprint** in Kerodon at Corollary 6.2.6.6 (tag 02KD): the source says the induced functor is one of coslice ∞-categories while writing it between slices; it should say slice ∞-categories, as its notation and proof do; affects nothing.
- **Misprint** in Kerodon at Proposition 6.2.1.14 (tag 02EY), proof, printed p. 1348: the source says the unit of the chosen adjunction goes from the identity to `F ∘ G′` and whiskers to `F ∘ G`; it should be `G′ ∘ F` and `G ∘ F`; affects nothing.
- **Misprint** in Kerodon at Remark 6.2.2.26 (tag 04JF): the source says the counit is compatible up to homotopy with the counit; it should be compatible with the unit `η`; affects nothing.
- **Misprint** in Kerodon at Lemma 6.3.6.15 (tag 02MR), proof, printed p. 1426: the source says the assumption is that each `S_α` is nondegenerate; it should be nonsingular; affects nothing.

## For the human reviewers

- Scope/ownership: two open pull requests (#2270, #5273) each add an InfinityCategoryTheory family with the same folder names; this design cites #5273's Parts only, and #2270 carries its own AdjunctionsAndLocalizations. Which family merges is undecided.
- Naming: the family index and the three Parts at the head of #5273 call the fourth Part "AdjunctionsAndLocalizations" (the name of #2270's folder); this roadmap is named AdjointFunctorsAndLocalizations.
- Ownership: GeneralizedCohomology §2.11 on main keeps its adjunction and localization statements; the design declares its own as variants. Whether §2.11 should instead cite this roadmap is a revision of a roadmap on main.
- Scope: 232 of 245 locators are to Kerodon chapter 6 (an online text by one author, not a refereed publication); HTT (2009) is cited for ten statements.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "fe7c731c23aff05d9456bd845f8a1f915e583749", "job": "REV-DESIGN-AdjointFunctorsAndLocalizations~3", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
