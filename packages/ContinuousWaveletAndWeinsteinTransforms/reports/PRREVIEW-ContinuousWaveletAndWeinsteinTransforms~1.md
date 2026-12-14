# Review of ContinuousWaveletAndWeinsteinTransforms (pull request #6136 at 69726ba)

**Verdict:** needs changes

**Summary.** Changes are needed, for two proof routes only: the kernel bound in the uniqueness route of 3.3 is false for `ν > 1/2`, and the Haar route of 1.4 rests on a Mathlib lemma whose hypotheses its integrand does not meet. Every stated theorem, definition and Check that I recomputed is correct, and `Suggested.lean` elaborates with 30 `sorry` warnings and nothing else. There are two small corrections and one format note. None of the five cited books could be read legally, so every source locator and every correction of a source is unverified; that, and the prior formalization the README credits, are left to the human reviewers.

## R01 (P2) — The bound on the Volterra kernel in the uniqueness route of 3.3 is unbounded for `ν > 1/2`, and "`2|ν| < 1`" does not hold on the stated range `ν > −1/2`

An implementer following the route for, say, `ν = 2` gets no constant `c` with `m(t) ≤ c ∫₀^t m`, so Grönwall has nothing to act on. The proof route of 3.3 (line 402) says "`0 ≤ K(t, s) ≤ T^{2|ν|} s^{1−2|ν|}/(2|ν|)` for `ν ≠ 0`, which is bounded since `2|ν| < 1`". The theorem is stated for every `ν > −1/2`, so `2|ν| < 1` holds only for `|ν| < 1/2`. At `ν = 2` the majorant is `T⁴ s^{−3}/4`, unbounded as `s → 0` and not even integrable there, while the kernel itself is `K(t, s) = s(1 − (s/t)⁴)/4 ≤ s/4`.

The estimate is right for `−1/2 < ν < 0`, where `K(t, s) = s((t/s)^{2|ν|} − 1)/(2|ν|)`. For `ν > 0` the factor `1 − (s/t)^{2ν}` lies in `[0, 1]`, so `0 ≤ K(t, s) ≤ s/(2ν) ≤ T/(2ν)`. Splitting the sentence into these two cases makes the route true; the statement of the theorem and its Lean form need no change (uniqueness holds for all `ν > −1/2`: the second solution behaves like `t^{−2ν}` or `log t` at `0` and is excluded by `u(0) = 1`, `u'(0) = 0` and `C¹` at `0`).

## R02 (P2) — The Haar route of 1.4 applies `Frullani.integral_Ioi_eq` to the cosine, which has no limit at infinity, and to an integrand that is not integrable

The route (lines 213–215) reduces `C_ψ = 2 ∫₀^∞ sin⁴u/u³ du` by two integrations by parts to "Frullani's integral `∫₀^∞ (cos 2u − cos 4u)/u du = log 2` (Mathlib `Frullani.integral_Ioi_eq`)". At the pin that theorem (`Mathlib/Analysis/SpecialFunctions/FrullaniIntegral.lean`) assumes `Tendsto f atTop (𝓝 R)` and `IntegrableOn (fun x ↦ x⁻¹ • (f (a * x) - f (b * x))) (Ioi 0)`. For `f = cos` neither holds: `cos` has no limit at infinity and `|cos 2u − cos 4u|/u` is not integrable on `(1, ∞)`. The displayed integral converges only as an improper integral, and under the README's own convention (a Bochner integral is `0` where the integrand is not integrable) it is not `log 2`. So the one library input the route names does not supply the step.

One integration by parts is enough and stays inside the lemma. Since `(sin⁴u)' = sin 2u − (1/2) sin 4u` and the boundary term `sin⁴u/(2u²)` vanishes at both ends, `∫₀^∞ sin⁴u/u³ du = ∫₀^∞ (g(2u) − g(4u))/u du` with `g(x) = sin x/x`. Here `g → 1` at `0⁺`, `g → 0` at infinity, and the integrand is `O(u)` near `0` and `O(u^{−2})` at infinity, so `Frullani.integral_Ioi_eq` with `a = 2`, `b = 4` gives `log(4/2) · (1 − 0) = log 2`. The value `C_ψ = 2 log 2` and the statement of `waveletAdmissibility_haar` are correct.

