# Review of MatroidKazhdanLusztigPolynomials (pull request #5478 at a9e0efa)

**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the previous review, which had no finding, and this round read the pull request's title and description against the head. Every mathematical sentence of the description agrees with the head; there are no findings. Two small corrections concern the description only (it contradicts itself about the build of this head, and it describes the last revision but not what the pull request adds as a whole), and there are no format notes. Three facts are left for the human reviewers, as before.

## C01 — The description says both that the build of this head has not reported and that it passed

A reader cannot tell from the description whether the head was built. The second paragraph says "New-head CI awaits reporting, without reusing the preceding head's result", and the fourth says "Current-head hosted build passed for `a9e0efa3b3960a489af522b3ff9a4aa4f67183ff`". Both name the same head. Locally `Suggested.lean` elaborates at this head with six `sorry` warnings and nothing else, which agrees with the second sentence; deleting the first one makes the description consistent.

## C02 — The description states the last revision only, not what the pull request adds

The body speaks of one clause in §0.1 and says the revision "only changes README.md; Suggested.lean and metadata.toml are entirely unchanged". That is true of the last commit (one line of `README.md`), but against the base the pull request adds the whole folder: `README.md` (four layers, nine units), `Suggested.lean` (two definitions with bodies beside `charPoly`, and six theorems with `sorry`) and `metadata.toml`. Only the title says so. A sentence would do, for instance: "Adds the new roadmap MatroidKazhdanLusztigPolynomials (README, Suggested.lean with nine declarations, metadata); its suppliers are TuttePolynomialAndArrangements §2.1 and §4.1 and MobiusFunctionsOfLattices §1 and §2.3, both on main."

## Previous findings

- The previous review had no finding, no small correction and no format note; nothing is carried.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| `charPoly_sum` / 2.1, with 0.1's additive rank on arbitrary subsets (the description's first sentence) | U(1,1)⊕U(1,1); loop⊕U(1,1) | left `t²−2t+1`, right `(t−1)²`; left `t−t−1+1 = 0`, right `0·(t−1) = 0` | true, loops included | none |
| 3.1 range `2i<d` (the description's "2i<d correction") | m=d=i=1 in the unrestricted formula | `−binom(2,1) + (+1)·multinom(2;2,0,0)·c⁰ = −2+1 = −1`; actual `[t]P_(1,1) = 0` | README's restriction is right | none |

The rows for the untouched statements stand as in the previous review, of `a9e0efa`.

- The description against the head, sentence by sentence: the clause in §0.1 ("additive rank comparison for arbitrary subsets of the two ground sets") is there; 2.1 uses it through the Whitney subset sum; the flat lattice, interval minors, simplification, both families, the uniform and braid series and the `2i<d` range are all in the README; the last commit changes one line of `README.md` and nothing else; `Suggested.lean` has six theorems with `sorry`.
- Source locators checked: none this round (no passage changed).
- Library declarations opened: none newly; the import modules of `Suggested.lean` exist at the pin (it elaborates).
- Cross-roadmap citations resolved on main: TuttePolynomialAndArrangements §2.1 and §4.1, MobiusFunctionsOfLattices Layer 1 and §2.3, all present; no cited id is dropped by an open pull request and no other open pull request changes this roadmap.
- Dependency check output: `depcheck: 25 roadmaps, 100 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with six `sorry` warnings and nothing else.
- Automatic checks: all passed, also when run again; nothing outside the folder is changed.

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
