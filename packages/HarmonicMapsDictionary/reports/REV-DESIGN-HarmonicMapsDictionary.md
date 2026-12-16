<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35811#issuecomment-7761332104 -->
Review (claude) of e94b9f1

Verdict: needs_changes

**Source independence:** 16 passages compared with 11 sources, none shared; largest share HWZ26, 23 of 123 locators; contents compared with HWZ26: independent (its §3 and §5 feed 7.2, 1.2, 2.3 and 7.3, in a different order and split).

**Research link:** The targets are the vocabulary of Karpukhin–Stern (2024) on harmonic maps and eigenvalue optimisation, Sagman–Smillie (2026) on unstable minimal surfaces, He–Wentworth–Zhang (2026) on ℤ/2 harmonic 1-forms, Pan–Wolf (2026) and Jendrej–Lawrie–Schlag (2025); it rests on the README's consumer list and those texts.

1. **F01** (P2) "Area(f) = E(f) exactly when f is weakly conformal" fails when the energy is infinite

   Statement 2 of the Summary (line 19) says that for a C¹ map from an open subset of ℂ, Area(f) ≤ E(f) "with equality exactly when f is weakly conformal", and the third Check of 3.2 (line 463) repeats it for the maps of 3.2, which include every map in W^(1,2)_loc. Both Area and E take values in [0, ∞] (1.1, 3.2), and the library values they are compared with, `TauCeti.parametricAreaOn` and `TauCeti.mapDirichletEnergyOn`, are `ℝ≥0∞`-valued, so an implementer who states the equivalence as written states something false.

   The instance: f(x, y) = (2x, y) on all of ℂ. It is C¹, J f = 2 and e = 5/2 everywhere (the values of the second Check of 3.2), so Area(f) = E(f) = ∞, while Φ(f) = ¾ dz² ≠ 0. The pointwise statement is correct: with a = |f_x|², b = |f_y|², c = ν(f_x, f_y), I get e² − 4|φ|² = ab − c² and √(ab − c²) ≤ (a + b)/2 with equality iff a = b and c = 0. The integrated statement needs E finite to pass from equal integrals to equal integrands.

   The smallest change: in both places write "and, when E(f) is finite, with equality exactly when f is weakly conformal" (for f ∈ W^(1,2)_loc: "weakly conformal almost everywhere"). On the instance above the repaired sentence claims nothing, and on the unit square it gives Area 2 < E = 5/2, as the second Check of 3.2 computes. The map on ℂ would make a good negative-control Check.

**Summary.** The design is in good shape: every sampled locator was found where it is cited, every supplier section and library declaration resolves, and all the computed Checks I recomputed agree. One finding blocks: the equality case of "Area ≤ E", stated in the Summary and in 3.2, is false when the energy is infinite, and it is the statement most likely to become a Lean headline in `ℝ≥0∞`. There are six small corrections and three format notes, none blocking.

## C01 — The leaf-space Check of 1.3 projects onto the other foliation than PW26 does

The last Check of 1.3 (lines 245–249) takes the leaf space of the *vertical* foliation of Φ, so p is locally 2 Re w, and says the result "is PW26 (3.4)". PW26 §3.3 (PW26 lines 824–835, 861–865) uses the leaf space of the *horizontal* foliation of Φ, with the distance 2d; that projection is locally 2 Im w and has Hopf differential −Φ, which is what makes PW26's minimal suspension conformal. The energies agree (density 4, E = 2‖Φ‖ in both cases), so the computation stands, but a reader matching the Check to the source gets the map with the opposite Hopf differential. Either say "horizontal" and "2 Im w", or say that the value equals PW26 (3.4), whose tree is the leaf space of the horizontal foliation.

## C02 — The last Check of 5.2 says a count changes under relabelling

