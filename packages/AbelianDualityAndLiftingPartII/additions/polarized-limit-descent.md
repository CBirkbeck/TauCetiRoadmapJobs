### A2.11 Polarized abelian schemes over directed colimits of rings

Prove polarizedLimitDescent. Let `S = colim S_α` be the colimit of a directed system of rings and,
for a scheme `X` over `Spec S_α` and `β ≥ α`, write `X_β` and `X_S` for its base changes to
`Spec S_β` and to `Spec S`. (1) Every abelian scheme `A` over `Spec S` is isomorphic, as an abelian
scheme, to `(A_α)_S` for some `α` and some abelian scheme `A_α` over `Spec S_α`. (2) For abelian
schemes `A_α`, `B_α` over `Spec S_α`, every homomorphism `A_S → B_S` is the base change of a
homomorphism `A_β → B_β` for some `β ≥ α`, and two homomorphisms `A_α → B_α` with the same base
change to `S` agree over some `S_β`. (3) If `λ_α : A_α → A_α^∨` is a homomorphism whose base change
to `S` is a polarization (A2.5), then `λ_β` is a polarization for some `β ≥ α`. (4) If the relative
dimension of `A_S` (A1.1) is constant with value `g`, then so is that of `A_β` for some `β ≥ α`; if
`λ_α` is a polarization and the degree function of `λ_S` is constant with value `d`, then so is that
of `λ_β` for some `β ≥ α`.

The proof of (1) and (2): `A` is smooth, proper and of finite presentation over `S`, so `A`, its group
law, its inverse and its zero section are base changes from some `Spec S_α`; the group axioms, which
are equalities of morphisms, hold after enlarging `α`, and so do smoothness and properness
(SchemeAndStackFoundations §0.9, `finite_presentation_limits`; Stacks, Lemma 32.10.1, tag 01ZM). The
number of geometric connected components of the fibres is compatible with base change (Stacks,
Lemma 37.28.3, tag 055F), and its level sets are locally constructible for a morphism of finite
presentation (Stacks, Lemma 37.28.6, tag 055I); the level set where it is `1` contains the image of
`Spec S`, hence the image of `Spec S_β` for `β` large (Stacks, Lemma 32.4.10, tag 05F4), and then
`A_β` is an abelian scheme (A0.1). Homomorphisms are the morphisms over the base that respect the
group laws (A0.1), which gives (2) by Lemma 32.10.1 again. The proof of (3): by A2.6(1) there are
finitely many affine schemes `T_j` étale over `Spec S`, jointly surjective, and line bundles `L_j` on
`A_(T_j)` with `φ_(L_j) = λ_(T_j)`. Each `L_j` is ample on every fibre: at a geometric point `t`,
`λ_t = φ_(L′)` for an ample `L′` (A2.5); `L_(j,t) ⊗ L′^(−1)` is a point of `A_t^∨` (A2.6(1)), and as
`φ_(L′)` is an isogeny (A2.5) that point is `φ_(L′)(x) = t_x^*L′ ⊗ L′^(−1)` for a point `x` of `A_t`
(A2.3), so `L_(j,t) ≅ t_x^*L′` is ample. Hence `L_j` is relatively ample over `T_j` (Stacks, Lemma
37.50.3, tag 0D2S), that is, ample on `A_(T_j)`, `T_j` being affine. After enlarging `α`, the `T_j`
are base changes of affine schemes `T_(j,α)` étale over `Spec S_α` (Lemma 32.10.1; Stacks, Lemma
32.4.13, tag 01Z6, and Lemma 32.8.10, tag 07RP), jointly surjective (Stacks, Lemma 32.8.15, tag 07RR,
applied to their disjoint union); `L_j` is the pullback of a line bundle `L_(j,α)` on
`A_α ×_(S_α) T_(j,α)` (Stacks, Lemma 32.10.3, tag 0B8W) with `φ_(L_(j,α)) = λ_α` over `T_(j,α)` (the
Mumford map commutes with base change, A2.3, and Lemma 32.10.1); and `L_(j,α)` is ample (Stacks,
Lemma 32.4.15, tag 09MT), hence ample on the fibres over the affine `T_(j,α)`. Every geometric point
of `Spec S_α` lifts to some `T_(j,α)`, the residue fields of a scheme étale over a point being finite
separable over its residue field, so every geometric fibre of `λ_α` is the Mumford map of an ample
line bundle. The proof of (4): the relative dimension and the degree are locally constant and
compatible with base change (A1.1, A2.5), so each of their level sets is open and closed in the
quasi-compact `Spec S_α`, hence constructible, and Lemma 32.4.10 applies. *Needs:* A0.1, A1.1, A2.2,
A2.3, A2.5, A2.6; SchemeAndStackFoundations §0.9.

**Checks.**

- For a constant system, `S_α = S` for every `α`, each statement holds with `β = α`.
- The index has to be enlarged in (3). For the system `S_0 = k × k → S_1 = k`, the first projection,
  with `S_β = k` for `β ≥ 1` and colimit `k`, let `E` be an elliptic curve over `k` with its principal
  polarization `λ`, `A_0 = E ⊔ E` over `Spec(k × k)` and `λ_0 = λ ⊔ (−λ)`. The base change of `λ_0` to
  `k` is `λ`, and `λ_1 = λ` is a polarization, while `λ_0` is not: on an elliptic curve `φ_M` is
  `deg M` times `λ`, so `−λ = φ_M` would need `deg M = −1`, and such an `M` is not ample.
- The index has to be enlarged in (1) as well: in the same system, `A_0 = E ⊔ (E × ℤ/2)`, the second
  piece a smooth proper group scheme with two geometric components, is not an abelian scheme, while
  its base change `E` to `k` is one.
