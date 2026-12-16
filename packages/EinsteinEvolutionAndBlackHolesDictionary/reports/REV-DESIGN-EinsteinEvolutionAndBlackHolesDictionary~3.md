<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35638#issuecomment-7758729734 -->
Review (claude) of f34cbca

Verdict: accepted

**Source independence:** 15 passages compared with 13 sources (RSR23 Definition 1.1, CK26 Definitions 3.9–3.10, Daf05 §3 and §5.4, Kom13 Theorem 1.1 part III and §2.2, DR08 §2.5.1, Sbi16 Definitions 2.1–2.2, Sbi26 §2.1.2, Luk18 Theorem 1, Luk12 §2.3, Hin18 Definition 3.1, HV18 §3.2, Hin26 after Theorem 3.4, AKU26 §2.1.1, Vis07 (32)–(34)), none shared beyond formulas and standard terms of at most five words; largest share AKU26 and Kom13, 6 each of about 44 locators in the layers; contents compared with AKU26 (introduction, preliminaries in spherical symmetry, then the stability proof) and Kom13 (introduction, preliminaries, boundary characterisation, extension principle): independent, no layer corresponds to a section of either.

**Research link:** the README's list of consumers and the texts read: the vocabulary in which Angelopoulos–Kehle–Unger (2026), Chen–Klainerman (2026), Hintz (2018, 2026), Hintz–Vasy (2018), Rodnianski–Shlapentokh-Rothman (2023), An (2025), Luk (2018), Sbierski (2026) and Kommemi (2013) state their theorems on stability, horizons, censorship and weak null singularities.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: no finding. The one finding of the second round (the direction of the rotation in 3.3) and its two small corrections (5.3, 5.2) are repaired, and the repaired passages and the three new Checks hold when recomputed. The fifteen sampled targets were recomputed and their locators read in the cached texts. There are one small correction and two format notes, none blocking.

## C01 — The signature convention names Hintz 2018 and Hintz 2026 but not Hintz–Vasy, whose metric 3.3 refers to and which is written in (+, −, −, −) as well

A reader who sets the metric (3.12) of Hintz–Vasy beside 3.1, as the sentence "the parametrisation of Hintz–Vasy (3.1), with the rotation of their §3.2" in 3.3 (line 477) invites, finds every sign reversed and is not told why: the Conventions bullet "Spacetimes" (line 59) lists the sources converted by `g ↦ −g` as "(Hintz 2018, Hintz 2026)". Hintz–Vasy (3.12) has `+μ̃_b/((1+λ_b)²ρ_b²)(dt − a sin²θ dφ)²` and `−κ_b sin²θ/((1+λ_b)²ρ_b²)(a dt − (r²+a²)dφ)²` (HV18 lines 1345–1349), the same signature as Hintz 2018 (3.19) (Hin18 lines 1412–1420). Add Hintz–Vasy to the parenthesis.

## N01 — In 3.3 "proper orthochronous" is glossed by a condition that is only "orthochronous"

"Boosted family" (line 470) explains a proper orthochronous Poincaré map as "L a linear isometry preserving the time cone"; that also admits spatial reflections. No statement depends on it (a reflection still gives a Kerr–Schild metric isometric to Kerr). Would "with det L = 1" be added, or "proper" dropped?

## N02 — In 4.3 "The intervals may be half-open" describes intervals that the definition makes half-open always

The pieces are `[0, u̲₁) × S` and `[0, u₁) × S` (lines 746–747), so the sentence at line 758 presumably means that the far end is never part of the data. "The far ends are open" would say it.

## Repairs of the second round, remark by remark

