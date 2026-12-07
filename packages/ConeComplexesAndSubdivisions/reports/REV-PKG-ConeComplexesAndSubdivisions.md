<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/26783#issuecomment-7487626818 -->
Review (claude) of 98e2968

Verdict: accepted

**Source independence:** 27 passages compared with 10 sources, none shared beyond statements the mathematics forces (longest common run 8 words, the axiom that every face is the image of exactly one cell); largest share hpps2021, 17 of about 119 locators; contents compared with hpps2021: independent — Layers 0–9 and 11 have no counterpart in its chapters, and 10.1–10.3 run parallel to its §§4.2–4.4 only because 10.2 needs 10.1 and 10.3 needs 10.1 and 10.2 (their `*Needs:*` lines), with 10.1 also carrying the vertex order of its §4.4.

**Research link:** the headline theorems are the combinatorial inputs of semistable reduction — Kempf–Knudsen–Mumford–Saint-Donat (1973), Abramovich–Karu (2000), Karu (2000), Adiprasito–Liu–Temkin (2019) — and of tropical moduli (Abramovich–Caporaso–Payne 2015); this rests on the README's citations and on the texts of the last four, which I read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: no finding. Every statement I instantiated came out true, the
sampled locators agree with the texts, the four headline theorems are stated in `Suggested.lean`
and none closes by one tactic, the file elaborates with `sorry` as its only warning, and every
supplier citation resolves. There are two small corrections and one format note, none blocking.

There is no earlier review of this package and no maintainer note to check.

## C01 — In the Check of 10.3, primality of the index does not by itself make the whole tetrahedron the carrier of every box point

In the second Check of 10.3 (`packages/ConeComplexesAndSubdivisions/README.md`, lines 1304–1306)
the tetrahedron `(0,0,0)`, `(1,0,0)`, `(0,1,0)`, `(1,1,3)` is said to have "index 3, a prime, so
every nonzero box point has the whole tetrahedron as carrier (Haase–Paffenholz–Piechnik–Santos,
Lemma 4.21)". A reader takes from the "so" that a prime index forces the carrier to be the whole
simplex, and the roadmap's own Check of 10.2 shows otherwise: the triangle `(0,0)`, `(1,0)`,
`(1,2)` has index 2, a prime, and its box point `(1,1)` has the edge from `(1,0)` to `(1,2)` as
carrier. Lemma 4.21 (hpps2021 line 3412) says that a simplex of volume V has a unique minimal face
`F₀` of volume V and that, for V prime, every nonzero box point is non-degenerate on `F₀`; the
carrier is `F₀`, which need not be the simplex.

The conclusion is true for this tetrahedron, by computation: in the cone on `(0,0,0,1)`,
`(1,0,0,1)`, `(0,1,0,1)`, `(1,1,3,1)` the two nonzero box points have coefficients
`(⅓, ⅔, ⅔, ⅓)` and `(⅔, ⅓, ⅓, ⅔)`, that is the lattice points `(1,1,1,2)` and `(1,1,2,2)`, and no
coefficient vanishes. The smallest change: "has index 3, a prime, and all its proper faces are
unimodular, so its minimal face of index 3 is the whole tetrahedron and every nonzero box point has
it as carrier (Lemma 4.21)", or quote the two coefficient vectors.

## C02 — Karu's §2.1 gives the inequality of multiplicities, not the divisibility it is cited for

In the third bullet of 3.1 (line 462) the statement that `mult(τ)` divides `mult(σ)` for a face τ
carries the citation "Karu §2.1". Karu says there (karu2000 line 156, printed p. 114) only that the
multiplicity of a face is at most that of the cone. The divisibility is true and the bullet gives
its reason (the box group of τ is a subgroup of that of σ), so nothing is unsupported; a reader who
opens the source for the divisibility does not find it. Say "Karu §2.1 for the inequality", or drop
the citation from this bullet and keep it on the definition of `W(σ)`.

## N01 — Two Mathlib names of the supplier contract are used by no layer

`AddSubgroup.relIndex` and `Submodule.span` stand under "From Mathlib" (lines 1484 and 1489) and in
no `*Needs:*` line; either name the target that uses each or drop them from the contract.

## Verified sound

**Principles.** No route-specific shortcut (the theorems are stated for all finite cone complexes,
with several zero cells and without the intersection property); nothing re-planned (the one-polytope
theory is imported from UnimodularTriangulationsAndKnudsenMumfordWaterman, fans from Tau Ceti); no
algorithm; no sorry'd data, no `set_option`, no machine path, no process residue in the three files.

