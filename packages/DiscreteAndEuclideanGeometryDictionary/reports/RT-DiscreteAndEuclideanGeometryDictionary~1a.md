<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42017#issuecomment-7934063709 -->
Red team round 1 pass a (claude) of 5bec7d1

Verdict: needs_changes

**Source independence:** the whole README and Lean file compared by shared word runs with 17 source texts, and the wording read side by side at the locators opened; longest shared run of prose 8 words (GT24, Gar25), none copied; largest share HKRS24, 10 of 82 locator mentions; contents compared with HKRS24: independent (its sections on residue classes and on quadratic and quartic obstructions match no layer). McM26 was not read.

**Research link:** the generic rigidity matroid is the setting of Garamvölgyi–Jordán–Király–Villányi (2025), Descartes quadruples and missing curvatures of Haag–Kertzer–Rickards–Stange (2024), and periodic charges of Bétermin–Faulhuber–Steinerberger (2026). This rests on the README and on GJKV25 §2.1, HKRS24 §§1.1–1.2 and BFS26 Appendix A.4, all read.

**Scope:** mainstream mathematics — GJKV25, Forum Math. Pi 13 (2025); BFS26, Forum Math. Pi 14 (2026); LMW02, Amer. Math. Monthly 109 (2002); GLMWY03, J. Number Theory 100 (2003); HKRS24, Ann. of Math. 200 (2024); McM26, Invent. Math. 244 (2026). Venues verified in Crossref records.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The cited theorem and route for Descartes' circle theorem give the quadratic relation but not the positivity of the sum of the bends

   An implementer of the headline `isDescartesQuadruple_bendQuadruple` must prove two things, (Σbᵢ)² = 2Σbᵢ² and Σbᵢ > 0, and is given nothing for the second. In 5.3, under *Descartes circle theorem* (README lines 1034–1036), the text cites LMW02, Theorem 1.1, p. 1, with the route "the curvature-centre coordinates of LMW02, §3".

   Theorem 1.1 states only the quadratic relation (LMW02 lines 33–37). The remark on p. 2 extends that relation to signed curvatures, for an orientation or its reverse (lines 56–62). In §3, Theorem 3.2, p. 8 is again a quadratic matrix identity (lines 622–630). All of these are unchanged under b ↦ −b, so none can give the sign. The reversed configuration (1, −2, −2, −3) of the README's own third Check satisfies them all. After Theorem 3.1 the source assumes Σbⱼ > 0 and classifies the cases; it does not derive the sign (lines 599–606). HKRS24, §1.1, p. 3 puts the sign into the definition of a quadruple.

   The statement is true, and the missing step is short. The smallest repair is to keep the citation for the relation, add "and the remark on signed curvatures, p. 2", and add this argument in the README:

   > The sum is positive. Two disc exteriors both contain ∞, so at most one of the circles has negative bend. If one does, with radius R, its interior meets every half-plane, so the other three are discs inside its circle. Two of them, of radii r and s, have centres at distances R − r and R − s from its centre and r + s from each other. So r + s ≤ R and 1/r + 1/s ≥ 4/R > 1/R. If no bend is negative, the sum could vanish only for four half-planes, but at most two half-planes are pairwise disjoint.

   Tested on the instances of 5.3. For (−1, 2, 2, 3), R = 1 and r = s = 1/2 give r + s = 1 ≤ 1 and 2 + 2 = 4 ≥ 4. For (0, 0, 1, 1) there are two half-planes and two discs, with sum 2. For the reversed (1, −2, −2, −3) there are three exteriors, which the argument excludes. In 20,000 random Möbius images of the first configuration the least value of Σbᵢ/max|bᵢ| was 1.464.

**Summary.** One finding (P2), two small corrections and three format notes. No stated theorem, definition or Check was found false. The finding concerns the positive-sum half of Descartes' circle theorem, a headline, which has neither a source nor a route in the text.

## C01 — The last Check of 1.10 points to a roadmap that a reader cannot find

The Check on the spheroid (README lines 413–415) ends by comparing with "the meridional eccentricity of that spheroid, in EllipsoidalFiguresOfEquilibrium (Conventions)". No roadmap of that name is on main or at the head of an open pull request, so the pointer leads nowhere. The mathematics does not depend on it: a = R and b = R√(1 − e²) give √(1 − b²/a²) = e. The name comes from the filed text (board issue 41460), and nothing here uses it as a supplier.

The smallest change keeps the comparison and drops the pointer: "So the meridional eccentricity of that spheroid is the eccentricity defined here."

