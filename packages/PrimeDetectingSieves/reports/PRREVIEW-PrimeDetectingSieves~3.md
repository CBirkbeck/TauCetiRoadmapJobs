# Review of PrimeDetectingSieves (pull request #7214 at 023b1bf)
**Verdict:** accepted

**Summary.** Accepted: this folder is ready for a human's final approval. This was an incremental re-review of the 37 lines changed since `87a1a87`; the one finding of the previous review (the Check of §3.4 at `θ₂ = 1/2`) is repaired, as are its small corrections on §1.4 and §3.3 and its three format notes, and the repairs introduce no new problem. There are no small corrections and no format notes; the `core = true` line of `metadata.toml` stays on record as a deferred point. Left for a human: five cited sources have no legal open copy and were not compared with the text.

## Deferred findings

- D01 — stands

## Previous findings

- R01 — repaired: the Check of §3.4 now reads "When `θ₂ < 1/2` the four ranges … are disjoint and in increasing order. At `θ₂ = 1/2` the third is empty and the second and fourth meet at `X^{1/2}`; range 3 is their union".
- C01 — repaired: the route of §1.4 treats `1 ≤ u ≤ 11` by `1/2 ≤ ω(u) ≤ 1` with `C ≥ e^{11}/2`, and applies Brun's estimate only for `u ≥ 11`, where its parameter is at least `10` once `x` is large.
- C02 — repaired: contribution (3) of §3.3 carries the factor `(2/η)^{ℓ−1}(4/η)`, justified by `|w| ≤ a + ρb` and `(log p₁)⋯(log p_ℓ) ≥ (η/2)^{ℓ−1}(η/4)(log X)^ℓ` on the box.
- C03 — not repaired: deferred (D01)
- N01 — repaired: the *Needs:* line of §3.5 reads `§0.1, §0.2, §1.2, §1.3, §3.1, §3.4; AnalyticNumberTheoryPartI §0.32`.
- N02 — repaired: §1.2 cites `AnalyticNumberTheoryPartI §§0.26 and 0.32`, §1.3 cites `AnalyticNumberTheoryPartI §§0.21 and 0.32`.
- N03 — repaired: §3.1 says `TypeI γ` and `TypeII α₁ α₂` "are defined by the same formulas for all real parameters", trivially true for `γ ≤ 0` and for `α₁ > α₂`.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.4 route, `1 ≤ u ≤ 11` | `ω ∈ [1/2, 1]`, `e^{−γ} = 0.56146`; `u = 11` | `|ω − e^{−γ}| ≤ max(0.0615, 0.4385) < 1/2`; `(e^{11}/2) e^{−11} = 1/2` | sound | none |
| 1.4 route, `u ≥ 11` | `u = 11`, `log x = 170`; supplier's `δ = exp(10 − s) K^{10}` | `11(1 − 3·5.136/170) = 10.003 ≥ 10`; `δ → e^{10−u} K^{10}`; remainder `≤ x/(log x)³` | sound | none |
| 3.1 `TypeI γ`, `γ ≤ 0` | `γ′ < 0`, `X ≥ 3` in the Lean body | `⌈X^{γ′}⌉₊ = 1`, `Finset.Ico 1 1 = ∅`, sum `0 ≤ C·M·(log X)^{−A}` at `C = 0` | sound | none |
| 3.1 `TypeII α₁ α₂`, `α₁ > α₂` | `Set.Icc α₁ α₂`, `Set.Icc (1 − α₂) (1 − α₁)` | both empty (`1 − α₂ > 1 − α₁`); the hypothesis on `t` is false for every `I` | sound | none |
| 3.3 contribution (3) | `ℓ = 2`, `η = 1/5`; family `a = b` (`w = 0`, `ρ = 1`) | constant `10·20 = 200`; `log p₁ log p₂ ≥ (log X)²/200`; `2∑1̃ ≤ 200 (log X)^{−2}·2∑Λ` holds; total `δ^{−(ℓ−2)}·δ^{ℓ−1} = δ` | sound | none |
| 3.4 Check on the ranges | `θ₂ < 1/2`; `θ₁ = 1/3, θ₂ = 1/2`, `d = X^{1/2}` | `θ₁ < θ₂ < 1 − θ₂ < 1 − θ₁`; third range empty, `[X^{1/3}, X^{1/2}] ∪ [X^{1/2}, X^{2/3}]` one set; `θ₂ + θ ≤ 1 − θ₁ < 1` | sound | none |
| 3.5 *Needs:* | uses of §3.1 in the routes | `S(w; d, z) ≥ −ρ S(b; d, z)`, (S), `S(b; d, z) = Φ′(X/d, z)` are §3.1; §3.4 already needs §3.1, no cycle | sound | none |

