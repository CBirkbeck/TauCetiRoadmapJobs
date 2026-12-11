# Review of ReedyCategories (pull request #5440 at 73d024a)
Folder: `TauCetiRoadmap/ModelCategoryTheory/ReedyCategories/`
**Verdict:** needs changes

**Summary.** Needs changes, for one finding. §2.1.1 and §2.1.2 plan as new targets the colimit weighted by a set-valued weight, its cocontinuity in the weight, and the formula for left Kan extensions as weighted colimits. The pinned Tau Ceti already proves all three, and the roadmap does not cite them. The mathematics of the stated results, the sampled locators and the five Lean statements all hold at their stated generality. There are four small corrections and one format note, none blocking. One fact about the main source is left for the human reviewers.

## R01 (P2) — §2.1.1 and §2.1.2 restate a weighted colimit and a Kan-extension formula that the pinned Tau Ceti already proves

As written, an implementer of Layer 2 would build a second weighted-colimit API next to the one in the library. The Scope section (line 585) and the supplier contracts (`### From Tau Ceti`, line 616) say nothing about the existing one. They list only Mathlib's weighted limits and Tau Ceti's matching maps.

Here is what the pinned Tau Ceti (`f98bd9c`) contains:
- `TauCeti/CategoryTheory/Elements/WeightedColimit/Basic.lean` defines `CategoryTheory.Functor.Elements.colimitWithWeight P : (C ⥤ Type w) ⥤ A`. For a presheaf `P : Cᵒᵖ ⥤ A` it is the colimit of `P` over the opposite of the category of elements of the weight, and it is functorial in the weight. The same file proves `isColimitMapCoconeColimitWithWeight`: the construction sends colimits of weights to colimits.
- `.../WeightedColimit/BaseChange.lean` adds `mapWeightedColimit`, functoriality in the weight and the presheaf together.
- `.../Elements/WeightedPresheaf.lean` proves `CategoryTheory.Functor.LeftExtension.weightedPresheafIso`. A pointwise left Kan extension of `P` along `F.op` is, naturally in the object `X`, the colimit weighted by `D(X, F −)`.

Take `C = Aᵒᵖ` and `F = u.op`. Then these are three things the README plans: §2.1.1's `W ∗_A X` ("the colimit of `X` over the category of elements of `W`"), its cocontinuity in the weight, and §2.1.2's "left Kan extension along `u : A ⥤ B` is the weighted colimit by `B(u −, −)`".

The smallest repair touches §2.1.1 and §2.1.2, the Scope's "Already in the library" sentence and `### From Tau Ceti`:
- Name these declarations as what the library provides, with the translation `C = Aᵒᵖ`.
- Keep as targets only what they lack: the weighted colimit as a bifunctor in weight and diagram, cocontinuity in the diagram, `A_a ∗_A X = X(a)`, the two adjunctions, the functor tensor product of a general bifunctor, and Fubini.

## C01 — The module docstring of `Suggested.lean` says Tau Ceti has no set-weighted colimits

Lines 21–23 say the cell presentation "needs weighted colimits by set-valued weights and their Leibniz tensors over the groupoids `G(n)` (README §2.1.1, §2.3.1), which neither Mathlib nor Tau Ceti has." Tau Ceti has `colimitWithWeight` (R01). What neither library has is that colimit as a bifunctor in weight and diagram, together with its Leibniz tensors over `G(n)`. The headline remains not statable at the pins, but for that narrower reason.

Suggested wording: "needs the weighted colimit by set-valued weights as a bifunctor in weight and diagram, with its Leibniz tensors over the groupoids `G(n)` (README §2.1.1, §2.3.1); Tau Ceti's `colimitWithWeight` is functorial in the weight only."

## C02 — The *Needs:* line of §2.2.1 omits the product weak factorization system

