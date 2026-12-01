# Review of KrylovSubspaceMethodsAndOptimalRelaxation (pull request #3320 at 5263631)

**Verdict:** accepted

**Summary.** Accepted: the 46 changed lines repair both remarks of the previous review and introduce no new problem; no statement changed, and the changed dependency lines agree with the `*Needs:*` lines, the Lean file and the suppliers as they are now. There are no findings, no small corrections and one format note, which does not block. For the humans, the three points of the earlier reviews stand: most of the cited books could not be read legally, among them the one cited most, and the author's own earlier formalization is named as a source.

## N01 — MatrixFactorizationsAndSparseElimination is linked in the overview but not in the two later places

The overview now links this supplier (README line 39), while its bullet under "Inputs, not restated" (line 670) and the heading "From MatrixFactorizationsAndSparseElimination" (line 748) stay plain, unlike the three other suppliers on main. The roadmap is on main, so the same link would work in both places.

## Previous findings

- C01 — repaired: the description now reads "conventions and Layer 1, consumed in §4.1; `householder` (§5.1) … consumed in §2.1; `IsEigenvalueEnumeration` (§1.2) … consumed in §5.4" and, for DenseEigenvalueAlgorithms, "consumed in §§1.4, 2.1 and 2.2".
- N01 — repaired: the `*Needs:*` line of §5.4 (README lines 549–550) reads "IterativeMethodsForLinearSystems §5.1; MatrixFactorizationsAndSparseElimination §1.2 (`IsEigenvalueEnumeration`); Mathlib `Matrix.charpoly`, `Orthonormal`."

## Verified sound

| Statement | Instances tried | Values on each side | Result |
|---|---|---|---|
| 5.4 `exists_isGMRESIterate_residual_eq` (its `*Needs:*` line changed) | `n = 2`, `f = (2, 1)`, eigenvalues `1, −2`, the README's route with `w = (e₀, e₁)` | `b = (√3, 1)`, `A = [[2√3−1, √3−5], [2, −2√3]]`: trace −1, det −2; residuals `‖b‖ = 2`, `|b₁| = 1`, then 0 | true; enumeration `(1, −2)` equals the charpoly roots of `z² + z − 2` |
| §2.1 `householder`, cited by the new dependency line "§2.1 uses MatrixFactorizationsAndSparseElimination §5.1" | `v = e₀` in dimension 2; `v = 0` | `I − 2e₀e₀ᴴ = diag(−1, 1)`, unitary; `v = 0`: `2/0 = 0`, so `I`, as the docstring says | copy identical to the owner's on main |
| Dependency paragraph of "How to read the build" (changed) | each clause against the `*Needs:*` line of its section | §2.1: MF §5.1, DEA §5.1 (line 292); §4.1: MF Layer 1 (line 402); §5.4: IM §5.1, MF §1.2 (line 549); the unchanged clauses as before | agrees |
| New links (overview, scope bullets, two headings) | target folders on main | KrylovMethodsAndOrthogonalPolynomials, RegularSplittingsAndMMatrices, MatrixFactorizationsAndSparseElimination: each has `README.md` on main | resolve after merge |
| Description: "Suppliers, on main … MatrixFactorizationsAndSparseElimination" | main at `244e895` | folder present on main with §1.2 "Spectra", §5.1 "Householder reflectors", Layer 1 "matrix conventions"; DenseEigenvalueAlgorithms still open only | agrees |
| Description: "28 `sorry` … plus five proved Checks" | elaboration and count | 28 `sorry` warnings, no error, no other warning | agrees |

The rows for the untouched statements stand as in the previous review, of `8dc7208`.

- Source locators checked against the text: none this round (the changed passages carry no locator; the seeded sample falls in them only at the `*Needs:*` line of §5.4, whose locators into LS and G are under "Not verifiable").
- Library declarations: none changed; pins read from the manifest (Mathlib `1b1ccf4`, Tau Ceti `2fd255d`).
- Cross-roadmap citations resolved: the 4 changed or added ones (MatrixFactorizationsAndSparseElimination Layer 1, §1.2, §5.1 on main; DenseEigenvalueAlgorithms §5.1 at its open head); the copies of `IsEigenvalueEnumeration`, `householder`, `IsTridiagonal` and `IsUnreducedHessenberg` compared again with their owners, 4 of 4 identical.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line; no file changed outside the roadmap folder.
- Elaboration of `Suggested.lean`: no error, `sorry` the only warning (28); the file did not change, so the elaborated types stand as compared before.
- Automatic checks: all passed at this head, run again in this review.
- Pull-request text: title and description read against the head; every supplier sentence agrees, MatrixFactorizationsAndSparseElimination is now rightly listed as on main, the one open supplier is named.
- Headlines and padding: unchanged.

Overlap check: read the scope sections of DenseEigenvalueAlgorithms, IterativeMethodsForLinearSystems, KrylovMethodsAndOrthogonalPolynomials (and RegularSplittingsAndMMatrices, MatrixFactorizationsAndSparseElimination) as in the previous reviews and their headings again at this round; no open pull request changes this roadmap or drops an id it cites; nothing shared.

Source independence: changed passages only; 0 passages compared with sources (the change consists of links and dependency lists, with no wording drawn from a source); largest share TB, 13 of 48 locators; no layer added, removed or reordered, so the arrangement was not compared again; the texts and contents pages of TB, V, Ha, SB, G, LS, P and QSS could not be read.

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
