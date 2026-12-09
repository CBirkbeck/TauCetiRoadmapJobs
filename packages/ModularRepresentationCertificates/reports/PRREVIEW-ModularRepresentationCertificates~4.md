# Review of ModularRepresentationCertificates (pull request #5002 at 927abc1)

**Verdict:** accepted

**Summary.** Accepted: no finding. The four findings of the previous review are repaired (the presentation is now cited from the pinned Tau Ceti, the mutual citation with VectorValuedModularFunctions is gone, the false Check of §4.2 is replaced by a correct `L=6` witness, and `Suggested.lean` exists and elaborates), and every Check and worked example recomputes. There are five small corrections and two format notes, none blocking. Two scope questions are left for the human reviewers: every statement of `Suggested.lean` that I tried has a proof of at most eight lines from declarations at the pins.

## C01 — The module docstring of `Suggested.lean` says its statements "have not been elaborated", and they elaborate

`TauCetiRoadmap/ModularRepresentationCertificates/Suggested.lean`, line 14: "All statements below are source-only UNRUN and have not been elaborated." The file elaborates at the pins with `sorry` as its only warning, so a reader is told to distrust signatures that are in fact checked. The next line's "fresh OD result" is an abbreviation defined nowhere. Would the docstring instead say which README results are not stated in the file (the central-compatibility witness of §2.3, the diagonal witness of §3.1, the forward implications of §4.1) and why?

## C02 — `reindex_exponent_lifts` follows by one `simp` from its hypothesis, and its mathematics is owned by VectorValuedModularFunctions §2.2

The hypothesis gives `h' l` as a finite sum of `P l j • (single (m l j) 1 * h j)` and the conclusion reads off the coefficient at `n`; `simp [htransport, HahnSeries.coeff_single_mul]` closes it at the pins. It names no representation, intertwiner or exponent, and the README (§§3.2–3.3) says the transport theorem itself belongs to VectorValuedModularFunctions §2.2. As a target it asks an implementer for nothing. The smallest repair: mark it as a sanity check of the sign `n − m`, or keep the sign only as the README Check of §3.3 ("`P=I`, `s_j=r_j+m_j` recovers §3.2"), which already tests it.

## C03 — Seven hypotheses of the Lean statements follow from the others

In `representation_of_scalar_lift_witness`: `lam ^ 4 * a = 1` gives `lam ≠ 0` and `a ≠ 0`; `lam * mu ^ 3 * b = 1` gives `mu ≠ 0` and `b ≠ 0`; `A ^ 4 = a • 1` with `a ≠ 0` gives `IsUnit A`; and `(A * B) ^ 3 = b • A ^ 2` with `b ≠ 0` and `A` a unit gives `IsUnit B`. So `hA`, `hB`, `ha`, `hb`, `hlam`, `hmu` are consequences. In `kernel_containment_of_quotient_witness`, `hL : 0 < L` is not needed: I proved the statement without it (at `L = 0` the map to `SL(2, ZMod 0)` is injective and `Gamma 0 = ⊥`). They can stay as documentation of the README's "invertible `A`, `B`" and "`L ≥ 1`"; if so, a docstring clause saying they are redundant would stop a reader looking for where they are used.

## C04 — Two rows of the interface table do not describe the Lean statements they name

