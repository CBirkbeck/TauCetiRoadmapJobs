# Review of RulerAndCompassConstructions (pull request #7045 at ce4dbea)
**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review; the folder has not changed since f5d3c16 (0 lines), so the round read the pull request's title and description against this head, and every sentence that bears on this folder, and every count I recomputed, holds. There are no small corrections and one format note, carried from the previous review. The Stewart and Escofier locators remain unreadable (both books are paywalled); those, and a licence question, are left for the human reviewers.

## N01 — One line of 1.1 is not wrapped

In the Definitions of 1.1 (README line 34) the clause "from an arbitrary starting set, here `{0, 1}`" leaves a line of 147 characters where the rest of the file wraps at 100. Rewrapping the paragraph would restore the file's form.

## Questions for the author

- Does Theorem 7.14 of Stewart's 4th edition treat the angle `2π/3` and `cos(2π/9)`, as the second Check of 1.2 says, or `π/3` and `cos(π/9)` as Milne's Corollary 1.40 does? The Check's mathematics is right either way. The book is paywalled, so I could not check the locator. (Asked in the two previous reviews; the text is unchanged.)
- Escofier §5.5 is cited as "§5.5(2)" for the degrees in 1.2 and as "§5.5" for 1.1, both "for the real coordinates". Is the item numbered (2) of §5.5 the degree statement, and are §5.5 and §5.7 the two directions of the characterization? The book is paywalled, so I could not read the section. (Asked in the previous review; the text is unchanged.)

## Previous findings

- N01 — not repaired: README line 34 is still 147 characters long ("… from an arbitrary starting set, here `{0, 1}` …"); written again above as a format note.

