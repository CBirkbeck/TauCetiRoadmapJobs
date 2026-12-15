# Review of MatroidIntersectionCohomology (pull request #5479 at 86f2ba9)

**Verdict:** accepted

**Summary.** Accepted: this folder is ready for a human's final approval. The folder is unchanged since the previous review, so this round read the pull request's title and description, as they stand now, against the head; the mathematics, the suppliers and the Lean file stand as accepted, and the description no longer speaks of a v3 source. There are no findings, two small corrections to the description (one sentence on the BV20 journal text that does not say what was or was not compared, and "textbooks" where the roadmap cites four papers) and no format notes; three points are left for the human reviewers.

## C01 — The description's sentence on the BV20 journal text does not say whether the comparison was made

A reader cannot tell from "An independent comparison of the BV20 journal text and its numbering remains unqualified here" whether the journal's §2.2 was read. The README's source list (`## Public sources`, lines 321–328) cites BV20 by its journal reference alone (Electronic Journal of Combinatorics 27(1), P1.17, §2.2), with no remark on versions, so the description is the only place that speaks of it.

A text that would be right, if the arXiv version is what was read: "The BV20 locator §2.2 was read in the arXiv version; the journal text and its numbering were not compared."

## C02 — The description credits "public textbooks/papers"; the roadmap cites four research papers and no textbook

The sentence is "continuing the original sol 6.1-assisted roadmap work with the cited public textbooks/papers and Codex source review." The README's own authorship paragraph (lines 11–13) says "the cited public papers", and its source list has BHM20, BHMPW, BV20 and EPW only. "with the cited public papers" would agree with the head.

## Previous findings

- C01 (the previous report's only remark; it had no finding) — repaired: the description now reads "BHM20, BHMPW and EPW are cited at their arXiv v2; BV20 is cited by its journal reference"; no v3 is named. The sentence that follows it is this report's C01.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §1.1 presentation of `C(M)`, `yClass_sq_zero`, `piece_eq_bot_above_rank`, `augmented_poincare_duality` | `U_(1,2)` (two parallel elements), d=1 | Proper flats: ∅. `y_1=y_2=x_∅`, `y_i·x_∅=0`: `C=Q[y]/(y²)`, dims 1,1; `piece 2=0`; pairing `1·y↦1` | `y_i²=0`, zero above rank, perfect pairing | none |
| `IsKL` recursion with `charPoly` (§3.2 via the supplier's §1.2) | `U_(1,2)`, `P=1` | `charPoly M = X−1−1+1 = X−1`; right side `1·P(M) + (X−1)·1 = X`; left side `reflect 1 (1) = X` | recursion holds with `P=1`, degree bound `0<1` | none |
| `klZ_coeff_mono` (`2k<d`), `kl_coeff_nonneg` | `U_(1,2)`, k=0 | `klZ = 1 + X` (flats ∅, E; both contractions have `P=1`): `1≤1`; coefficients of P: 1, 0, … ≥ 0 | holds | none |

The folder changed by no line; the rows for all other statements stand as in the previous review, of `86f2ba9`.

No section changed, so no changed section cites another roadmap and the citation table has no row. The section headings cited were resolved again: MatroidHodgeTheory §§1.3, 2.2, 3.1, 3.2, MatroidZetaFunctions §2.2 and TuttePolynomialAndArrangements §2.1 on main, and MatroidKazhdanLusztigPolynomials §§0.1 and 1.2 at the head of its open pull request.

Overlap check: read MatroidKazhdanLusztigPolynomials (open), MatroidHodgeTheory, MatroidZetaFunctions, TuttePolynomialAndArrangements; nothing shared (`P_M`, its recursion and the flat lattice: MatroidKazhdanLusztigPolynomials; `C(M)`, `IH(M)`, `Z_M` and positivity: this roadmap). No other open pull request changes this folder, and none drops an id it cites.

Source independence: changed passages only; 0 passages compared with 0 sources (the folder changed by no line); largest share BHMPW as in the previous reviews; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layers 2–3 are the Kähler package for the intersection cohomology module and the nonnegativity of matroid Kazhdan–Lusztig coefficients of Braden–Huh–Matherne–Proudfoot–Wang (2020), conjectured by Elias–Proudfoot–Wakefield; Layer 1 is their semi-small decomposition paper. Rests on BHMPW §§1.1–1.2 as read and the README's source list.

- Source locators checked against the text: 0 this round (no line changed; the seven seeded sections are as the earlier reviews read them).
- Library declarations opened: 0 new (no line changed); the 18 elaborated signatures were read again, and the `Fintype` binder that five definitions do not carry is not mentioned by their types, so nothing is lost.
- Cross-roadmap citations resolved: 8 section headings in 4 roadmaps, as listed above.
- Dependency check: `depcheck: 31 roadmaps, 120 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing is changed outside the folder.
- Elaboration: `Suggested.lean` elaborates with `sorry` the only warnings, on the five theorems (lines 74, 79, 86, 111, 122); no `set_option`, no sorried definition.
- Automatic checks: the text scanners report only the four brace places set aside below, and a note on the bare `import Mathlib`; the targeted build passes.
- Title and description against the head: "Add …", "a new roadmap, with README.md, Suggested.lean and metadata.toml", the three layers as described, five unproved theorems, the last commit's two spaces in the *Needs:* lines of §1.2 and §1.3 (read in the commit's diff), the arXiv v2 and journal citations, and the open supplier in the dependency block all agree with the head; the disagreements are C01 and C02.

## Not verifiable

- BV20 in its published form (Electronic Journal of Combinatorics 27(1), P1.17): read as arXiv:1909.09888v3 in the earlier rounds; the journal's numbering was not compared.
- EPW at arXiv v2 as cited: the copy read is v3; no layer statement rests on a locator into it.
- The hosted build the description links to, and the author's own checks it reports as passed: not opened; the local elaboration of this head is the evidence used.

Automatic checks set aside as false positives: four places flagged as TeX subscripts are `x_{i}`, where the braces are the singleton flat `{i}` and not TeX grouping.

## Source issues

- none

## For the human reviewers

- Licence/scope: the README's "Authorship and sources" paragraph (lines 11–13) and the description credit AI tools for drafting and source review.
- Scope: BHM20 and BHMPW are cited as arXiv v2 preprints only (README lines 321–324); arXiv v5 of BHMPW renumbers (v2's Theorem 3.17 is Theorem 3.21 there), and a published version was not compared.
- Dependency: MatroidKazhdanLusztigPolynomials §§0.1 and 1.2, which supply the flat lattice and `P_M`, are in open pull request #5478 by the same author, not in the merge order; this roadmap cannot merge before it.
