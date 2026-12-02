# Review of TurningPointsAndUniformAiryExpansions (pull request #3471 at 1e1e0c7)

**Verdict:** needs changes

**Summary.** Changes are needed, for three reasons. The weighted Volterra theorem of 3.1 assumes `φ` and `ψ₀` continuous, while 3.2 and 5.2 apply it with `ψ₀ = |v|^{−1/2} ψ(v)`, which is unbounded at the turning point; the prose target 8.4 asserts an identity and a uniform expansion from a change of variable that its supplier gives only locally, and for complex `ζ` that 8.3 does not cover; and the `Bi` half of Olver's expansion (5.2) is statable but absent from `Suggested.lean`. There are three small corrections and three format notes, none blocking. Olver's and Wong's books could not be read legally, so their locators and the comparison of the arrangement with Olver's contents are left to the human reviewers.

## R01 (P2) — The weighted Volterra theorem of 3.1 assumes `φ` and `ψ₀` continuous on `(a, b)`, but 3.2 and 5.2 apply it with `ψ₀ = |v|^{−1/2} ψ(v)`, which is unbounded at `v = 0`.

An implementer who proves `exists_volterra_solution_of_eq` as stated cannot use it for `exists_airyBi_approx`, `exists_airyAi_approx` or `exists_airyAi_expansion`: the hypothesis fails in every case where `ψ(0) ≠ 0`. In 3.1 (README line 301) "`J`, `φ`, `ψ₀` are continuous", and both Lean statements carry `hψ₀ : ContinuousOn ψ₀ (Ioo' a b)` (Suggested.lean lines 247 and 274; `hφ` at line 246). The route of 3.2 (line 351) takes "`φ = ψ₀ = |v|^{−1/2} ψ(v)`". For `f(x) = x` and constant `g = κ ≠ 0` the README's own Check gives `ψ = κ`, so `ψ₀(v) = κ |v|^{−1/2}`, not continuous on any interval containing the turning point. The sentence of 3.1 "Olver allows finitely many discontinuities and a term `ψ₁ h′`, which the uses here do not need" (lines 313–314) is therefore not true of the first of the two. The interval cannot be split at `0` either: for `ξ > 0` the equation still integrates from `a`.

The same passage of 3.2 displays the kernel with a factor `ψ(v)` and then says Olver bounds "the kernel" by `P₀(ζ) Q(v)` with `Q(v) = π u^{−2/3} |v|^{1/2} E⁻¹ M`. That bound holds for the kernel with `|v|^{1/2}` in place of `ψ(v)`, not for the displayed one: as `v → 0` with `ζ` fixed, `P₀(ζ) Q(v) → 0`, while the displayed kernel tends to `π u^{−2/3} κ (Bi(0) Ai(u^{2/3} ζ) − Ai(0) Bi(u^{2/3} ζ)) ≠ 0`.

The smallest change: in 3.1 ask of `φ` and `ψ₀` only that they be integrable on each `(a, ξ)` (or continuous off a finite set and integrable). The induction `|h_{s+1} − h_s| ≤ P₀ κ Φ (κ₀ Ψ₀)^s/s!` and the continuity of `h′ = ∫ ∂K/∂ξ (…)` by dominated convergence use nothing more; I checked both under that hypothesis. In Lean, drop `hφ` and `hψ₀` from the two statements (`hΦ`, `hΨ` already give measurability). Correct the sentence about what the uses need, and in 3.2 write the kernel fed to 3.1 as `|v|^{1/2} π u^{−2/3} (…)`, the kernel of the integral equation being that times `ψ₀(v)`.

## R02 (P2) — The target 8.4 asserts `I = e^{−xη} J(φ₀)` and a uniform expansion from 8.3, but the cubic normal form it cites is local, and 8.3 needs `φ₀` holomorphic on a whole valley domain and `ζ` real.

As written the target cannot be implemented: nothing makes its first claim true. `J` is `airyRayIntegral`, an integral over two infinite rays, and 8.3 requires `φ₀(ζ, ·)` holomorphic and polynomially bounded on `airyValleyDomain R θ` for real `ζ`. AsymptoticExpansions §7.3 on main gives `w(α, t)` "holomorphic near `(α̂, t̂)`" only (its README, lines 726–730), so `φ₀ = q dt/dw` is defined near `w = 0` and not along the rays; the text of 8.4 (lines 688–694) adds no hypothesis on the contour, on `p` and `q` away from the saddles, or on `ζ(α)`. DLMF §2.4(v) (2.4.17–2.4.21), the other locator, speaks of a uniform approximation along the transformed path and does not supply these hypotheses. In 8.4 the conclusion is "uniformly for `α` near `α̂`", while `ζ(α)` is complex for general `α` and 8.3 is stated for `ζ ∈ [−ζ₀, ζ₀]`.

