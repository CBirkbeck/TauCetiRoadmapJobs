# Review of TensorProductCombinatorics (pull request #6060 at b831d87)

**Verdict:** accepted

**Summary.** An incremental re-review of 7 changed lines since `4610b53`, all in the route sentence of §1.5. The change repairs the previous small correction: the transport of LatticePointEnumeration §3.1 by a change of lattice basis is now said of simplicial pointed cones, and a non-simplicial cone is subdivided first. Accepted with no finding; one small correction (the subdivision the new clause asks for is a theorem LatticePointEnumeration §1.2 states in this same pull request, and could be cited) and no format note. One point about the order of merging and one about the fingerprint record are left for a human.

## C01 — The subdivision of a non-simplicial cone that the new clause of §1.5 builds on §1.3 is the theorem of LatticePointEnumeration §1.2

The new clause of §1.5 (`TauCetiRoadmap/TensorProductCombinatorics/README.md`, lines 349–350) reads "first subdivide a non-simplicial cone into simplicial ones, on the polyhedral API of §1.3". An implementer reads it as an instruction to construct the subdivision here from §1.3, whose statement lists finite generation, faces, facets and relative interiors but no triangulation. The roadmap that §1.5 already cites states exactly this: LatticePointEnumeration §1.2 proves that every toric cone (salient, lattice-rational) has a triangulation whose rays are the rays of the cone (`exists_isTriangulation`), with the partition of the cone into the relative interiors of the cells, which is what the passage from the simplicial series to the series of the whole cone uses. The tangent cone of a compact fibre at a vertex is pointed and rational, so it is covered. Nothing stated is false, and the clause is a route step, not a target, so this does not block. If the author wishes, the clause would read "first subdivide a non-simplicial cone into simplicial ones by LatticePointEnumeration §1.2", with `LatticePointEnumeration §§1.2 and 3.1` on the `*Needs:*` line, in Layer 1's Dependencies and in the supplier contract; LatticePointEnumeration §1.2 rests on ConeComplexesAndSubdivisions, which is on `main` and cites neither roadmap, so the edge closes no cycle. Keeping the construction on §1.3 is also sound; the clause would then say that the subdivision is a construction target of §1.5.

## Previous findings

- none: the previous report (at `4610b53`) had no finding. Its one small correction, checked at this head:
  - C01 (a change of lattice basis reaches only simplicial cones): repaired. §1.5 now reads "to simplicial pointed rational cones of the fibre lattice by a change of lattice basis (…), with Laurent monomials; first subdivide a non-simplicial cone into simplicial ones, on the polyhedral API of §1.3". The repair introduces no false statement; see C01 above for the owner of the subdivision.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.5, "first subdivide a non-simplicial cone into simplicial ones", then §3.1 on each | cone over a square, rays a=(0,0,1), b=(1,1,1), c=(1,0,1), d=(0,1,1), a+b=c+d; cut along cone(a,b) | det(a,b,c) = −1, det(a,b,d) = 1, so D = {0} twice; `1/(abc) + 1/(abd) − 1/(ab)` = `(1 − x^(c+d))/((1−x^a)(1−x^b)(1−x^c)(1−x^d))`; previous review's series: same | holds; the shared face is subtracted once | C01 (owner of the subdivision) |
| §1.5, "simplicial pointed rational cones … by a change of lattice basis" | generators (1,0), (1,2) of ℤ² (index 2) | D = {(0,0), (1,1)}; (4.24): `(1 + x₁x₂)/((1−x₁)(1−x₁x₂²))`; coefficient of x₁¹: x₁, x₁x₂, x₁x₂², three points; direct count on x₁ = 1, 0 ≤ x₂ ≤ 2: three | holds for a simplicial, non-unimodular cone | none |
| Same, nondegenerate vertex (the parenthesis, unchanged words on a changed line) | A2 matrix, columns e₁, e₂, e₁+e₂, basis {1,2} | tangent lattice generator (−1,−1,1), non-basic coordinate 1; cone ↦ `ℕ¹`, D = {0} | holds | none |
| LatticePointEnumeration §1.2, as C01 describes it | cone over the unit square | README of that roadmap: two triangulations without new rays, 1+4+5+2 = 12 cones each; mine: 1 vertex cone, 4 rays, 4+1 two-faces, 2 maximal = 12 | holds; a toric cone, so the tangent cones of §1.5 are covered | none |

