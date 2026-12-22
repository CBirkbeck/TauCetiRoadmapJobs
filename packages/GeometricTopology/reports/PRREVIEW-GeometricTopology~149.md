# Review of GeometricTopology (pull request #7660 at 6565077)
**Verdict:** accepted

**Summary.** An incremental re-review of 9 changed lines since `2303059`, with the pull request's title and description read against this head. The change rewrites the statement of §1.7.1a: the hypothesis that the boundary is connected is gone, and that the boundary is one circle is now derived from `χ = 2 − 2p − q − r = 1` with `r ≥ 1`; the derivation is correct and agrees with §1.7.1 item 2, and the title and description describe the section as it now stands. Accepted, with one small correction (in untouched text) and one format note, neither blocking; one question for the author; nothing for a human to decide.

## C01 — Untouched text: the supplier list of Layer 4 cites "TypeAHeckeAlgebras H1, H2", ids that roadmap no longer has

In the Dependencies paragraph of Layer 4 (line 6356) the citation "TypeAHeckeAlgebras H1, H2" names two ids with no sign, and TypeAHeckeAlgebras on main has no heading `H1` or `H2`: its *How to read the build* says its Layers 1–3 were formerly H1–H3. A reader who looks for H2 finds nothing, and the repository's reader of supplier lines cannot attach the second id to TypeAHeckeAlgebras. The description of this pull request already mentions the citation as pre-existing. Writing "TypeAHeckeAlgebras Layers 1 and 2" would repair it; it is not part of this change and does not block it.

## N01 — Neither Check of §1.7.1a separates the boundary hypothesis or connectedness from the Euler characteristic

Carried from the previous review. Both examples of the first Check (Möbius band, annulus) already fail `χ = 1`. Two Checks that each fail exactly one hypothesis would be the six-vertex `ℝP²` (`6 − 15 + 10 = 1`, empty boundary) and the disjoint union of a disc and a torus (`χ = 1 + 0 = 1`, one boundary circle, not connected).

## Questions for the author

- The description says both added sections are ones that Dorn–Douglas, *Framed combinatorial topology*, uses. Which statement there uses the surface disc test? I did not open that text, and no roadmap, on main or in an open pull request, cites §1.7.1a; naming the consuming statement or roadmap in the description would settle where the section is used.

## Previous findings

The previous report, of `2303059`, had no finding (no R-numbered point). Its two other remarks:

- C01 (connected boundary is implied) — repaired: "with nonempty boundary and Euler characteristic `1` is PL homeomorphic to the `2`-simplex, so that its boundary is one circle" (lines 881–883).
- N01 (Checks do not separate hypotheses) — not repaired: the two Checks are unchanged; written again above as N01.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.7.1a as restated: connected compact PL surface, `∂ ≠ ∅`, `χ = 1` ⇒ PL disc, `∂` one circle | `(p, q, r)` with `r ≥ 1`, `2p + q + r = 1` | only `(0, 0, 1)`; `(0,1,0)` is `ℝP²` with `r = 0`, excluded; `(0,0,2)` gives `χ = 0`; `(1,0,1)` gives `χ = −1` | true | none |
| §1.7.1a against §1.7.1 item 2 (the formula cited) | sphere, torus, `ℝP²`, annulus, Möbius band, disc | `χ = 2 − 2p − q − r` = 2, 0, 1, 0, 0, 1 | formula quoted as item 2 states it; consistent with its crosscap Check (`p = q = 1`, `r = 0`: `χ = −1`) | none |
| §1.7.1a: hypotheses still needed after the change | `ℝP²`; disc ⊔ torus; dunce hat | `χ = 1`, `r = 0`; `χ = 1`, disconnected; `χ = 1 − 1 + 1 = 1`, an edge in three triangles | nonempty boundary, connectedness and manifold each needed | N01 |
| §1.7.1a Checks against the restated statement | Möbius band; annulus; cone on an `n`-gon, `n = 3` | `χ = 0`, `r = 1`; `χ = 0`, `r = 2`; `4 − 6 + 3 = 1` | true; still consistent with the statement | none |

