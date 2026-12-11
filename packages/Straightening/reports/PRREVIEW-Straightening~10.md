# Review of Straightening (pull request #5273 at bd807f5)
Folder: `TauCetiRoadmap/InfinityCategoryTheory/Straightening/`
**Verdict:** needs changes

**Summary.** Changes are needed, for two reasons of ownership and none of mathematics: the pinned Tau Ceti already proves the cartesian half of §5.1.8 and, up to replacing an equivalence by an isomorphism, the cartesian form of Grothendieck's theorem that `Suggested.lean` states, and the roadmap cites neither; and the corepresented functor `h^X` of §5.7.9 is also a target of EnhancedDerivedSheaves E0.5 on main, with no boundary stated. The finding and all corrections of the previous review are repaired, and no false statement was found: every sampled statement agrees with its source, all 408 Kerodon number–tag pairs are right, and the page and theorem locators into HTT, HA, Cisinski and Cisinski–Nguyen were checked against the texts this time. There is one small correction and one format note; three matters are left for the human reviewers.

## R01 (P2) — The cartesian half of §5.1.8 is a lemma of the pinned Tau Ceti, and §5.5.7 in the cartesian form that `Suggested.lean` states is in the same library up to replacing an equivalence by an isomorphism; neither is cited

An implementer would prove again what the library has, and the acceptance test `isFibered_iff_exists_coGrothendieck` looks like a theorem to be proved from the universality theorem (the route of §5.5.7 through §5.5.6 and §4.3.8) when most of it is one library construction away.

At the pin, `CategoryTheory.Pseudofunctor.CoGrothendieck.isStronglyCartesian_iff_isIso_fiber` (`TauCeti/CategoryTheory/FiberedCategory/CoGrothendieck/Map.lean`) says that a morphism `φ` of `∫ᶜ F` is strongly cartesian over `φ.base` if and only if `φ.fiber` is an isomorphism: this is the sentence of §5.1.8 "Dually a morphism `(f, u)` of `∫^C F` is cartesian for `∫^C F → C` (`Functor.IsStronglyCartesian`) if and only if `u : X → F(f)(Y)` is an isomorphism" (line 1983). For §5.5.7, `CategoryTheory.Functor.Cleavage.pseudofunctor` (`TauCeti/CategoryTheory/FiberedCategory/Pseudofunctor.lean`) and `Cleavage.fromCoGrothendieck`, `Cleavage.fromCoGrothendieck_comp_eq_forget` and the `IsEquivalence` instance (`TauCeti/CategoryTheory/FiberedCategory/CoGrothendieck/Basic.lean`) give, for every fibered `U`, a pseudofunctor and an equivalence over the base. This elaborates at the pins, with the universes of the roadmap's statement:

```lean
example {C : Type u} [Category.{v} C] {E : Type u'} [Category.{v'} E] (U : E ⥤ C) [U.IsFibered] :
    ∃ (F : Pseudofunctor (LocallyDiscrete Cᵒᵖ) Cat.{v', u'}) (G : Pseudofunctor.CoGrothendieck F ⥤ E),
      G.IsEquivalence ∧ G ⋙ U = Pseudofunctor.CoGrothendieck.forget F :=
  let L : U.Cleavage := Functor.IsPreFibered.cleavage U
  ⟨L.pseudofunctor, L.fromCoGrothendieck, inferInstance, L.fromCoGrothendieck_comp_eq_forget⟩
```

What `isFibered_iff_exists_coGrothendieck` adds is the strict inverse (the functor is bijective on objects) and the invariance of `IsFibered` under an isomorphism over the base. The same folder has `Cleavage.isFiberedInGroupoids_iff_isGroupoid_pseudofunctor_obj` and `CoGrothendieck.isFiberedInGroupoids_forget` (the cartesian dual of §5.5.8), `Functor.IsFibered.iff_exists_isStronglyCartesian`, and opfibrations as `IsFibered p.op` with their cocartesian lifts (`TauCeti/CategoryTheory/FiberedCategory/Opposite.lean`). The word "cleavage" does not occur in the README, and "From Tau Ceti" lists nothing from that folder.

The smallest change: in §5.1.8 name the lemma for the dual half and keep the cocartesian half as the target; in §5.5.7 and §5.5.8 name these declarations and say what the targets add to them (the isomorphism in place of the equivalence; the cocartesian forms, by §5.1.1 and the opposite duality); list them under "From Tau Ceti"; and say the same in the docstring of `isFibered_iff_exists_coGrothendieck`.

## R02 (P2) — §5.7.9 plans the functor `h^X : C → 𝒮` corepresented by an object of a locally small ∞-category, which EnhancedDerivedSheaves E0.5 on main already plans, and neither roadmap names the other

Two roadmaps would each construct the same functor, and a later roadmap that needs `Map_C(x, −)` as a functor to spaces cannot tell which to cite.

