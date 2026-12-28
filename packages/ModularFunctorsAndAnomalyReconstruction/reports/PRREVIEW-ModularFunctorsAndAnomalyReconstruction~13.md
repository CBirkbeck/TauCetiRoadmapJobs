# Review of ModularFunctorsAndAnomalyReconstruction (pull request #6794 at 175b610)
**Verdict:** accepted

**Summary.** Accepted: the nine changed lines point the Conventions and the GeometricTopology contract at the two isotopy-class comparisons that GeometricTopology §1.7.3 now asks to prove, and both comparisons are true and stated there. There are no findings, one small correction (the contract credits §9.3.8 with a pants-graph comparison it does not state) and no format notes; nothing blocks. Nothing is left for a human to decide beyond the final approval.

## C01 — The contract says the pants graph and the marked complex are related by a comparison proved in §9.3.8, and §9.3.8 states none

A reader of the contract "From GeometricTopology" (README line 885) who looks for the comparison between the connected pants graph and the simply connected marked complex finds nothing to use. The sentence reads "they are related only through the comparisons proved in §§1.7.3 and 9.3.8". For the first pair, boundary-pointwise Mod(F) against the new groupoid, GeometricTopology §1.7.3 does ask for the bijection on isotopy classes, and §9.3.8 says its transport uses it. For the second pair, §9.3.8 at this head compares only the maximal marking complex with the full one; of the pants graph it says that markings are not "just an undecorated pants decomposition" and, in its Check, that a connected pants graph does not give uniqueness of transition maps. No map from maximal markings to pants decompositions, and no statement about it, is a target there, and §5.1 of this roadmap uses none ("not only the connected pants graph").

The smallest change is to say what is there: that Mod(F) is related to the new groupoid through the comparison of §1.7.3, which §9.3.8's transport uses, and that the pants graph is not used in place of the marked complex. If a comparison is meant (the map forgetting the marking graph of a maximal marking, from the marking graph to the pants graph), it would be stated in GeometricTopology §9.3.8 first.

## Previous findings

