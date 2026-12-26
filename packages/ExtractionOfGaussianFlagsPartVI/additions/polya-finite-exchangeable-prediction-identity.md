### 1.6 A prediction identity for finitely exchangeable families

Let `μ` be a probability measure on `Ω`, `S` a measurable space and `X : ℕ → Ω → S` a process
whose first `n` draws `X 0, …, X (n−1)` are measurable and exchangeable, `ExchangeableAt μ X n`
in Tau Ceti's sense. Let `k < n`, let `ℐ` be the σ-algebra of the events
`{(X 0, …, X (n−1)) ∈ B}` with `B ⊆ (Fin n → S)` measurable and invariant under every
permutation of `Fin n` that fixes the coordinates below `k`, and let `h : S → ℝ` be measurable
with `h ∘ X k` integrable. Then every `h ∘ X i` with `i < n` is integrable, and
`E[h(X k) | ℐ] = (n − k)⁻¹ ∑_{k ≤ i < n} h(X i)` almost surely
(`exchangeableAt_condExp_ae_eq_blockMean`). Hence
`E[Z h(X k)] = E[Z h(X i)] = E[Z (n − k)⁻¹ ∑_{k ≤ j < n} h(X j)]` for `k ≤ i < n` and every
bounded `ℐ`-measurable `Z`; in particular `h(X k)` and this mean have the same conditional
expectation given `X 0, …, X (k−1)`, whose events lie in `ℐ` (take `B = D × S^{n−k}`): the next
draw is predicted, from the past, by the mean of the draws still to come.

(Proved here.) For `i < n` the transposition of `i` and `k` preserves the law of
`(X 0, …, X (n−1))`, so `X i` and `X k` have the same law and `h ∘ X i` is integrable. For
`k ≤ i < n` the transposition `τ` of `k` and `i` fixes the coordinates below `k`, so it fixes
every invariant `B`; with `F(x) = 1_B(x) h(x_k)` one has `F(x ∘ τ) = 1_B(x) h(x_i)`, and since
`x ↦ x ∘ τ` preserves the law of the family, `h(X k)` and `h(X i)` have the same integral over
every event of `ℐ`. Equivalently, the pairs `(X k, X)` and `(X i, X)`, with `Fin n → S` carrying
only its invariant measurable sets, have the same law, and `condExp_comp_ae_eq_of_pair_law_eq`
gives the equality of the two conditional expectations. Average over `k ≤ i < n`. The mean is a
measurable function of the family that is invariant under the permutations fixing the
coordinates below `k`, so it is `ℐ`-measurable, and it is integrable; so it is the conditional
expectation (`MeasureTheory.ae_eq_condExp_of_forall_setIntegral_eq`). The last two claims follow
by conditioning on `ℐ` and, for the past, by the tower property
(`MeasureTheory.condExp_condExp_of_le`).

*Needs:* 1.2 (for the urn of the Checks); Mathlib `MeasurableSpace.invariants`, `MeasureTheory.ae_eq_condExp_of_forall_setIntegral_eq`,
`MeasureTheory.condExp_condExp_of_le`; Tau Ceti `ExchangeableAt`,
`condExp_comp_ae_eq_of_pair_law_eq`. No separate source: derived from the exchangeability of the
draws.

**Checks.**

- Two fair signs: for `n = 2`, `k = 0`, `X 0` and `X 1` independent and uniform on `{1, −1}`
  and `h` the identity, on the invariant event `{X 0 ≠ X 1}` both `E[X 0; X 0 ≠ X 1]` and
  `E[(X 0 + X 1)/2; X 0 ≠ X 1]` are `(1 − 1)/4 = 0`, and on `{X 0 = X 1 = 1}` both are `1/4`.
- Exchangeability is needed: for the constant draws `X 0 = 1` and `X 1 = 0` in `ℝ`, `k = 0` and
  `h` the identity, every event of `ℐ` is `∅` or `Ω`, and `E[X 0 | ℐ] = 1 ≠ 1/2`.
- At `k = n − 1` every measurable `B` is invariant, `ℐ` is the σ-algebra of
  `(X 0, …, X (n−1))`, and the identity reads `E[h(X (n−1)) | ℐ] = h(X (n−1))`.
- For the draws of a two-colour urn with weights `1` and `2` (1.2), `n ≤ 4`, every `k < n` and
  `h` with values `−1` and `3` on the two colours, `E[h(X k); A] = E[(n − k)⁻¹ ∑_{k ≤ i < n}
  h(X i); A]` holds exactly on every event `A` of `ℐ`.
- At `k = 0` the mean `M` is `ℐ`-measurable, so conditioning on `M` alone gives
  `E[h(X 0) | M] = M`, the real case of Tau Ceti's
  `ExchangeableFamily.isRelativeCondExp_sampleMean` for the family `h(X 0), …, h(X (n−1))`.
