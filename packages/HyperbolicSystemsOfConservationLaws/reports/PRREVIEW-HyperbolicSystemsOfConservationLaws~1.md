# Review of HyperbolicSystemsOfConservationLaws (pull request #5757 at 5f7414a)

**Verdict:** needs changes

**Summary.** Changes are needed: four findings, all P2. The identification of Glimm limits with the standard Riemann semigroup (§7.3) rests on a bound for the supplier's constant that the supplier does not state; the global existence bullets of §§3.1 and 3.3 use the supplier's local theory for coefficients it does not cover; the local theory of §9.1 is false on a non-convex set of states; and the nonlinear theorems of Layers 10–11 that the Summary names as headline results have no Lean statement although their carrier is statable at the pins. There are seven small corrections and one format note, and four questions for the author. Only one of the fifteen sampled sections could be checked against its source (the others are paywalled or blocked), which is left to the human reviewers.

## R01 (P2) — §7.3 identifies Glimm limits with the semigroup only under `β_S < 1/Λ`, which no section states

The route of §7.3 applies the uniqueness clause of FiniteVolumeSchemesAndHyperbolicSystems §9.4 to a Glimm limit, and §7.2 gives bounded variation along `β`-Lipschitz curves only for `β < τ/h ≤ 1/Λ`. So the route needs the `β` of that clause to lie below `1/Λ`. The README says so itself (line 1015: "which assumes `β_S < 1/Λ`: §9.4 states only `β_S > 0`"), and FiniteVolumeSchemesAndHyperbolicSystems §9.4 (README lines 767–773 on main) indeed asserts only "there are `δ > 0`, `C`, `β > 0`". With an unspecified `β_S` the uniqueness class may ask for more curves than a Glimm limit is known to control, so §7.3, §7.4, the last sentence of §9.3 and the Lean statements `tendsto_glimmApprox_semigroup` and `tendsto_glimmApprox_riemann` (which assert `∃ μ₀, μ₀ Λ < 1`) rest on a statement nobody owns.

Smallest change: add to FiniteVolumeSchemesAndHyperbolicSystems, as a new section `### 9.5` at the end of its Layer 9, the uniqueness clause of §9.4 for every `β > 0` (or for some `β` below the reciprocal of the speed bound on the states of `D`), with the locators that roadmap already gives for conditions (B) and (C) and for the uniqueness theorem, and cite it in §§7.3, 7.4 and 9.3 in place of "which assumes". Or state that clause in this roadmap as a target of §7.3 with its own *Needs:* line.

## R02 (P2) — The global existence bullets of §§3.1 and 3.3 apply CompressibleEulerEquations §7.1 to coefficients that are only `C²`

§3.1 takes `λ, μ ∈ C²` on `O` (line 513), and its Global existence bullet and the first bullet of §3.3 then take "the solution of CompressibleEulerEquations §7.1" and its continuation criterion for the diagonal system. That section is stated for a `QuasilinearSystem`, which CompressibleEulerEquations §2.1 defines with smooth maps `A⁰, …, Aⁿ` and `F` on an open set of states (README line 296 on main). A diagonal system with `C²` speeds is not one, so the two existence statements are written as if supplied.

Smallest change: in the Global existence bullet of §3.1 and in the first bullet of §3.3 assume `λ, μ` smooth on `O`. The blow-up bound and the three Lean gradient bounds use no existence theorem and can keep `C²`.

## R03 (P2) — The local theory of §9.1 fails when the set of states is not convex

§9.1 asserts, for "bounded data with bounded variation and values in a compact subset of `U`", a unique viscous solution with values in a compact subset of `U` (lines 1188–1190). Take `m = 2`, `U = ℝ²` minus the closed unit disc, `A = diag(−1, 1)`, and the datum `(−2, 0)` for `x < 0`, `(2, 0)` for `x > 0`. The only bounded solution of `u_t + A u_x = u_xx` has `u₂ = 0` and `u₁(t, x) = −2 + 4 (Γ_t * H)(x + t)`, which is `0` at `x = −t` for every `t > 0`: the solution passes through the origin, outside `U`, at every positive time. For small `t` a solution near a jump follows the segment between the two states, so the statement needs that segment in `U`.

