# Review of GeometricTopology (pull request #7658 at 57693e6)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 157 changed lines since `75ec326`. I checked the two added sections (§2.1a and §2.1b) statement by statement on computed instances, the pinned declarations their *Needs:* lines name, the Layer 2 Dependencies edit with its fingerprint record, the dependency and section checks, and the elaboration of `Suggested.lean`. The earlier review's finding and remarks on §2.1a are all repaired. Three findings remain: in §2.1b the flat-chart bullet puts no hypothesis on `X` and is false as written (R02), and the marked set of the link at a flat vertex is not determined, with the result true under one reading and false under another (R03); the pull request also commits four compiled Python cache files outside the roadmap folder (R01). There are four small corrections and one format note, none blocking. For the human reviewers: Rourke–Sanderson and Hudson could not be read.

## R01 (P2) — The pull request commits four compiled Python cache files under `.github/scripts/__pycache__/`

The commit that adds §2.1b also adds `.github/scripts/__pycache__/gen_goals.cpython-312.pyc`, `gen_umbrella.cpython-312.pyc`, `roadmap_ids.cpython-312.pyc` and `section_fingerprints.cpython-312.pyc`. `main` tracks no file in that directory (`git ls-tree origin/main .github/scripts/` shows none), and `git diff --stat origin/main...HEAD` lists the four as new binary files. They are build residue of running the repository's scripts, lie outside the roadmap folder, and would be stale at the next change to those scripts. The description does not mention them.

Remove them from the branch (`git rm -r --cached .github/scripts/__pycache__`) and leave the directory untracked.

## R02 (P2) — The bullet "Standard links give flat charts" of §2.1b concludes that `(X, A)` is PL locally flat without any hypothesis on `X`

The bullet (line 1222) assumes that the upper link of `z` is a PL sphere, that the lower link with the cells of `K` is a standard sphere pair, that `K` is upward closed below `z`, and that "`A` agrees on the open star with the cells of `K`". It then concludes "`(X, A)` is PL locally flat in dimensions `(d + r, d + s)` at every point of the dual cell of `z`". Nothing ties `X` to `|Δ P|`. Instance: the faces of an edge `e = ab` ordered by reverse inclusion, `z = e`, `K = P`, so `d = 1`, `r = s = 0`, and `A` is the open edge on the open star; take `X` to be the barycentre alone. Every hypothesis holds, but `X ∩ U` is a point for every open `U ∋ z` and has no chart onto `(−1, 1)`. The chart the bullet constructs is a chart of the open star, so the intended hypothesis is that `X` agrees with `|Δ P|` on the open star of `z`, as the next bullet says for `M`.

Add that clause to the bullet. The same hypothesis is then inherited by "Flatness along the dual cell" ("under the hypotheses of the flat charts") and is needed, together with the hypotheses on `K` and `A`, in the last sentence of "Desuspension" ("if the upper link of `z` is a PL `(d − 1)`-sphere and `(X, A)` is PL locally flat … at `z`, then … the lower link pair of `z` is a standard … pair"), which is called the converse but repeats none of them; say there "under the hypotheses of the flat charts on `X`, `K` and `A`".

## R03 (P2) — In "Links at flat vertices are standard" the marked set of the link is not determined, and the statement is false under the readings that take whole cone segments or the link's own points

The bullet (line 1228) marks the link of `z` in `M` "by the cone points it spans in `A`". `A` is an arbitrary subset here, and the phrase does not say which cone points must lie in `A`. Instance: the edge `e = ab` as above, `z = e`, `X = |Δ P|`, `M = P`, and `A` the set of points with weight more than `1/2` at `z`. With `U = A`, the linear chart of `U` onto `(−1, 1)` shows `(X, A)` PL locally flat in dimensions `(1, 1)` at `z`. The link is `{a, b}`. If a link point `y` is marked when `y ∈ A`, or when every point `(1 − t) z + t y` with `0 < t < 1` is in `A`, no point is marked and the pair is `({a, b}, ∅)`, the standard `(1, 0)` pair, not the `(1, 1)` pair claimed. If `y` is marked when `(1 − t) z + t y ∈ A` for all sufficiently small `t > 0`, both points are marked and the statement holds; that reading is also what the route proves, since the chart is conical only on a small star of `z` and the preimage of `ℝ^s × {0}` under the germ map is exactly that set.

