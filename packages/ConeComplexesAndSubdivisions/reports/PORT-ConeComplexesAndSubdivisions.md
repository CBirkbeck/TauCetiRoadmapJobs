# PORT-ConeComplexesAndSubdivisions

## Result

- Branch: `roadmap/cone-complexes-and-subdivisions`. Head commit: `23fc4cca`
  ("ConeComplexesAndSubdivisions: roadmap (README, Suggested.lean, metadata)"), one commit on `a0b608e`.
- Files: `TauCetiRoadmap/ConeComplexesAndSubdivisions/{README.md,Suggested.lean,metadata.toml}`. Nothing
  outside the folder changed.
- Build (`lake build TauCetiRoadmap.ConeComplexesAndSubdivisions.Suggested`, on the committed tree):
  `Build completed successfully (18278 jobs).` There are 4 warnings, all `declaration uses 'sorry'`, at
  lines 215, 238, 266 and 278. These are the four headline theorems.
- Gate:
  `gate ConeComplexesAndSubdivisions: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 mathlib-subimports=0 no-import-mathlib=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK`
  - The first run, before the commit, failed only on `dirty=3` (the three uncommitted files).
- Dependency check (`gate --depcheck … --movable`), full output:

  ```
  depcheck: 51 roadmaps, 227 edges, 0 problem(s)
  ```

  There is no UPWARD, CYCLE or `moved:` line.
- `roadmaps resolve` on the ported README: no cross-roadmap citation and no Lean name found nowhere.

## Draft pull request body

Adds the roadmap ConeComplexesAndSubdivisions. It develops the general theory of cone complexes with
integral structure: finitely many rational polyhedral cones, each with its own lattice and no ambient
lattice, glued along faces. These complexes and their subdivisions are the combinatorial side of
toroidal embeddings, of semistable reduction and of tropical moduli spaces. On Tau Ceti's fans in one
lattice, the roadmap builds:
- morphisms and slicing functions;
- subdivisions, induced subdivisions and lattice alterations;
- multiplicities, box points and star subdivisions at arbitrary lattice points;
- projective subdivisions, their permanence, and the relative Chow lemma;
- barycentric subdivisions and generalized cone complexes;
- normal fans of rational-normal polyhedra;
- lattice polytopal complexes with their dilations, canonical refinements and index reduction.

It has four headline theorems:
1. Every finite cone complex has a regular subdivision that is projective over it, is reached by
   finitely many star subdivisions, and keeps every regular cell.
2. The Knudsen–Mumford–Waterman theorem for finite lattice polytopal complexes: there is a `c ≥ 1`
   such that, for every `m ≥ 1`, the dilation `cmX` has a projective unimodular triangulation.
3. Its semistable form over the half-line.
4. The normal fan of a nonempty full-dimensional rational-normal polyhedron, whose support is the dual
   of the recession cone and for which the support function is strictly convex.

These are the combinatorial inputs of semistable reduction (Kempf–Knudsen–Mumford–Saint-Donat,
Abramovich–Karu, Adiprasito–Liu–Temkin) and of tropical moduli (Abramovich–Caporaso–Payne). The
theory of one lattice polytope is imported from UnimodularTriangulationsAndKnudsenMumfordWaterman and
generalized here to complexes with cellwise lattices.

## Dependencies still in pull requests

