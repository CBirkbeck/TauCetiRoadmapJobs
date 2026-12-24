### 2.7 Tensor products of operator-valued weights, spatial derivatives and inverse weights

Let `N_i ⊆ M_i` (`i = 1, 2`) be unital inclusions of von Neumann algebras on Hilbert spaces `H_i`,
with no factor and no trace hypothesis. Prove the following three tensor laws, over
VonNeumannAlgebras V11's weights, extended positive cones, operator-valued weights and spatial
derivatives and the inverse weight of 2.5.

- Operator-valued weights: for normal faithful semifinite operator-valued weights
  `T_i : (M_i)₊ → (N̂_i)₊` there is a unique normal faithful semifinite operator-valued weight
  `T₁ ⊗ T₂` from `(M₁ ⊗̄ M₂)₊` to the extended positive part of `N₁ ⊗̄ N₂` with
  `(ψ₁ ⊗ ψ₂) ∘ (T₁ ⊗ T₂) = (ψ₁ ∘ T₁) ⊗ (ψ₂ ∘ T₂)` for all faithful normal semifinite weights `ψ_i`
  on `N_i`. It takes `a ⊗ b` to `T₁(a) ⊗ T₂(b)`, and for faithful normal conditional expectations
  `E_i` it is the conditional expectation `E₁ ⊗ E₂`. Route: Haagerup's theorem of 2.5 for the
  weights `(ψ₁ ∘ T₁) ⊗ (ψ₂ ∘ T₂)` on `M₁ ⊗̄ M₂` and `ψ₁ ⊗ ψ₂` on `N₁ ⊗̄ N₂`, whose modular groups
  agree on `N₁ ⊗̄ N₂` by `σ_t^(φ⊗ψ) = σ_t^φ ⊗ σ_t^ψ` (VonNeumannAlgebras §11.2); uniqueness and
  the independence of the `ψ_i` from the uniqueness in Haagerup's theorem.
- Spatial derivatives: for faithful normal semifinite weights `φ_i` on `M_i` and `ψ_i′` on `M_i′`,
  `d(φ₁ ⊗ φ₂)/d(ψ₁′ ⊗ ψ₂′) = dφ₁/dψ₁′ ⊗ dφ₂/dψ₂′` on `H₁ ⊗ H₂`, the commutant of `M₁ ⊗̄ M₂` being
  `M₁′ ⊗̄ M₂′` (VonNeumannAlgebras §11.3). Route: the closed forms that define the two sides in
  VonNeumannAlgebras §11.4 agree on the algebraic tensor product of the bounded vectors, which is a
  form core of both.
- Inverse weights: for faithful normal conditional expectations `E_i : M_i → N_i`,
  `(E₁ ⊗ E₂)⁻¹ = E₁⁻¹ ⊗ E₂⁻¹` as operator-valued weights from `(N₁′ ⊗̄ N₂′)₊` to the extended
  positive part of `M₁′ ⊗̄ M₂′`. Route: by the first two laws the right side satisfies the
  relation `d(ψ′ ∘ E⁻¹)/dφ = dψ′/d(φ ∘ E)` of 2.5 for the product weights `φ = φ₁ ⊗ φ₂` and
  `ψ′ = ψ₁′ ⊗ ψ₂′`, and 2.5's construction determines the inverse weight from one such pair. For
  factors `M_i`, `N_i` this gives `Ind(E₁ ⊗ E₂) = Ind(E₁) Ind(E₂)`.

**Checks.**

- For `ℂ ⊂ M_m(ℂ)` and `ℂ ⊂ M_n(ℂ)` with `E_i = Tr(h_i·)`, `E₁ ⊗ E₂ = Tr((h₁ ⊗ h₂)·)` on
  `M_mn(ℂ)`, and its inverse weight `Tr((h₁ ⊗ h₂)⁻¹·)` (2.5, Checks) is `E₁⁻¹ ⊗ E₂⁻¹`, with value
  `Tr(h₁⁻¹)Tr(h₂⁻¹)` at `1`. At `h₁ = diag(1/5, 4/5)` and `h₂ = diag(1/2, 1/2)` this is
  `(25/4)·4 = 25`, where a sum of the two indices would give `41/4`.
- For `N ⊗ 1 ⊂ N ⊗ M_n(ℂ)`, `E = id ⊗ tr` with the normalised trace `tr` is the tensor product of
  `id : N → N`, of inverse weight `id` and index `1`, and `tr`, of index `n²`, so `Ind(E) = n²`.

*Needs:* 2.5; VonNeumannAlgebras §§11.2–11.4.
