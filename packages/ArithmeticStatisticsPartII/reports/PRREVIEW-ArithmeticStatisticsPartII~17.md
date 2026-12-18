# Review of ArithmeticStatisticsPartII (pull request #4629 at d6ad8f0)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines since `b02b7ee`, and a check of the pull request's title and description against this head. The folder is byte-for-byte what the previous review accepted, and the description's paragraph on this roadmap agrees, sentence by sentence, with the folder's change against main. No finding, no small correction, no format note; nothing is left for a human to decide.

## Previous findings

- The review of `b02b7ee` had no finding, no small correction and no format note; there is nothing to repair, and the folder did not change.

## Verified sound

**Adversarial table.** The folder's diff since `b02b7ee` is empty, so no statement changed; the rows are for the statements the description's paragraph on this roadmap describes.

| Statement | Instances and computed values | Result |
|---|---|---|
| Description and §1.7: `y² = x³ + 1296Ax + 46656B` is `y² = x³ + Ax + B` under a change of variables with `s = t = 0` | `u = 1/6`, `r = 0`: `f_C(X) = u⁻⁶ f(u²X) = X³ + u⁻⁴AX + u⁻⁶B`; `u⁻⁴ = 1296`, `u⁻⁶ = 46656`. | Holds |
| §1.6 unit: `f_C(X) = u⁻⁶ f(u²X + r)` and `T' ↦ (T − r)/u²` sends `x' − T'` to `u⁻²(x − T)` | `x = u²x' + r`: `x' − (T − r)/u² = (x − r − T + r)/u² = u⁻²(x − T)`; `u⁻²` is a square since `u ∈ K`. | Holds |
| §1.6, first Check: `y² = x³ − 1296x`, `u = 1/6`, values `(2592, 36, 72)` against `(2, 1, 2)` | At `(36, 0)`: cofactor `X(X + 36) = 2592`; `x − T` at roots `(36, 0, −36)` is `(0, 36, 72)`; classes `(2·36², 1, 2)` = `(2, 1, 2)`. W at `(1, 0)`: `(2, 1, 2)`. | Holds |
| §1.6 hypothesis `s = t = 0` (description: "a change of variables with `s = t = 0`") | Mathlib's formulas with `a₁ = a₃ = 0`: `a₁' = 2s/u`, `a₃' = 2t/u³`; char ≠ 2, so both vanish exactly when `s = t = 0`. | Holds |

The rows of the earlier reviews for the untouched statements stand as in the previous review, of `b02b7ee`.

No section changed since `b02b7ee`. The one supplier citation the folder's change against main retargets, resolved again at this head:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.7, binary quartic parametrization (hypotheses sentence) | EllipticCurves §8.1 | yes (`#### 8.1 The minimal-pair integral short equation`, in this pull request's EllipticCurves) | yes: the minimal-pair condition | EllipticCurves README unchanged since `b02b7ee` |

- Folder against `b02b7ee`: no change in either file. Against main (merge base `05dde72`): README only, 21 insertions and 7 deletions; no heading, layer or Lean declaration removed, renumbered or retitled.
- Pull-request text against this head (the live description read in full; its paragraph on this roadmap lies after the cut of the quoted copy). Each sentence checked against the diff from main: "no layer is divided, and a statement is added" (one bold unit at the end of §1.6, no heading added); main's §1.7 cited EllipticCurves Layers 6–7 for the naturality (so at the merge base); hypotheses `a₁ = a₃ = 0`, `s = t = 0`, and what is carried (`μ`, norm class, local conditions, explicit 2-Selmer group) as in the unit; §1.7 cites it in its route and its *Needs:* paragraph; Scope and ownership names it; the EllipticCurves contract drops "variable-change naturality"; the Mathlib contract adds `WeierstrassCurve.VariableChange` and `WeierstrassCurve.IsCharNeTwoNF`; the Tau Ceti contract adds `WeierstrassCurve.Affine.Point.addEquivVariableChange`. The retargeting of "EllipticCurves Layer 8" to §8.1 in §1.7 falls under the description's opening paragraph. The title describes the pull request as a whole. No sentence is contradicted by the head; no change of this folder is unstated.
- Library declarations opened at the pins: `WeierstrassCurve.IsCharNeTwoNF` (Mathlib `AlgebraicGeometry/EllipticCurve/NormalForms.lean`); `WeierstrassCurve.Affine.Point.addEquivVariableChange` (used in Tau Ceti `AlgebraicGeometry/EllipticCurve/QuadraticTwist/Basic.lean`).
- Changes of the pull request outside this folder, against main: all under `TauCetiRoadmap/`, in the roadmap folders that are the pull request's own, each with a review of its own.
- Automatic checks: all passed on this head; the one note is the bare `import Mathlib`, form only. Dependency check: `depcheck: 40 roadmaps, 139 edges, 0 problem(s)`, no UPWARD, CYCLE or moved line. Elaboration of `Suggested.lean`: nine `sorry` warnings (lines 152, 162, 173, 180, 189, 198, 205, 229, 243), nothing else.
- Overlaps: #5417 also changes this folder and merges cleanly with this pull request; no cited id is dropped or defined only by an open revision. The ids two pull requests add to IgusaVarietiesAndTorsionConcentrationPartII (§§9.7, 11.10, 11.11) and to ReductiveGroups (§3A.8) are in other folders of this pull request; this roadmap cites none of them.

Overlap check: read ArithmeticStatisticsPartIII, GenusOneCurvesAndJacobians, ArithmeticStatisticsPartI, ArithmeticStatisticsPartVI; nothing shared. EllipticCurves keeps the Selmer groups and the explicit/cohomological comparison; this part owns the naturality of the explicit interface under a change of variables (§1.6).

Source independence: changed passages only; none changed since `b02b7ee`, so 0 passages compared; largest share of locators [6] (Bhargava, Higher composition laws III), about 19 of 136; no layer added, removed or reordered, so contents not compared.

Research link: §§1.6–1.7 are the Birch–Swinnerton-Dyer correspondence between 2-Selmer elements and locally soluble integral binary quartics, which Bhargava–Shankar (2010, [1] Theorem 3.5) use to bound the average size of 2-Selmer groups and the average rank of elliptic curves over ℚ; rests on the README's statement of purpose and ref-1.

Scope: mainstream mathematics — number theory; headlines stated in Bhargava–Shankar, Annals of Mathematics 181 (2015), 191–242, and Bhargava, Annals of Mathematics 159 (2004), 1329–1360 and 167 (2008), 53–94, each verified on the journal's own article page; no cited work is by the pull request's author; the revision adds one statement, the transport that [1] Theorem 3.5 uses.

## Not verifiable

- #5417's change to this folder: no checkout of its head was given; the overlap report says it and this pull request merge cleanly.

## Source issues

- none

## For the human reviewers

- none
