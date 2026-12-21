# Review of EndsOfGroups (pull request #6803 at a35c89e)
**Verdict:** needs changes

**Summary.** Changes are still needed: the files are as the previous review read them, so §§1.1, 2.1 and 2.3 still state the count of ends by components, the number of ends of a group and the zero-ends criterion, which CoarseGeometryOfGroupsDictionary §1.5 on main owns. The rewritten description is accurate at this head, including its account of that overlap and of the repository's checks, and repairs the earlier small correction. There are no small corrections and no format notes; the source-access and licence questions remain for the human reviewers.

## R01 (P2) — The count of ends by components and the zero-ends criterion have two owners

An implementer of this roadmap is asked to prove what an earlier roadmap already plans, and the two texts each claim the object. In `TauCetiRoadmap/EndsOfGroups/README.md`, §1.1 (lines 84–92) asks, for a locally finite connected graph, for the finiteness and monotonicity of the count of infinite components, its computation over a cofinal family of finite sets, its equality with `ENat.card G.end`, and that it vanishes iff the vertex set is finite; §2.1 (lines 166–171) defines the number of ends of a group; the first item of §2.3 (line 210) is the zero-ends criterion; and the ownership paragraph (lines 339–343) claims all of it. On main, `TauCetiRoadmap/CoarseGeometryOfGroupsDictionary/README.md` §1.5 defines `e_S(G) = ENat.card ((SimpleGraph.mulCayley S).end)`, proves `e_S(G) = 0` iff `G` is finite, and proves under "Counting ends by components" the monotonicity, the equality of `ENat.card Γ.end` with the supremum over finite sets and the cofinal form, for connected locally finite graphs on a vertex type in `Type`; its scope section claims "the number of ends of a finitely generated group, and its count by the infinite components" and names §§1.1 and 2.1 of this roadmap as its 1.5. The description states the overlap correctly and leaves it open ("Whether these sections give way to a citation of §1.5 is for the author to decide"); a roadmap on main is earlier than an open one, so the citation goes from here to there.

The smallest change: cite CoarseGeometryOfGroupsDictionary §1.5 for the monotonicity, the cofinal computation, the equality with the cardinality of Mathlib's ends and the zero-ends criterion, and add it to the needs lines of §§1.1, 2.1 and 2.3, the Dependencies of Layers 1 and 2, the "Left to CoarseGeometryOfGroupsDictionary" line and the supplier contracts. What is this roadmap's own stays and says how it differs: the supremum definition for every graph (the two-rays Check), the extension to vertex types in any universe, the identification of `Group.numEnds G` with `e_S(G)` for `S = Set.range P.val`, independence of the generating family, and everything from §1.3 on. `numEnds_eq_card_end` and `numEnds_mulCayley_eq_zero_iff` may stay in `Suggested.lean` as the comparison with the supplier's count, their docstrings saying so. The description's overlap paragraph then becomes the statement of that supply.

## Previous findings

- R01 — not repaired: README §§1.1, 2.1, 2.3 and lines 339–343 are unchanged; the description says "Overlap, not resolved". Written again as R01.
- C01 — repaired: the description now says `roadmap_ids.py` passes on this branch and that the branch's older topic checker "rejects the key `core`, which the one on `main` accepts"; both confirmed by running them.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §1.1 supremum definition against `ENat.card G.end` | ray; line; triangle | Ray: removing `{0..n}` leaves 1 infinite tail, 1 end. Line: `[−n,n]` leaves 2, 2 ends. Triangle: 0, no ends. | 1 = 1, 2 = 2, 0 = 0; same as supplier §1.5's count. | R01: cite §1.5. |
| §1.1 monotonicity | line, K = ∅ ⊆ L = {0}; star with ℕ leaves | Line: 1 ≤ 2. Star (not locally finite): 1 for ∅, 0 for the centre. | Holds with local finiteness, fails without; supplier states the same hypothesis. | R01: cite §1.5. |
| §2.1 group count against `e_S(G)` | C₃, S = {r}; ℤ, S = {1} | C₃: supremum 0, `ENat.card end` 0. ℤ: 2 and 2. | Same invariant on the common domain. | R01: identify with supplier. |
| §2.3 zero ends iff finite | S₃; ℤ | S₃: count 0, finite. ℤ: count 2 ≠ 0, infinite. | Both directions agree; identical to supplier's first API item. | R01: cite §1.5. |
| Description: virtually cyclic iff zero or two ends | C₃; ℤ; ℤ² | Ends 0, 2, 1; virtually cyclic yes, yes, no. "≤ 2" would admit ℤ². | The description's reading is right; pinned Mathlib TODO is not. | Source issue below. |

