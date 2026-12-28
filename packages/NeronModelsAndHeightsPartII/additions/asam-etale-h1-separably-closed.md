### A4.15 First étale cohomology over a separably closed field

Prove the comparison of first étale cohomology with the dual Tate module over a separably closed
field, with its equivariance. Let `Ω` be a separably closed field, `A` an abelian variety over `Ω` of
dimension `g` and `ℓ` a prime invertible in `Ω`, and put `H¹_et(A, ℚ_ℓ) = ℚ_ℓ ⊗ lim_r H¹_et(A, ℤ/ℓ^r)`.
(1) There is an isomorphism `H¹_et(A, ℚ_ℓ) ≅ Hom_{ℚ_ℓ}(V_ℓ A, ℚ_ℓ)`, the limit of the torsor
isomorphisms `Hom(A[ℓ^r](Ω), ℤ/ℓ^r) ≅ H¹_et(A, ℤ/ℓ^r)` of A4.4 (2). (2) For a polarization `λ` of `A`,
the dual and polarized pairings of A4.1 give `Hom_{ℚ_ℓ}(V_ℓ A, ℚ_ℓ) ≅ V_ℓ A(−1)`. (3) Let `Ω₀ ⊆ Ω` be a
subfield over which `A` (and, for (2), `λ`) is defined, `A = A₀ ×_(Ω₀) Ω`. Both isomorphisms are
equivariant for every automorphism `σ` of `Ω` over `Ω₀`, acting on `H¹_et(A, ℚ_ℓ)` by pull-back along
`id_(A₀) × Spec σ`, on `V_ℓ A` through points (`σ_*`), on `Hom_{ℚ_ℓ}(V_ℓ A, ℚ_ℓ)` by `χ ↦ χ ∘ σ_*⁻¹`, and
on `ℚ_ℓ(−1)` through the roots of unity of `Ω`. A4.4 (2)
states (1) over an algebraically closed field without the action.

Route. For an algebraic closure `Ω̄` of `Ω`, `Spec Ω̄ → Spec Ω` and its base change `A_(Ω̄) → A` are
universal homeomorphisms, so they induce isomorphisms on étale cohomology with finite coefficients
(EtaleCohomologyFoundations §F.0.4); the group `A[ℓ^r]` is finite étale, so `A[ℓ^r](Ω) = A[ℓ^r](Ω̄)`.
This reduces (1) to A4.4 (2). The torsor `[ℓ^r] : A → A` is defined over `Ω₀`, so pull-back along
`id × Spec σ` carries it to itself and its push-out along `χ : A[ℓ^r](Ω) → ℤ/ℓ^r` to the push-out along
`χ ∘ σ⁻¹`; this is the equivariance of (1), compatibly in `r`. The pairings of A4.1 are built from the
Weil pairings of A3.5 with values in `μ_(ℓ^r)`, which commute with `σ` when `λ` is defined over `Ω₀`; this
gives (2) and its equivariance.
*Needs:* A3.5, A4.1, A4.4; EtaleCohomologyFoundations §F.0.4.

**Checks.**

- For an elliptic curve over `𝔽̄_q` with `Ω₀ = 𝔽_q` and `σ` geometric Frobenius, `σ` acts on `V_ℓ E` with
  eigenvalues `α⁻¹`, `ᾱ⁻¹` and on `V_ℓ E(−1)` with eigenvalues `qα⁻¹ = ᾱ` and `α`, the eigenvalues of
  geometric Frobenius on `H¹`; without the twist they would be `α⁻¹`, `ᾱ⁻¹`, of absolute value `q^(−1/2)`.
- For `Ω = 𝔽_p(t)^sep`, which is separably closed and not algebraically closed, `A[ℓ^r](Ω)` already has
  `ℓ^(2gr)` points, as over `Ω̄`.
- The zero-dimensional abelian variety has `H¹ = 0 = Hom(V_ℓ A, ℚ_ℓ)`.
