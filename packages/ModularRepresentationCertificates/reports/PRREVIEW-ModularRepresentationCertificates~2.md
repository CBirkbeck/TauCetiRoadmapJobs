# Review of ModularRepresentationCertificates (pull request #5002 at 7254336)

**Verdict:** needs changes

**Summary.** Changes are needed: four findings. The pinned Tau Ceti already proves the presentation of `SL(2, ℤ)` and its universal property, which §1.1 plans as new work and attributes to an unproved supplier target; the Check of §4.2 on `B^L=I` is false for `L ≤ 5`; this roadmap and VectorValuedModularFunctions cite each other; and the folder has no `Suggested.lean` although its headline statements can be written at the pins. There are three small corrections and four format notes, and one scope question for the human reviewers.

## R01 (P2) — The presentation of `SL(2, ℤ)` and the homomorphism it gives from a pair with `A⁴=1`, `(AB)³=A²` are already in the pinned Tau Ceti, so §1.1 plans and attributes to a supplier what the library has

An implementer reading §1.1 would wait for BraidedFusionAndModularData §3.2 and then build an adapter that exists. The supplier table says of the presentation "This is an owned implementation target; the adapter must not treat an unchecked signature as a proved native equivalence", and that is not the state of the library at the pin. `TauCeti/NumberTheory/Modular/SpecialLinearPresentation.lean` has `TauCeti.ModularGroup.slPresentation : PresentedGroup slRelators ≃* SL(2, ℤ)` (relators `s⁴`, `s² r⁻³`, with `r ↦ R = S T`) and its universal property `TauCeti.ModularGroup.slLift (a b : G) (h4 : a ^ 4 = 1) (h : a ^ 2 = b ^ 3) : SL(2, ℤ) →* G` for every group `G`, with `slLift_S` and `slLift_R`; `TauCeti/NumberTheory/Modular/Amalgam.lean` has `sl2zPresentationEquiv`, and `TauCeti.ModularGroup.modularEquiv` is the `PSL(2, ℤ)` triangle presentation that §1.1 cites FuchsianOrbifolds §§2.3, 2.6 for. I elaborated the existence half of §1.1 for an arbitrary target group in five lines: `slLift A (A * B) h4 h3.symm`, then `T = S⁻¹ * R` (`TauCeti.ModularGroup.S_inv_mul_R`). The uniqueness half and the generator-equality statement of §1.2 are Mathlib's `MonoidHom.eq_of_eqOn_dense` applied to `SpecialLinearGroup.SL2Z_generators`, which also elaborated.

The smallest change: in §1.1, its `*Needs:*` line, the supplier table and the scope paragraph, cite `TauCeti.ModularGroup.slPresentation`, `slLift`, `slLift_S`, `slLift_R` as the pinned supplier of the presentation and of the homomorphism, and keep as this roadmap's target only what is new (the passage to `GL(V)` and to `Representation ℂ SL(2, ℤ) V`, and the word-evaluation statement). BraidedFusionAndModularData §3.2 then remains a supplier of §1.3 alone (its two projective relations), and FuchsianOrbifolds drops out of the `*Needs:*` line of §1.1.

## R02 (P2) — This roadmap and VectorValuedModularFunctions cite each other

No merge order exists while both citations stand. Here §§2.2, 2.3, 3.1, 3.2 and 4.2 consume VectorValuedModularFunctions §§1.2, 1.3, 2.1, 3.2 and 4; at the head of its open pull request, the `*Needs:*` line of VectorValuedModularFunctions §2.2 (README lines 143–145) reads "exact gauge transport from ModularRepresentationCertificates §3.3". The dependency check reports the cycle through the two open pull requests.

The chain at section level is VectorValuedModularFunctions §2.1 → §3.1 here → §§3.2–3.3 here → VectorValuedModularFunctions §2.2, so ownership can move one way. The smallest repair on this side: move the integer-lift reindexing and the diagonal-coordinate transport (§§3.2–3.3, which need only a diagonal translation and the expansion of VectorValuedModularFunctions §2.1) into VectorValuedModularFunctions Layer 2, and cite them here from §3; or state in the other pull request that its §2.2 proves the reindexing itself and drop its citation of §3.3.

