### 2.27 Cohomology of henselian local rings with arbitrary coefficients

Let `R` be a henselian local ring with residue field `κ` and `i : Spec κ → Spec R` the closed point.
Prove: for every bounded-below complex `K` of abelian sheaves on `(Spec R)_ét` and every `q`, restriction
`H^q(Spec R, K) → H^q(Spec κ, i⁻¹K)` is an isomorphism, with no torsion hypothesis on `K`. Here `i⁻¹` is
the inverse image of étale sheaves (§2.1): for the sheaf of points of a group scheme `G` of finite
presentation over `R`, the stalk of `i⁻¹G` at a separable closure of `κ` is `G` of the strict
henselization of `R`, not `G` of the separable closure. Route: finite étale `R`-algebras correspond to
finite étale `κ`-algebras (§0.14); for `L/κ` finite separable let `R_L` be the corresponding local
`R`-algebra. Every étale neighbourhood of the closed geometric point `x̄` is dominated by some
`Spec R_L`, so the stalk is `F_x̄ = colim_L F(R_L)`, and the sheaf condition for the Galois coverings
`Spec R_L → Spec R` gives `Γ(Spec R, F) = (F_x̄)^G = Γ(Spec κ, i⁻¹F)` for `G = Gal(κ^s/κ)` (§2.15,
`etale_galois_comparison`; Stacks, Lemma 59.82.6 (09ZH), in degree zero). For `F` injective,
`H^q(G, F_x̄) = colim_L H^q(Gal(L/κ), F(R_L))` is a colimit of Čech groups of `F` for those coverings,
zero for `q > 0`; so global sections on `Spec R` factor as the exact functor `i⁻¹` followed by global
sections on `Spec κ`, `i⁻¹` carries injectives to acyclics, and the statement follows for bounded-below
complexes by the hypercohomology spectral sequence. For `R` strictly henselian it is Tau Ceti's
vanishing `CommRingCat.isZero_rightDerived_sheafSections_localClosedPoint_succ` (Stacks, Lemma 59.55.1
(03QO)); for torsion sheaves it is §2.15's `gabber_affine_proper_base_change` (Stacks, Theorem 59.82.7
(09ZI)).

*Needs:* §0.14, §2.1, §2.15; Tau Ceti `CommRingCat.isZero_rightDerived_sheafSections_localClosedPoint_succ`.

**Checks.**
- For `R = κ` a field, `i` is the identity and so is restriction.
- For `R = ℤ_p`, `q = 1` and `K = 𝔾_m`, `H¹(Spec ℤ_p, 𝔾_m) = Pic ℤ_p = 0 = H¹(Spec 𝔽_p, i⁻¹𝔾_m)`; in
  degree zero both sides are `ℤ_p^×`, while the sheaf `𝔾_m` of `Spec 𝔽_p` would give `𝔽_p^×`, so `i⁻¹`
  and not the residue sheaf is meant.
