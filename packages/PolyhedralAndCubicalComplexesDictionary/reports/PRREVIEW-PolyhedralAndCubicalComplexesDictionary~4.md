# Review of PolyhedralAndCubicalComplexesDictionary (pull request #6414 at f79c257)

**Verdict:** accepted

**Summary.** Accepted: no statement of the README or of the new `Suggested.lean` was found false. The cube-complex definitions now in Lean (gluing conditions (a) and (b), corners, nonpositive curvature, CAT(0), the ℓ¹ and ℓ² string pseudometrics, property FW_n) say what the README says, and the four sorried theorems are true as stated and none closes in one tactic. There are two small corrections, both about the pull request's description, which still describes the earlier head (`Suggested.lean` empty, a rename in AlgebraicTopology's Lean file), and one format note; none blocks. Four facts are left for the human reviewers.

## C01 — The description says `Suggested.lean` declares nothing, while the head states four theorems and twenty-two definitions

A reader of the description expects an empty Lean file and no build-tested statement. The description says "Neither Mathlib nor Tau Ceti has a polyhedral or cube complex at the pins, so `Suggested.lean` states none of these and says why", "`Suggested.lean` declares nothing, and its docstring says which carrier each headline lacks", and "the targeted Lake build succeeds with no warning". At this head `TauCetiRoadmap/PolyhedralAndCubicalComplexesDictionary/Suggested.lean` defines `CubeComplex` and what the statements need, and states `CubeComplex.ell1Dist_eq_edist_oneSkeleton`, `CubeComplex.ell2Dist_le_ell1Dist`, `CubeComplex.ell1Dist_le_sqrt_mul_ell2Dist` and `HasPropertyFW.of_succ`; it elaborates with four `sorry` warnings.

Text that would be right: "`Suggested.lean` defines cube complexes and states the cubical-metric headline (three theorems) and FW_(n+1) ⇒ FW_n, each with `sorry`; its docstring says why the length-structure, subdivision and Salvetti headlines are not statable at the pins. The targeted build succeeds with `sorry` as its only warning."

## C02 — The description reports a change to AlgebraicTopology's `Suggested.lean` that the head no longer makes

The description says "The only other change in that folder is in its `Suggested.lean`, where the deprecated Mathlib name `continuous_subtype_val` becomes `continuous_subtypeVal` in three places", and its validation paragraph lists `TauCetiRoadmap/AlgebraicTopology/Suggested.lean` among the paths changed. At this head the pull request changes one file outside the roadmap folder, `TauCetiRoadmap/AlgebraicTopology/README.md` (66 added lines, the new §1.7); AlgebraicTopology's `Suggested.lean` is as on main. Deleting the sentence about the rename and the second path makes the description agree with the diff.

## N01 — The locator given for strings in 2.2 does not define them

In 2.2 (line 276) the definition of strings and of their infimum is followed by "LR24, §2.1.4, p. 14, where K is given this intrinsic pseudometric". That paragraph of LR24 (LR24 line 638) says only that the cell metrics glue to a complete geodesic metric when there are finitely many shapes; it has no strings. Lea13, Appendix A, p. 23 (Lea13 line 1033), which 2.2 cites two paragraphs later, defines strings and the pseudometric in these terms; adding it to the parenthesis would give a locator for the definition itself.

## Previous findings

The previous review, of `f742325`, had no finding. Its other remarks:

- C01 (the description stated d₂ ≤ d₁ ≤ √n·d₂ without n ≥ 1) — repaired: the description now reads "d₂ ≤ d₁ ≤ √n·d₂ in dimension at most n, for n ≥ 1".
- N01 (locator for strings in 2.2) — not repaired: line 276 still cites LR24, §2.1.4, p. 14 alone; written again above as N01.
- N02 (the kernel statement of AlgebraicTopology §1.7 is in no Lean file) — not taken up, which was the author's choice; not raised again.

## Verified sound