## C02 — The argument for *Congruence* in 5.3 speaks of centres and radii, which lines do not have

The bullet (README lines 1042–1047) says that the radii fix the distances between the centres of C₁, C₂, C₃. In the README's strip configuration (0, 0, 1, 1), C₁ and C₂ are lines, so the argument as written does not reach a case the section includes. The statement is true there: two disjoint half-planes and a disc of radius 1 tangent to both are unique up to isometry.

Either add a clause for lines (a line touching a circle of radius r is at distance r from its centre, and two tangent lines are parallel) or cite the source. LMW02, Theorem 3.1, p. 7 (lines 591–596) states the congruence for all oriented Descartes configurations. It also gives the converse of the circle theorem that 5.2 mentions in "exactly the bend quadruples".

## N01 — The condition "no point on three of them" in 5.3 follows from the other conditions

If three pairwise tangent circles passed through z, a Möbius map sending z to ∞ would give three pairwise disjoint half-planes with parallel boundary lines, and there are at most two. LMW02 needs the condition because its circles are unoriented. Keeping it is harmless; a sentence saying it is implied would save an implementer from looking for an independent use.

## N02 — "after replacing A by A − x" in the *Covariance* bullet of 2.1 is not needed

A ⊕ (F + x) = G holds with the same A, since the left side is the translate of A ⊕ F by x (README line 456).

## N03 — Three entries of `sources.toml` carry locators the README does not use

These are BH24 "Theorem 6.6, p. 33", TS03 "§III eqs. (56)–(57)" and GLMWY03 "§4, p. 18".

## Verified sound

Counts:

- 32 of 32 Lean declarations read (21 definitions, 11 theorems), with their elaborated types.
- 37 of 37 README sections read, with their Checks.
- About 60 locators opened in 17 source texts.
- 11 supplier citations on needs lines opened, and 7 comparison citations in prose.
- Every library name in the supplier contracts was searched for by its last component at the pins. The main Tau Ceti statements were opened.