Smallest change: ask for data with values in a compact convex subset of `U` (or in a closed ball contained in `U`). §9.2 and the Lean statements already use a ball around `ū` and are unaffected.

## R04 (P2) — The nonlinear theorems of Layers 10–11 are statable at the pins and absent from `Suggested.lean`

The Summary names Kawashima's global existence, the Matsumura–Nishida theorem, global existence for balance laws and the Jin–Xin relaxation limit as what the roadmap proves in several space dimensions. `Suggested.lean` tests Layers 10–11 with `shizutaKawashima_iff` (matrices), `exists_viscousProfile_iff` (a scalar ODE) and `jinXin_dispersion_re_nonpos_iff` (four real numbers): no statement about a solution in `Hˢ`. Its docstring lists "the `Hˢ` theory of Layers 10–11" and Natalini's theorem as README-only without saying what carrier is missing. None is: CompressibleEulerEquations states `Hᵏ` data and `C(I; Hᵏ)` at the same pins with three short definitions on `TauCeti.HasWeakLineDerivOn` (`IsWeakDerivFamily`, `sobolevNormSq`, `IsContinuousIn` in its `Suggested.lean`), and this file already copies supplier definitions verbatim.

Smallest change: state at least one of them with those three definitions copied, for instance the damped p-system of §11.4 (`n = 1`, `H²`, two scalar equations) and the Matsumura–Nishida theorem of §10.4; for any headline left unstated, have the docstring name the carrier that is missing. John's theorem (§3.2) is in the same position.

## C01 — The time-continuity estimate of §9.2 is not the one in Bianchini–Bressan's theorem

§9.2 writes `∫ |uᵉ(t) − uᵉ(s)| ≤ L TV(u₀)(|t − s| + √ε |√t − √s|)` with the constant `L` of the `L¹` stability. Theorem 1 of Bianchini and Bressan (arXiv:math/0111321v1, pp. 4–5, (1.15)–(1.17)) has a separate constant `L′` and no factor `TV(u₀)`. The stronger form does follow from the paper's parabolic estimates (Proposition 2.1 and Corollary 2.2, applied with the bound `C TV(u₀)` on `‖u_x‖_{L¹}`), but a reader who opens the theorem does not find it. Either state the estimate as in (1.17), or keep the factor and cite the two parabolic estimates for it. The locator "Theorem 1, (1.15)–(1.17)" can replace "Bianchini and Bressan 2005" in §9.2.

## C02 — The reference list carries Kawashima's thesis, which no section cites

§§10.1–10.3 cite only Shizuta and Kawashima 1985 and Serre, including for the nonlinear local and global existence of §10.3, which the Summary and the Scope call Kawashima's. Cite the thesis where its theorems are used, or drop the entry. More generally every locator is a chapter or a whole article, and "Bressan, the chapter on Glimm's scheme" and "Serre, volume 1" give no number at all; an implementer cannot find the statement of §5.4 or §2.3 in a book from these. Theorem or section numbers at the main results would fix it.

## C03 — The Summary states weak–strong uniqueness for a Lipschitz solution; §1.4 proves it for a `C¹` one

The Summary says "a Lipschitz solution is the only entropy solution with its data"; §1.4 and `ae_eq_of_isEntropyAdmissible` take `ū` of class `C¹` with bounded gradient. Write "a `C¹` solution with bounded gradient" in the Summary, or state §1.4 for Lipschitz `ū`.

## C04 — The route of §8.2 does not reach every `f ∈ C²`

The route glues classical pieces by the piecewise `C¹` bullet of HamiltonJacobiAndConservationLaws §6.1. For `f(u) = u⁴`, `u_L = −1`, `u_R = 1` the envelope is `f` and `W(ξ) = (ξ/4)^{1/3}`, which is not `C¹` at `ξ = 0`, so `W(x/t)` is not piecewise `C¹` across `x = 0`; and a `C²` flux can have infinitely many affine pieces in its envelope. The statement and `riemann_nonconvex` are for every `f ∈ C²`. Add the missing step, for instance approximation of the flux with the stability bullet of HamiltonJacobiAndConservationLaws §6.4, and list §6.4 in the *Needs:* line.

## C05 — `jinXin_dispersion_re_nonpos_iff` is a statement about four real numbers

