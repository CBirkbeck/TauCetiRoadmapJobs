<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35772#issuecomment-7761059862 -->
Review (claude) of acab4b3

Verdict: accepted

**Source independence:** 14 passages compared with 11 sources (the definitions of §4.2, §4.3, §5.1, §5.2, §5.3, §6.1, §6.2, the reduced system of §2.2, the metric of §3.1, the Kerr–Schild map of §3.3 and four Checks), none shared beyond formulas and standard names; largest share AKU26, about 12 of about 60 citing lines; contents compared with AKU26 (§2.1 double-null gauge and system, §2.2 Reissner–Nordström, §2.3 characteristic problem): independent, the roadmap's layers neither follow that order nor match its scope.

**Research link:** the sections are the vocabulary in which Angelopoulos–Kehle–Unger (2026), Chen–Klainerman (2026), Hintz (2018, 2026), Hintz–Vasy (2018), Dafermos–Luk (2025), Rodnianski–Shlapentokh-Rothman (2023), An (2025), Luk (2018) and Sbierski (2026) state their theorems; this rests on the README's downstream consumers and on the passages of those papers read for the sample.

**Summary.** The package is accepted: no finding. Every formula, Check and worked example of the eighteen sections was recomputed, the fifteen sampled sections were read against their sources, every supplier section and library name was opened, and `Suggested.lean` elaborates with `sorry` as its only warning and no theorem that one tactic closes. There are three small corrections (two locators that do not carry the sentence they stand beside, one locator placed too broadly) and two format notes, none blocking.

There is no earlier review of this package and no maintainer note, so nothing is carried over.

## C01 — The two locators given for the definition of a conformal completion do not state that definition

A reader who opens the sources named at the head of §5.1 to see where the definition `(M̃, g̃, Ω, j)` comes from finds no such definition there. Dafermos–Rodnianski §2.5 introduces the black-hole region in the language of Penrose diagrams of the spherically symmetric quotient (DR08 lines 631–660): the only conformal object in that part of the text is a bounded conformal map of the quotient into the plane (DR08 line 594), with no boundary defining function and no condition `dΩ ≠ 0`. Hintz 2026, Theorem 3.4 and the paragraph after it (Hin26 lines 353–369), uses "future null infinity" and "the conformal boundary" of Kerr–Newman–(anti-)de Sitter without defining a completion. Both passages support form (a) of §5.3 (the event horizon as the boundary of the causal past of the conformal boundary), where the README also cites them, correctly.

The definition in §5.1 is the standard Penrose one and is correct as mathematics; the Checks (Minkowski, Schwarzschild, de Sitter) pin it. The smallest change is to the sentence in §5.1 (README line 877): say that the definition is the standard one and that the two sources use instances of it, or move the two locators to the sentence on the future conformal boundary, which is what they support.

## C02 — "Compare Angelopoulos–Kehle–Unger Remark 3.1" does not bear on the claim `Q_max = R` for Reissner–Nordström data

In the last Check of §4.3 (README line 860) the pointer suggests that Remark 3.1 discusses the maximal reduced domain of exact Reissner–Nordström data. Remark 3.1 (AKU26 lines 965–968) says which seed data of that paper's gauge-normalised family correspond to extremal Reissner–Nordström; it says nothing about `Q_max`. The claim itself is true by the definitions of §4.3 (the exterior over `R` is a reduced development with domain `R`, and every reduced development lies in `R`). The passage of that paper which the Check actually uses is §2.2, where the Reissner–Nordström exterior is put in double-null form with `Ω² = 4D` (AKU26 lines 841–847). Point there, or drop the pointer.

## C03 — Dafermos 2005 (1)–(4) are two Raychaudhuri equations and two mass equations, not the system (R1)–(R5)

In the Reduced-equations bullet of §2.2 (README line 304) three sources are cited together for the equivalence with (R1)–(R5). Angelopoulos–Kehle–Unger (2.13)–(2.17) and Kommemi (18)–(27) do give the full reduced system (AKU26 lines 772–791; Kom13 lines 1546–1567). Dafermos 2005 §1.2 gives, for a general energy–momentum tensor, (1)–(2), which are (R1)–(R2), and (3)–(4), which are the `∂_u m`, `∂_v m` equations (Daf05 lines 92–95); it has no counterpart of (R3)–(R5). A reader looking there for the wave equation for `r` finds none. Cite Dafermos 2005 (1)–(2) at (R1)–(R2) and (3)–(4) at the Mass-equations bullet, which currently has no locator.

## N01 — Two references are cited by no statement

Chruściel–Lopes Costa–Heusler and Chruściel–Delay stand in the References and in the manifest (with locators §2.4, (2.11) and Appendix F) but no section, Check or scope line of the README cites either. Cite them where they are used or drop the two entries.

## N02 — Attributions without an entry

