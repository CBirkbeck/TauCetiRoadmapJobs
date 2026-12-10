# Review of CertifiedModularFunctionComputation (pull request #5005 at 764641e)

**Verdict:** accepted

**Summary.** Accepted: this head repairs the four small corrections of the previous review (the consumer section of §3.5, the construction of the coloured Euler series in §4.3, the module docstring, the prose of the description), and a fresh recomputation of every inequality of Layers 1–3 and every formal statement of Layer 4, including the rewritten §4.3 against the pinned Mathlib, found nothing false. There are no findings and no small corrections; three format notes remain, none blocking. Four points on scope, attribution and the generated dependency list are left for the human reviewers.

## N01 — Two renamed letters are still written the old way in §3.4

After the approximate inverse became `Q_inv` and the Taylor order `N_exp`, the bound `r≥|I-QM_c|∞` (line 208) still writes `Q`, and the polynomial is still `P_N` (lines 180–183). Write `I-Q_inv M_c` and `P_(N_exp)`, or say once that `Q` abbreviates `Q_inv` there.

## N02 — Two words the text otherwise avoids

The `*Needs:*` line of §3.4 (line 240) still says "the optional ordinary-coordinate realification", where the rest of the section now says "the real-coordinate variant". The module docstring of `Suggested.lean` says "(roadmap on main)" and "(open roadmap)"; the roadmap names with their sections say the same without dating the file.

## N03 — A Check for §4.3 that the library already decides

With `b_m=1` for every `m`, the series of §4.3 is the partition series, and the pinned Tau Ceti proves its inverse identity as `Nat.Partition.partCountGenFun_mul_formalQPochhammerTail` at `a=1` (`TauCeti/Combinatorics/Enumerative/Partition/WeightedGenFun.lean`). A Check that the coloured construction with `f m l = Nat.multichoose 1 l = 1` returns that series would pin the convention that parts start at weight 1; the section would then also name the native declaration for the case it cites QSeriesPartitionsAndMockModularForms §3.5 for.

## Earlier findings

The previous review had no finding. Its small corrections and format notes:

- C01 (§3.5 sent its bound to FiniteLinearConstraintCertificates §3.3): repaired. Part 4 now reads "For rational real centers supplied to FiniteLinearConstraintCertificates §3.4, part 1", and part 5 "Downstream consumer: FiniteLinearConstraintCertificates §3.4, part 1"; that section at its head takes exactly an estimate at each admissible object's actual key.
- C02 (the coloured series had no cited construction): repaired. §4.3: "Construct the series over ℕ using `Nat.Partition.genFun` with `f m l=Nat.multichoose (b m) l`", and "These prefix identities follow from the native generating-function product and the colored-factor adapter by multiplication with the finite denominator". Checked against the pin below.
- C03 (docstring called a roadmap on main an open supplier): repaired. "planned in QSeriesPartitionsAndMockModularForms §§8.1, 8.4a … and VectorValuedModularFunctions §§1.1, 2.1 … There is no native declaration of that carrier/shifted coefficient map at the pins."
- C04 (the description's dependency list names a consumer as a supplier): the prose is repaired ("its bounds and enumeration are consumers, not suppliers"); the generated list still carries the line, see the human reviewers' section.
- N01 (missing spaces): repaired. N02 (inputs named in prose): repaired, each now has its section or declaration (`AddChar.sum_eq_ite`, CertifiedFourierApproximation §§1.2–1.3 and §§2.1–2.3, VectorValuedModularFunctions §2.2, FiniteLinearConstraintCertificates §4.6). N03 (letters used twice): repaired by renaming (`ω_n`, `Q_inv`, `q_alias`, `𝒬_seed`, `t_T`, `N_exp`, `I_pos`) and a scoping paragraph; residue in N01 above. N04 ("optional"): repaired except the one line in N02 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 coefficient bound | `n+r_i<0`; `n+r_i=0` | `a_i(n)e^(−2π(n+r_i)y₀)=∫F_i e^(−2πi(n+r_i)x)dx`; modulus ≤ `M₀` for either sign | holds | none |
| 1.2 tail, `β`, `A` | `y₀→√3/2`; `t<0`; `N_i+r_i=0` | `r₀>y₀ ⇔ 1/4+y₀²<1`; S-image height `y₀/(x²+y₀²)∈[r₀,1/y₀]`; tail sum `=δ_i(h)M₀`; `t<0` maximum at `1/y₀` | holds | none |
| 1.3 global bound | `k=0`; `σδ(r₀)=1` | `F(τ)=τ^(−k)ρ(S)⁻¹F(−1/τ)`, `|τ|≥y₀`; `M₀(1−σδ(r₀))≤σA‖u‖`; at equality no bound | holds | none |
| 2.1 matrix and extraction | `J=N_i−n₀,i`; `m−n=±J` | character sum `(−1)^(m−n)[J∣m−n]`; `|m−n|≤N_i−n₀,i−1<J` leaves `m=n`, value `u_i(n)` | holds | none |
| 2.2 residual | `x_j=−1/2` (lowest image) | `Im z_j≥r_s>y_s>y₀`; left ≤ `δ(y_s)M₀`; pulled back ≤ `y_s^(−k)s·δ(r_s)M₀` | holds | none |
| 3.1 minor | `D=∅`; `Q_inv=I, M_c=I, a=0` | `‖I−Q_inv M‖≤r+qa`; pinned theorem at `x=0`: `‖M⁻¹b‖≤q‖b‖/(1−θ)` | holds | none |
| 3.2 injectivity, dimension | `P=∅`; `p_free=0`; `κ=1` | `‖u‖≤max(1,c)‖p‖+κ‖u‖`; `p=0⇒u=0⇒M₀≤B·0⇒F=0`; `κ=1` gives nothing | holds | none |
| 3.3 enclosure | `D=∅` | `‖v+M⁻¹Cp‖=‖M⁻¹E‖≤bηB‖u‖≤bηB·max(1,c)/(1−κ)·‖p‖`; empty `D`: both sides 0 | holds | none |
| 3.4 entry enclosures | `Z={0}`, `N_exp=1`; `2R_exp=N_exp+1` | pin: `‖x‖/(n+1)≤1/2 ⇒` remainder ≤ `2‖x‖^n/n!`; at 0: `P=1`, `ε=0`; `|M−M_c|∞≤max_iΣ_j(e^Re+e^Im)` | matches pin | N01 |
| 3.5 parts 1–2 | `G=g₀=0`; `p=0`; no columns | dependent error `(T−hatT)u_P+hatT(u_P−hatGp−hatg)+e_D` ≤ `d_T(μ₀+Σμ_jp_j)+t_T(γ₀+Σγ_jp_j)`; `T−hatT=−M⁻¹(C+M hatT)` | holds | none |
| 3.5 part 3 | `n` retained; `J=n−n₀,i` (excluded); `h=y₀` | aliases `n+ℓJ`: `ℓ=−1` below `n₀,i` iff `J>n−n₀,i`; `ℓ≥1` sum `M₀e^(2π(n+r_i)y₀)q/(1−q)`; retained `n`: `H_nu=u_i(n)e^(2π(n+r_i)y_s)=a_i(n)` | holds | none |
| 3.5 part 4 | no columns; consumer hypothesis | `|ξ_n|+h_n‖u‖+v_n(d₀+Σd_jp_j)≤ω_n(μ₀+Σμ_jp_j)+v_n(d₀+Σd_jp_j)=δ_n+Σe_njp_j`; consumer §3.4 part 1 asks this at the actual key | holds; pointer fits | none |
| 4.1 predicates | zero; `c=1/2`; `c=−1`; `c=i` | integral ∧ nonnegative-real ⇔ natural; `1/2` fails first, `−1` and `i` fail second | holds | none |
| 4.2 transport | formal series `Σn!Xⁿ` | no convergent realization, hypothesis fails, nothing concluded | holds | none |
| 4.3 construction | `b≡0`; `b_m=1`; `b_1=2` | `multichoose(0,l)=0` (factor 1); `multichoose(1,l)=1` (partition series); `multichoose(2,l)=l+1`, coefficient of `X^l` in `(1−X)^(−2)` | matches `hasProd_genFun` (indices `i+1`, `j+1`) | N03 |
| 4.3 Lean statement | `N=0`; `b_1=1` only; `C=1+X+5X²` | `N=n=0` gives `C(0)=1`; `C=ΣXⁿ`, `N=1`: `1,0`; wrong `C`: `N=n=2` gives `4≠0`, excluded | holds; `C` unique | none |
| 4.4 part 2, Lean statement | `A=0`; `B=X, A=1`; `B=2` (excluded) | `c_n=a_n+Σb_mc_(n−m)`; `0`; `ΣXⁿ`; `B(0)=2` gives `C=−A` | holds | none |
| 4.4 parts 1, 3 | `D=1+X`; `d₀=2` | `1−X+X²−…` integral, not nonnegative; `2c₀=a₀` needs `2∣a₀` | holds | none |
| 4.5 seed sum | `H₁=H₂=1`; multiplicity 0 | `(1,0)`, `(0,1)` both give 1; zero output not strictly positive | holds | none |
| 4.6 filters | cutoff `N` | `1−X^(N+1)`: `−1` at `N+1`; `1+X^(N+1)/2`: `1/2` at `N+1` | holds | none |
| 4.7 ownership | QSeriesPartitionsAndMockModularForms §§1.4, 3.5 on main | §1.4: `∏_(j≥1)(1−aXʲ)`, unit tail, scalar change; §3.5: `Nat.Partition.genFun (fun _ _ => 1)` with Pak2002 | resolves | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions, 4.1, 4.2 | QSeriesPartitionsAndMockModularForms §§8.1, 8.4a | yes, main | yes | general carrier and expansion with parabolic monodromy |
| Conventions, 4.1, 4.2 | VectorValuedModularFunctions §§1.1, 1.2, 2.1 | yes, open head | yes | integral weight; `ρ(−I)=(−1)^k` on the value span; shifted expansion, uniform lower bounds |
| 1.1 | CertifiedFourierApproximation §1.1 | yes, open head | yes | period-integral bound, negative exponent |
| 1.2 | CertifiedFourierApproximation §§1.2–1.3 | yes | yes | geometric truncation; shifted tail with the two-endpoint factor |
| 2.1 | SamplingAndDiscreteFourierAnalysis Conventions | yes, main | yes | `ZMod.dft`, unnormalized, negative exponent |
| 2.1 | CertifiedFourierApproximation §§2.1–2.2 | yes | yes | context for the sampled extraction |
| 3.1, 3.4, 3.5 | CertifiedFourierApproximation §§3.1, 3.2 | yes | yes | `η=η₀+sa` there is `θ=r+qa` here; realification constants `√2` |
| 3.1, 3.4, 3.5 | IntervalArithmeticAndVerifiedEnclosures §5.1 | yes, main | yes | norm and spectral tests, real induced norm |
| 3.3, 3.5 | CertifiedFourierApproximation §§2.1–2.3 | yes | yes | alias bound, perturbed samples, shifted transport with the height factor |
| 3.4 | IntervalArithmeticAndVerifiedEnclosures §§1.1, 2.1–2.2, 4.1–4.2 | yes | yes | endpoint rules, expressions, inclusion, rounded evaluation |
| 3.4 | FloatingPointArithmetic §§1.1, 2.1 | yes, main | yes | formats, rounding functions |
| 3.5, 4.1 | VectorValuedModularFunctions §2.2 | yes | yes | `u_P=(D R_P C_key)p+D R_P k₀`; integer-lift transport `a'_j(n)=a_j(n+m_j)`; names §3.5 here as the analytic consumer |
| 3.5 | FiniteLinearConstraintCertificates §3.4 part 1 (consumer) | yes, open head | yes | actual-object error at the actual key, `Re a_j(F)≥0`, nonnegative key |
| 4.3 | QSeriesPartitionsAndMockModularForms §§1.4, 3.5 | yes | yes | one-parameter tail, scalar change; ordinary partition specialization |
| 4.3 | HabiroCyclotomicCompletions §1.1 | yes, main | yes | coefficientwise stabilization of the integral product |
| 4.3 | ClassicalArithmeticCompletion §2.31 | yes, main | yes | a formal identity specialises on a disc |
| 4.4 | PrincipalPartsOfVectorValuedModularForms §2.5 | yes, open head | yes | right-matrix recurrence |
| 4.6 | FiniteLinearConstraintCertificates §4.6 (consumer) | yes | yes | end-to-end candidate-superset theorem |

- Source locators checked against the text: 6 (BMR2022 §3.1 at line 379, sample grid (3.1) at line 387, the non-rigorous warning at lines 407–409, Remark 3.2 at line 543, PSL₂ at lines 64–65; MagnussonRaum2022 abstract at lines 11–12 and Theorem A at lines 55–56). All support the README.
- Library declarations opened at the pin: Mathlib `Nat.Partition.genFun`, `coeff_genFun`, `hasProd_genFun` (`[CommSemiring R] [TopologicalSpace R] [T2Space R]`), `Complex.exp_bound'`, `Complex.exp_add`, `Real.pi_gt_d20`, `Real.pi_lt_d20`, `Matrix.linfty_opNorm_def`, `Matrix.linfty_opNorm_mulVec`, `PowerSeries.isUnit_iff_constantCoeff`, `PowerSeries.coeff_invOfUnit`, `AddChar.sum_eq_ite`; Tau Ceti `Matrix.det_ne_zero_and_norm_inv_mulVec_sub_le`, `Nat.Partition.partCountGenFun_mul_formalQPochhammerTail`. The commit hashes in the README's links are the pins.
- Cross-roadmap citations resolved: 18 rows above over 10 roadmaps (6 on main, 4 at open heads); every section exists and states what is used.
- Dependency check: `depcheck: 34 roadmaps, 157 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing outside the folder changes.
- Automatic checks: all passed. Elaboration: `sorry` on the two theorems is the only warning. The three elaborated signatures were compared with §4.3 and §4.4 part 2: same generality, every binder explicit, no section variable.
- One-tactic probe on copies: neither theorem closes with `simp`, `rfl`, `simp_all`, `aesop`, `omega` or `exact?`. No padding. Duplication: the pinned Tau Ceti has the one-parameter tail (`b≡1`) only; no coloured product, no collocation statement.
- Headlines: dimension bound (§3.2), enclosure (§3.3), affine enclosure (§3.5): not statable, named in the docstring with the missing carrier; Euler product (§4.3) and positive denominator (§4.4 part 2): stated.
- Downstream use: dimension bound of §3.2, 6 clauses: function space → VectorValuedModularFunctions §§1.1, 1.2; expansion with fixed lower bounds → its §2.1; `σδ(r₀)<1` → §1.3; `η` → §2.2; `b, c` → §§3.1, 3.4; `κ<1 ⇒ dim≤|P|` → §3.2. Downstream use: affine enclosure for FiniteLinearConstraintCertificates §3.4 part 1, 5 clauses: admissible objects and real key → hypothesis, VectorValuedModularFunctions §2.2; key nonnegative → hypothesis; `Re a_j(F)≥0` → caller; rational `q, v` → `Re C_n, Re c_n` of §3.5 part 4; error `δ_n+Σe_njp_j` at the actual key → §3.5 part 4. Downstream use: natural coefficients of `A/(1−B)`, 3 clauses: series over ℕ → Mathlib `PowerSeries`; `B(0)=0` → `constantCoeff`; conclusion → `Suggested.lean`.

Overlap check: read CertifiedFourierApproximation, FiniteLinearConstraintCertificates, PrincipalPartsOfVectorValuedModularForms, VectorValuedModularFunctions, IntervalArithmeticAndVerifiedEnclosures (ModularCovariantDifferentialEquations and ModularRepresentationCertificates: not cited, not read beyond the closest-roadmap listing); alias bound and perturbation step: owner CertifiedFourierApproximation §§2.1, 3.2, cited; generic injective ⇒ finite-dimensional: owner Mathlib and CertifiedFourierApproximation §3.3, specialised here; finite key and its projection identity: owner VectorValuedModularFunctions §2.2, which names §3.5 here as owner of the scaled analytic consumer; outward rational rows and candidate coverage: owner FiniteLinearConstraintCertificates §§3.4, 4.6. A search of the open heads and main for collocation on a horocycle and for Hejhal's method found no other plan.

Source independence: 7 passages compared with 2 sources, none shared (the sample points of §2.1 differ from the source's half-offset grid (3.1)); largest share BMR2022, 2 of 2 numbered locators; contents compared with BMR2022 §§1–6: independent, no layer corresponds to a section of it.

Research link: Layers 1–3 give proved error bounds for Hejhal's method as Berghaus–Monien–Radchenko (2022, §3.1) describe it for the modular group, where they call the practice non-rigorous; Magnusson–Raum (2022) is the algebraic alternative. Rests on the README's sources section and BMR2022 §3.

## Not verifiable

- Whether the published versions of the two arXiv papers keep the numbering read here (arXiv 2207.13365 and 2202.06676): the published texts were not read.
- The four open roadmaps cited were read at their heads in the sections cited, not in full.

## Source issues

- none

## For the human reviewers

- **Scope.** The README's sources section says its inequalities are "not asserted as that paper's certified theorem": the bounds of Layers 1–3 are derived in the roadmap and stated in no refereed source it cites; both sources are arXiv preprints.
- **Scope.** The subject is error certificates for a numerical method (rational enclosures, rounding, centres; `README.md` §§3.4–3.5). The statements are inequalities, but the planning principles exclude computational algorithms and certificates; whether this falls inside is yours to decide.
- **Attribution.** The README now ends (lines 806–807) with "Scope and contributors: Jin-Cheng Guu; the original Sol 6.1-assisted roadmap work; Codex; …", and the description carries the same credit. Whether a README carries such a line is a project decision.
- **Dependency list.** The description's generated list of open suppliers includes FiniteLinearConstraintCertificates, which the README cites only as a consumer (§§3.5, 4.6) and which lists this roadmap among its downstream instances; if that list holds merges back, the two wait on each other.