It mentions no object of the roadmap: its conclusion is algebra on the roots of one quadratic, and the README's Check of §11.2 computes the same roots. As a target it tests the linear-stability bullet only. Mark it as a sanity check in its docstring, or keep it in the README as the bullet and Check it already is.

## C06 — The description and the heading of §8.3 say "general fields"; the section assumes a simple inflection

The description's Layer 8 line reads "Liu's wave curves and Riemann problem for general fields", and §8.3 is headed the same way, but §8.3 assumes each field genuinely nonlinear, linearly degenerate, or with `∇λ_k · r_k` vanishing transversally on a hypersurface, as the Scope section says ("fields with a simple inflection"). Use the Scope's wording in the description and the heading.

## C07 — Three hypotheses of the Lean statements are used by nothing

In `mem_of_strict_invariantRegion`, `hvb` (boundedness of `v`) and `hvxb` (bounded `x`-derivative) are not needed: at the first time and point where some `G i` reaches `0`, `hvinf`, `hvc`, `hvx`, `hveq` and the structure hypotheses already give `∂ₜ(G i ∘ v) < 0`, a contradiction. In `deriv_le_of_monotone`, `hz₀` plays no part in the bound for `w_x`. Drop them, or say in the docstrings that they are kept to match the README's notion of classical solution.

## N01 — Revision hashes and a process sentence in the text

The Conventions and the module docstring name a Tau Ceti revision that is not the pin ("from revision `5524401fc06` on"), and the References open with "The sources were not checked against their texts for this roadmap". Both date the text; "not at the pinned revision" and a plain list of references would not.

## Questions for the author

