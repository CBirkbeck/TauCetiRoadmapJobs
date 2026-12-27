# Review of CATZeroSpaces (pull request #9486 at 25ea784)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 99 changed lines since `2995feb`. I checked the added 3.5 and its two Lean theorems: the statements, the route (including Reshetnyak's inequality derived for field-valued pseudometrics), the Checks, the comparisons with 3.2, 3.4 and Tau Ceti's Moreau–Yosida resolvent, the placement and numbering, the build and the automatic checks. Accepted: there are no findings. Four small corrections remain (the missing fingerprint record, an unstated merge order with #9380, and two on untouched text), with two format notes, none blocking. Nothing is left for a human to decide.

## C01 — No record classifies the change to the fingerprint of `CATZeroSpaces.0`

Adding 3.5 changes the fingerprint of the roadmap's top unit `CATZeroSpaces.0` (README line 1, its own text, `1f54d1009557` → `1dfe5fe53dcd`). The pull request has no file under `goals/fingerprint-changes/`, so the change is unclassified, and whatever completion is recorded for that unit would carry over without anyone reading the change. `python3 .github/scripts/check_fingerprint_changes.py --base 2995feba0` reports this unit as UNCLASSIFIED and as the only one. The roadmap now asks for 3.5 on top of what it asked before, so the kind is `strengthened`. Repair: `tauceti-roadmap fingerprints --pr 9486 --kinds FILE` with that kind.

## C02 — This pull request and #9380 both append to `TauCetiRoadmap/CATZeroSpaces/Suggested.lean`, and no order between them is stated

Both add declarations after the file's last line, so the two heads conflict there: `git merge-tree` of this head with #9380's head (`0371f12`) reports a content conflict in that file, while the READMEs merge cleanly. The description's merge-order paragraph puts #8409 and #8408, which conflict with this head in the same way, before this pull request. It does not name #9380 (ExtractionOfGaussianFlagsPartIII), so a maintainer cannot tell which of the two is to be rebased. One sentence in the description, saying which merges first and that the other is rebased on it, would settle it.

## C03 — Untouched text: README 4.1, lines 529–530, says Tau Ceti has no existence theorem for Chebyshev centres, but the pin has one

The sentence "Tau Ceti has no existence or uniqueness theorem for Chebyshev centres" misdescribes the pin. `TauCeti.exists_isFrechetBarycenter` (`TauCeti/MeasureTheory/Measure/FrechetMean/Basic.lean`) holds for every exponent `p` with `1 ≤ p`, so also for `p = ⊤`. It gives a barycentre for a probability measure on a proper pseudometric space whose radius is finite at one point. `TauCeti.isFrechetBarycenter_top_iff_isChebyshevCenter` (same file) turns that barycentre into a Chebyshev centre when the distance functions are a.e.-strongly measurable. In a separate pull request, replace the blanket sentence with this qualified existence statement.

## C04 — Untouched text: the supplier contracts, line 832, place `cauchySeq_tendsto_of_complete` in two files

The declaration is in `Mathlib/Topology/UniformSpace/Cauchy.lean`. `Mathlib/Topology/MetricSpace/Cauchy.lean` exists at the pin but does not mention it. In a separate pull request, drop the second file.

## N01 — The two added theorems write out the pseudometric axioms that Mathlib's `PseudoMetric X K` bundles

In `TauCetiRoadmap/CATZeroSpaces/Suggested.lean`, lines 257–258 and 273–274 carry four hypotheses. `d_self`, `d_comm` and `d_triangle` are the three fields of `PseudoMetric` (`Mathlib/Topology/MetricSpace/BundledFun.lean`). `d_nonneg` follows from them in an ordered field (`0 = d x x ≤ d x y + d y x = 2 d x y`). Taking `(d : PseudoMetric X K)` would shorten both signatures and match the README's "pseudometric with values in K". A matter of taste.

## N02 — Untouched text: README Checks and references keep drafting phrases

Some phrases describe how the text was prepared rather than the mathematics: "checked on 300 rational configurations" (line 144), "checked exactly on the grid of sixteenths" (345), "checked for `n ≤ 30`" (348), "checked exactly on 300 rational families" (433), "checked for integers" (650) and "not consulted" (917, 919). A separate pull request could remove them and keep the mathematics.

## Previous findings

The previous report (round 10) read another pull request's head, #9380 at `0371f12`, and had no R-numbered findings.

