<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/26685#issuecomment-7482974495 -->
Review (claude) of 162c4d3

Verdict: accepted

**Source independence:** 21 passages compared with 11 sources, none shared beyond what the mathematics forces (the longest run is five words, in the three clauses of a reduced diagram); largest share hpps2021, 20 of about 155 citations; contents compared with hpps2021: independent (its §§1–3 have no counterpart, and Layers 10–11 use its §§4.2–4.4 in the order the *Needs* lines force: 10.2 needs 10.1, 10.3 needs 10.2, 11.1 needs 10.3). Not compared: kkms1973, fulton1993, cls2011 (no text).

**Research link:** Layer 11 is the Knudsen–Mumford–Waterman theorem of Kempf–Knudsen–Mumford–Saint-Donat (1973) in the form Adiprasito–Liu–Temkin (2019) apply in Step 1 of their Theorem 3.3; Layers 1–6 are the cone complexes of Abramovich–Caporaso–Payne (2015) and Abramovich–Temkin (2019). Rests on the sources read (alt2019, acp2015 §2, abramovich-temkin2019 §3).

**For the human reviewers:** this review raises 5 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The three findings of the first round are repaired, and the repairs hold on the instances that refuted the original text. I recomputed every statement the repairs changed or added, the sampled targets and the headlines, and found nothing false, vacuous or unowned. The design is accepted with two small corrections and three format notes, none blocking; no supplier gap is declared, so the acceptance is unconditional.

Source independence: 21 passages compared with 11 sources, none shared beyond what the mathematics forces (the longest run is five words, in the three clauses of a reduced diagram); largest share hpps2021, 20 of about 155 citations; contents compared with hpps2021: independent (its §§1–3 have no counterpart, and Layers 10–11 use its §§4.2–4.4 in the order the *Needs* lines force: 10.2 needs 10.1, 10.3 needs 10.2, 11.1 needs 10.3). Not compared: kkms1973, fulton1993, cls2011 (no text).

Research link: Layer 11 is the Knudsen–Mumford–Waterman theorem of Kempf–Knudsen–Mumford–Saint-Donat (1973) in the form Adiprasito–Liu–Temkin (2019) apply in Step 1 of their Theorem 3.3; Layers 1–6 are the cone complexes of Abramovich–Caporaso–Payne (2015) and Abramovich–Temkin (2019). Rests on the sources read (alt2019, acp2015 §2, abramovich-temkin2019 §3).

## The findings of round 1

- **F01 (reduced diagrams), repaired.** 6.1 now asks, as a fourth clause, that two arrows `ν : σ_j → σ_k`, `ν' : σ_{j'} → σ_k` "with the same image have the same source `j = j'` and satisfy `ν' = ν ∘ h` for an arrow h from `σ_j` to itself", and says that the construction of Abramovich–Caporaso–Payne has this property while their definition lists three clauses. I checked the source (acp2015 lines 566–567 for the construction with inverses, 571–573 for the three clauses). Instance (A) of round 1 (`r → Q`, `r' → Q` both onto `ℝ_{≥0}e₁`) and instance (B) (`r → Q'`, `r' → Q'` both onto `ℝ_{≥0}e₁'`) each have two arrows with one image and different sources, so neither is reduced; both are now Checks. With the clause, "at most one arrow between two cones" gives the uniqueness axiom of 1.1, and the stated equivalent form holds (the self-arrows of a cone are a finite monoid of bijections, hence a group).
- **F02 (integrality of `h_P`), repaired.** 7.2 now reads "integral when every minimal face contains a lattice point (for a polyhedron with vertices: when its vertices are lattice points)". For `P = {u₂ ≥ ½}` the minimal face is the line `u₂ = ½`, with no lattice point, and `h_P(0,1) = ½`; the instance is a Check.
- **F03 (subdivisions across a lattice alteration), repaired, split over four sections.** 2.4 has the bullet "the subdivisions of Σ and of the altered complex correspond, with the same cones in every cell"; 4.3 the bullet that projectivity over Σ and over the altered complex agree; 9.3 the bullet on dilating subdivisions; the routes of 11.1 and 11.2 cite them. Splitting the round-1 bullet was right: stated whole in Layer 2 it would have used Layers 3 and 4. Each part is recomputed in the table below.
- **C01–C05, N01, N02: all applied.** 2.3 names the cones `φ_ca(σ_c ∩ f_c⁻¹(C))` for `c ≤ a`; 5.2 says Lemma 8.7 is for simplicial complexes; the scope bullets no longer give ownership to roadmaps that exist nowhere; 9.1 asks that two polytopes meet in a common face; the *Needs* lines of 8.3 and 9.1 are complete; 7.1 says which norm.