"Choquet-Bruhat–Geroch" (§4.2 and the scope section) and "Christodoulou" (§4.3, §5.2, §6.1) are named as authors of results that the roadmap does not state; neither has a reference entry. Either is fine as an attribution; a reader would be helped by "as cited in Sbierski 2016" and "as cited in Dafermos 2005 §5.4", which is where the README's own sources give them.

## Verified sound

**Elaboration.** `lake env lean` on `packages/EinsteinEvolutionAndBlackHolesDictionary/Suggested.lean` at the pins: nine warnings, all "declaration uses `sorry`" (the nine theorems), no error. No `set_option`, no sorry'd data, `theorem` only, 15 definitions with real bodies, imports all `Mathlib.*` or `TauCeti.*` modules.

**One-tactic probe, all nine theorems.** Each `sorry` replaced in turn by `simp`, `rfl`, `infer_instance`, and `simp` with the six coordinate definitions unfolded: every one of the 36 attempts fails (unsolved goals, or `rfl`/instance failure). Nothing is padding. `det_knadsMetric` is a computation, but it is a clause of headline 1 and needs both `ρ² ≠ 0` and `Δ_r ≠ 0` (at `Δ_r = 0` the left side is 0 and the right side is not).

**Signatures against the README.** The elaborated types of the 24 declarations were compared with the prose. Every theorem carries its hypotheses in its own signature (`0 < Ξ`, the open set, `ρ² ≠ 0`, `Δ_r ≠ 0`, `sin θ ≠ 0`, the Levi-Civita hypothesis). Two definitions (`IsCoordinateGeodesicOn`, `forwardGeodesicTimes`) do not keep the section's finite-dimensionality binder; neither needs it, and both are used only on `EuclideanSpace ℝ (Fin 4)`. Nothing changed.

**Headline theorems.** (1) Kerr–Newman–(anti-)de Sitter: stated by seven theorems; the Gauss charge and the axis extension are named in the module docstring as not statable (no surface integral of `⋆F` on a manifold, no metric on `ℝ × I × S²` in polar-regular charts at the pins: the only Hodge star at the pin is the pointwise one of `TauCeti/LinearAlgebra/CliffordAlgebra/SpinorForms/HodgeStar.lean`). (2) Mass in spherical symmetry: named as not statable (no quotient `(M ∖ Γ)/SO(3)`, no area of orbit spheres); the reason holds at the pins, and a version on free functions of `(u, v)` would not be a headline. (3) Completeness of null infinity: stated by two theorems; the predicate "asymptotically flat null hypersurface" is named as not statable.

**Backticked names.** All 24 names the README attributes to this roadmap are declared in `Suggested.lean`, and every Lean declaration is named in the README. Library names opened at the pins: Mathlib `Matrix.specialOrthogonalGroup` (`Mathlib/LinearAlgebra/UnitaryGroup.lean`), `MulAction`, `Manifold.IsSmoothEmbedding`, `modelWithCornersEuclideanHalfSpace`, `Real.log`, `HasDerivAt`, `intervalIntegral.integral_eq_sub_of_hasDerivAt`, `LocallyLipschitzOn`, `MeasureTheory.MemLp`, `EuclideanSpace.proj`, `EuclideanSpace.single`, `EuclideanSpace.basisFun`, `TopologicalSpace.Opens`, `ContinuousLinearMap.smulRight`, `ContinuousLinearMap.inverse`, `LinearMap.trace`, `LinearMap.toMatrix₂`, `fderiv`, `IsLUB`, `CovariantDerivative`, `CovariantDerivative.ContMDiffCovariantDerivative`, `extDeriv`, `extDeriv_apply` (23, all resolve by `#check`). Tau Ceti: `TauCeti.Manifold.LorentzianMetric` (`Geometry/Manifold/Lorentzian/Basic.lean`; negative index one, class `k : ℕ∞ω`), `…LorentzianMetric.TimeOrientation`, `….TimeOrientation.IsFutureCausal` (`Lorentzian/TimeOrientation.lean`), `ContMDiffNondegenerateMetric`, `.IsExtension`, `.IsInextendible` (`VectorBundle/NondegenerateMetric/Extension.lean`), `.warpedProdTangentSpace` (`NondegenerateMetric/WarpedProd.lean`), `.IsLeviCivitaConnection`, `TauCeti.sphereRoundMetric`, `TauCeti.minkowskiForm`, `CovariantDerivative.ricciTensor` (`Curvature/Ricci.lean`: `Ric(u,v) = trace(w ↦ R(w,u)v)`, as the README says), `CovariantDerivative.derivBilinearTensor` (`BilinearTensor/Basic.lean`: argument order `(σ, τ, v) ↦ (∇_v b)(σ, τ)`, zero when `b` does not pair differentiable sections differentiably, as the README says), `TauCeti.Manifold.christoffelSecondKind` (`LeviCivita/Christoffel/Basic.lean`: zero where `g x` is not invertible) (13, all present).

