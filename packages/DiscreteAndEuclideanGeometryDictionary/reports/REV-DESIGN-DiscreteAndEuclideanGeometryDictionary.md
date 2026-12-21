<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41714#issuecomment-7922157673 -->
Review (codex) of d1a237f

Verdict: needs_changes

**Source independence:** 20 selected passage comparisons across 12 sources; no copied prose passage identified. HKRS24 has the largest source-key share, 11 of 109 occurrences counting reference entries and consumer tables. Its contents (lines 15–24) run from local-global results through residue classes, quadratic and quartic obstructions and computations; the seven geometry/diffraction/rigidity/energy layers do not track that arrangement. McM26 wording was not compared.

**Research link:** the dictionary supplies the notions used in Garamvölgyi–Jordán–Király–Villányi's rigidity applications (2025, §2.1), Haag–Kertzer–Rickards–Stange's Apollonian local-global counterexamples (2024, §1.1), and Bétermin–Faulhuber–Steinerberger's lattice-energy variational principle (2026, Appendix A.4). This rests on the opened source sections and the README's consumer table.

**Scope:** mainstream mathematics — rigidity and lattice-energy theory: Forum of Mathematics, Pi 13 (2025), 14 (2026); Descartes geometry: American Mathematical Monthly 109 (2002), verified through publisher records; hypocycloid application: Inventiones mathematicae 244 (2026), author's bibliography. Native Euclidean, matrix, matroid and measure carriers give direct library contact.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P1) The van Hove definition admits windows for which the normalisation is undefined.

   The general autocorrelation construction cannot use all windows admitted by §4.2. In `packages/DiscreteAndEuclideanGeometryDictionary/design/README.md`, lines 745–748, compactness is the only condition before the boundary-volume ratio: take every A_k empty. Both volumes are zero. With ordinary division the ratio is undefined; with Lean's total real division it is zero, so the proposed condition holds for this constant sequence. The displayed autocorrelation then also normalises by zero. Moreover, the open balls in the claimed example at lines 767–768 are not compact, contrary to this definition: in dimension one B_R(0) = (−R,R) omits its two limit endpoints.

   Require 0 < vol(A_k) < ∞ for every window and use closed balls of positive radii tending to infinity in the compact-window example. Explicitly justify their agreement with the open-ball limit by the nonnegative pair-sum sandwich at radii R−δ and R+δ. For A_k = [−k,k], the boundary neighbourhood has length 4r for k > r, and the ratio is 2r/k → 0; the empty sequence is excluded. Make the same changes to the corresponding target in `design/plan.json`.

2. **F02** (P2) Translation boundedness does not bound the truncated autocorrelations uniformly over all positive radii.

   The estimate used to establish temperate growth is false as written. The translation-bounded-sets bullet of §4.3, README lines 802–804, claims a bound uniform in R and z. Put Λ = ℤ, z = 0 and 0 < R < 1. Only the point 0 occurs in B_R, hence γ_R = δ₀/(2R) and γ_R(B₁(0)) = 1/(2R). For R = 1/2, 1/4, 1/8 the values are 1, 2, 4 and they diverge as R decreases to zero.

   State the bound uniformly for R ≥ 1 and all z. This suffices for passage to the large-radius limit and temperate growth. On the same example, for R ≥ 1 the number of points divided by 2R is at most 3/2, so the repaired estimate excludes exactly the obstruction. Update the matching API statement in `design/plan.json`.

3. **F03** (P2) The union-of-cosets Check needs at least one coset to imply stealthiness.

   The Check in §4.5, README lines 865–868, says a union of m distinct lattice cosets is stealthy, without assuming m > 0. For m = 0 the union is empty, the amplitude sum is zero at every frequency, μ = 0, and μ({0}) = (0/covol(L))² = 0. This contradicts the strict inequality in the definition at lines 846–848 and the finite-set Check at lines 869–870.

   Add m ≥ 1 to this Check and its plan counterpart. Its formula then gives μ({0}) > 0 because the lattice covolume is positive. Retain the empty set as a negative control. The corresponding assertion in the filed text, “Stealthy hyperuniform point set”, board issue 41460, has the same missing hypothesis; record this mathematical correction as `corrected: R03` in the repair's filed-text row.

