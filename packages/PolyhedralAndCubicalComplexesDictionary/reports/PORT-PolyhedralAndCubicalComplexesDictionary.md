# PORT-PolyhedralAndCubicalComplexesDictionary

- Branch: `roadmap/polyhedral-and-cubical-complexes-dictionary`
- Head commit: `7cbd2466c` ("PolyhedralAndCubicalComplexesDictionary: roadmap (README, Suggested.lean, metadata)"), on top of the worker's `a1b62396e` (the supplier addition AlgebraicTopology §1.7), on top of `a253abd07`.
- Folder: `TauCetiRoadmap/PolyhedralAndCubicalComplexesDictionary/{README.md,Suggested.lean,metadata.toml}`; nothing else changed by this commit.

## Checks

Build (`lake build TauCetiRoadmap.PolyhedralAndCubicalComplexesDictionary.Suggested`), last line:

    Build completed successfully (3380 jobs).

Warnings: 0. The file declares nothing, so there is no `sorry` and no warning of any kind.

Gate (`gate … PolyhedralAndCubicalComplexesDictionary --base origin/main --supplier-gaps add`), after the commit:

    gate PolyhedralAndCubicalComplexesDictionary: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK

(Before the commit the only failure was `dirty=1`, the untracked folder.)

Dependency check (`gate --depcheck … --movable`), output in full:

    depcheck: 29 roadmaps, 119 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line.

Citation resolver (`roadmaps resolve` on the ported README, against main 115b13f and 316 open heads): no cross-roadmap citation and no Lean name found nowhere.

## Draft pull request body

Adds the roadmap PolyhedralAndCubicalComplexesDictionary, a dictionary of the polyhedral and cubical vocabulary that recent papers on strict hyperbolization, one-relator groups, fixed points of random groups, min–max theory and torsion invariants use to state their theorems. It defines model spaces of every constant curvature and complexes of convex cells glued by isometries, at full generality: any curvature, arbitrary index types, cells glued to themselves. On these it builds the weak topology, the string pseudometric and the CW structure, then complexes of simplices with barycentric subdivision, flag and clique complexes, cube complexes with their vertex links, combinatorial maps and immersions (of graphs, polygonal complexes and cube complexes), nonpositively curved and CAT(0) cube complexes, the ℓ¹, ℓ² and combinatorial metrics, property FW_n, hyperplanes and their pathologies, right-angled Artin groups, Salvetti complexes, and special cube complexes and groups. Its headline statements are these. The string pseudometric of every such complex makes it a length space. Barycentric subdivision preserves space, topology and metric, and two subdivisions make a complex simplicial, so the weak topology is Hausdorff and the open cells form a CW structure. The Salvetti complex of every simple graph is a nonpositively curved special cube complex whose fundamental group is the right-angled Artin group. On the vertices of a cube complex the ℓ¹ string pseudometric is the combinatorial distance, and d₂ ≤ d₁ ≤ √n·d₂ in dimension at most n. Property FW_(n+1) implies FW_n. Neither Mathlib nor Tau Ceti has a polyhedral or cube complex at the pins, so `Suggested.lean` states none of these and says why. The roadmap does not cover the metric theory (Bridson's theorem, Gromov's link condition, CAT(0) geometry): that theory would rest on this dictionary and on CATZeroSpaces. The fundamental group of a space with 2-cells attached along arbitrary loops, which the Salvetti computation needs, is added to AlgebraicTopology as §1.7 in this pull request.

## Roadmaps this one depends on that are still pull requests

- LengthSpacesAndPointedLimitsDictionary (§2.1 `Rescaled`, §3.1 `AngleSphere`, used in 1.1; §§4.1–4.2, compared in 3.1 and in two Checks of 2.2). It is the line directly before this roadmap in the merge order. Cited sections checked at its open head (see the table below).