**The divergence definition.** With the argument order above, `metricDivergence` is `trace(σ ↦ g⁻¹((∇_· F)(σ, w))) = g^{μν}(∇_ν F)(μ, w) = ∇^μF_{μw}`, which is what its docstring and §1.2 say, and `δF = −div F` agrees with the supplier's `(δF)_ν = −∇^μF_{μν}`.

**Adversarial table** (sampled sections, headlines, and the supplier addition; values computed here).

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| Conventions, de Sitter witness | radius 1, `N = n+1` | `G = n g − ½n(n+1)g = −(n(n−1)/2)g`; `Λ = n(n−1)/2`; `n = 3`: 3 | holds | none |
| Conventions, Hodge witness | `−D dt² + D⁻¹dr² + r²γ` | `g⁻¹(dt∧dr, dt∧dr) = −1`, `vol = r² dt∧dr∧vol_S²`, so `⋆(dt∧dr) = −r² vol_S²`; `F = −(e/r²)dt∧dr` gives `⋆F = e vol_S²` | holds | none |
| Conventions, coupling witness | `κ = 8π` in (R2) | `−(κ/2)rΩ⁻²(∂_vφ)² = −4πrΩ⁻²(∂_vφ)²`; Kom13 (21), Daf05 (2) agree | holds | none |
| Conventions, double-null | Luk/An form with `v = 4u̲` | `−2Ω²(du⊗du̲ + du̲⊗du) = −4Ω² du du̲ = −Ω² du dv`; Minkowski `Ω = 1` | holds | none |
| 1.1 trace form | general `n ≥ 2`; `V = 0` | `tr T = −((n−1)/2)|dφ|² − (n+1)V`, `tr G = −((n−1)/2)R`; `Ric = κ(dφ⊗dφ + 2V g/(n−1))` | holds; needs `n ≠ 1`, in scope | none |
| 1.1 divergence | expand | `∇^μT_{μν} = (∇^μ∇_μφ − V′)∂_νφ` | holds | none |
| 1.1 Checks | scaling `c`; `V = s²`, `φ₀ = 1`; induced sources | `T_{V_c}(cφ) = c²T_V(φ)`, `V_c′(cφ) = cV′(φ)`; `V′(1) = 2 ≠ 0`; `T(ν,ν) = ½(π² + |dΨ|²) + V`, `T(ν,X) = π dΨ(X)` | hold | none |
| 1.2 Maxwell stress via `F̂` | index form | `F̂^σ_α = g^{σμ}F_{αμ}`; `F(v, F̂w) = F_{vβ}F_w{}^β`; `tr F̂² = −F_{αβ}F^{αβ}` | holds; matches `maxwellStress` | none |
| 1.2 stress-sign Check | `ℝ^{1,1}`, `F = E dt∧dx` | `F̂^x_t = F̂^t_x = E`, `tr F̂² = 2E²`, `T_tt = E² − ½E² = ½E²`; wrong sign `3E²/2`; no trace term `E²` | holds | none |
| 1.2 trace form, `N = 4` | trace | `−R + 4Λ = −κ|dφ|² − 4κV`; `Ric = κ(T^EM + dφ⊗dφ) + (Λ + κV)g` | holds | none |
| 1.2 spherical fields | `f du∧dv + q vol_S²` | `⋆(du∧dv) = −(2r²/Ω²)vol_S²`, `⋆vol_S² = (Ω²/(2r²))du∧dv`; closed and coclosed iff `q` const, `r²Ω⁻²f` const; `⋆F = e vol + …` | holds | none |
| 1.2 spherical stress Check | components | `T_uu = 0`, `T_uv = Ω²(e²+p²)/(4r⁴)`, `T_AB = (e²+p²)γ_AB/(2r²)`, `F² = 2(p²−e²)/r⁴`, trace `−(e²+p²)/r⁴ + (e²+p²)/r⁴ = 0`; Kom13 lines 1520–1526 give the same `F²` | holds | none |
| 1.2 charge signs | Kommemi (16); AKU (2.3)–(2.4) | `Q_e = 2r²Ω⁻²F_uv = −e`; AKU (2.3) is `−(Ω²e/(2r²))du∧dv` (read in the arXiv HTML of v2: the scanned text loses the sign) with Gauss charge `e` for `du∧dv∧dθ∧dφ` | holds | none |
| 2.1 mass Checks | Minkowski; Schwarzschild; de Sitter patch; RN; `ℝP²` orbits | `0`; `M`; `m = r³/2`, `ϖ_Λ = 0`; `m = M − e²/(2r)`, `ϖ = M` at `κ = 2`; area `2π|x|²`, `r = |x|/√2`, `m = r/4` | hold | none |
| 2.1 isotropy | orbit `SO(3)/H ≅ S²` | `H` closed, 1-dimensional, connected (`S²` simply connected), so `SO(2)`; `O(2)` gives `ℝP²` | holds | none |
| 2.2 gauge and mass | `(f(u), h(v))` | `Ω̃² = Ω²/(f′h′)`; `g⁻¹(dr,dr) = −4Ω⁻²∂_ur∂_vr` invariant | holds | none |
| 2.2 (R3), (R4) | from `Ric_AB`, `Ric_uv` and the trace form | `4rΩ⁻²∂_u∂_vr = κ(e²+p²)/(2r²) + (Λ+κV)r² − 2m/r`; in (R4) the `Λ`, `V` terms cancel, leaving `−κ∂_uφ∂_vφ − κΩ²(e²+p²)/(2r⁴) + Ω²m/r³` | hold | none |
| 2.2 Ricci components | Schwarzschild, `Ω² = D`, `∂_vr = −∂_ur = D/2` | `Ric_AB`: `1 − rD′ − D = 0`; `Ric_uv`: `−DM/r³ + DM/r³ = 0` | hold | none |
| 2.2 (R5) | `□` of `−Ω²du dv + r²γ` | `∇^μ∇_μφ = −(4/(rΩ²))(r∂_u∂_vφ + ∂_ur∂_vφ + ∂_vr∂_uφ)` | holds | none |
| 2.2 mass equation | differentiate `m`, use (R2), (R3) | `∂_vϖ_Λ = −κr²Ω⁻²∂_ur(∂_vφ)² + (κ/2)Vr²∂_vr`; charge and `Λ` terms cancel | holds | none |
| 2.2 Raychaudhuri Check | `L = Ω⁻²∂_v` | `∇_{∂_v}∂_v = ∂_v(log Ω²)∂_v`, `θ = 2Ω⁻²∂_vr/r`, `L(θ) + θ²/2 = (2/r)Ω⁻²∂_v(Ω⁻²∂_vr)`; supplier's null equation at `n = 3` has `−θ²/2` | holds | none |
| 3.1 determinant (`det_knadsMetric`) | coframe `(α, dr, dθ, β)` | `α∧β = −ρ² dt∧dφ`; product of diagonal entries `× ρ⁴ = −ρ⁴sin²θ/Ξ⁴`; `Δ_r = 0`: left side 0 | holds with both hypotheses | none |
| 3.1 normalisation | standard Carter form, `t_std = t/Ξ` | charge term `q² = Ξ²e²`, Gauss charge `q/Ξ = e`; Hin18 (3.19) has `(1+λ)²Q_e²` and the same `A` | holds | none |
| 3.1 charges for `r < 0` | `Λ = 0`, any `r ≠ 0` | `∫_{−1}^{1}(r²+a²)(r²−a²x²)/(r²+a²x²)² dx = 2`, even in `r`; charge `e` | holds | none |
| 3.1 axis, time orientation | `θ → 0`; `(r²+a²)∂_t + a∂_φ` | `((r²+a²)/Ξ)(dθ² + θ²dφ²)`; with `1/ρ²`: cone angle `2πΞ`; `α = ρ²`, `β = 0`, length `−Δ_rρ²/Ξ²` | hold | none |
| 3.1 Checks | `a=e=Λ=0`; `M=e=Λ=0`; `Λ=−3, a=½, e=1`; `Λ=−3, a=1` | Schwarzschild; `g_tt = −(r²+a²)/ρ² + a²sin²θ/ρ² = −1`; `Ξ = ¾`, `Ξ²e² = 9/16`, other form `4/3`; `Ξ = 0` | hold | none |
| 3.2 chart (`kerrStarChart_pullback`) | substitute | `α = α_* − (Ξρ²/Δ_r)dr`, `β = β_*`; `dr²` terms cancel; `A_* ↦ A − (Ξer/Δ_r)dr`; fails at `Ξ = 0` and at `ρ² = 0` (Lean junk values), both excluded | holds | none |
| 3.2 timelike field | `X` | `g_*(X,X) = −(ρ²/Ξ²)(2Δ_r² + Δ_r + 2) < 0` (discriminant `−15`); `g_*(X, −∂_r) = −ρ²/Ξ` | holds | none |
| 3.2 Checks | Schwarzschild; extremal RN; CK (2.10) | `−(1−2M/r)dv² + 2dv dr + r²γ`; `Δ_r = (r−1)²`; `−Δ/ρ² + a²sin²θ/ρ² = −(1 − 2Mr/ρ²)` and `β_* = aα_* − ρ²dφ_*` give CK26 line 292 | hold | none |
| 3.3 Kerr–Schild | `x+iy = (r+ia)e^{iφ_*}sinθ` | `y dx − x dy = a sin²θ dr − (r²+a²)sin²θ dφ_*`; `ℓ = dt̄ + dr − a sin²θ dφ_* = α_*`; `2Mr³/(r⁴+a²z²) = 2Mr/ρ²` | holds | none |
| 3.3 Visser Check | `(r−ia)` with `+a(y dx − x dy)`, point `(0.3, 1, π/2, 0)`, `a = 1` | `ℓ = dt̄ + dr − (2a²s²/(r²+a²))dr − a s²dφ = dv − dr − dφ ≠ α_*` | holds | none |
| 3.3 rotations | `R₁`, `R₂ = R₁T` | `R₁⁻¹e₃ = −e₁`, `R₂⁻¹e₃ = e₂`; `R₁⁻¹`, `TR₁⁻¹` both send `e₁ ↦ e₃` and pull `cos θ` back to `ω₁` | holds | none |
| 4.1 constraints | `G = κT − Λg` | `Φ₀ = 2κμ + 2Λ`, `Φ₁ = κJ` with the supplier's `Φ₀ = 2G(ν,ν)`; de Sitter: `(6, 0)`; RN slice: `Scal = 4m′/r² = 2e²/r⁴ = 2κμ` at `κ = 2` | holds | none |
| 4.1 weighted-space Check | order `t`, `−t < δ < 0` | supplier's ends have `|∂^α(g−δ)| ≤ C|x|^{−t−|α|}`, `|α| ≤ 2`; `r^{−t} ∈ W_δ` iff `−t < δ` | holds | none |
| 4.2 Checks | slab; Minkowski minus `(1,0)`; self-extensions | proper extension; curve `s ↦ (1+s, 0)` past-inextendible, misses `{t=0}`; only the identity | hold | none |
| 4.3 Raychaudhuri reduction | `γ = r²γ_S²` | `(2/(Ω²r))(∂_u̲²r − 2∂_u̲logΩ ∂_u̲r) = −κΩ⁻²(∂_u̲φ)²`; with `v = 4u̲` this is (R2); Luk12 lines 184–206, 261–262 for `χ, ω, ζ`, (10), (11) | holds | none |
| 4.3 Checks | Minkowski rectangle; violation | `r = (v−u)/2 > 0` iff `u₁ < 2`; `∂_v²r = 2 ≠ 0` | hold | none |
| 5.1 curvature law | `g = Ω⁻²g̃` | `R_g = Ω²R_g̃ + 2(N−1)Ω□̃Ω − N(N−1)|dΩ|²`; `ρ = 1/r`: `R_g̃ = −2 + 2 = 0`, `□̃ρ = 2ρ`, `12ρ² − 12ρ² = 0`; de Sitter: `−12·(−1) = 12`; `N = 2`: `2cos²T + 2sin²T = 2` | holds | none |
| 5.1 causal type | Λ-vacuum | `|dΩ|² = −2Λ/((N−1)(N−2))` on the boundary | holds for `N ≥ 3` | none |
| 5.2 Schwarzschild (`schwarzschild_affineLength`) | `r₀ = 4M` | `L̲ = −D(r₀)∂_r` (`g(∂_r + (2/D)∂_v, c∂_r) = 2c/D = −2`); `Γ(∂_r,∂_r) = 0`; lengths `r₀/D = 8M`, `(r₀−2M)/D = 4M` | holds | none |
| 5.2 Minkowski (`minkowski_affineLength`) | `p⁰ ≤ 0` dropped | exit at `σ = p¹ − p⁰/2`, `r = p⁰/2 > 0`; with `p⁰ ≤ 0` the line reaches `r = 0` first, at `σ = p¹` | holds; `0 < p⁰` is needed | none |
| 5.2 spherical case, rescaling, spheres | `L̲ = cΩ²…`; `f` constant; `f(ω)` | `c = 4`, `Γ^a_{uv} = 0`; lengths scale by `f`; `c^A = 2(r−r₁)∇f/(f²r²) ≠ 0` | hold | none |
| 5.3 form (d) for Schwarzschild | Kruskal | `U_KV_K = −(r/2M − 1)e^{r/2M} < 1`; `U = {U_K < 0}`; rectangle between two points stays in `{UV < 1}` | holds | none |
| 5.3 counterexamples | three quotients | `sup_v r = 1 + 1/(1−u) < ∞`; `(¼, 1)` with future in `r ≡ 1`; slit blocks `(¼,¼)` | hold | none |
| 5.4 weight Check | Penrose factor | `rΩ_P → (1+q₀²)^{−1/2}`; fields differ by `(1+q₀²)^{−(n−1)/4}`, the supplier's identity | holds | none |
| 6.1 Checks | `M < 0`; `|e| > M > 0`; `M > 0`; Minkowski minus `J⁺(0)` | `r_*(0) = −2|M|log(2|M|)`; `1/D → 0`; `r` decreasing for `r < 2M`; `{t = −1}` Cauchy, proper extension | hold | none |
| 6.2 Checks | `r = 1 + u(v₀−v)^{1/2}`; `|u|^α` | `Γ^u_AB = 2r∂_vr γ_AB`, `∫(v₀−v)⁻¹ = ∞`; `∫|u|^{2α−2}` finite iff `α > ½` | hold | none |
| 3.5 non-degeneracy remark | `(r⁻²D)′` | `−2r⁻⁵(r² − 3Mr + 2e²)`; odd number of sign changes, at most two zeros, so one; `r³ − 30r + 60` at `2.56`, `3.73`: `≈ 0`; `(r−3)²(r+6)` | holds | none |
| Addition 10.4, trace | `N = 3`, `F = dt∧dx`; `N = 4` | `(1 − 3/4)(−2) = −½`; `0` | holds | none |
| Addition 10.4, dominant energy | `N = 2` | `T = −½E²g`, `T(X,Y) ≥ 0` for future causal `X, Y` | holds | none |
| Addition 10.4, divergence | index computation | `∇^μT_{μν} = (∇^μF_{μα})F_ν{}^α = −j_αF_ν{}^α = −F_{να}j^α` | holds | none |
| Addition 10.4, Coulomb Check | Minkowski minus the time axis | diamond of `(∓2, ε, 0, 0)` accumulates at the origin; `T(∂_t,∂_t) = q²/(2r⁴)` | holds | none |

