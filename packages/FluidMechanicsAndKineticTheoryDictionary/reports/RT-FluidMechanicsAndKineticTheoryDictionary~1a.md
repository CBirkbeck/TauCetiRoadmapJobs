<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44264#issuecomment-8016387871 -->
Red team round 1 pass a (claude) of 89744e7

Verdict: needs_changes

**Source independence:** 29 passages compared with 16 sources, none shared beyond five forced words; largest share GS24, 18 of 132 locators; contents compared with GS24: independent.

**Research link:** The sections are the definitions in which GS24, HHM25, CCSV26, EHSX26, EFRS25, LLZ26, MZ24, CR26, JS24, CM25, ISV26, GuillenSilvestre2025 and BGSS23 state their main theorems (2023–2026), as the README's Downstream consumers lists section by section; it rests on the README and on the theorem statements read in those texts.

**Scope:** mainstream mathematics — fluid PDE and kinetic theory; the notions are stated in Ann. of Math. 198 and 199, Invent. Math. 237–245, Duke Math. J. 174–175, Acta Math. 234, J. Math. Phys. 52, Ann. Inst. Fourier 16; venues read from the DOIs of the manifest, not on publishers' pages; JS24 and Villani25 are arXiv preprints, beside refereed ISV26 and CR26.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The filed sentence "the converse fails: a weak solution need not be Gaussian-bounded" is not carried

   The filed text, in its entry "Boltzmann equation" of Layer 5 (board issue 41462), ends its Check 3 with the sentence that the converse of "a nonnegative x-independent mild solution is a weak solution" fails, because a weak solution need not be Gaussian-bounded. The third Check of §6.2 (README line 1230) carries the direct implication and stops there; the sentence appears nowhere in the README. The package's own filed-text table records the entry as "same" and adds that the sentence is "not a Check (it needs an existence theorem), as in the design", so the omission is deliberate, but a filed statement that is true may not be dropped: the filed rule on Checks removes only one "that turns out false or empty". A reader of §6.2 is left without the one remark that says the two solution classes are different and not merely differently presented.

   The smallest repair is one sentence at the end of that Check, carried as the README already carries Arnold's theorem in §5.1 (recalled, not stated): the converse fails, since the definition of a weak solution asks only `f ∈ L^∞([0, T); L¹₂)` and the stated integrability, with no Gaussian bound, and weak solutions of the hard-sphere equation with data in `L¹₂` that are not Gaussian-bounded exist by the Cauchy theory, which this roadmap leaves to its consumer. If a locator for that existence statement is wanted, it must be one the repair opens; without one, the sentence says that existence is recalled and not stated here.

2. **F02** (P2) In the unit added to IncompressibleFluids, the circulation Γ of a vortex is "the line integral round a closed curve encircling its core", which is not one number for the unit's own example

   The unit `additions/reynolds-numbers.md` defines the circulation Reynolds number `Γ/ν` with Γ "the line integral `∮_γ u·dx` of the velocity round a closed curve γ encircling its core" (lines 4–5). Its first Check then computes that line integral for the Lamb–Oseen vortex round the circle of radius r as `Γ(1 − e^{−r²/(4νt)})` (lines 21–22): at `r = √(νt)` it is `0.2212 Γ`, at `r = 4√(νt)` it is `0.9817 Γ`. So for a viscous vortex the defining line integral depends on the curve, the number `Re_Γ` is not determined by the definition, and the only vortices for which it is are the singular ones (a point vortex, a filament). §1.7 of this roadmap uses `Re = Γ/ν` for the ring of GS24, where Γ is the strength of the initial filament, the total circulation.

   The smallest repair is in the defining sentence: Γ is the total circulation of the vortex, the integral of the scalar vorticity over the plane (for an axisymmetric ring, of `ω_θ` over the meridian half-plane), equivalently the limit of `∮ u·dx` over circles of radius `r → ∞` about the core; for a vortex filament `Γδ_C` it is the strength Γ. Tested on the instance above: the limit of `Γ(1 − e^{−r²/(4νt)})` is Γ at every time, and the Check's sentence "which tends to Γ as r → ∞" then is the definition evaluated, with the multiple `0.035205` unchanged.

