# Review of RealRootCountingAndIsolation (pull request #5534 at c9802d9)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `c9802d9`: the folder is unchanged, and this round read the pull request's title and description against the head. Every sentence of the description about this folder holds at this head, and it states the changes a reader must know of (one new section, 2.4, one new Lean statement, no section or declaration removed). Accepted, with no finding, no small correction and no format note. The two Basu–Pollack–Roy locators of 2.4 remain unread and are left to the human reviewers.

## Previous findings

- none — the previous report, of `c9802d9`, raised no finding, small correction or format note.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 2.4 inertia through the characteristic polynomial (the section the description names) | `[[2,1],[1,2]]`; the `1 × 1` zero matrix | `X²−4X+3`: `Var = 2`; reflected `X²+4X+3`: `Var = 0`; `ord₀ = 0`; eigenvalues `1, 3`: `(2,0,0)`. `X`: `Var = 0`, reflected `−X`: `Var = 0`, `ord₀ = 1`; eigenvalue `0`: `(0,0,1)` | true | none |
| 2.4 trace recurrence | `[[2,1],[1,2]]` | `tr H = 4`, `tr H² = 10`: `c₁ = −4`, `2c₂ = −(c₁·4 + c₀·10) = 6`, `c₂ = 3`; list `1, −4, 3` is `X²−4X+3` | true | none |
| 2.2 split equality (which the description says 2.4 rests on) | `X²−4X+3` and its reflection | roots `1, 3` positive: `Var = 2`, two positive roots; `X²+4X+3`: roots `−1, −3`, `Var = 0`, no positive root | true | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `c9802d9`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (no changed section) | no other roadmap | — | — | the folder is unchanged since `c9802d9` |

- Source locators checked against the text: 0; the folder is unchanged, so no locator was added, removed or altered.
- Library declarations opened at the pins: none anew; the file is unchanged and elaborates against the same pins.
- Cross-roadmap citations resolved: MultivariateSignDetermination at this head cites §2.4 (its §2.2 and its supplier list) and §§4.1, 4.3 (its §4.2); the sections `2.4 Matrix signatures through Descartes`, `4.1 Hermite's matrix and the Horner matrix` and `4.3 Inertia and signature over a real closed field` exist under those ids.
- Record: 7 layers at the merge base and at the head, none removed or retitled; against the base the folder gains one heading (2.4) and one Lean declaration (`inertia_eq_signVariations_charpoly`), and loses none.
- Automatic checks: all passed. Dependency check: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/RealRootCountingAndIsolation/Suggested.lean`: 42 `sorry` warnings, no error, no other warning.
- The pull request's text, sentence by sentence for this folder: "§2.4 states the matrix inertia identities through Descartes' rule and their trace-coefficient form" (README 2.4, both paragraphs); "The layer guide, Layer 2 dependency notes, scope, references, and suggested Lean statements reflect the addition" (each of the five changed in the diff against the base); "§2.2 supplies the split Descartes identity" (2.2, equality for split polynomials, in the `*Needs:*` line of 2.4); "§§4.1 and 4.3 supply the univariate comparison" (cited by MultivariateSignDetermination §4.2); "Checked all three changed suggested Lean files" (three `Suggested.lean` files change in the pull request); "the 2006 second edition" (the README's reference entry: 2nd ed., Springer, 2006). The title names the new roadmap and the description lists the three supplier revisions. Outside its four own folders the pull request changes nothing.

Overlap check: read PolynomialRemainderSequencesAndResultants, RealSurfacePeriodIndex and RealAlgebraicGeometry as in the previous review; the folder is unchanged; nothing shared.

Source independence: changed passages only; 0 passages compared with 0 sources, since the folder did not change; largest share Basu–Pollack–Roy, as before, unread; no layer added, removed or reordered, so the arrangement was not compared: no dependence seen.

Research link: 2.4 is the signature step of Basu–Pollack–Roy's (2006) sign determination, which the new MultivariateSignDetermination roadmap of this pull request consumes; Layers 4–7 state Hermite's root count and the correctness of Descartes and continued-fraction root isolation (Basu–Pollack–Roy 2006; Mignotte 1992). This rests on the README's references; the texts were not read.

## Not verifiable

- Basu–Pollack–Roy, Proposition 8.20, p. 300, and Algorithm 8.18, p. 301 (2.4, unchanged): not read in the earlier reviews (publisher's page paywalled, the copy on an author's page timed out) and not retried in this round, which read the pull request's text.

## Source issues

- none

## For the human reviewers

- **Not tested.** Basu–Pollack–Roy carries the largest share of the locators, including Proposition 8.20, p. 300, and Algorithm 8.18, p. 301, in 2.4 of the README. Its text was not read; the description says the author checked the pages against the 2006 edition.
