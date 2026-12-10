# Review of CertifiedModularFunctionComputation (pull request #5005 at 4d2978d)

**Verdict:** accepted

**Summary.** Accepted: every inequality of Layers 1–3 and every implication and control of Layer 4, including the new §§4.6–4.7, was recomputed and holds, all cross-roadmap citations resolve to sections that state what is used, and the two Lean statements elaborate and are true on the instances tried. There are no findings and no small corrections; two format notes on the new text, none blocking. Five points on scope, the generated dependency list and attribution are left to the human reviewers.

## N01 — The new §§4.6–4.7 carry status words and proof-engineering policy where the mathematics is a hypothesis

In the `*Needs:*` line of §4.6 (line 780) and in §4.7 (line 839) the providers "remain **OPEN**", and the closing paragraph of §4.7 (lines 866–874) writes `checker_sound` in code font, a name declared nowhere, and says `native_decide` "is prohibited". A reader a year from now cannot tell a hypothesis from a status. It would read as mathematics if the providers were called hypotheses of the section ("these are inputs of the statement, proved separately for each actual sequence") and the acceptance condition were stated in prose (accepted exact data imply the stated arithmetic or whole-tail bound).

## N02 — An undefined abbreviation and three library names without their namespace

"FLC" (line 866) is used once and never introduced; the rest of the README writes FiniteLinearConstraintCertificates. In the `*Needs:*` line of §4.6 (line 774), `coeff_invOfUnit`, `mul_invOfUnit` and `invOfUnit_mul` are the Mathlib declarations `PowerSeries.coeff_invOfUnit`, `PowerSeries.mul_invOfUnit`, `PowerSeries.invOfUnit_mul` in `Mathlib/RingTheory/PowerSeries/Inverse.lean`.

## Previous findings

