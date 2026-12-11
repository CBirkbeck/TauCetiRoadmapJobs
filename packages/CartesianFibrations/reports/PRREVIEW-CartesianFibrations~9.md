# Review of CartesianFibrations (pull request #5273 at e854e6b)
Folder: `TauCetiRoadmap/InfinityCategoryTheory/CartesianFibrations/`
**Verdict:** accepted

**Summary.** Accepted: this folder is ready for a human's final approval. Both findings of the previous review are repaired: the smallness clause of the extension theorem §6.3.1 now has a route inside the roadmap, which was recomputed step by step and holds, and the mapping-cylinder theorems §3.2.14 and §3.2.15 are stated in `Suggested.lean` and agree with Kerodon, Thm 5.2.4.1 and Cor. 5.2.4.2. No stated result was found false, every sampled statement agrees with its source at its locator, and the file elaborates. There is one format note, not blocking; the ownership between this family and GeneralizedCohomology §2.11, and the relation to the other open pull request adding the same folders, are left to the human reviewers.

Previous review (of this folder at f0bcaf7), finding by finding. R01 (smallness clause of §6.3.1 over a base that is not `κ`-small) repaired: the route now reads "For an arbitrary `L`, choose an inner anodyne map `L → L′` to an ∞-category. Then `K → L′` is a monomorphism and a categorical equivalence into an ∞-category, hence a categorical anodyne extension", and continues through the countable generators of Part InfinityCategoryFoundations §7.4.4, pushouts, unions and retracts; each step was checked (row §6.3.1 of the table). R02 (§3.2.15 statable and absent) repaired: the file states `categoricalEquivalences_pushoutDesc_iff` (§3.2.14) and `categoricalEquivalences_pushoutDesc_coCartesianTransport` (§3.2.15), and the docstring now excludes only "the clauses of §3.2.15 that compare `M` with the relative join". C01 (locators of §4.3.15 (a)) repaired: "(Heuts–Moerdijk, Thm C, for (a); HTT, Prop. 3.2.5.18 (1), p. 203, for (b); …)", and Theorem C of that paper states both Quillen equivalences. C02 (rank in §5.1.3) repaired: the route cites "Mathlib's instances of `IsCardinalLocallyPresentable` for `Type` and for functor categories", which exist at the pin. N01 ("proper" and "smooth" in §6.2.3) repaired: "in Nguyen's terminology (HTT calls the first property smooth)".

## N01 — The reference entry for Cisinski–Nguyen omits the remark that §6.3.1 cites

