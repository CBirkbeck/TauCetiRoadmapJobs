<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37172#issuecomment-7803451352 -->
Red team round 1 pass b (claude) of 0d788a3

Verdict: accepted

**Source independence:** 9 passages compared with 2 sources, none shared; largest share AAC26, 72 of 75 locators; contents compared with AAC26 (its folder structure): independent.

**Research link:** Layers 7–10 state, for continuous rank lattices, the Hadamard cone of L² filtrations and the canonical filtration that AAC26 (Alpöge, Anonymous, Claude; readable edition Sutherland, 2026, unrefereed) builds; Layer 6 extends Kleiner–Leeb 1997, Lemmas 2.4.2 and 2.4.4; 10.3 extends Harder–Narasimhan filtrations. Rests on the README and both sources.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

No finding (P1 or P2). One small correction and two format notes, none blocking. Every line of `packages/ContinuousRankLatticesAndFiltrationsPartII/README.md` (1324 lines) and of `Suggested.lean` (460 lines) was read; every statement, Check and route step listed in the tables below was recomputed.

## C01 — The Sources paragraph attributes to AAC26 a term and a class shape its files do not have

A reader who searches the source for "box sum" or for the symbol ⊞ finds neither, and one who opens its CAT(0) class finds no chosen midpoint in it. In the Conventions, under Sources (README lines 49–50), the README says that "the terms geodesic point, box sum (with its symbol ⊞) and opposite are the source's" and that the source's "own CAT(0) class bundles completeness and a chosen midpoint". In SS/CAT0Geometry/RadialMetricAction.lean the operation is `box` with the infix `⊞₂` (the declarations after the class at AAC26 line 17 of that file), and the phrase "box sum" occurs in none of the cached files of the repository (searched in all of them). In SS/CAT0Geometry/IsCompleteCAT0.lean (AAC26 lines 17–19 of that file) the class extends `CompleteSpace` by the *existence* of a point satisfying the CN inequality for each pair; the midpoint is chosen afterwards, in SS/CAT0Geometry/IsClosedConvexNonempty.lean (lines 24–25), outside the class. "Geodesic point" and "opposite" are indeed the source's (`geodesicPoint`, `IsOpposite`).

Smallest change: "the terms geodesic point, box (here: box sum, written ⊞ where the source writes ⊞₂) and opposite are the source's", and "its own CAT(0) class bundles completeness and the existence of CN points". The version note of AAC26 in `sources.toml` repeats the first phrase and would take the same wording.

## N01 — Two needs lines omit sections their routes cite

