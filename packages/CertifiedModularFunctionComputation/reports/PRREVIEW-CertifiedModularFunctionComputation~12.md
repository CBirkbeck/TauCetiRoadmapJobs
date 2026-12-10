# Review of CertifiedModularFunctionComputation (pull request #5005 at 802f354)

**Verdict:** needs changes

**Summary.** Changes are needed for one reason: the new all-even-weight part of §4.6 derives again, for holomorphic level-one forms, the integral basis with unit pivots that ComputationalNumberTheory §§3.1 and 3.3a on main already own, and never cites that roadmap. Everything else recomputed holds: the inequalities of Layers 1–3, the new same-function coefficient bridge of §4.2, and every identity and worked value of the new §4.6 (the basis intervals, dimensions, the weight 2, 12, 14 and −10 cases, the `j` series). There is one small correction and one format note, neither blocking; five points are left to the human reviewers.

## R01 (P2) — The holomorphic step of "All-even-weight scalar specialization" restates the integral modular basis that ComputationalNumberTheory §3.3a owns, without citing it

In §4.6, "All-even-weight scalar specialization" (lines 903–965), the text proves for a holomorphic weight `K≥0` that the monomials `E₆^ε E₄^a Δ^b` with `4a+12b=K−6ε` are independent by their leading degrees, span by the dimension formula, have integer coefficients with leading coefficient one, and therefore that "selected integrality, integer basis coordinates and all-index integrality are equivalent". Its `*Needs:*` line (lines 953–964) lists only Mathlib's dimension theorems and Tau Ceti's `q`-expansion file, and line 928 calls the result "a derived composition of existing scalar and dimension suppliers". An implementer would build the level-one integral lattice and its pivot basis a second time.

ComputationalNumberTheory on main already states this object. Its §3.1 defines the integral `q`-expansion lattice of `ModularForm SL₂(ℤ) k` (`integralModularLattice`), and its §3.3a proves, for every `k∈ℕ`, a finite ℤ-basis indexed by the complex dimension with distinct pivot indices `n_i≤⌊k/12⌋` and `a_(n_i)(b_j)=δ_ij`, by the same route (monomials in the normalised `E₄`, `E₆`, `Δ`; the dimension formula for spanning; pivots forcing integer coordinates); both are declared in that roadmap's `Suggested.lean` (`integralModularLattice`, `exists_integralModularBasis`). With `S=0` and `m=0` the statement of lines 903–943 is exactly its consequence: in `M_κ`, integrality at the indices `0,…,T_ε` is equivalent to integrality at every index. ComputationalNumberTheory is earlier in the merge order, and this README does not name it anywhere.

The smallest change: in the second and fourth paragraphs of that subsection (lines 911–921 and 932–940), cite ComputationalNumberTheory §§3.1 and 3.3a for the integral lattice of `M_K`, its pivot basis and the equivalence "pivot coefficients integral ⇔ all coefficients integral", add those sections to the `*Needs:*` line, and keep as this section's own statement only what that roadmap does not make: the transport through `Δ^m` to the space with physical coefficients zero below a signed `S` (the interval `S≤t≤T_ε`, the gauge labels `L,…,T_ε−λ`), with the explicit monomials `G_t` as one choice of basis of the cited lattice. The same citation serves the `4∣κ` paragraph (lines 877–901), where the holomorphic basis is correctly taken from Tau Ceti's `ModularForm.existsUnique_finsupp_E₄_discriminant`.

## C01 — §4.9 and the module docstring do not say where the new scalar targets of §4.6 stand

§4.9 (lines 1170–1179) and the docstring of `Suggested.lean` name two formal headlines and say that every other interface needs the vector-valued carrier. The new scalar statements of §4.6 do not: the pole-allowed integrality criterion for a level-one weak form of even weight is written on carriers the pins have (the pinned Tau Ceti states its weight-zero case, `TauCeti.ModularForm.laurentQExpansion_coeff_mem_of_coeff_mem`, on `UpperHalfPlane.laurentQExpansion` and `cuspFunction`). Lines 900, 930 and 962 leave open whether it is a target of this roadmap. It would help to say in §4.9 which it is: a target (then it would be stated in `Suggested.lean`, after R01 has fixed what it cites), or commentary on how existing theorems combine, with no new statement to prove.

## N01 — Three status phrases in the new §4.6 read as a log, not as mathematics

"remains an assembly obligation" (line 900), "not an implemented new all-even basis theorem" (line 930) and "remain UNRUN" (line 962) describe the state of work. The earlier text was repaired in this way ("are hypotheses, proved separately for each stated actual sequence"); the same wording would serve here.

## Previous findings