The previous review (of `fc54bdf`) had no finding, no small correction and no format note, so there is nothing to check as repaired. The 187 lines changed since insert §§4.6–4.7 and renumber the former §§4.6–4.7 to §§4.8–4.9; the roadmap is not on main and no other roadmap, on main or open, cites its §4.6 or §4.7 (the two that cite it name §§1.1–3.5 and §3.5).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 coefficient bound | period integral at height `y₀` | integrand modulus `≤M₀·exp(2π(n+r_i)y₀)`; negative `n+r_i` gives a factor `<1` | holds | none |
| 1.2 tail `δ_i(h)` | `y₀=1/2`, `N=1`, `r=0`, `h=r₀=1`; `N_i+r_i<0` | geometric sum `e^(-π)/(1−e^(-π))≈0.0452`; monotone in height only if `N_i+r_i≥0` | holds; hypothesis needed | none |
| 1.2 heights and `β` | `x=0`, `x=±1/2`, `y₀=1/2` | `Im(−1/τ)=y₀/(x²+y₀²)`: `1/y₀=2` and `r₀=1`; `r₀>y₀ ⇔ y₀<√3/2`; exponential monotone, max at an endpoint | holds | none |
| 1.3 `M₀≤B‖u‖` | `S=(0,−1;1,0)`; `k=0`; `k<0` | `F(τ)=τ^(-k)ρ(S)⁻¹F(−1/τ)`; `|τ|^(-k)≤y₀^(-k)` needs `k≥0`; `M₀(1−σδ)≤σA‖u‖` | holds | none |
| 2.1 character sum | `J=1,m−n=1`; `J=2,m−n=2`; `J=4,m−n=1` | `e^(-πi)=−1=(−1)¹`; `(1/2)(e^(-2πi)+1)=1`; `0` | holds | none |
| 2.1 exact extraction | `|m−n|≤N_i−n₀,i−1<J` | only `m=n` survives, value `u_i(n)`; fractional shifts cancel | holds | none |
| 2.2 residual | `y_s=0.7` | `r_s=0.7/0.74≈0.946>y₀`; `E=` pulled-back tail − left tail, `‖E‖≤(δ(y_s)+σ_sδ(r_s))M₀` | holds | none |
| 3.2 injectivity | `p_free=0`; `D=∅`; `P=∅` | `‖u‖≤max(1,c)‖p‖+κ‖u‖`; `p=0⇒u=0⇒M₀=0⇒F=0`; `D=∅`: `b=0`, `κ=0` | holds | none |
| 3.3 enclosure | from `v+M⁻¹Cp=M⁻¹E|ℛ` | `≤bηM₀≤bηB‖u‖≤bηB·max(1,c)/(1−κ)·‖p‖` | holds | none |
| 3.1/3.4 minor certificate | `Q_inv=I, M_c=I, a=0`; `θ≥1` | `‖I−Q_inv M‖≤r+qa`; `r=0`: `‖M⁻¹‖≤q/(1−θ)=1`; pin needs `‖1−RA‖<1` | holds | none |
| 3.4 Taylor enclosure | `z=0,N_exp=1`; pin hypothesis | `P=1`, `ε=0`; pin: `‖x‖/(n+1)≤1/2 ⇒ ‖exp x−Σ‖≤2‖x‖^n/n!` | as cited | none |
| 3.5 part 2 block bound | dependent block | `(T−hatT)u_P+hatT(u_P−hatGp−hatg)+e_D`; `≤(d_Tμ0+t_Tγ0)+Σ(d_Tμj+t_Tγj)p_j`; `T−hatT=−M⁻¹(C+M hatT)` | holds | none |
| 3.5 part 3 alias bound | retained `n`; `n≥N_i`; `h=y₀` | selector gives `a_i(n)`; `n≥N_i`: `H_n u=0`, bound weaker than §1.1; `h=y₀`: `q_alias=1` | holds (loose, as stated) | none |
| 3.5 part 4 output bound | `ξ_n+(H_n−hatH_n)u+hatH_n(u−hatUp−hatu0)` | `≤(t_nBK+h_nK)‖u_P‖+v_n(d0+Σd_jp_j)=δ_n+Σe_nj p_j` | holds | none |
| 4.1 predicates | zero function; `1/2` | zero: integral, real nonnegative, natural; `1/2`: real nonnegative, not integral | holds | none |
| 4.2 formal-to-analytic transport | `b_m=m!` formal product; equal series on a disc | coefficient of `q^m` is `≥m!`: radius 0, so no realization; equal convergent series have equal coefficients | holds; convergence is an input | none |
| 4.9 ownership and library claims | pins; QSeriesPartitionsAndMockModularForms §§1.4, 3.5 | `genFun`, `hasProd_genFun`, `coeff_invOfUnit` exist at the pin; §3.5 on main states `Π_K·P̂₊(1;X)=1` | as cited | none |
| 4.3 colored Euler (README and Lean) | `b≡0`; `b_1=2` only; `b≡1`; `N=0` | `C=1`; `(1−X)⁻²`: `multichoose 2 l=l+1`, prefix `2−2=0`; partitions `1,1,2,3,5`; `C(0)=1` | holds | none |
| 4.4.2 geometric denominator (Lean) | `A=1,B=X+X²`; `B=1,A=0,C=−1`; `B=2` | `1,1,2,3`: `c_2=0+1+1`; without `B(0)=0`: `C=−1` allowed, `C=−A` | holds; `hB` needed | none |
| 4.4.1 unit denominator | `1/(1+X)` | `1,−1,1,…`: integral, not nonnegative | holds | none |
| 4.6 signed Euler factors | `e_m<0`, `e_m>0`, degree `n` | `(1−X^m)^e` unit of `ℤ⟦X⟧`; factors `m>n` are `1` mod `X^(n+1)` | holds | none |
| 4.6 recurrence and controls | `2c=1`; `0·c=0`; `1+X^(B+1)/2`; `X⁻¹` | `2∤1`; `c=1/2` allowed; integral through `B`, not at `B+1`; `(X:ℚ⟦X⟧)⁻¹=0` proved by `simp` at the pin | holds | none |
| 4.7 whole-tail bound and controls | `M=0,E=1/10,c=−1/20`; `1−X^(B+1)`; `M=E` | `|c−M|=1/20≤E`, `c<0`; prefix nonnegative, coefficient `−1` at `B+1`; `Re c≥M−E=0` | holds | none |
| 4.5 controls | `H1=H2=1` | `(1,0)` and `(0,1)` both give `F=1` | holds | none |
| 4.8 controls | `1−X^(N+1)`, `1+X^(N+1)/2` | same prefix as `1` through `N`; then `−1`, `1/2` | holds | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions, 4.1, 4.2 | QSeriesPartitionsAndMockModularForms §§8.1, 8.4a | yes, main | yes | carrier, cusp growth, expansion with parabolic monodromy |
| Conventions, 4.1, 4.2 | VectorValuedModularFunctions §§1.1, 1.2, 2.1 | yes, open head | yes | integral-weight specialization, central compatibility, fixed cusp expansion |
| 1.1 | CertifiedFourierApproximation §1.1 | yes, open head | yes | period-integral coefficient bound |
| 1.2 | CertifiedFourierApproximation §§1.2–1.3 | yes, open head | yes | geometric truncation, real shift, principal part subtracted |
| 2.1 | SamplingAndDiscreteFourierAnalysis Conventions | yes, main | yes | unnormalized negative-exponent DFT |
| 2.1, 3.3, 3.5 | CertifiedFourierApproximation §§2.1–2.3 | yes, open head | yes | alias bound, perturbed samples, shifted transport (origin 0; the origin phase is handled here) |
| 3.1, 3.4, 3.5 | CertifiedFourierApproximation §§3.1, 3.2 | yes, open head | yes | `√2` realification; complex residual perturbation |
| 3.1, 3.4, 3.5 | IntervalArithmeticAndVerifiedEnclosures §§1.1, 2.1–2.2, 4.1–4.2, 5.1 | yes, main | yes | endpoint rules, expressions, inclusion theorem, rounding, residual norm test |
| 3.4 | FloatingPointArithmetic §§1.1, 2.1 | yes, main | yes | formats, rounding functions |
| 3.5, 4.1 | VectorValuedModularFunctions §2.2 | yes, open head | yes | key positions, affine projection identity, integer-lift transport |
| 3.5, 4.8 | FiniteLinearConstraintCertificates §3.4 part 1, §4.6 | yes, open head | yes (as consumer) | hypothesis shape of its part 1 is met with `a_j=Re a_i(n;F)` |
| 4.3, 4.9 | QSeriesPartitionsAndMockModularForms §§1.4, 3.5 | yes, main | yes | formal q-Pochhammer products; ordinary partition series |
| 4.3 | HabiroCyclotomicCompletions §1.1 | yes, main | yes | elementary q-calculus |
| 4.3 | ClassicalArithmeticCompletion §2.31 | yes, main | yes | formal identities on a disc |
| 4.4 | PrincipalPartsOfVectorValuedModularForms §2.5 | yes, open head | yes | right-matrix recurrence with resonance |
| 4.6 | ModularCovariantDifferentialEquations §3.5 | yes, open head | yes | `I_L(α+n)c_n+R_n=0`, free coefficient at a root |
| 4.7 | CertifiedFourierApproximation §§1.1–1.3 | yes, open head | yes | named only as upper bounds that give no sign |

