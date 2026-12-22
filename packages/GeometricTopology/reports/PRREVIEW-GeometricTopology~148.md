# Review of GeometricTopology (pull request #7657 at 2791f2e)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 72 changed lines since `8c9484b`. The review covers the new §1.6a, the §1.6 and §11.3 text it rests on, the pinned declarations it names, the dependency, section and sign checks, and the elaboration of `Suggested.lean`; every remark of the previous review is repaired at this head. Changes are needed for two findings: the route of the marked collar uses the pinned pushes of Brown's theorem, which are not PL for a non-constant partition function, so the marked form is unsupported as written; and the collar of the boundary is already a target of SurgeryTheory §1.2 on `main`, which §1.6a does not mention. There are two small corrections (one in untouched text) and one format note, none blocking. The humans decide how SurgeryTheory §1.2 is to be tied to §1.6a.

## R01 (P2) — The pushes that prove the pinned Brown collaring theorem are not PL, so the route of the marked collar does not produce a PL collar

The marked form (a collar with `c⁻¹ (|L|) = ∂|L| × [0, 1]`) carries no locator; its only support is the route at lines 741–745: "assembled into one by the pushes along local collar lines that prove the pinned `TauCeti.IsLocallyCollared.isCollared`, with a PL partition of unity". An implementer who follows it gets a topological collar, not a PL one. In `TauCeti/Geometry/Manifold/Boundary/Collar/Brown.lean` the push is `push a s = max (min (s + a) (a + (1 − 2a) s)) s`, applied with `a = φᵢ(x)/4`; for `0 ≤ s ≤ 1/2` it is `(x, s) ↦ a(x) + (1 − 2 a(x)) s` (`push_of_mem_Icc`). With the PL function `a(x) = x/4` on `[0, 1]` this is `x/4 + (1 − x/2) s`, whose mixed second derivative is `−1/2`: it is affine on no open set, so it is not PL, however the partition of unity is chosen. Only the translation part, `s ≤ 0`, is PL.

The smallest change keeps the route and replaces the damped part of the push: triangulate the domain of each local collar so that `φᵢ` is affine on every simplex `σ`; between depths `0` and `1/2` the push is then the simplicial map from the prism `σ × [0, 1/2]` to the cell `{(x, s) : a(x) ≤ s ≤ 1/2}`, both triangulated on their vertices in a fixed vertex order, sending `(v, 0) ↦ (v, a(v))` and `(v, 1/2) ↦ (v, 1/2)`. It is PL, commutes with the projection to `σ`, and so still keeps `|L|` and its external collar invariant. Say this in the route, and say that the pinned theorem supplies the scheme of the proof and not the maps.

## R02 (P2) — The PL collar of the boundary is already a target of SurgeryTheory §1.2 on `main`, and §1.6a does not say how the two are related

Two people scheduling from the two READMEs would each prove the collar of the boundary by second derived neighbourhoods. SurgeryTheory §1.2 on `main` (`TauCetiRoadmap/SurgeryTheory/README.md`, lines 306–316) defines regular neighbourhoods as second derived neighbourhoods and lists as targets "the existence and uniqueness of PL collars on the boundary of a PL manifold (Rourke–Sanderson, Chapters 2 and 3)", with *Needs:* GeometricTopology §11.3. The first paragraph of §1.6a (lines 726–729) is the case of that target for the realization of a finite combinatorial manifold, with the same construction and the same source. The GeometricTopology README names SurgeryTheory nowhere. SurgeryTheory consumes GeometricTopology (§§1.3, 1.5, 1.6, 2.1, 3.3, 3.4, 11.3), so §1.6a cannot cite it without a cycle; the owner of the case that §1.6's gluing needs is then §1.6a, and the README has to say where its ownership stops.

Repair in this folder: in `## Scope and ownership`, beside the new Layer 1.6a bullet or among what is left to other roadmaps, say that SurgeryTheory §1.2 owns regular neighbourhoods, the uniqueness of PL collars and their existence for PL manifolds beyond finite combinatorial ones, and that Layer 1.6a owns the construction for a finite combinatorial manifold and its marked form; and list SurgeryTheory under `## Downstream consumers` for §1.6a. The matching edge in SurgeryTheory §1.2 lies outside this folder (see the note to the human reviewers).

## C01 — "The atlas of `M₁ ∪_φ M₂` restricts to the given atlases on `M₁` and `M₂`" fails at the seam if read literally

