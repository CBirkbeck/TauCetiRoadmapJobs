# Review of TransportTheoremsForMovingDomainsAndLevelSets (pull request #9999 at 953c492)
**Verdict:** needs changes

**Summary.** Needs changes, for one finding: the conservation of flux of §3.3 needs `det DX(t, z) ≠ 0` along the flow, and no target, supplier section or pinned declaration in the roadmap's local setting provides it; the fact sits inside two proof routes only. Every statement, formula and Check was recomputed and found true, and `Suggested.lean` elaborates with `sorry` as the only warning. There is one small correction and one format note, neither blocking. None of the eight cited books could be read legally, so no locator was checked against its text; the human reviewers are told so.

## R01 (P2) — The conservation of flux in §3.3 needs `det DX(t, z) ≠ 0` for the flow, and nothing the roadmap states provides it

§3.3 presents its two targets together as the conservation of magnetic flux, and the downstream consumers name "conservation of magnetic flux through surfaces that move with the plasma (§§3.2, 3.3)". To pass from the first target (`det DX · a(t, X) = DX · a(0, z)`) to the second (`fluxDensity_comp_eq`, which assumes `det DY ≠ 0`) with `Y = X(t, ·)`, a user must know that the determinant of the flow does not vanish. That is true under the hypotheses of §3.3 (`J = exp ∫ div u dt`, as the proof route of §3.3 says, line 249), but it is a step inside a proof route, not a target. The identity `∂ₜJ = J (div u)(t, X)` for a motion that is only of class `C¹` is likewise used inside the routes of §2.1 (line 132) and §3.3, while the only target on `∂ₜ det DX`, the first of §1.2, assumes `X` of class `C²`. The pinned Tau Ceti has Liouville's formula only for the flow of a Lipschitz field on the whole space (`IsFlowOn.det_fderiv`), which the scope section already says is a different setting from the open sets `U`, `W` here. The `*Needs:*` line of §3.3 cites §2.1, whose stated theorem (the derivative of an integral) is not what the route uses.

The witness is this statement, written against the file's own declarations. It elaborates as shown and fails without `hdet` (the side goal `det ≠ 0` is left open), and no declaration of the file or of the cited modules discharges `hdet` from the hypotheses of `det_smul_eq_jacobian_mulVec`:

```lean
example {X a : ℝ → (Fin (n + 1) → ℝ) → Fin (n + 1) → ℝ} {S : Set ℝ}
    {U : Set (Fin (n + 1) → ℝ)} {Z : (Fin n → ℝ) → Fin (n + 1) → ℝ} {y : Fin n → ℝ} {t : ℝ}
    (ht : t ∈ S) (hZU : Z y ∈ U) (hZ : DifferentiableAt ℝ Z y)
    (hXd : DifferentiableAt ℝ (X t) (Z y))
    (hfrozen : ∀ t ∈ S, ∀ z ∈ U,
      (jacobian (X t) z).det • a t (X t z) = jacobian (X t) z *ᵥ a 0 z)
    (hdet : (jacobian (X t) (Z y)).det ≠ 0) :
    fluxDensity (X t ∘ Z) y (a t (X t (Z y))) = fluxDensity Z y (a 0 (Z y)) :=
  fluxDensity_comp_eq hXd hZ hdet (hfrozen t ht (Z y) hZU)
```

