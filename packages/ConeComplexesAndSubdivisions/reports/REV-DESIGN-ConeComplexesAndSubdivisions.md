<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/26685#issuecomment-7481995353 -->
Review (claude) of 8c350c5

Verdict: needs_changes

**Source independence:** 15 passages compared with 11 sources, none shared beyond statements the mathematics forces; largest share hpps2021, 16 of about 115 locators; contents compared with hpps2021: independent (its §§1–3 have no counterpart; Layers 10–11 use its §§4.2–4.3 in the order the *Needs* lines force). Not compared: kkms1973, fulton1993, cls2011 (no text).

**Research link:** Layer 11 is the Knudsen–Mumford–Waterman theorem of Kempf–Knudsen–Mumford–Saint-Donat (1973) in the form Adiprasito–Liu–Temkin (2019) apply to polytopal complexes; Layers 1–6 are the cone complexes of Abramovich–Caporaso–Payne (2015) and Abramovich–Temkin (2019); rests on the sources read (alt2019 Step 1, acp2015 §2, abramovich-temkin2019 §3).

**For the human reviewers:** this review raises 5 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P1) With "reduced" as 6.1 defines it, the decomposition of the support and the characterization of cone complexes are both false

   Layer 6 rests on reduced diagrams: 6.1 proves the orbit decomposition and the characterization of cone complexes from them, and 6.3 concludes from the same characterization that `B(D)` is a cone complex. An implementer who takes the definition in 6.1 (lines 686–687: every face of every cone is the image of an arrow, every isomorphism is an arrow from a cone to itself, compositions are included) cannot prove either statement, because the definition does not stop two different cones of the diagram from mapping onto the same face.

   Two instances, both satisfying the three conditions. (A) Cones `0`, three rays `r`, `r'`, `s` and a quadrant `Q`, with arrows `r → Q` and `r' → Q` both onto `ℝ_{≥0}e₁`, `s → Q` onto `ℝ_{≥0}e₂`, the zero maps and the identities. The only isomorphisms are identities and all composites are present, so the diagram is reduced; its colimit is `Q`, and the relative interiors of `r` and `r'` have the same image. So `|D|` is not the disjoint union of the `σ_j° / H_j` (second bullet, lines 696–698). (B) Cones `0`, rays `r`, `r'`, `r''` and quadrants `Q`, `Q'`, with `r → Q` onto `e₁`, `r' → Q` onto `e₂`, `r → Q'` and `r' → Q'` both onto `e₁'`, `r'' → Q'` onto `e₂'`. Again reduced, and there is at most one arrow between any two cones; but in the colimit `e₁ ∼ r ∼ e₁' ∼ r' ∼ e₂`, so `Q → |D|` identifies `(t,0)` with `(0,t)`. By 1.2 every cone of a cone complex injects into the support, and no other presentation helps (a cone morphism equal on `(1,0)` and `(0,1)` sends `(2,1)` and `(1,2)` to one point, while these stay distinct in `|D|`). So the third bullet (lines 699–701) fails as well. The looseness is inherited: Abramovich–Caporaso–Payne define reduced in the same three clauses (acp2015 line 571), although their construction just before it (line 566) closes the diagram under inverses of arrows.

   The smallest change: add to the definition of a reduced diagram that two arrows with the same image have the same source and differ by an arrow of that source to itself (equivalently, `ν'⁻¹ ∘ ν` is an arrow whenever it is defined). Instances (A) and (B) are then not reduced (`r → Q` and `r' → Q`, resp. `r → Q'` and `r' → Q'`, have equal images and different sources), the diagram built in the proof of Proposition 2.6.2 (1) satisfies the extra clause, and with it "at most one arrow between two cones" gives exactly the axiom of 1.1. Instance (A) or (B) would make a good negative-control Check.

