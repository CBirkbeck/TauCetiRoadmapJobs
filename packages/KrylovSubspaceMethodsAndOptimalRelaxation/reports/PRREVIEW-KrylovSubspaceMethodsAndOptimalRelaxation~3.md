# Review of KrylovSubspaceMethodsAndOptimalRelaxation (pull request #3320 at 8dc7208)

**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the previous review, which had no remark, and this round read the pull request's title and description against the head. The description agrees with the head except in one sentence pair: the sections it names as consuming the two open suppliers are not the ones that do. There are no findings, one small correction and one format note, neither blocking. For the humans, the three points of the previous review stand: most of the cited books could not be read legally, among them the one cited most, and the author's own earlier formalization is named as a source.

## C01 — The description names the wrong consuming sections for the two open suppliers

A reader who uses the description to see where MatrixFactorizationsAndSparseElimination and DenseEigenvalueAlgorithms enter is sent to §1.5, which uses neither, and is not told of §§4.1 and 5.4. The description says of the first "consumed in §§1.5 and 2.1" and of the second "consumed in §§1.4 and 2.2". At the head, §1.5 needs only §1.1, KrylovMethodsAndOrthogonalPolynomials §§2.1 and 5.1 and Mathlib (its `*Needs:*` line, README line 253), and its Lean statement uses `Matrix.IsHermitian.eigenvalues`, not `IsEigenvalueEnumeration`. That predicate occurs in one statement, `exists_isGMRESIterate_residual_eq` of §5.4 (`Suggested.lean` line 536); `householder` is used in §2.1 (line 344); Layer 1 of that supplier is on the `*Needs:*` line of §4.1 (README line 398). For DenseEigenvalueAlgorithms, §2.1 also consumes §5.1: `IsTridiagonal` is in `IsUpperBidiagonal.spec` (line 358) and on the `*Needs:*` line of §2.1 (README line 288).

The text that would be right: "consumed in §§2.1, 4.1 and 5.4" for MatrixFactorizationsAndSparseElimination and "consumed in §§1.4, 2.1 and 2.2" for DenseEigenvalueAlgorithms.

## N01 — The `*Needs:*` line of §5.4 does not list the supplier of its spectrum predicate

The headline of §5.4 is stated with `IsEigenvalueEnumeration`, copied from MatrixFactorizationsAndSparseElimination §1.2, but its `*Needs:*` line (README line 545) lists only IterativeMethodsForLinearSystems §5.1 and Mathlib. Adding "MatrixFactorizationsAndSparseElimination §1.2" there would make the line agree with the statement.

## Previous findings

- none: the previous report, of this same head, raised no finding, no small correction and no format note; the six points it recorded as repaired are untouched, the folder having changed by 0 lines.

## Verified sound

| Statement | Instances tried | Values on each side | Result |
|---|---|---|---|
| 5.4 `exists_isGMRESIterate_residual_eq` (cited by the description through `IsEigenvalueEnumeration`; touched by C01, N01) | `n = 2`, `f = (1, 1/2)`, double eigenvalue 5, the README's route with `w = (e₀, e₁)` | `b = (√3/2, 1/2)`, `A = [[−11.651, 22.179], [−12.5, 21.651]]`: trace 10.000, det 25.0; residuals `‖b‖ = 1`, `0.5`, then 0 | true; enumeration `(5, 5)` equals the charpoly roots |
| Description: "28 `sorry` … plus five proved Checks" | count in `Suggested.lean` | 33 theorems, 28 bodies `sorry`, 5 proved (the five names listed); elaboration gives 28 `sorry` warnings; README has 28 distinct Lean-named headlines | agrees |
| Description: definitions "copied verbatim" (17) | each definition against its owner's `Suggested.lean`: main for IterativeMethodsForLinearSystems (8) and KrylovMethodsAndOrthogonalPolynomials (5); open heads for the other 4 | 17 of 17 bodies and binders identical | agrees |
| Description: supplier sections | headings of the five suppliers, on main or at their open heads | IM §§2.1, 2.3, 3.4, 4.1, 4.2, 4.5, 5.1, 5.2; KMOP §§2.1, 3.2, 5.1; RSMM §§1.1, 1.3, 2.1, 2.3; MF Layer 1, §§1.2, 5.1; DEA §§5.1, 5.2, 6.1–6.3: all present with the cited subject | agrees |
| Description: consuming sections | `*Needs:*` lines and Lean uses | MF: §§2.1, 4.1, 5.4 (description: 1.5, 2.1); DEA: §§1.4, 2.1, 2.2 (description: 1.4, 2.2); the others as described | C01 |
| Description: pins and imports | the manifest and the import lines | Mathlib `1b1ccf4`, Tau Ceti `2fd255d`; `import Mathlib` and the three `TauCeti.*` modules named; no `set_option` in the file | agrees |