**Elaboration.** `lake env lean` on `packages/ConeComplexesAndSubdivisions/Suggested.lean` at the
pins: exit 0, four warnings, all "declaration uses `sorry`" (lines 212, 233, 259, 271). The file has
no `variable` block: every binder is in the declaration's own signature. Imports: `import Mathlib`
and three `TauCeti.*` modules, each used.

**Headline theorems (4 of 4 stated).** Regular subdivisions → `exists_regular_projective_subdivision`;
Knudsen–Mumford–Waterman for complexes → `exists_projective_unimodular_dilation`; semistable form
over the half-line → `exists_projective_semistable_subdivision`; normal fans → `exists_normalFan`.
The module docstring names none as not statable, correctly.

**Padding.** One-tactic probe on a scratch copy, each `sorry` replaced by
`first | rfl | simp | infer_instance | trivial`: all four fail (unsolved goals at 224; `assumption`
failed at 237, 265, 275). The only proved theorem, `isIntegralLattice_stdLattice`, is needed by the
definition `stdExtend`. Nothing is padding. All 20 backticked names the README presents as its own
are declared in the Lean file.

**Adversarial table** (sampled targets, headlines, and the targets the corrections touch).

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 0.1 face morphism | `2ℤ → ℤ` on the ray; zero cone into a cone | image `2ℤ` ≠ lattice `ℤ` of the face; `coneSublattice` of `{0}` is 0 = image | definition excludes the wrong model (injective and onto a face only) |
| 0.2 barycentre | `⟨(1,0),(1,2)⟩`; cone over the unit square | `(2,2)`, not primitive; `(2,2,4)`, 4 rays in rank 3 | true |
| 2.2 common refinement | quadrant, stars at `(1,1)` and `(1,2)` | rays `e₁,(1,1),(1,2),e₂`; 3 two-dimensional cones | true |
| 2.3 induced subdivision | `(a,b,c) ↦ (a,b+c)`, star at `(1,1)`; `(a,b) ↦ a+b`, identity | `{a ≥ b+c} = ⟨e₁,e₁+e₂,e₁+e₃⟩` since `(a,b,c) = (a−b−c)e₁ + b(e₁+e₂) + c(e₁+e₃)`; other cone has 4 rays; second: quadrant and `{0}` only from the top cell | true; the faces from `c < a` are needed |
| 2.4 `N^(c)` index | ray, `ℓ = 3t`, c = 2, 3; quadrant `a+2b`, `a+b`, c = 2 | `ℓ⁻¹(lcm(c,d)ℤ)`: index `lcm/d = c/gcd`; 2 and 1; `2ℤ×ℤ` basis `(2,0),(0,1)`; `a+b` even: `⟨(2,0),(0,2)⟩` of index 4/2 = 2 | true both ways; face compatibility `N'_b ∩ φ(N_a) = φ(N'_a)` holds |
| 2.4 induced alteration | general | `φ_ab⁻¹(N_b ∩ f_b⁻¹N'_{f(b)}) = f_a⁻¹(φ'⁻¹N'_{f(b)}) = f_a⁻¹(N'_{f(a)})`; kernel of `N_a → N/N'`, finite index | true; it is the largest such family |
| 3.1 multiplicity, box points | `⟨(1,0),(1,2)⟩`; `⟨(1,0),(−1,4)⟩`; `⟨(2,0),(0,1)⟩`; ray `(1,2)` | det 2, box `0,(1,1)`; det 4, `(a−b,4b)` integral gives `(0,k)`, k = 0..3; primitive gens give 1 though det 2; 1 in own lattice | true |
| 3.2 index formula | `x=(1,1)`; `x=(0,2)` in `⟨(1,0),(−1,4)⟩`; `x=(2,2)` | `|1·2−1·1| = 1 = ½·2`; `|0·4−2·(−1)| = 2 = ½·4`, primitive `(0,1)` gives 1; `|2·2−2·1| = 2 = 1·2` | true; equality needs x primitive, decrease needs a box point |
| 3.3 star subdivision | fan of `ℝ` at 1; square cone at `(0,0,1)` | cones `ℝ≤0,{0},ℝ≥0` (without "lies in a cone containing x": `ℝ`, not salient); faces missing the ray give `⟨(0,0,1),(1,0,1),(1,1,1)⟩`, `⟨(0,0,1),(0,1,1),(1,1,1)⟩` | true |
| 4.1 additive form of strictness | quadrant, star at `(1,1)`, `ψ=0` and `ψ=−min` | `ψ=0` additive on `e₁,e₂` (no common cone); `−min(1,1) = −1 ≠ 0` | equivalence true in both directions (max of pieces; `{ψ = m_C} = C`) |
| 4.2 `Σ_ψ` | `ψ=0`; `|a−b|`; `|2a−b|+|a−2b|`; `max(a,√2 b)` | faces of σ; break at `a=b`; breaks at `b=2a`, `a=2b`, 3 cones; irrational wall | true; rationality needed |
| 4.3 composition `ψ+εψ'` | `ψ=−min(a,b)`, `ψ'=−min(a,b−a)` on `b ≥ a`; ε = ½, 1, 2 | pieces `−b`, `(ε−1)a−εb`, `−(1+ε)a`; at `(2,3)`: `−3, −2−ε, −2−2ε`; ε=1 first two equal; ε=2: values `−1` at `(2,1)`, `−4` at `(2,3)`, `−2` at midpoint > `−2.5` | true; ε small is needed |
| 4.3 star function | quadrant at `(1,1)`; a face γ ⊉ τ | `max{t : (a−t,b−t) ≥ 0} = min(a,b)`; on γ: `z − tx ∈ σ`, `t>0` forces `x ∈ γ`, so 0 | true, compatible on faces |
| 5.1 order of barycentres | orthant `ℝ³` | decreasing: six cones `⟨(1,1,1), eᵢ+eⱼ, eᵢ⟩`; increasing: `⟨e₁,e₁+e₂,e₁+e₃⟩`, `(1,1,1)` needs coefficient −1 | true |
| 6.1 reduced diagrams | `r,r' → Q` onto `e₁`; `r,r' → Q'` onto `e₁'` with `r→e₁`, `r'→e₂` in Q | first: three clauses hold, interiors of `r`, `r'` have one image; second: `(t,0) ∼ (0,t)`, at most one arrow per pair, Q not injective into the support | the fourth clause is needed; the last bullet needs "reduced" |
| 6.3 `B(D)` | quadrant with boundary rays glued | cells `0, r, b(Q)`, two cones each with rays `r`, `b(Q)` | two quadrants glued along both rays: true |
| 7.1 normal fan | `[0,1]`; triangle; `[0,1]×{0}`; `{u₂ ≥ 0}`; whole space; `V = 0` | `ℝ≥0, ℝ≤0, {0}`; rays `(1,0),(0,1),(−1,−1)`; line `{0}×ℝ` in every cone; cones `{0}`, `ℝ≥0(0,1)`; `{0}` only; `{0}` | true; full dimension needed |
| 7.2 support function | `(x²,y)`; `{u₂ ≥ ½}`; additivity | `min(2x₁,x₂)`, edge normal `(1,2)`, `h(1,2)=2`, `⟨(1,0),(1,2)⟩` det 2; `h(0,1)=½`; u minimal at `x+y` and equality force minimality at x and y | true both ways; `h_P(x) = −sup_u u(−x)` matches the supplier's `supportFunction` |
| 7.4 rays cut out P | triangle plus ray `(1,1)`; half-plane; whole space | `u₁+u₂ ≥ 0` redundant; `u₂ ≥ 0`; empty intersection | true |
| 8.2 regular subdivision | `⟨(1,0),(1,3)⟩`; least-dimensional τ | box `(1,1) = ⅔,⅓`, `(1,2)`; dets 1 and `3−1 = 2`, then 1, 1; box point of τ with regular proper faces is interior | true; regular cells kept since `mult(τ)` divides |
| 9.1 cone of a complex | two segments glued at both ends; `[0,2],[1,3],[1,2]` | cone = two quadrants glued along both rays; poset is the path 0–2–1–3 | true |
| 9.2 dilation | `[0,1]`, c = 2; quadrant `a+2b`, `c₀ = 2` | `N^(2) = ℤ×2ℤ`, slice `t ∈ [0,2]`; ray generator at height d gives primitive `(c₀/d)v` at `ℓ/c₀ = 1`; slice from `(2,0)` to `(0,1)` | true |
| 9.3 index and dilation | Reeve; `(0,0),(2,0),(0,1)`; `(0,0),(1,0),(1,2)`, c = 2 | det `−q`; box `(1,0,1)`; det of `(0,0,2),(2,0,2),(2,4,2)` is 16, over index 2 gives `8 = 2²·2` | true |
| 9.3 transport of box points | `Σ mᵢ(vᵢ,1)`, height h | `Σ mᵢvᵢ − (h−1)v₀` has coefficients `m₀−(h−1), m₁, …`, sum 1, none integral | matches the supplier's `IsNondegenerateBoxPoint` |
| 10.1 canonical refinement | tetrahedron, c = 2, two orders | planes `x₀+x₁=1`, `x₁+x₂=1` meet in `x₀=x₂=t, x₁=x₃=1−t`: diagonal `v₀+v₂` to `v₁+v₃`; swapped order: `v₀+v₁` to `v₂+v₃` | true |
| 10.2 box-point refinement | triangle `(0,0),(1,0),(1,2)`, edge F | edge lattice `ℤ(0,2)` in `ℤ(0,1)`: index 2; box `(1,1,1)`; `k+1 = 2` divides c = 2 | consistent with Lemma 4.16 |
| 10.3 index reduction | ν = 1; tetrahedron of index 3 | conclusion would ask index 0; box coefficients `(⅓,⅔,⅔,⅓)`, `(⅔,⅓,⅓,⅔)` | true; see C01 for the wording |
| 11.1 route | cell with n vertices, `n ∣ c₀`, barycentre `b = g·p` | primitive for `N^(c₀)` at height `lcm(c₀, n/g) = c₀` | true; Lean and README agree |
| 11.2 semistable form | quadrant `a+2b`; `⟨(1,0),(1,2)⟩`, `ℓ=x`; rays with ℓ = 1, 2 | c=1: `ℓ(e₂)=2`; c=2: basis `(2,0),(0,1)`, ℓ = 2; star at `(1,1)`, ℓ = 1; even c: generators `c`, `c/2` with ℓ = c; odd c: `ℓ = 2c` | true; "onto `cℤ` on every nonzero cone" and the basis form agree (rays included) |
| `ConeComplex` | `a < b` with image the whole cone | two cells with image `cone b` contradict uniqueness | rank strictly increases |
| `IsProjective` | `ψ = 0` | additivity forces any two points into one cone | only the identity subdivision: not vacuous |
| `IsHeightBasisCone` | `C = 0` | `k = 0`, closure `{0}` = `{n = 0}` | true for zero cells |
| `exists_normalFan` | κ empty; `V = 0` | P everything, cones `{0}`, support `{0}` = dual of everything; single cone `{0}` | true |