## C01 — The cone complex of LogCalabiYauPairs is compared with 2.1, which is about cone complexes only

Under "Downstream consumers" the last bullet says that the cone complex of a normal crossing pair is a generalized cone complex in the sense of 6.1 "and its subdivision maps are the subdivisions of 2.1 (characterization)". Section 2.1 defines subdivisions of the cone complexes of Layer 1. LogCalabiYauPairs §3.1 builds `Σ(D)` for pairs that need not be strict (its examples include the nodal cubic, where a component meets itself), so `Σ(D)` is in general a generalized cone complex and its subdivisions are those of 6.2. A reader of that roadmap is sent to a section that does not cover their case.

The bullet also states as a fact a comparison that the scope section says is not stated in this roadmap. Smallest change: "and its subdivision maps are subdivisions in the sense of 6.2 (of 2.1 when the pair is strict)", worded as what that roadmap would prove.

## C02 — In 7.2, "`Σ_P` is its subdivision" is outside the hypotheses of 4.2

The third bullet of 7.2 says that `−h_P` is convex on the support "and `Σ_P` is its subdivision", and the *Needs* line lists 4.2. Section 4.2 defines `Σ_ψ` for a rational piecewise linear ψ over a cone complex. Neither hypothesis holds in general here: for `P = [0, √2]` the function `h_P = min(0, √2·x)` is not rational (7.1 allows real offsets), and for bounded P the support is all of V, which is not the support of a cone complex over one cone. The intended statement is true and is what the bullet goes on to say. Smallest change: "the cones of `Σ_P` are the maximal domains of linearity of `−h_P` and their faces: distinct maximal cones carry distinct linear functions", keeping the reference to 4.2 for the ideal case of the fourth bullet, where both hypotheses hold.

## N01 — The manifest carries process wording

Several `version_note` fields of `packages/ConeComplexesAndSubdivisions/sources.toml` speak of "the design", of "the sibling target ToroidalSemistableReduction" and of a locator "given by the filing from memory" (cls2011). A reader of the published manifest cannot tell what these refer to; say "this roadmap", and for cls2011 that the section number was not checked against the text.

## N02 — One pointer is missing from the *Needs* line of 10.1

The last bullet of 10.1 uses "the route of UnimodularTriangulationsAndKnudsenMumfordWaterman §4.2" and its *Needs* line lists only §3.1 of that roadmap. No cycle arises.

## N03 — "Every barycentric subdivision has it" needs one zero cell

In the intersection-property bullet of 9.1 the sentence is true for `C(X)` and its subdivisions, which is the context. Read alone it fails for two disjoint rays (two zero cells, no common lower cell). Adding "of a complex with one zero cell" removes the ambiguity.

## Verified sound

**Principles.** No route-specific shortcut, no re-planned roadmap, no algorithm, no copied passage. A design has no Lean file, so sorry'd data and `set_option` do not arise. The layers are named by their mathematics and the README does not say it follows a source.

**Dependency check.** Output: `candidate: ConeComplexesAndSubdivisions is not in the merge order yet; checked as if placed after GlNLinkHomologyFunctoriality (the intake inserts it when its design is accepted)` and `depcheck: 51 roadmaps, 247 edges, 0 problem(s)`. No UPWARD or CYCLE line. Among the 38 targets of `design/plan.json` no `target:` prerequisite points forward. No gap is declared. Suppliers: ScatteringDiagrams, ConvexAnalysisAndDuality and TopologicalCombinatorics are on main; UnimodularTriangulationsAndKnudsenMumfordWaterman is an open pull request adding a new roadmap.

