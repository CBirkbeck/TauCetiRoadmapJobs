# Review of TurningPointsAndUniformAiryExpansions (pull request #3471 at 873e640)

**Verdict:** accepted

**Summary.** Accepted: no finding. The three findings of the previous review are repaired (the Volterra theorem of 3.1 now takes integrable `φ`, `ψ₀`; 8.4 states the hypotheses on the change of variable; the `Bi` half of Olver's expansion is in `Suggested.lean`), and a full recomputation of the statements, Checks and proof routes found nothing false. There are four small corrections and no format note, none blocking. Olver's, Wong's and Hall's books could not be read legally, so their locators, and the comparison of the arrangement with Olver's contents, are left to the human reviewers.

## C01 — *Scope and ownership* says the Airy functions, a Liouville–Green theorem, the cubic normal form and Bleistein's method "are also formalized in Tau Ceti", which the pinned Tau Ceti does not bear out and the Lean file contradicts.

A reader looks for these declarations at the pin and finds none, and cannot tell why `Suggested.lean` carries local copies of `Ai` and `Bi`. In the Tau Ceti bullet of *Not owned here* (README lines 811–814) the sentence is as quoted; the module docstring of `Suggested.lean` (lines 22–23) says "The pinned Tau Ceti does not define them". At the pinned commit `2fd255d` a search of the library for Airy, Liouville–Green, cubic normal form and Bleistein returns nothing (the only Volterra hit is the integration operator of `TauCeti/Analysis/Calculus/ContinuousMap.lean`, a different object), and `TauCeti/Analysis/ODE/Wronskian.lean` is there as stated.

Would you delete the sentence, or replace it by what holds at the pin: "At the pin Tau Ceti has none of the Airy functions, the Liouville–Green theorem or the cubic normal form; the routes cite them through SpecialFunctionsAiry and AsymptoticExpansions."

## C02 — The negative control on `airyCrossing` speaks of "the infimum" of the roots of `Ai = Bi`, but the negative roots are unbounded below.

In the Checks of Layer 1 (lines 187–188): "the infimum or an arbitrary root would pick a point where `Bi/Ai` is not `≥ 1` on the right". The roots are the points with `θ(x) = π/4 + kπ`, `k ≥ 0` (SpecialFunctionsAiry §§4.2, 4.4), one for each `k`, tending to `−∞`; so there is no infimum to pick. The first two are `−0.3660463…` and `−2.8233287…`. Write "another root, for instance the next one `−2.82332 8716…`, has `Bi/Ai < 1` immediately to its right".

## C03 — The overview's clause on zeros drops the hypothesis that `g` and the solution are real.

The third bullet of the Summary (lines 14–20) is stated "for such `f`, continuous `g` and `u > 0`" and continues with "the location of the zeros of these solutions when `λ⁻¹ (exp(λ 𝒱(H)/u) − 1) < 1/2`". Layer 4 assumes "`f`, `g` are real" and a real solution (line 408, and `g : ℝ → ℝ`, `w ε : ℝ → ℝ` in both Lean statements); for complex `g` the solutions of 3.2 are complex and the interlacing statement is not the one made. Insert "for real `g` and real solutions" in that clause.

## C04 — DLMF 2.4.21 is cited for the leading approximation of 8.3 and 8.4, but it is a substitution, and DLMF's approximation has a constant amplitude, without the `Ai′` term.

In 8.3 "the leading approximation is DLMF §2.4(v), 2.4.17–2.4.21" (lines 703–704), in 8.4 "Its leading term is the approximation of DLMF §2.4(v), 2.4.17–2.4.21" (lines 738–739), and the docstring of `airyRayIntegral_uniform_expansion` cites "DLMF 2.4.21" for the expansion. In DLMF §2.4(v), 2.4.21 is the change of variable `w = z^{−1/3} v − a`; the approximation described after 2.4.20 replaces the amplitude `f(α, w)` by a constant, which gives an Airy function alone. The `n = 1` truncation here is `2πi (x^{−1/3} a₀ Ai − x^{−2/3} b₀ Ai′)`, with the amplitude replaced by `a₀ + b₀ t`. Say that DLMF §2.4(v) describes the constant-amplitude approximation (the `a₀` term) and that the `Ai′` term and the expansion are Wong's (4.31)–(4.34), and cite 2.4.17–2.4.20 for the normal form.

## Questions for the author

- In 1.3 the README says Olver gives the suprema `μ₁ = μ₂ = 1`, approached at `−∞`. My values are `sup = 0.999976` and `0.999988` on `[−30, 8]`, consistent with that. Does Olver state the value `1` or only a bound? I could not read p. 397.

## Verified sound

Earlier findings, at this head. R01 (continuity of `φ`, `ψ₀` in 3.1): repaired; 3.1 now reads "`φ` and `ψ₀` are integrable on each `(a, ξ)` (they need not be continuous or bounded)", both Lean statements carry `IntegrableOn` and no continuity of `φ`, `ψ₀`, and 3.2 feeds 3.1 "the continuous kernel `π u^{−2/3} |v|^{1/2} K(ζ, v)`". R02 (8.4 unsupported): repaired; 8.4 assumes the biholomorphic extension onto a set containing `airyValleyDomain R θ`, the bound on `φ₀`, and `ζ(α)` real. R03 (`Bi` expansion absent): repaired; `exists_airyBi_expansion`, `Suggested.lean` line 466. C01 (five Check theorems): repaired, removed. C02, C03: repaired. N01, N03: repaired. N02: partly; the narrative is gone, the claim about Tau Ceti remains (C01 above).

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `airyCrossing_spec` | Bisection of `Ai − Bi`, 110-digit Maclaurin series; 200 points of `(c, 0]` | `c = −0.3660463280805`, `Ai(c) = 0.4464837696676`; next root `−2.8233287157561`; `min(Bi − Ai) = 0.0013 > 0` | bracket and Checks hold | C02 (wording) |
| 1.1 `airyWeight_spec` | `E` at `0, 1, 2, 5`; formula at `−1` | `1.3160740130`, `2.987398`, `9.717818`, `2464.0018`; `0.4406632` | Checks hold | none |
| 1.2 `airyEnvModulus_spec`, `airyEnv_isEquivalent` (sampled) | `M`, `N` at `0, 1, 2, 5`; unweighted at `2`; leading terms | `M`: `0.6607817, 0.571586, 0.479965, 0.377540`; `N`: `0.4817172, 0.568736, 0.666513, 0.843331`; `3.298280`, `4.101026`; `π^{−1/2} 5^{1/4} = 0.8437` | hold; `E M = √2 Bi`, `M/E = √2 Ai` on `x ≥ c` to 16 digits | none |
| 1.3 `airyEnvConstant_spec` (sampled) | Ternary search; grid `[−30, 8]` step `0.01`; identity on `x ≥ c` | `λ = 1.0395225430` at `x = 1.3219151`; `sup μ₁ = 0.999976`, `sup μ₂ = 0.999988`; `π√\|c\| M(c)² = 0.7578`; `λ/√2 = 0.7351`; `π M(0)² = 1.3717212` | holds | none |
| 1.4 `airyEnv_strictMonoOn` (sampled) | Five functions on 2964 points of `[−30, c]`; `π√\|x\|M²` at `−5, −15, −30` | no violation; `0.998783, 0.999954, 0.999994`; `M N`: `0.33748` at `c`, `0.318310` at `−30`, `1/π = 0.318310` | holds numerically | none |
| 2.1 `langerZeta_spec` (sampled) | `f = x`, `2x`, `x + x²` | `ζ = x`; `(3/2·(2/3)√2)^{2/3} = 1.2599210 = 2^{1/3}`; `ζ′(0) = 1.0000000`, `ζ″(0) = 0.4000000` | Checks hold | none |
| 2.2 `langerZeta_eq_mul` | `G(t) = t^{−3/2}∫₀^t r^{1/2} q`, `q = p^{1/2}` only `C²` | `t G′ = q − (3/2) G`, so `(t G)′ = q − G/2` is `C²`; `ζ′ = φ(G) + (q − 3G/2) φ′(G)` is `C²` | `ζ` is `C³`, `h` is `C²` | none |
| 2.3 `langerPsi_spec` (sampled) | `f = x`, `g = 0, κ`; `f = x + x²` at `±0.01`, `±0.03`; second formula against the Liouville transform | `0`; `κ`; `−0.24982, −0.26476` (mean `−0.2573`), `−0.23600, −0.28093`; dropped term `−312375`; `f̂^{−3/4} = ζ′^{−3/2}` | Checks hold | none |
| 2.4 transformed equation | DLMF 2.8.6, 2.8.14; AsymptoticExpansions §11.3 on main | 2.8.6 is `ż² f = ξ` "for Case II"; 2.8.14 is `W″ = (u²ξ + ψ)W`; §11.3 has `W = ż^{−1/2} w` | agrees | none |
| 3.1 Volterra, both statements (sampled) | Induction with integrable `φ`, `ψ₀`; `K = ξ − v` on `(0,1)`; difference quotient of `∫_a^ξ K F` | `\|h_{s+1} − h_s\| ≤ P₀κΦ(κ₀Ψ₀)^s/s!`; sharpened sum `(κ/κ₀)(e^{κ₀Ψ₀} − 1)`; `h = cosh ξ − 1 ≤ e^ξ − 1`; derivative `∫K₁F` needs only local `sup P₁` | true as stated | none |
| 3.2 `exists_airyAi_approx`, `exists_airyBi_approx` | Kernel bound by Cauchy–Schwarz; constants; `f = x`, `g = e^{−x²}`, RK4 from `x = 3.2` | bound needs `E(v) ≤ E(ζ)`; `Q\|J\| ≤ μ₂/u`, `P₀Q ≤ λ/u`, `Ψ₀ = 𝒱(H)`; ratios `0.305, 0.478` at `u = 6`; `0.199, 0.532` at `u = 2` | holds; Checks hold | none |
| 4.1 `zeros_of_airyAi_approx` (sampled) | `\|sin θ\| ≤ σ < ½`; `θ(c) = π/4`; derivative on the zero set | `θ ∈ (nπ − π/6, nπ + π/6)`, `n ≥ 1`; `\|t − a_n\| ≤ (π/2)σ · πM(b_n)²`; `\|sin ω\| ≥ (√3/2)(0.943) − ½(0.33) = 0.65 > ½` at `c`; `b₂ = −3.2710933 < a₁ = −2.3381074 < b₁ = −1.1737132` | three clauses hold | none |
| 4.2 `zeros_of_airyBi_approx` (sampled) | `\|cos θ\| < ½`; `n = 1` with `a₀ = c` | `θ ∈ (π/3, 2π/3) ⊂ (π/4, π)`, so `a₁ < t < c`; `Bi(a₁) = −M(a₁) = −0.4539432`, `Bi(c) > 0` | holds | none |
| 5.1 `contDiffOn_turningPointAverage` (sampled) | `h = 1`, `h = v` at `±2`; substitution `v = ζs` for `ζ < 0` | `2`; `4/3`, `−4/3`; `I = ∫₀¹ h(ζs) s^{−1/2} ds` on both sides | holds | none |
| 5.2 `exists_airyAi_expansion`, `exists_airyBi_expansion` (sampled) | Substitution of the truncated series; `ψ = κ`; `n = 0` against 3.2; DLMF 2.8.17–2.8.18 | residual `Bi · (A_n″ − ψA_n) u^{−2n}`, `Bi′` coefficient `0`; `B₀ = κ`, `A₁ = κ²ζ/2`, `B₁ = κ³ζ/6`, `A₂ = κ⁴ζ²/24 + κ³/6`; `∫\|ψ₀\| = 2𝒱(\|ζ\|^{1/2}B₀)` | bound `2 E M e^{2λ𝒱₀/u} 𝒱_n/u^{2n+1}` follows | none |
| 5.3 envelope form (sampled) | 5.2 at `n − 1`; DLMF 2.8.15–2.8.16, 2.8.20–2.8.23 | `u^{−2(n−1)−1} = u^{1−2n}`; DLMF sums to `n − 1`, `n − 2`, validity with `B₀`, `B_{n−1}` | matches | none |
| 6.1 `gansJeffreys_recessive` | `f = x`, `g = 0`; `(1+α)e^{iδ} = 1 + η`, `\|η\| ≤ σ ≤ 1` | `w = 2√π Ai`, `α = δ = 0`; `\|α\| ≤ \|η\|`, `\|δ\| ≤ arcsin σ ≤ πσ/2`; `ζ^{1/4}ζ′^{1/2} = f^{1/4}` | holds | none |
| 6.2 `gansJeffreys_oscillatory` (sampled) | `v = −√π Bi`; `\|ε₁\| ≤ √2 Bi σ` on `x ≥ c` | `−√π Bi(−x) ∼ x^{−1/4} sin(ξ − π/4)`, `−√π Bi(x) ∼ −x^{−1/4}e^{ξ}`, `η = 0`; `\|η\| ≤ √2σ` | holds without smallness | none |
| 6.3 large-parameter form | `f ↦ u²f` | `ζ ↦ u^{2/3}ζ`, `ψ ↦ u^{−4/3}ψ`, variation `u^{−4/3−1/3+2/3}𝒱 = 𝒱/u` | holds | none |
| 7.1 `bohrSommerfeld_of_boundState` (sampled) | `V = x²`, window `[1,2]`, `R = 2`, `η = 1`; `V = x⁴`, `ε = 0.1`; tail density; matching at `x₁` | `S = πE/2`, `E_n = ε(2n+1)` exact; by RK4 shooting the level `E = 1.231343` (`ε^{−4/3}E = 26.528471`) has `S/(πε) = 6.50407`, error `0.128 ε²`; `(4ff″ − 5f′²)/(16 f^{5/2})` is dominated by the tail hypothesis; `cos(uS) = O(1/u)` | holds; `n ≥ 0` forced by `S ≥ S(E₁) > 0` | none |
| 8.1 `exists_unique_bleistein_division` (sampled) | `φ = 1`, `t²`; `ζ = 0`; disconnected `U` | `(1, 0, 0)`, `(ζ, 0, 1)`; at `ζ = 0`: `a = a′`, then `b − b′ = tΔψ(t)` at `0`; `ψ = ψ′` off the roots, then by continuity | existence and uniqueness hold | none |
| 8.2 `airyRayIntegral_eq_bleistein` | `J(1)`, `J(t)`, `J((t² − ζ)ψ)` | `2πi x^{−1/3}Ai`, `−2πi x^{−2/3}Ai′`, `−x⁻¹J(ψ′)`; `J(φ_m) = a_mJ(1) + b_mJ(t) + x⁻¹J(φ_{m+1})`; `J(t²) = ζJ(1)` | identity holds | none |
| 8.3 `airyRayIntegral_uniform_expansion` | Size of `J(φ)` against `x(x^{−1/3}\|Ai\| + x^{−2/3}\|Ai′\|)` in three regimes; path `x² − y²/3 = ζ` | `ζ < 0`: `x^{−1/2}\|ζ\|^{−1/4} ≤ C x^{1/2}\|ζ\|^{1/4}` when `x^{2/3}\|ζ\| ≥ 1`; bounded `x^{2/3}ζ`: `x^{−1/3}` against `≥ c x^{1/3}`; `ζ > 0`: same exponential | holds; `ζ₀` depends on `R`, `θ` only | C04 (citation) |
| 8.4 coalescing saddles (sampled) | Substitution `s = −w`; AsymptoticExpansions §7.3 on main; DLMF 2.4.17–2.4.21 | `−xp = x(s³/3 − ζs) − xη`; §7.3 gives `p = w³/3 − ζw + η` locally; DLMF 2.4.18 is `w³/3 + aw² + bw + c`, 2.4.21 a substitution | identity holds under the stated hypotheses | C04 |

- Source locators checked against the text: 21 DLMF equation numbers (2.4.17–2.4.21; 2.8.6, 2.8.14–2.8.23 and the validity sentence after 2.8.18), `dlmf2` lines 243–271 and 546–860, `dlmf24` lines 759–946; all agree except the reading of 2.4.21 (C04). Printed page numbers of the NIST Handbook not checked.
- Library declarations opened at the pins: `TauCeti.wronskian_eq_of_hasDerivAt` (`TauCeti/Analysis/ODE/Wronskian.lean:31`); `HasStrictDerivAt.to_localInverse`, `Complex.differentiableOn_update_limUnder_of_bddAbove`, `Complex.norm_deriv_le_of_forall_mem_sphere_norm_le` (elaborated by the file's `#check` lines); `Complex.regularizedHGFun`.
- Cross-roadmap citations resolved on main: AsymptoticExpansions §§7.3, 10.1, 11.1–11.4; SpecialFunctionsAiry Conventions, §§1.1–1.3, 2.1, 3.2–3.5, 4.1–4.4, 5.2. The same AsymptoticExpansions sections are present at the heads of the two open revisions of that roadmap. The five local copies agree verbatim with `TauCetiRoadmap/SpecialFunctionsAiry/Suggested.lean` lines 63–70, 94–97, 122–133.
- Elaboration: `Suggested.lean` elaborates with 24 `sorry` warnings and no other message. The file has no `variable`, so every binder is in its declaration's own signature; compared with the README statement by statement, no difference.
- One-tactic probe: `simp` in place of each of the 24 `sorry` closes none.
- Automatic checks: all passed. Dependency check: `depcheck: 34 roadmaps, 257 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder; no `set_option`; no sorried data.
- Duplication by object: no Airy, Langer-variable, Liouville–Green, Bohr–Sommerfeld or Bleistein declaration in the pinned Mathlib or Tau Ceti; no other roadmap, on main or open, states the Langer variable, the weighted Airy auxiliaries, Gans–Jeffreys or two coalescing saddles. The open SingularPerturbationOfODEs names this roadmap as owner of the turning-point theory and owns none of it.
- Pull request text: the description's counts (24 Lean-named headlines, 24 `sorry`, seven prose targets), pins and supplier list agree with the head.

Overlap check: read SpecialFunctionsAiry, AsymptoticExpansions, SpecialFunctionsBessel (main and its open revision), SpecialFunctionsStruve, SpecialFunctionsParabolicCylinder, and the open SingularPerturbationOfODEs, AnalyticCombinatoricsSingularityAnalysis and FractionalCalculusAndMittagLeffler; one shared object, Volterra integral equations, owner AsymptoticExpansions §10.1, of which 3.1 here is the variant with integrable (singular) coefficients and a sharpened bound for non-constant `P₀`, as the README says; nothing else shared.

Source independence: 9 passages compared with 1 source (DLMF §§2.4(v), 2.8(i), 2.8(iii)), none shared beyond formulas; largest share Olver, about 41 of 60 locators; its text and table of contents could not be read, so wording and arrangement were not compared with it.

Research link: Olver's turning-point theory with error bounds (Olver 1974/1997), the Chester–Friedman–Ursell method (1957) and Bleistein's expansion (1967); prerequisites of the large-order uniform expansions of Bessel and parabolic cylinder functions (DLMF §10.20, §12.10). Rests on the README's references and downstream consumers and on DLMF §§2.4(v), 2.8(iii).

## Not verifiable

- Every locator into Olver, *Asymptotics and Special Functions* (Chapters 6, 9, 11, 13): no legal copy; the publisher's page is not an open source.
- Every locator into Wong, *Asymptotic Approximations of Integrals*, Chapter VII: no legal copy found.
- Hall, Theorem 15.8, pp. 320–321: paywalled.
- The printed pages 48 and 58–60 of the NIST Handbook: the online DLMF carries no page numbers; the equation numbers were checked.
- The numerical Check of Layer 8 (`φ = 1/(t + 3)`) and the `x⁴` ratios at `ε = 0.05, 0.025`: not recomputed.

## Source issues

- none

## For the human reviewers

- Not tested: Olver's book carries about 41 of the README's 60 locators and could not be read, so neither the wording nor the arrangement was compared with it.
- Arrangement, from the README's own locators: Layers 1, 3, 4, 5 cite Olver Ch. 11 §§2, 3, 6, 7 in that order and Layers 6, 7 cite Ch. 13 §7, §§8–9; Layers 4–7 are mutually independent, so their order is not forced.
- Licence: the README credits lean-CKMA (the pull request author's project, Apache 2.0) for design ideas and says nothing there is formalized; that repository was not opened.