§6.3.1 and the docstring of its smallness clause cite Cisinski–Nguyen, Rem. 3.6, which is in §3 of that paper, while the entry under References reads "Used: §1 and §2 (Thm 1.11, Lemma 1.13, Thm 1.14, Lemma 2.3, Thm 2.4, Cor. 2.5, Prop. 2.7)". Adding "Rem. 3.6 (the statement of the smallness clause of §6.3.1; the proof given here does not use it)" would make the entry agree with the text.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §6.3.1, smallness clause, new route (Cisinski–Nguyen, Cor. 2.5, Rem. 3.6, read; Part InfinityCategoryFoundations §7.4.4, §7.6.2, read; Mathlib `llp_rlp_of_hasSmallObjectArgument`, read) | pushout `K₀ ⊔_A B` with `A → K₀` not monic; retract square; `κ = ℵ₁` | Back faces of the cube are pullbacks and `A → B` is monic, so the glued map restricts to both pieces. Retract: `s^* r^* X = X`. Generators countable, so `κ`-small | Holds | none |
| `exists_isPullback_coCartesianFibration_of_categoricalEquivalence_of_hasCardinalLT` | hypotheses against §6.3.1 | `ℵ₀ < κ`, `κ` regular, `i` monic and a categorical equivalence, `L` arbitrary: the same on both sides | Agrees | none |
| §3.2.14 and `categoricalEquivalences_pushoutDesc_iff` (Kerodon, Thm 5.2.4.1; Prop. 4.5.5.11, read) | `C = ∅`; `F = id_C`, `M = C × Δ[1]`; `M = Δ[1]`, `D` two points | `C = ∅`: both sides say `M₀ = ∅` and `g` an equivalence. Identity cylinder: both true. Two points: `π₀` is 2 against 1, both false | Agrees | none |
| §3.2.15 and `categoricalEquivalences_pushoutDesc_coCartesianTransport` (Kerodon, Cor. 5.2.4.2, read; `SSet.CoCartesianTransport`, read) | the edge `e`; fields of the structure | `e : Edge 0 1` of `Δ[1]` is the nondegenerate edge. Fields give `h` over `e`, `h` at `0` the inclusion, cocartesian edges: Kerodon's witness | Agrees | none |
| §4.3.15 (Heuts–Moerdijk, Thm C, read; HTT, Prop. 3.2.5.18, p. 203, page checked) | the two adjunctions on each side | `h_! ⊣ h^*` is `holim→ ⊣ wTr`; `r_!(X)(b) = X ×_{NA} N(A/b)` is `G_E`, left adjoint of the relative nerve | Agrees | none |
| §5.1.3 (Mathlib `Presentable/Type.lean`, `Presheaf.lean`, read) | `κ = ℵ₀` | Instance for `Type u` at every regular `κ`; instance for `C ⥤ A` needs `A` locally `κ`-presentable with pullbacks: both apply | Agrees | none |
| §1.1 (Kerodon, Prop. 5.1.1.9, Cor. 5.1.1.16, read) and Conventions | poset `x, y < z` over `[1]`; `D = Δ[0]` | Horn `Λ[2, 2]` on `x → z`, `y → z` has no filler: `y → z` not cartesian. Over a point cartesian = isomorphism | Agrees | none |
| §1.3 (Kerodon, Prop. 5.1.4.12, Cor. 5.1.4.16, Prop. 5.1.4.20, read) and its Lean statements | `X = ∅`; `S = Δ[0]`; `{y < z} ⊔ {w}` over `[1]` | `∅ → S`: both sides of §1.3.9 true. No edge from `w` over `0 < 1`: cartesian, not cocartesian | Agrees | none |
| §1.3.18 | generators `({ε} → J) □ (∂Δ[n] → Δ[n])` | Target `J × Δ[n]` is a nerve; pullback of `q` to it is an isofibration of ∞-categories by §1.3.5 | Agrees | none |
| §1.4 (Kerodon, Prop. 5.2.1.3, Rem. 5.2.1.4, Lemma 5.2.1.5, read) and the two Lean statements | `S = Δ[0]`; `B = ∅` | `Fun(B, X)` has vertexwise isomorphisms. `B = ∅`: `Fun = Δ[0]`, vertex condition empty, the one edge cocartesian | Agrees | none |
| §3.1 (Kerodon, Thm 5.2.2.20, read; others by number and tag) | degenerate edge; left covering map | Projection `E_C × Δ[1] → E_C` witnesses the identity. Unique lifts of `{0} ⊆ Δ[1]` give a function of fibers | Agrees | none |
| §3.3 (Kerodon, Rem. 5.2.5.5, read; Constr. 5.2.5.2, 5.2.5.7 by number and tag) | `C = Δ[0]`; projection `C × A → C` | `hTr` is the object `E`; constant at `A`. README states §3.3.3 for `[f]` invertible in `hC`, which contains Kerodon's case | Agrees | none |
| §4.0.1 (Kerodon, Ex. 2.4.2.2, read) | `C` terminal | `Hom(F, G)_n = Hom(F, G^{Δ[n]})` on both sides; for one object it is `Fun(F, G)` | Agrees | none |
| §5.1, §5.3, §5.4, §5.5 | `(X × Y)^♭`; `{0}^♯ → (Δ[1])^♯`; `K^♯` for `K → L`; `(Δ[1])^♭ → Δ[0]` | Edge `(a, b)` degenerate iff both are. No retraction of `Δ[1]` onto `{0}` over `Δ[1]`: not marked right anodyne. `Map^♯(K^♯, Z^♮) = Fun(K, Z^≃)`. `Δ[1] → Δ[0]` not categorical | Agrees | none |
| §5.3.2, fibrations between fibrant objects | conditions (1) to (3) of §5.2.5 for `X^♮ → Y^♮` | (3) follows from §1.2.6: an edge is cocartesian over `S` iff it is cocartesian over `Y` with cocartesian image | Agrees | none |
| §6.1, §6.2 (Cisinski–Nguyen, Cor. 2.5, read) | inclusion `{1} ⊆ Δ[1]`, `D = ∂Δ[1]`; `i_*` over a simplex | `Fun(C/B, D)` is `Λ[2, 0]` over `Δ[1]`: cartesian, not cocartesian. `Δ[n] ×_B A ⊆ Δ[n]` is finite | Agrees | none |
| §7.0, §7.2 (Part InfinityCategoryFoundations §2.0.2, read; Mathlib `IsCoveringMap.existsUnique_continuousMap_lifts`, `IsCoveringMap.monodromy`, opened) | `S` a point; hypotheses on each side | One cover per set. Mathlib's lifting lemma needs path connected and locally path connected source: `|Δ[n]|` has both | Agrees | none |
| §2.2.3, §2.3.2, §2.3.10, §7.4.9, §7.5.6 against their Lean statements; §4.3.9, §4.3.12 (no Lean form) read for hypotheses and route | `C = ∅` with `C′ = D = D′ = Δ[0]`; `E = ∅` | `F` not an equivalence, fiber map `∅ → Δ[0]` not one: both false. `E₀ = ∅` minimal and the inclusion an identity | Agrees | none |
| `Suggested.lean` at the pin | one-tactic probe on the 31 sorried theorems (`rfl`, `trivial`, `assumption`, `infer_instance`, `simp`) | None closes: all 31 fall through to `sorry`. The two sanity checks are marked as such | no padding | none |

