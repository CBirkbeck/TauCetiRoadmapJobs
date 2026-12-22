# PORT-DiscreteAndEuclideanGeometryDictionary: port report

- **Branch:** `roadmap/discrete-and-euclidean-geometry-dictionary`, created from main at `99ec789`.
- **Head commit:** `0128fa866` "DiscreteAndEuclideanGeometryDictionary: roadmap (README, Suggested.lean, metadata)".
- **Files:** `TauCetiRoadmap/DiscreteAndEuclideanGeometryDictionary/README.md`, `Suggested.lean`,
  `metadata.toml`. Nothing outside the folder is changed.

## Checks

**Build.** `lake build TauCetiRoadmap.DiscreteAndEuclideanGeometryDictionary.Suggested`, run on the
committed file:

```text
Build completed successfully (7046 jobs).
```

There are 11 warnings, all `declaration uses 'sorry'`, one for each of the 11 theorems. There are
no other warnings and no errors.

**Push gate:**

```text
gate DiscreteAndEuclideanGeometryDictionary: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
  note: section check: citations of roadmaps not on main read against the head of the open pull request that adds each: GradedPosetsAndGeometricLattices (#6060 at 2b09c67)
```

**Dependency check** (`gate --depcheck … --movable`):

```text
depcheck: 76 roadmaps, 269 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or `moved:` line.

**Section check** (`gate --sections … --base origin/main`):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GradedPosetsAndGeometricLattices (#6060 at 2b09c67)
sections: 0 finding(s) against 99ec78925b4b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Elaborated signatures.** I checked these mechanically. I appended `#check @name` for all 37
declarations of `Suggested.lean` (the constructors of `OrientedCircle` included) and for every
Mathlib and Tau Ceti name in the README, about 115 names. The `#check` lines and the extra imports
they needed were added to the module temporarily and built once with the brief's `lake build`
command. The file was then restored byte for byte, and the restoration was confirmed with `diff`
against the package.

- All library names resolve at the pins (Mathlib `9a422c5`, Tau Ceti `f98bd9c`), and none
  produced an error.
- Each elaborated type matches its README statement. All of the following are explicit binders of
  their own declarations, so none depends on a section `variable`:
  - `[Finite V]` and `[DecidableEq V]` on the rigidity theorems;
  - `[DiscreteTopology L]` and `[IsZLattice ℝ L]` on the ionic theorems;
  - `0 < N` and `0 < k`;
  - `hν : TauCeti.RepresentsLaplaceOnIoi ν p`;
  - `hsum`, which only `ionicEnergy_eq_integral` carries.

  Nothing changed: the package's `Suggested.lean` is kept byte for byte.
- `TauCeti.RepresentsLaplaceOnIoi` is defined at the pin as follows: for every t > 0,
  `p ↦ exp(−t p)` is integrable, and `f t = laplaceTransform μ t`. This agrees with the README's
  "a positive measure ν on [0, ∞) represents p as a Laplace transform on (0, ∞)".
- `TauCeti.filledHull K` is defined as `{x | IsBounded (connectedComponentIn Kᶜ x)}`. So
  `hypocycloidRegion_eq_filledHull` states exactly that Φ_n({|z| > 1}) is the unbounded component
  of the complement of the curve.

**Citations.** The citation tool's one lead, `OrientedCircle.IsTangentDisjoint` at README 5.1, is
declared in `Suggested.lean`, as `def IsTangentDisjoint` in namespace `OrientedCircle`. The `#check`
above confirmed it. Every supplier citation on a `*Needs:*` line was opened in the cited roadmap:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.6 | MathematicalBilliards §7.1 | main, `### 7.1 The carrier` | yes: tables over `TauCeti.SimplePolygon ℝ ℂ`; "a simple polygon gives a table with h = 0" | |
| 1.9 | ConformalMapping §5.3 | `Completed/`, `### 5.3 The Jordan curve theorem` | yes: two components, the bounded one `filledHull C \ C`, both with frontier C | completed roadmap on main |
| 1.10 | EllipticIntegrals §8.1 | main, `### 8.1 Perimeter of an ellipse` | yes: γ(t) = a cos t + i b sin t with e = √(1 − b²/a²) | used by the *Agreement* bullet |
| 3.2, 3.3 | LatticePackingsAndPerfectForms §3.1 | main, `### 3.1 The Voronoi cell` | yes: `voronoiCell A` is a compact convex polytope with 0 in its interior, and its ℤⁿ-translates cover with boundary overlaps | |
| 4.1 | SpatialPointProcessFoundations §1.1 | main | yes: `PointMeasure`, `PointMeasure.count` | |
| 4.2 | SpatialPointProcessFoundations §1.2 | main | yes: the vague topology on locally finite measures | |
| 4.3 | ThetaSeries §1.1 | main | yes: Poisson summation over a full lattice with Mathlib's 𝓕 | |
| 6.3 | GradedPosetsAndGeometricLattices §2.4 | open pull request head `2b09c67` (adds the folder) | yes: `IsLinearMatroid`, its existence and uniqueness, and rank = finrank of the span | the only supplier that is not on main |
| 6.4, 6.5 | TuttePolynomialAndArrangements §4.1 | main | yes: `IsGraphicMatroid`, with r(A) + c(A) = n | the overlap tool reports no open pull request dropping §4.1 |
| 7.2 | SpecialFunctionsTheta §1.1 | main | yes: θ₄(z \| τ) = Σ (−1)ⁿ q^{n²} e^{2inz} | used by the Checks |

