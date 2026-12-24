# Review of CATZeroSpaces (pull request #8408 at 79e6dc6)
**Verdict:** accepted

**Summary.** An incremental re-review of the 25 lines changed since `a9fe7aa`: 6.5 and its docstring now name Mathlib's ℓ² type on finitely supported functions correctly, and the Dependencies of Layers 5 and 6 and the supplier contracts name what the added sections 5.3, 6.4 and 6.5 need. Each added line is true, agrees with the *Needs:* lines and with the pinned Mathlib, and no statement changed; the description now says all of it. Accepted with no finding; three small corrections (one about the two §5.3 additions, two on text this pull request did not write) and two format notes, none blocking. One licence fact is left for the human reviewers.

## C01 — Another open pull request adds a different §5.3 to this roadmap

Pull request #8409 (ArithmeticTensorProductFormulaPartV) adds `### 5.3 The flat strip for two flats` at the end of Layer 5, where this one adds `### 5.3 Rigidity across two half-spaces`; the two heads conflict in both files. The second to merge renumbers its addition and its citations. The description says so and gives the order (#8409 first), so nothing is asked now.

## C02 — Untouched text: 4.1 (README lines 463–464) says that Tau Ceti has no existence theorem for Chebyshev centres

At the pin, `TauCeti.exists_isFrechetBarycenter` (`TauCeti/MeasureTheory/Measure/FrechetMean/Basic.lean`) gives a Fréchet barycentre on proper spaces for every exponent `1 ≤ p` in `ℝ≥0∞`, and `TauCeti.isFrechetBarycenter_top_iff_isChebyshevCenter` (same file) turns the one at `p = ∞` into a Chebyshev centre. A true sentence: Tau Ceti proves existence of Chebyshev centres on proper spaces and has no uniqueness theorem for them; 4.1 gives existence without properness, and uniqueness. For a separate pull request.

## C03 — Untouched text: the supplier contracts give two files for `cauchySeq_tendsto_of_complete` (README lines 899–900)

At the pin the declaration is in `Mathlib/Topology/UniformSpace/Cauchy.lean`; `Mathlib/Topology/MetricSpace/Cauchy.lean` does not contain the name. Drop the second file. For a separate pull request.

## N01 — The second Check of 5.3 (line 632) needs a leg of infinite length

The map τ ↦ (the point at distance |τ| from `o` on one leg) is defined on all of ℝ only when that leg is a ray, as in the wedge of three rays of 6.4; "a wedge of three rays" or a single ray `[0, ∞)` would say it.

## N02 — Untouched text: some Checks and a reference say how they were tested

"checked exactly on the grid of sixteenths" (line 345), "checked for `n ≤ 30`" (348), "checked exactly on 300 rational families" (433), "checked for integers" (584) and "not consulted" (997) record the drafting, not the mathematics. For a separate pull request.

## Deferred findings

- D01 — stands

## Previous findings

The previous report (of `a9fe7aa`) had no finding; its small corrections and format notes at this head:

- C01 — repaired: "`WithLp ((2 : ℝ≥0) : ℝ≥0∞) (I →₀ Y)`, with the distance of `Finsupp.dist_def`, given an instance `Fact (1 ≤ (2 : ℝ≥0))`, which the pinned Mathlib does not declare", in 6.5 and in the docstring.
- C02 — repaired: "5.3 needs only Tau Ceti and Mathlib."; "6.5 needs 6.1; 6.4 needs the remark on the four-point condition … and ContinuumRandomTrees §§1.1 and 1.3."; three Mathlib entries; `### From TauCetiRoadmap.ContinuumRandomTrees`.
- C03 — not repaired: deferred (D01).
- C04 — stands as stated in the description; written again as C01.
- C05 — repaired, in the description: "§6.4 cites ContinuumRandomTrees §§1.1 and 1.3, a new supplier of CATZeroSpaces (on main)."
- C06, C07 — not repaired: untouched text, written again as C02 and C03.
- N01 — not repaired: line 632 still reads "on a tripod with centre `o` … on one leg"; written again as N01.
- N02 — not repaired: untouched text, written again as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 6.5, comparison with Mathlib (changed) | `I`, `Y : Type`, `[MetricSpace Y] [Zero Y] [Fact (1 ≤ (2 : ℝ≥0))]`; the type `WithLp ((2 : ℝ≥0) : ℝ≥0∞) (I →₀ Y)` | `PseudoMetricSpace` and `MetricSpace` both synthesize (`Finsupp.instPseudoMetricSpaceWithLpOfNNReal`, `Finsupp.instMetricSpaceWithLpOfNNReal`) | type right as written | none |
| 6.5, "the pinned Mathlib does not declare" the `Fact` | `Fact (1 ≤ (2 : ℝ≥0))` by `infer_instance` with all of Mathlib imported | synthesis fails | sentence true | none |
| 6.5, "the distance of `Finsupp.dist_def`" | `Finsupp.dist_def` at `p = 2` | `dist f g = (Σ_i d(f i, g i)^2)^(2⁻¹)`, the README's `d(x, y)² = Σ_i d(x_i, y_i)²` | agree | none |
| Dependencies of Layer 5 (added sentence) | *Needs:* line of 5.3 | Tau Ceti `IsGeodesicSegment.dist_sq_le`; Mathlib `intermediate_value_Icc`, `AffineMap.lineMap`; no section, no roadmap | agree | none |
| Dependencies of Layer 6 (added sentence) | *Needs:* lines of 6.4 and 6.5 | 6.4: the Layer 1 remark (line 209), ContinuumRandomTrees §§1.1, 1.3; 6.5: 6.1 | agree | none |
| "From Mathlib" entries (added) | each name and file opened at the pin | `intermediate_value_Icc` in `Topology/Order/IntermediateValue.lean`; `lp` in `Analysis/Normed/Lp/lpSpace.lean`; `Metric.gromovProduct` in `Topology/MetricSpace/GromovProduct.lean`; `PiLp`, `PiLp.dist_eq_sum` in `Analysis/Normed/Lp/PiLp.lean`; `Finsupp.dist_def` in `Analysis/Normed/Lp/Finsupp.lean` | all found where cited | none |
| 5.3 Check 2 (untouched since `a9fe7aa`) | a leg of finite length `1`, `τ = 2` | no point at distance `2` on the leg | map undefined unless the leg is a ray | N01 |