**Sampled targets against the sources** (all fifteen; every locator supports its statement).

- 0.2: barycentre as the sum of the primitive ray generators, acp2015 §2.5 (line 464) and amr1999 Definition 2.1 (lines 320–322).
- 1.1: ccuw2020 Definition 2.1 (lines 653–658), with §2.1 for spanning cones and face morphisms (lines 640–649); the KKMS pages as abramovich-rojas1998 §0.2 gives them (lines 129–131).
- 1.2: injectivity of `σ_a → |Σ|` after Definition 2.1 (ccuw2020 line 676); acp2015 Remark 2.2.1 and Proposition 2.2.2 (lines 359, 385).
- 2.1: abramovich-rojas1998 §0.2 (lines 148–150: p. 86, Definition 2, with full support); abramovich-karu2000 §1.3 (line 200).
- 2.2: no source locator; ScatteringDiagrams §1.1 read on main (common refinement; conversions with Tau Ceti fans).
- 4.2: abramovich-rojas1998 §0.2 and Remark 0.9 (lines 153–166; p. 91, condition (∗)); abramovich-temkin2019 §3.2 (1) (lines 607–612); karu2000 §2.1, printed p. 115 (line 166).
- 5.1: acp2015 §2.5 (lines 465–467: largest to smallest; Example III.2.1); abramovich-temkin2019 §3.2 (6).
- 5.2: amr1999 Lemma 8.7 (line 1660, simplicial, integral structure not preserved); abramovich-temkin2019 Lemma 3.4.1 (2) (lines 715–718).
- 6.2, 6.3: abramovich-temkin2019 §3.3 and Lemma 3.4.1 (1) with its proof (lines 647–657, 710–720).
- 7.2: danilov1978 §6.9, printed p. 118 (lines 891–894); abramovich-quek2024 §2.1.1 (lines 301–310).
- 7.4, 8.3: no source locator; proved from 7.1, 7.2 and 8.2, recomputed below.
- 9.1: alt2019 §3 (lines 245–255); abramovich-rojas1998 Remark 0.7 (lines 134–136); karu2000 §1.1, axiom 2, printed p. 112 (line 71).
- 10.1: hpps2021 Definition 4.9, Lemma 4.10, Theorem 4.11 (1)–(3) with the interval weights of its proof (lines 2984–3090), Lemma 4.24 (line 3456).

Also read for the repairs and the headlines: hpps2021 Lemma 2.1, Lemmas 4.15, 4.16, 4.21, 4.25, Corollary 4.18, Theorem 4.19; karu2000 Definition 1.4 and the paragraph after Conjecture 1.5 (printed p. 113); alt2019 Step 1 of the proof of Theorem 3.3 (lines 491–494); danilov1978 §§8.1–8.2 (printed pp. 123–124). No locator is flagged as unverified by the author apart from the three uncertified books.

