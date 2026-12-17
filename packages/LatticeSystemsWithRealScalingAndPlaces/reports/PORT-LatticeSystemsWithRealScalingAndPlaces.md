# PORT-LatticeSystemsWithRealScalingAndPlaces

- **Branch:** `roadmap/lattice-systems-with-real-scaling-and-places`, from main at 3102341.
- **Head commit:** f68dd28c8d2fae93cbb94ef402297510498d0d67, `LatticeSystemsWithRealScalingAndPlaces: roadmap (README, Suggested.lean, metadata)`. It adds three files under `TauCetiRoadmap/LatticeSystemsWithRealScalingAndPlaces/` (`README.md` 1306 lines, `Suggested.lean` 802 lines, `metadata.toml`) and changes nothing outside the folder.
- **Build:** `lake build TauCetiRoadmap.LatticeSystemsWithRealScalingAndPlaces.Suggested` ends with `Build completed successfully (5552 jobs).` It gives 16 warnings, all `declaration uses 'sorry'` (one per theorem), and no error.
- **Gate:** `gate LatticeSystemsWithRealScalingAndPlaces: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK`
- **Dependency check:** `depcheck: 41 roadmaps, 141 edges, 0 problem(s)`. It prints no UPWARD, CYCLE or `moved:` line.
- **Citation resolver** (`roadmaps resolve` on the ported README, against main 7b4b437 and 341 open heads): no cross-roadmap citation and no Lean name is found nowhere.

## Draft pull request body

This roadmap develops the geometry of shift lattices and the submodule systems built on them. A shift lattice is a real-valued lattice carrying a real flow of order automorphisms that raises the rank linearly, together with a base point. Its L² points, with the distance d(F, G)² = 2∫_0^∞ (rel(F, shift_r G) + rel(G, shift_r F)) dr, form a Hadamard space. In that space the geodesic from F to G at time τ is the least upper bound of the shifted meets shift_(τs)(F) ⊓ shift_(−(1−τ)s)(G). On top of this the roadmap builds:

- lattice systems and closed systems over a commutative ring, which are complete strict measured submodule systems with a real shift and a real scaling;
- the log index, and the rate of a closed subspace with its modularity and rank–nullity;
- purity and saturation;
- the identity rel(o^ι, p·o^ι) = v(det p) under a v-scalar condition;
- the closed system around a lattice system with chain and tails;
- the closed system of real filtrations of a module of finite positive length.

It then sends the square-integrable filtrations of a continuous rank lattice of total rank 1, realised in a closed system, 1-Lipschitz into the space of one-coordinate L² points. Along that map it defines the pairing b_y as a squared Busemann limit, proves b_y concave and bounded below by the mixed moment, and computes it by local heights of pure subspaces. The reason for the roadmap is that ContinuousRankLatticesAndFiltrations supplies the measured systems and the L² filtrations, and the CAT(0) spaces and Busemann functions are already in Tau Ceti and CATZeroSpaces. This roadmap is the general metric and arithmetic layer between them: later roadmaps on realisations by closed systems, Gaussian models and arithmetic geometries can import it by section.

## Dependencies still in pull requests

- ContinuousRankLatticesAndFiltrations. It adds a new roadmap and stands earlier in the merge order. The README cites its 1.1–1.4, 3.1–3.3, 4.2–4.4, 5.1, 5.3, 6.4, 7.2, 9.1–9.3, 10.1–10.3, 11.6, 12.1 and 12.3. I checked each of these at the head checked out for this job (6bd1b315).

CATZeroSpaces, the other roadmap supplier, is on main (1.1, 3.1). Several other roadmaps are named only as boundaries in Scope and ownership and are not suppliers: ContinuousRankLatticesAndFiltrationsPartII, ReductiveGroupsPartII, ArithmeticDynamics, AnabelianGeometryAndNonabelianChabauty, TropicalAndBerkovichArithmetic, SlopesOfHermitianVectorBundles, ClassicalArithmeticCompletion, GibbsMeasuresAndTheIsingModel and MetzlerMatricesAndPositiveSystems. The dependency check reports no edge problem for them.

## Shape of the README

The package README was already in the required order: overview, Conventions, Layers 1–13 each ending with Examples and Dependencies, Downstream consumers, Scope and ownership, Exact supplier contracts, References. No section had to be moved. I rewrote the overview from what the package states and added no claim to it. It now:

- defines lattice and closed systems in one sentence; before, it only said "the submodule systems … that carry such a flow";
- adds 10.1 to the headlines (C03 below);
- names ContinuousRankLatticesAndFiltrationsPartII as a neighbour, in one clause taken from the package's Boundaries paragraph;
- has a layer guide that matches the new headline.