CoarseGeometryOfGroupsDictionary, also an open pull request and later in the merge order, is named once, under "Not treated here" in Scope and ownership, as the place of Gromov hyperbolicity. It is not a supplier: no *Needs:* line, contract or Dependencies paragraph names it, and the dependency check reports no edge problem.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already met the Lean form. It has one module docstring that names each headline and the missing carrier, the namespace, no declarations, no `sorry`, no `set_option`, and two Mathlib imports. I kept it byte for byte. I checked again whether some headline is statable at the pins. Every one needs M_κ-polyhedral complexes or cube complexes (quotient, faces, canonical isometries, and for most of them links, hyperplanes or string pseudometrics). At the pin, Tau Ceti has only the chain-level "cube complexes" of Khovanov and Heegaard Floer homology and `TauCeti.FinitePolyhedralComplex` (finitely many rational polyhedra in one space, no self-gluing). Neither library has right-angled Artin groups, Salvetti complexes, flag or clique complexes, or property FW/FA (searched). The π₁(S_Γ) ≅ A_Γ part alone could only be stated on an ad hoc quotient space standing in for the roadmap's cube complex. The Lean form forbids such a stand-in, so nothing is added. There are no declarations, so there is no `#check @name` comparison for this roadmap's own names. Instead I elaborated, in a temporary copy of the module (since reverted), `#check @name` for all 99 Mathlib and Tau Ceti names the README backticks. All 99 elaborate at the pins (Mathlib `9a422c5`, Tau Ceti `f98bd9c`). The types I compared with the README's use: `TauCeti.riemannianEDist_sphere` (needs `n ≠ 0`, finrank n + 1), `TauCeti.ripsComplex` (faces nonempty with pairwise distance ≤ 2r), `TauCeti.SerreGraph.dist` (0 when no path), `AbstractSimplicialComplex.realizationCWComplex` (`[LinearOrder ι]`), `TauCeti.exists_homotopicRel_skeletonLT_finrank` (`[T2Space X]`), `TauCeti.SerreGraph.Hom.isReduced_mapPath_iff` (injective on darts with a common source), `TauCeti.WedgeSum.circleFundamentalGroupMulEquiv_expLoop` (the i-th `Circle.expLoop` goes to `FreeGroup.of i`), `TauCeti.TwoCellAttachment.inclHomeomorphOfIsEmpty` (`[IsEmpty ι]`). Each agrees with what the README and its contracts say. The other roadmaps' names (`Rescaled`, `AngleSphere`, `hyperboloid`, `hyperbolicDist`) were read in their own `Suggested.lean` files.

## Supplier replacements and duplication removals

