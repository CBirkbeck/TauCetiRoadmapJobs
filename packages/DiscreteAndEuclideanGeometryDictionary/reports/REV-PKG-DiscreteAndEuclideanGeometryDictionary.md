<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42017#issuecomment-7929774800 -->
Review (codex) of 93f65cd

Verdict: needs_changes

**Source independence:** 20 passages compared with 16 sources; no copied prose identified beyond standard mathematical expressions. HKRS24 has the largest share, 10 of 81 source-key citation occurrences outside the bibliography (including downstream citations). Its contents, §§1–6 and Appendix A, concern local–global obstructions, quadratic forms and computations; they do not supply the seven-layer organization here. The dictionary's ordering follows its objects and Needs edges, not that contents list. McM26's unavailable text was not compared.

**Research link:** The definitions support the Apollonian thin-orbit work of Haag–Kertzer–Rickards–Stange (2024), the generic rigidity used by Garamvölgyi–Jordán–Király–Villányi (2025), and Bétermin–Faulhuber–Steinerberger's Gaussian lattice-energy theory (2026). This is supported by HKRS24 §1, GJKV25 §2.1 and BFS26 Appendix A.4, rather than inferred from the titles.

**Scope:** mainstream mathematics — discrete geometry and analysis. Headline context: LMW02, American Mathematical Monthly 109 (2002); GJKV25, Forum of Mathematics, Pi 13 (2025); BFS26, same journal 14 (2026); McM26, Inventiones mathematicae 244 (2026). Venues checked on publisher records; the McM26 mathematical text remains uncertified.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) Retaining the diagonal does not make the exponentially weighted mixture diverge.

   The last Check of 7.2 gives the wrong convergence conclusion for the measure it has just introduced. In `packages/DiscreteAndEuclideanGeometryDictionary/README.md`, lines 1458–1460, the sentence switches to mixing against exp(−t) dt, gives π/sinh π − 1, and continues that retaining k = 0 makes the integral diverge. For this measure the omitted term is ∫₀∞ exp(−t) dt = 1. Consequently the integral with the diagonal is π/sinh π ≈ 0.272029055, not infinity. Absolute convergence also follows directly from Σ_{k∈ℤ} 1/(k² + 1) < ∞. This agrees with the section's own *Diagonal* bullet: the new interaction is p(r) = 1/(r + 1), with p(0) = 1.

   Replace the final clause by: “For this exponentially weighted mixture, retaining k = 0 adds 1 and gives π/sinh π. For the preceding Lebesgue mixture representing 1/r, retaining k = 0 instead adds ∫₀∞ 1 dt and makes the integral diverge.” This preserves both examples and tests the intended distinction between finite and infinite representing measures. Neither Lean headline needs to change.

**Summary.** Changes are needed to one false sentence in the last ionic-energy Check: the weighted mixture has a finite diagonal contribution, whereas the unweighted mixture has an infinite one. The eleven headline signatures elaborate, and both dependency checks pass. There is one P2 finding, with no small corrections or format notes; the finding needs only a local prose repair.

## Verified sound

Read the seven layers, their definitions, API bullets, Checks, conventions, scope and supplier contracts, alongside the Lean definitions. The checks below distinguish computations from general proofs: a successful test instance is not a proof of its universal statement. No computational algorithm, sorry-defined datum, `set_option`, upward supplier, cycle, or second copy of a roadmap on main was found in the package. `metadata.toml` correctly has `core = true`. The only addition record is the local convex-polygon section 1.6; there is no external supplier patch.

### Headline statements, elaboration and padding

All eleven headline statements in the Summary have their intended signatures:

