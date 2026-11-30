# Review of StiffStabilityDAEsAndGeometricIntegration (pull request #3321 at a8fbcff)

**Verdict:** needs changes

**Summary.** Changes are needed, for three reasons: none of them is a false theorem in the layers. Two objects have a second owner in another open roadmap (the explicit Padé approximants of `e^z` with their order condition and uniqueness, in MatrixFunctionsAndMatrixEquations §4.1; algebraic stability, the AN-stability function and their theorems, in NonlinearStabilityOfTimeSteppingSchemes §§1.1–1.3), and the Summary states three results without hypotheses that the layers carry and that the README's own Checks show to be needed. Every stated theorem I recomputed held, the file elaborates with `sorry` as the only warning, and the dependency check is clean. There are four small corrections and one format note, none blocking. No source could be read legally, so all locators are unverified against the texts; that, and the author's own prior formalization, are left to the human reviewers.

## R01 (P2) — The explicit Padé approximants of `e^z`, their order condition and their uniqueness are owned twice: here in 1.1 and in MatrixFunctionsAndMatrixEquations §4.1

An implementer would build the same two polynomials and the same two theorems twice, under different names, and nothing says which one the other layers should consume.

In 1.1 (lines 145–153) this roadmap defines the numerator `∑_{m ≤ k} k! (j + k − m)! / ((j + k)! m! (k − m)!) z^m`, the denominator as the transposed numerator at `−z`, the order condition with the constant `(−1)^j k! j! / ((j + k)! (j + k + 1)!)`, and uniqueness under the degree bounds; the scope section (line 737) says it owns "the Padé table of `e^z`, its error constant and uniqueness". The open pull request #3256 (MatrixFunctionsAndMatrixEquations, `README.md` §4.1, lines 409–434) defines `padeNum k m` and `padeDen k m` over `ℂ[X]` by the same formula, proves that `q e^z − p` vanishes to order `k + m + 1`, proves uniqueness for `q(0) = 1` by the same cross-product argument, and records the same constant in a Check; its scope (line 796) says it owns "the Padé approximants of the exponential". Neither README names the other.

The smallest change: give the object one owner. For instance, 1.1 cites MatrixFunctionsAndMatrixEquations §4.1 for the two polynomials, the order condition and the normalized uniqueness, and keeps what that section does not state (the exact degrees, the leading term with its constant, uniqueness up to the factor `Q(0)`), saying in one clause how each differs; or the reverse, with that roadmap citing 1.1. Either way the description names the dependency.

## R02 (P2) — Algebraic stability, the AN-stability function and the theorems relating them are owned twice: here in 3.1–3.2 and in NonlinearStabilityOfTimeSteppingSchemes §§1.1–1.3

The two roadmaps would each formalize the same definitions and the same proofs, and a later consumer of algebraic stability has two candidates.

Section 3.1 (lines 286–291) defines `ButcherTableau.algStabMatrix` and `ButcherTableau.IsAlgebraicallyStable` and proves that algebraic stability gives contractivity on every real inner product space; 3.2 (lines 303–316) defines `K(Z)`, AN-stability with the clauses on equal nodes and on `det (1 − A Z)`, and the converse for distinct nodes; the scope (line 741) claims "algebraic stability, B-, AN- and DJ-reducibility, their implications". The open pull request #3304 (NonlinearStabilityOfTimeSteppingSchemes, `README.md`) defines `T.algStabMatrix` and `T.IsAlgebraicallyStable` with the same entries and proves the same contractivity statement (§1.1, from line 63), defines the same function and the same `T.IsANStable`, clause for clause, and proves both directions for distinct nodes (§1.2, from line 107), and proves the equivalence with contractivity on `ℂ` (§1.3); its scope (line 444) claims "the algebraic stability matrix, algebraic stability, the AN-stability function, AN-stability and BN-stability". It also carries the counterexample `A = diag(1, −1)`, `b = (1, 0)` used in the Checks of 3.2 and 3.3 here.

The smallest change: one owner, agreed with that pull request's author. If that roadmap keeps §§1.1–1.3, then 3.1–3.2 cite it for the two definitions, the contractivity theorem and the equivalence of AN-stability with algebraic stability for distinct nodes, and keep what it lacks: B-stability as a predicate over all inner product spaces and the three-way equivalence, AN-stability implies A-stability under the determinant hypothesis, the Burrage–Butcher statement for small `|z_j|`, DJ-reducibility, and the stability of the families (3.3–3.4).

