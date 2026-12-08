# Review of GroebnerEliminationAndBezout (pull request #4774 at f527066)

**Verdict:** accepted

**Summary.** Accepted: this is an incremental re-review of the 46 lines changed since `2150d22`, all in Checks and citations of the README, and every one of them is now true as written; the two small corrections and the format note of the previous review are repaired and the repairs introduce nothing wrong. There are no findings, no small corrections and no format notes. The questions left for a human are those of the previous review: four of the seven cited texts are behind paywalls, and the Lean statements share names with the author's own formalization.

## Previous findings

The previous review had no finding (R); its other remarks are accounted for here.

- C01 — repaired: 5.3 now reads "the degree of the reduced basis is not bounded by `d`, as the Check on `z⁵ − y⁴ w` shows".
- C02 — repaired: 2.1 and 2.2 say "in characteristic other than `2`" and send characteristic `2` to the `(0, 0)` Check; 6.3 says "other than `2` and `3`"; the two-chart Check of 6.4 gives `1` outside characteristic `2` and `2` in it.
- N01 — repaired: 6.5 cites "Fulton, §5.3, Corollary 3, p. 58, over an algebraically closed field", and the References add "algebraically closed from Chapter 2 on (p. 17)", which is what Fulton's p. 17 says.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.1 Check, `x₀y − 1`, `x₀z − 1` | `(2,2)` in char ≠ 2 and char 2 | `Res = det[[y,−1],[z,−1]] = z − y`; root `1/2` when `2 ≠ 0`; in char 2 `(2,2) = (0,0)`, both specializations `−1` | true as written | none |
| 2.2 Check, first elimination ideal `(y − z)` | `(2,2)`, char 2 | extends to `x₀ = 1/2` iff `2 ≠ 0`; `(0,0)` has `lc = y, z` vanishing, no extension | true as written | none |
| 4.4 Check, `I = (x − 1)`, point `[1 : 0]` | vectors `(c,0)`, `c = 0, 1, 2`; field `𝔽₂` | `c − 1 = 0` only at `c = 1`; line contains `(0,0)` with value `−1`, so not in locus over every field; over `𝔽₂` one representative only | true; the "more than two elements" clause is needed | none |
| 5.3 negative control | the grevlex Check it now names | reduced basis contains `z⁵ − y⁴w`, degree `5 > 3` (previous review's recomputation) | pointer correct | none |
| 6.3 Check, circle and ellipse | char ≠ 2, 3; char 3 | difference `(3/4)x²`: ideal `(x², y² − 1)`, dim `4`, local dims `2, 2` at `(0, ±1)`; leading forms give `(x², y²)`, dim `4`; char 3: `1/4 = 1`, equations equal | true as written | none |
| 6.4 Checks, chart index | `[0:2:4]`; `[1:2:3]` by last coordinate; char 2, 3 | index `1`, point `(0/2, 4/2) = (0,2)`; char 2: zero vector; last coordinate: index `2`, `(1/3, 2/3)` when `3 ≠ 0` | true as written | none |
| 6.4 Check, two charts | conic `x₁x₂ − x₀²`, line `x₁ − x₂` at `[1:1:1]` | chart 0: `k[y]/(y² − 1)` at `y = 1`; chart 2: `k[x]/(x² − 1)` at `x = 1`; dim `1` if `2 ≠ 0`, `(t − 1)²` and dim `2` in char 2 | true as written | none |
| 6.5 bound, Fulton citation | Fulton's standing field | preface: closed "from Chapter 3 on"; Chapter 2 opening, printed p. 17: "from now on" a fixed algebraically closed field | qualifier and References sentence correct | none |

The rows for the statements the change does not touch stand as in the previous review, of `2150d22`.

- Source locators checked against the text: 1 new (Fulton, Chapter 2 opening, printed p. 17; fulton2008 line 793, under PDF page 25, printed page = PDF page − 8). Of the seeded sample, the changed passages touch only Checks of 2.2, 4.4, 5.3, 6.3 and the Fulton citation of 6.5; the 2.2 Check's locator (Cox–Little–O'Shea IVA, §3.1, p. 124) is in a paywalled text.
- Library declarations opened at the pin: `projectiveZeroLocus` of `TauCetiRoadmap/GroebnerEliminationAndBezout/Suggested.lean` (it quantifies over every vector of the line, the zero vector included), against which the 4.4 Check was computed. No Lean statement changed.
- Cross-roadmap citations: none added or changed; the citation check lists nothing unresolved.
- Dependency check: `depcheck: 49 roadmaps, 187 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration of `Suggested.lean`: no error, 21 `sorry` warnings and the `#check` output only. The automatic checks all passed.
- Pull request text read against the head: the change touches only Checks and two citation qualifiers, which the title and description do not describe; the counts (31 theorems, 21 admitted, 10 proved, 7 definitions, 21 `#check` lines) still hold.

Overlap check: read GroebnerGeometry, ZeroDimensionalIdeals, ToricIdealsAndMarkovBases (all on main); the eventual Hilbert polynomial is GroebnerGeometry 4.9's (not defined here) and `pointMultiplicity` is ZeroDimensionalIdeals 2.1's (copied and cited); nothing shared with ToricIdealsAndMarkovBases. The change adds no object; no open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 2 passages compared with 1 text (Fulton: the sentence on the standing field in the References and the qualifier in 6.5), none shared; largest share Cox–Little–O'Shea IVA, about 30 of 53 locators, whose text could not be read; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layer 5 states degree bounds for Gröbner bases in the line of Hermann (1926), Dubé (1990), Mayr–Ritscher (2013) and Liang (2020), which sharpen them; Layers 4 and 6 are the dimension theorem and Bézout's theorem as in Cox–Little–O'Shea (2015) and Fulton (2008). Rests on the README's references and on Liang's and Fulton's texts.

## Not verifiable

- Cox–Little–O'Shea, *Ideals, Varieties, and Algorithms* (4th ed.): paywalled (Springer); the locator of the changed 2.2 Check (§3.1, p. 124) and its other locators were not checked against the text.
- Becker–Weispfenning, *Gröbner Bases*; von zur Gathen–Gerhard, *Modern Computer Algebra*; Cox–Little–O'Shea, *Using Algebraic Geometry*; Dubé (1990): not readable, as in the previous review; the change touches none of their locators.

## Source issues

- none

## For the human reviewers

- **Licence.** `Suggested.lean` shares declaration names and statements with the pull request author's own lean-POLY (github.com/bjbraams/lean-POLY, Apache-2.0, commit `ee86ee8`), for example `bezout_plane` and `exists_totalDegree_le_of_isReducedGroebnerBasis`. The README says so under *Prior formalization*.
- **Not tested.** Cox–Little–O'Shea IVA carries about 30 of the README's 53 source locators and could not be read: the wording was not compared with it, and the arrangement only through the section numbers the README cites.
- **Scope.** The exact constants of 5.1–5.4 (`(m + d + 2)^(4^N)`, `(d + 2)^(8^n)`, `(d + 2)^(3^N)`, `(d + 2)^(c^n)`) are those of the author's formalization; the refereed and arXiv literature states sharper bounds of the same shape (Dubé 1990; Liang 2020, Corollaries 38 and 42), which 5.3 and 5.4 cite.