The previous review (of `4d2978d`) had no finding and no small correction. Its two format notes are repaired: the providers "are hypotheses, proved separately for each stated actual sequence" (§4.6) and "Those providers are hypotheses" (§4.7); the acceptance paragraph no longer names `checker_sound` or `native_decide`; "FLC" is written out; the three power-series names carry `PowerSeries.` and their file.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 coefficient bound | period integral at height `y₀` | integrand modulus `≤M₀·exp(2π(n+r_i)y₀)` | holds | none |
| 1.2 tail, heights, `β` | `x=0`, `x=±1/2`; `N_i+r_i<0` | `Im(−1/τ)=y₀/(x²+y₀²)∈[r₀,1/y₀]`; `r₀>y₀⇔y₀<√3/2`; geometric sum monotone only if `N_i+r_i≥0` | holds | none |
| 1.3 `M₀≤B‖u‖` | `k=0`, `k<0` | `|τ|^(-k)≤y₀^(-k)` needs `k≥0`; `M₀(1−σδ)≤σA‖u‖` | holds | none |
| 2.1 character sum | `J=1,d=1`; `J=2,d=2`; `J=4,d=1` | `−1=(−1)¹`; `1=(−1)²`; `0` | holds | none |
| 2.2 residual | `y_s<√3/2` | `r_s>y₀` since `y₀(1/4+y_s²)<y₀<y_s`; two tails `δ(y_s)M₀`, `σ_sδ(r_s)M₀` | holds | none |
| 3.2 injectivity | `p_free=0`; `D=∅` | `‖u‖≤max(1,c)‖p‖+κ‖u‖`; `p=0⇒u=0⇒M₀=0` | holds | none |
| 3.3 enclosure | from `v+M⁻¹Cp=M⁻¹E|ℛ` | `≤bηB‖u‖≤bηB·max(1,c)/(1−κ)·‖p‖` | holds | none |
| 3.4 Taylor and minor | `z=0`; `θ≥1` | pin: `‖x‖/(n+1)≤1/2⇒` remainder `≤2‖x‖^n/n!`; `‖I−Q_inv M‖≤r+qa` | as cited | none |
| 3.5 parts 2–4 | dependent block; alias `ℓ≥1`; output row | `d_Tμ+t_Tγ`; alias `M₀e^(2π(n+r_i)y₀)q/(1−q)`; `δ_n=ω_nμ0+v_nd0` | holds | none |
| 4.1 predicates | zero function; `1/2` | zero passes the first three; `1/2` real nonnegative, not integral | holds | none |
| 4.2 same-function bridge | `τ=i(−log q)/(2π)`; `F=1,λ=0,N=1` | `Im τ>h⇔q<R`, `q(τ)=q`; `|d_n|≤q r₀^(−n−1)M` from `q^(k−n)≤q r₀^(k−n−1)`; `α=−1`, `G=q` | holds | none |
| 4.2 gauge labels | `L=−N`; `L>0` | negative labels at `n=0..N−1`, label 0 at `n=N`; `L>0` forces `a^λ(0)=0` | holds | none |
| 4.3 colored Euler (README, Lean) | `N=0`; `b≡0`; `b≡1` | `C(0)=1`; `C=1`; partitions `1,1,2,3,5` | holds | none |
| 4.4.2 geometric denominator (Lean) | `A=1,B=X+X²`; `B=1` | `1,1,2,3`; without `B(0)=0`, `C=−A` | holds; `hB` needed | none |
| 4.6 scalar polynomial | `j=E₄³/Δ`; `z_j∈ℕ,b_j=0`; `E₆` | `(1+720X)(1+24X)=1+744X+⋯`; `j−744↔C_j−744X`; over ℕ; `−504` at `q¹` | holds | none |
| 4.6 left-inverse key | `BA=I`; `V=ℂ·1,H=2`; weight 12 `(E₄³,Δ)` at `q⁰,q²` | `x=By`; `1∉2ℤ`; `3·2160+3·240²=179280`, `det=−24`, `Δ/24↦(0,−1)`, `q¹`: `1/24` | holds | none |
| 4.6 weight-zero principle | pinned statements; `λ=−1`, `F=√2` | pin: `n≤0` coefficients in `R` ⇔ `f=P(j)`; degree `≤N`; `√2` sits at label 1 | as cited | none |
| 4.6 `4∣κ` basis | `K=κ−12S∈{0,4,8} mod 12`; `K<0` | `dim M_K=⌊K/12⌋+1=⌊κ/12⌋−S+1`; empty iff `K<0` | holds | R01 (citation) |
| 4.6 all even weights | `K=12a+2,6,10`; `κ=2,14,−10,6`; weight 12 `Δ` | `⌊(K−6)/12⌋+1=a,a+1,a+1`; `T=−1,0,−2`; `E₆E₄²/Δ=q⁻¹+0+⋯`; `(0,1)` then `−24` | holds | R01 |
| 4.6 recurrences, controls | `2c=1`; `0·c=0`; `1+X^(B+1)/2` | `2∤1`; `c=1/2` allowed; integral through `B` only | holds | none |
| 4.7 whole-tail bound | `M=0,E=1/10,c=−1/20`; `1−X^(B+1)` | `|c−M|≤E`, `c<0`; `Re c≥M−E` | holds | none |
| 4.5, 4.8 controls | `H1=H2=1`; `1−X^(N+1)` | `(1,0)`,`(0,1)`; same prefix, then `−1` | holds | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions, 4.1, 4.2 | QSeriesPartitionsAndMockModularForms §§8.1, 8.4a | yes, main | yes | carrier; expansion with parabolic monodromy |
| Conventions, 4.1, 4.2 | VectorValuedModularFunctions §§1.1, 1.2, 2.1 | yes, open head | yes | specialization, central compatibility, cusp expansion |
| 1.1, 1.2, 4.7 | CertifiedFourierApproximation §§1.1–1.3 | yes, open head | yes | coefficient bound, truncation, shift |
| 2.1 | SamplingAndDiscreteFourierAnalysis Conventions | yes, main | yes | DFT convention |
| 2.1, 3.3, 3.5 | CertifiedFourierApproximation §§2.1–2.3 | yes, open head | yes | alias bound, perturbed samples, shifted transport |
| 3.1, 3.4, 3.5 | CertifiedFourierApproximation §§3.1, 3.2 | yes, open head | yes | realification; complex residual perturbation |
| 3.1, 3.4, 3.5 | IntervalArithmeticAndVerifiedEnclosures §§1.1, 2.1–2.2, 4.1–4.2, 5.1 | yes, main | yes | sections exist under those titles |
| 3.4 | FloatingPointArithmetic §§1.1, 2.1 | yes, main | yes | formats, rounding functions |
| 3.5, 4.1 | VectorValuedModularFunctions §2.2 | yes, open head | yes | shared augmented principal key |
| 3.5, 4.7, 4.8 | FiniteLinearConstraintCertificates §3.4 part 1, §4.6 | yes, open head | yes (as consumer) | its own "Downstream instances" names this roadmap |
| 4.3, 4.9 | QSeriesPartitionsAndMockModularForms §§1.4, 3.5 | yes, main | yes | formal products; ordinary partition series |
| 4.6 scalar polynomial | QSeriesPartitionsAndMockModularForms §3.5 | yes, main | yes | states `Σp(n)qⁿ=1/P(q;q)` for `|q|<1` |
| 4.3 | HabiroCyclotomicCompletions §1.1 | yes, main | yes | elementary q-calculus |
| 4.3 | ClassicalArithmeticCompletion §2.31 | yes, main | yes | formal identities on a disc |
| 4.4 | PrincipalPartsOfVectorValuedModularForms §2.5 | yes, open head | yes | right-matrix recurrence with resonance |
| 4.6 | ModularCovariantDifferentialEquations §3.5 | yes, open head | yes | cusp indicial polynomial |
| 4.6 all even weights | (none) ComputationalNumberTheory §§3.1, 3.3a | yes, main | not cited | R01 |

