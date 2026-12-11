# FIX-DESIGN-AdjointFunctorsAndLocalizations~3

This round repairs the findings of the review REV-DESIGN-AdjointFunctorsAndLocalizations~2: 1 finding, 2 small corrections and 1 format note.
Files changed: `packages/AdjointFunctorsAndLocalizations/design/README.md` and `design/plan.json`. `sources.toml` is unchanged: no new source is cited.

## F01 (P1) — applied

The review's table calls this finding R01. The change is in §6.1.4. The old text was "adjoints pass to coslices … `D_{u/} → C_{(G ∘ u)/}`". The new text is "adjoints pass to slices … `D_{/u} → C_{/(G ∘ u)}`". A dual sentence is added: "if `F` admits a right adjoint, `C_{u/} → D_{(F ∘ u)/}` admits a right adjoint". The route now names the fiber product as `(D ×_C C_{X/})_{/ũ}`, and its *Needs:* line reads §2.1.2, §6.1.3, `SSet.slice`, `SSet.coslice`, `SSet.coslice.opSliceIso`. The review's poset is added as a negative-control Check. In the plan, target 6.1.4 changes with it: its name, statement, hypotheses, prerequisites and the test "6.1.4 Check 1".

Evidence:
- In Kerodon Cor. 6.2.6.6 (Kerodon line 52664), the functor is written `D_{/u} → C_{/(G∘u)}`. The proof (lines 52668–52675) identifies `E` with the slice `(D ×_C C_{X/})_{/u}` and applies Cor. 4.7.3.19. The word "coslice" in its first sentence is the slip.
- Cor. 4.7.3.19 (line 33070) lifts final objects to coslices `C_{f/}`. Its dual, which is the form used here, is the one Part InfinityCategoryFoundations §11.3.11 states: "an initial vertex of `C` lifts to `C_{/f}`".
- The counterexample is recomputed in the adversarial pass below.
- The plan name `SSet.QCat.isRightAdjoint_coslice` becomes `SSet.QCat.isRightAdjoint_slice`. No README, no roadmap on main and no open pull request cites it (`roadmaps grep` finds no match for `AdjointFunctorsAndLocalizations`).

## Small corrections and format note (applied, not disputed)

- **C01.** These edits put the whiskerings in Mathlib's diagrammatic order:
  - §1.3.2 and §1.3.3 (2): `f ◁ η`, `η ▷ g` → `η ▷ f : 𝟙 C ≫ f ⟶ (f ≫ g) ≫ f`, `g ◁ η : g ≫ 𝟙 C ⟶ g ≫ f ≫ g`.
  - §1.3.3 (2′): → `g ◁ η`.
  - Route of §1.3.2: `(η ▷ g)⁻¹` → `(g ◁ η)⁻¹`, now "with the associator and the unitors", as in Kerodon's composite at line 50927.
  - Route of §1.3.3: the counit at `d : T ⟶ D` is `d ◁ ε`. Tau Ceti `Bicategory.Adjunction.postcomp_counit_app` is cited for it: `(α_ q g f).hom ≫ q ◁ adj.counit ≫ (ρ_ q).hom`, in `TauCeti/CategoryTheory/Bicategory/Adjunction/Postcomp.lean`.
  - Route of §1.1.2: "inverse right unitor of `g`" → "the preimage, under the right-adjunct map at `T = D`, `c = g`, `d = 𝟙 D`, of the inverse left unitor `(λ_ g).inv : g ⟶ 𝟙 D ≫ g` (Kerodon's `ρ_g⁻¹`)".
  - The same pattern was searched across the README and plan. Plan targets 1.3.2 (statement and hypothesis) and 1.3.3 (statement, plus the new prerequisite) were changed to match. The other whiskerings (§1.1.1, §1.1.2 (1), §1.1.3 (2), §1.2.1, §4.2.3 `η = η′ ≫ F ◁ γ`) typecheck as written. The `L η`, `η ι` of §4.2.3 are in applicative notation, which is unambiguous.
  - The "From Tau Ceti" contract now lists `Bicategory.Adjunction.postcomp_counit_app`.
