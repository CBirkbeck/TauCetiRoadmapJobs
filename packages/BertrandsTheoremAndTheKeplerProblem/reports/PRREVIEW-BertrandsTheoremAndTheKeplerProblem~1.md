# Review of BertrandsTheoremAndTheKeplerProblem (pull request #3402 at 436ea63)

**Verdict:** accepted

**Summary.** Accepted: the eight targets were recomputed (formulas, limits, degenerate cases and every Check) and compared with their Lean statements and with the six cited papers at their locators, and no statement or sentence was found false. There are three small corrections, all about which library lemma a proof route names, and no format note; none blocks. Two questions are left to the human reviewers: the scope (classical mechanics, with mostly expository sources) and the five public Lean developments the README lists, which were not opened.

## C01 — The Kepler targets use Hamilton's equations `q′ = p/m`, `p′ = −κq/‖q‖³`, but their `*Needs:*` lines do not list the lemma that gives them, and step 5 of 3.1 credits the direction equation to a lemma about the radial pair only

An implementer who reads the `*Needs:*` lines of 3.1, 3.2 and 3.3 (README lines 369–376, 425–429, 470–473) does not find `TauCeti.stdSymplecticForm_hamiltonianVectorField_centralForceHamiltonian`, although the routes use it: `(‖q‖²)″ = 4H/m + 2κ/(m‖q‖)` in 3.1 step 5, `φ′ = |L|/(mr²)` in 3.2 step 1, and `z′ = i(C/(mar))z` in 3.3 step 3 all need `q′ = p/m` and `p′`. Step 5 of 3.1 (line 393) says "By `TauCeti.hasDerivAt_radialProjection_comp`, `(q/‖q‖)′ = (L/(m‖q‖²)) J(q/‖q‖)`"; the conclusion of that declaration at the pin (`TauCeti/Geometry/Symplectic/Hamiltonian/CentralForce/Radial.lean`, line 388) is a derivative of `radialProjection ∘ γ = (‖q‖, p_r)` and says nothing about the direction. The identity itself is right: `(q/r)′ = (p − p_r q/r)/(mr)` and `p − p_r q/r = (L/r) J(q/r)` in the plane.

Add the vector-field lemma (and `TauCeti.SymplecticForm.poissonBracket_eq_fderiv`, used in step 1 of 3.1) to the three `*Needs:*` lines, and in step 5 write "By `q′ = p/m` and `r′ = p_r/m` (`TauCeti.hasDerivAt_radialProjection_comp`), …".

## C02 — The substitutions in the apsidal integral of 1.1 and 2.1 are not instances of `intervalIntegral.integral_comp_mul_deriv'`

