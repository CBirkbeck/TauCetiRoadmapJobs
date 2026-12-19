# Review of HarmonicMapsDictionary (pull request #7289 at 5d34b80)
**Verdict:** needs changes

**Summary.** One finding blocks acceptance. 2.3 attributes to HWZ26 the statement that an equivariant map into a tree is harmonic exactly when it is an equivariant energy minimizer, and places it in 1.3's setting, where the quotient may be noncompact. HWZ26 proves it only for a closed quotient, and on a line or a cylinder it fails in both directions. The rest of the mathematics held up when recomputed: the sampled locators, the Checks, all six Lean headlines and every supplier citation. There are three small corrections (page numbers taken from the arXiv versions, the description's supplier list, and a Sobolev citation stated for a compact source) and no format notes. Nothing is left for a human to decide.

## R01 (P2) — The equivalence of harmonic and equivariant-minimizing maps into trees that 2.3 attributes to HWZ26 needs a closed quotient, and fails without one

The third bullet of 2.3 (line 448) defines equivariant energy minimizers "for the setting of 1.3", where M is any connected Riemannian manifold. The sentence after the bullets (line 451) then says "HWZ26 pp. 22–23 records that for trees an equivariant map is harmonic iff it is an equivariant energy minimizer". Read in that generality the equivalence is false, and it is exactly the bridge that the HWZ26 consumers named under Downstream consumers will use. HWZ26 states it in §5.4 (p. 22) under the standing assumption of §5.3 that M is a closed 3-manifold.

Both directions fail on noncompact quotients:

- **Harmonic does not imply minimizer.** Take M = M̃ = ℝ with Γ and ρ trivial and X = ℝ. The identity is harmonic in 2.3's sense, since affine functions minimize under compactly supported perturbations. But E_ρ(id) = ∞, while a constant map has E_ρ = 0.
- **Minimizer does not imply harmonic.** Take M̃ = ℝ², Γ = ℤ acting by (x, y) ↦ (x + n, y), X = ℝ and ρ(n) the translation by n. Every equivariant map has ∫₀¹ ∂ₓũ dx = 1 on almost every horizontal line, so ∫₀¹ |∂ₓũ|² dx ≥ 1 there and E_ρ = ∞. So every equivariant map is an equivariant energy minimizer, including the non-harmonic x + sin y.

The last Check of 2.2 already restricts its own equivariant statement to a closed quotient. The smallest repair is to write "over a closed quotient M (HWZ26 §5.3)" in the sentence at line 451. Either restrict the third bullet to a closed M as well, or add the line example as a Check showing why the restriction is needed.

## C01 — Page numbers are those of the arXiv versions, but the References list the journal versions first

For example, the README cites KS24b "§2.4, p. 16" and "Theorem 2.15, p. 16". These pages exist in arXiv:2109.11029v1, but the Duke Math. J. 173 article occupies pp. 1557–1629. The same holds for KS24, HWZ26 and PW26, whose journal pagination does not start at 1. A reader holding the journal version cannot find the cited pages, and theorem numbering can also differ between versions. One sentence in the References would fix this: "Page, theorem and equation numbers are those of the arXiv versions listed."

## C02 — The description's list of suppliers leaves out two roadmaps the README uses

The description says the roadmap "is built on SobolevMapsBetweenManifolds …, PDE, CATZeroSpaces and ContinuumRandomTrees, all on main" and that "everything else named in the README is a consumer". But:

- the *Needs:* line of 3.4 cites Poincare3D §9.5;
- the supplier contracts list both Poincare3D and SingularRicciFlows (§5.1, for the comparison Check of 6.1);
- CATZeroSpacesPartII §3.4 and MinimalSurfacesInThreeManifolds §§2.3–2.4 appear in the scope section as overlapping statements, not as consumers.

Suggested text: add "Poincare3D (branched minimal spheres in surface targets) and SingularRicciFlows (the heat flow between families of metrics)" to the list, and say that CATZeroSpacesPartII and MinimalSurfacesInThreeManifolds are named for the statements they share.

## C03 — Tangency of the weak differential is cited from a section stated for a compact source

