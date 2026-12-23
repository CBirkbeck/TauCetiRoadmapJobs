# Review of CATZeroSpaces (pull request #8408 at a9fe7aa)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 182 changed lines since `c99ab60`. Checked in full: the three sections this pull request adds to CATZeroSpaces (5.3 rigidity across two half-spaces, 6.4 wedges of rays, 6.5 finite-support ℓ² products) and their four Lean declarations. Every route and Check was recomputed, each Lean statement was compared clause by clause with the README and with the consumer's use, the file elaborates with `sorry` warnings only, and the dependency and section checks are clean. Accepted with no finding. There are eight small corrections and two format notes, none blocking. The most useful: 6.5 writes Mathlib's ℓ² metric on finitely supported functions as `WithLp 2 (I →₀ Y)`, a type with no metric; the new needs are missing from the Dependencies and the supplier contracts; the fingerprint change has no record. Three of the corrections and one format note are about untouched text that an earlier review raised. One licence fact is left for the human reviewers.

## C01 — Mathlib's ℓ² metric on finitely supported functions is on `WithLp ((2 : ℝ≥0) : ℝ≥0∞) (I →₀ Y)`, not on `WithLp 2 (I →₀ Y)`

Two places identify the case of copies of one space with "Mathlib's `ℓ²` space `WithLp 2 (I →₀ Y)`": 6.5 (README line 804) and the docstring of `exists_pseudoMetricSpace_withLp_dfinsupp` (`Suggested.lean`, line 289). An implementer who writes that type gets no metric. The instance in `Mathlib/Analysis/Normed/Lp/Finsupp.lean` (with `Finsupp.dist_def`) is stated for `WithLp (↑p) (ι →₀ X)` with `p : ℝ≥0` and `[Fact (1 ≤ p)]`, and the pin has no instance `Fact (1 ≤ (2 : ℝ≥0))`. For `[MetricSpace Y] [Zero Y]` I elaborated `MetricSpace (WithLp 2 (ℕ →₀ Y))` and `MetricSpace (WithLp ((2 : ℝ≥0) : ℝ≥0∞) (ℕ →₀ Y))`, and neither instance is found. The consumer works around this: its `GroveSpace` is `WithLp ((2 : ℝ≥0) : ℝ≥0∞) (I →₀ TripodSpace)` with a scoped `Fact` instance. The mathematics is right. In both places, would you write the type as `WithLp ((2 : ℝ≥0) : ℝ≥0∞) (I →₀ Y)`, adding "given an instance `Fact (1 ≤ (2 : ℝ≥0))`, which Mathlib does not provide"?

## C02 — The new sections' needs appear on their *Needs:* lines but not in the Dependencies of Layers 5 and 6 or in the supplier contracts

6.4 makes ContinuumRandomTrees (§§1.1 and 1.3) a supplier of this roadmap, yet `## Exact supplier contracts` has no subsection for it. The Dependencies of Layer 6 (lines 841–842) still list only what 6.1–6.3 need, and those of Layer 5 (line 647) do not mention 5.3. The Mathlib declarations that the new routes use (`lp`, `Metric.gromovProduct`, `intermediate_value_Icc`, `DFinsupp`, `PiLp`, `PiLp.dist_eq_sum`, `Finsupp.dist_def`) are not under "From Mathlib". So a reader of the contracts does not learn that CATZeroSpaces now rests on ContinuumRandomTrees. The rule for supplier additions allows exactly these appended lines:
- a subsection `### From TauCetiRoadmap.ContinuumRandomTrees` naming §1.3 (the four-point characterization of real trees) and §1.1 (the definition), both used in 6.4;
- a sentence at the end of each Dependencies paragraph: "5.3 needs only Tau Ceti and Mathlib." and "6.4 needs the remark of Layer 1, Examples, and ContinuumRandomTrees §§1.1 and 1.3; 6.5 needs 6.1.";
- the Mathlib names under "From Mathlib".

## C03 — The change of the fingerprint of the roadmap's opening unit has no record

The pull request has no file under `goals/fingerprint-changes/`. The content repository's check, run on the merge of this head into `main`, reads the unit `CATZeroSpaces.0` (README line 1, its own text) as changed and unclassified. With three new sections the roadmap requires more, so the kind is `strengthened`, not `editorial`. Add the record with `tauceti-roadmap fingerprints --pr 8408 --kinds FILE`, giving that unit the kind `strengthened`.

## C04 — Another open pull request adds a different §5.3 to this roadmap

