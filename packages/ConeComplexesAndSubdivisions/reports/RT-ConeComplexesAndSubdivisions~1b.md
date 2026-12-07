<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/26783#issuecomment-7489065134 -->
Red team round 1 pass b (claude) of 98e2968

Verdict: needs_changes

**Source independence:** about 45 passages compared with 12 sources, none shared beyond what the mathematics forces (the three clauses of a reduced diagram and the axioms of a cone complex, at most five consecutive words); largest share hpps2021, 17 of about 119 locators; contents compared with hpps2021: independent (10.1–10.3 run parallel to its §§4.2–4.4 in the order that the Needs lines of 10.2 and 10.3 force, with different scope: Corollary 4.18 sits in 10.2 and Lemma 4.24 in 10.1; no other layer follows it).

**Research link:** Layer 11 is the combinatorial theorem of Kempf–Knudsen–Mumford–Saint-Donat (1973) behind semistable reduction over a curve, the one-dimensional-base case of the conjecture of Abramovich–Karu (2000) that Adiprasito–Liu–Temkin (2019) prove using it; Layers 5–6 serve Abramovich–Temkin (2019). Rests on the README and on karu2000, alt2019, abramovich-temkin2019 as read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The second "Prove" bullet of 5.1 is false for a complex with several zero cells: cones of `B(Σ)` in different components do not meet, and the cells are not the order complex of the nonzero cells

   An implementer who states 5.1 as written proves a false lemma, and 9.1 and the route of 11.1 take
   the intersection property of `B(Σ)` from this bullet. The bullet (README line 718–721) says, for
   every cone complex, that two cones of `B(Σ)` "meet in the cone of the common subchain, one common
   face", and that the cells of `B(Σ)` "form the order complex of the poset of nonzero cells". The
   Conventions (line 55) and 1.1 allow several zero cells, and 5.1 carries no hypothesis on them.
   Take Σ to be two disjoint rays `r₁`, `r₂` (the complex of the third Check of 11.2): `B(Σ) = Σ` has
   the cells `0₁`, `0₂`, `r₁`, `r₂`. The chains `(r₁)` and `(r₂)` have the empty common subchain, so
   the bullet predicts that the two rays meet in a zero cone; they are disjoint in `|Σ|`. The order
   complex of the poset `{r₁, r₂}` has two vertices and one empty face, while `B(Σ)` has two zero
   cells. The roadmap itself knows the hypothesis: 5.2 assumes exactly one zero cell, its second
   Check shows what fails without it, and 9.1 (line 1096–1097) states the intersection property only
   for "a complex with one zero cell".

   Smallest repair, in that bullet: "two of its cones lying over the same zero cell meet in the cone
   of the common subchain, one common face (the zero cell when the subchain is empty), and cones over
   different zero cells are disjoint; when Σ has exactly one zero cell, its cells form the order
   complex of the poset of nonzero cells, the empty chain being the zero cell." On the two disjoint
   rays this gives: `r₁`, `r₂` over different zero cells, disjoint (true). On the two quadrants glued
   along both rays (one zero cell), the four maximal cones `⟨rᵢ, b(Qⱼ)⟩` meet pairwise in `rᵢ`,
   `b(Qⱼ)` or the zero cell, as the repaired sentence says.

One finding (P2), four small corrections and three format notes. The four headline statements of
`Suggested.lean` survived every instance I computed; the finding is a missing hypothesis in a
README target of Layer 5.

## C01 — The second Check of 10.3 derives "the whole tetrahedron is the carrier of every nonzero box point" from primality alone, which Lemma 4.21 does not give

