# Review of MultiStateReliabilityTheory (pull request #7198 at 5de847f)
**Verdict:** accepted

**Summary.** Accepted for human review. The closed-interval argument now bounds the probability at every real time, and the binary comparison identifies the correct pair of Esary–Proschan bounds. Two small corrections and one format note remain, none blocking. Human reviewers still need to check the Natvig survey and the licence of the linked 2012 paper.

## C01 — Mathlib also gives both antichain statements in §2.2

A reader following “Prove that minimal path vectors and minimal cut vectors are antichains” on README line 72 could miss the direct applications of the predicates just introduced. In `Mathlib/Order/Antichain.lean`, lines 313 and 307, `setOfPred_minimal_antichain` and `setOfPred_maximal_antichain` apply to any predicate on a partial order. Cite them for the successful and unsuccessful configurations respectively, alongside the existence lemmas on lines 72 and 420.

## C02 — The description leaves the status of the rename unclear

“The roadmap was renamed from `GeneralizedReliabilityTheory` to `MultiStateReliabilityTheory`” could suggest an existing roadmap on main changed names. The rename occurred within the branch at `da67199`. The merge-base diff shows three additions and no removals. I would open that paragraph with “This pull request adds a new roadmap, initially called `GeneralizedReliabilityTheory` in this branch.”

## N01 — The README still uses LaTeX delimiters and commands

In particular, the new formulas on lines 60, 72, 386 and 388 would read in house style as Unicode in code spans, for example `Sᵢ = S` and `j ≤ φ(x)`.

## Previous findings

- R01 — repaired: `Suggested.lean` lines 803–818 state both countable chains. Lines 11–19 now explain how adjoining each real time recovers the middle infimum.
- R02 — repaired: §4.3 cites ImportanceSamplingAndVarianceReduction §4.1 for Harris’s inequality in the proof, prerequisites and supplier table (lines 384, 392, 419).
- R03 — repaired: §§1.1–1.2 and line 418 still defer the probability identities to Mathlib.
- C01 — repaired: lines 72 and 420 name both predicates and both existence lemmas. The two Lean docstrings on lines 192 and 200 mark checks.
- C02 — repaired: the five docstrings on Lean lines 451, 546, 558, 569 and 732 mark checks.
- C03 — repaired: README lines 60 and 388 specify the full common scale in Lean.
- C04 — repaired: Lean lines 13–19 apply the countable chains to the rational sample enlarged by the endpoint and each chosen time.
- C05 — repaired: the description names both suppliers, both countable chains and Natvig–Gåsemyr–Reitan (2012), §3, Theorems 2–3.
- N01 — not repaired: the changed formulas still use TeX.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §2.1 full-scale coherence | One component, identity on {0,2}, extended to 1 | At j = 1 the restricted pair gives 2 ≥ 1 > 0. Setting φ(1) = 0 gives 0 < 1. | Restricted test passes, extension fails | none |
| §2.1 threshold success | Identity, 1 → 2, j = 1 | Threshold indicators 1 → 1, acceptable set {1} gives 1 → 0 | Threshold qualification matters | none |
| §2.2 minimal paths | Binary OR, j = 1, start 11 | Minimal successes 10 and 01 both lie below 11. Each gives 1, predecessor 00 gives 0. | matches Minimal | none |
| §2.2 minimal cuts | Binary AND, j = 1, start 00 | Maximal failures 10 and 01 both dominate 00. Each gives 0, successor 11 gives 1. | matches Maximal | none |
| §2.2 antichains | Both preceding families | 10 ≤ 01 and 01 ≤ 10 are both false. Each family has zero comparable distinct pairs. | both library results apply | C01 |
| §3.2 dependent branches | Fair die, full start, even then ≤ 3 | P({2}) = 1/6 = 1 × 1/2 × 1/3. Marginals give 1 × 1/2 × 1/2 = 1/4. | chain holds | none |
| §3.2 independent branches | Two fair bits, first initiates, second branches | Conditional 1/2 = marginal 1/2. Path 1/4 = 1/2 × 1/2. | positive prefix | none |
| §3.2 null prefix | Full start, empty branch, then certain branch | Last conditional 0 ≠ 1. Path 0 = 1 × 0 × 0 = 1 × 0 × 1. | both products vanish | none |
| §3.2 consequence measurability | Two coin outcomes sharing label c, absent label d | c gives Ω with mass 1 = 1/2 + 1/2. d gives ∅ with mass 0. | both measurable | none |
| §3.3 cut criterion | Failure iff a occurs, candidates {a}, {b} | All supersets fail for {a} only. Failure on candidates gives true, false respectively. | both directions | none |
| §3.3 minimal cut antichain | Failure iff a or both b and c | Minimal cuts {a}, {b,c}. Strict inclusions 0 in either direction. | incomparable | none |
| §3.3 positive tree | Basic a, failed set ∅ → {a} | Positive tree 0 → 1, complemented tree 1 → 0 | positivity used | none |
| §4.2 right continuity | Binary coordinates (1,0) → (1,1) at ½, series | Output at ½ = 1 = right limit. Left limit 0. | correct side | none |
| §4.3 full scale | One identity component uniform on {0,1,2}, singleton, j = 2 | Path 2, cut 1. B = h = 1/3, dual = g = 2/3. | both exact | none |
| §4.3 binary singleton | (a ∧ (b ∨ c)) ∨ (d ∧ e), independent probabilities (½,1,1,0,0) | Paths ab, ac, de. Cuts ad, ae, bcd, bce. Both product formulas give [¼,¾]. | matches §1.3 | none |
| §4.3 strict improvement | Same system | Best path ab and cut ad each have probability ½. Optimized interval [½,½] contains h = ½. | both strict | none |
| Closed interval availability | One bit drops from 1 to 0 at √2/2 on [0,1] | Full interval and enlarged sample give 0 ≤ 0 ≤ 0 ≤ 1. Singleton upper at 1 equals 0. | infimum 0 | none |
| Closed interval unavailability | Same bit, then singleton [1,1] | Full and sampled chains give 0 ≤ 0 ≤ 0 ≤ 1 since upper at 0 is 0. Singleton gives 1 throughout. | infima 0 and 1 | none |

