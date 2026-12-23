### 2.27 Generation along thickenings

Prove *isGloballyGenerated_of_filtration*: let `Y` be a scheme and `M` a quasi-coherent module with a
finite filtration `0 = M_0 ⊆ M_1 ⊆ ⋯ ⊆ M_n = M` by quasi-coherent submodules whose layers
`M_i/M_(i−1)` are globally generated (Mathlib `SheafOfModules.GeneratingSections`) with
`H¹(Y, M_i/M_(i−1)) = 0`. Then `M` is globally generated and `H¹(Y, M) = 0`.

Prove *isGloballyGenerated_of_restriction*: let `t` be a global function on `Y` that is a
nonzerodivisor in every local ring of `Y`, `j ≥ 1`, and `E` a vector bundle on the closed subscheme
`V(t^j)`. If the restriction of `E` to `V(t)` is globally generated with vanishing `H¹`, then `E`
is globally generated and `H¹(V(t^j), E) = 0`.

Route. For the first statement induct on `n` with `0 → M_(n−1) → M → M/M_(n−1) → 0`: as
`H¹(M_(n−1)) = 0`, the long exact sequence (Tau Ceti
`TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology`) makes `H⁰(M) → H⁰(M/M_(n−1))` onto, so lifts
of generating sections of the quotient, together with generating sections of `M_(n−1)`, generate
`M`; and `H¹(M)` lies between `H¹(M_(n−1)) = 0` and `H¹(M/M_(n−1)) = 0`. For the second, filter `E`
by `t^iE`, `0 ≤ i ≤ j`. Multiplication by `t^i` induces `E/tE ≅ t^iE/t^(i+1)E` for `i < j`: on
`O_Y/(t^j)`, `t^i·a ∈ (t^(i+1), t^j)` gives `a ∈ (t)` after cancelling the nonzerodivisor `t^i`,
and `E` is locally free. Each layer is therefore the direct image of `E|_(V(t))` along the closed
immersion `V(t) → V(t^j)`, which keeps global generation and cohomology (§2.6), and the first
statement applies.

*Needs:* §2.6; Tau Ceti `TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology`; Mathlib
`SheafOfModules.GeneratingSections`.

**Checks.**
- On `V(t²) ⊂ 𝔸¹ × ℙ¹`, `t` the coordinate of `𝔸¹`, the restriction of `O(1)` to `V(t) = ℙ¹` is
  globally generated with `H¹ = 0`, and both layers of `O(1)` on `V(t²)` are `O(1)` on `ℙ¹`; so `O(1)`
  on `V(t²)` is globally generated with `H¹ = 0`, with `h⁰ = 4`.
- *The vanishing of `H¹` of the submodule is needed.* On an elliptic curve with a rational point `P`,
  `0 → O → O(P) → κ(P) → 0` has globally generated outer terms and `H¹(κ(P)) = 0`, but
  `H¹(O) ≠ 0`, and `O(P)` is not globally generated: `h⁰(O(P)) = 1` and its section vanishes at `P`.
