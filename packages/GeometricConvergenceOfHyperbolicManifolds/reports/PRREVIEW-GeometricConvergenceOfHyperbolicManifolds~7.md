# Review of GeometricConvergenceOfHyperbolicManifolds (pull request #7235 at 5dcbe13)
**Verdict:** accepted

**Summary.** Accepted: this was an incremental re-review of the 18 lines changed since `6f26f31`, and both findings of the previous review are repaired without a new problem. The bijection of §5.3 item 3 is now onto the closed geodesics of the double that cross `∂A` twice perpendicularly, item 6 counts crossings and not points, and the Check of §5.4 has the count jumping up. There are no small corrections and no format notes. Several cited classical papers could not be read legally, which is recorded for the human reviewers, as before.

## Deferred findings

- D01 — stands

## Previous findings

- R01 — repaired: §5.3 item 3 reads “a bijection from orthogeodesics to the closed geodesics of `DA` that cross `∂A` exactly twice, both times perpendicularly”; item 6 reads “crosses `∂A` transversally an even number `2m ≥ 2` of times”.
- R02 — repaired: the first Check of §5.4 reads “the count of geodesics of length `≤ L` can jump up in the limit”.
- N01 — repaired: the route of §4.1 writes the lifted cores as `C̃` (“the covering `N̂ ∖ C̃ → N ∖ C`”); `Ĉ` is the sphere at infinity everywhere.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 5.3 item 3, onto | `γ = 4z`, `P` centre 2, radius 1/2; axis of `(rγ)²` | crosses twice at angle of cosine `0.395`, not perpendicular: excluded; length `7.2738` against `6.9138` | bijection holds | none |
| 5.3 item 3, perpendicular crossings | closed geodesic perpendicular to `∂A` at both crossings | arc in `A` is an orthogeodesic `α`; arc in `τA` has the same end data, so it is `τα` | onto | none |
| 5.3 item 3, two points | orthogeodesic with equal endpoints | arc would equal its own reverse, forcing a turning point | endpoints distinct | none |
| 5.3 item 6, crossings | the oblique geodesic above | crossings 2, points of `∂A` met 1, arcs 2 (one in `A`, one in `τA`) | “times” correct | none |
| 5.3 item 6, dichotomy | arc lift from `P` to `P'` | `P ≠ P'` (a geodesic crosses a plane once); closures disjoint: class, arc `3.637 ≥ 3.457`; closures meet: item 5 | exhaustive; item 5 needs finite volume, now stated | none |
| 5.3 item 6, geodesics in `∂A` | holonomy preserving a plane and both sides | orientation-preserving on the plane, rotation `0` | real | none |
| 5.4 Check, count at `L` | approximant lengths `L + 1/n` | counts `0` for every `n`; limit `1` | jumps up | none |
| 4.1 route notation | `Ĉ` at the 12 places it occurs | all the sphere at infinity; `C̃` occurs once | no clash | none |

The rows for the untouched statements stand as in the previous review, of `6f26f31`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1 | GeometricTopologyPartII §1.1 | open head | yes | developing maps and holonomy |
| 4.1 | GeometricTopology §1.1 | main | yes | collars |
| 4.1 | RiemannianGeometry R4 | main | yes | complete manifolds, coverings |
| 5.3 | GeometricTopology §§1.1, 1.3, 7.1, 7.3.1 | main | yes | collars, gluing, hyperbolic space, cusp lattices |
| 5.3 | RiemannianGeometry R4 | main | yes | completeness |
| 5.3 | GeometricallyFiniteKleinianGroups §1.4 | open head | yes | translation and complex length, closed geodesics |
| 5.4 | GeometricallyFiniteKleinianGroups §1.4 | open head | yes | complex length |
| 5.4 | GeometricTopology §7.2 | main | yes | Proposition 5.9.2, the Morse lemma in `ℍⁿ` |

- Changed passages: 4 (§4.1 route, §5.3 items 3 and 6, §5.4 first Check); each read at this head and recomputed above. No source locator is added or changed.
- Supplier citations of the changed sections: 8 rows, each heading opened on main or at the supplier's open head.
- Automatic checks: all passed at this head; none set aside. Rerun: dependency check, 86 roadmaps, 344 edges, 0 problems; section check, 0 findings.
- Elaboration: 19 `sorry` warnings; `Suggested.lean` is unchanged since `6f26f31`.
- The pull request changes no other folder; its title and description describe this head (the change touches nothing they state).
- Seeded sample: of the sampled sections, the change touches §§4.1, 5.3 and 5.4 only, in sentences that carry no locator.
- Filed text: none found.

Overlap check: read GeometricallyFiniteKleinianGroups, TamenessAndTheCoveringTheorem, SurfaceSubgroupsOfHyperbolicThreeManifolds, HyperbolizationOfHakenManifolds, GeometricTopologyPartII, KleinianGroups, BallQuotientsAndComplexHyperbolicLattices, GeometricTopology in the previous review; the change adds no object; nothing shared.

Source independence: changed passages only: 4 passages compared with 2 sources (Thurston; Calegari–Freedman–Walker), none sharing wording; Thurston has the largest share of the locators, more than half; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: the real length spectrum and doubles serve Calegari–Freedman–Walker's positivity theorem (2010, Definition 5.3 and Lemma 5.4, read); orbifold fillings and the thin part serve, by the README's consumer list, the roadmaps toward Agol's virtual Haken theorem.

Scope: mainstream mathematics — Kleinian groups and hyperbolic 3-manifolds: Calegari–Freedman–Walker (JAMS 23, 2010), Chuckrow (Ann. of Math. 88, 1968), Jørgensen (Amer. J. Math. 98, 1976), Benedetti–Petronio (Springer, 1992), Kapovich (Birkhäuser, 2001). Venues as checked in publisher records by the previous review; Kapovich's as cited.

## Filed text

Filed text: none found.

## Not verifiable

- Jørgensen (1976), Chuckrow (1968), Jørgensen–Klein (1982), Jørgensen–Marden (1990): no legal readable text found; unchanged by this head.
- Canary–Epstein–Green, Benedetti–Petronio Chapter E, Gromov (Bourbaki 546), Kapovich Chapter 8, Marden Chapter 4: paywalled or without a legal copy; locators not certified.
- Cooper–Hodgson–Kerckhoff Theorem 3.20 and Hodgson–Kerckhoff (1998): not readable.

## Source issues

- none

## For the human reviewers

- Eleven cited works (listed under what could not be verified) were not readable legally, so their locators and wording were not compared; the most-cited source, Thurston's notes, was read with its table of contents.
