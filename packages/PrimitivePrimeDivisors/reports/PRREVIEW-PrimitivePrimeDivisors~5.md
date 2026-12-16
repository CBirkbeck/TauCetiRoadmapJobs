# Review of PrimitivePrimeDivisors (pull request #6541 at c7c60bb)

**Verdict:** accepted

**Summary.** An incremental re-review of the 48 lines changed since `299debf`, all in §3.5. The section now states the geometric-sum divisor at the generality of §3.2 (any base `q ≥ 2`, the order `a + 1`, the congruence, the two exceptions) with the divisor-sum bound as a corollary, which repairs the one finding of the previous review; the statement, its route, its four Checks and its five Mathlib names were recomputed and hold. No finding remains. There are three small corrections and two format notes, none blocking, two of them about text this pull request does not touch; one question of scope is left for the human reviewers.

## C01 — The supplier contracts do not list two Mathlib declarations that §3.5 consumes

The needs line of §3.5 (lines 581–582) names `geom_sum_mul` and `ArithmeticFunction.sigma_one_apply_prime_pow`; the list under `### From Mathlib` in `## Exact supplier contracts` has neither (the other three names of the line are there, lines 671–674), so the contracts no longer say everything the roadmap takes from Mathlib. Both exist at the pin (`Mathlib/Algebra/Ring/GeomSum.lean`, `Mathlib/NumberTheory/ArithmeticFunction/Misc.lean`). Add the two names to that list.

## C02 — Untouched text: README lines 152, 230, 254, 272, 284, 415, 688 and two docstrings of `Suggested.lean` give four Birkhoff–Vandiver theorems one page late

In the printed paper Theorem I is stated on p. 173, Theorems II and III on p. 174, Theorem IV on p. 176 and Theorem V on p. 177 (BV1904 lines 241, 269–270, 333, 375; printed page = page marker + 171); the text gives 174, 175, 177, 178. For a separate pull request.

## C03 — Untouched text: README §0.1, line 114, proves the symmetry of `Φ_n(a,b)` by a parenthesis with no route

The palindromic property of `Φ_n` for `n ≥ 2` is used and neither located nor listed in the needs line of §0.1. For a separate pull request: one sentence giving the route (inversion permutes the primitive `n`-th roots of unity).

## N01 — The two proposed names of §3.5 are in code font and declared nowhere

Lines 562 and 572 now say that the names are proposals, which is enough for a reader. Both statements elaborate against the pinned Mathlib (the first as `∃ r, r.Prime ∧ orderOf (q : ZMod r) = a + 1 ∧ r ∣ ∑ i ∈ Finset.range (a + 1), q ^ i` under the four hypotheses) and no single tactic closes either, so they could be added at the end of `Suggested.lean` if the author wants them tested; otherwise the names would read better without code font. Line 564 is 132 characters long.

## N02 — Untouched text: `## Provenance` (README lines 601–607) maps targets to file paths of a third-party repository

Those paths will move; the paragraph "Relation to earlier formalizations" in the scope section already carries the information. For a separate pull request.

## Previous findings

- R01 — repaired: "For natural `q ≥ 2` and `a ≥ 1`, exclude `a = 1` with `q + 1` a power of two and the pair `(q, a) = (2, 5)` … `q` has order `a + 1` in `ZMod r`".
- C01 — repaired: "We propose the name `exists_prime_orderOf_eq_and_dvd_geom_sum`"; "The proposed name for this corollary is `exists_odd_prime_dvd_sigma_prime_pow_ge`" (N01 for the form).
- C02 — repaired: the external link and the two narrative sentences are gone; the route cites "(Roitman 1997, Theorem 3, p. 1914)".
- C03 — repaired: the description now links `Zsigmondy.lean` at the pinned commit `f98bd9c`, lines 280–286, which are `exists_prime_orderOf_eq_iff` there.
- C04 — not repaired, untouched text: the page numbers stand (C02 of this report).
- C05 — not repaired, untouched text: the parenthesis of §0.1 stands (C03 of this report).
- N01 — not repaired, untouched text: `## Provenance` stands (N02 of this report).

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §3.5 main statement: prime `r`, order of `q` is `a + 1`, `r ∣ 1 + q + ⋯ + q^a` | all `2 ≤ q < 40`, `1 ≤ a ≤ 8` with sum `≤ 10^11` (286 pairs), both directions | a prime of order `a + 1` divides the sum exactly when the pair is not excluded; no mismatch | true; the exceptions are exact | none |
| §3.5 exceptions | `(3,1)`, `(7,1)`, `(2,5)`, `(2,1)` | `4 = 2²`, order of `3` mod `2` is `1`; `8`; `63 = 3²·7`, orders `2`, `3`; `3`, order `2` (`2 + 1 = 3` no power of two) | excluded pairs fail, `(2,1)` rightly kept | none |
| "`a + 1 ∣ r − 1`, in particular `r ≥ a + 2`" | the 286 pairs; `ZMod.orderOf_dvd_card_sub_one` (needs `q ≠ 0` in `ZMod r`) | every witness `r` has `r ≡ 1 (mod a + 1)`; order `a + 1 ≠ 0` gives `q ≠ 0` since `orderOf 0 = 0` | holds | none |
| Route: §3.2 at exponent `n = a + 1` | §3.2 hypotheses `a ≥ 2`, `n ≥ 2`, not (`n = 2`, base `+ 1 = 2^k`), not `(2, 6)` | `q ≥ 2`, `a + 1 ≥ 2`; the exclusions of §3.5 are these with `n = a + 1` | covers the use | none |
| Route: "`q − 1` nonzero", then `geom_sum_mul` | order `≥ 2`, `orderOf 1 = 1`; `geom_sum_mul x n : (∑ i < n, x^i)(x − 1) = x^n − 1` at `n = a + 1` | `S·(q − 1) = 0` in the field `ZMod r`, `q − 1 ≠ 0`, so `S = 0`; `ZMod.natCast_eq_zero_iff` gives `r ∣ S` | holds | none |
| Corollary: prime `q`, `a ≥ 2`, odd prime `r ∣ σ(q^a)`, `r ≥ a + 2` | primes `q < 40`, `2 ≤ a ≤ 8`; `(2,2)`, `(2,5)` | no failure; `σ(4) = 7 ≥ 4`; `σ(32) = 63`, `7 ≥ 7`; `r ≥ 4` prime is odd | true; `(2,5)` handled apart as the text says | none |
| Check `(4,2)` | `1 + 4 + 16`; powers of `4` mod `7` | `21 = 3·7`; `4, 2, 1` | order `3`, true | none |
| Check `(2,1)` | `1 + 2`; `2` mod `3` | `3`; `2, 1` | order `2`, true | none |
| Check `(3,1)` | `1 + 3`; `3` mod `2` | `4 = 2²`; `3 ≡ 1` | order `1`, true | none |
| Check `(2,5)` | `63`; powers of `2` mod `7` | `3²·7`; `2, 4, 1`; `a + 2 = 7` | order `3`, bound met, true | none |

