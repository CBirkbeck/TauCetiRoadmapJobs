# Review of ArithmeticKTheory (pull request #3027 at 7a67de5)

**Verdict:** accepted

**Summary.** An incremental re-review of the 27 lines changed since `382c87f`: accepted, with no finding. The change touches only the two generated files `STATUS.md` and `PROGRESS.md`, which arrived by a merge of `main` and are `main`'s files byte for byte; `README.md` and `Suggested.lean` are unchanged, and what the new status text says about §1.3 and §6.15 agrees with those sections. Two format notes are carried over, neither blocking; nothing is left for a human to decide.

## N01 — The *Needs:* line of 9.1 names no carrier for the complex or its homology

Carried over, not repaired. The statement of 9.1 is about `H_k(C_•)`, but its *Needs:* line lists only determinants, linear independence, torsion, the index–determinant theorem and Hadamard's inequality. Naming the carrier (Mathlib `ChainComplex` with `HomologicalComplex.homology` in `ModuleCat ℤ`, or the kernel of one ℤ-linear map modulo the range of another) would tell an implementer which form the statement takes.

## N02 — §7.5 and Layer 7's Dependencies still write "G3 item 9" beside "G3.9"

Carried over, not repaired. The *Needs:* line of §7.5 cites GeneralizedCohomology G3.9, while the assembly paragraph of the odd-primary fourth stem in §7.5 and the Dependencies of Layer 7 say "G3 item 9" for the same section. Both point at one section; one form throughout would be easier to search. These lines are as on `main`.

## Previous findings

The previous review had no finding (no R-numbered remark). Its two other remarks:

- N01 — not repaired: written again above.
- N02 — not repaired: written again above.

## Verified sound

| Statement | Instance | Values computed (left side / right side) | Result |
| --- | --- | --- | --- |
| §6.15, the slot for (j, ε): (0, j) if ε=(−1)^j, else (2, j+1); total degree 2·twist−degree = 2j, (−1)^twist = ε (cited by the new paragraph of `PROGRESS.md` and the new bullet of `STATUS.md`) | j=0, ε=± | + gives (0,0): 2·0−0=0, (−1)⁰=+ / − gives (2,1): 2·1−2=0, (−1)¹=− | holds; matches the first Check |
| same | j=−1, ε=± | + gives (2,0): 0−2=−2, sign + / − gives (0,−1): −2−0=−2, sign − | holds over ℤ; matches the second Check |
| same, uniqueness as the status text states it | degree c∈{0,2}, total 2j | c=0 forces twist j, c=2 forces twist j+1 / signs (−1)^j and −(−1)^j differ | exactly one slot has sign ε |
| same, sign switch and even shift | j=1; j→j+2 | + gives (2,2), − gives (0,1) / parity of j+2 equals that of j, twist rises by 2 | holds; "positive" is not always degree 0 |
| §1.3, `tr₀(n,c′)=(dn, Norm(c′)·c_B^n)` (the form the changed frontier bullet of `STATUS.md` quotes) | (1,1); res then tr on (n,c); d=1, c_B=1 | (d, c_B) / (dn, c^d·c_B^n) = (n,c)·(d,c_B) in K₀ / (n,c) | agrees with "multiplication by [B]", not by d |

The rows of the previous reviews for untouched statements stand as in the previous review, of `382c87f`.

No changed passage carries a *Needs:* line or cites another roadmap as a supplier, so there is no new row for the table of supplier citations; those of the previous review stand.

- The change: `STATUS.md` (10 lines replaced) and `PROGRESS.md` (7 lines added), both identical to the files on `main`; `README.md` and `Suggested.lean` are identical to those the previous review read. Against `main` the folder's change is still Layer 9 alone (64 insertions, 3 deletions in `README.md`); Layers 1–8 of the merge base are kept.
- Source locators checked against the text: none new; the changed files carry no source locator, and none of the fifteen seeded targets lies in a changed passage.
- Library declarations opened at the pins: none new. The declarations the new status text links (the Adams-sign slot and its laws) are not in the pinned Tau Ceti, which is older than the commit the status file describes; the README makes no claim about them.
- Cross-roadmap citations resolved: none new; no cited id is dropped by an open pull request, and no id of this roadmap is dropped.
- Dependency check: `depcheck: 29 roadmaps, 138 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/ArithmeticKTheory/Suggested.lean` (unchanged): `declaration uses sorry` at lines 67, 73, 98, 115, nothing else.
- The pull request's text: for this folder the description says "ArithmeticKTheory gains Layer 9, Gabber's bound for the torsion in the homology of a based complex of free abelian groups (Soulé 1999, Proposition 3), with Hadamard's inequality from Tau Ceti"; that is still the folder's whole change against `main`. Outside the folder the pull request changes only roadmap folders named as its own; two open pull requests that also change this roadmap merge cleanly with this head.
- Overlap check: read ArithmeticKTheoryPartII, KTheoryFiniteLocalFields, CyclotomicClassGroupsAndStickelberger (the list of closest roadmaps by results is empty); nothing shared with the change.
- Source independence: changed passages only; 2 passages compared (the new paragraph of `PROGRESS.md` on §6.15 and the changed coverage paragraph of `STATUS.md`, which cite no source) with 0 sources, none shared; largest share the K-book, 81 of about 300 lines carrying a page locator, as in the previous review; the arrangement was not compared again, since the change adds, removes and reorders no layer.
- Research link: §9.1 is the lemma Soulé (1999) combines with Voronoi's complex of perfect forms to bound the torsion of `H_k(SL_N(ℤ))` and of `K_m(ℤ)`, toward the Vandiver conjecture on which Layer 7's conditional tables depend; rests on `soule-perfect-forms` §§2.2–2.3 and the README overview.

## Not verifiable

- The published version of Soulé's paper in the Journal für die reine und angewandte Mathematik was not read; the README cites the arXiv version 1 by its own numbering.
- The Tau Ceti declarations that the new status text links are later than the pinned Tau Ceti and were not opened; their stated laws were checked by computation against §6.15 instead.

## Source issues

- **Misprint** in soule-perfect-forms at §2.2, the display before (15), p. 6: the source says the boundary of `c` is a sum over `c′` with coefficients indexed by σ, σ′; it should be the boundary of σ as a sum over σ′ in the basis of degree k; affects nothing.

## For the human reviewers

- none
