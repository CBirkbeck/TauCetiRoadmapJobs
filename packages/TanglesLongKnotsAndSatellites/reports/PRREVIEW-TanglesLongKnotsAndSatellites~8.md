# Review of TanglesLongKnotsAndSatellites (pull request #3779 at 5cda997)

**Verdict:** accepted

**Summary.** Accepted: this folder is ready for a human's final approval. The change since the previous review routes the cylinder through a rounded cylinder `C°` (TangentialBordism §2.1) before KnottedSurfaceMovies §1.1 is applied, which answers the previous round's question about corners, and lists §3.1 in the needs of 1.3; the corner comparison is correct and the new supplier is on main and earlier in the merge order. There is no finding. Three small corrections do not block: the radial projection named for `C° ≅ B³` is not smooth at the centre, the property of the rounding that the comparison rests on is not in the supplier contract, and the description does not name the new supplier. Two facts about sources are left to the human reviewers.

## C01 — Radial projection of the rounded solid cylinder onto `B³` is a homeomorphism, not a diffeomorphism

In the ball-tangles bullet of 1.1 (line 197) the diffeomorphism `φ : C° ≅ B³` is justified by "a compact convex body with smooth boundary, which radial projection from its centre carries onto `B³`". An implementer who takes radial projection as `φ` is stuck: the map is `x ↦ x · ρ(x)/|x|` with `ρ` the gauge of the body, positively homogeneous of degree 1, hence differentiable at the centre only if linear, that is only if `ρ(x)/|x|` is constant. For the cylinder of radius 1 and height 1 about its centre, `ρ(x)/|x| = 2` along the axis and `1` in a radial direction of the disc, so it is not. The existence of `φ` is true and nothing stated changes; the route needs one more clause, for example "radial rescaling near the boundary, damped to the identity near the centre" (the standard argument that a compact star-shaped body with smooth boundary transverse to the rays is diffeomorphic to the ball).

## C02 — The corner comparison uses that the rounded structure equals the product structure off `Γ`, which the supplier contract does not record

In 1.1 (lines 163–165) the identity `C ∖ Γ ≅ C° ∖ Γ` is derived from the remark that TangentialBordism §2.1 "changes only the angular coordinate, so nothing changes off `r = 0`". TangentialBordism §2.1 states the construction (rounding in polar coordinates of a product collar) and, as a property, only that the rounding is fixed off the corner collar and independent of choices up to a diffeomorphism fixed away from that collar. The stronger property is true of the polar-coordinate chart `(r, θ) ↦ (r, 2θ)`, a diffeomorphism off `r = 0`, and it is what the comparison needs: a tangle may pass through the interior part of the collar of `Γ`, where "fixed off the collar" says nothing. The paragraph "From TangentialBordism" (line 1021) repeats the weaker property. Stating there what is assumed, "the rounded smooth structure agrees with the product structure on the complement of the corner", would make the contract carry the comparison; alternatively say in 1.1 that this is proved here from the polar-coordinate construction.

## C03 — The description does not name the new supplier

The description's list of main suppliers (GeometricTopology, GraphsOfSpaces, KnottedSurfaceMovies, DiagrammaticCoherence) and its sentence "The construction specializes existing relative smooth tangles" predate this head, which adds TangentialBordism §2.1 as a supplier and applies KnottedSurfaceMovies to the rounded cylinder rather than to `D² × [0, 1]` itself. A clause would do: "…the KnottedSurfaceMovies roadmap (tangles in a 3-manifold rel boundary points, applied to the corner-rounded cylinder of TangentialBordism §2.1 and to the ball)".

## Previous findings