2. **F02** (P2) In 7.2, `h_P` need not be integral when "the vertices of P are lattice points", because P may have no vertices

   Section 7.1 deliberately admits polyhedra with a lineality space (its fourth Check is the half-plane), and 7.2 then says (line 802) that `h_P` is integral when the vertices of P are lattice points. For `P = {u₂ ≥ ½}` in `ℝ²`, which is nonempty, full-dimensional and cut out by one inequality with rational normal, there are no vertices, so the hypothesis holds vacuously; the normal fan is `{0}`, `ℝ_{≥0}(0,1)` and `h_P(0,1) = ½`. A consumer who applies the clause to an unbounded Newton-type polyhedron gets a false integrality statement.

   The first half of the same sentence already has the right shape. Smallest change: "integral when every minimal face contains a lattice point (for a polyhedron with vertices: when its vertices are lattice points)". With it the instance is excluded (the minimal face `{u₂ = ½}` contains no lattice point), and it would serve as a Check. Section 8.3 uses the clause only for lattice polytopes and is unaffected.

3. **F03** (P2) The routes of 11.1 and 11.2 carry a subdivision and its projectivity across a lattice alteration, and no target says this is possible

   Writing out the headline of 11.2 clause by clause, "Σ′ is regular for the lattices `N^(c)`" needs Σ′, a subdivision of Σ (a family of fans for the lattices `N_a`, by 2.1), to be a subdivision of the altered complex `(Σ, N^(c))` (fans for the lattices `N^(c)_a`). The route of 11.1 does the same twice: the barycentric subdivision of `C(X)`, built and shown projective for the lattices `N_a` (5.1), is used as a projective lattice triangulation of `c_0 X`, whose cone carries `N^(c_0)` (lines 1162–1165), and 10.3 and 10.1 are then applied to dilations of it. Section 2.4 defines the altered complex and its morphism to Σ (lines 365–367) and nothing more; 9.2 and 9.3 do not supply it either. Since a fan is a fan *for a lattice map* (`TauCeti.Toric.Fan i`), this is a statement an implementer has to prove, not a remark.

   The statement is true and short (a cone is generated by finitely many points of `N_a` exactly when it is by points of a finite-index subgroup). Smallest change: one more bullet in 2.4, "subdivisions of Σ and of an altered complex correspond, with the same cones; the correspondence preserves refinement, simplicial subdivisions, star subdivisions at points of the smaller lattices, convexity and rationality of functions, hence projectivity; regularity and multiplicities are not preserved", and 2.4 in the *Needs* of 9.3. The quadrant with `ℓ = a + 2b` already shows the last clause (regular for `ℤ²`, and for `N^(2) = 2ℤ × ℤ` regular with other primitive generators).

**Summary.** The design is mathematically careful and almost everything I computed or read agrees with it, but three points need a change before it is accepted. The definition of a reduced diagram in 6.1 is too weak for the two statements built on it (one false, P1); the integrality clause of 7.2 fails for polyhedra without vertices (P2); and the routes of 11.1 and 11.2 move subdivisions across a lattice alteration with no statement that allows it (P2). There are also five small corrections and two format notes, none blocking.

## C01 — In 2.3 the cones `σ_a ∩ f_a⁻¹(C)` alone are not closed under faces

Read as the fan in the cell a, the family "`σ_a ∩ f_a⁻¹(C)`, C a cone of `Φ'_{f(a)}`" (lines 350–351) is not a fan. For the quadrant, `f(a,b) = a + b` to the half-line and the identity subdivision, it consists of the quadrant (`C` the ray) and `{0}` (`C = 0`); the two boundary rays are missing. The intended fan in the cell a has the cones `φ_ca(σ_c ∩ f_c⁻¹(C))` for `c ≤ a` and C a cone of `Φ'_{f(c)}`, which is how Abramovich–Karu, Definition 8.3 (1), read it (σ ranges over all cones of the complex). Saying so removes the ambiguity; the statement and its Check are otherwise correct (I recomputed the two maximal cones of the Check).

## C02 — Lemma 8.7 of Abramovich–Matsuki–Rashid is stated for simplicial complexes

Section 5.2 attributes its first bullet, for every Σ with one zero cell, to that lemma, whose hypothesis is a simplicial conical complex (amr1999 line 1660). The statement of 5.2 is true without the hypothesis (the chain cones go to coordinate cones of `W`), so nothing changes in the mathematics; the citation would say "for simplicial complexes; the same map works in general".

## C03 — Ownership is assigned to roadmaps that do not exist yet

