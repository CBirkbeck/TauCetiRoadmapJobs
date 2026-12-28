### 3.15 Tangent modules of a group scheme over a base

Let `G` be a group scheme over a scheme `S` with unit `e`, `ω_G = e^*Ω¹_(G/S)` (§3.8), `R` a ring and
`s : Spec R → S`; write `R[ε] = R[t]/(t²)` for the dual numbers and `s_ε` for `s` composed with
`Spec R[ε] → Spec R`. Prove: the kernel `Tan(G, s)` of the reduction `G(s_ε) → G(s)`, the points of `G`
over `s_ε` that reduce to the unit over `s`, is a commutative group under the group law of `G`; the
universal property of differentials identifies it, as a group, with `Hom_R(s^*ω_G, R)`, and this makes
it an `R`-module in which `a ∈ R` acts through the `R`-algebra endomorphism `ε ↦ aε` of `R[ε]`. The
identification is natural in `G`, a homomorphism of group schemes giving an `R`-linear map, and in `R`, a
ring map `R → R′` giving an `R`-semilinear map, and it is compatible with base change of `G` along
`S′ → S`. For `G` smooth over `S`, `ω_G` is finite locally free and `Tan(G, s)` is the module of sections
over `Spec R` of `s^*Lie(G/S)`, `Lie(G/S) = Hom(ω_G, O_S)`; for `s` the inclusion of an affine open, the
sections of `Lie(G/S)` over it, compatibly with restriction. Route: a morphism `Spec R[ε] → G` over `S`
restricting to `e ∘ s` is a derivation of `O_G` at `e ∘ s` with values in `εR`, that is an `R`-linear map
`s^*e^*Ω¹_(G/S) → R`; `R[ε] ×_R R[ε] = R[ε₁, ε₂]/(ε₁, ε₂)²` gives the addition, and the group law agrees
with it on the kernel, because it restricts to the identity on `G × {e}` and on `{e} × G`; for `G`
smooth, forming `Hom(ω_G, O_S)` commutes with pullback along `s`. The affine case, a commutative Hopf
algebra over a ring, is Tau Ceti's `TauCeti.derivationLinearEquivTangentKer`. *Needs:* §3.8; Tau Ceti
`TauCeti.derivationLinearEquivTangentKer`; Mathlib `DualNumber`.

**Checks.**
- For `G = 𝔾_m` over `Spec R`, the kernel is `{1 + bε}` with `(1 + bε)(1 + b′ε) = 1 + (b + b′)ε`, and
  `ω_G = R·du/u`; `a ∈ R` sends `1 + bε` to `1 + abε`, multiplication by `a`, not by `a⁻¹`.
- For `G = GL_2`, the kernel is `{I + εM}` and `(I + εM)(I + εN) = I + ε(M + N)` in either order, although
  `GL_2` is not commutative.
- For `G = μ_p` over an `𝔽_p`-algebra `R`, `(1 + bε)^p = 1` for every `b`, so `Tan(μ_p, s) = R`, while
  `μ_p` has a single point over every field.