4. **F04** (P2) The comparison with Reuleaux vertices requires positive width.

   The agreement claim in §1.4, README lines 187–188, identifies `regularReuleauxVertex n w` with a regular polygon of radius w/(2 cos(π/(2n))). The definition at lines 163–166 requires positive radius, whereas BodiesOfConstantWidth accepts arbitrary real w: `TauCetiRoadmap/BodiesOfConstantWidth/README.md`, Conventions, lines 62–66, at pull request 3360. At n = 4 and w = 0 all four vertices are 0 and the radius is 0, so no regular 4-gon as defined here results. Negative w likewise does not give the asserted positive radius with phase zero.

   Restrict the agreement to n ≥ 2 and w > 0. Then cos(π/(2n)) > 0 and the proposed radius is positive. Apply this to the agreement statement in `design/plan.json` too. This also corrects the unrestricted agreement in the filed “Regular polygon”, board issue 41460; use `corrected: R04` in the repair's filed-text row.

5. **F05** (P2) The row-matroid construction duplicates the existing finite-vector-family construction.

   Two roadmaps currently plan the same existence and rank theorem. Section 6.3, README lines 1190–1215, constructs the row matroid of a real matrix and proves its rank formula. At the open head of pull request 6060, `TauCetiRoadmap/GradedPosetsAndGeometricLattices/README.md`, §2.4, lines 419–427, already states existence, uniqueness and rank for a finite family v in a vector space over any division ring. Substitute K = ℝ, V = the space of column-indexed real vectors and v i = M i: the independent sets and rank in the two plans are identical. In particular the rows (1,0),(0,1),(1,1) give the same rank-two matroid, with exactly the same seven independent subsets, under both constructions.

   Keep the supporting section here as required, but make its matrix interpretation and rank comparison a specialisation of the single general construction, rather than a second construction by independence or rank axioms. Resolve the ownership and supply order explicitly: cite the general owner if it can precede this design, or move the general construction to the earlier owner and make the other roadmap cite it. Merely saying that it belongs elsewhere, while both plans still build it, does not remove the duplication. This does not ask to remove the dictionary entry or its Checks.

**Summary.** The design needs changes: its van Hove windows admit zero denominators, and three claims fail at small radii or empty or zero-width inputs. The principal sampled definitions agree with the cited texts, and both dependency checks pass. The row-matroid construction also duplicates an existing open roadmap target. There are five findings, one small correction and one format note; the verification limits below are not claims of acceptance.

## C01 — The base-angle API is already supplied by the cited Mathlib theorem.

In §1.1, README lines 90–93, “API, proved here” includes the base-angle equality and `design/plan.json` plans `TauCeti.DiscreteEuclidean.IsIsoscelesAt.angle_eq`. At the pin, `Mathlib/Geometry/Euclidean/Triangle.lean`, lines 280–283, `EuclideanGeometry.angle_eq_angle_of_dist_eq` has exactly the distance-equality hypothesis and this conclusion, without requiring a nondegenerate triangle. Mark this as an application of the cited theorem, not additional mathematical work. A predicate-facing convenience wrapper should not be a headline in the eventual acceptance file.

## N01 — The scope paragraph contains planning bookkeeping.

README lines 1418–1421 describe a “gap entry” and where the notions are “planned”. Keep the ownership explanation, but remove the reference to the plan's record format from the mathematical prose.

## Verified sound

The design has 37 numbered sections and seven layers. This is a design review: no `Suggested.lean` is present or required by the listed deliverables. Elaboration: **not available (this lane does not elaborate; say so in the report)**. Consequently there was no Lean build, expanded-binder probe, or one-tactic probe. The four README headlines are generic rigidity independence and the dimension-one comparison; the Apollonian action and orbit; exterior hypocycloid injectivity and the Jordan region; and period independence and the Gaussian mixture of ionic energy. These are the package's future acceptance targets, not a licence to fill its Lean file with the elementary Checks.

The seeded sample was read against the following locators. A source that merely uses a notion does not prove all the added API bullets; the table distinguishes that situation.