**Sources: the seeded sample.** All fifteen sampled sections were read against the texts at their locators, and no locator was flagged by the author as unverified. Confirmed: An 2025 (1.1), §2.2, §2.3, §1 and Remark 4 (An25 lines 22–23, 59, 169–172, 791–793, 947–952); Angelopoulos–Kehle–Unger §2.1.1, (2.3)–(2.4), (2.9), (2.13)–(2.17), (2.19), §2.2 and (2.26), Definition 2.4, Proposition 2.6 (AKU26 lines 709–744, 765, 772–798, 813–847, 880–883, 903–908); Kommemi (15)–(16), (18)–(27), Theorem 1.1 parts III and VI, §2.1 (Kom13 lines 235–311, 382–390, 1493, 1524, 1546–1567); Dafermos 2005 §1.2, §3, §5.4 (Daf05 lines 88–95, 153–170, 410–420); Hintz 2018 (1.1), §3.2 and (3.19), the potential and the charge integral, Definition 3.1, Proposition 3.2 (Hin18 lines 83, 1238–1255, 1406–1436); Hintz–Vasy (3.1), §3.2 (HV18 lines 1210, 1318–1324); Chen–Klainerman (2.10), Definitions 3.9–3.10 (CK26 lines 288–293, 747–752); Visser (34) (Vis07 line 351); Sbierski 2016 §2, Theorem 2.8 (Sbi16 lines 409–424, 473); Rodnianski–Shlapentokh-Rothman Definition 1.1 and the paragraph after it (RSR23 lines 118–131); Luk 2012, the metric form, `χ, ω, ζ`, (10)–(11) (Luk12 lines 172, 184–206, 261–262); Dafermos–Rodnianski §2.5.1, Appendix F.2 (DR08 lines 633–660, 4196–4200); Hintz 2026 Theorem 3.4 and the next paragraph (Hin26 lines 353–369); Sbierski 2026 Definition 1.1, §2.1.2 (Sbi26 lines 122–127, 189–199); Luk 2018 §1 and Theorem 1 (Luk18 lines 10, 50, 165–173); Shlapentokh-Rothman–Van de Moortel (1.4) (SRVdM26 line 67, scanned). The three locators that do not carry their sentence are C01–C03.

