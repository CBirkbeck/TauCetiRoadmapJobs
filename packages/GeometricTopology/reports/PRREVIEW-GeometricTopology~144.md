# Review of GeometricTopology (pull request #7660 at 2303059)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 17 changed lines since `8c9484b`. The one added section, §1.7.1a (a connected triangulated compact PL surface with nonempty connected boundary and Euler characteristic `1` is a PL disc), was checked against the classification of §1.7, the Euler characteristic formula of §1.7.1, the PL/smooth comparison of §11.2.1 and the combinatorial manifolds of §11.3; it is true as stated, its route is sound, its two Checks and its dunce-hat remark are correct, and nothing in Mathlib, Tau Ceti or another roadmap already states it. The head is the one the previous review read, so its small correction and its format note stand unrepaired. Accepted, with one small correction and one format note, neither blocking; one question for the author; nothing for a human to decide.

## C01 — The hypothesis that the boundary is connected follows from the other hypotheses of §1.7.1a

The statement (lines 881–882, "with nonempty connected boundary and Euler characteristic `1`") asks whoever applies the test to prove that the boundary is a single circle, which is never needed. By the formula of §1.7.1 item 2, `χ = 2 − 2p − q − r` for `p` handles, `q` crosscaps and `r` boundary circles; `χ = 1` gives `2p + q + r = 1`, and `r ≥ 1` then forces `p = q = 0`, `r = 1`. So a connected compact surface with `χ = 1` and nonempty boundary is the disc (with empty boundary it is `ℝP²`). The statement stays true with "nonempty boundary" alone, and the route is unchanged. You could drop "connected" and add a clause that the boundary is then one circle, or keep it and say in a clause that it is implied.

## N01 — Neither Check separates the boundary hypothesis or connectedness from the Euler characteristic

Both examples of the first Check (Möbius band, annulus) already fail `χ = 1`. Two Checks that each fail exactly one hypothesis would be the six-vertex `ℝP²` (`6 − 15 + 10 = 1`, empty boundary) and the disjoint union of a disc and a torus (`χ = 1 + 0 = 1`, one boundary circle, not connected).

## Questions for the author

- The description says both added sections are ones that Dorn–Douglas, *Framed combinatorial topology*, uses. Which statement there uses the surface disc test? I did not open that text in this round, and no roadmap, on main or in an open pull request, cites §1.7.1a; naming the consuming statement or roadmap in the description would settle where the section is used.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.7.1a: connected compact PL surface, `∂` nonempty connected, `χ = 1` ⇒ PL disc | orientable `(g, b)`; nonorientable `(k, b)`, `k ≥ 1` | `2 − 2g − b = 1` ⇒ `(0, 1)`; `2 − k − b = 1` ⇒ `(1, 0)`, which has `∂ = ∅` | true | C01 |
| §1.7.1a: which hypotheses are needed | `ℝP²`; disc ⊔ torus; dunce hat; sphere | `χ = 1`, `b = 0`; `χ = 1`, `b = 1`, disconnected; `χ = 1`, edges in 3 triangles; `χ = 2` | nonempty boundary, connectedness, manifold needed; connected `∂` implied | N01 |
| §1.7.1a Check 1 | Möbius band; annulus | `χ = 0`, `b = 1`; `χ = 0`, `b = 2` | true; both fail `χ = 1` | none |
| §1.7.1a Check 2 | cone on an `n`-gon, `n = 3, 4` | `(n+1) − 2n + n = 1`: `4 − 6 + 3`, `5 − 8 + 4`; boundary the `n`-gon; vertex links arcs or the `n`-gon | true | none |
| §1.7.1a remark: contractibility does not suffice off manifolds | dunce hat of §11.5 (`a a a⁻¹`) | contractible, `χ = 1 − 1 + 1 = 1`; the edge `a` lies in three triangles, so no vertex link is a circle or arc there | true; agrees with §11.5's Checks | none |
| §1.7 classification, as used | `S²`, `T²`, `ℝP²`, annulus, Möbius band, disc | `χ` = 2, 0, 1, 0, 0, 1; `b` = 0, 0, 0, 2, 1, 1 | agrees with §1.7's Checks and §1.7.1 item 2 | none |
| §11.2.1 item 4, as used | Hatcher, torus trick, §1 (hatcher-torustrick lines 40–62) | smooth and PL categories equivalent in dimension two; Theorems A and B as the item cites them | supports the transfer from the smooth classification to a PL homeomorphism | none |
| §1.7.1a written in Lean (probe) | `IsCombinatorialManifold K 2`, `Finite (Face K)`, `ConnectedSpace (Realization K)`, `manifoldBoundary K ≠ ⊥`, `eulerChar (Realization K) = 1` ⇒ `IsCombinatorialBall K 2` | elaborates at the pins with only the `sorry` warning; no hidden hypothesis | statable; not a headline, so not required in `Suggested.lean` | none |