The overview is 569 words, formula tokens included. Most of the length beyond the guideline of about 500 is the formulas in the headline bullets.

## The accepted review's remarks

The accepted review was of an earlier head. Two red-team rounds and their repairs came after it, so I checked each remark against the package README before acting.

- **C01** (four locator lines), applied. I added one clause to each:
  - 1.3: the source gives existence only, and uniqueness comes from the route.
  - 1.4: in (e) the source has d(F, G) ≤ δ·rank^(1/2); the support of μ_FG and the bound d² ≤ δ·rd are this roadmap's.
  - 5.2: the source assumes S ⊆ o^ι for (b)–(d), and the routes do not use it.
  - 13.3: in (c) the source has h(tS, n) = h(S, n); purity of tS and lr(tS) = lr(S) are this roadmap's.

  For 5.2 I recomputed the case outside o^ι. In the finite-length system with E = K, S = shift_1(o) ⊄ o has rate rel(shift_1 o, o) = 1 = card ι, and rel(S, scale_t S) = t. So the general form holds.
- **C02**, applied. The 10.1 locator now says that the tower lemmas are over any commutative ring except those of TFR/AntitoneConstImC.lean, which are stated for ℤ with proofs that use no property of ℤ.
- **C03**, applied. The review asked to state 10.1, which is statable at the pins, and to make it a headline. The red-team repair had instead excused it as "no headline". The brief's rule ("a headline theorem that is statable at the pins but missing from the file is added") and the review's preference agree, so I applied it:
  - Lean: I added `IsLatticeSystem.exists_isClosedSystem` under a new section comment `Layer 10`. It extends the review's probe statement with the three matrix-compatibility clauses that 10.1 states: images under right-invertible matrices, (A, B) ↦ A ∩ t⁻¹B, and ⊕. With them the Lean has the README's generality.
  - README: 10.1 gains a `Lean:` line.
  - The Summary has 10.1 as a headline.
  - The Conventions ("Formal statements") and the module docstring list it, describe how it is formalised (the closed system, its module and the maps are existentially quantified), and now name 9.1 and 13.5 as the non-headline targets.

  9.1 is statable as well. I did not state it: its route is a short application of the supplier's sub-quotient (ContinuousRankLatticesAndFiltrations 12.3) and 5.1, not a deep result, and the review asked only for 10.1.
- **N01, N02**: already applied in the package by the red-team repairs (the forward aside to 13.4 in 6.2 and the numbering table are gone). Nothing left to do.
- **N03**, applied. 6.2 now reads "(ContinuousRankLatticesAndFiltrations 1.4(a), rescaled by 1/len E)". I confirmed at the supplier's head that 1.4(a) gives total rank len V and normalised dimension only over a division ring.

## Further fixes after reading the README as a reviewer would

- **12.1 source paragraph.** It carried ownership bookkeeping ("This statement belongs to the metric theory of CAT(0) spaces …; CATZeroSpaces leaves the boundary at infinity out of its scope, and Tau Ceti has the Busemann function of an isometric ray only; …"). The same text stands in Scope and ownership, which is the only place for it. The paragraph now keeps only the source locator and what is this roadmap's.
- **7.2 source paragraph.** I deleted the comparison clause about ClassicalArithmeticCompletion 3.3 and 3.40. The same comparison stands in "Boundaries with neighbours". I confirmed that both sections exist on main.
- **6.1, Check "ℚ over ℤ".** It ended with "the case the planned RealisationOfMatrixRankFunctionalsPartII would use", which tests nothing and names a roadmap that does not exist. It now ends with the mathematical point: by 4.5 the trivial scalar condition persists over ℤ.
- **Layer 7, opening.** It said that the closed systems with a scalar condition "belong to later roadmaps of the family". It now says that the layer is not vacuous, because the trivial condition holds for E = ℚ read over ℤ (6.1, Checks, and 4.5). It also says that no closed system built here satisfies a condition at a prime (6.1(b)), and points to Scope and ownership for the local systems at primes.
- **13.5, Check "The bound on the integrand".** It concluded "the factor card ι is needed on both terms" from an instance that tests only the term rel(o, n). I added the symmetric instance n = shift_c(o), with h(o², n) = 2c, rel(n, o) = c and rel(o, n) = 0, which tests the other term.
- **Exact supplier contracts, From Mathlib.** I added `Set.BijOn`, which the new Lean statement uses (`Mathlib/Data/Set/Operations.lean`).

No statement became false and no section id changed. I found no wrong, vacuous or unsourced statement beyond these.

## Lean: what moved, imports, binders

