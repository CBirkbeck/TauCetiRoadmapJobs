# Review of AlgebraicTopology (pull request #7660 at 2303059)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 20 changed lines since `8c9484b`. The change is the new §7.3a. I checked its definition, the independence of the decomposition, additivity, agreement with §7.1 on compact sets and its three Checks by computation, and all of them are true; its one supplier citation, GeometricTopology §11.1a, is on main and states what is used. There is no finding, so the folder is accepted. There are three small corrections: the proof's Euler-relation step names no input; additivity does not state that unions and intersections of decomposable sets are decomposable; and the bookkeeping lists do not record the new GeometricTopology edge. There are also three format notes, none blocking. The van den Dries locator could not be read legally, so I put it as a question; nothing is left for a human to decide.

## C01 — The proof's main step, the value (−1)^d on the relative interior of a d-polytope, names no input, and the *Needs:* line omits the one it naturally uses

The independence proof rests on one fact: every decomposition of the relative interior of a `d`-polytope sums to `(−1)^d`. That is Euler's relation for polytopes. §7.3a (line 3105) tells the implementer to use it but not where it comes from. Through GeometricTopology §11.1a it is `χ(P) − χ(∂P) = 1 − (1 − (−1)^d) = (−1)^d`. For example, d = 1 gives 1 − 2 = −1, d = 2 gives 1 − 0 = 1, and d = 0 gives 1 − 0 = 1. This route needs three things:
- the sphere value of §7.4, in the form Tau Ceti's `TauCeti.eulerChar_sphere_eq_one_sub`, which covers the empty sphere of dimension 0;
- Mathlib's `exists_homeomorph_image_interior_closure_frontier_eq_unitBall` (`Mathlib/Analysis/Convex/GaugeRescale.lean`), applied in the affine span, to identify the relative boundary with a sphere;
- §7.2 for `χ(P) = 1`.

Adding §7.4 to the *Needs:* line and half a sentence naming the step would close this. If the author prefers a combinatorial proof of Euler's relation, it would need its own source.

## C02 — Additivity presupposes that X ∪ Y and X ∩ Y are decomposable, which the section does not state

Without that, the formula at line 3106 cannot be written. The intersection is the easy half: `relint P ∩ relint Q`, when nonempty, is open in `aff P ∩ aff Q` and is the relative interior of `P ∩ Q`. The union needs `Y ∖ X`, a difference of relatively open polytopes, to be decomposable, and the common-refinement argument does not give that. Both follow from GeometricTopology §11.1a. Triangulate the closures of all the cells of both decompositions together. A relatively open convex subset of a polytope that meets a proper face lies in that face, so each open simplex inside a cell's closure lies either in the cell or in its relative boundary. Hence `X`, `Y`, `X ∪ Y`, `X ∩ Y` and `X ∖ Y` are all unions of open simplices. One clause before additivity would do: decomposable subsets are closed under union, intersection and difference.

## C03 — The new edge to GeometricTopology §11.1a appears only on §7.3a's own *Needs:* line

Three lists that record this roadmap's suppliers do not mention it:
- the Layer 7 Dependencies paragraph (line 3135);
- row 7 of the dependency-order table (line 5198), whose other rows do name cross-roadmap inputs;
- the `### From TauCetiRoadmap.GeometricTopology` contract (line 6164), which lists only §11.3, Layer 1 and Layer 11's ordered realization.

A reader who plans from the contracts misses the input. One clause in each would fix it: "§11.1a's joint triangulation of finitely many polytopes, consumed by 7.3a".

## N01 — van den Dries is cited at line 3109 but absent from `## References`

An entry would complete the list: L. van den Dries, *Tame Topology and o-minimal Structures*, London Mathematical Society Lecture Note Series 248, Cambridge University Press, 1998, Chapter 4, §2.

## N02 — The section map of the build guide (line 114) does not mention §7.3a

The guide lists the extra sections of every other layer, for example §5.8–§5.10 and §8.8c–§8.8d. Adding "§7.3a, the signed Euler valuation of polyhedral partitions, is a section of its own after §7.3" would keep it complete.

## N03 — No Check separates (−1)^(dim c) from (−1)^(codim c)