- Source locators checked against the text: 3 (BMR2022 §3.1 and Remark 3.2, at BMR2022 lines 379–470 and 543–546; MagnussonRaum2022 Theorem A, line 55). The sampled targets of Layers 1–4 carry no source locator: each is derived in the README, and each derivation was recomputed (table above).
- Library declarations opened at the pins: Mathlib `Complex.exp_bound'`, `Complex.exp_add`, `Real.pi_gt_d20`, `Real.pi_lt_d20`, `Matrix.linfty_opNorm_def`, `Matrix.linfty_opNorm_mulVec`, `AddChar.sum_eq_ite`, `Nat.Partition.genFun`, `coeff_genFun`, `hasProd_genFun` (`CommSemiring`, `T2Space`), `PowerSeries.isUnit_iff_constantCoeff`, `coeff_invOfUnit`, `mul_invOfUnit`, `invOfUnit_mul`, `inv_eq_zero`, `coeff_mul`, `coeff_map`; Tau Ceti `Matrix.det_ne_zero_and_norm_inv_mulVec_sub_le`, `Nat.Partition.partCountGenFun_mul_formalQPochhammerTail`, `partCountGenFun_eq_invOfUnit_formalQPochhammerTail`. The two commits in the README's links are the pins.
- Cross-roadmap citations resolved: 17 rows over 12 roadmaps (6 on main, 6 at open heads).
- Dependency check: `depcheck: 33 roadmaps, 151 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing outside the folder changes.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: `sorry` on the two theorems is the only warning. `#check @name` types agree with the README statements of §4.3 and §4.4 part 2; no section variable is in play. One-tactic probe (`simp`, `simp_all`, `rfl`, `aesop`): neither theorem closes.
- The module docstring's claim that the pins have no vector-valued modular-function carrier was checked: the pinned Tau Ceti has scalar `IsWeakForm` only.
- Downstream use: §3.2 injectivity and `dim≤|P|`, 6 clauses: carrier → QSeriesPartitionsAndMockModularForms §8.1 with VectorValuedModularFunctions §1.1; shifted expansion → VectorValuedModularFunctions §2.1; `M₀≤B‖u‖` → §1.3; `Lu=E` → §2.2; minor bounds → §§3.1, 3.4 and the pinned residual theorem; identity theorem → Mathlib. Not statable at the pins (carrier), as the docstring says.
- Downstream use: §3.5 affine enclosure for FiniteLinearConstraintCertificates §3.4 part 1, 5 clauses: `u_P=Gp+g0` → hypothesis, shape from VectorValuedModularFunctions §2.2; `p≥0` → hypothesis; `u_D=Tu_P+e_D` → §3.3; `a_i(n)=H_n u+ξ_n` → §3.5 part 3 with CertifiedFourierApproximation §§2.1–2.3; rational rows → §3.4. Downstream use: Layer 4 formal headlines, both stated in `Suggested.lean`.