Supplier citations of the sections (every section is new; taken from the `*Needs:*` lines and the routes):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.1.3 | ModelCategoryTheory, Part AccessibleLimits §7.1.4 | yes | yes, head read | main |
| §5.2.1 | ModelCategoryTheory, Part CylinderModelStructures §1.1.1 | yes | yes, head read | open head of the pull request adding that Part |
| §5.1.6, §5.2.1 | ModelCategoryTheory, Part CylinderModelStructures §1.1.4 | yes | yes, head read | open head of the pull request adding that Part |
| §5.3.1 | ModelCategoryTheory, Part CylinderModelStructures §1.1.5 | yes | yes, head read | open head of the pull request adding that Part |
| §5.2.2 | ModelCategoryTheory, Part CylinderModelStructures §1.2.1 | yes | yes, head read | open head of the pull request adding that Part |
| §5.2.2, §5.2.4 | ModelCategoryTheory, Part CylinderModelStructures §1.2.3 | yes | yes, head read | open head of the pull request adding that Part |
| §5.3.1 | ModelCategoryTheory, Part CylinderModelStructures §1.2.4 | yes | yes, head read | open head of the pull request adding that Part |
| §5.3.4, §6.2.2 | ModelCategoryTheory, Part CylinderModelStructures §1.3.4 | yes | yes, head read | open head of the pull request adding that Part |
| §5.3.4 | ModelCategoryTheory, Part CylinderModelStructures §2.1.2 | yes | yes, head read | open head of the pull request adding that Part |
| §5.3.1, §6.4.2 | ModelCategoryTheory, Part CylinderModelStructures §2.2.1 | yes | yes, head read | open head of the pull request adding that Part |
| §5.3.1 | ModelCategoryTheory, Part CylinderModelStructures §2.2.2 | yes | yes, head read | open head of the pull request adding that Part |
| §4.3.15, §5.4.2, §6.2.1, §6.2.9, §6.4.3 | ModelCategoryTheory, Part CylinderModelStructures §2.2.4 | yes | yes, head read | open head of the pull request adding that Part |
| §5.3.1, §6.4.2 | ModelCategoryTheory, Part CylinderModelStructures §3.1.1 | yes | yes, head read | open head of the pull request adding that Part |
| §6.2.2 | ModelCategoryTheory, Part CylinderModelStructures §3.2.2 | yes | yes, head read | open head of the pull request adding that Part |
| §6.2.2 | ModelCategoryTheory, Part CylinderModelStructures §3.3.2 | yes | yes, head read | open head of the pull request adding that Part |
| §1.4.1, §3.1.12, §3.1.14, §3.2.12, §7.2.5, §7.2.6, §7.3.7 | Part InfinityCategoryFoundations §1.1 | yes | every tag quoted with it stands in that section | this pull request; statements not reread one by one |
| §1.1.5, §1.2.1, §1.2.6, §1.4.1 | Part InfinityCategoryFoundations §1.1.1 | yes | label present, head read | this pull request |
| §1.1.3 | Part InfinityCategoryFoundations §1.1.2 | yes | label present, head read | this pull request |
| §7.4.4 | Part InfinityCategoryFoundations §1.1.3 | yes | label present, head read | this pull request |
| §1.2.6, §2.1.3 | Part InfinityCategoryFoundations §1.1.4 | yes | label present, head read | this pull request |
| §2.2.2, §2.3.4, §2.3.5, §3.1.13 | Part InfinityCategoryFoundations §1.2 | yes | every tag quoted with it stands in that section | this pull request; statements not reread one by one |
| §1.2.3, §1.2.4, §1.2.6 | Part InfinityCategoryFoundations §1.2.1 | yes | label present, head read | this pull request |
| §2.1.3 | Part InfinityCategoryFoundations §1.2.3 | yes | label present, head read | this pull request |
| §2.2.3 | Part InfinityCategoryFoundations §1.2.5 | yes | label present, head read | this pull request |
| §2.1.3 | Part InfinityCategoryFoundations §1.2.7 | yes | label present, head read | this pull request |
| §2.1.3 | Part InfinityCategoryFoundations §1.2.8 | yes | label present, head read | this pull request |
| §2.1.3, §2.1.11 | Part InfinityCategoryFoundations §1.2.12 | yes | label present, head read | this pull request |
| §2.3.9 | Part InfinityCategoryFoundations §1.3.4 | yes | label present, head read | this pull request |
| §2.2.3, §6.3.3, §7.4.9 | Part InfinityCategoryFoundations §1.3.5 | yes | label present, head read | this pull request |
| §2.1.7, §2.2.5, §2.3.9 | Part InfinityCategoryFoundations §1.3.9 | yes | label present, head read | this pull request |
| §7.0.1 | Part InfinityCategoryFoundations §2.0.2 | yes | yes, read | this pull request |
| §1.2.1, §1.2.3, §1.2.4, §1.2.6, §2.2.1 | Part InfinityCategoryFoundations §2.1 | yes | every tag quoted with it stands in that section | this pull request; statements not reread one by one |
| §2.1.3, §2.1.11 | Part InfinityCategoryFoundations §2.1.1 | yes | label present, head read | this pull request |
| §2.1.9 | Part InfinityCategoryFoundations §2.1.8 | yes | label present, head read | this pull request |
| §2.1.10 | Part InfinityCategoryFoundations §2.1.9 | yes | label present, head read | this pull request |
| §4.2.4 | Part InfinityCategoryFoundations §2.2 | yes | every tag quoted with it stands in that section | this pull request; statements not reread one by one |
| §2.2.3 | Part InfinityCategoryFoundations §2.2.1 | yes | label present, head read | this pull request |
| §2.2.3 | Part InfinityCategoryFoundations §2.2.2 | yes | label present, head read | this pull request |
| §7.4.4 | Part InfinityCategoryFoundations §2.2.3 | yes | label present, head read | this pull request |
| §2.2.5, §2.3.9 | Part InfinityCategoryFoundations §2.2.4 | yes | label present, head read | this pull request |
| §3.1.13, §3.2.16 | Part InfinityCategoryFoundations §3.1.6 | yes | label present, head read | this pull request |
| §3.1.13 | Part InfinityCategoryFoundations §3.1.12 | yes | label present, head read | this pull request |
| §3.2.12 | Part InfinityCategoryFoundations §3.2.1 | yes | label present, head read | this pull request |
| §3.2.12 | Part InfinityCategoryFoundations §3.2.2 | yes | label present, head read | this pull request |
| §3.2.12 | Part InfinityCategoryFoundations §3.2.3 | yes | label present, head read | this pull request |
| §3.2.13 | Part InfinityCategoryFoundations §3.2.12 | yes | label present, head read | this pull request |
| §3.2.15 | Part InfinityCategoryFoundations §3.2.14 | yes | label present, head read | this pull request |
| §3.3.3 | Part InfinityCategoryFoundations §3.3.2 | yes | label present, head read | this pull request |
| §7.5.5 | Part InfinityCategoryFoundations §3.3.7 | yes | label present, head read | this pull request |
| §1.3.2, §3.3.5, §7.1.2, §7.2.3 | Part InfinityCategoryFoundations §4.1 | yes | every tag quoted with it stands in that section | this pull request; statements not reread one by one |
| §4.3.13 | Part InfinityCategoryFoundations §4.1.1 | yes | label present, head read | this pull request |
| §4.3.14 | Part InfinityCategoryFoundations §4.1.2 | yes | label present, head read | this pull request |
| §4.2.6 | Part InfinityCategoryFoundations §4.2.1 | yes | label present, head read | this pull request |
| §4.2.6 | Part InfinityCategoryFoundations §4.2.4 | yes | label present, head read | this pull request |
| §4.3.13 | Part InfinityCategoryFoundations §4.2.8 | yes | label present, head read | this pull request |
| §4.3.7 | Part InfinityCategoryFoundations §4.2.14 | yes | label present, head read | this pull request |
| §6.1.2 | Part InfinityCategoryFoundations §4.3.1 | yes | label present, head read | this pull request |
| §4.3.14 | Part InfinityCategoryFoundations §4.3.3 | yes | label present, head read | this pull request |
| §4.3.15 | Part InfinityCategoryFoundations §4.3.4 | yes | label present, head read | this pull request |
| §4.3.7 | Part InfinityCategoryFoundations §4.3.6 | yes | label present, head read | this pull request |
| §1.1.1, §1.2.6, §1.3.4, §1.3.12, §1.4.2, §2.3.1, §3.2.6 | Part InfinityCategoryFoundations §5.1 | yes | every tag quoted with it stands in that section | this pull request; statements not reread one by one |
| §5.4.2 | Part InfinityCategoryFoundations §5.1.4 | yes | label present, head read | this pull request |
| §1.3.18, §1.4.3, §2.3.1, §3.2.14, §4.1.1, §4.1.2, §4.2.18, §4.3.5, §4.3.9, §4.3.10, §5.2.3, §5.4.1, §6.1.1, §6.1.4, §6.3.2, §7.4.2 | Part InfinityCategoryFoundations §5.2 | yes | every tag quoted with it stands in that section | this pull request; statements not reread one by one |
| §5.2.8 | Part InfinityCategoryFoundations §5.2.3 | yes | label present, head read | this pull request |
| §5.2.8, §5.4.2 | Part InfinityCategoryFoundations §5.2.4 | yes | label present, head read | this pull request |
| §2.3.9, §3.1.11, §3.1.13, §3.1.14, §3.3.5, §4.1.1, §4.3.6, §7.1.2, §7.2.1, §7.2.3, §7.2.4 | Part InfinityCategoryFoundations §5.3 | yes | every tag quoted with it stands in that section | this pull request; statements not reread one by one |
| §5.4.2 | Part InfinityCategoryFoundations §5.3.1 | yes | label present, head read | this pull request |
| §3.1.13, §3.2.12, §4.1.1, §4.1.7, §4.2.9, §4.3.6, §5.2.8, §6.1.1, §6.2.7 | Part InfinityCategoryFoundations §5.4 | yes | every tag quoted with it stands in that section | this pull request; statements not reread one by one |
| §5.4.2 | Part InfinityCategoryFoundations §5.4.1 | yes | label present, head read | this pull request |
| §6.4.1 | Part InfinityCategoryFoundations §5.4.2 | yes | label present, head read | this pull request |
| §3.2.1, §3.2.5 | Part InfinityCategoryFoundations §5.5 | yes | every tag quoted with it stands in that section | this pull request; statements not reread one by one |
| §1.1.5, §1.3.13, §1.3.14, §1.3.15, §1.3.17, §2.1.7, §3.2.12, §4.1.9, §4.3.6, §4.3.9, §7.4.5 | Part InfinityCategoryFoundations §5.6 | yes | every tag quoted with it stands in that section | this pull request; statements not reread one by one |
| §6.3.3 | Part InfinityCategoryFoundations §6.3.2 | yes | label present, head read | this pull request |
| §1.1.3, §1.3.5, §1.3.9, §2.1.6, §2.3.3, §2.3.9, §3.1.13, §3.2.6, §3.2.14, §4.1.2, §4.1.4, §4.3.14 | Part InfinityCategoryFoundations §7.1 | yes | every tag quoted with it stands in that section | this pull request; statements not reread one by one |
| §7.2.3 | Part InfinityCategoryFoundations §7.1.2 | yes | label present, head read | this pull request |
| §1.2.5, §2.2.1, §2.2.3, §2.2.4, §2.3.4, §2.3.7, §2.3.8, §3.1.13, §3.2.16, §4.1.3, §4.3.7, §5.4.1, §6.2.4, §7.2.5, §7.4.4, §7.5.6 | Part InfinityCategoryFoundations §7.2 | yes | every tag quoted with it stands in that section | this pull request; statements not reread one by one |
| §7.2.3 | Part InfinityCategoryFoundations §7.2.1 | yes | label present, head read | this pull request |
| §1.3.16, §1.3.17, §2.2.1, §2.3.1, §2.3.2, §2.3.3, §2.3.8, §2.3.9, §4.1.4, §4.2.6, §4.3.1, §6.1.3, §6.3.1, §6.3.3 | Part InfinityCategoryFoundations §7.3 | yes | every tag quoted with it stands in that section | this pull request; statements not reread one by one |
| §6.3.3 | Part InfinityCategoryFoundations §7.3.5 | yes | label present, head read | this pull request |
| §2.3.2 | Part InfinityCategoryFoundations §7.4.1 | yes | label present, head read | this pull request |
| §2.3.2, §7.4.4 | Part InfinityCategoryFoundations §7.4.2 | yes | label present, head read | this pull request |
| §1.3.18, §7.4.9 | Part InfinityCategoryFoundations §7.4.3 | yes | label present, head read | this pull request |
| §1.3.18, §6.3.1 | Part InfinityCategoryFoundations §7.4.4 | yes | yes, read | this pull request |
| §1.3.18 | Part InfinityCategoryFoundations §7.4.5 | yes | label present, head read | this pull request |
| §7.4.9 | Part InfinityCategoryFoundations §7.4.7 | yes | label present, head read | this pull request |
| §1.3.18, §7.5.2, §7.5.4, §7.5.6, §7.5.8 | Part InfinityCategoryFoundations §7.5.1 | yes | label present, head read | this pull request |
| §7.5.4 | Part InfinityCategoryFoundations §7.5.2 | yes | label present, head read | this pull request |
| §1.3.16, §2.3.8, §3.2.14, §3.2.15, §4.1.7, §6.1.3, §6.3.2, §7.4.9 | Part InfinityCategoryFoundations §7.6 | yes | every tag quoted with it stands in that section | this pull request; statements not reread one by one |
| §2.3.2, §4.2.9, §5.5.2, §6.4.1 | Part InfinityCategoryFoundations §7.6.1 | yes | label present, head read | this pull request |
| §6.3.1 | Part InfinityCategoryFoundations §7.6.2 | yes | yes, read | this pull request |
| §2.3.2 | Part InfinityCategoryFoundations §7.6.3 | yes | label present, head read | this pull request |
| §6.2.8 | Part InfinityCategoryFoundations §7.6.5 | yes | label present, head read | this pull request |
| §5.5.2, §6.1.5, §6.4.1 | Part InfinityCategoryFoundations §7.7 | yes | every tag quoted with it stands in that section | this pull request; statements not reread one by one |
| §5.5.3 | Part InfinityCategoryFoundations §7.7.2 | yes | label present, head read | this pull request |
| §2.2.5, §2.3.4, §2.3.9, §3.3.2, §3.3.3, §3.3.6, §4.1.7, §5.4.2, §7.3.7 | Part InfinityCategoryFoundations §7.9 | yes | every tag quoted with it stands in that section | this pull request; statements not reread one by one |
| §2.3.4, §4.3.1, §4.3.9, §4.3.12, §7.4.9 | Part InfinityCategoryFoundations §7.10 | yes | every tag quoted with it stands in that section | this pull request; statements not reread one by one |
| §7.5.1, §7.5.2, §7.5.3, §7.5.4, §7.5.5, §7.5.6 | Part InfinityCategoryFoundations §8.1 | yes | every tag quoted with it stands in that section | this pull request; statements not reread one by one |
| §2.2.3, §2.2.5, §2.3.4, §2.3.7, §2.3.8, §3.2.12, §3.2.13, §3.2.14, §3.2.15, §3.2.16, §4.2.6, §4.3.9, §4.3.12, §4.3.13, §4.3.14, §6.1.4, §6.2.8, §7.4.4 | Part InfinityCategoryFoundations §8.2 | yes | every tag quoted with it stands in that section | this pull request; statements not reread one by one |
| §2.3.4, §4.3.8, §6.1.4, §6.1.5, §6.3.4, §7.4.6 | Part InfinityCategoryFoundations §8.3 | yes | every tag quoted with it stands in that section | this pull request; statements not reread one by one |
| §6.2.7 | Part InfinityCategoryFoundations §9.1.4 | yes | label present, head read | this pull request |
| §4.2.9, §4.3.15, §6.4.2, §6.4.3 | Part InfinityCategoryFoundations §9.1.5 | yes | label present, head read | this pull request |
| §4.2.9 | Part InfinityCategoryFoundations §9.1.7 | yes | label present, head read | this pull request |
| §6.4.2 | Part InfinityCategoryFoundations §9.2.2 | yes | label present, head read | this pull request |
| §2.3.11, §4.3.15 | Part InfinityCategoryFoundations §9.2.3 | yes | label present, head read | this pull request |
| §4.2.9 | Part InfinityCategoryFoundations §9.4.1 | yes | label present, head read | this pull request |
| §4.3.15 | Part InfinityCategoryFoundations §9.4.4 | yes | label present, head read | this pull request |
| §6.2.7 | Part InfinityCategoryFoundations §9.5.4 | yes | label present, head read | this pull request |
| §1.3.17 | Part InfinityCategoryFoundations §9.5.6 | yes | label present, head read | this pull request |
| §4.3.15 | Part InfinityCategoryFoundations §9.6.1 | yes | label present, head read | this pull request |
| §1.2.11, §2.1.11, §2.2.2, §2.3.5, §3.2.7, §7.3.1 | Part InfinityCategoryFoundations §10.1 | yes | every tag quoted with it stands in that section | this pull request; statements not reread one by one |
| §3.2.12, §7.4.4 | Part InfinityCategoryFoundations §10.2 | yes | every tag quoted with it stands in that section | this pull request; statements not reread one by one |
| §2.3.6, §7.3.5, §7.4.1, §7.4.2, §7.4.4, §7.4.5, §7.4.9 | Part InfinityCategoryFoundations §10.3 | yes | every tag quoted with it stands in that section | this pull request; statements not reread one by one |
| §1.2.1, §1.2.3, §1.2.4, §1.2.11, §2.1.3, §3.2.7, §7.3.5, §7.3.6, §7.3.8 | Part InfinityCategoryFoundations §10.4 | yes | every tag quoted with it stands in that section | this pull request; statements not reread one by one |
| §2.1.11 | Part InfinityCategoryFoundations §11.1 | yes | every tag quoted with it stands in that section | this pull request; statements not reread one by one |
| §4.1.1, §4.1.8, §4.2.9, §6.1.1, §7.4.9 | Part InfinityCategoryFoundations §11.3 | yes | every tag quoted with it stands in that section | this pull request; statements not reread one by one |
| §2.1.11, §2.1.12 | Part InfinityCategoryFoundations §11.4 | yes | every tag quoted with it stands in that section | this pull request; statements not reread one by one |
| §2.2.1, §2.2.2, §2.2.3 | Part InfinityCategoryFoundations §12.1 | yes | every tag quoted with it stands in that section | this pull request; statements not reread one by one |
| §2.1.11, §2.2.2 | Part InfinityCategoryFoundations §12.2 | yes | every tag quoted with it stands in that section | this pull request; statements not reread one by one |
| §2.2.3, §2.3.4, §2.3.5, §2.3.10 | Part InfinityCategoryFoundations §12.3 | yes | every tag quoted with it stands in that section | this pull request; statements not reread one by one |
| §4.2.17 | Part InfinityCategoryFoundations §13.1 | yes | every tag quoted with it stands in that section | this pull request; statements not reread one by one |
| §4.2.17 | Part InfinityCategoryFoundations §13.2 | yes | every tag quoted with it stands in that section | this pull request; statements not reread one by one |
| §3.2.12, §4.2.6, §4.2.18, §4.3.9, §6.1.2, §6.1.3 | Part InfinityCategoryFoundations §13.3 | yes | every tag quoted with it stands in that section | this pull request; statements not reread one by one |
| §7.5.9 | Part InfinityCategoryFoundations §14.0 | yes | every tag quoted with it stands in that section | this pull request; statements not reread one by one |
| §6.3.1, §7.5.8, §7.5.9 | Part InfinityCategoryFoundations §14.1 | yes | every tag quoted with it stands in that section | this pull request; statements not reread one by one |
| §6.3.1 | Part InfinityCategoryFoundations §14.1.1 | yes | label present, head read | this pull request |
| §2.1.9, §6.3.6, §7.5.8 | Part InfinityCategoryFoundations §14.2 | yes | every tag quoted with it stands in that section | this pull request; statements not reread one by one |
| §6.3.6 | Part InfinityCategoryFoundations §14.2.1 | yes | label present, head read | this pull request |
| §2.1.8, §2.1.9, §2.1.10, §7.5.8 | Part InfinityCategoryFoundations §14.4 | yes | every tag quoted with it stands in that section | this pull request; statements not reread one by one |
| §4.2.9, §5.2.8, §5.4.5 | ModelCategoryTheory, Part KanQuillen §1.2.1 | yes | yes, head read | open head of the pull request adding that Part |
| §4.2.1, §4.2.5, §4.2.10 | ModelCategoryTheory, Part KanQuillen §3.5.3 | yes | yes, head read | open head of the pull request adding that Part |
| §4.2.5, §4.2.10 | ModelCategoryTheory, Part KanQuillen §4.2.1 | yes | yes, head read | open head of the pull request adding that Part |
| §5.4.2 | ModelCategoryTheory, Part ModelCategories §1.1.1 | yes | yes, head read | main |
| §4.2.9, §4.3.15, §5.5.2, §6.2.1, §6.4.1, §6.4.3 | ModelCategoryTheory, Part ModelCategories §2.1.1 | yes | yes, head read | main |
| §6.2.1 | ModelCategoryTheory, Part ModelCategories §2.1.3 | yes | yes, head read | main |
| §4.3.15 | ModelCategoryTheory, Part ModelCategories §2.1.4 | yes | yes, head read | main |
| §4.3.15, §5.5.2, §6.2.7, §6.2.8, §6.4.1, §6.4.3 | ModelCategoryTheory, Part ModelCategories §2.2.1 | yes | yes, head read | main |
| §4.2.10 | ModelCategoryTheory, Part ModelCategories §3.1.1 | yes | yes, head read | main |
| §4.2.10 | ModelCategoryTheory, Part ModelCategories §4.2.3 | yes | yes, head read | main |
| §4.2.9, §4.3.15 | ModelCategoryTheory, Part ModelCategories §6.1.2 | yes | yes, head read | main |
| §4.2.9 | ModelCategoryTheory, Part ModelCategories §6.1.3 | yes | yes, head read | main |
| §4.2.8 | ModelCategoryTheory, Part ModelCategories §6.2.6 | yes | yes, head read | main |
| §5.4.5, §5.5.3 | ModelCategoryTheory, Part MonoidalModelCategories §3.1.1 | yes | yes, head read | open head of the pull request adding that Part |
| §5.4.5 | ModelCategoryTheory, Part MonoidalModelCategories §5.1.1 | yes | yes, head read | open head of the pull request adding that Part |
| §6.3.7 | Part Straightening §6.3 | yes | label present | this pull request; named as a consumer |
| §5.1.6 | ModelCategoryTheory, Part WeakFactorizationSystems §2.1.1 | yes | yes, head read | main |
| §5.1.6 | ModelCategoryTheory, Part WeakFactorizationSystems §2.1.2 | yes | yes, head read | main |