- The previous review, of `6e9025b`, had no finding (no R01).
- N01 (1.3 refers forward to 3.1) — repaired: "*Needs:* §§1.2, 3.1 (the loops `βᵢ, τᵢ`); GraphsOfSpaces 6.2 …" at line 291; 3.1 needs only §1.2, so no cycle.
- Question (KnottedSurfaceMovies §1.1 and corners) — answered: Conventions and 1.1 now apply it to the rounded cylinder `C°` through a corner comparison stated as a target; see C01 and C02 for the two loose ends of the repair.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 corner comparison: identity is a diffeomorphism `C ∖ Γ ≅ C° ∖ Γ` | quadrant `[0,∞)²`, chart `(r, θ) ↦ (r, 2θ)` onto the half-plane | Jacobian of `θ ↦ 2θ` at fixed `r > 0` is 2, inverse `θ ↦ θ/2` smooth; at `r = 0` the corner point has no unchanged boundary chart (supplier's Check agrees) | true off `Γ`, fails at `Γ` as stated | C02 (contract wording) |
| 1.1: diffeomorphisms fixed near `∂C` and near `∂C°` coincide; tangles and relative isotopies coincide | a map equal to the identity on a neighbourhood `U` of `∂C ⊃ Γ`; a tangle through the interior of the collar of `Γ` | on `U`: identity, smooth for both; off `Γ`: structures equal; tangle meets `∂C` in open faces only, distance to `Γ` positive; KnottedSurfaceMovies Convention 2 fixes a collar germ, as the vertical collars here | true both directions; needs equality off `Γ`, not only off the collar | none |
| 1.1 ball tangles: `φ : C° ≅ B³`, bijection of relative isotopy classes | radial projection of cylinder radius 1, height 1 from its centre | `ρ(x)/|x| = 2` on the axis, `1` radially: degree-1 homogeneous non-linear map, not differentiable at the centre; existence of `φ` true by damping near the centre; conjugation by any `φ` matching marked points and collars gives the bijection | statement true, route's parenthesis incomplete; earlier claim of independence of the smoothing is no longer made | C01 |
| 1.3 *Needs:* `§§1.2, 3.1` | needs graph 1.3 → 3.1 → 1.2 → 1.1 | 3.1's needs: §1.2 and GeometricTopology 4.2.8 only; 1.1 and 1.2 do not need 1.3 | acyclic | none |
| Supplier TangentialBordism §2.1 | main and merge order | on main, heading "2.1 Relative differential topology", bullet "Corner rounding" for products of manifolds with boundary; position 25 against 480 | exists, earlier, states the construction | none |

The rows for all untouched statements stand as in the previous review, of `6e9025b`.

- Change since `6e9025b`: 81 lines of `README.md` (Summary, Conventions, 1.1, needs of 1.3, Scope and ownership, supplier contracts); `Suggested.lean` and `metadata.toml` unchanged; no file changed outside the folder.
- Cross-roadmap citations resolved on main: KnottedSurfaceMovies Conventions 1–2 (compact oriented 3-manifold with boundary and fixed collar; tangles with collar germ, isotopy rel boundary) and §1.1 (equivalence, paths, diffeomorphisms act); TangentialBordism §2.1 (corner rounding); SurfaceGroupCharacterVarieties §§0.1, 0.4, 0.7. KnottedSurfaceMovies' own Convention 5 rounds `F × I` by the same supplier section, so the two roadmaps agree on the device.
- Seeded sample: of its targets only 1.1 lies in the changed passages; its changed text cites suppliers, read as above, and no literature locator.
- Dependency check: `depcheck: 51 roadmaps, 175 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with five `sorry` warnings and nothing else.
- The head merges with main without conflict.
- Pull request text read against this head: C03; the generated blocks are outside this step.
- Overlap check: read GeometricTopologyPartII, GraphManifolds, GeometricTopology (main) as in the previous review; the change moves no ownership: corner rounding is TangentialBordism §2.1's, tangles rel boundary KnottedSurfaceMovies §1.1's, the comparison of `C`, `C°` and `B³` tangles is owned here (KnottedSurfaceMovies §4.5 uses a corner smoothing `D² × I ≅ B³` for side-wall endpoints and cobordism categories, a different statement).

Source independence: changed passages only; 3 changed passages (Conventions, 1.1 corner comparison, ball tangles) compared with the two supplier texts they cite (KnottedSurfaceMovies Conventions and §1.1, TangentialBordism §2.1), none shared; no literature source is cited in them; largest share MPvL, as in the previous reviews (17 of 35 citations); arrangement not compared again, the diff adds, removes and reorders no layer. Schubert, Schultens, Burde–Zieschang, Rolfsen, Lickorish could not be read.

Research link: Layer 6 supplies the `J(k, l)` groups, Riley's normal form and the Riley polynomial that Macasieb–Petersen–van Luijk (2011) use for character varieties of two-bridge knots; Layer 5 states Schubert's genus formula (1953) and Seifert's satellite Alexander formula (1950). Rests on the README (§6.4, Downstream consumers) and MPvL §§2–3.

Scope: mainstream mathematics — knot theory: Schubert, Acta Math. 90 (1953); Seifert, Quart. J. Math. 1 (1950); Riley, Quart. J. Math. 35 (1984); Macasieb–Petersen–van Luijk, Proc. Lond. Math. Soc. 103 (2011); Budney, Topology 46 (2007); venues verified from publisher DOI metadata. No cited author is the pull request's author.

## Not verifiable

- Schubert 1953 and Schultens 2021, Theorem 2 (5.3): no legal copy found; unchanged by this head.
- Rolfsen §3.D and Hoste–Shanahan, Proposition 1 (6.2): not readable; unchanged by this head.
- Burde–Zieschang, Lickorish, Seifert 1950, Riley 1984, Habegger–Lin 1990: as in the previous reviews; no changed passage rests on them.
- The content repository's section check is not available in this checkout, so I did not run it myself.

Automatic checks set aside as false positives: three lines of the section check say that the *Needs:* citation of SurfaceGroupCharacterVarieties §§0.1, 0.4, 0.7 in 6.4 resolves to nothing. The check read the branch's own copy of that roadmap, which predates its Layer 0; on main it has "0.1 Cayley–Hamilton and the basic trace identities", "0.4 Powers and Chebyshev polynomials" and "0.7 Double-twist identities". The citations hold, and the lines disappear once the branch contains main.

## Source issues

- **Error** in MPvL at Remark 2.3, printed page 9 (arXiv version): the source says the representations for `(λ₀, r₀)` and `(λ₀⁻¹, r₀)` are conjugate in general only in a group larger than `SL₂(ℂ)`, and not in `SL₂(ℂ)` for `r₀ = 0`; it should be that for `r₀ ≠ 2` they are conjugate in `SL₂(ℂ)`, and for `r₀ = 2`, `λ₀² ≠ 1` not conjugate even in `GL₂(ℂ)`; affects a stated result.

## For the human reviewers

- README 6.1 restates inline, with its locator, the four continued-fraction words of the 4-plat list in MPvL §2.3. I treated them as formulas, not as reused material.
- README 5.4 and References cite McConkey–Seaton, arXiv 2509.22939 (September 2025, a preprint), only as a readable restatement of Lickorish, Theorem 6.15; the primary locators (Seifert 1950, Lickorish) could not be read.