The rows of the previous review for untouched statements stand as in that review, of `4610b53`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.5 | LatticePointEnumeration §3.1 | yes, "3.1 Simplicial monoids and half-open parallelepipeds", in this pull request's own folder at this head; its statement is unchanged since `4610b53` (one hidden comment on a source line removed) | yes, for linearly independent families in `ℕ^ι`: finiteness of D, the tiling bijection, (4.24), (4.25), D = {0} for a unimodular family; §1.5 now says the transport is for simplicial cones | none |
| 1.5 | GroebnerGeometry Layer 2 | yes, on `main` | yes: exponent monoid and generated lattice | unchanged text of the changed paragraph |
| 1.5 | §1.3 (own section, newly named in the changed sentence) | yes | finite generation, faces and facets, relative interiors; no triangulation is stated there, and §1.5 keeps its cone lemmas as its own construction targets on that API | C01 |

- Change read: 7 lines (4 insertions, 3 deletions), all in one sentence of §1.5 of the README; no Lean declaration, no `*Needs:*` line, no heading, no source changed. None of the seeded sample falls in the changed passage; §1.3, which the sentence names, is in the sample and was read against the clause (third row above), its source locators untouched and not re-opened.
- Source locators checked against the text: 0; the changed passage carries none.
- Supplier sections opened at this head: LatticePointEnumeration §§1.1, 1.2, 3.1, its Downstream consumers and Scope (they name §1.5 as the consumer of §3.1 and the owner of unimodular vector-partition functions, as this README does).
- Record: 9 layers at the merge base, 9 at the head; none removed, retitled or added; §1.5 keeps its id, statement, API bullets and Checks.
- Fingerprints: seven units of Layer 1 recorded `editorial`, read as such by the check; §1.5's hypotheses, conclusions and API bullets are those of `main`, the change being the route's supplier and its wording. No unit unclassified.
- Dependency check: `depcheck: 66 roadmaps, 233 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against ef656da7170b (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean`: 18 `sorry` warnings, no error, no other warning. `metadata.toml` has `core = true`. Every automatic check passed at this head.
- Pull request text against the head: the description's line "TensorProductCombinatorics §1.5 and FiniteGroupInvariants §5.1: citations of LatticePointEnumeration §3.1 …" agrees with the folder's change (22 lines against the merge base, one supplier-contract heading added, no declaration changed); nothing in the title or description is contradicted by this folder. No other open pull request changes this README.
- Filed text: none found.

Overlap check: read SchubertGeometry, ClassicalGroups, KacMoody; nothing shared with the changed passage. The two objects the passage touches have one owner each in LatticePointEnumeration: the fundamental-parallelepiped enumeration (§3.1, cited) and triangulations of toric cones without new rays (§1.2, see C01).

Source independence: changed passages only; 1 passage (the route sentence of §1.5) compared with 1 text (LatticePointEnumeration §§1.2 and 3.1, the only text it draws on), none shared beyond the names of the objects; largest share of the README's locators Henriques–Kamnitzer (count of an earlier review, untouched by this change); contents not compared, since the change adds, removes and reorders no layer.

Research link: The roadmap builds the hive, honeycomb and puzzle models behind the saturation theorem (Knutson–Tao 1999), the facets of the Littlewood–Richardson cone (Knutson–Tao–Woodward 2004) and the octahedron-recurrence commutor (Henriques–Kamnitzer 2006); §1.5 is the chamber polynomiality of unimodular vector-partition functions (De Loera–Sturmfels; Billey–Guillemin–Rassart). From the README's summary, §1.5 and references.

Scope: mainstream mathematics — the change adds no section, target or source; the headline targets are those of Knutson–Tao, J. Amer. Math. Soc. 12 (1999), and Knutson–Tao–Woodward, J. Amer. Math. Soc. 17 (2004), venues as the README's reference list gives them, not re-verified at the publisher in this review of a change.

## Filed text

Filed text: none found.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- This folder's change cites LatticePointEnumeration §3.1 (`TauCetiRoadmap/TensorProductCombinatorics/README.md` lines 345, 372, 619, 2732), a roadmap only this pull request adds and the merge order does not list; if the pull request is split, this change merges with or after that folder.
- `goals/fingerprint-changes/EnumerativeCombinatorics.toml` classifies this roadmap's seven changed fingerprints as `editorial` ("the parallelepiped enumeration is taken from a supplier"): §1.5 states the same theorems and now rests on a new supplier section. Whether that is editorial is yours to confirm.
