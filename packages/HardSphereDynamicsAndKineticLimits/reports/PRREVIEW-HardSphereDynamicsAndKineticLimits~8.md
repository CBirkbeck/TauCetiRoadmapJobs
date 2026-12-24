# Review of HardSphereDynamicsAndKineticLimits (pull request #8428 at da80ac9)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 75 changed lines since `5006ff2`. The change adds two supplier sections, §9.7 (Maxwellians of every mass, local Maxwellians) and §10.6 (collision increments and the hard-sphere collision measure). Every identity, Check and source locator in them was checked; the weak form in increments was also checked numerically. No finding. There is one small correction (no downstream-consumer entry for the roadmap that uses the new sections) and two format notes (clashing letters, and the Mathlib lemmas behind the moments). Nothing is left for a human to decide.

## C01 — The Downstream consumers list names no roadmap that uses §9.7 or §10.6

Someone reading this roadmap cannot tell which roadmap the two new sections were written for, or that removing them would break it. The list at lines 1008–1015 cites §9.1 and §§10.2–10.3 for the Boltzmann-equation roadmap and §§9.3, 10.1 for the fluctuation roadmap, but never §9.7 or §10.6. Meanwhile FluidMechanicsAndKineticTheoryDictionary, which this pull request adds, cites both: its Conventions (Maxwellians), §§6.1, 6.2 and 6.8 cite §9.7, and §§6.1 and 6.5–6.7 cite §10.6. One entry would fix this, for example: "FluidMechanicsAndKineticTheoryDictionary takes its Maxwellians and its hard-sphere collision measure and increments from §§9.7 and 10.6, and its flat tori, scattering, free transport and collision operator from §§1.1–1.3, 2.1, 2.2, 3.4, 8.1, 9.1, 10.2 and 10.3." Optionally, the fluctuation entry (line 1011) could also name §10.6, since BGSS2023 (1.3.5)–(1.3.7) writes the noise covariance with that measure.

## N01 — The new sections reuse letters the Conventions already fix

- §9.7 (line 826) writes the mass as ρ, but the Conventions (line 25) use ρ for the injectivity radius, and this layer writes `0 < ε < ρ` in that sense.
- §10.6 (line 959) calls the collision measure μ, but μ is the fugacity in the Conventions (line 36) and throughout §§10.1–10.5.
- In §10.6 (line 969), `span{1, v_1, …, v_d, |v|²}` uses v_1, …, v_d for coordinates in the same paragraph where v_1, v_2 are the two particles' velocities.

A different symbol for the mass (ϱ or m), a subscripted name for the collision measure (μ_coll, or ν), and coordinates written `v^{(1)}, …, v^{(d)}` would each remove one ambiguity.

## N02 — §9.7's moments rest on Mathlib lemmas that its Needs line does not name

The moment bullet (line 833) derives the mean and the second moment from "the mean `u` and the covariance `β⁻¹ • 1`" of the law of §9.1. §9.1 identifies that law but states neither. Both are Mathlib's `ProbabilityTheory.integral_id_multivariateGaussian` and `ProbabilityTheory.variance_eval_multivariateGaussian` (in `Mathlib/Probability/Distributions/Gaussian/Multivariate.lean`), which could go on the Needs line at 851. GST2013 (2.2.5), which §9.1 already cites, is where the Maxwellian carries the density ρ, so it could serve as §9.7's source line.

## Previous findings

The previous review (of the pull request that added this roadmap, at `621c77c`) accepted it with no finding, small correction or format note, so there is nothing to repair.

## Verified sound