"Reindexing from 1 instead of 0 would give ind_S = 0 for the disc" (line 734): ind_S is defined as the number of j with σ_j(ρ_u) < 1, and a count does not depend on how the eigenvalues are labelled; the list 0, 1, 1, 2, 2, … has exactly one entry below 1 either way. What is presumably meant is the convention that omits the eigenvalue 0 (so that the first listed eigenvalue of the disc is 1), under which the count would be 0. Say that.

## C03 — In 7.2, "single-valued 1-form" needs "continuous", and v needs its value on Z

"Non-trivial if v is not ±α for a single-valued 1-form α on M ∖ Z" (line 865): without continuity every v is ±α for a pointwise choice of sign, so read literally nothing is non-trivial; the definition of "singular at p" two lines later does say "continuous". Add the word. Separately, 7.2 defines v over M ∖ Z only, while the statement the roadmap is for (HWZ26 Theorem 5.15: the form v on M with π*v = ∇u on R(u)) compares v with ∇u on all of R(u), which meets the preimage of Z wherever df vanishes. One clause, "v is extended by 0 over Z, as a section of T*M/±1 over M", makes that statement writable with 7.1–7.3.

## C04 — Two PW26 locators point one step away from the object

In 3.1 (line 412) the Hopf differential formula is cited as "PW26 §3.2, (3.1)": (3.1) labels the harmonic diffeomorphism f, and the (2,0)-part is defined in the unnumbered display after it (PW26 line 800–803). The notation Hopf(X, Y) is introduced in §3.2 (PW26 line 805), not §3.1 as line 421 says; §3.1 is where the existence and uniqueness references are listed, as line 423 correctly says. Cite "§3.2, the display after (3.1)" and "Hopf(X, Y) of PW26 §3.2".

## C05 — The injectivity radius is attributed to HopfRinow Layer 2, which does not own it

7.2's *Needs* line (line 871) and the Dependencies of Layer 7 (line 943) cite "Completed/HopfRinow Layer 2: injectivity radius". HopfRinow's Layer 2 is normal neighbourhoods, the Gauss lemma and minimizing geodesics, and its own text says RiemannianGeometry R4.6 owns the cut locus and injectivity radius. The use itself is supported, since `TauCeti.Manifold.injectivityRadiusAt` exists at the pin (`TauCeti/Geometry/Manifold/Riemannian/Geodesic/InjectivityRadius/Basic.lean`); only the roadmap pointer is off. Cite RiemannianGeometry R4.6, or the declaration alone.

## C06 — 7.3 attributes an equation to HWZ26 that it does not display

"HWZ26 writes |∇u| = |df| there" (line 909): HWZ26 does not display this identity. It uses one symbol |∇u| for the square root of the density of (16) (p. 17) and for the norm of the two-valued form ∇u = ±v (§5.3, p. 20, and Theorem 5.19 (3)–(4)), which is where the factor √n is hidden. The mathematical point of the sentence is right (I computed density |df|²/n with the constant of (16)). Say "HWZ26 uses |∇u| for both".

## N01 — "Planned addition" and "yet" are process words; the addition should carry its inequality inline

The package stage will replace "the planned addition to CATZeroSpaces Layer 6" (2.3, Dependencies of Layer 2, the contracts) by a citation of the new unit; the next free id there is 6.4 (the layer ends at 6.3 and the supplier mentions no 6.4). Keep the four-point inequality written out in the unit, as the contract does now, rather than citing ContinuumRandomTrees §1.3 for it: ContinuumRandomTrees already refers to CATZeroSpaces Layer 1, so a citation in the other direction would close a loop. "No roadmap consumes these definitions yet" (line 951) is the other time-bound word.

## N02 — A Check of 4.1 leaves the section's standing hypothesis

"For N = ℝ^L, Q_u(v) = ∫|dv|²" (line 583) while 4.1 assumes N compact. A flat torus in ℝ^(2L), or the words "formally, for a totally geodesic N", would keep it inside.

## N03 — A suggested Check for 1.2

The definition sets e_ε = 0 off Ω_ε; on an incomplete Ω (the open unit disc) a one-line Check that the mass is unaffected, because each compactly supported φ lies in Ω_ε for small ε, would pin why the truncation is harmless.

