# Review of GeometricTopology (pull request #7634 at c11d488)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 65 changed lines since `1871f3a`. The new §11.1a was read in full (statements, the four-step route of the projection form, the Checks, the *Needs:* line, the added supplier-contract and reference lines), and each finding of the previous review was checked against this head: both findings and both small corrections are repaired. No finding remains; there is one small correction (in untouched text) and one format note, neither blocking. One point is left for a human: the wording of §11.1a could not be compared with Rourke–Sanderson, which is recorded as uncertified.

## C01 — Untouched text: `README.md`, Dependencies of Layer 4 (line 6338), "TypeAHeckeAlgebras H1, H2" lists two sections of another roadmap with no sign

The tools that read a Dependencies paragraph are not sure that an id listed after a bare opener (`H2`) belongs to TypeAHeckeAlgebras, and drop it if this roadmap ever has a section of that number, so that supplier edge can be lost silently. The pull request did not write this line and is not asked to change it; a separate change would write "TypeAHeckeAlgebras §§H1, H2".

## N01 — The six Tau Ceti declarations on the *Needs:* line of §11.1a are not in the Tau Ceti supplier contracts

The Mathlib contracts gained a line for §11.1a (line 11132), but `Geometry.SimplicialComplex.exists_subdivision`, `exists_space_eq_union`, `exists_isSubdivision_convexHull_subset_of_inter_nonempty`, `exists_finite_isSubdivision_isSubdivision`, `IsSubdivision.exists_finite_extension` and `IsSubdivision` appear only on the *Needs:* line (lines 10192–10197). A matching line in the simplicial-complex bullet of the Tau Ceti contracts would let a reader find them there.

## Verified sound

Previous findings at this head:

- R01 (route of the projection form): repaired. The route (lines 10168–10177) now triangulates the images `π σ` of the simplices of `K₁`, pulls `L₁` back to the cells `σ ∩ π⁻¹(ρ)`, and takes derived subdivisions with the point of each cell `C` over `b (π C)`. On the earlier counterexample (triangle `(0,0)`, `(2,0)`, `(1,1)`, `π(x,y) = x`) `L₁` now has the vertex `1`, and every cell maps onto a simplex.
- R02 (tetrahedron Check): repaired. Lines 10205–10210 fix the projection `(x,y,z) ↦ (y,z)`, say that both `AB` and `CD` are subdivided, and give the points.
- C01 ("is a target here"): repaired; the sentence at lines 10175–10177 now only contrasts the step with the injective pullback.
- C02 (Matoušek missing from References): repaired at lines 11890–11892.
- N01: partly (see N01 above; declarations are now named). N02: repaired, the density statement is derived in the text from `MvPolynomial.funext_set`.

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| §11.1a, union of a finite polytope family triangulated, each `P i` a subcomplex | empty family; one point; `T₁ = (0,0),(2,0),(0,1)`, `T₂ = (1,0),(3,0),(1,−1)` | empty complex; one vertex; `T₁ ∩ T₂ = [1,2]×{0}`, so `(1,0)`, `(2,0)` are vertices | true | none |
| §11.1a, projection form, statement | triangle `(0,0),(2,0),(1,1)`, `π = x`; `π = 0`; `π = id` | `K = {A(1,0)C, (1,0)BC}`, `L` on `0,1,2`; `L` a point, every simplex maps onto it; `K = L` | true | none |
| §11.1a, route, step 3 (cells form a complex, each onto `ρ`) | same triangle, `L₁` on `0,1,2` | cells: two triangles, `AC`, `CB`, `[0,1]×0`, `[1,2]×0`, `C(1,0)`, points; a face `τ ∩ π⁻¹(ρ′)` has `ρ′ ∩ π τ` a face of `ρ′` | true | none |
| §11.1a, route, step 4 (derived subdivisions) | chain `AC ⊂ A(1,0)C`, `π`-images `[0,1] = [0,1]` | points over `b[0,1] = ½`; chain of cells maps to a weak chain `ρ₀ ⊆ … ⊆ ρ_k`, hull of the `b ρ_j` is a simplex of `L` | true | none |
| Check: tetrahedron onto a square | `A,B,C,D` as given, `π = (y,z)` | images `(1,1),(−1,−1),(1,−1),(−1,1)`; `AB = (1,t,t)`, `CD = (−1,t,−t)` meet the fibre of `0` at `(±1,0,0)`; origin is `π(AB) ∩ π(CD)` | true | none |
| Check: two triangles meeting in a segment | `T₁`, `T₂` above | intersection of the two subcomplexes carries `[1,2]×{0}`; its endpoints are vertices | true | none |
| Check: dimension drop | triangle above onto the `x`-axis | image `[0,2]`; `AC(1,0)`, `(1,0)BC` map onto `[0,1]`, `[1,2]` | true | none |
| Moment-curve realization in `ℝ^(2d+1)`; Check `K₅`, `K₃,₃` | `d = 0, 1, 2` | `2, 4, 6` points: Vandermonde `∏ (t_j − t_i) ≠ 0`; two `d`-simplices have at most `2d+2` vertices | true | none |
| Density of non-vanishing positions, and relative form | `m = 0`; `p = x₁`; `p = det(v₁ − v₀, v₂ − v₀)`, `v₀` fixed | constants; `{x₁ = 0}` has empty interior; an open set contains a product of intervals, each infinite, so `funext_set` applies | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §11.1a | GeometricTopology §11.1 (own) | yes | yes: the realization of an abstract complex, used by the moment-curve embedding | no other roadmap cited |

