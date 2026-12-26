# Review of LinesOnSurfacesInThreeSpace (pull request #7280 at e177323)
**Verdict:** accepted

**Summary.** Accepted: since the head of the previous review the folder gained only the two generated files `STATUS.md` and `PROGRESS.md`, which a merge of `main` brought in; `README.md` and `Suggested.lean` are unchanged, so no statement, citation or Lean declaration changed. There are no findings and no small corrections, and one carried format note; nothing requires a separate human decision.

## N01 — The scope paragraph leaves the chart index implicit.

In `TauCetiRoadmap/LinesOnSurfacesInThreeSpace/README.md`, in the first paragraph of Scope and ownership (line 786), `Nᵢ Δᵢ` uses an index that paragraph does not introduce. Adding "in a chart `i`" after "at a general point" would define it.

## Previous findings

The previous report had no P1 or P2 findings and no small corrections.

- N01 — not repaired: README line 786 still reads "lines through every point of `Z(P)` where `Nᵢ Δᵢ` does not vanish" with no chart index introduced; retained as the format note above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §1.3 Bézout bound for lines, cited by the added status text | `P = x₃`, `Q = x₁x₂ − x₃` | Common zeros: `x₃ = 0`, `x₁x₂ = 0`; common lines: the two axes, `2`; `deg P · deg Q = 1·2 = 2`. | `2 ≤ 2`, bound attained. | None. |
| §1.3, control for the coprimality hypothesis | `P = Q = x₃` | Common factor `x₃`; every line of the plane is common: infinitely many against `1·1 = 1`. | Hypothesis needed, as the README states it. | None. |
| §1.2 lines of a plane, named by the status text as remaining | `P = x₁x₂`, plane `x₃ = 0` | Plane not in `Z(P)`; lines of the plane in `Z(P)`: `x₁ = 0` and `x₂ = 0`, `2`; `deg P = 2`. | `2 ≤ 2`. | None. |

Rows for untouched statements stand as in the previous review, of `e36dd50`.

- Change since `e36dd50` in the folder: 51 added lines, all in `STATUS.md` (37) and `PROGRESS.md` (14), both generated and identical to `main`'s; `README.md` and `Suggested.lean` have no changed line. The pull request's own change to the folder remains the 13 README lines read before (needs of §§2.2 and 4.3, a Check's pointer in §3.1, two scope sentences).
- Changes outside the folder against the base: only the fifteen other named roadmap folders and the fingerprint record; the tooling files listed since `e36dd50` come from the merge of `main` and are not in the pull request's diff.
- Library at the pin: the declarations the status text names (`card_lines_subset_inter_le`, `dvd_of_lines_subset`, `taylorForm`, `line_subset_zeroLocus_iff`) are not in the pinned Tau Ceti (`TauCeti/RingTheory/MvPolynomial/` has no `BezoutLines` module; `ZeroLocus.lean` and `HasseDeriv/Taylor.lean` do not declare them), so no item of Layer 1 owes an `*In Tau Ceti:*` line at this pin and `Suggested.lean` restates nothing the pin proves.
- Automatic checks at this head: all passed, none set aside. Repeated here: `depcheck: 142 roadmaps, 697 edges, 0 problem(s)`; `sections: 0 finding(s) against a13636c29e86 (CYCLE, UNRESOLVED and HELD block)`; direct elaboration of `Suggested.lean` gives 11 `sorry` warnings and nothing else.
- Fingerprints: §§2.2, 3.1 and 4.3 are recorded and read as editorial; each change adds a prerequisite citation or renames a Check's internal pointer, and no hypothesis or conclusion changes. All five layers and all Lean declarations remain; `core = true` is present.
- Pull request text: unchanged and still true of this head for this folder (row "0 blocking, 5 small"; "in 22 files" matches the 22 roadmap files changed; the DistinctDistances paragraph matches the scope sentence at README lines 813–815). No section, declaration or supplier is added or removed here.
- Supplier citations: no changed section cites another roadmap, so no citation table is owed.
- Filed text: none found.

Overlap check: read DistinctDistances, PolynomialPartitioningAndIncidences and PolynomialMethodInCombinatorics in the previous rounds; nothing in this change bears on ownership. The plane-line count is owned here (§1.2), with its real planar case in PolynomialPartitioningAndIncidences §2.4; DistinctDistances consumes §§1.1–1.3, 2.1, 5.2 and 5.3. The one other open pull request that touches this roadmap's neighbours merges cleanly with this one, and no cited id is dropped.

## Not verifiable

- External source locators were not reopened: the change since `e36dd50` touches no statement or citation. Source checks stand as in the earlier full review; Elekes–Kaplan–Sharir Proposition 8 remains checked only through the cited Guth–Katz statement, as recorded there.

Source independence: changed passages only. The 51 added lines are generated status and progress text with no source locator; 0 source passages require comparison, and no source expression or reused material is added. Largest share remains Guth's 18.S997 lectures, 12 of 23 locators (the earlier review's count); the arrangement is unchanged and was not compared again.

Research link: Layers 1, 2 and 5 are the line-counting inputs (Bézout bound for lines, flat points, special lines) of the proof of the Erdős distinct distances bound by Guth and Katz (2015), consumed by DistinctDistances. Layers 3–4 are the flecnode and regulus-detection route of Guth's 2012 lectures, Katz (2014) and Kollár (2014). Rests on the README's Summary and References and on Guth–Katz §4.

Scope: mainstream mathematics — the headline targets are those of Guth–Katz, Annals of Mathematics 181 (2015), 155–190 (Lemmas 3.1, 4.12, 4.14, 4.21; venue verified on the Annals' own site), with Guth's MIT OpenCourseWare lectures for the routes. The change adds no section, target or source. No cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- none
