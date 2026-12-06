# Review of SemilinearWaveEquations (pull request #3812 at 58565f9)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 1109 changed lines since `5c47048`. Accepted: no finding. I recomputed every constant, exponent and identity of the new Layers 9–11 (the Morawetz constant `4(p + 1)/((d − 1)(p − 1))`, the conformal law, the Strauss polynomial identities, `κ_d`, the exponents of the weighted estimates) and read Ginibre–Velo 1987 I–II, Georgiev–Lindblad–Sogge and Yordanov–Zhang at the cited places; the two corrections the README makes to proofs in the last two sources are right. There are two small corrections, two format notes and one question, none blocking; ten of the newly cited sources could not be read legally, which is for the humans to weigh.

## C01 — The Lean statement of §11.3 keeps only the existence of a weak solution in `L^{p+1}`, although the weighted bound and the uniqueness are statable with the definitions already in the file

Georgiev, Lindblad and Sogge's theorem is a statement about a class: the weighted bound `(1 + |t² − |x|²|)^γ u ∈ L^{p+1}` is what the iteration controls, and the uniqueness of §11.3 is the README's own addition. `exists_isWeakSolution_of_straussExponent_lt` (`Suggested.lean`, line 510) states neither, so an implementer who proves it has not been asked for the part of §11.3 that is new. The README and the module docstring say so openly, which is why this is not a finding.

Both clauses elaborate at the pins with `IsWeakSolution` as it stands: I added `∃ γ, 1 / (p * (p + 1)) < γ ∧ γ < ((finrank ℝ E - 1) * p - (finrank ℝ E + 1)) / (2 * (p + 1)) ∧ …`, the bound `∫⁻ z in Ici 0 ×ˢ univ, ‖(1 + |z.1 ^ 2 - ‖z.2‖ ^ 2|) ^ γ * Function.uncurry u z‖ₑ ^ (p + 1) < ⊤`, and uniqueness almost everywhere among weak solutions `w` with `∀ t x, R + t < ‖x‖ → w t x = 0` and the same bound, to a copy of the file, and it elaborated with `sorry` as its only warning. The theorem would then test §11.3 as written.

## C02 — The module docstring names the headline theorems it does not state without saying what each lacks

The docstring (lines 49–53) lists §9.3, §9.4, §10.1, §11.2 and the rest of §11.3 as having "no Lean statement here". For the two that the Summary gives as headline theorems, a reader cannot tell whether the statement is missing a carrier or was left out. Two clauses would settle it: §9.3 needs Ginibre and Velo's space `X_e = (L^{2*} ∩ Ḣ¹) ⊕ L²` and their solution class, and §9.4 the completion `𝔉` of the free solutions in the `F`-norm; neither exists at the pins. (The decay `|u(t, x)| ≤ C|t|^{−3/2}` of §9.4 for Schwartz data is statable with `IsClassicalSolution`, if a Lean statement of §9.4 is wanted.)

## N01 — The contracts give a line number after each new library declaration

"From Mathlib" and "From Tau Ceti" add `…HaarToSphere.lean:52`, `…Integral.lean:196`, `…Bochner/Basic.lean:1232`, `…Lebesgue/Add.lean:237`, `…FourierTransform.lean:353` and `MaximalFunction.lean:125`, `:439`, `:475`. All eight are right at the pins, but a line number drifts with the next commit; the name and the file identify the declaration.

## N02 — Untouched text: `README.md`, §5.2 (line 762) and the reference list (line 2201) give Theorem 1.6 of Shatah–Struwe 1993 two page ranges

"Theorem 1.6, p. 511" in §5.2 and "Theorem 1.6 (pp. 511–512)" in the references, as the previous review noted; one of the two would do. For a separate pull request.

## Questions for the author

- §10.1 (lines 1458–1460) says that Georgiev, Lindblad and Sogge give the fundamental solution "citing Hörmander's *The Analysis of Linear Partial Differential Operators I*, Theorem 6.2.1". In the arXiv version (math/9912206v1; GLS1997 lines 349–357 and 1053–1055) the formula comes with a footnote defining `χ_+` and no citation, and the bibliography has only Hörmander's *Fourier integrals I* and volumes III–IV of the book. Is the citation in the printed article? I could not read the printed pages.

## Previous findings

