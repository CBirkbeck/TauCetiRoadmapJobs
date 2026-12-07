# Review of ContinuumRandomTrees (pull request #4331 at 6a7ac28)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review (two owners for the Brownian case of the bridge's minimum, the normalized excursion and Vervaat's theorem) is repaired, and the 108 changed lines introduce no new problem. The new existence statement for the Brownian bridge is correct as routed (covariance recomputed, library lemmas opened at the pin), is not closed by one tactic, and the file elaborates with `sorry` as its only warning. No small correction; one format note carried over, not blocking. The licence note on the author's own prior formalization and the five unread paywalled sources remain for a human.

## N01 — `Suggested.lean` imports two other roadmaps' modules

Lines 3–4 import `TauCetiRoadmap.BienaymeGaltonWatsonTrees.Suggested` and `TauCetiRoadmap.GromovHausdorffProkhorov.Suggested`, where the rule is `import Mathlib` followed by individual `TauCeti.*` modules only. Both suppliers on main do the same with their own suppliers, and the description says so; the statements need `PlaneTree`, `sizeConditionedLaw` and `RootedGHPSpace`, which exist nowhere else. Unchanged since the previous review.

## Previous findings

- R01 — repaired: "Scope and ownership" now names SpectrallyPositiveLevyProcesses 5.2 and 6.1–6.3, says how the statements here differ (carrier, definition of the excursion, route) and that the comparison at `α = 2` is stated there; that roadmap's 6.3 at its open head does state it.
- C01 — repaired: 4.2 opens with `exists_isBrownianBridge`, the image of StochasticCalculus 1.2's Wiener measure under `ω ↦ (t ↦ ω(t) − t ω(1))`, declared in `Suggested.lean`; the restriction gives a process with `IsBrownianOnUnit`.
- C02 — repaired: "For DLG, equation numbers, like page numbers, are those of the authors' revised version; its theorem numbers agree with the monograph's", in "How to read the build" and in the References.
- C03 — repaired: the description lists StochasticCalculus 0.1 among the suppliers and SpectrallyPositiveLevyProcesses among the related roadmaps that are not suppliers.
- N01 — not repaired: the two roadmap imports stand (format note N01 above).

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 4.2 `exists_isBrownianBridge`, covariance of `β_t = X_t − t X_1` | general `s, t ∈ [0,1]`; `s = t = 1`; `s = t = ½`; `s = 0` | `s∧t − s(t∧1) − t(s∧1) + st = s∧t − st`; `1−1−1+1 = 0`; `½ − ¼ = ¼ = t(1−t)`; `0` | holds |
| 4.2 Check (negative control, no term `t ω(1)`) | `s = t = 1` | covariance `1 ≠ 0`; equals `s ∧ t`, the `IsBrownianOnUnit` covariance | holds |
| `exists_isBrownianBridge` not vacuous or trivial | `P = 0`; `P = dirac 0`; `simp`; `infer_instance` | `P = 0` leaves `0 = min a b − ab`, false at `a = b = ½` (`¼`); dirac leaves the Gaussian and covariance goals; neither tactic closes | asks for the construction |
| Route inputs of 4.2 existence | `IsPreBrownianReal.isGaussianProcess`, `.integral_eval`, `.covariance_eval`, `IsGaussianProcess.of_isGaussianProcess`, `IsBrownianReal extends IsPreBrownianReal` | all in `Mathlib/Probability/BrownianMotion/Basic.lean` and `…/IsGaussianProcess/Basic.lean`; `cov[B s, B t] = min s t`; `P[B t] = 0` | present at the pin |
| Measurability of `β` | Borel structure on `C(X, Y)` | `ContinuousMap.measurableSpace := borel _` with its `BorelSpace` instance (`Mathlib/MeasureTheory/Constructions/BorelSpace/ContinuousMap.lean`); precomposition and evaluation continuous | holds |
| Scope paragraph on SpectrallyPositiveLevyProcesses | its 5.2, 6.1, 6.2, 6.3 and scope at the open head | sections exist under those numbers; 6.3 carries "Comparison with ContinuumRandomTrees at `α = 2`"; its scope says this roadmap owns the `C([0,1])` statements | one owner each; comparison owned there |

The rows for the untouched statements stand as in the previous review, of `9a0083c`.

