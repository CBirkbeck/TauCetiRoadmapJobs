<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43595#issuecomment-8008868787 -->
Review (claude) of b26a522

Verdict: accepted

**Source independence:** 27 passages compared with 11 sources, none shared beyond formulas and forced phrases; largest share GS24, 12 of 75 parenthesised locators by my count; contents compared with GS24 (Sections 1 and 2.1): independent (§§1.3–1.4 draw on its Section 2.1, §§1.6–1.7 on its Section 1, in the opposite order, and §§1.1, 1.2, 1.5 on other papers).

**Research link:** the sections are the definitions in which Gallay–Šverák 2024, Masmoudi–Zhao 2024, Bodineau–Gallagher–Saint-Raymond–Simonella 2023, Imbert–Silvestre–Villani 2026, Guillen–Silvestre 2025, Chanillo–Malchiodi 2025 and Cooperman–Rowan 2026 state their main theorems; rests on the README's "Downstream consumers" and on those texts, read at the cited theorems.

**Scope:** mainstream mathematics — analysis of fluid and kinetic equations; definitions stated in Ann. of Math. 198–199 (2023–24), Invent. Math. 237–245 (2024–26), Duke Math. J. 174–175, Acta Math. 234 (2025); venues as the DOIs of the filed text and the manifest give them, publishers' pages not opened; JS24 and Villani25 are preprints, beside refereed sources.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted. The five findings of the first round are repaired in the README, and I recomputed each repaired passage and every passage the repair added (the weak form of planar MHD, the strip non-example, the comparison with the library's periodic Sobolev space, the hypotheses of the Biot–Savart identification, the product-kernel implication, the whole-line Rayleigh operator, the collision measure on pairs) without finding a false statement. There is no finding; there are three small corrections (two locator and attribution slips, one shorthand in the plan that reads as the uncorrected value) and one format note, none blocking. This lane does not elaborate Lean, and a design has no `Suggested.lean`.

## Earlier findings, one by one

