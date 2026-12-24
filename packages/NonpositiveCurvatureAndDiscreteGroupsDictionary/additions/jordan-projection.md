### 2.6 The Jordan decomposition and the Jordan projection

Let `G` be a connected Lie group with semisimple Lie algebra `𝔤₀`, `θ` a Cartan involution of
`𝔤₀`, `𝔞 ⊆ 𝔭` maximal abelian and `Σ⁺` a positive system, with closed chamber `𝔞̄⁺`
(Conventions), longest element `w₀` of `W(Σ)` and opposition involution `ι = −w₀`. Call `g ∈ G`
**elliptic** if `Ad(g)` is semisimple with all its complex eigenvalues of modulus `1`, and
**unipotent** if `g = lieExp N` with `ad N` nilpotent; hyperbolic elements are those of §2.4. Prove
the **Jordan decomposition**: every `g ∈ G` is in exactly one way a product `g = g_e g_h g_u` of
pairwise commuting elements with `g_e` elliptic, `g_h` hyperbolic and `g_u` unipotent. Route:
`Ad(g)` is in exactly one way a product `e·h·u` of commuting automorphisms of `𝔤₀`, with `e`
semisimple with eigenvalues of modulus `1`, `h` diagonalizable over `ℝ` with positive eigenvalues
and `u` unipotent, each a real polynomial in `Ad(g)` (the additive Jordan–Chevalley decomposition,
Mathlib's `Module.End.exists_isNilpotent_isSemisimple`, gives the semisimple part `s` and
`u = 1 + s⁻¹(Ad(g) − s)`; `h` acts by `|μ|` on the complex `μ`-eigenspace of `s`, a real polynomial
in `s`, and `e = sh⁻¹`). The logarithms of `h` and `u` are derivations, so they are `ad X` and
`ad N` for unique `X` and `N` (`LieDerivation.IsKilling.exists_eq_ad`; `ad` is injective), with
`X` hyperbolic, `ad N` nilpotent and `[X, N] = 0`. Since `Ad(g)` commutes with `h` and `u`, it
fixes `X` and `N`, so `g_h = lieExp X` and `g_u = lieExp N` commute with `g` and with each other,
and `g_e = g g_u⁻¹ g_h⁻¹` has `Ad(g_e) = e`. For uniqueness, `Ad` carries a second decomposition to
the decomposition of `Ad(g)`, and `exp` is injective on the operators diagonalizable over `ℝ` and
on the nilpotent ones. Define the **Jordan projection** `λ(g) ∈ 𝔞̄⁺` as the unique element of the
closed chamber that is `Ad(G)`-conjugate to `X`, where `g_h = lieExp X`
(`existsUnique_ad_mem_closedChamber`, §2.4). Prove:

- `λ(hgh⁻¹) = λ(g)` for `h ∈ G`, `λ(gⁿ) = nλ(g)` for every natural number `n`, and
  `λ(g⁻¹) = ι(λ(g))`, the last because `(g⁻¹)_h = lieExp(−X)` and `w₀` is the restriction of an
  `Ad(k)`, `k ∈ N_K(𝔞)` (§2.3);
- the moduli of the complex eigenvalues of `Ad(g)`, with multiplicity, are the `e^{α(λ(g))}` for
  `α ∈ Σ`, each with multiplicity `m_α`, and `1`, with multiplicity `dim(𝔪 ⊕ 𝔞)`;
- `λ(g)` depends only on `Ad(g)`; in particular `λ` vanishes on the centre `Z(G)`;
- for `G = SL_d(ℝ)` with `θ(Y) = −Yᵀ`, `𝔞` the diagonal matrices of trace zero and `Σ⁺` the roots
  `e_i − e_j`, `i < j`, `λ(g) = diag(log|λ₁(g)|, …, log|λ_d(g)|)`, where
  `|λ₁(g)| ≥ ⋯ ≥ |λ_d(g)|` are the moduli of the complex eigenvalues of `g`, with multiplicity.

(Quint, *Divergence exponentielle des sous-groupes discrets en rang supérieur*, Comment. Math.
Helv. 77 (2002), §II.2.4, for the groups of real points of connected reductive groups, where an
elliptic element is a semisimple element of a compact subgroup.)

**Checks.**

- `diag(2, 1, 1/2) ∈ SL₃(ℝ)` is hyperbolic, with `λ = diag(log 2, 0, −log 2)`.
- A rotation of `ℝ²` by an angle not in `πℤ` is elliptic, with `λ = 0`; the unipotent
  `[[1, 1], [0, 1]] = lieExp E₁₂` has `λ = 0`, its eigenvalues having modulus `1`.
- For `g = diag(e², e⁻¹, e⁻¹)`, `λ(g) = diag(2, −1, −1)` and
  `λ(g⁻¹) = diag(1, 1, −2) = ι(λ(g))`, which differs from `λ(g)`; for `diag(e², 1, e⁻²)`, which is
  conjugate to its inverse, `λ(g) = λ(g⁻¹) = diag(2, 0, −2)`, a point fixed by `ι`.
- Ellipticity is read through `Ad`: in the universal cover of `SL₂(ℝ)` a nontrivial central element
  `z` has `Ad(z) = 1`, so `z` is elliptic and `λ(z) = 0`, although `z` lies in no compact subgroup.
- `[[2, 1], [0, 1/2]] ∈ SL₂(ℝ)` is hyperbolic, conjugate to `diag(2, 1/2)` by an upper triangular
  matrix, with `λ = diag(log 2, −log 2)`, while its `KAK` middle factor is `diag(σ, σ⁻¹)` with
  `σ² + σ⁻² = 2² + 1² + (1/2)² = 21/4`, so `σ ≈ 2.248 > 2`: the Jordan projection is not the
  middle factor of the Cartan decomposition.

*Needs:* §2.2, §2.3, §2.4; LieGroups Layer 9; Mathlib `Module.End.exists_isNilpotent_isSemisimple`
and `LieDerivation.IsKilling.exists_eq_ad`.