## R03 (P2) — The Check of §4.2 that `B^L=I` "is not a proof for every element of Γ(L)" is false for `L ≤ 5`

The last Check of §4.2 (line 157) says "The statement `B^L=I` proves only that one parabolic word lies in the kernel; it is not a proof for every element of Γ(L)." For `L = 1, …, 5` the normal closure of `t^L` in `SL₂(ℤ)` is all of `Γ(L)`, so `B^L=I` does give `Γ(L) ≤ ker ρ`. Computation: the group `⟨s,t | s⁴, (st)³=s², t^L⟩` has the central element `z=s²` of order at most 2, and its quotient by `z` is the triangle group `Δ(2,3,L)`, of order 1, 6, 12, 24, 60 for `L = 1, …, 5`; so its order is at most 2, 12, 24, 48, 120. It maps onto `SL₂(ℤ/L)`, of order 1, 6, 24, 48, 120. For `L = 3, 4, 5` the orders agree, so the map is an isomorphism. For `L = 1`: `t=1` gives `s³=s²`, so `s=1`. For `L = 2`: neither central extension of `S₃` by `C₂` has an element of order 2 and one of order 4 with the required relation (in `C₂×S₃` the central involution is not a square; in the dicyclic group the only involution is central and then `(st)³ ≠ s²`), so `z=1`. For `L ≥ 6` the triangle group is infinite and the Check is right. The same qualification applies to the summary's "separate properties" and to "or from `B^L=I` alone" in §4.2, which are true only as statements about what this adapter uses.

The smallest change: restrict the Check to `L ≥ 6` with its witness (`Δ(2,3,L)` is infinite, so there are representations with `B^L=I` and infinite image), and say that for `L ≤ 5` the implication holds as a separate theorem that this adapter does not use.

## R04 (P2) — The folder has no `Suggested.lean`, and its headline statements are statable at the pins

Without the file nothing fixes the carriers: whether `ρ` is a `MonoidHom` into `V ≃ₗ[ℂ] V`, into `Matrix.GeneralLinearGroup`, or a `Representation`, and whether the statements are for `SL(2, ℤ)` with Mathlib's `ModularGroup.S`, `ModularGroup.T`. The README has one schematic `example` about `PresentedGroup.toGroup` and six interface names in a table; none states a result of this roadmap. The statements can be written now: a probe I elaborated states §1.1 as `∃ ρ : SL(2, ℤ) →* G, ρ S = A ∧ ρ T = B` from `A ^ 4 = 1` and `(A * B) ^ 3 = A ^ 2`, and §1.2 as `ρ S = σ S → ρ T = σ T → ρ = σ`, importing only `TauCeti.NumberTheory.Modular.SpecialLinearPresentation`, `Mathlib.LinearAlgebra.Matrix.FixedDetMatrices` and `Mathlib.NumberTheory.ModularForms.CongruenceSubgroups`; both elaborate. The generator tests of §§2.1–2.2 need only `LinearMap` and `Matrix.PosDef`, and §4.2 only `CongruenceSubgroup.Gamma` and `Matrix.SpecialLinearGroup.map`.

The smallest change: add `Suggested.lean` stating the headlines that remain this roadmap's own after R01 (the scalar-lift statement of §1.3, the two generator tests of §§2.1–2.2, the coefficient transport of §3.3 on Laurent series, the kernel containment of §4.2), each with `sorry`, and say in its module docstring which are not statable and what they lack.

## C01 — §§1.1, 1.2, 2.1 and 2.2 are stated for `GL(V)` over ℂ and for `s,t`, below the generality at which they hold

The homomorphism of §1.1 exists for every target group (the pinned `slLift` has `{G : Type*} [Group G]`); equality on generators (§1.2), the intertwiner test (§2.1) and invariance of a form (§2.2) hold for every group and every generating set, over any commutative ring for §2.1. Stated only for finite-dimensional complex `V` and the two modular generators, they leave the general statements unowned and are special cases. Would the general form (a group `G`, a set `S` with `Subgroup.closure S = ⊤`) be the target, with the modular group as its Check?

## C02 — The display of §3.2 at width `w` does not use the exponents of §3.1

