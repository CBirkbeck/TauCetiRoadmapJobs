# Review of StiffStabilityDAEsAndGeometricIntegration (pull request #3321 at fc49202)

**Verdict:** accepted

**Summary.** Accepted: this head repairs all three findings of the previous review (the Padé polynomials and algebraic and AN-stability now have one owner each and are cited, and the Summary carries the hypotheses of the layers), and no stated result, Check or route that I recomputed is false. There are five small corrections and three format notes, none blocking. No source could be read legally, so every locator is unverified against the texts; that, the largest-share source and the author's own prior formalization are left to the human reviewers.

## C01 — The description still lists NonlinearStabilityOfTimeSteppingSchemes as a supplier in an open pull request; it is on main

The description's paragraph "Suppliers, other open PRs: NonlinearStabilityOfTimeSteppingSchemes (#3304) §1.1 …" was written before that roadmap merged. Its folder is on main with §§1.1–1.3 as cited (`TauCetiRoadmap/NonlinearStabilityOfTimeSteppingSchemes/README.md`, lines 63, 107, 152). The entry belongs under "Suppliers, on main"; the only suppliers still open are RungeKuttaOrderTheoryAndBSeries and MatrixFunctionsAndMatrixEquations.

## C02 — 8.3, 8.4 and the conditional estimate of 8.5 do not state `d_1 = f`, which their Lean forms assume

In the README, 8.3 is stated "under the bounds of 8.2" (line 662) and 8.4 "if moreover `μ ≥ 1`" (line 677); for a Runge–Kutta method 8.2 gives `d_1 = (∑ b_i) f`, not `f`. The three Lean statements each carry `hd₁ : ∀ y ∈ ball y₀ R, d 1 y = f y` (`Suggested.lean`, lines 969, 983, 1005), so a reader cannot match the prose to the formal statement, and an implementer cannot tell whether consistency is meant. One clause in 8.3 ("with `d_1 = f` on `B_R(y₀)`", as 8.1 already says) makes the two agree; or drop `hd₁` if the bounds alone are intended.

## C03 — The trapezoidal value in the first Check of 3.2 is `−1.5`, not `1.5`

Line 363: `K(z₁, z₂) = (1 + z₁/2) / (1 − z₂/2)` at `z₁ = −5`, `z₂ = 0` is `(1 − 2.5)/1 = −1.5`. The Check's point (modulus `1.5 > 1`, with `det (1 − A Z) = 1`) stands; write "gives `−1.5`, of modulus `1.5`".

## C04 — The smoothness hypotheses of the two splitting theorems of 9.1 are stronger than the statements need

For Lie–Trotter the `C²` hypothesis is not used at all: for `K`-Lipschitz `f`, `‖φ_t y − y − t f(y)‖ ≤ K ‖f(y)‖ t² e^{K|t|}/2`, so `φ^{[2]}_t(φ^{[1]}_t y) = y + t f₁(y) + t f₂(y) + O(t²)` and the flow of `f₁ + f₂` has the same expansion. For Strang, `C²` gives `φ_t y = y + t f + (t²/2) f′ f + O(t³)`, and the `t²` terms of the composition add up to `(1/2)(f₁ + f₂)′(f₁ + f₂)` (`1/8 + 1/8 + 1/4 = 1/2` on `f₁′ f₁`, `1/2` on each of the other three), so `C²` suffices where the README (lines 731–734) and `Suggested.lean` (lines 1064, 1072) ask `C²` and `C³`. The statements are true as written; the hypotheses would either be lowered or kept with a word that they follow the source.

## C05 — The route of 2.3 needs only the normalized uniqueness of MatrixFunctionsAndMatrixEquations §4.1, so the unnormalized uniqueness of 1.1 has no consumer here

