# DESIGN-PolyhedralAndCubicalComplexesDictionary: design report

Deliverables: `design/README.md`, `design/plan.json`, `sources.toml` (locators and `cited_for`
updated), and this report.

- `design.validate_plan`: no problems.
- `design.design_summary`: design of PolyhedralAndCubicalComplexesDictionary: 9 layers, 25 targets,
  103 tests, 0 gaps.
- Direction gate: no UPWARD or CYCLE line (output below).

## Coverage

The triage's 24 sections all appear. One section is new (3.3). The triage's 3.3 is now 3.4.

| Design | Title | Plan target (kind) | Triage |
|---|---|---|---|
| 1.1 | Model spaces M_κⁿ | `TauCeti.ModelSpace` (construction) | 1.1 |
| 1.2 | Convex cells | `TauCeti.ModelSpace.ConvexCell` (definition) | 1.2 |
| 2.1 | Polyhedral complexes | `TauCeti.PolyhedralComplex` (definition) | 2.1 |
| 2.2 | Weak topology, string pseudometric | `TauCeti.PolyhedralComplex.isLengthSpace` (theorem) | 2.2 |
| 3.1 | Complexes of simplices | `TauCeti.PolyhedralComplex.IsSimplicial` (definition) | 3.1 |
| 3.2 | Barycentric subdivision | `TauCeti.PolyhedralComplex.barycentricSubdivision` (construction) | 3.2 |
| 3.3 | The CW structure | `TauCeti.PolyhedralComplex.t2Space` (theorem) | new; was the 2.2 Hausdorff/CW item |
| 3.4 | Flag, clique, full | `SimpleGraph.cliqueComplex` (definition) | 3.3 |
| 4.1 | Cube complexes | `TauCeti.CubeComplex` (definition) | 4.1 |
| 4.2 | Grid complexes I(m, j) | `TauCeti.CubeComplex.grid` (construction) | 4.2 |
| 5.1 | Links of cells | `TauCeti.PolyhedralComplex.link` (construction) | 5.1 |
| 5.2 | Vertex links | `TauCeti.CubeComplex.vertexLink` (construction) | 5.2 |
| 6.1 | Graph immersions and coverings | `TauCeti.SerreGraph.Hom.IsImmersion` (definition) | 6.1 |
| 6.2 | Maps of polygonal complexes | `TauCeti.PolygonalComplex.CombinatorialMap` (definition) | 6.2 |
| 6.3 | Maps of cube complexes | `TauCeti.CubeComplex.CombinatorialMap` (definition) | 6.3 |
| 7.1 | Nonpositively curved | `TauCeti.CubeComplex.IsNonpositivelyCurved` (definition) | 7.1 |
| 7.2 | CAT(0) cube complexes | `TauCeti.CubeComplex.IsCATZero` (definition) | 7.2 |
| 7.3 | ℓ¹, ℓ² and combinatorial metrics | `TauCeti.CubeComplex.l1EDist_eq_combinatorialDist` (theorem) | 7.3 |
| 7.4 | Cubical actions, FW | `TauCeti.HasPropertyFW` (definition) | 7.4 |
| 8.1 | Hyperplanes, walls, carriers | `TauCeti.CubeComplex.Hyperplane` (construction) | 8.1 |
| 8.2 | Pathologies | `TauCeti.CubeComplex.Hyperplane.SelfOsculates` (definition) | 8.2 |
| 9.1 | Right-angled Artin groups | `TauCeti.RightAngledArtinGroup` (definition) | 9.1 |
| 9.2 | Salvetti complexes | `TauCeti.salvettiComplex` (construction) | 9.2 |
| 9.3 | Special cube complexes | `TauCeti.CubeComplex.IsSpecial` (definition) | 9.3 |
| 9.4 | Special groups | `TauCeti.IsSpecialGroup` (definition) | 9.4 |

Triage items moved or promoted:

- **Hausdorffness and the CW structure** were in the triage's 2.2, from AlgebraicTopology Layer 4.
  The proof goes K ≅ K″ (3.2) ≅ the realization of the vertex scheme of K″ (3.1). It is now the new
  3.3, after 3.2, so no section cites a later one.
- **The agreement of d_K with d_g** of LengthSpacesAndPointedLimitsDictionary 4.2 was a 2.2 Check.
  It needs simplicial complexes and their realization, so it moved to 3.1 as API.
- **π₁(S_Γ) ≃* A_Γ** was to stay a remark (triage Risk 4). It is now API of 9.2, with a route:
  - 9.1 shows one relator ⁅s, t⁆ per edge, s < t, presents A_Γ;
  - the 2-skeleton of S_Γ is homeomorphic to the Tau Ceti `TauCeti.PresentationComplex` of those
    relators;
  - 3.3 shows the 2-skeleton carries the fundamental group, with
    `TauCeti.exists_path_homotopic_skeletonLT` and `TauCeti.exists_homotopicRel_skeletonLT_finrank`.

  Charney calls the result "clear by construction" (Cha07, §2.6, p. 9).