The three Checks live in ℝ and ℝ², where the two signs agree (for example, [0, 1) gives 0 both ways). A Check in odd ambient dimension would tell them apart: the closed segment [0, 1] ⊂ ℝ gives 2 − 1 = 1, the dimension convention, while the codimension sign gives −1.

## Questions for the author

- Does van den Dries, Chapter 4, §2 state the agreement of the Euler characteristic with the topological one on compact sets, or is that in Chapter 8 (Triangulation)? And would you say in the citation that the polyhedral statement is the case of the semilinear o-minimal structure, since the book works with o-minimal cells? I could not check either point: I found no legal copy, and the Cambridge Core page shows only the chapter list (Chapter 4, "Definable Invariants: Dimension and Euler Characteristic", pp. 63–78; Chapter 8, "Triangulation", pp. 119–140).

## Previous findings

The previous report reviewed another open pull request's change to this folder, the one that adds §1.7. It had no finding.
- Its notes N01 and N02 concern §1.7, which is not at this head. They do not apply here.
- Its N03, on the deprecated `continuous_subtype_val` in `Suggested.lean`, is repaired on main. The name no longer occurs at this head, and elaboration gives only `sorry` warnings.
- Its deferred D01, three undeclared Tau Ceti names in §5.0, §8.8 and the supplier contracts, no longer applies. The citation resolver finds no backticked name missing at this head.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 7.3a definition `χ_c = Σ (−1)^dim c` | ∅; a point; [0,1] ⊂ ℝ as {0},(0,1),{1} | 0; 1; 1 − 1 + 1 = 1 (codimension sign would give −1) | determines the object; convention not pinned by a Check | N03 |
| 7.3a independence of the decomposition | [0,1) in two decompositions; closed triangle by faces versus barycentric subdivision | 1 − 1 = 0 and 1 − 1 + 1 − 1 = 0; 3 − 3 + 1 = 1 versus 7 − 12 + 6 = 1 | holds | none |
| 7.3a common refinement | (0,1) ∩ (1/2,2); open triangle ∩ an open segment crossing it | (1/2,1) = relint [1/2,1]; an open subsegment = relint of a segment | pairwise intersections are relatively open polytopes or empty | none |
| route value (−1)^d on relint of a d-polytope | d = 0, 1, 2, 3; open triangle barycentrically subdivided | 1; −1; 1; −1 via 1 − (1 − (−1)^d); interior cells 6 − 6 + 1 = 1 | true; input unnamed | C01 |
| 7.3a additivity | [0,1],[1,2]; [0,1),[1,2]; open triangle with a disjoint closed edge; X = Y | 1 + 1 − 1 = 1; 0 + 1 − 0 = 1; 1 + 1 − 0 = 2; χ_c X | holds; decomposability of X ∪ Y unstated | C02 |
| 7.3a χ_c = §7.1 Euler characteristic, X compact | ∅; closed triangle; triangle boundary; two points; non-compact [0,1) | 0 = 0; 1 = 1; 3 − 3 = 0 = χ(S¹); 2 = 2; 0 ≠ 1 | holds; compactness needed | none |
| Check: [0,1) | two decompositions; space | 0, 0; contractible so χ = 1 | true | none |
| Check: open triangle with one closed edge | cells 2-cell, open edge, two vertices | 1 − 1 + 2 = 2; the set is convex, χ = 1 | true | none |
| Check: closed triangle | faces | 1 − 3 + 3 = 1 = χ | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.3a | AlgebraicTopology §7.1 | yes, README line 3015 | yes: `TauCeti.eulerChar` of finite CW type, the right side of the comparison | own section |
| §7.3a | AlgebraicTopology §7.2 | yes, line 3045 | yes: homotopy invariance gives χ(P) = 1 | own section |
| §7.3a | AlgebraicTopology §7.3 | yes, line 3078 | yes: subcomplex and stratification additivity | own section |
| §7.3a | GeometricTopology §11.1a | yes, on main (README line 10159) | yes: a finite family of bounded convex polytopes in a finite-dimensional real space is the carrier of a finite complex with each polytope a subcomplex | same setting |
| §7.3a (route, uncited) | AlgebraicTopology §7.4 | yes, line 3121 | yes: `TauCeti.eulerChar_sphere` gives χ(∂P) | C01 |