## Verified sound

**Sources (11 texts read, 2 uncertified).** Sampled targets and what was found at the locator:

- 1.1: KS24 §2 p. 11 (E with ½, KS24 line 478); SS26 §2.2 p. 11 (SS26 line 503); JLS25 (1.1) p. 1 (line 33). Found.
- 1.2: HWZ26 §5.1 pp. 16–17, (16) with 1/(ω_(n−1) ε^(n−1)) (lines 719–750); the two HWZ26 slips the README records are there (lines 734, 751). Found.
- 2.1: KS24 (2.1) with Δ = d*d (lines 481–487); Wen16 (3.6) τ = d*∇du, p. 28 (line 1162); JLS25 p. 2 (line 54). Found.
- 2.2: KS24 p. 11 (line 513); SS26 Definition 2.3 (line 487); Wen16 Definition 3.10 p. 28 (line 1166). Found.
- 2.3: HWZ26 p. 17 and p. 22 (lines 751–754, 1064); PW26 §3.3 pp. 18–19; DDW98 Theorem 3.1 p. 6 (line 182). Found. KS93 §2.2 not read.
- 3.1: PW26 §3.2 p. 18; SS26 p. 11 (line 488). Found, with the slips of C04.
- 3.3: SS26 §1.1 pp. 2–3 (lines 72, 86–92: E_ρ(S) as the energy of the harmonic map, as the README says). Found.
- 4.1, 4.2: KS24 (2.3), V(u), ind_E, the display without "max", stable, locally stable, pp. 11–12 (lines 505–533). Found.
- 5.1: KS24 Definition 4.17 p. 48 (line 2332, with u⁻¹(S^k) = ∂M); KS24b §2.4 p. 16 (lines 687–692, the energy formula included). Found.
- 6.1: JLS25 (1.1)–(1.2); JL22 (1.2) p. 2 (lines 49–57). Found.
- 6.2: JLS25 §2.2.1 p. 11, V^T_τ, Theorem 2.7, Remark 2.8 (lines 626–658); energy class p. 2 (line 44). Found. Str85 not read.
- 7.1: HWZ26 (5) p. 7 (line 317); TW20 p. 1 (lines 19–25). Found.
- 7.2: HWZ26 Definition 3.1 p. 7 (lines 278–292), Example 3.2, p. 3 (lines 99–102). Found; hypotheses (i)–(iii) match.
- 7.3: HWZ26 Definition 5.3 p. 17 (line 772), Remark 5.13 (p. 19, line 864), Theorem 5.15 p. 20 (line 969); GS92 definition and Theorem 6.4 on printed p. 225 (lines 2147–2155). Found.

The author flagged no locator as unverified beyond the two uncertified works.

