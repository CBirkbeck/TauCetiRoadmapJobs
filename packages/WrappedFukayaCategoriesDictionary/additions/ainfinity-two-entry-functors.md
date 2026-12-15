### 2.5 `A∞` functors with two entries

For `A∞` categories `A`, `B` and `C` over `k`, an `A∞` functor with two entries `F : A, B → C` is a
map on objects `Ob A × Ob B → Ob C` with multilinear components `F^{(k,l)}` for `k + l ≥ 1`: a
composable string `a_k, …, a_1` of `A`, with `a_i : X_{i−1} → X_i`, and a composable string
`b_l, …, b_1` of `B`, with `b_j : Y_{j−1} → Y_j`, go to an element of
`C(F(X_0, Y_0), F(X_k, Y_l))` of degree `1 − k − l` (either string may be empty, not both). In the
suspended form of Convention 8 the components are the Taylor coefficients of a map
`Tᶜ(sA) ⊠ Tᶜ(sB) → Tᶜ(sC)` from the external tensor product of the coaugmented tensor coalgebras of
composable strings (§0.2), indexed by pairs of objects, to that of `C`; the equations of a functor
with two entries say that this map is a coalgebra map, sending the pair of empty words at `(X, Y)`
to the empty word at `F(X, Y)`, and that it intertwines the coderivation `b ⊗ 1 + 1 ⊗ b` with `b`
(Lyubashenko, *A∞-morphisms with several entries*, §0.2, §0.25 and (0.10), §2.6). No tensor
product of `A∞` categories is formed: the external tensor product of the two bar coalgebras carries
the two entries.

Define `A∞` functors with two entries, their components and their unsuspended equations, with the
Koszul signs of Convention 5. Prove that for each object `Y` of `B` the components `F^{(k,0)}`, with
the string of `B` empty at `Y`, form an `A∞` functor `F(−, Y) : A → C` (§2.3), and symmetrically
that the components `F^{(0,l)}` form `A∞` functors `F(X, −) : B → C`. Prove that the equation with
`k = l = 1`, for `f : X_0 → X_1` and `g : Y_0 → Y_1`, says that the difference of the two
composites `F^{(0,1)}(g) ∘ F^{(1,0)}(f)` and `(−1)^{|f||g|} F^{(1,0)}(f) ∘ F^{(0,1)}(g)`, maps
`F(X_0, Y_0) → F(X_1, Y_1)` composed by `m₂`, is
`m₁ F^{(1,1)}(f, g) ± F^{(1,1)}(m₁ f, g) ± F^{(1,1)}(f, m₁ g)` with the signs of Convention 5, so
that on cohomology `F` is a functor in each variable whose two composites agree up to the Koszul
sign. Prove that precomposing with `A∞` functors `A′ → A` and `B′ → B` and
postcomposing with an `A∞` functor `C → C′` gives `A∞` functors with two entries, by composing
coalgebra maps.
*Needs:* Convention 5, Convention 8; §§0.2, 2.3; Tau Ceti `TauCeti.tensorEnrichedCategory`.

**Checks.**
- For one-object categories, an `A∞` functor with two entries is Lyubashenko's `A∞` morphism with
  two arguments from `A∞` algebras `A` and `B` to `C` (*A∞-morphisms with several entries*, §0.25).
- A DG functor `G` out of the DG category `A ⊗ B` of two DG categories, Tau Ceti's
  `TauCeti.tensorEnrichedCategory`, gives an `A∞` functor with two entries, with
  `F^{(1,0)}(f) = G(f ⊗ id)`, `F^{(0,1)}(g) = G(id ⊗ g)` and all other components zero. The
  `k = l = 1` equation holds strictly: `(id ⊗ g)(f ⊗ id) = (−1)^{|f||g|} (f ⊗ id)(id ⊗ g)`, both
  equal to `f ⊗ g` up to that sign, by the Koszul rule for the composition of `A ⊗ B`. Without the
  sign, the two composites would be claimed equal although they differ by `2 f ⊗ g` up to sign when
  `f` and `g` both have odd degree.
- For `k + l = 1` the components have degree `0`: they are the linear parts of the one-entry
  functors `F(−, Y)` and `F(X, −)`.
