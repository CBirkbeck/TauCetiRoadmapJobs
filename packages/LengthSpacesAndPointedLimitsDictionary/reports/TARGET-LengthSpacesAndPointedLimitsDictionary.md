# TARGET-LengthSpacesAndPointedLimitsDictionary: triage report

## Verdict

The verdict is `design`, under the name LengthSpacesAndPointedLimitsDictionary (the suggested name, unused anywhere). There is no base and no owner.

None of the four filed definitions is owned by a roadmap on main, an open roadmap pull request, a board package or the pinned libraries:

- pointed Gromov–Hausdorff convergence, with pmGH;
- the metric tangent cone;
- the Euclidean cone over a metric space;
- piecewise Riemannian metrics.

Neither is the sub-Riemannian distance named in the filed scope sentence. No open board target plans the same theory, so nothing is merged. The target does not continue an existing roadmap in its own direction, so it is not a Part II.

## Inputs read

- **The brief, and issue #34078 in full** (`gh issue view`). The issue text equals the brief: nothing was truncated.
- **The filed text itself is inconsistent.** Its scope sentence names the length metrics of sub-Riemannian structures and of "uniformly Euclidean L∞ metrics", and its "Builds on" names suppliers for both: a "planned unit Hörmander condition", OptimalTransport 8.1, SmoothBundlesConnections B2.2 and a "planned unit Symmetric tensor field". But its definition list has only four entries, and its "why" paragraph counts four. The generality decisions below resolve this.

## Consolidation with open board targets

I read the full issue texts of #34082, #34080, #34079 and #34081, and the board summaries of the rest.

