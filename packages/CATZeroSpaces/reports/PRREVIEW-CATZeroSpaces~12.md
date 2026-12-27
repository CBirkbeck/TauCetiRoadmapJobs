# Review of CATZeroSpaces (pull request #9486 at 25ea784)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 99 changed lines since `2995feb`. I checked the added 3.5 and its two Lean theorems: both statements, the route (the limit over an arbitrary ordered field and Reshetnyak's inequality rederived for field-valued pseudometrics), the four Checks, the comparisons with 3.2, 3.4 and Tau Ceti's Moreau–Yosida resolvent, the placement and numbering, the elaboration and the automatic checks. Accepted: there are no findings. Four small corrections (the missing fingerprint record, an unstated merge order with #9380, and two on untouched text) and two format notes remain, none blocking. Nothing is left for a human to decide.

## C01 — No record classifies the change to the fingerprint of `CATZeroSpaces.0`

Adding 3.5 changes the fingerprint of the roadmap's top unit `CATZeroSpaces.0` (README line 1, its own text, `1f54d1009557` → `1dfe5fe53dcd`), and the pull request has no file under `goals/fingerprint-changes/`. Whatever completion is recorded for that unit would then carry over without anyone having read the change. `python3 .github/scripts/check_fingerprint_changes.py --base origin/main` reports this one unit, unclassified. The roadmap now requires 3.5 on top of what it required before, so the kind is `strengthened`. Repair: `tauceti-roadmap fingerprints --pr 9486 --kinds FILE` with that kind.

## C02 — This pull request and #9380 both append to `TauCetiRoadmap/CATZeroSpaces/Suggested.lean`, and no order between them is stated

Both add declarations after the file's last line, so the heads conflict there: `git merge-tree` of this head with #9380's head (`0371f12`) reports a content conflict in that file and merges the READMEs cleanly. The description's merge-order paragraph places #8409 and #8408, which conflict with this head in the same file in the same way, before this pull request; it does not name #9380 (ExtractionOfGaussianFlagsPartIII), so a maintainer cannot tell which of the two is rebased on the other. One sentence in the description saying which merges first would settle it.

## C03 — Untouched text: README 4.1, lines 529–530, says Tau Ceti has no existence theorem for Chebyshev centres, but the pin has one

The sentence "Tau Ceti has no existence or uniqueness theorem for Chebyshev centres" misdescribes the pin. `TauCeti.exists_isFrechetBarycenter` (`TauCeti/MeasureTheory/Measure/FrechetMean/Basic.lean`) is stated for every exponent `p : ℝ≥0∞` with `1 ≤ p`, so also for `p = ⊤`: a probability measure on a proper pseudometric space with finite radius at one point has a barycentre. `TauCeti.isFrechetBarycenter_top_iff_isChebyshevCenter` (same file) makes that barycentre a Chebyshev centre when the distance functions are a.e.-strongly measurable. In a separate pull request, replace the blanket sentence by "on proper spaces Tau Ceti has existence; it has no existence theorem without properness and no uniqueness theorem".

## C04 — Untouched text: the supplier contracts, line 832, place `cauchySeq_tendsto_of_complete` in two files

The declaration is in `Mathlib/Topology/UniformSpace/Cauchy.lean` at the pin; no file `Mathlib/Topology/MetricSpace/Cauchy.lean` declares it. In a separate pull request, drop the second file name.

## N01 — The two added theorems spell out the pseudometric axioms that Mathlib's `PseudoMetric X K` bundles

In `TauCetiRoadmap/CATZeroSpaces/Suggested.lean` both new signatures carry `d_nonneg`, `d_self`, `d_comm` and `d_triangle`. The last three are the fields of `PseudoMetric` (`Mathlib/Topology/MetricSpace/BundledFun.lean`), and `d_nonneg` follows from them in an ordered field (`0 = d x x ≤ d x y + d y x = 2 d x y`). Taking `(d : PseudoMetric X K)` would shorten both signatures and match the README's "pseudometric with values in `K`". A matter of taste.

## N02 — Untouched text: some Checks and references keep drafting phrases

"checked on 300 rational configurations" (line 144), "checked exactly on the grid of sixteenths" and "checked for `n ≤ 30`" (Checks of 3.2), "checked exactly on 300 rational families" (Checks of 3.4) and "not consulted" (two references) describe how the text was prepared, not the mathematics. A separate pull request could drop them and keep the mathematical reason each Check already gives.

## Previous findings

The previous report (round 11) read this same head and had no findings. Its remarks, none of which the head repairs since nothing changed:

