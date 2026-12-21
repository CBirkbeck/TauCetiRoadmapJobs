# Review of HyperbolizationOfHakenManifolds (pull request #7252 at 1c0c277)
**Verdict:** needs changes

**Summary.** Changes are needed: the general equivariant incompressible-surface assertion is false, and cannot supply the proposed invariant hierarchy. Other findings concern missing peripheral hypotheses, the compactification and dual-tree constructions, and false statements about rigid surfaces, conjugation, convex cores and a Seifert example. There are ten findings, one small correction and one format note. Several source checks, particularly Morgan's text and its arrangement, remain for human verification.

## R01 (P1) — An incompressible surface cannot always be chosen disjoint from all its translates.

The added assertion in §9.2, `TauCetiRoadmap/HyperbolizationOfHakenManifolds/README.md`, lines 1542–1547, cannot supply the invariant hierarchy used at lines 1575–1578. Take a finite regular Haken cover N → W of the Weeks manifold, with its free deck action H. Such a cover exists by Agol's virtual Haken theorem, Theorem 9.1 (arXiv:1204.2810v1); W is closed hyperbolic and non-Haken (Bridson–McReynolds–Reid–Spitler, *Absolute profinite rigidity and hyperbolic geometry*, §5.4, [arXiv:1811.04394v2](https://arxiv.org/abs/1811.04394v2)). If an incompressible surface S had every translate equal or disjoint, S/H_S would be an embedded incompressible surface in W. If one-sided, the boundary of its regular neighbourhood supplies a two-sided one. Either contradicts W being non-Haken.

Otal's Proposition 7.5, pp. 176–177, uses equivariant discs, spheres and tori; it does not assert this arbitrary-surface extension. Replace the extension with a valid equivariant result whose additional hypotheses hold in the application, and supply a conjugacy route at lines 1575–1578 that does not require the false assertion. The least-area exchange argument at lines 1560–1564 does not establish that its output remains essential of the required kind.

## R02 (P2) — Pleated realization also requires peripheral curves to have parabolic images.

The hypotheses of §0.5, README lines 338–342, allow maps for which no finite-area pleated representative exists. Map a once-punctured torus into a rank-two classical Schottky manifold by an isomorphism on F₂. The map is π₁-injective, the image group is geometrically finite of infinite covolume, and it has no parabolics at all. Thus it satisfies the stated exclusion of nonperipheral parabolics. But its peripheral commutator is loxodromic, with translation length L > 0. Peripheral loops arbitrarily far into a finite-area cusp have lengths tending to zero; a path-isometric representative would imply L ≤ 0.

Add the peripheral-to-parabolic hypothesis, or an equivalent type-preserving condition, to the realization assertion. Keep the existing exclusion of accidental parabolics. This counterexample uses the definitions and does not depend on access to Thurston's cited lecture notes.

## R03 (P1) — The projectivized translation-length map is not defined on the whole character variety.

The compactification in §3.3, README lines 800–804, is specified using a map that is undefined at allowed characters. The trivial representation belongs to SurfaceGroupCharacterVarieties §7.1's X(G), but ℓρ(g) = 0 for every g, so [ℓρ] has no point in projective space. Nontrivial representations fixing a point of hyperbolic space have the same problem. Moreover, for G = ℤ all positive translation lengths give the same projective length function, so this map cannot identify the original character variety with a subspace of that projective space.

State the Morgan–Shalen compactification as a space retaining X(G) with its topology and adjoining projective limiting length functions, using the actual compactification coordinates. Restrict assertions about [ℓρ] to their nonzero locus. The non-elementarity assumption on the sequence at line 792 does not restrict the separate assertion about all of X(G).

## R04 (P2) — The dual-tree construction must insert intervals at atomic leaves.

The literal leaf-space construction in §4.1, README lines 855–857, does not produce a real tree for a weighted closed curve. For μ = γ of weight one, collapsing complementary regions and individual lifted leaves leaves discrete jumps of transverse measure one; it does not supply points at every distance t ∈ (0,1) across a lifted γ. In particular it cannot give the unit-edge Bass–Serre real tree claimed in the Check at lines 864–865.

Specify the usual blow-up of each atomic leaf to a foliated strip of transverse width equal to its weight before taking the metric leaf space, or explicitly insert the corresponding edge intervals. Metric completion of the unexpanded discrete quotient alone does not insert these intervals.

## R05 (P2) — Bounded length must be included among the properties of the chosen compactification witnesses.