**Adversarial table** (sampled targets, the four statements of the Summary, the planned addition).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions: norms, energy | A = diag(2,1); id of S² | Hilbert–Schmidt 5, operator 4; e = 1, E = 4π | agree | none |
| Conventions: c_n | n = 1, 2, 3 | ½, 1/π, 3/(4π); equals 1/vol(Bⁿ); HWZ constant ½, 1/(2π), 1/(4π) | agree, coincide only at n = 1 | none |
| 1.1 scaling | g ↦ λ²g | ǀduǀ² × λ⁻², dv × λ^m, E × λ^(m−2) | agree | none |
| 1.2 density | linear A on ℝⁿ; id of ℝ²; n = 1 | c_n·ω_(n−1)ǀAǀ²/n = ǀAǀ²; 2; two-point formula with weight ½ | agree | none |
| 1.2 Lipschitz bound | id of ℝⁿ | e_ε ≤ c_n ω_(n−1) L² = nL², attained | agree | none |
| 1.3 torus | id of ℝ² over ℝ²/ℤ² | Riemannian e = 1, E_ρ = 1; metric density 2, ½·2·1 = 1 | agree | none |
| 1.3 leaf space | Φ = dw², p = 2 Re w and 2 Im w | density 4, E = 2‖Φ‖ for both; Hopf differentials +Φ and −Φ | value right, map mislabelled | C01 |
| 2.1 sphere formula | id of Sⁿ; u = x² on ℝ | Δx = −nx, ǀduǀ² = n, τ = 0; τ = 2, d*∇du = −2, Δ⁺u = −2 | agree | none |
| 2.1 conformal coordinate | g = λǀdzǀ² | D_z̄ u_z = ¼(∇_x u_x + ∇_y u_y) = (λ/4)τ | agree | none |
| 2.2 weak form | sphere; x/ǀxǀ on B³ | ∫⟨du,dφ⟩ = ∫ǀduǀ²⟨u,φ⟩; ǀduǀ² = 2/r², energy integral 8π, Δ(x/r) = −2x/r³ | agree | none |
| 2.3 interval Check | great-circle arc longer than π; constants | not minimizing; c = 0 allowed | agree | none |
| planned addition | a ≥ b, midpoint m | d(z,m) ≤ a − c/2; (a − c/2)² ≤ (a²+b²)/2 − c²/4 ⟺ (a − c)² ≤ b² | true; matches `TauCeti.IsCATZeroSpace` (midpoint CN form, pseudometric) | N01 |
| 3.1 Hopf differential | f = (ax, by); z + ½z̄; v ↦ Jv | ¼(a² − b²); ½ by both formulas; Φ(Jv) = −Φ(v) | agree | none |
| Summary 2 / 3.2 area | (2x, y) on the square; on ℂ | e = 5/2, φ = ¾, J = 2 = √(25/4 − 9/4); on ℂ Area = E = ∞, Φ ≠ 0 | equality case false for E = ∞ | R01 |
| 3.4 branch order | z^d; (z², z³) | d²ǀzǀ^(2(d−1)); ǀzǀ²(4 + 9ǀzǀ²) | agree | none |
| 4.1 second variation | S^k; equator with v = e₃ | ∫(ǀdvǀ² − ǀduǀ²ǀvǀ²) from both forms; −2π | agree | none |
| 4.2 identity of S² | Bochner with Ric = g | Q = ∫(ǀdαǀ² + ǀδαǀ² − 2ǀαǀ²), first 1-form eigenvalue 2, kernel 3 + 3 = 6 | agree | none |
| 4.3 stationarity | x/ǀxǀ; interval | S = x̂x̂ᵀ/r², divergence (4 − 4)x_i/r⁴ = 0, flux 0; ∫ǀu′ǀ²X′ = 0 with the stated sign | agree | none |
| Summary 4 / 5.1 | constant map; disc | constant: u⁻¹(S^k) = M; disc: λ = 1; E = ½∫λ | agree | none |
| 5.2 | id of Sⁿ; disc | −n, 0 (n+1 times), n+2; Steklov 0,1,1,2,2: one below 1 | agree; last Check misworded | C02 |
| 6.1 corotational | Q = 2 arctan r^k | rQ_r = k sin Q; energy 2πk·2 = 4πk | agree | none |
| 6.2 | t ↦ u(t) − u₀ | Hölder-½ bound from ∂_t u ∈ L²L² | agree | none |
| 7.2 | ±d Re z^(3/2) on ℂ×ℝ; ±dy on the Klein bottle | ǀvǀ² = (9/4)ǀzǀ, ball integral ≤ 3πr⁴, ε = 1; glide sends dy to −dy | agree; "non-trivial" needs "continuous" | C03 |
| 7.3 tripod | rays π/3, π, 5π/3 | Re z^(3/2) = 0 on each; ∇u = ±Re(z^(1/2)dz), ǀ∇uǀ² = ǀzǀ; with HWZ constant ǀdfǀ²/n | agree | C06 |
| Summary 1, 3 | as rows 2.1, 1.2, 7.3 | as above | agree | none |