`TauCetiRoadmap/EnhancedDerivedSheaves/README.md` on main, E0.5 (lines 146–148), has the target *representableSpaceFunctor*: for a quasicategory `C` in universe `u + 1` that is locally `u`-small, the coherent `Map_C(x, −)` into `Spaces_u`, with value at `y` equivalent to `Map_C(x, y)` naturally in `y`, built from the space-valued straightening of GeneralizedCohomology §2.11, whose unit "Coherent model diagrams and stable enhancements" also plans the space-valued Yoneda theorem. §5.7.9 (line 2556) states, under the same hypothesis, "there is a functor `h^X : C → 𝒮` corepresentable by `X`, and any two such functors are isomorphic in `Fun(C, 𝒮)`". By §3.0.1 `𝒮` is isomorphic to `SSet.spaces`, and a Kan complex is equivalent to its opposite (§7.2.10), so `h^X` composed with that isomorphism is the functor of E0.5. Scope and ownership names GeneralizedCohomology §2.11 for straightening only; it mentions neither EnhancedDerivedSheaves nor representable functors, apart from the promotion to `Cᵒᵖ × C → 𝒮`.

The smallest change is a boundary sentence in Scope and ownership, as the one for `QC` and `Cat∞`: EnhancedDerivedSheaves E0.5 (with the Yoneda theorem of GeneralizedCohomology §2.11) owns the representable functor into `SSet.spaces`; §5.7.9 is the statement for Kerodon's `𝒮`, related to it by §3.0.1, and adds the uniqueness up to isomorphism and the characterization by `C_{X/}` and initial objects (§5.7.6, §5.7.8), proved from §4.3.12 without marked straightening. Citing E0.5 for the existence and keeping only these additions as the target would do as well.

## C01 — The description's dependency block names pull requests that are no longer open

The block between `<!-- depends-on -->` and `<!-- /depends-on -->` reads "#4660, #4661, #4662, #4663, #4665, #4666, #4667". None of these is among the open roadmap pull requests. Parts KanQuillen (§1.2.1, §2.3.2) and MonoidalModelCategories (§3.1.1, §5.1.4) of ModelCategoryTheory and EnrichedCategories (§1.1.1), which §4.3.5, §4.3.7, §4.3.8, §5.2.10 and §7.0.1 cite, are not on main: they are added by #5440, whose title says it combines #4661 through #4667. The block would be right as "#5440". The prose of the description is otherwise in agreement with this head; its list of sources for Straightening now includes the material of §1.0 and §7.1.

## N01 — The *Needs:* line of §6.5.2 omits three inputs of its last statement

"`φ₁` is an equivalence … if and only if the classifying map `Δ[1] → Fun(A, 𝒬)` of `W` is an isomorphism" (line 2997) uses that `𝒬` is an ∞-category (§6.2.3), the pointwise criterion for isomorphisms of a functor ∞-category (Part InfinityCategoryFoundations §7.2, tag 01DK) and the fiberwise criterion for equivalences of cocartesian fibrations (Part CartesianFibrations §2.3, tag 028B); the line lists §6.2.6, §6.5.1 and Part CartesianFibrations §5.2.

## Previous findings

