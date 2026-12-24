### 6.6 Maximal subfields of henselian valuation rings

State `bijective_residue_iff_maximal`: let `O` be a henselian valuation ring of `K` whose residue
field `κ` has characteristic zero. A subfield `C` of `K` contained in `O` is a coefficient field of
`O`, that is, the residue map restricted to `C` is a bijection onto `κ`, if and only if `C` is maximal
among the subfields of `K` contained in `O`. Hence every subfield of `K` contained in `O` lies in a
coefficient field (Aschenbrenner, van den Dries and van der Hoeven, *Asymptotic Differential Algebra
and Model Theory of Transseries*, 2017, Proposition 3.3.8 with Lemma 3.3.9, p. 117, proof p. 118;
page numbers of arXiv:1509.02588v7). The residue map is injective on every subfield of `O`, because
the nonzero elements of such a subfield are units of `O`. A coefficient field `E` is therefore
maximal: a subfield `E′ ⊇ E` contained in `O` maps injectively onto `κ`, so `E′ = E`. Conversely, let
`C` be maximal, with image `C̄` in `κ`. The residue field is algebraic over `C̄`: for `x ∈ O` with
residue transcendental over `C̄`, every nonzero `g(x)`, `g ∈ C[X]`, has a nonzero residue and is a
unit of `O`, so `C(x) ⊆ O`, against maximality. And `κ = C̄`: for `ξ ∈ κ` with minimal polynomial `μ`
over `C̄`, which is separable in characteristic zero, the monic lift `f ∈ C[X]` of `μ` has, by
henselianity, a root `y ∈ O` with residue `ξ`; then `C[y]` is a field, as `y` is algebraic over `C`,
it lies in `O`, and maximality gives `y ∈ C`. The last clause is Zorn's lemma on the subfields of `K`
contained in `O` that contain a given one, the union of a chain being an upper bound. *Needs:* 6.1;
Mathlib `HenselianLocalRing`, `HenselianLocalRing.TFAE`, `IsLocalRing.ResidueField`,
`IsLocalRing.residue`, `Maximal`, `zorn_le_nonempty₀`, `Subfield.mem_iSup_of_directed`.

- a subfield of `O` is a coefficient field exactly when it is maximal among the subfields of `K`
  contained in `O`, when `O` is henselian of residue characteristic zero;
- every subfield of `K` contained in such an `O` lies in a coefficient field.

**Checks.**

- `K = ℚ((t))`: `ℚ` is the only subfield of `ℚ[[t]]`; it is maximal and a coefficient field.
- In `ℚ(s)((t))` the subfields `ℚ(s)` and `ℚ(s + t)` of `ℚ(s)[[t]]` are both maximal, both being
  coefficient fields (6.1, Checks).
- Henselianity is needed: for `O` the localisation of `ℚ[x]` at `x² − 2` in `ℚ(x)`, with residue field
  `ℚ(√2)`, the only subfield of `ℚ(x)` contained in `O` is `ℚ`. A nonconstant element `h ∈ O` has an
  algebraic residue, and the minimal polynomial `q` over `ℚ` of that residue makes `q(h)` a nonzero
  element of the maximal ideal, whose inverse is not in `O`. So `ℚ` is maximal but does not map onto
  `ℚ(√2)`; this `O` is not henselian, `X² − 2` having the simple residual root `x̄` and no root in
  `ℚ(x)`.
- Residue characteristic zero is needed: in `K = 𝔽_p(s)((t))` with `O = 𝔽_p(s)[[t]]`, henselian with
  residue field `𝔽_p(s)`, a nonzero `g ∈ 𝔽_p[X]` has `g(s^p + t)` with residue `g(s^p) ≠ 0`, so the
  field `𝔽_p(s^p + t)` lies in `O` and hence in a maximal subfield `C`. If some `y ∈ C` had residue
  `s`, then `y^p` and `s^p + t` would be elements of `C` with the same residue, so `y^p = s^p + t`;
  but every `p`-th power in `K` is a series in `t^p`. So `C` is maximal and not a coefficient field,
  and `𝔽_p(s^p + t)` lies in no coefficient field, although `𝔽_p(s)` is one.