- **C02.** The Layer 11 example now reads: for a weakly contractible simplicial set `K`, the projection is a localization by §8.1.4 (`K → Δ[0]`) and §8.3.1 (product with `C`). When `K` is an ∞-category, it is a cocartesian fibration and §11.1.2 gives the same. Layer 11's Dependencies line now also names §8.3.1.
- **N01.** §5.1.2: "by the criterion of Part CartesianFibrations §1.2.3 and §3.1.1" → "by §3.1.1 and the criterion of Part CartesianFibrations §1.2.3". CartesianFibrations §3.1.1 at #5273's head (README line 1249) is transport for ordinary categories, so the old wording read as two sections of that Part.

## Checks

Dependency check on the edited README:

    candidate: AdjointFunctorsAndLocalizations is not in the merge order yet; checked as if placed after WeakFactorizationOfBirationalMaps (the intake inserts it when its design is accepted)
    depcheck: 28 roadmaps, 123 edges, 0 problem(s)

There is no UPWARD and no CYCLE line.

`roadmaps resolve` on the edited README found no cross-roadmap citation and no Lean name missing. It did not check Mathlib or Tau Ceti names on this host, so I checked the new library names at the pins by hand:
- `SSet.coslice.opSliceIso`: `coslice p ≅ (slice (opFunctor.map p)).op`, in `TauCeti/AlgebraicTopology/SimplicialSet/Coslice.lean`.
- `Bicategory.Adjunction.postcomp_counit_app`: as quoted under C01.
- `Bicategory.postcomp`: `obj := (· ≫ f)`, `map := (· ▷ f)`, in `Mathlib/CategoryTheory/Bicategory/Basic.lean`.
- `Bicategory.Adjunction.homEquiv₂`: `toFun α := (ρ_ _).inv ≫ g ◁ adj.unit ≫ (α_ _ _ _).inv ≫ α ▷ r`, in `Mathlib/CategoryTheory/Bicategory/Adjunction/Mate.lean`.
- `right_triangle`: `rightZigzag unit counit = (ρ_ _).hom ≫ (λ_ _).inv`, in `Adjunction/Basic.lean`.

`validate_plan`, run with the tool's own module on `plan.json`, returns `[]`. The design summary is now "13 layers, 98 targets, 27 tests, 0 gaps"; the one new test is 6.1.4 Check 1. `plan.json` keeps its `json.dumps(indent=1)` form.

This is a design: there is no `Suggested.lean`, so no elaboration and no `#check` step ran.

Supplier citations of the changed sections, resolved at #5273's head:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.1.4 | InfinityCategoryFoundations §11.3.11 (tag 02HG) | yes | yes (read) | "Dually, an initial vertex of `C` lifts to `C_{/f}` and every lift is initial": the slice form the route uses |
| §5.1.2 | CartesianFibrations §1.2.3 (tag 01TQ) | yes | yes (read) | the criterion over a partially ordered set; wording only changed |