**Library declarations opened at the pins** (file names; all exist with the stated meaning).
`TauCeti.Toric.Fan` (`TauCeti/Geometry/Toric/Algebraic/Fan/Basic.lean`: a finite set of toric cones
closed under faces with intersections faces; no nonemptiness, so the empty fan exists);
`Fan.IsSubdivision` (`Fan/Subdivision.lean`: each cone in a cone, equal supports);
`IsRegularCone`, `Fan.IsRegular` (`Regular.lean`: a basis of the lattice extends the primitive ray
generators); `IsToricCone` (`Cone/Basic.lean`: lattice rational and salient); `coneSublattice`
(`Cone/Sublattice.lean`: lattice vectors in the real span); `IsPrimitiveGenerator`, `ToricRay`
(`Ray/Primitive.lean`, `Ray/Basic.lean`); `IsIntegralLattice`, `.extend`
(`Lattice.lean`); `Fan.starSubdivisionAlong`, `starSubdivisionAlong_isSubdivision` (needs `σ ≠ ⊥`),
`isRegular_starSubdivisionAlong` (`Fan/StarSubdivision.lean`); `TauCeti.IsConvexPolyhedron`
(`TauCeti/Analysis/Convex/Polyhedron/Basic.lean`). The remaining 26 Tau Ceti names and the 16
Mathlib names of the contracts were found at the pins by name. The pinned libraries have no normal
fan, cone complex, multiplicity of a cone, barycentric subdivision or projective subdivision: the
objects of this roadmap are new.

