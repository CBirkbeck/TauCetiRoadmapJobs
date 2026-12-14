# Review of CertifiedModularFunctionComputation (pull request #5768 at 5a20a6c)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 72 changed lines since `f9456ea`. The three added passages (the local Taylor/Laurent alternative in §4.2, the scalar-series identification in §4.2, and the complex-prefix bridge in §4.3) were checked statement by statement: the new formal statement is true and was recomputed on small colour sequences, every library declaration they name exists at the pins with the hypotheses the text uses, the build and the dependency check pass, and no layer, item or Lean declaration is removed. Accepted; one small correction and one format note, neither blocking, and nothing is left for a human to decide beyond the final approval.

## C01 — The new subsection is inserted in the middle of §4.3, so the rest of §4.3 now reads as part of it

The heading "Same-object complex-prefix arithmetic bridge" (line 984) and its `*Needs:*` line (lines 1024–1026) stand between §4.3's paragraph on the finite-prefix identities and §4.3's own continuation: "Equivalently, coefficient n counts …" (line 1028), the strict-positivity paragraph, the Checks, and §4.3's `*Needs:*` line (line 1054). A reader now meets "Equivalently" directly after a needs line, with nothing it is equivalent to, finds two `*Needs:*` lines under one heading, and cannot tell that the second one (the `Nat.Partition.genFun` inputs) belongs to the Euler-product statement and not to the bridge. The new text's own pointer is also reversed: "Strict positivity still requires the independent occupation witness above" (line 1000), while that witness is described below it, at line 1034.

The smallest change is to move the block, from its heading through its `*Needs:*` line, to the end of §4.3 (after "…not ownership of another infinite-product construction.", before the heading of §4.4); "above" is then right as written. Alternatively keep the place and write "below" at line 1000, but then §4.3's continuation stays under the wrong heading.

## N01 — Missing spaces before digits and symbols in the added text

"of0", "at0" (lines 630–631, 735), "coefficient1" (line 998), "atρ" (line 736): a space would help, as would one in "it does not replace §4.2's …" (line 644), where "it" is the local route.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §4.3 complex-prefix bridge: A∈ℂ⟦X⟧ with `coeff_n(A·map D_(b,N))=[n=0]` for all N, n≤N ⇒ A=map(E_b) | b=0; b_1=1 only; b_1=2 only; b_2=1 only; n=0 | A=1; A_n=1 (1/(1−X)); A_1=2, A_2=4−1=3; A_1=0, A_2=A_0=1; N=0 empty product gives A_0=1 | holds; each equals E_b | none |
| Same, proof route (induction at N=n) | degree-n difference | Σ_(i+j=n)(A_i−E_i)D_j = 0; terms i<n vanish; D_(b,n)(0)=1 leaves A_n−E_n | sound, no circular input | none |
| "Equations only through one finite N yield only the corresponding prefix" | b=0, N₀ fixed, A=1+X^(N₀+1) | satisfies all n≤N₀ equations; A_(N₀+1)=1≠0=E | sentence true | none |
| Hypothesis not vacuous | A=map(E_b) | map is a ring map, so E_b's identities map to A's | consistent | none |
| Scratch Lean statement of the bridge (11 lines, against `finiteEulerDenominator`) | elaborated on a copy with a complex-numbers import | elaborates, `sorry` only; no hidden hypothesis | statable; a consumer adapter, not a headline | none |
| §4.2 local alternative: germ ψ with a power series ⇒ q-expansion of H is ψ's coefficients | f=q^(−1), N=1 and N=2; f=0 | H=1, ψ=1, Laurent=single(−1); H=q, single(−2)·X=single(−1); 0 | chain of four declarations closes; no exact pole order used | none |
| "supplies meromorphy and the order bound internally" | read the proof of the Laurent shift theorem | hypotheses are only 0<h and analyticity of the cusp function of q^k·f | true | none |
| §4.2 scalar-series identification, ρ≤radius | c_n=1, ρ=1/2; b_m=2^(m²) | Σ(1/2)^n=2<∞, radius 1≥1/2; no ρ exists, premise fails | true; 0<ρ gives positive radius | none |
| `natural_coefficients_of_colored_euler_product` (headline the bridge cites) | N=n=0 | D_(b,0)=1 so C_0=1 | unchanged, elaborates | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.2 | QSeriesPartitionsAndMockModularForms §§8.1, 8.4a | yes, on main | yes: §8.1 the modular spaces and cusp conditions, §8.4a the Fourier expansion with parabolic monodromy and its holomorphic case | untouched needs line of the section the change adds to |
| 4.2 | QSeriesPartitionsAndMockModularForms §§1.4, 3.5 | yes, on main | yes: formal q-Pochhammer products, partition-series adapters | untouched |
| 4.2 | VectorValuedModularFunctions §2.1 | yes, on main | yes: fixed cusp expansion with the exponential gauge `exp(2πi r_j τ/w)`, semisimple monodromy | untouched needs line |
| 4.2 | VertexOperatorAlgebrasAndTensorCategories §1.1 | yes, on main (unit 1.1 of Layer 1) | yes: ordinary modules with their L(0)-eigenspace decomposition | untouched; not used by the added paragraphs |
| 4.2 | VertexOperatorAlgebrasAndTensorCategories §§5.1–5.2 | yes, on main (units 5.1, 5.2 of Layer 5) | yes: 5.1 graded traces, 5.2 the trace `tr_W(o(v)q^(L(0)−c/24))` and its normalisation | untouched; not used by the added paragraphs |
| §4.2 Finite colored products (changed paragraph sits here; citations untouched) | ClassicalArithmeticCompletion §2.31 | yes, on main | yes: formal quotient identity specialises on a disc | not used by the added paragraph |
| same | QSeriesPartitionsAndMockModularForms §§1.4, 3.5 | yes, on main | yes: formal q-Pochhammer products, partition-series adapters | untouched |
| same | GeometryOfNumbersAndQuadraticArithmetic §4.3 | yes, on main | heading exists; ownership sentence untouched | untouched |
| §4.3 (untouched needs line now under the new heading) | HabiroCyclotomicCompletions §1.1; QSeriesPartitionsAndMockModularForms §§1.4, 3.5; ClassicalArithmeticCompletion §2.31 | yes, on main | yes | untouched |
| §4.3 bridge (added) | no other roadmap: this roadmap's E_b and Mathlib | n/a | n/a | internal only |

