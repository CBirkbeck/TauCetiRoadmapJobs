# Review of CharacterSumsOverFiniteFields (pull request #3027 at 61d121e)

**Verdict:** accepted

**Summary.** An incremental re-review of the 80 lines changed since `c832fa9`. The only change to the roadmap's text is in §1.5, where the clause "nothing from Layer 2 is needed" now stands before the `*Needs:*` line instead of inside it; it arrived by a merge of `main`, as did the generated `PROGRESS.md` and `STATUS.md`, and the pull request's own change to this folder (§3.1a and its supplier lines) is line for line what the previous review read. The moved clause is true and the identities of §1.5 it sits in were recomputed. Accepted: no finding, one small correction (the description still does not name the new supplier) and two format notes, none blocking; nothing is left for a human to decide.

## C01 — The description does not say that CharacterSumsOverFiniteFields gains SieveMethodsAndPrimePatterns as a supplier

The description now names §3.1a, among the sections FiniteReductiveGroups cites ("CharacterSumsOverFiniteFields (§3.1a, the number of monic irreducible polynomials over a finite field)"), but a reader still does not learn that this roadmap takes a new supplier: the head adds `### From SieveMethodsAndPrimePatterns` to the supplier contracts (README line 2433) and cites its §0.10 from §3.1a (lines 632 and 640) and from the Dependencies of Layer 3 (line 838), and the description does not mention SieveMethodsAndPrimePatterns anywhere. One sentence would cover it: "CharacterSumsOverFiniteFields gains §3.1a (Gauss's formula for the number `Π_q(n)` of monic irreducible polynomials of degree `n` over `𝔽_q`, and `(q^n − 2q^{n/2})/n ≤ Π_q(n) ≤ q^n/n`), with SieveMethodsAndPrimePatterns §0.10 (the upper bound) as a new supplier."

## N01 — The *Needs:* line of 3.1a could name Mathlib's Möbius inversion as well as the Möbius function

The route of 3.1a (README line 637) is Möbius inversion of `∑_{d ∣ n} d·Π_q(d) = q^n`; Mathlib has it as `ArithmeticFunction.sum_eq_iff_sum_mul_moebius_eq` (`Mathlib/NumberTheory/ArithmeticFunction/Moebius.lean`), next to `ArithmeticFunction.moebius`, which the line already names.

## N02 — 3.1a could name the Tau Ceti carrier for the set it counts

The pinned Tau Ceti has `Polynomial.monicIrreduciblesOfDegree` (`TauCeti/RingTheory/Polynomial/Monic/Irreducible.lean`) and the count in degree one, `Polynomial.ncard_monicIrreduciblesOfDegree_one`, which is the `n = 1` Check of 3.1a. Naming the carrier in the *Needs:* line would tell an implementer that `Π_q(n)` is its cardinality and not a new definition.

## Questions for the author

- Is Gauss's formula Proposition 2.1 of Rosen's *Number Theory in Function Fields*, or a corollary of it, and on which page? The citation in 3.1a (line 630) gives only "Chapter 2". I could not open Rosen: the book is behind the publisher's paywall.

## Previous findings

The previous report had no finding (no R item). Its other remarks:

- C01 — partly repaired: the description now names "CharacterSumsOverFiniteFields (§3.1a, the number of monic irreducible polynomials over a finite field)"; the new supplier SieveMethodsAndPrimePatterns is still unnamed. Written again as C01.
- N01 — not repaired: "*Needs:* 3.1; `SieveMethodsAndPrimePatterns` §0.10 (the upper bound, for the two-sided form); Mathlib's `ArithmeticFunction.moebius`." Written again as N01.
- N02 — not repaired: the same line names no Tau Ceti carrier. Written again as N02.

## Verified sound

