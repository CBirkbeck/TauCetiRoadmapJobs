<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35373#issuecomment-7750983760 -->
Red team round 2 pass b (claude) of ad60d3f

Verdict: accepted

**Source independence:** 11 passages compared with 9 sources (GS26 p. 4 and Theorem 1.6 against §1.2 and §2.4; Zla25 (1.1)–(1.2) and KYZ17 Definitions 1.1–1.2 against §4.1–§4.2; Zla26 (1.1)–(1.2) against §2.3; EPP25 pp. 3–4 against §2.1 and §3.2; IM26 (1.21)–(1.23) against §7.3 and the docstring of `blasiusProfile_spec`; IM26b Lemma 1.1 against §7.4; DdPMW26 (1.6)–(1.9) against §6.4; WW24 (2.3), (2.9)–(2.10) against §6.3; CEG26 pp. 7–8 against §5.2–§5.3), none shared beyond formulas and lists of conditions the mathematics forces; largest share CEG26, 18 of about 103 locators; contents compared with CEG26 (introduction, preliminaries, a priori estimate, local existence, singularity formation, Dirichlet-to-Neumann map): independent, no layer corresponds to a section of it.

**Research link:** The definitions are those in which Córdoba–Enciso–Grubic (2023), Wahlén–Weber (2022), Dávila–del Pino–Musso–Wheeler (2024), Iyer–Masmoudi (2020, 2022), Zlatoš (2023, 2025), Kiselev–Yao–Zlatoš (2015), Masmoudi–Zhao (2020) and Geng–Shen (2024) state their main theorems; rests on the README's Downstream consumers and on the sources read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

Accepted; three small corrections and three format notes, none blocking. Every finding and
correction of the first round is repaired at this head, no repair introduced an error, and the
second full pass found no false or unowned statement. No finding is numbered (S01 is not used).

Source independence: 11 passages compared with 9 sources (GS26 p. 4 and Theorem 1.6 against §1.2 and §2.4; Zla25 (1.1)–(1.2) and KYZ17 Definitions 1.1–1.2 against §4.1–§4.2; Zla26 (1.1)–(1.2) against §2.3; EPP25 pp. 3–4 against §2.1 and §3.2; IM26 (1.21)–(1.23) against §7.3 and the docstring of `blasiusProfile_spec`; IM26b Lemma 1.1 against §7.4; DdPMW26 (1.6)–(1.9) against §6.4; WW24 (2.3), (2.9)–(2.10) against §6.3; CEG26 pp. 7–8 against §5.2–§5.3), none shared beyond formulas and lists of conditions the mathematics forces; largest share CEG26, 18 of about 103 locators; contents compared with CEG26 (introduction, preliminaries, a priori estimate, local existence, singularity formation, Dirichlet-to-Neumann map): independent, no layer corresponds to a section of it.

Research link: The definitions are those in which Córdoba–Enciso–Grubic (2023), Wahlén–Weber (2022), Dávila–del Pino–Musso–Wheeler (2024), Iyer–Masmoudi (2020, 2022), Zlatoš (2023, 2025), Kiselev–Yao–Zlatoš (2015), Masmoudi–Zhao (2020) and Geng–Shen (2024) state their main theorems; rests on the README's Downstream consumers and on the sources read.

## Repairs of round 1, checked at this head