The previous review, of an earlier pull request at `aab96b2`, had no finding. Its format note (Theorem 1.6 of Shatah–Struwe 1993 with two page ranges) is not repaired: "1993, Theorem 1.6, p. 511, for `d ≤ 7`" against "Theorem 1.6 (pp. 511–512)". The text is untouched and unaffected by this change: N02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §9.1 Morawetz constant | multiplier `2Mu`, `M = ∂_r + (d − 1)/(2r)` | bulk `(d − 1)((p − 1)/(p + 1))∫∫\|u\|^{p+1}/r`; two boundary terms `≤ 2E` each; so `4(p + 1)/((d − 1)(p − 1))`; `d = 3`: `2(p + 1)/(p − 1)` | sound | none |
| §9.1 mass and dropped terms | `m²` term; `g_a` | `m²Re∫ū(∂_r u + (d − 1)u/(2r)) = 0`; `Δg₁ = −15a⁴(r² + a²)^{−7/2}` (`d = 3`), `−3(r⁴ + 4a²r² + 8a⁴)(…)^{−7/2}` (`d = 4`), `≤ 0` for `d ≥ 5` | sound | none |
| §9.1 Checks | `‖Mu‖²`; Hardy; `g₁`; scaling | `‖∂_r u‖² − ((d − 1)(d − 3)/4)∫\|u\|²/r²`; constant `4/(d − 2)²`; `((d − 1)r² + da²)/(r² + a²)^{3/2}`; factor `λ^{2+4/(p−1)−d}` both sides | sound | none |
| §9.1 range `d ≥ 7`, `p > d/(d − 3)` | `d/(d − 3) < p*` | `d(d − 2) < (d + 2)(d − 3)` iff `d > 6` | sound; (4.34) not read | none |
| §9.2 charge and law (sampled) | expand `Q`; `W`; `t²` coefficient | cross term `−d(d − 1)‖u‖²` plus `(d − 1)²‖u‖²` leaves `−(d − 1)‖u‖²`; `W = (d + 3 − (d − 1)p)/(p + 1)`; `2E` | sound | none |
| §9.2 decay (sampled) | `l = 2*`, `l = 2`, `l = p + 1` at `p_conf` | rates `(d − 1)/d`, `0`, `2/(p + 1)` (the potential part of `Q`); Proposition 4.1: `n ≥ 3`, `2 ≤ l ≤ 2*`, data in `Σ` | sound; GinibreVelo1987I lines 841–852 | none |
| §9.2 Part II thresholds | abstract | `p₂(3) ≈ 2.686`, `p₂(4) ≈ 2.165` | as printed; GinibreVelo1987II line 37 | none |
| §9.3 Checks | (A1)(a) for the model; pure power | `p₁ − 1 ≥ 4/(d − 2) ≥ p₂ − 1` on `\|z\| ≤ 1`, `≥ 1`; `((p − 1)/(p + 1))λ\|z\|^{p+1}` | sound; propositions not read | none |
| §10.1 `φ₁`, Radon, `κ_d` | `d = 3`; `1_{B(0,1)}`; `d = 2, 4, 6` | `c₃ = 1/2`, `4π sinh r/r`; `π(1 − ρ²)`; `κ₂ = 1/(2π)`, `κ₄ = −1/(4π²)`, `κ₆ = 3/(8π³)` by both formulas | sound | none |
| §10.1 functionals and ODE lemma | `F₁`; `r = 1`, `q = d(p − 1)` | `F₁″ = −2F₁′ + ∫\|u\|^pψ₁`; lemma needs `(d − 1)(p − 1) < 2` | sound | none |
| §10.2 blow-up below `p₀(d)` | exponents; `d = 3`; `f = 0` | `a − 2 = (d − 1)(1 − p/2)`; `(p − 1)a − (q − 2) = −γ_d(p)/2`; `−p² + 2p + 1`; `F₁(1) ≥ ½(1 − e^{−2})∫gφ₁ > 0` | sound | none |
| Strauss exponent | `d = 2, 3, 4`; `γ_d` at `2`, `2d/(d − 1)`, `(d + 3)/(d − 1)`, `(d + 1)/(d − 1)` | `(3 + √17)/2`, `1 + √2`, `2`; `2(d − 4)`, `2(d − 1)`, `8/(d − 1)`, `−2` | sound | none |
| §10.3 at `p₀(d)` | `d = 4`; regularity of `\|s\|^{p₀}` | `p = 2`, `a = 2`, `q = 4`, `(p − 1)a = q − 2`; `p₀(3) ≈ 2.41`, `p₀(2) ≈ 3.56 > 2` | sound; Schaeffer not read | none |
| §10.4 one dimension (sampled) | `G`; sup bound; Jensen | `G = (1 − m²)x²/2 − \|x\|^{p+1}/(p + 1) ≤ x²/2`; `‖f‖_∞² ≤ ‖f‖₂‖f′‖₂`; `w″ ≥ (2(t + R))^{1−q}\|w\|^q`, lemma: `q − 1 > q − 3` | sound; Cazenave–Haraux, Kato not read | none |
| §11.1 two dimensions (sampled) | (H1) for `\|s\|^p`; gluing at `t = 0` | `C³` for `p > 3`, `p₀(2) ≈ 3.56`; `u`, `∂_t u = εg`, `∂_t²u = Δ(εf) + \|εf\|^p` agree from both sides | sound; Glassey not read | none |
| §11.2 statement and exponents | `q = 2(d + 1)/(d − 1)`, `q = 2`; Tataru | `d(1/2 − 1/q) − 1/2 = 1/q`; `−1/2`, `1/2`; `1/p′ − 1/p = 2/(n + 1)`, `a = b` | sound; GLS1997 lines 107–112 | none |
| §11.2 cuts in Proposition 2.1 | `t = 1/2`, `\|x\| = 1/4`, `s = 1/8` | source's cut: distance to the cone `1/8 − \|y\| = O(T^{−2})`; README's: `t/2 − 2s ≥ 1/8`; rest `t − s + \|x − y\| ≥ 1/4 − 1/32` | README right | none |
| §11.2 kernel bound | homogeneity; radial integral | degree `−(d − 1)/2`; `∫_{1/\|x\|}^∞\|∂_r b(r\|x\|)\| dr ≤ 1`; total `C(1 + \|y\|)²/\|y\|` | sound | none |
| §11.2 determinant in (2.4′) | `det(−I ∓ ŷξ̂ᵀ)` | `(−1)^d(1 ± ⟨ŷ, ξ̂⟩)`; `\|∇_ξφ_±\| ≥ t/2 − τ ≥ 1/4 − 1/32` near `ξ̂ = ∓ŷ` | sound | none |
| §11.3 (sampled) | range of `γ`; Hölder; `α₀` | nonempty iff `γ_d(p) > 0`; `q = p + 1 ≤ 2(d + 1)/(d − 1)` iff `p ≤ p_conf`; `‖W^{pγ}\|u\|^p‖_{(p+1)/p} = ‖W^γu‖^p_{p+1}`; `γ_n(α₀) = 0` | sound; GLS1997 lines 67–74, 128–181 | none |
| §11.3 weak formulation | integrate by parts in `t` | `∫_0^∞ uφ_tt = −fφ_t(0) + gφ(0) + ∫u_ttφ`: the signs of the data terms | sound | none |
| Lean: the nine new theorems | elaborated types; one tactic each | casts `↑(finrank ℝ E) − 1` real in every bound; `simp`, `rfl`, `intro; simp` close none | sound | C01 |

