<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42017#issuecomment-7937447760 -->
Red team round 2 pass a (claude) of b4c0743

Verdict: accepted

**Source independence:** 25 passages compared with 16 sources, none shared; the README and docstrings also searched for common word runs with all 17 readable sources, the longest run of prose being 8 words (GT24, Gar25); largest share HKRS24, 10 of 84 locator mentions; contents compared with HKRS24: independent (its sections on residue classes, quadratic and quartic obstructions and computations match no layer). McM26 was not read.

**Research link:** the definitions are those in which Greenfeld–Tao (2024), Garber (2025), Haag–Kertzer–Rickards–Stange (2024), Garamvölgyi–Jordán–Király–Villányi (2025) and Bétermin–Faulhuber–Steinerberger (2026) state their results. This rests on the README's consumer table and on the passages of those papers read here.

**Scope:** mainstream mathematics — GJKV25, Forum Math. Pi 13 (2025); BFS26, Forum Math. Pi 14 (2026); LMW02, Amer. Math. Monthly 109 (2002); HKRS24 and GT24, Ann. of Math. 200 (2024); Gar25, Invent. Math. 240 (2025); McM26, Invent. Math. 244 (2026). Venues read in Crossref records.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** No finding; two small corrections, neither blocking. The three findings of the first round are repaired and the repairs introduce no false statement. No stated theorem, definition or Check was found false.

## Earlier findings at this head

| earlier remark | state | the passage now | witness |
|---|---|---|---|
| pass a F01, pass b F02: the positivity of the bend sum in 5.3 had no source and no route | repaired | "Two disc exteriors both contain ∞, so at most one C_i is an exterior … the sum is at least 3/R − 1/R > 0", then the half-plane case (5.3, *Descartes circle theorem*) | LMW02, Theorem 1.1 and the p. 2 remark are now cited for the relation only. An exterior meets every half-plane, so the other three are discs of radius at most R. Two disjoint half-planes have opposite normals, so three cannot be pairwise disjoint. 5,000 random Möbius images of the (−1, 2, 2, 3) configuration: no sum ≤ 0, least sum/max bend 1.464, relation holding to 2e−12 |
| pass b F01: 2.3 made [0, 1) aperiodic by one definition and not by the other | repaired | "A finite subset F of an abelian group G, taken as a discrete group, is an aperiodic tile if …" and "A finite set is a null set, so no set falls under both definitions" (2.3) | [0, 1) is infinite, so only the measurable form applies, and ℤ is a periodic point set. The new Check on {0, 1/2} ⊆ ℚ holds: every point is covered once, and ∅ and ℚ are the only periodic subsets |
| pass a C01: the comparison in 1.10 with EllipsoidalFiguresOfEquilibrium | not changed, settled | "in EllipsoidalFiguresOfEquilibrium (Conventions)" (1.10, last Check) | The filed text names that comparison, and nothing uses it as a supplier. The reason given for keeping it is right |
| pass a C02: lines in the *Congruence* argument | repaired | "a circle of radius r tangent to a line has its centre at distance r from it, and two lines of a configuration are parallel" (5.3) | LMW02, Theorem 3.1, p. 7 includes hyperplanes and reflections (LMW02 lines 581–598) |
| pass a N01–N03 | repaired | the implied condition is explained in 5.3; the redundant translation in 2.1 is gone; the unused manifest locators are gone | three half-planes argument as above; 2ℤ ⊕ {1, 2} = ℤ |
| pass b C01–C04 | repaired | "for a finite nonempty tile" (2.1); "For P = ℂ, and for another plane after an affine isometry" (1.6); "discrete Fourier quasicrystals" (4.5); "writes Q_D with the opposite sign" (5.2) | MathematicalBilliards §7.1 is over ℂ; AKKV25 line 337; GLMWY03 line 1211 |
| pass b N01, N02 | repaired | Dependencies paragraphs of Layers 1, 3, 4, 5 and 6; the half-open cube Check in 2.3 | each paragraph compared with the needs lines of its layer |

## C01 — The sentence in 2.3 on the existence of aperiodic tiles is cited to a section of GT24 that does not contain that theorem

A reader who follows the reference looking for the theorem finds only the conjecture and the cases where it is known. The last sentence of the definition in 2.3 (README lines 521–522) says that the existence of aperiodic tiles in some groups is a theorem and cites GT24, §1.1, pp. 1–2. Those pages define aperiodicity and state Conjectures 1.2 and 1.3. The existence is Theorem 1.4, p. 3, for ℤ² × G₀ with G₀ a finite abelian group (GT24 lines 110–113). Corollaries 1.6 and 1.7 on the same page give ℤᵈ and ℝᵈ for large d.

