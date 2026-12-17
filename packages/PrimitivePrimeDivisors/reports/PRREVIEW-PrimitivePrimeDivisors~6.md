# Review of PrimitivePrimeDivisors (pull request #6541 at c0882c6)

**Verdict:** accepted

**Summary.** An incremental re-review of the 3 lines changed since `c7c60bb`: one new entry under `### From Mathlib` in the supplier contracts, listing the two Mathlib declarations that §3.5 consumes. Both names, both file paths and the statements they stand for were checked at the pin and are right, which repairs the one small correction of the previous review that concerned this pull request's own text. No finding remains. Two small corrections and two format notes are carried over, none blocking, three of them about text this pull request does not touch; one question of scope is left for the human reviewers.

## C01 — Untouched text: README lines 152, 230, 254, 272, 284, 415, 691 and two docstrings of `Suggested.lean` give four Birkhoff–Vandiver theorems one page late

In the printed paper Theorem I is stated on p. 173, Theorems II and III on p. 174, Theorem IV on p. 176 and Theorem V on p. 177 (BV1904 lines 241, 269–270, 333, 375; printed page = page marker + 171); the text gives 174, 175, 177, 178. For a separate pull request.

## C02 — Untouched text: README §0.1, line 114, proves the symmetry of `Φ_n(a,b)` by a parenthesis with no route

The palindromic property of `Φ_n` for `n ≥ 2` is used and neither located nor listed in the needs line of §0.1. For a separate pull request: one sentence giving the route (inversion permutes the primitive `n`-th roots of unity).

## N01 — The two proposed names of §3.5 are in code font and declared nowhere

Lines 562 and 572 say that the names are proposals, which is enough for a reader. Both statements elaborate against the pinned Mathlib and no single tactic closes either, so they could be added at the end of `Suggested.lean` if the author wants them tested; otherwise the names would read better without code font. Line 564 is 132 characters long.

## N02 — Untouched text: `## Provenance` (README lines 601–607) maps targets to file paths of a third-party repository

Those paths will move; the paragraph "Relation to earlier formalizations" in the scope section already carries the information. For a separate pull request.

## Previous findings

- C01 — repaired: "*Geometric sums and divisor sums* (`Algebra/Ring/GeomSum.lean`, `NumberTheory/ArithmeticFunction/Misc.lean`): `geom_sum_mul` and `ArithmeticFunction.sigma_one_apply_prime_pow`."
- C02 — not repaired, untouched text: the page numbers stand (C01 of this report).
- C03 — not repaired, untouched text: the parenthesis of §0.1 stands (C02 of this report).
- N01 — not repaired: the two proposed names stand in code font, line 564 is still 132 characters (N01 of this report).
- N02 — not repaired, untouched text: `## Provenance` stands (N02 of this report).

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| New contract entry: `geom_sum_mul`, in `Algebra/Ring/GeomSum.lean` | elaborated type at the pin; `x = 4`, `n = 3` in `ℤ` | `(∑ i < n, x^i)·(x − 1) = x^n − 1` over any ring; `21·3 = 63 = 64 − 1`, closed by the lemma | the identity §3.5's route uses, at `n = a + 1` | none |
| New contract entry: `ArithmeticFunction.sigma_one_apply_prime_pow`, in `NumberTheory/ArithmeticFunction/Misc.lean` | elaborated type at the pin; `p = 2`, `i = 5` | `σ₁(p^i) = ∑ k < i + 1, p^k` for prime `p`; `σ(32) = 1+2+4+8+16+32 = 63`, closed by rewriting and `decide` | the prime-power formula §3.5's corollary uses | none |
| §3.5 needs line against the contract list | the five Mathlib names of lines 581–582 | `pow_orderOf_eq_one`, `ZMod.natCast_eq_zero_iff`, `ZMod.orderOf_dvd_card_sub_one` in the finite-fields entry; the other two in the new entry | all five listed | none |

The rows of the previous review for untouched statements stand as in the previous review, of `c7c60bb`.

- Source locators checked against the text: 0 new (the diff adds none); the seeded sample does not fall in the changed lines.
- Library declarations opened at the pin: 2 (`geom_sum_mul` in `Mathlib/Algebra/Ring/GeomSum.lean`; `ArithmeticFunction.sigma_one_apply_prime_pow` in `Mathlib/NumberTheory/ArithmeticFunction/Misc.lean`), both by `#check` and one numerical instance each.
- Cross-roadmap citations of the changed passage: none (it names Mathlib only), so no citation table applies.
- Record: 4 layers at the merge base, all kept; §3.5 the only heading added; `Suggested.lean` unchanged; nothing changes outside the folder.
- Automatic checks at this head: all passed (only the note on the bare `import Mathlib`). Dependency check: `depcheck: 40 roadmaps, 149 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `Suggested.lean` elaborates with `sorry` the only warning (7 declarations).
- Pull request text: the title and the description agree with the head (a new §3.5 on a roadmap on main, the general statement, the corollary, the `(2, 5)` case, no declaration added; the supplier-contract change is mentioned).

Overlap check: the three closest-roadmap lists are empty for this roadmap; nothing shared. One other open pull request changes the folder (a metadata change); the heads merge cleanly.

Source independence: changed passages only: 1 passage (the new contract entry, a list of two library names and their files) compared with 0 sources, since it cites none; nothing shared; the arrangement was not compared, since the change adds no layer.

Research link: The roadmap proves the Bang–Zsigmondy theorem (Zsigmondy 1892; Birkhoff–Vandiver 1904) in Roitman's 1997 order formulation, the standard input for orders of finite linear groups and for Feit's large Zsigmondy primes (Roitman 1997, Theorem 6); rests on the README's summary, consumers section and ROITMAN1997.

## Not verifiable

- The external Lean file and licence file the description links (a third-party GitHub repository): not read; the description's claims that hypothesis H3 there is the odd-prime case of the corollary, and that the file is Apache-2.0, were not checked.

## Source issues

- none

## For the human reviewers

- **Scope.** The corollary of §3.5 on `σ(q^a)` (README lines 569–572) has no refereed source; the description gives as its motive a hypothesis of a reduction about OEIS A374464 in an external repository. The general statement rests on ROITMAN1997 Theorem 3.
