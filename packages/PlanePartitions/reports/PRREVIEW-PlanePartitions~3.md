# Review of PlanePartitions (pull request #6060 at b831d87)

**Verdict:** accepted

**Summary.** The previous ownership finding is repaired: the sorted-list construction now explicitly consumes PartitionFunctionAsymptotics §2.2. No blocking finding remains; there is one small correction and one format note. The earlier source-access, licence and procedural-bijection questions remain for human reviewers.

## C01 — The description omits the new supplier of PlanePartitions

The description lists new suppliers for other folders but does not mention the dependency added in PlanePartitions §2.2, README lines 382–386. Add: “PlanePartitions consumes PartitionFunctionAsymptotics §2.2 for Frobenius-coordinate existence and retains its explicit sorted-list variant.”

## N01 — The revised convention has a duplicated article

In `TauCetiRoadmap/PlanePartitions/README.md`, line 74, replace “times the a finite” with “times a finite”.

## Previous findings

- R01 — repaired: §2.2, its Needs and Dependencies, the ownership paragraph and the supplier contracts now cite PartitionFunctionAsymptotics §2.2; the retained explicit construction is identified as the sorted-list variant.

Previous C01 is repaired mathematically: the finite product now contains every required low-degree factor. Previous N01 is repaired by declaration docstrings. Previous N02 is amended at both locators; Morales–Pak–Panova was rechecked, while Propp could not be independently reopened this round.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §2.2 sorted-list variant and supplier equivalence | empty list; [(1,0)]; [(3,2),(1,0)] | diagrams ∅, (2), (4,3,1); recovered coordinates [], [(1,0)], [(3,2),(1,0)] | agree | ownership citation repaired |
| §2.2 strictness convention | [(1,1),(1,0)] | first coordinates 1,1: strictness false; second coordinates 1,0: true | excluded as required | none |
| Conventions applied to §2.4 | N=3, symmetric series through degree 3 | (1+x+x²+2x³)(1−x)(1−x³)(1−x⁴)(1−x⁵)(1−x⁶) ≡ 1 mod x⁴ | coefficients [1,0,0,0] on both sides | extra high-degree factors allowed |
| §3.1 corrected source locator, tableau shift | shape (2,1), tableau 01/2 | subtract row index: 01/1; sizes 3 and 2, n(μ)=1; 3=2+1 | agree | locator §§1.4 and 2.2 |

Untouched mathematical statements and their computed rows stand as in the previous review of `4610b53`. The Lean file is identical after removing comments and whitespace; the new docstrings introduce no changed signature or proof body.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 | PartitionFunctionAsymptotics §2.2 | yes, on main | yes | finite sets of equal cardinality, surjectivity, uniqueness and decreasing-sequence bridge |
| Scope and ownership | SymmetricFunctions §5.2 | yes, at this head | yes | labelled posets and P-partitions; corrected owner, not a new prerequisite |

- Source locators rechecked: 2, Morales–Pak–Panova §§1.4 and 2.2, including (1.5); zero new mathematical targets or layers.
- Pinned library opened: `YoungDiagram.frobeniusCoordinates`, `TauCeti/Combinatorics/Young/FrobeniusCoordinates.lean:136`, with its coordinate formula at line 146; the list indexes diagonal cells in decreasing arm/leg order.
- Supplier passages opened: PartitionFunctionAsymptotics §2.2, lines 234–274 on main, and SymmetricFunctions §5.2 at this head. Both supply the cited objects.
- Lean elaboration succeeded with 51 theorem `sorry` warnings only; the supplied elaborated signatures for the sorted-list construction and its identity retain both strictness hypotheses. No mathematical declaration changed, so the previous padding probes stand.
- Automatic checks: targeted build passed in the worker's run; no supplier-gap failure reported; both identifier flags refer to explicitly attributed Axiom declarations. Core metadata is present.
- Outside-folder comparison against the merge base: only the folders authorized for this pull request and its fingerprint record changed; intervening main-branch changes are not pull-request edits. This folder has no changed base fingerprint.
- Filed text: none found.

Dependency check output: `depcheck: 66 roadmaps, 234 edges, 0 problem(s)`.

Section check output: `sections: 0 finding(s) against ef656da7170b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

Overlap check: re-read PartitionFunctionAsymptotics §2.2 and SymmetricFunctions §5.2 for the changed ownership; prescribed Frobenius coordinates belong to the former, P-partitions to the latter. The unchanged closest-roadmap comparisons with NonintersectingPathsAndLGV, DifferentialPosets, SchurWeyl, ClassicalGroups and TableauEnumeration stand as in the previous review; no new object or layer is added.

Source independence: changed passages only; 2 source-linked passages compared with 1 source, Morales–Pak–Panova, with no copied expression found. Largest share remains EC2, 20 of 57 locators as recorded previously; its text remains unavailable. No layer was added, removed or reordered, so arrangement was not rechecked.

Research link: Theorem 7.22.1 by the Hillman–Grassl correspondence is the straight-shape case that Morales–Pak–Panova (2018) extend to skew shapes, and Propp (2015) takes the tilings of the hexagon as the prototype of exact enumeration of tilings; rests on those two texts, which were read.

Scope: mainstream mathematics — headline targets in Stanley, Enumerative Combinatorics 2 (Cambridge University Press, 1999), Hillman–Grassl, J. Combin. Theory Ser. A 21 (1976), Gansner, ibid. 30 (1981), Morales–Pak–Panova, ibid. 154 (2018); the three articles' venues read in the reference list and header of the arXiv text; no cited author matches the pull request's author.

## Not verifiable

- Propp, author's version of 11 August 2014, pp. 3–4: the source service found no legal text for the citation this round; the locator agrees with the previous report but was not independently certified.
- Stanley EC2 and the other unavailable texts listed in the previous review remain unverified; no new claim is made about their contents.

Automatic checks set aside as false positives: the two identifiers reported as undeclared, `PlanePartition.diagram_subset_box_iff` and `isSymmetric_iff_of_toFinsupp_eq_piPrime`, are explicitly attributed to Axiom's formalization, not presented as this roadmap's declarations.

## Source issues

- none

## For the human reviewers

- **Not tested.** Stanley's *Enumerative Combinatorics* 2 carries 20 of 57 locators and could not be read; wording and arrangement were not compared with it, and the description says the author did not read it either.
- **Licence.** The Provenance table of the README lists Axiom's `PlanePartition`, `size`, `trace`, `shape`, `numRows`, `numCols`, `IsSymmetric`, `maxPart`; `TauCetiRoadmap/PlanePartitions/Suggested.lean` declares the same names (github.com/AxiomMath/EnumerativeCombinatorics, Apache-2.0, cited).
- **Scope.** §3.2 defines the Hillman–Grassl map by an iterated path procedure, written in `Suggested.lean` as recursive definitions with a step bound; whether a bijection given by a procedure falls under the rule against computational algorithms is yours to decide.