Replacing the citation by "(GT24, Theorem 1.4, p. 3, and Corollaries 1.6 and 1.7)" is enough. The definition itself keeps its reference to §1.1, for instance after its first sentence. The locator recorded for GT24 in `sources.toml` would gain the same numbers.

## C02 — The period statement in Lean holds without its summability hypothesis

An implementer of `ionicEnergy_mul_period` (`Suggested.lean`, lines 277–283) is handed `hsum` and will find no use for it. For ε of period N, the translation x ↦ x + Nz maps {x ≠ y} bijectively onto {x ≠ y + Nz} and preserves every term. A `tsum` is unchanged by such a bijection whether or not it converges, so the inner sum is N-periodic in y in every case. For example, take L = ℤ, ε(x) = (−1)^x and p = 1: no inner sum converges, every `tsum` is 0, and both sides are 0.

The statement is true as it stands, and the README asks for convergence because the energy has its meaning only then. You could drop `hsum` from this theorem, or keep it and say in the docstring that it is there for meaning and not for the proof. `ionicEnergy_eq_integral` does need its own hypothesis, for Tonelli.

## Verified sound

Counts:

- 32 of 32 Lean declarations read with their elaborated types (21 definitions, 11 theorems). No section has a `variable` or `include` line, and no binder is lost.
- 37 of 37 numbered README sections read, with their API bullets and Checks.
- About 45 locators opened in the 17 readable sources.
- 12 supplier citations on needs lines tabulated below, and the comparison citations in prose.
- 119 library names in the two library contracts searched at the pins. All are present; `Summable` and `HasCompactSupport` are the additive forms generated from `Multipliable` and `HasCompactMulSupport`.

