# Review of InfinityCategoryFoundations (pull request #5273 at f0bcaf7)
Folder: `TauCetiRoadmap/InfinityCategoryTheory/InfinityCategoryFoundations/`
**Verdict:** needs changes

**Summary.** Changes are needed on two points of mathematics. §12.4.5 still states that a necklace includes into its simplex by an inner anodyne map, on a source that proves only a categorical equivalence and through a cancellation property that nothing states (the head has not changed since the previous review, so its finding and its four small corrections stand). §10.5.3 describes the simplices of `Φ(Δ[n])` as chains with a common least element, where §1.0.6 and the cited example give a common greatest element. The fifteen sampled sections otherwise agree with Kerodon, HTT and Cisinski at their locators, and `Suggested.lean` elaborates with no statement closing in one tactic. There are four small corrections, no format note, one question for the author and four facts for the human reviewers.

## R01 (P2) — §12.4.5 claims that `T → Δ[T]` is inner anodyne, which its source does not state and its route does not reach from stated results

The second clause of §12.4.5 (line 10935) reads "and that `T → Δ[T]` is inner anodyne (Dugger–Spivak M, Lemma 9.2)", with the route "the inclusion `Δ[m] ∨ Δ[n] ⊆ Δ[m + n]` being inner anodyne (it contains the spine; §5.0, tag 00JA, and the right cancellation property of inner anodyne maps among monomorphisms containing the spine)". An implementer who follows it meets a theorem with no owner. Lemma 9.2 of *Mapping spaces in quasi-categories* (arXiv:0911.0469v1; Dugger–Spivak M line 1493) says that `Spi[T] → T → Δ[T]` are Joyal equivalences, the second by two out of three; it proves inner anodyne only for `Δ[n] ∨ Δ[1] ⊆ Δ[n+1]`. Right cancellation for inner anodyne maps is a theorem of its own: the README states cancellation only for left and right fibrations (§5.3.8), final maps (§9.3) and `n`-full functors (§12.2.9, §12.2.10), the `*Needs:*` line of §12.4.5 lists none, and neither pinned library has it.

Either repair is one sentence. (a) State the clause as "is a categorical equivalence", which is what the source gives and all that §12.4.9 uses ("`T̂` is equivalent to `Δ[T]` under `T`"). (b) Keep "inner anodyne" and derive it from §5.6.2: for `m ≥ 1`, `Δ[m + n] = Δ[m − 1] ⋆ Δ[n]`, and the pushout-join of `∅ ⊆ Δ[m − 1]` with the left anodyne inclusion `{0} ⊆ Δ[n]` is `(Δ[m − 1] ⋆ {0}) ∪ Δ[n] = Δ[m] ∨ Δ[n] ⊆ Δ[m + n]`; then induct on the number of beads, with §5.6.2 in the `*Needs:*` line.

## R02 (P2) — §10.5.3 gives the simplices of `Φ(Δ[n])` as chains with common least element; by §1.0.6 the common element is the greatest

The last API clause of §10.5.3 (line 9348) reads "the `m`-simplices of `Φ(Δ[n])` are the chains `S₀ ⊇ ⋯ ⊇ S_m` of nonempty subsets of `[n]` with `S_m` a singleton `{s}` and `s = min S_i` for all `i` (Kerodon, Ex. 4.6.7.27, tag 01M0)". Under the identification of the same clause (the pairs `(σ, I)` of §1.0.6 for `Σ(Δ[n])`) this is false. A nondegenerate `k`-simplex of `Σ(Δ[n])` is `{x} ⋆ N(S) → Σ(Δ[n])` for `S ⊆ [n]` with `k` elements, vertex `0` going to `x` and vertex `k` to `max S`; §1.0.6 asks `I₀ = [k]` and `I_m = {0, k}`, so every `S_i = I_i ∖ {x}` contains `max S` and `S_m = {max S}`. For `n = 1` the nondegenerate edge of `Φ(Δ[1])` is `{0, 1} ⊇ {1}`, not `{0, 1} ⊇ {0}`. Kerodon, Ex. 4.6.7.27, condition (b), says the largest element. The difference is used: the map `Φ(Δ[n]) × Δ[1] → Φ(Δ[n+1])` that §10.5.5 takes from Kerodon, Constr. 4.6.7.28 sends a chain to `{0} ∪ (S_i + 1)` with last term `{s + 1}`, which satisfies the condition with the maximum and violates it with the minimum.

Write "`s = max S_i` for all `i`".

## C01 — The route of §8.2.4 cites "§3.1.17" twice for pasting and invariance of homotopy cartesian squares

In §8.2.4 (lines 7520–7521): "paste by §3.1.17. By the invariance of §3.1.17 under the levelwise weak equivalence". In this README §3.1.17 is the connectivity of restriction maps of mapping spaces, and Part ModelCategories has no §3.1.17 (its §3.1 ends at §3.1.5). The pasting law and the invariance under levelwise weak equivalences are Part ModelCategories §3.2.7, which the `*Needs:*` line of §8.2.4 already lists. Write "Part ModelCategories §3.2.7" in both places.

## C02 — HTT, Def. A.3.3.1 is on p. 870, not p. 867

§8.3.2 (line 7807) cites "(HTT, Def. A.3.3.1, p. 867, …)". The definition stands under the running head "870 APPENDIX" (HTT line 40465). Of the 120 HTT locators that carry a page, 118 agree with the running heads and one (Def. 2.0.0.3, p. 53) is on a chapter opening page with no running head.

## C03 — Two statements of `Suggested.lean` are short corollaries of pinned Tau Ceti lemmas