- **Nothing moved from the Lean to the README.** The package file was already in the required form: 15 headline theorems, and 39 definitions with real bodies that the headlines need, of which ten are restated bodies of ContinuousRankLatticesAndFiltrations definitions. The file had no padding, no sorry'd data, no `example`, no `set_option` and no section `variable`. One statement was added (10.1, above). The file now has 16 theorems and 39 definitions.
- **Restated supplier definitions.** I compared them with the supplier's `Suggested.lean` at its current head. `IsRealValuedLattice`, `IsContinuousRankLattice`, `relRank`, `IsSquareIntegrableFiltration`, `IsJointRankMeasure`, `filtrationDist`, `matrixAct`, `IsSubmoduleSystem` and `IsMeasuredSystem` have identical bodies. `IsStrictCompleteSystem` is `IsFiniteMassSystem` without the field `mass_lt_top`. They live in this roadmap's namespace, so no fully qualified name of a readable roadmap is reused.
- **Imports.** I appended `#min_imports` once while the file elaborated. It printed `Imports are minimal.` for the existing header:
  - Mathlib `MeasureTheory.Integral.Bochner.Basic`, `MeasureTheory.Integral.IntegrableOn`, `MeasureTheory.Measure.Haar.OfBasis`, `Order.CompletePartialOrder`, `RingTheory.Length`;
  - Tau Ceti `Topology.MetricSpace.Busemann`, `Topology.MetricSpace.CATZero`.

  I removed the line again; the header is unchanged.
- **`#check @name` for every declaration.** The only Lean command this job may run is the module build. So I appended `#check @name` for all 55 declarations to the end of `Suggested.lean`, built once, read the elaborated types, and restored the file. The 54 package declarations elaborate to the types recorded in the worker's `signatures.md`: no binder is lost, and every hypothesis sits in the declaration's own signature. The new `IsLatticeSystem.exists_isClosedSystem` elaborates with its hypotheses `IsLatticeSystem D rel o L shift`, chain and tails, and an existential over `W' : Type v`, its two instances, the seven data of a closed system and `e`, followed by the five conjuncts of 10.1. I compared it clause by clause with README 10.1. Nothing else changed.

## Supplier replacements and duplication removals

- **Supplier replacements: none needed.** Every Tau Ceti and Mathlib name the README cites exists at the pins of this worktree. The checks include:
  - Tau Ceti: `TauCeti.IsCATZeroSpace` (`Topology/MetricSpace/CATZero.lean` line 70), `TauCeti.IsGeodesicSegment.dist_sq_le` (line 101), `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le` (line 134), `TauCeti.IsGeodesicSegment` (`Length.lean` line 219), `TauCeti.IsGeodesicSegment.eqOn_of_isCATZeroSpace` (`CATZero/Geodesic.lean` line 81), `TauCeti.convexAlongGeodesics_dist_sq` (`Analysis/GradientFlow/GeodesicConvex.lean` line 148), and `TauCeti.busemann`, `TauCeti.busemannApprox`, `TauCeti.tendsto_busemannApprox`, `TauCeti.lipschitzWith_busemann` (`Busemann.lean` lines 47, 37, 106, 112, the last two under `[PseudoMetricSpace X]`).
  - Mathlib: `Submodule.exists_smith_normal_form_of_rank_eq`, `ConvexOn.monotoneOn_rightDeriv`, `MeasureTheory.lintegral_comp_eq_lintegral_meas_le_mul`, `IsFiniteLength`, `Module.length_eq_add_of_exact`, `padicValInt.mul` (`NumberTheory/Padics/PadicVal/Basic.lean` line 807), `MeasureTheory.integral_mul_le_Lp_mul_Lq_of_nonneg`, `MeasureTheory.lintegral_liminf_le` and the rest of the list, each grepped.

  The package restates nothing a supplier provides: the README cites the supplier definitions, and the Lean restates them only because a roadmap file cannot import another roadmap.
