# Review of TurningPointsAndUniformAiryExpansions (pull request #3471 at 40cef5a)

**Verdict:** needs changes

**Summary.** Changes are needed on one point of the mathematics: the route of the connection formulas (Layer 6) and the supplier contracts apply Tau Ceti's Liouville–Green theorems on both sides of the turning point, but those theorems require `f > 0`, which fails on the oscillatory side, so the step at the left end has no provider as cited; two sentences repair it, and no stated result changes. Everything else was recomputed and holds, including the move from local copies of `Ai`, `Bi` to Tau Ceti's declarations at the new pin. There is no small correction and one format note. Olver's, Wong's and Hall's books still could not be read legally; their locators and the comparison with Olver's contents remain with the human reviewers.

## R01 (P2) — The Liouville–Green theorems cited for Layer 6 require `f > 0`, which fails to the left of the turning point, so the oscillatory end of 6.1–6.2 has no provider as cited.

An implementer of 6.1 who follows the route reaches the left end, where the solution must be shown to be `2 (1 + α) |f|^{−1/4} sin(… + π/4 + δ) + o(|f|^{−1/4})` with constant `α`, `δ`, and finds that none of the four cited declarations can be applied there. The supplier contracts say (*From other roadmaps*, lines 906–909): "`f` positive and `C²` and `g` continuous on the Liouville–Green intervals, which in Layer 6 are the intervals on either side of the turning point". On `(a, x₀)` one has `f = (x − x₀) p < 0`. At the pin, `TauCeti.exists_liouvilleGreen_left`, `TauCeti.exists_liouvilleGreen_right` (`TauCeti/Analysis/ODE/Liouville/Interval.lean`), `TauCeti.exists_liouvilleGreen_isEquivalent_atTop` and `TauCeti.eqOn_of_isEquivalent_liouvilleGreen_atTop` (`Recessive.lean`) each carry the hypothesis `∀ x ∈ I, 0 < f x`, and AsymptoticExpansions §11.1 is likewise stated for `f` positive. The Liouville–Green theorem for negative `f` (oscillatory solutions) is in neither the pinned Tau Ceti nor any roadmap on main or open. So the proof route of 6.1–6.2 (lines 578–586), "compare with the Liouville–Green forms at the ends", and the *Needs* line (596–599) name no input that gives the limits of the amplitude and phase at the left end.

No new target is needed: the step follows from inputs the layer already has. The smallest change is (i) in the contracts, restrict the sentence to the interval `(x₀, b)` to the right of the turning point, where the four declarations are used (uniqueness of the recessive solution in 6.1, the dominant form in 6.2); (ii) in the route, say how the left end is handled. For a solution `W` of `d²W/dζ² = (ζ + ψ) W` put `p = π 𝒲{W, Bi}` and `q = π 𝒲{Ai, W}`, so that `W = p Ai + q Bi` and `W′ = p Ai′ + q Bi′`; then `p′ = −π ψ W Bi` and `q′ = π ψ W Ai`, and with `|W| ≤ (1 + σ) M` from 3.2 and `π |ζ|^{1/2} M² ≤ λ` from 1.3, `|p′|, |q′| ≤ (1 + σ) λ |ψ| |ζ|^{−1/2}`, which is integrable at the left end because the variation of `H` is finite. Hence `p`, `q` have limits there, `W = p_∞ Ai + q_∞ Bi + o(M)`, and the oscillatory forms of SpecialFunctionsAiry §3.4 give 6.1, with `(p_∞ − 1)² + q_∞² ≤ σ²` from the bound on `ε₂`. Add the Airy Wronskian (`Real.wronskian_airyAi_airyBi`) to the *Needs* line of 6.1–6.3.

## N01 — *Scope and ownership* opens "every target below"; the targets now stand above that section.

## Questions for the author

- In 1.3 the README says Olver gives the suprema `μ₁ = μ₂ = 1`, approached at `−∞`. On `[−24, 10]` I get `0.999955` and `0.999965`, consistent with that. Does Olver state the value `1` or only a bound? I could not read p. 397.