| README headline | Lean theorem(s) | comparison |
|---|---|---|
| 1.9 closed-exterior injectivity, Jordan curve, filled region | `hypocycloidMap_injOn`, `hypocycloid_isJordanCurve`, `hypocycloidRegion_eq_filledHull` | n ≥ 3, complex plane, the same explicit rational map |
| 5.3 Descartes' circle theorem | `isDescartesQuadruple_bendQuadruple` | pairwise tangency, disjoint interiors and no triple contact; both quadratic identity and positive bend sum |
| 5.5 preservation and swap orbit | `descartesForm_mulVec_of_mem_apollonianGroup`, `isDescartesQuadruple_mulVec_of_mem_apollonianGroup`, `bendQuadruple_reachable_eq_orbit` | column action, integral generators, ordered swaps, initial configuration hypothesis |
| 6.4 generic independence and dimension one | `linearIndepOn_rigidityMatrix_iff`, `linearIndepOn_rigidityMatrix_one_iff` | finite vertices; algebraic independence over ℚ; injectivity for the one-dimensional statement |
| 7.2 period and Laplace mixture | `ionicEnergy_mul_period`, `ionicEnergy_eq_integral` | positive periods, periodic charge, discrete full lattice, absolute summability; exponential integrability in the representing-measure predicate |

Ran `lake env lean` on the unchanged acceptance file from the pinned content checkout: exit 0, eleven `sorry` warnings and no other warnings or errors. All imported Tau Ceti object files were available. A separate copy with `#check @name` for all 32 declarations also elaborated. The explicit finite-vertex, lattice, period, genericity and convergence hypotheses survive elaboration; the definitions intentionally require fewer assumptions than the theorems. No section binder was lost.

On a copy, attempted `simp`, `rfl` and `infer_instance` for every one of the eleven admitted theorems. None closed. The library near-matches inspected were generic injectivity/set operations, matrix subblocks and topological interior, not these geometric conclusions. In particular `OrientedCircle.interior` is not the topological operation `interior`. No theorem is a numerical Check, a degenerate case, or just the unfolding of its conclusion. No padding correction is requested.

### Adversarial computations

