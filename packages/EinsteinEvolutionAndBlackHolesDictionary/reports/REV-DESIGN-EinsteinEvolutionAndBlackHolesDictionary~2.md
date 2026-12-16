<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35638#issuecomment-7757219568 -->
Review (claude) of 3655f30

Verdict: needs_changes

**Research link:** the README's list of consumers and the texts read: the vocabulary in which Angelopoulos–Kehle–Unger (2026), Chen–Klainerman (2026), Hintz (2018, 2026), Hintz–Vasy (2018), Rodnianski–Shlapentokh-Rothman (2023), An (2025), Luk (2018), Sbierski (2026) and Kommemi (2013) state their theorems on stability, horizons, censorship and weak null singularities.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P1) The rotated family of 3.3 is not well defined: `R*g` has axis `R⁻¹e₃`, not `R e₃`, so it does not depend only on `R e₃`

   A reader who states a theorem on the Kerr–(Newman–)de Sitter family parametrised by an angular-momentum vector, the parametrisation 3.3 attributes to Hintz–Vasy (3.1), gets from this definition a metric that depends on a choice the definition says is immaterial, and whose axis is in general not `a⃗/|a⃗|`.

   In "Rotated family" of 3.3 (lines 474–477) the metric is `R*g`, where `R ∈ SO(3)` "maps e₃ to a⃗/|a⃗|" and acts on the `S²`-factor, and the Prove bullet "Rotations" (lines 485–487) says "`R*g` depends only on `R e₃`, because `∂_φ` is Killing". The pull-back by `ω ↦ Rω` of a tensor that is invariant under rotations about `e₃` is invariant under rotations about `R⁻¹e₃`: its axis is `{ω : Rω = ±e₃} = ±R⁻¹e₃`. Take `a⃗/|a⃗| = e₁`. Let `R₁` be the rotation about `e₂` with `R₁e₃ = e₁` (so `R₁e₁ = −e₃`), and `R₂ = R₁T` with `T` the quarter turn about `e₃` (`Te₁ = e₂`, `Te₂ = −e₁`). Both map `e₃` to `e₁`. But `R₁⁻¹e₃ = −e₁` and `R₂⁻¹e₃ = T⁻¹(−e₁) = e₂`. Already for the invariant function `f(ω) = ω·e₃` one gets `R₁*f = −ω₁` and `R₂*f = ω₂`. So for `a ≠ 0` the two metrics `R₁*g` and `R₂*g` have different axes (the `dt dφ` term of 3.1 vanishes exactly on the axis), neither axis is `+e₁` with the stated sense of rotation, and the bullet is false. The reason given proves something else: `∂_φ` Killing gives `(TR)*g = R*T*g = R*g`, invariance under changing `R` on the left by a rotation about `e₃`, and those are the rotations with the same `R⁻¹e₃`. Hintz–Vasy use that direction: the spherical coordinates are chosen so that `a⃗/|a⃗|` is `θ = 0` (after their (3.13)), and their rotation satisfies `R a⃗ = |a⃗| e₃` (HV18 lines 1355–1358 and 1503).

   The smallest change: in the definition, "R ∈ SO(3) maps a⃗/|a⃗| to e₃"; in the bullet, "`R*g` depends only on `R⁻¹e₃ = a⃗/|a⃗|`". On the instance above: two rotations with `Re₁ = e₃` differ by a rotation about `e₃` on the left, so they give the same metric, with axis `R⁻¹e₃ = e₁`. The clause for `a⃗ = a e₃`, `a < 0` stays as it is (the half turn about the first axis maps `−e₃` to `e₃` and is its own inverse). The plan carries the same statement and needs the same change: target 3.3 ("R e₃ = a⃗/|a⃗|, depending only on a⃗") and its planned property "`R*g` depends only on `R e₃`". A Check that would have caught it: for `a⃗/|a⃗| = e₁`, the two rotations above, with the axes `−e₁` and `e₂` computed.

**Summary.** All seventeen remarks of the first round are repaired, and the repaired passages survive recomputation. One statement that the first round did not compute is false: the rotated family of 3.3 is defined with the rotation pointing the wrong way, so it is not well defined and does not have the axis it is named after. That is the only finding (P1); it is a one-clause repair in the README and the plan. There are two small corrections and no format notes.

