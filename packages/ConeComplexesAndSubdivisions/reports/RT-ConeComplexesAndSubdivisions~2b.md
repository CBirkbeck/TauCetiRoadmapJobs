<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/26783#issuecomment-7492976933 -->
Red team round 2 pass b (claude) of c1f9789

Verdict: accepted

**Source independence:** 14 passages compared with 6 sources (ccuw2020, danilov1978, abramovich-karu2000, hpps2021, karu2000, abramovich-rojas1998), none shared beyond what the mathematics forces (longest common run five words, in the statement that pulling all lattice points gives a full triangulation); largest share hpps2021, 17 of about 119 locators; contents compared with hpps2021: independent (10.1, 10.2, 10.3 ↔ §4.2, §4.3, §4.4 in the order that the Needs lines of 10.2 and 10.3 force, with different scope: Lemma 4.24 of §4.5 sits in 10.1, Corollary 4.18 of §4.4 in 10.2, Lemma 4.25 of §4.5 in 10.3; the other 35 sections have no counterpart there). kkms1973, fulton1993 and cls2011 could not be read.

**Research link:** Layer 11 is the combinatorial theorem of Kempf–Knudsen–Mumford–Saint-Donat (1973) behind semistable reduction over a curve, the one-dimensional-base case of the conjecture of Abramovich–Karu (2000) and Karu (2000); Layers 1 and 6 are the cone complexes of Abramovich–Caporaso–Payne (2015) and Cavalieri–Chan–Ulirsch–Wise (2020). Rests on the README and on karu2000, ccuw2020, hpps2021 as read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

Accepted; one format note and one question for the author, neither blocking. Every finding and
correction of round 1 is repaired at this head, no repair introduced an error, and the second full
pass (every line of `packages/ConeComplexesAndSubdivisions/README.md` and of
`packages/ConeComplexesAndSubdivisions/Suggested.lean`) found no false statement, no unowned
prerequisite and no supplier drift.

Source independence: 14 passages compared with 6 sources (ccuw2020, danilov1978, abramovich-karu2000, hpps2021, karu2000, abramovich-rojas1998), none shared beyond what the mathematics forces (longest common run five words, in the statement that pulling all lattice points gives a full triangulation); largest share hpps2021, 17 of about 119 locators; contents compared with hpps2021: independent (10.1, 10.2, 10.3 ↔ §4.2, §4.3, §4.4 in the order that the Needs lines of 10.2 and 10.3 force, with different scope: Lemma 4.24 of §4.5 sits in 10.1, Corollary 4.18 of §4.4 in 10.2, Lemma 4.25 of §4.5 in 10.3; the other 35 sections have no counterpart there). kkms1973, fulton1993 and cls2011 could not be read.

Research link: Layer 11 is the combinatorial theorem of Kempf–Knudsen–Mumford–Saint-Donat (1973) behind semistable reduction over a curve, the one-dimensional-base case of the conjecture of Abramovich–Karu (2000) and Karu (2000); Layers 1 and 6 are the cone complexes of Abramovich–Caporaso–Payne (2015) and Cavalieri–Chan–Ulirsch–Wise (2020). Rests on the README and on karu2000, ccuw2020, hpps2021 as read.

## Round 1: each earlier remark against this head

All line numbers are of the README at this head.

