# Review of TransportTheoremsForMovingDomainsAndLevelSets (pull request #9999 at ad5fa1f)
**Verdict:** needs changes

**Summary.** Changes are needed because §4.2 omits the restriction of its regular level to the controlled shell, and two scaling Checks need positive spatial dimension. The previous finding, small correction and format note are repaired. There are no new small corrections or format notes. The source texts and the claimed prior formalization remain unverified and need human attention.

## R01 (P2) — Both statements in §4.2 need `α < c < β`

The prose permits a regular level outside the region where its hypotheses control the fields. In `TauCetiRoadmap/TransportTheoremsForMovingDomainsAndLevelSets/README.md`, lines 330–335, both bullets require only that “`c` is a regular level”; the standing assumptions at lines 281–287 do not restrict `c` to `(α, β)`.

Take `E = ℝ`, `Φ(x) = x`, `α = −1`, `β = 1`, `Ω = (−2, 2)` and `c = 3`. The controlled shell is compact, every level is regular, and the normalized zero-dimensional Hausdorff measure counts points. Thus `levelIntegral Φ f c = f(c)`. For the first bullet, `a(x) = |x − 3|` is `C¹` on `Ω`, but its flux has left derivative `−1` and right derivative `1` at `3`. For the second, take `b(x) = 0` for `x < 2` and `b(x) = 1` otherwise, and `h(x) = x`. On `Ω`, `b` is smooth, divergence-free and tangential; at level `3`, the claimed zero integral is `1`. The singleton-integral computation was also elaborated against the pin.

Add “Let `c ∈ (α, β)`” at the start of §4.2. Both Lean declarations already carry exactly this hypothesis as `hc` (`Suggested.lean`, lines 309 and 318); their statements need no change.

## R02 (P2) — The scaling Checks require positive spatial dimension

Two negative controls assert behavior that fails in the zero-dimensional case allowed by the Conventions. In the Check of §1.2, `TauCetiRoadmap/TransportTheoremsForMovingDomainsAndLevelSets/README.md`, line 111, the derivative `−n t⁻ⁿ⁻¹` “is not zero”. For `n = 0` and `t = 1`, `ρ = t⁰ = 1`, so that derivative is `0`; `J = 1` as well. In the Check of §2.1, line 153, the assertion that the scaling map at `t = 0` is not injective also fails for `n = 0`: `Fin 0 → ℝ` is a singleton, and its unique self-map is injective. Both computations elaborate at the pin.

Add `n ≥ 1` to these scaling Checks. The transport theorems themselves can retain dimension zero.

## Verified sound

Earlier review R01: **repaired**. §2.1 now states “`∂ₜJ(t, z) = J(t, z) (div u)(t, X(t, z))`” (lines 121–122), the exponential formula (123–124), and positivity (125–126). §3.3 explicitly uses positivity (256–258). A Lean application of `fluxDensity_comp_eq` now obtains its nonzero determinant from `det_jacobian_pos`, using `hS'.uIcc_subset h0 ht`, without an extra determinant hypothesis.

Earlier review C01: **repaired**. §3.3 specifies “all `t ∈ S` and `z ∈ U`” (line 252); §4.2 specifies “`b` is of class `C¹` on `Ω`” (line 333). Earlier review N01: **repaired**. The fourteen formerly bare section-number docstrings now describe their mathematics; for example, `Suggested.lean`, lines 306–307, describes the derivative of flux as `levelIntegral Φ (div a)`.

