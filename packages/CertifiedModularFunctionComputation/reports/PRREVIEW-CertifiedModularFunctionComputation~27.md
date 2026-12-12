# Review of CertifiedModularFunctionComputation (pull request #5005 at bb5dd7b)

**Verdict:** accepted

**Summary.** Accepted: the inequalities, identities and Checks of Layers 1–4 were recomputed and none is false, and the new actual-side Laurent route of §4.2 names five Tau Ceti declarations that exist at the pin with the hypotheses the text gives them (an eventual sum at the cusp for the Laurent theorem, a sum at every point of ℍ for the uniqueness theorem, which is why the vertical-shift adapter is needed). The previous review's three small corrections and three format notes are repaired. One small correction (the new ownership sentence of §1.1 describes PrincipalPartsOfVectorValuedModularForms §2.1d as a specialization, while that section proves the step itself) and two format notes remain, none blocking. Six points are left to the human reviewers.

## C01 — §1.1 calls the period-translation step "one generic adapter with its fixed-height specialization", but PrincipalPartsOfVectorValuedModularForms §2.1d proves the same step itself and cannot cite this roadmap

A reader of the new paragraph of §1.1 (lines 34–43) would expect the height-1/2 route to obtain its coefficient extraction from this section. At the head of the open pull request #5004, `TauCetiRoadmap/PrincipalPartsOfVectorValuedModularForms/README.md` §2.1d says "Prove this section's period-origin adapter by translating the periodic integrand from [−1/2,1/2] to [0,1]", its supplier section repeats that "Section 2.1d here proves its centered-period [−1/2,1/2] and real-gauge … transport", and it states that it has no dependence on this roadmap. It is also a supplier of §4.4 here, so it cannot consume §1.1. The step itself (translate the period, keep the unit-modulus gauge and the origin phase, apply CertifiedFourierApproximation §1.1) does not depend on the height, so the two roadmaps each plan the same lemma.

The smallest change is to replace the sentence "The shared extraction is one generic adapter with its fixed-height specialization" by what the two texts actually do: either "§2.1d proves the same period translation for its own use and does not depend on this section", or, since that roadmap is already a supplier, cite its §2.1d for the translation and keep here only the general height and the retained coefficients.

## N01 — The new Laurent paragraphs of §4.2 report the state of the library rather than cite it

"At this PR's TauCeti pin `f98bd9c3…`, these Laurent/Growth/Basic declarations already have proof bodies" (line 624) names a pull request and a commit hash, and "The implemented" precedes four declaration names (lines 583, 589, 597, 609). Naming each declaration with its file, as the needs lines of §§3.1 and 4.7 do, says the same thing and stays true after the next pin.

## N02 — Spaces are missing before digits and symbols in the added text, and one supplier is still abbreviated

"Sections1.1–1.3" (line 39), "period1", "at0", "index0", "below−N" (lines 582–603), "atρ", "largerρ" (lines 673, 703), "Definition1", "Corollary2", "pp.41–42", "Apache2.0" (lines 1930–1966). The first line of "Dependency DAG and ownership" (line 1878) still writes "QSeries carrier/expansion" for QSeriesPartitionsAndMockModularForms §§8.1, 8.4a.

## Previous findings

