# Review of SmoothBundlesConnections (pull request #4352 at cdf5b6b)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `5bf1356`. The folder's only change is one word in the Downstream consumers paragraph of `TauCetiRoadmap/SmoothBundlesConnections/README.md` (line 2219): "curvature moment maps" becomes "curvature momentum maps". The sentence stays true and now agrees with the wording of the consumer it describes, HamiltonianReduction §R5.1 at this head; no statement, layer, citation or Lean declaration changes. Accepted with no finding, no small correction and no format note; two points are left for the human reviewers.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Changed sentence: HamiltonianReduction consumes B1.1's descent, B1.4's quotients and homogeneous spaces, and B3–B5 for gauge spaces and curvature momentum maps | Each clause resolved in `TauCetiRoadmap/SymplecticGeometry/HamiltonianReduction/README.md` at this head | B1.1 descent: §R3 *Needs* (lines 1427, 1455). B1.4: lines 853, 1364. B3.1, B4.1, B4.2: §R5.1 *Needs* (line 1775). B5.2: lines 1862, 1880. Consumer's term: "curvature momentum map" (line 1757) | true; wording agrees | none |
| Cited statement: curvature is the momentum map of the gauge action on connections over a closed surface (HamiltonianReduction §R5.1, resting on B4.1's paired Leibniz rule and B4.2's left generator) | `Ω(a,b)=∫B(a∧b)`, `ξ_A=−d_Aξ`, `μ_ξ(A)=∫B(F_A,ξ)`, with B4.1's `F_(A+a)=F_A+d_Aa+½[a∧a]` | `dμ_ξ(a)=∫B(d_Aa,ξ)`; Stokes with B4.1's sign `(−1)^1`: `=∫B(a∧d_Aξ)`. `ι_(ξ_A)Ω(a)=−∫B(d_Aξ∧a)=+∫B(a∧d_Aξ)` | both sides equal; B4.2's generator `−d_Aξ` and B4.1's Leibniz sign are the ones §R5.1 uses | none |
| Layer record against the merge base | README at `5bf1356` against head | 7 layers at the base; 0 removed, 0 retitled, 0 added; 0 headings and 0 Lean declarations changed | record kept | none |

- Source locators checked against the text: 0. The change adds or alters no locator; the seeded sample targets (the sheaf and Čech items of Layer 6) lie in untouched text the change does not affect.
- Library declarations opened: 0. `Suggested.lean` is byte-identical to the merge base (the diff touches `README.md` only).
- Cross-roadmap citations resolved: 6 clauses of the changed sentence, all in HamiltonianReduction at this head (table above).
- Remaining "moment map" wording in the folder: none (`README.md` and `Suggested.lean` searched, case-insensitive; the one hit is the changed line).
- Dependency check: `depcheck: 51 roadmaps, 228 edges, 0 problem(s)`; no UPWARD or CYCLE line. The changed sentence names a consumer, not a supplier.
- Automatic checks and elaboration: the worker's targeted build of `TauCetiRoadmap.SmoothBundlesConnections.Suggested` passed on this head and was not rerun, the Lean file being unchanged; the one failed check is discussed below.
- Pull request text against this folder: the description lists SmoothBundlesConnections among the renamed roadmaps and says Lean identifiers are unchanged; both hold here. Changed line is 96 characters.
- Other open pull requests listed as changing this roadmap conflict with this one only in files of other folders (GaugeQuiltFieldTheory, GeometricQuantization, SymplecticGeometry status); none in this folder.

Overlap check: read ComplexKahlerGeometry, DifferentialGeometry, LieGroupoidsPoisson; nothing shared. The curvature momentum map is owned by HamiltonianReduction §R5.1 (this README's Scope and ownership, line 2319, and B4.2, line 1262, hand it there); LieGroupoidsPoisson at this head already writes "momentum map" for its own Hamiltonian actions.

Source independence: changed passages only; 1 passage compared (the changed sentence, a one-word terminology change that cites no source), none shared; arrangement not compared because the diff adds, removes or reorders no layer.

Research link: The roadmap supplies principal bundles, connections, curvature, holonomy and circle-bundle classification used by Atiyah and Bott's symplectic structure on connections over a surface (as cited in HamiltonianReduction §R5, via Meinrenken and Cannas da Silva) and by prequantization; rests on the README's Downstream consumers section.

## Not verifiable

- none

Automatic checks set aside as false positives: the check that the pull request changes nothing outside its roadmap folders flagged `Completed/AnalyticToricGeometry/README.md`. That file is a completed roadmap's README, the change is the same one-word rename ("symplectic moment maps" → "symplectic momentum maps" in a scope sentence), and the description names it; it is not tooling or unrelated material. It is reported to the human reviewers below because no folder's review covers it.

## Source issues

- none

## For the human reviewers

- **Scope of the pull request.** `Completed/AnalyticToricGeometry/README.md` changes by one word (line 48, "symplectic momentum maps"); the description states it, but that completed roadmap has no review of its own in this round.
- **Terminology.** The prose now says "momentum map" while the Tau Ceti identifiers it sits beside keep `moment` (`IsMomentMap`, `momentCocycle`), as the description says. Whether the project adopts "momentum map" throughout is a naming decision.