- **F01 (the weak form of planar MHD had the wrong sign): repaired.** §2.2 now reads `∫∫ φ (∂_t η − ∇^⊥ψ·∇η) + ∫ φ₀ η(0) = 0` and `∫∫ ω (∂_t η − ∇^⊥ψ·∇η) + ∫∫ J ∇^⊥φ·∇η + ∫ ω₀ η(0) = 0`. Rederived from `∂_tφ = div(φ∇^⊥ψ)`, `∂_tω = div(ω∇^⊥ψ) − div(J∇^⊥φ)`: both identities follow. On the travelling flux function `ψ = y`, `φ = f(x − t)` the first gives `∫∫ f′η − ∫∫ f′η = 0` (the new sixth Check). The plan's statement of 2.2 carries the same signs.
- **F02 (the non-example of §2.1 mixed two fields): repaired in the README.** "locally `∇^⊥(x + y²)`, has constant vorticity `2 = Δψ` … `∮ Δψ ∂_xψ dx = 4π`". Recomputed: `∇^⊥(x + y²) = (−2y, 1)`, `ω = 2`, `(u·∇)u = (−2, 0)`, `p = 2x₁`, period `2·1·2π = 4π`, and the strip identity gives `4π(y₂ − y₁)` on both sides. The plan's one-line test still says "period −4π"; that is true of a different integral, see C03.
- **F03 (the periodic Sobolev scale of Tau Ceti was not cited): repaired.** §3.1: "On the unit torus `ℝ^d/ℤ^d` the space is Tau Ceti's periodic Bessel-potential space `TauCeti.UnitAddTorus.MemSobolev s 2` … this section is the variant on every lattice torus with a Hilbert norm". The declaration is in `TauCeti/Analysis/Sobolev/Torus/Basic.lean` with weight `(1 + ‖n‖²)^(s/2)` on the coefficients, as the README says; it is on the *Needs* lines of §§3.1 and 3.4, under "From Tau Ceti" and in Scope.
- **F04 (the Biot–Savart identification of §1.4 lacked hypotheses): repaired.** "When moreover `ω_θ e_θ ∈ L¹ ∩ L²(ℝ³)` … and the field `u = curl(r⁻¹ψ e_θ)` lies in `H¹(ℝ³)`, u is the three-dimensional Biot–Savart velocity". These are the hypotheses of IncompressibleFluids §6.2 on main (`u ∈ H¹_σ`, `ω ∈ L¹ ∩ L²`). The earlier counterexample is now a negative-control Check; its three values recompute (`5/3`, `∞`, `∞`).
- **F05 (the product-kernel implication of §6.3 failed for `α ≡ 0`): repaired.** "For a product kernel `α(r/2) b` with `α(r₀) > 0` for some `r₀ ≥ 0` … `α(r₀) ∫ (1 − ⟨e, σ⟩²) b dσ ≤ 4Λ(2r₀)`". With `Λ(r) = α(r/2) ∫ b sin²(θ/2) dσ` and `sin²θ ≤ 4 sin²(θ/2)` the constant 4 is right. The zero kernel is a new Check.
- **Small corrections C01–C07 and notes N01–N02 of the first round:** each is applied as the repair report says; I checked the changed sentences against the sources and suppliers (HHM25 Section 1, p. 2, and (1.2), p. 3; LLZ26 (1.8) and (1.9), p. 5; Arnold1966 Section 10; BGSS23 (1.4.2), p. 8; `Orientation.rotation` in `Mathlib/Geometry/Euclidean/Angle/Oriented/Rotation.lean`). One sentence the repair of N01 wrote attributes a sign to the wrong display (C02 below).
- The repaired patterns were looked for elsewhere: no other weak form in the README has a transport term of the wrong sign (§3.2's `∂_tη + u·∇η` was rederived); no other planned or cited library space is restated; every other "the supplier's law applies" sentence (§§3.3, 4.2, 6.2, 6.5) names the hypotheses of the cited section.

## C01 — The symmetrised weak form of the collision operator is cited to a display that is the Landau operator's

In the first bullet of §6.1 the identity `∫ Q(f, f) φ = ½ ∫∫ f f_* ∫ B Δφ dσ dv_* dv` carries the locator "Villani25 (5.9)–(5.10)". A reader who opens (5.10) finds the weak form of the Landau operator `Q_L`, on p. 37 (`Villani25` line 1256); (5.9), p. 36, is the unsymmetrised identity `∫ Q(f, f) h = ∫∫ f f_* ∫ B (h′ − h) dσ` (`Villani25` lines 1241–1243). The symmetrised form with `φ′ + φ′_* − φ − φ_*` is written in Section 23.2, p. 112 (`Villani25` lines 3740–3741). The mathematics of the bullet is right (the swap `(v, v_*, σ) ↦ (v_*, v, −σ)` gives it from (5.9)); only the locator needs to read "(5.9), p. 36, and Section 23.2, p. 112".

Two page ranges of the same kind, one line each: in §6.6, BGSS23 (1.3.5)–(1.3.7) are all on p. 6 (p. 5 holds (1.3.3), which the plan's locator rightly includes); in §2.3, LLZ26 (1.3)–(1.6) are all on p. 3.

## C02 — The planned collision-increment section says BGSS23 (1.2.2) carries the reflected sign; only (1.3.6) does

The paragraph under "From TauCetiRoadmap.HardSphereDynamicsAndKineticLimits" that plans the Layer 10 section, and the `gaps` entry of the plan, say that "BGSS23 (1.2.2) and (1.3.6)–(1.3.7), pp. 4 and 6, write the image of this measure under `ω ↦ −ω`, with `⟨v₁ − v₂, ω⟩₊`". In the source, (1.2.2), p. 4, is the one-point measure with `((w − v)·ω)₊`, that is `⟨v₂ − v₁, ω⟩₊` for `z₁ = (x, v)`, `z₂ = (y, w)` (`BGSS23` lines 306–310): the supplier's own sign, as HardSphereDynamicsAndKineticLimits §10.2 already records. Only (1.3.6), p. 6, has `((v₁ − v₂)·ω)₊` (`BGSS23` lines 434–438). Since this sentence is the one the package will carry into the supplier's README, it should say: "BGSS23 (1.2.2), p. 4, writes the disintegration in this sign, and (1.3.6), p. 6, the image of μ under `ω ↦ −ω`". No value changes: the Check beside it shows the two measures integrate every ω-even function alike.

## C03 — The plan's test of the strip non-example gives "period −4π" without saying of which form

In the plan, the last test of target 2.1 ends "`(u·∇)u = (−2, 0)` is no periodic gradient; period −4π", while the README's Check computes `∮ Δψ ∂_xψ dx = 4π`. Both are right: `−4π` is the period of `(u·∇)u·dx` over the circle, and `+4π` that of the pressure form `Δψ dψ = dP`, which differ by the sign in `∇p = −(u·∇)u` up to an exact term. But `−4π` was also the uncorrected value of the first round's F02, so the package writer, who reads the plan beside the README, cannot tell a deliberate choice from a missed edit. Say "period of `(u·∇)u`: −4π" or use the README's form and value.

## N01 — A wording point in the last Check of §2.1

The Check opens "The hypotheses of the stream-function form are needed" and then uses a field that has no single-valued stream function on the strip (its vertical flux `∮ u₂ dx = 2π` is not zero) and is unbounded as well, so it does not separate the two hypotheses. "A field with a stream function only locally" in the opening would describe what the example shows.

## Questions for the author

- The roadmap serves other roadmaps, and the Summary names no end goal; the filed text gives a census of papers, not a goal. Is there a headline result this dictionary was written for first? (Asked in the first round; I propose none.)
- §4.2 cites EllipticSystemsAndElasticity §10.1 for the equation of the infinite-Prandtl Stokes balance, which that section poses on bounded Lipschitz domains. FluidInterfacesAndBoundaryLayersDictionary §2.4 defines the Stokes operator with the no-slip condition on an arbitrary open set of `ℝ^d`, which the unbounded layer is; I read only its opening. Would it be the closer citation for the layer?

## Verified sound

**Gate outputs.** Dependency check: `candidate: FluidMechanicsAndKineticTheoryDictionary is not in the merge order yet; checked as if placed after FluidInterfacesAndBoundaryLayersDictionary (the intake inserts it when its design is accepted)`; `depcheck: 101 roadmaps, 430 edges, 0 problem(s)`. No UPWARD or CYCLE line. Section check: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: FluidInterfacesAndBoundaryLayersDictionary`; `sections: 0 finding(s)` (no CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line).

**Principles.** No route-specific shortcut, no re-planned roadmap, no upward or cyclic supply, no algorithm, no machine path, no LaTeX delimiters, no pull-request number or process word in the README. The roadmap that is on the list of roadmaps never to be cited (the periodic-flows roadmap) is not cited.

**Planned supplier sections** (three `gaps` entries, seven `gap:` prerequisites, each declared). Reynolds numbers: supplier IncompressibleFluids, Layer 4 "Leray–Hopf weak solutions", which main has; the statement is general (`UL/ν` and `Γ/ν` for positive scales); no roadmap on main or open states it (searched: one open roadmap mentions "zero Reynolds number" in its summary and defines nothing; one roadmap on main has the words in a book title). Maxwellians of every mass: HardSphereDynamicsAndKineticLimits Layer 9 "Equilibria and grand canonical ensembles", on main; §9.1 there defines only the probability density `M_{β,u}`. Collision increments and the collision measure: Layer 10 "The Boltzmann–Grad limit", on main; §10.2 there has the weak form in its `¼` form and no increment. Each is listed under its supplier as a section the package adds, and is cited by layer and description. None has the supplier `none`.

**Adversarial table** (the passages the repair changed or added, the sampled targets, the Summary's four facts).

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §2.2 planar form | `u·∇φ`; `curl((B·∇)B)` with `B = (φ_y, −φ_x)` | `ψ_yφ_x − ψ_xφ_y = −{ψ, φ}`; `B·∇J = φ_yJ_x − φ_xJ_y = {J, φ}` | true | none |
| §2.2 weak form, first identity | general; `ψ = y`, `φ = f(x − t)` | from `∂_tφ = div(φ∇^⊥ψ)`: `∫∫φ(∂_tη − ∇^⊥ψ·∇η) + ∫φ₀η(0)`; instance: `−∫fη(0) + ∫∫f′η − ∫∫f′η + ∫fη(0) = 0` | true | none |
| §2.2 weak form, second identity | `{J, φ} = −div(J∇^⊥φ)`; the instance | term `+∫∫ J∇^⊥φ·∇η`; instance: `J∇^⊥φ·∇η = −f″f′∂_yη`, zero after integrating in y | true | none |
| §2.2 scaling | `u_λ(t, x) = λu(λt, x)` | `∂_t`: `λ²`; `(u·∇)u`, `(B·∇)B`, `∇p`: `λ²` | true | none |
| §2.1 strip non-example | `u = (−2y, 1)` | `ψ = x + y²` locally, `ω = 2`, `(u·∇)u = (−2, 0)`, `∮Δψψ_x dx = 4π`, `∮(u·∇)u·dx = −4π`; `∮u₂ dx = 2π ≠ 0` | true | C03, N01 |
| §2.1 strip identity | periodic ψ | `Δψψ_x = ∂_x(ψ_x²/2 − ψ_y²/2) + ∂_y(ψ_xψ_y)`, so `∮Δψψ_x dx = −d/dy ∮u₁u₂ dx` | true | none |
| §2.1 pressure | `(u·∇)u` for `u = ∇^⊥ψ` | `∇(|u|²/2) − Δψ∇ψ`; `dP = Δψ dψ` | true | none |
| §2.3 Kelvin–Stuart (Summary fact 1) | `F = cosh y + ε cos x`; `ε = ½` at 0; `ε = 0` | `FΔF − |∇F|² = 1 − ε²`; `ψ = log √3`, `−Δψ = −1/3 = −e^(−2ψ)`; `(tanh y, 0)`; conversion gives `Δψ = −e^(2ψ)` | true | none |
| §2.5 interval and line | `k = 1` on `[0, 1]`; whole line; Mathlib's convention | `1/(1 + π²) = 0.0920`; `sup (k² + η²)⁻¹ = 1/k²`, no eigenvalue; `∂_y² ↔ −4π²ξ²`, multiplier `−(k² + 4π²ξ²)⁻¹` | true | none |
| §2.5 Rayleigh equation, linearisation | `f = ψ″ − k²ψ`; `v₂ = ∂_xψ` against `−u′` | `(u − c)(ψ″ − k²ψ) − u″ψ = 0`; `∂_tω + u∂_xω − u″∂_xψ = 0`, MZ24 (1.1) | true | none |
| §2.6 Couette on the strip | `ω₁(0) = e^(−y²)` | `ω̂₁(t, η) = ω̂₁(0, η + t)`, `ψ̂₁ = −ω̂₁(0, η + t)/(1 + η²)`, `ω̂₁(0, η) = √π e^(−η²/4)`, `‖ω₁‖ = (π/2)^(1/4)` | true | none |
| §2.6 Kelvin–Stuart near tanh | first order in ε | `ψ_ε − ψ₀ = ε cos x/cosh y + O(ε²)`; the velocity difference decays in y, so it is in `L²` of the strip | true | none |
| §1.4 kernel (Summary fact 2) | `a ↦ π/2 − a`, `k² = 4/(4 + s)` | `sin²a + s/4 ↦ k⁻²(1 − k² sin²a)`; `1 − 2 sin²a ↦ (2/k² − 1) − (2/k²)(1 − k² sin²a)`; `(2/k − k)K − (2/k)E` | true | none |
| §1.4 identification and its control | `ω_θ = 1` on `{z′ > 1, r′ < z′^0.6}` | weight `≤ ⅓∫z′^(−1.2) = 5/3`; `∫r′ = ∫z′^1.2/2 = ∞`; `∫|ω|/|y|² ≥ (π/2)∫z′^(−0.8) = ∞` | true | none |
| §1.5 point vortices | `∂H/∂y_j`; two vortices; `N = 4` reduction | `−(2π)⁻¹ΣΓ_jΓ_l(y_j − y_l)/|·|² = Γ_j Re ż_j`; `ẇ = (i/2π)(Γ₁ + Γ₂)w/|w|²`; prefactor `(i/2π)π = i/2`, signs `+, −, −` as HHM25 (1.2) | true | none |
| §1.6 filament | circle of radius `r₀` | `½Γ∫x × x′ dθ = Γπr₀² e₃`; `⟨Γδ_C, ∇f⟩ = 0` | true | none |
| §1.7 Kelvin–Saffman | two forms; `Γ = 4π, r₀ = 1, νt = 1`; `∫₀^t V` | `½(1 − γ_E + log 2) = 0.5579657`; `1.0397208 − 0.2113922 = 0.8283286`; `tV + Γt/(8πr₀)` | true | none |
| §3.1 against the library | `s ≥ 0`, `s ≤ 0`; `e^(2πix)`, `s = 1`; `d = 2, k = 2` | `1 + |n|² ≤ 1 + 4π²|n|² ≤ 4π²(1 + |n|²)`; `40.478` against `2`; weights `6` and `9` | true | none |
| §3.1 coefficients | `x = Ay` | `f̂(ξ) = |det A| ∫ f(Ay) e^(−2πi⟨Aᵀξ, y⟩) dy`, `Aᵀξ ∈ ℤ^d`; `‖f‖² = |𝕋|⁻¹Σ|f̂|²` | true | none |
| §3.2 energy identity | `θ ∈ L^∞ ∩ H¹`, `u ∈ L²` | `θ² ∈ W^(1,2)`, `∫u·∇(θ²) = 0`; `∂_tθ ∈ L²H⁻¹` | true | none |
| §3.4 universal `s′ = 0` | `φ₀ = S_t⁻¹e` | `‖φ_t‖_{H^(−s)} = ‖e‖_{H^(−s)} > 0` for all t, against `Ce^(−γt)` | true | none |
| §3.5 steady datum | `θ_in = H`, `X = κ∫∫|∇θ|²` | `2X ≤ 2√X √(κT)‖∇H‖`, so `X ≤ κT‖∇H‖²` | true | none |
| §4.1 Rayleigh number | rescaling `(a, b, c)`; nondimensionalisation | `(a/b²)(1/c)(c)(a³)/(a⁴/b²) = 1`; coefficient `gαΔT d³/(νκ)`, `Pr⁻¹` on the inertia | true | none |
| §4.2 rescaling and elimination | height H to 1; `Δ` of the d-th component | `−Δu′ + ∇p′ = H³(…)`, transport `H²`; `Δ²u_d = −Ra(ΔT − ∂_d²T) = −RaΔ′T`, CM25 (5) | true | none |
| §4.3 limsup | `sin(log(1 + t))`, `t₀ = 10⁵` | `∫ = (1 + t₀)(sin s₀ − cos s₀)/2 + ½`; mean `(−0.8692 − 0.4944)/2 = −0.6818` | true | none |
| §4.4 Nusselt | conduction states; rescaling | `1`; `1/H`, `Nu_phys = 1`; `∫₀¹ H⟨u_dT − ∂_dT⟩(Hy) dy = H·Nu` | true | none |
| §5.1 distance | circle; disc half turn | `|a|√(2π)`; `π√(π/2) = 3.937`, `√(2π) = 2.507` | true | none |
| §6.1 bound on `K_φ` (Summary fact 3) | level-set mean and square | mean of σ is `cos θ k̂`, so `v′ − v` has mean `−sin²(θ/2)(v − v_*)`; `|v′ − v|² = |v − v_*|² sin²(θ/2)` | true | none |
| §6.1 hard-sphere σ-kernel | `d = 3`; general d; ISV26's kernel | `dσ = 4 cos α dω`, `r cos α dω = (r/4) dσ`; `r sin(θ/2)^(3−d)/2^(d−1)`; ratio `2^(d−2)` | true | none |
| §6.1 collision measure on pairs | hard spheres, hemisphere `⟨v₁ − v₂, ω⟩ < 0` | `⟨v₂ − v₁, ω⟩₊ dω ↦ B dσ` with that kernel | true | none |
| §6.2 Maxwellian Check | `Λ ≲ r^(−a)` | `∫₀ r^(d−a) dr < ∞` iff `a < d + 1` | true | none |
| §6.3 product kernel | `α ≡ 0`; `c ≥ 0` | `Λ ≡ 0` with divergent momentum transfer; `sin²θ ≥ 2 sin²(θ/2)` for `θ ≤ π/2` | true | none |
| §6.4 divergence (Summary fact 4) | `Σ_j ∂_j(|z|²δ_ij − z_iz_j)`; the α′ term | `2z_i − (d + 1)z_i = −(d − 1)z_i`; `α′ z_j/|z|` times `|z|²δ_ij − z_iz_j` is 0 | true | none |
| §6.5 adjoint | swap and `σ ↦ −σ` | `K_ψ(v, v_*) + K_ψ(v_*, v) = ∫BΔψ dσ`; BGSS23 (1.3.4) is `−v·∇h + Q(f, h) + Q(h, f)` | true | none |
| §6.6 evolution family, kernel | `V(a, b) = U*(T − b, T − a)` | `V(a, b)V(b, c) = U*(T − c, T − a) = V(a, c)`; `∂_sU* = −L_s^*U*` is BGSS23 (6.1.2) | true | none |
| §6.7 tilted equation | `∂H/∂p` in a direction q | loss `−∫qφφ_*e^(Δp)`, gain `+∫qφ′φ′_*e^(−Δp)` (Δp is odd under Θ) | true | none |
| §6.8 Landau | Coulomb; `φ = |v|²` | `div b = −8πδ₀`, `Q_L = (a ⋆ f):∇²f + 8πf²`, `∂_ij|z| = a_ij`, kernel of `(−Δ)⁻²` is `−|z|/(8π)`; `2 tr a + 2b·z = 0` | true | none |
| Maxwellian section (planned) | `M_{1,0} + M_{2,0}`, `d = 2` | before `0.213633 × 0.477465 = 0.102002`; after `0.317015² = 0.100498` | true | none |
| Increment section (planned) | `¼`-form of the supplier's §10.2 | `−¼∫g′g′_*Δψ = +¼∫gg_*Δψ` under Θ; total `½` | true | none |
| Reynolds section (planned) | units `(a, b)` | each term gains `a/b²`; `U′L′/ν′ = UL/ν`, `Γ′/ν′ = Γ/ν` | true | none |

For the text no repair touched and that is not in this table (§§1.1–1.3, 2.4, 3.3, 3.6) I rely on the first round's rows, which carry computed values, and rechecked their arithmetic where a value is printed (`div u`, `ω` of `x` and `x^⊥`; `P = −(1 − r²)³/6`; `Σ|k|⁻² = 2π log N + O(1)`).

**Sources: the seeded sample** (15 targets, each read at its locator in the cached text). §1.5: HHM25 Section 1, p. 2 (Helmholtz), (1.2), p. 3, (2.1) in Section 2. §1.6: GS24 (1.3) with its footnote, p. 1; the direction of motion, p. 2. §2.2: LLZ26 (1.8), p. 5; Theorem 1.6, p. 7 (weak solutions in perturbation spaces, assumed). §2.3: LLZ26 (1.3)–(1.6), Stuart 1967 as cited there, (1.9), p. 5. §2.5: MZ24 (1.1), p. 1; hypothesis 3 of Theorem 1.1, p. 2; the definition of `R_{u,k}` before Proposition 2.1, p. 6. §2.6: MZ24 (1.2)–(1.6), with the three rates. §3.2: CR26 (1.2), p. 1; JS24 (ADV-DIFF) and (E), p. 2. §4.1: OttoSeis2011 Section 1.2 (`H = Ra^(1/3)`); CM25 p. 2. §4.2: OttoSeis2011 (1)–(4), Section 1.1 (`d ≥ 2`); CM25 (1)–(6), pp. 1–2. §4.4: OttoSeis2011 (7); CM25 Definition 1.1 and Corollary 1.3, p. 2. §6.1: ISV26 (1.1), p. 1, and the kernels on p. 2; Villani25 (4.12), p. 31, and (5.9), (5.11)–(5.13), pp. 36–37. §6.2: ISV26 (1.1), Theorem 1.1, p. 3; Villani25 Section 23.2, pp. 111–112. §6.4: GuillenSilvestre2025 (1.1)–(1.2), p. 1. §6.5: BGSS23 (1.3.4), p. 6; (6.1.3), p. 58. §6.7: BGSS23 (1.4.6)–(1.4.7), p. 9; (1.4.2), p. 8. All support the statements as written; the slips are in C01 and C02. No locator is flagged as unverified by the author. The manifest records all 16 works, each `certified`, with no local path.

**Library names at the pin** (opened this round): `TauCeti.UnitAddTorus.MemSobolev` and `TauCeti.UnitAddTorus.memSobolev_zero_iff` (`TauCeti/Analysis/Sobolev/Torus/Basic.lean`); `MeasureTheory.Lp.fourierTransformₗᵢ` (`Mathlib/Analysis/Fourier/LpSpace.lean`); `Orientation.rotation` (`Mathlib/Geometry/Euclidean/Angle/Oriented/Rotation.lean`); `TauCeti.SquareChartPartition.sobolevSpace` and `TauCeti.SquareChartPartition.exists_norm_ofMemSobolev_le` (`TauCeti/Geometry/Manifold/VectorBundle/Sobolev/BesselPotential.lean`); `TauCeti.exists_squareChartPartition` (`TauCeti/Geometry/Manifold/VectorBundle/FiniteBundleAtlas/SquareChartPartition.lean`: every smooth vector bundle over a compact Hausdorff boundaryless manifold has one, which answers the first round's open question about §3.4). The other names are those the first round opened; none was changed.

**Supplier citations resolved this round.** On main: IncompressibleFluids §§4.1, 4.3, 6.1, 6.2 and Layer 4; HardSphereDynamicsAndKineticLimits §§2.1, 2.2, 9.1, 10.2, 10.3 and Layers 9 and 10 (read in full at those sections); CompressibleEulerEquations §§1.2, 1.3, 4.1; QuasilinearHyperbolicSystems §5.3; EllipticIntegrals §1.1; PDE §4.2; ClassicalErgodicTheory §3.6; EllipticSystemsAndElasticity §10.1 (bounded connected Lipschitz domain, as §4.2 now says); DifferentialGeometry items 3.5, 12.3, 12.4; GeometricTopology §3.1; OptimalTransport §§5.9, 7.4; ExponentialIntegrators §1.1; WienerChaosAndMalliavinCalculus §1.1; StochasticCalculus §1.1; HilbertTransformAndLittlewoodPaleyTheory §§3.1, 3.2. At the head of its open pull request, which adds a new roadmap earlier in the merge order: FluidInterfacesAndBoundaryLayersDictionary §§1.1 (lattice `Λ ⊆ ℝ^(d−1)`, any closed interval J, so the channel and the periodic strip), 1.2 (open subsets of a slab's interior; the flow past a disc), 1.3, 2.1 (walled domains as in its §1.2, stationary solutions), 2.2, 6.1 (steady convention, as the Conventions here say). Each exists and states what is used.

**Duplication audit.** By object, on main and at the open heads: the Rayleigh operator, point vortices, the Stokes stream function, Kelvin–Stuart vortices, the Nusselt number, anomalous dissipation, the Batchelor law, the Boltzmann–Langevin equation, collision increments and vortex filaments are stated nowhere else; inviscid damping appears only among the consumers of FluidInterfacesAndBoundaryLayersDictionary; the Landau equation and momentum transfer appear on main only in unrelated senses (Ginzburg–Landau in a reference, momentum sets of a field theory); ideal MHD on main is the compressible system of QuasilinearHyperbolicSystems §5.3, which §2.2 cites and distinguishes. Tau Ceti has the periodic Sobolev scale, now cited.

Overlap check: read FluidInterfacesAndBoundaryLayersDictionary, IncompressibleFluids, HardSphereDynamicsAndKineticLimits, QuasilinearHyperbolicSystems; slabs, wall conditions, distributional Euler solutions, shear flows, vorticity functions: FluidInterfacesAndBoundaryLayersDictionary (cited); whole-space solutions, vorticity, Biot–Savart, Lamb–Oseen: IncompressibleFluids (cited); scattering, Maxwellians as probability densities, the hard-sphere operator, mild solutions: HardSphereDynamicsAndKineticLimits (cited); compressible MHD: QuasilinearHyperbolicSystems (cited); nothing else shared. The scopes of the other open roadmaps on the closest-roadmap lists (the periodic-flows roadmap, the two on conservation laws and the rigid body) were not read again this round; the first round compared the periodic-flows roadmap and its remark for the human reviewers is repeated below.

**Completeness.** Every section has its hypotheses, a locator or its own computation, and a *Needs* line; every layer its Examples and Dependencies; the *Needs* lines write other roadmaps with full names and signs. The layers are subject areas ordered by the roadmap's own dependencies, not a source's contents. Every Check I evaluated is true and tests something.

Downstream use: inviscid damping (§2.6), 6 clauses: shear → FluidInterfacesAndBoundaryLayersDictionary §2.2; channel or strip → its §1.1; velocity–pressure solution with zero force → its §2.1; no-penetration → its §1.2; the three `L²` limits and the horizontal mean → §2.6 with Mathlib `MeasureTheory.Lp`; linear version → §2.5, on the interval and now on the whole line.
Downstream use: weak solution of the Boltzmann–Langevin equation (§6.6), 6 clauses: background → HardSphereDynamicsAndKineticLimits §10.3 or §6.2; `L_t`, `L_t^*` → §6.5; evolution family → data, in the form of ExponentialIntegrators §1.1; increment → §6.1 (hard spheres: the planned Layer 10 section); collision measure on pairs → §6.1 (hard spheres: the same planned section); Gaussian process → Mathlib `ProbabilityTheory.IsGaussianProcess`.
Downstream use: Nusselt number (§4.4), 4 clauses: solution → §4.2; layer → FluidInterfacesAndBoundaryLayersDictionary §1.1, or the unbounded layer stated in §4.2; long-time horizontal average → §4.3; vertical integral → Mathlib `intervalIntegral`.
The three statements are those the filed text asks for; the README's "Downstream consumers" now says that the consumers' theorems need more.

**Copyright.**

Source independence: 27 passages compared with 11 sources, none shared beyond formulas and forced phrases; largest share GS24, 12 of 75 parenthesised locators by my count; contents compared with GS24 (Sections 1 and 2.1): independent (§§1.3–1.4 draw on its Section 2.1, §§1.6–1.7 on its Section 1, in the opposite order, and §§1.1, 1.2, 1.5 on other papers).

Research link: the sections are the definitions in which Gallay–Šverák 2024, Masmoudi–Zhao 2024, Bodineau–Gallagher–Saint-Raymond–Simonella 2023, Imbert–Silvestre–Villani 2026, Guillen–Silvestre 2025, Chanillo–Malchiodi 2025 and Cooperman–Rowan 2026 state their main theorems; rests on the README's "Downstream consumers" and on those texts, read at the cited theorems.

Scope: mainstream mathematics — analysis of fluid and kinetic equations; definitions stated in Ann. of Math. 198–199 (2023–24), Invent. Math. 237–245 (2024–26), Duke Math. J. 174–175, Acta Math. 234 (2025); venues as the DOIs of the filed text and the manifest give them, publishers' pages not opened; JS24 and Villani25 are preprints, beside refereed sources.

**Filed text.** Compared with the filed text (board issue 41462) section by section: its 29 definitions in five layers, the "Builds on" list and the rules. The repair changed no filed statement: its rows read `same` or `reworded`, and the three it marks as corrected concern the design's own additions (the written-out weak form, a Check, a bullet), which I recomputed. The departures the first round examined (the two filed roadmaps that are in no merge order, the range `s′ ≥ 0` that includes the filed `s′ > 0`, the sentence of a filed Check that needs an existence theorem, "contained in" for the support of a locally radial field) stand as that round recorded them, each listed in the design's report.

Filed text: 29 sections compared; departures: none

## Not verifiable

- The published versions of the sixteen sources: the arXiv, Numdam and institute-preprint texts were read; their numbering was not compared with the journals'.
- LLZ26, CM25 and Villani25 were read through OCR: displays were checked for their numbers and structure, not symbol by symbol. In Villani25 the prefactor of the symmetrised weak form on p. 112 is not legible.
- The claim of §3.4 that the torus space of §3.1 and the square-chart space agree with equivalent norms on a flat torus is standard and I did not find a declaration that proves it; it is stated as a fact beside the definition, not as a target.
- Elaboration: not available in this lane, and a design has no Lean file.

## Source issues

- **Misprint** in CR26 at Corollary 1.4, p. 3 (arXiv v1): the source says the two-sided bound for the expected squared norm of the projected scalar has constants proportional to the `L²` norm of `g`; it should be proportional to its square, the left side being quadratic in `g`; affects nothing.
- **Misprint** in BGSS23 at (1.2.2), p. 4, and (1.3.6), p. 6: the source writes the one-point collision measure with the positive part of `(w − v)·ω` and the pair measure with that of `(v₁ − v₂)·ω`; it should use one sign in both, the two being images of each other under `ω ↦ −ω`; affects nothing.

## For the human reviewers

- The open periodic-flows roadmap (IncompressibleFlows) plans Leray–Hopf solutions and transport on unit tori; `design/README.md` §§3.2–3.3 state the definitions on lattice tori, since that roadmap is in no merge order. Which of the two should own them is yours to decide.
- JS24 (arXiv:2409.03599), the only source of §3.5's definition, and Villani25 (arXiv lecture notes), the source of the weak forms in §§6.1, 6.2 and 6.8, have no journal recorded in `sources.toml`.
- OttoSeis2011 was read from the preprint server of the authors' institute (licence class `institutional` in `sources.toml`).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "b26a52282d3e7a046973eec4799425938b1e8f23", "job": "REV-DESIGN-FluidMechanicsAndKineticTheoryDictionary~2", "model": "fable", "supplier_gaps": "add", "worker": "chris-l"} -->