**Cross-roadmap citations resolved.** On main: ScatteringDiagrams §1.1 (rational polyhedra with real
offsets, faces, homogenization, rational Minkowski–Weyl, `commonRefinement`, the conversions with
Tau Ceti fans; its `PointedCone.fg_iff_dualFG` is declared in its Lean file);
ConvexAnalysisAndDuality Conventions (`normalCone`) and §2.1 (`supportFunction`);
TopologicalCombinatorics §1.1 (`simplexGrid`, `kuhnVertex`, `kuhnCells`, the hyperplane
description); WeilConjectures §6.3, §6.4; HeightsRationalPointsAndObstructions §3.15 (convex
convention, `|x|`); ShimuraCompactifications §§0.13–0.15 (`pol`, values 1, 1, 3). At its open head:
UnimodularTriangulationsAndKnudsenMumfordWaterman, Conventions (the six names), §3.1
(`exists_canonical_triangulation`), §3.2, §§4.1–4.4, and the vertex order of §4.2;
LogCalabiYauPairs §3.1 and §3.3. The seven toroidal consumers are named as planned roadmaps that no
text states yet, which is what the README says of them.

**Supplier order.** Output of the dependency check: `depcheck: 49 roadmaps, 223 edges, 0
problem(s)`. No UPWARD or CYCLE line. No supplier gap is declared and none is needed.

