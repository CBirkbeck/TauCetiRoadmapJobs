# Review of RandomTessellations (pull request #3452 at 6776cdb)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 36 lines changed since `f1bee54`; the previous review had no finding, and of its five small corrections and one format note, three corrections and the note are repaired correctly (the supplier now on main, the retitled target of 6.3, the finiteness clause of 3.1 and 3.2, which agrees with the Lean hypotheses). Two small corrections are carried over unrepaired, none blocking. Schneider–Weil remains unreadable legally, and that, the public repository the README names and the overlap with a pull request this roadmap may not cite are left to the human reviewers.

## C01 — The Conventions' sentence that distinct atoms give distinct flats still fails for `k = d`

A reader of the Conventions is told for `k`-flats in general (README lines 96–97) that "Because the offset measure is diffuse, almost surely distinct atoms of the parameter process give distinct flats, so counting atoms counts flats." For `k = d`, which 4.1 admits (`poissonFlat_meanContent` has `k ≤ d`), the offset space is a single point carrying a unit mass, which is not diffuse; the process has a Poisson number of atoms with mean `γ`, and every atom gives the same flat `ℝ^d`. No stated result is touched: the mean content `γ λ(B)` counts with multiplicity.

Adding "for `k < d`" to the sentence makes it true.

## C02 — The Calka locator of 5.3 names the subsection on the zero cell; the inradius of the typical cell is in the next one

5.3 (README lines 581–582) cites "Coupier (Calka), §1.3.4.1, pp. 17–18" for a subsection whose headline is the inradius of the typical cell. In the open version of the chapter, the subsection on the zero cell gives the containment probability and the law of the largest centred ball (C lines 672–690), which supports the negative-control Check; the statement that the inradius of the typical cell has the same exponential law is in the following subsection (C lines 691–706). The new note in the References says that the numbering is the published volume's, which settles the numbering but not which subsection is meant.

