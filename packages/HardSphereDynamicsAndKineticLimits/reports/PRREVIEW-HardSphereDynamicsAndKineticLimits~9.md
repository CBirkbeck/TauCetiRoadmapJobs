# Review of HardSphereDynamicsAndKineticLimits (pull request #8428 at da80ac9)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 75 changed lines since `5006ff2`. The change adds two supplier sections, §9.7 (Maxwellians of every mass and local Maxwellians) and §10.6 (collision increments and the hard-sphere collision measure); every identity, Check and source locator in them was recomputed or read at its locator, and the head is the one the previous review read. Accepted with no finding; there are two small corrections (no downstream-consumer entry for the roadmap that uses the new sections, and, in untouched text, source locators given as line numbers of a text extraction) and two format notes, none blocking. Nothing is left for a human to decide.

## C01 — The Downstream consumers list names no roadmap that uses §9.7 or §10.6

A reader of this roadmap cannot tell for which roadmap the two new sections were written, or that changing them affects another text. The list under `## Downstream consumers` (lines 1008–1015) cites §9.1 and §§10.2–10.3 for a Boltzmann-equation roadmap and §§9.3, 10.1 for a fluctuation roadmap, and no entry names §9.7 or §10.6. FluidMechanicsAndKineticTheoryDictionary, which the same pull request adds, cites both: its Conventions (Maxwellians) and its §§6.1, 6.2 and 6.8 use §9.7, and its §§6.1 and 6.5–6.7 use §10.6. One entry at the end of the list would do, for example: "FluidMechanicsAndKineticTheoryDictionary takes its Maxwellians of every mass and its hard-sphere collision measure and increments from §§9.7 and 10.6."

## C02 — Untouched text: README.md, §§1.1–10.4, cite sources by line numbers of a text extraction

Some two dozen locators in the text that is on `main` have the form "GST2013 line 833", "BGSS2023 lines 125–131" or "DengHaniMa2024 lines 157–163" (for example in §1.1, line 43, and §2.1, line 120). A reader holding the arXiv or published version cannot find a place from such a number, since it counts lines of one extraction of the PDF. The pull request did not write these and its sections do not depend on them; a separate pull request would replace each by the source's own number (for instance GST2013 §4.1 and (4.1.2) for the scattering law, BGSS2023 (1.1.2)), keeping the equation numbers that already stand beside some of them. The two new sections cite by equation number only.

## N01 — The new sections reuse letters the Conventions fix for other objects

§9.7 (line 826) writes the mass as ρ, which the Conventions (line 25) and §9.6 (`0 < ε < ρ`) use for the injectivity radius; §10.6 (line 959) calls the collision measure μ, the fugacity of the Conventions and of §§10.1–10.5; and `span{1, v_1, …, v_d, |v|²}` in §10.6 (line 969) uses `v_1, …, v_d` for coordinates next to `v_1, v_2` for the two particles' velocities. Another letter for the mass, a subscripted name for the collision measure and coordinates written `v^{(1)}, …, v^{(d)}` would each remove one ambiguity.

## N02 — Two Needs lines could name what the statements rest on

§9.7's moment bullet (line 833) takes the mean and the covariance of the Gaussian law from §9.1, which identifies the law but states neither; they are Mathlib's `ProbabilityTheory.integral_id_multivariateGaussian` and `ProbabilityTheory.variance_eval_multivariateGaussian` (`Mathlib/Probability/Distributions/Gaussian/Multivariate.lean`), which could stand on the Needs line (line 851). §10.6's collision measure is built on the measure `μ_X` of a position space, so its Needs line (line 998) could name §1.1.

## Previous findings

The previous review read this same head and accepted it with no finding. Its small correction (the missing consumer entry) and its two format notes are not acted on at this head, which is unchanged; they are C01, N01 and N02 above.

## Verified sound

