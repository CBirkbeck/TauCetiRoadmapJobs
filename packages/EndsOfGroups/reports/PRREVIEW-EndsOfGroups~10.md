# Review of EndsOfGroups (pull request #6803 at 7cdb3ef)
**Verdict:** accepted

**Summary.** Accepted: the changed proof sketches and the arbitrary-alphabet tree comparison introduce no blocking defect. The previous ownership repair remains in place. There are no small corrections or format notes; the earlier source-access and licence questions remain for human reviewers.

## Previous findings

- R01 — repaired: §§1.1, 2.1 and 2.3 still cite CoarseGeometryOfGroupsDictionary §1.5 for counting ends, `e_S(G)` and the zero-ends criterion; the new proof sketches do not reclaim those results.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Opening: supremum of component counts | line; degree-three tree, balls of radius r ≥ 0 | Line: supremum 2. Tree: counts 3·2ʳ, supremum ⊤; no finite cut attains ⊤. | Supremum handles the unbounded case. | correct replacement of “largest” |
| §2.3: finite supremum attained and stable under enlargement | hypothetical m = 3, 4; tripod control | Integer counts bounded by m attain m; monotonicity keeps larger cuts at m. Tripod: 3 before and after enlargement. | Attainment and enlargement are justified. | none |
| §2.3: translated cut contradiction | hypothetical m = 3, 4; actual groups S₃, ℤ², ℤ, F₂ | 2(m−1) = 4 > 3; 6 > 4. Actual end counts: 0, 1, 2, ⊤. | Finite maximality supplies the contradiction; tripod lacks translations. | none |
| §3.1: free-group simple graph is a tree | alphabet sizes 0, 1, 2; infinite alphabet | One vertex, line, four-regular tree: connected, no cycles. Infinite alphabet: unique reduced path, no cycles, infinite valence. | No finiteness assumption is needed for the tree statement. | none |
| §3.1: signed-letter dart bijection | F₂, g = a, signed letter b | Dart (a,b) maps to (a,ab); reversal (ab,b⁻¹) maps to (ab,a). Both reverse twice to (a,ab). | Sources and reversal agree; cancellation recovers the unique signed letter. | none |
| §3.1: degrees and ends | ranks n = 0, 1, 2 | Degrees 0, 2, 4 = 2n; ends 0, 2, ⊤. Rank-two balls leave 4·3ʳ infinite components. | Degree bound applies exactly when n ≥ 2. | none |
| §3.1: free abelian comparison used by the rewritten route | ranks n = 0, 1, 2 | Ends 0, 2, 1. Outside a square in ℤ² there is one infinite component, matching the box product. | Rank-two threshold retained. | none |
| §4.1: nesting and signed index | ℤ, K = {0}, A = positive integers; translations ±2 | +2: gA = {3,4,…}, index 0−2 = −2. −2: gA = {−1,0,1,…}, index 2−0 = 2. | Both strict containments and signs hold. | none |
| §4.1: finite kernel, nonzero image | ℤ × C₂, K = {0} × C₂ | Translation (k,ε) has index −2k; kernel {0} × C₂ has size 2; image 2ℤ is nonzero. | Kernel lies in KK⁻¹, which also has size 2. | none |
| §4.1: index-two subgroup and characterization | D∞ with Cayley generators s, rs; S₃; ℤ² | D∞: rotation shifts line by 2, index −2; reflection exchanges tails, subgroup index 2. Ends: 2, 0, 1 respectively. | Infinite virtually cyclic condition holds only for D∞ among these examples. | none |

Rows for untouched statements stand as in the previous review, of `fdb56b5`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 | CoarseGeometryOfGroupsDictionary §1.4 | main | yes | finite word-metric balls and Cayley distance |
| 2.3 | CoarseGeometryOfGroupsDictionary §1.5 | main | yes | component counts, monotonicity, zero-ends criterion; universe extension remains §1.1 here |
| 2.3 | GraphSymmetryAndCayleyGraphs §3.2 | main | yes | left translations are graph automorphisms |
| 3.1 | CoarseGeometryOfGroupsDictionary §1.4 | main | yes | Cayley distance and change of generators |
| 4.1 | CoarseGeometryOfGroupsDictionary §1.4 | main | yes | word metric and finite balls |
| 4.1 | GraphSymmetryAndCayleyGraphs §3.2 | main | yes | left translations preserve components |
| Layer 2 Dependencies | QuasiIsometries §5.2 | open pull request #6800 at 8f33da8 | yes | finite-index subgroups and finite kernels; unchanged citation rechecked |
| 3.1, scope | OperatorKTheory §7.3 | main | yes | finite-rank tree and reduced-path interface; cited as overlap, not as a prerequisite |