| statement | instances tried | computed values on both sides | result | change |
|---|---|---|---|---|
| 1.1 isosceles/apex and reflection | (0,0),(2,0),(1,3); 3–4–5 triangle | squared legs 10 = 10; base squared 4; reflection x ↦ 2−x exchanges 0 and 2 and fixes 1; 9,16,25 are distinct | passes | none |
| 1.2 obtuse criterion and trichotomy | (0,0),(1,0),(−1,1); sides 2,3,4; sides 3,4,5 | dot product −1 gives 3π/4; 5 > 1+2; 16 > 4+9; 25 = 9+16 | passes strict/right distinction | none |
| 1.3 apex-angle comparison | right isosceles; legs √10, base 2 | 2 = 2·1²(1−cos(π/2)); 4 = 20(1−4/5); π/2 > π/3, arccos(4/5) < π/3 | passes | none |
| 1.4 regular polygon | n=2,3,4,6; r=1 | side lengths 2, √3, √2, 1 from 2sin(π/n); n=4 mean vertex 0; w=0 gives radius 0 and is excluded | passes | none |
| 1.5 rectangle | sides 2,1; stretched diamond | area 2, aspect 2, squared vertex radius 5/4; adjacent stretched-diamond edges (−2,1),(−2,−1) have dot product 3 ≠ 0 | passes | none |
| 1.6 convex polygon | square; collinear hull | square: 4 extreme points, 4 facets, boundary the four segments; collinear hull: planar interior empty | passes | none |
| 1.7 incircle | 3–4–5; diamond (±2,0),(0,±1); 1×2 rectangle | inradius 1; all four line distances 2/√5; opposite-side sums 2 ≠ 4 | passes | none |
| 1.8 bicentric | square, nonsquare rectangle, specified kite | square r=s/2, R=s/√2; rectangle fails Pitot; kite squared vertex norms 1,1,1,1 and opposite-side sums 1+√3 = √3+1 | passes | none |
| 1.9 map, injectivity, Jordan and region headlines | n=3, z=1 and −1; n=4, z=1 and i; excluded n=2 | Φ₃(1)=3/2, Φ₃(−1)=−1/2; (3/4)Φ₄(1)=1, (3/4)Φ₄(i)=i; derivative at fourth roots 0; n=2 sends i and −i both to 0 | hypotheses distinguish the collapsed n=2 curve; exterior lower bound 1/2 at n=3 leaves 0 inside | none |
| 1.10 ellipse | a=2,b=√3; a=b=1 | e²=1−3/4=1/4, c²=4−3=1, focal sum at (2,0) is 1+3=4; circle e=c=0 | passes | none |
| 2.1 translational tiling | 2ℤ+{0,1}; {0,1,3}; unit intervals | each parity gives one representation; candidate translates covering 2 overlap the initial tile at 0,1,3 respectively; closed intervals give multiplicity 2 at integers, half-open intervals 1 | passes | none |
| 2.2 periodicity | ℤ×{0} in ℤ²; ℕ in ℤ; finite group | stabilizer ℤ×{0}, infinite index; ℕ has stabilizer {0}; finite group's trivial subgroup has index equal to group order | passes distinction of notions | none |
| 2.3 aperiodic tile | {0,1}; shifted square rows | period subgroup 2ℤ gives a periodic tiling; step-shifted rows have horizontal period (2,0) but no nonzero vertical period | nonperiodic tiling does not imply aperiodic tile | none |
| 3.1–3.4 facet vectors and Voronoi normalization | square [−1,1]²; regular hexagon | square barycentre 0, facet means ±eᵢ, vectors ±2eᵢ and lattice 2ℤ²; hexagonal basis Gram entries 3,3/2,3 and covolume 3√3/2 | passes | none |
| 3.5 free direction | cube coordinate vector; hexagon plus [0,s] | box side 1+s; hexagon area 3√3/2+s√3 = determinant √3(3/2+s) of stated lattice basis | passes; s>0 and v≠0 are present | none |
| 4.1 density | ℤ at R=1,3/2; ℕ; geometric blocks | open counts 1,3 and closed counts 3,3; limiting ratios 1 and 1/2; block subsequences 1/3 and 1/6 | passes | none |
| 4.2 autocorrelation | ℤ, fixed difference k; finite set; intervals | pair count max(2⌈R⌉−1−abs(k),0)/(2R) → 1; finite pair sum divided by 2R → 0; boundary ratio 4r/(2k)=2r/k → 0 | passes | none |
| 4.3 diffraction and scaling | ℤ; 2ℤ; finite set; R=1/4 | μℤ=δℤ; γ₂ℤ=(1/2)δ₂ℤ, μ₂ℤ=(1/4)δ(ℤ/2); finite set μ=0; γ_R(B₁)=2 at R=1/4 | passes squared covolume and lower-radius restriction | none |
| 4.4 hyperuniformity | lattice and finite set; uniformly dense set | spectral punctured-ball mass 0 for sufficiently small ε in both examples, hence ratio 0; uniform count error ≤η gives mean squared normalized error ≤η² | passes spectral definition and the criticism of the printed physical condition | none |
| 4.5 stealthiness | ℤ=2ℤ∪(1+2ℤ); empty union | k=j/2 amplitude 1+(−1)^j, squared weight after factor 1/4 is 1 for even j and 0 for odd j; atom at 0 is 1; empty union atom 0 | passes, including nonempty-coset hypothesis | none |
| 5.1 oriented circles | disc/exterior of radius 1; parallel lines; inversion | bends 1,−1,0; parallel line intersection on sphere {∞}; inverse of 1+i is (1−i)/2 | passes | none |
| 5.2 Descartes quadruple | (−1,2,2,3), (0,0,1,1), (1,1,1,1), negative of first | sums squared vs twice square sums: 36=36, 4=4, 16≠8; negative example has sum −6 | passes | none |
| 5.3 Descartes headline and swap | bounded and strip configurations | distance from 1/2 to 2i/3 is 5/6=1/2+1/3; bend sums 6 and 2; strip replacement radius 1/4, centre 1+7i/4, centre distance to i 5/4 | passes | none |
| 5.5 form preservation and orbit headlines | first generator and fourth generator at (−1,2,2,3) | first swap gives (15,2,2,3), 484=2·242; swap again returns −1; fourth bend stays 3 although circle moves; mod 2 each generator is identity so (2,−1,2,3) cannot be in this ordered orbit | passes ordered-orbit convention | none |
| 5.6 primitive and root | (−1,2,2,3); doubled bends; strip | gcd 1 versus 2; root inequality −1+2+2=3; strip 0+0+1=1 and gcd 1 | passes | none |
| 5.7 admissible and missing curvatures | roots (−1,2,2,3) and (−3,5,8,8) | both mod-24 ordered orbits have 40 elements; residue sets {2,3,6,11,14,15,18,23} and {0,5,8,12,20,21}; absent admissible values ≤60: none and {24,36,60} | agrees with listed values and HKRS24 Proposition 2.1 | none |
| 6.1 measurement map | right triangle; scale by 2 | (1,2,1) and (4,8,4)=4(1,2,1) | passes | none |
| 6.2 rigidity matrix | K₂ at 0,1 in ℝ | R=[−1,1], Jacobian=[−2,2], kernel {(u,u)}, rank 1 | passes factor 1/2 | none |
| 6.3 row matroid | rows (1,0),(0,1),(1,1); zero row | pair determinants 1,1,−1; three-row rank 2; zero-row rank 0 | passes | none |
| 6.4 generic-independence headline | d=0; edge in d=1; triangle in d=2 | d=0 all row ranks 0, only empty row family independent; edge rank 1 at distinct endpoints and 0 when collided; triangle rank 3 at (0,0),(1,0),(0,1) | matches quantifiers, including nongeneric degeneration | none |
| 6.4 dimension-one headline | path at 0,1,2; same path at 0,0,2; triangle at 0,1,2 | path rows (−1,1,0),(0,−1,1) rank 2; collided first row zero gives rank 1; triangle has three edges but row rank 2 | injectivity excludes failure of forest converse | none |
| 6.5 generic rigidity | K₂ in dimension 3; K₃,C₄,K₄ in dimension 2 | K₂ true rank 1 while naive 3·2−6=0; planar ranks 3,4,5, with C₄<5 | passes small-vertex convention | none |
| 7.1 charges and period | alternating ℤ, N=2,4; rock salt ℤ²; N=1 | charge sums 0,0,0; square sums 2,4,4; N=1 neutrality forces square sum 0≠1 | passes | none |
| 7.2 period headline | alternating ℤ and p(r)=exp(−tr), t>0 | period-2 energy (1/2)(2C)=C; period-4 (1/4)(4C)=C, C=2Σ_{k≥1}(−1)^k exp(−tk²) | passes | none |
| 7.2 mixture headline | p(r)=1/r and ε(k)=(−1)^k | energy −π²/6 = integral of diagonal-free Gaussian energy; sum of absolute integrated terms π²/3; δ₁ mixture gives p(r)=exp(−r) on both sides | passes infinite-measure and atomic-measure tests | none |
| 7.2 final diagonal Check | ν(dt)=exp(−t)dt | omitted energy π/sinh π−1≈−0.727970945; diagonal ∫exp(−t)dt=1; total ≈0.272029055, versus claimed divergence | fails | R01 |

