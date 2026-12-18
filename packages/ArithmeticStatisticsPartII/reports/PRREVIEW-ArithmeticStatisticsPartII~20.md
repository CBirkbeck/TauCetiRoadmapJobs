# Review of ArithmeticStatisticsPartII (pull request #4629 at 7bbc75a)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines since `d6ad8f0`, and a check of the pull request's title and description against this head. The folder is byte-for-byte what the previous review accepted, and the description's paragraph on this roadmap still agrees, sentence by sentence, with the folder's change against main. One small correction, not blocking: the head of #7157 now conflicts with this pull request in one line of this README, and the description does not say so. No finding, no format note; nothing is left for a human to decide.

## C01 — The description does not say that this README now conflicts with #7157, in the EllipticCurves bullet of Scope and ownership

Whoever merges second has to resolve a conflict that the description's paragraph on ArithmeticStatisticsPartII does not mention; the merge-order block lists #7157 under "Also changed by" for this folder and gives the general rule (the second to merge is rebased on the first), but not that the two heads collide here, nor where. A three-way merge of this README at the two heads (#4629 at `7bbc75a`, #7157 at `685010f`) over their common merge base `05dde72` leaves exactly one conflict: this pull request rewrites the bullet "EllipticCurves Layers 1, 5–8 owns isogenies, …" of Scope and ownership (line 2157), adding "and that interface's naturality under a change of variables (§1.6)", and #7157 inserts its new bullet on GenusOneCurvesAndJacobians directly above that same line. Everything else merges: the new unit of §1.6, the three edits of §1.7 and the three contract paragraphs fall on lines #7157 leaves alone, and #7157 does not restate the variable-change naturality.

The paragraph on ArithmeticStatisticsPartII would be right with one more sentence, in the form the description already uses for HermitianKTheoryOfPoincareCategories, for example: "#7157 adds a bullet directly above the EllipticCurves bullet of Scope and ownership, which this pull request rewrites, so the two conflict in that one line; the second to merge is rebased on the other and keeps both."

## Previous findings

- The review of `d6ad8f0` had no finding, no small correction and no format note; there is nothing to repair, and the folder did not change.

## Verified sound

**Adversarial table.** The folder's diff since `d6ad8f0` is empty, so no statement changed; the rows are for the statements the description's paragraph on this roadmap describes, recomputed.

| Statement | Instances and computed values | Result |
|---|---|---|
| Description and §1.7: `y² = x³ + 1296Ax + 46656B` is `y² = x³ + Ax + B` under a change of variables with `s = t = 0` | `u = 1/6`, `r = 0`: `f_C(X) = u⁻⁶ f(u²X) = X³ + u⁻⁴AX + u⁻⁶B`; `6⁴ = 1296`, `6⁶ = 46656`. | Holds |
| §1.6 unit: `T' ↦ (T − r)/u²` sends `x' − T'` to `u⁻²(x − T)` | `x = u²x' + r`: `x' − (T − r)/u² = (x − T)/u²`; `u⁻²` is a square because `u ∈ K`. | Holds |
| §1.6, first Check: `y² = x³ − 1296x`, `u = 1/6`, values `(2592, 36, 72)` against `(2, 1, 2)` | At `(36, 0)`: cofactor `36·72 = 2592`; `x − T` at roots `0, −36` is `36, 72`; classes `(2·36², 6², 2·6²)` = `(2, 1, 2)`. | Holds |
| §1.6, second Check: `y² = x³ − 4x`, `u² = 1/2`, values `(8, 2, 4)` | At `(2, 0)`: cofactor `2·4 = 8`; `x − T` at roots `0, −2` is `2, 4`; classes `(2, 2, 1) ≠ (2, 1, 2)`. | Holds (negative control) |

The rows of the earlier reviews for the untouched statements stand as in the previous review, of `d6ad8f0`.

No section changed since `d6ad8f0`. The one supplier citation the folder's change against main retargets, resolved again at this head:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.7, binary quartic parametrization (hypotheses sentence) | EllipticCurves §8.1 | yes (`#### 8.1 The minimal-pair integral short equation`, in this pull request's EllipticCurves) | yes: the minimal-pair condition | EllipticCurves folder unchanged since `d6ad8f0` |

