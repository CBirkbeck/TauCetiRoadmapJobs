# Review of GromovHausdorffProkhorov (pull request #3800 at b98e709)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 98 changed lines since `4dad698`. Accepted: no finding. Every changed passage was checked: the new convergence target of 6.2 (its route was carried out in a scratch file from the roadmap's own statements), the strengthened 1.4 with its Hausdorff bound, the two restated tightness theorems of 7.2, the reworded Checks of 4.2 and 4.4 against He–Winkel, the attribution of the distortion in the Conventions against EPW and TopologicalDataAnalysis 5.4, and the real scaling factor of 7.1 against 3.7. There are no small corrections and three format notes, none blocking; nothing new is left for a human to decide beyond the two points carried from the earlier review.

## N01 — Untouched text: `TauCetiRoadmap/GromovHausdorffProkhorov/Suggested.lean`, line 4, imports another roadmap's module

The import of `TauCetiRoadmap.TopologicalDataAnalysis.Suggested` is not `import Mathlib` or a `TauCeti.*` module, and it is why 1.4 (now with its Hausdorff conjunct), 3.1 and the correspondence bound of 5.4 take carriers in `Type`. The description says it is left as it is; writing the two hypotheses inline (both projections onto, and the bound on `|d(x, x′) − d(y, y′)|` over pairs of `C`) would remove the import and the universe restriction together.

## N02 — `ghpEDist_le_of_isometry` is now proved in place in the acceptance file

The one-line proof from `ghpCost_of_isometry_le` is correct (it elaborates, and depends on `sorry` only through that statement), so the declaration no longer tests anything of the finished roadmap. It could be marked as a consequence in its docstring, or left to 2.1 of the README; the module docstring's "each with `sorry`" then also stays exact.

## N03 — The docstring of `isMetricCoupling_of_isCorrespondence` promises a bound the statement does not carry

The docstring (and 1.4, line 223) say the cross distances on `C` are at most `η`; the Lean statement concludes the coupling and the Hausdorff bound only. The omitted clause holds by taking the pair itself in the infimum (`0 + η + 0`), so nothing is lost; "by definition" after it in the docstring would say so.

## Verified sound

Earlier remarks (the earlier review had no finding; its small corrections and notes, against this head):

- C01 (distortion attribution): repaired. Conventions now read "The distortion is the plain supremum as in EPW, (2.4), p. 9, and M, §6.1, p. 38 … Some sources halve it (see TopologicalDataAnalysis 5.4)"; TopologicalDataAnalysis 5.4 on main names Dey–Wang, Def 6.3, p. 182, with the factor `1/2`.
- C02 (4.2, 4.4): repaired. 4.2: "so the full-support classes are not complete for this distance"; 4.4 cites HW only for the support classes and 4.2, 4.3 for the whole-carrier classes.
- C03 (6.2 and 2.1): repaired. The inequality is labelled a sanity check, the convergence statement is a new target with its route, `ghpEDist_le_of_isometry` is proved (N02).
- C04 (1.4): repaired. The statement now has the Hausdorff conjunct, for which `hC` is needed.
- N01 (import): not changed, untouched text (N01 above). N02 (σ-algebra by `letI`): repaired, binders `{m} [BorelSpace]`. N03 (process sentences): repaired, both removed. N04 (EPW page; real scaling factor): repaired.

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.4 `isMetricCoupling_of_isCorrespondence` (changed) | `{a,b}`, `d = 2`, vs point, `C` all pairs, `η = 1`; `[0,1]` diagonal, `η = 0`; `C = ∅` on nonempty spaces; both spaces empty | `f = 1`, Hausdorff `1 ≤ 1`; `f = |x − y|`, Hausdorff `0`; `f = ⊤`, Hausdorff `∞`, excluded by `hC`; Hausdorff of `∅, ∅` is `0` | sound |
| 2.1 `ghpEDist_le_of_isometry` (now proved) | elaboration of the one-line proof | accepted; axioms: `sorryAx` via `ghpCost_of_isometry_le` only | sound; N02 |
| 6.2 `gromovProkhorovEDist_le_ghpEDist` (relabelled) | `([0,1], δ₀)` vs point | left `0`, right `1` | sound |
| 6.2 `tendsto_gromovProkhorovEDist_of_tendsto_toGHPSpace` (new) | two points, `μ_n = (1−1/n)δ₀ + (1/n)δ₁`; converse on `[0,1]`, `(1−1/n)δ₀ + Leb/n`; `simp` | distance `≤ 1/n → 0`, Gromov–Prokhorov `≤ 1/n`; Gromov–Prokhorov `≤ 1/n` but distance `≥ 1/2`; `simp` makes no progress | sound; route proved in scratch from 2.1, 2.4, 6.2 |
| 7.2 both `isTightMeasureSet_iff` (restated) | `S = ∅`; `S = {δ_p}`; `m = ⊤` | both sides true; image `{δ_{toGHSpace p}}`, tight; excluded by `BorelSpace` | sound |
| 7.1 real factor `a ≥ 0` | `a ≡ 0`; `a < 0` | constant one-point class; outside `[0, ∞) × GHPSpace`, where 3.7 proves joint continuity | consistent with 3.7 and Lean (`a : ℝ`, `0 ≤ a`) |
| 4.2 Check (reworded) | `(1−1/n)δ₀ + (1/n)δ₁` on two points | Lévy–Prokhorov `|1/n − 1/m|`, limit `δ₀` without full support | sound |
| 4.4 Check (reworded) | HW line 1078–1092 | support classes: GHP by Hausdorff convergence of supports, Polish; Gromov–Prokhorov not Polish | supported |
| Conventions, distortion | EPW line 502 (`dis(f)` a plain supremum); TopologicalDataAnalysis 5.4 | no `1/2` in EPW; `1/2` in Dey–Wang per 5.4 | sound |
| 3.3 locator EPW Lemma 2.4 | EPW line 501–504 | running head "REAL TREES 13", lemma stated below it | p. 13 correct |

