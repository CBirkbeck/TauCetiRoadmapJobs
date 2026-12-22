# Review of RightAngledArtinGroups (pull request #6806 at 9896313)
**Verdict:** accepted

**Summary.** Accepted: this folder is ready for a human's final approval. The one finding of the previous review is repaired: §1.1 now cites PolyhedralAndCubicalComplexesDictionary §9.1 for the group, its universal property and the Artin-group comparison, and that section states all three for a graph on any type. The growth-series formula of §4.1 now has a locator, which was read and agrees with the statement. There are no small corrections and no format notes; two facts about sources are left for the human reviewers.

## Previous findings

- R01 — repaired: §1.1, lines 74–81, “are supplied by PolyhedralAndCubicalComplexesDictionary §9.1”; the needs line, the Layer 1 dependencies, the ownership list and a supplier contract cite it; the two Lean theorems it owns are gone.
- C01 — repaired: §4.1, line 342, “prove (athreyaPrasad14, §1, formula (6))”; chiswell94 is kept for the origin only, through Corollary 1 of pilakkatRajendran26. Both passages were read and support the text.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.1 group as supplied by §9.1 | Empty vertex type; two vertices with and without an edge | Trivial group; ℤ²; F₂. The supplier's relators ⁅s, t⁆ for adjacent s, t give the same three groups. | Same object, one owner | None |
| §1.1 universal property as supplied | Two generators sent to (12), (23) in S₃ | (12)(23) = (123), (23)(12) = (132): allowed without the edge, refused with it, in the supplier's statement as well. | Hypotheses cover the uses in §§1.2, 3.1 | None |
| §1.1 edgeless and complete graphs, any `V` | `V` empty; `V` infinite | Empty: both sides trivial. Infinite: no relators gives `FreeGroup V`; all commutators give finitely supported `V →₀ ℤ`, not `V → ℤ`. | True; the supplier's Checks cover `Fin n` only, as the text says | None |
| §4.1 formula against athreyaPrasad14 (6) | One vertex; path 0–1–2 | p = 1+t: 1/p(−2t/(1+t)) = (1+t)/(1−t). Path: p = (1+t)(1+2t), giving (1+t)²/((1−t)(1−3t)); README sum (1+X)(1−X)(1−3X) over (1+X)³ agrees. | Agrees | None |
| §4.1 against pilakkatRajendran26, Corollary 1 | Vertex group ℤ; path 0–1–2 through its complement | 1/H − 1 = (1−t)/(1+t) − 1 = −2t/(1+t). Complement has independent sets ∅, three points, {0,1}, {1,2}: 1+3u+2u², the clique polynomial. | Agrees; conventions are complementary, as the text says | None |
| §3.2 needs `TauCeti.ArtinGroup.lift` | Braid group on 3 strands | Pinned `BraidGroup n` is `ArtinGroup (CoxeterMatrix.A (n − 1))`; the matrices satisfy the braid relation, so `lift` gives the homomorphism. | Contract matches use | None |

The rows for untouched statements stand as in the previous review, of `bd2cd65`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, §1.1 | PolyhedralAndCubicalComplexesDictionary §9.1 | Yes, #6414 at 03c1044, lines 1186–1212 | Yes: presentation on any type `V`, universal property, isomorphism with `TauCeti.ArtinGroup` of the matrix with entries 1, 2, 0; Checks for `Fin n` | Earlier in the merge order; it does not cite this roadmap |
| §4.1 | GrowthOfGroups §2.1 | Yes, #6804 at 2c88366 | Yes: the growth series | Head moved since the last review; heading re-read |
| §4.1 | GrowthOfGroups §2.2 | Yes, same head | Yes: product formulas | As above |