- **F01 (P1), rotated family of 3.3: repaired.** The definition now reads "R*g, the pull-back of g by (t, r, ω) ↦ (t, r, Rω), where g has parameter |a⃗| and R ∈ SO(3) maps a⃗/|a⃗| to e₃", and the bullet "R*g depends only on R⁻¹e₃ = a⃗/|a⃗|: two rotations mapping a⃗/|a⃗| to e₃ differ by a rotation T about e₃ on the left, and (TR)*g = R*T*g = R*g because ∂_φ is Killing. The rotational Killing field of R*g is ω ↦ (a⃗/|a⃗|) × ω … and R*ρ² = r² + (a⃗·ω)²". Recomputed: if `Râ = R′â = e₃` then `R′R⁻¹` fixes `e₃`; the pull-back of `e₃ × ω` is `R⁻¹(e₃ × Rω) = â × ω`; `(Rω·e₃)² = (ω·â)²`. The direction agrees with Hintz–Vasy (`Ra = |a|e₃`, HV18 line 1503; `a/|a|` is `θ = 0` and `∂_φ` turns counterclockwise about it, HV18 lines 1355–1357). The plan's target 3.3 carries the same statement and the new test.
- **C01, 5.3: repaired.** "Neither hypothesis can be dropped, and form (c) can be strictly larger (Checks)", with the two new Checks "(ii) is needed" and "(i) is needed". Both recomputed (table).
- **C02, 5.2: repaired.** "with the following structure, which makes precise the term that Rodnianski–Shlapentokh-Rothman Definition 1.1 uses without defining it" and "Definition 1.1 there asks only transversality, and normality to the S_s is what makes L̲ unique". The definition does take the hypersurface as given and calls the transversal null vector with `g(L, L̲) = −2` unique without a normality clause (RSR23 lines 118–122); the two-parameter family `αL + L̲₀ + c^A e_A`, `α = |c|²/4`, shows that normality is needed.

The repaired pattern (a pull-back whose direction decides an axis or a domain) occurs once more, in the boosted family `P*g_KS` on `P⁻¹(ℝ × (ℝ³ ∖ D_a))` with the factor `f ∘ P`; the direction is right there. The other two citations of Definition 1.1 (4.1 on complete data, 6.1(b)) cite what it states (RSR23 lines 126–129).

Notes of a maintainer for this roadmap: none.

## Verified sound

**Supply direction.** Output of the dependency check:

    candidate: EinsteinEvolutionAndBlackHolesDictionary is not in the merge order yet; checked as if placed after FluidInterfacesAndBoundaryLayersDictionary (the intake inserts it when its design is accepted)
    depcheck: 36 roadmaps, 138 edges, 0 problem(s)

No UPWARD or CYCLE line. The five suppliers and the three roadmaps cited for comparison only (LocalVariationalFieldTheory §6.1, CompressibleEulerEquations §8.1–§8.2, CompressibleEulerEquationsPartII §3.3) are on main with those sections; none is on the list of roadmaps never to cite. The layer order is forced by the needs lines (2 needs 1.2; 3 needs 1.2, 2.1, 2.2; 4 needs 1 and 2.2; 5 needs 2; 6 needs 4 and 5) and no layer is named after a source's chapter.

**The planned supplier addition.** WaveEquationsOnLorentzianManifolds §10.4 is the one statement planned for a supplier. On main its Layer 10 still ends with `### 10.3 The Proca equation`, its standing hypothesis is global hyperbolicity, and that README names no 10.4, so 10.4 is the next free id and the unit goes after §10.3, before the layer's Examples. Its content is §10.1's equations and §10.2's tensor without the Cauchy surface (`dF = 0`, `δF = j`, hence `δj = 0`; trace `(1 − N/4)F_αβF^αβ`; `∇^μT_μν = −F_ναj^α`), in the supplier's generality; no roadmap on main or open states Maxwell's equations on a spacetime that need not be globally hyperbolic. The README has no gap token and no "must provide" line; the unit itself is written at the package stage.