In §2.2, README lines 628–630, “then `ℓ_{X_i}(μ_i)` stays bounded” reads as a consequence of the preceding ratio condition, which is false. Let X_n = τγⁿX, L = ℓ_X(γ) > 0, and μ_n = nLγ. Then ℓ_Xn(ν)/i(μ_n,ν) → 1 whenever i(γ,ν) > 0, whereas ℓ_Xn(μ_n) = nL² → ∞. The section's own Check correctly rejects these witnesses for bounded length. Thurston, *Hyperbolic structures II*, Theorem 2.2 and the following paragraph, printed p. 8, explicitly distinguish the two conditions.

Write the characterization with existence of witnesses satisfying both the ratio limit and the bounded-length condition. This preserves the intended theorem and removes the false implication.

## R06 (P2) — Several norm and noncompactness claims overlook zero-dimensional Teichmüller spaces.

The allowed thrice-punctured sphere X has Q(X) = 0 and Teich(X) a point, as §1.1 already records. For its identity covering, the operator in §8.1 has norm 0 although the covering is amenable. Thus the equivalence at README lines 1398–1400 and the finite-cover norm-one Check at lines 1412–1413 are false without Q(X) ≠ 0. The product Checks at lines 1159–1160 and 1189–1190 also fail: QF(X) is a point and the skinning image has diameter 0, not an unbounded noncompact space. The “no contraction holds” Check at lines 1083–1085 fails for the same point space. Also, in §2.3, (0,0) satisfies the definition of binding vacuously on a pair of pants, while its complement is a thrice-punctured sphere, not one of the listed polygonal regions.

State the norm-zero case separately and impose positive complexity on those noncompactness/noncontraction examples and on the stated polygonal characterization of binding. The periodic-map Check in §9.3, lines 1640–1642, needs the same care: the order-six action on a genus-two surface with quotient S²(3,6,6) has a zero-dimensional fixed locus. A sufficient replacement is: “For identity monodromy on a closed genus-g surface, the fixed locus has real dimension 6g − 6, so the uniqueness argument does not apply.” This also avoids the unsupported assertion about a further finite group having no fixed point.

## R07 (P2) — Ahlfors finiteness is false with the roadmap's restricted meaning of finite type.

Section 0.2, README lines 253–255, applies to every torsion-free finitely generated Kleinian group, whereas Convention 6, lines 147–150, requires every finite-type component to have negative Euler characteristic. For Γ = 1 the conformal boundary is the sphere, χ = 2. For Γ generated by z ↦ 2z it is ℂ*/2^ℤ, a complex torus, χ = 0. Kent §1.3, printed pp. 9–10, explicitly assumes nonelementary groups before stating the cited version.

Preserve the general finiteness theorem by saying its components are compact Riemann surfaces with finitely many punctures, and reserve the negative-Euler-characteristic conclusion for the nonelementary case. Do not silently impose Convention 6 on the elementary examples.

## R08 (P2) — Complex conjugation need not reverse every compatible marking.

The orientation Check of §5.1, README lines 951–955, says the conjugate Kleinian manifold is homeomorphic to M “only by orientation-reversing homeomorphisms.” Take a Fuchsian representation with real matrices and M = S × [0,1]. Then ρ̄ = ρ, and the original orientation-preserving marking still works. Reflection in the interval gives the additional orientation-reversing self-map inducing the identity on π₁.

Say that conjugation supplies an orientation-reversing identification, while an orientation-preserving marking may also exist. Retain the final clause under its stated hypothesis excluding orientation-reversing self-homotopy-equivalences.

## R09 (P1) — A geometrically finite convex core need not be a three-manifold with the claimed topology.

The converse in §10.1, README lines 1719–1722, and the equivalent formulation of the headline in §11.4, lines 2100–2102, identify the truncated convex core itself with M. A Fuchsian group's convex core is its hyperbolic surface, of dimension two, whereas the compact pared manifold is a three-dimensional thickening. This also refutes the existential formulation in §11.4: take a compact pair of pants times [0,1], with its three vertical annuli parabolic. Its type-preserving geometrically finite structure is rigid and Fuchsian, so choosing a different structure does not repair the dimension mismatch.

Use a specified regular/thickened neighbourhood of the convex core with cusp truncations, or the compactified Kleinian manifold of §0.2, for the topological pair. Distinguish that three-dimensional object from C(N) itself in both passages.

## R10 (P2) — The proposed Euler-number-zero Seifert manifold over S²(2,3,7) does not exist.

The negative-control example in §11.5, README lines 2144–2147, cannot test the Seifert exclusion. With normalized invariants, e = −(b + β₁/2 + β₂/3 + β₃/7), where β₁ is odd. Hence −42e = 42b + 21β₁ + 14β₂ + 6β₃ is odd and cannot be zero, independently of the sign convention for e.

Use S²(3,6,6), already used in §0.8, with invariants b = −1, (3,2), (6,1), (6,1). Then e = 0 and χorb = −1/3; its degree-six horizontal surface has χ = −2. This supplies the intended atoroidal Haken Seifert example.

