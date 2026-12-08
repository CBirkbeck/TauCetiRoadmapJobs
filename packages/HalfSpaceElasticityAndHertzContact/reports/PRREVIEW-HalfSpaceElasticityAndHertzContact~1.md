# Review of HalfSpaceElasticityAndHertzContact (pull request #4786 at 27db9c7)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every displayed formula, every stated theorem and every Check was recomputed (the four elastic fields and their stresses by 70-digit finite differences for four pairs of Lamé constants, Hertz's identity on three ellipses including a boundary point, the contact law, the flat punch, the impact law by solving the equation) and all agree; `Suggested.lean` elaborates with `sorry` as the only warning and no theorem closes by one tactic. There are one small correction and five format notes, none blocking. Love's treatise, the only source of the locators, could not be read through a legal channel the project recognises, so no locator was checked against the text: that, and the scope, are left to the human reviewers.

## C01 — The reading of the flat punch as a displacement is not covered by 3.1, whose pressure is bounded

In 4.3 (README line 465) the text says that the pressure `F/(2πa) (a² − ‖y‖²)^(−1/2)` "gives the uniform normal displacement `θπF/(2a)` on the disc". The only statement that turns a surface potential into a normal displacement is 3.1, and it assumes `p` bounded (README line 292; `hpb` in `pressureDisplacement_solution`). The flat-punch pressure is unbounded at the rim, so a reader who follows the reference finds a hypothesis that fails. The potential identity of 4.3 itself is correct (for `‖x‖ < a` every chord through `x` contributes `π`, so the integral is `π²`), and Hertz's pressure in 4.2 is bounded, so 4.2 is not affected.

The sentence is true: at an interior point `x′` of the disc the route of 3.1 still works, because `p` is bounded near `x′` and integrable. The smallest change is a clause in 4.3 saying that this reading needs the normal-displacement limit of 3.1 for an integrable `p` of compact support that is bounded near `x′`, which 3.1 does not state. Alternatively 3.1's third bullet could be stated under that weaker hypothesis.

## N01 — The README names no consumer and no later theory

Neither the summary nor the scope section says which roadmap, library area or published line of work uses Kelvin's solution, the half-space fields or Hertz's law. A sentence naming what these statements are for (for instance the Signorini problem and the Korn inequalities that the scope section lists as untreated neighbours) would let a reader place the roadmap.

## N02 — One Mathlib name is written without its namespace

`integral_fun_norm_addHaar` (2.1, 2.2, 3.1, 4.1, 4.2, 4.3 and the supplier contracts) does not resolve at the pin; the declaration is `MeasureTheory.integral_fun_norm_addHaar` in `Mathlib/MeasureTheory/Constructions/HaarToSphere.lean`.

## N03 — Three `*Needs:*` lines omit sections their statements use

2.1, 2.2 and 2.3 are stated with the Navier operator and the stress of 1.1, and the route of 2.2 takes smoothness and the bound "as in 2.1"; their `*Needs:*` lines list Mathlib only. The layer's Dependencies paragraph does name Layer 1.

## N04 — 4.3 carries no source locator