**Supplier citations of the changed sections** (3.3, 5.2, 5.3), and of the sections whose supplier text I read in full this round, resolved on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.3 | LorentzianGeometry §1.2 | yes | yes | time cones: two components, `b(v, w) < 0` criterion |
| 3.3 | LorentzianGeometry §2.2 | yes | yes | model spacetimes (Minkowski) |
| 5.2 | LorentzianGeometry §4.2 | yes | yes | null hypersurfaces, null normals, future direction from a time orientation |
| 5.2 | LorentzianGeometry §4.3 | yes | yes | `∇_L L = κL`, null generators |
| 5.2 | LorentzianGeometry §5.4 | yes | yes | affine parameters of null geodesics |
| 5.2 | SemiRiemannianFoundations §3.2 | yes | yes | maximal geodesics |
| 5.3 | LorentzianGeometry §3.3 | yes | yes | `I^±`, `J^±`, transitivity, `I^+` open |
| 5.3 | LorentzianGeometry §5.2 | yes | yes | push-up, `J^+(p) ⊆ closure I^+(p)` |
| 5.3 | LorentzianGeometry §7.1 | yes | yes | `∂I^+(S)` closed achronal Lipschitz with empty edge |
| 5.3 | LorentzianGeometry §7.6 | yes | yes | causal curves in subsets of manifolds with boundary |
| 1.2 | WaveEquationsOnLorentzianManifolds §1.3 | yes | yes | `α ∧ ⋆β = g⁻¹(α, β) vol_g`, `δ` |
| 1.2 | WaveEquationsOnLorentzianManifolds §10.2 | yes | yes | the tensor, `∇^μT_μν = −F_ναj^α` |
| 1.2 | WaveEquationsOnLorentzianManifolds §10.4 | not on main | — | the planned addition; next free id of Layer 10 |
| 5.1 | WaveEquationsOnLorentzianManifolds §11.2 | yes | yes | `Ω = cos T + cos R`, `ℐ^± = {T = ±(π − R), 0 < R < π}` |
| 5.4 | WaveEquationsOnLorentzianManifolds §11.3 | yes | yes | limit of `r^((n−1)/2)u` equals `(1 + q₀²)^(−(n−1)/4)ũ` |

For the remaining citations (LorentzianGeometry §1.3, §2.1, §3.1, §3.2, §3.4, §4.1, §4.4, §7.2–§7.4, §8.2; SemiRiemannianFoundations §2.5–§2.7; EinsteinConstraintEquations §1.1, §5.1, §11.1, §11.3; PositiveMass §0.1; WaveEquationsOnLorentzianManifolds §11.1) I confirmed that the section exists on main under the cited subject and rely on the second round's table, whose rows name the statement used.

**Library names at the pins** (opened this round): `Matrix.specialOrthogonalGroup` (Mathlib/LinearAlgebra/UnitaryGroup.lean, an abbreviation for a submonoid of matrices), `Manifold.IsSmoothEmbedding` (Mathlib/Geometry/Manifold/SmoothEmbedding.lean), `modelWithCornersEuclideanHalfSpace` (Mathlib/Geometry/Manifold/Instances/Real.lean), `intervalIntegral.integral_eq_sub_of_hasDerivAt` (Mathlib/MeasureTheory/Integral/IntervalIntegral/FundThmCalculus.lean), `LocallyLipschitzOn` (Mathlib/Topology/EMetricSpace/Lipschitz.lean), `MeasureTheory.MemLp` (Mathlib/MeasureTheory/Function/LpSeminorm/Defs.lean); `TauCeti.Manifold.LorentzianMetric.TimeOrientation` (TauCeti/Geometry/Manifold/Lorentzian/TimeOrientation.lean), `IsExtension`, `IsInextendible` (TauCeti/Geometry/Manifold/VectorBundle/NondegenerateMetric/Extension.lean), `warpedProdTangentSpace` (used in TauCeti/Geometry/RicciFlow/StandardCap/PuncturedMetric.lean), `TauCeti.sphereRoundMetric` (TauCeti/Geometry/Manifold/Riemannian/Sphere/Basic.lean), `TauCeti.minkowskiForm` (TauCeti/LinearAlgebra/BilinearForm/Lorentzian/Minkowski.lean). The README attributes no backticked name to itself.

**Duplication audit.** Searched main and the open heads for Kerr, Reissner–Nordström, the Hawking mass, tortoise coordinates, maximal globally hyperbolic developments, null infinity, event horizons and naked singularities. Nobody states any of them: the hits on main are LorentzianGeometry's scope sentence, which leaves maximal developments, matter models, null infinity, black-hole regions and black-hole families to consumers, WaveEquationsOnLorentzianManifolds §11.2 (the Minkowski compactification, cited here), and EinsteinConstraintEquations' scope ("gluing to Kerr data, which needs the Kerr family"). Among the open roadmaps, CosmologyFLRW and HorizonThermodynamicsAndUnruh name event horizons only in a reference, and SelfGravitatingSphericalEquilibria states that it defines neither Lorentzian metrics nor the Schwarzschild solution. Pinned Mathlib and Tau Ceti have none of the objects. No other pull request changes this roadmap, no cited id is dropped, there is no second copy. Of the open pull requests whose names this review was given, none is on a neighbouring subject; ownership against them was checked through the search of their heads.

