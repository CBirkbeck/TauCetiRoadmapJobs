# Review of ScatteringDiagrams (pull request #7296 at 9908be9)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 435 changed lines since `a342989`. Accepted: the new §§1.5–1.7 (polyhedral gluings, facet maps, the reconstruction theorem with its three local tests and the subdivision statement), the boundary additions in §§0.8, 1.8, 5.2–5.4 and 6.1–6.2, and the reworked focus-focus opening of §6.3 were recomputed on examples and read against Gross–Hacking–Siebert and Gross–Siebert at the new locators, and I found no false or unsupported statement. There are six small corrections (the pinned Tau Ceti already proves the tangent-cone facts §1.6 asks for; the relation to the cone complexes of ConeComplexesAndSubdivisions is not stated; the reconstruction theorem has no locator; one example bullet left the Layer 1 list; the Lean docstring and the description do not name everything the change does) and three format notes, none blocking. Nothing is left for a human to decide beyond the final approval.

## C01 — The pinned Tau Ceti already proves the tangent-cone facts that *tangentStar* in §1.6 asks an implementer to prove

In the *tangentStar* item (line 922) the text asks to prove that the cone of feasible directions at a point of a cell "is cut out by the active inequalities, agrees in translated coordinates with Mathlib's `posTangentConeAt`, and coincides with `σ−x_σ` near zero", and the *Needs:* line (line 944) names only Mathlib's `posTangentConeAt`. An implementer reading this would prove both facts again.

At the pin, `TauCeti/Analysis/Convex/Polyhedron/TangentCone.lean` has `TauCeti.posTangentConeAt_polyhedron` (for a polyhedron cut out by finitely many continuous linear inequalities, `posTangentConeAt` at a point is the set of directions nonnegative on the active constraints) and `TauCeti.eventually_mem_polyhedron_iff` (near the point, membership in the polyhedron is exactly that condition on `y − x`). The smallest change: name the two declarations on the *Needs:* line of §1.6 and under "From Tau Ceti", and let the item say that these two facts are theirs; the gluing of the cones to `C_x B` and the comparison of germs stay targets of §1.6.

## C02 — §1.5 does not say how a *PolyhedralGluing* relates to the cone complexes and lattice polytopal complexes that ConeComplexesAndSubdivisions already owns

The new carrier of §1.5 (line 842) is a family of polyhedra, each with its own lattice, glued along face embeddings, with the quotient topology. ConeComplexesAndSubdivisions on `main` defines the same kind of object for cones (§1.1, cells with their own lattices and face morphisms; §1.2, the support as the quotient of the disjoint union, with every cell injective) and for lattice polytopes (§9.1). Neither contains the other: those complexes are finite, their cells are salient cones or lattice polytopes, and two cells may share several faces; a *PolyhedralGluing* is locally finite, allows unbounded cells, lineality and real offsets, and requires any two cells to meet in one face. A finite gluing of salient rational cones is a cone complex of that roadmap with the intersection property, and a reader of either roadmap cannot tell from the text that the two carriers agree there.

ConeComplexesAndSubdivisions already consumes §1.1 of this roadmap, so a *Needs:* citation in the other direction would make the two roadmaps cite each other. A sentence under "Adjacent roadmaps" in the scope section is enough: which cases the two carriers share, and in what the general one here differs.

## C03 — The reconstruction theorem of §1.7 and the definition of §1.5 carry no source locator

