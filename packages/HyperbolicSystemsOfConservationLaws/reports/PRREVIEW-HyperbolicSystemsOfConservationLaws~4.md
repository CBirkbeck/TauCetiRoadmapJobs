# Review of HyperbolicSystemsOfConservationLaws (pull request #5757 at 8cd98ef)

**Verdict:** accepted

**Summary.** Accepted: no finding. Both findings of the previous review are repaired: §3.1 now has its own local theory for bounded `C¹` data, so Lax's global existence theorem for monotone data is no longer vacuous, and the Matsumura–Nishida theorem and John's upper bound are stated in `Suggested.lean`. There are three small corrections and one format note, none blocking, and one question for the author. Most of the cited books and articles could not be read, so the comparison of the text with its sources is left to the human reviewers.

## C01 — The module docstring gives no missing carrier for the three headline theorems it leaves out

The Summary names Kawashima's theorem (§10.3), its analogue for balance laws (§11.1) and the relaxation limit of the Jin–Xin system (§11.3). The module docstring of `Suggested.lean` calls the first two "statable with the Sobolev definitions copied for §§10.4 and 11.4" and says of the third that it "needs a notion of solution of the Jin–Xin system that this file does not define". Neither is a carrier that the pinned libraries lack, so a reader cannot tell why the three are absent while their instances (`exists_global_navierStokesFourier`, `exists_global_dampedPSystem`) are stated.

Two repairs would do. State §11.1 itself: its solutions are classical for `s ≥ ⌊n/2⌋ + 2`, so a predicate of the size of `IsDampedPSolution`, for a flux family and a source on `EuclideanSpace ℝ (Fin n)`, with the hypotheses (Q), (E) and (SK) as written in the README, suffices. Or say in the docstring that the two stated instances stand for §§10.3 and 11.1, and that §11.3 is left to the README because its solutions for `BV` data are weak solutions of a semilinear system, whose definition the file does not carry.

## C02 — §§10.3 and 10.4 do not say in which sense a solution with `H³` data solves the system

In §10.3 with `s = ⌊n/2⌋ + 2` and in the Matsumura–Nishida bullet of §10.4 (line 1409: "data with `‖(ρ₀ − ρ̄, v₀, θ₀ − θ̄)‖_{H³} ≤ δ` have a unique global solution"), the second derivatives of `v` and `θ` lie in `H¹(ℝ³)` and are not continuous, so the solution is not classical and the class in which it is unique is not fixed. The Lean statement avoids this by taking smooth data and `IsNSFSolution`. For `(ρ − ρ̄, v, θ − θ̄) ∈ C([0, ∞); H³)` every term of the system is locally square integrable, so "in the sense of distributions" and "almost everywhere" give the same solutions; one clause in §10.3 choosing either would settle both sections.

## C03 — Several locators still give no number

As in the previous review: §§5.2, 5.4 and 7.2 (lines 782, 851, 1012) cite "Bressan, the chapter on Glimm's scheme", §§1.2 and 10.1 cite "Serre, volume 1" and "Serre, volume 2", and the main results are cited by chapter or by article only. Chapter numbers throughout, and theorem numbers at the interaction estimate, the uniqueness theorem behind the first bullet of §7.3, Kawashima's decay theorem of §10.3 and the theorem of Yong used in §11.1, would let a reader find them; §9.2 already does this with "Bianchini and Bressan 2005, Theorem 1".

## N01 — The `*Needs:*` line of §3.1 lists CompressibleEulerEquations §7.1, which only a Check now uses

Since the local theory of §3.1 is proved by characteristics, no bullet of §3.1 rests on that section; the first Check quotes its blow-up time `e^{1/2}/√2`. Marking the item "(Check only)" would keep an implementer from waiting for it.

## Questions for the author

