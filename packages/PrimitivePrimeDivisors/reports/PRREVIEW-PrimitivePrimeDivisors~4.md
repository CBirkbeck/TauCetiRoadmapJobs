# Review of PrimitivePrimeDivisors (pull request #6541 at 299debf)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 23 changed lines since `b2acf25`. The new §3.5 was checked in full (statement, route, Checks, needs line, the five Mathlib names at the pin, §3.2 and its source locator, the description). The statement is true and its route is sound, but it is one external consumer's hypothesis (odd prime base, exponent at least two, the bound `a + 2` only) and not the statement this roadmap's own §3.2 gives, which is one finding. There are five small corrections and one format note, three of them about untouched text, and two questions for the human reviewers.

## R01 (P2) — §3.5 states one consumer's special case, where §3.2 gives the divisor of the geometric sum for every base with the congruence `r ≡ 1 (mod a + 1)`

A section of this roadmap is read by every later user of primitive prime divisors, and the present form discards what they would need: it keeps `a + 2 ≤ r` and drops the order of `q` modulo `r` (so `a + 1 ∣ r − 1`), it restricts to an odd prime base although nothing in the route uses primality except the last rewriting of the sum as `σ(q^a)`, and it excludes `q = 2` and `a = 1`. The section says where the shape comes from (lines 561–562): "The exact statement is H3 in … OEIS A374464 reduction".

How I know. The route itself (lines 564–569) proves more than is stated: §3.2 at the exponent `a + 1` gives a prime `r` with `orderOf (q : ZMod r) = a + 1`, and the identity `(1 + q + ⋯ + q^a)(q − 1) = q^(a+1) − 1` in the field `ZMod r` with `q ≠ 1` gives `r ∣ 1 + q + ⋯ + q^a` for any natural `q ≥ 2`. Computed instances outside the stated hypotheses: `q = 4`, `a = 2`: the sum is `21 = 3 · 7` and `4` has order `3` modulo `7`; `q = 6`, `a = 2`: `43`, order of `6` is `3`; `q = 2`, `a = 1`: `σ(2) = 3 ≥ 3`; `q = 2`, `a = 5`: `σ(32) = 63 = 3² · 7` and `7 ≥ a + 2 = 7`, so the bound-only statement holds for every prime `q` and `a ≥ 2`, the base two included (checked for `q ∈ {2, 3, 5, 7, 11, 13, 31}`, `1 ≤ a ≤ 12`: the only failures are `a = 1` with `q + 1 ∈ {4, 8, 32}`). The hypothesis "odd" is therefore not needed for the statement as written, and "prime" is needed only for the name `σ`.

The smallest change: state the section at the generality of §3.2. For naturals `q ≥ 2` and `a ≥ 1`, unless `a = 1` and `q + 1` is a power of two or `(q, a) = (2, 5)`, there is a prime `r` with `orderOf (q : ZMod r) = a + 1` and `r ∣ 1 + q + ⋯ + q^a`; hence `a + 1 ∣ r − 1`. Then keep the present sentence as its corollary for a prime `q` (the sum is `σ(q^a)`, and `a + 2 ≤ r`), with `(2, 5)` and `r = 7` as the Check that the bound survives where the order witness does not. The title, the route and the needs line stay as they are.

## C01 — The name `exists_odd_prime_dvd_sigma_prime_pow_ge` is in code font and declared nowhere

In §3.5 (line 560) the name is written like the headline names of §§3.1–3.3, each of which is a declaration of `Suggested.lean`; this one is not there, and it is not in the pinned Tau Ceti or Mathlib either, so a reader who searches for it finds nothing. Either add the declaration at the end of `Suggested.lean` (the statement elaborates under `import Mathlib` as `∃ r, r.Prime ∧ Odd r ∧ r ∣ ArithmeticFunction.sigma 1 (q ^ a) ∧ a + 2 ≤ r` and no single tactic closes it), in the form R01 settles, or write the name in prose as a proposed one.

## C02 — The section's only citation is a file in an external repository, and three sentences narrate the motivation

