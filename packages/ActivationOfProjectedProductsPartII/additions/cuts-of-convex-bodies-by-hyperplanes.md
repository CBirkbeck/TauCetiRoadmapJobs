### 1.6 Cuts of a convex body by hyperplanes

- **The pieces of a cut** (`interior_cut_eq_and_iUnion_cut_eq`). Let `V` be a finite-dimensional
  real normed space, `P ⊆ V` a closed convex set with nonempty interior, and `g₁, …, gₘ` affine
  functions on `V`, none constant. For `ε ∈ {1, -1}^m` let `P_ε = {x ∈ P | ∀ i, εᵢ * gᵢ x ≤ 0}`.
  Then the interior of `P_ε` is `{x ∈ interior P | ∀ i, εᵢ * gᵢ x < 0}`, and the `P_ε` with
  nonempty interior cover `P`. The Lean statement indexes the pieces by the set of `i` with
  `εᵢ = -1`.
- Distinct `P_ε` have disjoint interiors; each `P_ε` lies in a closed half-space of every
  hyperplane `{gᵢ = 0}`; and when `P` is a convex polyhedron in the sense of Tau Ceti's
  `TauCeti.IsConvexPolyhedron`, so is every `P_ε`.

*Proof route.* An open subset of `{εᵢ * gᵢ ≤ 0}` lies in `{εᵢ * gᵢ < 0}`, since a nonconstant
affine function takes values of both signs near each of its zeros; this gives the interiors, and
two distinct `ε` give opposite strict signs at some `i`. `P` is the closure of its interior
(Mathlib `Convex.closure_interior_eq_closure_of_nonempty_interior`, `P` being closed), and the
hyperplanes `{gᵢ = 0}` are closed with empty interior, so the interior of `P` minus the
hyperplanes is dense in `P`; each of its points lies in the interior of the `P_ε` given by its
signs. The union of the `P_ε` with nonempty interior is closed, as a finite union of closed sets,
and contains that dense set, so it is `P`. A `P_ε` is the intersection of `P` with finitely many
closed half-spaces, a convex polyhedron when `P` is one. For `P = V` the interiors of the `P_ε`
are the sign cells with no zero sign of Tau Ceti's `TauCeti.Convex.signCell`, which
`TauCeti.Convex.isOpen_signCell`, `TauCeti.Convex.closure_signCell`,
`TauCeti.Convex.iUnion_signCell` and `TauCeti.Convex.signCell_disjoint` describe.

*Needs:* Mathlib `Convex.closure_interior_eq_closure_of_nonempty_interior`; Tau Ceti
`TauCeti.IsConvexPolyhedron`.

**Checks.**

- For `P = [-1, 1] ⊆ ℝ` and `g x = x`, the pieces are `[-1, 0]` (`ε = 1`) and `[0, 1]`
  (`ε = -1`), with interiors `(-1, 0)` and `(0, 1)`; they cover `P` and meet only at `0`.
- For `g x = x - 5` the piece with `ε = 1` is `P`, of interior `(-1, 1)`, the points of the
  interior of `P` where `x - 5 < 0`; the piece with `ε = -1` is empty.
- Negative control for nonconstancy: for the constant `g = 0` both pieces are `P`, their
  interiors meet in `(-1, 1)`, and the formula for the interiors would give the empty set for
  each.
