### E5:presentability.7 The internal Hom of PrL

**Colimit-preserving functors as the internal Hom** (*presentableInternalHom*). For presentable C and D, let `FunL(C, D)` be the full subcategory of the functor quasicategory `Fun(C, D)` on the colimit-preserving functors. Prove that `FunL(C, D)` is presentable, its colimits being computed pointwise (HTT Proposition 5.5.3.8, printed p. 468). Prove that it is the internal Hom of *PrL* for *presentableTensor*: the colimit-preserving functor `C ⊗ FunL(C, D) → D` induced through *presentableTensorUniversal* by evaluation `(c, F) ↦ F(c)`, which preserves colimits separately in each variable, exhibits `FunL(C, D)` as an exponential of D by C. Hence for presentable E there is an equivalence `FunL(E ⊗ C, D) ≃ FunL(E, FunL(C, D))`, natural in C, D and E, and the tensor product of *PrL* preserves small colimits separately in each variable (HA Remark 4.8.1.18 and the proof of Proposition 4.8.1.17, p. 714; Remark 4.8.1.24, p. 715).

Provide *presentableInternalHom* and *presentableInternalHom_adjunction*.

**Checks.**

- `FunL(Spaces, D) ≃ D` by evaluation at the point, and the adjunction equivalence for `E = Spaces` is the unit equivalence `Spaces ⊗ C ≃ C`.
- `FunL(Δ[0], D)` is contractible, while `Fun(Δ[0], D) ≃ D`: a colimit-preserving functor sends the unique object of `Δ[0]`, which is initial, to an initial object of D. With all functors the internal Hom would be `Fun(Δ[0], D) ≃ D`; but `E ⊗ Δ[0] ≃ Δ[0]` is initial in *PrL* for every presentable E, so an internal Hom out of `Δ[0]` is terminal.
- `FunL(C, Δ[0]) ≃ Δ[0]` for every presentable C, `Δ[0]` being terminal in *PrL*.

*Needs:* *PrL*; *presentableTensor*; *presentableTensorUniversal*; *isPresentable_iff_accessibleLocalization*; the supplied functor quasicategories; the supplied colimit universal property.