The rows for the other statements stand as in the previous review, of `2303059`.

- Changed passage: lines 881–887 of the README, read in full against §1.7 (classification), §1.7.1 item 2 (lines 783–799), §11.2.1 and §11.5; the *Needs:* line (§§1.7, 1.7.1, 11.2.1, 11.3) is unchanged and covers every section the new text uses. No other roadmap is cited by the changed section, so there is no table of supplier citations.
- Seeded sample: of its targets only §1.7.1 is touched by the change (item 2's formula, verified above by evaluation; it carries no source locator). The others lie outside the changed and affected text.
- Title and description against this head: the title names §1.7.1a; the description's bullet for GeometricTopology states the section as the head has it (nonempty boundary, `χ = 1`, "so that its boundary is one circle", §1.7 through §11.2.1 and §1.7.1, dunce hat of §11.5); it says the sections are added, which matches the change against the merge base (18 lines inserted, none deleted, one heading added, no Lean declaration changed, no supplier added to this folder). No sentence is contradicted by the head. The description's fingerprint sentence concerns AlgebraicTopology units only and belongs to that folder's review.
- Record: README at `8c9484b` against the head: 18 lines inserted, none deleted; no layer, section, item or tag removed or renumbered.
- Automatic checks, run again at this head: dependency check `depcheck: 78 roadmaps, 286 edges, 0 problem(s)` (no UPWARD or CYCLE line); section check `sections: 0 finding(s) against 8c9484b1fba1`; fingerprints: no unit of this folder changes; the only change outside the folder is `TauCetiRoadmap/AlgebraicTopology/README.md`, which is this pull request's own. `metadata.toml` has `core = true`.
- Elaboration: `lake env lean` of `TauCetiRoadmap/GeometricTopology/Suggested.lean` (unchanged by the pull request) exits 0 with 40 `sorry` warnings and nothing else.
- Overlap check: read GeometricTopologyPartII, TanglesLongKnotsAndSatellites, SuturedManifoldsAndTautFoliations, SurfacesInFourManifolds, DehnSurgeryIntersectionGraphs, GraphManifolds as in the previous review; a search of the tree for the id `1.7.1a` finds it in this README only; nothing shared. The other open pull requests that change this folder merge cleanly with this head, except one whose conflict lies in a BelyiMaps file this pull request does not touch.
- Filed text: none found.

Source independence: changed passages only; the restated sentence of §1.7.1a compared with 1 source (Hatcher, torus trick, §1), none shared; the change adds no source locator; the arrangement was not compared, since no layer is added, removed or reordered.

Research link: the roadmap's layers state research results its sources give: Property P (Kronheimer–Mrowka 2004), the Conway knot not slice (Piccirillo 2020), the triangulation conjecture (Manolescu 2016), virtual Haken (Agol 2013). §1.7.1a is the disc case of §1.7's surface classification, contrasted with Zeeman's dunce hat (§11.5). Rests on the README.

Scope: mainstream mathematics — §1.7.1a is the disc case of §1.7's surface classification (Hirsch, *Differential Topology*, Springer GTM 33, 1976, Chapter 9); the dunce hat is Zeeman's (Topology 2, 341–358); both venues checked on Crossref. Roadmap on main; one corollary section added, no new source, none by the author.

## Filed text

Filed text: none found.

## Not verifiable

- Hirsch, *Differential Topology*, Chapter 9, Theorems 3.5–3.11 (the classification of §1.7 on which §1.7.1a rests): recorded as uncertified, not opened.
- Zeeman, *On the dunce hat* (§11.5, cited in the remark): no copy in the roadmap's sources; the facts used were computed instead.
- The targets of the seeded sample other than §1.7.1 (2.1, 3.2, 4.2.6, 4.2.7, 4.2.9, 4.4.2, 4.4.7, 4.4.9, 4.7.4, 4.11, 4.11.2, 5.1, 5.4, 8.1) lie outside the changed and affected text and were not checked in this incremental re-review.

## Source issues

- none

## For the human reviewers

- none