| target | README or Lean states | computed here | agrees |
|---|---|---|---|
| 1.1 Model spaces | M_4: d(e₁,e₂)=π/4; identity M_κ→M_κ′ dilation of ratio √(κ/κ′); M_κ⁰ two points (κ>0), one point (κ≤0) | d_κ=κ^(−1/2)·d₁, so d_κ′/d_κ=√(κ/κ′); arccos 0/2=π/4; ℍ⁰={x₀=1} | yes |
| 1.2 Convex cells | octant: 3 vertices, 3 edges, 7 faces; e₁, −e₁ span no cell; right triangle has 2 self-isometries | 3+3+1=7; d(c,e₁)+d(c,−e₁)=π for all c; edge lengths 1,1,√2 fix the right-angle vertex | yes |
| 2.2 Weak topology, string pseudometric | torus: vertex–centre √2/2; ray: d(v_m,v_n)=2^(1−m)−2^(1−n), point of edge k at ≥2^(−k−1) from v_n, n≥k+2 | Σ_{k=m}^{n−1}2^(−k)=2^(1−m)−2^(1−n); 2^(−k)−2^(1−n)≥2^(−k−1) | yes |
| 3.1 Complexes of simplices | simplicial ⇔ strict; two-triangle torus χ=0 | canonical isometry fixing vertices is the identity; common-vertex faces have equal images; 1−3+2=0 | yes |
| 3.4 Flag, clique, full | ∂Δ² not flag, 4-cycle flag; {ab, c} not full in 4-cycle | 3 pairwise joined vertices, no 2-face; max clique of C₄ is 2; bc has both ends present | yes |
| 5.1 Links of cells | dim Lk(F,C)=dim C−dim F−1; hyperbolic segment: link is the point (0,1) | 1−0−1=0; [(0,1),(0,1)]=−1, unit for −[·,·], no unit vector for [·,·] | yes |
| 5.2 Vertex links | torus link: 4-cycle a,b,ā,b̄; bigon for two squares on two consecutive edges | four corners give edges {a,b},{ā,b},{ā,b̄},{a,b̄}; two corners with one germ pair | yes |
| 6.1 Graph immersions | 2-cycle labelled a,a covers one-petal rose; segment → rose immersion, not covering | each vertex has darts a, a⁻¹: bijective; segment ends have 1 dart against 2 | yes |
| 6.3 Combinatorial maps; `IsCombinatorialMap` | ∂square → square is an immersion, not a local isometry | two boundary germs at a corner: adjacent in the square's link, not in the 4-cycle's; image not full | yes |
| 7.2 CAT(0); `IsCAT0` | product of CAT(0) is CAT(0) with no finiteness; torus not CAT(0) | compact image lies in a product of finite subcomplexes, where weak = product topology; π₁(torus)=ℤ² | yes |
| 7.3 `ell1Dist_eq_edist_oneSkeleton` | on vertices d₁ = `oneSkeleton.edist`, ∞ included | two 0-cubes: no string, ⨅∅=⊤; no walk, edist=⊤. `[0,1]`: 1=1. x=y: 0=0. Potential φ is 1-Lipschitz | yes |
| 7.3 `ell2Dist_le_ell1Dist`, `ell1Dist_le_sqrt_mul_ell2Dist` | d₂≤d₁; d₁≤√n·d₂ for 1≤n, dimension≤n | corners of `[0,1]^n`: √n≤n=√n·√n. n=0, two points: ⊤≤0·⊤=0 false, excluded by 1≤n | yes |
| 7.1 `IsNonpositivelyCurved` (corner reading) | three clauses: distinct germs, same germs ⇒ same simplex, flag | torus: passes all three; bigon: fails clause 2; ∂`[0,1]³`: fails clause 3; square with (t,0)~(0,t): fails clause 1 | yes |
| 7.4 `HasPropertyFW`, `HasPropertyFW.of_succ` | FW_(n+1) ⇒ FW_n; FW_0 for every group; ℤ fails FW_1 | X×`[0,1]`: dimension n+1, index type in the same universe, fixed point projects; 0-dim connected = point; translations of ℝ | yes |
| 8.1 Hyperplanes | torus: two hyperplanes, carrier the whole torus, Munro's carrier map not an embedding | midline x=1/2 is a circle; both boundary circles of H×`[−1,1]` map onto loop b | yes |
| 8.2 Pathologies | Klein square: a one-sided, direct self-osculation at (v;a,ā); Möbius: core one-sided, no osculation | word a b a b⁻¹: a∥ā, b∥b, link a,b,ā,b̄; Möbius links b,s,t̄ and b̄,s̄,t, s∥s̄, oriented walls {b,t},{b̄,t̄} | yes |
| 9.2 Salvetti (headline, README only) | class of the square's boundary is t⁻¹s⁻¹ts, conjugate of ⁅s,t⁆⁻¹ | `mul_def`: p*q is q then p, so s,t,s⁻¹,t⁻¹ read as t⁻¹s⁻¹ts; (ts)⁻¹(tst⁻¹s⁻¹)(ts)=t⁻¹s⁻¹ts | yes |
| 9.3 Special | S_Γ special, not C-special; two-sheeted cover of Klein square not HW-special | oriented wall of each loop is that loop; cover: {a₀,ā₁} one oriented wall, a₀,ā₁ opposite in link a₀,b₀,ā₁,b̄₀ | yes |
| 9.4 Special groups | Klein bottle group virtually compact special; universe reduction keeps specialness | bab⁻¹=a⁻¹, ⟨a,b²⟩≅ℤ² of index 2; full links keep osculations, crossing H₁≠H₂ stay distinct in X | yes |
| Headlines 1, 2 (length structure; subdivision, Hausdorff, CW) | not statable: model spaces for κ≠0 absent | pinned Tau Ceti hyperboloid has no distance; Mathlib sphere metric is chordal; Tau Ceti round distance needs n≠0 | yes |
| Description (C01, C02) | "declares nothing"; rename in AlgebraicTopology Lean | head: 26 declarations, 4 `sorry`; diff against main outside the folder is one README, 66 lines | no (C01, C02) |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | LengthSpacesAndPointedLimitsDictionary 2.1 | yes, at its open head | yes | `Rescaled c X`, metric c·d, dilation of ratio c |
| 1.1 | LengthSpacesAndPointedLimitsDictionary 3.1 | yes, at its open head | yes | `AngleSphere n` a metric space for every n, S⁰ two points at distance π |
| 1.1 | SpecialFunctionsRankOneSymmetricSpaces 2.1 | yes, on main | yes | arcosh [x, y] is a metric on ℍⁿ, the Riemannian distance of the hyperboloid model, n ≥ 1 |
| 3.1 | LengthSpacesAndPointedLimitsDictionary 4.1 and 4.2 | yes, at its open head | yes | piecewise Riemannian metrics; length pseudometric d_g; the 1/n and ray examples |
| 9.2 | AlgebraicTopology §1.7 (added by this pull request) | yes, at this head | yes | kernel = normal closure for any X; presentation for a wedge of circles with given loops |

