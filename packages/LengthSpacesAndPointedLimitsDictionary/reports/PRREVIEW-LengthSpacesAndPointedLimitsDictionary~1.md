# Review of LengthSpacesAndPointedLimitsDictionary (pull request #6314 at 32024bd)

**Verdict:** needs changes

**Summary.** One defect blocks the merge. 5.2's definition of a "sub-Riemannian manifold" admits non-Hausdorff manifolds. As a result, three sentences that call every sub-Riemannian manifold a metric space are refuted by the README's own line-with-two-origins Check, even though the Lean statements carry the right hypotheses. Two sentences of the pull-request description need correcting, and one *Needs:* reference is ambiguous.

## R01 (P2) — 5.2's "sub-Riemannian manifold" includes non-Hausdorff manifolds, so the README's claims that it is a metric space are false

5.2 says that `M` with a bracket-generating structure "is a sub-Riemannian manifold when moreover `M` is connected". Connectedness and bracket generation are the only conditions. Mathlib's manifolds need not be Hausdorff; that is why the Lean of 5.3 and 5.4 assumes `[T2Space M]` (and `[I.Boundaryless]` in 5.4).

The README's last Check of 5.3 is a counterexample to what the term is later used for. Take the line with two origins and the field `∂_x`:

- it is connected;
- `∂_x` spans the tangent space at every point, so the family is bracket-generating with step 1;
- finite dimension and rank hold.

It is therefore a sub-Riemannian manifold in the sense of 5.2, yet the Check computes `d_CC(0₁, 0₂) = 0`. Three statements then fail as written:

- **How to read the build.** It calls Rashevskii–Chow the theorem "which makes a sub-Riemannian manifold a metric space".
- **Conventions, Values.** It says the Layer 5 distances are finite "on a sub-Riemannian manifold (5.4), where they are metrics".
- **5.4.** It lists the hypotheses (connected, Hausdorff, boundaryless, …) and sums them up as "that is, a sub-Riemannian manifold (5.2)". Under 5.2's definition that phrase does not hold, and Hausdorff and boundaryless then read as redundant.

The pull-request summary repeats the omission: "for a connected bracket-generating structure that distance is a finite metric inducing the manifold topology".

This matters downstream. The Downstream consumers section routes Mohsen, Theorem A through "the metric space of 5.4". A consumer that cites the term from 5.2 inherits hypotheses under which the conclusion is false. ABB, Definition 3.2 names no separation axiom, so the README cannot lean on the source here.

The smallest repair is in 5.2: define a sub-Riemannian manifold as a connected, Hausdorff, boundaryless `M` with a bracket-generating structure. Finite dimension and finite rank are already standing assumptions of 5.2–5.4. With that change, all three sentences above are correct as written.

While editing, fix the citation as well. In ABB, Definition 3.2:

- connectedness is in the preamble;
- bracket generation is item (iii);
- the name "sub-Riemannian manifold" is given in the paragraph after (iii).

So cite "ABB, Definition 3.2 and the paragraph after it", not "Definition 3.2 (iii)". Also add "Hausdorff, boundaryless" to the sentence of the pull-request summary.

## C01 — The pull-request description says the roadmap carries GHP and `GHSpace` over to the pointed case

The description says the roadmap "carries the compact Gromov–Hausdorff–Prokhorov theory and Mathlib's `GromovHausdorff.GHSpace` over to pointed noncompact spaces". The roadmap does not do that. It defines pointed convergence and a capped distance between pairs of spaces, and builds no space of pointed classes. Its Scope excludes both the Polish structure of pointed classes and the pointed Gromov–Hausdorff–Prokhorov metric.

Repair: "It is the pointed, noncompact counterpart, at the level of convergence, of GromovHausdorffProkhorov and of Mathlib's `GromovHausdorff.GHSpace`."

## C02 — The pull-request description's Dependencies paragraph names no roadmap

The paragraph promises "the roadmaps the README cites by name and section", then lists none. The README uses two roadmaps, both on main:

- GromovHausdorffProkhorov 1.4, the coupling formula used in 1.2;
- Completed/HopfRinow Layer 0 (Checks of 2.2 and 5.3) and Layer 4 (length-space API).

It also cites the following for their declarations or for comparison:

- TopologicalDataAnalysis 5.4;
- OptimalTransport 3.9, 14.5, §15.6 and Layer 14;
- GeometricTopology §11.1;
- DifferentialGeometry Layer 4;
- CATZeroSpaces.

List these in that paragraph.

## N01 — 5.3's *Needs:* line reads as citing the wrong bullet of 2.1

"*Needs:* 5.2; 2.1 (third API bullet)" reads as the third API bullet of 2.1, which is about convergence of rescalings. What 5.3 uses is the definition of the rescaled space of 2.1, and it uses it in 5.3's own third API bullet. Write "2.1, for the third API bullet only", which matches "for the first Check only" later in the same line.

## Verified sound

| target | roadmap says | computed here / source side | agrees |
|---|---|---|---|
| Conventions, cone witness | radius-1 points over `d_Z = 4` at distance 2, not 1.819 | `√(2−2cos π) = 2`; `√(2−2cos 4) = 1.8186`; Ketterer Def. 5.1 (K = 0) truncates at π | yes |
| 1.1 Checks | closed thickening forces factor 2; `([0,1]∪{i},0)` has GH distance ≥ (i−1)/2 | `f(1) = 1−ε/2`: values < 1, so none within ε of `1+ε`, infimum exactly ε; diameter gap `i−1` | yes |
| 1.2 route | relation distortion ≤ 5ε, then use ε/6 | pair types give ε, ε+2ε, ε+4ε; `5ε/6 < ε`; GromovHausdorffProkhorov 1.4 formula on main matches | yes |
| 1.3 `PointedGHConverges.exists_isometryEquiv` | `h_n` distortion ≤ 6/n; ultrafilter limits; proper limits unique | 5/n + 1/n; Tau Ceti lemma needs compact target, nontrivial filter, as used; `(ℝ,0)` vs `(ℚ,0)` shows properness needed | yes |
| 1.4 `pointedGHConverges_iff_closedBall` | only the limit needs to be a length space | moves of 2δ and 4δ along almost-minimizing curves check; Dong–Song §2.3 assumes length `X_i`, a stronger hypothesis | yes |
| 1.5 `cappedPointedDist_triangle` | radii fit when `ε₂(ε₁+ε₂) ≤ 1/2` | `1/(ε₁+ε₂)+2ε₁ ≤ 1/ε₂ ⇔ 2ε₂(ε₁+ε₂) ≤ 1`, true as both < 1/2; strictness carried | yes |
| 1.5 `pointedGHConverges_iff_tendsto_cappedPointedDist`, Checks | `({0,a},0)` to a point: `min(1/2, a/2, 1/a)`; point to `(ℝ,0)`: 1/2 | admissible iff ε > a/2 or ε ≥ 1/a; a = 4 gives 0.25; `2/ε ≤ 2ε` forces ε ≥ 1 | yes |
| 1.6 one-sequence form | integrate over `B̄(p_n,R_n)`, not `X_n` | `X_n = [0,1]∪{n}`, `m_n = Leb+δ_n`: whole-space integral of 1 is 2, ball integral 1; GMS Def. 3.24 matches 1.6 | yes; source misprint below |
| 2.2 `isTangentCone_unique_of_tendsto` | convergence as c → ∞ gives the unique tangent cone | Lean uses `comap Subtype.val atTop` on positive reals, matching Conventions; follows from 1.3 along each sequence | yes |
| 2.2 Checks 3–4 | `4^ℤ` vs `2·4^ℤ`; `2^(−2^j)` rescales to `1+1/j` | j = 5: 1.2, 78643, 2.8e−10; 1 ∉ 2·4^ℤ; unit balls below `2^(1−2^j)` | yes |
| 2.3 Check | `(ℝⁿ, Leb/ω_n, 0)`; θ = ω_n | `Leb(B̄(x,t)) = ω_n tⁿ`; normalization by `t^(−n)` gives `θ = ω_n` | yes |
| 2.4 | base point irrelevant; half-line from 5 gives `([0,∞),0)` | `d(p,p′)/t_n → 0`; Sun–Zhang §2.1 remark before Lemma 2.3 says the same | yes |
| 3.1 `exists_metricSpace_euclideanCone` | the truncated cone formula is a metric | planar comparison and the `θ₁₂+θ₂₃ ≥ π` case check; Ketterer Def. 5.1, K = 0 | yes |
| 3.1 `exists_equiv_euclideanCone_angleSphere` | `[r,u] ↦ r·u` is an isometric bijection onto ℝⁿ | `‖ru−sv‖² = r²+s²−2rs⟨u,v⟩`, angle in [0,π]; n = 0: `AngleSphere 0` empty, both sides a point | yes |
| 3.1 Checks | chordal cone fails: `2 sin 1 ≈ 1.683` vs 2; untruncated `2|sin 2| ≈ 1.819` | 1.68294, 1.81859 | yes |
| 3.2 `properSpace_euclideanCone_iff`, Check | proper iff Z compact; two rays at angle 1: `2 sin(1/2) ≈ 0.959` vs ≥ 2 | 0.95885; closed balls are images of `[0,R]×Z` | yes |
| 3.3 / BPS Thm 1.4 (ii), Lemma 12.16 | k-symmetric = isometric to `ℝ^k × C(Z)`, ℓ² product | BPS texts read; sup metric gives 1 vs √2 at (1,1) | yes |
| 3.4 Checks | over circle of length 2π, N = 2: mass π; Ketterer's exponent gives 2π/3 | `2π·1/2 = 3.1416`, `2π·1/3 = 2.0944`; Ketterer Remark 5.2, measure `t^N dt` | yes |
| 3.5 Checks | `C_β`: diameter `2ε sin(πβ/2)` for β < 1; six points for β > 1 | max angle πβ; spacing > π/3 gives chords > ε; radius-ε circle holds ≤ 5 | yes |
| 4.1 Check | lengths 1, 1, 3: Gram determinant `1 − 49/4` | `⟨·,·⟩ = (1+1−9)/2 = −7/2`, det = −11.25 | yes |
| 4.2 Checks | ray of edges `2^(−n)`: gap ≥ `2^(−m−1)`; two-edge paths give distance 0 | tail sum from m+1 is at least `2^(−m−1)`; `2/n → 0` | yes |
| 4.3 headline (not in Lean) | finite complex: compact geodesic, bi-Lipschitz classes, constants L and 1/L | edge `[0,1]` lengths 1 and L give L, 1/L; Lean docstring explains why not statable | yes |
| 5.1 Checks | `[∂_x,·]^k (x^k ∂_y) = k! ∂_y`; ψ brackets `±ψ^(j)∂_y` | direct differentiation; ABB remark after Def. 3.1 and Ex. 3.38 read | yes |
| 5.2 definition | sub-Riemannian manifold = connected + bracket-generating | line with two origins satisfies it and has `d_CC(0₁,0₂) = 0` | no (R01) |
| 5.3 `SubRiemannianStructure.ccEDist_pos` | positive without bracket generation on Hausdorff M | Lean has `[T2Space M]`, finite E and F; ABB Lemma 3.36 and Step 3 match | yes |
| 5.3 Checks | Heisenberg lift ≤ `2√(π|c|)`; control `2/t`; Cantor curve | `z′ = (xy′−yx′)/2` encloses area; ABB Remark 3.6 example; Lipschitz excludes Cantor | yes |
| 5.4 `SubRiemannianStructure.rashevskii_chow` | finite, induces manifold topology | Lean hypotheses T2, connected, boundaryless, finite-dimensional; ABB Thm 3.31, Lemma 3.33 route matches | yes |
| 5.4 Check, `e^(−1/x²)` | path of length `2a+√δ` with `1/a² = ½ln(1/δ)` | δ = 1e−6: `φ(a) = 0.001 = √δ`, length 0.762 → 0 | yes |