The Sobolev-maps convention (lines 86–87) cites SobolevMapsBetweenManifolds §10.1 for "du(x) is tangent to N almost everywhere", for W^(1,2)_loc on any M. The *Needs:* lines of 2.2, 3.2 and 4.1 (lines 410, 594, 760) cite §10.1 the same way. SobolevMapsBetweenManifolds Layer 10 assumes throughout that the source is compact and boundaryless. Its §10.4, which these lines already cite, states a local comparison "for every source": the chart expressions of the derivative of ι ∘ u are dι_u ∘ Du, and that is the tangency. Cite §10.4 for tangency on a general source, keeping §10.1 for compact M.

## Verified sound

| statement | instances tried | values computed (README side / check side) | result |
|---|---|---|---|
| 1.1 energy | id of unit S²; (2x, y) on unit square; φ = x on unit square | e = 1, E = 4π; e = 5/2 vs operator-norm ½·4 = 2; E = ½ vs `dirichletEnergy` = 1 | holds |
| 1.2 KS density, c_n | linear A; n = 1; Heaviside; L-Lipschitz | c_n·(ω/n)\|A\|² = \|A\|²; c₁ = ½ = 1/ω₀; ∫φe_ε ≈ φ(0)/ε → ∞; e_ε ≤ nL², equality for id ℝⁿ | holds |
| 1.3 equivariant energy | flat torus; PW26 tree projection; deck convention | E_ρ = ½·2·1 = 1 both ways; density 4, E_ρ = 2‖Φ‖ = PW26 (3.4); Tau Ceti lemma sends loopDeck g to op g⁻¹ | holds |
| 2.2 harmonic maps | x/\|x\| on B³; id Sⁿ; sphere weak equation | ∫2/r² = 8π; Δ(x/r) = −2x/r³ = −\|du\|²u; τ = −nx + nx = 0; δP_yφ = −⟨φ,X⟩y − ⟨φ,y⟩X | holds |
| 2.4 four-point ⇒ CAT(0) | a ≥ b algebra; ℝ with x=0, y=2, z=3; unit square; {0,1} | (a − c/2)² ≤ (a²+b²)/2 − c²/4 ⟺ (a−c)² ≤ b²; 4 ≤ 4; 2√2 > 2; not geodesic | holds |
| 3.1 Hopf differential | (ax, by); z + ½z̄; λ = i | ¼(a² − b²); f_z = 1, f_z̄ = ½, Φ = ½; Φ(Jv) = −Φ(v) | holds |
| 3.2 area | (2x, y); Gram identity; SS26 (6) | e = 5/2, φ = 3/4, J = √(25/4 − 9/4) = 2; e² − 4\|φ\|² = ab − c²; ⟨∂h,∂̄h⟩ = (e/2)dz dz̄ | holds |
| 3.3 area-minimizing, E_ρ(S) | T² ⊂ T³; trivial ρ, N = ℝ | projection gives degree 1, area ≥ area T²; E_ρ = 0 by constants | holds |
| 3.4 branched immersions | (z², z³); boundary example; disjoint discs | \|z\|²(4 + 9\|z\|²), k = 1; Re s ≥ ½, zeros 1 − (nπ)⁻⁴ → 1; df = 0 on an open set | holds |
| 4.1 second variation | S^k; equator of S²; flat circle | Q = ∫\|dv\|² − \|du\|²\|v\|²; Q(e₃) = −2π; Q = ∫\|dw\|² ≥ 0; intrinsic = extrinsic on S^k | holds |
| 5.1 free boundary | interval of length L; constant map; disc | affine antipodal, λ = 2/L, E = 2/L both sides; ∂_νu = 0 but u⁻¹(S^k) ≠ ∂M; ∂_νx = x | holds |
| 5.2 spectral index | id Sⁿ; unit disc; σ₀ omitted | L eigenvalues −n, 0 (n+1), n+2, so ind_S = 1; Steklov 0,1,1,2,2, so 1; omitting σ₀ gives 0 | holds |
| 6.2 Struwe class | Q = 2 arctan r^k | rQ_r = k sin Q; energy 2πk∫sin Q dQ = 4πk; \|∇²Ψ\| ~ r^(−k−2) ∈ L² | holds |
| 7.2 ℤ/2 forms | Re z^(3/2) on ℂ×ℝ; Klein bottle | ∫_{B_r}\|v\|² ≤ 3πr⁴ (ε = 1), \|∇v\|² ~ \|z\|⁻¹; glide pulls dy to −dy | holds |
| 7.3 regular points | tripod | rays arg z = π/3, π, 5π/3; \|w−1\|² = 0.883 < 0.9025, vertex distance (2/3)(0.200)(0.259) = 0.035; \|∇u\|² = \|z\| | holds |
| headline: criticality ⇔ τ = 0 | circle in closed disc; dim M = 0 | τ = −u ≠ 0 but critical, excluded by `J.Boundaryless`; empty sum, both sides true | holds |
| headline: sphere tension | id Sⁿ; x² on ℝ | Δx_i = −nx_i, 2e = n, RHS 0 = τ; τ = 2, Wen16 −2, Δ⁺ −2 | holds |
| headline: KS normalisation | linear map; n = 0 | e_ε = \|A\|² = 2e exactly; empty unit sphere, both sides 0 | holds |
| headline: area = energy ⇒ Φ = 0 | (2x, y) on ℂ; unit square | Area = E = ∞, Φ = 3/4, excluded by hE; E = 5/2 ≠ 2 = Area | holds |
| headline: free boundary | interval; empty boundary | λ = 2/L > 0; harmonic on closed M ⇒ constant, so vacuous by hnc | holds |
| headline: regular-point factor | tripod; T = ℝ | ball of radius 0.95 at 1 spans 3 prongs but a smaller ball factors; V = M, f = u | holds |
| 2.3 equivalence (R01) | ℝ, trivial Γ; cylinder ℝ²/ℤ | harmonic id has E_ρ = ∞ > 0; every equivariant map has E_ρ = ∞, so all minimize | fails, R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | SobolevMapsBetweenManifolds §4.1 | yes | yes | vector-valued W^(1,p)_loc |
| 1.1 | SobolevMapsBetweenManifolds §4.8 | yes | yes | colocal weak differential |
| 1.1 | SobolevMapsBetweenManifolds §5.4 | yes | yes | intrinsic classes |
| 1.1 | SobolevMapsBetweenManifolds §10.4 | yes | yes | local comparison, any source |
| 1.1 | DifferentialGeometry §12.4 | yes | yes | Riemannian measure (bold item) |
| 1.2 | HopfRinow Layer 1 | yes | yes | exponential map |
| 1.2 | HopfRinow Layer 2 | yes | yes | normal neighbourhoods |
| 1.2 | RiemannianGeometry §R4.6 | yes (item 6 of R4) | yes | injectivity radius |
| 1.2 | DifferentialGeometry Layer 3 | yes | yes | flows |
| 1.2 | DifferentialGeometry §12.3 | yes | yes | divergence |
| 1.2 | DifferentialGeometry §12.4 | yes | yes | d(ι_X dV) = (div X)dV |
| 1.2 | SobolevMapsBetweenManifolds §2.3 | yes | yes | local mollification |
| 1.2 | SobolevMapsBetweenManifolds §4.1 | yes | yes | |
| 2.1 | HopfRinow Layer 1 | yes | yes | |
| 2.1 | DifferentialGeometry §12.3 | yes | yes | |
| 2.1 | DifferentialGeometry §12.5 | yes | yes | divergence theorem |
| 2.1 | RiemannianGeometry §R5a | yes | yes | second fundamental form |
| 2.2 | RiemannianGeometry §R6 | yes | yes | nearest-point retraction |
| 2.2 | SobolevMapsBetweenManifolds §9.2 | yes | yes | dπ = P on N, Lipschitz |
| 2.2 | SobolevMapsBetweenManifolds §10.1 | yes | compact source only | C03 |
| 2.2 | SobolevMapsBetweenManifolds §10.4 | yes | yes | |
| 2.3 | CATZeroSpaces §1.1 | yes | yes | |
| 2.3 | CATZeroSpaces §3.3 | yes | yes | 1-Lipschitz is a remark with proof |
| 2.3 | ContinuumRandomTrees §1.1 | yes | yes | |
| 2.3 | ContinuumRandomTrees §1.3 | yes | yes | four-point condition |
| 2.3 | ContinuumRandomTrees §1.4 | yes | yes | Λ-tree bridge |
| 2.3 | PDE §5.1 | yes | yes | smooth coefficients ⇒ C^∞ |
| 2.4 | CATZeroSpaces §1.1 | yes | yes | CN form |
| 3.1 | PseudoholomorphicCurveAnalysis §2.4 | yes | yes | |
| 3.1 | TeichmullerGeometry §0.1 | yes | yes | identifies H⁰(X, K²) |
| 3.1 | TeichmullerGeometry §0.4 | yes | yes | markings |
| 3.1 | TeichmullerGeometry §4.5 | yes | yes | uniformization |
| 3.2 | SobolevMapsBetweenManifolds §10.1 | yes | compact source only | C03 |
| 3.2 | SobolevMapsBetweenManifolds §10.4 | yes | yes | |
| 3.2 | DifferentialGeometry §12.4 | yes | yes | |
| 3.3 | TeichmullerGeometry §0.4 | yes | yes | |
| 3.3 | TeichmullerGeometry §1.2 | yes | yes | |
| 3.4 | RiemannianGeometry/MinimalSurfaces §6.3b | yes | yes | m ≥ 3, z^kψ |
| 3.4 | MinimalSurfaces §6.3b | yes | yes | short name in the Check on m ≥ 3; same roadmap and section as the row above |
| 3.4 | MinimalSurfaces §§6.3c and 6.3d | yes (headings on main) | not used: scope remark | area index and stability left there; second variation and index of branched minimal surfaces |
| 3.4 | PseudoholomorphicCurveAnalysis §1.2 | yes | yes | |
| 3.4 | PseudoholomorphicCurveAnalysis §3.2 | yes | yes | |
| 3.4 | PseudoholomorphicCurveAnalysis §3.5 | yes | yes | similarity principle |
| 3.4 | Poincare3D §9.5 | yes | yes | surface targets |
| 4.1 | RiemannianGeometry §R3 | yes | yes | index form |
| 4.1 | RiemannianGeometry §R5a | yes | yes | |
| 4.1 | RiemannianGeometry §R6 | yes | yes | |
| 4.1 | SobolevMapsBetweenManifolds §9.2 | yes | yes | |
| 4.1 | SobolevMapsBetweenManifolds §10.1 | yes | compact source only | C03 |
| 4.2 | RiemannianGeometry §R5c | yes | yes | bundle Schrödinger operators |
| 4.3 | DifferentialGeometry Layer 3 | yes | yes | |
| 4.3 | DifferentialGeometry §12.3 | yes | yes | |
| 5.1 | DifferentialGeometry §12.5 | yes | yes | outward normal, Green |
| 5.1 | PDE §3.2 | yes | yes | Hopf lemma, bounded coefficients |
| 5.1 | RiemannianGeometry §R5e | yes | yes | |
| 5.2 | RiemannianGeometry §R5c | yes | yes | |
| 5.2 | RiemannianGeometry §R5e | yes | yes | σ_j(ρ) from j = 0 |
| 6.2 | SobolevMapsBetweenManifolds §4.1 | yes | yes | |
| 6.2 | SobolevMapsBetweenManifolds §10.1 | yes | yes | closed surface source |
| 7.2 | RiemannianGeometry §R4.6 | yes | yes | |
| 7.3 | ContinuumRandomTrees §1.1 | yes | yes | |
| 7.3 | ContinuumRandomTrees §1.4 | yes | yes | |
| 7.3 | SobolevMapsBetweenManifolds §4.1 | yes | yes | |
| 7.3 | PDE §5.1 | yes | yes | |

