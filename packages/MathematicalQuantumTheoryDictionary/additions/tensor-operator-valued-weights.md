### 2.7 Tensor products of operator-valued weights, spatial derivatives and inverse weights

Let `N_i ⊆ M_i` (`i = 1, 2`) be unital inclusions of von Neumann algebras on Hilbert spaces `H_i`,
with no factor and no trace hypothesis. Prove first the converse of Haagerup's theorem of 2.5, for
composite weights, and then the following three tensor laws, over VonNeumannAlgebras V11's weights,
extended positive cones, operator-valued weights, spatial derivatives and Connes cocycles and the
inverse weight of 2.5.

- Composite weights: for a unital inclusion `N ⊆ M`, a normal faithful semifinite operator-valued
  weight `T : M₊ → N̂₊` and faithful normal semifinite weights `ψ, ψ′` on `N`, the weight `ψ ∘ T` on
  `M` is faithful, normal and semifinite, `σ_t^(ψ∘T)(y) = σ_t^ψ(y)` for `y ∈ N` and real `t`, and
  `(D(ψ′ ∘ T) : D(ψ ∘ T))_t = (Dψ′ : Dψ)_t` (Haagerup's theorem on composite weights: Hiai,
  Proposition 8.6 and Theorem 8.7, p. 71). Route: both identities are the agreement on `N` of the
  corners of the modular groups of the balanced weights of `ψ, ψ′` and of `ψ ∘ T, ψ′ ∘ T`
  (VonNeumannAlgebras §11.6); a corner group is determined by its analytic generator at `−i`,
  characterised by an exchange relation between the two weights (Hiai, Theorem 8.10), which the
  bimodularity of `T` carries from `N` to `M`, and groups on `N` and on `M` agree on `N` once the
  generator of the first is contained in that of the second (Hiai, Lemma 8.14). Prove also that a
  faithful normal semifinite weight is determined by its Connes cocycle with respect to a fixed one
  (Hiai, Proposition 9.6, p. 86): if `(Dφ₁ : Dφ)_t = (Dφ₂ : Dφ)_t` for all `t`, the chain rule of
  VonNeumannAlgebras §11.6 gives `(Dφ₁ : Dφ₂)_t = 1`, a one-parameter group, so the
  Pedersen–Takesaki theorem of VonNeumannAlgebras §11.7 gives `φ₁ = (φ₂)_h` with `h^(it) = 1` for
  all `t`, that is `h = 1`.
- Operator-valued weights: for normal faithful semifinite operator-valued weights
  `T_i : (M_i)₊ → (N̂_i)₊` there is a unique normal faithful semifinite operator-valued weight
  `T₁ ⊗ T₂` from `(M₁ ⊗̄ M₂)₊` to the extended positive part of `N₁ ⊗̄ N₂` with
  `(ψ₁ ⊗ ψ₂) ∘ (T₁ ⊗ T₂) = (ψ₁ ∘ T₁) ⊗ (ψ₂ ∘ T₂)` for all faithful normal semifinite weights `ψ_i`
  on `N_i`. It takes `a ⊗ b` to `T₁(a) ⊗ T₂(b)`, and for faithful normal conditional expectations
  `E_i` it is the conditional expectation `E₁ ⊗ E₂`. Route: fix `ψ₁, ψ₂`. By the composite weights
  above, `σ_t^(ψ_i∘T_i)` restricts to `σ_t^(ψ_i)` on `N_i`, so by `σ_t^(φ⊗ψ) = σ_t^φ ⊗ σ_t^ψ`
  (VonNeumannAlgebras §11.2) the modular group of `(ψ₁ ∘ T₁) ⊗ (ψ₂ ∘ T₂)` restricts on `N₁ ⊗̄ N₂`
  to that of `ψ₁ ⊗ ψ₂`, and Haagerup's theorem of 2.5 gives a unique `F` with
  `(ψ₁ ∘ T₁) ⊗ (ψ₂ ∘ T₂) = (ψ₁ ⊗ ψ₂) ∘ F`. For other weights `ψ_i′` on `N_i`, the cocycle law of
  composite weights, for `F` and for each `T_i`, and the tensor law of Connes cocycles
  `(D(φ₁′ ⊗ φ₂′) : D(φ₁ ⊗ φ₂))_t = (Dφ₁′ : Dφ₁)_t ⊗ (Dφ₂′ : Dφ₂)_t`, which the spatial ratio
  theorem of VonNeumannAlgebras §11.6 gives from the second law below, show that
  `(ψ₁′ ⊗ ψ₂′) ∘ F` and `(ψ₁′ ∘ T₁) ⊗ (ψ₂′ ∘ T₂)` have the same cocycle with respect to
  `(ψ₁ ∘ T₁) ⊗ (ψ₂ ∘ T₂)`; so they are equal, and `T₁ ⊗ T₂ = F` does not depend on the `ψ_i`.