The mod-24 calculations enumerate the finite generator orbit. The bounded integer-orbit calculations corroborate the positive occurrences and the displayed missing lists; the source's root reduction and monotonicity supply the reason branches exceeding the bound cannot introduce a smaller new circle. They are checks of examples, not proposed algorithms for the roadmap.

### Sampled sources

All fifteen sampled targets were compared with the available text, with the limitation for one OCR display below. Page numbers here are printed page numbers. McM26 is the only manifest entry explicitly uncertified; it remains settled and was not requested again.

| sampled target | text read | outcome |
|---|---|---|
| 1.2 | JM20 §1, p. 1; Theorem 13.4, p. 27 (lines 24–30, 1302–1305) | obtuse-triangle context matches; source excludes vertices from “critical points” in its footnote |
| 1.5 | Hag26 §2, p. 3 (lines 94–95) | all open rectangles with a longest side in a direction; no aspect-ratio restriction imported |
| 1.10 | DLMF 19.30.4 and text after 19.30.5 (lines 159–167, 225–237) | k²=1−b²/a², called eccentricity; source's c is an unrelated elliptic-integral parameter |
| 2.1 | GT24 §1.1, pp. 1–2 (lines 33–41, 63–73) | exact partition versus almost-everywhere partition; README explicitly generalizes the source's bounded Euclidean tiles |
| 3.5 | Gar25 Definition 2.13, remark, p. 9; Lemma 2.14, p. 10 (lines 375–395) | free nonzero direction and independence of segment length match; criterion is not made a definition |
| 4.3 | AKKV25 Definition 2.8(2), p. 7 (lines 317–325) | autocorrelation and distributional Fourier transform match |
| 4.4 | BH24 Definitions 3.1–3.2, pp. 11–12 (lines 506–539), Theorem 1.1, p. 2; TS03 (41) | punctured/centred spectrum and o(R^d) number variance agree; invariant locally square-integrable processes are the setting of BH24's equivalence |
| 4.5 | AKKV25 paragraph after Definition 2.8 and Theorem 2.9, pp. 7–8 (lines 332–344) | isolated origin, not merely a gap with zero diffraction |
| 5.2 | HKRS24 §1.1, p. 3 (lines 1848–1854); LMW02 Theorem 1.1, pp. 1–2 | sign and quadratic identity agree; GLMWY03's sign-free terminology is explicitly distinguished |
| 5.6 | HKRS24 §1.1, p. 3; GLMWY03 Definition 3.2, p. 15 and Theorem 3.2, p. 16 (lines 1589–1590, 1608–1629) | integer and primitive conditions; sorted root inequality and uniqueness match |
| 5.7 | HKRS24 §1.2, p. 3; Proposition 2.1, p. 4; Theorem 1.6, p. 3 | positivity, primitive hypothesis and six residue sets match |
| 6.1 | GJKV25 §2.1, p. 4 (lines 129–136) | squared edge lengths and generic coordinates |
| 6.2 | GJKV25 §2.1, p. 4 (lines 137–140) | source uses full Jacobian; README correctly announces its half-Jacobian normalization |
| 6.4 | GJKV25 §2.1, p. 4 (lines 139–157) | generic matroid and spanning definition; elementary minor argument extends independence statement to d=0 |
| 7.2 | BFS26 Appendix A.4, pp. 47–48, (A.3) (lines 3054–3070) | normalization N^(−d), neutrality and square sum N^d match; README correctly subtracts the diagonal before allowing singular potentials |