Citing both subsections ("§§1.3.4.1–1.3.4.2" in the README's numbering) would cover the headline.

## Previous findings

The previous review had no finding (no R item). Its small corrections, format note and question, at this head:

- C01 (IntegralGeometryOfConvexBodies called an open roadmap) — repaired: the overview and the supplier heading link it as a roadmap on main, the module docstring says "from IntegralGeometryOfConvexBodies", and the description lists it under "Suppliers, on main".
- C02 (6.3 target titled "Intensities of all faces") — repaired: the bullet is "Specific `k`-volumes of the `k`-faces", and the module docstring says "the specific `k`-volumes of the `k`-faces of the Poisson–Voronoi tessellation".
- C03 (finiteness in 3.1 and 3.2) — repaired: "the Lean-named relations assume finite face intensities, and the Euler relations for incidences and the spatial relations … also finite incidence numbers", which is what the six Lean statements assume.
- C04 (distinct atoms, `k = d`) — not repaired: the sentence of the Conventions is unchanged; written again as C01 above.
- C05 (Calka locator of 5.3) — not repaired: 5.3 still cites "§1.3.4.1, pp. 17–18"; written again as C02 above.
- N01 (formula outside a code span in the *Needs:* line of 5.2) — repaired: `m_d = 2κ_{d-1}/(d κ_d)` is in a code span.
- Question (numbering of Calka's chapter) — answered: the References now say "Section, equation and page numbers are those of the published volume."

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 3.1 finiteness paragraph against `faceIntensity_mul_incidenceNumber_comm`, `euler_faceIntensity`, `incidenceNumber_of_isNormal`, `planar_relations` | hypotheses read in the Lean file, lines 595–646; hexagons | each has `hγ : ∀ i ≤ d, γ^(i) < ∞` and no incidence hypothesis; hexagons `γ = (2, 3, 1)`: `2·3 = 1·6`, `2-3+1 = 0` | prose equals Lean | none |
| 3.1 `incidenceNumber_euler` with the added finiteness | squares, `j = 2` and `j = 0`; one infinite `n_jk` | `4-4+1 = 1`; `1-4+4 = 1`; with `n_02 = ∞`, `toReal` gives 0 and the sum would read `n_00 - n_01 + 0`, not 1: the hypothesis is needed | sound | none |
| 3.2 `spatial_relations` with the added finiteness | cubic lattice, `γ = (1, 3, 3, 1)` | `6-12+8 = 2`; `8-12+6 = 2`; `1·6 = 2·3`; `1·6 = 2·3`; `3+1 = 1+3`; normal values `4, 4, 3, 6` differ from the cubes' `6, 8, 4, 12`, as normality requires | sound | none |
| 5.2 *Needs:* formula `m_d = 2κ_{d-1}/(d κ_d)`, radius `γ m_d/2` | `d = 1, 2, 3` | `m_1 = 1`, `m_2 = 2/π`, `m_3 = 1/2`; `d = 3` radius `γ/4`, as the Check of 5.2; `d = 2`: `V_2 = π(γ/π)² = γ²/π`, the vertex intensity of 5.4 | sound | none |
| 6.3 retitled target, `d_k^(k)` | `k = 0`, `k = d` | `k = 0`: `d_0^(0) = γ^(0)`; `k = d`: `d_d^(d) = 1` (volume fraction of cells) while `γ^(d) = γ`: the new title names the right quantity | sound | none |

The rows for the untouched statements stand as in the previous review, of `f1bee54`.

- Source locators checked against the text: 1 in the changed passages (the Calka reference note and its use in 5.3, C lines 663–706, HAL numbering §2.4.1–§2.4.2, printed p. 17); the Schneider–Weil locators beside the changed passages (Theorems 10.1.2–10.1.5, 10.2.4, 7.2.7) are not readable.
- Cross-roadmap citations resolved: IntegralGeometryOfConvexBodies is on main with Conventions and §§1.1, 1.2, 1.4, 4.1–4.3, 5.1, 5.4 (its README lines 45–539); RandomClosedSetsAndBooleanModels is an open pull request adding a new roadmap, with §§1.2–1.4, 5.2, 5.4 at its head.
- Dependency check: `depcheck: 34 roadmaps, 257 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks, rerun on this head: all pass.
- Elaboration of `Suggested.lean`: exit 0, 37 `sorry` warnings, no error and no other warning. The diff changes only the module docstring, so no signature changed.
- The pull request changes nothing outside the folder; the folder is not on main. The description agrees with this head (suppliers on main and open, 37 `sorry`).

Overlap check: read RandomClosedSetsAndBooleanModels, SpatialPointPatternStatistics, SpatialCoxAndClusterProcesses, InfiniteVolumeGibbsPointProcesses, PointProcesses, IntegralGeometryOfConvexBodies, SpatialPointProcessFoundations, DeterminantalPointProcesses as in the previous review; the change adds or moves no object, and the owners stand: the Voronoi inversion formula, the Blaschke–Petkantschin formulas, the Euler relation for polytopes, and flat processes, hyperplane processes and tessellations are owned here.

Source independence: changed passages only: 3 passages (the finiteness paragraph of 3.1, the retitled bullet of 6.3, the reference note) compared with 1 source (Calka, C), none shared; largest share Schneider–Weil, 71 of 123 locators, whose text and table of contents could not be read; the diff adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: the typical-cell and zero-cell calculus and the containment probabilities are the starting formulas for the study of the shape of large cells (Kendall's conjecture, proved in several senses by Hug, Reitzner and Schneider) and for exact distributional results, as Calka's 2019 survey describes them (C lines 645–656); the line rests on that source and on the README's Beyond section.

## Not verifiable

- Every locator into Schneider–Weil, including those beside the changed passages of 3.1, 5.2 and 6.3 (that Theorem 10.2.4 gives `d_k^(k)`): the book is paywalled and cited by locator alone.
- The new statement that the section, equation and page numbers of Calka's chapter are those of the published Coupier volume: only the open version on HAL was read, where the passages are §2.4.1–§2.4.3 and equation (14) on its printed pp. 17–18.
- The locators into Chiu, Stoyan, Kendall and Mecke and into Calka's chapter of the Kendall–Molchanov volume, as in the previous review.

## Source issues

- **Misprint** in C at §2.4.1 (HAL numbering), the displays before and at (14) and the sentence after it, printed p. 17, and §2.4.2, printed p. 17: the source says the avoidance probability is the exponential of minus the measure of hyperplanes hitting the body, and the centred inball radius has mean `1/(dκ_d)`, after giving the count the mean `λ` times that measure; it should be the exponential of minus `λ` times the measure, and mean `1/(λ d κ_d)`; affects nothing.

## For the human reviewers

- Not tested: Schneider–Weil carries 71 of the 123 source locators of the layers; its text and table of contents could not be read, so wording and arrangement were not compared with it. Chiu et al. and Calka's Kendall–Molchanov chapter likewise.
- Licence: the README's section on prior formalization says seven targets are stated under the same names in the public repository lean-MSSS of the pull request's author; the repository and its licence were not opened.
- Ownership: the open pull request #417 PointProcesses, which roadmaps may not cite, also plans the Voronoi inversion formula of 2.4; SpatialPointProcessFoundations on main leaves that formula outside its scope.
- Scope: nothing to flag; the sources are refereed monographs, lecture notes and surveys, and the headline results are stated in them.