Riehl, Ex. 3.7, defines the projective and injective systems as pullbacks over `∏_{ob A} M`. The lifting theorem cited (Part WeakFactorizationSystems §4.2.3) therefore lifts an accessible weak factorization system on that product along restriction to objects. That product system and its accessibility are Part WeakFactorizationSystems §1.1.3 and §3.2.3. Part ModelCategories §6.1.1 cites §3.2.3 for the same step. Add both to the *Needs:* line (line 172).

## C03 — The Scope section does not mention GeneralizedCohomology §G2.11

GeneralizedCohomology is on main. Its §G2.11 (README lines 1179–1185) says, for Mathlib's `ReedyStructure`: "Construct their Reedy model structures, latching/matching objects and functorial frames on the Bergner model and its ordinary projective diagram models". These are instances of §3.2.1 and §4.1.3 here. A reader cannot tell from this README how the two plans relate. EnrichedCategories and MonoidalModelCategories, in this same pull request, each note their own G2.11 overlap.

One sentence in Scope would settle it: "GeneralizedCohomology §G2.11 constructs the Reedy model structures and latching and matching objects for Mathlib's `ReedyStructure` on diagrams in the Bergner model and its projective diagram models; these are instances of §3.2.1 and §4.1.3."

## C04 — §2.3.3 restricts to groupoids what its source proves for any small category

§2.3.3 states the two Leibniz pairings for the functor tensor product only over a groupoid `G`. Riehl, Cor. 3.17 (i) and Prop. 3.16, prove them for any small `A` (and `B`), with the same proof. The roadmap develops a general library. The statement would read for a small category `A`, with the groupoid case `G(n)` named as the one Layers 5 and 6 use.

## N01 — `Suggested.lean` imports another roadmap's module

Line 4 is `public import TauCetiRoadmap.ModelCategoryTheory.ModelCategories.Suggested`. It supplies `IsAccessibleModel` for the two theorems of §6.1.3. The house form allows Mathlib and `TauCeti.*` modules only, and the members of this family on main import Mathlib alone. One option is to write the hypothesis of Part ModelCategories §4.1.1 out in the two signatures. The other is to keep the import if the maintainers allow imports within the family.

## Previous findings

