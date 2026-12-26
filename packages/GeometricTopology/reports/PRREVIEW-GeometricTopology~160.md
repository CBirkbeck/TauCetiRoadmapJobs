# Review of GeometricTopology (pull request #6794 at bf06185)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 99 lines changed since `bbe1e28`. The three earlier findings are repaired: sewing now requires the gluing map to carry the marked ray `v₋` to `v₊`, the marking definition gives the uncut closed sphere the empty graph with no distinguished edge, and the marked Lego–Teichmüller complex is §9.3.8 while Counting keeps 9.3.1. Two small corrections remain, neither blocking: a consumer entry that points at a Layer 11.6 this roadmap does not have, and a bare `§§0.2 and 5.1` that reads as this roadmap's own sections. Nothing is left for a human to decide beyond final approval.

## C01 — The AlgebraicTopology consumer entry now cites a Layer 11.6 that this roadmap does not have

In `TauCetiRoadmap/GeometricTopology/README.md`, under Downstream consumers (lines 10854–10856), the change replaces "Nothing of AlgebraicTopology is consumed here." by "In the other direction, Layer 11.6 consumes AlgebraicTopology §§4.10 and 8.9 (CW approximation and relative obstruction theory); no section of this roadmap needs Layer 11.6." At this head Layer 11 ends at §11.5 (line 10767), and the README on `main` has no 11.6 either; the layer is added only by #7219. A reader who follows the pointer finds nothing, and the sentence it replaced was true of this text.

Restore the original sentence here and leave the new one to #7219, which adds the layer and, by the merge order the description now states, rebases onto this pull request anyway. The description's sentence that #7219 "must rebase and retain … the corrected AlgebraicTopology §§4.10/8.9 dependency" then needs no change.

## C02 — In §9.3.8, "the modular-functor consumer, §§0.2 and 5.1" reads as this roadmap's own sections

In the third paragraph of §9.3.8 (lines 9784–9785), the repair of the earlier remark on the Lagrangian adapter writes "The Lagrangian construction belongs to the modular-functor consumer, §§0.2 and 5.1." A bare section sign in this README is this roadmap's: its §5.1 is "The exterior of a link" (line 6411) and it has no §0.2. The sections meant are `ModularFunctorsAndAnomalyReconstruction` §0.2 (ordered sewing, where `q*⁻¹(n*L)` is built) and §5.1 (Lagrangian-compatible decompositions), which do exist at this head.

Either drop the numbers here ("belongs to the modular-functor consumer", as §1.7.3 already says) or give them in the ModularFunctorsAndAnomalyReconstruction entry of Downstream consumers, where the roadmap is named.

## Previous findings