The README also cites other roadmaps in comparisons, which are not needs. I checked each at the
head of its open pull request (BodiesOfConstantWidth, CombinatorialConvexPolytopes,
SwitchingGamesForestCountsAndBracedGrids) or on main (MatroidOptimization, KleinianGroups,
RulerAndCompassConstructions, AlmostPeriodicityAndBohrSets, CoulombAndRieszGases):
- `regularReuleauxVertex n w k = ρ e^{2πik/n}` with ρ = w/(2 cos(π/(2n))): BodiesOfConstantWidth,
  Conventions.
- `IsConvexPolytope`, `IsFacet` and the angle sum: CombinatorialConvexPolytopes, Conventions and
  §2.4.
- `infFlexes p bar`: SwitchingGamesForestCountsAndBracedGrids, Conventions. Planar frameworks:
  §4.0. Laman's count: §1.1, as its case k = 2.
- The rank `M.eRk`: MatroidOptimization, Conventions.

EllipsoidalFiguresOfEquilibrium exists nowhere: not on main, in no open pull request, not under
another name. See the doubts below.

**Ownership and duplication sweep.** I searched by object across main and all 433 open roadmap
pull requests at their heads, with `roadmaps grep` and `roadmaps show`. The patterns covered the
following objects:
- hypocycloids, deltoids and astroids;
- Apollonian objects and Descartes circles, quadruples and configurations;
- rigidity matrices, matroids and generic rigidity;
- parallelohedra;
- aperiodic and translational tilings;
- autocorrelation, diffraction, hyperuniformity, Bragg peaks and quasicrystals;
- isosceles and obtuse triangles, incircles, bicentric and tangential polygons;
- eccentricity, regular polygons and asymptotic density;
- ionic energy and charge distributions;
- generalised and oriented circles and bends.

The tool also listed the closest roadmaps: CombinatorialConvexPolytopes, PlanarLinkagesAndPolygonSpaces,
DelaunayTriangulations, BodiesOfConstantWidth and SwitchingGamesForestCountsAndBracedGrids among
the open ones, and DimerModelsAndLozengeTilings, RandomTessellations and MathematicalBilliards on
main. No roadmap states any object this roadmap owns:
- "Apollonian", "hypocycloid", "parallelohedr", "hyperuniform", "rigidity matroid" and "Descartes
  quadruple" occur nowhere else.
- The matches on main are other objects:
  - `IsTiling` of lozenge tilings in DimerModelsAndLozengeTilings;
  - autocorrelation of stationary processes;
  - the diffraction of a disc in optics;
  - an isosceles configuration of masses in NBodyProblemAndCentralConfigurations;
  - "quasicrystals" named as out of scope in TemperedDistributionsHomogeneousAndPrincipalValue.
- DelaunayTriangulations uses circumcircles of triangles only, through Mathlib's circumsphere.
- BertrandsTheoremAndTheKeplerProblem defines the eccentricity of a Kepler orbit from the
  Laplace–Runge–Lenz vector. That is a different object, equal on an elliptic orbit to the
  eccentricity of 1.10. Neither roadmap restates the other's.

