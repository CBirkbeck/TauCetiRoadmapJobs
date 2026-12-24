<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44264#issuecomment-8019554344 -->
Red team round 2 pass a (claude) of ec31ede

Verdict: accepted

**Source independence:** 11 passages compared with 6 sources (CR26, GS24, MW99, JS24, LLZ26, BGSS23), none shared beyond formulas and runs of at most six forced words; largest share GS24, 17 of 122 locator mentions; contents compared with GS24 (Sections 1 to 4): independent.

**Research link:** The sections are the definitions in which GS24, HHM25, CCSV26, EHSX26, EFRS25, LLZ26, MZ24, CR26, JS24, CM25 and OttoSeis2011, ISV26, GuillenSilvestre2025 and BGSS23 state their main theorems (2011 to 2026), as the README's "Downstream consumers" lists section by section; it rests on the README and on the theorem statements read in CR26, GS24, JS24 and MW99.

**Scope:** mainstream mathematics — analysis of fluid and kinetic equations. Headline notions are stated in Ann. of Math. 198 (2023) and 199 (2024), Invent. Math. 237 to 245, Duke Math. J. 174 and 175, Acta Math. 234, J. Math. Phys. 52, Ann. Inst. Fourier 16; venues taken from the filed DOIs, MW99's read in its own running head; JS24 and Villani25 are preprints beside refereed ISV26 and CR26.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; three small corrections and one format note, none blocking. Every finding and
small correction of round 1 (both passes) is repaired at this head, and no repair introduced an error.
The whole README (1781 lines), the whole `Suggested.lean` (9 declarations), the three supplier units and
the filed text were read again line by line, and the formulas and numerical Checks recomputed (values in
the tables below). The three small corrections are new: the Nusselt number is defined through an average
that does not exist on the unbounded layer §4.2 also allows; the comparison of the two Sobolev spaces on
a flat torus in §3.4 uses a manifold structure that only the pinned Tau Ceti provides and that the text
does not name; and the unit added to IncompressibleFluids cites a later layer of that roadmap for one
symbol.

Source independence: 11 passages compared with 6 sources (CR26, GS24, MW99, JS24, LLZ26, BGSS23), none shared beyond formulas and runs of at most six forced words; largest share GS24, 17 of 122 locator mentions; contents compared with GS24 (Sections 1 to 4): independent.

Research link: The sections are the definitions in which GS24, HHM25, CCSV26, EHSX26, EFRS25, LLZ26, MZ24, CR26, JS24, CM25 and OttoSeis2011, ISV26, GuillenSilvestre2025 and BGSS23 state their main theorems (2011 to 2026), as the README's "Downstream consumers" lists section by section; it rests on the README and on the theorem statements read in CR26, GS24, JS24 and MW99.

Scope: mainstream mathematics — analysis of fluid and kinetic equations. Headline notions are stated in Ann. of Math. 198 (2023) and 199 (2024), Invent. Math. 237 to 245, Duke Math. J. 174 and 175, Acta Math. 234, J. Math. Phys. 52, Ann. Inst. Fourier 16; venues taken from the filed DOIs, MW99's read in its own running head; JS24 and Villani25 are preprints beside refereed ISV26 and CR26.

## Round 1 findings at this head

