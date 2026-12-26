# Review of AlgebraicTopology (pull request #7660 at 1e0878a)
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `6565077` (0 lines), and the one change of the pull request since then is a citation in GeometricTopology's Layer 4 Dependencies, which this folder neither cites nor depends on. I read the title and description against this head; each sentence holds, including the new paragraph on the TypeAHeckeAlgebras citation. There is no finding, so the folder is accepted, with three format notes carried from the previous review, none blocking. The missing fingerprint record is on the board's record as a deferred point, the van den Dries locator still could not be read, and nothing is left for a human to decide.

## N01 — van den Dries is cited in §7.3a (line 3120) but has no entry under `## References`

For example: L. van den Dries, *Tame Topology and o-minimal Structures*, London Mathematical Society Lecture Note Series 248, Cambridge University Press, 1998.

## N02 — The section map of the build guide (line 114) reads "Stage 7 items 1–4 are §§7.1–7.4" and does not mention §7.3a

The guide names the lettered sections of other layers (§8.8c, §8.8d); a clause for §7.3a would keep it complete.

## N03 — No Check separates (−1)^(dim c) from (−1)^(codim c)

The planar Checks have even ambient dimension and `[0, 1)` gives 0 under both signs. The closed segment `[0, 1] ⊂ ℝ` tells them apart: 2 − 1 = 1 with the dimension sign, −2 + 1 = −1 with the codimension sign.

## Deferred findings

- D01 — stands

## Questions for the author

- Does van den Dries, Chapter 4, §2 state the agreement with the topological Euler characteristic on compact sets, or is that in the triangulation chapter (Chapter 8)? The book works with o-minimal cells, not relative interiors of polytopes: would the citation say that the polyhedral statement is the semilinear case? I could not check either: no legal copy was found.

## Previous findings

The previous report had no finding (no R item). Its small correction and format notes at this head:

- C01 — not repaired: deferred (D01). The description still says "no file under `goals/fingerprint-changes/` records them", which is true at this head.
- N01, N02, N03 — not repaired: the References list, line 114 of the guide and the Checks of §7.3a are unchanged; written again above as format notes.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §7.3a, as the title and description cite it: `χ_c` takes `(−1)^d` on the relative interior of a `d`-polytope, from the sphere values of §7.4 | d = 0, 1, 2, 3 | `1 − (1 − (−1)^d)`: 1 − 0 = 1; 1 − 2 = −1; 1 − 0 = 1; 1 − 2 = −1 | equals (−1)^d | none |
| §7.3a Checks and agreement with §7.1 on compact sets | `[0,1)`; `[0,1]`; open triangle with one closed edge; closed triangle | 1 − 1 = 0 (space has χ = 1, not compact); 2 − 1 = 1 = χ; 1 − 1 + 2 = 2; 1 − 3 + 3 = 1 = χ | consistent | none |
| description, GeometricTopology §1.7.1a: connected compact surface, nonempty boundary, χ = 1 is a disc | orientable `2 − 2g − b`, non-orientable `2 − k − b`, with b ≥ 1 | χ = 1 forces g = 0, b = 1 (disc); k ≥ 1 gives χ ≤ 0; Möbius band 0, annulus 0 | only the disc; one boundary circle | none |

The rows for the untouched statements stand as in the previous review, of `6565077`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.3a | GeometricTopology §11.1a | yes, on main and at this head ("11.1a Finite polyhedra, projections and general position") | yes: the union of finitely many bounded convex polytopes carries a finite complex in which each is the carrier of a subcomplex | unchanged since `6565077`; no return edge |

- Change since `6565077`: 0 lines in the folder; outside it one line of `TauCetiRoadmap/GeometricTopology/README.md` (Layer 4 Dependencies: "TypeAHeckeAlgebras H1, H2" becomes "TypeAHeckeAlgebras Layers 1 and 2"), the pull request's own folder, not cited by this roadmap. No other file outside the two folders changes.
- Title and description against this head: each sentence holds. §7.3a's contents as listed; §11.1a is on main; Layer 7's Dependencies, the dependency-order table and the supplier contract name it; the Layer 4 citation changed as described, and a "TypeAHeckeAlgebras H2" citation remains elsewhere in GeometricTopology as the description says; fingerprint counts 5 and 102 agree with the check (107 transitions, all unclassified, no record file). No change left unstated: one heading added, none removed, no Lean declaration changed.
- Library declarations opened at the pin: 2, both present (`TauCeti.eulerChar_sphere_eq_one_sub` in `TauCeti/AlgebraicTopology/Cellular/EulerCharacteristic/Sphere.lean`; Mathlib `exists_homeomorph_image_interior_closure_frontier_eq_unitBall` in `Mathlib/Analysis/Convex/GaugeRescale.lean`).
- Source locators checked against the text: 0 of 1 (van den Dries: no legal copy). Seeded sample: none of the fifteen targets falls in changed text.
- Elaboration of `TauCetiRoadmap/AlgebraicTopology/Suggested.lean`: `sorry` warnings only (22); the file is unchanged by the pull request.
- Automatic checks: all passed. `depcheck: 140 roadmaps, 704 edges, 0 problem(s)`; `sections: 0 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD block)`; no UPWARD or CYCLE line. `metadata.toml` has `core = true`.
- Record against the merge base: 8 layers at both, none removed or retitled; one heading added (§7.3a). Overlaps: the other open pull requests that change this folder merge cleanly in it; nothing dropped or shared.
- Overlap check: read ClassifyingSpaces, CharacteristicClasses, GeneralizedCohomology; nothing shared. Filed text: none found.

Source independence: changed passages only: 0 passages compared with 0 sources, since the folder has no changed passage since `6565077`. Arrangement not compared (no layer added, removed or reordered). Largest share: hatcher, 66 page locators of about 200.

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
