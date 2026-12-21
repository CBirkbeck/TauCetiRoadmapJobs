### 2.28 Divisor sequences and Euler characteristics along nilpotent ideals

Tau Ceti has the sequence `0 → J ⊗ O_{V(I)} → O_{V(IJ)} → O_{V(J)} → 0`
(`AlgebraicGeometry.Scheme.IdealSheafData.shortExact_mulSequence`) and the additivity of Euler
characteristics on `V(IJ)` for vector bundles on `X` when `J` is the ideal of an effective Cartier
divisor (`TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.eulerCharBelow_pullback_subschemeι_mul`).
Prove:

- *thickDivisor_filtration*: let `D` be an effective Cartier divisor on `X`, with ideal `O(−D)`,
  and `nD` the closed subscheme with ideal `O(−nD)`. For a vector bundle `M` on `X` the sequence
  `0 → M(−nD) → M → M|_{nD} → 0` is exact. For a vector bundle `M` on `(a + b)D`, restricted from
  `X` or not, the sequence `0 → M|_{bD} ⊗ O(−aD) → M → M|_{aD} → 0` is exact. So a vector bundle
  `M` on `nD` is filtered with graded pieces `M|_D ⊗ O(−jD)`, `0 ≤ j < n`, and when `nD` is proper
  over a field, `χ(M) = Σ_{j<n} χ(D, M|_D ⊗ O(−jD))`.
- *eulerChar_nilpotentIdeal*: let `X` be proper over a field, `Z ⊆ X` a closed subscheme whose ideal
  `I` is nilpotent, and `M` a vector bundle on `X`. Then
  `χ(X, M) = Σ_{k≥0} χ(Z, M|_Z ⊗ I^k/I^{k+1})`; in particular `χ(X, M)` depends only on `M|_Z`,
  given `X` and `Z`.

Route: locally `O(−D) = (s)` with `s` a nonzerodivisor, and multiplication by `s^a` identifies
`O/s^b` with `s^aO/s^{a+b}O`. Filter `M` by `I^kM`; as `M` is locally free its graded pieces are
`M|_Z ⊗ I^k/I^{k+1}`. Cohomology is finite-dimensional and vanishes above the dimension (§§2.5 and
2.6), and Euler characteristics are additive on short exact sequences.

*Needs:* §§2.5 and 2.6; Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.shortExact_mulSequence`,
`TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.eulerCharBelow_pullback_subschemeι_mul`.

**Checks.**
- On `ℙ²` with `D` a line, `χ(O_{2D}) = χ(O_D) + χ(O_D(−1)) = 1 + 0 = 1`, as the sequence
  `0 → O(−2) → O → O_{2D} → 0` confirms (`1 − 0`). With the twist `O(+jD)`, the plausible sign
  error, one would get `1 + 2 = 3`.
- For the dual numbers `X = Spec k[ε]/(ε²)` with `Z = Spec k` and `M = O`, the graded pieces are
  `k` and `(ε) ≅ k`, and `χ(X, O) = 2 = 1 + 1`.