- Source locators checked against the text: 31 (GinibreVelo1987I 7, GinibreVelo1987II 1, GLS1997 17 in the arXiv version, YordanovZhang2006 6 in the arXiv version); the printed page numbers of the last two were not read.
- Library declarations opened at the pins: 8, all at the lines the contracts give (`MeasureTheory.Measure.toSphere`, `ConvexOn.map_integral_le`, `MeasureTheory.integral_mul_le_Lp_mul_Lq_of_nonneg`, `MeasureTheory.lintegral_liminf_le`, `fourier_gaussian_innerProductSpace` for `0 < b.re`, `TauCeti.maximalFunction`, `TauCeti.lintegral_rpow_maximalFunction_le`, `TauCeti.eLpNorm_maximalFunction_le`).
- Cross-roadmap citations resolved on main: DispersiveHarmonicAnalysis §1.2, §6.1 (the sphere form `∫_{B(x₀, R)}|E_σ g|² ≤ CR‖g‖²` is there) and §8.2; PseudodifferentialOperators §5.3 (Stein's analytic-family interpolation); SpecialFunctionsHigherSpheres §1.2 (Haar image and polar-angle density, `c_n` as quoted); PDE §2.1.
- Record: the 8 layers of the README at the merge base keep their ids and subjects; 3 are added. §4.1's sentence on the critical case in every dimension is now the stronger §9.1, with a pointer in §4.1; no item is lost. No heading or Lean declaration is removed.
- Dependency check: `depcheck: 50 roadmaps, 242 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changes outside the folder.
- Elaboration of `Suggested.lean`: 27 `sorry` warnings and nothing else; no `set_option`. `#check @name` on every declaration: the theorems keep all their binders; `straussExponent`, like `criticalPower`, keeps only what its type mentions, which changes no statement. All automatic checks passed.
- Title and description read against the head: no sentence is contradicted; the three layers, the suppliers and the twelve declarations are as described.
- Overlap check: read CriticalDispersiveScattering, NonlinearSchrodingerEquations, SolitaryWavesAndBlowUp, DispersiveHarmonicAnalysis, PDE, FourierRestrictionSpacesAndKdV; nothing shared. Their Morawetz estimates are interaction estimates for the Schrödinger equation, the "Strauss exponent" of NonlinearSchrodingerEquations is the Schrödinger one, and DispersiveHarmonicAnalysis §5.2 owns the decay of `σ̂` and excludes stationary phase in several variables, which §11.2 states.

Source independence: changed passages only; 9 passages compared with 3 sources (GinibreVelo1987I, GLS1997, YordanovZhang2006), none shared; of about 118 locators the change adds, GLS1997 has the largest share, 27; contents compared with GLS1997 (sections 1–4 against §11.1–§11.3): independent, since §11.2 gathers its sections 2–4 with four inputs of its own and §11.3 is its section 1. Sogge's *Lectures*, which has as large a share of the whole README, could not be read.

Research link: Layers 9–11 state Ginibre–Velo's conformal decay (1987) and energy-space scattering (1989), Morawetz–Strauss (1972), and the Strauss conjecture: Glassey (1981), Sideris (1984), Schaeffer (1985), Georgiev–Lindblad–Sogge (1997), Tataru (2001), Yordanov–Zhang (2006), Zhou (2007). "Downstream consumers" names lifespan estimates and exterior domains. Rests on the README and four sources read.

## Not verifiable

- Ginibre–Velo, *Comm. Math. Phys.* 123 (1989) (§9.1, §9.3): the open archive refused the request; §9.1 was checked by computation, §9.3's propositions were not.
- Morawetz–Strauss 1972 (§9.4), Sideris 1984, Schaeffer 1985, Zhou 2007 (§10.1–§10.3), Kato 1980 and Cazenave–Haraux (§10.4), Glassey, *Math. Z.* 177 and 178 (§10.2, §11.1), Lindblad–Sogge 1996 and Tataru 2001 (§11.2–§11.3): paywalled or no legal copy; their statements were checked by computation only, as the table says.
- The printed pages of Georgiev–Lindblad–Sogge and of Yordanov–Zhang: only the arXiv versions were read. In the arXiv version Yordanov–Zhang's Lemma 2.2 is stated for all `t ≥ 0`, where the README reports `t ≥ t₀ > 0` from p. 365 of the print.
- The Tau Ceti declarations the contract names at a revision newer than the pin (untouched text) were not opened.

## Source issues

- **Gap** in GLS1997 at the proof of Proposition 2.1 (arXiv:math/9912206v1, pp. 8–9; printed pp. 1299–1300): the source says the fundamental solution is bounded for forcing at rescaled times up to 1/8, and that the time difference is then bounded below; it should cut earlier, at 1/16, since at time 1/8 the distance to the cone can be of order `T^{−2}`; affects the proof.
- **Misprint** in GLS1997 at footnote 1 of the proof of Proposition 2.1 (arXiv:math/9912206v1, p. 8): the source says the distribution `χ_+^z` is normalized by `Γ(z)`; it should be `Γ(z + 1)`, which gives Poisson's constant `1/(2π)` for `n = 2`; affects nothing.
- **Misprint** in GLS1997 at the proof of Proposition 2.1, after (2.4′) (arXiv:math/9912206v1, p. 10): the source says the mixed Hessian determinant is `−1 ∓ ⟨y/|y|, ξ/|ξ|⟩`; it should be `(−1)^n(1 ± ⟨y/|y|, ξ/|ξ|⟩)`; affects nothing.
- **Gap** in YordanovZhang2006 at Lemma 2.2 and (2.5′)–(2.6) (arXiv:math/0404055v1, p. 4): the source says the lower bound holds from time zero with a constant given by the integral of the initial position alone; it should start at a positive time and use the integral of position plus velocity, since the position may vanish; affects the proof.

## For the human reviewers

- Not tested: ten sources the change cites (Ginibre–Velo 1989, Morawetz–Strauss, Glassey twice, Sideris, Schaeffer, Zhou, Kato, Cazenave–Haraux, Lindblad–Sogge 1996, Tataru) could not be read legally; `README.md` §9.3, §9.4, §10.3 and §11.1 rest on them.
- Not tested: Sogge's *Lectures*, with as large a share of the README's locators as any source, could not be read; wording and arrangement of the untouched layers were not compared with it.
- Licence: "From Tau Ceti" in `TauCetiRoadmap/SemilinearWaveEquations/README.md` (untouched) names declarations at a Tau Ceti revision newer than the pin; they are not in the pinned library.