- Its C01 (4.1 on Chebyshev centres): not repaired. The sentence stands at lines 529–530, untouched and unaffected by this change; it is C03 here.
- Its C02 (the second Cauchy file): not repaired, at line 832; it is C04 here.
- Its N01 and N02 concern 1.4 and its declarations, which #9380 adds and this head does not carry: they do not apply.
- Its N03 (drafting phrases): not repaired; it is N02 here.
- Its D01 and D02 only defer remarks of an earlier report that it does not quote: there is nothing to check.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 3.5 first statement (`penalizedBarycenter_gap`) | ℝ, `p_t = (1−t)x + ty`, `L = 0`, `w = (½, ½)`, `x = (0, 2)`, minimizer `b = 1` | LHS `½ + (y−1)²/2`; RHS `(y² + (y−2)²)/4 = ½ + (y−1)²/2` | equality for every `y`; with `W` in place of `W/2`, `y = 2` gives `3/2 ≤ 1`, false | none |
| 3.5 first statement, nonzero convex `L` | ℝ, `L(y) = |y|`, `x₁ = 3`, `w₁ = 1`, minimizer `b = 2` (soft threshold) | `y = 0`: 4.5 ≤ 4.5; `y = −1`: 7 ≤ 9; `y = 4`: 4.5 ≤ 4.5 | holds | none |
| 3.5 first statement, degenerate weights | `ι` empty, or all `wᵢ = 0` (`W = 0`) | `G_x = L`; the inequality reads `L(b) ≤ L(y)` | this is the minimality of `b`, true | none |
| 3.5 two minimizers, `W > 0` | gap at `y = b'` plus minimality of `b'` | `(W/2) d(b, b')² ≤ G_x(b') − G_x(b) ≤ 0` | `d(b, b') = 0` in any ordered field | none |
| 3.5 second statement (`penalizedBarycenter_dist_le`) | ℝ, `L = 0`, `w = (1, 1)`, `x = (0, 2)`, `x' = (0, 4)`; `b = 1`, `b' = 2` | LHS `2 · 1 = 2`; RHS `0 + 2 = 2` | equality | none |
| 3.5 second statement, nonzero `L` | `L = |y|`, `w₁ = 1`; `x₁ = 3` gives `b = 2`; `x'₁ = ½` gives `b' = 0` | LHS `1 · 2 = 2`; RHS `2.5` | holds | none |
| 3.5 route: Reshetnyak for a K-valued pseudometric | ℝ at `(0, 1, 3, 2)`; ℝ² unit-square corners `(0,0), (1,0), (1,1), (0,1)` | `9 + 1 = 10 ≤ 4 + 4 + 2 = 10`; `2 + 2 = 4 ≤ 1 + 1 + 2 = 4` | equalities; dropping `2 d₁₂ d₃₄` gives `10 ≤ 8`, false | none |
| 3.5 route: the `η` step | `η = d₁₂/(d₁₂ + d₃₄)` | `((1−η)/η) d₁₂² = d₁₂ d₃₄ = (η/(1−η)) d₃₄²`; `u²/η + v²/(1−η) − (u+v)² = (u(1−η) − vη)²/(η(1−η))` | identities hold | none |
| 3.5 route: the limit over a non-archimedean K | `t = min(ε/(k+1), ½)` with `ε` infinitesimal, `k = W d²/2 ≥ 0` | `t k ≤ ε k/(k+1) < ε` | `le_of_forall_pos_le_add` (LinearOrder, DenselyOrdered) applies in every ordered field | none |
| 3.5 setting is not vacuous | ℚ, `d = |x − y|`, `p_t = (1−t)x + ty` | the hypothesis on the points holds with equality (elaborated: `sq_abs`, `ring`) | satisfiable over a field without square roots | none |
| 3.5 comparison with the Tau Ceti resolvent | one point, `w₁ = 1/τ`; `PenalizedConvex.apply_add_le_of_mem_moreauYosidaResolvent` at `m = 0` | `W/2 = 1/(2τ)`; Tau Ceti: `φ y + d(x,y)²/2τ + d(y,v)²/2τ ≤ φ v + d(x,v)²/2τ` | the same inequality | none |
| 3.5 comparison with 3.2 and 3.4 | `L = 0`, CN inequality at a midpoint, weights of sum `W` | `½ Σ wᵢ (−d²/4) = −((W/2)/4) d²`, so `c = W/2`; the minimizers of `Σ wᵢ d²` are those of `2 G_x` | consistent | none |
| 4.1 library sentence (C03) | `TauCeti.exists_isFrechetBarycenter` at `p = ⊤` (`1 ≤ ⊤`), proper space, probability measure | a barycentre exists; `isFrechetBarycenter_top_iff_isChebyshevCenter` makes it a Chebyshev centre | the README sentence is false at the pin | separate pull request |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.5 | no other roadmap (Mathlib `le_of_forall_pos_le_add` only) | `le_of_forall_pos_le_add` at the pinned Mathlib | yes: linear order, densely ordered, additive monoid | 3.2, 3.4 and the Tau Ceti resolvent are named as comparisons, not needs |

Downstream use: RestrictionToSynchronizedIntervals 0.23(b) (its supplier contract), 6 clauses: linearly ordered field `K` → 3.5 setting; K-valued pseudometric → 3.5's four axioms; points with the CAT(0) inequality → 3.5 hypothesis on `p_t`; penalty convex along them → 3.5 hypothesis on `L`; weights with `W = 1` → 3.5 (any `wᵢ ≥ 0`); gap, uniqueness and contraction → 3.5's first statement, its `W > 0` clause and its second statement.

