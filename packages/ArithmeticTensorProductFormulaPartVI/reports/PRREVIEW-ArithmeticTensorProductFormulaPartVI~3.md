# Review of ArithmeticTensorProductFormulaPartVI (pull request #8020 at e79641c)
**Verdict:** accepted

**Summary.** Accepted, with no finding. This is an incremental re-review: the roadmap folder is unchanged since the last review, and the only change is in the supplier's README, where a sentence now records this roadmap as the user of RegretMinimizationAndEquilibria §2.3 and the new section credits Freund and Schapire. Both earlier small corrections are repaired, and the title and description agree with this head. One format note on naming remains open and does not block; one licence fact is left for the human reviewers.

## N01 — `IsPseudometricClass` is ArithmeticTensorPricesPartII's `IsWireMetricClass` under another name

The structure in `TauCetiRoadmap/ArithmeticTensorProductFormulaPartVI/Suggested.lean` agrees field for field with `IsWireMetricClass` in ArithmeticTensorPricesPartII's `Suggested.lean`. Its docstring names the section it restates but not the structure; naming `IsWireMetricClass` there would let a reader match the two.

## Deferred findings

- D01 — resolved: the supplier's Downstream consumers section now ends with a sentence naming this roadmap's 2.5 as the user of §2.3 at ε = 1, compared with §1.2.

## Previous findings

- none: the previous report (of `29c6cc1`) had no finding. Its small correction C01 is repaired (D01 above). Its C02 is repaired: the description now reads "one new section, RegretMinimizationAndEquilibria §2.3 … with its two statements … appended to that roadmap's `Suggested.lean`" and counts the 2 paths. Its N01 is not repaired and is N01 above.

## Verified sound

| target | instances tried | README side (computed) | other side (computed) | result |
| --- | --- | --- | --- | --- |
| 2.5 short deck, against the supplier's new consumer sentence and §2.3 | ε = 1, R = (k + 1)·2^k, v = k + 1; n = k = 10, l = 0; n + l = 0 | N = 11·1024 = 11264 ≥ 1024·ln 1023 ≈ 7096.8; 3vN ≤ 4N(k + 1); additive bound needs T ≥ 1024²·ln 1023/8 ≈ 908394 | §2.3: R·log #κ ≤ ε²vN reads 2^k·ln(2^(n+l) − 1) ≤ (n + l + 1)·2^k, true since ln 2 < 1; (1 + 2ε)vN = 3vN; e ≈ 2.718 ≤ 3, e² ≈ 7.389 > 7 | holds; the sentence "2.5 applies 2.3 at ε = 1 … and compares it with the additive bound of 1.2" is true |

The rows for the untouched statements stand as in the previous review, of `29c6cc1`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.5 | RegretMinimizationAndEquilibria §2.3 | yes (this branch) | yes | rows against best responses, used at ε = 1; the section's text changed only in its credit line |
| 2.5 | RegretMinimizationAndEquilibria §1.2 | yes (main) | yes | additive bound, comparison only |
| 5.2 | ArithmeticTensorProductFormulaPartII §4.5 | yes (open head 9ef0e35, moved since the last review) | yes | clause (f), the CN inequality for classes at fraction t, still under that label |

- Change since `29c6cc1`: 0 lines in the roadmap folder; 4 lines added and 1 changed in `TauCetiRoadmap/RegretMinimizationAndEquilibria/README.md` (the credit line of §2.3 and the consumer sentence). Nothing changes outside the two folders.
- The credit added to §2.3 (Freund and Schapire 1999, Sections 5 and 6.1) uses a locator the supplier's README already gives in its §2.2; the source itself was not reopened in this round.
- Automatic checks: all passed at this head. The dependency check reports "118 roadmaps, 546 edges, 0 problem(s)"; the section check reports 0 findings, reading ArithmeticTensorPricesPartII, PlanarPricesInPositiveCharacteristic and ArithmeticTensorProductFormulaPartII at their open heads; no fingerprint of this folder changes.
- Elaboration: `Suggested.lean` gives three `sorry` warnings (lines 172, 192, 252) and nothing else; the supplier's `Suggested.lean` with the addition gives `sorry` warnings only.
- Pull request text against this head: the waist's constants (0.999, 1/2, 0.99), the deck size (n + l + 1)·2^k, the factors 1 and 1/4, the ten-part family and its three end goals, the supplier addition (one section, two Lean statements, one consumer sentence), the 2 paths outside the folder and the absence of roadmap imports in the Lean file all agree with the README and the diff. The other adder of a RegretMinimizationAndEquilibria §2.3 (ArithmeticTensorProductFormulaPartIV, "Balanced splits by multiplicative weights") is named in the description; the second to merge renumbers its addition and its citations.
- Filed text: no section compared in this round (the folder is unchanged; the previous review compared 13 sections); departures: none.
- Overlap check: read ArithmeticTensorProductFormulaPartVII, ArithmeticTensorProductFormulaPartV, ArithmeticTensorProductFormulaPartIV (open) and ArithmeticTensorPrices, PortfolioTheory, PotentialGamesAndPriceOfAnarchy (main) as listed; nothing shared beyond what the previous review recorded, the folder being unchanged. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only: the folder has none; the two sentences added to the supplier were compared with no source text (the credit is a locator, the consumer sentence names sections). Largest share OAI26lib, about 75 of about 97 locators, as in the previous review; the arrangement was not compared again, no layer being added, removed or reordered.

Research link: Layers 4–7 restate, for every class of pseudometrics, the geometric half of the compression lemma of OpenAI's 2026 manuscripts (ATG Lemma 10.1, on OAI26 Theorems 12.1 and 13.1), used in ATG Section 11 toward flats over ℚ. Layer 2 combines Walsh analysis with multiplicative weights (Freund–Schapire 1997). This rests on README Layer 8 and ATG Section 10.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection"): certificates, waist, strategies and mixers are OAI26lib's (openai/math, unrefereed Lean: Rates, Discount, Strategy, Deck, Score), which meets the published, personal and importance tests. Field: mathematics (Fourier analysis over 𝔽₂, metric geometry). Sources by OpenAI; pull request author CBirkbeck: no match.

## Not verifiable

- Freund and Schapire 1999, Sections 5 and 6.1, credited in the supplier's §2.3 for play against best responses, was not opened in this round; the locator is the one the supplier's §2.2 already carries.
- The items the previous review listed (the OAI26lib files outside its sample, the printed pages of the OAI26 and ATG locators other than ATG Lemma 10.1, the route of the CN inequality for classes, two Tau Ceti declarations read but not passed through `#check`) were not revisited.

## Source issues

- none

## For the human reviewers

- Licence: the definitions in `Suggested.lean` (`LaneFabric.vol`, `rate`, `energy`, `packetError`, `loss`, `IsMixed`, `LaneMixer`, `packScore`, `LaneMixer.bank`) follow OAI26lib's Press/Net, Lane and Score files (openai/math at 25d68c0, Apache-2.0) in structure, with renamed declarations and binders.
