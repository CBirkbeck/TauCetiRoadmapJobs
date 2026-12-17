# Review of RulerAndCompassConstructions (pull request #7032 at a4e313f)
**Verdict:** accepted

**Summary.** Accepted: no finding remains. This is an incremental re-review of the pull request's title and description; the folder has not changed since the previous review, and the one small correction of that review (a clause of the description on the contract from Multiquadratic) is repaired in the description as it now stands. The title and every sentence of the description were read against this head and none is contradicted; there are no small corrections and no format notes. The Stewart and Escofier locators remain unreadable, and the human reviewers still have the licence question on the prior formalisation.

## Previous findings

- C01 — repaired: the description now says the Multiquadratic scope bullet keeps its first sentence "without its parenthesis", "gains a clause" on the Checks of 3.2 and 3.3 at `n = 2`, and that "the contract from Multiquadratic … stays"; the head shows exactly this.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.2 criterion as the description quotes it ("every `eᵢ = 1`" against "every odd `eᵢ = 1`") | `n = 9, 15, 25` | `9 = 3²`: `φ = 6`, not a power of `2`; old wording passes it (`e = 2` even, `3 − 1 = 2`), new wording rejects it; `15`: `φ = 8`, accepted; `25`: `φ = 20`, rejected | description true of the head | none |
| 2.2 first Check, the list in `[3, 40]` | all `n` in `[3, 40]` | computed `3, 4, 5, 6, 8, 10, 12, 15, 16, 17, 20, 24, 30, 32, 34, 40`; equal to the README's list; no count up to `100000` in the README | holds | none |
| 2.1 without "finite" (`le_constructibleField_of_finrank_eq_two_pow`) | `k = 0`; an infinite extension | `k = 0`: `finrank = 1`, `L = ℚ`; infinite: `finrank = 0 ≠ 2ᵏ`, so the degree hypothesis forces finite dimension | holds | none |

The rows for the untouched statements stand as in the previous review, of `a4e313f`.

- Folder change since `a4e313f`: 0 lines; no file changed outside the two roadmap folders of the pull request.
- Description against the head, `SolvingPolynomialEquationsByRadicals/README.md`: 19 hunks against the merge base, each matched to a clause of the description (Summary sentence, "cyclotomic fields", guide line, convention, Layer 6 (132 lines), ownership clause, Multiquadratic scope bullet with its new clause, Mathlib entries of 6.3 and 6.4, Tau Ceti entries, other instruments, provenance, Escofier, Stewart and Milne locators, sentence on open accounts); `### From [Multiquadratic]` and its Layer 0 entry stand; layers run 1 to 5, then 7.
- Description against the head, the two `Suggested.lean` files: the old one loses 9 declarations, 6 imports, 4 `#check` lines and the docstring passages; the new one has 2 definitions, 6 targets with `sorry`, 1 derived statement, 6 imports and 7 `#check` lines (three more than Layer 6 had); `metadata.toml` gives the topic `math.NT`.
- Description's table 6.1–6.4 → 1.1, 1.2, 2.1, 2.2: matches the headings of this README and the decision of the human reviewers.
- Cross-roadmap citations resolved: 1 (Multiquadratic, Layer 0, in `Completed/Multiquadratic/README.md`); this README names neither `SolvingPolynomialEquationsByRadicals` nor any section of it; a search of main and the open heads finds no citation of that roadmap's 6.1–6.4 or Layer 6.
- Automatic checks: all passed. Dependency check: `depcheck: 39 roadmaps, 124 edges, 0 problem(s)`; no UPWARD or CYCLE line. `check_sections.py` against the merge base: 0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG, as the description says.
- Elaboration of `TauCetiRoadmap/RulerAndCompassConstructions/Suggested.lean`: six `declaration uses 'sorry'` warnings (lines 82, 92, 99, 110, 118, 127), nothing else; `TauCetiRoadmap/SolvingPolynomialEquationsByRadicals/Suggested.lean`: 13 `sorry` warnings, nothing else.
- The head merges with main without conflict. Ownership against #7045 (PolynomialGaloisGroupsPartIII), whose files were not available to this review, was not checked again; the overlap index reports that the two heads merge cleanly.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope; supplier contracts | Multiquadratic, Layer 0 | yes (Completed) | yes: multiquadratic fields with radicands in the base | unchanged passage; boundary only, no *Needs:* edge |

Overlap check: read SolvingPolynomialEquationsByRadicals (at this head, Layer 6 removed) and Multiquadratic (Completed); PolynomialGaloisGroupsPartIII (open) as read in the previous review; constructibility is owned by this roadmap alone at this head; Multiquadratic owns fields with radicands in the base, not restated here.

Source independence: changed passages only: none changed, 0 passages compared; as in the previous reviews, largest share Stewart, 15 of 27 locators, text not readable; arrangement not compared again (no layer added, removed or reordered).

Research link: Gauss–Wantzel is the constructibility part of Gauss's cyclotomy (Disquisitiones Arithmeticae, 1801, last section), the origin of cyclotomic fields; this rests on a source I read, Milne FT, Notes after Remark 5.13, not on the README.

Scope: mainstream mathematics — classical Galois theory; headline targets in Stewart, *Galois Theory*, 4th ed., Chapman and Hall/CRC, 2015, and Escofier, *Galois Theory*, GTM 204, Springer, 2001; publishers verified from the Crossref records of DOIs 10.1201/b18187 and 10.1007/978-1-4613-0191-2. No cited author or repository owner matches CBirkbeck.

## Not verifiable

- Stewart, *Galois Theory*, 4th ed.: every locator (Definitions 7.2, 7.4, 7.6, Theorems 7.7, 7.11–7.14, Theorem 20.1, Proposition 20.4, Definition 20.5, Lemma 20.9, Theorem 20.13), the term "Pythagorean closure", and the claim that the printed Theorem 20.13 leaves out `3`. No legal open copy; only the publisher's record was read.
- Escofier, *Galois Theory*, §5.1 p. 79, §5.5 p. 83, §5.7 p. 85: paywalled; only the catalogue record was read.
- The description's sentence that the old `Suggested.lean` gives "import notices": the elaboration here prints none, and the notices of the project's own checks were not reproduced.

## Source issues

- **Misprint** in MilneFT at Theorem 3.24, proof, p. 44: the source writes the smaller field `Eᵢ` as the larger `Eᵢ₋₁` with a square root adjoined; it should be `Eᵢ₋₁ = Eᵢ[√aᵢ]` with `aᵢ ∈ Eᵢ`; affects nothing.
- **Gap** in MilneFT at Theorem 5.12, proof, p. 67: the source applies 1.38 and 3.24, stated for real numbers and subfields of `ℝ`, directly to `ζ = e^{2πi/n}`; it should apply them to `cos(2π/n)` and `ℚ[cos 2π/n]`; affects the proof.

## For the human reviewers

- Decision on Layer 6 of `SolvingPolynomialEquationsByRadicals`: applied at this head. 6.1–6.4 are 1.1, 1.2, 2.1, 2.2 here; the old roadmap loses Layer 6 with its entries and nine declarations, and its other layers keep their numbers.
- Licence: `constructibleField` (body) and `Nat.totient_eq_two_pow_iff` (name, binders `k`, `s`, `m`, statement) agree with lean-POLY, `POLY/Galois/Constructible.lean` (Apache-2.0), which the README's *Prior formalization* section credits.
- Not tested: Stewart (15 of 27 locators) and Escofier could not be read legally, so wording and arrangement were not compared against them.
