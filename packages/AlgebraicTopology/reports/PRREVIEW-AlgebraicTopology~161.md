# Review of AlgebraicTopology (pull request #7660 at 6565077)
**Verdict:** accepted

**Summary.** An incremental re-review of the 24 lines changed since `2303059`, and a first reading of the title and description against this head. The three small corrections of the previous review are repaired, and the added route text of §7.3a is true: I recomputed the value `(−1)^d`, the face argument behind the closure of decomposable sets, and opened the two library declarations it names. There is no finding, so the folder is accepted, with one small correction (the five fingerprint changes of Layer 7 are not classified in a record file) and three format notes carried from the previous review, none blocking. The van den Dries locator still could not be read; nothing is left for a human to decide.

## C01 — The five fingerprint changes of Layer 7 are left unclassified

The edit to Layer 7's Dependencies paragraph changes the fingerprints of Layer 7 and of §§7.1–7.4, and the pull request carries no file under `goals/fingerprint-changes/`; the description says so itself ("no file under `goals/fingerprint-changes/` records them"). Without the record the completion recorded for those five units is not carried over. I read the five units at the merge base and at this head: their own text is unchanged line for line, and the only change is the clause "for §7.3a, GeometricTopology §11.1a's joint triangulation of finitely many polytopes" in the layer's Dependencies paragraph, which requires nothing more of §§7.1–7.4. `editorial` is therefore the right kind for all five. `tauceti-roadmap fingerprints --pr 7660 --kinds FILE` writes the record; the description's sentence on it then needs the file's name instead of "no file".

## N01 — van den Dries is cited in §7.3a (line 3120) but has no entry under `## References`

For example: L. van den Dries, *Tame Topology and o-minimal Structures*, London Mathematical Society Lecture Note Series 248, Cambridge University Press, 1998.

## N02 — The section map of the build guide (line 114) reads "Stage 7 items 1–4 are §§7.1–7.4" and does not mention §7.3a

The guide names the lettered sections of other layers (§8.8c, §8.8d); a clause for §7.3a would keep it complete.

## N03 — No Check separates (−1)^(dim c) from (−1)^(codim c)

The planar Checks have even ambient dimension and `[0, 1)` gives 0 under both signs. The closed segment `[0, 1] ⊂ ℝ` tells them apart: 2 − 1 = 1 with the dimension sign, −2 + 1 = −1 with the codimension sign.

## Questions for the author

- Does van den Dries, Chapter 4, §2 state the agreement with the topological Euler characteristic on compact sets, or is that in the triangulation chapter (Chapter 8)? The book works with o-minimal cells, not relative interiors of polytopes: would the citation say that the polyhedral statement is the semilinear case? I could not check either: no legal copy was found.

## Previous findings

The previous report had no finding (no R item). Its small corrections and format notes at this head:

- C01 — repaired: "That value is `χ(P) − χ(∂P) = 1 − (1 − (−1)^d)` … by §7.4 (Tau Ceti's `TauCeti.eulerChar_sphere_eq_one_sub` …)"; the *Needs:* line now reads §§7.1–7.4.
- C02 — repaired: "Prove that the decomposable subsets … are closed under union, intersection and difference: a joint triangulation of the closures of the cells of two decompositions (GeometricTopology §11.1a) …".
- C03 — repaired: Layer 7's Dependencies, row 7 of the dependency-order table and the GeometricTopology supplier contract each name §11.1a for 7.3a.
- N01, N02, N03 — not repaired: the References list, line 114 of the guide and the Checks are as before; written again above as format notes.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 7.3a route: value on relint of a d-polytope is `χ(P) − χ(∂P)` | d = 0, 1, 2, 3; open triangle barycentrically subdivided | 1 − 0 = 1; 1 − 2 = −1; 1 − 0 = 1; 1 − 2 = −1; open simplices 1 − 6 + 6 = 1 | equals (−1)^d | none |
| `χ(∂P) = 1 − (−1)^d` by the sphere value | d = 0 (empty), 1 (two points), 2 (circle), 3 (S²) | 0, 2, 0, 2; pin: `eulerChar (sphere (0 : E) 1) = 1 - (-1) ^ finrank ℝ E` | agrees, d = 0 included | none |
| `∂P` is a sphere (Mathlib declaration in the affine span) | point in a 0-dimensional span; segment; triangle | hypotheses convex, bounded, nonempty interior hold in the span; frontier ↦ `sphere 0 1`: ∅, 2 points, circle | applies | none |
| a relatively open convex subset of a polytope meeting a proper face lies in it | open diagonal of a square; open segment along an edge; open edge of a subdivided triangle meeting a vertex | meets no proper face; lies in the edge; cannot occur (the vertex is an endpoint, not in the open edge) | true: a point of the set in a face is interior to segments of the set, so both ends lie in the face | none |
| closure under ∪, ∩, ∖ | [0,1) and [1/2,2]; open triangle and one of its closed edges | joint complex with vertices 0, 1/2, 1, 2: ∪ = [0,2] (χ_c 1), ∩ = [1/2,1) (χ_c 0), ∖ = [0,1/2) (χ_c 0); 1 = 0 + 1 − 0 | holds; additivity consistent | none |
| independence through the joint triangulation | relint of a triangle cut by a median into two open triangles and an open segment | 1 − 1 + 1 = 1 = (−1)² | holds | none |