| Round 1 remark | State | Witness at this head |
|---|---|---|
| Pass a F01 and pass b C01 (P2): the Check of 10.3 derived "the whole tetrahedron is the carrier" from primality alone | repaired | Second Check of 10.3, line 1322–1332: "has index … 3, a prime, and all its proper faces are unimodular … So its minimal face of index 3 is the whole tetrahedron … Primality alone does not give this: the triangle of 10.2 has prime index 2 and its box point has an edge as carrier." Recomputed: facet minors `(1,0,0)`, `(1,3,0)`, `(−1,0,3)`, `(−1,−3,3)`, each of gcd 1; box points `a = ⅓(1,2,2,1)` giving `(1,1,1,2)` and `a = ⅓(2,1,1,2)` giving `(1,1,2,2)` (from `3a₃ ∈ ℤ`, `a₁ + a₃ ∈ ℤ`, `a₂ + a₃ ∈ ℤ`, `Σaᵢ ∈ ℤ`). Lemma 4.21 read again (hpps2021 line 3412–3415). |
| Pass b F01 (P2): the second bullet of 5.1 was false with several zero cells | repaired | Line 726–731: "two of its cones lying over the same zero cell meet in the cone of the common subchain … cones over different zero cells are disjoint; when Σ has exactly one zero cell, its cells form the order complex". New Check, line 743–748. Recomputed: two disjoint rays give `B(Σ) = Σ`, two zero cells against one empty chain; for the two quadrants glued along both rays the six pairs of the four cones `⟨rᵢ, b(Qⱼ)⟩` meet in `r₁`, `r₂`, the rays through `b(Q₁)`, `b(Q₂)`, and twice in the zero cell. The general statement holds: `C ∩ C′` is the union over the common lower cells d of the cones of the part of the common subchain below d, and the largest element of the common subchain gives all of it. |
| Pass a C01: `rationalPolyhedron` and the supplier's "rational polyhedra" | repaired | `rationalNormalPolyhedron` in the Lean file (line 192) and in 7.1 (line 893); contract, line 1563–1564: "that section's rational polyhedra also ask rational offsets". ScatteringDiagrams §1.1 on main read again: a presentation with rational functionals and real offsets is rational-normal, and *IsRationalPolyhedron* also asks rational offsets. |
| Pass a C02 and pass b N01: "slicing function" attributed to Abramovich–Rojas for an integral function | repaired | Conventions, line 88–90: "an integral slicing function in the sense of Abramovich–Rojas §0.2, where slicing functions are real-valued"; 1.3, line 269–271. Source read again (abramovich-rojas1998 line 141). |
| Pass a C03: the second Check of 4.1 held for every conewise linear function | repaired | Line 599–603: `|x|` "is absolutely convex … while `−|x|` is not absolutely convex. Over the complex of the fan both are convex". Recomputed: `−|0| = 0 > −1 = ½(−|−1| − |1|)`. |
| Pass a N01 and pass b C02: seven consumer roadmaps that exist nowhere | repaired | Line 1420: "The toroidal family, under proposed names (no roadmap states these subjects)". |
| Pass a N02: the locator Danilov §5.8 | repaired | Line 898–899: "for polytopes, after dualising the cones it attaches to the faces". Source read again (danilov1978 line 756–761: the cones are in the space of the polyhedron). |
| Pass b C03: an axiom listed as a consequence in the first API bullet of 1.1 | repaired | Line 213–217: "no two distinct objects are isomorphic (… by axiom (ii) they are equal), and hence, with axiom (iii), 'there is an arrow from a to b' is a partial order". Checked against the definition (ccuw2020 line 653–658): (ii) is "exactly one face morphism onto each face", (iii) "at most one morphism"; antisymmetry follows because the composite `a → b → a` is the identity by (iii). |
| Pass b C04: flag triangulations attributed to Corollary 4.12 | repaired | Line 1462–1463: "Flag and quadratic triangulations (… Theorem 4.11 (4), Corollary 4.12)". Corollary 4.12 read again (hpps2021 line 3103). |
| Pass b N02: a suggested Check for `starCones` | disputed by the repair; the reason holds | For the faces of the quadrant and `x = (1,0)`, both the definition and the variant without `x ∉ C` in the second family return the same four cones, so the proposed Check does not separate them; the first Check of 3.3 does (the variant would keep the quadrant beside its two halves). Nothing to change. |
| Pass b N03: `PointedCone.fg_iff_dualFG` beside library names | repaired | Line 1565–1566: "stated in that roadmap's `Suggested.lean` as `PointedCone.fg_iff_dualFG`". ScatteringDiagrams §1.1 on main says the same. |

No repair changed a statement of `Suggested.lean` other than the name `rationalNormalPolyhedron`;
the twenty declarations read at this head are those of the table below.

## N01 — WeilConjectures §6.3 is described by a term it does not use

In the scope paragraph (line 1473–1474), "(through a toric Chow lemma)": WeilConjectures §6.3 on
main describes its route as "a projective subdivision and regular refinement" and does not name a
Chow lemma, so a reader who searches that section for the term finds only Chow rings. "(through a
projective subdivision and a regular refinement)" would match the section.

## Questions for the author

- The reference list gives Abramovich–Rojas as "preprint 1998", and the last scope bullet speaks of
  statements "that the sources leave as preprint results". I recall a published version of that
  paper in a conference volume of about 2001, but no text of it is among the sources here and I
  did not look for one. Is there a published version whose numbering should be cited beside the
  arXiv one?