| Statement | Instances tried | Values computed (README side / independent side) | Result |
|---|---|---|---|
| §1.5 moved clause "nothing from Layer 2 is needed" | the inputs of §1.5 one by one | `gaussSum_pow_eq_prod_jacobiSum`, `jacobiSum_mul_nontrivial`: Mathlib `JacobiSum/Basic.lean`; six Tau Ceti theorems found in `JacobiSum/Cubic`, `Quartic`, `Cyclotomic/Three`, `Cyclotomic/Four`; no Layer 2 target used | true; Layer 1 Dependencies (line 408) agree |
| §1.5 `g(χ)³ = q J(χ,χ)`, order 3 | general formula `g^n = χ(−1) q ∏_{i=1}^{n−2} J(χ,χ^i)` at `n = 3`; `q = 7` | one factor `J(χ,χ)`; `χ(−1) = χ((−1)³) = 1`; moduli `7^{3/2} = 7·√7` | holds |
| §1.5 `g(χ)⁴ = q J(χ,χ)²`, `g(χ)² = J(χ,χ) g(η)`, order 4 | `𝔽_5`, `χ(2) = i` | `J(χ,χ) = −i − 1 − i = −1 − 2i`; `|J|² = 5`; `g⁴ = 5(−3 + 4i)`, modulus `25 = 5²`; `χ·χ = η ≠ 1` | holds |
| §1.5 quartic identification `J(χ,χ) = −χ(−1) π` | `𝔽_5`, `χ(−1) = χ(4) = −1` | `π = J = −1 − 2i`; `π − 1 = −2 − 2i ≡ 0 mod (2 + 2i)`, primary; ClassicalArithmeticCompletion 1.36: `−χ(−1) J(χ,χ) = π` | agree |
| §1.5 order 6: `χ(−1) = (−1)^{(q−1)/6}` | `q = 7`, `q = 13` | `(−1)¹ = −1`; `(−1)² = +1`; four Jacobi factors `i = 1..4` for `n = 6` | holds |
| §3.1a (pull request's own change, text identical to `c832fa9`) | `q = 2`, `n = 4` | `0·2 − 4 + 16 = 12`, `Π_2(4) = 3`; bounds `2 ≤ 3 ≤ 4` | holds |

All other statements stand as in the previous review, of `c832fa9`: the pull request's change to this folder against `main` is identical to the one that review read (compared line by line), and `Suggested.lean` is unchanged.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.5 (prose, not in *Needs:*) | ClassicalArithmeticCompletion 1.19 | yes, on `main` and at this head | yes: `g(χ,ψ)³ = q·J(χ,χ)` for order 3 | — |
| 1.5 (prose) | ClassicalArithmeticCompletion 1.36, 1.53 | yes | yes: `−χ(−1)J(χ,χ) = π` (quartic), `J(χ_π,χ_π) = π` (cubic), primary `π` | — |
| 1.5 (prose) | ClassicalArithmeticCompletion 1.46, 1.60 | yes (headings: fourth power of the quartic Gauss sum; cube of the cubic Gauss sum) | yes | — |
| 3.1a (unchanged) | SieveMethodsAndPrimePatterns §0.10 | yes | yes: `jΠ_q(j) ≤ q^j`, `j ≥ 1` | merge order 62 before 172 |

- Source locators checked against the text: 0 this round (the change touches no source locator; of the seeded sample nothing falls in the changed passage, §1.5).
- Library declarations opened at the pins: 8 (`gaussSum_pow_eq_prod_jacobiSum`, `jacobiSum_mul_nontrivial` in Mathlib `NumberTheory/JacobiSum/Basic.lean`; `gaussSum_pow_three_eq_card_mul_jacobiSum`, `gaussSum_pow_four_eq_card_mul_jacobiSum_sq`, `jacobiSum_powerResidueSymbol_three_eq`, `jacobiSum_powerResidueSymbol_four_eq`, `gaussSum_powerResidueSymbol_three_pow_three_eq`, `gaussSum_powerResidueSymbol_four_pow_four_eq` in Tau Ceti).
- Cross-roadmap citations resolved: 6 (the five ClassicalArithmeticCompletion sections cited by §1.5; SieveMethodsAndPrimePatterns §0.10).
- Dependency check output: `depcheck: 37 roadmaps, 166 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean` (unchanged): exit 0, 35 warnings, all `declaration uses sorry`; no `#check` comparison needed since no declaration changed.
- Automatic checks: all passed at this head; none set aside.
- Record comparison with the merge base: 8 layers, none removed, retitled or renumbered; headings added: 3.1a and `From SieveMethodsAndPrimePatterns`, as before. Nothing outside roadmap folders differs from `main`.
- Overlap check: read HypergeometricMotives, PaleyGraphsAndCharacterSums, QuadraticCharactersAndReduction; nothing shared. The other open pull requests that touch this pull request conflict in other folders only, not in this one.

Source independence: changed passages only; 1 passage (the moved clause of §1.5) compared, with no source text involved; no locator added or changed; arrangement not compared, since the change adds, removes or reorders no layer. Rosen (cited by 3.1a) could not be read, as before.

Research link: 3.1a is the prime polynomial theorem that Bary-Soroker, Koukoulopoulos and Kozma (2023, Proposition 8.1) use in their sieve for the irreducibility of random polynomials; the roadmap's Weil, Kloosterman and Gross–Koblitz layers rest on Weil (1948), Schmidt (1973) and Gross–Koblitz (1979), as its References give them. Rests on the README and bsk2023 p. 39.

## Not verifiable

- Rosen, *Number Theory in Function Fields*, Chapter 2 (Gauss's formula, 3.1a): Springer GTM 210, paywalled; the locator was not checked against the text.

## Source issues

- none

## For the human reviewers

- none
