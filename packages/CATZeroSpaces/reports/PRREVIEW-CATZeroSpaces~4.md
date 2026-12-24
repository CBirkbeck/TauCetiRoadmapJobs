# Review of CATZeroSpaces (pull request #8408 at a9fe7aa)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 182 changed lines since `c99ab60`. Checked in full: the three sections the pull request adds to CATZeroSpaces (5.3 rigidity across two half-spaces, 6.4 wedges of rays, 6.5 finite-support ℓ² products) and their four Lean declarations; every route and Check was recomputed, each Lean statement was compared clause by clause with the README and with the consumer's use, and the file elaborates with `sorry` warnings only. Accepted with no finding; seven small corrections and two format notes, none blocking. The most useful: 6.5 names Mathlib's ℓ² metric on finitely supported functions on a type that carries no metric, the new needs are absent from the Dependencies and the supplier contracts, and the fingerprint change has no record. Two corrections and one format note concern untouched text. One licence fact is left to the human reviewers.

## C01 — Mathlib's ℓ² metric on finitely supported functions lives on `WithLp ((2 : ℝ≥0) : ℝ≥0∞) (I →₀ Y)`, not on `WithLp 2 (I →₀ Y)`

6.5 (README line 804) and the docstring of `exists_pseudoMetricSpace_withLp_dfinsupp` identify the case of copies of one space with "Mathlib's `ℓ²` space `WithLp 2 (I →₀ Y)`". An implementer who writes that type finds no metric on it. The instances of `Mathlib/Analysis/Normed/Lp/Finsupp.lean` are stated for `WithLp p (ι →₀ X)` with `p : ℝ≥0` and `[Fact (1 ≤ p)]`, and the pin has no instance `Fact (1 ≤ (2 : ℝ≥0))`: for `[MetricSpace Y] [Zero Y]`, `PseudoMetricSpace (WithLp 2 (ℕ →₀ Y))` and `PseudoMetricSpace (WithLp ((2 : ℝ≥0) : ℝ≥0∞) (ℕ →₀ Y))` both fail to synthesize. The consumer's `GroveSpace` uses the second type with a scoped `Fact` instance. The mathematics is right; in both places, would you write the type as `WithLp ((2 : ℝ≥0) : ℝ≥0∞) (I →₀ Y)`, "given `Fact (1 ≤ (2 : ℝ≥0))`, which Mathlib does not provide as an instance"?

## C02 — The needs of the new sections are on their *Needs:* lines only, not in the Dependencies of Layers 5 and 6 or in the supplier contracts

6.4 makes ContinuumRandomTrees (§§1.1 and 1.3) a supplier of this roadmap, but `## Exact supplier contracts` has no subsection for it; the Dependencies of Layer 6 (lines 841–842) still say only what 6.1–6.3 need and those of Layer 5 (line 647) do not mention 5.3; `lp`, `Metric.gromovProduct`, `intermediate_value_Icc`, `DFinsupp`, `PiLp`, `PiLp.dist_eq_sum` and `Finsupp.dist_def` are not under "From Mathlib". A reader of the contracts does not learn that CATZeroSpaces now rests on ContinuumRandomTrees. The appended lines that would say it: a subsection `### From TauCetiRoadmap.ContinuumRandomTrees` naming §1.1 (real trees) and §1.3 (the four-point characterization), used in 6.4; a sentence at the end of each Dependencies paragraph ("5.3 needs only Tau Ceti and Mathlib." and "6.4 needs the remark of Layer 1, Examples, and ContinuumRandomTrees §§1.1 and 1.3; 6.5 needs 6.1."); the Mathlib names under "From Mathlib".

## C03 — The fingerprint change of the roadmap's opening unit has no record

The pull request has no file under `goals/fingerprint-changes/`, and the content repository's check, run on the merge of this head into `main`, reads the unit `CATZeroSpaces.0` (README line 1, its own text) as changed and unclassified. With three new sections the roadmap requires more, so the kind is `strengthened`. Add the record with `tauceti-roadmap fingerprints --pr 8408 --kinds FILE`.

