# FIX-RT-SamplingFromExpandingNets~2

Both red-team passes of round 2 accepted the package with no finding (no R or F item). Pass a lists
one small correction and one format note, pass b one small correction and one format note. All four
were checked and applied; none is disputed. One section each follows, for the record.

## RT-SamplingFromExpandingNets~2a/C01 (small correction) — applied

Checked at the open head of SamplingFromExpandingNetsPartII. Its needs lines and its contract list
name 4.19 and 4.20, never 4.21, and its Scope says synchrony is not restated there. The library
agrees: of the cached SAM files, only Spec.lean and Sync.lean mention synchrony, and none imports
Sync. Summary: "from the expanding nets, gossip and synchrony built here" → "from the expanding nets
and gossip built here and the Fourier bound for short convolutions of Layer 4. Synchrony serves
ObstructionToMixingPartIII, through which the sampling theorem reaches those results". In the first
bullet of Downstream consumers, "4.19–4.21" → "4.19 and 4.20".

## RT-SamplingFromExpandingNets~2a/N01 (format note) — applied

The sentence after 1.7(c) now reads "stated in the second part of this roadmap,
SamplingFromExpandingNetsPartII §4.19(b)". The first bullet of Downstream consumers adds
"(SamplingFromExpandingNetsPartII §4.19(b), the sampling theorem)". Checked at that head:
`### 4.19 The sampling theorem`, clause (b), which says it is Sampling(c, V) of 1.7(a) for all data.
The citation is prose, not a needs line, and the dependency check shows no UPWARD edge.

## RT-SamplingFromExpandingNets~2b/C01 (small correction) — applied

