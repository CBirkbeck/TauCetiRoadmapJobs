# Review of AlgebraicTopology (pull request #7660 at 2303059)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 20 changed lines since `8c9484b`. The change is the new §7.3a; I recomputed its definition, the independence of the decomposition, additivity, the agreement with §7.1 on compact sets and its three Checks, and all are true, and its one supplier citation, GeometricTopology §11.1a, is on main and states what is used. There is no finding, so the folder is accepted, with three small corrections (the route's Euler-relation step names no input; closure of decomposable sets under union and intersection is unstated; the supplier lists do not record the new GeometricTopology edge) and three format notes, none blocking. The van den Dries locator could not be read legally and is put as a question; nothing is left for a human to decide.

## C01 — The route's main step, the value (−1)^d on the relative interior of a d-polytope, names no input, and the *Needs:* line omits the section it uses

After the common refinement, independence rests on one fact: every decomposition of the relative interior of a `d`-polytope `P` sums to `(−1)^d`. §7.3a (line 3105) names the value but not where it comes from, so an implementer has to find the route. Through GeometricTopology §11.1a (triangulate `P` with the closures of the cells as subcomplexes) it is `χ(P) − χ(∂P) = 1 − (1 − (−1)^d) = (−1)^d`: for d = 0, 1, 2, 3 this gives 1, −1, 1, −1. The step `χ(∂P) = 1 + (−1)^(d−1)` is the sphere value of §7.4 (Tau Ceti's `TauCeti.eulerChar_sphere_eq_one_sub`, which covers the empty sphere for d = 0), with Mathlib's `exists_homeomorph_image_interior_closure_frontier_eq_unitBall` applied in the affine span to identify `∂P` with a sphere; §§7.1–7.3 alone do not give it.

Adding §7.4 to the *Needs:* line, and half a sentence naming the step, would close this.

## C02 — Additivity presupposes that X ∪ Y and X ∩ Y are decomposable, which the section does not state

The formula at line 3106 cannot be written without it, and the common refinement gives only the intersection: `relint P ∩ relint Q`, when nonempty, is the relative interior of `P ∩ Q`. The union needs `Y ∖ X` decomposable. It is: triangulate the closures of all cells of both decompositions jointly (GeometricTopology §11.1a); a relatively open convex set inside a polytope that meets a proper face lies in that face, so every open simplex inside a cell's closure lies in the cell or in its relative boundary, and `X`, `Y`, `X ∪ Y`, `X ∩ Y`, `X ∖ Y` are unions of open simplices. One clause before the additivity formula would do: decomposable subsets are closed under finite union, intersection and difference.

## C03 — The new edge to GeometricTopology §11.1a is recorded only on §7.3a's own *Needs:* line

The Layer 7 Dependencies paragraph (line 3135), row 7 of the dependency-order table (line 5198) and the contract `### From TauCetiRoadmap.GeometricTopology` (line 6164, which lists §11.3, Layer 1 and Layer 11's ordered realization) do not mention it, so a reader who plans from the contracts misses the input. One clause in each would fix it, for example "§11.1a's joint triangulation of finitely many polytopes, consumed by 7.3a".

## N01 — van den Dries is cited at line 3109 but has no entry under `## References`

For example: L. van den Dries, *Tame Topology and o-minimal Structures*, London Mathematical Society Lecture Note Series 248, Cambridge University Press, 1998.

## N02 — The section map of the build guide (line 114) reads "Stage 7 items 1–4 are §§7.1–7.4" and does not mention §7.3a

The guide names the lettered sections of other layers (§8.8c, §8.8d); a clause for §7.3a would keep it complete.

## N03 — No Check separates (−1)^(dim c) from (−1)^(codim c)

The Checks live in ℝ and in the plane; the planar ones have even ambient dimension, and `[0, 1)` gives 0 under both signs. The closed segment `[0, 1] ⊂ ℝ` would tell them apart: 2 − 1 = 1 with the dimension sign, −2 + 1 = −1 with the codimension sign.

## Questions for the author

- Does van den Dries, Chapter 4, §2 state the agreement with the topological Euler characteristic on compact sets, or is that in the triangulation chapter (Chapter 8)? And the book works with o-minimal cells, not relative interiors of polytopes: would the citation say that the polyhedral statement is the semilinear case read through polytope cells? I could not check either: no legal copy was found (the publisher's page is not open).

## Previous findings

The previous review read this same head and had no finding. Its three small corrections and three format notes are not repaired (the head has not moved); I verified each again and they stand as C01–C03 and N01–N03 above.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 7.3a definition `χ_c = Σ (−1)^dim c` | ∅; a point; [0,1] as {0},(0,1),{1} | 0; 1; 1 − 1 + 1 = 1 (codimension sign: −1) | determines the object; sign not pinned by a Check | N03 |
| 7.3a independence | [0,1) two ways; closed triangle by faces versus barycentric subdivision | 1 − 1 = 0, 1 − 1 + 1 − 1 = 0; 3 − 3 + 1 = 1 versus 7 − 12 + 6 = 1 | holds | none |
| common refinement | (0,1) ∩ (1/2,2); open triangle ∩ crossing open segment | (1/2,1) = relint [1/2,1]; open subsegment | intersections are relint of P ∩ Q or empty | none |
| route value (−1)^d on relint of a d-polytope | d = 0,1,2,3; open triangle barycentrically subdivided | 1, −1, 1, −1 via 1 − (1 − (−1)^d); 6 − 6 + 1 = 1 | true; input (§7.4) unnamed | C01 |
| 7.3a additivity | [0,1],[1,2]; [0,1),[1,2]; open triangle and disjoint closed edge; X = Y | χ_c[0,2] = 1 = 1 + 1 − 1; χ_c[0,2] = 1 = 0 + 1 − 0; 1 + 1 − 0 = 2; χ_c X | holds; closure under ∪, ∩ unstated | C02 |
| 7.3a χ_c = §7.1 Euler characteristic, X compact | ∅; closed triangle; triangle boundary; two points; non-compact [0,1) | 0 = 0; 1 = 1; 3 − 3 = 0 = χ(S¹); 2 = 2; 0 ≠ 1 | holds; compactness needed (compact union of open simplices is a subcomplex) | none |
| Check: [0,1) | both decompositions; the space | 0, 0; contractible, χ = 1 | true | none |
| Check: open triangle with one closed edge | 2-cell, open edge, two vertices | 1 − 1 + 2 = 2 | true | none |
| Check: closed triangle | faces | 1 − 3 + 3 = 1 = χ | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.3a | AlgebraicTopology §7.1 | yes, README line 3015 | yes: `TauCeti.eulerChar` of a space of finite CW type | own section |
| §7.3a | AlgebraicTopology §7.2 | yes, line 3045 | yes: homotopy invariance, χ(P) = 1 | own section |
| §7.3a | AlgebraicTopology §7.3 | yes, line 3078 | yes: subcomplex and stratification additivity | own section |
| §7.3a | GeometricTopology §11.1a | yes, on main and at this head (`TauCetiRoadmap/GeometricTopology/README.md`, heading "11.1a Finite polyhedra, projections and general position") | yes: finitely many bounded convex polytopes in a finite-dimensional real space are subcomplexes of one finite complex on their union | same setting; its *Needs:* is §11.1 and library names, no return edge |
| §7.3a (route, uncited) | AlgebraicTopology §7.4 | yes, line 3121 | yes: sphere value | C01 |

- Downstream use: `χ_c X = TauCeti.eulerChar X` for compact decomposable X, 4 clauses: cells → Mathlib `intrinsicInterior` of a `convexHull` of a finite set; χ_c well defined → §7.3a independence (GeometricTopology §11.1a; §7.4 per C01); finite CW type of X → GeometricTopology §11.1a with `TauCeti.IsTriangulable.finiteCWType` (`Topology/Triangulable/FiniteCWType.lean`, needs `CompactSpace`); Euler characteristic → §7.1, `TauCeti.eulerChar_eq_cwEulerChar`.
- Library declarations opened at the pin: 6 (Tau Ceti `eulerChar_eq_cwEulerChar`, `eulerChar_sphere`, `eulerChar_sphere_eq_one_sub`, `eulerChar_union_add_eulerChar_inter`, `IsTriangulable.finiteCWType`; Mathlib `exists_homeomorph_image_interior_closure_frontier_eq_unitBall` in `Analysis/Convex/GaugeRescale.lean`). No polyhedral Euler valuation in either library.
- Source locators checked against the text: 0 of 1 (van den Dries: no legal copy). Seeded sample: only 7.3a falls in changed text.
- Elaboration of `TauCetiRoadmap/AlgebraicTopology/Suggested.lean`: `sorry` warnings only; the file is unchanged by the pull request (0 declarations added, removed or restated).
- Automatic checks: all passed. `depcheck: 70 roadmaps, 263 edges, 0 problem(s)`; `sections: 0 finding(s) against 8c9484b1fba1`; `signs: 0 problem(s)`; no UPWARD, CYCLE, UNRESOLVED or HELD line. Fingerprints: no unit changes.
- Record against the merge base: 8 layers at both, none removed or retitled; 0 lines deleted; one heading added. Files outside the folder: only GeometricTopology, the pull request's own. The open pull request that also changes this folder merges cleanly with this one; the other conflict listed lies in a folder this pull request does not touch.
- Overlap check: read ClassifyingSpaces, CharacteristicClasses, GeneralizedCohomology, and IntegralGeometryOfConvexBodies; the last owns (§2.3) the additive Euler characteristic on finite unions of compact convex bodies and places relatively open polyhedra beyond its scope, so χ_c on partitions into relative interiors has the single owner AlgebraicTopology §7.3a; nothing shared.
- Title and description: each sentence holds at this head; no change left unstated. Filed text: none found.

Source independence: changed passages only: 1 passage (the §7.3a paragraph and its three Checks) compared with 0 sources, since its one source, van den Dries, has no legal copy; the Checks are small computations of the roadmap's own. Arrangement not compared (no layer added, removed or reordered). Largest share: hatcher, 66 page locators of about 200.

Research link: §7.3a is the polyhedral case of the o-minimal Euler characteristic of van den Dries (1998), Chapter 4. The roadmap's headlines (CW approximation, Poincaré duality, the homological Whitehead theorem, representability) are the foundations GeneralizedCohomology, ClassifyingSpaces and CharacteristicClasses build on. This rests on the README's summary and its references (Hatcher, 2002).

Scope: mainstream mathematics — §7.3a rests on van den Dries, Tame Topology and o-minimal Structures (Cambridge University Press, LMS Lecture Note Series 248, 1998), verified on the publisher's book page reached through DOI 10.1017/CBO9780511525919; the roadmap's subject is classical algebraic topology; nothing is the author's own.

## Filed text

Filed text: none found.

## Not verifiable

- 7.3a's locator (van den Dries, Chapter 4, §2): no legal copy; the sources service reached only the publisher's landing page.
- The other fourteen targets of the seeded sample lie in untouched text the change does not affect; their locators were not opened in this review of the change.

## Source issues

- none

## For the human reviewers

- none