## C04 — Another open pull request adds a different §5.3 to this roadmap

Pull request #8409 (ArithmeticTensorProductFormulaPartV) adds `### 5.3 The flat strip for two flats` at the end of Layer 5, where this one adds `### 5.3 Rigidity across two half-spaces`; the two heads conflict in both files. The second to merge renumbers its addition and its citations. The description already says so and gives the order (#8409 first), so this pull request is the one that renumbers.

## C05 — The description does not say that the addition gives CATZeroSpaces a new supplier

The description's paragraph "Supplier additions: CATZeroSpaces §5.3 … and §§6.4–6.5 … nothing else in that folder changes" is right about the sections and the declarations, but leaves out that §6.4 cites ContinuumRandomTrees §§1.1 and 1.3, which CATZeroSpaces on `main` does not use. A sentence that would cover it: "§6.4 cites ContinuumRandomTrees §§1.1 and 1.3, a new supplier of CATZeroSpaces (on main)."

## C06 — Untouched text: 4.1 (README line 463) says that Tau Ceti has no existence theorem for Chebyshev centres

At the pin, `TauCeti.exists_isFrechetBarycenter` (`TauCeti/MeasureTheory/Measure/FrechetMean/Basic.lean`) gives a Fréchet barycentre on proper spaces for every exponent `1 ≤ p` in `ℝ≥0∞`, and `TauCeti.isFrechetBarycenter_top_iff_isChebyshevCenter` (same file) turns the one at `p = ∞` into a Chebyshev centre. A true sentence: Tau Ceti proves existence of Chebyshev centres on proper spaces and has no uniqueness theorem for them; 4.1 gives existence without properness, and uniqueness. For a separate pull request.

## C07 — Untouched text: the supplier contracts give two files for `cauchySeq_tendsto_of_complete` (line 893)

At the pin the declaration is in `Mathlib/Topology/UniformSpace/Cauchy.lean`; `Mathlib/Topology/MetricSpace/Cauchy.lean` does not contain the name. Drop the second file. For a separate pull request.

## N01 — The second Check of 5.3 (line 632) needs a leg of infinite length

The map τ ↦ (the point at distance |τ| from `o` on one leg) is defined on all of ℝ only when that leg is a ray, as in the wedge of three rays of 6.4; "a wedge of three rays" or a single ray `[0, ∞)` would say it.

## N02 — Untouched text: some Checks and a reference say how they were tested

