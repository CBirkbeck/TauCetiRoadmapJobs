# Review of MinimalSurfaces (pull request #6212 at f370337)
Folder: `TauCetiRoadmap/RiemannianGeometry/MinimalSurfaces/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 5 lines changed since `dc994a3` (the source line of 2.7), together with the pull request's title and description. The new wording of the source line was read against Hoffman and Karcher's Proposition 2.1 and its proof and is exact; the title and the description agree with this folder's change against the base and with this head. There are no findings and no small corrections; two format notes are carried from the previous review, neither blocking. One fact is left for the human reviewers.

## N01 — Some Checks and comparisons in 6.3a–6.3d use sections their `*Needs:*` lines do not list

Carried unchanged: the Checks of 6.3a and 6.3d use 6.5, those of 6.3b use 2.1 and MS8's example, and 6.3d compares with MS7 and 7.8. Listing them marked "(Checks only)" would complete the lines; no cycle arises.

## N02 — Untouched text: the Lean statements of 4.2 and 5.1 do not assume the source surface Hausdorff

Carried unchanged: `range_eq_plane_of_minimal_of_nonneg` and `exists_sq_mul_hessianCoordNormSq_le_lintegral` carry `[TopologicalSpace S]` with no `[T2Space S]`, while the README's surfaces are Hausdorff. Both stay true; the binder would make the two agree.

## Previous findings

- The previous report (at `dc994a3`) raised no finding.
- Its C01 (the source line of 2.7 said Hoffman and Karcher prove the `n = 2` expansion) — repaired: "which states the expansion for `n = 2` on embedded ends of finite total curvature and proves it when the Gauss map is one-to-one at the end". The repair introduces no new problem.
- Its N01 and N02 — not repaired; carried under the same numbers.

## Verified sound

| Statement | Instance | Roadmap side | Computed side | Result |
|---|---|---|---|---|
| 2.7 source line against HK Proposition 2.1 and its proof | what is stated, what is proved | states the `n = 2` expansion for embedded ends of finite total curvature; proves it for a one-to-one Gauss map | Proposition: complete embedded end, finite total curvature, (2.20); proof: case `g(z) = z`, `g = z^k` left to the reader (HK lines 773–784) | agrees |
| 2.7, `n = 2` expansion against HK (2.20) | terms of w | `a log|x| + b + Σ c_j x_j|x|^(−2) + O(|x|^(−2))` | `α log ρ + β + ρ⁻²(γ₁x₁ + γ₂x₂) + O(ρ⁻²)` (HK line 777) | agrees |
| 2.7, catenoid Check | upper end | `a = 1`, `b = log 2`, `c = 0` | `arccosh ρ = log(ρ + √(ρ²−1)) = log 2ρ + log(1 − 1/(4ρ²) − …) = log ρ + log 2 − 1/(4ρ²) + …` | holds |
| 2.7, change of centre | centre moved by `o′`, `x = x′ + o′` | `c_j ↦ c_j + (2−n)a o′_j` (`n ≥ 3`), `c_j + a o′_j` (`n = 2`) | `a|x′+o′|^(2−n) = a|x′|^(2−n) + (2−n)a x′·o′|x′|^(−n) + O(|x′|^(−n))`; `a log|x′+o′| = a log|x′| + a x′·o′/|x′|² + O(|x′|^(−2))` | holds |

The rows for the statements the change does not touch stand as in the previous review, of `dc994a3`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.7 | RiemannianGeometry §R5a.2 | yes | yes | unchanged citation; the changed line cites no roadmap |

- Source locators checked against the text: 1 (HK Proposition 2.1 and (2.20), p. 20, with the opening of its proof), in arXiv:math/9508213v1 as the References entry gives it.
- Seeded sample: none of its targets lies in the changed passage; they stand as in the earlier reviews.
- Pull request text: the title's count (13 + 6 + 5 + 5 + 5 = 34 sections in five roadmaps) and the MinimalSurfaces sentences were compared with the folder's diff against the merge base, hunk by hunk (scope, conventions, supplier contracts, the guide, the end of 6.1, 6.3, 6.5, 12.1, the Examples of Layers 2 and 6, the Dependencies of Layer 6, the References) and with this head: 6.3 and 6.5 cite R5a.4, 12.1 cites R5a.5, 2.7 cites Chodosh–Li (`n ≥ 3`) and Hoffman–Karcher (`n = 2`); five headings added, none removed, no Lean declaration changed. No sentence is contradicted and no change of this folder is left unstated. The changes made outside the folder since `dc994a3` (the Euclidean Federer–Fleming theorem of GeometricCurrents G4b, five Tau Ceti names in RiemannianGeometry) are stated in the description.
- Record: 11 layers at the merge base and at this head; no layer or item removed or retitled.
- Automatic checks: all pass. The dependency check printed `depcheck: 33 roadmaps, 130 edges, 0 problem(s)`, with no UPWARD or CYCLE line. Nothing changes outside the pull request's own folders.
- Elaboration: `Suggested.lean` gives five `sorry` warnings (lines 55, 89, 116, 138, 158) and nothing else; the file is unchanged since `dc994a3`, so the one-tactic probe and the binder comparison of the earlier reviews stand.
- Overlaps: no other open pull request changes this folder; no cited id is dropped; no id is added twice.

Overlap check: read RiemannianGeometry (main and this pull request), PositiveMass, Varifolds, Surfaces; nothing shared beyond what the previous reviews settled (R5a.4 and R5a.5 owned by the parent, 6.3b owned here and cited by Poincare3D §9.5, the cutoffs owned by Surfaces §6.2).

Source independence: changed passages only. 1 passage (the source line of 2.7) compared with 1 source (HK), none shared. Largest share: Chodosh, about 61 of about 180 locators. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: Layers 8–12 reach the Choi–Schoen compactness theorem (1985); 7.4–7.5 give Schoen's curvature estimate (1983) by Lynch's route; 7.8 is Simon's strict stability. 6.3b supplies Poincare3D §9.5's branched minimal spheres for Morgan–Tian's Lemmas 18.10–18.11. This rests on the README and on Poincare3D at this head.

## Not verifiable

- [Simons] §5, the source of 6.5: no legal copy (Ann. of Math. 88), as in earlier reviews; untouched by this change.
- The published version of [HK] (Geometry V, Springer) was not opened; the References entry says that locators are to the arXiv version, which was read.
- The description's counts under "How it was checked" (the 7 groups of mutually dependent sections and the 810 unresolved references of the tree-wide graph) were not recomputed; they concern the whole tree, not this folder.

## Source issues

- none

## For the human reviewers

- Scope of a source: [Chodosh], the source with the largest share of the locators, is a set of lecture notes on its author's page (version of 15 September 2025), not a refereed text; 6.3b cites it beside the refereed [EM].