- §8.3: is `C¹` jointly in `(ε, a)` what Liu 1975 proves for the composite wave curves? At the junction of a rarefaction and a mixed curve on `M_k` I can check only that the tangents agree. The article is paywalled.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.2 Godunov form, `isSymm_hessian_comp_fderiv` | Burgers `η = u²/2`; p-system `p = 1/v` at `(2, 3)` | `ψ = w³/6`, `ψ′ = w²/2 = f`; `D²ηDf = [[0, −1/4], [−1/4, 0]]` | agrees | none |
| 1.4 `ae_eq_of_isEntropyAdmissible` | Burgers on `[−M, M]`; `K` a segment | `q(a ∣ b) = (a − b)²(2a + b)/6`, `s = M`; `η(a ∣ b) ≥ α∣a − b∣²/2` on segments of `K` | true | none |
| 2.2 Hugoniot locus, p-system in the large | `γ = 3`, `κ = 1/3`; `p = 1/v`, `v = 0.9` | meet iff `u_R − u_L < 1/v_L + 1/v_R`; `v_M = 1/(1 − a)`; change `−4.87·10⁻⁵`, series `−σ³/24` | agrees; sources unread | none |
| 2.3 entropy equation, `exists_strictConvex_entropy` | `γ = 3`, `κ = 1/3` | `a = 1/(2θ)`, `b = −1/(2θ)`; `η_wz = 1/6`, `aη_w + bη_z = −1/6` | agrees; sources unread | none |
| 2.4 `mem_of_strict_invariantRegion`, p-system region | first touching time; `γ = 3` | `∂ₜg ≤ dG(F) < 0` at a maximum; `D²w(r₂, r₂) = c′ < 0`; region `∣u∣ ≤ 1 − 1/v` | true; source unread | none |
| 3.1 local theory and global existence | `w₀ = tanh x`; `w₀ = −e^{−x²}`; `γ = 3` | monotone nonconstant data admitted; `ρ′ = −e^{−h}∂_wλρ² ≤ 0`; `h = log θ`, `β = 1`; time `1.1658` | no longer vacuous | none |
| 3.1 `lifespan_le_of_deriv_neg`, `deriv_le_of_monotone` | `T ≤ 0`; data in `R` | `(1/ρ)′ ≥ β`; `w_x(t) ≤ e^{h(0) − h(t)}w₀′ ≤ e^{H₂ − H₁}C₀` | true | none |
| 3.2 `lifespan_le_of_genuinelyNonlinear` | `m = 0`; `m = 1` Burgers; concave flux; `T ≤ 0`; `C¹` against `C²` solutions | `φ ≠ 0` impossible for `m = 0`; `T_ε = 1/(ε max(−φ′))`; `r = −1` normalises `−f″ > 0`; `C¹` solution with bounded gradient is the `C²` one | true; sources unread | none |
| 3.3 linear degeneracy | `λ = z`, `μ = w`; control `λ = w` | `(e^hw_x)′ = 0`; blow-up by `√2e^{1/2}` | agrees | none |
| 5.1 `contDiff_two_waveCurve` | `p = 1/v` at `(1, 0)` | branches differ by `−σ³/24`; third derivatives differ by `1/4` | true | none |
| 5.2 interaction estimate | linear; Burgers; `1`-wave then `2`-wave | `γ = α + β`, `𝒟 = 0` | agrees; sources unread | none |
| 5.4 `eVariationOn_glimmApprox_le` | cell indexing; `m = 1` | cell `i` of step `n + 1` centred at `(2i + n + 2)h`; `V = TV` | not vacuous; sources unread | none |
| 6.1 consistency | Burgers `1, 0`, `τ = h/2`; `θ ≡ 0.9` | frequencies `5/8`, `3/8`, mean `h/4` per step: speed `1/2`; control speed `−2` | agrees; source unread | none |
| 6.2 `ae_isEquidistributed` | indicator of `[0, 1)` | mean `1/2`, variance `1/(4N)`; countably many rational intervals | true | none |
| 6.3 dissipation, both Lean forms | Burgers `a = 1` | `E′ = s′η(a ∣ H) = ε²/4`, `E = ε³/12`, direct value `ε³/12`; `E(−1) = −1/12` | true | none |
| 7.2 `hasBVAlongCurves_of_glimm` | advection, `Λ = 1` | trace `u₀(x − γ(x))`, increasing for `β < 1`; `β < τ/h ≤ 1/Λ` | agrees; sources unread | none |
| 7.3 uniqueness for every `β`, `tendsto_glimmApprox_semigroup` | supplier §9.4 with its one `β` | smaller `β` asks fewer curves; `u(t) − ū` integrable, variation `≤ CTV(u₀)`: a datum of §9.3 | consistent | none |
| 7.4 finite speed, Riemann data | one step of the scheme | dependence widens by `h` per step `τ`; `R_L` has variation `≤ 2(∣u_L − ū∣ + ∣u_R − ū∣)` | agrees | none |
| 8.1 Liu's condition, `entropyDissipation_nonpos_of_liuE` | `u³`, `a = 1`; quartic; `a = b` | `s = 3 + 3ε + ε²`, min `3/4`; chord slope `−2` at `k = 0`; `E = ∫_{ε_b}^0 (s − s_b)η″ε ≤ 0`; `0 ≤ 0` | true | none |
| 8.2 `riemann_nonconvex` | `u³`, `1 → −2` | `2c² − c − 1 = 0`, `c = −1/2`, slope `3/4`; fan `−√(ξ/3)` to `ξ = 12` | true | none |
| 9.1 viscous Cauchy problem | scaling; Burgers profile | `v_t + Av_x = ε²u_xx = v_xx`; `4ε log 2` | agrees | none |
| 9.2 `viscous_uniform_BV` | Bianchini–Bressan Theorem 1; diagonal; nilpotent `A` | (1.15)–(1.17) as written; `2√(εt/π)TV`; control `√(t/(πε))`; bounded solutions unique by Duhamel | agrees with source | none |
| 9.3 `tendsto_viscous_semigroup` | Bianchini–Bressan Theorem 1, convergence clause | limits are a Lipschitz semigroup, weak solutions for `A = Df`, equal to Glimm limits | agrees with source | none |
| 10.2 `shizutaKawashima_iff` | `N = 0`; `n = 0`; `ξ = 0`; viscous p-system | both sides true; `ν = 0 ≤ 0`; `ν² + μξ²ν + c²ξ² = 0`; `σ ↦ tσ` scales `A`, `B` by `t`, `t²` | true | none |
| 10.3 local and global solutions | heat equation; viscous p-system `n = 1`, `s = 2`; Burgers–heat control | `t^{−n/4}`; `2 ≥ ⌊1/2⌋ + 2`; blow-up at `e^{1/2}/(√2δ)` | Checks agree; source unread | C02 |
| 10.4 Matsumura–Nishida, `exists_global_navierStokesFourier` | multipliers `Rθ/ρ, 1, 1/θ`; `2μ + 3λ ≥ 0`; smooth data | couplings `Rθ`, `Rρ` both ways; `2μ + λ ≥ 4μ/3 > 0`; `(κ/θ)Δθ = div((κ/θ)∇θ) + κ∣∇θ∣²/θ²`; `Hᵏ` persists, so `C²` up to `t = 0` | true; source unread | C02 |
| 10.5 `exists_viscousProfile_iff` | `u³`, `1 → −1/2`; p-system | `g = (k − 1)(k + ½)²`; `Φ′ = g(Φ)/ε` monotone between zeros; `μsV′ = −(p(V) − p(v_L) + s²(V − v_L))` | true | none |
| 11.1 global existence | Jin–Xin; damped p-system | `A(1, f′) = (f′, a)`; `(∇η − ∇η̄)·Q = −αu² = −∣Q∣²/α` | agrees with Bianchini–Hanouzet–Natalini Theorem 2.5 | C01 |
| 11.2 `jinXin_dispersion_re_nonpos_iff`, interlacing | `ξ = 0`; `b² = a` | roots `0`, `−1/ε`; root `−i√aξ`; criterion `aξ²/ε² ≥ b²ξ²/ε²` | true | none |
| 11.3 Natalini | corners of the region | `u = (z⁺ − z⁻)/(2√a) ∈ [−M, M]`; `z^±_t ± √az^±_x = (f(u) − v)/ε` | agrees; source unread | C01 |
| 11.4 `exists_global_dampedPSystem` | linearisation | `ν² + αν + c²ξ² = 0`; `A(1, 0) = (0, p′)` | true | none |