Ownership: adjoints on slices (Kerodon Cor. 6.2.6.6) is this roadmap's own item. A search by object (`02KD`, `6.2.6.6`, adjoints passing to slices or coslices) over main and the open roadmap pull requests finds no other owner. No supplier addition is made, and `additions.json` is not needed.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §6.1.4, slice form | `D = {⊥, d, e, x, y}` (`⊥` least, `d, e < x, y`), `C = [1]`, `G(⊥) = G(d) = 0`, `G(e) = G(x) = G(y) = 1`, `F(0) = ⊥`, `F(1) = e`; `u = d`, `u = x`, `u = ⊥`, `u` the edge `d → x`, `K = ∅` | `F ⊣ G`: `F(1) = e ≤ z ⇔ z ∈ {e, x, y} ⇔ G(z) = 1`. `u = d`: `{⊥, d} → {0}`, left adjoint `0 ↦ ⊥`. `u = x`: `{⊥, d, e, x} → [1]`, `F′(0) = ⊥`, `F′(1) = min{e, x} = e`. `u = ⊥`: `{⊥} → {0}`, an isomorphism. Edge `d → x`: `{⊥, d} → {0}`, left adjoint `⊥`. `K = ∅`: the hypothesis itself | true in every instance | restated |
| §6.1.4, coslice form (negative Check) | `u = d` | `D_{d/} = {d, x, y} → C_{0/} = [1]`. A left adjoint needs `F′(1) ≤ z ⇔ G(z) = 1 ⇔ z ∈ {x, y}`, so `F′(1) = min{x, y}`, which does not exist (`x`, `y` incomparable) | false, as the review says | Check added |
| §6.1.4, dual form | `F` above; `u = 1`, `u = 0` | `u = 1`: `{1} → D_{e/} = {e, x, y}`, `1 ↦ e`, right adjoint `z ↦ 1` (`e ≤ z` for all `z`). `u = 0`: `C_{0/} = [1] → D_{⊥/} = D` is `F`, right adjoint `G` | true | added |
| §6.1.4 route identification | posets, `u = x`, `X̃ = 1 ≤ G(x)` | `E = {z ≤ x : 1 ≤ G(z)} = {e, x} = (D ×_C C_{1/})_{/x}`; initial `F(1) = e ≤ x` | agrees with Kerodon lines 52670–52675 | route rewritten |
| §1.3.2 (C01) | `ℬ = Cat`, `f = const : [1] → {1}`, `g` the inclusion of `{1}`, `η_0 = (0 ≤ 1)`; then `f = incl₀`, `g = const₀`, `η = id` | first: `(η ▷ f)_0 = f(0 ≤ 1) = id_1`, `(g ◁ η) = η_{g(1)} = id`, `postcomp g` fully faithful, counit `id` invertible, so the conclusion holds. Second: whiskerings invertible, but `postcomp g` at `T = pt` sends `Hom(1, 0) = ∅` to `pt`, not full; counit `0 ≤ 1` not invertible | hypotheses needed and sufficient here; old `f ◁ η` ill-typed (`η` is not between 1-morphisms out of `D`) | retyped |
| §1.3.3 (2), (2′) (C01) | the two adjunctions above | `const ⊣ incl₁`: `ε` invertible and (2) holds (`postcomp f` into `Fun(T, {1}) = pt` is essentially surjective). `incl₀ ⊣ const₀`: `ε` not invertible; (2) fails at essential surjectivity (`1 ∉ {0}` up to isomorphism); (2′) fails (`i ↦ 0`); (3) fails | equivalences consistent | retyped |
| §1.3.3 route, counit of `postcomp f ⊣ postcomp g` | Tau Ceti `postcomp_counit_app`, `d : T ⟶ D` | counit `(d ≫ g) ≫ f ⟶ d` = `α ≫ d ◁ ε ≫ ρ`; old `ε ▷ d` is typed `(g ≫ f) ≫ d ⟶ 𝟙 D ≫ d`, another 2-morphism | `d ◁ ε` | corrected |
| §1.1.2 uniqueness (C01) | `homEquiv₂` at `c = g`, `d = 𝟙 D`, `α = ε` | `(ρ_ g).inv ≫ g ◁ η ≫ (α_ g f g).inv ≫ ε ▷ g = (ρ_ g).inv ≫ (ρ_ g).hom ≫ (λ_ g).inv = (λ_ g).inv` by `right_triangle` | inverse left unitor | corrected |
| Layer 11 example (C02) | `K = Λ[2, 1]` (weakly contractible, not an ∞-category); `K = Δ[1]` | `Λ[2, 1] → Δ[0]` is not an inner fibration, so §11.1.2 is unavailable; it is a weak homotopy equivalence into a Kan complex, so §8.1.4 gives localization at all edges, and §8.3.1 gives the edges `(e′, e″)` with `e′` degenerate in `C`, which are the edges with degenerate image. `Δ[1]`: both routes give the same set | true | citations fixed |
| §5.1.2 (N01) | CartesianFibrations §3.1.1 at #5273 | ordinary-category transport, not the morphism-space map of Kerodon Prop. 6.2.1.17 (this roadmap's §3.1.1) | ambiguity removed | reworded |

## For the maintainer

- The planned name `SSet.QCat.isRightAdjoint_coslice` (plan only) is now `SSet.QCat.isRightAdjoint_slice`. Nothing outside this package cites it. Section ids are unchanged.
- §6.1.4 now also states the coslice form for right adjoints (left adjoints pass to coslices). This is the true dual of the slice form.
- Ownership against open pull requests: checked for §6.1.4 by object over main and every open roadmap pull request (no match). The two supplier sections cited by the changed text were read at #5273's head.
- I found no suspicious instructions in the review text.