The Check (line 1304–1306) reads "index 3, a prime, so every nonzero box point has the whole
tetrahedron as carrier (Haase–Paffenholz–Piechnik–Santos, Lemma 4.21)". Lemma 4.21 (hpps2021
line 3412–3415) says that a simplex of volume V has a unique minimal face `F₀` of volume V and
that, for V prime, the nonzero box points of `F₀` are non-degenerate. A reader who generalises the
Check's "so" is misled: a simplex of prime index whose index is carried by a proper face (a
pyramid of lattice height one over a triangle of index 3) has its box points carried by that
face. In the Check's tetrahedron the conclusion is true, because all four facets have index 1:
the facets through the origin have edge vectors `{(1,0,0),(0,1,0)}`, `{(1,0,0),(1,1,3)}`,
`{(0,1,0),(1,1,3)}`, each a basis of the lattice of its plane, and the fourth has edge vectors
`(−1,1,0)`, `(0,1,3)`, likewise; so `F₀` is the tetrahedron. The box points are
`⅓(v₀ + 2v₁ + 2v₂ + v₃)` and its double, with all coefficients nonzero. Add the missing clause:
"its four facets have index 1, so its minimal face of index 3 is the tetrahedron itself and, 3
being prime, every nonzero box point has it as carrier (Lemma 4.21)".

## C02 — "Downstream consumers" names seven roadmaps as consumers that exist nowhere

ToricWeakFactorization, ToroidalEmbeddings, ToroidalSemistableReduction, WeightedBlowUps,
NormalizedLinksAndModelFunctions, WeakFactorizationOfBirationalMaps and LocalUniformization
(line 1396–1403) are neither on main, nor open roadmap pull requests, nor packages on the board;
I searched all three. The first bullet states in the present tense which layers each consumes, so
a reader looks for seven roadmaps and finds none. The scope section already says of the same
names "(no roadmap states them)" (line 1463–1464). Say it here too: "The planned toroidal family
(no roadmap states these yet): …".

## C03 — The first API bullet of 1.1 lists an axiom of the cited definition as a consequence

"A finite category … satisfying the three axioms of Cavalieri–Chan–Ulirsch–Wise, Definition 2.1
has at most one arrow between two objects" (line 211–213): at most one arrow is axiom (iii) of
that definition (ccuw2020 line 658), so this half asks an implementer for nothing. What the
comparison needs is the other half and the order: no two distinct isomorphic objects (by axiom
(ii) applied to the improper face) and "there is an arrow from a to b" is a partial order. State
those two.

## C04 — The scope paragraph attributes flag triangulations to Corollary 4.12, which is about quadratic triangulations

Line 1437–1438 cites "Flag triangulations (Haase–Paffenholz–Piechnik–Santos, Theorem 4.11 (4),
Corollary 4.12)". Theorem 4.11 (4) is the flag statement; Corollary 4.12 (hpps2021 line 3103)
says that a quadratic triangulation of P gives one of every dilation. Write "Flag and quadratic
triangulations (Theorem 4.11 (4), Corollary 4.12)", which is also how the sibling roadmap's
not-treated list names them.

## N01 — "Slicing function" is attributed to Abramovich–Rojas §0.2 for an integral function
Their slicing function is real-valued, linear on cones and zero only at the origin
(abramovich-rojas1998 line 141–143); the Conventions (line 87–88) and 1.3 add integrality.
"(an integral slicing function in the sense of Abramovich–Rojas §0.2)" would say so.

## N02 — A suggested Check for `starCones`
The second Check of 3.3 tests the clause "C lies in a cone containing x" on the fan of `ℝ`. A
two-dimensional companion would also pin the clause `x ∉ C`: for the faces of the quadrant and
`x = (1,0)` on a ray, the star cones are the four faces again (the ray through x returns as
`{0} + ℝ_{≥0}x`, the quadrant as `ℝ_{≥0}e₂ + ℝ_{≥0}x`).

## N03 — `PointedCone.fg_iff_dualFG` is a name of the supplier's `Suggested.lean`, not a library declaration
In the contract "From TauCetiRoadmap.ScatteringDiagrams" (line 1540) it stands in code font
beside Mathlib and Tau Ceti names; ScatteringDiagrams §1.1 says it is stated in its own
`Suggested.lean`. "(stated there as `PointedCone.fg_iff_dualFG`)" removes the ambiguity.

## The adversarial pass: record

### Declarations of `Suggested.lean` (20)

