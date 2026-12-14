# TARGET-PolyhedralAndCubicalComplexesDictionary: triage report

Verdict: **design**, under the filed name `PolyhedralAndCubicalComplexesDictionary`. Base none, owner none. The target is `packages/PolyhedralAndCubicalComplexesDictionary/target.md`, and the sources are in `packages/PolyhedralAndCubicalComplexesDictionary/sources.toml`. No `needs-references.toml` was written, because every definition has an open source.

## What I searched

1. **The filed issue.** I read the full text of the job issue (#34082 in TauCetiProject/TauCetiRoadmapJobs). It matches the brief, with the same eight filed layers, Checks, rules and eight census papers. It was not truncated.
2. **Consolidation candidates.**
   - TARGET-KPZ (#34084) and TARGET-ECH (#34083): their briefs and board files.
   - DESIGN-HigherTeichmullerTheoryDictionary (#34422) and DESIGN-CoarseGeometryOfGroupsDictionary (#34387): their `target.md` and reports under `packages/`.
3. **Roadmaps on main and in open PRs** (`roadmaps grep`, `show`, `list`; 319 open PRs listed). Term families:
   - cube and cubical complexes;
   - polyhedral complexes and `M_κ`;
   - Salvetti complexes and right-angled Artin groups;
   - special cube complexes, hyperplanes, midcubes, osculation;
   - flag, clique and full complexes;
   - Gromov's link condition;
   - complexes of simplices and Δ-complexes;
   - combinatorial and branched immersions;
   - presentation complexes;
   - Almgren–Pitts `I(m, j)` and min–max sweepouts.
4. **Board packages.** All package directories under `packages/`, and `merge-order/ORDER.txt` for the name and for supplier positions.
5. **Libraries.** The pinned Tau Ceti and Mathlib sources, for carriers:
   - polyhedra and exposed faces, polyhedral complexes;
   - the hyperboloid and spheres;
   - simplicial complexes, realizations and links;
   - Serre, Stallings and polygonal complexes;
   - the presentation complex;
   - simple-graph cliques, presented groups, CW complexes.
6. **Sources.** Fetched through `sources fetch` and read: the eight census papers on arXiv, the Haglund–Wise preprint on Haglund's page, Charney and Leary on arXiv, and Hatcher on his page.
   - The Li–Wang paper was also read in its companion arXiv version 2012.05401v2, on a scratch manifest only; that is not recorded in the package manifest.
   - Bridson–Haefliger is paywalled and was not read.

## What I found

**No owner and no duplicate.**
- No roadmap on main, no open PR and no board package defines `M_κ`-polyhedral complexes with self-gluings, complexes of simplices, cube complexes, cube-complex links, hyperplanes, special cube complexes, right-angled Artin groups or their Salvetti complexes, or the Almgren–Pitts complexes `I(m, j)`.
- GeometricTopology says that special cube complexes are out of its scope, and its §7.4 only states Agol's theorems.
- The "cube complex" hits in EquivariantKhovanovHomology and Heegaard–Floer roadmaps are chain complexes over cubes of resolutions, which are unrelated.
- The Salvetti complex in ReductiveGroups Layer 11 is the complex of a finite reflection arrangement, a different object.

**Narrower forms that stay where they are** (the target states the general forms and says so):
- the lattice polytopal complexes of ConeComplexesAndSubdivisions §9.1 (finite, regular, integral-affine);
- `TauCeti.FinitePolyhedralComplex` (finite, strict, rational, in a vector space);
- the piecewise Riemannian simplicial complexes of LengthSpacesAndPointedLimitsDictionary Layer 4. Its Scope explicitly leaves `M_κ`-complexes, self-glued complexes of simplices, cube complexes and BH I.7.50 to a polyhedral dictionary, and its Downstream section names such a dictionary as a consumer of its Layer 4.

**Suppliers found:**
- RiemannianGeometry R4.7: model spaces and scaling.
- SpecialFunctionsRankOneSymmetricSpaces §2.1: hyperboloid distance.
- GeometricTopology §§7.1 and 11.1.
- CATZeroSpaces §§1.1–1.2 and 3.1.
- AlgebraicTopology Layer 4 and §4.7.
- FreeGroupsAndLimitGroups §§2.1, 2.3–2.6 and 6.0a, unchanged in its open PR #2221.
- ClassifyingSpaces: the presentation complex, `TauCeti.PresentationComplex`.
- LengthSpacesAndPointedLimitsDictionary §§2.1, 3.1 and 4.2. This is a board package with open draft PR #6314, at position 476 (the last) in ORDER.

**Carriers.**
- Tau Ceti has: `IsPolyhedralFace` (nonempty exposed faces) with finiteness and transitivity of faces, `Set.Finite.isConvexPolyhedron_convexHull`, the hyperboloid model, the angle formula for the sphere's Riemannian distance, realizations and combinatorial links of abstract simplicial complexes, `ripsComplex`, Serre graphs and their homomorphisms, cyclically reduced closed paths, folded Stallings graphs, `PolygonalComplex` with `vertexLink`, and `PresentationComplex`.
- Mathlib has: cliques, `PresentedGroup`, `FreeGroup`, `Topology.CWComplex`, `SimplyConnectedSpace`.
- Nobody has a carrier for weak polyhedral complexes, complexes of simplices or cube complexes of dimension above 2. No immersion predicate exists for Serre-graph homomorphisms or polygonal complexes. No clique or flag complex of a graph exists, except the Rips special case.

**CombinatorialConvexPolytopes (#4859)** is an outside PR, not in ORDER. It treats V-polytopes and their exposed faces but has no complexes. It is used for comparison only. The filed Check against it is restated with Tau Ceti's `IsPolyhedralFace`.

## Why `design`

- **0. Consolidation.**
  - KPZ and ECH are unrelated. HigherTeichmuller works with convex projective structures and Anosov representations, which share no definition with this target.
  - CoarseGeometry is the only neighbour. Its target keeps to word metrics and avoids metric realizations of graphs. It notes that one-dimensional cube complexes belong here, and that this roadmap may cite its §2.2. The two are independent, and merging would join two unrelated libraries.
  - No merge.
- **1. Duplicate:** no owner (see above).
- **2. Part II:** no roadmap is a base. The nearest, LengthSpaces Layer 4, is a narrower simplicial form inside a different subject, and it explicitly hands these notions over. GeometricTopology §11.1 is a supplier, not a base.
- **3. Generality:** arbitrary `κ`, arbitrary index types, the weak convention as the general one, arbitrary dimension, and all simplicial graphs. See target.md, Scope.
- **4. Name:** the filed name is unused on main, in open PRs, on the board and in ORDER.
- **5 and 6. Suppliers, consumers and sources:** in target.md.

## Decisions recorded in target.md (with witnesses)

1. **Weak convention, open-face injectivity (change 1).**
   - My own correction, justified by the folded-edge triangle.
   - LR24 line 569 onward (§2.1.2) describes their strict cell complexes and contrasts them with BH Definition I.7.37, which allows two faces of one cell to be glued.
2. **"Regular" not attributed to BH (change 2):** same witness, LR24 lines 569–577.
3. **Faces in `M_κ` (change 3).** My own example, three points of a great circle. Cells as convex hulls are at LR24 line 559 (§2.1.1).
4. **Torus Check corrected (change 4).**
   - HW08 lines 387–403 define osculation at `(v; e₁, e₂)` for oriented edges leaving `v` that are not consecutive in a square, and split it into direct and indirect by the transverse orientation.
   - HW08 lines 58–60: indirect self-osculation is allowed.
   - HW08 Example 3.3 (from line 423): graphs are A-special.
   - At the torus vertex, all four germ pairs `(a^±, b^±)` are corners of the square, so there is no inter-osculation. The pair `(a, ā)` is not a corner, so there is indirect self-osculation.
5. **Special conventions (change 5).**
   - HW08 lines 408–422 (Definition 3.2: A-special, C-special and HW's "special", for any simple cube complex).
   - HW08 lines 48–56 (Theorem 1.1).
   - HW08 lines 667–669 (Theorem 4.2, at the level of 2-skeleta).
   - LR24 line 88 (special as a local isometry to a Salvetti complex).
   - New Checks:
     - The Klein-bottle square `abab⁻¹` has link the 4-cycle `a⁺b⁺a⁻b⁻`. The oriented edges `a` and `ā` are elementary parallel through the square, so the hyperplane dual to `a` is one-sided, while the one dual to `b` is two-sided. It is HW-special but not special.
     - `∂[0,1]³` has three embedded two-sided equators, no two `x`-edges at a vertex, and every pair of edges at a vertex in a square. It meets the hyperplane conditions but is not nonpositively curved.
6. **Simplicial links (change 6):** Mun25 line 318 and HW08 Definition 2.1 (lines 153–169). The bigon example is mine.
7. **Immersions (change 7).**
   - Lin25 lines 285–292: a combinatorial 2-complex has immersed attaching maps. Its immersion is an immersion on graphs, with face maps homeomorphic on each component.
   - LW24 lines 320–329: the vertex regular neighbourhood includes the face corners.
   - LW24 lines 357–366: branched map and branched immersion.
   - LW24 lines 369–378: degree, and immersion = branched immersion with all degrees 1.
   - LW24 lines 379–384: Remark 2.14, an immersion iff the realisation is locally injective.
   - JZL25 lines 405–412: combinatorial maps and immersed attaching maps.
   - So the filed sentence equating LW's degree-1 branched immersions with the weak convention is wrong. The degree-2 branched-immersion Check (2-cycle onto 1-loop) is mine.
8. **Δ-complexes (change 8).** Hat02 line 4448 (the definition, with order-preserving face maps, p. 103) and line 5779 (Exercise 23, p. 133). The `aaa` example is mine: an ordering would need `v₀ < v₁ ⟺ v₁ < v₂ ⟺ v₂ < v₀`.
9. **Added §§7.4 and 9.4 (change 9).**
   - Mun25 lines 62–66: Definition 1.1, `FW_n`.
   - LR24 lines 88–91: special and virtually compact special.
   - Lin25 line 52: Theorem 7.2, virtually special.
10. **`I(m, j)`.**
    - MN17 lines 216–232 (§2.1: `I(1, j)`, `I(m, j)`, `X(j)`, `n(i, j)`).
    - Zho20 lines 1660–1677 (Appendix A).
    - The no-tie argument for `n(i, j)` (an odd `3^{i−j}`) is mine.
11. **Leary.**
    - Lea13 line 1088: Theorem A.6, completeness.
    - Lea13 lines 1146–1150: Definitions B.1–B.2, full subcomplexes.
    - Lea13 lines 1260–1262: Theorem B.8, Gromov's criterion in any dimension, finite-dimensional case cited to BH II.5.20.
    - Lea13 line 1377: Theorem C.4.
    - Lea13 line 1490: Corollary C.11.
12. **Right-angled Artin groups and Salvetti complexes.**
    - HW08 lines 291–321 (Definition 2.12, graphs not required finite).
    - Cha07 line 151 (§2.1, finite graphs).
    - Cha07 line 298 (Theorem 2.4).
    - Cha07 lines 334–353 (§2.6, Salvetti complex, and the footnote that the name often means a cover).
    - Cha07 line 358 (Theorem 2.6).
    - OS24 lines 521–528 (RAAGs as graph products over a flag complex).
13. **Li–Wang.**
    - LW25 (2205.01047v1) has 0 lines matching "cubical" or "cube complex", and the companion arXiv paper read on a scratch manifest also has 0.
    - The census claim is unverified. The Invent. version is paywalled. Recorded as a risk.
14. **Checks re-derived by hand:**
    - `(3^j + 1)^m` vertices and `3^{jm}` top cubes;
    - torus `χ = 0`;
    - barycentric subdivisions of the one-vertex circle;
    - links in the square tiling, at the corner of `[0,1]²`, in the torus (a 4-cycle of length `2π`) and at the corner of `[0,1]³`;
    - `F_n`, `ℤⁿ`, `ℤ² ∗ ℤ`;
    - the Stallings examples;
    - `d₂`, `d₁` and the combinatorial distance in the square tiling.

    `d₁` restricted to vertices is the combinatorial metric in every cube complex. My proof: `z ↦ min_v (d_comb(x, v) + |z − v|₁)` over the vertices of a cube containing `z` is consistent on faces and 1-Lipschitz for strings.

## Sources

| Key | Licence class | Read |
|---|---|---|
| LR24 | open-repository | arXiv 2206.03620v4 |
| Mun25 | open-repository | arXiv 2403.08522v2 |
| Lin25 | open-repository | arXiv 2202.11324v3 |
| OS24 | open-repository | arXiv 2108.08892v2 |
| LW24 | open-repository | arXiv 2107.08911v2 |
| JZL25 | open-repository | arXiv 2303.05976v4 |
| Zho20 | open-repository | arXiv 1901.01173v2 |
| LW25 | open-repository | arXiv 2205.01047v1 (census check only) |
| HW08 | author-page | Haglund's corrected preprint, dated July 16, 2007 (HW08 line 34) |
| Cha07 | open-repository | arXiv math/0610668v1 |
| Lea13 | open-repository | arXiv 1009.1540v3 |
| MN17 | open-repository | arXiv 1311.6501v2 |
| Hat02 | author-page | Hatcher's online edition |
| bridson-haefliger | none (uncertified) | not read; locators I.7.37, I.7.50 and II.5.20 only as LR24, Lea13 and HW08 cite them |

- `sources check` on the package manifest reports 0 problems.
- No references request is needed. Bridson–Haefliger is cited only for statements that stay remarks, and every definition rests on an open source.

## Open PRs and packages in this target's graph

The gate may not flag these, so all are listed here:
- **#6314** LengthSpacesAndPointedLimitsDictionary (draft): a supplier, which must merge first.
- **#4859** CombinatorialConvexPolytopes (outside PR): compare only.
- **#2221** FreeGroupsAndLimitGroups: the sections used are unchanged.
- **CoarseGeometryOfGroupsDictionary** (board design #34387): no edge. Any later edge must run one way only.

## Untrusted text

No fetched source, issue or PR text contained instructions. Nothing suspicious was found.