**Library declarations opened at the pins** (all exist). Tau Ceti, under `TauCeti/Geometry/Toric/Algebraic/`: `IsIntegralLattice`, `.extend`, `.extend_comp`, `.realCharacter`, `.realCharacter_injective`, `.exists_realCharacter_apply_eq` (`Lattice.lean`); `IsLatticeRational` (`Cone/Basic.lean`), `IsLatticeRational.inf` (`Cone/Inf.lean`); `coneSublattice`, `hasUniqueDiv_quotient_coneSublattice` (`Cone/Sublattice.lean`); `dualSemigroup` (`DualSemigroup/Basic.lean`); `ToricRay` (`Ray/Basic.lean`), `primitiveGenerator`, `IsPrimitiveGenerator` (`Ray/Primitive.lean`), `IsToricCone.hull_primitiveGenerator`, `IsToricCone.le_of_isFaceOf_of_sum_primitiveGenerator_mem`, `IsRegularCone.isSimplicial` (`Ray/Generation.lean`), `isRegularCone_hull_image_basis` (`Ray/Face.lean`); `IsRegularCone` (`Regular.lean`, extends `IsToricCone`); `Fan`, `Fan.ofCone`, `Fan.ofCones`, `Fan.support`, `Fan.IsComplete`, `Fan.inf_mem`, `Fan.isFaceOf_of_le`, `Fan.bot_mem`, `FanHom`, `FanHom.leastCone` (`Fan/Basic.lean`; a fan is a finite set of toric cones for `i`, closed under faces, meeting in faces, and may be empty); `Fan.IsSubdivision` (`Fan/Subdivision.lean`: each cone in a cone, equal supports); `Fan.starSubdivisionAlong`, `Fan.starSubdivisionAlong_isSubdivision` (needs `σ ≠ ⊥`), `Fan.isRegular_starSubdivisionAlong` (`Fan/StarSubdivision.lean`; for a regular fan, at the sum of the primitive generators); `PointedCone.FG.finite_face` (`TauCeti/Geometry/Convex/Cone/Face/Finite.lean`). Mathlib: `PointedCone`, `PointedCone.hull` (`Geometry/Convex/Cone/Pointed.lean`), `PointedCone.IsFaceOf` (`Geometry/Convex/Cone/Face/Basic.lean`), `PointedCone.IsSimplicial` (`Geometry/Convex/Cone/Simplicial.lean`), `PointedCone.dual` (`Geometry/Convex/Cone/Dual.lean`), `AddSubgroup.index`, `AddSubgroup.relIndex` (`GroupTheory/Index.lean`), `AddSubgroup.index_eq_natAbs_det` (`LinearAlgebra/FreeModule/Finite/CardQuotient.lean`), `ZSpan.fundamentalDomain` (coordinates in `Ico 0 1`), `ZSpan.quotientEquiv` (`Algebra/Module/ZLattice/Basic.lean`), `ConvexOn` (`Analysis/Convex/Function.lean`). `PointedCone.fg_iff_dualFG` is not a library declaration; it is declared in `TauCetiRoadmap/ScatteringDiagrams/Suggested.lean` and the README cites it as that roadmap's.

**Cross-roadmap citations resolved** (on main unless said): ScatteringDiagrams §1.1 (normed space; rational normals with real offsets; faces, recession cone, homogenization; rational Minkowski–Weyl; common refinement; conversions with fans under which `Fan.IsSubdivision` is subdivision); ConvexAnalysisAndDuality, Conventions (`normalCone B C x = {y | ∀ v ∈ C, B (v − x) y ≤ 0}`) and §2.1 (`supportFunction`, `EReal`-valued); TopologicalCombinatorics §1.1 (`simplexGrid`, `kuhnVertex`, `kuhnCells`; the triangulation and the hyperplanes `zⱼ ∈ ℤ`, `zᵢ − zⱼ ∈ ℤ`); UnimodularTriangulationsAndKnudsenMumfordWaterman at its open head, Conventions (the six names), §§3.1, 3.2, 4.1–4.4, and its scope list, which names the form for conical complexes, the effective bound and flag triangulations as not treated; HeightsRationalPointsAndObstructions §3.15 (`|x|` "under the convex convention"); ShimuraCompactifications §§0.13–0.15 (`pol`, values 1, 1, 3); WeilConjectures §6.3 (regular projective subdivision of every complete fan) and §6.4 (the nonprojective threefold); LogCalabiYauPairs §§3.1, 3.3 at its open head; the gaps toric-normal-fan of MixedHodgeModulesAndIrregularHodgeTheory and toric-polytope-projective-embedding of KloostermanMomentsAndPotentialAutomorphy, both addressed to AnalyticToricGeometryPartII.