All are in `namespace TauCetiRoadmap.ConeComplexesAndSubdivisions`, under `open TauCeti.Toric` and
`noncomputable section`; there is no `variable` or `include` line, so every binder is in the
declaration's own signature. I compared the elaborated type of each with the README statement;
none has lost a binder.

| Declaration (layer) | Instances tried | Values computed | Result |
|---|---|---|---|
| `stdLattice` (0) | r = 0, 1 | `Fin 0 → ℤ` is the zero group, map is zero; r = 1 is `Int.castAddHom ℝ` | sound; same term as Tau Ceti's `pointFan` uses for r = 0 |
| `isIntegralLattice_stdLattice` (0) | r = 0 | empty bases on both sides | proved, needed by `stdExtend` and `Fan.ofCone`; not padding |
| `stdExtend` (0) | f = 0, f = id | 0, id | sound |
| `IsFaceMorphism` (0) | `2ℤ → ℤ` (in the standard presentation: multiplication by 2 on `ℤ`), zero map from rank 0 | ×2: injective, image cone `ℝ_{≥0}` a face, range `2ℤ ≠ ℤ = coneSublattice`: rejected. Zero map: range `{0}` = lattice of the zero face: accepted | agrees with both Checks of 0.1 |
| `ConeComplex` (1) | empty ι; one zero cell; two zero cells; two quadrants on both rays; quadrant with one ray cell | empty: all fields vacuous. Quadrant with one ray: face `ℝ_{≥0}e₂` has no cell, `existsUnique_face` fails. Two arrows r → Q cannot be written (one `face h` per `a ≤ b`) | agrees with Checks of 1.1 |
| `ConeComplex.SlicingFunction` (1) | quadrant, `a + 2b`; `a` | `a + 2b > 0` at nonzero lattice points; `a` vanishes at `(0,1)` | agrees with 1.3; lattice-point positivity ⇔ positivity on the cone (generators) |
| `ConeComplex.Subdivision` (2) | orthant and `⟨e₁,e₂,−e₃⟩`, subdividing only the orthant | left side of `compatible` on the common face contains the ray `(1,1,0)`, right side (images of the fan of the face cell) must contain it too, so the other cell's fan must: forced | agrees with Check of 2.1 |
| `Subdivision.IsRegular` (2) | `⟨(1,0),(1,2)⟩` | `Fan.IsRegular` is every cone `IsRegularCone`; index 2, not regular | sound |
| `starCones` (3) | fan of `ℝ`, x = 1; quadrant, x = (1,1) and (2,2); square cone, x = (0,0,1) | `ℝ`: `{ℝ_{≤0}, 0, ℝ_{≥0}}` (the candidate `ℝ_{≤0} + ℝ_{≥0}` is excluded by "C ≤ E ∋ x"); quadrant: two cones `⟨e₁,(1,1)⟩`, `⟨(1,1),e₂⟩`, same for (2,2); square: two simplicial cones | agrees with Checks of 3.3 |
| `Subdivision.IsStarSubdivisionAt` (3) | two quadrants on both rays, x = (1,1) in Q₁ | Q₂ is not ≥ Q₁, so its fan is unchanged; rays `rᵢ` not ≥ Q₁, unchanged; compatible | sound; cells not above τ do not contain x (1.2) |
| `Subdivision.IsIteratedStarSubdivision` (3) | k = 0 | S has the fans of faces | sound |
| `Subdivision.IsProjective` (4) | identity with ψ = 0; star of quadrant at (1,1) with ψ = 0 and with `−min(a,b)` | ψ = 0, identity: any x, y lie in the cell's cone, accepted. Star with ψ = 0: additive on `e₁, e₂`, no common cone, rejected. `−min`: `ψ(e₁+e₂) = −1 ≠ 0`, accepted | the additive clause is equivalent to strict convexity (argument checked: a maximal cone C containing x + y has `m_C(x) = ψ(x)`, `m_C(y) = ψ(y)`, and `{ψ = m_C} = C`) |
| `rationalPolyhedron` (7) | κ empty; `[0,1]` | whole dual space; `{0 ≤ u, −1 ≤ −u}` | sound |
| `minimizingCone` (7) | `P = [0,1]`, u = 0, 1, ½ | `ℝ_{≥0}`, `ℝ_{≤0}`, `{0}` (`PointedCone.dual LinearMap.id s = {x : ∀ w ∈ s, 0 ≤ w x}`) | agrees with the convention witness |
| `minPairing` (7) | `[0,1]`; half-plane `{u₂ ≥ ½}` at (0,1), (1,0) | `min(0,x)`; ½; set unbounded below, value 0 by `Real.sInf_of_not_bddBelow` (off the support) | sound; docstring says so |
| `exists_normalFan` (7) | κ empty; V = 0; `[0,1]`; triangle; half-plane; segment in `ℝ²` | κ empty: cones `{0}`, support `{0}` = dual of the recession cone (everything), additivity `0 = 0 + 0`. Triangle: rays (1,0), (0,1), (−1,−1). Half-plane: cones `{0}`, `ℝ_{≥0}(0,1)`, support the ray. Segment: `affineSpan ≠ ⊤`, excluded. Both directions of the iff verified in general | true as typed; real offsets do not affect rationality of the cones (generated by the active `i(n_j)`) |
| `exists_regular_projective_subdivision` (8) | empty ι; `⟨(1,0),(1,2)⟩`; `⟨(1,0),(1,3)⟩`; square cone; two quadrants | one star at (1,1); two stars, at (1,1) then (1,2) (multiplicities 3 → 1, 2 → 1, 1); square cone: star at a ray generator gives two simplicial cones | true by the route of 8.1–8.2; regular cells never contain the chosen τ since `mult(τ) ∣ mult(σ)` |
| `IsHeightBasisCone` (11) | C = 0; quadrant, `a + 2b`, c = 1, 2; ray with ℓ = 2t | C = 0: k = 0, both sides `{0}`. c = 1: `ℓ(e₂) = 2 ≠ 1`, fails. c = 2: basis (2,0), (0,1) of `2ℤ × ℤ`, ℓ = 2, holds. Ray: `N^(c) = (c/2)ℤ` for c even | agrees with Checks of 11.2 |
| `exists_projective_unimodular_dilation` (11) | empty ι; Reeve tetrahedron q ≥ 2; segment `[0,1]`; two disjoint rays | Reeve: empty (checked: a lattice point needs `b + c = a + c = 1`, so `a + b + c > 1`), index q, so c = 1 fails and the quantifier `∃ c` is needed; segment: c = 1 | consistent with 11.1; cone form equals the polytopal form (9.1, 9.3) |
| `exists_projective_semistable_subdivision` (11) | quadrant with `a + 2b`; `⟨(1,0),(1,2)⟩` with ℓ = x; two rays with ℓ = 1, 2 | c = 2, Σ′ = Σ; c = 1 after the star at (1,1); every even c | follows from 11.1 with `c = c₀c₁` |