- Folder against `d6ad8f0`: no change in either file. Against main (merge base `05dde72`): README only, 21 insertions and 7 deletions; no heading, layer or Lean declaration removed, renumbered or retitled.
- Pull-request text against this head (the live description read in full; its paragraph on this roadmap lies after the cut of the quoted copy and is word for word the one the previous review checked). Each sentence checked again against the diff from main: one bold unit added at the end of §1.6, no heading added; the merge base's §1.7 cites EllipticCurves Layers 6–7 for the naturality; hypotheses `a₁ = a₃ = 0`, `s = t = 0`, and what is carried (`μ`, norm class, local conditions, explicit 2-Selmer group) as in the unit; §1.7 cites it in its route and its *Needs:* paragraph; Scope and ownership names it; the EllipticCurves contract drops "variable-change naturality"; the Mathlib contract adds `WeierstrassCurve.VariableChange` and `WeierstrassCurve.IsCharNeTwoNF`; the Tau Ceti contract adds `WeierstrassCurve.Affine.Point.addEquivVariableChange`. No sentence is contradicted by the head. The title describes the pull request as a whole. The one thing unstated is C01.
- Conflict with #7157: three-way merge of the README over merge base `05dde72` (confirmed as the merge base of the two heads); one conflict region, the Scope and ownership bullet at README line 2157; #5417 merges cleanly by the overlap report.
- Library declarations opened at the pins: `WeierstrassCurve.IsCharNeTwoNF` (Mathlib `AlgebraicGeometry/EllipticCurve/NormalForms.lean`); `WeierstrassCurve.VariableChange` (Mathlib `AlgebraicGeometry/EllipticCurve/VariableChange.lean`); `WeierstrassCurve.Affine.Point.addEquivVariableChange` (used in Tau Ceti `AlgebraicGeometry/EllipticCurve/QuadraticTwist/Basic.lean`).
- Changes of the pull request outside this folder, against main: all under `TauCetiRoadmap/`, in the roadmap folders that are the pull request's own, each with a review of its own. Since `d6ad8f0`: DiamondsAndVStacksPartII and EllipticCurveModularity only, neither cited by the changed passages.
- Automatic checks: all passed on this head; the one note is the bare `import Mathlib`, form only. Dependency check: `depcheck: 43 roadmaps, 153 edges, 0 problem(s)`, no UPWARD, CYCLE or moved line. Elaboration of `Suggested.lean`: nine `sorry` warnings (lines 152, 162, 173, 180, 189, 198, 205, 229, 243), nothing else.
- Overlaps: no cited id is dropped or defined only by an open revision. The ids two pull requests add to IgusaVarietiesAndTorsionConcentrationPartII (§§9.7, 11.10, 11.11) and to ReductiveGroups (§3A.8) are in other folders of this pull request; this roadmap cites none of them.

Overlap check: read ArithmeticStatisticsPartIII, GenusOneCurvesAndJacobians, ArithmeticStatisticsPartI, ArithmeticStatisticsPartVI; nothing shared. EllipticCurves keeps the Selmer groups and the explicit/cohomological comparison; this part owns the naturality of the explicit interface under a change of variables (§1.6). #7157's revision of this README hands genus-one models, their invariants and minimisation to GenusOneCurvesAndJacobians and does not state the §1.6 naturality.

Source independence: changed passages only; none changed since `d6ad8f0`, so 0 passages compared; largest share of locators [6] (Bhargava, Higher composition laws III), about 19 of 136; no layer added, removed or reordered, so contents not compared.

Research link: §§1.6–1.7 are the Birch–Swinnerton-Dyer correspondence between 2-Selmer elements and locally soluble integral binary quartics, which Bhargava–Shankar (2010, [1] Theorem 3.5) use to bound the average size of 2-Selmer groups and the average rank of elliptic curves over ℚ; rests on the README's statement of purpose and ref-1.

Scope: mainstream mathematics — number theory; headlines stated in Bhargava–Shankar, Annals of Mathematics 181 (2015), 191–242, and Bhargava, Annals of Mathematics 159 (2004), 1329–1360 and 167 (2008), 53–94, each verified on the journal's own article page; no cited work is by the pull request's author; the revision adds one statement, the transport that [1] Theorem 3.5 uses.

## Not verifiable

- #5417's change to this folder: no checkout of its head was given; the overlap report says it and this pull request merge cleanly.

## Source issues

- none

## For the human reviewers

- none
