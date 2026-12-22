<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42017#issuecomment-7934493512 -->
Red team round 1 pass b (claude) of 5bec7d1

Verdict: needs_changes

**Source independence:** 23 passages compared with 13 sources, none shared beyond standard phrases and formulas; the README and docstrings were also searched for common word runs with all 17 readable sources, the longest being 9 words, a list of variables; largest share HKRS24, 10 of 82 citations; contents compared with HKRS24: independent

**Research link:** Layers 1–7 give the definitions in which Greenfeld–Tao (2024), Garber (2025), Alon–Kummer–Kurasov–Vinzant (2025), Haag–Kertzer–Rickards–Stange (2024) and Garamvölgyi–Jordán–Király–Villányi (2025) state their main theorems; rests on the README's consumer table and on the texts of those papers.

**Scope:** mainstream mathematics — notions from Ann. of Math. 191 and 200, Invent. Math. 239, 240 and 244, Duke Math. J. 175 and Forum Math. Pi 13 and 14 (2020–2026), venues verified from DOI registration records; the Descartes theorem is classical (Amer. Math. Monthly 109, 2002, as the README gives it).

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The first definition of 2.3 makes the half-open interval [0, 1) an aperiodic tile, and the second says it is not

   A reader who applies 2.3 to a tile of ℝᵈ gets contradictory answers, so the term is not well defined
   where the roadmap itself uses it. The first sentence of 2.3 (line 514) defines an aperiodic tile for
   an arbitrary subset F of an arbitrary abelian group G, with periodicity in the sense 2.2(a),
   invariance under a subgroup of finite index. Take G = ℝ and F = [0, 1). The third Check of 2.1 says
   that ℤ ⊕ [0, 1) = ℝ exactly, in form (a) for the group ℝ. The bullet *Why (d)* of 2.2 says that the
   only subsets of ℝ periodic in the sense (a) are ∅ and ℝ, and neither tiles ℝ by [0, 1): the first
   covers nothing, and with the second every point is covered infinitely often. So [0, 1) is an aperiodic
   tile by the first sentence. By the later sentence on measurable Σ ⊆ ℝᵈ it is not one, since it tiles
   with the periodic point set ℤ. The same happens for [0, 1)ᵈ in every dimension d ≥ 1.

   The filed text (Layer 2, "Aperiodic tile", board issue 41460) does not have this problem: its tile is
   a finite subset of a discrete abelian group, or a measurable subset of ℝᵈ up to null sets. GT24, §1.1,
   p. 1 likewise takes G discrete (GT24 line 33). The widening is a departure from the filed statement as
   well as the cause of the contradiction.

   Smallest repair, in the first two sentences of 2.3: "A finite subset F of a discrete abelian group G
   is an aperiodic tile if A ⊕ F = G for some A ⊆ G (2.1(a)) and no A with A ⊕ F = G is periodic
   (2.2(a)). GT24 takes G finitely generated in the periodic tiling conjecture." Tested on the instance:
   [0, 1) is infinite, so only the measurable definition applies to it, and it is not aperiodic. The two
   Checks of 2.3 (finite F in ℤ and ℤ²) and both API bullets are unaffected.

2. **F02** (P2) The positivity of the sum of the bends, half of the headline Descartes theorem, is supported by neither the cited theorem nor the route

   An implementer of `isDescartesQuadruple_bendQuadruple` must prove both Q_D = 0 and Σ bᵢ > 0, and the
   roadmap offers nothing for the second. The first API bullet of 5.3 (line 1034) and the docstring of
   the theorem cite LMW02, Theorem 1.1, p. 1. That theorem states only the quadratic relation (LMW02
   lines 33–37), and the text after it extends the relation to both compatible orientations (LMW02 lines
   56–62). For the reversed orientation the relation still holds and the sum is negative, as the third
   Check of 5.3 shows with (1, −2, −2, −3). So the cited theorem cannot give the sign. The route named,
   the curvature-centre coordinates of LMW02, §3, is again for the quadratic relation. The swap bullet of
   5.2 only carries a sign already known from one quadruple to the next.

   The statement is true, and two sentences supply the missing half. Smallest repair, added to that
   bullet: "This gives Q_D = 0. For the sign: two disc exteriors always meet, so at most one bend is
   negative. If one is −1/R, its interior meets every half-plane, so the other three are discs inside the
   disc of radius R, each of radius less than R, and the sum exceeds 3/R − 1/R > 0. If none is negative,
   the sum is 0 only for four lines, which all pass through ∞, and that is excluded." In the docstring,
   say that LMW02 is cited for the quadratic relation. Tested: (−1, 2, 2, 3) has sum 6 > 3 − 1, and
   (0, 0, 1, 1) has sum 2 > 0.

