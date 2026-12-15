# Review of ArithmeticStatisticsPartII (pull request #4629 at b02b7ee)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 2 lines changed since `279a23c`, and a check of the pull request's title and description against this head. The one change rewords the second Check of the §1.6 unit on variable-change naturality as the previous review's small correction asked; the reworded Check is true as it stands (recomputed below). The description's paragraph on this roadmap agrees with the folder's change against main sentence by sentence. No finding, no small correction, no format note; nothing is left for a human to decide.

## Previous findings

- The review of `279a23c` had no finding (R-numbered). Its small correction C01 — repaired: line 1011 now reads "only with `u^4 = 1/4`, so u is not rational; take `u^2 = 1/2`, over `ℚ(√2)`. Then `T' ↦ 2T` is an isomorphism of the cubic algebras over ℚ".

## Verified sound

**Adversarial table.** Rows for the statement the change rewords and for the passages that cite it.

| Statement | Instances and computed values | Result |
|---|---|---|
| §1.6, second Check: `y² = x³ − 4x` is `C • W` for `W : y² = x³ − x` only with `u⁴ = 1/4` | `a₂' = 3r/u²` forces `r = 0`; `f_C(X) = X³ − u⁻⁴X`, so `u⁻⁴ = 4`. Then `u² = ±1/2`, neither a rational square: no rational u. | Holds |
| Same Check: `u² = 1/2` over `ℚ(√2)`, `T' ↦ 2T`, `(2, 0) ↦ (1, 0)` | `u = 1/√2 ∈ ℚ(√2)`; `(T − r)/u² = 2T`; `(2T)³ − 4(2T) = 8(T³ − T)`; point map `(u²·2 + 0, 0) = (1, 0)`. | Holds |
| Same Check: values `(8, 2, 4)`, classes `(2, 2, 1)` against `(2, 1, 2)` | Cofactor `X(X + 2)` at `T = 2` is 8; `x − T` at roots `(2, 0, −2)` is `(0, 2, 4)`; sum `(8, 2, 4)`, classes `(2, 2, 1)`. W at `(1, 0)`: `(0 + 2, 1, 2)`. | Holds; classes differ |
| §1.6, hypotheses paragraph: "an isomorphism of the cubic algebras exists as soon as `u^2` is in K, and the second Check shows that it then need not carry the classes over" | In the Check `u² = 1/2 ∈ ℚ`, `u ∉ ℚ`, the algebra map `T' ↦ 2T` is over ℚ, and the classes differ as computed above. | Agrees with the reworded Check |
| §1.6, first Check (same object, untouched) | `u = 1/6`, `r = 0`: `u⁻⁴ = 1296`; classes `(2, 1, 2)` on both sides, `u ∈ ℚ`. No conflict with the second Check, where `u ∉ ℚ`. | Holds |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `279a23c`.

The changed passage cites no other roadmap. The one supplier citation the folder's change against main retargets, checked again at this head:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.7, binary quartic parametrization (hypotheses sentence) | EllipticCurves §8.1 | yes (`#### 8.1 The minimal-pair integral short equation`, in this pull request's EllipticCurves) | yes: the minimal-pair condition | EllipticCurves changed since `279a23c` outside Layer 8 only |

- Folder against `279a23c`: README +1/−1, the second Check of the §1.6 unit; `Suggested.lean` unchanged. Against main the folder differs in README.md only (21 insertions, 7 deletions); no heading, layer or Lean declaration removed, renumbered or retitled.
- Pull-request text against this head (the live description was read in full, its paragraph on this roadmap included, which lies after the cut of the quoted copy): "no layer is divided, and a statement is added" (true: one bold unit at the end of §1.6, no heading added); main's §1.7 cited EllipticCurves Layers 6–7 for the naturality (true at the merge base); the unit's hypotheses `a₁ = a₃ = 0`, `s = t = 0` and what is carried (`μ`, norm class, local conditions, explicit 2-Selmer group) match line 999; §1.7 cites it in its route and *Needs:*; Scope and ownership names it; the EllipticCurves contract drops "variable-change naturality"; the Mathlib contract adds `WeierstrassCurve.VariableChange` and `WeierstrassCurve.IsCharNeTwoNF`; the Tau Ceti contract adds `WeierstrassCurve.Affine.Point.addEquivVariableChange`. The retargeting of "EllipticCurves Layer 8" to §8.1 in §1.7 falls under the description's opening paragraph (citations that name a single section's object now name that section). The title describes the pull request as a whole. No sentence is contradicted by the head and no change of this folder is left unstated.
- Source locators: the changed Check cites no source; it is a computation on the pinned conventions of the §1.6 unit.
- Files changed outside the folder since `279a23c`: all in roadmap folders that are this pull request's own, each with a review of its own.
- Automatic checks: all passed on this head; the one note is the bare `import Mathlib`, form only. Dependency check: `depcheck: 30 roadmaps, 128 edges, 0 problem(s)`, no UPWARD, CYCLE or moved line. Elaboration of `Suggested.lean` (unchanged): nine `sorry` warnings (lines 152, 162, 173, 180, 189, 198, 205, 229, 243), nothing else.
- Overlaps: #5417 also changes this folder and merges cleanly with this pull request; no cited id dropped or defined only by an open revision. The two adders of ReductiveGroups §3A.8 concern another folder of this pull request, not this roadmap, which does not cite it.

Overlap check: read ArithmeticStatisticsPartIII, GenusOneCurvesAndJacobians, ArithmeticStatisticsPartI, ArithmeticStatisticsPartVI; nothing shared. EllipticCurves keeps the Selmer groups and the explicit/cohomological comparison; this part owns the naturality of the explicit interface under a change of variables (§1.6).

Source independence: changed passages only; 1 passage (the reworded second Check of the §1.6 unit) compared with 1 source (ref-1, which has no such example), none shared; largest share of locators [6] (Bhargava, Higher composition laws III), about 19 of 136; no layer added, removed or reordered, so contents not compared.

Research link: §§1.6–1.7 are the Birch–Swinnerton-Dyer correspondence between 2-Selmer elements and locally soluble integral binary quartics, which Bhargava–Shankar (2010, [1] Theorem 3.5) use to bound the average size of 2-Selmer groups and the average rank of elliptic curves over ℚ; rests on the README's statement of purpose and ref-1.

## Not verifiable

- #5417's change to this folder: no checkout of its head was given; the overlap report says it and this pull request merge cleanly.

## Source issues

- none

## For the human reviewers

- none