"Scope and ownership" says that ToricWeakFactorization, ToroidalEmbeddings and ToroidalSemistableReduction own certain constructions, and that flag triangulations and the effective bound "belong to a Part II" of UnimodularTriangulationsAndKnudsenMumfordWaterman (lines 1254–1255, 1277–1283). None of these is on main, an open pull request or a package on the board, so a reader looking for the owner finds nothing. Say instead that these are outside this roadmap and planned, as the "Downstream consumers" section already does for the same names.

## C04 — The comparison with LogCalabiYauPairs has no definite owner

Line 1275 gives the comparison between that roadmap's cone complex and 6.1 and 2.1 to "whichever of the two roadmaps is later in the merge order". Neither roadmap is in the merge order, and LogCalabiYauPairs (open) does not mention this roadmap, so the sentence decides nothing. Say that the comparison is not stated here; if it is wanted, it is a statement about that roadmap's `Σ(D)` and belongs with it.

## C05 — "Closed under faces and intersections" does not make the union of the polytopes the support

In 9.1 (lines 937–939) the family `[0,2]`, `[1,3]`, `[1,2]` and the points `0, 1, 2, 3` in `ℝ` is closed under faces and intersections. It is a lattice polytopal complex in the abstract sense of 9.1, but the abstract complex is a path with three edges, not the segment `[0,3]`: `[1,2]` is a face of neither longer segment. The sentence follows Abramovich–Rojas, Remark 0.7; "in which any two polytopes meet in a common face of each" is what makes the support the union.

## N01 — Two *Needs* lines omit sections their statements use

The last bullet of 9.1 uses subdivisions (2.1) and barycentric subdivisions (5.1), and 8.3 uses 2.1 and 7.1; neither *Needs* line lists them, and "Dependencies" of Layer 9 omits Layer 5. No cycle arises.

## N02 — Section 7.1 applies ScatteringDiagrams §1.1 to the dual space

That section works in a finite-dimensional real normed space; `Module.Dual ℝ V` carries no chosen norm. One clause saying which norm (any; nothing depends on it) would save the implementer a question.

## Questions for the author

- 10.1 states that `T_c` is projective over cT with an explicit function summed over the intervals of the vertex order. I checked that it is compatible on faces and linear exactly on the cells in the examples I computed, but not the general claim; is the intended source Haase–Paffenholz–Piechnik–Santos, Theorem 4.11 (3), or the weights of Theorem 2.4 as in UnimodularTriangulationsAndKnudsenMumfordWaterman §3.1?

## Verified sound

**Principles.** No route-specific shortcut, no re-planned roadmap, no algorithm, no Lean file at this stage. Layers are named by their mathematics and their order is forced by the *Needs* lines (I traced all 38); the README does not say it follows a source.

**Dependency check.** Output: `candidate: ConeComplexesAndSubdivisions is not in the merge order yet; checked as if placed after GlNLinkHomologyFunctoriality` and `depcheck: 51 roadmaps, 247 edges, 0 problem(s)`. No UPWARD or CYCLE line. No gaps are declared.

**Library declarations opened at the pins** (35 of Tau Ceti, 9 of Mathlib; all exist). Tau Ceti: `IsIntegralLattice`, `.extend`, `.extend_comp`, `.realCharacter`, `.realCharacter_injective`, `.exists_realCharacter_apply_eq` (`Geometry/Toric/Algebraic/Lattice.lean`); `IsLatticeRational`, `IsToricCone` (`Cone/Basic.lean`; toric = lattice rational and salient, no spanning condition); `IsLatticeRational.inf` (`Cone/Inf.lean`); `coneSublattice`, `hasUniqueDiv_quotient_coneSublattice` (`Cone/Sublattice.lean`); `dualSemigroup` (`DualSemigroup/Basic.lean`); `ToricRay`, `primitiveGenerator`, `IsPrimitiveGenerator`, `IsToricCone.hull_primitiveGenerator`, `IsToricCone.le_of_isFaceOf_of_sum_primitiveGenerator_mem`, `IsRegularCone.isSimplicial`, `isRegularCone_hull_image_basis` (`Ray/`); `IsRegularCone` (`Regular.lean`; some basis of N extends the primitive generators); `Fan`, `Fan.ofCone`, `Fan.ofCones`, `Fan.support`, `Fan.IsComplete`, `Fan.isFaceOf_of_le`, `Fan.inf_mem`, `Fan.bot_mem`, `FanHom`, `FanHom.leastCone` (`Fan/Basic.lean`; a fan may be empty); `Fan.IsSubdivision` (`Fan/Subdivision.lean`; same support, each cone in a cone); `Fan.starSubdivisionAlong`, `…_isSubdivision`, `Fan.isRegular_starSubdivisionAlong` (`Fan/StarSubdivision.lean`); `PointedCone.FG.finite_face` (`Geometry/Convex/Cone/Face/Finite.lean`). Mathlib: `PointedCone.IsFaceOf` (`F ≤ C` and the extreme condition), `PointedCone.IsSimplicial` (hull of a finite linearly independent set), `PointedCone.dual`, `PointedCone.hull`, `AddSubgroup.index_eq_natAbs_det`, `AddSubgroup.relIndex`, `ZSpan.fundamentalDomain` (`Ico 0 1` coordinates), `ZSpan.quotientEquiv`, `ConvexOn`. `PointedCone.fg_iff_dualFG` is not a library declaration at the pin; it is ScatteringDiagrams' own headline, and the README cites it as such.

