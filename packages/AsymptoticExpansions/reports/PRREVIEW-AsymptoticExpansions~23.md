# Review of AsymptoticExpansions (pull request #3508 at 8925c8a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 1115 changed lines since `9af9687`. The finding of the previous review is repaired: 6.3 now consumes the quadratic phase of DispersiveHarmonicAnalysis §10.1 instead of stating it again, Scope names §§10.1–10.2 and says what 6.4–6.5 add, and the three earlier small corrections are applied. The added statements (1.6 for a complete normed space, 4.4a, 5.6–5.9, 6.3–6.5) were recomputed and none was found false; the file elaborates with `sorry` as the only warning. Accepted, with one small correction and one format note, neither blocking; one point of design (the two roadmaps now supply each other, in different sections) is left for the human reviewers.

## C01 — The title names two of the three additions, and the description's closing heading says "Both parts"

The title reads "Lerch's theorem (§4.4a), and Laplace's method and stationary phase in several variables (§§5.6–5.9, 6.3–6.5)", while the description's Part C adds a headline to §1.6, `exists_hasAsymptoticExpansion_sector_of_complete`, with four Checks and a line in Scope item 1. A reader of the list of pull requests does not learn that Layer 1 changes. The section that gives the counts for Parts A, B and C is headed "Both parts".

A title that would be right: "AsymptoticExpansions: Borel–Ritt in a complete normed space (§1.6), Lerch's theorem (§4.4a), and Laplace's method and stationary phase in several variables (§§5.6–5.9, 6.3–6.5)"; and "All parts" for the heading.

## N01 — The Borel–Ritt statement for a complete normed space carries no source locator

