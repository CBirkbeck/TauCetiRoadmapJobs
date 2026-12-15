# Review of PolyhedralAndCubicalComplexesDictionary (pull request #6414 at 7cbd246)

**Verdict:** accepted

**Summary.** Accepted: this head is the one the previous review read, and a second full pass over the README, the empty `Suggested.lean` and the supplier addition AlgebraicTopology §1.7 found no false, unsupported or unowned statement. The worked examples and the five headline statements held when recomputed, the sampled locators are where the README says, and every cross-roadmap citation names a section that states what is used. One small correction (the pull-request description, unchanged since the previous review) and two format notes remain, none blocking; the human reviewers have three facts to weigh.

## C01 — The pull-request description still misdescribes `Suggested.lean` and the diff

The previous review's only remark is not repaired: the description is unchanged. It says "the Lean states only real-bodied definitions and theorems statable against the pinned Mathlib and Tau Ceti" and that the build has "`sorry` as the only warning". At this head `TauCetiRoadmap/PolyhedralAndCubicalComplexesDictionary/Suggested.lean` declares nothing and elaborates with no warning; the same description says so correctly one paragraph earlier ("`Suggested.lean` states none of these and says why"). The validation line also reports that the diff touches no path outside the roadmap folder (zero paths), while the pull request changes `TauCetiRoadmap/AlgebraicTopology/README.md` (65 added lines, the new §1.7), as its own "Supplier additions" paragraph states.

Replace the first two clauses by "`Suggested.lean` declares nothing; its docstring says which carrier each headline lacks, and it elaborates with no warning", and the last by "the only path outside the folder is the supplier addition `TauCetiRoadmap/AlgebraicTopology/README.md`".

## N01 — The locator given for strings in 2.2 does not define them

In 2.2 (line 276) the definition of strings and of their infimum is followed by "LR24, §2.1.4, p. 14, where K is given this intrinsic pseudometric". That paragraph of LR24 only says that the cell metrics glue to a complete geodesic metric when there are finitely many shapes; it defines neither strings nor the infimum. Lea13, Appendix A, p. 23, which 2.2 cites two paragraphs later for another purpose, defines strings and the pseudometric in these terms. Adding it to the parenthesis would give the reader a locator for the definition itself.

## N02 — The kernel statement of AlgebraicTopology §1.7 is statable at the pins and is in no Lean file

The one statement of this pull request whose carriers all exist at the pins is the kernel statement of the new §1.7. Written against `TauCeti.TwoCellAttachment.incl`, `FundamentalGroup.map`, `FundamentalGroup.fromPath` and `Subgroup.normalClosure`, it elaborates with `sorry` as its only warning, with no hypothesis on X and the index type in its own universe. Layer 1 of AlgebraicTopology carries no signatures, so nothing requires it; the author would have the choice of appending it to `TauCetiRoadmap/AlgebraicTopology/Suggested.lean` so that the statement 9.2 rests on is tested by the build.

## Verified sound

Previous review: no finding; C01 (description) not repaired, raised again above. The folder is unchanged since that review (0 changed lines).