**Cross-roadmap citations resolved** (12): ScatteringDiagrams §1.1 (rational polyhedra with real offsets, faces, recession cone, homogenization, rational Minkowski–Weyl, common refinement, `toFan`/`ofFan`); ConvexAnalysisAndDuality Conventions (`normalCone`) and §2.1 (`supportFunction`, `EReal`-valued); TopologicalCombinatorics §1.1 (Kuhn cells, the triangulation property and the hyperplanes `zⱼ ∈ ℤ`, `zᵢ − zⱼ ∈ ℤ`); UnimodularTriangulationsAndKnudsenMumfordWaterman at its open head, Conventions (all six names) and §§3.1, 3.2, 4.1–4.4; HeightsRationalPointsAndObstructions §3.15 (`|x|` "under the convex convention"); ShimuraCompactifications §§0.13–0.15 (`pol` with values 1, 1, 3); WeilConjectures §§6.3, 6.4; the two gaps of MixedHodgeModulesAndIrregularHodgeTheory and KloostermanMomentsAndPotentialAutomorphy, both addressed to AnalyticToricGeometryPartII.

**Sources read at their locators** (11 texts): CCUW §2.1, Definitions 2.1, 2.5, Remark 2.2; ACP §§2.1, 2.2, Remark 2.2.1, Proposition 2.2.2, §§2.5, 2.6, Proposition 2.6.2; AT §3.2 (1), (2), (6), §3.3, Lemma 3.4.1; AMR Definition 2.1, Lemma 8.7; AK §1.3, Lemma 4.3 and proof, Proposition 4.4 proof, Definitions 8.1–8.3; Karu §1.1, Definition 1.4, the operations and the paragraph after Conjecture 1.5 (printed pp. 112–113), §2.1 (pp. 114–115); Danilov §5.8 (p. 115), §§6.3, 6.4, 6.7 (pp. 116–117), §6.9 (p. 118), Lemma 6.9.2 (p. 119), §8.1 (p. 123), §8.2 (p. 124), Remark 8.3, pages read from the running heads; AR §0.2, Remarks 0.7–0.9, proof of Theorem 0.6, §2; HPPS §1.1 with (1.1)–(1.2), §2.1.1, Lemma 2.1, Definition 4.9, Lemma 4.10, Theorem 4.11, Lemmas 4.15, 4.16, Corollary 4.18, Theorem 4.19, Lemmas 4.21, 4.24, 4.25; ALT §3 and Step 1 of the proof of Theorem 3.3; AQ §2.1.1. Every sampled locator supports its statement, apart from C02.