### README targets (38) and conventions

| Target | Instances tried | Values computed | Result |
|---|---|---|---|
| Conventions, sign witness | quadrant, star at (1,1) | `−min(a,b) = max(−a,−b)`; Lan's `pol` = 1, 1, 3 at (1,0), (0,1), (1,1), as in ShimuraCompactifications §0.15 | sound |
| Conventions, multiplicity; `N^(c)` | `⟨(1,0),(1,2)⟩`; `a + 2b`, c = 2 | det 2; `2ℤ × ℤ` | sound |
| 0.1 | `2ℤ → ℤ`; ray in `ℤ²` | as in the table above; the ray does not span | sound |
| 0.2 | `⟨(1,0),(1,2)⟩`; square cone | barycentre (2,2); (2,2,4), four rays in dimension 3 | sound |
| 1.1 | three Checks | as above | sound (C03) |
| 1.2 | two quadrants; two zero cells | plane, images meet in two rays; two points | sound |
| 1.3 | `a + 2b`, `a`; zero map of rays | as above; factors through `{0}` | sound; bijection with continuous maps checked (the cell is the one whose relative interior receives the relative interior) |
| 1.4 | fan of the quadrant | four cells | sound |
| 2.1 | Checks; converse of the characterization | two image cones meet in a convex union of common faces, which is one face | sound |
| 2.2 | stars at (1,1), (1,2) | rays `e₁`, (1,1), (1,2), `e₂`, three cones | sound |
| 2.3 | `(a,b,c) ↦ (a, b+c)`; `(a,b) ↦ a + b` | `{a ≥ b+c} = ⟨e₁, e₁+e₂, e₁+e₃⟩`; `{a ≤ b+c}` has four rays; boundary rays come from ray cells | sound |
| 2.4 | ray, ℓ = 3t, c = 2, 3; quadrant `a + b`, c = 2 | index 2 = 2/gcd(2,3), 1 = 3/gcd(3,3); (2,0), (0,2) of index 2 in `N^(2)`; `φ⁻¹(N′_b) = N′_a` gives face lattices `φ(N′_a)` | sound |
| 3.1 | `⟨(1,0),(−1,4)⟩`; `⟨(2,0),(0,1)⟩` | box points (0,k), k = 0..3; multiplicity 1 | sound |
| 3.2 | three Checks | dets 1, 2, 2 | sound |
| 3.3 | Checks; star function | as above | sound |
| 4.1 | `|x|`; additive form | proved both directions | sound |
| 4.2 | `|a − b|`; `|2a − b| + |a − 2b|`; `max(a, √2 b)` | pieces `3b − 3a`, `a + b`, `3a − 3b`, pairwise distinct; irrational ray | sound; the sets `{ψ = m}`, `m ≤ ψ`, are the projections of the lower faces of the epigraph, boundary faces included (`m = m_C − t·l`) |
| 4.3 | ε = ½, 1, 2 for the stars at (1,1), (1,2) | `t = min(a, b − a)`; pieces `−b`, `(ε−1)a − εb`, `−(1+ε)a`; ε = 1 merges two; ε = 2: `a − 2b > −b` on `{a > b}`, not convex | sound; star function linear on `γ + ℝ_{≥0}x` and 0 on faces not above τ (checked) |
| 4.4 | quadrant with rays (1,2), (2,1) | `|2a − b| + |a − 2b|` | sound |
| 5.1 | quadrant; orthant in decreasing and increasing order; two disjoint rays | six cones, each containing (1,1,1); `⟨e₁, e₁+e₂, e₁+e₃⟩ ∌ (1,1,1)`; two rays: bullet 2 fails | R01 |
| 5.2 | `⟨(1,0),(1,2)⟩`; two rays | `(1,1) ↦ ½e_σ`; both zero cells to 0 | sound |
| 6.1 | four Checks; equivalence of the two forms of the last clause; `H_j` a group | all as stated; `h⁻¹` is an arrow by the last clause with ν = id | sound |
| 6.2 | quadrant with swap | star at (1,2) alone not symmetric | sound |
| 6.3 | quadrant with swap; quadrant with glued rays; fourth diagram of 6.1 | one cone `⟨e₁,(1,1)⟩`; two quadrants on both rays; again a cone complex | sound |
| 7.1 | four Checks | as in the table above | sound |
| 7.2 | `(x², y)`; `{u₂ ≥ ½}` | rays (1,0), (0,1), (1,2); `h(1,2) = 2`; `h(0,1) = ½`; distinct maximal cones have `u − u′` outside the lineality space | sound |
| 7.3 | projective plane with 0, 0, −1; ψ = 0 | triangle; `{0}` | sound |
| 7.4 | triangle plus ray (1,1); whole space | redundant `u₁ + u₂ ≥ 0`; empty intersection | sound |
| 8.1 | square cone | two cones after one step | sound |
| 8.2 | `⟨(1,0),(1,3)⟩` | as above | sound |
| 8.3 | `(x², y)` | star at (1,1): rays (1,0), (1,1), (1,2), (0,1), dets 1 | sound |
| 9.1 | two segments on both endpoints; `[0,2]`, `[1,3]`, `[1,2]` | cone = two quadrants; abstract path 0–2–1–3 | sound |
| 9.2 | `[0,1]`, c = 2; `a + 2b`, c₀ = 2 | `ℤ × 2ℤ`, slice `[0,2]`; segment (2,0)–(0,1) | sound |
| 9.3 | Reeve; triangles (0,0),(2,0),(0,1) and (0,0),(1,0),(1,2), c = 2; transport | det −q; box point (1,0,1); det 16, index of `N^(2)` 2, multiplicity `8 = 2²·2`; `μ₀ = m₀ − h + 1 ∉ ℤ` | sound |
| 9.4 | `[0,2]²` | area 4, eight unimodular triangles | sound |
| 10.1 | tetrahedron, c = 2, two orders | hyperplanes `x₀+x₁ = 1`, `x₁+x₂ = 1` meet the octahedron in the diagonal `v₀+v₂`–`v₁+v₃`; for `v₀<v₂<v₁<v₃`, the diagonal `v₀+v₁`–`v₂+v₃` | sound |
| 10.2 | triangle (0,0),(1,0),(1,2), F the vertical edge | box point (1,1,1), order 2, index 2/2 = 1 | sound |
| 10.3 | tetrahedron of index 3 | facets of index 1; box points `⅓(1,2,2,1)`, `⅓(2,1,1,2)` | sound (C01) |
| 11.1 | route with c₀; Reeve | the primitive generator of `ℝ_{≥0}b(σ)` for `N^(c₀)` has height `lcm(c₀, h) = c₀` since `h ∣ n ∣ c₀` | sound |
| 11.2 | three Checks; "equivalently" | a basis `v₁, v₂` with `ℓ = c, 2c`: the ray of `v₂` has lattice mapped onto `2cℤ`, so "every nonzero cone" makes the two forms equivalent | sound |