The rows for the untouched statements (the definition, additivity, agreement with §7.1, the three Checks) stand as in the previous review, of `2303059`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.3a | AlgebraicTopology §§7.1–7.3 | yes, README lines 3015, 3045, 3078 | yes: Euler characteristic, homotopy invariance (`P` contractible), relative cell count of a pair | own sections |
| §7.3a | AlgebraicTopology §7.4 | yes, line 3132 | yes: the sphere values, realised by `TauCeti.eulerChar_sphere_eq_one_sub` (`AlgebraicTopology/Cellular/EulerCharacteristic/Sphere.lean`) | own section; added by the repair |
| §7.3a | GeometricTopology §11.1a | yes, on main and at this head ("11.1a Finite polyhedra, projections and general position") | yes: finitely many bounded convex polytopes in a finite-dimensional real space are carriers of subcomplexes of one finite complex on their union | no return edge |

- Library declarations opened at the pin: 2 (Tau Ceti `TauCeti.eulerChar_sphere_eq_one_sub`; Mathlib `exists_homeomorph_image_interior_closure_frontier_eq_unitBall` in `Analysis/Convex/GaugeRescale.lean`); both exist and state what the text says.
- Source locators checked against the text: 0 of 1 (van den Dries: no legal copy). Seeded sample: none of the fifteen targets falls in changed text.
- Elaboration of `TauCetiRoadmap/AlgebraicTopology/Suggested.lean`: `sorry` warnings only (22); the file is unchanged by the pull request.
- Automatic checks: all passed. `depcheck: 80 roadmaps, 301 edges, 0 problem(s)`; `sections: 0 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD block)`; no UPWARD or CYCLE line.
- Fingerprints: 5 units change (Layer 7, §§7.1–7.4), all unclassified, no record file; each read at the merge base and the head (C01).
- Record against the merge base: 8 layers at both, none removed or retitled; one heading added (§7.3a); 3 lines replaced, each kept with a clause added. Files outside the folder: only `TauCetiRoadmap/GeometricTopology/README.md`, the pull request's own.
- Title and description against this head: each sentence holds (§7.3a's contents as listed; §11.1a is on main; the three supplier lists name the input; five fingerprint units, no record file, which is C01); no change left unstated. Overlaps: the one other open pull request changing this folder merges cleanly; nothing dropped or shared.
- Overlap check: read ClassifyingSpaces, CharacteristicClasses, GeneralizedCohomology; nothing shared. Filed text: none found.

Source independence: changed passages only: 1 passage (the route text added to §7.3a) compared with 0 sources, since its one source, van den Dries, has no legal copy; the added sentences are a derivation from the roadmap's own sections and two library declarations. Arrangement not compared (no layer added, removed or reordered). Largest share: hatcher, 66 page locators of about 200.

Research link: §7.3a is the polyhedral case of the o-minimal Euler characteristic of van den Dries (1998), Chapter 4. The roadmap's headlines (CW approximation, Poincaré duality, the homological Whitehead theorem, representability) are the foundations GeneralizedCohomology, ClassifyingSpaces and CharacteristicClasses build on. This rests on the README's summary and its references (Hatcher, 2002).

Scope: mainstream mathematics — §7.3a rests on van den Dries, Tame Topology and o-minimal Structures (Cambridge University Press, LMS Lecture Note Series 248, 1998), verified on the publisher's book page reached through DOI 10.1017/CBO9780511525919; the roadmap's subject is classical algebraic topology; nothing is the author's own.

## Filed text

Filed text: none found.

## Not verifiable

- 7.3a's locator (van den Dries, Chapter 4, §2): no legal copy; the sources service reached only the publisher's landing page.
- The fifteen targets of the seeded sample lie in untouched text; their locators were not opened in this incremental re-review.

## Source issues

- none

## For the human reviewers

- none