- **The one-square torus is not CAT(0).** This Check moved from 7.2 to 9.2, where its fundamental
  group ℤ² is computed. 7.2 now uses the one-edge loop and Tau Ceti `AddCircle.fundamentalGroupMulEquiv`.

## Suppliers: what changed from the triage

The triage listed seven supplier roadmaps. The design cites two:

- **LengthSpacesAndPointedLimitsDictionary** §§2.1, 3.1, 4.1, 4.2;
- **SpecialFunctionsRankOneSymmetricSpaces** §2.1.

Everything else the triage drew from other roadmaps already exists in Tau Ceti. The design cites
those declarations directly:

- FreeGroupsAndLimitGroups §§2.1, 2.3–2.6, 6.0a: `TauCeti.SerreGraph`, `TauCeti.StallingsGraph`,
  `TauCeti.PolygonalComplex` and their APIs;
- ClassifyingSpaces (presentation complex): `TauCeti.PresentationComplex`;
- AlgebraicTopology Layer 4 and §4.7: `AbstractSimplicialComplex.Realization`,
  `AbstractSimplicialComplex.realizationCWComplex`, `AbstractSimplicialComplex.instT2SpaceRealization`
  and the cellular compression lemmas;
- GeometricTopology §11.1: links and joins of abstract simplicial complexes, the infinite fan.

Three roadmaps are no longer needed:

- **RiemannianGeometry R4.7.** `AngleSphere` covers κ > 0.
- **GeometricTopology §7.1.** The hyperbolic-space agreement is SFROSS 2.1's.
- **CATZeroSpaces.** It appears only in cited remarks and in the Part II proposal.

GeometricTopology and ClassifyingSpaces are recorded as consumers in plan.json. No edge runs from
them to this roadmap now.

## Adversarial pass