- §3.3, "small data results then need further structure (the reducibility or the null conditions …)": I recall that Li, Zhou and Kong (1994) obtain global `C¹` solutions for small decaying data under weak linear degeneracy alone, which linear degeneracy of every field implies. Is the sentence meant for data without decay? I could not open that paper.
- §3.2, upper bound for one field: is it Liu 1979's hypothesis that every field is genuinely nonlinear or linearly degenerate? The bullet assumes nothing of the other fields. The article is paywalled.
- §§10.3–10.4: does Shizuta–Kawashima 1985 contain the nonlinear existence theorems of §10.3, and is the `(1 + t)^{−3/4}` rate of §10.4 in Matsumura–Nishida 1980 for `H³` data that are merely in `L¹`? I recall the rate from their 1979 note with more regular data. Project Euclid refused both texts.
- §8.3: is `C¹` in `(ε, a)` jointly what Liu 1975 proves for the composite wave curves? The article is paywalled.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.1 Riemann invariants | p-system, `l₁ ∥ (c, 1)`; `∂λ₁/∂w` | `w_t − c w_x = (−p′ − c²)v_x = 0`; `−c′/(2c) = p″/(4c²)` | agrees | none |
| 2.3 entropy equation, strictly convex entropy | `γ = 3`, `κ = 1/3`; Goursat data `(w−w*)²`, `(z−z*)²` | `a = 1/(2θ)`, `b = −1/(2θ)`; `η_wz = 1/6`, `aη_w + bη_z = −1/6`; Hessian `2(∇w∇wᵀ + ∇z∇zᵀ)` | agrees | none |
| 2.3 Lax's entropies | `η_k = e^{kw}φ`, `ψ = φ_z + aφ` | `ψ_w + kψ = a_wφ − bφ_z`, `ψ = 0` on `w = w*`; `a = 1, b = 0`: `e^{kw−z}` exact | agrees | none |
| 3.1 `lifespan_le_of_deriv_neg` | `ρ = e^h w_x`; Burgers `w₀ = −e^{−x²}`; `T ≤ 0` | `ρ′ = −e^{−h}∂_wλ ρ²`; time `e^{1/2}/√2 ≈ 1.1658`; right side positive | true | none |
| 3.2 John's theorem | Burgers `εφ`; decoupled pair | `T_ε = 1/(ε max(−φ′))`; `ε(0, ψ)` global | Checks agree; source unread | none |
| 3.3 linear degeneracy | `λ = z`, `μ = w`; control `w₀ = 2 + ½e^{−x²}` | `ρ′ = 0`; blow-up time `1/max(xe^{−x²}) = √2 e^{1/2}` | agrees | R02 (smooth coefficients) |
| 4.3 `oscillation_le_of_periodic` | Burgers sawtooth, `P = θ = 1`; linear flux | `u(x_M) − u(x_m) ≤ P/(θt)`; oscillation `1/(1+t) ≤ 1/t` | true | none |
| 5.4 `eVariationOn_glimmApprox_le` | arbitrary solver into small `V′`; `m = 1` | Lax shock, contact, fan each force the wave of §5.1, so the solver is unique; `V = TV` | not vacuous | none |
| 6.1 consistency Check | Burgers `1, 0`, `τ = h/2` | frequencies `5/8`, `3/8`; mean shift `h/4` per `h/2`: speed `1/2`; `θ ≡ 0.9`: speed `−2` | agrees | none |
| 6.3 `entropyDissipation_nonpos_of_monotone_speed` | derivative of `E`; Burgers `a = 1` | `E′ = s′ η(a ∣ H)`; `E = ε³/12`, `−1/12` at `ε = −1` | true | none |
| 7.2 variation along curves | linear advection, `β < 1` | trace `u₀(x − γ(x))`, `x − γ(x)` increasing | agrees | none |
| 7.3 `tendsto_glimmApprox_semigroup` | supplier clause as on main | supplier: "there are … `β > 0`"; needed: `β_S < τ/h ≤ 1/Λ` | unsupplied | R01 |
| 7.4 Riemann data and finite speed | dependence of a cell on the step before | widens by `h` per step: `[x − (h/τ)t − 2h, x + (h/τ)t + 2h]`; `TV(R_L) ≤ 2(‖u_L − ū‖ + ‖u_R − ū‖)` | agrees | R01 |
| 8.1 Liu's condition, `entropyDissipation_nonpos_of_liuE` | `f = u³`, `a = 1`; quartic flux | `s = 3 + 3ε + ε²`, min `3/4` at `−3/2`; `E(ε_b) = −∫(s − s_b)η″ε ≤ 0`; slope `−2` at `k = 0` | true | none |
| 8.2 `riemann_nonconvex` | `u³`, `1 → −2`; `u⁴`, `−1 → 1` | tangent at `c = −1/2`, slope `3/4`, fan `−√(ξ/3)` to `ξ = 12`; `W = (ξ/4)^{1/3}` not `C¹` | statement true, route short | C04 |
| 9.1 local theory | `U` = plane minus disc, `A = diag(−1, 1)` | `u(t, −t) = (0, 0) ∉ U` for all `t > 0` | false as stated | R03 |
| 9.2 `viscous_uniform_BV` | BB05 Theorem 1; uniqueness in the class; linear diagonal | (1.17) has `L′`, no `TV`; difference solves a linear equation, singular Grönwall; `2√(εt/π)TV` | true; estimate differs | C01 |
| 10.1 symmetrization by an entropy | viscous p-system; barotropic Navier–Stokes | `B̃ = diag(0, μ)`; eigenvalues `0, μ∣ω∣², (2μ+λ)∣ω∣²`; `μ∣X∣² + (μ+λ)(tr X)² ≥ 0` | agrees | none |
| 10.2 `shizutaKawashima_iff` | `n = 0`; `N = 0`; `ξ = 0`; viscous p-system | both sides true; `ν² + μξ²ν + c²ξ² = 0`, `ν = ±icξ − μξ²/2` | consistent | none |
| 10.4 Navier–Stokes–Fourier | multipliers `Rθ/ρ, 1, 1/θ` | `ρ`–`v` blocks `Rθ`, `v`–`θ` blocks `Rρ` both ways; `A⁰ = diag(Rθ/ρ, ρI, ρc_v/θ)` | symmetric; source unread | R04 |
| 10.5 `exists_viscousProfile_iff` | both directions, `f ∈ C¹`; `u³`, `1 → −1/2` | `εΦ′ = g(Φ)`, zero of `g` inside forces constant `Φ`; `g = (k−1)(k+½)²` | true | none |
| 11.2 subcharacteristic condition | `f = bu`; `b² = a`; `b² < a` | `εν² + ν + εaξ² + ibξ = 0`; root `−ibξ`; `Re ν > 0` forces `εx² + x < 0` | true | C05 |
| 11.3 Natalini | region in `(z⁺, z⁻)`; sources | `∣u∣ ≤ M`; `∂G/∂z^∓ < 0`, so quasi-monotone in `z⁺, −z⁻`; `G = 0` at the corners | agrees; source unread | R04 |
| 1.2 `isSymm_hessian_comp_fderiv` | second derivative of `q_j` | `D²η(v, Df w) + Dη(D²f(v, w))` symmetric | true | none |
| 1.4 `ae_eq_of_isEntropyAdmissible` | Burgers on `[−M, M]`; three-jump control | `q(a ∣ b) = (a−b)²(2a+b)/6`, `s = M`; jump `−1 → 1` gives `2/3 > 0` | true | C03 |
| 2.4 `mem_of_strict_invariantRegion` | first touching time; `N = 0`; `T ≤ 0` | `∂ₜg = μ(g_xx − D²G(v_x, v_x)) + νg_x + ∇G·F < 0`; vacuous cases true | true | C07 |
| 6.2 `ae_isEquidistributed` | indicator of `[0, 1)` | mean `1/2`, variance `1/(4N)` | true | none |
| 2.2 p-system in the large | `γ = 3`, `κ = 1/3`; weak shock at `v = 0.9` | condition `u_R − u_L < 1/v_L + 1/v_R`; `v_M = 1/(1−a)`; `−4.87·10⁻⁵` against `−σ³/24` | agrees | none |

