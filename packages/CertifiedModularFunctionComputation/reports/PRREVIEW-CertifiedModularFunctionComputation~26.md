# Review of CertifiedModularFunctionComputation (pull request #5005 at a70d917)

**Verdict:** accepted

**Summary.** Accepted: every inequality, identity and Check of Layers 1–4 was recomputed, including the new complete-quotient, coloured-product and weight-zero Bessel/zeta branches, and none is false; the two new source citations (Manschot–Moore, Whalen) say what the text attributes to them. The previous review's small correction and format note are repaired. Three small corrections (the overlap of §§1.1–1.3 with the direct vanishing statement of PrincipalPartsOfVectorValuedModularForms §2.1d, the modified Bessel function that the pinned Tau Ceti already has, and a description sentence the pull request contradicts) and three format notes remain, none blocking. Six points are left to the human reviewers, one of them whether that overlap should be consolidated.

## C01 — §§1.1–1.3 and PrincipalPartsOfVectorValuedModularForms §2.1d each plan the same coefficient-extraction step and the same S-law contraction, and neither says how they relate

An implementer of either roadmap would prove the centred-period coefficient bound twice. In the open pull request #5004, `TauCetiRoadmap/PrincipalPartsOfVectorValuedModularForms/README.md` §2.1d (near line 564) fixes the height 1/2, proves "this section's period-origin adapter" giving `|a_j(ℓ)|≤M exp(π(ℓ+r_j))`, sums the geometric tail at height at least 1, and concludes from `F(τ)=τ^(−k)ρ(S)⁻¹F(−1/τ)` that a function whose coefficients vanish below its cutoff is zero; it adds that it has no dependence on this roadmap. That is §1.1 here at `y₀=1/2` (where `r₀=1`), the tail bound of §1.2, and §1.3 with `u=0`: then `M₀≤B·0`, so `F=0`. The two differ in what they keep: this roadmap has a general height `y₀<√3/2` and retained coefficients but needs `k≥0` (it uses `|τ|^(−k)≤y₀^(−k)`), while §2.1d has no retained part and covers every integer k through `max(2^k,(√2)^k)`. Neither statement follows from the other, so both can stay.

The smallest change is one sentence in §1.1 or in the paragraph of "Dependency DAG and ownership" that names PrincipalPartsOfVectorValuedModularForms (line 1810): say that its §2.1d is the height-1/2, empty-retained-part case with all integer weights, that §§1.1–1.3 are the general-height form with retained coefficients for `k≥0`, and which of the two owns the centred-period, real-gauge extraction step (that roadmap is already a supplier of §4.4, so citing its adapter creates no cycle; keeping the step here is also coherent if the sentence says so).

## C02 — §4.7 uses `I₁` without saying it is Tau Ceti's `Real.besselI 1`, and lists as proof obligations two facts the pinned library has

A reader of the weight-zero Bessel branch cannot tell whether a new modified Bessel function is to be defined. The text says "prove the correctly normalized Bessel integral and bounds" (lines 1543–1557) and its needs line asks for "Bessel integral/moments" with no declaration named. At the pin, `TauCeti/Analysis/SpecialFunctions/Bessel/I.lean` defines `Real.besselI`, proves the series `Real.hasSum_besselI_natCast` (the series the "integral normalization follows by" is compared with), positivity `Real.besselI_pos` (the `0≤I₁(x)` of the display, and with the series `R₁(x)≥0` in the zeta split), and the circle integral `Real.integral_exp_mul_cos_mul_cos`. The integral with weight `sqrt(1−s²)`, the upper bound `(x/2)exp(x)`, the lower bound for `x≥1` and `R₁(x)≤x³exp(x)/16` are not there and remain this roadmap's targets (all four recomputed, table below).

Add "`I₁` is `Real.besselI 1`" where the function first appears, and name the file and those declarations in the needs lines of the two branches.

## C03 — The description says "README changes only" and "no native headline … is added", while the pull request adds all three files with two headline statements