## Dependency check

```
depcheck: 48 roadmaps, 208 edges, 0 problem(s)
```

No UPWARD or CYCLE line. The cited roadmaps are on main (ScatteringDiagrams,
ConvexAnalysisAndDuality, TopologicalCombinatorics, WeilConjectures,
HeightsRationalPointsAndObstructions, ShimuraCompactifications, AnalyticToricGeometryPartII,
MixedHodgeModulesAndIrregularHodgeTheory, KloostermanMomentsAndPotentialAutomorphy) or open pull
requests of other authors that add a new roadmap folder
(UnimodularTriangulationsAndKnudsenMumfordWaterman, LogCalabiYauPairs).

## Verified sound

- **Declarations read:** 20 of 20, with their elaborated types; one module docstring, a docstring
  on each, `theorem` only, no `set_option`, no sorry'd data, imports `Mathlib` and three Tau Ceti
  modules that exist at the pin. Every Lean name is in the README and every own name of the README
  is declared.
- **Targets read:** 38 of 38 (every line of the README), with the Conventions, scope and
  contracts.
- **Headline theorems:** the four of the Summary are the four `sorry` theorems; none is absent or
  forced through a stand-in. No padding: the only proved statement,
  `isIntegralLattice_stdLattice`, is used by `stdExtend` and by `Subdivision.isSubdivision`.