**Adversarial table** (sampled targets, headlines, targets of the findings).

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| 0.1 face morphism | `2ℤ → ℤ`; zero map into a cone | image `2ℤ ≠ coneSublattice = ℤ`; image `0 = coneSublattice(⊥)` | not a face morphism; is one. Agrees |
| 0.2 barycentre | `⟨(1,0),(1,2)⟩`; square cone | `(2,2)`; `(2,2,4)` | agrees |
| 1.1 cone complex vs CCUW 2.1 | an isomorphism arrow between distinct cells | the improper face would be the image of two arrows, against (ii) | poset; equivalent |
| 1.3 slicing = morphism to half-line | quadrant, `ℓ = a` | ray `e₂` maps to `{0}`, so its target cell is the zero cell | excluded by "exactly the zero cells". Agrees |
| 2.1 characterization (converse) | three-rectangle T-junction | two edge cells with one image point: support map not injective | excluded. Holds |
| 2.2 common refinement | stars at `(1,1)`, `(1,2)` | rays `e₁,(1,1),(1,2),e₂`; 3 cones | agrees |
| 2.3 induced subdivision | `(a,b,c) ↦ (a,b+c)`; `(a,b) ↦ a+b` | `{a ≥ b+c}` = `⟨e₁,e₁+e₂,e₁+e₃⟩`, `{a ≤ b+c}` has 4 rays; second map: `{quadrant, 0}` only | Check true; wording C01 |
| 2.4 index of `N^(c)` | quadrant `a+2b`, `c=2`; ray `3t`, `c=2,3`; zero cell | `2ℤ×ℤ`, index 2, image `2ℤ`; index 2 and 1; `c/gcd(c,0) = 1` | agrees |
| 2.4 `(N^(c))^(c') = N^(cc')` | general | `{c ∣ ℓ, c' ∣ ℓ/c} = {cc' ∣ ℓ}` | holds |
| 3.1 multiplicity, box points | `⟨(1,0),(1,2)⟩`; `⟨(1,0),(−1,4)⟩`; `⟨(2,0),(0,1)⟩` | 2, `{0,(1,1)}`; 4, `{0,(0,1),(0,2),(0,3)}`; 1 | agrees |
| 3.2 index formula | `(1,1)`; `(0,2)`; `(2,2)` | det 1 = ½·2; det 2 = ½·4 but mult 1; det 2 = 1·2 | agrees; non-primitive case handled |
| 3.3 star at a ray point | square cone at `(0,0,1)` | two simplicial cones | agrees |
| 4.3 star function | quadrant at `(1,1)`; face not containing τ | `−min(a,b)`; value 0 (face property) | convex, compatible, strictly convex |
| 4.3 composite, ε | `ψ + εψ'` at `(2,3)` | `ε<1`: `−2−ε` = max of pieces; `ε=1`: two pieces equal; `ε=2`: `−4 < −3` | agrees |
| 4.3 induced = `Σ_{ψ∘f}` | pieces of C, C′ equal on the image W | then `W ∩ C' ⊆ {ψ = m_C} = C` | holds |
| 5.1 order of stars | orthant, decreasing; increasing | 6 cones through `(1,1,1)`; `⟨e₁,e₁+e₂,e₁+e₃⟩ ∌ (1,1,1)` | agrees |
| 5.2 fan embedding | `⟨(1,0),(1,2)⟩`; two disjoint rays | `(1,1) ↦ ½e_σ`; both zero cells to 0 | agrees; regular case: partial sums of a basis are a basis |
| 6.1 reduced diagrams | instances (A), (B) of R01 | interiors of `r`, `r'` coincide; `(t,0) ∼ (0,t)` in `Q` | **false as defined**: R01 |
| 6.2 subdivision of a quotient | quadrant with swap | star at `(1,2)` alone not swap-invariant | agrees |
| 6.3 `B(D)` | swap; glued rays | one 2-cone `⟨e₁,(1,1)⟩`; two 2-cones on rays `r`, `d` | agrees (given R01) |
| 7.1 normal fan | `[0,1]`; triangle; `{u₂ ≥ 0}`; whole space; segment in `ℝ²` | `ℝ_{≥0}, ℝ_{≤0}, 0`; rays `(1,0),(0,1),(−1,−1)`; `0`, `ℝ_{≥0}(0,1)`; `{0}`; a line in every cone | agrees |
| 7.1 normal cone comparison | `x ∈ relint F` | `y ∈ σ_F ⇔ ⟨v−x, −y⟩ ≤ 0 ∀v` | `σ_F = −normalCone`. Agrees |
| 7.2 `h_P` integral | `P = {u₂ ≥ ½}` | no vertices; `h_P(0,1) = ½` | **false**: R02 |
| 7.2 ideal `(x², y)` | | rays `(1,0),(0,1),(1,2)`; `h(1,2) = 2`; cone of mult 2 | agrees |
| 7.4 rays cut out P | triangle + ray `(1,1)`; strip `0 ≤ u₂ ≤ 1` | `h(1,1) = 0`, redundant; rays `(0,±1)` give the strip | agrees |
| 8.2 regular subdivision | `⟨(1,0),(1,3)⟩` | box `(1,1),(1,2)`; after `(1,1)`: mult 1 and 2; then `(1,2)` | agrees; terminates |
| 8.3 | Newton polyhedron of `(x²,y)` | star at `(1,1)`: rays `(1,0),(1,1),(1,2),(0,1)`, all det 1 | agrees |
| 9.2 dilation | `[0,1]`, `c=2`; quadrant `a+2b`, `c_0=2` | generator `c(a−o,1)` at height c; slice `(2,0)`–`(0,1)` | agrees |
| 9.3 index, transport | Reeve; triangle `(0,0),(2,0),(0,1)`; box point at height h | det `−q`; index 2, box `(1,0,1)`; coefficient `m_0−h+1 ∉ ℤ`, sum 1 | agrees with `IsNondegenerateBoxPoint` |
| 10.1 octahedron | orders `0123`, `0213` | planes `x₀+x₁=1`, `x₁+x₂=1` meet in `v₀+v₂ … v₁+v₃`; resp. `v₀+v₁ … v₂+v₃` | agrees |
| 10.2 against HPPS 4.15–4.18 | hypotheses | `c ∈ (k+1)ℕ`; `c ∈ (d+1)!ℕ`; `conv(F_i ∪ F_j) ∉ T` | match |
| 10.3 | tetrahedron `(1,1,3)` | det 3; all four facets of index 1 | carrier is the whole simplex. Agrees |
| 11.1 route, heights | cell with n vertices, `n ∣ c_0` | primitive generator of the ray of `b(τ)` for `N^(c_0)` has height `c_0` | holds; transport: R03 |
| 11.2 equivalence | rays included | `ℓ(ℤw) = cℤ ⇒ ℓ(w) = c` | both directions hold |
| 11.2 Checks | quadrant `a+2b`; two rays `ℓ = 1, 2` | `c=2`: basis `(2,0),(0,1)`, `ℓ=2`; even c: generators `cv`, `(c/2)v` | agrees |