- R01 (sizes in §4.2.5 and §5.6.1) — repaired. §4.2.5 now reads "a category whose nerve `N(C)` lies in `SSet.{u}`, `U : E → N(C)` a cocartesian fibration of ∞-categories with `E` in `SSet.{u}`", which is the hypothesis of Part CartesianFibrations §4.3.12; the earlier counterexample (a base that is not `u`-small) is excluded. §5.6.1 now factors the map through "the map induced by `SSet.uliftFunctor` to equivalence classes of essentially small cocartesian fibrations over `N(C)` in `SSet.{u+1}`" and proves it bijective: injective by full faithfulness of the lift, surjective because the simplices of `∫_{N(C)} F` over a simplex of the `u`-small `N(C)` are families of maps from finite simplicial sets to `u`-small ones. Both steps are correct; §4.1.1 and `Shrink` are in the *Needs:* line.
- C01 — repaired: "the wide subcategory on the morphisms with `u` an isomorphism" (§5.1.4).
- C02 — repaired: "Three statements this roadmap mentions without using them in any *Needs:* line are outside it, and their subjects are among those the family index assigns to that planned Part"; the index lists conjugate and dual fibrations, Hom-functors and further twisted arrow constructions under YonedaEmbedding.
- C03 — repaired: "§10.3 (tag 01KF; the comparison of slices with oriented fiber products, tags 02GH, 01KU)"; the three tags occur in Part InfinityCategoryFoundations §10.3.
- C04 — repaired: "the classical formula `∫^C F = (∫_{Cᵒᵖ} Fᵒᵖ)ᵒᵖ` of §5.1.1, with `Fᵒᵖ` the valuewise opposite, has no direct analogue".
- C05 — repaired: the description now lists "parts of §2.3–§2.4 on Duskin nerves, strict bicategories and homotopy coherent nerves, Constr. 8.1.0.1, §8.1.1, Prop. 8.1.2.1, Cor. 8.1.2.3" and excepts Ex. 5.6.1.9.
- N01 — repaired: the ten targets carry "no locator; proved here from its *Needs:* items" or a locator; the three new locators (Kerodon, Cor. 5.4.8.8, tag 01YT; §5.4.9 before Thm 5.4.9.2, tag 02RZ; §5.5.2 before Prop. 5.5.2.8, tag 0200) point where the text says.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| Conventions, orientation of `N^hc` | 2-simplices of `N^hc(𝐐𝐂𝐚𝐭)` with `d₂ = 0`, `d₀ = id`, `d₁ = 1` | edges `0 → 1` of `Fun(Δ[0], Δ[1]) = Δ[1]`: 1; exchanged: 0; lifts of the edge `0` to `QC_Obj` from `(Δ[0], pt)`: 2 | as stated |
| §1.0 (§1.0.1, §1.0.4, §1.0.6) | `Path₂[Q]` constraint `{x,y,z} ⟶ {x,z}`; coskeletal lemma with `k = 3` | needs `{x,z} ⊆ {x,y,z}`: holds, direction of Mathlib `LaxFunctor.mapComp`; `k + 2 ≤ m` gives `m ≥ 5` | agrees with Kerodon Thm 2.3.4.1, 2.3.5.6, Ex. 2.4.3.11 |
| §1.2 (§1.2.1, §1.2.6, §1.2.8) | `K₀ = ∅`; `D` an ∞-category in §1.2.6 | cases (a), (b), (c) are those of Prop. 5.4.3.8; five conditions of Thm 5.4.4.1; clause (3) of §1.2.6: target Kan, so right fibration is Kan | agrees |
| §1.3 (§1.3.1, §1.3.4, §1.3.7) | `C` an ∞-category; `N^D(B)` with a non-invertible 2-morphism | `Pith(C) = C`; the 2-simplex `(f, 𝟙, f′)` is outside the pith | agrees with Constr. 5.4.5.1, Prop. 5.4.5.6, 5.4.5.13, 5.4.5.14 |
| §2.2 (§2.2.2, §2.2.3) | `C` locally Kan | `C^≃ = C`, `Pith(N^hc(C)) = N^hc(C)`: §2.2.2 becomes Prop. 5.4.9.1 | agrees with Thm 5.4.9.2 |
| §4.1 (§4.1.3, §4.1.4, §4.1.13) | `C = Δ[0]` | vertices and edges of `∫_{Δ[0]} E` are those of `E`; cocartesian edges `(f, u)`: `u` invertible | agrees with Rem. 5.6.2.14, Prop. 5.6.2.21, 5.6.2.22, 5.6.4.8 |
| §4.2 (§4.2.5) | `N(C)`, `E` in `SSet.{u}`; the earlier instance with a base not `u`-small | `sTr(c)`: maps `N(C_{c/}) → E`, a `u`-small set of simplices; earlier instance excluded by the hypothesis | repaired; agrees with Ex. 5.6.5.7 |
| §4.3 (§4.3.7, §4.3.11) | `C = ∅`; `E → Δ[0]` not essentially small | `TW = Δ[0]`; no witness, `TW = ∅`, so the hypothesis is needed | agrees with Thm 5.6.8.3, 5.6.5.12, Cor. 5.6.5.14, 5.6.5.15 |
| §5.6 (§5.6.1) | size of `∫_{N(C)} F` for `N(C)` `u`-small | simplices over `σ`: maps from finite simplicial sets to `u`-small ones; `u`-small index set; so `Shrink` applies | route correct; agrees with Cor. 5.6.5.18 |
| §5.8 (§5.8.2 to §5.8.4, Examples) | `BG`; the category `a ⇉ b`; `sk₀ N(D) ⊆ N(D)` | `BG`: Hom discrete, core 1-truncated, not discrete; `a ⇉ b`: trivial automorphisms, `Hom(a,b)` two points; monic iff isomorphisms are identities | agrees with Prop. 5.5.3.15, Cor. 5.5.3.16 to 5.5.3.21, Ex. 5.5.3.23 |
| §6.1, §6.2 | `{1} ⊆ Δ[1]`, `{0} ⊆ Δ[1]` | first: cocartesian fibration, edge `∅ → Δ[0]`; second: no lift of `0 → 1` at the point over `0` | agrees with Cisinski Def. 5.2.3, Prop. 5.2.7; Cisinski–Nguyen 3.2 to Thm 3.8, Prop. 3.11 |
| §6.3.1, Layer 6 Examples | `X = Δ^{1,2}`, `Y = X ⊔ pt` over `Δ[2]`, `2 ↦ pt` over `Λ[2,0]` | `X_{Λ[2,0]} = {1} ⊔ {2}`; the edge `1 → 2` of `X` needs an edge `1 → pt` of `Y`: none | no extension; the added hypothesis is needed (Source issues) |
| §6.5, §6.6 | statements against Cisinski–Nguyen 5.1 to Prop. 5.9, Prop. 6.2, Thm 6.3, Prop. 6.5 to Cor. 6.7 | same hypotheses, with the regular cardinal replaced by the universe `u` | agrees; one input missing from a *Needs:* line (N01) |
| §6.9 (§6.9.3) | `K = QC`, `K = 𝒬` | both `π₀(Fun(K, −)^≃)` biject with classes of fibrations with small fibers (§6.6.4; §4.3.11 with §6.9.1); gives `[Ψ ∘ Φ] = [id]`, `[Φ ∘ Ψ] = [id]` | route correct; Cisinski–Nguyen Rem. 8.14 states the equivalence |
| §7.1 | `Tw(Δ[1])`; `C = Δ[0] ⊔ Δ[0]`, `D = Δ[1]`; `Tw(BG)` | 3 vertices `00 → 01 ← 11`, so `Λ[2,2]`; fiber of `λ₊` over `1` is `11 → 01` with `id₁` initial; 7 against 9 maps; stabilizer of `e` is `G` | agrees with Kerodon 8.1.0.1 to 8.1.1.16, Prop. 8.1.2.1, Cor. 8.1.2.3 |
| §7.2.7, §7.3.3, §7.3.4 | `σ` on `Δ[0] ⇉ Δ[1]`; fiber of `∫^C F` | `[F] ↦ [Fᵒᵖ]` exchanges the two vertices, `Aut_{hQCat}(Δ[1])` trivial: `σ ≇ id`; fiber `(σF(c))ᵒᵖ ≃ F(c)` | agrees with Prop. 8.6.7.7, 8.6.7.11, 8.6.8.3 |
| §6.4.4 | HTT Def. 2.4.7.2 against the README; `Fun(Δ[1], C) → C × C` | HTT: `Λ[n,0]` with the edge degenerate in the second factor; README: in the first, as it says; fiber over a source `a` is `C_{a/} → C`, left | consistent |
| §5.1.8, dual half | pinned `CoGrothendieck.isStronglyCartesian_iff_isIso_fiber` | library: strongly cartesian iff fiber component invertible; README: the same sentence | restated without citation: R01 |
| `isFibered_iff_exists_coGrothendieck` (§5.5.7) | `⇒` with an equivalence, from the library | closes with `L.pseudofunctor`, `L.fromCoGrothendieck`, `inferInstance`, `fromCoGrothendieck_comp_eq_forget`; the isomorphism does not | statement true and stronger than the library; R01 |
| §5.7.9 | EnhancedDerivedSheaves E0.5 on main | same hypothesis (locally small), same functor up to `𝒮 ≅ SSet.spaces` | two owners: R02 |
| Other sorried theorems of `Suggested.lean` (nine) | `infer_instance`, `simp`, `rfl`, `constructor <;> simp` | none closes; `IsThin` uses `SSet.horn.primitiveTriangle i h₀ hₙ k h` with `k + 1 = i`, the face `{i−1, i, i+1}` | no padding |