- **Checks tested:** 87 read; about 75 recomputed by hand (table above), the others, which cite a
  sibling section or a library fact, read against it; none false or vacuous. The Check of 10.3
  has an incomplete justification (C01).
- **Library declarations at the pins:** about 40 opened or grepped, all present with the stated
  meaning,
  among them `TauCeti.Toric.Fan` (finite, possibly empty, closed under faces),
  `Fan.IsSubdivision` (same support, each cone in a cone), `coneSublattice` (lattice vectors in the
  real span), `IsRegularCone` (a basis extending the primitive generators, extending
  `IsToricCone`), `IsPrimitiveGenerator`, `PointedCone.FG.finite_face` (Tau Ceti),
  `AddSubgroup.index_eq_natAbs_det`, `ZSpan.fundamentalDomain`, `Real.sInf_of_not_bddBelow`.
  No pinned declaration states a headline of this roadmap.
- **Sibling citations checked:** 21, all resolved at main or at the open head: ScatteringDiagrams
  §1.1 (rational polyhedra with real offsets, rational Minkowski–Weyl, common refinement,
  conversions with fans); ConvexAnalysisAndDuality Conventions (`normalCone`) and §2.1
  (`supportFunction`, values in `EReal`); TopologicalCombinatorics §1.1 (`simplexGrid`,
  `kuhnVertex`, `kuhnCells`); UnimodularTriangulationsAndKnudsenMumfordWaterman Conventions
  (`latticeIndex`, `IsLatticeTriangulation`, `IsRegularTriangulation`, `IsNondegenerateBoxPoint`,
  `canonicalCells`, `canonicalFaces`), §3.1 (`exists_canonical_triangulation`), §3.2, §§4.1–4.4,
  and its not-treated list, which leaves the version for cone complexes to others;
  WeilConjectures §§6.3, 6.4; HeightsRationalPointsAndObstructions §3.15 (the `|x|` witness under
  the convex convention); ShimuraCompactifications §§0.13–0.15 (`pol(x,y) = x + y + min(x,y)`,
  values 1, 1, 3); LogCalabiYauPairs §§3.1, 3.3; the two gaps toric-normal-fan and
  toric-polytope-projective-embedding, whose declared supplier is AnalyticToricGeometryPartII,
  which states no normal fan, so 7.1, 7.4 and 8.3 duplicate nothing.