**Adversarial table** (repaired passages, sampled targets, headlines; values computed in this round).

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| 0.2 simplicial ⇔ `rank N` rays | zero cone; `⟨(1,0),(1,2)⟩`; square cone | 0 rays, rank 0; 2 rays, det 2, barycentre `(2,2)`; 4 rays in rank 3, barycentre `(2,2,4)` | agrees |
| 1.1 poset form vs three axioms | isomorphism arrow between distinct cells | the improper face is then the image of two arrows | excluded; equivalent |
| 1.2 components ↔ zero cells | two zero cells only; glued quadrants | 2 points, 2 components; one zero cell, support `ℝ²`, `Q₁ ∩ Q₂` = two rays | agrees |
| 1.3 slicing = morphism to half-line | nonzero cell with ray faces | each ray is a nonzero cell, so `ℓ > 0` on its generator, hence on `σ ∖ 0` | holds |
| 2.1 characterization, converse | cones C, D of the image family meeting at x | x in the relative interior of one common face F; `C ∩ D ⊆ F` by the face property | images form a fan; holds |
| 2.2 | stars at `(1,1)` and `(1,2)` on the quadrant | rays `e₁, (1,1), (1,2), e₂`; 3 maximal cones | agrees |
| 2.3 | `(a,b,c) ↦ (a,b+c)`, star at `(1,1)` | `{a ≥ b+c}` = `⟨e₁, e₁+e₂, e₁+e₃⟩`; `{a ≤ b+c}` has 4 rays | Check true; faces come from `c < a` |
| 2.4 index and image | quadrant `a+2b`, c=2; ray `3t`, c=2, 3; zero cell | `2ℤ×ℤ`, index 2, image `2ℤ`; index `2/1`, `3/3`; `c/gcd(c,0) = 1`, `lcm(c,0) = 0` | agrees |
| 2.4 transport (new) | quadrant `a+b`, c=2 | `N^(2)` = even sum; generators `(2,0)`, `(0,2)` span `2ℤ²`, index `4/2 = 2`, missing `(1,1)` | cones kept, regularity lost; agrees |
| 3.1–3.2 | `⟨(1,0),(−1,4)⟩`; `x = (0,2)` | det 4; box points `(0,b)`, b = 0..3; `det((0,2),(−1,4)) = 2 = ½·4`, cone of multiplicity 1 | agrees; primitive case separate |
| 4.2 | `ψ = 0`; `|a−b|`; `max(a, √2 b)` | faces of σ; two cones through `(1,1)`; wall `a = √2 b` irrational | agrees |
| 4.3 star function | face γ not containing τ; two facets | `z − t x ∈ σ`, `t > 0` forces `x ∈ γ`: value 0; pieces `⟨u_i,·⟩/⟨u_i,x⟩` distinct for distinct facets | compatible, strictly convex |
| 4.3 ε | `ψ + εψ'` on `a ≤ b ≤ 2a` | `(ε−1)a − εb`; ε=1 gives `−b`; ε=2 at `(2,1)`: `a − 2b = 0 > −1` | Check true |
| 4.3 alteration (new) | `m = a/2` on `2ℤ×ℤ` | integral there, `½` at `e₁ ∈ ℤ²` | one direction only, as stated |
| 4.4 extension | quadrant, values p, q on the rays, `−M` at `(1,1)` | convex iff `−M ≤ p + q` | large negative value; sign right for maxima |
| 5.1 order | orthant, increasing order | `(1,1,1) = −e₁ + (e₁+e₂) + (e₁+e₃)`, outside `⟨e₁, e₁+e₂, e₁+e₃⟩` | Check true |
| 5.2 | `⟨(1,0),(1,2)⟩`; regular chain cone | `(1,1) ↦ ½e_σ`; `v₁, v₁+v₂, …` is a basis | agrees |
| 6.1 clause four (new) | (A); (B); swap | (A) `r°`, `r'°` both onto the open ray `e₁`; (B) `(t,0)_Q ∼ t_r ∼ (t,0)_{Q'} ∼ t_{r'} ∼ (0,t)_Q`, `(2,1)`, `(1,2)` not identified; swap: arrows onto `e₁`, `e₂` have different images | (A), (B) not reduced; swap reduced |
| 6.3 | swap; glued rays | cells `0`, ray `e₁`, ray `(1,1)`, `⟨e₁,(1,1)⟩`; two 2-cones on the rays r and `(1,1)` | cone complexes; agrees |
| 7.2 integrality (new) | `{u₂ ≥ ½}`; `(x², y)` | `h(0,1) = ½`; rays `(1,0),(0,1),(1,2)`, `h(1,2) = min(2,2) = 2`, det 2 | agrees |
| 7.2 "its subdivision" | `P = [0, √2]` | `h_P = min(0, √2 x)`, not rational | C02 |
| 7.3 | fan of the plane, values 0, 0, −1 | `ψ = min(0, x₁, x₂)`; `P_ψ` the unit triangle | agrees |
| 7.4 | triangle + ray `(1,1)`; whole space | `h(1,1) = 0`, redundant; no ray, empty intersection | agrees |
| 8.2 | `⟨(1,0),(1,3)⟩` | det 3; after `(1,1)`: det 1 and 2; box point `(1,2)` | two steps; terminates |
| 8.3 | Newton polyhedron of `(x², y)` | after `(1,1)`: dets of `(1,0),(1,1)`, `(1,1),(1,2)`, `(1,2),(0,1)` all 1 | agrees |
| 9.1 | `[0,2], [1,3], [1,2]` | `[0,2] ∩ [1,3] = [1,2]`, a face of neither | excluded by "common face" |
| 9.2 | quadrant `a+2b`, `c₀ = 2` | `d_a ∣ ℓ(v) ∣ c₀`, so `ℓ(N^(c₀)) = c₀ℤ`; slice `(2,0)`–`(0,1)` | agrees |
| 9.3 dilation (new) | triangle `(0,0),(1,0),(1,2)`, c=2 | det of `(0,0,2),(2,0,2),(2,4,2)` is 16; `16/2 = 8 = 2²·2`; in general `c^{k+1} i / c` | agrees |
| 9.3 transport | box point at height h | coefficients `m₀ − (h−1), m₁, …`, sum 1, none an integer | matches `IsNondegenerateBoxPoint` |
| 10.1 function | intervals I of the global order | `I ∩ s` runs over the consecutive runs of s; hyperplanes of Lemma 4.10 | linear exactly on the cells |
| 10.1 octahedron | orders 0123, 0213 | interior planes `x₀+x₁ = 1`, `x₁+x₂ = 1` share `v₀+v₂`, `v₁+v₃`; `x₀+x₂ = 1`, `x₂+x₁ = 1` share `v₀+v₁`, `v₂+v₃` | Check true |
| 10.1 vertex order | consecutive vertices of a Kuhn cell | each step moves one unit from `v_{j−1}` to `v_j`: the function rises by `(p_j − p_{j−1})/c > 0` | injective on cells |
| 10.3 | tetrahedron `(1,1,3)` | det 3; the four facets have gcd of minors 1 | carrier is the whole simplex |
| 11.1 route | cell with n vertices, `b = g·p`, `n ∣ c₀` | generator for `N^(c₀)` is `(c₀ g/n)·p`, height `c₀` | lattice triangulation of `c₀X` |
| 11.2 | quadrant `a+2b`; `⟨(1,0),(1,2)⟩`, `ℓ = x`; two rays, `ℓ = 1, 2` | c=1 fails (`ℓ(e₂) = 2`), c=2 basis `(2,0),(0,1)`; star at `(1,1)`, `ℓ = 1`; even c: generators `c·v`, `(c/2)·v` | Checks true; both forms of the conclusion agree, rays included |