3. **F03** (P2) The last Check of §3.6 asserts `φ_t = φ₀ + g B_t` "for `u = 0` (or a shear, §3.4)"; for a shear the formula is false

   In the last Check of §3.6 (README lines 913–914) the forced scalar is said to be `φ_t = φ₀ + g B_t`, with `E‖Π_{≤N} φ_t‖² = ‖Π_{≤N} φ₀‖² + t‖g‖²`, for `u = 0` "or a shear". By the section's own solution formula, `φ_t = φ₀ ∘ X(0, t, ·) + ∫₀^t g ∘ X(s, t, ·) dB_s`, and for the shear `(U(y), 0)` only the second term simplifies (`g = sin y` is constant along the flow). Take `U(y) = sin y` and `φ₀ = sin x` on `(ℝ/2πℤ)²`: then `φ₀ ∘ X(0, t, ·) = sin(x − t sin y) = Σ_n J_n(t) sin(x − ny)`, which is not `φ₀`, and `‖Π_{≤1}(φ₀ ∘ X(0, t, ·))‖² = J₀(t)² ‖φ₀‖²`, which is not `‖Π_{≤1} φ₀‖²`. The conclusion of the Check (the projection grows like `t‖g‖²`, so the law fails) is true for the shear as well, since the first term is bounded by `‖φ₀‖²`.

   The smallest repair: state the formula for `u = 0`, and for a shear write `φ_t = φ₀ ∘ X(0, t, ·) + g B_t`, so that `E‖Π_{≤N} φ_t‖² ≥ t‖Π_{≤N} g‖² = t‖g‖²` for `N ≥ 1`. On the instance above, at `N = 1`, the left side is `J₀(t)²‖φ₀‖² + t‖g‖²`, which is at least `t‖g‖²`.

**Summary.** Three findings (all P2), four small corrections and three format notes. The mathematics of the 32 targets, of the four Lean statements and of the three supplier units was recomputed and is sound apart from the three points below: one filed sentence is not carried, one supplier definition does not determine its number, and one parenthesis of a Check asserts a false formula. Every supplier section and pinned declaration cited exists and states what is used.

## C01 — The Check of §1.1 on the two uses of "radial" is true in the plane only

§1.1 calls a field radial when `u_θ = 0` (line 104), in the plane and in space alike, and its last Check (lines 131–132) says a radial field "here, `u = u_r(r) e_r`, is the gradient of the radial function `∫₀^r u_r`". In space a field with `u_θ = 0` is `u_r(r, z) e_r + u_z(r, z) e_z`, and it need not be a gradient: `(0, 0, x₁² + x₂²)` has curl `−2r e_θ` by the second Check of §1.3. Add "in the plane" to the definition of radial or to the Check.

## C02 — The Check of §3.2 on the direction of the flow cites HardSphereDynamicsAndKineticLimits §3.4 for a sign that its Conventions and §8.1 state

§3.4 of `TauCetiRoadmap/HardSphereDynamicsAndKineticLimits/README.md` defines the free flow `S_t(X, V) = (X + π(tV), V)`; the convention that a density is transported as `W(t) = W⁰ ∘ T_{−t}`, with the witness `W(t)(x, v) = W⁰(x − tv, v)`, is the item "Transport sign" of its Conventions and the definition of its §8.1. The Check (README lines 755–757) compares `φ_t = φ₀ ∘ X(0, t, ·)` with that convention, so it should cite the Conventions or §8.1 beside §3.4, and the *Needs* line and the Dependencies paragraph with it.

## C03 — The reason given in §2.3 for the boundedness of the Kelvin–Stuart velocity does not give it

Line 512 says `u_ε = (sinh y, ε sin x)/(cosh y + ε cos x)` is bounded, "the denominator being at least `1 − ε`". The numerator `sinh y` is unbounded, so that lower bound alone gives nothing. The bound that does: `cosh y + ε cos x ≥ cosh y − ε ≥ (1 − ε) cosh y`, hence `|u_ε| ≤ (1 + ε)/(1 − ε)`.

## C04 — "Jointly smooth in (s, x) and piecewise C¹ in s" in §5.1 names two incompatible regularities for one path

A family jointly smooth in `(s, x)` is smooth in s, so "piecewise `C¹` in s" adds nothing, and a path with a corner in s (a concatenation, used for the triangle inequality on line 1078) is not jointly smooth. The wording is the filed one; the precise statement is presumably: continuous in `(s, x)`, and smooth in `(s, x)` on each interval of a finite subdivision of `[0, 1]`. With that reading the concatenation of two paths is a path, as the triangle inequality needs.

## N01 — The *Needs* lines cite whole layers where one unit is used

The *Needs* lines of §§1.7, 6.1, 6.2, 6.5, 6.6, 6.7 and 6.8 cite "IncompressibleFluids Layer 4 (its section on Reynolds numbers)" and "HardSphereDynamicsAndKineticLimits Layer 9 / Layer 10 (its section on …)" while the Dependencies paragraphs, the Conventions and the supplier contracts cite §4.5, §9.7 and §10.6; the *Needs* lines of §§3.2 and 5.1 cite DifferentialGeometry Layers 3 and 12 where the text uses items 3.5, 12.3 and 12.4. Once the three units are in their suppliers, the *Needs* lines would cite the section ids as the rest of the README does.