The route (line 288) says "hence the Padé pair by 1.1", but `stabDen` is `det (1 − X A)`, whose value at `0` is `1`, so the uniqueness under `Q(0) = 1` that §4.1 of that roadmap owns applies directly. `eq_smul_expPade_of_isBigO` is then used nowhere in the layers. It is a true statement (the case `Q(0) = 0` forces `P = Q = 0` by the same cross product) and may stay; the route of 2.3 and its *Needs* line would name MatrixFunctionsAndMatrixEquations §4.1 as what is applied.

## N01 — Pull-request numbers in the README

Six places (lines 49, 50, 809, 812 and the two headings "From MatrixFunctionsAndMatrixEquations (pull request #3256)" and "From NonlinearStabilityOfTimeSteppingSchemes (pull request #3304)") name a supplier by pull-request number; one of the two has since merged, so the text is already out of date. Cite by roadmap name and section only.

## N02 — The header of `Suggested.lean` uses the module system

Lines 1–6 and 53 (`module`, `public import Mathlib`, `@[expose] public section`) differ from the plain `import Mathlib` followed by the `TauCeti.*` modules that the other roadmaps use (for instance `TauCetiRoadmap/OneStepMethodsForODEs/Suggested.lean`). The file elaborates either way.

## N03 — In `norm_modifiedEnergy_sub_le` the modified energy is `Ht` and the Hamiltonian is `Hm`

A reader takes `Hm` for "modified" (`Suggested.lean`, lines 1008–1022). Names such as `Htilde` and `H` would match the docstring.

## Questions for the author

- Do the Kunkel–Mehrmann locators (Theorem 2.1.7, Lemma 2.1.8, Definition 2.1.9, Lemma 2.1.10, (3.2.1), Definitions 3.3.7 and 3.3.9, Theorem 3.3.10) follow the numbering of the 2024 edition named in the References? Neither edition could be read, and the first edition is usually cited with two-part numbers.

## Verified sound