## Deferred findings

- D01 — stands.

## C01 — The native boundary-bearing Haken-surface predicate also admits discs.

Convention 2, README lines 103–105, cites `TauCeti.IsHakenSurfaceEmbedding` for the non-disc witness. Its definition in `TauCeti/Geometry/Manifold/Haken.lean`, line 74, accepts a surface when its boundary is nonempty or its fundamental group is infinite. Thus a properly embedded bicollared disc in a ball meets that predicate. Qualify the citation with the separate non-disc condition. The closed predicate actually used in `Suggested.lean` excludes this case and needs no change.

## N01 — Some source references still lack a theorem, section or page locator.

The Buser reference in §1.3, README line 552, and Sullivan reference in §7.3, lines 1264–1267, would benefit from exact locators; the bibliography alone does not locate the claims. This is the remaining part of the earlier locator note, not a claim that those sources fail to prove the results.

## Verified sound

The computations below are falsification controls, not proofs of all statements. “No contradiction” records only the displayed test. A source limitation remains a limitation even where its mathematical test passes.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions 2–3 | disc in ball; pants product | native disc predicate true; non-disc false; figure-eight cylinder essential | native comparison differs | C01 |
| 0.1 limit sets | trivial, cyclic loxodromic, rank-two parabolic | Λ = ∅, {0,∞}, {∞}; translation lengths 0, log 2, 0 | no contradiction | none |
| 0.1 conical definition | cyclic loxodromic; finite group | z/2ⁿ fixes ∞ and sends finite z to 0; finite orbits have no accumulation | no contradiction | none |
| 0.2 finiteness and truncation (sample) | Γ = 1; cyclic loxodromic; closed Fuchsian | χ conformal boundary = 2, 0, 2χ(S); truncated Fuchsian manifold S × I | negative-χ claim false | R07 |
| 0.3 limits | ℤ with generator of length 1/n | ε_n = n; algebraic limit trivial, not faithful | non-virtually-abelian restriction matters | none |
| 0.4 deformation | μ = kz/z̄, real k = 1/3 | a = 1; dilation changes 2 to 4; log 4 > 0 | no contradiction | none |
| 0.5 pleated realization (sample) | punctured torus → Schottky manifold | peripheral source lengths → 0; target commutator length L > 0 | impossible path isometry | R02 |
| 0.5 ends and tameness (sample) | punctured-torus Fuchsian; closed fibre group | two finite ends and one annular cusp; two degenerate ends, Λ = sphere | no contradiction | none |
| 0.6 covering | fibre subgroup in closed mapping torus | infinite index, finitely generated; two degenerate ends; base finite volume | exceptional fibred clause applies | none |
| 0.7 torus ends (sample, Lean) | k = 0; T² × ℝ; open solid torus | compact complement = N; two ends; one end with solid-torus compact core | no contradiction | none |
| 0.8 annuli and tori | Seifert invariants (−1;(3,2),(6,1),(6,1)) | e = 0; χorb = −1/3; horizontal χ = −2 | Haken does not imply non-Seifert | none |
| 1.1 Teichmüller spaces (sample) | (g,n) = (0,3), (1,1) | complex dimensions 0, 1; FN real dimensions 0, 2 | no contradiction | none |
| 1.2 differentials and metric (sample) | punctured torus; double pole; identity marking | dim Q = 1; integral ∫dr/r diverges; d_T(X,X) = 0 | no contradiction | none |
| 1.3 Mumford compactness (sample) | pinching and integer twists | systole → 0; twist classes in moduli all equal | no contradiction | none |
| 1.4 orbifolds | right-angled pentagon; triangle quotient | χorb = 1−5/4 = −1/4; triangle Teichmüller dimension 0 | no contradiction | none |
| 2.1 measured laminations | weight t on γ | i(tγ,ν) = t i(γ,ν); ℓ_X(tγ) = tℓ_Xγ | no contradiction | none |
| 2.2 compactification | X_n = τγⁿX; μ_n = nLγ | ratio → 1; ℓ_Xn μ_n = nL² → ∞ | last condition not automatic | R05 |
| 2.3 binding | filling α,β; pants with μ=ν=0 | filling sums positive; pants universal condition vacuous but complement has three punctures | rigid case breaks characterization | R06 |
| 2.4 classification (sample) | punctured-torus matrix [[2,1],[1,1]] | eigenvalues (3±√5)/2; stretch λ > 1, inverse λ⁻¹ | no contradiction | none |
| 2.5 mapping tori | identity; Dehn twist; pseudo-Anosov | identity gives π₁S × ℤ; twist fixes curve and yields torus; Anosov eigenvalues ≠ 1 | alternatives separated | none |
| 3.1 real-tree lengths | translations on ℝ; one-point tree | ℓ(n) = abs(n); all lengths 0 on point | projectivization excludes zero | none |
| 3.2 small actions | free simplicial F₂ action; surface dual action | arc stabilizers trivial or cyclic; tripod stabilizer trivial | no contradiction | none |
| 3.3 compactification | trivial character; ℤ loxodromics | zero vector has no projective class; all positive ℤ lengths proportional | map undefined/noninjective | R03 |
| 3.3 Schottky Check | fixed disjoint-endpoint axes, length n | rescaled generator lengths 1; bounded separation divided by n → 0 | repaired fixed-axis control | none |
| 3.4 divergence | Fuchsian twisting; cyclic shrinking control | normalized lengths → i(γ,·); cyclic ε_n = n, limit not faithful | no contradiction | none |
| 4.1 dual tree (sample) | single closed leaf of weight one | transverse jump 1; raw quotient lacks arbitrary t∈(0,1) | edge realization missing | R04 |
| 4.2 Skora (sample) | weighted separating curve | tree translation length = crossing number; peripheral length 0 | no contradiction; source unavailable | none |
| 4.3 lamination lengths | Fuchsian representation | ℓρ(tγ) = tℓ_Xγ; scaling is homogeneous | no contradiction | none |
| 5.1 deformation marking | real Fuchsian ρ | ρ̄ = ρ; original orientation-preserving marking survives | orientation Check false | R08 |
| 5.2 parametrization | Fuchsian diagonal; pants | (X,X̄) gives Fuchsian structure; pants parameter space one point | no contradiction | none |
| 5.3 Bers inequality (sample) | Fuchsian, ℓ_Xγ = L > 0 | ½(1/L+1/L) = 1/L; L < 2L | source and normalization agree | none |
| 5.4 combination | equal factors H; reflection counterexample | H *_H H = H; bad quotient C₂*C₂ infinite versus target quotient of order 4 | no contradiction | none |
| 5.5 skinning (sample) | S × I; pants; geodesic boundary point | factor exchange; pants operator norm 0; σ(X₀) = X̄₀ | directions agree; noncontraction exception | R06 |
| 6.1 relative tree obstruction | pants product; figure-eight cylinder | essential cylinder persists despite absence of essential embedded vertical simple-curve annuli | map-based acylindricity needed | none |
| 6.2 compactness (headline) | closed finite-volume case; pants product | AH has at most two points; QF(pants) has one point | product Check false | R06 |
| 6.3 bounded image (headline) | pants product; acylindrical boundary | pants image diameter 0; compact AH gives compact image | unbounded-product Check false | R06 |
| 7.1 double limit (headline) | opposite pseudo-Anosov iterates | limits [μu],[μs]; intersection with either positive for every nonzero λ | binding condition retained | none |
| 7.2 full measure (sample, headline, Lean) | finite Γ; cusped lattice | finite Λ = ∅ excludes hypothesis; lattice nonconical set countable, measure 0 | no contradiction | none |
| 7.3 rigidity (headline) | Λ = sphere; quasi-Fuchsian Λ | first Ω empty; second Ω has two discs supporting Beltrami data | whole-sphere hypothesis matters | none |
| 7.4 fibred hyperbolization (headline) | punctured-torus Anosov; identity | eigenvalues (3±√5)/2; identity gives Seifert product with ℤ² | no contradiction | none |
| 7.5 semi-bundles | interchange of two interval-bundle pieces | index-two cover is a mapping torus; volume quotient factor 1/2 | no contradiction | none |
| 8.1 Theta operator | identity cover of pants; finite cover with q≠0 | zero-space norm 0; otherwise Θπ*q = deg(π)q gives norm 1 | rigid case omitted | R06 |
| 8.2 coderivative | product skinning; rigid surface | factor exchange has norm 1 in positive dimension; zero operator norm 0 | normalization consistent | none |
| 8.3 contraction (sample, headline) | acylindrical double; periodic product | contraction c<1; product derivative norm 1 when dimension positive | interval-bundle exclusion matters | none |
| 9.1 gluing (headline) | all components products; one nonproduct component | first gives mapping torus/semi-bundle; product elimination leaves nonproduct problem | cases distinguished | none |
| 9.2 equivariant surfaces | regular Haken cover of Weeks | invariant surface would give Haken(W)=true; known Haken(W)=false | contradiction | R01 |
| 9.3 fixed locus | cyclic order-six genus-two action | quotient S²(3,6,6); Teichmüller dimension 3·0−3+3 = 0 | positivity Check false | R06 |
| 10.1 reflection angles | (2,2,7); three angles π/7 | first sum 8π/7>π; second 3π/7<π | signs distinguish spherical links | none |
| 10.1 convex core | Fuchsian S × I | dim C(N)=2; dim M=3 | claimed identification false | R09 |
| 10.2 Andreev | cube right angles; dodecahedron | cube prismatic 4-sum=2π, forbidden equality; dodecahedron vertex sum=3π/2 | necessary strictness retained | none |
| 10.3 circle patterns | three circles at ideal vertex | angle sum π; positive-radius finite vertex requires sum>π | equality belongs to ideal case | none |
| 10.4 mirrored gluing | no mirrors | Q=1; finite-cover gluing reduces to §9.1 | no contradiction | none |
| 11.1 hierarchy | genus-two handlebody; disc cuts | sum of squared genera 4→1→0 or 4→2→1→0 | displayed complexity controls agree | none |
| 11.2 fine patterns (sample) | corner π/2,π/2,π/7; original triple π/7 | sums 8π/7 and 3π/7; only blown-up corners spherical | arithmetic consistent; Morgan unread | none |
| 11.3 realization | triangulated sphere then vertex blow-ups | tetrahedral dual starts with 4 faces; adding four small triangles gives 8>5 | Andreev size exclusion met | none |
| 11.4 pared hyperbolization (sample, headline) | pants × I, three parabolic annuli | unique GF structure Fuchsian; convex core dimension 2 versus M dimension 3 | equivalent formulation false | R09 |
| 11.5 closed hyperbolization (headline, Lean) | torus bundle; corrected Seifert example | both contain ℤ²; corrected Seifert has e=0 and is excluded by hS | signatures retain exclusions | none |
| 11.5 Seifert Check | S²(2,3,7), arbitrary normalized invariants | −42e odd, therefore e≠0 | named example impossible | R10 |
| 11.6 torus boundary (headline, Lean) | open solid torus; T²×ℝ; k=0 | first two Seifert; k=0 compact contradicts noncompactness | no contradiction | none |
| 11.7 geodesic boundary (headline) | pants product; acylindrical double | pants figure-eight cylinder violates hypothesis; reflection fixes a totally geodesic surface | no contradiction | none |