### Suppliers and ownership

Read the cited sections on main and the new linear-matroid roadmap at its open head. The main READMEs of MathematicalBilliards, SpatialPointProcessFoundations and LatticePackingsAndPerfectForms also supplied the house-style comparison. The comparison-only citations to open polygon and framework roadmaps introduce no supply edge.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.6 | MathematicalBilliards §7.1 | yes, README line 553 | yes | compact polygonal region with no holes, via a simple boundary |
| 1.9 | ConformalMapping §5.3 | yes, README line 787 | yes | Jordan separation, bounded component and filled hull |
| 1.10 | EllipticIntegrals §8.1 | yes, README line 925 | yes | a cos t+i b sin t and modulus √(1−b²/a²); positive axes are covered |
| 3.2 | LatticePackingsAndPerfectForms §3.1 | yes, README line 714 | yes | positive-definite form, compact Voronoi cell, boundary-only overlaps |
| 3.3 | LatticePackingsAndPerfectForms §3.1 | yes, same | yes | coordinate cell transported by a lattice basis |
| 4.1 | SpatialPointProcessFoundations §1.1 | yes, README line 75 | yes | locally finite integer-valued measures and counts |
| 4.2 | SpatialPointProcessFoundations §1.2 | yes, README line 104 | yes | vague topology, tested by continuous compactly supported functions |
| 4.3 | ThetaSeries §1.1 | yes, README line 261 | yes | full-lattice Poisson summation, minus Fourier sign and positive phase |
| 6.3 | GradedPosetsAndGeometricLattices §2.4 | yes, pull request 6060, README §2.4 | yes | finite vector family over a division ring, independent sets and span rank |
| 6.4 | TuttePolynomialAndArrangements §4.1 | yes, README line 391 | yes | forests give independent sets |
| 6.5 | TuttePolynomialAndArrangements §4.1 | yes, same | yes | r(A)+c(A)=number of vertices |
| 7.2 | SpecialFunctionsTheta §1.1 | yes, README line 149 | yes | bilateral θ₄, with q=exp(iπτ) |

