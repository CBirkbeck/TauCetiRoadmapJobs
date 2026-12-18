# Review of MinimalSurfaces (pull request #7019 at 9d49247)
Folder: `TauCetiRoadmap/RiemannianGeometry/MinimalSurfaces/`
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 5 lines changed since `635f4b1`, all in the Dependencies paragraph of Layer 6, together with a check of the pull request's title and description against this head. The new sentences state exactly the uses outside the layer that the *Needs* lines of 6.3b, 6.3c and 6.3d list, and none of the sections they name uses 6.3a–6.3d; the title and the description agree with the change. There are no findings and no small corrections; two format notes are carried over from the previous review, neither blocking. One fact is left for the human reviewers.

## N01 — The first two Checks of 6.3c use the equatorial sphere of 6.5, but the *Needs* line of 6.3c does not list 6.5

The value `−8π` needs `II = 0` and area `4π` for `S²_eq`, and `−16π` the same area; both facts come from 6.5, which 6.3a and 6.3d list for the same use. Writing "6.4, 6.5 and the opening of MS7 (Checks only)" (line 1574) would make the line match the description's account of it. The edge lies inside Layer 6, so the Dependencies paragraph is unaffected.

## N02 — Untouched text: `Suggested.lean`, the statements of 4.2 and 5.1 do not assume the source surface is Hausdorff

`range_eq_plane_of_minimal_of_nonneg` and `exists_sq_mul_hessianCoordNormSq_le_lintegral` take `[TopologicalSpace S]` but no `[T2Space S]`, while the README's surfaces are Hausdorff. Both statements stay true without it. Adding the binder would bring them into line with the README, in a separate pull request; the description lists this as left out on purpose.

## Previous findings

- The previous report raised no finding (no R item).
- Its C01 (the Dependencies paragraph of Layer 6 called the layer independent of Layers 2–5) — repaired: "Independent of Layers 2–5, except that a Check of 6.3b uses 2.1. Another Check of 6.3b uses the Examples of MS8, a Check of 6.3c the opening of MS7, and the comparison in 6.3d the opening of MS7 and 7.8".
- Its N01 (6.5 missing from the *Needs* line of 6.3c) — not repaired: the line still ends "6.4 and the opening of MS7 (Checks only)." Carried as N01.
- Its N02 (no Hausdorff binder in 4.2 and 5.1) — not repaired, in untouched text. Carried as N02.

## Verified sound

The diff changes no statement; the rows are for the statements the changed sentences cite.

| Statement | Instance | Roadmap side | Computed side | Result |
|---|---|---|---|---|
| "a Check of 6.3b uses 2.1" | `f = x² − y²` in the minimal-surface equation of 2.1 | left-hand side `8(y² − x²)`, image not minimal | `(1+4y²)·2 − 2·(2x)(−2y)·0 + (1+4x²)·(−2) = 8(y² − x²) ≠ 0` | holds; the Check does use 2.1 |
| "Another Check of 6.3b uses the Examples of MS8" | `z ↦ (z², z³)` | branch point of order 1 at 0, image not smooth there | `u_z = ½(2z, −2iz, 3z², −3iz²) = z·ψ`, `ψ(0) = (1, −i, 0, 0) ≠ 0`: order 1 | holds |
| "a Check of 6.3c [uses] the opening of MS7" | catenoid, `λ = cosh² v`, ν of MS7 | last term `2 cosh⁻² v dv dθ = |A|² dμ` | `|A|² = 2 cosh⁻⁴ v`, `dμ = cosh² v dv dθ`; product `2 cosh⁻² v dv dθ` | holds |
| "the comparison in 6.3d [uses] the opening of MS7 and 7.8" | `B = ∅`, trivial ρ, two-sided, `V = φν` | MS7's scalar condition; 7.8 for stability across a singular set | `Q_ρ(φν) = ∫(|∇φ|² − (|A|² + Ric(ν,ν))φ²)`; on `S²_eq`, `φ = 1`: `−2·4π = −8π`, MS7's own sign Check | agrees |
| "none of the three uses 6.3a–6.3d" | every line of the README outside 6.3a–6.3d that names 6.3a–6.3d | no use in MS7's opening, 7.8 or the Examples of MS8 | mentions only in Scope, Conventions, supplier contracts, the guide, 6.1's forward remark and Layer 6's own Examples and Dependencies; none in Layers 7 or 8; 2.1 none either | no cycle |
| "Independent of Layers 2–5, except …" | the four *Needs* lines of 6.3a–6.3d and the other *Needs* lines of Layer 6 | one exception: 2.1 | ids from Layers 2–5 on those lines: 2.1 only (6.3b, Checks only); 6.4 and 6.5 are in Layer 6 | holds |

