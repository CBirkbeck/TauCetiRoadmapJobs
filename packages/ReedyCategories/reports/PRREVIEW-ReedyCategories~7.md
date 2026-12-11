# Review of ReedyCategories (pull request #5440 at c25c312)
Folder: `TauCetiRoadmap/ModelCategoryTheory/ReedyCategories/`
**Verdict:** needs changes

**Summary.** Needs changes, for one finding: §3.3.3 says that the cell of §3.3.1 in degree `n`, at an object of degree `n`, is the relative latching map, where it is the coproduct of that map with an identity, so only a pushout of it. The six remarks of the previous review are all repaired, and the rest of the mathematics, the sampled locators and the five Lean statements hold as stated. There are two small corrections and one format note, none blocking. One fact about the main source is left for the human reviewers.

## R01 (P2) — §3.3.3 identifies the cell at an object of degree `n` with the relative latching map, but the cell also carries an identity summand

An implementer who formalizes the middle clause of §3.3.3 (line 306), "and is the relative latching map of `f` at `x` when it equals `n`", is asked for an isomorphism of arrows that does not exist. The third clause of the same sentence already says "a pushout of", which is the form the middle clause needs too.

The component at `x` of the cell `(∂A^n ⟶ A^n) ∗̂_{G(n)} ℓ̂_n f` splits as the identity of `∂A^n(x) ∗_{G(n)} Y_n` plus `A→(−, x) ∗_{G(n)} ℓ̂_n f` (Riehl, Rem. 8.1, p. 32, first display). When `deg x = n` the second summand is `ℓ̂_x f`, but the first is not initial in general. Take the simplex category, `x = [1]`, `n = 1`: the maps `[1] ⟶ [1]` of degree 0 are the two constants, so the cell at `[1]` is `id_{Y[1] ⊔ Y[1]} ⊔ ℓ̂_{[1]} f`. In sets with `Y[1]` non-empty this is not isomorphic to `ℓ̂_{[1]} f` as an arrow. The clause for degree less than `n` is right: there the whole cell is an identity.

The smallest repair is in that clause: "and is the coproduct of an identity with the relative latching map of `f` at `x`, hence a pushout of it, when it equals `n`". Nothing that uses §3.3.3 (§4.1.2, §5.2.1, §5.2.2, §6.1.2) needs more than the pushout form.

## C01 — §2.1.2 names Fubini for weighted colimits without stating it

§2.1.2 (line 165) reads "Prove Fubini for weighted colimits. (Standard.)". It is a target, and §3.3.1 needs it, but the reader is not told which isomorphism is meant or in which variables it is natural. What §3.3.1 uses is the one in the proof of Riehl's Cor. 4.21: for `V : Aᵒᵖ × B ⥤ Type`, `W : Bᵒᵖ ⥤ Type` and `X : A ⥤ M`, `(W ∗_B V) ∗_A X ≅ W ∗_B (V ∗_A X)`, naturally in `W`, `V` and `X`, with the external product `(U × V) ∗_A X ≅ U · (V ∗_A X)` as the case `B = 1`. Stating that sentence in §2.1.2, with the locator (Riehl, proof of Cor. 4.21; Prop. 2.4 (i) for the Leibniz form), would make the target definite.

## C02 — No *Needs:* line names the Kan-extension formula that the supplier contract lists

The contract `### From Tau Ceti` lists `LeftExtension.weightedPresheafIso` (line 648), and the Scope cites the formula it proves, but no target says it uses it. The target that does is §4.1.5: "the `n`-skeleton `sk_n X = sk_n A ∗_A X` is the composite of restriction with its left adjoint" is that formula applied to the inclusion of the objects of degree at most `n`, together with Riehl's Def. 4.6. Its *Needs:* line (line 355) lists §3.1.5, §3.3.1, §4.1.3 and Part ModelCategories §2.1.1 only. Add Tau Ceti `Functor.LeftExtension.weightedPresheafIso` there.

## N01 — In the description, the sentence opening the ReedyCategories list is glued to the last MonoidalModelCategories bullet

"`ModelCategoryTheory/ReedyCategories` differs from the approved state of #4661 in the following ways:" stands at the end of the bullet on the realization headline, so the four ReedyCategories bullets read as a continuation of the MonoidalModelCategories list. A blank line before that sentence fixes it. The four bullets themselves agree with the head.

## Previous findings