- **Duplication removals: none.**
  - *Pinned libraries.* I searched by object for shift lattices, submodule, lattice and closed systems, squared Busemann limits, L² filtrations, Hadamard spaces and local heights. Mathlib has none of them. Tau Ceti has only the Hadamard-space vocabulary in `CATZero.lean`, and "lattice system" in the Markov-random-field sense (`Probability/MarkovRandomField/*`), which is another notion. The worker's automatic Loogle and LeanSearch leads stopped after 22 of the 54 declarations (time budget spent; LeanSearch timed out on each), so this object search replaces them.
  - *Roadmaps.* I ran `roadmaps grep` over main and the 341 open heads for "shift lattice", "lattice system", "closed system", "squared Busemann", "L² point", "scalar condition", "log index" and "Hadamard space".
    - ContinuousRankLatticesAndFiltrations (supplier), in its Scope and ownership, assigns "shift lattices, lattice systems with a real shift, closed systems over ℤ and places" to this roadmap by name. It assigns the cone of L² filtrations to its Part II.
    - RealisationOfMatrixRankFunctionals assigns "lattice systems with a real shift and their log index, and closed systems with a real scaling" to this roadmap.
    - ContinuousRankLatticesAndFiltrationsPartII, open and later in the merge order (line 498 against line 7), also states two things: squared Busemann limits (its 3.1, in the same two tiers as 12.1 here) and that the L² filtrations form a Hadamard space (its 7.2(a); here 2.2 for the shift lattice of 2.4). This roadmap is earlier, so it is the owner, and its Boundaries paragraph says so. Part II's own Downstream consumers paragraph says it "states … itself". When Part II is next revised, it should cite 2.2 with 2.4 and 12.1 here. This job edits no other folder, so that change is not made here.
    - CATZeroSpaces (on main) lists "Alexandrov angles and the boundary at infinity" as not treated. It has no Busemann limits.
- **Ownership against open pull requests.** I checked it for the 43 open roadmap pull requests checked out for this job, and through `roadmaps grep` and `roadmaps show` over every open head. I read three in full where they touch this roadmap: ContinuousRankLatticesAndFiltrations, ContinuousRankLatticesAndFiltrationsPartII and RealisationOfMatrixRankFunctionals. The overlaps tool lists no other open pull request that changes this roadmap, no id that it cites being dropped, and no id it defines only in an open revision.

## Supplier citations (checked at the supplier's head, CATZeroSpaces on main)

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1, 1.2, 2.1, 2.4 | ContinuousRankLatticesAndFiltrations 1.1 | yes | yes | (i)–(iv); rel ≥ 0, rel = 0 iff ≤ |
| 1.2, 1.4, 2.2, 5.4 | ContinuousRankLatticesAndFiltrations 1.2 | yes | yes | (a) triangle, monotonicity; (b) val 1-Lipschitz for rd; (c) joint continuity |
| 2.1, 2.2, 2.4, 5.4, 11.2 | ContinuousRankLatticesAndFiltrations 1.3 | yes | yes | (b) directed joins; (c) completeness; (d) distributive law |
| 6.1, 6.2 | ContinuousRankLatticesAndFiltrations 1.4 | yes | yes | (a) length as val; rescaled by 1/len E (N03) |
| 2.4, 6.2, 11.2 | ContinuousRankLatticesAndFiltrations 3.1 | yes | yes | conditions (1)–(6) |
| 11.4 | ContinuousRankLatticesAndFiltrations 3.2 | yes | yes | const_c, finite-step |
| 12.2 | ContinuousRankLatticesAndFiltrations 3.3 | yes | yes | dilations, 0·x = const_0 |
| 2.4 | ContinuousRankLatticesAndFiltrations 4.2 | yes | yes | joint rank measure, μ_x |
| 2.4, 6.2, 11.2, 11.4, 12.3 | ContinuousRankLatticesAndFiltrations 4.3 | yes | yes | (b) symmetry; m and M |
| 12.2, 12.3 | ContinuousRankLatticesAndFiltrations 4.4 | yes | yes | ν of (a·x, b·x) |
| 2.4, 6.2, 11.2, 11.4, 12.2, 12.3 | ContinuousRankLatticesAndFiltrations 5.1 | yes | yes | I(x, y, r), d, (b) and (c) |
| 1.4 | ContinuousRankLatticesAndFiltrations 5.3 | yes | yes | triangle inequality with the weights 1/s and 1/t (route) |
| 11.4, 12.4 | ContinuousRankLatticesAndFiltrations 6.4 | yes | yes | (a) density of finite-step filtrations |
| 12.2 | ContinuousRankLatticesAndFiltrations 7.2 | yes | yes | (d) centring at total rank 1 |
| 3.1, 4.5, 6.1 | ContinuousRankLatticesAndFiltrations 9.1 | yes | yes | submodule systems |
| 3.1, 3.3 | ContinuousRankLatticesAndFiltrations 9.2 | yes | yes | A ⊕ B, products, U^ι |
| 9.4 | ContinuousRankLatticesAndFiltrations 9.3 | yes | yes | morphisms and actions |
| 3.1–3.3, 4.1, 4.3, 5.1–5.2, 7.1, 9.1, 9.2, 10.1 | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | (i)–(iv), complete, strict, contractions, field system |
| 9.1 | ContinuousRankLatticesAndFiltrations 10.2 | yes | yes | rank(W^ι) = card ι · mass |
| 11.2 | ContinuousRankLatticesAndFiltrations 10.3 | yes | yes | Sub(ι) a continuous rank lattice |
| 10.1 | ContinuousRankLatticesAndFiltrations 11.6 | yes | yes | completion to a strict complete system |
| 9.4 | ContinuousRankLatticesAndFiltrations 12.1 | yes | yes | rank-preserving actions |
| 9.1, 11.2 | ContinuousRankLatticesAndFiltrations 12.3 | yes | yes | sub-quotient, finite mass not assumed; image and preimage formulas |
| 2.2 | CATZeroSpaces 1.1 | yes | yes | (ii) ⇒ (i) on a complete pseudometric space |
| 2.3, 2.2 Checks, 12.2 | CATZeroSpaces 3.1 | yes | yes | geodesically convex sets |