## The adversarial pass: record

### Declarations of `Suggested.lean` (20)

The file has no `variable` or `include` line: every binder is in the declaration's own signature,
under `namespace TauCetiRoadmap.ConeComplexesAndSubdivisions`, `open TauCeti.Toric`,
`noncomputable section`. I compared the elaborated type of each declaration with its README
statement; none has lost a binder, and the generality is the README's (the standard presentation
is declared in the Conventions and in the module docstring).

| Declaration (layer) | Instances tried | Values computed | Result |
|---|---|---|---|
| `stdLattice` (0) | r = 0, 1 | zero map of the zero group; `Int.castAddHom ℝ` | sound |
| `isIntegralLattice_stdLattice` (0) | r = 0 | both bases empty | proved; used by `stdExtend` and by `Subdivision.isSubdivision`, so not padding |
| `stdExtend` (0) | f = 0, id | 0, id | sound |
| `IsFaceMorphism` (0) | multiplication by 2 on `ℤ` with the ray; the zero map from rank 0 | ×2: injective, image cone a face, range `2ℤ ≠ ℤ`, rejected; zero map: range `{0}` is `coneSublattice` of the zero face (the lattice vectors in the span `{0}`), accepted | agrees with the Checks of 0.1 |
| `ConeComplex` (1) | empty index; one zero cell; quadrant with one ray cell; ray with two arrows to a quadrant; `a, c ≤ b` with the image of a inside the image of c | empty: all fields vacuous; one ray cell: the face `ℝ_{≥0}e₂` has no cell, `existsUnique_face` fails; two arrows cannot be written (one `face h` per `a ≤ b`); the last case forces `a ≤ c` (the face of `σ_c` it gives has a unique cell `a′ ≤ c`, and uniqueness below b gives `a′ = a`), so the order is the face order | the intended object; no weaker model passes |
| `ConeComplex.SlicingFunction` (1) | quadrant, `a + 2b` and `a` | positive at nonzero lattice points; `a` vanishes at `(0,1)` | agrees with 1.3 |
| `ConeComplex.Subdivision` (2) | orthant and `⟨e₁,e₂,−e₃⟩`, only the orthant subdivided; `a = b` | the ray `(1,1,0)` lies on the left of `compatible` for the common face and must be an image of a cone of the face cell, hence appears in the other cell: forced; `a = b` is trivially true | agrees with the Check of 2.1 |
| `Subdivision.IsRegular` (2) | `⟨(1,0),(1,2)⟩`; a ray inside a rank-two cell | not regular (index 2); `IsRegularCone` asks a basis of the whole lattice extending the generators, equivalent to a basis of the lattice of the cone because the quotient is torsion free | sound |
| `starCones` (3) | fan of `ℝ`, x = 1; faces of the quadrant, x = (1,1), (2,2), (1,0); square cone, x = (0,0,1) | three cones again; two cones `⟨e₁,(1,1)⟩`, `⟨(1,1),e₂⟩` (same for (2,2)); the four faces again; two simplicial cones | agrees with the Checks of 3.3 |
| `Subdivision.IsStarSubdivisionAt` (3) | two glued quadrants, x = (1,1) in `Q₁`; a ray cell at its generator | `Q₂` and the rays are not above `Q₁`: unchanged; ray cell: `{0}` and `{0} + ℝ_{≥0}x`, unchanged | sound; a cell not above τ does not contain x (1.2) |
| `Subdivision.IsIteratedStarSubdivision` (3) | k = 0; a box point of a cone C of an intermediate fan | the faces of the cells; C lies in no proper face of its cell b, so the point is in the relative interior of `σ_b` and `(b, x)` is its normal form, as the definition asks | sound for the steps of 8.1 and 8.2 |
| `Subdivision.IsProjective` (4) | identity with ψ = 0; star of the quadrant at (1,1) with ψ = 0 and with `−min(a,b)` | accepted; rejected (`e₁`, `e₂` additive, no common cone); accepted (`ψ(e₁ + e₂) = −1 ≠ 0`) | equivalent to 4.2: for convex ψ, `ψ ≥ m_C` on the cell, so additivity at x, y gives `m_C(x) = ψ(x)`, `m_C(y) = ψ(y)` for a maximal C containing `x + y`, and `{ψ = m_C} = C` under strictness (the set is convex, and a point outside C would give an open overlap with another maximal cone) |
| `rationalNormalPolyhedron` (7) | κ empty; `[0,1]`; `n_j = 0` | whole dual; `{0 ≤ u ≤ 1}`; a vacuous or contradictory inequality | sound |
| `minimizingCone` (7) | `[0,1]`, u = 0, ½, 1 | `ℝ_{≥0}`, `{0}`, `ℝ_{≤0}` (`PointedCone.dual p s = {y | ∀ x ∈ s, 0 ≤ p x y}` at the pin) | the convention witness |
| `minPairing` (7) | `[0,1]`; `{u₂ ≥ ½}` at (0,1) and (1,0) | `min(0,x)`; ½; unbounded below, value 0 | sound; the docstring says so |
| `exists_normalFan` (7) | κ empty; V = 0; `[0,1]`; triangle; half-plane; segment in `ℝ²` | cones `{0}`, support `{0}` = dual of the whole space, `0 = 0 + 0`; `P = {0}`, one cone; three cones; rays (1,0), (0,1), (−1,−1); cones `{0}`, `ℝ_{≥0}(0,1)`; excluded by `affineSpan = ⊤`. The iff holds both ways: a minimiser u at `x + y` minimises at x and at y when the values add, and a common minimiser gives additivity | true as typed; each cone is generated by the active `i(n_j)`, so real offsets do not affect rationality |
| `exists_regular_projective_subdivision` (8) | empty index; `⟨(1,0),(1,2)⟩`; `⟨(1,0),(1,3)⟩`; square cone | one star at (1,1); stars at (1,1) and (1,2), multiplicities 3 → (1, 2) → (1, 1, 1); a star at a ray generator gives two simplicial cones | true by 8.1–8.2; a regular cell is never above the chosen τ since `mult(τ) ∣ mult(σ)` |
| `IsHeightBasisCone` (11) | C = 0; quadrant with `a + 2b`, c = 1, 2; ray with ℓ = 2t, c odd and even | k = 0, both sides `{0}`; fails (`ℓ(e₂) = 2`); holds with (2,0), (0,1); c odd: `N^(c) = cℤ`, generator of height 2c, fails; c even: `(c/2)ℤ`, height c, holds | agrees with the Checks of 11.2 |
| `exists_projective_unimodular_dilation` (11) | empty index; Reeve's tetrahedron; `[0,1]`; two rays with ℓ = 1 | vacuous; no lattice point besides the vertices (`b + c = a + c = 1` forces `a + b + c > 1`), index q, so c = 1 fails; c = 1; c = 1 | consistent with 11.1 |
| `exists_projective_semistable_subdivision` (11) | quadrant with `a + 2b`; `⟨(1,0),(1,2)⟩` with ℓ = x; rays with ℓ = 1, 2 | c = 2 with Σ′ = Σ; c = 1 after the star at (1,1); every even c | follows from 11.1 with `c = c₀c₁` |

