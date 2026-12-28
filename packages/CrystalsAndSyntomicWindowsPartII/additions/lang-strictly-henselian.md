### RG2.3.11 Lang's theorem over strictly henselian rings

**Lang's theorem over strictly henselian rings.** (*lang-strictly-henselian*) Let `R` be a strictly
henselian local ring with residue field `κ`, `G` a smooth group scheme over `R` whose closed fibre `G_κ`
is connected, and `f : G → G` an endomorphism of group schemes whose differential along the unit section
is `0`. Then the morphism of `R`-schemes `Φ : G → G`, `Φ(x) = x·f(x)⁻¹`, is étale, and the map
`Φ : G(R) → G(R)` is onto. Special case: a prime `p` with `p = 0` in `R`, `G` commutative, `q = p^r` with
`r ≥ 1`, `G^(q)` the base change of `G` along `x ↦ x^q`, `Fr : G → G^(q)` the relative `q`-Frobenius,
`φ : G^(q) → G` a homomorphism and `f = φ ∘ Fr`, whose differential is `0` because that of `Fr` is (`Fr`
raises local coordinates to the `q`-th power, and `d(a^q) = q·a^(q−1)·da = 0` as `q = 0` in `R`); so
`Φ = 1 − φ ∘ Fr`, and for `G = 𝔾_aⁿ`, `q = p` and an `R`-linear `L : Rⁿ → Rⁿ`, the map
`x ↦ x − L(x^(p))` is onto `Rⁿ`, `x^(p)` the coordinatewise `p`-th power. For `R` an algebraic closure
of `𝔽_q`, `G` defined over `𝔽_q` and `f` its `q`-Frobenius, the statement is *lang-theorem* (a) after
`x ↦ x⁻¹`.

Route. Let `B → B/I` be a square-zero thickening of affine schemes over `R`. Two points of `G(B)` with the
same image in `G(B/I)` differ by a point of the kernel of reduction, which is `Lie(G) ⊗ I` functorially
in `G`, and `f` kills it because its differential is `0`; so `f(x̃)` depends only on the reduction of
`x̃`. Hence for `y ∈ G(B)` and `x ∈ G(B/I)` with `Φ(x) = ȳ`, the point `x̃ = y·f(x′)`, `x′` any lift of
`x` (one exists, `G` being smooth), is the unique lift of `x` with `Φ(x̃) = y`: `Φ` is formally étale
(Tau Ceti `TauCeti.AlgebraicGeometry.formallyEtale_iff_existsUnique_lift_quotient`; over a finite field
and for commutative `G`, `TauCeti.GroupScheme.formallyEtale_qPowerFrobeniusCommGrpHom_comp_sub_id`), and
it is locally of finite presentation, so it is étale (`TauCeti.AlgebraicGeometry.etale_of_formallyEtale`).
The same argument makes every orbit map `g ↦ g·y·f(g)⁻¹` of the closed fibre over an algebraic closure
`κ̄` of `κ` étale, hence open; `G_κ̄` is connected, so the action `(g, y) ↦ g·y·f(g)⁻¹` has one orbit and
`Φ` is onto on `κ̄`-points; compare the twisted-orbit argument in the proof of *lang-theorem* ([Milne AG],
Prop. 27.54 and its proof, v2.00 p. 487), which takes a closed orbit and shows instead that the
stabiliser of its points is finite. For `y ∈ G(R)`, the fibre `Φ⁻¹(y)` is an étale `R`-scheme whose
closed fibre is non-empty, so it has a point over the separably closed `κ`, and that point lifts to an
`R`-point because `R` is henselian (Tau Ceti
`TauCeti.IsStrictlyHenselianLocalRing.existsUnique_algHom_comap_maximalIdeal_of_etale`).
*Needs:* RG2.3.7.

**Checks.**

- `f = id` on `𝔾_a` has differential the identity, and `Φ` is constant at `0`: the hypothesis on the
  differential is needed. This is the case `r = 0` of the special case (`q = 1`, `Fr = id`, `φ = id`),
  which `r ≥ 1` excludes: over the strictly henselian field `R = 𝔽̄_2`, say, `Φ = 1 − id` is `0` and
  misses every nonzero point of `𝔾_a(R)`.
- The constant group `ℤ/2` over a strictly henselian `R` has disconnected closed fibre and Lie algebra
  `0`, so every endomorphism has differential `0`; `f = id` gives `Φ = 1`, which misses the nontrivial
  point: connectedness of the closed fibre is needed.
- `𝔾_m` with `f(x) = x^p` over `R` with `p = 0`: `Φ(x) = x^(1−p)`, and every unit `u` is a `(p − 1)`-th
  power because `X^(p−1) − u` is separable with a root in the separably closed residue field.
