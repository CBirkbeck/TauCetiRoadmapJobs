# Review of CertifiedModularFunctionComputation (pull request #5005 at 86097c1)

**Verdict:** needs changes

**Summary.** Changes are needed, for one reason: the paragraph "Quantitative sufficient growth input" added to §4.2 takes a coloured-partition dimension bound and the estimate `p_g(n)tⁿ ≤ exp(gt/(1−t)²)` from "the canonical VOA supplier", but VertexOperatorAlgebrasAndTensorCategories states neither, on main or at its open revision, so the explicit constant `C_R` rests on inputs nobody owns. The estimate itself is true and the rest of the mathematics (Layers 1–3, the coefficient bridge, the evaluation-start identities, the scalar examples, both Lean statements) checks out; the two findings of the previous review are repaired. One finding, two small corrections and two format notes; five points are left to the human reviewers.

## R01 (P2) — The quantitative growth paragraph of §4.2 consumes a dimension bound and a counting estimate from a supplier that states neither

An implementer who follows "Consume its all-n estimate" (line 645) to VertexOperatorAlgebrasAndTensorCategories finds nothing to consume, and the paragraph's own `*Needs:*` line (lines 696–703) lists neither input, so the constant `C_R=max(1,b exp(g R/(R−1)²))` and the radius bound `C_R/(1−Rr)` have no stated foundation. The README says "The canonical VOA supplier may instead provide fixed g,b∈ℕ and … the dimension bound" and "The count and its dimension comparison are VOA-supplier results" (lines 641–658). I read that roadmap on main and at the head of its open revision: §5.1 names "all-state coefficient growth" and nothing more; neither text contains the cumulative count `p_g(n)`, a bound `a_n ≤ b·p_g(n)`, or the exponential estimate. Their only present location is the external repository named in the sources section, which the README itself calls provenance and not a supplier.

The estimate is elementary and special to this consumer's radius majorants, so the smallest repair is to state it here, as the preceding paragraph already does for the growth premise. Replace "Consume its all-n estimate" by a target with its route: for g∈ℕ and 0<t<1, `p_g(n)tⁿ ≤ Σ_(k≤n)P_g(k)tᵏ ≤ Π_(m≥1)(1−tᵐ)^(−g) ≤ exp(g·t/(1−t)²)`, where `P_g(k)` is the exact-weight count, using `−log(1−x) ≤ x/(1−x)` and `Σ_m tᵐ/(1−tᵐ) ≤ t/(1−t)²`. Write the bound `a_n ≤ b·p_g(n)` as an explicit premise ("assume fixed g,b with …"), with the sentence that VertexOperatorAlgebrasAndTensorCategories §5.1 owns any proof of it, exactly as lines 635–639 do; and add both to the `*Needs:*` line. Alternatively add the dimension bound to that roadmap in this pull request as a new unit at the end of its Layer 5 and cite it by its id.

## C01 — §4.2 attributes finite-dimensional weight pieces of an ordinary module to a section that states them only for generalized modules

"using VertexOperatorAlgebrasAndTensorCategories §1.1's internal L(0)-eigenspace decomposition and finite-dimensional weight pieces N_β" (lines 618–619): §1.1 of that roadmap gives ordinary modules the eigenspace decomposition and names "finite pieces" only for grading-restricted generalized modules. The numbers `a_n=dim_ℂ N_(α+n+c/24)` need the pieces finite-dimensional. Adding "assume each N_β finite-dimensional" as a hypothesis on N (or citing §§1.1–1.2 for the ordinary-to-generalized embedding that carries it) settles it.

## C02 — §3.5 part 4 does not say that the function handed to FiniteLinearConstraintCertificates §3.4 part 1 is the real part of the coefficient

That section assumes a complex-norm bound `‖a_j(F)−(ell_j(p):ℂ)‖ ≤ δ_j+Σ e_jk p_k` against a real affine centre. With the real centres `Re(C_n), Re(c_n)` of lines 402–404 this fails for the complex coefficient itself: `a=10i`, `C_n p+c_n=10i`, `δ_n=0` gives `|a−Re(C_n p+c_n)|=10`. It holds for `a_j(F)=Re(a_i(n;F))` cast to ℂ, which is what "The real-part error is at most the complex modulus error" proves. One clause naming that choice of `a_j` makes the composition writable as stated.

