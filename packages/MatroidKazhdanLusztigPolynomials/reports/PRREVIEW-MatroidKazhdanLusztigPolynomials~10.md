# Review of MatroidKazhdanLusztigPolynomials (pull request #5478 at a9e0efa)

**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the previous review, which had no finding, and this round read the rewritten title and description against the head. Both small corrections of the previous review are repaired, and every sentence of the description that can be checked against the head agrees with it. There are no findings, one small correction (one word of the description) and no format notes. Three facts are left for the human reviewers, as before.

## C01 — "The original six theorem bodies" counts a theorem that was added later

The description says "The original six theorem bodies remain unproved accepted specifications". The count is right at this head (`charPoly_sum`, `exists_isKL`, `isKL_unique`, `exists_isInvKL`, `isInvKL_unique`, `isKL_sum`, each with `sorry`), but `Suggested.lean` had five theorems until the commit that added `charPoly_sum` together with the first paragraph of 2.1, so a reader takes "original" to mean that no statement was added during review. "The six theorem bodies" (as the description's last sentence already says) is exact.

## Previous findings

- C01 — repaired: the sentence that the build of this head awaits reporting is gone; the description now says only "Current-head hosted build passed for `a9e0efa3…`", which agrees with the local elaboration (six `sorry` warnings, nothing else).
- C02 — repaired: the description opens "Adds MatroidKazhdanLusztigPolynomials as a new roadmap, with README.md, Suggested.lean and metadata.toml", names the four layers and the suppliers.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| `charPoly_sum` / 2.1 with 0.1's additive rank on arbitrary subsets (description, second paragraph) | U(1,1)⊕U(1,1); loop⊕U(1,1) | left `X²−2X+1`, right `(X−1)²`; left `X−X−1+1 = 0`, right `0·(X−1) = 0` | true, loops included | none |
| `IsKL` reflection identity (description: "construction and uniqueness") | U(1,1), `P=1` | left `reflect 1 (1) = X`; right `χ(M↾∅)·P(M) + χ(M)·P(M／E) = 1 + (X−1) = X` | agrees | none |
| 3.1 range `2i<d` (description: "the 2i<d correction") | m=d=i=1 in the unrestricted formula | `−binom(2,1) + (+1)·multinom(2;2,0,0)·c⁰ = −2+1 = −1`; actual `[t]P_(1,1) = 0` | README's restriction is right | none |

The rows for the untouched statements stand as in the previous review, of `a9e0efa`.

- The description against the head, sentence by sentence: new roadmap of three files (490 added lines, nothing outside the folder); four layers, 0 to 3, with the subjects named; suppliers TuttePolynomialAndArrangements §2.1 and §4.1 and MobiusFunctionsOfLattices §1 and §2.3 as in the README's input table; the clause of 0.1 on "arbitrary subsets of the two ground sets" is there and 2.1 uses it through the Whitney subset sum; the last commit changes one line of `README.md` and nothing else; six theorems carry `sorry`.
- Source locators checked: none this round (no passage changed).
- Library declarations opened: none newly; every imported module exists at the pin (the file elaborates).
- Cross-roadmap citations resolved on main: TuttePolynomialAndArrangements §2.1 and §4.1, MobiusFunctionsOfLattices Layer 1 and §2.3, all present; no cited id is dropped by an open pull request and no other open pull request changes this roadmap.
- Dependency check output: `depcheck: 30 roadmaps, 119 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with six `sorry` warnings and nothing else.
- Automatic checks: all passed; nothing outside the folder is changed.

Overlap check: read MatroidIntersectionCohomology (open), MatroidZetaFunctions, MatroidHodgeTheory, TuttePolynomialAndArrangements; `P_M`, `Q`, the lattice of flats with simplification and the product formula for `χ` of a direct sum are owned here alone; the characteristic polynomial and its flats formula are TuttePolynomialAndArrangements §2.1; the cycle matroid is TuttePolynomialAndArrangements §4.1.

Source independence: changed passages only; no passage changed, so 0 passages compared; largest share EPW, 14 of 18 locators; no layer added, removed or reordered, so the arrangement stands as compared before: independent. Stanley's text and Gao–Xie could not be read.

Research link: `P_M` is the polynomial of Elias–Proudfoot–Wakefield (2016); Braden–Huh–Matherne–Proudfoot–Wang (2020) prove its nonnegativity and that of the inverse polynomial of Gao–Xie (2020). Rests on EPW §2 and BHMPW §1.1, both read; the open roadmap MatroidIntersectionCohomology consumes §1.2.

## Not verifiable

- Stanley, *Enumerative Combinatorics* 1, Chapter 3: no legal copy readable here; cited by chapter only.
- Gao–Xie (GX20): not fetched; the README uses it for no statement.
- The hosted build linked in the description and the review it names ("review7656873643") were not opened; the file was elaborated locally instead.

## Source issues

- **Error** in EPW at Proposition 2.19, printed p. 11 (and the `c¹` line of Corollary 2.20, p. 12): the source says the coefficient formula holds for any m, d and i; it should be restricted to `2i < d` (at `m = d = i = 1` the formula gives −1, the coefficient is 0); affects a stated result.

## For the human reviewers

- **Scope / arrangement.** Seven of the README's nine units correspond, in order, to EPW §§2.1–2.5 (1.1–1.2 ↔ 2.1, 2.1 ↔ 2.2, 2.2 ↔ 2.3, 3.1–3.2 ↔ 2.4, 3.3 ↔ 2.5); 0.1 and 2.3 do not. An earlier review judged the order forced.
- **Not tested.** Stanley's EC1 could not be read; it carries one chapter-level citation in the References of `TauCetiRoadmap/MatroidKazhdanLusztigPolynomials/README.md`.
- **Authorship note.** `TauCetiRoadmap/MatroidKazhdanLusztigPolynomials/README.md` lines 14–17 carry an authorship paragraph naming the contributor's handle and two AI tools; whether a README keeps such a paragraph is a house decision.