## C01 — The isometry as a map, the reproducing kernel and both weak inversion formulas divide by an admissibility constant that the definitions allow to be `0`

In 1.1 "`ψ` is a wavelet when `C_ψ < ∞`", which admits `ψ = 0` with `C_ψ = 0`. Then "`C_ψ^{−1/2} W_ψ` is a linear isometry" (1.3, line 160), the kernel `K = C_ψ⁻¹ ⟨ψ_{a,b}, ψ_{a',b'}⟩` and the weak inversion `f = C_ψ⁻¹ ∫∫ …` (line 169) have no meaning, and the last is false with Lean's `0⁻¹ = 0` for any `f ≠ 0`. The same holds for `C_{ν,ψ}⁻¹` in the weak inversion of 2.3 (line 324). Adding "`ψ ≠ 0`" (equivalently `0 < C_ψ`) to these prose bullets, or to the definition of a wavelet, settles it. The Lean statements are unaffected: the isometry reads `0 = 0` at `ψ = 0`, and the range theorem then says `F = 0` almost everywhere on both sides.

## C02 — The module docstring calls the agreement of 2.1 a one-step corollary, but it is the density argument that 2.2 and 2.3 rest on, and its Parseval identity can be stated

The docstring of `Suggested.lean` (lines 42–49) lists the agreement of the normalized Hankel transform with the unitary one on `L¹ ∩ L²(dm_ν)` among the prose headlines that are "a one-step corollary of a stated theorem or of a supplier". The README's own route for it is an approximation in two norms with a uniform bound, and the transform form (2.2) and the isometry (2.3) both invoke "Parseval (2.1)". The comparison with `H_ν` cannot be written at the pins, since the unitary Hankel transform is a target of SpecialFunctionsMotionGroupsBessel and not a declaration; its consequence `∫ f̃ conj(g̃) dm_ν = ∫ f conj(g) dm_ν` for `f, g ∈ L¹ ∩ L²(dm_ν)` uses only `hankelTransformNormalized` and `hankelMeasure`. Either state that identity, or say in the docstring that 2.1 is a supporting step whose comparison with `H_ν` is not statable at the pins and why.

## N01 — The needs line of 4.4 names "Mathlib Fourier inversion" without a declaration

Every other Mathlib input is named. The declaration is `MeasureTheory.Integrable.fourierInv_fourier_eq` (`Mathlib/Analysis/Fourier/Inversion.lean`); it would also belong in the list "From Mathlib".

## Verified sound

Cross-roadmap citations of the sections (all sections are new):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.1 | SpecialFunctionsMotionGroupsBessel §5.2 | yes, on main | yes | `H_ν` unitary involution of `L²(r dr)` for `ν > −1`; inversion and Plancherel on smooth compactly supported functions |
| 2.1 | SpecialFunctionsBessel §6.5 | yes, on main | yes | DLMF 10.14.4 for `ν ≥ −1/2`, real `x`; gives `|𝔧_ν| ≤ 1` |
| 2.1 | FourierCosineSineAndHankelTransforms §5.1 | yes, at its open head | yes | five definitions identical to the copies; bridge `f̃(k) = k^{−ν} H_ν(r^ν f)(k)` stated |
| 2.2 | FourierCosineSineAndHankelTransforms §§5.1–5.2 | yes, at its open head | yes | product formula for `x, y > 0`, real `t`; normalization, symmetry, positivity in prose |
| Layer 3 opening | SpecialFunctionsBessel §2.3 | yes, on main | yes | the `₀F₁` forms DLMF 10.16.9 |
| 3.1 | SpecialFunctionsBessel §5.1 | yes, on main | yes | Poisson's integral DLMF 10.9.4 with its conditions |
| 3.2 | SpecialFunctionsBessel §6.5 | yes, on main | yes | used for `k = 0` on the real axis only |
| 4.1 | FourierCosineSineAndHankelTransforms §5.1 | yes, at its open head | yes | `𝔧_α`, `dm_α` |
| 4.3 | SpecialFunctionsBessel §11.2 | yes, on main | yes | DLMF 10.22.51 listed there |
| 4.4 | FourierCosineSineAndHankelTransforms §§2.2, 5.1 | yes, at its open head | yes | §2.2: `ν ≥ −1/2`, `r^{1/2} f` integrable, local bounded variation; covers `r^α φ(x', r)` for `φ ∈ 𝒮_*` |
| 4.5 | FourierCosineSineAndHankelTransforms §§5.1–5.3 | yes, at its open head | yes | convolution theorem on `L¹(dm_ν)`, Young for `1/p + 1/q = 1/r + 1` |