- Source locators checked against the text: 53, in KS24 (§2 pp. 11–12 including (2.1)–(2.3) and V(u), Definition 4.8, Definition 4.17, pp. 2–3), SS26 (§1.1, Definitions 2.3–2.4, Remark 2.5, (6)–(7), §2.2.1), Wen16 (Definitions 3.9–3.10, (3.5)–(3.6)), PW26 (§§3.1–3.3, (3.4)), HWZ26 (Definition 3.1, Example 3.2, (5), p. 3, §5.1 and (16), Definition 5.3, Theorems 5.7, 5.8, 5.15, 5.19, Remark 5.13, pp. 22–23), KS24b (§§2.3, 2.4, 2.6, Theorem 2.15), JLS25 ((1.1)–(1.2), §1.1, §2.2.1, Theorem 2.7, Remark 2.8), JL22 (1.2), TW20 p. 1, GS92 (§6 p. 225, Theorem 6.4) and DDW98 (Theorem 3.1).
- Library declarations opened at the pins: `TauCeti.Manifold.dirichletEnergy`, `TauCeti.mapDirichletEnergyDensity`, `TauCeti.parametricAreaOn` and its two inequalities, `TauCeti.Manifold.laplaceBeltrami` (Δ = div ∘ grad), `TauCeti.Manifold.expDomain`, `TauCeti.Manifold.riemannianExp`, `TauCeti.IsCATZeroSpace`, `TauCeti.LambdaMetric.IsTree.four_point`, `TauCeti.UniversalCover.loopDeckHom`, `TauCeti.UniversalCover.deckFundamentalGroupEquiv_symm_op`, `TauCeti.FlatKleinBottle`, `TauCeti.sphereRoundMetric`, `TauCeti.exists_norm_le_hasWeakLineDerivOn_of_abs_integral_lineDeriv_mul_le` and Mathlib's `CovariantDerivative.leviCivitaConnection`. The namespaces of 19 more cited names were confirmed in source. No harmonic-map, tension-field or Korevaar–Schoen object exists in either pinned library.
- Norm instance: printing `energyDensity` and `ksApproxDensity` explicitly shows that the norms on tangent spaces are the `RiemannianBundle` ones, not the model-space norm.
- Cross-roadmap citations resolved: 64 in the table above (on main), plus CATZeroSpacesPartII §3.4, MinimalSurfacesInThreeManifolds §§2.3–2.4, DiffeomorphismGroupsOfThreeManifolds §5.2 and HigherTeichmullerTheoryDictionary (open heads), each saying what the README says it does.
- Automatic checks: all passed. Dependency check: `depcheck: 50 roadmaps, 174 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against d02102314ffe`. No change outside the folder. `metadata.toml` has `topic = "math.DG"` and `core = true`, which is correct for geometry.
- Elaboration: `lake env lean` on `Suggested.lean` gives six `sorry` warnings and nothing else. `#check @name` for all 16 declarations in one copy of the file shows every needed binder in each declaration's own signature; nothing changed.
- One-tactic probe (`first | rfl | infer_instance | simp | trivial`): none of the six theorems closes.
- Downstream use: HWZ26 Theorem 5.15 (README 7.3; HWZ26 consumer), 8 clauses: closed oriented 3-manifold → Conventions and Tau Ceti `Manifold.Orientation` (via `TauCeti.SmoothForm.codifferential`); universal cover with lifted metric and π₁-action → 1.3; ℝ-tree with isometric action → Conventions (`TauCeti.LambdaMetric.IsTree`) and 1.3; locally W^(1,2) equivariant map → 1.2 (`MemW12Loc`) and 1.3; harmonic → 2.3 (`IsEnergyMinimizing`; the equivariant bridge needs R01); continuous representative and R(u) → 7.3 (`IsRegularPoint`); ∇u two-valued on R(u) → 7.3 and 7.1; ℤ/2 harmonic 1-form, pullback and extension by 0 → 7.2 and 7.1. A test example combining the Conventions' ℝ-tree encoding (`LambdaMetric ℝ T`, d = dist, `IsTree`) with `exists_harmonic_factor_of_isRegularPoint` elaborates with no extra instance.
- Downstream use: KS24 Definition 4.8 (README 5.2 (a)), 4 clauses: closed M → Conventions; harmonic u into S^k → 2.1–2.2 (`tensionField`, `TauCeti.sphereRoundMetric`); \|du\|² → 1.1 (`energyDensity`); number of negative eigenvalues of Δ⁺ − \|du\|² → RiemannianGeometry §R5c.
- Downstream use: SS26's E_ρ on Teichmüller space and minimal maps (README 3.3–3.4), 6 clauses: S_g → TeichmullerGeometry §0.1; point of Teichmüller space → TeichmullerGeometry §1.2; ρ : π₁ → Isom N → `TauCeti.Isom` and 1.3; equivariant W^(1,2)_loc maps and E_ρ → 1.3 and SobolevMapsBetweenManifolds §5.4; independence of the representative → 3.3, 1.1 and RiemannianGeometry/Surfaces §5.1; minimal map → 3.4, 3.1 and 2.2.