Headline coverage: Reynolds' theorem (§2.1); transport of forms, flux and circulation (§§3.1–3.2); transported fields (§3.3); regular-level continuity, derivatives and moving-level balances (§§4.1–4.3); and volume, flux and averaged shell balances (§§5.1–5.2) all have signatures on native carriers. The six prose consequences reduce to these statements. No headline is replaced by a stand-in.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| `jacobian` | `X(x,y)=(x+y²,y)` | Rows `(1,2y),(0,1)`; transposition would move `2y` to the other entry | Matches convention | none |
| `dv` | identity; zero field; empty index | `n`; `0`; empty sum `0` | Matches divergence | none |
| `fluxDensity` | `Z(s)=(s,0)`, `v=(0,1)`; reversed parameter | `−1`; `+1` | Orientation detected | none |
| `IsPeriodic` | constant; `cos(2πz)`; `z` | Shift changes values by `0`, `0`, `1` | Nonperiodic model excluded | none |
| `cube` | `n=0,1,2` | Measures `1,1,1`; carriers singleton, interval, square | Correct empty-product convention | none |
| §1.1 Piola identity | shear; swapped adjugate indices | Column divergences `0,0`; wrong row divergence `−2` | True | none |
| §1.1 Piola transform | polar coordinates, `a=x`; singular `X=(x²,0)` | Polar: `div(r²,0)=2r=r·2`; singular: `0=0` | No inverse needed | none |
| §1.2 determinant derivative | `X(t,z)=(tz₁,z₂)`, including `t=0` | `J=t`, derivative `1`; `div(z₁,0)=1` | True at singular derivative | none |
| §1.2 conservation form | `X=tz`, `ρ=t⁻ⁿ`, `Γ=ρx/t` | `Jρ=1`; relative flux `0`; source `0`; both sides `0` | True | none |
| Scaling negative controls | `n=0`, `t=1`; collapse at `t=0` | Density derivative `0`, not nonzero; singleton self-map injective, not noninjective | Prose fails | R02 |
| §2.1 determinant velocity | `X=z³eᵗ`, `u=x` | `J=3z²eᵗ`; `J'=J·1`; at `z=0`, `0=0` | True | none |
| §2.1 exponential formula | `X=−zeᵗ`; disconnected-time example | `−eᵗ=(−eᵗ⁰)eᵗ⁻ᵗ⁰`; disconnected case gives `2ⁿ≠1` | Interval hypothesis necessary | none |
| §2.1 determinant positivity | dilation from identity; dimension zero | `eⁿᵗ>0`; empty determinant `1>0` | True | none |
| §2.1 Reynolds theorem | `K=[−1,1]`, cubic motion; empty `K`; dimension-zero density `f=t` | `2eᵗ=2eᵗ`; `0=0`; `1=1` | Singular and degenerate cases agree | none |
| §2.1 volume consequence | rotation; disconnected scaling with `u=0` | Derivative `0`; volumes `|K|` and `2ⁿ|K|` on separate components | Component restriction necessary | none |
| `IsMotion` | `X=tz,V=z`; erroneous `V=0` | Time derivative `z`; spatial velocity derivative identity versus `0` | Wrong velocity excluded | none |
| §3.1 cube transport | `η=dx`, `X=tz`; planar area form, `X=tz` | `1=V(1)−V(0)`; `2t=t+t` from two face pairs | Face signs agree | none |
| §3.1 torus transport | circle radius `t`, `η=x dy`; `k=0` | `πt²` differentiates to `2πt`; zero-degree case gives the chain rule | True | none |
| §3.2 closed flux | circle, `a=x`; `n=0`, `a(t,x)=t+x`, `X=t` | `2πt²` differentiates to `4πt`; point flux derivative `2=1+1` | True | none |
| §3.2 circulation | circle, `A=(−y,x)`; gradient field | `4πt=2πt+2πt`; gradient gives `0=0` | Curl sign agrees | none |
| §3.2 surface boundary | unit square scaled by `t`, constant normal field | Flux derivative `2t`; bulk `0`, boundary correction `−(−2t)` | Boundary sign agrees | none |
| §3.3 transported-field equivalence | shear; dilation in dimension three | Shear `a=(t,1)`, both equations give `(1,0)`; dilation `a=e⁻²ᵗa₀`, both give `−2a` | Both directions use the supplied positive determinant | none |
| §3.3 flux preservation | `DY=diag(2,3)`; singular `DY=diag(1,0)` | Invertible: `−1=−1`; singular, `v=0,v'=(0,1)`: `−1≠0` | Nonzero determinant necessary and supplied | none |
| `levelIntegral` | `Φ=x` on `ℝ`; `Φ=|x|²` on `ℝ³`; critical planar level | `f(c)`; for `f=1`, `2π√c`; at planar `c=0`, `0` | Gradient weight and totalized critical value identified | none |
| `dvE` | identity on `ℝ²`; zero field | Trace `2`; trace `0` | Agrees with coordinate divergence | none |
| §4.1 continuity | `Φ_t=x²/t²`, positive `t,c`; empty levels | Integral of `1` is `t/√c`, continuous; empty levels give `0` | True under closed-shell hypothesis | none |
| §4.1 sublevel derivative | spheres; ellipse `x²/4+y²`; critical planar level | `2π√c=2π√c`; `2π=2π`; critical right derivative `π≠0` | Regularity necessary | none |
| §4.1 whole sublevel consequence | sphere with critical point inside | Inner fixed content derivative `0`; total derivative `2π√c` | True | none |
| §4.2 flux derivative | radial `a=x`; punctured radial field; level outside shell | `6π√c=3·2π√c`; constant flux `4π` has derivative `0`; outside-shell slopes `−1,+1` | Lean true; prose overbroad | R01 |
| §4.2 tangential field | rotation, `h=x`; non-solenoidal field; outside-shell `b` | `0=0`; omitted-divergence control `πc/2`; outside-shell counterexample `1≠0` | Lean true; prose overbroad | R01 |
| §4.3 moving sublevel | planar `Φ=|x|²/t²`, `ρ=1,Γ=0` | Area derivative `2πct`; correction `−πt²(−2c/t)=2πct` | True | none |
| §4.3 moving shell | same motion, levels `1,4`; equal endpoints | Derivative `6πt`; boundary difference `6πt`; equal endpoints `0=0` | Upper/lower signs agree | none |
| `shellJacobian` | circles; polar/toroidal angle reversal | Circle `2πr`; torus sign reverses with angle order | Determinant orientation fixed | none |
| §5.1 volume | circles; major-radius-three tori; `n=0`, `X=r³` | Derivatives `2πr`, `12π²r`, `3r²`; corresponding integrals identical | True, including `J=0` | none |
| §5.1 flux | circles with `a=x`; reversed orientation | `4πr=2πr·2`; reversal gives `−4πr` on both sides | True | none |
| §5.1 averages | circles with `a=x`, `r>0` | `V'=2πr`, average radial component `r`, flux `2πr²` | Nonzero-J normalization valid | none |
| `relativeFlux` | circles radius `tr`, `ρ=1,Γ=0`; stationary circle | `−2πtr²`; stationary, zero physical flux gives `0` | Surface velocity term necessary | none |
| §5.2 averaged balance | circles radius `tr`, `ρ=1,Γ=0` | `4πtr−4πtr=0`; integrated source `0` | True | none |
| §5.2 between two surfaces | same motion, `r₀=1,r₁=2`; reversed bounds | Content derivative `6πt`; flux correction `6πt`; reversed bounds give `−6πt` | True | none |
| §5.2 normalized balance | same circles | `V'=2πt²r`, relative normal average `−r/t`; derivatives sum to `4πtr−4πtr=0` | Agrees with determinant form | none |
| §5.2 fixed content | fixed circles, `Γ=x`; expanding circles, `ρ=e⁻ᵗ` | `F=2πr²=∫S`; second example `F₁−F₀=r₀−r₁=∫JS` | Source term necessary | none |

