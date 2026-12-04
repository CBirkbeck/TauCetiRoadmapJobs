# Review of DirichletPadicLFunctions (pull request #3457 at 771f04a)

**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `435268b`: accepted. The one open point of the previous review is repaired: the first Check of §2.6a now names the 167 characters and gives the totals 7515 and 3580, and a fresh exact recomputation over all 21 pairs of prime and modulus reproduces 167 characters, 7515 cases, no failure of integrality or of the congruence, and 3580 failures modulo `p^(r+2)`. There are no findings, no small corrections and no format notes; Young's Theorem 4.1 still could not be read, and one licence question is left for the human reviewers.

## Questions for the author

- §2.6a describes Young's Theorem 4.1 in detail (every prime, primitive χ of non-p-power conductor, `n≡m mod φ(q)p^a`, moduli `p^(a+1)` and `2^(a+3)`, and the k-th difference). The paper is still unreadable from here (the publisher's link in the References returned a server error again), so the hypotheses, the page and the k-th difference clause are unchecked. Is the k-th difference modulus quoted from the theorem as printed?

## Previous findings

- C01 — repaired: "167 characters at 21 pairs of prime and modulus in all, each read in `Z_p[ζ_M]` for M the exponent of `(Z/N)^×` … gave no exception in 7515 cases; modulo `p^(r+2)` it fails in 3580 of them."

## Verified sound

| Statement | Instances | Left side | Right side | Result | Change |
|---|---|---|---|---|---|
| Check of §2.6a, count of characters | characters mod N minus those of p-power conductor, `φ(N) − φ(p^v)`, v the exponent of p in N | p=2: 1+3+2+6+4+7+12+8+24 = 67; p=3: 2+6+10+6+18+14 = 56; p=5: 4+4+4+20 = 32; p=7: 6+6 = 12 | README: 167 at 21 pairs; 9+6+4+2 = 21 | 167, agree | none |
| Check of §2.6a, "no exception in 7515 cases" (`kummerCongruence`, level-N values, twist by ω raised to level N) | all 167 characters, `1≤m<n≤10` (45 pairs), r exact; exact Bernoulli values, roots of unity to 120 p-adic digits | both values integral in 7515 of 7515 (3015, 2520, 1440, 540 by prime) | difference in `p^(r+1)O` in 7515 of 7515 | holds | none |
| Check of §2.6a, "modulo `p^(r+2)` it fails in 3580" | same cases | not in `p^(r+2)O`: p=2: 1600; p=3: 1080; p=5: 630; p=7: 270 | README: 3580 = 1600+1080+630+270 | agree | none |
| "each read in `Z_p[ζ_M]` for M the exponent of `(Z/N)^×`" with the four instances | exponents computed: p=2: 2, 4, 2, 4, 2, 4, 4, 4, 4; p=3: 2, 4, 6, 6, 12, 4; p=5: 4, 4, 4, 20; p=7: 6, 6 | `Z_2[i]` (N=10), `Z_3[i]` (N=15), `Z_3[ζ_6]=Z_3[ζ_3]` (N=21), `Z_5[ζ_20]=Z_5[ζ_5]` since `i ∈ Z_5` (N=75) | README's four instances | agree | none |

The rows of the previous review for untouched statements stand as in that review, of `435268b`.

- Source locators checked against the text: 0. Young, Theorem 4.1, p.283: not readable (below). The changed sentence carries no locator.
- Library declarations opened at the pin: none new; no Lean statement changed. `kummerCongruence` reread against the changed Check: level N with `p ∣ N`, conductor not a power of p, the twist the Teichmüller character raised to level N, as computed.
- Cross-roadmap citations resolved: none changed; the resolver lists none missing.
- Elaboration of `Suggested.lean` at the pins: no error, 23 `sorry` warnings and nothing else.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 22 roadmaps, 100 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Record: against the merge base the pull request adds one heading (`### 2.6a Kummer congruences`) and one declaration (`kummerCongruence`); no layer, id or item removed or retitled; nothing changed outside the folder. Title and description agree with this head: the description gives 167 characters, 7515 cases and 3580 failures, as the README now does.
- Overlap check: read CyclotomicClassGroupsAndStickelberger, EulerSystemsCyclotomicMainConjecture, ColemanPowerSeries, ColemanIntegration, IntegralIwasawaTheory, ArithmeticKTheory (scopes as in the previous review; the change touches no ownership); untwisted Kummer congruences: CyclotomicClassGroupsAndStickelberger §3.1; congruences for characters of non-p-power conductor: this roadmap, no other owner; the other open pull request touching this folder changes references only and merges cleanly.
- Source independence: changed passages only; 1 passage (the first Check of §2.6a) compared with no source text, since it reports the roadmap's own computation and Young's paper was not readable; largest share Rodrigues Jacinto–Williams as in the earlier full review; arrangement not compared, no layer added, removed or reordered.
- Research link: the roadmap realises Dirichlet L-values as moments of p-adic measures and builds Kubota–Leopoldt p-adic L-functions, following Rodrigues Jacinto–Williams (2025), Kubota–Leopoldt (1964), Morita (1975), Gross–Koblitz (1979); §2.6a states the Kummer congruences of Young (2001) on that measure; rests on the README's summary and references.

## Not verifiable

- Young, *Kummer congruences for values of Bernoulli and Euler polynomials*, Theorem 4.1, p.283: the publisher's link returned a server error and no legal copy is cached; hypotheses, page and the k-th difference clause unchecked. The statement of §2.6a does not rest on it (measure argument, recomputed above).
- The Tau Ceti pull requests and the external formalisation named in the description were not opened.

## Source issues

- none

## For the human reviewers

- Licence: the description names an existing formalisation of the conductor-five case in a repository of the author (`FiveFiveBridgeG12.lean`, stated Apache-2.0) and says the specification does not follow it; I did not open it or compare the Lean statement with it.
- Not tested: the reference Young 2001 (Acta Arithmetica, publisher PDF link in the README's References) could not be read; its locator and the README's account of its Theorem 4.1 in §2.6a were not compared with it.