## R03 (P2) — The Summary states three results without hypotheses that the layers carry, and the README's own Checks refute two of them as written

The Summary is what a reader takes away, and here it says more than the roadmap proves.

- Line 15, "AN-stability implies A-stability": with this roadmap's A-stability (invertibility of `1 − z A` on `Re z ≤ 0` included), the second Check of 3.2 (lines 323–326) gives an AN-stable method that is not A-stable; I recomputed it (`M = diag(1, 0)`, `det (1 − z A) = (1 − z)(1 + z)`). The theorem of 3.2 has the determinant hypothesis.
- Lines 28–29, "no Runge–Kutta method conserves the determinant in dimension three or more": the first Check of 7.2 (line 567) is the counterexample `b = 0`. The theorem of 7.2 assumes `∑ b_i = 1`.
- Line 23, "divergence when that value exceeds one in modulus": 5.2 (lines 453–458) proves divergence on one test problem and under a nonzero leading term of the one-step defect.

The smallest change: add the hypothesis to each sentence ("when `1 − z A` is invertible on the closed left half-plane"; "no consistent Runge–Kutta method"; "divergence on a test problem when that value exceeds one in modulus and the one-step defect has a nonzero leading term").

## C01 — The module docstring does not say which headlines are left unstated, and the Lean theorem of 8.5 is introduced as "long-time energy conservation" although it takes the modified energy as data

`norm_modifiedEnergy_sub_le` (`Suggested.lean`, docstring at line 979) assumes a function that is a first integral of the truncated modified field and close to `H`; the theorem the Summary announces (energy conservation for a symplectic method of order `p`, lines 658–668 of the README) is stated in prose only. The module docstring (lines 11–15) says only that "the README's other headlines are targets of the same standing".

The docstring would name that theorem as not stated and say what is lacking (a holomorphic extension of a real Hamiltonian field, that is a complexification of the symplectic space), and the docstring of `norm_modifiedEnergy_sub_le` would call it the conditional estimate. The README is already clear on this.

## C02 — The first Lie–Trotter value in the Check of 9.1 belongs to the other order of composition

For `φ^{[2]}_t ∘ φ^{[1]}_t` with `f₁` the kick and `f₂` the drift, as the theorem writes it, I get local errors `4.24·10⁻³`, `1.07·10⁻³`, `2.67·10⁻⁴` at `t = 0.1, 0.05, 0.025` (reference flow by a fine Runge–Kutta integration); the kick after the drift gives `4.32·10⁻³`. Line 694 has `4.3·10⁻³`. Either write `4.2·10⁻³` or state the order used. The Strang values and the leapfrog values `(1.05213381, 0.04350691)` agree with mine.

## C03 — The route of 2.3 names only two of the four vanishing rows and columns that lower the degrees

Lines 266–267 give "the vanishing first row of `A` or last row of `A − 𝟙 bᵀ`". For Radau IA neither holds: for `s = 2`, `A = (1/4, −1/4; 1/4, 5/12)` and `A − 𝟙 bᵀ = (0, −1; 0, −1/3)`; it is the first column of `A − 𝟙 bᵀ` that vanishes (`a_i1 = b_1`). The same column is what lowers the numerator for Lobatto IIIB and, with the last row, gives degree `s − 2` for Lobatto IIIC, and for Lobatto IIIB the denominator drops because the last column of `A` vanishes. An implementer following the route as written gets only numerator degree `≤ s` for Radau IA. Adding "first column of `A − 𝟙 bᵀ`, last column of `A`" repairs it.

## C04 — The hypothesis `hA` of `tendsto_daeTestZ_of_one_lt` follows from `hR`

If `det A` is not a unit, Mathlib's inverse is `0`, so `stabilityAtInfinity = 1` and `1 < |R(∞)|` fails (`Suggested.lean`, lines 728–729). The hypothesis is harmless; it could be dropped or kept with a word saying it is there for readability.

## N01 — 4.3 does not mention the rank condition in `diffIndexSet`

`diffIndexSet` (`Suggested.lean`, lines 621–623) asks, besides 1-fullness, that `(M_ℓ, N_ℓ)` have rank `(ℓ + 1) n`; the README (lines 403–406) describes only 1-fullness. For a regular pencil the condition always holds (in Weierstrass form the identity blocks of `N_ℓ` and of the subdiagonal give full row rank), so the theorem is unaffected; one clause in 4.3 would let a reader match the two.