§3.1 defines `r_j` by `E⁻¹BE=diag(exp(2πi r_j))` with `B=ρ(t)`, and §3.2 (line 117) writes `F_j(τ)=exp(2πi r_j τ/w) ∑_n a_j(n) exp(2πi n τ/w)`. With `F(τ+1)=BF(τ)` the gauge is `exp(2πi r_j τ)`; the factor `exp(2πi r_j τ/w)` is right only when `r_j` is an exponent of the action of `t^w`, as in VectorValuedModularFunctions §2.1. For `w=2`, `r_j=1/4`, the displayed `F_j` satisfies `F_j(τ+1)=exp(2πi r_j)F_j(τ)` only if `(n+1/4)/2 − 1/4 ∈ ℤ` for every `n` in the support, which no integer satisfies. The reindexing rule `a'_j(n)=a_j(n+m_j)` is unaffected. Say that `w=1` for a representation of the full group, or that at width `w` the exponents are those of the action of `t^w`.

## C03 — No target carries a locator

The source locators stand only in the closing reference list, so a reader of §4.1 cannot tell that the surjectivity of reduction and `SL₂(ℤ)/Γ(N) ≅ SL₂(ℤ/N)` are Conrad, Theorem 3.2 and Corollary 3.4, or that the central condition of §2.3 is Gannon, Definition 2.1. Put each locator at the claim it supports. The exponent passage of Gannon cited as "§2.2, pp.6–7" is on p.6; p.7 belongs to §2.3.

## N01 — Six names in code font are declared nowhere

The interface table gives `representation_of_generator_certificate`, `representation_of_scalar_lift_witness`, `intertwiner_of_generator_witness`, `invariant_form_of_generator_witness`, `reindex_exponent_lifts`, `kernel_containment_of_quotient_witness`. A reader who searches for them finds nothing. Declare them in `Suggested.lean` (R04) or write them as proposed names in prose.

## N02 — Missing spaces

"function1 and shift0", "shift1/12 changed to13/12", "index0 to index-1", "Theorem1.1", "AppendixC", "Layers2–4", "VectorValuedModularFunctions1.3", "sign+1", "Sol6.1".

## N03 — Library names without their namespace

`S_mul_S_eq`, `coe_T_zpow` and `T` in the Mathlib row of the supplier table are `ModularGroup.S_mul_S_eq`, `ModularGroup.coe_T_zpow`, `ModularGroup.T`; `S_pow_four` is `TauCeti.ModularGroup.S_pow_four`.

## N04 — The word "certificate" and the last paragraph