| round 1 remark | status | witness at this head |
| --- | --- | --- |
| a/F01, b/F03 (filed converse sentence of the Boltzmann equation not carried) | repaired | Third Check of §6.2 (line 1268): "The converse fails: a weak solution need not be Gaussian-bounded. In `d = 3` the datum `f₀(v) = e^(−|v|)` …". Recomputed: `∫(1 + |v|²)e^(−|v|) dv = 4π(2 + 24) = 104π`; `e^(−|v|)e^(β|v|²/2) → ∞`; the supplier's §10.3 asks `|f(t, x, v)| ≤ C exp(−β|v|²/2)` on `[0, T]` and gives `f(0) = f⁰` almost everywhere, so this datum is excluded. MW99 Theorem 1.1 and the recalled theorem of Elmroth are on the page printed 470 (MW99 lines 104–114); hard spheres are in its class (MW99 lines 85–91). |
| a/F02 (Γ in the unit added to IncompressibleFluids not a number) | repaired | Unit "Reynolds numbers", lines 4–11: "let `Γ` be its total circulation, the flux of the vorticity through a cross-section of the whole vortex: … `Γ = ∫_{ℝ²} ω dx`". Lamb–Oseen: `∫ω = Γ` at every time; circle of radius `√(νt)` gives `0.221199 Γ`; `(1 − e^(−1/4))/(2π) = 0.0352049`. Change of units: `ω′ = b⁻¹ω(x/a)`, area `a²`, so `Γ′ = (a²/b)Γ` and `Γ′/ν′ = Γ/ν`. |
| a/F03 (last Check of §3.6 false for a shear) | repaired | Lines 938–944: the formula `φ_t = φ₀ + gB_t` is stated for `u = 0`; for a shear "`φ_t = φ₀ ∘ X(0, t, ·) + g B_t` and … `≥ t‖g‖²`". Witness recomputed: `sin(x − t sin y) = Σ_n J_n(t) sin(x − ny)`, modes `(1, −n)` of length `√(1 + n²)`, so only `n = 0` survives `N = 1`. |
| b/F01 (restriction fact of §2.1 refuted by its fourth Check) | repaired | Lines 391–396: "Restriction: if `Ω′ ⊆ Ω` is open, with boundary empty or a `C¹` hypersurface with unit normal ν′, and `u·ν′ = 0` on all of `∂Ω′`, then …". `e₁` on the unit disc has `u·ν′ = cos θ`, so the hypothesis fails; `x^⊥` has `x^⊥·x = 0`. |
| b/F02 (flat torus cited to no owner) | repaired | Conventions, lines 69–72: "the flat torus `FlatTorus Λ` of HardSphereDynamicsAndKineticLimits §1.3, with its quotient norm, its Borel σ-algebra and its measure"; §1.3 is on the *Needs* line of §3.1 and §§1.1–1.3 on that of §6.1. Opened on main: §1.3 defines `FlatTorus L` as `E ⧸ L` with these structures; covolume 2 for `2ℤ × ℤ` is its second Check. |
| a/C01 | repaired | §1.1, last Check: "a planar radial field here … In space a radial field … need not be a gradient: `(0, 0, x₁² + x₂²)` has curl `−2r e_θ`". |
| a/C02, b/C02 | repaired | §3.2, second Check: "(the item "Transport sign" of its Conventions and its §8.1, `W(t) = W⁰ ∘ T_{−t}`, for the free flow of its §3.4)"; both are in the supplier on main. |
| a/C03 | repaired | §2.3: "`cosh y + ε cos x ≥ cosh y − ε ≥ (1 − ε) cosh y`, so `|u_ε| ≤ … ≤ (1 + ε)/(1 − ε)`". |
| a/C04 | repaired | §5.1: "continuous in `(s, x)` and piecewise smooth: for a subdivision …, smooth in `(s, x)` on each `[s_{i−1}, s_i] × M`". Recorded as `corrected` in the repair's filed-text table; checked against that remark, no departure. |
| b/C01 | repaired | §4.2: "the reflections of the horizontal variables that preserve Λ". |
| b/C03 | repaired | §4.2: "CM25 taking the period cell `[0, H]^(d−1)` and OttoSeis2011 a cell of arbitrary size"; §4.3 likewise. |
| b/C04 | repaired | §2.1: the EHSX26 locator stands after the stream-function form. |
| b/C05 | repaired | §2.4: "When each `r a_k(r)` is locally integrable on the radii …, this says equivalently …"; `∇^⊥A(|x|) = A′(r)x^⊥/r = a(r)x^⊥`. Recorded as `corrected`; checked, no departure. |
| b/C06 | repaired | *Needs* of §3.2 and §5.1 cite `DifferentialGeometry §§3.5, 12.3 and 12.4` and `§§12.3 and 12.4`; the bold items exist on main. |
| b/C07 | repaired | §3.2: "`X(s, t, x)` is `TauCeti.timeDependentFlowOf u t s x`". At the pin the definition is `(flowOf (suspension X) (t − s) (s, x)).2`, initial time first; constant field: `x + (0 − t)c`. |
| b/C08 | repaired | §3.2 names `TauCeti.HasWeakLineDerivOn.norm_sq_sub_norm_sq_eq_of_gelfandDual`; it is in `TauCeti/Analysis/Sobolev/WeakDeriv/GelfandTriple.lean` with hypotheses `u ∈ L²(V)`, `u′ ∈ L²(V*)`, met since `uθ ∈ L²`. |
| b/C09 | repaired | §3.3: "with the force `f_λ(x, t) = λ³f(λx, λ²t)`"; energy terms each gain `λ^(2−d)`. |
| a/N01, b/N03 | settled (not actionable until the port); not raised again | The reason holds: the section check reads the suppliers as they are on main, where §§4.5, 9.7 and 10.6 do not exist yet. |
| a/N02, b/N04 | disputed with reasons that hold; not raised again | — |
| a/N03, b/N02, b/N01 | repaired | No "with this roadmap" clause remains; the References open with the sentence on arXiv locators. |

No repair introduced an error: each changed passage is in the adversarial table below.

## C01 — The Nusselt number of §4.4 is defined through an average that does not exist on the unbounded layer of §4.2

§4.2 allows `Λ = 0`, the unbounded layer `ℝ^(d−1) × [0, H]` (lines 991–993), and §4.4 defines `Nu` "for a
solution of §4.2" (line 1059) through the long-time horizontal average of §4.3, which is taken over "a
period cell C of the horizontal lattice" (line 1035). For `Λ = 0` there is no period cell and no `|C|`, so
a reader cannot tell whether `Nu` is undefined there or is meant as an average over growing boxes. The
filed text has the same shape (the average "on a horizontally periodic layer"), so this is a statement of
the domain, not a change: in §4.4, "for a solution of §4.2 on a horizontally periodic layer (Λ a lattice)".

## C02 — The comparison of the two Sobolev spaces on a flat torus in §3.4 uses a manifold structure that no cited section provides

