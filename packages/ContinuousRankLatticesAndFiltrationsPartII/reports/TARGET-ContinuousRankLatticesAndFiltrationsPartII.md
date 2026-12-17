# TARGET-ContinuousRankLatticesAndFiltrationsPartII: triage report

**Verdict: `part-ii`**, base ContinuousRankLatticesAndFiltrations. The name is kept as filed. The brief is `packages/ContinuousRankLatticesAndFiltrationsPartII/target.md`, and the manifest is `packages/ContinuousRankLatticesAndFiltrationsPartII/sources.toml` (AAC26, KL97). No text is missing, so there is no `needs-references.toml`.

## What was read

- **The filed target.** The brief quotes the issue form truncated, so I read the full text of board issue #36760: §§15–22, "Not in this roadmap", Known sources, Licence.
- **The base.** The base triage brief (`packages/ContinuousRankLatticesAndFiltrations/target.md`) and the full base issue #36759, for the filed definitions of §§9–14 that the Part II cites: L² filtrations, the joint rank measure, d, m, M, ∗ and ID_deg.
- **Roadmaps.**
  - CATZeroSpaces on main, all of it.
  - LengthSpacesAndPointedLimitsDictionary (#6314), Layers 2–3 and Scope.
  - SlopesOfHermitianVectorBundles §§3.1–3.3 (main) and DiophantineApproximationAndTranscendence §2.5 (main).
  - The ArithmeticTensorPricesPartII brief (V1/V2).
- **Pinned Tau Ceti.**
  - TauCeti/Topology/MetricSpace/CATZero.lean, CATZero/Geodesic.lean, CATZero/Contractible.lean and Busemann.lean;
  - TauCeti/MeasureTheory/Measure/FrechetMean/CATZero.lean and Empirical.lean;
  - TauCeti/Analysis/GradientFlow/MoreauYosida/Convex.lean;
  - TauCeti/Order/HarderNarasimhan/Basic.lean.

## Consolidation with open targets and designs

- **TARGET-ContinuousRankLatticesAndFiltrations (#36759).** This is the base. Its brief lists the whole content of this target as owned by the Part II ("Not in this roadmap"), and owns only §§1–14. The two share suppliers but no theory, so they do not merge. The Part II continues the base in the same direction: from L² filtrations with d, M and ∗ to their CAT(0) geometry.
- **DESIGN-ArithmeticTensorPricesPartII (#36550).** Its V1/V2 are Busemann convexity, the crossing inequality and a "tensor-free metric theorem" for classes of pseudometrics on finite sets. The only common supplier is CATZeroSpaces 1.1, 2.1 and 6.2. There are no shared objects, so no merge.
- **Board packages.** I grepped every `packages/*/target.md` and `README.md` for Hadamard spaces, ultralimits, Busemann functions, Euclidean cones, inductive means, L² filtrations and radial actions. The only hits are the base brief, the ArithmeticTensorPricesPartII brief (an unrelated ultralimit of local laws) and LengthSpacesAndPointedLimitsDictionary. The board-packages index lists no package under review.

## Ownership searches

`roadmaps grep` (main and the 380 open heads), `roadmaps overlaps CATZeroSpaces`, and grep of pinned Mathlib and Tau Ceti.

| Object (filed §) | Found | Verdict |
| --- | --- | --- |
| midpoint characterisation, quadrilateral, Busemann convexity, convex sets, projections, barycentres, circumcentres, fixed points, products, normed spaces (used throughout) | CATZeroSpaces 1.1, 1.3, 2.1, 3.1–3.4, 4.1–4.2, 6.1–6.2 (main; only #5417, a metadata change, touches it); Tau Ceti `TauCeti.IsCATZeroSpace`, `TauCeti.IsGeodesicSegment.dist_sq_le`, `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le`, `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace`, `TauCeti.subsingleton_frechetBarycenters_two` | supplier; filed clauses that repeat them are imported, not restated (brief, Scope) |
| projections are 1-Lipschitz (15(c)); convex subsets are CAT(0) (21(a)) | CATZeroSpaces 3.3 and 6.1, both as remarks with proofs | imported |
| Busemann limits (15(d)) | Tau Ceti `TauCeti.busemann`, `TauCeti.lipschitzWith_busemann`, `TauCeti.tendsto_busemannApprox` (isometric rays, linear form); no CAT(0) concavity, no squared form | partly owned by Tau Ceti; the squared form is c times it (G2); concavity and the inequality are new |
| cone structures on CAT(0) spaces, box sum, flat sets (16) | "Euclidean cone" only in LengthSpacesAndPointedLimitsDictionary 3.1 (the construction C(Z) over a metric space) and in RiemannianGeometry and GeometricCurrents (smooth cones); "radial action" only as the action variable of IntegrableSystems | new here; another object than LengthSpaces 3.1 |
| cone of L² filtrations, the vector building (17) | no hit for "L² filtration", "vector building", "spherical building", "Goldman–Iwahori", "space of norms" or "ℝ-filtration"; "Tits building" only as a simplicial complex in ArithmeticKTheory | new |
| opposite filtrations (19) | only Hodge-theoretic opposite filtrations (PadicHodgeTheory, ShimuraData) | new |
| canonical filtration of a supermodular degree (20) | finite-dimensional Harder–Narasimhan filtrations: SlopesOfHermitianVectorBundles 3.1–3.3, ArakelovGeometryAndAbelianHeights 1B (open revision #3027 only; main has no 1B), AutomorphicLFunctionsAndLocalFactors AL.3.10.5, DiophantineApproximationAndTranscendence §2.5, Tau Ceti `TauCeti.RankDegree` (ℕ-valued rank) | continuous-rank form is new; the others are Checks and references |
| rescaled ultralimits of metric spaces (21) | no hit for "metric ultra…" or "ultraproduct of metric"; ultrapowers of operator algebras (CStarClassification, CategoricalOperatorAlgebras, FactorRigidity); asymptotic cones as proper Gromov–Hausdorff limits (LengthSpaces 2.4); nothing in Mathlib or Tau Ceti (Mathlib/ModelTheory/Ultraproducts.lean and Order/Filter/FilterProduct.lean are first-order and germ products) | new; base T5(d) owns ultraproducts of lattices, a boundary to watch (brief, Risks) |
| cube inequality / Enflo type 2 (22(a)) | "Enflo" only for Enflo's Banach space (BanachSpaceTheory); "roundness" only for quadratic forms | new |
| inductive means (22(b)) | no hit; Tau Ceti has strong consistency of empirical Fréchet barycentres (FrechetMean/Empirical.lean), a different statement | new |

`roadmaps resolve` on the brief reports no unknown cross-roadmap citation and no unknown Lean name inside TauCetiRoadmap. I checked every Tau Ceti and Mathlib name in the brief by grep in the pinned trees. The Mathlib names are `Ultrafilter`, `SeparationQuotient`, `Metric.complete_of_convergent_controlled_sequences` (Topology/MetricSpace/Cauchy.lean), `IsIsometricSMul`, `PiLp`, `PiLp.dist_eq_of_L2` and `WithLp.prod_dist_eq_add`.

## Why part-ii, and why one roadmap

The target cites the base for its objects and restates none of them. It adds the metric geometry of the same L² filtrations, so it continues the base in the same direction. The base is a board target that has been triaged but not designed, and its brief already hands this content to the Part II.

Two strands, T15, T16, T21 and T22, are pure Hadamard-space results. T21 and T22 are not even used by T17–T20. A continuation of CATZeroSpaces would also be a natural home for them. But that continuation is not filed, and the target files these results as its own final targets. So the brief keeps them here, with three requirements:
- they are stated without lattice hypotheses;
- they are named by their mathematics;
- they can be designed before the base design exists (brief, Dependency order).

## Mathematical checks and catches

I checked the route of every section, so that each status claim and generality decision in the brief rests on a computation of my own.
- **T15.**
  - (a) Approximate CN points converge.
  - (b) The uniqueness computation gives 0.
  - (c) The decreasing family argument holds.
  - (d) (c²t² − d²)/(2t) = (ct − d)(ct + d)/(2t), and the time-1/t strong convexity inequality gives d(n, γ(1))² ≤ (1 − 1/t)d(n, γ(0))² + c² − 2b_t.
  - (e) The circumcentre argument gives the bound r, and the orbit barycentre is the projection.
- **T16.**
  - (a) a·x is the time-a point of the segment from 0 to x, by the characterisation in T15(b). This gives a⟨x, y⟩ ≤ ⟨a·x, y⟩, and the scaling axiom forces equality.
  - (b) The p_t formula: the norm of ((1 − t)x) ⊞ (ty) equals the bound for ‖p_t‖², and the pairing criterion holds by concavity.
  - (b) The projection clause holds, using p ⊞ t·u ∈ K for a convex cone K.
  - (c) Associativity on flat sets: the norms and both pairings agree.
- **T17.** The CN inequality of (1/2)(x ∗ y) reduces exactly to M(z, x) + M(z, y) ≤ M(z, x ∗ y). The M(x, x) and M(y, y) terms cancel, using M(x ∗ y, x ∗ y) = M(x, x) + M(y, y) + 2M(x, y) and M(x, x ∗ y) = M(x, x) + M(x, y) from base T13(a).
- **T18.**
  - (a) The upper-set formula of base T10 gives the image measure directly.
  - (b) Pairings increase: base T14(a)'s ID_deg term at ⊤ is unchanged, because m(f∘y) = m(y).
  - (b) The C^(1/2) bound holds.
- **T19.**
  - (a) The complement claims hold, from ν on the antidiagonal, and so does the converse.
  - (b) See G9.
- **T20.**
  - (a) σ ≤ μ_x and the integrand t − a.
  - B ≥ 0 is forced whenever val(⊤) > 0: test y = const_1 and y = const_(−1).
- **T22.**
  - (a) The induction sum.
  - (b) The recursion, and a_k ≤ V/(k + 1).
  - (c) The quadrilateral inequality together with Pythagoras.

Catches, all binding on the design (brief, G1–G9):
- **G1.** Completeness only where projections, barycentres, circumcentres or limits are taken (CATZeroSpaces convention). The filed text assumes Hadamard throughout.
- **G2.** T15(d) is c times Tau Ceti's `TauCeti.busemann` of the unit-speed ray. The design defines no second Busemann function.
- **G3.** The last clause of T16(b) (filed status T2, "not outlined") has a three-line route: x ⊞ t·v = (1 + t)·p_(t/(1+t))(x, v), and CATZeroSpaces 2.1 on subsegments ending at v.
- **G4.** T20 can be strengthened:
  - (b) also gives deg(⊤) = m(h);
  - h is unique, since ‖h′‖² ≤ ⟨h′, h⟩ and ‖h‖² ≤ ⟨h, h′⟩;
  - the integral-bound hypothesis is necessary, and ‖h‖ is the least nonnegative B;
  - "bounded above on P" is redundant.

  The source states existence only. Its theorem in IioBotMem.lean (`AACx5 line 168`) concludes with ∃ s, and its hypothesis structure (`AACx5 lines 18–24`) includes the redundant bound.
- **G5.** T22(a) holds in every pseudometric space with the quadrilateral inequality.
- **G6.** T22(b) holds for any finite weighted family with its barycentre; the orbit form is the case z = orbit, b = p. T22(c) holds for any three sets with proj_A(B) ⊆ C. The filed hypothesis K(S) ∩ K(T) = K(S ∩ T) is unused, as the filed route itself says.
- **G7.** Completeness of rescaled ultralimits holds for every ultrafilter, with no countable incompleteness, by the n(i) ∈ ℕ ∪ {∞} argument. This is exactly AAC26's proof (MU/CAT0Ultralimits/CompleteSpace.lean, `AACx3 lines 29–55`), which has no hypothesis on 𝒰. So the filed status T2 ("not outlined") becomes T1.
- **G8.** The image-measure clause of T18(a) is used in T17's route (for dilations), so it must come before T17. The filed order places it after. The forms of dilation, truncation and discretisation are base T9; they are not restated.
- **G9.** The first equivalences of T19(b) and the sublattice clause have a complete route:
  - stochastic order of the measure with tails val(S ⊓ x_a) against the reflection of the one with tails val(S ⊓ x′_(−a));
  - the layer-cake formula;
  - continuity in rank distance.

  The filed text leaves them to the source (status T2).

No filed statement was found false.

## Sources

- **AAC26.**
  - Repository AndrewVSutherland/alpoge-anon-claude. The latest commit is still 91ea0fd (2026-12-16T17:17:34Z, checked with read-only `gh api`).
  - The `src` subtree (3,632 entries, not truncated) contains all 33 paths the filed text names.
  - Fetched through the sources service, author-page with the edition author named in the URL: RadialMetricAction.lean, into the package manifest. Ten more files went into scratch manifests: IsCompleteCAT0, SeparationQuotientMetricSpace, CompleteSpace, MaxBound, IioBotMem, DistLePow, ValueEqZero, TendstoLimUnderEqGe2, FilterEqLim, DistBound.
  - Witnesses:
    - the cone-structure axioms match the filed §16 (`AAC26 lines 17–20`);
    - box sum and flat-set data (`AAC26 lines 27–33`);
    - the source's own complete-CAT(0) class (IsCompleteCAT0.lean, `AACx1 line 17`), so the design must restate on Tau Ceti's class;
    - the slope-maximiser statement (`AACx4 lines 75–77`) matches T20(a).
  - The manifest locator is folder-level, and the gate's manifest text check passes.
- **KL97** (Numdam, open-repository, certified). §2.4.2 begins at `KL97 line 652`. Lemma 2.4.2 (completeness, `KL97 line 661`) and Lemma 2.4.4 (CAT(κ) ultralimits, `KL97 line 688`) are on printed p. 132 (running head at `KL97 line 660`). It covers nonprincipal ultrafilters on ℕ only, so it is a classical counterpart of T21(b) and not a supplier.
- **Not cited.**
  - Sturm 2003: the DOI landing page at ams.org answers 403, one web search found no author copy, and I stopped looking.
  - Bridson–Haefliger (paywalled).
  - Stuhler 1976 and Grayson 1984 (comparison only, carried by SlopesOfHermitianVectorBundles).

  No statement or route needs any of them, so nothing is requested.

## Suspicious text

None. The issue and the fetched files contain no instructions to the worker.

## Left for the design

- Translate the base citations through the base design's numbering table once it exists.
- Read the status T2 files: BoxMatrixIdentityEq, ValueEqZero, ExistsTopComapBound and TopComapBoundConstData for T19(b)–(c); MaxBound, FilterEqLim, PolynomialMvPolynomial and IioBotMem for T20(b).
- Choose a name for the cone structure that comes from its mathematics.