- Source locators: 2 read and confirmed: athreyaPrasad14 §1, formula (6), with the clique polynomial and the convention that adjacent vertices commute (athreyaPrasad14 lines 40–42, 95–109); pilakkatRajendran26, Corollary 1, formula (4.1), its attribution to Chiswell and its complementary convention (pilakkatRajendran26 lines 194–197, 565–584).
- Library declarations opened at the pins: `PresentedGroup.closure_range_of` (`Mathlib/GroupTheory/PresentedGroup.lean`); `ArtinGroup`, `ArtinGroup.gen`, `ArtinGroup.lift` (`TauCeti/GroupTheory/Coxeter/Artin.lean`); the definition of `BraidGroup` (`TauCeti/GroupTheory/SpecificGroups/Braid/Basic.lean`).
- Cross-roadmap citations resolved: the three above, and the unchanged ones re-read at the present heads: CoarseGeometryOfGroupsDictionary §4.1 and AsymptoticDimension §§4.1, 4.2 on main; HyperbolicGroups §§4.1, 4.3, 6.2 at #6802, b1012cc.
- Dependency check: `depcheck: 83 roadmaps, 326 edges, 0 problem(s)`; no upward edge, no cycle. The citation-sign check reports 0 problems.
- Section check: three UNRESOLVED lines (below), no other blocking line. The other scanners and the supplier-gap check pass; nothing changes outside the folder.
- Elaboration: `Suggested.lean` elaborates with 20 `sorry` warnings and nothing else. The diff removes `commute_of` and `existsUnique_hom` and changes no statement; no name of the README or the docstring still refers to them.
- Pull request text: the title and description agree with this head (the supplier §9.1 and its open pull request are named, and so are the copies in `Suggested.lean`); no correction.
- Filed text: none found.

Section-check output:

```text
UNRESOLVED: TauCetiRoadmap/RightAngledArtinGroups/README.md:378: CoarseGeometryOfGroupsDictionary §4.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RightAngledArtinGroups/README.md:379: AsymptoticDimension §4.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RightAngledArtinGroups/README.md:379: AsymptoticDimension §4.2: no roadmap has that name
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PolyhedralAndCubicalComplexesDictionary (#6414 at 03c1044); GrowthOfGroups (#6804 at 2c88366); HyperbolicGroups (#6802 at b1012cc)
sections: 3 finding(s) against b6636c4de357 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Overlap check: read PolyhedralAndCubicalComplexesDictionary, GrowthOfGroups, HyperbolicGroups, CoarseGeometryOfGroupsDictionary and AsymptoticDimension; the group, its universal property and the Artin-group comparison belong to PolyhedralAndCubicalComplexesDictionary §9.1 and are now cited, not restated; growth series, hyperbolic groups and asymptotic dimension keep their cited owners. The comparisons with LamplighterGroups, ThompsonGroupF and EndsOfGroups stand as in the previous review.

Source independence: changed passages only; 2 passages (the two new sentences of §4.1) compared with 2 sources, athreyaPrasad14 and pilakkatRajendran26, none shared. Largest share remains clayMargalit17 (about 17 of 30 citation groups), whose text and contents could not be read. No layer was added, removed or reordered, so the arrangement was not compared again.

Research link: Haglund–Wise's special cube complexes and their embeddings into right-angled Artin groups (named in the abstract of Crisp–Godelle–Wiest 2009) and Davis–Januszkiewicz 2000. Rests on those two texts as read, not on the README.

Scope: mainstream mathematics — geometric group theory; Bell–Clay in Clay–Margalit (Princeton UP, 2017), Crisp–Godelle–Wiest (J. Topol. 2, 2009), Davis–Januszkiewicz (J. Pure Appl. Algebra 153, 2000), Chiswell (Bull. LMS 26, 1994), DOIs resolved earlier; the growth formula's locator is the arXiv preprint of Athreya–Prasad beside Chiswell; no author matches.

## Filed text

Filed text: none found.

## Not verifiable

- chiswell94: the publisher's page is closed; the attribution of the formula of §4.1 to it was checked only through pilakkatRajendran26, which states it.
- clayMargalit17, green90, hermillerMeier95, davisJanuszkiewicz00, servatius89: untouched by this change and unreadable as in the previous review.

Automatic checks set aside as false positives: the section check's three unresolved citations, because CoarseGeometryOfGroupsDictionary §4.1 and AsymptoticDimension §§4.1–4.2 are on main, were opened there and state what §4.2 uses; the branch was cut before they were added.

## Source issues

- none

## For the human reviewers

- Not tested: clayMargalit17 carries about 17 of the README's 30 locators and could not be read, so neither the wording nor the arrangement was compared with Office Hour 14.
- Sources: the locator for the growth formula of §4.1 is an arXiv preprint (athreyaPrasad14, arXiv:1409.4142v1); its refereed origin, chiswell94, could not be read, and the attribution rests on a second preprint (pilakkatRajendran26).