**Summary.** Two findings, both P2, both with a one- or two-sentence repair. The definition of an
aperiodic tile in 2.3 was widened from the filed one and now gives two opposite answers for the
half-open interval. The headline theorem on Descartes configurations asserts a positive sum of bends
that neither its citation nor its proof route covers. Four small corrections and two format notes do
not block. No Lean statement was found false.

## C01 — Forms (a) and (b) of 2.1 agree on discrete groups only for finite nonempty tiles

The bullet *Discrete groups* (line 459) says that in a discrete group with counting measure form (b)
is form (a). Form (b) requires 0 < μ(Σ) < ∞, so it does not apply to an infinite tile: in ℤ,
{0, 1} ⊕ 2ℤ = ℤ in form (a), while 2ℤ has infinite counting measure. Adding "for a finite nonempty
tile" is enough.

## C02 — The boundary polygon of 1.6 lies in a general Euclidean plane, but the billiard table it is said to be is a structure over ℂ

The bullet *Boundary polygon* (line 268) says that the simple polygon of K, in any Euclidean plane P,
is a polygonal table of MathematicalBilliards §7.1. That section defines its carrier over ℂ, from
`TauCeti.SimplePolygon ℝ ℂ`. The sentence is right for P = ℂ, and otherwise after a choice of affine
isometry P ≅ ℂ; saying so would let the comparison be stated as typed.

## C03 — AKKV25, Theorem 2.9 does not assume the quasicrystal is Delone

Section 4.5 (line 910) describes that theorem as one on Delone Fourier quasicrystals. As printed on
p. 8 it is about every discrete set that is a Fourier quasicrystal (AKKV25 line 337), and Definition
1.1 there does not ask for a Delone set. Deleting "Delone" makes the attribution exact.

## C04 — The form cited from GLMWY03 in 5.2 is the negative of the one defined there

5.2 sets Q_D(w) = (Σ wᵢ)² − 2 Σ wᵢ² and cites GLMWY03, Definition 2.1, p. 7, remarking only that no
sign is imposed on the sum. The form Q_D of that definition is 2 Σ wᵢ² − (Σ wᵢ)² (GLMWY03 line 1211).
At (1, 1, 1, 1) the two values are 8 and −8. No statement here depends on it, since only Q_D = 0 and
invariance are used. A clause "where Q_D has the opposite sign" would spare a reader the comparison.

## N01 — Three Dependencies paragraphs are shorter than the needs lines they summarise

3.5 needs §3.4, 4.4 needs §4.1 and 5.7 needs §5.6, but the paragraphs of Layers 3, 4 and 5 (lines 727,
944 and 1211) leave these out. The needs lines are right.

## N02 — An optional Check for 2.3

Once R01 is repaired, "[0, 1)ᵈ is not aperiodic, since it tiles with ℤᵈ" would keep the two notions of
periodicity from being mixed again.

## Verified sound

Counts: 32 of 32 Lean declarations read against their elaborated types; all 37 numbered sections read
in full, with their API bullets and Checks; locators into 17 of the 18 cited works compared with the
text; the supplier citations tabulated below.

### Lean declarations

No section has a `variable` or `include` line, so every binder is in the signature.

