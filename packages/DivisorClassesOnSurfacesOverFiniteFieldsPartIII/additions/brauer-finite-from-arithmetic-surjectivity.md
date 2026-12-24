### 7.28 Finite ℓ-primary Brauer groups from arithmetic surjectivity

Let `Y` be proper over a finite field `k` and `ℓ ≠ char k` a prime. Prove: if
`ℚ_ℓ ⊗ Pic Y → ℚ_ℓ ⊗ lim_n H²(Y, μ_(ℓⁿ))` is onto (the cohomology of `Y` itself, not of its base change
to an algebraic closure), then `lim_n H²(Y, μ_(ℓⁿ))` is the `ℤ_ℓ`-span of the Chern classes of line
bundles, `T_ℓ H²(Y, 𝔾_m) = 0` and `H²(Y, 𝔾_m)[ℓ^∞]` is finite. Route: the Kummer sequences give
`0 → Pic Y/ℓⁿ → H²(Y, μ_(ℓⁿ)) → H²(Y, 𝔾_m)[ℓⁿ] → 0` (SchemeAndStackFoundations §2.11); the transition
maps of the first system are onto, so the limit `M` of the middle groups modulo `N = lim_n Pic Y/ℓⁿ` is
`T_ℓ H²(Y, 𝔾_m)`, which is torsion-free; `N` contains the image of `Pic Y`, so rational surjectivity
makes `M/N` torsion, hence zero. The middle groups are finite (Hochschild–Serre,
SchemeAndStackFoundations §2.15, with EtaleCohomologyFoundations §F.3 for the groups of the base change
to an algebraic closure and `Ẑ` of cohomological dimension one), so `M` is a finitely generated
`ℤ_ℓ`-module (`M/ℓM` embeds in `H²(Y, μ_ℓ)`); the `ℤ_ℓ`-span of the image of `Pic Y` is closed in `M`
and that image is dense in `N`, so the span is `N = M`. `H²(Y, 𝔾_m)[ℓ]` is a quotient of the finite
`H²(Y, μ_ℓ)`, so `H²(Y, 𝔾_m)[ℓ^∞] ≅ (ℚ_ℓ/ℤ_ℓ)^r ⊕ (finite)` with Tate module `ℤ_ℓ^r`, and `r = 0`.

*Needs:* SchemeAndStackFoundations §§2.11 and 2.15; EtaleCohomologyFoundations §F.3.

**Checks.**

- For `Y = Spec k` both sides of the hypothesis are `0`, and the conclusion is `Br(k) = 0`.
- For `Y = ℙ¹_k`, `lim_n H²(Y, μ_(ℓⁿ)) = ℤ_ℓ·c₁(O(1))` and `Br(ℙ¹_k) = 0`.
- The hypothesis concerns `Y` itself: for `Y = E × E` with `E` an ordinary elliptic curve over `k` with
  Frobenius eigenvalues `α, ᾱ`, `H²(Y_k̄, ℚ_ℓ(1))` has dimension `6` while `ρ(Y_k̄) = 4`, so line bundles
  do not span the cohomology of the base change; but the Frobenius eigenvalues on it other than `1` are
  `α²/q` and `ᾱ²/q`, so `ℚ_ℓ ⊗ lim_n H²(Y, μ_(ℓⁿ))` has dimension `4`, and the hypothesis asks only that
  line bundles on `Y` span that.
