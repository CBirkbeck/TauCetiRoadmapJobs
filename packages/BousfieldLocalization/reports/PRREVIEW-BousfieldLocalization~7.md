# Review of BousfieldLocalization (pull request #5440 at 73d024a)
Folder: `TauCetiRoadmap/ModelCategoryTheory/BousfieldLocalization/`
**Verdict:** accepted

**Summary.** Accepted: no finding. The two headline theorems (the localized model structure, §2.1.1, and Dugger's presentation theorem, §3.3.3–§3.3.4) are stated correctly in the README and in `Suggested.lean`. Every sampled locator checks against HTT §A.3.7 and Dugger's two papers, every cited supplier section exists and states what is used, and the file elaborates with `sorry` as its only warning. There are four small corrections and two format notes, none blocking:
- the README still says Tau Ceti's `SSet.IsWeakHomotopyEquivalence` is missing at the pin;
- a Check names the wrong clause of §3.3.1;
- four *Needs* lines leave out inputs that their routes use;
- the description does not mention the commit that changed this folder after the approved state.

One point is for the humans: two roadmaps of the InfinityCategoryTheory family (#2270) use these theorems but cite them from a Part that no longer exists.

## C01 — The Conventions and the supplier contract say `SSet.IsWeakHomotopyEquivalence` is only on Tau Ceti `main` after the pin, but the pinned Tau Ceti has it

Someone checking the supplier contract is sent to a revision that is no longer the pin and is told that a declaration is missing when the pinned library has it. The manifest pins Tau Ceti at `f98bd9c`, and `TauCeti/AlgebraicTopology/SimplicialSet/WeakHomotopyEquivalence.lean` there declares `class SSet.IsWeakHomotopyEquivalence`. `Suggested.lean` now uses it directly (module docstring, lines 45–47). The README still says "at Tau Ceti `main` after the pinned revision, see the supplier contracts" (Conventions, line 46) and "At Tau Ceti `main` after the pinned revision `2fd255d`" (From Tau Ceti, line 381).

Delete the revision clause in both places, for example: "`SSet.IsWeakHomotopyEquivalence` (Tau Ceti, `TauCeti/AlgebraicTopology/SimplicialSet/WeakHomotopyEquivalence.lean`)".

## C02 — The third Check after §3.3.4 (line 338) refers to "the last clause of §3.3.1", but it tests the second clause

The Check argues that the point with trivial `ℤ/2`-action is not a filtered colimit of cofibrant objects. That tests the second of the three clauses of §3.3.1, the homotopy colimit over `C ↓ X`. The last clause is about functorial factorizations keeping maps between `λ`-presentable objects inside the `λ`-presentable objects. Write "The second clause of §3.3.1".

## C03 — Four *Needs* lines, and the locator of §3.3.2, leave out inputs that their routes use

Someone implementing these sections from their *Needs* lines is not told about the following inputs:
- **§3.3.2 (line 314).** The step from the homotopy colimit of §3.3.1 to the derived counit is Dugger II, Cor. 4.4 with Props 4.2 and 4.6 (DuggerPresentations lines 310–311, 353–357, 383–387; both proofs of Prop. 3.3 use them, lines 448–456 and 557–572). The locator does not name these, and the *Needs* line omits Part ModelCategories §3.1.1, §3.1.4 and §6.2.2 on homotopy colimits.
- **§3.2.2 (line 275).** The route shows the right adjoint preserves fibrations because each `Γ(c)` is homotopically constant. This makes the copower of `Γ(c)` against a horn inclusion a trivial cofibration, which takes an induction over simplices with the gluing lemma, as in the route of §1.1.5. The line omits Part ModelCategories §3.2.6 and §3.3.5.
- **§3.3.3 (line 321).** Its locator, Dugger II Prop. 3.2, writes every object as a `λ`-filtered colimit (DuggerPresentations lines 211–232). The proof needs three inputs the line omits:
  - `λ`-filtered colimits of weak equivalences of `T⁻¹(U C)` are weak equivalences (§3.3.1, first clause, applied to `T⁻¹(U C)`);
  - replacement functors that preserve `λ`-filtered colimits (Part ModelCategories §4.1.2);
  - the right adjoint `R` is accessible (Part AccessibleLimits §7.1.2).
- **§1.1.3 (line 100).** The equivalence needs that a Kan fibration which is a weak homotopy equivalence is a trivial fibration (Part KanQuillen §2.3.2).

The fix is to add these locators and sections. No statement changes.

## C04 — The description says the pull request is the approved state of #4661–#4667, but its last commit changes this folder after that state

The description says: "This PR collects the state of these pull requests when they were approved and merged into a single PR against the main branch." Commit 73d024a then rewrites this folder's `Suggested.lean` (8 lines in, 10 out). The uses of Part KanQuillen's `KanQuillen.IsWeakHomotopyEquivalence`, which that Part has deleted, become Tau Ceti's `SSet.IsWeakHomotopyEquivalence`, and the module docstring changes with them. A reader comparing this folder with #4667 needs to know this.

One sentence would do: "On top of that state, one commit makes the `Suggested.lean` files of EnrichedHomotopyTheory and BousfieldLocalization use Tau Ceti's `SSet.IsWeakHomotopyEquivalence` directly, since Part KanQuillen no longer restates it."

## N01 — `Suggested.lean` imports two other roadmaps' `Suggested` modules (lines 4–5)

The house form imports only Mathlib modules and individual `TauCeti.*` modules. Options:
- import `SSet.IsWeakHomotopyEquivalence` from `TauCeti.AlgebraicTopology.SimplicialSet.WeakHomotopyEquivalence`;
- state `IsModelCategoryOver`, `IsCombinatorialModel` and the class of weak homotopy equivalences used by `levelwiseWeakEquivalences` (line 198) here, since they are short.

## N02 — The first headline theorem calls the set of maps `S`, while the rest of the README calls it `T`

README lines 17–19 use `S`; §2.1.1 and everything after use `T`. Using one letter throughout would help. Separately, the names of the five theorems of `Suggested.lean` (`exists_leftBousfieldLocalization` and the others) appear nowhere in the README.

## Previous findings

The previous review, of #4667 at `af08472`, accepted the folder. Its remarks at this head (README unchanged since `af08472`; `Suggested.lean` changed by commit 73d024a):

- C01 (the description and #2269): no longer applies. #2269 is not among the open roadmap pull requests, and this description says nothing about it.
- C02 (line 338, "the last clause of §3.3.1"): not repaired. Raised again as C02.
- C03 (missing inputs of §3.3.2 and §3.2.2): not repaired. Raised again as C03, extended to §3.3.3 and §1.1.3.
- C04 (absence of `SSet.IsWeakHomotopyEquivalence` at the pin): partly repaired. The module docstring is now right (lines 45–47); README lines 46 and 381 are not. Raised again as C01.
- C05 (the description's sentence on the pin `2fd255d`): no longer applies. The new description has no such sentence.
- N01 (imports of sibling `Suggested` modules): not repaired. Raised again as N01.
- N02 (`S` against `T`, theorem names): not repaired. Raised again as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions Check: `Z` local for `T = {∂Δ[n+1] ⟶ Δ[0]}`, `n ≥ 1` | `Z = BG`, `G = ℤ/2`, `n = 1`; `Z = Δ[0]` | `Z ⟶ LⁿZ` is a weak equivalence iff `Ωⁿ(Z, z) ≃ ∗`; `π₀(L BG) = 2 ≠ 1 = π₀ BG`, so not local; README asks `π₁ = 0`, which fails | true | none |
| Conventions Check: `T` empty | any `A` | local equivalences are the maps with `RMap(f, Z)` iso for all fibrant `Z`, i.e. the weak equivalences (Part MonoidalModelCategories §5.1.2) | true | none |
| §1.1.1, replacement by cofibrations between cofibrant objects | projective `ℤ/2`-sets, `t : ∗ ⟶ ∗` with trivial action | `X' = EG ⟶ ∗`; factor `EG ⟶ Y' ⟶ ∗`; `EG ⟶ Y'` is a cofibration between cofibrant objects, weakly equivalent to `t` as an arrow | true | none |
| §1.1.2 (HTT Lemma A.3.7.1), `T = ∅` | `A` = simplicial sets; `i = Λ²₁ ⊆ Δ[2]`; `i = ∂Δ[1] ⊆ Δ[1]` | first: `Map(Δ[2], Z) ⟶ Map(Λ²₁, Z)` trivial fibration for Kan `Z`; second: `Z^{Δ[1]} ⟶ Z × Z` not surjective for `Z` two points | both sides agree | none |
| §1.1.3, extension criterion | `T = {∂Δ[2] ⊆ Δ[2]}`, `Z = BG` | case `n = 0`: the non-trivial loop `∂Δ[2] ⟶ BG` has no extension; `BG` is not local by the Layer 2 Check | agrees | C03 (Needs) |
| §1.1.4 (HTT Cor. A.3.7.2) | `sd ⊣ ex` on Kan–Quillen simplicial sets | `sd` preserves monomorphisms; `ex` preserves Kan complexes; Quillen (Part KanQuillen §2.1.1) | agrees | none |
| §1.1.5, induction step | `K = ∂Δ[1]`; `K = Δ[1]/∂Δ[1]` | `F(∂Δ[1] ⊙ t) = F t ⊔ F t`, weak equivalence by gluing over `∅`; span with right leg `Y ⊔ Y ⟶ Y` needs §3.3.5 (one-sided legs) | true | none |
| Headline §2.1.1 / `exists_leftBousfieldLocalization` | `T = ∅`; `A` = simplicial sets, `T = {∂Δ[2] ⊆ Δ[2]}` | `∅`: same cofibrations and fibrant objects, so `N = MA` (Part ModelCategories §2.3.2); second: fibrant = homotopy-discrete Kan complexes, `BG` excluded | true | none |
| §2.1.2 / `exists_localizedModelCategory` | `S = ⊥` | `IsFibrantLocalObject ⊥ = KanComplex`; `localEquivalences ⊥ f` iff `Z^f` w.h.e. for Kan `Z`, i.e. Tau Ceti's class; pushout clause is left properness | true | none |
| Layer 2 Check (Postnikov) | `n = 0`, `X = ∂Δ[2]` | `postnikovSection 0 (∂Δ[2]) = ∂Δ[2]` (simplices determined by vertices), `π₁ = ℤ`; localization contractible; on Kan `X`, `X ⟶ P₀X` is a local equivalence (Part KanQuillen §5.1.3) | true | none |
| §2.1.3 / Conventions, localization | trivial against injective–surjective structure on sets | cofibrations: all maps against injections, so not a localization; the plausible wrong variant (same weak equivalences) is excluded by "contain" | true | none |
| §2.2.1, universal property | `F = id`, `A = B` = Kan–Quillen, `T = {∂Δ[2] ⊆ Δ[2]}` | `L F(t) = t`, not an iso; identity from `T⁻¹A` sends the trivial cofibration `∂Δ[2] ⊆ Δ[2]` to a non-weak equivalence | both sides false | none |
| §2.2.2 (HTT Prop. A.3.7.4) | `T = {∂Δ[2] ⊆ Δ[2]}`, `T' = T ∪ {∂Δ[3] ⊆ Δ[3]}` | local objects: 0-truncated for both, so `T⁻¹A = T'⁻¹A` | agrees | none |
| §2.2.3 | same `T` | `Ho(T⁻¹A)` ≃ homotopy-discrete Kan complexes ≃ sets; left adjoint is `π₀` | true | none |
| §3.1.1 and its Check | `M` = simplicial sets, `γ` = point, `Γ = Δ[•]` | `Γ(0) = Δ[0]` cofibrant; cofaces `Δ[0] ⟶ Δ[n]` weak equivalences by two out of three | true | none |
| §3.1.2, cofibrant values needed | projective `ℤ/2`-simplicial sets, `X` = point with trivial action | `Δ[0] ⊙ X = X` not cofibrant, so not Reedy cofibrant; matches Dugger I, remark after Def. 3.2 | hypothesis needed | none |
| §3.2.1 | `C` = one-object category of `ℤ/2` | `y(∗)` = free orbit, cofibrant; point with trivial action not cofibrant | true | none |
| §3.2.2, composite with Yoneda | `X = y c` discrete | coend over `Δ` of `(Δ[0])_n · Γ(c)(n)` is `Γ(c)(0)` | true | none |
| §3.2.2 Check (`ℤ/2`) | `Γ = Δ[•]` against `Γ''`, at `Δ[1]` with trivial action | `Δ[1]/G = Δ[1]`, `H₂ = 0`; `Γ''(1)/G` = unreduced suspension of `BG`, `H₂ = H₁(BG) = ℤ/2` | true | none |
| §3.3 Check (terminal `C`) | `M` = simplicial sets, `γ` = point | resolution `n ↦ Δ[n]`; coend `X ↦ X`, the identity (Dugger I, Ex. 2.4) | true | none |
| §3.3.1 Check (second clause) | projective `ℤ/2`-simplicial sets | cofibrant objects free; filtered colimit of free `G`-sets is free; point not such a colimit | true | C02 (label) |
| §3.3.1, first clause | simplicial sets, `λ = ℵ₀` | filtered colimits of w.h.e. are w.h.e. (Part KanQuillen §3.3.2) | true | none |
| §3.3.2, general case | cosimplicial `A` with weak-equivalence cofaces and codegeneracies | map `A ⟶ c*A(0)` is levelwise the codegeneracy `A(n) ⟶ A(0)`, a weak equivalence | true | C03 (Needs) |
| Headline §3.3.3 / `exists_isQuillenEquivalence_localization` | `C = ∅`; `M` = simplicial sets with `C = ∗` | `C = ∅`: `L ∗ = ∅_M`, needs `∅ ⟶ Δ[0]` weak equivalence, false, so no cheap witness; `C = ∗`: `N` = Kan–Quillen, `L = id` | non-vacuous, satisfiable | none |
| §3.3.4 / `exists_isQuillenEquivalence_leftLinear` | `M` = simplicial sets | `B` = presheaves on `∗`, `L ≅ id`, left linear; Dugger's simplicial `L` satisfies `L(K × X) ≅ K ⊙ L X` | true | none |
| `IsLeftProperModel`, `mapSpaceMap` | argument order | `IsPushout f i j g`: `g` is the cobase change of `f` along `i`; `conjugateEquiv` gives `Map(Y, −) ⟶ Map(X, −)` from `− ⊙ i` | correct direction | none |
| "From Tau Ceti" contract | pin in `lake-manifest.json` | pin `f98bd9c`; the class is declared in `WeakHomotopyEquivalence.lean`; README says "after the pinned revision `2fd255d`" | out of date | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.1.1 | MonoidalModelCategories §3.2.1 | yes | yes | derived hom objects |
| §1.1.1 | MonoidalModelCategories §5.1.2 | yes | yes | `π₀ Map` = homotopy classes |
| §1.1.2 | KanQuillen §2.3.2 | yes | yes | Kan fibration + w.h.e. = trivial |
| §1.1.2 | ModelCategories §3.3.1 | yes | yes | left properness |
| §1.1.2 | MonoidalModelCategories §3.1.2 | yes | yes | `Under X` simplicial (unit terminal, cofibrant) |
| §1.1.3 | MonoidalModelCategories §3.1.1 | yes | yes | hom-object form of the axiom |
| §1.1.4 | ModelCategories §2.1.1 | yes | yes | Quillen adjunction forms |
| §1.1.4 | MonoidalModelCategories §3.3.1 | yes | yes | simplicial adjunctions |
| §1.1.5 | ModelCategories §1.1.1 | yes | yes | K. Brown's lemma |
| §1.1.5 | ModelCategories §1.1.4 | yes | yes | detection in the homotopy category |
| §1.1.5 | ModelCategories §2.1.3 | yes | yes | derived adjunction |
| §1.1.5 | ModelCategories §2.4.1 | yes | yes | `− ⊙ Y` left Quillen |
| §1.1.5 | ModelCategories §3.2.6 | yes | yes | transfinite gluing |
| §1.1.5 | ModelCategories §3.3.5 | yes | yes | one-sided gluing lemma |
| §1.1.5 | MonoidalModelCategories §3.1.1, §5.1.2 | yes | yes | action, mapping spaces |
| §1.1.5 | EnrichedCategories §4.2.1 | yes | yes | tensors |
| §2.1.1 | ModelCategories §3.3.1 | yes | yes | left proper |
| §2.1.1 | ModelCategories §4.1.1 | yes | yes | combinatorial |
| §2.1.1 | ModelCategories §4.1.3 | yes | yes | weak equivalences accessible |
| §2.1.1 | ModelCategories §4.2.1 | yes | yes | solution-set condition |
| §2.1.1 | ModelCategories §4.2.2 | yes | yes | Smith's theorem, hypotheses match the route |
| §2.1.1 | WeakFactorizationSystems §2.1.2 | yes | yes | small object argument |
| §2.1.1 | WeakFactorizationSystems §2.1.3 | yes | yes | accessible factorization |
| §2.1.1 | AccessibleLimits §6.2.1 | yes | yes | preimages accessibly embedded |
| §2.1.2 | KanQuillen §1.2.1, §1.2.2 | yes | yes | combinatorial, left proper |
| §2.1.2 | MonoidalModelCategories §5.1.1 | yes | yes | simplicial sets monoidal model |
| §2.1.3 | ModelCategories §2.1.1, §2.3.2 | yes | yes | uniqueness from cofibrations and fibrant objects |
| §2.2.1 | ModelCategories §2.1.3 | yes | yes | derived adjunction |
| §2.2.1 | ModelCategories §2.1.4 | yes | yes | fibrations between fibrant objects |
| §2.2.3 | ModelCategories §2.1.3 | yes | yes | |
| §2.2.3 | MonoidalModelCategories §5.1.2 | yes | yes | |
| §3.1.1 | ReedyCategories §4.1.3 | yes | yes | Reedy model structure |
| §3.1.2 | MonoidalModelCategories §3.1.1, §5.2.1 | yes | yes | `Δ[•]` Reedy cofibrant |
| §3.2.1 | ModelCategories §6.1.2, §6.1.3, §6.1.4 | yes | yes | projective structure, generators, left proper |
| §3.2.1 | EnrichedHomotopyTheory §5.1.1 | yes | yes | discrete hom objects cofibrant; simplicial |
| §3.2.1 | MonoidalModelCategories §5.1.1; KanQuillen §1.2.2 | yes | yes | |
| §3.2.2 | ReedyCategories §4.2.1 (i) | yes | yes | weighted colimit left Leibniz |
| §3.2.2 | ModelCategories §1.1.1 | yes | yes | |
| §3.3.1 | ModelCategories §3.1.1, §3.1.4, §6.2.2 | yes | yes | homotopy colimits |
| §3.3.1 | ModelCategories §4.1.2, §4.1.3 | yes | yes | accessible factorizations |
| §3.3.2 | ModelCategories §4.1.2 | yes | yes | C03: homotopy-colimit sections missing |
| §3.3.3 | ModelCategories §2.2.1 | yes | yes | adjunct form of Quillen equivalence |
| §3.3.4 | MonoidalModelCategories §3.3.1 | yes | yes | `Functor.LeftLinear` |
| §3.3.4 | EnrichedCategories §4.2.2, §6.2.2 | yes | yes | comparison maps, free cocompletion |
| Layer 2 Check | KanQuillen §5.1.2 | yes | yes | Postnikov section |

- Downstream use: §2.1.1, 8 clauses: simplicial model category → MonoidalModelCategories §3.1.1 (`IsModelCategoryOver`); left proper → ModelCategories §3.3.1; combinatorial → ModelCategories §4.1.1 (`IsCombinatorialModel`); small set → Mathlib `MorphismProperty.IsSmall`; local equivalence → §1.1.1 with MonoidalModelCategories §3.2.1, §5.1.2; mapping spaces → `mapSpace`, `mapSpaceMap`; w.h.e. → Tau Ceti `SSet.IsWeakHomotopyEquivalence`; model structure, fibrant objects → Mathlib `ModelCategory`, `IsFibrant`.
- Downstream use: §3.3.3, 9 clauses: combinatorial `M` → ModelCategories §4.1.1; small `C` → §3.3.1/§3.3.2; `U C` → §3.2.1; `L ⊣ R` → §3.1.1, §3.2.2; homotopically surjective → §3.3.2; small `T` of cofibrations between cofibrant objects → §1.1.1; `T⁻¹(U C)` → §2.1.1 (Lean: §2.2.2 form); Quillen adjunction → §2.2.1; Quillen equivalence → ModelCategories §2.2.1 (`IsQuillenEquivalence`). The `λ`-filtered inputs are provided by §3.3.1, ModelCategories §4.1.2 and AccessibleLimits §7.1.2, but the *Needs* line does not list them (C03).
- Downstream use: PresentableInfinityCategories §8.1.1, §8.1.4 (#2270), 2 clauses: `S̃⁻¹B` with its fibrant objects → §2.1.1; simplicial Dugger → §3.3.4; cited there under "Part EnrichedLocalization" (human reviewers).
- Elaboration: `lake env lean` on `Suggested.lean`: exit 0, five `sorry` warnings (lines 85, 143, 205, 218, 236), nothing else. `#check @name` for all 14 declarations in one scratch file: each type matches its README statement, and `mapSpace`, `mapSpaceMap`, `IsFibrantLocal` and `exists_leftBousfieldLocalization` keep the action and adjointness binders their types mention. Nothing changed.
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `trivial`, `exact ⟨_, rfl⟩`) on a scratch copy: all five theorems fail. No padding.
- Source locators checked against the text: all 43 individual locators of the README (24 parenthesised groups), the seeded sample §1.1–§3.3 included: HTT lines 42070–42470; DuggerUniversal lines 193–286, 398–454, 1075–1130; DuggerPresentations lines 30–45, 125–141, 185–260, 264–456, 486–572, 581–649.
- Library declarations opened at the pins: `SSet.IsWeakHomotopyEquivalence` (Tau Ceti, `AlgebraicTopology/SimplicialSet/WeakHomotopyEquivalence.lean`); Mathlib `MorphismProperty.isLocal` (`ObjectProperty/Local.lean`), `ObjectProperty.isLocal` (`Localization/Bousfield.lean`), `MorphismProperty.isRightAdjoint_ι_isLocal` (`Presentable/OrthogonalReflection.lean`), `Functor.LeftLinear` (`Monoidal/Action/LinearFunctor.lean`), `MonoidalCategory.Arrow.pushoutProduct` (`Monoidal/PushoutProduct.lean`). There is no model-categorical Bousfield localization or Quillen equivalence in Mathlib or Tau Ceti at the pins; Tau Ceti `CategoryTheory/Localization/Bousfield.lean` is the 1-categorical reflector.
- Cross-roadmap citations resolved: 45 rows above, covering 56 section citations. ModelCategories, AccessibleLimits and WeakFactorizationSystems were read on main (identical at this head); the other parts were read at this head. None is missing.
- Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks flag only the header imports (N01); the bare `import Mathlib` is a note of form and gets no remark.
- Overlap check: read PresentableInfinityCategories and DerivedInfinityCategories (#2270), ModelCategories and the ModelCategoryTheory index (main and this head), AccessibleLimits, GeneralizedCohomology (main), LocalizationOfDGCategories (#3788), BordismFormalGroups (#2772, spectral localization, a different object). Shared objects: left Bousfield localization and Dugger's theorem. The owner is this roadmap (ModelCategories on main hands them to it, README "Not in this roadmap"). #2270 consumes them under a Part that does not exist; nothing is owned twice.
- Source independence: 16 passages compared with 3 sources, none shared beyond forced terms ("left proper simplicial model category", "left lifting property", "trivial Kan fibration"). Largest share is DuggerPresentations, 18 of 43 locators (HTT 14, DuggerUniversal 11). Contents compared with DuggerPresentations §§1–8: Layer 3 draws on §§2, 4–7 for §3.3.1–§3.3.2 and on §3 after them, in the order the *Needs* lines force; this is independent. Layers 1–2 against HTT §A.3.7, a single section: the order is forced (§1.1.2 before §1.1.4 and §2.1.1), and §1.1.5, §2.1.2, §2.1.3 and §2.2.3 are the roadmap's own.
- Research link: Layer 3 is Dugger's presentation theorem (Dugger 2001, both papers). Lurie (HTT, proof of Prop. A.3.7.6) uses it with §A.3.7 (here Layers 1–2) to show that presentable ∞-categories are the underlying ∞-categories of combinatorial simplicial model categories, which PresentableInfinityCategories §8.1 (#2270) plans. This rests on the sources read and that README.

## Not verifiable

- Hovey, *Model categories*, Cor. 5.1.4, cited inside Dugger I §9.5 and by the route of §3.2.2 as "citing Hovey": no text in the cache. The step was checked by its argument (induction over simplices), not at the locator.
- The published versions of Dugger's papers (Adv. Math. 164) and the published HTT: the README states it cites the arXiv versions and the author's PDF, which were read.

Automatic checks set aside as false positives: none.

## Source issues

- **Misprint** in HTT at §A.3.7, opening definition of a localization (p. 905): the source says "if and only iff" and names the common underlying category `C` without introducing it; it should be "if and only if", and the category underlying both `A` and `A′`; affects nothing.
- **Misprint** in DuggerUniversal at Def. 3.2 (p. 9): the source writes the target of the natural weak equivalence as the constant cosimplicial object on `X`, an object of the domain category; it should be the constant object on `γ(X)`; affects nothing.

## For the human reviewers

- PresentableInfinityCategories (README lines 143, 1112–1126) and DerivedInfinityCategories (line 156) in #2270 cite "ModelCategoryTheory, Part EnrichedLocalization §3.1.1, §3.2.1, §3.4, §3.4.4" for these theorems. No such Part exists on main or in an open pull request; the objects are this roadmap's §1.1.1, §2.1.1 and §3.3.3–§3.3.4.
- `Suggested.lean` imports the `Suggested` modules of Parts KanQuillen and MonoidalModelCategories (lines 4–5), which are added by the same pull request. Whether a family member may do so is a rule of the repository.
- HTT is cited from the author's PDF of 9 April 2017 on the author's page, not from the published book; the README says so under References.