| earlier remark | repaired passage at this head | status |
| --- | --- | --- |
| pass b, F01 (P2): `solenoidalClosure` with Lebesgue measure at p = ∞ | §1.2, README lines 185–187: "with ν Lebesgue measure on ℝ^d it is the image under extension by zero of L^p_σ(Ω) for p < ∞ and of C_(0,σ)(Ω) for p = ∞"; the docstring of `solenoidalClosure` (Suggested.lean lines 74–76) says the same | repaired; on the disc witness 1_(r<1/2)x^⊥ is at distance ≥ 1/4 from the closure, as the sentence now implies |
| pass b, F02 (P2): Weyl's lemma uncited in §2.3 | first Check of §2.3, lines 443–447: "its components are weakly harmonic (Δv₁ = ∂₁ div v − ∂₂ curl v and Δv₂ = ∂₂ div v + ∂₁ curl v); by Weyl's lemma (PDE §3.1) v agrees almost everywhere with a harmonic field h"; `*Needs:*` (lines 422–428), Layer 2 Dependencies (618–621) and the PDE contract (1343) list PDE §3.1 | repaired; identities recomputed (∂₁(∂₁v₁ + ∂₂v₂) − ∂₂(∂₁v₂ − ∂₂v₁) = Δv₁, the other likewise); PDE §3.1 on main states Weyl's lemma for locally integrable functions and Liouville; `TauCeti.WeaklyHarmonicOn.exists_harmonicOnNhd_ae_eq` exists at the pin, for values in a finite-dimensional space |
| pass a, C01: closed-form lemmas need a Hilbert form domain | §2.4 route, lines 551–554: "V(Ω) with the W^(1,2) inner product (ju, jv) + q(u, v) is one, its norm being equivalent to that of `stokesFormSpace Ω`, and the operator along j is unchanged by this continuous linear equivalence" | repaired; `ContinuousLinearMap.closedFormOperator_comp_continuousLinearEquiv` at the pin takes `e : V' ≃L[𝕜] V` with `V'` only seminormed and gives equality of the two operators, which is what the clause uses |
| pass a, C02: "all four spaces are closed" | line 194: "The last three spaces of the list are closed, …" | repaired |
| pass a, C03 and pass b, C05: bijection in §1.1 | lines 155–157: "Composition with the quotient map ℝ × [a, b] → (ℝ/Lℤ) × [a, b] is a bijection from the continuous functions on the channel onto the continuous L-periodic functions …" | repaired |
| pass a, C04: DEJ24 Lemma 3.9 cited for the rectangular torus | line 347–348: the sentence carries no citation; the lemma stays in the second Check of §2.2 | repaired |
| pass a, N01: whole-space comparison named a Check | Summary line 38–39 ("the Stokes semigroup by a theorem"), Scope line 1255–1256, contract line 1330–1331 | repaired |
| pass a, N02: docstring of `blasiusProfile_spec` | Suggested.lean lines 227–228: "print the variable `z = y/√(x + x₀)` with `V = (z f′ − f)/√(x + x₀)`, a combination that is not divergence-free" | repaired; U_x + V_y = −zf″/(2s) + zf″/s = zf″/(2s) |
| pass a, N03: `Metric.hausdorffDist` in §6.4 | line 1044 | repaired |
| pass b, C01: third conjunct of `blasiusProfile_spec` | the theorem has two conjuncts (Suggested.lean lines 231–235); §7.3 headline: "Its values on the wall are the second Check below" | repaired |
| pass b, C02: closing line of the References | line 1400: "Locators are to the arXiv versions listed above" | repaired |
| pass b, C03: Zla25 Theorem 1.3 in §4.2 | lines 814–816: "are theorems, cited as remarks." | repaired |
| pass b, C04: CEG26 (4.5) without the truncation | lines 918–921: "asks a(z) ≥ c\|z − z_*\| for a closed interface with one corner z_*; the truncation by 1 … is this roadmap's" | repaired |
| pass b, N01: DEJ24's parameter | Conventions table row (line 101) and §4.1 lines 751–753: "their exponent, which they call α, is written a here" | repaired |

The two questions of pass b were answered in the text where needed: the first Check of §1.2 now
reads "the restriction to the closure of a bounded Lipschitz domain of a C¹ field on ℝ^d", which
is what GeometricMeasureTheory §6.2 covers.

## C01 — The first headline holds without connectedness

