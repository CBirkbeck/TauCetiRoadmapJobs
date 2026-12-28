### R02.4.10 A trace on compactly supported `H³` of `𝔾_m` on an open curve

**A trace on `H³_c(U, 𝔾_m)` calibrated on cup products of local units.** Let `X` be a smooth,
projective, geometrically connected curve over a finite field `𝔽_q`, `x_1, …, x_r` (`r ≥ 1`) closed
points of `X` of degrees `deg(x_i)`, and `U = X ∖ {x_1, …, x_r}`, an affine curve. Let `k̄` be an
algebraic closure of `𝔽_q`, and assume `H¹(U_k̄, 𝔾_m) = 0` (for instance `U = 𝔾_m`, or any `U` with
`Pic(U_k̄) = 0`). Let `K̂_i` be the completion of the function field of `X` at `x_i`, with normalized
valuation `ord_i`. Fibres of maps of complexes `f : P → Q` have terms `Pⁱ ⊕ Q^(i−1)`, differential
`(x, y) ↦ (dx, f(x) − dy)` and connecting map `H^(i−1)(Q) → Hⁱ(fibre f)` induced by `y ↦ (0, −y)`, and
`P/n` is the fibre of `n·id_P`. Here `RΓ(Y, −)` denotes complexes computing the étale cohomology of
`Y` that are strictly functorial in `Y` and in the sheaf and exact in each degree on short exact
sequences of sheaves, for instance the complexes of global sections of Godement resolutions; base
change, restriction and `φ` then act on cochains, and the statement holds for each such choice. Let
`RΓ_c(U, 𝔾_m)` be the fibre of restriction
`RΓ(U, 𝔾_m) → ⊕_i RΓ(Spec K̂_i, 𝔾_m)` (a definition: `𝔾_m` is not torsion, so the compact support of
EtaleCohomologyFoundations §F.2.5 does not apply), `C̄` the same fibre for `U_k̄` and the rings
`K̂_i ⊗_(𝔽_q) k̄`, `φ` a Frobenius of `k̄` over `𝔽_q` (either one) acting on `C̄` by transport of
structure, `W` the fibre of `1 − φ` on `C̄`, and `h : RΓ_c(U, 𝔾_m) → W` the map `x ↦ (x_k̄, 0)` given by
base change, a map of complexes because `φ` fixes the base change of every cochain. Prove:

- (a) for every `n ≥ 1`, `h/n` is a quasi-isomorphism;
- (b) for `n ≥ 1` let `cup_n : H¹_c(U, 𝔾_m) → H³_c(U, 𝔾_m)` be the composite of base change
  `H¹_c(U, 𝔾_m) → H¹(C̄)`, the connecting map `H¹(C̄) → H²(W)` of the fibre of `1 − φ`, the connecting
  map `H²(W) → H³(W/n)` of the fibre of `n·id_W`, the inverse of `H³(h/n)`, and the projection
  `H³(RΓ_c(U, 𝔾_m)/n) → H³_c(U, 𝔾_m)`. Then there is an additive `tr : H³_c(U, 𝔾_m) → ℚ/ℤ` with
  `tr(cup_n(∂u)) = (Σ_i deg(x_i)·ord_i(u_i))/n` modulo `ℤ` for every `n ≥ 1` and every family of units
  `u_i ∈ K̂_i^×`, `∂ : ⊕_i H⁰(Spec K̂_i, 𝔾_m) → H¹_c(U, 𝔾_m)` the connecting map of the fibre; and
  `n·cup_n(x) = 0` for every `x`;
- (c) if the `deg(x_i)` have greatest common divisor `1`, then for every `n ≥ 1`, `tr` takes the value
  `1/n` on a class killed by `n`.

(Milne, *Arithmetic Duality Theorems*, II, Proposition 2.6, p. 169, computes `H³_c(U, 𝔾_m) ≅ ℚ/ℤ` for
compact support defined through the henselian local fields. The statement here asserts existence
only; it does not identify `tr` with the invariant map of §R02.4.5, which is defined for the finite
coefficients `μ_m`.)

