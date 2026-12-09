# Review of VectorValuedModularFunctions (pull request #4974 at ccd6ae7)

**Verdict:** needs changes

**Summary.** Changes are needed, for two reasons, neither a false statement: the folder has no `Suggested.lean` although its main theorem (bounded unitary weight-zero forms are invariant constants, §3.1) can be stated against the pinned Mathlib today, and §1.3 plans the finite-image averaging of a Hermitian form as new work although the pinned Tau Ceti already proves the unitarian trick for finite groups. Every statement, Check and example I recomputed is true, and the Gannon and Knopp–Mason locators are exact. There are two small corrections and two format notes; two cited texts could not be read and are listed for the human reviewers.

## R01 (P2) — The folder has no `Suggested.lean`, and the theorem of §3.1 is statable at the pins

A roadmap is accepted against its Lean file: the headline theorems the finished work will prove, each with `sorry`, or a module docstring saying which are not statable and what carrier each lacks. The folder holds only `README.md` and `metadata.toml`, and the README embeds no Lean either: the table under "Mathematical interface prototypes" is prose with four proposed names. An implementer therefore has no formal statement to match, and nobody has checked that the carriers the README relies on fit together.

At least §3.1 needs no carrier that is missing. The following elaborates against the pinned Mathlib with `sorry` as its only warning (imports `Mathlib.NumberTheory.ModularForms.Basic` and `Mathlib.Analysis.InnerProductSpace.Basic`):

```lean
theorem probe_const {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℂ V]
    [FiniteDimensional ℂ V] {Γ : Subgroup SL(2, ℤ)} [Γ.FiniteIndex]
    (ρ : Γ →* (V ≃ₗᵢ[ℂ] V)) (F : ℍ → V) (hol : MDifferentiable 𝓘(ℂ) 𝓘(ℂ, V) F)
    (haut : ∀ (γ : Γ) (τ : ℍ), F ((γ : SL(2, ℤ)) • τ) = ρ γ (F τ))
    (hbdd : ∀ g : SL(2, ℤ), ∃ C : ℝ, ∀ᶠ τ in atImInfty, ‖F (g • τ)‖ ≤ C) :
    ∃ v : V, (∀ τ, F τ = v) ∧ ∀ γ : Γ, ρ γ v = v := by
  sorry
```

For unitary `M` the norm of a cusp slash is periodic, so "no negative actual exponent at any cusp" is exactly the boundedness hypothesis above. The smallest change: add `Suggested.lean` in the house form, stating §3.1 and whichever of §1.2, §3.2 and §4.2 can be written on native carriers (§1.2 needs only the automorphy equation; §4.2 can be stated through `TauCeti.IsWeakForm` components and `ModularForm.sturm_bound_finiteIndex_SL2Z`), and naming in its docstring any headline that needs the cusp-expansion carrier of QSeriesPartitionsAndMockModularForms §8.4a, which the library does not have yet. The sentence "No Lean source files are added" in the description then changes with it.

## R02 (P2) — §1.3 plans the finite-image averaging that the pinned Tau Ceti already proves

§1.3 says: "If the image of ρ is finite, construct H by averaging any positive-definite Hermitian form over that finite image; the summation is finite … and needs no compact-group integration theorem", with *Needs:* only "native finite-dimensional inner-product and linear-map constructions". An implementer reading this builds a second copy of an existing theorem.

At the pin, `TauCeti/RepresentationTheory/Compact/Finite.lean` has `ContRepresentation.exists_isUnitary_congr_of_finite` (every finite-dimensional representation of a finite group on an inner product space is conjugate to one preserving the inner product) and `ContRepresentation.inner_gramOperator_eq_inv_mul_sum` (the invariant form is the finite average `|G|⁻¹ ∑ g, ⟪π g v, π g w⟫`); `ContRepresentation.isUnitarizable` in `Compact/Unitarizable.lean` gives the invariant positive-definite form as an operator identity. Applied to the finite group `ρ(Γ)` acting on V these are the target.

