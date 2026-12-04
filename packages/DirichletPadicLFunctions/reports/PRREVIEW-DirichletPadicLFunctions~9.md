# Review of DirichletPadicLFunctions (pull request #3457 at 0cc453c)

**Verdict:** accepted

**Summary.** An incremental re-review of the 50 lines changed since `ccac8a3`: accepted. The previous small correction is repaired, and the generalisation of §2.6a (any modulus divisible by p, conductor not a power of p, `m≡n mod p^r`, modulus `p^(r+1)`) is sound: the sup-norm bound on the two tests holds at every prime, and an independent exact computation of 5,854 cases at p = 2, 3, 5, 7 found no failure of integrality or of the congruence. `Suggested.lean` elaborates with `sorry` as its only warning. There are two small corrections and one format note, none blocking; Young's Theorem 4.1 could not be read, and one licence question is left for the human reviewers.

## C01 — The second count of the first Check of §2.6a cannot be recomputed from the ranges it gives

A Check is a computation a reader can repeat; "every pair `1≤m<n≤10` (fewer at the larger moduli)" (README line 513) does not say which pairs were dropped at which moduli, so the figures 3809, 1747 and "26 of 50" cannot be reproduced or contradicted. My own run over ranges I fixed (below) agrees in substance: no exception, and failures modulo `p^(r+2)` in roughly half the cases. State the bound on n used at each modulus (or use one bound throughout and restate the three counts), and for "26 of 50" the moduli and pairs taken.

## C02 — The description counts 22 moduli; the README lists 21

"every character of non-p-power conductor at 22 moduli for p = 2, 3, 5, 7" in the description: the Check of §2.6a lists 9 moduli at p=2, 6 at p=3, 4 at p=5 and 2 at p=7, which is 21 pairs (16 distinct moduli). Correct whichever of the two is wrong.

## N01 — The norm bound on the character values is automatic

In `kummerCongruence` the hypothesis `hχ : ∀ a, ‖χ a‖ ≤ 1` (and the README's "χ with values of norm at most 1") holds for every Dirichlet character with values in a normed field: a value is 0 or a root of unity, and the norm is multiplicative. It could be dropped, or kept for symmetry with `existsUnique_tameMeasure`; either is fine.

## Questions for the author

- §2.6a describes Young's Theorem 4.1 as being for "a primitive χ whose conductor is not a power of p, with χ fixed and `n≡m mod φ(q)p^a`". I could not read the paper (the source service does not classify the publisher's host and the DOI page returned an error), so the hypotheses and the page are unchecked. Does the theorem state the modulus of the congruence as `p^(a+1)` with exactly these hypotheses, and does it cover p=2?

## Previous findings

- C01 — repaired: "a complete ultrametric field K of characteristic zero with a bounded `Z`-algebra action, and χ with values of norm at most 1" (README line 507), matching `[Algebra ℚ K]` in the Lean statement.

## Verified sound

| Statement | Instances | Left side | Right side | Result | Change |
|---|---|---|---|---|---|
| `kummerCongruence`, p=2, values in `ℤ[i]` | moduli 6, 10, 12, 20, 24, 30, 40, 48, 80; all χ of non-2-power conductor; `1≤m<n≤8` (≤6 at 80); r exact | both values 2-integral in 1564 of 1564 | `v_2(difference) ≥ r+1` in 1564 of 1564; `< r+2` in 856 | holds; modulus sharp | none |
| same, p=2, values in `ℤ[ζ_3]` | moduli 14, 18, 28, 36 | integral in 840 of 840 | `v_2 ≥ r+1` in 840 of 840; `< r+2` in 432 | holds | none |
| same, p=3, values in `ℤ[ζ_3]` (ramified) | moduli 12, 15, 21, 36, 45, 60; ω = quadratic character mod 3 | integral in 818 of 818 | `v_3 ≥ r+1` in 818 of 818; `< r+2` in 297 | holds | none |
| same, p=3, values in `ℤ[i]` | moduli 15, 30, 39, 48 | integral in 896 of 896 | `v_3 ≥ r+1` in 896 of 896; `< r+2` in 392 | holds | none |
| same, p=5 and 7, χ = quadratic η times `ω^j`, all j | moduli 15, 20, 60, 105 (p=5), 21, 28, 105 (p=7); Teichmüller lifts mod `p^40` | integral in 1736 of 1736 | `v_p ≥ r+1` in 1736 of 1736; `< r+2` in 728 | holds | none |
| explicit: p=2, N=6, η quadratic mod 3, n=5, m=1, r=2 | — | `B_(5,χ)/5 = −34/3` | `B_(1,χ) = −2/3`; difference `−32/3`, `v_2 = 5 ≥ 3` | holds | none |
| explicit: p=3, N=12, conductor 4, n=5, m=2, r=1 | — | `−205` | `B_(2,χω)/2 = 2`; difference `−207`, `v_3 = 2` | holds, exactly `3^(r+1)` | none |
| explicit: p=3, N=45, conductor 45 (values in `ℤ[ζ_3]`), n=4, m=1, r=1 | — | `1618 + 5454ζ` | `−2`; difference `1620 + 5454ζ`, `v_3 = 3` | holds | none |
| explicit: p=2, N=80, conductor 80 (values in `ℤ[i]`), n=6, m=2, r=2 | — | `43894098 + 105559712i` | `18 + 32i`; difference has `v_2 = 6 ≥ 3` | holds | none |
| conductor hypothesis is needed | p=3, N=3, quadratic χ, n=5, m=2, r=1 | `B_(5,χ)/5 = −2/3` | `B_(2,χω)/2 = −1/6`; neither 3-integral, difference `−1/2` | fails without `hcond`; conductor 9, modulus 9: 68 of 140 fail | none |
| sup-norm bound on the tests, odd p | `x∈U`, `p^r ∣ n−m` | `x^(n−m) − ω(x)^(n−m) = ω^(n−m)(⟨x⟩^(n−m) − 1)` | `⟨x⟩ ∈ 1+pℤ_p` gives valuation `≥ r+1` | as the proof says | none |
| sup-norm bound, p=2 | x odd | r=0: `x^k − 1` even; r≥1: `x^(2^r j) − 1` | `x² ≡ 1 mod 8`, so valuation `≥ r+2` | as the proof says | none |
| aside on the sharper dyadic form with `ω₂` | moduli 12, 20, 24, 28, 40; `1≤m<n≤7` | `v_2(difference)` with `ω₂^(n−m)` | `≥ r+2` in 714 of 714 | the aside is true | none |
| `m ≤ n` "loses nothing by symmetry" | swap m and n | statement for `(χ, m, n)` with `m>n` | statement for `(χω^(m−n), n, m)`; same modulus, conductor still not a p-power | equivalent | none |
| degenerate: `n = m`, any r | `p^r ∣ 0` | `B_(n,χ)/n` | `χ·teich'^0 = χ`; difference 0 | holds | none |
| degenerate: `N = p` | conductor of χ is 1 or p | `hcond` at k = 0, 1 | no χ satisfies it | vacuous, as intended (README: conductor not a power of p) | none |
| "Equivalently, χ is `η_p ε`" | `N = D·p^a`, `(ℤ/N)ˣ = (ℤ/D)ˣ × (ℤ/p^a)ˣ` | conductor(χ) = conductor(η)·conductor(ε) | a p-power iff η principal | equivalent | none |
| bound `‖(p:K)‖^(r+1)` | test difference `= p^(r+1)·g`, g integral-valued | value `p^(r+1)·∫g` | norm `≤ ‖p‖_K^(r+1)` by the all-test bound of §2.6 | right bound for general K | none |

