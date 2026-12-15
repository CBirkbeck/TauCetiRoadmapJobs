# Review of MatroidIntersectionCohomology (pull request #5479 at 86f2ba9)

**Verdict:** accepted

**Summary.** Accepted: this folder is ready for a human's final approval. The folder is unchanged since the previous review, so this round read the pull request's title and description, as they stand now, against the head; the mathematics, the suppliers and the Lean file stand as accepted, and the description now says that the pull request adds the roadmap. There are no findings, one small correction (the description speaks of a "v2/v3" source qualification that the README does not carry) and no format notes; three points are left for the human reviewers.

## C01 — The description's "v2/v3 exact-source qualification" names a version the README does not cite

A reader who goes from the description to the source list looks for a v3 and for a remark on journal versions and finds neither. The sentence is "Original v2/v3 exact-source qualification is retained; uncompared journal versions are not treated as checked." At this head the source list (`## Public sources`, README lines 321–328) cites BHM20, BHMPW and EPW at arXiv v2 and BV20 by its journal reference (Electronic Journal of Combinatorics 27(1), P1.17, §2.2); no v3 appears anywhere in the folder, and the one journal citation carries no qualification.

A text that would be right: "BHM20, BHMPW and EPW are cited at their arXiv v2; BV20 is cited by its journal reference, whose §2.2 was read in the arXiv version." If the arXiv version of BV20 is what was read, the README's entry could name it too (offered, not required).

## Previous findings

- C01 (the previous report's only remark; it had no finding) — repaired: the description now opens "Adds MatroidIntersectionCohomology as a new roadmap, with README.md, Suggested.lean and metadata.toml", and attributes the two spaces to "The latest source revision".

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §1.1 presentation of `C(M)`, `yClass_sq_zero`, `piece_eq_bot_above_rank`, `augmented_poincare_duality` | `U_(1,1)`, d=1 | Proper flats: ∅. Relations `y=x_∅`, `y·x_∅=0`: `C=Q[y]/(y²)`, dims 1,1; `C^2=0`; pairing `C^0×C^1→Q` is `1·y↦1` | `y²=0`, zero above rank, perfect pairing | none |
| §1.1 and §3.2, `Z_M=Σ_k dim IH^k t^k` | Boolean rank 2 | `C^1`: x_∅,x_1,x_2 (dim 3); `C^2`: `x_∅x_1=x_∅x_2=−x_∅²=y_1y_2`, dim 1; `y_1²=y_1(x_∅+x_2)=0`. `Z=(1+t)²`: IH dims 1,2,1 ≤ 1,3,1 | consistent: IH a proper summand of C in degree 1 | none |
| `klZ_coeff_mono` (`2k<d`) | Boolean rank 2, k=0; `U_(1,1)`, k=0 | `1≤2`; `1≤1` | holds | none |

The folder changed by no line; the rows for all other statements stand as in the previous review, of `86f2ba9`.

No section changed, so no changed section cites another roadmap and the citation table has no row. The citations were resolved again against main as it is now (10303a9): MatroidHodgeTheory §1.3 (its second half constructs the specialized Chow ring of a star and its pullback), §2.2, §3.1 (the degree map, an isomorphism normalised to 1 on maximal-flag monomials), §3.2; MatroidZetaFunctions §2.2 (the Chow presentation and its perfect pairing, for loopless M); TuttePolynomialAndArrangements §2.1; and MatroidKazhdanLusztigPolynomials §§0.1 and 1.2 at the head of its open pull request (a9e0efa).

Overlap check: read MatroidKazhdanLusztigPolynomials (open), MatroidHodgeTheory, MatroidZetaFunctions, TuttePolynomialAndArrangements; nothing shared (`P_M`, its recursion and the flat lattice: MatroidKazhdanLusztigPolynomials; `C(M)`, `IH(M)`, `Z_M` and positivity: this roadmap). No other open pull request changes this folder, and none drops an id it cites.

Source independence: changed passages only; 0 passages compared with 0 sources (the folder changed by no line); largest share BHMPW as in the previous reviews; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layers 2–3 are the Kähler package for the intersection cohomology module and the nonnegativity of matroid Kazhdan–Lusztig coefficients of Braden–Huh–Matherne–Proudfoot–Wang (2020), conjectured by Elias–Proudfoot–Wakefield; Layer 1 is their semi-small decomposition paper. Rests on BHMPW §§1.1–1.2 as read and the README's source list.

- Source locators checked against the text: 0 this round (no line changed; the seven seeded sections are as the earlier reviews read them).
- Library declarations opened: 0 new (no line changed).
- Cross-roadmap citations resolved: 9 section headings in 4 roadmaps, as listed above; for MatroidHodgeTheory §§1.3, 3.1 and MatroidZetaFunctions §2.2 the section text was read for what is used.
- Dependency check: `depcheck: 30 roadmaps, 119 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing is changed outside the folder.
- Elaboration: `Suggested.lean` elaborates with `sorry` the only warnings, on the five theorems (lines 74, 79, 86, 111, 122).
- Automatic checks: the text scanners report only the four brace places set aside below, and a note on the bare `import Mathlib`; the targeted build passes.
- Title and description against the head: "Add …", "a new roadmap, with README.md, Suggested.lean and metadata.toml", the three layers as described, five unproved theorems, the last commit's two spaces in the *Needs:* lines of §1.2 and §1.3 (checked in the commit's diff), and the open supplier in the dependency block all agree with the head; the one disagreement is C01.

## Not verifiable

- BV20 in its published form (Electronic Journal of Combinatorics 27(1), P1.17): read as arXiv:1909.09888v3 in the earlier rounds; the journal's numbering was not compared.
- EPW at arXiv v2 as cited: the copy read is v3; no layer statement rests on a locator into it.
- The hosted build the description links to, and the author's own checks it reports as passed: not opened; the local elaboration of this head is the evidence used.

Automatic checks set aside as false positives: four places flagged as TeX subscripts are `x_{i}`, where the braces are the singleton flat `{i}` and not TeX grouping.

## Source issues

- none

## For the human reviewers

- Licence/scope: the README's "Authorship and sources" paragraph (lines 11–13) and the description credit two AI tools for drafting and source review.
- Scope: BHM20 and BHMPW are cited as arXiv v2 preprints only (README lines 321–324); arXiv v5 of BHMPW renumbers (v2's Theorem 3.17 is Theorem 3.21 there), and a published version was not compared.
- Dependency: MatroidKazhdanLusztigPolynomials §§0.1 and 1.2, which supply the flat lattice and `P_M`, are in open pull request #5478 by the same author, not in the merge order; this roadmap cannot merge before it.