## N02 — The heading of the unit added to IncompressibleFluids carries no label

The headings of IncompressibleFluids carry the identifiers of its Conventions paragraph "Labels" (`### 4.4 Weak–strong uniqueness (W15)`), which lists W12–W15 for Layer 4; `### 4.5 Reynolds numbers` has none. Harmless for citations by section number; a reader of that paragraph will look for one.

## N03 — "Gains with this roadmap" and "written with this roadmap" describe how the text came about

The Summary (lines 34 and 38), the boundaries with IncompressibleFluids and HardSphereDynamicsAndKineticLimits in Scope and ownership (lines 1503–1504 and 1514–1516) and the supplier contracts (lines 1608 and 1631) say which supplier sections were written together with this roadmap. After the merge those sections are simply sections of their roadmaps; the sentences would read as well without the clause.

## Headline theorems and padding

The README's headline facts are the four of its Summary: the elliptic form of the axisymmetric Biot–Savart kernel (§1.4), the Liouville equation for the Kelvin–Stuart function (§2.3), the bound on the pairing kernel (§6.1), the divergence of the Landau kernel (§6.4). All four are stated in `Suggested.lean`, with the five definitions they need and nothing else; the module docstring says that no headline is unstatable. None follows by one tactic or one library lemma (each is a computation with an integral or a derivative), none restates a definition, none mirrors a numerical Check. No statable headline is absent: the other 28 sections are definitions whose carriers (solution concepts, operators on function spaces, Gaussian processes) the docstring names as README targets.

## Running table: Suggested.lean declarations

| declaration | context | README | instances and values | result |
| --- | --- | --- | --- | --- |
| `axisymmetricBiotSavartKernel` (def) | none; `s : ℝ` | §1.4, F | `s = 1`: 0.393175; `s = 100`: 0.001525; `s = 0.01`: 2.389613 (midpoint rule, 20000 nodes) | real body, agrees |
| `axisymmetricBiotSavartKernel_eq_legendre` | `{s}`, `0 < s` | §1.4 | right side at `s = 1, 100, 0.01`: 0.393175, 0.001525, 2.389613; `2/k = √(4+s)`, `k = 2/√(4+s) ∈ (0,1)`; pinned `legendreK`, `legendreEc` take the modulus (integrand `(1 − k² sin²θ)^(∓1/2)`); parameter reading at `s = 1` gives −0.177026 | true; agrees |
| `kelvinStuart` (def) | none | §2.3 | `ε = 1/2`, `(0,0)`: `log √3 = 0.549306` | real body, agrees |
| `neg_laplacian_kelvinStuart` | `0 ≤ ε`, `ε < 1`, all p | §2.3 | `FΔF − norm(∇F)² = 1 − ε²`; `ε = 1/2`, `(0,0)`: both sides −1/3; `ε = 0`: `−1/cosh²y`; argument of log ≥ `(1 − ε)/√(1 − ε²) > 0` | true; agrees |
| `halfAngleMoment` (def) | `{d}`; no hypothesis lost | §6.1, Λ | `d = 1`: mass on `σ = −e` only, value `B(r, −1)`; `(1 − ⟨e,σ⟩)/2 = sin²(θ/2)` | agrees |
| `pairingKernel` (def) | `{d}` | §6.1, subtracted form | `d = 2`, `v = (1,0)`, `w = (−1,0)`, `φ = v₁v₂`: bracket `±sin θ (cos θ − 1)`; `d = 1`: `B(r,−1)(φ(w) − φ(v))` | agrees |
| `abs_pairingKernel_le` | `{d}`, measurable B, differentiable φ, `LipschitzWith M (fderiv φ)`, `v ≠ w`, Λ finite | §6.1 | pointwise: bracket ≤ `(norm(∇φ) r + M r²/2) sin²(θ/2)` from `norm(v′ − v)² = r² sin²(θ/2)`; `d = 0`: no `v ≠ w`; `d = 1`: `abs(φ(w) − φ(v)) ≤ norm(φ′(v)) r + M r²/2`; non-integrable integrand: left side 0; `B = ∞` at `σ = k̂` in `d = 1`: bracket 0 there | true; agrees ("in every dimension") |
| `landauKernel` (def) | `{d}` | §6.4 | `z = 0`: 0; `a(z)z = 0`; trace `(d − 1) α norm(z)²` | agrees |
| `sum_fderiv_landauKernel` | `{d}`, `z ≠ 0`, α differentiable at `norm z` | §6.4 | α′ term: `norm(z)² z_i − z_i norm(z)² = 0`; rest `2z_i − z_i − d z_i`; `d = 1`: both sides 0; `d = 3`, `α = r^(−1.3)`, `z = (0.4, −0.7, 0.9)`: `(−0.62554, 1.09470, −1.40747)`, with d for d − 1: −0.93832 | true; agrees |