### Computed pass: README

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| Conventions | (1,0),(0,0),(−1,1); 2ℤ | 3π/4; dual (1/2)ℤ, covolume 2 | holds | none |
| 1.1 | (0,0),(2,0),(1,3); 3-4-5 | √10 = √10; three distinct sides | holds | none |
| 1.2 | (0,0),(1,0),(−1,1); 2,3,4 | 3π/4 > π/2; 13 < 16 | holds | none |
| 1.3 | right isosceles; legs √10, base 2; θ = π/3 | √2 > 1; 2 < √10; b² = ℓ² | holds | none |
| 1.4 | n = 2, 3, 6; w = 0 | sides 2r, r√3, r; radius 0 is excluded | holds | none |
| 1.5 | a = 2, b = 1; diag(2,1) | area 2, half-diagonal √5/2; image has diagonals 4 and 2 | holds | none |
| 1.6 | (0,0),(2,1),(0,2),(1,1) | at x = 1 the hull is 1/2 ≤ y ≤ 3/2, so (1,1) is interior | holds | none |
| 1.7 | 3-4-5; rhombus; 1 × 2 | inradius 1; distance 2/√5; 2 ≠ 4 | holds | none |
| 1.8 | kite; hexagon | (0, 2 − √3) at distance 0.633975 from all four sides; √3/2 | holds | none |
| 1.9 | n = 3, 4, 5, 7 at two points outside the disc | difference quotient minus (1 − mean) below 1e−15; cusp moduli 3/2, 4/3, 5/4, 7/6 = n/(n−1) | holds | none |
| 1.10 | a = 2, b = √3 | c = 1, e = 1/2 = 2/4 | holds | none |
| 2.1 | {0,1,3}; {0,1} + 4ℤ with {0,2}; F + 1 | the translates by −1, 1, 2 meet {0,1,3} at 0, 1, 3; each residue mod 4 once; 2ℤ + {1,2} = ℤ | holds | none |
| 2.2 | 2ℤ ∪ (5+6ℤ); ℕ; ℤ × {0} | residues 0,2,4,5 mod 6; bounded below; (0,m) moves the origin out | holds | none |
| 2.3 | {0,1/2} ⊆ ℚ; [0,1)ᵈ; shifted rows; F = ∅ | covering number 1 at each sampled point; ℤᵈ is periodic; s changes at k = 0; ∅ tiles nothing | holds | C01 (locator) |
| 3.1 | [−1,1]²; triangle; Q = ∅ | centres ±e₁, ±e₂; a point reflection fixes a vertex; the sum is ∅ | holds | none |
| 3.2 | hexagon; tromino | area 3√3/2 = covolume; cells take the values 0, 1, 2 mod 3 | holds | none |
| 3.3 | hexagonal lattice | Gram entries 3 and 3/2; bisectors at √3/2 = apothem | holds | none |
| 3.4 | [−1,1]²; brick; d = 1 | 2ℤ²; 2ℤ × ℤ; [−1,1] gives 2ℤ | holds | none |
| 3.5 | hexagon + [0,s], s = 1/2, 2 | area = covolume: 3.4641 and 6.0622 | holds | none |
| 4.1 | ⋃[4^k,2·4^k), k = 8; ℕ | 0.33333 and 0.16667; 1/2 | holds | none |
| 4.2 | [−k,k], r = 1; circle at R = 256, 65536; shells, d = 3 | ratios 0.2, 0.02; pairs/(πR²) = 0.0995, 0.1007 against 1/π² = 0.1013; 0.6, 0.06, 0.006 | holds | none |
| 4.3 | cΛ; ℤ at R = 1/2, 1/4, 1/8 and just above 1 | c⁻ᵈ twice gives c⁻²ᵈ; 1, 2, 4; supremum 3/2 | holds | none |
| 4.4 | mixture of ℤ + U and 2ℤ + 2U | 1/2 + 1/8 = 5/8; 5/8 − 9/16 = 1/16 = variance of the intensities 1, 1/2 | holds | none |
| 4.5 | 2ℤ ∪ (2ℤ+1); m = 0 | weight 4/4 = 1 at integers, 0 at half-integers; μ = 0, not stealthy | holds | none |
| 5.1 | \|z\| = 1 with \|z−3\| = 2; 1/z on \|z−1\| = 1 | 3 = 1 + 2; 1/(1+i) = (1−i)/2 | holds | none |
| 5.2 | swaps of (−1,2,2,3), (0,0,1,1), (−3,5,8,8) | product of the two sums = 2t² + 2Σ: 132 = 132, 12 = 12, 1188 = 1188 | holds | none |
| 5.3 | first Check; strip; 5,000 Möbius images | 5/6 = 1/2 + 1/3; bends 0,0,1,1; no failure | holds | none |
| 5.4 | swaps; P₁, P₂ | 15, 6, 6, 3; centre 1 + 7i/4 at distance 5/4 = 1 + 1/4; traces 2, 2, −2 | holds | none |
| 5.5 | S₁, S₄ on (−1,2,2,3) | (15,2,2,3); fixed | holds | none |
| 5.6 | curvatures of (−1,2,2,3) up to 30 | −1¹, 2², 3², 6⁴, 11⁴, 14⁴, 15², 18⁴, 23⁴, 26⁴, 27⁴, 30⁴ (multiplicities as exponents) | holds | none |
| 5.7 | (−1,2,2,3), (−3,5,8,8) up to 60 | 40 quadruples mod 24; residues as printed; missing: none, and 24, 36, 60 | holds | none |
| 6.1 | K₃ and its double | (1,2,1); (4,8,4) | holds | none |
| 6.2 | K₂ in ℝ¹; K₃ in ℝ² | [−1, 1]; rank 3 = 6 − 3 | holds | none |
| 6.3 | [[1,0],[0,1],[1,1]]; zero row | rank 2 with independent pairs; a loop | holds | none |
| 6.4 | K₄, C₄; path at 0,0,1 | 5; 3; rank 1 < 2 | holds | none |
| 6.5 | exact ranks of K_n, d ≤ 4, n up to d + 3 | equal to dn − (d+1 choose 2) for n ≥ d, one more at n = d − 1; C₄: 4 < 5 | holds | none |
| 7.1 | rock salt; N = 1; N = 4 | sums 0 and 4; 0 ≠ 1; 0 and 4 | holds | none |
| 7.2 | t = 0.7 on ℤ and ℤ²; 1/r; 1/(r+1) with N = 4 | −0.875196; −0.984424 = θ₄² − 1; −1.644934 = −π²/6; −0.727971 = π/sinh π − 1 | holds | C02 (Lean) |

### Computed pass: `Suggested.lean`