(The previous report, of f5d3c16, had no finding and no small correction. The points it accounted for from earlier rounds, the totient route of 2.2, the description of `TauCeti.Multiquadratic.sqrtTower`, the binders of the degree-`2ᵏ` statement, the first Check of 2.2 and the *Needs:* lines of Layer 2, stand repaired: the folder is byte for byte the one it read.)

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.2 number theory, `Nat.totient_eq_two_pow_iff` (the statement the description's "builds" sentence covers) | `n = 0, 1, 3, 7, 9, 15, 17`, `F₅ = 641·6700417` | `φ`: 0, 1, 2, 6, 6, 8, 16, `640·6700416`; right side: no (product ≠ 0), `k=0, s=∅`, `{3}`, no, no (3 repeated), `{3,5}`, `{17}`, no (`F₅` not prime) | both sides agree on all eight | none |
| 2.2 algebraic form, `exp_mem_constructibleField_iff_totient`, `n ≠ 0` | `n = 1, 2, 7, 9, 15` | `e^{2πi/n}` = 1, −1 (in the field; `φ = 1 = 2⁰`); `[ℚ(ζ₇):ℚ] = 6`, `[ℚ(ζ₉):ℚ] = 6`, not powers of 2; `[ℚ(ζ₁₅):ℚ] = 8`, abelian, so 2.1 applies | holds | none |

The rows for the other statements stand as in the previous review, of f5d3c16: no statement changed.

- The folder: `git diff f5d3c16 ce4dbea` is empty on it; it is also identical to the folder at the head (f094abb) of the pull request that adds this roadmap alone, on which this one is stacked.
- The pull request's text, sentence by sentence against this head: the old 6.1–6.4 are this roadmap's 1.1, 1.2, 2.1, 2.2 (the old headings at the merge base, the new at the head); the receiving roadmap has 11 numbered sections at the merge base and 23 at the head; its README had 863 lines, of which the change removes or rewrites 30 (6 + 16 + 8), leaving 833; its Lean file has 13 `sorry` bodies; the one outside citation of the old roadmap (PolynomialsOverFiniteFields, the bullet on densities) now points at 7.2 of PolynomialGaloisGroupsPartIII; the old roadmap's name survives only in the top-level README list and the two issue templates, as the description says. The title names the receiving roadmap and the source of the sections; nothing it says is contradicted. The description carries no summary block.
- Elaboration of `TauCetiRoadmap/RulerAndCompassConstructions/Suggested.lean`: six `declaration uses 'sorry'` warnings and the seven `#check` outputs, nothing else, as the description states.
- Dependency check: `depcheck: 42 roadmaps, 136 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all pass except the one on changes outside the folder (set aside below). One lead of the citation search, that `Nat.totient_eq_two_pow_iff` occurs in no library, is no defect: the name is this roadmap's own, declared in its `Suggested.lean`.
- Cross-roadmap citations: no section changed, so there is no citation table; the README's one such citation (Multiquadratic, Completed) resolves as before.
- Source locators: none changed; the sampled Milne locators of 1.1, 1.2, 2.1 and 2.2 stand as verified earlier.

Overlap check: read Multiquadratic (Completed), SolvingPolynomialEquationsByRadicals (on main) and this pull request's PolynomialGaloisGroupsPartIII and PolynomialsOverFiniteFields. On main the constructibility objects are Layer 6 of SolvingPolynomialEquationsByRadicals, whose folder this pull request removes by the human reviewers' decision, so after the merge this roadmap is their single owner. Multiquadratic owns the fields with radicands in the base, which are not restated here. Nothing else is shared.

Source independence: changed passages only: 0 passages changed, so none was compared; no layer added, removed or reordered, so the arrangement was not compared again. Largest share Stewart, 8 of 16 distinct locators, not readable. Independent as far as tested.

Research link: Gauss–Wantzel is the constructibility half of Gauss's cyclotomy (Disquisitiones Arithmeticae, 1801, last section), where the theory of cyclotomic fields begins; this rests on Milne FT, the Notes after Remark 5.13, a source I read, not on the README.

Scope: mainstream mathematics — classical Galois theory and cyclotomy; the headline targets are in Stewart, *Galois Theory*, 4th ed., Chapman and Hall/CRC, 2015, and Escofier, *Galois Theory*, Springer GTM 204, 2001 (venues from the Crossref records of DOIs 10.1201/b18187 and 10.1007/978-1-4613-0191-2). No cited author matches CBirkbeck.

## Not verifiable

- Escofier, *Galois Theory*, GTM 204: the locators §5.1, pp. 79–80; §5.5 and §5.5(2), pp. 83–84; §5.7, pp. 85–87, and the two descriptions of its setting. The book is paywalled and is not among the texts held for this roadmap.
- Stewart, *Galois Theory*, 4th ed.: every locator; only the publisher's landing page is public.

Automatic checks set aside as false positives: the check that a pull request changes nothing outside its own folders reported the deletion of the folder SolvingPolynomialEquationsByRadicals (README, Lean file and metadata), which the human reviewers' decision for this pull request covers; run by hand it also reports the changes to PolynomialGaloisGroupsPartIII and PolynomialsOverFiniteFields, which are this pull request's own folders.

## Source issues

- **Misprint** in MilneFT at Theorem 3.24, proof, p. 44: the source writes each `Eᵢ` as `Eᵢ₋₁` with a square root adjoined from `Eᵢ₋₁`, although `Eᵢ₋₁` is the larger field; it should be `Eᵢ₋₁ = Eᵢ[√aᵢ]` with `aᵢ ∈ Eᵢ`; affects nothing.
- **Gap** in MilneFT at Theorem 5.12, proof, p. 67: the source applies 1.38 and 3.24, stated for real numbers and subfields of `ℝ`, directly to `ζ = e^{2πi/n}`; it should apply them to `cos(2π/n)` and `ℚ[cos 2π/n]`, of degree `φ(n)/2` for `n ≥ 3`; affects the proof.

## For the human reviewers

- Decision applied: this folder is Layer 6 of SolvingPolynomialEquationsByRadicals (6.1–6.4 as 1.1, 1.2, 2.1, 2.2); the old folder is removed and nothing beyond the decision is added.
- Licence: lean-POLY, `POLY/Galois/Constructible.lean` at ee86ee8 (Apache-2.0), has `constructibleField` with the same body, the tower statement with the same binders and `totient_eq_two_pow_iff` with the same statement. The README credits it under *Prior formalization*.
- Not tested: Stewart (the largest share of the locators) and Escofier could not be read legally, nor Stewart's table of contents; wording and arrangement were not compared against them, and the Escofier page ranges and settings are unchecked.
