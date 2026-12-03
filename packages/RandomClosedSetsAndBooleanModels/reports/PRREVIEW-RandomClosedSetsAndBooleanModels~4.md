# Review of RandomClosedSetsAndBooleanModels (pull request #3439 at cf501d9)

**Verdict:** accepted

**Summary.** Accepted: the previous review had no finding, its one small correction is repaired (the Conventions now say "For a σ-finite measure it is stronger than null singletons", which is exact), and the other changed passages, which cite IntegralGeometryOfConvexBodies as a roadmap on main and shorten the docstring of the Poisson copy, are correct at this head. There are no small corrections and no format notes. For the humans, as before: Schneider–Weil, Molchanov, Kiderlen and Chiu et al. could not be read.

## Previous findings

- C01 — repaired: "For a σ-finite measure it is stronger than null singletons; for a finite measure on a standard Borel space the two agree (that §7.1)." (Conventions, line 124.) The previous report had no finding (R) and no format note.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions, atomless measures (changed sentence) | σ-finite `P`, `x` with outer measure of `{x}` positive; countable–cocountable measure | `x` in a piece of finite measure; measurable hull `B` there: `C ⊆ B` has measure `P(B)` or `0`, so `B` is an atom; null singletons yet whole space an atom | true, and strictly stronger | none |
| `IsPoissonRandomMeasure` (docstring changed, body not) | compared with SpatialPointProcessFoundations `Suggested.lean` on main, lines 83–90 | bodies identical token for token: measurability, independent Poisson counts for finite intensity, `∞` a.s. for infinite intensity | copy of §5.1 as the docstring says | none |
| Local copies of IntegralGeometryOfConvexBodies (citation changed from "open roadmap" to a roadmap on main) | the 12 copied definitions against that roadmap's `Suggested.lean` on main | `Eucl`, `unitBallVolume`, `kinematicConst`, `steinerPolynomial`, `intrinsicVolume`, `IsConvexValuation`, `IsHausdorffContinuous`, `IsPolyconvex`, `inclusionExclusion`, `convexRingExtension`, `convexRingIndex`, `unitCube`: 12 of 12 bodies identical | no drift | none |

The rows for the statements the change does not touch stand as in the previous review, of `06ec2b3`.

- Source locators checked against the text: 0; the diff changes no locator and no sampled target's statement (the seeded sample falls in none of the changed passages).
- Library declarations opened at the pin: none new; the changed text names `MeasureTheory.Measure.IsAtom`, opened in the previous review.
- Cross-roadmap citations resolved: IntegralGeometryOfConvexBodies is on main with Conventions and §§1.1–1.3, 2.1–2.3, 3.2, 4.1, 4.4, 6.2–6.4, 7.1–7.2, every section the supplier contract cites; SchattenClassesAndSchurMultipliers §7.1 on main (its README line 1286); SpatialPointProcessFoundations §5.1 on main. No phrase "open roadmap" remains in either file.
- Dependency check: `depcheck: 34 roadmaps, 258 edges, 0 problem(s)`; no upward or cyclic line. The pull request changes nothing outside this folder.
- Automatic checks: all passed. Elaboration: `Suggested.lean` elaborates with 39 `sorry` warnings and nothing else (three `#check` lines pin library declarations).
- One-tactic probe: not rerun; the diff changes no statement, and the probes of the previous reviews stand.
- The pull request's title and description agree with this head: IntegralGeometryOfConvexBodies is listed under "Suppliers, on main", "Suppliers, open PRs: none", 39 `sorry`, both Tau Ceti imports.
- Overlap check: read IntegralGeometryOfConvexBodies (headings and `Suggested.lean` on main) and SpatialPointProcessFoundations (§5.1 copy) this round; SchattenClassesAndSchurMultipliers, RandomTessellations, SpatialCoxAndClusterProcesses, InfiniteVolumeGibbsPointProcesses, VariationalAnalysisAndMetricRegularity as read in the previous reviews; deterministic integral geometry is owned by IntegralGeometryOfConvexBodies, the Poisson random measure by SpatialPointProcessFoundations, atomless measures by SchattenClassesAndSchurMultipliers, all cited here; nothing else shared.

Source independence: changed passages only; 3 passages compared (the Conventions sentence with SchattenClassesAndSchurMultipliers §7.1, the summary sentence and the supplier heading with IntegralGeometryOfConvexBodies), with 0 sources, since none of them cites or paraphrases a source; nothing shared; no layer added, removed or reordered, so the arrangement was not compared again; largest share Schneider–Weil, whose text and contents could not be read.

Research link: Layers 2 and 4–6 state the Choquet–Matheron theorem, the capacity, covariance and identifiability of the Boolean model (Last–Penrose 2018, Chapters 17 and 19) and Miles' formulas with the stereological section formulas (Schneider–Weil 2008), the mean-value theory that stochastic geometry and stereology use; rests on the README's sources and on Last–Penrose's text.

## Not verifiable

- The items listed as not verifiable in the previous reviews (Schneider–Weil, Molchanov, Kiderlen, Chiu et al., the lean-MSSS repository) stand unchanged; the change cites none of them.

## Source issues

- none

## For the human reviewers

- Not tested: Schneider–Weil has the largest share of the locators in `TauCetiRoadmap/RandomClosedSetsAndBooleanModels/README.md`; neither its text nor its table of contents could be read, so wording and arrangement were not compared with it.
- Licence: the README's section on prior formalization names lean-MSSS, a repository of the pull request's author, at commit 6826ba2 as proving 2.1–2.2 and 4.1–4.4; the repository and its licence were not read.
- Not tested: Molchanov, Kiderlen and Chiu et al. could not be read; the wording of Layers 3 and 5 was not compared with them.