The route of 4.6 cites 4.2(d) and 4.1(b) directly (line 481) while its needs line lists 4.4 and 4.5 only; 7.2(a) calls (𝔉(L), d) a metric space, which is base 5.3 (named in the layer's opening line 722), while its needs line lists base 5.1 but not 5.3. Both are reachable transitively; adding them makes the lines complete.

## N02 — "where the first step costs nothing" in the route of 10.3(b) is unclear

In "The upper bound on P" (line 1105) the first step contributes a_0·(val(S) − val(S ⊓ h_(a_0))), which is the upper-sum term of ∫ t dσ_(h,S) over (−∞, a_0) and is ≤ 0 for a_0 < 0. Saying that would tell the reader whether the term is kept (it is the term of the Riemann–Stieltjes sum) or dropped.

## Supplier citations

All sections are new, so every cross-roadmap item of every needs line was opened: CATZeroSpaces on main (and at the head of the open revision that touches it, whose section list is identical), LengthSpacesAndPointedLimitsDictionary and ContinuousRankLatticesAndFiltrations ("base") at the heads of their open pull requests.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.2 | CATZeroSpaces 1.1 | yes | yes | (ii) ⇒ (i) on a complete pseudometric space: CN points for all pairs give CAT(0) |
| 2.1 | CATZeroSpaces 2.1 | yes | yes | Busemann convexity, pseudometric CAT(0), t ∈ [0, 1] |
| 2.1 | CATZeroSpaces 3.1 | yes | yes | geodesically convex sets |
| 2.1 | CATZeroSpaces 3.3 | yes | yes | nearest point in a complete nonempty convex set of a CAT(0) metric space; Pythagoras with no completeness |
| 2.2 | CATZeroSpaces 3.2 | yes | yes | variance inequality for any real c on a geodesic space; existence for complete F, lower semicontinuous G, c > 0 |
| 2.2 | CATZeroSpaces 3.3 | yes | yes | the remark that nearest points move by at most d(y, y′) |
| 2.2 | CATZeroSpaces 3.4 | yes | yes | (Σw)·d(b, b′) ≤ Σ w_i d(x_i, x′_i), no completeness |
| 2.3 | CATZeroSpaces 3.3 | yes | yes | as for 2.2 |
| 2.3 | CATZeroSpaces 4.1 | yes | yes | unique circumcentre of a nonempty bounded set in a complete CAT(0) metric space |
| 4.1 | CATZeroSpaces 1.3 | yes | yes | Reshetnyak; instance (z, 0, x, y) recomputed |
| 4.2 | CATZeroSpaces 2.1 | yes | yes | at t = 1/2 |
| 4.3 | CATZeroSpaces 2.1, 3.3 | yes | yes | Busemann convexity for two segments ending at v; Pythagoras |
| 5.1 | CATZeroSpaces 1.3 | yes | yes | quadrilateral inequality in CAT(0) pseudometric spaces (⇒ direction) and, in its Checks, in ultrametric spaces |
| 5.2 | CATZeroSpaces 3.2 | yes | yes | variance inequality needs only a geodesic space and midpoint 1-strong convexity (Σ w = 1) |
| 5.3 | CATZeroSpaces 1.3, 3.1, 3.3 | yes | yes | quadrilateral inequality, convex sets, Pythagoras |
| 6.1 | CATZeroSpaces 6.1 | yes | yes | binary L² product and the remark on convex subsets, imported |
| 6.1 | LengthSpacesAndPointedLimitsDictionary 2.1 | yes (open head) | yes | `Rescaled c X`, dilation of ratio c, complete exactly when X is |
| 6.3 | CATZeroSpaces 1.1, 2.1 | yes | yes | as above |
| 7.1 | base 3.3, 4.4, 5.1 | yes (open head) | yes | dilation as reparametrisation; image measures; d² = M(x,x) + M(y,y) − 2M(x,y) in 5.1(c) |
| 7.1 | base 7.1, 7.2 | yes | yes | 7.2(a) commutativity; 7.2(c) both moment identities |
| 7.1 | base 8.3 | yes | yes | finite-step x, y and every L² filtration z |
| 7.2 | base 3.3, 4.4, 5.1 | yes | yes | 3.3(a) composition, 3.3(b) 0·x = const_0; 4.4 third bullet (a, b ≥ 0) |
| 7.2 | base 6.2, 6.4 | yes | yes | completeness; density of finite-step filtrations, 6.4(a) |
| 8.1 | base 3.3, 4.3, 4.4, 5.1 | yes | yes | 4.3(c) for the shift sandwich; 4.4 for (a) |
| 8.2 | base 1.3, 3.1, 3.4 | yes | yes | 3.4 covers both val-preserving maps (C = 1) and controlled maps |
| 8.2 | base 4.2, 5.1 | yes | yes | uniqueness of the joint rank measure; distance through rel |
| 8.2 | base 10.3, 12.1 | yes | yes | Sub(ι) as continuous rank lattices; rank-preserving morphisms preserve rel, meets and mass |
| 9.1 | base 4.2, 4.3, 7.1 | yes | yes | 4.3(a), (d); μ_(x∗y) as the image under s + t |
| 9.2 | base 1.3, 4.3, 8.1 | yes | yes | 8.1(a) supermodularity, (b) layer cake and M(z, x) = ID_deg(z), (c) Hölder bound; 4.3(e) slices |
| 10.1 | base 3.2, 4.4, 8.1 | yes | yes | shift as reparametrisation; 8.1(b) |
| 10.2 | base 1.3 | yes | yes | directed joins and codirected meets as rank-distance limits |
| 10.3 | base 1.3, 3.1, 3.2, 8.1 | yes | yes | conditions (5)–(6); finite-step = finitely many values; 8.1(b), (c) |

The two sections named under Downstream consumers as comparisons exist on main and state what is said of them: SlopesOfHermitianVectorBundles §§3.1–3.3 (Harder–Narasimhan steps, filtration, polygon) and DiophantineApproximationAndTranscendence §2.5 (a supermodular subspace weight and its filtration by the upper convex hull).

Dependency check (the brief's command):

```
depcheck: 39 roadmaps, 146 edges, 0 problem(s)
```

No UPWARD, CYCLE or moved line.

## Verified sound

**Counts.** 42 declarations of `Suggested.lean` read (19 theorems, 23 definitions and structures), each compared, binder by binder, with its README statement; 30 README targets read (1.1–10.4) with their routes; 30 groups of Checks, every numerical value recomputed; 72 AAC26 file locators over 34 files, 31 files opened and their declarations compared with what the README says each file has (not opened in full: SS/L2Filtrations/MixedMoment.lean, SS/L2Filtrations/IsClosedMembership.lean, SS/FiniteMassSystems/ShiftIsCompl.lean); 3 KL97 citations verified at the printed page (§2.4.2 begins on p. 131, Lemmas 2.4.2 and 2.4.4 are on p. 132; KL97 lines 652–697); 51 pinned declarations of the contracts found in the files named (`isometry_smul` is the class field exported at `Mathlib/Topology/MetricSpace/IsometricSMul.lean`); 49 sibling citations checked (table above). No Lean was run in this read-only pass, so no `#check` file was elaborated: the file has no `variable` or `include` line, every binder stands in its declaration's own signature, and the comparison was made on those signatures. Nothing changed.

**Headlines and padding.** The Summary's four bullets give these headlines: unique geodesic points (1.1); homogeneity and superadditivity of the pairing (4.1(b), 4.2(b)); translation along an opposite pair (4.5(b)); flat set through compatible pairs (4.6); ultralimits of Hadamard spaces and of cones (6.3); the cube inequality (5.1); inductive means (5.2); three sets (5.3); the cone theorem (7.2) with 7.3; opposite filtrations (9.1(a), 9.2); the canonical filtration with the least bound (10.3(b), (c)). Each is stated; none is forced through a stand-in. No declaration follows from the pinned libraries in one step: the nearest library statements (`TauCeti.IsGeodesicSegment.dist_sq_le`, `TauCeti.IsGeodesicSegment.eqOn_of_isCATZeroSpace`) give only the existence half of `existsUnique_isGeodesicPoint`. The ten base definitions restated have bodies identical to those of the base's Lean file at its open head (compared textually); the namespaces differ, so no fully qualified name is shared.

**Ownership.** Searched by object in main and the open heads: ultralimits or ultraproducts of metric spaces (only LengthSpacesAndPointedLimitsDictionary 2.4, asymptotic cones as limits of proper pointed spaces, and base 11.4, a lattice ultraproduct, both named in Scope); Enflo type (BanachSpaceTheory has linear type and cotype only); Busemann functions, inductive means, metric cone structures (no owner); Harder–Narasimhan filtrations (finite-rank owners, cited as comparisons). The pinned Tau Ceti has none of `IsGeodesicallyConvexSet`, geodesic-point predicates, cone structures or ultralimits.

**Adversarial pass.**

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a) uniqueness | z = x, y, p′ | d(x,p′)² ≤ t²D², d(y,p′)² ≤ (1−t)²D², then d(p,p′)² ≤ t(1−t)D²(t + 1 − t − 1) = 0 | true | none |
| 1.1(d) | tripod collapse, t = 1/4; projection ℝ² → ℝ | d(x,y) = 2, d(fx,fy) = 1; f(p) = o, p_(1/4)(o,y) at 1/4 | hypothesis needed, as the Check says | none |
| 1.2 | ℚ²; circle of length 4, pair (0, 2), z = m + 2 | 4 ≤ ((2−a)² + a²)/2 − 1 ≤ 1 fails | true; Checks correct | none |
| 2.1(b), (c) | half-planes, discs, segments | d(0, p_n) = n; (1 + 1/n, 0) → (1, 0); (min(n,5), 0) → (5, 0) | true | none |
| 2.2 | tripod, weights 1/3 | G(o) = 1, G(s) = 1 + (2s + 3s²)/3 | true | none |
| 2.3(b), (c) | reflection of ℝ, y = 3; rotation by π/2; ℤ translations | circumcentre 0, d = 3 ≤ 6; barycentre 0 = proj; no fixed point when unbounded | true | none |
| 3.1 | ℝ with speeds 1 and 2; tripod; c = 0 | f_t(n) = n − n²/(2t); 2n − n²/(2t); −s − s²/(2t); −d²/(2t) → 0; (c): (s+1)² ≤ s² + 1 + 2s | true, sign as stated | none |
| 4.1(b) | a ∈ [0, 1], a > 1, a = 0; sup-norm plane | ⟨a·x, y⟩ ≥ a⟨x, y⟩ and its reverse; ⟨x/2, y⟩ = 1/8 ≠ 1/4 without CAT(0) | true | none |
| 4.1(d) | Reshetnyak at (z, 0, x, y) | ⟨z,y⟩ − ⟨z,x⟩ ≤ ‖z‖·d(x,y) | true | none |
| 4.2(a) | general; tripod x at 1, y at 2 | d(2m, x)² = 2‖m‖² − ‖x‖² + D²/2; CN at z = 2m gives the reverse bound; tripod: ‖m‖² = 1/4 = 5/2 − 9/4 | true | none |
| 4.2(b), (c), (f) | tripod z on the third leg; general t | −3 ≤ −1; d(x, w)² ≤ t²D²; d(w, x ⊞ y)² ≤ ‖w‖² − ‖x ⊞ y‖² | true | none |
| 4.3(a), (b) | half-line z = 3; tripod | ⟨z,p⟩ = 9 = ‖p‖²; distance 2(1 − t) then 0 | true | none |
| 4.4(a) | three points of a flat set | ‖w‖² = ‖w′‖² = ⟨w, w′⟩ = Σ‖·‖² + 2Σ⟨·,·⟩ | true | none |
| 4.5(b), (c) | tripod legs 1, 2; z on leg 3 | g(z) = −2s; ‖u ⊞ x′‖² = ‖z‖² + 2g(z); ⟨u, x′ ⊞ y′⟩ = −‖u‖² | true | none |
| 4.6 | J empty; one pair on the tripod; a = 0 | K ⊇ {0}; K = legs 1 and 2; 0·y = 0 ∈ K | true | none |
| 5.1 and `sum_dist_sq_compl_le` | q = 0, 1, 2; ℓ¹ square; 3-point ultrametric | 0 ≤ 0; 2d² = 2d²; 8 = 8; 16 > 8; 2 ≤ 8 | true; induction step recomputed | none |
| 5.2 and `sum_prod_mul_dist_sq_le` | ℝ with z = (0, 1); reflection, y = 3; empty ι | a_1 = 1/8 = V/2; 9/2; Σw = 1 impossible | a_(k+1) ≤ (1−t)²a_k + t²V, true | none |
| 5.3 and `infDist_sq_le_add_of_nearest_mem` | axes; two-point B, y = (3, 1) | a² + e² both sides; 10 = 1 + 9; C nonempty because B is | true | none |
| 6.1(a) | ι empty, one factor | one point; isometric to the factor; Σ(a_i + b_i)² ≤ d² forces a_i = b_i = d_i/2 | true | none |
| 6.2(a), (b) | principal 𝒰; ℚ with nonprincipal 𝒰; s = 0 on a member | X_(i₀); ℝ; one point; abs(s_i)·d(u^n_i, v_i) ≤ 2^(1−n) on B_n in both cases | true; "not CountableInterFilter" equals countable incompleteness for an ultrafilter | none |
| 6.3(b) and `exists_isConeStructure_separationQuotient` | ℝ with o_i = i (hypothesis fails); o_i = 0, s_i = 1/i | d(2i, i) = i unbounded; box sum [(x_i + y_i)] | true with o_i = 0_i, which `hc` imposes | none |
| 7.1(b) | K², three lines | RHS − LHS of CN = M(z, w) − M(z, x) − M(z, y); 3/4 − 1/4 = 1/2 = m(z) | true | none |
| 7.2(b), `filtrationDilation` | t = 0; val(⊤) = 0 | 0·x = const_0; one point | true | none |
| 7.3 | X = ω, Y = ω² | 1/3 + 1/4 on both sides | true | none |
| 8.1(c), (d), (f) | x = 1_ℓ; uniform variable; const_0 and const_δ | sector {u ≤ v} with d² = (Δu² + Δv²)/2; 1/(3n²) ≤ 1/n²; equality | true | none |
| 8.2(a), (e) | three lines in a plane; doubling | d² from 2/3 to 0, pairing 1/3 to 2/3; 2 to 4 = C·2 | true | none |
| 9.1 | 1_ℓ and shift_(−1)(1_(ℓ′)) | ν = (δ_(1,−1) + δ_(0,0))/2; val(x_0 ⊓ x′_0) = 1/2 = μ_x({0}) | true | none |
| 9.2(a), (b) and `integral_mul_add_integral_mul_eq_zero_iff` | S = ℓ, ℓ′, ℓ″ | D = 0, 0, −1/2; integrand continuous exactly at non-atoms | true; the Lean non-atom condition val(x_a) = val(⨆_(c>a) x_c) is μ_x({a}) = 0 | none |
| 10.1 | 1_ℓ at a = 1/2 and a = 1 | 0, 1/4, −1/4, 0; maximisers {0, ℓ} at the atom | true | none |
| 10.2 | deg = 0; deg = c·val; chain with a jump | f = max(0, −a·val ⊤); kink at c; sup 1 not attained | true; rd(S,T) ≤ (f(a−η) + f(a+η) − 2f(a) + 4ε)/η recomputed | none |
| 10.3(a)–(c) and both Lean statements | rank-two example; P = {0, K²}; chain with deg = √u; val(⊤) = 0 | h jumps at ±2, m(h) = 0, ⟨1_(ℓ₀), h⟩ = 1, ⟨1_ℓ, h⟩ = −1, ‖h‖ = 2; h = const_0 and h′ excluded by h_a ∈ P; ∫ 1/(4a) da diverges; all terms 0 | true; telescoping Σ δ²(2j − 1)·val(h_(jδ)) = positive part of ‖y‖², mirror sum likewise; uniqueness ‖h′‖² ≤ ⟨h′, h⟩ both ways | none |
| `degreeIntegral_le_mul_of_canonical` | deg(⊥) < 0 dropped | the integral over a > 0 would diverge (junk 0), so the hypothesis deg ⊥ = 0 is needed and is present; finite range gives compact support | true as typed | none |
| 10.4 | −∞ off a chain; jump to −∞ at 1/2 | P = {0, ℓ₀, K²}; sup 1/2 not attained | true | none |

**Wrong models excluded.** Cone structure: the trivial action and a·x = a²x fail the two metric axioms (4.1 Checks); the base point is pinned by 0·x = 0. Box sum: the midpoint without the factor 2 fails ‖x ⊞ 0‖ = ‖x‖. Busemann sign: b_γ(γ(s)) = c²s > 0. Canonical filtration: the filtration with values outside P is excluded by the clause h_a ∈ P (10.3 Checks). Ultralimit cone: base points other than the cone points are excluded by `hc`.

## Not verifiable

- Whether `Suggested.lean` elaborates at this head: no Lean command was run in this read-only pass.
- The sentence under Downstream consumers on "the other topics of the source family" (entropy profiles, Gaussian models, heights of filtered binary forms): no roadmap text for them is among the files of this pass.
- The description of ArithmeticTensorPricesPartII in Scope was checked against its design text on the board only; its package README is not in this checkout.
- The three AAC26 files named above were not opened in full; what the README attributes to them (finite-step superadditivity, the shift and complement lemmas) was seen only through the files that use them.

## Source issues

- none

## Copyright, licences and scope

Wording: AAC26 is Lean code with no prose (no docstring in any of the 34 cited files), so the README's prose cannot reproduce its wording; seven README definitions and statements (1.1(a), the axioms of 4.1, the flat sets of 4.4, admissible families of 6.2, 5.1, closedness in 10.2, 10.3(b)) were set beside the source's declarations and are restated in mathematical prose with other names. Two passages were set beside KL97 (the definition of the ultralimit in §2.4.2 against 6.2; the proof of Lemma 2.4.2 against the route of 6.2(b), which shares the diagonal idea but is organised differently and adds the complete-factor case). In `Suggested.lean` no whole statement line of at least 28 characters coincides with a line of any cached AAC26 file, and of the declaration names only the generic `map` coincides.

Arrangement: the source's only arrangement is its folders. 41 of the 72 file locators lie in one folder (CAT0Geometry), which the README distributes over Layers 1–5, 9 and 10 by subject; Layers 7–10 each draw on three folders. No layer corresponds to a folder. The layer order is forced by the needs lines (1.1 → 3.1 → 4.1 → 4.2 → 4.5 → 4.6; 1.2 and 4.x → 7.2 → 8, 9, 10).

Reuse: no table, figure or list is taken over.

Source independence: 9 passages compared with 2 sources, none shared; largest share AAC26, 72 of 75 locators; contents compared with AAC26 (its folder structure): independent.

Research link: Layers 7–10 state, for continuous rank lattices, the Hadamard cone of L² filtrations and the canonical filtration that AAC26 (Alpöge, Anonymous, Claude; readable edition Sutherland, 2026, unrefereed) builds; Layer 6 extends Kleiner–Leeb 1997, Lemmas 2.4.2 and 2.4.4; 10.3 extends Harder–Narasimhan filtrations. Rests on the README and both sources.

## For the human reviewers

- **Scope.** 72 of 75 locators point to AAC26, a machine-written, unrefereed Lean repository of 2026 (`sources.toml`); the one refereed source, KL97, is a comparison for 6.2 and 6.3. No refereed source is cited for the headline statements of Layers 4 and 7–10.
- **Licence.** AAC26 is recorded with `licence_class = "author-page"`; the repository is A. V. Sutherland's readable edition of work by Alpöge, Anonymous and Claude, and the version note says Apache-2.0 (`sources.toml`).
- **Licence.** In `Suggested.lean`, the metric fields of `IsConeStructure` and the hypothesis `hB` of `existsUnique_canonicalFiltration` have the shape of AAC26's `RadialMetricAction` (SS/CAT0Geometry/RadialMetricAction.lean) and of the hypothesis in SS/CAT0Geometry/FilterEqLim.lean; both are formulas the mathematics forces.
- **Scope.** LatticeSystemsWithRealScalingAndPlaces, named under Downstream consumers as a roadmap that "would cite" 1.1, 3.1, 4.1, 7.1 and 7.2, exists only as a triaged target on the board.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "0d788a3c852e23407225cc870f14214197236627", "job": "RT-ContinuousRankLatticesAndFiltrationsPartII~1b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
