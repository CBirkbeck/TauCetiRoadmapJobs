# Review of ActivationOfProjectedProductsPartIII (pull request #8480 at 478bf9d)
**Verdict:** accepted

**Summary.** Accepted, with no findings: an incremental re-review of a head at which the roadmap folder is unchanged since the last review. The one change, in the added PadicFunctionalAnalysis §1.5, is correct (its sentence on the case `c ≡ 1` now names the affine subspace `T + W`, and that roadmap's Downstream consumers gain a true entry for this roadmap's §1.3), and the pull request's title and description agree with this head. There is one format note, not blocking; the earlier point on the shared id PadicFunctionalAnalysis §1.5 is deferred to the merge, and one licence fact is listed for the human reviewers.

## N01 — Two of the three suppliers' own lists still lack an entry for the new sections

QueueingNetworksAndReversibility §3.5 cites Seppäläinen's lecture notes twice ("Lemma 2.3, p. 11", and again in its bullet on heights), and that roadmap's `## References` has no entry for them; the `## Downstream consumers` of CompactOperators does not name this roadmap as the user of §1.8. PadicFunctionalAnalysis now has its entry. One entry in each of the other two lists would do.

## Deferred findings

- D01 — stands

## Previous findings

The previous report had no finding (no R-numbered point). Its other remarks:

- C01 — not repaired: deferred (D01). The sentence it also asked about now reads "For `c ≡ 1` and the affine subspace `T + W`, with `T` a `K`-rational vector and `W` the span of `K`-rational vectors".
- C02 — repaired: the description now says "with the two declarations of QueueingNetworksAndReversibility §3.5 in its `Suggested.lean`, and in PadicFunctionalAnalysis an entry of its Downstream consumers".
- N01 — partly repaired: `TauCetiRoadmap/PadicFunctionalAnalysis/README.md` now lists "ActivationOfProjectedProductsPartIII §1.3 consumes the distance attainment of §1.5 over `K`"; the other two lists are unchanged (N01 above).

## Verified sound

| statement | instances tried | values computed on each side | result |
| --- | --- | --- | --- |
| PadicFunctionalAnalysis §1.5, the sentence on `c ≡ 1` (changed) | K = ℚ, 2-adic, F = ℚ₂; T = (1,0), W = span (1,1); T = (1,2), same W | inf over λ of max(\|1−λ\|, \|λ\|) = 1 over ℚ and over ℚ₂ (\|λ\| < 1 forces \|1−λ\| = 1); second: coordinates differ by 1, so max ≥ 1, attained at λ = 1 | T + W is a nonempty affine subspace defined over K; sentence is the F-statement for it; true |
| PadicFunctionalAnalysis Downstream consumers entry (added) against 1.3(a) | weights c_j = exp(−p_j) | depth of x = −log max_j exp(−p_j)·\|x_j\|; greatest depth = least weighted max-norm on the affine subspace of vectors leading at i, over K only | entry true; names only §1.3 and §1.5 |
| 1.3(d) averaging under two spins (cites the changed section through 1.3(a)) | `exists_le_of_two_spins` elaborated at this head | signature unchanged; `sorry` the only warning | unchanged |

The rows for all other statements stand as in the previous review, of `872a870`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.3 | PadicFunctionalAnalysis §1.5 | this pull request | yes: the weighted max-norm attains its infimum on every nonempty affine subspace of K^ι, no completeness | changed sentence does not touch the statement used; D01 |
| 1.3 | CompactOperators §1.8 | this pull request | yes: ‖det M‖ ≤ Π a_i·b_i over ultrametric normed commutative rings with ‖1‖ = 1 | unchanged since `872a870` |