Supplier citations in changed Needs clauses, resolved against main; a list in one cell retains every cited id. Each cited source file is `TauCetiRoadmap/<roadmap>/README.md`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | CoarseGeometryOfGroupsDictionary §§5.1, 5.2, 5.4 | yes, main | yes | convergence actions and conical points |
| 0.1 | KleinianGroups §§0.4, 1.1 | yes, main | yes | hyperbolic distance and discreteness |
| 0.4 | TeichmullerGeometry §7.4 | yes, main | yes | closed-surface input; finite-type extension stated here |
| 0.5 | GeometricTopology §7.3 | yes, main | yes | topological/rigidity input, not an equivariant hierarchy |
| 0.7 | GeometricTopology §§1.1, 8.5.1 | yes, main | yes | topological/rigidity input, not an equivariant hierarchy |
| 0.8 | GeometricTopology §§8.1, 8.3, 8.3.1, 8.4 | yes, main | yes | topological/rigidity input, not an equivariant hierarchy |
| 1.1 | ComplexCurveModuli §0.4 | yes, main | yes | punctured uniformization or cusp collars |
| 1.1 | MappingClassGroupsAndCanonicalRepresentations §2.3 | yes, main | yes | stable (g,n), including (0,3) |
| 1.1 | TeichmullerGeometry §§3.3, 7.1–7.3 | yes, main | yes | closed-surface input; finite-type extension stated here |
| 1.2 | MappingClassGroupsAndCanonicalRepresentations §2.3 | yes, main | yes | stable (g,n), including (0,3) |
| 1.2 | TeichmullerGeometry §§2.1–2.4, 7.4, 7.5 | yes, main | yes | closed-surface input; finite-type extension stated here |
| 1.3 | ComplexCurveModuli §6.2 | yes, main | yes | punctured uniformization or cusp collars |
| 1.3 | TeichmullerGeometry §§3.3, 7.1 | yes, main | yes | closed-surface input; finite-type extension stated here |
| 1.4 | TeichmullerGeometry §8.4 | yes, main | yes | closed-surface input; finite-type extension stated here |
| 1.4 | BallQuotientsAndComplexHyperbolicLattices §6.3 | yes, main | yes | characteristic-zero faithful linear representation |
| 2.1 | TeichmullerGeometry §8.1 | yes, main | yes | closed-surface input; finite-type extension stated here |
| 2.5 | GraphManifolds §3.4 | yes, main | yes | periodic mapping tori |
| 2.5 | GeometricTopology §§8.3, 8.4 | yes, main | yes | topological/rigidity input, not an equivariant hierarchy |
| 3.1 | FreeGroupsAndLimitGroups §§9.2, 9.3 | yes, main | yes | tree actions and Bass–Serre theory |
| 3.2 | FreeGroupsAndLimitGroups §§9.2, 9.3, 4.6 | yes, main | yes | tree actions and Bass–Serre theory |
| 3.3 | SurfaceGroupCharacterVarieties §7.1 | yes, main | yes | includes trivial characters: R03 |
| 3.3 | GeometricTopology §7.3 | yes, main | yes | topological/rigidity input, not an equivariant hierarchy |
| 5.1 | GeometricTopology §7.2 | yes, main | yes | topological/rigidity input, not an equivariant hierarchy |
| 5.2 | GeometricTopology §§7.3, 8.3.1 | yes, main | yes | topological/rigidity input, not an equivariant hierarchy |
| 5.2 | TeichmullerGeometry §7.4 | yes, main | yes | closed-surface input; finite-type extension stated here |
| 5.5 | BallQuotientsAndComplexHyperbolicLattices §6.3 | yes, main | yes | characteristic-zero faithful linear representation |
| 6.1 | GeometricTopology §8.1 | yes, main | yes | topological/rigidity input, not an equivariant hierarchy |
| 6.2 | GeometricTopology §7.3 | yes, main | yes | topological/rigidity input, not an equivariant hierarchy |
| 7.2 | BallQuotientsAndComplexHyperbolicLattices §6.3 | yes, main | yes | characteristic-zero faithful linear representation |
| 7.3 | TeichmullerGeometry §7.4 | yes, main | yes | closed-surface input; finite-type extension stated here |
| 7.4 | GeometricTopology §§8.3, 8.3.1 | yes, main | yes | topological/rigidity input, not an equivariant hierarchy |
| 7.5 | GeometricTopology §§7.3, 8.3, 8.3.1 | yes, main | yes | topological/rigidity input, not an equivariant hierarchy |
| 9.2 | GeometricTopology §§7.3, 8.3.1 | yes, main | ordinary relative Waldhausen only; not equivariance (R01) | topological/rigidity input, not an equivariant hierarchy |
| 9.3 | GeometricTopology §7.3 | yes, main | yes | topological/rigidity input, not an equivariant hierarchy |
| 10.1 | BallQuotientsAndComplexHyperbolicLattices §6.3 | yes, main | yes | characteristic-zero faithful linear representation |
| 10.1 | CATZeroSpaces §4.2 | yes, main | yes | fixed point theorem for the explicitly alternative route |
| 10.4 | FreeGroupsAndLimitGroups §§4.7, 4.9 | yes, main | yes | tree actions and Bass–Serre theory |
| 11.1 | GeometricTopology §8.3.1 | yes, main | yes | topological/rigidity input, not an equivariant hierarchy |
| 11.5 | GeometricTopology §§7.2, 11.2 | yes, main | yes | topological/rigidity input, not an equivariant hierarchy |
| 11.6 | GeometricTopology §§7.3, 11.2 | yes, main | yes | topological/rigidity input, not an equivariant hierarchy |