The rows for the untouched statements stand as in the previous review, of `8dc7208`.

- Source locators checked against the text: none this round (no passage changed; the seeded sample falls in no changed passage).
- Library declarations: none changed; pins read from the manifest (Mathlib `1b1ccf4`, Tau Ceti `2fd255d`).
- Cross-roadmap citations resolved: 20 section citations in five suppliers, three on main (IterativeMethodsForLinearSystems, KrylovMethodsAndOrthogonalPolynomials, RegularSplittingsAndMMatrices) and two at their open heads (MatrixFactorizationsAndSparseElimination, DenseEigenvalueAlgorithms); 17 copied definitions compared with their owners, all identical.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line; no file changed outside the roadmap folder.
- Elaboration of `Suggested.lean`: no error, `sorry` the only warning (28). No signature changed, so the elaborated types stand as compared before.
- Automatic checks: all passed at this head, run again in this review.
- Pull-request text: the title and every sentence of the description read against the head; it adds a roadmap not on main (stated by the title), names all five suppliers and both open ones; one small correction (C01).
- Headlines and padding: unchanged; the five proved declarations are marked as Checks in the module docstring.

Overlap check: read the scope sections of DenseEigenvalueAlgorithms, MatrixFactorizationsAndSparseElimination, IterativeMethodsForLinearSystems, KrylovMethodsAndOrthogonalPolynomials and RegularSplittingsAndMMatrices as in the previous reviews and their headings again at this round; no open pull request changes this roadmap or drops an id it cites; nothing shared.

Source independence: changed passages only; 0 passages compared (the folder did not change); largest share TB, 13 of 48 locators; no layer added, removed or reordered, so the arrangement was not compared again; the texts and contents pages of TB, V, Ha, SB, G, LS, P and QSS could not be read.

Research link: the README's sources place Layer 5 at the Greenbaum–Pták–Strakoš theorem and the field-of-values bound for GMRES (Liesen and Strakoš 2013; Greenbaum 1997), Layer 4 at Young's theory of SOR (Varga 2000; Hackbusch 2016) and §1.5 at the Kaniel–Paige–Saad bounds (Parlett 1998; Saad 2011); it rests on the README and on SaE.

## Not verifiable

- TB (Trefethen and Bau): no legal copy found; the locators of §§1.1–1.4, 2.1, 5.1, 5.2 into it were not checked.
- V (Varga) and Ha (Hackbusch): paywalled; the locators of §§3.1, 3.2, 4.1–4.4, 6.1–6.3 into them were not checked.
- SB (Stoer and Bulirsch): no legal copy found; the locators of §§2.1–2.2 were not checked.
- G (Greenbaum) and LS (Liesen and Strakoš): no legal copy found; the locators of §§5.2–5.4 into them were not checked.
- P (Parlett) and QSS (Quarteroni, Sacco, Saleri): no legal copy found; the locators of §1.5 into them were not checked.
- The description's sentence that the file also compiles with `set_option autoImplicit false`, and its account of lean-NASC at commit 609a366: not tested (the file carries no such option, and the repository was not opened).

Automatic checks set aside as false positives: four dotted theorem names of the README reported as found nowhere are declared in `Suggested.lean` under the roadmap's namespace; six section binders reported as dropped are unused instance arguments (`DecidableEq`, `Fintype`) of copied definitions, and no hypothesis is lost.

## Source issues

- none

## For the human reviewers

- **Licence.** The README's "Prior formalization" section names the author's own lean-NASC repository (Apache-2.0, commit 609a366) and seven of its declarations as counterparts of targets here; the repository was not opened in this review.
- **Not tested.** TB has the largest share of the locators (13 of 48) and neither its text nor its contents page could be read legally; the wording and arrangement checks were made against SaE and SaI only.
- **Not tested.** Eight of the ten references are paywalled books; their theorem numbers and pages stand on the author's word.