- The change: 99 added lines and 0 removed. Every line of the base README and Lean file stands, in order. No layer or item is removed or retitled. Id 3.5 was free at the merge base: its only occurrence is "Sturm, Prop 3.5 (ii)", a source number. 3.5 stands after 3.4, before Layer 3's Examples, with a `###` heading like 3.4. No list line is added, and none is needed, since 3.5 needs no roadmap. 3.5 has no record line.
- The sample: of the 15 sampled targets, only 3.5 lies in the change, and it cites no source (its route is written out), so no locator was opened. The other 14 targets are untouched and unaffected. For the Scope line, the venue of Sturm was checked on Crossref (doi 10.1090/conm/338/06080: Contemp. Math., 2003, pp. 357–390).
- Library declarations opened at the pins: Tau Ceti `moreauYosidaResolvent` (`Analysis/GradientFlow/MoreauYosida/Basic.lean`); `PenalizedConvex` and `PenalizedConvex.apply_add_le_of_mem_moreauYosidaResolvent` (`MoreauYosida/Convex.lean`); `exists_isFrechetBarycenter` and `isFrechetBarycenter_top_iff_isChebyshevCenter` (`MeasureTheory/Measure/FrechetMean/Basic.lean`). Mathlib `le_of_forall_pos_le_add`, `PseudoMetric` (`Topology/MetricSpace/BundledFun.lean`) and `cauchySeq_tendsto_of_complete` (`Topology/UniformSpace/Cauchy.lean`). Tau Ceti has no nonexpansiveness theorem for resolvents at the pin.
- Elaboration: `lake env lean` on `TauCetiRoadmap/CATZeroSpaces/Suggested.lean` gives 22 `sorry` warnings and no other diagnostics. The elaborated types of both added theorems carry every hypothesis of the README, at the README's generality. One-tactic probes (`nlinarith` with the minimality and segment hypotheses, `simp`) close neither theorem.
- The dependency check gives `depcheck: 173 roadmaps, 1015 edges, 0 problem(s)`; the section check gives `sections: 0 finding(s) against 2995feba00c0 (CYCLE, UNRESOLVED and HELD block)`; `tauceti-roadmap signs` reports 0 problems. No changed unit cites another roadmap.
- A gate rerun on this folder passes every check except the one that nothing changes outside the roadmap folder, which lists the three files of RestrictionToSynchronizedIntervals (set aside below). The diff outside the pull request's three folders is empty.
- Merge-tree against the open pull requests that change this roadmap: #8408, #8409 and #9380 conflict in `Suggested.lean` only. `roadmaps overlaps` reports #6810 merging cleanly; its head was not in this checkout to retest. No open pull request drops an id this README cites.
- Filed text: none found.

Overlap check: read ContinuousRankLatticesAndFiltrationsPartII, CATZeroSpacesPartII, MetricPoincareInequalities, LatticeSystemsWithRealScalingAndPlaces, InjectiveMetricSpacesAndTightSpans, OptimalTransport, OperatorMonotoneFunctionsAndMatrixMeans and CoarseGeometryOfGroupsDictionary, plus FirstOrderOptimization, for the object of 3.5. None of them states penalised barycentres for field-valued pseudometrics. FirstOrderOptimization §3.2 owns the proximal map in Hilbert spaces, a special case. OptimalTransport §10.4 and Tau Ceti own Moreau–Yosida resolvents. MetricPoincareInequalities mentions ordered fields only in a remark. So CATZeroSpaces owns 3.5. The earlier owners stand: OperatorMonotoneFunctionsAndMatrixMeans for the positive definite metric, and OptimalTransport and Tau Ceti for the CAT(0) predicate and barycentres.

Source independence: changed passages only. I compared six passages of 3.5 (its setting, its two statements, the comparison, the route and the Checks) and the two added docstrings with two texts: openai/math `RankCircuits/Flags/Tariff.lean` at 25d68c0, and the docstrings of Tau Ceti's `MoreauYosida/Convex.lean`. None is shared. 3.5 adds no source locator, and no layer is added, removed or reordered, so the arrangement was not compared.

Research link: 3.5 generalises the contraction of weighted barycentres in Hadamard spaces (Sturm 2003, Thm 6.3, cited in 3.4) and the resolvent inequality of metric gradient flows (Ambrosio–Gigli–Savaré 2008, Thm 4.1.2, as Tau Ceti's `MoreauYosida/Convex.lean` cites it). The roadmap's headlines rest on Bruhat–Tits (1972), Sturm (2003) and Sato (2009). This line rests on the README and Tau Ceti.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets published mathematics for the field-valued form of the added 3.5: openai/math proves it for best points of tariffs (`gap` and `d` of `Tariff.Best`, `RankCircuits/Flags/Tariff.lean` at 25d68c0). Its real case with `L = 0` is Sturm, Thm 6.3 (Contemp. Math. 338, 2003). Field: metric geometry; no cited author is CBirkbeck; fit: Tau Ceti resolvents.

## Not verifiable

- none

Automatic checks set aside as false positives: the check that a pull request changes nothing outside its roadmap folder, run by hand on this folder alone, lists `metadata.toml`, `README.md` and `Suggested.lean` of RestrictionToSynchronizedIntervals. That folder belongs to this pull request and has its own review, and the diff outside the pull request's three folders is empty.

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- none