### README targets (38) and conventions

| Target | Instances tried | Values computed | Result |
|---|---|---|---|
| Conventions | sign witness; multiplicity; `N^(c)`; normal fan | `−min = max(−a,−b)`, Lan's values 1, 1, 3; det 2; `2ℤ × ℤ`; `ℝ_{≥0}`, `ℝ_{≤0}`, `{0}` | sound |
| 0.1 | `2ℤ → ℤ`; zero cone; ray in `ℤ²` | not a face morphism; face morphism onto the zero face; does not span | sound |
| 0.2 | `⟨(1,0),(1,2)⟩`; square cone | barycentre (2,2), not primitive; (2,2,4), four rays in rank 3 | sound |
| 1.1 | three Checks; antisymmetry | as in the Lean table; from axioms (ii), (iii) | sound |
| 1.2 | two glued quadrants; two zero cells | a plane, images meet in two rays; two points | sound |
| 1.3 | `a + 2b`, `a`; zero map of rays; half-line | slicing, not slicing; only with the zero cell as target; nonzero cells go to the ray | sound |
| 1.4 | quadrant | four cells; the colimit topology of finitely many closed cones is the subspace topology | sound |
| 2.1 | Checks; converse of the characterization | a convex union of faces of a cone is one face (the face of a relative interior point contains it and lies in one member) | sound |
| 2.2 | stars at (1,1), (1,2) | rays `e₁`, (1,1), (1,2), `e₂`; three cones | sound |
| 2.3 | `(a,b,c) ↦ (a, b + c)`; `(a,b) ↦ a + b` | `⟨e₁, e₁+e₂, e₁+e₃⟩` and a cone with four rays; boundary rays from the ray cells | sound |
| 2.4 | ray, ℓ = 3t, c = 2, 3; quadrant, `a + b`, c = 2; face compatibility | indices `2/gcd(2,3) = 2`, `3/gcd(3,3) = 1`; (2,0), (0,2) of determinant 4, index 2 in `N^(2)`; `N′_b ∩ φ(N_a) = φ(N′_a)` | sound |
| 3.1 | `⟨(1,0),(−1,4)⟩`; `⟨(2,0),(0,1)⟩`; ray (1,2) | box points (0,k), k = 0..3; multiplicity 1; multiplicity 1 in its own lattice | sound |
| 3.2 | three Checks | `|1·2 − 1·1| = 1`; `|0·4 + 2| = 2`, multiplicity 1 after (0,1); `|2·2 − 2·1| = 2` | sound |
| 3.3 | four Checks | as in the Lean table | sound |
| 4.1 | `|x|`, `−|x|`; additive form | as above; both directions proved (subadditivity from convexity and homogeneity) | sound |
| 4.2 | `|a − b|`; `|2a − b| + |a − 2b|`; `max(a, √2 b)` | pieces `3b − 3a`, `a + b`, `3a − 3b`; irrational ray | sound |
| 4.3 | star function; ε = ½, 1, 2 | `min(a,b)`; `t = min(a, b − a)`; pieces `−b`, `(ε−1)a − εb`, `−(1+ε)a`; at ε = 2 and (2,1): `a − 2b = 0 > −1 = ψ` | sound |
| 4.4 | quadrant with rays (1,2), (2,1); the sign of the apex value | `|2a − b| + |a − 2b|`; on the quadrant with boundary values p, q and apex value −M the two pieces `p(a−b) − Mb`, `q(b−a) − Ma` form a maximum once `M ≥ −p − q` | sound |
| 5.1 | quadrant; orthant in both orders; two rays; glued quadrants | two cones; six cones each containing (1,1,1), and `⟨e₁, e₁+e₂, e₁+e₃⟩ ∌ (1,1,1)` (coefficient −1); as in the round-1 table | sound |
| 5.2 | `⟨(1,0),(1,2)⟩`; two rays | `(1,1) ↦ ½e_σ`; both zero cells to 0 | sound |
| 6.1 | four Checks | as stated | sound |
| 6.2 | quadrant with the swap | the star at (1,2) alone is not symmetric | sound |
| 6.3 | quadrant with the swap; with glued rays | one cone `⟨e₁,(1,1)⟩`; two quadrants on both rays | sound |
| 7.1 | four Checks | as in the Lean table | sound |
| 7.2 | `(x², y)`; `{u₂ ≥ ½}`; `[0,1]` | rays (1,0), (0,1), (1,2), `h(1,2) = 2`, multiplicity 2; `h(0,1) = ½`; `min(0,x)` | sound |
| 7.3 | projective plane with 0, 0, −1; ψ = 0 | `m_σ = (0,0), (1,0), (0,1)`, the triangle; `{0}` | sound |
| 7.4 | triangle with the ray (1,1); whole space; rays of `Σ_P` in a refinement | `u₁ + u₂ ≥ 0` redundant; empty intersection; a ray of `Σ_P` is a union of faces of cones of Σ′, hence a ray of Σ′ | sound |
| 8.1 | square cone; a simplicial cell | two cones after one step; unchanged | sound |
| 8.2 | `⟨(1,0),(1,3)⟩` | box points (1,1), (1,2); determinants 1, 2, then 1, 1 | sound |
| 8.3 | `(x², y)` | rays (1,0), (1,1), (1,2), (0,1), determinants 1 | sound |
| 9.1 | two segments on both endpoints; `[0,2]`, `[1,3]`, `[1,2]` | cone = two glued quadrants; the path 0–2–1–3 | sound |
| 9.2 | `[0,1]`, c = 2; `a + 2b`, `c₀ = 2` | `ℤ × 2ℤ`, slice `[0,2]`; segment (2,0)–(0,1), generators of height `c₀` because `h ∣ c₀` | sound |
| 9.3 | Reeve; two triangles; transport; rational heights | det −q; box point (1,0,1); det 16, multiplicity `8 = 2²·2`; `μ₀ = m₀ − h + 1 ∉ ℤ`, `Σμ = 1`; the heights inducing a subdivision form a relatively open rational cone | sound |
| 9.4 | `[0,2]²` | eight triangles of normalised area 1 | sound |
| 10.1 | tetrahedron, c = 2, two orders; vertex order | `x₀+x₁ = 1` and `x₁+x₂ = 1` hold at `v₀+v₂` and `v₁+v₃` only; the order function changes by `(p_j − p_{j+1})/c ≠ 0` along a cell | sound |
| 10.2 | triangle (0,0), (1,0), (1,2), F the vertical edge; the hypothesis on c | box point (1,1,1), index 2/2 = 1; `(k+1) ∣ c` as in the statement of Lemma 4.16 | sound |
| 10.3 | tetrahedron of index 3; `c^M` | as in the round-1 table; Theorem 4.19 has `c^N` for N simplices of largest volume | sound |
| 11.1 | route with `c₀`; components | generator of `ℝ_{≥0}b(σ)` for `N^(c₀)` of height `lcm(c₀, h) = c₀`; the least common multiple of the constants works for all multiples | sound |
| 11.2 | three Checks; Definition 1.4 | as in the Lean table; "the lattice of every nonzero cone maps onto `cℤ`" is its condition 2 for the half-line | sound |

