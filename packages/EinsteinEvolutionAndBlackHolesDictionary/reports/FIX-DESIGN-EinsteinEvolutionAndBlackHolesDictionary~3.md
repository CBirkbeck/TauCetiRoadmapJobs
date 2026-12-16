# FIX-DESIGN-EinsteinEvolutionAndBlackHolesDictionary~3

This round repairs the findings of REV-DESIGN-EinsteinEvolutionAndBlackHolesDictionary~2, the review of head 3655f30. The review has one finding (F01, P1) and two small corrections (C01, C02). It has no format notes. All three were checked against the sources and are right, and all three are applied. Nothing is disputed.

Only `design/README.md`, `design/plan.json` and this report were edited. `sources.toml` needed no change.

## F01 (P1) — applied

3.3: "R ∈ SO(3) maps e₃ to a⃗/|a⃗|" → "R*g, the pull-back by (t, r, ω) ↦ (t, r, Rω), … R maps a⃗/|a⃗| to e₃". Rotations: "depends only on R e₃" → "depends only on R⁻¹e₃ = a⃗/|a⃗|", since (TR)*g = R*g; adds the Killing field (a⃗/|a⃗|) × ω and R*ρ². New Check "Direction of the rotation"; plan matched.

## C01 (C) — applied

5.3: "Without (i) and (ii) it need not" → "Neither hypothesis can be dropped". New Checks "(ii) is needed" (the review's L-shaped instance, where (i) holds) and "(i) is needed" (the slit square (0, 1)² ∖ ({½} × [¼, 1)), where (ii) holds, (i) fails and form (d) is not inside form (c)). Plan tests added.

## C02 (C) — applied

5.2: "is (H, L, s) with (Rodnianski–Shlapentokh-Rothman Definition 1.1):" → "is (H, L, s) with the following structure, which makes precise the term that Rodnianski–Shlapentokh-Rothman Definition 1.1 uses without defining it:". Added after the transversal field: "Definition 1.1 there asks only transversality, and normality to the S_s is what makes L̲ unique." The plan's 5.2 locator says the same.

## Evidence for F01

- **The pull-back computation.** For any R, (R∘S)* = S*∘R*. So R*g is invariant under S exactly when RSR⁻¹ is an isometry of g. For g with a ≠ 0 these are the rotations about e₃, so S runs over the rotations about R⁻¹e₃, and the axis of R*g is R⁻¹e₃.
- **What the old reason proves.** "∂_φ is Killing" gives (TR)*g = R*g for T a rotation about e₃. TR and R have the same R⁻¹e₃, but they need not have the same Re₃.
- **Source.** HV18 §3.2, after (3.13), chooses the spherical coordinates so that a/|a| is θ = 0, and ∂_φ turns counterclockwise about it (HV18 lines 1355–1358). The proof of Proposition 3.5 uses a rotation R with Ra = |a|e₃ (HV18 line 1503). The repaired definition uses that direction.
- **Hintz–Vasy (3.1).** It is the parameter space {(M, a⃗) : M > 0, a⃗ ∈ ℝ³} (HV18 line 1210), so the citation "parametrisation of Hintz–Vasy (3.1)" stays. The sentence now adds "with the rotation of their §3.2".

## Pattern repairs (other places)

- **Rotations elsewhere.** A search of the README and the plan for `SO(3)`, `rotat`, `R e₃` and `a⃗` finds no other pull-back by a rotation that is used to fix an axis.
  - The other SO(3) uses are the actions of Layer 2 and Conventions. They need no direction.
  - The boosted family is P*g_KS on P⁻¹(ℝ × (ℝ³ ∖ D_a)). Its domain and the factor f∘P already have the right direction.
  - The 4.2 Check "a rotation R moves ι(x) to (0, Rx)" is a push-forward of points and is correct as written.
- **The plan.** In target 3.3, the statement, the hypothesis "R ∈ SO(3) acting on the S² factor" and the API entry `TauCeti.rotatedKerrNewmanDeSitter.wellDefined` are repaired. The plan also gets a new test, `rotation_direction`.
- **C01 in the plan.** The 5.3 tests get `condition_ii_needed` and `condition_i_needed`.
- **Other citations of RSR23 Definition 1.1.** The two other places (4.1, about complete data, and 6.1, reading (b)) cite what the definition does state: maximal globally hyperbolic developments of complete data, and incompleteness of null infinity. They are unchanged.

## Adversarial pass on the new and changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 3.3 R*g depends only on R⁻¹e₃ | a⃗/|a⃗| = e₁; R₁⁻¹ and TR₁⁻¹ (R₁ = [[0,0,1],[0,1,0],[−1,0,0]], T = [[0,−1,0],[1,0,0],[0,0,1]]) | R₁⁻¹e₁ = e₃, TR₁⁻¹e₁ = Te₃ = e₃; (R₁⁻¹)⁻¹e₃ = R₁e₃ = e₁, (TR₁⁻¹)⁻¹e₃ = R₁T⁻¹e₃ = e₁; (TR₁⁻¹)*g = (R₁⁻¹)*T*g = (R₁⁻¹)*g | true | F01 |
| 3.3 old clause "R e₃ = a⃗/|a⃗|" | R₁, R₂ = R₁T | R₁e₃ = R₂e₃ = e₁; R₁ᵀe₃ = (−1, 0, 0), R₂ᵀe₃ = Tᵀ(−1, 0, 0) = (0, 1, 0); cosθ ↦ −ω₁, ω₂ | false (two axes) | replaced; now a Check |
| 3.3 Killing field ω ↦ â × ω | general R with Râ = e₃; â = e₁ | R⁻¹(e₃ × Rω) = R⁻¹e₃ × ω = â × ω; e₁ × ω = (0, −ω₃, ω₂), zero exactly at ω = ±e₁; under the old R₁ it is −e₁ × ω, the opposite sense | true | F01 |
| 3.3 R*ρ² = r² + (a⃗·ω)² | a⃗ = 2e₁; ω = e₁, e₂ | |a⃗|²(Rω·e₃)² = |a⃗|²(ω·â)²; values r² + 4 on the axis, r² on the equator; R*Δ_θ = 1 + (Λ/3)(a⃗·ω)² | true | F01 |
| 3.3 a < 0 clause (kept) | a⃗ = a e₃, a < 0; R = diag(1, −1, −1) | R(−e₃) = e₃, R² = 1; Rω = (sinθ cosφ, −sinθ sinφ, −cosθ), so (θ, φ) ↦ (π − θ, −φ); cos²(π − θ) = cos²θ; φ ↦ −φ turns parameter |a| into −|a| = a (3.1 Sense of rotation) | true | none |
| 3.3 sense versus §3.1 | a > 0, Λ = e = 0 | coefficient of 2 dt dφ is a sin²θ(Δ − r² − a²)/ρ² = −2Mra sin²θ/ρ² < 0, so the frame dragging −g_tφ/g_φφ > 0 is in the +φ sense; after R it is counterclockwise about â | true | "sense of rotation is that of a⃗" |
| 5.3 Check "(ii) is needed" | Q = ((0, ½) × (0, 2)) ∪ ((0, 1) × (0, 1)), χ(u) = exp(−1/(u − ½)) for u > ½, else 0 | the slices u ∈ (½, 1) are (0, 1) with r → ∞, u ≤ ½ has r ≡ 1, so U = (½, 1) and v* ≡ 1; (¼, 1) ≤ (¾, 1) ∈ ℐ⁺_Q; J⁺(¼, 1) ⊆ [¼, ½) × [1, 2), sup r = 1; (i): every rectangle [p, q] lies in (0, 1)² (v_q < 1) or in (0, ½) × (0, 2) (v_q ≥ 1, so u_q < ½); (ii) fails, v = 1 = v*(¾) | true | C01 |
| 5.3 Check "(i) is needed" | Q = (0, 1)² ∖ ({½} × [¼, 1)), same χ | the slice u = ½ is (0, ¼) with r ≡ 1, so ½ ∉ U; the slices u ∈ (½, 1) are (0, 1), so U = (½, 1), v* ≡ 1, and every point of Q is ≤ some (u′, 1), so form (d) gives E = M; from (¼, ¼) a monotone curve meets u = ½ at v ≥ ¼, which is in the slit; sup r on J⁺ = 1; form (c) gives E = Q ∖ ((0, ½) × [¼, 1)) lifted; (ii): v < 1 on Q; (i) fails for (¼, ¼) ≤ (¾, ½) | true | C01 |
| 5.3 inclusion theorem against the new Checks | both Checks | each Check breaks exactly one of (i) and (ii), so neither refutes the theorem; the earlier Check (r = 1 + v/(1 − u)) breaks neither and shows strictness | consistent | none |
| 5.2 uniqueness of L̲ | null frame (L, L̲₀, e₁, e₂), L̲₀ ⊥ S_s, g(L, L̲₀) = −2 | X = αL + L̲₀ + c^A e_A has g(L, X) = −2, and X is null iff α = |c|²/4: a 2-parameter family; X ⊥ T S_s iff c = 0; for c = (1, 0), X = ¼L + L̲₀ + e₁ is transversal and null with g(L, X) = −2 but not normal | true | C02 |

## Supplier citations in the changed sections

The `*Needs:*` lines of 3.3, 5.2 and 5.3 did not change. The sections they cite were confirmed on main this round (headings in LorentzianGeometry and SemiRiemannianFoundations).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.3 | LorentzianGeometry §1.2 | yes, main ("Time cones and reverse inequalities") | yes | proper orthochronous maps preserve the time cone |
| 3.3 | LorentzianGeometry §2.2 | yes, main ("Model spacetimes and extension examples") | yes | Minkowski space |
| 5.2 | LorentzianGeometry §4.2–§4.3 | yes, main | yes | null hypersurfaces and their generators |
| 5.2 | LorentzianGeometry §5.4 | yes, main ("Conformal null geodesics and affine parameters") | yes | affine parameters |
| 5.2 | SemiRiemannianFoundations §3.2 | yes, main ("Geodesic predicates, spray, maximal flow and exponential") | yes | maximal geodesics and their domain |
| 5.3 | LorentzianGeometry §3.3, §5.2, §7.1, §7.6 | yes, main | yes | causal relations, push-up, achronal boundaries, causality in subsets |

The new Checks use only the products Check of 5.3 and the warped products of §2.1, which 5.3 already lists. No new supplier is cited.

## Checks run

- **Dependency check.** Run after the last edit. It shows no UPWARD and no CYCLE line:

      candidate: EinsteinEvolutionAndBlackHolesDictionary is not in the merge order yet; checked as if placed after FluidInterfacesAndBoundaryLayersDictionary (the intake inserts it when its design is accepted)
      depcheck: 36 roadmaps, 138 edges, 0 problem(s)

- **Plan validator.** `design.validate_plan` returns `[]`. The summary reads "design of EinsteinEvolutionAndBlackHolesDictionary: 6 layers, 18 targets, 98 tests, 1 gap (1 for suppliers)".
  - The test count went from 95 to 98: 3.3 `rotation_direction`, 5.3 `condition_ii_needed` and `condition_i_needed`.
  - `plan.json` keeps its one-space layout and trailing newline (a round-trip comparison matches, as at the head).
- **Citation resolver.** `roadmaps resolve` (main 99f280d, 310 open heads) lists only "156: WaveEquationsOnLorentzianManifolds §10.4: WaveEquationsOnLorentzianManifolds has no 10.4 (checked main)". That is the planned supplier addition, and §10.4 is the next free id of that Layer 10. No Lean name is missing.
- **Manifest.** `sources check` reports 0 problems for `sources.toml`.
- **Lean.** This is the design stage, so there is no `Suggested.lean`. Nothing was elaborated and no `#check` was run.
- **Sources.** No fetch was needed. HV18 §3.2 and RSR23 Definition 1.1 were read in the cached texts (HV18 lines 1210, 1318, 1355–1362, 1472–1503; RSR23 lines 116–127).
- **Ownership.** No new notion was introduced. The rotated family was already 3.3's own, and the new Checks are instances of 5.3's own forms. So there was nothing new to check against main or the open pull requests.

## For the maintainer

- **Changed names.** No section id, layer id or planned Lean name changed. The statement of the planned API entry `TauCeti.rotatedKerrNewmanDeSitter.wellDefined` changed, and no other roadmap cites it.
- **WaveEquationsOnLorentzianManifolds §10.4.** The planned supplier addition is unchanged. The package stage writes it.
- **Suspicious instructions.** None were found in the review or in the texts read.