Previous findings at this head: R01 (Padé polynomials owned twice) repaired: 1.1 says "the polynomials of MatrixFunctionsAndMatrixEquations §4.1, which owns them with the order condition … and uniqueness under `Q(0) = 1`" and keeps only degrees, leading term and unnormalized uniqueness. R02 (algebraic and AN-stability owned twice) repaired: 3.1–3.2 say "the definitions of NonlinearStabilityOfTimeSteppingSchemes §1.1, which owns them together with the contractivity", and the scope lists only B-stability, DJ-reducibility and the implications. R03 (Summary without hypotheses) repaired: "when `1 − z A` is invertible on the closed left half-plane", "no consistent Runge–Kutta method", "on a test problem … and the one-step defect has a nonzero leading term". C01–C04 and N01 of that review are repaired (module docstring lines 41–47; line 743; lines 289–293; `hA` dropped; lines 448–454).

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 degrees and error identity | all `k, j ≤ 4`, exact rationals; sign `(−1)^k` at `(0,1)` | coefficients through `z^{k+j}` are `0`, next is `−C`; `(0,1)`: `C = −1/2`; wrong sign leaves `−z²` | holds | none |
| 1.1 uniqueness up to `Q(0)` | `(2P, 2Q)`; `Q(0) = 0`; use in 2.3 | cross product degree `≤ k+j`, order `k+j+1`; `Q(0)=0` forces `P=Q=0`; `stabDen(0) = 1` | holds; no consumer | C05 |
| 1.2 simple zeros; Checks | `k, j < 7` gcd with derivative; `k, j < 8` gcd of pair; Routh array `k ≤ 6`, `j ∈ {k..k+2}` | no repeated factor; all pairs coprime; all numerators Hurwitz | Checks true | none |
| 1.2 bound `p ≤ 2k₁ + 2` | `(0,3)` Padé; `P = 0`; `R = 1`; `(k, k+2)` | `(0,3)`: `p = 3 > 2`, not acceptable; `P = 0`: no `p`; `R = 1`: `0 ≤ 2`; `(k,k+2)`: `2k+2 = 2k+2` | consistent, sharp | none |
| 1.3 Ehle | `(0,0)`, `(0,3)`, `(2,1)`; route arithmetic | `(0,3)`: `max |R(iy)| = 1.06066` at `y = 1.414`; `k+j ≥ 2j−2 ⇔ j ≤ k+2`; `k+j ≤ 2k+2 ⇔ j ≤ k+2` | agrees with `k ≤ j ≤ k+2` | none |
| 2.1 tableaux and orders | Radau IA `s=1,2`; IIIB `s=2,3`; IIIC `s=2,3` from the Lean definitions | IA: `(1)`, `(1/4,−1/4;1/4,5/12)`; IIIB `s=2`: `(1/2,0;1/2,0)`; IIIC `s=2`: `(1/2,−1/2;1/2,1/2)`, unique rows | classical tableaux | none |
| 2.3 six families | Radau IA, IIA `s=1,2`; Lobatto IIIA, IIIB, IIIC `s=2,3`; Gauss `s=0,1` | `stabNum`, `stabDen` equal the stated Padé pair at 7 rational points each; Radau IA `A − 𝟙bᵀ = (0,−1;0,−1/3)` | holds; route's columns correct | C05 |
| 3.1 algebraic stability, B-stability | Euler, midpoint, trapezoid | `M = (1)`, `(0)`, `diag(−1/4, 1/4)` | Checks true; cites owner | none |
| 3.2 B ⇒ AN, AN ⇒ A, Burrage–Butcher, TFAE | trapezoid `(−5,0)`; `A = diag(1,−1)`, `b=(1,0)`; `s = 0` | `K = −1.5`, `det = 1`; `K = 1/(1−z₁)`, `M = diag(1,0)`, `det(1−zA)=(1−z)(1+z)`; all true at `s=0` | hold; hypothesis needed | C03 |
| 3.3 positive weights | `diag(1,−1)`, `b=(1,0)`; proof step | `S = {2}` reducing, `b₂ = 0`; `m_jj = 0` and PSD give `b_i a_ij = 0` | holds | none |
| 3.4 families | Radau IA, IIA `s=2`; IIIC `s=2,3`; IIIA, IIIB `s=2,3` | `M = (1/16)(1,−1;−1,1)`, trace `1/8`; eigenvalues `{1/2,0}`, `{1/6,0,0}`; `±1/4`; `±0.04811, 0`; IIIB `K(0,−5) = −1.5` | agree with Checks | none |
| 4.1 Weierstrass form | `n = 0`; `B = 1`; `B = 0, A = 1`; `B = A = diag(1,0)` | empty form, class `0`; `q = 0`; `N = 0`, class `1`; `det(λB+A) ≡ 0` | holds | none |
| 4.2 algebraic part | `ν = 0`; `N = (0,1;0,0)`; both directions | `q = 0` forced; `w₂ = δ₂`, `w₁ = δ₁ − δ₂′`; telescoping leaves `(−N)^ν δ^(ν) = 0` | both directions hold | none |
| 4.3 differentiation index | blocks `{1},{2},{3},{1,3},{2,2}`, none, random `P, Q`, exact rank | 1-full first at level `1, 2, 3, 3, 2, 0`; full row rank at every level `≤ 5` | index = nilpotency class | none |
| 5.1 Runge–Kutta convergence | Gauss `s=1,2`, Radau IA, IIA `s=2` on the Check's problem; `p = 0`; any row equal to `bᵀ` | `y` orders `2, 4, 3, 3`; `z` orders `2, 2, 2, 3`; `R(∞) = −1, 1, 0, 0`; `bᵀA⁻¹ = e_jᵀ` | matches the case split | none |
| 5.2 divergence | θ-method `θ = 1/4, 0.4`; `v = 0` | errors `56.25, 8.24·10⁵, 7.15·10¹⁴`; `0.0663, 830.6`; `d(h)/h² → −0.375, −0.3`; `d(0) = 0` always | holds: `e_N = d(h)(R^N − e)/(R − e^h)` | none |
| 5.3 multistep | `k = 0`; explicit Euler; `w_n = g(Y_n, Z_n)` | `k=0`: `α₀ = 0` contradicts `α_k ≠ 0`; `β_k = 0` excluded; `∑β_j w_{n+j} = 0` bounded by root condition on `σ` | holds | none |
| 6.1 fractional powers, smoothing | `X = ℝ`, `S t = e^{−λt}`; `γ = 0`; non-integer `γ` | `λ^{−γ}`; bound `M`; `∫ s^{m−γ−1}(t+s)^{−m} ds = c t^{−γ}` | holds | none |
| 6.2 convergence | diagonal `k²`, `10` and `10⁴` modes; `T ≤ 0`; `n = 0` | `3.92·10⁻², 1.85·10⁻², 8.96·10⁻³`; `4.29·10⁻², 2.02·10⁻², 9.73·10⁻³`; vacuous; `0 ≤ 0` | agrees with Check | none |
| 7.1 necessity of `M = 0` | two-stage midpoint family; `diag(1/2,−1)`, `b=(1,0)`; span lemma | `M = (α₁−1/4, (α₂−α₁)/2; ·, 1/4−α₂)`; `M = 0`; column span is a unital subalgebra of `ℝ^s` | holds | none |
| 7.2 determinant | `b = 0`; midpoint `n = 2`; `s = 0` | identity step; `R(z)R(−z) = 1`; `∑ b = 0 ≠ 1`, vacuous | holds with `∑ b = 1` | none |
| 8.1 modified equation | Euler and midpoint on `y′ = y²`; `p = 0`; non-smooth `f`; characteristic `p` | `−y³, 3y⁴/2, −8y⁵/3, 31y⁶/6, −157y⁷/15`; `0, y⁴/4, 0, y⁶/8, 0`; words with a zero letter vanish | formal identity holds | none |
| 8.2 Cauchy estimates | `κ = 0`; `s = 0`; contraction | `d₁` bound `μM`, `0^{j−1} = 0` after; step map Lipschitz `2κM|h|/R < 1` into `R/2`-balls | holds | none |
| 8.3, 8.4 constants and bounds | `κ = μ = 1`; `κ = μ = 0`; `d₁` versus `f` | `η = 5.1774`, `γ = 31.376`; all bounds `0`; Lean assumes `d₁ = f`, README does not | consistent | C02 |
| 8.5 modified Hamiltonian; conditional estimate | `∑ b ≠ 1`; one step | `f₁ = (∑b) X_H`; step stays within `R/56.3` of `y_n`; drift `≤ Λ h γ M e^{−h₀/h}` per step | hold | none |
| 9.1 Lie–Trotter, Strang | pendulum from `(1, 0.3)`; Lipschitz only | LT `4.24·10⁻³, 1.07·10⁻³, 2.67·10⁻⁴` (other order `4.32·10⁻³`); Strang `4.83·10⁻⁵, 6.25·10⁻⁶, 7.95·10⁻⁷`; leapfrog `(1.05213381, 0.04350691)` | orders 2, 3 | C04 |
| 9.2 symmetric BCH | nilpotent `2×2`; random `3×3` | `D = (0,1/12;−1/6,0)`; `3.44·10⁻⁷, 1.07·10⁻⁸, 3.36·10⁻¹⁰`; flipped `3.73·10⁻⁴`; random ratios `32.4, 32.2` | sign of `D` pinned | none |