## C01 — 5.3 points to the Checks for a failure of the inclusion of form (d) in form (c) that no Check shows

The last sentence of "Spherical escape regions inside form (c)" (lines 989–990) says "Without (i) and (ii) it need not, and form (c) can be strictly larger (Checks)". The Checks show the second half (the example `r = 1 + v/(1 − u)` on `(0, 1)²`) and nothing for the first, so a reader cannot see that the hypotheses are needed. The statement is true: on `Q = ((0, ½) × (0, 2)) ∪ ((0, 1) × (0, 1))` with `Ω = 1` and `r = 1 + χ(u)/(1 − v)`, `χ` smooth, zero on `(0, ½]` and positive on `(½, 1)`, one has `U = (½, 1)`, `v* ≡ 1`, the point `(¼, 1)` lies in form (d) (`¼ ≤ ¾`, `1 ≤ v*(¾)`), and its causal future lies in `[¼, ½) × [1, 2)`, where `r ≡ 1`, so it is not in form (c); here (ii) fails at that point. Add this instance as a Check. I verified no instance in which (i) alone fails; either add one or let the sentence say "without (ii)".

## C02 — 5.2 attributes the three clauses of an asymptotically flat null hypersurface to a definition that uses the term without defining it

"An asymptotically flat null hypersurface is (H, L, s) with (Rodnianski–Shlapentokh-Rothman Definition 1.1):" (lines 899–900) reads as if the clauses were in that definition. Definition 1.1 there supposes such a hypersurface, with a geodesic null normal, an affine parameter and its level surfaces, and does not say what asymptotically flat means (RSR23 lines 118–125; the term occurs twice more, undefined). The clauses (one crossing of each level set, future completeness, spheres, area radius tending to infinity) and the normality of `L̲` to the spheres, which is what makes it unique, are this roadmap's. Say so: "the following structure, which makes precise the term used in Definition 1.1 of …".

## Repairs of the first round, remark by remark

- F01 (form (d)): repaired. 5.3 now has "(d) for a spherically symmetric M with a double-null chart (u, v) of its quotient and the null infinity ℐ⁺_Q of §5.1: E = π⁻¹(J⁻(ℐ⁺_Q) ∩ Q)", and the comparison with (c) under hypotheses (i), (ii) instead of the order-convexity I proposed. The author's objections to my proposal are right: the Minkowski quotient `{ũ ≤ ṽ}` contains `(−1, −1)` and `(1, 1)` but not `(1, −1)`, and the L-shaped example of C01 is order-convex. 5.1 gained "r(u, v) is unbounded as v increases to v*(u)"; 5.2 and 6.1 now attribute the spherical sources to form (d).
- F02 (rescaling): repaired. "Constant rescaling. If f > 0 and b are constants, (H, fL, s/f + b) is such a structure with the same spheres S_s. Its transversal field is L̲/f …", with the Check "Spheres matter". My witness `s′ = r + c(ω)` did violate the level-set clause; the author's `s′ = r₁ + (r − r₁)/f(ω)` does not (recomputed below).
- F03 (reconstruction): repaired. "Remove the far edges: Q° = Q ∖ ({u = u₁} ∪ {v = v₁}) … For e = p = 0, Q° × S² is a characteristic development".
- F04 (N ≥ 3): repaired. "For N ≥ 3 and solutions of the Λ-vacuum equation near the boundary, R_g = 2NΛ/(N − 2). So, for N ≥ 3, the boundary is null for Λ = 0 …", with the two-dimensional de Sitter Check.
- C01–C09: all repaired. C01 "an incomplete ℐ⁺ does not produce a black-hole region, and Minkowski space, complete with B = ∅, shows that a complete one does not either"; C02 sentence deleted; C03 "Hintz 2018 §3.2 gives the metric in this form ((3.19), for Λ > 0), the potential and the charge integral. The field equations, for every Λ with Ξ > 0, are a computation …"; C04 second clause of Definition 3.1 stated and derived; C05 locators at the definitions of 1.1, 2.2, 3.4, 4.1, 5.1, 5.2, 5.4, 6.1, 6.2; C06 "The form that writes Q² in place of Ξ²e² in Δ_r has charge parameter Q = Ξe"; C07 "r_* → −∞ at a simple or double root at the lower end of I and r_* → +∞ at one at the upper end"; C08 the Checks of 2.1 and 2.2 carry their own data (listing §3.4 and §3.5 there would indeed close a cycle, as 3.4 needs §2.2 and 3.5 needs §2.1), and 4.3, 5.1, 5.2 list "(Checks)" needs; C09 "With the spacetime oriented by dt ∧ dr ∧ dθ ∧ dφ on every block".
- N01–N04: all repaired ("each segment … onto a null generator of ∂M"; "the subset ℐ⁺ = {q ∈ ∂⁺M̃ : g̃⁻¹(dΩ, dΩ)(q) = 0}"; the Reissner–Nordström Check at κ = 2 on the doubled slice; "f′ > 0 and h′ > 0" in 2.2 and 5.1).