In the table under "Examples and interface prototypes": the row for `representation_of_generator_certificate` lists "owned presentation equivalence" among the exact inputs, but the statement takes only `A`, `B` and the two relations (the presentation is the pinned library's, as §1.1 says). The row for `invariant_form_of_generator_witness` lists "Positive Hermitian Q" as input and "Input for existing invariant-form transport" as output, while the Lean statement takes an arbitrary `Q : V → V → α` with no positivity and concludes invariance under every group element. Make the two rows say what the signatures say.

## C05 — The description opens with sentences about the last commit, one of which the pull request contradicts

"Suggested.lean and metadata are unchanged." This pull request adds `Suggested.lean` (101 lines, six declarations) and `metadata.toml`; the sentence is true only of one commit against the one before it, and "Current-head hosted CI is pending" is likewise a state of one moment. The later paragraph ("This PR adds its README, topic metadata and native headline signatures in Suggested.lean") is the right text; the description would be correct with the first paragraph reduced to its content (the scalar-lift statement of §1.3 does not depend on §2.3) and the CI sentence removed.

## N01 — Formulas of §§3.2–3.3 are in plain ASCII outside code spans

"B=rho(t)", "F_j(tau)=exp(2pi i r_j tau) sum_n a_j(n)exp(2pi i n tau)", "h'_l=sum_j P_lj q_w^(d_lj)h_j" and the like, unlike the rest of the README; also "period2", "equation(8.63)", the capitalised "SAME", and `rho_c` in §3.2, which is not defined here (it is the cusp monodromy of VectorValuedModularFunctions §2.1).

## N02 — `MonoidHom.eq_of_eqOn_dense` is called "native" in §1.1 and "Mathlib" in §1.2

It is Mathlib's (`Mathlib/Algebra/Group/Subgroup/Ker.lean`); `SpecialLinearGroup.SL2Z_generators` is in `Mathlib/LinearAlgebra/Matrix/FixedDetMatrices.lean`. One word for each library throughout would let a reader tell Tau Ceti from Mathlib.

## Verified sound

Previous review, finding by finding:

- R01 (presentation already at the pin): repaired. §1.1 now reads "The pinned native `TauCeti.ModularGroup.slPresentation` already identifies the full `SL₂(ℤ)` presentation; `slLift A (A*B)` consumes `A⁴=I` and `A²=(AB)³`"; the supplier table and scope paragraph agree.
- R02 (mutual citation): repaired. VectorValuedModularFunctions §2.2 at its open head says "This section owns the local transport theorem; no generator-extension theorem or numerical near-zero test is used" and cites this roadmap nowhere; §§3.2–3.3 here consume it.
- R03 (false Check of §4.2): repaired. The Check now treats `L=1` and an `L=6` witness; values in the table below.
- R04 (no `Suggested.lean`): repaired. Six declarations, elaborated.
- C01–C03, N01, N03, N04: repaired (general generating-set forms; width-one display with separate `R_j`; locators at §2.3 and §4.1; names declared; namespaces; "certificate" defined in the Conventions). N02: partly (N01 above).

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions `s⁴=1`, `s²=(st)³=-I` | `s=[[0,-1],[1,0]]`, `t=[[1,1],[0,1]]` | `st=[[0,-1],[1,1]]`, `(st)³=-I=s²` | holds | none |
| 1.1 Exact relation witness; `representation_of_generator_certificate` | scalars `(-i, e^{2πi/12})`, `(1,2)`; arbitrary group | `AB=e^{-πi/3}`, cube `-1=A²`; `8≠1`; probe: `slLift A (A*B)` + `S_inv_mul_R` + generation, 6 lines, elaborates | true | human scope bullet |
| 1.2 Word evaluation, generator equality | `s²`; `ts` vs `st` | `ρ(s²)=A²`; `ts=[[1,-1],[1,0]]≠st`, `ts=s⁻¹(st)s` | holds | none |
| 1.3 Scalar lift; `representation_of_scalar_lift_witness` | `A=2I,B=3I`; `(λ,μ)=(1/2,1/3)`, `(1/2,-1/3)`, `(-i/2,e^{2πi/12}/3)`; `V=0` | `a=16`, `b=216/4=54`; `λμ³b=1,-1,(-i/2)(i/27)54=1`; central `λ²A²=+1,—,-1`; `V=0`: `End` trivial, unique `ρ` | holds; six hypotheses redundant | C03 |
| 2.1 Intertwiner; `intertwiner_of_generator_witness` | `P=0`; `P=t`, `A=s`; inverse step | `PA=ts=[[1,-1],[1,0]]`, `AP=st=[[0,-1],[1,1]]`; closure-induction probe, 8 lines, elaborates with `P` not invertible | holds | none |
| 2.2 Hermitian witness; `invariant_form_of_generator_witness` | `Q'=(P⁻¹)*QP⁻¹`; example pair | `A'*Q'A'=(P⁻¹)*A*QAP⁻¹=Q'`; stabiliser of `Q` closed under inverse since `ρ g` bijective | holds; Lean form general in `Q` | C04 |
| 2.3 Central compatibility | `γ=-I`; `A=-i`; `U=0` | `F=(-1)^kρ(-I)F`; `A²=-1` forces `k` odd; Gannon Def. 2.1(ii): `ρ(-1)=e^{πiw}` | holds | none |
| 3.1 Diagonal witness | eigenvalues `i`, `2`; Jordan block | `r=1/4`, `5/4`; `r=-i log 2/(2π)`, `Re r=0`; `[[1,1],[0,1]]` not diagonalisable | holds | none |
| 3.2 Integer-lift and period change | `F=1`, lift 1; `1/12→13/12`; `B=i`, `w=2`, `R=1/2` and `R=1/4` | `a'(-1)=a(0)=1`; `d=wr-R=0`, `(2n+1/2)/2=n+1/4`; `R=1/4` gives `e^{2πi/4}≠B²=-1` | holds | N01 |
| 3.3 Diagonal transport; `reindex_exponent_lifts` | `P=I`, `s_j=r_j+m_j`; general `P` | `P_lj(e(r_j)-e(s_l))=0`; `d_jj=-m_j`, `a'_j(n)=a_j(n+m_j)`; one `simp` closes the Lean statement | holds; padding | C02 |
| 4.1 Three properties | standard inclusion; `B^N=I` | `t^n=[[1,n],[0,1]]≠I`; `X^N-1` separable over ℂ; image a quotient of `SL₂(ℤ/L)` | forward implications hold | none |
| 4.2 Factorisation; `kernel_containment_of_quotient_witness` | `L=1`; `L=6`: `A=diag(-1,1)`, `R=[[ω,1],[0,1]]`, `B=AR`; `L=0` | `B=I ⇒ A³=A² ⇒ A=I`; `R³=I`, `B=[[-ω,-1],[0,1]]`, `B⁶=I`, `ARA⁻¹R⁻¹=[[1,-2],[0,1]]`; probe without `hL`, 6 lines | holds; `hL` unused | C03 |
| Two-dimensional example | `A=diag(1,-1)`, `B=diag(1,ζ)`, `P=[[1,1],[0,1]]` | `(AB)³=diag(1,(-ζ)³)=I=A²`; `A'=[[1,-2],[0,-1]]`, `B'=[[1,ζ-1],[0,ζ]]`, `Q'=[[1,-1],[-1,2]]=|v₁-v₂|²+|v₂|²` | holds | none |
| Supplier BraidedFusionAndModularData §3.2 | relations there vs §1.3 | `(ST)³=τ⁻S²`, `S⁴=dim(C)²I`: `a=dim(C)²`, `b=τ⁻` | matches | none |

- Source locators checked against the text: 9 (Conrad p.1 and Theorem 1.1, Appendix C pp.17–19 with Theorem C.1, Theorem 3.2 p.7, Corollary 3.4 p.8; EGNO (8.63) p.231; Gannon Definition 2.1 pp.5–6 and the exponent passage of §2.2 p.6; Knopp–Mason §2.2 pp.4–6).
- Library declarations opened at the pin: `TauCeti.ModularGroup.slPresentation`, `slLift`, `slLift_S`, `slLift_R` (`TauCeti/NumberTheory/Modular/SpecialLinearPresentation.lean`), `S_inv_mul_R` (`TauCeti/NumberTheory/Modular/Generators.lean`), `S_sq`, `S_pow_four` (`TauCeti/LinearAlgebra/Matrix/SpecialLinearGroup/ModularGroup.lean`); Mathlib `MonoidHom.eq_of_eqOn_dense`, `SpecialLinearGroup.SL2Z_generators`, `ModularGroup.S_mul_S_eq`, `ModularGroup.coe_T_zpow`, `CongruenceSubgroup.Gamma`, `Gamma_mem'`, `instFiniteIndexGamma`, `HahnSeries.coeff_single_mul`.
- Cross-roadmap citations resolved: VectorValuedModularFunctions §§1.2, 1.3, 2.1, 2.2, 3.2, 4 and BraidedFusionAndModularData §3.2 (open heads), QSeriesPartitionsAndMockModularForms §§8.1, 8.4a (main): all exist with the cited subjects.
- Dependency check output: `depcheck: 34 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing outside the folder is changed.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: six `sorry` warnings, nothing else. `#check` comparison of the six elaborated types with the README: no section variables are used, no binder lost; the differences are C03 and C04.
- One-tactic and short-proof probes: `reindex_exponent_lifts` one `simp`; generator certificate 6 lines; intertwiner 8 lines; kernel containment 6 lines (without `hL`); all elaborate.
- Downstream use: linear representation from a projective pair (§1.3), 5 clauses: `SL(2, ℤ)`, `S`, `T` → Mathlib `ModularGroup`; projective relations → BraidedFusionAndModularData §3.2; scalar equations → hypotheses; existence → pinned `slLift`; uniqueness → `MonoidHom.eq_of_eqOn_dense` + `SL2Z_generators`.
- Downstream use: `ρ|_Γ(N)=1` supplied to VectorValuedModularFunctions §4.1, 4 clauses: `ρ_bar` and two generator equations → hypotheses; reduction map → Mathlib `SpecialLinearGroup.map`; `Γ(L)` as kernel → `CongruenceSubgroup.Gamma_mem'`; composite equals `ρ` → §1.2. Invariant form supplied to VectorValuedModularFunctions §1.3, 3 clauses: `Q` positive Hermitian → hypothesis; invariance on generators → hypotheses; invariance on all of `Γ` → §2.2.

Overlap check: read VectorValuedModularFunctions, BraidedFusionAndModularData, ModularDataClassificationCertificates §2.1, and the ownership passages of ModularCovariantDifferentialEquations, PrincipalPartsOfVectorValuedModularForms and CertifiedModularFunctionComputation; local integer-lift and diagonal transport: owner VectorValuedModularFunctions §2.2 (cited here); the `SL(2, ℤ)` presentation: owner the pinned Tau Ceti; the twelve normalised lifts of a modular datum (ModularDataClassificationCertificates §2.1) are specific scalars, not the general supplied lift of §1.3; nothing else shared.

Source independence: 11 passages compared with 4 sources (six at their locators, five further: §§1.3, 2.1, 3.2, 4.2 and the Lean docstrings, which have no counterpart in any source), none shared beyond formulas; largest share Conrad's notes, 5 of 9 locators; contents compared with Conrad's notes (generation, consequences, congruence subgroups, alternating quotients, three appendices): independent.

Research link: the central condition and exponents modulo integers are those of Gannon (2013) for vector-valued modular forms; the projective relations lifted in §1.3 are those of modular categories in Etingof–Gelaki–Nikshych–Ostrik (2015), §8.16; logarithmic expansions are Knopp–Mason (2009). Rests on the README's references and the texts read.

## Not verifiable

- none: all four cited texts were read at their locators.

## Source issues

- none

## For the human reviewers

- **Scope.** No cited source states the roadmap's targets as theorems; the sources supply conventions. Of the six statements of `Suggested.lean`, four were proved in probes of one to eight lines from pinned declarations (`slLift`, `MonoidHom.eq_of_eqOn_dense`, closure induction).
- **Scope.** The roadmap is organised around "certificates", defined in its Conventions as matrices with supplied proofs of exact equations. Whether such witness adapters are roadmap mathematics or implementation is for a human to decide.
