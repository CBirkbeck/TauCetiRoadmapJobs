# Review of DispersiveHarmonicAnalysis (pull request #3791 at 5494e5a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 485 changed lines since `2b467e2`. Accepted: the new Layer 10 (quadratic phases, stationary phase, Fourier decay of curved hypersurfaces, Stein–Tomas for graph pieces), the three changed cross-references in Layers 5 and 6, the revised summary, conventions, scope and supplier contracts, and the five new Lean declarations were recomputed and no statement was found false, unsupported or unowned; no layer or item of the README on `main` is removed or renumbered. There is one small correction (the scope paragraph on RiemannianGeometry) and no format note. Two things are left for a human: Stein's book and Muscalu–Schlag, which carry every locator of Layer 10, could not be read, and two route inputs are Tau Ceti declarations on its main branch that the pinned revision does not have yet (the README says so).

## C01 — The scope paragraph on RiemannianGeometry omits R5a.2, which owns the coordinate formulas for `B`, `S`, `H` and `K` of a parametrization in Euclidean space

A reader of "Scope and ownership" learns that RiemannianGeometry "owns, in R5a, the second fundamental form, the shape operator and the Gauss equation of hypersurfaces in Riemannian manifolds" and that §10.3 proves its own determinant identity, and so cannot tell how `det S_ν = det D²g/(1 + |∇g|²)^{(d+1)/2}` relates to that roadmap. RiemannianGeometry R5a.2 on `main` defines principal curvatures as the eigenvalues of `S_ν` for a hypersurface and asks for "reusable coordinate formulas for induced metrics, Christoffel coefficients, B, S, H and K of a parametrization F of an open subset of ℝ^m in a Euclidean space", on the same Tau Ceti carriers (`TauCeti.secondFundamentalForm`, `TauCeti.shapeOperator`). The graph identity of §10.3 is the case `F = Γ` of such a formula (determinant of the second fundamental form over the determinant of the induced metric: `det D²g/(1 + |∇g|²)^{(d−1)/2}` over `1 + |∇g|²`), and R5a.2 does not state the graph case.

The smallest change is one clause in that paragraph, for example: "R5a.2 owns the coordinate formulas for `B`, `S`, `H` and `K` of a parametrization in Euclidean space; §10.3 states only the graph case of the determinant and rank of `S_ν`, on the same Tau Ceti carriers, and uses the same convention for principal curvatures." Nothing in §10.3 needs to change.

## Previous findings

