# Review of BrauerPicardHomotopyAndExtensionClassification (pull request #6817 at 5e65d96)

**Verdict:** accepted

**Summary.** Accepted: the 46-line revision repairs the previous citation and dependency remarks without changing the mathematical targets. Hatcher supports the action and orbit bijection, and the conversion to the native left action is correct. There are no findings, small corrections or format notes; the previous arrangement question remains for human confirmation.

## Filed text

Filed text: none found.

## Previous findings

The previous report had no open blocking findings. Its earlier closures and its three nonblocking remarks are accounted for below; line numbers refer to TauCetiRoadmap/BrauerPicardHomotopyAndExtensionClassification/README.md.

- R01 — repaired: §2.4a, lines 308–330, retains the general action, independence of extensions and orbit bijection formerly in §2.5.
- R02 — repaired: the Summary and §§2.3–2.4 still require vanishing of the appropriate obstruction for a torsor and state the empty alternative.
- C01 — repaired: §2.5, lines 343–346, cites the ordered-edge adapter of HigherGroupoidClassifyingSpaces §1.3 through the isomorphism of §1.1.
- C02 — repaired: §2.4a has its own Needs line; §§2.5 and 3.1 cite it independently. Tensor-action classification no longer needs extension assembly through §2.5.
- N01 — repaired: lines 332–336 and the bibliography cite Hatcher Propositions 4A.1–4A.2, printed p. 422, and explain the path-product translation.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §2.4a extension and endpoint definition | X is a point; any connected Y | Endpoint is y; based-map set and free-map set each have one element. | agrees | separated from §2.5 |
| §2.4a independence of extensions | Two extensions with equal starting map and track | Square boundary data agree at corners; terminal-edge track at x₀ is constantly y, giving equal based endpoint classes. | agrees with Hatcher §4.A | same statement |
| §2.4a action law and convention | p=(123), q=(12), a=(12) in S₃ | (pq)a(pq)⁻¹=(23)=p(qaq⁻¹)p⁻¹; traversal of q then p realizes native pq. | left action | convention explained |
| §2.4a sphere specialization | X=S¹, Y=BS₃; p=(123), a=(12) | Forward transport and native conjugation both give (23); inverse transport gives (13). | agrees with pinned action | reference retained |
| §2.4a orbit bijection | X=S¹, Y=BS₃; then Y=BC₃ | S₃: six based classes, orbit sizes 1,2,3, three free classes. C₃: three singleton orbits, three free classes. | agrees | Hatcher locator added |
| §2.4a connectedness hypothesis | X is a point; Y discrete with two points | Based classes: one; free classes: two. Without path-connectedness the proposed orbit bijection fails. | hypothesis necessary | none |
| §2.5 ordered-edge conjugation | X=Y=BS₃; identity and conjugation by (123) | On (12): identity gives (12), transported map gives (23); distinct based classes, one orbit. | supplier adapter supports formula | citation repaired |
| §3.1 independent action quotient | C=Vec_(C₂×C₂), G=C₂; strict permutation actions | Generator images (12) and (23) give distinct based actions; conjugating by (123) identifies their free classes. | §2.4a suffices | prerequisite repaired |

Rows for untouched statements stand as in the previous review of a1c7fc6.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.4a | TauCetiRoadmap.AlgebraicTopology §4.5 | yes, main | yes | CW inclusion HEP and relative cylinder HEP; lines 782–789, 820–827 |
| 2.5 | TauCetiRoadmap.FusionExtensionsAndBrauerPicard §§1.1, 3.2 | yes, main | yes | centre transport and change of neutral marking |
| 2.5 | TauCetiRoadmap.HigherGroupoidClassifyingSpaces §§1.3, 2.1 | yes, this head | yes | ordered-edge adapter, lines 193–199; based mapping comparison |
| 3.1 | TauCetiRoadmap.HigherGroupoidClassifyingSpaces §§2.1–2.2 | yes, this head | yes | based coherent data and fixed-lower-map lifting torsors |
| 3.1 | TauCetiRoadmap.TensorGroupActionsAndEquivariantization §§0.1–0.2 | yes, main | yes | coherent actions, transformations and transport |
| 3.1 | TauCetiRoadmap.CohomologyOfGroups §6.1 | yes, main | yes | normalized cochains for a specified coefficient module |

