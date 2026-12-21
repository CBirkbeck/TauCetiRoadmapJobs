# Review of EndsOfGroups (pull request #6803 at a35c89e)
**Verdict:** needs changes

**Summary.** Changes remain necessary because §§1.1, 2.1 and 2.3 still claim results owned by CoarseGeometryOfGroupsDictionary §1.5 on main. The rewritten description repairs the previous explanation of unresolved citations, but leaves that ownership conflict unresolved. There is one small correction about the description's metadata-check claim and no format notes; the previous source-access and licence questions remain for human reviewers.

## R01 (P2) — The count of ends and the zero-ends criterion still have two owners

An implementer is still asked to develop results already assigned to an earlier roadmap. In `TauCetiRoadmap/EndsOfGroups/README.md`, §1.1, lines 84–91, asks for monotonicity, cofinal computation and equality with the cardinality of Mathlib's ends; §2.1, lines 166–171, defines the group invariant; and §2.3, line 210, asks for the zero-ends criterion. The ownership paragraph, lines 339–343, still claims these objects here. On main, `TauCetiRoadmap/CoarseGeometryOfGroupsDictionary/README.md`, §1.5, lines 254–287, defines the group count and states those results for connected locally finite graphs on vertex types in `Type`; lines 1236–1237 and 1278–1280 explicitly claim ownership. The rewritten description accurately acknowledges the overlap, but its sentence “Whether these sections give way to a citation of §1.5 is for the author to decide” leaves the required single ownership unsettled.

Cite CoarseGeometryOfGroupsDictionary §1.5 for the overlapping definitions and results, including the zero-ends criterion, and reflect that supply in the affected needs lines, dependencies and ownership/contracts. Keep the general-graph supremum definition and the universe-polymorphic extension, explicitly distinguishing them from the supplied result; keep generator independence and the later ends theorems. Identify the group count with the supplier's count for `S = Set.range P.val`. The comparison signatures can remain with docstrings explaining that distinction. Once the files do this, replace the description's unresolved-overlap paragraph with that supply relationship.

## C01 — The description's claim that both metadata checks pass needs to identify the checkout

The sentence “`check_roadmap_topics.py` and `roadmap_ids.py` pass” does not describe this branch alone. Its topic checker rejects `core = true` in `TauCetiRoadmap/EndsOfGroups/metadata.toml`, line 2: `.github/scripts/check_roadmap_topics.py`, line 120, accepts only the older key set. The id checker passes. Main's version of the topic checker includes `core` in its accepted keys at line 51, so the metadata itself needs no change. Say: “The id check passes on this branch; its older topic checker rejects `core`, which main's checker accepts.”

## Previous findings

- R01 — not repaired: §§1.1, 2.1 and 2.3 and the ownership paragraph are unchanged; the description still labels the overlap unresolved. Carried as R01.
- C01 — repaired: the description now explains that CoarseGeometryOfGroupsDictionary is on main but absent from this older branch, and that its citations resolve once the branch contains main.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §1.1 supremum definition | Ray; two disjoint rays | Removing initial segments leaves respectively 1 and 2 infinite tails; suprema 1 and 2. | Definition distinguishes disconnected inputs. | R01: retain generality. |
| §1.1 finite components and monotonicity | Integer line, K = ∅, L = {0} | Component counts 1 and 2, both finite; infinite counts 1 ≤ 2; both tails lie in the original component. | Agrees with supplier. | R01: cite §1.5. |
| §1.1 cofinal computation | Integer line, Kₙ = [−n,n] | Each complement has 2 infinite components; supremum over balls = 2 = supremum over finite sets. | Agrees with supplier. | R01: cite §1.5. |
| §1.1 equality with Mathlib's ends | Finite triangle; integer line | Triangle: supremum 0, compatible ends 0. Line: supremum 2, compatible choices are the two tails, cardinality 2. | 0 = 0; 2 = 2. | R01: comparison with supplied result. |
| §2.1 group count | C₃ with one generator; ℤ with generator 1 | C₃: supremum 0 = e_S(C₃). ℤ: supremum 2 = e_S(ℤ). | Same invariant on overlapping domain. | R01: identify with supplier. |
| §2.3 zero ends iff finite | S₃; ℤ | S₃: 0 = 0 and finite, both true. ℤ: 2 = 0 and finite, both false. | Both directions agree. | R01: cite §1.5. |
| Description: virtually cyclic means zero or two ends | C₃; ℤ; ℤ² | End counts 0, 2, 1; virtually cyclic true, true, false. “At most two” incorrectly includes ℤ². | Description's correction is sound. | Source issue below. |