## Questions for the author

- Do the Kunkel–Mehrmann locators (Theorem 2.1.7, Lemma 2.1.8, Definition 2.1.9, Lemma 2.1.10, (3.2.1), Definitions 3.3.7 and 3.3.9, Theorem 3.3.10) follow the numbering of the 2024 edition cited in the References? I could read neither edition, and I have seen the first edition cited with two-part numbers (Theorem 2.7 for the Weierstrass form).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 Padé table, error identity | all `k, j ≤ 4`, exact rationals; sign `(−1)^k` at `(0,1)` | residual through order `k+j+1` is `0`; with `(−1)^k`: `z²` left over | holds; control fails as claimed | R01 (owner) |
| 1.1 uniqueness | `(2P, 2Q)`; `Q(0) = 0` | cross product has degree `≤ k+j`, vanishes to `k+j+1`; `Q(0)=0` forces `P = Q = 0` | holds | none |
| 1.2 bound `p ≤ 2k₁ + 2` | `(0,3)` Padé; `P = 0`; `R = 1` | `(0,3)`: `p = 3 > 2`, not acceptable; `P = 0` contradicts `Q(0) ≠ 0`; `R = 1`: `0 ≤ 2` | holds; distinct zeros suffice (dual fingers separated by unbounded sectors) | none |
| 1.3 Ehle | `(0,0)`, `(0,3)`, `(0,5)`, `(2,1)` | `(0,3)`: poles `1.596`, `0.702 ± …i`, `max |R(iy)| = √(9/8) = 1.0607` at `y = √2`; `(0,5)` pole real part `−0.2398` | agrees with `k ≤ j ≤ k+2` | none |
| 2.1 tableaux | Radau IA `s = 1, 2`; Lobatto IIIC `s = 2, 3`; IIIB `s = 2` | IA `s=2`: `(1/4, −1/4; 1/4, 5/12)`; IIIC `s=2`: `(1/2, −1/2; 1/2, 1/2)`; IIIB `s=2` is the midpoint rule | definitions give the classical tableaux | none |
| 2.2 `stabNum`, `stabDen` | trapezoid; `s = 0` | `1 + z/2`, `1 − z/2`; both `1` for `s = 0` | equal `(1,1)` and `(0,0)` Padé pairs | none |
| 2.3 six families | degree count per family; IIIB `s = 2` | numerator/denominator degree bounds `(s,s)`, `(s−1,s)`, `(s−1,s−1)`, `(s−2,s)` from vanishing rows/columns | uniqueness of 1.1 applies | C03 (route) |
| 3.1 algebraic ⇒ B-stable | Euler, midpoint, trapezoid | `M = (1)`, `(0)`, `diag(−1/4, 1/4)`; identity `‖Δz‖² = ‖Δy‖² + 2h∑bᵢ⟨Δkᵢ,ΔYᵢ⟩ − h²∑mᵢⱼ⟨Δkᵢ,Δkⱼ⟩` | holds | R02 (owner) |
| 3.2 B ⇒ AN, AN ⇒ A, local converse, TFAE | trapezoid `z = (−5, 0)`; `diag(1,−1)`, `b=(1,0)` | `K = (1+z₁/2)/(1−z₂/2) = −1.5`, `det = 1`; `M = diag(1,0)`, `det(1−zA)` zero at `−1` | hold; determinant hypothesis needed | R02, R03 |
| 3.3 positive weights | `diag(1,−1)`, `b = (1,0)` | `b₂ = 0`, `S = {2}` reducing; `m_jj = 0` forces `bᵢ aᵢⱼ = 0` | holds | none |
| 3.4 families | Radau IIA `s=2`; IIIC `s=2,3`; IIIA `s=2,3`; IIIB `s=2` | eigenvalues `{1/8,0}`; `{1/2,0}`, `{1/6,0,0}`; `±1/4`, `{±√3/36, 0}`; IIIB `K(0,−5) = −1.5` | agree with the Check | none |
| 4.1 Weierstrass form, invariance | `B = 1`; `B = 0`; `B = A = (1,0;0,0)`; `n = 0` | `q = 0`, class `0`; `N = 0`, class `1`; `det(λB+A) ≡ 0`; `r = deg det(λB + A)` | holds | none |
| 4.2 algebraic part | `N = (0,1;0,0)`; `ν = 0` | `w₂ = δ₂`, `w₁ = δ₁ − δ₂'`; telescoping leaves `(−N)^ν δ^(ν) = 0`; converse by descending powers of `N` | both directions hold | none |
| 4.3 differentiation index | nilpotent block, kernel of `M_ℓ`; `B = 1`; `n = 0` | first component of kernel ranges over `N^ℓ(ker N^{ℓ+1})`, zero iff `N^ℓ = 0`; rank condition automatic | index equals nilpotency class | N01 |
| 5.1 Runge–Kutta convergence | Gauss `s=1,2,3`; Radau IA `s=2,3`; `p = 0`; `a > b` | `r = 2, 2, 4`; `2, 3`; bounded errors for `p = 0`; vacuous for `a > b` | consistent with stated cases | none |
| 5.2 divergence | θ-method `θ = 1/4, 0.4` | `e_N = d(h)(R^N − e)/(R − e^h)`; errors `56.25`, `8.24·10⁵`, `7.15·10¹⁴`; `0.0663`, `830.6` | holds; `d(h) = −3h²/8 + …` | C04 |
| 5.3 multistep | explicit Euler; `k = 0` | `β_k = 0` excluded; `k = 0` contradicts order condition `q = 0` with `α_k ≠ 0` | holds as stated | none |
| 6.1 fractional powers and smoothing | `X = ℝ`, `S t = e^{−λt}`; `γ = 0`; integer `γ` | `λ^{−γ}`; `C ≥ M` suffices at `γ = 0`; `(Km/t)^m` for `γ = m` | holds | none |
| 6.2 convergence | diagonal `k²`, 10 and 10⁴ modes; constant `f` | `3.92·10⁻²`, `1.85·10⁻²`, `8.96·10⁻³`; `4.29·10⁻²`, `2.02·10⁻²`, `9.73·10⁻³`; zero error for `f' = 0` | agrees with the Check | none |
| 7.1 necessity of `M = 0`; Gauss `M = 0` | two-stage midpoint family; `b = 0, A = (1)`; `s = 0` | `M = (α₁−1/4, (α₂−α₁)/2; ·, 1/4−α₂)`; equal stage-weight rows; `Wᵀ M W = 0` from `C(s)`, `B(2s)` | holds; irreducibility needed | none |
| 7.2 determinant | `b = 0`; midpoint, `n = 2` | identity step; `R(z)R(−z) = 1`; `R(a)R(b)R(−a−b) = 1` forces `R ≡ 1` | holds with `∑b = 1` | R03 |
| 8.1 modified equation | Euler on `y' = y²`; `p = 0`; arbitrary field `𝕜` | `f₂ = −y³`, `f₃ = 3y⁴/2`; words with a zero letter vanish; `p = 0` would give `f = 0` | identity is formal, holds | none |
| 8.2 Cauchy estimates | `κ = 0`; contraction constant | `d₁ = (∑b) f`, `d_j = 0`; stage map Lipschitz `2κM|h|/R < 1` on `R/2`-balls | holds | none |
| 8.3, 8.4 constants | `κ = μ = 1`; `κ = 1/2` | `η = 5.177`; `γ = 31.37`; series converges since `2κMh/R ≤ 1/(4e)` | consistent | none |
| 8.5 modified Hamiltonian; energy estimate | `∑b ≠ 1`; one step of the estimate | `f₁ = (∑b) X_H` Hamiltonian; step stays within `R/56 < R/2`; drift `≤ Λ h γ M e^{−h₀/h}` per step | hold | C01 |
| 9.1 Lie–Trotter and Strang | pendulum from `(1, 0.3)` | LT `4.24·10⁻³`, `1.07·10⁻³`, `2.67·10⁻⁴`; Strang `4.83·10⁻⁵`, `6.25·10⁻⁶`, `7.95·10⁻⁷`; leapfrog `(1.0521338, 0.0435069)` | orders 2 and 3 | C02 |
| 9.2 symmetric BCH | nilpotent `A, B` in `2×2` | `D = (0, 1/12; −1/6, 0)`; residuals `3.44·10⁻⁷`, `1.07·10⁻⁸`, `3.36·10⁻¹⁰`; flipped sign `3.73·10⁻⁴`, … | ratio 32; sign of `D` pinned | none |