## Adversarial mathematics pass

Values computed by hand on each instance. "K" is a field; "the system of 6.1" is the finite-length system; ℓ, ℓ′, ℓᵢ are distinct lines of K².

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Convention: direction of flows | 6.1, E = K | shift_1(o) = K on (−∞, 1], scale_1(o) = K on (−∞, −1]; rel(shift_1 o, o) = 1 = rel(o, scale_1 o); ind(scale_1 o) = −1 | holds | none |
| Convention: Busemann sign | ℝ, ρ(t) = t | busemann(ρ)(x) = sup_t (t − abs(t − x)) = x | positive along the ray | none |
| 1.1 shift lattice | ℝⁿ; flow on ℝ²; ℤ; rank 0 | val(shift_s F) − val F = ns; = s; no order automorphism of ℤ adds 1/2; rank = val(shift_1 base) ≥ val(base) = 0 | holds | none |
| 1.2(b), (c) | ℝⁿ | ρ_FG(r) = Σ max(F_i − G_i − r, 0); ρ + nr → Σ(F_i − G_i) at −∞; max(x + r, 0) − max(−x − r, 0) = x + r gives the reflection | holds | none |
| 1.2 Checks | flow on ℝ², F = (a, b); rank 0 | rel(F, shift_r o) = max(a − r, 0) + max(b, 0), rel(o, shift_r F) = max(−a − r, 0) + max(−b, 0), integrable iff b = 0; rank 0: shift_s F = F, constants integrable only if 0, F = o | holds | none |
| 1.3 measure | ℝⁿ; F = G; (shift_s F, F) | μ = Σ δ_(F_i − G_i), mass n, mean Σ(F_i − G_i); ρ_FF(r) = rank·max(−r, 0), μ = rank·δ_0; μ = rank·δ_s, mean s·rank | holds | C01 |
| 1.4(a)–(e) | rank 1, F = shift_(−φ) o, G = shift_φ o; ℝⁿ with F − G = c·1 | μ = δ_(−2φ), d² = 4φ², rd = 2φ, δ = 2φ: δ·rd = δ²·rank = 4φ²; rd = n·abs(c) = √n·√n·abs(c) | (d), (e) sharp | C01 |
| 1.4(c) shift formula | ℝⁿ | ‖F + s·1 − G‖² = ‖F − G‖² + 2s·Σ(F_i − G_i) + s²n | holds | none |
| 1.5(a) | ℝⁿ; subspaces of K², u, a, b three lines | (max(f, g) − h)² + (min(f, g) − h)² = (f − h)² + (g − h)²; val(u⊓a) + val(u⊓b) = 0 ≤ val(u⊓(a⊔b)) + val(u⊓a⊓b) = 1 | inequality, equality in ℝⁿ | none |
| 1.5(b) | swap on ℝ²; (a, b) ↦ (a + 1, b − 1) | (1, 0) ↦ (0, 1), not L²; (0, 0) ↦ (1, −1), not L² | both hypotheses needed | none |
| 2.1(a) | ℝⁿ; τ = 0 | coordinatewise maximum of min(F_i + τs, G_i − (1 − τ)s) at s = G_i − F_i, value (1 − τ)F_i + τG_i; F ⊓ shift_(−s) G ↑ F | holds | none |
| 2.1(b) | ℝⁿ; 1_(ℓ₁), 1_(ℓ₂), 1_(ℓ₃) in K², τ = 1/2 | equality (Apollonius); left 1/4, right 1/2 + 1/2 − 1/4 = 3/4 | holds, strict off flat | none |
| 2.2(b) | H = γ(τ) | (1 − τ)τ²D² + τ(1 − τ)²D² − τ(1 − τ)D² = τ(1 − τ)D²·(τ + 1 − τ − 1) = 0 | holds | none |
| 2.3(a), (b) | H = shift_s F; rank 0 | s² terms cancel; slopes give val F − val M_τ = τ(val F − val G); rank 0: X = {o}, level c ≠ 0 empty | holds | none |
| 2.4 | two lines of K²; non-L² y on [0, 1] | val(shift_s y) − val y = ∫ c(1_(b<0) − 1_(b<−s)) db = cs; ν has mass 1/2 at (0, 1) and (1, 0), d² = 1; d(1_ℓ, const_(1/2))² = 1/2·1/4 + 1/2·1/4 = 1/4; ∫ a·abs(a)^(−3) converges, ∫ a²·abs(a)^(−3) diverges | holds | none |
| 3.1 | W = 0; card ι = 0; E = K, A = K on (−∞, a] | (L6) gives 0 = 1; 0 = 0; max(a − φ, 0) and max(−φ − a, 0), both 0 for φ ≥ abs(a) | holds | none |
| 3.2 | 6.1, E = K, ι = 2, A, B with ℓ, ℓ′ on (0, 1] | ind A = ind B = 1, ind(A ∩ B) = 0, ind(A + B) = 2; rel(A, B) = 1 = ind A − ind(A ∩ B) | modular | none |
| 3.3(a) | field system: Y = K², D = 0, p a projection; Y = ℓ₁, D = ℓ₂, ker p = ℓ₃ | 2 = 1 + 1; 1 against 0 + 0 | D ⊆ Y needed | none |
| 3.3(b) | ι = μ ⊕ κ, inclusions and projections | rj = 1, ps = 1, jr + sp = 1, pj = 0; ind(A ⊕ B) = ind A + ind B | holds | none |
| 3.4 | shift_s(o) | ind s, d(shift_s o, o) = rank^(1/2)·abs(s) = abs(s) | holds | none |
| 4.1 (C3), (C5) | 6.1; S, S′ lines ℓ, ℓ′ on (−∞, 0] | V_(ω+t) + E^ι·1_(ω≤−φ) on both sides; rel(trunc_φ S, trunc_φ S′) = φ ↑ ∞ = rel(S, S′) | holds | none |
| 4.2 statement | v additive | v(1) = 2v(1) ⇒ 0; 2v(−1) = v(1) ⇒ 0; −v(q) = ind(scale_(v(q)) o) ≤ ind o = 0 | holds | none |
| 4.2 Check (ℓ = 4) | multiplicity of 4 | m(2) = 0, m(4) = 1 ≠ 2·m(2); scale_1 o = 4o = 2(2o) = o against ind −1 | excluded by additivity | none |
| 4.3 | S = ℓ on (−∞, 0]; A = shift_1 o | rel(o², S) = ∞, rel(o², trunc_φ S) = φ; trunc_φ A = K on (−∞, max(1, −φ)], equal to A iff φ ≥ −1 | holds | none |
| 4.4 | 6.1 | scale_1 o = K on (−∞, −1], ind −1; scale_(−t) scale_t (ℓ on (−∞, 0]) = ℓ on (−∞, 0] | holds | none |
| 4.5 | field system over ℚ read over ℤ | ℤ·(1, 0) ⊂ ℚ² not distinguished; integer matrices send ℚ-subspaces to ℚ-subspaces | holds | none |
| 5.1 | scale_t(o); o² ∩ scale_(−t)(ℓ on (−∞, −1]) | trunc_n T = scale_n o = trunc_n 0 ⇒ T = 0; family ℓ on (−∞, min(t − 1, 0)], bound ℓ on (−∞, 0] | holds | none |
| 5.2 | S = K² on (−∞, −1], ℓ on (−1, 0]; lines on (−∞, −1]; g with kernel ℓ; shift_1(o) ⊄ o | N_S(φ) = φ for φ ≤ 1, 2φ − 1 for φ ≥ 1; rate 2; rel(S, scale_(1/2) S) = 1/2 + 1/2 = 1; 2 + 0 = 1 + 1; gS = scale_1 o (rate 1), S ∩ ker g = ℓ on (−∞, 0] (rate 1); rate(shift_1 o) = 1 = card ι | holds, also outside o^ι | C01 |
| 5.3 | ℓ on (−∞, 0]; S of 5.2 | N(φ) = φ, lr 1; N_S(2) = 3 ≠ 2·N_S(1) = 2 | pure iff linear | none |
| 5.4 | S of 5.2; ℓ on (−∞, −1]; g with kernel ℓ, ℓ′ on (−∞, −1] | sat = o², lr 2 = rate; sat = ℓ on (−∞, 0], lr 1 = rate; gS = scale_1 o, sat(gS) = o = sat(g·sat S) | holds | none |
| 6.1(a) (L3), (L6) | ts = 1 at small ω | t(E^ι) = E^κ, s⁻¹(E^ι) = E^κ; rel(shift_s o^ι, o^ι) = ∫_(0,s] len(E^ι)/len E = s·card ι | holds | none |
| 6.1(b) | E = K^N; E = ℤ/4; v(q) > 0; E = ℚ, ℓ prime | q bijective iff char 0; 2 neither injective nor surjective; qE = E on (−∞, −v(q)] and qE = 0 on (−v(q), 0] give E = 0; ℓ·o = o ≠ scale_1 o | holds | none |
| 6.1(c) | V on (−∞, 0] in K² | rate = ∫ (len V_ω − len V_(ω+1)) dω / len E = len V_(−∞)/len E; lr[ℓ on (−∞, 0]] = 1/2 | holds | none |
| 6.2 | E = K²; E = K | d([1_(ℓ₁)], [1_(ℓ₂)]) = 1; ind [1_ℓ] = ∫_(0,1] 1/2 = 1/2 = m(1_ℓ); d([const_c], [const_e]) = abs(c − e) | holds | N03 |
| 7.1 | t = (1, 2)ᵀ, s = (1, 0); t = (1, −1); E = F₂, t = 2 | st = 1; ker t ∩ o² = diagonal; o ∩ ker 2 = o; s = adj(tᵀt)tᵀ gives st = det(tᵀt)·1 | holds; injectivity and scalar condition needed | none |
| 7.2 | p = ℓ; diag(2, 3) at 2; [[1, 1], [1, −1]]; v = 0; Y = scale_1 o, p = 2 at 2 | 1; 1 + 0 = v₂(6) = 1; det −2, v₂ = 1, v₃ = 0; p·o^ι = o^ι; rel(o, scale_2 o) = 2 = 1 + 1 | holds, not vacuous | Layer 7 opening |
| 8.1, 8.2 | shift_1; automorphism h of E | rel(shift_1 o, o) = 1 ≠ 0, so shift_1 does not fix o; h preserves lengths and fixes o^ι | holds | none |
| 9.1 | 6.1, E = K | closed subspaces between scale_1 o and o: K on (−∞, a], −1 ≤ a ≤ 0, rank a + 1; mass lr(o) = 1 | holds | none |
| 9.2 | 6.1, E = K² | rank ρ(ℓ on (−∞, 0]) = 1/2; rank ρ(ℓ on (−∞, −1/2]) = 1/2·1/2 = 1/4; ρ(0) = ρ(scale_1 o) | holds | none |
| 9.3 | E = ℚ over ℤ; E = ℤ/4 | 2 bijective on o/scale_1 o; neither killed by a prime nor 2 bijective | holds | none |
| 10.1 | lattice system of 6.1; transport of chain | e = identity works; e reflects inclusion and commutes with shifts, so chain in T pulls back to N | conclusion and necessity hold | C02, C03 (stated) |
| 11.1 | r(⊤), r(⊥); non-exact realisation through ℓ₀ | lr r(⊤) = 1 = lr o, 5.3(e); lr = 1/2 = val(line); r(ℓ₁ + ℓ₂) = o ≠ r(ℓ₁) + r(ℓ₂) | holds | none |
| 11.2 | const_c; 1_ℓ in K²; s ≡ ⊤ | n = shift_c o, ind c = ∫ (1_(β≤c) − 1_(β<0)) dβ; n = K² on (−∞, 0], ℓ on (0, 1], ind 1/2 = m(1_ℓ); no closed bound of all shift_β(o) | holds | none |
| 11.3(c) | non-exact realisation | n(1_(ℓ₁) ⊔ 1_(ℓ₂)) = n(const_1) = shift_1 o ≠ n(1_(ℓ₁)) + n(1_(ℓ₂)) | comparability needed | none |
| 11.4 | exact K²; non-exact; const_c | d = 1 = d(1_(ℓ₁), 1_(ℓ₂)); 0 < 1; d(Λ const_c, o) = abs(c) | holds; inequality can be strict | none |
| 12.1(a)–(d) | ℝ, γ = ct; c = 0; ℝ²; tripod; ℝ² with max norm | f_t = cn − n²/(2t) → cn, (c) an equality; −d²/(2t) → 0; f_t → x; ±distance to O; b = x, along s ↦ (−min(s, 1 − s), s) values 0, −1/2, 0, (c) at (1, 1) reads 1 ≤ 0 | holds; CAT(0) needed for concavity and (c) | none |
| 12.1(c) route | dist_sq_le at time 1/t | (1 − 1/t)d(n, γ0)² + (1/t)(c²t² − 2t·f_t) − (1/t)(1 − 1/t)c²t² = (1 − 1/t)d(n, γ0)² + c² − 2f_t | exact | none |
| 12.2 | 12.5 with E = K², y = 1_ℓ | ev(1_ℓ) = K² on (−∞, −1/2], ℓ on (−1/2, 1/2]; ‖1_ℓ°‖² = 1/2·1/4 + 1/2·1/4 = 1/4 | holds | none |
| 12.3(c) route | Tau Ceti Reshetnyak with x₁ = n′, x₂ = n, x₃ = γt, x₄ = γ′t | combination ≤ d(n, n′)·d(γt, γ′t)/t ≤ d(n, n′)·d(y°, y′°) | holds | none |
| 12.3(d), (e) | y = 1_ℓ, z = 1_(ℓ′); z = y | M(y°, z°) = 1/2·(−1/4) + 1/2·(−1/4) = −1/4, f_t(ev z) = M − ‖z°‖²/(2t) → M; ‖y°‖² ≤ b_y(ev y) ≤ ‖y°‖², so 1/4 | holds with equality | none |
| 12.4 | σ = g = shift_c | ind ev(shift_c y) = 0 ≠ c = ind shift_c(ev y) | hypotheses needed | none |
| 12.5 | E = K² | the least closed bound of [y_β on (−∞, β]] is [y], since the join of y_β over β ≥ ω is y_ω | holds | none |
| 13.1 | S = r(ℓ), n = [z], φ = 1/2 | ℓ′ = ℓ: rel(X, S) = 1/4, rel(S, X) = 0, B = 1/4; ℓ′ ≠ ℓ: rel(S, X) = 1/4, B = −1/4; formula 1/4 − rel(scale_(−1/2) S, n) gives 1/4 − 0 and 1/4 − 1/2 | definition and formula agree | none |
| 13.2 | h(o, shift_c o); (e) with S = 0, S′ = o, n = shift_φ o | c = ind; φ = φ·(1 − 0); route identity rel(P′, n) = rel(P′, P + n) + rel(P, n) | (e) sharp | none |
| 13.3 | three lines; S = o², t a projection; diagonal t = (1, 1)ᵀ | left 0 or −1/2 ≤ 0; 2·ind n ≤ ind n + ind n; h(t·o, shift_c o) = c, h(o², shift_c o) = 2c | holds | none |
| 13.4 | x = scale_φ o, x′ = scale_(−φ) o; shift_c o and o | d² = 4φ² = 2φ·2φ, the source's 4φ gives 8φ²; rel = c = d | holds; (d) sharp | none |
| 13.5 | y = 1_ℓ, n = ev(1_(ℓ′)); bound with S = o², n = scale_c o and n = shift_c o | both sides ±1/4; abs(−2c) ≤ 2·c and 2c ≤ 2·c | holds; factor card ι needed on both terms | Check completed |
| Lean `isClosedSystem_finiteLength` | E = 0 | (L6) would give 0 = 1, and the relative size divides by len E = 0; `[Nontrivial E]` is in the signature | context holds | none |
| Lean `IsScalarCondition` | multiplicity of 4 | the additivity clause v(qq′) = v(q) + v(q′) is the first conjunct | excludes it | none |
| Lean `IsLatticeSystem.exists_isClosedSystem` | elaborated type | hypotheses h, chain, tails in its own signature; five conjuncts match 10.1 | context holds | new |