Earlier review, checked against this head:

- R01 — repaired: Layer 0 now states the missing inputs with their intended homes; §0.5 opens “These statements belong in TamenessAndTheCoveringTheorem”. Selberg is now BallQuotientsAndComplexHyperbolicLattices §6.3, with the faithful real representation in Convention 4.
- R02 — repaired: §1.1 says “is the Teichmüller space `T(g, n)` of MappingClassGroupsAndCanonicalRepresentations §2.3”; §1.3 starts “The collar lemma … is ComplexCurveModuli §6.2”; §2.5 uses `TauCeti.MappingTorus` and GraphManifolds §3.4; §9.2 attributes the whole-boundary disc and closed sphere forms to MinimalSurfacesInThreeManifolds §§6.4 and 6.6.
- C01 — repaired: Convention 3 says “Both definitions are those of CharacteristicSubmanifoldsOfThreeManifolds §1.5”, and preserves the map-based annulus condition.
- C02 — repaired: §3.3 now says “two fixed axes with four distinct endpoints, independent of n”.
- C03 — partly repaired: §9.2 adds “a two-sided incompressible surface other than a sphere or a disc”; this closes the textual gap with a false general assertion, addressed in R01 here.
- C04 — not repaired: deferred (D01).
- N01 — partly repaired: §3.1 has Culler–Morgan Theorems 3.7 and 4.5; §3.2 has Bestvina–Feighn Theorem 9.5; §5.4 has Maskit VII.C.2 and VII.E.5. Bibliography-only references remain as N01 here; inaccessible texts were not certified.
- Earlier question about arc stabilizers — repaired: §3.2 says “the full subgroup fixing the arc pointwise”.