"checked exactly on the grid of sixteenths" (line 345), "checked for `n ≤ 30`" (348), "checked exactly on 300 rational families" (433), "checked for integers" (584) and "not consulted" (981) record the drafting, not the mathematics. For a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 5.3, `≤` | `k x ≥ 0 ≥ k y`; zero `w` of `k` on `[x, y]` | `d(fx,fy) ≤ ‖x−w‖ + ‖w−y‖ = ‖x−y‖` | holds | none |
| 5.3, `≥` against `b` | `y = x + s(a−x)`, `t = 1/s`; `x = a` | `x + t(y−x) = a`; `d(fx,fa) = t‖x−y‖`, `d(fa,fy) = (1−t)‖x−y‖`; CN reduces to `(1−t)‖x−b‖² ≤ (1−t)d(fx,fb)²`, `1−t > 0` | holds; strict signs of `k a`, `k b` used | none |
| 5.3, `≥` general | `y′ = y + s(b−y)`, CN at `z = fx` | `‖b−x‖² ≤ (1−t)d(fy,fx)² + t‖y′−x‖² − t(1−t)‖y−y′‖²` gives `‖y−x‖ ≤ d(fy,fx)` | holds | none |
| 5.3, CAT(0) ⇒ CN at every fraction | `dist_sq_le` at `m`, `D = d(a,b)` | `(1−t)t²D² + t(1−t)²D² − t(1−t)D² = t(1−t)D²(t + 1 − t − 1) = 0` | holds | none |
| 5.3 Checks | ℓ¹ map at `−1`, `1`, `2`, `−3`; mixed pair `σ ∈ [−1,0]`, `τ ≤ −1`; one-leg map | both branches give `(0,1)` at `−1`; mixed distance `σ − τ`; `d(f1,f(−1)) = 2`; `(2,0)`,`(2,1)`: `1` vs `5`; one leg: `0` vs `2` | true; leg must be a ray | N01 |
| 5.3 Lean against README | elaborated type read clause by clause | CN hypothesis with `d(a,m) = tD`, `d(m,b) = (1−t)D`; `hpos`, `hneg`, `ha`, `hb`, `hab`; conclusion `0 ≤ k x`, `k y ≤ 0` | agree | none |
| 6.4 carrier and distance | `r e_δ`, `r′ e_δ′` in `lp 1`; `r = 0`; `ρ` empty | ℓ¹ norm `|r−r′|` (same ray), `r + r′` (across); `0` for every `δ`; empty `ρ` gives the empty set, excluded by `Nonempty` | agree | none |
| 6.4 CAT(0) from the four-point condition | points `x, y, z, m`; `a ≥ b`, `c = d(x,y)` | `d(z,m) + c ≤ max(a,b) + c/2`; `(a−c/2)² ≤ (a²+b²)/2 − c²/4 ⟺ (a−c)² ≤ b²`; `a ≥ c/2` | holds | none |
| 6.4 Checks | four unit leaves; unit tripod; one ray | pairing sums `2+2 = 4` each; `1 ≤ (4+4)/2 − 4/4 = 3`; `[0,∞)` holds no isometric line | true; `Nontrivial ρ` needed | none |
| 6.4 completeness, lines | radii not tending to `0`; signed radius | across rays `r + r′ ≥ max(r, r′)`; `τ ≥ 0 ≥ σ` at distance `τ − σ`, `c 0` the vertex | holds | none |
| 6.5 metric, CAT(0) | finitely many families in one finite `J`; `I` empty; one factor | finsum has finite support (`d(0,0) = 0` off `J`); reduces to `PiLp 2` over `J`, 6.1 by induction; one point; `X_i` | holds | none |
| 6.5 charts | `g_i` on `J`, `o_i` off `J` | `Σ_J ‖v_i − w_i‖² = ‖v − w‖²`; `0 ↦ (o_i)`; finite sum of `F_i : Type` stays in `Type` | holds | none |
| 6.5 Check "not complete" | partial sums of `Σ 2⁻ⁿ eₙ`, `y` supported in `[0, N]` | `d(sₙ, y)² ≥ 4^−(N+1)` for `n > N` | true | none |
| 6.5 Lean, which metric | `Dist` and `PseudoMetricSpace` on `WithLp 2 (Π₀ i, X i)` | neither synthesizes globally, so every `dist`, `Isometry`, `IsCATZeroSpace` is through `m` | as README | none |
| 6.5 comparison with Mathlib | `WithLp 2 (ℕ →₀ Y)`; `WithLp ((2:ℝ≥0):ℝ≥0∞) (ℕ →₀ Y)` | neither instance found; Mathlib's needs `p : ℝ≥0`, `Fact (1 ≤ p)` | type wrong as written | C01 |
| 4.1 prose (untouched) | `exists_isFrechetBarycenter` at `p = ⊤` | `[ProperSpace Y]`, any `1 ≤ p`; equivalence with `IsChebyshevCenter` at `⊤` | sentence false | C06 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.4 | ContinuumRandomTrees §1.3 | yes, on main | yes: a nonempty geodesic space is a real tree iff it satisfies the four-point condition | the wedge is nonempty and geodesic for nonempty `ρ` |
| 6.4 | ContinuumRandomTrees §1.1 | yes, on main | yes: the definition of real trees | comparison only; not in the Lean statement |