### Computed pass: README sections

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| Conventions | (1,0),(0,0),(−1,1); 2ℤ | angle 3π/4; dual (1/2)ℤ, covolume 2 | holds | none |
| 1.1 isosceles | (0,0),(2,0),(1,3); 3-4-5; equilateral | legs √10 = √10; 3, 4, 5 distinct; every vertex an apex | holds | none |
| 1.2 obtuse | (0,0),(1,0),(−1,1); sides 2,3,4 | 3π/4 > π/2; 4 + 9 = 13 < 16 | holds | none |
| 1.3 super/subequilateral | right isosceles; legs √10, base 2; θ = π/3 | √2 > 1; 2 < √10; b² = 2ℓ²(1 − 1/2) = ℓ² | holds | none |
| 1.4 regular polygon | n = 2, 3, 4, 6; w = 0 | sides 2r, r√3, r√2, r; w = 0 gives r = 0, excluded | holds | none |
| 1.5 rectangle | a = 2, b = 1; diag(2,1) on a square | area 2, circumradius √5/2; image a rhombus with diagonals 4 and 2 | holds | none |
| 1.6 convex polygon | (0,0),(2,1),(0,2),(1,1) | at x = 1 the hull has 1/2 ≤ y ≤ 3/2, so (1,1) is interior | holds | none |
| 1.7 incircle | 3-4-5; rhombus (±2,0),(0,±1); 1 × 2 | inradius 1; distance 0.8944 = 2/√5; 2 ≠ 4 | holds | none |
| 1.8 bicentric | the kite; hexagon | centre (0, 2 − √3) at distance 0.63397 from all four sides; √3/2 = cos(π/6) | holds | none |
| 1.9 hypocycloid | n = 3, 4, 7 at random z, w | (Φ(z) − Φ(w))/(z − w) and 1 − mean agree to 1e−16; cusp moduli 3/2, 4/3, 7/6 = n/(n−1); rolling form agrees | holds | none |
| 1.10 ellipse | a = 2, b = √3 | c = 1, e = 1/2 = 2/(2·2) | holds | C01 (pointer) |
| 2.1 tiling | {0,1,3}; {0,1} + 4ℤ with {0,2} | translates by −1, 1, 2 each meet {0,1,3}; each residue mod 4 once | holds | N02 |
| 2.2 periodic sets | 2ℤ ∪ (5 + 6ℤ); ℕ; ℤ × {0}; finite group | period 6; ℕ bounded below; (0,m) moves 0; H = {0} | holds | none |
| 2.3 aperiodic tile | {0,1}; {0,1}² with shifted rows | 2ℤ periodic; 2ℤ² periodic, shifted tiling not | holds | none |
| 3.1 facets, symmetry | [−1,1]ᵈ; triangle; Q = ∅ | 2d facets, 2ᵈ vertices; no centre; the sum is ∅ | holds | none |
| 3.2 parallelohedron | hexagon; tromino | area 3√3/2 = covolume; cells give x + 2y ≡ 0, 1, 2, each once mod 3 | holds | none |
| 3.3 affinely Voronoi | hexagonal lattice; identity matrix | Gram [[3,3/2],[3/2,3]]; bisectors at √3/2 = apothem | holds | none |
| 3.4 lattice of P | [−1,1]²; brick | facet vectors ±2e₁, ±2e₂; (±2,0), (0,±1) give 2ℤ × ℤ | holds | none |
| 3.5 free direction | hexagon + [0,s], s = 0.3, 1, 2.5 | covolume √3(3/2 + s) minus area = 0 each time | holds | none |
| 4.1 density | ⋃[4^k, 2·4^k), k = 9; R = 1 | 0.33333 and 0.16667; open ball count 2·1 − 1 = 1 | holds | none |
| 4.2 autocorrelation | ℤ; [0,k] × [0,1]; circles at 2^(2^k), R = 2^16 | pairs 2⌈R⌉ − 1 − abs(k); ratio ≥ 1; pairs/R² = 0.3125 against 1/π = 0.3183, less O(R^(−1/2)) | holds | none |
| 4.3 diffraction | ℤ; lattice L; finite set; R < 1 | δ_ℤ; covol⁻²; 0; 1/(2R) = 1, 2, 4 | holds | none |
| 4.4 hyperuniform | L; ℤ + U and 2ℤ + 2U mixed | 0 near 0; 1/2 + 1/8 = 5/8, less 9/16 = 1/16 | holds | none |
| 4.5 stealthy | 2ℤ ∪ (2ℤ+1); m = 0 | (2/2)² = 1; 0, so not stealthy | holds | none |
| 5.1 bend, tangency | abs(z) = 1 and abs(z−3) = 2; 1/z on abs(z−1) = 1 | 3 = 1 + 2; 1/(1+i) = (1−i)/2 on Re w = 1/2 | holds | none |
| 5.2 Descartes quadruple | (−1,2,2,3); (0,0,1,1); (1,1,1,1); swap | 36 = 36; 4 = 4; 16 ≠ 8; sum product 2t² + 2(b²+c²+d²) | holds | none |
| 5.3 configuration | first Check; strip; 20,000 Möbius images | 5/6 = 1/2 + 1/3; Q relative error 1e−15; sum positive | holds | R01, C02, N01 |
| 5.4 packing | four swaps; strip swap; P₁, P₂ on the packing | 15, 6, 6, 3; distance 5/4 = 1 + 1/4; each of P₁, P₂ sent all 169 circles tested into the packing; traces 2, 2, −2 | holds | none |
| 5.5 Apollonian group | orbit of (−1,2,2,3) up to 200 | next largest entry after 3 is 6, so (2,−1,2,3) is not in it | holds | none |
| 5.6 root quadruple | curvatures up to 30 | −1, 2², 3², 6⁴, 11⁴, 14⁴, 15², 18⁴, 23⁴, 26⁴, 27⁴, 30⁴ (exponents are multiplicities) | holds | none |
| 5.7 missing curvatures | (−1,2,2,3); (−3,5,8,8) up to 60 | 40 quadruples mod 24, residues as listed, none missing; residues 0,5,8,12,20,21, missing 24, 36, 60 | holds | none |
| 6.1 edge function | K₃; scaling by 2 | (1,2,1); (4,8,4) | holds | none |
| 6.2 rigidity matrix | K₂ in ℝ¹; K₃ in ℝ² | [−1, 1]; rank 3 = 6 − 3 | holds | none |
| 6.3 row matroid | [[1,0],[0,1],[1,1]]; zero row | rank 2, pairs independent; loop | holds | none |
| 6.4 generic matroid | K₄, C₄; path at (0,0,1) | r₂(K₄) = 5; r₁(C₄) = 3; rank 1 < 2 at the collision | holds | none |
| 6.5 rigid graph | K_n for d = 1, …, 4, n = d − 1, …, d + 2 (n ≥ 2) | rank equals dn − C(d+1,2) for n ≥ d and exceeds it by 1 at n = d − 1; C₄: 4 < 5 | holds | none |
| 7.1 charges | rock salt; N = 1; N = 4 on ℤ | 0 and 4 = 2²; 0 ≠ 1; 0 and 4 | holds | none |
| 7.2 energy | t = 0.7, N = 2 and 4; ℤ²; 1/r; 1/(r+1) | −0.875196 both; −0.984424 = θ₄² − 1; −1.644934 = −π²/6; −0.727971 = π/sinh π − 1 | holds | none |

