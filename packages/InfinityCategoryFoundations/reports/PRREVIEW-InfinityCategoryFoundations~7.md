# Review of InfinityCategoryFoundations (pull request #5273 at f0bcaf7)
Folder: `TauCetiRoadmap/InfinityCategoryTheory/InfinityCategoryFoundations/`
**Verdict:** needs changes

**Summary.** Changes are needed on one point: §12.4.5 states that a necklace `T` includes into its simplex `Δ[T]` by an inner anodyne map, on a source that proves only a categorical equivalence and through a cancellation property that no section, supplier or library declaration states. Both findings of the previous review are repaired (the layers are no longer Kerodon's sections, and §7.1.1 cites the owner of isofibrations of categories), the fifteen sampled sections agree with Kerodon, HTT and Cisinski at their locators, and `Suggested.lean` elaborates with no statement closing in one tactic. There are four small corrections and no format note, none blocking, and two questions for the human reviewers (Kerodon as main source, the second pull request for this folder).

## R01 (P2) — §12.4.5 claims that `T → Δ[T]` is inner anodyne, which its source does not state and its route does not reach from stated results

The second clause of §12.4.5 (line 10934) reads "and that `T → Δ[T]` is inner anodyne (Dugger–Spivak M, Lemma 9.2)", with the route "the inclusion `Δ[m] ∨ Δ[n] ⊆ Δ[m + n]` being inner anodyne (it contains the spine; §5.0, tag 00JA, and the right cancellation property of inner anodyne maps among monomorphisms containing the spine)". An implementer following it meets a theorem with no owner. Lemma 9.2 of *Mapping spaces in quasi-categories* (arXiv:0911.0469v1; Dugger–Spivak M line 1493) says that `Spi[T] → T → Δ[T]` are both Joyal equivalences and obtains the second by two out of three; it proves inner anodyne only for `Δ[n] ∨ Δ[1] ⊆ Δ[n+1]`. Right cancellation for inner anodyne maps (from `A ⊆ B` and `A ⊆ C` inner anodyne to `B ⊆ C` inner anodyne) is a theorem in its own right; the README has no statement of it (the only cancellation statements are §9.3 for final maps and §12.2.10 for `n`-full functors), the `*Needs:*` line of §12.4.5 lists none, and neither pinned library has it. Containing the spine does not suffice by itself: `Spine[3]` together with the edge `{0, 3}` contains the spine and its inclusion into `Δ[3]` is not even a categorical equivalence.

Either repair is one sentence. (a) State the clause as "is a categorical equivalence", which is what the source gives and all that §12.4.9 uses ("`T̂` is equivalent to `Δ[T]` under `T`"). (b) Keep "inner anodyne" and derive it from §5.6.2: for `m ≥ 1`, `Δ[m] ∨ Δ[n] ⊆ Δ[m + n] = Δ[m − 1] ⋆ Δ[n]` is the pushout-join of `∅ ⊆ Δ[m − 1]` with the left anodyne inclusion `{0} ⊆ Δ[n]`, since `(Δ[m − 1] ⋆ {0}) ∪ Δ[n] = Δ[m] ∨ Δ[n]`; then induct on the number of beads, with §5.6.2 in the `*Needs:*` line.

## C01 — The route of §8.2.4 cites "§3.1.17" twice for pasting and invariance of homotopy cartesian squares

In §8.2.4 (lines 7520–7521): "paste by §3.1.17. By the invariance of §3.1.17 under the levelwise weak equivalence". In this README §3.1.17 is the connectivity of restriction maps of mapping spaces, and Part ModelCategories has no §3.1.17 (its §3.1 ends at §3.1.5). The statements meant are the pasting law and the invariance under levelwise weak equivalences of ModelCategoryTheory, Part ModelCategories §3.2.7, which the `*Needs:*` line of §8.2.4 already lists. Write "Part ModelCategories §3.2.7" in both places.

## C02 — HTT, Def. A.3.3.1 is on p. 870, not p. 867

§8.3.2 (line 7807) cites "(HTT, Def. A.3.3.1, p. 867, …)". The definition stands under the running head "870 APPENDIX" (HTT line 40465); p. 867 belongs to §A.3.2. The other 119 HTT locators with a page agree with the text.

## C03 — Two statements of `Suggested.lean` are short corollaries of pinned Tau Ceti lemmas

`kanComplex_iff_isGroupoid` (§7.1.8, (b) ⇔ (c)) closes in seven tactic lines from `SSet.kanComplex_iff_quasicategory_and_forall_isEquivalence`, `SSet.Edge.isEquivalence_iff_isIso_homotopyCategoryHomMk` and `SSet.HomotopyCategory.homMk_surjective`; the README's route says as much. `rlp_core_map_pullbackObjObjπ` (§7.2.20) follows from the statement before it, `categoricalFibration_pullbackObjObjπ`, by the instance `SSet.CategoricalFibration.fibration_core_map` of `TauCeti/AlgebraicTopology/Quasicategory/CategoricalFibration/Core.lean`, once the fiber product is known to be a quasicategory. Both were checked on a copy of the file. As targets they ask an implementer for little; if they are kept as checks that the definitions fit the library, their docstrings would say so ("a corollary of … and …").

## C04 — §14.0.3 attributes the notation `κ ◁ λ` to the appendix of HTT

Line 12026: "HTT writes κ ≪ λ, and in its appendix κ ◁ λ". In the text read (the author's PDF of April 2017, whose pagination is the printed one) HTT, Def. A.2.6.3, p. 819, writes `κ ≪ τ`, as do §4.2.3 and Lemma 5.4.2.8 (HTT lines 11995, 20076, 38056), and `◁` occurs only for cones. Drop "and in its appendix κ ◁ λ", or name the edition that prints it.

## Verified sound

| Statement | Instances tried | Value on one side | Value on the other | Result / change |
|---|---|---|---|---|
| 3.3 (sampled): §3.3.9, §3.3.11, §3.3.13, §3.3.17, §3.3.18 | n ≤ −2; n = −1; X = ∅; K(A) | `∂Δ[0] = ∅` extends iff X nonempty: contractible; (−1): empty or contractible | Kerodon Def. 3.5.7.1, Ex. 3.5.7.27, 3.5.7.24–26 (26 for n ≥ 0 only) | Agrees; Kerodon lines near Def. 3.5.6.1, 3.5.7.1 read |
| 5.3 (sampled): §5.3.1, §5.3.13, §5.3.18, §5.3.21 | horns `Λ[n, i]`, n = 1; functor to the terminal category | every i has i < n or 0 < i; left covering to a point: only identities | Kerodon Def. 4.2.3.8 (0 ≤ i < n), Cor. 4.2.3.20 | Agrees |
| 5.5 (sampled): §5.5.3, §5.5.8, §5.5.10, §5.5.16 | p = 0, i = 0; q = 0, i = n; X = ∅; `Λ[2, 2]◁` | `d₀(σ₋, σ₊) = σ₊ ∈ Y_{n−1}`; `∅▷ = Δ[0]`, dim 0 | summand `Y_{n−1}`; dim X = −1; square with 2-simplices (v,0,2), (v,1,2) | Agrees; Kerodon Rem. 4.3.3.20, 4.3.3.30, 4.3.5.16 |
| 5.6 (sampled): §5.6.2, §5.6.5, §5.6.8 | `∅ → Δ[0]` with `{1} ⊆ Δ[1]`; inner horn as `Δ[n−1] ∪ (Λ[n−1, i])▷` | pushout-join `Λ[2, 2] ⊆ Δ[2]`: right anodyne, not inner | faces `d_j`, j ≠ i, n contain the cone point; 0 < i ≤ n − 1 | Agrees: anodyne second factor gives right anodyne only, as stated |
| 6.2 (sampled): §6.2.1, §6.2.2, §6.2.13 | X = ∅; retraction `h(s, t)` at s = 0 and on the horn | coordinates sum to 1; `t_j − c(t) = 0` at the minimum | `c = 0`, `λ = 0`, `h = t` on the horn; `c ≤ 1/n` | Retract as stated |
| 7.7 (sampled): §7.7.2, §7.7.5 | i a categorical equivalence | `K × V → K × V ∪ L × U` pushout of a trivial cofibration | two out of three with `K × V → L × V` | Agrees; Cisinski Cor. 3.6.3, 3.6.4, Thm 3.6.8 read |
| 8.2 (sampled): §8.2.21, §8.2.28, §8.2.34 | i′ not a monomorphism; C a Kan complex | square of products a categorical pushout by §8.2.30 | Kerodon Cor. 4.5.5.15: only i a monomorphism | Agrees; C01 on the route of §8.2.4 |
| 8.3 (sampled): §8.3.3, §8.3.7, §8.3.10 | Q = [1] × [1]; `Fun(C/C, D)`; shift `(c_n) ↦ (F_n(c_{n+1}))` | `E`, `E₀ → E`, `E₀₁ → E₀ ×_E E₁`; `C × D` | Kerodon Ex. 4.5.7.7; `F_n : C_{n+1} → C_n` in the tower | Agrees; Kerodon prints `F_{n+1}` (source issue); C02 |
| 9.2 (sampled): §9.2.1, §9.2.3 | X ⊆ X′ over A, G a right fibration | `Fun_{/A}(X, G)` a right fibration over a point: Kan | Cisinski Prop. 4.1.13, Thm 4.1.16, (4.4.8.1), Thm 4.4.14 | Agrees; direction of the map as in the README |
| 10.2 (sampled): §10.2.2, §10.2.4, §10.2.6 | X = ∅; `Δ[0] ⋄ Δ[0]`; s, p on `[m] × [1] × [n]` | Y; `Δ[1]`; `c s = id`, `p ≤ id`, `p ≤ s c` | components of both transformations lie in the collapsed ends | Agrees; HTT pp. 239–241 |
| 10.3 (sampled): §10.3.1, §10.3.5, §10.3.11 | C = Δ[1] | `{0} ×⃗_C {1} = Δ[0]`, `{1} ×⃗_C {0} = ∅` | lifting against `(K ⋄ U) ∪ (K₀ ⋄ V) → K ⋄ V`, second factor left anodyne | Agrees with §10.2.6; HTT pp. 43, 241, 242, 436 |
| 11.1 (sampled): §11.1.1, §11.1.4, §11.1.6, §11.1.7 | n = −1, −2; k = 1, n = −2, X = ∅; k = 5, n = 0, K(ℤ, 2) | `∅ → ∅ × ∅` an equivalence, ∅ not (−2)-truncated | diagonal an equivalence for a 3-truncated complex | Bound k ≤ n + 2 needed and stated; Kerodon prints ≥ in Cor. 3.5.9.17 |
| 12.4 (sampled): §12.4.5, §12.4.10, §12.4.13 | `Spine[3] ∪ {0, 3}`; `Δ[m] ∨ Δ[n]` as a pushout-join | not a categorical equivalence | `(Δ[m−1] ⋆ {0}) ∪ Δ[n]`, `{0} ⊆ Δ[n]` left anodyne | R01; other locators (HTT pp. 72, 88, 89, 93, 94) agree |
| 13.3 (sampled): §13.3.2, §13.3.3 and `exists_isCategoricallyConnective_isNFaithful` | n < 0; n = 0; D = Δ[0] | G = F, H = id an equivalence; essential image | Kerodon Ex. 4.8.7.4–4.8.7.7 | Agrees |
| 14.0 (sampled): §14.0.1–§14.0.7 | T with a greatest element; λ = ℵ₀, ℵ₁; κ finite | cof = 1; `ecf = ℵ₀` twice; `μ^κ < λ` so the clause is vacuous | Kerodon Def. 4.9.3.16, Rem. 4.9.3.17, Prop. 4.9.3.22; HTT Def. A.2.6.3 | Agrees; C04 |
| `IsNFull`, `IsNFaithful`, `IsCategoricallyConnective` | m = 0, 1, 2; n = 0, −1 | π₀ injective and π₁ surjective for m = 2; fully faithful; equivalence | Kerodon Def. 4.8.2.7, Rem. 4.8.3.16, Def. 4.8.5.1 | Same definitions |
| `kanComplex_iff_isGroupoid`, `rlp_core_map_pullbackObjObjπ` | proof from pinned lemmas | seven tactic lines; one instance | no further input | C03 |
| `exists_joyalModelCategory`, `rlp_categoricalAnodyneGenerators_iff`, `isofibrations_iff_categoricalFibration` | `Λ[2, 1] ⊆ Δ[2]`; `{0} → J` | monomorphism and categorical equivalence | `Λ[2, 1]` not fibrant; no lift of the isomorphism | Agrees; existence form, no admitted data |
| `isWeakHomotopyEquivalence_of_isPushout_toSSet_inter`, `…_smallSingularSubcomplex_ι`, `…_unit` | U = X, V = ∅; ι empty | P = Sing(X), φ an isomorphism | X empty | Agrees with §6.3.6, §6.3.7, §6.2.3 |
| `isEssentiallyCardinalSmall_iff`, `isEssentiallyCardinalSmall_of_hasCardinalLT` | ∅; κ points; κ ≤ ℵ₀ | true; false | vacuous; π₀ not small; excluded by the first conjunct | Agrees with §14.3.2, §14.2.4 |
| `categoricalFibration_pullbackObjObjπ`, `categoricalEquivalences_pushoutObjObjι`, `categoricalEquivalences_of_isPushout` | i = id; D = Δ[0] | isomorphism | Tau Ceti `categoricalFibration_pre_app` is the case D = Δ[0] only | Not in the library; agree with §7.2.19, §7.7.2, §7.6.1 |
| `isIso_nerveFunctorCategoryToIhom`, `isWeakHomotopyEquivalence_iff_fiber`, `exists_isPullback_of_anodyneExtensions` | S = ∅; g = id | vacuous on both sides; X′ = X | — | Agree with §1.0.10, §1.3.13, §1.3.16 |
| `isIso_of_isMinimal`, `exists_isMinimal`, `exists_contravariantModelCategory`, `exists_covariantModelCategory`, `isofibrations_of_leftFibration`, `isCategoricalEquivalence_of_…` | J; A = Δ[0]; pt ⊔ pt → pt | two isomorphic vertices: not minimal; fibrant = Kan | not fully faithful, not an equivalence | Agree with §8.1, §9.1.4, §9.1.5, §9.5.6, §12.3.1 |
| §7.1.1 | Codiscrete A ⥤ Codiscrete B; A = ∅ | isofibration iff f surjective or A empty | vacuous for A = ∅; lift forces surjectivity otherwise | Agrees; definition cited from Part AccessibleLimits §3.2.1 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.1.1, §7.1.2 | Part AccessibleLimits §3.2.1 | yes (main) | yes | `Functor.IsIsofibration`, source prescribed; isomorphisms, composites, base changes |
| §8.2.4, §8.2.9–§8.2.12, §8.2.14, §8.2.22 | Part ModelCategories §3.2.2, §3.2.7, §3.3.4, §3.1.2 | yes | yes | homotopy cartesian squares: transposition, pasting, invariance; pullback of a weak equivalence between fibrant objects along a fibration |
| §8.2.32, §8.2.33, §10.2.3 | Part ModelCategories §3.3.3, §3.3.5 | yes | yes | pushouts along cofibrations in a left proper structure; one-leg gluing lemma |
| §8.3.2, §8.3.5, §8.2.19, §7.7.3 | Part ModelCategories §6.1.2, §1.1.1 | yes | yes | injective structure for an accessible model category; Ken Brown for a functor to any category with weak equivalences |
| §12.4.8, §12.4.13 | Part ModelCategories §2.1.4, §2.2.1; Part EnrichedHomotopyTheory §3.1.1, §3.2.2, §4.4.3 | yes | yes | left Quillen criterion; Quillen equivalences; generating cofibrations; Dwyer–Kan structure |
| §8.3.3, §8.3.9 | Part ReedyCategories §4.1.4, §4.2.3 | yes | yes | injective = Reedy for degree-decreasing maps; simplicial objects of a presheaf category with monomorphisms as cofibrations |
| §3.3.11, §3.3.13, §3.3.14, §3.3.17, §3.3.18, §11.1 | Part KanQuillen §5.1.1, §3.2.3, §4.1.1, §4.1.2, §5.1.2 | yes | yes | integer-indexed truncatedness and connectivity (every simplicial set n-connective for n < 0); Whitehead; transitivity |
| §12.4 (H1)–(H5), §9.2.4 | Part KanQuillen §1.4.3, §3.5.1, §3.5.2, §3.5.3, §3.3.2 | yes | yes | diagonals; last-vertex map; Theorem A; simplicial replacement; filtered colimits |
| §6.2.1, §6.2.3, §6.2.4, §6.2.11, §12.4.1 | Part KanQuillen §3.2.3, §6.1.1 | yes | yes | Whitehead; realization-based weak equivalences are the weak homotopy equivalences |
| §9.2.1, §9.2.3, §10.2.4 | Part CylinderModelStructures §2.2.4, §2.2.3, §1.4.4, §2.2.1 | yes | yes | left Quillen criterion with any target; weak equivalences between fibrant objects; class containing representables |
| §7.7.2 | Part MonoidalModelCategories §1.1.1, §2.1.1 | yes | yes | Quillen adjunctions of two variables; cofibrant unit gives the unit axiom |
| §9.2.4, §5.3.4 | Part WeakFactorizationSystems §2.1.1, §2.1.2, §2.1.4 | yes (main) | yes | small object argument; factorization commuting with κ-filtered colimits |
| §7.8, §1.0.4 | Part BousfieldLocalization §2.1.3; EnrichedCategories §7.2.1 | yes | yes | localizations with the same fibrant objects; cocompleteness of small V-categories |
| §6.2.3; §6.2.4, §6.2.8; §6.2.1, §6.2.8 | GeneralizedCohomology §2.1; CharacteristicClasses §1.2b; AlgebraicTopology §8.2, §4.7 | yes (main) | yes | `sSetTopAdj_unit_weakEquivalence`; counit theorem; Kan and cubical comparison; simplicial realizations |
| §1.1 | Part WeakFactorizationSystems §2.1.1, §2.1.2, §2.1.4 | yes (main) | yes | small sets in a locally presentable category have the small object argument and give a weak factorization system; the factorization preserves κ-filtered colimits for κ-presentable sources and targets (used with ℵ₀ for horn inclusions) |
| §5.2 | Part WeakFactorizationSystems §2.1.1, §2.1.2, §2.1.4 | yes (main) | yes | the same three statements, for the inner horn inclusions |
| §5.4 | Part WeakFactorizationSystems §2.1.4 | yes (main) | yes | filtered-colimit-preserving functorial factorization for the left and right horn inclusions, finitely presentable sources and targets |
| §6.1 | AlgebraicTopology §4.7, §4.9 | yes (main) | yes | §4.7: CW structure on the realization, one cell per nondegenerate simplex; §4.9: `\|K × L\|` homeomorphic to `k(\|K\| × \|L\|)`, natural in both |
| §7.4 | Part WeakFactorizationSystems §1.1.1, §1.2.1, §2.1.1 | yes (main) | yes | `I ≤ J.rlp.llp` gives `I.rlp.llp ≤ J.rlp.llp`; pushout-products pass to saturations for an adjunction of two variables; small object argument for the countable generating set |
| §7.6 | Part WeakFactorizationSystems §2.1.4 | yes (main) | yes | functorial factorizations for a regular κ with κ-presentable sources and targets of both generating sets |
| §7.8 | Part AccessibleLimits §3.2.1 | yes (main) | yes | `Functor.IsIsofibration`, the fibrations of the canonical structure on `Cat` |
| §9.5 | Part WeakFactorizationSystems §2.1.1, §2.1.2 | yes (main) | yes | small object argument and the weak factorization system (right anodyne maps, right fibrations) |
| §14.0, Scope | Part CartesianFibrations §7.5, §7.5.8, §7.5.9; Part Straightening §5.8.1 | yes (this pull request) | headings and labels only | consumers named, not suppliers |
| all other sections | 110 distinct labels of 15 roadmaps (about 730 occurrences) | yes, all 110 | not opened beyond the rows above | each matched to a label of the cited README on main or at its open head |

| Previous finding (review at c5f5a3e) | Passage at this head | Disposition |
|---|---|---|
| R01 layers follow Kerodon | fourteen layers; topology gathered in Layer 6, Kerodon §3.5.9 in §11.1, §4.7 and §4.8 split over Layers 11–13, ordinals in §14.0; own headings | Repaired |
| R02 isofibrations of categories | §7.1.1: "The definition is ModelCategoryTheory, Part AccessibleLimits §3.2.1" | Repaired |
| C01 stale references | no reference without the section sign in Layer 6; Scope: "their verification is Layer 7 … and Layer 9" | Repaired (one of the kind remains: C01 above) |
| C02 outer-horn theorem as headline | "The outer-horn theorem these rest on is Tau Ceti's" | Repaired |
| N01 tags absent from the cited section | 523 section-with-tag citations, each tag present in its section | Repaired |
| N02 "(Standard.)", docstring | neither occurs | Repaired |

- Sources: 2,082 Kerodon number–tag pairs matched to statement heads of the cached PDF text (0 mismatches), about 70 read at their lines; 120 distinct HTT locators with a page checked against the running heads (119 agree; C02); 15 Cisinski locators and 21 Dugger–Spivak locators (arXiv:0910.0814v1, arXiv:0911.0469v1) matched to statement heads, Cisinski Cor. 3.6.3, 3.6.4, Prop. 4.1.13, 4.1.14, Thm 4.1.16, 4.4.14, (4.4.8.1), Cor. 4.1.17, 5.3.3 and Dugger–Spivak M Lemma 9.2 read. The README flags no locator as unverified.
- Pinned declarations opened: `TauCeti/AlgebraicTopology/Quasicategory/OuterHorn/Basic.lean`, `…/Quasicategory/HomotopyCategory.lean`, `…/Quasicategory/CategoricalFibration.lean`, `…/CategoricalFibration/Core.lean`, `…/SimplicialSet/Nerve/FunctorCategory.lean`; `Mathlib/CategoryTheory/LocallyCartesianClosed/ExponentiableMorphism.lean`, `Mathlib/Order/Extension/Well.lean`; the Mathlib names of §14.0 (about 100) resolve at the pin. No declaration of the Lean file is in either library.
- Cross-references: every internal `§` reference resolves to a label or section; 523 section-with-tag citations consistent.
- Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line. Outside `TauCetiRoadmap/InfinityCategoryTheory/` the pull request changes only `TauCetiRoadmap/GeneralizedCohomology/README.md`, whose new paragraph cites §1.0.3, §1.0.5, §7.2, §7.3.3, §9.1.4, §9.1.5, §9.6.5, §9.7, §10.3.10, §12.3.1, §12.4.10, §12.4.12, §12.4.13, all present.
- Elaboration: `Suggested.lean` elaborates at the pins, `sorry` the only warning (25 theorems, 10 definitions, no `variable`, no `set_option`). With each `sorry` replaced by `rfl`, `simp`, `infer_instance`, `simp` with the file's definitions unfolded, or `exact?`, none of the 25 closes; C03 records the two short corollaries. The 35 signatures were read against their README statements: same hypotheses and generality.
- Automatic checks: the build and the dependency check pass; the one failed check is set aside below.
- Downstream use: the Joyal model structure exists with the stated classes, 4 clauses: `ModelCategory SSet` → Mathlib; cofibrations → Mathlib `monomorphisms`; weak equivalences → §7.3.3; fibrations → §7.3.5 with §7.6.3 (existence: Part CylinderModelStructures §2.2.1). In Lean: `exists_joyalModelCategory`. Downstream use: a functor of ∞-categories is an equivalence iff fully faithful and essentially surjective, 4 clauses: `SSet.QCat` → Mathlib; equivalence → Tau Ceti `IsCategoricalEquivalence`; fully faithful → Tau Ceti `IsFullyFaithful` through Part KanQuillen §6.1.1; essentially surjective → §12.1.1. Downstream use: `Path ⊣ N^hc` is a Quillen equivalence (the statement GeneralizedCohomology §2.11 takes), 5 clauses: `Path` → §1.0.5; `N^hc` → §1.0.3; Joyal structure → §7.6.1; Dwyer–Kan structure → Part EnrichedHomotopyTheory §4.4.3; Quillen equivalence → Part ModelCategories §2.2.1; not statable at the pins, and the module docstring says so; its route passes through §12.4.5 (R01).

Overlap check: read GeneralizedCohomology, EnhancedDerivedSheaves and WeakFactorizationSystems with AccessibleLimits (main), KanQuillen (#4663), and LimitsAndKanExtensions and CartesianFibrations of #2270. Isofibrations of ordinary categories: Part AccessibleLimits §3.2.1, cited. The Joyal, covariant and contravariant structures and `Path ⊣ N^hc`: this Part, cited by GeneralizedCohomology §2.11 in this pull request. The Kan–Quillen structure, `Ex^∞`, homotopy groups, connectivity, Postnikov sections, Theorem A: KanQuillen, cited. Exponential cofinality, blunt joins, fundamental `n`-groupoids, categorical pushout squares, Mather's cube theorems: stated by no other roadmap on main or at an open head other than #2270. The whole folder is also added by #2270, which the description says this pull request replaces. No second copy on main.

Source independence: 41 passages compared with 4 sources (Kerodon 33, Cisinski 4, HTT 3, Dugger–Spivak 1), none reproduced; the closest are four-clause definitions (§3.3.1 against Kerodon Def. 3.5.6.1; §11.1.4 against Prop. 3.5.9.13), which the mathematics forces. Largest share Kerodon, 2,796 of about 3,070 locators. Contents compared with Kerodon: no run of layers maps one to one onto its sections; Layer 14 has the scope of §4.9 and Layer 10 that of §4.6, each with its sections regrouped around its theorem, and the orders 10 → 11 → 12 → 13 and 12 → 14 are those of the needs lines, as "How to read the build" records (Layer 11 uses Layer 10, Layer 12 uses Layers 10–11, Layer 13 uses Layer 12, Layer 14 uses Layer 12). Nguyen and Joyal's notes were not read.

Research link: the headlines are the foundations of the theory of quasicategories of Joyal and Lurie (Lurie, *Higher Topos Theory*, 2009, Chapters 1–2 and §5.4.1; Cisinski, *Higher Categories and Homotopical Algebra*, 2019, Chapters 3–5; Dugger–Spivak, 2011), prerequisites of the family's Parts on fibrations and straightening and of GeneralizedCohomology §2.11; this rests on the README's References and on the texts as read.

## Not verifiable

- Dugger–Spivak: read in the arXiv first versions only; the numbering of the published articles was not compared.
- Nguyen (arXiv:1908.06879), Joyal's notes, Bousfield–Kan, Hirschhorn, Quillen and Riehl: locators not read against the texts in this round.
- The sections outside the seeded sample and the headlines (about 80% of the README) were checked by locator, by citation and by label, not statement by statement.
- The statements under AlgebraicTopology §4.7, §4.9 and §8.2: headings only.
Automatic checks set aside as false positives: the scanner for TeX subscripts written with braces flags 26 formulas (the slice, fiber-product and face-operator formulas of Layers 2, 3, 5, 6, 7, 10 and of the supplier contracts) that stand inside code spans continued over a line break and render correctly; no such subscript stands outside a code span.

## Source issues

- **Misprint** in Kerodon at Corollary 3.5.9.17 (tag 056G), printed p. 570: the source says the converse holds when k is at least n + 2; it should be when k is at most n + 2, as in Proposition 3.5.9.16 which the proof applies; affects a stated result.
- **Misprint** in Kerodon at Corollary 4.5.7.19 (tag 069F), printed p. 773: the source says the shift functor sends a sequence of objects to the sequence with entries F_{n+1}(C_{n+1}); it should be F_n(C_{n+1}), since F_n runs from C_{n+1} to C_n in the displayed tower; affects nothing.
- **Misprint** in Cisinski at Propositions 4.1.13 and 4.1.14, p. 141 of the author's PDF: the source says that a monomorphism from F to F′ induces a map from the mapping space out of F to the one out of F′; it should be from the one out of F′ to the one out of F, as in the square (4.1.13.1); affects nothing.

## For the human reviewers

- **Licence.** About 91% of the locators (2,796 of about 3,070) are to Kerodon (kerodon.net, PDF of 2026-06-25), an online text under revision and not a refereed publication; its reuse licence was not read.
- **Scope.** Pull request #2270 adds the same three folders with other texts and its head conflicts with this one in both files of this folder; the description of #5273 says #2270 is to be rebased on it or closed.
