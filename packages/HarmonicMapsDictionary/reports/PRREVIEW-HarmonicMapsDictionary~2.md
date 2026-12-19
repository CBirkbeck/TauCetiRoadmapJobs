# Review of HarmonicMapsDictionary (pull request #7289 at 3d59ffe)
**Verdict:** accepted

**Summary.** Accepted: no finding. The previous review's one finding (the equivalence of harmonic and equivariant-minimizing maps into trees, stated without a closed quotient) and its three small corrections are all repaired at this head, and the whole roadmap was recomputed again: every sampled locator, every Check, the six Lean headlines and every supplier citation hold. There is one small correction (the comparison of 7.2 with Taubes–Wu's definition rests on theorems it does not name) and one format note, neither blocking. Nothing is left for a human to decide.

## C01 — The comparison of 7.2 with Taubes–Wu's definition rests on "regularity theorems that are cited", but none is named

In 7.2 (line 1097) the text says that TW20's triple (Z, I, v) "is the same notion up to regularity theorems that are cited (TW20 p. 1)". TW20 p. 1 only gives the definition (a closed Z of Hausdorff dimension at most 1, a real line bundle I, a closed and coclosed I-valued v whose norm extends Hölder-continuously by 0); it states no comparison with a definition by integral bounds, and no other sentence of the README names the theorems meant. A reader who wants to pass between the two notions cannot tell which results to look up, nor which direction each gives.

What the two directions need: from Definition 3.1 of HWZ26 to TW20's triple, that Z has Hausdorff dimension at most 1 and that |v| is Hölder continuous; HWZ26 Theorem 3.3 (p. 7) gives the first for connected M of dimension n ≤ 4 (Z is (n − 2)-rectifiable), and the second is Taubes's. From TW20's triple to Definition 3.1, condition (iii) is the elementary computation the README already gives, and the local L² bound on ∇v in (ii) is the part that needs a theorem. Suggested repair: name HWZ26 Theorem 3.3 for the dimension of Z, and say which of the remaining two facts (Hölder continuity of |v|; ∇v locally in L²) is taken from where, or say that they are not located here.

## N01 — JL22 is listed by its arXiv identifier only, though it is published

The References give JL22 as arXiv:2210.14963v1 alone; the article appeared in Calc. Var. Partial Differential Equations 62 (2023). The note that opens the References already says that numbers are those of the arXiv version, so only the venue is missing. Wen16, TW20 and DDW98 are listed the same way and may deserve the same look.

## Verified sound

Repair of the previous review, item by item:

