# Review of EndsOfGroups (pull request #6803 at fdb56b5)
**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, and the repair introduces no new problem. §§1.1, 2.1 and 2.3 now cite CoarseGeometryOfGroupsDictionary §1.5 for the count of ends by components, `e_S(G)` and the zero-ends criterion, and keep only what that section does not state (the supremum for every graph, vertex types in any universe, independence of the generating family). There are no small corrections and no format notes; the source-access and licence questions remain for the human reviewers.

## Previous findings

- R01 — repaired: §1.1 says "three facts are cited from CoarseGeometryOfGroupsDictionary §1.5, *Counting ends by components*"; §2.1 proves `Group.numEnds G = e_S(G)`; §2.3 cites the zero-ends criterion; needs lines, Dependencies, scope and supplier contracts name §1.5.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §1.1 `numEnds_eq_card_end`, any universe | ray; line; triangle; `ULift ℤ` line | Ray: supremum 1, one end. Line: `[−n,n]` leaves 2, two ends. Triangle: 0 and 0. `ULift ℤ`: 2 on both sides through the isomorphism with ℤ. | Equal in each; for `Type` it is the supplier's count, as the text now says. | none |
| §1.1 monotonicity (cited) | line, ∅ ⊆ {0}; star with ℕ leaves | Line: 1 ≤ 2. Star (not locally finite): 1 for ∅, 0 for the centre. | Holds under the cited hypotheses; the Check's failure without local finiteness stands. | none |
| §1.1 `numEnds = 0` iff `V` finite, locally finite connected | triangle; ray; line | Finite: no infinite component, 0. Infinite connected: complement of ∅ is one infinite component, so ≥ 1 (ray 1, line 2). | Both directions hold; supplier states it for Cayley graphs only, as the text says. | none |
| §1.1 proof sketch: countably many vertices | ℤ line; regular tree of degree 3 | Balls about a vertex: 2n+1 and 1+3(2ⁿ−1) vertices, finite; countable union covers `V` by connectedness. | A copy on a type in `Type` exists; isomorphism carries components and ends. | none |
| §2.1 `Group.numEnds G = e_S(G)`, `S = Set.range P.val` | C₃, S = {r}; ℤ, S = {1}; ℤ, S = {2, 3} | C₃: 0 and 0. ℤ: 2 and 2 for both generating sets. | Same value; needs connectedness and local finiteness of the Cayley graph, both on the needs line. | none |
| §2.3 / `numEnds_mulCayley_eq_zero_iff` | S₃; ℤ; ℤ² | S₃: 0, finite. ℤ: 2 ≠ 0, infinite. ℤ²: 1 ≠ 0, infinite. | Agrees with the supplier's criterion through §2.1. | none |
| §2.3 Freudenthal–Hopf (statement untouched, paragraph rewritten) | C₃; ℤ²; ℤ; F₂ | 0, 1, 2, ⊤: all in `{0, 1, 2, ⊤}`. | Holds. | none |

Rows for untouched statements stand as in the previous review, of `a35c89e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | CoarseGeometryOfGroupsDictionary §1.5 | main | yes | monotonicity, `ENat.card Γ.end` as the supremum, cofinal families; connected locally finite graph on a vertex type in `Type`, as §1.1 restricts it |
| 2.1 | CoarseGeometryOfGroupsDictionary §1.5 | main | yes | `e_S(G) = ENat.card ((SimpleGraph.mulCayley S).end)`; independence of `S` is "cited, not proved here", as §2.1 says |
| 2.3 | CoarseGeometryOfGroupsDictionary §1.5 | main | yes | `e_S(G) = 0` iff `G` finite, with Mathlib facts stated for `Type` |
| 2.1, 2.3 | CoarseGeometryOfGroupsDictionary §1.4 | main | yes | unchanged use: Cayley distance, change of generators |
| 2.1 | GraphSymmetryAndCayleyGraphs §3.1 | main | yes | `connected_mulCayley_iff`; unchanged |
| 2.3 | GraphSymmetryAndCayleyGraphs §3.2 | main | yes | `mulLeftIso`; unchanged |
| Layer 2 Dependencies | QuasiIsometries §5.2 | open pull request #6800, head 667d896 | yes | finite index and finite kernel still under that heading at the new head |

- Source locators checked against the text: 0 new; the change alters no source locator, and the sampled targets it touches (1.1, 2.1, 2.3) keep the access limits listed below.
- Library declarations opened at the pin: 5 — `SimpleGraph.componentCompl_finite` (`Mathlib/Combinatorics/SimpleGraph/Ends/Defs.lean`, vertex type in `Type u`, which bears out "in any universe"); the `IsEmpty G.end` instance, `end_componentCompl_infinite`, `nonempty_ends_of_infinite` (`Ends/Properties.lean`, vertex type in `Type`, which bears out the restriction); `numEnds` occurs in neither pinned library.
- Cross-roadmap citations resolved: 6 distinct sections (table above); supplier §1.5 and its scope paragraph read in full against the changed passages.
- Description against the head: it already states that §1.5 owns the count, `e_S(G)` and the zero-ends criterion and that §§1.1, 2.1 and 2.3 cite it; new folder, nothing changed outside it, suppliers and where each lives: all as at this head.
- Dependency check: `depcheck: 84 roadmaps, 329 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: 11 UNRESOLVED, all citations of CoarseGeometryOfGroupsDictionary §§1.2, 1.4, 1.5; 0 CYCLE, HELD, NO-NEEDS, UNSECTIONED (output below).
- Elaboration of `TauCetiRoadmap/EndsOfGroups/Suggested.lean`: 17 `sorry` warnings, nothing else; only docstrings changed, no signature, so the signature comparison and the one-tactic probe stand as before.
- Filed text: none found.

