# Review of ModularCovariantDifferentialEquations (pull request #5007 at 43f2184)

**Verdict:** needs changes

**Summary.** Needs changes, for two reasons that are not about the mathematics of the layers: the folder has no `Suggested.lean`, although its headline theorems (the Wronskian's weight and multiplier, its non-vanishing, the cofactor annihilator) can be stated against the pinned libraries today, and the ρ-stability of the value span is stated here a third time, after ModularFormsPartII §7.3 on main and the open VectorValuedModularFunctions §1.2. Every formula, weight, sign and Check I recomputed is correct, and Gannon's text supports each locator. There are two small corrections and three format notes; one question on sourcing is left to the human reviewers.

## R01 (P2) — The folder has no `Suggested.lean`, and the headline theorems are statable at the pins

A roadmap's acceptance test is its `Suggested.lean`; without it nothing fixes the signatures the finished work is checked against, and the ten interface names in the prototypes table point at no declaration. The folder holds only `README.md` and `metadata.toml`, and the description says no Lean file is added.

The carriers exist. With `Derivative.serreDerivative` (`Mathlib/NumberTheory/ModularForms/Derivative.lean`), the weight-`k` slash and `Matrix.det`, the following elaborates at the pins with `sorry` as the only warning (imports `Mathlib.NumberTheory.ModularForms.Derivative`, `Mathlib.LinearAlgebra.Matrix.Determinant.Basic`, `Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs`):

```lean
noncomputable def serreIter (k : ℤ) : ℕ → (ℍ → ℂ) → (ℍ → ℂ)
  | 0, f => f
  | j + 1, f => serreDerivative (k + 2 * j) (serreIter k j f)
noncomputable def wronskian {s : ℕ} (k : ℤ) (F : Fin s → ℍ → ℂ) (τ : ℍ) : ℂ :=
  (Matrix.of fun i j : Fin s => serreIter k j (F i) τ).det
theorem wronskian_slash {s : ℕ} (k : ℤ) (Γ : Subgroup SL(2, ℤ)) (ρ : Γ →* GL (Fin s) ℂ)
    (F : Fin s → ℍ → ℂ) (hF : ∀ i, MDiff (F i))
    (hρ : ∀ (γ : Γ) i, (F i) ∣[k] (γ : SL(2, ℤ)) = fun τ => ∑ j, (ρ γ : Matrix _ _ ℂ) i j * F j τ)
    (γ : Γ) : (wronskian k F) ∣[(s : ℤ) * (k + s - 1)] (γ : SL(2, ℤ)) =
      fun τ => Matrix.det (ρ γ).val * wronskian k F τ := by sorry
theorem wronskian_ne_zero {s : ℕ} (k : ℤ) (F : Fin s → ℍ → ℂ) (hF : ∀ i, MDiff (F i))
    (hli : LinearIndependent ℂ F) : wronskian k F ≠ 0 := by sorry
```

The smallest repair is a `Suggested.lean` stating §3.1 (weight `s(k+s−1)`, multiplier, non-vanishing under independence), the annihilation `L_F f_i = 0` of §3.2 with leading coefficient `W`, and, if you find a clean form, the leading-exponent statement of §3.5; its module docstring names whatever is not statable (the bundled weak-form map of §1.3 needs the carrier of QSeriesPartitionsAndMockModularForms §8.1, which the library does not have). No statement beyond the headlines is needed.

## R02 (P2) — The ρ-stability of the value span has three owners

§2.2 (line 159) sets "Prove it is ρ-stable" as a target for `U = span{F(τ)}`. ModularFormsPartII §7.3 on main already lists "The span of the values `F(τ)` is ρ-stable" in its API (full group, `ρ(−I)=1`, semisimple `ρ(T)`), and the open VectorValuedModularFunctions §1.2 states it for exactly this roadmap's setting (finite-index Γ, any ρ, integral k) together with the central compatibility that §1.2 here uses at line 80. An implementer would build the same lemma twice, and neither text names the other.

Keep in §2.2 what is new (closure of U under the covariant derivative, restriction of ρ and of the cusp expansions to U, independence of the s coordinates) and cite an owner for the stability: ModularFormsPartII §7.3 for the full group, and for finite-index Γ either VectorValuedModularFunctions §1.2 (then name that roadmap in the supplier table and in the description, since it is still open) or keep the statement here with one clause saying how it extends §7.3. The `F=(1,0,0)` in `1⊕σ` Check is also ModularFormsPartII §7.3's and §7.13's example and would carry that citation.

## C01 — The README names no statement or roadmap that will use these interfaces

The summary says the roadmap "supplies the modular-covariant differential interfaces" but no section says for what: no downstream consumer and no target theorem beyond the layers themselves. The nearest candidate, PrincipalPartsOfVectorValuedModularForms §2.5, uses the scalar Serre derivative directly and is described at line 301 as distinct. One sentence naming the intended use (for instance Mason's Wronskian bound on weights, which Gannon derives from Lemma 2.2(a) for the lower bound (42) of his §3.4, or the cyclic monic equations of Gannon p.21) would let a reader judge whether §3.5 and Layer 4 have the right shape.

## C02 — Several `*Needs:*` lines name library facts by topic, not by declaration

"Mathlib Taylor/Laurent termwise differentiation and normally convergent products" (§1.3), "scalar meromorphic quotient and identity principles; cusp Laurent division" (§3.3), "scalar removable-singularity" (§3.4) and "the existing logarithmic solution interfaces" (§3.5) cannot be checked at the pin as written. Name them: for instance `Complex.hasSum_deriv_of_summable_norm` and `Complex.differentiableOn_tsum_of_summable_norm` (`Mathlib/Analysis/Complex/LocallyUniformLimit.lean`) for §1.3, `TauCeti.regularSingular_log_solution` and `TauCeti.existsUnique_regularSingular_log_coeff` for §3.5. A Laurent-series (two-sided) termwise statement I did not find under those names; if it is missing, say that the adapter is proved here.

## N01 — The ten names in "Mathematical interface prototypes" are in code font but declared nowhere; write them in prose as proposed names, or declare the headline ones in `Suggested.lean` (R01).

## N02 — Process wording to make timeless: "the directly read Gannon edition; no unchecked Mason proof is treated as an implementation receipt" (References), "not treated as already formalized because their source gives a sketch", "the bounded adapters to implement".

## N03 — The table under "Ownership and dependency DAG" is headed "Supplier / Consumed contract", but the two ModularFormsPartII rows consume nothing (no `*Needs:*` line cites §§7.6–7.12); mark them as ownership boundaries.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| 1.1 Leibniz `∂_(a+k)(fF)` | expand both sides | `D(fF) − (a+k)/12·E₂fF` = `(Df − a/12 E₂f)F + f(DF − k/12 E₂F)`; Mathlib `serreDerivative_mul` has the same form | true |
| 1.1 intertwiner | non-invertible P, k=0 constant | holds for every constant linear P; `∂₀(const)=0` | true |
| 1.2 covariance | weight count; −I | `serreDerivative_slash_equivariant`: `∂_k F ∣[k+2] γ = ∂_k(F ∣[k] γ)`; `(−1)^(k+2)=(−1)^k` | true; Gannon (15), p.7 |
| 1.3 coefficient rule | Δ (k=12,h=1,r=0); a(−2)=1,a(−1)=0,k=4; cusp form n=0 | `−(k/12)E₂ = −k/12 + 2kΣσ₁(m)q^m`; Δ: b(1)=0, b(2)=−24+24=0; b(−1)=2·4·σ₁(1)=8; b(0)=0 | true |
| 1.3 h-scaling | h=2 | `D q_h^(n+r) = ((n+r)/2) q_h^(n+r)` | true |
| 2.1 iterates | j=2; E₄, E₆ | weight k+4; `serreDerivative_E₄ = −E₆/3`, `serreDerivative_E₆ = −E₄²/2` at the pin | true |
| 2.2 value span | F=(1,0,0), k=0; s=0 | `ρ(γ)F(τ)=(cτ+d)^(−k)F(γτ)∈U`; ambient 3×3 matrix has two zero rows; empty det = 1 | true; duplicated (R02) |
| 3.1 Wronskian weight | s=1,2,3 | `Σ_{j<s}(k+2j) = s(k+s−1)`: k, 2k+2, 3k+6 | true; Gannon Lemma 2.2(a): `(d+w−1)d`, det ρ |
| 3.2 cofactor weights, sign | s=1; l=s | `Σ_{j≤s}(k+2j) − (k+2l) = s(k+s+1) − 2l`; at l=s gives `s(k+s−1)`; s=1: `f∂y − (∂f)y`; first-row convention gives `−f∂y+…` | true; Gannon's `h_d=Wr` off by `(−1)^d` |
| 3.3 monic coefficients | weight | `s(k+s+1)−2l − s(k+s−1) = 2(s−l)`, multiplier cancels | true |
| 3.4 refinement | F=E₄ | `h₀ = −∂₄E₄ = E₆/3`, `b₀ = E₆/(3E₄)`, pole where E₄=0≠E₆ | true |
| 3.5 indicial polynomial | k=0,s=2; k=12,s=1; s=2 general | `P₂=X(X−1/6)`; `P₁=X−1`, Δ has exponent 1; `X²+u₁(0)X+u₀(0)` with `u₁(0)=b₁(0)−(2k+2)/12`, `u₀(0)=k(k+2)/144 − k b₁(0)/12 + b₀(0)` equals `I_L` | true |
| 3.5 Frobenius transport | s=2 | `θ²=q²y''+qy'` gives `y''+(1+u₁)/q·y'+u₀/q²·y`; matches `Q(α)=α(α−1)+f₀α+g₀` of `RegularSingularPoint.lean` | true |
| Layer 4 jets | s=1 | leading coefficient `(2πi)^(−s)`; jet matrix at τ₀ is C(τ₀), invertible iff W(τ₀)≠0 | true |
| R01 probe | a probe copy outside the folder | `wronskian_slash`, `wronskian_ne_zero` elaborate; `sorry` only | statable |

- Downstream use: Wronskian law (3.1), 5 clauses: F and automorphy → QSeriesPartitionsAndMockModularForms §8.1 (in Lean, plain hypotheses); `∂_k` → Mathlib `Derivative.serreDerivative`; iterates → §2.1; U and basis → §2.2; det → Mathlib.
- Downstream use: monic annihilator (3.2–3.3), 4 clauses: W → §3.1; cofactors → Mathlib determinant expansion; quotient → §3.3; domain Ω → §3.3.
- Downstream use: cusp indicial root (3.5), 4 clauses: exact monic operator → hypothesis (or §3.4); coefficient expansions → hypothesis; E₂ expansion → Mathlib `EisensteinSeries.hasSum_qExpansion_E2`; shifted expansion of y → hypothesis. The README names no consumer (C01).
- Source locators checked against the text: 7 (Gannon Definitions 2.1 and 2.2, pp.5–6; §2.4 equation (15); Lemma 2.2(a), p.7; Lemma 2.2(b) and (16), pp.7–8; the cyclic class, p.21; reference [24]); Gannon2013 lines 209, 249, 304, 313, 327–340, 926–929, 1830.
- Library declarations opened at the pin: 14 (`serreDerivative`, `_add`, `_smul`, `_mul`, `_mdifferentiable`, `_slash_equivariant`, `serreDerivativeMF`, `isBoundedAtImInfty_serreDerivative` in `Mathlib/NumberTheory/ModularForms/Derivative.lean`; `hasSum_qExpansion_E2`; `serreDerivative_E₄/E₆`; `TauCeti.IsWeakForm`, `exists_modularForm_coe_eq_iff`; `le_radius_ofScalars_of_regularSingular`, `regularSingular_solution`; `exists_hasFPowerSeriesOnBall_hasDerivAt_clm_apply_add`, `eqOn_of_hasDerivAt_clm_apply_add`).
- Cross-roadmap citations resolved: QSeriesPartitionsAndMockModularForms §§8.1, 8.4a and ModularFormsPartII §§7.6–7.12 on main; PrincipalPartsOfVectorValuedModularForms §2.5 at its open head.
- Dependency check: `depcheck: 34 roadmaps, 157 edges, 0 problem(s)`; no UPWARD or CYCLE line. The roadmap is in the merge order after both suppliers.
- Elaboration: there is no `Suggested.lean` to elaborate (R01); the probe statements elaborate.
- Overlap check: read PrincipalPartsOfVectorValuedModularForms, VectorValuedModularFunctions, ModularRepresentationCertificates, ModularFormsPartII; the value span and its ρ-stability are shared with ModularFormsPartII §7.3 (owner, full group) and VectorValuedModularFunctions §1.2 (R02); the minimal operator in x stays with ModularFormsPartII §7.8 and the right-matrix recurrence with PrincipalPartsOfVectorValuedModularForms §2.5, both correctly left there.
- Source independence: 6 passages compared with 1 source (Gannon2013), none shared; largest share Gannon2013, all 9 source locators; contents compared with Gannon2013 (§§1–4): independent, the layers draw only on §2.2, §2.4 and one paragraph of §3.4.
- Research link: Layers 2–3 are the modular Wronskian and its differential equation of Mason (2007) as restated in Gannon (2013), Lemma 2.2, which Gannon uses for the weight bound (42) of §3.4 and the cyclic class of p.21; rests on Gannon's text as read. Mason's paper was not read.

## Not verifiable

- Mason, IJNT 3 (2007) 377–390: not read; the README cites it as background only and rests no statement on it.
- Ownership against open pull requests was checked for the modular-forms neighbours named above; a repository-wide text search of all open heads failed on one unresolvable head and was not completed.

## Source issues

- **Misprint** in Gannon2013 at Lemma 2.2(b), equation (16), printed p.8: the source says the leading coefficient of the determinant with the y-row first is the Wronskian; it should be `(−1)^d` times the Wronskian for that row order; affects nothing.

## For the human reviewers

- Sourcing: every source locator is to one preprint (Gannon, arXiv:1310.4458v1). The finite-index-subgroup statements, §3.5 and Layer 4 are derived in the README with no published source; Mason 2007 is cited unread (README, References).