- Source locators checked against the text: 0 of the 15 sampled targets (no source readable); every sampled statement was recomputed instead.
- Library declarations opened at the pin: the 27 `#check` lines elaborate; `TauCeti/Dynamics/Flow/OfLipschitz.lean:59`, `TauCeti/Geometry/Symplectic/Hamiltonian/Basic.lean:48`, `TauCeti/Geometry/Symplectic/Hamiltonian/Flow.lean:76` read; no Butcher tableau, Padé polynomial, Weierstrass form, fractional power or Strang splitting in the pinned Tau Ceti.
- Cross-roadmap citations resolved: NonlinearStabilityOfTimeSteppingSchemes §§1.1–1.3 (main; the four copied definitions agree with its `Suggested.lean`, lines 103–121); MatrixFunctionsAndMatrixEquations §4.1 and RungeKuttaOrderTheoryAndBSeries §§2.1, 3.3, 4.1, 4.2, 5.1, 6.1, 6.5 (open heads); OneStepMethodsForODEs §§2.3, 5.1, 5.2, 6.1, 6.3; LinearMultistepMethods §§1.1, 1.2, 2.1, 2.2, 3.2, 5.2; ExponentialIntegrators §§1.1, 3.1–3.3; RepresentationTheory/LieGroups §3.3; LangevinAndHamiltonianMonteCarlo §2.1; QuantumOptimization §5.2.
- Dependency check: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`.
- Elaboration: `Suggested.lean` elaborates; 45 `sorry` warnings, no other warning or error. One-tactic probe (`rfl`, `simp`, `infer_instance`) on the 45 sorried theorems: none closes.
- Elaborated signatures compared with the README for all declarations: four definitions (`negFracPow`, `fracNorm`, `IsAnalyticBound`, `truncatedModifiedField`) do not carry `CompleteSpace`; every theorem that uses them does.
- Description against the head: 78 definitions (41 local copies), 46 theorems, 45 `sorry`, three `TauCeti.*` imports: as stated; one supplier paragraph out of date (C01).
- Overlap check: read NonlinearStabilityOfTimeSteppingSchemes, OneStepMethodsForODEs, LinearMultistepMethods, ExponentialIntegrators, RungeKuttaOrderTheoryAndBSeries, MatrixFunctionsAndMatrixEquations, ParabolicAndSpectralGalerkinMethods, FiniteDifferenceStabilityAndMethodOfLines, GaussQuadratureErrorsAndExtrapolation; algebraic and AN-stability: owner NonlinearStabilityOfTimeSteppingSchemes, cited; Padé polynomials of `e^z`: owner MatrixFunctionsAndMatrixEquations, cited; nothing else shared.

Source independence: 0 passages compared with 0 sources (none of the four could be read legally); largest share HW, 52 of 82 locators; contents compared with HW only through the section numbers the README cites (Layers 1–5 use IV.3–4, IV.5, IV.12, VII.1, VI.1–2, not in that source's order and not one section per layer): its table of contents was not read.

Research link: Layers 1–3 state the order-star theorem of Wanner, Hairer and Nørsett (1978) and the algebraic stability theory of Burrage–Butcher; Layer 6 is Hochbruck–Ostermann (2010), Theorem 2.14; Layer 8 is the backward error analysis of Benettin–Giorgilli as given in Hairer–Lubich–Wanner (2006). Rests on the README's attributions.

## Not verifiable

- Every locator into Hairer–Wanner (1996) and Hairer–Lubich–Wanner (2006): the DOIs belong to a paywalled publisher.
- Every locator into Kunkel–Mehrmann (2024) and Hochbruck–Ostermann (2010): the DOIs resolve to publisher landing pages that are not open copies; no other copy was sought.
- The four corrections to the sources that the description announces (HLW Theorems IV.3.3 and IX.7.6, HW Theorems IV.12.11 and VI.2.1): the added hypotheses are needed or harmless for the statements as written here (computed), but what the sources print could not be read.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- **Not tested.** Hairer–Wanner II has the largest share of the locators (52 of 82); neither its text nor its table of contents could be read, so wording and arrangement were not compared with it or with the other three sources.
- **Licence.** `README.md`, section "Prior formalization", names lean-NASC (Apache-2.0) by the pull request's author, covering 3.1, 4.1 and 9.2; whether declarations of `Suggested.lean` are adapted from it was not compared.