Rows for untouched statements stand as in the previous review, of `a35c89e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | CoarseGeometryOfGroupsDictionary §1.2 | main | yes | heading resolved this round; content as read in the previous review |
| 2.1, 2.2, 2.3, 3.1, 3.2, 4.1, 4.2 | CoarseGeometryOfGroupsDictionary §1.4 | main | yes | Cayley distance, change of generators, quasi-isometric groups; reread |
| 2.1 | GraphSymmetryAndCayleyGraphs §3.1 | main | yes | `connected_mulCayley_iff` |
| 2.3, 4.1 | GraphSymmetryAndCayleyGraphs §3.2 | main | yes | `mulLeftIso` |
| 2.2 | QuasiIsometries §5.2 | open pull request #6800, head d4a2c11 | yes | finite index, finite kernel; named in the description |

- Source locators checked against the text: 0 new; no locator changed and the ten sampled targets keep the access limits listed below.
- Library declarations opened at the pin: 7 — `SimpleGraph.end`, `componentCompl_finite` (`Mathlib/Combinatorics/SimpleGraph/Ends/Defs.lean`), the `IsEmpty G.end` instance, `end_componentCompl_infinite`, `nonempty_ends_of_infinite` (`Ends/Properties.lean`), the TODO of `Mathlib/GroupTheory/SpecificGroups/VirtuallyCyclic.lean`, `TauCeti.fintypeNeighborSetMulCayley` (`TauCeti/Combinatorics/SimpleGraph/Cayley/Basic.lean`); `numEnds` occurs in neither pinned library.
- Cross-roadmap citations resolved: 5 distinct sections (table above); supplier §1.5 read in full against §§1.1, 2.1, 2.3.
- Description against the head: new folder, nothing changed outside it, the three suppliers and where each lives, QuasiIsometries §5.2 at its open head, the ten series roadmaps' import headers (none imports another roadmap), the overlap paragraph, `roadmap_ids.py` passing, the branch's topic checker rejecting `core` and main's accepting it, CI testing a merge with main: all confirmed.
- Dependency check: `depcheck: 63 roadmaps, 225 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: 8 UNRESOLVED, all citations of CoarseGeometryOfGroupsDictionary; 0 CYCLE, HELD, NO-NEEDS, UNSECTIONED (output below).
- Elaboration of `TauCetiRoadmap/EndsOfGroups/Suggested.lean`: 17 `sorry` warnings, nothing else; file unchanged, so the signature comparison and the one-tactic probe stand as before.

```text
UNRESOLVED: TauCetiRoadmap/EndsOfGroups/README.md:150: CoarseGeometryOfGroupsDictionary §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EndsOfGroups/README.md:178: CoarseGeometryOfGroupsDictionary §1.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EndsOfGroups/README.md:201: CoarseGeometryOfGroupsDictionary §1.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EndsOfGroups/README.md:222: CoarseGeometryOfGroupsDictionary §1.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EndsOfGroups/README.md:251: CoarseGeometryOfGroupsDictionary §1.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EndsOfGroups/README.md:272: CoarseGeometryOfGroupsDictionary §1.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EndsOfGroups/README.md:301: CoarseGeometryOfGroupsDictionary §1.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EndsOfGroups/README.md:316: CoarseGeometryOfGroupsDictionary §1.4: no roadmap has that name
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: QuasiIsometries (#6800 at d4a2c11)
sections: 8 finding(s)
```

Overlap check: read CoarseGeometryOfGroupsDictionary, QuasiIsometries and AsymptoticDimension; CoarseGeometryOfGroupsDictionary §1.5 owns the count of ends by components, `e_S(G)` and the zero-ends criterion (R01); QuasiIsometries §5.2 owns finite index and finite kernels and is cited; AsymptoticDimension §4.2 consumes §3.1 here.

Source independence: changed passages only; the description quotes no source and the files did not change, so 0 passages compared with 0 sources. Largest share remains clayMargalit17, 12 of 16 locators; its text and contents could not be read. No layer added, removed or reordered: arrangement not compared again.

Research link: the Freudenthal–Hopf theorem (Hopf 1944, Freudenthal 1945) and the two-ended case (Scott–Wall 1979, Theorem 5.12, as the README cites it) are the base of Stallings' theorem on groups with more than one end (Stallings 1971) and of quasi-isometry classification; this rests on the README's summary and scope.

Scope: mainstream mathematics — geometric group theory. Clay–Margalit (eds.), Princeton University Press 2017; Hopf, Comment. Math. Helv. 16 (1944); Freudenthal, Comment. Math. Helv. 17 (1945); Scott–Wall, LMS Lecture Note Ser. 36, Cambridge University Press 1979. Venues from the DOI resolutions (Springer, Cambridge); the texts were not read.

## Not verifiable

- clayMargalit17, Theorems 10.2–10.6 and 7.6, §§7.5, 10.2, 10.5, Exercises 3 and 14–16: no legal open text was found in the earlier rounds; the ten sampled targets are unchanged.
- hopf44, freudenthal45, scottWall79 (Theorem 5.12): behind their publishers' paywalls; stallings71 is cited without a locator.
- The description's sentence that `check_sections.py` passes on a copy of main with the series' open folders added was not reproduced (the tree was not assembled); the section check read with QuasiIsometries at its open head leaves only the citations explained below, which agrees with it.
- The description's statements about who wrote the text and what the author approved.

Automatic checks set aside as false positives: the section check — its eight unresolved citations are all of CoarseGeometryOfGroupsDictionary §§1.2 and 1.4, sections that exist on main with the content used; the branch was cut before that roadmap reached main, so the folder is absent from the branch's tree and the citations resolve once it contains main.

## Source issues

- **Error** in pinned Mathlib at `Mathlib/GroupTheory/SpecificGroups/VirtuallyCyclic.lean`, module documentation, TODO: the source says a finitely generated group is virtually cyclic iff it has at most two ends; it should be zero or two ends, since ℤ² has one end and is not virtually cyclic; affects nothing.

## For the human reviewers

- Licence: the README's references name D. Kaysin's `lean-coarse-geometry` as formalising the number of ends, its equality with the cardinality of `SimpleGraph.end` and its quasi-isometry invariance; `Suggested.lean` was not compared with that repository.
- Not tested: clayMargalit17 carries 12 of the 16 source locators and neither its text nor its table of contents could be read, so wording and arrangement were not compared with it.