- none: the previous report (of `b8c1963`) raised no finding, small correction or format note for this folder.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions: first-jet-fixed and ray-preserving isotopies are related by a bijection on isotopy classes (GeometricTopology §1.7.3) | Linear model; S² with two rayed points; S² with two bare points as the wrong model | Ray stabiliser in GL⁺₂(ℝ) = {(λ,b;0,d): λ,d>0} ≅ ℝ₊²×ℝ, contractible; fibre of the derivative map is the jet-fixed group, so π₀ agree. S², two points: ℤ on both sides; bare points give 1 | true; the ray is needed | none |
| Contract: boundary-pointwise Mod(F) related to the base-point groupoid through §1.7.3 | Annulus; pair of pants; disc | Diff⁺(S¹,pt) ≅ Diff⁺(S¹)/SO(2), contractible; restriction is a fibration with fibre the boundary-pointwise group. Annulus ℤ = ℤ (core twist); pants ℤ³ = ℤ³; disc 1 = 1 | true | none |
| Contract: pants graph related to the marked complex through a comparison proved in §9.3.8 | GeometricTopology §9.3.8 read in full; every occurrence of "pants graph" and "marking complex" in that README | §9.3.8 compares maximal with full marking complex only; the pants graph occurs there only in a negative Check; §9.3 items 1–6 state no map to markings | no such comparison stated | C01 |
| §5.1 (cites §9.3.8's "full relation list") against the revised §9.3.8 | The full complex's list and the maximal version's list | Full: rotation, commutativity, F-symmetry, associativity, cylinder, two triangle/braid, Dehn twist, (4.14)–(4.16). Maximal: now "the complete relation list" of Bakalov–Kirillov §5, a superset of pentagon, triangle, hexagon | §5.1's citation is covered, more fully than before | none |

The rows for untouched statements stand as in the previous review, of `b8c1963`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | GeometricTopology §1.7.3 | this head, `### 1.7.3 Marked surfaces, tangent rays and topological sewing` | yes | Asks for the jet/ray comparison and that it is a bijection on isotopy classes. |
| Exact supplier contracts | GeometricTopology §1.7.3 | this head, same section | yes | Boundary-pointwise against boundary-base-point classes, with the annulus instance. |
| Exact supplier contracts | GeometricTopology §9.3.8 | this head, `### 9.3.8 The marked Lego–Teichmüller complex` | partly | Transport through §1.7.3 is stated; a pants-graph comparison is not (C01). |
| 5.1 | TauCetiRoadmap.GeometricTopology §§1.7.3, 9.3.8 | this head, both sections | yes | Unchanged `*Needs:*` line; read again because both cited sections changed. |
| 5.2, 5.3 | TauCetiRoadmap.GeometricTopology §§1.7.3, 1.7.2 | this head | yes | Unchanged; §1.7.2 is untouched, §1.7.3 only gained the two comparisons. |

- Supplier sections opened: 2 (GeometricTopology §§1.7.3 and 9.3.8 at this head, in full), with the Layer 9 Dependencies sentence and the downstream-consumer entry for this roadmap. No `*Needs:*` line of this folder changed.
- Source locators: none in the changed passages; the seeded sample does not fall in them.
- Library declarations newly opened: 0; no Lean statement changed, and the 11 elaborated signatures are those of the previous review.
- Automatic checks: all passed at this head (targeted build, dependency check, section check, supplier-gap check); none set aside. Reruns below.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ModularFunctorsAndAnomalyReconstruction/Suggested.lean` exited 0 with no diagnostics.
- Pull request text: the paragraph "Latest review repair" names the edits of this head (GeometricTopology §§1.7.3 and 9.3.8, the Layer 9 Dependencies sentence, the consumer citing the same comparisons, the recomputed digest) and agrees with it; no `*Needs:*` line, Lean declaration or target changed. The diff outside the folder is empty after the pull request's own folders and record; `core = true` is present. No unit of this folder changes fingerprint.
- Filed text: none found.

```text
depcheck: 168 roadmaps, 1148 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ReshetikhinTuraevSurgeryInvariants (#6675 at 25ff4f0)
sections: 0 finding(s) against ece7efb6978e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Overlap check: the previous scope readings of TuraevViroCentreComparison, ReshetikhinTuraevSurgeryInvariants, GradedCentresAndHQFTComparison, TuraevViroStateSum, TopologicalQuantumFieldTheories, DiagrammaticCoherence, BraidedFusionAndModularData and InstantonFloerTheory stand; the change adds no object, so nothing new is shared. GeometricTopology owns the mapping-class comparisons and the marking complex; this roadmap only cites them.

Source independence: changed passages only; 2 passages compared (the Conventions sentence and the GeometricTopology contract sentence) with 0 sources, since they cite a roadmap and no source; none shared. AP retains the largest locator share from the earlier full review; no layer was added, removed or reordered, so the arrangement was not compared again.

Research link: AP constructs modular functors from modular tensor categories and develops duality/unitarity; AU uses genus-zero determination to compare conformal-field-theory and Reshetikhin–Turaev modular functors. These are research results in quantum topology, with BK's marking coherence and GM's central-extension geometry as inputs (AP Introduction; AU Introduction, pp. 1–5).

Scope: mainstream mathematics — AP, Travaux Mathématiques 25 (2017), verified in Aarhus's publication record; AU, Quantum Topology 3 (2012), EMS; BK, Transformation Groups 5 (2000), Bakalov's publication list; GM, Forum Mathematicum 25 (2013), arXiv journal reference. The targets concern topology and tensor categories.

## Filed text

Filed text: none found.

## Not verifiable

- The previous limitations on the published AU version, EGNO §8.27.9, Kashiwara–Schapira Theorem A.3.2, and Turaev's and Walker's proofs remain; this incremental review opened no source.
- Bakalov–Kirillov §5 was not reopened: that its relation list before Theorem 5.1 exceeds the pentagon, triangle and hexagon is a statement of GeometricTopology §9.3.8, reviewed with that folder.

## Source issues

- none

## For the human reviewers

- none