- Source locators checked against the text: all 408 distinct Kerodon number–tag pairs (kind, number and tag) against the PDF of 25 June 2026, mechanically, and about 60 of the statements read; 12 HTT locators with their printed pages and HA Prop. 5.2.1.3, p. 805; 27 Cisinski locators (numbers and subjects; ten statements read); about 16 statements of Cisinski–Nguyen.
- Library declarations opened at the pins: about 75 names of "From Mathlib" and "From Tau Ceti" located in the files the README gives (among them `SimplicialThickening.Path`, ordered by inclusion; `LaxFunctor.mapComp`; the two `fiber` fields of `Mathlib/CategoryTheory/Bicategory/Grothendieck.lean`; `SSet.existsUnique_horn_extension_of_isCoskeletal`); no Duskin nerve, twisted arrow construction, conjugate simplicial category, pith or thin 2-simplex at either pin; the folder `TauCeti/CategoryTheory/FiberedCategory/` read for R01.
- Cross-roadmap citations resolved: 538 section citations of the two sibling Parts (78 distinct sections), each section present and each of the tags cited with it occurring in it; 6 sections of ModelCategoryTheory and 1 of EnrichedCategories read; table below.
- Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no upward or cyclic edge. Outside `TauCetiRoadmap/InfinityCategoryTheory/` the pull request changes only `TauCetiRoadmap/GeneralizedCohomology/README.md`.
- Elaboration: `Suggested.lean` elaborates at the pins with 10 warnings, all `declaration uses sorry`; no `set_option`, no `lemma`, no sorried definition. The elaborated types of the declarations were compared with the README statements: no binder is lost; the 24 names of the Lean file are the 24 the README names.
- Automatic checks: all passed on this head.
- Headline theorems: stated — `N^hc` an ∞-bicategory (§2.1.4), the pith (§1.3.4), Grothendieck's theorem in cartesian form (§5.5.7), twisted arrows (§7.1.9, §7.1.10, §7.1.12, §7.1.15); named in the module docstring as not statable, with the missing carrier — §2.1.6, §3.2.2 to §3.2.4, §4.3.7, §4.3.11, §4.3.12, §5.2.9, §5.6.1 and §5.7.9 (through `QC`, `𝒮`), Layer 6, §7.2, §7.3.3. The conjugate of a simplicial category and `N^hc` in Kerodon's orientation are at neither pin, so the reasons hold.
- Downstream use: the universality theorem §4.3.11 (cited by GeneralizedCohomology §2.11), 7 clauses: simplicial set `C` → Mathlib `SSet`; `QC` → §3.1.1; `π₀(Fun(C, QC)^≃)` → Mathlib internal hom, Tau Ceti `SSet.core`; `∫_C F` → §4.1.1 with §3.2.1; cocartesian fibration → Tau Ceti `SSet.CoCartesianFibration`; essentially small → Part InfinityCategoryFoundations §14.4 (tag 047C); equivalence over `C` → Part CartesianFibrations §2.3 (tag 0281).
- Downstream use: the isomorphism `QC ≅ SSet.catInfty` of §3.0.1 (cited by GeneralizedCohomology §2.11), 3 clauses: `N^hc(K) = SimplicialNerve(K^c)` → Part InfinityCategoryFoundations §1.0 (tag 00KS); `Fun(X, Y)ᵒᵖ ≅ Fun(Xᵒᵖ, Yᵒᵖ)` → §3.0.1 with Mathlib `SSet.opFunctor`; cores → Tau Ceti `SSet.op_core`. Neither statement can be written at the pins (no conjugate simplicial category), as the docstring says.
- Downstream use: the classification of cartesian fibrations §7.3.3 (cited by GeneralizedCohomology §2.11), 4 clauses: `σ` → §7.2.6; `Cᵒᵖ` → Mathlib `SSet.op`; `∫^C F` → §7.3.3 with §4.1.1; essentially small cartesian fibration → Tau Ceti `SSet.CartesianFibration` with Part InfinityCategoryFoundations §14.4.

