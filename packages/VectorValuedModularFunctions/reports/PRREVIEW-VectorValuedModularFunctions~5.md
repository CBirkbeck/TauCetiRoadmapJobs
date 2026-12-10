# Review of VectorValuedModularFunctions (pull request #4974 at 056bf0c)

**Verdict:** accepted

**Summary.** Accepted: this folder is ready for a human's final approval. The one finding of the previous review is repaired: the finite-coefficient comparison of §4.2 is now stated in `Suggested.lean`, and I checked that statement clause by clause against the pinned weak-form, Laurent and Sturm declarations and found it true as written. There is one small correction (a width identification the README asks to be established is already a Mathlib lemma) and one format note, neither blocking. Two cited texts could not be read and are listed for the human reviewers.

## C01 — The identification `w∞ = N` that §4.2 asks to be established is already in Mathlib

"Establish this identification for the mapped subgroup used by Sturm" (§4.2, second paragraph, line 209). Mathlib at the pin has `CongruenceSubgroup.strictWidthInfty_Gamma (N : ℕ) : strictWidthInfty (Gamma N : Subgroup (GL (Fin 2) ℝ)) = N` in `Mathlib/NumberTheory/ModularForms/Cusps.lean`, which is exactly the strict width at infinity of the image of Γ(N) that `ModularForm.sturm_bound_finiteIndex_SL2Z` uses. An implementer reading the sentence would prove it again. Cite the lemma in the sentence and in the *Needs:* line of §4.2 instead of asking for the identification; the caution that a period alone does not determine the strict width can stay.

## N01 — Wording in the Lean file

The module docstring says the augmented principal-part headline "is not statable with a native fixed-gauge cusp-coefficient carrier"; what is meant is that it is not statable because no such carrier exists at the pins (the next sentences say so). It also no longer says that this file is not the roadmap. In `compare_via_scalar_sturm`, `hweight` is harmless but not needed for truth (for `k + 12m < 0` the cleared difference is a modular form of negative weight, hence zero); a clause in the docstring saying it is kept to match §4.1 would stop a reader looking for where it is used.

## Verified sound