```text
UNRESOLVED: TauCetiRoadmap/EndsOfGroups/README.md:111: CoarseGeometryOfGroupsDictionary §1.5: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EndsOfGroups/README.md:166: CoarseGeometryOfGroupsDictionary §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EndsOfGroups/README.md:202: CoarseGeometryOfGroupsDictionary §1.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EndsOfGroups/README.md:202: CoarseGeometryOfGroupsDictionary §1.5: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EndsOfGroups/README.md:225: CoarseGeometryOfGroupsDictionary §1.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EndsOfGroups/README.md:249: CoarseGeometryOfGroupsDictionary §1.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EndsOfGroups/README.md:249: CoarseGeometryOfGroupsDictionary §1.5: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EndsOfGroups/README.md:279: CoarseGeometryOfGroupsDictionary §1.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EndsOfGroups/README.md:300: CoarseGeometryOfGroupsDictionary §1.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EndsOfGroups/README.md:329: CoarseGeometryOfGroupsDictionary §1.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EndsOfGroups/README.md:344: CoarseGeometryOfGroupsDictionary §1.4: no roadmap has that name
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: QuasiIsometries (#6800 at 667d896)
sections: 11 finding(s)
```

Overlap check: read CoarseGeometryOfGroupsDictionary, QuasiIsometries and AsymptoticDimension; CoarseGeometryOfGroupsDictionary §1.5 owns the count of ends by components, `e_S(G)` and the zero-ends criterion, and this roadmap now cites it for them; QuasiIsometries §5.2 owns finite index and finite kernels and is cited; AsymptoticDimension §4.2 consumes §3.1 here. No other roadmap, open or on main, defines the number of ends.

Source independence: changed passages only; the changed passages cite and paraphrase a roadmap on main and Mathlib, no external source, so 0 passages compared with 0 sources. Largest share remains clayMargalit17, 12 of 16 locators; its text and contents could not be read. No layer added, removed or reordered: arrangement not compared again.

Research link: the Freudenthal–Hopf theorem (Hopf 1944, Freudenthal 1945) and the two-ended case (Scott–Wall 1979, Theorem 5.12, as the README cites it) are the base of Stallings' theorem on groups with more than one end (Stallings 1971) and of quasi-isometry classification; this rests on the README's summary and scope.

Scope: mainstream mathematics — geometric group theory. Clay–Margalit (eds.), Princeton University Press 2017; Hopf, Comment. Math. Helv. 16 (1944); Freudenthal, Comment. Math. Helv. 17 (1945); Scott–Wall, LMS Lecture Note Ser. 36, Cambridge University Press 1979. Venues from the DOI resolutions (Springer, Cambridge); the texts were not read.

## Filed text

Filed text: none found.

## Not verifiable

- clayMargalit17, Theorems 10.2–10.6 and 7.6, §§7.5, 10.2, 10.5, Exercises 3 and 14–16: no legal open text was found in the earlier rounds; the change touches none of these locators.
- hopf44, freudenthal45, scottWall79 (Theorem 5.12): behind their publishers' paywalls; stallings71 is cited without a locator.
- The description's sentence that `check_sections.py` passes on a copy of main with the series' open folders added was not reproduced (the tree was not assembled); the section check read with QuasiIsometries at its open head leaves only the citations explained below, which agrees with it.
- The description's statements about who wrote the text and what the author approved.

Automatic checks set aside as false positives: the section check — its eleven unresolved citations are all of CoarseGeometryOfGroupsDictionary §§1.2, 1.4 and 1.5, sections that exist on main with the content used (read there this round); the branch was cut before that roadmap reached main, so the folder is absent from the branch's tree and the citations resolve once it contains main.

## Source issues

- **Error** in pinned Mathlib at `Mathlib/GroupTheory/SpecificGroups/VirtuallyCyclic.lean`, module documentation, TODO: the source says a finitely generated group is virtually cyclic iff it has at most two ends; it should be zero or two ends, since ℤ² has one end and is not virtually cyclic; affects nothing.

## For the human reviewers

- Licence: the README's references name D. Kaysin's `lean-coarse-geometry` as formalising the number of ends, its equality with the cardinality of `SimpleGraph.end` and its quasi-isometry invariance; `Suggested.lean` was not compared with that repository.
- Not tested: clayMargalit17 carries 12 of the 16 source locators and neither its text nor its table of contents could be read, so wording and arrangement were not compared with it.
