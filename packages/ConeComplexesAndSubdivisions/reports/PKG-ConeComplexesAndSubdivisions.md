# PKG-ConeComplexesAndSubdivisions

Package: `packages/ConeComplexesAndSubdivisions/README.md`, `Suggested.lean`, `metadata.toml`
(`topic = "math.CO"`), `sources.toml`. `design/plan.json` is unchanged: no supplier gap is needed
(`gaps` stays `[]`).

## Headline theorems

| Headline (README) | Status | Lean name |
|---|---|---|
| Regular projective subdivisions: every finite cone complex has a regular subdivision, projective over it, obtained by finitely many star subdivisions at lattice points, keeping every regular cell (8.2) | stated | `exists_regular_projective_subdivision` |
| Knudsen–Mumford–Waterman theorem for lattice polytopal complexes (11.1), in the cone form of 9.1–9.3 | stated | `exists_projective_unimodular_dilation` |
| Semistable form over the half-line (11.2) | stated | `exists_projective_semistable_subdivision` |
| Normal fans: fan, support = dual of the recession cone, strict convexity of `−h_P` (7.1–7.2) | stated | `exists_normalFan` |

All four are statable at the pins; nothing is listed as not statable. The definitions added only
to state them: `stdLattice` (with the proved `isIntegralLattice_stdLattice`), `stdExtend`,
`IsFaceMorphism`, `ConeComplex`, `ConeComplex.SlicingFunction`, `ConeComplex.Subdivision`,
`ConeComplex.Subdivision.IsRegular`, `starCones`, `ConeComplex.Subdivision.IsStarSubdivisionAt`,
`ConeComplex.Subdivision.IsIteratedStarSubdivision`, `ConeComplex.Subdivision.IsProjective`,
`IsHeightBasisCone`, `rationalPolyhedron`, `minimizingCone`, `minPairing`. Each is a predicate,
a structure bundling data that exists at the pins (cones, fans, additive maps), or a
specialisation of a library notion, with a real body; none is sorry'd. They are many because
cone complexes (cells with their own lattices) are not in either library; each one is used by a
headline statement. Cells are presented on `ℤ^r ⊆ ℝ^r`; the README Conventions ("Standard
presentation of cells") say why this loses no generality (choice of basis per cell, statements
invariant under isomorphism).

The star-subdivision clause of 8.2 is stated, not dropped: it needed `starCones` and the two
star-subdivision predicates. Projectivity in Lean is the additive form of strict convexity
(`ψ(x + y) = ψ(x) + ψ(y)` only on a common cone); the README now proves the equivalence with
Danilov's form (4.1, new API bullet) and says so in 4.2.

## Elaboration

`lake env lean packages/ConeComplexesAndSubdivisions/Suggested.lean` (run from the content
checkout, after `lake build TauCeti.Geometry.Toric.Algebraic.Regular
TauCeti.Geometry.Toric.Algebraic.Fan.Subdivision TauCeti.Geometry.Toric.Algebraic.Cone.Sublattice`,
which completed successfully): exactly **4** warnings, all `declaration uses 'sorry'`, at lines
212 (`exists_normalFan`), 233 (`exists_regular_projective_subdivision`), 259
(`exists_projective_unimodular_dilation`), 271 (`exists_projective_semistable_subdivision`). No
other message.

Signature check: I put `#check @name` for all 20 declarations in a scratch copy and elaborated it
once. Every binder is in the declaration's own signature (no section `variable`s are used), and
each elaborated type matches its README statement. One change came from it: `starCones` had
landed in the `ConeComplex` namespace (`ConeComplex.starCones`); it is a statement about any
family of cones, so I moved it to the roadmap namespace under the Layer 3 comment. The scratch
copy also checked `stdLattice 2 ![3, -1] = ![3, -1]` by `simp`; that example is not in the file.

## Review notes applied (REV-DESIGN~2)

- **C01** (LogCalabiYauPairs bullet). Downstream consumers now says that roadmap would prove that
  `Σ(D)` (its §3.1, read at its open head) is a generalized cone complex (6.1), and that its
  subdivision maps (its §3.3) are subdivisions in the sense of 6.2, in the sense of 2.1 when the
  pair is strict. It gives the nodal cubic as the non-strict case: a quadrant with its two
  boundary rays glued.