### Computed pass: `Suggested.lean`

| declarations | section and context | instances and values | result |
|---|---|---|---|
| `hypocycloidMap`, `hypocycloid`, `hypocycloidRegion` | 1.9; explicit n | integer exponent 1 − n, so n = 3 gives z + z⁻²/2; no truncated subtraction | match the README |
| `hypocycloidMap_injOn`, `hypocycloid_isJordanCurve`, `hypocycloidRegion_eq_filledHull` | 1.9; 3 ≤ n | n = 2 would give z + 1/z, where i and −i both go to 0, so 3 ≤ n is needed; the pinned filled hull contains the curve, since the component of a point of K is empty | true as typed |
| `OrientedCircle` (with `disc`, `exterior`, `halfPlane`), `interior`, `bend`, `circle`, `IsTangentDisjoint` | 5.1; no variables | half-plane frontier contains ∞; exterior contains ∞; opposite sides of one line meet in infinitely many points and are excluded | match |
| `descartesForm`, `IsDescartesQuadruple`, `IsDescartesConfiguration`, `bendQuadruple` | 5.2, 5.3 | (−1,2,2,3): 36 − 36 = 0; at most 2 indices at a point | match |
| `isDescartesQuadruple_bendQuadruple` | 5.3 | (−1,2,2,3), (0,0,1,1): sums 6 and 2 | true; R01 on its support |
| `IsDescartesSwap`, `apollonianReflection`, `apollonianGenerator`, `apollonianGroup` | 5.4, 5.5 | row i is −1 at i and 2 elsewhere: S₁ gives (15,2,2,3) | match |
| `descartesForm_mulVec_of_mem_apollonianGroup`, `isDescartesQuadruple_mulVec_of_mem_apollonianGroup` | 5.5; real vectors | 22² = 484 = 2·242; the sum stays positive | true |
| `bendQuadruple_reachable_eq_orbit` | 5.5 | swap at 4 of (−1,2,2,3) changes the circle but not the bends; both sides contain that quadruple | true |
| `rigidityMatrix`, `IsGenericPlacement` | 6.2, 6.4 | K₂ at (0,1): [−1, 1] | match |
| `linearIndepOn_rigidityMatrix_iff` | 6.4; `Finite V`, `DecidableEq V` carried | d = 0: both sides say F = ∅ | true |
| `linearIndepOn_rigidityMatrix_one_iff` | 6.4; p injective | (0,0,1): dependent forest, so injectivity is needed | true |
| `periodCell`, `IsPeriodicCharge`, `ionicEnergy` | 7.1, 7.2 | N^d points; the diagonal is excluded by the subtype | match |
| `ionicEnergy_mul_period`, `ionicEnergy_eq_integral` | 7.2; discreteness, lattice, 0 < N, summability carried | N = 2 and 4 agree; ε = 0 and d = 0 give 0 = 0; ε ≠ 0 and d ≥ 1 force ν({0}) = 0, so the junk value at s = 0 is not seen | true |

Headlines and padding. Every headline of the README's summary is statable and stated. No theorem follows in one tactic from the library, and each definition is used by a headline. There is no `sorry` in a definition, no `set_option` and no `lemma`.

### Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.6 | MathematicalBilliards §7.1 | yes, main | yes | a simple polygon gives a table with no holes |
| 1.9 | ConformalMapping §5.3 | yes, completed | yes | bounded component is the filled hull minus the curve |
| 1.10 | EllipticIntegrals §8.1 | yes, main | yes | same curve and modulus, 0 < a, b² ≤ a² |
| 3.2 | LatticePackingsAndPerfectForms §3.1 | yes, main | yes | used in a Check |
| 3.3 | LatticePackingsAndPerfectForms §3.1 | yes, main | yes | `voronoiCell A` in coordinates |
| 4.1 | SpatialPointProcessFoundations §1.1 | yes, main | yes | point measures and counts |
| 4.2 | SpatialPointProcessFoundations §1.2 | yes, main | yes | vague topology |
| 4.3 | ThetaSeries §1.1 | yes, main | yes | same Fourier sign and covolume factor |
| 6.3 | GradedPosetsAndGeometricLattices §2.4 | yes, open head | yes | finite type, division ring, rank formula |
| 6.4, 6.5 | TuttePolynomialAndArrangements §4.1 | yes, main | yes | r(A) + c(A) = n |
| 7.2 | SpecialFunctionsTheta §1.1 | yes, main | yes | θ₄ with q = exp(iπτ) |

