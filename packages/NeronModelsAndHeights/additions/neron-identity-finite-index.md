### 2.10 Finite index of the sections of the identity component

Let `S` be a connected Dedekind scheme with function field `K`, `A` an abelian variety over `K`, `M`
its Néron model over `S` (1.9) and `M⁰ ⊂ M` the open identity model of 2.1. Prove that the sections
`M⁰(S)` form a subgroup of finite index of `M(S) = A(K)`: the set `T` of closed points of `S` at which
the fibre of `M` is not connected is finite, and sending a section to the classes of its values at the
points of `T` gives an injective homomorphism `M(S)/M⁰(S) → ∏_(t∈T) Φ_t(κ(t))`, where `Φ_t` is the
component group of the fibre of `M` at `t` (2.2).

Route. `M(S) = A(K)` by the mapping property for `S` itself (1.1). `A` extends to an abelian scheme
over a nonempty open `U` of `S` (1.9), which is a Néron model of `A` over `U` (1.8), as is the
restriction of `M` to `U` (1.10); by uniqueness (1.4) `M` is an abelian scheme over `U`, so the fibres
of `M` over `U` are connected and `T`, contained in the finite set `S ∖ U`, is finite. The map
`σ ↦ (class of σ(t))_(t∈T)` into `∏_(t∈T) Φ_t(κ(t))`, a finite group since each `Φ_t` is finite étale
over `κ(t)` (2.2), is a homomorphism. A section `σ` in its kernel lies in `M⁰` at every point: at
`t ∈ T` its value lies in the identity component of the fibre, the kernel of the projection onto
`Φ_t` (2.2), which is the fibre of `M⁰` (2.1); off `T` the fibre is connected and `M⁰` is the whole
fibre. A section whose image lies in an open subscheme factors through it, so the kernel is `M⁰(S)`.
6.4b has this embedding, at the start of its exact sequence, for `S` a nonempty open subscheme of the
spectrum of the integers of a number field.
*Needs:* 1.1, 1.4, 1.8, 1.9, 1.10, 2.1, 2.2.

**Checks.**

- For `A` with good reduction at every closed point of `S`, `T` is empty and `M⁰(S) = M(S)`.
- For `S = Spec R`, `R` a complete discrete valuation ring with residue field `κ`, and a split Tate
  curve `A(K) = K^×/q^ℤ` with `ord(q) = n`, the sections of `M⁰` are the image of `R^×`, so
  `M(S)/M⁰(S) = K^×/(R^× q^ℤ) ≅ ℤ/n`, the whole of `Φ(κ) = ℤ/n`.
