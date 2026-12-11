# Review of HalfSpaceElasticityAndHertzContact (pull request #4786 at 2d824ff)

**Verdict:** accepted

**Summary.** Accepted: no finding. The head replaces the roadmap's own Navier operator by EllipticSystemsAndElasticity's Lamé operator and derives Kelvin's distributional identity from that roadmap's §4.4; the copy of the operator is identical to the supplier's, Kelvin's displacement equals the supplier's matrix applied to the force (origin included), and every field, stress formula, resultant, Check and Hertz identity was recomputed from the Lean definitions with the new operator and agrees. There are one small correction (carried over from the previous review) and four format notes, none blocking. Love's treatise, the only source of the locators, still cannot be read through a channel the project recognises, so no locator was checked against the text: that and the scope are left to the human reviewers.

## C01 — The reading of the flat punch as a displacement is not covered by 3.1, whose pressure is bounded

In 4.3 (README line 484) the pressure `F/(2πa) (a² − ‖y‖²)^(−1/2)` is said to give "the uniform normal displacement `θπF/(2a)` on the disc". The only statement that turns a surface potential into a normal displacement is 3.1, and it assumes `p` bounded (line 309; `hpb` in `pressureDisplacement_solution`). The flat-punch pressure is unbounded at the rim, so a reader who follows the reference meets a hypothesis that fails. The potential identity of 4.3 itself is correct (each chord through an interior point contributes `π`, so the integral is `π²`), and Hertz's pressure in 4.2 is bounded, so no stated theorem is affected.

The sentence is true: at an interior point of the disc the route of 3.1 works for an integrable `p` of compact support that is bounded near that point. The smallest change is a clause in 4.3 saying that this reading needs that variant of the normal-displacement limit, which 3.1 does not state; or state 3.1's third bullet under the weaker hypothesis.

## N01 — The README names no later use of its targets

Neither the summary nor the scope section says which roadmap or published line of work uses Kelvin's solution, the half-space fields or Hertz's law. ClassicalSolutionsOfLinearElasticity (an open roadmap) already takes the stress, the divergence and the partial derivative of 1.1 from here; a sentence naming such uses would let a reader place the roadmap.

## N02 — 4.3 carries no source locator

The flat punch is the one theorem with no reference. It is proved in the README from 4.1, but a locator to a refereed statement would let a reader compare the normalisation `π²`.

## N03 — The route of 3.1 cites the radial-integral lemma for a function that is not radial

In 3.1 (line 331) `∫ |(k_z)ᵢ| = 2/π` for `i = 0, 1` is attributed to `MeasureTheory.integral_fun_norm_addHaar`, but `|w₀|/(‖w‖² + z²)^(5/2)` is not radial. The value is right (polar coordinates: `(3/(2π)) · 4 · (1/3)`); the radial bound `|wᵢ| ≤ ‖w‖` gives `∫ |(k_z)ᵢ| ≤ 1`, which is all the route needs.

## N04 — Two sentences describe the state of the file rather than the mathematics

