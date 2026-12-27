### 0.5 Embeddings into an algebraically closed complete field

Let `L/K` be a finite extension, `v` a locally compact place of `K`, and `Ω` an algebraically
closed field, complete for an absolute value `|·|`, with a continuous homomorphism
`ι : K_v → Ω`; regard `Ω` as an extension of `K` through `ι`. Let `c > 0` be the exponent with
`‖y‖_v = |ι(y)|^c` for `y ∈ K_v`; so `c = 1` when `|ι(·)|` is `‖·‖_v`, and `c = 2` when `K_v` is
`ℂ` and `|·|` restricts to its usual absolute value. Prove:

- Every `K`-embedding `τ : L → Ω` defines the absolute value `x ↦ |τ(x)|` of `L`, whose place `w`
  lies above `v`; say that `τ` *induces* `w`.
- For a place `w | v` of `L`, every `K`-embedding `τ : L → Ω` inducing `w` extends uniquely to a
  continuous `K_v`-embedding `L_w → Ω`, and every `K_v`-embedding `L_w → Ω` restricts to a
  `K`-embedding of `L` inducing `w`.
- `‖x‖_w = |τ(x)|^(c·n_w)` for every `K`-embedding `τ` inducing `w` and every `x ∈ L`, where
  `n_w = [L_w : K_v]`.
- When `L/K` is separable, the `K`-embeddings `L → Ω` inducing `w` number exactly `n_w`.

*Route.* The restriction of `|ι(·)|` to `K` is a representative of `v`: `ι` is continuous, so
`|ι(x)| < 1` whenever `‖x‖_v < 1`, and a continuous homomorphism from the nondiscrete field `K_v`
cannot land in a field with the trivial absolute value. The exponent `c` exists by §0.3. An
embedding `τ` inducing `w` is uniformly continuous for `w`, and `Ω` is complete, so `τ` extends to
`L_w`; the extension is `K_v`-linear because `K` is dense in `K_v` (§0.2). Conversely a
`K_v`-embedding of the finite extension `L_w` of `K_v` is continuous, `L_w` carrying its unique
topology of a finite-dimensional `K_v`-vector space (§0.4), and its restriction to `L` induces `w`.
The image of `L_w` is a finite extension of the complete field `ι(K_v)`, separable or not, on which
`|·|` is the unique extension of `|·|` on `ι(K_v)`, namely `|N_(L_w/K_v)(·)|^(1/n_w)`; so
`|τ(x)|^(c·n_w) = |ι(N_(L_w/K_v) x)|^c = ‖N_(L_w/K_v) x‖_v = ‖x‖_w` by §0.4. For the count alone,
when `L/K` is separable, `L_w` is generated over `K_v` by `L`, so it is finite separable of degree
`n_w` over `K_v`, and it has `n_w` embeddings over `K_v` into the algebraically closed `Ω`; by the
second statement they correspond to the `K`-embeddings of `L` inducing `w`.

**Checks.**

- `L = ℚ(i)` over `ℚ`, `Ω = ℂ_p`. At `3`, inert, two embeddings induce the one place, with
  `n_w = 2`. At `5`, split, each of the two places is induced by one embedding, with `n_w = 1`.
  At `2`, two embeddings induce the one place, with `n_w = 2` and
  `‖1 + i‖_w = 1/2 = (2^(−1/2))²`. With `Ω = ℂ`, `ℚ_v = ℝ` at the real place and `c = 1`, the two embeddings
  `ℚ(i) → ℂ` induce the complex place, `n_w = 2`, and `‖x‖_w = |x|² = |τ(x)|²`.
- `L = K` and `w = v`: one `K`-embedding, `ι` restricted to `K`, and `n_w = 1`, so the count
  holds at its smallest value; this count is what the case tests, as the extension of the second
  statement is `ι` itself and the third statement reduces to the definition of `c`.
- `L = 𝔽_2(s)` with `s² = t` over `K = 𝔽_2(t)`, purely inseparable, at a monic irreducible `P`
  of degree `d`, with `Ω` the completion of an algebraic closure of `K_v` and `c = 1`. There is
  one place `w` above `P`, with `e = 2`, `f = 1` and `n_w = 2` (§0.4), but one `K`-embedding
  only, `s` going to the unique square root of `t`: the count needs separability. The other
  statements hold: `τ(P(s))² = P(t)`, so `|τ(P(s))|² = ‖P(t)‖_v = 2^(−d) = ‖P(s)‖_w`.

*Needs:* §§0.2–0.4.