The elaborated types of the nine declarations (as the worker recorded them at this head) were compared with these statements: no binder is lost, and `d` is carried implicitly by every Layer 6 declaration.

## Running table: README targets (adversarial pass)

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| Conventions: rotation, bracket | `ψ = norm(x)²/2`; `{x, y}` | `∇^⊥ψ = x^⊥`, `ω = 2 = Δψ`; 1 | holds | none |
| Conventions: σ- and ω-representation | `v = (1,0)`, `v_* = (−1,0)`, `σ = (0,1)`, `ω = (1,−1)/√2` | `v′ = (0,1)` both ways; `σ = k̂ − 2⟨k̂,ω⟩ω = (0,1)` | holds | none |
| Conventions: Maxwellian | `d = 1`, `ρ = 2`, `T = 1` | `2/√(2π) = 0.797885` | holds | none |
| 1.1 axisymmetric fields | `x^⊥`, `x`, constant b with `R = −I`; `div x = 2`, `ω(x^⊥) = 2` | `(0, r)`, `(r, 0)`; `b ≠ −b`; formulas give 2, 0 and 0, 2 | holds | C01 (radial in space) |
| 1.2 swirl | `Γ K₂`; Lamb–Oseen; swirl equation | `u_θ = Γ/(2πr)`; circulation `Γ(1 − e^{−r²/(4νt)})`; CCSV26 (1.7b) | holds | none |
| 1.3 without swirl | `(x₁, x₂, −2x₃)`; `(0, 0, r²)` | divergence `2 − 2 = 0`; curl `(2x₂, −2x₁, 0) = −2r e_θ = (∂_z u_r − ∂_r u_z) e_θ` | holds | none |
| 1.4 Stokes stream function, F | `ψ = Ur²/2`; `curl(r⁻¹ψ e_θ)`; `s = 1, 100, 0.01`; weighted counterexample | `ω_θ = 0`; `(−ψ_z/r, ψ_r/r)`; F as in the Lean table, asymptotes 0.0015708 and 2.38203; weighted integral ≤ 5/3, `∫ r dr dz = ∞`, `∫ norm(y)⁻² = ∞` | holds | none |
| 1.5 point vortices | one vortex; two vortices; `Γ₂ = −Γ₁`; `N = 4` symmetric | `(iΓ/2π) z/norm(z)² = Γ K₂`; `ẇ = (i/2π)(Γ₁+Γ₂) w/norm(w)²`; speed `norm(Γ₁)/(2πd)`; coefficient `(i/2π)π = i/2`, HHM25 (1.2) | holds | none |
| 1.6 filament | circle of radius r₀ | impulse `½ r₀² · 2π e₃ = π r₀² e₃` times Γ | holds | none |
| 1.7 Kelvin–Saffman | both forms; `∫₀^t V`; `Γ = 4π`, `r₀ = νt = 1` | constants `(3/2) log 2 + (1 − γ_E)/2` and `log 2 + ½(1 − γ_E + log 2)` equal; `tV(t) + Γt/(8πr₀)`; 0.8283 | holds | none |
| 2.1 steady flows, stream form | `(−2y, 1)` on the strip; flow past a disc; `e₁` on the disc | vorticity 2, `(u·∇)u = (−2, 0)`, period 4π, strip identity `4π(y₂ − y₁)` both sides; `u·ν = (1 − r⁻²) cos θ = 0`; `u·ν = cos θ ≠ 0` | holds | none |
| 2.2 ideal MHD, planar and weak forms | `ψ = ty`; annulus `c(t) log r`; travelling `f(x − t)` | `∮G₁ = 2π`; circulation `−2πc′`; first identity `∫∫ f′η − ∫∫ f′η = 0`, wrong sign `2∫∫ f′η` | holds | none |
| 2.3 Kelvin–Stuart | `ε = 1/2` at 0; unnormalised function; `ε = 0`; `norm(y) → ∞` | −1/3 both sides; Laplacian 1/3 against `e^{−2ψ} = 0.4444`; `(tanh y, 0)`; `log(1/(2√(1 − ε²)))` | holds | C03 (reason for boundedness) |
| 2.4 locally radial | `a = r^{−3/2}` (pressure `−1/r`); two discs; tangent discs; square | divergence of `−r⁻¹ e_r ⊗ e_r` pairs to `−η(0)·∮e_r = 0`; `P = −(1 − r²)³/6`, `P′ = r(1 − r²)²`; normal component `∓x₂` jumps | holds | none |
| 2.5 Rayleigh operator | Couette; `k = 1` on `[0,1]`; linearisation | multiplication by y; `1/(1 + π²) = 0.0920`; `∂_tω_k + ik(uω_k − u″ψ_k) = 0` | holds | none |
| 2.6 inviscid damping | linearised Couette, `e^{−y²}`; Kelvin–Stuart at small ε | `ω̂₁(0, η) = √π e^{−η²/4}`, `‖ω₁‖ = (π/2)^{1/4}`; `ψ_ε − ψ₀ = ε cos x/cosh y + O(ε²)` | holds | none |
| 3.1 Sobolev norms | `e^{2πix}` at `s = 1`; `2πξ = (1,1)`, `k = 2`; pinned weight | `1 + 4π² = 40.478` against 2; weights 6 and 9; pinned `MemSobolev` uses `(1 + ‖n‖²)^{s/2}` with the Euclidean norm | holds | none |
| 3.2 transport, advection–diffusion | shear; constant field; `u = 0` | `X(0,t,(x,y)) = (x − tU(y), y)`; `φ₀(· − tc)`; `e^{−4π²κ norm(ξ)²t}` | holds | C02 (citation) |
| 3.3 Leray–Hopf on a torus | decaying mode; constant test fields | `(u·∇)u = 0`, `Δu = −4π² norm(ξ)² u`; mean changes by `∫∫f` | holds | none |
| 3.4 exponential mixing | shear with `sin(2πy)`; `s′ = 0` universal; interpolation | stationary, norm constant; `‖φ_t‖_{H^{−s}} = ‖e‖_{H^{−s}}` at each t; rate `γs/s₁` | holds; `s′ = 0` is CR26 Theorem 1.2 | none |
| 3.5 anomalous dissipation | `u = 0`; Lipschitz u; `θ_in = H` | `κT‖∇θ_in‖²`; `κT e^{2‖∇u‖T}‖∇θ_in‖²`; `κT‖∇H‖²` | holds | none |
| 3.6 Batchelor law | spectrum `norm(k)⁻²`; dyadic field; cubes; shear with `φ₀ = sin x`, `U = sin y` | `2π log N + O(1)`; `≍ log N` with empty shells; `log(√d N) ≤ 2 log N`; `φ₀ ∘ X(0,t,·) = sin(x − t sin y) ≠ φ₀` | last Check false for a shear | R03 |
| 4.1 Rayleigh and Prandtl numbers | rescaling `(a, b, c)`; nondimensionalisation | `(a/b²)(1/c)(c)(a³)/(a⁴/b²) = 1`; factor `νκ/d³` | holds | none |
| 4.2 Rayleigh–Bénard | conduction state; height-H rescaling; elimination of p | `∇p = Ra(1 − x_d)e_d`; factors `H³`, `H²`; `Δ²u_d = −RaΔ′T` | holds | none |
| 4.3 long-time average | `sin(log(1 + t))` | primitive `(1 + t₀)(sin s₀ − cos s₀)/2 + ½`; at `t₀ = 10⁵`: −0.68185; limsup `√2/2` | holds | none |
| 4.4 Nusselt number | conduction state, both conventions; rescaling | 1; `1/H` and `Nu_phys = 1`; `u′_dT′ − ∂_dT′ = H(u_dT − ∂_dT)` | holds | none |
| 5.1 L² distance | circle rotation; disc half turn | `norm(a)√(2π)`; `π√(π/2) = 3.937` against `√(2π) = 2.507` | holds | C04 (regularity of paths) |
| 6.1 collision operator | hard spheres `d = 3`, the README's `v`, `v_*`, φ; `d = 2` cancellation; `θ⁻²` kernel; `d = 1` | both integrals 1.837435 (σ-form 1.8374356, ω-form 1.8374354); Jacobian `2^{d−1} cos^{d−2}α`; bracket `±sin θ(cos θ − 1)`, bound `4 sin²(θ/2)`; `Q = 0` | holds | none |
| 6.2 homogeneous equation | Maxwellian integrability | `∫₀ (r + r²) r^{−a} r^{d−1} dr` finite iff `a < d + 1` | holds | R01 (filed sentence) |
| 6.3 momentum transfer | `θ^{−2−2s}`; Rutherford; `(1 + c)⁻¹`; `α ≡ 0` | `θ^{1−2s}`; `θ⁻¹`; `∫(1 − c) dc` finite, `∫ (1−c)/(2(1+c)) dc = ∞`; `Λ ≡ 0` | holds | none |
| 6.4 Landau kernel | as in the Lean table | as there | holds | none |
| 6.5 linearised operator | Maxwellian; adjoint identity | `L_tM = 0`; `K_ψ(v,v_*) + K_ψ(v_*,v) = ∫BΔψ dσ` after `σ ↦ −σ` | holds | none |
| 6.6 Boltzmann–Langevin | adjoint family; quadratic form | `V(a,c)V(c,b) = [U(T−b,T−c)U(T−c,T−a)]* = V(a,b)`; form ≥ 0 | holds | none |
| 6.7 tilted equation | `p = 0`; derivative of H | Boltzmann; `φ′φ′_*e^{−Δp} − φφ_*e^{Δp}` after the change of variables | holds | none |
| 6.8 Landau equation | weak form; `φ = norm(v)²`; Coulomb | `a:∇²φ + 2b·∇φ`; `2 tr a(z) + 2b(z)·z = 0`; `div b = −8πδ₀`, kernel of `(−Δ)⁻²` is `−norm(z)/(8π)` | holds | none |
| IncompressibleFluids §4.5 (added) | change of units `(a, b)`; `b = 1`; Lamb–Oseen | each term gains `a/b²`; viscous term `a⁻¹` against `a`; `(1 − e^{−1/4})/(2π) = 0.035205`; circulation at `r = √(νt)`: `0.2212Γ` | invariance holds; Γ not determined | R02 |
| HardSphereDynamicsAndKineticLimits §9.7 (added) | `d = 2` sum of two Maxwellians; second moment | `0.213632 × 0.477465 = 0.102002` against `0.317015² = 0.100498`; `2(1 + 3/2) = 5` | holds | none |
| HardSphereDynamicsAndKineticLimits §10.6 (added) | `d = 2`, `v = (1,0)`, `w = 0`, `ω = (1,1)/√2`; weak form; signs | `σ_ω = ((½,−½),(½,½))`, increments 0 and −½; `¼ + ¼ = ½`; BGSS23 (1.2.2) has `((w − v)·ω)₊`, (1.3.6) has `((v₁ − v₂)·ω)₊` | holds | none |

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | CompressibleEulerEquations §§1.2 and 1.3 | yes, main | yes: barotropic and full systems, invariance under `w`, a linear isometry `R` and `a` | Check only |
| 1.1, 1.3, 1.6, 2.1, 2.2, 2.4, 5.1 | IncompressibleFluids §6.1 | yes, main | yes: vorticity in dimensions 2 and 3, classical solutions, measure-preserving two-time flow | |
| 1.2 | IncompressibleFluids §§4.3 and 6.2 | yes, main | yes: Lamb–Oseen velocity in the form used; `K₂` | |
| 1.2 | CompressibleEulerEquations §1.2 | yes, main | yes | Check only |
| 1.4, 1.5 | IncompressibleFluids §6.2 | yes, main | yes: `d = 3` law for `u ∈ H¹_σ`, `ω ∈ L¹ ∩ L²`, the hypotheses §1.4 adds; `K₂` | |
| 1.4 | EllipticIntegrals §1.1 | yes, main | yes: modulus convention, `legendreK`, `legendreEc` | |
| 1.7 | IncompressibleFluids Layer 4 (Reynolds numbers; §4.5 in the package) | unit in the package; id 4.5 free on main | yes, subject to R02 | N01 |
| 2.1 | FluidInterfacesAndBoundaryLayersDictionary §§1.1, 1.2, 2.1, 2.2, 6.1 | yes, open head | yes: slabs and the periodic plane; no-penetration, flow past a disc, uniform flow on the disc; velocity–pressure and stationary solutions; shears; vorticity functions in the steady convention | |
| 2.2 | FluidInterfacesAndBoundaryLayersDictionary §1.1; QuasilinearHyperbolicSystems §5.3 | yes | yes: `∂_tB = curl(v × B)`, Lorentz force | |
| 2.3 | FluidInterfacesAndBoundaryLayersDictionary §§1.1 and 6.1 | yes, open head | yes | |
| 2.4 | FluidInterfacesAndBoundaryLayersDictionary §2.1 | yes, open head | yes: stationary velocity–pressure solutions in `L²_loc` | |
| 2.5 | FluidInterfacesAndBoundaryLayersDictionary §§1.1, 1.2, 2.2; PDE §4.2 | yes | yes: uniformly monotone profiles; coercive Dirichlet problem, pinned theorem | |
| 2.6 | FluidInterfacesAndBoundaryLayersDictionary §§1.1, 1.2, 2.1, 2.2 | yes, open head | yes | |
| 3.1 | CompressibleEulerEquations §4.1 | yes, main | yes: `‖u‖² = Σ_{|α|≤k} ∫_F norm(∂^αu)²`, equal to §3.1's norm for `k = 0, 1` | Check only |
| 3.2 | IncompressibleFluids §§1.1 and 4.1; DifferentialGeometry Layers 3 and 12; HardSphereDynamicsAndKineticLimits §3.4 | yes, main | yes for the first three (items 3.5, 12.3, 12.4); §3.4 states the free flow, the density sign is in its Conventions and §8.1 | C02, N01 |
| 3.3 | IncompressibleFluids §4.1 | yes, main | yes: the same identity and the two conditions | |
| 3.4 | ClassicalErgodicTheory §3.6 | yes, main | yes: `IsExponentiallyMixing` for Hölder observables | Check only |
| 3.6 | HilbertTransformAndLittlewoodPaleyTheory §§3.1 and 3.2; StochasticCalculus §1.1 | yes, main | yes: cube projections on ℝ^d and on the torus; constructed Brownian motion | first is a Check |
| 4.1, 4.2 | IncompressibleFluids Conventions | yes, main | yes | |
| 4.2 | FluidInterfacesAndBoundaryLayersDictionary §§1.1, 1.3, 2.4; EllipticSystemsAndElasticity §10.1 | yes | yes: resolvent problem with λ in the scalar field, so `λ = 0`; Stokes system on bounded Lipschitz domains | |
| 5.1 | GeometricTopology §3.1; DifferentialGeometry Layer 12; OptimalTransport §§5.9 and 7.4 | yes, main | yes | N01 |
| 6.1 | HardSphereDynamicsAndKineticLimits §§2.1, 2.2, 10.2; Layers 9 and 10 (§§9.7, 10.6 in the package) | yes; ids 9.7 and 10.6 free on main | yes: `σ_ω`, kernel `((w − v)·ω)₊`, the `¼` weak form | N01 |
| 6.2 | HardSphereDynamicsAndKineticLimits §§10.2, 10.3; Layer 9 | yes | yes: mild solutions with the Gaussian bound | |
| 6.3 | HardSphereDynamicsAndKineticLimits §2.2 | yes | yes: the sphere measure | |
| 6.5, 6.7 | HardSphereDynamicsAndKineticLimits §§2.1, 3.4, 10.2, 10.3; Layer 10 | yes | yes | |
| 6.6 | HardSphereDynamicsAndKineticLimits Layer 10; ExponentialIntegrators §1.1; WienerChaosAndMalliavinCalculus §1.1 | yes | yes: `IsEvolutionFamily` for `s ≤ r ≤ t`; `IsIsonormal` | |
| 6.8 | HardSphereDynamicsAndKineticLimits §9.1; Layer 9 | yes | yes | |

