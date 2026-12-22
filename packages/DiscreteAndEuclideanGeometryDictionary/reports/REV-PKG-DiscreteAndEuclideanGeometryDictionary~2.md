<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42017#issuecomment-7930925276 -->
Review (claude) of 565e763

Verdict: needs_changes

**Source independence:** 24 passages compared with 17 sources, none copied; a scan for runs of seven shared words over all 17 readable texts found three phrases (the definition of weakly periodic in GT24, the title phrase of HKRS24, "the rigidity matrix R(G, p) of a" in GJKV25), all forced by the terms; largest share HKRS24, 10 of 81 locators; contents compared with HKRS24 (§§1–6, Appendix A): independent. McM26 could not be read.

**Research link:** the definitions state results of Haag–Kertzer–Rickards–Stange (2024) on Apollonian packings, Garamvölgyi–Jordán–Király–Villányi (2025) on rigid subgraphs, and Bétermin–Faulhuber–Steinerberger (2026) on lattice sums; read in HKRS24 §1, GJKV25 §2.1 and BFS26 A.4.

**Scope:** mainstream mathematics — LMW02, Amer. Math. Monthly 109 (2002); HKRS24, Ann. of Math. 200 (2024); GJKV25, Forum Math. Pi 13 (2025); BFS26, Forum Math. Pi 14 (2026); McM26, Invent. Math. 244 (2026). These five venues were verified on their Crossref records.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The centred diffraction of an invariant point process is the diffraction without its atom at 0 only when the process is ergodic

   In the definition of 4.4 (README lines 871–873), the comparison with BH24 says that the notion there is "for invariant point processes, whose centred diffraction is the diffraction without its atom at 0". A reader who carries the definition of 4.4 over to processes on the strength of this sentence gets a different notion from BH24's, for which the equivalence cited three lines later is false.

   BH24 defines the centred autocorrelation by subtracting (intensity)² times Haar measure, equation (2.4), p. 8. Removing the atom at 0 is Proposition 2.5, p. 9, whose hypothesis is that the process is ergodic (BH24 lines 386–388). An instance separates the two. Let Λ be ℤ + U with probability 1/2 and 2ℤ + 2U with probability 1/2, U uniform on [0, 1). It is invariant and locally square integrable.

   - The intensity is (1 + 1/2)/2 = 3/4.
   - The diffraction is (1/2)δ_ℤ + (1/8)δ_{(1/2)ℤ}, whose atom at 0 is 5/8.
   - The centred diffraction keeps the atom 5/8 − 9/16 = 1/16 at 0, so it is not the diffraction without its atom.
   - With that atom deleted, the mass near 0 is zero and the process would count as hyperuniform. But the variance of the number of points in an interval of length ℓ is asymptotic to ℓ²/16: I computed Var/ℓ² = 0.06303, 0.062506 and 0.0625001 at ℓ = 20.6, 200.6 and 2000.6. It is not o(ℓ).

   Smallest change: replace "for invariant point processes, whose centred diffraction is the diffraction without its atom at 0" by "for invariant point processes, in terms of the centred diffraction, which for an ergodic process is the diffraction without its atom at 0 (BH24, Proposition 2.5, p. 9)", and add Proposition 2.5, p. 9 to the BH24 locator in `sources.toml`. On the instance above the new sentence claims nothing, since the mixture is not ergodic. For the ergodic process ℤ + U the atom is 1 = 1², the centred atom is 0, and the sentence holds. The definition of 4.4 for a single point set does not change.

**Summary.** The finding of the previous round is repaired, and the repaired passage is correct. One new finding (P2) remains: 4.4 describes the centred diffraction of an invariant point process in a way that is true only for ergodic processes, and the source says so. No definition, headline theorem or Lean signature is affected, and the repair is a few words. There are two small corrections, both on source locators, and no format notes.

## C01 — Lemma 3.1 of GLMWY03 is on pp. 14–15, not pp. 13–15