- **Ownership:** searched main, the open roadmap pull requests and the board's packages for cone
  complexes, normal fans, regular refinements of fans and the theorem for complexes. No other
  roadmap states them; this roadmap is the owner, and the equivariant and absolute statements
  stay with WeilConjectures, HeightsRationalPointsAndObstructions and ShimuraCompactifications as
  the scope section says. No declaration shares a fully qualified name with another roadmap.
- **Locators verified:** about 80 in 12 sources, all supporting the claim as stated: hpps2021 (§1.1
  with (1.1)–(1.2), §2.1.1, Lemma 2.1, §4.3, Definition 4.9, Lemmas 4.10, 4.15, 4.16, 4.21, 4.24,
  4.25, Corollaries 4.12, 4.18, Theorems 4.1, 4.5, 4.11, 4.19, §1.5.3); danilov1978 (§5.8 p. 115,
  §§6.3, 6.4 pp. 116–117, §6.7, §6.9 p. 118, Lemma 6.9.2 p. 119, §8.1 p. 123, §8.2 p. 124,
  Remark 8.3); acp2015 (§§2.1, 2.2, Remark 2.2.1, Proposition 2.2.2, §2.5, §2.6, Remark 2.6.1,
  Proposition 2.6.2); ccuw2020 (§2.1, Definition 2.1, Remark 2.2, Definition 2.5);
  abramovich-karu2000 (§1.3, Lemma 4.3, Proposition 4.4, Definitions 8.1–8.3, Conjecture 8.4);
  karu2000 (§1.1 p. 112, Definition 1.4 and the paragraph after Conjecture 1.5 p. 113, §2.1
  pp. 114–115); abramovich-rojas1998 (§0.2, Remarks 0.7–0.9, Theorems 0.6, 0.10, Corollary 0.11,
  §2 with Lemma 2.1, Corollary 2.2); abramovich-temkin2019 (§3.2 (1), (2), (6), §3.3,
  Lemmas 3.3.1, 3.4.1, 3.4.2, 3.5.1); amr1999 (Definition 2.1, Lemma 8.7); alt2019 (§3,
  Theorems 2.7, 3.3 with Step 1, 3.5, Remark 3.4); abramovich-quek2024 (§2.1.1); liu2021
  (Theorem 1.2).
- **Policy:** the pull request changes only the package folder; no pull-request numbers, process
  words or machine paths in the README or the Lean file; every target has a locator or is the
  roadmap's own construction with a route.