The sentence "README changes only. Suggested.lean and metadata.toml are byte-identical to the parent; no native headline or proof implementation is added" describes the last commit. Against the base the pull request adds `README.md`, `Suggested.lean` (one definition and two `sorry`'d theorems) and `metadata.toml`, as the description's own fourth paragraph says. The three paragraphs before it likewise describe increments ("Adds the finite-colored-product comparison to the existing full-series interface") before the reader has been told that the roadmap is new.

Text that would be right: open with the fourth paragraph ("Adds CertifiedModularFunctionComputation …"), and replace the quoted sentence by "The pull request adds README.md, Suggested.lean and metadata.toml; the latest commit changes README.md only."

## N01 — Five sentences report the state of the work rather than mathematics

"All implementation and same-object comparison proofs remain unverified in Lean" (line 623), "These native implementations and actual-F providers remain unverified in Lean" (line 679), and "adds no native headline or proof implementation" / "adds no native headline" (lines 1517, 1623, 1707) will read oddly once anything is formalised. They can go; the module docstring of `Suggested.lean` already says what is and is not stated.

## N02 — Some suppliers and sources are named by abbreviation or by surname only

"QSeries/GeometryOfNumbers' q-product" (line 675), "the existing QSeries/Laurent … supplier" (line 504) and "the canonical VOA supplier" (line 726) would be findable as QSeriesPartitionsAndMockModularForms §§1.4, 3.5, GeometryOfNumbersAndQuadraticArithmetic §4.3 (where the analytic `qPochhammer` is defined) and VertexOperatorAlgebrasAndTensorCategories §§1.1, 5.1. "Not a theorem attributed to Gannon" (line 1516) names no work, and Manschot–Moore and Whalen, cited with locators in §4.7, have no entry under "Sources and provenance".

## N03 — Letters are reused in Layer 4 beyond the list at the head of Layer 3

In the coefficient bridge of §4.2 (line 531) `r₀` and `M` are a radius and a majorant, against the height `r₀` of §1.2 and the minor `M` of §3.1; in §4.7 `Δ` is a real shift (`t=n−Δ`) directly after §4.6 where it is the discriminant, `p,q` are exponents beside the nome `q`, and `δ=a−b` beside the tail `δ(h)`. One clause in that list would cover them. The heading of §4.8 (line 1709) also lacks the blank line before it.

## Previous findings

- C01 (description's prose and its dependency list disagreed about the revision of VertexOperatorAlgebrasAndTensorCategories) — repaired: the sentence "so #5395 is removed from the prerequisite list" is gone; the description now says "The full prerequisite block is retained". Every section of that roadmap this README consumes (1.1, 5.1, 5.2) is on main; see the last section.
- N01 ("the open VOA §5.1e adapter") — repaired: "a convergence adapter in VertexOperatorAlgebrasAndTensorCategories may take it as an independent arithmetic premise; it does not consume this roadmap" (line 1805).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 coefficient bound | scalar `F=e(τ)`, `y₀=1/2`, n=1 | `M₀=e^(−π)=0.0432`; bound `M₀e^(π)=1`; actual `a(1)=1` | holds, sharp | none |
| 1.2 tail and β | `y₀=1/2`, `y_s=0.6`, `N+r=1`; t=±1 | `r₀=1`, S-heights `[1,2]`; `δ(1)=0.0452`; β(+1)=`e^(−2.51)=0.081` (endpoint r₀), β(−1)=`e^(8.80)=6626` (endpoint 1/y₀) | holds | none |
| 1.3 contraction (C01) | k=0, s=1, same data; u=0 | `σδ(r₀)=0.0452<1`, `B=A/0.9548`; u=0 gives `M₀=0`, the §2.1d conclusion | holds | C01 |
| 2.1 character sum | J=2; m−n=0,1,2 | `1`; `(−1+1)/2=0`; `(1+1)/2=1=(−1)²[2∣2]` | holds | none |
| 2.2 residual | `y_s=0.6`, k=0, s=1 | `r_s=0.9836>y₀`; `δ(0.6)=1.1437`, `δ(r_s)=0.0503`, `η=1.194` | holds (loose) | none |
| 3.1 minor / pinned theorem | `M=[2]`, `Q=[1/2]`; hypothesis `‖1−RA‖<1` at the pin | `θ=0`; `‖M⁻¹‖=1/2≤q/(1−θ)=1/2` | holds | none |
| 3.2 injectivity (headline) | c=2, κ=1/2; P empty | `‖u‖≤2‖p‖+½‖u‖` gives `4‖p‖=max(1,c)/(1−κ)‖p‖`; P empty forces u=0, F=0 | holds | none |
| 3.3 enclosure | same | `‖M⁻¹E‖≤κ‖u‖≤½·4‖p‖=2‖p‖`; formula `κ·max(1,c)/(1−κ)=2` | agree | none |
| 3.4 exponential enclosure | z=1, N=3; z=0; d=2, e=0.1; r=0.1, q=2, a=0.2 | `2R=2≤4`; `ε=1/3`, actual `e−2.5=0.218`; remainder 0; row error 0.2 not 0.1; `θ=0.5`, bound 4 | holds | none |
| 3.5 affine transport | `γ0=0.01, d_T=0.1, μ0=1, t_T=2`; alias with one mode at n+J | `d0=max(0.01,0.12)=0.12`; alias term `±a(n+J)e^(−2πJh)`, bounded by `M₀e^(2π(n+r)y₀)q_alias` | holds | none |
| 4.1 predicates | `1/(1+X)`, `1+X/2`, 0 | integral not nonnegative; nonnegative not integral; zero passes the first three | separate | none |
| 4.2 bridge and majorants | F=1, λ=0, N=1; b_m=1, ρ=1/2; g=1, t=1/2, n=3 | `G=q`; `1+S=2≤H=3.4627≤e²=7.389`; `7/8≤2.375≤3.4627≤7.389` | holds | none |
| 4.3 coloured product (Lean headline) | b=(1,0,…); b₂=1 only; N=0 | `C=1/(1−X)`, `coeff₁(C(1−X))=0`; odd coefficients 0; `coeff₀C=1` | holds | none |
| 4.4 positive quotient (Lean headline) | A=1, B=2X at ρ=1/2, 3/4, 1/4 | `Bρ=1, 1.5` (excluded, series diverges); ρ=1/4: `Σ2ⁿ4⁻ⁿ=2=Aρ/(1−Bρ)` | holds | none |
| 4.5 multiplicities | H₁=H₂=1 | (1,0) and (0,1) both give F=1 | non-unique, as stated | none |
| 4.6 integral keys | (E₄³,Δ) at q⁰,q²; κ=2, S=−1 | q² of E₄³: `3·2160+3·240²=179280`; det −24; `Δ/24` has q¹ coefficient 1/24; `E₆E₄²/Δ=q⁻¹+0+…` | holds | none |
| 4.7 separated scales | A=B=1, p=−3/4, q=1, δ=1 | r=7/4, `N=7⁴=2401`; at n=2401: `(7/4)log n=13.6≤δ√n/2=24.5`, ratio `e^(−35)` | holds | none |
| 4.7 Bessel bounds (C02) | x=1; moment k=1 | `I₁(1)=0.5652`; upper `e/2=1.359`; lower `1/(2π√2)=0.1125`; `R₁(1)=0.0652≤e/16=0.170`; moment `π/8` | holds | C02 |
| 4.7 constants A, B | prefactor times `I₁` bounds at `x=4π√(tU)` | `h U^(1/4)t^(−3/4)e^x/(e√(8π))`; c≥2: `4π²∣p∣Cu/ε·e^(x/2)`; zeta split: `4π⁴∣p∣Ctu²e^(x/2)`, `1/144≥1/(16π²)` | agree | none |
| 4.8 one-way filters | `1−X^(N+1)`, `1+X^(N+1)/2` | same prefix as 1 through N; coefficient −1, resp. 1/2, at N+1 | holds | none |
| 4.9 ownership | names of the two headlines; `Nat.Partition.genFun`, `hasProd_genFun` | both declared in `Suggested.lean`; both pinned (`[CommSemiring R]`, Pi topology) | agree | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions | VectorValuedModularFunctions §§1.1, 1.2, 2.1 | yes, main | yes | value-span central compatibility; semisimple-T expansion with real shifts |
| Conventions | QSeriesPartitionsAndMockModularForms §§8.1, 8.4a | yes, main | yes | carrier and expansion, as VectorValuedModularFunctions §2.1 consumes them |
| 1.1 | CertifiedFourierApproximation §1.1 | yes, main | yes | period-integral coefficient bound |
| 1.2 | CertifiedFourierApproximation §§1.2–1.3 | yes, main | yes | geometric truncation, real shift |
| 2.1 | SamplingAndDiscreteFourierAnalysis (Conventions) | yes, main | yes | unnormalized negative-exponent `ZMod.dft` |
| 2.1 | CertifiedFourierApproximation §§2.1–2.2 | yes, main | yes | sample DFT with origin 0; the origin phase is this roadmap's |
| 3.1, 3.4 | CertifiedFourierApproximation §§3.1, 3.2 | yes, main | yes | residual enclosure over ℂ; √2 realification |
| 3.1, 3.4, 3.5 | IntervalArithmeticAndVerifiedEnclosures §§1.1, 2.1–2.2, 4.1–4.2, 5.1 | yes, main | yes | interval expressions, rounded evaluation, real residual bound |
| 3.4 | FloatingPointArithmetic §§1.1, 2.1 | yes, main | yes | formats and rounding functions |
| 3.3, 3.5 | CertifiedFourierApproximation §§2.1–2.3 | yes, main | yes | alias bound `M(r/ρ)^(k+N)/(1−(r/ρ)^N)` for `0≤k<N`; matches `J>n−n₀` |
| 3.5, 4.1 | VectorValuedModularFunctions §2.2 | yes, main | yes | affine identity `u_P=(D R_P C_key)p+D R_P k₀`; integer-lift transport |
| 3.5 | FiniteLinearConstraintCertificates §3.4, part 1 | yes, main | yes (consumer) | needs `Re(a_j)≥0` and `‖a_j−ℓ_j(p)‖≤δ_j+Σe_jk p_k`; §3.5 part 4 supplies the second |
| 4.1, 4.2 | QSeriesPartitionsAndMockModularForms §§8.1, 8.4a; VectorValuedModularFunctions §§1.1, 2.1 | yes, main | yes | fixed-gauge expansion and uniqueness |
| 4.2, 4.3, 4.4 | ClassicalArithmeticCompletion §2.31 | yes, main | yes | formal `F·T(g)=T(h)` gives `ΣFₙzⁿ=h/g` on a zero-free disc |
| 4.2, 4.9, DAG | VertexOperatorAlgebrasAndTensorCategories 1.1, 5.1, 5.2, Layers 4–5 | yes, main | yes | L(0)-eigenspace decomposition; graded traces and "all-state coefficient growth"; `q^(L(0)−c/24)` |
| 4.3, 4.6, 4.9 | QSeriesPartitionsAndMockModularForms §§1.4, 3.5 | yes, main | yes | positive formal tail as a unit; `Π_K` from `Nat.Partition.genFun`, analytic `Σp(n)qⁿ` |
| 4.3 | HabiroCyclotomicCompletions §1.1 | yes, main | partly | finite Pochhammer products commute with coefficient maps; stabilization itself is QSeries §1.4 |
| 4.4, 4.9, DAG | PrincipalPartsOfVectorValuedModularForms §2.5 | yes, head of #5004 | yes | right-matrix recurrence with resonance; cited "when used" |
| 4.6, 4.9, DAG | ComputationalNumberTheory §§3.1, 3.3a | yes, main | yes | `integralModularLattice`; pivot basis for `k∈ℕ` with `n_i≤⌊k/12⌋` |
| 4.6 | ModularCovariantDifferentialEquations §3.5 | yes, main | yes | `I_L(α+n)c_n+R_n=0` |
| 4.7, 4.8 | CertifiedFourierApproximation §§1.1–1.3; FiniteLinearConstraintCertificates §4.6 | yes, main | yes | upper bounds only; `actual_key_mem_checked_candidates` is one-way |
| 5 | CertifiedFourierApproximation §§2.1–2.3, §3.2 | yes, main | yes | part 5 of §3.5 (its *Needs:* line): alias bound `M(r/ρ)^(k+N)/(1−(r/ρ)^N)` and the complex residual enclosure, as in the rows for 3.3, 3.5 and 3.1, 3.4 |
| 5 | VectorValuedModularFunctions §2.2 | yes, main | yes | part 5 of §3.5: exact key positions and the coordinate embedding `u_P=(D R_P C_key)p+D R_P k₀`, as in the row for 3.5, 4.1 |
| 2 | ModularCovariantDifferentialEquations §3.5 | yes, main | yes | part 2 of §4.6 ("Variable-denominator recurrences and resonance"): `I_L(α+n)c_n+R_n=0`; no integrality is taken from it |

- Downstream use: free-coefficient injectivity and `dim V≤|P|` (Summary; §3.2), 6 clauses: existing F with exact automorphy → Conventions with VectorValuedModularFunctions §§1.1–1.2; shifted expansion → its §2.1; `M₀≤B‖u‖` → §1.3; `Lu=E` → §2.2; minor bounds → §3.1 with the pinned residual theorem; conclusion → §3.2.
- Downstream use: affine enclosure handed to FiniteLinearConstraintCertificates §3.4, part 1 (§3.5), 5 clauses: key p≥0 → hypothesis of §3.5 part 1; exact embedding → VectorValuedModularFunctions §2.2; rational centres → part 4; error `δ_n+Σe_nj p_j` → parts 2–4; `Re(a)≥0` → independent, §4.7.
- Downstream use: coloured Euler product has natural coefficients (§4.3, stated in Lean), 3 clauses: exponents `b:ℕ→ℕ` → binder; all-prefix identity → `finiteEulerDenominator`; conclusion → `PowerSeries.coeff`. A copy of the statement elaborated with no further instance argument; the vector-valued carrier of the first two statements has no declaration at the pins, as the docstring says.
- Source locators checked against the text: 8, the README's seven numbered ones and one unnumbered (BMR2022 §3.1 and Remark 3.2; Magnusson–Raum Theorem A's hypotheses; Manschot–Moore (A.3)–(A.5) on printed p. 41 and the remark on Kloosterman bounds on p. 42; Whalen Definition 1, Appendix A Corollary 2, Appendix B Theorem 8).
- Library declarations opened at the pins: 37 named in the README, all present in the files given (`HasSum.sum_range_add` and its two companions as additive forms of `HasProd.prod_range_mul`, `multipliable_nat_add_iff`, `Multipliable.prod_mul_tprod_nat_add`); `Complex.exp_bound'` has hypothesis `‖x‖/(n+1)≤1/2` and bound `2‖x‖ⁿ/n!`, as §3.4 uses it.
- Cross-roadmap citations resolved: the 21 rows above. The lead that only an open revision defines 1.1 and 5.1 of VertexOperatorAlgebrasAndTensorCategories is wrong: main states both as labelled units.
- Dependency check: `depcheck: 35 roadmaps, 150 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing outside the folder changes.
- Elaboration: `Suggested.lean` elaborates with `sorry` on its two theorems as the only warnings; `#check @name` on the three declarations shows no lost binder. One-tactic probe: `simp_all` closes neither theorem and `exact?` finds only the theorem itself.
- Pull request text: title and paragraphs 4–9 agree with the head except for C03.

Overlap check: read PrincipalPartsOfVectorValuedModularForms (#5004), VertexOperatorAlgebrasAndTensorCategories (main and #5395), ModularRepresentationCertificates, VectorValuedModularFunctions, ModularCovariantDifferentialEquations, FiniteLinearConstraintCertificates, CertifiedFourierApproximation; shared: the centred-period coefficient extraction and S-law contraction at height 1/2 — stated by both this roadmap (§§1.1–1.3) and PrincipalPartsOfVectorValuedModularForms §2.1d, no stated owner (C01); the key embedding — owner VectorValuedModularFunctions §2.2 (cited); weight spaces, traces and growth — owner VertexOperatorAlgebrasAndTensorCategories (cited), the coloured-count bound — this roadmap's §4.2; candidate boxes — FiniteLinearConstraintCertificates (consumer); `Real.besselI` — the pinned Tau Ceti (C02).

Source independence: 11 passages compared with 4 sources, none shared; largest share Whalen, 3 of 7 numbered locators; contents compared with Whalen (its numbered sections and appendices A–D) and with BMR2022 (sections 1–6): independent, no layer corresponds to a section of either.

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

- **Ownership.** `README.md` §§1.1–1.3 and PrincipalPartsOfVectorValuedModularForms §2.1d (#5004, same author) both derive the horocycle coefficient bound and S-law contraction; C01 asks only for a sentence. Whether one roadmap should own the shared step is yours to decide.
- **Scope.** The bounds of Layers 1–3 and the effective cutoffs of §4.7 are derived in the roadmap and stated in no refereed source it cites; all four papers cited are arXiv preprints (`README.md`, "Sources and provenance", §4.7).
- **Scope.** The subject is error certificates for a numerical method (rational enclosures, rounding, cutoff certificates; `README.md` §§3.4–3.5, 4.7). The planning principles exclude computational algorithms and certificates; whether inequalities of this kind fall inside is yours to decide.
- **Licence.** "Sources and provenance" names `jcguu95/Lean_VOA`, a fork of Fedor K. Popov's Lean_VOA under Apache 2.0, as proof material to adapt.
- **Merge order.** The description's dependency list names #5004 (a supplier of §4.4) and #5395, a revision of VertexOperatorAlgebrasAndTensorCategories; every section of that roadmap consumed here is on main. FiniteLinearConstraintCertificates and VectorValuedModularFunctions on main already cite this roadmap.
- **Attribution.** The README ends with "Scope and contributors: Jin-Cheng Guu; the original Sol 6.1-assisted roadmap work; Codex; …". Whether a README carries such a line is a project decision.