The smallest change is to state the hypotheses under which the sentence is true, for instance: the change of variable `t ↦ w(α, t)` extends to a biholomorphism of a neighbourhood of the contour onto a valley domain carrying the contour to the contour of `Ai`, `φ₀` satisfies the bound of 8.3 there, and `α` ranges over the parameters near `α̂` with `ζ(α)` real. Alternatively state the local form, with the part of the contour outside the normal-form neighbourhood as an explicit exponentially smaller term under a stated hypothesis on `Re p` there.

## R03 (P2) — The dominant half of Olver's expansion (5.2), a headline that is statable with the carriers already in the file, is absent from `Suggested.lean`.

The acceptance test states Olver's first approximation for both solutions (`exists_airyAi_approx`, `exists_airyBi_approx`) but his expansion for the recessive one only; the README (lines 466–467) keeps the `Bi` form as a "target in prose", and the module docstring lists it as "not stated here" without saying it is not statable. It is statable: it is `exists_airyAi_expansion` with `Real.airyBi`, `envBi`, `airyWeight * airyEnvDerivModulus` and `Iio ζ ∩ Ioo' α β` in place of `Real.airyAi`, `envAi`, the quotient and `Ioi ζ ∩ Ioo' α β`. The envelope form 5.3 and the downstream uses named in the README need both halves. Add it. The other prose targets (the envelope inequalities of 1.2, 3.3, 4.3, 5.3, 6.3) follow in a line from stated results, as the README says of each, and need not be stated; 8.4 becomes statable or not once R02 is settled, and the docstring should then say which.

## C01 — Five sorried theorems of `Suggested.lean` mirror README Checks and compute values.

`langerZeta_id`, `langerPsi_id_zero`, `turningPointAverage_one`, `airyRayIntegral_one` and `semiclassicalAction_sq` (lines 607–629) are each a README Check restated with `sorry`; I confirmed each is true (for example `langerPsi id 0 0 x = 5/(16x²) − 5x/(16x³) = 0`), and none closes by `simp`. As targets they ask an implementer for evaluations the README already records. They are already marked as checks; they would sit better in the README alone, with `airyRayIntegral_one` kept if it is meant as the case `n = 0` of the route of 8.2.

## C02 — The overview states two headlines with fewer hypotheses than their layers.

The Bohr–Sommerfeld bullet of the summary (lines 24–28) says "confining outside a bounded set" and omits the integrability of `|V″| (V − E₂)^{−3/2} + V′² (V − E₂)^{−5/2}` on `|x| ≥ R`, which Layer 7 and `bohrSommerfeld_of_boundState` assume and the route uses. The last bullet (line 31) says "uniformly in `ζ` near `0`", while 8.3 is for real `ζ`. Add "with the tail condition of Layer 7" and "real".

## C03 — In 2.4, "its Case II normalization" attributes to AsymptoticExpansions §11.3 a case that section does not state.

§11.3 on main states the transformation for a general `C³` change of variable and the normalization `ż² f = 1` of Case I only. The normalization `ż² f = ξ` is DLMF 2.8.6. Write "the Case II normalization of DLMF 2.8.6"; the citation of §11.3 for the transformation itself is right.

## N01 — The last section header of `Suggested.lean`, "Route tools from Tau Ceti and Mathlib" (line 631), has only `#check` lines under it; a header with no declaration reads as a missing layer. Fold the four `#check` lines under a comment, or drop the header.

## N02 — "These postdate the pin" in *Scope and ownership* (line 764) is narrative about time, and the four Tau Ceti paths it names are not at the pinned commit, so a reader cannot check them. State what the pin has (the Wronskian lemma) and cite the roadmap suppliers, as the rest of the section does.

## N03 — The *Dependencies* line of Layer 2 says "No other layer" and omits AsymptoticExpansions §11.3, which 2.4 needs; that of Layer 7 omits the Tau Ceti Wronskian lemma its *Needs* line names.

## Questions for the author