The second fact of §3.4 (lines 846–849) says that on a flat torus the space of §3.1 and the space of a
square chart partition agree. The flat torus of this roadmap is `FlatTorus Λ` of
HardSphereDynamicsAndKineticLimits §1.3, a quotient group with a norm and a measure; that section gives it
no charts, and `TauCeti.SquareChartPartition` needs a compact boundaryless manifold. The provider exists at
the pin and is not named: `TauCeti/Geometry/Manifold/Riemannian/FlatTorus/Lattice.lean` gives the orbit
quotient of a Euclidean space by a discrete lattice its manifold structure and flat metric
(`Submodule.orbitRelQuotientMetric`), and `TauCeti/Geometry/Manifold/Riemannian/FlatTorus/Basic.lean` has
`TauCeti.FlatTorus n` for `ℤⁿ`. Name these in the fact and in the Tau Ceti contracts, and say that the
comparison is made after identifying the group quotient of §1.3 with that orbit quotient. (This answers the
question the first round left open; the mathematical content of the comparison is under "Not verifiable".)

## C03 — The unit added to IncompressibleFluids cites its §6.1 for the symbol `curl u` alone, which makes Layer 4 of that roadmap rest on Layer 6

The unit "Reynolds numbers" (`additions/reynolds-numbers.md`, lines 9 and 39) needs §6.1 only for
`ω = curl u` in ℝ³. IncompressibleFluids says of itself "Each layer rests on the ones before it and on the
cited suppliers" (its "How to read the build"), and its Layer 4 Dependencies paragraph reads "Layers 1–3;
PDE §6.1"; with the unit in place neither sentence describes Layer 4 any more. There is no cycle (§6.1
needs only §1.3). §4.3 of the same roadmap writes the planar vorticity `∂₁u₂ − ∂₂u₁` without citing §6.1;
the unit could do the same in space, writing the three components of `curl u` and dropping §6.1 from its
*Needs* line.

## N01 — Two forward pointers stand in the text without a place on the *Needs* line: the last Check of §1.1 points to §§1.3 and 2.4, and the definition of §4.1 to §4.2. Neither is used as a prerequisite; "(see §…)" or the mark "a Check" would say so.

## Headline theorems and padding

The headline facts are the four of the Summary: the elliptic form of the axisymmetric Biot–Savart kernel
(§1.4), the Liouville equation of the Kelvin–Stuart function (§2.3), the bound on the pairing kernel
(§6.1), the divergence of the Landau kernel (§6.4). All four are stated in `Suggested.lean` with the five
definitions they need and nothing else; the module docstring says that every headline is statable. None is
one tactic or one library lemma away (two are identities between integrals, one a second-order derivative
computation through `log`, `cosh` and `cos`, one a divergence of a matrix field through a composite with the
norm), none restates a definition, none mirrors a numerical Check. No statable headline is absent.

## Running table: Suggested.lean declarations

Context: no hypothesis is in a `variable` block (`variable {d : ℕ}` only, before Layer 6). The elaborated
types of the nine declarations as recorded at this head were compared with the README statements: no binder
is lost; nothing changed, since the file is unchanged from round 1.

| declaration | section and context | README | instances and values | result |
| --- | --- | --- | --- | --- |
| `axisymmetricBiotSavartKernel` (def) | Layer 1; `s : ℝ` | §1.4, F | midpoint rule, 20000 nodes: `F(1) = 0.3931751`, `F(100) = 0.00152510`, `F(0.01) = 2.3896130` | real body; agrees |
| `axisymmetricBiotSavartKernel_eq_legendre` | Layer 1; `{s}`, `0 < s` | §1.4 | right side at `s = 1, 100, 0.01`: `0.3931751`, `0.00152510`, `2.3896130`; substitution `a ↦ π/2 − a` gives `k[(2/k² − 1)K − (2/k²)E]`; `2/k = √(4 + s)`; pinned `legendreK k = ∫₀^(π/2)(1 − k² sin²θ)^(−1/2)` (modulus); parameter reading at `s = 1`: `−0.1770256` | true; agrees |
| `kelvinStuart` (def) | Layer 2 | §2.3 | `ε = 1/2`, origin: `log(1.5/√0.75) = log √3 = 0.549306` | real body; agrees |
| `neg_laplacian_kelvinStuart` | Layer 2; `0 ≤ ε`, `ε < 1`, every p | §2.3 | `FΔF − |∇F|² = cosh²y − ε²cos²x − sinh²y − ε²sin²x = 1 − ε²`; `ε = 0`: `−sech²y`; `ε = 1/2`, origin: both sides `−1/3`; argument of `log` at least `(1 − ε)/√(1 − ε²) > 0` | true; agrees |
| `halfAngleMoment` (def) | Layer 6; `{d}` | §6.1, Λ | `d = 3`, `B = r/4`: `(r/4)·2π·∫₋₁¹(1 − c)/2 dc = πr/2`; `d = 1`: mass only at `σ = −e`, value `B(r, −1)` | real body; agrees |
| `pairingKernel` (def) | Layer 6; `{d}` | §6.1, subtracted form | `v′ − v = (r/2)(σ − k̂)`; bracket `= (r/2)(cos θ − 1)∇φ·k̂ + R`; `d = 2`, `v = (1,0)`, `w = (−1,0)`, `φ = v₁v₂`: `±sin θ(cos θ − 1)`; `d = 1`, `σ = k̂`: bracket 0 | real body; agrees |
| `abs_pairingKernel_le` | Layer 6; measurable `B`, differentiable φ, `LipschitzWith M (fderiv φ)`, `v ≠ w`, `Λ ≠ ∞` | §6.1 | `|v′ − v|² = r² sin²(θ/2)`, `|R| ≤ (M/2)r² sin²(θ/2)`, first term `r sin²(θ/2)|∇φ·k̂|`; instance above: `2(1 − cos θ) ≥ |sin θ|(1 − cos θ)`; `d = 0`: no `v ≠ w`; non-integrable integrand: left side 0; `B = ∞` on a null set: `toReal` 0 | true in every `d`; agrees |
| `landauKernel` (def) | Layer 6; `{d}` | §6.4 | `z = 0`: 0; `a(z)z = α(|z|²z − |z|²z) = 0`; trace `(d − 1)α|z|²` | real body; agrees |
| `sum_fderiv_landauKernel` | Layer 6; `z ≠ 0`, α differentiable at `‖z‖` | §6.4 | α′ term `α′|z|⁻¹(|z|²z_i − z_i|z|²) = 0`; rest `α(2z_i − z_i − d z_i)`; `d = 1`: both sides 0; `d = 3`, `α = r^(−1.3)`, `z = (0.4, −0.7, 0.9)`: `(−0.625548, 1.094709, −1.407483)`; with `d` for `d − 1`: `−0.938322` | true; agrees |

