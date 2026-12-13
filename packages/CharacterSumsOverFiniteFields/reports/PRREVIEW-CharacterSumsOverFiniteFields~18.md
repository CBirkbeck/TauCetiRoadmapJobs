# Review of CharacterSumsOverFiniteFields (pull request #3027 at 9b33c79)

**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `61d121e`. The one change is in the `*Needs:*` line of §1.4, which now cites `ClassicalArithmeticCompletion §4.19` by name instead of "the classical arithmetic roadmap 4.19"; it arrived by a merge of `main`, and the cited section exists and states what §1.4 uses. The earlier small correction is repaired: the description now names SieveMethodsAndPrimePatterns §0.10 as a new supplier. Accepted: no finding, no small correction and two format notes carried over, none blocking; nothing is left for a human to decide.

## N01 — The *Needs:* line of 3.1a could name Mathlib's Möbius inversion as well as the Möbius function

The route of 3.1a (README line 637) is Möbius inversion of `∑_{d ∣ n} d·Π_q(d) = q^n`; Mathlib has it as `ArithmeticFunction.sum_eq_iff_sum_mul_moebius_eq` (`Mathlib/NumberTheory/ArithmeticFunction/Moebius.lean`), next to `ArithmeticFunction.moebius`, which the line already names.

## N02 — 3.1a could name the Tau Ceti carrier for the set it counts

The pinned Tau Ceti has `Polynomial.monicIrreduciblesOfDegree` (`TauCeti/RingTheory/Polynomial/Monic/Irreducible.lean`) and the count in degree one, `Polynomial.ncard_monicIrreduciblesOfDegree_one`, which is the `n = 1` Check of 3.1a. Naming the carrier in the *Needs:* line would tell an implementer that `Π_q(n)` is its cardinality and not a new definition.

## Questions for the author

- Is Gauss's formula Proposition 2.1 of Rosen's *Number Theory in Function Fields*, or a corollary of it, and on which page? The citation in 3.1a (line 630) gives only "Chapter 2". I could not open Rosen: the book is behind the publisher's paywall.

## Previous findings

The previous report had no finding (no R item). Its other remarks:

- C01 — repaired: the description now reads "…with SieveMethodsAndPrimePatterns §0.10 (the upper bound) as a new supplier."
- N01 — not repaired: "*Needs:* 3.1; `SieveMethodsAndPrimePatterns` §0.10 (the upper bound, for the two-sided form); Mathlib's `ArithmeticFunction.moebius`." Written again as N01.
- N02 — not repaired: the same line names no Tau Ceti carrier. Written again as N02.

## Verified sound

| Statement | Instances tried | Values computed (README side / independent side) | Result |
|---|---|---|---|
| §1.4 `g(η_p) = ∑_{r mod p} e(r²/p)`, cited to ClassicalArithmeticCompletion §4.19 (iii) | `p = 3`, `p = 5` | `p = 3`: `1 + 2e(1/3) = i√3`; `p = 5`: `1 + 2e(1/5) + 2e(4/5) = 1 + 4cos 72° = √5`; §4.19 (iii): `S_p(1) = gaussSum χ ψ` | agree |
| §1.4 sign `g(η_p) = ε_p √p` from `sum_range_cexp_two_pi_I_sq_div` at `N = p` | `p = 3`, `p = 5` | `(1+i)/2·(1+(−i)³) = (1+i)²/2 = i`; `(1+i)/2·(1+(−i)⁵) = (1+i)(1−i)/2 = 1`; squares `−3 = η(−1)·3`, `5 = η(−1)·5` | holds, consistent with §4.19 (iv) |

All other statements stand as in the previous review, of `61d121e`: `Suggested.lean` is unchanged and the README differs from that head in the one `*Needs:*` line.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 | ClassicalArithmeticCompletion §4.19 | yes, on `main` and at this head (heading "4.19 The quadratic exponential sum `S_p(a)` and its comparison with Mathlib's Gauss sums") | yes: (iii) `S_p(1) = gaussSum χ ψ` for `ψ = ZMod.stdAddChar`, `p` odd; (iv) `S_p(1)² = χ(−1)p` | on `main`; the folder is untouched by this pull request |

- Source locators checked against the text: 0 this round (the changed line carries no source locator; of the seeded sample nothing falls in §1.4).
- Library declarations opened at the pin: 2 (`TauCeti.sum_range_cexp_two_pi_I_sq_div` in `TauCeti/NumberTheory/ModularForms/JacobiTheta/GaussSum.lean`, stated for every `N : ℕ` with value `(1 + I)/2 · (1 + (−I)^N) · √N`; `quadraticExpSum_one_eq_gaussSum` in `TauCeti/NumberTheory/LegendreSymbol/QuadraticChar/GaussSum.lean`).
- Cross-roadmap citations resolved: 1 (ClassicalArithmeticCompletion §4.19).
- Dependency check output: `depcheck: 35 roadmaps, 150 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` (unchanged since `61d121e`): exit 0, 35 warnings, all `declaration uses sorry`; no `#check` comparison needed since no declaration changed.
- Automatic checks: all passed at this head; none set aside.
- The changed line is `main`'s own (it is absent from the pull request's change to this folder against `main`, which is still 52 insertions and 7 deletions: §3.1a and its supplier lines); 8 layers, none removed, retitled or renumbered. Nothing outside roadmap folders differs from `main`. The description's sentence on this folder (§3.1a, the new supplier) agrees with the head.
- Overlap check: read HypergeometricMotives, PaleyGraphsAndCharacterSums, QuadraticCharactersAndReduction; nothing shared. The one other open pull request that changes this folder merges cleanly with this head; the two ids that several pull requests add are in other folders.

Source independence: changed passages only; 1 passage (the `*Needs:*` line of §1.4) compared, with no source text involved; no locator added or changed; arrangement not compared, since the change adds, removes or reorders no layer. Rosen (cited by 3.1a) could not be read, as before.

Research link: 3.1a is the prime polynomial theorem that Bary-Soroker, Koukoulopoulos and Kozma (2023, Proposition 8.1) use in their sieve for the irreducibility of random polynomials; the roadmap's Weil, Kloosterman and Gross–Koblitz layers rest on Weil (1948), Schmidt (1973) and Gross–Koblitz (1979), as its References give them. Rests on the README and bsk2023 p. 39.

## Not verifiable

- Rosen, *Number Theory in Function Fields*, Chapter 2 (Gauss's formula, 3.1a): Springer GTM 210, paywalled; the locator was not checked against the text.

## Source issues

- none

## For the human reviewers

- none