- Sources: three proposition locators checked in Hatcher, Proposition 0.16 (p. 15), Propositions 4A.1–4A.2 (p. 422), including the proof on pp. 421–422. Cambridge University Press, 2002, and authorized online availability verified on the [author's book page](https://pi.math.cornell.edu/~hatcher/AT/ATpage.html). This section separation repairs an existing target; it adds no new mathematics.
- Pinned library: reopened `FundamentalGroup.mul_def` (Mathlib/AlgebraicTopology/FundamentalGroupoid/FundamentalGroup.lean:44), `TauCeti.homotopyGroupTransport_trans` (TauCeti/Topology/Homotopy/HomotopyGroup/BasepointChange.lean:343), `TauCeti.homotopyGroupMulAction` (TauCeti/Topology/Homotopy/HomotopyGroup/FundamentalGroupAction.lean:138), and `TauCeti.joined_val_iff_exists_homotopyAlong_basedMapSphereHomeomorph` (TauCeti/Topology/MappingSpace/Sphere/Unbased.lean:93).
- Suppliers: six citation groups, covering ten sections of five roadmaps, reopened above; the changed local references resolve to §2.4a.
- Automatic checks: the worker reports every check passed, including the targeted build and supplier-gap check. Independent reruns returned `depcheck: 154 roadmaps, 796 edges, 0 problem(s)` and `sections: 0 finding(s) against bf9de10230f2 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Elaboration: `lake env lean` on Suggested.lean exited successfully without output. The unchanged file has zero declarations; there are no signatures for a `#check` comparison or admitted theorems for a one-tactic probe.
- Pull-request text: seventeen targets and the independent uses of §2.4a agree with this head. The diff against the merge base has no changes outside the two declared roadmap folders; the worktree remains unchanged. Metadata retains `core = true`; no fingerprint record is required for this new folder.
- Filed text: none found.

Overlap check: reread FusionExtensionsAndBrauerPicard, ConcreteFusionCategories and TensorGroupActionsAndEquivariantization on main. Their ownership remains respectively categorical extension data, pointed/pre-metric coordinates and coherent tensor actions; this revision changes none of those boundaries. The open-head/main object search also found EtaleHomotopyTypes §§2.5–2.6: those state pro-simplicial mapping-class transport, whereas §2.4a constructs the CW-space action directly by HEP. AlgebraicTopology §4.5 supplies that HEP, and the pinned sphere action is imported. No new duplicate owner was introduced by separating the existing target.

Source independence: changed passages only: five passages compared with one source, Hatcher (action definition, extension-independence argument, orbit argument, convention explanation and reference entry); no copied expression beyond mathematical notation and standard terminology. Hatcher supplies all three proposition locators in the changed citation passages; ENO remains the principal source overall. The prior independent-arrangement assessment stands: no layer was added, removed or reordered.

Research link: The headline targets are Propositions 7.1 and 7.6 and Theorems 7.7 and 7.12 of Etingof–Nikshych–Ostrik (2010), on the 3-type model of Cegarra–Heredia (2014); the obstruction classes are those of ENO Theorem 1.3, used throughout the classification of graded fusion categories. Rests on the README's sources, read at these locators.

Scope: mainstream mathematics — Etingof–Nikshych–Ostrik, Quantum Topol. 1 (2010), 209–273 (EMS), carries every headline; Cegarra–Heredia, Algebr. Geom. Topol. 14 (2014), 1997–2064, the nerve model. Venues verified from Crossref records in the previous round; no cited work is the pull request author's.

## Not verifiable

- None in the changed source passages. The previous review's limitations remain: published ENO numbering was not compared with arXiv v2, and the sphere-action comparison was inspected, not formally proved.

## Source issues

- none

## For the human reviewers

- §§3.1–3.3 follow ENO §§7.6–7.8; the previous audit counted 36 of 39 in-text locators to ENO. The remaining sections do not map one to one. The previous assessment of independent arrangement remains for your confirmation.