| target | README states | computed here | agrees |
|---|---|---|---|
| 2.1 conditions (a), (b) | cyclic triangle satisfies (a); folded-edge triangle violates it | composite of the three edge gluings sends v₀→v₁→v₂→v₀ three times: identity on the edge; the flip fixes only the midpoint, so 2-to-1 | yes |
| 2.1 Tau Ceti comparison | bounded `TauCeti.FinitePolyhedralComplex` is a finite strict M_0-complex | `face_closed`, `inter_face` read at the pin; two cells sharing a relative-interior point: F ∩ F′ is a face of F through an interior point, so F = F′ | yes |
| 2.2 Checks | d_K(a,b) = 0; ray distances 2^(1−m) − 2^(1−n), no limit; torus √2/2 and 1/2 | inf 1/n = 0; Σ_{i=m}^{n−1} 2^(−i) = 2^(1−m) − 2^(1−n); edge [v_(k+1), v_(k+2)] has length 2^(−k−1); half-diagonal √2/2 | yes |
| 2.2 headline (length space) | (K, d_K) is a length space, ∞ allowed | `TauCeti.IsLengthSpace`: edist = inf of variations of joining curves; no string ⇒ no curve, both ∞; a string of length ℓ gives a curve of variation ≤ ℓ | yes |
| 3.1 simplicial ⇔ strict | equivalence; two-triangle torus χ = 0 | bigon: regular, two edges meet in two points (no face) and share their vertex set: both properties fail together; 1 − 3 + 2 = 0 | yes |
| 3.2 Checks | triangle: 7, 12, 6; one-vertex circle: K′ bigon, K″ 4-cycle | 3+3+1 = 7; 6+6 = 12; 6; χ = 1; K′ has 2 vertices, 2 edges with equal ends; K″ has 4 vertices, 4 edges | yes |
| 3.2–3.3 headline (subdivision, CW) | K″ simplicial, weak topology Hausdorff | K′ has distinct vertices (open cells of distinct dimensions); a chain then sits uniquely in its top simplex; one subdivision is not enough (bigon) | yes |
| 3.4 | 4-cycle flag, empty triangle not; Rips for r < 0 has no faces | no three pairwise adjacent vertices in C₄; `ripsComplex` faces need dist ≤ 2r, false for singletons when r < 0 | yes |
| 5.1 | link of e₁ in the arc of length π/4 is e₂; hyperbolic segment link is (0,1) | T = {y ≥ 0}, N = ℝe₂, T ∩ N = ℝ≥0·e₂; without −e₁ the cone meets ℝe₂ in 0; [(0,1),(0,1)] = −1 | yes |
| 5.2 | torus link a 4-cycle of length 2π; two squares on two consecutive edges give a bigon | word a b a⁻¹ b⁻¹: corners ab, āb, āb̄, ab̄; 4·π/2 = 2π; two germs joined by two corners | yes |
| 6.1 | 2-cycle labelled a covers the one-petal rose; segment immerses, no covering | each vertex of the 2-cycle has darts a, a⁻¹: bijective; an end of the segment has 1 dart against 2; `IsFolded` is injectivity on outgoing darts | yes |
| 7.1 | `∂[0,1]³` not nonpositively curved; products of graphs are | link: 3 pairwise joined vertices, no 2-simplex; join of two discrete sets is complete bipartite, triangle-free | yes |
| 7.2 | fan CAT(0); one-square torus not | fan contracts to its centre; torus is a product with a finite factor, and `TauCeti.simplyConnectedSpace_prod_iff` needs both circles simply connected | yes |
| 7.3 headline | d₂ ≤ d₁ ≤ √n·d₂ for n ≥ 1; d₁ = combinatorial distance on vertices | corners of `[0,1]^n`: d₁ = n, d₂ = √n; n = 0: ∞ ≤ 0·∞ = 0 false; ℓ¹(z,v) = ℓ¹(z,v′) + ℓ¹(v′,v) for the projection v′ | yes |
| 7.3 grid Check | vertices of I(m, k) at combinatorial distance 3^k·Σ\|xᵢ − yᵢ\| | edges have length 3^(−k), so the edge count is 3^k times the ℓ¹ distance, sum over all m coordinates | yes |
| 7.4 headline | FW_(n+1) ⇒ FW_n; ℤ lacks FW_1 | X × `[0,1]^(n−m)` has dimension m + (n − m) = n and is CAT(0) by 7.2; (x, c) fixed ⇒ x fixed; k + x = x has no solution for k ≠ 0 | yes |
| 8.2 | Klein-bottle square: a one-sided, direct self-osculation; b only indirect. Möbius band links b,s,t̄ and b̄,s̄,t | word a b a b⁻¹: corners ab, āb, ab̄, āb̄; bottom → a, top → ā; sides ↑ b, b. Möbius corners: bs, st̄; b̄s̄, s̄t; s ∥ s̄ | yes |
| 9.2 headline | boundary loop has class t⁻¹s⁻¹ts, conjugate of ⁅s,t⁆⁻¹; 3-torus link is the octahedron | `mul_def`: p * q is q then p, so s,t,s̄,t̄ gives t⁻¹s⁻¹ts; (ts)⁻¹·tst⁻¹s⁻¹·ts = t⁻¹s⁻¹ts; 6 vertices, 12 edges, 8 triangles | yes |
| 9.3 | two-sheeted cover: walls {a₀,ā₁}, {a₁,ā₀}, {b₀,b₁}, {b̄₀,b̄₁}; link at v₀ a₀,b₀,ā₁,b̄₀ | squares a₀b₁a₁b₀⁻¹, a₁b₀a₀b₁⁻¹ give corners a₀b₀, ā₁b̄₀, ā₁b₀, a₀b̄₀ at v₀; a₀, ā₁ not adjacent, one oriented wall | yes |
| 9.3 Salvetti special | every hyperplane two-sided, only indirect self-osculation, no inter-osculation | oriented wall of s is {s}; s⁺, s⁻ lie in different oriented walls; adjacent s, t: all four germ pairs span corners; otherwise no crossing | yes |
| 9.4 | Klein bottle group has ⟨a, b²⟩ ≅ ℤ² of index 2 | bab⁻¹ = a⁻¹ gives b²ab⁻² = a; cosets ⟨a,b²⟩ and b⟨a,b²⟩ exhaust aᵐbⁿ | yes |
| AlgebraicTopology §1.7 | kernel is the normal closure, not the subgroup generated; holds for any X | w = b⁻¹a⁻¹ba; a w a⁻¹ = ab⁻¹a⁻¹b, reduced of length 4, not w^{±1}; wᵏ has length 4\|k\|; statement elaborates at the pins with no hypothesis on X | yes |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | LengthSpacesAndPointedLimitsDictionary 2.1 | yes (open pull request head 558cdec) | yes | `Rescaled c X` with the metric c·d for c > 0 |
| 1.1 | LengthSpacesAndPointedLimitsDictionary 3.1 | yes | yes | `AngleSphere n` a metric space for every n; S⁰ two points of diameter π |
| 1.1 | SpecialFunctionsRankOneSymmetricSpaces 2.1 | yes (main) | yes | `hyperboloid`, `hyperbolicDist` = arcosh [x, y], a metric on ℍⁿ, n ≥ 1; n = 0 handled in 1.1 itself |
| 2.2 (Checks) | LengthSpacesAndPointedLimitsDictionary 4.2 | yes | yes | comparison only; the two-edge 1/n example is there |
| 3.1 | LengthSpacesAndPointedLimitsDictionary 4.1 | yes | yes | piecewise Riemannian metrics on abstract simplicial complexes, no finiteness |
| 3.1 | LengthSpacesAndPointedLimitsDictionary 4.2 | yes | yes | length pseudometric of simplexwise C¹ paths |
| 9.2 | AlgebraicTopology §1.7 (added by this pull request) | yes | yes | kernel = normal closure for any X and index type; presentation for a wedge of circles with given loops |
| AlgebraicTopology §1.7 | AlgebraicTopology §1.3 | yes | yes | based presentation with path-connected pairwise intersections |
| AlgebraicTopology §1.7 | AlgebraicTopology §1.4 | yes | yes | two-open pushout with `TauCeti.ker_vanKampenLift` |
| AlgebraicTopology §1.7 | AlgebraicTopology §1.5 | yes | yes | wedge-of-circles free-group equivalence |

