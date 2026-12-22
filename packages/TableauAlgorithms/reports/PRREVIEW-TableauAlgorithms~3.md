# Review of TableauAlgorithms (pull request #6060 at 2b09c67)
**Verdict:** accepted

**Summary.** Accepted: the one changed sentence, the credit in §2.2, now locates the chain count at DifferentialPosets §4.3, which exists on main and states it; the change touches no statement and no dependency. There are no findings, no small corrections and no format notes. The licence question and the unread text of EC2 remain for the human reviewers.

## Previous findings

There were no R-numbered findings in the previous report. Its one small correction is accounted for below.

- C01 — repaired: §2.2 (line 436 of `TauCetiRoadmap/TableauAlgorithms/README.md`) now reads "DifferentialPosets §4.3, by recursion on the corners of `μ`; the equivalence here refines it." The repair introduced no new problem.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §2.2 credit: chains from `⊥` to `μ` number `f^μ`, as DifferentialPosets §4.3 (`chainCount μ.card μ = TauCeti.standardCount μ`) | `μ = ⊥`; `(2,1)`; `(2,2,1)` | chains 1, 2 (via (2) or (1,1)), 5 (corner recursion: f^(2,2) + f^(2,1,1) = 2 + 3); hook formula 1, 3!/3 = 2, 5!/24 = 5 | agrees; §4.3 does proceed by induction over corners | section number added |

The rows for untouched statements stand as in the previous review, of `b831d87`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 | SymmetricFunctions §5.2 | yes | yes: linear extensions of a finite poset | Needs line unchanged |
| 2.2 | PartitionProductsAndShapes §4.1 | yes | yes: `μ ⋖ ν` iff `ν = μ.addCell c`, `c` addable | Needs line unchanged; §4.1 reread at this head |
| 2.2 | DifferentialPosets §4.3 (prose comparison, not a need) | yes, on main | yes: chain count equals `standardCount`, by corners | the changed citation |

- Cross-roadmap citations resolved: 3 (above); DifferentialPosets §4.3 read on main and in the checkout, heading "Chains in Young's lattice are standard tableaux". The comparison stands outside the `*Needs:*` line, so it adds no supplier edge; the Scope paragraph already leaves the enumeration of chains to DifferentialPosets.
- Automatic checks: every check passed, including the targeted build, the dependency check, the section check and the supplier-gap check.
- Dependency output: `depcheck: 79 roadmaps, 283 edges, 0 problem(s)`.
- Section output: `sections: 0 finding(s) against 18fd259ddd45 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Elaboration of `Suggested.lean`: 41 `sorry` warnings, nothing else. The file is unchanged since `b831d87`, so the signature comparison and padding probes of the previous review stand.
- Pull request text and outside changes: the description still describes this folder correctly (a new roadmap; "DifferentialPosets … now merged" is true at this head). The change against the merge base holds only the folders named as the pull request's own and its fingerprint-change record; `core = true` is present.
- Filed text: none found.

Overlap check: read DifferentialPosets, SchurWeyl, SymmetricFunctions; the chain count of Young's lattice belongs to DifferentialPosets §4.3 and is cited, not restated; TableauAlgorithms keeps the skew-shape bijections; linear extensions belong to SymmetricFunctions §5.2 and the rectification–Knuth characterization to SchurWeyl §7.1. Nothing shared without an owner.

Source independence: changed passages only; one passage (the credit sentence of §2.2) compared with one text (DifferentialPosets §4.3 and its source line), none shared. EC2 has the largest share, appearing in 11 of 14 section Source blocks; its text remains unreadable. No layer was added, removed or reordered, so the previous arrangement assessment stands.

Research link: Layer 0 is Schützenberger's promotion and evacuation (1972) in the form of Haiman (1992) and Stanley (2009); Layer 1 is Schensted (1961), Knuth (1970), Greene (1974) and Lascoux–Schützenberger (1981); Layers 2–3 are Fomin's growth diagrams (1994, 1995). From the README's source lines and Stanley 2009, §2.

Scope: mainstream mathematics — Stanley, Electron. J. Combin. 16(2) (2009); Stanley, EC1, Cambridge University Press 2012; Knuth, Pacific J. Math. 34 (1970); Schensted, Canad. J. Math. 13 (1961); Fomin, J. Algebraic Combin. 4 (1995). Venues from the texts read and from the DOI landing pages; no cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- EC2, including Prop. 7.10.3 cited in §2.2: no readable legal text; not certified in this round or earlier ones.
- The source locators certified or left uncertified by the previous reviews were not reopened: the change touches none.

## Source issues

- none

## For the human reviewers

- Licence: `Suggested.lean` shares the names `deltaWord`, `gammaWord`, `gammaStarWord`, `KnuthMove`, `KnuthEquiv`, `stdWord`, `colInsert` with AxiomMath/EnumerativeCombinatorics (Apache-2.0, commit 21382f1, `Poset/Promotion/PromotionEvacuation.lean`, `YoungTableau/Knuth/KnuthEquivalence.lean`); the definitions differ, and the README cites the repository.
- Not tested: EC2 carries the largest share of the locators (13 of 48) and could not be read; wording and arrangement were not compared with its text.
