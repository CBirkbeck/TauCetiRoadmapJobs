**5.7 Overrings and convex subgroups.**
Let `V` be a valuation subring of `K` with value group `Γ_V`. For a valuation subring `S ⊇ V` let
`Δ_S ⊆ Γ_V` be the kernel of `Γ_V → Γ_S` (Mathlib `ValuationSubring.mapOfLE`), which is the convex
subgroup Tau Ceti's `ValuationSubring.convexKerMapOfLE` of §5.1 and the set of values `|u|` of the
units `u` of `S`. Prove `exists_orderIso_convexSubgroup_overring`: `S ↦ Δ_S` is an isomorphism of
ordered sets, both ordered by inclusion, from the valuation subrings of `K` containing `V` onto the
convex subgroups of `Γ_V`, with inverse `Δ ↦ S_Δ = {x ∈ K : |x| ≤ δ for some δ ∈ Δ}`. Prove moreover
that the maximal ideal of `S_Δ` is `{x ∈ K : |x| < δ for all δ ∈ Δ}`, which lies in `V` and is the
prime ideal `V.idealOfLE S_Δ` of `V`; composed with Mathlib's
`ValuationSubring.primeSpectrumOrderEquiv`, the isomorphism gives the inclusion-reversing bijection
`Δ ↦ {x ∈ K : |x| < δ for all δ ∈ Δ}` from the convex subgroups of `Γ_V` onto the prime ideals of `V`
(Aschenbrenner, van den Dries and van der Hoeven, *Asymptotic Differential Algebra and Model Theory
of Transseries*, 2017, Lemmas 3.1.4 and 3.1.5, p. 98, and §3.4, p. 134, for the valuation ring and
the maximal ideal of the coarsening by `Δ`; page numbers of arXiv:1509.02588v7). Route: for `x ∈ S`,
either `x` is a unit of `S`, with `|x| ∈ Δ_S`, or `x` lies in the maximal ideal of `S`, which is
contained in that of `V`, so `|x| < 1`; conversely `|x| ≤ |u|` for a unit `u` of `S` puts `x/u` in
`V ⊆ S`. So `S = S_(Δ_S)`. For a convex subgroup `Δ`, `S_Δ` is a ring containing `V` because `Δ` is a
subgroup containing `1`, and its units are the `x` with `|x| ∈ Δ`, because `δ′⁻¹ ≤ |x| ≤ δ` with
`δ, δ′ ∈ Δ` puts `|x|` in `Δ` by convexity; so `Δ_(S_Δ) = Δ`. Both maps keep inclusion.

- `S_Δ` is `V` for `Δ = 1` and `K` for `Δ = Γ_V`.
- The units of `S_Δ` are the `x ≠ 0` with `|x| ∈ Δ`.
- `S_Δ` is the valuation subring of the coarsening of the valuation of `V` by `Δ` (Tau Ceti
  `Valuation.coarsenByUnits`): `|x| ≤ δ` for some `δ ∈ Δ` exactly when `|x| ≤ 1` or `|x| ∈ Δ`.
- The valuation subrings of `K` containing `V` form a chain under inclusion, as the convex
  subgroups of `Γ_V` do.

*Needs:* §5.1; Mathlib `ValuationSubring.ValueGroup`, `ValuationSubring.mapOfLE`,
`ValuationSubring.idealOfLE`, `ValuationSubring.primeSpectrumOrderEquiv`; Tau Ceti
`ValuationSubring.convexKerMapOfLE`, `TauCeti.ConvexSubgroup`, `Valuation.coarsenByUnits`.

**Checks.**
- For the composite valuation on `ℚ_p((t))` of §5.1, with value group `ℤ × ℤ` ordered
  lexicographically, the convex subgroups are `1`, the subgroup of the values `(0, k)` and the whole
  group, and the overrings are the composite, `ℚ_p[[t]]` and `ℚ_p((t))`; the units of `ℚ_p[[t]]` are
  the series with nonzero constant term, whose values are the `(0, k)`.
- The trivial valuation subring `K` has one convex subgroup and one overring.
- Convexity is needed: in the value group of `ℤ_(p) ⊆ ℚ`, the subgroup of the even powers of `|p|`,
  which is not convex, gives by the formula of `S_Δ` the field `ℚ`, the same ring as the whole value
  group; without convexity the inverse is not injective.