- C01 (§§1.1–1.3 and PrincipalPartsOfVectorValuedModularForms §2.1d did not say how they relate) — repaired: "Sections1.1–1.3 here allow general y₀ and retained coefficients, with k≥0; neither whole vanishing statement is asserted to follow from the other" (lines 39–40). One sentence of the same paragraph overstates the relation: C01 above.
- C02 (`I₁` not identified with the pinned Bessel function) — repaired: "Here `I₁(x)` means the existing `Real.besselI 1 x`" (line 1619), with `Real.hasSum_besselI_natCast`, `Real.besselI_pos` and `Real.integral_exp_mul_cos_mul_cos` named in both needs lines; all four are in `TauCeti/Analysis/SpecialFunctions/Bessel/I.lean` at the pin.
- C03 (description said "README changes only … no native headline") — repaired: the description opens with "The cumulative PR adds the CertifiedModularFunctionComputation README, its two formal headline signatures in Suggested.lean and metadata.toml".
- N01 (status sentences) — repaired: "remain unverified in Lean" and "adds no native headline" no longer occur. The new paragraphs introduce a different one: N01 above.
- N02 (abbreviated suppliers, sources without entries) — repaired except for the one line in N02 above: §4.2 now cites QSeriesPartitionsAndMockModularForms §§8.1, 8.4a, §§1.4, 3.5, GeometryOfNumbersAndQuadraticArithmetic §4.3 and VertexOperatorAlgebrasAndTensorCategories §§1.1, 5.1; Manschot–Moore and Whalen have entries under "Sources and provenance".
- N03 (reused letters) — repaired: lines 134–138 scope `r₀`, `M`, `Δ`, `p`, `q`, `δ`; §4.8's heading has its blank line.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 coefficient bound | `F=e(τ)`, `y₀=1/2`, n=1 | `M₀=e^(−π)`; bound `M₀e^(π)=1`; actual `a(1)=1` | sharp | C01 (prose only) |
| 1.2 tail and β | S-height of `x+iy₀`, x=0 and ±1/2; t=±1 | heights `1/y₀` and `y₀/(1/4+y₀²)=r₀`; `r₀>y₀` iff `y₀<√3/2`; negative t takes endpoint `1/y₀` | holds | none |
| 1.3 contraction | u=0; k=0 | `M₀≤σδ(r₀)M₀` with `σδ<1` gives `M₀=0`; `∣τ∣^(−k)≤y₀^(−k)` needs k≥0 | holds | none |
| 2.1 character sum | J=2; m−n=0,1,2 | 1; `(−1+1)/2=0`; `(1+1)/2=1=(−1)²` | holds | none |
| 2.2 residual | `y_s<√3/2` | `r_s=y_s/(1/4+y_s²)>y_s>y₀`; `E` = left tail + pulled-back tail, `η=δ(y_s)+σ_sδ(r_s)` | holds | none |
| 3.1 minor | pinned theorem's hypothesis | `‖1−RA‖<1` gives `det A≠0` and the residual bound over any normed field | agrees | none |
| 3.2 injectivity (headline) | c=2, κ=1/2; P empty | `‖u‖≤2‖p‖+½‖u‖`, so `4‖p‖`; P empty forces u=0 | holds | none |
| 3.3 enclosure | same | `κ·max(1,c)/(1−κ)=2`; direct `bηB‖u‖≤½·4‖p‖=2‖p‖` | agree | none |
| 3.4 exponential and inverse | z=1, N=3; z=0; r=0.1, q=2, a=0.2 | `2R=2≤4`, `ε=1/3`, actual `e−2.5=0.218`; remainder 0; `θ=0.5`, `q/(1−θ)=4` | holds | none |
| 3.5 affine transport | block identity; alias at ℓ=1 | `(T−hatT)u_P+hatT(u_P−hatGp−hatg)+e_D`; alias `≤M₀e^(2π(n+r)y₀)q_alias/(1−q_alias)`; ℓ<0 excluded by `J>n−n₀` | holds | none |
| 4.2 bridge, majorants | n-th step; b_m=1, D=0; g=0 | `∣a_n−c_n∣≤q r₀^(−n−1)M→0`; `B=ρ/(1−ρ)²`; `p_0(n)=1` | holds | none |
| 4.2 Laurent route (new) | pinned statements; `q(τ+iU)` | Laurent sum is eventual at `atImInfty`; uniqueness needs every τ; `q(τ+iU)=e^(−2πU)q(τ)`; index n=N ↔ gauge 0 | agrees | N01 |
| 4.3 coloured product (Lean) | b=(1,0,…); only b₂=1; N=0 | `C=1/(1−X)`; odd coefficients 0; `coeff₀C=1` | holds | none |
| 4.4 positive quotient (Lean) | A=1, B=2X; ρ=1/2, 1/4 | `c_n=2ⁿ`; `Bρ=1` excluded; ρ=1/4: `Σ2ⁿ4⁻ⁿ=2=1/(1−1/2)` | holds | none |
| 4.5 multiplicities | H₁=H₂=1 | (1,0) and (0,1) both give 1 | non-unique, as stated | none |
| 4.6 integral keys | `E₄³` at q²; κ=2, −10, 14 | `3·2160+3·240²=179280`, det −24; `E₆E₄²/Δ=q⁻¹+0`; `T_ε=−1,−2,0` | holds | none |
| 4.7 separated scales | `log t≤√t`; cutoffs | `4(x−1)≤x²`; `n≥(4r/δ)⁴` gives `r log n≤δ√n/2`; ratio `≤(B/A)e^(−δ√n/2)≤1/2` | holds | none |
| 4.7 Bessel branch | normalisation; k=0,1 moments; x≥1 | `(x/2)/(√π·√π/2)=x/π`; `π/2`, `π/8`; lower `e^(x−1)/(2π√(2x))`; `A=hU^(1/4)/(e√(8π))` | holds | none |
| 4.7 zeta split | `R₁`; `Σc⁻³`; r | `(x/π)(x²eˣ/2)(π/8)=x³eˣ/16`; `ζ(3)−1=0.202≤1/2`; `q−p=7/4`, `4r=7` | holds | none |
| 4.8 one-way filters | `1−X^(N+1)`, `1+X^(N+1)/2` | prefix of 1 through N; −1, resp. 1/2, at N+1 | holds | none |
| 4.9 ownership | the two headline names | both declared in `Suggested.lean`; `Nat.Partition.genFun`, `hasProd_genFun` pinned | agree | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions, 4.1, 4.2 | VectorValuedModularFunctions §§1.1, 1.2, 2.1 | yes, main | yes | carrier, value-span compatibility, shifted expansion |
| Conventions, 4.1, 4.2 | QSeriesPartitionsAndMockModularForms §§8.1, 8.4a | yes, main | yes | carrier; Fourier expansion with general parabolic monodromy |
| 1.1 | CertifiedFourierApproximation §1.1 | yes, main | yes | `∣c_n∣≤w⁻¹∫∣g∣` on an unshifted period |
| 1.1 | PrincipalPartsOfVectorValuedModularForms §2.1d | yes, head of #5004 | partly | fixed height 1/2, all integer k; proves its own translation step (C01) |
| 1.2, 4.7 | CertifiedFourierApproximation §§1.2–1.3 | yes, main | yes | geometric truncation, real shift |
| 2.1 | SamplingAndDiscreteFourierAnalysis, Conventions | yes, main | yes | unnormalized negative-exponent DFT |
| 2.1, 3.3, 3.5 | CertifiedFourierApproximation §§2.1–2.3 | yes, main | yes | sample DFT, shifted sample transport, alias estimate |
| 3.1, 3.4, 3.5 | CertifiedFourierApproximation §§3.1, 3.2 | yes, main | yes | residual enclosure over a normed field; realification |
| 3.1, 3.4, 3.5 | IntervalArithmeticAndVerifiedEnclosures §§1.1, 2.1–2.2, 4.1–4.2, 5.1 | yes, main | yes | interval expressions; real residual inverse bound |
| 3.4 | FloatingPointArithmetic §§1.1, 2.1 | yes, main | yes | formats and directed rounding |
| 3.5, 4.1 | VectorValuedModularFunctions §2.2 | yes, main | yes | shared finite augmented principal key |
| 3.5 | FiniteLinearConstraintCertificates §3.4, part 1 | yes, main | yes (consumer) | rows `a_j : X → ℂ` with `δ_j`, `e_jk≥0` |
| 4.2, 4.3, 4.4 | ClassicalArithmeticCompletion §2.31 | yes, main | yes | `F·T(g)=T(h)` gives `ΣFₙzⁿ=h/g` on a zero-free disc |
| 4.2, 4.3, 4.6, 4.9 | QSeriesPartitionsAndMockModularForms §§1.4, 3.5 | yes, main | yes | positive formal tail as a unit; partition series |
| 4.2 | GeometryOfNumbersAndQuadraticArithmetic §4.3 | yes, main | yes | analytic `qPochhammer`, convergent for `∣q∣<1` |
| 4.2, 4.9 | VertexOperatorAlgebrasAndTensorCategories 1.1, 5.1, 5.2, Layers 4–5 | yes, main | yes | L(0)-eigenspace decomposition; graded traces and coefficient growth; `q^(L(0)−c/24)` |
| 4.3 | HabiroCyclotomicCompletions §1.1 | yes, main | partly | coefficient transport; stabilization is QSeries §1.4 |
| 4.4, 4.9 | PrincipalPartsOfVectorValuedModularForms §2.5 | yes, head of #5004 | yes | right-matrix recurrence with resonance, "when used" |
| 4.6, 4.9 | ComputationalNumberTheory §§3.1, 3.3a | yes, main | yes | integral lattice; pivot basis with `n_i≤⌊k/12⌋` |
| 4.6 | ModularCovariantDifferentialEquations §3.5 | yes, main | yes | cusp indicial equation; no integrality taken from it |
| 4.8 | FiniteLinearConstraintCertificates §4.6 | yes, main | yes | `actual_key_mem_checked_candidates`, one-way |
| 5 | CertifiedFourierApproximation §§2.1–2.3, 3.2 | yes, main | yes | part 5 of 3.5: shifted sample transport, geometric alias estimate, complex residual transport |
| 5 | VectorValuedModularFunctions §2.2 | yes, main | yes | part 5 of 3.5: exact key positions and the coordinate embedding |
| 2 | ModularCovariantDifferentialEquations §3.5 | yes, main | yes | part 2 of 4.6: scalar coefficient equation with `I_L(α+n)`; no integrality or divisibility taken from it |

