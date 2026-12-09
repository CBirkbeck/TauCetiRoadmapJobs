# Review of VectorValuedModularFunctions (pull request #4974 at a2b3ab1)

**Verdict:** needs changes

**Summary.** Changes are needed for one reason, and it is not a false statement: the finite-coefficient comparison of Layer 4, one of the results the roadmap is built for, can be stated against the pinned libraries today, but `Suggested.lean` neither states it nor says that it cannot be stated. Every formula, Check and example I recomputed is true, including the new norm transport of §1.4 and the key and reindexing rules of §2.2, and the Gannon and Knopp–Mason locators are exact. There are four small corrections and three format notes; two cited texts could not be read and are listed for the human reviewers.

## R01 (P2) — The comparison theorem of §4.2 is statable at the pins and is absent from `Suggested.lean`

The summary names four results; the Lean file states the bounded weight-zero theorem of §3.1 only. Its docstring says that the strict-width comparison "consumes native weak forms, Laurent products and Sturm bounds plus independent kernel and all-cusp pole data", which is a list of inputs, not a statement that a carrier is missing. An implementer of Layer 4 therefore has no formal target, and nobody has checked that the bound `B`, the shift `m·w∞` and the width fit the supplier's conventions.

No carrier is missing. The following elaborates against the pinned Mathlib and Tau Ceti with `sorry` as its only warning (imports `TauCeti.NumberTheory.ModularForms.WeakForm`, `TauCeti.NumberTheory.ModularForms.QExpansion.Laurent`, `Mathlib.NumberTheory.ModularForms.CongruenceSubgroups`):

```lean
theorem probe_compare {d : ℕ} {Γ : Subgroup SL(2, ℤ)} {N : ℕ} [NeZero N] (k : ℤ) (m : ℕ)
    (ρ : Γ →* GL (Fin d) ℂ) (hΓ : Gamma N ≤ Γ)
    (hker : ∀ γ : Γ, (γ : SL(2, ℤ)) ∈ Gamma N → ρ γ = 1)
    (F G : ℍ → Fin d → ℂ)
    (hF : ∀ j, TauCeti.IsWeakForm (Gamma N) k fun τ ↦ F τ j)
    (hG : ∀ j, TauCeti.IsWeakForm (Gamma N) k fun τ ↦ G τ j)
    (hpole : ∀ j (g : SL(2, ℤ)), IsBoundedAtImInfty
      (((fun τ ↦ F τ j - G τ j) * discriminant ^ m) ∣[k + 12 * m] g))
    (hcoeff : ∀ j (ℓ : ℤ), ℓ ≤ ((k + 12 * m) * (Gamma N).index).toNat / 12 - m * N →
      (TauCeti.UpperHalfPlane.laurentQExpansion N fun τ ↦ F τ j).coeff ℓ =
        (TauCeti.UpperHalfPlane.laurentQExpansion N fun τ ↦ G τ j).coeff ℓ) :
    F = G := by
  sorry
```

This is only a witness that the carriers exist: the author's form should start from the automorphy equation for ρ and the all-cusp growth of `F` and `G` (here `ρ`, `hΓ`, `hker` are not yet used, because the componentwise weak-form hypotheses already encode them). The smallest change: state §4.2 in `Suggested.lean` in the author's preferred form, or, if a clause of the intended statement really has no carrier, name that carrier in the docstring. The augmented principal-part theorem of §3.2 does need the cusp-expansion carrier of QSeriesPartitionsAndMockModularForms §8.4a; the docstring should say that in those words ("not statable: the coefficient at actual exponent zero has no carrier at the pins").

## C01 — The parameter paragraph of §2.2 is written in a consumer's notation that this README never defines

