### 8.5 Valuation p-bases of function fields

Let `k` be a field, `F ⊇ k` a field of finite transcendence degree over `k`, and `W` a valuation
subring of `F` containing `k`, so that the valuation is trivial on `k`, its value group is `Γ_F` and
its residue field `κ_F ⊇ k`. Prove:

- (a) `F/k` is without transcendence defect (§8.1) exactly when `trdeg_k gr_v F = trdeg_k F`, for the
  graded ring `gr_v F` of LocalFieldsRamificationPartII §5.7.
- (b) If `F/k` is a function field (finitely generated) and `k` is perfect of characteristic `p`, then
  `F/k` is without transcendence defect exactly when `F` has a valuation p-basis (§2.7), exactly when
  `F` is inseparably defectless. A valuation p-basis then has `trdeg(F/k)` members, is a separating
  transcendence basis of `F/k`, and can be chosen with all entries in any finitely generated
  `k`-subalgebra with fraction field `F`.

Route: (a) By LocalFieldsRamificationPartII §5.7(c), `trdeg_k gr_v F = rr(Γ_F) + trdeg_k κ_F`, and over
the trivially valued `k` the condition of §8.1 is `trdeg(F/k) = rr(Γ_F) + trdeg_k κ_F`. (b) If `F/k` is
without transcendence defect, §8.1 makes `Γ_F` finitely generated, hence `ℤ^ρ`, and `κ_F` finitely
generated over `k` of transcendence degree `τ`, with `ρ + τ = trdeg(F/k)`. Over the perfect `k`,
`[κ_F : κ_Fᵖ] = p^τ` and `[F : Fᵖ] = p^(ρ+τ)` (DerivedDeRhamCohomology §0.27(f)), while `(Γ_F : pΓ_F) = p^ρ`;
so `F` is inseparably defectless by §2.5. Conversely, `(Γ_F : pΓ_F) ≤ p^(rr(Γ_F))` for a torsion-free
group of finite rational rank, and `[κ_F : κ_Fᵖ] ≤ p^(trdeg_k κ_F)` (DerivedDeRhamCohomology §0.27(f)), so
inseparable defectlessness gives `p^(trdeg(F/k)) = [F : Fᵖ] ≤ p^(rr(Γ_F) + trdeg_k κ_F)`, and the
Abhyankar inequality (LocalFieldsRamificationPartII §5.3) forces equality. The equivalence with a
valuation p-basis is §2.7(c), which also places its entries in the given subalgebra; a p-basis of `F`
has `trdeg(F/k)` members and is a separating transcendence basis by DerivedDeRhamCohomology §0.27(f).

*Needs:* §§2.5, 2.7 and 8.1; LocalFieldsRamificationPartII §§5.3 and 5.7; DerivedDeRhamCohomology
§0.27.

**Checks.**
- `𝔽_p(t, s)/𝔽_p` with `s` as in the Conventions has transcendence defect and no valuation p-basis:
  `rr = 1`, residue transcendence degree `0`, transcendence degree `2`.
- `𝔽_p(t)` with the `t`-adic valuation over `𝔽_p`: no transcendence defect, valuation p-basis `t`, a
  separating transcendence basis; the Gauss valuation of `𝔽_p(x)` over `𝔽_p`, with residue field
  `𝔽_p(x̄)`, has the valuation p-basis `x`, a unit.
- Perfectness of `k` is needed in (b): over `k = 𝔽_p(u)` with the trivial valuation on `F = k(t)` and
  the `t`-adic valuation, `F/k` has no transcendence defect, but a valuation p-basis has two members,
  `u` and `t`, while `trdeg(F/k) = 1`.