| declarations | section, context | instances and values | result |
|---|---|---|---|
| `hypocycloidMap`, `hypocycloid`, `hypocycloidRegion` | 1.9; explicit n | n = 3, z = 1: 3/2; the exponent 1 − n is an integer, so there is no truncated subtraction | match |
| `hypocycloidMap_injOn`, `hypocycloid_isJordanCurve`, `hypocycloidRegion_eq_filledHull` | 1.9; 3 ≤ n | n = 2 fails, since i and −i both go to 0; the pinned filled hull contains the curve, and the image of \|z\| > 1 is the unbounded component | true |
| `OrientedCircle`, `interior`, `bend`, `circle`, `IsTangentDisjoint` | 5.1 | Im z < 0 and Im z > 1 meet only at ∞; one line with both orientations has infinitely many common points and is excluded | match |
| `descartesForm`, `IsDescartesQuadruple`, `IsDescartesConfiguration`, `bendQuadruple` | 5.2, 5.3 | 36 − 36 = 0; (1,1,1,1) gives 8; (0,0,0,0) is excluded | match |
| `isDescartesQuadruple_bendQuadruple` | 5.3 | sums 6 and 2 on the two Checks | true |
| `IsDescartesSwap`, `apollonianReflection`, `apollonianGenerator`, `apollonianGroup` | 5.4, 5.5 | S₄ fixes the bends of (−1,2,2,3) while the circle moves, so the condition D′ i ≠ D i is rightly on circles | match |
| `descartesForm_mulVec_of_mem_apollonianGroup`, `isDescartesQuadruple_mulVec_of_mem_apollonianGroup` | 5.5; real vectors | 22² = 484 = 2 · 242 | true |
| `bendQuadruple_reachable_eq_orbit` | 5.5 | each generator is one swap in place; the identity is the empty chain | true |
| `rigidityMatrix`, `IsGenericPlacement` | 6.2, 6.4 | K₂ at 0, 1: [−1, 1] | match |
| `linearIndepOn_rigidityMatrix_iff` | 6.4; `Finite V` present | d = 0: both sides say F = ∅ | true |
| `linearIndepOn_rigidityMatrix_one_iff` | 6.4; p injective | the path at 0,0,1 shows injectivity is needed | true |
| `periodCell`, `IsPeriodicCharge`, `ionicEnergy` | 7.1, 7.2 | Nᵈ points; the diagonal is left out by the subtype | match |
| `ionicEnergy_mul_period` | 7.2; 0 < N, 0 < k | N = 2 and 4 agree; p = 1 gives 0 = 0 | true; C02 |
| `ionicEnergy_eq_integral` | 7.2; pinned `RepresentsLaplaceOnIoi` includes integrability at every t > 0 | 1/r: −π²/6 on both sides; for ε ≠ 0 and d ≥ 1 the hypothesis forces ν({0}) = 0; d = 0 gives 0 = 0 | true |

Headlines and padding: the four groups of headline theorems in the README's summary are all stated. None follows from one library lemma or one tactic, and every definition is used by a headline. There is no `sorry` in a definition, no `set_option` and no `lemma`.

### Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.6 | MathematicalBilliards §7.1 | yes, main | yes | over ℂ, as 1.6 now says |
| 1.9 | ConformalMapping §5.3 | yes, completed | yes | bounded component is the filled hull minus the curve |
| 1.10 | EllipticIntegrals §8.1 | yes, main | yes | 0 < a, b² ≤ a², same modulus |
| 3.2 | LatticePackingsAndPerfectForms §3.1 | yes, main | yes | used in a Check |
| 3.3 | LatticePackingsAndPerfectForms §3.1 | yes, main | yes | `voronoiCell A` in coordinates |
| 4.1 | SpatialPointProcessFoundations §1.1 | yes, main | yes | point measures and counts |
| 4.2 | SpatialPointProcessFoundations §1.2 | yes, main | yes | vague topology |
| 4.3 | ThetaSeries §1.1 | yes, main | yes | same Fourier sign and covolume factor |
| 6.3 | GradedPosetsAndGeometricLattices §2.4 | yes, open head | yes | finite type, division ring, uniqueness, rank |
| 6.4 | TuttePolynomialAndArrangements §4.1 | yes, main | yes | independent means acyclic |
| 6.5 | TuttePolynomialAndArrangements §4.1 | yes, main | yes | r(A) + c(A) = n |
| 7.2 | SpecialFunctionsTheta §1.1 | yes, main | yes | θ₄ as the bilateral series |