Previous findings at this head. R01 (§4.2 absent from `Suggested.lean`): repaired, `compare_via_scalar_sturm` is stated from the automorphy equation for ρ, component holomorphy, all-cusp growth, `Gamma N ≤ Γ`, `ρ = 1` on Γ(N), all-cusp boundedness of `Δ^m(F−G)` and coefficients on `−mN ≤ ℓ ≤ B − mN`; the docstring now says "The general augmented principal-part headline is not statable … the missing carrier is the general representation-dependent actual-exponent-zero datum". C01 (consumer notation in §2.2): repaired, "Let L be a finite parameter index set … `R_P:ℂ^K→ℂ^P` be coordinate restriction … `u_P(F)=(D R_P C_key)p+D R_P k₀`". C02: repaired, "realification is an optional consumer and is not an input here". C03: repaired, "when `-I∈Γ`; otherwise take `U=V`". C04: repaired, the description opens "Adds VectorValuedModularFunctions, a four-layer roadmap" and lists the suppliers. N01: repaired (process sentences and pinned web links gone). N02: repaired (both Lean names stand in §3.1 and §4.2; the other interfaces are in prose). N03: repaired ("The equal-key injectivity statement alone additionally uses §§3.1–3.2"; "The zero compatible subspace").

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 scalar agreement | trivial ρ, dim 1; `F=1`; `Δ⁻¹`; V=0 | `IsWeakForm` fields: `MDiff`, `f∣[k]γ=f` on Γ, `f∣[k]g=O(exp(C·Im τ))` all g; bounded slashes ⇔ `exists_modularForm_coe_eq_iff`; `Δ⁻¹` weight −12 | agrees | none |
| 1.2 central compatibility | k odd with ρ(−I)=1; k=1, ρ(−I)=−1; `F=(1,0)`; F=0 | γ=−I: `(cτ+d)^k=(−1)^k`, γτ=τ, so `ρ(−I)F=(−1)^k F`; odd k, ρ(−I)=1 gives F=−F=0 | true | none |
| 1.3 invariant forms | `diag(2,1/2)`; trivial ρ; stable U | `H(Mv,Mv)=4H(v,v)` on the 2-eigenvector; `U^⊥` stable since `ρ(γ)⁻¹U=U` | true | none |
| 1.4 norm comparison | d=0,1,2; H=diag(1,9), P=diag(1,3); `−I∉Γ` | `m‖x‖₂²≤x*Hx≤M‖x‖₂²`, `‖x‖∞≤‖x‖₂≤√d‖x‖∞`; `H'=diag(1,1/3)·diag(1,9)·diag(1,1/3)=I`; Γ(3): U=V | both chains hold | none |
| 2.1 shifted expansion | M=i, M=2, Jordan block, M=1 | `exp(2πi/4)=i`; `exp(2πi·(−i log 2/2π))=2`, Re r=0; `(τ/w+1,1)=[[1,1],[0,1]](τ/w,1)` | true | none |
| 2.2 key, reindexing, affine identity | r=0, r=1/4; λ=−1 trivial ρ; P=K, P=∅; D=I | r=0: n≤0; r>0: n≤−1; `b(m)=a(m+c)`, m≤0 ⇔ n≤c; `D R_P(C p+k₀)=(D R_P C)p+D R_P k₀` by linearity | true; matches PrincipalPartsOfVectorValuedModularForms (`c=λ−r`) | none |
| 3.1 bounded unitary weight zero, and its Lean form | maximum inside; at a cusp; V=0; trivial ρ | `|H(F,v)|≤H(v,v)` with equality at τ₀ ⇒ F=v; `H(F_c(τ+w),v)=H(F_c,M⁻¹v)=H(F_c,v)`; unitary M: bounded ⇔ no negative exponent | true; Lean equals README | none |
| 3.2 augmented principal part | constants 0, 1; `V^Γ=0`; one cusp class | difference is c ∈ V^Γ; its weight-zero slash at every δ is c; exponent-zero vector is c | true | none |
| 3.2 contrast with `P_λ` | trivial ρ, λ=1, −1 | Gannon p.11: λ=1 injective not onto, λ=−1 kills constants | README's description correct | none |
| 4.1 pole clearing | N=1,2,3; m=0 | every cusp of Γ(N) has strict width N; `Δ∣[12]δ=Δ`, `Δ=q_N^N(1+…)`; `m·N≥p_c` clears; weight k+12m | true | none |
| 4.2 finite test, and `compare_via_scalar_sturm` | d=0; N=1; k=0,m=0; k=−12,m=1; K<0 | d=0: trivial; k=0,m=0: B=0, ℓ∈[0,0]; k=−12,m=1,N=1: K=0, B=0, ℓ∈[−1,−1]; product degree n≤B uses ℓ≤n−mN; below −mN zero by `hpole` at g=1; order>B ⇒ `sturm_bound_finiteIndex_SL2Z` | true; cutoff in ℤ; slash sign `F(γτ)(cτ+d)^(−k)=ρ(γ)F(τ)` matches Conventions | C01, N01 |
| Examples | F=1; E₄; η² | `1+240q+2160q²`; `(1−q−q²+…)²=1−2q−q²+…`; ρ(T)=`exp(2πi/12)`; `(−1)^1·ρ(−I)=1` | true | none |

Downstream use: finite-coefficient comparison (§4.2; from the summary and ModularRepresentationCertificates, which cites §4), 8 clauses: ρ on Γ → `Γ →* GL (Fin d) ℂ`; `Γ(N) ≤ Γ`, ρ trivial on Γ(N) → hypotheses; automorphy → Mathlib slash `∣[k]`; holomorphy → `MDiff`; growth → the field `exists_isBigO_exp` of `TauCeti.IsWeakForm`; pole clearing → `IsBoundedAtImInfty` with `TauCeti.exists_modularForm_coe_eq_iff`; bound B → `ModularForm.sturm_bound_finiteIndex_SL2Z` with `CongruenceSubgroup.strictWidthInfty_Gamma`; coefficients → `TauCeti.UpperHalfPlane.laurentQExpansion`, `laurentQExpansion_mul`, `laurentQExpansion_sub`, `laurentQExpansion_coeff_eq_zero_of_lt_neg`.