Define the marked set as the link points `y` with `(1 − t) z + t y ∈ A` for all sufficiently small `t > 0`.

## C01 — §2.1b lists §2.1a on its *Needs:* line, though it is written to avoid §2.1a's invariance of links

The section opens by saying it proves the vertex form "without the invariance of links under subdivision", and no bullet's route uses a result of §2.1a: the final paragraph and the third Check only compare with it. As listed (line 1275), the section is scheduled behind §2.1a, whose content is that invariance. Would it be right to drop §2.1a from the line and keep the comparison as prose, or to say on which statement of §2.1a a bullet rests?

## C02 — The flattening map in "Links in standard sphere pairs" is called "a linear shear", but no linear map flattens the cone

Near a boundary point `q` with `|I| ≥ 2` the cone `max_{i ∈ I} qᵢ wᵢ = 0` is not a hyperplane, so a linear map cannot carry it onto one. The map that works is piecewise linear: with `e = Σ_{i ∈ I} qᵢ eᵢ`, `m(w) = max_{i ∈ I} qᵢ wᵢ` and `ℓ(w) = (1/|I|) Σ_{i ∈ I} qᵢ wᵢ`, the shear `w ↦ w + (m(w) − ℓ(w)) e` is a bijection (`m − ℓ` is constant along the lines in direction `e`), is PL with PL inverse, takes `{m = 0}` onto the hyperplane `{ℓ = 0}`, and preserves `ℝ^s × {0}` because `I ⊆ {1, …, s}` at a marked point. The hyperplane `{ℓ = 0}` is a coordinate hyperplane only after a further linear change of coordinates. Write "a piecewise linear shear along `Σ_{i ∈ I} qᵢ eᵢ`, followed by a linear isomorphism" (line 1239).

## C03 — "PL `(d − 1)`-sphere" is used in §2.1b without a definition

The section defines its own chart notion and "standard `(r, s)` sphere pair", then uses "PL `(r − 1)`-sphere" and "PL `(d − 1)`-sphere" in five bullets. A reader cannot tell whether a PL chart onto `∂[−1, 1]^d` in the sense just defined is meant, or the relation `PLHomeomorphic` with `∂Δ^d`. One clause after the definition of sphere pairs would do: a PL `(r − 1)`-sphere is a set with a PL chart onto `∂[−1, 1]^r`, the case `s = r` of a standard pair.

## C04 — Untouched text: `README.md`, Layer 4's Dependencies (line 6493), cites "TypeAHeckeAlgebras H1, H2" with no sign

The second id carries no sign of its own after a bare opener, so the tools that read supplier edges may drop it. TypeAHeckeAlgebras now numbers these as its Layers 1 and 2; "TypeAHeckeAlgebras Layers 1 and 2" would be read correctly. This is for a separate pull request.

## N01 — Hudson's *Piecewise Linear Topology* is cited in §2.1b but has no entry under References

The inline citation (line 1272) gives the publisher and year; the References list has only Hudson's two concordance papers. An entry there would let the citation be found.

## Deferred findings

- D01 — resolved: this head adds the sentence to Layer 2's Dependencies, with an editorial record under `goals/fingerprint-changes/`.

## Verified sound

Findings of the previous review (at `b101a9c`):