- Earlier review of this folder (same head): it had no finding. Its remarks on the `Finsupp` type, the lists, the fingerprint record and the untouched text stand unrepaired and are carried here; its remark on the description is repaired in the description ("Supplier additions: CATZeroSpaces §5.3 … and §§6.4–6.5 … with their declarations"), except for the new supplier (C05). Its remark on the 3.1 comparison in `Suggested.lean` was not re-verified and is not carried.
- Record: 182 insertions, 0 deletions; no layer, item or id of the README at the merge base removed, renumbered or retitled.
- Downstream use: ArithmeticTensorProductFormulaPartX 3.10, 5 clauses: pseudometric with CN at every fraction → its 2.2(ii) and the hypothesis of §5.3; `E`, continuous `k`, the two half-spaces and the strict cross pair, the conclusion → §5.3. Its 3.1 → §6.4 (distance, real tree, lines through the vertex); its 3.2 → §6.5 for copies of one space (subject to C01); its 3.4 → the charts clause of §6.5.
- Library declarations opened at the pin: 11 (Tau Ceti `IsCATZeroSpace`, `IsGeodesicSpace`, `IsGeodesicSegment`, `IsGeodesicSegment.dist_sq_le`, `exists_isFrechetBarycenter`, `isFrechetBarycenter_top_iff_isChebyshevCenter`; Mathlib `Metric.gromovProduct`, the `Finsupp` ℓᵖ instances and `edist_def`, `cauchySeq_tendsto_of_complete`). No wedge, half-space rigidity or `DFinsupp` ℓ² metric exists in the pinned Mathlib or Tau Ceti.
- Dependency check: `depcheck: 119 roadmaps, 547 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against c99ab60ec787 (CYCLE, UNRESOLVED and HELD block)`. ContinuumRandomTrees names CATZeroSpaces only in a comparison sentence of its scope, not on a needs line: no cycle.
- Elaboration: `Suggested.lean` elaborates with 23 `sorry` warnings and nothing else. `infer_instance` closes neither the completeness nor the CAT(0) clause of 6.4; the three new theorems are not one-tactic statements. The elaborated types of the four new declarations match the README; none lost a binder. The added lines hold no hidden text and no HTML.
- Overlap check: read ContinuousRankLatticesAndFiltrationsPartII, CATZeroSpacesPartII, MetricPoincareInequalities, ContinuumRandomTrees; finite ℓ² products: owner CATZeroSpaces (§6.1 on main; the other two cite it); real trees: ContinuumRandomTrees §1.3 (cited by 6.4) and CATZeroSpacesPartII §3.4 (open, examples); the wedge of 6.4 and the rigidity of 5.3 are stated nowhere else; the other §5.3 of #8409 is a different statement (C04).
- Filed text: none found.

Source independence: changed passages only; 3 passages (the statements of 5.3, 6.4 and 6.5) carry no source locator and were not compared with a source text this round; the change adds no locator, so the largest share stays as on `main`; no layer is added, removed or reordered, so the contents were not compared.

Research link: Layer 4 is the fixed point lemma of Bruhat–Tits (1972) that buildings use, and Layers 1 and 3 are Berg–Nikolaev (2008), Sato (2009) and Sturm (2003), as the README's sources give them. The added 5.3, 6.4 and 6.5 serve the star-scene theorem of ArithmeticTensorProductFormulaPartX; this rests on the two READMEs.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets published mathematics for the added 5.3, carried by openai/math as `rigid` (read). Headlines: Sturm, Contemp. Math. 338 (AMS 2003); Bruhat–Tits, Publ. Math. IHÉS 41 (1972); Sato, Arch. Math. 93 (2009), venues verified via Crossref and Numdam; 6.4 is a metric tree, 6.5 ℓ² products; field mathematics; no cited author is CBirkbeck.

## Not verifiable

- The formal source the consumer names for 5.3, 6.4 and 6.5 (openai/math) was not opened this round; the three sections cite no locator and were checked by computation.
- The seeded sample's targets in Layers 1 to 4 and 5.2, 6.1, 6.2 lie in untouched text the change does not affect; their locators were not reopened.

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- 5.3 (`dist_eq_norm_of_halfSpaces` in `TauCetiRoadmap/CATZeroSpaces/Suggested.lean`) states, for pseudometric spaces with the CN inequality at every fraction, a theorem the earlier review found in openai/math as `rigid`; that repository's licence was not read.