Pull request #8409 (ArithmeticTensorProductFormulaPartV) adds `### 5.3 The flat strip for two flats` at the end of Layer 5. This pull request adds `### 5.3 Rigidity across two half-spaces` there, and the two heads conflict in both files. Whichever merges second must renumber its addition and its citations.

## C05 — The description does not say what the pull request adds to CATZeroSpaces

The description says: "Supplier additions: `TauCetiRoadmap/CATZeroSpaces` (new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes)." The head does more:
- it adds three sections at the ends of two layers (§5.3 at the end of Layer 5, §§6.4 and 6.5 at the end of Layer 6);
- it appends four declarations to that roadmap's `Suggested.lean`;
- through 6.4, it makes ContinuumRandomTrees a new supplier of CATZeroSpaces.

A sentence that would cover this: "Supplier additions to `TauCetiRoadmap/CATZeroSpaces`: §5.3 (end of Layer 5) and §§6.4 and 6.5 (end of Layer 6), with four declarations appended to its `Suggested.lean`; §6.4 cites ContinuumRandomTrees §§1.1 and 1.3, a new supplier of CATZeroSpaces. Nothing else in that folder changes."

## C06 — Untouched text: 4.1 (README line 463) says that Tau Ceti has no existence theorem for Chebyshev centres

An earlier review raised this and it is not repaired. At the pin, `TauCeti.exists_isFrechetBarycenter` (`TauCeti/MeasureTheory/Measure/FrechetMean/Basic.lean`) is stated on proper spaces for every exponent `1 ≤ p` in `ℝ≥0∞`, so also for `p = ∞`. `TauCeti.isFrechetBarycenter_top_iff_isChebyshevCenter` (same file) turns the resulting barycentre into a Chebyshev centre. A true version of the sentence: Tau Ceti proves that Chebyshev centres exist on proper spaces, and has no uniqueness theorem for them. 4.1 gives existence without properness, and uniqueness. This is for a separate pull request.

## C07 — Untouched text: the comparison of 3.1 in `Suggested.lean` (`isGeodesicallyConvexSet_iff_convexAlongGeodesics`) holds by unfolding the definitions

An earlier review raised this and it is not repaired. I proved it in a scratch file in thirteen lines: `IsGeodesicSegment.convexAlong_iff`, then `simp` with the indicator unfolded in each direction. As a target it asks an implementer for little. Would you mark its docstring as a sanity check that the notion agrees with Tau Ceti's? This is for a separate pull request.

## C08 — Untouched text: the supplier contracts give two files for `cauchySeq_tendsto_of_complete` (line 894)

An earlier review raised this and it is not repaired. At the pin the declaration is in `Mathlib/Topology/UniformSpace/Cauchy.lean`; `Mathlib/Topology/MetricSpace/Cauchy.lean` does not contain the name. Drop the second file. This is for a separate pull request.

## N01 — The second Check of 5.3 (line 632) needs a tripod with unbounded legs

The map τ ↦ (the point at distance |τ| from `o` on one leg) is defined on all of ℝ only when that leg is a ray, as in the wedge of three rays of 6.4. A single ray `[0, ∞)` would serve equally well.

## N02 — Untouched text: some Checks and References describe how they were tested