Overlap check: read LorentzianGeometry, WaveEquationsOnLorentzianManifolds, EinsteinConstraintEquations (scope and the cited sections), with CosmologyFLRW and SemiRiemannianFoundations through the search and the cited sections; shared objects and owners: causal theory, null hypersurfaces, double null foliations, the Schwarzschild exterior and de Sitter models (LorentzianGeometry); the constraint map and matter sources of data (EinsteinConstraintEquations); Maxwell's equations and tensor, the Penrose compactification, the Minkowski radiation field (WaveEquationsOnLorentzianManifolds). Each is cited here and owned there; nothing has two owners.

**Sources** (the fifteen sampled targets; the author flagged no locator as unverified). Read this round, each at its locator:

- An25: (1.1) and §2.2 are the Einstein–scalar system with `κ = 1` (lines 22–23, 791–793); §2.3 has `m = (r/2)(1 + 4Ω⁻²∂_u r ∂_v r)` (line 952); the gauge `−2Ω²(du ⊗ du̲ + du̲ ⊗ du)` (line 783); Remark 4 (line 169).
- AKU26: §2.1.1 defines spherical symmetry as `Q × S²` with a global double-null chart and the gauge change by `(U′V′)⁻¹` (lines 709–731); (2.13)–(2.17), (2.19) (lines 771–798); §2.2 and (2.26), the extremal tortoise function `r − M²/(r − M) + 2M log(r − M)` up to a constant (lines 813–826); Definition 2.4, Proposition 2.6, Remark 3.1 (lines 880, 903, 965).
- Kom13: (14)–(27) (lines 1470–1567); (18) equals (R3) at `κ = 2`, `Λ = V = 0`, `Q² = e² + p²`; (16) gives `Q_e = 2r²Ω⁻²F_uv = −e` for the field of 1.2; (17) is `κT^EM_uv` at `κ = 2`; Theorem 1.1 parts III and VI and footnote 6 (lines 295–315, 382–387); §2.1 (lines 1465–1479).
- Daf05: §1.2 (1)–(4), §3, §5.4 (lines 88–99, 153–170, 410–420).
- DR08: §2.5.1 (lines 633–663), Appendix F.2 (lines 4196–4204).
- Hin18: Definition 3.1 with both clauses, Proposition 3.2, (3.19) with `(1 + λ_b)²Q_e²` in `μ̃_b`, the potential and the charge integral (lines 1238–1255, 1406–1436).
- HV18: (3.1), (3.12)–(3.13), §3.2 (lines 1210, 1318, 1345–1362, 1499–1503).
- CK26: (2.10), equal to `g_*` at `e = Λ = 0` because `β_* = aα_* − ρ²dφ_*` and `Δ − a² sin²θ = ρ² − 2Mr` (lines 288–293); Definitions 3.9–3.10 (lines 747–752).
- Hin26: Theorem 3.4 and the paragraph after it (lines 353–369).
- RSR23: Definition 1.1 and the paragraph after it (lines 118–131).
- Sbi16: the data, Definitions 2.1–2.2, Theorem 2.8 (lines 413–427, 473).
- Sbi26: Definition 1.1, §2.1.2 (lines 122–127, 189–199).
- Luk12: §2.3, (10)–(11), in the gauge of his metric form (lines 172, 255–262). Luk18: Theorem 1 (lines 165–173).
- Vis07: (3), (32)–(34) (lines 170–176, 333–351), see Source issues. SRVdM26: (1.4) (line 67).

Every sampled locator resolves and supports what it is cited for.

