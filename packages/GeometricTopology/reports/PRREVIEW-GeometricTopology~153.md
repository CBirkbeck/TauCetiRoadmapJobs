# Review of GeometricTopology (pull request #7657 at eddb6d7)
**Verdict:** accepted

**Summary.** An incremental re-review of the 45 lines changed since `2791f2e`: accepted. Both findings of the previous review are repaired: the route of the marked collar now replaces the damped part of the pinned push by a simplicial map on prisms, which I recomputed and found PL and fibre-preserving, and `## Scope and ownership` and `## Downstream consumers` now say where Layer 1.6a stops and SurgeryTheory §1.2 begins. There are two small corrections (one new, on the unclassified fingerprint change; one carried, in untouched text) and one format note, none blocking. The questions left for the humans are those of the previous review.

## C01 — The fingerprint of `### From Tau Ceti (commit f98bd9c3)` changes and no record file classifies it

The three Tau Ceti names added to the supplier contracts (`TauCeti.IsCollar.glueHomeomorph`, `TauCeti.hasGroupoid_PLGroupoid_boundary`, `TauCeti.isPLMap_subtypeVal_boundary`) change the fingerprint of the unit `GeometricTopology.commitf98bd9c3`. The description says so and calls the change editorial, which is right: the unit gains names of pinned declarations and nothing more has to be proved. But the repository asks for the classification in the same pull request, in a new file under `goals/fingerprint-changes/`, and there is none, so the unit reads as unclassified. Add the record with the kind `editorial` (`python3 .github/scripts/check_fingerprint_changes.py --base main` prints the entry and a file name; `tauceti-roadmap fingerprints --pr 7657 --kinds FILE` writes it), and drop the description's clause "the pull request has no fingerprint-change record file classifying it".

## C02 — Untouched text: `README.md`, Dependencies of Layer 4 (line 6417), still cites "TypeAHeckeAlgebras H1, H2"

Carried from the previous review, unchanged at this head. TypeAHeckeAlgebras on `main` has no unit `H1` or `H2`; its layers are `Layer 1` to `Layer 4`, and the list has no sign, so the second id can be read as this roadmap's own. For a separate pull request: "TypeAHeckeAlgebras Layers 1 and 2", if those are the layers meant.

## N01 — "which cites none of its sections" stands in the sentence that cites SurgeryTheory §1.2

In the Layer 1.6a bullet of `## Scope and ownership` (line 10828). "which needs none of its sections" would say what is meant.

## Previous findings

- R01 — repaired: "The pinned theorem supplies the scheme and not the maps … on each prism `σ × [0, 1/2]` … the push is the simplicial map with `(v, 0) ↦ (v, aᵢ(v))` and `(v, 1/2) ↦ (v, 1/2)`" (lines 743–758); recomputed below.
- R02 — repaired: "Regular neighbourhoods, the uniqueness of PL collars and their existence on PL manifolds other than these realizations are stated by SurgeryTheory §1.2" (scope, line 10826); SurgeryTheory listed under `## Downstream consumers` (line 10796).
- C01 — repaired: "restricts on the open subsets `M₁ ∖ B₁` and `M₂ ∖ B₂` to the given atlases" (line 763).
- C02 — not repaired: "TypeAHeckeAlgebras H1, H2" (line 6417, untouched text); C02 above.
- N01 — repaired: "The signed cylinder of a seam, `TauCeti.IsCollar.glueHomeomorph` … is in `Boundary/Collar/Pushout.lean`" under `### From Tau Ceti`; the two PL boundary declarations are named there too.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.6a route: the pinned push is not PL | pin `push a s = max (min (s + a) (a + (1 − 2a) s)) s`; `a(x) = x/4` | on `0 ≤ s ≤ 1/2`: `x/4 + s − xs/2`, mixed derivative `−1/2`; identity for `s ≥ 1/2`; `s + a` for `s ≤ 0` | README's sentence true | none |
| §1.6a route: simplicial push on a prism | `σ = [0, 1]`, `a(0) = 0`, `a(1) = 1/4` | lower triangle `(x, s) ↦ (x, x/4 + s/2)`, upper triangle identity; both give `x/2` on `s = x/2`; image `{x/4 ≤ s ≤ 1/2}` | PL homeomorphism over `σ` | none |
| §1.6a route: general prism | simplex `[v₀…vᵢ, wᵢ…wₙ]`, fibre over `x = Σ tⱼ vⱼ` | `s′ = Σ_(j<i) tⱼ aⱼ + (tᵢ − βᵢ) aᵢ + (Σ_(j>i) tⱼ + βᵢ)/2`; slope in `βᵢ` is `1/2 − aᵢ > 0`; ends `a(x)`, `1/2` | fibrewise increasing bijection; needs `aᵢ < 1/2`, has `aᵢ ≤ 1/4` | none |
| §1.6a route: join at depths `0` and `1/2` | `s = 0`, `s = 1/2` | translation gives `a(x)`, simplicial map gives `a(x)`; both give `1/2` at the top | continuous, PL | none |
| §1.6a route: `\|L\|` invariant | marked local collar `h⁻¹ (Hᵏ) = ∂Hᵏ × [0, ∞)` | a map `(x, s) ↦ (x, s′)` sends `∂Hᵏ × ℝ` into itself | true | none |
| §1.6a seam data | two intervals, glued to `[0, 2]` | on `[0, 1)` and `(1, 2]` the charts are the given ones; at `1` the image `(1 − δ, 1]` is excluded by the new wording | true | none |
| Downstream consumers, SurgeryTheory | sections of GeometricTopology cited by SurgeryTheory on `main` | §§1.3, 1.5, 1.6, 2.1, 3.3, 3.4, 11.3 and no other | list exact | none |

