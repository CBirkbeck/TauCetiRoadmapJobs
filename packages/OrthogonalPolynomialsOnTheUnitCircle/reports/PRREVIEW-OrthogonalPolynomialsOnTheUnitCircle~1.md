# Review of OrthogonalPolynomialsOnTheUnitCircle (pull request #3502 at 44c00fc)

**Verdict:** accepted

**Summary.** Accepted: no statement of the README or of `Suggested.lean` was found false, and every convention (the conjugation in the Verblunsky coefficients, the reversed polynomial, the Christoffel–Darboux formula as written in Lean, the block offsets of the CMV factors, the CMV basis, the size index of the Toeplitz determinants, the range `n ≥ m` of the exact strong theorem) was recomputed independently and agrees. There is one small correction (a claim about Tau Ceti that holds on its main branch but not at the pin) and one format note, neither blocking. Four of the five book sources could not be read, so their locators are unverified; the human reviewers are told which.

## C01 — The harmonic-majorant step of 4.3 is not in the pinned Tau Ceti

The boundary-values target of 4.3 (README line 651) says that "a holomorphic function on the disc with a harmonic majorant `u` of its squared modulus is the disk function of a Hardy element … is formalized in Tau Ceti", and *Scope and ownership* (line 819) says "Tau Ceti also proves" it and that 4.3 "uses that step". An implementer working at the pin finds no such declaration and no name to search for. At the pin, `TauCeti/Analysis/Fourier/Hardy/RadialMean.lean` has only the opposite direction (`circleAverage_norm_sq_diskFunction_le_of_harmonic_majorant`, line 41, and `norm_sq_le_harmonic_majorant_zero`, line 59: a harmonic majorant of a Hardy element's disk function has value at `0` at least `‖x‖²`). The existence statement is `TauCeti.HardySpace.exists_eqOn_diskFunction_of_harmonic_majorant` in `TauCeti/Analysis/Fourier/Hardy/HarmonicMajorant.lean`, a file that is on Tau Ceti's main branch and absent at the pin `2fd255d`. The pull request's description says so ("of latest Tau Ceti, after the pin"); the README does not.

The route the README gives next (Parseval for the Taylor coefficients with `TauCeti.hardyBasis` and `TauCeti.HardySpace.diskFunction_def`) is sound and uses only pinned declarations, so nothing is unowned. The smallest change: in both places say that the step is proved here by that route, and that Tau Ceti's main branch has it as `TauCeti.HardySpace.exists_eqOn_diskFunction_of_harmonic_majorant` (not at the pin); the sentence in *Scope and ownership* would then read as a statement about the main branch, not as a supplier contract.

## N01 — The locator "Simon, §3" for the Schur function of a measure points one section late

In 2.1 (line 252) the statement that `measureSchur μ` is a Schur function cites "Simon, §3". Simon defines the Schur function of a measure and states the bound in §2, at (2.4)–(2.5); §3 begins with the Schur algorithm. "Simon, (2.4)–(2.5), §2" would be exact.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 `monicOP_monic_and_orthogonal` (finite measure, no nontriviality) | two atoms (0.6, 0.4 at `e^{0.2iπ}`, `e^{−0.7iπ}`), `n ≤ 5`; zero measure | `max_k |⟨zᵏ, Φₙ⟩|` ≤ 1e-16 for `n = 1..4`; zero measure: `Φₙ = Xⁿ`, all inner products `0` | holds | none |
| 1.1 `polyInner_monicOP_le` | `P − Φₙ` of degree `< n` | `‖P‖² = ‖Φₙ‖² + ‖P − Φₙ‖²`; `n = 0`: `P = 1 = Φ₀` | holds | none |
| 1.2 `monicOP_succ`, both forms | 14 random atoms, `n ≤ 6`; two atoms | residual 4e-16 (both forms); two atoms: residual 1e-16 at `n ≤ 2`, 0.2822 at `n = 3` | holds; nontriviality needed, as the Check says | none |
| 1.2 convention `αₙ = −conj Φₙ₊₁(0)`, `reversedPoly` | value at `0`; `a = 0.3 + 0.4i`, `w = e^{0.9i}` | `Φₙ₊₁(0) = −conj αₙ · Φₙ*(0) = Φₙ₊₁(0)`; unconjugated reflection differs by 0.72588029 | consistent | none |
| 1.3 `norm_verblunsky_lt_one_and_polyInner` | 14 atoms, `n ≤ 6`; `½m + ½δ₁` | `|‖Φₙ‖² − ∏(1−|αⱼ|²)|` ≤ 4e-16; `∏_{j<n}(1 − (j+2)⁻²) = (n+2)/(2(n+1))` | holds | none |
| 1.4 `norm_lt_one_of_isRoot_monicOP` | `n = 0`; `½m + ½δ₁`, `n = 1` | `Φ₀ = 1` has no root; `Φ₁ = X − ½`, root `½` | holds | none |
| 1.5 `det_toeplitzSection_circleMoment` | 14 atoms, sizes 0–5; `½m + ½δ₁` sizes 2, 7 | difference ≤ 8e-17; size 0: `1 = 1`; `0.75`, `8!/(2⁷·7!) = 0.0625` | holds, size-`n` index correct | none |
| 2.1 `measureSchur`, `isSchurFunction_measureSchur` | `δ_ζ`; value at `0` | `F = (ζ+z)/(ζ−z)` gives `f ≡ conj ζ`, modulus 1 (closed disc); `f(0) = F′(0)/2 = conj c₁ = α₀` | holds | none |
| 2.1 `schurParam_measureSchur` | 14 atoms, power series of `measureSchur`, `n = 0..3` | `|γₙ − αₙ|` = 0, 6e-17, 3e-17, 1e-16 | holds; `schurStep` convention matches | none |
| 2.2 `eq_of_verblunsky_eq`, `exists_verblunsky_eq` | route checked against the Nevanlinna–Pick roadmap's §§2.3–2.4 as stated at its head | `exists_isSchurFunction_schurParam_eq` and `isFiniteBlaschkeProduct_iff_schurParam` have the hypotheses the route uses | supported | none |
| 2.3 `norm_verblunsky_of_card` | `δ_ζ` (`N = 0`); two atoms | `α₀ = conj ζ`; `α₁ = −conj(z₁z₂) = −conj(e^{−0.5iπ}) = −i`, modulus 1 | holds | none |
| 2.3 `existsUnique_verblunsky_finite` | measure on `M + 1 < N + 1` points; `N = 0` | such a measure has `|α_M| = 1 ≠ |α(M)| < 1`, so excluded; `N = 0`: `μ = δ_{conj α₀}` | unique despite junk coefficients | none |
| 2.4 `verblunsky_bernsteinSzego`, weak convergence | `n = 0`; `arcMeasure` | `bernsteinSzego μ 0 = arcMeasure`, coefficients `0`; moments `|k| ≤ n` agree by the moment target | holds | none |
| 3.1 `christoffelDarboux` (Lean form through `Φₖ`, `verblunskyProd`) | 14 atoms, `n = 4`, `z = 0.3+0.4i`, `ζ = −0.5+0.2i`; `arcMeasure`, `n = 0` | `|LHS − RHS|` = 1.4e-16; `1 − conj ζ z` on both sides | holds | none |
| 3.1 `christoffel_eq` | 14 atoms, `n = 4`, `ζ = 0.5+0.2i`; `arcMeasure` | `∫|K/K(ζ)|² dμ = 0.5142087042542982`, `1/∑|φₖ(ζ)|² = 0.514208704254298`; `(1−|ζ|²)/(1−|ζ|^{2n+2})` | holds | none |
| 3.2 `paraOP_roots` | 14 atoms, `n = 3`, `β = e^{1.1i}`; `arcMeasure`; `n = 0` | four roots of modulus 1.0; `X^{n+1} − conj β`, weights `1/(n+1)`; `n = 0`: root `conj β`, weight 1 = `c₀` | holds | none |
| 3.3 `cmvMatrix_unitary`, block conventions | entries (0,0), (0,1); `|α| = 1`; `a = 2` | `conj α₀`, `conj(α₁)ρ₀` as Simon (5.8); `Θ` diagonal unitary; `Θ(2) = diag(2, −2)` not unitary | holds; sum ranges `i + k + 3` cover the support | none |
| 3.3 `integral_cmvBasis` | 14 atoms, `i, k < 5` | Gram and `⟨χᵢ, zχₖ⟩ − C_{ik}`: max error 4.4e-16; `C₀₀ = c₁ = conj α₀` | holds | none |
| 3.3 `charpoly_cmvMatrix` | 14 atoms, `n = 1..4`, `z₀ = 0.7 − 0.3i` | `|det(z₀ − C⁽ⁿ⁾) − Φₙ(z₀)|` ≤ 1.2e-16 | holds | none |
| 4.1 `tendsto_verblunskyProd`, `SzegoCondition` | `½m + ½δ₁`; weight 2 on a half circle | `(n+2)/(2(n+1)) → ½ = exp ∫ log ½`; junk `exp(½ log 2) = √2` excluded by the positivity conjunct | holds | none |
| 4.1 `tendsto_verblunskyProd_zero` (no nontriviality) | measure on `N + 1` points | weight `0` a.e., condition fails; factor `1 − |α_N|² = 0` makes the product `0` from `n = N + 1` on, whatever the later junk | holds | none |
| 4.2 `polynomial_dense_iff` | `arcMeasure`; `½m + ½δ₁` | `∑|αₙ|² = 0`, `z⁻¹ ⊥` polynomials: not dense; `∑ (n+2)⁻² < ∞`, not dense | holds | none |
| 4.3 `szegoFunction`, asymptotics | `arcMeasure`; `e^{2a cos θ}/I₀(2a)` | `D = 1`, `Φₙ* = 1`; `D(0)² = 1/I₀(1.4) = 0.64375`, matching `1 − c₁² = 0.6746 → ∏` limit | holds | none |
| 4.3 `tendsto_christoffel` | `arcMeasure`; `ζ = 0` | `(1−|ζ|²)/(1−|ζ|^{2n+2}) → 1 − |ζ|²`; limit `|D(0)|² = exp ∫ log w` | holds | none |
| 4.4 `det_toeplitzSection_mul_exp_of_polynomial` | `p = c`; `p = z`; `p = 1 − az`; `p = 0.7(z−2)(z−3−i)` | `|c|^{−2n}·|c|^{2n} = 1`; `1 = 1`; size 1: `1/(1−|a|²)` both sides, size 0: `1 ≠ 1/(1−|a|²)`; product `(4/3)(10/9)(40/29) = 2.0434` | holds; `n ≥ m` is sharp | none |
| C01: harmonic-majorant step of 4.3 | pinned and main Tau Ceti | pin: only `norm_sq_le_harmonic_majorant_zero`; main: `exists_eqOn_diskFunction_of_harmonic_majorant` | README claim true on main only | C01 |

- Source locators checked against the text: 29, all in Simon's survey (arXiv:math/0502485v1): (2.9), (2.17), (2.27), (2.30), (3.6)–(3.7), (3.12), (5.3), (5.5)–(5.8), (8.1), (8.10), (8.11), Theorems 2.1–2.5, 3.1, 4.1, 4.3, 5.2, 5.3, 8.1, 8.4, 8.5, Propositions 4.2, 5.1, Corollary 8.3, the remark after Theorem 5.3; all agree except N01.
- Library declarations opened at the pin: `TauCeti/MeasureTheory/Group/Circle.lean:43`, `TauCeti/Analysis/Complex/Herglotz.lean:138, 263`, `TauCeti/MeasureTheory/Measure/Prokhorov.lean:79`, `TauCeti/Analysis/Fourier/Hardy/DiskFunction.lean:168, 305`, `TauCeti/Analysis/Complex/Poisson/Integral.lean:81, 208`, `TauCeti/Analysis/Fourier/Hardy/RadialMean.lean:41, 59`; all 40 `#check` lines elaborate.
- Cross-roadmap citations resolved: PositiveDefiniteSequencesAndToeplitzForms §§3.1, 3.2, 5.3 and its scope (main; the two copied definitions are verbatim); NevanlinnaPickInterpolation §§1.1, 1.2, 2.1, 2.3, 2.4 and its scope (open head; the three copied definitions are verbatim); RandomMatrices §5.4; SpecialFunctionsOrthogonalPolynomialsGeneral; ZerosOfOrthogonalPolynomials; HankelFormsAndRealMomentProblems; DiracScatteringAndNonlinearFourierTransform §§2.4, 6.8; ConformalMappingPartII §§3.1–3.3; ToeplitzOperators; StationaryTimeSeriesAndLinearPrediction §§1.2, 2.1; AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials.
- Duplication: no declaration on Verblunsky coefficients, Szegő's theorem, CMV matrices or orthogonal polynomials on the circle in the pinned Mathlib or Tau Ceti; none of the 51 declarations has a library match.
- Overlap check: read NevanlinnaPickInterpolation, AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials, StationaryTimeSeriesAndLinearPrediction, JacobiOperatorsAndIndeterminateMomentProblems, PositiveDefiniteSequencesAndToeplitzForms, DiracScatteringAndNonlinearFourierTransform, ToeplitzOperators; nothing shared (each excludes orthogonal polynomials on the circle or Szegő theory in its scope section; Schur functions and Toeplitz sections are owned there and copied here).
- Dependency check output: `depcheck: 34 roadmaps, 257 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: `Suggested.lean` elaborates with 26 `sorry` warnings and nothing else; one `import Mathlib` and five existing `TauCeti.*` modules; no `set_option`, no sorry'd data, no `variable` lines (every binder is in its declaration's signature, and the 51 elaborated types were compared with the README statements: nothing changed). One-tactic probe: none of the 26 theorems closes with `simp` or with `rfl`. All headline theorems of the Summary are stated in Lean.
- The pull request's text: the counts (26 theorems, 20 owned definitions, 5 copies), the imports, the suppliers and the statement about the harmonic-majorant theorem agree with the head; no correction.

Source independence: 10 passages compared with 1 source (Simon), none shared beyond formulas and four-word phrases; largest share Simon, 57 of 138 named locators; contents compared with Simon: independent (Layer 1 draws on Simon §§2, 4, 8; Layer 2 on §§2–4; Layer 3 on §§2, 5; Layer 4 on §§2, 8). Golinskii, Khrushchev, Ismail and Nikolski could not be read, so wording and contents were not compared with them.

Research link: Layers 2–4 are the base of Simon's OPUC theory (Simon 2005) used for Rakhmanov's theorem, the Szegő mapping, Killip–Simon and Denisov–Rakhmanov, and for Toeplitz-determinant asymptotics of the circular unitary ensemble; rests on the README's *Beyond this roadmap* and *Downstream consumers* and on Simon §§7–11.

## Not verifiable

- Golinskii 2020 (Cambridge University Press chapter): no legal copy found by the sources service; every Golinskii locator (pp. 200–223) unverified.
- Khrushchev 2008 (Cambridge University Press): the publisher's page was the only copy and is not open; Theorems 8.2, 8.20–8.21, 8.34–8.37, 8.43 and equations (8.90)–(8.100) unverified. The proof route of 4.1 was checked as mathematics, step by step, and is sound.
- Ismail 2005, Nikolski 2020 and Böttcher–Silbermann 2006: paywalled books, not fetched; Theorems 8.5.1, 8.5.2, 8.5.4 of Ismail and §§5.6–5.7 with Exercises 5.7.4–5.7.5 of Nikolski unverified. The exact strong theorem of 4.4 was verified by computation instead (table above).
- Ownership against open pull requests was checked through the roadmap index (README text at the open heads), not through checkouts, for the four open roadmaps named above.

Automatic checks set aside as false positives: a section comment in `Suggested.lean` was reported as heading no declaration; it heads the block of `#check` lines that pin the library declarations of the supplier contracts, which is what such lines are for.

## Source issues

- **Misprint** in Simon 2005 (arXiv:math/0502485v1) at the sketch of Theorem 8.1, §8: the source says the mean of `log |Φₙ*|` over the circle equals 1; it should be 0, since `Φₙ*(0) = 1` and `Φₙ*` has no zeros in the disc; affects nothing.
- **Misprint** in Simon 2005 (arXiv:math/0502485v1) at the proof of Theorem 4.3, §4: the source cites Theorem 2.3 for the equality of the earlier coefficients and "Proposition 4.3" for the orthogonality; they should be Theorem 2.4 (Geronimus) and Proposition 4.2; affects nothing.
- **Misprint** in Simon 2005 (arXiv:math/0502485v1) at Theorem 2.5, (2.32), §2: the source writes the summand with index `n` under a sum over `j`; it should be `ϕⱼ(ζ)` conjugated times `ϕⱼ(z)`; affects nothing.

## For the human reviewers

- **Not tested.** Golinskii (32 mentions), Khrushchev (29), Nikolski (14) and Ismail (6) could not be read; wording and arrangement were compared with Simon's survey only (57 mentions, the largest share).
- **Scope.** README line 945 has a section "Beyond this roadmap (a roadmap for a roadmap; do not implement)" listing the general strong Szegő theorem, Rakhmanov's theorem and the Szegő mapping as outside this roadmap; whether such a section belongs in a README is yours to decide.