So this roadmap is the owner of what its Scope lists. That includes 1.6, the planned
`gap:convex-polygon` (`additions.json` records it as this roadmap's own §1.6). Its home,
CombinatorialConvexPolytopes, is still a pull request, so the supplier-addition rule places the
statement here, with a sentence naming that roadmap and layer. Ownership against the open pull
requests was checked with the tools, not only against the 77 sibling checkouts.

## Draft pull request body

Adds the roadmap DiscreteAndEuclideanGeometryDictionary, a dictionary of the notions in which
recent papers in discrete and Euclidean geometry state their main theorems. Those theorems are:
- Euclidean triangles have no hot spots;
- the periodic tiling conjecture is false;
- every five-dimensional parallelohedron is an affine image of the Voronoi cell of a lattice;
- the local–global conjecture for integral Apollonian circle packings is false;
- further results on inscribed polygons, Kakeya-type maximal operators, minimal graphs, conformal
  welding, Fourier quasicrystals, generic rigidity and ionic crystals.

Later roadmaps on those subjects state the theorems and take the definitions they need from the
sections here. The roadmap defines each notion at the generality the papers use, with its elementary
API and Checks:
- special triangles and polygons, and convex polygons with incircles and circumcircles;
- hypocycloids and the eccentricity of an ellipse;
- translational tilings, periodic sets and aperiodic tiles;
- parallelohedra, their lattices and free directions;
- the density, autocorrelation, diffraction and (stealthy) hyperuniformity of point sets;
- oriented generalised circles, Descartes configurations, Apollonian packings, the Apollonian
  group, root quadruples and missing curvatures;
- rigidity matrices and generic rigidity matroids;
- periodic charge distributions and their energy per site.

Its acceptance test states the following headline theorems:
- Descartes' circle theorem with signed bends;
- the Apollonian group preserves the Descartes form, and the bend quadruples reached by swaps form
  one orbit of it;
- the generic rigidity matroid does not depend on the generic placement, and in dimension one it
  is the cycle matroid;
- for n ≥ 3 the hypocycloid with n cusps is a Jordan curve bounding the filled hull of its
  exterior map;
- the energy per site of an ionic crystal does not depend on the period, and it is the Laplace
  mixture of Gaussian energies.

## Roadmaps this one depends on that are still pull requests

- GradedPosetsAndGeometricLattices: its §2.4, the linear matroid, is used by 6.3. Another author's
  pull request adds this folder, together with other enumerative-combinatorics roadmaps. The section
  check read it at that head (`2b09c67`).

The README also cites three other roadmaps that are still pull requests: BodiesOfConstantWidth,
CombinatorialConvexPolytopes and SwitchingGamesForestCountsAndBracedGrids. These citations appear in
*Agreement* bullets and in Scope only, on no `*Needs:*` or Dependencies line, so they are not
dependencies.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already met the acceptance-test form:
- It states the 11 headline theorems of the Summary: three on hypocycloids, four on Descartes and
  Apollonian objects, two on rigidity and two on ionic energy.
- Its definitions have real bodies and serve only to make those theorems statable.
- It has no sorry'd data, no `set_option` and no examples.
- Its imports are the individual Mathlib and Tau Ceti modules it needs.

Its docstring says that every headline of the Summary is statable at the pins, and I agree. The file
is unchanged, and it builds at this worktree's pins.

## Supplier replacements and duplication removals

None were needed. The package already cites:
- Mathlib for Delone sets, prototiles and placed tiles, axis-parallel rectangles in ℂ, triangles,
  spheres and tangency, matroids and their ranks;
- Tau Ceti for the following:
  - convex polyhedra and facets, simple polygons, Jordan curves and filled hulls;
  - point measures and the vague topology, the dual lattice and Poisson summation;
  - completely monotone functions with Bernstein's theorem on both half-lines;
- the supplier roadmaps above for Voronoi cells, point processes, θ₄, the cycle matroid, the
  linear matroid, the ellipse curve, the Jordan curve theorem and polygonal tables.

The sweep above found no object that a roadmap on main or an open pull request already owns, so
nothing was removed and Scope and ownership is unchanged apart from the two sentences below.

## README fixes made in the port

The README was already in the required order: Summary, Conventions, Layers 1–7, Downstream
consumers, Scope and ownership, Exact supplier contracts, References. No reordering was needed. The
final review listed no small corrections or format notes. The red-team round 2 corrections were
already applied in the package. On my upstream read I changed the following:

1. **1.6, frontier.** The Tau Ceti theorem `TauCeti.IsConvexPolyhedron.intrinsicFrontier_eq_sUnion_facets`
   is about the *intrinsic* frontier. The text now says so, and adds that this is the frontier
   because K has nonempty interior.
2. **1.6 and Scope, home of the section.** "belongs with the convex polygons of
   CombinatorialConvexPolytopes" now reads "belongs in Layer 2 of CombinatorialConvexPolytopes".
   The supplier-addition rule asks this sentence to name the roadmap and its layer. Layer 2 holds
   its §2.4 on the angle sum of a convex polygon.
3. **4.1, *Lattices*.** The bullet claimed *uniform* density 1/covol(L) "by
   `ZLattice.covolume.tendsto_card_div_pow''`". That lemma, at the pin, counts `s ∩ n⁻¹L` for a
   fixed bounded set and integer n only. It gives neither real radii nor uniformity in the centre.
   The bullet now cites the lemma for that case and adds the sandwich argument for the general case:
   the disjoint translates ℓ + D, for ℓ ∈ L ∩ B_R(x), lie in `B_{R+δ}(x)` and cover `B_{R−δ}(x)`.
4. **5.4, gasket.** A bullet "*Gasket (cited)*" sat under "API, proved here" and ended "not proved".
   It is now an ordinary paragraph after the API list, saying that these facts are cited and are not
   targets. The claim "limit sets … have no carrier in the libraries" was checked at the pin. Tau
   Ceti has `Subgroup.limitSet`, but only for subgroups of PSL₂(ℝ) on the extended real line
   (`TauCeti/Analysis/Complex/Fuchsian/LimitSet.lean`, line 82). The sentence now says so.
5. **Conventions, matroid ranks.** The filed "Builds on" cites MatroidOptimization (matroid rank
   functions), which the package did not carry. The bullet now says that Mathlib's `Matroid.eRk` is
   also the rank MatroidOptimization uses: its Conventions write "The rank of a set is
   `M.eRk X : ℕ∞`". This adds no need.
6. **Scope, Laman's count.** The filed "Builds on" cites "SwitchingGamesForestCountsAndBracedGrids
   (… 1.1 Laman's count)", which the package did not carry. Scope now says that Laman's count is
   the case k = 2 of that roadmap's §1.1. Its text there reads: "For `k = 2` the second condition
   is Laman's count".

## Adversarial mathematics pass

Every theorem, Check and convention of the README was recomputed. The table records the computed
values. The Apollonian numbers were computed with a scratch script, by tree enumeration of the
packing and BFS of the orbit modulo 24.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions, angle witness | ∠(1,0)(0,0)(−1,1) | cos = −1/√2, angle 3π/4 | holds | none |
| Conventions, dual lattice witness | L = 2ℤ | L* = {y : 2y ∈ ℤ} = ½ℤ; covol 2 | holds | none |
| Conventions, Möbius witness | [[0,1],[1,0]] | (0·z+1)/(1·z+0) = 1/z; 0 ↔ ∞ | holds | none |
| 1.1, apex unique unless equilateral | (0,0),(2,0),(1,3); equilateral of side 1 | distances √10, √10, 2: only (1,3) is an apex; equilateral: all three | holds | none |
| 1.2, law of cosines and trichotomy | sides 2,3,4; 3-4-5; (0,0),(1,0),(−1,1) | 16 > 13 obtuse; 25 = 25 right; angle at 0 is 3π/4 | holds | none |
| 1.3, b² = 2ℓ²(1 − cos θ) | θ = π/2, ℓ = 1; θ = π/3 | b = √2 > 1, superequilateral; b = ℓ, equilateral, neither | holds | none |
| 1.4, side 2r sin(π/n) | r = 1; n = 2, 3, 4, 6 | 2, √3, √2, 1; square of 1.4's Check has side √2 | holds | none |
| 1.4, Reuleaux agreement | n = 3, w = 1; w = 0 | ρ = 1/(2cos(π/6)) = 1/√3, side 1 = w; w = 0 gives the zero family, r = 0 excluded | holds | none |
| 1.5, diag(2,1) image | square with vertices (±1,0),(0,±1) | image (±2,0),(0,±1): diagonals 4 ≠ 2, a rhombus that is no rectangle | holds | none |
| 1.5, `Complex.Rectangle` agreement | `Complex.Rectangle 0 (2+i)`; `Complex.Rectangle 0 2` | centre 1 + i/2, a = 2, b = 1; segment [0,2] with empty interior | holds | none |
| 1.6, non-quadrilateral Check | (0,0),(2,1),(0,2),(1,1) | (1,1) = ¼(0,0) + ½(2,1) + ¼(0,2), all weights positive | holds | none |
| 1.6, frontier | full-dimensional K | intrinsic frontier = frontier when the interior is nonempty | holds | wording (fix 1) |
| 1.7, incircle | 3-4-5; rhombus (±2,0),(0,±1); 1×2 rectangle | r = (3+4−5)/2 = 1; dist(0, x + 2y = 2) = 2/√5; 1+1 = 2 ≠ 4 = 2+2 | holds | none |
| 1.8, kite | (0,1),(√3/2,½),(0,−1),(−√3/2,½) | ¾ + ¼ = 1 on the unit circle; sides 1, √3, √3, 1; 1+√3 = √3+1 | holds | none |
| 1.8, regular inradius | hexagon exp(ikπ/3) | r cos(π/6) = √3/2 | holds | none |
| 1.9, `hypocycloidMap_injOn` | n = 2, z = i, w = −i; n = 3 | Φ₂(i) = 0 = Φ₂(−i), so n ≥ 3 is needed; for n = 3 the terms z⁻²w⁻¹ and z⁻¹w⁻² both equal 1 only if z = w | holds | none |
| 1.9, region bound | n = 3, \|z\| = 2 | \|Φ₃(z)\| ≥ 2 − ¼·½ = 1.875 > ½ = (n−2)/(n−1) | holds | none |
| 1.9, `hypocycloidRegion_eq_filledHull` | `filledHull` at the pin | U = Φ_n(\|z\|>1) is open, connected and unbounded, with frontier ⊆ H_n; so it is the unbounded component and P_n = ℂ ∖ U = filledHull | holds | none |
| 1.9, cusps and astroid | n = 3, 4 | \|Φ_n(ω)\| = 3/2, 4/3; ¾cos t + ¼cos 3t = cos³t, ¾sin t − ¼sin 3t = sin³t | holds | none |
| 1.10, eccentricity | a = 2, b = √3; a = b; spheroid | c = 1, e = ½, foci ±1; e = 0; √(1 − (1−e²)) = e | holds | none |
| 2.1, {0,1,3} does not tile ℤ | a ∈ {2, 1, −1} | {2,3,5}, {1,2,4}, {−1,0,2}: each meets {0,1,3} | holds | none |
| 2.1, ({0,1}+4ℤ) ⊕ {0,2} | residues mod 4 | {0,1} + {0,2} = {0,1,2,3}, each once | holds | none |
| 2.2, ℤ×{0} not periodic | H of finite index ∋ (0,m), m ≠ 0 | (0,0) + (0,m) ∉ ℤ×{0} | holds | none |
| 2.2, ℕ not weakly periodic | one-periodic member A ≠ ∅ | A = A − h, so A is unbounded below; ℕ is not | holds | none |
| 2.3, {0, ½} ⊆ ℚ aperiodic | A = ⋃[k, k+½) ∩ ℚ | A ⊕ {0,½} = ℚ; ℚ divisible, so its only periodic sets are ∅ and ℚ, and neither tiles | holds | none |
| 2.3, non-periodic tiling of {0,1}² | shift (0,2) | row −2 (s = 0) goes to row 0 (s = 1): parity mismatch | holds | none |
| 3.1, triangle not centrally symmetric | involution on 3 vertices | fixed vertex = centre = barycentre, which is interior: contradiction | holds | none |
| 3.2, L-tromino tiling | cells (0,0),(1,0),(0,1), T = {x + 2y ≡ 0 (3)} | values 0, 1, 2 mod 3: each cell covered exactly once | holds | none |
| 3.3, hexagonal lattice | b₁ = √3e^{iπ/6}, b₂ = √3e^{iπ/2} | Gram [[3, 3/2],[3/2, 3]]; bisectors at √3/2 = hexagon inradius | holds | none |
| 3.3, other inner products | α(x) = α₀x + β | P − α⁻¹(0) = α₀⁻¹DV₀(L) = Voronoi cell of α₀⁻¹L for ⟨α₀·, α₀·⟩ | holds | none |
| 3.4, facet vectors | [−1,1]²; brick [−1,1]×[−½,½] | ±2e₁, ±2e₂ give 2ℤ²; ±2e₁, ±e₂ give 2ℤ×ℤ | holds | none |
| 3.5, hexagon + [0,s] | s = 1 | area 3√3/2 + √3 ≈ 4.330 = covolume √3·(3/2 + 1) ≈ 4.330; facet vectors (0,√3) and (3/2+s, √3/2) | holds | none |
| 4.1, D(ℤ) | R = 2.5, 3 | open 5, 5; closed 5, 7; divided by 2R, both → 1 | holds | none |
| 4.1, no density | Λ = ⋃[4^k, 2·4^k) ∩ ℤ, R = 128, 256 | 85/256 ≈ 0.332; 85/512 ≈ 0.166 | holds | none |
| 4.1, lattice uniform density | L = ℤ, D = [0,1), δ = 1, x = 0.5, R = 10 | 18 = vol B₉ ≤ #(ℤ ∩ (−9.5, 10.5)) = 20 ≤ 22 = vol B₁₁ | holds | route (fix 3) |
| 4.2, van Hove | [−k,k], r = 1, k = 10; [0,k]×[0,1], r = ½ | 4/20 = 0.2 = 2r/k; ratio ≥ 1 | holds | none |
| 4.2, real-radius counterexample | R₃ = 256 | close ordered pairs ≈ R²/π ≈ 20861, vol πR² ≈ 205887, ratio 1/π² ≈ 0.101 | holds | none |
| 4.3, dilation | Λ = ℤ, c = 2 | direct: covol(2ℤ)⁻² δ_{ℤ/2} = ¼δ_{ℤ/2}; formula c^{−2d}(k ↦ k/c)_*δ_ℤ = ¼δ_{ℤ/2} | holds | none |
| 4.3, small R | ℤ, R = ½, ¼, ⅛; R = 1, 1.5 | 1/(2R) = 1, 2, 4; (2⌈R⌉−1)/(2R) = ½, 1 | holds | none |
| 4.4, non-ergodic mixture | ℤ+U or 2ℤ+2U | intensity ¾; atom ½ + ⅛ = ⅝; ⅝ − 9/16 = 1/16; variance ≈ (5/8 − 9/16)ℓ² | holds | none |
| 4.5, unions of cosets | ℤ = 2ℤ ∪ (2ℤ+1); m = 0 | ¼\|1 + e^{−2πik}\|² = 1 on ℤ and 0 on ½ + ℤ, so μ = δ_ℤ; m = 0 gives μ = 0, not stealthy | holds | none |
| 5.1, tangency and inversion | \|z\| = 1 and \|z − 3\| = 2; z ↦ 1/z on \|z − 1\| = 1 | distance 3 = 1 + 2; 2 ↦ ½, 1+i ↦ (1−i)/2, 0 ↦ ∞ | holds | none |
| 5.2, swap keeps the sign | (−1,2,2,3), t = 7, q = 17 | sums 6 and 22; 6·22 = 132 = 2·49 + 2·17 | holds | none |
| 5.3, `isDescartesQuadruple_bendQuadruple` | bounded and strip configurations; all orientations reversed | 36 = 2·18, sum 6; 4 = 2·2, sum 2; reversed sum −6, with overlapping interiors, so not a configuration | holds | none |
| 5.3, configuration Check | tangencies | \|½ − 2i/3\| = 5/6; \|2i/3\| = 1 − ⅓; strip circles at distance 2 = 1 + 1 | holds | none |
| 5.4, swaps and parabolics | (−1,2,2,3); strip; P₁, P₂ | new bends 15, 6, 6, 3; 4 at 1 + 7i/4 (\|1 + 7i/4 − i\| = 5/4); tr P₁ = tr P₂ = 2, tr[P₁,P₂] = −2 | holds | none |
| 5.5, form and orbit theorems | S₁(−1,2,2,3); (2,−1,2,3) | (15,2,2,3) with 22² = 2·242; the orbit apart from the root has max ≥ 6 (S₄ fixes the root), so the permuted quadruple, with max 3, is outside | holds | none |
| 5.6, curvature list | enumeration up to 30 | −1, 2², 3², 6⁴, 11⁴, 14⁴, 15², 18⁴, 23⁴, 26⁴, 27⁴, 30⁴, as stated | holds | none |
| 5.7, residues and missing curvatures | (−1,2,2,3); (−3,5,8,8) | orbit mod 24 of 40 quadruples; {2,3,6,11,14,15,18,23}, none missing up to 60; {0,5,8,12,20,21}, missing up to 60: 24, 36, 60 | holds | none |
| 6.1–6.2, edge function and matrix | K₃ at (0,0),(1,0),(0,1); K₂ in ℝ¹ | (1,2,1), doubled (4,8,4); [−1, 1] | holds | none |
| 6.2, rank bound | K₃ in ℝ²; K₂ in ℝ³ | 6 − 3 = 3 = rank; K₂ does not span ℝ³, the hypothesis excludes it | holds | none |
| 6.4, `linearIndepOn_rigidityMatrix_iff` | d = 0 | rows in the zero space: independent ⇔ F = ∅ on both sides; the empty family is generic | holds | none |
| 6.4, `linearIndepOn_rigidityMatrix_one_iff` | path 0–1–2, p = (0,0,1) | row 01 = 0, dependent forest; the Lean statement assumes `Function.Injective p` | holds | none |
| 6.5, complete-graph rank | d = 3, n = 2, 3, 4 | 0 ≠ 1 (n < d); 3 = C(3,2); 6 = C(4,2); at n = d − 1 the formula is 1 less than C(d−1,2) | holds | none |
| 7.1, admissibility | ℤ², N = 2 rock-salt; N = 1; ℤ, N = 4 | sum 0, squares 4; none for N = 1; squares 4 = 4¹ | holds | none |
| 7.2, `ionicEnergy_mul_period` | ℤ, (−1)^x, p = e^{−r}, N = 2, k = 2 | both sides Σ_{k≠0}(−1)^k e^{−k²} ≈ −0.6994 = θ₄(0 \| i/π) − 1 | holds | none |
| 7.2, `ionicEnergy_eq_integral` | p = 1/r with Lebesgue ν; p = 1/(r+1) with e^{−t}dt | −π²/6 ≈ −1.6449 on both sides; π/sinh π − 1 ≈ −0.7280 | holds | none |
| 7.2, `hsum` is needed | ℤ², rock-salt, p = 1/r | inner sums diverge, so the left `tsum` is 0; the right side is a finite nonzero integral of θ₄² − 1 | hypothesis needed | none |
| Lean context, all 11 theorems | `#check @` | every needed binder is explicit; no section `variable` is used | holds | none |

## Anything unresolved

- The Summary runs to about 530 words, a little over the guide's "about 500" for a long roadmap.
  I left it: every sentence carries a headline, a neighbour or the layer guide.
- `Suggested.lean` imports `Mathlib.Analysis.CStarAlgebra.Classes` and
  `Mathlib.Order.CompletePartialOrder`, which look incidental, probably `#min_imports` output. They
  exist at the pins, the gate accepts them, and the brief says a non-minimal list is no finding, so
  I kept the file byte-identical to the accepted package.
- McM26, the source of 1.9, remains uncertified, as in the final review: the publisher confirms
  the venue but the text was not read.

No suspicious instruction was found in any text read.

## Filed text

Board issue 41460 has 32 numbered definitions. Their filed "Checks" stand under each section, as
API bullets or Checks.

| filed section | where in the roadmap | mark |
|---|---|---|
| Isosceles triangle | §1.1 | reworded: stated in any Euclidean space, with the apex by index |
| Obtuse triangle | §1.2 | same |
| Superequilateral triangle | §1.3 | same (subequilateral as filed) |
| Regular polygon | §1.4 | corrected: F04 (REV-DESIGN-DiscreteAndEuclideanGeometryDictionary). Filed: "BodiesOfConstantWidth's `regularReuleauxVertex n w` is the case c = 0, φ = 0, r = w/(2cos(π/(2n)))". Now: for n ≥ 2 and w > 0, with k modulo n, while w = 0 gives no regular polygon |
| Rectangle | §1.5 | same |
| Incircle of a polygon | §1.7, with convex polygons as §1.6 | reworded; Pitot's converse kept as a theorem outside the targets, as filed |
| Bicentric polygon | §1.8 | same |
| Hypocycloid | §1.9 | reworded: similar images of Φ_n(unit circle), with the rolling circle an API bullet |
| Eccentricity of an ellipse | §1.10 | reworded; both filed comparisons carried, the EllipsoidalFiguresOfEquilibrium one as the spheroid Check (see Doubts) |
| Translational tiling | §2.1 | same: discrete form (a), measurable form (b) |
| Periodic set | §2.2 | reworded: the filed "weakly periodic" (A + h = A, h ≠ 0) is 2.2(b), named one-periodic; 2.2(c) is GT24's weak periodicity. Both filed Checks hold (see Doubts) |
| Parallelohedron | §3.2 | same |
| Affinely Voronoi parallelohedron | §3.3 | reworded: through `voronoiCell A`, with the filed DV₀(Λ) and inner-product forms as API |
| Lattice of a parallelohedron | §3.4 | reworded: t_F = 2(b(F) − b(P)), equal to the filed 2c_F for centred P |
| Free direction of a parallelohedron | §3.5 | same |
| Aperiodic tile | §2.3 | moved (from the filed Layer 2 order) and reworded: existence stated with GT24 locators |
| Asymptotic density of a point set | §4.1 | same; the route of the lattice bullet is completed in this port (fix 3) |
| Autocorrelation measure | §4.2 | same |
| Diffraction measure | §4.3 | reworded: a positive measure whose tempered distribution is 𝓕γ |
| Stealthy hyperuniform point set | §4.5, with hyperuniformity §4.4 | corrected: F03 (REV-DESIGN-DiscreteAndEuclideanGeometryDictionary). Filed Check 2: "Finite unions of translates of one lattice are stealthy". Now: unions of m ≥ 1 distinct cosets, the empty union not stealthy |
| Apollonian circle packing | §5.4, with configurations §5.3 | reworded; the limit-set sentence is cited, now as a paragraph (fix 4) |
| Apollonian group | §5.5 | reworded: the single-orbit statement is made precise for ordered quadruples reached by swaps in place |
| Integral Apollonian circle packing | §5.6 | reworded |
| Missing curvature of an Apollonian packing | §5.7 | same |
| Oriented curvature of a generalized circle | §5.1 | moved (first in Layer 5) |
| Descartes quadruple | §5.2 | same |
| Edge function of a framework | §6.1 | same |
| Rigidity matrix | §6.2 | same |
| Generic rigidity matroid | §6.4, with the row matroid §6.3 | reworded: the row matroid via GradedPosetsAndGeometricLattices §2.4 |
| Generically rigid graph | §6.5 | reworded: filed Check 2's "only applies for \|V\| ≥ d + 1" is written "#V ≥ d" (see Doubts); the definition's \|V\| ≥ d + 1 sentence is kept |
| Periodic charge distribution | §7.1 | same |
| Ionic crystal energy | §7.2 | same: the definition still assumes absolutely convergent inner sums; the *Period* bullet holds without them |

The filed "Builds on" citations are carried as follows:
- CombinatorialConvexPolytopes: in 1.6, 3.1 and Scope.
- MathematicalBilliards §7.1, LatticePackingsAndPerfectForms, SpatialPointProcessFoundations,
  ThetaSeries, TuttePolynomialAndArrangements §4.1, SpecialFunctionsTheta and ConformalMapping: as
  suppliers.
- OneParameterSemigroups (Part B): in the supplier contracts.
- BodiesOfConstantWidth and SwitchingGamesForestCountsAndBracedGrids §4.0: in *Agreement* bullets.
- SwitchingGamesForestCountsAndBracedGrids §1.1 (Laman's count): in Scope, added by this port
  (fix 6).
- KleinianGroups §0.1, AlmostPeriodicityAndBohrSets Layer 8 and Hausdorff distance: in Scope, as
  used by no definition.
- MatroidOptimization: in Conventions, added by this port (fix 5).

"TranslationalTilings" and "ApollonianCirclePackings" in the filed Needs are names of this
dictionary's own entries (2.1, 2.2, 5.4). "Centrally symmetric set (CombinatorialConvexPolytopes)"
does not exist there, so 3.1 states central symmetry.

## Beyond the filed text

- Five supporting sections: 1.6 convex polygons, 3.1 facets, vertex barycentres and central
  symmetry, 4.4 hyperuniformity, 5.3 Descartes configurations, and 6.3 the row matroid.
- The API bullets of every section, the Checks beyond the filed ones, the explicit convergence
  hypotheses of 7.2, and the 11 Lean headline theorems with the definitions they need.
- This port adds:
  - the intrinsic-frontier precision of 1.6 and its home layer;
  - the uniform-density route of 4.1, using the Mathlib lemma at the pin and a sandwich by a
    fundamental domain;
  - the 5.4 note that Tau Ceti's limit sets are Fuchsian only, checked at
    `TauCeti/Analysis/Complex/Fuchsian/LimitSet.lean`, line 82;
  - the MatroidOptimization cross-reference, checked in its Conventions;
  - the Laman's-count cross-reference, checked in SwitchingGamesForestCountsAndBracedGrids §1.1 at
    its head.

## Doubts about the filed text

- **EllipsoidalFiguresOfEquilibrium** (filed under "Eccentricity of an ellipse": "consumers:
  EllipsoidalFiguresOfEquilibrium Conventions (pr 3455)"). No roadmap of that name, or carrying a
  spheroid's meridional eccentricity, exists on main or in any of the 433 open roadmap pull
  requests: `roadmaps list` and `roadmaps grep -i 'ellipsoidalfigures'` both return nothing. The
  comparison is carried as filed in the last Check of 1.10. Its mathematics holds without that
  roadmap: a spheroid with semi-axes R, R, R√(1 − e²) has a meridian ellipse of eccentricity e.
  But the citation points at nothing.
- **"Weakly periodic" (Periodic set).** The filed text calls A + h = A for some h ≠ 0 "weakly
  periodic". GT24 calls that one-periodic and reserves "weakly periodic" for finite disjoint unions
  of one-periodic sets. The accepted design keeps the filed condition as 2.2(b), under GT24's name,
  and gives GT24's notion as 2.2(c). Both filed Checks remain true under either reading:
  - ℕ ⊆ ℤ is neither one-periodic nor weakly periodic;
  - ℤ × {0} is one-periodic, hence weakly periodic, and not periodic.
- **Generically rigid graph, filed Check 2.** "The count formula only applies for |V| ≥ d + 1" is
  slightly too strong. The formula d·n − (d+1 choose 2) also gives the rank (d choose 2) of K_d at
  n = d: for d = 3, n = 3, both are 3. It first fails at n = d − 1, where it is one less than the
  true rank. 6.5 states the n ≥ d form and keeps the filed n ≥ d + 1 sentence of the definition.
- **McM26.** I could not open the text of McM26, the source the filed "Hypocycloid" entry comes
  from. Its venue is confirmed by the publisher; the statement in 1.9 is classical and was
  recomputed here (table above).


Pull request: #7843 (roadmap/discrete-and-euclidean-geometry-dictionary at 0128fa8)