- Source locators checked against the text: 3 (BMR2022 §3.1 at BMR2022 lines 379–410, Remark 3.2 at line 543; MagnussonRaum2022 Theorem A at line 55). The sampled targets carry no source locator; each derivation was recomputed (table above).
- Library declarations opened at the pins: Mathlib `ModularForm.discriminant_eq_q_prod`, `discriminant_ne_zero` (NumberTheory/ModularForms/Discriminant.lean), `ModularForm.dimension_level_one` (`k:ℕ`, even), `levelOne_weight_two_rank_zero`, the `FiniteDimensional` instance for `k:ℤ` (LevelOne/DimensionFormula.lean), `ModularForm.levelOne_neg_weight_rank_zero` (LevelOne/Basic.lean), `Matrix.mulVec_mulVec`, `Matrix.one_mulVec`, `Matrix.map_mul`, `RingHom.map_mulVec` (Data/Matrix/Mul.lean); Tau Ceti `TauCeti.ModularForm.qExpansion_E₄_eq`, `qExpansion_E₆_eq`, `mem_range_map_of_qExpansion_discriminant_mul_mem` (`[Ring R]`), `j` (JInputs.lean), `exists_natDegree_le_and_aeval_j_eq`, `exists_aeval_j_eq_iff`, `laurentQExpansion_coeff_mem_of_coeff_mem`, `aeval_j_injective` (`[CommRing R] [Algebra R ℂ]`), `ModularForm.existsUnique_finsupp_E₄_discriminant` (`4∣k`). All exist as cited.
- Cross-roadmap citations resolved: 16 rows over 12 roadmaps, plus the missing one of R01.
- Dependency check: `depcheck: 30 roadmaps, 142 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing outside the folder changes.
- Elaboration of `Suggested.lean`: `sorry` on the two theorems is the only warning. `#check @name` for the three declarations agrees with §4.3 and §4.4 part 2; no section variable is in play. One-tactic probe (`simp_all`, `rfl`, `aesop`): neither theorem closes.
- Downstream use: §3.2 injectivity and `dim≤|P|`, 6 clauses: carrier → QSeriesPartitionsAndMockModularForms §8.1 with VectorValuedModularFunctions §1.1; shifted expansion → VectorValuedModularFunctions §2.1; `M₀≤B‖u‖` → §1.3; `Lu=E` → §2.2; minor bounds → §§3.1, 3.4 and the pinned residual theorem; identity theorem → Mathlib. Not statable at the pins (carrier), as the docstring says.
- Downstream use: §3.5 affine enclosure for FiniteLinearConstraintCertificates §3.4 part 1, 5 clauses: `u_P=Gp+g0` → hypothesis, shape from VectorValuedModularFunctions §2.2; `p≥0` → hypothesis; `u_D=Tu_P+e_D` → §3.3; `a_i(n)=H_n u+ξ_n` → §3.5 part 3; rational rows → §3.4.
- Downstream use: §4.6 all-even-weight integrality key, 4 clauses: lattice and pivot basis of `M_K` → ComputationalNumberTheory §§3.1, 3.3a (uncited: R01); `Δ^m` clearing → Tau Ceti discriminant division; Laurent order → Tau Ceti `laurentQExpansion`; left-inverse criterion → §4.6 itself.

