# Review of BienaymeGaltonWatsonTrees (pull request #3511 at e6aaaa1)

**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the previous review of this head, which had no finding, and the pull request's title and description, read sentence by sentence against the head, agree with it; the one correction of the previous review (BranchingProcessesAndRandomGraphs described as an open pull request) is repaired in the description. No finding and no small correction; three format notes are carried over, none blocking. Left to the human reviewers, as before: which plane-tree carrier the library keeps, the stated reuse from the author's own Apache-2.0 library, the two imports of other roadmaps' modules, and Pitman's notes, which were not read.

## N01 — Four sentences describe the state of the repository or how the text was prepared

"which is not on `main`" (How to read the build, line 63; 1.2, line 187; the supplier contract of WellQuasiOrdersAndKruskal, line 1384) becomes false when that roadmap merges, and "Each declaration name of `Suggested.lean` was searched for …" (Prior work) narrates a step of preparation. A timeless form: "its statement uses the `PlaneTree α` of WellQuasiOrdersAndKruskal, which `Suggested.lean` does not import, so its Lean form is given here".

## N02 — `Suggested.lean` imports two other roadmaps' modules

Lines 4–5 import `TauCetiRoadmap.PopulationDynamics.Suggested` and `TauCetiRoadmap.RungeKuttaOrderTheoryAndBSeries.Suggested`; the house rule allows `import Mathlib` and `TauCeti.*` modules only. The description states both imports. The alternatives are to restate the definitions used with their bodies, or to name the affected statements in the module docstring.

## N03 — `PlaneTree.exists_equiv_planeTreeUnit` is in code font but declared nowhere

The README says so itself (line 61) and gives the Lean form in 1.2; writing the name in prose would keep code font for declared names only.

## Previous findings

- none to account for: the previous report, of this same head, had no finding (R). Its small correction C01 (the description called BranchingProcessesAndRandomGraphs an open pull request) is repaired: the description now reads "BranchingProcessesAndRandomGraphs (on main): … §3.5 uses its hitting-time identity (1.1) and total-progeny formula (1.2)". Its format notes N01–N03 are unchanged and written again above.

## Verified sound

The diff of the folder since the previous review is empty, so no statement changed; the rows below are for statements the description cites.

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 4.5, `P(|T| = n) ∼ d (2πσ²)^(−1/2) n^(−3/2)` along `n ≡ 1 (mod d)` (description, item 4) | geometric `½` (`σ² = 2`, `d = 1`); `½δ_0 + ½δ_2` (`σ² = 1`, `d = 2`, `n = 2k + 1`) | exact `catalan(n−1) 2^(−(2n−1)) ∼ 1/(2√π) n^(−3/2)` = `1/√(4π)`; exact `catalan(k) 2^(−(2k+1)) ∼ 2^(3/2)/(2√π) n^(−3/2)` = `2/√(2π)` | description, README summary and 4.5 agree | none |
| 3.5, Dwass's formula through BranchingProcessesAndRandomGraphs 1.2 (description, suppliers) | geometric `½`, `n = 2` | `P(|T| = 2) = p_1 p_0 = 1/8`; `ν^{*2}{1} = 2 p_0 p_1 = 1/4`; `2 · 1/8 = 1/4` | true; supplier 1.1 and 1.2 found on main under those numbers and names | none |
| 1.2, comparison with FreeProbability 2.1 (description, item 1) | `node [node [leaf], leaf]` | 3 edges there, `size = 4 = 3 + 1` here; vertices `[[],[1],[1,1],[2]]`, labels `1, 2, 3` at indices `1, 2, 3` | as the description says | none |
| 3.3, bridge `IsGaltonWatson ν (generation sizes) (bgwLaw ν)` (description, item 3) | the Lean statement `isGaltonWatson_generationSize` | `IsGaltonWatson ν (fun n T ↦ T.generationSize n) (bgwLaw ν)`, for a probability measure `ν` on `ℕ` | the description's form is the declared one | none |

The rows for all other statements stand as in the previous review, of `e6aaaa1`.