- Source locators checked against the text: all 442 pairs of a Kerodon number and its tag in the README and the Lean docstrings found in the PDF of 25 June 2026 with the cited kind of statement, 15 Kerodon statements read this round; all 63 HTT number-and-page pairs right (printed page = page of the file − 18); Heuts–Moerdijk, Thm C, and Cisinski–Nguyen, Cor. 2.5 and Rem. 3.6, read.
- Library declarations opened at the pin: `SSet.CoCartesianTransport` with its fields (`Quasicategory/CoCartesian/Basic.lean`), `SSet.ι₀`, `SSet.ι₁`, `SSet.ι₀_snd` (`Mathlib/AlgebraicTopology/SimplicialSet/Monoidal.lean`), `MorphismProperty.llp_rlp_of_hasSmallObjectArgument` (`Mathlib/CategoryTheory/SmallObject/Basic.lean`), the `IsCardinalLocallyPresentable` instances (`Presentable/Type.lean`, `Presheaf.lean`), `IsCoveringMap.existsUnique_continuousMap_lifts`, `IsCoveringMap.monodromy`; 14 further Tau Ceti names of the README located by file. No relative join, weighted nerve, locally cartesian edge, oriented fiber product, mapping-cylinder theorem for ∞-categories or Quillen adjunction in either library.
- Cross-roadmap citations resolved: 397 citations in 146 rows; 163 pairs of a section of Part InfinityCategoryFoundations and a tag, every tag in the section cited; every three-level label cited exists, in this README (250 labels) or in the Part named; 32 labels of ModelCategoryTheory present with their heads read (Parts ModelCategories, AccessibleLimits and WeakFactorizationSystems on main; Parts CylinderModelStructures, KanQuillen and MonoidalModelCategories at the open head of the pull request adding them); Part Straightening §5.1.3, §6.2.3, §6.2.4, §6.3, §6.4.2, §6.8.2, §6.9.6, §7.1.13 exist.
- Automatic checks: all passed, the targeted build included; the dependency check prints `depcheck: 28 roadmaps, 124 edges, 0 problem(s)`, no UPWARD or CYCLE line; outside `TauCetiRoadmap/InfinityCategoryTheory/` the pull request changes only `TauCetiRoadmap/GeneralizedCohomology/README.md`, one added paragraph of 45 lines, which cites §1.2.1, §2.2.3, §1.3.3, §1.3.11, §5.2.2 to §5.2.7, §5.3.1, §5.3.2, §5.5.2, §5.4.5 of this roadmap, all present. The title and the description's prose agree with the head.
- Elaboration: `lake env lean` on the file gives 31 warnings, each `declaration uses sorry`, and nothing else; the file has no `variable` line, so no declaration can lose a binder, and the elaborated types of the two new theorems were compared with §3.2.14 and §3.2.15 and agree.
- Downstream use: classification over `N(C)` (§4.3.12; Summary, and Part Straightening generalizes it), 5 clauses: diagrams of ∞-categories → Mathlib `Functor`, `SSet.Quasicategory`; levelwise equivalence → §4.3.8; weighted nerve → §4.2.11 (in neither library: not statable, as the docstring says); cocartesian fibration → Tau Ceti `SSet.CoCartesianFibration`; equivalence over the base → §2.3.1, `IsEquivalenceOverBase`.
- Downstream use: the cocartesian model structure over `S^♯` (§5.3.1, §5.3.2; Summary, Part Straightening, GeneralizedCohomology §2.11), 4 clauses: marked simplicial sets over `S^♯` → Tau Ceti `TauCeti.MarkedSSet`, `MarkedSSet.sharp`, Mathlib `Over`; model structure → Mathlib `HomotopicalAlgebra.ModelCategory`; cofibrations → `MarkedSSet.forget`, `Mono`; fibrant objects → `SSet.CoCartesianFibration`, `SSet.Edge.IsCoCartesian`. Stated as `exists_coCartesianModelCategory`.
- Downstream use: extension along monic categorical equivalences with small fibers (§6.3.1; Part Straightening §6.2.3, §6.8.2, §6.9.6), 5 clauses: monic categorical equivalence → `categoricalEquivalences` (copy of Part InfinityCategoryFoundations §7.3.3); cocartesian fibration → Tau Ceti; pullback square → Mathlib `IsPullback`; `κ`-small pullbacks → `HasCardinalLT` (Part InfinityCategoryFoundations §14.1.1); proof of the smallness clause for arbitrary `L` → the route of §6.3.1 with §1.3.4, Part InfinityCategoryFoundations §7.4.4, §7.6.2 and Mathlib's small object argument.