- R01 — repaired: the heading at line 9746 is "### 9.3.8 The marked Lego–Teichmüller complex"; item 1 **Counting** of §9.3 (line 9667) keeps 9.3.1; every citation here and in the consumer reads §9.3.8.
- R02 — repaired: §1.7.3 (lines 973–976) now reads "projective-linear map c between their tangent circles satisfying c(v₋)=v₊, so the boundary base points match after blow-up".
- R03 — repaired: §9.3.8 (lines 9752–9755): "A genus-zero cut component with nonempty boundary has a distinguished edge; for an uncut closed sphere the graph is empty and has no distinguished edge."
- C01 (earlier) — repaired, with a new ambiguity: "capped-homology maps of §1.7.3. The Lagrangian construction belongs to the modular-functor consumer, §§0.2 and 5.1" (this report's C02).
- C02 (earlier) — repaired in the description: "This PR also precedes #7219: #7219 must rebase…"; the README additionally pre-writes #7219's sentence (this report's C01).
- N01 (earlier) — repaired: the docstring's "Not statable at the pins" list opens with the marked-surface sewing groupoid (Layer 1.7.3) and the Lego–Teichmüller marking complexes (Layer 9.3.8).

## Verified sound

| Statement | Instances tried | Values computed on the two sides | Result | Change |
|---|---|---|---|---|
| 1.7.3, gluing map with `c(v₋)=v₊` | `v₋=v₊=[e₁]`; `c₀=diag(1,−1)`, `c₁=diag(−1,1)` | Both `det=−1`; `c₀[e₁]=[e₁]` admitted, `c₁[e₁]=[−e₁]` excluded | The earlier counterexample is no longer admissible | none |
| 1.7.3, independence of the admitted `c` | `c₀=diag(1,−1)`, `c'=[[1,1],[0,−1]]` | `c'²=I`; `c'c₀=[[1,−1],[0,1]]`, `det=+1`, fixes `[e₁]`; path `[[1,−t],[0,1]]` fixes `[e₁]` for all t | Two admitted maps differ by a ray-preserving isotopy class | none |
| 1.7.3, base points after blow-up | Boundary circles `P(T_{p±}Σ)` with base points `v±` | `c(v₋)=v₊` identifies base point with base point; without it the images differ by a rotation | The added clause is what the sentence says | none |
| 9.3.8, uncut closed sphere | `S²`, empty cut system | Graph `∅`: 0 edges, 0 distinguished-edge choices, 1 marking; parameterizations by `S_{0,0}`: 1 class | Bijection 1 ↔ 1 holds | none |
| 9.3.8, components with boundary | Disc `n=1`, annulus `n=2`, pants `n=3` | Edges from the vertex: 1, 2, 3; distinguished-edge positions 1, 2, 3 = cyclic rotations of the boundary order | Distinguished edge exists exactly when `n ≥ 1` | none |
| 9.3.8 identifier | Items of §9.3 | Items 1–7 present (9.3.1–9.3.7); next free id 9.3.8; no heading or label opens with 9.3.8 elsewhere | New id, Counting untouched | none |
| §9.3 item 1, Counting | Closed genus 2; four-holed sphere | Cuffs/pants `(3,2)` and `(1,2)` from `3g−3+b`, `2g−2+b` | Statement unchanged from the merge base | none |

Rows for the statements this change does not touch stand as in the previous review, of `bbe1e28`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.7.3, 9.3.8 | no other roadmap on a `*Needs:*` line | — | — | Needs are §§1.1, 1.7, 1.7.2, 1.7.3, 3.3, 9.3, 11.2.1 of this roadmap, Mathlib and Tau Ceti; all seven headings exist |

- Sources: 2 locators read at the text for the changed passages: Andersen–Ueno, math/0611087v1, the gluing construction before Remark 2.3 (orientation-reversing projective-linear `c` with `c(v₋)=v₊`); Bakalov–Kirillov, math/9809057v1, Definition 3.1 (distinguished edge from the vertex; empty graph for `n=0`), with 3.3 and Proposition 3.4. No seeded target lies in a changed passage.
- Consumer citations resolved: `ModularFunctorsAndAnomalyReconstruction` cites GeometricTopology §9.3.8 at five Needs lines and §1.7.3 at seven, none §9.3.1; its §§0.2 and 5.1 exist and hold the Lagrangian construction.
- Automatic checks: all passed. Reruns: `depcheck: 160 roadmaps, 849 edges, 0 problem(s)`; `sections: 0 finding(s) against 8ef1ca21368a (CYCLE, UNRESOLVED and HELD block)`.
- Lean: `Suggested.lean` elaborates, exit 0, 40 `sorry` warnings and nothing else; the change to it is three docstring lines, no declaration touched.
- Record: 11 layers at the merge base, 11 at the head, none retitled; 0 headings removed; the two added headings are 1.7.3 and 9.3.8.
- Fingerprints: 54 units of this folder change, all recorded and read as editorial; each changes only through the sentences added to the Dependencies paragraphs of Layers 1 and 9, which add no requirement to an existing unit. 9.3.1 is again the Counting item on both sides.
- Outside the folder: nothing beyond the pull request's two other roadmap folders and its fingerprint record; `core = true` present.
- Filed text: none found.

Overlap check: read GeometricTopologyPartII, TanglesLongKnotsAndSatellites, DehnSurgeryIntersectionGraphs, SuturedManifoldsAndTautFoliations, GeometrizationAndItsConsequences, SurfacesInFourManifolds, GraphManifolds; nothing shared with the changed passages. #7219 conflicts in this README; the description now states the order (this pull request first).

Source independence: changed passages only; 3 passages compared with 2 sources, none shared beyond the formula `c(v₋)=v₊` and standard terms; Bakalov–Kirillov has the largest share of the additions' locators, 17 of 26; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Andersen–Ueno (2012) uses marked-surface sewing for genus-zero determination of modular functors; Bakalov–Kirillov (2000), Introduction and Theorems 4.9/4.24, gives the coherence of surface parameterizations used to construct them. Andersen–Petersen (2017) constructs modular functors from modular tensor categories. These connections are stated in the sources read and in the consumer's purpose.

Scope: mainstream mathematics — surface topology: Bakalov–Kirillov, Transformation Groups 5 (2000), verified at [Springer](https://link.springer.com/article/10.1007/BF01679714); Andersen–Ueno, Quantum Topology 3 (2012), verified at [EMS](https://ems.press/content/serial-article-files/36768); Andersen–Petersen, Travaux Mathématiques 25 (2017), verified from the [published article's title page](https://findresearcher.sdu.dk/ws/portalfiles/portal/156239854/JEA_W.E.Petersen.pdf). No source author matches jcguu95; native manifolds and homology supply the starting objects.

## Filed text

Filed text: none found.

## Not verifiable

- The head of #7219 was not available to read; that it adds Layer 11.6 with the AlgebraicTopology §§4.10 and 8.9 dependency rests on the previous review's reading of it and on this pull request's description. C01 does not depend on it: the layer is absent from this head and from `main`.
- The untouched text and the seeded sample were not re-certified in this incremental re-review.

## Source issues

- none

## For the human reviewers

- none