The previous review (of the pull request that added the roadmap) ended with no finding, small correction or format note open; its repairs are in the text on `main`, and this change touches none of them.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §10.1 Fourier formula | `d = 1`, `Q = μ`, `b = −itμ/(2π)`; `d = 0` | `b^{−1/2} = (2π/(t|μ|))^{1/2}e^{iπ sgn μ/4}`; `−πξ²/b = −2π²iξ²/(tμ)`; `d = 0`: both sides `a(0)` | holds | none |
| §10.1 expansion and remainder | term `j`; `N = 0` | `(−2π²i/t)^j(−4π²)^{−j}/j! = (i/(2t))^j/j!`; `|e^{−iu} − Σ| ≤ |u|^N/N!`, `u ≤ 2π²‖Q^{−1}‖|ξ|²/t` | holds | none |
| §10.1 Check, Gaussian | `Q = q > 0`, `a = e^{−πx²}` | integral `(1 − itq/(2π))^{−1/2}`; bracket `(1 + 2πi/(tq))^{−1/2}`; `j = 1`: `(i/(2tq))(−2π) = −iπ/(tq)` | true | none |
| §10.1 Check, constants for `λ|x|²`, `λ⟨Ax, x⟩` | `Q = 2I`, `t = λ`; `e^{−x²}`; `Q = 2A` | `(iπ)^{n/2}(i/4)^j/j!`; `(π/(1 − iλ))^{1/2}` gives `a₁/a₀ = −i/2 = (i/4)(−2)`; `(2π/λ)^{n/2}|det 2A|^{−1/2} = (π/λ)^{n/2}|det A|^{−1/2}` | the README's constants are right; Stein's printed ones not read | none |
| §10.2 leading term and error, README and Lean | `φ = x²`, `a = 1` near `0`; `φ = −|x|²/2`; `d = 0`; `x₀ ∉ supp a` | `(2π/t)^{1/2}2^{−1/2}e^{iπ/4} = (π/t)^{1/2}e^{iπ/4}`; index `d`, factor `e^{−iπd/4}`; `d = 0`: both `e^{itφ(0)}a(0)`; `a(x₀) = 0`, integral `O(t^{−N})` | holds | none |
| §10.2 route | Morse chart `ψ`; covector `s ↦ −ts/(2π)` | `H(Dψv, Dψw) = H(v, w)` gives `(det Dψ(x₀))² = 1`; `b(0) = a(x₀)`; `e^{−2πiΛ(φ)} = e^{itφ}`, `‖Λ ∘ Dφ‖ = (t/2π)|Dφ| ≥ c‖Λ‖` | closes with §10.1 at `N = 1` | none |
| §10.3 curvature identities | graph `Γ`, `ν = (e − L∇g)/(1 + |∇g|²)^{1/2}`; top of the unit sphere | `⟨ν, B⟩ = D²g/(1 + |∇g|²)^{1/2}`; `det S_ν = det D²g/((1 + |∇g|²)^{(d−1)/2}(1 + |∇g|²))`; sphere: `D²g = −I`, `S_ν = −I` | exponent `(d + 1)/2` right; sign agrees with RiemannianGeometry R5a.2 (outward `−1`) | none |
| §10.3(a), (b), README and Lean | `d = 1` (`F = 0`); `k = 0`; `k > dim F`; small `ξ` | exponent `0`, bound `|ψ(0)|`; trivial bound; hypothesis forces `ψ = 0`; `|μ̂| ≤ ‖ψ‖₁` | hold | none |
| §10.3 route, the two regions | `|η| ≥ 2M|τ|`; `|η| ≤ 2M|τ|` | gradient `≥ |η|/2`, `|ξ|² ≤ (5/4)|η|²`, so `≥ |ξ|/√5 ≥ |ξ|/3`; `|ξ| ≤ (2M + 1)|τ|` | constants right | none |
| §10.3(c) leading term | critical point with `ω = ±ν` | `|⟨ω, e⟩|^{−(d−1)/2} = (1 + |∇g|²)^{(d−1)/4}`; `ψ = ψ̃(1 + |∇g|²)^{1/2}`; product `ψ̃|det D²g|^{−1/2}(1 + |∇g|²)^{(d+1)/4} = ψ̃|K|^{−1/2}`; `⟨ω, e⟩` and `⟨ω, e − L∇g⟩` have one sign | holds | none |
| §10.3 Check, sphere | points `±ω` | Hessian of `−⟨x, ω⟩` positive at `ω`: `e^{−2πir}e^{iπ(d−1)/4} + e^{2πir}e^{−iπ(d−1)/4} = 2cos(2πr − π(d−1)/4)`; `(2π^{d/2}/Γ(d/2))c_d 2^{(d−1)/2}Γ((d−1)/2)(2π)^{−(d−1)/2} = 2` | true, agrees with §5.2 | none |
| §10.3 Checks, cone and quartic | `g = |y|`; `g = y⁴` | `D²g = (I − ŷŷᵀ)/|y|`, rank `d − 2`; `∫e^{iλy⁴} = 2·(Γ(1/4)/4)e^{iπ/8}λ^{−1/4} = 2Γ(5/4)e^{iπ/8}λ^{−1/4}` | true | none |
| §10.4, README and Lean | `a = β = d − 1`; `d = 2`; `W` compact, `D²g` invertible on `W` only | `(4 + 2(d − 1))/(4 + d − 1) = 2(d + 1)/(d + 3)`; `d = 2`: `6/5`; `|Γ(y) − Γ(y′)| ≥ |y − y′|`, mass `≤ |B₁^{d−1}|(2ρ)^{d−1}`; invertibility is open, so `ψ` exists | holds through §6.2 | none |
| §10.4 Check, paraboloid | dimension `d + 1` | `2((d + 1) + 1)/((d + 1) + 3) = 2(d + 2)/(d + 4)`, the exponent of §6.4 | true | none |
| §6.2 as used by §10.4 | Bak–Seeger `b = β/2` | `2(d − a + b)/(2(d − a) + b) = (4d − 4a + 2β)/(4d − 4a + β)`; decay needed for `|ξ| ≥ 1` only | matches BakSeeger line 61, Theorem 1.1 | none |
| `hessianDet` | change of orthonormal basis `O` | `det(OᵀHO) = det H` | determines `det H`; needs no measure instances | none |