3.17(b): "If κ expands on V at ω and 32,000,000 ≤ res k" → "…, 32,000,000 ≤ res k, and the decks
and the trails of length k over the keys are testable". These are the section variables
`[Testable (Deck n D)] [Testable (Trail k (Key J))]` of `block_discount` (OAI26lib Power.lean, line 66
of the worker's extraction). The same pattern holds in 3.18(c), its one consumer: that clause's
first part averaged over decks whose testability only the second part stated. So the dice decks
move up, with W_i and W_(i+1) testable, matching `decline` (Climb.lean lines 85, 93–95). The route
of 3.18(c) now says why the trails are testable: they are a factor of the testable U through the
balanced g.

## RT-SamplingFromExpandingNets~2b/N01 (format note) — applied

*Needs:* lines and Layer Dependencies entries changed as follows. 3.17 gains 1.6 (variance, edge,
expansion) and 2.11 (price). 2.13 gains HyperfiniteLengthCategories 2.5 (★, the quotation) and
HyperfiniteLengthCategoriesPartII 1.2 (moderate elements). The same pattern holds in 3.18, whose
(a) uses stroll_k and trails, so it gains 2.9. Every added id is earlier than the section that cites
it, or belongs to a supplier already cited.

## Checks

- **Elaboration.** `lake env lean packages/SamplingFromExpandingNets/Suggested.lean`, run from
  the content checkout, exits 0 in 5 s with no output. The file is unchanged and declares nothing,
  so there was nothing for the `#check @` comparison.
- **Dependency check.**

  ```
  depcheck: 141 roadmaps, 703 edges, 0 problem(s)
  ```

- **Section check.**

  ```
  sections: citations of roadmaps not on main read against the head of the open pull request that adds each: LogVolumesOfLabelledMatricesAndTheirModels (#7653 at 384ed7d)
  sections: 0 finding(s) against ba9855c7ab8f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```

- **Citations.** `roadmaps resolve` lists the same six leads as before, now at new line numbers.
  Five are the board-only designs of the HyperfiniteLengthCategories family. The sixth is
  SamplingAndDiscreteFourierAnalysis §2.5, the unit this package adds. The new citation
  SamplingFromExpandingNetsPartII §4.19(b) is found.
- No gate failures were listed for this round. `Suggested.lean`, `additions.json`, the units,
  `plan.json`, `sources.toml` and `metadata.toml` are unchanged.

### Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.13 | HyperfiniteLengthCategories 2.5 | yes, accepted design on the board | yes | "Transfer and the quotation": ★ builds Path_n(J) |
| 2.13 | HyperfiniteLengthCategoriesPartII 1.2 | yes, accepted design on the board | yes | (d) moderate elements, used for (2\|J\|ₕ + 1)ⁿ |
| 2.13 | the six ids it already cited (HyperfiniteLengthCategories 3.6 and 4.11, HyperfiniteLengthCategoriesPartII 4.12, HyperfiniteLengthCategoriesPartIII 3.12, 4.15 and 4.16) | yes (as in round 2's tables) | yes | unchanged |
| 3.17 | HyperfiniteLengthCategoriesPartII 4.12 | yes | yes | unchanged |
| 3.18 | none (own sections only) | — | — | — |

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 3.17(b) with the added hypothesis | the reviewer's scale with v(G) ≥ log₂ H and k = ⌈log₂ H⌉²; decks of length 0; k = 2^25 as in 3.18(e) | k moderate, so [k] is small, res k ≥ 32·10⁶, but there are ≥ 8^k = H^(3·log₂ H) trails: not testable, so the averages over trails are undefined. Length 0: decks are a point (testable) and write is the identity. k = 2^25: a trail has (s + 3)·2^25 ≤ h₀ bits, so trails are tiny and testable | the hypothesis is needed and holds where 3.17(b) is applied | hypothesis written out |
| 3.18(c), first clause | h = 0; h = 1, i = 0; i < h − 1 | h = 0: no i, vacuous. h = 1: W_0 a point, W_1 ≅ U, both testable. i < h − 1: W_h is a factor of the dice, testable since the dice decks of length h(k + 1) ≥ 1 are, as `decline` assumes | true; second clause unchanged in content (h ≼ L, every W_i testable, decks testable) | hypotheses moved up |
| 3.18(c) route, trails testable | balanced g : U →ᵢ [k] × trails, U testable nonempty | U ≅ ([k] × trails) × K with K nonempty, so \|trails\|ₕ ≤ \|U\|ₕ ≤ Hⁿ and trails are internally finite | true | sentence added |
| Summary, Part II's uses | Part II at its head: needs lines, contract list, Scope | 4.19 (Time), 4.20 (a) and (c) used; 4.21 named only as "not restated"; Sampling.lean imports Spec, March, Start; no SAM file imports Sync | the new wording agrees | reworded |
| Summary, synchrony's consumer | ObstructionToMixingPartIII target on the board | its table lists §21, the synchrony theorem; Part II's Summary routes the end goals through it | agrees with Downstream consumers | sentence added |
| 1.7 sentence and consumer bullet | Part II §4.19 at its head | heading "The sampling theorem"; (b) is Sampling(c, V) of 1.7(a) for all data | agrees | named |
| Needs additions (3.17, 3.18, 2.13) | order of sections | 1.6 < 2.11 < 3.17; 2.9 < 3.18; HLC §2.5 and HLC-II §1.2 are already cited by 1.1 | no cycle; section check 0 findings | added |

## For the maintainer

- No name or section id that another roadmap cites changed. 3.17(b) and 3.18(c) now write out
  testability hypotheses that the standing convention on averages already required. Of these
  sections, SamplingFromExpandingNetsPartII cites only 3.18(e) (and 3.18(a) in a words bullet), and
  the route of 3.18(e) already establishes them, so no consumer has to change.
- The Summary now names ObstructionToMixingPartIII, already listed under Downstream consumers.
- Ownership: no new construction was added, so no ownership question arises against the open pull
  requests.

## Filed text

| filed section | where | status |
| --- | --- | --- |
| §7 | 1.7 | same. The prose after (c) names the filed route "Part II §19(b)" by its id at that head, SamplingFromExpandingNetsPartII §4.19(b) |
| §13 | 2.13 | same; Needs adds HyperfiniteLengthCategories 2.5 and HyperfiniteLengthCategoriesPartII 1.2 |
| §17 | 3.17 | (b) reworded: it states the testability of the decks and of the trails of length k over the keys, which the standing convention on averages already required (review C01). (a) same. Needs adds 1.6 and 2.11 |
| §18 | 3.18 | (d): corrected: REV-DESIGN-SamplingFromExpandingNets~2/F01, as before. Filed: "… h ≼ L and every W_i (i ≤ h) is testable, then net_h expands on V at d". Now: "… h ≼ L, every W_i (i ≤ h) is testable and the decks of length h(k + 1) over the dice are testable, then …". (c): reworded. The dice decks, and W_i and W_(i+1), move into the hypotheses of its first clause, which already averages over them. The route says why the trails are testable. Needs adds 2.9. (a), (b), (e) same |
| "Why it matters" (end goal) | Summary | reworded. The end goals are unchanged. Part II is said to use the nets, gossip and the Fourier bound; synchrony is said to serve ObstructionToMixingPartIII. The filed sentence calling synchrony a tool of the sampling theorem is motivation; the second part's text does not use it |

## Beyond the filed text

- The sentence on why the trails are testable in the route of 3.18(c). The Summary clause naming
  ObstructionToMixingPartIII as synchrony's consumer.

## Doubts about the filed text

None.
