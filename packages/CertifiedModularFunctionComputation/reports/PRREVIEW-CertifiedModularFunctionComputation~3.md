# Review of CertifiedModularFunctionComputation (pull request #5005 at 3ed54f8)

**Verdict:** needs changes

**Summary.** Changes are needed, for one reason: the folder has no `Suggested.lean`, so the roadmap has no acceptance test, although at least its Layer 4 headline statements can be written against the pinned Mathlib today. The mathematics of Layers 1–4 was recomputed inequality by inequality and no false statement was found. There are seven small corrections and four format notes, none blocking, and three points on scope and attribution are left for the human reviewers.

## R01 (P2) — The folder has no `Suggested.lean`, and at least the Layer 4 headlines are statable at the pins

A roadmap is accepted against the headline theorems its Lean file states; here `TauCetiRoadmap/CertifiedModularFunctionComputation/` holds only `README.md` and `metadata.toml`, so there is nothing to build and nothing an implementer is tested against. The README's last table calls its entries "specification signatures", but none is written down.

At least one headline needs only Mathlib. The positive-denominator statement of §4.4 part 2 elaborates as follows against the pinned Mathlib (`sorry` the only warning):

```lean
import Mathlib.RingTheory.PowerSeries.Inverse
open PowerSeries
theorem natural_coefficients_of_positive_geometric_denominator
    (A B : PowerSeries ℕ) (hB : constantCoeff B = 0) (C : PowerSeries ℤ)
    (hC : C * (1 - B.map (Nat.castRingHom ℤ)) = A.map (Nat.castRingHom ℤ)) (n : ℕ) :
    ∃ m : ℕ, coeff n C = (m : ℤ) := by
  sorry
```

The smallest repair: add `Suggested.lean` in the house form (module docstring, `namespace TauCetiRoadmap.CertifiedModularFunctionComputation`), stating the Layer 4 headlines that need only formal power series (§4.3 and §4.4 part 2), and saying in the module docstring which headlines are not statable and what each lacks: the injectivity and dimension bound of §3.2, the enclosure of §3.3 and the affine enclosure of §3.5 need the carrier of vector-valued modular functions with its shifted expansion, which the pinned Tau Ceti does not have (it is VectorValuedModularFunctions §§1.1, 2.1, still an open roadmap). No stand-in for those.

## C01 — The finite orthogonality used in §2.1 is not what SamplingAndDiscreteFourierAnalysis §1.1 states

The `*Needs:*` line of §2.1 (line 83) cites SamplingAndDiscreteFourierAnalysis §1.1 for the exact extraction of `u_i(n)`. That section, on main, is Parseval's identity for the DFT on `ℤ/N`. What §2.1 uses is the character sum `(1/J)Σ_j exp(2πi(m−n)x_j) = (−1)^(m−n)·[J ∣ m−n]` with the sample origin `−1/2`, followed by `|m−n|<J`. Cite that roadmap's Conventions for the normalization, as CertifiedFourierApproximation does, and name the character-sum identity as the input instead of §1.1.

## C02 — The inverse bound of §3.4 does not need restriction of scalars: the pinned Tau Ceti has it over ℂ