- Source locators checked against the text: 0 (the added passages cite no literature source; of the seeded sample only §4.3 is touched, and its added text cites the library only).
- Library declarations opened at the pins (Tau Ceti and Mathlib at the manifest's revisions): 11. Tau Ceti: `TauCeti.UpperHalfPlane.cuspFunction_eventuallyEq_nhds_of_continuousAt`, `TauCeti.UpperHalfPlane.qExpansion_eq_taylorSeries`, `TauCeti.UpperHalfPlane.qExpansion_coeff_unique` (`TauCeti/NumberTheory/ModularForms/QExpansion/Basic.lean`); `TauCeti.UpperHalfPlane.laurentQExpansion_eq_of_analyticAt_qParam_pow_mul`, `analyticAt_cuspFunction_qParam_pow_mul` (`QExpansion/Laurent.lean`); `TauCeti.taylorSeries_congr`, `HasFPowerSeriesAt.coeff_taylorSeries` (`TauCeti/Analysis/Analytic/TaylorSeries.lean`); `PowerSeries.evalAt_eq_ofScalarsSum` (`TauCeti/RingTheory/PowerSeries/EvalAt.lean`). Mathlib: `FormalMultilinearSeries.hasFPowerSeriesOnBall`, `FormalMultilinearSeries.analyticOnNhd`, `FormalMultilinearSeries.le_radius_of_summable_norm`. All exist under the names and files the README gives.
- Cross-roadmap citations resolved: 11 sections of 6 roadmaps, all on main.
- Record against the merge base: 0 layers or items removed, 0 ids changed, 1 heading added, 0 Lean declarations changed; nothing changed outside the folder.
- Dependency check: `depcheck: 29 roadmaps, 124 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/CertifiedModularFunctionComputation/Suggested.lean`: two `sorry` warnings, nothing else. The three elaborated types were compared with the README statements; no binder lost; file unchanged by this pull request.
- Pull request text read against the head: no sentence contradicted (README only; `Suggested.lean` and metadata unchanged; the named Tau Ceti declarations exist at the pin as well as at the revision the description names).
- Downstream use: complex-prefix bridge, 4 clauses: E_b → §4.3 stabilized series and `natural_coefficients_of_colored_euler_product`; D_(b,N) → `finiteEulerDenominator`; coefficient map ℤ→ℂ and Cauchy product → Mathlib `PowerSeries.map`, `PowerSeries.coeff_mul`; all-N prefix equations for A → hypothesis supplied by the caller, as the text says.

Overlap check: read PrincipalPartsOfVectorValuedModularForms, FiniteLinearConstraintCertificates, VertexOperatorAlgebrasAndTensorCategories (main) and the listed open VectorValuedModularFunctions and CertifiedFourierApproximation; nothing shared with the added passages. No other open pull request changes this folder's text.

Source independence: 3 passages compared (changed passages only) with 2 sources (BMR2022, MagnussonRaum2022), none shared; the added text cites library declarations only; arrangement not compared, since the change adds, removes or reorders no layer.

Research link: Per the README's statement of purpose and sources, the roadmap gives exact error bounds for Hejhal's method as formulated by Berghaus, Monien and Radchenko (2022), for vector-valued modular functions, with coefficient consumers tied to Manschot and Moore (2007) and Whalen (2014) Rademacher-type expansions.

## Not verifiable

- none

Automatic checks set aside as false positives: the word "catalogue" at lines 1311 and 1458 is ordinary English ("an exhaustive catalogue", "finite-catalogue theorem") in untouched text, not a leftover of the planning process.

## Source issues

- none

## For the human reviewers

- none
