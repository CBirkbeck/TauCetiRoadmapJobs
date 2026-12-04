# Review of DirichletPadicLFunctions (pull request #3457 at 435268b)

**Verdict:** accepted

**Summary.** An incremental re-review of the 8 lines changed since `0cc453c`: accepted. Dropping the norm hypothesis on the character values from `kummerCongruence` is sound (the values are 0 or roots of unity), and an independent exact recomputation of the Check of §2.6a found integrality and the congruence in all 7,515 cases over every character at the 21 listed pairs, and reproduced the three counts for the excluded characters exactly. There is one small correction (the totals 5265 and 2410 count a subset of the characters that the text does not name) and no format note; Young's Theorem 4.1 still could not be read, and one licence question is left for the human reviewers.

## C01 — The totals 5265 and 2410 in the first Check of §2.6a count 117 of the 167 characters, and the text says "every character"

A reader who repeats the computation as worded ("every pair `1≤m<n≤10` … and every character of non-p-power conductor at the moduli …", README line 513) gets other figures. Over all characters of non-p-power conductor at the 21 pairs there are 167 characters and `45 × 167 = 7515` cases; none fails, and 3580 fail modulo `p^(r+2)`. The figures 5265 = `45 × 117` and 2410 are reproduced exactly when one keeps only the characters whose values lie in `Z_p[ζ]`, with ζ a root of unity of the p-power order allowed by the p-part of the modulus (`Z_2` at the 2-parts 2, 4, 8 and `Z_2[i]` at 16; `Z_3` at 3 and `Z_3[ζ_3]` at 9; all characters at p = 5, 7). That drops, for example, the characters of order 4 modulo 5 at p = 2, N = 10, and those with values in `Z_3[i]` at N = 15, 45, 60. Either say which characters are taken ("every character of non-p-power conductor with values in …, 117 in all") or give the figures for all of them (7515 cases, 3580 failing modulo `p^(r+2)`). The same sentence of the description ("5265 cases with no exception; modulo `p^(r+2)` it fails in 2410") follows the README. The three counts for the excluded characters (185 of 315, 110 of 225, 215 of 855) are reproduced as stated.

## Questions for the author

- §2.6a now describes Young's Theorem 4.1 in detail (every prime, primitive χ of non-p-power conductor, `n≡m mod φ(q)p^a`, moduli `p^(a+1)` and `2^(a+3)`, and the k-th difference). The paper is still unreadable from here (the publisher's page returned a server error), so the hypotheses, the page and the k-th difference clause are unchecked. The first-difference congruences as described do hold on my sample (see the table). Is the k-th difference modulus quoted from the theorem as printed?

## Previous findings

- C01 — partly repaired: "every pair `1≤m<n≤10` with `r` the exact power of p in `n−m`" and the excluded moduli 16, 9, 25 are now stated and reproduce; the totals 5265 and 2410 are of an unnamed subset (C01 above).
- C02 — repaired: the description says "21 pairs of prime and modulus (9 moduli for p = 2, 6 for p = 3, 4 for p = 5, 2 for p = 7 …)", as the README lists.
- N01 — repaired: `hχ` is gone from `kummerCongruence`; README: "The values of χ are 0 or roots of unity, so they have norm at most 1 and need no hypothesis."

## Verified sound