| Target | Source opened | Outcome |
|---|---|---|
| 1.4 | GL26 §1, printed p. 2, lines 80–83 | Regular polygons and rotated pinwheels occur here; the coordinate parametrisation and side-length identity are elementary additions. R04 concerns the separate supplier comparison. |
| 1.5 | Hag26 §2, printed p. 3, lines 85–95 | Open rectangles with a longest side in the selected direction; the orthonormal-coordinate definition agrees. |
| 1.6 | KM26 Definition 1.3, printed p. 2, lines 71–76 | Uses convex quadrilaterals; does not itself construct the polygon boundary. That construction is a supporting target using convexity and simple polygons. |
| 1.7 | KM26 Definition 1.3, printed p. 2, lines 71–73 | Incircle and circumcircle conditions agree. General polygons and uniqueness are additions. |
| 1.10 | DLMF 19.30.4–19.30.6, lines 159–237 | k² = 1−b²/a² and the eccentricity terminology agree; the foci characterisation is additional elementary geometry. |
| 2.1 | GT24 §1.1, printed pp. 1–2, lines 33–44 and 63–73 | Unique representation and measurable Euclidean tiling agree; the arbitrary locally compact group formulation generalises the source. |
| 3.2 | Gar25 Definition 2.1, printed p. 5, lines 183–206 | Face-to-face tiling is not required in the definition; the equivalence and lattice tiling are separate theorems, as the README says. |
| 3.4 | Gar25 Definitions 2.2–2.3, printed pp. 5–6, lines 202–225 | The centred lattice and facet-neighbour vectors agree for parallelohedra. The barycentre extension to other polytopes is an addition. |
| 4.2 | AKKV25 Definition 2.8(2), printed p. 7, lines 317–325 | Both points are truncated and the volume normalisation agrees. The compact-window extension needs R01. |
| 4.5 | AKKV25 paragraph after Definition 2.8, printed p. 7, lines 332–333 | Isolated origin in the diffraction support agrees, including the requirement that the origin belong to that support. |
| 5.1 | LMW02 §1, printed p. 2, lines 49–62 | Signs and the disjoint-interior orientation agree; the source also discusses the simultaneous reversed orientation, which this definition deliberately excludes. |
| 5.2 | HKRS24 §1.1, printed p. 3, lines 1848–1858; LMW02 Theorem 1.1, p. 1 | Quadratic equation and positive sum agree; LMW02 supplies the circle theorem rather than the positive-sum definition. |
| 5.5 | GLMWY03 Definition 3.1, printed pp. 12–13, starting line 1481 | The integer generating matrices give exactly the stated swaps. The in-place ordering avoids a false orbit assertion about arbitrary permutations. |
| 6.3 | GJKV25 §2.1, printed p. 4, lines 129–145 | Uses the row matroid. Its matrix is the full Jacobian; multiplying all rows by 1/2 leaves independence unchanged. |
| 7.2 | BFS26 Appendix A.4, printed pp. 47–48, lines 3054–3070 | Source includes the diagonal. README explicitly subtracts it, obtaining the filed energy and the correction p(0) when finite. |

Additional source comparisons covered GT24 periodicity, AKKV25 diffraction and physical-space hyperuniformity, GJKV25 measurement maps and generic rigidity, and HKRS24 integral/root quadruples. McM26 remains the manifest's settled uncertified source; no new request was made.

The following computed rows cover the sample, all four headlines and every finding. Numerical Gaussian sums below use |k| ≤ 12 at t = 1; the omitted terms are below the displayed precision.