- Sources: 0 new external locators; seeded targets touched are §§2.3, 3.1 and 4.1. External text remains unavailable as below; the new library-based route was checked directly.
- Pinned declarations opened: `TauCeti.SerreGraph.cayley` and `cayley_isTree` (TauCeti/Combinatorics/Graph/Serre/Cayley.lean:61,197), `SimpleGraph.toSerreGraph` (Serre/Basic.lean:918), `SimpleGraph.isTree_toSerreGraph_iff` (Serre/OfSimpleGraph.lean:255), `TauCeti.SerreGraph.Iso.isTree_iff` (Serre/Tree.lean:398).
- Cross-roadmap checks: 7 distinct supplier/overlap sections above, plus CoarseGeometryOfGroupsDictionary §1.2 and GraphSymmetryAndCayleyGraphs §3.1; the earlier ownership repair remains valid.
- Lean: direct elaboration passed with 17 `sorry` warnings only; a separate `#check @name` probe passed for all 18 actual declarations, with no lost binders. No Lean statement changed; the tree comparison requires a dart isomorphism, not one existing lemma.
- Automatic checks: targeted build, dependency check and supplier-gap check passed; the section check has only the 11 false positives explained below; no other failed check was reported.
- Pull-request text: new-folder scope, suppliers and retained targets agree with this head; no files outside EndsOfGroups changed. No section or target was added or removed by this update.
- Filed text: none found.

Dependency and section check output:

```text
depcheck: 149 roadmaps, 762 edges, 0 problem(s)
UNRESOLVED: TauCetiRoadmap/EndsOfGroups/README.md:113: CoarseGeometryOfGroupsDictionary §1.5: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EndsOfGroups/README.md:168: CoarseGeometryOfGroupsDictionary §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EndsOfGroups/README.md:204: CoarseGeometryOfGroupsDictionary §1.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EndsOfGroups/README.md:204: CoarseGeometryOfGroupsDictionary §1.5: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EndsOfGroups/README.md:227: CoarseGeometryOfGroupsDictionary §1.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EndsOfGroups/README.md:252: CoarseGeometryOfGroupsDictionary §1.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EndsOfGroups/README.md:252: CoarseGeometryOfGroupsDictionary §1.5: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EndsOfGroups/README.md:289: CoarseGeometryOfGroupsDictionary §1.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EndsOfGroups/README.md:311: CoarseGeometryOfGroupsDictionary §1.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EndsOfGroups/README.md:344: CoarseGeometryOfGroupsDictionary §1.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EndsOfGroups/README.md:359: CoarseGeometryOfGroupsDictionary §1.4: no roadmap has that name
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: QuasiIsometries (#6800 at 8f33da8)
sections: 11 finding(s) against b6636c4de357 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Overlap check: read CoarseGeometryOfGroupsDictionary, QuasiIsometries, AsymptoticDimension, HyperbolicGroups, GrowthOfGroups, DehnFunctions, LamplighterGroups, ThompsonGroupF, OperatorKTheory and the relevant FreeGroupsAndLimitGroups text. The dictionary owns component counting and word metrics; QuasiIsometries owns finite-index and finite-kernel invariance of word metrics; AsymptoticDimension consumes the tree statement here. OperatorKTheory §7.3 owns its finite-rank tree interface. The pinned Tau Ceti owns the arbitrary-alphabet Serre tree; EndsOfGroups §3.1 supplies its comparison with the simple Cayley graph. The other scopes add no competing ownership of the changed results.

Source independence: changed passages only; 2 passages compared with the 2 cited pinned Tau Ceti modules, with no copied nonmathematical wording found. The changed external-source proof sketches could not be compared with their texts. Largest share remains clayMargalit17, 12 of 16 locators; its text and contents remain unavailable. No layer was added, removed or reordered, so arrangement was not compared again.

Research link: the Freudenthal–Hopf theorem (Hopf 1944, Freudenthal 1945) and the two-ended case (Scott–Wall 1979, Theorem 5.12, as the README cites it) are the base of Stallings' theorem on groups with more than one end (Stallings 1971) and of quasi-isometry classification; this rests on the README's summary and scope.

Scope: mainstream mathematics — geometric group theory. Clay–Margalit (eds.), Princeton University Press 2017; Hopf, Comment. Math. Helv. 16 (1944); Freudenthal, Comment. Math. Helv. 17 (1945); Scott–Wall, LMS Lecture Note Ser. 36, Cambridge University Press 1979. Venues from the DOI resolutions (Springer, Cambridge); the texts were not read.

## Filed text

Filed text: none found.

## Not verifiable

- clayMargalit17: the earlier search found no legal open text; the changed sketches in §§2.3 and 4.1 cannot be certified against Theorem 10.4 and §7.5, or compared for wording.
- hopf44, freudenthal45 and scottWall79 (Theorem 5.12): the earlier publisher access limits remain; stallings71 has no locator. No source or external locator was added.
- The description's claim about a successful section check on an assembled series tree, and its authorship/approval claims, were not independently reproduced.

Automatic checks set aside as false positives: the section check — its eleven unresolved citations name CoarseGeometryOfGroupsDictionary §§1.2, 1.4 and 1.5, which were opened on main and supply the stated inputs; that roadmap is absent from this older branch tree.

## Source issues

- **Error** in pinned Mathlib at `Mathlib/GroupTheory/SpecificGroups/VirtuallyCyclic.lean`, module documentation, TODO, line 29: the source says finite generation makes virtual cyclicity equivalent to having at most two ends; it should be zero or two ends, since ℤ² has one end and is not virtually cyclic; affects nothing.

## For the human reviewers

- Licence: the README's references name D. Kaysin's `lean-coarse-geometry` as formalising the number of ends, its equality with the cardinality of `SimpleGraph.end` and its quasi-isometry invariance; `Suggested.lean` was not compared with that repository.
- Not tested: clayMargalit17 carries 12 of the 16 source locators and neither its text nor its table of contents could be read, so wording and arrangement were not compared with it.