The route of 1.1 (step 4, line 118, with the lemma named on line 99) changes variables in `∫ ℓ/(r²√(2m(E − U) − ℓ²/r²)) dr` between the turning radii. That integrand is unbounded near `r₁` and `r₂` (and is `0` at them, by Lean's division), so it is not continuous on the closed image, which `integral_comp_mul_deriv'` requires (`ContinuousOn g (f '' uIcc a b)`). The variant that applies is `intervalIntegral.integral_comp_mul_deriv'''`, which asks for continuity on the open image and integrability; it exists at the pin. Name it in the `*Needs:*` line of 1.1 and in the Mathlib contracts (it also serves step 2 of 2.1). The use in 3.2 (Barker's integral) and in 3.4 is fine as it stands.

## C03 — In step 2 of 1.2 the localized field `χ • X` need not be `C¹` at the boundary of the ball when the bump's support is the whole open ball of radius `2ρ`

Step 1 (line 154) makes `U` of class `C²` only on the open interval `(r₀ − 2ρ, r₀ + 2ρ)`, and step 2 takes a bump "supported in the ball of radius `2ρ`", citing `ContDiffBump.support_eq`, for which the support is exactly the open ball of radius `rOut`. With `rOut = 2ρ` the product `χ • X` is `C¹` inside and zero outside, but at a boundary point its derivative involves `χ · U″`, and `U″` is not controlled there. Taking the outer radius strictly smaller (`rIn = ρ`, `rOut = 3ρ/2`) makes "`g` is `C¹` on `ℝ × ℝ`" true as written; nothing else in the route changes.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| Conventions: `U_ℓ″(r₀)`, power laws | `U = c r^α/α` | `U_ℓ″ = 3ℓ²/(mr⁴) + U″ = (3U′ + rU″)/r`; `3 + (α − 1) = α + 2` | agrees |
| 1.1 near-circular limit | Kepler, `ar²`, `r⁴`, `ℓ = 0`, `m = 0` | `1 → π`; `4 → π/2`; `6 → π/√6`; `ℓ = 0`: both sides `0`; `m = 0`: angle `0` against `π/√3` | true; `m > 0` needed |
| 1.1 route, steps 3–5 | general `K > 0` | `σ′(r₀) = √(K/2)`; integral `πℓ/(r₀²√(mK))`; `mr₀⁴K = ℓ²(3 + r₀U″/U′)` | agrees |
| 1.2 instability | `U = −1/r³`; `m < 0` | `3U′ + rU″ = −3/r⁴`; Lie derivative of `p(r − r₀)` is `p²/m − (r − r₀)U_ℓ′ > 0` off `x₀`; `m < 0`: energy has strict maximum | true; Chetaev hypotheses met |
| 1.3 revolving orbits | general `k`; `k = 0`; `U = −κ/r + c/r²` | `q̃′ = p̃/m`; `e_θ` terms cancel; `p̃′ = (ℓ²(1 − k²)/(mr³) − U′) e_r = −Ũ′ e_r`; `(1 − k²)ℓ²/(2m) = c` | true |
| 2.1 Bertrand, wells | `−1/r³`, `1/(3r³)`, `ℓ = 0` | `U_ℓ′ = (3m − ℓ²r)/(mr⁴)`: maximum only; `U_ℓ′ < 0`; `U_0 = U` increasing: no well in each | Checks true; hypothesis not vacuous under `hatt`, `hstab` |
| 2.1 route, steps 2–5 | `α > 0`, `−2 < α < 0`, `α = 0`, `α = 7`, `α = −1/2` | `c ∈ {1/q²}` so constant; limits `π/2` and `π/(2 − s) = π/β²`; `β = 2` or `1`; `√2` irrational; `π/3` against `π/2`; `π/√(3/2)` against `2π/3` | true |
| 3.1 hodograph, inclusion | components of `rungeLenz` at the pin | `p − c = (mκ/L) J(q/r)`; `‖p‖² = 2m(H + κ/r)`; swapping `b 0`, `b 1` leaves the centre fixed | true |
| 3.1 Checks | `(3/4, 0), (0, 4/3)`; `(1/3, 0), (0, 3)`; constant curve at `q = 0` | `A = (1/3, 0)`, `H = −4/9`, distance `1` at both apsides; `A = (2, 0)`, `H = 3/2`, `5 + 4cos φ > 3`; right set empty, range `{p₀}` | true |
| 3.1 surjectivity | `H < 0`, `H = 0`, `H > 0` | `(‖q‖²)″ = 4H/m + 2κ/(mr)`; set is `mκ + ⟪A, v⟫ > 0`; monotone angle reaches both ends | true |
| 3.2 Euler | vertex to `(0, 2)`; `t₁ = t₂`; focal chord; `t₂ < t₁` | `8√2 = 6 · 4√2/3`; `0 = 0`; `r₁ + r₂ ± c = P(a ± b)²`, `(a + b)³ − (a − b)³ = 3u + 3uv² + u³/4`; side product `∝ u² − 4v² − 4` | true; both signs agree at `a = b` |
| 3.3 Lambert | elliptic, parabolic, hyperbolic; constant curve | `ρ ± c = 2a(1 − cos(η ± εg))`, `nτ = ε[(α − sin α) − (β − sin β)]`: countable; at most four; finite; Check: `ρ = 2`, `c = 2 sin x`, `τ = 2x` | true |
| 3.4 Bessel series | orders `e, e², e³`; `M = π`; `e < 0` | `2J₁(e) = e − e³/8`, `J₂(2e) = e²/2`, `(2/3)J₃(3e) = 3e³/8`; all terms `0`; integer order, so no branch issue | true |
| Copied definitions | compared with the owners | `forwardSolutions`, `IsLyapunovStable` identical to LyapunovStabilityOfODEs `Suggested.lean`; `Real.besselJ` identical to SpecialFunctionsBessel line 157 | agree |
| C01–C03 | declarations opened at the pin | conclusion of `hasDerivAt_radialProjection_comp`; hypotheses of `integral_comp_mul_deriv'` and `'''`; `ContDiffBump.support_eq` | as stated in the remarks |

- Source locators checked against the text: 13 in 6 papers (Chin §II eqs. (15)–(19), §§II–III, eq. (20); Bertrand translation eqs. (3), (4), (6); Samboy–Gallant §II.C eqs. (15)–(16); Cariñena–Rañada–Santander Theorem 3 and the paragraph after it; Albouy Theorem 1, Remark 2, Definition 5, §9 entries 1743, 1780, 1798, formula (23); Borghi §II eqs. (1)–(3)); all support the statements.
- Library declarations opened at the pin: 27 by `#check` (every Mathlib and Tau Ceti name a remark or a route rests on), and the definitions `apsidalAngle`, `absRadialMomentum`, `effectivePotential`, `centralForceHamiltonian`, `angularMomentum`, `rungeLenz`, `radialMomentum` read in `TauCeti/Geometry/Symplectic/Hamiltonian/CentralForce.lean`, `CentralForce/Radial.lean`, `CentralForce/RadialAction.lean`.
- Cross-roadmap citations resolved: IntegrableSystems §4.2 and §4.3 (on main, lines 679–751, and its Scope line 1238); SpecialFunctionsBessel Conventions and 5.1 (`besselJ_int_eq_integral`, its `Suggested.lean` line 383); LyapunovStabilityOfODEs 1.1, 1.2, 4.1, 5.3 at its open head.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: `sorry` on the 8 theorems is the only warning. One-tactic probe (`rfl`, `simp`, `infer_instance`) closes none of the 8. Elaborated signatures compared with the README statements: no binder lost, same generality.
- Headline theorems (1.1, 1.2, 2.1, 3.1–3.4, with 1.3) are all stated in `Suggested.lean`; no definition beyond the three copied ones.
- Automatic checks: all passed on this head.

Overlap check: read IntegrableSystems (main), NBodyProblemAndCentralConfigurations, RestrictedThreeBody, LyapunovStabilityOfODEs; nothing shared. RigidBodyAndTheEulerTop, HamiltonianSystems and LangevinAndHamiltonianMonteCarlo were searched by object (Kepler, central force, apsidal, hodograph, Lambert, eccentric anomaly) with no hit, and their scope sections were not read. IntegrableSystems §4.2–§4.3 owns the stability at a minimum, the hyperbolic linearization, the quadratures and the Kepler tori, and disclaims the classification of closed-orbit potentials; this roadmap cites them and uses none in a route. No other roadmap states the hodograph, Lambert's theorem, Euler's formula, revolving orbits or the series for Kepler's equation.

Source independence: 9 passages compared with 6 sources, none shared; largest share Albouy (arXiv:1711.03049v3), 7 of 17 locators; contents compared with Albouy (10 sections on Lambert's theorem alone): independent.

Research link: Lambert's theorem as stated by Albouy (2019) with his direct/indirect arcs; the hodograph as in Cariñena–Rañada–Santander (2016); Bessel's series, studied as a Stieltjes series by Borghi (2023); Bertrand's theorem after Chin (2014). Rests on the README's sources, which were read; no later theory using these targets is named there.

## Not verifiable

- The five public Lean developments of the README's "Prior formalization" paragraph (lean-pool, physlib, math-proof/lemma, KeplersLawsLean, atlas-lean): their files were not opened, so the description of each, and that nothing is taken from them, is unchecked.
- Bertrand's 1873 note in French: read only through the cited translation.

## Source issues

- none

## For the human reviewers

- **Scope.** The headline targets are classical theorems of mechanics (1687–1873). Of the six sources, all read as arXiv texts, the README gives a journal only for Albouy (Celest. Mech. Dyn. Astron. 2019); Chin, Samboy–Gallant and the Bertrand translation are expository.
- **Scope.** No later theory that uses these targets is named in the README; IntegrableSystems on main explicitly leaves the classification of closed-orbit potentials outside its scope.
- **Licence.** The README lists five public Lean developments on the Kepler problem and says none is used; `Suggested.lean` was not compared with them (their files were not opened).