- Source locators checked against the text: 0 of the 15 sampled targets (no source readable; see below); every sampled statement was recomputed instead.
- Library declarations opened at the pin: the 27 pinned by `#check` elaborate; `TauCeti.SymplecticForm.hamiltonianVectorField` (`TauCeti/Geometry/Symplectic/Hamiltonian/Basic.lean:48`) read; no Butcher tableau, Padé table, Weierstrass form, fractional power or symmetric BCH formula found in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: OneStepMethodsForODEs §§1.1, 1.2, 2.1, 2.3, 5.1, 5.2 (with its Check), 6.1, 6.2, 6.3; RungeKuttaOrderTheoryAndBSeries §§2.1, 3.3, 4.1, 4.2, 5.1, 6.1, 6.5 at its open head; LinearMultistepMethods §§1.1, 1.2, 2.1, 2.2, 3.2, 5.2; ExponentialIntegrators §§1.1, 3.1, 3.2, 3.3; RepresentationTheory/LieGroups §3.3; LangevinAndHamiltonianMonteCarlo §2.1; QuantumOptimization §5.2. All exist and say what is cited.
- Dependency check: `depcheck: 41 roadmaps, 335 edges, 0 problem(s)`; the one supplier not on main is the new roadmap RungeKuttaOrderTheoryAndBSeries, named in the description.
- Elaboration: `Suggested.lean` elaborates; 46 `sorry` warnings, no other warning or error. One-tactic probe (`rfl`, `simp`, `infer_instance`) on all 46 sorried theorems: none closes.
- Elaborated signatures compared with the README for all 125 declarations: four definitions (`negFracPow`, `fracNorm`, `IsAnalyticBound`, `truncatedModifiedField`) do not carry `CompleteSpace`; every theorem that uses them does, so nothing changes.
- Description against the head: 78 definitions, 47 theorems, 46 `sorry`, pins `1b1ccf4` and `2fd255d`: all as stated.
- Overlap check: read NonlinearStabilityOfTimeSteppingSchemes, RungeKuttaOrderTheoryAndBSeries, ParabolicAndSpectralGalerkinMethods, GaussQuadratureErrorsAndExtrapolation, OneStepMethodsForODEs, LinearMultistepMethods, ExponentialIntegrators, and MatrixFunctionsAndMatrixEquations; algebraic stability and AN-stability are shared with NonlinearStabilityOfTimeSteppingSchemes (no single owner, R02), the explicit Padé approximants of `e^z` with MatrixFunctionsAndMatrixEquations (no single owner, R01); nothing else shared (HamiltonianSystems was searched for integrators, splittings and modified equations and has none).