- Downstream use: the surface disc test (§1.7.1a), 6 clauses: finite complex → Mathlib-style `AbstractSimplicialComplex` with `Finite (Face K)` (Tau Ceti); compact PL `2`-manifold → `PreAbstractSimplicialComplex.IsCombinatorialManifold` (§11.3, §1.7.1 item 1); connected → Mathlib `ConnectedSpace`; nonempty boundary → `PreAbstractSimplicialComplex.manifoldBoundary`; `χ = 1` → `TauCeti.eulerChar` with `AbstractSimplicialComplex.eulerChar_realization`; PL homeomorphic to `Δ²` → `IsCombinatorialBall`, through §§1.7, 11.2.1 item 4 and 11.3.
- Record: README at `8c9484b` against the head: 17 lines inserted, none deleted; no layer, section, item or tag removed or renumbered.
- Citations of the changed section: §§1.7, 1.7.1, 11.2.1, 11.3 on its *Needs:* line and §11.5 in a remark; all this roadmap's own, each read and stating what is used. No other roadmap is cited, so there is no table of supplier citations.
- Library declarations opened at the Tau Ceti pin: `IsCombinatorialBall` and `IsCombinatorialManifold` (`AlgebraicTopology/SimplicialComplex/CombinatorialManifold/Basic.lean`), `manifoldBoundary` (`.../CombinatorialManifold/Boundary.lean`), `eulerChar_realization` (`.../Realization/CWComplex/EulerCharacteristic.lean`), `LowDimTopology/Surface/Disk.lean` (no disc-recognition theorem: no duplication).
- Overlap check: read GeometricTopologyPartII, TanglesLongKnotsAndSatellites, SuturedManifoldsAndTautFoliations, SurfacesInFourManifolds, DehnSurgeryIntersectionGraphs, GraphManifolds by a search of every open head and main for a recognition of the disc among triangulated surfaces and for the id `1.7.1a`; nothing shared. The other open pull requests that change this folder merge cleanly with this head, except one whose conflict lies in a BelyiMaps file this pull request does not touch.
- Automatic checks, run again at this head: dependency check `depcheck: 70 roadmaps, 264 edges, 0 problem(s)` (no UPWARD or CYCLE line); section check `sections: 0 finding(s) against 8c9484b1fba1`; fingerprints: no unit of the folder changes; the only change outside the folder is the AlgebraicTopology README, which is this pull request's own.
- Elaboration: `lake env lean` of `Suggested.lean` (unchanged by the pull request) exits 0 with 40 `sorry` warnings and nothing else.
- Source locators checked: 1 (Hatcher, torus trick, §1 with Theorems A and B). The change adds no locator.
- Filed text: none found.

Source independence: changed passages only; the added section (statement, remark, two Checks) compared with 1 source (Hatcher, torus trick, §1), none shared; the change adds no source locator; the arrangement was not compared, since no layer is added, removed or reordered.

Research link: the roadmap's layers state research results its sources give: Property P (Kronheimer–Mrowka 2004), the Conway knot not slice (Piccirillo 2020), the triangulation conjecture (Manolescu 2016), virtual Haken (Agol 2013). §1.7.1a is the disc case of §1.7's surface classification, contrasted with Zeeman's dunce hat (§11.5). Rests on the README.

Scope: mainstream mathematics — §1.7.1a is the disc case of §1.7's surface classification (Hirsch, *Differential Topology*, Springer GTM 33, 1976, Chapter 9); the dunce hat is Zeeman's (Topology 2, 341–358); both venues checked on Crossref. Roadmap on main; one corollary section added, no new source, none by the author.

## Filed text

Filed text: none found.

## Not verifiable

- Hirsch, *Differential Topology*, Chapter 9, Theorems 3.5–3.11 (the classification of §1.7 on which §1.7.1a rests): recorded as uncertified, not opened.
- Zeeman, *On the dunce hat* (§11.5, cited in the remark): no copy in the roadmap's sources; the facts used were computed instead.
- The other targets of the seeded sample (3.4, 4.4.4, 4.4.5, 4.5.2, 4.5.4, 4.7.8, 4.8, 4.10, 4.11.1, 5.2, 10.1, 11.1a, 11.4) lie outside the changed and affected text and were not checked in this review of the change.

## Source issues

- none

## For the human reviewers

- none