Further comparisons resolved: BodiesOfConstantWidth Conventions has the stated Reuleaux vertex family for real w, including w=0; CombinatorialConvexPolytopes Conventions and §2.4 have exposed faces, facet dimension and polygon angle sums; SwitchingGamesForestCountsAndBracedGrids Conventions and §4.0 have the stated planar infinitesimal-flex condition. The dictionary's higher-dimensional matrix and its boundary-polygon construction are additional objects, not alternative implementations of those suppliers.

Pinned declarations opened include:

| declaration | pinned file and line | relevant content |
|---|---|---|
| `Delone.DeloneSet` | `Mathlib/Analysis/AperiodicOrder/Delone/Basic.lean:66` | carries positive packing and covering radii; not an arbitrary locally finite set |
| `DiscreteTiling.Prototile`, `DiscreteTiling.PlacedTile` | `Mathlib/Combinatorics/Tiling/Tile.lean:79`, line 142 | carrier with selected symmetries, then placed copy; no partition axiom |
| `Complex.Rectangle` | `Mathlib/Basic/Complex/Basic.lean:842` | product of unordered closed coordinate intervals, allowing degeneration |
| `Matrix.finrank_span_range_row` | `Mathlib/LinearAlgebra/Matrix/Rank.lean:596` | row-span dimension equals matrix rank, finite rows and columns |
| `TauCeti.IsJordanCurve` | `TauCeti/Topology/JordanCurve/Basic.lean:110` | nonempty type of homeomorphisms to the circle |
| `TauCeti.filledHull` | `TauCeti/Topology/FilledHull.lean:110` | points with bounded complementary connected component, including the original set |
| `SchwartzMap.tsum_eq_tsum_dual_fourier` | `TauCeti/Analysis/Fourier/Poisson/Lattice.lean:341` | inverse covolume and exp(+2πi⟨v,m⟩), discrete full lattice |
| `TauCeti.RepresentsLaplaceOnIoi` | `TauCeti/Analysis/CompletelyMonotone/Laplace/Representation.lean:614` | kernel integrable at each positive parameter and transform equality; no finite-mass hypothesis |
| `TauCeti.exists_representsLaplaceOnIoi_of_isCompletelyMonotoneOnIoi` | `TauCeti/Analysis/CompletelyMonotone/Bernstein/OpenHalfLine.lean:214` | open-half-line Bernstein existence, exactly as consumed |

The main/open-roadmap object search found the cited owners, rather than another plan for the dictionary. The overlap listing has no dropped supplier ids, conflicting change to this roadmap, or duplicate addition id.

