# Review of PolyhedralAndCubicalComplexesDictionary (pull request #6414 at 7cbd246)

**Verdict:** accepted

**Summary.** The README, the empty `Suggested.lean` and the supplier addition AlgebraicTopology §1.7 were checked against the sources, the pinned Mathlib and Tau Ceti, and the roadmaps they cite. No statement is false, unsupported or unowned. The sampled Checks and the five headlines held when recomputed, and every cross-roadmap citation names a section that states what is used. One sentence of the pull-request description does not match the head.

## C01 — The pull-request description misdescribes `Suggested.lean`

The description says that "the Lean states only real-bodied definitions and theorems statable against the pinned Mathlib and Tau Ceti" and that the targeted build has "`sorry` as the only warning". At the head, `TauCetiRoadmap/PolyhedralAndCubicalComplexesDictionary/Suggested.lean` declares nothing and elaborates with no warning at all. The same description says correctly elsewhere that `Suggested.lean` "states none of these and says why". Replace the two boilerplate clauses with one line: `Suggested.lean` is empty, and its docstring gives the reasons.

## Verified sound

| target | README states | computed here | agrees |
|---|---|---|---|
| 1.1 Checks | M_1²: d(e₁,e₂)=π/2; M_4²: π/4; M_(−4)¹: (cosh t, sinh t) at \|t\|/2 from (1,0) | arccos 0 = π/2; ×4^(−1/2) gives π/4; arcosh(cosh t)·½ = \|t\|/2 | yes |
| 1.2 octant cell | e₁,e₂,e₃ span a 2-cell with 7 faces | 1 two-cell + 3 edges + 3 vertices = 7 | yes |
| 1.2 arc in M_1² | three points on a great circle span an arc with 2 vertices | the points lie in an open half-circle; the spherical hull is the arc, and its middle point is interior | yes |
| 2.2 headline (pseudometric) | edges of length 1/n for all n between a and b: d_K(a,b)=0 | inf over n of 1/n = 0 | yes |
| 2.2 ray | d_K(v_m,v_n)=2^(1−m)−2^(1−n); points of [v_k,v_(k+1)] at least 2^(−k−1) from v_n, n≥k+2 | Σ_{i=m}^{n−1} 2^(−i) = 2^(1−m)−2^(1−n); every string crosses [v_(k+1),v_(k+2)], of length 2^(−k−1) | yes |
| 2.2 one-square torus | vertex at √2/2 from centre, 1/2 from edge midpoints | half-diagonal √2/2; half-edge 1/2; all corners are one point, so no shorter string | yes |
| 3.2 headline (subdivision) | subdivided triangle: 7 vertices, 12 edges, 6 triangles | 3+3+1 vertices; 6 half-edges + 6 inner edges; 6 triangles; χ = 7−12+6 = 1 | yes |
| 3.2 one-vertex circle | K′ is a bigon, K″ is simplicial | K′: 2 vertices, 2 edges with the same ends; K″: 4-cycle, simplicial | yes |
| 4.1 ∂[0,1]³ | strict cube complex | 8, 12, 6 cells, χ = 2; two cubes meet in one common face or not at all | yes |
| 4.2 I(2,1) | grid complex counts | 4² = 16 vertices, 2·4·3 = 24 edges, 3² = 9 squares, χ = 1 | yes |
| 4.2 nearest vertices | n(2,0) = n(1,0)∘n(2,1); no ties | 4/9→1/3→0 and 4/9→0; 5/9→2/3→1 and 5/9→1; midpoints (2a+1)/(2·3^j) are never b/3^i | yes |
| 5.1 hyperbolic segment | link of (1,0) in the segment to (cosh 1, sinh 1) is one point (0,1) | N = ℝ(0,1); [(0,1),(0,1)] = −1, so ⟨v,v⟩_N = 1; T∩N = ℝ≥0(0,1) | yes |
| 5.1 arc of length π/4 | link of e₁ is the direction e₂ only because T contains −e₁ | T = {(x−b, y) : 0 ≤ y ≤ x, b ≥ 0} meets ℝe₂ in ℝ≥0e₂; without −e₁ only in 0 | yes |
| 7.1 3-torus 2-skeleton | vertex link not flag | link is the octahedron's edge graph without triangles; s⁺,t⁺,u⁺ pairwise joined, span nothing | yes |
| 7.3 headline (ℓ¹, ℓ²) | d₂ ≤ d₁ ≤ √n·d₂ for n ≥ 1, sharp on [0,1]^n | opposite corners: d₁ = n, d₂ = √n; ‖v‖₂ ≤ ‖v‖₁ ≤ √k‖v‖₂ on a k-cube | yes |
| 7.3 n = 0 | bound fails since √0·∞ = 0 in ℝ≥0∞ | two 0-cubes: d₁ = d₂ = ∞; 0·∞ = 0, so d₁ ≤ 0 fails | yes |
| 7.3 vertices | d₁ on vertices is the combinatorial distance | the potential min_v (comb(x,v) + ℓ¹(z,v)) is face-independent, 1-Lipschitz, and equals comb on vertices | yes |
| 7.4 headline (FW) | FW_(n+1) ⇒ FW_n; ℤ lacks FW_1 | X × [0,1]^(n−m) is CAT(0) (finite factor, product homeomorphism); a fixed point projects; ℤ translates the line freely | yes |
| 8.2 Klein-bottle square | word a b a b⁻¹: a ∥ ā one-sided, direct self-osculation; b ∥ b indirect | corners give link edges ab, āb, ab̄, āb̄: 4-cycle a,b,ā,b̄; a, ā not adjacent | yes |
| 9.3 two-sheeted cover | walls {a₀,ā₁},{a₁,ā₀},{b₀,b₁},{b̄₀,b̄₁}; link at v₀ a₀,b₀,ā₁,b̄₀ | corners of a₀b₁a₁b₀⁻¹ and a₁b₀a₀b₁⁻¹ at v₀ give a₀b₀, ā₁b̄₀, ā₁b₀, a₀b̄₀ | yes |
| 9.2 headline (Salvetti), one edge | square loop has class t⁻¹s⁻¹ts, conjugate of ⁅s,t⁆⁻¹ by (ts)⁻¹ | path s,t,s̄,t̄ reversed by `mul_def`; (ts)⁻¹·tst⁻¹s⁻¹·ts = t⁻¹s⁻¹ts | yes |
| 9.2 triangle graph | S_Γ is the 3-torus; link is the octahedron boundary | 6 link vertices s±,t±,u±; 12 edges; 2³ = 8 triangles | yes |
| 9.4 Klein bottle group | ⟨a, b²⟩ ≅ ℤ² of index 2 | bab⁻¹ = a⁻¹ gives b²ab⁻² = a; normal form aᵐbⁿ gives index 2 | yes |
| AlgebraicTopology §1.7 torus | ⟨w⟩ is not normal, w = b⁻¹a⁻¹ba | a·w·a⁻¹ = ab⁻¹a⁻¹b, reduced, length 4, neither w nor w⁻¹; wᵏ for \|k\| ≥ 2 has length 4\|k\| | yes |
| AlgebraicTopology §1.7, point ⊔ circle | constant loop gives S² ⊔ S¹, both groups trivial | I×I with all sides collapsed is S²; π₁(pt) = π₁(S²) = 1 | yes |
| 9.2 RP² check | kernel 2ℤ, π₁ = ℤ/2 | the doubled loop has class 2; normal closure in ℤ is 2ℤ | yes |

