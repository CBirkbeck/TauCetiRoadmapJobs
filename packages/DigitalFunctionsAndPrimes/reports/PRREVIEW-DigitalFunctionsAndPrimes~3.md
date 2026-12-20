# Review of DigitalFunctionsAndPrimes (pull request #7214 at 023b1bf)
**Verdict:** accepted

**Summary.** Accepted: this head repairs the one finding of the previous review (the Summary's Type I sentence now carries the hypothesis that `D` contains two consecutive integers, as §2.2 and the Lean statement do) and the count bound in §5.5, and neither repair introduces a problem. The sections of PrimeDetectingSieves that this roadmap cites, which changed in the same pull request, still state what is used. No findings, no small corrections and no format notes; nothing is left for a human to decide.

## Deferred findings

- D01 — stands

## Previous findings

- R01 — repaired: "`𝒜_k` is equidistributed in residue classes to moduli coprime to `b`, on average over moduli up to `b^{k(1−α)}`, when `D` contains two consecutive integers and the `ℓ¹` exponent `α` is less than `1/2`" (Summary, lines 13–15).
- C01 — repaired: "Then `δ < 1`, since the count is at most `(20N + 1)²(2δ + 1)`" (§5.5, lines 878–879).
- C02 — not repaired: deferred (D01)

## Verified sound

Incremental re-review of the 10 lines changed since `6eaa41f`.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Summary, Type I sentence | `b = 10^{10}`, `D = 3ℤ ∩ [0, b)`, `q = 3`; `b = 10`, `D = {1, …, 9}`, `q = 3` | first: no two consecutive digits, now excluded; second: digits uniform mod 3, count `9^k/3` against `9^k/3`, term `0` | holds; agrees with §2.2 and `sum_abs_card_dvd_sub_le` (`hcons`, `hα`) | none |
| §5.5 application, count bound | radius `10N`; `δ ≥ 1` | `(n₁, n₂)`: at most `(20N + 1)²`; `n₃`: at most `2δ + 1`; `δ ≥ 1` gives `δN²K/log X ≤ 3δ(21N)²`, so `K ≤ 1323 log X`, against `K ≫ X^ε` | holds; `δ < 1` follows | none |
| 2.2 `sum_abs_card_dvd_sub_le` (cited by the changed sentence) | `b = 10`: `1 − 27/77` | `50/77`, the level of Maynard 2019, Proposition 7.1 | holds | none |

The rows for the untouched statements stand as in the previous review, of `6eaa41f`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.5 | PrimeDetectingSieves §3.1 | yes (this pull request, at this head) | yes | `Λ_ℛ`, the boxes `ℛ_X(t)` and `(II_{α₁,α₂})` are unchanged in substance |
| 6.1 (untouched; its supplier changed) | PrimeDetectingSieves §§0.2, 3.2, 3.4, 3.5 | yes | yes | both items of §3.4 and its closing remark on strict inequalities stand; §3.5 keeps the upper bound, the reduction and the discarded terms |
| 6.2 (untouched; its supplier changed) | PrimeDetectingSieves §1.1; §1.3, Checks | yes | yes | `buchstab` now defined by the method of steps, same function; `buchstab_le_of_three_le` and the `log 2` Check stand |

- Source locators checked against the text: 2 (Maynard 2019, Proposition 7.1, `Maynard2019` line 1073; Lemma 13.2, `Maynard2019` line 3945). Seeded sample: of its targets only §5.5 falls in a changed passage.
- Supplier names listed under "From TauCetiRoadmap.PrimeDetectingSieves" resolved at this head: 13 of 13 declared in `TauCetiRoadmap/PrimeDetectingSieves/Suggested.lean` (`siftedSum`, `siftedSum_buchstab`, `buchstab`, `buchstab_le_of_three_le`, `ComparisonFamily`, `Sparse`, `TypeI`, `TypeII`, `primePatternWeight`, `patternBox`, `sum_siftedSum_typeII_isLittleO`, `sum_siftedSum_isLittleO`, `sum_primes_le`).
- Dependency check: `depcheck: 53 roadmaps, 180 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`.
- Automatic checks: all passed. Elaboration: `Suggested.lean` (unchanged since `6eaa41f`) elaborates with 17 `sorry` warnings and nothing else.
- Changes outside the pull request's three roadmap folders: none. The description's account of this roadmap agrees with this head.
- Overlap check: read CircleMethodThreePrimes (main), SieveMethodsAndPrimePatterns (main), ProbabilisticAndMetricNumberTheory (main), DimensionOfMeasuresAndDigitSets (open); `primeExpSum` and Vinogradov's bound are owned by CircleMethodThreePrimes and cited; nothing else shared. The change adds no object.

Source independence: changed passages only: 2 passages compared with 1 source (Maynard2019), none shared; largest share Maynard2019, 25 of 36 locators; no layer added, removed or reordered, so the contents were not compared again (independent in the previous review).

Research link: Layer 6 is Maynard's theorem on primes with a missing decimal digit (Maynard 2019, Theorem 1.1), Layer 3 his large-base asymptotic (Maynard 2022, Theorem 1.1), Layer 2 Gelfond's 1968 theorem on digit sums in progressions; rests on the README and the three sources read.

Scope: mainstream mathematics — Maynard, Invent. Math. 217 (2019) 127–218 and Maynard, Int. Math. Res. Not. 2022 no. 14, 10626–10648 (both from Crossref records); Gelfond, Acta Arith. 13 (1968) 259–265 (running heads of the journal scan). Analytic number theory; no cited author is the pull request's author.

## Not verifiable

- Nothing in the changed passages. The items of the previous review stand: the bounds for `Ī₃, Ī₄, Ī₅, Ī₆, Ī₉` and the eigenvalue table for `a₀ ∉ {0, 4}` were not recomputed; display (13) of Gelfond 1968 is garbled in the scan; Maynard 2022 was read in arXiv v1.

## Source issues

- none

## For the human reviewers

- none