| Statement | Instances tried | Computed values | Result | Change |
|---|---|---|---|---|
| 1.1 diameter D_κ = π/√κ | n = 0 | M_0⁰ is a point (diameter 0, not ∞); M_1⁰ = S⁰ has diameter π, while the Riemannian distance on S⁰ is ∞ | D_κ wrong for n = 0 | Diameter stated for n ≥ 1 only; S⁰ from `AngleSphere`, and `TauCeti.riemannianEDist_sphere` needs n ≠ 0 |
| 1.1 rescaling | κ = 4, −4, κ = κ′ = 0 | M_4²: d(e₁, e₂) = π/4; M_(−4)¹: distance \|t\|/2; κ = κ′ = 0 gives ratio √(0/0) | Dilation needs both κ and κ′ nonzero of one sign | "Both positive or both negative" |
| 1.2 cell = chordal hull | three points on a great circle, angle 2θ < π | Chordal hull is a triangle; cell is an arc with 2 vertices; same for t = −1, 0, 1 on the hyperbola | Vertex set may be a proper subset of S | Kept triage fix; added hyperbolic instance |
| 1.2 cell spanned by antipodes | e₁, −e₁ | d(c, e₁) + d(c, −e₁) = π for every c | No cell | Check kept |
| 2.1 condition (a) on open cells only | folded-edge triangle | Open edge maps 2-to-1; (b) holds | Must be every open face | Kept triage convention |
| 2.1 regular ⇒ strict | two triangles glued along two edges at a vertex | Cells meet in two edges, not a face | Regular, not strict | Check |
| 2.1 dimension of the empty complex | K = ∅ | sup ∅ in ℕ∞ | Needed a convention | "0 for the empty complex" |
| 2.2 d_K is a metric | edges of length 1/n between a, b | d_K(a, b) = 0 | Only a pseudometric | Check |
| 2.2 weak topology = metric topology | infinite fan | U = ⋃ [0, 1/(i+1)) open, contains no ball | They differ; weak topology not first countable | Check |
| 3.1 complex of simplices = Δ-complex | cyclic triangle a a a | Orders would need v₀ < v₁ < v₂ < v₀ | Not a Δ-complex | Kept (triage) |
| 3.1 simplicial circle | 1, 2, 3 vertices | 2-vertex circle has two edges with one vertex set | Smallest has 3 | Check |
| 3.2 K′ simplicial | one-vertex circle | K′: 2 vertices, 2 parallel edges; K″: 4-cycle | K′ not simplicial, K″ is | Second subdivision used in 3.3 |
| 3.2 counts | one triangle | 7 vertices, 12 edges, 6 triangles, χ = 1 | Correct | Check |
| 3.3 cell counts | one-square torus; `∂[0,1]³` | 1, 2, 1; 8, 12, 6, χ = 2 | Correct | Check |
| 3.4 Rips complex | r < 0 | No faces, not even singletons | Differs from the clique complex | Check restricted to r ≥ 0 |
| 4.1 HW08 cubes | `[−1,1]^k` | Side 2; diagonal of a square 2√2 | Needs a side parameter | Cube complexes of side s |
| 4.2 counts | I(2, 1) | 16 vertices, 24 edges, 9 squares, χ = 1 | Matches C(m,q)·3^(jq)·(3^j+1)^(m−q) | Check |
| 4.2 nearest vertex unique | any i ≥ j | Tie needs 2a = (2b + 1)·3^(i−j) | Impossible, parities differ | API |
| 4.2 n(2,0) = n(1,0) ∘ n(2,1) | 4/9, 5/9 | 4/9 ↦ 1/3 ↦ 0 and ↦ 0; 5/9 ↦ 2/3 ↦ 1 and ↦ 1 | Agree | Check |
| 5.1 link for κ ≠ 0 via cone(C) ∩ N | arc of length π/4 from e₁ to (e₁ + e₂)/√2, vertex e₁ | cone(C) ∩ ℝe₂ = {0}: empty link; true link is one point | Definition wrong in the first draft | T is now spanned by C and the negatives of the points of F; Check added (plan test `spherical_arc`) |
| 5.1 edge link in the square tiling | an edge | Two 0-cells, no string between them | Not "two points at distance π" | Check reworded |
| 5.2 simple | two squares glued along two consecutive edges | Link at the corner is a bigon of length π | Not simple | Check |
| 6.2 strong vs weak immersion | two faces with one boundary onto one face | 1-skeleton map is the identity; two sides along an edge map to one | Weak, not strong | Check |
| 6.2 branched immersion | 2-cycle with a 2-gon onto the one-loop disc | Degree 2; injective on germs and corners | Branched immersion, neither immersion | Check |
| 6.3 coverings are local isometries | local isometry defined only between simple complexes | — | Needs simple X and Y | Added "between simple cube complexes" |
| 6.3 immersion ⇒ local isometry | boundary 4-cycle in a square | Image of the link misses the edge between the two germs | Not full | Check |
| 7.1 flag ⇒ NPC | bigon link | No empty triangle, still not simplicial | Simplicial needed too | Kept (triage) |
| 7.3 d₁ ≤ C·d₂ | `[0,1]^n`; chain of cubes | d₁ = n, d₂ = √n | Needs dim ≤ n, C = √n | Stated for dimension ≤ n |
| 7.3 d₁ = combinatorial distance | vertices in a square, grid I(m, k) | 2 vs √2; 3^k·Σ\|xᵢ − yᵢ\| | Correct | Proof by the 1-Lipschitz function, with the projection step checked |
| 7.4 fixed points | ℤ/2 flipping `[0,1]` | Fixes 1/2, no vertex | Fixed points are points of the space | Check |
| 7.4 FW_n monotone | Mun25 "n-dimensional" form | X × `[0,1]^(n−m)` | Needs "≤ n" form | API: equivalence via the product with a cube |
| 7.4 FW_0 | 0-dimensional CAT(0) | Connected discrete space = point | Every group has FW_0 | API |
| 8.1 walls vs oriented walls | one-square torus, Klein square | {a} vs a ∥ ā | One or two oriented walls | API reworded (W and its reverse) |
| 8.2 one-sided self-osculation | Klein square | a ∥ ā; a, ā not adjacent in link | Both direct and indirect | API |
| 9.3 "Klein-bottle square is HW-special" (triage) | Klein square a b a b⁻¹ | H(a) one-sided and directly self-osculating at (v; a, ā) | False: neither special nor HW-special | Corrected Check; new HW-special-not-special example: one-square Möbius band |
| 9.3 Möbius band | (0, y) ~ (1, 1 − y) | Links b–s–t̄, b̄–s̄–t; H(s) one-sided, no osculation; H(b) two-sided, indirect self-osculation at (u; b, t̄), (w; b̄, t); no inter-osculation | HW-special, not special | Check |
| 9.3 A-special ⇒ special | `∂[0,1]³` | Links empty triangles; hyperplanes embedded two-sided 4-cycles | A-special, not NPC | Check |
| 9.3 rose not C-special | rose with 0 petals | A point | C-special | "At least one petal" |
| 9.4 Klein bottle group | ⟨a, b²⟩ | b²ab⁻² = a; normal form aᵐbⁿ | Index 2, ≅ ℤ² | Virtually compact special |

## Notions moved down

None into a supplier. Within the roadmap, Hausdorffness and the CW structure moved from 2.2 to the new
3.3, and the d_g agreement from 2.2 to 3.1 (Coverage). Every Needs line and Dependencies paragraph
cites only earlier sections.