**Duplication audit.** Searched by object in the pinned Tau Ceti and Mathlib (Kerr, Reissner, tortoise, Eddington, Boyer, Kruskal as words; Hawking mass, null infinity, black hole, event horizon, naked singularity, Einstein–Maxwell, Maxwell stress): the one hit, `TauCeti/LinearAlgebra/BilinearForm/Lorentzian/Acoustical.lean`, is unrelated. Searched the roadmaps on main and the open roadmap pull requests for the same objects and for maximal developments, conformal completions, radiation fields, double-null gauge, spherically symmetric spacetimes, Einstein–scalar and Einstein–Maxwell: no roadmap defines Kerr–Newman, the Hawking mass, Reissner–Nordström, tortoise coordinates, naked or weak null singularities or conformal completions. Null infinity and the radiation field of Minkowski space are WaveEquationsOnLorentzianManifolds §11.2–§11.3, cited and not restated; the Einstein–scalar and Einstein–Maxwell sources are EinsteinConstraintEquations §11.1 and §11.3, cited; developments of Euler data are CompressibleEulerEquations §8.1–§8.2 and CompressibleEulerEquationsPartII §3.3, named for comparison only; LorentzianGeometry's scope section hands matter models, maximal developments, null infinity and black-hole regions to its consumers. The open roadmaps CosmologyFLRW and HorizonThermodynamicsAndUnruh mention event horizons only in reference titles. No declaration of `Suggested.lean` shares a fully qualified name with another roadmap's. No open pull request changes this roadmap, drops an id it cites, or adds the same id to WaveEquationsOnLorentzianManifolds.

