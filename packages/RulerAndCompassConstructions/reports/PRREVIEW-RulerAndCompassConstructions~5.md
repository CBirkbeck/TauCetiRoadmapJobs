# Review of RulerAndCompassConstructions (pull request #7032 at a4e313f)
**Verdict:** accepted

**Summary.** Accepted: no finding remains. This is an incremental re-review; the folder has not changed since `9c80e3b`, and the one blocking finding of the previous review is repaired at this head, where Layer 6 and its nine declarations are gone from `SolvingPolynomialEquationsByRadicals`, so that constructibility has a single owner. There is one small correction (a clause of the description that the last commit made untrue) and no format note. The Stewart and Escofier locators remain unreadable, and the human reviewers still have the licence question on the prior formalisation.

## C01 — The description says the contract from Multiquadratic is removed from `SolvingPolynomialEquationsByRadicals`, and the head keeps it

A reader of the description expects that roadmap to lose its `### From [Multiquadratic]` contract and to keep only the first sentence of its Multiquadratic scope bullet. The sentence is "the Tau Ceti entry for `TauCeti.Multiquadratic.sqrtTower` and the contract from Multiquadratic", in the list of what is removed, with "(its first sentence … stays)" just before it.

At this head `TauCetiRoadmap/SolvingPolynomialEquationsByRadicals/README.md` still has `### From [Multiquadratic]` with its entry "Layer 0: multiquadratic fields with radicands in the base field, named in *Scope*; not used" (lines 1104–1106), identical to main, and the scope bullet (lines 894–897) keeps its first sentence and gains a clause: the Checks of 3.2 and 3.3 at `n = 2` (`ℚ(√2, √3)`, degree `4`, group `V₄`) agree with Layer 0 of Multiquadratic. A text that would be right: drop "and the contract from Multiquadratic" from the list of removals, and say that the Multiquadratic scope bullet keeps its first sentence, with a clause on the Checks of 3.2 and 3.3 at `n = 2`, and that the contract from Multiquadratic stays.

## Previous findings

- R01 — repaired: `SolvingPolynomialEquationsByRadicals` at this head goes from Layer 5 to `## Layer 7: densities of factorization patterns`; no `constructib`, `Wantzel` or `totient` remains in its README or `Suggested.lean`, and the nine declarations and six imports are removed.
- C01 — repaired: the description now lists the corrections to 2.1, 2.2, the *Needs:* lines, the Multiquadratic paragraph and the Lean instance, and states the removal of Layer 6 as decided; one clause of it is out of date again (C01 above).

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Ownership of Layers 1–2 | `SolvingPolynomialEquationsByRadicals` at this head against main | README: Layer 6 (132 lines), convention, ownership clause, contract entries of 6.3–6.4, provenance, locators removed; Lean: 9 declarations, 6 imports, 4 `#check`s removed; Layers 0–5, 7 keep ids | one owner | R01 repaired |
| 2.2 `Nat.totient_eq_two_pow_iff` (cited by the ownership clause) | `n = 0, 9, 25, 51` | `0`: `φ = 0`, right side `≥ 1`, both false; `9`: `φ = 6`, false; `25`: `φ = 20`, false; `51 = 3·17`: `φ = 32 = 2⁵`, `s = {3, 17}`, true | holds | none |
| Gauss–Wantzel, geometric form | `n = 0, 3, 51` | `0` excluded by `hn` (`exp 0 = 1` constructible, `φ(0) = 0`); `3 = fermatNumber 0`; `51`: both sides true | holds | none |

The rows for the untouched statements stand as in the previous review, of `9c80e3b`.

