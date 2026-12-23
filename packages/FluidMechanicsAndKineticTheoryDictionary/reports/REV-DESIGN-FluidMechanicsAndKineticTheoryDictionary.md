<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43595#issuecomment-7992396406 -->
Review (claude) of 753f180

Verdict: needs_changes

**Research link:** the sections are the definitions in which Gallay–Šverák 2024, Masmoudi–Zhao 2024, Bodineau–Gallagher–Saint-Raymond–Simonella 2023, Imbert–Silvestre–Villani 2026, Guillen–Silvestre 2025, Chanillo–Malchiodi 2025 and Cooperman–Rowan 2026 state their main theorems; rests on the README's "Downstream consumers" and on those texts, read at the cited theorems.

**Scope:** mainstream mathematics — analysis of fluid and kinetic equations; definitions stated in Ann. of Math. 198–199 (2023–24), Invent. Math. 237–245 (2024–26), Duke Math. J. 174–175, Acta Math. 234 (2025); venues read from the manifest's DOIs; JS24 is a preprint, counted with Arch. Ration. Mech. Anal. 243 (2022).

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P1) The weak form of the planar MHD equations in §2.2 has the wrong sign on its transport terms, so classical solutions are not weak solutions

   A consumer who states LLZ26's Theorem 1.6 with this definition states it for the time-reversed system. The two displayed identities (in §2.2, lines 428–429) pair `φ` and `ω` with `∂_t η + ∇^⊥ψ·∇η`. But the planar form `∂_tφ = {ψ, φ} = div(φ∇^⊥ψ)`, tested against η, gives `∫∫ φ (∂_t η − ∇^⊥ψ·∇η) + ∫ φ₀ η(0) = 0`; in the steady convention the velocity is `−∇^⊥ψ`, so the transport term carries a minus sign. As written, the two identities are the weak form of `∂_tφ = −{ψ, φ}`, `∂_tω = −{ψ, ω} − {J, φ}`. Instance: `ψ = y` (velocity `(1, 0)`), `φ = f(x − t)`, `ω = 0`. It is a classical solution (`{ψ, φ} = −φ_x = −f′ = ∂_tφ`, and `{J, φ} = 0`), yet the first identity evaluates to `2 ∫∫ f′(x − t) η`, which is not zero. This refutes the next bullet ("Classical planar solutions are weak solutions of the planar form") and disagrees with the divergence forms written on the line after the display, which are correct.

   Smallest change: write the two identities as

       ∫∫ φ (∂_t η − ∇^⊥ψ·∇η) + ∫ φ₀ η(0) = 0,
       ∫∫ ω (∂_t η − ∇^⊥ψ·∇η) + ∫∫ J ∇^⊥φ·∇η + ∫ ω₀ η(0) = 0.

   On the instance the first becomes `∫∫ f′η − ∫∫ f′η = 0`. A Check with this travelling flux function would pin the sign.

2. **F02** (P2) The last Check of §2.1 calls `u = (−2y, 1)` the field `∇^⊥(x − y²)` with vorticity `−2`; it is `∇^⊥(x + y²)` with vorticity `+2`

   The Check (lines 396–399) is the non-example that shows the hypotheses of the stream-function form are needed, so a reader who recomputes it finds three of its five values wrong. With the Conventions' `∇^⊥ψ = (−∂₂ψ, ∂₁ψ)`: `∇^⊥(x − y²) = (2y, 1)`, whereas `(−2y, 1) = ∇^⊥(x + y²)`. For `u = (−2y, 1)`: `ω = ∂₁u₂ − ∂₂u₁ = +2 = Δψ`, `(u·∇)u = (−2, 0)`, `p = 2x₁` (these two are as printed), and `∮ Δψ ∂_xψ dx = +4π`, not `−4π`. The Check mixes the two fields.

   Smallest change: keep `u = (−2y, 1)`, and write "locally `∇^⊥(x + y²)`, has constant vorticity `2`" and "`∮ Δψ ∂_xψ dx = 4π`". The conclusion (a nonzero period, so no periodic pressure) is unchanged.

