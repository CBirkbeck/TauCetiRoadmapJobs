### 2.5 Stacky fans

Define a stacky fan as a pair `(Φ, β)` of a `TauCeti.Toric.Fan` Φ for a lattice `i : L →+ V` and a
homomorphism `β : L → N` to a finitely generated abelian group N (A. Geraschenko and M. Satriano,
*Toric stacks I: the theory of stacky fans*, Trans. Amer. Math. Soc. 367 (2015), Definition 2.15,
where these are called non-strict stacky fans). Call it strict when N is free and `coker β` is
finite; the strict ones are the stacky fans of Geraschenko–Satriano, Definition 2.4. Define a
morphism `(Φ, β) → (Φ', β')` as a pair of homomorphisms `F : L → L'` and `f : N → N'` with
`β' ∘ F = f ∘ β` whose real extension carries every cone of Φ into some cone of `Φ'`
(Geraschenko–Satriano, Definition 3.2), with identities and composition taken componentwise.
*Needs:* 1.4, 2.4; Tau Ceti `TauCeti.Toric.Fan`, `TauCeti.Toric.FanHom`,
`TauCeti.Toric.Fan.nsmulHom`, `TauCeti.Toric.IsIntegralLattice.extend`.

Prove:

- Stacky fans and their morphisms form a category, and sending `(F, f)` to F is a functor to fans:
  the first component of a morphism, with its real extension, is a `TauCeti.Toric.FanHom`.
- For a homomorphism `β : L → N` of finitely generated abelian groups, `coker β` is finite exactly
  when the dual map `β^* : Hom(N, ℤ) → Hom(L, ℤ)` is injective (Geraschenko–Satriano, Remark 2.3).
- For every natural number ℓ, multiplication by ℓ on L and on N is an endomorphism of `(Φ, β)`
  whose first component is `TauCeti.Toric.Fan.nsmulHom`. For `ℓ ≥ 1` its real extension carries
  every cone onto itself; for `ℓ = 0` it carries every cone to the zero cone.
- Let N be a lattice `j : N →+ W` and let β be injective with finite cokernel. Then the real
  extension `β_ℝ : V → W` is an isomorphism carrying Φ to a fan `β_ℝ(Φ)` for j, and the subgroups
  `β(L) ∩ j⁻¹(span τ)`, over the cones τ of `β_ℝ(Φ)`, form a lattice alteration (2.4) of the complex
  of `β_ℝ(Φ)` (1.4): they have finite index because `β(L)` has finite index in N, and for a face
  `τ' ⊆ τ` the subgroup of τ meets `j⁻¹(span τ')` in the subgroup of `τ'`. The altered complex is
  isomorphic, through β, to the complex of Φ.

**Checks.**

- `(Φ, id_L)` is a strict stacky fan for every fan Φ on L.
- On `L = N = ℤ` with the fan of the ray `ℝ_{≥0}`, multiplication by `m ≠ 0` gives a strict stacky
  fan, with cokernel `ℤ/m`, and multiplication by 0 gives a stacky fan that is not strict, with
  cokernel ℤ.
- With the same fan, `β : ℤ → ℤ ⊕ ℤ/2`, `1 ↦ (1, 1)`, has cokernel `ℤ/2`, through
  `(a, b) ↦ b − a mod 2`, but N is not free, so `(Φ, β)` is not strict: finiteness of the cokernel
  alone does not make a stacky fan strict.
- The identity of `ℤ²` is a morphism from the fan of the two boundary rays of the quadrant (with
  the zero cone) to the fan of faces of the quadrant, but not in the other direction: the quadrant
  lies in no cone of the first fan.
