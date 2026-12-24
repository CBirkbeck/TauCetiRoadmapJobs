# Review of GeometricTopology (pull request #7658 at 37647f7)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 50 lines changed since `57693e6`, all in §2.1b and the References. Both findings on the mathematics of §2.1b are repaired and the repairs hold on the instances that refuted the earlier text: the flat-chart bullet now requires `X` to agree with `|Δ P|` on the open star, and the marked set of the link at a flat vertex is now defined by the points `(1 − t) z + t y` for small `t`. The earlier finding on the compiled Python cache files is deferred and not counted. There is one small correction, on text the pull request did not write, and no format note. For the human reviewers: Rourke–Sanderson and Hudson could not be read.

## C01 — Untouched text: `TauCetiRoadmap/GeometricTopology/README.md`, Layer 4's Dependencies (line 6500), cites "TypeAHeckeAlgebras H1, H2" with no sign

The second id carries no sign of its own after a bare opener, so the tools that read supplier edges may drop it. TypeAHeckeAlgebras on main heads these as "Layer 1: The finite Hecke tower and its module theory" and "Layer 2: Algebraic Ocneanu trace and braid closure"; "TypeAHeckeAlgebras Layers 1 and 2" would be read correctly. This is for a separate pull request.

## Deferred findings

- D01 — stands

## Previous findings

- R01 — not repaired: deferred (D01)
- R02 — repaired: "and on the open star `X` agrees with `|Δ P|` and `A` with the cells of `K`"; Desuspension's last sentence now opens "under the hypotheses of the flat charts on `X`, `K` and `A`".
- R03 — repaired: "marked by its points `y` with `(1 − t) z + t y ∈ A` for all sufficiently small `t > 0`", and the route says the cone map "takes exactly the marked points into `ℝ^s × {0}`".
- C01 — repaired: "*Needs:* §§1.6 and 11.1b"; §2.1a remains only as a comparison in prose and in the third Check, which follows from the links at flat vertices alone.
- C02 — repaired: "the piecewise linear shear `w ↦ w + (m(w) − ℓ(w)) e_I` along `e_I`, with PL inverse `w ↦ w − (m(w) − ℓ(w)) e_I`", then a linear isomorphism.
- C03 — repaired: "a *PL `(r − 1)`-sphere* is a set with a PL chart onto `∂[−1, 1]^r`, the case `s = r` of a standard pair marked by all of itself".
- C04 — not repaired: text the pull request did not write; written again as C01 of this report.
- N01 — repaired: References now have "J. Hudson, *Piecewise Linear Topology*, University of Chicago lecture notes, W. A. Benjamin, New York–Amsterdam (1969)".

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| PL `(r − 1)`-sphere (new definition) | `r = 0`, `r = 1`, `s = r` | `∂[−1, 1]⁰ = ∅`; `{±1}`; `∂[−1, 1]^r ∩ ℝ^r` is all of it, so the marked set is the whole set | sound | none |
| Standard links give flat charts | edge `e = ab`, `z = e`, `K = P`: `X` the barycentre; `X = \|Δ P\|`. Triangle `T`, `z = T`, `K = {T}` | barycentre alone now excluded by the hypothesis; edge: `d = 1`, `(r, s) = (0, 0)`, flat `(1, 1)`; triangle: `d = 2`, flat `(2, 2)` | sound | none |
| Links at flat vertices | edge `e`, `A = {weight at z > 1/2}`; `A` the cells of `K`, `K` upward closed below `z` | weight `1 − t > 1/2` for small `t`: marks `{a, b}`, the `(1, 1)` pair as claimed; marks `=` join of `\|Δ (K ∩ Lo)\|` with `\|Δ Up\|`, for every `t` | sound | none |
| Links in standard sphere pairs | `r = 2`, `q = (1, 1)`, `I = {1, 2}`; `q` marked; `s = 0` | `m − ℓ` constant along `e_I` (both rise by `c`), so the inverse is as stated; `ℓ(S w) = m(w)`: L-shape to `w₁ + w₂ = 0`; `qᵢ = 0` for `i > s` gives `I ⊆ {1, …, s}`; marked set `∅` | sound | none |
| Desuspension, last sentence | edge, `z = e`: `d = 1`, flat `(1, 1)`; `z = a`: `d = 0`, star a half-open edge | `d = 1 ≤ s = 1`, lower pair `(∅, ∅)` the `(0, 0)` pair; at `a` no flat chart, and `({e}, {e})` is not two points: both sides fail | sound; inverse to the flat charts with `(r, s) ↦ (r − d, s − d)` | none |
| Third Check of §2.1b (cites §2.1a) | triangle `abc`, vertex `a` | link an arc; `∂[−1, 1]^r` is `∅`, two points, a circle for `r = 0, 1, 2`: no chart, so flat in no dimensions by §2.1b alone | true | none |