Maintainer notes for this roadmap: none.

## Verified sound

**Supply direction.** Output of the dependency check: `candidate: EinsteinEvolutionAndBlackHolesDictionary is not in the merge order yet; checked as if placed after FluidInterfacesAndBoundaryLayersDictionary (the intake inserts it when its design is accepted)` and `depcheck: 36 roadmaps, 138 edges, 0 problem(s)`. No UPWARD or CYCLE line. The five suppliers are on main and none is on the list of roadmaps never to cite. The layer order is forced (2 needs 1.2; 3 needs 1.2, 2.1, 2.2; 4 needs 1, 2.2; 5 needs 2; 6 needs 4 and 5); no layer is named after a source's chapter.

**The planned supplier addition.** WaveEquationsOnLorentzianManifolds §10.4 (Maxwell's equations without global hyperbolicity) is the one statement the design plans for a supplier. On main Layer 10 still ends at §10.3, its standing hypothesis is still global hyperbolicity, and that README names no 10.4, so 10.4 is the next free id; the unit goes after §10.3 and before the layer's Examples. The content is that of §10.1–§10.2 without the Cauchy surface (`dF = 0`, `δF = j`, trace `(1 − N/4)F_αβF^αβ`, `∇^μT_μν = −F_ναj^α`), in the supplier's generality. The README has no gap token and no "must provide" line; the unit itself is written at the package stage.

**Library names at the pins** (14 opened): `Matrix.specialOrthogonalGroup` (Mathlib/LinearAlgebra/UnitaryGroup.lean, an abbreviation for a submonoid of matrices), `Manifold.IsSmoothEmbedding` (Mathlib/Geometry/Manifold/SmoothEmbedding.lean), `modelWithCornersEuclideanHalfSpace` (Mathlib/Geometry/Manifold/Instances/Real.lean), `intervalIntegral.integral_eq_sub_of_hasDerivAt` (Mathlib/MeasureTheory/Integral/IntervalIntegral/FundThmCalculus.lean), `LocallyLipschitzOn` (Mathlib/Topology/EMetricSpace/Lipschitz.lean), `MeasureTheory.MemLp` (Mathlib/MeasureTheory/Function/LpSeminorm/Defs.lean); `TauCeti.Manifold.LorentzianMetric` (TauCeti/Geometry/Manifold/Lorentzian/Basic.lean), `TimeOrientation` and `IsFutureCausal` (TauCeti/Geometry/Manifold/Lorentzian/TimeOrientation.lean), `IsExtension` and `IsInextendible` (TauCeti/Geometry/Manifold/VectorBundle/NondegenerateMetric/Extension.lean), `warpedProdTangentSpace`, `TauCeti.sphereRoundMetric` (TauCeti/Geometry/Manifold/Riemannian/Sphere/Basic.lean), `TauCeti.minkowskiForm` (TauCeti/LinearAlgebra/BilinearForm/Lorentzian/Minkowski.lean). The README attributes no backticked name to itself.

**Duplication audit.** Searched main and the open heads for the Kerr–Newman, Kerr–Schild and Boyer–Lindquist forms, the Hawking mass, Reissner–Nordström, maximal globally hyperbolic developments, event horizons, naked singularities and tortoise coordinates. No roadmap states any of them; the hits are scope sentences of the suppliers that leave them to consumers (LorentzianGeometry's scope, read this round: "matter models, asymptotic flatness, null infinity … black-hole regions and specific black-hole families beyond the Schwarzschild exterior of §2.2" belong to roadmaps that consume it) and two open roadmaps that mention event horizons without defining one (CosmologyFLRW, HorizonThermodynamicsAndUnruh). Pinned Mathlib and Tau Ceti have no Kerr, Reissner–Nordström or Schwarzschild metric. No other pull request changes this roadmap, no cited id is dropped, there is no second copy. Of the open roadmap pull requests whose names this review was given, none is on a neighbouring subject; ownership against them was checked through the search of their heads only.

Overlap check: read LorentzianGeometry, WaveEquationsOnLorentzianManifolds, EinsteinConstraintEquations (scope and the cited sections), with SemiRiemannianFoundations and PositiveMass for the cited sections; shared objects and owners: Schwarzschild exterior, de Sitter models, causal theory, double null foliations (LorentzianGeometry); constraint map and matter sources of data (EinsteinConstraintEquations); Maxwell's equations and tensor, Penrose compactification, Minkowski radiation field (WaveEquationsOnLorentzianManifolds); asymptotically Euclidean ends (PositiveMass); warped products and extensions (SemiRiemannianFoundations). Each is cited here and owned there; nothing has two owners.

**Sources** (the fifteen sampled targets; 16 texts opened this round). Kom13: (14)–(16), (18)–(27), Theorem 1.1 parts III and VI and footnote 6 (lines 295–315, 382–387, 1470–1567); (18) equals (R3) at κ = 2 with `Q² = e² + p²`. Daf05: §1.2 (1)–(4), §3, §5.4 (lines 88–96, 153–170, 410–420); (4) equals the mass equation at κ = 8π. AKU26: §2.1.1, (2.13)–(2.19), §2.2 with (2.26), Definition 2.4, Proposition 2.6, Remark 3.1; (2.26) is the extremal tortoise function of the 3.4 Check. RSR23 Definition 1.1 (lines 118–127). Sbi16 Definitions 2.1–2.2, Theorem 2.8. Sbi26 Definition 1.1, §2.1.2. Luk18 Theorem 1. Luk12 §2.3 (10), (11). CK26 (2.10) (equal to `g_*` at `e = Λ = 0`, since `Δ − a² sin²θ = ρ² − 2Mr`) and Definitions 3.9–3.10. Hin26 Theorem 3.4 and the paragraph after it. Hin18 Definition 3.1 (both clauses), Proposition 3.2, (3.19). HV18 (3.1), (3.12)–(3.13) and the rotation in §3.2 (see R01). Vis07 (32)–(34). SRVdM26 (1.4) (equal to the potential of the 3.5 Check, `D′/r = (2Mr − 2e²)/r⁴`). An25 (1.1), §2.2, §2.3, Remark 4. DR08 §2.5.1, Appendix F.2. Every sampled locator resolves and supports what it is cited for, with the attribution in C02 and the direction in R01. The author flagged no locator as unverified.

**Downstream use.**

- Downstream use: Theorem I(i) of Angelopoulos–Kehle–Unger (taken from the README's list of consumers), 6 clauses: the Einstein–Maxwell–scalar system → 1.2; characteristic data and `Q_max` → 4.3 (existence stated as outside the roadmap); null infinity of the chart → 5.1; its completeness → 5.2, E-completeness; the causal past of that null infinity → 5.3 form (d); event horizon → 5.3, boundary of the escape region.
- Downstream use: "contains a naked singularity", Definition 1.1 of Rodnianski–Shlapentokh-Rothman, 5 clauses: asymptotically flat null hypersurface → 5.2 (the roadmap's own clauses, C02); transversal field with `g(L, L̲) = −2` → 5.2; bounded affine lengths → 5.2; maximal globally hyperbolic development → 4.2; complete data → 4.1, 6.1(b).
- Downstream use: the Kerr–de Sitter family parametrised by mass and an angular-momentum vector, Hintz–Vasy (3.1), 3 clauses: the metric with parameter `|a⃗|` → 3.1; horizon-regular coordinates → 3.2; the rotation that puts the axis at `a⃗/|a⃗|` → 3.3, which gives a different axis (R01).

**Headline statements.** The three statements of the Summary are made in the layers with the same hypotheses (3.1 and 3.2; 2.2 and 3.5; the Checks of 5.2) and were recomputed (table). A design has no Lean file, so the padding probe and the statability check do not apply.

**Adversarial table** (values computed this round).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions: Λ, Hodge star, double-null | de Sitter; `−D dt² + D⁻¹dr² + r²γ`; `v = 4u̲` | `G = n(1 − (n+1)/2)g`, `Λ = n(n−1)/2 = 3`; `g^{tt}g^{rr} = −1`, `⋆(dt∧dr) = −r²vol`, charge `e`; `g(∂_u, ∂_u̲) = 4·(−Ω²/2) = −2Ω²` | ok | none |
| 1.1 trace form, divergence | general n; `V = s²`, `φ₀ = 1` | `tr T = −((n−1)/2)|dφ|² − (n+1)V`; `Ric = κdφ⊗dφ + κV(2/(n−1))g`; `V′(1) = 2` | ok | none |
| 1.2 trace form, spherical field | N = 4; `ℝ^{1,2}`, `F = dt∧dx` | `R = κ|dφ|² + 4κV + 4Λ`; `F² = −2`, trace `−½`; `⋆(du∧dv) = −(2r²/Ω²)vol`; `T_uv = 2f²/Ω² + (Ω²/8)F² = Ω²(e²+p²)/(4r⁴)`; `T_AB = (e²+p²)/(2r²)γ`; Kommemi's `2r²Ω⁻²F_uv = −e` | ok | none |
| 2.1 Checks | Minkowski, Schwarzschild, de Sitter patch, RN, `ℝP²` orbits | `m = 0`; `M`; `r³/2`, `ϖ_Λ = 0`; `M − e²/2r`, `ϖ = M` at κ = 2; `r = |x|/√2`, `m = r/4` | ok | none |
| 2.2 (R3), (R4), mass equations | Schwarzschild; Schwarzschild–de Sitter; general | `∂_u∂_vr = −DM/(2r²)`, `∂_u∂_v log D = DM/r³`; with Λ: both sides `D(Λr/6 − M/(2r²))`; (R4) from `Ric_uv` and (R3): Λ and V cancel; `∂_vϖ_Λ = −κr²Ω⁻²∂_ur(∂_vφ)² + (κ/2)Vr²∂_vr` | ok; equals Kom13 (18), Daf05 (4) | none |
| 3.1 determinant, axis, time orientation | general | `α∧β = −ρ²dt∧dφ`, `det = −ρ⁴sin²θ/Ξ⁴`; axis `((r²+a²)/Ξ)(dθ² + θ²dφ²)`; `α(V) = ρ²`, `β(V) = 0` | ok | none |
| 3.2 Kerr-star | general; extremal RN; de Sitter | `α = α_* − (Ξρ²/Δ_r)dr`, `β = β_*`; `g_*(X, X) = −(ρ²/Ξ²)(2Δ_r² + Δ_r + 2)`, discriminant `1 − 16 < 0`; `g_*(X, −∂_r) = −ρ²/Ξ`; `g_*(X, V) = −(ρ²/Ξ²)(Δ_r + 1 + Δ_r²)` | ok; equals CK26 (2.10) | none |
| 3.3 Kerr–Schild pull-back | general; `r = a = 1`, `θ = π/2` | `y dx − x dy = a sin²θ dr − (r²+a²)sin²θ dφ` for `(r + ia)`, so `Ψ*ℓ = dt̄ + dr − a sin²θ dφ = α_*`; `(r − ia)` with `+a`: `dr` coefficient `(r² − a²)/(r² + a²) = 0`, `ℓ = dv − dr − dφ` | ok | none |
| 3.3 rotated family | `a⃗/|a⃗| = e₁`, `R₁`, `R₂ = R₁T` | `R₁e₃ = R₂e₃ = e₁`; `R₁⁻¹e₃ = −e₁`, `R₂⁻¹e₃ = e₂`; `R₁*(ω·e₃) = −ω₁`, `R₂*(ω·e₃) = ω₂` | false | R01 |
| 3.4 tortoise | Schwarzschild, RN, extremal, de Sitter, negative mass | `A = r₊²/(r₊ − r₋)`, `B = −r₋²/(r₊ − r₋)`; `r²/(r−M)² = 1 + 2M/(r−M) + M²/(r−M)²`; `artanh r → +∞`; `r/(r + 2|M|)`, limit `−2|M| log 2|M|` | ok | none |
| 3.5 | second clause; modes; `Λ = 1/10, 1/9` | `(r⁻²D)′ = −2r⁻⁵(r² − 3Mr + 2e²)`, positive at `r₊`, negative at `r_c`; `V = D(ℓ(ℓ+1)/r² + D′/r + m₀²)`; `2.56³ − 76.8 + 60 ≈ −0.02`; `(r − 3)²(r + 6) = r³ − 27r + 54` | ok | none |
| 4.1 | de Sitter slice; doubled RN slice; weights | `Φ₀ = 6 = 2Λ`; `4m′/r² = 2e²/r⁴ = κ|E|²` at κ = 2; `G = κT − Λg` gives `(2κμ + 2Λ, κJ)`; `|x|^{−t}` in `W_δ` iff `−t < δ` | ok; agrees with EinsteinConstraintEquations §1.1, §5.1 | none |
| 4.3 | spherical reduction; Minkowski data; violated data | `(2/(Ω²r))(∂²r − 2∂logΩ ∂r) = −κΩ⁻²(∂φ)²`; `Q° = [−2, u₁) × [2, v₁)`, data on `[0, u₁ + 2)` and `[0, (v₁ − 2)/4)`; `∂_v²r = 2` | ok | none |
| 5.1 conformal law and Checks | N general; N = 2; `ρ²g`; de Sitter | `−2(N−1) − (N−2)(N−1) = −N(N−1)`; `2cos²T + 2sin²T = 2`; `g̃^{ρρ} = ρ²`, `R̃ = −2 + 2 = 0`, `12ρ² − 12ρ² = 0`; `−sin²T = −1 = −12/12` | ok | none |
| 5.2 Schwarzschild, Minkowski minus `J⁺(0)` | `r₀ = 4M` | `g(L̲, L̲) = −4D + 4D = 0`, `g(L, L̲) = −2`; `ṙ = −D(r₀)`; lengths `8M` and `4M`; `ℓ = |u₀|/2` | ok | none |
| 5.2 Spheres matter | `r₁ = 1`, `r = 2`, `f = 1`, `∇f = −½∂_θ` | angular part `(2·1/4)(−½) = −¼`; null: `−4 − 4b + 4/16 = 0`, `b = −15/16 ≠ −1` | ok | none |
| 5.3 (d) ⊆ (c); Kruskal; strict inclusion | Schwarzschild; `r = 1 + v/(1−u)`; L-shaped `Q` | `−U_KV_K = (r/2M − 1)e^{r/2M} > −1`; chart `{V_K > 0, U_KV_K < 1}` is order-convex (`UV ≤ U₂V₂ < 1` for `U > 0`); `U = ∅` but `r → ∞` as `u ↑ 1`; `(¼, 1)` in (d), `r ≡ 1` on its future | ok; the failing case has no Check | C01 |
| 5.3 Reissner–Nordström | ingoing form | `g(∂_v + D∂_r, ·) = dr`; at `D = 0`, `g(∂_v, −∂_r) = −1`, so `dr(X) ≤ 0` for future causal `X` | ok | none |
| 5.4 | Penrose factor; spherical wave | `Ω_P ∼ r⁻¹(1 + q₀²)^{−1/2}`; weight law gives the factor `(1 + q₀²)^{(n−1)/4}` between the two fields, as WaveEquationsOnLorentzianManifolds §11.3 has it; `rφ → F(u)`, `ψ(0) = 1` | ok | none |
| 6.2 | `r = 1 + u(v₀ − v)^{1/2}`; `1 + |u|^α` | `Γ^u_AB = 2r∂_vr γ_AB`, `∫(v₀ − v)⁻¹ = ∞`; `Γ^v_xx = ½∂_u(1 + |u|^α)`, `2α − 2 > −1` iff `α > ½` | ok | none |

**Supplier citations** (every item of a `*Needs:*` line that cites another roadmap, resolved on main this round).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | SemiRiemannianFoundations §2.5 | yes | yes | Einstein tensor, `div G = 0`, `G + Λg = 0` |
| 1.1 | LorentzianGeometry §2.1, §3.1, §4.1 | yes | yes | metric carrier, spacetimes, spacelike hypersurfaces |
| 1.1 | WaveEquationsOnLorentzianManifolds §1.3 | yes | yes | `□_g = −|det g|^{−1/2}∂_μ(…)`, Klein–Gordon `□_g + m²` |
| 1.1 | EinsteinConstraintEquations §1.1, §11.1 | yes | yes | `μ = T(ν, ν)`, `J = T(ν, ·)`; scalar sources |
| 1.2 | WaveEquationsOnLorentzianManifolds §1.3, §10.2 | yes | yes | `α ∧ ⋆β = g⁻¹(α, β)vol_g`; the tensor and its divergence |
| 1.2 | WaveEquationsOnLorentzianManifolds §10.4 | not on main | — | the planned supplier addition; 10.4 is the next free id |
| 1.2 | SemiRiemannianFoundations §2.5, §2.6 | yes | yes | |
| 1.2 | EinsteinConstraintEquations §11.3 | yes | yes | `μ = ½(|E|² + |B_m|²)`, `J = (E × B_m)^♭`, `n = 3` |
| 2.1 | LorentzianGeometry §2.1–§2.2, §3.1 | yes | yes | Schwarzschild exterior with `m > 0` |
| 2.1 | SemiRiemannianFoundations §2.6, §3.2 | yes | yes | warped products; geodesics |
| 2.2 | LorentzianGeometry §4.2, §8.2 | yes | yes | double null foliation: `g⁻¹(du, du̲) < 0`; null Raychaudhuri with `θ²/(n − 1)` |
| 2.2 | SemiRiemannianFoundations §2.6 | yes | yes | |
| 3.1 | LorentzianGeometry §2.1–§2.2, §3.1 | yes | yes | |
| 3.1 | SemiRiemannianFoundations §2.5 | yes | yes | |
| 3.1 | WaveEquationsOnLorentzianManifolds §1.3 | yes | yes | Hodge star |
| 3.2 | LorentzianGeometry §3.1, §4.2 | yes | yes | null hypersurfaces as level sets with `g⁻¹(du, du) = 0` |
| 3.3 | LorentzianGeometry §1.2, §2.2 | yes | yes | time cones; Minkowski space |
| 3.4 | LorentzianGeometry §2.2 | yes | yes | |
| 3.5 | WaveEquationsOnLorentzianManifolds §1.3 | yes | yes | |
| 4.1 | EinsteinConstraintEquations §1.1, §5.1, §11.1, §11.3 | yes | yes | §5.1's Check `1/r ∈ W_{−1/2}` fixes the weight convention |
| 4.1 | LorentzianGeometry §4.1 | yes | yes | |
| 4.1 | PositiveMass §0.1 | yes | yes | `FiniteEndedAE`, decay for `|α| ≤ 2`; two-ended Schwarzschild of order `n − 2` |
| 4.2 | LorentzianGeometry §3.1, §4.1, §7.1–§7.3, §7.6 | yes | yes | `D⁺_D(S)` for subsets of manifolds with boundary |
| 4.2 | SemiRiemannianFoundations §2.7, §3.2 | yes | yes | extensions into connected Hausdorff manifolds |
| 4.2 | EinsteinConstraintEquations §1.1 | yes | yes | |
| 4.3 | LorentzianGeometry §4.2, §4.4, §7.6 | yes | yes | corners; expansion |
| 5.1 | LorentzianGeometry §3.3–§3.4, §5.4, §7.6 | yes | yes | |
| 5.1 | SemiRiemannianFoundations §2.5 | yes | yes | `Ric = (2Λ/(d − 2))g` for `d ≥ 3`, as the repaired text now requires |
| 5.1 | WaveEquationsOnLorentzianManifolds §11.2 | yes | yes | `Ω = cos T + cos R`, `ℐ^± = {T = ±(π − R)}` |
| 5.2 | LorentzianGeometry §4.2–§4.3, §5.4 | yes | yes | |
| 5.2 | SemiRiemannianFoundations §3.2 | yes | yes | |
| 5.3 | LorentzianGeometry §3.3, §5.2, §7.1, §7.6 | yes | yes | push-up; `∂I^+(S)` closed achronal Lipschitz |
| 5.4 | WaveEquationsOnLorentzianManifolds §11.1–§11.3 | yes | yes | weight `Ω^{−(n−1)/2}`; factor `(1 + q₀²)^{−(n−1)/4}` |
| 6.1 | LorentzianGeometry §3.2–§3.3, §7.6 | yes | yes | |
| 6.2 | LorentzianGeometry §1.3, §4.2, §7.4 | yes | yes | null hypersurfaces of continuous metrics |
| 6.2 | SemiRiemannianFoundations §2.7, §3.2 | yes | yes | |

For LorentzianGeometry §2.2, §4.2, §5.2, §5.4, §7.1, §7.6, §8.2, SemiRiemannianFoundations §2.5, §2.7, EinsteinConstraintEquations §1.1, §5.1, §11.1, §11.3, PositiveMass §0.1 and WaveEquationsOnLorentzianManifolds Conventions, §1.3, §10.1–§10.2, §11.2–§11.3 I read the statements used; for the other cited sections I read the opening statement and confirmed the subject.

**Copyright and arrangement.** Source independence: 10 passages compared with 10 sources (RSR23 Definition 1.1, Daf05 §3, DR08 §2.5.1, Kom13 Theorem 1.1 part III, CK26 Definitions 3.9–3.10, Hin18 Definition 3.1, Sbi16 Definitions 2.1–2.2, AKU26 §2.1.1, HV18 §3.2, Vis07 (32)–(34)), none shared beyond formulas and standard terms; largest share AKU26 and Kom13, about 7 each of about 47 locators in the layers; contents compared with AKU26 (introduction, preliminaries, then the stability proof) and Kom13 (introduction, preliminaries, boundary characterisation, extension principle): independent, no layer corresponds to a section of either.

Research link: the README's list of consumers and the texts read: the vocabulary in which Angelopoulos–Kehle–Unger (2026), Chen–Klainerman (2026), Hintz (2018, 2026), Hintz–Vasy (2018), Rodnianski–Shlapentokh-Rothman (2023), An (2025), Luk (2018), Sbierski (2026) and Kommemi (2013) state their theorems on stability, horizons, censorship and weak null singularities.

## Not verifiable

- Elaboration: not available (this lane does not elaborate), and a design has no Lean file.
- AKU26, Hin26, Sbi26 and SRVdM26 are texts recognised by OCR. Numbers and statements were readable; several displays were not (AKU26 (2.3)–(2.4), (2.13)–(2.17)), so the sign statement of the 1.2 Check on (2.3)–(2.4) was not re-read by me; the reduced equations were checked against Kom13 (18)–(21) and Daf05 (1)–(4) instead.
- The sources cited only in the plan and the manifest (DL25, ACR25, CD03, CCH12) were not reopened this round.
- The 2026 journal volumes given for AKU26, CK26, Hin26, SRVdM26 and Sbi26 in the References could not be confirmed from the arXiv texts held.

## Source issues

- **Misprint** in Vis07 at (32)–(34), §4, printed pages 10–11: the source says the Kerr–Schild form has the term `+a(y dx − x dy)` while the coordinate change is `x + iy = (r − ia)e^{iφ} sin θ`; it should be `(r + ia)` with that term, or `−a(y dx − x dy)` with `(r − ia)`; affects a stated result.

## For the human reviewers

- Scope: the README says the roadmap proves no existence, stability or censorship theorem (Summary); it is a dictionary of definitions with computed examples. Its sources are refereed articles (manifest ids AKU26 to Vis07).
- Licence: none open; all twenty manifest entries are arXiv copies recorded as certified. The journal data printed for five 2026 articles (References) was not confirmed.
- Not tested: AKU26, one of the two sources with the largest share of locators, was read through OCR; the wording comparison against it is coarse.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3655f30be1e27af6c7f56e690f2e82bbbae61eab", "job": "REV-DESIGN-EinsteinEvolutionAndBlackHolesDictionary~2", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
