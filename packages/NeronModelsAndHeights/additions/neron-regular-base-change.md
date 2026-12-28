### 1.12 Base change along regular maps of discrete valuation rings

Let `S` be a connected Dedekind scheme with function field `K`, `A` an abelian variety over `K` with
Néron model `M` over `S` (1.9), `s` a closed point of `S`, and `O_(S,s) → R` a local homomorphism to
a discrete valuation ring `R` with fraction field `F` that is a regular ring map: flat with
geometrically regular fibres (SchemeAndStackFoundations §0.21; Tau Ceti
`TauCeti.Excellence.RegularAlgebraMap`). Prove that `M ×_S Spec R` is the Néron model of `A ×_K F`
over `R`; in particular every `F`-point of `A` extends uniquely to an `R`-point of `M`.

Route. The closed fibre `R/m_s R` of a regular map is regular of dimension zero, hence a field, so
`m_s R = m_R` and `F = R ⊗_(O_(S,s)) K`. By Néron–Popescu desingularization
(SchemeAndStackFoundations §0.15), `R` is a filtered colimit of smooth `O_(S,s)`-algebras `B_i`. Let
`T` be a smooth `R`-scheme and `g : T ×_R F → A ×_K F` an `F`-morphism. An extension of `g` to
`T → M ×_S Spec R` is unique: `M` is separated, and the generic fibre of `T` is schematically dense in
`T`, which is flat over `R` (Tau Ceti `TauCeti.ext_of_genericFiberι_eq`); so existence is local on
`T`, and `T` may be taken affine. By the limit results of SchemeAndStackFoundations §0.9 (schemes of
finite presentation over a filtered limit, their smoothness and their morphisms come from a finite
stage), there are an index `i`, a smooth `B_i`-scheme `T_i` of finite presentation with
`T = T_i ×_(B_i) R`, and a `K`-morphism `g_i` from `T_i ⊗ K` to `A` inducing `g`, `F` being the
colimit of the `B_i ⊗ K`. `T_i` is smooth over `O_(S,s)`, the colimit of the rings of the affine open
neighbourhoods of `s`, so by SchemeAndStackFoundations §0.9 again it is the base change of a smooth
scheme `T′` over such a neighbourhood, with the same generic fibre. `T′` is smooth over `S`, so the
mapping property of `M` (1.1) extends `g_i` to `T′ → M`, and the pull-back of this map along
`T → T_i → T′` extends `g`. `M ×_S Spec R` is smooth, separated and of finite type over `R` with
generic fibre `A ×_K F`, so it is the Néron model of `A ×_K F` (1.2, 1.4); the case `T = Spec R` is
the extension of points. 1.7 takes the same compatibility for the completion of a discrete valuation
ring, 1.10 states it for étale base change, and Tau Ceti has it for every smooth base change
(`TauCeti.AlgebraicGeometry.Neron.NeronModel.baseChange`).
*Needs:* 1.1, 1.2, 1.4, 1.9; SchemeAndStackFoundations §§0.9, 0.15 and 0.21; Tau Ceti
`TauCeti.Excellence.RegularAlgebraMap`, `TauCeti.ext_of_genericFiberι_eq`.

**Checks.**

- For `R = O_(S,s)` and the identity, the statement is the compatibility of the Néron model with
  localisation at `s`.
- (non-example) For an extension of discrete valuation rings of ramification index two,
  `R/m_s R = R/m_R²` is not reduced, so the map is not regular; for a split Tate curve with
  `ord(q) = n` the component group over `R` becomes `ℤ/2n` (3.4), so the base change of `M` is not the
  Néron model and the regularity cannot be dropped.