The paragraph beginning "The key consists of complex coefficients" (§2.2) states `u_P=G p+g₀` and `u_P=D_K key(F)` and speaks of "free positions", "diagonal height scaling", a "collocation minor", a "strict contraction inequality" and an "affine enclosure". None of `u_P`, `G`, `g₀`, `D_K`, `C_key`, `k₀` is defined here; they are objects of the open roadmap CertifiedModularFunctionComputation (its §3.1 and §3.5), which itself lists the identity `u_P(F)=G p+g0` as something to "independently establish" and says elsewhere that it takes it from §2.2 here. A reader of this roadmap alone cannot tell what is claimed, and the statement is not owned as a target on either side.

What is true and needs no outside notation: for any subset `P ⊆ K` and any invertible diagonal matrix `D` indexed by `P`, if `key(F) = C_key p + k₀` then `D·key(F)|_P = (D R_P C_key) p + D R_P k₀`, with `R_P` the coordinate projection. Either state that (two lines, with `D` and `R_P` introduced here) and leave the particular scaling to the consumer, or move the paragraph to the consumer's §3.5.

## C02 — §1.4 says a second open roadmap is required, but no dependency line lists it

"Ordinary real-coordinate infinity norms require CertifiedFourierApproximation §3.1's explicit constants" (§1.4, last sentence before *Needs:*). That section (realification, `|vᴿ|∞ ≤ |v|∞ ≤ √2|vᴿ|∞`) exists at the head of its open pull request, but it appears neither in the *Needs:* line of §1.4, nor in the dependency lines, nor in the supplier table, and nothing in §1.4 uses real coordinates. Say which it is: a pointer for callers who realify ("callers who pass to real coordinates use …; not an input here"), or an input, listed with the others.

## C03 — The "canonical" subspace of §1.4 is defined only when `−I ∈ Γ`

"In weight zero the canonical choice is `U=ker(ρ(-I)-I)`" (§1.4): §1.4 is stated for the finite-index Γ of the Conventions, and when `−I ∉ Γ` (for example Γ(N), N ≥ 3, which Layer 4 uses) there is no `ρ(−I)`. Add "when `−I ∈ Γ`; otherwise `U = V`". Nothing downstream changes: §2.2 uses it for the full modular group only.

## C04 — The description describes increments to an earlier head, not the pull request

The description opens "Moves exact gauge reindexing into this roadmap and removes the reverse ModularRepresentationCertificates dependency; the six foundation specifications remain intact" and continues with "the complete theorem signature and README mathematical specifications are unchanged". Against the base, the change is a new roadmap: a README of four layers (ten sections) and a `Suggested.lean` with one theorem. A reader of the description alone learns neither that, nor the suppliers (QSeriesPartitionsAndMockModularForms §§8.1, 8.4a, FuchsianOrbifolds §§3.3–3.5 and 4.1–4.3, the Tau Ceti weak-form, Sturm and finite-group unitarization files), nor what "six foundation specifications" counts. A first sentence such as "Adds the roadmap VectorValuedModularFunctions (four layers; one headline stated in Lean)" followed by the supplier list would be right. The generated `depends-on` block lists ModularRepresentationCertificates, which the README at this head does not cite; the one open roadmap the README does call required is CertifiedFourierApproximation (C02).

## N01 — Process sentences in the files

`Suggested.lean`'s docstring says "this specification has not been elaborated locally" (it elaborates, with `sorry` the only warning); the README has "Every milestone is a specification to implement", "A signature or hosted build is not a proof of any target", "with a `sorry` placeholder" and a pinned-commit web link for two library files. These describe the state of the work, not the mathematics; the file names alone suffice for the library files.

## N02 — Names do not match between the README and the Lean file

The Lean theorem `bounded_unitary_weight_zero_is_invariant_constant` is named nowhere in the README, and the six code-font names of the interface table (for example the injectivity of the augmented principal part) are declared nowhere. Name the Lean theorem at §3.1, and write the proposed names in prose or declare them.

## N03 — Two wordings in §2.2

The *Needs:* line of §2.2 lists §§3.1–3.2, which only the sentence on equal keys uses; saying so ("§§3.1–3.2 for the injectivity statement only") removes the appearance that Layer 2 waits for Layer 3. In the Checks, "an empty compatible subspace" is the zero subspace.