- Spatial derivatives: for faithful normal semifinite weights `φ_i` on `M_i` and `ψ_i′` on `M_i′`,
  `d(φ₁ ⊗ φ₂)/d(ψ₁′ ⊗ ψ₂′) = dφ₁/dψ₁′ ⊗ dφ₂/dψ₂′` on `H₁ ⊗ H₂`, the commutant of `M₁ ⊗̄ M₂` being
  `M₁′ ⊗̄ M₂′` (VonNeumannAlgebras §11.3). Route: the closed forms that define the two sides in
  VonNeumannAlgebras §11.4 agree on the algebraic tensor product of the bounded vectors, which is a
  form core of both.
- Inverse weights: for faithful normal conditional expectations `E_i : M_i → N_i`,
  `(E₁ ⊗ E₂)⁻¹ = E₁⁻¹ ⊗ E₂⁻¹` as operator-valued weights from `(N₁′ ⊗̄ N₂′)₊` to the extended
  positive part of `M₁′ ⊗̄ M₂′`. Route: put `E = E₁ ⊗ E₂`, `φ = φ₁ ⊗ φ₂` and `ψ′ = ψ₁′ ⊗ ψ₂′`. The
  first law, for the `E_i` and for the operator-valued weights `E_i⁻¹` of the inclusions
  `M_i′ ⊆ N_i′`, and the second law applied twice, show that `T = E₁⁻¹ ⊗ E₂⁻¹` satisfies the
  relation `d(ψ′ ∘ T)/dφ = dψ′/d(φ ∘ E)` of 2.5. So `ψ′ ∘ T` and `ψ′ ∘ E⁻¹` have the same spatial
  derivative with respect to `φ`, hence the trivial Connes cocycle by the spatial ratio theorem of
  VonNeumannAlgebras §11.6, hence are equal, a weight being determined by its cocycle; the
  uniqueness in Haagerup's theorem of 2.5, for the weights `ψ′ ∘ E⁻¹` on `N₁′ ⊗̄ N₂′` and `ψ′` on
  `M₁′ ⊗̄ M₂′`, whose modular condition the composite weights give, yields `T = E⁻¹`. For factors
  `M_i`, `N_i` this gives `Ind(E₁ ⊗ E₂) = Ind(E₁) Ind(E₂)`.

**Checks.**

- For the diagonal algebra `D₂ ⊂ M₂(ℂ)`, `T = E` the diagonal expectation and `ψ = Tr(k·)`,
  `ψ′ = Tr(k′·)` with `k`, `k′` positive invertible diagonal: `ψ ∘ E = Tr(k·)`, whose modular group
  `Ad(k^(it))` fixes `D₂` pointwise, as `σ^ψ` does on the abelian `D₂`, and both cocycles are
  `k′^(it)k^(−it)`. The weight `Tr(h·)` with `h = [[1/2, 1/6], [1/6, 1/2]]` of 2.5, Checks, whose
  modular group moves `D₂`, is therefore `ψ ∘ T` for no faithful normal semifinite weight `ψ` on
  `D₂` and no normal faithful semifinite operator-valued weight `T` onto `D₂`.
- For `ℂ ⊂ M_m(ℂ)` and `ℂ ⊂ M_n(ℂ)` with `E_i = Tr(h_i·)`, `E₁ ⊗ E₂ = Tr((h₁ ⊗ h₂)·)` on
  `M_mn(ℂ)`, and its inverse weight `Tr((h₁ ⊗ h₂)⁻¹·)` (2.5, Checks) is `E₁⁻¹ ⊗ E₂⁻¹`, with value
  `Tr(h₁⁻¹)Tr(h₂⁻¹)` at `1`. At `h₁ = diag(1/5, 4/5)` and `h₂ = diag(1/2, 1/2)` this is
  `(25/4)·4 = 25`, where a sum of the two indices would give `41/4`.
- For `N ⊗ 1 ⊂ N ⊗ M_n(ℂ)`, `E = id ⊗ tr` with the normalised trace `tr` is the tensor product of
  `id : N → N`, of inverse weight `id` and index `1`, and `tr`, of index `n²`, so `Ind(E) = n²`.

*Needs:* 2.5; VonNeumannAlgebras §§11.2–11.4, 11.6 and 11.7.