**Supplier citations** (each opened on main).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 1.1 | SobolevMapsBetweenManifolds §4.1, §4.8, §5.1, §5.4, §10.4 | yes | yes | §5.1 is the operator norm, as said |
| 2.2, 4.1, 6.2 | SobolevMapsBetweenManifolds §9.2, §10.1 | yes | yes | §9.2 takes the nearest-point retraction from RiemannianGeometry R6 and proves dπ is the orthogonal projection |
| 1.1 | RiemannianGeometry/Surfaces §5.1 | yes | yes | conformal rescaling |
| 1.2, 2.1 | Completed/HopfRinow Layer 1 | yes | yes | exponential map |
| 7.2 | Completed/HopfRinow Layer 2 | yes | no | C05: owner is RiemannianGeometry R4.6 |
| 1.2, 4.3 | DifferentialGeometry Layer 3 | yes | yes | flows |
| 1.1, 2.1, 4.3, 5.1 | DifferentialGeometry 12.3, 12.4, 12.5 | yes | yes | items of its Layer 12 |
| 2.1, 4.1 | RiemannianGeometry R3, R5a | yes | yes | |
| 4.2, 5.2 | RiemannianGeometry R5c | yes | yes | bundle-valued symmetric Schrödinger operators, so the Jacobi operator of 4.2 is a case |
| 5.1, 5.2 | RiemannianGeometry R5e | yes | yes | weights ρ > 0, σ₀(ρ) = 0 |
| 1.3, 3.4 | RiemannianGeometry/MinimalSurfaces §6.3b, §6.3c, §6.3d | yes | yes | m ≥ 3, ρ on the deck group, as the Check of 1.3 says |
| 3.1, 3.3 | TeichmullerGeometry §0.1, §0.4, §1.2, §4.5 | yes | yes | §0.1 identifies K_X, its powers and H⁰(X, K_X^⊗2) |
| 3.1, 3.4 | PseudoholomorphicCurveAnalysis §2.4 | yes | yes | |
| 3.4 | Poincare3D §9.5 | yes | yes | branched minimal spheres in surface targets |
| 5.1 | PDE §3.2 | yes | yes | |
| 6.1 | SingularRicciFlows §5.1 | yes | yes | |
| 2.3, 7.3 | ContinuumRandomTrees §1.1, §1.3 | yes | yes | |
| 2.3 | CATZeroSpaces §1.1, §3.3 | yes | yes | the 1-Lipschitz statement is a proved remark there, as the contract says |

**Library declarations.** All 10 Mathlib and all 31 Tau Ceti names in the contracts exist at the pins. Opened in particular: `TauCeti.Manifold.dirichletEnergy` (no factor ½), `TauCeti.mapDirichletEnergyDensity` (half the squared Frobenius norm), `TauCeti.IsCATZeroSpace` (`TauCeti/Topology/MetricSpace/CATZero.lean`), `TauCeti.UniversalCover.loopDeckHom` and `deckFundamentalGroupEquiv_symm_op` (the inverse is as the Conventions say), `IsQuotientCoveringMap` (free action, so Γ is countable), `MeasureTheory.Measure.toSphere` (total mass dim · µ(ball)), `TauCeti.FlatKleinBottle` (glide z ↦ z̄ + 1, translation z ↦ z + i).

**Duplication and ownership.** Searched main and the open heads for the tension field, Korevaar–Schoen energy, Hopf differential, weakly and stationary harmonic maps, equivariant harmonic maps, free-boundary harmonic maps, the spectral and energy index, two-valued sections and ℤ/2 harmonic 1-forms: no roadmap defines them. The only neighbours are the ones the README cites (MinimalSurfaces §6.3b, Poincare3D §9.5, SingularRicciFlows §5.1). The planned addition is not a target anywhere: CATZeroSpaces has it as a remark in the Examples of Layer 1, and ContinuumRandomTrees refers to that remark.

