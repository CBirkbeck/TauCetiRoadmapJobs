### 5.6 Multiplication by an invertible integer

This section does not take the standing hypotheses of the layer: here `G` is any smooth commutative
group scheme over a scheme `S`, its fibres need not be connected, and `S` need not be Noetherian. For an
integer `n` invertible in `Γ(S, O_S)`, multiplication `[n] : G → G` is étale. For `S` the spectrum of a
field this is `etale_zsmul_id` of 4.10. Route: `[n]` is a
homomorphism of group schemes, locally of finite presentation as `G` is. The group law has the sum as
its differential along the unit section, since it restricts to the identity on `G ×_S {e}` and on
`{e} ×_S G`, so `[n]^*` acts on `ω_G = e^*Ω¹_(G/S)` by `n`, an isomorphism; through
`Ω¹_(G/S) ≅ π^*ω_G` (SchemeAndStackFoundations §3.8, `invariant_differentials`), compatible with the
homomorphism `[n]`, the map `[n]^*Ω¹_(G/S) → Ω¹_(G/S)` is an isomorphism. On a first-order thickening
`T ⊂ T′` of affine `S`-schemes with ideal `I`, the lifts of `a : T → G` to `T′` and those of `[n] ∘ a` are
torsors under `Hom(a^*Ω¹_(G/S), I)` and `Hom(a^*[n]^*Ω¹_(G/S), I)` (SchemeAndStackFoundations §4.1,
`smooth_lifting_torsor`), and `a′ ↦ [n] ∘ a′` is equivariant for the isomorphism between them, hence
bijective; so `[n]` is formally étale, and étale (SchemeAndStackFoundations §4.1,
`etale_iff_formallyEtale`). *Needs:* SchemeAndStackFoundations §§3.8 and 4.1.

**Checks.**

- `[n]` on `𝔾_m` over `ℤ[1/n]` is étale, with kernel `μ_n`.
- `[p]` on `𝔾_a` over `𝔽_p` is `0`, not étale: invertibility of `n` is needed.
- The fibres need not be connected: on the constant group `ℤ/2` over `ℤ[1/2]`, `[2]` sends both sections
  to `0`; it maps each of the two copies of the base isomorphically onto the zero section and is étale,
  though not surjective.