The rows of the previous review for untouched statements stand as in the previous review, of `299debf`.

- Source locators checked against the text: 1 (ROITMAN1997 Theorem 3, p. 1914, lines 89–93: base and exponent greater than one, exceptions `n = 2` with `a = 2^s − 1` and `(a, n) = (2, 6)`), the locator the changed route cites.
- Library declarations opened at the pin: `ZMod.orderOf_dvd_card_sub_one` (`Mathlib/FieldTheory/Finite/Basic.lean`), `pow_orderOf_eq_one`, `geom_sum_mul`, `ZMod.natCast_eq_zero_iff`, `ArithmeticFunction.sigma_one_apply_prime_pow` (all five by `#check`); Tau Ceti `exists_prime_orderOf_eq_iff` (`TauCeti/NumberTheory/PrimitivePrimeDivisors/Zsigmondy.lean`), which is §3.2 at `a ≥ 2`, `n ≥ 2`.
- Duplication: no statement on a prime of given order dividing a geometric sum, or on `σ` of a prime power, in the pinned Tau Ceti (`NumberTheory/PrimitivePrimeDivisors/`, `Algebra/Ring/GeomSum.lean`) or Mathlib under either proposed name.
- Record: 4 layers at the merge base, all kept; §3.5 is the only heading added, at the end of Layer 3 before `### Examples`. `Suggested.lean` unchanged; nothing changes outside the folder.
- Cross-roadmap citations of the changed section: none (its needs line cites §3.2 and Mathlib only), so no citation table applies.
- Automatic checks at this head: all passed. Dependency check: `depcheck: 36 roadmaps, 137 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `Suggested.lean` elaborates with `sorry` the only warning; both statements of §3.5 written out under `import Mathlib` elaborate, and `first | simp | omega | exact?` closes neither.
- Pull request text: the title and the description agree with the head (a new §3.5 on a roadmap on main, the general statement, the corollary, the `(2, 5)` case, no declaration added).

Overlap check: the three closest-roadmap lists are empty for this roadmap; nothing shared. One other open pull request changes the folder (a metadata change); the heads merge cleanly.

Source independence: changed passages only: 3 passages (the statement, the route, the corollary of §3.5) compared with 1 source (ROITMAN1997, Theorem 3 and its proof), none shared; the changed text has one locator, to ROITMAN1997; the arrangement was not compared, since the change adds no layer.

Research link: The roadmap proves the Bang–Zsigmondy theorem (Zsigmondy 1892; Birkhoff–Vandiver 1904) in Roitman's 1997 order formulation, the standard input for orders of finite linear groups and for Feit's large Zsigmondy primes (Roitman 1997, Theorem 6); rests on the README's summary, consumers section and ROITMAN1997.

## Not verifiable

- The external Lean file and licence file the description links (a third-party GitHub repository): not read; the description's claims that hypothesis H3 there is the odd-prime case of the corollary, and that the file is Apache-2.0, were not checked.

## Source issues

- none

## For the human reviewers

- **Scope.** The corollary of §3.5 on `σ(q^a)` (README lines 569–572) has no refereed source; the description gives as its motive a hypothesis of a reduction about OEIS A374464 in an external repository. The general statement rests on ROITMAN1997 Theorem 3.