In 1.6 the new statement is given with a complete route (checked below) and with Tau Ceti's theorem for `E = ℂ`, but with no reference for the vector-valued form, unlike the other targets of the layer. Nothing is unsupported; a locator to a text that states the theorem for Banach-valued coefficients would let a reader compare hypotheses.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.6 Borel–Ritt in a complete `E`, `exists_hasAsymptoticExpansion_sector_of_complete` | term bound for `|z| ≥ 1`, `s ≥ 1`; remainder after `N` terms; `E = ℂ` | `‖a_s‖ b_s |z|^{1/4−s} ≤ 2^{−s}`; tail `≤ |z|^{−N−3/4} ∑ 2^{−s}`; damped terms `o(z^{−N})`; pin's weights `((1 + ‖a s‖) 2^s)⁻¹`, exponent `1/4` | holds; route is the pin's with norms | none |
| 1.6 Checks | `a_s = s!`, `s = 10`, `z = 1`; `C[0,1]`, `a_s(p) = s! p^s`; `ℂ[X]` with `ℓ¹` norm, `a_s = X^s` | `10!/((1 + 10!) 2^{10}) < 2^{−10}`; `‖a_s‖ = s!`, evaluation norm `1`; `f_k ∼ z^{−k}`, closed sets cover the sector, Baire gives `f_{d+1} = 0` | all true; completeness needed | none |
| 4.4a Lerch, `ae_eq_of_integral_exp_mul_eq` | `f = (1 − 3t)e^{−t}`, `g = 0`; indicator of `{1}` | `F(2) = 1/3 − 3/9 = 0`, `F(1) = 1/2 − 3/4 = −1/4`; `F = G = 0`, `f(1) ≠ g(1)` | holds; a.e. and the full progression needed | none |
| 4.4a convolution theorem | `f = 1`, `g = t`; `f = e^{t/2}`, `g = cos`, at `z = 1.5 + 0.8i` | `z⁻³ = 0.0205074504 − 0.2025058944i`; `0.2243353023 − 0.2997345458i` | holds | none |
| 4.4a derivatives with jumps | `f = 1 + t` on `[0,1)`, `0` after, `z = 1.5 + 0.8i` | both sides `0.4826528042 − 0.1507056426i`; without the jump term `0.1717402449 + 0.1694219163i` | holds | none |
| 4.4a header against DLMF §1.14(iii) | 1.14.28, 1.14.30–1.14.31, Uniqueness | piecewise continuous `f`, `f′` with jumps at `t_k`; piecewise continuous `f`, `g`; continuous `f`, `g` | header sentence true | none |
| 5.6 `criticalPointCoeff` Checks | exact rational arithmetic on Taylor polynomials | quartic, `ζ = −1`: `1, −3/4, 105/32`; Gaussian amplitude, `ζ = i`: `1, −i/2, −3/8`; `m = 2`: `2, −5/2` | as stated | none |
| 5.6 against 5.7 and 6.3 | `g = 0` | `(−2ζ)^{−j}`: `ζ = −1` gives `(½)^j`, `ζ = i` gives `(i/2)^j` | the three formulas agree | none |
| 5.7 Gaussian integral and quadratic model | `m = 1`, `H = 1`, `u = e^{−x²/2}` | `√(2π/(λ+1))`; `(1 + 1/λ)^{−1/2} = 1 − 1/(2λ) + 3/(8λ²)` | holds | none |
| 5.8 Morse lemma in integral form | chart `ψ` with `H(Dψ v, Dψ w) = H(v, w)` at `x₀` | `(det Dψ(x₀))² = 1`, so `J(0) = 1` | holds | none |
| 6.3 quadratic phase, form on `ℝ^m` | DispersiveHarmonicAnalysis §10.1 with `t = λ`, `N = k`; `m = 2`, `Q = 1`, `u = e^{−|x|²/2}` | `(j!)⁻¹ (i/(2t))^j Δ_Q^j = λ^{−j} (i/2)^j/j! · quadDiffOp(Q⁻¹)^j`; `Δu(0) = −2`, term `2π/λ²`, as in `2π/(1 − iλ)` | same formula; consumed, not restated | none |
| 6.3 weighted integration by parts, route away from zeros of `f′` | pin's bound with `N = k`, `s = 1/ω`, phase `θf` | `‖D^j u‖ ≤ S B^{2k−j} ≤ S max(1,B)^{2k}`; phase bounds asked on `K` only, where `θf = f` | route closes | none |
| 6.4 remainder estimate | `m = 0`; `k = 0`; `x₀ ∉ K`; Check `φ = x₁²/2 + x₁⁴/4 − x₂²/2` | `A(pt)` on both sides; `|∫| ≤ C S λ^{−m/2}`; all coefficients `0`; `1, −3i/4, −265/32` | holds | none |
| 6.4 against DispersiveHarmonicAnalysis §10.2 | `k = 1` | remainder `C S λ^{−m/2−1}` against `C t^{−d/2−1}` with `C` depending on `a` | 6.4 implies §10.2 on `ℝ^m`; boundary stated | none |
| 6.5 parametric form | `φ = (1 − y)x²/2`; remainder power | signature `1` for `y < 1` only; `λ^{−k}` beside the prefactor, as in the source's form | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.6 | IrregularSingularitiesOfLinearSystems §2.3 | yes, at the head of its open pull request | yes | a consumer, named in prose; its route applies §1.6 with `E` bounded holomorphic functions |
| 4.4a | ArithmeticDirichletSeriesPartII §0.1a | yes, on main | yes | derivative of a primitive |
| 4.4a | AnalyticNumberTheoryPartIII §7.3 | yes, on main | yes | bounded-variation and Dini forms |
| 6.3 | DispersiveHarmonicAnalysis §10.1 | yes, on main | yes | self-adjoint invertible `Q`, Schwartz amplitude, explicit `R_N`; needs Mathlib only |
| 6.4 | DispersiveHarmonicAnalysis §10.1 | yes, on main | yes | used for the Taylor coefficients of the interpolation |
| 6.4, 6.5 | DispersiveHarmonicAnalysis §10.2 | yes, on main | yes | boundary only: leading term, `c_j` unspecified, uniform version |
| Layer 4 Dependencies | ArithmeticDirichletSeriesPartII §0.1a, AnalyticNumberTheoryPartIII §7.3 | yes | yes | |
| Layer 6 Dependencies | DispersiveHarmonicAnalysis §10.1 | yes | yes | scoped to 6.3–6.5 |
| Excluded material | DispersiveHarmonicAnalysis §§10.1–10.2 | yes | yes | |
| Excluded material | QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups §1.1, item 1.3(i) | yes, on main | yes | neighbour only, no longer consumed |
| Excluded material | PositivityOfDirichletSeriesWithKernels §§7.1, 8.1, 8.2 (in RiemannHypothesisForDirichletLFunctions) | yes, on main | yes | boundary only |
| Excluded material | PseudodifferentialOperators §3.1 | yes, on main | yes | boundary only |
| Scope and ownership | DispersiveHarmonicAnalysis §§10.1–10.2, §5.2 | yes | yes | §5.2 needs 6.1 here; 6.1 needs 3.2, 3.3, 4.1 |
| Scope and ownership | BorelSummabilityAndResurgence §4.2 | yes, on main | yes | boundary only |
| Scope and ownership | FractionalCalculusAndMittagLeffler §1.3 | yes, at the head of its open pull request | yes | boundary only; the description says so |
| Exact supplier contracts | DispersiveHarmonicAnalysis §10.1 | yes | yes | the bullet restates §10.1 correctly |