- R01 — repaired: §2.1a now defines "neatly PL locally flat" with the half-space pair `(ℝ^(m−1) × [0, ∞), ℝ^(n−1) × {0} × [0, ∞))`, takes `x` to `0`, and names the ball pair `(c ∗ ∂Δ^(m−1), c ∗ ∂τ)`; the neat edge and the boundary edge are a Check.
- C01 — repaired: "the link pair at `x` is `(Lk_K′ v, Lk_L′ v)` for a subdivision `(K′, L′)`".
- C02 — repaired: "PL local flatness at every point is the local unknottedness of the PL bullets of §2.1".
- C03 — repaired at this head: Layer 2's Dependencies read "Layers 11.1 and 11.1a for the link pairs of §2.1a and Layer 11.1b for the order complexes of §2.1b", with an `editorial` record.
- N01 — repaired: the *Needs:* line of §2.1a names `PLHomeomorphic`, the stellar link theorem and `StellarEquivalent.plHomeomorphic`.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §2.1a neat criterion | `(m, n) = (2, 1)`: ray in half-plane; `(1, 1)`: `[0, ∞)` in itself | link of `0`: arc with interior point `= c ∗ (2 points, ∅)`; point `= c ∗ (∅, ∅)` | sound | none |
| §2.1a Check, neat edge and boundary edge | triangle `pqr` split at `x`; triangle `abc` at `a` | `(arc pqr, q)` interior point; `([b, c], {b})` endpoint; removing the point disconnects only the first | true | none |
| §2.1b open star and dual cell | `P = {e < a, e < b}`, `z = e` and `z = a` | star of `e`: open edge `=` open cone on `∅ ∗ {a, b}`; star of `a`: half edge, dual cell `{a}` | sound | none |
| Charts from cones | `r = 0`; `r = 1`, `S` two points, `Λ = ±1`; dual-cell corollary with `d = 0` | `ℝ⁰ ∖ 0 = ∅`, `S = ∅`; `({±1}, ·)` bijects with `ℝ ∖ 0`; cone `{z}`, image all of `ℝ⁰` | sound | none |
| Pseudo-radial projection | simplex with `Λ`, norm, distance affine | distance on the image `= Σ λᵢ cᵢ dist(Λ vᵢ)`, zero iff the point is in the marked face | sound | none |
| Standard links give flat charts | edge `e`, `K = P`, `X =` barycentre; `X = \|Δ P\|` | `X ∩ U` a point, no chart onto `(−1, 1)`; with `X = \|Δ P\|`: `‖v‖ + ‖u‖ = t < 1`, dims `(1, 1)` | false as written | R02 |
| Links at flat vertices | edge `e`, `A = {weight at z > 1/2}` | whole-segment mark `∅`: `(1, 0)` pair; small-`t` mark `{a, b}`: `(1, 1)` pair; flat in `(1, 1)` | ambiguous | R03 |
| Links in standard sphere pairs | `r = 2`, `q = (1, 1)`, `I = {1, 2}`; `s = 0` | cone `max(w₁, w₂) = 0` is an L-shape; shear by `(m − ℓ) e` gives line `w₁ + w₂ = 0`; marked set `∂[−1, 1]⁰ = ∅` | sound; wording | C02 |
| Desuspension | `Lo = ∅`; `d = 1`, `Up` two points, join the suspension | `(r, s) = (d, d)` gives `(∅, ∅)`, the `(0, 0)` pair; link of a maximal point of `Up` is `(Lo, K ∩ Lo)`, dims `(r − 1, s − 1)` | sound | R02 for the last sentence |
| Flatness along the dual cell | recentring the convex set `‖v‖ + Σ u ≤ 1`, `u ≥ 0` from `(v₀, 0)` to `(0, 0)` | cone point moves inside the face `u = 0`; `u = λ b_u` before and after | sound | none |
| Simplex form of the criterion | `σ` a vertex; `σ` maximal in `L` with `dim σ = n`; `n = 0` | `(S^(m−1), S^(n−1))`; `(Lk_K σ, ∅)` standard `(m − n, 0)`; `(S^(m−1), ∅)` | sound, agrees with §2.1a | none |
| Checks of §2.1b | edge barycentre; cone on a square; triangle vertex; trefoil cone | `d = 1`, lower link `∅`, flat `(1, 1)`; `∂[−1, 1]² ∩ (ℝ × 0) = {(±1, 0)}`; arc is no sphere; `π₁` non-abelian against `ℤ` | true | none |
| §2.3 the annulus theorem (sampled) | text at the merge base against the head | identical; only Layer 2's Dependencies paragraph changed | unchanged | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.1a | §§1.6, 2.1, 11.1, 11.1a (own) | yes | yes | no other roadmap cited |
| §2.1b | §§1.6, 11.1b (own) | yes | yes: PL maps; dual cells, upper sets, barycentric subdivision by reverse inclusion | no other roadmap cited |
| §2.1b | §2.1a (own) | yes | used for comparison only | C01 |