- Downstream use: Mun25, Definition 1.1 (G has FW_n), 4 clauses: group → Mathlib; cubical action → 7.4, 6.3, `IsCombinatorialMap`; n-dimensional CAT(0) cube complex → 7.2, `IsCAT0`, `dimension`; fixed point → 7.4. In Lean: `HasPropertyFW`; the test statements `¬ HasPropertyFW (Multiplicative ℤ) 1` and `HasPropertyFW G 0` elaborate with no further hypothesis.
- Downstream use: LR24, p. 2 (G virtually compact special), 4 clauses: finite-index subgroup → Mathlib `Subgroup.FiniteIndex`; fundamental group → Mathlib; finite special cube complex → 9.3, 8.2, 7.1; universe of the complex → Conventions, 9.4. Not in Lean: specialness needs the hyperplanes of Layer 8, as the module docstring says.
- Source locators checked against the text: 50 (LR24 7, Mun25 6, HW08 14, Lea13 10, Cha07 5, Hat02 3, Lin25 3, LW24 1, Zho20 1), all at the stated theorem and printed page.
- Library names: the 126 library names in code font in the README were searched at the pins and all found; opened: `FundamentalGroup.mul_def` (`Mathlib/AlgebraicTopology/FundamentalGroupoid/FundamentalGroup.lean`), `SimpleGraph.edist` (`Mathlib/Combinatorics/SimpleGraph/Metric.lean`), `TauCeti.SerreGraph.dist` (`TauCeti/Combinatorics/Graph/Serre/Dist.lean`, 0 when no path), `TauCeti.IsLengthSpace`, `TauCeti.riemannianEDist_sphere` (needs n ≠ 0), `TauCeti.hyperboloid`.
- Cross-roadmap citations resolved: the 5 rows above; the roadmaps named under "Compared, not consumed" and "Downstream consumers" exist on main or as open pull requests.
- Elaboration: `Suggested.lean` elaborates with four `sorry` warnings and nothing else; the elaborated types of its 26 declarations were compared with the README and none lost a binder; no `set_option`, no sorried definition.
- One-tactic probe: `rfl`, `simp`, `simp` with the definitions unfolded, `infer_instance`, `exact le_rfl` and `aesop` each fail on all four theorems.
- Dependency check: `depcheck: 35 roadmaps, 137 edges, 0 problem(s)`; no UPWARD or CYCLE line. The worker's automatic checks all passed.
- Duplication: neither pinned library has a cube complex, a Salvetti complex or a right-angled Artin group; no other roadmap, on main or open, defines cube complexes.