The *Root quadruple* bullet of 5.6 (README line 1154) and the GLMWY03 entry of `sources.toml` give "Lemma 3.1, pp. 13–15". The statement of the lemma begins on printed p. 14 and its proof ends on printed p. 15 (GLMWY03 lines 1547–1588, between the printed numbers 13 at line 1541 and 15 at line 1596). Page 13 only announces it. Write "pp. 14–15" in both places. The neighbouring locators (Definition 3.2, p. 15; Theorem 3.2, p. 16; Theorem 3.3, p. 17) are right.

## C02 — Equation (3) of TS03 is a stronger condition than the o(R^d) it is cited for

4.4 (README lines 873–874) cites TS03, equations (3) and (41), for a number variance that is o(R^d). Equation (41), the vanishing of the volume coefficient, is that condition. Equation (3), p. 4, asks for growth like the surface, R^(d−1) (TS03 lines 97–100). A variance of order log R in dimension one satisfies the first and not the second. Citing (41) for o(R^d), and (3) as the surface-order case, would keep both locators and make each exact.

## Verified sound

### The previous finding and the changed passage

| finding | passage now | result |
|---|---|---|
| F01 (called R01 in that report's table) | 7.2, last Check: "For this finite measure, keeping the diagonal term k = 0 adds `∫_0^∞ e^{−t} dt = 1 = p(0)` … and gives π/sinh π ≈ 0.272; for the Lebesgue measure representing 1/r, keeping k = 0 adds `∫_0^∞ 1 ds` instead and the integral diverges" | repaired |

It is the only text the repair touched. My values: the partial sum over 0 < abs(k) ≤ 2·10⁵ is −0.727970945, against π/sinh π − 1 = −0.727970945. Adding the diagonal 1 gives 0.272029055. The *Diagonal* bullet gives the same number, C + p(0), with p(0) = 1/(0 + 1) = 1. For Lebesgue measure θ₄(0 | is/π) tends to 1 as s → ∞, so the integral with the diagonal diverges. The pattern (a side remark that holds only under an unstated hypothesis) was looked for in the rest of the README; R01 is the one other instance found.

### Adversarial table

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 isosceles | (0,0), (2,0), (1,3); 3-4-5 | squared legs 10 = 10, base 4; x ↦ 2 − x exchanges 0 and 2 and fixes 1; squares 9, 16, 25 distinct | holds | none |
| 1.5 rectangle | a = 2, b = 1; rhombus (±2,0), (0,±1); `Complex.Rectangle 0 2` | area 2, vertex radius √5/2; adjacent edges (−2,1)·(−2,−1) = 3 ≠ 0; degenerate rectangle is a segment | holds, degenerate case excluded | none |
| 1.7 incircle | 3-4-5; the rhombus; 1 × 2 rectangle | inradius (3+4−5)/2 = 1; four distances 1/√(1/4+1) = 2/√5; 2 ≠ 4 | holds | none |
| 1.8 bicentric | the kite; hexagon | squared radii 3/4 + 1/4 = 1; sides 1, √3, √3, 1, sums 1+√3 = √3+1; cos(π/6) = √3/2 | holds | none |
| 1.9 injectivity | n = 3; the identity for z ≠ w; n = 2 | terms z^(k−n+1) w^(−k−1), k = 0…n−2, modulus ≤ 1; two consecutive terms equal to 1 force z = w, so n − 1 ≥ 2 is needed; n = 2 gives Φ(i) = Φ(−i) = 0 | holds, n ≥ 3 necessary | none |
| 1.9 Jordan curve and filled region | n = 3, 4, 5 | cusp moduli 1.5, 1.3333, 1.25 = n/(n−1); least abs(Φ) at abs(z) = 1.0001 is 0.50020, 0.66687, 0.75020, above (n−2)/(n−1) = 0.5, 0.6667, 0.75; so 0 is in the region | holds | none |
| 1.10 ellipse | a = 2, b = √3; a = b | c = 1, e = 1/2, focal sum at (2,0) 1 + 3 = 4; circle e = 0 | holds | none |
| 2.1 tiling | {0,1,3}; {0,1} + 4ℤ with {0,2} | a = 2, 1, −1 give {2,3,5}, {1,2,4}, {−1,0,2}, meeting {0,1,3} at 3, 1, 0; residues 0,1,2,3 once each | holds | none |
| 2.2 periodicity | ℤ × {0}; ℕ; the empty set; finite group | stabiliser ℤ × {0}, infinite index; ℕ is bounded below, a nonempty one-periodic set is not; the empty set satisfies (a) trivially; H = {0} has finite index | holds | none |
| 3.1 facets | [−1,1]²; triangle; empty summand | barycentres ±e₁, ±e₂; an involution of three vertices fixes one; P + ∅ = ∅ | holds with the nonempty hypothesis stated | none |
| 3.2 parallelohedron | hexagon; L-tromino | covolume 3 sin 60° = 3√3/2 = area; x + 2y on the three cells is 0, 1, 2 mod 3 | holds | none |
| 4.1 density | ⋃[4^k, 2·4^k), k = 8; ℤ | ratios 0.33333 and 0.16667; (2⌈R⌉−1)/(2R) → 1 | holds | none |
| 4.2 autocorrelation | ℤ; circles of radius R_k = 2^(2^k) | pairs max(2⌈R⌉−1−abs(k),0)/(2R) → 1; spacing 2πR^(−1/2) gives R²/π pairs, divided by πR² this is 1/π²; R_(k−1)² = R_k | holds, real radii needed | none |
| 4.3 dilation, small radii | cΛ; ℤ with R from 1 to 20 | two factors c^(−d) give c^(−2d); max of (2⌈R⌉−1)/(2R) is 1.4985 ≤ 3/2 | holds | none |
| 4.4 comparison with processes | mixture of ℤ+U and 2ℤ+2U; ℤ+U | centred atom 1/16 against claimed 0; for ℤ+U 0 = 0 | fails for the non-ergodic process | R01 |
| 4.5 stealthy | ℤ = 2ℤ ∪ (2ℤ+1); m = 0 | (1/4)·abs(1+(−1)^j)² = 1 for j even, 0 for j odd; m = 0 gives atom 0 | holds for m ≥ 1 | none |
| 5.1 bends | abs(z) = 1 and abs(z−3) = 2; 1/z | centre distance 3 = 1 + 2, bends 1, 1/2; 1/(1+i) = (1−i)/2, real part 1/2 | holds | none |
| 5.3 Descartes headline | (−1,2,2,3); (0,0,1,1); reversed | 36 = 36, 4 = 4, sums 6 and 2; the reversed signs give sum −6 but the interiors are not disjoint | holds, sign included | none |
| 5.4 parabolic maps | P₁, P₂ and their commutator | determinants 1; tr P₁P₂ = 2 − 2i; 4 + 4 + (2−2i)² − 4(2−2i) − 2 = −2 | holds | none |
| 5.5 form and quadruple headlines | S₁ on (−1,2,2,3); general a, t | 22² = 484 = 2·242; the two sums have product 2t² + 2(b²+c²+d²) > 0 | holds | none |
| 5.5 orbit headline | S₄ at (−1,2,2,3); (2,−1,2,3) | the bend stays 3 while the circle moves from 2i/3 to −2i/3; other orbit elements have largest entry at least 6 | holds for ordered swaps | none |
| 5.6 root, multiplicities | (−1,2,2,3) to 30 | −1; 2 twice; 3 twice; 6, 11, 14 four times; 15 twice; 18, 23, 26, 27, 30 four times: as listed | holds | none |
| 5.7 missing (touches 5.6) | both packings to 60 | orbits of 40 quadruples mod 24; residues 2,3,6,11,14,15,18,23 and 0,5,8,12,20,21; missing: none, and 24, 36, 60 | holds; residues are types (8,11) and (6,5) of HKRS24 Proposition 2.1 | none |
| 6.4 generic headline | K₃, C₄, K₄ in ℝ²; d = 0 | ranks 3, 4, 5; d = 0: only the empty set of rows is independent on both sides | holds | none |
| 6.4 dimension-one headline | C₄; path at (0,0,1) | rank 3 of 4 edges; the row of 01 is zero, a forest is dependent, so injectivity is needed | holds | none |
| 6.5 rank formula | K_n, d = 2, 3, 4, n = d−1 to d+2 | equal for n ≥ d; at n = d−1 rank 1 against 0 (d = 3), 3 against 2 (d = 4) | holds with n ≥ d | none |
| 7.2 period headline | (−1)^x, N = 2 and 4; d = 0 | (1/2)(2C) = (1/4)(4C); d = 0: 0 = 0 | holds | none |
| 7.2 mixture headline | 1/r; exp(−t) dt; ν with an atom at 0 | −π²/6 on both sides, absolute sum π²/3; −0.72797 on both sides; an atom at 0 with ε ≠ 0, d ≥ 1 contradicts absolute summability | holds | none |

The finite enumerations check examples; they are not proposed as methods for the roadmap.

### Sources: the sample

All fifteen sampled targets were read at their locators. The author flags no locator as unverified except McM26, recorded as uncertified.

| target | read | outcome |
|---|---|---|
| 1.1 | CGY26 §1.1, p. 3 (lines 102–106) | isosceles triangles described by apex angle: agrees |
| 1.5 | Hag26 §2, p. 3 (lines 94–95) | all open rectangles with longest edge in a given direction: agrees |
| 1.7, 1.8 | KM26 Definition 1.3, p. 2 (lines 71–73) | incircle, circumcircle, convex quadrilateral: agrees |
| 1.9 | McM26 | text not available; the mathematics is checked in the table |
| 1.10 | DLMF 19.30.4 and the paragraph after 19.30.5 (lines 161–164, 228–231) | k² = 1 − b²/a², called the eccentricity: agrees |
| 2.1 | GT24 §1.1, pp. 1–2 (lines 33–36, 63–67); Gar25 Definition 2.1, p. 5 (lines 183–184) | agrees; the locally compact form is announced as more general |
| 2.2 | GT24 lines 37–44, 68–69, 91; AKKV25 proof of Corollary 6.10, p. 27 (lines 1231–1232) | periodic, one-periodic, weakly periodic: agrees |
| 3.1, 3.2 | Gar25 Definition 2.1 and the conditions after it, p. 5 (lines 183–192) | agrees, tilings that are not face-to-face included |
| 4.1 | AKKV25 Theorem 2.6(1), p. 6 (lines 256–262); Definition 2.8(1), p. 7 | centred-ball density: agrees |
| 4.2 | AKKV25 Definition 2.8(2), p. 7 (lines 317–325) | agrees |
| 5.1 | LMW02 §1, p. 2 (lines 49–62); HKRS24 §1.1, p. 3 (lines 1848–1854) | sign and interior conventions agree |
| 5.6 | HKRS24 §1.1, p. 3 (lines 1855–1858); GLMWY03 §3, pp. 14–17 | agrees; page slip in C01 |
| 7.2 | BFS26 Corollary 1.5, p. 2 (lines 93–94); A.4 and (A.3), pp. 47–48 (lines 3054–3070) | neutrality, N^d, diagonal included in the source: agrees |

Also read: Gar25 Definitions 2.2, 2.3, 2.13 and Lemma 2.14; BH24 §§1.1, 2.1–2.2, 3.1; TS03 (3) and (41); GJKV25 §2.1 with property (a); GLMWY05 (4.1), (4.2), Theorem 4.2, Proposition 8.1 and (8.3); HKRS24 Theorem 1.6, Proposition 2.1, §3; JM20 Theorem 13.4 and Conjecture 13.6; GL26 p. 2.

### Lean file

- **Elaboration.** `lake env lean` on the acceptance file, from the content checkout: exit 0, eleven `sorry` warnings, one for each admitted theorem, nothing else.
- **Signatures.** A copy with `#check` for the declarations elaborated. All eleven theorem types agree with the README in hypotheses and generality (n ≥ 3; `[Finite V]`; `[DiscreteTopology L] [IsZLattice ℝ L]`; 0 < N, 0 < k; the summability hypothesis). No binder is lost.
- **Padding.** `simp`, `rfl` and `infer_instance` were tried on every admitted theorem; none closes. `simp` only rewrites the orbit statement and leaves goals.
- **Headlines.** All four groups of the Summary are stated: 1.9 (three theorems), 5.3 and 5.5 (four), 6.4 (two), 7.2 (two). None is missing or replaced by a stand-in. There is no sorry'd data and no `set_option`.

### Library declarations opened at the pins

`Delone.DeloneSet` (`Mathlib/Analysis/AperiodicOrder/Delone/Basic.lean:66`), `DiscreteTiling.Prototile` (`Mathlib/Combinatorics/Tiling/Tile.lean:79`), `Complex.Rectangle` (`Mathlib/Basic/Complex/Basic.lean:842`), `OnePoint.instGLAction` (`Mathlib/Topology/Compactification/OnePoint/ProjectiveLine.lean:106`), `Matrix.finrank_span_range_row` (`Mathlib/LinearAlgebra/Matrix/Rank.lean:596`), `convexHull_add` (`Mathlib/Analysis/Convex/Combination.lean:476`), `ZLattice.covolume.tendsto_card_div_pow''` (`Mathlib/Algebra/Module/ZLattice/Covolume.lean:230`), `TauCeti.IsJordanCurve` (`TauCeti/Topology/JordanCurve/Basic.lean:110`, a homeomorphism with the circle), `TauCeti.filledHull` (`TauCeti/Topology/FilledHull.lean:110`, points whose component in the complement is bounded), `TauCeti.RepresentsLaplaceOnIoi` (`TauCeti/Analysis/CompletelyMonotone/Laplace/Representation.lean`, integrability and equality for every t > 0, no finiteness), `TauCeti.exists_representsLaplaceOnIoi_of_isCompletelyMonotoneOnIoi` (`TauCeti/Analysis/CompletelyMonotone/Bernstein/OpenHalfLine.lean:214`), `TauCeti.isConvexPolyhedron_and_isBounded_iff_convexHull` (`TauCeti/Analysis/Convex/Polyhedron/MinkowskiWeyl.lean:124`), `TauCeti.IsConvexPolyhedron.intrinsicFrontier_eq_sUnion_facets` (`TauCeti/Analysis/Convex/Polyhedron/Facet.lean:207`). A search of both libraries for the final component of every name in the two library contract lists found all but three as declaration heads; those three (`EuclideanGeometry.law_cos`, `HasCompactSupport`, `Summable`) are used in Mathlib files and are generated or attributed declarations.

### Suppliers, order and ownership

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.6 | MathematicalBilliards §7.1 | yes, on main | yes | a simple polygon gives a table without holes |
| 1.9 | ConformalMapping §5.3 | yes, on main (completed) | yes | two components, the bounded one is the filled hull minus the curve |
| 1.10 | EllipticIntegrals §8.1 | yes, on main | yes | a cos t + i b sin t, modulus √(1 − b²/a²) |
| 3.2 | LatticePackingsAndPerfectForms §3.1 | yes, on main | yes | compact polytope, 0 inside, covering, boundary overlaps |
| 3.3 | LatticePackingsAndPerfectForms §3.1 | yes, on main | yes | the inequality A[x] ≤ A[x − v] is that of DV₀ after x ↦ Bx |
| 4.1 | SpatialPointProcessFoundations §1.1 | yes, on main | yes | point measures and counts |
| 4.2 | SpatialPointProcessFoundations §1.2 | yes, on main | yes | vague topology, Polish, so Hausdorff |
| 4.3 | ThetaSeries §1.1 | yes, on main | yes | inverse covolume, at v = 0 |
| 6.3 | GradedPosetsAndGeometricLattices §2.4 | yes, open pull request, new roadmap | yes | finite family, existence, uniqueness, rank |
| 6.4 | TuttePolynomialAndArrangements §4.1 | yes, on main | yes | independent sets are the forests |
| 6.5 | TuttePolynomialAndArrangements §4.1 | yes, on main | yes | r(A) + c(A) = n |
| 7.2 | SpecialFunctionsTheta §1.1 | yes, on main | yes | θ₄ as a bilateral series, q = e^{iπτ} |

Comparisons that supply nothing also resolve: BodiesOfConstantWidth Conventions, CombinatorialConvexPolytopes Conventions and §2.4, SwitchingGamesForestCountsAndBracedGrids Conventions and §4.0, KleinianGroups §0.1, RulerAndCompassConstructions §2.2, AlmostPeriodicityAndBohrSets Layer 8.

```text
depcheck: 71 roadmaps, 260 edges, 0 problem(s)
sections: 0 finding(s) (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED block)
```

There is no upward edge, no cycle and no gap. The one addition record is this roadmap's own 1.6, with no change to another roadmap. A search of main and the open roadmaps for hypocycloids, Apollonian packings, parallelohedra, rigidity matroids and matrices, autocorrelation measures, hyperuniformity, aperiodic tiles, bicentric polygons, Descartes quadruples, Born's problem and translational tilings found no other owner.

Overlap check: read CombinatorialConvexPolytopes, PlanarLinkagesAndPolygonSpaces, DelaunayTriangulations, BodiesOfConstantWidth, CotangentLaplacianOfPlanarTriangulations, DimerModelsAndLozengeTilings, RandomTessellations, MathematicalBilliards; convex polytopes, faces and facets are Tau Ceti's and CombinatorialConvexPolytopes', polygonal tables MathematicalBilliards', Reuleaux vertex families BodiesOfConstantWidth's, planar flexes SwitchingGamesForestCountsAndBracedGrids', deterministic tessellations into convex polytopes and their faces RandomTessellations' (the tilings here are by translates of one tile, in any abelian group); nothing else is shared.

### Principles, completeness and form

The layers are the roadmap's own, every section has a needs line and every layer its dependencies. No algorithm is planned. `core = true` is right for a geometry roadmap. The Summary names the results the dictionary serves; no roadmap stating them is given by the filed text, and it says so.

Downstream use: generic rigidity of a graph (GJKV25 §2.1), 5 clauses: finite graph → Mathlib `SimpleGraph`; generic placement → `IsGenericPlacement` (6.4); rows → `rigidityMatrix` (6.2); matroid and rank → 6.3 with GradedPosetsAndGeometricLattices §2.4; spanning in K_V → 6.5, well defined by `linearIndepOn_rigidityMatrix_iff`.

Downstream use: failure of the local–global conjecture for packings (HKRS24 §1.2), 5 clauses: packing → 5.4; primitive and integral → 5.6; curvature → 5.1; admissible modulo 24 → 5.7; missing → 5.7.

Downstream use: Born's problem (BFS26 A.4), 5 clauses: lattice and period cell → Mathlib `IsZLattice`, 7.1; admissible charges → 7.1; completely monotone interaction → Tau Ceti `TauCeti.IsCompletelyMonotoneOnIoi`; energy, independent of the period → `ionicEnergy`, `ionicEnergy_mul_period`; reduction to Gaussians → `ionicEnergy_eq_integral`.

### Fidelity to the filed text

All 32 definitions of board issue 41460 are carried with their Checks. Three rows are not word for word, and none is a departure. The filed "weakly periodic" is 2.2(b) under GT24's name "one-periodic", with GT24's own weak periodicity beside it. The filed sentence on three parabolic maps is stated as the two facts of GLMWY05, Proposition 8.1 and (8.3). "Up to Euclidean motion" is stated as isometries that may reverse orientation. `corrected: F04` (regular polygon, positive width) and `corrected: F03` (stealthy, at least one coset) stand as corrected. R01 concerns 4.4, which the package adds as a supporting section.

Filed text: 32 sections compared; departures: none

Source independence: 24 passages compared with 17 sources, none copied; a scan for runs of seven shared words over all 17 readable texts found three phrases (the definition of weakly periodic in GT24, the title phrase of HKRS24, "the rigidity matrix R(G, p) of a" in GJKV25), all forced by the terms; largest share HKRS24, 10 of 81 locators; contents compared with HKRS24 (§§1–6, Appendix A): independent. McM26 could not be read.

Research link: the definitions state results of Haag–Kertzer–Rickards–Stange (2024) on Apollonian packings, Garamvölgyi–Jordán–Király–Villányi (2025) on rigid subgraphs, and Bétermin–Faulhuber–Steinerberger (2026) on lattice sums; read in HKRS24 §1, GJKV25 §2.1 and BFS26 A.4.

Scope: mainstream mathematics — LMW02, Amer. Math. Monthly 109 (2002); HKRS24, Ann. of Math. 200 (2024); GJKV25, Forum Math. Pi 13 (2025); BFS26, Forum Math. Pi 14 (2026); McM26, Invent. Math. 244 (2026). These five venues were verified on their Crossref records.

On the other tests of scope: the subject is geometry with its analysis, and the ionic energies are treated as lattice sums. No source author was matched to an author of this roadmap; the material read does not name that author. The lowest rung starts from triangles, matrices and lattices that Mathlib has.

## Not verifiable

- McM26, for 1.9: the text is not available and the entry is settled as uncertified. The statements of 1.9 are checked without it.
- EllipsoidalFiguresOfEquilibrium (Conventions), named in the last Check of 1.10: no text of that roadmap is on main, in an open pull request or on the board. The attribution is carried as filed and supplies nothing, and the computation in the Check is right: b²/a² = 1 − e² gives eccentricity e.
- The display of the spectral limit in AKKV25, Definition 2.8(2), is damaged in the recognised text. The normalisation was compared with BH24, §1.1 and Definition 3.1.

Automatic checks set aside as false positives: `OrientedCircle.IsTangentDisjoint` is declared in this package's `Suggested.lean`; the library's `interior` is the topological operation, not `OrientedCircle.interior`.

## Source issues

- **Error** in BH24 at §3.1, equation (3.1), printed p. 11: the source says the centred diffraction of small neighbourhoods of 0 tends to 0 for every invariant process, by Proposition 2.5; it should be stated for ergodic processes, as that proposition is; affects nothing.
- **Misprint** in GT24 at §1.1, printed p. 2: the source says the translates are indexed by all of Euclidean space and calls Λ a tiling set by Λ; it should be indexed by Λ, and a tiling set by Σ; affects nothing.
- **Misprint** in GLMWY03 at Lemma 3.1(i), proof, printed p. 14: the source says the sum of the two squared differences equals the product of the pair sums; it should be twice that product (10 against 5 for (−1, 2, 2, 3)); affects the proof.
- **Error** in GLMWY05 at Appendix B, after (8.3), printed p. 37: the source says each p_j is its own inverse; it should be that the complex conjugate of p_j is its inverse, since p₃² has lower-left entry 8i; affects the proof.
- **Error** in AKKV25 at Definition 2.8(1), printed p. 7: the source says the averaged squared density error tending to 0 is equivalent to the spectral condition; it should be a number variance divided by the volume; affects a stated result.

## For the human reviewers

- McM26 (Invent. Math. 244 (2026), 769–814) is cited for the hypocycloid in 1.9 and its text could not be read, so neither its wording nor its locator was compared.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "565e763c4ef9e97d7c7a74ab4bbec958437866db", "job": "REV-PKG-DiscreteAndEuclideanGeometryDictionary~2", "model": "claude-opus-5-6", "supplier_gaps": "add", "worker": "chris-x29"} -->