- **UnimodularTriangulationsAndKnudsenMumfordWaterman** (another author's new roadmap, open). It is a
  supplier: its Conventions (`latticeIndex`, `IsLatticeTriangulation`, `IsRegularTriangulation`,
  `IsNondegenerateBoxPoint`, `canonicalCells`, `canonicalFaces`), §3.1
  (`exists_canonical_triangulation`) and the vertex-order route of §4.2. All of these were checked at
  its open head and match the contract. It is not in `ORDER.txt`; the dependency check accepts the
  edge.
- LogCalabiYauPairs (another author's new roadmap, open) is cited only in "Downstream consumers" and
  "Scope and ownership" (its §3.1 and §3.3, checked at its head). It is not a supplier.

Every other cited roadmap is on main: ScatteringDiagrams §1.1, ConvexAnalysisAndDuality (Conventions,
§2.1), TopologicalCombinatorics §1.1, WeilConjectures §§6.3–6.4, HeightsRationalPointsAndObstructions
§3.15, ShimuraCompactifications §§0.13–0.15, AnalyticToricGeometryPartII,
MixedHodgeModulesAndIrregularHodgeTheory (gap toric-normal-fan) and KloostermanMomentsAndPotentialAutomorphy
(gap toric-polytope-projective-embedding). The two open tree-wide revisions that touch these
roadmaps keep every cited id at their heads. For #4628 and #4629, WeilConjectures §6.3/§6.4,
HeightsRationalPointsAndObstructions §3.15, ShimuraCompactifications §§0.13–0.15 and both gap labels are
unchanged.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already had the acceptance-test form:
- the four headline theorems, each `sorry`;
- only the definitions they need, with real bodies;
- one proved theorem (`isIntegralLattice_stdLattice`), which the definition `stdExtend` needs;
- no `variable` block, no `set_option`, and no sorry'd data.

The Lean changes are form only, with no statement changed:
- The section comments of Layers 2, 3 and 4 now carry the README's layer titles.
- `IsHeightBasisCone`, which the README defines in 9.3, now stands under a `Layer 9` section comment
  instead of `Layer 11`.

**Signature check.** I appended `#check @name` for all 20 declarations to the module, built it once,
and then restored the file (verified: no `#check` left; the final build is of the restored file).
- Every elaborated type carries all its binders. Nothing came from a section `variable`, since the file
  has none.
- The types are identical to the worker's listing.
- Each type agrees with its README statement: `exists_normalFan` with 7.1–7.2,
  `exists_regular_projective_subdivision` with 8.2, `exists_projective_unimodular_dilation` with
  the cone form of 11.1, and `exists_projective_semistable_subdivision` with 11.2.

`IsIntegralLattice` (Tau Ceti `Geometry/Toric/Algebraic/Lattice.lean`) makes V the base change of a
finite free ℤ-module. So `exists_normalFan` needs no separate finite-dimensionality hypothesis.

## Supplier replacements and duplication removals

**No removals.** The by-object sweep used `roadmaps grep` over main and all 391 open heads for: normal
fan, cone complex, star subdivision, barycentric subdivision, multiplicity or box point, projective or
regular subdivision, polytopal complex, unimodular triangulation or KMW, slicing function or
semistable reduction, and lattice alteration. I also read UnimodularTriangulationsAndKnudsenMumfordWaterman,
LogCalabiYauPairs, IntegerHullsAndChvatalGomoryCuts and ConnectedLayerFamilies at their heads, and
AnalyticToricGeometry, AnalyticToricGeometryPartII and IntegerPolyhedraAndTotalUnimodularity on main.
- No roadmap states cone complexes with cellwise lattices, their projective subdivisions, or the
  complex form of the Knudsen–Mumford–Waterman theorem. UnimodularTriangulationsAndKnudsenMumfordWaterman
  lists the complex version as not treated.
- No roadmap states a general normal fan. The pinned Mathlib and Tau Ceti have none of: normal fan,
  cone complex, multiplicity of a cone, barycentric or projective subdivision. The only Tau Ceti
  "cone complex" hits are complex-analytic files.
- The library-match leads were all negative. `IsRegular` is a same-name hit for an unrelated Mathlib
  notion; this roadmap's is namespaced `ConeComplex.Subdivision.IsRegular`.

**One scope clarification.** HeightsRationalPointsAndObstructions §3.15 (on main) lists an "invariant
normal fan" (of the convex hull of a group orbit) in its API. The scope bullet now says so, and says
that 7.1 states the normal fan here for every full-dimensional rational-normal polyhedron without a
group.

**Supplier declarations, checked at the pins** (Tau Ceti `2fd255d`, Mathlib `1b1ccf4`):
- All 38 Tau Ceti names and all 20 Mathlib names in the README were found by declaration, with
  namespaces checked for the ambiguous ones. `PointedCone.fg_iff_dualFG` is ScatteringDiagrams'
  `Suggested.lean` name, as the README says. Mathlib has `PointedCone.DualFG`, but no FG ↔ DualFG
  theorem at the pin.
- Imports: `TauCeti.Geometry.Toric.Algebraic.Cone.Sublattice`, `.Fan.Subdivision` and `.Regular` exist
  at the pin, and each is used.

## Review remarks and reviewer-level fixes

**Remarks of the accepted review** (`reports/REV-PKG-ConeComplexesAndSubdivisions.md`):
- **C01** (the 10.3 Check on prime index): the package already carried the repair from FIX-RT~1. Kept.
- **C02**: applied. In 3.1, Karu §2.1 is no longer cited for the divisibility `mult(τ) ∣ mult(σ)`.
  The bullet now gives the reason (the box group of a face is a subgroup) and cites
  Haase–Paffenholz–Piechnik–Santos §4.3, and says Karu §2.1 records the inequality. Checked:
  - karu2000 line 156: "the multiplicity of σ1 is at most the multiplicity of σ2";
  - hpps2021 lines 3211–3213: the natural inclusion `Λ_F/L_F ≤ Λ/L_Δ`.
- **N01**: applied.
  - `AddSubgroup.relIndex` is used by no layer and is removed from "From Mathlib".
  - `Submodule.span` is used (`ConeComplex.span_cone`, `IsHeightBasisCone`). The contract now says
    what for, and it is added to the *Needs:* lines of 0.1 and 9.3.
  - `Module.Dual` is given its use too.

**Fixes from my own reviewer read:**
- **Overview.** The overview said ConvexAnalysisAndDuality "supplies the support function". 7.2 defines
  `h_P` itself (`minPairing`) and only compares it with that roadmap's `supportFunction`, so the clause
  was removed. The overview now names Tau Ceti and four roadmaps, which is within the two-to-five rule,
  and runs to about 490 words. The scope and contract still cite ConvexAnalysisAndDuality for the
  comparison.
- **Scope bullet on HeightsRationalPointsAndObstructions §3.15** (above).

The README was already in the required order: Summary, Conventions, Layers 0–11, Downstream
consumers, Scope and ownership, Exact supplier contracts, References. No reordering was needed.
`metadata.toml` (`topic = "math.CO"`) is unchanged and matches the form of the folders on main.

## Adversarial pass

The pass covers each statement and convention, with the values computed.
- "Q" is the quadrant `ℝ²_{≥0}` with `ℤ²`.
- "⟨u,v⟩" is the cone spanned by u and v.

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| Convexity convention (witness) | Q, star at (1,1) | `max(−a,−b)` is −b on a≥b and −a on a≤b, with its break at a=b; `pol = a+b+min(a,b)` gives 1, 1, 3 at e₁, e₂, (1,1) | true; signs consistent with ShimuraCompactifications §0.15 | none |
| Multiplicity convention | ⟨(1,0),(1,2)⟩ | det 2, generators primitive | 2 | none |
| Normal-fan convention | P=[0,1] | min of ux at 0 ⇔ x≥0; at 1 ⇔ x≤0; interior ⇔ x=0; `h_P=min(0,x)` | true | none |
| `N^(c)` convention | Q, ℓ=a+2b, c=2 | 2 ∣ a+2b ⇔ 2 ∣ a | `2ℤ×ℤ` | none |
| 0.1 face morphism; `IsFaceMorphism` | `2ℤ→ℤ` on the ray; rank 0 → any; ray (1,0) in ℝ² | range 2ℤ ≠ ℤ = `coneSublattice`; zero map: injective, ⊥ is a face (salient), range {0} = sublattice of ⊥; the ray does not span ℝ² | rejects the wrong model; degenerate case passes | none |
| 0.2 barycentre, simplicial/regular | ⟨(1,0),(1,2)⟩; square cone | b=(2,2), content 2; 4 rays in rank 3, b=(2,2,4) | true | none |
| 1.1 cone complex; `ConeComplex` | ι=∅; one cell; two quadrants glued along both rays; Q with one ray | ∅ is allowed; one cell forces rank 0 (only face ⊥, and span = ⊤); glued: each face of Qⱼ is the image of exactly one of 0, r₁, r₂, Qⱼ; Q with one ray: face ℝ≥0e₂ comes from no cell | true; a<b gives rank a < rank b | none |
| 1.1 unique zero cell | any b | {0} ⊆ σ_b is the image of exactly one a; injectivity gives σ_a = 0 | true | none |
| 1.2 components ↔ zero cells | two zero cells only; glued quadrants | different zero cells give `σ_a ∩ σ_b` = empty union; glued quadrants: support ℝ², images meet in two rays | true | none |
| 1.3 slicing function ⇔ morphism to half-line | Q, ℓ=a+2b; ℓ=a | positivity on relint from "≥0, not ≡0" (zero set is a face); ℓ=a vanishes on e₂ | equivalence true | none |
| 1.4 complex of a fan | fan of ℙ²; `Fan.ofCone` Q | 7 cells; adjacent cones meet in one ray; 4 cells | true | none |
| 2.1 subdivision (characterization) | Q, star at (1,1); `(2ℤ,ℝ≥0)→(ℤ,ℝ≥0)` | 6 cells, bijective on supports, lattices equal; the alteration is bijective but lattices differ | the lattice clause is needed | none |
| 2.1 Check, orthant + ⟨e₁,e₂,−e₃⟩ | ray (1,1,0) in one cell only | induced fans on the common face differ | true | none |
| 2.2 common refinement | Q, stars at (1,1), (1,2) | rays e₁, (1,1), (1,2), e₂; 3 two-dimensional cones | true | none |
| 2.3 induced subdivision | `(a,b,c)↦(a,b+c)`; `(a,b)↦a+b` | `{a≥b+c} = ⟨e₁, e₁+e₂, e₁+e₃⟩`; other cone has 4 rays; second: {0}, Q only from the top cell | true; faces from c<a needed | none |
| 2.4 index of `N^(c)` | ray, ℓ=3t, c=2,3; zero cell | `ℓ⁻¹(lcm(c,d)ℤ)`, index lcm/d = c/gcd: 2, 1; d=0 gives c/c=1 | true | none |
| 2.4 `(N^(c))^(c')` | c=2, c'=3 | c ∣ ℓ and c' ∣ ℓ/c ⇔ 6 ∣ ℓ | true | none |
| 2.4 regularity not preserved | Q, ℓ=a+b, c=2 | `⟨(2,0),(0,2)⟩` has index 4 in ℤ², `N^(2)` index 2, so index 2 in `N^(2)` | not regular, as stated | none |
| 3.1 box points, mult | ⟨(1,0),(−1,4)⟩; ⟨(2,0),(0,1)⟩; ray (1,2) | `(λ−μ,4μ)` integral gives (0,k), k=0..3; primitive generators give mult 1 although det 2; mult 1 in its own lattice | true | none |
| 3.1 `mult(τ) ∣ mult(σ)` | ⟨(1,0),(1,2)⟩ and its rays | 1 ∣ 2 | true | citation fixed (C02) |
| 3.2 index formula | x=(1,1); x=(0,2); x=(2,2) | 1 = ½·2; 2 = ½·4 but mult of ⟨(0,1),(−1,4)⟩ is 1; 2 = 1·2 | true; equality needs x primitive, decrease needs a box point | none |
| 3.3 `starCones` | fan of faces of Q at (1,1); fan of ℝ at 1; x=0; square cone at (0,0,1) | {0, ρ₁, ρ₂, ray(1,1), ⟨e₁,(1,1)⟩, ⟨(1,1),e₂⟩}; ℝ≤0 not extended (no cone ⊇ it contains 1), else ℝ (not salient); x=0 gives ∅; two simplicial cones | true; n≠0 in `IsStarSubdivisionAt` needed | none |
| 3.3 multiplicity drop | ⟨(1,0),(1,3)⟩ at (1,1) | dets 1 and 2 (< 3) | true | none |
| 4.1 additive form of strictness | Q, star at (1,1), ψ=0 and ψ=−min | ψ=0 additive on e₁, e₂ (no common cone); −min(1,1) = −1 ≠ 0 | true both ways | none |
| 4.1 absolute versus relative | `|x|`, `−|x|` on ℝ | `−|0| = 0 > −1 = ½(−|−1|−|1|)` | true | none |
| 4.2 `Σ_ψ` | `|a−b|`; `|2a−b|+|a−2b|`; `max(a,√2b)` | break a=b; pieces 3b−3a, a+b, 3a−3b, all distinct; irrational wall | true; rationality needed | none |
| `IsProjective` | ψ=0; ι=∅ | additive everywhere, so interiors of two maximal cones share a cone, so only the identity; empty family | not vacuous | none |
| 4.3 star function | Q at (1,1); face γ ⊉ τ | `max{t:(a−t,b−t)≥0} = min(a,b)`; on γ, t>0 forces x ∈ γ, so 0 | true, compatible | none |
| 4.3 composition `ψ+εψ'` | ε = ½, 1, 2 | pieces −b, (ε−1)a−εb, −(1+ε)a; ε=1 merges the first two; ε=2: at a>b, a−2b > −b | small ε needed | none |
| 4.4 extension by coning | Q, ψ₀ = t on ρ₁, 2t on ρ₂, value ∓10 at (1,1) | −10: pieces (1,−11), (−12,2), convex; +10: pieces (1,9), (8,2), with 8 > 1 at e₁, not convex | the sign "large negative" is needed | none |
| 4.4 relative Chow | rays (1,2), (2,1) | `|2a−b|+|a−2b|` reproduces it | true | none |
| 5.1 barycentric order | orthant ℝ³ | decreasing: 6 cones ∋ (1,1,1); increasing gives ⟨e₁, e₁+e₂, e₁+e₃⟩, with (1,1,1) needing coefficient −1 | order matters | none |
| 5.1 meeting / order complex | two disjoint rays | B=Σ, two zero cells versus one empty chain | needs one zero cell (stated) | none |
| 5.2 fan in W | ⟨(1,0),(1,2)⟩; Q | (2,2)↦e_σ so (1,1)↦½e_σ; Q: ⟨e₁,(1,1)⟩ is a basis and maps to a basis | regularity needed for a lattice iso | none |
| 6.1 reduced diagrams | r, r′ → Q onto one ray | one image, two sources: violates the 4th clause | 4th clause needed | none |
| 6.2/6.3 swap quadrant | star at (1,2) alone; with (2,1); B | not symmetric; symmetric; one cone ⟨e₁,(1,1)⟩ up to swap | true | none |
| 7.1 normal fan; `exists_normalFan` | P=[0,1] (n=±1, b=0,−1); κ=∅; V=0; triangle; [0,1]×{0}; {u₂≥0}; [√2,∞) | cones ℝ≥0, ℝ≤0, {0}; κ=∅: P=all, cone {0}, support {0}; V=0: cone {0}; rays (1,0), (0,1), (−1,−1); line {0}×ℝ in every cone; {0}, ℝ≥0(0,1); support ℝ≥0, `h=√2x` | true; full dimension and nonemptiness needed | none |
| 7.1 recession cone in Lean | convex nonempty P | `u+w∈P ∀u` iterates to u+kw, and convexity gives every t≥0 | equals the recession cone | none |
| 7.2 additivity | P=[0,1], x=1, y=−1; x=1, y=2 | h(0)=0 ≠ 0+(−1); h(3)=0=0+0 in ℝ≥0 | true both ways | none |
| 7.2 rational versus integral | {u₂≥½}; (x², y) | h(0,1)=½; `min(2x₁,x₂)`, h(1,2)=2, det⟨(1,0),(1,2)⟩=2 | true | none |
| 7.2 `h_P = −supportFunction(P)(−x)` | general | sup u(−x) = −inf u(x) | true | none |
| 7.3 polytope of ψ | ℙ² fan, ψ = min(0,x₁,x₂); ψ=0 | `P_ψ` = conv{(0,0),(1,0),(0,1)}; {0}, not full-dimensional; strictness gives full dimension (ψ(x₀)+ψ(−x₀)=0 would force a common cone) | true | none |
| 7.4 rays cut out P | triangle + ray (1,1); {u₂≥0}; whole space | `u₁+u₂ ≥ 0` redundant; u₂≥0; empty intersection | true | none |
| 8.1 same rays | square cone | first step: 2 simplices; later steps are on rays, so identity | true | none |
| 8.2; `exists_regular_projective_subdivision` | ⟨(1,0),(1,3)⟩; ι=∅; one zero cell; regular complex | box (1,1), (1,2); dets 1, 2, then 1, 1; trivial; identity (⊥ regular); identity, ψ=0 | true | none |
| 8.3 normal fan of (x², y) | star at (1,1) | dets 1, 1, plus ⟨(0,1),(1,2)⟩ det −1 | regular | none |
| 9.1 cone of a complex | two segments glued at both ends; [0,2], [1,3], [1,2] | two quadrants glued; poset path 0–2–1–3 | true | none |
| 9.1 intersection property passes to subdivisions | C ⊆ σ_a, D ⊆ σ_b, c = meet | C∩σ_c, D∩σ_c ∈ Φ_c, so C∩D is a common face | true | none |
| 9.2 dilation | [0,1], c=2; Q, ℓ=a+2b, c₀=2 | slice t ∈ [0,2]; generators (2,0), (0,1) at height 2, lattice A = {ℓ=2} | true | none |
| 9.3 index under dilation | triangle (0,0),(1,0),(1,2), c=2 | det of (0,0,2),(2,0,2),(2,4,2) is 16; /2 gives 8 = 2²·2 | `c^k·i` true | none |
| 9.3 box-point transport | `Σmᵢ(vᵢ,1)` at height h | coefficients `m₀−(h−1), m₁, …`, sum 1, none integral | matches `IsNondegenerateBoxPoint` | none |
| `IsHeightBasisCone` | C=0; Q, ℓ=a+2b, c=2; ray (1,2), ℓ=a+b, c=1, 3 | k=0, {0}={0}; basis (2,0),(0,1), closure 2ℤ×ℤ = {2 ∣ a+2b}; c=1 impossible (3t=1), c=3 holds | true; c matters | none |
| 9.4 pulling | [0,2]² | normalized area 8, so 8 unimodular triangles | true | none |
| 10.1 canonical refinement, projectivity function | unit triangle, c=2 | g on [k,k+1] is (2k+1)t−k(k+1); interval sums give walls xᵢ=1 (midlines), 4 cells | true | none |
| 10.1 order dependence | tetrahedron, c=2 | diagonal v₀+v₂–v₁+v₃ versus v₀+v₁–v₂+v₃ (as at UnimodularTriangulationsAndKnudsenMumfordWaterman §3.2) | true | none |
| 10.2 one star | triangle (0,0),(1,0),(1,2), edge F | edge lattice ℤ(0,2) in ℤ(0,1): index 2; box (1,1,1); k+1=2 ∣ c=2 | consistent | none |
| 10.3 index reduction | ν=1; tetrahedron (1,1,3) | would ask for index 0; facet minors gcd 1, box coefficients ⅓(1,2,2,1), ⅓(2,1,1,2) | true | none |
| 11.1; `exists_projective_unimodular_dilation` | Reeve, q=2; components with c=2, 3; only zero cells | c=1 fails (only the 4 vertices at height 1, index 2); c=6: 6m = 2·3m = 3·2m; trivial | true; "for every m" needed for the lcm | none |
| 11.1 route height | cell with n vertices, b = g·p | primitive in `N^(c₀)` at height lcm(c₀, n/g) = c₀ | true | none |
| 11.2; `exists_projective_semistable_subdivision` | Q, ℓ=a+2b; ⟨(1,0),(1,2)⟩, ℓ=x; rays with ℓ=1, 2 | c=2, basis (2,0),(0,1); star at (1,1), dets 1, 1, ℓ=1; c=2: generators 2 and 1, both of height 2 | true | none |

No statement was found false or vacuous, and no hypothesis needed adding.

## Ownership against open work

Ownership against open pull requests was checked with `roadmaps grep` over all 391 open heads and
main, by object (the list in "Supplier replacements"). The closest roadmaps the overlap tool names were
read at their heads: UnimodularTriangulationsAndKnudsenMumfordWaterman, AnalyticToricGeometry (the
open #4352 is a terminology revision), IntegerHullsAndChvatalGomoryCuts, ConnectedLayerFamilies and
AnalyticToricGeometryPartII.

This roadmap is the owner of its objects. No roadmap on main or in an open pull request states cone
complexes with cellwise lattices, their (projective, barycentric, star) subdivisions, generalized
cone complexes, general normal fans, or the Knudsen–Mumford–Waterman theorem for complexes;
UnimodularTriangulationsAndKnudsenMumfordWaterman lists that last one as not treated.
IntegerHullsAndChvatalGomoryCuts claims rational Minkowski–Weyl, which ScatteringDiagrams §1.1 on main
already owns. This roadmap cites ScatteringDiagrams, which is the owner earlier in the order. No
declaration of `Suggested.lean` reuses the qualified name of a declaration in another roadmap.

No notion moved down from a later roadmap.

## Unresolved, for the worker and the human reviewers

- **Prior formalization.** UnimodularTriangulationsAndKnudsenMumfordWaterman (Scope and ownership)
  records an outside Lean proof, in the Resolution project, of a Knudsen–Mumford–Waterman theorem
  for finite complexes of rational polyhedral cones with positive heights. I could not read that
  repository. The README does not cite it, and `Suggested.lean` was not compared with it. Whether
  11.1–11.2 should name it as prior work, and its licence, are for the humans. The accepted review
  raised the same question.
- **Normal-fan gaps on main.** MixedHodgeModulesAndIrregularHodgeTheory (gap toric-normal-fan) and
  KloostermanMomentsAndPotentialAutomorphy (gap toric-polytope-projective-embedding) name
  AnalyticToricGeometryPartII as provider of the normal fan. That roadmap does not state one. This
  roadmap states the combinatorial half (7.1, 7.4, 8.3) and says so under Downstream consumers.
  Re-pointing those gaps is a revision of those roadmaps, outside this job.
- **Unchecked sources.** Kempf–Knudsen–Mumford–Saint-Donat (kkms1973) is uncertified and was not read.
  Its locators rest on the papers that quote it, as the review recorded.
- **LocalUniformization** exists only as a board target that names this roadmap as a supplier. The
  README lists it among the proposed consumers, and no change is needed.

No text read in this job (reviews, roadmaps, sources) asked for anything outside the job.


Pull request: #4702 (roadmap/cone-complexes-and-subdivisions at 23fc4cc)