Downstream use: π₁(S_Γ, v) ≃* A_Γ (Summary, third headline), 8 clauses: simple graph on any type → Mathlib `SimpleGraph`; A_Γ → 9.1; S_Γ → 9.2 on 4.1 and 2.1; weak topology → 2.2; base vertex → 9.2; π₁ → Mathlib `FundamentalGroup`; reduction to the 2-skeleton → 3.3; kernel of the attachment → AlgebraicTopology §1.7 (elaborated in a probe against `TauCeti.TwoCellAttachment`).
Downstream use: "G has FW_n" as Mun25 Theorem 1.2 needs it, 6 clauses: group → Mathlib; cubical action → 7.4 through the automorphisms of 6.3; dimension n → 2.1; CAT(0) cube complex → 7.2 (7.1, 5.2, 3.4, Mathlib `SimplyConnectedSpace`); fixed point of the space → 7.4; universe of the complexes → Conventions.
Downstream use: "G is virtually compact special" as LR24 p. 2 and Lin25 Theorem 7.2 use it, 5 clauses: finite-index subgroup → Mathlib `Subgroup.FiniteIndex`; π₁ at a point → Mathlib, base-point independence in 9.4; nonempty connected finite cube complex → 2.1, 4.1; special → 9.3 (8.2, 7.1); universe → Conventions. The README states that LR24's cubical form differs by cubical subdivision, which it does not treat.

