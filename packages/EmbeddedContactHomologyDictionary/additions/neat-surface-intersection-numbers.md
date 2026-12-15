### 5.4 Intersection numbers of neat surfaces with disjoint boundaries

Like the invariants of 5.3, this section is about surfaces in four-manifolds (`k = 1`, `n = 3` in
Convention 3). Let `W` be a compact oriented four-manifold with boundary and `F`, `G` compact
oriented neat surfaces in `W` whose boundary links `∂F` and `∂G` in `∂W` are disjoint. When `F`
and `G` meet transversally, they meet in finitely many points, all in the interior of `W`, and
`F · G` is the sum of the signs of these points (Convention 8). This extends the algebraic
intersection number of 3.3, which pairs two closed surfaces or a neat surface with a closed one.
Prove:

- **Invariance.** `F · G = G · F`, and `F · G` depends only on the class of `F` in
  `H₂(W, ∂F; ℤ)`, the image of its relative fundamental class `[F, ∂F]` (AlgebraicTopology 6.3)
  under the embedding, and on the class of `G` in `H₂(W, ∂G; ℤ)`, defined in the same way. Route:
  isotopies fixed on the boundary and supported near it, which create no intersection point, make
  `F` and `G` collared (1.3). As in 3.3, `F · G` is the value on the class of `G` of the Thom class
  of `ν_F` carried by a neat tube of `F` (2.2; CharacteristicClasses 2.4), a class of
  `H²(W, W ∖ F)` that restricts to `H²(W, ∂W ∖ int N)` for a closed tubular neighbourhood `N` of
  `∂F` in `∂W` that contains the boundary of the tube and misses `∂G`. Lefschetz duality for the
  decomposition `∂W = N ∪ (∂W ∖ int N)` (AlgebraicTopology 6.4, as in 6.1) sends this class to the
  image of the class of `F` in `H₂(W, N)`, and the class of `G` maps to `H₂(W, ∂W ∖ int N)`. The
  signs are symmetric point by point (Convention 8).
- **Moving the boundary.** If `F_t`, `t ∈ [0, 1]`, is a boundary-moving neat isotopy (5.1) whose
  boundary links all miss `∂G`, and `F₀` and `F₁` meet `G` transversally, then
  `F₀ · G = F₁ · G`. Route: in the route of 5.2 (moving boundary), take the extension on `∂W` from
  Tau Ceti's isotopy extension fixing a closed set
  (`TauCeti.SmoothIsotopy.exists_diffeotopy_apply_eq_of_forall_notMem`), applied to the isotopy
  `∂F_t` of the closed curves `∂F` in `∂W` and to a closed neighbourhood `V` of `∂G` in `∂W` that
  misses the compact trace of `∂F_t`. That extension fixes `V` pointwise; spread over the collar it
  stays the identity over `V`, and the rel-boundary correction of 5.2 is compactly supported in
  the interior of `W`. So the isotopy is, after the time change of 5.2, the restriction of a
  diffeotopy `Φ` of `W` that is the identity near `∂G`. Then `F₁ · G = F₀ · Φ₁⁻¹(G)`, the family
  `t ↦ Φ_t⁻¹(G)` is a homotopy of `G` fixed near `∂G`, which keeps its class in `H₂(W, ∂G; ℤ)`,
  and Invariance gives `F₀ · Φ₁⁻¹(G) = F₀ · G`.

**Checks.**
- *Crossing boundaries.* In `D⁴`, let `D` be the flat disc bounded by the unknot `U` and `D′` a
  disc bounded by a push-off `U′` of `U` with `lk(U, U′) = n`. Then `D · D′ = n` (3.3, linking
  numbers as intersections), while `H₂(D⁴, U′; ℤ) ≅ H₁(U′; ℤ)` holds a single class with boundary
  `[U′]`; the relative classes of 3.3 lie in `H₂(D⁴, S³; ℤ) = 0` and do not determine `D · D′`.
  Moving `U′` once across `U` changes the linking number, and so `D · D′`, by `±1`, while at every
  time `H₂(D⁴, U′_t; ℤ)` holds exactly one class with boundary `[U′_t]`, so the classes cannot
  record the jump: the boundary links must stay disjoint along the isotopy.
- *Orientation of products.* In `S³ × [r, 1]`, oriented interval first as the shell of `D⁴`
  (1.1), two disjoint discs bounded by the components of the positive Hopf link in `S³ × {1}`
  have intersection number `+1`: capping `S³ × {r}` with the ball of radius `r` makes them neat
  discs in `D⁴`, where 3.3 gives `lk = +1`. The product orientation with `S³` first differs by
  `(−1)³` and would give `−1`.

*Needs:* §§1.1, 1.3, 2.2, 3.3, 5.1 (boundary-moving isotopies) and 5.2 (their extension);
Tau Ceti `TauCeti.SmoothIsotopy.exists_diffeotopy_apply_eq_of_forall_notMem` (isotopy extension
fixing a closed set); CharacteristicClasses 2.4 (Thom classes extended by zero through a tube);
AlgebraicTopology 6.3 (relative fundamental classes) and 6.4 (Lefschetz duality).