Downstream use: Glimm limits are the trajectories of the standard Riemann semigroup (§7.3, Summary), 6 clauses: strictly hyperbolic system with genuinely nonlinear or linearly degenerate fields → FiniteVolumeSchemesAndHyperbolicSystems §8.2; Glimm approximation → §5.3; equidistributed `θ` → §6.1; data of small variation with `u₀ − ū` integrable → FiniteVolumeSchemesAndHyperbolicSystems §9.3; `S` and `D` → FiniteVolumeSchemesAndHyperbolicSystems §9.4; uniqueness for the `β` of a Glimm limit → §7.3, first bullet.

Downstream use: vanishing viscosity approximations converge with uniform bounds (§§9.2–9.3, Summary), 5 clauses: viscous solution → §9.1; small variation near `ū` → Mathlib `eVariationOn`; `L¹` stability → §9.2; weak solution in the limit → FiniteVolumeSchemesAndHyperbolicSystems §8.1; identification with `S` → §7.3, first bullet.

Downstream use: global small solutions of the Navier–Stokes–Fourier system (§10.4, Summary), 6 clauses: the system → §10.4; `H³(ℝ³)` norms → CompressibleEulerEquations §4.1; continuity in `H³` → CompressibleEulerEquations §4.1 (`IsContinuousIn`); the notion of solution → `IsNSFSolution` for smooth data, not fixed in the README for `H³` data (C02); global existence → §10.3; uniqueness and decay → §10.3, README only. In Lean: `exists_global_navierStokesFourier` elaborates.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | CompressibleEulerEquations §4.1 | yes | yes | the four Sobolev definitions agree with its `Suggested.lean` text for text |
| Conventions | FiniteVolumeSchemesAndHyperbolicSystems §§8.1, 8.2 | yes | yes | `riemannData`, `IsWeakConservationLaw`; `IsStrictlyHyperbolicOn` (with `U` open), `IsGenuinelyNonlinearOn`; the thirteen copied definitions agree text for text |
| 1.1 | CompressibleEulerEquations §1.2 | yes | yes | the conservative form `∂ₜρ + div(ρv) = 0`, `∂ₜ(ρvⁱ) + Σⱼ∂ⱼ(ρvⁱvʲ) + ∂ᵢp = 0` is proved equivalent there for `C¹` pairs |
| 1.2 | CompressibleEulerEquations §2.1 | yes | yes | `QuasilinearSystem` with `A⁰` positive definite, `Aⁱ` symmetric; its symmetrisation bullet with `S = D²η`, `Mʲ = Dfⱼ`; it asks smooth coefficients, and the README says "for smooth `η`" |
| 1.2 | FiniteVolumeSchemesAndHyperbolicSystems §7.1 | yes | yes | `entropyFluxPotential w f qf u = ⟪w(u), f(u)⟫ − qf(u)` stands in the opening of its Layer 7, which §7.1 uses; the README says "Layer 7's" in the text |
| 1.3 | FiniteVolumeSchemesAndHyperbolicSystems §8.1 | yes | yes | Rankine–Hugoniot for a single jump by the divergence theorem on the two half-planes, the route reused |
| 1.3 | HamiltonJacobiAndConservationLaws §§6.1, 6.3 | yes | yes | §6.1: Kružkov solutions and the entropy-pair bullet (convex `C¹` `η`, locally Lipschitz `q`); §6.3: the profile `½(1 − tanh((x − t/2)/(4ε)))`, for the Check |
| 2.2 | FiniteVolumeSchemesAndHyperbolicSystems §§8.2–8.3 | yes | yes | `IsLaxShock` with `λ_k(b) < s < λ_k(a)`; Hugoniot curve with `H′(0) = r_k(a)`, Lax exactly for `ε < 0` |
| 2.4 | PDE §§6.3, 6.5 | yes | yes | §6.3: heat semigroup on `BUC` and Duhamel's formula; §6.5: Cauchy and Duhamel potentials with kernel estimates, used for the perturbed semilinear solutions |
| 3.1 | CompressibleEulerEquations §7.1 | yes | yes | used by the first Check only: its Burgers Check gives `e^{1/2}/√2 ≈ 1.1658` (N01) |
| 3.2 | CompressibleEulerEquations §7.1 | yes | yes | `2k > n + 2` holds for `k = 2`, `n = 1`; continuation by `∫‖∇U‖_∞` and compact values |
| 3.2 | FiniteVolumeSchemesAndHyperbolicSystems §8.2 | yes | yes | `IsStrictlyHyperbolicOn`, `IsGenuinelyNonlinearOn` (`∇λ_k · r_k > 0`) |
| 3.3 | CompressibleEulerEquations §7.1 | yes | yes | local solution and the same continuation criterion |
| 4.2 | FiniteVolumeSchemesAndHyperbolicSystems §8.2 | yes | yes | speeds `λ_k ∈ C¹(U)`, strictly increasing in `k` at each state |
| 4.3 | HamiltonJacobiAndConservationLaws §§5.2–5.4, 6.1, 6.4 | yes | yes | minimizers `y(t, x)` nondecreasing, `u(t, x⁻) ≥ u(t, x⁺)`, one-sided inequality `z/(θt)`; Oleinik uniqueness; Riemann problem; §6.4 identifies Kružkov and Lax–Oleinik solutions for uniformly convex `f` |
| 5.1 | FiniteVolumeSchemesAndHyperbolicSystems §§8.4–8.5 | yes | yes | wave curves `Φ`, `C¹` in `(ε, a)`, `∂_εΦ(0, a) = r_k(a)`; Lax's theorem on a neighbourhood `V` with fans in `V` |
| 5.3 | FiniteVolumeSchemesAndHyperbolicSystems §8.2 | yes | yes | `IsRiemannFan` and fans are weak solutions |
| 6.1 | FiniteVolumeSchemesAndHyperbolicSystems §8.1 | yes | yes | `IsWeakConservationLaw` with `C¹` test functions on `[0, ∞) × ℝ` |
| 6.3 | FiniteVolumeSchemesAndHyperbolicSystems §§8.3, 8.5 | yes | yes | Lax shocks for `ε < 0` on the Hugoniot curve; the Riemann fan near a state |
| 7.1 | FiniteVolumeSchemesAndHyperbolicSystems Layer 9 | yes | yes | `IsApproxJumpPoint`, `SatisfiesLaxAtJumps` (`λ_k(b) ≤ σ ≤ λ_k(a)` for some `k`) in the layer's opening |
| 7.2 | FiniteVolumeSchemesAndHyperbolicSystems Layer 9 | yes | yes | `HasBVAlongCurves u β` in the layer's opening |
| 7.3 | FiniteVolumeSchemesAndHyperbolicSystems §§9.3–9.4 | yes | yes | uniqueness there for one `β > 0`; every `β` is this roadmap's §7.3 |
| 7.3 | HamiltonJacobiAndConservationLaws §6.4 | yes | yes | the entropy semigroup, for the case `m = 1`; FiniteVolumeSchemesAndHyperbolicSystems §9.4 has the same Check with `C = 1` |
| 7.4 | FiniteVolumeSchemesAndHyperbolicSystems §§8.1, 8.5, 9.4 | yes | yes | `riemannData`; uniqueness of the fan; trajectories of `S` are the only weak solutions with the two conditions |
| 8.1 | HamiltonJacobiAndConservationLaws §6.1 | yes | yes | the piecewise `C¹` bullet with Oleinik's condition E, `(f(k) − f(u_l))/(k − u_l) ≥ ṡ` |
| 8.1 | FiniteVolumeSchemesAndHyperbolicSystems §8.3 | yes | yes | Hugoniot curves in a genuinely nonlinear field, where Liu's condition is compared with Lax's |
| 8.2 | HamiltonJacobiAndConservationLaws §§5.4, 6.1–6.2, 6.4 | yes | yes | convex Riemann problem; condition E; uniqueness; existence for locally Lipschitz `f` and the scaling `(S(λt)u₀)(λx)` |
| 8.3 | FiniteVolumeSchemesAndHyperbolicSystems §§8.2–8.5 | yes | yes | elementary waves, Hugoniot and wave curves and Lax's theorem, all there under genuine nonlinearity or linear degeneracy; the inflection case is this roadmap's |
| 9.1 | PDE §§6.3, 6.5 | yes | yes | Duhamel's formula; the pointwise bound at `m = 1` integrates to `∫|∂ₓΓ_t| ≤ C t^{−1/2}` |
| 9.1 | HamiltonJacobiAndConservationLaws §6.3 | yes | yes | scalar mild solutions by the contraction principle with `∫‖∇Γ_s‖ ≤ C s^{−1/2}` |
| 9.2 | FiniteVolumeSchemesAndHyperbolicSystems §8.2 | yes | yes | strict hyperbolicity near `ū` |
| 9.2 | HamiltonJacobiAndConservationLaws §6.3 | yes | yes | used by the scalar Check: `L¹` contraction and the translation estimate, hence `TV(uᵉ(t)) ≤ TV(u₀)` |
| 9.3 | FiniteVolumeSchemesAndHyperbolicSystems §9.4 and Layer 9 | yes | yes | the semigroup `S` and its uniqueness clause; the two conditions of the layer's opening |
| 9.3 | HamiltonJacobiAndConservationLaws §§6.3–6.4 | yes | yes | viscous solutions converge to the entropy solution for `f ∈ C²`, `u₀ ∈ L¹ ∩ L^∞`, for the case `m = 1` |
| 10.1 | CompressibleEulerEquations §1.2 | yes | yes | the barotropic system, as the example with no dissipation in the density |
| 10.3 | CompressibleEulerEquations §§4.1, 4.3, 7.1 | yes | yes | spaces `Hᵏ_Λ` with `Λ = 0`; products and composition; the iteration |
| 10.4 | CompressibleEulerEquations §§1.3, 4.1 | yes | yes | the full Euler system, for the negative control; `sobolevNormSq`, `sobolevNormSqVec`, `IsContinuousIn` |
| 10.5 | FiniteVolumeSchemesAndHyperbolicSystems §8.2 | yes | yes | `IsLaxShock` for `m = 2` |
| 10.5 | HamiltonJacobiAndConservationLaws §6.3 | yes | yes | used by the Check: the travelling wave `½(1 − tanh((x − t/2)/(4ε)))` |
| 11.1 | CompressibleEulerEquations §7.1 | yes | yes | local solutions and the continuation criterion for the symmetrized system |
| 11.3 | HamiltonJacobiAndConservationLaws §§6.1–6.2 | yes | yes | Kružkov solutions and their uniqueness, which identify the limit |
| 11.4 | CompressibleEulerEquations §4.1 | yes | yes | `sobolevNormSq`, `IsContinuousIn` |

