# Review of MatroidIntersectionCohomology (pull request #5479 at 86f2ba9)

**Verdict:** accepted

**Summary.** Accepted: this folder is ready for a human's final approval. The folder is unchanged since the previous review, so this round read the pull request's title and description, as they stand now, against the head: both small corrections of the previous report are repaired (the description now says plainly that the BV20 journal text was not compared, and credits "the cited public papers"), and no sentence of the description is contradicted by the head. There are no findings, no small corrections and no format notes; three points are left for the human reviewers.

## Previous findings

- C01 — repaired: the description now reads "The BV20 journal text and its numbering were not compared for this revision; no independent journal-version verification of the locator §2.2 is claimed."
- C02 — repaired: the description now reads "with the cited public papers and Codex source review", as the README's authorship paragraph (lines 11–13) and its four-paper source list do.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §1.1 presentation of `C(M)`: `yClass_sq_zero`, `piece_eq_bot_above_rank`, `augmented_poincare_duality` | Boolean matroid on {1,2}, d=2; a=x_∅, b=x_{1}, c=x_{2} | `y_1=a+c`, `y_1²=y_1·a+y_1·c=0`; a²=b²=c²=−ab, ac=ab, bc=0; a²b=0 so degree 3 is 0; dims 1,3,1; Gram matrix det 1 | square zero, zero above rank, perfect pairing in degree 1 | none |
| `klZ_coeff_mono` with `IsKL` (§3.2) | Boolean matroid on {1,2}, `P=1` on all minors, k=0 | flats ∅,{1},{2},E: `klZ = 1+2X+X²`; `2·0<2`, coefficients 1 ≤ 2 | holds | none |

The folder changed by no line; the rows for all other statements stand as in the previous review, of `86f2ba9`.

No section changed, so no changed section cites another roadmap and the citation table has no row. The section headings cited were resolved again: MatroidHodgeTheory §§1.3, 2.2, 3.1, 3.2, MatroidZetaFunctions §2.2 and TuttePolynomialAndArrangements §2.1 on main, and MatroidKazhdanLusztigPolynomials §§0.1 and 1.2 at the head of its open pull request.

Overlap check: read MatroidKazhdanLusztigPolynomials (open), MatroidHodgeTheory, MatroidZetaFunctions, TuttePolynomialAndArrangements; nothing shared (`P_M`, its recursion and the flat lattice: MatroidKazhdanLusztigPolynomials; `C(M)`, `IH(M)`, `Z_M` and positivity: this roadmap). No other open pull request changes this folder, and none drops an id it cites.

Source independence: changed passages only; 0 passages compared with 0 sources (the folder changed by no line); largest share BHMPW as in the previous reviews; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layers 2–3 are the Kähler package for the intersection cohomology module and the nonnegativity of matroid Kazhdan–Lusztig coefficients of Braden–Huh–Matherne–Proudfoot–Wang (2020), conjectured by Elias–Proudfoot–Wakefield; Layer 1 is their semi-small decomposition paper. Rests on BHMPW §§1.1–1.2 as read and the README's source list.

- Source locators checked against the text: 0 this round (no line changed; the seven seeded sections are as the earlier reviews read them).
- Library declarations opened: 0 new (no line changed); the `Fintype` binder that five definitions do not carry is not mentioned by their types, so nothing is lost.
- Cross-roadmap citations resolved: 8 section headings in 4 roadmaps, as listed above.
- Dependency check: `depcheck: 32 roadmaps, 121 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing is changed outside the folder.
- Elaboration: `Suggested.lean` elaborates with `sorry` the only warnings, on the five theorems (lines 74, 79, 86, 111, 122); no `set_option`, no sorried definition.
- Automatic checks: the text scanners report only the four brace places set aside below, and a note on the bare `import Mathlib`.
- Title and description against the head: "Add …", "a new roadmap, with README.md, Suggested.lean and metadata.toml", the three layers as described, five unproved theorems, the last commit's two spaces in the *Needs:* lines of §1.2 and §1.3 (read in the commit's diff: two README lines, no other file), the arXiv v2 and journal citations as in `## Public sources`, and the open supplier in the dependency block all agree with the head.

## Not verifiable

- BV20 in its published form (Electronic Journal of Combinatorics 27(1), P1.17): read as arXiv:1909.09888v3 in the earlier rounds; the journal's numbering was not compared (the description now says the same).
- EPW at arXiv v2 as cited: the copy read is v3; no layer statement rests on a locator into it.
- The hosted build the description links to, and the author's own checks it reports as passed: not opened; the local elaboration of this head is the evidence used.

Automatic checks set aside as false positives: four places flagged as TeX subscripts are `x_{i}`, where the braces are the singleton flat `{i}` and not TeX grouping.

## Source issues

- none

## For the human reviewers

- Licence/scope: the README's "Authorship and sources" paragraph (lines 11–13) and the description credit AI tools for drafting and source review.
- Scope: BHM20 and BHMPW are cited as arXiv v2 preprints only (README lines 321–324); arXiv v5 of BHMPW renumbers (v2's Theorem 3.17 is Theorem 3.21 there), and a published version was not compared.
- Dependency: MatroidKazhdanLusztigPolynomials §§0.1 and 1.2, which supply the flat lattice and `P_M`, are in open pull request #5478 by the same author, not in the merge order; this roadmap cannot merge before it.
