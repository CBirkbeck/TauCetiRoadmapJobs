# Review of LinesOnSurfacesInThreeSpace (pull request #7280 at e36dd50)
**Verdict:** accepted

**Summary.** Accepted: adding §3.1 to the needs of §4.3 repairs the previous citation correction without changing a statement or introducing a dependency cycle. The title and description agree with this folder's changes. There are no findings or small corrections and one carried format note; nothing requires a separate human decision.

## N01 — The scope paragraph leaves the chart index implicit.

In `TauCetiRoadmap/LinesOnSurfacesInThreeSpace/README.md`, line 786, `Nᵢ Δᵢ` uses an index not introduced in that paragraph. Adding “in a chart `i`” after “at a general point” would define it.

## Previous findings

The previous report had no P1 or P2 findings.

- C01 — repaired: README line 624 now includes §3.1, whose chartwise discriminant criterion supplies the inference used in the third case of §4.3.
- N01 — not repaired: README line 786 still writes `Nᵢ Δᵢ` without introducing the chart index in the scope paragraph; retained as the format note above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §3.1 discriminant criterion, newly cited by §4.3 | `P = x₃ − x₁²`, `p = (1,0,1)`, chart `3` | `N₃=1`; `u₁=(0,−1,0)`, `u₂=(1,0,2)`; matrix `diag(0,−2)`, determinant `0`; `Δ₃=0` | Both conditions detect degeneracy; the form is not zero. | Citation now explicit. |
| §3.1 criterion, nondegenerate control | `P = x₁x₂ − x₃`, origin, chart `3` | `N₃=−1`; matrix `[[0,−1],[−1,0]]`, determinant `−1`; `Δ₃=1`; `N₃Δ₃=−1` | Both conditions detect nondegeneracy. | None. |
| §4.3 bound, whose needs changed | `P = x₃ − x₁³` over `ℂ` | Restriction's cubic coefficient forces `v₁=0`, then `v₃=0`; lines parallel; double points `0`; counted lines `0 ≤ 3(27−12)=45`. | Consistent; degree threshold is `15`. | None. |

Rows for untouched statements stand as in the previous review of `70d7067`.

- Changed citation: one internal edge, §4.3 → §3.1; README lines 390–393 provide exactly the discriminant criterion used at lines 617–620. No changed supplier citation.
- Source locators newly checked: 0; the change adds only an internal prerequisite. The seeded sample intersects §§3.1 and 4.3, checked above; no source statement changed.
- Automatic checks at this head: all passed, including the targeted build and supplier-gap check; none set aside. Independently repeated targeted build succeeded; direct Lean elaboration produced only 11 `sorry` warnings. The build also reports the existing Mathlib module-system advisory.
- Dependency output: `depcheck: 69 roadmaps, 250 edges, 0 problem(s)`; section output: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Lean declarations changed: 0. The supplied elaborated type of `card_lines_many_double_points_le` retains algebraic closedness, characteristic zero, irreducibility, degree ≥ 3 and the distinct-point threshold; it agrees with §4.3.
- Fingerprints: all three units (§§2.2, 3.1, 4.3) correctly classified editorial against the destination branch: only prerequisite citations and a Check's internal pointer change. All five layers and all Lean declarations remain; `core = true` is present.
- PR text: the revision is identified as corrections to existing roadmaps; five changed passages, no removed sections or declarations and no supplier added or dropped here. “In 21 files” matches the 21 roadmap files; the remaining file is the fingerprint record. Every changed path is expressly in scope for the pull request.
- Filed text: none found.

Overlap check: the added internal edge changes no ownership. The previous review read DistinctDistances, PolynomialPartitioningAndIncidences and PolynomialMethodInCombinatorics; its ownership conclusions stand. The general plane-line bound belongs here, with its real-plane case in PolynomialPartitioningAndIncidences §2.4. No overlap is introduced by this repair; the current overlap report lists no conflicting change or dropped cited id.

## Not verifiable

- External source locators were not reopened for this internal-citation-only repair; source checks stand as in the review of `70d7067`. Elekes–Kaplan–Sharir Proposition 8 remains checked only through the cited Guth–Katz statement, as recorded there.

Source independence: changed passages only. One needs line inspected, containing only internal section references; 0 source passages require comparison. No source expression or reused material added. Largest share remains Guth's 18.S997 lectures, 12 of 23 locators (previous review's count); arrangement unchanged and not compared again.

Research link: Layers 1, 2 and 5 are the line-counting inputs (Bézout bound for lines, flat points, special lines) of the proof of the Erdős distinct distances bound by Guth and Katz (2015), consumed by DistinctDistances. Layers 3–4 are the flecnode and regulus-detection route of Guth's 2012 lectures, Katz (2014) and Kollár (2014). Rests on the README's Summary and References and on Guth–Katz §4.

Scope: mainstream mathematics — the headline targets are those of Guth–Katz, Annals of Mathematics 181 (2015), 155–190 (Lemmas 3.1, 4.12, 4.14, 4.21; venue verified on the Annals' own site), with Guth's MIT OpenCourseWare lectures for the routes. The change adds no section, target or source. No cited author matches the pull request's author.

## Source issues

- none

## For the human reviewers

- none