- About 60 locators were opened in 14 certified sources and compared with the README; each said what the README attributes to it, apart from the GMS Proposition 3.28 misprint below, which the README already handles.
- `Suggested.lean` elaborates against the pins with `sorry` as the only warning. It has 27 declarations, 10 sorried theorems and no sorried data. `#check @` of each theorem matches the generality the README states.
- A one-tactic probe (`rfl`, `simp`, `infer_instance`, `trivial`, `aesop`) closed none of the five Layer 1 and Layer 3 theorems tried.
- Every Mathlib and Tau Ceti name in the supplier contracts exists at the pins, in the file named and with the stated meaning. This was checked for the sign of `VectorField.mlieBracket`, `IsMetricCoupling.comp` and the `MeasureTheory.Measure` namespace of the polar-decomposition names.
- Neither library has rescaled spaces, a Euclidean cone, the angle metric on the sphere or sub-Riemannian structures, so the roadmap duplicates nothing.
- Every roadmap section cited (GromovHausdorffProkhorov 1.4, 3.7, 6.3; Completed/HopfRinow Layers 0, 4; OptimalTransport 3.9, 14.5, §15.6, Layer 14; TopologicalDataAnalysis 5.4; DifferentialGeometry Layer 4; GeometricTopology §11.1; CATZeroSpaces) resolves on main.
- The repository's roadmap checks pass on this folder, and the change touches no path outside it.
- A predicate "every tangent cone at `x` is `k`-symmetric", written only from the declarations of `Suggested.lean`, elaborates.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | GromovHausdorffProkhorov 1.4 | yes, main | yes: formula, bound η on C, carriers in `Type` | 1.2 re-verifies the four inequalities for any universe |
| 2.1 | GromovHausdorffProkhorov 3.7 | yes, main | yes: scaling of compact classes | contrast only |
| 2.2 | Completed/HopfRinow Layer 0 | yes, main | yes: piecewise `C¹` comparison, restriction to open submanifolds | Checks only |
| 5.3 | Completed/HopfRinow Layer 0 | yes, main | yes: piecewise `C¹` infimum equals `Manifold.riemannianEDist` (HopfRinow Layer 0, corner-smoothing bullet) | first Check only, as its *Needs:* line says |
| Scope; 1.4 | Completed/HopfRinow Layer 4 | yes, main | yes: `TauCeti.IsLengthSpace`, `TauCeti.IsGeodesicSpace` | declarations exist at pin |
| Scope | TopologicalDataAnalysis 5.4 | yes, main | yes: `ghDist = ½·inf distortion` | declarations exist at pin |
| 1.6; Scope | OptimalTransport 3.9 | yes, main | yes: `TauCeti.MetricMeasureSpace` | finite on bounded sets, as stated |
| 1.6 Checks; Scope | OptimalTransport §15.6, 14.5, Layer 14; GromovHausdorffProkhorov 6.3 | yes, main | yes | compared or excluded, not consumed |
| Scope | GeometricTopology §11.1 | yes, main | yes: realizations | declarations exist at pin |
| Scope; 5.1 Checks | DifferentialGeometry Layer 4 | yes, main | yes: distributions, involutivity | declarations exist at pin |
| Scope | CATZeroSpaces | yes, main | n/a | ownership boundary only |