- Record: the README at `75ec326` against the head: 11 layers each, none removed or retitled; 0 headings removed, 2 added; no Lean declaration changed.
- Fingerprints: four units (Layer 2, §§2.1, 2.2, 2.3) change through the Dependencies paragraph alone; the text of each is otherwise identical at the base and the head, so `editorial` is right for all four.
- Library declarations opened at the pin: `TauCeti.IsPLOn`, `TauCeti.IsPLWithinAt` (`Topology/PL/Map.lean`), `TauCeti.IsPLOn.coneMap` (`Topology/PL/Cone.lean`, compact base), `TauCeti.isPiecewiseAffineOn_inverse_of_finite_simplex_cover` (`Topology/PL/Inverse.lean`), `AbstractSimplicialComplex.orderComplex` (`SimplicialComplex/OrderComplex.lean`), `PreAbstractSimplicialComplex.PLHomeomorphic` (`Realization/PL.lean`), the stellar link theorem (`Subdivision/Stellar/Link.lean`), `StellarEquivalent.plHomeomorphic` (`Subdivision/Stellar/PL.lean`). No pinned declaration states PL local flatness or sphere pairs.
- Sources: 4 locators in the changed text (Rourke–Sanderson 2.19, 2.21, Chapters 1, 2, 4; Hudson); chapter titles 1, 2 and 4 confirmed against the Crossref chapter records of DOI 10.1007/978-3-642-81735-9; the texts were not read.
- Automatic checks: `depcheck: 80 roadmaps, 302 edges, 0 problem(s)`; `sections: 0 finding(s) against 75ec32675d5a`; the check of citation signs reports one line, in untouched text (C04). The one failing check, files changed outside the folder, is real (R01).
- Elaboration: `lake env lean` on `TauCetiRoadmap/GeometricTopology/Suggested.lean`: 40 `sorry` warnings, no error; the file is unchanged by the pull request.
- Downstream use: the simplex form of the criterion, 6 clauses: finite complex and subcomplex → §11.1; faces by reverse inclusion, `|Δ P|` the barycentric subdivision, dual cell the open simplex → §11.1b; PL chart → `TauCeti.IsPLOn`; link of a simplex → `PreAbstractSimplicialComplex.link`; standard sphere pair → §2.1b's definition; hypothesis on `X` → none stated (R02).
- Overlap check: read GeometricTopologyPartII, TanglesLongKnotsAndSatellites, SuturedManifoldsAndTautFoliations, SurfacesInFourManifolds, DehnSurgeryIntersectionGraphs, GraphManifolds; searched main and every open head for PL local flatness, sphere pairs, upper and lower links and pseudo-radial projection: nothing shared. The open revisions of this folder merge cleanly with this one.
- Filed text: none found.

## Filed text

Filed text: none found.

Source independence: changed passages only. 6 passages (the definitions and five bullets of §2.1b, the neat definition of §2.1a) could not be set beside a source text: Rourke–Sanderson and Hudson have no legal copy. The wording is the roadmap's own notation for order complexes, which neither book uses. Largest share in the changed text: `rourke-sanderson1972`, 3 of 4 locators. Arrangement not compared: no layer added, removed or reordered.

Research link: §§2.1a and 2.1b give the link-pair criterion for PL local flatness (Rourke–Sanderson 1972; Hudson 1969) behind Layer 2.1's PL statements, in the order-complex form that §11.1b's comparisons use for truss bundles (Wei, transfer thesis; Dorn–Douglas, per the pull request's description). Rests on the README and the description.

Scope: mainstream mathematics — the added sections state standard PL topology (links at locally flat points are standard sphere pairs), in Rourke–Sanderson, *Introduction to Piecewise-Linear Topology* (Springer Berlin Heidelberg, 1972; Crossref record of DOI 10.1007/978-3-642-81735-9 read) and Hudson, *Piecewise Linear Topology* (W. A. Benjamin, 1969; not verified). Neither is the pull request author's.

## Not verifiable

- Rourke–Sanderson, Chapter 2, Lemma 2.19 and Corollary 2.21 (§2.1a), and the definition of PL maps by the star property in Chapter 1 (§2.1b): no legal copy; the manifest records the book as uncertified. Only the chapter titles were confirmed, from Crossref.
- Hudson, *Piecewise Linear Topology* (W. A. Benjamin, 1969), cited as a book in §2.1b: no legal copy found; not in the manifest.

## Source issues

- none

## For the human reviewers

- Not tested: Rourke–Sanderson (`rourke-sanderson1972`), the source with the largest share of the changed text's locators, and Hudson's book could not be read; wording and the locators 2.19 and 2.21 were not compared with them.