The previous review (of the same folder content under #4661) had no findings and no small corrections.
- N01 (the import of Part ModelCategories' module) — not repaired: line 4 is unchanged; restated as N01 above.
- The earlier human-review bullet about #2269 no longer applies: that pull request is not among the open roadmap pull requests.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §1.1.1, §1.1.4, `ReedyData`, `exists_reedyStructure` | group `G ≠ 1`, `W₁ = W₂` all maps | `ReedyData` holds; `𝟙` has one factorization `(g, g⁻¹)` per element `g`, so no `ReedyStructure`; the iso-is-identity hypothesis excludes it | true, hypothesis needed | none |
| §1.1.4, `exists_of_reedyStructure` | iso `f` in Mathlib's strict structure | `𝟙 = (i ≫ i'')(p'' ≫ p')` against `(𝟙, 𝟙)` forces equal degrees, `f = 𝟙`; `inf_eq`, `deg_eq_of_iso` follow | true | none |
| §1.1.2 | `A × B`, `(f, g)`, `f` iso, `g` non-invertible in `B→` | lex degree `(deg a, deg b) < (deg a, deg b')`; sum in `ℕ` rises too | true | none |
| §1.1.3 and its Check | finite sets, `{1,2} ⟶ {1}` | through `{1}`: 1 factorization; through `{1,2}`: 4, each mapped to the first by the constant map; through `∅`: none; degree 1 | true | none |
| §1.1.5, `ActsFreelyOn…`, orbit Check | `O(ℤ/2)`, all maps raising; finite sets | swap `θ` on `G/1`, `f : G/1 ⟶ G/G`: `θ ≫ f = f`, `θ ≠ 𝟙`, (D→) fails; `A←` = isos, (D←) holds | true (Shulman Ex. 8.24) | none |
| §1.1.5, uniqueness of comparison iso | two comparisons `e, e'` | `θ = e'⁻¹e` fixes `i ∈ A←`; (D←) gives `e = e'` | true | none |
| §2.1.1 | `W = A_a`; `W = 1`; adjunction | `∫^b A(b,a)·X(b) = X(a)`; `1 ∗ X = colim X`; `m^{W(a)}` covariant in `a` | true; Tau Ceti `colimitWithWeight` at `C = Aᵒᵖ` | R01 |
| §2.1.2 | weight of `Lan_u X` at `b` | `a ↦ B(u a, b)` contravariant; `weightedPresheafIso` with `F = u.op` has weight `D(X, F −) = B(u −, b)` | true, already proved | R01 |
| §2.2.1, Check of 2.3 | (injections, surjections), `A` a group | generators `∅ ⟶ G`; left maps injections with free complement (Shulman Lemma 8.4) | true; route needs product system | C02 |
| §2.3.2, Check of 2.3 | `S ↪ T` with `ℓ ∈ L`; `∅ ⟶ S` with `i` | Leibniz tensor `id ⊔ (T∖S)·ℓ ∈ L`; `S·i`, coproduct of copies of `i` | true | none |
| §2.3.3 | Riehl Cor. 3.17 (i) | pairings (inj, proj), (proj, inj) hold for every small `A`; README states groupoids only | true, narrower | C04 |
| §3.1.1, §3.1.3 | finite sets, `a = {1,2}` | constant `{1,2,3} ⟶ {1,2}`: degree 1, in `∂A_a`, source degree 3; finality also needs §1.1.3, which is listed | true | none |
| §3.1.4 route | pairs `(u, v)` through `a` of degree `n` | `uv` has degree `n` iff `u ∈ A→`, `v ∈ A←`; such pairs differ by an iso, equal mod `G(n)` | true; fills Riehl's "??" step | none |
| §3.2 Checks, `latchingMap`, `matchingMap` | `Δ` at `[1]`; `Δᵒᵖ` at `[1]`; a group | `{d⁰, d¹}` discrete: `X[0] ⊔ X[0]`; over `s⁰`: `X[0]`; simplicial: `X_0`, `X_0 × X_0`; group: initial, terminal | true | none |
| §3.3.1, §3.3.3 | object `x` against degree `n` | `deg x < n`: cell iso; `= n`: complement `Iso(a,x)`, cell `ℓ_x f`; `> n`: `G(n)` free on `A→(a,x)` exactly under (D→) | true | none |
| §4.1.1–§4.1.3, `exists_reedy_modelCategory` | span `1 ⟵ 0 ⟶ 2`, degrees `(1,0,2)`, `(0,1,2)` | `L₂ = X(0)`, `L₀ = L₁ = ∅`: the Check's spans; `(0,1,2)`: all maps raise, Reedy = projective | true (Riehl Thm 5.8) | none |
| §4.2.2 Checks | cosimplicial; simplicial in Set (inj, surj, all maps) | surjections out of `[n]`, `n ≥ 1`, have terminal `[n] ⟶ [0]`; `π₀(∂Δ[1]) = 2 ⟶ 1` not injective | true | none |
| §5.1 Checks, §5.2.1, §5.2.2 | `A = G`; strict `A`; cells `T ⊗_{G(k)} ℓ_k` | `G`: Reedy = projective / injective; projective `ℓ_k` with injective `T` in `L`; injective `ℓ_k` needs `T` free, i.e. (D→) | true | none |
| §6.1.2 route, projective half | (D←) only | `L_a f` trivial cofibration by induction and §2.3.3; pushout, 2-of-3 make `ℓ_a f` a weak equivalence; fibrations by factorization, retract | true without (D→) | none |
| §6.1.3, both Lean theorems | `A = G`, `W₁ = W₂` all maps; orbit category | `matchingIndex` empty, `reedyFibrations` = levelwise fibrations = projective on `M^G`; orbit: (D→) fails, injective not asserted | true | none |
| §6.2.1, Check of 6.2 | `A = G`, constant weight | `∅ ⟶ 1` injective-left always, projective-left iff `G = 1`; colimit = orbits, left Quillen on projective `M^G` (Riehl Ex. 9.4) | true | none |
| §6.2.2, headline not in Lean | Riehl Thm 7.1 with `B = 1`, Cor. 8.6, Ex. 3.12 | pairings (proj, inj), (inj, proj); trivial cofibrations need Prop. 8.5, so dualizability, which the statement has | true | none |
| §3.3.1, headline not in Lean | Riehl Cor. 4.21 | stage-`n` cell `(∂A^n ↪ A^n) ∗̂_{G(n)} ℓ̂_n f`; first stage `X ∪_∅ ∅ = X` | true; docstring reason partly wrong | C01 |
| Scope against GeneralizedCohomology §G2.11 | Reedy structure on `J ⥤` Bergner model | G2.11 builds it for Mathlib's `ReedyStructure`; §4.1.3 gives it for every model category | instance, unmentioned | C03 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions (target) | ModelCategories §6.1.2 | yes, main | yes | projective and injective structures on `D ⥤ M`, `M` accessible |
| §2.2.1 | WeakFactorizationSystems §3.2.1 | yes, main | yes | accessible systems |
| §2.2.1 | WeakFactorizationSystems §4.2.3 | yes, main | yes, given the product system | C02 |
| §2.2.1 | WeakFactorizationSystems §4.2.4 | yes, main | yes | generators of right-lifted systems |
| §2.3.1 | WeakFactorizationSystems §1.2.1 | yes, main | yes | two-variable calculus |
| §4.1.5 | ModelCategories §2.1.1 | yes, main | yes | Quillen functors |
| §4.2.1 | ModelCategories §2.4.1 | yes, main | yes | initial objects from cocontinuity, as the route says |
| §4.2.2 | ModelCategories §2.1.1, §3.1.4 | yes, main | yes | homotopy colimits by a model structure on diagrams |
| §4.2.3 | ModelCategories §6.1.2 | yes, main | yes | injective structure |
| Check of 4.2 | ModelCategories §3.2.1 | yes, main | yes | projective structure on spans |
| §5.1.4 | WeakFactorizationSystems §1.1.2 | yes, main | yes | lifting classes along adjunctions |
| §6.1.1 | ModelCategories §4.1.1 | yes, main | yes | accessible model categories |
| §6.1.2 | ModelCategories §6.1.2 | yes, main | yes | structures on `M^{G(n)}` |
| §6.1.4 | ModelCategories §2.1.1, §6.1.2 | yes, main | yes | |
| §6.2.1 | ModelCategories §2.1.1 | yes, main | yes | |
| §6.2.2 | ModelCategories §2.4.1 | yes, main | yes | |
| §6.2.3 | ModelCategories §1.1.1, §2.4.1, §3.1.4 | yes, main | yes | K. Brown's lemma in derivability form |
| Scope | MonoidalModelCategories §5.2.1–§5.2.4 | yes, this pull request | yes | deferral, not a supplier |

Downstream use: §4.1.3 (consumed by KanQuillen, MonoidalModelCategories, BousfieldLocalization), 7 clauses: strict Reedy category → Mathlib `ReedyStructure`; small index → `SmallCategory`; model category with small limits and colimits → Mathlib `ModelCategory`, `HasLimitsOfSize`; latching and matching maps → §3.1.3, §3.2.1 (`latchingMap`, `matchingMap`); Reedy classes → §4.1.1 (`reedyCofibrations`, `reedyFibrations`); levelwise weak equivalences → Mathlib `MorphismProperty.functorCategory`; the model structure → Mathlib `ModelCategory`.

Downstream use: §6.1.3 (consumed by MonoidalModelCategories), 8 clauses: Reedy category with automorphisms → §1.1.1 (`ReedyData`); (D←), (D→) → §1.1.5; accessible model category → ModelCategories §4.1.1 (`IsAccessibleModel`); projective Reedy fibrations → §6.1.1 (`reedyFibrations`); injective Reedy cofibrations → §6.1.1 (`reedyCofibrations`); structures on `M^{G(n)}` → ModelCategories §6.1.2; levelwise weak equivalences → Mathlib; the model structure → Mathlib `ModelCategory`.

Downstream use: §6.2.2 (headline; not in Lean, docstring reason checked), 6 clauses: left Quillen bifunctor → ModelCategories §2.4.1; two-variable adjunction → Mathlib `ParametrizedAdjunction` through WeakFactorizationSystems §1.2.1; functor tensor product → §2.1.1; dualizable → §1.1.5; projective and injective Reedy structures → §6.1.3; Leibniz pairings → §2.3.1, §5.2.3.

- Source locators checked against the text:
  - Riehl: about 60 statement numbers and the pages 3, 7, 13, 14–15, 16, 21, 22, 32, 33, 34, across Defs 2.1–8.2, Lemmas 3.10–6.10, Props 3.16–8.5, Thms 4.15–9.2, Cors 3.17–9.3, Exs 2.9–9.4, Rems 2.12–8.1 and (8.4).
  - Berger–Moerdijk: 12, namely Def. 1.1, Rems 1.2, 1.3, p. 6, Thm 1.6, Cor. 1.7, Ex. 1.8 (e), Lemmas 4.4, 4.7, 6.2, 6.4, Prop. 6.5.
  - Shulman: 3, namely Lemma 8.4, Rem. 8.10, Ex. 8.24.
  - HTT: 7, namely Def. A.2.9.1, Cor. A.2.9.15, Prop. A.2.9.19 (p. 841), Exs A.2.9.21, A.2.9.22, Rem. A.2.9.23, Def. A.3.1.1.
- Library declarations opened at the pins:
  - Mathlib: `Reedy/Basic.lean` (`ReedyStructure` fields), `Reedy/SimplexCategory.lean` (epis, monos, `ℕ`), `Weighted/HasWeightedLimit.lean` (`weightedLimObjObj` is the limit over elements), `Weighted/PreservesLimit.lean`, `PullbackObjObj.lean`, `Core.lean`, `Shapes/End.lean`, `KanExtension/Adjunction.lean`, `ModelCategory/Basic.lean` (`mk'`), `WeakFactorizationSystem.lean`.
  - Tau Ceti: `SimplicialObject/Matching.lean`, `Elements/WeightedColimit/{Basic,BaseChange,Diagram}.lean`, `Elements/WeightedPresheaf.lean`.
  - `IsAccessibleModel` in Part ModelCategories' `Suggested.lean` on main.
- Cross-roadmap citations resolved: 12 supplier sections on main (table above). Consumers' citations of this roadmap resolve: KanQuillen, MonoidalModelCategories and BousfieldLocalization in this pull request, and InfinityCategoryFoundations (§4.1.4, §4.2.3).
- Elaboration: `lake env lean` on `Suggested.lean` gives 5 `sorry` warnings and nothing else. `#check @name` for all 14 declarations in one scratch file shows no lost section binder; each type matches its README statement.
- One-tactic probe (`simp`, `rfl`, `infer_instance`, `aesop`) on the 5 theorems: none closes.
- Dependency check output: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`.
- Automatic checks: one hit, the import form (N01); the targeted build passes. Nothing outside this pull request's folders changes.

Overlap check: read ModelCategories, WeakFactorizationSystems and the family index on main; Straightening, PresentableInfinityCategories, CartesianFibrations, LimitsAndKanExtensions and PresheavesAndCompletions (#2270) and InfinityCategoryFoundations (#5273), all open; EnrichedCategories (this pull request); and GeneralizedCohomology on main. Shared objects:
- Reedy model structures: owner this roadmap. ModelCategories defers them here. Straightening and PresheavesAndCompletions (#2270) cite them as Part ModelCategories §7.4–§7.7, a numbering main does not have.
- Set-weighted colimits: owner this roadmap, since EnrichedCategories cedes them. Tau Ceti already has them (R01).
- Reedy structures on Bergner-model diagrams: GeneralizedCohomology §G2.11 plans instances of §4.1.3 (C03).

Source independence: 13 passages compared with 4 sources (Riehl, Berger–Moerdijk, HTT, Shulman). No shared wording beyond forced definitions and terms; the longest shared run is "isomorphisms preserve the degree". Largest share Riehl, 87 of 116 locator numbers.

Contents compared with Riehl's table of contents: independent. The mapping is not one to one:
- Layer 1 ↔ §4 (first part) plus §8, placed before Layer 2 ↔ §§2–3.
- Layer 3 ↔ §4 plus Rem. 8.1; Layer 4 ↔ §5.
- Layer 5 ↔ §§6–7 plus Prop. 8.3; Layer 6 ↔ §§8–9.
- Three merges and one reordering. The order 2 → 3 → {4, 5} → 6 is forced by the *Needs:* lines of §3.3.1, §4.1.3, §5.1.2 and §6.1.2. Layers 4 and 5 are independent.

Research link: Layer 6 is the generalized Reedy model structure of Berger–Moerdijk 2011 (Thm 1.6), which they apply to dendroidal spaces and Γ-spaces (Ex. 1.8 (b), Ex. 2.8). Layers 3 and 5 are Riehl's 2017 cell presentations, after Riehl–Verity 2014. Layer 4 is HTT Prop. A.2.9.19. Rests on the README's references and the four texts read.

## Not verifiable

- Hovey, *Model Categories*, Thm 5.2.5 (§4.1.3): no legal copy read (AMS monograph). Riehl Thm 5.8 and HTT Prop. A.2.9.19 cover the statement, and both were read.
- Tau Ceti's `colimitWithWeight`, `isColimitMapCoconeColimitWithWeight` and `weightedPresheafIso` were read in source at the pin, not elaborated: their object files are not built in this checkout.
- Sub- and superscripts of Riehl's boundary notation are lost in the text read. The variance in §5.1.4 and in §6.1.2 was settled by typing.

Automatic checks set aside as false positives: the two leads that `ReedyData.exists_reedyStructure` and `ReedyData.exists_of_reedyStructure` occur nowhere. Both are declared in this roadmap's `Suggested.lean`; the lead searched only the pinned libraries.

## Source issues

- **Misprint** in Riehl at Def. 2.7, p. 7: the source calls the weighted colimit both a functor tensor product and a functor cotensor product; the second should read weighted limit; affects nothing.
- **Misprint** in Riehl at Prop. 5.4 (ii), p. 21: for a map Reedy in the right class, the relative matching maps are said to lie in the left class; it should be the right class; affects nothing.
- **Gap** in Riehl at the proof of Prop. 4.13, p. 17: that the top map of (4.14) is a pointwise monomorphism is deferred to a section and remark printed as "??", to be taken on faith; it should argue that orbits of a `G(n)`-stable subset inject; affects the proof.
- **Misprint** in Riehl at Lemma 6.5, p. 25: the matching functor of Rem. 6.3, written `M•X` there, is renamed `R•X` in the statement and proof; it should be `M•X`; affects nothing.
- **Misprint** in Riehl at Ex. 5.13, p. 23: the colimit condition is phrased as the category having fibrant objects; it should be fibrant constants, the term just defined; affects nothing.
- **Misprint** in HTT at Prop. A.2.9.19, p. 841: condition (WF) is said to characterize fibrations; it should characterize trivial fibrations; affects nothing.

## For the human reviewers

- Scope: the source with the largest share of locators (Riehl, *Inductive presentations of generalized Reedy categories*, 87 of 116) is an unpublished preprint dated 15 February 2017, on the author's page. The main theorems are also in Berger–Moerdijk (Math. Z. 269, 2011) and HTT App. A.2.9, both cited.