**Adversarial table** (values computed this round).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions | de Sitter; `−D dt² + D⁻¹dr² + r²γ`; `v = 4u̲`; `Λ = −3`, `a = ½` | `G = (n − n(n+1)/2)g = −(n(n−1)/2)g`, `Λ = 3` for `n = 3`; `g^{tt}g^{rr} = −1`, `⋆(dt ∧ dr) = −r² vol`, charge `e`; `−Ω² du dv = −2Ω²(du ⊗ du̲ + du̲ ⊗ du)`; `Ξ = ¾`, `Ξ²e² = 9/16` | ok | C01 (signature list) |
| 1.1 trace form, divergence, Checks | general `n`; scaling `c`; `V = s²` | `tr T = −((n−1)/2)|dφ|² − (n+1)V`, `tr G = −((n−1)/2)R`, `Ric = κ(dφ⊗dφ + 2V/(n−1) g)`; `T_(V_c)(cφ) = c²T_V(φ)`, `V_c′(cφ) = cV′(φ)`; `T(ν, ν) = π² + ½(−π² + |dΨ|²) + V`; `V′(1) = 2` | ok | none |
| 1.2 trace form, spherical field | `N = 4`; `ℝ^{1,2}`, `F = dt ∧ dx` | `R = κ|dφ|² + 4κV + 4Λ`; `vol = (Ω²r²/2)du∧dv∧vol_(S²)`, `⋆(du∧dv) = −(2r²/Ω²)vol_(S²)`, `⋆vol_(S²) = (Ω²/(2r²))du∧dv`; `F² = 2(p² − e²)/r⁴`, `T_uv = Ω²(e² + p²)/(4r⁴)`, `T_AB = ((e² + p²)/(2r²))γ`, trace `0`; `F² = −2`, trace `−½`; `T_0j = E_iF_ji = (E × B)_j` | ok | none |
| 2.1 definition, isotropy, Checks | Minkowski; Schwarzschild; de Sitter patch; RN; `ℝP²` orbits | closed 1-dimensional `H` with `SO(3)/H` a sphere is `SO(2)` (`O(2)` gives `ℝP²`); fixed set of `H` is a double cover of `Q`; `m = 0`; `M`; `r³/2`, `ϖ_Λ = 0`; `M − e²/2r`, `ϖ = M` at `κ = 2`; area `2π|x|²`, `r = |x|/√2`, `m = r/4` | ok | none |
| 2.2 gauge, (R1)–(R5), mass equations | general; Schwarzschild; Raychaudhuri | `Ω̃² = Ω²/(f′h′)`; AB equation gives (R3), uv equation with (R3) gives (R4) (the `Λ + κV` terms cancel); `□φ = −(4/(rΩ²))(∂_u∂_v(rφ) − φ∂_u∂_v r)`; `∂_vϖ_Λ = −κr²Ω⁻²∂_u r(∂_vφ)² + (κ/2)Vr²∂_v r`; `∂_u∂_v r = −DM/(2r²)`, `∂_u∂_v log D = −(D/4)D″ = DM/r³`; `L(θ) + θ²/2 = (2/r)Ω⁻²∂_v(Ω⁻²∂_v r)` | ok; equals Kom13 (18), (21), Daf05 (2) | none |
| 3.1 determinant, axis, time orientation, charge, `M = 0` | general | `α ∧ β = −ρ² dt ∧ dφ`, `det = −ρ⁴sin²θ/Ξ⁴`; axis limit `((r² + a²)/Ξ)(dθ² + θ²dφ²)`, with `1/ρ²` a cone of angle `2πΞ`; `α(V) = ρ²`, `β(V) = 0`; `F₀₁ = −Ξe(r² − a²cos²θ)/ρ⁴`, `∫₋₁¹ (r² − a²x²)(r² + a²)/(r² + a²x²)² dx = 2`, charge `e`; at `M = e = Λ = 0`: `dt²` coefficient `−1`, `dt dφ` coefficient `0`, `dφ²` coefficient `(r² + a²)sin²θ` | ok; equals Hin18 (3.19) after `g ↦ −g` | none |
| 3.2 Kerr-star | general; extremal RN; de Sitter | `α = α_* − (Ξρ²/Δ_r)dr`, `β = β_*`, `dr²` terms cancel; `g_*(X, X) = −(ρ²/Ξ²)(2Δ_r² + Δ_r + 2)`, discriminant `1 − 16 < 0`; `g_*(X, −∂_r) = −ρ²/Ξ`; `g_*(X, V) = −(ρ²/Ξ²)(Δ_r² + Δ_r + 1)`; `A − A_* = (Ξer/Δ_r)dr`; `Δ_r = (r − 1)²` | ok; equals CK26 (2.10) | none |
| 3.3 Kerr–Schild | general; `r = a = 1`, `θ = π/2` | `y dx − x dy = a sin²θ dr − (r² + a²)sin²θ dφ` and `x dx + y dy = r sin²θ dr + (r² + a²)sinθ cosθ dθ` for `(r + ia)`, so `Ψ*ℓ = dt̄ + dr − a sin²θ dφ_* = α_*`; `|ℓ_spatial|² = (x² + y²)/(r² + a²) + z²/r² = 1`; `2Mr³/(r⁴ + a²z²) = 2Mr/ρ²`; for `(r − ia)` with `+a`: `dr` coefficient `1 − 2a²sin²θ/(r² + a²) = 0`, `ℓ = dv − dr − dφ` | ok | none |
| 3.3 rotated family (repaired) | `â = e₁`; `R₁`, `R₂ = R₁T`; `R₁⁻¹`, `TR₁⁻¹`; `a⃗ = ae₃`, `a < 0` | `R₁e₃ = R₂e₃ = e₁` but `R₁⁻¹e₃ = −e₁`, `R₂⁻¹e₃ = e₂`; `R₁⁻¹e₁ = TR₁⁻¹e₁ = e₃`, both pull `cos θ` back to `ω₁`; `R⁻¹(e₃ × Rω) = â × ω`; half turn about `e₁`: `(θ, φ) ↦ (π − θ, −φ)`, `α ↦ dt − a sin²θ dφ` with `a = −|a|`; `g_tφ = −2Mar sin²θ/ρ² < 0` for `a > 0` | ok | none |
| 3.4 tortoise | Schwarzschild, RN, extremal, de Sitter, negative mass | `−D du dv = −D dt² + D⁻¹dr²`; `g(∂_u, ∂_v) = −D/2 > 0` for `D < 0`; `A = r₊²/(r₊ − r₋)`, `B = −r₋²/(r₊ − r₋)`; `r²/(r − M)² = 1 + 2M/(r − M) + M²/(r − M)²`; `r/(r + 2|M|)`, limit `−2|M| log 2|M|`; `−4D dv² + 4dv dr` | ok; equals AKU26 (2.26), DR08 (123) up to constants | none |
| 3.5 | second clause of Definition 3.1; modes; `Λ = 1/10, 1/9` | `(r⁻²D)′ = −2r⁻⁵(r² − 3Mr + 2e²)`, `+` at `r₊`, `−` at `r_c`, so exactly one simple zero; `V = D(ℓ(ℓ+1)/r² + D′/r + m₀²)`, `D′/r = (2Mr − 2e²)/r⁴`; `2.56³ − 76.8 + 60 ≈ −0.02`, `3.73³ − 111.9 + 60 ≈ −0.005`; `(r − 3)²(r + 6) = r³ − 27r + 54` | ok; equals SRVdM26 (1.4) | none |
| 4.2 rigidity, Checks | Minkowski, slab, punctured Minkowski, half-slab, double cone | two extensions agree to first order on `ι(Σ)`; `Ψ ∘ Φ = id`; the curve `s ↦ (1 + s, 0)` never meets `{t = 0}`; a rotation moves `ι(x)` to `(0, Rx)` | ok | none |
| 4.3 | spherical reduction; Minkowski data; violated data | `(2/(Ω²r))(∂²r − 2∂ log Ω ∂r) = −κΩ⁻²(∂φ)²`; `g(∂_u, ∂_u̲) = 4(−Ω²/2) = −2Ω²`; `r(u, 2) = (2 − u)/2 > 0` iff `u < 2`; data on `[0, u₁ + 2)` and `[0, (v₁ − 2)/4)`; `∂_v²r = 2` | ok; equals Luk12 (10)–(11) at `Ω = 1` | N02 |
| 5.1 conformal law and Checks | general `N`; `N = 2`; `ρ²g`; de Sitter | `−2(N−1) − (N−2)(N−1) = −N(N−1)`; `R_g = 2NΛ/(N − 2)`; `g̃^{ρρ} = ρ²`, `□̃ρ = 2ρ`, `R̃ = −2 + 2 = 0`, `12ρ² − 12ρ² = 0`; `−sin²T = −1 = −12/12`; `2cos²T + 2sin²T = 2`; `ũ = (T − R)/2` | ok | none |
| 5.2 Schwarzschild, Minkowski minus `J⁺(0)`, rescaling | `r₀ = 4M`; `u₀ < 0` | `g(L̲, L̲) = −4D + 4D = 0`, `g(L, L̲) = −2`; `Du̇ + ṙ = D₀` and null give `ṙ = −D(r₀)`; lengths `r₀²/(r₀ − 2M) = 8M` and `r₀ = 4M`; `σ = |u₀|/2` with `r = r₀ − |u₀|/2 > 0`; `g(fL, L̲/f) = −2` | ok | none |
| 5.2 uniqueness of `L̲`, Spheres matter | `c = (1, 0)`; `f` not constant | `¼L + L̲₀ + e₁` is null, transversal, `g(L, ·) = −2`, not normal; `c^A = 2(r − r₁)∇^A f/(f²r²) ≠ 0` | ok | none |
| 5.3 inclusion and Kruskal | Schwarzschild; Minkowski minus `J⁺(0)` | `U_KV_K = −(r/2M − 1)e^{r/2M} < 1`; `U = (−π/2, 0)`; order-convex since `UV ≤ U_qV_q < 1` for `U > 0`; `Q = {ũ < 0, ũ ≤ ṽ}`, every point in form (d) | ok | none |
| 5.3 Check "(ii) is needed" (new) | `Q = ((0, ½) × (0, 2)) ∪ ((0, 1) × (0, 1))` | `r` smooth (the two formulas agree where `χ = 0`); `U = (½, 1)`, `v* ≡ 1`; `(¼, 1) ≤ (¾, 1)`; future of `(¼, 1)` in `[¼, ½) × [1, 2)`, `sup r = 1`; (i): `v_q < 1` puts both points in the square, `v_q ≥ 1` forces `u_q < ½` | ok | none |
| 5.3 Check "(i) is needed" (new) | `Q = (0, 1)² ∖ ({½} × [¼, 1))` | slice `u = ½` is `(0, ¼)` with `r ≡ 1`, so `U = (½, 1)`; every point is below some `(u′, 1)`; a monotone curve from `(¼, ¼)` meets `u = ½` at `v ≥ ¼`, in the slit; `sup r = 1` | ok | none |
| 5.3 Reissner–Nordström, products | ingoing form | `g(∂_v + D∂_r, ·) = dr`; `g(∂_v, −∂_r) = −1`, so `dr(X) ≤ 0` at `D = 0` | ok | none |
| 5.4 | Penrose factor; spherical wave; `n = 3` | `Ω_P = 2/((1 + u²)(1 + v²))^(1/2) ∼ r⁻¹(1 + q₀²)^(−1/2)`; Friedlander field `= (1 + q₀²)^(−(n−1)/4)ũ`; `rφ → F(u)`, `ψ(0) = 1`; `2^(−1) = ½` | ok; agrees with WaveEquationsOnLorentzianManifolds §11.3 | none |
| 6.2 | `r = 1 + u(v₀ − v)^(1/2)`; `1 + |u|^α` | `Γ^u_AB = 2r∂_v r γ_AB`, `∫(v₀ − v)⁻¹ = ∞`; `Γ^v_xx = ½∂_u(1 + |u|^α)`, `2α − 2 > −1` iff `α > ½` | ok | none |