- Downstream use: χ_c X = `TauCeti.eulerChar` X for compact decomposable X ⊆ V, 5 clauses: V finite-dimensional real → Mathlib `FiniteDimensional`; cells → Mathlib `intrinsicInterior` of `convexHull` of a finite set; χ_c well defined → §7.3a independence (GeometricTopology §11.1a, §7.4 per C01); `FiniteCWType X` → GeometricTopology §11.1a and Tau Ceti `TauCeti.IsTriangulable.finiteCWType` (needs `CompactSpace`); `eulerChar` → §7.1, `TauCeti.eulerChar_eq_cwEulerChar`.
- Library declarations opened at the pin: Mathlib `exists_homeomorph_image_eq` and `exists_homeomorph_image_interior_closure_frontier_eq_unitBall` (`Analysis/Convex/GaugeRescale.lean`), `intrinsicInterior` (`Analysis/Convex/Intrinsic.lean`); Tau Ceti `TauCeti.eulerChar` and `TauCeti.eulerChar_eq_cwEulerChar` (`AlgebraicTopology/Cellular/EulerCharacteristic/FiniteCWType.lean`), `TauCeti.eulerChar_sphere` and `TauCeti.eulerChar_sphere_eq_one_sub` (`…/Sphere.lean`), `TauCeti.IsTriangulable.finiteCWType` (`Topology/Triangulable/FiniteCWType.lean`). No polyhedral Euler valuation exists in either library.
- Source locators checked against the text: 0 of 1. The one locator the change adds (van den Dries, Ch. 4, §2) has no legal copy. Its chapter title and page range were confirmed on the publisher's page.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AlgebraicTopology/Suggested.lean` gives 22 `sorry` warnings and nothing else. The file is byte-identical to main's; 0 declarations were added, removed or restated, and the headline theorems are untouched.
- Automatic checks: all passed. Dependency check `depcheck: 66 roadmaps, 242 edges, 0 problem(s)`; section check `sections: 0 finding(s) against 8c9484b1fba1`; neither prints an UPWARD or CYCLE line. Fingerprints: no unit changes. Files outside the folder: only GeometricTopology, which is the pull request's own folder.
- Record against the merge base: 8 layers at both, none removed or retitled; 0 lines deleted; one heading added. Overlaps: the open pull request adding §1.7 merges cleanly. The other one conflicts only in Polylogarithms, which this change does not touch.
- Overlap check: read ClassifyingSpaces, CharacteristicClasses, GeneralizedCohomology, plus ShimuraVarieties (o-minimal dimension, van den Dries Ch. 4 §1, no Euler characteristic) and PolyhedralAndCubicalComplexesDictionary; nothing shared.
- Title and description: every sentence holds at this head (§11.1a is on main; the README is the only file of this folder changed); no change is left unstated. Filed text: none found.

Source independence: changed passages only: 1 passage (the §7.3a paragraph and its three Checks) compared with 0 sources, because the one source it cites, van den Dries, has no legal copy; the Checks are original small computations. Arrangement not compared (no layer added, removed or reordered). Largest share: hatcher, roughly 100 of about 140 locators by a count of citations with a theorem, exercise, page or section number.

Research link: §7.3a is the polyhedral case of the o-minimal Euler characteristic of van den Dries (1998), Chapter 4. The roadmap's headlines (CW approximation, Poincaré duality, the homological Whitehead theorem, representability) are the foundations GeneralizedCohomology, ClassifyingSpaces and CharacteristicClasses build on. This rests on the README's summary and its references (Hatcher, 2002).

Scope: mainstream mathematics — §7.3a rests on van den Dries, Tame Topology and o-minimal Structures (Cambridge University Press, LMS Lecture Note Series 248, 1998), verified on the publisher's book page reached through DOI 10.1017/CBO9780511525919; the roadmap's subject is classical algebraic topology; nothing is the author's own.

## Filed text

Filed text: none found.

## Not verifiable

- 7.3a's locator (van den Dries, Chapter 4, §2): no legal copy. The sources service found only the Cambridge Core landing page, which gives the chapter list.
- The other fourteen targets of the seeded sample (1.5, 2.5, 3.5, 4.1, 4.3, 4.7, 5.8, 5.9, 6.4, 8.2, 8.3, 8.5, 8.12, 8.16) lie in untouched text that the change does not affect, so their locators were not opened in this review of the change.

## Source issues

- none

## For the human reviewers

- none