Rows for untouched statements stand as in the previous review of `a35c89e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | CoarseGeometryOfGroupsDictionary §1.2 | main | yes | Coarse inverses and translation of constants. |
| 2.1 | CoarseGeometryOfGroupsDictionary §1.4 | main | yes | Cayley distance and change of generators. |
| 2.1 | GraphSymmetryAndCayleyGraphs §3.1 | main | yes | Cayley connectivity. |
| 2.2 | CoarseGeometryOfGroupsDictionary §1.4 | main | yes | Quasi-isometry of finitely generated groups. |
| 2.2 | QuasiIsometries §5.2 | #6800 head | yes | Finite index and finite kernels; declared dependency. |
| 2.3 | CoarseGeometryOfGroupsDictionary §1.4 | main | yes | Cayley distance; §1.5 is the uncited overlap. |
| 2.3 | GraphSymmetryAndCayleyGraphs §3.2 | main | yes | Left multiplication automorphisms. |
| 3.1 | CoarseGeometryOfGroupsDictionary §1.4 | main | yes | Cayley distance and change of generators. |
| 3.2 | CoarseGeometryOfGroupsDictionary §1.4 | main | yes | Word metrics for generating families. |
| 4.1 | CoarseGeometryOfGroupsDictionary §1.4 | main | yes | Cayley distance. |
| 4.1 | GraphSymmetryAndCayleyGraphs §3.2 | main | yes | Left multiplication automorphisms. |
| 4.2 | CoarseGeometryOfGroupsDictionary §1.4 | main | yes | Quasi-isometry of finitely generated groups. |

- Source locators newly checked: 0; no locator changed; the ten seeded targets retain the previous source-access limitations.
- Pinned library definitions/results opened: 7 in `Mathlib/Combinatorics/SimpleGraph/Ends/Defs.lean` (lines 33, 43, 226), `Ends/Properties.lean` (lines 26, 35, 48) and `Mathlib/GroupTheory/SpecificGroups/VirtuallyCyclic.lean` (line 47); its TODO at lines 28–29 was also read.
- Cross-roadmap citations resolved: 12 occurrences, 5 distinct supplier sections; the overlapping §1.5 was separately compared at main.
- Description checks: the new-folder status, exclusive folder scope, stated targets, three suppliers, ten series members' import headers and CI merge configuration agree with the files; metadata checking has the qualification in C01.
- Automatic gate: all text/form/content scans pass except nine branch-local unresolved citations and absence from its default order; the candidate-order result is `depcheck: 55 roadmaps, 187 edges, 0 problem(s)`.
- Section check: 9 UNRESOLVED, 0 CYCLE, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED; all nine targets resolved directly above. Output reproduced below.
- Targeted build and direct elaboration pass with 17 `sorry` warnings only; scratch `#check @name` checks all 18 actual declarations, with no lost hypothesis or changed signature. The earlier one-tactic assessment stands.
- No tracked worktree change and no PR change outside `TauCetiRoadmap/EndsOfGroups/`; zero changed file lines since the previous review.

