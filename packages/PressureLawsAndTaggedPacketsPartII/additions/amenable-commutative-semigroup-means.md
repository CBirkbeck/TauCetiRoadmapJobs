### 9.7 Invariant means on commutative semigroups

Let `M` be a nonempty commutative semigroup, written additively, with the discrete topology, so
that `M →ᵇ ℝ` is the space of all bounded real functions on `M`, as for a discrete group in §2.1.
Some real linear functional `m` on `M →ᵇ ℝ` with `m(1) = 1` and `m(f) ≥ 0` for `f ≥ 0` is
invariant under every translation: `m(f(· + a)) = m(f)` for every `f` and every `a ∈ M`
(`exists_add_invariant_mean_of_addCommSemigroup`, with the translate written through
`BoundedContinuousFunction.compContinuous`). No neutral element, inverse or cancellation is
assumed; in particular every commutative monoid carries such a functional. *Needs:* §9.2; Mathlib
`BoundedContinuousFunction.compContinuous`, `WeakDual.isCompact_closedBall`.

Route. The real linear functionals on `M →ᵇ ℝ` that are nonnegative on nonnegative functions and
take the value `1` at `1` are continuous, with `|m(f)| ≤ m(1) ‖f‖ = ‖f‖`, and form a convex subset
of the closed unit ball of `WeakDual ℝ (M →ᵇ ℝ)`. It is nonempty, evaluation at a point being one,
and weak-* closed, because positivity and normalization are closed conditions, hence compact
(`WeakDual.isCompact_closedBall`). For `a ∈ M` the translation `τ_a f = f(· + a)` is a linear map
of `M →ᵇ ℝ` that keeps nonnegative functions nonnegative and fixes `1`, so `T_a(m) = m ∘ τ_a` maps
the set into itself and is the restriction of a weak-* continuous linear map: a continuous affine
self-map. Commutativity of `M` gives `τ_a ∘ τ_b = τ_b ∘ τ_a`, hence `T_a ∘ T_b = T_b ∘ T_a`. The
Markov–Kakutani theorem of §9.2 gives a common fixed point, which is the invariant functional. For
a commutative group with the discrete topology, written multiplicatively, the left translation
`f ↦ f(g⁻¹ ·)` of Convention 3 is the translation by `g⁻¹`, so this is the amenability of §6.3 in
the form of §2.1.

**Checks.**
- On `ℕ` every invariant functional vanishes on the indicator `δ_k` of each point `k`, because the
  translate of `δ_k` by `k + 1` is the zero function. Evaluation at `0` takes the value `1` at
  `δ_0`, so it is a normalized positive functional that is not invariant.
- The empty semigroup is excluded: on it `M →ᵇ ℝ` is `0`, so `1 = 0` and no functional has
  `m(1) = 1`.
- Commutativity cannot be dropped: on the two-element semigroup `{u, w}` with `x + y = y`, which is
  associative, every translate `f(· + a)` is the constant function `f(a)`, so invariance would give
  `m(f) = f(u) = f(w)` for every `f`, which fails for the indicator of `{u}`.
