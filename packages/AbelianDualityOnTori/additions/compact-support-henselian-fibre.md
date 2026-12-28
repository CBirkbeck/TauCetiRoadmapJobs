### F.9 Compact support on a curve as a fibre over the henselian local fields

**Compact support through the henselian local fields.** Let `k` be a field, `X` a proper
`k`-scheme, `x_1, …, x_r` closed points of `X` whose local rings are discrete valuation rings,
`Z = {x_1, …, x_r}` with its reduced structure, `j : U → X` the open complement of `Z` and `F` an
abelian sheaf on `U_ét` with torsion stalks. Let `K^h_i` be the fraction field of the henselisation of
`O_(X,x_i)` and `η_i : Spec K^h_i → U` the induced morphism. Prove that `RΓc(U, F)` of §F.2.5, for the
separated finite-type `U → Spec k`, is, naturally in `F`, the fibre of the restriction map
`RΓ(U, F) → ⊕_i RΓ(Spec K^h_i, η_i^*F)`; hence the long exact sequence
`⋯ → Hⁱc(U, F) → Hⁱ(U, F) → ⊕_i Hⁱ(Spec K^h_i, η_i^*F) → Hⁱ⁺¹c(U, F) → ⋯`. (Milne, *Arithmetic
Duality Theorems*, II, Proposition 2.3 (d) and Lemma 2.4, pp. 166–167, where `k` is finite and this
fibre is the definition of compact support.)

*Proof sketch.* `RΓc(U, F) = RΓ(X, j_!F)`, computed through the compactification `X` (§F.2.5,
lowerShriekIso). The localization triangle `j_!j^*K → K → i_*i^*K` of §0.7 for `K = Rj_*F`, with
`j^*Rj_*F = F`, identifies `RΓ(X, j_!F)` with the fibre of `RΓ(U, F) → RΓ(Z, i^*Rj_*F)`, using
`RΓ(X, i_*−) = RΓ(Z, −)` for the finite morphism `i : Z → X` (SchemeAndStackFoundations §2.11,
`finite_pushforward_exact`). `Rj_*F` is bounded below with torsion cohomology sheaves, so Gabber's
theorem for the henselian pairs `(O^h_(X,x_i), m_i)` (SchemeAndStackFoundations §2.15,
`gabber_affine_proper_base_change`), applied to each cohomology sheaf and assembled by the
hypercohomology spectral sequence, gives `RΓ(x_i, i^*Rj_*F) = RΓ(Spec O^h_(X,x_i), Rj_*F)`; and this
is `RΓ(Spec K^h_i, η_i^*F)` by SchemeAndStackFoundations §2.15 (`etale_cohomology_limits`), the part
of `Spec O^h_(X,x_i)` over `U` being `Spec K^h_i` because the local ring is a discrete valuation ring.
Each step is natural in `F`. *Needs:* §§0.7 and F.2.5; SchemeAndStackFoundations §§2.11 and 2.15.

**Checks.**

- For `r = 0`, `U = X` is proper, the sum is empty, and the statement is the forget-supports
  equivalence of §F.2.5 on a proper scheme.
- For `X = ℙ¹_k`, one rational point removed and `F = ℤ/ℓ` with `ℓ` invertible in `k`, degree `0` gives
  the kernel of the identity of `ℤ/ℓ`, so `H⁰c(𝔸¹, ℤ/ℓ) = 0`, as the Checks of §F.2.5 record.
- For `X = ℙ¹_k` with `k` separably closed, `U = 𝔸¹` and `F = ℤ/ℓ` with `ℓ` invertible in `k`:
  `H¹(𝔸¹, ℤ/ℓ) = H²(𝔸¹, ℤ/ℓ) = 0` and `H¹(Spec K^h_∞, ℤ/ℓ) ≅ ℤ/ℓ` (tame inertia), so the sequence
  gives `H²c(𝔸¹, ℤ/ℓ) ≅ ℤ/ℓ`, the order Poincaré duality asks for. With the function field `k(T)` in
  place of `K^h_∞` the third term would be the infinite group of Kummer classes of all `T − a`.