- Source locators checked against the text: about 55 distinct ones, in LR24, Mun25, HW08, Lea13, Hat02, Cha07, Lin25, LW24, MN17, Zho20 (every locator of the 15 sampled sections; printed page numbers read from the running heads).
- Library declarations opened at the pin: about 50 (among them `FundamentalGroup.mul_def` in `Mathlib/AlgebraicTopology/FundamentalGroupoid/FundamentalGroup.lean`, `AbstractSimplicialComplex` in `Mathlib/AlgebraicTopology/SimplicialComplex/Basic.lean`, `TauCeti.FinitePolyhedralComplex`, `TauCeti.ripsComplex`, `TauCeti.StallingsGraph.IsFolded`, `TauCeti.IsLengthSpace`, `TauCeti.SerreGraph.dist`, `TauCeti.TwoCellAttachment`, `TauCeti.simplyConnectedSpace_prod_iff`); every name exists and says what the README relies on.
- Library claims of absence checked: no cube complex, right-angled Artin group, Salvetti complex or hyperboloid distance in the pinned Mathlib or Tau Ceti; no kernel statement for `TauCeti.TwoCellAttachment`.
- Cross-roadmap citations resolved: 10 supplier rows above, and the 8 comparison citations of the scope section (ConeComplexesAndSubdivisions 9.1, CombinatorialHeegaardFloer 4.1, ReductiveGroups Layer 11, GeometricTopology 7.4, ClassifyingSpaces Layer 2, CATZeroSpaces, CoarseGeometryOfGroupsDictionary, LengthSpacesAndPointedLimitsDictionary Layer 4).
- README Checks recomputed: all of those of the 15 sampled sections and of 1.1, 1.2, 4.1, 4.2, 9.1, 9.2, including the rows above.
- `Suggested.lean` elaborates against the pins with no error and no warning; it declares nothing, so there was no declaration for the one-tactic probe or for a signature comparison.
- Automatic checks: all passed. Dependency check: `depcheck: 29 roadmaps, 119 edges, 0 problem(s)`.
- Diff outside the roadmap folder: only AlgebraicTopology §1.7, placed after §1.6 at the end of Layer 1, before its Examples; no old line changed.

Overlap check: read LengthSpacesAndPointedLimitsDictionary, CoarseGeometryOfGroupsDictionary, FreeGroupsAndLimitGroups, GraphsOfSpaces, TeichmullerGeometry; nothing shared. LengthSpacesAndPointedLimitsDictionary excludes M_κ-complexes and cube complexes; CoarseGeometryOfGroupsDictionary hands cube complexes and metric graphs to this roadmap (4.1, 2.2); FreeGroupsAndLimitGroups owns Stallings graphs, which 6.1 uses through Tau Ceti.

Source independence: 14 passages compared with 9 sources (LR24 §§2.1.1, 2.1.3; Mun25 Definition 1.1, §2.2; HW08 Definitions 2.1, 3.1, 3.2; Lea13 Definition B.2, Appendix A; Hat02 §2.1 Exercise 23; LW24 Definitions 2.12, 2.13; MN17 §2.1; Cha07 §2.6), none shared beyond what a definition forces; largest share HW08, 23 of 97 locators in the layers; contents compared with HW08 (cube complexes, hyperplanes, 2-skeleta, local isometries, Artin groups, pathologies, specialness): independent, the README places maps before curvature, hyperplanes before Artin groups, and Layers 1–3, 4.2, 7.3, 7.4 draw nothing from it.

Research link: the layers supply the vocabulary in which Lafont–Ruffoni (2024) state special cubulation of strict hyperbolization, Munro (2025) property FW_n for random groups, Linton (2025) and Louder–Wilton (2024) one-relator results, and Marques–Neves (2017) and Zhou (2020) min–max sweepouts; README Downstream consumers table, each locator opened.

## Not verifiable

- [bridson-haefliger] (Definition I.7.37, Example I.7.40, Theorems I.7.50 and II.5.20): no readable copy; cited only in remarks, and LR24, Lea13 and HW08 attribute these results as the README says.
- [HW08]: checked against the authors' corrected preprint, whose numbering the README declares, not against the journal pagination.
- [Lin25]: the cached text is partly recognised by OCR; §2 p. 5, Definitions 2.4–2.5 p. 7 and Theorem 7.2 p. 2 are legible there and match.
- [OS24] p. 12 and [JZL25] §2.4 p. 9: outside the sample, not reopened in this round.

## Source issues

- **Misprint** in Zho20 at Appendix A, p. 37: the source says the vertex distance on I(m, k) is 3^k times the sum of \|x_i − y_i\| over i from 1 to k; it should be the sum over i from 1 to m; affects nothing.
- **Misprint** in Zho20 at Appendix A, p. 37: the source says the nearest-vertex map is n(k, l) and then evaluates n(i, j)(x) in the same sentence; it should be one pair of indices throughout; affects nothing.

## For the human reviewers

- The README cites LengthSpacesAndPointedLimitsDictionary 2.1, 3.1, 4.1 and 4.2, which exist only in the open pull request #6314; it must merge first, as the description's merge order says.
- `TauCetiRoadmap/PolyhedralAndCubicalComplexesDictionary/Suggested.lean` declares nothing: no statement of this roadmap is tested by the build, since neither pinned library has a polyhedral or cube complex.
- Bridson–Haefliger's book was not read (no legal copy); the README uses it only for remarks, through LR24, Lea13 and HW08.