§1.7 (line 952) states a headline theorem without a locator, and the rewritten definition of *IntegralAffinePolyhedralBase* in §1.5 (line 857) no longer has the one it had on `main` ("GS §2; GHS §§1 and 3"). The sources the README already lists support both, in another form. GHS Construction 1.1 defines the affine structure from identifications of the tangent lattices across the components of the facets minus `Δ`, for its own `Δ`, which contains every cell of codimension two (the last sentence before the theorem's bullets is that case). GS-F Definition 1.1 asks that the cones of a fan structure form a fan, Definition 1.2(i) that its support be convex with nonempty interior, and the paragraph after Definition 1.2 says that the polyhedral structure of the maximal cells and the fan structures define the atlas and can be read off from it. Tests 2 and 3 are those two conditions at an arbitrary regular point, and the theorem is that paragraph with its converse.

Cite these at the theorem and at the definition, and say in a clause that the three tests are this roadmap's formulation of the fan-structure condition, so that a reader who opens the sources knows what to look for.

## C04 — The Layer 1 example on `ℝ^d` with the identity chart is no longer in the layer's list of examples

On `main` the `### Examples` of Layer 1 ends with the bullet that `ℝ^d` with `Δ=∅` and the single identity chart is an *IntegralAffinePolyhedralBase* whose regular coefficient tower is the one-chart case of §1.5. The head deletes the bullet. Both of its statements are still made, as construction items: the base in the last item of §1.5 (line 893, "For the single cell `V` and `Δ=∅` construct the base by the identity chart") and the tower in the last item of §1.8 (line 1119). So nothing is lost from the layer, but the list of examples now has none for §§1.5–1.8, and the README on `main` is the record the revision keeps. Restoring the bullet with its pointer changed to §§1.5 and 1.8 keeps it; the four-quadrant chart of §1.7 would also sit well there.

## C05 — The module docstring of `Suggested.lean` does not name the new headline theorem

The change adds a fifth headline to the Summary, "Affine structures from face gluings" (line 25). It is not statable at the pins: neither library has a glued polyhedral space with cells carrying their own lattices, facet maps, or the developed tangent cones of the three tests. The docstring's list of headlines that the README alone states ends with the positivity theorems and does not mention it. Add one item: the reconstruction theorem of §1.7, and that the pins have no polyhedral gluing, facet maps or integral-affine base.

## C06 — The description leaves out four things a reader of the change must know

The description says what §§1.5–1.7 add, but not that (i) the coefficient diagrams, walls, regular locus and incoming data that §1.5 held on `main` move to a new §1.8, with every citation of them in Layers 1–6 repointed; (ii) the Summary gains a fifth headline theorem; (iii) one example bullet is removed from Layer 1 (C04); (iv) the references gain GS-F, and the GHS entry four new locators. One sentence each would do, for instance: "§1.5 keeps the base and the exponent system; its coefficient diagrams and incoming data are now §1.8, and §§2.1, 4.4, 5.2–5.4, 6.1–6.3 cite both."

## N01 — Two reference entries do not match the text

The GHS entry lists Remark 1.2, which no section cites. The GS-F entry gives the arXiv identifier without a version; Definitions 1.1–1.2 are numbered so in version 3, which is the one I read.

## N02 — "Removing the center admits both atlases" in the Check of §1.7 does not say of what

Line 1018. A wording that names the objects: with `Δ` the centre, the four-quadrant and the eight-quadrant gluings each satisfy the tests at every remaining point and so each carry their atlas.

## N03 — Untouched text: three format notes of the review of the roadmap before it merged still stand

§6.3 names the overlap maps `h_II` and `h_III` after charts of a figure in GS that the README does not introduce (lines 2412–2413); the reference entry for KS names §2.1 while the text cites Proposition 3.3.2; Dynkin's form in §0.4 (line 311) has no locator. They are for a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.6 facet maps: `T_F Dj=Dj'`, inward class to minus inward class | four standard quadrants, ray `e₂` of one glued to ray `e₁` of the next | forced `T(e₂)=e₁`, `T(e₁)≡−e₂`: `T` is rotation by −90°; with the plus sign both quadrants develop onto the same side | sign condition is the right one | none |
| §1.6 *facetExtension* independent of `p` | `p,q∈τ` | `j'(q)−j'(p)=Dj'(q−p)=T Dj(q−p)=T(j(q)−j(p))` | true | none |
| §1.6 unique nearby component `F` | `x∈τ∖Δ`, ball `W` missing `Δ` | `W∩relint(τ)` convex, nonempty, in one component; every component with `x` in its closure meets it | true | none |
| §1.6 `S₂` implies `G_x` connected | codimension 2; bow-tie of two triangles at a vertex | cells meeting off `ω` share a coface of smaller codimension; graph components give disjoint closed nonempty pieces of `W∖ω`; bow-tie: `W∖ω` and `G_x` both disconnected | true; GHS Construction 1.1 (5) is the condition quoted | none |
| §1.6 tangent cone facts | `[0,1]` at `0` | tangent cone `ℝ_{≥0}`, recession cone `{0}`; general case is `TauCeti.posTangentConeAt_polyhedron` | true | C01 |
| §1.7 tests, Check with four and eight quadrants | frames `A_{i+1}=A_i T⁻¹`, `A_1=id` | four: `T⁴=1`, cones are the four quadrants, each once; eight: `T⁸=1`, union `V`, `A_5=A_1` so quadrants 1 and 5 coincide: tests 1, 3 hold, 2 fails | tests are independent; Check true | N02 |
| §1.7 tests at interiors of maximal cells and facets | one cell; two cells across `τ`; one cell at an exterior facet | walk `T T⁻¹=1`; two half-spaces on opposite sides meeting in the hyperplane; union `V`, or one half-space | follow from §1.6 | none |
| §1.7 necessity and uniqueness | two charts at a point, cells `σ,σ'` across `F` | `a_σ' g_F=a_σ`, `b_σ' g_F=b_σ` give `b_σ a_σ⁻¹=b_σ' a_σ'⁻¹`, constant on connected `G_x`; segment between generic points of a small convex chart neighbourhood meets only facets through `x` | true | C03 |
| §1.7 quotient by directions of `ω` | adjacent `σ,σ'` containing `ω` | `A_σ Dj_σ=A_σ' T_F Dj_σ=A_σ' Dj_σ'` on `Λ_ω`; cones contain `dir(ω)` as lineality | true | none |
| §1.5 one-sided charts | half-plane cut into two quadrants, at the origin; three quadrants at the reentrant corner | union half-plane, frontier the two exterior rays; three quadrants: union not convex, so no chart unless the corner is in `Δ` | definition agrees with GS-F Definition 1.2(i) | C03 |
| §0.8 exterior incidence, Check | `K[x^{±1},y]→K[x^{±1},y^{±1}]`, `K≠0` | `x⁻¹y` in the range, `y⁻¹` not; square of injections: `r_e'(φ n)=ψ(r_e n)=r_e'(n')` gives `φ n=n'` | true | none |
| §1.8 Check | `B={y≥0}`, no walls | `∂B={y=0}`, `U_k={y>0}`, `B_k^reg=B`; `y⁻¹` not in the range of the exterior map | true | none |
| §5.3 Check, cuts `x=n` | tail `t↦(−t,0)`, `t→−∞` | velocity `(−1,0)`, meets `x=n` for every large `n`, in no strip eventually | true | none |
| §5.4 *boundaryThetaExtension* | Laurent chamber, polynomial normal variable | range condition is vanishing of negative normal coefficients; GHS proof of Proposition 3.16 puts each `z^{m_β}` in `R_∂u` (GHS line 1814) | true, supported | none |
| §6.3 facet maps for the focus-focus base | `T(u,v)=(u,v−u)` above, identity below | `T(0,1)=(0,1)`; `T(−1,0)=(−1,1)≡(−1,0)` mod `Λ_τ`, minus the inward class `(1,0)` of the right cell; loop above then below: `T`, clockwise; GS §2.2 gives `(1 0; 1 1)` counterclockwise, its inverse | true, matches GS | none |
| Summary, headline "Affine structures from face gluings" | against §1.7 | same hypotheses (locally finite, embedded cells, one or two maximal cells per facet, prescribed `Δ`), same three conditions, uniqueness, subdivision | agrees | C05 |

Supplier citations of the changed sections: no *Needs:* line of a changed or added section cites another roadmap (all cite this roadmap's own sections, Mathlib and Tau Ceti), so the table of such citations has no row.

- Source locators read against the text: GHS Construction 1.1 (GHS lines 361–431), Examples 1.3 (446–470), (2.15)–(2.20) (1199–1228), Definitions 3.1–3.3 (1444–1522), Proposition 3.16 and Theorem 3.19 (1768–1899); GS-F Definitions 1.1–1.2 (GSF lines 337–357) and the paragraph after; GS §2.2 (GS lines 353–361). Sampled sections the change touches: 5.2, 6.2, 6.3; the other twelve sampled sections are unchanged.
- Library declarations opened at the pin: `TauCeti.posTangentConeAt_polyhedron`, `TauCeti.eventually_mem_polyhedron_iff` (`TauCeti/Analysis/Convex/Polyhedron/TangentCone.lean`); `TauCeti.Toric.IntegralAffineEquiv` with `existsUnique_extension`, `ker_latticeEquivHom` (`TauCeti/Geometry/Toric/Algebraic/IntegralAffine.lean`); `TauCeti.Toric.IsIntegralLattice.extend`; Mathlib `posTangentConeAt`, `StructureGroupoid.maximalAtlas`, `Pregroupoid`.
- Record: the README at the merge base compared with the head item by item; every layer and section id kept, §1.5 keeps its title, its coefficient and incoming-data items are in the new §1.8, three sections added (1.6–1.8), one example bullet removed with its statements kept (C04). No other roadmap, on `main` or open, cites §1.5; the citations found are of §§0.4, 1.1, 1.4 and 4.2.
- Automatic checks: all pass. Dependency check output: `depcheck: 52 roadmaps, 176 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. The section check is unavailable in this checkout. Needs of the new sections by hand: 1.5 ← 1.1–1.2; 1.6 ← 1.1, 1.5; 1.7 ← 1.1–1.2, 1.5–1.6; 1.8 ← 0.7–0.8, 1.1–1.3, 1.5; no cycle. Nothing outside the folder changes.
- Elaboration of `Suggested.lean`: `sorry` warnings at lines 66, 75, 93, 109 and 168, nothing else; the change touches no Lean file, so the signatures and the one-tactic probe stand as in the review before the merge.
- Description read against the head: the 44 units counted (8, 8, 4, 4, 4, 6, 3, 7); no sentence contradicted; four omissions (C06).
- Downstream use: the reconstruction theorem of §1.7, 6 clauses: gluing `(𝒫,Δ)` → §1.5; facet maps → §1.6; graph `G_x` and frames → §§1.6–1.7; glued tangent cone `C_x B` → §1.6 with the two Tau Ceti theorems of C01; atlas and one-sided charts → §1.5; subdivision → §§1.1, 1.7. Used by §6.3.

Overlap check: read ConeComplexesAndSubdivisions, ClusterAlgebras, ToricWeakFactorization (on `main`), LatticePointEnumeration, IntegerHullsAndChvatalGomoryCuts, NilpotentLieHeightsAndFiltrations (open), and LogCalabiYauPairs and GeometricTopologyPartII by object; glued complexes of cones and of lattice polytopes: ConeComplexesAndSubdivisions §§1.1–1.2 and 9.1, the general locally finite gluing of polyhedra here (C02); the developing map of an integral-affine structure: here, as on `main`, the general `(G,X)` one in the open GeometricTopologyPartII §1.1; the affine structure of a Looijenga pair in LogCalabiYauPairs is an instance, not a second owner.

Source independence: changed passages only: 7 passages compared with 3 sources (GHS, GS-F, GS), none shared beyond the hypotheses the mathematics forces; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layer 1 now builds the polyhedral affine bases of Gross–Hacking–Siebert (2022) and Gross–Siebert (2011) on which Layers 5–6 put broken lines and theta functions; Layers 2–3 are the Kontsevich–Soibelman and Gross–Hacking–Keel–Kontsevich reconstruction and completion theorems. Rests on the README's references and on GHS and GS-F as read.

Scope: mainstream mathematics — the added sections state the gluing construction of Gross–Hacking–Siebert, Mem. Amer. Math. Soc. 278 (2022), Construction 1.1, and the fan-structure condition of Gross–Siebert, Ann. of Math. 174 (2011), Definitions 1.1–1.2; venues verified through Crossref; no cited source is the pull request author's.

## Not verifiable

- CPS Lemmas 4.7 and 4.9, cited beside GHS at *finiteSum_matchingFamily* in §5.4, were not opened; the locator is unchanged from `main`.
- The section check could not be run in this checkout; the needs of the four sections of Layer 1 were read by hand.
- Ownership against open pull requests was checked by object search over the open heads, not by reading every roadmap.

## Source issues

- none

## For the human reviewers

- none