- Change since `872a870`: 0 lines in the folder; outside it, 7 insertions and 3 deletions in `TauCetiRoadmap/PadicFunctionalAnalysis/README.md` (one sentence of the added §1.5 reworded, one Downstream consumers entry added); no old line of that roadmap changes against the base, and nothing outside the four folders of the pull request changes.
- Title and description against this head, sentence by sentence: the summary block's hydro theorem (every scene, prime p, ring map v : K → ℂ_p, signal-0 split, level a ≥ 1, a times the Λ-mass plus the payoff of a wet fleet) is the README's headline; its four replacements are differences 2, 4, 5 and 6 of 3.17; the end goal and chain are the README's Summary; the six citations of PadicFunctionalAnalysis §1.5 are at README lines 137, 142, 202, 614, 625 and 692; the supplier folders gain what the description lists and nothing else (CompactOperators 23 lines, PadicFunctionalAnalysis 34, QueueingNetworksAndReversibility 59 and 24 in its `Suggested.lean`); the Lean file imports four Mathlib modules and no roadmap. No sentence is contradicted and no change is left unstated.
- Cross-roadmap citations resolved: the 2 rows above; main's PadicFunctionalAnalysis has no §1.5, and three open pull requests add one (D01).
- Automatic checks: every check passed at this head. My runs: the dependency check printed "depcheck: 151 roadmaps, 783 edges, 0 problem(s)"; the section check printed "sections: 0 finding(s)".
- Elaboration: `lake env lean` on `TauCetiRoadmap/ActivationOfProjectedProductsPartIII/Suggested.lean` gives only the three `sorry` warnings (lines 102, 130, 206).
- `metadata.toml`: `topic = "math.NT"`, `core = true`.
- Filed text: 0 sections compared (the folder is unchanged since `872a870`, where 17 were compared with board issue 41537); departures: none.

Overlap check: as in the previous review, read PressureLawsAndTaggedPacketsPartII, ActivationOfProjectedProductsPartV, ArithmeticTensorProductFormulaPartII, PressureLawsAndTaggedPacketsPartIII and PressureLawsAndTaggedPacketsPartIV; shared objects are owned elsewhere and cited here (inner data and E_r: PressureLawsAndTaggedPacketsPartII §3.10; windows and row names: PressureLawsAndTaggedPacketsPartIII §§1.2, 1.3; sector prices and devices: ArithmeticTensorProductFormulaPartII Layers 5 and 6); chunks, fleets, Wet and payoffs are owned here (2.18). The arrangement was not compared again: no layer added, removed or reordered.

Source independence: changed passages only: 2 passages compared (the reworded sentence of PadicFunctionalAnalysis §1.5 and the new consumers entry), neither taken from a source; largest share OAI26lib, 17 of 18 Locators lines, as in the previous review; contents not compared again (no layer changed): independent.

Research link: the hydro theorem is the engine bound under the activation inequality in the argument for finiteness of Tate–Shafarevich groups (OpenAI 2026, OAI26TSF Theorem 8.45 and Section 8.6, compared in 3.17); 2.8 is the Burke-type exchange behind stationary geometric last passage (Seppäläinen 2009, Lemma 2.3). Rests on the README and on the sources read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published, personal and importance tests: all four headlines and the notions Hydro, Cage, Wet are declarations of the OpenAI collection (Burn/Hot.lean `hydro`, Pivot.lean `two`, Loss.lean `eventually_loss`, Burke/Sky.lean `storm`), read at commit 25d68c0. Field: mathematics (number theory). No cited source is the pull request author's.

## Not verifiable

- The "AI assistance" sentence of the description (the model that ported the package) cannot be checked from the files; the round counts agree with the reports on the board (one package review, two red-team rounds).
- As in the previous review: the OAI26lib files that only locate steps of the outlined routes of 3.13, 3.14 and 3.16, and the library's definition of a nominal datum, were not opened.

## Source issues

- none

## For the human reviewers

- Licence: the three theorems of `TauCetiRoadmap/ActivationOfProjectedProductsPartIII/Suggested.lean` restate, under new names and binders, the OAI26lib declarations `two` (EllipticRank/Apex/Pivot.lean), `eventually_loss` (Loss.lean) and `storm` (Burke/Sky.lean); the roadmap's source manifest records that repository as Apache-2.0.