## Dependency and section checks

Dependency check, run on the README at this head against the merge order: `depcheck: 107 roadmaps, 485 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. FluidInterfacesAndBoundaryLayersDictionary stands immediately before this roadmap in the merge order and is an open pull request that adds a new roadmap folder.

Section check: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: FluidInterfacesAndBoundaryLayersDictionary`; `sections: 0 finding(s)`.

## Copyright, licences and scope

Wording: 29 passages of the README, the docstrings and the three units were set beside the sources at their locators (GS24 lines 40–46, 78–92, 362–407; HHM25 lines 51, 117; LLZ26 lines 100–132, 194–204; CR26 lines 31–37, 59–71, 97–102; JS24 lines 54–91; OttoSeis2011 lines 125–134; CM25 lines 60–78; Arnold1966 lines 651–653, 785–786; ISV26 lines 54–69; Villani25 lines 1030–1034, 1241–1265, 3715–3741; BGSS23 lines 297–312, 425–441, 3458–3470, 588–603; GuillenSilvestre2025 lines 18–31; EFRS25 lines 150–154; EHSX26 lines 70–82; MZ24 lines 57–84; CCSV26 lines 91, 112–121). The longest run shared with a source is five words ("radial solutions with disjoint supports", EFRS25 line 153), which the mathematics forces. No table, figure or list of examples is taken over.

