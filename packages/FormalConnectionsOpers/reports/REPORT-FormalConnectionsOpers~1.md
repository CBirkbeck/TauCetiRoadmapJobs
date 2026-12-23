Triage (claude) of REPORT-FormalConnectionsOpers~1 at 5aa91f9
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/FormalConnectionsOpers/README.md`, Layer 6, §6.2
(F6.2), third result bullet (unchanged between the commit the reporter read and main):
"`[∇⁻¹(L) : L] ≤ 0` for every lattice `L`, with equality iff `L` is `∇`-stable up to the leading
term." The setting, from the prose of §6.2: `V` is a finite-dimensional vector space over `ℂ((t))`
with a connection `∇`, a lattice is a `ℂ`-subspace commensurable with an `O`-lattice, and
`[A : B] = dim A/(A ∩ B) − dim B/(A ∩ B)` is the relative dimension. The inequality is not in
dispute; only the equality clause is. The phrase "stable up to the leading term" is not defined
anywhere in the README; the two readings available are (a) `∇(L) ⊆ L`, and (b) `∇(L) ⊆ t⁻¹L`
(`∇` lowers the leading order by at most one, i.e. `L` is stable under `t∇`). No citation is
attached to the bullet, and `Suggested.lean` pins no statement for it.

**Checked by hand: the clause fails under both readings.** Take `V = k((t))`, `∇ = ∂ = d/dt`,
`f = Σ a_n tⁿ`, so `∂f = Σ n a_n tⁿ⁻¹`, and `L_m = tᵐ k[[t]]`. The condition `∂f ∈ L_m` is
`n a_n = 0` for all `n ≤ m`.

- `m ≥ 1`: `∂⁻¹(L_m) = k ⊕ tᵐ⁺¹k[[t]]`. Its intersection with `L_m` is `tᵐ⁺¹k[[t]]`, of
  codimension one in each, so `[∂⁻¹(L_m) : L_m] = 0`. But `∂(tᵐ) = m tᵐ⁻¹ ∉ L_m`, so `L_m` is
  not `∂`-stable: "only if" fails under reading (a).
- `m = 0`: `∂⁻¹(L_0) = k[[t]]`, relative dimension `0`.
- `m ≤ −1`: `∂⁻¹(L_m) = tᵐ⁺¹k[[t]]` (the coefficient `a_0` is unconstrained and `0 ≥ m + 1`),
  so `[∂⁻¹(L_m) : L_m] = −1`. Every `L_m` satisfies `∂(L_m) ⊆ t⁻¹L_m`, so "if" fails under
  reading (b).

A second counterexample to "if" under reading (b), with a regular singular connection:
`∇ = ∂ + a/t`, `a ∉ ℤ`, `L = k[[t]]`. Then `∇f ∈ L` iff `(n + a)a_n = 0` for `n ≤ 0`, so
`∇⁻¹(L) = t k[[t]]`, relative dimension `−1`, although `t∇(L) ⊆ L`.

These agree with the two examples in the reporter's account (`t k[[t]]` gives `0`, `t⁻¹k[[t]]`
gives `−1`), which I recomputed rather than took over.

**Checked by hand: what the correct criterion is.** Put `δ(L) = dim L/(L ∩ ∇V)` (finite, at most
`dim coker ∇`).

1. For lattices `L ⊆ L′` with `dim L′/L = d`, `∇` induces
   `∇⁻¹(L′)/∇⁻¹(L) ≅ (L′ ∩ ∇V)/(L ∩ ∇V)`, of dimension `d − δ(L′) + δ(L)`. Additivity of the
   relative dimension gives `[∇⁻¹L′ : L′] + δ(L′) = [∇⁻¹L : L] + δ(L)`. Any two lattices contain a
   common one, so `c(∇) := [∇⁻¹L : L] + δ(L)` does not depend on `L`. Hence
   `[∇⁻¹L : L] = c(∇) − δ(L)`: for a fixed connection the index is largest exactly on the
   lattices contained in `∇(V)`.
2. Trivial connection (`V = Kⁿ`, `∇ = ∂` on coordinates, equivalently `dim_k ker ∇ = n`):
   `L = (t k[[t]])ⁿ` gives `c(∇) = 0` by the `m ≥ 1` case above, so `[∇⁻¹L : L] = −δ(L)`, zero
   iff `L ⊆ ∇(V)` (the vectors with all residues zero).
3. Rank one, `∇ = ∂ + a`. If `ord a ≤ −2`, `∇` shifts the leading order by exactly `ord a` and is
   bijective, so `∇⁻¹(tᵐk[[t]]) = t^(m − ord a) k[[t]]` and `c(∇) = ord a ≤ −2` (this is the
   README's own check `∂ + t⁻²`, index `−2`). If `ord a ≥ −1`, a gauge change by a unit reduces
   to `a = a₋₁/t`; for `a₋₁ ∉ ℤ` the computation above gives `c(∇) = −1`; for `a₋₁ ∈ ℤ` the
   connection is trivial. So in rank one `c(∇) = 0` iff `ker ∇ ≠ 0`.
4. General rank, `c(∇) ≤ dim_k ker ∇ − dim V`: if `M` is an `O`-lattice with `t⁻¹M ⊆ ∇(M)`,
   then `∇⁻¹(t⁻¹M) ⊆ M + ker ∇`, `δ(t⁻¹M) = 0`, and
   `c(∇) = [∇⁻¹(t⁻¹M) : t⁻¹M] ≤ dim ker ∇ + [M : t⁻¹M] = dim ker ∇ − dim V`. I verified this
   deduction; the existence of such an `M` in every rank (solving the scalar equation of a cyclic
   vector coefficientwise at large order) I take from the merged Tau Ceti commit
   `07f8efb1ede0c9decd2c8563d5112ba10ecae313` (pull request 19488 there), whose message states
   the theorem `[∇⁻¹(L) : L] ≤ dim_k ker ∇ − dim V ≤ 0`, with equality to `0` iff
   `dim_k ker ∇ = dim V` and `L ⊆ ∇(V)`, for `k` of characteristic zero. That commit is newer
   than the pinned Tau Ceti (the pinned tree has no `LaurentSeries/Differential/LatticeIndex`
   file), so I read its statement in the commit message as data and did not elaborate it.
   Together with `dim_k ker ∇ ≤ dim V` (horizontal vectors independent over `k` are independent
   over `K`, since the constants of `k((t))` are `k`), items 1, 2 and 4 give the criterion.

So the inequality of the bullet is right, the equality clause is wrong under either reading of
its undefined phrase, and the correct equality case is: `∇` is trivial and `L ⊆ ∇(V)`. In
particular equality never occurs for a non-trivial connection, whatever `L` is, which no
stability condition on `L` alone can express.

## Correction

`TauCetiRoadmap/FormalConnectionsOpers/README.md`, Layer 6, §6.2 (F6.2), third result bullet.
Restate it (the item stays; only its equality clause changes):

- For every lattice `L`, `∇⁻¹(L)` is commensurable with `L` and
  `[∇⁻¹(L) : L] ≤ dim_ℂ ker ∇ − dim V ≤ 0`. The value `0` is attained iff `∇` has a basis of
  horizontal vectors (`dim_ℂ ker ∇ = dim V`) and `L ⊆ ∇(V)`. For a fixed `∇` the index equals
  a constant minus `dim L/(L ∩ ∇V)`, so it is weakly decreasing in `L` and maximal exactly on
  the lattices inside the image.

The prose sentence of §6.2 "Derive the lattice estimate: `∇⁻¹(L)` is commensurable with `L` and
its relative dimension is `≤ 0`" is correct and needs no change; it may gain the sharper bound
`dim ker ∇ − dim V`.

Suggested additions to the **Checks** of §6.2, which currently test only the inequality:

- `∇ = ∂` on `ℂ((t))`: `L = tᵐℂ[[t]]` has index `0` for `m ≥ 0` (for `m ≥ 1`,
  `∇⁻¹(L) = ℂ ⊕ tᵐ⁺¹ℂ[[t]]`, although `L` is not `∇`-stable) and index `−1` for `m ≤ −1`
  (`t⁻¹ ∈ L` is not a derivative).
- `∇ = ∂ + a/t`, `a ∉ ℤ`, `L = ℂ[[t]]`: `∇⁻¹(L) = tℂ[[t]]`, index `−1 = dim ker ∇ − dim V`,
  although `t∇` preserves `L`.

The existing check `∂ + t⁻²` (index `−2`) is consistent with the corrected bullet
(`dim ker ∇ − dim V = −1`, strict inequality). No other layer, `Suggested.lean` statement or
supplier contract depends on the equality clause: the phrase occurs only in this bullet.
