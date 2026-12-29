# Review of PeriodAndActionIntegralsOfPotentialWells (pull request #9998 at 33782e5)
**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement of the five layers was recomputed (degenerate cases, constants, both directions of the equivalences) and every numerical Check was reproduced; `Suggested.lean` elaborates at the pins with `sorry` as its only warning and no sorried theorem closes with one tactic. There are two small corrections (missing source locators; the Summary's sentence on the constant term at a separatrix says more than §3.2 states for the period) and two format notes, none blocking. For the human reviewers: none of the four cited books could be read legally, so their three page locators and the wording are unchecked, and the README names the author's own repository as prior formalization.

## C01 — Most targets carry no source locator, including classical ones that textbooks state

A reader cannot tell which statements are taken from the literature and which are derived here. The README has four locators in all (Landau–Lifshitz §12 in §4.1, Gorenflo–Kilbas–Mainardi–Rogosin §7.4 in §4.3, Davidson §4.3 in §5.2, Arnold–Gusein-Zade–Varchenko Chapter 7 under "Beyond this roadmap"). Sections 1.1, 1.2, 2.1–2.4, 3.1–3.3, 4.2, 4.4 and 5.1 cite no source, although several of their statements are standard: the small-oscillation limit `2π/√k` and the first correction of §3.1, `J′ = T` of §2.3, the logarithmic divergence of §3.2, the determination of the width by Abel's fractional integration (stated for wells, for instance, in Guillemin–Wang, *J. Differential Geom.* 91 (2012), §4, around (4.4)–(4.6), which I read).

Where a source states the result, add its locator at the claim; where the statement or its generality is the roadmap's own (the measure-space form of §1.2 with weights, the class `C^n` statement of §2.2, the constant of §3.2 for class `C³`, the precise condition of §4.4), one clause saying that it is derived here from the cited sections would do. I recomputed each of these and found them correct, so nothing rests on this.

## C02 — The Summary gives the period at a separatrix a constant term that §3.2 states only for the one-sided integral

The third bullet of the Summary (line 21) says that "the period diverges logarithmically as the energy tends to that maximum, and the constant term is given by a convergent integral that is the same for the two sides of the separatrix". In §3.2 the constant `C` and the two sides belong to the integrals of `(V ∓ ε)^(−1/2)` over `[0, L]` (the target named `tendsto_integral_inv_sqrt_add_log`); the statement about the period of a well, "Divergence of the period" (line 339), gives only `T(E) = κ^(−1/2) log(1/(E₁ − E)) + O(1)`, and above the maximum there is no well and no period. So the Summary's sentence about the period is stated by no layer, and the period form has no Lean name, though it is statable with `wellPeriod`.

Either replace `O(1)` in that bullet by the constant that the first bullet gives (the sum of `√2·C` for the end at the maximum and the convergent remainder, with `o(1)`), and say that the second side is the integral beyond the maximum; or reword the Summary to speak of the integral. Both follow from what §3.2 already proves: with `V = E₁ − U`, `ε = E₁ − E` and `k = κ`, `√2·(2κ)^(−1/2) = κ^(−1/2)`, which I checked on the pendulum (`2 log(32/ε)` against `4K`: 34.562493 and 34.562497 at `ε = 10⁻⁶`).

## N01 — The Lean semicontinuity statement has no `0 < α`, the README's has

`lowerSemicontinuous_sublevelPowerIntegral` takes any real `α`, while §1.1 defines `J_α` for `α > 0`. The Lean statement is still true (for `α ≤ 0` the integrand is `0` or a nonnegative function to which the same Fatou argument applies), so this is only a difference of generality; add `(hα : 0 < α)` or say in §1.1 that semicontinuity needs no condition on `α`.

## N02 — Form of `Suggested.lean`

The module docstring is headed "suggested statements" and does not say which headline statements are absent from the file; the section comments for Layers 2 and 3 ("wells", "the bottom and the separatrix") differ from the README's layer titles ("regular energies", "critical energies"); the header imports all of Mathlib. The three proved lemmas (`eWellPeriod_eq_sublevelPowerIntegral`, `wellPeriod_eq_toReal`, `ofReal_wellPeriod`) compare definitions and ask an implementer for nothing; the docstring already marks them as interface lemmas, which is enough.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 composition | `μ = δ₀ + 2δ₁`, `U = x`, `α = β = 1/2`, `E = 3`; general Tonelli + Beta | LHS `π⁻¹(π + 2π) = 3`; RHS `μ{x<3} = 3`; kernel `B(α,β)/(ΓαΓβ) = 1/Γ(α+β)` | holds | none |
| 1.1 semicontinuity, derivative | `U = 0`, `μ(X)=1`; density `x⁻²` on `(−∞,−1)`; `α ≤ 0` in Lean | `J₁ = 1_{E>0}` lsc, not usc; `J₁(E) = 1/|E|`, `J₂ = ∞`; `Γ(−1/2) < 0` gives `J = 0` | holds | N01 |
| 1.2 determination (headline 1) | `x` and `1−x` on `(0,1)`; `w = 1/u`, `U=x`, `V=2x`; non-σ-finite `μ` | same `J_α`; both integrals `∞` yet `z` vs `z/2`; hypotheses make `μ` σ-finite on `{U<E₁}` | holds; s-finiteness not needed | none |
| 2.1 turning points | `|x|`; `x⁴/4`; `1 − cos x` on `(−π,π)` | `x± = ±E`; `x₊ = (4E)^(1/4)`; energies `(0,2)` | holds | none |
| 2.2 `T = √(2π) J_(1/2)`, finiteness | `Γ(1/2) = √π`; `U = 1+(x−1)³` at `E=1` | `√2∫ = √(2π)·π^(−1/2)∫`; integrand `(1−x)^(−3/2)`, `T(1) = ∞` | holds | none |
| 2.2 class `C^n` (headline 2) | substitution `u = E − (E−U(c))σ²`; `x⁴/4`; `|x|` | `2√(E−U(c))∫₀¹ g dσ`, `g ∈ C^n`; `5.244115 E^(−1/4)`; `4√2 E^(1/2)` | holds | none |
| 2.3 `J′ = T`, `∂J/∂s = −T_f` (headline 2) | `x²/2 + 0.3x³ + 0.2x⁴`, `E = 0.4`; `kx²/2` | `T = 5.764135`, difference quotient `5.764135`; `−T_f = −1.125283`, quotient `−1.125283`; `J = 2πE/√k` | holds | none |
| 2.4 least period, comparison | `radialPeriod 1 V 0 E` unfolded; constant solution `x = 1` at `E = 1` | `2∫dr/√(2(E−V)) = √2∫dr/√(E−V)`; no least period at the non-regular energy | holds | none |
| 3.1 bottom, analyticity (headline 3) | pendulum; quartic example at `e = 10⁻³`; Landau–Lifshitz frequency shift | coefficient `1/8`; `0.075` formula vs `0.073553` measured; `5α²/(6ω⁶) − 3β/(4ω⁴)` both ways | holds | none |
| 3.2 logarithm, both sides (headline 3) | `ky²/2` exactly; `1 − cos y`, `L = 2`; `y²((y−1)²+0.1)` | arcosh/arsinh give `(2k)^(−1/2) log(2kL²/ε)`; `C = 1.595637`, `1.595707`, `1.595566`; `C = 3.653521`, first side `3.653521`, second `3.653355` (error `O(√ε)`) | holds | C02 |
| 3.3 power laws | `cy^p` exactly; `p=4,c=3`; `p=3,c=1`; bottom at `p=2`, `p=4` | `c^(−1/p) p⁻¹ B(1/2, 1/2−1/p)`; `0.996166`; `2.428651`; `2π/√k`; `5.244115` | holds | none |
| 4.1 width formula | constant `T`; quartic example at `E = 0.4`; cubic-flat well at `E=1` | `2√(2E/k)`; width `1.702873`, integral `1.702873`; `T(1) = ∞`, `w(1) = 2` | holds | none |
| 4.2 equivalence (headline 4) | each implication; half parabolas `4x²/9`, `4x²`; `x²` vs `x²+1` | half periods `3π/(2√2) + π/(2√2) = π√2`; widths `2√E` vs `2√(E−1)` | holds, both directions | none |
| 4.3 isochronous wells (headline 4) | parabola; `(ω²/8)(y − 1/y)²`, `ω = 1`; cycloid | `w = (T₀/π)√(2e)`; width `0.894427`, `T = 6.283185` at `E = 0.1, 3`; `τ = π√(R/g)` | holds | none |
| 4.4 prescribed periods | `s^(−1/2)`; `s^(−1/4)`; kernel bound in the route | integral `π`, constant, no well; `w ∝ E^(1/4)`; kernel `≤ 2(E−U)^(−1/2)` in both ranges | holds | none |
| 5.1 ball integrals (headline 5) | `G = 1`; `G = cos`, `φ = 0.8`, `d = 1,2,3` | `(2πφ)^(d/2)/Γ(d/2+1)`; `2.115299`, `4.507281`, `7.873271` on both sides | holds | none |
| 5.2 inversion (headline 5) | `r = a + bφ`; sinusoidal potential, `ψ = 1`; `d = 3` constant | `(a+2by)/(π√(2y))`; `G(ψ) = 0.104423`, `−0.040285`, threshold `0.488644`; `(2π)^(3/2)√π = 2√2π²` | holds | none |

- Source locators checked against the text: 0 of 3 with pages (see Not verifiable); Davidson's §4.3 title confirmed on the publisher's contents page.
- Library declarations opened at the pin: `TauCeti.radialPeriod`, `TauCeti.absRadialMomentum` (`TauCeti/Geometry/Symplectic/Hamiltonian/CentralForce/RadialAction.lean`), `TauCeti.intervalIntegrable_div_absRadialMomentum`, `TauCeti.sub_eq_integral_div_absRadialMomentum` (`.../TurningPoint.lean`), the three oscillation theorems (`.../Oscillation.lean`), `AnalyticAt.intervalIntegral_comp` (`TauCeti/Analysis/Analytic/IntervalIntegral.lean`); the 21 Mathlib names of the `#check` lines elaborate.
- Cross-roadmap citations resolved on main: 12 (FractionalIntegralsAndAbelIntegralEquations §§1.1, 1.2, 2.1, 3.1, Layer 7; EllipticIntegrals §§3.1, 7.7; IntegrableSystems Layer 2, §4.2; TurningPointsAndUniformAiryExpansions §7.1, Layer 7; AsymptoticExpansions §5.8; FluidMechanicsAndKineticTheoryDictionary Layer 6). The two convention factors hold: `semiclassicalAction = ∫√(E−V) = J/(2√2)`, action variable `(1/2π)∮ = J/(2π)`.
- Dependency check: `depcheck: 163 roadmaps, 1129 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/PeriodAndActionIntegralsOfPotentialWells/Suggested.lean`, 22 `sorry` warnings, nothing else. One-tactic probe (`simp`, `rfl`, `exact?`) on a scratch copy: none of the 22 closes. The 34 elaborated signatures were compared with the README; no section binder is lost; the one difference is N01.
- Duplication: no declaration of the pinned Mathlib or Tau Ceti states a target (searched for tautochrone, isochronous, sublevel power integrals, theorems on `radialPeriod`); `metadata.toml` has `topic = "math.CA"`, `core = true`.
- Downstream use: period of class `C^n` and `J′ = T` at a regular energy, 5 clauses: well → `IsWell`; energy → `wellEnergies`; turning points → §2.1; regularity → `deriv U ≠ 0` at both; conclusion → §§2.2, 2.3 (`contDiffAt_wellIntegral`, `hasDerivAt_wellAction`).
- Downstream use: wells with the same periods have the same widths, 4 clauses: two wells, common bottom value → `IsWell`, `h0`; energies → `wellEnergies`; a.e. equality → Lebesgue on `Ioo`; conclusion → §§1.2, 4.1, 4.2 (`wellPeriod_width_tfae`). Downstream use: ball integrals determine `G`, 3 clauses: `d ≥ 1` → `EuclideanSpace ℝ (Fin d)`; continuity → `ContinuousOn`; conclusion → §5.1, FractionalIntegralsAndAbelIntegralEquations §2.1 (`eqOn_of_integral_energy_eq`).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.1 | FractionalIntegralsAndAbelIntegralEquations §1.1 | yes, on main | yes: `I^α_{a+}` with `Γ(α)⁻¹∫(x−y)^(α−1)f` | order `d/2`, `a = 0` |
| 5.2 | FractionalIntegralsAndAbelIntegralEquations §1.2 | yes, on main | yes: semigroup law, at every point when `Re α + Re β ≥ 1` | used as `I^(3/2) = I¹ I^(1/2)` |
| 5.2 | FractionalIntegralsAndAbelIntegralEquations §2.1 | yes, on main | yes: left inverse and injectivity for integrable functions | — |
| 5.2 | FractionalIntegralsAndAbelIntegralEquations §3.1 | yes, on main | yes: `abelSolution` for absolutely continuous data, `0 < Re α < 1` | `α = 1/2` gives the factor `(π√2)⁻¹` |

Overlap check: read BertrandsTheoremAndTheKeplerProblem, TransportTheoremsForMovingDomainsAndLevelSets, CollisionInvariantsAndHTheorem (open), FractionalCalculusAndMittagLeffler and IntegrableSystems (main); nothing shared. Radial periodicity is Tau Ceti's and IntegrableSystems §4.2's, cited here; the derivative of integrals over sublevel sets at regular levels in `ℝⁿ` belongs to TransportTheoremsForMovingDomainsAndLevelSets §4.1 and is a different object from §1.1.

- Filed text: none found.

Source independence: 0 passages compared with the 4 cited sources, none of whose texts could be read legally; largest share: one locator each (Landau–Lifshitz, Gorenflo et al., Davidson, Arnold et al.), 4 locators in all; contents compared with Davidson's and Landau–Lifshitz's public chapter lists: independent, no layer corresponds to a chapter.

Research link: Layer 4 is the inverse problem of Landau–Lifshitz §12 (README §4.1); its Abel inversion for wells is used by Guillemin–Wang (2012), §4, for inverse spectral results (text read); Layer 5 with `d = 1` is the construction of Bernstein–Greene–Kruskal waves (README §5.2, Davidson 1972).

Scope: mainstream mathematics — Landau–Lifshitz, *Mechanics* (Pergamon, 3rd ed. 1976; publisher's page) for the inverse problem; Guillemin–Wang, *J. Differential Geom.* 91 (2012), §4 (read on arXiv) for Abel inversion on wells; Chicone, *J. Differential Equations* 69 (1987) (index record) for period functions; Davidson (Academic Press, 1972; contents page).

## Filed text

Filed text: none found.

## Not verifiable

- Landau–Lifshitz, *Mechanics*, §12, pp. 27–29 (§4.1): no legal copy found; the edition and publisher were confirmed on the publisher's page, the section and pages not.
- Gorenflo–Kilbas–Mainardi–Rogosin, §7.4, p. 187 (§4.3, Abel's problem): the citation resolves only to a paywalled page; the section number and page were not confirmed.
- Davidson, §4.3, pp. 75–76, (90)–(93) (§5.2): no legal copy found; the publisher's contents page confirms that §4.3 treats Bernstein–Greene–Kruskal waves, the pages and equation numbers were not confirmed.
- Arnold–Gusein-Zade–Varchenko, Chapter 7 ("Beyond this roadmap"): paywalled; not opened.
- The Lean project named under "Prior formalization" was not opened; what the README says it proves was not checked.

## Source issues

- none

## For the human reviewers

- Licence: the README's "Prior formalization" names the Lean project lean-plasma (Braams, Apache 2.0, commit `800389f`), whose owner is the pull request's author; `Suggested.lean` was not compared with it.
- Not tested: none of the four cited books could be read legally, so the wording of §§4.1, 4.3 and 5.2 and their three page locators were not compared with the sources.