| declarations | instances and values on each side | result |
|---|---|---|
| `hypocycloidMap`, `hypocycloid`, `hypocycloidRegion` | n = 3, z = 1: 1 + 1/2 = 3/2, the cusp 3ω/2; z = 0 gives a junk value, never in \|z\| ≥ 1 | as in 1.9 |
| `hypocycloidMap_injOn` | (Φ(z) − Φ(w))/(z − w) against 1 − mean of the n − 1 terms, at z = 1.3 + 0.4i, w = −0.9 + 1.1i, n = 3, 4, 7: difference below 10⁻¹⁵. For n = 2, Φ(i) = Φ(−i) = 0, so n ≥ 3 is needed | true |
| `hypocycloid_isJordanCurve`, `hypocycloidRegion_eq_filledHull` | `filledHull K` is the set of points whose component in Kᶜ is bounded, and it contains K; the image of \|z\| > 1 is the unbounded component; \|Φ_n\| ≥ (n − 2)/(n − 1), which is 1/2 at n = 3 | true |
| `OrientedCircle`, `interior`, `bend`, `circle`, `IsTangentDisjoint` | half-planes Im z < 0 and Im z > 1: circles meet only at ∞, interiors disjoint; one line with its two orientations: infinitely many common points, not tangent; \|z\| = 1 and \|z − 3\| = 2: one point, bends 1 and 1/2 | as in 5.1 |
| `descartesForm`, `IsDescartesQuadruple` | (−1, 2, 2, 3): 36 − 36 = 0, sum 6; (1, 1, 1, 1): 16 − 8 = 8; (0, 0, 0, 0): sum 0, excluded | as in 5.2 |
| `IsDescartesConfiguration`, `bendQuadruple`, `isDescartesQuadruple_bendQuadruple` | four lines or three circles through one point are excluded by the bound 2; the strip gives (0, 0, 1, 1); sign by the argument of R02 | true |
| `IsDescartesSwap`, `apollonianReflection`, `apollonianGenerator`, `apollonianGroup` | S₁(−1, 2, 2, 3) = (15, 2, 2, 3); S₄ fixes the quadruple although the circle moves from centre 2i/3 to −2i/3, so the condition D′ᵢ ≠ Dᵢ is on circles, as it must be | as in 5.4, 5.5 |
| `descartesForm_mulVec_of_mem_apollonianGroup`, `isDescartesQuadruple_mulVec_of_mem_apollonianGroup` | on (15, 2, 2, 3): 22² = 484 = 2 · 242; product of the two sums 2t² + 2Σ, here 6 · 22 = 132 = 2 · 49 + 2 · 17 | true |
| `bendQuadruple_reachable_eq_orbit` | each generator is one swap in place; (2, −1, 2, 3) is outside the orbit on both sides | true |
| `rigidityMatrix`, `IsGenericPlacement`, `linearIndepOn_rigidityMatrix_iff` | d = 0: no columns, only the empty set independent on both sides; exact ranks of K_n for d = 1, …, 4 and n ≤ 6 | true |
| `linearIndepOn_rigidityMatrix_one_iff` | C₄: rank 3, dependent and not a forest; the path with p = (0, 0, 1) shows that injectivity is needed; V empty: both sides hold | true |
| `periodCell`, `IsPeriodicCharge`, `ionicEnergy`, `ionicEnergy_mul_period` | ε = (−1)ˣ on ℤ, N = 2 and 4: square sums 2 and 4; the inner sum is N-periodic in y | true |
| `ionicEnergy_eq_integral` | `RepresentsLaplaceOnIoi` includes integrability at every t > 0, so ν is σ-finite and Tonelli applies; p = 1/r: −π²/6 on both sides; d = 0: 0 = 0; for ε ≠ 0 and d ≥ 1 the hypothesis forces ν({0}) = 0, so the junk value at s = 0 is not seen | true |

### Adversarial pass on the README