## N01 — The sources section links another roadmap at a fixed commit

The link for VertexOperatorAlgebrasAndTensorCategories §1.1 and §§5.1–5.2 (line 1398) points at a commit of the roadmap repository, so it will show an old text once that roadmap is revised. The roadmap's name and sections, already in the sentence, suffice; or link the path on main.

## N02 — §4.2's body still describes an external repository

"This is the `qEvalAt` convention in the maintained source" (line 569) and "Transporting the maintained source … In that source …" (lines 658–664) speak of a repository's state inside the mathematical text, and `qEvalAt` in code font reads as a declaration a reader can find. The sources section already carries this provenance; the body needs only the definition of `E_α`, which it has. Also "Section4.2", "Layers4–5", "weight12" and "commit72b1…" lack a space.

## Questions for the author

- none

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 coefficient bound | `F=1`, d=1, k=0, any y₀ | `M₀=1`, `a(0)=1`, bound `1·exp(0)=1`: equality | holds | none |
| 1.2 tail, endpoint weights | `N+r≥0`; t<0 at heights `[r₀,1/y₀]` | tail `≤M₀e^(−2π(N+r)(h−y₀))/(1−e^(−2π(h−y₀)))`; t<0 max at `1/y₀`; `r₀>y₀ ⇔ y₀<√3/2` | holds | none |
| 1.3 global bound | `F=1`, y₀=1/2, N=1 | `r₀=1`, `σ=1`, `δ(r₀)=e^(−π)/(1−e^(−π))=0.0452`, `A=1`, `B=1.047`; `M₀=1≤1.047` | holds | none |
| 2.1 character sum | J=2, m−n=1, 2 | `(e^(−πi)+1)/2=0`; `(e^(−2πi)+1)/2=1=(−1)²` | holds | none |
| 2.2 residual | `F=1`, y_s=0.7 | `r_s=0.946>y₀`; `η=0.398+0.065=0.462`; actual `Lu=0` | holds | none |
| 3.1 minor / inverse bound | 1×1, `M_c=Q=1`, a=0.1 | `θ=0.1`, bound `1/0.9=1.11`; worst `M=0.9` gives `1.11` | holds, sharp | none |
| 3.2 injectivity | c=2, κ=1/2; P=∅ with `F=1` | `‖u‖≤4‖p‖`; for `F=1`, `L=0` so no invertible minor exists | holds | none |
| 3.3 enclosure | from 3.2 | `‖v+M⁻¹Cp‖≤bηM₀≤bηB·max(1,c)/(1−κ)‖p‖` | holds | none |
| 3.4 Taylor rectangle | z=1: N=1; N=3 | `2R≤N+1`: 2≤2; `ε=2`, `|e−1|=1.72`; `ε=1/3`, `|e−2.5|=0.218` | holds | none |
| 3.5 affine enclosure | m=1, `G=hatG=1`, `T=hatT=2`, `d_T=0.1` | `d₁=max(0,0.1)=0.1`; alias sum `q/(1−q)`; `δ_n=ω_nμ₀+v_nd₀` recomputed | holds | none |
| 3.5 part 4 against FiniteLinearConstraintCertificates §3.4 | `a=10i`, centre `10i`, δ=0 | complex `a`: `|a−Re centre|=10>0`; `Re a`: `0≤0` | fits for `Re a` only | C02 |
| 4.1 predicates | c=3, −1, 1/2 | natural; integral only; nonnegative only | holds | none |
| 4.2 bridge | `F=1`, λ=0, N=1; estimate at `q≤r₀` | `α=−1`, `G=q`; `q^(k−n)≤q·r₀^(k−n−1)` | holds | none |
| 4.2 evaluation start | `χ=1` at 0 only | `E₀=1`, `E₁=0`, `B_(0,1)=1`, `E_(−1)=q⁻¹·q=1` | holds | none |
| 4.2 growth estimate | g=1, t=1/2, n=4; g=0 | `p₁(4)=12`, `12/16=0.75≤Π(1−2^(−m))⁻¹=3.46≤e²=7.39`; g=0: `tⁿ≤1` | true, unowned | R01 |
| 4.2 `C_R`, majorant | t=1/R; r=0 | `t/(1−t)²=R/(R−1)²`; `Σa_nrⁿ≤C_R/(1−Rr)`; r=0: `a₀≤b` | holds | R01 |
| 4.3 Euler product (Lean headline) | `b_m=1`, N=n=2; `b=(2,0,…)`; start at weight 0 | `(1+X+2X²)(1−X−X²+X³)`: X² coeff `2−1−1=0`; `(1+2X)(1−2X)`: X coeff 0; weight-0 factor would be 0 | holds; def excludes weight 0 | none |
| 4.4 geometric denominator (Lean headline) | `A=1,B=X+X²`; `B=1,A=0,C=−1` | 1,1,2,3,5; without `B(0)=0`: `C·0=0` holds, coefficient −1 | holds; hypothesis needed | none |
| 4.5 multiplicities | `H₁=H₂=1` | (1,0) and (0,1) both give `F=1` | holds | none |
| 4.6 scalar examples | weight 12; κ=2, 14, −10 | `E₄³` q²: `6480+172800=179280`, det −24; `E₆E₄²/Δ`: constant `−24+24=0`; `T_ε=−1, 0, −2` | holds | none |
| 4.7 prefix and tail | M=0, E=1/10, c=−1/20 | `|c−M|≤E` true, `E≤M` false: no conclusion | holds | none |
| 4.8 one-way filters | `1−X^(N+1)`, `1+X^(N+1)/2` | prefix equals that of 1; later coefficient −1, 1/2 | holds | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions, 4.1, 4.2 | QSeriesPartitionsAndMockModularForms §§8.1, 8.4a | yes, main | yes | carrier, Fourier expansion with parabolic monodromy |
| Conventions, 4.1, 4.2 | VectorValuedModularFunctions §§1.1, 1.2, 2.1 | yes, main | yes | semisimple cusp expansion, central compatibility |
| 1.1, 1.2 | CertifiedFourierApproximation §§1.1–1.3 | yes, main | yes | coefficient bound, geometric truncation, shift |
| 2.1 | SamplingAndDiscreteFourierAnalysis Conventions | yes, main | yes | unnormalized DFT with negative exponent |
| 2.1, 3.3, 3.5 | CertifiedFourierApproximation §§2.1–2.3 | yes, main | yes | alias bound, perturbed samples, shifted transport |
| 3.1, 3.4, 3.5 | CertifiedFourierApproximation §§3.1, 3.2 | yes, main | yes | realification constants; perturbation and enclosure |
| 3.1, 3.4, 3.5 | IntervalArithmeticAndVerifiedEnclosures §§1.1, 2.1–2.2, 4.1–4.2, 5.1 | yes, main | yes | §5.1 residual bound in an induced norm |
| 3.4 | FloatingPointArithmetic §§1.1, 2.1 | yes, main | yes | formats, rounding functions |
| 3.5 | VectorValuedModularFunctions §2.2 | yes, main | yes | finite augmented principal key |
| 3.5, 4.8 (consumer) | FiniteLinearConstraintCertificates §3.4 part 1, §4.6 | yes, main | yes, for the real part | C02; downstream only, no `*Needs:*` edge |
| 4.2 | VertexOperatorAlgebrasAndTensorCategories §1.1, §§5.1–5.2 | yes, main | partly | weight spaces and trace normalisation yes; finite pieces C01; coloured count and estimate not stated, R01 |
| 4.3 | QSeriesPartitionsAndMockModularForms §§1.4, 3.5 | yes, main | yes | formal positive tail; partition series inverse |
| 4.3 | HabiroCyclotomicCompletions §1.1 | yes, main | yes | elementary q-calculus |
| 4.3 | ClassicalArithmeticCompletion §2.31 | yes, main | yes | formal identity specialises on a disc |
| 4.4 | PrincipalPartsOfVectorValuedModularForms §2.5 | yes, open new roadmap | yes | right-matrix recurrence; used only "when used" |
| 4.6 | ComputationalNumberTheory §§3.1, 3.3a | yes, main | yes | `integralModularLattice`, `exists_integralModularBasis` (k∈ℕ) |
| 4.6 | ModularCovariantDifferentialEquations §3.5 | yes, main | yes | cusp indicial polynomial |
| 5 | CertifiedFourierApproximation §§2.1–2.3, §3.2 | yes, main | yes | subsection 5 of 3.5: shifted sample transport, alias bound; complex residual transport |
| 5 | VectorValuedModularFunctions §2.2 | yes, main | yes | subsection 5 of 3.5: finite augmented principal key and its coordinate embedding |
| 2 | ModularCovariantDifferentialEquations §3.5 | yes, main | yes | subsection 2 of 4.6: cusp indicial polynomial; no integrality is taken from it |

