# Review of DoubleAffineHeckeAlgebras (pull request #4805 at 7245cb9)

**Verdict:** accepted

**Summary.** Accepted: this incremental re-review of the 18 lines added since 29391e0 finds no finding, no small correction and no format note. The new paragraph on Ion–Sahi's generic Hecke algebras and its References entry were read against arXiv:1506.06417v4: Definition 11.1, Theorem 11.3, Table 5 and §§11.4–11.7 say what the README attributes to them, on the printed pages given, and the parameter counts of the source's Tables 1, 4 and 5 agree with the stated specialization. The two Macdonald books still could not be read, which is left to the human reviewers.

## Previous findings

- none: the previous report, of `29391e0`, had no finding, small correction or format note to carry.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| "three families of double-affine diagrams (2017, Definition 11.1)" | the definition at IonSahi2017 line 2653, printed p. 72 | three generic algebras, for the triple-dot `X_n`, ringed `X_n` and double-dot `C_n` diagrams; quotients of group algebras by quadratic relations | holds | none |
| "Theorem 11.3 identifies the double-dot C_N family with a specialization of the triple-dot C_N family" | n ≥ 2 and n = 1, parameter counts of Table 1 | source: parameter of `Θ02` set to 1; triple-dot `C_n` has 5, double-dot `C_n` has 4 (5−1); n=1: 4 and 3 (4−1) | holds | none |
| "root-system parameter specializations in Table 5" | rows for `(C_n∨,C_n)`, `(C_n∨,BC_n)`, `A_1^(1)`; Table 4 | `(C_n∨,C_n)`: none, 5 parameters = Table 4; `(C_n∨,BC_n)`: `θ02=1` in triple-dot or none in double-dot, 4 = Table 4, consistent with Theorem 11.3; `A_1^(1)`: 4→1 | holds | none |
| type A against the roadmap's single `t` | Table 1 for triple-dot `A_n`, n ≥ 2; Table 5 for n = 1 | n ≥ 2: 1 Hecke parameter, no Table 5 row; n = 1: all four identified; both match one `t` beside `q` | consistent with the `GL_N` scope | none |
| "identifying independent parameters is not a map out of their full rational-function field" | `ℚ(a,b)`, `b ↦ a`; `θ ↦ 1` | `a−b` is a unit sent to 0; `1/(θ−1)` has no image: no ring map from the field, one from `ℚ[a,b]` localized away from surviving denominators | holds | none |
| "Extended lattices and the semisimple/central parts … (§§11.4–11.7)" | §11.4, §11.5, §11.7 of the source | §11.4: extended algebras, fewer parameters (Table 6); §11.5: product (11.1) of semisimple and central parts; §11.7: conventional definition via Table 5 | holds | none |
| "it does not state that all DAHAs are quotients of one fixed type-A algebra" | Introduction (line 281–289) and §11.2 | one generic algebra per diagram; root-system algebras obtained by equating parameters within the diagram's family; no type-A universal object | holds | none |

The rows for the untouched statements stand as in the previous review, of `29391e0`.

Overlap check: read MacdonaldPolynomials, AffineHeckePolynomialRepresentations, FiniteGelfandPairsAndZonalPolynomials (their scope as in the previous review; the change adds no object and no target); `E_a`, alcove walks, closed evaluation, Pieri and norm formulas: owner DoubleAffineHeckeAlgebras; `P_λ`, `D_N^r`, Hall form: owner MacdonaldPolynomials; `X,T` generators and the Demazure–Lusztig action: owner AffineHeckePolynomialRepresentations.

Source independence: changed passages only; 4 passages compared with 1 source (IonSahi2017 at §11.2, Definition 11.1, Theorem 11.3 with Table 5, §§11.4–11.5), none shared; largest share Macdonald2003, about 22 of 41 locators; the change adds, removes or reorders no layer, so the arrangement was not compared again; the text and contents of Macdonald2003 could not be read.

Research link: Layers 1–3 are the `GL_N` case of Cherednik's double affine Hecke algebra proof of Macdonald's evaluation, duality and norm conjectures (Macdonald 1995, 2003), and §3.3 is the Ram–Yip (2008) alcove-walk formula; rests on the README's references and the text of RamYip2008.

- Source locators checked against the text: 6 (Ion–Sahi Introduction, Definition 11.1, Theorem 11.3, Table 5, §§11.4–11.7, and the printed pages 71–76; version line "v4, 23 Oct 2017").
- Library declarations opened at the pin: none; the change touches no Lean statement and no library citation.
- Cross-roadmap citations resolved: none added or changed by the diff; the tools report no citation found nowhere and no dropped id.
- Dependency check: `depcheck: 37 roadmaps, 168 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` (unchanged since 36ddf2f): two `sorry` warnings and nothing else; the four elaborated signatures lose no binder.
- Automatic checks: all passed; no file changed outside the folder.
- The seeded sample (§§1.1–3.3) falls outside the changed passages, which lie in the Koornwinder comparison section and the References.
- The title and description were read against the head: the closing paragraph describes the Ion–Sahi addition as the head has it (README and references only, Lean and metadata unchanged); no sentence contradicted.

## Not verifiable

- Macdonald, *Affine Hecke Algebras and Orthogonal Polynomials* (2003) and *Symmetric Functions and Hall Polynomials* (1995): no legal copy in the sources cache; the diff changes none of their locators.
- Yip's 2010 thesis, Chapter 2: not in the sources cache; cited as supplementary only.

## Source issues

- none

## For the human reviewers

- Not tested: Macdonald2003, the source with the largest share of locators (about 22 of 41), could not be read; wording and section-level arrangement were not compared with it. The description says its pages were read from the author's own copy.
- Scope: the closing section of `TauCetiRoadmap/DoubleAffineHeckeAlgebras/README.md` credits the original drafting to an AI system ("sol 6.1"); the subject has a refereed literature (Macdonald 1995, 2003; Sahi, Annals 1999; Ram–Yip).