`rlp_core_map_pullbackObjObjπ` (§7.2.20) follows from the statement before it, `categoricalFibration_pullbackObjObjπ`, by the instance `SSet.CategoricalFibration.fibration_core_map` of `TauCeti/AlgebraicTopology/Quasicategory/CategoricalFibration/Core.lean` (a categorical fibration over a quasicategory induces a Kan fibration of cores), once the fiber product is known to be a quasicategory. `kanComplex_iff_isGroupoid` (§7.1.8, (b) ⇔ (c)) is `SSet.kanComplex_iff_quasicategory_and_forall_isEquivalence` read through `SSet.Edge.isEquivalence_iff_isIso_homotopyCategoryHomMk` of `TauCeti/AlgebraicTopology/Quasicategory/HomotopyCategory.lean`; the README's route says as much. As targets they ask an implementer for little; if they are kept as checks that the definitions fit the library, their docstrings would say so ("a corollary of … and …").

## C04 — §14.0.3 attributes the notation `κ ◁ λ` to the appendix of HTT

Line 12026: "HTT writes κ ≪ λ, and in its appendix κ ◁ λ". In the text read (the author's PDF of April 2017, with the printed pagination) HTT, Def. A.2.6.3, p. 819, writes `κ ≪ τ`, as do §4.2.3 and §5.4.2 (HTT lines 11995, 20076, 38056); `◁` occurs only for cones. Drop "and in its appendix κ ◁ λ", or name the edition that prints it.

## Questions for the author

- §14.3.4, lines 12488–12491: the route asks for one uncountable regular `λ′ ≤ λ` "with `κ ≤ ecf(λ′)` or `λ′ = λ`". For singular λ the existence of such a `λ′ < λ` is clear when κ is a successor (take `μ = μ₀^ν` for `κ = ν⁺` and `λ′ = μ⁺`), and I could not derive it when `κ = cf(λ)` is a limit cardinal. The last step applies §14.2.8 at λ, where `κ ≤ ecf(λ)` is the hypothesis, so only `λ′ ≥ κ` (for the isomorphism classes of `C₀`) seems to be used. Is the clause `κ ≤ ecf(λ′)` needed?

## Verified sound

| Statement | Instances tried | Value on one side | Value on the other | Result / change |
|---|---|---|---|---|
| 3.4 (sampled): §3.4.1–§3.4.7 | transition map `Y(n+1) → Y(n)`; n = 0 in §3.4.5 | `u_{n+1}` iso on `π_m`, m ≤ n+1; `u_n` surjective at n+1: transition surjective at n+1 | (n+1)-connective, as stated; fiber `π₀ X` discrete for n = 0 | Agrees; Kerodon Def. 3.5.8.1–Variant 3.5.8.10 read |
| 5.5 (sampled): §5.5.3, §5.5.6, §5.5.8, §5.5.10, §5.5.16 | `(Λ[2,2])◁`; X = ∅ in §5.5.10; maps `Y → cosk_n(X)_{/x}` | triangles (v,0,2), (v,1,2) sharing (v,2): the square; `∅▷ = Δ[0]`, dim 0 | `sk_n(Y▷) = sk_n(Y) ∪ sk_{n−1}(Y)▷` gives the fiber product | Agrees; 1,832 Kerodon number–tag pairs matched |
| 6.1 (sampled): §6.1.2, §6.1.9, §6.1.10, §6.1.12 | m = 0; n = 0; count of `|Δⁿ|_S`; point w of §6.1.10 | nondecreasing sequences in S ending at 1: `C(n+m+1, n)` | monotone maps `[m] → [n]`: `C(n+m+1, m+1)`; w ↦ identity | Agrees; Kerodon Thm 3.6.2.1–Prop. 3.6.2.9 read |
| 6.3 (sampled): §6.3.1–§6.3.7 | C = ℤ/2 in §6.3.2; U = X, V = ∅ | `g ∘ g = id`: non-identities not closed, excluded | pushout is Sing(X), map an isomorphism | Agrees; Kerodon Def. 3.4.5.1–Lemma 3.4.5.9 read |
| 7.7 (sampled): §7.7.1–§7.7.5 | i a categorical equivalence in §7.7.2 | `K × V → K × V ∪ L × U` pushout of a trivial cofibration | two out of three with `K × V → L × V` | Agrees; Cisinski Cor. 3.6.3, 3.6.4, Thm 3.6.8 read |
| 8.1 (sampled): §8.1.1–§8.1.6 | n = 0, 1 in §8.1.2; nerve of a category | `∂Δ[0] = ∅`: isomorphic objects equal; homotopic morphisms equal | Kerodon Ex. 4.5.2.6, 4.5.2.7, Exercise 4.5.2.8 | Agrees |
| 8.2 (sampled): §8.2.1–§8.2.34 | opposite of `C₀ ×ʰ_C C₁`; `i′` not mono in §8.2.34; C Kan in §8.2.6 | e reverses: `C₁ᵒᵖ ×ʰ C₀ᵒᵖ`; square of products a categorical pushout by §8.2.30 | Kerodon Cor. 4.5.5.15: only i a monomorphism | Agrees; C01 on the route of §8.2.4 |
| 9.6 (sampled): §9.6.1–§9.6.5 | X = S = Δ[0] in §9.6.3; left horn `Λ[n, i]` in §9.6.4; k > 0 in Step 1 | `{1} ⊆ Δ[1]` left fibration; cone of horn is `Λ[n+1, i+1]`, inner | face B ⊆ `d₀Δ[n]` ⊆ `Λ[n, k]` | Agrees; Cisinski Prop. 4.1.7, 5.3.1, Cor. 5.3.3, 4.1.6 read |
| 10.1 (sampled): §10.1.1–§10.1.11 | join in §10.1.1; n = 0 in §10.1.4 | `Hom(X, Y) = Δ[0]` for X ∈ C, Y ∈ D, empty reversed | `π₀ Hom_X(x, y) ≅ π₁(X, y)` as sets | Agrees; Kerodon Prop. 4.6.1.11–Exercise 4.6.1.25 read |
| 10.2 (sampled): §10.2.1–§10.2.9 | X = ∅; s, p on `[m] × [1] × [n]` | `∅ ⋄ Y = Y`; `c s = id`, `p ≤ id`, `p ≤ s c` | components lie in the collapsed ends: identities | Agrees; Cisinski Prop. 4.2.2–Cor. 4.2.5, Kerodon Thm 4.6.3.8 read |
| 10.5 (sampled): §10.5.1–§10.5.8 | `Φ(Δ[1])`; chain `{0, 1} ⊇ S₁` | §1.0.6: `I_m = {0, k}`, k ↦ max S: `S₁ = {1}` | README: `s = min`: `S₁ = {0}` | R02; other statements agree with Kerodon Thm 4.6.7.5, 4.6.7.8 |
| 11.1 (sampled): §11.1.1–§11.1.14 | n = −1, −2; k = 1, n = −2, X = ∅; `∂Δ[k] ⊆ Δ[k]` | `∅ → ∅ × ∅` an equivalence, ∅ not (−2)-truncated | bound k ≤ n + 2 excludes it; boundary inclusion (k−1)-connective | Agrees; Kerodon prints ≥ in Cor. 3.5.9.17 |
| 12.3 (sampled): §12.3.1–§12.3.9 | clauses (1)–(4) | Kerodon Thm 4.8.4.1, Thm 4.8.4.6 | Cisinski Thm 3.9.7 for (1) ⇔ (2) | Agrees |
| 14.1 (sampled): §14.1.1–§14.1.12 | κ = ℵ₀ and ℵ_ω in §14.1.4; `Δ[0]`; (c) of §14.1.11 at κ = ℵ₀ | ℵ_n nondegenerate n-simplices: (2) holds, (1) fails | cof κ = ℵ₀ excluded; `2^μ < λ` from κ ≤ ecf(λ) | Agrees; Kerodon Prop. 4.9.4.10, Cor. 4.9.4.19, Variant 4.9.4.21 read |
| 14.3 (sampled): §14.3.1–§14.3.7 | C = ∅; λ singular in §14.3.4 | both sides of §14.3.2 true | Kerodon applies Prop. 4.9.7.7 at non-regular λ | Agrees with Prop. 4.9.7.7; question on §14.3.4 |
| §12.4.5 | `Δ[m] ∨ Δ[n]` as a pushout-join | `(Δ[m−1] ⋆ {0}) ∪ Δ[n]`, `{0} ⊆ Δ[n]` left anodyne | Lemma 9.2: Joyal equivalences only | R01 |
| `IsNFull`, `IsNFaithful`, `IsCategoricallyConnective` | n = 0, 1, 2; index −1 | π₀ injective and π₁ surjective for n = 2; all m-full; vacuous | Kerodon Def. 4.8.2.7, Rem. 4.8.3.16, Def. 4.8.5.1 | Same definitions |
| `exists_isCategoricallyConnective_isNFaithful` | n < 0 | G = F, H = id | Kerodon Ex. 4.8.7.4 | Agrees with §13.3.2 |
| `exists_joyalModelCategory`, `rlp_categoricalAnodyneGenerators_iff`, `isofibrations_iff_categoricalFibration` | n = 0 generator | `{ε} → J`: lifting of isomorphisms | Kerodon Def. 4.5.6.5; existence form, no admitted data | Agree with §7.6.1, §7.5.1, §7.6.4 |
| `categoricalEquivalences_pushoutObjObjι`, `categoricalEquivalences_of_isPushout`, `categoricalFibration_pullbackObjObjπ` | i = id | isomorphism | — | Agree with §7.7.2, §7.6.1, §7.2.19; not in the libraries |
| `IsIsoRel`, `IsMinimal`, `isIso_of_isMinimal`, `exists_isMinimal` | n = 0; C = ∅ | every edge of `Fun(∅, C) = Δ[0]` degenerate | isomorphic objects equal | Agree with §8.1.1–§8.1.5 |
| `isWeakHomotopyEquivalence_iff_fiber`, `exists_isPullback_of_anodyneExtensions` | S = ∅ | v forces S′ = ∅, both sides true | — | Agree with §1.3.13, §1.3.16 |
| `isWeakHomotopyEquivalence_smallSingularSubcomplex_ι`, `…_of_isPushout_toSSet_inter`, `…_unit` | ι empty; V = ∅ | X empty | φ an isomorphism | Agree with §6.3.6, §6.3.7, §6.2.3; unit theorem absent from pinned Tau Ceti |
| `exists_contravariantModelCategory`, `exists_covariantModelCategory`, `isofibrations_of_leftFibration` | A = Δ[0] | fibrant = Kan | Cisinski Cor. 5.3.3: any base | Agree with §9.1.4, §9.1.5, §9.5.6 |
| `IsEssentiallyCardinalSmall`, `isEssentiallyCardinalSmall_iff`, `…_of_hasCardinalLT` | C = ∅; κ ≤ ℵ₀ | D = ∅: true; right side vacuous | excluded by the first conjunct | Agree with §14.2.1, §14.3.2, §14.2.4 |
| `kanComplex_iff_leftFibration`, `kanComplex_iff_isGroupoid`, `rlp_core_map_pullbackObjObjπ` | `{1} ⊆ Δ[1]` | left fibration, not right | pinned instance `fibration_core_map` | Agree with §7.1.8, §7.2.20; C03 |
| §8.3.2, §14.0.3 | HTT running heads | Def. A.3.3.1 under "870" | `κ ≪ τ` at Def. A.2.6.3 | C02, C04 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.0 | EnrichedCategories §7.2.1 | yes (open head) | yes | small `V`-categories are cocomplete for `V` cocomplete with `⊗` cocontinuous in each variable; used at `V = SSet` |
| §1.0 | Part Straightening §3.0.1 | yes (this pull request) | yes | opposite as an isomorphism of simplicial categories; a pointer in the text, in no *Needs:* line |
| §1.1 | ModelCategoryTheory, Part WeakFactorizationSystems §2.1.1, §2.1.2, §2.1.4 | yes (main) | yes | small object argument; the factorization system; factorization commuting with κ-filtered colimits |
| §1.1 | ModelCategoryTheory, Part KanQuillen §1.2.3, §1.3.1, §2.2.1, §2.2.2, §2.2.3, §2.3.2 | yes (open head) | yes | its homotopy category is hKan; weak homotopy equivalences and finite products; `exInfty`, filtered colimits of Kan fibrations; `exInfty` is Kan; `toExInfty` a trivial cofibration; fibrations are Kan fibrations, trivial cofibrations anodyne |
| §1.1 | Part Straightening §1.0.5, §1.0.7, §3.0.1 | yes (this pull request) | yes | simplicial category of a strict bicategory; homotopy bicategory; opposite as an isomorphism of simplicial categories; a pointer in the text, in no *Needs:* line |
| §1.2 | ModelCategoryTheory, Part KanQuillen §2.2.1, §3.1.1, §3.1.2, §3.1.4, §3.1.5, §3.2.1, §3.2.3, §3.3.2 | yes (open head) | yes | `exInfty`, filtered colimits of Kan fibrations; `π n` abelian for `n ≥ 2`; change of base point; homotopic maps on homotopy groups; `π 1` action and the end of the exact sequence; π-isomorphisms; Whitehead; filtered colimits of weak homotopy equivalences; §3.1.5 with Tau Ceti `SSet.KanComplex.HomotopySequence` for the rest of the sequence |
| §1.3 | ModelCategoryTheory, Part KanQuillen §2.1.2, §2.1.3, §2.2.1, §2.2.2, §2.2.3, §2.3.2 | yes (open head) | yes | last-vertex map; `ρ`; `ex` preserves and detects; `exInfty`, filtered colimits of Kan fibrations; `exInfty` is Kan; `toExInfty` a trivial cofibration; fibrations are Kan fibrations, trivial cofibrations anodyne |
| §2.1 | ModelCategoryTheory, Part ModelCategories §3.1.2, §3.2.2, §3.2.7, §3.3.4 | yes (open head) | yes | invariance and uniqueness of homotopy colimit cocones; homotopy (co)cartesian squares; the dual clauses for homotopy cartesian squares; pullbacks along fibrations |
| §2.1 | ModelCategoryTheory, Part KanQuillen §1.2.1, §1.3.1, §2.3.1, §2.3.2 | yes (open head) | yes | the Kan–Quillen structure and its classes; weak homotopy equivalences and finite products; right proper; fibrations are Kan fibrations, trivial cofibrations anodyne |
| §2.2 | ModelCategoryTheory, Part ModelCategories §3.1.2, §3.2.2, §3.2.3, §3.2.4, §3.3.3, §3.3.5 | yes (open head) | yes | invariance and uniqueness of homotopy colimit cocones; homotopy (co)cartesian squares; transposition; parallel weak equivalences, pasting; pushouts along cofibrations, left proper; one-leg gluing |
| §2.2 | ModelCategoryTheory, Part KanQuillen §1.2.2, §1.3.1, §2.3.1, §2.3.2, §3.4.1 | yes (open head) | yes | combinatorial, left proper; weak homotopy equivalences and finite products; right proper; fibrations are Kan fibrations, trivial cofibrations anodyne; the simplexwise criterion |
| §3.0 | ModelCategoryTheory, Part KanQuillen §5.3.1 | yes (open head) | yes | Eilenberg–MacLane complexes; cited in the text of a route |
| §3.1 | ModelCategoryTheory, Part KanQuillen §1.3.1, §3.1.2, §3.1.5, §4.1.1, §4.1.2, §4.2.1, §4.3.1, §5.3.4 | yes (open head) | yes | weak homotopy equivalences and finite products; change of base point; `π 1` action and the end of the exact sequence; `n`-connective simplicial sets; `n`-connective maps, composites; connective Kan fibrations by lifting; connectivity along homotopy pushouts; reduced subcomplex of a connective Kan complex; §3.1.5 with Tau Ceti `SSet.KanComplex.HomotopySequence` for the rest of the sequence |
| §3.2 | ModelCategoryTheory, Part KanQuillen §4.2.1, §5.1.2, §5.3.1 | yes (open head) | yes | connective Kan fibrations by lifting; Postnikov sections; Eilenberg–MacLane complexes |
| §3.3 | ModelCategoryTheory, Part KanQuillen §3.1.2, §3.2.3, §4.1.2, §5.1.1, §5.1.2 | yes (open head) | yes | change of base point; Whitehead; `n`-connective maps, composites; `n`-truncated simplicial sets; Postnikov sections |
| §3.4 | ModelCategoryTheory, Part KanQuillen §3.1.5, §4.1.2, §5.1.2, §5.2.1, §5.3.6 | yes (open head) | yes | `π 1` action and the end of the exact sequence; `n`-connective maps, composites; Postnikov sections; the Postnikov tower; fibers of the tower; §3.1.5 with Tau Ceti `SSet.KanComplex.HomotopySequence` for the rest of the sequence |
| §5.2 | ModelCategoryTheory, Part WeakFactorizationSystems §2.1.1, §2.1.2, §2.1.4 | yes (main) | yes | small object argument; the factorization system; factorization commuting with κ-filtered colimits |
| §5.4 | ModelCategoryTheory, Part WeakFactorizationSystems §2.1.4 | yes (main) | yes | factorization commuting with κ-filtered colimits |
| §5.6 | ModelCategoryTheory, Part KanQuillen §2.3.2 | yes (open head) | yes | fibrations are Kan fibrations, trivial cofibrations anodyne; cited in the text of a route |
| §6.1 | AlgebraicTopology §4.7, §4.9 | yes (main) | yes | CW structure on realizations; the realization of a product is the compactly generated product of the realizations |
| §6.2 | AlgebraicTopology §4.7, §8.2 | yes (main) | yes | CW structure on realizations; `π_n(Sing X) ≃ π_n(X)`, natural in based maps |
| §6.2 | GeneralizedCohomology §2.1 | yes (main, and this pull request) | yes | `sSetTopAdj_unit_weakEquivalence`: the unit of `sSetTopAdj` at `X` is a weak equivalence for every simplicial set |
| §6.2 | CharacteristicClasses §1.2b | yes (main) | yes | Milnor's theorem for the counit of `sSetTopAdj` at every space |
| §6.2 | ModelCategoryTheory, Part KanQuillen §3.2.3, §6.1.1 | yes (open head) | yes | Whitehead; agreement with the realization-based class |
| §6.3 | AlgebraicTopology §3.2–§3.4 | yes (main) | headings read | small chains, excision, Mayer–Vietoris; named in the section's opening text, used by no *Needs:* line |
| §6.3 | ModelCategoryTheory, Part KanQuillen §2.1.3, §3.3.2 | yes (open head) | yes | `ρ`; `ex` preserves and detects; filtered colimits of weak homotopy equivalences |
| §7.1 | ModelCategoryTheory, Part AccessibleLimits §3.2.1 | yes (main) | yes | `Functor.IsIsofibration` and its closure properties |
| §7.4 | ModelCategoryTheory, Part WeakFactorizationSystems §1.1.1, §1.2.1, §2.1.1 | yes (main) | yes | monotonicity of generated classes; pushout-products of generated classes; small object argument |
| §7.4 | ModelCategoryTheory, Part CylinderModelStructures §1.1.1, §1.1.4, §1.2.2, §1.2.3, §1.3.1, §1.4.3 | yes (open head) | yes | exact cylinders; cylinder `J × −` from an object with two disjoint points; two-sided anodyne classes; smallest anodyne class containing a set; `I`-homotopy; boundary inclusions generate monomorphisms |
| §7.5 | ModelCategoryTheory, Part CylinderModelStructures §1.3.1 | yes (open head) | yes | `I`-homotopy |
| §7.6 | ModelCategoryTheory, Part WeakFactorizationSystems §2.1.4 | yes (main) | yes | factorization commuting with κ-filtered colimits |
| §7.6 | ModelCategoryTheory, Part ModelCategories §3.3.1, §4.1.1 | yes (open head) | yes | properness; combinatorial model categories |
| §7.6 | ModelCategoryTheory, Part CylinderModelStructures §2.1.2, §2.1.4, §2.2.1, §2.2.2 | yes (open head) | yes | anodyne maps are weak equivalences; cofibrations with fibrant target; existence and uniqueness of the model structure; combinatorial, left proper |
| §7.7 | ModelCategoryTheory, Part ModelCategories §1.1.1, §2.1.1 | yes (open head) | yes | Ken Brown; Quillen adjunctions |
| §7.7 | ModelCategoryTheory, Part MonoidalModelCategories §1.1.1, §2.1.1 | yes (open head) | yes | Quillen adjunctions of two variables; monoidal model categories, unit axiom |
| §7.8 | ModelCategoryTheory, Part AccessibleLimits §3.2.1 | yes (main) | yes | `Functor.IsIsofibration` and its closure properties |
| §7.8 | ModelCategoryTheory, Part ModelCategories §1.1.1, §2.1.1, §4.3.2 | yes (open head) | yes | Ken Brown; Quillen adjunctions; the canonical structure on small categories |
| §7.8 | ModelCategoryTheory, Part CylinderModelStructures §2.2.4 | yes (open head) | yes | left Quillen criterion |
| §7.8 | ModelCategoryTheory, Part KanQuillen §1.2.1, §2.3.2 | yes (open head) | yes | the Kan–Quillen structure and its classes; fibrations are Kan fibrations, trivial cofibrations anodyne |
| §7.8 | ModelCategoryTheory, Part BousfieldLocalization §2.1.3 | yes (open head) | yes | localization of a model structure |
| §7.9 | ModelCategoryTheory, Part KanQuillen §2.2.2, §2.2.3 | yes (open head) | yes | `exInfty` is Kan; `toExInfty` a trivial cofibration |
| §8.1 | Part CartesianFibrations §7.5 | yes (this pull request) | yes | minimal inner fibrations; a pointer in the text, in no *Needs:* line |
| §8.2 | ModelCategoryTheory, Part ModelCategories §1.1.1, §3.1.2, §3.2.2, §3.2.7, §3.3.3, §3.3.4, §3.3.5 | yes (open head) | yes | Ken Brown; invariance and uniqueness of homotopy colimit cocones; homotopy (co)cartesian squares; the dual clauses for homotopy cartesian squares; pushouts along cofibrations, left proper; pullbacks along fibrations; one-leg gluing |
| §8.3 | ModelCategoryTheory, Part ModelCategories §1.1.1, §6.1.2 | yes (open head) | yes | Ken Brown; projective and injective structures |
| §8.3 | ModelCategoryTheory, Part ReedyCategories §4.1.4, §4.2.3 | yes (open head) | yes | Reedy against injective; Reedy equals injective on simplicial objects; cited in the text of a route |
| §9.1 | ModelCategoryTheory, Part ModelCategories §2.3.2, §3.3.1, §4.1.1 | yes (open head) | yes | determined by cofibrations and fibrant objects; properness; combinatorial model categories |
| §9.1 | ModelCategoryTheory, Part CylinderModelStructures §1.1.4, §1.2.1, §1.2.3, §1.3.1, §2.1.2, §2.1.4, §2.2.1, §2.2.3, §3.1.1 | yes (open head) | yes | cylinder `J × −` from an object with two disjoint points; right anodyne classes; smallest anodyne class containing a set; `I`-homotopy; anodyne maps are weak equivalences; cofibrations with fibrant target; existence and uniqueness of the model structure; weak equivalences of fibrant objects are homotopy equivalences; sliced structure |
| §9.1 | ModelCategoryTheory, Part KanQuillen §1.2.1 | yes (open head) | yes | the Kan–Quillen structure and its classes |
| §9.2 | ModelCategoryTheory, Part WeakFactorizationSystems §2.1.1, §2.1.2 | yes (main) | yes | small object argument; the factorization system |
| §9.2 | ModelCategoryTheory, Part CylinderModelStructures §2.2.3, §2.2.4 | yes (open head) | yes | weak equivalences of fibrant objects are homotopy equivalences; left Quillen criterion |
| §9.2 | ModelCategoryTheory, Part KanQuillen §3.3.2 | yes (open head) | yes | filtered colimits of weak homotopy equivalences |
| §9.3 | ModelCategoryTheory, Part CylinderModelStructures §3.1.1, §3.2.1, §3.2.3 | yes (open head) | yes | sliced structure; final and initial maps; closure of final maps |
| §9.4 | ModelCategoryTheory, Part ModelCategories §1.3.1, §2.1.1, §2.1.3 | yes (open head) | yes | derived bifunctors; Quillen adjunctions; derived adjunction; §1.3.1 is used in its dual form, for a pairing preserving weak equivalences between fibrant objects |
| §9.4 | ModelCategoryTheory, Part CylinderModelStructures §1.3.4, §2.2.4, §3.3.2 | yes (open head) | yes | trivial fibrations and deformation retracts; left Quillen criterion; pullbacks of deformation retracts |
| §9.5 | ModelCategoryTheory, Part WeakFactorizationSystems §2.1.1, §2.1.2 | yes (main) | yes | small object argument; the factorization system |
| §9.5 | ModelCategoryTheory, Part ModelCategories §2.2.1 | yes (open head) | yes | Quillen equivalences |
| §9.5 | ModelCategoryTheory, Part CylinderModelStructures §1.3.3, §1.3.4, §3.3.2 | yes (open head) | yes | deformation retracts; trivial fibrations and deformation retracts; pullbacks of deformation retracts |
| §9.6 | ModelCategoryTheory, Part ModelCategories §2.3.2 | yes (open head) | yes | determined by cofibrations and fibrant objects |
| §9.6 | ModelCategoryTheory, Part CylinderModelStructures §2.2.4 | yes (open head) | yes | left Quillen criterion |
| §9.6 | ModelCategoryTheory, Part KanQuillen §1.2.1, §2.3.2 | yes (open head) | yes | the Kan–Quillen structure and its classes; fibrations are Kan fibrations, trivial cofibrations anodyne |
| §9.7 | ModelCategoryTheory, Part CylinderModelStructures §2.2.4 | yes (open head) | yes | left Quillen criterion |
| §9.7 | ModelCategoryTheory, Part KanQuillen §2.3.2 | yes (open head) | yes | fibrations are Kan fibrations, trivial cofibrations anodyne |
| §9.7 | ModelCategoryTheory, Part MonoidalModelCategories §3.1.1, §5.1.1 | yes (open head) | yes | simplicial model categories; Kan–Quillen is monoidal |
| §10.1 | ModelCategoryTheory, Part CylinderModelStructures §2.1.4 | yes (open head) | yes | cofibrations with fibrant target |
| §10.1 | ModelCategoryTheory, Part KanQuillen §3.1.5, §6.1.1 | yes (open head) | yes | `π 1` action and the end of the exact sequence; agreement with the realization-based class; §3.1.5 with Tau Ceti `SSet.KanComplex.HomotopySequence` for the rest of the sequence |
| §10.2 | ModelCategoryTheory, Part ModelCategories §2.1.1, §3.2.5, §3.2.6, §3.3.3, §3.3.5 | yes (open head) | yes | Quillen adjunctions; gluing for cofibrant spans; sequential colimits; pushouts along cofibrations, left proper; one-leg gluing |
| §10.2 | ModelCategoryTheory, Part CylinderModelStructures §1.4.4 | yes (open head) | yes | saturation of classes of presheaves |
| §10.3 | ModelCategoryTheory, Part ModelCategories §2.1.1, §2.1.3 | yes (open head) | yes | Quillen adjunctions; derived adjunction |
| §10.5 | ModelCategoryTheory, Part ModelCategories §2.1.1, §2.1.3, §3.2.6 | yes (open head) | yes | Quillen adjunctions; derived adjunction; sequential colimits |
| §10.5 | ModelCategoryTheory, Part CylinderModelStructures §1.4.4 | yes (open head) | yes | saturation of classes of presheaves |
| §11.1 | ModelCategoryTheory, Part KanQuillen §2.2.1, §3.1.2, §3.1.5, §3.2.3, §4.1.1, §4.1.2 | yes (open head) | yes | `exInfty`, filtered colimits of Kan fibrations; change of base point; `π 1` action and the end of the exact sequence; Whitehead; `n`-connective simplicial sets; `n`-connective maps, composites; §3.1.5 with Tau Ceti `SSet.KanComplex.HomotopySequence` for the rest of the sequence |
| §12.0 | ModelCategoryTheory, Part KanQuillen §3.5.1, §3.5.3 | yes (open head) | yes | last-vertex map of `N(Δ ↓ K)`; simplicial replacement |
| §12.1 | ModelCategoryTheory, Part KanQuillen §6.1.1 | yes (open head) | yes | agreement with the realization-based class |
| §12.2 | ModelCategoryTheory, Part KanQuillen §3.1.5 | yes (open head) | yes | `π 1` action and the end of the exact sequence; §3.1.5 with Tau Ceti `SSet.KanComplex.HomotopySequence` for the rest of the sequence |
| §12.3 | ModelCategoryTheory, Part KanQuillen §6.1.1 | yes (open head) | yes | agreement with the realization-based class |
| §12.4 | ModelCategoryTheory, Part ModelCategories §2.1.1, §2.1.4, §2.2.1 | yes (open head) | yes | Quillen adjunctions; Quillen criterion on fibrations between fibrant objects; Quillen equivalences |
| §12.4 | ModelCategoryTheory, Part KanQuillen §1.4.3, §3.5.1, §3.5.2, §3.5.3, §6.1.1 | yes (open head) | yes | the diagonal lemma; last-vertex map of `N(Δ ↓ K)`; Theorem A; simplicial replacement; agreement with the realization-based class |
| §12.4 | ModelCategoryTheory, Part EnrichedHomotopyTheory §3.1.1, §3.2.2, §4.4.3 | yes (open head) | yes | generating cofibrations `I′`; Dwyer–Kan structure on `Cat(V)`; the case of simplicial categories |
| §14.0 | Part CartesianFibrations §7.5.8, §7.5.9 | yes (this pull request) | yes | smallness of total spaces; smallness of sections; a pointer in the text, in no *Needs:* line |
| §14.0 | Part Straightening §5.8.1 | yes (this pull request) | yes | size estimate; a pointer in the text, in no *Needs:* line |
| §14.1 | ModelCategoryTheory, Part KanQuillen §2.1.1, §2.2.1 | yes (open head) | yes | `sd ⊣ ex` Quillen; `exInfty`, filtered colimits of Kan fibrations |
| §14.2 | ModelCategoryTheory, Part KanQuillen §3.1.5 | yes (open head) | yes | `π 1` action and the end of the exact sequence; §3.1.5 with Tau Ceti `SSet.KanComplex.HomotopySequence` for the rest of the sequence |
| §14.4 | Part CartesianFibrations §7.5 | yes (this pull request) | yes | minimal inner fibrations; a pointer in the text, in no *Needs:* line |
| the Dependencies paragraphs of the layers and the supplier contracts | the same labels as the rows above, and the group heading Part ModelCategories §3.2 | yes | yes | they restate the citations of the sections; every Part label of the README was matched against the rows |

- Previous findings at the same head: R01 not repaired (the passage is unchanged; R01 above); C01–C04 unchanged and listed again.
- Sources: 1,832 distinct Kerodon number–tag pairs matched to statement heads of the PDF text, 0 mismatches, about 85 statements read at their lines; 120 HTT locators with a page checked against the running heads (C02); 14 Cisinski statements and Dugger–Spivak M Lemma 9.2 read. The README flags no locator as unverified.
- Pinned declarations opened: `TauCeti/AlgebraicTopology/Quasicategory/CategoricalFibration/Core.lean`, `…/Quasicategory/HomotopyCategory.lean`, `…/Singular/MayerVietoris/Basic.lean`, `…/SimplicialSet/Realization/Basic.lean`; no cancellation lemma for inner anodyne maps and no weak-homotopy-equivalence form of the unit theorem at either pin. No declaration of the Lean file is in either library.
- Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line. Outside `TauCetiRoadmap/InfinityCategoryTheory/` the pull request changes only `TauCetiRoadmap/GeneralizedCohomology/README.md`.
- Elaboration: `Suggested.lean` elaborates at the pins, `sorry` the only warning (25 theorems, 10 definitions, no `variable`, no `set_option`). With each `sorry` replaced by `first | rfl | infer_instance | simp | simp with the file's definitions | aesop`, none of the 25 closes. The 35 signatures were read against their README statements: same hypotheses and generality.
- Headlines: the twelve headline groups of the Summary are each stated in the Lean file or named in its module docstring with the missing carrier (homotopy pullback squares, Postnikov towers, `Path ⊣ N^hc` in Kerodon's orientation, Quillen equivalences, blunt joins, `n`-categories, final maps).
- Downstream use: the Joyal model structure exists with the stated classes, 4 clauses: `ModelCategory SSet` → Mathlib; cofibrations → Mathlib `monomorphisms`; weak equivalences → §7.3.3; fibrations → §7.3.5 with §7.6.3. In Lean: `exists_joyalModelCategory`. Downstream use: a functor of ∞-categories is an equivalence iff fully faithful and essentially surjective, 4 clauses: `SSet.QCat` → Mathlib; equivalence → Tau Ceti `IsCategoricalEquivalence`; fully faithful → Tau Ceti `SSet.IsFullyFaithful` through Part KanQuillen §6.1.1; essentially surjective → §12.1.1. Downstream use: `Path ⊣ N^hc` is a Quillen equivalence (the statement GeneralizedCohomology §2.11 takes), 5 clauses: `Path` → §1.0.5; `N^hc` → §1.0.3; Joyal structure → §7.6.1; Dwyer–Kan structure → Part EnrichedHomotopyTheory §4.4.3; Quillen equivalence → Part ModelCategories §2.2.1; not statable at the pins, and the module docstring says so; its route passes through §12.4.5 (R01) and §10.5.3–§10.5.5 (R02).
- Pull request text: the title and the description agree with the head (fourteen layers under the listed titles, one file outside the family, the seven supplier pull requests, the relation to #2270); no correction.

Overlap check: read GeneralizedCohomology (§2.1, §2.11), EnhancedDerivedSheaves with BordismFormalGroups, and WeakFactorizationSystems on main; KanQuillen (#4663); LimitsAndKanExtensions and CartesianFibrations of #2270. The Joyal, covariant and contravariant structures and `Path ⊣ N^hc`: planned by GeneralizedCohomology §2.11 on main, which this pull request makes cite this Part, with the boundary stated in Scope. The Kan–Quillen structure, `Ex^∞`, homotopy groups, connectivity, Postnikov sections: KanQuillen, cited. Isofibrations of ordinary categories: Part AccessibleLimits §3.2.1, cited. Blunt joins, minimal ∞-categories, fundamental `n`-groupoids, categorical pushout squares: no other roadmap on main or at an open head other than #2270, whose three folders of the same names this pull request says it replaces. No second copy on main.

Source independence: 42 passages compared with 3 sources (Kerodon 36, Cisinski 5, Dugger–Spivak 1), none reproduced; the closest are lists of equivalent conditions (§11.1.4 against Kerodon Prop. 3.5.9.13, §14.3.2 against Prop. 4.9.7.7, §12.3.1 against Thm 4.8.4.1), which the mathematics forces. Largest share Kerodon, 1,867 of about 2,630 locators. Contents compared with Kerodon: no run of layers maps one to one onto its sections (Layers 6, 7, 9, 11, 12 and 13 each draw on two or more of §3.4–§3.6, §4.4–§4.8 or on Cisinski and HTT). At section level §1.1, §1.2, §1.3 are the complements of Kerodon §3.1, §3.2, §3.3, and §14.0–§14.4 follow §4.9.1–§4.9.8 in order; these orders are those of the needs lines (§1.2 cites §1.1, §1.3.13 cites §1.2.16; §14.1.2 cites §14.0.2, §14.2.8 cites §14.1.10, §14.3.1 cites §14.2.1). Nguyen, Joyal's notes and the published Dugger–Spivak numbering were not read.

Research link: the headlines are the foundations of quasicategory theory of Joyal and Lurie (Lurie, *Higher Topos Theory*, 2009, Chapters 1–2, §5.4.1; Cisinski, *Higher Categories and Homotopical Algebra*, 2019, Chapters 3–5; Dugger–Spivak, 2011), prerequisites of Parts CartesianFibrations and Straightening and of GeneralizedCohomology §2.11; from the README's References and the texts read.

## Not verifiable

- Dugger–Spivak: read in the arXiv first versions only; the numbering of the published articles was not compared.
- Nguyen (arXiv:1908.06879), Joyal's notes, Bousfield–Kan, Hirschhorn, Quillen and Riehl: locators not read against the texts.
- The sections outside the seeded sample and the headlines were checked by locator, by citation and by label, not statement by statement.
- The statements under AlgebraicTopology §3.2–§3.4: headings only.
- Whether a regular `λ′ < λ` with `κ ≤ ecf(λ′)` exists in §14.3.4 when `κ = cf(λ)` is a limit cardinal (the question above).
Automatic checks set aside as false positives: the scanner for TeX subscripts written with braces flags 26 formulas (slice, fiber-product and face-operator formulas of Layers 2, 3, 5, 6, 7 and 10 and of the supplier contracts) that stand inside code spans continued over a line break and render correctly; no such subscript stands outside a code span.

## Source issues

- **Misprint** in Kerodon at Corollary 3.5.9.17 (tag 056G), printed p. 570: the source says the converse holds when k is at least n + 2; it should be when k is at most n + 2, as in Proposition 3.5.9.16 which the proof applies; affects a stated result.
- **Misprint** in Kerodon at Definition 3.5.8.1 (tag 055L), printed p. 561: the source says each map from X exhibits the n-th term as an n-truncation of the tower Y; it should be an n-truncation of X; affects nothing.
- **Gap** in Kerodon at Corollary 4.9.7.8 (tag 03UR), printed pp. 979–980: the source applies the recognition theorem for essential smallness at an uncountable cardinal λ; it should first pass to a regular cardinal, since that theorem assumes regularity; affects the proof.
- **Misprint** in Kerodon at Corollary 3.6.2.2 (tag 013E), printed p. 583: the source says the evaluation map is continuous by a theorem whose reference is left unresolved, after a sentence missing its verb; it should cite the compact-open evaluation theorem for a compact Hausdorff source; affects nothing.

## For the human reviewers

- **Licence.** About 71% of the locators (1,867 of about 2,630) are to Kerodon (kerodon.net, PDF of 2026-06-25), an online text under revision and not a refereed publication; its reuse licence was not read.
- **Scope.** §1.1–§1.3 are the complements of Kerodon §3.1–§3.3 one to one, and §14.0–§14.4 follow Kerodon §4.9.1–§4.9.8 in order; the needs lines force both orders; no run of layers matches Kerodon's sections.
- **Scope.** This Part cites GeneralizedCohomology §2.1 as a supplier, and this pull request makes GeneralizedCohomology §2.11 (on main) cite this Part for the Joyal structure and `Path ⊣ N^hc`; the dependency check reports no cycle.
- **Scope.** Pull request #2270 adds the same three folders with other texts and its head conflicts with this one in both files of this folder; the description of #5273 says #2270 is to be rebased on it or closed.