Comparison citations that hold as described: BodiesOfConstantWidth (Conventions), CombinatorialConvexPolytopes (Conventions and §2.4), SwitchingGamesForestCountsAndBracedGrids (Conventions and §4.0), KleinianGroups §0.1, RulerAndCompassConstructions §2.2, AlmostPeriodicityAndBohrSets (Layer 8). The seventh is C01.

Ownership. A search by object found no other owner on main, on the board, in the open pull requests or at the pins for Apollonian packings, rigidity matrices, hypocycloids, parallelohedra, hyperuniformity or generalised circles. The package's one planned supplier statement, convex polygons, is 1.6 here. `additions.json` adds nothing to another roadmap.

Dependency check:

```text
depcheck: 73 roadmaps, 263 edges, 0 problem(s)
```

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GradedPosetsAndGeometricLattices (#6060 at 2b09c67)
sections: 0 finding(s) against 54144fab0fac (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Filed text: 32 sections compared; departures: none

Three filed statements are carried in a changed form, and I checked each. The filed "weakly periodic" (A + h = A) is 2.2(b) under GT24's name, one-periodic; GT24, p. 2 uses "weakly periodic" for the notion of 2.2(c). The filed single-orbit sentence is made precise in 5.5, where (2, −1, 2, 3) shows why. The filed bound #V ≥ d + 1 for the rank formula reads #V ≥ d in 6.5, which the ranks above confirm. The corrections F03 (4.5) and F04 (1.4) are also right.

Source independence: the whole README and Lean file compared by shared word runs with 17 source texts, and the wording read side by side at the locators opened; longest shared run of prose 8 words (GT24, Gar25), none copied; largest share HKRS24, 10 of 82 locator mentions; contents compared with HKRS24: independent (its sections on residue classes and on quadratic and quartic obstructions match no layer). McM26 was not read.

Research link: the generic rigidity matroid is the setting of Garamvölgyi–Jordán–Király–Villányi (2025), Descartes quadruples and missing curvatures of Haag–Kertzer–Rickards–Stange (2024), and periodic charges of Bétermin–Faulhuber–Steinerberger (2026). This rests on the README and on GJKV25 §2.1, HKRS24 §§1.1–1.2 and BFS26 Appendix A.4, all read.

Scope: mainstream mathematics — GJKV25, Forum Math. Pi 13 (2025); BFS26, Forum Math. Pi 14 (2026); LMW02, Amer. Math. Monthly 109 (2002); GLMWY03, J. Number Theory 100 (2003); HKRS24, Ann. of Math. 200 (2024); McM26, Invent. Math. 244 (2026). Venues verified in Crossref records.

## Not verifiable

- McM26: the text is paywalled and recorded as uncertified, so its use of the hypocycloid and its wording were not checked. The argument in 1.9 is complete without it.
- AKKV25, Definition 2.8(2), p. 7: the spectral limit is unreadable in the extraction, so I could not confirm that the source removes the point 0 as 4.4 does. BH24, Definition 3.1 with Proposition 2.5 supports that reading for ergodic processes.
- EllipsoidalFiguresOfEquilibrium (Conventions): no text available (C01).
- Elaboration: no Lean was run in this pass. The elaborated types supplied for this head were read instead.

## Source issues

- **Error** in AKKV25 at Definition 2.8(1), p. 7: the source says the mean square deviation of the count ratio tending to 0 is hyperuniformity; it should be the number variance divided by the volume; affects nothing.
- **Misprint** in GT24 at §1.1, p. 2, continuous tilings: the source says the translates run over all of ℝᵈ and Λ tiles by Λ; it should be translates over Λ, and tiling by Σ; affects nothing.
- **Misprint** in GLMWY05 at Appendix B, relations after equation (8.3), p. 37: the source says p₁⁻¹p₂ equals −P₁⁻²; it should be p₁p₂⁻¹ equals −P₁⁻²; affects nothing.

## For the human reviewers

- McM26, the source named for the hypocycloid in 1.9, is paywalled and was not read; the wording and arrangement of 1.9 were not compared with it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5bec7d1c6a94080b9a2ad92d5476367ab6668a08", "job": "RT-DiscreteAndEuclideanGeometryDictionary~1a", "model": "claude-opus-5-6", "supplier_gaps": "add", "worker": "chris-x29"} -->