Downstream use: BPS, Theorem 1.4 (ii) ("every tangent cone at x is k-symmetric") can be stated with 2.2 (`IsTangentCone`), 3.3 (`WithLp 2` product with `EuclideanSpace`) and 3.1 (`EuclideanCone`, `coneDist`). The probe predicate elaborates.

Downstream use: Mohsen, Theorem A uses the following, all supplied:

- a free structure satisfying Hörmander's condition (5.1, 5.2);
- `d_CC` (5.3) and the metric space it gives (5.4, once R01 is repaired);
- rescalings `t⁻¹d_CC` along base points `x_n → x` (2.1, 2.2);
- pointed convergence (1.1).

The limit `G/H` is the consumer's own and is excluded by Scope.

Downstream use: Sun–Zhang, Theorem 1.2 uses a unique asymptotic cone (2.4 with 1.3) and a flat metric cone (3.5, 3.1). The gravitational instanton is the consumer's own.

Overlap check: read the following and found nothing shared.

- GromovHausdorffProkhorov and ContinuumRandomTrees: pointed convergence there is compact and rooted, and their scope excludes the noncompact case.
- Completed/HopfRinow.
- Open pull requests MapProjections (#4673), QuasiregularMaps (#5316) and CotangentLaplacianOfPlanarTriangulations (#6247): their simplexwise objects are not metrics on complexes.
- CATZeroSpaces and OptimalTransport.
- YoungIntegrationAndRoughPaths and GeometricMeasureTheory: Carnot groups are mentioned only in passing.
- RicciFlow and PositiveScalarCurvature: their "cones" are convex cones and cones of metrics.
- Varifolds and GeometricCurrents: these use measure-theoretic tangent cones.

depcheck: 24 roadmaps, 100 edges, 0 problem(s)

Source independence: ABB carries the largest share of locators, about 32 of about 98 and all in Layer 5. Next come Sun–Zhang (about 12), Mohsen (about 10), GMS and BPS (about 8 each).

- Layer 5 is ordered by its *Needs:* lines (5.1 → 5.2 → 5.3 → 5.4), not by ABB Chapter 3 section by section.
- Layers 1–4 take nothing from ABB.
- Ten locators and six prose passages were compared, with no shared wording beyond forced terms:
  - GMS Definition 3.24 with 1.6;
  - Sun–Zhang Definition 2.1 with 1.5;
  - ABB Definitions 3.1 and 3.4 with 5.1 and 5.3;
  - ABB Lemma 3.33 with the route of 5.4;
  - Ketterer Remark 5.2 with 3.2;
  - Dong–Song §2.3 with 1.1 and 1.4.

The roadmap is independent of its sources.

Research link: each of these papers was read, and its statement was mapped above or in the Downstream consumers section. The roadmap is the vocabulary in which they are stated:

- BPS (2024), Theorem 1.4;
- Sun–Zhang (2024), Theorem 1.2;
- Dong–Song (2025), Theorem 1.3;
- Mohsen (2024), Theorem A;
- BGM (2024), Theorem B.

## Not verifiable

- bbi-metric-geometry (BBI, Definition 8.1.1, Chapter 3, Theorem 3.6.17) and bridson-haefliger (Theorem I.7.50) are uncertified, so their text was not available. The README uses BBI only as adapted by sources that were read: GMS Definition 3.24, BPS §3.2 and Ketterer Remark 5.2. It names Bridson–Haefliger only in the Scope, through Lafont–Ruffoni §2.1.4, which was read.

Automatic checks set aside as false positives:

- The signature comparison's report that four Layer 5 declarations (`SubRiemannianStructure`, `horizontalFields`, `IsAdmissible`, `ccEDist`) dropped the fibre instances of `U`. The instances are present in the elaborated types.
- The citation scan's report that five backticked names exist in no library. They are declared in this roadmap's `Suggested.lean`.

## Source issues

- **Error** in gms-convergence at Proposition 3.28, item B4: the source says the integral of `φ ∘ f_n` is taken against `m_n` over all of `X_n`, where the proof leaves `f_n` arbitrary off `B_{R_n}(x̄_n)`; it should be the integral over `B_{R_n}(x̄_n)`, as `X_n = [0,1] ∪ {n}`, `m_n = Leb + δ_n` shows (the integral of 1 is 2, not 1); affects a stated result.

## For the human reviewers

- ABB was read in the authors' draft of 6 February 2019, from the authors' page. The README says its numbering is that of this draft, and the numbering was not checked against the 2020 Cambridge edition.
- The 4.3 headline (finite complexes) has no Lean statement, because the pins have no piecewise Riemannian metric and no simplexwise `C¹` path length. `Suggested.lean` says so in its docstring.