Arrangement: GS24 has the largest share, 18 of 132 locators. Its contents are 1 (introduction), 2.1–2.4 (cylindrical coordinates, self-similar variables, approximate solution, stability estimates), 3.1–3.8 (construction), 4.1–4.9 (energy estimates). Layer 1 has seven sections (axisymmetric fields, swirl, flows without swirl, Stokes stream function, point vortices, filaments, Kelvin–Saffman speed), of which three draw on GS24's introduction and §2.1 and two on other papers; no run of sections maps onto GS24's.

Reuse: no declaration of `Suggested.lean` was found to agree with a public formalisation.

Source independence: 29 passages compared with 16 sources, none shared beyond five forced words; largest share GS24, 18 of 132 locators; contents compared with GS24: independent.

Research link: The sections are the definitions in which GS24, HHM25, CCSV26, EHSX26, EFRS25, LLZ26, MZ24, CR26, JS24, CM25, ISV26, GuillenSilvestre2025 and BGSS23 state their main theorems (2023–2026), as the README's Downstream consumers lists section by section; it rests on the README and on the theorem statements read in those texts.

Scope: mainstream mathematics — fluid PDE and kinetic theory; the notions are stated in Ann. of Math. 198 and 199, Invent. Math. 237–245, Duke Math. J. 174–175, Acta Math. 234, J. Math. Phys. 52, Ann. Inst. Fourier 16; venues read from the DOIs of the manifest, not on publishers' pages; JS24 and Villani25 are arXiv preprints, beside refereed ISV26 and CR26.