Overlap check: read CombinatorialConvexPolytopes, PlanarLinkagesAndPolygonSpaces, DelaunayTriangulations, BodiesOfConstantWidth, CotangentLaplacianOfPlanarTriangulations, DimerModelsAndLozengeTilings, RandomTessellations, MathematicalBilliards; convex faces belong to the pinned convex-polyhedron library and CombinatorialConvexPolytopes, simple polygonal tables to MathematicalBilliards, Reuleaux families to BodiesOfConstantWidth, planar flexes to SwitchingGamesForestCountsAndBracedGrids, arbitrary-dimensional rigidity matrices to this dictionary. Linkage configuration spaces, Delaunay triangulations, cotangent energies, lozenge matchings and random tessellations are distinct objects. No second owner of a headline was found.

Mechanical outputs:

```text
depcheck: 70 roadmaps, 255 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GradedPosetsAndGeometricLattices (#6060 at 2b09c67)
sections: 0 finding(s) against 75ec32675d5a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Downstream use: generic row independence, 5 clauses: finite graph → Mathlib `SimpleGraph` and explicit `[Finite V]`; Euclidean coordinates → Mathlib `EuclideanSpace`; genericity → 6.4 `IsGenericPlacement`; actual rows → 6.2 `rigidityMatrix`; independence at every generic point versus existence somewhere → `linearIndepOn_rigidityMatrix_iff`. The matroid carrier itself comes from GradedPosetsAndGeometricLattices §2.4.

Downstream use: Descartes swap orbit, 5 clauses: sphere circles and interiors → 5.1; nondegenerate tangency configuration → 5.3; swap relation and reachability → 5.4; integral linear action → 5.5; equality of bend sets → `bendQuadruple_reachable_eq_orbit`. No unconstrained predicate stands in for any clause.

Downstream use: ionic Laplace mixture, 6 clauses: discrete full lattice → Mathlib `IsZLattice` and `DiscreteTopology`; period cell and periodicity → 7.1; diagonal-free energy → 7.2 `ionicEnergy`; positive measure and exponential integrability → pinned `RepresentsLaplaceOnIoi`; absolute sum → explicit `hsum`; integral identity → `ionicEnergy_eq_integral`. The signatures themselves provide successful statement probes against the pins.

### Filed text and additions

Compared all 32 filed entries of board issue 41460, grouped into its five layers. Filed Layer 1 is carried in 1.1–1.10; Layer 2 in 2.1–4.5; Layer 3 in 5.1–5.7; Layer 4 in 6.1–6.5; Layer 5 in 7.1–7.2. Definitions, formulas and computed examples remain identifiable. The elementary extra API and supporting definitions make the informal statements precise. The filed names “weakly periodic” and the single packing orbit are resolved by retaining the predicates under precise terminology and stating the ordered-swap interpretation explicitly.

The earlier design repairs' `corrected: F04` (positive width for the regular polygon) and `corrected: F03` (nonempty union for stealthiness) are carried: 1.4 says “n ≥ 2 and w > 0”, and 4.5 says “m ≥ 1 distinct cosets”. Their negative controls give respectively zero radius and zero diffraction. The earlier linear-matroid ownership correction F05 is also retained as the supplier citation, not a second construction. These are repairs of the filed text, not new departures. R01 concerns an example added during packaging.

Filed text: 32 sections compared; departures: none.

## Beyond the filed text

Supporting sections 1.6, 3.1, 4.4, 5.3 and 6.3; elementary invariance and comparison API; the explicit signed-circle model, ordered swap relation and all eleven Lean headline signatures; d=0 independence, the injective one-dimensional forest statement, open-half-line Laplace representations, and additional degeneration/convergence Checks. These were reviewed as additions, including the new Check that gives R01.

Source independence: 20 passages compared with 16 sources; no copied prose identified beyond standard mathematical expressions. HKRS24 has the largest share, 10 of 81 source-key citation occurrences outside the bibliography (including downstream citations). Its contents, §§1–6 and Appendix A, concern local–global obstructions, quadratic forms and computations; they do not supply the seven-layer organization here. The dictionary's ordering follows its objects and Needs edges, not that contents list. McM26's unavailable text was not compared.

Research link: The definitions support the Apollonian thin-orbit work of Haag–Kertzer–Rickards–Stange (2024), the generic rigidity used by Garamvölgyi–Jordán–Király–Villányi (2025), and Bétermin–Faulhuber–Steinerberger's Gaussian lattice-energy theory (2026). This is supported by HKRS24 §1, GJKV25 §2.1 and BFS26 Appendix A.4, rather than inferred from the titles.

Scope: mainstream mathematics — discrete geometry and analysis. Headline context: LMW02, American Mathematical Monthly 109 (2002); GJKV25, Forum of Mathematics, Pi 13 (2025); BFS26, same journal 14 (2026); McM26, Inventiones mathematicae 244 (2026). Venues checked on publisher records; the McM26 mathematical text remains uncertified.

Publisher records supporting that venue check: [LMW02](https://www.tandfonline.com/doi/abs/10.1080/00029890.2002.11920896), [GJKV25](https://doi.org/10.1017/fmp.2025.4), [BFS26](https://doi.org/10.1017/fmp.2026.10040), [McM26](https://link.springer.com/article/10.1007/s00222-026-01405-9). The first was available as indexed publisher metadata; the latter's public record confirms volume and pagination without supplying the article. The lowest carriers are already in Mathlib/Tau Ceti, and no new physical constant or empirical model is introduced. The brief does not identify the package author's personal identity, so an author-name comparison cannot establish or exclude personal authorship; the mathematical sources themselves are identifiable published works.

## Not verifiable

- McM26's precise hypocycloid passage: the source is settled as uncertified and the public publisher page does not provide the main text. No new request was made. The explicit injectivity computation in 1.9 can be checked independently of that attribution.
- The full displayed spectral limit in AKKV25 Definition 2.8(2) is damaged in the OCR extraction. Its surrounding definitions, the isolated-origin sentence and Theorem 2.9 were readable; the spectral normalization was checked independently in BH24 Definitions 3.1–3.2.
- EllipsoidalFiguresOfEquilibrium Conventions: no readable head was supplied in the available open-roadmap material. The spheroid calculation in 1.10 is independently correct for positive radius, but the attribution to that roadmap was not certified.
- The library semantic checks above concern the carriers and declarations used in the headline statements and the nearby possible duplicates. They do not constitute a proof of every elementary API bullet.

Automatic checks set aside as false positives: `OrientedCircle.IsTangentDisjoint` is this package's actual definition at `packages/DiscreteAndEuclideanGeometryDictionary/Suggested.lean:135`, not a missing library declaration; its full type elaborates. The same-name hit for `interior` denotes an unrelated topological operation.

## Source issues

- **Misprint** in GLMWY03 at Lemma 3.1(i), proof, printed p. 14: the source says the sum of the squared pair differences equals the product of pair sums; it should be twice that product; affects the proof. For (−1,2,2,3), the two printed sides are 10 and 5 (line 1567); doubling the latter gives 10. The roadmap does not reproduce this formula.
- **Error** in AKKV25 at Definition 2.8(1), printed p. 7: the source says the displayed averaged squared normalized count error defines hyperuniformity; it should use a number-variance normalization and appropriate averaging hypotheses; affects a stated result. As the roadmap correctly observes, uniform density alone makes the displayed expression tend to zero.

## For the human reviewers

- McM26 is a published source whose main text remains uncertified. Its wording and precise hypocycloid locator could not be compared; its public publisher record confirms Inventiones mathematicae 244 (2026), 769–814.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "93f65cdde6fb3ad1c2a318ba49373647025ef08f", "job": "REV-PKG-DiscreteAndEuclideanGeometryDictionary", "model": "gpt-6-astra", "supplier_gaps": "add", "worker": "chris-3"} -->