Source independence: 0 passages compared with 0 sources (none of the four could be read legally); largest share HW, 51 of 81 locators; contents compared with HW only through the section numbers the README cites (Layers 1–5 use IV.3–4, IV.5 with IV.3, IV.12, VII.1, VI.1–2, not in the source's order and not one section per layer): its table of contents itself was not read.

Research link: Layers 1–3 state the order-star theorem of Wanner, Hairer and Nørsett (1978) and the algebraic stability theory of Burrage–Butcher and Crouzeix; Layer 6 is Hochbruck–Ostermann (2010), Theorem 2.14; Layer 8 is the backward error analysis of Benettin and Giorgilli as given in Hairer–Lubich–Wanner (2006). Rests on the README's attributions.

## Not verifiable

- Every locator into Hairer–Wanner (1996) and Hairer–Lubich–Wanner (2006): the DOIs resolve only to the publisher's paywalled pages.
- Every locator into Kunkel–Mehrmann (2024) and Hochbruck–Ostermann (2010): the publishers' landing pages are not open copies; no other copy was sought.
- The four corrections to the sources that the description announces (HLW Theorems IV.3.3 and IX.7.6, HW Theorems IV.12.11 and VI.2.1): the hypotheses added are needed for the statements as written here (computed), but what the sources print could not be read.

## Source issues

- none

## For the human reviewers

- **Not tested.** Hairer–Wanner II has the largest share of the locators (51 of 81) and neither its text nor its table of contents could be read: wording and arrangement were not compared with it, nor with the other three sources.
- **Licence.** The README (lines 868–884) names a prior formalization by the pull request's author, lean-NASC (Apache-2.0), covering 3.1, 4.1 and 9.2; whether declarations of `Suggested.lean` are adapted from it was not compared.