Adversarial pass:

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 `C_ψ`, mean zero, sufficient condition, convolution | Haar; Mexican hat; Morlet `ω₀ = 5`; `φ = 0` with `C_ψ = ∞` | `2 log 2 = 1.386294`; `2π`; `∫ψ = 9.3413e−6`; `0·∞ = 0` both sides | true | none |
| 1.1 normalization invariance | angular `ψ̂` of both textbooks | `∫|ψ̂|²/|ω| dω = 2π` for the Mexican hat in all three conventions | true | none |
| 1.2 family, `𝓕ψ_{a,b}`, bound, covariance | `a = 0.8`, `a = −1.7`, `a = 0`; `s > 0` dilation | closed form `0.628232`, `0.878361`; `ψ_{0,b} = 0`; `|a/s|^{−1/2} = s^{1/2}|a|^{−1/2}` | true | none |
| 1.2 Mexican hat `𝓕ψ(0.37)` | rescaled and unrescaled | `0.90836`; `0.32045` | Check true | none |
| 1.3 isometry `integral_waveletTransform_mul_conj` | Gaussian `f`, Mexican hat | `∫|W|²db = (3/2)π^{3/2}|a|⁵(1+a²)^{−5/2}`; total `2π^{3/2}`; `∫₀^∞ a³(1+a²)^{−5/2} = 2/3` | true | none |
| 1.3 positive scales | same pair; `𝓕f` on `ξ > 0` | `π^{3/2} = (C_ψ/2)‖f‖²`; one-sided constant without symmetry | true, hypothesis needed | none |
| 1.3 range, kernel | `ψ = 0`; diagonal | both sides `F = 0` a.e.; `3/(8√π) = 0.211571` | true | C01 for the prose at `C_ψ = 0` |
| 1.4 Haar | `ξ = 0.3`; route | `0.437373`; `(sin⁴)'' = 2cos 2u − 2cos 4u`, not integrable against `1/u` | statement true, route not | R02 |
| 1.4 Mexican hat, Morlet | moments; corrected Morlet | `∫t²ψ = −2√(2π)`; `‖ψ‖² = 3√π/4`; mean `0` | true | none |
| 2.1 agreement, `U` | `ν = 0.3`, `f = e^{−r²/2}` | `f̃(1.1) = 0.54607`; norm `2^{−1.3} = 0.40613`; `U⁻¹H_νU f = k^{−ν}H_ν(r^ν f)` | true | C02 |
| 2.2 dilation, transform form | `ν = 0.3, 1/2`; `a = 0.7`, `b = 0.9`; `b = 0` | `‖ψ‖² = 1.214317`; `0.277244`; transform form `0.1982101`; limit `0.320235`; kernel `0` at `b = 0` | true | none |
| 2.2 `C_{ν,ψ}` | Bessel Mexican hat; wrong weight | `1/2`; `0.452523` | true | none |
| 2.3 isometry | `ν = 1/2`; weight `a^{−2}` | step `0.0270409`; total `0.1767767 = 2^{−5/2}`; wrong weight `0.7071068` | true | C01 for weak inversion |
| 3.1 Poisson | `ν = 0.3`, `z = 1.7 + 0.4i`; `z = 0` | both `0.5321062 − 0.1909791i`; `1 = 1` | true | none |
| 3.2 bounds, iff | `x = 2.5`, `ζ = 0.8 + 0.6i`; `ζ = 0`; `2i` | `0.970474`; `3.492926 ≤ 28.0106`; `𝔧(0) = 1`; `1.954366 > 1` | true | none |
| 3.3 equation, uniqueness | `ν = 0.3`; `ν = 2`; `−1/2 < ν < 0`; `ν = 0` | residual `0`; wrong coefficient `0.576649`; majorant `T⁴s^{−3}/4` vs `K ≤ s/4` | statements true, route bound false for `ν > 1/2` | R01 |
| 4.1 measure, kernel, operator, `𝒮_*` | `d = 1, 2`, `α = 0.3`; `x_d e^{−|x|²}` | `0.2871746`; `0.4061262`; `A_α = 0.361061`; `0.899890 − 0.182417i`; `−1.744771`; odd tail constant `→ −1.294` | true | none |
| 4.2 bound, multiplication, Riemann–Lebesgue | Gaussians `t = 0.7`, `s = 0.4` | `0.334561 ≤ 0.545720`; `2.12^{−1.8} = 0.258580`; even in `ξ_d` | true | none |
| 4.3 Gaussian, operational rules | `d = 2`; exponent `α + d/2`; `k = 2`, `α ≤ 1/2` on an odd profile | `0.334561`; `0.395858`; `−0.458349`; boundary term `−c ≠ 0` at `α = 1/2` | true | none |
| 4.4 inversion, `𝒮_*`, Plancherel | `t = 1/2` Gaussian; `Λ` for `conj Λ` | self-dual; `0.2871746`; `0.105399` vs `0.778801` | true | none |
| 4.5 translation, convolution, Young | `α = 0.3`; `x_d ≤ 0`; `r = ∞` | product `0.3826186` both forms; `0.2755628`; `1.669009 − 0.338325i`; `0.2126312`; `0.4061262`; kernel `0` | true | none |