| Statement | Instances tried | Values computed (roadmap / check) | Result | Change |
|---|---|---|---|---|
| §9.7 definition, Check 1 | d = 1, ρ = 2, β = 1, u = 0, v = 0 | `2/√(2π) = 0.797885` = 2 × 0.398942; mass 2 | holds | none |
| §9.7 moments, Check 4 | d = 3, ρ = 2, β = 2, u = e₁ | trace of covariance d/β = 3/2; `2(1 + 3/2) = 5`; `dβ` variant `2(1 + 6) = 14` | holds | N02 |
| §9.7 ρ = 0 | zero function | `0 · M_{β,u} = 0` for every β > 0, u | holds | none |
| §9.7 collision invariance, log in span | ρ > 0 | `ρ²` on both sides; `log ρM = c + β⟨u,v⟩ − β|v|²/2` | holds | none |
| §9.7 Check 3 (sum of Maxwellians) | d = 2, v = e₁, w = 0, ω = (1,1)/√2 | f(v) = 0.096532 + 0.117100 = 0.213632; f(0) = 0.477465; product 0.102002; f(v') = f(w') = 0.123950 + 0.193065 = 0.317015; square 0.100498 | holds | none |
| §10.6 Δψ, Check 1 | same v, w, ω; ψ = `|v|²`, `v_1²` | σ = ((½,−½),(½,½)); 0; `¼ + ¼ − 1 = −½`; at the Θ image `1 + 0 − ¼ − ¼ = +½` | holds | none |
| §10.6 collision measure against BGSS2023 | (1.2.2), printed p. 4; (1.3.6), printed p. 6 | (1.2.2) has `((w−v)·ω)_+` with `δ_{y−x}`: the disintegration; (1.3.6) has `((v₁−v₂)·ω)_+`: image under ω ↦ −ω | holds | none |
| §10.6 swap and Θ | swap `(z₁,z₂,ω) ↦ (z₂,z₁,−ω)`; Θ | swap: `⟨v₁−v₂,−ω⟩_+ = ⟨v₂−v₁,ω⟩_+`, Δψ unchanged since `σ_{−ω}(v₂,v₁)` is the swap of `σ_ω(v₁,v₂)`; Θ: kernel fixed, Δψ ↦ −Δψ | holds | none |
| §10.6 weak form in increments | from the ¼-form of §10.2 | `−¼∫B g'g'_*Δψ + ¼∫B g g_*Δψ`; Θ turns the first into `+¼∫B g g_*Δψ`; sum `½∫B g g_*Δψ` | holds | none |
| §10.6 loss rate | d = 2, k = (0.3, −1.1); d = 1 | `ω₁|k| = 2 × 1.140175 = 2.280351`; d = 1: counting measure gives `|k| = ω₀|k|` | holds | none |
| §10.6 Check 2 (sign) | `F = ⟨v₂−v₁,ω⟩h` | `∫F dμ = ∫⟨·⟩_+ h dμ > 0`; `F(−ω) = −F`; `|F|` even in ω | holds | none |
| §10.6 Check 3 (d = 1) | ω = ±1 | `σ(v,w) = (v−(v−w), w+(v−w)) = (w,v)`; at x₁ = x₂ every Δψ = 0 | holds | none |
| Downstream consumers | lines 1008–1015 | §9.7, §10.6 in no entry; the dictionary cites them in 7 places | omission | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| FluidMechanicsAndKineticTheoryDictionary Conventions | HardSphereDynamicsAndKineticLimits §9.7 | yes | yes: `ρM_{β,u}`, β = 1/T | its witness 0.79788 agrees with §9.7 Check 1 |
| FluidMechanicsAndKineticTheoryDictionary §6.1 | HardSphereDynamicsAndKineticLimits §§9.7, 10.6 | yes | yes: log-span, Δψ, measure on pairs | read there in the σ-representation |
| FluidMechanicsAndKineticTheoryDictionary §6.2 | HardSphereDynamicsAndKineticLimits §9.7 | yes | yes | none |
| FluidMechanicsAndKineticTheoryDictionary §6.5 | HardSphereDynamicsAndKineticLimits §10.6 | yes | yes: Δψ and `μ_{z₁}` | none |
| FluidMechanicsAndKineticTheoryDictionary §6.6 | HardSphereDynamicsAndKineticLimits §10.6 | yes | yes: μ on pairs; integrand even in ω, so the sign of (1.3.6) is immaterial | none |
| FluidMechanicsAndKineticTheoryDictionary §6.7 | HardSphereDynamicsAndKineticLimits §10.6 | yes | yes: increment at fixed (t, x) | none |
| FluidMechanicsAndKineticTheoryDictionary §6.8 | HardSphereDynamicsAndKineticLimits §9.7 | yes | yes: Maxwellians of every mass | none |