- Description against the head: the five layer items, the four imports, the supplier list and the "Not treated" list were each compared with the README's summary, layer headings, "Scope and ownership" and supplier contracts, and with lines 1–5 of `Suggested.lean`; no sentence is contradicted. The change is stated correctly: a new roadmap (2298 added lines, no file outside the folder).
- Cross-roadmap citations of the description resolved: 9 (PopulationDynamics Layer 1; BranchingProcessesAndRandomGraphs 1.1, 1.2; LocalLimitTheorems 1.4, 1.5; CombinatoricsOfWords 4.1; StandardDistributions 7.8, 7.12, all on main; WellQuasiOrdersAndKruskal Conventions and 1.1 at its open head, still an open pull request; KestenStigumAndCriticalBranching still open).
- Elaboration: `Suggested.lean` elaborates, exit code 0, with 48 warnings, all `sorry`; no `set_option`.
- Dependency check: `depcheck: 22 roadmaps, 96 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: three reported, all about form; two partly set aside (below), the rest are N02 and N03.
- Source locators: none re-read this round (no passage changed); the 92 of the previous review stand.

Overlap check: read KestenStigumAndCriticalBranching, BranchingProcessesAndRandomGraphs, PopulationDynamics (as in the previous review; no overlap fact changed). Hitting-time theorem and total progeny: BranchingProcessesAndRandomGraphs (cited). Size-biased process of generation sizes: KestenStigumAndCriticalBranching 2.3 (excluded here). Labelled plane trees and nested induction: WellQuasiOrdersAndKruskal 1.1 (cited, bridged in 1.2). Nothing else shared.

Source independence: changed passages only: none changed, so no passage was compared this round; the previous review's result stands (14 passages compared with 7 sources, none shared; largest share J, 68 of 138 locators; contents compared with J: independent). P could not be read.

Research link: the headline targets are Kesten's theorem (Kesten 1986), the local limit of size-conditioned trees (Janson 2012, Theorem 7.1; Abraham–Delmas 2015, Corollary 3.21) and Janson's fringe identity (2013); the codings feed scaling limits to the Brownian tree (Le Gall 2005). Rests on the README's sources, read.

## Not verifiable

- The description's two open Mathlib pull requests (Lagrange inversion in `PowerSeries`; `isEquivalent_catalan`): not looked up; the README does not mention them and no statement depends on them.
- The description's sentence that every locator of the README was read in the listed sources: for P (Pitman, ch. 6) this could not be compared, since P was not read in the previous review either.
- K: the displayed formulas (1.13), (1.15) and (1.17) are lost in the text extraction of the scan, as before.
- The claims of "Prior work", in the README and the description, about the library random-trees-lean (tag, commit, names, statements): the repository was not read.

Automatic checks set aside as false positives: the TeX-subscript scanner flagged the word identity of 4.7 (b), which is inside a code span that breaks across two lines; the scanner of the roadmap's own names flagged ten declarations of the external library random-trees-lean in the "Prior work" table, which the README presents as that library's names.

## Source issues

- none

## For the human reviewers

- Scope of carriers: finite plane trees have four encodings across roadmaps: `OrderedTree` (RungeKuttaOrderTheoryAndBSeries 2.1, main), rose trees in prose (FreeProbability 2.1, main), `PlaneTree α` (WellQuasiOrdersAndKruskal 1.1, open), `PlaneTree` here, bridged in 1.2. Which the library keeps is a project decision.
- Licence: the README's "Prior work" states that many names, seven definition bodies and the two proved lemmas of `Suggested.lean` coincide with the author's own random-trees-lean (tag `v1.0.1`, Apache-2.0). The repository was not read.
- Not tested: P (9 of 138 locators) could not be read; it is not the source with the largest share.
- Imports: `TauCetiRoadmap/BienaymeGaltonWatsonTrees/Suggested.lean` imports two other roadmaps' `Suggested` modules (lines 4–5), against the house rule; whether to allow it here is a project decision (N02).
