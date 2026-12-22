# Review of ArithmeticTensorPrices (pull request #7654 at 031ad26)
**Verdict:** needs changes

**Summary.** An incremental re-review of the 14 lines changed since `36ed10d`. The mathematical finding of the previous review is repaired: the scaling rule of §9.4 is now proved separately for an empty site space, and the argument is correct. The locator, the usage lists and the fingerprint record are repaired too. One finding remains, and it is about merge order alone: §9.4 rests on SpectralPointsOfPlacedTensors, which is not on main. There are no small corrections and no format notes; the sequencing of the supplier is for a human to settle.

## R01 (P2) — Section 9.4 adds a dependency of a roadmap on main on a supplier that is not on main.

An implementer who takes §9.4 from main after this merge has no text for five of its prerequisites. In `TauCetiRoadmap/ArithmeticTensorPrices/README.md`, the needs line of §9.4 (line 676) cites “SpectralPointsOfPlacedTensors §§1.3, 1.4, 4.1, 4.2 and 5.1”, and the layer's Dependencies paragraph (line 698) repeats it. Those sections exist, and state what is used, at the head `ccb2323` of the open pull request that adds SpectralPointsOfPlacedTensors; the folder `TauCetiRoadmap/SpectralPointsOfPlacedTensors` is absent from main (`30a09c9`), from `Completed` and from this head. The dependency check reports the edge as upward. The same edge is already on main in the older sections of this roadmap, so this change does not create it, but it extends it with a new section, and a roadmap on main may not gain a section whose prerequisites main lacks.

No change to the mathematics is needed. Either SpectralPointsOfPlacedTensors merges first, as the description's merge order already says, and this head is then rechecked against main; or §9.4 is stated in PlanarPricesInPositiveCharacteristic, its one consumer, with a sentence saying that it belongs in ArithmeticTensorPrices Layer 9, and this folder is left unchanged.

## Previous findings

- R01 — not repaired: line 676 still reads “*Needs:* 8.1–8.4, 9.3; SpectralPointsOfPlacedTensors §§1.3, 1.4, 4.1, 4.2 and 5.1”, and the supplier is still absent from main. Written again as R01.
- R02 — repaired: step 2 now splits: “If X is nonempty, read T on a nonempty finite set of sites … If X is empty, every placed tensor is a scalar and restriction is equality of scalars”, and uses that a price system vanishes on at most one point. Both cases recomputed below; no new problem.
- C01 — repaired: §9.4 now ends “Locator: ACT Theorem A.1 (1) (p. 6), the direct-sum rule of the geometric functional; the form for every price system is proved here.” Read at the locator; it supports exactly that.
- C02 — repaired: `goals/fingerprint-changes/ArithmeticTensorPrices-29c94ad2.toml` records Layer 9 as strengthened and 9.1–9.3 as editorial; the statements of 9.1–9.3 are unchanged against main, so the kinds are right.
- N01 — repaired: the entries 1.4, 4.1, 4.2 and 5.1 each end “Also used in 9.4.”, and Downstream consumers names PlanarPricesInPositiveCharacteristic with “5.1, 8.1–8.5, 9.2(b), 9.3(b)–(d) and 9.4”, which is what that roadmap cites.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 9.4 scaling, X empty | K=ℚ, T=1, c=2 | F(2)=0; log₂1+F(1)=0+0; restriction gives only 1≠2, so the route's separate case is needed | rule holds by the zero system | none |
| 9.4 scaling, X one point | T=e₀+e₁ at a, c=3 | 3·I₂ at a sends T to 3T, (1/3)·I₂ back; F(3T)=0=F(T) | cT ≈ T | none |
| 9.4 scaling, scalar padded into nonempty X | T=1 (no legs), X={a,b}, c=5 | on S={a}, dimension 1: matrix [5] sends 1 to 5, [1/5] back; F=0 both | cT ≈ T | none |
| 9.4 scaling, two sites | T=I₂ at a≠b, d=1, c=5 | F(5·I₂)=log₂ rank=1; log₂1+F(I₂)=0+1 | equality | none |
| 9.4 scaling, c=0 (excluded by “Let c ≠ 0”) | T=I₂ | cT=0, F=−∞; log₂0+1=−∞; 8.3's Lean form states the rule for c≠0 | consistent | none |
| 9.4 empty X, other laws | scalars 1, 0, 2 | F(1·2)=0=0+0; F(0)=−∞; no nonempty S, so no block family | flexible laws hold; sum law vacuous | none |
| 9.4 locator | ACT Theorem A.1 (1), printed p. 6 (ACT line 286–289) | item (1): scalar invariance, product additivity, restriction monotonicity, direct sums on S by soft_(W(S)); only for the planar geometric functional | supports the special case as worded | none |
| Downstream sentence | sections of this roadmap cited in PlanarPricesInPositiveCharacteristic | cited: 5.1, 8.1–8.5, 8.4, 8.5, 9.2, 9.2(b), 9.3, 9.3(b), 9.3(d), 9.4 | sentence true | none |
| R01 | supplier on main | 0 folders on main or in Completed; 1 at the open head `ccb2323`; 51 citations of it already in main's README | upward edge, extended by 9.4 | R01 |