- Changed passages: §9.7 (README lines 824–851) and §10.6 (lines 954–998); 75 insertions, no deletion; no layer or old heading changed; each id is the next free one at the end of its layer; no record line; no list line added; no hidden text in the added lines; `Suggested.lean` unchanged. The new sections cite no other roadmap.
- Source locators read at the text: BGSS2023 (1.2.1)–(1.2.3) (line 292–312), (1.3.4)–(1.3.7) (line 414–441); GST2013 (2.2.5) (line 489–492). Both locators of §10.6 are given already by §10.2 or by the consumer's §6.6. Of the seeded sample, 10.6 lies in the change; 2.1 and 2.2 were read as what it rests on.
- Library declarations opened at the pin: `integral_id_multivariateGaussian`, `covarianceBilin_multivariateGaussian`, `variance_eval_multivariateGaussian` in `Mathlib/Probability/Distributions/Gaussian/Multivariate.lean`. No "Maxwellian" in the pinned Mathlib or Tau Ceti.
- Duplication by object: "Maxwellian", "local Maxwellian", "collision measure", "collision increment" searched on main and at the open heads: only this roadmap and the consumer of the same pull request, which owns general kernels and cites §10.6 for hard spheres.
- Automatic checks: all passed, none set aside. Dependency check: `depcheck: 110 roadmaps, 501 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 5006ff29e224`. No change outside the three folders of the pull request. Fingerprints: no unit changed.
- Elaboration: `lake env lean` on `Suggested.lean`: 11 `declaration uses sorry` warnings, nothing else. The file is unchanged, so headlines and padding stand as on `main`.
- Pull request text: it names §9.7 and §10.6 as supplier additions and says nothing else in this folder changes; the head agrees.
- Filed text: none found.

Downstream use: the noise covariance `½∫ f(z₁)f(z₂) Δh₁ Δh₂ dμ` of BGSS2023 (1.3.5), as FluidMechanicsAndKineticTheoryDictionary §6.6 writes it, 4 clauses: Δh → §10.6; μ on pairs → §10.6 (sign settled by its ω ↦ −ω bullet); f → §10.3; scattered velocities → §2.1.

Overlap check: read ClassicalErgodicTheory, RandomPerceptrons, HamiltonianSystems, PointProcesses, MathematicalBilliards, RelativisticQuantumFieldTheory, NBodyProblemAndCentralConfigurations; nothing shared. FluidMechanicsAndKineticTheoryDictionary uses Maxwellians of every mass and the hard-sphere collision measure, owned here (§§9.7, 10.6) and cited there.

Source independence: changed passages only: 12 passages of §§9.7 and 10.6 compared with 2 sources (GST2013 (2.2.5); BGSS2023 (1.2.1)–(1.2.3), (1.3.4)–(1.3.7)), none shared beyond the formulas; no layer added, removed or reordered, so the arrangement was not compared; largest share GST2013, not recounted.

Research link: §10.6's collision measure and increment are those in which Bodineau, Gallagher, Saint-Raymond and Simonella (2023) write the noise covariance of the fluctuating Boltzmann equation ((1.3.5)–(1.3.7)); §9.7 is the Maxwellian of density ρ of Gallagher, Saint-Raymond and Texier (2013), (2.2.5). Rests on the two sources, both read.

Scope: mainstream mathematics — BGSS2023 is Ann. of Math. 198 (2023), no. 3, 1047–1201, and GST2013 is EMS Zurich Lectures in Advanced Mathematics (EMS Press). Both venues were verified on Crossref. The added §§9.7 and 10.6 are GST2013 (2.2.5) and BGSS2023 (1.2.2), (1.3.6)–(1.3.7). No cited author matches the pull request's author.

## Not verifiable

- The numbering of (1.3.6) and (2.2.5) in the published versions: only the arXiv versions the README cites were read.
- Alexander1976, Lanford1975 and the other uncertified sources were not read; the new sections cite none of them.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