## Previous findings

The previous review (of `304c654`) had no finding, no small correction and no format note, so there is nothing to mark repaired. Its accepted statements were all re-read at this head: the 24 theorem statements of `Suggested.lean` are unchanged (the diff renames the two Volterra headlines to `exists_weightedVolterra_solution`, `exists_weightedVolterra_solution_of_eq`, and replaces the local copies of `Ai`, `Bi` and their real restrictions by Tau Ceti's).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `airyCrossing_spec`, `airyWeight_spec` | 70-digit Maclaurin series; bisection of `Ai − Bi`; `E` at `0, 1, 2, 5`, formula at `−1` | `c = −0.366046328081`, `Ai(c) = 0.446483769668`; signs `+2.6·10⁻⁶`, `−4.5·10⁻⁶` at the bracket; next root `−2.823328715756`; `E`: `1.316074013, 2.987398, 9.717818, 2464.0018`; `0.440663` | hold | none |
| 1.2 modulus functions (sampled) | `M`, `N` at `0, 1, 2, 5`; unweighted at `2`; `x = ±15` | `M`: `0.660781664, 0.571586, 0.479965, 0.377540`; `N`: `0.481717190, 0.568736, 0.666513, 0.843331`; `3.298280`, `4.101026`; ratios to leading terms `1.00002, 0.99999, 0.99998, 1.00003`, `E`: `1.0018` | hold | none |
| 1.2 envelopes | `x = 1`; `a₁`, `b₁` | `M/E = √2 Ai(1) = 0.191332370`; `E M = √2 Bi(1) = 1.707554824`; `M(a₁) = 0.453943202`; `M(b₁) = |Ai(b₁)| = 0.528790955` | agree with DLMF 2.8.20–2.8.21 | none |
| 1.3 `airyEnvConstant_spec` (sampled) | ternary search; grid `[−24, 10]`, step `0.02` | `λ = 1.039522542988` at `x = 1.321915093`; `sup μ₁ = 0.999955`, `sup μ₂ = 0.999965`; `λ/√2 = 0.735053`; `π M(0)² = 1.371721`; `π√|x| M²` at `−1, −5, −20`: `0.935067, 0.998783, 0.999980` | holds | none |
| 1.4 `airyEnv_strictMonoOn` (sampled) | five functions on 400 points of `[−20, c]`; one-sided derivatives of `M` at `c` | no violation; both equal `Ai(c)(Ai′ + Bi′)(c)/M(c)`, so `deriv M` exists at `c` | holds numerically | none |
| 2.1 `langerZeta_spec` (sampled) | `f = x`, `2x`, `x + x²` (closed form of the integral) | `ζ = x`; `(√2)^{2/3} = 1.259921050 = 2^{1/3}`; `ζ′(0) = 1.00000000002`, `ζ″(0) = 0.39999999997` | holds | none |
| 2.2 `langerZeta_eq_mul` (sampled) | `h = ((3/2) ∫₀¹ s^{1/2} p^{1/2}(x₀ + (x − x₀)s) ds)^{2/3}`; `ζ′ = (p/h)^{1/2}` | `h` is `C²` and positive since `p^{1/2}` is; `ζ′` is `C²`, so `ζ` is `C³` | holds | none |
| 2.3 `langerPsi_spec` | `f = x + x²` at `10⁻³, 10⁻⁵, 10⁻⁸`; both formulas at `x = 0.3` | `−0.2563977, −0.2571354, −0.2571428` (limit `−9/35`); dropped term `−312375.3`; both formulas `−0.12026996190879276270111` | holds | none |
| 2.4 transformed equation (sampled) | DLMF 2.8.6, 2.8.14; AsymptoticExpansions §11.3 | 2.8.6: `ż² f = ξ`, Case II; 2.8.14: `W″ = (u²ξ + ψ) W`; `ż^{−1/2} = (dζ/dx)^{1/2}` | agrees | none |
| 3.1 both Volterra statements | `K = ξ − v` on `(0, 1)`; difference quotient of `∫_a^ξ K F` with `F ∈ L¹`; `v = ξ` in the kernel bound | `h = cosh ξ − 1 ≤ e^ξ − 1`, `h′ = sinh ξ ≤ e^ξ − 1`; boundary term `≤ sup|K₁| δ ∫_ξ^{ξ+δ} Q|F| = o(δ)`; `0 ≤ P₀(v) Q(v)` forces `Q ≥ 0` | true as stated | none |
| 3.2 `exists_airyAi_approx`, `exists_airyBi_approx` | constants of the route; `f = x`, `g = e^{−x²}`, RK4 backwards from `x = 4.5` | `Q|J| ≤ μ₂/u`, `P₀ Q ≤ λ/u`, Wronskian in `ζ` is `u^{2/3}/π`; ratios `0.3055`, `0.4784` at `u = 6`; `0.1993`, `0.5317` at `u = 2` | hold; Check holds | none |
| 3.3 uniformity (sampled) | `σ(v) = (e^{λv} − 1)/λ`, `v = V/u`, `u ≥ 1` | `σ(v) ≤ v e^{λv} ≤ (V/u) e^{λV}` | holds | none |
| 4.1 `zeros_of_airyAi_approx` | `|sin θ| ≤ σ < 1/2`; `θ(c) = π/4`, `θ(b_n) = (n − ½)π`; interlacing | zero needs `|θ − nπ| < π/6`, `n ≥ 1`; `|t − a_n| ≤ πM(b_n)² · (π/2)σ`; `b₂ = −3.271093303 < a₁ = −2.338107410 < b₁ = −1.173713223` | three clauses hold | none |
| 4.2 `zeros_of_airyBi_approx` (sampled) | `x ≥ c`: `E M = √2 Bi`; `x < c`: `|cos θ| < 1/2`; `n = 1`, `a₀ = c` | `|ε₁| ≤ √2 Bi σ < Bi/√2`, no zero; `θ ∈ (π/3, 2π/3) ⊂ (π/4, π)`; `cos θ(c) = 0.7071 > ½` | holds | none |
| 4.3 asymptotics of zeros (sampled) | 4.1–4.2 with `σ(V/u) = O(u⁻¹)` | `u^{2/3}ζ − a_n = M(b_n)² O(u⁻¹)`, so `ζ = u^{−2/3} a_n + M(b_n)² O(u^{−5/3})` | holds | none |
| 5.1 `contDiffOn_turningPointAverage` (sampled) | `h = 1`; `h = v` at `±2` | `2`; `4/3`, `−4/3`; `I(ζ) = ∫₀¹ h(ζs) s^{−1/2} ds` on both sides | holds | none |
| 5.2 both expansions (sampled) | `ψ = κ`; Taylor of `Ai(u^{2/3}ζ + κu^{−4/3})`; `n = 0` against 3.2 | `B₀ = κ`, `A₁ = κ²ζ/2`, `B₁ = κ³ζ/6`, `A₂ = κ⁴ζ²/24 + κ³/6`; `(|ζ|^{1/2}B₀)′ = ½ψ|ζ|^{−1/2}`; `n = 0` bound `(V/u) e^{λV/u} ≥ σ(V/u)` | hold; agree with DLMF 2.8.17–2.8.18 | none |
| 5.3 envelope form (sampled) | 5.2 at `n − 1`; DLMF 2.8.22–2.8.23 and the validity sentence | `u^{−2(n−1)−1} = u^{1−2n}`; DLMF sums to `n − 1` and `n − 2`, variations of `B₀`, `B_{n−1}` | matches | none |
| 6.1 `gansJeffreys_recessive` | `f = x`, `g = 0`; `(1 + α)e^{iδ} = 1 + η`, `|η| ≤ σ ≤ 1`; left end by variation of constants | `w = 2√π Ai`, `α = δ = 0`; `|δ| ≤ arcsin σ ≤ πσ/2`; `p′ = −πψWBi`, `|p′| ≤ (1 + σ)λ|ψ||ζ|^{−1/2}` | statement holds; cited route input fails at the left end | R01 |
| 6.2 `gansJeffreys_oscillatory` | `v = −√π Bi`; `x ≥ c`: `|ε₁| ≤ √2 Bi σ` | `−√π Bi(−x) ∼ x^{−1/4} sin(ξ − π/4)`; `η = 0`; `|η| ≤ √2 σ`; right end has `f > 0` | holds | R01 (left end only) |
| 6.3 large-parameter form (sampled) | `f ↦ u² f` | `ζ ↦ u^{2/3}ζ`, `ψ ↦ u^{−4/3}ψ`, density `u^{−4/3 − 1/3 + 2/3} = u⁻¹` | `𝒱(H)/u`, holds | none |
| 7.1 `bohrSommerfeld_of_boundState` (sampled) | `V = x²`; `V = |x|`; `V = x⁴`, window `[1, 2]`, Numerov shooting; tail density | `S = πE/2`, exact at `E_n = ε(2n + 1)`; `S(2) = 3.77124`; `max` ratio `0.128, 0.145, 0.148` at `ε = 0.1, 0.05, 0.025` (3, 8, 15 levels); without `½`: `1.56–1.57 ε`; `∫ζ^{−5/2}dζ` converges | holds; Checks hold | none |
| 8.1 `exists_unique_bleistein_division` (sampled) | `φ = 1`, `t²`, `1/(t + 3)`; `ζ = 0` | `(1, 0, 0)`; `(ζ, 0, 1)`; `a = 3/(9 − ζ)`, `b = −1/(9 − ζ)`, `ψ = 1/((9 − ζ)(t + 3))`; at `ζ = 0`, `a = φ(0)`, `b = φ′(0)` | holds | none |
| 8.2 `airyRayIntegral_eq_bleistein` | `J(1)`, `J(t)`, `J((t² − ζ)ψ)`; `x = 1`, `φ = 1` against `TauCeti.airyAi_eq_ray_integral` | `2πi x^{−1/3} Ai`; `−2πi x^{−2/3} Ai′`; `−x⁻¹ J(ψ′)`; definition at `x = 1` is `2πi Ai(ζ)` term for term | identity holds | none |
| 8.3 `airyRayIntegral_uniform_expansion` | `φ = 1/(t + 3)`, `ζ = 0`, `x = 1`, `n = 1` to leading order; roots `±i√|ζ|` for `ζ < 0` | `|J(φ₁)| ≈ 2π(a₁ Ai(0) − b₁ Ai′(0)) = 0.0142`, ratio `0.023`; roots inside the disc when `ζ₀ < R²` | consistent with the Check's range | none |
| 8.4 coalescing saddles | `s = −w`; DLMF 2.4.18–2.4.21; `TauCeti.exists_cubic_normal_form` | `−x p = x(s³/3 − ζ s) − xη`; 2.4.21 is a substitution; the declaration gives `p = w³/3 − ζ w + η` near `(α₀, t₀)` only | holds under the stated hypotheses | none |
| Supplier contracts, Tau Ceti | 21 declarations opened at `f98bd9c` | all exist with the stated content; all Liouville–Green ones carry `0 < f x`; `θ(0) = π/6`, `θ′ = −1/(πM²)`; ray integral as in Layer 8 | true except the Layer 6 sentence | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | SpecialFunctionsAiry Conventions, §1.1, §5.2 | yes, on main | yes | `negativeZero` formula identical to the local copy |
| Conventions | AsymptoticExpansions Conventions | yes | yes | uniform statements as explicit inequalities |
| 1.1 | SpecialFunctionsAiry §5.2 | yes | yes | `a₁` is the first negative zero; interlacing |
| 1.2 | SpecialFunctionsAiry §§3.2–3.4, 4.4 | yes | yes | §4.4 gives `M e^{iθ} = 2e^{πi/6} Ai(x e^{2πi/3})`, with §3.2 the behaviour of `M` at `−∞` |
| 1.3 | SpecialFunctionsAiry §3.5 | yes | yes | error bounds on both half-lines |
| 1.4 | SpecialFunctionsAiry §§4.3, 4.4 | yes | yes | `M″ = xM + 1/(π²M³)`, `w‴ − 4xw′ − 2w = 0` in §4.3 |
| 2.4 | AsymptoticExpansions §11.3 | yes | yes | `W = ż^{−1/2} w`, `C³` change of variable |
| 3.1 | AsymptoticExpansions §10.1 | yes | yes, as the scheme extended | §10.1 assumes continuous `J`, `ψ`; sharp bound for constant `P` only |
| 4.1–4.2 | SpecialFunctionsAiry §§4.2, 5.2 | yes | yes | `θ(a_k) = kπ`, `θ(b_k) = (k − ½)π` |
| 6.1–6.3 | SpecialFunctionsAiry §§3.2–3.4 | yes | yes | oscillatory forms 9.7.9, 9.7.11 in §3.4 |
| 7.1 | SpecialFunctionsAiry §§3.4–3.5 | yes | yes | bounds for `p`, `q`, `p̃`, `q̃` on the negative axis in §3.5 |
| Layer 8, 8.3 | SpecialFunctionsAiry §2.1, §§3.2–3.4 | yes | yes | same rays as `TauCeti.airyAi_eq_ray_integral` |
| 8.4 | AsymptoticExpansions §7.3 | yes | yes | the README takes the normal form from Tau Ceti and says so |
| Scope, contracts | AsymptoticExpansions §§7.1–7.2, 11.1–11.4 | yes | yes, except §§11.1–11.2 on the left interval | R01 |

- Downstream use: Olver's first approximation (3.2, from the Summary and the consumers' list), 8 clauses: interval → Conventions; `f = (x − x₀)p` → Layer 2 hypothesis; `ζ` → 2.1 `langerZeta`; `Ai`, `Bi` → `Real.airyAi`, `Real.airyBi`; `env Ai`, `N/E` → 1.2; `λ` → 1.3; variation of `H` → 2.3 `langerErrorDensity`; the equation → `iteratedDeriv 2`. All in `Suggested.lean`.
- Downstream use: Bohr–Sommerfeld rule (7.1), 5 clauses: well and turning points → Layer 7 hypotheses; confinement and tail → hypotheses; `S(E)` → `semiclassicalAction`; bound state → written-out equation and limits; uniform `C`, `ε₀` → quantifier order `∃ C ε₀, ∀ ε, ∀ E`. Stated in Lean.
- Downstream use: uniform Airy expansion for coalescing saddles (8.3), 5 clauses: contour integral → `airyRayIntegral`; domain → `airyValleyDomain`; `a_m`, `b_m`, `φ_m` → 8.1–8.2 hypotheses; `Ai` → `TauCeti.airyAi`; uniformity → `∃ ζ₀, ∀ n, ∃ C`. Stated in Lean.
- Source locators checked against the text: 21 DLMF equation numbers (2.4.17–2.4.21; 2.8.3–2.8.6, 2.8.14–2.8.23 and the validity sentence after 2.8.18), DLMF §2.8 text lines 243–271 and 546–890, DLMF §2.4 text lines 759–946; all agree.
- Library declarations opened at the pin (Tau Ceti `f98bd9c`): `TauCeti.airyAi`, `airyBi` (`Airy/Basic.lean:37, 42`); `Real.wronskian_airyAi_airyBi` (`Airy/Real.lean:234`); `Real.airyAi_pos` (`Airy/Recessive.lean:156`); `airyAi_ode`, `airyBi_ode`, `wronskian_airyAi_airyBi` (`Airy/Equation.lean:143, 157, 188`); `airyAi_eq_ray_integral` (`Airy/RayIntegral.lean:140`); `Real.airyModulus`, `airyDerivModulus`, `hasDerivAt_airyModulus`, `airyPhase`, `airy_modulus_phase_deriv` (`Airy/ModulusPhase.lean:79–249`); the four Liouville–Green declarations (`ODE/Liouville/Interval.lean:368, 392`, `Recessive.lean:289, 383`); `exists_cubic_normal_form` (`Analysis/Complex/CubicNormalForm.lean:520`); `exists_volterra_solution` (`Asymptotics/Volterra.lean:481`); `wronskian_eq_of_hasDerivAt` (`ODE/Wronskian.lean:108`).
- Duplication by object: the pinned Tau Ceti has no Langer variable, weighted Airy auxiliaries, crossing point, real Airy zeros (`negativeZero`), turning-point, Gans–Jeffreys or two-saddle statement; its `TauCeti/Analysis/Calculus/Deriv/TurningPoint.lean` (oscillation of a classical motion) and `Analysis/Complex/ThetaLine/BohrSommerfeld.lean` (theta line) are other subjects. SingularPerturbationOfODEs on main names this roadmap as owner of the turning-point theory and owns none of it.
- Elaboration: `Suggested.lean` elaborates with 24 `sorry` warnings and no other message. The file has no `variable`, so every binder is in its own signature. One-tactic probe (`rfl`, `simp`, `infer_instance`, `norm_num` in place of each `sorry`): none of the 24 closes.
- Automatic checks: all passed. Dependency check: `depcheck: 29 roadmaps, 121 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder; no `set_option`; no sorried data.
- Pull request text: title, pins (`f98bd9c`, `9a422c5`, Lean 4.37.0-rc1), the list of Tau Ceti suppliers, the counts (24 Lean-named headlines, 24 `sorry`, three local copies, seven prose targets) and the supplier sections agree with the head.

Overlap check: read SpecialFunctionsAiry and AsymptoticExpansions on main (their open revisions drop none of the cited ids), and the scope passages of SpecialFunctionsBessel, SingularPerturbationOfODEs, SpecialFunctionsCoulomb and SchrodingerOperatorsAndSpectralTypes on main; one shared object, Volterra integral equations, owner AsymptoticExpansions §10.1, of which 3.1 here is the variant with weights and integrable coefficients; nothing else shared.

Source independence: 8 passages compared with 1 source (DLMF §§2.4(v), 2.8(i), 2.8(iii)), none shared beyond formulas and the phrase "of smallest absolute value"; largest share Olver, 41 of 60 locators; its text and table of contents could not be read, so wording and arrangement were not compared with it.

Research link: Olver's turning-point theory with error bounds (Olver 1974/1997), the Chester–Friedman–Ursell method (1957) and Bleistein's expansion (1967); prerequisites of the large-order uniform expansions of Bessel and parabolic cylinder functions (DLMF §10.20, §12.10). Rests on the README's references and downstream consumers and on DLMF §§2.4(v), 2.8(iii).

## Not verifiable

- Every locator into Olver, *Asymptotics and Special Functions* (Chapters 6, 9, 11, 13), which covers the sampled 1.2, 1.3, 1.4, 2.1, 2.2, 3.3, 4.2, 4.3, 5.1, 6.3, 7.1: no legal copy (not in the texts held locally; the publisher's page is not an open source). The statements were recomputed instead.
- Every locator into Wong, *Asymptotic Approximations of Integrals*, Chapter VII (sampled 8.1): the publisher's page refuses access; no legal copy.
- Hall, Theorem 15.8, pp. 320–321: paywalled.
- The printed pages 48 and 58–60 of the NIST Handbook: the online DLMF carries no page numbers; the equation numbers were checked.
- The numerical Check of Layer 8 (`φ = 1/(t + 3)`) over its full range of `x`, `ζ`, `n`: only the leading-order value at `ζ = 0`, `x = 1`, `n = 1` was computed.

## Source issues

- none

## For the human reviewers

- Not tested: Olver's book carries 41 of the README's 60 locators and could not be read, so neither the wording nor the arrangement was compared with it.
- Arrangement, from the README's own locators: Layers 1, 3, 4, 5 cite Olver Ch. 11 §§2, 3, 6, 7 in that order and Layers 6, 7 cite Ch. 13 §7, §§8–9; Layers 4–7 are mutually independent, so their order is not forced.
- Licence: the README credits lean-CKMA (the pull request author's project, Apache 2.0) for design ideas and says nothing there is formalized; that repository was not opened.
