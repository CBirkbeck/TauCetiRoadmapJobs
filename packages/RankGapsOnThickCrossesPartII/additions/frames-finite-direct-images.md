### 0.33 Frames of finite locally free direct images

Let `f : X → Y` be finite, flat and locally of finite presentation, `M` a finite locally free
`O_X`-module, and `V ⊆ Y` open. A *frame* over an open `W` of a finite locally free module `F` is
a family `(s_j)_{j∈J}` of sections of `F` over `W` for which the induced map `O_W^J → F|_W` is an
isomorphism. Prove *pushforward_frame*: if `(b_d)_{d∈D}` is a frame of `f_*O_X` over `V` and
`(e_i)_{i∈I}` a frame of `M` over `f^{−1}(V)`, then the products `b_d·e_i` form a frame of `f_*M`
over `V`; in particular `f_*M` has rank `#D·#I` on `V`. Prove *projectionFormula_frame*: if
moreover `N` is a finite locally free `O_Y`-module with a frame `(n_j)_{j∈J}` over `V`, the
projection isomorphism `f_*M ⊗ N ≅ f_*(M ⊗ f^*N)` (Tau Ceti's
`AlgebraicGeometry.Scheme.Hom.pushforwardTensorPullbackIso`) sends `(b_d·e_i) ⊗ n_j` to
`b_d·(e_i ⊗ f^*n_j)`, so its matrix in these frames is the identity; for a line bundle `N` with a
frame `n` over `V` it is the identity on coordinates. Prove *baseChange_frame*: for `g : Y′ → Y`,
`X′ = X ×_Y Y′`, `f′ : X′ → Y′` and `g′ : X′ → X` the projections, the families `(g′^*b_d)` and
`(g′^*e_i)` are frames of `f′_*O_{X′}` over `g^{−1}(V)` and of `g′^*M` over `f′^{−1}(g^{−1}(V))`,
and the base change isomorphism `g^*f_*M ≅ f′_*g′^*M` (Tau Ceti's
`AlgebraicGeometry.Scheme.Modules.isIso_pushforwardBaseChange_app_of_isAffineHom`) sends
`g^*(b_d·e_i)` to `g′^*b_d·g′^*e_i`, so it too is the identity on coordinates.

Route. Over `V`, the frame `e` identifies `M|_{f^{−1}(V)}` with `O^I`, so `f_*M|_V` with
`(f_*O_X)^I|_V`, and the frame `b` identifies `f_*O_X|_V` with `O_V^D` as `O_V`-modules; the
composite sends the standard basis vector of index `(d, i)` to `b_d·e_i`, which gives
*pushforward_frame*. The projection isomorphism and base change are natural in their arguments and
additive, so on the free modules `O^I` and `O_V^J` they are determined by their values on `O_X` and
`O_Y`, where they are the canonical identifications `f_*O_X ⊗ O_Y = f_*O_X` and
`g^*f_*O_X = f′_*O_{X′}`. Following the standard bases through these identifications gives the
stated values. That `f_*M` is finite locally free is Tau Ceti's
`AlgebraicGeometry.Scheme.Modules.isFiniteLocallyFree_pushforward`.

*Needs:* §0.4; Tau Ceti `AlgebraicGeometry.Scheme.Modules.isFiniteLocallyFree_pushforward`,
`AlgebraicGeometry.Scheme.Hom.pushforwardTensorPullbackIso`,
`AlgebraicGeometry.Scheme.Modules.isIso_pushforwardBaseChange_app_of_isAffineHom`; Mathlib
`IsFinite`, `Flat`, `LocallyOfFinitePresentation`.

**Checks.**
- For `Y = Spec k[t]`, `X = Spec k[t][u]/(u²)` and `M = O_X²` with its standard frame `e_1, e_2`,
  the basis `1, u` of `f_*O_X` gives the frame `e_1, u·e_1, e_2, u·e_2` of `f_*M`, of rank
  `4 = 2·2`. After base change along `k[t] → k[t]/(t)` the same four columns are a `k`-basis, and
  for `N = O_Y` with the frame `1` the projection isomorphism has the `4 × 4` identity matrix.
- *The products are needed.* In the same example, `e_1` and `e_2` generate `f_*M` as an
  `f_*O_X`-module but span a submodule of rank `2` over `O_Y`, so a frame of `f_*M` is not the
  image of a frame of `M`: its rank is `#D·#I`, not `#I`.
- For `f` the identity, `D = {∗}` and `b = 1`, the frame of `f_*M` is `e`.