Downstream use: Reynolds' theorem, 7 clauses: compact measurable domain → §2.1 hypotheses; motion and velocity → §2.1 hypotheses; injectivity → §2.1; change of variables → `MeasureTheory.integral_image_eq_integral_abs_det_fderiv_smul`; mixed derivative → `TauCeti.hasDerivAt_fderiv_slice_of_contDiffAt_velocity`; determinant and absolute determinant evolution → §2.1; integral differentiation → `hasDerivAt_integral_of_dominated_loc_of_deriv_le`.

Downstream use: frozen-field flux conservation, 5 clauses: local flow and initial identity → §3.3 hypotheses; transported-field equation → `det_smul_eq_jacobian_mulVec`; differentiable hypersurface → `fluxDensity_comp_eq` hypotheses; positive determinant → `det_jacobian_pos`; flux comparison → `fluxDensity_comp_eq`. The application elaborates without a new nonvanishing assumption.

Downstream use: balance between moving tori, 6 clauses: periodic `C²` parametrization → §5.2 hypotheses; density and physical flux → §5.2 hypotheses; signed content → `shellJacobian`; relative flux → `relativeFlux`; local conservation → §1.2; integration between radii → `hasDerivAt_content_moving_shell` and the interval fundamental theorem of calculus.

- Source sample: all 11 named sections read; 0 of 19 substantive locator groups verified against full text, across 8 unavailable books; bibliography and repeated equation mentions excluded from the locator count.
- Eleven Tau Ceti declarations opened at `9843f4f`: `Matrix.sum_fderiv_adjugate_eq_zero_of_comm` (`TauCeti/Analysis/Calculus/FDeriv/Adjugate.lean:50`), `Matrix.sum_fderiv_mulVec_eq_trace_of_sum_fderiv_eq_zero` (`TauCeti/Analysis/Calculus/FDeriv/Matrix.lean:185`), `Matrix.fderiv_det_apply_adjugate` (`TauCeti/Analysis/Calculus/FDeriv/Det/Basic.lean:184`), `TauCeti.hasDerivAt_fderiv_slice_of_contDiffAt_velocity` (`TauCeti/Analysis/Calculus/ParametricFDeriv/Velocity.lean:61`), `ContinuousLinearMap.normDet_adjoint_eq_norm` (`TauCeti/Analysis/InnerProductSpace/NormDet/Basic.lean:383`), coarea (`TauCeti/MeasureTheory/Function/Coarea/Integral.lean:572`), compact-support divergence (`TauCeti/MeasureTheory/Integral/DivergenceTheorem/CompactSupport.lean:63`), weak primitives (`TauCeti/Analysis/Sobolev/WeakDeriv/Interval.lean:260`), flow determinant (`TauCeti/Dynamics/Flow/Volume.lean:125`), Cauchy formula (`TauCeti/Analysis/PDE/Incompressible/CauchyFormula.lean:125`), and flow pullback (`TauCeti/Geometry/Manifold/DifferentialForm/Flow/TimeDependent.lean:136`). The latter comparisons have stronger or different hypotheses than the owned targets.
- Four Mathlib definitions/conventions opened at `9a422c5`: `extDeriv_apply` (`Mathlib/Analysis/Calculus/DifferentialForm/Basic.lean:199`), `LinearMap.trace` (`Mathlib/LinearAlgebra/Trace.lean:75`), `gradient_eq_deriv'` (`Mathlib/Analysis/Calculus/Gradient/Basic.lean:225`), and `Measure.euclideanHausdorffMeasure_zero` (`Mathlib/Geometry/Euclidean/Volume/Measure.lean:82`); integral and ODE inputs also checked through their elaborated types.
- Eight cross-roadmap ownership/application citations resolved: GeometricMeasureTheory §§2.4, 4.3, 6.2; FlowMatching §§1.2–1.4; DifferentialGeometry Layers 3, 5; IncompressibleFluids §6.1; SobolevDifferentialForms §§3.6, 4.1; RiemannianGeometry R5a; FluidMechanicsAndKineticTheoryDictionary §2.2; QuasilinearHyperbolicSystems §5.3. No changed `Needs` line consumes another roadmap, so no supplier-citation table is required.
- Automatic checks all passed, including the targeted build and supplier-gap check. Independent dependency output: `depcheck: 169 roadmaps, 1166 edges, 0 problem(s)`. Independent section output: `sections: 0 finding(s) against acdc36807fd1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`. No failures set aside.
- Independent elaboration: original file succeeds with exactly 22 `sorry` warnings and no others; all 34 declarations checked with `#check @name` on a copy, with no discrepancy in retained theorem binders. `jacobian` needs no finite-index instance to define it, and `dvE` uses the library's total trace; their finite-dimensional uses retain the needed instances. All 22 one-tactic probes retain `sorry`; downstream and numerical-value probes elaborate.
- Change/text audit: new folder, 1019 added lines, no outside-folder changes, no removed base items, no fingerprint transitions. The PR's 22 admitted targets, 2 proved declarations and 6 prose targets match this head. `metadata.toml` has the appropriate `core = true`.
- Filed text: none found.