## Verified sound

Previous findings at this head: R01 (no Lean file) partly repaired, the file states §3.1 and omits §4.2 (R01 above); R02 repaired ("consume `ContRepresentation.exists_isUnitary_congr_of_finite`, `ContRepresentation.inner_gramOperator_eq_inv_mul_sum` … The native finite average is not a new construction target here"); C01 repaired ("ownership boundary, not an input", "§§7.3,7.5–7.8"); C02 repaired ("the solution `(τ/w,1)`"); N01 repaired (declarations named in the *Needs:* lines); N02 repaired in §2.1 and §3.2.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 scalar agreement | trivial ρ, dim 1; `F=1`; `Δ⁻¹`; V=0 | `IsWeakForm` fields: `MDiff`, `f∣[k]γ=f`, `O(exp(C·Im τ))` for each g; bounded slashes ⇔ `exists_modularForm_coe_eq_iff`; `Δ⁻¹` weight −12, pole at ∞ | agrees | none |
| 1.2 central compatibility | k odd, ρ(−I)=1; k=1, ρ(−I)=−1; `F=(1,0)`; F=0 | γ=−I: `(cτ+d)^k=(−1)^k`, so `ρ(−I)F=(−1)^k F`; `ρ(γ)F(τ)=(cτ+d)^(−k)F(γτ) ∈ U` | true | none |
| 1.3 invariant forms | `diag(2,1/2)`; trivial ρ; stable U | `H(Mv,Mv)=4H(v,v)` on the 2-eigenvector; `U^⊥` stable because ρ(γ)⁻¹ preserves U | true | none |
| 1.4 norm comparison | d=1,2; H=diag(1,9), P=diag(1,3); rectangular J; d=0 | `m‖x‖₂²≤x*Hx≤M‖x‖₂²`, `‖x‖∞≤‖x‖₂≤√d‖x‖∞`; `H'=diag(1,1/3)·diag(1,9)·diag(1,1/3)=I`; `‖x‖∞≥‖x'‖∞/‖P‖∞`; `m_U=mℓ²`, `M_U=ML²` | both displayed chains hold | C02, C03 |
| 2.1 shifted expansion | M=i, M=2, Jordan block, M=1 | `exp(2πi/4)=i`; `exp(2πi·(−i log2/2π))=2`, Re r=0; `(τ/w+1,1)=M(τ/w,1)`; gauge factor bounded on a period | true | none |
| 2.2 key and gauge | r=0, r=1/4; trivial ρ with λ=−1; r→r+m; P with PM=M'P | r=0: n≤0; r>0: n≤−1; `b(m)=a(m+c)`, m≤0 ⇔ n≤c; constant sits at gauge index +1; `a'(n)=a(n+m)`; `P_lj(μ_j−μ'_l)=0`, `a'_l(n)=Σ P_lj a_j(n−d_lj)` | true | C01, N03 |
| 3.1 bounded unitary weight zero | maximum inside; maximum at a cusp; v=0; V=0; trivial ρ | `|H(F,v)|≤√u·√H(v,v)≤H(v,v)`, equality at τ₀ forces F=v; `H(F_c(τ+w),v)=H(F_c,M⁻¹v)=H(F_c,v)`; constant v gives `ρ(γ)v=v` | route closes; Lean statement equivalent (unitary M: bounded ⇔ no negative exponent) | N02 |
| 3.2 augmented principal part | constants 0,1; `V^Γ=0`; full group | difference is a constant c ∈ V^Γ; its weight-zero slash at any δ is c; exponent-zero vector at one cusp is c | true | none |
| 3.2 contrast with `P_λ` | trivial ρ, λ=0,1,−1 | source sums n≤0 in the λ-gauge; λ=−1 kills constants, λ=1 not onto | README's description correct | none |
| 4.1 pole clearing | N=1,2,3; m=0; K<0 | Γ(N) normal, each strict width N; `Δ=q_w^w(1+…)`; `m·w≥p_c` clears; weight k+12m | true | none |
| 4.2 finite test | k=0,m=0; N=1,K=12; t=w∞/w | B=0; `⌊12/12⌋=1` and Δ has order 1, not >1; degree ≤B uses ℓ≤B−m·w∞; `q_w^(n+r)=q_(tw)^(t(n+r))`, `M^t=1` ⇒ `t·r∈ℤ` | matches `(k * Γ.index).toNat / 12 < order` | R01 |
| Examples | E₄; η² | `1+240q+2160q²`; `(1−q−q²)²=1−2q−q²+…`; ρ(T)=`exp(2πi/12)`; `(−1)^1 ρ(−I)=1` | true | none |

Downstream use: augmented principal-part injectivity (§3.2; from the summary and the open roadmaps PrincipalPartsOfVectorValuedModularForms, ModularRepresentationCertificates and CertifiedModularFunctionComputation, which cite §§2.2, 3.2), 6 clauses: finite-index Γ and ρ → Conventions; carrier and growth → QSeriesPartitionsAndMockModularForms §8.1; invariant positive H → §1.3 (finite image: `ContRepresentation.exists_isUnitary_congr_of_finite`); real shifts and expansion → §2.1 with QSeries §8.4a; polar part and exponent-zero vector → §3.2 and the key of §2.2; constancy → §3.1 with FuchsianOrbifolds §§3.3–3.5, 4.1–4.3.

Downstream use: finite-coefficient comparison (§4.2; from the summary and ModularRepresentationCertificates §4.2), 6 clauses: `Γ(N) ≤ ker ρ` → hypothesis; scalar components → `TauCeti.IsWeakForm`; all-cusp pole bounds → hypothesis; clearing by `Δ^m` → `TauCeti.isWeakForm_iff_exists_modularForm_coe_eq_mul_discriminant_pow`, `TauCeti.exists_modularForm_coe_eq_iff`; bound B → `ModularForm.sturm_bound_finiteIndex_SL2Z`; Laurent coefficients and width conversion → `TauCeti.UpperHalfPlane.laurentQExpansion`, §4.2. The scratch statement of R01 needed `[NeZero N]` and nothing the README omits.

Downstream use: bounded unitary weight-zero constancy (§3.1), stated in `Suggested.lean`, 5 clauses: V with inner product, finite-dimensional → Mathlib; `[Γ.FiniteIndex]` → Mathlib; isometry-valued ρ → `V ≃ₗᵢ[ℂ] V`; holomorphy → `MDifferentiable`; boundedness for every `g : SL(2, ℤ)` → `atImInfty`.

Overlap check: read ModularCovariantDifferentialEquations, PrincipalPartsOfVectorValuedModularForms, ModularRepresentationCertificates (open), ModularFormsPartII, NoncongruenceModularForms, ModularForms (main). Value-span stability and central compatibility: this roadmap for finite-index Γ (ModularCovariantDifferentialEquations §§1.2, 2.2 now cite §1.2 here); ModularFormsPartII §7.3 owns the full-group case with ρ(−I)=1. Exponent-dependent `P_λ`: PrincipalPartsOfVectorValuedModularForms; the actual-nonpositive key and its injectivity: this roadmap §2.2, §3.2. Local integer-lift and diagonal transport: this roadmap §2.2 (ModularRepresentationCertificates §§3.2–3.3 consume it). General carrier and cusp expansions: QSeriesPartitionsAndMockModularForms §§8.1, 8.4a. NoncongruenceModularForms and ModularForms: nothing shared beyond the eta multiplier cited from ModularForms §0.2.

Dependency check output: `depcheck: 34 roadmaps, 159 edges, 0 problem(s)`; no UPWARD or CYCLE line.

- Source locators checked against the text: 12 (Gannon §2.2 exponent convention p.6, §3.2 p.10, equation (23) p.10, Theorem 3.2 p.11, the two examples p.11, §3.5 p.24; Knopp–Mason §2.2 p.4, Lemma 2.1 p.4, Theorem 2.2 and Lemma 2.3 p.5, (12)–(13) p.6, §2.3 p.6); Gan13 lines 262–274, 444–482, 1047–1052; KM09 lines 200–238, 280, 357–381.
- Library declarations opened at the pin: 17 (`TauCeti.IsWeakForm`, `IsWeakForm.mul`, `isWeakForm_iff_meromorphicAt_cuspFunction`, `exists_modularForm_coe_eq_iff`, `isWeakForm_discriminant_zpow`, `isWeakForm_iff_exists_modularForm_coe_eq_mul_discriminant_pow` in `NumberTheory/ModularForms/WeakForm.lean`; `ModularForm.sturm_bound_finiteIndex_SL2Z` in `SturmBound.lean`; `ModularForm.discriminant_slash`; `TauCeti.UpperHalfPlane.laurentQExpansion`, `laurentQExpansion_mul`, `laurentQExpansion_pow`; `TauCeti.ModularGroup.isCofinite_psl2zToPSL2RRange`; `Subgroup.isCofinite_iff_isCofinite_and_finiteIndex`; `ContRepresentation.exists_isUnitary_congr_of_finite`, `inner_gramOperator_eq_inv_mul_sum`, `isUnitarizable`; Mathlib `discriminant_qExpansion_coeff_one`).
- Cross-roadmap citations resolved: on main, QSeriesPartitionsAndMockModularForms §§8.1, 8.4a; ModularFormsPartII §§7.3, 7.5–7.8; ModularForms §0.2; FuchsianOrbifolds §§3.3–3.5, 4.1–4.3; at open heads, CertifiedFourierApproximation §3.1, CertifiedModularFunctionComputation §3.5, PrincipalPartsOfVectorValuedModularForms.
- Automatic checks: all passed at this head; none set aside.
- Elaboration: `Suggested.lean` elaborates with `sorry` as its only warning; the elaborated type keeps every binder (`FiniteDimensional`, `Γ.FiniteIndex`) and matches §3.1. The scratch statement of §4.2 elaborates likewise.
- Padding: the one theorem is not closed by `simp`, `rfl` or one library lemma (decided by reading: the nearest library statement, `ModularFormClass.levelOne_weight_zero_const`, is scalar and level one).
- Pull request text: read against the head (C04); no change outside the roadmap folder.

Source independence: 10 passages compared with 2 sources (Gannon, Knopp–Mason), none shared; largest share Knopp–Mason, about 13 of 26 locators; contents compared with Knopp–Mason (§§1–4, with §§2.1–2.5): independent, the four layers correspond to no run of its sections. Diamond–Shurman and Calegari–Dimitrov–Tang were not read.

Research link: §3.2 and the key of §2.2 give the uniqueness side of the principal-part theory of Gannon (2013, §3.2, Theorem 3.2); §2.1 specialises the expansions of Knopp–Mason (2009, Theorem 2.2); the forms are those of Calegari–Dimitrov–Tang (2025) in ModularFormsPartII §7. Rests on the README's references and the two texts read.

## Not verifiable

- Calegari–Dimitrov–Tang, Definition 7.3.1 and Remark 7.3.2 (pp.688–689): paywalled journal article, not fetched; cited only for the convention of the narrower specialization on main, and no target here rests on it.
- Diamond–Shurman §§1.2, 2.4: a Springer book with no open copy; cited only as the source the native weak-form supplier names.

## Source issues

- none

## For the human reviewers

- Not tested: Calegari–Dimitrov–Tang (JAMS 2025) and Diamond–Shurman were not read; wording and locators were not compared with them. Neither has the largest share of locators.
- Licence: `TauCetiRoadmap/VectorValuedModularFunctions/README.md` (the paragraph after the reference list) credits AI assistance by model name inside the roadmap text; the contribution guide asks for that attribution in the pull request description, where it also stands.
- Scope: §1.4 and §2.2 are written for "certificate" consumers (three open roadmaps by the same author on certified computation); whether that family is mathematics the project plans or computation is for you to place.