- **C02** (7.2, "Σ_P is its subdivision"). Replaced by: the cones of `Σ_P` are the maximal domains
  of linearity of `−h_P` and their faces, with the additive criterion and its one-line proof.
  The text says outright that this is not an instance of 4.2 in general (`h_P` need not be
  rational, and the support need not be one cone). 4.2 stays only for the ideals of the dual
  monoid, and the *Needs* line says so.
- **N01** (manifest). The process wording is gone from the `version_note`s of
  abramovich-karu2000 (the sibling-target sentence is removed), acp2015, abramovich-temkin2019,
  amr1999 and abramovich-rojas1998 ("the design" → "this roadmap (6.1/5.2/9.1)"), and cls2011
  ("from memory" → "the section number not checked against the text").
- **N02**. The *Needs* line of 10.1 adds "UnimodularTriangulationsAndKnudsenMumfordWaterman §3.1
  and, for the vertex order, the route of its §4.2", and the supplier contracts have a §4.2
  bullet.
- **N03**. 9.1 now reads "the barycentric subdivision (5.1) of a complex with one zero cell, such
  as `C(X)`, has it".

## Other corrections and additions (no target, Check or example of the design removed)

- Layer 10–11 renamed the largest index `V` and the count `N` of HPPS to `ν` and `M`, which had
  clashed with the lattice `N` and the space `V` of the Conventions (10.3, its Checks, 11.1). HPPS
  Theorem 4.19 checked: "any c ∈ (d+1)!ℕ", `c^N T` (hpps2021 lines 3354–3358).
- Summary: "a basis of its lattice in `{n : c ∣ ℓ(n)}`" (was "a basis of the lattice"; a
  non-full-dimensional cone has a basis of its own lattice only). The same wording fix is in
  11.2. The Summary's KMW bullet says "projective over cmX … one rational function", matching
  4.2 and the Lean, and 4.2 now says an integral witness always exists after scaling. The
  normal-fan bullet states the additive criterion.
- 1.3: positivity of a slicing function at nonzero lattice points is equivalent to positivity on
  `σ_a ∖ {0}` (new bullet; the Lean uses the lattice form).