- R01 (the weighted colimit and the Kan-extension formula restated) — repaired. §2.1.1 now reads "The first is assembled from Tau Ceti's weighted colimits, read with `C = Aᵒᵖ`", §2.1.2 keeps only Fubini, and the Scope and `### From Tau Ceti` name the four declarations.
- C01 (docstring on Tau Ceti lacking weighted colimits) — repaired: "Tau Ceti's `CategoryTheory.Functor.Elements.colimitWithWeight` is a functor of the weight alone".
- C02 (*Needs:* of §2.2.1) — repaired: the line now lists Part WeakFactorizationSystems §1.1.3 and §3.2.3.
- C03 (GeneralizedCohomology §G2.11) — repaired: the Scope has the sentence "these are instances of §4.1.3 and §3.2.1".
- C04 (§2.3.3 for groupoids only) — repaired: it is stated for "a small category `B`", with "Layers 5 and 6 use the case of the groupoids `G(n)`".
- N01 (import of another roadmap's module) — repaired: the file imports Mathlib only and writes the accessibility hypothesis out; it agrees field by field with `IsAccessibleModel` of Part ModelCategories on main.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §1.1.1, §1.1.4, both Lean comparisons | group `G ≠ 1`; iso `e` in a Mathlib `ReedyStructure` | `G`: `𝟙` has `|G|` factorizations, no `ReedyStructure`. Mathlib: `𝟙 = (i ≫ i'')(p'' ≫ p')` forces equal degrees, `e = 𝟙` | true; hypothesis needed | none |
| §1.1.2 | product, `(f, g)` with `f` iso, `g` non-invertible | lexicographic degree `(d, e) < (d, e')`; sum in `ℕ` rises | true (BM Rem. 1.3, p. 6) | none |
| §1.1.3 and Checks of 1.1 | finite sets, `{1,2} ⟶ {1}`; constant and identity on `{1,2}` | through `{1}`: 1; through `{1,2}`: 4; through `∅`: 0; identity: 2 factorizations, swapped | true | none |
| §1.1.5, Lean predicates, orbit Check | `O(G)` all maps raising; all maps lowering; finite sets | raising: `G/1 ⟶ G/G` fixed by `Aut(G/1) = G`, (D→) fails, (D←) holds; lowering: `N(K)/K` free on `G/K`, both hold | true (BM 1.8 (e), Shulman Ex. 8.24) | none |
| §2.1.1 | `W = A_a`; `W = 1`; Tau Ceti signatures | `X(a)`; `colim X`; `colimitWithWeight P : (C ⥤ Type w) ⥤ A`, `mapWeightedColimit (𝟭 C) α φ` | true; names exist at pin | none |
| §2.1.2 | what §3.3.1 uses | `(W ∗_B V) ∗_A X ≅ W ∗_B (V ∗_A X)` | not stated | C01 |
| §2.2.1 | restriction to objects, both adjoints | projective: right-lifted, generators `A^a · i`; injective: left-lifted; product system from §1.1.3, §3.2.3 | true (Riehl Ex. 3.7) | none |
| §2.3.2, §2.3.3, Checks of 2.3 | `∅ ⟶ S` with `i`; Prop. 3.16 (i), (ii) | `S · i`; pairings (proj, inj ⟶ proj), (inj, proj ⟶ inj) on `M^B` | true for any small `B` | none |
| §3.1.1, §3.1.3, `latchingIndex` | triangle `u = u' k`, `u, u' ∈ A→` | `k = k→ k←`; `(k←, u' k→)` Reedy factorization of `u`, so `k←` iso, `k ∈ A→`: full subcategory of `Over` is right | true | none |
| §3.1.4 route | pairs `(g, h)` through degree `n` | composite has degree `n` iff `g ∈ A←`, `h ∈ A→`; such pairs agree up to `G(n)` | true | none |
| §3.2 Checks, `latchingMap`, `matchingMap` | `Δ` at `[1]`; `Δᵒᵖ` at `[1]`; group | `X[0] ⊔ X[0]`, `X[0]`; `X_0`, `X_0 × X_0`; index empty: initial, terminal | true | none |
| §3.3.1 | variance of the cell | `ℓ̂_n f` covariant in `G(n)`, `A^n` contravariant: tensor defined; dual cotensor with `A_n` | true (Riehl Cor. 4.21) | none |
| §3.3.3 | `Δ`, `x = [1]`, `n = 0, 1, 2` | `n = 2`: identity; `n = 1`: `id_{Y[1] ⊔ Y[1]} ⊔ ℓ̂_{[1]} f`, not `ℓ̂_{[1]} f`; `n = 0`: coproduct over the two vertices | middle clause false | R01 |
| §4.1.1–§4.1.4, `exists_reedy_modelCategory` | span, degrees `(1,0,2)` and `(0,1,2)`; HTT `J_L = J` | `L_2 = X(0)`, `L_0 = L_1 = ∅`; all raising: projective; all lowering: injective | true (Riehl Thm 5.8) | none |
| §4.1.5 | `sk_n X` against `t_! t^* X` | equal by the Kan formula at `b`: colimit over maps of degree ≤ `n` into `b` | true; formula not in *Needs:* | C02 |
| §4.2.1–§4.2.3 and Checks | cosimplicial; simplicial sets as `Set^{Δᵒᵖ}` | epis out of `[n]`: terminal `[n] ⟶ [0]` for `n ≥ 1`, empty for `n = 0`; `π₀(∂Δ[1]) = 2 ⟶ 1` | true | none |
| §5.1, §5.2 and Checks | `A = G`; strict `A`; (D→) at `deg x > n` | `G`: latching initial, Reedy = projective, injective; `G(k)` free on `A→(a, x)`, cell a coproduct of `ℓ̂` | true (Riehl 6.8–6.14, 8.3) | none |
| §6.1.2 route | (D←) alone; (D→) alone | projective cofibration half by §2.3.3 and induction, no freeness (BM Lemma 5.3); fibration half by §5.2.2, factorization, retract | true with one half each | none |
| §6.1.3, two Lean theorems | `A = G`; orbit category | `matchingIndex` empty: fibrations levelwise, projective on `M^G`; orbit: (D→) fails, injective not asserted | true (BM Thm 1.6, Riehl Cor. 8.6) | none |
| §6.1.4 | identity functor both ways | Reedy fibrations levelwise under (D←); projective Reedy cofibrations levelwise (§5.2.1) | true | none |
| §6.2.1–§6.2.3, Check of 6.2 | `A = G`, constant weight | `∅ ⟶ 1`: injective left always, projective left iff `G = 1`; colimit = orbits | true (Riehl Thms 9.1, 9.2, Ex. 9.4) | none |
| Headlines not in Lean (§3.3.1, §6.2.2) | pinned libraries | no left Quillen bifunctor, no functor tensor product as a bifunctor in either library | docstring reasons hold | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | ModelCategories §6.1.2 | yes, main | yes | projective and injective structures, `M` accessible |
| §2.2.1 | WeakFactorizationSystems §1.1.3 | yes, main | yes | system on a product of categories |
| §2.2.1 | WeakFactorizationSystems §3.2.1 | yes, main | yes | accessible systems |
| §2.2.1 | WeakFactorizationSystems §3.2.3 | yes, main | yes | accessibility under small products |
| §2.2.1 | WeakFactorizationSystems §4.2.3 | yes, main | yes | left- and right-lifting |
| §2.2.1 | WeakFactorizationSystems §4.2.4 | yes, main | yes | generators `I.map F` |
| §2.3.1 | WeakFactorizationSystems §1.2.1 | yes, main | yes | two-variable calculus |
| §4.1.5 | ModelCategories §2.1.1 | yes, main | yes | Quillen functors |
| §4.2.1 | ModelCategories §2.4.1 | yes, main | yes | initial objects from cocontinuity, as the route says |
| §4.2.2 | ModelCategories §2.1.1, §3.1.4 | yes, main | yes | homotopy colimits from a model structure on diagrams |
| §4.2.3 | ModelCategories §6.1.2 | yes, main | yes | injective structure |
| Check of 4.2 | ModelCategories §3.2.1 | yes, main | yes | projective structure on spans |
| §5.1.4 | WeakFactorizationSystems §1.1.2 | yes, main | yes | `(I.map F).rlp` |
| §6.1.1 | ModelCategories §4.1.1 | yes, main | yes | accessible model categories |
| §6.1.2 | ModelCategories §6.1.2 | yes, main | yes | structures on `M^{G(n)}` |
| §6.1.4 | ModelCategories §2.1.1, §6.1.2 | yes, main | yes | |
| §6.2.1 | ModelCategories §2.1.1 | yes, main | yes | |
| §6.2.2 | ModelCategories §2.4.1 | yes, main | yes | |
| §6.2.3 | ModelCategories §1.1.1, §2.4.1, §3.1.4 | yes, main | yes | K. Brown's lemma |
| Scope | MonoidalModelCategories §5.2.1–§5.2.4 | yes, this pull request | yes | deferral, not a supplier |
| Scope | GeneralizedCohomology §G2.11 | yes, main | yes | instances, not a supplier |

Downstream use: §4.1.3 (consumed by KanQuillen, MonoidalModelCategories, BousfieldLocalization), 7 clauses: strict Reedy category → Mathlib `ReedyStructure`; small index → `SmallCategory`; model category with small limits and colimits → Mathlib `ModelCategory`, `HasLimitsOfSize`, `HasColimitsOfSize`; latching and matching maps → §3.1.3, §3.2.1 (`latchingMap`, `matchingMap`); Reedy classes → §4.1.1 (`reedyCofibrations`, `reedyFibrations`); levelwise weak equivalences → Mathlib `MorphismProperty.functorCategory`; the model structure → Mathlib `ModelCategory`.

Downstream use: §6.1.3 (consumed by MonoidalModelCategories), 8 clauses: Reedy category with automorphisms → §1.1.1 (`ReedyData`); (D←), (D→) → §1.1.5; accessible model category → ModelCategories §4.1.1, written out with Mathlib `IsLocallyPresentable`, `Functor.IsAccessible`; projective Reedy fibrations → §6.1.1 (`reedyFibrations`); injective Reedy cofibrations → §6.1.1 (`reedyCofibrations`); structures on `M^{G(n)}` → ModelCategories §6.1.2; levelwise weak equivalences → Mathlib; the model structure → Mathlib `ModelCategory`.

Downstream use: §6.2.2 (headline; not in Lean, docstring reason checked), 6 clauses: left Quillen bifunctor → ModelCategories §2.4.1; two-variable adjunction → WeakFactorizationSystems §1.2.1; functor tensor product → §2.1.1; dualizable → §1.1.5; projective and injective Reedy structures → §6.1.3; Leibniz pairings → §2.3.1, §5.2.3.

- Source locators checked against the text: Riehl, every statement number and page the README cites (Defs 2.1–8.2, Lemmas 3.10–6.10, Props 2.4–8.5, Thms 4.15–9.2, Cors 3.17–9.3, Exs 2.9–9.4, Rems 2.12–8.1, (8.4); pages 3, 9–10, 13, 14–15, 16, 22, 25–26, 32, 33, 34); Berger–Moerdijk, 14 (Def. 1.1, Rems 1.2, 1.3, p. 6, Thm 1.6, Cor. 1.7, Ex. 1.8 (e), Lemmas 4.4, 4.7, 5.2–5.5, Prop. 5.6, Lemmas 6.2, 6.4, Prop. 6.5); Shulman, 3; HTT, 8.
- Library declarations opened at the pins: Mathlib `Reedy/Basic.lean` (`ReedyStructure` fields), `Reedy/SimplexCategory.lean`, `Weighted/HasWeightedLimit.lean`, `Weighted/PreservesLimit.lean`, `Shapes/End.lean`, `PullbackObjObj.lean`, `Core.lean`, `KanExtension/Adjunction.lean`, `ModelCategory/Basic.lean`, `WeakFactorizationSystem.lean`; Tau Ceti `Elements/WeightedColimit/Basic.lean`, `BaseChange.lean`, `Elements/WeightedPresheaf.lean`, `SimplicialObject/Matching.lean`. Every name in the two library contracts exists there.
- Cross-roadmap citations resolved: 14 supplier sections on main (table above); the consumers' citations of this roadmap (§2.1.1, §3.2.1, §4.1.3, §4.1.4, §4.1.5, §4.2.1, §4.2.3, §5.2.2, §6.1.3, §6.1.4, §6.2.3) all exist at this head.
- Elaboration: `lake env lean` on `Suggested.lean` gives 5 `sorry` warnings and nothing else. `#check @name` for all 14 declarations in one probe file: no section binder lost, each type matches its README statement.
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `trivial`, `tauto`) on the 5 theorems: none closes.
- Dependency check output: `depcheck: 29 roadmaps, 123 edges, 0 problem(s)`.
- Automatic checks: all passed, with one note on the bare `import Mathlib`; the targeted build passes. Nothing outside this pull request's folders changes.

