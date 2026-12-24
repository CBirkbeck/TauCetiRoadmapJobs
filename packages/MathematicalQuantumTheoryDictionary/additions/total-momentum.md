### 8.5 Total momentum of a particle coupled to a bosonic field

For `d ≥ 1` let `P = (P_1, …, P_d)` be the momentum of §8.1 on `L²(ℝ^d)` and `F = P₊F(L²(ℝ^d))` the symmetric Fock space of §6.3, with vacuum `Ω`. Define the *field momentum* `P_f = (dΓ(P_1), …, dΓ(P_d))`, `d` strongly commuting self-adjoint operators on `F` (UnboundedOperators §2.3), and on `L²(ℝ^d) ⊗ F ≅ L²(ℝ^d; F)` (§6.1) the *total momentum* `P_tot,j`, the closure of `P_j ⊗ 1 + 1 ⊗ dΓ(P_j)` on the algebraic tensor product of the Schwartz core and the finite-particle vectors; prove that `P_tot,1, …, P_tot,d` strongly commute and generate the *joint translations* `e^(ia·P_tot) = e^(ia·P) ⊗ Γ(e^(ia·P))`, `a ∈ ℝ^d`, using `Γ(exp(itA)) = exp(it dΓ(A))` of §6.3. Define the *Lee–Low–Pines unitary* `Π = (F_1 ⊗ 1)e^(ix·P_f)` on `L²(ℝ^d; F)`, where `e^(ix·P_f)` is the decomposable unitary `(e^(ix·P_f)Ψ)(x) = Γ(e^(ix·P))Ψ(x)` and `F_1` is the unitary Fourier transform of §8.1, and prove that `ΠP_tot,jΠ⁻¹` is multiplication by `p_j` on `L²(ℝ^d_p; F)`: on the core, conjugation by `e^(ix·P_f)` takes `−i∇_x` to `−i∇_x − P_f` and fixes `P_f`, so it takes `P_tot` to `−i∇_x`, which `F_1` takes to `p`. Prove that a bounded operator `B` on `L²(ℝ^d; F)` commuting with every joint translation is carried by `Π` into `L^∞(ℝ^d) ⊗̄ B(F)`, the decomposable operators `p ↦ B(p)`: `ΠBΠ⁻¹` commutes with the character multipliers `e^(ia·p) ⊗ 1`, hence, by the argument of §8.3 run with `F`-valued functions, with every `M_φ ⊗ 1`, `φ ∈ L^∞(ℝ^d)`, and the commutant of `L^∞(ℝ^d) ⊗ 1` is `L^∞(ℝ^d) ⊗̄ B(F)` by the commutation theorem, `L^∞(ℝ^d)` being maximal abelian.

- The field momentum `P_f = dΓ(P)` and the total momentum `P_tot` as the generator of the joint translations.
- The Lee–Low–Pines unitary, which takes the total momentum to multiplication by `p`.
- Bounded operators commuting with the joint translations are decomposable over the total momentum.

*Needs:* §§6.1, 6.3, 8.1 and 8.3; UnboundedOperators §§2.3 and 2.5; VonNeumannAlgebras Layer 2 and VonNeumannAlgebras §11.3.

**Checks.**

- On the `n`-particle sector `P_f` acts as `Σ_(k=1)^n P^(k)`, the momentum in the `k`-th variable; so `P_fΩ = 0`, `P_f` is `P` on the one-particle sector, and `P_f` commutes with `N`.
- With `e^(ia·P)ψ = ψ(· + a)`, the joint translation of a product `ψ ⊗ Ω` is `ψ(· + a) ⊗ Ω`, and that of `ψ ⊗ g`, `g` a one-particle vector, is `ψ(· + a) ⊗ g(· + a)`: particle and field move together, while `e^(ia·P) ⊗ 1` moves the particle alone.
- The sign in `Π` matters: conjugation by `e^(−ix·P_f)` instead takes `−i∇_x` to `−i∇_x + P_f` and so `P_tot` to `−i∇_x + 2P_f`, which `F_1 ⊗ 1` takes to `p + 2P_f`, not to multiplication by `p`.