## Running table: README targets (adversarial pass)

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| Conventions: rotation, bracket, two stream conventions | `ψ = |x|²/2`; `{x, y}`; `ψ = log cosh y` | `∇^⊥ψ = x^⊥`, `ω = 2`; 1; `(∂_yψ, −∂_xψ) = (tanh y, 0) = ∇^⊥(−ψ)` | holds | none |
| Conventions: σ- and ω-representations | `v = (1,0)`, `v_* = (−1,0)`, `ω = (1,−1)/√2` | `σ = k̂ − 2⟨k̂,ω⟩ω = (0,1)`; `σ_ω`: `v′ = (0,1)` both ways | holds | none |
| Conventions: Maxwellian; flat torus | `d = 1`, `ρ = 2`, `T = 1`; `2ℤ × ℤ` | `0.7978846`; covolume 2 | holds | none |
| 1.1 axisymmetric fields | `x`, `x^⊥`, constant `b`, `(0,0,r²)` | `(r,0)`, `(0,r)`; `−b ≠ b`; curl `−2r e_θ ≠ 0` | holds | N01 |
| 1.2 swirl | `ΓK₂`; Lamb–Oseen; `x^⊥` | `Γ/(2πr)`; circulation `Γ(1 − e^(−r²/(4νt)))`; centripetal `r` against `(u·∇)u = −x` | holds | none |
| 1.3 without swirl | strain; `(0,0,r²)`; reflection in `{x₂ = 0}` | `r⁻¹∂_r(r²) − 2 = 0`; `ω_θ = −2r`; `u(Sx) = −Su(x)` | holds | none |
| 1.4 Stokes stream function, F | `Ur²/2`; `s = 100`, `0.01`; weighted example; reduction of the 3D law | `ω_θ = 0`; `0.00152510` against `(π/2)10⁻³ = 0.00157080`, `2.389613` against `2.382027`; weighted integral `≤ 5/3`, `∫z^1.2/2 = ∞`; `(rr′/4π)∫₀^(2π) cos θ/|x − x′| dθ = (2π)⁻¹√(rr′)F(s)` with `θ = 2a` | holds | none |
| 1.5 point vortices | one vortex; pair; `Γ₂ = −Γ₁`; Hamiltonian; scaling | `(iΓ/2π)z/|z|²`; `ẇ = (i/2π)(Γ₁ + Γ₂)w/|w|²`; speed `|Γ₁|/(2πd)`; `∂H/∂y_j = Γ_j Re ż_j`; `λz(t/λ²)` solves | holds | none |
| 1.6 filaments | circle of radius `r₀` | impulse `½Γ·2πr₀² e₃`; GS24 orientation, `+x₃` for `Γ > 0` | holds | none |
| 1.7 Kelvin–Saffman | both forms; `Γ = 4π`, `r₀ = νt = 1`; integral | `0.5579658`; `V = 0.8283286`; `∫₀^t V = tV + Γt/(8πr₀)` | holds | none |
| 2.1 steady flows | restriction: `e₁`, `x^⊥` to the disc; `(−2y, 1)` on the strip; identity `(u·∇)u = ∇(|u|²/2) − Δψ∇ψ` | `cos θ ≠ 0`, 0; `(u·∇)u = (−2, 0)`, period `4π`, both sides of the strip identity `4π(y₂ − y₁)` | holds | none |
| 2.2 ideal MHD | planar form from the system; weak form by parts; `ψ = ty`; annulus; travelling `f(x − t)`; static equilibria | `u·∇φ = −{ψ,φ}`, `curl((B·∇)B) = {J,φ}`; signs `−∇^⊥ψ·∇η`, `+J∇^⊥φ·∇η` recovered; `∮G₁ = 2π`; `−2πc′`; `∫∫f′η − ∫∫f′η = 0`; `(B·∇)B = ∇(|B|²/2) + J∇φ` | holds | none |
| 2.3 Kelvin–Stuart | `ε = 1/2` at the origin; un-normalised function; `|y| → ∞`; velocity bound | `−1/3` both sides; `1/3` against `0.444444`; `log(1/(2√(1 − ε²)))`; bound 3 at `ε = 1/2` | holds | none |
| 2.4 locally radial | two discs; equivalent form; `|r − 1|⁻¹`; continuity argument on a circle meeting `∂U_k`; normalisation of pressures | `P′ = r(1 − r²)²`; `∇^⊥A = a x^⊥`; `∫r/|r − 1| = ∞`; `|a_k(ρ)|ρ = 0`; `P_k` constant on the disc where `w_k = 0` | holds | none |
| 2.5 Rayleigh operator | Couette; `k = 1` on `[0,1]`; linearisation; whole line | multiplication by y; `0.0919997`; `∂_tω_k + ik(uω_k − u″ψ_k) = 0`; multiplier `−(k² + η²)⁻¹`, norm `1/k²` | holds | none |
| 2.6 inviscid damping | Couette, `e^(−y²)`; Kelvin–Stuart | `ω̂₁(0,η) = √π e^(−η²/4)`, `‖ω₁‖ = (π/2)^(1/4)`; `ψ_ε − ψ₀ = ε cos x/cosh y + O(ε²)`, `U^y ∈ L²`, nonzero | holds | none |
| 3.1 Sobolev norms | `e^(2πix)`, `s = 1`; `2πξ = (1,1)`, `k = 2`; pinned weight | `40.47842` against 2; 6 and 9; pinned `MemSobolev` multiplies by `(1 + ‖n‖²)^(s/2)` | holds | none |
| 3.2 transport, advection–diffusion | shear; constant `c`; flow order; energy identity | `(x − tU(y), y)`; `φ₀(· − tc)`; `timeDependentFlowOf c t 0 x = x − tc`; `∂_tθ ∈ L²H⁻¹`, `∫u·∇(θ²) = 0` | holds | none |
| 3.3 Leray–Hopf on tori | mode `a ⊥ ξ`; scaling `λ`; constant test fields | `(u·∇)u = 0`; momentum `λ³`, energy `λ^(2−d)`; mean changes by `∫∫f` | holds | none |
| 3.4 exponential mixing | shear, `sin 2πy`; universal `s′ = 0`; interpolation; CR26 Theorem 1.2 read | stationary; `‖e‖_{H^(−s)} > 0`; rate `γs/s₁`; `H^(−1)` against `L²` data with a deterministic rate, prefactor depending on the datum | holds | C02 |
| 3.5 anomalous dissipation | `u = 0`; Lipschitz u; `θ_in = H` | `κT‖∇θ_in‖²`; factor `e^(2‖∇u‖T)`; `‖(θ − H)(T)‖² + 2κ∫‖∇θ‖² = 2κ∫∫∇θ·∇H` | holds | none |
| 3.6 Batchelor law | `|k|⁻²`; dyadic field; cubes; `u = 0`; shear `sin y`, `φ₀ = sin x` | `2π log N + O(1)`; `≍ log N`; `log(√d N) ≤ 2 log N`; `‖Πφ₀‖² + t‖g‖²`; `J₀(t)²‖φ₀‖² + t‖g‖²` | holds | none |
| 4.1 Rayleigh, Prandtl | rescaling `(a, b, c)`; nondimensionalisation | `(a/b²)(1/c)(c)(a³)/(a⁴/b²) = 1`; each term over `νκ/d³` | holds | none |
| 4.2 Rayleigh–Bénard | conduction; height-H rescaling; elimination of p | `∇p = Ra(1 − x_d)e_d`; `H³`, `H²`; `Δ²u_d = −RaΔ′T` | holds | none |
| 4.3 long-time average | `sin(log(1 + t))`, `t₀ = 10⁵` | `−0.6818597`; limsup `√2/2` | holds | none |
| 4.4 Nusselt number | conduction, both conventions; rescaling; `Λ = 0` | 1; `1/H`, `Nu_phys = 1`; factor H; no period cell | holds where defined | C01 |
| 5.1 L² distance | circle; disc half turn; concatenation | `|a|√(2π)`; `3.937402` against `2.506628`; continuous at the junction | holds | none |
| 6.1 collision operator | hard spheres `d = 3` at the README's `v`, `v_*`, φ; Jacobian; `θ⁻²`; level-set mean | `∫Bφ(v′)dσ = 1.83743` in the σ-form and `1.83744` in the ω-form (grid of 200 × 400), `K_φ = 0.13501` in both; `2^(d−1)cos^(d−2)α`; `∫θ⁻²|cos θ sin θ| = ∞`; `−sin²(θ/2)(v − v_*)` | holds | none |
| 6.2 homogeneous equation | Maxwellian integrability; converse | `∫₀ r^(d−a) dr < ∞` iff `a < d + 1`; row of round 1 above | holds | none |
| 6.3 momentum transfer | `θ^(−2−2s)`; Rutherford; `(1 + c)⁻¹`; `α ≡ 0` | `θ^(1−2s)`; `θ⁻¹`; `∫(1 − c) < ∞`, `∫(1 − c)/(2(1 + c)) = ∞`; `Λ ≡ 0` | holds | none |
| 6.4 Landau kernel | as in the Lean table | as there | holds | none |
| 6.5 linearised operator | Maxwellian; adjoint | `L_tM = 0`; `K_ψ(v,v_*) + K_ψ(v_*,v) = ∫BΔψ dσ` | holds | none |
| 6.6 Boltzmann–Langevin | reversed adjoint family; adjoint equation | `V(a,c)V(c,b) = [U(T−b,T−c)U(T−c,T−a)]* = V(a,b)`; `∂_sU* = −L_s^*U*`, as BGSS23 (6.1.2) | holds | none |
| 6.7 tilted equation | derivative of `H(φ, p)` | `½∫φφ_*e^(Δp)Δ(δp) = ∫δp[φ′φ′_*e^(−Δp) − φφ_*e^(Δp)]` | holds | none |
| 6.8 Landau equation | weak form; `φ = |v|²`; Coulomb | `a:∇²φ + 2b·∇φ`; `2 tr a + 2b·z = 0`; `div b = −8πδ₀`, `∂_ij|z| = a_ij(z)` | holds | none |
| unit: Reynolds numbers | units `(a, b)`; `b = 1`; Lamb–Oseen | every term `a/b²`; viscous term `a⁻¹` against `a`; `0.221199`, `0.0352049` | holds | C03 |
| unit: Maxwellians of every mass | `M_{1,0} + M_{2,0}`, `d = 2`; second moment | `0.2136320 × 0.4774648 = 0.1020018` against `0.1004983`; `2(1 + 3/2) = 5` | holds | none |
| unit: collision increments | `v = (1,0)`, `w = 0`, `ω = (1,1)/√2`; weak form; loss rate | `σ_ω = ((½,−½),(½,½))`, increment of `v₁²` is `−½`; `¼ + ¼ = ½` after Θ; `ω_{d−1}∫|w − v₁|h` | holds | none |

