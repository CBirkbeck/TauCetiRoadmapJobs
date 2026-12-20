# Review of EndsOfGroups (pull request #6803 at a35c89e)
**Verdict:** needs changes

**Summary.** Changes are still needed, for one reason of ownership and none of mathematics. The repair moved every quasi-isometry and Cayley-graph input to CoarseGeometryOfGroupsDictionary §§1.2 and 1.4, and the translation of constants it adds to the conventions was recomputed and is correct; the five small corrections of the previous review are all applied. The other finding is untouched: §§1.1, 2.1 and the first item of §2.3 still state, as owned here, what CoarseGeometryOfGroupsDictionary §1.5 on main states and owns, and the description says the overlap is left open (R01). There is one small correction and no format note. The source texts could not be read legally; that and one licence question are left to the human reviewers.

## R01 (P2) — §1.1, §2.1 and the first item of §2.3 still state, as owned here, what CoarseGeometryOfGroupsDictionary §1.5, on main, states and owns

Two roadmaps would each prove the same theorems, and an implementer cannot tell which statement to build on. Nothing in §§1.1, 2.1 or 2.3 changed for this point: the README now names CoarseGeometryOfGroupsDictionary as a supplier, but only for its §§1.2 and 1.4, and *Scope and ownership* still lists under "Owned here" (lines 339–341) "the number of ends of a graph, its description by Mathlib's ends" and "the number of ends of a finitely generated group". On main, CoarseGeometryOfGroupsDictionary §1.5 defines `e_S(G) = ENat.card ((SimpleGraph.mulCayley S).end)`, proves `e_S(G) = 0` iff `G` is finite, and proves, for a connected locally finite graph on a vertex type in `Type`, that the number of infinite components of the complement of a finite set is monotone, that `ENat.card Γ.end` is its supremum, and that the supremum may be taken over any cofinal family of finite sets such as balls. Its *Scope and ownership* says "EndsOfGroups §1.1 … and §2.1 (the number of ends of a group) are 1.5" under "Those objects are owned here". So the first three items of §1.1 (lines 84–91) and the first item of §2.3 (line 210) have two owners. The description records this as "Overlap, not resolved"; a roadmap on main is the earlier owner, so the decision it leaves open has one outcome here.