- Supplier replacements: none needed. Every supplier contract was checked: AlgebraicTopology §1.7 (on the branch's base commit, as the worker applied it), SpecialFunctionsRankOneSymmetricSpaces 2.1 on main, LengthSpacesAndPointedLimitsDictionary 2.1, 3.1, 4.1 and 4.2 at its open head.
- Duplication removals: none. The sweep by object (cube complexes, cubical complexes, M_κ-polyhedral complexes, Salvetti complexes, right-angled Artin groups, flag and clique complexes, property FW, midcubes and hyperplanes, special and virtually special, string pseudometric, Stallings graphs and immersions, polygonal complexes, barycentric subdivision, vertex links) covered every roadmap on main and every open roadmap pull request (`roadmaps grep`, open heads included). It found no second owner. The near misses are different objects. Khovanov, Heegaard Floer and ColemanIntegration have chain-level cube complexes. ReductiveGroups has the Salvetti complex of a reflection arrangement (already under "Compared, not consumed"). ArithmeticKTheory and SurfaceTopology have flag complexes of subspaces and of generalized maps. ConeComplexesAndSubdivisions, ScatteringDiagrams and InjectiveMetricSpacesAndTightSpans have rational polyhedral complexes in one vector space. FreeGroupsAndLimitGroups has polygonal complexes and Stallings graphs, which the roadmap takes from Tau Ceti. CoarseGeometryOfGroupsDictionary (open) says explicitly that this roadmap owns cube complexes. GeometricTopology states Agol's theorems (7.4) and leaves special cube complexes to later roadmaps. ClassifyingSpaces mentions a right-angled Artin group only as a consumer's model. Nothing was ceded to another roadmap, so "Scope and ownership" needed no new deferral.
- Ownership against open pull requests was checked through the tool's open heads (316 at index time) and the sibling checkouts named in the brief.
- Library near-matches: the brief's `library-matches.md` lists nothing (no declaration). The pinned Tau Ceti has the hyperboloid radial projection `TauCeti.hyperboloidNormalize` (`TauCeti/Geometry/Hyperbolic/Hyperboloid/Basic.lean`). That is the normalisation 1.2 uses for κ < 0, but on ℝ × E rather than the supplier's ℝⁿ⁺¹ model. I added it to "Compared, not consumed" next to `TauCeti.hyperboloid`, not as a supplier.

## Edits made in the port, and fixes an upstream reviewer would ask for

1. Accepted review C01 (small correction), applied. The sixth and seventh Checks of 9.2 said "the kernel" with no map in 9.2. Each now opens "For the statement of AlgebraicTopology §1.7" and names "the kernel of π₁(X, x) → π₁(Y, x)", with X and Y introduced.
2. Accepted review C02 and N01 were already applied in the package (1.1 cites LR24, §2.1, p. 12; 3.4 cites HW08 pp. 4 and 6–7). N02 concerns `sources.toml`, which is not ported. N03 concerns the route of AlgebraicTopology §1.7: see Unresolved.
3. Summary, *Cubical metrics*: "ℓ¹ string metric" and "ℓ² and ℓ¹ string metrics" became "string pseudometric(s)". 7.3 states only that d₁ and d₂ are extended pseudometrics. The Summary's wording claimed positivity, which the roadmap does not prove.
4. Summary, the neighbours paragraph. It listed about twenty Mathlib and Tau Ceti carriers and said the metric theory "is owned by no roadmap", which is an inventory plus ownership bookkeeping. The overview shape excludes both, and Scope and ownership already says "No roadmap owns them". The paragraph now names the library areas in one sentence and three supplier roadmaps with one clause each, and keeps the CATZeroSpaces sentence. It adds no claim.
5. Summary, *Salvetti complexes*: the sentence on attaching 2-cells no longer repeats the supplier's name (the paragraph after it now names AlgebraicTopology). It states the fact precisely: the new fundamental group is the quotient by the normal closure of the classes of the loops.
6. Layer guide paragraph rewrapped (one line ran to 121 characters).
7. Downstream consumers: "A future roadmap on special cube complexes" became "A roadmap on special cube complexes" (timeless wording).
8. Scope and ownership, "Compared, not consumed": the `TauCeti.hyperboloidNormalize` clause above.

## Adversarial mathematics pass

Values computed by me on the ported text. One row per statement; the Checks are evaluated against the statement of their section.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, model-space witness | e₁, e₂ in M_1¹ and M_4¹; (0,1) at (1,0) ∈ ℍ¹ | arccos 0 = π/2; ·4^(−1/2) = π/4; [(1,0),(0,1)] = 0, [v,v] = −1, length 1 for −[·,·] | holds | none |
| 1.1 dilation ratio √(κ/κ′) | κ = 1 → κ′ = 4; κ = −1 → κ′ = −4 | d_4 = d_1/2 = √(1/4)·d_1; d_(−4) = d_(−1)/2 = √((−1)/(−4))·d_(−1) | holds | none |
| 1.1 diameter, n = 0 | κ = 1, 4, 0, −1 | {±1} at π/√κ = π, π/2; one point; ℍ⁰ = {x₀ = 1}, one point | holds | none |
| 1.1 agreement with `riemannianEDist_sphere` | E = ℝⁿ⁺¹, finrank n + 1, n ≥ 1 | the pin's statement needs n ≠ 0 and gives the angle; n = 0 excluded in the text | holds | none |
| 1.1 Checks | (cosh t, sinh t) vs (1,0) at κ = −1, −4 | arcosh(cosh t) = \|t\|; \|t\|/2 | holds | none |
| 1.2 cell condition κ > 0 | ball of radius D_κ/2 about u | κ^(−1/2) arccos⟨u,s⟩ < π/(2√κ) ⟺ ⟨u,s⟩ > 0 | equivalent as stated | none |
| 1.2 Checks | octant; e₁, −e₁; three points on an arc, θ < π/2; right triangle | 3 + 3 + 1 = 7 faces; d(c,e₁) + d(c,−e₁) = π; hull of three coplanar points normalises to the arc from angle 0 to 2θ < π; vertex (0,0) is the only one opposite √2, so 2 isometries | holds | none |
| 2.1 generated relations satisfy (b); canonical h unique | torus; folded edge | restrictions of generators to the face whose relint contains the point compose to h; g = h′⁻¹h with p∘g = p is id on relint by (a); flip fixes 1/2 and pairs t, 1 − t: (b) holds, (a) fails | holds | none |
| 2.1 Checks | ∂[0,1]³; two triangles on two edges at a; `FinitePolyhedralComplex` | 6, 12, 8 cells; within one triangle no two points identified (regular), cells meet in [a,b] ∪ [a,c], not a face; relints of two cells meet only when the cells are equal, `inter_face` is strictness | holds | none |
| 2.2 length structure (headline) | edges 1/n; ∂square; torus; fan; ray 2^(−n) | inf 1/n = 0; 2 not √2; √2/2 and 1/2 (nearest lattice point in ℝ²); U contains no ball about the vertex; Σ_(k=m)^(n−1) 2^(−k) = 2^(1−m) − 2^(1−n), a point of [v_k, v_(k+1)] is ≥ d(v_(k+1), v_(k+2)) = 2^(−k−1) from v_n, n ≥ k + 2 | holds | none |
| 3.1 simplicial ⟺ strict | one-vertex circle; 2-vertex circle; cyclic triangle | p not injective on vertices; two edges with vertex set {a, b}; orders force v₀ < v₁ < v₂ < v₀ | holds | none |
| 3.1 two-triangle torus | Euler characteristic | 1 − 3 + 2 = 0 | holds | none |
| 3.2 L′ simplicial when simplices have distinct vertices (headline) | chains F_i ⊂ C_λ, F′_i ⊂ C_μ with p(F_i) = p(F′_i) | canonical h : F_k → F′_k sends F_i to a face with the image of F′_i; distinct vertices make faces with one image equal, so h(F_i) = F′_i | holds | none |
| 3.2 Checks | subdivided triangle; one-vertex circle | 7 − 12 + 6 = 1; K′: 2 vertices, 2 parallel edges; K″: 4-cycle; vertex to midpoint 1/2 | holds | none |
| 3.3 Hausdorff and CW (headline) | torus; ∂cube; fan | 1, 2, 1 cells; 8 − 12 + 6 = 2; each closed edge compact, the union not | holds | none |
| 3.4 flag, full, Rips | ∂Δ²; 4-cycle; r ≥ 0, r < 0 | 3 pairwise joined vertices, no face; {a, c} full, {ab, c} misses bc; `ripsComplex`: σ nonempty with d ≤ 2r, singletons need 0 ≤ 2r | holds | none |
| 4.1 products, homeomorphism for finite Y | (⊔C_λ) × (⊔C_μ) → X × Y | id × q_Y quotient (⊔C_λ locally compact), q_X × id_Y quotient (Y compact Hausdorff by 3.3) | holds | none |
| 4.1 Checks | torus graph; diagonal | rose with 2 petals, 4 darts; √2 and 2√2 | holds | none |
| 4.2 counts | I(2,1); I(1,0) | C(2,0)·4² = 16, C(2,1)·3·4 = 24, C(2,2)·9 = 9, χ = 1; 2 vertices, 1 edge | holds | none |
| 4.2 nearest vertex, no ties | x = a·3^(−(k+i)) | tie ⟺ 2a = (2b+1)·3^(i−j): even = odd | holds | none |
| 4.2 Checks n(1,0), n(2,0) | 1/3, 2/3, 4/9, 5/9 | 1/3 → 0, 2/3 → 1; 4/9 → 1/3 → 0 and 4/9 → 0; 5/9 → 2/3 → 1 and 5/9 → 1 | holds | none |
| 5.1 links, κ ≠ 0 | arc e₁ to (e₁+e₂)/√2; hyperbolic segment and triangle | (e₁+e₂)/√2 − e₁/√2 = e₂/√2 ∈ T ∩ ℝe₂, one point; T ∩ N = ℝ≥0(0,1), [v,v] = −1, dim 1 − 0 − 1 = 0; projections (0,1,0), (0,cos θ, sin θ), arc of length θ | holds | none |
| 5.2 vertex links | torus; Klein square; two squares on two edges | corners a–b, ā–b, ā–b̄, a–b̄: 4-cycle; a–b, ā–b, a–b̄, ā–b̄: 4-cycle a, b, ā, b̄; bigon of length π, not simplicial | holds | none |
| 6.1 immersions, coverings | 2-cycle over the 1-rose; segment | 2 darts ↦ {a, ā} at each vertex: covering of degree 2; ends have 1 dart of 2 | holds | none |
| 6.2 Checks | 2-gon over 1-gon; wedge of two 1-gons; two faces on one boundary | germs e₁, ē₂ ↦ a, ā, one corner ↦ one corner, d = 2; 4 germs ↦ 2, one side per edge; two sides along each edge ↦ one | holds | none |
| 6.3 Checks | ∂square → square; tiling → torus; Aut(square) | edge onto edge face, germs not joined in source, joined in target; links 4-cycle ↦ 4-cycle; order 8 | holds | none |
| 7.1 nonpositive curvature | product of graphs; ∂cube; two squares on two edges | link K_(m,n), no triangle; empty triangle; bigon | holds | none |
| 7.2 CAT(0) Checks | [0,1]^n incl. n = 0; one-edge loop; torus | convex; π₁ = ℤ; product of two circles, `simplyConnectedSpace_prod_iff` | holds | none |
| 7.3 d₂ ≤ d₁ ≤ √n·d₂ (headline) | n = 0, two 0-cubes; n ≥ 1 | d₁ = ∞, √0·∞ = 0 in ℝ≥0∞: fails, excluded; ‖v‖₂ ≤ ‖v‖₁ ≤ √k‖v‖₂, √n·∞ = ∞ | holds for n ≥ 1 | Summary wording "pseudometric" |
| 7.3 Checks | tiling (0,0),(1,1); chain of cubes; I(m,k) | √2, 2; d₁ = n, d₂ = √n via the isometric embedding of every cube in ℓ¹/ℓ²; 3^k·Σ\|xᵢ − yᵢ\| | holds | none |
| 7.4 FW_(n+1) ⇒ FW_n (headline) | n = 0; X × [0,1]^(n−m); ℤ on the line; ℤ/2 on [0,1] | 0-dim connected = point; dimension m + (n − m), CAT(0) by 7.2, trivial on the factor; no fixed point; midpoint only | holds | none |
| 8.1 hyperplanes | torus; [0,1]³; one square | H of a = {x₁ = 1/2}, circle with 1 vertex, 1 edge; the annulus sends both boundary circles onto b; 3 midsquares; opposite edges 1 hyperplane, adjacent 2 | holds | none |
| 8.2 Klein square | bottom a →, top read (1,1)→(0,1) is a, so top → is ā | a ∥ ā one-sided, a, ā not joined in the link: direct; left ↑ b, right ↑ b: b ∥ b, (v; b, b̄) indirect | holds | none |
| 8.2 Möbius band | (0,y) ~ (1,1−y) | u = (0,0) = (1,1), w = (0,1) = (1,0); links b–s–t̄ and b̄–s̄–t; left ↑ s, right ↑ s̄: one-sided; s one germ per vertex; walls {b,t}, {b̄,t̄}; (u; b, t̄) indirect; s adjacent to b, t̄ and s̄ to b̄, t | holds | none |
| 9.1 Artin–Tits | entry 2 | s t (t s)⁻¹ = s t s⁻¹ t⁻¹ = ⁅s, t⁆ | holds | none |
| 9.2 π₁(S_Γ) (headline) | square of {s,t}, s < t | loop s ⬝ t ⬝ s⁻¹ ⬝ t⁻¹ has class t⁻¹s⁻¹ts (`mul_def`); (ts)⁻¹(tst⁻¹s⁻¹)(ts) = t⁻¹s⁻¹ts | holds | none |
| 9.2 Checks of §1.7 | RP²; wedge a, b with loop a; no loops; {x, y} with constant loop | 2ℤ, ℤ/2; b a b⁻¹ ∈ normal closure, ∉ ⟨a⟩; normalClosure ∅ = ⊥; sphere ⊔ point, both groups trivial | holds | C01 wording |
| 9.3 S_Γ special | links; walls | s⁺, s⁻ not joined, oriented wall {s}: indirect only; adjacent s, t: all four germ pairs span corners, no osculation; non-adjacent: no crossing | holds | none |
| 9.3 two-sheeted cover of the Klein square | squares a₀b₁a₁b₀⁻¹, a₁b₀a₀b₁⁻¹ | a₀ ∥ ā₁, a₁ ∥ ā₀, b₀ ∥ b₁; link at v₀: a₀–b₀, ā₁–b̄₀, ā₁–b₀, a₀–b̄₀, the 4-cycle a₀, b₀, ā₁, b̄₀; a₀, ā₁ not joined, one oriented wall: direct | holds | none |
| 9.3 other Checks | 3-torus 2-skeleton; ∂cube; graphs | K_(2,2,2), triangle s⁺t⁺u⁺ spans no simplex; A-special, links empty triangles; graph walls {e}, {ē}, loops give only indirect self-osculation | holds | none |
| 9.4 Klein bottle group | ⟨a, b ∣ a b a b⁻¹⟩ | b a b⁻¹ = a⁻¹, so b² a b⁻² = a; normal form aᵐbⁿ gives ⟨a, b²⟩ = {aᵐb²ᵏ} ≅ ℤ², index 2 | holds | none |

No statement of the README is refuted by an instance; every Check agrees with its section's statements and with the other Checks on the same object.

## Cross-roadmap citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | LengthSpacesAndPointedLimitsDictionary 2.1 | yes, at its open head | yes: `Rescaled c X` for c > 0 with metric c·d, the identification a dilation of ratio c | used for κ ≠ 0 |
| 1.1 | LengthSpacesAndPointedLimitsDictionary 3.1 | yes, at its open head | yes: `AngleSphere n`, the unit sphere of ℝⁿ with the angle metric, a metric space, S⁰ two points at π | used with n + 1 |
| 1.1 | SpecialFunctionsRankOneSymmetricSpaces 2.1 | yes, on main | yes: `hyperboloid`, `hyperbolicDist` = arcosh of `lorentz`, a metric equal to the Riemannian distance; Conventions there take n ≥ 1 | n = 0 handled here |
| 3.1, 2.2 Checks | LengthSpacesAndPointedLimitsDictionary 4.1, 4.2 | yes, at its open head | yes: flat piecewise Riemannian metrics by edge lengths, d_g, the edges 1/n and the ray 2^(−n) | comparison |
| 9.2, Scope, contracts | AlgebraicTopology §1.7 | yes, on the branch's base commit (worker's supplier addition), Layer 1 after §1.6 | yes: the kernel for any space and based loops of any index type; the wedge-of-circles presentation with the s-th loop going to s | id still free on main 115b13f and at every open head |
| Downstream consumers | GeometricTopology 7.4 | yes, on main | yes: Agol's theorems stated; its scope leaves special cube complexes to later roadmaps | consumer mention |
| Downstream consumers | ClassifyingSpaces Layer 2 | yes, on main | yes: a right-angled Artin group from a cube complex consumes Layer 2 | consumer mention |
| Scope (compared) | ConeComplexesAndSubdivisions 9.1 | yes, on main | yes: lattice polytopal complexes glued by lattice-preserving affine maps | comparison |
| Scope (compared) | CombinatorialHeegaardFloer 4.1 | yes, on main | yes: sublevel cube complexes of lattice cubes | comparison |
| Scope (compared) | ReductiveGroups Layer 11 | yes, on main | yes: Salvetti model of a reflection arrangement | comparison |
| Summary, Scope | CATZeroSpaces | yes, on main | yes: "Not treated here: CAT(κ) for κ ≠ 0"; no polyhedral complexes, no Cartan–Hadamard for metric spaces | scope statement |
| Scope (not treated) | CoarseGeometryOfGroupsDictionary | yes, at its open head | yes: Gromov hyperbolic spaces, geometric actions | later in the order; not a supplier |

## Unresolved

- Accepted review N03: the route of AlgebraicTopology §1.7 has no clause for an empty index type, where the second open set is empty and the two-open theorem does not apply; the statement is then `TauCeti.TwoCellAttachment.inclHomeomorphOfIsEmpty`. The unit was applied to AlgebraicTopology by the worker's commit `a1b62396e` without that clause. The port edits no other roadmap's folder, so it stays open. This README's 9.2 Check covers that case. The repair is one clause in the route of AlgebraicTopology §1.7.
- Accepted review N02 (`sources.toml` narrative for `LW25`) concerns a file that is not ported.
- `origin/main` in this worktree is `a253abd07`; the resolver's index reads main at `115b13f`. Neither has a `### 1.7` in AlgebraicTopology, so the addition's id is unaffected.
- No suspicious instruction was found in any text read (package files, reports, other roadmaps).


Pull request: #6414 (roadmap/polyhedral-and-cubical-complexes-dictionary at 7cbd246)