Overlap check: read QuadraticFunctionalsWithSingularEndpoints (#10000), FastPhasesAndAdiabaticInvariants (#10037), LinearFlowsOnToriAndSmallDivisors (#9848), IncompressibleFlows (#237), PeriodAndActionIntegralsOfPotentialWells (#9998), FluidMechanicsAndKineticTheoryDictionary, FluidInterfacesAndBoundaryLayersDictionary and IncompressibleFluids; no jointly owned target found. IncompressibleFluids owns Euler-specific Kelvin/Cauchy results; the dictionaries own their fluid models and boundary/interface notions; the five open roadmaps own singular quadratic forms, adiabatic averaging, torus cohomological equations, PDE solution theory and potential-well integrals respectively. Also read FlowMatching (globally Lipschitz flow transport), GeometricMeasureTheory (coarea/perimeter), DifferentialGeometry (manifold forms/Stokes), SobolevDifferentialForms (weak pullback) and RiemannianGeometry (immersion volume variation). This roadmap owns general moving-integral identities, including singular motions and arbitrary transported fields. The object search also found Piola applications in EllipticSystemsAndElasticity §1.2, RealVariableHarmonicAnalysis §10.2 and FormalLagrangeInversion §6.2; these use the identity rather than owning this nonlinear transport theorem. SobolevDifferentialForms explicitly excludes vector-field Piola transforms. No board package was listed for an additional ownership comparison.

Source independence: 0 passages compared with 0 full source texts; the requested wording comparison could not be performed. Jardin has the largest share, 5 of 19 substantive locator groups. Jardin's contents could not be read, so arrangement independence is unverified; the visible dependency chains are §§1.1→1.2→5.2, §§3.1→3.2→5.1, and §§4.1→4.2/4.3.

Research link: the README connects Reynolds transport and Cauchy/Kelvin kinematics to fluid mechanics (Chorin–Marsden 1993; Majda–Bertozzi 2002), and regular-level averages and moving-shell balances to toroidal-plasma transport (D'haeseleer et al. 1991; Jardin 2010). These connections rest on the README; full-text verification was unavailable.

Scope: mainstream mathematics — analysis/geometry; verified venues: [Chorin–Marsden, Springer 1993](https://link.springer.com/book/10.1007/978-1-4612-0883-9), [Ciarlet, SIAM 2013](https://epubs.siam.org/doi/abs/10.1137/1.9781611972597.fm), [D'haeseleer et al., Springer 1991](https://www.mech.kuleuven.be/en/tme/research/energy-systems-integration-modeling/publications), [Frankel, CUP 2004](https://assets.cambridge.org/052194/1652/full_version/0521941652_pub.pdf), [Freidberg, CUP 2014](https://assets.cambridge.org/97811070/06256/frontmatter/9781107006256_frontmatter.pdf), [Majda–Bertozzi, CUP 2002](https://assets.cambridge.org/97805216/30573/frontmatter/9780521630573_frontmatter.pdf), [Jardin, CRC 2010](https://www.routledge.com/Aspects-of-Anomalous-Transport-in-Plasmas/Balescu/p/book/9781439810217), [Martinec, Birkhäuser 2019](https://link.springer.com/book/10.1007/978-3-030-05390-1); publisher metadata/frontmatter and the institutional bibliography were read.

The field test concerns integral identities, not physical models or numerical algorithms. The published-mathematics test is supported by these established books; exact hypotheses remain uncertified. No cited textbook author matches `bjbraams`; the matching `bjbraams/lean-plasma` repository is cited as prior implementation, not as the sole origin of a central notion. The importance/fit test is supported by the fluid/transport applications and immediate contact with the pinned adjugate, differential-form, Jacobian and coarea APIs. No scope exception was needed.

## Not verifiable

- Ciarlet, Theorem 7.1-4, p. 461: the sources service reached SIAM but received HTTP 403; statement, wording and hypotheses not read.
- Chorin–Marsden, pp. 8–10 and 21–22: the service classified the Springer DOI as paywalled/uncertified; no full text read.
- Majda–Bertozzi, Proposition 1.3, p. 5, and Lemma 1.4, pp. 21–22: service reached Cambridge but could not retrieve text from that host.
- Frankel, Problem 4.3(1)–(2), p. 143: Cambridge text unavailable through the service; §3.1 has no separate locator for its Banach-valued generalization.
- Freidberg, §3.5, pp. 51–53: Cambridge text unavailable through the service.
- Martinec, (2.42), p. 44: Springer DOI classified paywalled/uncertified; no full text read.
- D'haeseleer et al., §4.9, pp. 85–92, especially (4.9.24)–(4.9.26), (4.9.32)–(4.9.33): institutional bibliography confirms publisher permission for its posted copy, but the sources service rejected author-page classification; text unavailable.
- Jardin, (6.18), §6.2.2, (6.25)–(6.28), (6.31)–(6.33), pp. 152–155: attempted DOI did not resolve; publisher catalogue confirms publication, but text and contents were not retrieved. §4.3 has no separate source locator.
- The no-`sorry` claims and reuse/licence comparison for `bjbraams/lean-plasma` at `800389f`: the repository URL could not be opened. No claim about its proofs was certified.

## Source issues

- none

## For the human reviewers

- Not tested: none of the eight cited books was available in full text. Source support and wording remain unchecked; Jardin's contents, carrying the largest locator share, were unavailable for the arrangement comparison.
- Reuse/licence: `TauCetiRoadmap/TransportTheoremsForMovingDomainsAndLevelSets/README.md`, lines 558–566, cites Braams's lean-plasma at `800389f` as Apache-2.0 prior formalization. Its files could not be opened, so code reuse and the claimed completed proofs were not compared.
