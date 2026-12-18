# Review of RulerAndCompassConstructions (pull request #7032 at f094abb)
**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of 19 changed lines, all of them locators of Escofier in 1.1, 1.2, the References and three docstrings: page ranges replace single pages, and each citation now says in which setting Escofier states the result (an arbitrary starting set; real coordinates). No statement changed, the added qualifiers are mathematically consistent with the complex statements, and the file elaborates. There is one small correction (the description does not mention these locator changes) and one format note, neither blocking. Escofier's text could not be read, so the new page ranges are unverified; the human reviewers still have the licence question on the prior formalisation.

## C01 — The description says the only differences from Layer 6 are "the corrections listed above", and that list does not include the Escofier locators changed at this head

A reader comparing this folder with Layer 6 of `SolvingPolynomialEquationsByRadicals` on main, as the description invites ("compared with Layer 6 word by word … the differences are the corrections listed above"), now finds three differences the list omits. Main's 6.1 and 6.2 cite "Escofier, §5.1, p. 79", "§5.5, p. 83, and §5.7, p. 85" and "§5.5, p. 83"; this head cites §5.1, pp. 79–80, "from an arbitrary starting set, here `{0, 1}`"; §5.5, pp. 83–84, and §5.7, pp. 85–87, "for the two real coordinates"; and §5.5(2), pp. 83–84, "for the real coordinates" (README lines 34, 43–44, 76 and 237; `Suggested.lean` docstrings at lines 52, 81–82 and 99).

Add one bullet to the list of corrections, beside the one on the Milne locator, for example: "The Escofier locators of 1.1 and 1.2 give page ranges (§5.1, pp. 79–80; §5.5, pp. 83–84; §5.7, pp. 85–87) and say that Escofier starts from an arbitrary set of points and states the criterion and the degree bound for the real coordinates."

## N01 — One line of the README runs to 147 characters

The line of 1.1 that now carries "from an arbitrary starting set, here `{0, 1}`" (line 34) was not rewrapped; the rest of the file is wrapped at 100.

## Previous findings

- none: the previous report, of `a4e313f`, raised no finding, no small correction and no format note.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 `isRulerCompassConstructible_iff`, cited "for the two real coordinates" | `z = (1 + i√3)/2`, `i`, `∛2` | coordinates `(1/2, √3/2)`, `(0, 1)`: both in the field, `z` too; `∛2`: coordinate of degree `3`, `z` excluded | complex and coordinate forms agree | none |
| 1.1 passage from coordinates to `z` | general `z = x + iy` | `i² = −1` gives `i` in the field; the field is conjugation-stable, so `x = (z + z̄)/2`, `y = (z − z̄)/(2i)` lie in it iff `z` does | qualifier consistent | none |
| 1.2 `exists_natDegree_minpoly_eq_two_pow`, cited "for the real coordinates" | `z = (1 + i√3)/2`, `i`, `√2 + i` | minimal polynomials `X² − X + 1` (degree `2`), `X² + 1` (`2`), `X⁴ − 2X² + 9` (`4`); coordinate degrees `1, 2`; `0, 1`; `2, 1` | powers of `2` on both sides | none |
| 1.1 definition, "from an arbitrary starting set, here `{0, 1}`" | base cases of the inductive type | constructors `zero`, `one` only; no parameter for a starting set | qualifier true of the Lean definition | none |

The rows for the untouched statements stand as in the previous review, of `a4e313f`.