Lines 561–562 link a Lean file of a third-party repository as the place of "the exact statement"; it is not in the References and supports nothing the derivation from §3.2 does not already give. Lines 569 and 574–575 ("This uses the existing primitive-divisor theorem without a second proof of it"; "The uniform prime-factor bound … in the motivating reduction remains a separate open condition") describe a project outside the roadmap and will not be true or meaningful to a reader a year on. The attribution would sit better as a plain clause without the commit link, or in the pull request's description where it already is; the two narrative sentences can go, and "The result concerns one prime power" says what is needed.

## C03 — The description's "Pinned Tau Ceti order theorem" link is not at the pin

The description links `Zsigmondy.lean` at commit `c363497`; the repository pins Tau Ceti at `f98bd9c`. The theorem meant, `TauCeti.exists_prime_orderOf_eq`, is in that file at the pin. Write "Tau Ceti's order theorem `exists_prime_orderOf_eq`" and link the pinned commit, or drop "Pinned".

## C04 — Untouched text: README lines 152, 229, 254, 272, 284, 415, 684 and two docstrings of `Suggested.lean` give four Birkhoff–Vandiver theorems one page late

In the printed paper Theorem I is stated on p. 173, Theorems II and III on p. 174, Theorem IV on p. 176 and Theorem V on p. 177 (BV1904 lines 241, 269–270, 333, 375; printed page = page marker + 171); the text gives 174, 175, 177, 178. For a separate pull request.

## C05 — Untouched text: README §0.1, line 114, proves the symmetry of `Φ_n(a,b)` by a parenthesis with no route

The palindromic property of `Φ_n` for `n ≥ 2` is used and neither located nor listed in the needs line of §0.1. For a separate pull request: one sentence giving the route (inversion permutes the primitive `n`-th roots of unity).

## N01 — Untouched text: `## Provenance` (README lines 597–603) maps targets to file paths of a third-party repository

Those paths will move; the paragraph "Relation to earlier formalizations" in the scope section already carries the information. For a separate pull request.

## Verified sound

Earlier findings (the previous review read another pull request of this folder and accepted it with three minor notes): page numbers of four Birkhoff–Vandiver theorems, not repaired, untouched (C04); the symmetry route of §0.1, not repaired, untouched (C05); the `## Provenance` section, not repaired, untouched (N01).

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §3.5 as stated: odd prime `q`, `a ≥ 2`, odd prime `r ∣ σ(q^a)`, `a + 2 ≤ r` | `(3,2)`, `(3,3)`, `(5,2)`; `q ∈ {3,5,7,11,13,31}`, `2 ≤ a ≤ 12` | `13` prime, `13 ≥ 4`; `40 = 2³·5`, `5 ≥ 5`; `31`; no failure | true | none |
| §3.5 outside its hypotheses | `(2,1)`, `(2,5)`, `(3,1)`, `(7,1)`, `(31,1)`; `q = 2`, `1 ≤ a ≤ 12` | `3 ≥ 3`; `63 = 3²·7`, `7 ≥ 7`; `4`, `8`, `32` have no odd prime; no failure at `q = 2` | "odd" not needed; `a ≥ 2` needed only when `q + 1 = 2^k` | R01 |
| §3.5 route for non-prime base | `(4,2)`, `(6,2)` | `21 = 3·7`, `4³ = 64 ≡ 1 (mod 7)`, order 3; `43`, `6³ = 216 = 5·43 + 1`, order 3 | route needs no primality | R01 |
| Route step "order `< r`, so `a + 2 ≤ r` and `r` odd" | `ZMod.orderOf_lt : 1 < n → orderOf a < n`; `r ≥ a + 2 ≥ 4` | `a + 1 < r`; a prime `≥ 4` is odd | holds | none |
| Route step "`q − 1` nonzero, so the sum is zero" | order `a + 1 ≥ 3 ≠ 1`; `ZMod r` a field | `q ≠ 1` in `ZMod r`; `geom_sum_mul` at `n = a + 1` gives `S·(q−1) = q^(a+1) − 1 = 0` | holds | none |
| `sigma_one_apply_prime_pow` matches the sum | statement at the pin | `σ 1 (p^i) = Σ_{k < i+1} p^k`, needs `p.Prime` | matches | none |
| §3.2 at `(q, a+1)`, as §3.5 uses it | `a ≥ 3`, `n ≥ 3` from `q ≥ 3` odd prime, `a ≥ 2` | hypotheses `3 ≤ a`, `3 ≤ n` of `exists_prime_orderOf_eq` met | covers the use | none |
| Check `(3,2)` | `1 + 3 + 9`; powers of 3 mod 13 | `13`; `3, 9, 27 ≡ 1` | order 3, true | none |
| Check `(3,3)` | `1 + 3 + 9 + 27`; powers of 3 mod 5 | `40`; `3, 4, 2, 1` | order 4, `r = 5 = a + 2`, true | none |
| Check `(2,5)` | order of 2 modulo 3 and 7 | `2`, `3`; none of order 6 | true as worded (it claims no failure of the bound) | none |