"Certificate" is used throughout for a tuple of matrices with proofs of equations; a sentence in the Conventions defining it once as mathematical data (not a checkable file or procedure) would settle how it is read. The closing paragraph on how the text was drafted is process narrative inside the reference section; the credit can stay as one line.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions: `s²=(st)³=-I` | `s=[[0,-1],[1,0]]`, `t=[[1,1],[0,1]]` | `st=[[0,-1],[1,1]]`, `(st)²=[[-1,-1],[1,0]]`, `(st)³=-I`, `s²=-I` | holds | none |
| 1.1 Exact relation witness | scalars `(-i, e^{2πi/12})`, `(1,2)`, `A=B=I`; arbitrary group via pinned `slLift` | `AB=e^{-πi/3}`, cube `-1=A²`; `(1·2)³=8≠1`; probe elaborates existence in 5 lines | true; already in pinned Tau Ceti | R01, R04, C01 |
| 1.2 Word evaluation, generator equality | `s²`, `ts` vs `st` | `ρ(s²)=A²`; `ts=s⁻¹(st)s`, `ts=[[1,-1],[1,0]]≠st`; equality is `MonoidHom.eq_of_eqOn_dense` + `SL2Z_generators` | true; one library lemma | R01, C01 |
| 1.3 Scalar lift | `A=2I,B=3I`; `(λ,μ)=(1/2,1/3)`, `(1/2,-1/3)`, `(-i/2, e^{2πi/12}/3)` | `a=16`, `b=216/4=54`; `λμ³b = 1, -1, (-i/2)(i/27)54=1`; central `λ²A² = +1, —, -1`; `(A'B')³=λ³μ³bA²=λ²A²` | holds; lift not unique | none |
| 2.1 Intertwiner on generators | `P=0`; `P=B=t`, `A=s` | `PB=BP`; `PA=ts=[[1,-1],[1,0]]`, `AP=st=[[0,-1],[1,1]]`; inverse: `PA⁻¹=A'⁻¹P` from invertibility of `A,A'` | holds | C01 |
| 2.2 Hermitian witness | `Q'=(P⁻¹)*QP⁻¹`, `A'=PAP⁻¹`; two-dimensional example | `A'*Q'A'=(P⁻¹)*A*QAP⁻¹=Q'`; `A'=[[1,-2],[0,-1]]`, `B'=[[1,ζ-1],[0,ζ]]`, `Q'=[[1,-1],[-1,2]]`, form `|v₁-v₂|²+|v₂|²` | holds | C01 |
| 2.3 Central compatibility | `γ=-I` in `F(γτ)=(cτ+d)^kρ(γ)F(τ)`; scalar `A=-i` | `F=(-1)^kρ(-I)F`, so `A²=(-1)^k` on values; `A²=-1` forces `k` odd; `U=0` either sign | holds; Gannon Def. 2.1(ii) agrees | none |
| 3.1 Diagonal translation witness | eigenvalues `i`, `2`; Jordan block; `B^N=I` | `r=1/4` or `5/4`; `r=-i log2/(2π)`, real part 0; `[[1,1],[0,1]]` not diagonalisable; `r=a/N` | holds | none |
| 3.2 Integer-lift reindexing | `F=1`, shifts `0→1`, `1/12→13/12`; width `w=2`, `r=1/4` | `a'(n)=a(n+m)`: `a'(-1)=a(0)=1`; at `w=2` gauge `exp(2πi rτ/w)` gives multiplier `e^{2πi(n+r)/2}≠e^{2πi r}` | rule holds; display wrong for `w>1` | C02 |
| 3.3 Transport in diagonal coordinates | `P=I`, `s_j=r_j+m_j`; general `P` | `P_lj(e(r_j)-e(s_l))=0`; `h'_l=∑P_lj q^{r_j-s_l}h_j`; `m_jj=-m_j`, `a'_j(n)=a_j(n+m_j)`, same as 3.2 | holds | R02 (ownership) |
| 4.1 Three separate properties | standard inclusion; `B^N=I` | `t^n=[[1,n],[0,1]]≠I`; `X^N-1` separable over ℂ, so `B` semisimple; `Γ(L)≤ker ⇒` image a quotient of `SL₂(ℤ/L)` | forward implications hold | none |
| 4.2 Congruence factorisation | `L=1`; `L=1..5` vs `L≥6` for `B^L=I` | `SL₂(ℤ/1)` trivial so `A=B=I`; orders `≤2,12,24,48,120` vs `1,6,24,48,120`, `z=1` at `L=1,2`; `Δ(2,3,6)` infinite | statement holds; last Check false for `L≤5` | R03 |
| Supplier: BraidedFusionAndModularData §3.2 | relations there vs §1.3 | `(ST)³=τ⁻S²`, `S⁴=dim(C)²I`: `a=dim(C)²`, `b=τ⁻`; presentation `⟨s,t|(st)³=s²,s⁴=1⟩` planned there | matches §1.3; presentation is already at the pin | R01 |