*Proof sketch.* (a) On each term of the two fibres, `RΓ(Y, 𝔾_m)/n` is `RΓ(Y, 𝔾_m/n)` for the complex
`𝔾_m/n`, whose two cohomology sheaves, the kernel and the cokernel of `n` on `𝔾_m`, are killed by `n`.
Let `Y` be `U` or one of the `Spec K̂_i`, `Y_k̄` its base change to `k̄`, a profinite Galois covering of
`Y` with group `Gal(k̄/𝔽_q) ≅ Ẑ` (Tau Ceti `TauCeti.FiniteField.galoisGroupEquivZHat`), and for a sheaf
`G` of `ℤ/n`-modules on `Y` let `h_G` be the base-change map from `RΓ(Y, G)` to the fibre of `1 − φ` on
`RΓ(Y_k̄, G)`. Then `G ↦ Hⁱ(Y, G)` and `G ↦ Hⁱ` of that fibre are cohomological δ-functors on sheaves of
`ℤ/n`-modules (both complexes are exact in each degree on short exact sequences), and `h_G` is a map
between them. It is bijective in degree `0`: the degree-`0` edge of the Hochschild–Serre spectral
sequence of `Y_k̄ → Y` (SchemeAndStackFoundations §2.15, `hochschildSerre_galois_covering`) gives
`H⁰(Y, G) = H⁰(Y_k̄, G)^(Gal(k̄/𝔽_q))`, the invariants of `φ`, whose powers are dense. Both vanish in
positive degrees on an injective sheaf `I` of `ℤ/n`-modules: `Hⁱ(Y, I) = 0` for `i > 0`; the restriction
of `I` to each finite constant extension of `Y` is again injective (restriction along an étale map has
the exact left adjoint extension by zero), so `Hⁱ(Y_k̄, I) = 0` for `i > 0` (SchemeAndStackFoundations
§2.15, `etale_cohomology_limits`); hence the fibre has no cohomology above degree `1`, and its `H¹`, the
coinvariants `H⁰(Y_k̄, I)_φ`, is `H¹(Ẑ, H⁰(Y_k̄, I))` (Tau Ceti `TauCeti.zHat.h1AddEquivCoinvariants`,
the module being killed by `n`), which injects into `H¹(Y, I) = 0` by the same spectral sequence. Both
δ-functors are therefore universal, and `h_G`, bijective in degree `0`, is bijective in every degree.
The five lemma, applied to the long exact sequences of the kernel and the cokernel in `𝔾_m/n`, shows
that `h/n` is a quasi-isomorphism on each term, and once more on the fibres.
(b) `H²(U_k̄, 𝔾_m) = 0` (SchemeAndStackFoundations §2.16, `curve_Gm_cohomology`) and `H¹` of `𝔾_m` on the
rings `K̂_i ⊗_(𝔽_q) k̄` is `0` (SchemeAndStackFoundations §2.11, `hilbert90`, on the finite products of
fields of which these rings are filtered colimits, with §2.15, `etale_cohomology_limits`), so
`H²(C̄) = 0`, and `H¹(C̄)` is the cokernel of the global units of `U_k̄` in `⊕_i (K̂_i ⊗_(𝔽_q) k̄)^×`,
through the connecting map `∂̄` of the fibre `C̄`, since `H¹(U_k̄, 𝔾_m) = 0`. The degree
`deg̅ : H¹(C̄) → ℤ` is the sum of the orders at the geometric points over the `x_i`, `deg(x_i)` of them
over `x_i`, at each of which a unit of `K̂_i` has its order `ord_i`; it is well defined because a global
unit of `U_k̄` is a rational function on `X_k̄` whose divisor, of degree `0`, lies over the `x_i`; and
`deg̅ ∘ φ = deg̅`, `φ` permuting the geometric points over each `x_i`. As `H²(C̄) = 0`, the connecting map
`H¹(C̄) → H²(W)` is onto with kernel the image of `1 − φ`, so `deg̅` induces `deg : H²(W) → ℤ`. `deg`
vanishes on the image of `H²(h)`: since `H¹(Spec K̂_i, 𝔾_m) = 0`, `H²_c(U, 𝔾_m)` injects into
`H²(U, 𝔾_m)`, which the Hochschild–Serre sequence of `U_k̄ → U` (`H^b(U_k̄, 𝔾_m) = 0` for `b = 1, 2`)
identifies with `H²(Ẑ, Γ(U_k̄, O)^×)`, torsion as every positive-degree cohomology group of a profinite
group with discrete coefficients (Tau Ceti `TauCeti.ContinuousCohomology.isAddTorsion_continuousCohomology`;
Stacks, Lemma 59.57.6, Tag 0DV3); and `ℤ` is torsion-free. In the exact sequence of the fibre of
`h`, the connecting map `δ_h : H²(W) → H³(fibre h)` has kernel the image of `H²(h)`, so `−deg` defines an
additive map on the image of `δ_h`, which extends to `w : H³(fibre h) → ℚ` (`ℚ` is divisible). The kernel
of the projection `π_* : H³(fibre h) → H³_c(U, 𝔾_m)` is the image of `δ_h`, on which `w` takes integer
values, so `w` modulo `ℤ` descends to the image of `π_*` and extends to `tr` (`ℚ/ℤ` is divisible). For the
formula, let `x ∈ H¹_c(U, 𝔾_m)`, `z ∈ H²(W)` its image under the first two maps of `cup_n`, and
`a = [(a₁, a₂)] ∈ H³(RΓ_c(U, 𝔾_m)/n)` with `H³(h/n)(a) = [(0, −z)]`, so `da₁ = 0`, `da₂ = n·a₁` and
`cup_n(x) = [a₁]`. Then `(h(a₁), h(a₂)) − (0, −z) = d(u₁, u₂) = (du₁, n·u₁ − du₂)` for some `(u₁, u₂)`,
the class `t = [(a₁, u₁)] ∈ H³(fibre h)` has `π_*(t) = cup_n(x)`, and `(0, −z) + n·(a₁, u₁) = d(a₂, −u₂)`,
so `δ_h(z) = −n·t`. Hence `n·w(t) = deg(z)` and `tr(cup_n(x)) = w(t) = deg(z)/n` modulo `ℤ`; for `x = ∂u`,
`deg(z) = Σ_i deg(x_i)·ord_i(u_i)`. The projection `H³(RΓ_c(U, 𝔾_m)/n) → H³_c(U, 𝔾_m)` followed by
multiplication by `n` is zero (two consecutive maps of the long exact sequence of the fibre of `n·id`), so
`n·cup_n(x) = 0`.
(c) Choose integers `m_i` with `Σ_i m_i·deg(x_i) = 1` and `u_i = ϖ_i^(m_i)` for uniformizers `ϖ_i`; then
`cup_n(∂u)` is killed by `n` and has trace `1/n`.
*Needs:* §R02.4.9 *Top-degree duality on an open curve over a finite field*; SchemeAndStackFoundations
§§2.11, 2.15 and 2.16; Tau Ceti `TauCeti.FiniteField.galoisGroupEquivZHat`,
`TauCeti.zHat.h1AddEquivCoinvariants` and
`TauCeti.ContinuousCohomology.isAddTorsion_continuousCohomology`.

