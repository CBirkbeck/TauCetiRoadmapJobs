### 4.5 Spin diffeomorphisms (G4.5)

Let M be a smooth manifold with a Riemannian metric g and a spin structure P of its tangent
bundle in the sense of G4.2, whose frame map fixes an orientation of M. For an
orientation-preserving diffeomorphism f of M, the *transported* structure `f*P` is the pullback of
P along f (G4.2), a spin structure of `f*TM` with the pulled-back fibre metric, carried to TM by
the oriented bundle isometry `df : (TM, f*g) → f*(TM, g)` and then to the metric g by G4.2's
metric-change transport. A *lift* of f is an equivalence of spin structures `P ≃ f*P`; f
*preserves* P when it has a lift, and a *spin diffeomorphism* of (M, P) is a diffeomorphism f with
a chosen lift. Prove:

- **Independence of the metric.** The equivalence class of `f*P` does not depend on g, by G4.2's
  metric-change independence, so the diffeomorphisms preserving P depend only on the class of P.
- **The group and its extension.** The diffeomorphisms preserving P form a subgroup of the
  orientation-preserving diffeomorphisms (Tau Ceti `TauCeti.Diff`): transport is functorial in f
  up to the equivalences of G4.2, by naturality under pullback and composite metric changes. The
  lifts of one such f form a torsor under the automorphisms of P over the identity of the frame
  bundle, which are multiplication by a locally constant central sign, the group `H⁰(M; ℤ/2)`. The
  spin diffeomorphisms form an extension of the group of diffeomorphisms preserving P by
  `H⁰(M; ℤ/2)`, in which conjugation by a spin diffeomorphism over f acts on the kernel by
  `ε ↦ ε ∘ f⁻¹`; on a connected M each diffeomorphism preserving P has exactly two lifts and the
  extension is central.
- **Isotopies.** The final map f of a smooth diffeotopy F of M (Tau Ceti `TauCeti.Diffeotopy`)
  preserves every spin structure. Route: the differentials of the time slices identify the pullback
  of TM along the projection `[0, 1] × M → M` with its pullback along F as oriented bundles, so the
  pullback of P along F is a spin structure of the first; its restrictions to `{0} × M` and
  `{1} × M` are P and `f*P`, and by G4.4 the classes of spin structures for one orientation form an
  `H¹(·; ℤ/2)`-torsor compatibly with pullback, while restriction `H¹([0, 1] × M; ℤ/2) → H¹(M; ℤ/2)`
  to either end is inverse to pullback along the projection.

**Checks.**

- On `M = S¹ ⊔ S¹` with the same spin structure on both circles, the swap f of the two circles
  preserves P, and conjugation by a lift of f sends the sign `(−1, +1)` of the kernel `(ℤ/2)²` to
  `(+1, −1)`: the extension is not central, which is why centrality is asked only for connected M.
- The identity of a connected M preserves every P and has two lifts, `±1`; on S¹ with either of its
  two spin structures every orientation-preserving diffeomorphism is the final map of a diffeotopy
  (it is isotopic to the identity), hence preserves the structure.
- On the flat torus `T² = ℝ²/ℤ²` with its standard orientation, let P₀ be the trivial bundle
  `T² × Spin(2)` whose frame map sends `(p, s)` to the constant frame `(∂_x, ∂_y)` turned by the
  image of s in SO(2); the four spin structures
  for that orientation are the twists of P₀ by the four classes of `H¹(T²; ℤ/2) = (ℤ/2)²` (G4.4).
  The linear map `R(x, y) = (−y, x)` preserves P₀, carrying the constant frame to a constant frame
  of positive determinant, and acts on `H¹(T²; ℤ/2)` by exchanging the two coordinate classes; so it
  preserves P₀ and its twist by the sum of the two classes and exchanges the twists by one class each:
  it is a spin diffeomorphism for two of the four structures and not for the other two.
- An orientation-reversing diffeomorphism transports P to a spin structure whose frame map fixes
  the opposite orientation, never equivalent to P (G4.2: equivalences preserve the orientation); the
  reflection of S¹ is not a spin diffeomorphism for either structure in this sense.

*Needs:* G4.2's lifts, pullback, metric-change transport and equivalences; G4.4's torsor of lifts
and its compatibility with pullback; Tau Ceti `TauCeti.Diff` and `TauCeti.Diffeotopy`.