The rows for the untouched statements stand as in the previous review, of `87a1a87`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | ExplicitCharacterSumsAndSieves §6.4 | yes (main) | yes: defines `roughCount` | |
| 1.2 | AnalyticNumberTheoryPartI §0.26 | yes (main) | yes: Mertens's third theorem | |
| 1.2 | AnalyticNumberTheoryPartI §0.32 | yes (main) | yes: the prime count with error, modulus 1 | |
| 1.3 | AnalyticNumberTheoryPartI §0.21 | yes (main) | yes: Mertens's second theorem | |
| 1.3 | AnalyticNumberTheoryPartI §0.32 | yes (main) | yes | |
| 1.4 | SieveMethodsAndPrimePatterns §1.2 | yes (main and this head) | yes: threshold `u ≥ 9κ + 1`, `δ = exp(β − u) K^{10}` | used for `u ≥ 11` only |
| 1.4 | AnalyticNumberTheoryPartI §0.26 | yes (main) | yes | |
| 3.1 | AnalyticNumberTheoryPartI §0.32 | yes (main) | yes | |
| 3.3 | AnalyticNumberTheoryPartI §0.32 | yes (main) | yes: the bound for `∑ Λ_{ℛ_X(t)}` | |
| 3.5 | AnalyticNumberTheoryPartI §0.32 | yes (main) | yes | |

- Changed passages reviewed: 7 (the *Needs:* lines of §§1.2, 1.3, 3.5; the route of §1.4; the sentence on the Lean parameters in §3.1; contribution (3) of §3.3; the first Check of §3.4). No statement, section, target or source was added.
- Source locators checked against the text: 1 (the boundary-cube case in Maynard's proof of Proposition 7.2, Section 9; maynard2019 lines 2011–2020); the other changed passages cite no source.
- Library and Lean declarations opened: `TypeI`, `TypeII`, `patternBox`, `primePatternWeight`, `Sparse` in `TauCetiRoadmap/PrimeDetectingSieves/Suggested.lean` (unchanged since `87a1a87`), read against the new sentence of §3.1.
- Cross-roadmap citations resolved: 10 (the table above), each at its heading on main.
- Lean: `Suggested.lean` is unchanged; it elaborates with `sorry` as its only warning, on 14 theorems.
- Automatic checks: all passed. Dependency check: `depcheck: 53 roadmaps, 182 edges, 0 problem(s)` (no UPWARD, no CYCLE). Section check: `sections: 0 finding(s)`. Nothing changed outside the three folders of the pull request.
- The pull request's title and description: read against this head; the change since `87a1a87` alters nothing they describe.
- Overlap check: read ExplicitCharacterSumsAndSieves, SieveMethodsAndPrimePatterns and AnalyticNumberTheoryPartI at the cited sections; the change adds no object, so ownership is as in the previous review (`roughCount` with ExplicitCharacterSumsAndSieves §6.4, Brun's estimate with SieveMethodsAndPrimePatterns §1.2, Type I/II bounds for additive twists with CircleMethodThreePrimes Layer 1); nothing else shared.

## Not verifiable

- Harman, *Prime-Detecting Sieves*, Theorem 3.1: Princeton University Press, no open copy (not touched by this change).
- Heath-Brown 1982, Lemma 1, and Iwaniec–Kowalski, Proposition 13.3: no legal open copy (not touched by this change).
- Tenenbaum, Chapter III.6, and de Bruijn 1950: no legal open copy (not touched by this change).
- "The published version and arXiv:1604.01041v2 number the statements alike": the published text is paywalled.

Source independence: changed passages only — 4 prose passages compared, 1 of them with a counterpart in a source (maynard2019, proof of Proposition 7.2), no shared wording; largest share maynard2019, 13 of 28 locators, as before; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layer 3 generalises the sieve of Maynard (2019, Sections 6, 7, 9), which DigitalFunctionsAndPrimes uses for primes with a missing digit; Layer 2 is Harman's fundamental theorem (Harman 2007, Theorem 3.1); Layer 1 is de Bruijn's 1950 estimate in Fan's 2023 form. Rests on the README and the texts read.

Scope: mainstream mathematics — Harman, *Prime-Detecting Sieves*, LMS Monographs 33, Princeton UP 2007; Maynard, Invent. Math. 217 (2019); Heath-Brown, Canad. J. Math. 34 (1982); de Bruijn, Indag. Math. 12 (1950). Venues as verified from publisher and DOI records in the previous round; no cited author matches the pull request's.

## Source issues

- none

## For the human reviewers

- Not tested: Harman's monograph, Heath-Brown 1982, Iwaniec–Kowalski, Tenenbaum and de Bruijn 1950 have no legal open copy; wording and locators citing them were not compared with their text (README References).