The smallest change: replace the "construct H by averaging" sentence by a citation of these declarations for the group `ρ(Γ)`, add them to the *Needs:* line and to the supplier table, and keep as this roadmap's own only what the library lacks: pulling the invariant form back along `Γ → ρ(Γ)`, the stable orthogonal complement, and the transports of the second paragraph. The Check "finite-image averaging works even if the initial H is not invariant" stays as it is.

## C01 — Two rows of the supplier table are consumed by no target

The table under "Exact supplier contracts" lists ModularFormsPartII §§7.3–7.8 and Mathlib's derivative file under "Contract consumed", but no *Needs:* line uses either, and the paragraph after the dependency lines says they "are not prerequisites here". A reader checking the supply order sees two edges that do not exist. Say in those two rows that they are boundaries (what stays with the other owner), not inputs. The range "§§7.3–7.8" also covers a §7.4 that ModularFormsPartII does not have (its headings go from 7.3 to 7.5); "§§7.3, 7.5–7.8" is what exists.

## C02 — The Jordan Check of §2.1 is right only for width 1

"M=`[[1,1],[0,1]]` has the solution `(τ,1)`" (Checks of §2.1): `F(τ+w) = (τ+w, 1)` while `M F(τ) = (τ+1, 1)`, so `(τ,1)` satisfies `F(τ+w) = M F(τ)` only when `w = 1`; for a general strict width the solution is `(τ/w, 1)`. The supplier's own Check (QSeriesPartitionsAndMockModularForms §8.4a) says "for w=1". Add "for w=1", or write `(τ/w, 1)`.

## N01 — Several inputs are called "native" without a name

§3.1, §4.1 and §4.2 use "native `Δ ∣[12] δ = Δ`", "its first q coefficient", "native Laurent multiplication", "scalar maximum-modulus principle" and the compactness of the quotient of a finite-index Γ without naming a declaration. They exist at the pin: `discriminant_slash` (`NumberTheory/ModularForms/MulDiscriminant.lean`), `ModularForm.discriminant_qExpansion_coeff_one`, `laurentQExpansion_mul` (`NumberTheory/ModularForms/QExpansion/Laurent.lean`), and, for cofiniteness of finite-index subgroups, `isCofinite_psl2zToPSL2RRange` with `isCofinite_iff_isCofinite_and_finiteIndex` (`Analysis/Complex/Fuchsian/`). Naming them lets a reader tell a supplier from a wish.

## N02 — The layers carry no locator at the claim