| Statement | Instances tried | Computed values on the two sides | Result | Change |
|---|---|---|---|---|
| 1.1 base angles | (0,0),(2,0),(1,3) | Both base-angle cosines = 1/√10; both legs² = 10 | agrees with pinned theorem | C01 |
| 1.4 regular polygon | n=2,3,4,6; r=1 | Consecutive lengths 2,√3,√2,1 = 2sin(π/n) | passes | none |
| 1.4 Reuleaux agreement | n=4,w=0 | ρ=0; all vertices=0; required r>0 is false | fails | R04 |
| 1.5 rectangle | a=2,b=1; distorted diamond | area=2, aspect=2, radius²=5/4; transformed adjacent edges have dot product −3 rather than 0 | passes | none |
| 1.6 convex polygon | unit square; three collinear points | square: 4 extreme points, 4 sides; collinear hull: interior empty, dimension 1 rather than 2 | passes | none |
| 1.7 tangential polygon | 3–4–5 triangle; 1×2 rectangle | r=(3+4−5)/2=1; opposite-side sums 2≠4 | passes | none |
| 1.9 hypocycloid headline | n=3,z=1,−1; n=4,z=i | Φ₃(1)=3/2, Φ₃(−1)=−1/2; (3/4)Φ₄(i)=i; cusp derivative 1−1=0 | agrees; injectivity follows from equality in the mean-of-unit-disc-terms bound | none |
| 1.10 ellipse | a=2,b=√3; a=b=1 | c=1,e=1/2; at (2,0), focal sum 1+3=4=2a; circle e=0 | passes | none |
| 2.1 tiling | 2ℤ,{0,1}; {0,1,3} | even/odd residues each occur once; candidate translates covering 2 intersect original at 0,1,3 respectively | passes | none |
| 3.2 parallelohedron | unit square; L-tromino | square area=1=covol(ℤ²); tromino area=3 and index=3, but midpoint of (2,1),(1,2) is outside it | passes | none |
| 3.4 facet lattice | [−1,1]² | barycentres ±e₁,±e₂; vectors ±2e₁,±2e₂; covolume=4=area | passes | none |
| 4.2 autocorrelation | Λ=ℤ, fixed difference k; finite Λ | coefficient max(2⌈R⌉−1−|k|,0)/(2R) → 1; finite coefficient →0 | passes | none |
| 4.2 windows | A_k=∅; A_k=[−k,k] | first ratio 0/0; second ratio 4r/(2k)=2r/k→0; open ball compactness false | fails | R01 |
| 4.3 bound | Λ=ℤ,z=0; R=1/2,1/4,1/8 | γ_R(B₁)=1,2,4, respectively; no finite uniform bound as R↓0 | fails | R02 |
| 4.5 stealthiness | 2ℤ; ∅ | μ=(1/4)δ_{ℤ/2}, μ({0})=1/4; empty set μ({0})=0, support=∅ | fails only for asserted empty union | R03 |
| 4.5 coset formula | 2ℤ∪(1+2ℤ)=ℤ | amplitude 1+exp(−2πik) at k∈ℤ/2 is 2 on integers, 0 otherwise; multiplying its square by 1/4 gives δ_ℤ | passes | none |
| 5.1 bends and tangency | unit disc; exterior; parallel lines; radii 1,2 at centres 0,3 | bends 1,−1,0; 3=1+2; inversion sends 2→1/2, 1+i→(1−i)/2 | passes | none |
| 5.2 Descartes equation | (−1,2,2,3); (0,0,1,1); (1,1,1,1) | 36=36; 4=4; 16≠8; negating first example changes sum 6→−6 | passes | none |
| 5.5 action/orbit headline | S₁ on (−1,2,2,3), then S₁ again | (15,2,2,3), then original; Q=484−484=0; gcd=1 both times | passes; reachable words give exactly group words since generators are involutions | none |
| 5.7 residue Check | orbit modulo 24 of (−1,2,2,3) | 40 quadruples; entries {2,3,6,11,14,15,18,23} | passes | none |
| 6.3 row matroid (R05 ownership) | rows (1,0),(0,1),(1,1); zero row; empty family | pair determinants 1,1,−1; total rank 2<3; zero-row rank 0; empty rank 0 | passes | none |
| 6.4 generic-rigidity headline | K₂ in d=1; C₄ in d=1; K₄ in d=2 | K₂ row [a−b,b−a] rank 1 when a≠b, 0 when a=b; C₄ rank3; K₄ rank5 | agrees with nonzero-minor argument and cycle matroid | none |
| 7.1 admissibility | alternating charges, N=2 and 4; N=1 | (sum,squares)=(0,2),(0,4); N=1 neutrality forces squares=0≠1 | passes | none |
| 7.2 energy headline | alternating ℤ at t=1, N=2,4; rock salt ℤ² | C≈−0.699374199131 for both periods; θ₄≈0.300625800869; 2D C≈−0.909624127852=θ₄²−1 | passes; finite cell replication proves period invariance, absolute convergence permits mixture interchange | none |