In the seam Check, a chart of `[0, 2]` near `1` restricted to `[0, 1]` has image `(1 − δ, 1]`, which is not open in the half-line model of `𝓡∂ 1`, so it is no chart of `[0, 1]`. The literal statement holds only on the open sets `Mᵢ ∖ Bᵢ`; at the seam the content is the next clause, that the inclusions are PL embeddings. Would you write, at lines 750–751, "restricts on `M₁ ∖ B₁` and `M₂ ∖ B₂` to the given atlases"?

## C02 — Untouched text: `README.md`, Dependencies of Layer 4 (line 6404), cites "TypeAHeckeAlgebras H1, H2"

TypeAHeckeAlgebras on `main` has no unit `H1` or `H2`; its layers are `Layer 1` to `Layer 4`. The list also has no sign, so the second id is read as possibly this roadmap's own. For a separate pull request: "TypeAHeckeAlgebras Layers 1 and 2", if those are the layers meant.

## N01 — `TauCeti.IsCollar.glueHomeomorph` is named in §1.6a but not under `### From Tau Ceti`

The **Boundaries and collars** entry lists the collar predicates and Brown's theorem; add the signed cylinder of the seam (`Boundary/Collar/Pushout.lean`) there.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.6a PL structure of `\|K\|` | two atlases of star charts; pinned chart | transition `φ_w ∘ φ_v⁻¹` a composite of maps PL in `ι → ℝ`; pin: `c.source = openStarRealization K v` | one structure | none |
| §1.6a `[0, 1]` atlas | `instIccChartedSpace 0 1` | charts `t ↦ t`, `t ↦ 1 − t`; transition `s ↦ 1 − s`, affine | PL atlas on `𝓡∂ 1` | none |
| §1.6a collar of `∂\|K\|` | `n = 1` (`Δ¹`); two-triangle square | `Δ¹`: neighbourhood `[0, 1/4]` of `0`; square: annulus | true | R02 |
| §1.6a half pair | `(n, k) = (2, 1)`, `(n, n)`, `k = 0` | arc and interior point, `∅ = ∅`; `E = D`, `∂D = ∂D`; `∂L = ∅`, vacuous | definition determines the pair | none |
| §1.6a local model | `h (x, t) = x + t eₙ` | `x + t eₙ ∈ Hᵏ` iff `x₁ = … = x_(n−k) = 0` iff `x ∈ ∂Hᵏ` | `h⁻¹ (Hᵏ) = ∂Hᵏ × [0, ∞)` | none |
| §1.6a marked collar, route | pinned push with `a(x) = x/4` | `x/4 + (1 − x/2) s` on `0 ≤ s ≤ 1/2`, mixed derivative `−1/2` | not PL | R01 |
| §1.6a seam data | two intervals; `B = ∅` | `[0, 2]`; chart image `(1 − δ, 1]` not open in `[0, ∞)`; disjoint union, same dimension | true; "restricts" literal only off the seam | C01 |
| Check 1 | first derived; `ε`-placed second; barycentric second | whole square; each simplex meets `∂[ε, 1 − ε]²` on one side, annulus; `(1/4, 1/4)`, `(7/12, 1/6)`, distances `1/4 ≠ 1/6` | true | none |
| Check 2 | arc through `(0, −1)` | `((0, −1), 0) ∈ c⁻¹ (\|L\|)`, not in `∂\|L\| × [0, 1]` | true | none |
| Check 3 | arc along the boundary | link pair an edge and its vertex, `E ∩ ∂D = E ≠ ∅ = ∂E` | true | none |
| Check 4 | collar `t ↦ 1 − t` of `{1}` | embedding onto `[0, 1]`; glued space `[0, 2]`, images `[0, 1]`, `[1, 2]` | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.6a | §1.6 | yes | yes: PL manifolds, PL maps, the gluing target | own section |
| 1.6a | §11.1 | yes | yes: realization, subdivision | own section |
| 1.6a | §11.1a | yes | yes: derived subdivisions | own section |
| 1.6a | §11.3 | yes | yes: star charts, half-space form, boundary subcomplex | own section; §11.3 needs Layer 1.6 and 11.1 only |

Earlier findings (previous review at 48c0e2a): R01 repaired ("give `|K|` the PL structure of §11.3 on `𝓡∂ n`", §11.3 on the *Needs:* line); C01 repaired (Check 1 rewritten, values above); C02 repaired (negative control on neatness); C03 repaired (half pair defined in place); C04 repaired by a route, which R01 above concerns; C05 repaired ("is not restated here"); C06 repaired (collars supplied as data); C07 repaired ("of the same dimension"); N01 partly (declarations named; contract entry missing, N01 above); N02 repaired; N03 repaired ("prove that they form a PL atlas"). The question on Dorn–Douglas is moot: the description no longer names it.

