# Review of RankTestsAndBlockApproximation (pull request #7661 at 1531293)
**Verdict:** accepted

**Summary.** Accepted: this incremental review finds no blocking defect in the current pull-request text or the unchanged roadmap. The description repairs the previous classification correction; no small corrections and one nonblocking format note remain. Licence and attribution questions about adapted formal declarations remain for the human reviewers.

## N01 — Section 8.6 names a summation index absent from its formula

In `TauCetiRoadmap/RankTestsAndBlockApproximation/README.md`, line 826, remove “and t over the tags”: Δ sums over j and θ, while the tags are fixed by j and i. The formula itself needs no change.

## Previous findings

The previous report had no R findings.

- C01 — repaired: the Dependencies paragraph now identifies the two open suppliers, names PlanarPricesInPositiveCharacteristic and StructuredBlockOperators as comparison-only roadmaps, and distinguishes the remaining consumers.
- N01 — not repaired: section 8.6 still says “and t over the tags”; the unchanged wording note is carried above.

## Verified sound

| statement | instances tried | values computed on the two sides | result | change |
|---|---|---|---|---|
| 8.6 test operator Δ, N01 | q=0; k=C=R=ℚ; singleton Row, Col, Term; act=id; coefficient 2; x=3 | Double sum: 2·3=6. Scalar operator: 2·3=6. | Tags are fixed labels, not a summation index. | N01: wording only |

The untouched statements and their adversarial rows stand as in the previous review of `1531293`.

- Change verification: exact head confirmed; 0 changed folder lines since the preceding review; no outside-folder changes; README and Lean are regular readable files.
- Pull-request text: title, prose and `roadmap-summary` checked against the added folder, headline hypotheses, declarations and supplier/consumer boundaries; previous C01 repaired without introducing another discrepancy.
- Source sample: 0 new or changed targets or locators; the preceding review's 15-section seeded sample is unchanged and was not repeated. No changed supplier citations or Lean signatures require new probes.
- Automatic checks: every supplied check passed, including the targeted build and supplier-gap check; the gate rerun also passed every category. None set aside.
- Dependency output: `depcheck: 65 roadmaps, 232 edges, 0 problem(s)`.
- Section output: `sections: 0 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`; suppliers resolved at SpectralPointsOfPlacedTensors #6836 ccb2323 and ArithmeticTensorPricesPartII #6991 571f6d5.
- Lean elaboration rerun: exit 0, nine `sorry` warnings only; no source files changed. The previous comparison of all 59 elaborated signatures stands.
- Filed text: none found.

Overlap check: unchanged from the previous review, which read PlanarPricesInPositiveCharacteristic, ArithmeticTensorPricesPartII, SpectralPointsOfPlacedTensors, ArithmeticTensorPrices and BilinearComplexityAndBorderRank. Price systems belong to SpectralPointsOfPlacedTensors §5.1; characteristic-zero Euclidean existence belongs to ArithmeticTensorPricesPartII §9.3(b). No changed ownership claims; the current overlap report lists no conflicting revisions or dropped citations.

Source independence: changed passages only; 0 roadmap passages changed, so 0 new source comparisons. The preceding comparison of 23 passages with 2 sources stands: OAI26lib had all 36 labelled locator paragraphs. No layer was added, removed or reordered, so arrangement was not rechecked. The current pull-request text introduces no new mathematical target or source.

Research link: OpenAI (2026), OAI26TCD §2 and OAI26lib RankTests/Theorem.lean, place rank-test obstructions in the proposed route to the Tate conjecture for divisors. This roadmap supplies the library-form detector obstruction; its comparison distinguishes the manuscript formulation and its positive-characteristic price input.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance for OAI26lib (openai/math, RankTests, 25d68c0, unrefereed), which carries the headlines of Layers 3, 6, 7 and 8. Field: mathematics (linear algebra). Authors OpenAI; none matches CBirkbeck. Lowest rung: Mathlib matrix ranks, Tau Ceti `kroneckerPi` and arrow extensions.

## Not verifiable

- External-source rebuilding, unsampled Compression/Link.lean, Correct.lean and Charged.lean locators, and the unavailable natural-language library search remain outside the preceding review's verification; this unchanged-folder review does not reopen them.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- `Suggested.lean` adapts `Vault`, goodness, correction, gap, words, affine reading and `Works` from openai/math, lean/OAI/AlgebraicGeometry/FunctionFieldBSD/RankTests/Theorem.lean at 25d68c0. Confirm licence and attribution requirements for this reuse.
- Tuple approximation, depth, tester and slot/test declarations also follow that repository's Approx.lean, MatrixTuples, Decoding and FrobeniusGraphDetection/Test.lean. Its ownership is OpenAI; these formal declarations need the same licence assessment.