- 3.3: defines the star subdivision of a subdivision (needed for "finitely many star
  subdivisions"), shows that on the identity subdivision it is `Σ*(x)`, and proves it refines.
  New Check: the fan of ℝ at x = 1, separating the definition from the variant without "lies in a
  cone containing x" (that variant adds the non-salient cone ℝ).
- 4.1: additive form of strict convexity (statement and route). 4.2: new Check that strictness is
  what makes projectivity a condition (`ψ = 0` versus `−min(a,b)` on the star subdivision at
  `(1,1)`).
- 7.1: the Lean form of P (integral normals, real offsets) and a bullet identifying the
  minimizing cone of u ∈ P with `σ_F` for the face whose relative interior contains u.
- 9.3: new bullet "unimodular triangulations through cones" (`IsHeightBasisCone`).
- 11.1: the cone form (the Lean statement) and the reduction of several zero cells to one (lcm of
  the components' constants).
- Supplier contracts: added Mathlib `PointedCone.map`, `AddMonoidHom.compLeft`, `Pi.basisFun`,
  `LinearIndependent`, `AddSubgroup.closure`, `affineSpan`, `Real.sInf_of_not_bddBelow`, and Tau Ceti
  `TauCeti.Toric.isIntegralLattice_of_basis`, `TauCeti.Toric.Fan.IsRegular`,
  `TauCeti.IsConvexPolyhedron`.

## What the README could not support

Nothing is unsupported. The primary source of 1.1, 2.1, 4.2–4.4, 8.2 and 11.1–11.2 is
Kempf–Knudsen–Mumford–Saint-Donat; it is settled as uncertified and is cited only by the
locators that Abramovich–Rojas, Abramovich–Karu and Karu give for it. Fulton §3.4 and
Cox–Little–Schenck §11.1 are attribution only (uncertified). No new source was fetched and
nothing was added to `needs-references.toml`.

## Notions moved down from later roadmaps

None.

## Duplication sweep and ownership

**Removals: none.** Nothing the design states is owned elsewhere. I checked by object, not by
name, on main (`cf421cd`, re-checked at `80a22d6` after main moved), at the heads of the open
pull requests (`roadmaps grep` over all 368 heads), and in the pinned Mathlib and Tau Ceti.

- Cone complexes, generalized cone complexes, slicing functions, lattice polytopal complexes: on
  main, "cone complex" occurs only in the unrelated sense (mapping cones) in
  IntegralHeckeAndGaloisDeterminants, K3BlochGroups and UniformWildKernelBounds, plus one
  sentence of MixedHodgeModulesAndIrregularHodgeTheory. "Slicing function" and "lattice
  polytopal" occur nowhere. At the open heads, only LogCalabiYauPairs (`Σ(D)`, compared in
  Downstream consumers) and bulk revisions. In the pins, "cone complex structure" in
  `TauCeti/Geometry/Toric/Analytic` means a complex-manifold structure; there is no cone complex.
- Normal fans: no owner anywhere. HeightsRationalPointsAndObstructions §3.15,
  KloostermanMomentsAndPotentialAutomorphy and MixedHodgeModulesAndIrregularHodgeTheory only use
  them. Their gaps toric-normal-fan and toric-polytope-projective-embedding are addressed to
  AnalyticToricGeometryPartII. That roadmap does not state the normal fan on main, nor at its
  open revisions (#4628, #4629: same lines as main). SymplecticGeometry/ConvexityToric (nested,
  on main) has Delzant polytopes and gives fans to AnalyticToricGeometry (now under
  `Completed/`), which has no normal fan.
- Star subdivisions: Tau Ceti `TauCeti.Toric.Fan.starSubdivisionAlong` (a regular fan, at a
  barycentre) is cited and compared in 3.3, not restated. The general star subdivision at an
  arbitrary lattice point of a complex is not in the pins.
- Polyhedra: `TauCeti.IsConvexPolyhedron` (`TauCeti/Analysis/Convex/Polyhedron/Basic.lean`) is a
  predicate on sets of a topological vector space and has no rationality. `rationalPolyhedron` is
  a specific rational instance, recorded in the Tau Ceti contracts. ScatteringDiagrams §1.1 owns
  rational polyhedra in one space and is cited.
- Unimodular triangulations, KMW: UnimodularTriangulationsAndKnudsenMumfordWaterman (open, new
  roadmap of another author, read at its head) owns one lattice polytope in `ℝ^d`. Its scope
  lists "the compatible version for rational conical polyhedral complexes" as not treated. This
  roadmap owns that version and cites that roadmap's Conventions, §3.1 and the route of §4.2.
  All cited ids exist at its head.
- No declaration of `Suggested.lean` reuses the fully qualified name of a declaration in a
  roadmap I can read. The names live in `TauCetiRoadmap.ConeComplexesAndSubdivisions`; for example
  `minimizingCone` is distinct from ConvexAnalysisAndDuality's `normalCone`.

**Ownership against open pull requests.** I checked against all 368 open heads with `roadmaps
grep`, and read UnimodularTriangulationsAndKnudsenMumfordWaterman (#4526) and LogCalabiYauPairs
(#4246) at their heads with `roadmaps show`. Neither is among the 44 sibling checkouts of
`open-pull-requests.md`, and none of those 44 touches this subject. `overlaps.md`: no open pull
request changes this roadmap, and no cited id is dropped. Closest roadmaps: UnimodularTriangulations… (above),
AnalyticToricGeometry and Part II, ScatteringDiagrams, ConvexAnalysisAndDuality: nothing owned
twice.

**Dependency on an open pull request.** UnimodularTriangulationsAndKnudsenMumfordWaterman is an
open pull request adding a new roadmap. It is not in `ORDER.txt`, and depcheck is silent about it.
This roadmap cites its Conventions, §3.1 and §4.2 (route), so it should merge after that roadmap.
The worker should name it in the merge-order paragraph. No id cited here is defined only by an
open *revision*.

**Library names checked by hand** (the resolver does not check pins on this host). Every
backticked Mathlib or Tau Ceti name in the README is declared at the pins. The one exception is
`PointedCone.fg_iff_dualFG`, which is ScatteringDiagrams' own declaration
(`TauCetiRoadmap/ScatteringDiagrams/Suggested.lean` line 109) and is cited as that roadmap's.
`roadmaps resolve`: no cross-roadmap citation and no Lean name found nowhere.

## Dependency check

```
depcheck: 50 roadmaps, 246 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line. ConeComplexesAndSubdivisions is already in `ORDER.txt`
(line 457, last), after all its suppliers on main.

Full gate on a scratch copy of the three package files:

```
gate ConeComplexesAndSubdivisions: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 mathlib-subimports=0 no-import-mathlib=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0 FAIL
  git: git status --short: fatal: not a git repository (or any of the parent directories): .git
```

`git=1` comes from the scratch copy not being a git repository; every content check is 0.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `isIntegralLattice_stdLattice` | r = 0; r = 2 | empty bases, `ℝ^0`; `stdLattice 2 ![3,−1] = ![3,−1]` (proved by `simp` in scratch) | proved, no sorry | none |
| `IsFaceMorphism` | `×2 : ℤ → ℤ` on `ℝ≥0`; zero map from `ℤ^0` | injective, image `ℝ≥0` a face, range `2ℤ` ≠ `coneSublattice` = ℤ → rejected; range `{0}` = lattice of `{0}` → accepted | matches 0.1 Checks | none |
| `ConeComplex` unique-image axiom | two quadrants glued on both rays; quadrant with one ray cell; two ray cells onto `ℝ≥0e₁` | 5 cells, each face of `Q₁` image of one cell → accepted; face `ℝ≥0e₂` image of none → rejected; face `ℝ≥0e₁` image of two cells → rejected (∃!) | agrees with 1.1 and 6.1 Checks | none |
| `ConeComplex` zero cells | cell `a` of rank 0 with `b < a` | image of `b` must be the only face `{0}`, also the image of `a` → `b = a` | zero cells minimal | none |
| `SlicingFunction.pos` (lattice form) | quadrant, `a + 2b`; `a` | `(0,1) ↦ 2 > 0`; `(0,1) ↦ 0` | first accepted, second rejected; equivalent to the real form (1.3 bullet) | 1.3 bullet added |
| `Subdivision.compatible` | `a = b`; orthant + `⟨e₁,e₂,−e₃⟩`, ray `(1,1,0)` in orthant only | `stdExtend (id) = id`, tautology; common face fans differ | rejected as in 2.1 Check | none |
| `starCones` | ℝ fan at `x = 1`; quadrant at `(1,1)`; at `(2,0)` | `{0, ℝ≤0, ℝ≥0}` (join of `ℝ≤0` excluded, else `ℝ`); `{0, ρ₁, ρ₂, ray(1,1), ⟨e₁,(1,1)⟩, ⟨e₂,(1,1)⟩}`; unchanged fan | correct; condition needed | new 3.3 Check |
| `starCones` = `Σ*(x)` on the identity subdivision | square cone at `(0,0,1)` | faces not containing v: two facets through `(1,1,1)` and their rays → cones `⟨v,(1,0,1),(1,1,1)⟩`, `⟨v,(0,1,1),(1,1,1)⟩` | matches 3.3 Check | 3.3 text |
| `IsStarSubdivisionAt` normal form | `n = 0`; n on a ray of the square cone with τ the 3-cone | excluded by `n ≠ 0`; excluded by the relative-interior clause (the ray face contains it) | normal form as in 1.2 | none |
| `IsIteratedStarSubdivision` | k = 0; `⟨(1,0),(1,3)⟩` | identity; two steps at `(1,1)` (dets 1, 2) then `(1,2)` (dets 1, 1) | 8.2 Checks hold | none |
| `IsProjective` | identity, ψ = 0; star at `(1,1)`, ψ = `−min(a,b)`; same with ψ = 0 | additive everywhere, one cone `σ` → accepted; pieces `−b`, `−a`, `ψ(e₁+e₂) = −1 ≠ 0` → accepted; `ψ(e₁+e₂) = 0 = 0+0`, `e₁`, `e₂` in no common cone → rejected | strictness needed | new 4.2 Check |
| 4.1 additive form ⇔ strict convexity | quadrant star at `(1,1)`; `−h` on `ℝ` for `[0,1]` | as above; `max(0,−x)`: `x=1,y=−1`: `0 ≠ 0 + 1` | equivalence holds (route in 4.1) | 4.1 bullet |
| 4.2 integral witness | ψ with pieces rational on `ℤ^r` | common denominator D of finitely many pieces; Dψ integral, convex, same domains | holds | 4.2 sentence |
| `rationalPolyhedron`/`minimizingCone`/`exists_normalFan` | `P = [0,1]` (normals ±1, offsets 0, −1) | cones at u = 0, 1, ½: `ℝ≥0`, `ℝ≤0`, `{0}`; support ℝ = dual of `{0}` | fan as claimed | none |
| same, degenerate | κ empty; `V = 0` | P = whole dual space, cones `{0}`, rec = all, support `{0}`, `minPairing 0 = 0`; P = `{0}`, affine span ⊤ | statements hold | none |
| same, hypotheses needed | P = ∅; segment `[0,1]×{0}` | cones ∅, support ∅ ≠ dual of rec = `{0}`; every cone contains `{0}×ℝ` (not salient) | false without `hne`, `hfull` | none |
| additivity in `exists_normalFan` | Newton polyhedron of `(x², y)`: `u₁ ≥ 0`, `u₂ ≥ 0`, `u₁ + 2u₂ ≥ 2` | `h = min(2x₁, x₂)`; `h(1,1) = 1 ≠ h(1,0) + h(0,1) = 0`; cones `⟨(1,0),(1,2)⟩` at `(0,1)`, `⟨(1,2),(0,1)⟩` at `(2,0)`: no common cone | ⇔ holds | none |
| 7.2 rewording (C02) | `P = [0, √2]` | `h = min(0, √2x)`, not rational; fan still toric (integral normals) | not an instance of 4.2, as now stated | 7.2 text |
| `exists_regular_projective_subdivision` | ∅ cells; zero cells only; `⟨(1,0),(1,2)⟩` | trivial; identity, `isRegularCone_bot`; star at `(1,1)`: dets 1, 1; rays kept | holds | none |
| `IsHeightBasisCone` | quadrant `a+2b`, c = 2; c = 1; zero cone | `(2,0),(0,1)`, ℓ = 2, closure `2ℤ×ℤ` = `{a even}`; `ℓ(0,1) = 2 ≠ 1`, ray `e₂` in every subdivision; k = 0 | as in 11.2 Checks | none |
| same, wrong variant without the closure clause | quadrant `a+b`, c = 2 | `(2,0),(0,2)`: ℓ = 2, closure `2ℤ²` of index 2 in `{a+b even}`, misses `(1,1)` | rejected only with the clause | 9.3 bullet cites the 2.4 Check |
| `exists_projective_unimodular_dilation` | segment `⟨(0,1),(1,1)⟩`, ℓ = 2nd coordinate; Reeve, q ≥ 2; two rays, ℓ = 1 | c = 1: cones `⟨(j,m),(j+1,m)⟩`, closure `ℤ(1,0)+ℤ(0,m)` = `N^(m)`, heights m; c = 1, m = 1 fails (index q); c = 1, generator `m·v` | holds; c > 1 needed in general | 11.1 cone form |
| 11.1 one zero cell ⇒ `C(X)` | ℓ(v) = 1 for a generator v | `N_a = ker ℓ ⊕ ℤv`, so `{ℓ = 1} ∩ N_a = v + ker ℓ` generates `N_a` | equivalence of 9.1 applies | none |
| 11.1 several zero cells | components with constants `c₁, c₂` | `c = lcm`, `cm = cᵢ·(c/cᵢ·m)` | holds | 11.1 text |
| `exists_projective_semistable_subdivision` | ray, ℓ = 3t; two rays, ℓ = 1 and 2 | basis `c/gcd(c,3)`, height `3c/gcd(c,3) = c` iff `3 ∣ c`; c even | holds | none |
| 10.3 (renamed ν, M) | tetrahedron `(1,1,3)`; ν = 1 | det 3, M = 1, c ∈ 24ℕ; conclusion asks for index 0 | Checks unchanged; HPPS Thm 4.19 matches | variables renamed |
| 9.1 (N03) | two disjoint rays | no common lower cell | sentence now restricted to one zero cell | 9.1 text |
| Standard presentation (Conventions) | cone `(N, σ)` with basis b of N | `b : N ≅ ℤ^r` carries σ to a toric cone of `ℝ^r` and face morphisms to face morphisms; headline statements transport | no loss of generality | Conventions bullet |

## Suspicious text

None. No fetched or read text contained instructions.

## For the human reviewers

- Prior formalization: UnimodularTriangulationsAndKnudsenMumfordWaterman (open) reports that an
  outside Lean project (the Resolution project) proves a KMW theorem for complexes of rational
  cones. It is not a dependency of Tau Ceti; nothing here relies on it.
- The four headline statements depend on fifteen small definitions, because the pins have no
  cone complexes. They are listed above with their roles.
