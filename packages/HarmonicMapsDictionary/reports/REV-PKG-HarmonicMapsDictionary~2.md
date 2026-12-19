<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/39372#issuecomment-7866193957 -->
Review (claude) of 5d94dd7

Verdict: accepted

**Source independence:** 13 passages compared with 10 sources, none shared beyond what a definition forces (longest common run about 9 words, the quantifiers of 7.2 (iii) against HWZ26 line 290); largest share HWZ26, 28 of 131 citations of a source key; contents compared with HWZ26 (seven sections; only §3 and §5 are drawn on, and in the order §5.1, §5.1, §3, §3, §5.2 across 1.2, 2.3, 7.1, 7.2, 7.3): independent.

**Research link:** The definitions are those in which Karpukhin–Stern (2022, 2021) state eigenvalue optimisation through harmonic maps, Sagman–Smillie (2022) unstable minimal surfaces, He–Wentworth–Zhang (2024) the ℤ/2 harmonic 1-form of a tree-valued harmonic map, Pan–Wolf (2022) Hopf differentials, Jendrej–Lawrie–Schlag (2023) heat-flow bubbling; README "Downstream consumers" and the sources read.

**Scope:** mainstream mathematics — harmonic maps (Gromov–Schoen, Publ. Math. IHÉS 76, 1992, text read with its printed pages; Korevaar–Schoen, Comm. Anal. Geom. 1, 1993, not read; Karpukhin–Stern, Invent. Math. 236, 2024, and Duke Math. J. 173, 2024, arXiv texts read); the other venues are the README's and the manifest's, not verified at the publishers.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: the one finding of the first round (the second owner of weakly harmonic maps of surfaces and of the Hopf differential) is repaired, as are its three small corrections, three format notes and the question, and I found no false statement in the repaired passages, in the new section 2.4, or in the fifteen sampled sections, whose locators I checked again against the texts. `Suggested.lean` elaborates with `sorry` as its only warning, none of its seven theorems closes in one tactic, and the dependency and section checks are clean. There are two small corrections and two format notes, none blocking.

## The first round's remarks, one by one

- **F01 (P2), two owners of weakly harmonic maps of surfaces and of the Hopf differential — repaired.** `## Scope and ownership` now has the paragraph "MinimalSurfacesInThreeManifolds §2.3 states a bordered-surface form of two of them: weakly harmonic maps u ∈ W^(1,2)(Σ, K) of a compact Riemann surface Σ, possibly with boundary … The general definitions are 2.2, 3.1 and 3.4; that roadmap's are their bordered, finite-energy form." I read the open MinimalSurfacesInThreeManifolds at its head: its §2.1 takes "a compact Riemann surface `Σ`, possibly with boundary", its §2.3 tests with `φ ∈ C_c^∞(int Σ; ℝ^k)` through a retraction and defines `Φ(u) = ⟨u_z, u_z⟩ dz²`, and its §2.4 (v) is the statement the paragraph says it is. The normalisations agree: its Check `(x, y) ↦ (x, 2y)` has `Φ = −(3/4) dz²`, and 3.1 here gives `¼(1 − 4) = −3/4`.
- **C01, the forward route of the criticality theorem — repaired.** 2.1 now reads "take a chart of N at u(x₀) and a constant vector w of the chart with ⟨τ(u), w⟩ > 0 near x₀ … Push u along χ w in the chart … Pushing along χ τ(u) would not do: τ(u) is only continuous." The variation `chart⁻¹(chart(u) + s(t) χ w)` is C² when `u` and `χ` are, and its first variation is `−∫ χ⟨τ(u), w⟩ < 0`.
- **C02, the regular-point theorem does not use the tree — repaired.** The theorem lost its three tree binders (`#check` gives `[MetricSpace T] [CompleteSpace T]`, `IsEnergyMinimizing I u`, `Continuous u`, `IsRegularPoint u p`), 7.3 says "The route never uses that X is a tree", and Summary item 3 says the same. See C01 below for the same pattern one step further.
- **C03, real trees as CAT spaces in two places — repaired.** The scope's CATZeroSpaces bullet now says "CATZeroSpacesPartII §3.4 proves, through angles, that real trees are CAT(κ) for every κ, which contains the case of trees at κ = 0"; that roadmap's §3.4 *Trees* at its head says exactly this, by its angle characterization.
- **N01, Checks naming Lean declarations — repaired.** The five names now stand in "Prove `…`" bullets of 1.2, 2.1, 3.2 (two) and 5.1; no Check names a declaration of this roadmap (searched all seventeen names in every Checks block).
- **N02, the title of the addition's record — repaired.** `additions.json` has the title "Four-point spaces", the heading of 2.4.
- **N03, the two sentences about a possible revision — repaired.** "HigherTeichmullerTheoryDictionary cites SS26 for twisted pairs without defining harmonic maps; SS26's equivariant harmonic maps, energies on Teichmüller space and minimal maps are 1.3, 2.2, 3.3 and 3.4." At its head that roadmap cites SS26 §2.4.3, Definition 2.26, and defines no harmonic map.
- **The question on KS93 Theorem 1.10 — answered.** 1.2 now says the theorem "applies to the restriction of u to each relatively compact open U ⊆ Ω" and that the densities agree on overlaps by uniqueness. HWZ26 states it for finite-energy maps with an `L¹(Ω)` density (HWZ26 lines 740–745), so the local form is the right reading.