`solenoidalClosure_eq_solenoidalLp_of_isLipschitzDomain` and the headline bullet of §1.2 assume Ω
bounded, connected and Lipschitz. An implementer who needs the identification on a domain with
two components (two disjoint discs) cannot use it, although it is true there. Connectedness is
used by the route only (Bogovskiĭ's operator of EllipticSystemsAndElasticity §2.3), not by the
statement: at a frontier point the chart of `Set.IsLipschitzDomain` shows Ω inside a cylinder as
the region above a graph, which is connected, so each frontier point lies in the closure of one
component only; the frontier is compact, so there are finitely many components, with pairwise
disjoint compact closures, and each is a Lipschitz domain. A solenoidal test field of Ω is a
finite sum of solenoidal test fields of the components, and a field satisfying the no-penetration
condition on Ω satisfies it on each component (multiply φ by a cutoff equal to 1 near one closure
and 0 near the others). So both sides are the direct sums over the components. The author would
either drop `hconn` (keeping it in the route as "apply the connected case to each component"), or
say in §1.2 that connectedness is the route's hypothesis and the statement extends componentwise.

## C02 — The second Check of §6.1 differentiates a profile it assumes only continuous

"For a shear (U(Y), 0) with U continuous and nowhere zero, … γ = −U′ ∘ Y(ψ) … is a vorticity
function" (lines 972–973): for a continuous U that is not differentiable there is no U′, and ψ
with ψ_Y = U is not C², as the section requires of a stream function. Under the section's
standing hypothesis U = ψ_Y is C¹, and then the Check is true (ψ_YY = U′, vorticity −U′). Write
"with U of class C¹ and nowhere zero".

## C03 — The kernel headline is also true at α = 0, which the Conventions already use

`inner_gsqgKernelVelocity_eq_fourierInv` and the headline bullet of §4.1 ask 0 < α < 1/2, while
the kernel law is defined for 0 ≤ α < 1/2 and the Conventions and the second Check of §4.1 use
the identification at α = 0 ("u = K₂ ⋆ θ"). The statement as typed holds at α = 0 too:
`gsqgConstant 0` = 1/(2π), the kernel is J(x − y)/(2π|x − y|²) = K₂, and the transform of K₂ is
J applied to the transform of ∇((2π)⁻¹ log|x|), that is J(2πiξ)(−1/(4π²|ξ|²)) = −iJξ/(2π|ξ|²),
which is the symbol −2πi Jξ (2π|ξ|)^(−2) of the Fourier law; the symbol times θ̂ is integrable
since |ξ|⁻¹ is integrable near 0 in the plane. The restriction to α > 0 comes from the route
(RieszPotentialTheory §1.2 needs 0 < 2 − 2α < 2). The author would either state the headline for
0 ≤ α < 1/2, with the case α = 0 by the transform of the logarithm, or say in the bullet that
α = 0 is the Biot–Savart law of IncompressibleFluids §6.2 and is excluded by the route only.

## N01 — The first fact of §2.3 uses the decay of K₂ ⋆ w at infinity without a route

"On ℝ², K₂ ⋆ w is a velocity of w" (line 430) includes the third condition of the definition (the
essential supremum outside B_R tends to 0), and the first Check rests on it; IncompressibleFluids
§6.2 gives boundedness only. One line would do: |K₂ ⋆ w(x)| ≤ r‖w‖_∞ + (2πr)⁻¹ ∫_(B_R(x)) |w| +
‖w‖₁/(2πR) for 0 < r < R, and ∫_(B_R(x)) |w| → 0 as |x| → ∞.

## N02 — The Galilean Check of §2.1 does not say what becomes of the force

§2.1 allows a force f; (v(t, x − ct) + c, p(t, x − ct)) solves the equations with the force
f(t, x − ct), not with f (line 333). Add "with the force translated likewise" or "for f = 0".

## N03 — The second Check of §6.2 needs D connected, or p defined by the formula

"p + |∇ψ|²/2 + gY + Γ(ψ) is constant on D" (line 997) is the definition of p in the third Check of
§6.1; for a given pressure it holds on each connected component of D. The first Check of §5.1
says "on connected Ω(t)" for the same step; say it here too.

## Tables

### Declarations of `Suggested.lean` (14 read; elaborated types compared with the README)

I ran no Lean. The elaborated types provided with the review were compared with the README
statements, declaration by declaration; none lost a binder its statement needs, and the only
change since round 1 is the intended one (two conjuncts in `blasiusProfile_spec`).

| declaration | context in scope | instances computed | result |
| --- | --- | --- | --- |
| `solenoidalClosure` (abbrev) | E real inner product, finite-dimensional, Borel; ν finite on compacts; `Fact (1 ≤ p)` | Ω = ∅: {0}. Disc, p = ∞, ν either measure: 1_(r<1/2)x^⊥ at distance ≥ 1/4, outside the closure | body is the stated closure; docstring now right at p = ∞ |
| `solenoidalClosure_eq_solenoidalLp_of_isLipschitzDomain` | 1 < p, p ≠ ∞, bounded, `IsConnected`, `IsLipschitzDomain E'` | `TauCeti.solenoidalLp E p (volume.restrict Ω)` is the annihilator of ∇φ, φ ∈ 𝓓(⊤, ℝ), for the restricted measure: the no-penetration subspace. d = 1, Ω = (a, b): left {0} (u′ = 0 with compact support), right {0} (∫uφ′ = 0 for all φ on ℝ gives u constant, then u(φ(b) − φ(a)) = 0). d = 0: both {0}. Slit disc (not Lipschitz): ∫u·∇(ρθ) = 2π∫ρη′ ≠ 0 separates the sides. Two disjoint discs: both sides are direct sums (C01) | true; `hconn` not needed for truth |
| `stokesFormSpace`, `dirichletForm`, `IsStokesPair` (defs) | same E | Ω = ∅: span ∅ = {0}, the only pair is (0, 0). Ω = ℝ^d, u a solenoidal test field: q(u, v) = −(Δu, v), so (u, Δu) is a pair | real bodies on pinned carriers; agree with §2.4 |
| `exists_isSelfAdjoint_stokesOperator` | same E | j(V) lies in the L² closure of the test fields and contains them, so f is determined by u (single-valued); (Au, u) = −q(w, w) ≤ 0; t‖u‖² + q(u, u) = 0 gives u = 0; the shifted form is coercive for every t > 0 with constant min{1, t}; A = −(form operator), so the pinned resolvent at −t of the form operator gives t in the resolvent set of A. Ω = ∅ and d ≤ 1: zero space | true; the graph clause fixes A |
| `isStokesPair_top_iff_mem_graph_generator_stokesSemigroup` | ν = 1 : ℝ≥0, p = 2 | generator graph is Δu = w in distributions (pinned lemma, ν ≠ 0). ⇒: Δu − f ∈ H⁻¹ annihilates solenoidal test fields, so it is a gradient ∇π with Δπ = 0 and ∇π ∈ H⁻¹(ℝ^d), hence 0. ⇐: u ∈ H², integrate by parts. d = 1: `solenoidalLp` is {0} | true; not one library lemma |
| `gsqgConstant`, `gsqgKernelVelocity` (defs) | `Fact (finrank ℝ F = 2)`, orientation explicit | C₀ = 1/(2π); C_(1/2) = 2Γ(3/2)/(2πΓ(1/2)) = 1/(2π); integrand at y = x is 0 by `0 ^ negative = 0` in Mathlib, a null set | agree with §4.1 |
| `inner_gsqgKernelVelocity_eq_fourierInv` | 0 < α < 1/2, θ real Schwartz | kernel of (2π\|ξ\|)^(−s), s = 2 − 2α, n = 2: Γ((n − s)/2)/(2^s π^(n/2) Γ(s/2)) \|x\|^(s−n) = Γ(α)/(π4^(1−α)Γ(1 − α)) \|x\|^(−2α) =: c\|x\|^(−2α); −J∇(c\|x\|^(−2α)) = 2αc Jx\|x\|^(−2−2α); 2αc = 4^αΓ(1 + α)/(2πΓ(1 − α)) = C_α. Symbol: ∇ ↦ 2πiξ, so −J∇ ↦ −2πiJξ. α = 0 by the logarithm (C03) | true; sign and constant agree |
| `IsStationaryPrandtlSolution`, `blasiusVariable`, `blasiusProfile` (defs) | no variables | U = V = 0, dpE = 0, D open: all clauses hold. Uniform flow f(z) = z: U = U_∞, V = 0 | agree with §7.1, §7.3 |
| `blasiusProfile_spec` | U_∞, ν > 0, f ∈ C³(ℝ) | s = x + x₀, k = √(U_∞/(νs)), z = yk: z_x = −z/(2s), z_y = k; U_x = −U_∞zf″/(2s); V_y = ½√(νU_∞/s)·zf″·k = U_∞zf″/(2s); UU_x + VU_y = −U_∞²ff″/(2s); νU_yy = νU_∞k²f‴ = U_∞²f‴/s; momentum equation ⇔ (U_∞²/s)(f‴ + ff″/2)(z) = 0, and y ↦ z maps (0, ∞) onto (0, ∞). f(z) = z²: U_x + V_y = 0 and f‴ + ff″/2 = z² ≠ 0, so the first conjunct holds and the iff has both sides false. Regularity clauses: w is C¹ on D, U_yy = U_∞k²f‴(z) continuous | true |

### Adversarial pass (values computed in this round)

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| Conventions, rotation and steady convention | ψ = \|x\|²/2; ψ = −cY − Y²/2 | u = x^⊥, ω = 2 = Δψ; velocity (−c − Y, 0), ∂₁u₂ − ∂₂u₁ = 1 = −Δψ | hold | none |
| Conventions, sign table, Zlatoš rows | Zla25 (1.2), Zla26 (1.1) with ∇^⊥_Z = (∂₂, −∂₁) = −J∇ | Zla25: −∇^⊥_Z(−Δ)^(−1+α)θ = +J∇(−Δ)^(−1+α)θ, the law here at −θ; Zla26: ∇^⊥_ZΔ⁻¹ω = J∇(−Δ)⁻¹ω, the law here at −ω, and their ω = ∂₂u₁ − ∂₁u₂ = −curl u | hold | none |
| Conventions, curvature | sphere; graph η = −X²/2, N = (−η′, 1)/√(1 + η′²) | H = (d − 1)/R; div N = −η″/(1 + η′²)^(3/2) = 1 at the crest | hold | none |
| §1.2 component structure | two disjoint discs | closures disjoint, cutoffs separate the conditions | headline true without connectedness | C01 |
| §1.2 slit disc | u = ∇^⊥η(r) = η′e_θ, φ = ρ(r)θ | u·∇φ = η′ρ/r; ∫ = 2π∫₀¹ρη′; v ↦ ∫v·∇φ is continuous on Lᵖ for every p ≥ 1 and vanishes on the test fields | holds for 1 ≤ p < ∞ | none |
| §1.3 first Check | χ = 1 near supp φ | div(χu) = χ div u + ∇χ·u = div u on supp φ | holds | none |
| §2.3 circulation, independence of χ | χ₁ − χ₂ | vanishes near K, support misses the closed other components, so it is a test function of Ω; the curl identity gives 0 | holds | none |
| §2.3 annulus | u = e_θ/r, χ radial | Γ = −2π∫₁²χ′ = 2π | holds | none |
| §2.3 first bullet, decay | w ∈ L¹ ∩ L^∞ | \|K₂ ⋆ w(x)\| ≤ r‖w‖_∞ + (2πr)⁻¹∫_(B_R(x))\|w\| + ‖w‖₁/(2πR) → 0 | true; route missing | N01 |
| §2.3 slit-disc Check | −ΔΦ = line measure on [1/4, 3/4] × {0} | segment inside the slit; curl ∇^⊥Φ = ΔΦ = 0 in 𝒟′(Ω); complement of Ω connected through (1, 0) | holds | none |
| §2.3 first Check against the pinned definition | `Orientation.IsYudovichSolution ω₀ ω 0 T` | test functions smooth, compactly supported, support in t < T; velocity ω(t) ⋆ K₂; same weak identity | agree | none |
| §2.4 class operator | (0, p) ∈ 𝒞 | (0, −∇p) in the graph; injectivity of λ − A ⇔ F = 0 has only u = 0 | "exactly when" holds both ways | none |
| §2.4 strip | U = (G/λ)(1 − c(y)), c = cosh(√λ(y − ½))/cosh(√λ/2) | −U″ = Gc, λU = G − Gc, sum with −G is 0; U(0) = U(1) = 0 | holds | none |
| §3.2 jump formula | 1-D: v = sign x, ν = +1; flat sheet ν = e₂ | ∂v = 2δ = [v]ν; [v]·Jν = 2e₁·(−1, 0) = −2 = −∂₂v₁ | holds | none |
| §3.2 negative control | x₂ sin(x₂⁻²) | derivative sin(x₂⁻²) − 2x₂⁻²cos(x₂⁻²); ½∫₁^∞ s^(−1/2)\|cos s\| ds = ∞; x₂ sin(x₂⁻²) ~ 1/x₂ at infinity, bounded | holds | none |
| §4.1 half-plane parity | reflection R, JR = −RJ | u[θ∘R](x) = −R u[θ](Rx); θ∘R = −θ gives u₂(x) = −u₂(Rx) | holds | none |
| §4.1 at α = 0 | K₂ | transform −iJξ/(2π\|ξ\|²) = symbol at α = 0 | headline true at α = 0 | C03 |
| §4.2 union and componentwise Hausdorff forms | KYZ17 (1.6) with the union of the boundaries | max over k bounds the union distance; conversely, for small h a point of ∂Ω_k(t + h) is nearest to the image of ∂Ω_k(t), the others being at positive distance | equivalent | none |
| §5.1 frame change | x′ = x + (gt²/2)e_d, v′ = v + gte_d | ∂_tv′ + v′·∇v′ = ∂_tv + v·∇v + ge_d = −∇P | holds | none |
| §5.3 | δ ≤ D | min{1, δ} ≥ δ/max{1, D} | holds | none |
| §6.1 | u = (ψ_Y, −ψ_X), Ju = ∇ψ | (u·∇)u = ∇(\|u\|²/2) + γ(ψ)∇ψ; shear Check needs U ∈ C¹ | holds with C¹ | C02 |
| §6.4 | c = d = 1 | Ψ_S(−1) = 1 − ω/2 = β, m = ω/2 − 1, Q = 1/2 | holds | none |
| §7.1, §7.2 | Y = y/√ν; Prandtl scaling | VU_y = ṼŨ_Y, νU_yy = Ũ_YY; second equation gives P_y/ε | hold | none |
| §7.3 third Check | g(η) = f(√2η)/√2 | g‴ + gg″ = 2f‴ + ff″; V = (ηg′ − g)/√(2s) | holds | none |
| §7.4 | F(η) = f(aη)/a, a² = (m + 1)/2 | f‴ + ff″ + β(1 − f′²) = (2 − β)F‴ + FF″ + β(1 − F′²), since 2/(m + 1) = 2 − β; m + 1 = 2/(2 − β) > 0 for β < 2 | holds | none |

### Supplier citations

Every roadmap cited is on the content repository's main branch; each section was opened there.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.2 | IncompressibleFluids §1.1 | yes | yes | weak divergence, solenoidal test fields |
| §1.2 | PDE §1.6 | yes | yes | Lipschitz predicate, extension operator |
| §1.2 | GeometricMeasureTheory §6.2 | yes | yes | divergence theorem for compactly supported C¹ fields on bounded Lipschitz domains |
| §1.2 | EllipticSystemsAndElasticity §2.3 | yes | yes | B from mean-zero test functions to C_c^∞(Ω)^d, div Bf = f, W^(1,p) bound, bounded connected Lipschitz, 1 < p < ∞ |
| §1.2 | EllipticSystemsAndElasticity §3.1 | yes | yes | de Rham in W^(−1,p): ℓ(v) = ∫q div v with q ∈ L^p_0 |
| §1.3 | PDE §1.2 | yes | yes | W^(k,p)_0 as the closure of test functions, 1 ≤ p ≤ ∞ |
| §1.3 | PDE §1.6 | yes | yes | trace and its kernel for p < ∞ |
| §2.1 | IncompressibleFluids Conventions, §1.1 | yes | yes | |
| §2.2 | IncompressibleFluids §6.1 | yes | yes | shear example |
| §2.3 | IncompressibleFluids §6.1, §6.2, §6.5 | yes | yes | K₂ ⋆ ω bounded and solenoidal with vorticity ω; Yudovich on ℝ²; decay at infinity is not there (N01) |
| §2.3 | PDE §1.6, §4.2 | yes | yes | trace; Lax–Milgram for f ∈ L² and ℓ ∈ H⁻¹ |
| §2.3 | PDE §3.1 | yes | yes | Weyl's lemma; Liouville |
| §2.4 | IncompressibleFluids §1.4, §2.2 | yes | yes | H¹_σ, −ℙΔ = −Δ on H²_σ; Stokes semigroup with generator νΔ on H²_σ |
| §2.4 | EllipticSystemsAndElasticity §3.1, §10.1 | yes | yes | de Rham; Leray's formulation and the pressure on bounded connected Lipschitz domains |
| §2.4 | PDE §1.2 | yes | yes | |
| §3.1 | IncompressibleFluids Conventions | yes | yes | |
| §3.2 | IncompressibleFluids §1.1, §6.1 | yes | yes | |
| §3.2 | GeometricMeasureTheory §6.2 | yes | yes | graph normal and surface measure |
| §3.2 | PDE §1.6 | yes | yes | graph measure |
| §4.1 | IncompressibleFluids §6.1, §6.2 | yes | yes | |
| §4.1 | RieszPotentialTheory §1.2 | yes | yes | ∫\|x\|^(α−n)φ = A(n, α)⁻¹∫\|ξ\|^(−α)𝓕φ for 0 < α < n, Schwartz φ; constant recomputed above |
| §5.1 | IncompressibleFluids Conventions | yes | yes | |
| §6.1 | IncompressibleFluids §6.1 | yes | yes | |
| §7.1, §7.2 | IncompressibleFluids Conventions | yes | yes | |

### Dependency check

```
depcheck: 33 roadmaps, 127 edges, 0 problem(s)
```

No UPWARD and no CYCLE line. The package adds nothing to a supplier (its list of additions is
empty) and states no gap. The pull request changes only this package's folder.

## Verified sound

- Declarations read: 14 of 14 (5 theorems, 9 definitions; `sorry` only in theorem bodies). No
  `set_option`, no `lemma`, no sorry'd data, no placeholder; every Lean name is in the README.
- Targets read: the Conventions and all 23 sections of Layers 1–7, every line.
- Headline theorems: the four of the Summary are stated (the second as two theorems), none
  through a stand-in; the complex Stokes operator is named in the module docstring as not
  statable, with what it lacks. Nothing in the file is padding: none of the five theorems follows
  from one library lemma.
- Round-1 repairs: 14 of 14 repaired (table above).
- Checks recomputed in this round: 31 (table above), all true; C02 and N03 are wording.
- Locators opened in this round: 24 in 11 sources (GS26 (1.1), (1.9), Theorem 1.1, Remarks 1.2–1.3,
  p. 4, Corollary 1.5, Theorem 1.6, Corollary 1.7; Zla25 (1.1)–(1.2); Zla26 (1.1)–(1.2);
  IM26 (1.21)–(1.24); IM26b (1.4)–(1.6), Lemma 1.1; EPP25 pp. 3, 4, Theorem 1.4; KYZ17
  Definitions 1.1–1.2; WW24 (2.3a)–(2.3d), p. 6, (2.9)–(2.11); DdPMW26 (1.6)–(1.9); CEG26 the
  definition after (2.15), (2.21), p. 8; HHM25 (1.1), (1.5)–(1.6); MZ24 (1.1)). All resolve and
  support their sentences. Three that round 1 could not match are now matched: EPP25 p. 3 (the
  weak form with divergence-free test fields, EPP25 line 118), WW24 (2.11) (the even periodic
  spaces, WW24 line 342) and CEG26 p. 8 (the two-sided bound at the corner, CEG26 line 373).
- Pinned declarations opened: `TauCeti.solenoidalLp`, `TauCeti.IsSolenoidalOn`,
  `TestFunction.ambientToLp`, `TauCeti.topologicalClosure_map_solenoidalSubmodule`,
  `Set.IsLipschitzDomain`, `TauCeti.SolenoidalW1p` with `toLpL`, `weakFDerivL`, `IsTestField` and
  its density lemma, `TauCeti.stokesSemigroup` and its generator lemmas,
  `ContinuousLinearMap.closedFormOperator` with its graph, resolvent, self-adjointness and
  transport lemmas, `LinearPMap.resolventSet`, `Orientation.IsYudovichSolution`,
  `TauCeti.WeaklyHarmonicOn.exists_harmonicOnNhd_ae_eq`,
  `TauCeti.exists_isLipschitzDomainWith_of_isBounded_of_contDiff`, and Mathlib's Liouville
  theorem, `TestFunction.monoCLM`, `Metric.infEDist`, `UnitAddTorus.mFourierCoeff`,
  `integral_mul_fderiv_eq_neg_fderiv_mul_of_integrable`: all present with the hypotheses the
  README uses.
- Sibling citations checked: 24 rows above, all found and adequate.
- Duplication by object: the pinned Tau Ceti has no Stokes operator on an open set, no Prandtl or
  Blasius declaration, no generalized SQG law. No roadmap on main or open roadmap states the
  Prandtl equations, the Falkner–Skan profiles, the Rayleigh–Taylor condition or the kinematic
  condition; IncompressibleFluids and GeneralEllipticBoundaryProblems name the settings of this
  roadmap as outside their scope.

## Not verifiable

- The 2026 journal data of six reference entries (CEG26, IM26, DdPMW26, IM26b, Zla26, GS26): only
  the arXiv versions were read.
- AG13, Lemma 6.3: recorded as uncertified; only GS26's citation of it (GS26 line 118) was read.
- DEJ24 (3.11): the recognised text has lost the symbol ∇^⊥ in the display (DEJ24 line 922); the
  sign row of the Conventions for it rests on round 1's reading and on its consistency with the
  second Check of §2.2, which I recomputed.
- Ownership against open pull requests was checked by searching the open roadmaps' READMEs for
  the objects; PlanePotentialFlowAndLift, named in the Scope as a boundary and not as a supplier,
  is an open pull request whose files were not among those given to me.

## Source issues

- **Error** in DEJ24 at Theorem 1.1, p. 3, and Theorem 2.5: the source says the Lagrangian deviation of a flow L²-close to a shear obeys the stated twisting bounds; it should be assumed in addition that a transported vorticity stays L²-close to a profile with derivative bounded below; affects a stated result; corrected in print at Appendix A, Theorem A.3, p. 38.
- **Misprint** in IM26 at (1.21)–(1.23), p. 6: the source says the Blasius field uses z = y/√(x + x₀), the factor 1/√(x + x₀) in the normal velocity and the equation ff″ + f‴ = 0, without f(0) = 0; it should be the equation f‴ + ff″/2 = 0 with the factor ½ in the normal velocity, or √(2(x + x₀)) in both places, and f(0) = 0; affects nothing.
- **Misprint** in IM26b at (1.5)–(1.6), pp. 6–7: the source says the similarity variable is y x^((n−1)/2) with the equation f‴ + ff″ + β(1 − f′²) = 0; it should be the variable √((n + 1)/2) y x^((n−1)/2), or the equation (2 − β)f‴ + ff″ + β(1 − f′²) = 0; affects nothing.
- **Misprint** in KYZ17 at the Biot–Savart law of p. 2 and the sentence after (1.2), p. 4: the source says the kernel integral (1.2) equals ∇^⊥(−Δ)^(−1+α)ω up to a positive factor, with ∇^⊥ = (∂₂, −∂₁); it should be −∇^⊥(−Δ)^(−1+α)ω, as Zla25 (1.2) writes; affects nothing.

## For the human reviewers

- Scope: the roadmap is a dictionary of definitions; its four headline theorems are standard facts with proof routes through suppliers and no literature locator for the theorem itself (README §1.2, §2.4, §4.1, §7.3).
- Scope: headline 4 (`blasiusProfile_spec`) is a differentiation identity for an explicit field (Suggested.lean lines 229–236); whether that is a headline is yours to decide.
- Licence: AG13 (Abe–Giga, Acta Math. 2013) is cited through GS26, p. 4, without its text; it is recorded as uncertified.
- Not tested: the 2026 journal volumes given for six references were not checked against the publishers; locators are to the arXiv versions.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ad60d3f77af4c2cdf8e8fb6d2b609128c69d7b61", "job": "RT-FluidInterfacesAndBoundaryLayersDictionary~2b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