The rows for the untouched statements stand as in the previous review, of `a9fe7aa`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 6 Dependencies, contracts (for 6.4) | ContinuumRandomTrees §1.3 | yes, on main (`### 1.3 The four-point condition`) | yes: geodesic and four-point condition gives a real tree | same citation as the *Needs:* line of 6.4 |
| Layer 6 Dependencies, contracts (for 6.4) | ContinuumRandomTrees §1.1 | yes, on main (`### 1.1 Real trees and segments`) | yes: the definition of real trees | comparison only |

- Changed passages: 6 read (the 6.5 sentence, its docstring, two Dependencies sentences, three Mathlib entries, the ContinuumRandomTrees subsection); no statement, hypothesis or Lean signature changed; the added lines hold no hidden text, no HTML and no gap.
- Library declarations opened at the pin: 7 (`Finsupp.dist_def` and the `Finsupp` ℓᵖ instances, `intermediate_value_Icc`, `lp`, `Metric.gromovProduct`, `PiLp`, `PiLp.dist_eq_sum`).
- Cross-roadmap citations resolved: 2 (above). The consumer's citations of §§5.3, 6.4 and 6.5 (ArithmeticTensorProductFormulaPartX 3.1, 3.2, 3.4, 3.10) still meet the sections; its 3.2 uses `Finsupp.dist_def`, as 6.5 now says.
- Title and description read against this head and the change from the merge base (199 insertions, 0 deletions, 4 headings and 4 declarations added): the supplier additions, the new supplier, "a sentence in the Dependencies of each of Layers 5 and 6, three entries under its Mathlib supplier contracts and a subsection for ContinuumRandomTrees; no existing line of that folder changes" and the order against #8409 all hold.
- Dependency check: `depcheck: 122 roadmaps, 564 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against c99ab60ec787 (CYCLE, UNRESOLVED and HELD block)`. Every automatic check passed; no change outside the pull request's two folders.
- Elaboration: `Suggested.lean` elaborates with 23 `sorry` warnings and nothing else.
- Overlap check: read ContinuousRankLatticesAndFiltrationsPartII, CATZeroSpacesPartII, MetricPoincareInequalities, ContinuumRandomTrees (as the previous review did; the change adds no object); finite ℓ² products: owner CATZeroSpaces §6.1; real trees: ContinuumRandomTrees §1.3, cited by 6.4; the other §5.3 of #8409 is a different statement (C01).
- Filed text: none found.

Source independence: changed passages only; 6 passages compared, none carries a source locator or reproduces a source's wording (they name library declarations and sections); the change adds no locator and no layer, so the largest share and the contents stand as on `main`.

Research link: Layer 4 is the fixed point lemma of Bruhat–Tits (1972) that buildings use, and Layers 1 and 3 are Berg–Nikolaev (2008), Sato (2009) and Sturm (2003), as the README's sources give them. The added 5.3, 6.4 and 6.5 serve the star-scene theorem of ArithmeticTensorProductFormulaPartX; this rests on the two READMEs.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets published mathematics for the added 5.3, carried by openai/math as `rigid` (read). Headlines: Sturm, Contemp. Math. 338 (AMS 2003); Bruhat–Tits, Publ. Math. IHÉS 41 (1972); Sato, Arch. Math. 93 (2009), venues verified via Crossref and Numdam; 6.4 is a metric tree, 6.5 ℓ² products; field mathematics; no cited author is CBirkbeck.

## Not verifiable

- The seeded sample's targets lie outside the changed passages except 5.3, 6.4 and 6.5, whose statements did not change and cite no source locator; no locator was reopened this round.
- The formal source the consumer names for 5.3, 6.4 and 6.5 (openai/math) was not opened this round.

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- 5.3 (`dist_eq_norm_of_halfSpaces` in `TauCetiRoadmap/CATZeroSpaces/Suggested.lean`) states, for pseudometric spaces with the CN inequality at every fraction, a theorem an earlier review found in openai/math as `rigid`; that repository's licence was not read.