Overlap check: read the scope sections of Part InfinityCategoryFoundations and Part Straightening of this pull request and GeneralizedCohomology §2.11 on main with the paragraph this pull request adds to it; Parts ModelCategories and AccessibleLimits on main and Parts KanQuillen and CylinderModelStructures at their open head were read at the labels cited; LimitsAndKanExtensions, PresheavesAndCompletions, AdjunctionsAndLocalizations and AccessibleInfinityCategories of #2270 were not reread. The folder itself is shared with #2270, which the description says is to be rebased on this pull request or closed; the marked model structures, marked anodyne extensions and fibration criteria: planned by GeneralizedCohomology §2.11 on main and stated here, with §2.11 citing them by the added paragraph (for the human reviewers); the diagonal of the simplicial replacement: owner Part KanQuillen §3.5.3, cited; the universal cocartesian fibration: owner Part Straightening, no longer used by any route here; nothing shared with ModelCategories or AccessibleLimits.

Source independence: 17 passages compared with 3 sources this round (Kerodon, Heuts–Moerdijk, Cisinski–Nguyen), no sentence copied; theorem statements keep the source's letters and order of hypotheses, as the mathematics of a statement forces; largest share Kerodon, 442 of roughly 570 locators; contents compared with Kerodon chapter 5: not a one-to-one run (§1.1–§4.3 ↔ 5.1.1–5.3.5 with 5.1.2+5.1.3, 5.2.3+5.2.4, 5.3.2+5.3.3, 5.3.4+5.3.5 merged, 5.2.1 moved into Layer 1 and 5.2.6–5.2.8 into Layer 7; Layers 5 and 6 from Nguyen, HTT and Cisinski–Nguyen), the order inside Layers 1 to 4 forced by §1.3.1 needing §1.2.9, §1.4.4 needing §1.3.6 and §1.3.7, §3.2.14 needing §2.2.3, §4.2.8 needing §4.1.1 and §4.3.2 needing §4.1.11.