| Statement | Instances | Left side | Right side | Result | Change |
|---|---|---|---|---|---|
| `kummerCongruence` without `hχ` | unit a mod N: `χ(a)^φ(N) = 1`; non-unit: `χ(a) = 0` | `‖χ a‖^φ(N) = 1`, so `‖χ a‖ = 1` | 0 otherwise | hypothesis was automatic; statement unchanged in content | none |
| `kummerCongruence`, p=2, all 67 characters, values in `ℤ_2[i]` | moduli 6, 10, 12, 20, 24, 30, 40, 48, 80; `1≤m<n≤10`, r exact | both values integral in 3015 of 3015 | difference in `2^(r+1)O` in 3015 of 3015; not in `2^(r+2)O` in 1600 | holds | none |
| same, p=3, all 56 characters, values in `ℤ_3[i, ζ_3]` | moduli 12, 15, 21, 36, 45, 60 | integral in 2520 of 2520 | in `3^(r+1)O` in 2520; not in `3^(r+2)O` in 1080 | holds | none |
| same, p=5 (32 characters, `ℤ_5[ζ_5]`) and p=7 (12 characters) | moduli 15, 20, 30, 75; 21, 28 | integral in 1440 and 540 | in `p^(r+1)O` in all; not in `p^(r+2)O` in 630 and 270 | holds | none |
| Check totals "5265 … 2410" | all characters: 7515 cases, 3580 fail mod `p^(r+2)` | subset with values in `Z_p[ζ_(p^j)]` of the p-part: 117 characters, 5265 cases | 1150 + 360 + 630 + 270 = 2410 failures | reproduced only for the subset | C01 |
| Check, excluded characters of p-power conductor | moduli 16 (7 characters), 9 (5), 25 (19); 45 pairs each | failures (non-integral or not congruent): 185 of 315, 110 of 225, 215 of 855 | README: 185 of 315, 110 of 225, 215 of 855 | agree | none |
| Check, `B_(2,ψ)/2 = 2/5`, ψ even quadratic of conductor 5 | `5·Σψ(a)(a²/25 − a/5 + 1/6)` | `(1−4−9+16)/5 − 0 = 4/5`, halved `2/5` | README `2/5` | agree | none |
| README's account of Young at p=2 (first difference) | `n≡m mod 2^(a+1)`, i.e. `n−m` even, `r=a+1` | level-N values, p=2, 20 pairs with `n−m` even per character | difference in `2^(r+2)O = 2^(a+3)O` for all 67 characters (the 1600 failures are exactly the 25 odd pairs of 64 characters) | consistent | none |
| README's account of Young at odd p (first difference) | `n≡m mod (p−1)p^a`: `ω^(n−m)=1`, `r≥a` | Euler-factored values = level-`pf` values | modulus `p^(a+1)` is the case of the target with trivial twist | consistent | none |

The rows of the previous review for untouched statements stand as in that review, of `0cc453c`.

- Source locators checked against the text: 0. Young, Theorem 4.1, p.283: not readable (below).
- Library declarations opened at the pin: none new; the statement uses only `DirichletCharacter.conductor`, `changeLevel`, `ringHomComp` and Tau Ceti `DirichletCharacter.generalizedBernoulli`, as at the previous review.
- Cross-roadmap citations resolved: none changed.
- Elaboration of `Suggested.lean` at the pins: no error, 23 `sorry` warnings and nothing else. The signature of `kummerCongruence` carries all its binders explicitly.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 22 roadmaps, 100 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Record: against the merge base the pull request adds one heading (`### 2.6a Kummer congruences`) and one declaration (`kummerCongruence`); no layer, id or item removed or retitled; nothing changed outside the folder. Title and description agree with this head, except the totals of C01.
- Overlap check: read CyclotomicClassGroupsAndStickelberger, EulerSystemsCyclotomicMainConjecture, ColemanPowerSeries, ColemanIntegration, IntegralIwasawaTheory, ArithmeticKTheory (scopes as in the previous review; the change touches no ownership); untwisted Kummer congruences: CyclotomicClassGroupsAndStickelberger §3.1; congruences for characters of non-p-power conductor: this roadmap, no other owner; the other open pull request touching this folder changes references only and merges cleanly.
- Source independence: changed passages only; 3 passages (the coefficient sentence, the sentence on Young's theorem, the first Check) could be compared with no source text, since Young's paper was not readable; largest share Rodrigues Jacinto–Williams as in the earlier full review; arrangement not compared, no layer added, removed or reordered.
- Research link: the roadmap realises Dirichlet L-values as moments of p-adic measures and builds Kubota–Leopoldt p-adic L-functions, following Rodrigues Jacinto–Williams (2025), Kubota–Leopoldt (1964), Morita (1975), Gross–Koblitz (1979); §2.6a states the Kummer congruences of Young (2001) on that measure; rests on the README's summary and references.

## Not verifiable

- Young, *Kummer congruences for values of Bernoulli and Euler polynomials*, Theorem 4.1, p.283: the DOI page returned a server error and no legal copy is cached; hypotheses, page and the k-th difference clause unchecked. The statement of §2.6a does not rest on it (measure argument, recomputed above).
- The Tau Ceti pull requests and the external formalisation named in the description were not opened.

## Source issues

- none

## For the human reviewers

- Licence: the description names an existing formalisation of the conductor-five case in a repository of the author (`FiveFiveBridgeG12.lean`, stated Apache-2.0) and says the specification does not follow it; I did not open it or compare the Lean statement with it.
- Not tested: the reference Young 2001 (Acta Arithmetica, publisher PDF link in the README's References) could not be read; its locator and the README's account of its Theorem 4.1 in §2.6a were not compared with it.