| Statement | Instances tried | Values computed (roadmap / check) | Result | Change |
|---|---|---|---|---|
| §9.7 `ρM_{β,u}`, Check 1 | d = 1, ρ = 2, β = 1, u = 0, v = 0; d = 0 | 0.797885 = 2 × 0.398942; at d = 0, `M ≡ (β/2π)^0 = 1`, mass ρ | holds | none |
| §9.7 moments | d = 3, ρ = 2, β = 2, u = e₁; d = 0 | `2(1 + 3/2) = 5`, dβ-variant 14; mean `ρu = (2,0,0)`; d = 0: `0 = ρ(0 + 0)` | holds (Mathlib mean and variance lemmas) | N02 |
| §9.7 Galilean shift | d = 1, β = 1, u = 1, v = 1 | `M_{1,1}(1) = M_{1,0}(0) = 0.398942` | holds | none |
| §9.7 collision invariance, log in span | `log ρM` expanded | `log ρ + (d/2)log(β/2π) − β|u|²/2 + β⟨u,v⟩ − β|v|²/2`: in `span{1, v, |v|²}` | holds | none |
| §9.7 Check 3 (sum of Maxwellians) | d = 2, `M_{1,0} + M_{2,0}`, v = e₁, w = 0, ω = (1,1)/√2 | f(v) = 0.213632, f(w) = 0.477465, product 0.102002; f(v') = f(w') = 0.317015, product 0.100498 | holds | none |
| §9.7 local Maxwellian measurable | M continuous on (0,∞)×E×E, composed with measurable (β, u) and the identity on v | measurable; β > 0 keeps `(β/2π)^{d/2}` finite | holds | none |
| §10.6 Δψ Check | d = 2, v = e₁, w = 0, ω = (1,1)/√2 | σ = ((½,−½),(½,½)); `Δ|v|² = 0`; `Δv₁² = −½`; at the Θ image, +½ (recomputed) | holds | none |
| §10.6 collision measure sign against BGSS2023 | (1.2.2), printed p. 4; (1.3.6), printed p. 6 | (1.2.2): `δ_{y−x}((w−v)·ω)_+` equals §10.6's disintegration; (1.3.6): `((v₁−v₂)·ω)_+`, image under ω ↦ −ω | holds | none |
| §10.6 disintegration | Tonelli, Dirac at x₂ = x₁ | `∫F dμ = ∫dz₁ ∫∫ F(z₁,(x₁,v₂),ω)⟨v₂−v₁,ω⟩_+ dσ dv₂` | holds (σ-finite factors) | none |
| §10.6 swap and Θ invariance | swap (z₁,z₂,ω) ↦ (z₂,z₁,−ω); Θ via §2.1 `⟨v'−w',ν⟩ = −⟨v−w,ν⟩` | swap: `⟨v₁−v₂,−ω⟩_+ = ⟨v₂−v₁,ω⟩_+`; Θ: `⟨v₂'−v₁',−ω⟩ = ⟨v₂−v₁,ω⟩`; Δψ ↦ −Δψ | holds | none |
| §10.6 weak form with increments | Monte Carlo, d = 2, `g = M_{1,0} + ½M_{2,e₁}`, ψ = v₁², 6·10⁵ samples | `∫Qψ ≈ −0.824`; `½∫Bgg_*Δψ ≈ −0.817`; ¼-form ≈ −0.818 (MC error about 1%) | holds | none |
| §10.6 loss rate | d = 2, k = (0.3, −1.1); d = 1 | `∫_{S¹}⟨k,ω⟩_+ = 2.280351 = ω₁|k|`; d = 1: counting measure gives `|k| = ω₀|k|` | holds | none |
| §10.6 Check, ω ↦ −ω changes the sign | `F = ⟨v₂−v₁,ω⟩h`, h ≥ 0 bounded with compact support | F(−ω) = −F; `∫F dμ > 0` because μ({h > 0}) > 0 and the density is μ-a.e. positive | holds | none |
| §10.6 Check in dimension 1 | ω = ±1 | `σ(v,w) = (v−(v−w), w+(v−w)) = (w,v)`; at x₁ = x₂, Δψ = 0 for every ψ | holds | none |
| Downstream consumers (C01) | lines 1008–1015 | §9.7, §10.6 named by no entry; the dictionary cites them in its Conventions and §§6.1, 6.2, 6.5–6.8 | omission | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| FluidMechanicsAndKineticTheoryDictionary Conventions (Maxwellians) | HardSphereDynamicsAndKineticLimits §9.7 | yes (line 824) | yes: `ρM_{β,u}` with β = 1/T | witness 2/√(2π) agrees with §9.7 Check 1 |
| FluidMechanicsAndKineticTheoryDictionary §6.1 | HardSphereDynamicsAndKineticLimits §§9.7, 10.6 | yes | yes: log-span of Maxwellians, Δψ, measure on pairs of phase-space points | read in the σ-representation there |
| FluidMechanicsAndKineticTheoryDictionary §6.2 | HardSphereDynamicsAndKineticLimits §9.7 | yes | yes: Maxwellians of every mass | none |
| FluidMechanicsAndKineticTheoryDictionary §6.5 | HardSphereDynamicsAndKineticLimits §10.6 | yes | yes: Δψ and the disintegration `μ_{z₁}` | BGSS2023 (1.3.4) |
| FluidMechanicsAndKineticTheoryDictionary §6.6 | HardSphereDynamicsAndKineticLimits §10.6 | yes | yes: μ on pairs and Δ; the sign relative to (1.3.6) is immaterial because the integrand is even in ω | BGSS2023 (1.3.5) |
| FluidMechanicsAndKineticTheoryDictionary §6.7 | HardSphereDynamicsAndKineticLimits §10.6 | yes | yes: increment at fixed (t, x), `μ_v` | none |
| FluidMechanicsAndKineticTheoryDictionary §6.8 | HardSphereDynamicsAndKineticLimits §9.7 | yes | yes: `∇log M` from the log-span | none |