**PolyhedralAndCubicalComplexesDictionary (#34082): one shared construction, no merge.**

- Its unit "Polyhedral complex" says that an M_κ-polyhedral complex carries "the length pseudometric induced by the cells".
- Its unit "Complex of simplices" covers geodesic simplices of M_κ.
- The filed piecewise Riemannian unit generalises exactly that pseudometric, from M_κ simplices to Riemannian simplices.
- Everything else differs: pointed limits, tangent cones and Euclidean cones here; cube complexes, links, right-angled Artin groups, special cube complexes and immersions there.

That is one shared construction, not two designs of one theory. Merging would give an incoherent roadmap. The brief sets the boundary instead:

- the polyhedral dictionary owns the M_κ notion;
- §2.1 here states the general one, with an agreement Check;
- the polyhedral dictionary is a supplier (complexes of simplices), so it comes earlier in the merge order;
- it must not consume §1.3, which would close a cycle.

Both targets list Lafont–Ruffoni. That paper uses only M_κ cell complexes (lafont-ruffoni line 638–645), which falls on the polyhedral side.

**CoarseGeometryOfGroupsDictionary (#34080): unrelated.** It covers quasi-isometries, hyperbolic groups, boundaries and convergence actions. Its "length space" wording refers to Cayley graphs. Asymptotic cones are not in it.

**Other targets: unrelated.**

- MeanCurvatureFlowDictionary (#34079): Brakke flows and tangent flows of flows, not metric tangent cones.
- HigherTeichmullerTheoryDictionary (#34081): projective convexity and Anosov representations. It leaves the Hilbert metric out.
- KPZ, ECH and LanglandsParameters: unrelated.

## Ownership search

The tools were `roadmaps grep` (heads of the open roadmap pull requests, then main), direct reads of the READMEs on main, the board `packages/` listing, and greps of the pinned Mathlib and Tau Ceti. The board-packages index lists no package under review. None of the 26 open roadmap pull requests matched any pattern below.

| Object | Search | Finding |
| --- | --- | --- |
| Pointed GH / pmGH | `pointed (measured )?Gromov`, `Gromov.Hausdorff` by roadmap | GromovHausdorffProkhorov is compact only. Its "Scope and ownership" excludes "locally compact or noncompact spaces and the pointed GHP distance for locally finite measures". ContinuumRandomTrees excludes the same. OptimalTransport 14.5 cites Gigli–Mondino–Savaré theorems under pmG, without defining pmG or pmGH. StableLevyTrees and the random-tree roadmaps are compact rooted GHP. No definition anywhere. |
| Metric tangent cone | `tangent cone` | All hits are algebraic tangent cones, Mathlib `tangentConeAt`/`posTangentConeAt`, or the tangent cones of currents in GeometricCurrents. No metric tangent cone. |
| Asymptotic cone | `asymptotic cone`, `tangent cone at infinity` | Only RicciFlow, where it is the recession cone of a convex set in curvature space. Not metric. |
| Euclidean cone | `Euclidean cone`, `metric cone`, `cone over`, `κ-cone`, `warped product` | RiemannianGeometry (cone over a submanifold of the sphere, smooth), GeometricCurrents (Euclidean cones in ℝⁿ), SemiRiemannianFoundations §2.6 (smooth warped products). Tau Ceti has the smooth warped metric `Bundle.ContMDiffRiemannianMetric.cone` (`TauCeti/Geometry/Manifold/Riemannian/Cone.lean`). No metric cone over a metric space; CATZeroSpaces' scope has neither cones nor M_κ complexes. |
| Piecewise Riemannian / M_κ | `piecewise (Euclidean\|Riemannian\|hyperbolic\|spherical)`, `M_κ` | No match on main or in pull requests. M_κ complexes appear only in the board target #34082. |
| Length spaces | `length space`, `intrinsic metric`, `path metric` | Completed/HopfRinow Layer 4 owns the metric length-space API, delivered in Tau Ceti as `TauCeti.IsLengthSpace`, `TauCeti.IsGeodesicSpace` and `TauCeti.intrinsicEDist`. Cited, not redefined. |
| Sub-Riemannian / Hörmander | `sub-Riemannian`, `Carnot.Carath`, `Hörmander condition`, `bracket.generating` | Only an aside in YoungIntegrationAndRoughPaths and the Mihlin–Hörmander multiplier condition in CriticalDispersiveScattering. DifferentialGeometry Layer 4 has distributions and involutivity but no bracket-generating condition. The filed "planned unit Hörmander condition" exists nowhere, so §2.2 states it under the "No gaps" rule. |
| L∞ / uniformly Euclidean metrics | `L∞ metric`, `uniformly Euclidean`, `measurable Riemannian` | No match. |
| Pointed limits in Ricci flow | SingularRicciFlows, RicciFlow | Smooth pointed Cheeger–Gromov closeness only (SingularRicciFlows, Conventions 4). A different notion. |

The roadmaps named by the filed text as context:

- PolyhedralAndCubicalComplexes exists only as the board target #34082.
- HyperkahlerAndQuaternionKahlerGeometry exists nowhere: not on main, not in the open-PR index (`roadmaps list`), not on the board.

## Generality decisions

1. **§1.1.**
   - Convergence is defined for arbitrary pointed metric spaces with proper limits, as in Burago–Burago–Ivanov Definition 8.1.1. Gigli–Mondino–Savaré adapt that definition and cite it as such (gms-convergence line 1197). Their Remark 3.27 (line 1222–1225) says properness is customary but not needed for the approximating spaces.
   - The common-space form uses Tau Ceti's `IsMetricCoupling` on X ⊕ Y. This avoids quantifying over a universe of ambient spaces.
   - The ball-wise form holds only for length spaces (dong-song-pmt line 253–259), and the brief keeps that hypothesis.
   - pmGH follows gms-convergence line 457–459, (3.1a,b): locally finite nonzero measure, base point in the support. Its convergence is Definition 3.24 and Proposition 3.28 (line 1199–1240). The test functions must have bounded support (line 1236), because the measures are infinite in general. The filed wording "weak convergence of the measures in the common space" is corrected accordingly.
2. **Uniqueness of pointed limits among proper spaces is stated**, although the filed text excludes "uniqueness of limits". The filed tangent-cone entry ("unique when ... converges as t → 0⁺") and its Checks 1 and 3 assert uniqueness, which needs that fact.
3. **§1.2 adds asymptotic cones and moving base points.**
   - Asymptotic cones: Sun–Zhang define them and note that they do not depend on the base point (sun-zhang-collapsing line 192–201). Li–Wang (line 136) and Deruelle–Schulze–Simon use them.
   - Moving base points: Mohsen's Theorem A is stated for x_n → x (mohsen-tangent-groupoid line 137–145).
4. **§1.3 corrections.**
   - Cross-section metric: the cross-section at radius 1 carries 2 sin(min(π, d)/2), not d_Z.
   - Product metric: k-symmetric cones need the ℓ² product, which is Mathlib's `WithLp 2`. Mathlib's plain `Prod` metric is the sup metric.
   - Measure convention: the filed density r^{N−1} counts the total dimension, while Ketterer's r^N counts the cross-section dimension (ketterer-cones line 81 and line 2308–2332).
   - Filed Check 1: correct only with the angle (intrinsic) metric on the sphere, not with Mathlib's chordal `Metric.sphere` metric.
5. **§2.1.**
   - Two non-examples are added. Two vertices joined by edges of lengths 1/n are distinct points at distance 0, so d is only a pseudometric. A ray of edges of lengths 2^{−n} gives a metric that is not complete.
   - Bridson's theorem is recorded as background (Bridson–Haefliger Theorem I.7.50, as cited at lafont-ruffoni line 641) and not stated.
   - Berdnikov–Guth–Manin's use is the bi-Lipschitz class on finite complexes: Theorem B (bgm-degrees line 76–78) and §3.3 (line 1171–1183, "simplexwise Riemannian metric", Proposition 3.5).
6. **§2.3 is kept**, at the generality of Agrachev–Barilari–Boscain Definition 3.2: a Euclidean bundle U with a bundle map U → TM, whose rank may vary (abb-subriemannian line 2696–2725).
   - Mohsen's free family of Hörmander vector fields (mohsen-tangent-groupoid line 59–66) and his quotient norms (line 1230–1252) are special cases.
   - The distance is defined for every structure; bracket generation is only sufficient for finiteness (line 3347–3371, Exercise 3.38).
   - Chow–Rashevskii (Theorem 3.31, line 3136–3139) is left out, as filed.
   - Admissible curves: Lipschitz and absolutely continuous admissible curves give the same distance (§3.6, line 4103–4117).
7. **"Uniformly Euclidean L∞ metrics" are deferred.**
   - No filed definition entry and none of the ten papers uses them. Each paper's extraction was grepped for "L∞ metric", "uniformly Euclidean", "measurable metric" and "L∞-metric", with zero hits.
   - Deruelle–Schulze–Simon use metric spaces d₀ that are bi-Lipschitz to Euclidean space and satisfy a Reifenberg condition on tangent cones (dss-ricci-pinched line 71–104).
   - Lee–Naber–Neumayer's rectifiable Riemannian spaces (lnn-dp-convergence line 374–387) are a different notion.

## Where each paper uses the definitions (witnesses)

| Key | Witness lines | Content |
| --- | --- | --- |
| bps-noncollapsed | 95, 129–133, 158–162, 178–179, 598, 680–682, 1018 | (1.3) tangent cones C(Z); Theorems 1.1, 1.4, 1.6; notation; Burago–Burago–Ivanov Chapter 3 for cones; metric measure cone |
| sun-zhang-collapsing | 89–90, 160–201, 632 | Theorem 1.2 flat cones; Definition 2.1 pointed distance; tangent and asymptotic cones; Example 3.12 |
| mohsen-tangent-groupoid | 43–45, 59–66, 137–145, 1224–1290 | tangent cone after Gromov; Hörmander and CC metric; Theorem A; §8 and Theorem 8.1 |
| szekelyhidi-kerd | 31–33, 96–99, 203–209, 1893 | length metric on X_reg and completion (3); Theorem 4; Theorem 36 |
| dss-ricci-pinched | 71–104, 122, 170, 225–246 | (1.3) Euclidean tangent cones; Theorems 1.2, 1.3; initial metric cones |
| cvz-torelli | 221–223 | Theorem 1.13: GH limit and rescaling limits |
| dong-song-pmt | 57–78, 235–259 | Theorem 1.3 with induced length metric; §2.3 pGH and pmGH |
| li-wang-shrinkers | 136, 178–185 | asymptotic metric cone; Theorem 1.3 pointed closeness |
| bgm-degrees | 76–78, 1171–1183 | Theorem B; nearly Euclidean CW complexes, simplexwise Riemannian |
| lafont-ruffoni | 638–645 | piecewise constant curvature cell complexes, Bridson–Haefliger I.7.50 |
| gms-convergence | 457–459, 1197–1248, 3127 | (3.1); Definition 3.24, Remarks 3.25 and 3.27, Proposition 3.28; [15] is Burago–Burago–Ivanov |
| ketterer-cones | 48–51, 81, 2308–2336 | cone pseudometric; measure; Definition 5.1; Remark 5.2 (Burago–Burago–Ivanov 3.6.17) |
| abb-subriemannian | 2683–2745, 2780, 2817, 3132–3139, 3347–3371, 4103–4117 | Definitions 3.1–3.4, 3.8, 3.14, 3.30; Theorem 3.31; §3.2.2; §3.6 |

## Suppliers verified

- **GromovHausdorffProkhorov** 1.2, 1.4, 6.1 and "Scope and ownership".
- **TopologicalDataAnalysis** 5.4.
- **OptimalTransport** 8.1, 14.1, 14.5 and §15.6.
- **Completed/HopfRinow** Layer 0 (C¹ conventions, piecewise-C¹ comparison, open submanifolds) and Layer 4 (length-space API).
- **DifferentialGeometry** Layer 4 (distributions; Tau Ceti `IsInvolutiveDistribution`) and Layer 12.
- **SmoothBundlesConnections** B2.2.
- **CATZeroSpaces**, scope only.
- **Mathlib and Tau Ceti names**, all grepped in the pins:
  - Mathlib: `GromovHausdorff.GHSpace`, `Manifold.riemannianEDist`, `Manifold.pathELength`, `IsRiemannianManifold`, `VectorField.mlieBracket`, `Bundle.ContMDiffRiemannianMetric`, `Dilation`, `WithLp` product metric instances, `MeasureTheory.Measure.toSphere`, `homeomorphUnitSphereProd`, `MeasureTheory.Measure.measurePreserving_homeomorphUnitSphereProd`;
  - Tau Ceti: `TauCeti.IsLengthSpace`, `TauCeti.IsGeodesicSpace`, `TauCeti.intrinsicEDist`, `TauCeti.IsCorrespondence`, `TauCeti.distortion`, `TauCeti.ghDist_eq_iInf_distortion`, `TauCeti.IsMetricCoupling`, `TauCeti.MetricMeasureSpace`, `Bundle.ContMDiffRiemannianMetric.cone`.
- **No rescaled-metric type synonym** exists for noncompact spaces in either pin, so §1.2 defines one.

## Sources

**Fetched through the sources service.**

- The ten cited papers. Fetching by DOI failed with "network trouble": arXiv's search API answered HTTP 429, and the publisher landing pages had no PDF link or answered 403. All ten were then fetched by arXiv id.
- Gigli–Mondino–Savaré: the same file and sha as the OptimalTransport manifest's arXiv v1.
- Ketterer.
- Lee–Naber–Neumayer, fetched to test the L∞ question.
- Agrachev–Barilari–Boscain, the authors' draft of 6 February 2019 from Davide Barilari's page, recorded as `author-page`.
- Berdnikov–Guth–Manin came through OCR, because 172 of its 225 pages had no text layer.

**Not read; hand-recorded `uncertified`.**

- Burago–Burago–Ivanov, DOI 10.1090/gsm/033: www.ams.org answered HTTP 403.
- Bridson–Haefliger, DOI 10.1007/978-3-662-12494-9: Springer is a paywalled publisher.

Each carries only locators that an open source cites: Gigli–Mondino–Savaré, Bruè–Pigati–Semola, Ketterer and Lafont–Ruffoni.

**No `needs-references.toml` is written.** Every definition the design needs has an open source. The design may request Burago–Burago–Ivanov if it wants that book's §8.2 numbering.

**Numbering** is from the arXiv versions and the Agrachev–Barilari–Boscain draft. The `version_note` of each manifest entry says which.

## Untrusted text

The issue texts and sources contained no instructions addressed to the worker. Nothing suspicious was found.

## Files written

- `packages/LengthSpacesAndPointedLimitsDictionary/target.md`
- `packages/LengthSpacesAndPointedLimitsDictionary/sources.toml` (16 entries)
- this report