Overlap check: read the Parts InfinityCategoryFoundations, CartesianFibrations and Straightening of this pull request, the CartesianFibrations, InfinityCategoryFoundations, LimitsAndKanExtensions and Straightening of #2270 (scope sections and layer lists), and GeneralizedCohomology §2.11, EnhancedDerivedSheaves E0.5 and E0.7 and ModelCategories on main. Marked straightening and the equivalence with `Fun(S, Cat∞)` natural in the base: owner GeneralizedCohomology §2.11, named in Scope and ownership. The functor corepresented by an object, into spaces: owner EnhancedDerivedSheaves E0.5 on main, also stated in §5.7.9 with no boundary (R02). Thin 2-simplices and the Duskin nerve: owner Part InfinityCategoryFoundations §4.3. The classification of cartesian and right fibrations by maps to `Cat∞` and to spaces is also planned by #2270 (its Straightening Layer 2 and InfinityCategoryFoundations Layer 7), in the same folders; the description says that #2270 is rebased on this pull request or closed. Nothing else shared.

Source independence: about 100 passages compared with 5 sources (Kerodon about 60, Cisinski–Nguyen 16, HTT 12, Cisinski 10, HA 1), none shared beyond lists of hypotheses that can be written in one way; largest share Kerodon, 473 of about 595 locators; contents compared with Kerodon §5.4 to §5.6, §8.1, §8.6: independent as a whole (Layer 5 gathers §5.5.1, §5.5.2, §5.6.1, §5.6.3, §5.6.6; Layer 4 puts §5.6.8 and §5.6.9 before the consequences of §5.6.5; Layer 6 is from another source), with two parallel runs forced by the *Needs:* chains and reported to the human reviewers.