## Verified sound

- Declarations read: 9 of 9 in `Suggested.lean` (4 theorems, 5 definitions), each with its docstring; no `set_option`, no `lemma`, no sorry'd data, imports of four modules that exist at the pins.
- Targets read: 32 of 32 README sections, the Conventions, the consumers, the scope and the supplier contracts; the three units under `additions/` and `additions.json` (ids 4.5, 9.7, 10.6 are the next free ids of their layers on main, and no heading or bare section sign of the suppliers uses them).
- Locators verified in the cached texts: about 80, in all 16 sources (equation numbers, theorem numbers and printed pages), none wrong; BGSS23's printed pages 6, 8, 9 and 58 were read from the running heads.
- Checks tested: the 144 Check bullets of the README and the 10 of the three units, each recomputed or re-derived (the numerical ones to the digits printed: 0.393175, −0.177026, 1.5251 × 10⁻³, 2.38961, 0.8283, 0.5579657, 1.837435, −0.68186, 0.035205, 0.102002, 0.100498, the Landau divergence); one false in part (R03).
- Sibling citations checked: every cross-roadmap citation of the 32 *Needs* lines, in 16 roadmaps, against main and, for FluidInterfacesAndBoundaryLayersDictionary, the open head; table above.
- Pinned declarations checked: 18 of Tau Ceti and 16 of Mathlib, by name and file; the definitions of `legendreK`, `legendreEc`, `TauCeti.UnitAddTorus.MemSobolev`, `Orientation.circularFlow`, `TauCeti.circularPressure`, `Orientation.lambOseenVelocity` and `TauCeti.SquareChartPartition.sobolevSpace` were read and agree with what the README says of them.
- Ownership: searched main and the open heads for Reynolds numbers, local Maxwellians, Kelvin–Stuart, Nusselt, point vortices, the Landau equation, the Rayleigh operator, inviscid damping, anomalous dissipation, the Stokes stream function, cutoff conditions, steady Euler flows, incompressible MHD, Leray–Hopf solutions on tori and Sobolev norms on tori: no second owner. WidthsOfFunctionClasses uses the multiplier `(1 + norm(k)²)^(−s/2)` on the unit torus and defines no space; the search for "Batchelor" in one open head failed to resolve and found nothing elsewhere.
- The change of the pull request is the package folder with its additions and reports; nothing else.
- Filed text: one target with 29 entries, its "Builds on" list and its rules compared; departures: R01.

## Not verifiable

- That the Sobolev space of a square chart partition on a flat torus has the same elements as §3.1's `H^s` with an equivalent norm (second fact of §3.4): the argument given is the standard one, but it compares a pinned construction on functionals on bundle tests with a sequence space, and was not carried out here.
- The journal volumes and years in the References: the cached texts are the arXiv versions; the venues were taken from the DOIs of the manifest and of the filed known sources.
- GS24's statement on smoothness through the axis (`ω_θ = rζ`, `ψ = r²Ψ`, §1.4): the page was read, the sentence was not located in the extraction.

## Source issues

- none

## For the human reviewers

- Licence: JS24 (arXiv:2409.03599v2) and Villani25 (arXiv:2501.00925v5, lecture notes) are recorded without a journal; Villani25 is the locator of the headline bound of §6.1, whose notions ISV26 also states.
- Not tested: venues were not read on publishers' pages (see Not verifiable).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "89744e755f1c02b39c86aabde25b16088dc3d7e5", "job": "RT-FluidMechanicsAndKineticTheoryDictionary~1a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x27"} -->