Downstream use: Glimm limits are the trajectories of the standard Riemann semigroup (§7.3, Summary), 6 clauses: strictly hyperbolic system with genuinely nonlinear or linearly degenerate fields → FiniteVolumeSchemesAndHyperbolicSystems §8.2; Glimm approximation → §5.3, `glimmApprox`; equidistributed `θ` → §6.1; data of small variation with `u₀ − ū` integrable → FiniteVolumeSchemesAndHyperbolicSystems §9.3; `S` and its uniqueness clause → FiniteVolumeSchemesAndHyperbolicSystems §9.4; mesh ratio above `β_S` and at most `1/Λ` → no provider (R01).

Downstream use: uniform bounds and convergence of vanishing viscosity approximations (§§9.2–9.3, Summary), 5 clauses: viscous solution → §9.1, `IsViscousSolution`; small variation near `ū` → Mathlib `eVariationOn`; `L¹` stability → §9.2; weak solution in the limit → FiniteVolumeSchemesAndHyperbolicSystems §8.1 (copied `IsWeakConservationLaw`); identification with `S` → FiniteVolumeSchemesAndHyperbolicSystems §9.4 through §§7.1–7.2 (R01).

Downstream use: global small solutions of the Navier–Stokes–Fourier system (§10.4, Summary), 5 clauses: the system → §10.4; `H³(ℝ³)` → CompressibleEulerEquations §4.1 with `Λ = 0`; symmetric hyperbolic–parabolic form → §10.1; (SK) → §10.2; global existence → §10.3. In Lean: absent, statable with CompressibleEulerEquations' three Sobolev definitions (R04).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | FiniteVolumeSchemesAndHyperbolicSystems Conventions, §8.1, §8.2 | yes | yes | sup norm on `Fin m → ℝ`; `essVar` and the right-continuous representative |
| Conventions, 10.3 | CompressibleEulerEquations §4.1 | yes | yes | `Λ = 0` is allowed (§4.3 treats it) |
| 1.1, 10.1 | CompressibleEulerEquations §1.2 | yes | yes | conservative form of the barotropic system |
| 1.2 | CompressibleEulerEquations §2.1 | yes | yes | symmetrisation bullet |
| 1.2 | FiniteVolumeSchemesAndHyperbolicSystems §7.1 | yes | yes | `entropyFluxPotential` is defined in the opening of Layer 7 |
| 1.3, 6.1, 7.4 | FiniteVolumeSchemesAndHyperbolicSystems §8.1 | yes | yes | weak solutions, single jumps |
| 1.3, 4.3, 8.1, 8.2, 11.3 | HamiltonJacobiAndConservationLaws §6.1 | yes | yes | entropy-pair bullet; piecewise `C¹` bullet with condition E |
| 1.3, 9.1, 9.2, 9.3, 10.5 | HamiltonJacobiAndConservationLaws §6.3 | yes | yes | viscous approximation, comparison, Burgers profile |
| 2.2, 4.2, 5.3, 8.3, 9.2, 10.5 | FiniteVolumeSchemesAndHyperbolicSystems §8.2 | yes | yes | fans are weak solutions; Lax shocks |
| 2.2, 6.3, 8.1, 8.3 | FiniteVolumeSchemesAndHyperbolicSystems §8.3 | yes | yes | `C¹` Hugoniot curve in a genuinely nonlinear field |
| 2.4, 9.1 | PDE §6.3 | yes | yes | heat semigroup, Duhamel's formula |
| 2.4, 9.1 | PDE §6.5 | yes | yes | pointwise kernel estimates give `∫ ∣∂ₓΓ_t∣ ≤ C t^{−1/2}` |
| 3.1, 3.3 | CompressibleEulerEquations §7.1 | yes | no | smooth coefficients there, `C²` here (R02) |
| 3.2, 10.3, 11.1 | CompressibleEulerEquations §7.1 | yes | yes | `2k > n + 2` holds for `k = 2`, `n = 1` and for `s ≥ ⌊n/2⌋ + 2` |
| 4.3 | HamiltonJacobiAndConservationLaws §§5.2–5.4 | yes | yes | one-sided inequality `z/(θt)`; one-sided limits; convex Riemann problem |
| 4.3, 7.3, 9.3 | HamiltonJacobiAndConservationLaws §6.4 | yes | yes | one-dimensional bullet; entropy semigroup |
| 5.1, 8.3 | FiniteVolumeSchemesAndHyperbolicSystems §8.4 | yes | yes | wave curves `C¹` in `(ε, a)` |
| 5.1, 6.3, 7.4, 8.3 | FiniteVolumeSchemesAndHyperbolicSystems §8.5 | yes | yes | Lax's theorem; the ordering of speeds is in the fan of §8.2 |
| 7.1, 7.2, 9.3 | FiniteVolumeSchemesAndHyperbolicSystems Layer 9 | yes | yes | the three definitions, copied verbatim |
| 7.3 | FiniteVolumeSchemesAndHyperbolicSystems §9.3 | yes | yes | data: measurable, `u₀ − ū` integrable, small sup and variation |
| 7.3, 7.4, 9.3 | FiniteVolumeSchemesAndHyperbolicSystems §9.4 | yes | no | `β > 0` only; `β < 1/Λ` is used (R01) |
| 8.2 | HamiltonJacobiAndConservationLaws §5.4, §6.2 | yes | yes | convex case; uniqueness |
| 10.3 | CompressibleEulerEquations §4.3 | yes | yes | product and composition estimates |
| 10.4 | CompressibleEulerEquations §1.3 | yes | yes | full Euler system in `(ρ, v, s)` |
| 11.3 | HamiltonJacobiAndConservationLaws §6.2 | yes | yes | uniqueness of the limit |
| Scope | LinearHyperbolicCauchyProblems §§5.3–5.4 | yes | yes | comparison only; Brenner, Rauch |
| Scope | GeometricMeasureTheory Layers 3–5 | yes | yes | no jump set of a `BV` function is stated there |