These phrases record the drafting, not the mathematics: "checked on 300 rational configurations" (line 145), "checked exactly on the grid of sixteenths" (345), "checked for `n ≤ 30`" (348), "checked exactly on 300 rational families" (433), "checked for integers" (584), and "not consulted" (979, 981). An earlier review raised them and they are not repaired. This is for a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 5.3 `dist_eq_norm_of_halfSpaces`, `≤` | `k x ≥ 0 ≥ k y`; zero `w` of `k` on `[x, y]` (IVT along `lineMap`) | `d(fx,fy) ≤ ‖x−w‖ + ‖w−y‖ = ‖x−y‖` | holds for every continuous `k` | none |
| 5.3 `≥`, steps 2 and 3 | `y = x + s(a−x)`, `t = 1/s`; Stewart at `a = (1−t)x + ty`; case `x = a` | `d(fx,fa) = t‖x−y‖`, `d(fa,fy) = (1−t)‖x−y‖`; reduces to `(1−t)‖x−b‖² ≤ (1−t)d(fx,fb)²`; `x = a`: `‖x−y‖ = 0` | holds; strict `k a > 0`, `k b < 0` used | none |
| 5.3 CAT(0) ⇒ CN at every fraction | `dist_sq_le` at `m` with `d(a,m) = tD`, `d(m,b) = (1−t)D` | `(1−t)t²D² + t(1−t)²D² − t(1−t)D² = 0` | holds | none |
| 5.3 Checks | ℓ¹ map at `τ = 1, −1, 2, −3`; 10⁵ random same-sign pairs; one-leg map | `d(f1,f(−1)) = 2`; `f2 = (2,0)`, `f(−3) = (2,1)`: `1` vs `5`; `0` violations; one-leg: `0` vs `2` | true; legs must be rays | N01 |
| 5.3 Lean against README | `#check` with explicit instances; `E = 0` | clause for clause equal; `E = 0` has no pair with `k a > 0 > k b`, vacuous | agree | none |
| 6.4 distance and carrier `wedgeOfRays` | `r e_δ`, `r′ e_δ′` in `lp 1`; `r = 0` | `‖·‖₁ = |r−r′|` for `δ = δ′`, `r + r′` otherwise; `0` for every `δ` | agree | none |
| 6.4 four-point condition | products `min(r,r′)` or `0`; 2·10⁵ random quadruples, four rays, vertex allowed; four unit leaves | pairing sums `= Σr − 2·(product sums)`; `0` violations; all three sums `4` | holds | none |
| 6.4 CAT(0) through the Layer 1 remark | unit tripod; 10⁵ random triples on three rays | `1 ≤ (4+4)/2 − 4/4 = 3`; `0` violations; `(a−c/2)² ≤ (a²+b²)/2 − c²/4 ⟺ (a−c)² ≤ b²` | holds | none |
| 6.4 completeness and lines | radii of a Cauchy sequence; one ray; two rays by signed radius | across rays `r + r′ ≥ max(r,r′)`; `[0,∞)` holds no line; `τ ≥ 0 ≥ σ` gives `τ − σ` | holds; `Nontrivial ρ` needed | none |
| 6.5 metric, metric space, CAT(0) | three or four families in one finite `J`; `I` empty; one factor | reduces to `PiLp 2` over `J` (6.1, induction); one point; `X_i` itself | holds | none |
| 6.5 charts | `g_i` on `J`, `o_i` off `J`; universe of `F` | `Σ_J ‖v_i−w_i‖² = ‖v−w‖²`; `g 0 = (o_i)`; reindexing `J ≃ Fin n` keeps `F : Type` | holds | none |
| 6.5 Check "not complete" | partial sums of `Σ 2⁻ⁿ eₙ`, `y` supported in `[0, N]` | `d(sₙ, y)² ≥ 4^−(N+1)` for `n > N` | true | none |
| 6.5 Lean, which `dist` | explicit `#check`; `inferInstance` on `WithLp 2 (Π₀ i, X i)` | every `dist` and `Isometry` is through `m`; no global instance | statement as README | none |
| 6.5 comparison with Mathlib | `WithLp 2 (ℕ →₀ Y)`; `WithLp ((2:ℝ≥0):ℝ≥0∞) (ℕ →₀ Y)` | neither instance is found; Mathlib's needs `p : ℝ≥0`, `Fact (1 ≤ p)` | type wrong as written | C01 |
| 3.1 comparison (untouched) | proof in a scratch file | 13 lines: `convexAlong_iff`, `simp` on the indicator | holds by unfolding | C07 |
| 4.1 prose (untouched) | `exists_isFrechetBarycenter` at `p = ⊤` | `hp : 1 ≤ p`, `p : ℝ≥0∞`, `[ProperSpace Y]` | sentence false | C06 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.4 | ContinuumRandomTrees §1.3 | yes, on main | yes: a nonempty geodesic space is a real tree iff it satisfies the four-point condition | the wedge is nonempty and geodesic for nonempty `ρ` |
| 6.4 | ContinuumRandomTrees §1.1 | yes, on main | yes: the definition of real trees | used for the comparison only, not in the Lean statement |

