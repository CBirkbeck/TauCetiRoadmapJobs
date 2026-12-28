### 6.16 Points of the special fibre of a Néron model over a finite residue field

Let `R` be a discrete valuation ring with finite residue field `k` of cardinality `q` and fraction
field `K`, `A` an abelian variety over `K` with Néron model `N`, `N⁰` its identity component (2.1) and
`Φ_A = π₀(N_k/k)` its component group (2.2). Prove that the map `N_k(k) → Φ_A(k)` is onto, so that
`#N_k(k) = #Φ_A(k)·#N⁰_k(k)`, and that `#Φ_A(k)` is the number of connected components of `N_k ⊗_k k̄`
that `Gal(k̄/k)` maps to themselves. For `R` complete this is the count of `k`-points of the special
fibre behind the local volume `#N_k(k)/q^(dim A)`; 6.8 is the elliptic case of the second statement.

Route. `0 → N⁰_k → N_k → Φ_A → 0` is exact over `k`, with `N⁰_k` smooth and connected and `Φ_A` finite
étale (2.1, 2.2). The fibre of `N_k → Φ_A` over a `k`-point of `Φ_A` is an `N⁰_k`-torsor over `k`,
trivial because `H¹(k, N⁰_k) = 1` by Lang's theorem (ReductiveGroupsPartII §RG2.3.7 (b) and (c)); so
`N_k(k) → Φ_A(k)` is onto with kernel `N⁰_k(k)`. As `Φ_A` is finite étale over the finite field `k`,
`Φ_A(k)` is the set of `Gal(k̄/k)`-fixed points of `Φ_A(k̄)`, and `Φ_A(k̄)` is the set of connected
components of `N_k ⊗_k k̄` (2.2).
*Needs:* 2.1, 2.2; ReductiveGroupsPartII §RG2.3.7.

**Checks.**

- Split multiplicative reduction of type `Iₙ`: `N⁰_k = 𝔾_m`, `Φ_A(k) = ℤ/n`, and `#N_k(k) = n(q − 1)`.
- Nonsplit multiplicative reduction of type `Iₙ` with `n` odd: Frobenius acts on `Φ_A(k̄) = ℤ/n` by `−1`,
  only `0` is fixed, `#Φ_A(k) = 1`, and `#N_k(k) = #N⁰_k(k) = q + 1`, although `N_k ⊗_k k̄` has `n`
  components.
- Good reduction: `Φ_A = 0` and `#N_k(k) = #A_k(k)`.