- Source locators checked against the text: 1 (BB05 lines 205–232, Theorem 1; lines 366–379 and 459–464, Proposition 2.1 and Corollary 2.2). The other sampled sections cite texts that could not be read.
- Library declarations opened at the pin: `TauCeti.entropyFluxPotential` (`TauCeti/NumericalAnalysis/ConservationLaws/EntropyStableFlux.lean`), `ODE.exists_contDiffOn_localFlow` (`TauCeti/Analysis/ODE/LocalFlow.lean`), the two `BV` lemmas (`TauCeti/Analysis/BoundedVariation/`), `TauCeti.heatKernel`, `TauCeti.norm_heatKernel_convolution_le`, `TauCeti.HasWeakLineDerivOn`; the 29 `#check` lines elaborate. `RankineHugoniot.lean` is absent at the pin and present at the later revision the README names.
- Cross-roadmap citations resolved: 27 rows above, on main; the 14 copied definitions are identical, declaration for declaration, to those of the two suppliers' `Suggested.lean`.
- Elaboration: `lake env lean` on `Suggested.lean` gives 27 `sorry` warnings and nothing else. Elaborated types read against the README; the three binders reported as dropped are on copied definitions that do not use them.
- One-tactic probe: all 27 theorems stay open under `rfl`, `simp`, `infer_instance` and `simp_all`.
- Dependency check: `depcheck: 29 roadmaps, 122 edges, 0 problem(s)`. No change outside the folder.
- Duplication by object: no Glimm scheme, Riemann invariants, Shizuta–Kawashima condition, invariant regions, Filippov solutions, equidistribution or relaxation in the pinned Mathlib and Tau Ceti or in another roadmap on main; FiniteVolumeSchemesAndHyperbolicSystems lists the Glimm scheme, vanishing viscosity for systems and Liu's condition as beyond it.