- Source locators checked against the sources' text: about 60, in all 12 openable sources (LR24, Mun25, HW08, Lin25, LW24, JZL25, OS24, MN17, Zho20, Cha07, Lea13, Hat02).
- Mathlib and Tau Ceti names checked by `#check` at the pins: 80, with hypotheses read where the README relies on them; every name the README uses exists.
- README Checks recomputed: about 50, including the 26 rows above.
- `Suggested.lean` elaborates against the pins with no errors and no warnings; it declares nothing, and its docstring's reasons hold (no M_κ-complexes or cube complexes in either library, chordal spheres, no hyperboloid distance in every dimension).
- Diff outside the roadmap folder: only the supplier addition AlgebraicTopology §1.7, inserted after §1.6 at the end of Layer 1, numbering of existing units untouched.
- Locator count by source: HW08 29, LR24 17, Lea13 16, Mun25 15, bridson-haefliger 12 (through other papers), LW24 11, Cha07 8, Hat02 6, Lin25 6, Zho20 5, MN17 4, JZL25 3, OS24 3.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | LengthSpacesAndPointedLimitsDictionary 2.1 (#6314) | yes | yes | `Rescaled c X` with metric c·d, a dilation of ratio c |
| 1.1 | LengthSpacesAndPointedLimitsDictionary 3.1 (#6314) | yes | yes | angle metric on the unit sphere of ℝⁿ for every n, including S⁰ at distance π |
| 1.1 | SpecialFunctionsRankOneSymmetricSpaces 2.1 | yes | yes | `hyperboloid`, `hyperbolicDist` = arcosh of the Lorentz form, a metric for n ≥ 1; README treats n = 0 itself |
| 2.2 (Checks) | LengthSpacesAndPointedLimitsDictionary 4.2 (#6314) | yes | yes | comparison only: the 1/n edges and the ray of edges 2^(−n) are there |
| 3.1 | LengthSpacesAndPointedLimitsDictionary 4.1 (#6314) | yes | yes | flat piecewise Riemannian metrics on abstract simplicial complexes |
| 3.1 | LengthSpacesAndPointedLimitsDictionary 4.2 (#6314) | yes | yes | the length pseudometric d_g, compared with the string pseudometric |
| 9.2 | AlgebraicTopology §1.7 (added here) | yes | yes | kernel = normal closure for any X and any index type; presentation for a wedge of circles with given loops |
| AlgebraicTopology §1.7 | AlgebraicTopology §1.3 | yes | yes | based presentation (surjectivity with path-connected pairwise intersections) for the intersection |
| AlgebraicTopology §1.7 | AlgebraicTopology §1.4 | yes | yes | two-open van Kampen pushout |
| AlgebraicTopology §1.7 | AlgebraicTopology §1.5 | yes | yes | `WedgeSum.circleFundamentalGroupMulEquiv` to the free group |

Downstream use: 9.2 (π₁(S_Γ, v) ≃* A_Γ) — the 2-skeleton is matched with `TauCeti.TwoCellAttachment` of the wedge of circles ← 4.1, 9.2 API; the loop classes ← `WedgeSum.circleFundamentalGroupMulEquiv_expLoop`, `FundamentalGroup.mul_def`; the kernel ← AlgebraicTopology §1.7; passage from the 2-skeleton to S_Γ ← 3.3 (`exists_homotopicRel_skeletonLT_finrank`, T2 from 3.2). All provided.
Downstream use: 7.4 (FW_(n+1) ⇒ FW_n) — products are cube complexes, homeomorphic to the product space for a finite factor ← 4.1; the product of CAT(0) cube complexes with a cube is CAT(0) ← 7.2 (`simplyConnectedSpace_prod_iff`, links of products in 7.1). All provided.
Downstream use: 1.1 (spherical and hyperbolic model spaces) ← LengthSpacesAndPointedLimitsDictionary 2.1, 3.1 and SpecialFunctionsRankOneSymmetricSpaces 2.1, as tabulated; 3.3 (CW structure) ← Mathlib `Topology.CWComplex`, characteristic maps through `gaugeRescaleHomeomorph`, and the Hausdorff property from 3.2 and `instT2SpaceRealization`. All provided.
Downstream use: Mun25 Theorem 1.2 (random groups have FW_n) uses 7.4; LR24 p. 2 (virtually compact special) uses 9.3–9.4; LW24 Definitions 2.3–2.13 use 6.1–6.2; MN17 §2.1 and Zho20 Appendix A use 4.2 and 7.3. Each consumer locator was opened and states what the table says.

Overlap check: scopes read for LengthSpacesAndPointedLimitsDictionary (#6314), CoarseGeometryOfGroupsDictionary (#6372), FreeGroupsAndLimitGroups (main; the diffs of #2221 and #5417 searched for immersions, coverings and cube complexes, with no hit), GraphsOfSpaces (main) and TeichmullerGeometry (main). LengthSpaces excludes M_κ-complexes and cube complexes, and CoarseGeometry defers graph realisations and cube complexes here (provided by 4.1 and 2.2). FreeGroups owns Stallings graphs and folds, which 6.1 uses through Tau Ceti and relates to immersions without restating them. No duplication; Tau Ceti and Mathlib have no cube complex, RAAG or Salvetti complex, and nothing states §1.7.

Source independence: HW08 has the largest share, 29 of 135 source citations (21%). Its order (cube complexes, hyperplanes, local isometries, RAAGs, pathologies, specialness) is not the README's dependency order, and Layers 1–3 and 7.3–7.4 draw nothing from it. Five passages compared (HW08 Definition 3.1, Mun25 Definition 1.1, Cha07 §2.6, Lea13 Definition B.2, MN17 §2.1) are reworded, not copied.

Research link: the Summary and the Downstream consumers table tie the layers to LR24 (special cubulation of strict hyperbolization), Lin25, LW24 and JZL25 (one-relator groups), Mun25 (FW_n for random groups), MN17 and Zho20 (min–max grid complexes) and OS24 (torsion invariants). These are recent journal papers, and each locator was checked.

```text
depcheck: 29 roadmaps, 119 edges, 0 problem(s)
```

## Not verifiable

- [bridson-haefliger] (Example I.7.37, Example I.7.40, Theorem I.7.50, Theorem II.5.20): no certified copy was available. The README cites it only in remarks, through LR24, Lea13 and HW08, and those papers attribute the results as the README says.
- [HW08]: checked against the authors' corrected preprint, whose numbering the README declares, not against the journal pagination.
- [Lin25]: the locators (§2 p. 5, Definitions 2.4–2.5 p. 7, Theorem 7.2 in the introduction) were checked on an OCR text, which matched.

## Source issues

- **Misprint** in Zho20 at Appendix A, p. 37: the source says the vertex distance on I(m, k) is 3^k times the sum of \|x_i − y_i\| over i from 1 to k; it should be the sum over i from 1 to m; affects nothing.
- **Misprint** in Zho20 at Appendix A, p. 37: the source says the nearest-vertex map is n(k, l) and then evaluates n(i, j)(x) in the same sentence; it should be one pair of indices throughout; affects nothing.

## For the human reviewers

- The README cites LengthSpacesAndPointedLimitsDictionary 2.1, 3.1, 4.1 and 4.2, which are only in the open #6314; that pull request must merge first, as the stated merge order says.