- In Layer 7 the route says `f/((x − a)(x − b))` is positive and `C²` "because `V` is `C⁴`". For the quotient by one factor, `(V − E)/(x − b) = ∫₀¹ V′(b + s(x − b)) ds`, `C³` suffices. Is `C⁴` needed for the uniformity in `E`, or can the hypothesis be `C³`? I could not read Olver's §9.1 to compare.
- In 1.3 the README says Olver obtains `μ₁ = μ₂ = 1` numerically and that the bounds `≤ 1` "need no computation". My values are `sup = 0.99996` on `[−30, 10]` for both, approaching `1` at `−∞`, consistent with the argument given. Does Olver state `μ₁ = μ₂ = 1` or only bounds? I could not read p. 397.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `airyCrossing_spec` | Root of `Ai − Bi` by bisection, 90-digit Maclaurin series; scan of `(c, 0)` | `c = −0.36604632808054`, `Ai(c) = 0.446483769668`; next root `−2.823328715756`; no sign change in `(c, 0)` | bracket and Checks hold | none |
| 1.1 `airyWeight_spec` | `E` at `0, 1, 2, 5`; wrong formula at `−1` | `1.3160740130 = 3^{1/4}`, `2.98740`, `9.71782`, `2464.0018`; `0.4406632` | Checks hold; `E(c) = 1` continuous | none |
| 1.2 `airyEnvModulus_spec`, `airyEnv_isEquivalent` | `M`, `N` at `0, 1, 2, 5`; unweighted at `2`; limits by leading terms | `M`: `0.6607816641, 0.57159, 0.47996, 0.37754`; `N`: `0.4817171896, 0.56874, 0.66651, 0.84333`; `3.29828`, `4.10103`; `N² ~ x^{1/2}/π` | hold | none |
| 1.3 `airyEnvConstant_spec` | Maximise `π√|x| M²`; `μ₁`, `μ₂` on `[−30, 10]`; `x ≥ c` identity | `λ = 1.03952254299` at `x = 1.321915`; `sup μ₁ = 0.99996`, `sup μ₂ = 0.99996`; `π√x M²/√2 ≤ 0.7351` | bracket `(1.0395, 1.0396)` holds | none |
| 1.4 `airyEnv_strictMonoOn` | Five functions on 2500 points of `[c − 25, c]`; `M′` at `c` from both sides | no violation of strict monotonicity; left and right `M′(c) = 0.1775880965` | holds numerically; `deriv M` well defined at `c` | none |
| 2.1 `langerZeta_spec` | `f = x`, `2x`, `x + x²` | `ζ = x`; `2^{1/3} x`, `ζ ζ′² = 2x`; `ζ = x + x²/5 − 0.045714 x³`, `ζ′(0) = 1`, `ζ″(0) = 0.4` | Checks hold | none |
| 2.2 `langerZeta_eq_mul` (sampled) | `ζ = t·φ(G)`, `G = ∫₀¹ s^{1/2} q(ts) ds`, `q` only `C²` | `(tG)‴ = 3G″ + q″(t) − (5/2)∫ s^{3/2} q″(ts) ds`, continuous; value `(6/7) q″(0)` at `0` | `ζ` is `C³`, `h` is `C²` | none |
| 2.3 `langerPsi_spec` (sampled) | `f = x`, `g = 0, κ`; `f = x + x²` at `0` by the second formula | `0`; `κ`; `−(0.137143 + 0.12) = −0.257143`; dropped term `5/(16·10⁻⁶) = 312500` | Checks hold; Lean `−(a)^b` parses as `−(a^b)` | none |
| 2.4 transformed equation (sampled) | DLMF 2.8.14, 2.8.6; AsymptoticExpansions §11.3 on main | 2.8.14 is `W″ = (u²ξ + ψ)W`; §11.3 states general `ż` and Case I only | statement holds | C03 |
| 3.1 Volterra (sampled) | Induction with `ψ₁ = 0`; `K = ξ − v` on `(0,1)`; `ψ₀ = κ|v|^{−1/2}` | `h = cosh ξ − 1 ≤ e^ξ − 1`, `sinh ξ ≤ e^ξ − 1`; `K(v,v) = 0` forces `Q ≥ 0`; singular `ψ₀` violates `hψ₀` | bounds true; hypothesis too strong for 3.2 | R01 |
| 3.2 `exists_airyAi_approx`, `exists_airyBi_approx` | `f = x`, `g = 0`; constants via 1.3 | `ψ = 0`, `σ(0) = 0`, `w = Ai(u^{2/3}x)`; `κ = 1/u`, `κ₀ = λ/u`, `Ψ₀ = 𝒱(H)` give `λ⁻¹(e^{λ𝒱/u} − 1)` | consistent with 3.1 once repaired | R01 |
| 4.1 `zeros_of_airyAi_approx` (sampled) | `|sin θ| ≤ σ < ½`; `θ(c) = π/4`; interlacing | `θ ∈ (nπ − π/6, nπ + π/6)`, `n ≥ 1`; `|t − a_n| ≤ πM(b_n)²·(π/2)σ`; `b₂ = −3.2710933 < a₁ = −2.3381074 < b₁ = −1.1737132` | three clauses hold | none |
| 4.2 `zeros_of_airyBi_approx` | `|cos θ| < ½`; `n = 1` with `a₀ = c` | `θ ∈ (π/3, 2π/3) > π/4`, so `t < c`; `Bi(c) > 0`, `Bi(a₁) = −M(a₁)` | holds; `if n = 1` branch right | none |
| 5.1 `contDiffOn_turningPointAverage` (sampled) | `h = 1`, `h = v`, both signs | `2`; `(2/3)ζ`, `4/3` at `2`, `−4/3` at `−2`; `I = ∫₀¹ h(ζs)s^{−1/2}ds` | holds | none |
| 5.2 `exists_airyAi_expansion` (sampled) | `ψ = κ`: Taylor of `Ai(u^{2/3}ζ + κu^{−4/3})`; `n = 0` against 3.2; DLMF 2.8.17–2.8.18 | `B₀ = κ`, `A₁ = κ²ζ/2`, `B₁ = κ³ζ/6`, `A₂ = κ⁴ζ²/24 + κ³/6`; `𝒱(|ζ|^{1/2}B₀) = 𝒱(H)/2`, bound `e^t t ≥ σ(t)` | consistent; `Bi` half absent | R03 |
| 5.3 envelope form (sampled) | 5.2 at `n − 1`; DLMF 2.8.20–2.8.23 | error `u^{−2(n−1)−1} = u^{1−2n}`; `M/E = √2 Ai`, `EM = √2 Bi` on `x ≥ c` | matches DLMF | none |
| 6.1 `gansJeffreys_recessive` | `f = x`, `g = 0`; `(1+α)e^{iδ} = 1 + η`, `|η| ≤ σ ≤ 1` | `w = 2√π Ai`, `α = δ = 0`; `|α| ≤ |η|`, `|δ| ≤ arcsin σ ≤ πσ/2` | holds | none |
| 6.2 `gansJeffreys_oscillatory` (sampled) | `v = −√π Bi`; uniqueness from the left form; `η = lim ε₁/Bi` | `Bi(−x) ~ −π^{−1/2}x^{−1/4} sin(ξ − π/4)`; `|ε₁| ≤ √2 Bi σ`; limit integral converges by `𝒱(H) < ∞` | holds without smallness | none |
| 6.3 large-parameter form (sampled) | `f ↦ u²f` | `ζ ↦ u^{2/3}ζ`, `ψ ↦ u^{−4/3}ψ`, variation `u^{−4/3−1/3+2/3}𝒱 = 𝒱/u` | holds | none |
| 7.1 `bohrSommerfeld_of_boundState` (sampled) | `V = x²`, `|x|`, `x⁴` on `[1, 2]` by Numerov shooting | `S = πE/2`, exact levels; `(4/3)E^{3/2} = 3.77124` at `2`; max ratio `0.128, 0.145, 0.148` for `ε = 0.1, 0.05, 0.025` | Checks hold; decay ⇒ recessive by convexity | C02 |
| 8.1 `exists_unique_bleistein_division` (sampled) | `φ = 1`, `t²`; `ζ = 0`; disconnected `U` | `(1, 0, 0)`, `(ζ, 0, 1)`; at `ζ = 0`: `a = a′`, then `b − b′ = tΔψ(t)` at `0` | existence and uniqueness hold | none |
| 8.2 `airyRayIntegral_eq_bleistein` (sampled) | `J(1)`, `J(t)`, `J(t² − ζ)`; boundary terms | `2πi x^{−1/3}Ai`, `−2πi x^{−2/3}Ai′`, `0`; `±ψ(0)` cancel; `J(φ_m) = a_mJ(1) + b_mJ(t) + x⁻¹J(φ_{m+1})` | identity holds | none |
| 8.3 `airyRayIntegral_uniform_expansion` (sampled) | Remainder after `n` terms; `ζ₁ > R²`; `θ ≤ π/3` | `x^{−n}(a_nJ(1) + b_nJ(t)) + x^{−n−1}J(φ_{n+1})`; roots outside disc only for `|ζ| ≥ R²`, excluded by `∃ ζ₀` | plausible as stated; Wong not read | C02 |
| 8.4 coalescing saddles (sampled) | AsymptoticExpansions §7.3 on main; DLMF 2.4.17–2.4.21 | `w` holomorphic near `(α̂, t̂)` only; `J` needs two infinite rays; `ζ(α)` complex | identity unsupported | R02 |