- Downstream use: wavelet isometry `∫∫ W_ψf conj(W_ψg) db da/a² = C_ψ⟨f,g⟩` (1.3; taken from the Summary, the README names no consumer), 5 clauses: `ψ ∈ L²` → Mathlib `MemLp`; `C_ψ` → 1.1 `waveletAdmissibility`; `W_ψ` → 1.2; measure `a^{−2} da db` → Lebesgue with the factor; `⟨f,g⟩` → Bochner integral. In Lean.
- Downstream use: Bessel wavelet isometry (2.3), 6 clauses: `ν > −1/2` → hypothesis; `dm_ν`, `#`, `f̃` → copies of FourierCosineSineAndHankelTransforms §5.1; `D_a`, `B_ψ`, `C_{ν,ψ}` → 2.2; Parseval on `L¹ ∩ L²(dm_ν)` → 2.1 (prose only, C02); weight `a^{−2ν−3}` → statement; `f, g ∈ L²(dm_ν)` → iterated Bochner integral, defined since `τ_b|D_aψ| ∈ L²`. In Lean.
- Downstream use: Weinstein Plancherel, `𝓕_α` extends to a unitary of `L²_α` (4.4), 5 clauses: `E`, `α > −1/2` → Conventions; `μ_α` → 4.1; `Λ_α`, `𝓕_α` → 4.1, 4.2; `𝒮_*` dense → 4.1; agreement on `𝒮_*` → statement. In Lean.
- Source locators checked against the text: 0 of about 66 (no text readable).
- Library declarations opened at the pins: `Frullani.integral_Ioi_eq` (`Mathlib/Analysis/SpecialFunctions/FrullaniIntegral.lean`), `Real.fourier_mul_convolution_eq` (`Mathlib/Analysis/Fourier/Convolution.lean`), `MeasureTheory.Integrable.fourierInv_fourier_eq`; the nine Tau Ceti modules the README cites exist at `f98bd9c`; `besselZonal_ode` in `TauCeti/Analysis/SpecialFunctions/Bessel/Zonal/Basic.lean` is the integer case `ν = n/2 − 1` only. No wavelet, Hankel-transform or Weinstein declaration at either pin.
- Cross-roadmap citations resolved: 11 supplier citations (table above) and 7 neighbour citations in Scope (DufloMoore §2.1, SpecialFunctionsGroupModels §§0.2, 2.4, TimeFrequencyAnalysis, SplinesAndMultiresolution Layers 5–6, RealVariableHarmonicAnalysis §7.3, HilbertTransformAndLittlewoodPaleyTheory), all found.
- Dependency check: `depcheck: 28 roadmaps, 116 edges, 0 problem(s)`; no UPWARD or CYCLE line. The one supplier not on main, FourierCosineSineAndHankelTransforms, is an open pull request adding a new roadmap and is named in the description.
- Elaboration: `lake env lean` on `Suggested.lean` gives 30 `sorry` warnings and no other message. Elaborated types compared with the README statements: four definitions (`weinsteinKernel`, `weinsteinSchwartz`, `weinsteinOperator`, `weinsteinTranslation`) omit instance binders their types do not use; no hypothesis of a statement is lost. No sorry'd data, no `set_option`.
- Padding: no theorem restates a definition or closes from one library lemma, decided by reading; the two short ones (`continuous_weinsteinTransform`, `integral_weinsteinTransform_mul`) need dominated convergence and Fubini with `|Λ_α| ≤ 1`.
- Description against the head: 30 theorems, 17 prose headlines, 13 owned definitions and 5 copies all recounted and correct; supplier lists agree with the README.

