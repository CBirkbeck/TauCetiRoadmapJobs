# Review of BousfieldLocalization (pull request #5440 at 73d024a)
Folder: `TauCetiRoadmap/ModelCategoryTheory/BousfieldLocalization/`
**Verdict:** accepted

**Summary.** Accepted: no finding. The head is the one the previous review read, so its four small corrections and two format notes all stand unrepaired and are raised again; none blocks. Reread from scratch, the two headline theorems (the localized model structure of §2.1.1 and Dugger's presentation theorem of §3.3.3–§3.3.4) are stated correctly in the README and in `Suggested.lean`, every locator checks against HTT §A.3.7 and Dugger's two papers, and every cited supplier section exists and states what is used. One point is left for the humans: roadmaps of the InfinityCategoryTheory family in #2270 cite these theorems under a Part name that does not exist.

## C01 — The Conventions and the supplier contract say `SSet.IsWeakHomotopyEquivalence` is only on Tau Ceti `main` after the pin, but the pinned Tau Ceti declares it

A reader checking the contract is sent to a revision that is not the pin and told the pinned library lacks a declaration it has. The manifest pins Tau Ceti at `f98bd9c`, and `TauCeti/AlgebraicTopology/SimplicialSet/WeakHomotopyEquivalence.lean` there declares `class SSet.IsWeakHomotopyEquivalence` (Kerodon's definition, by bijections on `π₀` of mapping spaces into Kan complexes). `Suggested.lean` uses it and its module docstring says so correctly. The README still reads "at Tau Ceti `main` after the pinned revision, see the supplier contracts" (Conventions, line 46) and "At Tau Ceti `main` after the pinned revision `2fd255d`" (From Tau Ceti, line 381).

Drop the revision clause in both places, for example "`SSet.IsWeakHomotopyEquivalence` (Tau Ceti, `TauCeti/AlgebraicTopology/SimplicialSet/WeakHomotopyEquivalence.lean`)".

## C02 — The third Check after §3.3.4 (line 338) says "the last clause of §3.3.1", but it tests the second clause

The Check shows that the point with trivial `ℤ/2`-action is not a filtered colimit of cofibrant objects, which bears on the homotopy colimit over `C ↓ X`, the second of the three clauses of §3.3.1. The last clause is the one on functorial factorizations between `λ`-presentable objects. Write "The second clause of §3.3.1".

## C03 — Four *Needs* lines, and the locator of §3.3.2, omit inputs their routes use

An implementer working from these lines is not told of the following inputs. No statement changes; the repair is to add the sections and locators.

- **§3.3.2 (line 314).** Passing from the homotopy colimit of §3.3.1 to the derived counit is Dugger II, Cor. 4.4 with Props 4.2 and 4.6: both proofs of Prop. 3.3 begin "by Corollary 4.4" and use Prop. 4.6 (DuggerPresentations lines 448–455 and 557–571). The locator names neither, and the *Needs* line omits Part ModelCategories §3.1.1, §3.1.4 and §6.2.2.
- **§3.2.2 (line 275).** That the right adjoint preserves fibrations needs the copower of the homotopically constant `Γ(c)` against a horn inclusion to be a trivial cofibration, an induction over simplices with the gluing lemma as in the route of §1.1.5. The line omits Part ModelCategories §3.2.6 and §3.3.5.
- **§3.3.3 (line 321).** Its locator, Dugger II Prop. 3.2, uses that `λ`-filtered colimits of weak equivalences of the localized structure are weak equivalences, replacement functors preserving `λ`-filtered colimits, and that the right adjoint `R` preserves `λ`-filtered colimits (DuggerPresentations lines 211–232). The line omits §3.3.1, Part ModelCategories §4.1.2 and Part AccessibleLimits §7.1.2.
- **§1.1.3 (line 100).** The equivalence uses that a Kan fibration which is a weak homotopy equivalence is a trivial fibration: Part KanQuillen §2.3.2.

## C04 — The description says the pull request is the approved state of #4661–#4667, but its last commit changes this folder after that state

The description says "This PR collects the state of these pull requests when they were approved and merged into a single PR against the main branch", and lists differences only for MonoidalModelCategories and ReedyCategories. Commit 73d024a changes this folder's `Suggested.lean` (18 lines): the weak homotopy equivalences become Tau Ceti's `SSet.IsWeakHomotopyEquivalence`, and the module docstring follows. A reader comparing with #4667 needs to know.

One sentence would do: "On top of that state, one commit makes the `Suggested.lean` files of EnrichedHomotopyTheory and BousfieldLocalization use Tau Ceti's `SSet.IsWeakHomotopyEquivalence` directly."

## N01 — `Suggested.lean` imports two other roadmaps' `Suggested` modules (lines 4–5)

The house form is Mathlib modules and individual `TauCeti.*` modules only. Options: import `TauCeti.AlgebraicTopology.SimplicialSet.WeakHomotopyEquivalence` directly, and state the short definitions `IsModelCategoryOver`, `IsCombinatorialModel` and the class of weak homotopy equivalences used by `levelwiseWeakEquivalences` (line 198) in this file.

## N02 — The first headline theorem calls the set of maps `S`; the rest of the README calls it `T`

README lines 17–19 use `S`, §2.1.1 onwards `T`; one letter throughout would help. The names of the five theorems of `Suggested.lean` appear nowhere in the README, so a prose statement is matched to its formal one only through the Lean docstrings.

## Previous findings

The previous review read this same head and had no finding. Its remarks, at this head:

- C01 (README says the Tau Ceti class is missing at the pin; lines 46, 381): not repaired. Raised again as C01.
- C02 ("the last clause of §3.3.1", line 338): not repaired. Raised again as C02.
- C03 (missing inputs of §3.3.2, §3.2.2, §3.3.3, §1.1.3): not repaired. Raised again as C03.
- C04 (the description and commit 73d024a): not repaired. Raised again as C04.
- N01 (imports of sibling `Suggested` modules), N02 (`S` against `T`, theorem names): not repaired. Raised again.
- Its source issue on HTT's "if and only iff" is withdrawn: the text reads "if and only if `f` is", and the extraction dropped a space.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions Check, `T = {∂Δ[n+1] ⟶ Δ[0]}`, `n ≥ 1` | Kan `Z`; `Z = B(ℤ/2)`, `n = 1` | `Z ⟶ Map(∂Δ[n+1], Z)` w.e. iff fibres `Ωⁿ(Z, z)` contractible iff `π_m = 0`, `m ≥ n`; `B(ℤ/2)`: `π₁ ≠ 0`, not local | true | none |
| Conventions Check, `T = ∅` | any `A` | all objects local; local equivalences = maps inverted by `RMap(−, Z)` for all `Z` = weak equivalences | true | none |
| Conventions Check, localization of sets | trivial vs injective–surjective structure | cofibrations: all maps vs injections; differ | true | none |
| §1.1.1, replacement of `T` | `t : X ⟶ Y` arbitrary | `X' ⟶ X` cofibrant replacement, `X' ⟶ Y' ⟶ Y` cofibration then trivial fibration; arrow isomorphic to `t` in the homotopy category | true | none |
| §1.1.2 (HTT Lemma A.3.7.1) | `T = ∅`, simplicial sets; `Λ²₁ ⊆ Δ[2]`, `∂Δ[1] ⊆ Δ[1]` | horn: restriction is a trivial fibration for Kan `Z`; boundary: `Z^{Δ[1]} ⟶ Z × Z` not surjective for `Z` two points | both sides agree | none |
| §1.1.3 | `n = 0`; `T = {∂Δ[2] ⊆ Δ[2]}`, `Z = B(ℤ/2)` | `n = 0` gives surjectivity on vertices of `Map(Y,Z) ⟶ Map(X,Z)`; nontrivial loop has no filler, and `B(ℤ/2)` is not local | agrees | C03 |
| §1.1.4 (HTT Cor. A.3.7.2) | which side is left proper | proof applies Lemma A.3.7.1 in the target of `F`; HTT: "Assume that B is left proper"; README: "left proper target" | matches | none |
| §1.1.5 | `K = Δ[n]`; `K = ∂Δ[1]` | `Δ[n] ⊙ Y ⟶ Y` w.e. between cofibrants, so `F(Δ[n] ⊙ t)` w.e. by two of three; `F(∂Δ[1] ⊙ t) = Ft ⊔ Ft` | true | none |
| Headline §2.1.1 / `exists_leftBousfieldLocalization` | `T = ∅`; simplicial sets, `T = {∂Δ[2] ⊆ Δ[2]}` | `∅`: `N = MA` satisfies all six clauses; second: fibrant objects = homotopy-discrete Kan complexes, `∂Δ[2] ⊆ Δ[2]` becomes a weak equivalence | true, non-vacuous | none |
| §2.1.1 route, simplicial clause | mono `K ⟶ L` against local trivial cofibration `i` | `Map(j □ i, Z)` is the pullback-power of `K ⟶ L` against the trivial fibration `Map(i, Z)`: trivial fibration | true | none |
| §2.1.2 / `exists_localizedModelCategory` | `S = ⊥`; fifth clause with `i` only an `S`-equivalence | `⊥`: fibrant local = Kan, local equivalences = Tau Ceti's class; fifth clause asks `i` w.h.e. (enrichment over Kan–Quillen), correct | true | none |
| §2.1.3 | two localizations with equal fibrant objects | same cofibrations and fibrant objects force equal structures (Part ModelCategories §2.3.2) | true | none |
| §2.2.1 | `F = id`, `T = {∂Δ[2] ⊆ Δ[2]}`, `B = A`; `B = T⁻¹A` | `B = A`: `LF(t) = t` not iso, and id not Quillen from `T⁻¹A`; `B = T⁻¹A`: both hold | both directions agree | none |
| §2.2.2 (HTT Prop. A.3.7.4) | `T`, `T ∪ {∂Δ[3] ⊆ Δ[3]}` | local objects 0-truncated in both; structures equal | agrees | none |
| §2.2.3 | same `T` | homotopy category = sets; left adjoint `π₀` | true | none |
| Layer 2 Check (Postnikov) | `n = 0`, `X = ∂Δ[2]` | image of `∂Δ[2]` in its 0-coskeleton is `∂Δ[2]`, `π₁ = ℤ`; localization is `π₀ = ∗` | true | none |
| §3.1.1 | two resolutions `Γ₁`, `Γ₂` | factor `Γ₁ ⊔ Γ₂ ⟶ cγ` as Reedy cofibration then trivial fibration: zigzag `Γ₁ ⟶ Γ₃ ⟵ Γ₂` | true | none |
| §3.1.2, cofibrant values | `ℤ/2`-simplicial sets, point with trivial action | `Δ[0] ⊙ X = X` not cofibrant, so not Reedy cofibrant; hypothesis needed | true | none |
| §3.2.2, Yoneda composite | `X = y c` | coend of `(Δ[0])_n · Γ(c)(n)` is `Γ(c)(0)` | true | none |
| §3.2.2 Check (`ℤ/2`) | `Γ = Δ[•]`, `Γ''`; `X = Δ[1]` trivial action | `Γ''(0) = ∗`, latching maps injective, `Γ''(n)` contractible; values `Δ[1]` (`H₂ = 0`) and suspension of `B(ℤ/2)` (`H₂ = ℤ/2`) | true | none |
| §3.3.1 | Dugger II Props 2.3, 4.7(ii), 7.2, 7.3 | "arbitrarily large `λ`" is implied by the source's "sufficiently large" | true | none |
| §3.3 Check on §3.3.1 | projective `ℤ/2`-simplicial sets | cofibrant ⇒ free; filtered colimit of free is free; point not free | true | C02 |
| §3.3.2, general case | `A` with weak-equivalence cofaces and codegeneracies | `A ⟶ c(A(0))` is levelwise a codegeneracy composite, a weak equivalence; matches Dugger II §6.2 | true | C03 |
| Headline §3.3.3 / `exists_isQuillenEquivalence_localization` | `C = ∅`; `M` = simplicial sets, `C = ∗` | `C = ∅`: presheaves terminal, forces `M` homotopically trivial, no cheap witness; `C = ∗`: `N` Kan–Quillen, `L = id` | non-vacuous | none |
| §3.3.4 / `exists_isQuillenEquivalence_simplicial`, `_leftLinear` | witness `B = M`, `L = id` | fails: `M` need not be left proper, and `B : Type (u+1)` against `M : Type u'`; Dugger's `L X = ∫ X(c) ⊙ c` is left linear | not trivial | none |
| `IsLeftProperModel`, `mapSpaceMap`, `IsQuillenEquivalence` | argument order, direction | `g` is the cobase change of `f` along the cofibration `i`; `mapSpaceMap i : Map(Y,−) ⟶ Map(X,−)`; adjunct form of Part ModelCategories §2.2.1 | correct | none |
| "From Tau Ceti" contract | pin in the manifest | pin `f98bd9c` declares the class; README says "after the pinned revision `2fd255d`" | out of date | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | MonoidalModelCategories §3.1.1 | yes | yes | simplicial model category |
| §1.1.1 | MonoidalModelCategories §3.2.1 | yes | yes | derived hom objects |
| §1.1.1 | MonoidalModelCategories §5.1.2 | yes | yes | `π₀` of mapping spaces |
| §1.1.2 | KanQuillen §2.3.2 | yes | yes | Kan fibration + w.h.e. = trivial |
| §1.1.2 | ModelCategories §3.3.1 | yes | yes | left proper |
| §1.1.2 | MonoidalModelCategories §3.1.2 | yes | yes | `Under X` simplicial |
| §1.1.3 | MonoidalModelCategories §3.1.1 | yes | yes | hom-object form of the axiom |
| §1.1.4 | ModelCategories §2.1.1 | yes | yes | Quillen adjunction |
| §1.1.4 | MonoidalModelCategories §3.3.1 | yes | yes | simplicial adjunction |
| §1.1.5 | ModelCategories §1.1.1 | yes | yes | K. Brown's lemma |
| §1.1.5 | ModelCategories §1.1.4 | yes | yes | detection in the homotopy category |
| §1.1.5 | ModelCategories §2.1.3 | yes | yes | derived adjunction |
| §1.1.5 | ModelCategories §2.4.1 | yes | yes | `− ⊙ Y` left Quillen |
| §1.1.5 | ModelCategories §3.2.6 | yes | yes | transfinite gluing |
| §1.1.5 | ModelCategories §3.3.5 | yes | yes | gluing lemma, one-sided legs |
| §1.1.5 | MonoidalModelCategories §3.1.1 | yes | yes | action |
| §1.1.5 | MonoidalModelCategories §5.1.2 | yes | yes | mapping spaces |
| §1.1.5 | EnrichedCategories §4.2.1 | yes | yes | tensors |
| §2.1.1 | ModelCategories §3.3.1 | yes | yes | left proper |
| §2.1.1 | ModelCategories §4.1.1 | yes | yes | combinatorial |
| §2.1.1 | ModelCategories §4.1.3 | yes | yes | weak equivalences accessible |
| §2.1.1 | ModelCategories §4.2.1 | yes | yes | solution-set condition |
| §2.1.1 | ModelCategories §4.2.2 | yes | yes | Smith's theorem; hypotheses match the route |
| §2.1.1 | WeakFactorizationSystems §2.1.2 | yes | yes | small object argument |
| §2.1.1 | WeakFactorizationSystems §2.1.3 | yes | yes | accessible factorization |
| §2.1.1 | AccessibleLimits §6.2.1 | yes | yes | preimage accessibly embedded |
| §2.1.2 | KanQuillen §1.2.1 | yes | yes | Kan–Quillen structure |
| §2.1.2 | KanQuillen §1.2.2 | yes | yes | combinatorial, left proper |
| §2.1.2 | MonoidalModelCategories §5.1.1 | yes | yes | simplicial sets monoidal model |
| §2.1.3 | ModelCategories §2.1.1 | yes | yes | left Quillen |
| §2.1.3 | ModelCategories §2.3.2 | yes | yes | uniqueness |
| §2.2.1 | ModelCategories §2.1.3 | yes | yes | derived adjunction |
| §2.2.1 | ModelCategories §2.1.4 | yes | yes | fibrations between fibrant objects |
| §2.2.3 | ModelCategories §2.1.3 | yes | yes | derived adjunction |
| §2.2.3 | MonoidalModelCategories §5.1.2 | yes | yes | `π₀ Map` |
| Layer 2 Check | KanQuillen §5.1.2 | yes | yes | Postnikov section |
| §3.1.1 | ReedyCategories §4.1.3 | yes | yes | Reedy model structure |
| §3.1.2 | MonoidalModelCategories §3.1.1 | yes | yes | action left Quillen |
| §3.1.2 | MonoidalModelCategories §5.2.1 | yes | yes | `Δ[•]` Reedy cofibrant |
| §3.2.1 | ModelCategories §6.1.2 | yes | yes | projective structure |
| §3.2.1 | ModelCategories §6.1.3 | yes | yes | generators |
| §3.2.1 | ModelCategories §6.1.4 | yes | yes | left proper |
| §3.2.1 | EnrichedHomotopyTheory §5.1.1 | yes | yes | simplicial; hom objects cofibrant |
| §3.2.1 | MonoidalModelCategories §5.1.1 | yes | yes | |
| §3.2.1 | KanQuillen §1.2.2 | yes | yes | |
| §3.2.2 | ReedyCategories §4.2.1 (i) | yes | yes | weighted colimit left Leibniz |
| §3.2.2 | ModelCategories §1.1.1 | yes | yes | C03: gluing sections missing |
| §3.3.1 | ModelCategories §3.1.1 | yes | yes | homotopy colimit |
| §3.3.1 | ModelCategories §3.1.4 | yes | yes | |
| §3.3.1 | ModelCategories §4.1.2 | yes | yes | accessible replacements |
| §3.3.1 | ModelCategories §4.1.3 | yes | yes | |
| §3.3.1 | ModelCategories §6.2.2 | yes | yes | `Lcolim` |
| §3.3.2 | ModelCategories §4.1.2 | yes | yes | C03: homotopy-colimit sections missing |
| §3.3.3 | ModelCategories §2.2.1 | yes | yes | adjunct form; C03 |
| §3.3.4 | MonoidalModelCategories §3.3.1 | yes | yes | `Functor.LeftLinear` |
| §3.3.4 | EnrichedCategories §4.2.2 | yes | yes | comparison maps |
| §3.3.4 | EnrichedCategories §6.2.2 | yes | yes | free cocompletion |

- Downstream use: §2.1.1 (the README's first headline), 8 clauses: simplicial model category → MonoidalModelCategories §3.1.1 (`IsModelCategoryOver`, adjointness binders); left proper → ModelCategories §3.3.1 (`IsLeftProperModel`); combinatorial → ModelCategories §4.1.1 (`IsCombinatorialModel`); small set → Mathlib `MorphismProperty.IsSmall`; mapping spaces → `mapSpace`, `mapSpaceMap`; local objects and equivalences → §1.1.1; weak homotopy equivalences → Tau Ceti `SSet.IsWeakHomotopyEquivalence`; model structure and fibrant objects → Mathlib `ModelCategory`, `IsFibrant`.
- Downstream use: §3.3.3–§3.3.4 (second headline), 8 clauses: combinatorial `M` → ModelCategories §4.1.1; small `C` → §3.3.1, §3.3.2; `U C` → §3.2.1 (`projectiveCofibrations`, `levelwiseWeakEquivalences`); `L ⊣ R` → §3.1.1, §3.2.2; derived counit → §3.3.2; `T⁻¹(U C)` → §2.1.1 (Lean: the combinatorial-localization form, §2.2.2); Quillen equivalence → ModelCategories §2.2.1 (`IsQuillenEquivalence`); simplicial → MonoidalModelCategories §3.3.1 (`Functor.LeftLinear`).
- Downstream use: InfinityCategoryFoundations §7.8.4 in #5273 cites §2.1.3 (localization of a model structure): 1 clause → §2.1.3, present with that subject.
- Elaboration: `lake env lean` on `Suggested.lean`, exit 0, five `sorry` warnings (lines 85, 143, 205, 218, 236) and nothing else. `#check @name` for all 14 declarations in one scratch file: each type agrees with its README statement; `mapSpace`, `mapSpaceMap`, `IsFibrantLocal` keep the action and adjointness binders. Nothing changed. One-tactic probe (`rfl`, `trivial`, `simp`, `infer_instance`, `exact ⟨_, rfl⟩`, `aesop`) on a scratch copy: all five theorems fail; no padding.
- Source locators checked against the text: every locator of the README, the seeded sample included: HTT lines 42070–42420 (§A.3.7 through Prop. A.3.7.9); DuggerUniversal lines 193–286, 398–454, 1075–1132; DuggerPresentations lines 37–41, 129–141, 192–261, 322–456, 486–572, 590–649.
- Library declarations opened at the pins: Tau Ceti `SSet.IsWeakHomotopyEquivalence` (`AlgebraicTopology/SimplicialSet/WeakHomotopyEquivalence.lean`); Mathlib `MorphismProperty.isLocal` (`CategoryTheory/ObjectProperty/Local.lean`), `ObjectProperty.isLocal` (`CategoryTheory/Localization/Bousfield.lean`), `MorphismProperty.isRightAdjoint_ι_isLocal` (`CategoryTheory/Presentable/OrthogonalReflection.lean`), `Functor.LeftLinear` (`CategoryTheory/Monoidal/Action/LinearFunctor.lean`). Neither library has a model-categorical Bousfield localization, left properness or Quillen equivalences at the pins.
- Cross-roadmap citations resolved: the 57 rows above; ModelCategories, AccessibleLimits and WeakFactorizationSystems are identical on main and at this head, the other Parts were read at this head. None missing. No change outside the pull request's own folders.
- Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks report only the header imports (N01).
- Overlap check: read PresentableInfinityCategories and DerivedInfinityCategories (#2270), InfinityCategoryFoundations (#5273), ModelCategories, AccessibleLimits and the ModelCategoryTheory index (main and this head). Shared objects: left Bousfield localization and Dugger's theorem; owner is this roadmap (ModelCategories on main hands Bousfield localization to it); #2270 and #5273 consume and do not restate. Nothing is owned twice.
- Source independence: 16 passages compared with 3 sources, none shared beyond forced terms (longest common run six words, "left proper combinatorial simplicial model category"); largest share DuggerPresentations, 18 of 43 locators (HTT 14, DuggerUniversal 11); contents compared with DuggerPresentations §§1–8: independent (§3.3.1 draws on its §§2, 4, 7, §3.3.2 on §§5–6, §3.3.3 on §3, in the order the *Needs* lines force); Layers 1–2 against the single section HTT §A.3.7, with §1.1.5, §2.1.2, §2.1.3, §2.2.3 the roadmap's own.
- Research link: Layer 3 is Dugger's presentation theorem (Dugger 2001, both papers); with Layers 1–2 (HTT §A.3.7) it is what Lurie uses in HTT, Prop. A.3.7.6 to identify presentable ∞-categories with combinatorial simplicial model categories, planned in PresentableInfinityCategories §8.1 (#2270). Rests on the sources read and that README.

## Not verifiable

- Hovey, *Model categories*, Cor. 5.1.4, which the route of §3.2.2 reaches through Dugger I §9.5 ("citing Hovey"): no text in the cache; the step was checked by its argument, not at the locator.
- The published versions (Adv. Math. 164; the printed HTT): the README states that it cites the arXiv versions and the author's PDF of 9 April 2017, which are the texts read.

Automatic checks set aside as false positives: none.

## Source issues

- **Misprint** in HTT at §A.3.7, opening definition of a localization (p. 905): the source says conditions (C), (W), (F) concern a morphism of a category `C` never introduced; it should be the category underlying both `A` and `A′`; affects nothing.
- **Misprint** in DuggerUniversal at Def. 3.2 (p. 9): the source says the natural weak equivalence goes to the constant cosimplicial object on `X`, an object of the indexing category; it should be the constant object on `γ(X)`; affects nothing.
- **Misprint** in DuggerPresentations at the proof of Lemma 6.3 (p. 11): the source says latching maps are factored as cofibrations followed by trivial cofibrations; it should be cofibrations followed by trivial fibrations; affects nothing.
- **Misprint** in DuggerPresentations at the end of the proof of Lemma 6.3 (p. 12): the source says `f∗` goes from the homotopy colimit over `C ↓ X` to that over `CR ↓ X`; it should be the reverse, as in the statement; affects nothing.

## For the human reviewers

- PresentableInfinityCategories (README lines 1114, 1126) and DerivedInfinityCategories in #2270 cite "ModelCategoryTheory, Part EnrichedLocalization" for these theorems; no such Part exists on main or in an open pull request. The objects are this roadmap's §1.1.1, §2.1.1, §3.3.3–§3.3.4.
- `Suggested.lean` imports the `Suggested` modules of Parts KanQuillen and MonoidalModelCategories (lines 4–5), added by the same pull request; whether a family member may do so is a rule of the repository.
- HTT is cited from the author's PDF of 9 April 2017 on the author's page, not from the published book; the README says so under References.