Overlap check: read UnimodularTriangulationsAndKnudsenMumfordWaterman, AnalyticToricGeometryPartII,
ScatteringDiagrams, ConvexAnalysisAndDuality, LogCalabiYauPairs; lattice triangulations of one
polytope in `ℝ^d` and its Knudsen–Mumford–Waterman theorem: UnimodularTriangulationsAndKnudsenMumfordWaterman
(which lists the version for complexes as not treated); complexes with cellwise lattices: this
roadmap; common refinement in one vector space: ScatteringDiagrams; support functions and normal
cones: ConvexAnalysisAndDuality; the complex `Σ(D)` of a pair: LogCalabiYauPairs; normal fans: this
roadmap (AnalyticToricGeometryPartII states none).

**Sources: the seeded sample.** Read at their locators, all agreeing with the README:
2.3, 2.4 — Abramovich–Karu Definitions 8.1, 8.2, 8.3 (1)–(2) and the remark after 8.3; Karu
Definition 1.4 and the two operations after it (printed p. 113). 3.1 — Danilov §8.2 (printed
p. 124, multiplicity and the formula `a_j·mult`); Karu §2.1, `W(σ)` (p. 114). 4.1, 4.2 — Danilov
§6.4 (pp. 116–117), §6.9 (p. 118), Lemma 6.9.2 (p. 119); Abramovich–Rojas §0.2, Remarks 0.8, 0.9;
Abramovich–Karu §1.3 (their good function is `−Σ|l|`, the opposite sign, as the README says); Karu
§2.1 (p. 115). 6.1 — Abramovich–Caporaso–Payne §2.6 and Proposition 2.6.2; Abramovich–Temkin §3.3;
Cavalieri–Chan–Ulirsch–Wise Definition 2.1. 7.2 — Danilov §5.8 (p. 115), §6.9; Abramovich–Quek
§2.1.1. 8.2 — Danilov §8.1 (p. 123), §8.2, Remark 8.3. 9.1–9.3 — Adiprasito–Liu–Temkin §3;
Abramovich–Rojas Remark 0.7; Karu §1.1 axiom 2 (p. 112); Haase–Paffenholz–Piechnik–Santos
equations (1.1)–(1.2), §2.1.1, Lemma 2.1. 10.2, 10.3 — Lemmas 4.15, 4.16, 4.21, 4.24, 4.25,
Corollary 4.18, Theorem 4.19. 11.1 — Theorem 4.1; Adiprasito–Liu–Temkin, Step 1 of the proof of
Theorem 3.3; Abramovich–Rojas, proof of Theorem 0.6 (the citation of Chapter III, Theorem 4.1,
p. 161). 2.2 cites no source; its supplier section was read. The manifest flags no locator as
unverified beyond the three uncertified books; all 15 cited works have an entry.