The smallest change: add one target, in §2.1 where its hypotheses are already set up. Under the hypotheses of §2.1, for `z ∈ U` the function `t ↦ det DX(t, z)` has the derivative `det DX(t, z) · (div u)(t, X(t, z))` on `S`, so on an interval of `S` that contains `t₀` it equals `det DX(t₀, z) · exp ∫_{t₀}^{t} (div u)(τ, X(τ, z)) dτ`; in particular, under the hypotheses of §3.3 (`X(0, z) = z`), `det DX(t, z) > 0` for `t ∈ S` and `z ∈ U`. Its route is the one already written (Tau Ceti's `TauCeti.hasDerivAt_fderiv_slice_of_contDiffAt_velocity` and `Matrix.fderiv_det_apply_adjugate`), and Chorin–Marsden, pp. 8–9, which §1.2 cites for this formula, is its locator. Then §3.3 cites that target in its route and `*Needs:*` line, and `Suggested.lean` states it (it is statable at the pins with `jacobian` and `dv`).

## C01 — Two prose statements leave out hypotheses that their Lean forms carry

The second target of §4.2 (line 318) assumes "`div b = 0` and `b · ∇Φ = 0` on `Ω`" and gives `b` no regularity; `levelIntegral_inner_gradient_eq_zero` assumes `b` of class `C¹` on `Ω`, and the route needs it, since it applies the first target to `a = hb`. The first target of §3.3 (line 236) says "for all `t` and `z`" and names no domain for `z`; `det_smul_eq_jacobian_mulVec` has an open set `U` of initial points with `X` of class `C¹` on `S × U`. Adding "`b` of class `C¹` on `Ω`" and "for `z` in an open set `U`, with `X` of class `C¹` on `S × U`" makes the prose and the Lean agree.

## N01 — Fourteen docstrings are a section number only

The docstrings of the targets of §§1.2, 3.2, 3.3, 4.1, 4.2, 4.3 and 5.1 in `Suggested.lean` read `/-- §1.2 -/` and the like. A sentence stating the mathematics in each (as the docstrings of §§2.1, 3.1 and 5.2 do) would let a reader match a declaration to its prose target without the README open.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 Piola's identity | `X = (z₁ + z₂², z₂)`; index order swapped | adj rows `(1, −2z₂)`, `(0, 1)`; column sums `0, 0`; other index gives `−2` for `i = 1` | true; Tau Ceti hypothesis `∂ⱼA_kl = ∂ₖA_jl` holds for `A = (DX)ᵀ` | none |
| 1.1 Piola transform | polar coordinates, `a = x`; singular `DX` | `adj·a∘X = (r², 0)`, div `2r`; `det · div a = r · 2`; derivation uses `DX·adj = det·1` only | true, no invertibility used | none |
| 1.2 derivative of determinant | `X = tz` | `J = tⁿ`, `∂ₜJ = n tⁿ⁻¹`; `div(adj Ẋ) = tr(adj DẊ) = n tⁿ⁻¹` | true | none |
| 1.2 conservation form | `X = tz`, `ρ = t⁻ⁿ`, `Γ = ρx/t` | `Jρ = 1`; `Γ − ρẊ = 0`; `∂ₜρ + div Γ = 0`; general: both sides `J̇ρ + J(∂ₜρ + ∇ρ·Ẋ)` | true | none |
| 2.1 transport theorem | ball under `X = tz`; `X = z³eᵗ` on `[−1, 1]`; `X = −zeᵗ`; `S` disconnected; `K = ∅`; `ι` empty | `n cₙ tⁿ⁻¹` both sides; length `2eᵗ` = its derivative with `J(0) = 0`; `|K|` vs `2ⁿ|K|` with `u = 0`; `0 = 0`; `∂ₜf` | true; `∂ₜ|J| = |J| div u` holds where `J = 0` | none |
| 3.1 cube and torus | `k = 0`; `k = 1`, `η = dx`, `X = tz`; circles, `η = x₁dx₂`; face signs by Stokes on the cube | chain rule; `1 = V(1) − V(0)`; `πt²` ↦ `2πt` from `dη(V, ∂X) = 2πt`; `(−1)^{i−1}` cancels in the face term | true; `extDeriv` normalisation matches (`dη(v, w) = v₁w₂ − w₁v₂`) | none |
| 3.2 flux | `n = 0`; `n = 1` circles, `a = x`; `n = 2` square boundary term | chain rule; flux `2πt²`, flux of `2V` is `4πt`; `∮(V × a)·∂X = −`(faces of §3.1) | true | none |
| 3.2 circulation | circles, `A = (−x₂, x₁)`; `A = ∇h`; `ℝ³` form | `2πt²` ↦ `2πt + 2πt`; `0 = 0`; `(DA − DAᵀ)V = curl A × V` | true | none |
| 3.3 transported fields | shear `X = (z₁ + tz₂, z₂)`; `u = x` in `ℝ³`; both directions of the iff | `a = (t, 1)`, `∂ₜa = (a·∇)u = (1, 0)`; `a = e^{−2t}a(0)`; `b = Ja` and `c = DX a₀` both solve `y' = Du·y`; converse divides by `J > 0` | true | R01 (export `J ≠ 0`) |
| 3.3 conservation of flux | `det DY = 0` | `det(a′, DY ∂Z) = det(DY)⁻¹ det(DY) det(a, ∂Z)`; with `det DY = 0`, `a′` is free and the equality fails | true; hypothesis needed | R01 |
| 4.1 continuity | limits of points on nearby levels; `dim E = 1` | limit lies in the shell (closed), hence in `Ω`, on level `c`; counting measure gives `Σ f/|Φ′|` | true | none |
| 4.1 sublevel sets | `|x|²` in `ℝ³`; ellipse `x²/4 + y²`; critical points below `c`; `c = 0` in `ℝ²` | `2π√c` both; `2π`; levels near a regular one are regular, so coarea is exact near `c`; `π ≠ 0` | true | none |
| 4.2 flux | `|x|²`, `a = x`; `a = x/|x|³` | `4πc^{3/2}` ↦ `6π√c = 3·2π√c`; `4π`, `0` | true | none |
| 4.2 tangential fields | `b = (−y, x)`, `h = x`; `b = (1 + x)(−y, x)`, `h = y` | `0`; `div b = −y`, integral `πc/2` | true | C01 |
| 4.3 moving sublevel, shell | `Φ = |x|²/t²`, `ρ = 1`, `Γ = 0`; `c₁ = c₂`; `Γ` arbitrary | `πct²` ↦ `2πct = −πt²·(−2c/t)`; `0 = 0`; `∫div Γ − levelIntegral(Γ·∇Φ) = 0` | true | none |
| 5.1 volume | circles; tori of axis radius 3; `n = 0` | `J = 2πr`; `V′ = 12π²r`, volume `6π²r²`; reversed angles `−r(3 + r cos θ)`; `X′(r)` | true | none |
| 5.1 flux | circles, `a = x` | `2πr²` ↦ `4πr = 2πr·2` | true | none |
| 5.2 averaged balance | circles of radius `tr`; first component of `adj(DX)·w` by Cramer | `∂ₜ(2πt²r) = 4πtr`, `∂ᵣ(−2πtr²) = −4πtr`; equals `fluxDensity w` | true | none |
| 5.2 two surfaces, fixed content | fixed circles, `Γ = x`; radius `e^{t/2}√(r/π)`, `ρ = e^{−t}`; `r₀ > r₁` | `F = 2πr²` = integral of `S = 2`; `F = −r`, both sides `r₀ − r₁`; every term changes sign | true | none |


Downstream use: Reynolds' transport theorem (§2.1), 7 clauses: compact `K` → hypothesis; `C¹` motion with velocity `u` → hypotheses; injectivity → hypothesis; change of variables → Mathlib `MeasureTheory.integral_image_eq_integral_abs_det_fderiv_smul`; `∂ₜDX` → Tau Ceti `TauCeti.hasDerivAt_fderiv_slice_of_contDiffAt_velocity`; Jacobi → Tau Ceti `Matrix.fderiv_det_apply_adjugate`; differentiation under the integral → Mathlib.

Downstream use: conservation of flux of a transported field through a carried hypersurface (§§3.2, 3.3), 4 clauses: transported field → §3.3 first target; flux density of `Y ∘ Z` → §3.3 second target; `Z`, `X(t, ·)` differentiable → hypotheses; `det DX(t, Z(y)) ≠ 0` → no provider (R01).

Downstream use: averaged balance on moving tori (§5.2), 5 clauses: conservation form → §1.2; periodicity → `IsPeriodic`; relative flux → `relativeFlux`; first component of `adj(DX)·w` as a flux density → Cramer's rule, in the route; differentiation under the integral → Mathlib.
- Source locators checked against the text: 0 of 20 (no cited book could be read legally).
- Library declarations opened at the pin, all present: `Matrix.sum_fderiv_adjugate_eq_zero_of_comm` (Analysis/Calculus/FDeriv/Adjugate), `Matrix.sum_fderiv_mulVec_eq_trace_of_sum_fderiv_eq_zero` (FDeriv/Matrix), `Matrix.fderiv_det_apply_adjugate` (FDeriv/Det/Basic), `TauCeti.hasDerivAt_fderiv_slice_of_contDiffAt_velocity` (ParametricFDeriv/Velocity), `ContinuousLinearMap.normDet_adjoint_eq_norm` (InnerProductSpace/NormDet/Basic), `MeasureTheory.integral_normDet_adjoint_fderiv_smul_eq_integral_setIntegral_fiber` (Function/Coarea/Integral); the nine further modules the scope and contracts name exist. No Tau Ceti or Mathlib declaration states a target (searched for the transport theorem, the Piola transform, level-set integrals, moving flux and circulation).
- Cross-roadmap citations resolved on main: 8 of 8 (GeometricMeasureTheory §§2.4, 4.3, 6.2; FlowMatching §§1.2–1.4; DifferentialGeometry Layers 3, 5; IncompressibleFluids §6.1; SobolevDifferentialForms §§3.6, 4.1; RiemannianGeometry R5a; FluidMechanicsAndKineticTheoryDictionary §2.2; QuasilinearHyperbolicSystems §5.3). None is on a `*Needs:*` line, so no table of supplier citations is owed.

Overlap check: read FluidMechanicsAndKineticTheoryDictionary, FluidInterfacesAndBoundaryLayersDictionary, IncompressibleFluids, FlowMatching, GeometricMeasureTheory (main), and QuadraticFunctionalsWithSingularEndpoints, LinearFlowsOnToriAndSmallDivisors, IncompressibleFlows, PeriodAndActionIntegralsOfPotentialWells (open); nothing shared. FlowMatching §1.2 owns Liouville's formula for flows of Lipschitz fields on the whole space, GeometricMeasureTheory §4.3 the perimeter of regular superlevel sets, IncompressibleFluids §6.1 Kelvin and Cauchy for Euler solutions; this roadmap states none of them.
- Automatic checks: all passed. Dependency check: `depcheck: 169 roadmaps, 1166 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. No change outside the folder. `metadata.toml`: `topic = "math.DG"`, `core = true`, right for analysis.
- Elaboration: `Suggested.lean` elaborates with 20 `sorry` warnings and no other. The elaborated types of all 31 declarations were compared with the README; the two flagged for a lost binder (`jacobian` without `[Fintype ι]`, `dvE` without `[FiniteDimensional ℝ E]`) do not need it. One-tactic probe (`rfl`, `simp`, `infer_instance`) on all 20 sorried theorems: none closes. Headline theorems (2.1, 3.1, 3.2, 4.1–4.3, 5.2) are all stated.
- Filed text: none found.

Source independence: 0 passages compared with 0 sources, since none of the eight cited texts could be read; largest share Jardin, about 5 of 18 locators; contents not compared with Jardin (table of contents unreadable). The five layers are named by their mathematics and no layer is named after a chapter.

Research link: the transport theorem and the transported-field lemma are those of Chorin–Marsden 1993 and Majda–Bertozzi 2002; Layers 4 and 5 are the flux-surface averages and averaged transport equations of D'haeseleer et al. 1991 and Jardin 2010 for toroidal plasmas. Rests on the README's citations; no source was read.

Scope: mainstream mathematics — textbooks: Chorin–Marsden (Springer 1993), Ciarlet (SIAM 2013), Frankel (CUP 2004), Freidberg (CUP 2014), Majda–Bertozzi (CUP 2002), Jardin (CRC 2010), Martinec (Birkhäuser 2019), each verified by its DOI resolving to the publisher; D'haeseleer et al. (Springer 1991) not resolved.

## Filed text

Filed text: none found.

## Not verifiable

- Ciarlet, Theorem 7.1-4, p. 461 (§1.1): the publisher's page refused the request; no legal copy found.
- Chorin–Marsden, pp. 8–9, 10, 21–22 (§§1.2, 2.1, 3.2): paywalled publisher.
- Majda–Bertozzi, Proposition 1.3, p. 5, and Lemma 1.4, pp. 21–22 (§§2.1, 3.3): the publisher's host is not one the sources service reads.
- Frankel, Problem 4.3(1) and (2), p. 143 (§3.2): the same host.
- Freidberg, §3.5, pp. 51–53 (§3.3): the same host.
- Martinec, (2.42), p. 44 (§3.2): paywalled publisher.
- D'haeseleer et al., §4.9, pp. 85–90, (4.9.24)–(4.9.26), (4.9.32)–(4.9.33) (§§4.1, 4.2): no legal copy found.
- Jardin, (6.18), §6.2.2, (6.25)–(6.28), (6.31)–(6.33), pp. 152–155 (§§1.2, 5.1, 5.2): the publisher's host is not one the sources service reads.
- The Lean project lean-plasma named under "Prior formalization" was not opened; what it proves was not checked.

## Source issues

- none

## For the human reviewers

- Not tested: none of the eight cited books could be read, so no locator, no wording and no table of contents (Jardin has the largest share, about 5 of 18 locators) was compared with the README.
- Licence: the README's "Prior formalization" says the project lean-plasma (Braams, Apache 2.0, commit `800389f`) proves cases of §§1.1, 1.2, 3.3, 5.1 and 5.2; the pull request's author is `bjbraams`. `Suggested.lean` was not compared with that repository.