The flat punch is the one theorem with no reference. It is proved in the README from 4.1, but a locator to a refereed statement of the result (Boussinesq's 1885 solution as given in a standard text on contact mechanics) would let a reader compare the normalisation `π²`.

## N05 — The route of 3.1 cites the radial-integral lemma for a function that is not radial

In 3.1 (line 314) `∫ |(k_z)ᵢ| = 2/π` for `i = 0, 1` is attributed to the lemma for radial functions, but `|w₀|/(‖w‖² + z²)^(5/2)` is not radial. The value is right (polar coordinates: `(3/(2π)) · 4 · ∫₀^∞ ρ²(ρ² + 1)^(−5/2) dρ = (3/(2π)) · 4 · (1/3)`); the radial bound `|wᵢ| ≤ ‖w‖` gives `∫ |(k_z)ᵢ| ≤ 1`, which is all the route needs.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 Navier operator, stress | Lean bodies against Conventions; λ + μ = 0 | `navierComponent` = μΔuᵢ + (λ+μ)∂ᵢdiv u; at λ+μ=0 reduces to μΔ; stress symmetric in i, j | agrees | none |
| 1.2 Kelvin, Navier off 0 | x = (0.3, −1.1, 0.7), F = (1, −2, 0.5); (λ, μ) = (1,1), (3,2), (−½,2), (−1,1) | all three components < 1.3·10⁻²⁹ in each case | holds | none |
| 1.2 Kelvin, distributional identity | route algebra; λ + μ = 0; μ = 0 | 1/(4πμ) − c = (λ+3μ)/(8πμ(λ+2μ)); (λ+μ)/μ − 8πc(λ+2μ) = 0; λ+μ=0 gives F/(4πμr), identity is (K1) | holds; sign −⟪F, φ(0)⟫ consistent | none |
| 1.2 Example | F = e₂, x = t e₂ | ((λ+3μ)+(λ+μ))/(8πμ(λ+2μ)t) = 1/(4πμt) | agrees | none |
| 2.1 Boussinesq | x = (1,2,2), (0.3,−1.1,0.7), boundary (3,4,0); four (λ, μ) incl. (5,−1) | Navier < 10⁻²⁹; σe₂ + (3P/2π)x₂²x/r⁵ < 4·10⁻³⁰ | holds | none |
| 2.1 resultant | c > 0 | −(3P/2π)·2π·c³·1/(3c³) = −P; components 0, 1 odd | holds | none |
| 2.1 Checks | λ = −μ = −2 at (1,2,2); boundary value | first Navier component ×81π = −1.000…; u₂(3,4,0) − θ/5 = 0 | both true | none |
| 2.2 Cerruti | same points and constants | Navier < 2·10⁻²⁹; σe₂ + (3Q/2π)x₀x₂x/r⁵ < 8·10⁻³⁰ | holds | none |
| 2.2 resultant, Check, Example | c > 0; λ = −μ = −2 at (3,4,0); (1,2,2) | πc·2/(3c) = 2π/3, so −Q; traction ×250π = (0,0,3); −(1/(81π))(1,2,2) | all true | none |
| 2.3 Flamant | (3,4), (−0.7,0.2), boundary (2,0), (−2,0); four (λ, μ) | Navier < 5·10⁻²⁸; all four σᵢⱼ + (2P/π)x₁xᵢxⱼ/r⁴ < 2·10⁻²⁸ | holds | none |
| 2.3 resultant, Check | c > 0; λ = −μ = −2 at (3,4) | ∫c³/(t²+c²)² = π/2, so −P; σ₁₁ ×625π = 22.000…, radial gives −128 | true | none |
| 3.1 distributed pressure | kernel masses; unit disc; rim | ∫(k_z)₂ = −1; ∫\|(k_z)₀\| = 2/π; z²∫(‖w‖²+z²)^(−3/2) = 2πz; centre 2πθ; rim −½ | holds | N05 |
| θ of Conventions | E, ν in λ, μ | (1−ν²)/(πE) = (λ+2μ)/(4πμ(λ+μ)); E* = 1/(πθ) | agrees | none |
| 4.1 Hertz's identity | (a₀,a₁,x) = (2,1,(.5,.3)), (2,1,0), (1,3,(.2,−1.5)), boundary (2cos1, sin1) | 6.27406241100 both; 6.77489371554 both; 6.57602592655 both; 3.62585119533 both | holds | none |
| 4.1 convention witness | swap the two R_D coefficients at (2,1,(.5,.3)) | 5.98214… against 6.27406…: the stated assignment is the right one | pinned | none |
| 4.1 disc case, Checks | a = 1.5, x = (.4,.9); ‖x‖ = 2 on unit disc | R_F(4,4,0) = π/4, R_D(0,4,4) = 3π/32; 5.80661725597 both; formula −π²/2 < 0 | true | none |
| 4.1 against supplier | EllipsoidalFiguresOfEquilibrium 1.1, 1.2 at its head | (2π/c)(I − A₀x₀² − A₁x₁²)/4 → πa₀a₁(R_F − (R_D(0,a₁²,a₀²)x₀² + R_D(0,a₀²,a₁²)x₁²)/3) | route consistent | none |
| 4.2 contact law | both directions; θ = 0; F = 0; R = 0; a = −1; θ=.3, R=2, F=5 | θp₀π²/(4a) = 1/(2R) iff a³ = 3πθFR/4; a³ = 2.25π, sides 1.84158, 1.73927, 0.92079 | iff holds; Checks true | none |
| 4.3 flat punch | ‖x‖ < a, x = 0, a = −1 | each chord integral = π, so π²; total 2πa; profile 0 for a = −1 | holds | C01 on the prose reading |
| 4.4 impact | k = 3, v = 2 (Runge–Kutta, step 10⁻⁵); v = 0 | T = 1.80527 against 1.80526; max 1.2267032 both at t = 0.90263 = T/2; α′(T) = −2.0000 | holds | none |
| 4.4 constant | (4/5)B(2/5, 1/2) | 2.94327518… | Check true | none |

- Downstream use: Kelvin's fundamental solution (`kelvin_solution`, from the summary), 4 clauses: field → `kelvin`; operator → 1.1 `navierComponent`; test fields → Mathlib `ContDiff`, `HasCompactSupport`; pairing → Bochner integral and real inner product.
- Downstream use: the half-space under pressure (`pressureDisplacement_solution`, summary), 5 clauses: `p` measurable, bounded, compact support → Mathlib; superposition → `pressureDisplacement` on 2.1 `boussinesq`; traction → 1.1 `stress`; normal displacement → `contactCompliance`, `surfacePotential`; limits → `Tendsto` on `𝓝[{x | 0 < x 2}]`.
- Downstream use: Hertz's contact law (`hertz_contact_iff`, summary), 4 clauses: pressure → `hertzProfile`; potential → `surfacePotential`; its value → 4.1 (EllipsoidalFiguresOfEquilibrium 1.2, Tau Ceti `Complex.carlsonRF`, `Complex.carlsonRD`); displacement reading → 3.1 (bounded `p`, satisfied).
- Source locators checked against the text: 0 of 17 (all to Love; see Not verifiable).
- Library declarations opened at the pins: 31 checked by name (30 resolve as written, `integral_fun_norm_addHaar` needs `MeasureTheory.`); read in full: `Complex.carlsonRF`, `Complex.carlsonRC`, `Complex.carlsonRD`, `Complex.carlsonRD_eq_integral`, `Complex.integrableOn_carlsonRF_integrand`, `Complex.carlsonRC_ofReal_eq_arccos`, `TauCeti.integral_laplacian_mul_newtonianKernel`, `TauCeti.newtonianKernel_three`.
- Cross-roadmap citations resolved: EllipsoidalFiguresOfEquilibrium 1.1 and 1.2 at its open head (`solidEllipsoid`, `ellipsoidPotential`, `indexSymbol`, `potentialConstant`, `ellipsoidPotential_eq`: bodies and normalisations as the supplier contract quotes them); StokesReciprocity on main (carriers `Fin d → ℝ` and `WithLp 2 (ℝ × E)`, as the scope section says).
- Duplication: neither pinned library has a divergence of a vector field on Euclidean space beyond `TestFunction.divergenceCLM` and `TauCeti.Manifold.divergence`, nor a Navier operator or elastic stress; no roadmap on main or open treats Kelvin, Boussinesq, Cerruti, Flamant or Hertz; no declaration shares a fully qualified name with another roadmap.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: `sorry` the only warning (9). One-tactic probe (`rfl`, `simp`, `infer_instance`): 0 of 9 theorems close. Elaborated signatures compared with the README, 24 declarations: no binder lost, generality equal.
- Dependency check: `depcheck: 46 roadmaps, 162 edges, 0 problem(s)`; no UPWARD or CYCLE line. The only roadmap supplier is EllipsoidalFiguresOfEquilibrium, an open pull request adding a new roadmap, named in the description.
- Pull request text against the head: 9 theorems and 15 definitions as stated, two Tau Ceti imports, one open supplier; no sentence contradicted.

Overlap check: read EllipsoidalFiguresOfEquilibrium, StokesReciprocity, NewtonianPotentialAndKelvinTransform, ScalarDiffractionAndFourierOptics, EllipticIntegrals; nothing shared (the interior ellipsoid potential is owned by EllipsoidalFiguresOfEquilibrium and cited; the Carlson integrals by EllipticIntegrals and Tau Ceti, cited; StokesReciprocity's stress is the Newtonian one on other carriers).

Source independence: 0 passages compared with 1 source, because Love's text could not be read; largest share Love 1906, 17 of 17 locators; contents compared by locator numbers only: sections 1.2, 2.1, 2.2, 2.3, 3.1, 4.1, 4.2, 4.4 cite Arts. 130, 135, 166–167, 149–150, 136, 138, 137–138 and 140, 139–140, which is not the source's order, and 4.3 is not in the source: independent as far as this shows.

Research link: none found. The README rests on Love (1906) and Hertz (1881) and names no later work that uses its targets; its scope section mentions Signorini's variational inequality and Korn's inequalities only as untreated.

## Not verifiable

- Every locator into Love, *A Treatise on the Mathematical Theory of Elasticity*, 2nd ed. (Arts. 130, 135–140, 149–150, 166–167, with their equation numbers), which covers the source check of all ten sampled targets: the sources service refuses the Internet Archive scan the pull request names (host in no licence class), finds no other legal copy, and neither the sources cache nor the operator's local directory holds the book. The mathematics of each target was verified by computation instead.
- That Love gives the impact constant as `2.9432…` and treats Flamant's solution for generalized plane stress with `λ′`: same reason.
- The "Prior formalization" paragraph (atlas-lean, formal-papers and the declaration names quoted from them): outside repositories, not opened.
- Hertz 1881: cited only through Love; not opened.

## Source issues

- none

## For the human reviewers

- Scope: all 17 locators point to one 1906 treatise; the headline results are nineteenth-century closed-form solutions, and the README names no later theory or roadmap that uses them (README summary and scope section).
- Licence: the author read Love's 2nd edition from an Internet Archive scan (`treatiseonmathem00loveuoft`); the sources service does not classify that host. The book was published in 1906.
- Not tested: the README's wording and arrangement were not compared with Love's text or table of contents, since the text could not be read; the arrangement was compared by article numbers only.
- Licence: the README credits outside Lean repositories (atlas-lean, formal-papers) and says nothing is taken from them; those repositories were not opened in this review.