Overlap check: read FourierCosineSineAndHankelTransforms, FourierTransformPositivityInversionAndClassicalPairs, KontorovichLebedevTransform, SpecialFunctionsMotionGroupsBessel; `𝔧_ν`, `dm_ν`, `D_ν`, the normalized Hankel transform and the Hankel convolution are owned by FourierCosineSineAndHankelTransforms §5.1 and copied here under this roadmap's namespace with that ownership stated; `H_ν` on `L²(r dr)` is owned by SpecialFunctionsMotionGroupsBessel §5.2; nothing else shared.

Source independence: 0 passages compared with 0 sources (none of the five could be read); largest share Upadhyay–Sartaj, about 28 of 66 citations; contents not compared with Upadhyay–Sartaj: its table of contents could not be read.

Research link: the README's Scope places the isometry 1.3 as the affine-group case of the Duflo–Moore orthogonality relations (DufloMoore §2.1), and its Downstream consumers name Weinstein uncertainty principles and pseudo-differential operators (Upadhyay–Sartaj 2026) and Bessel wavelet frames (Upadhyay–Maurya 2025). Rests on the README alone.

## Not verifiable

- Debnath–Shah, *Lecture Notes on Wavelet Transforms* (all locators of Layer 1): the sources service records the Springer DOI as paywalled; not in the cache.
- Debnath–Bhatta, *Integral Transforms and Their Applications*, 3rd ed. (Layer 1): the publisher's page is on a host in no licence class; no legal copy found.
- Sheng in Poularikas, *The Transforms and Applications Handbook* (1.3, 1.4), including the README's statement that (10.14) lacks the factor `1/2` and a symmetry condition: no legal copy found.
- Upadhyay–Maurya, *The Bessel Wavelet Transform* (Layer 2), including the README's correction of Theorem 2.3, (2.12): no legal copy found.
- Upadhyay–Sartaj, *Pseudo-Differential Operators and the Weinstein Transform* (Layers 3 and 4), including the README's corrections of Definition 4.1 and of (4.34): no legal copy found.
- The decay Checks of 4.1 at `ξ_d = 20, 40` were checked only against the leading asymptotic constant `−1.294`, not recomputed to the printed digits.

Automatic checks set aside as false positives: the report of a section header in `Suggested.lean` with no declaration under it; the header introduces the block of `#check` lines that pin the Mathlib declarations the README names, which is the allowed use of `#check`.

## Source issues

- none

## For the human reviewers

- **Not tested.** Upadhyay–Sartaj carries the largest share of the locators (about 28 of 66) and could not be read, nor could the other four books: wording and arrangement were compared with no source.
- **Scope.** Layers 2–4 rest on two monographs dated 2025 and 2026 (Upadhyay–Maurya, Upadhyay–Sartaj) that the sources service did not find; the README lists no journal article for the Bessel wavelet or Weinstein transform.
- **Licence.** The README's "Prior formalization" section says the project lean-SFIT (Apache 2.0, commit `33d8c89`) proves many of these targets and that its definitions differ in form; `Suggested.lean` was not compared with that repository.
- **Scope.** The README corrects its sources in five places (1.3, 2.3, 4.1, 4.5 twice); the mathematics of each corrected statement was recomputed and holds, but what the sources print was not seen.