- Changed passages: §9.7 (README lines 824–851) and §10.6 (lines 954–998), 75 insertions and no deletions. Layer ids and old headings are unchanged against `5006ff2`. Each id is the next free one at the end of its layer. Neither section has a record line, and each has a Needs line. No list line was added. `Suggested.lean` is unchanged.
- Source locators checked against the text: BGSS2023 (1.2.1)–(1.2.3) (line 292–312, printed p. 4), (1.3.4)–(1.3.7) (line 414–441, printed p. 6); GST2013 (2.1.2)–(2.2.1) (line 385–437), (2.2.5) (line 489–492), (4.1.2) (line 843–847). Of the seeded sample, the items the new sections rest on (2.1, 9.1, 10.2) were checked; no other sampled item lies in changed text.
- Library declarations opened at the pin: `ProbabilityTheory.multivariateGaussian`, `integral_id_multivariateGaussian`, `covarianceBilin_multivariateGaussian`, `variance_eval_multivariateGaussian` (`Mathlib/Probability/Distributions/Gaussian/Multivariate.lean`); `MeasureTheory.Measure.toSphere`, `toSphere_apply_univ` (`Mathlib/MeasureTheory/Constructions/HaarToSphere.lean`).
- Duplication by object: "Maxwellian", "local Maxwellian", "collision measure" and "collision increment" were searched on main, at the 481 open heads and in the pinned Mathlib and Tau Ceti. They appear only in this roadmap and in the consumer this pull request adds, which defines general kernels and cites §10.6 for hard spheres.
- Cross-roadmap citations resolved: the 7 consumer citations of §§9.7 and 10.6 tabled above. The new sections cite no other roadmap.
- Automatic checks: all passed, none set aside. Dependency check: `depcheck: 109 roadmaps, 494 edges, 0 problem(s)`, with no UPWARD, CYCLE or moved line. Section check: `sections: 0 finding(s) against 5006ff29e224`. Fingerprints: no unit changed.
- Elaboration: `lake env lean` on `Suggested.lean` gives 11 `declaration uses sorry` warnings (lines 262–515) and exit 0. The headline list and the padding probe stand as in the earlier reviews (file unchanged).
- Filed text: none found.

Downstream use: BGSS2023 (1.3.5) noise covariance `½∫ f(z₁)f(z₂) Δh₁ Δh₂ dμ`, as FluidMechanicsAndKineticTheoryDictionary §6.6 writes it, 4 clauses: Δh → §10.6; μ on pairs → §10.6 (the sign against (1.3.6) is settled by the ω ↦ −ω bullet of its API); f → §10.3; post-collisional velocities → §2.1.

Overlap check: read ClassicalErgodicTheory, RandomPerceptrons, HamiltonianSystems, PointProcesses, MathematicalBilliards, RelativisticQuantumFieldTheory, NBodyProblemAndCentralConfigurations and FluidMechanicsAndKineticTheoryDictionary. The only shared object: FluidMechanicsAndKineticTheoryDictionary uses Maxwellians of every mass and the hard-sphere collision measure, owned here (§§9.7, 10.6) and cited there; general kernels are owned there. No other open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only: 12 passages of §§9.7 and 10.6 (definitions, API bullets, Checks) compared with 2 sources (GST2013 (2.1.2)–(2.2.5); BGSS2023 (1.2.1)–(1.2.3), (1.3.4)–(1.3.7)); nothing shared beyond the formulas. No layer added, removed or reordered, so the arrangement was not compared again. The largest share is GST2013, as in the earlier reviews (not recounted).

Research link: §10.6's collision measure and increment are the objects in which Bodineau, Gallagher, Saint-Raymond and Simonella (2023) write the noise covariance of the fluctuating Boltzmann equation (Theorem 2, (1.3.5)–(1.3.7)). §9.7 is the Maxwellian of density ρ of Gallagher, Saint-Raymond and Texier (2013), (2.2.5). This rests on BGSS2023 and GST2013, both read.

Scope: mainstream mathematics — BGSS2023 is Ann. of Math. 198 (2023), no. 3, 1047–1201, and GST2013 is EMS Zurich Lectures in Advanced Mathematics (EMS Press). Both venues were verified on Crossref. The added §§9.7 and 10.6 are GST2013 (2.2.5) and BGSS2023 (1.2.2), (1.3.6)–(1.3.7). No cited author matches the pull request's author.

## Not verifiable

- The numbering of (1.3.6) and (2.2.5) in the published versions (Ann. of Math.; EMS book): only the arXiv versions the README cites were read.
- Alexander1976 and Lanford1975 are not read (uncertified). Neither is cited by the new sections.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