## Dependency check

```
depcheck: 50 roadmaps, 217 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line. The suppliers are on main (ScatteringDiagrams,
ConvexAnalysisAndDuality, TopologicalCombinatorics) or an open pull request of another author that
adds a new roadmap folder (UnimodularTriangulationsAndKnudsenMumfordWaterman). The plan declares
no supplier gap and the README states none.

## Verified sound

- **Declarations read:** 20 of 20, each with its elaborated type. One module docstring; a
  docstring on every declaration; `theorem` only; no `set_option`, no sorry'd data, no `#` command;
  imports `Mathlib` and three Tau Ceti modules, all present at the pin.
- **Targets read:** 38 of 38 sections, with the Conventions, the consumers, the scope section and
  the contracts: every line of the README.
- **Headline theorems:** the four of the Summary are the four `sorry` theorems of the Lean file;
  none is absent or forced through a stand-in, and the module docstring says that all are statable.
  No padding.
- **Checks tested:** 88 read; about 70 recomputed by hand (tables above), the rest read against the
  sibling section or library fact they cite. None is false, vacuous or a restatement.
- **Library declarations at the pins:** about 45 names of the README resolved by opening the file:
  the Tau Ceti names of the contracts (among them `TauCeti.Toric.Fan`, `Fan.IsSubdivision`,
  `Fan.IsRegular`, `IsRegularCone`, `coneSublattice`, `IsPrimitiveGenerator`,
  `IsIntegralLattice.extend_comp`, `IsLatticeRational.inf`, `Fan.starSubdivisionAlong`,
  `PointedCone.FG.finite_face`, `TauCeti.IsConvexPolyhedron`) and the Mathlib names
  (`PointedCone.IsFaceOf`, `PointedCone.dual`, `PointedCone.IsSimplicial`,
  `AddSubgroup.index_eq_natAbs_det`, `ZSpan.fundamentalDomain`, `ZSpan.quotientEquiv`,
  `Real.sInf_of_not_bddBelow`, `Pi.basisFun`). The toric files of the pinned Tau Ceti have no normal fan, no
  multiplicity of a cone, no barycentric subdivision and no statement that the characters form an
  integral lattice of the dual space, as the README says.
