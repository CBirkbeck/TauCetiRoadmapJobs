<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42017#issuecomment-7937856540 -->
Red team round 2 pass b (claude) of b4c0743

Verdict: accepted

**Source independence:** 20 passages compared with 17 sources, none copied; a search for shared word runs with all 17 readable sources found at most 9 words, a list of variables, and at most 8 words of prose (GT24, GJKV25); largest share HKRS24, 10 of 84 citations; contents compared with HKRS24: independent

**Research link:** Layers 2, 5, 6 and 7 define the notions in which Greenfeld–Tao (2024), Haag–Kertzer–Rickards–Stange (2024), Garamvölgyi–Jordán–Király–Villányi (2025) and Bétermin–Faulhuber–Steinerberger (2026) state their results; rests on GT24 §1.1, HKRS24 §1, GJKV25 §2.1 and BFS26 Appendix A.4, all read.

**Scope:** mainstream mathematics — HKRS24 and GT24, Ann. of Math. 200 (2024); GJKV25, Forum Math. Pi 13 (2025); BFS26, Forum Math. Pi 14 (2026); McM26, Invent. Math. 244 (2026), all five verified in Crossref records. Descartes' theorem: LMW02, Amer. Math. Monthly 109 (2002), as the manifest gives it.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** Accepted; two small corrections and two format notes, none blocking. All three findings of the first round are repaired, and the repairs introduced no error that I could find. No stated theorem, definition or Check was found false, and there is no departure from the filed text.

## The earlier findings at this head

| earlier finding | repaired passage | state | witness |
|---|---|---|---|
| pass b, F01: the first definition of 2.3 made [0, 1) aperiodic | 2.3: "A finite subset F of an abelian group G, taken as a discrete group, is an aperiodic tile if …" | repaired | [0, 1) is infinite, so only the measurable definition applies, and ℤ is a periodic tiling set. The new Check {0, 1/2} ⊆ ℚ holds: A = ⋃[k, k + 1/2) ∩ ℚ tiles, and ℚ is divisible, so its only periodic subsets are ∅ and ℚ. The new citation of Conjecture 1.2 is right (GT24 line 58) |
| pass a, F01 and pass b, F02: no support for Σbᵢ > 0 | 5.3: "Two disc exteriors both contain ∞, so at most one C_i is an exterior … at least 3/R − 1/R > 0 … no three are pairwise disjoint" | repaired | (−1, 2, 2, 3): 6 ≥ 2; (0, 0, 1, 1): 2 > 0; the reversed (1, −2, −2, −3) has three exteriors and is excluded at the first step. Two disjoint half-planes Re(ū z) > c and Re(v̄ z) > c′ force v = −u, so a third cannot exist. The docstring of the theorem agrees |

Small corrections and notes of that round:

- *Congruence* in 5.3 now covers lines and cites LMW02, Theorem 3.1, which allows hyperplanes (LMW02 lines 581–596). Repaired.
- The implied condition on three circles, in 5.3, is stated with a correct argument. Repaired.
- *Covariance* and *Discrete groups* in 2.1, the billiard table over ℂ in 1.6, "discrete Fourier quasicrystals" in 4.5 (AKKV25 line 337), and the opposite sign of the form of GLMWY03 in 5.2 (GLMWY03 line 1211) are repaired.
- The Dependencies paragraphs of Layers 1, 3, 4, 5 and 6 now match the needs lines. Repaired.
- The pointer in 1.10 to EllipsoidalFiguresOfEquilibrium was disputed. The reason given holds, since the filed text names that roadmap and section, so I do not raise it again.

## C01 — Two concentric regular polygons need not form a pinwheel; the source takes a polygon and its rotated copy

A reader of 1.4 who takes the description of GL26 literally (line 178, "where two concentric regular (d + 1)-gons, d ≥ 1, form a pinwheel") would admit two squares about 0 of circumradii 1 and 2. The source defines a pinwheel as the vertices of one regular (d + 1)-gon together with their image under a rotation about its centre (GL26 lines 80–82), and its abstract says "concyclic". The two polygons therefore share their circumradius as well as their centre. No statement of the roadmap uses the notion. Replacing "concentric" by "concyclic" is enough; the squares of radii 1 and 2 are then excluded.