| sections | instances and values on each side | result |
|---|---|---|
| 1.1–1.3 | (0,0), (2,0), (1,3): legs √10 > 2; right isosceles: √2 > 1; angle at (0,0) with (1,0) and (−1,1): 3π/4; 4 + 9 < 16 | hold |
| 1.4, 1.5 | n = 2: side 2r; n = 3: r√3; n = 6: r; a = 2, b = 1: half-diagonal √5/2; diag(2, 1) gives a rhombus | hold |
| 1.6–1.8 | (1, 1) lies strictly inside the triangle (0,0), (2,1), (0,2); rhombus distance 2/√5; kite sides 1, √3, √3, 1 | hold; C02 |
| 1.9, 1.10 | (3/4)Φ₄ = cos³t + i sin³t; x²/4 + y²/3 = 1: c = 1, e = 1/2 | hold |
| 2.1, 2.2 | {0, 1, 3}: the translates by −1, 1, 2 meet it at 0, 1, 3; ℤ × {0} moved by (0, m); a finite group with H = {0} | hold; C01 |
| 2.3 | [0, 1) in ℝ: aperiodic by the first sentence, not by the second | R01 |
| 3.1–3.5 | tromino cells have x + 2y ≡ 0, 1, 2 mod 3; hexagon Gram matrix entries 3 and 3/2; extended hexagon area 3√3/2 + s√3 = covolume √3(3/2 + s) | hold |
| 4.1, 4.2 | ratios 1/3 and 1/6 for the set without density; circles of radius 2^(2^k): R^{3/2} · R^{1/2}/π = R²/π pairs, over πR² gives 1/π²; shell ratio tends to 0 | hold |
| 4.3–4.5 | dilation of L by c: covolume cᵈ, factor c⁻²ᵈ on both sides; γ_R(B_1(0)) = 1, 2, 4 at R = 1/2, 1/4, 1/8; mixture: 5/8 − 9/16 = 1/16 = variance of the intensities 1 and 1/2 | hold |
| 5.1–5.5 | 1/z sends 1 + i to (1 − i)/2; swapped strip circle about 1 + 7i/4: distance to i is 5/4 = 1 + 1/4; tr P₁ = tr P₂ = 2 and the commutator has trace −2 | hold; R02 |
| 5.6, 5.7 | computed: curvatures of (−1, 2, 2, 3) up to 30 with the printed multiplicities; 40 quadruples modulo 24 and the 8 printed residues; none missing up to 60; (−3, 5, 8, 8): residues 0, 5, 8, 12, 20, 21, missing 24, 36, 60 | hold |
| 6.1–6.5 | rank of K_n equals dn − (d+1 choose 2) for d ≤ n ≤ 6, d ≤ 4; at n = d − 1 the formula is one too small (d = 3: 0 against 1; d = 4: 2 against 3); C₄ in the plane: 4 | hold |
| 7.1, 7.2 | Σ_{k≠0} (−1)^k/k² = −π²/6; π/sinh π = 0.272; the diagonal adds p(0) = 1 for 1/(r + 1) | hold |

### Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.6 | MathematicalBilliards §7.1 | yes | yes, over ℂ | C02 |
| 1.9 | ConformalMapping §5.3 | yes | yes | bounded component is the filled hull minus the curve, frontier C |
| 1.10 | EllipticIntegrals §8.1 | yes | yes | 0 < a, b² ≤ a², modulus √(1 − b²/a²) |
| 3.2 | LatticePackingsAndPerfectForms §3.1 | yes | yes | compact convex polytope, 0 interior, translates cover |
| 3.3 | LatticePackingsAndPerfectForms §3.1 | yes | yes | `voronoiCell A` in coordinates |
| 4.1 | SpatialPointProcessFoundations §1.1 | yes | yes | point measures and counts |
| 4.2 | SpatialPointProcessFoundations §1.2 | yes | yes | vague topology |
| 4.3 | ThetaSeries §1.1 | yes | yes | same Fourier sign and covolume factor |
| 6.3 | GradedPosetsAndGeometricLattices §2.4 | yes | yes | finite type, division ring, uniqueness, rank |
| 6.4 | TuttePolynomialAndArrangements §4.1 | yes | yes | `IsGraphicMatroid` |
| 6.5 | TuttePolynomialAndArrangements §4.1 | yes | yes | rank n − c(A) |
| 7.2 | SpecialFunctionsTheta §1.1 | yes | yes | θ₄ with q = exp(iπτ) |

Comparisons outside the needs lines also agree with the open heads: BodiesOfConstantWidth
(Conventions), CombinatorialConvexPolytopes (Conventions and §2.4) and
SwitchingGamesForestCountsAndBracedGrids (Conventions and §4.0).