The locators (Gannon §3.2 and Theorem 3.2; Knopp–Mason Lemma 2.1, Theorem 2.2, Lemma 2.3) stand only in the reference list. Putting each in parentheses at the sentence it supports (the expansion of §2.1, the contrast with `P_λ` in §3.2) would let a reader check a claim without guessing which reference is meant.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 scalar agreement | trivial ρ, dim 1; `F=1`, `Δ⁻¹`; V=0 | `IsWeakForm` fields: holomorphic, slash-invariant, `O(exp(C·Im τ))` for each `g`; bounded slashes ⇔ `exists_modularForm_coe_eq_iff`; `Δ⁻¹` weight −12 unbounded | agrees | none |
| 1.2 central compatibility | k odd with ρ(−I)=1; k=1, ρ(−I)=−1 (η²); `F=(1,0)`, `ρ=1⊕σ`; F=0 | `F(τ)=F((−I)τ)=(−1)^k ρ(−I)F(τ)`; odd k, ρ(−I)=1 gives F=0; span of `(1,0)` is a line | true | none |
| 1.3 invariant Hermitian forms | `diag(2,1/2)`; trivial ρ; finite image; stable U | `H(Mv,Mv)=4H(v,v)` on the 2-eigenvector, so no invariant positive H; `U^⊥` stable since ρ(γ)⁻¹ preserves U | true; averaging already in Tau Ceti | R02 |
| 2.1 shifted expansion | M=i, M=2, Jordan block, M=1; non-unitary semisimple | `exp(2πi/4)=i`; `exp(2πi·(−i log 2/2π))=2`, Re r=0; Jordan: `(τ+w,1)` vs `(τ+1,1)`; gauge bounded on a period | true; Jordan Check needs w=1 | C02 |
| 3.1 bounded unitary weight zero | trivial ρ; maximum inside; maximum at a cusp; v=0; −I ∈ Γ and not | `u(γτ)=u(τ)`; `|H(F,v)| ≤ √u·√H(v,v) ≤ H(v,v)` with equality at the maximum; `H(F_c(τ+w),v)=H(F_c,M⁻¹v)=H(F_c,v)` | proof route closes | none |
| 3.2 augmented principal part | constants 0 and 1, trivial ρ; `V^Γ=0`; full group | difference is a Γ-invariant constant c; its weight-zero slash at any δ is c, so exponent-zero vector at one cusp is c | true | none |
| 3.2 contrast with Gannon | λ=0, 1, −1 for trivial ρ | Gannon (23) sums `n ≤ 0`; his `P_{−1}` kills constants, `P_1` is not onto | README's description correct | none |
| 4.1 pole clearing | N=1, 2 (−I ∈ Γ(N)), N ≥ 3; m=0 | Γ(N) normal, every strict width N; `Δ=q_w^w+…` has order w in `q_w`; `m·w ≥ p_c` clears; weight `k+12m` | true under both readings of w | none |
| 4.2 finite test | k=0, m=0; N=1, K=12; width conversion | B=0; `B=⌊12/12⌋=1`, Δ has order 1, not >1; product degree ≤B uses ℓ ≤ `B−m·w∞`; `q_w^(n+r)=q_(tw)^(t(n+r))`, `M^t=1` gives `t·r ∈ ℤ` | matches `(k * Γ.index).toNat / 12 < order` | none |
| Examples | E₄; η² | `1+240q+2160q²`; `∏(1−qⁿ)² = 1−2q−q²+…`; ρ(T)=`exp(2πi/12)`; ρ(−I)=−1 at k=1 | true | none |

