# Review of NoPatchRuleByDiagonalizationPartIV (pull request #7992 at ebd31d1)
**Verdict:** accepted

**Summary.** Accepted: no findings. The one changed sentence of the README (the Summary no longer calls ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness "planned") is correct at this head, and the title and description agree with the folder: the three small corrections of the previous review are repaired. One format note of that review stands, not blocking; the human reviewers have the same licence question as before.

## N01 — Three places point to "the lettered numbering of the plan of the ten parts", which no text in the repository carries

The Conventions bullet "Numbering" (line 25) and the Dependencies of Layers 2 and 7 (lines 271 and 707) refer to a numbering a reader cannot look up. Would drop those clauses, or name the text that uses the lettered numbering.

## Previous findings

The previous review, of `c6307c4`, had no finding (no R01); its small corrections and its format note are accounted for here.

- C01 — repaired: the description now reads "proved by the diagonal argument of NoPatchRuleByDiagonalization and its later parts, … Part V uses pairwise lifting for host permissions, Parts IX and X the slab theorem", which the README's Downstream consumers support (7.3 and 7.4 for Part V, 6.4 for Parts IX and X).
- C02 — repaired: the Summary (line 3) reads "those on zeros, rank and Ш of ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness"; "planned" stays only for DivisorClassesOnSurfacesOverFiniteFields, which has no folder on main or in an open pull request.
- C03 — repaired: the sentence ending in a colon is gone from the description.
- N01 — not repaired: lines 25, 271 and 707 are unchanged; written again above as N01.

## Verified sound

| statement | instances tried | this roadmap | source / Lean / computation | result |
| --- | --- | --- | --- | --- |
| Summary, first sentence (the changed line) | the four roadmaps it names | DivisorClassesOnSurfacesOverFiniteFields "planned"; the other three named without "planned" | TateShafarevichFiniteness on main; ZerosOfEllipticLFunctions, RankAndOrderOfVanishing open with READMEs; DivisorClasses… in no folder, main or open | true |
| Summary, first sentence against its siblings | Summaries of NoPatchRuleByDiagonalization and PartII at their open heads | same end goals, same four names, same routes (modulo a prime; dyadic) | both name the three without "planned" and DivisorClasses… as planned | agrees |
| 6.4 slab theorem (cited by the Summary and the description) | b, k ≤ 80, len c ≤ k: 269,001 triples; (b, k) = (0,0), (1,1), (5,3) | size (3 + len c + m)(m + 1) ≤ (b + k + 6)⁴, m = (3 + b)(k + 1); r + 6 ≤ w + 10 | 0 failures; 24 ≤ 1296, 108 ≤ 4096, 1254 ≤ 38416; max(4, w) + 6 ≤ w + 10 for w < 1000 | true |
| Description, "Why Tau Ceti wants it" | README Summary and Downstream consumers | end goal first, chain through the failure of the patch rule, then Parts V, IX, X | README: Part V applies 7.3, 7.4; Parts IX, X apply 6.4 | agrees |

The rows for every other statement stand as in the previous review, of `c6307c4`: the diff changes no statement.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Summary | TateShafarevichFiniteness | yes, on main | named as an end goal only | no `*Needs:*` line changed |
| Summary | ZerosOfEllipticLFunctions | yes, open head | named as an end goal only | no supplier citation |
| Summary | RankAndOrderOfVanishing | yes, open head | named as an end goal only | no supplier citation |

- Change since `c6307c4`: one line of `TauCetiRoadmap/NoPatchRuleByDiagonalizationPartIV/README.md` (the Summary's first sentence); `Suggested.lean` and `metadata.toml` unchanged; nothing changed outside the folder.
- Source locators: none in the changed sentence; the names it adds or keeps occur nowhere in OAI26lib (0 matches), as expected of roadmap names.
- Cross-roadmap names resolved: 4 (one on main, two at open heads, one in no folder and still called planned).
- Automatic checks, rerun: all passed; dependency check "depcheck: 80 roadmaps, 298 edges, 0 problem(s)"; section check "sections: 0 finding(s) against 0511a2316acb"; no supplier gap.
- Lean: `Suggested.lean` elaborates with six `sorry` warnings and nothing else (lines 146, 276, 304, 329, 371, 399), as at `c6307c4`.
- Pull request text: title and every sentence of the description read against the head (new roadmap of three files; suppliers ArithmeticTensorPricesPartII, BooleanCircuitsAndBitArithmetic, NoPatchRuleByDiagonalization, NoPatchRuleByDiagonalizationPartII, as in the README's supplier contracts); nothing contradicted, nothing left unstated.
- Fingerprints: the roadmap is new, no unit changes fingerprint, no record is needed.
- Filed text: one paragraph compared (the end goal of "Why it matters for the library", board issue 40748, against the changed Summary sentence); departures: none.

Overlap check: read NoPatchRuleByDiagonalization, BooleanCircuitsAndBitArithmetic, NoPatchRuleByDiagonalizationPartII, PlanarPricesInPositiveCharacteristic and ArithmeticTensorPricesPartII as in the previous review; nothing shared, and the change adds no object. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only: 1 passage (the Summary's first sentence) compared with 1 source, OAI26lib, none shared; the sentence names roadmaps of this repository and has no counterpart there. Largest share OAI26lib, 36 of 36 section locators; the arrangement was not compared again, the diff changing no layer.

Research link: the costed calculus, the slab theorem and pairwise lifting are steps of the diagonal argument against the patch rule in OpenAI's formal library (OAI26lib, 2026), whose planned consumers state, given named inputs, divisor-class results for surfaces over finite fields and results on Ш and rank. Rests on the README's Summary and OAI26lib's files; no refereed article.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): OAI26lib (github.com/openai/math at 25d68c0, unrefereed, read from its files) carries 5.2, 6.4, 7.2, 7.3 and 8.1(b), and 8.1(a) is `lt_of_dom` with its three inequalities as hypotheses; this meets published, personal and fit. Field: mathematics (Boolean circuits, combinatorics). Author CBirkbeck is not OpenAI. Lowest rung: Mathlib.

## Not verifiable

- The LICENSE file of openai/math was not opened; the filed text reports Apache-2.0.
- NoPatchRuleByDiagonalizationPartV, PartIX and PartX have no README yet, so the uses the description and the Downstream consumers attribute to them were checked against this README only.

## Source issues

- none

## For the human reviewers

- Licence: in `TauCetiRoadmap/NoPatchRuleByDiagonalizationPartIV/Suggested.lean`, `EquationSystem` (with `Ref`, `read`, `value`), `AgreesPairwise`, `Presentation.row`, `Grade.Precedes` and `exists_slab` follow the bodies or statements of `WirePlan`, `JointPairs`, `JointPairs.view`, `BoundCore.dom` and `Codec.Fast.slab` of openai/math (lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal: DSLRealize.lean, DSLLift.lean, BoundCore.lean, DSLGrid.lean).