**Headline theorems.** Regular subdivisions (8.2), the theorem for lattice polytopal complexes (11.1), the semistable form (11.2), normal fans (7.1–7.2). Each statement of the Summary is made in its layer with the same hypotheses. There is no `Suggested.lean` at this stage, so the padding probe and the comparison of signatures do not apply.

**Downstream use.**

- Downstream use: 11.1 (the theorem Adiprasito–Liu–Temkin apply in Step 1; Summary), 5 clauses: finite lattice polytopal complex → 9.1; dilation cmX → 9.2 with 2.4; unimodular triangulation → 9.3 with 3.1, 2.1; projective with an integral function → 4.2, 4.1; the subdivision read for `N^(c)` → 2.4, 4.3, 9.3 (the new bullets).
- Downstream use: 11.2 (Karu, Definition 1.4; plan consumer ToroidalSemistableReduction), 5 clauses: finite cone complex → 1.1; slicing function → 1.3; projective subdivision → 2.1, 4.2; lattices `N^(c)` → 2.4; regular for `N^(c)` with ℓ onto `cℤ` → 2.4 (transport), 0.2, 9.2.
- Downstream use: 8.2 (plan consumer LocalUniformization), 4 clauses: regular → 0.2, 2.1; projective over Σ → 4.2, 4.3; finitely many star subdivisions at lattice points → 3.3; keeps regular cells → 3.1.

