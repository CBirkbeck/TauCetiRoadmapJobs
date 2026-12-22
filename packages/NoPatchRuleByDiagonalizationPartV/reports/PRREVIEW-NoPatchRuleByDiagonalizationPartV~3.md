# Review of NoPatchRuleByDiagonalizationPartV (pull request #8014 at a594509)
**Verdict:** accepted

**Summary.** Accepted: no finding, no small correction and no format note. The three small corrections of the previous review are repaired: the Summary's gloss of a soup now carries the exponent weight of each reading, the Check "Near the running sums" of 3.2 now describes the 300 arrays of each length that its count of 55,800 pairs needs, and the description's outline of the route is complete. The title and description agree with this head. The two points for the human reviewers (shared declaration names, and the layer-to-file correspondence with the formal library) stand.

## Previous findings

The previous report has no finding (R); its three small corrections are accounted for here.

- C01 — repaired: the description now reads "The route has four steps: the size budgets at a scale (Layer 0) and the sorting and checking on the hypercube … (Layers 1–3); … (Layers 4–5); … (Layers 6–7); and the host diagonal in every reading … (Layer 8)."
- C02 — repaired: "For 300 random ascending arrays of each of the lengths 1, 2 and 4 over three addresses …" (README line 358); 2·300·(3 + 9 + 81) = 55,800.
- C03 — repaired: "… of the products of their weights, each product multiplied by 2^e in the dyadic reading and by [e = 0] in a reading modulo m, e being the exponent sum of the multiset." (README line 5).

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
| --- | --- | --- | --- | --- |
| Summary, the gloss of a soup's value (cites 8.1, NoPatchRuleByDiagonalization §§1.1 and 3.1) | five multisets with (e, product) = (0,1), (−1,−1), (−1,1), (−2,1), (0,1) | unweighted sum 3; with 2^e: 2.25; with [e = 0]: 2; `Reading.weight` gives 2^e and [e = 0], `Soup.value` weights each product by it | the gloss is now S_φ, not Σ_i c_i | none |
| 3.2(a), Check "Near the running sums" | 300 random ascending arrays of each of the lengths 1, 2, 4, addresses 3, limits {0,1,2}, amounts {−2…2}, every z within 1 of the running sums, two runs | 27,900 pairs a run, 55,800 in all; steps ⇔ right side of (a) on all 55,800 (0 disagreements) | Check true as worded; count matches | none |
| 8.1 / `hostDiagonal` (the statement the changed Summary sentence describes) | both readings at the input of 7.5 | dyadic Σ_i 2^(−i)([i = 0] + c_i) = 1 + S_φ; modulo m: C_0 = 1 + c_0 = 1 + S_φ, the Summary's weights 2^e and [e = 0] at e = −i | agrees with the Summary | none |

The rows for the untouched statements stand as in the previous review, of `d995b12`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.2 | BooleanCircuitsAndBitArithmetic §10.2 | yes (open head 9cb6560) | yes | recurrence S_j with unique solution the running totals per key, and the test at the last position of each run |

- Changed passages: 2 (the second paragraph of the Summary; one Check of 3.2). No section, target, source, layer or Lean statement is added, removed or changed; nothing changes outside the folder. The seeded sample has no target in the changed passages.
- Cross-roadmap citations resolved for the changed passages: NoPatchRuleByDiagonalization §1.1 (ω_φ(e) = 2^e dyadic, [e = 0] modulo m, at 665c444) and §3.1; BooleanCircuitsAndBitArithmetic §10.2 (at 9cb6560).
- Automatic checks: all passed at this head. Rerun: dependency check `depcheck: 83 roadmaps, 328 edges, 0 problem(s)`; section check `sections: 0 finding(s) against d6212b789d01`; no supplier gap. No unit of the folder changes fingerprint against main (the roadmap is new).
- Elaboration: `Suggested.lean` gives 5 `sorry` warnings and nothing else; the file is unchanged since `d995b12`.
- The pull request's text: title and description read against this head. It adds the roadmap (README, `Suggested.lean`, `metadata.toml` with `core = true`); the five open suppliers of the dependency list are the five roadmaps not on main that the supplier contracts name, the sixth (ComparisonSortingAndSelection) is on main; the Lean file imports no roadmap module; the four steps match Layers 0–8; the consumers named (Parts IX and X) are those of the README's Downstream consumers; the summary block opens its second paragraph with the end goals and the chain of the README's Summary. No sentence is contradicted and no change is left unstated.
- Filed text: 2 changed passages compared (the Summary's gloss, which is not a filed statement, and a Check of the filed §3 at board issue 40750, added beyond the filed text); departures: none.

Overlap check: read NoPatchRuleByDiagonalizationPartIV, BooleanCircuitsAndBitArithmetic, NoPatchRuleByDiagonalization, NoPatchRuleByDiagonalizationPartII, PlanarPricesInPositiveCharacteristic and ComparisonSortingAndSelection as in the previous review; the change adds no object, so the owners stand: the bitonic sorting network, cell-by-cell checking and totals per key: BooleanCircuitsAndBitArithmetic §§8.4, 3.4, 10.2; readings, scales, soups, hosts, HD_φ: NoPatchRuleByDiagonalization; the bit-language calculus: NoPatchRuleByDiagonalizationPartIV; hypercube constancy: NoPatchRuleByDiagonalizationPartII §5.1(a); comparator networks: ComparisonSortingAndSelection §§4.1–4.2; sorting on the cube and the budgets: this roadmap.

Source independence: changed passages only: 2 passages compared with 1 source (the Summary's new clause and the reworded Check against OAI26lib's Soup and HostCargo files), none shared; largest share OAI26lib, 35 of 36 section locators; the diff adds, removes and reorders no layer, so the arrangement stands as compared before: independent.

Research link: 8.1 is the input (I1_φ) of the diagonal argument by which the patch rule fails (NoPatchRuleByDiagonalization §§4.3, 5.1), proved for both readings in OpenAI's formal development (OAI26lib, HostSimulate.lean, stepFlavor, 2026) and stated by ArithmeticTensorPricesPartII §8.1(a); Layer 1 rests on Batcher (1968). Rests on the README and OAI26lib.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): OAI26lib (openai/math at 25d68c0, unrefereed) carries every headline (Net.check_iff, checkSorted_iff, Cargo.steps_iff, verifier_count, score_pinCounts, stepFlavor), meeting published mathematics and importance and fit; field: combinatorics (sorting networks, hypercube, signed counts); no source author is the pull request's author; lowest rung: Tau Ceti's comparator networks and Hamming graphs.

## Not verifiable

- Nothing in the changed passages. The three items of the previous review (Batcher's printed page numbers, the 42 budget inequalities the formal library closes without printing, the docstring search of the pinned libraries) concern untouched text and were not looked at again.

## Source issues

- none

## For the human reviewers

- Licence: `Suggested.lean`'s `sorter`, `CheckSorted`, `checkSorted_iff`, `Network.check_iff`, `slot` and `flatten` carry the names, the binder names x and v and the statement shapes of lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal/HostNetwork.lean (openai/math at 25d68c0, Apache-2.0); the README credits the library.
- Arrangement: Layers 1–7 correspond one to one to seven files of the formal library, in an order the dependencies force; Layer 0 and Layer 8 do not. Whether that correspondence is acceptable for a roadmap of one formal development is yours to judge.