## C02 — A Check of 1.8 uses the rectangle of 1.5, which the needs line of 1.8 does not list

The first Check of 1.8 (line 335) says that a non-square rectangle is cyclic, citing 1.5, where the four vertices are placed on a circle. The needs line (line 322) names §§1.4, 1.6 and 1.7 only, and none of these needs 1.5, so the order of work read from the needs lines omits this edge. Section 1.5 is earlier and needs no section of the roadmap, so adding it creates no cycle: "§§1.4–1.7", with 1.5 added for 1.8 in the Dependencies paragraph of Layer 1.

## N01 — A conjunction is missing in the *Boundary polygon* bullet of 1.6

Line 267 reads "It is simple (…), its boundary (…) is the frontier of K"; "and its boundary" is meant.

## N02 — The manifest entry for JM20 lists a locator that the README does not use

`sources.toml` gives "Corollary 13.5" beside Theorem 13.4 and Conjecture 13.6; the README cites only the last two.

## Verified sound

Counts: 32 of 32 Lean declarations read with their contexts; 37 of 37 numbered sections read in full with their Checks; locators opened in 17 of the 18 cited works; 12 supplier citations on needs lines opened, and 6 comparison citations in prose; all 119 names of the two library contracts searched at the pins.

### Lean declarations

There is no `variable` or `include` line, so every binder stands in the signature.

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| `hypocycloidMap`, `hypocycloid`, `hypocycloidRegion` | n = 3, 4; ω³ = 1 | integer exponent 1 − n; Φ₃(ω) = 3ω/2; (3/4)Φ₄(e^{it}) = cos³t + i sin³t | match 1.9 | none |
| `hypocycloidMap_injOn` | z = 1.3 + 0.4i, w = −0.9 + 1.1i, n = 3, 4, 7; n = 2 | (Φ(z) − Φ(w))/(z − w) and 1 − mean differ by less than 2·10⁻¹⁶; for n = 2, Φ(i) = Φ(−i) = 0, so 3 ≤ n is needed | true | none |
| `hypocycloid_isJordanCurve`, `hypocycloidRegion_eq_filledHull` | n = 3 | the pinned filled hull is {x : component of x in Kᶜ bounded} and contains K; Φ({abs z > 1}) is the unbounded component; modulus above 1/2 there | true | none |
| `OrientedCircle` with its three constructors, `interior`, `bend`, `circle`, `IsTangentDisjoint` | Im z < 0 and Im z > 1; one line with both orientations; discs at 0 and 3 of radii 1 and 2 | one common point ∞; infinitely many, so not tangent; one point 1, bends 1 and 1/2 | match 5.1 | none |
| `descartesForm`, `IsDescartesQuadruple` | (−1,2,2,3); (1,1,1,1); 0 | 36 − 36 = 0; 16 − 8 = 8; sum 0, excluded | match 5.2 | none |
| `IsDescartesConfiguration`, `bendQuadruple`, `isDescartesQuadruple_bendQuadruple` | the disc and strip configurations; the reversed one | sums 6 and 2; reversed interiors meet, so it is excluded | true | none |
| `IsDescartesSwap`, `apollonianReflection`, `apollonianGenerator`, `apollonianGroup` | S₁, S₄ on (−1,2,2,3) | (15,2,2,3); S₄ fixes the bends although the circle moves from 2i/3 to −2i/3, so the condition must be on circles, as it is | match 5.4, 5.5 | none |
| `descartesForm_mulVec_of_mem_apollonianGroup`, `isDescartesQuadruple_mulVec_of_mem_apollonianGroup` | S₁ | 22² = 484 = 2·242; sums 6·22 = 132 = 2·49 + 2·17 | true | none |
| `bendQuadruple_reachable_eq_orbit` | orbit of (−1,2,2,3) up to 200 | next largest entry is 6; (2,−1,2,3) is not reached on either side | true | none |
| `rigidityMatrix`, `IsGenericPlacement`, `linearIndepOn_rigidityMatrix_iff` | K₂ at (0, 1); d = 0; V empty | [−1, 1]; no columns, so only F = ∅ on both sides; both sides true | true | none |
| `linearIndepOn_rigidityMatrix_one_iff` | C₄; path at (0, 0, 1) | rank 3 < 4 and not a forest; a dependent forest, so injectivity is needed | true | none |
| `periodCell`, `IsPeriodicCharge`, `ionicEnergy`, `ionicEnergy_mul_period` | ε = (−1)ˣ on ℤ, N = 2 and 4 | square sums 2 and 4; the inner sum is N-periodic in y, so K_{kN} gives k^d copies | true; the equality of `tsum`s would hold without the summability hypothesis, which is kept because 7.2 defines the energy only under it | none |
| `ionicEnergy_eq_integral` | p = 1/r; ε = 0; d = 0 | −π²/6 = −1.64493 and the integral −1.64477 up to its cut-off at 20; 0 = 0 twice; for ε ≠ 0 and d ≥ 1, ν({0}) = 0, so the value at s = 0 is not seen | true | none |

