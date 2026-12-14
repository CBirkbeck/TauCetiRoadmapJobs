# Review of HyperbolicSystemsOfConservationLaws (pull request #5757 at 2d0c832)

**Verdict:** needs changes

**Summary.** Changes are needed: two findings. The global existence bullet of §3.1 is vacuous, because a nondecreasing datum that differs from a constant by an `H²` function is that constant, so Lax's global existence theorem for monotone data is not stated; and the Matsumura–Nishida theorem, which the Summary names as the main instance of Layer 10, is statable with the definitions `Suggested.lean` already copies and is absent, so no `Hˢ` statement tests Layer 10. The four findings of the previous review are repaired, the last one in part. There are two small corrections, one format note and two questions for the author; the comparison with the most-cited book, which could not be read, is left to the human reviewers.

## R01 (P1) — The global existence bullet of §3.1 applies to constant data only

The bullet (lines 530–535) assumes "`w₀′ ≥ 0` and `z₀′ ≥ 0`, and `(w₀, z₀) − (w̄, z̄) ∈ H²` for a constant state". An `H²(ℝ)` function is continuous and tends to `0` at `±∞`; a nondecreasing `w₀` with `w₀ − w̄ → 0` at both ends is `w̄`. So the hypotheses hold only for `(w₀, z₀) ≡ (w̄, z̄)`, the bullet proves nothing, and the sentence after it (lines 536–538), that solutions "exist for all time exactly when `w₀` and `z₀` are nondecreasing", says only that every nonconstant datum of the class blows up. Lax's theorem for monotone data, which the layer and the description announce, needs data with different limits at `−∞` and `+∞` (a compression-free profile such as `w₀ = tanh x`). The restriction comes from the supplier: CompressibleEulerEquations §7.1 takes `U₀ − Ū ∈ Hᵏ_Λ` for one constant `Ū`, and with a nonzero period group a nondecreasing periodic datum is constant as well. The Lean gradient bound `deriv_le_of_monotone` is not affected (it assumes no decay), but its docstring repeats that the continuation criterion of §7.1 "gives global solutions".