The rows for unchanged statements stand as in the previous review of `4f58eaa`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.1 | AgeingClassesAndCoherentSystems §1.1 | yes | yes | Upward closure and relevance on nonempty binary systems |
| 2.2 | AgeingClassesAndCoherentSystems §1.1 | yes | yes | Working sets and minimal paths of the dual |
| 2.3 | AgeingClassesAndCoherentSystems §1.1 | yes | yes | Reliability polynomial |
| 3.1 | AgeingClassesAndCoherentSystems §1.1 | yes | yes | Binary working sets and reliability |
| 3.3 | AgeingClassesAndCoherentSystems §1.1 | yes | yes | Cut sets correspond to zero coordinates of maximal failures |
| 4.3 | AgeingClassesAndCoherentSystems §1.3 | yes | yes | Lines 143–146 give the products for upward-closed families and probabilities in [0,1] |
| 4.3 | ImportanceSamplingAndVarianceReduction §4.1 | yes | yes | Lines 394–396 cover increasing square-integrable indicators or negated decreasing indicators under finite real product laws |
| Layer 5 | AgeingClassesAndCoherentSystems §1.1 | yes | yes | Binary reliability |

- Source locators verified against published texts: 0. Cross-roadmap citations resolved on main: 8 of 8.
- Eight Mathlib order declarations including duals: `Order/Defs/Unbundled.lean` 239–240, `Order/Minimal.lean` 152–153, `Order/Preorder/Finite.lean` 151–153, `Order/Antichain.lean` 307, 313.
- Seven other Mathlib declarations: `Probability/ConditionalProbability.lean` 211, 214, 262, `MeasureTheory/Measure/Real.lean` 87, `MeasureTheory/MeasurableSpace/Defs.lean` 122, `Topology/Order.lean` 334, `Topology/ContinuousOn.lean` 713.
- Automatic checks: targeted build and supplier-gap check passed. `depcheck: 160 roadmaps, 1120 edges, 0 problem(s)`. `sections: 0 finding(s) against 2fb544b19ab6 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Elaboration passed with 42 `sorry` warnings only. All 108 `#check @name` types agree between heads. The seven omitted instances are unused. All seven newly labelled checks closed with one `exact` each on a copy.
- Overlap check: read AgeingClassesAndCoherentSystems (binary working sets, minimal cuts and Esary–Proschan bounds), ImportanceSamplingAndVarianceReduction (Harris’s inequality), BranchingRandomWalkStoppingLines, AndersonWeakDisorder, PositiveSelfSimilarMarkovProcesses, FirstOrderInterpretability and PlanarLoopSoupIsomorphism. No other shared targets.
- Filed text: none found.

Source independence: changed passages only. Five passages compared with three local sources (Mathlib and the two supplier roadmaps), no copied prose. Zero comparisons with external publications. [N07] accounts for 21 of 69 bracketed source citations before References. Its text and contents were unavailable. Layer order is unchanged.

Research link: Layers 2 and 4 state the multistate monotone and coherent systems of Barlow–Wu (1978) and El-Neweihi–Proschan–Sethuraman (1978) and the interval availability bounds of Funnemark–Natvig (1985), Natvig (1993) and Natvig–Gåsemyr–Reitan (2012), as surveyed by Natvig (2007); this rests on the README's own citations, not on a text read here.

Scope: mainstream mathematics — applied probability (reliability theory). Headline sources, venues from Crossref: Funnemark–Natvig, Adv. Appl. Probab. 17 (1985) 638–665; Natvig–Gåsemyr–Reitan, Methodol. Comput. Appl. Probab. 14 (2012) 1075–1095; Natvig, Wiley encyclopedia (2007). No cited author is the pull request's author; the lowest rung is Mathlib's measure theory.

## Not verifiable

- [N07] Definitions 1–4 and 7 and Theorem 1, pp. 3–7. Wiley refused access and the Oslo report was unavailable.
- [NGR12] §3, Theorems 2–3, equations (6)–(9), pp. 1084–1085. The sources service classified the Springer DOI as paywalled.
- [N71] §2.2, pp. 9–12, [W1400] Appendix I and [P98] pp. 169–183. DTU refused access, the UNT host was unclassified and the Elsevier DOI was paywalled.
- [BES61], [EP63] and [R01]. Taylor & Francis refused access and the IEEE host was unclassified.
- [VA64] §4.1.1, pp. 19–20. The NASA report server timed out.

Automatic checks set aside as false positives: `map_measureReal_apply` on README line 418 is explicitly a Mathlib supplier, declared in `Mathlib/MeasureTheory/Measure/Real.lean` line 87.

## Source issues

- none

## For the human reviewers

- Not tested: [N07] supplies 21 of 69 bracketed source citations in the README body, including most locators in Layers 2 and 4. Its text was unavailable for comparison of wording and arrangement.
- Licence: [NGR12] on README line 429 links an “open-access publisher PDF”. The previous review found no Crossref licence and a publisher sign-in. Access remains unverified.