Downstream use: augmented principal-part injectivity (§3.2; taken from the roadmap's summary and from the open roadmaps PrincipalPartsOfVectorValuedModularForms and ModularRepresentationCertificates, which cite it), 6 clauses: finite-index Γ and ρ → Conventions; carrier and growth → QSeriesPartitionsAndMockModularForms §8.1; invariant positive H → §1.3; real shifts and expansion → §2.1 with QSeries §8.4a; polar part and exponent-zero vector → §3.2; constancy → §3.1 with FuchsianOrbifolds §§3.3–3.5, 4.1–4.3.

Downstream use: finite-coefficient comparison (§4.2; from the summary and ModularRepresentationCertificates §4.2), 6 clauses: kernel containment `Γ(N) ≤ ker ρ` → hypothesis, supplied by the consumer; scalar components → `TauCeti.IsWeakForm`; all-cusp pole bounds → hypothesis; clearing by `Δ^m` → `isWeakForm_iff_exists_modularForm_coe_eq_mul_discriminant_pow`, `exists_modularForm_coe_eq_iff`; bound B → `ModularForm.sturm_bound_finiteIndex_SL2Z`; width conversion → §4.2.

Downstream use: bounded unitary weight-zero constancy (§3.1), written in Lean in R01: it needed `[Γ.FiniteIndex]`, an isometry-valued ρ and a boundedness hypothesis for every `g : SL(2, ℤ)`; no hypothesis beyond the README's.

Overlap check: read PrincipalPartsOfVectorValuedModularForms, ModularCovariantDifferentialEquations, ModularRepresentationCertificates (open), ModularFormsPartII and QSeriesPartitionsAndMockModularForms (main). Uniqueness from polar data plus exponent zero: this roadmap (the first open roadmap hands it here). Invariant-form and central interfaces: this roadmap (the third consumes §§1.2, 1.3, 2.1, 4). Stability of the value span: ModularFormsPartII §7.3 owns the full-group case with ρ(−I)=1, this roadmap the general finite-index case and says so; ModularCovariantDifferentialEquations §2.2 states it again without citing either, which is for that roadmap's review. General carrier and cusp expansions: QSeriesPartitionsAndMockModularForms §§8.1, 8.4a.

Dependency check output: `depcheck: 34 roadmaps, 158 edges, 0 problem(s)`; no UPWARD or CYCLE line. All suppliers (QSeriesPartitionsAndMockModularForms, ModularFormsPartII, ModularForms, FuchsianOrbifolds) are on main.

- Source locators checked against the text: 11 (Gannon §3.2, equation (23) p.10, Theorem 3.2 p.11, the examples on p.11, §3.5 p.24; Knopp–Mason §2.2, Lemma 2.1 p.4, Theorem 2.2 and Lemma 2.3 p.5, (12)–(13) p.6, §2.3 p.6); Gan13 lines 444–482, 1047–1052; KM09 lines 200–238, 280, 357–365.
- Library declarations opened at the pin: 14 (`TauCeti.IsWeakForm`, `IsWeakForm.mul`, `isWeakForm_iff_meromorphicAt_cuspFunction`, `exists_modularForm_coe_eq_iff`, `isWeakForm_discriminant_zpow`, `isWeakForm_iff_exists_modularForm_coe_eq_mul_discriminant_pow` in `NumberTheory/ModularForms/WeakForm.lean`; `ModularForm.sturm_bound_finiteIndex_SL2Z` in `SturmBound.lean`; `discriminant_slash`; `laurentQExpansion_mul`; `Derivative.normalizedDerivOfComplex`, `Derivative.serreDerivative`, `Derivative.serreDerivative_slash_equivariant` in Mathlib `NumberTheory/ModularForms/Derivative.lean`; `ContRepresentation.exists_isUnitary_congr_of_finite`, `ContRepresentation.isUnitarizable`).
- Cross-roadmap citations resolved on main: QSeriesPartitionsAndMockModularForms §§8.1, 8.4a; ModularFormsPartII §§1.1, 1.4, 7.3, 7.5–7.8 (no §7.4); ModularForms §0.2; FuchsianOrbifolds §§3.3–3.5, 4.1–4.3.
- Automatic checks: one failed, the missing `Suggested.lean`, which is real (R01); the dependency check is clean; there is no Lean file to build.
- Elaboration: the scratch statement of §3.1 elaborates with `sorry` as its only warning.
- Pull request text: title and description agree with the head (a new roadmap, README and topic metadata only, no Lean file).

Source independence: 9 passages compared with 2 sources (Gannon, Knopp–Mason), none shared; largest share Knopp–Mason, 7 of 17 locators; contents compared with Knopp–Mason (§§2.1–2.5 and the later sections): independent, the four layers correspond to no run of its sections. Diamond–Shurman and Calegari–Dimitrov–Tang were not read.

Research link: §3.2 is the uniqueness half of the principal-part theory of Gannon (2013, Theorem 3.2); §2.1 specialises the logarithmic expansions of Knopp–Mason (2009, Theorem 2.2); the vector-valued forms are those of Calegari–Dimitrov–Tang (2025) used in ModularFormsPartII §7. Rests on the README's references and the two texts read.

## Not verifiable

- Calegari–Dimitrov–Tang, Definition 7.3.1 and Remark 7.3.2 (pp.688–689): the sources service did not return the text in the time available; the locator is cited only for the convention of the narrower specialization on main, and no target here rests on it.
- Diamond–Shurman §§1.2, 2.4: a Springer book with no open copy; cited only as the source the native weak-form supplier names.

## Source issues

- none

## For the human reviewers

- Scope: the roadmap is a README of 164 lines with no Lean file; one roadmap on main (OperatorTheory) also has none. Whether a README-only roadmap is acceptable once R01 is answered is yours to decide.
- Not tested: Calegari–Dimitrov–Tang (JAMS 2025) and Diamond–Shurman were not read; wording and locators were not compared with them. Neither has the largest share of locators.
- Licence: the last line of `TauCetiRoadmap/VectorValuedModularFunctions/README.md` credits AI assistance by model name inside the roadmap text; the contribution guide asks for that attribution in the pull request description, where it also stands.
