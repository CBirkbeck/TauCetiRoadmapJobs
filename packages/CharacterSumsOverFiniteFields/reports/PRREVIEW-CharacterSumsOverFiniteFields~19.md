# Review of CharacterSumsOverFiniteFields (pull request #3027 at 7a67de5)

**Verdict:** accepted

**Summary.** An incremental re-review of the 53 lines changed since `9b33c79`. All of them are in the generated `PROGRESS.md` and `STATUS.md`, which arrived by a merge of `main` and are identical to `main`'s; `README.md` and `Suggested.lean` are unchanged, and the pull request's own change to this folder is still §3.1a with its supplier lines. Accepted: no finding, no small correction and two format notes carried over, none blocking; nothing is left for a human to decide.

## N01 — The *Needs:* line of 3.1a could name Mathlib's Möbius inversion as well as the Möbius function

The route of 3.1a (README line 637) is Möbius inversion of `∑_{d ∣ n} d·Π_q(d) = q^n`; Mathlib has it as `ArithmeticFunction.sum_eq_iff_sum_mul_moebius_eq` (`Mathlib/NumberTheory/ArithmeticFunction/Moebius.lean`), next to `ArithmeticFunction.moebius`, which the line already names.

## N02 — 3.1a could name the Tau Ceti carrier for the set it counts

The pinned Tau Ceti has `Polynomial.monicIrreduciblesOfDegree` (`TauCeti/RingTheory/Polynomial/Monic/Irreducible.lean`) and the count in degree one, `Polynomial.ncard_monicIrreduciblesOfDegree_one`, which is the `n = 1` Check of 3.1a. Naming the carrier in the *Needs:* line would tell an implementer that `Π_q(n)` is its cardinality and not a new definition.

## Questions for the author

- Is Gauss's formula Proposition 2.1 of Rosen's *Number Theory in Function Fields*, or a corollary of it, and on which page? The citation in 3.1a (line 630) gives only "Chapter 2". I could not open Rosen: the book is behind the publisher's paywall.

## Previous findings

The previous report had no finding (no R item) and no small correction. Its other remarks:

- N01 — not repaired: "*Needs:* 3.1; `SieveMethodsAndPrimePatterns` §0.10 (the upper bound, for the two-sided form); Mathlib's `ArithmeticFunction.moebius`." Written again as N01.
- N02 — not repaired: the same line names no Tau Ceti carrier. Written again as N02.

## Verified sound

The diff changes no statement; the rows are for statements the changed status text cites.

| Statement | Instances tried | Values computed (README side / independent side) | Result |
|---|---|---|---|
| §4.7 `|∑_x χ(f(x))| ≤ (m − 1)√q`, `χ ≠ 1` of order `d`, `f` not `c h^d` | `q = 5`, `χ` quadratic, `f = x(x − 1)`; `q = 3`, `f = x² + 1`; `m = 1`, `f = x` | `0 + 0 − 1 + 1 − 1 = −1`, bound `√5 ≈ 2.24`; `1 − 1 − 1 = −1`, bound `√3 ≈ 1.73`; `∑ χ(x) = 0`, bound `0` | holds, sharp at `m = 1` |
| §2.5 sign of `a`: `φ_2(1) = −2a` for `p = a² + b²`, `a ≡ 1 (mod 4)` | `p = 5`; `p = 13` | `p = 5`: terms `−1, 0, 0, −1`, sum `−2 = −2·1`; `p = 13`: `2(−1 + 1 + 1 + 1 + 0 + 1) = 6 = −2·(−3)`, `−3 ≡ 1 (mod 4)` | agree with the Checks of 2.5 |
| §3.1a upper bound from SieveMethodsAndPrimePatterns §0.10 | `q = 2`, `n = 4` | `4·Π_2(4) = 16 − 4 = 12 ≤ 16`; lower bound `16 − 2·4 = 8 ≤ 12` | holds |

All other statements stand as in the previous review, of `9b33c79`: `README.md` and `Suggested.lean` do not differ from that head.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.1a | SieveMethodsAndPrimePatterns §0.10 | yes, at this head (item "Finite-field irreducible counts for the vector sieve") | yes: `jΠ_q(j) ≤ q^j` for every finite field and `j ≥ 1` | on `main`; that README is unchanged since `9b33c79` |
| 1.4 | ClassicalArithmeticCompletion §4.19 | yes, at this head | yes, as in the previous review | on `main`; that README is unchanged since `9b33c79` |

- Source locators checked against the text: 0 this round (the changed files carry no source locator; no target of the seeded sample falls in a changed passage).
- Library declarations opened at the pin: 0 new. The declarations the new status text links (`MulChar.norm_sum_apply_eval_le`, `TauCeti.jacobsthalPhi_two_one`, `MulChar.normWeight`) are absent from Tau Ceti at the pin `f98bd9c` (no `NumberTheory/MulChar/WeilBound.lean`, no `Jacobsthal/Sign.lean`), so no statement of `Suggested.lean` is proved at the pin by them; the pins are unchanged since `9b33c79`.
- Cross-roadmap citations resolved: 2 (above); FiniteReductiveGroups cites §3.1a in four places, and the section is there.
- Dependency check output: `depcheck: 29 roadmaps, 126 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: exit 0, 35 warnings, all `declaration uses sorry`; no `#check` comparison needed since no declaration changed.
- Automatic checks: all passed at this head; none set aside.
- The folder against `main`: `README.md` only, 52 insertions and 7 deletions (§3.1a and its supplier lines); `PROGRESS.md` and `STATUS.md` equal `main`'s; 8 layers, none removed, retitled or renumbered. Nothing outside roadmap folders differs from `main`. The description's sentence on this folder ("gains §3.1a … with SieveMethodsAndPrimePatterns §0.10 (the upper bound) as a new supplier") agrees with the head.
- Overlap check: read HypergeometricMotives, PaleyGraphsAndCharacterSums, QuadraticCharactersAndReduction; nothing shared. Their READMEs are unchanged since `9b33c79`; the one other open pull request that changes this folder merges cleanly with this head; the two ids that several pull requests add are in other folders.

Source independence: changed passages only; 0 passages compared, since the change is confined to the generated progress and status files, which cite no source and are `main`'s text; no locator added or changed; arrangement not compared, since the change adds, removes or reorders no layer. Rosen (cited by 3.1a) could not be read, as before.

Research link: 3.1a is the prime polynomial theorem that Bary-Soroker, Koukoulopoulos and Kozma (2023, Proposition 8.1) use in their sieve for the irreducibility of random polynomials; the roadmap's Weil, Kloosterman and Gross–Koblitz layers rest on Weil (1948), Schmidt (1973) and Gross–Koblitz (1979), as its References give them. Rests on the README and bsk2023 p. 39.

## Not verifiable

- Rosen, *Number Theory in Function Fields*, Chapter 2 (Gauss's formula, 3.1a): Springer GTM 210, paywalled; the locator was not checked against the text.

## Source issues

- none

## For the human reviewers

- none