Source independence: about 45 passages compared with 12 sources, none shared beyond what the mathematics forces (the three clauses of a reduced diagram and the axioms of a cone complex, at most five consecutive words); largest share hpps2021, 17 of about 119 locators; contents compared with hpps2021: independent (10.1–10.3 run parallel to its §§4.2–4.4 in the order that the Needs lines of 10.2 and 10.3 force, with different scope: Corollary 4.18 sits in 10.2 and Lemma 4.24 in 10.1; no other layer follows it).

Research link: Layer 11 is the combinatorial theorem of Kempf–Knudsen–Mumford–Saint-Donat (1973) behind semistable reduction over a curve, the one-dimensional-base case of the conjecture of Abramovich–Karu (2000) that Adiprasito–Liu–Temkin (2019) prove using it; Layers 5–6 serve Abramovich–Temkin (2019). Rests on the README and on karu2000, alt2019, abramovich-temkin2019 as read.

## Not verifiable

- `kkms1973`, `fulton1993`, `cls2011` are cited by locator without a text (settled as
  uncertified). The locators into Kempf–Knudsen–Mumford–Saint-Donat (Chapter I §2 Lemma 1 p. 33,
  Corollary 1.12, Chapter II §1 Definitions 5 and 6 pp. 69–70, p. 86 Definition 2, p. 91
  condition (∗), Chapter III Example 2.1 and Theorem 4.1 p. 161) agree with how
  abramovich-rojas1998, abramovich-karu2000, acp2015 and ccuw2020 cite the same places; Fulton
  §3.4 and Cox–Little–Schenck §11.1 were not opened.
- The extension of Haase–Paffenholz–Piechnik–Santos, Lemma 4.16 to Theorem 4.19 and Lemma 4.25,
  from one polytope in one lattice to complexes with cellwise lattices (10.2, 10.3) is the
  roadmap's own generalisation. I checked that each step stays inside one maximal simplex and its
  lattice and that the intersection property is what Lemma 4.25 needs, and found no obstruction;
  the theorem itself is the uncertified Chapter III, Theorem 4.1. I could not confirm it against a
  text.
- No Lean was elaborated in this pass; the typing of the 20 declarations rests on their
  elaborated signatures as provided, the truth on the computations above.

## Source issues

- **Error** in danilov1978 at §5.8, printed p. 115: the source says the cones generated by Δ − m in the space of the polyhedron, for the faces, form a complete fan; it should be their dual cones in the dual space; affects nothing.
- **Error** in danilov1978 at §8.2, printed p. 124: the source says the multiplicity after inserting any nonzero box point x equals a_j times the old one; it should be at most that, with equality for primitive x; affects nothing.
- **Gap** in acp2015 at §2.6, the definition before Proposition 2.6.2, printed p. 775: the source says a diagram is reduced under three conditions; it should also ask that arrows with one image differ by a self-map, without which part 2 fails; affects a stated result.
- **Gap** in abramovich-temkin2019 at §3.3: the source says cone complexes are the generalized ones in which a face map between two cones is unique; it should say so for reduced diagrams only; affects nothing.
- **Error** in abramovich-rojas1998 at Remark 0.7: the source says a finite family of integral polyhedra closed under intersections and faces is a polyhedral complex; it should ask that two members meet in a common face; affects nothing.
- **Misprint** in hpps2021 at Lemma 4.10: the source says the canonical triangulation of the simplex is the dicing; it should be of the dilated simplex cΔ; affects nothing.

## For the human reviewers

- **Licence.** UnimodularTriangulationsAndKnudsenMumfordWaterman (scope section, "Prior formalization") records a public Lean proof of this theorem for cone complexes, in a project named Resolution. I could not read it; `Suggested.lean` was not compared with it.
- **Scope.** Three sources are unpublished preprints (abramovich-rojas1998, alt2019, liu2021); the README cites them for definitions and context and excludes their own theorems as targets (scope section, last bullet).
- **Not tested.** `kkms1973`, the primary source of the Layer 11 theorem, has no readable text here; wording and arrangement were not compared with it (11 of about 119 locators).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "98e29689f1504ff184a9a23be2c35cf2f8b9e34d", "job": "RT-ConeComplexesAndSubdivisions~1b", "model": "fable", "worker": "chris-x26"} -->
