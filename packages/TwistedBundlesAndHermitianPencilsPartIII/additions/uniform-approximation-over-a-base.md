### A1.17 uniform approximation over a base

**Uniform approximation over a base.** (*uniform-henselian-approximation-over-a-base*) Let `R` be a
commutative ring, `p ∈ R`, and `A = R[X_1, …, X_m]/J` a finitely presented `R`-algebra, presented by
a finite generating family `f_1, …, f_q` of `J`, with the Elkik ideal `H ⊆ R[X_1, …, X_m]` of that
family (A1.0.4). Suppose that `A[1/p]` is smooth over `R[1/p]`. Prove:

- (a) some power `p^h` lies in `H + J`;
- (b) for every `R`-algebra `V` on which `p` is a nonzerodivisor and such that `(V, pV)` is henselian
  (Mathlib `HenselianRing`), every integer `n > 2h` and every `R`-algebra map `ψ : A → V/pⁿV`, there
  is an `R`-algebra map `A → V` whose reduction modulo `p^(n−h)` is the reduction of `ψ`.

The integer `h` depends only on the presentation, not on `V`, `n` or `ψ`. Route: (a) a prime of
`R[X_1, …, X_m]` containing `J` corresponds to a point of `Spec A`, at which `A` is smooth over `R`
exactly when the prime does not contain `H`: smoothness at the point is the split injectivity there
of the conormal map `J/J² → Ω_(R[X]/R) ⊗ A` (Mathlib `Algebra.FormallySmooth.iff_split_injection`
and `Algebra.smoothLocus`), which holds exactly when `J` is generated near the point by some `f_α`
whose Jacobian matrix has an invertible maximal minor ([Elkik] §0.2, printed p. 555, for a noetherian
base, by the same argument). As `A[1/p]` is smooth, `V(H + J) ⊆ V(p)`, so `p` lies in the radical of
`H + J`. (b) Lift the images of the `X_i` to `a ∈ V^m`. Then `J(a) ⊆ pⁿV`, and evaluating (a) at
`a` gives `p^h ∈ H(a) + pⁿV`. As `pV` lies in the Jacobson radical of the henselian pair and
`n > h`, `p^h = η + pⁿv` with `η ∈ H(a)` makes `η = p^h(1 − p^(n−h)v)` a unit multiple of `p^h`,
so `p^h ∈ H(a)`. The Elkik ideal of the family `f_1, …, f_q` in `V[X_1, …, X_m]` contains the image
of `H` (its colon ideals can only grow under base change), so in `V[X]` the element `p^h` lies in
that ideal plus `(X_i − a_i)`, and every `f_j` lies in `(X_i − a_i) + pⁿV[X]`. The approximate
solutions over henselian pairs of A1.0.4 (*henselian-approximate-solutions*, with `t = p` and
`I = V`) give `b ∈ V^m` with `J(b) = 0` and `b − a ∈ p^(n−h)V^m`; `X_i ↦ b_i` is the map sought.
*Needs:* A1.0.4 (*henselian-approximate-solutions*, the Elkik ideal); Mathlib `HenselianRing`,
`Algebra.FormallySmooth.iff_split_injection`, `Algebra.smoothLocus`, `Algebra.Smooth`.

**Checks.**

- `R = ℤ`, `A = ℤ[X]/(X² − 7)`, `J = (X² − 7)`: the Elkik ideal is `H = (2X)` (the term of the empty
  subfamily is `Ann(J) = 0`). For `p = 14`, `A[1/14]` is étale over `ℤ[1/14]` and
  `14 = X · 2X − 2(X² − 7)` lies in `H + J`, so `h = 1`. For `p = 2` the hypothesis fails at the
  prime `7`, where `X² − 7 ≡ X²`, and no power of `2` lies in `H + J`, whose reduction modulo `7` is
  `(X)`, a proper ideal of `𝔽_7[X]` not containing the unit `2`.
- For `p = 1` the hypothesis is that `A` is smooth over `R`; then `H + J` is the unit ideal and
  `h = 0`. A henselian pair `(V, V)` has `V = 0`, since `V` lies in its own Jacobson radical, so (b)
  is empty there: its content lies in the case of a nonunit `p`.