## Supplier citations

Main and the open head of FluidInterfacesAndBoundaryLayersDictionary are at the commits of round 1, where
both passes opened every cited section. This round each cited heading was located again, and the sections
marked "opened" were read again in full.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | CompressibleEulerEquations §§1.2 and 1.3 | yes, main | yes (isometry invariance) | Check only |
| 1.1, 1.3, 1.6, 2.1, 2.2, 2.4, 5.1 | IncompressibleFluids §6.1 | yes, main; opened | yes: vorticity in dimensions 2 and 3, classical Euler solutions, two-time flow with `det = 1` | |
| 1.2 | IncompressibleFluids §§4.3 and 6.2; CompressibleEulerEquations §1.2 | yes, main; §4.3 opened | yes: the Lamb–Oseen velocity in the form used | |
| 1.4, 1.5 | IncompressibleFluids §6.2; EllipticIntegrals §1.1 | yes, main | yes; pinned `legendreK`, `legendreEc` opened | |
| 1.7 | IncompressibleFluids Layer 4 (the unit "Reynolds numbers", §4.5) | layer on main; unit in the package; id 4.5 free (4.4 is the last) | yes: `Re_Γ = Γ/ν` with Γ the total circulation | |
| 2.1 | FluidInterfacesAndBoundaryLayersDictionary §§1.1, 1.2, 2.1, 2.2 and 6.1 | yes, open head | yes ("the periodic plane" is in §1.1) | |
| 2.2 | FluidInterfacesAndBoundaryLayersDictionary §1.1; QuasilinearHyperbolicSystems §5.3 | yes | yes | second is a Check |
| 2.3 | FluidInterfacesAndBoundaryLayersDictionary §§1.1 and 6.1 | yes, open head | yes | |
| 2.4 | FluidInterfacesAndBoundaryLayersDictionary §2.1 | yes, open head | yes | |
| 2.5 | FluidInterfacesAndBoundaryLayersDictionary §§1.1, 1.2 and 2.2; PDE §4.2 | yes | yes | |
| 2.6 | FluidInterfacesAndBoundaryLayersDictionary §§1.1, 1.2, 2.1 and 2.2 | yes, open head | yes | |
| 3.1 | HardSphereDynamicsAndKineticLimits §1.3; CompressibleEulerEquations §4.1 | yes, main; §1.3 opened | yes: `FlatTorus L`, norm, Borel σ-algebra, measure, covolume | C02 for the manifold structure |
| 3.2 | IncompressibleFluids §1.1; DifferentialGeometry §§3.5, 12.3 and 12.4; HardSphereDynamicsAndKineticLimits §§3.4 and 8.1 | yes, main; Conventions "Transport sign" opened | yes | last is a Check |
| 3.3 | IncompressibleFluids §4.1 | yes, main | yes | |
| 3.4 | ClassicalErgodicTheory §3.6 | yes, main | yes: `IsExponentiallyMixing μ θ` | Check only |
| 3.6 | HilbertTransformAndLittlewoodPaleyTheory §§3.1 and 3.2; StochasticCalculus §1.1 | yes, main | yes | first is a Check |
| 4.1, 4.2 | IncompressibleFluids Conventions | yes, main; opened | yes: the equations, classical solutions, scaling for `f = 0` | |
| 4.2 | FluidInterfacesAndBoundaryLayersDictionary §§1.1, 1.3 and 2.4; EllipticSystemsAndElasticity §10.1 | yes | yes | |
| 5.1 | GeometricTopology §3.1; DifferentialGeometry §§12.3 and 12.4; OptimalTransport §§5.9 and 7.4 | yes, main | yes | last is a Check |
| 6.1 | HardSphereDynamicsAndKineticLimits §§1.1–1.3, 2.1, 2.2 and 10.2; Layers 9 and 10 (units §§9.7, 10.6) | yes, main; §§2.1, 2.2, 10.2 opened; ids 9.7 and 10.6 free (9.6 and 10.5 are the last) | yes: `σ_ω`, Θ and the swap, kernel `⟨w − v, ω⟩₊`, the `¼` weak form | |
| 6.2 | HardSphereDynamicsAndKineticLimits §§10.2 and 10.3; Layer 9 (unit §9.7) | yes, main; §10.3 opened | yes: Gaussian bound on `[0, T]`, "Initial value" | |
| 6.3 | HardSphereDynamicsAndKineticLimits §2.2 | yes, main; opened | yes: the sphere measure | |
| 6.5, 6.7 | HardSphereDynamicsAndKineticLimits §§2.1, 3.4, 10.2 and 10.3; Layer 10 (unit §10.6) | yes | yes (`Q ≡ 0` in dimension 1 is a Check of §10.3) | |
| 6.6 | HardSphereDynamicsAndKineticLimits Layer 10 (unit §10.6); ExponentialIntegrators §1.1; WienerChaosAndMalliavinCalculus §1.1 | yes | yes: `IsEvolutionFamily` with `U t r ∘ U r s = U t s` | |
| 6.8 | HardSphereDynamicsAndKineticLimits §9.1; Layer 9 (unit §9.7) | yes, main; §9.1 opened | yes | |
| unit §4.5 | IncompressibleFluids Conventions, §§4.3 and 6.1 | yes, main; opened | yes | C03 |
| unit §9.7 | HardSphereDynamicsAndKineticLimits §§2.1 and 9.1 | yes, main; opened | yes | |
| unit §10.6 | HardSphereDynamicsAndKineticLimits §§2.1, 2.2 and 10.2 | yes, main; opened | yes; its two source locators, BGSS2023 (1.2.2) and (1.3.6), are given by the supplier's §10.2 and by this README's §6.6 | |