Research link: The universality theorem (§4.3.11) is Lurie's straightening equivalence on isomorphism classes (HTT, 2009, Thm 3.2.0.1; Kerodon, Thm 5.6.0.2); Layer 6 is the univalence and directed univalence of the universal cocartesian fibration (Cisinski–Nguyen, 2022), after Cisinski (2019), §5.2–§5.3. Rests on the README's locators and on these four texts as read.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.0 intro, §1.0.6, §2.1.1, §2.1.2, §2.1.3, §2.1.4, §2.2.3, §3.0 intro and 20 more | Part InfinityCategoryFoundations §1.0 | yes | yes | every tag cited with it occurs in that section |
| Layer 3 intro, §3.1.5, §3.1.9, §5.3.5 | Part InfinityCategoryFoundations §1.0.10 | yes | yes | every tag cited with it occurs in that section |
| §3.1.4, §3.2 intro, §3.2.5, §5.2.10, §5.3.2, §5.3.4, §5.3.5, §5.7.1 and 3 more | Part InfinityCategoryFoundations §1.1 | yes | yes | every tag cited with it occurs in that section |
| §1.0.7 | Part InfinityCategoryFoundations §1.1.18 | yes | yes | every tag cited with it occurs in that section |
| §4.3.5, §5.3.3 | Part InfinityCategoryFoundations §1.2 | yes | yes | every tag cited with it occurs in that section |
| §7.1.15 | Part InfinityCategoryFoundations §1.3 | yes | yes | every tag cited with it occurs in that section |
| §1.0.7 | Part InfinityCategoryFoundations §2.0.2 | yes | yes | every tag cited with it occurs in that section |
| §4.3.5, §5.2.8, §5.3.6 | Part InfinityCategoryFoundations §2.1 | yes | yes | every tag cited with it occurs in that section |
| §4.3.6 | Part InfinityCategoryFoundations §3.1 | yes | yes | every tag cited with it occurs in that section |
| §5.8.2 | Part InfinityCategoryFoundations §3.3 | yes | yes | every tag cited with it occurs in that section |
| §5.5.3, §5.5.8, §7.1.1 | Part InfinityCategoryFoundations §4.1 | yes | yes | every tag cited with it occurs in that section |
| §5.2.3 | Part InfinityCategoryFoundations §4.2 | yes | yes | every tag cited with it occurs in that section |
| §1.0 intro, §1.0.1, §1.0.2, §1.0.3, §1.0.6, §1.1.1, §1.1.2, §1.1.3 and 13 more | Part InfinityCategoryFoundations §4.3 | yes | yes | every tag cited with it occurs in that section |
| §5.8.2 | Part InfinityCategoryFoundations §5.0 | yes | yes | every tag cited with it occurs in that section |
| §7.1.8, §7.1.10 | Part InfinityCategoryFoundations §5.1 | yes | yes | every tag cited with it occurs in that section |
| §4.3.2, §5.5.2, §7.1.8 | Part InfinityCategoryFoundations §5.2 | yes | yes | every tag cited with it occurs in that section |
| §5.4.1, §5.5.3, §5.5.4, §5.5.5, §5.5.6, §5.5.7, §6.8.3, §7.1.13 | Part InfinityCategoryFoundations §5.3 | yes | yes | every tag cited with it occurs in that section |
| §5.7.6 | Part InfinityCategoryFoundations §5.4 | yes | yes | every tag cited with it occurs in that section |
| §5.2.7, §7.1.5, §7.1.6 | Part InfinityCategoryFoundations §5.5 | yes | yes | every tag cited with it occurs in that section |
| §1.5.2, §2.2.3, §5.7.6, §5.7.9, §6.4.4 | Part InfinityCategoryFoundations §5.6 | yes | yes | every tag cited with it occurs in that section |
| §5.3.6 | Part InfinityCategoryFoundations §6.2 | yes | yes | every tag cited with it occurs in that section |
| §1.1.2, §4.3.3, §5.2.10, §7.1.10, §7.1.14 | Part InfinityCategoryFoundations §7.1 | yes | yes | every tag cited with it occurs in that section |
| §1.2.6, §1.3.7, §2.1.1, §2.1.4, §4.3.3, §4.3.4, §4.3.5, §4.3.10 and 6 more | Part InfinityCategoryFoundations §7.2 | yes | yes | every tag cited with it occurs in that section |
| §3.1.3, §5.2.9, §6.4.2, §7.1.13, §7.2.6 | Part InfinityCategoryFoundations §7.3 | yes | yes | every tag cited with it occurs in that section |
| §5.8.2, §6.6.1 | Part InfinityCategoryFoundations §7.6 | yes | yes | every tag cited with it occurs in that section |
| §4.3.3, §4.3.4 | Part InfinityCategoryFoundations §7.7 | yes | yes | every tag cited with it occurs in that section |
| §2.2.1, §3.1.2, §7.2.6, §7.2.10 | Part InfinityCategoryFoundations §7.9 | yes | yes | every tag cited with it occurs in that section |
| §6.8.4 | Part InfinityCategoryFoundations §9.1 | yes | yes | every tag cited with it occurs in that section |
| §6.8.4 | Part InfinityCategoryFoundations §9.2 | yes | yes | every tag cited with it occurs in that section |
| §6.8.4 | Part InfinityCategoryFoundations §9.5 | yes | yes | every tag cited with it occurs in that section |
| §5.7.1, §5.7.2, §5.8.2, §6.5.3, §6.6.3, §6.7.6 | Part InfinityCategoryFoundations §10.1 | yes | yes | every tag cited with it occurs in that section |
| §5.7.8, §6.4.4, §7.1.5 | Part InfinityCategoryFoundations §10.3 | yes | yes | tags 01KF, 02GH, 01KU occur in §10.3; the previous C03 is repaired |
| §1.2.5, §1.2.6, §4.1.4, §4.1.10, §5.2.8, §5.7.4, §5.7.9, §6.7.3 | Part InfinityCategoryFoundations §10.4 | yes | yes | every tag cited with it occurs in that section |
| §2.2.2, §3.1.2, §3.1.8, §4.1.4, §4.1.12, §5.2.8, §5.3.1, §5.7 intro and 2 more | Part InfinityCategoryFoundations §10.5 | yes | yes | every tag cited with it occurs in that section |
| §5.8.2, §5.8.4 | Part InfinityCategoryFoundations §11.1 | yes | yes | every tag cited with it occurs in that section |
| §5.8.2, §5.8.3, §5.8.4 | Part InfinityCategoryFoundations §11.2 | yes | yes | every tag cited with it occurs in that section |
| §5.7.6, §5.7.7, §5.7.8, §5.7.9, §5.8.4, §7.1.14, §7.1.15 | Part InfinityCategoryFoundations §11.3 | yes | yes | every tag cited with it occurs in that section |
| §5.8.4 | Part InfinityCategoryFoundations §11.4 | yes | yes | every tag cited with it occurs in that section |
| §5.2.8, §5.2.9, §5.7.1, §5.8.3, §6.7.6, §6.7.7, §6.8.5 | Part InfinityCategoryFoundations §12.1 | yes | yes | every tag cited with it occurs in that section |
| §5.2.9, §5.2.10, §5.8.3 | Part InfinityCategoryFoundations §12.3 | yes | yes | every tag cited with it occurs in that section |
| §3.1.6, §5.3.5, §5.3.6, §7.2.2 | Part InfinityCategoryFoundations §12.4 | yes | yes | every tag cited with it occurs in that section |
| §5.5.5 | Part InfinityCategoryFoundations §13.2 | yes | yes | every tag cited with it occurs in that section |
| §5.8.1 | Part InfinityCategoryFoundations §14.0 | yes | yes | every tag cited with it occurs in that section |
| §3.1.6, §5.8.1, §7.1.2 | Part InfinityCategoryFoundations §14.1 | yes | yes | every tag cited with it occurs in that section |
| Layer 3 intro, §3.1.6, §4.2.3, §5.8.1 | Part InfinityCategoryFoundations §14.2 | yes | yes | every tag cited with it occurs in that section |
| Layer 3 intro, §5.7.9, §5.8.1 | Part InfinityCategoryFoundations §14.3 | yes | yes | every tag cited with it occurs in that section |
| Layer 4 intro, §4.2.1, §6.1.1, §7.3 intro, §7.3.1 | Part InfinityCategoryFoundations §14.4 | yes | yes | every tag cited with it occurs in that section |
| §1.1.4, §1.1.5, §1.2.3, §1.2.8, §1.3.3, §1.3.8, §4.3.3, §6.1.5 and 6 more | Part CartesianFibrations §1.1 | yes | yes | every tag cited with it occurs in that section |
| §1.2.8, §1.2.9, §1.3.3, §1.3.7, §1.4.5, §1.4.6, §4.3.2, §4.3.3 and 2 more | Part CartesianFibrations §1.2 | yes | yes | every tag cited with it occurs in that section |
| §1.3.8, §1.5.2, §3.2.7, §4.1.2, §4.1.3, §4.1.7, §4.2.6, §4.3.2 and 18 more | Part CartesianFibrations §1.3 | yes | yes | every tag cited with it occurs in that section |
| §4.1.8, §4.2.7, §4.3.5 | Part CartesianFibrations §1.4 | yes | yes | every tag cited with it occurs in that section |
| Layer 4 intro, §4.1.2, §5.5.5 | Part CartesianFibrations §2.1 | yes | yes | every tag cited with it occurs in that section |
| §4.1.13, §4.2.2, §6.4.4 | Part CartesianFibrations §2.2 | yes | yes | every tag cited with it occurs in that section |
| §4.1.8, §4.1.9, §4.2.1, §4.2.2, §4.2.6, §5.5.6, §5.7.6, §5.7.8 and 3 more | Part CartesianFibrations §2.3 | yes | yes | every tag cited with it occurs in that section |
| §1.4.5, §4.1.11, §4.3.5, §5.1.10, §6.2.6, §6.8.2 | Part CartesianFibrations §3.1 | yes | yes | every tag cited with it occurs in that section |
| §4.1.11, §4.2.8, §4.3.3, §5.4.2, §7.3.2 | Part CartesianFibrations §3.3 | yes | yes | every tag cited with it occurs in that section |
| §4.2.5, §6.5.1 | Part CartesianFibrations §4.1 | yes | yes | read: §4.1.10 defines `sTr` as cocartesian sections `N(C_{C/}) → E`; in `SSet.{u}` when `N(C)`, `E` are, as §4.2.5 now assumes |
| §4.1 intro, §4.1.12, §4.1.13, §5.1.3, §6.5.4 | Part CartesianFibrations §4.2 | yes | yes | every tag cited with it occurs in that section |
| §5.1.3 | Part CartesianFibrations §4.2.17 | yes | yes | every tag cited with it occurs in that section |
| §4.2.5, §5.6.1 | Part CartesianFibrations §4.3 | yes | yes | read: §4.3.12 (tag 037P) is the bijection onto classes with `E` in `SSet.{u}`; §4.2.5 and §5.6.1 now use it at that size |
| §6.4.1 | Part CartesianFibrations §5.1.4 | yes | yes | every tag cited with it occurs in that section |
| §6.3.1, §6.3.2, §6.5.2 | Part CartesianFibrations §5.2 | yes | yes | every tag cited with it occurs in that section |
| §6.7.1 | Part CartesianFibrations §5.2.4 | yes | yes | every tag cited with it occurs in that section |
| §6.5.5 | Part CartesianFibrations §5.3 | yes | yes | every tag cited with it occurs in that section |
| §6.5.5 | Part CartesianFibrations §5.4 | yes | yes | every tag cited with it occurs in that section |
| §4.3.4, §5.5.2 | Part CartesianFibrations §6.1 | yes | yes | every tag cited with it occurs in that section |
| Layer 6 intro | Part CartesianFibrations §6.2 | yes | yes | every tag cited with it occurs in that section |
| Layer 6 intro, §6.2.6, §6.3.1, §6.3.2 | Part CartesianFibrations §6.2.2 | yes | yes | every tag cited with it occurs in that section |
| Layer 6 intro, §6.2.6, §6.6.1 | Part CartesianFibrations §6.2.6 | yes | yes | read with Cisinski–Nguyen Thm 2.4 |
| Layer 6 intro, Downstream consumers, Scope and ownership | Part CartesianFibrations §6.3 | yes | yes | every tag cited with it occurs in that section |
| Layer 6 intro, §6.2.3, §6.8.2, §6.9.6, Scope and ownership | Part CartesianFibrations §6.3.1 | yes | yes | read: monic categorical equivalence `K → L`, smallness clause for regular uncountable `κ`; covers §6.2.3, §6.8.2, §6.9.6 |
| Layer 6 intro, §6.2.4, §7.1.13, Scope and ownership | Part CartesianFibrations §6.3.3 | yes | yes | every tag cited with it occurs in that section |
| Layer 6 intro, §6.4.2, Scope and ownership | Part CartesianFibrations §6.3.4 | yes | yes | every tag cited with it occurs in that section |
| Layer 6 intro, §6.4.2, Scope and ownership | Part CartesianFibrations §6.3.5 | yes | yes | every tag cited with it occurs in that section |
| Layer 6 intro, §6.4.2, Scope and ownership | Part CartesianFibrations §6.3.7 | yes | yes | read: extension of morphisms preserving cocartesian edges along monic categorical equivalences; covers §6.4.2 |
| §5.4.1, §5.5.3 | Part CartesianFibrations §7.1 | yes | yes | every tag cited with it occurs in that section |
| §5.4.2, §5.5.3 | Part CartesianFibrations §7.2 | yes | yes | every tag cited with it occurs in that section |
| §2.2.2, §2.2.3, §3.2.4, §4.1.10, §4.2.8, §4.3.3, §4.3.5, §4.3.10 and 3 more | Part CartesianFibrations §7.3 | yes | yes | every tag cited with it occurs in that section |
| §5.5.2, Dependencies, From ModelCategoryTheory | Part WeakFactorizationSystems §2.1.1 | yes | yes | read on main: small object argument |
| §5.5.2, Dependencies, From ModelCategoryTheory | Part WeakFactorizationSystems §2.1.2 | yes | yes | read on main: `(I.rlp.llp, I.rlp)` is a weak factorization system |
| §4.3.5, Dependencies, §5.2.10, From ModelCategoryTheory | Part KanQuillen §1.2.1 | yes | yes | read at the open pull request that adds the Part (#5440): the Kan–Quillen structure, fibrant objects, fibrations between Kan complexes |
| §4.3.5, §4.3.7, §4.3.8, Dependencies, §5.2.10, From ModelCategoryTheory | Part KanQuillen §2.3.2 | yes | yes | read at #5440: a Kan fibration is trivial exactly when it is a weak homotopy equivalence |
| §5.2.10, Dependencies, From ModelCategoryTheory | Part MonoidalModelCategories §3.1.1 | yes | yes | read at #5440: simplicial model categories with the pullback-power forms |
| §5.2.10, Dependencies, From ModelCategoryTheory | Part MonoidalModelCategories §5.1.4 | yes | yes | read at #5440: fibrant-cofibrant objects locally Kan; weak equivalences between them are simplicial homotopy equivalences |
| Layer 7 intro, §7.0 intro, §7.0.1, From Mathlib, From EnrichedCategories | EnrichedCategories §1.1.1 | yes | yes | read at #5440: `CenterUnitGradedNatTrans V F G` as `GradedNatTrans (𝟙_ (Center V)) F G` |
| Layer 6 intro, Layer 7 intro, Downstream consumers, Scope and ownership | GeneralizedCohomology §2.11 | yes | yes | read on main and in this pull request: units on marked straightening; boundary stated in Scope and ownership; see R02 for the representable functor |

## Not verifiable

- Nguyen, arXiv:1908.06879, Thm 4.45: cited in §6.2.6, §6.3.1 and §6.3.2 through Part CartesianFibrations §6.2.2; the text was not read in this review.
- The proofs of Kerodon Rem. 8.6.8.7 and Prop. 8.6.7.12 use cartesian conjugates, which no roadmap states; the README says so and proves §7.3.3 without them.
- Whether #4660 to #4667 were merged or closed: only their absence from the open roadmap pull requests was observed (C01).

## Source issues

- **Error** in Cisinski–Nguyen at Thm 2.9, pp. 10–11 (and the same hypothesis in Thm 2.11, p. 12): the source says it suffices that, over the edge, an edge is cocartesian if and only if it is cartesian; it should be that the restriction is also a cartesian fibration (`X = Δ^{1,2}`, `Y = X ⊔ pt` over `Δ[2]` is a counterexample); affects a stated result.
- **Misprint** in Cisinski–Nguyen at Thm 4.8, p. 19: the source says the map from the morphism classifier goes to `E × E`; it should be `B × B`; affects nothing.
- **Misprint** in Kerodon at Def. 5.6.6.1 (tag 038A), p. 1284: the source says the comparison map goes from `Fun(F(X), F(Y))` to `Hom_𝒮(X, Y)`; it should be to `Hom_𝒮(F(X), F(Y))`; affects nothing.
- **Misprint** in Kerodon at Def. 8.6.8.1 (tag 019V), p. 2103: the source says "cartesian vibration"; it should be "cartesian fibration"; affects nothing.

## For the human reviewers

- **Licence.** Kerodon (kerodon.net, PDF of 25 June 2026) carries 473 of about 595 locators; it is an online text with stable tags and no printed edition. Its terms of use were not settled here; no passage is copied.
- **Licence.** Layer 6 rests on Cisinski–Nguyen, arXiv:2210.08945v1, cited as a preprint; the README gives no journal reference.
- **Scope of sections.** README §1.1–§1.5 and §2.1–§2.2 treat the subjects of Kerodon §5.4.1–§5.4.9 in the same order, and §6.2, §6.4–§6.7 those of Cisinski–Nguyen §3–§7; in both the *Needs:* chains force the order. Whether these parallels are acceptable is a human's call.