## Unresolved and for the human reviewers

These are carried over from the accepted review and unchanged.

- **Only source.** The one source, AAC26, is a machine-written, unrefereed Lean development. No refereed text states the headline theorems.
- **Where 12.1 belongs.** 12.1, squared Busemann limits in a pseudometric or CAT(0) space, could belong in CATZeroSpaces as an added section. CATZeroSpaces lists the boundary at infinity among what it does not treat, and the package declares no supplier addition (`additions.json` is empty). A port edits no other folder, so 12.1 stays here, with the reason given in Scope and ownership.
- **Licence.** The two licence notes of the review are unchanged. `sources.toml` records AAC26 as "author-page" for a raw GitHub URL of one file (Apache-2.0 per its note), and the other files were read from the same repository and commit. `IsLatticeSystem` and `IsClosedSystem` have the axioms of AAC26's `LatticeSystem` and `ClosedSubmoduleSystem` in the same order, with other carriers and declaration names.
- **Planned consumers.** Downstream consumers names two consumers that exist nowhere yet, RealisationOfMatrixRankFunctionalsPartII and EntropyProfilesAndGaussianModelsPartII. The section says so ("planned roadmaps; … nothing here rests on them").
- **ContinuousRankLatticesAndFiltrationsPartII.** It still states 2.2 with 2.4 and 12.1 itself. When it is next revised it should cite them here.

No untrusted text asked for any action outside this job, and nothing was quoted as suspicious. Only the module build, the gate, the dependency check and the `roadmaps` tools were run. No Lean command other than the module build was used.


Pull request: #7030 (roadmap/lattice-systems-with-real-scaling-and-places at f68dd28)