§3.4 (lines 185–190) applies IntervalArithmeticAndVerifiedEnclosures §5.1 to `ℂ^D` regarded as a real normed space. The argument is correct (that supplier's theorem is for any finite-dimensional real normed space, and with `x̃=0` it gives `‖M⁻¹‖≤q/(1−θ)`), but the pinned Tau Ceti already has `Matrix.det_ne_zero_and_norm_inv_mulVec_sub_le` in `TauCeti/Analysis/Matrix/ApproximateInverse.lean` for a square matrix over any normed field in the row-sum operator norm, and CertifiedFourierApproximation §3.2 already consumes it over ℂ for the same perturbation step (`η=η₀+sa` there is `θ=r+qa` here). Cite that declaration, or CertifiedFourierApproximation §3.2, and keep the realification sentence only for the rational real-coordinate route.

## C03 — §4.4 part 1 is a Mathlib fact, so as a target it asks an implementer for nothing

That a series `D` over ℤ with `D(0)=±1` is a unit, and that `A/D` therefore has integer coefficients, is `PowerSeries.isUnit_iff_constantCoeff` in `Mathlib/RingTheory/PowerSeries/Basic.lean`; the recurrence displayed is `PowerSeries.coeff_invOfUnit` in `Mathlib/RingTheory/PowerSeries/Inverse.lean`. The test statement `∃ C, C * D = A` closed in four lines from the first. §4.7 nevertheless lists `integral_coefficients_of_unit_denominator` among the implementation targets. Keep the paragraph as background and as the `1/(1+X)` control, cite the two declarations, and drop the name from the list of targets.

## C04 — `M₀` denotes two different objects in §3.4, and several other letters are reused

From §1.1 on, `M₀(F)` is the horocycle supremum, and §3.4 itself ends by using it through `B` and `η`; but lines 176–180 of §3.4 introduce "a rational complex center M₀" of the minor `M` and write `|M−M₀|∞≤a` and `|I−QM₀|∞`. A reader of §3.5, which uses `M0(F)` again, cannot tell the two apart by notation. Rename the centre (for instance `M_c`). The same holds, less seriously, for: `d` (dimension and the entry in `(cτ+d)^k`, line 7; also the rational bound `d` of §3.5 part 2); `τ` (the point of the upper half-plane and the bound `‖T−hatT‖≤τ`); `p` (the free vector `u|P` of §3.2 and the real key of §3.5, which line 237 has to warn about); `R` (the row set of §3.1 and the radius of §3.4); `C, c` against `C_n, c_n`; `δ(h)` against `δ_n`.

## C05 — FiniteLinearConstraintCertificates is a consumer of §3.5, but §3.5 lists it under "Consumption"

The last part of §3.5 (line 404) says, in the paragraph of what §3.5 consumes, that "FiniteLinearConstraintCertificates §3.3 owns outward rational row soundness". Nothing in §3.5 uses that section: part 4 only shapes its output (real parts of the centres) for it. At its open head that roadmap consumes this one (its §4.8 names CertifiedModularFunctionComputation §§1.1–3.5 as a supplier), so the sentence reads as two roadmaps supplying each other. Say that FiniteLinearConstraintCertificates §3.3 is a downstream consumer of the real-part bound, and take it out of the consumption list. The dependency check reports no cycle.

## C06 — The description describes the last two commits, not the pull request

The description opens "Adds actual-object affine coefficient enclosures…" and continues with the all-degree consumers. That is §3.5 and Layer 4 only. A reader must be told that the pull request adds a new roadmap (it is not on main), that it has four layers of which Layers 1–3.3 are the norm bound, the collocation residual, injectivity and the conditional enclosure, and that it carries no `Suggested.lean`. The prose also names no supplier: beside CertifiedFourierApproximation the README consumes two further roadmaps that are still open, VectorValuedModularFunctions (§§1.1, 1.2, 2.1, 2.2) and PrincipalPartsOfVectorValuedModularForms (§2.5, in the `*Needs:*` line of §4.4). Text that would be right: "Adds the roadmap CertifiedModularFunctionComputation (new; four layers: horocycle norm bound, collocation residual, injectivity and coefficient enclosures including the affine form of §3.5, and all-degree coefficient predicates). Suppliers still open: CertifiedFourierApproximation, VectorValuedModularFunctions, PrincipalPartsOfVectorValuedModularForms."

## C07 — "Fourier collocation" is attributed to a source that does not use the term

The first entry of "Sources and provenance" cites Berghaus–Monien–Radchenko §3.1 for "Fourier collocation and its numerical formulation". The paper's §3 and §3.1 call the method Hejhal's method (after Hejhal, on an idea of Stark); the word "collocation" occurs nowhere in it, nor in Magnusson–Raum. Since the title and every layer use the term, define it where it first appears ("imposing the transformation law at finitely many points of a horocycle, known in the literature as Hejhal's method") and cite §3.1 for that method under its own name.

## N01 — Process and provenance wording in the README

Line 680 ("docs-only hosted CI does not prove them"), line 686 ("Scope and publication are directed by … (@jcguu95), continuing the original Sol 6.1 roadmap campaign with current Codex (GPT-6) drafting and source review"), "The new affine consumer" (line 661), "The new bounded target" (line 406), "may later supply" (line 663): a README is timeless and carries no campaign, tool or CI narrative and no `@` handle.

## N02 — Proposed names in code font

The interface table and the "Implementation targets" of §4.7 put fourteen proposed names in backticks. In a README a backticked name of the roadmap's own claims a declaration of `Suggested.lean`; write the others in prose ("a statement we call …") once the file exists.

## N03 — `*Needs:*` lines

§§3.5, 4.1, 4.5 and 4.6 have none (their inputs are scattered in prose and "DAG" paragraphs); in Layer 4 the section sign is missing and the number is glued to the name ("QSeriesPartitionsAndMockModularForms8.1/8.4a", "VectorValuedModularFunctions2.1", "PrincipalPartsOfVectorValuedModularForms2.5"); HabiroCyclotomicCompletions and ClassicalArithmeticCompletion are cited in §4.3 without a section.

## N04 — Procedural wording where a hypothesis is meant

"Reject a Taylor radius/order pair with `2R>N+1`", "undecided positivity returns no certificate", "round upwards", "None is a NumPy norm assertion", "handled separately", and the capitalised emphasis (ALREADY EXISTING, NONNEGATIVE RATIONAL, EXACT) read as instructions to a program. Each is a hypothesis of a theorem (`2R≤N+1`; `θ<1`; `d≥τ+bηBK`) and would be clearer stated as one.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 coefficient bound | period integral at height `y₀`; `n+r_i<0` | `a_i(n)e^(−2π(n+r_i)y₀)=∫F_i e^(−2πi(n+r_i)x)dx`, modulus ≤ `M₀`; sign of exponent irrelevant | holds | none |
| 1.2 tail and scaling | `y₀→√3/2`; `t<0`; `N_i+r_i=0` | `r₀>y₀ ⇔ 1/4+y₀²<1`; image height in `[r₀,1/y₀]` since `y₀²≤1/4+y₀²`; tail = geometric sum, monotone in height when `N_i+r_i≥0`; `β` = endpoint max | holds | none |
| 1.3 global bound | `k=0`; `σδ(r₀)→1` | `‖F(τ)‖≤|τ|^(−k)s‖F(−1/τ)‖`, `|τ|≥y₀`; `M₀(1−σδ)≤σA‖u‖`; denominator must be >0 | holds | none |
| 2.1 exact extraction | `J=N_i−n₀,i`; `m≠n` | `(1/J)Σ_j e((m−n)x_j)=(−1)^(m−n)[J∣m−n]`; `|m−n|<J` leaves `m=n`, value `u_i(n)` | holds; supplier section wrong | C01 |
| 2.2 residual | `x_j=−1/2` | `Im z_j≥r_s>y_s>y₀`; left tail ≤ `δ(y_s)M₀`, right ≤ `y_s^(−k)s δ(r_s)M₀`; sum `η` | holds | none |
| 3.1–3.2 injectivity | `P=∅`; `D=∅`; `p=0` | `‖u‖≤max(‖p‖, c‖p‖+κ‖u‖)`; `p=0 ⇒ u=0 ⇒ M₀≤B·0`; `D=∅`: `b=0, κ=0` | holds | none |
| 3.3 enclosure | `κ→1` | `‖v+M⁻¹Cp‖=‖M⁻¹E_R‖≤bηB·max(1,c)/(1−κ)·‖p‖` | holds | none |
| 3.4 Taylor rectangle | `Z={0}`; `2R=N+1` | `Complex.exp_bound'`: `‖x‖/(n+1)≤1/2 ⇒` remainder ≤ `2‖x‖^n/n!`; at 0 with `N≥1`: 0 | matches pin | none |
| 3.4 inverse bound | `M₀`-centre `=I, Q=I, a=0` | `‖I−QM‖≤r+qa=θ`; `M⁻¹=(QM)⁻¹Q`, norm ≤ `q/(1−θ)`; row with `d` errors `e`: `de` | holds; native ℂ theorem exists | C02, C04 |
| 3.5 parts 1–2 | `P=∅`; `G=g₀=0`; `p_j=0` | dependent error `(T−hatT)u_P+hatT(u_P−hatGp−hatg)+e_D` ≤ `(dμ₀+tγ₀)+Σ(dμ_j+tγ_j)p_j`; `T−hatT=−M⁻¹(C+M hatT)` | holds | none |
| 3.5 part 3 alias | `n` retained; `J=n−n₀,i` (fails as stated); `h=y₀` | aliases `n+ℓJ`, `ℓ<0` excluded iff `J>n−n₀,i`; `ℓ≥1` sum `M₀e^(2π(n+r_i)y₀)Q/(1−Q)`; equals CertifiedFourierApproximation §2.1 after `r=e^(−2πh), ρ=e^(−2πy₀)` | holds; conventions agree | none |
| 3.5 part 4 | no columns | `|ξ_n|+h_n‖u‖+v_n(d₀+Σd_jp_j)≤β_n(μ₀+Σμ_jp_j)+v_n(…)` with `β_n≥t_nBK+h_nK` | holds | none |
| 4.1 predicates | zero function; `c=1/2`; `c=−1` | integral ∧ nonnegative-real ⇔ natural; `1/2` fails first, `−1` fails second | holds | none |
| 4.3 Euler product | `b_m=0` all `m`; only even `m`; `b_1≥1` | product 1; odd coefficients 0; coefficient `n` ≥ 1; coefficient of `X^(ml)` in one factor = `C(l+b−1,b−1)` | holds | none |
| 4.4 part 1 | `D=1+X` | `1−X+X²−…`; unit iff constant term unit (Mathlib) | holds; library fact | C03 |
| 4.4 part 2 | `A=0`; `a₀>0,b₁>0` | `c_n=a_n+Σb_mc_(n−m)`; zero series; `c_n≥b₁c_(n−1)>0` | holds; statable (probe) | R01 |
| 4.5 seed sum | `H₁=H₂=1` | `(1,0)` and `(0,1)` both give `F=1` | holds | none |
| 4.6 controls | cutoff `N` | `1−X^(N+1)`: coefficient `−1` at `N+1`; `1+X^(N+1)/2`: `1/2` | holds | none |
| 4.7 ownership | QSeriesPartitionsAndMockModularForms §§1.4, 3.5 on main | §1.4 formal positive-tail product, §3.5 `Nat.Partition.genFun`; `hasProd_genFun` in Mathlib `Combinatorics/Enumerative/Partition/GenFun.lean` | resolves | none |

- Source locators checked against the text: 4 (BMR2022 §3.1 at line 379, the non-rigorous warning at lines 406–409, Remark 3.2 at line 543, the PSL₂ convention at line 65; MagnussonRaum2022 weight ≥ 2 and congruence kernel at lines 11–12 and Theorem A at line 55). All support the README's sentences.
- Library declarations opened at the pin: `Complex.exp_bound'`, `Complex.exp_add` (`Analysis/Complex/Exponential.lean`), `Real.pi_gt_d20`, `Real.pi_lt_d20` (`Analysis/Real/Pi/Bounds.lean`), `Matrix.linfty_opNorm_def`, `Matrix.linfty_opNorm_mulVec` (`Analysis/Matrix/Normed.lean`), `PowerSeries.invOfUnit`, `PowerSeries.coeff_invOfUnit`, `Nat.Partition.genFun`, `Nat.Partition.hasProd_genFun`; Tau Ceti `Matrix.det_ne_zero_and_norm_inv_mulVec_sub_le`, `Matrix.norm_sub_le_of_norm_one_sub_mul_lt_one`.
- Cross-roadmap citations resolved: 24 section citations over 8 roadmaps (4 on main, 4 at open heads); all sections exist; one cited for a statement it does not make (C01).
- Dependency check output: `depcheck: 34 roadmaps, 156 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: one failed (the folder lacks its Lean file), real, raised as R01. Elaboration: no file to elaborate; a test statement of §4.4 part 2 elaborates with `sorry` as its only warning. The `#check` comparison of signatures does not apply (no declarations).
- Downstream use: dimension bound of §3.2, 6 clauses: function space → VectorValuedModularFunctions §§1.1, 1.2 and QSeriesPartitionsAndMockModularForms §8.1; shifted expansion with fixed lower bounds → §8.4a and VectorValuedModularFunctions §2.1; `σδ(r₀)<1` → §1.3; residual `η` → §2.2; minor bounds `b, c` → §§3.1, 3.4; `κ<1 ⇒ dim ≤ |P|` → §3.2.
- Downstream use: affine enclosure of §3.5 (consumed by FiniteLinearConstraintCertificates §4.8), 5 clauses: key embedding `u_P=Gp+g₀` → hypothesis, interface in VectorValuedModularFunctions §2.2; `K, B` → §§1.3, 3.2; `hatT, τ` → §3.4; `H_n, t_n` → §3.5 part 3 with CertifiedFourierApproximation §§2.1–2.3; `δ_n, e_nj` → §3.5 part 4.
- Downstream use: natural coefficients of `A/(1−B)` (§4.4 part 2), 3 clauses: series over ℕ → Mathlib `PowerSeries`; `B(0)=0` → `constantCoeff`; conclusion at every degree → the statement in R01. Not in a Lean file: R01.

Overlap check: read FiniteLinearConstraintCertificates, CertifiedFourierApproximation, PrincipalPartsOfVectorValuedModularForms, VectorValuedModularFunctions, IntervalArithmeticAndVerifiedEnclosures (ModularCovariantDifferentialEquations: headings only); alias bound and perturbation/inverse step: owner CertifiedFourierApproximation §§2.1, 3.2, cited here; generic "injective ⇒ finite-dimensional" : owner CertifiedFourierApproximation §3.3 and Mathlib, specialised here; finite key: owner VectorValuedModularFunctions §2.2, its scaled consumer owned here (§3.5) as that roadmap says; outward rational rows: owner FiniteLinearConstraintCertificates §3.3 (C05). The pinned Tau Ceti has no carrier of vector-valued modular functions and no collocation statement.

Source independence: 7 passages compared with 2 sources, none shared; largest share BMR2022, 2 of 2 numbered locators; contents compared with BMR2022 (§§1–6): independent, no layer corresponds to a section of it.

Research link: Layers 1–3 give proved error bounds for Hejhal's method as Berghaus–Monien–Radchenko (2022, §3.1) describe it for the modular group, which they call non-rigorous as practised; Magnusson–Raum (2022) is the algebraic alternative. Rests on the README's sources section and BMR2022 §3.

## Not verifiable

- Whether the published versions of the two arXiv papers keep the numbering read here (arXiv v1 of 2207.13365, v2 of 2202.06676): the published texts were not read.
- Ownership against open pull requests was checked through the roadmap search tools at their heads; the four open suppliers' files were read in full only in the sections cited.

## Source issues

- none

## For the human reviewers

- **Scope.** The README says its inequalities are "not asserted as that paper's certified theorem" (sources section): the headline bounds of Layers 1–3 are derived in the roadmap and stated in no refereed source it cites; both sources are cited as arXiv preprints.
- **Scope.** The subject is certificates for a numerical method (interval enclosures, rounding, rational centres; §§3.4–3.5). The statements are inequalities, but the planning principles exclude computational algorithms and certificates; whether this falls inside is yours to decide.
- **Licence / attribution.** `README.md` line 686 credits drafting to "Codex (GPT-6)" and names a "Sol 6.1 roadmap campaign", with an `@` handle; whether such an attribution belongs in a roadmap is a project decision.