"copied verbatim in `Suggested.lean`" (README lines 577 and 683) and, in the docstring of `lameOperator`, "the copy is to be replaced by that declaration" speak of how the file is arranged at present. "The same definition as EllipticSystemsAndElasticity's `lameOperator`" says what a reader needs without the narrative.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 `lameOperator` against the supplier | body beside EllipticSystemsAndElasticity's on main; coordinate form | identical text; `D²u[eᵢ, e_b]_b = ∂ᵢ∂_b u_b`, sum is `∂ᵢ div u`; the 1.1 identity elaborates as a statement with `ContDiffAt ℝ 2 u x` | agrees | none |
| 1.2 Kelvin, Lamé operator off 0 | x = (1,2,2), (0.3,−1.1,0.7); F = (1,−2,0.5); (λ,μ) = (1,1), (3,2), (−½,2), (5,−1) | all components below 6.0·10⁻³⁷ (90-digit differences) | holds | none |
| 1.2 Kelvin = Γ(x)F | d = 3, ω₃ = 4π, x = (0.3,−1.1,0.7); x = 0 | difference 3·10⁻⁹¹; at 0 both sides 0 (`0^(−1) = 0`, division by 0) | agrees | none |
| 1.2 distributional identity | sum of supplier identity over j; λ + μ = 0; μ = 0 | `∑ⱼ Fⱼ(−φⱼ(0)) = −⟪F, φ(0)⟫`; at λ+μ=0: `F/(4πμr)`, `L = μΔ`, the Newtonian-kernel identity; at μ=0 left side 0 | holds; both Checks true | none |
| 1.2 route constants | coefficient algebra | `1/(4πμ) − c = (λ+3μ)/(8πμ(λ+2μ))`; `(λ+μ)/μ − 8πc(λ+2μ) = 0` | agrees | none |
| 1.2 Example | F = e₂, x = 7e₂, (λ,μ) = (3,2) | `4πμt·u₂ = 1.000…` | true | none |
| 2.1 Boussinesq | same points, boundary (3,4,0), four (λ,μ) | Lamé operator below 5.2·10⁻³⁷; `σe₂ + (3P/2π)x₂²x/r⁵` below 3.7·10⁻³⁸ | holds | none |
| 2.1 resultant, route | c > 0; decomposition into `x₂∇(1/r)`, `e₂/r`, `∇χ` | `−(3P/2π)·2π·c³/(3c³) = −P`; `−(λ+3μ) + (λ+3μ) = 0` | holds | none |
| 2.1 Checks, Example | λ = −μ = −2 at (1,2,2); boundary (3,4,0); axis c = 2 | first component ×81π = −1.0; `5u₂ − θ` = 10⁻⁹¹; `σ₂₂·2πc²/3 = −1.0` | all true | none |
| 2.2 Cerruti | same points and constants | Lamé operator below 2.8·10⁻³⁷; `σe₂ + (3Q/2π)x₀x₂x/r⁵` below 7.0·10⁻³⁸ | holds | none |
| 2.2 resultant, Check, Example | c > 0; λ = −μ = −2 at (3,4,0); (1,2,2) | `πc·2/(3c) = 2π/3`, so −Q; traction ×250π = (0,0,3); ×81π = (−1,−2,−2) | all true | none |
| 2.3 Flamant | (3,4), (−0.7,0.2), boundary (±2,0); four (λ,μ) | Lamé operator below 9.4·10⁻³⁶; all σᵢⱼ differences below 1.5·10⁻³⁶ | holds | none |
| 2.3 resultant, Check | c > 0; λ = −μ = −2 at (3,4) | `∫c³/(t²+c²)² = π/2`, so −P; `σ₁₁·625π = 22.0`, radial −128 | true | none |
| 3.1 distributed pressure | kernel masses; unit disc centre | `∫(k_z)₂ = −1`; `∫\|(k_z)₀\| = (3/2π)·4·(1/3) = 2/π`; `z²∫(‖w‖²+z²)^(−3/2) = 2πz`; centre 2πθ | holds | N03 |
| θ of Conventions | E, ν in λ, μ | `1−ν² = (λ+2μ)(3λ+2μ)/(4(λ+μ)²)`; quotient by πE is `(λ+2μ)/(4πμ(λ+μ))` | agrees | none |
| 4.1 Hertz's identity | (a₀,a₁,x) = (2,1,(.5,.3)); (1,3,(.2,−1.5)); boundary (2,1,(2cos1, sin1)) | 6.274062 / 6.274062; 6.576026 / 6.576026; 3.62588 / 3.62585 (quadrature at the rim) | holds | none |
| 4.1 convention witness | the two `R_D` coefficients exchanged | 5.98215 and 1.29927 against 6.27406 and 6.57603 | stated assignment is the right one | none |
| 4.1 disc case, limit from supplier | a = 2; flattened semi-axes (a₀,a₁,c) | `R_F(4,4,0) = π/4`, `R_D(0,4,4) = 3π/32`; `(2π/c)(I − A₀x₀² − A₁x₁²)/4 → πa₀a₁(R_F − …/3)` | agrees | none |
| 4.2 contact law | both directions; θ = 0; R = 0; a = −1; θ=.3, R=2, F=5 | `θp₀π²/(4a) = 1/(2R)` with `p₀ = 3F/(2πa²)` iff `a³ = 3πθFR/4`; `δ = a²/R`; values 1.8416, 1.7393, 0.9208 | iff holds; Checks true | none |
| 4.3 flat punch | ‖x‖ < a; x = 0; a = −1 | each full chord integral `π`, half the angular integral: `π²`; load `2πa`; empty ball gives 0 | holds | C01 on the prose reading |
| 4.4 impact | energy identity; substitution; v = 0 | `α₁^(5/2) = 5v²/(4k)`; `t₁ = (α₁/v)∫₀¹(1−s^(5/2))^(−1/2)ds`; `(4/5)B(2/5,1/2) = 2.943275…` | holds; Checks true | none |
| Layer 4 Example | θ = 1/(2π), R = F = 1 | `a³ = 3/8`; `(8/3)a³ = 1` | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | EllipticSystemsAndElasticity §4.4 | yes, on main | yes: `lameOperator` on `EuclideanSpace ℝ ι`, same body | used at `Fin 3` and `Fin 2` |
| 1.2 | EllipticSystemsAndElasticity §4.4 | yes, on main | yes: `kelvinMatrix`, `sphereArea`, `kelvin_fundamentalSolution` for `2 ≤ card ι`, `μ ≠ 0`, `λ + 2μ ≠ 0`, smooth compactly supported `φ` | hypotheses equal those of `kelvin_solution` |
| 4.1 | EllipsoidalFiguresOfEquilibrium §1.1 | yes, at its open head | yes: `solidEllipsoid`, `ellipsoidPotential`, `indexSymbol`, `potentialConstant` with the bodies the contract quotes | new roadmap, named in the description |
| 4.1 | EllipsoidalFiguresOfEquilibrium §1.2 | yes, at its open head | yes: `ellipsoidPotential_eq` for `0 < aᵢ`, `x ∈ solidEllipsoid a` | covers `(a₀, a₁, c)`, `c > 0` |