Downstream use: injectivity of the free-coefficient map and `dim ≤ |P|` (§3.2; summary), 7 clauses: representation and automorphy → explicit input; carrier and expansion → QSeriesPartitionsAndMockModularForms §§8.1, 8.4a, VectorValuedModularFunctions §§1.1, 2.1; `B` → §1.3; `η` → §2.2; `L` → §2.1; minor bounds `b,c` → §3.1 with `Matrix.det_ne_zero_and_norm_inv_mulVec_sub_le`; `κ<1` → hypothesis. Not statable at the pins (no vector-valued carrier in the pinned libraries); the module docstring says so.

Downstream use: affine coefficient enclosure for FiniteLinearConstraintCertificates §3.4 part 1 (§3.5), 5 clauses: key embedding `u_P=Gp+g₀` → explicit input with VectorValuedModularFunctions §2.2; block bound → §3.5 part 2; sample row and alias → part 3 with CertifiedFourierApproximation §§2.1–2.3; rational centres → part 4; real-part hand-over → part 4, see C02.

Downstream use: natural coefficients for a coloured Euler product and for `A/(1−B)` (§§4.3, 4.4), 3 clauses each: series → Mathlib `PowerSeries`; denominator → `finiteEulerDenominator`; conclusion → the two theorems of `Suggested.lean`.