## Proposed Part II

The metric theory, on top of CATZeroSpaces and this part:

- Bridson's theorem: finitely many shapes ⇒ complete geodesic (BH I.7.50);
- Leary's completeness criterion (Lea13 A.6);
- Gromov's link condition (BH II.5.20; Lea13 B.8, with C.4 and C.11 to pass to cube complexes);
- the CAT(0) property of the ℓ² metric of CAT(0) cube complexes;
- fixed points of finite groups (Lea13 B.11);
- Sageev's construction;
- HW08 Theorem 4.2, special ⇔ local isometry to a Salvetti complex;
- LW24 Remark 2.14, which needs realisations of polygonal complexes.

Cubulation (Agol, Wise) belongs in a separate roadmap that cites Layers 6–9.

## Gaps

None. plan.json has `gaps: []`.

## Unreadable or unread sources

- **Bridson–Haefliger.** Paywalled and not read; `status = "uncertified"`. It is cited only by
  locator, for statements that remain remarks, as LR24, Lea13 and HW08 cite it.
- **Published versions.** The published versions of the arXiv papers and the GAFA version of HW08
  were not compared. Numbering is that of the versions read, recorded in `version_note`.
- **LW25.** Kept with `cited_for = []` as the triage's census check (no cubical complex in arXiv v1).

## Sources: corrections to the triage's locators

- **HW08 Definition 2.1** is on p. 4, not p. 5. In the corrected preprint the printed page equals
  the PDF page; the definition starts on page 4.
- **Lin25 §2**, graph immersions as locally injective combinatorial maps, is on p. 5, not p. 6.
- HW08's two-sidedness is defined by an extension H × `[−1,1]` → X. The wall form is stated as
  equivalent (pp. 9–10). The README says so.

`sources.toml` now has page-level locators for HW08, Cha07, Lea13, Hat02, Lin25 and LW24. Its
`cited_for` lists match the sections where the README cites each key; a script checked every key.

## Gate output

Direction gate (the command in the brief):

```
candidate: PolyhedralAndCubicalComplexesDictionary is not in the merge order yet; checked as if placed after LengthSpacesAndPointedLimitsDictionary (the intake inserts it when its design is accepted)
depcheck: 26 roadmaps, 110 edges, 0 problem(s)
```

The full gate ran on a scratch copy, with the README as the roadmap README, a placeholder
Suggested.lean and metadata.toml. The only failures are artefacts of that copy:

```
gate PolyhedralAndCubicalComplexesDictionary: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=1 metadata=0 stray-files=0 git=1 source-material=0 FAIL
  depcheck: NOT IN ORDER: PolyhedralAndCubicalComplexesDictionary (insert it after its last supplier)
  git: git status --short: fatal: not a git repository (or any of the parent directories): .git
```

## Open-PR suppliers

- **LengthSpacesAndPointedLimitsDictionary**: open draft PR #6314; board package; ORDER line 476.
  Used for §§2.1 (`Rescaled`), 3.1 (`AngleSphere`), 4.1 and 4.2 (d_g). It must merge first. The
  gate places this roadmap after it and does not flag the open PR.
- **SpecialFunctionsRankOneSymmetricSpaces** is on main.

## Ownership checks

Searched for cube/cubical complexes, Salvetti, right-angled Artin, clique/flag complex, M_κ and
polyhedral complex in the READMEs on main, `Completed/`, board packages and open roadmap PRs. No
roadmap owns any notion in the Scope list.

Name clashes and near neighbours:

- **ReductiveGroups Layer 11** has the Salvetti complex of a reflection arrangement, a different
  object. Recorded in Scope.
- **KhovanovHomology** ("signed cube complex") and **ColemanIntegration** (`exactCubeComplex`) use
  chain complexes indexed by cubes, a different notion.
- **CombinatorialHeegaardFloer 4.1** has sublevel complexes of lattice cubes, used through cellular
  chains. They are strict cube complexes. Added to Scope's "Compared, not consumed".
- **ConeComplexesAndSubdivisions 9.1** (lattice polytopal complexes) and Tau Ceti
  `TauCeti.FinitePolyhedralComplex` are compared, not consumed.
- **ClassifyingSpaces** mentions right-angled Artin groups from cube complexes as a model and is a
  consumer.
- **GeometricTopology 7.4** leaves special cube complexes out of scope and is a consumer.
- **CoarseGeometryOfGroupsDictionary** (board package, ORDER line 477) leaves cube complexes out of
  scope. This roadmap mentions it only under "Not treated here". There is no edge either way.

## Suspicious text

None found in the target, the triage report or the fetched sources. No text in them was treated
as an instruction.