- Downstream use: free-coefficient injectivity and `dim V≤|P|` (Summary; §3.2), 6 clauses: existing F with exact automorphy → Conventions with VectorValuedModularFunctions §§1.1–1.2; shifted expansion → its §2.1; `M₀≤B‖u‖` → §1.3; `Lu=E` → §2.2; minor bounds → §3.1 with the pinned residual theorem; conclusion → §3.2.
- Downstream use: affine enclosure for FiniteLinearConstraintCertificates §3.4, part 1 (§3.5), 5 clauses: key p≥0 → hypothesis of part 1; exact embedding → VectorValuedModularFunctions §2.2; rational centres → part 4; error `δ_n+Σe_nj p_j` → parts 2–4; `Re(a)≥0` → independent, §4.7.
- Downstream use: coloured Euler product has natural coefficients (§4.3, stated in Lean), 3 clauses: exponents `b:ℕ→ℕ` → binder; all-prefix identity → `finiteEulerDenominator`; conclusion → `PowerSeries.coeff`. The vector-valued carrier of the first two statements has no declaration among the pinned modular-forms files, as the module docstring says.
- Source locators checked against the text: 8 (BMR2022 §3.1 at line 379 and Remark 3.2 at line 543; Magnusson–Raum Theorem A's weight and congruence-kernel hypotheses, line 55; Manschot–Moore (A.3)–(A.5) on printed p. 41 and the remark that no weight-zero nontrivial-multiplier bound is attempted on printed p. 42; Whalen Appendix A Corollary 2, Appendix B Theorem 8 and its normal-representation hypothesis).
- Library declarations checked at the pins: 43 of the names the README cites, each present in the file given (`TauCeti.ModularForm.j` in `JInputs.lean` was not opened); opened in full: `hasSum_laurentQExpansion`, `meromorphicAt_cuspFunction_of_isBigO_exp`, `analyticAt_cuspFunction_qParam_pow_mul`, `laurentQExpansion_coeff_natCast_sub`, `qExpansion_coeff_unique`, `Real.besselI` and its three theorems, `Complex.exp_bound'`, `Matrix.det_ne_zero_and_norm_inv_mulVec_sub_le`.
- Cross-roadmap citations resolved: the 21 rows above. The lead that only an open revision defines 1.1 and 5.1 of VertexOperatorAlgebrasAndTensorCategories is wrong: main states both as labelled units of its Layers 1 and 5.
- Dependency check: `depcheck: 35 roadmaps, 150 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing outside the folder changes.
- Elaboration: `Suggested.lean` elaborates with `sorry` on its two theorems as the only warnings; `#check @name` on the three declarations shows every binder of the README statements. One-tactic probe: `simp_all` makes no progress on either theorem.
- Pull request text: the title and description agree with the head; the roadmap is new and the description says so.

Overlap check: read PrincipalPartsOfVectorValuedModularForms (#5004), VertexOperatorAlgebrasAndTensorCategories (main), VectorValuedModularFunctions, ModularCovariantDifferentialEquations, FiniteLinearConstraintCertificates, CertifiedFourierApproximation; shared: the centred-period coefficient extraction — stated here (§1.1, general height) and in PrincipalPartsOfVectorValuedModularForms §2.1d (height 1/2), each for its own use (C01); the key embedding — owner VectorValuedModularFunctions §2.2 (cited); weight spaces, traces and growth — owner VertexOperatorAlgebrasAndTensorCategories (cited); candidate boxes — FiniteLinearConstraintCertificates (consumer); `Real.besselI` and the Laurent q-expansion — the pinned Tau Ceti (cited).

Source independence: 9 passages compared with 4 sources, none shared; largest share Whalen, 3 of 8 locators; contents compared with Whalen (numbered sections and appendices A–D) and BMR2022 (sections 1–6): independent, no layer corresponds to a section of either.

Research link: Layers 1–3 give proved error bounds for Hejhal's method, which Berghaus–Monien–Radchenko (2022, §3.1) call non-rigorous in its truncation; §4.7 makes the Rademacher-type coefficient formula of Manschot–Moore (2007, (A.3)) and Whalen (2014, Appendix A) effective. Rests on the README's sources and on those texts.

## Not verifiable

- The files of the external repository `jcguu95/Lean_VOA` named under "Sources and provenance", and the six `VOA.*` names quoted from it: not read; no remark depends on them.
- Whether the published versions of the four papers keep the arXiv numbering: only the arXiv texts were read.
- The description's statement that the hosted build passed for this head: not checked; the local elaboration was.
- Duncan–Frenkel, to which Whalen's proof of Corollary 2 refers: not read; the README cites only Whalen's statement.

Automatic checks set aside as false positives: the two uses of the word "catalogue" in §4.6 ("an exhaustive catalogue", "finite-catalogue theorem") are ordinary prose about classifications, not a leftover reference to a list of targets.

## Source issues

- none

## For the human reviewers

- **Ownership.** `README.md` §1.1 and PrincipalPartsOfVectorValuedModularForms §2.1d (#5004, same author) each prove the centred-period coefficient extraction; C01 asks only for an accurate sentence. Whether one roadmap should own the step is yours to decide.
- **Scope.** The bounds of Layers 1–3 and the effective cutoffs of §4.7 are derived in the roadmap and stated in no refereed source it cites; all four papers cited are arXiv preprints (`README.md`, "Sources and provenance", §4.7).
- **Scope.** The subject is error certificates for a numerical method (rational enclosures, rounding, cutoff certificates; `README.md` §§3.4–3.5, 4.7). The planning principles exclude computational algorithms and certificates; whether inequalities of this kind fall inside is yours to decide.
- **Licence.** "Sources and provenance" names `jcguu95/Lean_VOA`, a fork of Fedor K. Popov's Lean_VOA under Apache 2.0, as proof material to adapt.
- **Merge order.** The description's dependency list names #5004 (a supplier of §4.4) and #5395, a revision of VertexOperatorAlgebrasAndTensorCategories; every section of that roadmap consumed here is on main. FiniteLinearConstraintCertificates and VectorValuedModularFunctions on main already cite this roadmap.
- **Attribution.** The README ends with "Scope and contributors: Jin-Cheng Guu; the original Sol 6.1-assisted roadmap work; Codex; …". Whether a README carries such a line is a project decision.