### README sections

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 1.1–1.3 | (0,0),(2,0),(1,3); (0,0),(1,0),(−1,1); sides 2,3,4; right isosceles | legs √10 > 2; 3π/4; 13 < 16; √2 > 1 | holds | none |
| 1.4, 1.5 | n = 2, 3, 6; a = 2, b = 1; diag(2,1) | sides 2r, r√3, r; half-diagonal √5/2; rhombus (±2,0),(0,±1) | holds | C01 |
| 1.6–1.8 | (1,1) in the triangle; rhombus; kite | 1/2 < 1 < 3/2 at x = 1; distance 2/√5; sides 1, √3, √3, 1 | holds | C02 |
| 1.9, 1.10 | rolling form; x²/4 + y²/3 = 1 | (n−1)r e^{it} + r e^{−i(n−1)t} = (n−1)rΦ_n(e^{it}); c = 1, e = 1/2 | holds | none |
| 2.1 | {0,1} + 4ℤ with {0,2}; {0,1,3} | each residue mod 4 once; translates by −1, 1, 2 meet the tile at 0, 1, 3 | holds | none |
| 2.2 | 2ℤ ∪ (5+6ℤ); ℕ; ℤ × {0}; finite group | period 6; bounded below; moved by (0,m); H = {0} | holds | none |
| 2.3 | {0,1}²; {0,1/2} ⊆ ℚ; [0,1)ᵈ; F = ∅ | 2ℤ²; no periodic tiling set; ℤᵈ; ∅ does not tile | holds | none |
| 3.1–3.4 | triangle; Q = ∅; hexagon; tromino; brick | no centre; empty sum; Gram [[3,3/2],[3/2,3]]; cells 0, 1, 2 mod 3; 2ℤ × ℤ | holds | none |
| 3.5 | hexagon + [0, s] | area 3√3/2 + s√3 = covolume √3(3/2 + s) | holds | none |
| 4.1 | ⋃[4^k, 2·4^k); open ball in ℤ | (4/3)/4 = 1/3 and (4/3)/8 = 1/6; 2⌈R⌉ − 1 | holds | none |
| 4.2 | circles of radius 2^(2^k); [0,k] × [0,1]; [−k,k] | R^{3/2}·R^{1/2}/π = R²/π pairs, over πR² gives 1/π²; ratio ≥ 1; 2r/k | holds | none |
| 4.3 | cL; R = 1/2, 1/4, 1/8 | factor c^{−2d} on both sides; 1, 2, 4 | holds | none |
| 4.4, 4.5 | ℤ + U mixed with 2ℤ + 2U; m = 0 cosets | 5/8 − 9/16 = 1/16 = (1/4)²; μ({0}) = 0, not stealthy | holds | none |
| 5.1–5.3 | 1/z at 1 + i; swap roots; first Check | (1 − i)/2; root sum 2t, so the sums multiply to 2t² + 2(b²+c²+d²); 5/6 = 1/2 + 1/3 | holds | none |
| 5.4 | strip swap; P₁, P₂ | bend 4 at 1 + 7i/4, distance 5/4 to i; traces 2, 2, −2; P₁ fixes −i and P₂ fixes 0, both tangency points of the packing | holds | none |
| 5.5, 5.6 | curvatures of (−1,2,2,3) up to 30 | multiplicities 1; 2, 2; 4, 4, 4; 2 (at 15); 4, 4, 4, 4, 4, as printed | holds | none |
| 5.7 | orbits mod 24; curvatures up to 60 | 40 quadruples and the 8 residues, none missing; (−3,5,8,8): 0, 5, 8, 12, 20, 21, missing 24, 36, 60 | holds | none |
| 6.1–6.3 | K₃; K₂; [[1,0],[0,1],[1,1]] | (1,2,1), then (4,8,4); kernel the translations; rank 2 | holds | none |
| 6.4, 6.5 | K₄; C₄; K₂ in ℝ³; n = d, d − 1 | 5; 4 < 5; 1 ≠ 0; (d choose 2), and one less than the true rank | holds | none |
| 7.1 | rock salt; N = 1; N = 4 | 0 and 4; 0 ≠ 1; 0 and 4 | holds | none |
| 7.2 | 1/r; 1/(r+1) | −π²/6, absolute sum π²/3; π/sinh π − 1 = −0.72797 | holds | none |

### Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.6 | MathematicalBilliards §7.1 | yes, main | yes | over ℂ; a simple polygon gives h = 0 |
| 1.9 | ConformalMapping §5.3 | yes, completed | yes | bounded component is the filled hull minus the curve |
| 1.10 | EllipticIntegrals §8.1 | yes, main | yes | same curve and modulus |
| 3.2 | LatticePackingsAndPerfectForms §3.1 | yes, main | yes | used in a Check |
| 3.3 | LatticePackingsAndPerfectForms §3.1 | yes, main | yes | `voronoiCell A` in coordinates |
| 4.1 | SpatialPointProcessFoundations §1.1 | yes, main | yes | point measures and counts |
| 4.2 | SpatialPointProcessFoundations §1.2 | yes, main | yes | vague topology |
| 4.3 | ThetaSeries §1.1 | yes, main | yes | same Fourier sign and covolume factor |
| 6.3 | GradedPosetsAndGeometricLattices §2.4 | yes, open head | yes | finite type, division ring, uniqueness, rank |
| 6.4 | TuttePolynomialAndArrangements §4.1 | yes, main | yes | `IsGraphicMatroid` |
| 6.5 | TuttePolynomialAndArrangements §4.1 | yes, main | yes | r(A) + c(A) = n |
| 7.2 | SpecialFunctionsTheta §1.1 | yes, main | yes | θ₄ bilateral series, q = exp(iπτ) |

The comparisons with BodiesOfConstantWidth, CombinatorialConvexPolytopes, SwitchingGamesForestCountsAndBracedGrids, KleinianGroups, RulerAndCompassConstructions (§2.2) and AlmostPeriodicityAndBohrSets (Layer 8) point to text that exists.

Ownership: a search by object of main, the open roadmaps and the packages in this checkout found no other owner of the packings, parallelohedra, aperiodic tiles, hyperuniformity, autocorrelation, rigidity matroids, hypocycloids, bicentric polygons or ionic charges. The one planned supplier statement, the convex polygon, is 1.6 here, and `additions.json` adds nothing to another roadmap.

Headlines: the four groups of the README's summary (generic rigidity, Descartes configurations, hypocycloids, ionic crystals) are all stated in Lean, and the module docstring says so. No theorem is a one-step consequence of the library, and every definition is used by a headline. There is no `sorry` in a definition, no `set_option` and no `lemma`.