- **Sibling citations checked:** 22, each opened at main or at the open head: ScatteringDiagrams
  §1.1; ConvexAnalysisAndDuality Conventions (`normalCone`) and §2.1 (`supportFunction`, values in
  `EReal`); TopologicalCombinatorics §1.1 (the three definitions, the triangulation and the
  hyperplanes `z_j ∈ ℤ`, `z_i − z_j ∈ ℤ`); UnimodularTriangulationsAndKnudsenMumfordWaterman
  Conventions (six names), §3.1, §3.2, §§4.1–4.4 and its not-treated list, which leaves the
  version for cone complexes to others; WeilConjectures §§6.3, 6.4;
  HeightsRationalPointsAndObstructions §3.15; ShimuraCompactifications §§0.13–0.15;
  LogCalabiYauPairs §§3.1, 3.3; the gap toric-normal-fan of
  MixedHodgeModulesAndIrregularHodgeTheory and the gap toric-polytope-projective-embedding of
  KloostermanMomentsAndPotentialAutomorphy, both with AnalyticToricGeometryPartII as supplier,
  which states no normal fan.
- **Ownership:** searched main, the open roadmap pull requests at their heads and the board's
  packages, by object (cone complexes, generalized cone complexes, slicing functions, lattice
  alterations, normal fans, lattice polytopal complexes) and by the Lean names. No other roadmap
  states them. `stdLattice` also occurs in LatticePackingsAndPerfectForms, in another namespace
  and for another object; no fully qualified name is shared.