Overlap check: read CertifiedFourierApproximation, FiniteLinearConstraintCertificates, PrincipalPartsOfVectorValuedModularForms, ModularCovariantDifferentialEquations, VectorValuedModularFunctions, IntervalArithmeticAndVerifiedEnclosures, and ComputationalNumberTheory Layer 3; Fourier tails, alias bounds, residual principle: owner CertifiedFourierApproximation, cited; candidate-superset theorem: owner FiniteLinearConstraintCertificates, consumer; recurrences: owners ModularCovariantDifferentialEquations §3.5 and PrincipalPartsOfVectorValuedModularForms §2.5, cited; principal key: owner VectorValuedModularFunctions §2.2, cited; level-one integral lattice and pivot basis: owner ComputationalNumberTheory §§3.1, 3.3a, restated here without citation (R01). ModularRepresentationCertificates was not read beyond its title.

Source independence: 7 passages compared with 2 sources (§§1.1, 2.1, 2.2, the §4.2 bridge, §4.6 all-even-weight text, the sources paragraph, the module docstring), none shared; largest share BMR2022, 2 of 2 numbered locators; contents compared with BMR2022 (its §§2–5: background, Hejhal's method, numerical computation, genus-zero subgroups): independent.

Research link: Layers 1–3 give proved error bounds for Hejhal's method as Berghaus–Monien–Radchenko (2022, §3.1) describe it for the modular group, where they call the truncation choice non-rigorous; Magnusson–Raum (2022, Theorem A) is the algebraic alternative for weight at least 2. Rests on the README's sources section and BMR2022 §3.1.

## Not verifiable

- Whether the published versions of the two papers keep the arXiv numbering read: the published texts were not read.
- The description's statement that hosted CI passed for this head: not checked; the local elaboration above was.

Automatic checks set aside as false positives: the two uses of the word "catalogue" in §4.6 ("an exhaustive catalogue", "finite-catalogue theorem") are ordinary mathematical prose about classifications, not a leftover reference to a list of targets.

## Source issues

- none

## For the human reviewers

- **Scope.** The bounds of Layers 1–3 are derived in the roadmap and stated in no refereed source it cites (`README.md` sources section: "not asserted as that paper's certified theorem"); both sources are arXiv preprints.
- **Scope.** The subject is error certificates for a numerical method (rational enclosures, rounding, centres; `README.md` §§3.4–3.5). The planning principles exclude computational algorithms and certificates; whether inequalities of this kind fall inside is yours to decide.
- **Scope.** §4.6 now carries about 190 lines on integrality of scalar level-one weak forms (`README.md` lines 789–980), which no statement of Layers 1–3 uses and no source is cited for; whether it belongs under this roadmap's title is yours to decide.
- **Merge order.** The description's generated list of open suppliers names FiniteLinearConstraintCertificates, which this README (§3.5 part 5, §4.8) and that roadmap's "Downstream instances" section both treat as the consumer, not a supplier.
- **Attribution.** The README ends (lines 1252–1253) with "Scope and contributors: Jin-Cheng Guu; the original Sol 6.1-assisted roadmap work; Codex; …". Whether a README carries such a line is a project decision.