Overlap check: read LorentzianGeometry, WaveEquationsOnLorentzianManifolds, EinsteinConstraintEquations, SemiRiemannianFoundations, CompressibleEulerEquations, CompressibleEulerEquationsPartII, CosmologyFLRW; nothing shared (the Maxwell tensor and its equations stay with WaveEquationsOnLorentzianManifolds, to which the package adds §10.4; initial data and sources stay with EinsteinConstraintEquations; developments of Euler data stay with CompressibleEulerEquations).

**Supplier-order audit.** Output of the dependency check: `depcheck: 36 roadmaps, 138 edges, 0 problem(s)`; no UPWARD or CYCLE line. The five suppliers are on main (PositiveMass directly precedes this roadmap in the merge order). No gap token and no "must provide" line anywhere in the package.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 1.1, 1.2, 3.1, 5.1 | SemiRiemannianFoundations §2.5 | yes | yes | Einstein tensor, `G + Λg = 0 ⟺ Ric = (2Λ/(d−2))g`, contracted Bianchi |
| 1.2, 2.1, 2.2 | SemiRiemannianFoundations §2.6 | yes | yes | warped products of arbitrary signature |
| Conventions, 4.2, 6.2 | SemiRiemannianFoundations §2.7 | yes | yes | `C^l` extensions and inextendibility |
| 2.1, 4.2, 5.2, 6.2 | SemiRiemannianFoundations §3.2 | yes | yes | geodesic predicate, maximal flow, uniqueness |
| 3.3, 6.2 | LorentzianGeometry §1.2–§1.3 | yes | yes | time cones; causal type of subspaces |
| 1.1, 2.1, 3.1, 3.3, 3.4 | LorentzianGeometry §2.1–§2.2 | yes | yes | Schwarzschild exterior, de Sitter of curvature `+1` |
| 1.1–6.1 | LorentzianGeometry §3.1–§3.4 | yes | yes | time orientations, causal curves and relations, conformal transport |
| 1.1, 4.1, 4.2 | LorentzianGeometry §4.1 | yes | yes | `k(X,Y) = g(∇_Xν, Y)`, constraint equations |
| 2.2, 3.2, 4.3, 5.2, 6.2 | LorentzianGeometry §4.2–§4.4 | yes | yes | double null foliation is `g⁻¹(du, du̲) < 0`, with corners; generators; null expansion |
| 5.1–5.3 | LorentzianGeometry §5.2, §5.4 | yes | yes | push-up; conformal null geodesics |
| 4.2, 5.3, 6.2 | LorentzianGeometry §7.1–§7.4 | yes | yes | `∂I^+(S)` closed achronal Lipschitz with empty edge; Cauchy surfaces; global hyperbolicity; continuous inextendibility |
| 4.2, 4.3, 5.1, 5.3, 6.1 | LorentzianGeometry §7.6 | yes | yes | causal curves and `D^+_D(S)` in subsets of manifolds with boundary or corners |
| 2.2 (Check) | LorentzianGeometry §8.2 | yes | yes | null Raychaudhuri with `−θ²/(n−1)` |
| 1.1, 4.1, 4.2 | EinsteinConstraintEquations §1.1 | yes | yes | `Φ₀ = Scal + (tr k)² − |k|²`, `Φ₁ = div k − d tr k`, units `G = T` |
| 4.1 (Check) | EinsteinConstraintEquations §5.1 | yes | yes | `W^{2,p}_δ`, Bartnik's convention |
| 1.1, 1.2, 4.1 | EinsteinConstraintEquations §11.1, §11.3 | yes | yes | `μ, J` of the scalar and Maxwell fields, `n = 3` for Maxwell |
| 4.1 | PositiveMass §0.1 | yes | yes | `FiniteEndedAE`, decay to second order |
| Conventions, 1.1, 1.2, 3.1, 3.5 | WaveEquationsOnLorentzianManifolds §1.3 and Conventions | yes | yes | `□_g` sign; `α ∧ ⋆β = g⁻¹(α, β)vol_g`; `δ` |
| Conventions, 1.2 | WaveEquationsOnLorentzianManifolds §10.2 | yes | yes | the Maxwell tensor (under the layer's global hyperbolicity) |
| 1.2 | WaveEquationsOnLorentzianManifolds §10.4 | added by this package | yes | next free id of Layer 10 (main ends at 10.3; no other mention of 10.4) |
| 10.4 | LorentzianGeometry §§1.1–1.2 | yes | yes | cited by the needs line of the unit this package adds to WaveEquationsOnLorentzianManifolds; §1.1 gives the causal characters of vectors, §1.2 the time cones, their closures (future causal `X, Y`) and positive definiteness of the form on `X^⊥` for timelike `X`, which is what the dominant-energy clause and the metric `g + 2X^♭ ⊗ X^♭` use |
| 5.1, 5.4 | WaveEquationsOnLorentzianManifolds §11.1–§11.3 | yes | yes | `Ω = cos T + cos R`, `ℐ^±`, radiation field identity |
| scope (comparison) | LocalVariationalFieldTheory §6.1; CompressibleEulerEquations §8.1–§8.2; CompressibleEulerEquationsPartII §3.3 | yes | n/a | comparison only, no supply |

**The supplier addition.** `additions/maxwell-without-global-hyperbolicity.md` belongs in WaveEquationsOnLorentzianManifolds Layer 10, after §10.3, as `### 10.4`, in the form of that layer's units. It is stated in the supplier's generality (any spacetime of dimension `N ≥ 2`, any current), not shaped by this consumer; §10.2 states the tensor, the energy condition and the divergence only under the layer's standing global hyperbolicity, and no roadmap or library states them without it. Its one source, Hawking and Ellis, Chapter 4, is a locator §10.2 already gives. Its route derives each claim pointwise from §1.3 and §10.2, it carries a needs line in the supplier's style and no record line, no gap and no HTML comment. The supplier's `Suggested.lean` has no declaration for §10.2, so none is owed. `additions.json` records it with the right layer, id and title.

**Completeness.** Every section has its hypotheses, a route, a needs line and Checks that can fail (each names the wrong variant it excludes); every layer has Examples and Dependencies. The organisation is the roadmap's own: systems, symmetry reduction, explicit families, data and developments, null infinity, singular boundaries, forced by the needs lines (2 needs 1; 3 needs 1–2; 4 needs 1–3; 5 needs 2–3; 6 needs 2–5). No machine path, no pull-request number, no process narrative, no LaTeX delimiters in the README, the Lean file or the manifest text fields other than one title in the manifest that reproduces the paper's own `$C^0$`.

Downstream use: the naked-singularity statement of Rodnianski–Shlapentokh-Rothman Definition 1.1 (taken from the README's downstream consumers), 5 clauses: vacuum system → §4.1; initial data with complete metric → §4.1; maximal globally hyperbolic development → §4.2 (existence outside the roadmap, said so); asymptotically flat null hypersurface with `g(L, L̲) = −2` → §5.2; incompleteness of `ℐ⁺` → §5.2, §6.1(b).

Downstream use: the stability statement for extremal Reissner–Nordström in spherical symmetry (Angelopoulos–Kehle–Unger, from the same list), 7 clauses: Einstein–Maxwell–scalar system with `(κ, Λ, V) = (2, 0, 0)` → §1.2; spherical symmetry and double-null gauge → §2.1–§2.2; the Reissner–Nordström family and its tortoise chart → §3.4–§3.5; reduced characteristic data and `Q_max` → §4.3; null infinity and its completeness → §5.1–§5.2; black-hole region and event horizon → §5.3(d); radiation field → §5.4.

Downstream use: Kerr–Newman–(anti-)de Sitter solves Einstein–Maxwell (the first headline), written in Lean in the package itself: `knadsMetric_einsteinMaxwell` and `kerrStarMetric_einsteinMaxwell` elaborate against `TauCeti.Manifold.ContMDiffNondegenerateMetric`, `IsLeviCivitaConnection`, `CovariantDerivative.ricciTensor` and `derivBilinearTensor`; the instance arguments they need (a smooth connection class) are in their signatures, and no hypothesis is hidden from the README.

Source independence: 14 passages compared with 11 sources (the definitions of §4.2, §4.3, §5.1, §5.2, §5.3, §6.1, §6.2, the reduced system of §2.2, the metric of §3.1, the Kerr–Schild map of §3.3 and four Checks), none shared beyond formulas and standard names; largest share AKU26, about 12 of about 60 citing lines; contents compared with AKU26 (§2.1 double-null gauge and system, §2.2 Reissner–Nordström, §2.3 characteristic problem): independent, the roadmap's layers neither follow that order nor match its scope.

Research link: the sections are the vocabulary in which Angelopoulos–Kehle–Unger (2026), Chen–Klainerman (2026), Hintz (2018, 2026), Hintz–Vasy (2018), Dafermos–Luk (2025), Rodnianski–Shlapentokh-Rothman (2023), An (2025), Luk (2018) and Sbierski (2026) state their theorems; this rests on the README's downstream consumers and on the passages of those papers read for the sample.

## Not verifiable

- The field equations of §3.1–§3.2 (`Ric = Λg + 2T^EM(F)`, `div F = 0`) were not recomputed in full. What was checked: the normalisation against Hintz 2018 (3.19) and the potential there, the reduction to the standard Carter form by `t ↦ t/Ξ`, the limits `a = 0` (Reissner–Nordström–de Sitter, through (R3) and (R4)), `M = e = Λ = 0` (flat) and `M = a = e = 0`, `Λ = 3` (de Sitter), and that the identity is rational in the parameters, so that it passes from `Λ > 0` to every `Λ` with `Ξ > 0`.
- Shlapentokh-Rothman–Van de Moortel (1.4) and several displayed formulas of Angelopoulos–Kehle–Unger are legible only in part in the scanned text; (2.3) was read in the arXiv HTML of the same version instead, the others were matched on the fragments that are legible.
- The library near-match search by docstring returned nothing (the search service timed out); the object search above replaces it.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "acab4b3a2029693dda61c6e8b9e60f43d7f8c10e", "job": "REV-PKG-EinsteinEvolutionAndBlackHolesDictionary", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