The smallest change, as before: keep the definition of `numEnds` as a supremum, with one clause saying how it differs (it is made for every graph and every universe; the Dictionary's count is for connected locally finite graphs on a vertex type in `Type`). Replace the proofs asked for in the first three items of §1.1 by a citation, "by CoarseGeometryOfGroupsDictionary §1.5, …", keeping what goes beyond it (the universe-polymorphic form, `numEnds = 0` iff `V` finite for a general graph, invariance under isomorphism). Say in §2.1 that `P.numEnds` is that roadmap's `e_S(G)` for `S = Set.range P.val`, and cite §1.5 for "no ends iff finite" in §2.3. Add `CoarseGeometryOfGroupsDictionary §1.5` to the needs lines of §§1.1, 2.1 and 2.3, to the Dependencies of Layers 1 and 2, to the summary's neighbours, to "Left to CoarseGeometryOfGroupsDictionary" in *Scope and ownership* (and narrow "Owned here" to match) and to the supplier contracts. In `Suggested.lean`, `numEnds_eq_card_end` and `numEnds_mulCayley_eq_zero_iff` can stay as the comparison of the definition kept here with the Dictionary's, with docstrings that name §1.5. The description's "Overlap, not resolved" paragraph then becomes a sentence saying that §1.5 is cited.

## C01 — The description's sentence on the section check no longer describes this branch

"on this branch alone it reports the citations of the roadmaps that are not on `main` yet as unresolved": at this head the repository's section check, run on the branch, reports nine unresolved citations, and eight of them are of CoarseGeometryOfGroupsDictionary §§1.2 and 1.4, a roadmap that is on main. The branch was cut before main gained that roadmap, so its own tree has no such folder. With this folder placed in main's tree the eight resolve and only `QuasiIsometries §5.2` (line 201) remains. Merging main into the branch makes the sentence true again; otherwise say that the citations of CoarseGeometryOfGroupsDictionary resolve once the branch contains main.

## Previous findings

- R01 — not repaired: §1.1 (lines 84–91), §2.1 and §2.3 (line 210) unchanged; "Owned here" still claims the number of ends of a graph and of a group; the description says "Overlap, not resolved". Written again as R01.
- R02 — repaired: every needs line, Dependencies paragraph and contract now cites CoarseGeometryOfGroupsDictionary §§1.2, 1.4 and Tau Ceti's `TauCeti.fintypeNeighborSetMulCayley`; `QuasiIsometries §5.2` alone remains, in §2.2.
- C01 — repaired: "**Braid groups.** That the braid groups on at least three strands have one end … is not treated here. It would need the pure braid group written as a semidirect product …" (lines 352–355).
- C02 — repaired: `metadata.toml` has `core = true` after the topic.
- C03 — repaired: "**Related work.**" names CoarseGeometryOfGroupsDictionary §§1.2, 1.4 and QuasiIsometries §5.2, and "**Depends on.**" names QuasiIsometries §5.2 alone as not on main.
- C04 — repaired: the three docstrings read "…, a sanity check of the definition of `numEnds` (§1.2)".
- C05 — repaired: "`SimpleGraph.nonempty_ends_of_infinite`, which is stated for a vertex type in `Type`" (line 91).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions: graph quasi-isometry with `c` is an `(L, c)`-quasi-isometric embedding with `c`-dense image, `L = max c 1` | `c = 0`; `c ≥ 1`; `n ↦ 2n` on `ℤ`, `c = 2` | `c = 0`: both distances `0`, `L = 1`, `0 ≤ 0`; `c ≥ 1`: `d/c − c ≤ d/c − 1 ≤ d_H ≤ c·d + c`; `n ↦ 2n`: `d_H = 2d`, image `1`-dense | true; Dictionary §1.2 then gives an `(L, L(2c + c))`-quasi-isometry | none |
| Conventions: an `(L, C)`-quasi-isometry satisfies the three conditions for `c ≥ max(L, 3LC)` | floor `ℝ → ℤ` restricted, `(1, 1)`: `c = 3`; `C = 0` | §1.2 gives an `(L, 3C)`-embedding with `C`-dense image: `d_H ≤ L·d + C`, `d ≤ L·d_H + 3LC`, density `C ≤ 3LC` since `L ≥ 1`; `C = 0`: `c = L` | true | none |
| 1.3 `ℝ` and `[0, ∞)` not quasi-isometric in the sense of Dictionary §1.2 | `ℤ ⊂ ℝ`, `ℕ ⊂ [0, ∞)` | inclusions `(1, 0)`-embeddings with `½`-dense image; restricted metrics `\|m − n\|` are the Hasse-graph distances; ends `2` and `1` | true, by the equivalence relation of §1.2 and the converse of the conventions | none |
| 2.1 independence of the finite family, by Dictionary §1.4 | `ℤ` with `(1)` and `(2, 3)` | `M = max(\|2\|, \|3\|) = 3` one way, `\|1\|_{2,3} = 2` the other; identity is a graph quasi-isometry with `c = 3`, surjective; both graphs `2` ends | true; the family of all of `ℤ` has `\|n\| = 1`, no bound, as the Check says | R01 (ownership of the definition) |
| 2.1 local finiteness by `TauCeti.fintypeNeighborSetMulCayley` | finite index type; `S = ∅` | instance is for `(S : Set Γ)` with `S : Finset Γ`; `Set.range P.val` finite, so a `Finset` coercion after rewriting; `S = ∅`: no neighbours | true as worded ("stated for a `Finset`") | none |
| 2.2 `Group.QuasiIsometric` as the relation of Dictionary §1.4; finite index and finite kernel by QuasiIsometries §5.2 | `ℤ ≤ D∞`; `ℤ × ℤ/2 → ℤ`; `ℚ` | index `2`, `2 = 2` ends; kernel `ℤ/2`, `2 = 2`; `ℚ` not finitely generated, relation false in both roadmaps' forms | true; §5.2's word-metric quasi-isometry is a graph one by `dist_cayleySimpleGraph` | none |
| 2.3 first item, `numEnds = 0` iff finite | trivial group, empty family; `ℤ` | one vertex, `0`; `2 ≠ 0` | true; stated and owned by Dictionary §1.5 | R01 |
| Scope: braid groups | `P₃ = F₂ ⋊ ℤ` | both factors infinite, finitely generated: one end by 3.2, `B₃` by 2.2 | true; no owner is named now | none |

The rows of the previous review for the statements this change does not touch stand as in that review, of `83f7df7`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | CoarseGeometryOfGroupsDictionary §1.2 | on main | yes: `(L, C)`-quasi-isometries with coarse inverses, the two forms with constants, equivalence relation | |
| 2.1 | CoarseGeometryOfGroupsDictionary §1.4 | on main | yes: `dist_cayleySimpleGraph`, `wordLength_le_iSup_mul_wordLength` for finite `P` | both in its `Suggested.lean` |
| 2.1 | GraphSymmetryAndCayleyGraphs §3.1 | on main | yes: `connected_mulCayley_iff` | |
| 2.2 | CoarseGeometryOfGroupsDictionary §1.4 | on main | yes: quasi-isometric finitely generated groups, independent of the families | |
| 2.2 | QuasiIsometries §5.2 | at the head of its open pull request | yes: finite index, surjection with finite kernel, for word metrics of finite families | declared in the description |
| 2.3 | CoarseGeometryOfGroupsDictionary §1.4 | on main | yes: the Cayley-graph distance | §1.5 is the section its first item restates: R01 |
| 2.3 | GraphSymmetryAndCayleyGraphs §3.2 | on main | yes: `mulLeftIso` | |
| 3.1 | CoarseGeometryOfGroupsDictionary §1.4 | on main | yes | |
| 3.2 | CoarseGeometryOfGroupsDictionary §1.4 | on main | yes | |
| 4.1 | CoarseGeometryOfGroupsDictionary §1.4 | on main | yes | |
| 4.1 | GraphSymmetryAndCayleyGraphs §3.2 | on main | yes | |
| 4.2 | CoarseGeometryOfGroupsDictionary §1.4 | on main | yes: quasi-isometric finitely generated groups | |

- Source locators checked against the text: 0 (the change adds no locator; no cited text could be read legally, as before).
- Library declarations opened at the pin: `TauCeti.fintypeNeighborSetMulCayley` (`TauCeti/Combinatorics/SimpleGraph/Cayley/Basic.lean`), `SimpleGraph.nonempty_ends_of_infinite` (`Mathlib/Combinatorics/SimpleGraph/Ends/Properties.lean`); no quasi-isometry declaration in the pinned Mathlib or Tau Ceti, as the module docstring says.
- Cross-roadmap citations resolved: 12 (table above), on main or at the open head of QuasiIsometries; `dist_cayleySimpleGraph` and `wordLength_le_iSup_mul_wordLength` are declared in the Dictionary's `Suggested.lean` on main.
- Dependency check: `depcheck: 52 roadmaps, 176 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check on the branch: 9 UNRESOLVED lines (README lines 150, 178, 201 twice, 222, 251, 272, 301, 316), no CYCLE, HELD, NO-NEEDS or UNSECTIONED line; with the folder in main's tree: `0 CYCLE, 1 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED`, the one being QuasiIsometries §5.2.
- Elaboration of `TauCetiRoadmap/EndsOfGroups/Suggested.lean`: 17 `sorry` warnings and nothing else. The change to the file is docstrings only, so no signature changed and the one-tactic probe of the previous review stands.
- Nothing outside `TauCetiRoadmap/EndsOfGroups/` changes.

Overlap check: read CoarseGeometryOfGroupsDictionary, QuasiIsometries, AsymptoticDimension; the count of ends by components and the number of ends of a group are shared with CoarseGeometryOfGroupsDictionary §1.5, owner CoarseGeometryOfGroupsDictionary (R01); quasi-isometry of finite-index subgroups and finite kernels is QuasiIsometries §5.2, cited; the Cayley graph of a free group as a tree is this roadmap's (AsymptoticDimension §4.2 cites §3.1).

Source independence: changed passages only; 0 passages compared with 0 sources, because none of the five cited texts could be read; largest share clayMargalit17, 12 of 16 locators; contents compared with clayMargalit17: not compared, its table of contents was not read; the change adds, removes or reorders no layer.

Research link: the Freudenthal–Hopf theorem (Hopf 1944, Freudenthal 1945) and the two-ended case (Scott–Wall 1979, Theorem 5.12, as the README cites it) are the base of Stallings' theorem on groups with more than one end (Stallings 1971) and of quasi-isometry classification; this rests on the README's summary and scope.

Scope: mainstream mathematics — geometric group theory. Clay–Margalit (eds.), Princeton University Press 2017; Hopf, Comment. Math. Helv. 16 (1944); Freudenthal, Comment. Math. Helv. 17 (1945); Scott–Wall, LMS Lecture Note Ser. 36, Cambridge University Press 1979. Venues from the DOI resolutions (Springer, Cambridge); the texts were not read.

## Not verifiable

- clayMargalit17, Theorems 10.2–10.6, 7.6, §§7.5, 10.2, 10.5, Exercises 3 and 14–16 (all ten sampled targets): the book is not available from a legal open place.
- hopf44 and freudenthal45: their DOIs resolve to a paywalled publisher.
- scottWall79, Theorem 5.12: the publisher's page is not an open copy.
- stallings71: no locator is given and no text was sought.

Automatic checks set aside as false positives: the section check's eight unresolved citations of CoarseGeometryOfGroupsDictionary §§1.2 and 1.4, which exist on main and resolve once the branch contains main (the branch was cut before main gained that roadmap; see C01); and its unresolved citation of QuasiIsometries §5.2, a roadmap that an open pull request adds and that the description declares as a dependency.

## Source issues

- none

## For the human reviewers

- Licence: the README's references name D. Kaysin's `lean-coarse-geometry` as formalising the number of ends, its equality with the cardinality of `SimpleGraph.end` and its quasi-isometry invariance; `Suggested.lean` was not compared with that repository.
- Not tested: clayMargalit17 carries 12 of the 16 source locators and neither its text nor its table of contents could be read, so wording and arrangement were not compared with it.