- Downstream use: Kelvin's point force (`kelvin_solution`, summary), 4 clauses: field → `kelvin`; operator → EllipticSystemsAndElasticity §4.4 `lameOperator` (copied); test fields → Mathlib `ContDiff`, `HasCompactSupport`; identity → §4.4 `kelvin_fundamentalSolution` at `Fin 3`.
- Downstream use: the half-space under pressure (`pressureDisplacement_solution`, summary), 5 clauses: `p` measurable, bounded, compact support → Mathlib; superposition → `pressureDisplacement` on 2.1; traction → 1.1 `stress`; normal displacement → `contactCompliance`, `surfacePotential`; limits → `Tendsto` on `𝓝[{x | 0 < x 2}]`.
- Downstream use: Hertz's contact law (`hertz_contact_iff`, summary), 4 clauses: pressure → `hertzProfile`; potential → `surfacePotential`; its value → 4.1 (EllipsoidalFiguresOfEquilibrium §1.2, Tau Ceti Carlson integrals); displacement reading → 3.1 (bounded `p`, satisfied).
- Previous review (at 27db9c7): no finding. C01 not repaired (same sentence, now line 484). Format notes: missing namespace on `integral_fun_norm_addHaar` repaired; `*Needs:*` of 2.1–2.3 now list §1.1, repaired; the other three stand (N01–N03 above).
- Source locators checked against the text: 0 of 17 (all to Love; see Not verifiable).
- Library declarations opened at the pins: 34 Mathlib and Tau Ceti names of the README resolve as written (elaborated); read in source: `TauCeti.newtonianKernel_three`, `TauCeti.locallyIntegrable_newtonianKernel`, `TauCeti.integral_laplacian_mul_newtonianKernel`, `MeasureTheory.LocallyIntegrable.integrable_smul_right_of_hasCompactSupport`, `EuclideanSpace.volume_ball_fin_three`, `TauCeti.Stokes.stress`, `TauCeti.Manifold.divergence`, `TestFunction.divergenceCLM`.
- Cross-roadmap citations resolved: 4 in `*Needs:*` lines (table above); scope-section pointers into EllipticSystemsAndElasticity (§3.2, §3.3, §4.2, §4.3, §5.2, §5.3, Layers 6 and 7, `planeLameOperator` on `ℂ → ℂ`) and StokesReciprocity (carriers) all as described.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: `sorry` the only warning (9). One-tactic probe (`rfl`, `simp`, `infer_instance`): 0 of 9 theorems close. 24 elaborated signatures compared with the README: no binder lost, generality equal. No change outside the folder.
- Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line. Suppliers: EllipticSystemsAndElasticity (main) and EllipsoidalFiguresOfEquilibrium (open pull request adding a new roadmap, named in the description).
- Pull request text against the head: 9 theorems, 15 definitions, the copied operator, both suppliers and the derivation of the distributional identity are as the head has them; no sentence contradicted.