Overlap check: read ModelCategories, WeakFactorizationSystems and the family index on main; Straightening, PresentableInfinityCategories, LimitsAndKanExtensions, CartesianFibrations and PresheavesAndCompletions (#2270), InfinityCategoryFoundations (#5273) and the folders #5417 touches, all open; EnrichedCategories (this pull request); GeneralizedCohomology on main. Shared objects:
- Reedy model structures: owner this roadmap; ModelCategories defers them here. The Parts of #2270 cite them as Part ModelCategories §7.4–§7.7, a numbering main does not have; InfinityCategoryFoundations cites §4.2.3 here.
- Set-weighted colimits as bifunctors: owner this roadmap, built on Tau Ceti's; EnrichedCategories cedes them.
- Reedy structures on Bergner-model diagrams: GeneralizedCohomology §G2.11 plans instances, and the Scope says so.

Source independence: 13 passages compared with 4 sources (Riehl, Berger–Moerdijk, HTT, Shulman), none shared beyond forced definitions; the longest shared run is "isomorphisms preserve the degree". Largest share Riehl, about 93 of 124 locator numbers. Contents compared with Riehl's table of contents: independent. Layer 1 ↔ §4 (first part) with Def. 8.2, placed before Layer 2 ↔ §§2–3; Layer 3 ↔ §4; Layer 4 ↔ §5; Layer 5 ↔ §§6–7 with Prop. 8.3; Layer 6 ↔ §§8–9: three merges and one reordering, and the order 2 → 3 → {4, 5} → 6 is forced by the *Needs:* lines of §3.3.1, §4.1.3, §5.1.2 and §6.1.2.

Research link: Layer 6 is the generalized Reedy model structure of Berger–Moerdijk 2011 (Thm 1.6), applied there to Γ-spaces and dendroidal objects (Exs 1.8 (b), 2.8). Layers 3 and 5 are Riehl's 2017 cell presentations, after Riehl–Verity 2014. Layer 4 is HTT Prop. A.2.9.19. Rests on the README's references and the four texts read.

## Not verifiable

- Hovey, *Model Categories*, Thm 5.2.5 (§4.1.3): no legal copy read. Riehl Thm 5.8 and HTT Prop. A.2.9.19 cover the statement, and both were read.
- Tau Ceti's `colimitWithWeight`, `mapWeightedColimit`, `isColimitMapCoconeColimitWithWeight` and `weightedPresheafIso` were read in source at the pin, not elaborated.
- Sub- and superscripts of Riehl's boundary notation are lost in the text read; the variance in §3.3.1, §5.1.4 and §6.1.2 was settled by typing.

Automatic checks set aside as false positives: the leads that the two comparison theorems of §1.1.4 occur nowhere (they are declared in this roadmap's own Lean file, and the lead searched only the pinned libraries), and the leads that 14 declarations lost a category instance (the instance is in each elaborated type, printed with other universe names).

## Source issues

- **Misprint** in Riehl at Def. 2.7, p. 7: the source calls the weighted colimit both a functor tensor product and a functor cotensor product; it should say the weighted limit is the cotensor product; affects nothing.
- **Misprint** in Riehl at Rem. 4.24, p. 19: the cell in the displayed square is labelled as an inclusion of the boundary into itself; it should be the boundary into the representable; affects nothing.
- **Gap** in Riehl at the proof of Prop. 4.13, p. 17: that the top map of (4.14) is a pointwise monomorphism is deferred to a section and remark printed as "??"; it should argue that orbits of a `G(n)`-stable subset inject; affects the proof.
- **Misprint** in Riehl at Prop. 5.4 (ii), p. 21: for a map Reedy in the right class, the relative matching maps are said to lie in the left class; it should be the right class; affects nothing.
- **Misprint** in Riehl at Ex. 5.13, p. 23: the colimit condition is phrased as the category having fibrant objects; it should be fibrant constants, the term used two lines later; affects nothing.
- **Misprint** in Riehl at Lemma 6.5, p. 25: the matching functor of Rem. 6.3 is written with the letter R in the statement and proof; it should be the letter M; affects nothing.
- **Misprint** in Riehl at the proof of Prop. 6.14, p. 29: the cells of the boundary are referred to by the number of the strict-case display (5.5); it should be (6.15); affects nothing.
- **Misprint** in HTT at Prop. A.2.9.19, p. 841: condition (WF) is said to characterize fibrations; it should characterize trivial fibrations; affects nothing.

## For the human reviewers

- Scope: the source with the largest share of locators (Riehl, *Inductive presentations of generalized Reedy categories*, about 93 of 124) is an unpublished preprint dated 15 February 2017, on the author's page. The main theorems are also in Berger–Moerdijk (Math. Z. 269, 2011) and HTT App. A.2.9, both cited.