- Source locators checked against the text: 0 of 4 (Rourke–Sanderson Theorems 2.11, 2.14 and Addendum 2.12; Matoušek Section 1.6); see Not verifiable.
- Library declarations opened at the pins, 8: Tau Ceti `Analysis/Convex/SimplicialComplex/Subdivision.lean` (`IsSubdivision`, `exists_subdivision`: interior points `p i` prescribed, each simplex has one as a vertex), `Union.lean` (`exists_space_eq_union`), `Arrangement.lean` (`exists_isSubdivision_convexHull_subset_of_inter_nonempty`), `CommonSubdivision/Finite.lean` (`exists_finite_isSubdivision_isSubdivision`), `Relative.lean` (`IsSubdivision.exists_finite_extension`), all in namespace `Geometry.SimplicialComplex`; Mathlib `Algebra/MvPolynomial/Funext.lean` (`MvPolynomial.funext_set`, a domain and sets `s i` each infinite), `LinearAlgebra/Vandermonde.lean` (`Matrix.det_vandermonde_ne_zero_iff`, a domain, injective nodes). The contract line's descriptions of the last two agree with them.
- Ownership by object (moment curve, polyhedral families, simplexwise linear projections) on main and at the open heads: CombinatorialConvexPolytopes and LinearAlgebraMethodInCombinatorics use moment-curve independence inside their own routes; no roadmap states §11.1a's results.
- Dependency check: `depcheck: 62 roadmaps, 230 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 1871f3adfe78 (CYCLE, UNRESOLVED and HELD block)`.
- `Suggested.lean` is unchanged by the pull request and by the repair (only `README.md` differs from `27fc816`); the worker's targeted build passed at this head, and it was not elaborated again here. §11.1a adds no headline theorem and no backticked name of its own.
- No layer or item of the merge-base README is removed or retitled (65 insertions, 0 deletions); no fingerprint changes; `metadata.toml` has `core = true`; nothing changes outside the folder; no gap is introduced.
- The pull request's title and description agree with the head.
- Overlap check: read GeometricTopologyPartII, TanglesLongKnotsAndSatellites, SuturedManifoldsAndTautFoliations (open) and DehnSurgeryIntersectionGraphs, GraphManifolds, SurfacesInFourManifolds (main); nothing shared. The conflict listed with the pull request connecting roadmaps to surface topology lies in `TauCetiRoadmap/BelyiMaps/README.md`, which this pull request does not change.

Source independence: changed passages only; 0 passages compared with a source text, since neither source cited by §11.1a could be read (both uncertified); 6 passages compared with the docstrings of the pinned Tau Ceti and Mathlib declarations cited, none shared; largest share of §11.1a's locators Rourke–Sanderson, 3 of 4; no layer added, removed or reordered, so contents not compared.

Research link: Layer 11, which §11.1a serves, carries Moise's triangulation theorems (Moise 1977) and Manolescu's disproof of the triangulation conjecture (Manolescu 2016, §11.4); the roadmap also states Piccirillo's theorem on the Conway knot (2020) and Agol's virtual Haken theorem (2013). Rests on the README and its sources.

Scope: mainstream mathematics — the new statements are classical PL topology: Rourke–Sanderson, *Introduction to Piecewise-Linear Topology* (Springer, Ergebnisse 69, 1972), and Matoušek, *Using the Borsuk–Ulam Theorem* (Springer, 2003). Venues were checked in library records and on Matoušek's own page. No cited work is by the pull request's author.

## Not verifiable

- Rourke–Sanderson, Chapter 2, Theorem 2.11, Addendum 2.12 and Theorem 2.14: the manifest records the book as uncertified, so the locators were not read.
- Matoušek, Section 1.6: recorded as uncertified; not read.
- The seeded sample of targets lies outside the changed and affected text and was not checked in this review of the change.

## Source issues

- none

## For the human reviewers

- Not tested: Rourke–Sanderson has the largest share of §11.1a's locators (3 of 4) and is recorded as uncertified, so the wording of §11.1a (`README.md` lines 10159–10215) was not compared with it.