## Dependency and section checks

Dependency check on the README at this head against the merge order:

    depcheck: 108 roadmaps, 494 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line. Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: FluidInterfacesAndBoundaryLayersDictionary (#6530 at 892af34)
    sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

The two citations the tools find nowhere, HardSphereDynamicsAndKineticLimits §9.7 and §10.6, are the units
this package adds.

## Copyright, licences and scope

Wording: 11 passages were set beside the sources at their locators: §3.4 (definition, fourth and fifth
Checks) and §3.6 (definition) beside CR26 lines 31–37, 43–58, 66–71 and 97–102; §1.6, §1.7 and the
smoothness sentence of §1.4 beside GS24 lines 37–49, 52–96 and 378–381; the third Check of §6.2 beside MW99
lines 104–114; §3.2 and §3.5 beside JS24 lines 52–78; §2.3 and the docstring of `kelvinStuart` beside LLZ26
lines 99–107; §6.6 beside BGSS23 lines 3464–3470. The longest shared runs are "conserves mass, momentum and
energy" (MW99 line 113–114, five words) and "exhibits anomalous dissipation if" (JS24 line 69, four words),
both standard. No table, figure or list of examples is taken over.

Arrangement: GS24 has the largest share, 17 of 122 locator mentions. Its sections are 1 (introduction), 2
(cylindrical coordinates, self-similar variables, approximate solution, stability), 3 (construction) and 4
(energy estimates). Layer 1 has seven sections of which three draw on GS24's introduction and Section 2.1
and the others on CCSV26 and HHM25; no run of sections maps onto a run of GS24's.

Reuse: no declaration of `Suggested.lean` was found to agree in name, binders and statement with a public
formalisation.

Source independence: 11 passages compared with 6 sources (CR26, GS24, MW99, JS24, LLZ26, BGSS23), none shared beyond formulas and runs of at most six forced words; largest share GS24, 17 of 122 locator mentions; contents compared with GS24 (Sections 1 to 4): independent.

Research link: The sections are the definitions in which GS24, HHM25, CCSV26, EHSX26, EFRS25, LLZ26, MZ24, CR26, JS24, CM25 and OttoSeis2011, ISV26, GuillenSilvestre2025 and BGSS23 state their main theorems (2011 to 2026), as the README's "Downstream consumers" lists section by section; it rests on the README and on the theorem statements read in CR26, GS24, JS24 and MW99.

Scope: mainstream mathematics — analysis of fluid and kinetic equations. Headline notions are stated in Ann. of Math. 198 (2023) and 199 (2024), Invent. Math. 237 to 245, Duke Math. J. 174 and 175, Acta Math. 234, J. Math. Phys. 52, Ann. Inst. Fourier 16; venues taken from the filed DOIs, MW99's read in its own running head; JS24 and Villani25 are preprints beside refereed ISV26 and CR26.

## Verified sound

- Declarations read: 9 of 9 in `Suggested.lean` (4 theorems, 5 definitions), with their docstrings and the
  module docstring; no `set_option`, no `lemma`, no sorry'd data, no `#check`; four imports of single
  modules.
- Targets read: 32 of 32 sections, the Conventions, the consumers, the scope, the contracts and the
  References; the three units under `additions/` and `additions.json`.
- Locators verified in the cached texts this round: 27 (CR26 9, GS24 6, MW99 2, BGSS23 5, Villani25 5), none
  wrong; among them GS24's sentence on smoothness through the axis (GS24 lines 378–381, on its page 8), which
  round 1 had not located.
- Checks tested: the 144 Check bullets of the README and the 10 of the units were read against the
  definitions and facts of their sections; the numerical ones were recomputed (`0.3931751`, `−0.1770256`,
  `0.00152510`, `2.3896130`, `0.8283286`, `0.5579658`, `1.83743`, `−0.6818597`, `0.0352049`, `0.1020018`,
  `0.1004983`, `3.937402`, `0.0919997`, `40.47842`, the Landau divergence); none false, none vacuous.
- Sibling citations checked: every cross-roadmap citation of the 32 *Needs* lines and of the three units,
  in 16 roadmaps (table above).
- Pinned declarations opened this round: `TauCeti.Real.legendreK`, `legendreEc`,
  `TauCeti.UnitAddTorus.MemSobolev`, `TauCeti.timeDependentFlowOf`,
  `TauCeti.HasWeakLineDerivOn.norm_sq_sub_norm_sq_eq_of_gelfandDual`,
  `TauCeti.SquareChartPartition.sobolevSpace`, `exists_norm_ofMemSobolev_le`,
  `TauCeti.exists_squareChartPartition`, `MeasureTheory.Lp.fourierTransformₗᵢ`; each is in the file the
  contracts name and says what the README says of it. `TauCeti.Diff` and `TauCeti.riemannianVolume` were
  located in their files; their hypotheses on the boundary were not read.
- Ownership against main and the open roadmap pull requests, by object: Nusselt number, Kelvin–Stuart,
  point-vortex system, Landau kernel, Batchelor law, Rayleigh operator, anomalous dissipation,
  Boltzmann–Langevin: no other roadmap states them. "Reynolds number" occurs elsewhere only as a phrase
  (zero-Reynolds-number flows), "inviscid damping" only in the consumer list of
  FluidInterfacesAndBoundaryLayersDictionary. No other open pull request changes this roadmap or adds the
  ids 4.5, 9.7 or 10.6 to the suppliers.
- The pull request changes only the package folder (README, `Suggested.lean`, the additions, the manifest
  and the reports).
- Filed text: 31 sections compared (29 definitions, "Builds on", "Rules", board issue 41462); departures: none
  (the two rows `corrected` after round 1, for the paths of the L² distance and the equivalent form of a
  locally radial flow, were checked against their remarks; the filed citations of two roadmaps that may not
  be cited or are in no merge order stay as the package's report records them).

## Not verifiable

- The second fact of §3.4, that on a flat torus the square-chart Sobolev space and §3.1's sequence space
  have the same elements with equivalent norms: both are characterised by local `H^s` regularity
  (`TauCeti.SquareChartPartition.memSobolev_iff_forall_isLocallySobolevAt` on one side), but the comparison
  of a space of functionals on bundle tests with a sequence space was not carried out here.
- The journal numbering: locators were checked in the arXiv or preprint texts the manifest names, except
  MW99 and Arnold1966, which are the journal versions.
- LLZ26, CM25 and Villani25 are read by OCR; equation numbers are legible, some displays are not.
- Venues were not read on publishers' pages.

## Source issues

- **Misprint** in CR26 at Corollary 1.4, p. 3: the source says the limits of the truncated second moment lie between multiples of the first power of the L² norm of the forcing times log N; it should be the squared norm, the middle term being quadratic in the forcing; affects a stated result.

## For the human reviewers

- Licence: JS24 (arXiv 2409.03599) and Villani25 (lecture notes, arXiv 2501.00925) are recorded without a journal in the References; Villani25 is the locator of the bound of §6.1, whose notions ISV26 also states.
- Licence: OttoSeis2011 was read from the authors' institute preprint server, which `sources.toml` classes "institutional"; the README cites J. Math. Phys. 52.
- Not tested: journal venues were taken from the filed DOIs and not read on publishers' pages.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ec31eded36b79543dc1dd4711f67e3fbb7058a07", "job": "RT-FluidMechanicsAndKineticTheoryDictionary~2a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