Headline inventory: the closed Haken theorem and its no-ℤ² equivalence (§11.5); torus-boundary hyperbolization (§11.6); pared hyperbolization (§11.4); totally geodesic boundary (§11.7); fibred hyperbolization (§7.4); compactness (§6.2), bounded image (§6.3), double limits (§7.1), full measure and rigidity (§§7.2–7.3), contraction (§8.3), and gluing (§9.1). The four native Lean statements are the two closed forms, torus ends, and full measure. The module docstring identifies the unavailable carriers for the others; no substitute statements or sorry-defined data are present.

Downstream use: closed Haken hyperbolization and its no-ℤ² form (§11.5), 8 clauses: smooth boundaryless three-manifold → native Euclidean chart and IsManifold; closed → CompactSpace; connected → ConnectedSpace; oriented → Orientable; Haken → native closed Haken predicate and §0.8; atoroidal/non-Seifert or no ℤ² → native predicates/explicit subgroup equivalences; complete curvature −1 metric → native IsHyperbolic; uniqueness → GeometricTopology §7.2. The two Lean statements retain all these existence hypotheses; uniqueness is supplied separately.

Downstream use: torus-boundary hyperbolization (§11.6), 7 clauses: smooth connected oriented three-manifold → explicit Lean instances; finitely many product ends → HasTorusEnds/§0.7; nonempty boundary → noncompactness together with §0.7; irreducible → IsSphereBoundsBall; atoroidal → IsAtoroidal and GeometricTopology §8.5.1; non-Seifert → ¬IsSeifertFibered; finite-volume complete hyperbolic metric → IsFiniteVolumeHyperbolic. The elaborated signature contains the second-countability hypothesis and all seven clauses.