The rows for the untouched statements stand as in the previous review, of `57693e6`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.1b | §§1.6, 11.1b (own) | yes | yes | no other roadmap cited; §2.1a no longer on the line |

- Changed passages: 7 (the sphere definition, four bullets, the *Needs:* line, the References entry); each read against the head and the previous remark it answers.
- Automatic checks: `depcheck: 105 roadmaps, 481 edges, 0 problem(s)`; `sections: 0 finding(s) against 75ec32675d5a`. The one failing check, files changed outside the folder, is the deferred D01.
- Elaboration: `lake env lean` on `TauCetiRoadmap/GeometricTopology/Suggested.lean`: 40 `sorry` warnings, no error; the file is unchanged by the pull request.
- Fingerprints: the same four units (Layer 2, §§2.1, 2.2, 2.3), each read as `editorial` by the check; the change since `57693e6` touches none of them.
- Record: 11 layers at the merge base and at the head, none removed or retitled; headings 0 removed, 2 added; no Lean declaration changed.
- Pull request text: the title and description read against this head; no sentence is contradicted (the Dependencies paragraph still names Layers 11.1, 11.1a and 11.1b; four Checks; Hudson cited as a book).
- Overlap check: read GeometricTopologyPartII, TanglesLongKnotsAndSatellites, SuturedManifoldsAndTautFoliations, SurfacesInFourManifolds, DehnSurgeryIntersectionGraphs, GraphManifolds; nothing shared. No id cited is dropped by an open pull request; the open revisions of this folder merge cleanly with this one.
- Filed text: none found.

## Filed text

Filed text: none found.

Source independence: changed passages only. 7 passages compared with 0 source texts: Rourke–Sanderson and Hudson have no legal copy; the changed wording is the roadmap's own notation (the shear formula, the small-`t` marking), which no cited locator carries. Largest share in the changed text: `rourke-sanderson1972`, 2 of 3 locators. Arrangement not compared: no layer added, removed or reordered.

Research link: §§2.1a and 2.1b give the link-pair criterion for PL local flatness (Rourke–Sanderson 1972; Hudson 1969) behind Layer 2.1's PL statements, in the order-complex form that §11.1b's comparisons use for truss bundles (Wei, transfer thesis; Dorn–Douglas, per the pull request's description). Rests on the README and the description.

Scope: mainstream mathematics — the added sections state standard PL topology (links at locally flat points are standard sphere pairs), in Rourke–Sanderson, *Introduction to Piecewise-Linear Topology* (Springer Berlin Heidelberg, 1972; Crossref record of DOI 10.1007/978-3-642-81735-9 read) and Hudson, *Piecewise Linear Topology* (W. A. Benjamin, 1969; not verified). Neither is the pull request author's.

## Not verifiable

- Rourke–Sanderson, Chapter 1 (a PL map defined by its conical form on a star), Chapter 4, and the locators 2.19 and 2.21 of §2.1a: no legal copy; the manifest records the book as uncertified.
- Hudson, *Piecewise Linear Topology* (W. A. Benjamin, 1969), including the series and place of publication given in the new References entry: no legal copy found; not in the manifest.

## Source issues

- none

## For the human reviewers

- Not tested: Rourke–Sanderson (`rourke-sanderson1972`), the source with the largest share of the changed text's locators, and Hudson's book could not be read; wording and the locators 2.19 and 2.21 were not compared with them.
