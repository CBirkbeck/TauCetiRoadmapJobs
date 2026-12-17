# Review of TuraevViroStateSum (pull request #6681 at 708c8cc)

**Verdict:** needs changes

**Summary.** Needs changes: four findings. The move-completeness theorem of §0.2 rests on the Matveev–Piergallini theorem and its relative form, which the roadmap neither states nor cites; the relative skeletons of §0.2 omit the orientation condition on boundary regions that §2.1's boundary identification needs; no cited section supplies orientations of PL manifolds; and `Suggested.lean` has a definition whose body is `sorry`. There are four small corrections and two format notes, and one fact for the human reviewers (a single-source roadmap).

## R01 (P2) — The move-completeness theorems of §0.2 rest on the Matveev–Piergallini theorem and its relative form, which no target, supplier section or source line of the roadmap provides.

Every invariance statement from §1.2 on is proved by "any two skeletons are related by primary moves", so an implementer of §0.2 must know where the connectivity of special skeletons comes from. The route in §0.2 (lines 107–109) says "Construct the reduction to special skeletons and the expansion of their local moves into primary moves" and cites Turaev–Virelizier Lemmas 7.1–7.2 and 8.1. In the source the reduction (Lemma 7.2) is proved, but the connectivity of special skeletons is imported: the proof of Lemma 7.1 (§7.4) takes it from Matveev, *Algorithmic topology and classification of 3-manifolds*, Theorem 1.2.5, for two special polyhedra with the same number of complementary balls and at least two vertices, and the proof of Lemma 8.1 takes the relative case from Turaev–Viro, *State sum invariants of 3-manifolds and quantum 6j-symbols*, Corollary 6.4.C (with the orientation caveat the source notes, and Lemma 8.2 on frames). Neither text is in the References, neither statement is a target, and no roadmap on main states them: GeometricTopology Layer 11 has triangulations, the Hauptvermutung and collapse, not moves on special spines.

The smallest change: state both as targets of §0.2 with their hypotheses (special skeletons of a closed 3-manifold with the same number of complementary balls and at least two vertices are related by the 2↔3 moves; the relative statement away from the boundary graph, with lune moves), give the two locators above, and add the two works to the References.

## R02 (P2) — The relative skeletons of §0.2 do not require the boundary disk regions to be oriented compatibly with the edges of G, and without that the identification of §2.1 fails.

§0.2 (lines 86–91) asks of a relative skeleton that "boundary edges have valence one and disk regions, each boundary vertex meets exactly one interior edge", and the Conventions say region orientations "are auxiliary data and must disappear from the invariant". §2.1 then constructs the boundary value in `H(Gᵒᵖ;−∂M)*` "using the unique interior edge at each boundary vertex". That identification `H_c(e_v) = H_v(Gᵒᵖ;−∂M)` holds only when each boundary disk region carries the orientation compatible with its edge of G: the source imposes it as part of condition (iii) of §8.1 (and also that the interior edge at a boundary vertex is not a loop and meets ∂M only there).

Instance: C = Vec over ℤ/3 (char k ≠ 3), v a bivalent vertex of G on an edge path coloured g ≠ 1. The cyclic set of `Gᵒᵖ` at v is `((g,−),(g,+))`, so `H_v(Gᵒᵖ;−∂M) ≅ Hom(𝟙, g*⊗g)` has dimension 1. Reversing the orientation of one of the two boundary disks changes one sign at the interior edge, giving `Hom(𝟙, g⊗g) = 0` since g² ≠ 1. So with the definition as written the boundary tensor does not live in the stated space.

The smallest change: add to the definition in §0.2 that the region adjacent to a boundary edge is oriented compatibly with that edge and that the interior edge at a boundary vertex is not a loop and meets ∂M only in that vertex, and restrict the Conventions sentence to regions not adjacent to the boundary.

## R03 (P2) — Orientations of PL 3-manifolds, of their boundaries and of the small spheres around vertices are used in every layer, and no cited section supplies them.