Smallest change: give §3.1 a local theory that admits such data and state the bullet for it. Either of these would do: (a) a target of §3.1 for the diagonal system itself, local existence, uniqueness and continuation while `w_x`, `z_x` stay bounded, for bounded `C¹` data with bounded uniformly continuous derivatives, by characteristics and a contraction (Mathlib's Picard–Lindelöf theorem and `ContractingWith.fixedPoint`); or (b) data `(w₀, z₀) = (W, Z) + H²` for a fixed smooth bounded profile `(W, Z)` with derivatives in `H²`, with the local theory proved for that class. Then the global existence bullet, its "exactly when" sentence and the docstring cite that target instead of CompressibleEulerEquations §7.1. §§3.2 and 3.3 use data `ū + εφ` and `(w̄, z̄) + H²` without monotonicity and need no change.

## R02 (P2) — The Matsumura–Nishida theorem is statable at the pins and absent, and no `Hˢ` statement tests Layer 10

The Summary states that the roadmap proves Kawashima's global existence "with Matsumura and Nishida's theorem for the compressible Navier–Stokes equations of a heat-conducting gas as its main instance". In `Suggested.lean` Layer 10 is tested by `shizutaKawashima_iff` (matrices) and `exists_viscousProfile_iff` (a scalar ordinary differential equation) only, and the module docstring now says of the theorems of §§10.3–10.4 and 11.1 that they are "statable with the Sobolev definitions copied for §11.4, of which the damped p-system is the representative". The damped p-system is an instance of §11.1 (a balance law with `n = 1`); it uses none of §§10.1–10.3, so an implementation that proved every statement of the file would have proved nothing about hyperbolic–parabolic systems in `Hˢ`.

I wrote the statement against the file as it stands: a predicate for a classical solution `(ρ, v, θ)` of the system of §10.4 in its non-conservative form (about fifteen lines of `fderiv` expressions on `ℝ × EuclideanSpace ℝ (Fin 3)`), and the theorem with data bounded by `sobolevNormSq univ 3 (ρ₀ − ρ̄) + sobolevNormSqVec univ 3 v₀ + sobolevNormSq univ 3 (θ₀ − θ̄) ≤ ENNReal.ofReal δ ^ 2` and conclusion `IsContinuousIn (sobolevNormSq univ 3) (Ici 0) ρ̄ ρ`, the same for `θ` and `sobolevNormSqVec` for `v`. It elaborates with no new import and no new Sobolev definition.

Smallest change: state the existence part of §10.4 that way, next to `exists_global_dampedPSystem`. John's theorem (§3.2) and Natalini's theorem (§11.3), which the Summary also names, are in the docstring's README-only list without a missing carrier; for each, state it or say in the docstring what it lacks.

## C01 — `IsSymmetricHyperbolicParabolic` is used by no statement

The definition of §10.1 is declared in `Suggested.lean`, and no theorem of the file mentions it; `shizutaKawashima_iff` takes its hypotheses on constant matrices directly. As it stands it asks an implementer for nothing. It would earn its place in the statement asked for in R02 (the normal form of §10.4 is symmetric hyperbolic–parabolic with `A⁰ = diag(Rθ/ρ, ρI₃, ρc_v/θ)`), or it can stay in the README as the prose definition it already is.

## C02 — Several locators still give no number

§§5.2, 5.4 and 7.2 cite "Bressan, the chapter on Glimm's scheme", while §7.3 cites "Bressan, Chapter 9"; §§1.2 and 10.1 cite "Serre, volume 1" and "Serre, volume 2"; the Summary says the sources "are cited by chapter or article". A reader cannot find the interaction estimate or the uniqueness theorem in a book from these. Chapter numbers throughout, and theorem numbers at the main results (the interaction estimate, the uniqueness theorem behind the first bullet of §7.3, the decay theorem of §10.3), would fix it; §9.2 already does this with "Bianchini and Bressan 2005, Theorem 1".

## N01 — `F_u(u, h(u))` in §11.2 reads as a derivative

In the interlacing bullet (line 1513) the equilibrium system is written `u_t + F_u(u, h(u))_x = 0`, where `F_u` is the `u`-component of the flux; two lines above, `∂_vq` is a derivative. "The first `m − 1` components of `F`" would avoid the clash.

## Questions for the author

- §10.3, the decay rate: does Kawashima's theorem give `(1 + t)^{−n/4}` for `s ≥ ⌊n/2⌋ + 2` with `‖w₀ − w̄‖_{L¹}` merely finite, as written, or does it ask for `‖w₀ − w̄‖_{Hˢ ∩ L¹}` small (and one more derivative)? The thesis is on the Kyoto University repository, a host I could not read through the project's sources service.
- §8.3: is `C¹` jointly in `(ε, a)` what Liu 1975 proves for the composite wave curves? At the junction of a rarefaction and a mixed curve on `M_k` I can check only that the tangents agree. The article is paywalled.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.2 Friedrichs–Lax and Godunov–Mock | Burgers `η = u²/2`; p-system `p = 1/v` at `(2, 3)` | `ψ = w³/6`, `ψ′ = w²/2`; `D²η Df = [[0, −1/4], [−1/4, 0]]`; `∇ψⱼ = fⱼ + Duᵀ(Dfⱼᵀw − ∇qⱼ)` | agrees | none |
| 1.2 `isSymm_hessian_comp_fderiv` | second derivative of `qⱼ` | `D²η(v, Df w) + Dη(D²f(v, w))` symmetric in `v, w` | true | none |
| 1.4 `ae_eq_of_isEntropyAdmissible` | Burgers on `[−M, M]` | `q(a ∣ b) = (a − b)²(2a + b)/6`, `s = M`; three-jump control `2/3 > 0` | true | none |
| 2.1 Riemann invariants | p-system; shallow water `g = 1` | `w_t − c w_x = (−p′ − c²)v_x = 0`; `v ∓ 2√h` moves at `v ∓ √h` | agrees | none |
| 2.2 Hugoniot locus, p-system in the large | `γ = 3`, `κ = 1/3`; `p = 1/v` at `v = 0.9` | condition `u_R − u_L < 1/v_L + 1/v_R`; `v_M = 1/(1 − a)`; `−4.88·10⁻⁵` against `−σ³/24 = −4.17·10⁻⁵` | agrees | none |
| 2.4 invariant regions, `mem_of_strict_invariantRegion` | first touching time; p-system; disc control | `∂ₜg = μ dG(v_xx) + dG(F) < 0`; `D²w(r₂, r₂) = c′ < 0`; `e^{−4π²t}` enters disc | true | none |
| 3.1 global existence bullet | `w₀ − w̄ ∈ H²`, `w₀′ ≥ 0` | limits `w̄` at `±∞` and monotone: `w₀ ≡ w̄` | vacuous | R01 |
| 3.1 `lifespan_le_of_deriv_neg` | `J = ∂x/∂y` along a characteristic | `(Je^{−h})′ = e^{−h}∂_wλ w₀′`, so `J > 0` forces `t < e^{−h₀}/(β∣w₀′∣)` | true | none |
| 3.2 John's theorem | Burgers `εφ`; decoupled pair | `T_ε = 1/(ε max(−φ′))`; `ε(0, ψ)` global, `ε(ψ, 0)` blows up | Checks agree; sources unread | R02 (absent in Lean) |
| 3.3 linear degeneracy | `λ = z`, `μ = w`; control `w₀ = 2 + ½e^{−x²}` | `(e^h w_x)′ = 0`; `1/max(xe^{−x²}) = √2 e^{1/2}` | agrees | none |
| 5.1 wave strengths, `contDiff_two_waveCurve` | `p = 1/v` at `(1, 0)`; `r_k` only `C¹` | branches differ by `−σ³/24`, third derivatives by `1/4`; reparametrised `Ψ` still `C²` | true | none |
| 5.2 interaction estimate | linear; Burgers; `1`-wave then `2`-wave | `γ = α + β`, `𝒟 = 0` in all three | agrees | none |
| 5.4 `eVariationOn_glimmApprox_le` | trivial waves at arbitrary speed; `m = 1` | right continuity forces end states; solver unique on small `V′`; `V = TV` | not vacuous | none |
| 6.1 consistency Check | Burgers `1, 0`, `τ = h/2`; `θ ≡ 0.9` | frequencies `5/8`, `3/8`, mean `h/4` per step: speed `1/2`; control speed `−2` | agrees | none |
| 7.3 uniqueness for every `β`, `tendsto_glimmApprox_semigroup` | supplier §9.4; small `β` | smaller `β` asks fewer curves; supplier has "there are … `β > 0`"; §7.2 gives every `β < τ/h` | consistent | none |
| 7.4 Riemann data and finite speed | datum `R_L`; fan along `β`-curves | `TV(R_L) ≤ 2(∣u_L − ū∣ + ∣u_R − ū∣)`; `(x/γ)′ > 0` when `βΛ < 1` | agrees | none |
| 8.1 Liu's condition, `entropyDissipation_nonpos_of_liuE` | `u³`, `a = 1`; quartic | `s = 3 + 3ε + ε²`, min `3/4`; `E(ε_b) = −∫(s − s_b)η″ε`; slope `−2` at `k = 0` | true | none |
| 8.2 `riemann_nonconvex` | `u³`, `1 → −2`; `u⁴`, `−1 → 1` | tangent at `−1/2`, slope `3/4`, fan to `ξ = 12`; `(ξ/4)^{1/3}` covered by flux approximation | true | none |
| 9.1 viscous Cauchy problem | scaling; Burgers profile | `v_t + Av_x = ε(u_t + Au_x) = v_xx`; `4ε log 2` | agrees | none |
| 9.2 `viscous_uniform_BV` | Bianchini–Bressan Theorem 1; degenerate `A` | (1.15)–(1.17) with `L′`; `2√(εt/π)TV`; control `TV = √(t/(πε))` | agrees with source | none |
| 10.2 `shizutaKawashima_iff` | `n = 0`; `ξ = 0`; viscous p-system | both sides true; `ν = 0 ≤ 0`; `ν² + μξ²ν + c²ξ² = 0` | true | none |
| 10.2 smooth odd `K` | admissible `K` at each `ω` | set convex and open; partition of unity; `(K(ω) − K(−ω))/2` admissible | true | none |
| 10.4 Matsumura–Nishida | multipliers `Rθ/ρ, 1, 1/θ` | coupling blocks `Rθ`, `Rρ` both ways; `A⁰ = diag(Rθ/ρ, ρI, ρc_v/θ)` | symmetric; statable | R02 |
| 10.5 viscous profiles | `u³`, `1 → −1/2`; p-system | `g = (k − 1)(k + ½)²`; `μsV′ = −(p(V) − p(v_L) + s²(V − v_L))`, sign of `s` | true | none |
| 11.1 global existence | Jin–Xin; damped p-system | `A(1, f′) = (f′, a)`; `(∇η − ∇η̄)·Q = −αu² = −∣Q∣²/α` | agrees with BHN Theorem 2.5 | none |
| 11.2 subcharacteristic condition | `f = bu` | `εν² + ν + εaξ² + ibξ = 0`; `ν₁ = −(a − b²)ξ²`; `v₁ = −(a − f′²)u_x` | true | N01 |
| 11.3 Natalini | region corners; sources | `∣u∣ ≤ M`; `∂G/∂z^± < 0`; on `z⁺ = max`, `G ≤ (L − √a)(M − u) ≤ 0` | agrees; source unread | R02 (absent in Lean) |
| 11.4 `exists_global_dampedPSystem` | linearisation; classical regularity | `ν² + αν + c²ξ² = 0`; `H²(ℝ) ⊂ C¹`, so `C¹` solution; (SK): `A(1, 0) = (0, p′)` | true | none |

Downstream use: Glimm limits are the trajectories of the standard Riemann semigroup (§7.3, Summary), 6 clauses: strictly hyperbolic system with genuinely nonlinear or linearly degenerate fields → FiniteVolumeSchemesAndHyperbolicSystems §8.2; Glimm approximation → §5.3; equidistributed `θ` → §6.1; data of small variation with `u₀ − ū` integrable → FiniteVolumeSchemesAndHyperbolicSystems §9.3; `S` and `D` → FiniteVolumeSchemesAndHyperbolicSystems §9.4; uniqueness for the `β` a Glimm limit has → §7.3, first bullet.

Downstream use: vanishing viscosity approximations converge with uniform bounds (§§9.2–9.3, Summary), 5 clauses: viscous solution → §9.1; small variation near `ū` → Mathlib `eVariationOn`; `L¹` stability → §9.2; weak solution in the limit → FiniteVolumeSchemesAndHyperbolicSystems §8.1; identification with `S` → §7.3, first bullet.

Downstream use: global small solutions of the Navier–Stokes–Fourier system (§10.4, Summary), 5 clauses: the system → §10.4; `H³(ℝ³)` → CompressibleEulerEquations §4.1; symmetric hyperbolic–parabolic form → §10.1; (SK) → §10.2; global existence → §10.3. In Lean: absent; the probe statement elaborates with the copied definitions (R02).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 1.3, 6.1, 7.4 | FiniteVolumeSchemesAndHyperbolicSystems Conventions, §8.1 | yes | yes | weak solutions, Riemann data, essential variation |
| Conventions, 2.2, 4.2, 5.3, 8.3, 9.2, 10.5 | FiniteVolumeSchemesAndHyperbolicSystems §8.2 | yes | yes | strict hyperbolicity, elementary waves, fans |
| 2.2, 6.3, 8.1 | FiniteVolumeSchemesAndHyperbolicSystems §8.3 | yes | yes | `C¹` Hugoniot curve of a genuinely nonlinear field, `s′(0) = ½∇λ_k · r_k` |
| 5.1, 8.3 | FiniteVolumeSchemesAndHyperbolicSystems §8.4 | yes | yes | wave curves `C¹` in `(ε, a)` |
| 5.1, 6.3, 7.4, 8.3 | FiniteVolumeSchemesAndHyperbolicSystems §8.5 | yes | yes | Lax's theorem, fans unique almost everywhere |
| 1.2 | FiniteVolumeSchemesAndHyperbolicSystems §7.1 | yes | yes | `entropyFluxPotential w f q u = ⟪w u, f u⟫ − q u` at the pin |
| 7.1, 7.2, 9.3 | FiniteVolumeSchemesAndHyperbolicSystems Layer 9 | yes | yes | the three definitions |
| 7.3 | FiniteVolumeSchemesAndHyperbolicSystems §9.3 | yes | yes | data of the existence theorem |
| 7.3, 7.4, 9.3 | FiniteVolumeSchemesAndHyperbolicSystems §9.4 | yes | yes | `S`, `D`; uniqueness for other `β` is now this roadmap's §7.3 |
| 1.3, 4.3, 8.1, 8.2, 11.3 | HamiltonJacobiAndConservationLaws §6.1 | yes | yes | piecewise `C¹` bullet with `(f(k) − f(u_l))/(k − u_l) ≥ ṡ` |
| 4.3 | HamiltonJacobiAndConservationLaws §§5.2–5.4 | yes | yes | `u(t, x + z) − u(t, x) ≤ z/(θt)` |
| 8.2, 11.3 | HamiltonJacobiAndConservationLaws §6.2 | yes | yes | uniqueness |
| 1.3, 9.1, 9.2, 9.3, 10.5 | HamiltonJacobiAndConservationLaws §6.3 | yes | yes | viscous approximation |
| 4.3, 7.3, 8.2, 9.3 | HamiltonJacobiAndConservationLaws §6.4 | yes | yes | stability in the flux under locally uniform convergence with bounded Lipschitz constants |
| 1.1, 10.1, 10.4 | CompressibleEulerEquations §§1.2–1.3 | yes | yes | the Euler systems |
| 1.2 | CompressibleEulerEquations §2.1 | yes | yes | quasilinear symmetric hyperbolic systems |
| Conventions, 10.3, 11.4 | CompressibleEulerEquations §§4.1, 4.3 | yes | yes | the four Sobolev definitions agree with its `Suggested.lean` |
| 3.1 (global existence) | CompressibleEulerEquations §7.1 | yes | no | data `Ū + Hᵏ_Λ` for one constant: no nonconstant monotone datum (R01) |
| 3.2, 3.3, 10.3, 11.1 | CompressibleEulerEquations §7.1 | yes | yes | `2k > n + 2` holds for `k = 2`, `n = 1` |
| 2.4, 9.1 | PDE §§6.3, 6.5 | yes | yes | heat semigroup, heat potentials |
| Scope | LinearHyperbolicCauchyProblems §§5.3–5.4 | yes | yes | comparison only |

Earlier findings (review at 5f7414a):

| earlier remark | passage at this head | status |
|---|---|---|
| R01 uniqueness clause for `β < 1/Λ` unowned | §7.3: "For every `β > 0`, a weak solution … is the trajectory of `S`" | repaired |
| R02 `C²` coefficients under §7.1 | §3.1: "If `λ` and `μ` are smooth on `O`"; §3.3 the same | repaired (see R01 for another defect of the bullet) |
| R03 non-convex set of states in §9.1 | "values in a closed ball in `U`" | repaired |
| R04 `Hˢ` headlines absent | `exists_global_dampedPSystem` added; §10.4 still absent | partly (R02) |
| C01, C03–C07, N01 | `L′` and "Theorem 1"; "`C¹` solution with bounded gradient"; flux approximation in §8.2; sanity-check docstring; §8.3 heading; `hz₀` dropped; hash and process sentence gone | repaired |
| C02 locators | Kawashima 1983 cited in §10.3; numberless locators remain | partly (C02) |

- Source locators checked against the text: 1 directly (Bianchini–Bressan, arXiv math/0111321v1, Theorem 1, (1.15)–(1.17)); 2 through a restatement (Bianchini–Hanouzet–Natalini, arXiv 0805.3614v1, Lemma 2.4 for §10.2 and Theorem 2.5 for §11.1).
- Library declarations opened at the pin: `TauCeti.entropyFluxPotential` (`TauCeti/NumericalAnalysis/ConservationLaws/EntropyStableFlux.lean`); the 30 `#check` lines elaborate.
- Cross-roadmap citations resolved: 21 rows above, on main; QuasilinearHyperbolicSystems (open) cites §§1.1, 1.2, 1.4 of this roadmap and restates none.
- Elaboration: `lake env lean` on `Suggested.lean` gives 28 `sorry` warnings and nothing else; elaborated types read against the README.
- One-tactic probe: all 28 theorems stay open under `rfl`, `simp`, `infer_instance`, `simp_all`, `tauto`, `aesop`, `norm_num`, `positivity`, `grind`.
- Dependency check: `depcheck: 28 roadmaps, 117 edges, 0 problem(s)`. No change outside the folder.
- Duplication by object: no Glimm scheme, Riemann invariants, invariant regions, Shizuta–Kawashima condition, viscous profiles, Jin–Xin relaxation or line Filippov solutions in another roadmap on main or open; FiniteVolumeSchemesAndHyperbolicSystems lists the Glimm scheme and Liu's condition as beyond it.
- Description: read against the head; 28 theorems, eight Tau Ceti modules, the suppliers and the partial forms are as stated.

Overlap check: read FiniteVolumeSchemesAndHyperbolicSystems, HamiltonJacobiAndConservationLaws, CompressibleEulerEquations (main) and QuasilinearHyperbolicSystems (open); weak solutions, the Riemann problem near a state and the standard Riemann semigroup are owned by FiniteVolumeSchemesAndHyperbolicSystems, scalar entropy solutions by HamiltonJacobiAndConservationLaws, local well-posedness in `Hᵏ` by CompressibleEulerEquations, and entropy symmetrization and weak–strong uniqueness by this roadmap (QuasilinearHyperbolicSystems cites them).

Source independence: 7 passages compared with 2 sources (Bianchini–Bressan 2005; Bianchini–Hanouzet–Natalini 2007), none shared beyond formulas; largest share Dafermos 2016, 12 of 67 locators; its text and table of contents could not be read; by the chapters the README cites, Layers 1, 2, 4, 5–7, 8 draw on Chapters 3 and 5, 12, 10, 13, 8 and 9, not in the book's order: independent as far as that shows.

Research link: Layers 5–7 are Glimm (1965) with the uniqueness theory in Bressan (2000); Layer 9 is Bianchini and Bressan (2005), Theorem 1; Layers 10–11 are Shizuta–Kawashima (1985), Matsumura–Nishida (1980), Hanouzet–Natalini (2003), Yong (2004), Natalini (1996). Rests on the README's references and on the two texts read.

## Not verifiable

- 1.2 (Friedrichs–Lax 1971; Dafermos, Chapter 3; Serre): the journal refuses automated access; the books are not openly available.
- 2.2, 5.1, 5.2 (Lax 1957; Glimm 1965; Smoller, Chapters 17 and 19; Bressan 2000): paywalled; the author's lecture notes fail on a certificate error.
- 2.4 (Chueh–Conley–Smoller 1977): the journal's host is not one the sources service can classify.
- 3.2, 3.3 (John 1974; Liu 1979; Li–Zhou–Kong 1994): paywalled.
- 7.3 (Bressan, Chapter 9): book; checked only against the supplier's statement and by the argument that a smaller `β` weakens the hypothesis.
- 8.1 (Liu 1976; Dafermos, Chapter 8), 11.2 (Chen–Levermore–Liu 1994), 11.3 (Natalini 1996; Jin–Xin 1995): paywalled.
- 10.3 (Kawashima 1983): the Kyoto University repository is not a host the sources service can classify.
- 2.1, 7.4, 9.1, 10.5: no source is cited; checked by computation only.

Automatic checks set aside as false positives: the two names reported as found nowhere in the pinned libraries are theorems of CompressibleEulerEquations' own `Suggested.lean`, which the README cites as that roadmap's; the three "dropped binder" leads are instance arguments on copied definitions that do not use them.

## Source issues

- none

## For the human reviewers

- Not tested: Dafermos 2016 has the largest share of the locators (12 of 67); its text and contents could not be read, so wording and arrangement were not compared with it.
- Not tested: of the fifteen sampled sections only §9.2 was read against its source; the description says the text was not checked against the sources.
- Scope: §10.3 cites Kawashima's 1983 doctoral thesis (Kyoto University) for the nonlinear existence and decay theorems; the other sources are refereed books and articles (README, References).
