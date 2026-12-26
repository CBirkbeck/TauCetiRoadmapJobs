# Review of LamplighterGroups (pull request #6807 at eac6b7f)
**Verdict:** accepted

**Summary.** Accepted: the depth correction and the new argument for exact depth `2m + 1` are sound, and the changed docstrings agree with their signatures. There are no findings, small corrections or format notes. The book-access limitation remains for human reviewers; errors in the arXiv source are recorded below.

## Previous findings

- No R-numbered findings were present in the review of `d5f6969`.
- C01 — repaired: the description now lists only GrowthOfGroups and HyperbolicGroups as open suppliers and places AsymptoticDimension on main. Merging main makes both cited supplier sections available, resolving their prerequisites.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Summary and `lt_deadEndDepth`: unbounded depth | `m = 0, 1, 2, 3, 4` | `m < depth`: `0<1`, `1<3`, `2<5`, `3<7`, `4<9` | true; `m=0` is not a dead end | wording corrected |
| §3.2: Definition 4.2 has depth one less | `d 1`, `d 2`; largest radius with no longer element | radii `2,4`; nearest longer distances `3,5`; differences `1,1` | correct after replacing smallest by largest | source misprint identified |
| §3.2: exact depth `2m+1` | breadth-first enumeration, `m=0,…,4` | depths `1,3,5,7,9`; maxima in radius `2m`: `1,7,13,19,25 = 6m+1` | matches both bounds | stronger Check proved |
| §3.2: escape witness | `d m * t^(2m+1)`, `m=0,…,4` | lengths `2,8,14,20,26 = 6m+2`; initial lengths `1,7,13,19,25` | strictly longer at distance `2m+1` | supports equality |
| §3.2: new walk argument | walk leaves right; reflected left case | added excursion `2m`; original word ≤`2m`; inserted toggles `2m+1`; total ≤`6m+1` | visits every original lamp; realizes the product | valid lower bound |
| `wordLength_deadEnd` docstring | `d 0`, `d 1`, `d 2` | lengths `1,7,13 = 6m+1`; depth of `d 0` is `1` | avoids calling `d 0` a dead end | correct |
| `nonempty_mulEquiv_restricted` docstring | `t*a` and `a*t` under characteristic-function coordinates | respective support/position `({1},1)` and `({0},1)` in both models | existence signature unchanged; coordinates remain in README | correct |
| Source proof's claim about outside lamps | `d 1*t^3` | length `8>7`; lamps still exactly `{-1,0,1}`; escape distance `3`, not `2` | source inference fails; roadmap uses the valid walk argument | source issue below |

Untouched statements and their adversarial rows stand as in the previous review, of `d5f6969`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.2 | CoarseGeometryOfGroupsDictionary §1.4 | yes, on main | yes | The API explicitly gives finite closed balls for finite generating families. |

- Source locators checked: clearyTaback05, arXiv v1 introduction p. 2, Definition 4.2 p. 9, Theorem 4.3 and proof pp. 9–10; changed passages only.
- Pinned declarations opened: `Mathlib/Geometry/Group/WordMetric.lean:95`, `Group.Generators.wordLength_le_iff`; `Mathlib/GroupTheory/Solvable.lean:183`, `Group.isSolvable_of_ker_le_range`.
- Cross-roadmap citation: CoarseGeometryOfGroupsDictionary §1.4 resolved at main; internal §3.1 supplies the word-length formula used in the new proof.
- Dependency check: `depcheck: 148 roadmaps, 757 edges, 0 problem(s)`.
- Section check: `sections: 0 finding(s) against 809c384e162a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`; open suppliers read at GrowthOfGroups `6836cf3` and HyperbolicGroups `fcd0495`.
- Automatic checks: targeted build, dependency, section and supplier-gap checks have no reported failures; the sole identifier-scanner failure is set aside below. Direct Lean elaboration succeeds with only ten `sorry` warnings; all 19 actual named declarations were checked with `#check @name`, with no lost hypothesis or changed signature.
- PR title and description agree with the head; the base comparison changes only this folder. The other changes since `d5f6969` came from merging main. Metadata retains `core = true`; no fingerprint record is required for this new folder.
- Filed text: none found.

Overlap check: the previous audit read ThompsonGroupF, RightAngledArtinGroups, GrowthOfGroups, DehnFunctions, AsymptoticDimension, QuasiIsometries, EndsOfGroups and CoarseGeometryOfGroupsDictionary. Its ownership conclusions stand; this update adds no construction. Re-read ThompsonGroupF and AsymptoticDimension on main and CoarseGeometryOfGroupsDictionary §1.4: restricted wreath products and lamplighter depth remain owned here, finite word-metric balls by CoarseGeometryOfGroupsDictionary. A fresh open/main roadmap search found no other occurrence of `deadEndDepth`.

Source independence: changed passages only: 3 depth passages compared with 1 source, clearyTaback05, with no copied expression; the other 2 changed docstrings checked against their Lean statements. Largest share remains clayMargalit17, 7 of 12 locators; its text and contents remain unavailable. No layer was added, removed or reordered, so arrangement was not rechecked.

Research link: §3.1 and §3.2 are Proposition 3.2 and Theorem 4.3 of Cleary–Taback (2005), which shows that dead-end depth is unbounded in the lamplighter groups; §2.2 is the case `ℤ/2 ≀ ℤ` of Baumslag (1961), Theorem 1. Both from the texts read. The README names Parry (1992) for the growth series.

Scope: mainstream mathematics — geometric group theory. Baumslag, Math. Z. 75 (1961), venue read on the GDZ scan; Cleary–Taback, read as arXiv math/0309344v1 (Q. J. Math. 56 (2005) as the README gives it); Clay–Margalit (eds.), Princeton University Press 2017, not read. No cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- clayMargalit17 (Office Hour 15): the previous review found no legal copy; its locators, wording and arrangement remain unchecked. No new citation to it was added.
- parry92: its text remains unread; no changed passage depends on it.

Automatic checks set aside as false positives: the identifier scanner treats `Group.Generators.wordLength_le_iff` and `Group.isSolvable_of_ker_le_range` as this roadmap's declarations; both are explicitly cited as Mathlib declarations and exist at the pin.

## Source issues

- **Misprint** in clearyTaback05 at arXiv v1, Definition 4.2, printed p. 9: the source says depth is the smallest radius with no longer element; it should be the largest such radius; affects a stated result.
- **Error** in clearyTaback05 at arXiv v1, proof of Theorem 4.3, printed p. 10: the source says the displayed elements have depth exactly m and the escape distance is m+1; it should be depth at least m; for L₂ the exact radius is 2m and escape distance 2m+1; affects the proof.
- **Error** in clearyTaback05 at arXiv v1, proof of Theorem 4.3, printed p. 10: the source says a longer element must have a lit lamp outside the interval; it should be either a lamp or the cursor lies outside; d₁t³ has length eight with unchanged lamps; affects the proof.

## For the human reviewers

- Not tested: clayMargalit17 carries 7 of the README's 12 source locators and could not be read legally; wording and arrangement were compared only with clearyTaback05 and baumslag61 in earlier reviews.
- The pull request is one of ten from the same book by the same author; it now waits for two of them (GrowthOfGroups, HyperbolicGroups); AsymptoticDimension is on main.