The rows for untouched statements stand as in the previous review, of `635f4b1`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 6 Dependencies | HopfRinow Layer 1 | yes (completed roadmap, "Layer 1: the geodesic equation, the flow, and the exponential map") | yes: covariant derivative along a curve | line unchanged by the diff |
| Layer 6 Dependencies | RiemannianGeometry §R4.3 | yes (item 3 of R4) | yes: covering criterion and universal covering manifold | line unchanged |
| Layer 6 Dependencies | PseudoholomorphicCurveAnalysis §1.2 | yes ("Embeddings, products and composition") | yes | line unchanged |
| Layer 6 Dependencies | PseudoholomorphicCurveAnalysis §2.4 | yes ("Isothermal coordinates and bordered Riemann surfaces") | yes | line unchanged |
| Layer 6 Dependencies | PseudoholomorphicCurveAnalysis §3.2 | yes ("Interior estimates and regularity for `∂̄`") | yes | line unchanged |
| Layer 6 Dependencies | PseudoholomorphicCurveAnalysis §3.5 | yes ("Similarity principle and unique continuation") | yes | line unchanged |

- Source locators checked against the text: 0. The changed sentences cite no source, and none of the fifteen seeded targets lies in a changed passage (6.3a–6.3d and 6.1–6.4 are cited by it, with their text and locators unchanged since `635f4b1`).
- Library declarations opened at the pin: 0; the change names none.
- Cross-roadmap citations resolved on `main` this round: 6 (table), headings reopened.
- Automatic checks: all pass (the bare `import Mathlib` note is not a remark). The dependency check printed `depcheck: 42 roadmaps, 139 edges, 0 problem(s)`, with no UPWARD or CYCLE line. Nothing outside the pull request's own fifteen folders changes.
- Elaboration: `Suggested.lean` gives five `sorry` warnings (lines 55, 89, 116, 138, 158) and nothing else; the file is unchanged since the merge base.
- Record: 11 layers at the merge base and at this head; no heading removed, added or retitled; no Lean declaration changed.
- Pull request text: the title counts fifteen roadmaps and the diff against `main` changes fifteen READMEs and three `Suggested.lean` files (GraphDirectedSystemsAndSchiefsTheorem, PCurvature, PolynomialsOverFiniteFields), as the description says; SolvingPolynomialEquationsByRadicals is unchanged against `main`, as "Left out" says. The MinimalSurfaces row describes the four *Needs* lines and the Dependencies paragraph as they stand at this head (2.1, the opening of MS7, 7.8, the Examples of MS8; "(Checks only)", "(for the comparison only)"), and "Nothing here changes what a target states" holds for this folder. No sentence is contradicted and no change to this folder is left unstated.
- Overlaps: one other open pull request (the one adding MinimalConesAndBernsteinProblem) adds five lines to this README's Scope and ownership, near line 118; it merges cleanly with this head and touches no line this pull request changes, and the description's merge-order paragraph names it. No cited id is dropped; no id is added twice.

Overlap check: read RiemannianGeometry (main), Surfaces (main), PositiveMass (main and this pull request's head); nothing shared.

Source independence: changed passages only. 1 passage compared (the four added lines of the Dependencies paragraph of Layer 6), which cites no source and restates the roadmap's own *Needs* lines; none shared. Largest share: [Chodosh], 60 of 175 bracketed citations (count of an earlier review; the README's citations are unchanged). No layer was added, removed or reordered, so the arrangement was not compared.

Research link: Layers 8–12 reach Choi–Schoen's compactness theorem (1985); 7.4–7.5 give Schoen's curvature estimate (1983); 6.3a is White's bumpy-metrics notion (2017); 6.3b–6.3d set up the branched area index of Ejiri–Micallef (2008), which Poincare3D §9.5 uses for branched minimal spheres. Rests on the README, its References, and EM as read.

Scope: mainstream mathematics — headline targets in Choi–Schoen, Invent. Math. 81 (1985); Hoffman–Meeks, Invent. Math. 101 (1990); Schoen, Annals of Math. Studies 103, Princeton (1983); Frankel, Ann. of Math. 83 (1966); Colding–Minicozzi, AMS GSM 121 (2011). Venues taken from their DOIs and standard records; publisher pages not reopened this round.

## Not verifiable

- none in the changed passages.

## Source issues

- none

## For the human reviewers

- [Chodosh], the source with the largest share of the locators (60 of 175), is a set of lecture notes on its author's page, not a refereed text; 6.3b cites it beside the refereed [EM].