Downstream use: bounded unitary weight-zero constancy (§3.1), 5 clauses: V → Mathlib `InnerProductSpace`, `FiniteDimensional`; finite index → `Subgroup.FiniteIndex`; unitary ρ → `V ≃ₗᵢ[ℂ] V`; holomorphy → `MDifferentiable`; all-cusp boundedness → `atImInfty` for every `g : SL(2, ℤ)`.

Downstream use: augmented principal-part injectivity (§3.2; cited by PrincipalPartsOfVectorValuedModularForms, ModularRepresentationCertificates, CertifiedModularFunctionComputation), 6 clauses: Γ, ρ → Conventions; carrier and growth → QSeriesPartitionsAndMockModularForms §8.1; invariant H → §1.3; real shifts and expansion → §2.1 with QSeries §8.4a; polar part and exponent-zero vector → §3.2, §2.2; constancy → §3.1 with FuchsianOrbifolds §§3.3–3.5, 4.1–4.3. Not statable at the pins: QSeriesPartitionsAndMockModularForms' `Suggested.lean` on main declares no vector-valued cusp-coefficient carrier, as the docstring says.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | QSeriesPartitionsAndMockModularForms §8.1 | yes, main | yes | spaces `A_k(Γ,ρ)`, growth, holomorphic and cusp subspaces, recovery of native `ModularForm` at integral weight |
| 1.4 | CertifiedFourierApproximation §3.1 | yes, open head | yes | pointer for callers only; "not an input here" |
| 2.1 | QSeriesPartitionsAndMockModularForms §§8.1, 8.4a | yes, main | yes | width w, logarithm with `0≤Re<1`, holomorphic slashes, Jordan factors; cites the same Knopp–Mason locators |
| 2.2 | CertifiedModularFunctionComputation §3.5 | yes, open head | yes | named as consumer only |
| 2.2 | PrincipalPartsOfVectorValuedModularForms | yes, open head | yes | conventions of `P_λ`; its text gives the same reindexing `b_i(m)=a_i(m+λ_i−r_i)` |
| 3.1 | FuchsianOrbifolds §§3.3–3.5, 4.1–4.3 | yes, main | yes | horodiscs, q-coordinate, bounded extension, compact connected carrier for cofinite groups, atlas |
| Examples | ModularFormsPartII §7.3; ModularForms §0.2 | yes, main | yes | boundary and eta law |

Overlap check: read ModularCovariantDifferentialEquations, PrincipalPartsOfVectorValuedModularForms, ModularRepresentationCertificates (open), ModularFormsPartII, NoncongruenceModularForms, ModularForms (main). Value-span stability and central compatibility for finite-index Γ: this roadmap §1.2 (ModularCovariantDifferentialEquations and ModularRepresentationCertificates cite it); ModularFormsPartII §7.3 owns the full-group case with ρ(−I)=1. Exponent-dependent `P_λ`: PrincipalPartsOfVectorValuedModularForms; the actual-nonpositive key and its injectivity: this roadmap §2.2, §3.2. Local integer-lift transport: this roadmap §2.2. Carrier and cusp expansions: QSeriesPartitionsAndMockModularForms §§8.1, 8.4a. Pole clearing by Δ for scalar weak forms: ModularFormsPartII §1.4 and the Tau Ceti declarations, consumed in §4.1. NoncongruenceModularForms, ModularForms: nothing shared beyond the eta law of ModularForms §0.2.

Dependency check output: `depcheck: 34 roadmaps, 159 edges, 0 problem(s)`; no UPWARD or CYCLE line.