The rows of the previous review for untouched statements stand as in that review, of `ccac8a3`.

- Source locators checked against the text: 0 new this round. Kubota–Leopoldt formula (4), p.336, and Satz 5, p.339, are unchanged and were read by the previous review; Young, Theorem 4.1, p.283, could not be read.
- Library declarations opened at the pin: `DirichletCharacter.generalizedBernoulli` (Tau Ceti `NumberTheory/DirichletCharacter/GeneralizedBernoulli.lean`: level-N finite sum, `[CommRing R] [Algebra ℚ R]`); no Kummer congruence for characters in the pinned Tau Ceti (searched by name and object).
- Cross-roadmap citations resolved: CyclotomicClassGroupsAndStickelberger §3.1 on `main` (untwisted congruence and `B_(1,ω^(k−1)) ≡ B_k/k` only; no character of non-p-power conductor); §2.6 of this README has `integralTameCharacterMeasure`, `tameCharacterValue_sub_le` and the twisted interpolation formula the proof uses.
- Elaboration of `Suggested.lean` at the pins: no error, 23 `sorry` warnings and nothing else. A one-tactic probe on `kummerCongruence` (`intros; simp_all`, `rfl`, `simp`) leaves the goal open: not padding.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 22 roadmaps, 100 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Record: against the merge base the pull request adds one heading (`### 2.6a Kummer congruences`) and one declaration (`kummerCongruence`); no layer, id or item removed or retitled; nothing changed outside the folder. Title and description agree with this head except C02.
- Overlap check: read CyclotomicClassGroupsAndStickelberger, EulerSystemsCyclotomicMainConjecture, ColemanPowerSeries, ColemanIntegration, IntegralIwasawaTheory, ArithmeticKTheory (scopes as in the previous review; this round re-read CyclotomicClassGroupsAndStickelberger §3.1 and searched every roadmap for the congruence); untwisted Kummer congruences: CyclotomicClassGroupsAndStickelberger §3.1; congruences for characters of non-p-power conductor: this roadmap, no other owner; the other open pull request touching this folder changes references only and merges cleanly.
- Source independence: changed passages only; 4 passages (the statement paragraph, the proof paragraph, the first Check, the Lean docstring) could be compared with no new source text, since Young's paper was not readable; the sentences resting on Kubota–Leopoldt are unchanged from the previous comparison (none shared); largest share Rodrigues Jacinto–Williams as in the earlier full review; arrangement not compared, no layer added, removed or reordered.
- Research link: the roadmap realises Dirichlet L-values as moments of p-adic measures and builds Kubota–Leopoldt p-adic L-functions, following Rodrigues Jacinto–Williams (2025), Kubota–Leopoldt (1964), Morita (1975), Gross–Koblitz (1979); §2.6a states the Kummer congruences of Young (2001) on that measure; rests on the README's summary and references.

## Not verifiable

- Young, *Kummer congruences for values of Bernoulli and Euler polynomials*, Theorem 4.1, p.283: the source service refused the publisher's host as unclassified and the DOI page returned a server error; hypotheses and page unchecked. The statement of §2.6a does not rest on it (measure argument, recomputed above).
- The exact counts 3809, 1747 and 26 of 50 of the first Check: the ranges are not fully stated (C01).
- The Tau Ceti pull requests and the external formalisation named in the description were not opened.

## Source issues

- none

## For the human reviewers

- Licence: the description names an existing formalisation of the conductor-five case in a repository of the author (`FiveFiveBridgeG12.lean`, stated Apache-2.0) and says the specification does not follow it; I did not open it or compare the Lean statement with it.
- Not tested: the new reference (Young 2001, Acta Arithmetica, publisher PDF link in the README's References) could not be read; its locator and the wording of §2.6a were not compared with it.