**Downstream use.**

- Downstream use: Theorem I(i) of Angelopoulos–Kehle–Unger (from the README's list of consumers), 6 clauses: the Einstein–Maxwell–scalar system → 1.2; characteristic data and `Q_max` → 4.3 (existence stated as outside the roadmap); null infinity of the chart → 5.1; its completeness → 5.2, E-completeness; the causal past of that null infinity → 5.3 form (d); event horizon → 5.3, boundary of the escape region.
- Downstream use: "contains a naked singularity", Definition 1.1 of Rodnianski–Shlapentokh-Rothman, 5 clauses: asymptotically flat null hypersurface → 5.2; transversal field with `g(L, L̲) = −2` → 5.2; bounded affine lengths → 5.2; maximal globally hyperbolic development → 4.2; complete data → 4.1, 6.1(b).
- Downstream use: the Kerr–de Sitter family parametrised by mass and an angular-momentum vector, Hintz–Vasy (3.1), 3 clauses: the metric with parameter `|a⃗|` → 3.1; horizon-regular coordinates → 3.2; the rotation that puts the axis at `a⃗/|a⃗|` with the sense of `a⃗` → 3.3, now with axis `R⁻¹e₃ = a⃗/|a⃗|`.

**Headline statements.** The three statements of the Summary are made in the layers with the same hypotheses (3.1 and 3.2; 2.2 and 3.5; the Checks of 5.2) and were recomputed (table). A design has no Lean file, so the padding probe and the statability check do not apply.

**Plan.** The plan has 6 layers, 18 targets and 98 tests; its target 3.3, its tests for 3.3 and 5.3 and its locator for 5.2 agree with the repaired README.

**Copyright and arrangement.**

Source independence: 15 passages compared with 13 sources (RSR23 Definition 1.1, CK26 Definitions 3.9–3.10, Daf05 §3 and §5.4, Kom13 Theorem 1.1 part III and §2.2, DR08 §2.5.1, Sbi16 Definitions 2.1–2.2, Sbi26 §2.1.2, Luk18 Theorem 1, Luk12 §2.3, Hin18 Definition 3.1, HV18 §3.2, Hin26 after Theorem 3.4, AKU26 §2.1.1, Vis07 (32)–(34)), none shared beyond formulas and standard terms of at most five words; largest share AKU26 and Kom13, 6 each of about 44 locators in the layers; contents compared with AKU26 (introduction, preliminaries in spherical symmetry, then the stability proof) and Kom13 (introduction, preliminaries, boundary characterisation, extension principle): independent, no layer corresponds to a section of either.

Research link: the README's list of consumers and the texts read: the vocabulary in which Angelopoulos–Kehle–Unger (2026), Chen–Klainerman (2026), Hintz (2018, 2026), Hintz–Vasy (2018), Rodnianski–Shlapentokh-Rothman (2023), An (2025), Luk (2018), Sbierski (2026) and Kommemi (2013) state their theorems on stability, horizons, censorship and weak null singularities.

## Not verifiable

- Elaboration: not available (this lane does not elaborate), and a design has no Lean file.
- AKU26, Hin26, Sbi26 and SRVdM26 are texts recognised by OCR. Numbers and statements were readable; several displays were not. In particular the sign in front of AKU26 (2.3) is not legible (line 738), so the sentence of the 1.2 Check that their `e` is the `e` here rests on (2.4) with the stated orientation, and the signature of Hin26 named in the Conventions could not be read from (3.1) (line 173).
- The sources cited only in the plan and the manifest (DL25, ACR25, CD03, CCH12) were not opened.
- The 2026 journal volumes given for AKU26, CK26, Hin26, SRVdM26 and Sbi26 in the References could not be confirmed from the arXiv texts held.

## Source issues

- **Misprint** in Vis07 at (32)–(34), §4, printed pages 10–11: the source says the coordinate change with `(r − ia)` takes Kerr's first form (3) to the Kerr–Schild form with the term `+a(y dx − x dy)`; it should be `−a(y dx − x dy)` with `(r − ia)`, or `(r + ia)` with the printed term; affects a stated result.

## For the human reviewers

- Scope: the README says the roadmap proves no existence, stability or censorship theorem (Summary); it is a dictionary of definitions with computed examples. Its sources are refereed articles, one lecture-notes volume (DR08) and one book chapter (Vis07).
- Licence: none open; all twenty manifest entries are arXiv copies recorded as certified. The journal data printed for five 2026 articles (References) was not confirmed.
- Not tested: AKU26, one of the two sources with the largest share of locators, was read through OCR; the wording comparison against it is coarse.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f34cbca0f5d06970d96709da8975c6b1b3737e75", "job": "REV-DESIGN-EinsteinEvolutionAndBlackHolesDictionary~3", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