Comparison citations opened and as described: CombinatorialConvexPolytopes (Conventions and §2.4; it defines no central symmetry), SwitchingGamesForestCountsAndBracedGrids (§4.0), BodiesOfConstantWidth (Conventions), KleinianGroups §0.1, RulerAndCompassConstructions §2.2 and AlmostPeriodicityAndBohrSets (Layer 8). The limit sets in the pinned Tau Ceti are for subgroups of PSL(2, ℝ) in the real circle, so the sentence in 5.4 that Möbius groups of ℂ̂ have no such carrier is right.

Ownership: a search by object through main, the completed roadmaps, the open heads and the pins found no other owner of packings, parallelohedra, tilings, diffraction, hyperuniformity, rigidity matrices, hypocycloids, bicentric polygons or ionic crystals. The change stays within the roadmap's folder. Its one planned supplier statement, the convex polygon, is 1.6 here.

Dependency check:

```text
depcheck: 74 roadmaps, 263 edges, 0 problem(s)
```

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GradedPosetsAndGeometricLattices (#6060 at 2b09c67)
sections: 0 finding(s) against f3a0405a4663 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Filed text: 32 sections compared; departures: none

The aperiodic tile of 2.3 has the filed scope again. The filed "weakly periodic" set is 2.2(b) under GT24's name, one-periodic; both filed Checks on it are carried. The rows corrected: F03 (4.5) and corrected: F04 (1.4) are right.

Source independence: 25 passages compared with 16 sources, none shared; the README and docstrings also searched for common word runs with all 17 readable sources, the longest run of prose being 8 words (GT24, Gar25); largest share HKRS24, 10 of 84 locator mentions; contents compared with HKRS24: independent (its sections on residue classes, quadratic and quartic obstructions and computations match no layer). McM26 was not read.

Research link: the definitions are those in which Greenfeld–Tao (2024), Garber (2025), Haag–Kertzer–Rickards–Stange (2024), Garamvölgyi–Jordán–Király–Villányi (2025) and Bétermin–Faulhuber–Steinerberger (2026) state their results. This rests on the README's consumer table and on the passages of those papers read here.

Scope: mainstream mathematics — GJKV25, Forum Math. Pi 13 (2025); BFS26, Forum Math. Pi 14 (2026); LMW02, Amer. Math. Monthly 109 (2002); HKRS24 and GT24, Ann. of Math. 200 (2024); Gar25, Invent. Math. 240 (2025); McM26, Invent. Math. 244 (2026). Venues read in Crossref records.

## Not verifiable

- McM26: paywalled and recorded as uncertified, so its use of the hypocycloid was not read. The mathematics of 1.9 was checked directly and does not depend on it.
- AKKV25, Definition 2.8(2), p. 7: the displayed spectral limit is unreadable in the extraction, so whether it removes the point 0 as 4.4 does was not confirmed. BH24, Definition 3.1 with Proposition 2.5 supports that reading for ergodic processes.
- EllipsoidalFiguresOfEquilibrium (Conventions), compared in 1.10: no text is available. The computation in that Check is right on its own.
- The theorems cited from GLMWY05 in 5.4 were compared with their statements and not proved again.
- Page numbers were compared with the arXiv versions, not with the journals.
- No Lean was run; the elaborated types supplied for this head were read.

## Source issues

- **Misprint** in GLMWY03 at the proof of Lemma 3.1(i), p. 14: the source says (a − b)² + (c − d)² equals (a + b)(c + d); it should be 2(a + b)(c + d), as (−1, 2, 2, 3) shows with 10 on the left; affects nothing.
- **Misprint** in GT24 at §1.1, p. 2, measurable tilings: the source says the translates run over all of ℝᵈ, and that Λ tiles by Λ; it should be translates over Λ, and tiling by Σ; affects nothing.
- **Error** in AKKV25 at Definition 2.8(1), p. 7: the source says the mean square deviation of the count ratio tending to 0 is hyperuniformity; it should be that quantity multiplied by the volume; affects nothing.
- **Misprint** in GLMWY05 at Appendix B, relations after equation (8.3), p. 37: the source says p₁⁻¹p₂ equals −P₁⁻²; it should be p₁p₂⁻¹; affects nothing.

## For the human reviewers

- McM26, the only source cited for the hypocycloid of 1.9, is paywalled and was not read; the wording and arrangement of 1.9 were not compared with it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "b4c0743dc6211277072449202abad3eb17c93ab2", "job": "RT-DiscreteAndEuclideanGeometryDictionary~2a", "model": "claude-opus-5-6", "supplier_gaps": "add", "worker": "chris-x26"} -->
