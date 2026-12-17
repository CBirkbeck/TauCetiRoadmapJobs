<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37172#issuecomment-7802574345 -->
Review (claude) of 0d788a3

Verdict: accepted

**Source independence:** 15 sections compared with 24 files of AAC26 and with §2.4.2 and two lemmas of KL97, and 9 Lean declarations compared with the source's declarations; none shared beyond formulas the mathematics forces (AAC26 is Lean code without prose); largest share AAC26, 30 of 32 locator lines; contents compared with AAC26's folders: independent (CAT0Geometry serves Layers 1–5, 9 and 10, L2Filtrations Layers 7–9, FiniteMassSystems Layers 8–10, MetricUltralimits Layer 6; the order 1 → 2, 1 → 3 → 4, 7 → 8, 7 → 9, 7 → 10 is forced by the needs lines of 2.1, 3.1, 4.1, 8.1, 9.1 and 10.1, and Layers 5 and 6 are leaves).

**Research link:** the statements are those of AAC26 (Alpöge, Anonymous, Claude; readable edition by Sutherland, 2026), an unrefereed machine-written Lean development. Refereed counterparts: ultralimits of CAT(κ) spaces (Kleiner–Leeb 1997, Lemmas 2.4.2 and 2.4.4) for 6.2–6.3, and Harder–Narasimhan filtrations for 10.3. Rests on the README and both texts.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: the one finding of the first round (the overview's ultralimit headline without the hypothesis on base points) is repaired, the three small corrections are applied, and nothing new blocks. `Suggested.lean` elaborates at the pins with `sorry` as its only warning, none of its 19 sorried theorems closes under the one-tactic probe, the 15 sampled sections agree with the 24 source files they name, and every supplier section and library declaration resolves where it is cited. There is one small correction (how 2.3(b) relates to the fixed point theorem of CATZeroSpaces 4.2) and one format note, neither blocking.

Source independence: 15 sections compared with 24 files of AAC26 and with §2.4.2 and two lemmas of KL97, and 9 Lean declarations compared with the source's declarations; none shared beyond formulas the mathematics forces (AAC26 is Lean code without prose); largest share AAC26, 30 of 32 locator lines; contents compared with AAC26's folders: independent (CAT0Geometry serves Layers 1–5, 9 and 10, L2Filtrations Layers 7–9, FiniteMassSystems Layers 8–10, MetricUltralimits Layer 6; the order 1 → 2, 1 → 3 → 4, 7 → 8, 7 → 9, 7 → 10 is forced by the needs lines of 2.1, 3.1, 4.1, 8.1, 9.1 and 10.1, and Layers 5 and 6 are leaves).

Research link: the statements are those of AAC26 (Alpöge, Anonymous, Claude; readable edition by Sutherland, 2026), an unrefereed machine-written Lean development. Refereed counterparts: ultralimits of CAT(κ) spaces (Kleiner–Leeb 1997, Lemmas 2.4.2 and 2.4.4) for 6.2–6.3, and Harder–Narasimhan filtrations for 10.3. Rests on the README and both texts.

## The findings of the first round

- **F01 (P2), the overview's ultralimit headline: repaired.** The second headline bullet now reads "… rescaled ultralimits of Hadamard spaces are Hadamard, with coordinatewise geodesic points; if the factors carry cone structures and the base points are their cone points, coordinatewise scaling is a cone structure on the ultralimit, with coordinatewise box sums." This is 6.3(b) with its hypothesis o_i = 0_i. Recomputed on the instance that refuted the old sentence (X_i = ℝ, s_i = 1, o_i = i, a nonprincipal ultrafilter on ℕ): the hypothesis fails there, as it must, since x_i = i is admissible while 2·x_i = 2i and the cone points 0_i are at distance i from o_i. The other occurrences of "coordinatewise" (6.1(a), 6.3 and its Checks, the docstring of `exists_isConeStructure_separationQuotient`) carry the hypothesis or need none.
- **C01, formal statements coinciding with the source's: repaired.** `sum_dist_sq_compl_le` is now indexed by subsets, `∑ A, dist (v A) (v Aᶜ) ^ 2 ≤ ∑ A, ∑ k, dist (v A) (v (symmDiff A {k})) ^ 2`, against the source's Boolean vectors with `Function.update` (AAC26, SS/CAT0Geometry/DistLePow.lean, lines 30–32 of that file's text); `AdmissibleFamily` is the subtype cut out by `Filter.IsBoundedUnder (· ≤ ·)`. The README lines of 5.1 and 6.2 and the Mathlib contracts (`symmDiff`, `Filter.IsBoundedUnder`) follow, and both names exist at the pin (`Mathlib/Order/SymmDiff.lean`, `Mathlib/Order/Filter/Defs.lean`). The note on AAC26 in the manifest now names the two formulas that still read as the source's.
- **C02, the paragraph on downstream consumers: repaired.** It now says that LatticeSystemsWithRealScalingAndPlaces "is planned to treat shift lattices and their L² points … it would cite 1.1, 3.1, 4.1, 7.1 and 7.2", and that RealisationOfMatrixRankFunctionals "builds on the base alone, and it cites nothing here". Both hold: the target text of the first on the board lists exactly those five sections of this roadmap, and the design of the second has ContinuousRankLatticesAndFiltrations as its only roadmap supplier and names neither this roadmap nor CATZeroSpaces.
- **C03, the route of 2.3(b): repaired.** It now reads "Each g is an isometry and permutes the orbit, so g·c is again a circumcentre of it, and g·c = c by the uniqueness in CATZeroSpaces 4.1." The needs line, the Layer 2 dependencies and the contract line cite 4.1 only. See C01 below for what the change left behind in the Scope.
- **N01, the name `existsUnique_canonicalFiltration`: kept by the author, with a reason** (the statement implies `∃!`, and the accepted plan uses the name). A matter of taste; not raised again.

## C01 — Section 2.3(b) contains the fixed point theorem of CATZeroSpaces 4.2 and no longer says so, while the Scope still lists 4.2 as "used here"

A reader of 2.3(b) cannot tell that its existence half is a theorem CATZeroSpaces already states, and a reader of the Scope looks in vain for the section that uses 4.2. CATZeroSpaces 4.2 on main reads: a group acting by isometries on a complete CAT(0) metric space with a bounded orbit has a fixed point. Section 2.3(b) assumes d(g·x, x) ≤ r for every g, which is a bounded orbit with its bound named, and concludes a fixed point q with d(q, x) ≤ r lying in every closed convex set that contains the orbit: the same theorem with two additions. Since the repair of its route, 2.3 cites 4.1 only (needs line, Layer 2 dependencies, supplier contracts), but the Scope still has "circumcentres and the fixed point theorem (4.1–4.2)" under "Stated elsewhere and used here, not restated".

The smallest change: one clause in 2.3(b), for example "The existence of a fixed point is CATZeroSpaces 4.2; new here are the bound d(q, x) ≤ r and the location in every closed convex set containing the orbit", and 4.2 in the needs line and the contract as the statement refined. The route may stay as it is.

## N01 — Two needs lines omit sections their own text uses

The statement of 7.2(b) uses the box sum, which 4.2 defines, while its needs line and the Layer 7 dependencies list 4.1 and not 4.2; the route of 4.6 uses 4.1(b) and 4.2(d), and its needs line lists 4.4 and 4.5 only. No order changes (4.5 and 7.3 already need both).

## Supplier citations

One row per citation of the sections the repair changed, then the rest, resolved again at the present heads.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.3 | CATZeroSpaces 4.1 | yes (main) | yes | `existsUnique_circumcenter`: a nonempty bounded set of a complete CAT(0) metric space has exactly one circumcentre; the route uses the uniqueness for g·c |
| 2.3 | CATZeroSpaces 3.3 | yes (main) | yes | nearest points in complete convex sets; the remark that they move by at most the distance of the points projected, with no completeness |
| 1.2, 6.3 | CATZeroSpaces 1.1 | yes (main) | yes | on a complete pseudometric space, CN points for all pairs give CAT(0) |
| 4.1, 5.1, 5.3 | CATZeroSpaces 1.3 | yes (main) | yes | Reshetnyak on CAT(0) pseudometric spaces; quadrilateral inequality for geodesic CAT(0) spaces; ultrametric spaces in its Checks |
| 2.1, 4.2, 4.3, 6.3 | CATZeroSpaces 2.1 | yes (main) | yes | Busemann convexity on pseudometric spaces, t ∈ [0, 1] |
| 2.1, 5.3 | CATZeroSpaces 3.1 | yes (main) | yes | `IsGeodesicallyConvexSet`; the restated body in the Lean file is the same condition |
| 2.2, 5.2 | CATZeroSpaces 3.2 | yes (main) | yes | variance inequality for a minimiser on a geodesically convex subset of a geodesic space, every real c, no completeness; existence on complete sets |
| 2.2 | CATZeroSpaces 3.4 | yes (main) | yes | `sum_mul_dist_le_of_isMinOn`, with total weight 1 |
| 6.1 | CATZeroSpaces 6.1 | yes (main) | yes | binary L² product and convex subsets |
| 6.1 | LengthSpacesAndPointedLimitsDictionary 2.1 | yes (open head; a new roadmap, earlier in the merge order) | yes | copy of X with metric c·d, dilation of ratio c, complete exactly when X is |
| 6.2 (Check) | ContinuousRankLatticesAndFiltrations 11.4 | yes (open head; a new roadmap, earlier in the merge order) | yes | total ranks bounded on a member of the ultrafilter |
| 7.1, 7.2 | base 3.3, 4.4, 5.1, 6.2, 6.4, 7.1, 7.2, 8.3 | yes | yes | 0·x = const_0 in 3.3(b); M(x, x ∗ y) = M(x, x) + M(x, y) in 7.2(c); 8.3 for finite-step x, y and every z |
| 8.1, 8.2 | base 1.3, 3.1, 3.3, 3.4, 4.2, 4.3, 4.4, 5.1, 10.3, 12.1 | yes | yes | 3.4 with C ≥ 0 and f(⊥) = ⊥; 12.1: rank-preserving morphisms commute with meets and keep the mass |
| 9.1, 9.2 | base 1.3, 4.2, 4.3, 7.1, 8.1 | yes | yes | 4.3(e): slice measures increase with S, so σ_(x,S) ≤ μ_x; 8.1(a)–(c) |
| 10.1–10.3 | base 1.3, 3.1, 3.2, 4.4, 8.1 | yes | yes | finite-step means finitely many values (3.2) |
| Downstream consumers | SlopesOfHermitianVectorBundles §§3.1–3.3; DiophantineApproximationAndTranscendence §2.5 | yes (main) | yes | consumers and comparisons, no supply edge |

"base" is ContinuousRankLatticesAndFiltrations at the head of its open pull request. Its ten definitions restated in `Suggested.lean` were compared with its Lean file mechanically: all ten bodies are identical, in a different namespace, so no fully qualified name is shared.

Dependency check, as printed: `depcheck: 39 roadmaps, 146 edges, 0 problem(s)`. No UPWARD, CYCLE or moved line.

Overlap check: read CATZeroSpaces, OptimalTransport, SlopesOfHermitianVectorBundles, InjectiveMetricSpacesAndTightSpans, HigherTeichmullerTheoryDictionary, CoarseGeometryOfGroupsDictionary and LengthSpacesAndPointedLimitsDictionary; nothing shared. CATZeroSpaces owns the CAT(0) theory cited here and names the boundary at infinity and laws of large numbers as untreated; LengthSpacesAndPointedLimitsDictionary owns rescaled spaces (cited), the Euclidean cone and asymptotic cones as pointed Gromov–Hausdorff limits, and has no ultralimit carrier; SlopesOfHermitianVectorBundles owns the Harder–Narasimhan filtration of Hermitian bundles, which 10.3 names as a comparison. No open pull request changes this roadmap, drops an id it cites, or adds an id it adds. A search of the roadmaps on main and at the open heads for metric ultralimits, Enflo type, inductive means, squared Busemann limits and metric cone structures found no second owner.

## Adversarial table

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Summary, ultralimit cone clause (repaired) | ℝ, s_i = 1, o_i = i; ℝ, s_i = 1/i, o_i = 0 | o_i = i: hypothesis fails, d(2i, i) = i unbounded; o_i = 0: [x] ⊞ [y] = [(x_i + y_i)] | true with the clause | none |
| 1.1(a), `existsUnique_isGeodesicPoint` | uniqueness route; t = 0; x = y | z = x, y give d(x, p′)² ≤ t²D², d(y, p′)² ≤ (1 − t)²D²; then (1 − t)t²D² + t(1 − t)²D² − t(1 − t)D² = 0 | true | none |
| 1.1(d), `IsGeodesicPoint.map` | tripod, one leg collapsed, t = 1/4 | d(x, y) = 2, d(fx, fy) = 1; f(p) = o, p_(1/4)(o, y) at 1/4 | distance hypothesis needed | none |
| 2.2 (sampled) | tripod, weights 1/3; C containing the points | G(o) = 1, at distance s: (3 + 2s + 3s²)/3 > 1; G(proj_C b) ≤ G(b) | true; source has (a) and (b) for isometries | none |
| 2.3 (sampled), new route step of (b) | reflection of ℝ, x = 3, r = 6; ℤ acting on ℝ | orbit {±3}, circumcentre 0, radius 3 ≤ 6, g·0 = 0; no bound, no fixed point; (c): average of d(q, g·y)² over G is d(q, y)² for fixed q | true | C01 (relation to CATZeroSpaces 4.2) |
| 3.1(c) | γ(t) = 2t on ℝ; time 1/t in 1.1(a) | f_t(n) = (4nt − n²)/(2t) → 2n; bound (1 − 1/t)·d(n, γ0)² + c² − 2f_t(n) | true | none |
| 4.1 (sampled), `basedPairing_smul_smul` | sup-norm plane, x = (1, 0), y = (1, 1), a = 1/2; a > 1; Reshetnyak for (z, 0, x, y) | ⟨x, y⟩ = 1/2, ⟨x/2, y⟩ = 1/8 ≠ 1/4; in CAT(0): ⟨a·x, y⟩ ≥ a⟨x, y⟩ and, applied to (y, a·x), ≤; ⟨z, y⟩ − ⟨z, x⟩ ≤ ‖z‖·d(x, y) | true; CAT(0) needed | none |
| 4.2 (sampled), `basedPairing_add_le` | tripod cone, x, y at 1, 2, z at 1 on the third leg; route of (a), (c) | midpoint at 1/2 on y's leg, x ⊞ y at 1; 1 = 1 + 4 − 4; −3 ≤ −1; d(2m, x)² = 2‖m‖² − ‖x‖² + d²/2 gives 4‖m‖² = 2‖x‖² + 2‖y‖² − d²; d(x, w)² ≤ t²d² | true | none |
| 4.3(b) | tripod cone, x, y, v at 1 on three legs | distance 2(1 − t) for t ≤ 1, then 0; factor (1 − τ)/(1 − σ) times 1/(1 − τ) | true | none |
| 4.4 (sampled), `IsFlatSet` | two legs; whole tripod; (0, ∞) ⊆ ℝ | two legs ≅ ℝ; x ⊞ y = 0 but ⟨z, x⟩ + ⟨z, y⟩ = −2; lacks 0; (b): all z-terms cancel, leaving d(x, y)² | true | none |
| 4.5(b), (c), `boxSum_isometry_of_opposite` | tripod, x, x′ on legs 1, 2, z on leg 3 at s; cancellation | g(z) = −2s; ‖u ⊞ x′‖² = ‖z‖² + 2g(z); ⟨u, x′ ⊞ y′⟩ = −‖x‖² − 2⟨x, y⟩ − ‖y‖² = −‖u‖² | true | none |
| 4.6, `exists_isFlatSet_of_compatible` | J empty; legs (1, 2) and (1, 3) | {0} is flat; g(y′) = −2 ≠ 0, not compatible; scaling uses 4.1(b), 4.2(d) | true | N01 |
| 5.1, `sum_dist_sq_compl_le` | q = 0, 1, 2; ℓ¹ square; three-point ultrametric; induction step | 0 ≤ 0; 2d² = 2d²; 8 = 8; 16 > 8; 2 ≤ 8; diagonals of the q + 1 cube ≤ two q-cube diagonal sums plus last-coordinate edges, each counted twice | true | none |
| 5.2 (sampled), `sum_prod_mul_dist_sq_le` | recursion; ℝ, z = (0, 1); reflection, y = 3 | a_(k+1) ≤ (1 − t)²a_k + t²V, t = 1/(k + 2), gives V/(k + 2); 1/8 = V/2; 9/2 = 9/2 | true without completeness | none |
| 5.3 (sampled), `infDist_sq_le_add_of_nearest_mem` | lemma; axes, y = (a, e); two-point B, y = (3, 1) | quadrilateral for (u, p, p′, v) plus Pythagoras at v: d(u, p′)² ≤ d(u, p)² + d(u, v)²; a² + e² both sides; 10 = 1 + 9 | true | none |
| 6.2(b), `AdmissibleFamily`, `exists_pseudoMetricSpace_admissibleFamily` | ℚ along a principal and a nonprincipal ultrafilter; x_i = i, i² with s_i = 1/i; diagonal choice | ℚ, ℝ; values 1 (admissible) and i (not); abs(s_i)·d(u^n_i, v_i) ≤ 2^(1−n) on B_n in both cases; a non-`CountableInterFilter` ultrafilter has members with empty intersection | true | none |
| 6.3 (sampled) and its Lean forms | o_i = 0, s_i = 1/i on ℝⁿ; o_i = i; s = 0 | ℝⁿ with +; cone clause fails as above; one point; the 1.1(a) inequality times s_i² passes to the limit at every class | true | none |
| 7.1 | two lines in K², z = 1_(ℓ₃) | d(x, m)² = 1/4; CN slack M(z, w) − M(z, x) − M(z, y) = 1/2 = m(z) | true | none |
| 7.2 (sampled), 7.3 (sampled), Lean forms | two lines; const_0 ∗ const_0; total rank 0; X = ω, Y = ω² | ‖1_ℓ‖² = 1/2, d² = 1, ⊞ = const_1 of norm² 1; const_0; one point; 1/3 + 1/4 on both sides | true | none |
| 8.2 (sampled) | three-point measure algebra into K³; doubling map; (c) | d² drops from 2/3 to 0, pairing rises 1/3 → 2/3; d² = 2 ↦ 4 = C·2; rel′ = rel forces f(u) ≤ f(v) ⇒ u ≤ v, and val′(f u ⊔ f v) = val(u ⊔ v) | true | none |
| 9.1(a), `supConv_eq_constFiltration_zero_iff` | x = 1_ℓ, x′ = shift_(−1)(1_(ℓ′)); x = x′ = const_0 | ν = (δ_(1,−1) + δ_(0,0))/2; ν = val(⊤)·δ_(0,0) | true | none |
| 9.2 (sampled), `integral_mul_add_integral_mul_eq_zero_iff` | S = ℓ, ℓ′, ℓ″; x = x′ = const_0 | D = 0, 0, −1/2; join at a = 1/2 gives 0 ≠ ℓ″; non-atoms a ≠ 0 give z_b = z_b; integrand continuous at non-atoms since σ_(x,S) ≤ μ_x | true | none |
| 9.3 (sampled) | one pair in K²; a third line | const_1 ∈ K, so 1_(ℓ′) ∈ K; ⟨1_ℓ, const_1⟩ = 1/2 = 1/2 + 0; D(ℓ″) = −1/2 | true | none |
| 10.1 (sampled) | x = 1_ℓ, a = 1/2 and a = 1 | values 0, 1/4, −1/4, 0; at the atom 0, 0, −1/2, −1/2 with maximisers 0 and ℓ | true; source has the inequality and S ≤ x_a | none |
| 10.2 | deg = 0; chain with deg(1) = 0; near-maximisers | f = max(0, −a·val(⊤)); sup 1 not attained; η·rd(S, T) ≤ f(a − η) + f(a + η) − 2f(a) + 2ε | true | none |
| 10.3 (sampled), `existsUnique_canonicalFiltration`, `degreeIntegral_le_mul_of_canonical` | rank-two example; P = {0, K²}; const_(±1); the step filtration y of the route | h jumps at ∓2, m(h) = 0, ⟨1_(ℓ₀), h⟩ = 1, ⟨1_ℓ, h⟩ = −1, ‖h‖ = 2; h′ excluded only by "values in P"; ±deg(⊤) ≤ B·val(⊤)^(1/2); ID_deg(y) ≥ δ²·Σ(2j − 1)·val(h_(jδ)) + mirror = ‖y‖², so ‖y‖ ≤ max(B, 0) | true; the bound max(B, 0) improves the source's abs(B) | none |
| 10.4 | chain with −∞ on [1/2, 1) | sup of F_0 is 1/2, not attained | true | none |

## Verified sound

- **Elaboration.** `lake env lean` on `packages/ContinuousRankLatticesAndFiltrationsPartII/Suggested.lean` at the pins: 19 warnings, all "declaration uses `sorry`", no error. No `set_option`, no sorried definition, `theorem` throughout, one module docstring, layer comments in README order, no `variable` block, so every binder is in its own signature; the elaborated types of all 42 declarations were read against the README statements, and none differs.
- **One-tactic probe, all 19 sorried theorems.** Each `sorry` was replaced by `first | rfl | (intros; rfl) | (simp; done) | (intros; simp_all; done) | infer_instance | tauto | (intros; exact?)` on a copy: none closed. No declaration restates a definition, mirrors a Check or computes a value.
- **Headlines.** The four bullets of the Summary give 19 statements (1.1(a), (d); 4.1(b), 4.2(b), 4.5(b), 4.6; 5.1, 5.2, 5.3; 6.2(a), 6.3(a), (b); 7.2(a), (b), 7.3; 9.1(a), 9.2(a)–(b); 10.3(b)–(c) and the converse). Each is in the Lean file with the README's hypotheses, and the docstring's list matches.
- **Names.** All 42 declarations are named in the README, and every backticked name the README gives as its own is declared. All 20 Tau Ceti and 28 Mathlib names of the two contract lists were opened at the pins in the files named, among them `TauCeti.IsCATZeroSpace` (a geodesic space with the CN inequality at every metric midpoint, on a pseudometric space, no completeness), `TauCeti.IsGeodesicSegment.dist_sq_le`, `TauCeti.IsGeodesicSegment.eqOn_of_isCATZeroSpace` (metric spaces), `TauCeti.busemann` (the supremum of t − d(γ t, x)), `TauCeti.convexAlongGeodesics_dist_sq`, `TauCeti.isFrechetBarycenter_sum_smul_dirac_iff`, `TauCeti.subsingleton_frechetBarycenters_two`, `PiLp.dist_eq_sum` (for `0 < p.toReal`), `PiLp.completeSpace`, `isometry_smul` (a field of `IsIsometricSMul`).
- **Duplication by object.** Tau Ceti's CAT(0) files (`TauCeti/Topology/MetricSpace/CATZero.lean`, `CATZero/Geodesic.lean`, `CATZero/Contractible.lean`, `Busemann.lean`, the `FrechetMean` folder) state none of the 19 theorems. Neither pinned library has a metric ultralimit, a metric cone structure, Enflo type or inductive means; Mathlib's two `AsymptoticCone` files are about recession cones of sets in vector spaces.
- **Sources, the seeded sample.** For 2.2, 2.3, 4.1, 4.2, 4.4, 5.2, 5.3, 6.3, 7.2, 7.3, 8.2, 9.2, 9.3, 10.1 and 10.3, the 24 files named in their source lines were read and their declarations set beside the statements. Each file exists and has what its line says, and each clause on what is the README's own is accurate: 4.4(b), (c) are not in the source, which has the definition and associativity; 5.2 is there in the group-orbit form; 5.3 as the lemma and the family form; 6.3(b) with base points 0; 7.3 for finite-step x, y; 10.1 as the inequality with S ≤ x_a in the equality case; 10.3 as existence with the first two properties and ‖h‖ ≤ abs(B). KL97: §2.4.2 opens on printed page 131 and Lemmas 2.4.2 and 2.4.4 stand on printed page 132 (running head), for nonprincipal ultrafilters on ℕ.
- **Record and form.** No machine path, pull-request number, date or process word in the README, the Lean file or the manifest; no supplier gap; `additions.json` is empty; both cited works are in the manifest.
- Downstream use: the cone theorem (7.2), 6 clauses: continuous rank lattice → base 1.1 (`IsContinuousRankLattice`); L² filtrations → base 3.1; the distance → base 5.1, 5.3 (`filtrationDist`, with a metric binder tied to it, as the base does); Hadamard → 1.2 with base 6.2, 6.4 and 7.1(c); cone structure with const_0 and dilation → 4.1 with base 3.3; ⊞ = ∗ and pairing = M → 7.1(a), 1.1(b), 4.2, base 5.1(c). Stated as `isCATZeroSpace_squareIntegrableFiltration` and `exists_isConeStructure_squareIntegrableFiltration`; both elaborate, and need no hypothesis the README lacks.
- Downstream use: the canonical filtration (10.3), 7 clauses: sublattice P with ⊥, ⊤ → Mathlib `Sublattice`; supermodular on P → base Conventions; closed → 10.2 (`IsClosedDegree`); ID_deg → base Layer 8 (`degreeIntegral`, meaningful because deg(⊥) = 0 is a hypothesis); finite-step y → base 3.2; pairing with 1_S → 7.2 (`filtrationPairing`, `oneStepFiltration`); existence, uniqueness, bound → 10.1, 10.2, 10.3. Stated as `existsUnique_canonicalFiltration`, which elaborates.

## Not verifiable

- The source files of the sections outside this round's sample and the first round's (4.3, 4.5, 5.1 beyond `DistLePow.lean`, 8.1, 9.1, 10.4) were not opened.
- The text of LatticeSystemsWithRealScalingAndPlaces beyond its target on the board: no design exists yet, so the Downstream consumers sentence is checked against the target only.
- Ownership against open pull requests was checked by searching their heads for the objects, not by reading each of them.

Automatic checks set aside as false positives: the four names `IsConeStructure.basedPairing_smul_smul`, `IsConeStructure.basedPairing_add_le`, `IsConeStructure.boxSum_isometry_of_opposite` and `IsConeStructure.exists_isFlatSet_of_compatible`, reported as found nowhere, are this roadmap's own and `Suggested.lean` declares them; a declaration "of" reported in the Lean file is a word of a docstring.

## Source issues

- none

## For the human reviewers

- **Scope.** The main source, AAC26, is an unrefereed machine-written Lean development (30 of 32 locator lines). Refereed counterparts exist only for 6.2–6.3 (KL97) and, in finite rank, for 10.3 (Harder–Narasimhan theory).
- **Licence.** `sources.toml` records AAC26 under the class "author-page" for a raw GitHub URL of the edition's repository (AndrewVSutherland/alpoge-anon-claude, recorded as Apache-2.0).
- **Licence.** `exists_isFlatSet_of_compatible` and `existsUnique_canonicalFiltration` have the hypotheses and conjuncts of AAC26's SS/FiniteMassSystems/ExistsTopComapBound.lean and SS/CAT0Geometry/FilterEqLim.lean in the same order, with different carriers and names.
- **Scope.** The base roadmap's Scope hands "ultralimits of filtrations" to this roadmap; what is stated here is the ultralimit of Hadamard cones (6.3(b)), with no comparison to 𝔉 of the ultraproduct lattice of base 11.4.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "0d788a3c852e23407225cc870f14214197236627", "job": "REV-PKG-ContinuousRankLatticesAndFiltrationsPartII~2", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