- Source locators checked against the text: 1 (ROITMAN1997 Theorem 3, p. 1914, lines 89–93: bases and exponents greater than one, exceptions `n = 2`, `a = 2^s − 1` and `n = 6`, `a = 2`), the locator §3.2 carries and §3.5 rests on; BV1904 theorem pages for C04 (4 statements).
- Library declarations opened at the pin: `ZMod.orderOf_lt` (`RingTheory/Fintype.lean`), `geom_sum_mul` (`Algebra/Ring/GeomSum.lean`), `ArithmeticFunction.sigma_one_apply_prime_pow` (`NumberTheory/ArithmeticFunction/Misc.lean`), `ZMod.natCast_eq_zero_iff` (`Data/ZMod/Basic.lean`), `pow_orderOf_eq_one` (`GroupTheory/OrderOfElement.lean`); all five elaborate by `#check`. Tau Ceti `exists_prime_orderOf_eq` in `NumberTheory/PrimitivePrimeDivisors/Zsigmondy.lean`.
- Duplication: no declaration or statement on `σ` of a prime power with a primitive divisor in the pinned Mathlib or Tau Ceti (grep of `sigma` under `NumberTheory/PrimitivePrimeDivisors/`, of the proposed name everywhere), none on main or in the open roadmap pull requests (search for the divisor sum, `sigma` of a prime power, the sequence number). §3.1 already records `n < p`; §3.5 adds the divisibility of the geometric sum.
- Record: the README at the merge base has 4 layers; the head keeps all, removes and renumbers nothing; §3.5 follows §3.4 at the end of Layer 3, before `### Examples`. No list line and no contents line added. Nothing changes outside the folder; `Suggested.lean` unchanged (8 declarations, signatures as at the merge base).
- Cross-roadmap citations of the changed section: none (its needs line cites §3.2 and Mathlib only), so no citation table applies.
- Automatic checks at this head: all passed. Dependency check: `depcheck: 35 roadmaps, 132 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: the statement of §3.5 written out under `import Mathlib` elaborates; `first | simp | omega | exact?` does not close it.
- Overlap check: the three closest-roadmap lists are empty for this roadmap; nothing shared. One other open pull request changes the folder (a metadata change); the heads merge cleanly.

Source independence: 3 changed passages only (the statement, the route, the Checks of §3.5) compared with 1 source (ROITMAN1997, Theorem 3 and its proof), none shared; largest share of the changed text's locators: none (the section cites no published source); the arrangement was not compared, since the change adds no layer. The external Lean file the section links was not read.

Research link: The roadmap proves the Bang–Zsigmondy theorem (Zsigmondy 1892; Birkhoff–Vandiver 1904) in Roitman's 1997 order formulation, the standard input for orders of finite linear groups and for Feit's large Zsigmondy primes (Roitman 1997, Theorem 6); rests on the README's summary, consumers section and ROITMAN1997.

## Not verifiable

- The external file linked in §3.5 (a Lean file in a third-party GitHub repository): not a legal source place this review reads from; the claim that the statement is "exactly H3" there was not checked.
- The commit `c363497` of Tau Ceti linked in the description: only the pinned commit is at hand.

## Source issues

- none

## For the human reviewers

- **Scope.** §3.5 (README lines 557–578) exists for a hypothesis of a reduction about OEIS sequence A374464 in an external repository; no refereed source is cited for the statement, which the section derives from §3.2.
- **Licence.** §3.5 says its statement is exactly that of a Lean file in `lefttosolve2/open-math-agents` (README line 562); the file was not read and its licence not checked.