- Library declarations opened at the pin: `TauCeti.IsCollar.glueHomeomorph` and `opensGlue` (`Boundary/Collar/Pushout.lean`), `TauCeti.IsLocallyCollared.isCollared` and its `push` (`Boundary/Collar/Brown.lean`), `TauCeti.hasGroupoid_PLGroupoid_boundary`, `TauCeti.isPLMap_subtypeVal_boundary` (`PLGroupoid/Boundary.lean`), `TauCeti.hasGroupoid_PLGroupoid_prod` (`PLGroupoid/Product.lean`), the two `exists_chartedSpace…hasGroupoid_PLGroupoid` theorems (`CombinatorialManifold/PL.lean`), Mathlib `instIccChartedSpace` (`Geometry/Manifold/Instances/Real.lean`).
- Sources: 0 of 2 changed-section locators checked against text (Rourke–Sanderson is uncertified). None of the fifteen seeded-sample targets lies in the changed or affected passages.
- Downstream use: §1.6a collar, 9 clauses: finite combinatorial `K` → Tau Ceti `IsCombinatorialManifold`; `|K|` → §11.1; its PL structure → §11.3; boundary subcomplex → §11.3; PL structure on `∂|K|` → `TauCeti.hasGroupoid_PLGroupoid_boundary`; PL structure on `[0, 1]` → §1.6a itself over `instIccChartedSpace`; product → `TauCeti.hasGroupoid_PLGroupoid_prod`; PL embedding → `TauCeti.IsPLMap` with an embedding; neighbourhood → Mathlib `nhdsSet`.
- Automatic checks: every worker check passed. Dependency check: "depcheck: 79 roadmaps, 293 edges, 0 problem(s)". Section check: "sections: 0 finding(s) against 8c9484b1fba1". Sign check: one problem, in untouched text (C02).
- Elaboration: `lake env lean` on `Suggested.lean` (unchanged by the pull request) gives 40 `sorry` warnings and nothing else.
- No file changed outside the folder; no unit's fingerprint changes; `metadata.toml` has `core = true`; no layer removed, retitled or added.
- Pull request text: title and description agree with the head (needs, Checks, the two edits outside §1.6a); nothing to correct.
- Filed text: none found.
- Overlap check: searched the open heads and `main` by object (PL collar, second derived neighbourhood, neat PL pairs) and read GeometricTopologyPartII, TanglesLongKnotsAndSatellites, DehnSurgeryIntersectionGraphs, GraphManifolds, SurfacesInFourManifolds, SurgeryTheory; shared: PL collars of the boundary, owned by SurgeryTheory §1.2 on `main` and by §1.6a (R02). SurfacesInFourManifolds' collared neat submanifolds are smooth, another object. The other open pull requests changing this folder merge cleanly with this head.

Source independence: changed passages only; 5 passages (collar, marked form and route, seam data, Checks, scope bullet). The only source cited, Rourke–Sanderson (2 of 2 locators), is uncertified and could not be read, so the wording was not compared with it. No layer was added, removed or reordered, so the contents were not compared. No reused tables or data.

Research link: PL collars of boundaries and gluing along collared boundaries are basic tools of PL topology (Rourke–Sanderson 1972, Chapters 2–3), used by this roadmap's PL and triangulation comparisons (§§1.6, 11.3) and by SurgeryTheory §1.2. This rests on the two READMEs.

Scope: mainstream mathematics — the collar theorem, its pair form and the gluing of PL manifolds are textbook PL topology: Rourke–Sanderson, *Introduction to Piecewise-Linear Topology*, Springer Berlin Heidelberg 1972 (book, DOI 10.1007/978-3-642-81735-9, venue verified through Crossref). The change adds no new source.

## Not verifiable

- Rourke–Sanderson, Chapter 2, Corollary 2.26, and Chapter 3, Corollary 3.17 (line 729): the book is paywalled at Springer and recorded as uncertified; it is not in the sources cache.

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- SurgeryTheory §1.2 on `main` lists existence of PL collars with *Needs:* §1.1 and GeometricTopology §11.3 only. Once §1.6a merges, whether §1.2 should cite GeometricTopology §1.6a for the finite combinatorial case is a change to another folder, for a separate pull request.
- The description names an open project intention reserving smooth collar neighbourhoods and gluing APIs that subsume smooth boundary gluing. §1.6a is PL only and cites the pinned topological seam `TauCeti.IsCollar.glueHomeomorph`. Whether they overlap is for the humans.
- Rourke–Sanderson, the only source of §1.6a, could not be read (paywalled, uncertified): neither the locators nor the wording were checked against it.