Downstream use: semistable form over the half-line (the plan's consumer ToroidalSemistableReduction),
6 clauses: finite cone complex → 1.1, `ConeComplex`; slicing function → 1.3, `SlicingFunction`;
subdivision → 2.1, `Subdivision`; projective over Σ → 4.2, `IsProjective`; lattices `N^(c)` → 2.4;
basis at height c → 9.3, `IsHeightBasisCone`.

Downstream use: regular projective subdivision by star subdivisions (LocalUniformization,
ToricWeakFactorization), 5 clauses: finite cone complex → 1.1; regular → 2.1 with Tau Ceti
`Fan.IsRegular`; projective → 4.2; iterated star subdivision at lattice points → 3.3,
`IsIteratedStarSubdivision`; regular cells kept → 8.2, last conjunct of the Lean statement.

Downstream use: normal fan of a lattice polytope with a regular refinement and the polytope
recovered from the rays (the gap toric-normal-fan of MixedHodgeModulesAndIrregularHodgeTheory),
4 clauses: full-dimensional polytope and its normal fan → 7.1, `exists_normalFan`; support function
→ 7.2, `minPairing`; regular complete refinement → 8.3; polytope cut out by the rays → 7.4; the
divisor on the toric variety is outside this roadmap and stays with AnalyticToricGeometryPartII, as
the scope section says.

Source independence: 27 passages compared with 10 sources, none shared beyond statements the
mathematics forces (longest common run 8 words, the axiom that every face is the image of exactly
one cell); largest share hpps2021, 17 of about 119 locators; contents compared with hpps2021:
independent — Layers 0–9 and 11 have no counterpart in its chapters, and 10.1–10.3 run parallel to
its §§4.2–4.4 only because 10.2 needs 10.1 and 10.3 needs 10.1 and 10.2 (their `*Needs:*` lines),
with 10.1 also carrying the vertex order of its §4.4.

Research link: the headline theorems are the combinatorial inputs of semistable reduction —
Kempf–Knudsen–Mumford–Saint-Donat (1973), Abramovich–Karu (2000), Karu (2000),
Adiprasito–Liu–Temkin (2019) — and of tropical moduli (Abramovich–Caporaso–Payne 2015); this rests
on the README's citations and on the texts of the last four, which I read.

## Not verifiable

- Kempf–Knudsen–Mumford–Saint-Donat, *Toroidal Embeddings I* (kkms1973, uncertified): the page
  locators of 1.1, 2.1, 4.2, 4.4, 5.1 and 11.1 were checked only through the papers that quote them
  (Abramovich–Rojas §0.2 and the proof of Theorem 0.6 for pp. 69, 70, 86, 91, 161 and Corollary
  1.12; Abramovich–Karu, proof of Lemma 4.3, for Lemma 1, p. 33). Chapter III, Example 2.1 is
  quoted only by Abramovich–Caporaso–Payne §2.5.
- Fulton §3.4 and Cox–Little–Schenck §11.1 (uncertified): attribution only; 7.3 and 8.1 carry their
  own routes.
- The published numbering of Haase–Paffenholz–Piechnik–Santos and of
  Cavalieri–Chan–Ulirsch–Wise: the README cites the arXiv versions it names, which is what I read.
- Ownership against the open pull requests was checked with the search over their heads, not by
  reading each open roadmap in full.

Automatic checks set aside as false positives: four names reported as found nowhere —
`ConeComplex.SlicingFunction`, `ConeComplex.Subdivision.IsStarSubdivisionAt` and
`ConeComplex.Subdivision.IsIteratedStarSubdivision` are declared in this package's Lean file, and
`PointedCone.fg_iff_dualFG` is declared in ScatteringDiagrams' Lean file, where the README cites it.

## Source issues

- **Gap** in acp2015 at §2.6, the definition of a reduced diagram before Proposition 2.6.2, printed p. 775: the source says a reduced diagram contains all faces, has only self-maps as isomorphisms and is closed under composition; it should also require that two arrows with one image have one source and differ by a self-map; affects a stated result.

## For the human reviewers

- Licence: UnimodularTriangulationsAndKnudsenMumfordWaterman (open, its scope section) records a
  public Lean proof of the theorem for cone complexes in the Resolution project; I could not read
  that repository, so `Suggested.lean` was not compared with it.
- Scope: the gaps toric-normal-fan (MixedHodgeModulesAndIrregularHodgeTheory) and
  toric-polytope-projective-embedding (KloostermanMomentsAndPotentialAutomorphy) on main name
  AnalyticToricGeometryPartII as provider of the normal fan, which 7.1, 7.4 and 8.3 here state.
- Not tested: kkms1973, the origin of both Knudsen–Mumford–Waterman statements, is paywalled; its
  wording and contents were not compared (11 of about 119 locators).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "98e29689f1504ff184a9a23be2c35cf2f8b9e34d", "job": "REV-PKG-ConeComplexesAndSubdivisions", "model": "fable", "worker": "chris-x26"} -->