**Downstream use.**

- Downstream use: 11.1 (the theorem Adiprasito–Liu–Temkin apply in Step 1; README Summary), 5 clauses: finite lattice polytopal complex → 9.1; dilation cmX → 9.2 with 2.4; unimodular triangulation → 9.3 with 3.1 and 2.1; projective → 4.2; a subdivision of `C(X)` read for the lattices `N^(c)` → no provider (R03).
- Downstream use: 11.2 (semistable form, Karu Definition 1.4; consumer ToroidalSemistableReduction), 5 clauses: cone complex → 1.1; slicing function → 1.3; projective subdivision → 2.1, 4.2; lattices `N^(c)` → 2.4; regular for `N^(c)` with `ℓ` onto `cℤ` → 2.1 and 2.4 once R03 is repaired.
- Downstream use: 8.2 (regular projective subdivisions; consumer LocalUniformization), 4 clauses: regular → 0.2, 2.1; projective over Σ → 4.2, 4.3; finitely many star subdivisions at lattice points → 3.3; keeps regular cells → 3.1.

**Duplication.** Searched by object (normal fan, cone complex, star subdivision, barycentric subdivision of cones) in the pinned libraries, the roadmaps on main and the open pull requests. Tau Ceti has none of the roadmap's own statements; no roadmap states the normal fan; LogCalabiYauPairs (open) builds its own `Σ(D)` as a coend and does not define cone complexes in general.

Overlap check: read UnimodularTriangulationsAndKnudsenMumfordWaterman, AnalyticToricGeometry and AnalyticToricGeometryPartII, ScatteringDiagrams, ConvexAnalysisAndDuality, LogCalabiYauPairs; one lattice polytope in `ℝ^d` (index, canonical triangulation, index reduction, the theorem) → UnimodularTriangulationsAndKnudsenMumfordWaterman, which lists the form for complexes as not treated; complexes with cellwise lattices → this roadmap; fans, star subdivisions of regular fans → Tau Ceti; rational polyhedra and common refinements in one space → ScatteringDiagrams; support functions and normal cones → ConvexAnalysisAndDuality; the cone complex of a normal crossing pair → LogCalabiYauPairs; nothing owned twice.