- Source locators checked against the text: 12 (Gannon §2.2 exponent p.6, §3.2 p.10, (23) p.10, Theorem 3.2 p.11, the two examples p.11, §3.5 p.24, Gan13 lines 262–267, 444–478, 1047–1052; Knopp–Mason §2.2 p.4, Lemma 2.1 p.4, Theorem 2.2 and Lemma 2.3 p.5, (12)–(13) p.6, §2.3 p.6, KM09 lines 172, 200, 220, 233, 280, 357–381).
- Library declarations opened at the pin: 20 (`TauCeti.IsWeakForm`, `IsWeakForm.mul`, `isWeakForm_iff_meromorphicAt_cuspFunction`, `exists_modularForm_coe_eq_iff`, `isWeakForm_discriminant_zpow`, `isWeakForm_iff_exists_modularForm_coe_eq_mul_discriminant_pow`; `ModularForm.sturm_bound_finiteIndex_SL2Z`; `discriminant_slash`; `laurentQExpansion`, `laurentQExpansion_mul`, `_pow`, `_sub`, `laurentQExpansion_coeff_eq_zero_of_lt_neg`; `isCofinite_psl2zToPSL2RRange`; `Subgroup.isCofinite_iff_isCofinite_and_finiteIndex`; `ContRepresentation.exists_isUnitary_congr_of_finite`, `inner_gramOperator_eq_inv_mul_sum`, `isUnitarizable`; Mathlib `discriminant_qExpansion_coeff_one`, `CongruenceSubgroup.strictWidthInfty_Gamma`).
- Cross-roadmap citations resolved: 7 on main (QSeries §§8.1, 8.4a; FuchsianOrbifolds §§3.3–3.5, 4.1–4.3; ModularFormsPartII §§1.1, 1.4, 7.3, 7.5–7.8; ModularForms §0.2), 3 at open heads.
- Automatic checks: all passed at this head; none set aside.
- Elaboration: `Suggested.lean` elaborates with `sorry` as its only warnings (two); both elaborated types were compared with §3.1 and §4.2 and keep every binder.
- Padding: neither theorem closes with `simp`, `rfl`, `aesop` or `exact?` on a probe copy of the file; the nearest library statements (`ModularFormClass.levelOne_weight_zero_const`, Mathlib's scalar weight-zero constancy for arithmetic subgroups) are scalar.
- Pull request text: title and description read against the head; they state that the roadmap is added, its four layers, the two Lean statements and the suppliers; no change outside the folder.

Source independence: 10 passages compared with 2 sources (Gannon, Knopp–Mason), none shared; largest share Knopp–Mason, about 13 of 26 locators; contents compared with Knopp–Mason (§§1–4, with §§2.1–2.5): independent, the four layers correspond to no run of its sections. Diamond–Shurman and Calegari–Dimitrov–Tang were not read.

Research link: §3.2 and the key of §2.2 give the uniqueness side of the principal-part theory of Gannon (2013, §3.2, Theorem 3.2); §2.1 specialises the expansions of Knopp–Mason (2009, Theorem 2.2); the forms are those of Calegari–Dimitrov–Tang (2025) in ModularFormsPartII §7. Rests on the README's references and the two texts read.

## Not verifiable

- Calegari–Dimitrov–Tang, Definition 7.3.1 and Remark 7.3.2 (pp.688–689): paywalled journal article, not fetched; cited only for the convention of the narrower specialization on main, and no target here rests on it.
- Diamond–Shurman §§1.2, 2.4: a Springer book with no open copy; cited only as the source the native weak-form supplier names.

## Source issues

- none

## For the human reviewers

- Not tested: Calegari–Dimitrov–Tang (JAMS 2025) and Diamond–Shurman were not read; wording and locators were not compared with them. Neither has the largest share of locators.
- Scope: §1.4 and §2.2 of `TauCetiRoadmap/VectorValuedModularFunctions/README.md` are written for "certificate" consumers (open roadmaps by the same author on certified computation); whether that family is mathematics the project plans or computation is for you to place.