- R01 (2.3, equivalence needs a closed quotient): repaired. Line 453 now reads "over a closed quotient M (a closed 3-manifold there, §5.3), an equivariant map into a complete ℝ-tree is harmonic iff it is an equivariant energy minimizer", with "Neither direction … holds in general when M is not compact (Checks)", and the last Check of 2.3 gives both counterexamples. HWZ26 line 1064 (§5.4, p. 22) states the equivalence under §5.3's closed oriented 3-manifold (HWZ26 line 961). Both counterexamples recomputed (rows below).
- C01 (page numbers of arXiv versions): repaired by the paragraph that opens the References (lines 1457–1459).
- C02 (description's supplier list): repaired; the description now names Poincare3D and SingularRicciFlows and says CATZeroSpacesPartII and MinimalSurfacesInThreeManifolds are named for shared statements.
- C03 (tangency cited from a compact-source section): repaired; the Conventions (lines 85–89), the *Needs:* lines of 2.2, 3.2 and 4.1 and the Dependencies of Layers 2 and 4 cite SobolevMapsBetweenManifolds §10.4, whose text states the local comparison "for every source" with chart expressions `dι_u ∘ Du`; §10.1 is kept for the closed surfaces of 6.2.

| statement | instances tried | values computed (README side / check side) | result |
|---|---|---|---|
| 1.1 energy | id of S²; (2x, y) on unit square; g ↦ λ²g | e = 1, E = 4π; \|A\|² = 5 vs ‖A‖² = 4, E = 5/2; λ⁻²·λ^m = λ^(m−2) | holds |
| 1.2 KS density and c_n | n = 1, 2, 3; id ℝⁿ; Heaviside; real-valued route | c = ½, 1/π, 3/(4π); c_n ω_(n−1) = n = \|du\|²; 2ε·1/(2ε²) = 1/ε → ∞; Cauchy–Schwarz constant (ω/n), limit −(ω/n)∫f div Y | holds |
| 1.3 equivariant energy | flat torus; PW26 leaf-space projection | ½·2·1 = 1 both ways; p = 2 Im w, density 4, ½·4·‖Φ‖ = 2‖Φ‖ = PW26 (3.4) | holds |
| 2.1 tension | id Sⁿ; x² on ℝ; circle in closed disc; λ\|dz\|² | −nx + nx = 0; τ = 2, Wen16 −2, Δ⁺ −2; τ = −u but ∂_t u tangent; D_z̄ u_z = (λ/4)τ | holds |
| 2.2 harmonic maps | x/\|x\| on B³; sphere weak equation | ∫2/r² = 8π, Δ(x/r) = −2x/r³ = −\|du\|²u; δ(P_yφ) = −⟨φ,X⟩y − ⟨φ,y⟩X; sign: Δu = tr II(du,du) | holds |
| 2.3 harmonic into Hadamard spaces and trees | interval; arc > π on sphere; ι ∘ f; id ℝ with trivial Γ; cylinder ℝ²/ℤ | ∫\|u′\|² ≥ d²/(t−s); complementary arc shorter; projection 1-Lipschitz; E_ρ(id) = ∞ > 0 = E_ρ(const); ∫₀¹\|∂ₓũ\|² ≥ 1 so E_ρ ≡ ∞, Δ(x + sin y) = −sin y | holds |
| 2.4 four-point ⇒ CAT(0) | algebra for a ≥ b; ℝ with 0, 2, 3; unit square; {0, 1} | (a − c/2)² ≤ (a²+b²)/2 − c²/4 ⟺ (a − c)² ≤ b²; 4 ≤ 4; 2√2 > 2; not geodesic | holds |
| 3.1 Hopf differential | (ax, by); z + ½z̄; λ = i | ¼(a² − b²); f_z = 1, f_z̄ = ½, Φ = ½ = ¼(9/4 − 1/4); Φ(Jv) = −Φ(v) | holds |
| 3.2 area | Gram identity; (2x, y); SS26 (6) | e² − 4\|φ\|² = ab − c²; √(25/4 − 9/4) = 2; 2√(e²/4 − \|φ\|²) = J | holds |
| 3.3 area-minimizing, E_ρ(S) | T² ⊂ T³; trivial ρ, N = ℝ | projection 1-Lipschitz, degree 1, area ≥ area T²; E_ρ = 0 | holds |
| 3.4 minimal maps | (z², z³); boundary example; two discs | \|z\|²(4 + 9\|z\|²), k = 1; Re s ≥ ½, Re s^(1/2) ≥ \|s\|^(1/2)/√2, zeros 1 − (nπ)⁻⁴ → 1; df = 0 on an open set | holds |
| 4.1 second variation | S^k; equator; flat circle; intrinsic vs extrinsic | ⟨tr II(du,du), II(v,v)⟩ = \|du\|²\|v\|²; Q(e₃) = −2π; ∫\|dw\|²; \|dv\|² − \|∇v\|² = Σ⟨du e_i, v⟩² both sides | holds |
| 4.2 energy index | id S²; constants | Q = ∫(\|dα\|² + \|δα\|² − 2\|α\|²) ≥ 0, kernel dim 3 + 3 = 6; ∫\|dv\|² ≥ 0 | holds |
| 4.3 stationary (touched by 4.1's needs) | x/\|x\|; interval | S = x̂x̂ᵀ/r², ∂_j(x_i x_j/r⁴) = (1 + 3 − 4)x_i/r⁴ = 0, flux ε⁻²∫x̂ = 0; ∫\|u′\|²X′ = 0 | holds |
| 5.1 free boundary | interval of length L; constant; disc | antipodal ends, λ = 2/L, E = 2/L = ½·2·(2/L); ∂_ν u = 0 but u⁻¹(S^k) = M; ∂_ν x = x | holds |
| 5.2 spectral index | id Sⁿ; unit disc; g_u = ½\|du\|²g | −n, 0 (n+1 times), n+2: index 1; 0, 1, 1, 2, 2: one below 1; negative directions of Δ⁺ − \|du\|² ⟺ Rayleigh quotient of g_u below 2 | holds |
| 6.1 classical solutions | Q = 2 arctan r^k | rQ_r = k sin Q; 2πk∫₀^π sin Q dQ = 4πk | holds |
| 6.2 Struwe class | Q; L² continuity | \|∇²Ψ\|² ~ r^(−2k−4), integrable on ℝ²; ‖u(t) − u(s)‖ ≤ \|t − s\|^(1/2)(∫‖∂_t u‖²)^(1/2) | holds |
| 7.1 two-valued sections | ±√z | \|v\| = \|z\|^(1/2), holonomy −1 | holds |
| 7.2 ℤ/2 harmonic 1-forms (C01) | Re z^(3/2) on ℂ × ℝ; Hölder case; Klein bottle | (9/4)r·(4/3)πr³ = 3πr⁴, ε = 1; ∫ ≤ C r^(3+2α); glide sends dy to −dy | holds |
| 7.3 regular points | tripod | rays π/3, π, 5π/3; \|w − 1\|² = 1.11696 − 0.23394 = 0.883 < 0.9025; (2/3)(0.2000)(0.2588) = 0.0345; \|∇u\|² = \|z\| | holds |
| headline: criticality ⇔ τ = 0 | dim M = 0; K compact not a domain | empty sum, both sides true; ∂_tΦ and its derivative vanish off K, so ∫_K = ∫_M and the divergence theorem applies | holds |
| headline: sphere tension | id Sⁿ; k = 0 | Δx_i = −n x_i, 2e = n, sum 0; zero tangent space, both sides 0 | holds |
| headline: KS normalisation | linear map; n = 0 | `toSphere` mass n·vol(Bⁿ), so e_ε = \|A\|² = 2e; empty sphere, both sides 0 | holds |
| headline: area = energy ⇒ Φ = 0 | (2x, y) on ℂ; on unit square | both ∞ and Φ = ¾, excluded by finiteness; 5/2 ≠ 2 | holds |
| headline: free boundary | interval; ∂M = ∅ | λ = 2/L > 0; harmonic on closed M is constant, vacuous by nonconstancy | holds |
| headline: regular-point factor | tripod; T = ℝ; dim M = 0 | smaller ball factors though radius 0.95 does not; V = M, f = u; V = {p} | holds |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 1.1 | SobolevMapsBetweenManifolds §4.1 | yes | yes | chart-wise `W^{1,p}_loc(M; F)` and weak differential |
| Conventions, 1.1 | SobolevMapsBetweenManifolds §4.8 | yes | yes | colocal weak differential |
| Conventions, 1.1 | SobolevMapsBetweenManifolds §5.4 | yes | yes | intrinsic local and global classes |
| Conventions, 1.1 | SobolevMapsBetweenManifolds §10.4 | yes | yes | local comparison "for every source", `D(ι ∘ u) = dι_u ∘ Du` |
| Conventions | SobolevMapsBetweenManifolds §5.1 | yes | yes | the norm ‖Df‖ |
| Conventions, 1.1 | DifferentialGeometry §12.4 | yes | yes | bold item 12.4, volume form and measure |
| 1.1 (Check) | RiemannianGeometry/Surfaces §5.1 | yes | yes | conformal invariance of the scalar energy |
| 1.2 | HopfRinow Layer 1 (Completed) | yes | yes | geodesic flow and exponential map |
| 1.2 | HopfRinow Layer 2 (Completed) | yes | yes | normal neighbourhoods, Gauss lemma |
| 1.2 | RiemannianGeometry §R4.6 | yes | yes | item 6 of R4: cut locus, inj(M) |
| 1.2 | DifferentialGeometry Layer 3 | yes | yes | flows |
| 1.2 | DifferentialGeometry §§12.3 and 12.4 | yes | yes | divergence; volume form |
| 1.2 | SobolevMapsBetweenManifolds §§2.3 and 4.1 | yes | yes | local mollification; Sobolev functions |
| 2.1 | HopfRinow Layer 1 (Completed) | yes | yes | |
| 2.1 | DifferentialGeometry §§12.3 and 12.5 | yes | yes | divergence; divergence theorem and Green |
| 2.1 | RiemannianGeometry §R5a | yes | yes | immersion geometry |
| 2.2 | RiemannianGeometry §R6 | yes | yes | ε-tube inversion, nearest-point retraction |
| 2.2 | SobolevMapsBetweenManifolds §9.2 | yes | yes | `dπ` on `ι(N)` is the orthogonal projection; Lipschitz bound |
| 2.2 | SobolevMapsBetweenManifolds §10.4 | yes | yes | as above |
| 2.3 | CATZeroSpaces §1.1 | yes | yes | midpoints with CN; matches `TauCeti.IsCATZeroSpace` |
| 2.3 | CATZeroSpaces §3.3 | yes | yes | 1-Lipschitz projection, a remark with its proof |
| 2.3 | ContinuumRandomTrees §§1.1, 1.3 and 1.4 | yes | yes | real trees; four-point condition; Λ-tree bridge |
| 2.3 | PDE §5.1 | yes | yes | smooth coefficients give `C^∞` |
| 2.4 | CATZeroSpaces §1.1 | yes | yes | CN at every midpoint; Layer 1 Examples carry the same argument as a remark |
| 3.1 | PseudoholomorphicCurveAnalysis §2.4 | yes | yes | Riemann surfaces |
| 3.1 | TeichmullerGeometry §§0.1, 0.4 and 4.5 | yes | yes | `H⁰(X, K_X^⊗2)`; markings; uniformization |
| 3.2 | SobolevMapsBetweenManifolds §10.4 | yes | yes | |
| 3.2 | DifferentialGeometry §12.4 | yes | yes | |
| 3.3 | TeichmullerGeometry §§0.4 and 1.2 | yes | yes | markings; the marked quotient |
| 3.4 | RiemannianGeometry/MinimalSurfaces §6.3b | yes | yes | m ≥ 3, `u_z = z^k ψ`, equivariant form |
| 3.4 | MinimalSurfaces §§6.3c and 6.3d | yes | yes | the roadmap RiemannianGeometry/MinimalSurfaces: second variation (6.3c), index and stability (6.3d) of branched and equivariant minimal surfaces; named as where area index and area stability stay |
| 3.4 | PseudoholomorphicCurveAnalysis §§1.2, 3.2 and 3.5 | yes | yes | products; ∂̄ regularity; similarity principle |
| 3.4 | Poincare3D §9.5 | yes | yes | branched minimal spheres when M is a surface |
| 4.1 | RiemannianGeometry §§R3, R5a and R6 | yes | yes | index form; second fundamental form; retraction |
| 4.1 | SobolevMapsBetweenManifolds §§9.2 and 10.4 | yes | yes | |
| 4.2 | RiemannianGeometry §R5c | yes | yes | Schrödinger operators, min–max, index |
| 4.3 | DifferentialGeometry Layer 3 and §12.3 | yes | yes | |
| 5.1 | DifferentialGeometry §12.5 | yes | yes | |
| 5.1 | PDE §3.2 | yes | yes | strong maximum principle; Hopf lemma with bounded coefficients and interior ball |
| 5.1, 5.2 | RiemannianGeometry §R5e | yes | yes | weights ρ > 0, σ_j(ρ) for j ≥ 0 |
| 5.2 | RiemannianGeometry §R5c | yes | yes | |
| 6.1 (Check) | SingularRicciFlows §5.1 | yes | yes | `∂_t χ = Δ_{g′,g} χ` |
| 6.2 | SobolevMapsBetweenManifolds §§4.1 and 10.1 | yes | yes | compact source, as 6.2 has |
| 7.2 | RiemannianGeometry §R4.6 | yes | yes | |
| 7.3 | ContinuumRandomTrees §§1.1 and 1.4 | yes | yes | |
| 7.3 | SobolevMapsBetweenManifolds §4.1 | yes | yes | |
| 7.3 | PDE §5.1 | yes | yes | |

- Source locators checked against the text: 53, in KS24 (§2 p. 11, (2.1)–(2.3), V(u), ind_E p. 12, Definitions 4.8 and 4.17), SS26 (§1.1, §2.2, Definitions 2.3 and 2.4, Remark 2.5, (6)–(7), §2.2.1), PW26 (§§3.1–3.3, (3.4)), HWZ26 (Definition 3.1, Example 3.2, (5), p. 3, §5.1 with (16), p. 17, Definition 5.3, Theorems 5.7, 5.8, 5.15, 5.19, Remark 5.13, §5.3, §5.4 pp. 22–23), KS24b (§§2.3, 2.4, 2.6, Theorem 2.15), JLS25 ((1.1)–(1.2), §1.1, §2.2.1, Theorem 2.7, Remark 2.8), JL22 (1.2), Wen16 (Definitions 3.9, 3.10, (3.5), (3.6)), TW20 p. 1, GS92 (§6 p. 225, Theorem 6.4), DDW98 (Theorem 3.1).
- Library declarations opened at the pins: `TauCeti.IsCATZeroSpace` (`Topology/MetricSpace/CATZero.lean`; CN at every m with both half-distances, extends `IsGeodesicSpace`), `TauCeti.sphereRoundMetric` and `TauCeti.instRiemannianBundleSphere` (`Geometry/Manifold/Riemannian/Sphere/Basic.lean`; the only `RiemannianBundle` instance on a sphere type in either library, so the sphere headline uses the round metric), `TauCeti.mapDirichletEnergyDensity`, `TauCeti.riemannianJacobian_le_mapDirichletEnergyDensity`, `TauCeti.riemannianJacobian_eq_mapDirichletEnergyDensity_iff`, `TauCeti.parametricAreaOn_le_mapDirichletEnergyOn`, `TauCeti.parametricAreaOn_eq_mapDirichletEnergyOn_of_ae` (`Geometry/Manifold/Riemannian/ParametricArea/Basic.lean`; the library has the converse of the area headline only). A search of both pinned libraries for tension fields, harmonic maps, Korevaar–Schoen energies, Hopf differentials and a four-point-to-CAT(0) statement found none.
- Cross-roadmap citations resolved on main: the 47 rows above; in open pull requests, MinimalSurfacesInThreeManifolds §§2.3–2.4, CATZeroSpacesPartII §3.4, DiffeomorphismGroupsOfThreeManifolds §5.2 and HigherTeichmullerTheoryDictionary (its SS26 citations), each as the README describes it.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 47 roadmaps, 157 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against d02102314ffe`. No change outside the folder. `metadata.toml`: `topic = "math.DG"`, `core = true`, right for geometry.
- Elaboration: `lake env lean` on `Suggested.lean` gives six `sorry` warnings and nothing else. No `variable` block in the file: all 16 declarations carry their binders in their own signatures, and the elaborated types match the README statements (hypotheses compared one by one for the six theorems); nothing changed.
- One-tactic probe (`first | rfl | infer_instance | trivial | simp`) on a copy of the file: none of the six theorems closes.
- Downstream use: HWZ26 Theorem 5.15 (README 7.3 and Downstream consumers), 8 clauses: closed oriented 3-manifold → Conventions; universal cover with π₁-action → 1.3; complete ℝ-tree with isometric action → Conventions and 1.3; equivariant locally W^(1,2) map → 1.2 (`MemW12Loc`) and 1.3; harmonic → 2.3 (`IsEnergyMinimizing`), with the equivariant-minimizer bridge now restricted to closed quotients; continuous representative and R(u) → 7.3 (`IsRegularPoint`); ∇u two-valued on R(u) → 7.3 and 7.1; ℤ/2 harmonic 1-form, pull-back and extension by 0 → 7.2. A test example that feeds `IsEnergyMinimizing`, continuity and `IsRegularPoint` to `exists_harmonic_factor_of_isRegularPoint` and extracts the harmonic factor elaborates with no further instance.
- Downstream use: KS24 Definition 4.8 (README 5.2 (a)), 4 clauses: closed M → Conventions; harmonic u into S^k → 2.1–2.2 (`tensionField`, `TauCeti.sphereRoundMetric`); |du|² → 1.1 (`energyDensity`); negative eigenvalues of Δ⁺ − |du|² → RiemannianGeometry §R5c.
- Downstream use: SS26's E_ρ on Teichmüller space and minimal maps (README 3.3–3.4), 6 clauses: S_g → TeichmullerGeometry §0.1; point of Teichmüller space → TeichmullerGeometry §1.2; ρ into Isom N → `TauCeti.Isom` and 1.3; equivariant W^(1,2)_loc maps and E_ρ → 1.3; independence of the representative → 3.3 with 1.1; minimal map → 3.4, 3.1, 2.2.

Overlap check: read MinimalSurfacesInThreeManifolds (open), MinimalSurfaces (main), CATZeroSpacesPartII (open), CATZeroSpaces (main), RiemannianGeometry (main), Surfaces (main), SobolevMapsBetweenManifolds (main). Shared: weakly harmonic maps and the Hopf differential with MinimalSurfacesInThreeManifolds §2.3, owner HarmonicMapsDictionary (the general definitions; that roadmap states their bordered finite-energy form and is not in the merge order before this one); trees are CAT(0) with CATZeroSpacesPartII §3.4, owner of the κ = 0 midpoint form HarmonicMapsDictionary 2.4, as its plan placed it (CATZeroSpaces Layer 1 has the argument as a remark, not a target). No roadmap on main states harmonic maps, the tension field or the Korevaar–Schoen energy; SobolevMapsBetweenManifolds names harmonic maps as outside its scope.

Source independence: 60 passages compared (53 locators and 7 further passages: the definitions of 1.2, 3.4, 4.2, 5.1 (b), 6.2, 7.2 and 7.3) with 11 sources, none shared beyond what the definitions force; largest share HWZ26, 30 of 139 source mentions; contents compared with HWZ26 §§1–7: independent (only 7.2 before 7.3 matches its §3 before §5, forced by 7.3's *Needs:* on 7.2).

Research link: the headline targets are the vocabulary in which Karpukhin–Stern (2024) state eigenvalue optimisation through harmonic maps, Sagman–Smillie (2026) unstable minimal surfaces, Pan–Wolf (2026) harmonic map rays, He–Wentworth–Zhang (2026) ℤ/2 harmonic 1-forms from maps to ℝ-trees, and Jendrej–Lawrie–Schlag (2025) heat-flow bubbling; rests on the README's Downstream consumers and the sources read.

Scope: mainstream mathematics — KS24 (Invent. Math. 236, 2024), HWZ26 (Invent. Math. 245, 2026), SS26 (Ann. of Math. 204, 2026), PW26 (Acta Math. 236, 2026), JLS25 (Forum Math. Pi 13, 2025); venues verified in Crossref records; no cited author is the pull request's author.

## Not verifiable

- KS93 (Theorem 1.10, §2.2, Theorem 2.4.6) and Str85 (Theorem 4.1) are recorded as uncertified and were not read; they were checked only through HWZ26 §5.1 and Theorem 5.7 and JLS25 Theorem 2.7 and Remark 2.8, which restate them.
- KS24b's venue (Duke Math. J. 173, 2024) and the published versions of Wen16, TW20 and DDW98 were not looked up this round.

## Source issues

- **Misprint** in HWZ26 at §5.1, p. 16: the finite-energy condition takes test functions in C₀^∞(M); it should be test functions on Ω; affects nothing.
- **Misprint** in HWZ26 at §5.1, p. 17: harmonic maps are defined for maps in W^(1,2)_loc(Ω, ℝ); it should be W^(1,2)_loc(Ω, X); affects nothing.
- **Misprint** in HWZ26 at (16), p. 16: the approximate density is divided by ω_(n−1), the area of the unit sphere, which gives a smooth map the density |du|²/n; it should be divided by ω_(n−1)/n for |∇u| to be the norm of ±df as in §5.3; affects nothing.
- **Misprint** in KS24 at §2, p. 12: the display defining ind_E(u; Ω) gives a set of dimensions; it should take their maximum, as the display for ind_E(u) does; affects nothing.
- **Misprint** in KS24 at §2, p. 11: sections of the pull-back bundle are required to take values in the tangent space indexed by du(x); it should be the tangent space at u(x); affects nothing.
- **Misprint** in JLS25 at Remark 2.8, p. 11 (and §1.1, p. 2): Struwe's well-posedness result is referred to as Lemma 2.7; it should be Theorem 2.7; affects nothing.

## For the human reviewers

- none