Dependency check:

```text
depcheck: 74 roadmaps, 263 edges, 0 problem(s)
```

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GradedPosetsAndGeometricLattices (#6060 at 2b09c67)
sections: 0 finding(s) against 5294bb4cf48a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Filed text: 32 sections compared; departures: none

The filed "weakly periodic" set is 2.2(b) under GT24's name, one-periodic, and both filed Checks are kept. The filed scope of an aperiodic tile, a finite subset of a discrete abelian group, is restored in 2.3.

Source independence: 20 passages compared with 17 sources, none copied; a search for shared word runs with all 17 readable sources found at most 9 words, a list of variables, and at most 8 words of prose (GT24, GJKV25); largest share HKRS24, 10 of 84 citations; contents compared with HKRS24: independent

Research link: Layers 2, 5, 6 and 7 define the notions in which Greenfeld–Tao (2024), Haag–Kertzer–Rickards–Stange (2024), Garamvölgyi–Jordán–Király–Villányi (2025) and Bétermin–Faulhuber–Steinerberger (2026) state their results; rests on GT24 §1.1, HKRS24 §1, GJKV25 §2.1 and BFS26 Appendix A.4, all read.

Scope: mainstream mathematics — HKRS24 and GT24, Ann. of Math. 200 (2024); GJKV25, Forum Math. Pi 13 (2025); BFS26, Forum Math. Pi 14 (2026); McM26, Invent. Math. 244 (2026), all five verified in Crossref records. Descartes' theorem: LMW02, Amer. Math. Monthly 109 (2002), as the manifest gives it.

## Not verifiable

- McM26: paywalled and recorded as uncertified. Its use of the hypocycloid was not checked; the mathematics of 1.9 was, and does not depend on it.
- AKKV25, Definition 2.8(2): the displayed limit is unreadable in the extracted text, so I could not confirm that the source removes the point 0 as 4.4 does. BH24, Definition 3.1 with Proposition 2.5 supports that reading for ergodic processes.
- EllipsoidalFiguresOfEquilibrium (Conventions), named in 1.10: no text is available. The eccentricity computed in that Check is right on its own.
- The theorems of GLMWY05 on the gasket and its limit set were compared with their statements, not re-proved.
- Page numbers were compared with the arXiv versions named in the References, not with the journals.
- No Lean was run in this pass; the elaborated types recorded for this head were used.

## Source issues

- **Misprint** in GLMWY03 at the proof of Lemma 3.1(i), p. 14: the source says (a − b)² + (c − d)² equals (a + b)(c + d); it should be 2(a + b)(c + d), since (−1, 2, 2, 3) gives 10 against 5; affects nothing.
- **Error** in AKKV25 at Definition 2.8(1), p. 7: the source says the mean square of the count ratio minus the density tends to 0; it should be that mean times the volume of the ball; affects nothing.
- **Misprint** in GT24 at §1.1, p. 2: the source says the translates of the measurable tile run over all of ℝᵈ; it should be over Λ; affects nothing.
- **Misprint** in GT24 at §1.1, p. 2: the source says Λ is a tiling set of ℝᵈ by Λ; it should be by Σ; affects nothing.
- **Misprint** in GLMWY05 at Appendix B, relations after equation (8.3), p. 37: the source says p₁⁻¹p₂ equals −P₁⁻²; it should be p₁p₂⁻¹ equals −P₁⁻²; affects nothing.

## For the human reviewers

- McM26, the only source cited for the hypocycloid of 1.9 (README, line 350), is paywalled and was not read; wording and arrangement of 1.9 were not compared with it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "b4c0743dc6211277072449202abad3eb17c93ab2", "job": "RT-DiscreteAndEuclideanGeometryDictionary~2b", "model": "claude-opus-5-6", "supplier_gaps": "add", "worker": "chris-x26"} -->
