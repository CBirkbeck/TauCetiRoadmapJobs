# DESIGN-EinsteinEvolutionAndBlackHolesDictionary

Design of the dictionary roadmap EinsteinEvolutionAndBlackHolesDictionary from the triaged target
(`packages/EinsteinEvolutionAndBlackHolesDictionary/target.md`).

Deliverables:

- `packages/EinsteinEvolutionAndBlackHolesDictionary/design/README.md`: Summary (468 words) with
  three headline statements; Conventions with a witness for each; 6 layers and 18 sections, each
  with a prose definition, Prove list, Route, `*Needs:*` line and Checks; per-layer Examples and
  Dependencies; Downstream consumers; Scope and ownership; Exact supplier contracts (Mathlib,
  Tau Ceti, five roadmaps, including the full text of the one supplier addition); References.
- `packages/EinsteinEvolutionAndBlackHolesDictionary/design/plan.json`: "design of
  EinsteinEvolutionAndBlackHolesDictionary: 6 layers, 18 targets, 90 tests, 1 gap (1 for
  suppliers)". `design.validate_plan` returns `[]`.
- `packages/EinsteinEvolutionAndBlackHolesDictionary/sources.toml`: `cited_for` made equal to the
  set of plan targets whose locator names the key (computed; no mismatch). Locators of Kom13
  ((14)–(27)), RSR23 (Definition 1.1 and the paragraph after it), Luk18 (Theorem 1, p. 5) and AKU26
  ((2.26)–(2.27)) extended. `sources check`: 0 problems.