- Downstream use: ArithmeticTensorProductFormulaPartX 3.10 (rigidity for modular prices), 5 clauses: a pseudometric with the CN inequality at every fraction → its 2.2(ii), then the hypothesis of §5.3; `E` → §5.3; continuous `k` → §5.3; isometric on `{k ≥ 0}`, on `{k ≤ 0}` and at one strict cross pair → §5.3; the conclusion → §5.3.
- Downstream use: its 3.1 (the star metric and its lines) → the distance, four-point and lines clauses of §6.4; its 3.2 (distance D on groves) → §6.5 for copies of the tripod, in the `Finsupp` form subject to C01; its 3.4 (charts on binary products) → the charts clause of §6.5 with a two-element index.
- Earlier review of this folder: it had no findings; its C01, C02, C03 and N01 are not repaired, all in untouched text, and are carried here as C06, C07, C08 and N02. As a record, the head keeps the README at the merge base line for line (182 insertions, 0 deletions; no layer or item removed or renumbered).
- Library declarations opened at the pin: 19 (Mathlib: the `Finsupp` ℓᵖ instance and `Finsupp.dist_def`, `Metric.gromovProduct`, `intermediate_value_Icc`, `PiLp.dist_eq_sum`, `PiLp.dist_eq_of_L2`, `AffineMap.lineMap`, `lp`, `Isometry`, `DFinsupp`, `cauchySeq_tendsto_of_complete`; Tau Ceti: `IsGeodesicSegment.dist_sq_le`, `IsGeodesicSpace`, `IsCATZeroSpace`, `IsCATZeroSpace.of_isometry`, `ConvexAlongGeodesics`, `IsGeodesicSegment.convexAlong_iff`, `exists_isFrechetBarycenter`, `isFrechetBarycenter_top_iff_isChebyshevCenter`).
- Cross-roadmap citations resolved: 2 (ContinuumRandomTrees §§1.1 and 1.3, on main). The consumer's four contract lines for §§5.3, 6.4 and 6.5 were also checked against the added text.
- Dependency check: `depcheck: 101 roadmaps, 450 edges, 0 problem(s)`, with no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against c99ab60ec787 (CYCLE, UNRESOLVED and HELD block)`. All automatic checks passed at this head.
- Elaboration: `Suggested.lean` elaborates with 23 `sorry` warnings and nothing else. The one-tactic probe (`simp`, `rfl`, `infer_instance`, `tauto`, `simp_all`, `norm_num`, `aesop`) closes none of the three new theorems. The elaborated types of the four new declarations match their README statements, and none lost a binder.
- Overlap check: read ContinuousRankLatticesAndFiltrationsPartII, CATZeroSpacesPartII, InjectiveMetricSpacesAndTightSpans, CoarseGeometryOfGroupsDictionary, OptimalTransport and OperatorMonotoneFunctionsAndMatrixMeans. Finite ℓ² products: ContinuousRankLatticesAndFiltrationsPartII §6.1(a), an open pull request, states them on `PiLp 2`, and the owner is CATZeroSpaces (on main, §6.1, and §6.5 for families). Real trees in general belong to CATZeroSpacesPartII §3.4 (open) and ContinuumRandomTrees §1.3 (cited); the wedge of 6.4 belongs to neither. Nothing else is shared.
- Filed text: none found.

Source independence: changed passages only; 3 passages (the statements of 5.3, 6.4 and 6.5) compared with 1 source (openai/math, `EllipticRank/Star/Growth/Rigid.lean` at commit 25d68c0), and nothing is shared beyond the hypotheses, whose names, binders and generality differ. The change adds no locator, so the largest share is Sturm's, as on `main`. No layer is added, removed or reordered, so the contents were not compared.

Research link: Layer 4 is the fixed point lemma of Bruhat–Tits (1972) that ReductiveGroupsPartII uses for buildings, and Layers 1 and 3 are Berg–Nikolaev (2008) / Sato (2009) and Sturm (2003). The added 5.3, 6.4 and 6.5 serve the star-scene theorem of ArithmeticTensorProductFormulaPartX, whose source library carries `rigid` (Star/Growth/Rigid.lean). This rests on the README and on that file.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets published mathematics for the added 5.3, carried by openai/math as `rigid` (read). Headlines: Sturm, Contemp. Math. 338 (AMS 2003); Bruhat–Tits, Publ. Math. IHÉS 41 (1972); Sato, Arch. Math. 93 (2009), venues verified via Crossref and Numdam; 6.4 is a metric tree, 6.5 ℓ² products; field mathematics; no cited author is CBirkbeck.

## Not verifiable

- The consumer's locators for the wedge and the groves in openai/math (`Star/Hub.lean`, `Star/Grove.lean`) were not read; 6.4 and 6.5 were checked by computation instead.
- Sturm's text was not opened this round (the publisher's landing page refused the request); the change cites no locator in it.

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- 5.3 (`dist_eq_norm_of_halfSpaces`, `Suggested.lean` line 254) restates the theorem `rigid` of openai/math (`EllipticRank/Star/Growth/Rigid.lean`, commit 25d68c0) for any pseudometric space with the CN inequality at every fraction. Names and binders differ, and the hypotheses come in the same order. Its licence was not read.