- **Locators verified in this pass:** 32 in 6 sources, all supporting the claim: danilov1978
  (§5.8 p. 115, §§6.3–6.4 p. 116, §6.7 p. 117, §6.9 p. 118, Lemma 6.9.2 p. 119, §8.1 p. 123, §8.2
  p. 124, with the printed page numbers read from the running heads); hpps2021 (Lemma 2.1,
  Theorem 4.1, Lemma 4.10, Theorem 4.11, Corollary 4.12, Lemmas 4.15, 4.16, Corollary 4.18,
  Theorem 4.19, Lemmas 4.21, 4.24, 4.25); ccuw2020 (§2.1, Definition 2.1, Remark 2.2);
  abramovich-karu2000 (§1.3, Lemma 4.3 and its proof); karu2000 (Definition 1.4 and the paragraph
  after Conjecture 1.5, p. 113; the set W(σ), p. 114); abramovich-rojas1998 (§0.2, Remarks
  0.8, 0.9). The remaining locators were verified in round 1 and the text around them is unchanged.
- **Policy:** the pull request changes only the package folder; no pull-request number, process
  word or machine path in the README, the Lean file or the manifest; no gap is declared and none
  is needed.

## Not verifiable

- `kkms1973`, `fulton1993` and `cls2011` are cited by locator without a text (settled as
  uncertified).
- 10.2 and 10.3 extend Lemma 4.16, Theorem 4.19 and Lemma 4.25 of Haase–Paffenholz–Piechnik–Santos
  from one polytope in one lattice to complexes with cellwise lattices. I checked the one step that
  could break: with the intersection property, a simplex containing two carriers F, F′ that lie in
  one dilated simplex has its face on `F ∪ F′` inside that same dilated simplex, so Lemma 4.25 is
  applied inside one lattice. The full argument is the roadmap's own and no text states it.
- No Lean was elaborated in this pass; typing rests on the elaborated signatures at this head, and
  truth on the computations above.

## Source issues

- **Misprint** in hpps2021 at the proof of Lemma 4.16: the source says that c being a multiple of k puts the barycentre of cF in the lattice; it should be a multiple of k + 1, as in the statement; affects nothing.
- **Error** in danilov1978 at §8.2, printed p. 124: the source says the multiplicity after inserting a nonzero box point x equals a_j times the old one; it should be at most that, with equality for primitive x; affects nothing.
- **Error** in danilov1978 at §5.8, printed p. 115: the source says the cones generated by the polyhedron minus a point of each face, in the space of the polyhedron, form a complete fan; it should be their duals in the dual space; affects nothing.

## For the human reviewers

- **Licence.** UnimodularTriangulationsAndKnudsenMumfordWaterman (scope section, "Prior formalization") records a public Lean proof of this theorem for cone complexes, in a project named Resolution. I did not read it; `Suggested.lean` was not compared with it.
- **Scope.** The reference list marks three sources as preprints (abramovich-rojas1998, alt2019, liu2021); the README cites them for definitions and context and excludes their own theorems as targets (scope section, last bullet).
- **Not tested.** `kkms1973`, the primary source of the Layer 11 theorem (11 of about 119 locators), has no readable text here; wording and arrangement were not compared with it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c1f97898e528a5ec00915f9085721b1b0fb0a86b", "job": "RT-ConeComplexesAndSubdivisions~2b", "model": "fable", "worker": "chris-x26"} -->