- C01 (no fingerprint record): not repaired; C01 here.
- C02 (no stated order with #9380): not repaired; the description still reads "… → #9112 (RestrictionSpacesOfStationsPartIII) → **this pull request** (#9486)" with no mention of #9380; C02 here.
- C03 (4.1, "Tau Ceti has no existence or uniqueness theorem for Chebyshev centres") and C04 (the second Cauchy file): untouched text, not repaired; C03 and C04 here.
- N01 (bundled `PseudoMetric`) and N02 (drafting phrases): unchanged; N01 and N02 here.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 3.5 first statement (`penalizedBarycenter_gap`) | ℝ, `p_t = (1−t)x + ty`, `L = 0`, `w = (½, ½)`, `x = (0, 2)`, `b = 1` | LHS `½ + (y−1)²/2`; RHS `(y² + (y−2)²)/4 = ½ + (y−1)²/2` | equality for all `y`; constant `W` instead of `W/2` fails at `y = 2`: `3/2 ≤ 1` | none |
| 3.5 first statement, `L ≠ 0` | ℝ, `L = |y|`, `x₁ = 3`, `w₁ = 1`, `b = 2`, `G(b) = 5/2` | `y = 0`: `5/2 + 2 = 9/2 ≤ 9/2`; `y = −1`: `7 ≤ 9`; `y = 4`: `9/2 ≤ 9/2` | holds, sharp | none |
| 3.5 first statement, route | minimality at `p_t(b, y)`, `0 < t < 1` | `t G(b) ≤ t G(y) − t(1−t) W d²/2`, so `G(b) + k ≤ G(y) + t k`, `k = W d²/2` | `t = min(ε/(k+1), ½)` gives `t k < ε`; no limit needed, valid in non-archimedean `K` | none |
| 3.5 first statement, `W = 0` or `ι` empty | `G_x = L` | reads `L(b) ≤ L(y)` | the hypothesis itself | none |
| 3.5 two minimizers, `W > 0` | gap at `y = b'`, minimality of `b'` | `(W/2) d(b, b')² ≤ G(b') − G(b) ≤ 0` | `d(b, b') = 0` | none |
| 3.5 second statement (`penalizedBarycenter_dist_le`) | ℝ, `L = 0`, `w = (1, 1)`, `x = (0, 2)`, `x' = (0, 4)`, `b = 1`, `b' = 2` | LHS `2 · 1 = 2`; RHS `0 + 2 = 2` | equality; with `W = 2` the unnormalised form is the right one | none |
| 3.5 second statement, `L ≠ 0` | `L = |y|`, `w₁ = 1`, `x₁ = 3 → b = 2`, `x'₁ = ½ → b' = 0` | LHS `2`; RHS `5/2` | holds | none |
| 3.5 second statement, route | sum of the two gaps; bracket at `(b', b, xᵢ, x'ᵢ)` | `W d² ≤ ½ ∑ wᵢ · 2 d · d(xᵢ, x'ᵢ)`; `d = 0`: `0 ≤ ∑ wᵢ d(xᵢ, x'ᵢ)` | index pattern `d₁₃² + d₂₄² − d₂₃² − d₁₄²` matches the bracket | none |
| 3.5 Reshetnyak for a `K`-valued pseudometric | `(0, 1, 3, 2)` in ℝ; unit-square corners in ℝ² | `9 + 1 = 10 ≤ 4 + 4 + 2`; `2 + 2 = 4 ≤ 1 + 1 + 2` | equalities; without `2 d₁₂ d₃₄`: `10 ≤ 8`, false | none |
| 3.5 the `η` step | `η = d₁₂/(d₁₂ + d₃₄)` | `(1−η)/η = d₃₄/d₁₂`, `η/(1−η) = d₁₂/d₃₄`; `−(1−η) d₂₄² − η d₂₄² = −d₂₄²` | both end terms equal `d₁₂ d₃₄`; degenerate cases `d₁₂ = 0`, `d₃₄ = 0` are equalities | none |
| 3.5 setting not vacuous | ℚ, `d = |x − y|`, `p_t = (1−t)x + ty` | the hypothesis on the points is an identity (elaborated: `sq_abs`, `ring`) | satisfiable over a field without square roots | none |
| 3.5 against the Tau Ceti resolvent | one point, `w₁ = 1/τ`; pinned theorem at `m = 0` | ours: `L(b) + d(x,b)²/2τ + d(y,b)²/2τ ≤ L(y) + d(x,y)²/2τ`; pinned: the same with `φ`, `v` | the same inequality | none |
| 3.5 against 3.2 and 3.4 | `L = 0`; 3.2's constant `c` with `(c/4) d²` at midpoints | `½ ∑ wᵢ · d²/4 = ((W/2)/4) d²`, so `c = W/2`; 3.4 uses `∑ wᵢ d² = 2 G_x` with `c = W` | consistent with both | none |
| 4.1 library sentence (C03) | `exists_isFrechetBarycenter` at `p = ⊤` | `1 ≤ ⊤`; proper space, probability measure, finite radius at one point | the README sentence is false at the pin | separate pull request |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.5 | no other roadmap (Mathlib `le_of_forall_pos_le_add` only) | at the pinned Mathlib: linear order, densely ordered, additive monoid, `ExistsAddOfLE`, `AddLeftReflectLT` | yes; every linearly ordered field has these | 1.3, 3.2, 3.4 and the Tau Ceti resolvent are comparisons, not needs |

Downstream use: RestrictionToSynchronizedIntervals 0.23(b) and its supplier contract for §3.5, 6 clauses: ordered field `K` → 3.5 setting; `K`-valued pseudometric → 3.5's four axioms; points with the CAT(0) inequality → hypothesis on `p_t`; penalty convex along them → hypothesis on `L`; weights (there `W = 1`) → any `wᵢ ≥ 0`; gap, uniqueness, contraction → first statement, its `W > 0` clause, second statement.

- The change: 99 added lines, none removed; no layer or item removed or retitled. 3.5 follows 3.4 before Layer 3's Examples, as a `###` heading like 3.4; the id was free at the merge base (its only other occurrence is the source number "Sturm, Prop 3.5 (ii)"). No list line is added and 3.5 needs no roadmap. No record line on 3.5. The two declarations are whole declarations after the namespace's `end`, with full names, changing no existing line.
- The sample: of the 15 sampled targets only 3.5 lies in the change; it cites no source (its route is written out), so no locator was opened. The other 14 are untouched and unaffected.
- Library declarations opened at the pins: Tau Ceti `moreauYosidaResolvent` (`Analysis/GradientFlow/MoreauYosida/Basic.lean`), `PenalizedConvex`, `PenalizedConvex.apply_add_le_of_mem_moreauYosidaResolvent` (`MoreauYosida/Convex.lean`), `exists_isFrechetBarycenter`, `isFrechetBarycenter_top_iff_isChebyshevCenter` (`MeasureTheory/Measure/FrechetMean/Basic.lean`); Mathlib `le_of_forall_pos_le_add`, `PseudoMetric` (`Topology/MetricSpace/BundledFun.lean`), `cauchySeq_tendsto_of_complete` (`Topology/UniformSpace/Cauchy.lean`).
- Elaboration: `lake env lean` on `TauCetiRoadmap/CATZeroSpaces/Suggested.lean`: 22 `sorry` warnings, nothing else. The elaborated types of both new theorems carry every hypothesis of the README at its generality. One-tactic probes (`simp`, `rfl`, `nlinarith`/`linarith` with the minimality hypothesis, `exact hb y`) close neither.
- Dependency check: `depcheck: 174 roadmaps, 1024 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 2995feba00c0 (CYCLE, UNRESOLVED and HELD block)`. Every automatic check passed at this head. The diff outside the pull request's three folders is empty.
- Duplication: a search of every open roadmap head and of main for penalised barycentres finds only this pull request's own text; the pinned Tau Ceti has the real resolvent inequality (extended-real values, `[0, ∞]` distances), a special case and no nonexpansiveness theorem. Merge-tree against #9380, #8408 and #8409: conflict in `Suggested.lean` only. No open pull request drops an id this README cites.
- Filed text: none found.

Overlap check: read ContinuousRankLatticesAndFiltrationsPartII, CATZeroSpacesPartII, MetricPoincareInequalities, LatticeSystemsWithRealScalingAndPlaces, InjectiveMetricSpacesAndTightSpans, OptimalTransport, OperatorMonotoneFunctionsAndMatrixMeans, CoarseGeometryOfGroupsDictionary; for the object of 3.5 nothing is shared: none states penalised barycentres for field-valued pseudometrics, and CATZeroSpaces owns 3.5. Earlier owners stand: OperatorMonotoneFunctionsAndMatrixMeans for the positive definite metric, OptimalTransport and Tau Ceti for the CAT(0) predicate, barycentres and resolvents.

Source independence: changed passages only; six passages of 3.5 (setting, two statements, comparison, route, Checks) and the two added docstrings compared with one text, the docstrings of Tau Ceti's `MoreauYosida/Convex.lean`, none shared; 3.5 adds no source locator, so no source has a share of the change; no layer is added, removed or reordered, so the arrangement was not compared.

Research link: 3.5 generalises the contraction of weighted barycentres in Hadamard spaces (Sturm 2003, Thm 6.3, cited in 3.4) and the resolvent inequality of metric gradient flows as Tau Ceti's `MoreauYosida/Convex.lean` states it. The roadmap's headlines rest on Bruhat–Tits (1972), Sturm (2003) and Sato (2009). The line rests on the README and Tau Ceti.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets published mathematics for the field-valued form of the added 3.5: openai/math proves it for best points of tariffs (`gap` and `d` of `Tariff.Best`, `RankCircuits/Flags/Tariff.lean` at 25d68c0). Its real case with `L = 0` is Sturm, Thm 6.3 (Contemp. Math. 338, 2003). Field: metric geometry; no cited author is CBirkbeck; fit: Tau Ceti resolvents.

## Not verifiable

- The openai/math file named in the `Scope:` line was not opened in this round: the line is carried from the previous report, as the head is unchanged, and the wording of 3.5 was not compared with that file again.

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- none