Overlap check: read CertifiedFourierApproximation, FiniteLinearConstraintCertificates, PrincipalPartsOfVectorValuedModularForms, ModularCovariantDifferentialEquations, VectorValuedModularFunctions, IntervalArithmeticAndVerifiedEnclosures; Fourier tails, alias bounds and the complex residual principle: owner CertifiedFourierApproximation, cited; candidate-superset theorem: owner FiniteLinearConstraintCertificates, named as consumer; scalar and right-matrix recurrences: owners ModularCovariantDifferentialEquations §3.5 and PrincipalPartsOfVectorValuedModularForms §2.5, cited; key and its affine identity: owner VectorValuedModularFunctions §2.2, cited; interval residual test: owner IntervalArithmeticAndVerifiedEnclosures §5.1, cited; nothing owned twice. ModularRepresentationCertificates was not read beyond its title.

Source independence: 8 passages compared with 2 sources (§§1.1, 2.1, 2.2, 3.4, 4.6, 4.7, the sources paragraph, the module docstring), none shared; largest share BMR2022, 2 of 2 numbered locators; contents compared with BMR2022 (its §§2–5: background, Hejhal's method, numerical linear algebra, genus-zero subgroups): independent.

Research link: Layers 1–3 give proved error bounds for Hejhal's method as Berghaus–Monien–Radchenko (2022, §3.1) describe it for the modular group, where they call the truncation choice non-rigorous; Magnusson–Raum (2022) is the algebraic alternative for weight at least 2. Rests on the README's sources section and BMR2022 §3.1.

## Not verifiable

- Whether the published versions of the two papers keep the arXiv numbering read (2207.13365v1, 2202.06676v2): the published texts were not read.
- The description's statement that hosted CI passed for this head: not checked; the local elaboration above was.

## Source issues

- none

## For the human reviewers

- **Scope.** The README's sources section says its inequalities are "not asserted as that paper's certified theorem": the bounds of Layers 1–3 are derived in the roadmap and stated in no refereed source it cites; both sources are arXiv preprints.
- **Scope.** The subject is error certificates for a numerical method (rational enclosures, rounding, centres; `README.md` §§3.4–3.5). The planning principles exclude computational algorithms and certificates; whether inequalities of this kind fall inside is yours to decide.
- **Scope.** The new §§4.6–4.7 state elementary implications (integer combinations and unit quotients stay integral; `|c−M|≤E≤M` gives `Re c≥0`) and mark every substantive input as open (`README.md` lines 780, 839). No source is cited for them.
- **Merge order.** The description's generated list of open suppliers names FiniteLinearConstraintCertificates, which this README (§3.5 part 5, §4.8) and that roadmap's own "Downstream instances" section both treat as the consumer side, not a supplier.
- **Attribution.** The README ends (line 1008) with "Scope and contributors: Jin-Cheng Guu; the original Sol 6.1-assisted roadmap work; Codex; …", and the description carries the same credit. Whether a README carries such a line is a project decision.
