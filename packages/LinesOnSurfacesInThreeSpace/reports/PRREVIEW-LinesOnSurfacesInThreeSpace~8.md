# Review of LinesOnSurfacesInThreeSpace (pull request #7280 at 89e4dea)
**Verdict:** accepted

**Summary.** Accepted: the folder has no changed line since the head of the previous review, and the pull request's title and description, read against this head, say nothing the folder contradicts and leave no change of this folder unstated that a reader must know. There are no findings and no small corrections, and one carried format note; nothing requires a separate human decision.

## N01 — The scope paragraph leaves the chart index implicit.

In `TauCetiRoadmap/LinesOnSurfacesInThreeSpace/README.md`, in the first paragraph of Scope and ownership (line 786), `Nᵢ Δᵢ` uses an index that paragraph does not introduce. Adding "in a chart `i`" after "at a general point" would define it.

## Previous findings

The previous report had no P1 or P2 findings and no small corrections.

- N01 — not repaired: README line 786 still reads "lines through every point of `Z(P)` where `Nᵢ Δᵢ` does not vanish" with no chart index introduced; retained as the format note above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §2.2 flatness polynomials (its needs line gained §1.1) | `P = x₁x₂ − x₃`, `j = 1` | `N = (x₂, x₁, −1)`, `e₁ × N = (0, 1, x₁)`, `H(e₁ × N) = (1, 0, 0)`, flatness vector `(0, 1, x₁)`; degree `1 ≤ 3·2 − 4 = 2`. | Component `1` never vanishes: no flat point, as for a nondegenerate quadric; the line criterion uses §1.1. | None. |
| §3.1 Check (pointer now "Layer 1") | `P = x₁x₂ − x₃`, `i = 3` | `u₁ = (0, 1, x₁)`, `u₂ = (−1, 0, −x₂)`, `q = 2V₁V₂ = −2α₁α₂`; Layer 1 lines through `p` have directions `(0, 1, p₁)`, `(1, 0, p₂)`. | Agree up to sign; Layer 1 (§1.1 Checks, Examples) does name these two families. | None. |
| §4.3 lines with many double points (needs gained §§1.1, 3.1) | `d = 3`; `d = 2` as control | `9d − 12 = 15 ≥ 3d − 4 = 5`; `d(3d − 4) = 15 ≤ d(9d − 12) = 45`. For `d = 2`: `x₁x₂ − x₃` has infinitely many such lines against `2·6 = 12`. | Bound consistent in each branch; `d ≥ 3` needed, as the Check says. Route uses §1.1 (vanishing on a line) and §3.1 (`Nᵢ Δᵢ`). | None. |

Rows for untouched statements stand as in the previous review, of `e177323`.

- Change since `e177323` in the folder: 0 lines. The pull request's own change to the folder against its merge base is 13 README lines (needs of §§2.2 and 4.3, a Check's pointer in §3.1, two scope sentences); no heading, layer or Lean declaration is removed, added or restated. All five layers remain; `core = true` is present.
- Pull request text against this head: the table row for this roadmap ("0 blocking, 5 small") matches the five edits; "in 22 files" matches the 22 roadmap files changed; "Six Lean files change" matches the six `Suggested.lean` files in the diff, none of them this folder's; the DistinctDistances paragraph matches the scope sentence at README lines 813–815 and `TauCetiRoadmap/DistinctDistances/README.md` lines 265, 286, 360, 405 and 473 (§§1.1–1.3, 2.1, 5.2, 5.3); "adds only" the fingerprint record outside the roadmap folders matches the diff (23 files: 22 roadmap files and the record). No section, declaration or supplier of this folder is added or removed, so the text owes no further statement about it.
- Changes outside the folder against the base: only the fifteen other named roadmap folders and the fingerprint record.
- Automatic checks at this head: all passed, none set aside. Repeated here: `depcheck: 167 roadmaps, 1145 edges, 0 problem(s)`; `sections: 0 finding(s) against 4d6c8b43c618 (CYCLE, UNRESOLVED and HELD block)`; direct elaboration of `Suggested.lean` gives 11 `sorry` warnings and nothing else.
- Fingerprints: §§2.2, 3.1 and 4.3 are recorded and read as editorial; each change adds a prerequisite citation the route already used or renames a Check's internal pointer, and no hypothesis or conclusion changes.
- Supplier citations: no changed section cites another roadmap, so no citation table is owed. The Dependencies paragraphs of Layers 2 and 4 ("Layer 1"; "Layers 1 to 3") cover the added needs.
- Filed text: none found.

Overlap check: read DistinctDistances, PolynomialPartitioningAndIncidences and PolynomialMethodInCombinatorics in the earlier rounds, and DistinctDistances' citations of this roadmap again at this head; nothing shared without an owner. The plane-line count is owned here (§1.2), with its real planar case in PolynomialPartitioningAndIncidences §2.4; DistinctDistances consumes §§1.1–1.3, 2.1, 5.2 and 5.3. The one other open pull request that touches this roadmap's neighbours merges cleanly with this one, and no cited id is dropped.

## Not verifiable

- External source locators were not reopened: nothing in the folder changed since `e177323`. Source checks stand as in the earlier full review; Elekes–Kaplan–Sharir Proposition 8 remains checked only through the cited Guth–Katz statement, as recorded there.
- The description as quoted for this review is cut inside its generated merge-order block; what follows the cut was not read.

Source independence: changed passages only. No line of the folder changed since `e177323`; 0 source passages require comparison, and no source expression or reused material is added. Largest share remains Guth's 18.S997 lectures, 12 of 23 locators (the earlier review's count); the arrangement is unchanged and was not compared again.

Research link: Layers 1, 2 and 5 are the line-counting inputs (Bézout bound for lines, flat points, special lines) of the proof of the Erdős distinct distances bound by Guth and Katz (2015), consumed by DistinctDistances. Layers 3–4 are the flecnode and regulus-detection route of Guth's 2012 lectures, Katz (2014) and Kollár (2014). Rests on the README's Summary and References and on Guth–Katz §4.

Scope: mainstream mathematics — the headline targets are those of Guth–Katz, Annals of Mathematics 181 (2015), 155–190 (Lemmas 3.1, 4.12, 4.14, 4.21; venue verified on the Annals' own site), with Guth's MIT OpenCourseWare lectures for the routes. The change adds no section, target or source. No cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- none