- Previous findings: R01 (objects from an external repository) repaired — "Fix a vertex operator algebra V … and an ordinary V-module N, using VertexOperatorAlgebrasAndTensorCategories §1.1's …", growth written as an explicit premise, the roadmap named in `*Needs:*`, the dependency section and the sources; the later quantitative paragraph reopens a smaller part of it (this R01). R02 (C₂ generation proof plan) repaired — the paragraph is gone and "C₂ finite generation … belong to that VOA roadmap's Layers4–5". N01 (status words) partly — "UNRUN", "receipt" and "survey" are gone; "maintained source" remains (N02).
- Source locators checked against the text: 3 (BMR2022 §3.1 at line 379 and the non-rigorous remark at lines 406–409; Remark 3.2 at line 543; MagnussonRaum2022 Theorem A at lines 55–56).
- Library declarations opened at the pin: 34, all present where cited (Mathlib `Complex.exp_bound'`, `Real.pi_gt_d20`, `Matrix.linfty_opNorm_mulVec`, `AddChar.sum_eq_ite`, `HasSum.sum_range_add` as the additive form of `HasProd.prod_range_mul`, `Nat.Partition.hasProd_genFun`, `PowerSeries.coeff_invOfUnit`, `ModularForm.dimension_level_one`, …; Tau Ceti `Matrix.det_ne_zero_and_norm_inv_mulVec_sub_le`, `Nat.Partition.partCountGenFun_mul_formalQPochhammerTail`, `TauCeti.ModularForm.exists_natDegree_le_and_aeval_j_eq`, `laurentQExpansion_coeff_mem_of_coeff_mem`, `ModularForm.existsUnique_finsupp_E₄_discriminant`, …).
- Cross-roadmap citations resolved: 13 roadmaps, 17 rows above; 12 on main, 1 at the head of its open pull request.
- Dependency check: `depcheck: 28 roadmaps, 126 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing outside the folder changes.
- Elaboration: `Suggested.lean` elaborates with `sorry` on the two theorems as the only warnings; one import, no `set_option`, no sorried data. `#check @name` on the three declarations: types equal the README statements, no binder lost.
- One-tactic probe: `simp`, `simp_all`, `rfl`, `aesop`, `omega` close neither theorem; two proved controls on `finiteEulerDenominator` (N=0 gives 1; b≡2, N=1 gives `(1−X)²`) pass. Neither statement is in the pinned libraries.
- Pull request text: title and every paragraph read against the head; no sentence contradicted (the first two paragraphs describe the two latest commits, `README.md` only since `2b774ce`).