- Source locators checked against the text: 9 (Conrad p.1, Theorem 1.1, Appendix C pp.17–19 with Theorem C.1, Theorem 3.2 p.7, Corollary 3.4 p.8; EGNO (8.63) p.231; Gannon Definition 2.1 pp.5–6 and the exponent passage p.6; Knopp–Mason §2.2 pp.4–6).
- Library declarations opened at the pin: `ModularGroup.S`, `ModularGroup.T`, `ModularGroup.coe_T_zpow`, `ModularGroup.S_mul_S_eq` (`Mathlib/LinearAlgebra/Matrix/SpecialLinearGroup.lean`), `SpecialLinearGroup.SL2Z_generators` (`Mathlib/LinearAlgebra/Matrix/FixedDetMatrices.lean`), `PresentedGroup.toGroup`, `.of`, `.unique`, `MonoidHom.eqOn_closure`, `CongruenceSubgroup.Gamma`, `Gamma_mem'`, `instFiniteIndexGamma`, `TauCeti.ModularGroup.S_sq`, `S_pow_four`, `slRelators`, `slPresentation`, `slLift`, `slLift_S`, `slLift_R`, `sl2zPresentationEquiv`, `modularEquiv`, `R`, `S_inv_mul_R`.
- Cross-roadmap citations resolved: BraidedFusionAndModularData §3.2 (open head), VectorValuedModularFunctions §§1.2, 1.3, 2.1, 3.2, 4 (open head), FuchsianOrbifolds §§2.3, 2.6 and QSeriesPartitionsAndMockModularForms §§8.1, 8.4a (main): all exist with the cited subjects.
- Dependency check output: `CYCLE through open pull requests: ModularRepresentationCertificates (#5002) cites VectorValuedModularFunctions; VectorValuedModularFunctions (#4974) cites ModularRepresentationCertificates (no merge order exists while all of these stand)`; `depcheck: 34 roadmaps, 157 edges, 1 problem(s)`. No UPWARD line.
- Automatic checks: one failure, the missing `Suggested.lean`, confirmed (R04). No file outside the folder is changed. Elaboration: there is no Lean file to elaborate; a probe of §§1.1–1.2 and of the README's `example` elaborates with no error after building the one imported Tau Ceti module. No `#check` comparison was possible.
- Downstream use: §1.1 (the representation of a relation pair), 5 clauses: `SL(2, ℤ)`, `S`, `T` → Mathlib `ModularGroup`; relations → hypotheses; existence → pinned `TauCeti.ModularGroup.slLift`; uniqueness → `MonoidHom.eq_of_eqOn_dense` + `SL2Z_generators`; `GL(V)` → Mathlib `V ≃ₗ[ℂ] V`.
- Downstream use: gauge transport consumed by VectorValuedModularFunctions §2.2, 4 clauses: diagonal `B`, `B'` → §3.1; integers `m_lj` → §3.3; expansion → VectorValuedModularFunctions §2.1; coefficient uniqueness → QSeriesPartitionsAndMockModularForms §8.4a; the consumer is also a supplier (R02).
- Downstream use: kernel containment consumed by VectorValuedModularFunctions §4.1, 4 clauses: `ρ_bar` and its two generator equations → hypotheses; reduction map → Mathlib `SpecialLinearGroup.map`; `Γ(L)` as its kernel → `CongruenceSubgroup.Gamma_mem'`; equality of the composite with `ρ` → §1.2.

Overlap check: read VectorValuedModularFunctions, PrincipalPartsOfVectorValuedModularForms, CertifiedModularFunctionComputation, FiniteLinearConstraintCertificates and ModularFormsPartII §7.3; shared objects: the integer-lift coefficient transport (§§3.2–3.3 here, consumed by VectorValuedModularFunctions §2.2 while that roadmap supplies §3.1: owner to be settled, R02); the `SL(2, ℤ)` presentation (owner: pinned Tau Ceti, R01). Nothing else shared.

Source independence: 7 passages compared with 4 sources, none shared beyond formulas; largest share Conrad's notes, 5 of 10 locators; contents compared with Conrad's notes (generation, congruence subgroups, alternating quotients, three appendices): independent.

Research link: the central condition and exponent choices are those of Gannon (2013) for vector-valued modular forms, the logarithmic expansions those of Knopp–Mason (2009), and the projective relations lifted in §1.3 those of modular categories in Etingof–Gelaki–Nikshych–Ostrik (2015), §8.16; rests on the README's references and the texts read.

## Not verifiable

- none: all four cited texts were read at their locators.

## Source issues

- none

## For the human reviewers

- **Scope.** §§1.1–1.2 follow in at most six lines from declarations at the pin (`TauCeti.ModularGroup.slLift`, `MonoidHom.eq_of_eqOn_dense`); §§2.1, 2.2, 4.2 are closure arguments on two generators. No cited source states these as theorems; the sources supply conventions only.
- **Scope.** The roadmap is organised around "certificates" (matrices with supplied proofs of equations). Whether such witness adapters are roadmap mathematics or implementation is for a human to decide; README lines 13, 21, 228.