- Source locators checked against the text: 1 (BakSeeger line 61, Theorem 1.1, for §6.2 as §10.4 uses it). The 13 locators of Layer 10 into Stein and Muscalu–Schlag were not readable.
- Library declarations opened at the pins: `TauCeti.IsNondegenerateCriticalPoint` (`Analysis/Calculus/Morse/Basic.lean`), `TauCeti.morseIndex` (`Morse/Index.lean`, `sigNeg` of the Hessian quadratic form), `TauCeti.IsNondegenerateCriticalPoint.exists_morse_chart_of_contDiffOn` (`Morse/LocalNormalForm.lean`), `TauCeti.exists_parametric_morse_chart` (`Morse/Parametric.lean`), `…exists_contDiffAt_criticalPoint_continuation` (`Morse/CriticalPointContinuation.lean`), `TauCeti.secondFundamentalForm`, `TauCeti.shapeOperator`; Mathlib `fourierIntegral_gaussian`, `SchwartzMap.integral_fourier_smul_eq`, `LinearMap.IsSymmetric.eigenvectorBasis`, `MeasureTheory.integral_image_eq_integral_abs_det_fderiv_smul`, `ContDiffAt.contDiffAt_implicitFunction`. Each says what the supplier contracts say. Mathlib at the pin has no Morse lemma and no stationary phase.
- Tau Ceti main, read from the repository: `TauCeti.exists_one_add_norm_pow_mul_norm_integral_fourierChar_le` (`Analysis/Fourier/NonstationaryPhase/Basic.lean`) and `TauCeti.exists_forall_abs_pow_mul_norm_integral_le` (`NonstationaryPhase/Parametric.lean`) exist with the statements the contract gives; neither is at the pinned revision `2fd255d`, as the README says.
- Cross-roadmap citations resolved on main: PDE §1.6 (Lipschitz-graph surface measure), PositivityOfDirichletSeriesWithKernels Layers 7 and 8, RiemannianGeometry R5a, SemilinearWaveEquations §8.1, AsymptoticExpansions §6.1–§6.2.
- Record: the 9 layers of the README at the merge base are all present with their titles; no heading and no Lean declaration is removed; Layer 10 is new.
- Dependency check: `depcheck: 52 roadmaps, 232 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: 17 `sorry` warnings, nothing else. Elaborated types of the five new declarations compared with §10.2–§10.4: generality equal; `hessianDet` keeps no measure instances and needs none. One-tactic probe (`simp`, `rfl`, `infer_instance`, `exact ⟨0, by simp⟩`) closes none of the four new theorems.
- Pull request text: "three cross-references" (the bullet of §5.2, the sentence of §6.3, the Layer 6 dependencies), the five declarations and the new suppliers agree with the head; no change outside the folder.
- Downstream use: Stein–Tomas on a graph piece, 5 clauses: graph piece → Conventions; invertible `D²g` ⇔ curvature → §10.3 identities; ball growth → §10.4 route; decay → §10.3(a); `L²(μ)` bound → §6.2.

Overlap check: read FourierRestrictionSpacesAndKdV, CriticalDispersiveScattering, NonlinearSchrodingerEquations, SemilinearWaveEquations, PDE, AsymptoticExpansions, PositivityOfDirichletSeriesWithKernels, RiemannianGeometry; stationary phase for real phases at interior nondegenerate points, the decay of curved hypersurfaces and Stein–Tomas for them: this roadmap (no other states them); endpoint stationary phase: AsymptoticExpansions §6.2; holomorphic and non-archimedean stationary phase: PositivityOfDirichletSeriesWithKernels Layer 8; the block-localized wave dispersive estimate: PDE §8.1; the Klein–Gordon kernel bound: SemilinearWaveEquations §8.1; coordinate formulas for `B`, `S`, `K`: RiemannianGeometry R5a.2 (C01). Ownership against the open pull requests listed for this review: none of their READMEs states these objects.

Source independence: changed passages only; 1 passage compared with 1 source (BakSeeger), none shared; largest share of the new locators Stein 1993, 8 of 13, text and contents not readable, Muscalu–Schlag the rest, not readable; arrangement not compared with either; the order §10.1 → §10.2 → §10.3 → §10.4 is forced by the Needs lines (§10.2 needs §10.1, §10.3 needs §10.2, §10.4 needs §10.3 and §6.2).

Research link: Layer 10 states the stationary-phase lemma, the decay of measures on curved hypersurfaces (Littman, as credited in Stein 1993) and the Stein–Tomas restriction theorem (Tomas 1975; Stein 1993, Chapter IX), through the measure form of Bak–Seeger (2011); rests on the README's sources and BakSeeger Theorem 1.1.

## Not verifiable

- Every locator of Layer 10 into Stein, *Harmonic Analysis* (Chapter VIII, §2.1, §2.3, §3.1, §5.1, §5.7, §5.8; Chapter IX, §2.1) and into Muscalu–Schlag, Vol. I (Lemmas 4.14, 4.15, 12.12, Corollary 4.16): both books are paywalled and no legal copy was found; the statements were checked by computation only.
- The Check of §10.1 that Stein's §5.1 (a)–(b) prints `i^j` and `(iπ/det A)^{n/2}`: the printed formulas were not read; the README's own constants were confirmed on the Gaussian.
- §10.3(b)'s attribution to Littman through Stein, Chapter VIII, §5.8, p. 361, and §10.3(c)'s to §5.7, p. 360.

## Source issues

- none

## For the human reviewers

- Not tested: Stein 1993 has the largest share of Layer 10's locators (8 of 13) and Muscalu–Schlag, Vol. I, the rest; neither text nor contents could be read, so wording and arrangement were not compared with them.
- Pins: the routes of §10.2–§10.3 use two Tau Ceti non-stationary-phase theorems that exist on Tau Ceti main but not at the pinned revision `2fd255d`; the supplier contracts say so. `Suggested.lean` does not import them.
- Scope: the pull-request description says Layer 10 follows Stein, Chapter VIII, and Muscalu–Schlag; the README does not say so, and its routes (Morse chart, Fourier formula for general `Q`) differ from what it reports of the sources.