- Library declarations opened at the pin: 7 (the five of the route, `ContinuousMap.measurableSpace`, its `BorelSpace` instance).
- Cross-roadmap citations resolved: StochasticCalculus 1.2 `exists_wienerMeasure` on main (its `Suggested.lean` states `∃ W : Measure C(ℝ≥0, ℝ), IsProbabilityMeasure W ∧ IsBrownianReal …`); SpectrallyPositiveLevyProcesses 5.2, 6.1–6.3 at its open head; the names that roadmap cites from here (`driftCorrected`, `heatKernel`, `stopAt`, `IsBrownianBridge.map_stopAt_eq_withDensity`, `IsBrownianBridge.isNormalizedExcursion_vervaat`) are declared in `Suggested.lean`.
- Source locators: the changed passages add none; the DLG numbering sentence matches what the previous review read ((2.28) is the revised version's number).
- Dependency check: `depcheck: 51 roadmaps, 248 edges, 0 problem(s)`; no UPWARD or CYCLE line; the roadmap is not yet in the merge order and is placed after its last supplier. It names SpectrallyPositiveLevyProcesses in the scope only, not as a supplier. No change outside the roadmap folder.
- Elaboration of `TauCetiRoadmap/ContinuumRandomTrees/Suggested.lean`: 39 `sorry` warnings and nothing else. `#check @exists_isBrownianBridge` gives `∃ P, IsBrownianBridge (fun ω => ω) P`, the README's statement; it has no section variable to lose.
- Pull request text against the head: title and description agree with it (the existence target, 39 admitted theorems, StochasticCalculus 0.1, the split with SpectrallyPositiveLevyProcesses).
- Automatic checks: all pass except the import rule (N01) and one set aside below.

Overlap check: read SpectrallyPositiveLevyProcesses (open, at its head) and StochasticCalculus (main) for the changed passages; BienaymeGaltonWatsonTrees, GromovHausdorffProkhorov, SkorokhodSpace, PlanarMaps and StableLocalLimitTheorems as in the previous review; Brownian bridge minimum, normalized excursion in `C([0,1])` and Vervaat's theorem for the Brownian bridge: owner ContinuumRandomTrees; the stable case and the comparison at `α = 2`: owner SpectrallyPositiveLevyProcesses; the Brownian bridge law: owner StochasticCalculus 1.4, realized here as a hypothesis.

Source independence: changed passages only; 3 passages compared (the existence route of 4.2, the scope paragraph, the DLG numbering sentence) with 5 sources, none shared, and they carry no source locator; largest share LG, 28 of 105 locators; contents compared with LG in the previous review: independent, and the change adds, removes or reorders no layer. V, A3, MM, Ka and Li could not be read.

Research link: the headline is Aldous's theorem (Aldous 1993) in the Gromov–Hausdorff–Prokhorov form, with Le Gall (2005), Duquesne–Le Gall (2002) and Kortchemski (2013) for the route; the CRT is the starting object of the Brownian map (Le Gall–Miermont 2012). Rests on the README's sources and the texts read.

## Not verifiable

- V (Vervaat 1979), A3 (Aldous 1993), MM (Marckert–Mokkadem 2003), Ka (Kaigh 1976), Li (Liggett 1968): not readable, as in the previous review; the changed passages cite none of them.
- The printed Astérisque numbering of DLG; the README now claims only the revised version's equation numbers.
- The Mathlib pull request named in the description and the contents of the author's library random-trees-lean were not opened.

Automatic checks set aside as false positives: the check that every backticked name of the roadmap's own is declared in `Suggested.lean` flagged `isRealTree_of_fourPoint`, which in the "Prior work" section is a declaration of the author's external library, not a name of this roadmap.

## Source issues

- **Misprint** in LGM at formula (1), p. 11 of arXiv:1101.4856v2: the source says the last killed transition density has time index `t_p − t_1`; it should be `t_p − t_{p−1}`; affects nothing.

## For the human reviewers

- Licence: `Suggested.lean` shares names and definition bodies with random-trees-lean (github.com/igor-kortchemski/random-trees-lean, `v1.0.1`, Apache-2.0); the README's "Prior work" section lists them and says the pull request's author wrote that library. The repository was not opened.
- Licence: DLG was read from the page of one of its authors (Le Gall, Université Paris-Saclay), as the README's reference gives it.
- Not tested: V, A3, MM, Ka and Li could not be read; their locators, and the wording of 5.1 against Li, were not checked. LG, the source with the largest share, was read.