- Source locators checked against the text: 3 in changed passages (EPW Lemma 2.4, p. 13; EPW (2.4), p. 9, running head at line 318; HW Appendix A, p. 19). The other targets of the seeded sample lie in untouched text, verified at the earlier head, unchanged since.
- Library declarations opened at the pin: `TauCeti.IsMetricCoupling` and `IsMetricCoupling.pseudoEMetricSpace` (`TauCeti/Topology/EMetricSpace/MetricCoupling.lean`), `TauCeti.gromovProkhorovEDist` (`TauCeti/MeasureTheory/OptimalTransport/MetricMeasure/GromovProkhorov.lean`): the same infimum over couplings as `ghpEDist`.
- Cross-roadmap citations resolved: TopologicalDataAnalysis 5.4 (`IsCorrespondence`, `distortion`, Dey–Wang Def 6.3) and OptimalTransport §15.6, both on main.
- Dependency check: `depcheck: 52 roadmaps, 231 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: succeeded, 71 `sorry` warnings and nothing else; no `set_option`, no sorried data.
- `#check @name` on the four changed or added declarations: every binder is in the signature; types match 1.4, 6.2 and 7.2 of the README.
- Record: no layer or item of the README at the merge base is removed, renumbered or retitled; no heading changes. Changes outside the folder: none.
- The pull request's title and description agree with the head, item by item (C01–C04, N02–N04; one declaration added, two restated, none removed).

Overlap check: read OptimalTransport, SkorokhodSpace, CompactQuantumMetricSpaces, BodiesOfConstantWidth; Gromov–Prokhorov distance and measured Gromov–Hausdorff convergence on supports: owner OptimalTransport §15.6 (the new 6.2 target consumes `TauCeti.gromovProkhorovEDist`, it defines nothing); nothing else shared.

Source independence: 4 passages compared with 3 sources (changed passages only), none shared; largest share ADH, 22 of 55 locators; contents not compared, the change adds, removes and reorders no layer.

Research link: The headline targets are the metric and Polish-space theorems of Abraham–Delmas–Hoscheit (2013) and Miermont (2009), the state space for scaling limits of random trees (Duquesne–Le Gall 2005; He–Winkel 2017); README Summary and sources read.

## Not verifiable

- HW, Appendix A, attributes the Polishness statements to its reference [11], which was not opened; the Check of 4.4 rests on HW's own sentence. The extraction does not show the mark that distinguishes HW's two class spaces, so the reading "support classes" is taken from the surrounding sentences.
- The prior-work table (untouched apart from two removed sentences): the external library was not opened.

Automatic checks set aside as false positives: a Mathlib theorem name written without its namespace in untouched sentences was read as a name this roadmap claims to declare.

## Source issues

- none

## For the human reviewers

- Scope: carried from the earlier review; OptimalTransport §15.6 owns the Gromov–Prokhorov distance and measured Gromov–Hausdorff convergence on supports, and this roadmap builds the whole-carrier quotient beside it.
- Licence: carried from the earlier review; the README says several definitions and short proofs of `Suggested.lean` have the form of random-trees-lean `v1.0.1` (Apache-2.0, same author), not opened here.