The four-point theorem, which the first round saw as a unit added to CATZeroSpaces, is now section 2.4 of this roadmap, with the sentence "This statement belongs in CATZeroSpaces Layer 6 (examples), whose subject it is." I reviewed it in full as a new section (table below). Its home is recorded in the scope; nothing else on main, in the pinned libraries or in the open pull requests states it as a target (CATZeroSpaces Layer 1 Examples give the argument and end "(A remark, not a target.)").

## C01 — The regular-point theorem does not use completeness either

The repair of the first round removed the tree hypothesis from `exists_harmonic_factor_of_isRegularPoint` and justified what remains by "the extension of ι, which exists because X is complete" (7.3, the "Prove" bullet, and the theorem's docstring). The extension is not needed. A competitor `g` for `f` differs from `f` on a compact `K` inside a relatively compact open `U` whose closure lies in the neighbourhood where `u = ι ∘ f`; `f` is continuous, so on the closure of `U` it takes values in a compact interval `[m, M]` contained in the interval `S` (which is order-connected). Clamping `g` to `[m, M]` leaves it equal to `f` off `K`, does not increase its energy, and `ι ∘ clamp(g)` is a competitor for `u` with no extension of `ι`. Instance: `T = (0, 1) ⊂ ℝ`, not complete, and `u` a harmonic function with values in `(0, 1)`; the conclusion holds. So an implementer will find `[CompleteSpace T]` unused, as the tree binders were.

Nothing stated is false: 1.2 defines the energies for complete targets, so the hypothesis is the roadmap's standing one. The smallest change is one clause in 7.3 and in the docstring: either "clamped to the range of f on the closure of U, which lies in the interval" in place of the extension, or a remark that completeness is the standing hypothesis of 1.2 and is not used by the route.

## C02 — The projection in the fourth Check of 2.3 is onto the closure of ι(I), or onto a compact segment

The Check says "The nearest-point projection onto the convex set ι(I) is 1-Lipschitz (CATZeroSpaces §3.3)". CATZeroSpaces §3.3 gives a nearest point for a *complete* nonempty convex set, and `ι(I)` is not complete when `I` is not closed: in `X = ℝ` with `I = (0, 1)` the point `2` has no nearest point in `ι(I)`. The Check's conclusion (`u = ι ∘ f` is harmonic iff `f` is) is true; only the set projected onto is misnamed. Replace "onto the convex set ι(I)" by "onto the closure of ι(I)", or by "onto the compact segment ι([m, M]), where [m, M] is the range of f on the closure of U": either is complete and convex, the projection fixes `u` on `U ∖ K`, and the argument goes through unchanged.

## N01 — "uncertified" is a word of the source manifest, not of the mathematics

In 1.2 ("KS93 Theorem 1.10, uncertified") and 2.3 ("KS93 §2.2, uncertified") the word describes how the manifest records the source. "cited by locator", as the References already say for KS93 and Str85, tells a reader the same without the manifest's vocabulary.

## N02 — Two locators are a page wide of the text

In 6.1, "JLS25 (1.1)–(1.2), pp. 1–2": both displays are on p. 1 (the energy class, cited in 6.2, is on p. 2). In 5.1 (c), KS24b's phrase is "free boundary branched minimal immersion" (Theorem 2.15, p. 16), and the connectedness cited at p. 15 is the opening sentence of §2.4. Neither changes a statement.

## Verified sound

**Elaboration.** `lake env lean` on `packages/HarmonicMapsDictionary/Suggested.lean`, run from the content repository: seven warnings "declaration uses `sorry`" (lines 167, 215, 240, 288, 302, 322, 362), nothing else, exit 0. No `set_option`, no `lemma`, no sorry'd data, 380 lines, 12 module imports, all present at the pins (the file elaborates with them).

**One-tactic probe, all seven theorems.** On a copy, each `sorry` was replaced by `first | rfl | simp | infer_instance | exact?`: all seven fail (four with "`exact?` could not close the goal", three with unsolved goals after `simp`). No padding. `#check @name` on all 17 declarations in the same copy: the changed theorem has the binders quoted above; the other sixteen carry what their README statements ask (boundarylessness of source and target in the criticality theorem, `IsRiemannianManifold` in the normalisation theorem, the C¹ metric and half-space model in the free-boundary theorem).

**Headline theorems (Summary 1–4).** (1) criticality iff `τ = 0`, and the sphere formula: stated. (2) the area density `√(e² − 4|φ|²)` and the equality case: stated; `Area ≤ E` and the converse are Tau Ceti's `TauCeti.parametricAreaOn_le_mapDirichletEnergyOn` and `TauCeti.parametricAreaOn_eq_mapDirichletEnergyOn_of_ae` (`TauCeti/Geometry/Manifold/Riemannian/ParametricArea/Basic.lean`), opened, cited and not restated. (3) the Korevaar–Schoen normalisation and the factorisation at regular points: stated. (4) free boundary: stated; the spectral-index clause is named in the module docstring as not statable, correctly: no declaration of either pinned library concerns Steklov eigenvalues or a Dirichlet-to-Neumann operator, and RiemannianGeometry's own `Suggested.lean` on main declares none. Every backticked name the README gives as this roadmap's own (17) is declared in `Suggested.lean`, and every declaration is named in the README.

**Adversarial table** (the new and repaired passages, the sampled sections, the headlines).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.4 four-point ⇒ CAT(0), against `TauCeti.IsCATZeroSpace` | `a ≥ b`, general `c ≤ a + b`; `c = 0`; ℝ with `x = 0, y = 2, m = 1, z = 3` | four points `x, y, z, m`: `c + d(z, m) ≤ max(a + c/2, b + c/2)`; `(a − c/2)² ≤ (a² + b²)/2 − c²/4 ⇔ a²/2 − ac + c²/2 ≤ b²/2 ⇔ (a − c)² ≤ b²`; `c = 0` forces `a = b`, CN reads `d(z, m)² ≤ a²`; `d(z, m) = 2 = 3 − 1`, CN `4 ≤ 5 − 1` | holds at every metric midpoint, which is the class field's hypothesis (`dist x m = dist x y / 2`, `dist m y = dist x y / 2`) | none |
| 2.4 Checks 3 and 4 | `{0, 1} ⊂ ℝ`; unit square | no midpoint, class extends `IsGeodesicSpace`; `2√2 ≈ 2.83 > 2 = max(1 + 1, 1 + 1)` | both hold | none |
| 2.3 "a complete ℝ-tree is a Hadamard space" | tripod | geodesic (ContinuumRandomTrees §1.1), four-point (`IsTree.four_point`: `d x y + d z w ≤ max (d x z + d y w) (d x w + d y z)`, the same inequality), complete | holds via 2.4 | none |
| 2.3 Check 4, `u = ι ∘ f` | `X = ℝ`, `I = (0, 1)`, point 2 | no nearest point in `ι(I)`; nearest point in `[0, 1]` is 1 | conclusion holds, set misnamed | C02 |
| 2.3 interval Check | `[s, t]` in any geodesic space | `∫\|u′\|² ≥ d(u(s), u(t))²/(t − s)`, equality iff constant speed; competitor on `K = [s, t] ⊂ U = (s − δ, t + δ)` | holds | none |
| 2.1 criticality route (repaired) | `τ(u)(x₀) ≠ 0`, `u` only C² | variation field `χ w`, derivative `−∫ χ⟨τ, w⟩ < 0`; boundary term `∫_K div X = 0` since `X = ⟨du, V⟩` vanishes off `K` | holds | none |
| 1.1 energy | `(2x, y)` on unit square; identity of `S²`; `g ↦ λ²g` | `e = (4 + 1)/2 = 5/2`, operator norm would give 2; `e = 1`, `E = 4π`; `E ↦ λ^(m−2)E` | holds | none |
| 1.2 `e_ε`, `tendsto_lintegral_ksApproxDensity` | linear `A`; n = 1; L-Lipschitz; HWZ26's constant; dim 0 | `(n/ω_(n−1)) · ω_(n−1)\|A\|²/n = \|A\|²`; `c_1 = 1/vol[−1, 1] = 1/2`; `≤ nL²`; `\|du\|²/n`; empty sphere, both sides 0 | holds | none |
| 1.2 local form of the density (added clause) | `U ⊂ U′`, `φ` supported in `U`, `ε <` distance to the edge | truncations of `u` and of its restrictions coincide on `supp φ` | holds | none |
| 1.3 equivariance and `E_ρ` | flat torus, identity of ℝ²; SS26's quotient; PW26's tree | `e = 1`, `E_ρ = 1`; `(p, n) ∼ (pγ, ρ(γ⁻¹)n)` is `γ·(x, y) = (γ·x, ρ(γ)y)` for `γ·x = xγ⁻¹`; `p = 2 Im w`, density 4, `E_ρ = ½ · 4 · ‖Φ‖ = 2‖Φ‖` = PW26 (3.4) | holds | none |
| 3.1 Hopf differential | `λ = i`; `(ax, by)`; `z + z̄/2` | `Φ(Jv) = −Φ(v)`; `(a² − b²)/4`; `ρ f_z conj(f_z̄) = 1/2` and directly `(9/4 − 1/4)/4 = 1/2` | holds | none |
| 3.2 `riemannianJacobian_eq_sqrt_hopfDifferential` | general `a, b, c`; `(2x, y)`; non-differentiable `f` | `((a + b)² − (a − b)² − 4c²)/4 = ab − c²`; `√(25/4 − 9/4) = 2`; both sides 0 (`mfderiv = 0`) | holds; Lean reads `e` as Tau Ceti's Frobenius density and `J` in any orthonormal basis | none |
| 3.2 equality case; SS26 (6) | `(2x, y)` on ℂ; `f dz dz̄ ↦ 2f dx dy` | `Area = E = ∞`, `φ = 3/4`; `2√(e²/4 − \|φ\|²) = √(e² − 4\|φ\|²)` | holds, finiteness assumed in Lean (`hE`) | none |
| 3.3 `E_ρ(S)`, area minimizing | `T² ⊂ T³`; trivial `ρ`, `N = ℝ` | projection 1-Lipschitz, degree 1, area ≥ area(`T²`); `E_ρ = 0` | holds | none |
| 3.4 branched immersions | `z^d`; `(z², z³)`; `g′ = exp(−s^(1/2)) sin(s^(1/4))` | `d²\|z\|^(2(d−1))`; `\|z\|²(4 + 9\|z\|²)`; `Re s ≥ 1/2`, `Re s^(1/2) ≥ \|s\|^(1/2)/√2`, zeros at `s = (nπ)⁴`, i.e. `z = 1 − (nπ)^(−4)` | holds | none |
| 4.1 `Q_u` | sphere; equator, `v = e₃`; intrinsic against extrinsic | `∫(\|dv\|² − \|du\|²\|v\|²)`, from `π(u + tv) = u + tv − (t²/2)\|v\|²u`; `−2π`; `\|dv\|² = \|∇v\|² + Σ⟨du e_i, v⟩²` and curvature term `\|du\|²\|v\|² − Σ⟨du e_i, v⟩²` | holds, equals KS24 (2.3) | none |
| 5.1 free boundary | interval of length `L`; constant map; empty boundary | `u(L) = û`, `u(0) = −û`, `L\|u′\| = 2`, `λ = 2/L` (the other sign gives norm `> 1`); `u⁻¹(S^k) = M`; hypotheses force `u` constant | holds; Green: `E = ½∫_(∂M)\|∂_ν u\|` as KS24b p. 16 | none |
| 5.2 spectral index | identity of `Sⁿ`; flat disc; KS24's condition; `g_u = ½\|du\|²g` | `−n, 0 (×(n + 1)), n + 2`: 1; Steklov `0, 1, 1, 2, …`: 1; `σ_(m−1) < σ_m = 1` ⇔ `m` indices below 1; negative directions of `∫\|df\|² − ∫\|du\|²f²` ⇔ `λ_j(g_u) < 2`, and `λ_1 ≤ 2` since the components are eigenfunctions | holds | none |
| 6.1 heat flow | `Q = 2 arctan(r^k)` | `Q_r = 2k r^(k−1)/(1 + r^(2k))`, `sin Q = 2r^k/(1 + r^(2k))`, so `rQ_r = k sin Q`; energy `2πk∫₀^π sin Q dQ = 4πk` | holds, equation as JL22 (1.2) | none |
| 6.2 Struwe's class | `Ψ` with `u = Q`; `u ∈ V^T` | `\|∇²Ψ\| ~ r^(−k−2)`, `∫ r^(−2k−4) r dr < ∞`; `‖u(t) − u(s)‖ ≤ \|t − s\|^(1/2)(∫‖∂_t u‖²)^(1/2)` | holds | none |
| 7.1 two-valued sections | `±√z` | `\|v\| = \|z\|^(1/2)`, holonomy −1; `d` as HWZ26 (5) | holds | none |
| 7.2 ℤ/2 harmonic 1-forms | `±d Re z^(3/2)` on `ℂ × ℝ`; `±dy` on the Klein bottle | `\|v\|² = (9/4)\|z\| ≤ (9/4) r` on `B_r(x)`, integral `≤ 3πr⁴`, `ε = 1`; `\|∇v\|² ~ \|z\|⁻¹` integrable in codimension 2; glide `y ↦ −y` | holds | none |
| 7.3 `exists_harmonic_factor_of_isRegularPoint` (repaired) | `T = ℝ²`, `u(x) = (x, 0)`; `T = (0, 1)` incomplete; dim 0; competitor `g` | `f = x`, density `1 = \|df\|²`; clamp to `[m, M] ⊂ S` works without extending `ι`; `V = {p}`, both integrals 0; `E(f) = E(u) ≤ E(ι ∘ clamp g) ≤ E(g)` | holds; completeness unused | C01 |
| Scope: MinimalSurfacesInThreeManifolds (F01) | `(x, 2y)` | `¼(1 − 4) = −3/4` in both texts | consistent | none |

**Library declarations opened at the pin.** `TauCeti.IsCATZeroSpace` (`TauCeti/Topology/MetricSpace/CATZero.lean`: extends `IsGeodesicSpace`, CN at every midpoint, no completeness); `TauCeti.IsGeodesicSpace` (`TauCeti/Topology/MetricSpace/Length.lean`); `TauCeti.LambdaMetric.IsTree` (`TauCeti/GroupTheory/LambdaTree/Basic.lean`: nonempty, geodesic, (T2), (T3)) and `TauCeti.LambdaMetric.IsTree.four_point` (`TauCeti/GroupTheory/LambdaTree/GromovProduct.lean`); `TauCeti.riemannianJacobian`, `TauCeti.mapDirichletEnergyDensity`, `TauCeti.parametricAreaOn`, `TauCeti.mapDirichletEnergyOn`, `TauCeti.riemannianJacobian_eq_mapDirichletEnergyDensity_iff`, `TauCeti.parametricAreaOn_eq_mapDirichletEnergyOn_of_ae` (`TauCeti/Geometry/Manifold/Riemannian/ParametricArea/Basic.lean`). The declarations the Lean file uses (`riemannianExp`, `expDomain`, `laplaceBeltrami`, `mgradient`, `inwardUnitNormal`, `CovariantDerivative.acceleration`, `riemannianVolume`, Mathlib's `leviCivitaConnection`, `toSphere`, `IsRiemannianManifold`) resolve, since the file elaborates. For the remaining library names of the README I rely on the first round, which opened them, and on the search that finds every one of them at the pins. Nothing in either pinned library defines a tension field, a Hopf differential or a Korevaar–Schoen energy, or proves that a four-point geodesic space is CAT(0).

**Supplier citations, every section**, each resolved on main (7bd4391) or at the open head named. HopfRinow is the completed roadmap the README writes as `Completed/HopfRinow`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | ContinuumRandomTrees §§1.1 and 1.4 | yes | yes | §1.1 real trees, geodesic; §1.4 the bridge with Λ-trees at `d = dist`, read |
| 1.1 | SobolevMapsBetweenManifolds §§4.1, 4.8, 5.4 and 10.4 | yes | yes | §4.1 `W^{1,p}_loc` on a manifold and its weak differential; §4.8 the colocal weak differential `Du(x) : T_xM → T_{u(x)}N`; §5.4 the classes with `‖Du‖ ∈ L^p`, Riemannian case with the Hilbert–Schmidt norm; §10.4 comparison of the extrinsic class with §5.4 |
| 1.1 | DifferentialGeometry §12.4 | yes | yes | "12.4 Volume form, density, measure", the Riemannian measure `TauCeti.riemannianVolume` |
| 1.1 | RiemannianGeometry/Surfaces §5.1 | yes | yes | "5.1 Conformal rescaling": `∫\|grad φ\|² dμ` unchanged under `g ↦ f g` in dimension 2, the scalar case of the Check; cited in the text of 1.1, on no needs line |
| 1.2 | HopfRinow Layers 1 and 2 | yes | yes | "Layer 1: the geodesic equation, the flow, and the exponential map"; "Layer 2: normal neighbourhoods, the Gauss lemma, and minimizing geodesics" |
| 1.2 | RiemannianGeometry §R4.6 | yes | yes | item 6 of R4, the injectivity radius; the label is the one RiemannianGeometry's own needs lines use |
| 1.2 | DifferentialGeometry Layer 3 | yes | yes | "Layer 3: flows", 3.1–3.5, `TauCeti.flowOf` |
| 1.3 | RiemannianGeometry/MinimalSurfaces §6.3b | yes | yes | "6.3b Branched minimal immersions of Riemann surfaces", with its equivariant form over the universal cover; a comparison in the text of 1.3, on no needs line |
| 2.1 | HopfRinow Layer 1 | yes | yes | the exponential map, `TauCeti.Manifold.riemannianExp` |
| 2.1 | DifferentialGeometry §12.3 | yes | yes | "12.3 Divergence, Hessian, Laplacian" |
| 2.1 | RiemannianGeometry §R5a | yes | yes | "R5a. Immersion geometry and first variation": tangent/normal splitting and pull-back connection of an isometric immersion, read |
| 2.2 | RiemannianGeometry §R6 | yes | yes | "R6. Focal geometry and squared-distance Morse functions" owns the ε-tube inversion and the nearest-point retraction, smooth for smooth embeddings |
| 2.2 | SobolevMapsBetweenManifolds §§9.2, 10.1 and 10.4 | yes | yes | §9.2 smooth retractive embeddings (`r ∘ ι = id`, the sphere with `z/‖z‖`); §10.1 the class `W^{1,p}_ι(M, N)` and tangency; §10.4 as in 1.1 |
| 2.3 | CATZeroSpaces §§1.1 and 3.3 | yes | yes | §1.1 the CN definition; §3.3 nearest points in a complete convex set (see C02) |
| 2.3 | ContinuumRandomTrees §§1.1, 1.3 and 1.4 | yes | yes | §1.3 "every real tree satisfies it", read |
| 2.4 | CATZeroSpaces §1.1 | yes | yes | the notion in the conclusion; the Layer 1 Examples give the argument and say "(A remark, not a target.)", and Layer 6, "examples", ends at 6.3 |
| 3.1 | PseudoholomorphicCurveAnalysis §2.4 | yes | yes | "2.4 Isothermal coordinates and bordered Riemann surfaces": a chart with `j = i` at every point, smooth for smooth `j` |
| 3.1 | TeichmullerGeometry §§0.1, 0.4 and 4.5 | yes | yes | §0.1 the standard closed oriented genus-`g` surface; §0.4 markings; §4.5 the unique conformal hyperbolic metric for `g ≥ 2` |
| 3.2 | SobolevMapsBetweenManifolds §§10.1 and 10.4 | yes | yes | §10.1 the class and tangency; §10.4 comparison with §5.4, read |
| 3.2 | DifferentialGeometry §12.4 | yes | yes | as in 1.1 |
| 3.3 | TeichmullerGeometry §§0.4 and 1.2 | yes | yes | §0.4 markings and their equivalence; §1.2 `Teich(Σ) = 𝒥(Σ)/Diff₀(Σ)`, bijective with the marked classes |
| 3.4 | RiemannianGeometry/MinimalSurfaces §6.3b | yes | yes | stated for `m ≥ 3`, as 3.4 says; the branch order is defined there |
| 3.4 | MinimalSurfaces §6.3b | yes | yes | the fourth Check of 3.4 writes the nested roadmap RiemannianGeometry/MinimalSurfaces by its short name; "6.3b Branched minimal immersions of Riemann surfaces" is the section of the row above, and no other roadmap on main or open is called MinimalSurfaces |
| 3.4 | MinimalSurfaces §§6.3c and 6.3d | yes | yes | the same nested roadmap, in the text of 3.4 and on no needs line: "6.3c Second variation of branched and equivariant minimal surfaces" and "6.3d Index and stability of branched and equivariant minimal surfaces", the area index and area stability that 3.4 says stay there; the open revision of that roadmap keeps 6.3b, 6.3c and 6.3d under the same headings |
| 3.4 | PseudoholomorphicCurveAnalysis §§1.2, 3.2 and 3.5 | yes | yes | §1.2 Morrey and the algebra property for `kp > 2`; §3.2 interior estimates and regularity for `∂̄`; §3.5 the vector similarity principle, `ξ = Φσ` with `σ` holomorphic |
| 3.4 | Poincare3D §9.5 | yes | yes | "9.5. Least sphere area and variation": branched minimal spheres, with the case of a surface target outside the range of §6.3b treated there |
| 4.1 | RiemannianGeometry §§R3, R5a and R6 | yes | yes | R3 the index form as a symmetric bilinear form along a geodesic (the interval Check); R5a the second fundamental form; R6 the retraction, as in 2.2 |
| 4.1 | SobolevMapsBetweenManifolds §§9.2 and 10.1 | yes | yes | as in 2.2 |
| 4.2 | RiemannianGeometry §R5c | yes | yes | "R5c. Schrödinger operators on compact manifolds": spectrum, min–max, the index on smooth sections |
| 4.3 | DifferentialGeometry Layer 3 and DifferentialGeometry §12.3 | yes | yes | flows of vector fields; divergence |
| 5.1 | DifferentialGeometry §12.5 | yes | yes | "12.5 Divergence theorem and Green" |
| 5.1 | PDE §3.2 | yes | yes | strong maximum principle for variable coefficients; Hopf lemma with bounded `b`, `c`, "no continuity of the coefficients", interior ball, read |
| 5.1 | RiemannianGeometry §R5e | yes | yes | "R5e. Steklov eigenvalues and the Dirichlet-to-Neumann map": relatively compact smooth domain, every component of the closure meeting the boundary, read |
| 5.2 | RiemannianGeometry §§R5c and R5e | yes | yes | R5c the index of a Schrödinger operator; R5e the weighted Steklov eigenvalues `σ_j(ρ)` |
| 6.1 | SingularRicciFlows §5.1 | yes | yes | "5.1 Harmonic map heat flow between spacetimes": `∂_t χ = Δ_{g′, g} χ` between two families of metrics, of which 6.1's Check takes the time-independent case; on no needs line |
| 6.2 | SobolevMapsBetweenManifolds §§4.1 and 10.1 | yes | yes | as in 1.1 and 2.2 |
| 7.2 | RiemannianGeometry §R4.6 | yes | yes | the injectivity radius, as in 1.2 |
| 7.3 | ContinuumRandomTrees §§1.1 and 1.4 | yes | yes | as in the Conventions |
| Layer 1 Dependencies | SobolevMapsBetweenManifolds §5.1 | yes | yes | "5.1 The norm `‖Df‖`": compatible tangent norms, the operator-norm convention the Dependencies name |
| Scope | RiemannianGeometry/MinimalSurfaces §§6.3c and 6.3d | yes | yes | "6.3c Second variation of branched and equivariant minimal surfaces", "6.3d Index and stability of branched and equivariant minimal surfaces"; named as owners, not used |
| Scope | Poincare3D §9.2 | yes | yes | "9.2. Disk filling area": area of Lipschitz spanning disks; named as owner, not used |
| Scope | MinimalSurfacesInThreeManifolds §2.3 and §2.4 (v) | yes, open head | yes | read; see F01 above |
| Scope | CATZeroSpacesPartII §3.4 | yes, open head | yes | *Trees*, CAT(κ) for every κ |
| Downstream consumers | DiffeomorphismGroupsOfThreeManifolds §5.2 | yes, open head | yes | "5.2 Least-area annuli of bounded deviation", least-area tori |


**Dependency check.** Output: `depcheck: 50 roadmaps, 174 edges, 0 problem(s)`. No UPWARD or CYCLE line. All suppliers are on main; MinimalSurfacesInThreeManifolds, CATZeroSpacesPartII, HigherTeichmullerTheoryDictionary and DiffeomorphismGroupsOfThreeManifolds are named in the scope and the consumers only, on no needs line.

**Section check.** Output: `sections: 0 finding(s) against 7bd439154ab7`. Every section has its needs line; 2.3 lists 2.4; no route is left open.

**Duplication and overlap.** No open pull request changes this roadmap, drops an id it cites, or defines an id it cites; the package adds nothing to another roadmap (its one record names this roadmap, section 2.4, and no unit file remains). Searched by object: the four-point theorem (above); weakly harmonic maps and the Hopf differential (MinimalSurfacesInThreeManifolds, now delimited); the heat flow (SingularRicciFlows §5.1, cited as the general case). No other package is under review on the board.

Overlap check: read MinimalSurfacesInThreeManifolds, MinimalSurfaces, RiemannianGeometry, Surfaces, CATZeroSpacesPartII, ManifoldOptimization; weakly harmonic maps and the Hopf differential: general definitions owned here (2.2, 3.1), the bordered finite-energy form by MinimalSurfacesInThreeManifolds §2.3, as the scope now says; branched minimal immersions with `m ≥ 3`: MinimalSurfaces §6.3b, cited; four-point geodesic spaces are CAT(0): owned here (2.4), with real trees at every κ in CATZeroSpacesPartII §3.4, named in the scope.

**Organisation and form.** Seven layers named by their mathematics, the order forced by the needs lines; twenty-one sections, as the scope counts. No pull-request number, date, path or hand-off note in the README or the Lean file. `metadata.toml` has `topic = "math.DG"` and `core = true`, which is right for a roadmap in geometry.

Downstream use: tension and criticality (Summary 1), 5 clauses: Riemannian manifolds without boundary → Mathlib `RiemannianBundle`, `ModelWithCorners.Boundaryless`; energy on a compact set → 1.1 `energyOn`, `TauCeti.riemannianVolume`; C² variations fixed off a compact set → Mathlib `ContMDiff` on `ℝ × M`; tension field → 2.1 `tensionField` (`CovariantDerivative.acceleration`, `TauCeti.Manifold.riemannianExp`, `CovariantDerivative.leviCivitaConnection`); the equivalence → stated, elaborates.

Downstream use: the gradient of a harmonic map into an ℝ-tree (Summary 3; the vocabulary of HWZ26 Theorem 5.15), 6 clauses: complete ℝ-tree → ContinuumRandomTrees §§1.1, 1.4, `TauCeti.LambdaMetric.IsTree`; Hadamard → 2.4, `TauCeti.IsCATZeroSpace`; energy and `W^(1,2)_loc` → 1.2 `ksEnergyOn`, `MemW12Loc`; harmonic → 2.3 `IsEnergyMinimizing`; equivariance → 1.3; regular points, `∇u = ±df` and the ℤ/2 harmonic 1-form → 7.3 `IsRegularPoint`, 7.1, 7.2.

Downstream use: the spectral index of a free-boundary harmonic map (Summary 4; KS24 Definition 4.17), 4 clauses: compact manifold with boundary, outward normal → `TauCeti.inwardUnitNormal`, RiemannianGeometry §R5e; free-boundary harmonic → 5.1 (b); `\|∂_ν u\|` smooth and positive → `preimage_sphere_eq_boundary_of_freeBoundary`; `σ_j(ρ)` → RiemannianGeometry §R5e (no Lean carrier at the pins, as the docstring says).

**Sources: the sample.** All fifteen sampled sections checked at their locators against the cached texts: KS24 §2, (2.2), (2.3), `V(u)` (p. 11, KS24 lines 476–519), the index (p. 12), Definition 4.8 (p. 41), Definition 4.17 (pp. 48–49), §1 (pp. 2–3); KS24b §2.3 (pp. 14–15), §2.4 (pp. 15–16), §2.6 (p. 18); SS26 §1.1 (pp. 2–3), §2.2 with Definitions 2.3, 2.4, Remark 2.5, (6)–(7), §2.2.1 (p. 11); HWZ26 p. 3, Definition 3.1, Example 3.2, (5) (p. 7), §5.1 and (16) (pp. 16–17), Definition 5.3 (p. 17), Remark 5.13 (p. 19), §5.3 and Theorem 5.15 (p. 20), Theorem 5.19 and the sentence on equivariant minimizers (p. 22); PW26 §3.1 (pp. 17–18), §3.2 (p. 18), §3.3 and (3.4) (pp. 18–19); Wen16 Definition 3.9 (p. 27), (3.5), (3.6), Definition 3.10 (p. 28); JLS25 (1.1)–(1.2) (p. 1), the energy class (p. 2), §2.2.1, Theorem 2.7, Remark 2.8 (p. 11); JL22 (1.2) (p. 2); TW20 p. 1; DDW98 Theorem 3.1 (p. 6); GS92 Theorem 6.4 (printed p. 225). Each supports the statement as written, with the two page slips of N02. The author flagged no locator as unverified other than those of the two works cited by locator alone.

Source independence: 13 passages compared with 10 sources, none shared beyond what a definition forces (longest common run about 9 words, the quantifiers of 7.2 (iii) against HWZ26 line 290); largest share HWZ26, 28 of 131 citations of a source key; contents compared with HWZ26 (seven sections; only §3 and §5 are drawn on, and in the order §5.1, §5.1, §3, §3, §5.2 across 1.2, 2.3, 7.1, 7.2, 7.3): independent.

Research link: The definitions are those in which Karpukhin–Stern (2022, 2021) state eigenvalue optimisation through harmonic maps, Sagman–Smillie (2022) unstable minimal surfaces, He–Wentworth–Zhang (2024) the ℤ/2 harmonic 1-form of a tree-valued harmonic map, Pan–Wolf (2022) Hopf differentials, Jendrej–Lawrie–Schlag (2023) heat-flow bubbling; README "Downstream consumers" and the sources read.

Scope: mainstream mathematics — harmonic maps (Gromov–Schoen, Publ. Math. IHÉS 76, 1992, text read with its printed pages; Korevaar–Schoen, Comm. Anal. Geom. 1, 1993, not read; Karpukhin–Stern, Invent. Math. 236, 2024, and Duke Math. J. 173, 2024, arXiv texts read); the other venues are the README's and the manifest's, not verified at the publishers.

## Not verifiable

- KS93 (Theorem 1.10, §2.2, Theorem 2.4.6) and Str85 (Theorem 4.1): cited by locator alone, no text available. The README uses them only for theorems it does not prove, and for KS93 through HWZ26's and PW26's restatements, which I read.
- The published versions of SS26, HWZ26, PW26, KS24, KS24b and JLS25: I read the arXiv versions the manifest records, so the agreement of their numbering with the journals' is not checked.
- PW26's cached text is a recognition of the page images; its displays are garbled, and I checked (3.1)–(3.4) by their surrounding sentences.

## Source issues

- **Misprint** in HWZ26 at §5.1, p. 16 (the display defining finite energy): the source says the supremum runs over test functions on M; it should be test functions on Ω, the domain of the map; affects nothing.
- **Misprint** in HWZ26 at §5.1, p. 17 (the sentence defining harmonic maps): the source says a map in the local Sobolev space of real-valued functions; it should be the local Sobolev space of maps into X; affects nothing.
- **Misprint** in HWZ26 at (16), p. 16: the source says the sphere average is normalised by the reciprocal of the sphere's area; it should carry the further factor n for the density to equal the squared norm of the two-valued form of §5.3; affects nothing.
- **Misprint** in KS24 at §2, p. 12 (the display defining the index on a domain): the source says the index is a set of dimensions; it should be the maximum of that set, as in the display before it; affects nothing.

## For the human reviewers

- The venues the README gives for SS26 (Ann. of Math. 204, 2026), HWZ26 (Invent. Math. 245, 2026), PW26 (Acta Math. 236, 2026) and JLS25 (Forum Math. Pi 13, 2025) were not verified at the publishers; only the arXiv texts were read.
- JL22, Wen16, TW20 and DDW98 are recorded as arXiv preprints in `packages/HarmonicMapsDictionary/sources.toml`; they carry only Checks, conventions and comparisons, no headline target.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5d94dd7696feaac15cc6bd51da1f4ea25f66fc4f", "job": "REV-PKG-HarmonicMapsDictionary~2", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