The cyclic order of branches along an edge (§1.1), the orientation of the link sphere "as the boundary of the complement of that ball" (§1.1), `−Σ₀⊔Σ₁≅∂M` and `H(Gᵒᵖ;−∂M)` (§2.1) all need an orientation of a PL (or topological) 3-manifold and the induced orientation of its boundary. The `*Needs:*` lines of §§0.2, 1.1 and 2.1 cite GeometricTopology §§1.1, 1.3, 1.6–1.7 and 11.1–11.3. I read §1.1, §1.6 and §§11.1–11.3 there: none defines an orientation of a PL manifold or the induced boundary orientation (§1.3 and §1.7 speak of orientation only for smooth gluing maps and smooth surfaces). The owner of orientations of topological manifolds on main is AlgebraicTopology §6.3 (homological orientation, with Tau Ceti's `TauCeti.HomologicalOrientation`), which this roadmap does not cite.

The smallest change: name in the Conventions which notion of orientation is used, add its owner (AlgebraicTopology §6.3, or the smooth orientation after the transport of GeometricTopology §§11.2–11.3) to the `*Needs:*` lines of §§0.2, 1.1 and 2.1 and to the supplier contracts, and state as a target of §0.2 the induced orientation of the boundary and of a small sphere around a vertex if the cited section does not give it.

## R04 (P2) — `imageEquiv` in `Suggested.lean` is a definition whose body is `sorry`, and two theorems are stated about it.

A `sorry` in data makes every statement that mentions it unfalsifiable: `imageEquiv_apply` and `imageEquiv_trans` constrain an unspecified equivalence. The definition (line 52) is `def imageEquiv (i j : ι) : s.stateSpace i ≃ₗ[k] s.stateSpace j := by sorry`.

It has a real body at the pin. I checked that the following elaborates: the restriction of `s.map i j` to the two ranges (it lands in `stateSpace j` because `s.comp i j j` gives `map j j (map i j x) = map i j x`), with inverse the restriction of `s.map j i`, the two composites being the identity on the ranges by `s.comp i j i`, `s.comp j i j` and `cylinder_eq_self`, assembled with `LinearEquiv.ofLinearMap`. With that body `imageEquiv_apply` is `rfl`. The smallest change is to give the definition this body, or to drop the three declarations (see C01).

## C01 — Every statement of `Suggested.lean` follows in one line from the `comp` field, and none names an object the roadmap builds.

`cylinder_idempotent` is `LinearMap.congr_fun (s.comp i i i)`; `cylinder_eq_self` is the same after unpacking a range element; with the body of R04, `imageEquiv_apply` is `rfl` and `imageEquiv_trans` is `LinearMap.congr_fun (s.comp i j l)` after `ext` (all four checked on a copy of the file). They hold for any family of linear maps with the composition law (the zero family included, with zero state spaces), so they test nothing about Turaev–Viro theory and ask an implementer for nothing. If they are kept as a sanity check of the linear algebra behind §2.2, mark them so in the docstrings. The module docstring would then name the headline theorems that are not statable at the pins and the missing carrier of each: invariance of `TV_C(M)` (§1.2) and the gluing identity (§2.1) lack stratified skeletons in a 3-manifold and the cyclic multiplicity spaces; the symmetric monoidal functor and `V_C(S²) ≅ k` (§2.3) lack the bordism category. I found none of these carriers in the pinned Tau Ceti (which has `SphericalCategory` and `IsSplitSimpleFamily`, PL groupoids and triangulability).

## C02 — The Conventions fix a field k, while the source and the supplier work over a commutative ring.

Turaev–Virelizier §§2–9 take k a commutative ring, C a spherical fusion k-category with `dim(C)` invertible, and a TQFT valued in finitely generated projective k-modules (§9.1, §9.4); PivotalSpherical §§2.1 and 3.1–3.3, which this roadmap consumes, are stated over a commutative ring for this purpose. Over a ring the state space is the image of an idempotent on a free module, so projective and not "finite-dimensional". Either state the layers over a commutative ring with `D_C` invertible, with the field case as a Check, or say in the Conventions that the field is a chosen restriction and what the ring case would change.

## C03 — The `*Needs:*` line of §2.1 cites only the smooth collars and smooth gluing for a category of PL bordisms.

§2.1 builds "the category of oriented PL 3-bordisms" with composition by "geometric boundary gluing" and lists GeometricTopology §§1.1, 1.3. Those two sections are about smooth collars and gluing along a diffeomorphism. Gluing along a PL homeomorphism of boundaries with PL collars is in GeometricTopology §1.6, and the passage between PL and smooth 3-manifolds in §§11.2–11.3; both are cited in §0.2 but not here. Add them to the line, and say whether composition is formed in the PL category or smoothly after transport.

## C04 — "The reversed monoidal category" in §1.2 can be read as reversed tensor product or as reversed arrows.

The source states the orientation-reversal formula with the opposite category (arrows reversed, tensor product kept; §4.3 and the remark after Theorem 5.1, given there without proof). Mathlib's `MonoidalOpposite` is the other construction. The two are equivalent as pivotal categories through the duality functor, so the statement is true under both readings, but an implementer has to pick one carrier and one transported spherical structure: say which.

## N01 — Form of `Suggested.lean`.

The namespace is `TuraevViroStateSum` rather than `TauCetiRoadmap.TuraevViroStateSum`; the module docstring carries an author line and the words "prototype constructions" and "not completed ... verification", which describe a state of the work rather than the mathematics.

## N02 — The Summary names topics, not theorems.

A reader would be helped by two or three headline statements with their hypotheses in the Summary (invariance of `TV_C(M)` for a split spherical fusion category with `D_C ≠ 0`; the symmetric monoidal functor; `TV_C(S³) = D_C⁻¹`, `V_C(S²) ≅ k`).

## Questions for the author

- §1.1 asks for the comparison with the edge-coloured 6j-symbol state sum on the dual cellular skeleton. Turaev–Virelizier §6.3 asserts the equivalence without proof and with an orientation induced by a total order of the vertices; is a proof route intended beyond that sentence? I did not read Barrett–Westbury.
- §1.2's orientation-reversal formula is stated in the source with "one can show". Which argument is intended (mirror skeleton and the duality between the cyclic sets)?

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §0.1 cyclic sets, signs, pairing | source §2.3, §3.1; Vec over a non-abelian G, n = 3 | sign + for incoming, order from opposite orientation: matches §3.1. `Hom(𝟙,g⊗h⊗k)` = k, `Hom(𝟙,k⊗h⊗g)` = 0 when hg ≠ gh | Check on order reversal true | none |
| §0.1 loop value | one-vertex circle coloured i | `F_C(G)(coev) = ev∘coev = d_i` (source §3.2 example) | true | none |
| §0.2 primary moves | T1–T4 against source §7.1 | conditions agree: distinct endpoints, `D∩P⁽¹⁾={x}`, bubble ball meets P in D₋ | true | none |
| §0.2 move completeness | proof of Lemmas 7.1, 8.1 | imports Matveev 1.2.5 and Turaev–Viro 6.4.C | unowned input | R01 |
| §0.2 relative skeleton | Vec over ℤ/3, bivalent boundary vertex | dim 1 with compatible orientation, dim 0 with one disk reversed | definition incomplete | R02 |
| §1.1 state-sum formula | edge-free sphere in S³ | b = 2, χ = 2: `D⁻²Σd_i² = D⁻¹`; vertex normalisation would give `D` | true | none |
| §1.2 bubble move | region colour i, new disks k, l | `Σ d_k d_l N = d_i D` (Lemma 4.3, X = i, Y = 𝟙); χ(r) drops by 1, one more ball: net factor 1 | true | none |
| §1.2 Vec_k | D = 1, one colouring | every factor 1: TV = 1 | Check true | none |
| §1.2 S³, S¹×S² | source §6.3 skeletons | S³: `D⁻¹`. S¹×S²: 2 balls, disks k, l, annulus j (χ = 0): `D⁻²Σ d_k d_l N = D⁻²·D² = 1` | true | none |
| §2.1 normalisation and outgoing factor | one-loop sphere cylinder | c(P) = 4 collar components, no balls; factor `D²/d_j` then `Ω = d_j⁻¹ a_j⊗a_j` | matches source §9.3, §9.5 | none |
| §2.1 gluing identity | Lemma 9.2 | sum over colourings of a skeleton of the middle surface; G₀, G₂ arbitrary coloured graphs | true | none |
| §2.2 projector law | formula (14) | `p(G₀,G₂) = p(G₁,G₂)∘p(G₀,G₁)`; G₀=G₁=G₂ gives idempotence | true | none |
| §2.3 sphere blocks | `p_i^j(a_i)` | `d_i/(d_j D²) · d_i d_j D = d_i²/D`; `p(Σa_j) = Σa_j`; trace `Σd_i²/D = 1`; rank 1 | true | none |
| §2.3 connected sum | S³#S³, (S¹×S²)#S³, Vec | `D⁻¹ = D·D⁻¹·D⁻¹`; `1 = D·1·D⁻¹`; `1 = 1` | consistent | none |
| §2.3 trace identity | Σ = S², Vec | `TV(S²×S¹) = 1 = dim V(S²)`; Vec: 1 = 1 | consistent | none |
| `cylinder_idempotent`, `cylinder_eq_self` | one-term proofs; zero family; empty index | close from `s.comp i i i` | padding | C01 |
| `imageEquiv`, `_apply`, `_trans` | real body written and elaborated | body exists; `_apply` is `rfl`; `_trans` from `s.comp i j l` | sorry'd data | R04, C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | DiagrammaticCoherence §4.1 | yes | yes | planar rigid diagrams, rotation of a marked coupon |
| 0.1 | DiagrammaticCoherence §5.1 | yes | yes | pivotal reduction, two closures as left/right traces |
| 0.1 | PivotalSpherical §2.1 | yes | yes | scalar traces over a commutative ring |
| 0.1 | PivotalSpherical §§3.1–3.4 | yes | yes | composition pairing, dual bases, split simple families, field case |
| 0.2 | GeometricTopology §1.1 | yes | partly | smooth collars and the topological collar; no PL collar |
| 0.2 | GeometricTopology §1.3 | yes | partly | smooth gluing only |
| 0.2 | GeometricTopology §§1.6–1.7 | yes | yes | PL manifolds, PL gluing; smooth surfaces and Euler characteristic |
| 0.2 | GeometricTopology §§11.1–11.3 | yes | yes | realization, Moise, Cairns–Whitehead; no orientation (R03) |
| 1.2 | PivotalSpherical Layer 3 | yes | yes | completeness relation of §3.3 |
| 2.1 | GeometricTopology §§1.1, 1.3 | yes | partly | smooth only; PL gluing is §1.6 (C03) |
| 2.3 | GeometricTopology §1.4 | yes | yes | smooth connected sum, `TauCeti.ConnectedSum` |

- Source locators checked against the text: 7 sampled sections against Turaev–Virelizier (arXiv:1006.3501v5) §§2.1–2.4, 3.1–3.3, 4.1–4.2, 5.2, 6.1–6.3, 7.1, 7.4–7.6, 8.1, 9.1–9.5; EGNO §8.27.9 exists (printed p. 271).
- Library declarations opened at the pin: `TauCeti.SphericalCategory` (CategoryTheory/Monoidal/Pivotal/Spherical.lean), `IsSplitSimpleFamily` (CategoryTheory/Linear/SplitSimpleFamily.lean), `PLGroupoid`, `IsTriangulable`, `IsCollar`, `ConnectedSum`, Mathlib `LinearMap.IsProj`.
- Cross-roadmap citations resolved: 11 (table above), all on main.
- Dependency check: `depcheck: 38 roadmaps, 134 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with five `sorry` warnings and nothing else; the elaborated types of the 7 declarations keep their instance binders (the two flagged as dropped are false leads: the binders are in the elaborated type).
- No change outside the roadmap folder.
- Downstream use: invariance of `TV_C(M)`, 7 clauses: field k → Mathlib; split spherical fusion C with `D_C ≠ 0` → Tau Ceti `SphericalCategory`, PivotalSpherical §3.3; closed PL 3-manifold → GeometricTopology §§1.6, 11.2; orientation → no cited provider (R03); skeleton and moves → §0.2; connectivity → Matveev–Piergallini, no provider (R01); state sum and invariance → §§1.1–1.2.
- Downstream use: the symmetric monoidal functor, 5 clauses: bordism category → §2.1 with GeometricTopology §1.6; relative skeleton → §0.2 (orientation clause missing, R02); relative tensor and gluing → §2.1; `V_C(Σ)` → §2.2; functor laws → §2.3.

Overlap check: read CrossedModuleHomotopyStateSums, TuraevViroCentreComparison, ReshetikhinTuraevSurgeryInvariants, GradedCentresAndHQFTComparison, ModularFunctorsAndAnomalyReconstruction (open) and DiagrammaticCoherence, BraidedFusionAndModularData, PivotalSpherical (main); nothing shared: the open ones cite this roadmap's §§0.1–2.3 for skeletons, cylinders and the bordism category, and BraidedFusionAndModularData disclaims Turaev–Viro theory.

Source independence: 9 passages compared with 1 source, none shared (longest common run 3 words); largest share Turaev–Virelizier, 7 of 7 source lines; contents compared with Turaev–Virelizier §§2–9: independent (the geometry of §§6–8 is gathered in §0.2 before the state sums of §§5–6, §4 is left to the supplier; the remaining order is forced by the Needs lines).

Research link: The state sum of Turaev–Viro (1992) and Barrett–Westbury (1996) in the skeleton form of Turaev–Virelizier (2010), whose Theorems 11.1–11.2 compare it with Reshetikhin–Turaev theory of the Drinfeld centre; rests on the README's sources and on the source read.

## Not verifiable

- Barrett–Westbury, *Invariants of piecewise-linear 3-manifolds*: not read (the journal copy is not readable here); the README cites it for no locator.
- Matveev, Theorem 1.2.5, and Turaev–Viro, Corollary 6.4.C: not read; known here only through their use in Turaev–Virelizier §7.4 and §8.1.
- Whether AlgebraicTopology §6.3 states the induced boundary orientation: its opening was read, not the whole section.

## Source issues

- none

## For the human reviewers

- Scope/sources: every source line of the README points to one text, Turaev–Virelizier arXiv:1006.3501v5; the two theorems its move-completeness proofs import (Matveev; Turaev–Viro 1992) are not cited (R01).
- Not tested: Barrett–Westbury was not read by the author (the description says so) nor by this review.
