# Review of CertifiedModularFunctionComputation (pull request #5005 at 7599296)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired (`Suggested.lean` now states the two Layer 4 headlines and its docstring names the three that are not statable), and recomputing every inequality of Layers 1–3 and every formal statement of Layer 4 found nothing false. There are four small corrections (a consumer section that does not fit what §3.5 delivers, an overstated supplier sentence in §4.3, a docstring that calls a roadmap on main an open supplier, and a dependency list that names a consumer as a supplier) and four format notes, none blocking. Three points on scope and attribution are left for the human reviewers.

## C01 — §3.5 hands its bound to FiniteLinearConstraintCertificates §3.3, whose hypothesis it does not meet; the fitting section is §3.4 part 1

Part 4 of §3.5 (line 394) and the consumer sentence of part 5 (line 435) send the real-part bound to FiniteLinearConstraintCertificates §3.3. At its head that section assumes a coefficient function `g_j(p)` defined for every `p≥0` with the error bound on the whole orthant. §3.5 proves something else, and says so: a bound for each actual `F` at its own key, with "No realization of arbitrary p" and no claim that the key determines `F` (two forms with one key give two values, so there is no function of `p`). The statement that takes exactly this input is §3.4 part 1 of that roadmap (a type `X`, `key : X → ℝ^d`, `a_j : X → ℂ`, the estimate at each admissible object's actual key), and its §4.8 names §3.4 part 1 as what feeds its Layer 4. Cite §3.4 part 1 in both places; §3.3 can stay as the special case when the key is surjective and injective.

## C02 — §4.3 calls the coloured prefix identities "the existing product/stabilization output", but the cited supplier constructs a different product

A reader who follows the `*Needs:*` line of §4.3 to QSeriesPartitionsAndMockModularForms §1.4 finds the one-parameter product `∏_(j≥1)(1−aX^j)` and its prefix agreement, not `∏_(m≥1)(1−X^m)^(−b_m)` with independent exponents; §3.5 there is the case `b_m=1`. So the series `C` of the text has no cited construction. The pinned Mathlib has one: `Nat.Partition.hasProd_genFun` in `Mathlib/Combinatorics/Enumerative/Partition/GenFun.lean`, with weight `f m l = Nat.multichoose (b m) l`, gives the product of the factors `1 + Σ_(l≥1) multichoose(b_m, l) X^(ml) = (1−X^m)^(−b_m)` over any commutative semiring, in particular over ℕ, where naturality of the coefficients is immediate. §4.7 mentions `Nat.Partition.genFun` only as a supplier of the other roadmap. Name it in the `*Needs:*` line of §4.3 as the construction of `C`, and reword the sentence at line 529 to say that the prefix identities follow from it by multiplying with the finite denominator.

## C03 — The module docstring of `Suggested.lean` calls QSeriesPartitionsAndMockModularForms an open supplier

The docstring (lines 19–20) says the carrier comes from "the open suppliers VectorValuedModularFunctions §§1.1,2.1 and QSeries §§8.1,8.4a". The second is QSeriesPartitionsAndMockModularForms, which is on main; only VectorValuedModularFunctions is still open. The reason the three analytic headlines are not statable is right and should be the one given: the pinned Tau Ceti has no declaration of the space of vector-valued modular functions with its shifted coefficient map (its only vector-valued statements are the coset theta inversion laws under `NumberTheory/ModularForms/ThetaSeries/`). Write the roadmap's full name and say "planned in … §§8.1, 8.4a and VectorValuedModularFunctions §§1.1, 2.1; no declaration at the pins".

## C04 — The dependency list of the description names FiniteLinearConstraintCertificates as a supplier that merges first; the prose and the README call it a consumer

The `depends-on` block lists "#4976 FiniteLinearConstraintCertificates" among "suppliers still open; they merge first", while the paragraph above it says "finite linear constraints are a downstream application" and the README (§3.5 part 5, and the ownership section) gives the direction as §3.5 → FiniteLinearConstraintCertificates only. That roadmap in turn lists this one among its "Downstream instances", so each pull request would wait for the other. The three real open suppliers are VectorValuedModularFunctions, CertifiedFourierApproximation and PrincipalPartsOfVectorValuedModularForms. The block is generated from the README's citations: it should not count a citation made in a sentence that names a consumer.

## N01 — Missing spaces before digits and signs

In Layer 4 and in the docstrings a number is glued to the preceding word some twenty times ("are1 modulo", "factor1", "is1", "are0", "with0<|q|<1", "multiplicity0", "as1 but", "or-1", "and(0,1)", "Layer4", "of3.2", "weight1", "throughN"). "coefficients are0" reads as a symbol.

## N02 — Five inputs are named in prose where a section or declaration exists

"CertifiedFourierApproximation's geometric tail estimates" (§1.2; it is §§1.2–1.3 there), its "coefficient extraction and unscaling" (§3.3; §§2.1–2.3), "the existing exact reindexing adapter" (§4.1; the integer-lift transport of VectorValuedModularFunctions §2.2), "the candidate-superset theorem" (§4.6; FiniteLinearConstraintCertificates §4.6, a consumer), and "native finite cyclic-character orthogonality" (§2.1; Mathlib `AddChar.sum_eq_ite` or `AddChar.expect_eq_ite`).

## N03 — Letters still used for two objects

`β_i(n)` (§1.2) and `β_n` (§3.5 part 4); `Q` (the approximate inverse of §3.4, the ratio of §3.5 part 3, the predicate of §4.5); `t` (the exponent of §1.2, the bound on `hatT`); `N` (cutoffs, Taylor order, prefix length); `A`, `B`, `C` (analytic constants in Layers 1–3, formal series in Layer 4).

## N04 — "optional"

The real-coordinate route (§§3.1, 3.4, 3.5 and the ownership section) and the strict-positivity predicate of §4.1 are called optional; a roadmap states each item or leaves it out. "The real-coordinate variant" and "Strict positivity on a specified index set" say the same without the word.

## Earlier findings

- R01 (no `Suggested.lean`): repaired. The file states `natural_coefficients_of_colored_euler_product` and `natural_coefficients_of_positive_geometric_denominator`, and its docstring says "The analytic injectivity/dimension headline of3.2, conditional enclosure3.3, and affine actual-object enclosure3.5 require the vector-valued modular-function carrier".
- C01 (wrong section for the orthogonality): repaired. §2.1 now displays the character sum and cites "SamplingAndDiscreteFourierAnalysis Conventions for the negative-exponent unnormalized DFT".
- C02 (restriction of scalars): repaired. §3.4: "the native `Matrix.det_ne_zero_and_norm_inv_mulVec_sub_le` applies directly over ℂ … No restriction of scalars is needed."
- C03 (unit denominator is a Mathlib fact): repaired. §4.4 part 1: "It is not a new implementation target."
- C04 (`M₀` used twice): repaired for `M_c`, `ℛ`, `p_free`, `R_exp`, `ε_T`, `d_T`; the remainder is N03.
- C05 (consumer listed under consumption): repaired, "Downstream consumer: FiniteLinearConstraintCertificates §3.3 …"; the section number is C01 above.
- C06 (description): repaired. It now says the pull request adds the roadmap, names four layers and three open suppliers.
- C07 ("Fourier collocation" attributed to the source): repaired. Lines 5–8 define the term; the source entry says "Fourier collocation is the terminology defined here".
- N01–N04: repaired, except the residue recorded in N02 and N04 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 coefficient bound | `n+r_i<0`; `n+r_i=0` | `a_i(n)e^(−2π(n+r_i)y₀)=∫F_i e^(−2πi(n+r_i)x)dx`; modulus ≤ `M₀` for either sign | holds | none |
| 1.2 tail, `β`, `A` | `y₀→√3/2`; `t<0`; `N_i+r_i=0` | `r₀>y₀ ⇔ 1/4+y₀²<1`; image heights `[r₀,1/y₀]`; tail `=M₀e^(−2π(N_i+r_i)(h−y₀))/(1−e^(−2π(h−y₀)))`; `t<0` max at `1/y₀` | holds | none |
| 1.3 global bound | `k=0`; `σδ(r₀)=1` | `‖F(τ)‖≤|τ|^(−k)s‖F(−1/τ)‖`, `|τ|≥y₀`; `M₀(1−σδ(r₀))≤σA‖u‖`; at equality no bound | holds | none |
| 2.1 matrix and extraction | `J=N_i−n₀,i`; `m−n=±J` | character sum `(−1)^(m−n)[J∣m−n]`; `|m−n|≤N_i−n₀,i−1<J` leaves `m=n`; value `u_i(n)` | holds | N02 |
| 2.2 residual | `x_j=−1/2` (lowest image) | `Im z_j≥r_s>y_s>y₀`; left ≤ `δ(y_s)M₀`; right ≤ `y_s^(−k)s·δ(r_s)M₀` | holds | none |
| 3.1 minor | `D=∅`; `Q=I, M_c=I, a=0` | `‖I−QM‖≤r+qa`; pinned theorem with `x=0`: `‖M⁻¹b‖≤q‖b‖/(1−θ)` | holds | none |
| 3.2 injectivity, dimension | `P=∅`; `p_free=0`; `κ=1` | `‖u‖≤max(1,c)‖p‖+κ‖u‖`; `p=0⇒u=0⇒M₀≤B·0`; `κ=1` gives nothing | holds | none |
| 3.3 enclosure | `D=∅` | `‖v+M⁻¹Cp‖=‖M⁻¹E‖≤bηB·max(1,c)/(1−κ)·‖p‖`; empty `D`: both sides 0 | holds | none |
| 3.4 entry enclosures | `Z={0}`, `N=1`; `2R_exp=N+1` | `Complex.exp_bound'`: `‖x‖/(n+1)≤1/2 ⇒` remainder ≤ `2‖x‖^n/n!`; at 0: `P_1=1`, `ε=0` | matches pin | none |
| 3.5 parts 1–2 | `G=g₀=0`; `p=0`; no columns | dependent error `(T−hatT)u_P+hatT(u_P−hatGp−hatg)+e_D` ≤ `(d_Tμ₀+tγ₀)+Σ(d_Tμ_j+tγ_j)p_j`; `T−hatT=−M⁻¹(C+M hatT)` | holds | none |
| 3.5 part 3 | `n` retained; `J=n−n₀,i` (excluded); `h=y₀` | aliases `n+ℓJ`: `ℓ<0` vanish iff `J>n−n₀,i`; `ℓ≥1` sum `M₀e^(2π(n+r_i)y₀)Q/(1−Q)`; retained `n`: `H_nu=a_i(n)` | holds | none |
| 3.5 part 4 | no columns; consumer hypothesis | `|ξ_n|+h_n‖u‖+v_n(d₀+Σd_jp_j)≤δ_n+Σe_njp_j`; consumer §3.3 wants a function of `p`, §3.4 part 1 an actual-object bound | holds; pointer wrong | C01 |
| 4.1 predicates | zero; `c=1/2`; `c=−1`; `c=i` | integral ∧ nonnegative-real ⇔ natural; `1/2` fails first, `−1` and `i` fail second | holds | none |
| 4.2 transport | formal series with radius 0 | coefficients `n!`: no realization, hypothesis fails, nothing concluded | holds | none |
| 4.3 Euler product, Lean statement | `b≡0`; `b_1=1` only; `C=1+X+5X²` | `C=1`; `C=ΣX^n`, `N=1`: coefficients `1,0`; wrong `C`: `N=n=2` gives `4≠0`, excluded | holds; `C` unique | C02 |
| 4.4 part 2, Lean statement | `A=0`; `B=X, A=1`; `B=2` (excluded) | `c_n=a_n+Σb_mc_(n−m)`; `0`; `ΣX^n`; `B(0)=2` gives `C=−A` | holds | none |
| 4.4 parts 1, 3 | `D=1+X`; `d₀=2` | `1−X+X²−…`: integral, not nonnegative; `2c₀=a₀` needs `2∣a₀` | holds | none |
| 4.5 seed sum | `H₁=H₂=1`; multiplicity 0 | `(1,0)`, `(0,1)` both give 1; zero output not strictly positive | holds | none |
| 4.6 filters | cutoff `N` | `1−X^(N+1)`: `−1` at `N+1`; `1+X^(N+1)/2`: `1/2` | holds | none |
| 4.7 ownership | QSeriesPartitionsAndMockModularForms §§1.4, 3.5 on main | §1.4: `∏(1−aX^j)`, unit tail; §3.5: `Nat.Partition.genFun (fun _ _ => 1)`; both Mathlib names exist at pin | resolves | C02 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions, 4.1, 4.2 | QSeriesPartitionsAndMockModularForms §§8.1, 8.4a | yes, main | yes | general carrier and expansion; real semisimple case is the specialization |
| Conventions, 4.1, 4.2 | VectorValuedModularFunctions §§1.1, 1.2, 2.1 | yes, open head | yes | integral weight, central compatibility on the value span, shifted expansion with uniform lower bounds |
| 1.1 | CertifiedFourierApproximation §1.1 | yes, open head | yes | period-integral bound, negative exponent |
| 1.2, 3.3 | CertifiedFourierApproximation (no section) | §§1.2–1.3, 2.1–2.3 | yes | N02 |
| 2.1 | SamplingAndDiscreteFourierAnalysis Conventions | yes, main | yes | `ZMod.dft`, unnormalized, negative exponent |
| 2.1 | CertifiedFourierApproximation §§2.1–2.2 | yes | yes, not needed for exactness | context only |
| 3.1, 3.4, 3.5 | CertifiedFourierApproximation §§3.1, 3.2 | yes | yes | `η=η₀+sa` there is `θ=r+qa` here; realification constants `√2` |
| 3.1, 3.4, 3.5 | IntervalArithmeticAndVerifiedEnclosures §5.1 | yes, main | yes | real induced-norm residual bound |
| 3.4 | IntervalArithmeticAndVerifiedEnclosures §§1.1, 2.1–2.2, 4.1–4.2 | yes | yes | endpoint rules, expressions, inclusion, rounded evaluation |
| 3.4 | FloatingPointArithmetic §§1.1, 2.1 | yes, main | yes | formats, rounding functions |
| 3.5 | CertifiedFourierApproximation §§2.1–2.3 | yes | yes | disk alias bound with `k=n−n₀,i`, `r=e^(−2πh)`, `ρ=e^(−2πy₀)`; origin phase is this roadmap's |
| 3.5 | VectorValuedModularFunctions §2.2 | yes | yes | `u_P=(D R_P C_key)p+D R_P k₀`; names §3.5 here as its consumer |
| 3.5 | FiniteLinearConstraintCertificates §3.3 (consumer) | yes, open head | no | C01: §3.4 part 1 fits |
| 4.3 | QSeriesPartitionsAndMockModularForms §§1.4, 3.5 | yes | partly | C02 |
| 4.3 | HabiroCyclotomicCompletions §1.1 | yes, main | yes | coefficientwise stabilization of the integral product |
| 4.3 | ClassicalArithmeticCompletion §2.31 | yes, main | yes | formal identity specialises on a disc |
| 4.4 | PrincipalPartsOfVectorValuedModularForms §2.5 | yes, open head | yes | right-matrix recurrence |

- Source locators checked against the text: 5 (BMR2022 §3.1 at line 379, the non-rigorous warning at lines 406–409, Remark 3.2 at line 543, PSL₂ at lines 64–65; MagnussonRaum2022 abstract at lines 11–12 and Theorem A at line 55). All support the README.
- Library declarations opened at the pin: `Complex.exp_bound'` (`Analysis/Complex/Exponential.lean`), `Real.pi_gt_d20`, `Real.pi_lt_d20`, `Matrix.linfty_opNorm_def`, `Matrix.linfty_opNorm_mulVec`, `PowerSeries.isUnit_iff_constantCoeff`, `PowerSeries.coeff_invOfUnit` (`RingTheory/PowerSeries/Inverse.lean`), `PowerSeries.coeff_mul`, `PowerSeries.coeff_map`, `Nat.Partition.genFun`, `Nat.Partition.hasProd_genFun`, `AddChar.sum_eq_ite`; Tau Ceti `Matrix.det_ne_zero_and_norm_inv_mulVec_sub_le`. The two commit hashes in the README's links are the pins.
- Cross-roadmap citations resolved: 17 rows above over 9 roadmaps (5 on main, 4 at open heads); every section exists.
- Dependency check: `depcheck: 34 roadmaps, 157 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing outside the folder changes.
- Automatic checks: all passed. Elaboration: `sorry` on the two theorems is the only warning. The three elaborated signatures were compared with §4.3 and §4.4 part 2: same generality, no section variable involved.
- One-tactic probe on a copy: neither theorem closes with `simp`, `rfl`, `simp_all`, `exact?`, `omega` or `aesop`. No padding.
- Headlines: dimension bound (§3.2), enclosure (§3.3), affine enclosure (§3.5): not statable, named in the docstring; Euler product (§4.3) and positive denominator (§4.4 part 2): stated.
- Downstream use: dimension bound of §3.2, 6 clauses: function space → VectorValuedModularFunctions §§1.1, 1.2; expansion with fixed lower bounds → its §2.1; `σδ(r₀)<1` → §1.3; `η` → §2.2; `b, c` → §§3.1, 3.4; `κ<1 ⇒ dim≤|P|` → §3.2. Downstream use: affine enclosure for FiniteLinearConstraintCertificates, 5 clauses: admissible objects and real key → hypothesis, VectorValuedModularFunctions §2.2; key nonnegative → hypothesis; `Re a_j(F)≥0` → caller; rational `q, v` → `Re C_n, Re c_n` of §3.5 part 4; error `δ_n+Σe_njp_j` at the actual key → §3.5 part 4 (fits §3.4 part 1 there, C01). Downstream use: natural coefficients of `A/(1−B)`, 3 clauses: series over ℕ → Mathlib `PowerSeries`; `B(0)=0` → `constantCoeff`; conclusion → `Suggested.lean`.

Overlap check: read CertifiedFourierApproximation, FiniteLinearConstraintCertificates, PrincipalPartsOfVectorValuedModularForms, VectorValuedModularFunctions, IntervalArithmeticAndVerifiedEnclosures (ModularCovariantDifferentialEquations: not cited, headings only); alias bound and perturbation step: owner CertifiedFourierApproximation §§2.1, 3.2, cited; generic injective ⇒ finite-dimensional: owner Mathlib and CertifiedFourierApproximation §3.3, specialised here; finite key and its projection identity: owner VectorValuedModularFunctions §2.2, which names §3.5 here as owner of the scaled analytic consumer; outward rational rows: owner FiniteLinearConstraintCertificates §§3.3–3.4. No other roadmap, open or on main, plans collocation on a horocycle.

Source independence: 7 passages compared with 2 sources, none shared (the sample points of §2.1 differ from the source's half-offset grid); largest share BMR2022, 2 of 2 numbered locators; contents compared with BMR2022 §§1–6: independent, no layer corresponds to a section of it.

Research link: Layers 1–3 give proved error bounds for Hejhal's method as Berghaus–Monien–Radchenko (2022, §3.1) describe it for the modular group, where they call the practice non-rigorous; Magnusson–Raum (2022) is the algebraic alternative. Rests on the README's sources section and BMR2022 §3.

## Not verifiable

- Whether the published versions of the two arXiv papers keep the numbering read here (arXiv v1 of 2207.13365, v2 of 2202.06676): the published texts were not read.
- The four open suppliers were read at their heads in the sections cited, not in full.

## Source issues

- none

## For the human reviewers

- **Scope.** The README's sources section says its inequalities are "not asserted as that paper's certified theorem": the bounds of Layers 1–3 are derived in the roadmap and stated in no refereed source it cites; both sources are arXiv preprints.
- **Scope.** The subject is error certificates for a numerical method (rational enclosures, rounding, centres; `README.md` §§3.4–3.5). The statements are inequalities, but the planning principles exclude computational algorithms and certificates; whether this falls inside is yours to decide.
- **Attribution.** The pull-request description credits "Sol 6.1-assisted roadmap work" and "Codex drafting and source review"; the README no longer carries such a line. Whether the description should is a project decision.
