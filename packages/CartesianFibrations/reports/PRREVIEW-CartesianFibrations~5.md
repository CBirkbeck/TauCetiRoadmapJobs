# Review of CartesianFibrations (pull request #5273 at c5f5a3e)
Folder: `TauCetiRoadmap/InfinityCategoryTheory/CartesianFibrations/`
**Verdict:** needs changes

**Summary.** Changes are needed for one reason, and it is not a false statement: every statement sampled agrees with its source at its locator, the examples recompute, and the file elaborates. The existence of the cocartesian and cartesian model structures over `S^♯`, a headline of the README, can be stated against the pinned libraries in ten lines, yet the module docstring lists it as not statable; the same holds for the extension and isofibration theorems of §6.3 once a three-line definition is copied. All four findings of the previous review are repaired. There are three small corrections and one format note, none blocking; the direction of ownership between this family and GeneralizedCohomology §2.11 is left to the human reviewers.

Previous review (of this folder at 42a5d0f), finding by finding. R01 (five definitions with body `sorry`) repaired: the definitions and the five theorems about them are gone, `fiberMapOfSquare` and `orientedFiberProduct.δ` carry their proofs, and the docstring now reads "everything about the homotopy colimit and the weighted nerve of a diagram `C ⥤ SSet` (§4.2 to §4.5)" under "Not stated". R02 (layers follow Kerodon §5.1 to §5.3) repaired: the three sentences are gone and the seven layers no longer map onto a run of that source (Layer 1 ends with exponentiation, Layer 5 and most of Layer 6 are not Kerodon's, Layer 7 collects what no later layer uses). R03 (GeneralizedCohomology §2.11 not cited) repaired: "Boundary with GeneralizedCohomology. GeneralizedCohomology §2.11 (G2.11) […] plans some statements of this roadmap as steps towards straightening. They are stated here as follows, each with how it differs from G2.11". R04 (§3.2.5, §3.2.10 against Part KanQuillen §3.5.3) repaired: "`holim→(F)` is the diagonal of the simplicial replacement of `F` (ModelCategoryTheory, Part KanQuillen §3.5.3)", and §4.2.5 and §4.2.10 are stated as that label read through the identification. C01 repaired (the theorem is proved and marked "sanity check of the definition"); C02 repaired (the docstring gives §6.3.1 its own reason); C03 repaired (the description says "This PR replaces the Parts […] of #2270"); C04 repaired ("outside this roadmap and belong to planned Parts of the family that are not yet written"); N01, N02 and N03 repaired.

## R01 (P2) — The model structures of §5.3.1 and §5.3.2 over `S^♯` can be stated at the pins, and the docstring says they cannot

`Suggested.lean` is the test the finished roadmap is held against, and the layer the README spends most of its new mathematics on (Layers 5 and 6) is almost absent from it: none of the last three headline bullets of the Summary is stated, and of Layers 5 and 6 the file has the natural marking, one sanity check and §6.3.2. The docstring says that §5.2 to §6.4 "need the generating set of §5.2.3, the functor `μ`, relative mapping objects, and terms of `HomotopicalAlgebra.ModelCategory (Over B)` with stated classes". For the headline "with the cocartesian fibrations as fibrant objects over `S^♯`" none of these is needed: by §5.3.1 (a) and §5.3.2 the structure is the one whose cofibrations have monic underlying map and whose fibrant objects are the `X^♮ → S^♯`, and both classes are expressible with `TauCeti.MarkedSSet`, `SSet.CoCartesianFibration` and `SSet.Edge.IsCoCartesian`. This elaborates at the pin, `sorry` the only warning (the form is the one Part InfinityCategoryFoundations uses for `exists_covariantModelCategory`):

```lean
theorem exists_coCartesianModelCategory (S : SSet.{u}) :
    ∃ M : ModelCategory (Over (MarkedSSet.sharp.obj S)),
      @cofibrations _ _ M.categoryWithCofibrations =
        (fun _ _ f ↦ Mono (MarkedSSet.forget.map f.left)) ∧
      ∀ X : Over (MarkedSSet.sharp.obj S), @IsFibrant _ _ M.categoryWithFibrations _ X ↔
        CoCartesianFibration (MarkedSSet.forget.map X.hom) ∧
          ∀ e : X.left.toSSet _⦋1⦌, e ∈ X.left.marked ↔
            (Edge.mk' e).IsCoCartesian (MarkedSSet.forget.map X.hom) := by
  sorry
```

The cartesian form elaborates as well, with `CartesianFibration` and `IsCartesian`, and there the fibrant objects can also be given as the objects whose structure map lies in `MarkedSSet.markedAnodyneExtensions.rlp`, which tests §5.2.7 (b).

The smallest change: state the two existence theorems and take §5.3.1 and §5.3.2 over `S^♯` out of the "Not stated" bullet (the structure over a general marked base `B⁺` does need the marked left anodyne class and stays there). The same reading applies to §6.3.1 and §6.3.3, which the docstring excludes "for want of" categorical equivalences of simplicial sets: with the three-line definition of Part InfinityCategoryFoundations §7.6.3 copied, as `IsIsoRel` and `IsMinimal` already are, both elaborate at the pin (`(monomorphisms SSet ⊓ categoricalEquivalences).rlp U` for a cocartesian fibration `U`; the pullback square of §6.3.1 for a monic categorical equivalence `i`). They would be stated too, or the docstring would say that the definition is deliberately not copied.

## C01 — Eight references give a section number that is not the section holding the statement

A reader who follows them lands in the wrong section. In Part InfinityCategoryFoundations: tag 01F1 is in §7.5, not "§8.5" (route of §2.3.4); tags 0238 and 034R are in §8.4, not "§10.7" (same route); tag 01PL is in §10.8, not "§12.8" (route of §1.2.1); tag 0153 is in §5.10, not "§6.5" (route of §4.2.9); tag 02LJ is in §5.14, not "§7.7" (route and `*Needs:*` line of §4.4.6; §4.1.9 cites it correctly). For the first four the `*Needs:*` line of the same label has the right number. Within this README, the reflective-subcategory fact of Adámek–Rosický is said to be "used in §4.1.3" in the supplier contracts and in the References; it is used in §5.1.3.

## C02 — The edge clause of the exponentiation theorem is statable and is not stated

The Summary gives §1.5.4 as "a cartesian fibration with vertexwise cartesian edges"; `coCartesianFibration_ihom_map` states only that `(ihom B).map p` is a cocartesian fibration. Clause (2′) elaborates at the pin with `SSet.evalAt`, which the file already imports: for an edge `e` of `(ihom B).obj X`, `e.IsCoCartesian ((ihom B).map p) ↔ ∀ b : B _⦋0⦌, (e.map (SSet.evalAt b X)).IsCoCartesian p`. It would be added: §3.1.4 and §3.1.5 use that clause, not only the fibration.

## C03 — The route of §5.3.1 names the wrong label and its `*Needs:*` line omits the two that make the slice an instance

"Part CylinderModelStructures §3.1.1 (the slice form of §3.1.1)" should read "the slice form of §2.2.1". That §3.1.1 gives the cofibrations, the fibrant objects and uniqueness only; clauses (c), (d) and the combinatorial and left proper part of (e) come from §2.2.1 and §2.2.2 of that Part applied to the structure which its §1.1.5 and §1.2.4 put on the slice, and these two labels are not in the `*Needs:*` line of §5.3.1 nor in the supplier contracts.

## N01 — The first example of Layer 6 uses `C` and `B` without introducing them

"For `U = ({1} ⊆ Δ[1])` and `D = ∂Δ[1]`, `Fun(C/B, D) = Λ[2, 0] → Δ[1]`": say `U : C → B` with `C = {1}`, `B = Δ[1]`; the code span around `U = …` is also broken over a line end after `U`.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.4 (Kerodon, Cor. 5.1.4.11, Prop. 5.1.4.17, 5.1.4.21, Cor. 5.1.4.22, lines 38664–38960) | `∅ → Δ[0]`; `Δ[1] → Δ[0]`; §1.4.10 for `n = 2`, `i = 1, 2` | `∅`: right and cartesian, fibers Kan. `Δ[1]`: cartesian, fiber not Kan, not right. Fillers stay in `X′` by §1.4.7 | Agrees | none |
| §2.1 (Kerodon, Def. 5.1.5.1 to Prop. 5.1.5.19) and its two Examples | `Chain[[2]] → [2]`; poset `a<b<u<x`, `a<t<x` over `[1]×[1]` | `{0}⊆{0,1,2}` not locally cocartesian (`{0,2}`). `t→x` not `r`-cartesian (`b≤x`, `b≰t`); `π₁∘r`: `{a,b,t}` has no largest element | Agrees | none |
| §2.3 (Kerodon, Def. 5.1.7.1, Prop. 5.1.7.15, line 39874; HTT, Cor. 2.4.4.4, p. 132) | `E′ ⊊ E` one vertex of the two-object contractible groupoid; `E = ∅` | Fibers `∅ → pt` outside `E′`: not an equivalence over `E`, yet a categorical equivalence. `E = ∅`: both sides true | Agrees | C01 (route of §2.3.4) |
| §3.3 (Kerodon, Thm 5.2.4.1, Cor. 5.2.4.2, 5.2.4.4, lines 40876–40915) | Hypotheses read; `Δ[0] ⋆_{Δ[0]} Δ[0]` | Source: `U : M → Δ[1]` functor of ∞-categories, conditions (1)–(3), `R|M₀ = F`, `R|M₁ = id`. Join is `Δ[1]` | Agrees | none |
| §4.2 (Kerodon, Constr. 5.3.2.1, Prop. 5.3.2.17; Part KanQuillen §3.5.3) | `∅ → Δ[0]` on `[1]`; constant `Δ[0]` on `[1]`; `n`-simplices | Fiber over `0` empty. `holim = Δ[1]`, colimit `Δ[0]`. `∐_σ F(σ(0))_n` on both sides | Agrees | C01 (route of §4.2.9) |
| §4.3 (Kerodon, Def. 5.3.3.1, Prop. 5.3.3.15, Ex. 5.3.3.17, Cor. 5.3.3.20, lines 42669–42725; HTT, Lemma 3.2.5.11, p. 198) | `{1} ⊆ Δ[1]` on `[1]`; `A = Λ[n, i]`; cartesian form | One edge `(0,∗)→(1,1)`, none to `(1,0)`. `Λ[n,i]` contains the face opposite `n` iff `i < n`. Edges `(f, x → F(f)y)` | Agrees | none |
| §4.4 (Kerodon, Def. 5.3.4.2, Constr. 5.3.4.11, Prop. 5.3.4.20, line 43092) | `Q = {j ≤ i} ⊆ [n]²`, `F(i) = Δ[i]`; `ℤ/2` | Image: chains with `j_m ≤ i₀`. Trivial `Δ[0]` and free `Eℤ/2`: equivalent, no transformation `Δ[0] → Eℤ/2` (no fixed point) | Agrees | C01 (§4.4.6) |
| §4.5.2, §4.5.5, headlines (Kerodon, Thm 5.3.5.6, 5.3.5.7, lines 43177–43198; HTT, Prop. 3.2.2.10, p. 183) | Hypotheses; route (2) ⇒ (1) | Source: `E` an ∞-category, (1) cocartesian and scaffold, (2) categorical equivalence. Horizontal edge over an isomorphism is invertible in `h holim`, so isomorphisms lift | Agrees | none |
| §5.1 (Nguyen, 4.19–4.24; HTT, Def. 3.1.1.8, p. 150) | `μ(X^♭)` for a nerve; `(X × Y)^♭` | All-identity simplices of a nerve are vertices. `(a, b)` degenerate iff both are, so `(X×Y)^♭ = X^♭ × Y^♭` | Agrees | C01 ("§4.1.3" for §5.1.3) |
| §5.2 (Nguyen, Def. 4.32, Lemma 4.33, 4.34, Prop. 4.37; Cisinski–Nguyen, Def. 1.6, Rem. 1.9, 1.10; HTT, Cor. 3.1.1.7, p. 150) | `{0}^♯ → (Δ[1])^♯`; `r` of §5.2.7 (d); `Λ[2, 0]` | `{0} ⊆ Δ[1]` a sieve, no retraction: left, not right anodyne. `r(Δ[n]×{0}) ⊆ d₁`, in `Λ[n,0]`. HTT has `Λ[2,2]`; dual `Λ[2,0]` | Agrees | none |
| §5.3 (Nguyen, Thm 4.29, Def. 4.30; Cisinski–Nguyen, Thm 1.11; HTT, Prop. 3.1.3.7, p. 157; Part CylinderModelStructures §2.2.1, §2.2.2, §3.1.1) | Lean statement over `S^♯`, both variances | Cofibrations: monic underlying map; fibrant: cocartesian fibration with exactly its cocartesian edges marked. Elaborates, one `sorry` warning | README agrees; Lean absent | R01, C03 |
| §5.5 (HTT, Rem. 3.1.4.6, p. 162; Thm 3.1.5.1, p. 163; Prop. 3.1.5.3, p. 165) | `S` Kan; `(Δ[1])^♭ → Δ[0]` | Over a Kan base cartesian = cocartesian edges = isomorphisms, same fibrant objects. `Δ[1] → Δ[0]` not a categorical equivalence | Agrees | none |
| §6.3 (Kerodon, Prop. 5.6.7.2, Cor. 5.6.7.3, 5.6.7.5, 5.6.7.6, 5.6.7.8, lines 49506–49590; Cisinski–Nguyen, Cor. 2.5, Prop. 2.7) | `N({0<2}) ⊆ Δ[2]`; Lean of §6.3.1, §6.3.3 with the copied definition | Isofibration, not cocartesian. Source: `C₀ ⊆ C` a categorical equivalence. Both Lean forms elaborate | Agrees; statable | R01 |
| §6.4 (HTT, Thm 3.1.5.1, Prop. 3.1.5.2–3.1.5.6) | `(Δ[1])^♭ → (Δ[1])^♯` | Underlying map an isomorphism; fibrant models `Δ[1]` and `J` not equivalent; equivalence after localization | Agrees | none |
| §6.1.5, §6.1.6, headline (Kerodon, Prop. 5.3.6.7, line 43491; Lemma 5.3.6.3) and the Layer 6 example | `C = {1} ⊆ B = Δ[1]`, `D = ∂Δ[1]`; `Λ[n,i] ∩ Δ[n]_{≥ j}` | Fibers `pt`, two points; two edges: `Λ[2,0]`, cartesian, not cocartesian. For `i > 0`, `j ≥ 1` the intersection is everything | Agrees | N01 |
| §6.2.2, §6.2.8, headline (Nguyen, Thm 4.45; Cisinski–Nguyen, Lemma 1.13, Thm 1.14; Nguyen C, Cor. 3.4; HTT, Prop. 3.3.1.1, p. 204; Part CylinderModelStructures §1.3.4, §3.3.2) | Hypotheses on each side | Source: cellular marked right anodyne against a marked left fibration. Supplier: right deformation retract pulled back along a left fibration, pulled-back map monic | Agrees | none |
| §7.1 (Kerodon, Constr. 5.2.6.1, Rem. 5.2.6.6, Prop. 5.2.6.8) | `h_X`; simplicial set as presheaf | `(h_X.Elements)ᵒᵖ = Over X`; category of simplices with objects `([n], σ)` | Agrees | none |
| §7.2 (Kerodon, Cor. 5.2.7.3, Thm 5.2.7.1, lines 41435–41487; `TauCeti.CoveringSpace.monodromyEquivalenceOfLocallyPathConnectedSpace`) | Hypotheses | Kerodon: semilocally simply connected. Pin: `[LocallyPathConnectedSpace X] [SemilocallySimplyConnectedSpace X]`, values in `Type u`. README has both hypotheses | Agrees | none |
| §1.2.6, §1.4.9, §1.4.11, headlines, in Lean | `p = 𝟙`; `q = 𝟙`; `∅`; `Δ[1] → Δ[0]` | Each iff reduces to `P ↔ P` or `P ↔ True ∧ P`; `∅` and `Δ[1]` as in the first row | Agrees | none |
| §1.5.4, headline (Kerodon, Thm 5.2.1.1, line 40027; HTT, Prop. 3.1.2.1, p. 151) | `B = ∅`; clause (2′) in Lean | `Fun(∅, X) → Fun(∅, S)` an isomorphism. Clause (2′) elaborates with `SSet.evalAt` | Agrees; clause absent | C02 |
| §2.2.3, §2.3.10, headlines, in Lean (Kerodon, Thm 5.1.6.1; Prop. 5.1.7.15) | `C = ∅`, `C′ = D = D′ = Δ[0]`; `E = ∅` | `∅ → Δ[0]` cartesian; `F` not an equivalence, fiber map `∅ → Δ[0]` not one: both sides false. `E = ∅`: both true | Agrees | none |
| §1.3.1 and `IsLocallyCartesian` | `q(e)` degenerate at `s` | Pullback `Δ[1] × X_s`; `(0→1, e)` cartesian iff `e` cartesian over a point (horns with vertices `0..n−1 ↦ 0`); Lean and prose agree | Agrees | none |
| §3.1.6 (Kerodon, Prop. 5.2.2.8, line 40345) and `nonempty_coCartesianTransport` | Structure at the pin | `homotopy : fiber p s ⊗ Δ[1] ⟶ X`, edges `{x} × Δ[1]` cocartesian; uniqueness is `CoCartesianTransport.exists_isEquivalence` | Agrees | none |
| §7.4.9, §7.5.6, headlines (Kerodon, Thm 5.3.7.8, line 43991; Prop. 5.3.8.11, line 44296) | `δ ≫ π`; `N({0<1, 0<1′})`; `Eℤ/2 → Bℤ/2` | `F ≫ const ≫ ev₁ = F`. `(0≤1)` has no lift of `0 → 1′`: `ev₀` not cocartesian. `Eℤ/2` contractible, not minimal | Agrees | none |
| Conventions | `{x, y < z}` over `[1]`; `{y<z} ⊔ {w}`; `lastEdgeHornι 0` | `y → z` cocartesian, not cartesian (`x ≰ y`). `w` has no lift of `0<1`. `Λ[1,1]` is the vertex `1` | Agrees | none |
| `Suggested.lean` at the pin | One-tactic probe on the 13 sorried theorems | None closes by `rfl`, `simp`, `infer_instance` or assumption; the two sanity checks are marked as such | 13 `sorry` warnings, no error | none |

Supplier citations of the sections (every section is new):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.1.3 | ModelCategoryTheory, Part AccessibleLimits §7.1.4 | yes | yes, statement read | main |
| §5.2.1 | ModelCategoryTheory, Part CylinderModelStructures §1.1.1 | yes | yes, statement read | head of its open pull request |
| §5.1.6, §5.2.1 | ModelCategoryTheory, Part CylinderModelStructures §1.1.4 | yes | yes, statement read | head of its open pull request |
| §5.2.2 | ModelCategoryTheory, Part CylinderModelStructures §1.2.1 | yes | yes, statement read | head of its open pull request |
| §5.2.2, §5.2.4 | ModelCategoryTheory, Part CylinderModelStructures §1.2.3 | yes | yes, statement read | head of its open pull request |
| §5.3.4, §6.2.2 | ModelCategoryTheory, Part CylinderModelStructures §1.3.4 | yes | yes, statement read | head of its open pull request |
| §5.3.4 | ModelCategoryTheory, Part CylinderModelStructures §2.1.2 | yes | yes, statement read | head of its open pull request |
| §5.3.4 | ModelCategoryTheory, Part CylinderModelStructures §2.1.3 | yes | label present; statement not read | head of its open pull request |
| §5.3.4 | ModelCategoryTheory, Part CylinderModelStructures §2.1.4 | yes | yes, statement read | head of its open pull request |
| §5.3.1, §6.4.2 | ModelCategoryTheory, Part CylinderModelStructures §2.2.1 | yes | yes, statement read | head of its open pull request |
| §5.3.1 | ModelCategoryTheory, Part CylinderModelStructures §2.2.2 | yes | yes, statement read | head of its open pull request |
| §4.5.8, §5.4.2, §6.2.1, §6.2.9, §6.4.3 | ModelCategoryTheory, Part CylinderModelStructures §2.2.4 | yes | yes, statement read | head of its open pull request |
| §5.3.1, §6.4.2 | ModelCategoryTheory, Part CylinderModelStructures §3.1.1 | yes | yes, statement read | head of its open pull request |
| §6.2.2 | ModelCategoryTheory, Part CylinderModelStructures §3.2.2 | yes | yes, statement read | head of its open pull request |
| §6.2.2 | ModelCategoryTheory, Part CylinderModelStructures §3.3.2 | yes | yes, statement read | head of its open pull request |
| §4.2.9, §5.2.8, §5.4.5 | ModelCategoryTheory, Part KanQuillen §1.2.1 | yes | yes, statement read | head of its open pull request |
| §4.2.1, §4.2.5, §4.2.10 | ModelCategoryTheory, Part KanQuillen §3.5.3 | yes | yes, statement read | head of its open pull request |
| §5.4.2 | ModelCategoryTheory, Part ModelCategories §1.1.1 | yes | yes, statement read | head of its open pull request |
| §4.2.9, §4.5.8, §5.5.2, §6.2.1, §6.4.1, §6.4.3 | ModelCategoryTheory, Part ModelCategories §2.1.1 | yes | yes, statement read | head of its open pull request |
| §6.2.1 | ModelCategoryTheory, Part ModelCategories §2.1.3 | yes | yes, statement read | head of its open pull request |
| §4.5.8 | ModelCategoryTheory, Part ModelCategories §2.1.4 | yes | yes, statement read | head of its open pull request |
| §4.5.8, §5.5.2, §6.2.7, §6.2.8, §6.4.1, §6.4.3 | ModelCategoryTheory, Part ModelCategories §2.2.1 | yes | yes, statement read | head of its open pull request |
| §4.2.10 | ModelCategoryTheory, Part ModelCategories §3.1.1 | yes | yes, statement read | head of its open pull request |
| §4.2.9, §4.5.8 | ModelCategoryTheory, Part ModelCategories §6.1.2 | yes | yes, statement read | head of its open pull request |
| §4.2.9 | ModelCategoryTheory, Part ModelCategories §6.1.3 | yes | yes, statement read | head of its open pull request |
| §4.2.8 | ModelCategoryTheory, Part ModelCategories §6.2.6 | yes | yes, statement read | head of its open pull request |
| §5.4.5, §5.5.3 | ModelCategoryTheory, Part MonoidalModelCategories §3.1.1 | yes | yes, statement read | head of its open pull request |
| §5.4.5 | ModelCategoryTheory, Part MonoidalModelCategories §5.1.1 | yes | yes, statement read | head of its open pull request |
| §5.1.6 | ModelCategoryTheory, Part WeakFactorizationSystems §2.1.1 | yes | yes, statement read | main |
| §5.1.6 | ModelCategoryTheory, Part WeakFactorizationSystems §2.1.2 | yes | yes, statement read | main |
| §1.5.1, §3.1.12, §3.1.13, §3.1.14, §3.3.1, §7.2.5 and 1 more | InfinityCategoryFoundations Layer 1 | yes | statements quoted in the supplier contracts; layer present | cited as a whole with the source statement |
| §2.3.2, §4.2.9, §5.5.2, §5.5.3, §6.1.3, §6.2.8 and 1 more | InfinityCategoryFoundations Layer 7 | yes | statements quoted in the supplier contracts; layer present | cited as a whole with the source statement |
| §1.4.17, §2.3.11, §4.2.9, §4.5.8, §6.2.7, §6.4.2 and 1 more | InfinityCategoryFoundations Layer 9 | yes | statements quoted in the supplier contracts; layer present | cited as a whole with the source statement |
| §7.3.7 | InfinityCategoryFoundations §1.1 | yes | tagged statements present; not read one by one | every tag quoted with it occurs in the section |
| §2.2.2, §2.3.4, §2.3.5 | InfinityCategoryFoundations §1.2 | yes | tagged statements present; not read one by one | every tag quoted with it occurs in the section |
| §7.0.1 | InfinityCategoryFoundations §2.0.2 | yes | yes, statement read | label read |
| §1.2.1, §1.2.3, §1.2.4, §1.2.6, §2.2.1 | InfinityCategoryFoundations §2.1 | yes | tagged statements present; not read one by one | every tag quoted with it occurs in the section |
| §4.2.4 | InfinityCategoryFoundations §2.2 | yes | tagged statements present; not read one by one | every tag quoted with it occurs in the section |
| §2.1.11 | InfinityCategoryFoundations §3.9 | yes | tagged statements present; not read one by one | every tag quoted with it occurs in the section |
| §1.4.2 | InfinityCategoryFoundations §4.1 | yes | tagged statements present; not read one by one | every tag quoted with it occurs in the section |
| §3.4.5, §7.1.2, §7.2.3 | InfinityCategoryFoundations §4.2 | yes | tagged statements present; not read one by one | every tag quoted with it occurs in the section |
| §1.2.6, §1.4.4, §2.3.1, §3.2.6 | InfinityCategoryFoundations §5.1 | yes | tagged statements present; not read one by one | every tag quoted with it occurs in the section |
| §1.1.1, §1.4.12, §1.5.2 | InfinityCategoryFoundations §5.2 | yes | tagged statements present; not read one by one | every tag quoted with it occurs in the section |
| §3.3.3, §4.3.8, §4.4.5, §4.5.3, §6.1.4, §6.3.2 | InfinityCategoryFoundations §5.3 | yes | tagged statements present; not read one by one | every tag quoted with it occurs in the section |
| §1.4.18, §1.5.3, §2.3.1, §4.1.1, §4.1.2, §4.5.2 and 4 more | InfinityCategoryFoundations §5.4 | yes | tagged statements present; not read one by one | every tag quoted with it occurs in the section |
| §2.3.9, §3.1.13 | InfinityCategoryFoundations §5.6 | yes | tagged statements present; not read one by one | every tag quoted with it occurs in the section |
| §3.1.11, §3.1.14, §3.4.5, §4.1.1, §4.4.6, §7.1.2 and 3 more | InfinityCategoryFoundations §5.7 | yes | tagged statements present; not read one by one | every tag quoted with it occurs in the section |
| §4.4.6, §6.2.7 | InfinityCategoryFoundations §5.8 | yes | tagged statements present; not read one by one | every tag quoted with it occurs in the section |
| §3.1.13, §4.1.1, §4.1.7 | InfinityCategoryFoundations §5.9 | yes | tagged statements present; not read one by one | every tag quoted with it occurs in the section |
| §3.1.13, §3.3.1, §4.2.9, §5.2.8, §6.1.1 | InfinityCategoryFoundations §5.10 | yes | tagged statements present; not read one by one | every tag quoted with it occurs in the section |
| §3.2.1, §3.2.5 | InfinityCategoryFoundations §5.11 | yes | tagged statements present; not read one by one | every tag quoted with it occurs in the section |
| §1.4.13, §1.4.14, §1.4.15, §1.4.17, §2.1.7, §3.3.1 and 2 more | InfinityCategoryFoundations §5.13 | yes | tagged statements present; not read one by one | every tag quoted with it occurs in the section |
| §1.1.5, §4.1.9 | InfinityCategoryFoundations §5.14 | yes | tagged statements present; not read one by one | every tag quoted with it occurs in the section |
| §1.4.5, §2.3.3, §2.3.9, §3.2.6, §3.3.3, §4.1.2 and 2 more | InfinityCategoryFoundations §7.1 | yes | tagged statements present; not read one by one | every tag quoted with it occurs in the section |
| §1.1.3, §1.4.9, §2.1.6, §3.1.13 | InfinityCategoryFoundations §7.2 | yes | tagged statements present; not read one by one | every tag quoted with it occurs in the section |
| §2.3.4, §2.3.7, §3.1.13, §4.1.3, §4.4.7, §6.2.4 and 1 more | InfinityCategoryFoundations §7.3 | yes | tagged statements present; not read one by one | every tag quoted with it occurs in the section |
| §1.2.5, §2.3.8, §3.3.5, §4.1.3, §5.4.1 | InfinityCategoryFoundations §7.4 | yes | tagged statements present; not read one by one | every tag quoted with it occurs in the section |
| §2.2.1, §2.2.3, §2.2.4, §2.3.4, §2.3.8, §3.3.5 and 2 more | InfinityCategoryFoundations §7.5 | yes | tagged statements present; not read one by one | every tag quoted with it occurs in the section |
| §1.4.16, §1.4.17, §2.2.1, §2.3.1, §2.3.8, §6.3.3 | InfinityCategoryFoundations §7.6 | yes | tagged statements present; not read one by one | every tag quoted with it occurs in the section |
| §4.4.6 | InfinityCategoryFoundations §7.7 | yes | no: the statement used (tag 02LJ) is in §5.14 of that Part | wrong section number, C01 |
| §1.4.18 | InfinityCategoryFoundations §7.7.3 | yes | yes, statement read | label read |
| §1.4.18 | InfinityCategoryFoundations §7.7.4 | yes | yes, statement read | label read |
| §1.4.18 | InfinityCategoryFoundations §7.7.5 | yes | yes, statement read | label read |
| §1.4.18 | InfinityCategoryFoundations §7.8.1 | yes | yes, statement read | label read |
| §1.4.16, §2.3.8, §6.3.2 | InfinityCategoryFoundations §7.9 | yes | tagged statements present; not read one by one | every tag quoted with it occurs in the section |
| §6.1.5, §6.4.1 | InfinityCategoryFoundations §7.10 | yes | tagged statements present; not read one by one | every tag quoted with it occurs in the section |
| §2.2.5, §2.3.4, §2.3.9, §3.4.2, §3.4.3, §3.4.6 and 3 more | InfinityCategoryFoundations §7.12 | yes | tagged statements present; not read one by one | every tag quoted with it occurs in the section |
| §4.2.6, §4.4.1, §4.5.2, §4.5.5, §6.1.3 | InfinityCategoryFoundations §7.13 | yes | tagged statements present; not read one by one | every tag quoted with it occurs in the section |
| §2.3.3, §2.3.4, §2.3.8, §2.3.9, §3.3.3, §3.3.4 and 5 more | InfinityCategoryFoundations §7.14 | yes | tagged statements present; not read one by one | every tag quoted with it occurs in the section |
| §7.5.1, §7.5.2, §7.5.3, §7.5.4, §7.5.5, §7.5.6 | InfinityCategoryFoundations §8.1 | yes | tagged statements present; not read one by one | every tag quoted with it occurs in the section |
| §2.2.3, §2.2.5, §2.3.4, §2.3.7, §3.3.5, §4.5.2 and 6 more | InfinityCategoryFoundations §8.2 | yes | tagged statements present; not read one by one | every tag quoted with it occurs in the section |
| §2.3.8, §3.3.1, §3.3.2, §3.3.3, §3.3.4, §3.3.5 and 1 more | InfinityCategoryFoundations §8.3 | yes | tagged statements present; not read one by one | every tag quoted with it occurs in the section |
| §2.3.4, §4.5.1 | InfinityCategoryFoundations §8.4 | yes | tagged statements present; not read one by one | every tag quoted with it occurs in the section |
| §6.1.4, §6.1.5, §6.3.4, §7.4.6 | InfinityCategoryFoundations §8.5 | yes | tagged statements present; not read one by one | every tag quoted with it occurs in the section |
| §1.3.5, §2.1.11, §2.2.2, §2.3.5, §3.2.7, §7.3.1 | InfinityCategoryFoundations §10.1 | yes | tagged statements present; not read one by one | every tag quoted with it occurs in the section |
| §3.3.1, §7.4.4 | InfinityCategoryFoundations §10.2 | yes | tagged statements present; not read one by one | every tag quoted with it occurs in the section |
| §2.3.6, §7.3.5, §7.4.1, §7.4.2, §7.4.4, §7.4.5 and 1 more | InfinityCategoryFoundations §10.4 | yes | tagged statements present; not read one by one | every tag quoted with it occurs in the section |
| §1.2.1, §3.2.7 | InfinityCategoryFoundations §10.5 | yes | tagged statements present; not read one by one | every tag quoted with it occurs in the section |
| §1.2.1, §1.2.2, §1.2.3, §1.2.4, §1.3.5, §2.1.3 and 3 more | InfinityCategoryFoundations §10.8 | yes | tagged statements present; not read one by one | every tag quoted with it occurs in the section |
| §4.1.1, §4.1.8, §4.2.9, §6.1.1, §7.4.9 | InfinityCategoryFoundations §11.3 | yes | tagged statements present; not read one by one | every tag quoted with it occurs in the section |
| §2.1.11, §2.1.12 | InfinityCategoryFoundations §11.6 | yes | tagged statements present; not read one by one | every tag quoted with it occurs in the section |
| §4.3.7 | InfinityCategoryFoundations §11.7 | yes | tagged statements present; not read one by one | every tag quoted with it occurs in the section |
| §2.2.1, §2.2.2, §2.2.3 | InfinityCategoryFoundations §12.1 | yes | tagged statements present; not read one by one | every tag quoted with it occurs in the section |
| §2.1.11 | InfinityCategoryFoundations §12.2 | yes | tagged statements present; not read one by one | every tag quoted with it occurs in the section |
| §2.1.11, §2.2.2 | InfinityCategoryFoundations §12.3 | yes | tagged statements present; not read one by one | every tag quoted with it occurs in the section |
| §2.2.3, §2.3.4, §2.3.5, §2.3.10 | InfinityCategoryFoundations §12.4 | yes | tagged statements present; not read one by one | every tag quoted with it occurs in the section |
| §4.3.7 | InfinityCategoryFoundations §12.6 | yes | tagged statements present; not read one by one | every tag quoted with it occurs in the section |
| §3.3.1, §4.2.6, §4.3.8, §4.5.2, §6.1.2, §6.1.3 | InfinityCategoryFoundations §12.8 | yes | tagged statements present; not read one by one | every tag quoted with it occurs in the section |
| §7.5.8, §7.5.9 | InfinityCategoryFoundations §13.4 | yes | tagged statements present; not read one by one | every tag quoted with it occurs in the section |
| §2.1.9, §6.3.6, §7.5.8 | InfinityCategoryFoundations §13.5 | yes | tagged statements present; not read one by one | every tag quoted with it occurs in the section |
| §2.1.8, §2.1.9, §2.1.10, §7.5.8 | InfinityCategoryFoundations §13.8 | yes | tagged statements present; not read one by one | every tag quoted with it occurs in the section |

- Source locators checked against the text: all 360 pairs of a Kerodon number and its tag found in the PDF of 25 June 2026 with the cited kind of statement; 31 Kerodon statements read for hypotheses; 28 HTT printed pages checked (all right; printed page = PDF page − 18) and 5 HTT statements read; 27 numbers of Nguyen, 14 of Cisinski–Nguyen, 5 of Nguyen C located, 10 of them read.
- Library declarations opened at the pin: `SSet.CoCartesianTransport`, `SSet.coCartesianFunctors`, `SSet.ihomOver`, `ihomOver.pre`, `SSet.evalAt`, `MarkedSSet.lastEdgeHornι`, `lastEdgeHornι_hom`, `MarkedSSet.markedAnodyneExtensions`, `horn.isIso_ι_one`, `TauCeti.CoveringSpace.monodromyEquivalenceOfLocallyPathConnectedSpace`, `IsCoveringMap.existsUnique_continuousMap_lifts`, Mathlib's `ModelCategory` and its `Over` instance; no weighted nerve, homotopy colimit of simplicial sets, locally cartesian edge, minimal ∞-category, oriented fiber product, left covering map or categorical equivalence of arbitrary simplicial sets in either library.
- Cross-roadmap citations resolved: 30 labels of ModelCategoryTheory (3 on main, 27 at the heads of the open pull requests that add those Parts), 29 of them read; 61 sections and labels of Part InfinityCategoryFoundations, with 292 pairs of a section and a tag checked mechanically (5 wrong section numbers, C01); 250 labels of this README, none duplicated, every internal label reference resolves.
- Automatic checks: the targeted build passes; the dependency check prints `depcheck: 30 roadmaps, 141 edges, 0 problem(s)`, no UPWARD or CYCLE line; outside `TauCetiRoadmap/InfinityCategoryTheory/` the pull request changes only `TauCetiRoadmap/GeneralizedCohomology/README.md`, one added paragraph.
- Elaboration: `lake env lean` on the file, exit 0, 13 `sorry` warnings, no other message. `#check @name` for the 27 declarations compared with the README: binders equal, nothing lost.
- Downstream use: classification over `N(C)` (§4.5.5; Summary, and Part Straightening generalizes it), 5 clauses: diagrams of ∞-categories → Mathlib `Functor`, `SSet.Quasicategory`; levelwise equivalence → §4.5.1; weighted nerve → §4.3.1 (in neither library: not statable, as the docstring says); cocartesian fibration → Tau Ceti `SSet.CoCartesianFibration`; equivalence over the base → §2.3.1, `IsEquivalenceOverBase`.
- Downstream use: the cocartesian model structure over `S^♯` with cocartesian fibrations fibrant (§5.3.1, §5.3.2; Summary, Part Straightening, GeneralizedCohomology §2.11), 4 clauses: marked simplicial sets over `S^♯` → Tau Ceti `TauCeti.MarkedSSet`, `MarkedSSet.sharp`, Mathlib `Over`; model structure → Mathlib `HomotopicalAlgebra.ModelCategory`; cofibrations → `MarkedSSet.forget`, `Mono`; fibrant objects → `SSet.CoCartesianFibration`, `SSet.Edge.IsCoCartesian`. Statable and absent (R01).
- Downstream use: extension along categorical equivalences (§6.3.1; Part Straightening cites §6.3.1 to §6.3.6), 4 clauses: monic categorical equivalence of simplicial sets → Part InfinityCategoryFoundations §7.6.3 (three-line definition on pinned carriers); cocartesian fibration → Tau Ceti; pullback square → Mathlib `IsPullback`; proof inputs → §5.3.2, §6.2.6, §6.2.8. Statable with the copied definition (R01).
- Overlap check: read the scope sections of LimitsAndKanExtensions, Straightening and InfinityCategoryFoundations of #2270, GeneralizedCohomology §2.11, KanQuillen §3.5.3 (#4663) and AccessibleLimits §7.1.4; AdjunctionsAndLocalizations, PresheavesAndCompletions, AccessibleInfinityCategories of #2270 and EnhancedDerivedSheaves were covered by a search of every open roadmap and of main for the objects of this roadmap, not reread. The folder itself is shared with #2270, which this pull request replaces by its description; the marked model structures and fibration criteria: stated here, GeneralizedCohomology §2.11 cites them by the paragraph this pull request adds (for the human reviewers); the diagonal of the simplicial replacement: owner Part KanQuillen §3.5.3, cited; nothing shared with AccessibleLimits; the Parts of #2270 name its own CartesianFibrations as owner of the marked model structures, which is the folder this pull request replaces; no other open roadmap states a weighted nerve, an oriented fiber product, a minimal inner fibration or a marked model structure.

Source independence: 46 passages compared with 5 sources (Kerodon, HTT, Nguyen, Cisinski–Nguyen, Nguyen C), no sentence shared beyond statements the mathematics forces; largest share Kerodon, 360 of about 490 locators; contents compared with Kerodon: independent at the level of layers (Layer 1 ↔ 5.1.1–5.1.4 and 5.2.1; Layer 2 ↔ 5.1.5–5.1.7; Layers 5 and 6 mostly other sources; Layer 7 ↔ 5.2.6–5.2.8, 5.3.7, 5.3.8); inside Layers 3 and 4 the sections follow 5.2.2–5.2.5 and 5.3.1–5.3.5, an order the `*Needs:*` lines force (§4.2.7 needs §4.1.1; §4.4.2 needs §4.1.10 and §4.2.8; §4.4.4 needs §4.3.1; §4.5.2 needs §4.4.5; §3.3.1 needs §3.2.1 to §3.2.3; §3.3.4 needs §3.1.6). Cisinski's book was not read.

Research link: Layers 1 to 4 and 7 are the fibration theory of Lurie, *Kerodon* §5.1–§5.3 and *Higher Topos Theory* (2009); Layers 5 and 6 are the cocartesian model structure of Nguyen (2019) and the base change and extension results that Cisinski–Nguyen (2022) use for the universal cocartesian fibration; rests on the README's references and the texts read.

## Not verifiable

- Cisinski, *Higher Categories and Homotopical Algebra* (25 locators): not in the texts available to this review; its statements enter through Part InfinityCategoryFoundations.
- Adámek–Rosický: cited without a locator in §5.1.3.
- HTT printed pages other than the 28 checked; the statements of Nguyen, Cisinski–Nguyen and Nguyen C that were located and not read.
- ModelCategoryTheory, Part CylinderModelStructures §2.1.3: label present at the open head, statement not read.

Automatic checks set aside as false positives: the 157 reports of TeX-only syntax are subscripts such as `X_{e/}` inside code spans that continue over a line break.

## Source issues

- none

## For the human reviewers

- **Scope.** `TauCetiRoadmap/GeneralizedCohomology/README.md`, lines 1038–1064: this pull request adds a paragraph by which §2.11, on main, cites this family for the statements both plan; ownership thus passes from a roadmap on main to a new one.
- **Scope.** Pull request #2270 adds the same three folders with other texts; the description says it "is to be rebased on this PR or closed"; its other Parts cite sections of its own CartesianFibrations about 200 times.
- **Licence.** Kerodon was read as the PDF at kerodon.net (25 June 2026); inside Layers 3 and 4 the sections correspond in order to its §5.2.2–§5.2.5 and §5.3.1–§5.3.5, an order the dependency lines force.
- **Not tested.** Cisinski's book (25 locators, Cambridge University Press) was not read; wording and locators were not checked against it.