Overlap check: read PrincipalPartsOfVectorValuedModularForms, ModularCovariantDifferentialEquations, VertexOperatorAlgebrasAndTensorCategories (main and its open revision), FiniteLinearConstraintCertificates, CertifiedFourierApproximation, ModularRepresentationCertificates; shared objects: ordinary-module weight spaces, graded traces and any growth theorem — owner VertexOperatorAlgebrasAndTensorCategories (cited; R01 for what it does not state); Fourier coefficient and alias bounds — owner CertifiedFourierApproximation (cited); the level-one integral lattice — owner ComputationalNumberTheory (cited); candidate boxes — owner FiniteLinearConstraintCertificates (consumer). The collocation bounds of Layers 1–3 are stated nowhere else. No open pull request changes this roadmap or drops an id it cites.

Source independence: 6 passages compared with 2 sources, none shared (longest run 3 words); largest share BMR2022, 2 of 2 numbered locators; contents compared with BMR2022 (§§1–5 against Layers 1–4): independent, the sample grid of §2.1 also differs from its equation (3.1).

Research link: Layers 1–3 give proved error bounds for Hejhal's method as Berghaus–Monien–Radchenko (2022, §3.1) describe it for the modular group, where the truncation choice is called non-rigorous; Magnusson–Raum (2022, Theorem A) is the algebraic alternative for weight at least 2. Rests on the README's sources section and BMR2022 §3.1.

## Not verifiable

- The files of the external repository named in the sources section: not read; no remark depends on them.
- Whether the published versions of the two papers keep the arXiv numbering read here: the published texts were not read.
- The description's statement that hosted CI passed for this head: not checked; the local elaboration was.

Automatic checks set aside as false positives: the two uses of the word "catalogue" in §4.6 ("an exhaustive catalogue", "finite-catalogue theorem") are ordinary prose about classifications, not a leftover reference to a list of targets.

## Source issues

- none

## For the human reviewers

- **Scope.** The bounds of Layers 1–3 are derived in the roadmap and stated in no refereed source it cites (`README.md` sources section: "not asserted as that paper's certified theorem"); both sources are arXiv preprints.
- **Scope.** The subject is error certificates for a numerical method (rational enclosures, rounding, centres; `README.md` §§3.4–3.5). The planning principles exclude computational algorithms and certificates; whether inequalities of this kind fall inside is yours to decide.
- **Licence.** The sources section (`README.md` lines 1401–1423) names `jcguu95/Lean_VOA`, a fork of Popov–Rastelli's Lean_VOA under Apache 2.0, as proof material to adapt.
- **Merge order.** The description's generated list of open suppliers still names FiniteLinearConstraintCertificates, which the description's prose and this README treat as a consumer; that roadmap's README on main (line 725) in turn cites this one.
- **Attribution.** The README ends (line 1459) with "Scope and contributors: Jin-Cheng Guu; the original Sol 6.1-assisted roadmap work; Codex; …". Whether a README carries such a line is a project decision.