Overlap check: read MinimalSurfaces, Surfaces, RiemannianGeometry (main), and PositiveMass, Varifolds, Yamabe, ManifoldOptimization (open, by search); shared object: branched minimal immersions, owner MinimalSurfaces §6.3b for m ≥ 3 and Poincare3D §9.5 for spheres in surfaces, cited as such by 3.4, which owns only the remaining cases.

**Supplier order.** Output of the dependency check: "HarmonicMapsDictionary is not in the merge order yet; checked as if placed after FluidInterfacesAndBoundaryLayersDictionary" and "depcheck: 36 roadmaps, 140 edges, 0 problem(s)". No UPWARD or CYCLE line. All eleven supplier roadmaps are on main.

**Organisation.** The layers follow the dependency lines (energies, then tension, then surface notions, then variations); no layer is named after a source's section.

Source independence: 16 passages compared with 11 sources, none shared; largest share HWZ26, 23 of 123 locators; contents compared with HWZ26: independent (its §3 and §5 feed 7.2, 1.2, 2.3 and 7.3, in a different order and split).

Research link: The targets are the vocabulary of Karpukhin–Stern (2024) on harmonic maps and eigenvalue optimisation, Sagman–Smillie (2026) on unstable minimal surfaces, He–Wentworth–Zhang (2026) on ℤ/2 harmonic 1-forms, Pan–Wolf (2026) and Jendrej–Lawrie–Schlag (2025); it rests on the README's consumer list and those texts.

Downstream use: HWZ26 Theorem 5.15, 6 clauses: universal cover and π₁-action → 1.3; complete ℝ-tree → ContinuumRandomTrees §1.1; equivariant harmonic map → 2.3; ℤ/2 harmonic 1-form → 7.2; pull-back of two-valued forms → 7.1; ∇u on R(u) → 7.3; comparison on the part of R(u) over Z → no clause yet (C03).

Downstream use: KS24 main existence statement, 5 clauses: W^(1,2) map into compact N ⊂ ℝ^L → Conventions; weakly harmonic → 2.2; stationary → 4.3; ind_E ≤ ℓ + 1 → 4.2; dimension of the singular set → Mathlib `dimH`.

Downstream use: SS26 instability statement, 4 clauses: ρ-equivariant map → 1.3; minimal → 3.4; area → 3.2; unstable for area → MinimalSurfaces §6.3c–d.

## Not verifiable

- KS93 (Theorem 1.10, §2.2) and Str85 (Theorem 4.1): uncertified, no text; cited by locator only, and the README states their content from HWZ26 and JLS25, which I read.
- PW26: parts of the extraction are OCR; (3.4) reads as E = 2‖Φ‖ = 2 Ext and I relied on that reading.
- Elaboration: not available in this lane, and a design has no `Suggested.lean`; the one-tactic probe and the `#check` comparison were not run.
- DifferentialGeometry 12.3–12.5: I confirmed the items exist and their subjects, not every clause.

## Source issues

- **Error** in HWZ26 at (16), p. 16: the approximate density is normalised by the area of the unit sphere, giving ǀdfǀ²/n for u = ι ∘ f; it should carry the factor n for ǀ∇uǀ to be the norm of ∇u = ±df used in §5.3; affects nothing.
- **Misprint** in HWZ26 at §5.1, p. 16: the supremum is over test functions on M; it should be over test functions on Ω; affects nothing.
- **Misprint** in HWZ26 at §5.1, p. 17: harmonic maps are introduced for maps into ℝ; it should be maps into X; affects nothing.
- **Misprint** in KS24 at §2, p. 12: the display for the index on a domain is a set of dimensions; it should be the maximum of that set; affects nothing.
- **Misprint** in KS24 at §2, p. 11: sections of the pull-back bundle are required to lie in the tangent space at du(x); it should be at u(x); affects nothing.

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "e94b9f173df5c7d49e3f8055e538b1ccc561c2af", "job": "REV-DESIGN-HarmonicMapsDictionary", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