3. **F03** (P2) §3.1 defines Sobolev spaces of every real order on a torus without citing `TauCeti.UnitAddTorus.MemSobolev`, which the pinned Tau Ceti already has

   An implementer following §3.1 and the Mathlib contract ("the torus norms of §3.1 are defined here", lines 1425–1426) would build a second periodic Bessel-potential scale beside the library's. At the pin, `TauCeti/Analysis/Sobolev/Torus/Basic.lean` declares `TauCeti.UnitAddTorus.MemSobolev s p c`: a formal Fourier series `c : ℤ^d → ℂ` lies in `H^{s,p}(𝕋^d)` when `(1 + ‖n‖²)^(s/2) c(n)` are the Fourier coefficients of an `Lᵖ` function on `UnitAddTorus d`, for every real `s` and `1 ≤ p ≤ ∞` (with `memSobolev_zero_iff` and the Besov comparison in `Torus/Besov.lean`). At `p = 2` on `ℝ^d/ℤ^d` this is the same set of sequences as §3.1's `H^s`, with the comparable weight `(1 + |n|²)^s` in place of `(1 + 4π²|n|²)^s`. The README's own Check already computes the difference without naming its owner: for `f = e^(2πix)` the library's weight gives `2`, §3.1's gives `1 + 4π² ≈ 40.478`. (In dimension one the library also has `TauCeti.CircleSobolev s E`, with weight `(1 + |n|)^(2s)`, in `TauCeti/Analysis/Sobolev/Circle/Basic.lean`.)

   Smallest change: cite `TauCeti.UnitAddTorus.MemSobolev` at `p = 2` as the space on the unit torus, in §3.1, on its *Needs* line and under "From Tau Ceti"; keep §3.1 as the variant it is (a Hilbert norm on a lattice torus `ℝ^d/Λ`, normalised so that `H¹` is `‖f‖² + ‖∇f‖²`), saying so in one clause; and turn the `e^(2πix)` Check into the comparison with the library's weight: the two norms are equivalent with constants `(4π²)^(±|s|/2)`, and equal only at `s = 0`.

4. **F04** (P2) The identification of `curl(r⁻¹ψ e_θ)` with the three-dimensional Biot–Savart velocity in §1.4 is stated for vorticities to which IncompressibleFluids §6.2 does not apply

   The third bullet of §1.4 (lines 210–214) asserts, for every bounded `ω_θ` with `∫_H r′²(1 + r′² + z′²)^(−3/2)|ω_θ| < ∞`, that the field is "the three-dimensional Biot–Savart velocity of the vorticity `ω_θ e_θ` (IncompressibleFluids §6.2)". That section proves the formula for `u ∈ H¹_σ` with `ω ∈ L¹ ∩ L²`. Instance: `ω_θ = 1` on `{z′ > 1, r′ < z′^0.6}` and 0 elsewhere. The README's weight integrates to at most `∫₁^∞ z′^(1.8 − 3)/3 dz′ < ∞`, so it is admitted; but `∫ |ω_θ e_θ| dy = 2π ∫ r′ dr′ dz′ = π ∫ z′^1.2 dz′ = ∞`, and the Biot–Savart integrand `|ω|/|x − y|²` integrates like `∫ z′^(−0.8) dz′ = ∞`. So the vorticity is not in `L¹(ℝ³)` and the three-dimensional integral does not converge absolutely: the cited statement does not cover the case, and the bullet names no other provider. (The absolute convergence of the ψ-integral itself, which I checked from GS24 (2.7), is correct under the README's hypothesis: `√(rr′) F(s) ≈ (π/2) r² r′²/|·|³` at infinity.)

   Smallest change: restrict that last clause to the supplier's hypotheses, for instance "when moreover `ω_θ e_θ ∈ L¹ ∩ L²(ℝ³)`, that is `∫_H (|ω_θ| + |ω_θ|²) r′ dr′ dz′ < ∞`, and the field lies in `H¹`, it is the Biot–Savart velocity of IncompressibleFluids §6.2", which covers the README's two examples (compact support, Gaussian decay). The instance above is then excluded.

5. **F05** (P2) "For a product kernel the non-cutoff integrability implies the finite momentum-transfer condition" (§6.3) fails when `α` vanishes identically

   The bullet of §6.3 (lines 1139–1140) is false for the zero kernel: with `α ≡ 0` and `b` the Rutherford kernel `b(cos θ) ∼ θ⁻⁴` in `d = 3`, `B = α(r/2) b ≡ 0`, so `Λ(r) = 0 < ∞` for every `r`, while `∫ (1 − c²) b dc = ∞` by the README's own third Check. The inequality `sin²θ ≤ 4 sin²(θ/2)` gives `α(r/2) ∫ (1 − c²) b ≤ 8 Λ(r)`, which says nothing where `α(r/2) = 0`.

   Smallest change: "for a product kernel `α(r/2) b` with `α(r₀) > 0` for some `r₀`". The zero kernel is then excluded and the implication holds at `r = 2r₀`.

**Summary.** The design is careful and almost all of it survives recomputation, but it needs changes: the weak form of the planar MHD equations in §2.2 is written with the wrong sign (it is the time-reversed system, which classical solutions do not satisfy), one Check of §2.1 contradicts itself, §3.1 builds a Sobolev scale on tori that the pinned Tau Ceti already has without citing it, and two facts (the Biot–Savart identification of §1.4 and the product-kernel implication of §6.3) lack a hypothesis. There are five findings (one P1, four P2), seven small corrections and two format notes. This lane does not elaborate Lean, and a design has no `Suggested.lean`.