- Folder change since `a4e313f`: 19 lines (README 12, `Suggested.lean` 7), all in Escofier citations; no heading, no statement, no declaration signature and no import changed. The same commit changes Escofier locators in `SolvingPolynomialEquationsByRadicals` (the pull request's own folder, reviewed separately); nothing outside the two folders.
- Source locators checked against the text: 0 of the 3 changed (Escofier unreadable, below). The three README citations, the References entry and the three docstrings agree with one another (§5.1 pp. 79–80; §5.5 pp. 83–84; §5.7 pp. 85–87).
- Elaboration of `TauCetiRoadmap/RulerAndCompassConstructions/Suggested.lean`: six `declaration uses 'sorry'` warnings (lines 82, 93, 100, 111, 119, 128), nothing else; the seven `#check` lines print their declarations.
- Automatic checks: all passed. Dependency check: `depcheck: 42 roadmaps, 135 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Title and description read against this head (the live text): the title and every other sentence stand; C01 is the one omission.
- Cross-roadmap citations resolved: the changed sections 1.1 and 1.2 cite no other roadmap.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope; supplier contracts | Multiquadratic, Layer 0 | yes (Completed) | yes: multiquadratic fields with radicands in the base | unchanged passage; boundary only, no *Needs:* edge |

Overlap check: read SolvingPolynomialEquationsByRadicals (at this head, Layer 6 removed) and Multiquadratic (Completed); PolynomialGaloisGroupsPartIII (open) as read in the earlier reviews; constructibility is owned by this roadmap alone at this head; Multiquadratic owns fields with radicands in the base, not restated here.

Source independence: changed passages only: 3 qualifying phrases and 7 locators changed, 0 passages compared with 1 source (Escofier, not readable); the phrases are short statements of setting; largest share Stewart, 15 of 27 locators, text not readable; arrangement not compared again (no layer added, removed or reordered).

Research link: Gauss–Wantzel is the constructibility part of Gauss's cyclotomy (Disquisitiones Arithmeticae, 1801, last section), the origin of cyclotomic fields; this rests on a source I read, Milne FT, Notes after Remark 5.13, not on the README.

Scope: mainstream mathematics — classical Galois theory; headline targets in Stewart, *Galois Theory*, 4th ed., Chapman and Hall/CRC, 2015, and Escofier, *Galois Theory*, GTM 204, Springer, 2001; publishers verified from the Crossref records of DOIs 10.1201/b18187 and 10.1007/978-1-4613-0191-2. No cited author or repository owner matches CBirkbeck.

## Not verifiable

- Escofier, *Galois Theory*, §5.1 pp. 79–80, §5.5 and §5.5(2) pp. 83–84, §5.7 pp. 85–87, and the three statements of setting added at this head (arbitrary starting set; real coordinates): paywalled (Springer); the sources service finds no legal copy, so the new page ranges and the item number (2) were not checked.
- Stewart, *Galois Theory*, 4th ed.: every locator (Definitions 7.2, 7.4, 7.6, Theorems 7.7, 7.11–7.14, Theorem 20.1, Proposition 20.4, Definition 20.5, Lemma 20.9, Theorem 20.13), the term "Pythagorean closure", and the claim that the printed Theorem 20.13 leaves out `3`. No legal open copy; only the publisher's record was read.
- The description's sentence that the old `Suggested.lean` gives "import notices": not reproduced here.

## Source issues

- **Misprint** in MilneFT at Theorem 3.24, proof, p. 44: the source writes the smaller field `Eᵢ` as the larger `Eᵢ₋₁` with a square root adjoined; it should be `Eᵢ₋₁ = Eᵢ[√aᵢ]` with `aᵢ ∈ Eᵢ`; affects nothing.
- **Gap** in MilneFT at Theorem 5.12, proof, p. 67: the source applies 1.38 and 3.24, stated for real numbers and subfields of `ℝ`, directly to `ζ = e^{2πi/n}`; it should apply them to `cos(2π/n)` and `ℚ[cos 2π/n]`; affects the proof.

## For the human reviewers

- Decision on Layer 6 of `SolvingPolynomialEquationsByRadicals`: applied at this head. 6.1–6.4 are 1.1, 1.2, 2.1, 2.2 here; the old roadmap loses Layer 6 with its entries and nine declarations, and its other layers keep their numbers.
- Licence: `constructibleField` (body) and `Nat.totient_eq_two_pow_iff` (name, binders `k`, `s`, `m`, statement) agree with lean-POLY, `POLY/Galois/Constructible.lean` (Apache-2.0), which the README's *Prior formalization* section credits.
- Not tested: Stewart (15 of 27 locators) and Escofier could not be read legally, so wording and arrangement were not compared against them, and the Escofier page ranges changed at this head are unverified.