The rows for untouched statements stand as in the previous review, of `2791f2e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.6a | §1.6 | yes | yes: PL manifolds, PL maps, the gluing target | own section |
| 1.6a | §11.1 | yes | yes: realization, subdivision | own section |
| 1.6a | §11.1a | yes | yes: derived subdivisions | own section |
| 1.6a | §11.3 | yes | yes: star charts, boundary subcomplex | own section |
| Scope, Layer 1.6a | SurgeryTheory §1.2 | yes, on `main` | yes: regular neighbourhoods, existence and uniqueness of PL collars | a scope sentence, no *Needs:* edge |

- Source locators checked against the text: 1 of 1 added (Hatcher, *Algebraic Topology*, proof of Theorem 2.10, printed p. 112: `hatcher-at` line 4871–4889, the simplices `[v₀, …, vᵢ, wᵢ, …, wₙ]`). None of the fifteen seeded-sample targets lies in the changed passages.
- Library declarations opened at the pin: `push`, `push_of_nonpos`, `push_of_mem_Icc`, `push_of_half_le`, `pushHomeomorph` (`Geometry/Manifold/Boundary/Collar/Brown.lean`, depth `φᵢ / 4`); `TauCeti.IsCollar.glueHomeomorph : S × Ioo (-1) 1 ≃ₜ opensGlue sq hc hd` (`Boundary/Collar/Pushout.lean`); `TauCeti.isPLMap_subtypeVal_boundary` and `TauCeti.hasGroupoid_PLGroupoid_boundary` over `𝓡∂ (n + 1)` (`Geometry/Manifold/PLGroupoid/Boundary.lean`).
- Automatic checks: every worker check passed. Dependency check: "depcheck: 98 roadmaps, 424 edges, 0 problem(s)". Section check: "sections: 0 finding(s) against 8c9484b1fba1".
- Elaboration: `lake env lean` on `Suggested.lean` (unchanged by the pull request) gives 40 `sorry` warnings and nothing else.
- No file changed outside the folder; `metadata.toml` has `core = true`; no layer removed, retitled or added; one unit's fingerprint changes, unclassified (C01).
- Pull request text: title and description agree with this head (the simplicial push, the restriction to `M₁ ∖ B₁` and `M₂ ∖ B₂`, the scope bullet, the consumer list, the added names, the Hatcher reference); the one clause to change is in C01.
- Filed text: none found.
- Overlap check: read GeometricTopologyPartII, TanglesLongKnotsAndSatellites, DehnSurgeryIntersectionGraphs, GraphManifolds, SurfacesInFourManifolds, SurgeryTheory (as in the previous review; the diff adds no object); shared: PL collars of the boundary, now divided in the text: Layer 1.6a owns the finite combinatorial case and its marked form, SurgeryTheory §1.2 the rest. Two of the other open pull requests changing this roadmap have heads that conflict with this one (one in this README, one in another folder); the description's shared-folders paragraph gives the rule for the order.

Source independence: changed passages only; 3 passages (the simplicial push, the scope bullet, the consumer entry) compared with 1 source, Hatcher, *Algebraic Topology*, at its locator: none shared (the route is the README's own; Hatcher is cited for the prism subdivision only). No layer added, removed or reordered, so contents were not compared. Rourke–Sanderson remains unread (uncertified).

Research link: PL collars of boundaries and gluing along collared boundaries are basic tools of PL topology (Rourke–Sanderson 1972, Chapters 2–3), used by this roadmap's PL and triangulation comparisons (§§1.6, 11.3) and by SurgeryTheory §1.2. This rests on the two READMEs.

Scope: mainstream mathematics — the collar theorem, its pair form and the gluing of PL manifolds are textbook PL topology: Rourke–Sanderson, *Introduction to Piecewise-Linear Topology*, Springer Berlin Heidelberg 1972 (book, DOI 10.1007/978-3-642-81735-9, venue verified through Crossref). The change adds no new source.

## Not verifiable

- Rourke–Sanderson, Chapter 2, Corollary 2.26, and Chapter 3, Corollary 3.17 (line 729, unchanged): the book is paywalled at Springer and recorded as uncertified; it is not in the sources cache.

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- SurgeryTheory §1.2 on `main` lists existence of PL collars with *Needs:* §1.1 and GeometricTopology §11.3 only. Once §1.6a merges, whether §1.2 should cite GeometricTopology §1.6a for the finite combinatorial case is a change to another folder, for a separate pull request.
- The description names an open project intention reserving smooth collar neighbourhoods and gluing APIs that subsume smooth boundary gluing. §1.6a is PL only and cites the pinned topological seam `TauCeti.IsCollar.glueHomeomorph`. Whether they overlap is for the humans.
- Rourke–Sanderson, the source of the collar statements of §1.6a, could not be read (paywalled, uncertified): neither its locators nor the wording were checked against it.
