# Review of QueueingNetworksAndReversibility (pull request #8480 at 478bf9d)
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since the review of `872a870` (0 changed lines), and the one commit since then touches only `TauCetiRoadmap/PadicFunctionalAnalysis/README.md`, which this roadmap does not cite. This round read the pull request's title and description against the head: what they say of this folder (a new section §3.5 at the end of Layer 3, its two declarations in `Suggested.lean`, nothing else changed) is what the head shows. Accepted, with no finding, no small correction and one format note carried over; nothing is left for a human to decide.

## N01 — The References list lacks Seppäläinen's notes, which §3.5 cites at README lines 626 and 641

Carried from the previous review and still not blocking. §3.5 cites Lemma 2.3 and (2.19)–(2.21) of T. Seppäläinen, *Lecture notes on the corner growth model*, 2009, but `## References` lists Kelly, Adan–Resing and StochBench only, so a reader cannot tell which version's numbering is meant. An entry like the one ActivationOfProjectedProductsPartIII gives (lecture notes, version of February 8, 2009, on the author's page) would settle it.

## Previous findings

- none: the previous report (of `872a870`) had no finding (no R01). Its format note N01 is not repaired: `## References` at this head still has three entries, none of them Seppäläinen's notes; it is N01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 3.5 `geometricExchange_involutive_map_pi` (the statement the description's sentence on this folder names), involution | all `(a, b, c) ∈ {0..5}³`; `(2, 0, 1)` | twice the exchange returns the state in all 216 cases; `(2,0,1) ↦ (3,1,0) ↦ (2,0,1)` | true | none |
| 3.5 law preservation, Check 1 | `ρ = (1/2, 1/2, 1/4)`; control `ρ = (1/2, 1/2, 1/2)` | masses `3/256 = 3/256`; control `1/64 ≠ 1/128` | true; the rate condition is what separates | none |

The diff since `872a870` changes no statement of this folder; the rows for the other statements stand as in the previous review, of `872a870`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.5 | no roadmap: Mathlib `geometricMeasure`, `Measure.pi`, `Measure.map` | yes, at the pin | yes | unchanged since `872a870`; no cross-roadmap citation to resolve |

- The pull request's text against the head: the title names the roadmap the pull request adds; the description's sentence on supplier additions names this folder, "new sections at the end of a layer", and "the two declarations of QueueingNetworksAndReversibility §3.5 in its `Suggested.lean`". The head shows 83 added lines and no removed line in the folder: §3.5 (59 lines of `README.md`, placed after 3.4 and before the layer's Examples) and `geometricExchange` with `geometricExchange_involutive_map_pi` (24 lines at the end of `Suggested.lean`); `metadata.toml` is unchanged. No sentence is contradicted, and no change of this folder is left unstated. The description's count of six citations of PadicFunctionalAnalysis §1.5 in the consumer's README also holds (five by name and one in its supplier contracts).
- Change since `872a870`: one commit, 7 insertions and 3 deletions in `TauCetiRoadmap/PadicFunctionalAnalysis/README.md` (the pull request's own supplier addition, reviewed with that folder); this roadmap cites no section of PadicFunctionalAnalysis, so nothing here depends on it.
- Changes outside the four folders the pull request owns: none.
- Elaboration: `lake env lean` on `Suggested.lean` gives 14 `sorry` warnings and nothing else.
- Automatic checks: all passed at this head; my own runs agree. Dependency check: `depcheck: 150 roadmaps, 782 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 9f030c76cf5e (CYCLE, UNRESOLVED and HELD block)`. No unit's fingerprint changes. `metadata.toml` rightly has no `core` key (queueing).
- Record against the merge base: 3 layers, none removed, retitled or renumbered; 1 heading added (3.5), 2 declarations added, none removed.
- Seeded-sample targets 1.1–3.4 lie in text the pull request neither changes nor affects, and 3.5 is unchanged since the previous review read its two locators; none was re-read this round.
- Filed text: none found.

Overlap check: read QueueingModels, TimeReversalOfMarkovChains and ContinuousTimeMarkovChains (main); nothing shared, as in the previous review; the overlap facts at this head list no pull request that changes this roadmap, no dropped id and no close roadmap by results.

Source independence: changed passages only; the folder has no changed passage since `872a870`, so 0 passages were compared this round (the previous review compared 6 passages of §3.5 with Seppäläinen's notes, none shared). Largest share of the README's locators: Kelly. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: §3.5 is the Burke property of geometric last-passage percolation with boundary weights. Seppäläinen (2009 notes, Lemma 2.3 and Theorem 2.4) uses it to compute the limit shape of the corner growth model, and Layers 1–3 hold Kelly's (1979) reversal and output theorems. This rests on the README and on Sep09 §2.2.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection"). It meets the published, personal and fit tests for §3.5, whose exchange, sweeps and heights are OAI26lib `Burke/Turn.lean` `stable_turn` and `Burke/Strip.lean` `stable`, `rain`, `drain`, `last_top` and `last_base`. The exchange is also Lemma 2.3 of Seppäläinen's notes (author's page, not refereed). Field: probability. The roadmap's own headlines are Kelly's (Wiley 1979, confirmed by Crossref's book reviews). No cited author matches CBirkbeck.

## Not verifiable

- none

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