```text
depcheck: 55 roadmaps, 187 edges, 0 problem(s)
UNRESOLVED: TauCetiRoadmap/EndsOfGroups/README.md:150: CoarseGeometryOfGroupsDictionary §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EndsOfGroups/README.md:178: CoarseGeometryOfGroupsDictionary §1.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EndsOfGroups/README.md:201: CoarseGeometryOfGroupsDictionary §1.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EndsOfGroups/README.md:201: QuasiIsometries §5.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EndsOfGroups/README.md:222: CoarseGeometryOfGroupsDictionary §1.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EndsOfGroups/README.md:251: CoarseGeometryOfGroupsDictionary §1.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EndsOfGroups/README.md:272: CoarseGeometryOfGroupsDictionary §1.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EndsOfGroups/README.md:301: CoarseGeometryOfGroupsDictionary §1.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/EndsOfGroups/README.md:316: CoarseGeometryOfGroupsDictionary §1.4: no roadmap has that name
sections: 9 finding(s) against b6636c4de357 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Overlap check: reread CoarseGeometryOfGroupsDictionary, QuasiIsometries and AsymptoticDimension within the incremental scope; CoarseGeometryOfGroupsDictionary §1.5 owns the shared count of ends (R01), QuasiIsometries §5.2 supplies finite index and finite kernels, and AsymptoticDimension §4.2 cites this roadmap's free-group tree theorem. The remaining unchanged overlap audit stands as previously reviewed.

Source independence: changed passages only; 0 passages compared with 0 external sources, whose access limitations are unchanged. Largest share remains clayMargalit17, 12 of 16 locators; its text and contents remain untested. No layer was added, removed or reordered, so arrangement was not reassessed.

Research link: the Freudenthal–Hopf theorem (Hopf 1944, Freudenthal 1945) and the two-ended case (Scott–Wall 1979, Theorem 5.12, as the README cites it) are the base of Stallings' theorem on groups with more than one end (Stallings 1971) and of quasi-isometry classification; this rests on the README's summary and scope.

Scope: mainstream mathematics — geometric group theory. Clay–Margalit (eds.), Princeton University Press 2017; Hopf, Comment. Math. Helv. 16 (1944); Freudenthal, Comment. Math. Helv. 17 (1945); Scott–Wall, LMS Lecture Note Ser. 36, Cambridge University Press 1979. Venues from the DOI resolutions (Springer, Cambridge); the texts were not read.

## Not verifiable

- clayMargalit17, Theorems 10.2–10.6, 7.6, §§7.5, 10.2, 10.5 and Exercises 3, 14–16: the previous review found no legal open text; all ten seeded targets are unchanged.
- hopf44 and freudenthal45: previously inaccessible behind their publishers' paywalls; no new locator.
- scottWall79, Theorem 5.12: the publisher supplied no open text in the previous review.
- stallings71: no locator is given; no text sought in this incremental review.
- The description reports that, in a combined tree, every section's prerequisites resolve and admit an order without cycles, allowing the work to be scheduled; that run and its historical authorship/approval claims were not independently reproduced.

Automatic checks set aside as false positives: eight unresolved citations of CoarseGeometryOfGroupsDictionary, present on main but absent from this branch; one unresolved citation of QuasiIsometries §5.2, present in the declared dependency #6800; the default-order absence, because the required candidate-order check has no problems; the signature extractor's supposed declaration `with`, which is prose in the module docstring, not Lean code.

## Source issues

- **Error** in pinned Mathlib at `Mathlib/GroupTheory/SpecificGroups/VirtuallyCyclic.lean`, module documentation, TODO (lines 28–29): the source says finitely generated virtually cyclic groups are exactly those with at most two ends; it should be zero or two ends, since ℤ² has one end and is not virtually cyclic; affects nothing.

## For the human reviewers

- Licence: the README's references name D. Kaysin's `lean-coarse-geometry` as formalising the number of ends, its equality with the cardinality of `SimpleGraph.end` and its quasi-isometry invariance; `Suggested.lean` was not compared with that repository.
- Not tested: clayMargalit17 carries 12 of the 16 source locators and neither its text nor its table of contents could be read, so wording and arrangement were not compared with it.