Pins: Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52`, Tau Ceti
`f98bd9c3c208db35fc8f57a4d28b8c152fb83008`. Content repository main at `fb13f5a`.

## What the design covers

All 18 triaged sections are planned, in the triage's order and numbering (§1.1–§6.2). No section
was merged or split. The filed Klein–Gordon entry remains outside, as the triage decided: its mode
Check is in §3.5, now with the mass written m₀ so that it does not clash with the Hawking mass. The
design changed the triaged text in the following ways.

- **§1.2: Maxwell without global hyperbolicity.** WaveEquationsOnLorentzianManifolds Layer 10
  opens with "Throughout this layer M is globally hyperbolic". Boyer–Lindquist blocks, Kerr-star
  extensions and the maximal developments that contain them are not globally hyperbolic in
  general. So the local equations dF = 0, δF = j, and the trace, dominant energy and divergence of
  the Maxwell stress, are planned as a supplier addition, WaveEquationsOnLorentzianManifolds
  §10.4. This is the only gap (below).
- **§1.1: constant fields.** A constant φ₀ solves the system only if V′(φ₀) = 0. Witness: V = s²
  with φ₀ = 1 would be accepted by a metric-equation-only definition, as Λ-vacuum with Λ = κ.
- **§2.1: the orbit condition.** The condition is "points or round spacelike 2-spheres", not
  "orbits of dimension ≤ 2". The ℝP² orbits of ℝ × (ℝ³ ∖ 0)/±1 give m = r/4 ≠ 0 on a flat
  spacetime. The local warped-product structure is a Prove item with a route (isotropy SO(2) acts
  trivially on the Lorentzian normal plane, since compact subgroups of O(1, 1) are finite).
- **§2.2.**
  - The gauge group includes the swap (h(v), f(u)), on product domains.
  - The renormalised masses ϖ (charges) and ϖ_Λ = ϖ − Λr³/6 are defined in §2.1.
  - The mass equation carries the potential term (κ/2)Vr²∂_vr.
- **§3.1.**
  - The parameter e is the Gauss charge, and the metric carries Ξ²e² (the triage's catch).
  - Ξ > 0 is a hypothesis.
  - The β² coefficient is 1/(Ξ²ρ²). This is checked on the axis: with 1/ρ² the axis would be a
    cone of angle 2πΞ.
- **§3.2.**
  - The extension holds across every zero of Δ_r. The filed simple-root hypothesis would exclude
    the extremal horizon that Angelopoulos–Kehle–Unger study.
  - A single field X time-orients the whole Kerr-star domain.
  - Outgoing charts are included.
- **§3.3.**
  - The Kerr–Schild map uses (r + ia) with +a(y dx − x dy). Visser's (34) pairs (r − ia) with the
    + sign, which is inconsistent (numbers below).
  - The rotated family is parametrised by a⃗ ∈ ℝ³, as in Hintz–Vasy (3.1).
- **§3.4.** The case D < 0 (interiors) is included: the chart is (−u, v) or (u, −v).
- **§4.1.**
  - Asymptotic flatness is stated through PositiveMass §0.1's finite-ended asymptotically Euclidean
    structures, a supplier the triage did not list.
  - The triage's EinsteinConstraintEquations §8.2 is not needed.
  - EinsteinConstraintEquations §5.1 is used only for an interface Check.
- **§4.2.** The design adds future developments (M = D⁺_M(∂M), LorentzianGeometry §7.6) and
  rigidity of extensions. Existence is explicitly not stated.
- **§4.3.**
  - Luk's normalisation is stated as v = 4u̲ with the same Ω.
  - The null constraints carry the ω term and κ(e₄φ)².
  - Reduced data follow AKU26 Definition 2.4, adding the magnetic charge p.
  - The reconstruction is a Prove item: Q × S² equals D⁺(C_R × S²), and for e = p = 0 it is a
    characteristic development of the Einstein–scalar system with potential V + Λ/κ.
- **§5.1.** The design adds spherical null infinity ℐ⁺_Q of a double-null chart, and the causal type
  of ∂M̃ read off from the boundary value of R_g.
- **§5.2.**
  - Completeness is stated in two forms: plain, and E-restricted (ℓ_E).
  - The Minkowski ∖ J⁺(0) Check needs r₁ > |u₀|/2. Otherwise the ingoing geodesic passes the axis
    before meeting ∂J⁺(0), and the length is not |u₀|/2.
- **§5.3.** The three forms of escape region ((a) completion, (b) exterior, (c) sup r) are not
  identified. The black-hole spacetime predicate is defined from form (a). Minkowski ∖ J⁺(0) shows
  that its two clauses are independent.
- **§6.1 (b).** The design asks for data with complete ḡ, as RSR23 Definition 1.1 does, rather than
  the triage's "complete asymptotically flat". Asymptotic flatness is the case in which weak cosmic
  censorship is stated, and is mentioned as such. RSR23 line 126 to line 127: "maximal globally
  hyperbolic development of suitably regular … and complete initial data". The data for weak cosmic
  censorship are asymptotically flat (RSR23 line 129).
- **§6.2.**
  - The extension form uses timelike geodesics (the triage's catch, Sbierski 2026 §2.1.2).
  - The gauge form is non-square-integrability of the Christoffel symbols (Luk 2018 p. 2).
  - The two are kept apart, and the design adds a threshold Check at α = ½.

### Suppliers against the triage

**Used:**
- LorentzianGeometry §1.2–§1.3, §2.1–§2.2, §3.1–§3.4, §4.1–§4.4, §5.2, §5.4, §7.1–§7.4, §7.6, §8.2;
- SemiRiemannianFoundations §2.5–§2.7, §3.2;
- EinsteinConstraintEquations §1.1, §5.1, §11.1, §11.3;
- PositiveMass §0.1 (new);
- WaveEquationsOnLorentzianManifolds Conventions, §1.3, §10.2, §10.4 (planned addition), §11.1–§11.3.

**Listed by the triage but not used:**
- LorentzianGeometry §7.7 (Cauchy horizons of C¹ metrics): no Cauchy-horizon notion is defined here;
- EinsteinConstraintEquations §8.2 (Schwarzschild data): the Schwarzschild slice Check cites
  PositiveMass §0.1's two-ended example;
- WaveEquationsOnLorentzianManifolds §1.2 (Weitzenböck connection) and §7.2 (Cauchy problem):
  nothing here solves a wave equation.

**Comparison only, as triaged:**
- LocalVariationalFieldTheory §6.1;
- CompressibleEulerEquations §8.1–§8.2;
- CompressibleEulerEquationsPartII §3.3.

## Adversarial pass

There is one row per definition, convention or planned Prove item. Every value was computed by
hand, except the Kerr–Schild pull-backs, which were evaluated numerically by scratch scripts
(`ks_check.py`, `ks_check2.py`, standard library only).

Check kinds:
- **deg**: degenerate case;
- **ctx**: context;
- **gen**: generality, in both directions;
- **conv**: convention witness;
- **det**: the definition determines its object (wrong model shown);
- **vac**: vacuity;
- **imp**: imported lemma;
- **dup**: duplication by object;
- **self**: self-consistency;
- **int**: interface.

| Statement | Check | Instances tried | Computed values and outcome |
| --- | --- | --- | --- |
| Conventions: signature | conv | de Sitter radius 1, N = 4 | Ric = 3g, R = 12, G = −3g, so G + Λg = 0 at Λ = 3 = n(n − 1)/2. Under g ↦ −g, Ric and G are unchanged and −Λg becomes +Λg (Hintz's sign). |
| Conventions: couplings | conv | Kommemi/Dafermos 8π, 1/4π Maxwell | Their Raychaudhuri ∂_v(Ω⁻²∂_vr) = −4πrΩ⁻²(∂_vφ)² is (R2) at κ = 8π. Their F-stress (1/4π)T^EM in 8πT gives 2T^EM, so κ = 2 for F. Their φ = (4π)^(−1/2) × the κ = 2 field. |
| Conventions: wave operator | conv | Minkowski | ∇^μ∇_μ = −∂_t² + Δ, and WaveEquationsOnLorentzianManifolds' □_g = ∂_t² − Δ. So (∇^μ∇_μ − m²)φ = 0 is (□_g + m²)φ = 0. |
| Conventions: Hodge star, charge | conv | RN, orientation dt ∧ dr ∧ vol_(S²) | g⁻¹(dt ∧ dr, dt ∧ dr) = g^(tt)g^(rr) = −1 and vol_g = r² dt ∧ dr ∧ vol_(S²), so ⋆(dt ∧ dr) = −r²vol_(S²). F = −(e/r²)dt ∧ dr has ⋆F = e vol_(S²), Gauss charge e. |
| Conventions: double-null | conv | Luk/An −2Ω²(du ⊗ du̲ + du̲ ⊗ du) | g(∂_u, ∂_u̲) = −2Ω². With ∂_u̲ = 4∂_v this is g(∂_u, ∂_v) = −Ω²/2, our −Ω² du dv with the same Ω. Minkowski u = t − r, v = t + r: Ω = 1. |
| Conventions: Kerr–Newman charge | conv, det | Λ = −3, a = ½, e = 1 | Ξ = ¾, so Δ_r ∋ 9/16 and the Gauss charge is 1. The filed Q² form would put 1 in Δ_r, a different metric (triage catch, confirmed in Hin18 (3.19) and Hin26 §3). |
| 1.1 trace form | self | general n | tr T^SF = −((n − 1)/2)\|dφ\|² − (n + 1)V and tr G = −((n − 1)/2)R. So R = κ(\|dφ\|² + 2(n + 1)V/(n − 1)) and Ric = κ(dφ ⊗ dφ + (2V/(n − 1))g). n = 1 is excluded (division by n − 1), consistent with n + 1 ≥ 3. |
| 1.1 scaling | conv | (g, cφ), c ≠ 0 | T^SF_(V_c)(cφ) = c²T^SF_V(φ) and V_c′(cφ) = cV′(φ), so (κ, V) ↦ (κ/c², c²V(·/c)). Explains κ = 1 versus κ = 2 between An 2025 and AKU. |
| 1.1 constant field | det, vac | V = s², φ₀ = 1 | V′(1) = 2 ≠ 0, so no solution. Without the wave equation it would be accepted as Λ-vacuum with Λ = κ (wrong model). |
| 1.1 divergence | imp | contracted Bianchi (SemiRiemannianFoundations §2.5) | ∇^μT_μν = (∇^μ∇_μφ − V′)∂_νφ. The wave equation follows only on the closure of {dφ ≠ 0}, so it is kept as a separate clause (φ constant on an open set is otherwise unconstrained). |
| 1.1 induced sources | int | κ = 1 slice | μ = ½(π² + \|dΨ\|²) + V(Ψ) and J = π dΨ, which equal EinsteinConstraintEquations §11.1's sources. |
| 1.2 trace form | self, deg | N = 4; N = 3, F = dt ∧ dx on ℝ^(1,2) | N = 4: R = κ\|dφ\|² + 4(κV + Λ). N = 3: F_αβF^αβ = −2 and tr T^EM = ¼ · (−2) = −½ ≠ 0, so the trace form is dimension-specific. |
| 1.2 spherical field | self, det | F = f du ∧ dv + q vol_(S²) | ⋆(du ∧ dv) = −(2r²/Ω²)vol_(S²) and ⋆vol_(S²) = (Ω²/(2r²))du ∧ dv. dF = 0 iff q ≡ p; δF = 0 iff −2r²f/Ω² ≡ e. Stress: T_uv = 2f²/Ω² + (Ω²/8)F² = Ω²(e² + p²)/(4r⁴), T_AB = (e² + p²)γ_AB/(2r²), F² = −8f²/Ω⁴ + 2p²/r⁴ = 2(p² − e²)/r⁴, trace 0. |
| 1.2 charge signs | conv | Kom13 (15)–(16) | Kommemi Q_e = 2r²Ω⁻²F_uv = 2r²Ω⁻²(−Ω²e/(2r²)) = −e (Kom13 line 1524), and F_θφ = Q_m sinθ gives Q_m = p (Kom13 line 1493). Only e² + p² enters the metric equations. A new Check. |
| 1.2 local Maxwell | ctx, imp | WaveEq Layer 10 standing hypothesis | Layer 10 assumes global hyperbolicity throughout. The Kerr-star domain of subextremal Reissner–Nordström (e ≠ 0) contains r < r₋, where D > 0 and r = 0 is a timelike boundary, so it is not globally hyperbolic; §1.2 is needed there. The design does not import §10.1–§10.2 on such spacetimes; it uses the planned §10.4 (gap). |
| 1.2 induced sources | int | κ = 1 after F ↦ √2F | T^EM(ν, ν) = ½(\|E\|² + \|B_m\|²) and T^EM(ν, ·) = (E × B_m)^♭, as in EinsteinConstraintEquations §11.3. Reversing Σ's orientation flips both × and B_m, so J is unchanged. |
| 2.1 orbit condition | det, gen | ℝ × (ℝ³ ∖ 0)/±1 | ℝP² orbits of area 2π\|x\|² give r = \|x\|/√2, g⁻¹(dr, dr) = ½ and m = (r/2)(½) = r/4 ≠ 0 on a flat spacetime. Round 2-sphere orbits are required. |
| 2.1 examples | self | Minkowski; Schwarzschild; dS patch; RN | m = 0; m ≡ M; m = (r/2)r² = r³/2 with ϖ_Λ = r³/2 − 3r³/6 = 0; m = M − e²/(2r) with ϖ = M at κ = 2. |
| 2.1 local warped product | imp | SemiRiemannianFoundations §2.6, §3.2 | Fixed-point sets of isometries are totally geodesic (geodesic uniqueness); O(1, 1) has only finite compact subgroups, so the isotropy acts trivially on N_p. The bundle is trivial over contractible W. |
| 2.2 gauge | det, conv | (f(u), h(v)) | Ω̃² = Ω²/(f′h′): Ω⁻² gains f′h′ and ∂_ur∂_vr loses it, so m is invariant. With Ω² ↦ f′h′Ω² (wrong model) m would change. The swap (h(v), f(u)) is included on product domains. |
| 2.2 Minkowski | deg | u = t − r, v = t + r | Ω = 1, r = (v − u)/2, ∂_ur∂_vr = −¼, m = (r/2)(1 − 1) = 0, ∂_u∂_vr = 0. |
| 2.2 (R3), (R4) on Schwarzschild | self | Ω² = D, ∂_vr = −∂_ur = D/2 | ∂_u∂_vr = (D′/2)(−D/2) = −DM/(2r²) = (D/(4r))(−2M/r). ∂_u∂_v log D = −DD″/4 = DM/r³ = Ω²m/r³. |
| 2.2 Raychaudhuri | int | LorentzianGeometry §8.2, dimension 4 | L = Ω⁻²∂_v is affine and θ = 2Ω⁻²∂_vr/r. L(θ) = −θ²/2 − Ric(L, L) with Ric(L, L) = κΩ⁻⁴(∂_vφ)² is (R2). |
| 2.2 mass equation | self | RNdS, φ = 0 | ∂_vϖ_Λ = 0, consistent with ϖ_Λ ≡ M (3.5). The −Λr³/6 term is what makes it constant: m alone is M − e²/(2r) + Λr³/6. |
| 3.1 Lorentzian | self, deg | coframe (α, dr, dθ, β) | Δ_θ lies between 1 and Ξ, so it is ≥ min(1, Ξ) > 0. α ∧ β = −ρ²dt ∧ dφ, so det g = −ρ⁴sin²θ/Ξ⁴. Λ = −3, a = 1: Ξ = 0, excluded. |
| 3.1 axis | det | θ → 0 | Coefficients ρ²/Δ_θ → (r² + a²)/Ξ and Δ_θsin²θ(r² + a²)²/(Ξ²ρ²) → θ²(r² + a²)/Ξ, a smooth axis. With 1/ρ² (wrong model) the ratio is Ξ², a cone of angle 2πΞ. |
| 3.1 reductions | deg, int | a = e = Λ = 0; M = e = Λ = 0; M = a = e = 0, Λ = 3 | Schwarzschild exterior of LorentzianGeometry §2.2; flat via x + iy = (r² + a²)^(1/2)sinθ e^(iφ), z = r cosθ; dS static patch embedded in −X₀² + ΣX_i² + X₄² = 1. |
| 3.1 time orientation | ctx | Δ_r > 0 block | (r² + a²)∂_t + a∂_φ has α-component ρ² and β-component 0, so it has length −Δ_rρ²/Ξ² < 0. Blocks with Δ_r < 0 are oriented through 3.2. |
| 3.2 extension | self, gen | α = α_* − (Ξρ²/Δ_r)dr | −(Δ_r/(Ξ²ρ²))(α_* − (Ξρ²/Δ_r)dr)² + (ρ²/Δ_r)dr²: the dr² terms cancel (−ρ²/Δ_r + ρ²/Δ_r) and the cross term is (2/Ξ)α_*dr. A − A_* = (Ξer/Δ_r)dr is closed. |
| 3.2 no simple root | gen | M = e = 1, a = Λ = 0 | Δ_r = (r − 1)². g_* = −(1 − 1/r)²dv² + 2dv dr + r²γ is smooth across r = 1, and {r = 1} is null. A simple-root hypothesis would exclude AKU's extremal horizon. |
| 3.2 global orientation | det | X = (r² + a²)∂_v + a∂_(φ_*) − Ξ⁻¹(1 + Δ_r²)∂_r | g_*(X, X) = −(ρ²/Ξ²)(Δ_r + 2(1 + Δ_r²)) < 0, since 2x² + x + 2 > 0. g_*(X, −∂_r) = −ρ²/Ξ < 0, so −∂_r is future-directed. |
| 3.2 consistency with sources | int | e = Λ = 0 | Matches Chen–Klainerman (2.10) after β_* = aα_* − ρ²dφ_*. a = e = Λ = 0 gives ingoing Eddington–Finkelstein. |
| 3.3 Kerr–Schild sign | conv, self | (v, r, θ, φ_*) = (0.3, 1, π/2, 0), a = 1 | Ours: Ψ*ℓ = dv − dφ_* = α_* and Ψ*η = g_*(M = 0). Visser (34), (r − ia) with +a(y dx − x dy): pull-back dv − dr − dφ, not α_* (catch). (r − ia) with −a(y dx − x dy) gives the metric with parameter −a. |
| 3.3 Kerr–Schild inverse | imp | null ℓ | (η + fℓ ⊗ ℓ)(η⁻¹ − fℓ^♯ ⊗ ℓ^♯) = id − fℓ ⊗ ℓ^♯ + fℓ ⊗ ℓ^♯ − f²η⁻¹(ℓ, ℓ)ℓ ⊗ ℓ^♯ = id. |
| 3.3 boosts | deg | P = id; translation by (s, 0, 0, 0) | Kerr; the same metric in t̄ − s. |
| 3.3 subextremal | deg | M = 1, a = 0.6 | r_± = 1 ± √0.64 = 1.8, 0.2. a = 0: r₋ = 0 is where ρ² = 0. |
| 3.3 rotated family | det | a⃗ = a e₃, a < 0 | R*g depends only on Re₃ (∂_φ Killing). (θ, φ) ↦ (π − θ, −φ) maps parameter \|a\| to a. |
| 3.4 tortoise | deg, self | D = 1; Schwarzschild; extremal; negative mass | r_* = r; r + 2M log(r − 2M); r + 2M log(r − M) − M²/(r − M) (derivative ((r − M)² + 2M(r − M) + M²)/(r − M)² = r²/(r − M)²); r − 2\|M\|log(r + 2\|M\|), finite at 0. |
| 3.4 subextremal RN | self | partial fractions | r²/((r − r₊)(r − r₋)) = 1 + (r₊²/(r₊ − r₋))/(r − r₊) − (r₋²/(r₊ − r₋))/(r − r₋). The log coefficients sum to r₊ + r₋ = 2M, matching r + 2M log r at infinity. |
| 3.4 AKU convention | conv | v = ½(t + r_*) | 4du dv = dt² − dr_*², so −4D du dv + r²γ, with ingoing form −4D dv² + 4dv dr. |
| 3.4 D < 0 | ctx | Schwarzschild interior | ∂_u, ∂_v lie in opposite cones; (−u, v) or (u, −v) has Ω² = −D > 0. |
| 3.5 horizons | deg | M = 1, e = 0.6; M = e = 1 | r_± = 1.8, 0.2; D = (1 − 1/r)². |
| 3.5 mass | self | Λ ≠ 0 | m = (r/2)(1 − D) = M − e²/(2r) + Λr³/6, so ϖ_Λ = m + e²/(2r) − Λr³/6 = M (κ = 2). |
| 3.5 (R3) | self | κ = 2, Λ = 0 | ∂_u∂_vr = −DD′/4 = (D/(4r))(2e²/r² − 2M/r) = (Ω²/(4r))(e²/r² − 2m/r). |
| 3.5 non-degeneracy | self, int | M = 1, e = 0, Λ = 1/10 and 1/9 | Roots of r³ − 30r + 60 are 2.558, 3.730, −6.288 (sum 0; bisection). r³ − 27r + 54 = (r − 3)²(r + 6). This matches Hin18 Proposition 3.2 (e = 0: non-degenerate iff 0 < 9ΛM² < 1, here 0.9 and 1; Hin18 line 1253). A first draft said 3.80; corrected. |
| 3.5 KG modes | conv | φ = e^(−iωt)RY | ∇^μ∇_μφ = m₀²φ iff r⁻²(r²DR′)′ + (ω²/D − ℓ(ℓ + 1)/r² − m₀²)R = 0; ψ = rR has V = D(ℓ(ℓ + 1)/r² + D′/r + m₀²) (SRVdM26 (1.4)). |
| 3.5 cosmological horizon | int | M = e = 0, Λ > 0 | D = 1 − Λr²/3, so r_c = √(3/Λ). This is the radius the open CosmologyFLRW proposal names; that proposal is not a supplier. |
| 4.1 constraints | self | dS slice; constant scalar | Round S³: R̄ = 6, k̄ = 0, Φ = (6, 0) = (2Λ, 0) at Λ = 3. Ψ ≡ c, π = 0: μ = V(c), Φ = (2κV(c), 0), Λ-vacuum with Λ = κV(c). |
| 4.1 asymptotic flatness | det, vac | constant scalar with V(c) ≠ 0 | μ = V(c) does not decay, so the data are not AF. That is why V(c) = V′(c) = 0 is imposed on the limit c. |
| 4.1 interface | int | −t < δ < 0 | r^(−t) ∈ W_δ iff −t < δ (Bartnik), so ḡ − δ ∈ W^(2,p)_δ and k̄ ∈ W^(1,p)_(δ−1) (EinsteinConstraintEquations §5.1). |
| 4.1 examples | deg | Minkowski; doubled Schwarzschild; RN slice | AF of every order; order 1, two ends (PositiveMass §0.1); \|E\| = \|e\|/r² = O(r⁻²), order 1. |
| 4.2 maximality | det, vac | slab {\|t\| < 1}; Minkowski minus (1, 0) | The slab is a development with a proper extension, so it is not maximal. The punctured space is not a development: a causal curve leaving the removed point misses {t = 0}. |
| 4.2 rigidity | self | self-extensions of Minkowski | Time translations move ι(Σ); rotations move ι(x) to (0, Rx); t ↦ −t reverses orientation. Only the identity remains, as rigidity predicts. |
| 4.2 future developments | deg | {t ≥ 0}, {0 ≤ t < 1} | Both are future developments; the second extends properly into the first. |
| 4.2 existence | ctx | Sbi16 Theorem 2.8 | Not stated (outside scope); only uniqueness from rigidity. |
| 4.3 null constraint | self, int | γ = r²γ_(S²) | tr χ = 2∂_u̲r/(Ωr). e₄(tr χ) + ½(tr χ)² + 2ω tr χ = (2/(Ω²r))(∂_u̲²r − 2∂_u̲ log Ω ∂_u̲r), which equals −κΩ⁻²(∂_u̲φ)². With ∂_u̲ = 4∂_v both sides scale by 16: (R2). |
| 4.3 Luk gauge | int | Ω = 1 | ω = ω̲ = 0, and the constraints are Luk (10)–(11). |
| 4.3 reduced data | det, deg | R = [−2, u₁] × [2, v₁] | r = (v − u)/2 > 0 on R iff u₁ < 2. Q_max = R, m = 0. u₁ ≥ 2 is not data: r(u, 2) = (2 − u)/2. |
| 4.3 constraint violation | vac | r = (v − u₀)/2 + (v − 2)², Ω = 1 | ∂_v²r = 2 ≠ 0, so (R2) fails and no development induces these data. |
| 4.3 AKU data | int | AKU26 Definition 2.4 | (2.15) on the ingoing segment and (2.16) on the outgoing one (AKU26 line 880), our (R1)/(R2). AKU has no magnetic charge; p is added. |
| 5.1 conformal factor | self | Ω ↦ fΩ | (f²g̃)⁻¹(d(fΩ), d(fΩ)) = f⁻²(f²g̃⁻¹(dΩ, dΩ) + 2fΩ g̃⁻¹(df, dΩ) + Ω²g̃⁻¹(df, df)) = g̃⁻¹(dΩ, dΩ) at Ω = 0. |
| 5.1 curvature criterion | self, deg | Minkowski radial; dS | ρ = 1/r: g̃^(ρρ) = ρ², R_(g̃) = −(ρ²)″ + 2 = 0, ∇̃^μ∇̃_μρ = ∂_ρ(ρ²) = 2ρ, and 0 + 6ρ · 2ρ − 12ρ² = 0 = R_g. dS: Ω = cos T, g̃⁻¹(dΩ, dΩ) = −sin²T = −1 = −R_g/12 at T = π/2. |
| 5.1 Penrose | int | WaveEq §11.2 | Ω = cos T + cos R = 2/(√(1 + (t + r)²)√(1 + (t − r)²)). g̃⁻¹(dΩ, dΩ) = −sin²T + sin²R = 0 on T = π − R. |
| 5.1 spherical ℐ⁺_Q | int | ũ = arctan(t − r), ṽ = arctan(t + r) | ṽ = π/2 is T + R = π. For Schwarzschild, U = ℝ. |
| 5.2 Schwarzschild | self | r₀ = 4M | In the ingoing chart radial ingoing null geodesics have ṙ constant; at H, Du̇ + ṙ = D(r₀) with u̇ = 2, so ṙ = −D(r₀). Lengths r₀/D(r₀) = r₀²/(r₀ − 2M) = 8M and (r₀ − 2M)/D(r₀) = r₀ = 4M. |
| 5.2 Minkowski ∖ J⁺(0) | ctx, det | u₀ < 0, r₁ > \|u₀\|/2 | u = u₀ + 2σ, r = r₀ − σ meets {u = 0} at σ = \|u₀\|/2 before the axis iff r₀ > \|u₀\|/2. For r₀ < \|u₀\|/2 the line crosses the axis and continues outgoing on u = u₀ + 2r₀ < 0, never meeting J⁺(0), so ℓ = ∞ there: "ℓ = \|u₀\|/2 for all r₀" needs r₁ > \|u₀\|/2. Incompleteness itself concerns r₀ → ∞ and is unaffected. |
| 5.2 normalisation | conv | L ↦ 2L | L̲ ↦ L̲/2, so ℓ doubles. Completeness is unchanged. g(L, L̲) = 2g_ur = −2 for L = ∂_r, L̲ = 2∂_u − D∂_r. |
| 5.3 forms | gen, det | Minkowski ∖ J⁺(0) | Form (c): E = M and B = ∅, while ℐ⁺ is incomplete. Defining "black hole" as only one clause would accept or reject it differently, so the predicate keeps both and the forms are not identified. |
| 5.3 RN | self | ingoing chart | dr = g(∂_v + D∂_r, ·), and at D = 0 this is g(∂_v, ·) ≤ 0 on future causal vectors. So E = {r > r₊} with a null horizon. |
| 5.3 open exteriors | imp | push-up (LorentzianGeometry §5.2) | q ≤ p ∈ M_ext and p ≪ p′ ∈ M_ext give q ≪ p′, so I⁻ = J⁻ for open M_ext. |
| 5.3 products | int | Q × S² | J^±(A × S²) = J^±_Q(A) × S²: projections of causal curves are causal and horizontal lifts exist. Form (c) agrees with Dafermos 2005 §3's quotient form. |
| 5.4 weight | conv | Ω ↦ 2Ω, n = 3 | f^(−(n−1)/2) = 2⁻¹: the field halves. |
| 5.4 Minkowski agreement | int | Ω_P/(1/r) | → 2/(2r√(1 + q₀²)) · r = (1 + q₀²)^(−1/2). So Ω_P^(−(n−1)/2)φ = (1 + q₀²)^((n−1)/4)(1/r)^(−(n−1)/2)φ in the limit: the radial field is (1 + q₀²)^(−(n−1)/4) times the Penrose field ũ, which is WaveEq §11.3's radiation-field identity. |
| 5.4 spherical wave | deg | F(s) = 1/(1 + s²) | rφ = F(u) − F(v) → F(u), ψ(0) = 1. ∂_u∂_v(rφ) = 0 = (R5) at V = 0, Minkowski. |
| 6.1 negative mass | self | D = 1 + 2\|M\|/r | Kretschmann 48M²/r⁶ → ∞. r_*(0) = −2\|M\| log(2\|M\|) is finite, so outgoing null rays from r = 0 reach r = ∞: locally and globally naked. |
| 6.1 superextremal RN | self | \|e\| > M > 0 | r² − 2Mr + e² > 0, so 1/D = r²/(r² − 2Mr + e²) is bounded near 0. r_* is finite and r = 0 is globally naked. |
| 6.1 Schwarzschild | det | M > 0 | g⁻¹(dr, dr) < 0 for r < 2M, so r decreases along future causal curves. No future causal curve has a past limit at r = 0: not locally naked. |
| 6.1 maximality clause | vac | Minkowski ∖ J⁺(0) | A development of the flat data on {t = −1} with ℐ⁺ incomplete, but not maximal. Without the maximality clause it would count as naked. |
| 6.1 data hypothesis | gen | RSR23 Definition 1.1 | RSR asks for complete data (RSR23 line 126 to line 127), not asymptotically flat data. The triage's narrower form is the weak-cosmic-censorship case and is kept as a remark. |
| 6.2 strengths | self | class inclusions | C² ⊆ C^(1,1)_loc ⊆ C^(0,1)_loc, so inextendibility is monotone in the opposite direction. |
| 6.2 extension form | det | Sbierski 2026 §2.1.2 (rendered p. 6) | Uses timelike geodesics. With arbitrary timelike curves (the filed form) the notion is a different, stronger one, and is not Sbierski's definition (triage catch, confirmed on the rendered page). |
| 6.2 half-space | deg, vac | {t < x} ⊂ ℝ^(1,1) | A C^∞ extension and Christoffel symbols 0: both forms fail, as they must for a regular boundary. |
| 6.2 square-root profile | self | r = 1 + u(v₀ − v)^(1/2), −du dv + r²γ | Γ^u_AB = −½g^(uv)∂_vg_AB = 2r∂_vr γ_AB with g^(uv) = −2. ∫(∂_vr)²dv = (u²/4)∫(v₀ − v)⁻¹dv = ∞. The metric is continuous, N = {v = v₀} is null (g̃^(vv) = 0). Gauge form holds. |
| 6.2 threshold | gen, det | −2du dv + (1 + \|u\|^α)(dx² + dy²) | Γ^v_xx = ½∂_u(1 + \|u\|^α) = (α/2)\|u\|^(α−1) in absolute value; ∫₋₁⁰\|u\|^(2α−2)du < ∞ iff α > ½. An L¹ version (wrong model) gives α > 0, a bounded version α ≥ 1. |
| 6.2 Luk 2018 | int | Luk18 p. 2, Theorem 1 (Luk18 line 165) | "Christoffel symbols not square integrable, metric continuous" is the gauge form; the extension form is Sbierski's. Neither is the conclusion of a theorem. |

**Duplication by object.** No owner was found for any notion defined here, on main or at the heads
of open pull requests, by `roadmaps grep` on: Hawking mass, area radius, tortoise, naked singular,
conformal completion, outer communication, black-hole region, event horizon, maximal (globally
hyperbolic) development, Einstein–scalar or Einstein–Maxwell, radiation field, Schwarzschild,
Nordström, Kerr, Boyer, spherically symmetric, trapped surface, Bondi. The hits were:

- **LorentzianGeometry:** scope sentences assigning these notions to consumers, and its own
  Schwarzschild exterior and de Sitter models, which are cited here;
- **WaveEquationsOnLorentzianManifolds:** Minkowski null infinity and radiation field, cited;
- **EinsteinConstraintEquations and PositiveMass:** Schwarzschild data, cited;
- **CompressibleEulerEquations(PartII):** Euler developments, comparison only;
- **two open proposals, neither defining any of these notions:**
  - HorizonThermodynamicsAndUnruh: Rindler wedge, KMS states and horizon-entropy constants;
  - CosmologyFLRW: the number √(3/Λ) as a de Sitter horizon radius.
- **SelfGravitatingSphericalEquilibria (open):** Newtonian polytropes only;
- **all other hits:** unrelated uses of the words (Kerr, Boyer, Bondi, weak null in algebra and
  topology).

## Catches

From the triage, confirmed in design:
- Ξ²e² charge normalisation (Hin18 (3.19), Hin26 §3);
- timelike geodesics in Sbierski's extension form;
- the forms of the black-hole region kept apart;
- the unit and sign clashes (κ, □, signature, AKU's v).

New in design:
- **WaveEq Layer 10.** It is stated only on globally hyperbolic spacetimes, so 1.2 needs the local
  form (gap, WaveEquationsOnLorentzianManifolds §10.4).
- **Ξ > 0.** It must be a hypothesis: Λa² = −3 makes Ξ = 0.
- **Axis.** The axis needs the Ξ⁻² in front of β²; otherwise there is a cone of angle 2πΞ.
- **Simple roots.** No simple-root hypothesis is needed in Kerr-star charts (extremal RN).
- **Visser (34).** Its sign is inconsistent with its ℓ (numbers above).
- **Constant scalar fields.** They need V′(φ₀) = 0.
- **Λ-renormalised mass.** It needs −Λr³/6 to be conserved.
- **ℝP² orbits.** They must be excluded from spherical symmetry.
- **Minkowski ∖ J⁺(0).** It needs r₁ > |u₀|/2, and it is not maximal, which is the witness for
  the maximality clause of 6.1.
- **Charge sign.** Kommemi's Q_e is −e.
- **RSR23 Definition 1.1.** It asks only for complete data.
- **Gauge-form threshold.** It is α > ½, against α > 0 (L¹) and α ≥ 1 (bounded).

## Notions moved down

None. Every notion used here is either owned by a supplier on main (cited by section) or defined in
this roadmap before its first use.

## Proposed Part IIs

None. Existence theorems are outside scope by the triage and are named in Scope as outside:
- Choquet-Bruhat–Geroch;
- Luk 2012 local existence;
- AKU Proposition 2.6.

So are stability, censorship and horizon regularity, and Sbierski's and Luk's theorems.

## Gaps

One supplier gap. All suppliers are on main.

- **`maxwell-without-global-hyperbolicity`.**
  - **Supplier:** WaveEquationsOnLorentzianManifolds, section "Layer 10: the Maxwell and Proca
    equations". It is cited in the README as WaveEquationsOnLorentzianManifolds §10.4, the next free
    id after §10.3 (Proca).
  - **Statement:** on an arbitrary spacetime of dimension N ≥ 2, Maxwell's equations dF = 0,
    δF = j (so δj = 0), and for T = F_μαF_ν^α − ¼gF²:
    - symmetry;
    - trace (1 − N/4)F²;
    - the dominant energy condition pointwise;
    - ∇^μT_μν = −F_ναj^α.
  - **Agreement:** on globally hyperbolic spacetimes it agrees with §10.1–§10.2.
  - **Route:** §10.2's computations are pointwise or local and use no Cauchy surface.
  - **Needed by:** 1.2, and through it by Layers 2–6.
  - **Recorded in:** plan.json `gaps`, and in full in the README's supplier contract.

`additions.package_problems` asks for `additions.json` recording this unit. That file belongs to
the packaging stage and is not one of the files this brief names, so it was not written. The
README carries the full text of the addition for that stage.

The Tau Ceti names in the README were grepped at the pin, because the resolver does not check
library names. All exist with the stated qualification:
- `TauCeti.Manifold.LorentzianMetric`, `.TimeOrientation`, `.TimeOrientation.IsFutureCausal`;
- `TauCeti.Manifold.ContMDiffNondegenerateMetric.IsExtension`, `.IsInextendible`,
  `.warpedProdTangentSpace`;
- `TauCeti.sphereRoundMetric`, `TauCeti.minkowskiForm`.

The Mathlib names were checked the same way.

## Sources

All 20 texts were read through the sources service from arXiv (open-repository, certified).

The filing's nine papers:
- AKU26, CK26, Hin26, SRVdM26, An25, DL25, Sbi26, RSR23, ACR25.

Background:
- DR08, Kom13, Daf05, Sbi16, CCH12, Luk18, Hin18, HV18, Luk12, CD03, Vis07.

Locator checks made in design:
- **Hin26 §3:** the b²Q² term, Kerr-star coordinates, Theorem 3.4 and the paragraph after it.
- **Sbi26 Definitions 1.1–1.2 and §2.1.2:** p. 6 rendered to an image to confirm "timelike
  geodesic" and the regularity classes.
- **Luk18:** p. 2 and Theorem 1 (Luk18 line 165).
- **Luk12 §2.3:** (8)–(11) and Definitions 1–2.
- **An25 §1.1:** Theorem 1.1.
- **Daf05 §3.**
- **SRVdM26:** (1.1) and (1.4).
- **HV18:** (3.1) and (3.6).
- **Kom13 (14)–(27):** Kom13 line 1470 to line 1567.
- **AKU26:** Definition 2.4 (AKU26 line 880), Lemma 2.2 and (2.27) (AKU26 line 852 to line 856).
- **Hin18 Proposition 3.2:** Hin18 line 1253.
- **RSR23 Definition 1.1:** RSR23 line 118 to line 131.

Choquet-Bruhat–Geroch 1969 and Christodoulou 1999 were not read. Nothing depends on them: both are
attribution only, for existence and for the restricted form's origin. No needs-references request
was filed, and no source was unreadable.

## Untrusted text

Nothing suspicious. No source, README, listing or pull-request text read during the design asked
for a command, a file change outside the job, a credential or a change of procedure.

## Checks run

- `design.validate_plan`: `[]`. `design.design_summary`: "6 layers, 18 targets, 90 tests, 1 gap
  (1 for suppliers)". `supplier_gap_problems` on the gap: `[]`.
- `roadmaps resolve` on the README:
  - one cross-roadmap citation found nowhere, the planned addition: "WaveEquationsOnLorentzianManifolds
    §10.4: WaveEquationsOnLorentzianManifolds has no 10.4 (checked main)";
  - Lean names found nowhere: none.
- `sources check` on the manifest: 0 problems.
- `cited_for` of every key equals the set of plan targets whose locator names it (computed).
- Full gate on a scratch copy (README with a placeholder `Suggested.lean` and `metadata.toml`):
  - every check is 0 except `depcheck=1` and `git=1`;
  - the depcheck line is "NOT IN ORDER: EinsteinEvolutionAndBlackHolesDictionary (insert it after
    its last supplier)", because the roadmap is not yet in ORDER.txt;
  - `git=1` is "not a git repository", the scratch copy;
  - both are artefacts of the scratch copy.

Dependency check, as the brief gives it:

```
candidate: EinsteinEvolutionAndBlackHolesDictionary is not in the merge order yet; checked as if placed after FluidInterfacesAndBoundaryLayersDictionary (the intake inserts it when its design is accepted)
depcheck: 35 roadmaps, 133 edges, 0 problem(s)
```

There is no UPWARD or CYCLE line.