## C01 — Five locators point beside the passage they are cited for

Each sends a reader to the right paper and the wrong display. (i) §2.2: the planar equations `∂_tφ = {ψ, φ}`, `∂_tω = {ψ, ω} + {J, φ}` are LLZ26 (1.8), p. 5 (`LLZ26` lines 197–200), not (1.9), which is the flux function `Φ_ε`; and LLZ26 displays no `d`-dimensional system at (1.8) (it refers to another paper for the planar form), so the general system of §2.2 has no locator there. (ii) §5.1: "whose geodesics are the incompressible Euler flows" is the opening of Arnold1966 Section 10, p. 344 (`Arnold1966` lines 782–787), not Section 9, which defines the algebra (66) and the inner product (67). (iii) §6.7, last Check: BGSS23's Hamiltonian `H(φ, p)` is (1.4.2), p. 8 (`BGSS23` line 555); (1.4.4) is the rate function at time zero. (iv) §1.5: HHM25 (1.1)–(1.4) and its Section 2 give only the symmetric four-vortex system (`HHM25` lines 112–129, 516–538); the general `N`-vortex equations and the Hamiltonian `H = −(2π)⁻¹ Σ Γ_jΓ_l log|z_j − z_l|` are not there, so cite HHM25 (1.2) for the papers' case (as the fourth Check already does) and say that the general system is the classical one it specialises. (v) §3.3: JS24 (1.2), p. 5, is the forced Navier–Stokes system; the Leray–Hopf conditions are not stated there (JS24's Theorem 1.5 speaks of the unique solution for smooth data and forces), so the locator supports the equations and the `(2 + ½)`-dimensional reduction only.

## C02 — Linear inviscid damping on the periodic strip uses an operator §2.5 does not define

§2.6 says a solution of "the linearised equation of §2.5, mode by mode" exhibits linear damping on the channel or on the strip `(ℝ/Lℤ) × ℝ`, and its second Check works on the strip with `ψ̂₁ = −ω̂₁/(1 + η²)`. §2.5 defines `Δ_k⁻¹` only on a bounded interval `[a, b]` with Dirichlet conditions. Add to §2.5 the case of the whole line (the Fourier multiplier `−(k² + η²)⁻¹` on `L²(ℝ)`), or restrict the linear notion to the channel.

## C03 — The covariance rate of §6.6 integrates against a collision measure on pairs of phase-space points that is defined only for hard spheres

`C_t(h, k) = ½ ∫ f_t(z₁) f_t(z₂) Δh Δk dμ(z₁, z₂, σ)` is written with σ, as for a general kernel, but §6.1 defines only the measure `dμ_v(v_*, σ)` at one velocity, and the planned supplier section defines `dμ(z₁, z₂, ω)` for hard spheres. The two agree for hard spheres (the σ-kernel of §6.1's Check), so no value changes; say which is meant, or define `dμ(z₁, z₂, σ) = δ_{x₁−x₂} B dσ dv₁ dv₂ dx₁` in §6.1.

## C04 — Two citations in §4.2 are for settings the cited sections do not cover

The unbounded layer is given as "the periodic slab … of FluidInterfacesAndBoundaryLayersDictionary §1.1" with `Λ = 0`, but that section takes a lattice `Λ ⊆ ℝ^(d−1)`; the strip `ℝ^(d−1) × J` is not one of its slabs. And the infinite-Prandtl balance is called "the stationary Stokes system of EllipticSystemsAndElasticity §10.1", which is stated on a bounded connected Lipschitz domain of `ℝ^d` with `u ∈ H¹₀`; on the slab only its equation is used, as the supplier contract already says ("whose equation is"). Say the same in §4.2, and state the unbounded layer directly.

## C05 — Three *Needs* lines and the Dependencies paragraphs disagree

Layer 1's Dependencies says §§1.1–1.3 need CompressibleEulerEquations §§1.2–1.3, but the *Needs* lines of §§1.2 and 1.3 do not list it, while the third Check of §1.2 (the barotropic system with swirl) does use CompressibleEulerEquations §1.2. §5.1 lists DifferentialGeometry Layer 3, whose two-sided flows are for boundaryless manifolds, while §5.1 allows a boundary and uses no flow (its paths are data). Make each *Needs* line list what its section uses, with "(a Check)" where that is the only use.

## C06 — "Downstream consumers" reads as if the named sections sufficed to state each paper's main theorem

Two instances where they do not: GS24 Theorem 1.1 is about the unique axisymmetric solution of the Navier–Stokes vorticity equation with the measure `Γδ_C` as datum (GS24 (2.3) and Theorem 2.1), a solution concept that neither §§1.3–1.7 nor IncompressibleFluids provides (its weak and mild solutions have data in `L²` or critical spaces); MZ24 Theorem 1.1 needs Gevrey norms and the notion of an embedded eigenvalue of `R_{u,k}`, which §§2.5–2.6 name but do not define. The sentence says "needs", which is true; add that the consumer still defines its solution concept and function spaces, and that nobody owns those yet.

## C07 — `Orientation.rotation` is not in the file the Mathlib contract names

At the pin it is in `Mathlib/Geometry/Euclidean/Angle/Oriented/Rotation.lean`; `Mathlib/Analysis/InnerProductSpace/TwoDim.lean` has `Orientation.rightAngleRotation` only.

## N01 — The planned sections for HardSphereDynamicsAndKineticLimits are not yet in that roadmap's style

It cites the work as `BGSS2023` and writes its hard-sphere kernel `⟨w − v, ω⟩₊`; the planned text writes `BGSS23` and `⟨v₁ − v₂, ω⟩₊` (equivalent by `ω ↦ −ω`, as the text says). The package stage should use the supplier's key, locator form and sign.

## N02 — A Check that would pin §2.2

The travelling flux function of R01 (`ψ = y`, `φ = f(x − t)`) as a Check of the weak form; and in §3.1, the comparison of R03.

## Questions for the author

- The roadmap serves other roadmaps (its consumers are the thirteen papers' theorems), yet the Summary names no end goal; the filed text gives a census, not a goal. Is there a headline result this dictionary was written for first?
- §3.5's definition of anomalous dissipation cites only JS24, for which I found no journal version. Would a refereed source for the notion (for instance Drivas–Elgindi–Iyer–Jeong, Arch. Ration. Mech. Anal. 243 (2022), whose venue I confirmed but whose text I did not open) be added beside it?
- §3.4 says `TauCeti.SquareChartPartition.sobolevSpace` "exists on every compact boundaryless manifold"; the file's docstring refers to `TauCeti.exists_squareChartPartition`, which I did not open. Does it cover the trivial line bundle with the hypotheses §3.4 uses?

## Verified sound

**Gate outputs.** Dependency check: `candidate: FluidMechanicsAndKineticTheoryDictionary is not in the merge order yet; checked as if placed after FluidInterfacesAndBoundaryLayersDictionary`, `depcheck: 88 roadmaps, 369 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: citations of FluidInterfacesAndBoundaryLayersDictionary read at the head of its open pull request; `sections: 0 finding(s)` (no CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line).

**Principles.** No route-specific shortcut, no re-planned roadmap, no upward supply, no algorithm, no machine path, no LaTeX delimiters. The three planned supplier sections are declared in the plan with supplier and layer (IncompressibleFluids Layer 4; HardSphereDynamicsAndKineticLimits Layers 9 and 10, all on main), listed under their suppliers as sections the package adds, and used through seven `gap:` prerequisites that all have entries. I found no roadmap, Mathlib or Tau Ceti declaration that states any of the three (searches for the Reynolds number, Maxwellians of general mass, collision increments on main, in the open pull requests and at the pins; HardSphereDynamicsAndKineticLimits §9.4 uses `c·M` without defining it).

**Adversarial table** (sampled targets, Summary facts, and every target a finding touches).

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §1.3 `ω_θ = ∂_z u_r − ∂_r u_z` | `u = (0, 0, x₁² + x₂²)`; strain `(x₁, x₂, −2x₃)` | curl `= (2x₂, −2x₁, 0) = −2r e_θ`; `r⁻¹∂_r(r²) − 2 = 0` | true | none |
| §1.4 elliptic form of `F` | `s = 1`, `k = 2/√5` | quadrature `0.3931751484`; `(2/k − k)K − (2/k)E = 0.3931751484` | true | none |
| §1.4 asymptotics | `s = 100`; `s = 0.01` | `F = 1.52510e−3` vs `(π/2)10⁻³ = 1.57080e−3`; `F = 2.389613` vs `log 80 − 2 = 2.382027` | true | none |
| §1.4 `F > 0`, decreasing | sign of `∫ cos 2a · w`, `∫ cos 2a · w³` with `w` decreasing | both positive; `F′ = −⅛ ∫ cos 2a · w³ < 0` | true | none |
| §1.4 Biot–Savart identification | `ω_θ = 1` on `{z′ > 1, r′ < z′^0.6}` | README weight `≲ ∫ z′^(−1.2) < ∞`; `‖ω‖_{L¹(ℝ³)} = ∞`; `∫ |ω|/|y|² = ∞` | unsupported | R04 |
| §1.5 two vortices | `Γ₂ = −Γ₁`; `Γ₁ + Γ₂ ≠ 0`; `N = 1` | `ẇ = 0`, both `ż = −(iΓ₁/2π) w/d²`, speed `|Γ₁|/(2πd)`; `ẇ = (i/2π)(Γ₁+Γ₂) w/|w|²`; `ż = 0` | true | none |
| §1.5 Hamiltonian form, scaling | `∂H/∂y_j` vs `Γ_j Re ż_j`; `z ↦ λz, t ↦ λ²t` | both `−(2π)⁻¹ Σ Γ_jΓ_l (y_j − y_l)/|·|²`; both sides scale by `λ⁻¹` | true | none |
| §1.5 four-vortex reduction | `Γ = (π, π, −π, −π)` | prefactor `(i/2π)π = i/2`, signs `+, −, −`: HHM25 (1.2) | true | C01 (iv) |
| §1.7 Kelvin–Saffman | two forms; `Γ = 4π, r₀ = 1, νt = 1`; `∫₀^t V` | constant `½(1 − γ_E + log 2) = 0.5579658`; `V = 0.8283286`; `tV + Γt/(8πr₀)` | true | none |
| Reynolds section (planned) | unit change `(a, b)`; Lamb–Oseen at `L = √(νt)` | every term gains `a/b²`; `Re′ = Re`; `(1 − e^(−1/4))/(2π) = 0.0352049` | true | none |
| §2.1 stream-function form | strip period; `u = (−2y, 1)` | `(y₂ − y₁)∮ Δψ ψ_x = ∮u₁u₂(y₁) − ∮u₁u₂(y₂)` holds; `ω = +2`, `ψ = x + y²`, period `+4π` | Check false as printed | R02 |
| §2.1 other Checks | disc flow at `r = 1`; circular flow; `Δψ = F(ψ)` | `u·ν = (1 − 1/r²) cos θ = 0`; `p′ = v²/r` matches `circularPressure`; `{ψ, F(ψ)} = 0` | true | none |
| §2.2 planar form | `u·∇φ`, `curl((B·∇)B)` | `−{ψ, φ}`; `{J, φ}` | true | none |
| §2.2 weak form | `ψ = y`, `φ = f(x − t)` | README identity `= 2∫∫ f′η ≠ 0`; corrected `= 0` | false | R01 |
| §2.3 Kelvin–Stuart (Summary fact 1) | `ε = ½`, origin; `ε = 0` | `ψ = log √3 = 0.549306`, `−Δψ = −1/3 = −e^(−2ψ)`; velocity `(tanh y, 0)` | true | none |
| §2.5 `‖Δ_k⁻¹‖` | `k = 1` on `[0, 1]` | `1/(1 + π²) = 0.0920` | true | C02 |
| §2.6 Couette, tanh layer | `ω₁(0) = e^(−y²)`; `ψ_ε − ψ₀` | `‖ω₁‖ = (π/2)^(1/4)` constant, `ψ̂₁ = −ω̂₁(η + t)/(1 + η²)`; `ε cos x/cosh y + O(ε²)` | true | C02 |
| §3.1 norms | `e^(2πix)` on `ℝ/ℤ`; `d = 2, k = 2, 2πξ = (1, 1)` | `1 + 4π² = 40.478` (library weight: 2); weights 6 and 9 | true; duplicated | R03 |
| §3.3 Leray–Hopf | mode `e^(−4π²ν|ξ|²t) cos(2π⟨ξ, x⟩) a`, `a ⊥ ξ`; `(2 + ½)` fields | `div u = 0`, `(u·∇)u = 0`, `Δu = −4π²|ξ|²u`; third component is advection–diffusion with `κ = ν` | true | C01 (v) |
| §3.4 mixing | shear with `sin 2πy`; universal `s′ = 0`; interpolation | norm constant; `‖e‖_{H^(−s)} > 0` at every `t`; rate `γs/s₁` | true | none |
| §3.5 anomalous dissipation | `u = 0`; Lipschitz `u`; `θ_in = H` | `≤ κT‖∇θ_in‖²`; `≤ κT e^(2LT)‖∇θ_in‖²`; identity `‖w(T)‖² + 2κ∫‖∇θ‖² = 2κ∫∫∇θ·∇H` rederived | true | none |
| §3.6 Batchelor | `|k|⁻²` spectrum; dyadic; cube cut-off; `u = 0` | `2π log N + O(1)`; `≍ log₂ N`; `log(√d N) ≤ 2 log N` for `N ≥ √d`; `‖Π φ₀‖² + t‖g‖²` | true | none |
| §4.1 Rayleigh number | rescaling `(a, b, c)`; nondimensionalisation; `H = 10` | `Ra′ = Ra`; coefficient `gαΔT d³/(νκ)`; `Ra = 1000` | true | none |
| §4.2 rescaling, elimination | height `H` to 1; `Δ²u_d` | factors `H³` and `H²`; `Δ²u_d = −Ra Δ′T`, as CM25 (5) | true | C04 |
| §4.3 limsup | `sin(log(1 + t))`, `t₀ = 10⁵` | mean `−0.681860`; limsup `√2/2` | true | none |
| §4.4 Nusselt | conduction state, both conventions | `1`; `1/H`, `Nu_phys = 1`; `u′_dT′ − ∂′_dT′ = H(u_dT − ∂_dT)` | true | none |
| §5.1 distance | circle; unit disc half turn | `|a|√(2π)`; length `π√(π/2) = 3.9374`, `‖R_π − id‖ = √(2π) = 2.5066` | true | C01 (ii), C05 |
| §6.1 bound on `K_φ` (Summary fact 3) | level-set mean and square of `v′ − v` | `−sin²(θ/2)(v − v_*)`; `|v − v_*|² sin²(θ/2)` | true | none |
| §6.1 hard-sphere σ-kernel | `d = 3`, the README's `v, v_*, φ` | ω-form `1.837431`, σ-form with `r/4`: `1.837430` (quadrature) | true | none |
| §6.2 Maxwellian Check | `Λ ≲ r^(−a)` | `∫₀ r^(d−a) dr` finite iff `a < d + 1` | true | none |
| §6.3 conditions | `θ^(−2−2s)`; Rutherford; `(1 + c)⁻¹`; `α ≡ 0` | `θ^(1−2s)`; `θ⁻¹`; `∫(1 − c) < ∞` but `Λ = ∞`; `Λ ≡ 0` with divergent momentum transfer | bullet false at `α ≡ 0` | R05 |
| §6.4 `Σ_j ∂_j a_ij` (Summary fact 4) | `α = r^(−1.3)`, `z = (0.4, −0.7, 0.9)` | formula `(−0.62555, 1.09471, −1.40749)` | true | none |
| §6.5 adjoint | `K_ψ(v, v_*) + K_ψ(v_*, v)` | `∫ B Δψ dσ` | true | none |
| §6.6 covariance | quadratic form; `V(a, b) = U*(T − b, T − a)` | `C₀(Σ…) + ∫ C_r(Σ_{t_i ≥ r}…) ≥ 0`; `V(a, b)V(b, c) = V(a, c)` | true | C03 |
| §6.7 tilted equation | `∂H/∂p` | gain `e^(−Δp)` minus loss `e^(Δp)` | true | C01 (iii) |
| §6.8 Landau | weak form; `φ = |v|²`; Coulomb | `a:∇²φ + 2b·∇φ` rederived; `2 tr a + 2b·z = 0`; `div b = −8πδ₀`, `−∂_ij(−Δ)⁻² ↔ a/(8π)` | true | none |
| Maxwellian section (planned) | `M_{1,0} + M_{2,0}`, `d = 2` | before `0.102002`, after `0.100498`; `2/√(2π) = 0.797885` | true | none |
| Collision-increment section (planned) | `¼`-form of HardSphereDynamicsAndKineticLimits §10.2 | equals `½ ∫ ⟨w − v, ω⟩₊ g g_* Δψ` by the involution Θ | true | N01 |

**Sources.** 16 texts read in the cache; all 15 sampled targets checked at their locators, plus §§1.1, 1.2, 1.6, 1.7, 2.3–2.5, 3.2, 3.4, 4.3, 4.4, 6.1, 6.3–6.5, 6.7. Correct as cited: GS24 (1.3)–(1.6), (2.1)–(2.7), pp. 1–3 and 7–8; CCSV26 (1.4)–(1.7), pp. 2–3; EHSX26 (1.1)–(1.4), pp. 2–3; LLZ26 (1.3)–(1.6), Theorem 1.6; EFRS25 p. 4 and Theorem 1.3; MZ24 (1.1)–(1.6), pp. 1–2, and p. 6; CR26 Theorem 1.2, Corollaries 1.3–1.4, (1.2)–(1.5), pp. 1–3; JS24 (ADV-DIFF), (E), (AD), Remark 1.2, Theorem 1.5 (ii); OttoSeis2011 (1)–(4), (7); CM25 (1)–(6), Definition 1.1, Corollary 1.3; Arnold1966 (66)–(67), p. 340; ISV26 (1.1)–(1.2), Theorem 1.1, pp. 1–3; Villani25 (4.12), (5.9), Section 23.2, (23.5); BGSS23 (1.2.2), (1.3.4)–(1.3.7), (1.4.6)–(1.4.7), (6.1.2)–(6.1.4), Definition 6.1.1, pp. 4, 6, 9, 58; GuillenSilvestre2025 (1.1)–(1.2), Theorem 1.2. The five slips are in C01. The manifest records all 16 cited works.

**Library names at the pin** (each opened): `Orientation.biotSavartKernel` (`TauCeti/Analysis/PDE/Incompressible/BiotSavart/Basic.lean`), `Orientation.scalarVorticity`, `Orientation.circularFlow`, `TauCeti.circularPressure`, `Orientation.fderiv_circularFlow_apply_self_add_gradient_circularPressure` (hypotheses: ρ continuous, differentiable at `‖x‖²`, as the README says), `Orientation.lambOseenVelocity`, `TauCeti.fderiv_apply_self_add_gradient_neg_norm_sq_div_two_eq_zero`, `TauCeti.Real.legendreK`, `TauCeti.Real.legendreEc` (modulus convention), `TauCeti.PDE.existsUnique_isWeakSolutionDirichlet`, `TauCeti.timeDependentFlowOf`, `TauCeti.SquareChartPartition.sobolevSpace`, `TauCeti.SquareChartPartition.exists_norm_ofMemSobolev_le`, `TauCeti.Diff`, `TauCeti.riemannianVolume`; Mathlib `Orientation.rightAngleRotation`, `crossProduct`, `curveIntegral`, `Real.eulerMascheroniConstant`, `IsPicardLindelof`, `UnitAddTorus.mFourierCoeff`, `MeasureTheory.Measure.toSphere`, `IsZLattice`, `MeasureTheory.VectorMeasure`, `ProbabilityTheory.IsGaussianProcess`, `Submodule.starProjection`, `TemperedDistribution.MemSobolev`. All in the files named, except `Orientation.rotation` (C07).

**Supplier citations resolved** (on main unless said): IncompressibleFluids Conventions, §§1.1, 4.1, 4.3, 6.1, 6.2; FluidInterfacesAndBoundaryLayersDictionary §§1.1, 1.2, 1.3, 2.1, 2.2, 6.1 (at the head of its open pull request; it adds a new roadmap and is earlier in the merge order); HardSphereDynamicsAndKineticLimits §§2.1, 2.2, 3.4, 9.1, 10.2, 10.3; CompressibleEulerEquations §§1.2, 1.3, 4.1; QuasilinearHyperbolicSystems §5.3; EllipticIntegrals §1.1; PDE §4.2; ClassicalErgodicTheory §3.6; EllipticSystemsAndElasticity §10.1; DifferentialGeometry Layers 3 and 12 (items 3.5, 12.3, 12.4); GeometricTopology §3.1; OptimalTransport §§5.9, 7.4; ExponentialIntegrators §1.1; WienerChaosAndMalliavinCalculus §1.1; StochasticCalculus §1.1; HilbertTransformAndLittlewoodPaleyTheory §§3.1, 3.2. Each exists and states what is used, with the two reservations of C04.

**Duplication audit.** By object, on main, at the open heads and at the pins: point vortices, Stokes stream function, Kelvin–Stuart, Rayleigh–Bénard and Nusselt, Landau kernel and equation, collision kernels without cutoff, inviscid damping, anomalous dissipation, Batchelor, vortex filaments, Rayleigh operator, collision increments: stated nowhere else. Tau Ceti has the periodic Sobolev scale (R03) and nothing else of this roadmap's statements. The open roadmap IncompressibleFlows plans transport, the heat and Stokes operators and Leray–Hopf solutions on `UnitAddTorus d`; this design states the definitions of §§3.2–3.3 on lattice tori because that roadmap is not in the merge order and may not be cited as a supplier; no change is asked of this design on that account (see the last section).

Overlap check: read FluidInterfacesAndBoundaryLayersDictionary, IncompressibleFluids, HardSphereDynamicsAndKineticLimits, IncompressibleFlows, StokesReciprocity; shear flows, slabs, wall conditions, distributional Euler solutions and vorticity functions: FluidInterfacesAndBoundaryLayersDictionary (cited); Rayleigh operator and inviscid damping: this roadmap (the other names them among its consumers); whole-space solutions, vorticity, Biot–Savart: IncompressibleFluids (cited); hard-sphere operator, Maxwellians, mild solutions: HardSphereDynamicsAndKineticLimits (cited); Leray–Hopf solutions and transport on tori: this roadmap for the definitions, IncompressibleFlows (open) for the theory.

**Completeness.** Every section has its hypotheses, a locator (or is the roadmap's own computation) and a *Needs* line; every layer its Examples and Dependencies. The layers are the roadmap's own (subject areas in the filed order, convection split off); no layer follows a source's contents. No Check tests nothing; two are false as printed (R01's bullet, R02).

Downstream use: inviscid damping (§2.6), 6 clauses: shear → FluidInterfacesAndBoundaryLayersDictionary §2.2; channel or strip → its §1.1; velocity–pressure solution with zero force → its §2.1; no-penetration → its §1.2; the three `L²` limits and the mean → §2.6 with Mathlib `MeasureTheory.Lp`; linear version → §2.5 (on the strip: no provider, C02).
Downstream use: weak solution of the Boltzmann–Langevin equation (§6.6), 6 clauses: background → HardSphereDynamicsAndKineticLimits §10.3 or §6.2; `L_t`, `L_t^*` → §6.5; evolution family → data, in the form of ExponentialIntegrators §1.1; Δh → the planned Layer 10 section; collision measure → the same for hard spheres (general kernel: C03); Gaussian process → Mathlib `ProbabilityTheory.IsGaussianProcess`.
Downstream use: Nusselt number (§4.4), 4 clauses: solution → §4.2; slab → FluidInterfacesAndBoundaryLayersDictionary §1.1; long-time horizontal average → §4.3; vertical integral → Mathlib `intervalIntegral`.
The statements were taken from the filed text, which asks for the definitions themselves; the consumers' theorems need more (C06).

**Copyright.** Source independence: 16 passages compared with 16 sources, none shared beyond formulas and forced phrases (longest run: five words, "radial solutions with disjoint supports", EFRS25 line 153); largest share GS24, 18 of 131 locators; contents compared with GS24 (Sections 1, 1.2, 2.1): independent (§§1.3, 1.4 draw on its Section 2.1, §§1.6, 1.7 on its Section 1, in the opposite order).

Research link: the sections are the definitions in which Gallay–Šverák 2024, Masmoudi–Zhao 2024, Bodineau–Gallagher–Saint-Raymond–Simonella 2023, Imbert–Silvestre–Villani 2026, Guillen–Silvestre 2025, Chanillo–Malchiodi 2025 and Cooperman–Rowan 2026 state their main theorems; rests on the README's "Downstream consumers" and on those texts, read at the cited theorems.

Scope: mainstream mathematics — analysis of fluid and kinetic equations; definitions stated in Ann. of Math. 198–199 (2023–24), Invent. Math. 237–245 (2024–26), Duke Math. J. 174–175, Acta Math. 234 (2025); venues read from the manifest's DOIs; JS24 is a preprint, counted with Arch. Ration. Mech. Anal. 243 (2022).

**Filed text.** Compared section by section with the filed text (board issue 41462): 29 definitions in five filed layers, the "Builds on" list and the rules. The filed citations of two roadmaps that are in no merge order (the plane potential flow roadmap and the periodic flows roadmap) are replaced as the design's report records, by sections of this roadmap or by FluidInterfacesAndBoundaryLayersDictionary and Tau Ceti; the three units the filed text calls planned are planned supplier sections. One sentence of a filed Check (that the converse in the Boltzmann equation's third Check fails) is not carried, with a reason that holds: it needs an existence theorem. R01 concerns the design's own writing-out of the filed "distributional solutions"; R02–R05 concern additions.

Filed text: 29 sections compared; departures: none

## Not verifiable

- `TauCeti.exists_squareChartPartition` and the claim of §3.4 that the two Sobolev definitions agree on a flat torus: not opened beyond the docstring (a question above).
- The published versions of the sixteen sources: the arXiv, Numdam and institute-preprint texts were read; the numbering was not compared with the journals'.
- LLZ26, CM25 and Villani25 were read through OCR; displays there were checked for their numbers and structure, not symbol by symbol.
- Elaboration: not available in this lane, and a design has no Lean file.

## Source issues

- **Misprint** in CR26 at Corollary 1.4, p. 3 (arXiv v1): the source says the two-sided bound for the expected squared norm of the projected scalar has constants proportional to the `L²` norm of `g`; it should be proportional to its square, the left side being quadratic in `g`; affects nothing.

## For the human reviewers

- The open roadmap IncompressibleFlows plans Leray–Hopf solutions and transport on unit tori; `design/README.md` §§3.2–3.3 state the definitions on lattice tori, since that roadmap is in no merge order. Which of the two should own them is yours to decide.
- JS24 (arXiv:2409.03599), the only source of §3.5's definition, and Villani25 (arXiv lecture notes), the source of the weak forms in §§6.1, 6.2 and 6.8, have no journal recorded in `sources.toml`; a web search found none for JS24.
- OttoSeis2011 was read from the preprint server of the authors' institute (licence class `institutional` in `sources.toml`).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "753f1801f4ea8ea1ba8396dc00a9cce41016f0d8", "job": "REV-DESIGN-FluidMechanicsAndKineticTheoryDictionary", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
