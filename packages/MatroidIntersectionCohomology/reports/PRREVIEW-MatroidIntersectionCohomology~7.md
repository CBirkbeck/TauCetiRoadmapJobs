# Review of MatroidIntersectionCohomology (pull request #5479 at 86f2ba9)

**Verdict:** accepted

**Summary.** Accepted: this folder is ready for a human's final approval. The folder is unchanged since the previous review, so this round read the pull request's title and description against the head; the mathematics, the suppliers and the Lean file stand as accepted. There are no findings, one small correction (the description speaks of the last commit's two spaces as if they were the whole change, while the pull request adds the roadmap) and no format notes; three points are left for the human reviewers.

## C01 — The description says the README changes by two spaces only, but the pull request adds the whole roadmap

A reader of the description alone would take this for a two-character formatting change to a roadmap already on main. The sentence "README changes only those two spaces; Suggested.lean and metadata.toml are unchanged" is true of the last commit and false of the pull request: against main the folder is new (`README.md` 328 lines, `Suggested.lean` 129 lines with 18 declarations, `metadata.toml` 1 line), as the title's "Add" says. The same holds for "Adds spaces after commas in two Needs locators in §1.2 and §1.3" in the first paragraph and "Suggested.lean is unchanged" in the validation paragraph.

A text that would be right: "Adds the roadmap MatroidIntersectionCohomology: a README of three layers (augmented Chow ring and its minor and Gysin maps; the intersection cohomology modules and their joint Hodge package; the identification with the Kazhdan–Lusztig and Z-polynomials and nonnegativity) and a Suggested.lean with thirteen definitions and five unproved theorems. The latest commit only adds spaces after commas in two *Needs:* locators of §1.2 and §1.3."

## Previous findings

- The previous report (of this same head) had no finding, no small correction and no format note; the format note of the round before it (spaces after commas in the *Needs:* locators of §1.2 and §1.3) stays repaired: "MatroidHodgeTheory §§1.3 (specialized ordinary pullback), 3.1 (degree)".

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §3.2, `Z_M(t)=Σ_k dim IH^k t^k` with `Z_M=Σ_F t^rkF P_(M/F)` (§3.1) and IH of §2.1 | `U_(2,3)`, d=2 | Flats: ∅, three points, E, all `P=1`: `Z=1+3t+t²`. `C^1` has dim 4 (x_∅,x_1,x_2,x_3); IH drops `x_∅·Jord`, Jord=Q: dims 1,3,1 | both sides `1+3t+t²`; palindromic under `rev_2` | none |
| `klZ_coeff_mono` (hypothesis `2k < d`) | `U_(1,1)` k=0; `U_(2,3)` k=0; rank 3 Boolean k=1 | `1≤1` (`Z=1+t`); `1≤3`; `Z=(1+t)³`: coefficients `3≤3` | holds; k range excludes the descending half | none |
| `kl_coeff_nonneg` on a family satisfying `IsKL` | rank 0; `U_(2,3)` | rank 0 forces `P=1`; rank 2: `2·natDegree<2` forces degree 0, recursion gives `P=1`; coefficients 1,0,0,… | nonnegative in every degree, junk degrees give 0 | none |

The folder changed by no line; the rows for all other statements stand as in the previous review, of `86f2ba9`.

No section changed, so no changed section cites another roadmap. The citations were resolved again all the same: MatroidHodgeTheory §§1.3, 2.2, 3.1, 3.2, MatroidZetaFunctions §2.2 and TuttePolynomialAndArrangements §2.1 are headings on main (a682527); MatroidKazhdanLusztigPolynomials §§0.1 and 1.2 are headings at the head of its open pull request (a9e0efa).

Overlap check: read MatroidKazhdanLusztigPolynomials (open), MatroidHodgeTheory, MatroidZetaFunctions, TuttePolynomialAndArrangements; nothing shared (`P_M`, its recursion and the flat lattice: MatroidKazhdanLusztigPolynomials; `C(M)`, `IH(M)`, `Z_M` and positivity: this roadmap). No other open pull request changes this folder, and none drops an id it cites.

Source independence: changed passages only; 0 passages compared with 0 sources (the folder changed by no line); largest share BHMPW as in the previous reviews; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layers 2–3 are the Kähler package for the intersection cohomology module and the nonnegativity of matroid Kazhdan–Lusztig coefficients of Braden–Huh–Matherne–Proudfoot–Wang (2020), conjectured by Elias–Proudfoot–Wakefield; Layer 1 is their semi-small decomposition paper. Rests on BHMPW §§1.1–1.2 as read and the README's source list.

- Source locators checked against the text: 0 this round (no line changed; the *Sources:* lines of the seven seeded sections are as the earlier reviews read them).
- Library declarations opened: 0 new (no line changed).
- Cross-roadmap citations resolved: 9 section headings in 4 roadmaps, as listed above.
- Dependency check: `depcheck: 25 roadmaps, 100 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing is changed outside the folder.
- Elaboration: `Suggested.lean` elaborates with `sorry` the only warnings, on the five theorems (lines 74, 79, 86, 111, 122).
- Automatic checks: the text scanners report only the four brace places set aside below, and a note on the bare `import Mathlib`; the targeted build passes.
- Title and description against the head: the title ("Add …"), the count of five unproved theorems, the open supplier named in the dependency block and the v2 source versions agree with the head; the one disagreement is C01.

## Not verifiable

- BV20 in its published form (Electronic Journal of Combinatorics 27(1), P1.17): read as arXiv:1909.09888v3 in the earlier rounds; the journal's numbering was not compared.
- EPW at arXiv v2 as cited: the copy read is v3; no layer statement rests on a locator into it.
- The hosted build the description links to: not opened; the local elaboration of this head is the evidence used.

Automatic checks set aside as false positives: four places flagged as TeX subscripts are `x_{i}`, where the braces are the singleton flat `{i}` and not TeX grouping.

## Source issues

- none

## For the human reviewers

- Licence/scope: the README's "Authorship and sources" paragraph (lines 11–13) and the description credit two AI tools for drafting and source review.
- Scope: BHM20 and BHMPW are cited as arXiv v2 preprints only (README lines 320–323); arXiv v5 of BHMPW renumbers (v2's Theorem 3.17 is Theorem 3.21 there), and a published version was not compared.
- Dependency: MatroidKazhdanLusztigPolynomials §§0.1 and 1.2, which supply the flat lattice and `P_M`, are in open pull request #5478 by the same author, not in the merge order; this roadmap cannot merge before it.