- Folder change since `9c80e3b`: 0 lines; the README and `Suggested.lean` of this roadmap are byte-identical to the head the previous review read.
- Source locators checked against the text: none new (no passage changed); the 8 Milne FT locators stand as verified in the previous review.
- Cross-roadmap citations resolved: 1 (Multiquadratic, Layer 0, in `Completed/Multiquadratic/README.md`); this roadmap cites nothing of `SolvingPolynomialEquationsByRadicals`, and no other roadmap on main cites that roadmap's 6.1–6.4.
- Automatic checks: all passed. Dependency check: `depcheck: 39 roadmaps, 124 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/RulerAndCompassConstructions/Suggested.lean`: six `declaration uses 'sorry'` warnings (lines 82, 92, 99, 110, 118, 127), nothing else.
- The head merges with main without conflict. The other open pull request that changes `SolvingPolynomialEquationsByRadicals`, #7045, conflicts with this one in that README; the description states the order (this pull request first, the second rebased).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope; supplier contracts | Multiquadratic, Layer 0 | yes (Completed) | yes: multiquadratic fields with radicands in the base | unchanged passage; boundary only, no *Needs:* edge |

Overlap check: read SolvingPolynomialEquationsByRadicals (at this head, Layer 6 removed), PolynomialGaloisGroupsPartIII (open, #7045) and Multiquadratic (Completed, and its open revision); constructibility is owned by this roadmap alone at this head; Multiquadratic owns fields with radicands in the base, not restated here.

Source independence: changed passages only: none changed, 0 passages compared; as in the previous review, largest share Stewart, 15 of 27 locators, text not readable; arrangement not compared again (no layer added, removed or reordered).

Research link: Gauss–Wantzel is the constructibility part of Gauss's cyclotomy (Disquisitiones Arithmeticae, 1801, last section), the origin of cyclotomic fields; this rests on a source I read, Milne FT, Notes after Remark 5.13, not on the README.

Scope: mainstream mathematics — classical Galois theory; headline targets in Stewart, *Galois Theory*, 4th ed., Chapman and Hall/CRC, 2015, and Escofier, *Galois Theory*, GTM 204, Springer, 2001; publishers verified from the Crossref records of DOIs 10.1201/b18187 and 10.1007/978-1-4613-0191-2. No cited author or repository owner matches CBirkbeck.

## Not verifiable

- Stewart, *Galois Theory*, 4th ed.: every locator (Definitions 7.2, 7.4, 7.6, Theorems 7.7, 7.11–7.14, Theorem 20.1, Proposition 20.4, Definition 20.5, Lemma 20.9, Theorem 20.13), the term "Pythagorean closure", and the claim that the printed Theorem 20.13 leaves out `3`. No legal open copy; only the publisher's record was read.
- Escofier, *Galois Theory*, §5.1 p. 79, §5.5 p. 83, §5.7 p. 85: paywalled; only the catalogue record was read.

## Source issues

- **Misprint** in MilneFT at Theorem 3.24, proof, p. 44: the source writes the smaller field `Eᵢ` as the larger `Eᵢ₋₁` with a square root adjoined; it should be `Eᵢ₋₁ = Eᵢ[√aᵢ]` with `aᵢ ∈ Eᵢ`; affects nothing.
- **Gap** in MilneFT at Theorem 5.12, proof, p. 67: the source applies 1.38 and 3.24, stated for real numbers and subfields of `ℝ`, directly to `ζ = e^{2πi/n}`; it should apply them to `cos(2π/n)` and `ℚ[cos 2π/n]`; affects the proof.

## For the human reviewers

- Decision on Layer 6 of `SolvingPolynomialEquationsByRadicals`: applied at this head. 6.1–6.4 are 1.1, 1.2, 2.1, 2.2 here; the old roadmap loses Layer 6 with its entries and nine declarations, and its other layers keep their numbers.
- Licence: `constructibleField` (body) and `Nat.totient_eq_two_pow_iff` (name, binders `k`, `s`, `m`, statement) agree with lean-POLY, `POLY/Galois/Constructible.lean` (Apache-2.0), which the README's *Prior formalization* section credits.
- Not tested: Stewart (15 of 27 locators) and Escofier could not be read legally, so wording and arrangement were not compared against them.