The rows of the previous review for the untouched statements of §9.4 (width, product, padding, block families, the direct-sum law, the three Checks) stand as in the previous review, of `36ed10d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 9.4 | SpectralPointsOfPlacedTensors §1.3 | yes, open head `ccb2323` | yes | products of placed tensors group to Kronecker products up to ≈ (first API bullet) |
| 9.4 | SpectralPointsOfPlacedTensors §1.4 | yes, same head | yes | (c): an ordinary sum on a nonempty party type is a restriction of the direct sum |
| 9.4 | SpectralPointsOfPlacedTensors §4.1 | yes, same head | yes | monotone and ⊗-additive on nonzero tensors |
| 9.4 | SpectralPointsOfPlacedTensors §4.2 | yes, same head | yes | δ>0: H=δ·log₂ of a spectral point; δ=0: H vanishes on nonzero tensors |
| 9.4 | SpectralPointsOfPlacedTensors §5.1 | yes, same head | yes | conditions (i), (ii); zero function on single points, 0 when X has fewer than two points; δ(∅)=0 |

- Diff since `36ed10d`: 7 lines replaced in the README (the locator sentence, step 2 of the route, the consumer sentence, four supplier entries); no heading, layer, statement or Lean declaration changed.
- Source locators checked against the text: 1 (ACT Theorem A.1 (1), printed page 6 read from the running head). The seeded sample falls in the changed passages only at §9.4; the other sampled targets are untouched.
- Cross-roadmap citations resolved: 5 supplier sections at the open head of SpectralPointsOfPlacedTensors; the consumer sentence against PlanarPricesInPositiveCharacteristic at this head.
- Elaboration: `Suggested.lean` (unchanged) elaborates with ten `sorry` warnings and nothing else. Library declarations: none newly opened; the empty-site behaviour of restriction is as the previous review found in `TauCeti/LinearAlgebra/CoordTensor/Basic.lean` (`CoordTensor.restrictLE`, `coeff_eq_of_restrictLE_of_isEmpty`).
- Fingerprints: 4 transitions, all classified and read as recorded; 1 strengthened (Layer 9, a new section), 3 editorial (9.1–9.3, text identical to main, only the layer's Dependencies paragraph grew).
- Automatic checks: only the dependency check failed, and it is real (R01). The section check reports 0 findings; the targeted build and the supplier-gap check report nothing. Changes outside the folder: none beyond PlanarPricesInPositiveCharacteristic and the fingerprint record. `core = true` is present.
- Pull request text: the description names §9.4, the Dependencies sentence, the four supplier entries, the consumer sentence and the fingerprint record with its kinds; all agree with this head.
- Filed text: none found.

Overlap check: read ArithmeticTensorPricesPartII, SpectralPointsOfPlacedTensors and PlanarPricesInPositiveCharacteristic for the changed passages; price systems are owned by SpectralPointsOfPlacedTensors §5.1, local prices by ArithmeticTensorPrices §8.4, their conversion by §9.4; nothing else shared. The four other open pull requests that touch this folder merge cleanly with this one, and the description gives their order.

Dependency check output:

    UPWARD: ArithmeticTensorPrices (on main) -> SpectralPointsOfPlacedTensors (#519) at README lines [293, 324, 332, 345, 366, 374]
    depcheck: 80 roadmaps, 294 edges, 1 problem(s)

Section check output:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at ccb2323)
    sections: 0 finding(s) against be383f16f886 (CYCLE, UNRESOLVED and HELD block)

Source independence: changed passages only: 2 passages (the locator sentence and step 2 of the route) compared with 1 source, ACT Theorem A.1 and Section A1; none shared. The change adds 1 locator, to ACT. No layer was added, removed or reordered, so the arrangement was not compared again.

Research link: The README develops the tensor prices and arithmetic comparison questions of OpenAI's ATG and ACT (2026). Section 9.4 supplies the general price-system version of ACT Theorem A.1 (1)'s direct-sum law, used by PlanarPricesInPositiveCharacteristic §§1.4 and 5.1. This rests on the README, the consumer and ACT as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance. Here it does so for ATG, ACT and OAI26lib (OpenAI mathematics collection, unrefereed, read in the cache). The added 9.4 generalises ACT Theorem A.1 (1) and is used by PlanarPricesInPositiveCharacteristic. Field: number theory and tensor rank. The author matches no cited author.

## Filed text

Filed text: none found.

## Not verifiable

- Ban93, Weil1974 and Cassels1967 remain settled as uncertified; no changed passage depends on them.

## Source issues

- none

## For the human reviewers

- SpectralPointsOfPlacedTensors #6836 remains open. The description orders it before this pull request; R01 is the only finding and can be rechecked once that roadmap reaches main. Main's README already cites it in older sections.