Downstream use: pared hyperbolization (§11.4), 6 clauses: compact oriented irreducible M → Conventions 1–3; specified annuli/tori P → Convention 3; peripheral abelian and cylinder conditions → Convention 3/§0.8; Haken witness → Convention 2/§11.1; GF structure with precisely P parabolic → §§5.1 and 11.3; topological realization of the pair → §§0.2 and 10.1. R09 corrects the last clause's identification with the unthickened convex core. Native pared and boundary-Kleinian carriers are absent at the pins, as the Lean docstring says.

- 15 seeded sections examined; 21 passages compared with seven readable roadmap sources. Direct checks include Thurston II Proposition 1.3, Theorem 2.2, Propositions 2.3–2.4, Theorems 2.5, 4.1, 0.1; Thurston I §7/Theorem 7.1; Kent §§1.3–1.4 and Theorems 4, 5, 41, 42; Canary Theorem 7.1, Corollaries 7.3–7.4 and §8; Calegari–Gabai §7; Otal Proposition 7.5, Facts 7.8–7.9 and 8.1; Roeder–Hubbard–Dunbar Theorem 1.4 and Proposition 1.5.
- 10 native predicates/structures opened: `TauCeti/Geometry/Manifold/Haken.lean:74,183,204`, `TauCeti/Geometry/Manifold/Irreducible.lean:44`, `TauCeti/LowDimTopology/JSJDecomposition.lean:100,140`, `TauCeti/LowDimTopology/SeifertFibration.lean:256`, and the hyperbolic metric/finite-volume definitions in `TauCeti/Geometry/Manifold/Riemannian/Hyperbolic.lean:51,70` and `TauCeti/Geometry/Manifold/Riemannian/Hyperbolic/FiniteVolume.lean:97`. Completeness concerns the metric's own Riemannian distance; finite volume uses its Borel Riemannian measure.
- 40 Needs citation groups resolved, covering 38 distinct supplier sections; no upward or cyclic edge. Ownership search used the roadmap service across main/open heads and pinned object searches, not just declaration names.
- 7 elaborated `#check @name` signatures compared with the README; no missing binders. Four one-tactic `rfl`, `simp` and `infer_instance` probes leave all four theorem goals unsolved; no padding identified.
- Target file elaborates successfully with precisely four `sorry` warnings. The supplied targeted build and automatic substance/form checks pass; the broad Mathlib import is not a finding.
- Dependency output: `depcheck: 55 roadmaps, 191 edges, 0 problem(s)`.
- Section output: `sections: 0 finding(s) against c41578b4ba04 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- New folder at the merge base; no prior layer record removed, no fingerprint change and no changes outside this roadmap. Title and description match the addition, its Layer 0 ownership arrangement and its Lean headlines.

Overlap check: read TamenessAndTheCoveringTheorem (#7244), CharacteristicSubmanifoldsOfThreeManifolds (#7202), GeometrizationAndItsConsequences (#7213), GeometricallyFiniteKleinianGroups (#7236), SurfaceSubgroupsOfHyperbolicThreeManifolds (#7242), TeichmullerGeometry, GeometricTopology and DehnSurgeryIntersectionGraphs. The first, second and fourth own respectively ends/coverings, characteristic submanifolds/pared topology, and geometric finiteness; the local Layer 0 forms explicitly name those homes under the permitted rule for open suppliers. Geometrization owns the Ricci-flow hyperbolization statements, this roadmap the classical Haken proof; torus ends are attributed there. TeichmullerGeometry owns the closed-surface input, GeometricTopology the topology/rigidity input. SurfaceSubgroups shares Kleinian background, attributed to GeometricallyFiniteKleinianGroups; its surface-existence/counting targets are distinct. DehnSurgeryIntersectionGraphs owns surgery combinatorics, no shared target. No duplicate folder, dropped cited id or conflicting modification was found.

## Not verifiable

- Morgan, *On Thurston's uniformization theorem for three-dimensional manifolds*: no readable text returned by the permitted service; §§11.2 and 11.4, the alleged corrections to Lemma 16.1 and the source's contents/arrangement remain uncertified.
- Thurston's lecture notes: the service's bibliographic request failed; the sampled Marden/pleated-surface locators, orbifold and circle-pattern locators were not checked against those notes in this round.
- McMullen, *Iteration on Teichmüller space*: the DOI request did not yield readable text; §1.2's p. 428 and §8.3's exact contraction constants and numbered locators remain uncertified. Otal's fixed-point theorem corroborates only the stated non-interval-bundle setting.
- McMullen's amenability theorem and 1992 survey; Gardiner; Buser; Skora: no readable copy obtained through the service. In particular the seeded §4.2 theorem numbers and §1.3's Buser support remain uncertified.
- Sullivan's 1981 article: publisher landing page did not yield legal readable text; the exact conical full-measure route in §7.2 and rigidity in §7.3 were not source-certified. Canary verifies the strong-parabolicity input.
- Otal's fibred-manifold monograph, Maskit, Culler–Morgan, Bestvina–Feighn, and the equivariant-conjugacy papers were not text-certified in this round. The report does not treat the absence of a readable source as a finding.

Automatic checks set aside as false positives: the citation scanner treats McMullen §6, a section of a cited source, as a missing roadmap.

## Source issues

- **Misprint** in Canary, *Marden's tameness conjecture: history and applications*, arXiv:1008.0118, at Theorem 7.1, printed p. 11: the source says a superharmonic function has div(grad h) ≥ 0; it should be div(grad h) ≤ 0, consistent with the following volume-nondecreasing negative-gradient flow; affects a stated result.
- **Error** in the same source at the paragraph between Corollaries 7.3 and 7.4, printed p. 12: the source says ergodicity is equivalent to existence of a positive Green function; it should be nonexistence of such a Green function; affects nothing.

Source independence: 21 passages compared with seven readable sources; no non-forced wording reuse identified. Largest share: Morgan, 16 of 115 source-to-section reference groups across the 54 numbered sections (multiple locators to one source within a section counted once). Its text and table of contents were unavailable. The inspected branches combine Thurston II, Kent, Otal and McMullen-related inputs; §§7.1, 8.3, 9.1, 10.4 and 11.3 record the dependencies forcing their order. Overall independence from Morgan's arrangement remains unverified.

Research link: Morgan (1984) and Otal (1998) place the Haken theorem in three-manifold geometrization; Thurston's fibred theorem supplies the other branch. Kent (2010), §1.4 and Theorem 41, develops the skinning-map theory used here. These links rest on the sources read, not on the PR's claimed motivation.

Scope evidence: the targets are geometric-topology theorems, not physical models or computational procedures. None of the cited mathematical manuscripts is by kim-em/Kim Morrison. The sources place them in geometrization and Kleinian deformation theory; the lowest layer directly uses native PSL actions, Haken predicates and hyperbolic metrics. The additions repair the same published Haken route.

Scope: mainstream mathematics — geometric topology. Headline sources: Morgan (Academic Press, 1984); Otal (International Press, 1998; SMF/AMS, 2001); Thurston (Annals 124, 1986); McMullen (Inventiones 99, 1990); Kent (Duke 151, 2010); Sullivan (Princeton, 1981). Venues checked in the sources and their bibliographies.

## For the human reviewers

- Morgan's text and contents were unavailable. The fine-pattern corrections in README §11.2 and independence from Morgan's arrangement need checking against the book before final approval.
- Several sampled original locators remain uncertified, especially Skora, McMullen and Thurston's lecture notes; the mathematical counterexamples above do not resolve those source checks.