Research link: Layers 1 to 4 and 7 are the fibration theory of Lurie, *Kerodon* §5.1–§5.3 and *Higher Topos Theory* (2009); Layers 5 and 6 are the cocartesian model structure of Nguyen (2019, 2022) and the base change and extension results that Cisinski–Nguyen (2022) use for the universal cocartesian fibration; rests on the README's references and the texts read.

## Not verifiable

- Whether Kerodon's current web numbering agrees with the PDF of 25 June 2026: only that PDF was read; the tags are the stable part of each locator.
- The statements of Kerodon and HTT that were located by number (and tag or page) and not read this round, and the texts of Nguyen, Nguyen C and Cisinski's book, which were read in the previous round and not reopened.
- The statements of Part InfinityCategoryFoundations cited by section and tag were checked for the tag's presence in the section, not reread one by one; that Part has a review of its own.

## Source issues

- none

## For the human reviewers

- **Scope.** GeneralizedCohomology §2.11 on main plans the marked model structures, marked anodyne extensions and fibration criteria; this roadmap states them and the pull request adds a paragraph to §2.11 citing §1.2.1, §2.2.3, §5.2.2–§5.2.7, §5.3.1, §5.3.2, §5.4.5, §5.5.2. Ownership passes from a roadmap on main to a new one.
- **Scope.** Pull request #2270 adds the same three folders with other texts and conflicts with this one in all of them; the description says it "is to be rebased on this PR or closed"; its other Parts cite sections of its own CartesianFibrations.
- **Licence.** Kerodon was read in a cached copy of the PDF of 25 June 2026 from kerodon.net, a host the sources service does not classify. Theorem statements and proof routes in Layers 1 to 4 and 7 follow Kerodon's statements and proofs closely (same letters, same order of hypotheses and steps), with no sentence copied.