Overlap check: read ClassicalSolutionsOfLinearElasticity, EllipticSystemsAndElasticity, EllipsoidalFiguresOfEquilibrium, StokesReciprocity, GeneralEllipticBoundaryProblems; the Lamé operator and Kelvin's fundamental solution in every dimension are owned by EllipticSystemsAndElasticity and cited (Kelvin's displacement in `ℝ³`, its smoothness and decay stay here, as that roadmap's scope section also says); the interior ellipsoid potential is owned by EllipsoidalFiguresOfEquilibrium and cited; the elastic stress on `Eⁿ` is owned here and cited by ClassicalSolutionsOfLinearElasticity; nothing else shared.

Source independence: 0 passages compared with 1 source, because Love's text could not be read; largest share Love 1906, 17 of 17 locators; contents compared by article numbers only: 2.1, 3.1, 4.1–4.2, 4.4 cite Arts. 135, 136, 137–138, 139–140 in that order, an order the dependency lines force (3.1 needs 2.1; 4.2 needs 4.1 and reads 3.1; 4.4 uses the force law of 4.2), while 1.2, 2.2, 2.3 cite Arts. 130, 166–167, 149–150 and 4.3 is not in the source: independent as far as this shows.

Research link: none found. The README rests on Love (1906) and Hertz (1881); it names Signorini's variational inequality only as untreated, and two arXiv papers (2303.04569, 2605.04037) only as formalised uses of a Hertz force law, without authors. This line rests on the README.

## Not verifiable

- Every locator into Love, *A Treatise on the Mathematical Theory of Elasticity*, 2nd ed. (Arts. 130, 135–140, 149–150, 166–167, with their equation numbers), which covers the source check of all ten sampled targets: no legal copy was found by the sources service, the Internet Archive scan the pull request names is on a host in no licence class, and the book is neither in the sources cache nor held locally. The mathematics of each target was verified by computation instead.
- That Love gives the impact constant as `2.9432…` and treats Flamant's solution for generalized plane stress with `λ′`: same reason.
- The "Prior formalization" paragraph (atlas-lean, formal-papers and the declaration names quoted from them): outside repositories, not opened.
- Hertz 1881: cited only through Love; not opened.

## Source issues

- none

## For the human reviewers

- Scope: all 17 locators point to one 1906 treatise; the headline results are nineteenth-century closed-form solutions, and the README names no later theory that uses them (summary and scope section). One open roadmap, ClassicalSolutionsOfLinearElasticity, consumes its §1.1.
- Licence: the author read Love's 2nd edition from an Internet Archive scan (`treatiseonmathem00loveuoft`); the sources service does not classify that host. The book was published in 1906.
- Not tested: the README's wording and arrangement were not compared with Love's text or table of contents, since the text could not be read; the arrangement was compared by article numbers only.
- Licence: the README credits outside Lean repositories (atlas-lean, formal-papers) and says nothing is taken from them; those repositories were not opened in this review.