- Previous review (of `0ff61bb`): R01 repaired (6.3 "consumes it and does not restate it"; the Lean statement of the quadratic phase, added by this pull request, is withdrawn; the row of the owner table is cut to weighted integration by parts; Scope and the Summary name §§10.1–10.2). C01 repaired (the pin's bound `TauCeti.exists_norm_integral_oscillation_le_of_fderiv_lower` is named in 6.3–6.5, Scope and the contracts, with the cutoff step). C02 repaired (Summary and Scope reworded; the header of 4.4a says which statements DLMF has). C03 repaired in the description.
- Source locators checked against the text: 4, in DLMF §1.14(iii) (`dlmf.nist.gov/1.14`: 1.14.28, 1.14.30, 1.14.31, Uniqueness). Of the seeded sample, 5.6, 5.7, 5.8 and 6.4 fall in the change; their locators are under "Not verifiable".
- Library declarations opened at the pins: `Asymptotics.exists_hasAsymptoticExpansion_sector` and the private weights and terms in `TauCeti/Analysis/Asymptotics/BorelRitt.lean`; `TauCeti.exists_norm_integral_oscillation_le_of_fderiv_lower` in `TauCeti/Analysis/Fourier/StationaryPhase/AwayFromCritical.lean`; `Asymptotics.HasAsymptoticExpansion` in `TauCeti/Analysis/Asymptotics/Expansion/Basic.lean`; `TendstoLocallyUniformlyOn.differentiableOn` in `Mathlib/Analysis/Complex/LocallyUniformLimit.lean` (complete `E`). Each says what the README says of it.
- Cross-roadmap citations resolved: 16 rows above, none missing. The dependency check prints `depcheck: 35 roadmaps, 148 edges, 0 problem(s)`, with no UPWARD or CYCLE line. By hand: DispersiveHarmonicAnalysis §10.1 needs Mathlib only, and 6.1, which that roadmap's §5.2 needs, needs 3.2, 3.3 and 4.1, so no section needs a section that needs it.
- Record against the merge base: no heading removed, 11 added; no layer removed, retitled or renumbered; no Lean declaration removed or restated, 12 added; the old text of 1.6 stands. Nothing is changed outside the folder.
- Elaboration: `lake env lean TauCetiRoadmap/AsymptoticExpansions/Suggested.lean` gives 48 `sorry` warnings and nothing else. The elaborated types of the 12 new declarations were compared with their README statements: no binder lost, generality equal. The new statement of 1.6 is not closed by one tactic (the pin has complex coefficients only); nothing is padding.
- Pull request text: counts (9 theorems, 3 definitions, 39 → 48 `sorry`, 3 imports, 1 + 6 + 38 `#check`s, 5 and 4 added bullets under the two library contracts) agree with the head; the supplier added (DispersiveHarmonicAnalysis §10.1) is stated; the one slip is C01. The two other open pull requests that change this README merge cleanly with this branch.
- Downstream use: Borel–Ritt in a complete space, 4 clauses: complete normed `E` → Mathlib; sector and filter → Mathlib `Complex.arg`, `Bornology.cobounded`; holomorphy → `DifferentiableOn`; expansion → `HasAsymptoticExpansion` (1.1). Stationary-phase remainder, 6 clauses: compact `K ⊆ U` → Mathlib; nondegenerate critical point → `hessianMatrix` (5.6); no other critical point on `K` → `hiso`; signature → `Matrix.signature` (Tau Ceti); coefficients → `criticalPointCoeff` (5.6); quadratic model → DispersiveHarmonicAnalysis §10.1. Lerch's theorem, 4 clauses: integrability → `IntegrableOn`; progression → `h`, `hb`; a.e. equality → `volume.restrict (Ioi 0)`; proof input → `TauCeti.Measure.ext_of_forall_integral_exp_neg_natCast_mul_eq`.

Overlap check: read LaplaceTransformConditionalConvergenceAndAbscissae, TurningPointsAndUniformAiryExpansions, SpecialFunctionsAiry, and, by object, DispersiveHarmonicAnalysis and IrregularSingularitiesOfLinearSystems; the quadratic phase and the leading term of stationary phase are DispersiveHarmonicAnalysis §§10.1–10.2's, consumed or bounded off here; absolutely convergent Lerch uniqueness and convolution are this roadmap's, the conditionally convergent forms LaplaceTransformConditionalConvergenceAndAbscissae's; Liouville–Green is this roadmap's, turning points the other's; Borel–Ritt has no other owner.

Source independence: changed passages only; 5 passages of 4.4a compared with 1 source (DLMF §1.14(iii)), none shared beyond the formulas 1.14.28 and 1.14.30; largest share in the changed passages Hörmander, 19 of 55 source mentions, not readable; arrangement not compared, since the diff adds, removes or reorders no layer.

Research link: 5.9 and 6.3–6.5 are the Laplace and stationary-phase theorems of Wong 1989 (Ch. IX) and Hörmander 1983 (Theorems 7.7.1–7.7.6), in the form Zworski 2012 uses in semiclassical analysis; 1.6 with Banach coefficients serves sectorial solutions at irregular singularities (IrregularSingularitiesOfLinearSystems §2.3). Rests on the README's references and those roadmaps' text.

## Not verifiable

- Hörmander, *The Analysis of Linear Partial Differential Operators I* (Theorems 7.7.1, 7.7.5, 7.7.6, Lemma 7.7.3, (3.4.1)″, Theorem 7.6.1, (7.6.7), with pages): paywalled, no legal copy found; the coefficient formula of 5.6 and the derivative count of 6.4 were checked as mathematics.
- Zworski, *Semiclassical Analysis* (Theorems 3.1, 3.13, 3.16, (3.5.8), (3.5.10)): the address tried on the author's page returns no file.
- Wong (Chapter IX, Theorem 3, (5.2)–(5.3), Exercise 5), Grigis–Sjöstrand (Proposition 2.3, (2.4)–(2.6)), Arendt–Batty–Hieber–Neubrander (Propositions 1.6.4, 1.7.2, Corollary 1.6.5, Theorem 1.7.3) and Cohen (Theorem 2.1, (2.14)): paywalled books, no legal copy found.
- The paragraph on `lean-DLMF` under "Prior formalization": the repository was not opened in this review.

Automatic checks set aside as false positives: the scan for TeX-only syntax reported 19 hits on README lines 942–943, 1143–1144 and 1159–1160; all are inside fenced `text` blocks indented under a list item, where `^{…}` and `_{…}` are code.

## Source issues

- none

## For the human reviewers

- Scope: with this change AsymptoticExpansions lists DispersiveHarmonicAnalysis as a supplier (6.3–6.4 need its §10.1) while that roadmap lists AsymptoticExpansions as a supplier (its §5.2 needs 6.1). No section needs a section that needs it; whether two roadmaps may supply each other is yours to decide.
- Not tested: Hörmander's volume has the largest share of the locators in this pull request's passages (19 of 55 mentions) and could not be read; the wording of 5.6–5.9 and 6.3–6.5 was not compared with it.