**Checks.**

- For `U = 𝔾_m` over `𝔽_q`, with `x_1 = 0` and `x_2 = ∞` of degree one: the global unit `T` gives the
  local units `T` at `0` and `T⁻¹` (in the parameter `1/T`, order `−1`) at `∞`, of total order `0`, and
  `∂` of a restricted global unit is `0`; calibration asks `tr(0) = 0`, as it must. The pair `(T, 1)`
  has total order `1` and gives a class killed by `6` with trace `1/6` for `n = 6`.
- Points of degrees `2` and `3` with local units of orders `−1` and `1` have total degree
  `−2 + 3 = 1`, so (c) applies although no point is rational.
- The `tr` of the sketch has `tr(cup_n(x)) = deg̅(x_k̄)/n` for every `x ∈ H¹_c(U, 𝔾_m)`, not only for
  `x = ∂u`, and in either convention for connecting maps: with `y ↦ (0, y)` the same computation gives
  `δ_h(z) = −n·t` again. The convention enters the formula of (b) only through `∂`, and `deg̅` is read
  through `∂̄`, which changes sign with it, so `deg̅` of the base change of `∂u` is
  `+Σ_i deg(x_i)·ord_i(u_i)` in both. Extending `+deg` instead of `−deg` along `δ_h` gives
  `−deg̅(x_k̄)/n`, which this identity detects; (b) alone cannot, since `−tr` satisfies its formula
  with the opposite sign.