**Duplication.** Searched by object (cone complex, normal fan, barycentric and star subdivision of cones, multiplicity and box points, lattice polytopal complex) in the pinned libraries, the roadmaps on main and the open pull requests. Tau Ceti has fans in one lattice and the star subdivision of a regular fan, which the README cites and compares with; it has none of this roadmap's statements. No roadmap states the normal fan: HeightsRationalPointsAndObstructions §3.15 and the two gaps only use it. Ownership against the open pull requests was checked with the search over their heads.

Overlap check: read UnimodularTriangulationsAndKnudsenMumfordWaterman, AnalyticToricGeometryPartII, ScatteringDiagrams, ConvexAnalysisAndDuality, LogCalabiYauPairs (AnalyticToricGeometry is open as a revision only and was not read); one lattice polytope in `ℝ^d` (index, canonical triangulation, index reduction, the theorem) → UnimodularTriangulationsAndKnudsenMumfordWaterman, which lists the form for conical complexes as not treated; complexes with cellwise lattices → this roadmap; rational polyhedra and common refinement in one space → ScatteringDiagrams; support functions and normal cones → ConvexAnalysisAndDuality; invariant divisors → AnalyticToricGeometryPartII; the cone complex of a normal crossing pair → LogCalabiYauPairs; nothing owned twice.

## Not verifiable

- kkms1973, fulton1993 §3.4 and cls2011 §11.1: no legal text; settled as uncertified. Their locators were checked only as other sources give them (abramovich-rojas1998 for pp. 69, 70, 86, 91, Corollary 1.12 and Chapter III, Theorem 4.1, p. 161; acp2015 for Example III.2.1). The section number of cls2011 is recorded in the manifest as not checked.
- Elaboration: not available (this lane does not elaborate; a design has no Lean file).
- The route of 10.2 (concentric copies and Cayley polytopes) for complexes with cellwise lattices was read against hpps2021 Lemma 4.16 and Corollary 4.18 for its hypotheses and conclusions, not recomputed beyond the Check.
- Automatic checks set aside as false positives: the report that `PointedCone.fg_iff_dualFG` occurs nowhere in the pinned libraries; it is ScatteringDiagrams' own declaration and is cited as such.

## Source issues

- **Gap** in acp2015 at §2.6, the definition of a reduced diagram before Proposition 2.6.2: the source says reduced means faces present, isomorphisms are self-maps, composites included; it should also require arrows with one image to differ by a self-map, as its construction gives; affects a stated result.
- **Gap** in abramovich-rojas1998 at Remark 0.7: the source says a finite family of integral polyhedra closed under intersections and faces is a polyhedral complex; it should ask that two members meet in a face of each; affects nothing.

## For the human reviewers

- Prior formalization: UnimodularTriangulationsAndKnudsenMumfordWaterman (open) reports an outside Lean project proving a Knudsen–Mumford–Waterman theorem for complexes of rational cones; 11.1–11.2 state that subject. Relevant when the Lean file is written.
- Not tested: kkms1973, the primary source of 11.1, could not be read; it is checked only through later papers' citations.
- Scope: abramovich-rojas1998, alt2019 and liu2021 are arXiv preprints; the first two carry locators for definitions and for the use of the theorem.
- Ownership: the gaps of MixedHodgeModulesAndIrregularHodgeTheory and KloostermanMomentsAndPotentialAutomorphy name AnalyticToricGeometryPartII as supplier of the normal fan; this design states it (7.1, 7.4, 8.3) and leaves the divisors there.
- Ownership: 10.1–10.3 state for complexes what UnimodularTriangulationsAndKnudsenMumfordWaterman §§3.2, 4.1–4.3 state for one polytope; the special case stays in that roadmap.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "162c4d381cedd8754c27e2745f13b02d15ef4eb2", "job": "REV-DESIGN-ConeComplexesAndSubdivisions~2", "model": "fable", "worker": "chris-x26"} -->