Source independence: 15 passages compared with 11 sources, none shared beyond statements the mathematics forces; largest share hpps2021, 16 of about 115 locators; contents compared with hpps2021: independent (its §§1–3 have no counterpart; Layers 10–11 use its §§4.2–4.3 in the order the *Needs* lines force). Not compared: kkms1973, fulton1993, cls2011 (no text).

Research link: Layer 11 is the Knudsen–Mumford–Waterman theorem of Kempf–Knudsen–Mumford–Saint-Donat (1973) in the form Adiprasito–Liu–Temkin (2019) apply to polytopal complexes; Layers 1–6 are the cone complexes of Abramovich–Caporaso–Payne (2015) and Abramovich–Temkin (2019); rests on the sources read (alt2019 Step 1, acp2015 §2, abramovich-temkin2019 §3).

## Not verifiable

- Kempf–Knudsen–Mumford–Saint-Donat (kkms1973), Fulton §3.4 (fulton1993) and Cox–Little–Schenck §11.1 (cls2011): no legal text; recorded as uncertified. Their locators were checked only as other sources quote them (Abramovich–Rojas for pp. 69, 70, 86, 91, Corollary 1.12 and Chapter III Theorem 4.1 p. 161; Abramovich–Karu for Chapter I §2 Lemma 1 p. 33; Abramovich–Caporaso–Payne for Example III.2.1).
- Elaboration: not available (this lane does not elaborate); a design has no Lean file.
- The general projectivity claim of 10.1 (see the question above) and Lemma 4.24 (2) ⇒ `T_{cc'}` were read, not recomputed beyond the examples in the table.
- Automatic checks set aside as false positives: the report that `PointedCone.fg_iff_dualFG` occurs nowhere; it is the headline of ScatteringDiagrams' own Lean file, cited as that roadmap's.

## Source issues

- **Gap** in acp2015 at §2.6, the definition of a reduced diagram before Proposition 2.6.2: the source says reduced means faces present, isomorphisms are self-maps, composites included; it should also require arrows with one image to differ by a self-map; affects a stated result.
- **Gap** in abramovich-temkin2019 at §3.3: the source says cone complexes are the generalized ones with at most one face map between two cones; it should assume a presentation closed under inverses of arrows; affects a stated result.
- **Error** in danilov1978 at §8.2, printed p. 124: the source says the new cone has multiplicity `α_j · mult(σ)`; it should be the index of the subgroup, the multiplicity being at most that, equal for a primitive point; affects a stated result.
- **Gap** in abramovich-rojas1998 at Remark 0.7: the source says a family of integral polyhedra closed under intersections and faces is a polyhedral complex; it should ask that intersections be faces of both; affects nothing.

## For the human reviewers

- Prior formalization: the README of UnimodularTriangulationsAndKnudsenMumfordWaterman (open) reports an outside Lean project proving a Knudsen–Mumford–Waterman theorem for complexes of rational cones; 11.1–11.2 state that subject. Relevant when the Lean file is written.
- Not tested: kkms1973, the primary source of 11.1 and cited eleven times, could not be read; it is checked only through later papers' quotations.
- Scope: abramovich-rojas1998, alt2019 and liu2021 are arXiv preprints; the first two carry locators for definitions and for the use of the theorem.
- Ownership: the gaps of MixedHodgeModulesAndIrregularHodgeTheory and KloostermanMomentsAndPotentialAutomorphy name AnalyticToricGeometryPartII as supplier of the normal fan; this design states it (7.1, 7.4, 8.3).
- Ownership: 10.1–10.3 state for complexes what UnimodularTriangulationsAndKnudsenMumfordWaterman §§3.2, 4.1–4.3 state for one polytope; the special case stays in the earlier roadmap.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "8c350c5ff98811d1b40fb395c441dc80d2e9564a", "job": "REV-DESIGN-ConeComplexesAndSubdivisions", "model": "fable", "worker": "chris-x29"} -->