Overlap check: I read the scope of MinimalSurfacesInThreeManifolds (open), MinimalSurfaces (main, and the open heads #7019 and #7207, both of which keep §§6.3b–6.3d), ManifoldOptimization (open), CATZeroSpacesPartII (open), RiemannianGeometry (main) and Surfaces (main). Two objects are shared:

- Weakly harmonic maps and the Hopf differential on bordered surfaces are shared with MinimalSurfacesInThreeManifolds §2.3. HarmonicMapsDictionary is earlier in the merge order and owns them; its scope section states the relation.
- The CAT(0) property of real trees is shared with CATZeroSpacesPartII §3.4, which proves CAT(κ) for every κ. HarmonicMapsDictionary 2.4 owns the κ = 0 midpoint form, as the accepted plan placed it; CATZeroSpacesPartII is not yet in the merge order.

Nothing else is shared.

Source independence: 62 passages compared (53 locators and 9 further passages: the definitions of 1.2, 2.2, 3.1, 4.2, 5.1, 6.2, 7.2 and 7.3, and the 2.3 minimizer definition) with 11 sources. Nothing is shared beyond wording forced by the definitions. The largest share is HWZ26, 29 of about 132 source mentions. Contents compared with HWZ26 §§1–7: independent. Only 7.2 → 7.3 follows HWZ26 §3 → §5, and that order is forced by 7.3's *Needs:* on 7.2.

Research link: the headline targets are the vocabulary in which Karpukhin–Stern (KS24, 2024; KS24b, 2024) state eigenvalue optimisation through harmonic maps to spheres and balls, Sagman–Smillie (SS26) unstable minimal surfaces, Pan–Wolf (PW26, 2026) harmonic map rays, and He–Wentworth–Zhang (HWZ26, 2026) ℤ/2 harmonic 1-forms from maps to ℝ-trees. This rests on the README's Downstream consumers and on HWZ26 §5.

Scope: mainstream mathematics — headline targets in KS24 (Invent. Math. 236, 2024), HWZ26 (Invent. Math. 245, 2026), PW26 (Acta Math. 236, 2026), KS24b (Duke Math. J. 173, 2024), JLS25 (Forum Math. Pi 13, 2025); verified from arXiv journal references and publisher DOIs; no author is the pull request's author.

## Not verifiable

- KS93 (Theorem 1.10, §2.2, Theorem 2.4.6) and Str85 (Theorem 4.1) are recorded as uncertified and were not read. I checked them only through HWZ26 §5.1 and Theorem 5.7, and JLS25 Theorem 2.7 and Remark 2.8, which restate them.
- SS26's volume (Ann. of Math. 204, 2026): the Annals site lists the article, but the volume page could not be read.

## Source issues

- **Misprint** in HWZ26 at §5.1, p. 16: the finite-energy condition takes test functions in C₀^∞(M); it should be test functions on Ω; affects nothing.
- **Misprint** in HWZ26 at §5.1, p. 17: harmonic maps are defined for maps in W^(1,2)_loc(Ω, ℝ); it should be W^(1,2)_loc(Ω, X); affects nothing.
- **Misprint** in HWZ26 at (16), p. 16: the factor 1/ω_(n−1) makes the density of a smooth map \|du\|²/n, so \|∇u\| := e^(1/2) is not the norm of the two-valued form ±df of §5.3 and Theorem 5.19 (4); the factor should be n/ω_(n−1); affects nothing.
- **Misprint** in KS24 at §2, p. 12: the display defining ind_E(u; Ω) gives a set of dimensions; it should take their maximum, as the display for ind_E(u) does; affects nothing.
- **Misprint** in JLS25 at Remark 2.8, p. 11 (and p. 2): the text refers to "Lemma 2.7" for Struwe's well-posedness result; it should be Theorem 2.7; affects nothing.

## For the human reviewers

- none