Overlap check: read LengthSpacesAndPointedLimitsDictionary, CoarseGeometryOfGroupsDictionary, GraphsOfSpaces, FreeGroupsAndLimitGroups, FinitenessAndDualityOfGroups; nothing shared (CoarseGeometryOfGroupsDictionary names this roadmap as the owner of cube complexes).

Source independence: 16 passages compared with 9 sources, none shared beyond what the mathematics forces; largest share HW08, 20 of 93 locators in the layers; contents compared with HW08 (sections 2 to 4 against Layers 6 to 9): independent, the layers also drawing on LR24, Mun25, Lea13 and Cha07 for the same notions.

Research link: the layers supply the vocabulary in which Lafont–Ruffoni (2024) state special cubulation of strict hyperbolization, Munro (2025) property FW_n for random groups, Linton (2025) and Louder–Wilton (2024) one-relator results, and Marques–Neves (2017) and Zhou (2020) min–max sweepouts; README Downstream consumers table, with LR24, Mun25, Lin25, LW24 and Zho20 opened at the locators.

## Not verifiable

- [bridson-haefliger] (Definition I.7.37, Example I.7.40, Theorems I.7.50 and II.5.20): no readable copy; cited only in remarks, through LR24, Lea13 and HW08.
- [HW08]: checked against the authors' corrected preprint, whose numbering the README declares, not against the journal pagination.
- [OS24] p. 12, [JZL25] §2.4, [MN17] §§2.1 and 2.12, [LW24] Definitions 2.6–2.13 and Remark 2.14, [Hat02] Exercise 23, Proposition 1.26 and Corollary 1.28: outside the sample, not opened in this round.

## Source issues

- **Misprint** in Zho20 at Appendix A, p. 37: the source says the vertex distance on I(m, k) is 3^k times the sum of \|x_i − y_i\| over i from 1 to k; it should be the sum over i from 1 to m; affects nothing.
- **Misprint** in Zho20 at Appendix A, p. 37: the source says the nearest-vertex map is n(k, l) and then evaluates n(i, j)(x) in the same sentence; it should be one pair of indices throughout; affects nothing.

## For the human reviewers

- The README cites LengthSpacesAndPointedLimitsDictionary 2.1, 3.1, 4.1 and 4.2, which exist only in the open pull request #6314; it must merge first, as the description's merge order says.
- `TauCetiRoadmap/PolyhedralAndCubicalComplexesDictionary/Suggested.lean` states two of the five headlines (cubical metrics, FW descent); its docstring gives the missing carriers for the other three (model spaces for κ ≠ 0; the Salvetti complex as a term).
- Bridson–Haefliger's book was not read (no legal copy); the README uses it only for remarks, through LR24, Lea13 and HW08.
- HW08 is cited by the numbering of the authors' corrected preprint, read from a page of one of its authors; the journal's pagination was not compared.