Library names: every name in the two library contracts was looked up at the pins, by its last component, and found.
Statements were opened for those whose hypotheses matter, among them the filled hull, the Jordan
curve, Laplace representation, Bernstein's theorem on the open half-line, the facet theorem and the
polyhedron–polytope equivalence.

Ownership: a search of main and the open roadmaps for tilings, parallelohedra, diffraction,
hyperuniformity, Descartes and Apollonian configurations, rigidity matrices, hypocycloids, bicentric
polygons and ionic crystals found no other owner.

Headlines: the four groups of the README's summary are all stated in Lean, and none of the eleven
theorems follows from one library lemma or one tactic. No padding found.

The change adds only the roadmap's folder. Its one planned supplier statement, the convex polygon, is
stated here as 1.6.

Dependency output:

```text
depcheck: 73 roadmaps, 263 edges, 0 problem(s)
```

Section output:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GradedPosetsAndGeometricLattices (#6060 at 2b09c67)
sections: 0 finding(s) against 79842ea02e91 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Filed text: 32 sections compared; departures: R01

The filed "weakly periodic" set is carried as 2.2(b) under GT24's name, one-periodic. The changes
recorded earlier as corrected: F03 (4.5) and corrected: F04 (1.4) are right.

Source independence: 23 passages compared with 13 sources, none shared beyond standard phrases and formulas; the README and docstrings were also searched for common word runs with all 17 readable sources, the longest being 9 words, a list of variables; largest share HKRS24, 10 of 82 citations; contents compared with HKRS24: independent

Research link: Layers 1–7 give the definitions in which Greenfeld–Tao (2024), Garber (2025), Alon–Kummer–Kurasov–Vinzant (2025), Haag–Kertzer–Rickards–Stange (2024) and Garamvölgyi–Jordán–Király–Villányi (2025) state their main theorems; rests on the README's consumer table and on the texts of those papers.

Scope: mainstream mathematics — notions from Ann. of Math. 191 and 200, Invent. Math. 239, 240 and 244, Duke Math. J. 175 and Forum Math. Pi 13 and 14 (2020–2026), venues verified from DOI registration records; the Descartes theorem is classical (Amer. Math. Monthly 109, 2002, as the README gives it).

## Not verifiable

- McM26 for the hypocycloid of 1.9: recorded as uncertified, text not read. The mathematics of 1.9 was
  checked directly and does not depend on it.
- The comparison in 1.10 with EllipsoidalFiguresOfEquilibrium (Conventions): the filed text names it,
  but no README of that roadmap is on main, among the open pull requests or in this checkout. The
  eccentricity computed in that Check is right on its own.
- The gasket statements of 5.4 were compared with GLMWY05, Theorem 4.2, Proposition 8.1 and equation
  (8.3), and the traces recomputed; the theorems themselves were not re-proved.
- Page numbers were compared with the arXiv versions named in the References, not with the journals.
- No Lean was run in this pass; the elaborated types read are those recorded for this head.

## Source issues

- **Error** in AKKV25 at Definition 2.8(1), p. 7: the source says the mean square of N_R/Vol(B_R) − C tends to 0; it should be Vol(B_R) times that mean, so that the variance is o(Vol(B_R)); affects nothing.
- **Misprint** in GT24 at §1.1, p. 2, the definition of a measurable tiling: the source says the translates λ + Σ run over λ in ℝᵈ; it should be λ in Λ; affects nothing.
- **Misprint** in GT24 at §1.1, p. 2, the same paragraph: the source says Λ is a tiling set of ℝᵈ by Λ; it should be by Σ; affects nothing.

## For the human reviewers

- McM26, the only source cited for the hypocycloid of 1.9, is paywalled and was not read; wording and arrangement were not compared with it. The README calls the description classical.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5bec7d1c6a94080b9a2ad92d5476367ab6668a08", "job": "RT-DiscreteAndEuclideanGeometryDictionary~1b", "model": "claude-opus-5-6", "supplier_gaps": "add", "worker": "chris-x29"} -->