Earlier findings (review at 2d0c832):

| earlier remark | passage at this head | status |
|---|---|---|
| R01 global existence of §3.1 vacuous | "For `C¹` data with values in `R` and bounded, uniformly continuous derivatives, there is a unique classical solution"; "the solution of the local theory is global" | repaired |
| R02 Matsumura–Nishida absent; John and Natalini unexplained | `exists_global_navierStokesFourier`, `lifespan_le_of_genuinelyNonlinear`; docstring on §11.3 | repaired (see C01 for the docstring's reasons) |
| C01 unused `IsSymmetricHyperbolicParabolic` | declaration and its README name removed | repaired |
| C02 locators without numbers | unchanged | not repaired (C03) |
| N01 `F_u(u, h(u))` | "`G(u)` the first `m − 1` components of `F(u, h(u))`" | repaired |
| question on the decay rate of §10.3 | "`‖w₀ − w̄‖_{H^{s+1}} + ‖w₀ − w̄‖_{L¹} ≤ δ`" | hypotheses strengthened; source still unread |

- Source locators checked against the text: 2 directly (Bianchini–Bressan, arXiv math/0111321v1, Theorem 1 with (1.15)–(1.18), for §§9.2 and 9.3); 2 through a restatement (Bianchini–Hanouzet–Natalini, arXiv 0805.3614v1, Lemma 2.4 for §10.2, Theorem 2.5 and Definition 2.3 for §11.1).
- Library declarations opened at the pin: `TauCeti/NumericalAnalysis/ConservationLaws/` holds `EntropyStableFlux.lean` only, as the Conventions say; the 30 `#check` lines elaborate; no Glimm scheme, Riemann invariants or Shizuta–Kawashima condition in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: 42 rows above, on main (every cited section opened); QuasilinearHyperbolicSystems (open) cites §§1.1, 1.2 and 1.4 of this roadmap, which exist with those subjects.
- Elaboration: `lake env lean` on `Suggested.lean` gives 30 `sorry` warnings and nothing else; the elaborated types were read against the README; the three "dropped binder" leads are instance arguments of copied definitions that do not use them.
- One-tactic probe: all 30 theorems stay open under `rfl`, `simp`, `infer_instance`, `tauto`, `simp_all`, `norm_num`, `positivity`, `grind`.
- Dependency check: `depcheck: 28 roadmaps, 117 edges, 0 problem(s)`. No change outside the folder.
- Description: read against the head; 30 theorems, eight Tau Ceti modules, the pins `f98bd9c` and `9a422c5`, the suppliers and the partial forms are as stated.

Overlap check: read FiniteVolumeSchemesAndHyperbolicSystems, HamiltonJacobiAndConservationLaws, CompressibleEulerEquations (main) and QuasilinearHyperbolicSystems (open); weak solutions, the Riemann problem near a state and the standard Riemann semigroup are owned by FiniteVolumeSchemesAndHyperbolicSystems, scalar entropy solutions by HamiltonJacobiAndConservationLaws, local well-posedness in `Hᵏ` by CompressibleEulerEquations, and entropy symmetrization and weak–strong uniqueness by this roadmap (QuasilinearHyperbolicSystems cites them); no other roadmap, open or on main, states the Glimm scheme, the Shizuta–Kawashima condition, the Jin–Xin relaxation or the invariant regions of Chueh, Conley and Smoller.

Source independence: 8 passages compared with 2 sources (Bianchini–Bressan 2005; Bianchini–Hanouzet–Natalini 2007), none shared beyond formulas; largest share Dafermos 2016, 12 of 62 locators; its text and table of contents could not be read; by the chapters the README cites, Layers 1, 2, 4, 5–7 and 8 draw on Chapters 3 and 5, 12, 10, 13, 8 and 9, not in the book's order: independent as far as that shows.

Research link: Layers 5–7 are Glimm (1965) with the uniqueness theory in Bressan (2000); Layer 9 is Bianchini and Bressan (2005), Theorem 1; Layers 10–11 are Shizuta–Kawashima (1985), Matsumura–Nishida (1980), Hanouzet–Natalini (2003), Yong (2004), Natalini (1996). Rests on the README's references and on the two texts read.

## Not verifiable

- 2.2, 5.2, 5.4, 6.2, 6.3, 7.2 (Lax 1957; Glimm 1965; Smoller, Chapters 17 and 19; Bressan 2000; Dafermos, Chapter 13): paywalled articles and books with no open copy.
- 2.3 (Lax 1971; Dafermos, Chapter 12): a book chapter and a book, not openly available.
- 2.4 (Chueh–Conley–Smoller 1977): the journal's host is not one the sources service can classify.
- 3.2 (John 1974; Liu 1979): paywalled.
- 6.1 (Liu 1977): Project Euclid returned its landing page and no text.
- 10.3 (Kawashima 1983; Shizuta–Kawashima 1985) and 10.4 (Matsumura–Nishida 1980): the thesis is on a host the sources service cannot classify; Project Euclid returned landing pages and no text for the two articles.
- 11.1 (Hanouzet–Natalini 2003; Yong 2004): paywalled; checked through the restatement in Bianchini–Hanouzet–Natalini only.
- 7.4, 9.1: no source is cited; checked by computation only.

Automatic checks set aside as false positives: the two names reported as found nowhere in the pinned libraries are theorems of CompressibleEulerEquations' own `Suggested.lean`, which the README cites as that roadmap's; the three "dropped binder" leads are instance arguments on copied definitions that do not use them.

## Source issues

- none

## For the human reviewers

- Not tested: Dafermos 2016 has the largest share of the locators (12 of 62); its text and contents could not be read, so wording and arrangement were not compared with it.
- Not tested: of the fifteen sampled sections only §9.3 was read against its source, and §11.1 against a restatement; the description says the text was not checked against the sources.
- Scope: §10.3 cites Kawashima's 1983 doctoral thesis (Kyoto University) for the nonlinear existence and decay theorems; the other sources are refereed books and articles (README, References).
