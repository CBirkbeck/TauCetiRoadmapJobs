### 4.5 Monotone minimizers

Let `L` be a lattice, `Θ` a preordered set, `K` an ordered cancellative commutative monoid and
`f : L × Θ → K` with `f (a ⊓ b, θ) + f (a ⊔ b, θ') ≤ f (a, θ) + f (b, θ')` for all `a, b ∈ L` and
`θ ≤ θ'`. If `a` minimizes `f (·, θ)`, `b` minimizes `f (·, θ')` and `θ ≤ θ'`, then `a ⊓ b`
minimizes `f (·, θ)` and `a ⊔ b` minimizes `f (·, θ')`; if moreover `a` is the only minimizer of
`f (·, θ)`, then `a ≤ b`. For a one-point `Θ` the hypothesis says that `f` is submodular, and the
first claim is the closure of the minimizers over all of `L` under `⊔` and `⊓` of §4.1
(`TauCeti.IsSubmodular.isSublattice_minimizers`). For `f (a, θ) = θ · μ(a) − w(a)` with `K` a
linearly ordered commutative ring, `w` supermodular, `μ` modular and monotone and `Θ` the scalars
ordered downwards, the hypothesis holds: the left side minus the right side is
`(θ' − θ)(μ(a ⊔ b) − μ(b))` minus the supermodularity defect of `w`, and `θ' ≤ θ` as scalars.

Route. For `θ ≤ θ'` put `F (x, 0) = f (x, θ)` and `F (x, 1) = f (x, θ')` on the lattice
`L × {0 < 1}`. The hypothesis at `(θ, θ)`, at `(θ', θ')` and at `(θ, θ')`, the last also with `a`
and `b` exchanged, says that `F` is submodular (`TauCeti.IsSubmodular`). Apply
`TauCeti.IsSubmodular.isMinOn_sup_inf` to the sets `s = L × {0}` and `t = L × {1}` and to the
minimizers `(a, 0)` on `s` and `(b, 1)` on `t`, whose meet `(a ⊓ b, 0)` lies in `s` and whose join
`(a ⊔ b, 1)` lies in `t`: this gives the first claim. If `a` is the only minimizer of `f (·, θ)`,
then `a ⊓ b = a`, that is `a ≤ b`.

The target of this section: the statement above, with its uniqueness clause.

*Needs:* §4.1; Tau Ceti `TauCeti.IsSubmodular`, `TauCeti.IsSubmodular.isMinOn_sup_inf`.

**Checks.**
- On `L = Θ = {0 < 1}` with `f (x, θ) = (x − θ)²` in the integers, the hypothesis holds (at
  `(a, b) = (1, 0)`, `θ = 0`, `θ' = 1` it reads `f (0, 0) + f (1, 1) = 0 ≤ 2 = f (1, 0) + f (0, 1)`),
  the only minimizers are `0` at `θ = 0` and `1` at `θ = 1`, and `0 ≤ 1`.
- For `f (x, θ) = −(x − θ)²` the hypothesis fails at the same point (`0 > −2`), and so does the
  conclusion: the only minimizers are `1` at `θ = 0` and `0` at `θ = 1`.
- Uniqueness is needed for the order: on `L = {0 < 1}` with `f (x, θ) = 0`, every element
  minimizes at every `θ`, and `a = 1`, `b = 0` minimize while `1 ≰ 0`; the meet `0` and the join `1`
  still minimize, as the first claim says.