Supplier citations were resolved at main, using the supplied roadmap tools; the following table covers every cross-roadmap `Needs` edge.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.6 | MathematicalBilliards §7.1 | yes | yes | README lines 554–563, simple polygon and filled region, with no holes |
| 1.9 | ConformalMapping §5.3 | yes | yes | Completed/ConformalMapping/README.md lines 788–804, full Jordan separation |
| 1.10 | EllipticIntegrals §8.1 | yes | yes | README lines 926–938, ellipse and modulus; positive axes fit hypotheses |
| 3.2 | LatticePackingsAndPerfectForms §3.1 | yes | yes | README lines 715–725, positive-definite Voronoi cell and tiling |
| 3.3 | LatticePackingsAndPerfectForms §3.1 | yes | yes | same cell; BᵀB converts coordinates |
| 4.1 | SpatialPointProcessFoundations §1.1 | yes | yes | README lines 76–90, locally finite point measures and counts |
| 4.2 | SpatialPointProcessFoundations §1.2 | yes | yes | README lines 105–122, vague topology |
| 4.3 | ThetaSeries §1.1 | yes | yes | README lines 262–276, Poisson summation; v=0 removes the phase |
| 6.3 | MatroidOptimization §3.1 | yes | yes | README lines 334–350, cardinal bound, monotonicity, submodularity |
| 6.4 | TuttePolynomialAndArrangements §4.1 | yes | yes | README lines 392–408, cycle matroid and rank-plus-components |
| 6.5 | TuttePolynomialAndArrangements §4.1 | yes | yes | same rank formula; nonempty vertex set is explicit |
| 7.2 | SpecialFunctionsTheta §1.1 | yes | yes | README lines 150–158, bilateral θ₄ series, q=exp(iπτ) |

The displayed line numbers in this table include the roadmap tool's one-line provenance header; the section heading and quoted mathematical content identify each place independently of that offset.

Pinned declarations actually opened include `EuclideanGeometry.angle_eq_angle_of_dist_eq` (`Mathlib/Geometry/Euclidean/Triangle.lean:281`), `EuclideanGeometry.Sphere.IsTangent` (`Mathlib/Geometry/Euclidean/Sphere/Tangent.lean:151`), `IndepMatroid.ofFinite` (`Mathlib/Combinatorics/Matroid/IndepAxioms.lean:389`), and `TauCeti.exists_matroid_eRk_eq_iff` (`TauCeti/Combinatorics/Matroid/RankFunction.lean:28`). The finite matroid constructor requires augmentation and ground-set containment; it is not already a row-matroid construction. Sphere tangency is tangency to an affine subspace, as §1.7 needs, rather than a sphere-to-sphere predicate.

Overlap check: read CombinatorialConvexPolytopes, PlanarLinkagesAndPolygonSpaces, DelaunayTriangulations, BodiesOfConstantWidth, SwitchingGamesForestCountsAndBracedGrids, RandomTessellations, MathematicalBilliards, SquaredRectanglesAndElectricalNetworks; convex polytopes/faces belong to the pinned convex-polyhedron library and CombinatorialConvexPolytopes, the supporting boundary construction is placed here by the brief; planar flexes belong to SwitchingGamesForestCountsAndBracedGrids, the arbitrary-dimensional measurement matrix here; Reuleaux vertices belong to BodiesOfConstantWidth, the general regular polygon here; polygonal tables belong to MathematicalBilliards; tessellation probability and Smith networks remain with their respective owners. No Delaunay triangulation or linkage-space target is replanned here. The additional linear-matroid overlap is R05; the supporting-section placement can remain while the general construction has one owner.

Dependency-check output:

```text
candidate: DiscreteAndEuclideanGeometryDictionary is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
depcheck: 66 roadmaps, 234 edges, 0 problem(s)
```

Section-check output:

```text
sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No upward edge or cycle was reported. The design's two planned supporting sections are present, rather than left as missing supplier contracts. No algorithm, copied source table, machine path, or executable Lean override was found in the reviewed design text.

Downstream use: generic rigidity independence, 5 clauses: finite graph and placement → §6.1; rigidity matrix → §6.2; row independence → §6.3; rational-polynomial genericity and maximal rank → §6.4; dimension-one identification → TuttePolynomialAndArrangements §4.1 and §6.4.

Downstream use: Apollonian bend orbit, 4 clauses: oriented circles → §5.1; configurations and geometric swaps → §5.3; reachable configurations → §5.4; integer reflections, preserved form and orbit → §5.5.

Downstream use: periodic ionic energy and Gaussian mixture, 5 clauses: lattice and admissible charge → §7.1; omitted diagonal and absolute summability → §7.2; common-multiple period comparison → §7.1 and §7.2; shifted Bernstein measure → cited Tau Ceti representation theorem; interchange under joint absolute convergence → §7.2. A period-independent value is specified without claiming the minimisation theorem.

Filed text: 32 definition entries compared across 5 filed layers; departures: none established beyond the mathematical corrections R03 and R04 to statements carried from the filed text. The filed “weakly periodic” condition remains in §2.2(b) under the name “one-periodic”; §2.2(c) adds the distinct literature convention. The filed hypotheses, rather than a new classification theorem, remain the mathematical targets. This comparison does not certify every incidental supplier-name correspondence; see Not verifiable.

## Beyond the filed text

The design adds supporting sections for convex boundaries, polytope barycentres, hyperuniformity, Descartes configurations and row matroids; extends tiling and affine covariance; supplies hypocycloid injectivity and Jordan-region arguments; and adds explicit generic-rigidity and energy APIs. The four headline groups organise these elementary consequences. The definition of van Hove windows and the uniform truncated-measure estimate are additions needing R01–R02.

Source independence: 20 selected passage comparisons across 12 sources; no copied prose passage identified. HKRS24 has the largest source-key share, 11 of 109 occurrences counting reference entries and consumer tables. Its contents (lines 15–24) run from local-global results through residue classes, quadratic and quartic obstructions and computations; the seven geometry/diffraction/rigidity/energy layers do not track that arrangement. McM26 wording was not compared.

Research link: the dictionary supplies the notions used in Garamvölgyi–Jordán–Király–Villányi's rigidity applications (2025, §2.1), Haag–Kertzer–Rickards–Stange's Apollonian local-global counterexamples (2024, §1.1), and Bétermin–Faulhuber–Steinerberger's lattice-energy variational principle (2026, Appendix A.4). This rests on the opened source sections and the README's consumer table.

Scope: mainstream mathematics — rigidity and lattice-energy theory: Forum of Mathematics, Pi 13 (2025), 14 (2026); Descartes geometry: American Mathematical Monthly 109 (2002), verified through publisher records; hypocycloid application: Inventiones mathematicae 244 (2026), author's bibliography. Native Euclidean, matrix, matroid and measure carriers give direct library contact.

Publication evidence: [GJKV25 publisher record](https://www.cambridge.org/core/journals/forum-of-mathematics-pi/volume/A7437561531A68DB41E0D4DF3EE3A83E), [BFS26 publisher record](https://www.cambridge.org/core/journals/forum-of-mathematics-pi/article/variational-principle-for-gaussian-lattice-sums/32BFCFF6F2378F378ECCB25388A7C060), [LMW02 publisher record](https://www.tandfonline.com/doi/abs/10.1080/00029890.2002.11920896), [McM26 author's bibliography](https://people.math.harvard.edu/~ctm/papers/%68ome/text/tex/bib/my/mypapers.pdf).

## Not verifiable

- McM26 remains uncertified in the manifest. Its text and the claimed hypocycloid locator were not read; publication metadata does not certify the locator. It was not requested again.
- The AKKV25 extraction is OCR; the display for the spectral condition is damaged. Its prose, truncation formula and isolated-support condition were readable, but the exact printed spectral fraction was not independently recovered from an image in this review.
- No Lean elaboration is available in this lane. Neither future headline statability nor warning cleanliness is certified by this report.
- The exhaustive pin-level opening of every identifier in the supplier catalogue, all non-sampled source locators, the numerical curvature multiplicities of §5.6, the two parabolic matrices' identification with the particular gasket in §5.4, and every ancillary citation in the filed text were not independently certified. The tables above identify the positive evidence, rather than claiming an exhaustive acceptance.
- No pull-request author identity was supplied for a personal-mathematics comparison. The sources checked are named mathematical publications; no author-identity conclusion is drawn.

## Source issues

- **Error** in AKKV25 at Definition 2.8(1), printed p. 7: the source says normalised count variance tending to zero characterises hyperuniformity; it should use the number-variance scaling appropriate to hyperuniformity; affects a stated result. Uniform density alone forces its printed normalised expression to vanish, as README §4.4 observes.

## For the human reviewers

- McM26 is settled as uncertified; its wording and hypocycloid locator were not inspected. The largest-share source HKRS24 was available and its contents were compared.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "d1a237f5394ed7405012fbe38f63488de85c9cda", "job": "REV-DESIGN-DiscreteAndEuclideanGeometryDictionary", "model": "gpt-6-astra", "supplier_gaps": "add", "worker": "chris-31"} -->