- Source locators checked against the text: 19 DLMF equation numbers (2.4.17–2.4.21, 2.8.6, 2.8.14–2.8.23, validity sentence after 2.8.18, 2.8.19) at dlmf.nist.gov; all agree.
- Library declarations opened at the pins: `TauCeti.wronskian_eq_of_hasDerivAt` (`TauCeti/Analysis/ODE/Wronskian.lean:31`), `HasStrictDerivAt.to_localInverse` (`Mathlib/Analysis/Calculus/InverseFunctionTheorem/Deriv.lean:50`), `Complex.differentiableOn_update_limUnder_of_bddAbove` (`Mathlib/Analysis/Complex/RemovableSingularity.lean:101`), `Complex.norm_deriv_le_of_forall_mem_sphere_norm_le` (`Mathlib/Analysis/Complex/Liouville.lean:79`), `Complex.regularizedHGFun`.
- Cross-roadmap citations resolved on main: AsymptoticExpansions §§7.3, 10.1, 11.1–11.3; SpecialFunctionsAiry Conventions, §§1.1–1.3, 2.1, 3.2–3.5, 4.1–4.4, 5.2; the five local copies agree verbatim with `TauCetiRoadmap/SpecialFunctionsAiry/Suggested.lean` lines 63–70, 94–97, 122–133.
- Elaboration: `Suggested.lean` elaborates with 28 `sorry` warnings and no other message. All binders are explicit (no `variable`), so each elaborated type is its written signature; compared with the README statement by statement, no difference found.
- One-tactic probe: `simp` in place of each of the 28 `sorry` closes none.
- Dependency check: `depcheck: 35 roadmaps, 260 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder. No `set_option`, no sorried data.
- Duplication by object: no Volterra, Langer-variable, Airy or Bohr–Sommerfeld declaration in the pinned Mathlib or Tau Ceti; no other roadmap, on main or open, states the Langer variable, the weighted Airy auxiliaries, Gans–Jeffreys or two coalescing saddles.
- Overlap check: read SpecialFunctionsAiry, AsymptoticExpansions, SpecialFunctionsBessel, SpecialFunctionsStruve, SpecialFunctionsParabolicCylinder on main, and searched the open SpecialFunctionsBessel, AnalyticCombinatoricsSingularityAnalysis and FractionalCalculusAndMittagLeffler; nothing shared (Struve's Layer 7 is a Scorer-function transition of one integral; AsymptoticExpansions and SpecialFunctionsAiry name this theory as left to others).

Source independence: 7 passages compared with 1 source (DLMF §§2.4(v), 2.8(iii)), none shared beyond formulas; largest share Olver, 39 of 59 locators; its text and table of contents could not be read, so wording and arrangement were not compared with it.

Research link: Olver's turning-point theory with error bounds (Olver 1974/1997), the Chester–Friedman–Ursell method (1957) and Bleistein's expansion (1967); prerequisites of the large-order uniform expansions of Bessel and parabolic cylinder functions (DLMF §10.20, §12.10). Rests on the README's references and downstream consumers.

## Not verifiable

- Every locator into Olver, *Asymptotics and Special Functions* (Chapters 6, 9, 11, 13): no legal copy; the publisher's page is not an open source.
- Every locator into Wong, *Asymptotic Approximations of Integrals*, Chapter VII: the publisher's page refuses access.
- Hall, Theorem 15.8, pp. 320–321: paywalled.
- The printed pages 48 and 59–60 of the NIST Handbook: the online DLMF carries no page numbers; the equation numbers were checked.
- The numerical Checks of Layer 3 (ratios `0.31`, `0.48`, `0.20`, `0.54`) and of Layer 8 (`φ = 1/(t + 3)`): not recomputed.
- The four Tau Ceti paths that *Scope and ownership* says are formalized: not at the pinned commit.

## Source issues

- none

## For the human reviewers

- Not tested: Olver's book carries 39 of the README's 59 locators and could not be read, so neither the wording nor the arrangement was compared with it.
- Arrangement, from the README's own locators: Layers 1, 3, 4, 5 cite Olver Ch. 11 §§2, 3, 6, 7 in that order and Layers 6, 7 cite Ch. 13 §§7, 8–9; Layers 4–7 are mutually independent, so their order is not forced.
- Licence: the README credits lean-CKMA (the pull request author's project, Apache 2.0) for design ideas and says nothing there is formalized; I did not open that repository.