Overlap check: read FiniteVolumeSchemesAndHyperbolicSystems, HamiltonJacobiAndConservationLaws, CompressibleEulerEquations (main) and QuasilinearHyperbolicSystems (open); weak solutions, the Riemann problem near a state and the standard Riemann semigroup are owned by FiniteVolumeSchemesAndHyperbolicSystems, scalar entropy solutions by HamiltonJacobiAndConservationLaws, local well-posedness in `Hᵏ` by CompressibleEulerEquations, and entropy symmetrization and weak–strong uniqueness by this roadmap (QuasilinearHyperbolicSystems cites its §§1.1, 1.2, 1.4). CompressibleEulerEquationsPartII shares nothing.

Source independence: 6 passages compared with 1 source (BB05), none shared; largest share Dafermos 2016, 12 of 55 locators; its text and table of contents could not be read; by the chapters the README itself cites, Layers 1, 2, 4, 5–7, 8 draw on Chapters 3 and 5, 12, 10, 13, 8 and 9, which is not the book's order: independent as far as that shows.

Research link: Layers 5–7 are Glimm's existence theorem (Glimm 1965) and its identification with the Riemann semigroup; Layer 9 is Bianchini and Bressan (2005), Theorem 1; Layers 10–11 are Shizuta–Kawashima (1985), Matsumura–Nishida (1980), Hanouzet–Natalini (2003), Yong (2004), Natalini (1996). Rests on the README's references and on BB05, read.

## Not verifiable

- 2.1, 2.2, 5.4 (Smoller, Chapters 17, 19, 20): Springer, paywalled.
- 2.3 (Lax 1971; Dafermos, Chapter 12), 4.2, 6.1, 8.1, 8.2 (Dafermos, Chapters 8–10, 13): book chapter and Springer, paywalled.
- 3.2 (John 1974; Liu 1979), 5.4 and 7.2 (Glimm 1965), 11.2 (Chen–Levermore–Liu 1994), 11.3 (Natalini 1996; Jin–Xin 1995): Wiley and Elsevier, access refused.
- 5.4, 7.2 (Bressan 2000): book; the author's lecture notes did not download (certificate error, then a timeout).
- 6.1 (Liu 1977), 10.1–10.2 (Shizuta–Kawashima 1985), 10.4 (Matsumura–Nishida 1980): Project Euclid returned a bot-block page in place of each PDF.
- 1.2 (Friedrichs–Lax 1971): PNAS refused; the PubMed Central copy is on a host the sources service does not classify.
- 2.4 (Chueh–Conley–Smoller 1977): the journal's page is on an unclassified host.
- 3.3, 4.3, 7.4: no source is cited; checked by computation only.

Automatic checks set aside as false positives: the two names reported as found nowhere in the pinned libraries are theorems of CompressibleEulerEquations' own `Suggested.lean`, which the README cites as that roadmap's; the three "dropped binder" leads are instance arguments that the copied definitions do not use.

## Source issues

- none

## For the human reviewers

- Not tested: Dafermos 2016 has the largest share of the locators (12 of 55); its text and contents could not be read, so wording and arrangement were not compared with it.
- Not tested: of the fifteen sampled sections only §9.2 was read against its source; the README (References) and the description both say the text was not checked against the sources.
- Licence: none observed. Scope: the subject is refereed, mainstream PDE theory (sources listed in the README's References).
