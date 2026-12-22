<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42017#issuecomment-7932888238 -->
Review (codex) of 5bec7d1

Verdict: accepted

**Source independence:** 24 passages compared with 16 readable sources; no copied expression found. Largest share HKRS24, 10 of 82 keyed citations before References; contents compared with HKRS24: independent. McM26's wording was not testable because its full text is unavailable.

**Research link:** The dictionary supplies the notions used in Haag–Kertzer–Rickards–Stange's local–global counterexamples (2024), Garamvölgyi–Jordán–Király–Villányi's rigid-subgraph results (2025), and Bétermin–Faulhuber–Steinerberger's lattice-sum variational principle (2026). This is supported by README motivation and HKRS24 §1.2, GJKV25 §2.1 and BFS26 A.4.

**Scope:** mainstream mathematics — geometry and analysis; LMW02, American Mathematical Monthly 109 (2002); HKRS24, Annals 200 (2024); GJKV25, Forum Math. Pi 13 (2025); BFS26, Forum Math. Pi 14 (2026); McM26, Inventiones 244 (2026). Venues verified from journal metadata; McM26's text remains uncertified.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** The package is accepted: the preceding finding and both small corrections are repaired, and this review found no new blocking issue. The acceptance file elaborates with eleven `sorry` warnings and no other warnings; its headline statements and hypotheses agree with the roadmap. There are no small corrections or format notes. McM26 remains settled as uncertified, and the damaged extraction of one AKKV25 formula is recorded below.

## Verified sound

### Previous finding and corrections

The locations below are in `packages/DiscreteAndEuclideanGeometryDictionary/README.md` unless another repository-relative file is named.

| Previous remark | Repaired passage | Verification and status |
|---|---|---|
| F01, missing ergodicity in the comparison of diffraction measures | §4.4, lines 872–874: “for invariant point processes in terms of the centred diffraction, which for an ergodic process is the diffraction without its atom at 0 by BH24, Proposition 2.5, p. 9” | **Repaired.** BH24 equation (2.4), p. 8, subtracts intensity squared times Haar measure; Proposition 2.5, p. 9, explicitly assumes ergodicity (BH24 lines 342, 386–394). The new Check, lines 897–902, distinguishes this from deleting the entire atom. Its values are recomputed below. The manifest now includes Proposition 2.5. |
| C01, page range for the root-quadruple lemma | §5.6, line 1162: “GLMWY03, Lemma 3.1, pp. 14–15” | **Repaired.** The lemma starts after the printed page-13 footer and its proof ends before the page-15 footer (GLMWY03 lines 1541, 1547–1588, 1596). The same corrected range appears in `packages/DiscreteAndEuclideanGeometryDictionary/sources.toml`. |
| C02, variance condition attributed to TS03 equation (3) | §4.4, lines 875–876: “equation (41), where the volume coefficient of the variance vanishes, and §I, equation (3), the stronger growth of order R^(d−1)” | **Repaired.** TS03 (3), printed p. 4, specifies surface-order growth; (41), printed p. 15, sets the volume coefficient to zero (TS03 lines 97–100, 510–520). In dimension one, log R is o(R) but is not surface-order O(1). |

I checked every added or changed sentence in §§4.4 and 5.6 and searched the other point-set passages for the repaired pattern. The process comparison occurs only in §4.4. The deterministic definitions in §§4.3–4.5 do not silently identify centred process diffraction with removal of the central atom. The earlier repair of the diagonal in §7.2 also remains correct: the finite mixing measure contributes 1 on the diagonal, whereas Lebesgue measure contributes an infinite integral.

### Mathematical pass

All 37 numbered sections, the conventions, Summary, examples, supplier contracts and Lean definitions were read. For unchanged material I retained the preceding round's computed witnesses, rather than treating its statements that something was merely “checked” as evidence. I reviewed afresh the present sample, the repaired passages, all eleven headline signatures, and the sections not covered by numerical or symbolic values in the earlier table: §§1.2–1.4, 1.6, 2.3, 3.3–3.5, 6.1–6.3 and 7.1.

The following table records the sampled targets, every headline and the repaired mathematics. The small finite calculations test examples; they are not proposed algorithms for the roadmap.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Conventions: angle, Fourier sign and dual lattice | vectors (1,0), (−1,1); lattice 2ℤ | dot product −1, norms 1 and √2, angle 3π/4; dual condition 2y ∈ ℤ gives (1/2)ℤ; covolume 2 gives Poisson coefficient 1/2 | Consistent | None |
| §1.2 obtuse triangle and trichotomy | vertices (0,0),(1,0),(−1,1); sides 2,3,4; 3,4,5 | opposite squared lengths 5 > 1+2; 16 > 4+9; 25 = 9+16, respectively. Angles are obtuse, obtuse and right | Holds; affine independence excludes collapsed triangles | None |
| §1.3 base/apex comparison | equal legs 1 and apex π/2; equal legs √10 and base 2 | b² = 2 = 2(1−cos(π/2)); cos θ = 1−4/20 = 4/5 > 1/2 | Super- and subequilateral respectively | None |
| §1.4 regular polygons | n=2,3,4,6; r=1; Reuleaux width w=0 | side lengths 2, √3, √2, 1; mean of roots 0 in each case. At w=0 the radius and all vertices are 0, violating r>0 | Holds; repaired positive-width condition is necessary | None |
| §1.6 convex polygon and boundary | square; bow-tie order; triangle with fourth point (1,1) | square: 4 extreme points and 4 sides; the bow-tie diagonals meet at (1/2,1/2). (1,1)=¼(0,0)+½(2,1)+¼(0,2), so the fourth point is interior and the hull has 3 vertices | Definitions and negative controls agree | None |
| §1.7 incircle | 3-4-5 triangle; rhombus (±2,0),(0,±1); 1×2 rectangle | inradius 1; rhombus distance from 0 to each side line 2/√5; rectangle opposite-side sums 2 and 4 | First two tangential; rectangle excluded | None |
| §1.9 map and injectivity headline | n=3,4,5; excluded n=2 | cusp values 3/2, 4/3, 5/4. For n=2, Φ(i)=Φ(−i)=0. For n≥3, equality at distinct z,w would require all n−1 summands of the displayed mean to equal 1; two consecutive summands have quotient z/w, forcing z=w | The stated n≥3 is sufficient and necessary for this argument | None |
| §1.9 Jordan-curve headline | n=3 and n=4 on the unit circle | Φ₃(i)=−1/2+i, Φ₃(−i)=−1/2−i; Φ₄(i)=4i/3, Φ₄(−i)=−4i/3. The established circle restriction is injective; compact-to-Hausdorff gives a homeomorphism onto its image | Correct native Jordan-curve carrier | None |
| §1.9 region/filled-hull headline | radius ρ>1; n=3,4,5 | lower bound ρ−ρ^(1−n)/(n−1) > (n−2)/(n−1), namely 1/2, 2/3, 3/4 at the limiting boundary. Thus 0 is outside the exterior image and in the bounded component; both descriptions give that component together with H_n | Holds; source text remains uncertified | None |
| §1.10 ellipse | a=2,b=√3; a=b>0 | c=1, e=1/2; focal sum at (2,0) is 1+3=4=2a. For a=b, c=e=0 and the focal sum is 2a on the circle | Holds, including the circular case | None |
| §2.1 translational tiling | 2ℤ and {0,1}; {0,1}+4ℤ and {0,2}; {0,1,3} | residues 0,1 once each; residues 0,1,2,3 once each. To cover 2 in the last example requires shifts −1,1,2, producing overlaps at 0,1,3 | Both positive examples tile; the negative example does not | None |
| §2.2 periodicity | ℤ×{0}; ℕ; finite group; empty set | stabiliser of ℤ×{0} has infinite index; any finite-index subgroup contains (0,m), m≠0, moving 0 outside. A nonempty one-periodic subset of ℤ contains x−kh for arbitrarily large k, whereas ℕ contains no negative values. In a finite group H={0} has index #G | Distinctions and empty-set convention hold | None |
| §2.3 aperiodic tile | square tile and shifted rows | the four residue pairs modulo 2 each have one representative; for a vertical period 2h with h≠0, the step sequence s_k changes at a shifted threshold, so no fixed horizontal correction works for all k | A tile with both periodic and nonperiodic tilings is correctly not aperiodic | None |
| §3.3 affinely Voronoi | square; hexagonal lattice; L-tromino | identity form gives [−1/2,1/2]². Hexagonal Gram matrix [[3,3/2],[3/2,3]] has determinant 27/4 and covolume 3√3/2; shortest vectors have norm √3, bisectors distance √3/2. The L-tromino misses (5/4,5/4) between two of its points | Both formulations agree; nonconvex example excluded | None |
| §§3.4–3.5 facet vectors and free directions | [−1,1]²; hexagon plus [0,s] | square facet vectors ±2e₁,±2e₂ generate 2ℤ². Hexagon area after addition is 3√3/2+s√3, equal to determinant magnitude of (0,√3),(3/2+s,√3/2) | Sign, translation and lattice normalisations agree | None |
| §4.3 diffraction and scaling | ℤ; 2ℤ; finite set; small R | μ_ℤ=δ_ℤ; μ_(2ℤ)=¼δ_((1/2)ℤ), agreeing with c^(−2d). Finite set gives γ=μ=0. For R=1/2,1/4,1/8, γ_R(B₁)=1,2,4; for R≥1 the quotient is at most 3/2 | Correct Fourier and volume factors; lower radius restriction needed | None |
| §4.4 repaired process comparison | equal mixture of ℤ+U and 2ℤ+2U; ℤ+U alone | mixture intensity 3/4, central diffraction mass 1/2+1/8=5/8, centred mass 5/8−9/16=1/16. Single lattice: 1−1²=0 | Ergodicity qualification repairs the statement | None |
| §4.4 new variance Check | interval lengths 20.6, 200.6, 2000.6 | variance is ℓ²/16+0.225 at these lengths; variance/ℓ² is 0.0630302102, 0.0625055914, 0.0625000562. Deleting 0 leaves no diffraction mass in (−1/2,1/2) | Correctly distinguishes the non-ergodic mixture | None |
| §5.2 Descartes quadruple | (−1,2,2,3), (0,0,1,1), (1,1,1,1), negative and zero quadruples | quadratic sides 36=36, 4=4, 16≠8; sums 6,2,4,−6,0. The last two are excluded by positive sum | Both equation and sign are essential | None |
| §5.3 Descartes headline | bounding unit circle, two radius-1/2 circles, radius-1/3 circle; strip configuration | centre distance √(1/4+4/9)=5/6=1/2+1/3; bends give 36=36 and sum 6. Strip bends give 4=4 and sum 2. Reversing all interiors yields overlapping exteriors and sum −6 | Prose and Lean impose the correct orientation | None |
| §5.5 form-preservation headline | S₁ on (−1,2,2,3); arbitrary first entry a, remaining sum t | new quadruple (15,2,2,3), with 484=2·242; replacing a by 2t−a leaves −a²+2ta+t²−2(b²+c²+d²) unchanged | Holds as a polynomial identity, not just on the null cone | None |
| §5.5 quadruple-preservation headline | nonzero null vector; zero vector excluded | old/new sums have product 2t²+2(b²+c²+d²)>0; on the example the product is 6·22=132=98+34. Zero gives 0 and is not a Descartes quadruple | Positive sheet is preserved | None |
| §5.5 orbit headline | swaps at indices 1 and 4 of the initial configuration | S₁ gives (15,2,2,3); S₄ leaves (−1,2,2,3) unchanged while moving the last centre from 2i/3 to −2i/3. Empty word gives the original quadruple on both sides; concatenating swaps and generators gives the same products | Equality is about bend quadruples, not a faithful action on configurations | None |
| §§6.1–6.2 measurement and rigidity matrix | K₂ at 0,1; right triangle in ℝ² | measurement 1, differential row [−2,2], R=[−1,1]; kernel q₀=q₁. Triangle measurement (1,2,1), rank R=3 and nullity 6−3=3; scaling by 2 gives (4,8,4) | Factor 1/2 and unordered-edge convention agree | None |
| §6.3 row matroid | rows (1,0),(0,1),(1,1); zero row | each two-row determinant is ±1; three-row rank is 2. Zero row has rank 0; multiplying all rows by 2 leaves ranks unchanged | Specialisation of the supplier's linear matroid is correct | None |
| §6.4 generic-independence headline | K₃,C₄,K₄ in ℝ²; d=0 | exact rational row reduction at (0,0),(1,0),(0,1),(2,3) gives ranks 3,4,5. Corresponding nonzero minors are nonzero integer polynomials. At d=0 each row is zero, so precisely the empty row family is independent at every placement | Both directions, including dimension zero, agree | None |
| §6.4 dimension-one headline | C₄ at four distinct points; path at (0,0,1) | C₄ has rank 3 and a four-edge dependence. On the collapsed path the 01 row is zero although the graph is a forest; with distinct endpoints rows are nonzero multiples of incidence rows | Injectivity hypothesis is necessary | None |
| §6.5 generic rigidity | complete graphs with n near d; C₄ | (d,n)=(3,2): actual rank 1 versus count 0; (3,3),(3,4),(3,5): ranks/counts 3,6,9; (4,3): 3 versus 2; (4,4),(4,5),(4,6): 6,10,14. C₄ in ℝ² has rank 4<5 | n≥d bound correct; spanning definition covers smaller n | None |
| §7.1 periodic charges | alternating charges in dimensions 1,2, N=2,4; N=1 | sums 0 in all four positive examples; squared sums 2,4,4,16=N^d. Enlarging N from 2 to 4 multiplies sums by 2^d. N=1 neutrality forces charge 0, whose square 0≠1 | Period, representative and admissibility conventions hold | None |
| §7.2 period headline | alternating ℤ charges, N=2 and 4; rank zero | per-site expression is (2C)/2=(4C)/4=C. In rank zero the off-diagonal index set is empty, so both energies are 0 | No normalisation or lost-period hypothesis | None |
| §7.2 Laplace-mixture headline | p(r)=1/r; p(r)=1/(r+1); diagonal retained/excluded | alternating inverse-square sum tends to −1.64493406685=−π²/6; absolute term sum π²/3. Finite mixture gives −0.72797094502=π/sinh π−1; adding its diagonal gives 0.27202905498. Lebesgue mixing gives ∫1=∞ on the diagonal | Tonelli applies under the stated absolute sums; repaired diagonal distinction holds | None |

The remaining unchanged computed witnesses from the preceding round cover §§1.1, 1.5, 1.8, 3.1, 3.2, 4.1, 4.2, 4.5, 5.1, 5.4, 5.6 and 5.7. Their statements and numerical values remain unchanged. In particular, the empty Minkowski summand still gives an empty hull, the finite-set diffraction still vanishes, the zero-coset union is still not stealthy, and the real-radius autocorrelation condition is retained. These are not inferred from the success of elaboration.

### Sources: seeded sample and repairs

The text versions are those recorded under the existing manifest keys. Printed page numbers, rather than extraction page counters, were used. All 18 cited works have manifest entries. No source was added or rewritten. Apart from settled McM26, there is no author-marked unread source to request.

| Target | Text opened at locator | Outcome |
|---|---|---|
| 1.2 Obtuse triangle | JM20 §1, p. 1; Theorem 13.4, p. 27 (lines 24–31, 1302–1305) | Obtuse-triangle usage and theorem locator agree. The triangle's angle and squared-distance tests are independently computed above. |
| 1.4 Regular polygon | GL26 abstract, p. 1; §1, p. 2 (lines 8–12, 80–83) | The source uses regular (d+1)-gons, d≥1, and a rotated copy in its pinwheel. The complex-root definition includes the antipodal n=2 case. |
| 1.6 Convex polygon | KM26 Definition 1.3, p. 2 (lines 71–73); pinned convex-polyhedron and facet declarations below | The paper uses convex quadrilaterals. The general hull and boundary construction is the supporting target, not attributed to that short definition as a theorem. |
| 1.7 Incircle and tangential polygon | KM26 Definition 1.3, p. 2 (lines 71–73) | Tangency to all four sides agrees; the roadmap explicitly states the general convex-polygon version and requires positive radius and containment. |
| 1.9 Hypocycloid | McM26, manifest entry | Settled uncertified; no full text. The injectivity and filled-region argument was checked directly, not certified by this unread citation. |
| 1.10 Eccentricity | DLMF §19.30(i), (19.30.4), paragraph after (19.30.5) (lines 161–164, 228–231) | k²=1−b²/a² and the name eccentricity agree. |
| 2.1 Translational tiling | GT24 §1.1, pp. 1–2 (lines 33–36, 63–69); Gar25 Definition 2.1, p. 5 (lines 183–198) | Unique discrete decomposition and measurable tiling agree. The roadmap identifies the papers' Euclidean and finitely generated settings and explicitly gives its more general group definition. |
| 2.2 Periodicity | GT24 §1.1 and Remark 1.1, pp. 1–2 (lines 37–44, 68–69, 91); AKKV25 Corollary 6.10 proof, p. 27 (lines 1220–1232) | Finite-index periodicity, nonzero periods, finite disjoint unions and crystallographic point sets are distinguished correctly. |
| 3.3 Affinely Voronoi | Gar25 §1, p. 3 (lines 104–118); LatticePackingsAndPerfectForms §3.1 | Affine image of a lattice Dirichlet–Voronoi cell agrees with the positive-definite coordinate form; the Gram-matrix bridge is checked above. |
| 4.3 Diffraction | AKKV25 Definition 2.8(2), p. 7 (lines 317–325); pinned Poisson formula | Autocorrelation followed by distributional Fourier transform agrees. Temperate growth is explicit in the roadmap. The later hyperuniformity display in the extraction is damaged; see Not verifiable. |
| 5.2 Descartes quadruple | HKRS24 §1.1, p. 3 (lines 1848–1854); GLMWY03 Definition 2.1, p. 7 (lines 1209–1225); LMW02 Theorem 1.1, p. 1 and orientation convention p. 2 | HKRS24 supplies positive sum. GLMWY03 has the opposite sign for the quadratic form and no positive-sum condition; the zero locus and preserved form are unchanged by that sign, and the README explicitly notes the missing sign condition there. |
| 6.2 Rigidity matrix | GJKV25 §2.1, p. 4 (lines 129–140) | The source uses the Jacobian; the roadmap explicitly uses half of it. The K₂ computation checks that difference. |
| 6.5 Generically rigid graph | GJKV25 §2.1, p. 4, property (a) (lines 144–157) | Spanning in the complete-graph matroid and the n≥d complete-graph rank formula agree. |
| 7.1 Periodic charge distribution | BFS26 Appendix A.4, p. 47 (lines 3054–3066) | Period cell, neutral sum and squared norm N^d agree. |
| 7.2 Ionic crystal energy | BFS26 Corollary 1.5, p. 2; Appendix A.4, (A.3), p. 48 (lines 3069–3070) | N^(−d) normalisation agrees; the source includes the diagonal, while the filed energy excludes it. The roadmap states the p(0) comparison explicitly. The Laplace argument uses the pinned open-half-line representation, so inverse powers are included. |

The repair locators BH24 Proposition 2.5, TS03 (3)/(41), and GLMWY03 Lemma 3.1 were also opened and checked as described in the repair table.

### Lean acceptance, headlines and padding

Pins read from `lake-manifest.json`: Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52`; Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`.

Running `lake env lean` on `packages/DiscreteAndEuclideanGeometryDictionary/Suggested.lean`, from the content checkout with the absolute filename supplied to Lean, returned exit 0. The only warnings were the eleven expected `declaration uses sorry` warnings. All imported Tau Ceti object files were available; no build or dependency update was required.

The Summary has four headline groups, represented by eleven theorems:

- Hypocycloid injectivity, Jordan curve and filled hull: `hypocycloidMap_injOn`, `hypocycloid_isJordanCurve`, `hypocycloidRegion_eq_filledHull`.
- Descartes' circle theorem, preservation of the form and positive sheet, and equality of reachable bend quadruples with the group orbit: `isDescartesQuadruple_bendQuadruple`, `descartesForm_mulVec_of_mem_apollonianGroup`, `isDescartesQuadruple_mulVec_of_mem_apollonianGroup`, `bendQuadruple_reachable_eq_orbit`.
- Generic independence and dimension-one forests: `linearIndepOn_rigidityMatrix_iff`, `linearIndepOn_rigidityMatrix_one_iff`.
- Period independence and Laplace mixtures: `ionicEnergy_mul_period`, `ionicEnergy_eq_integral`.

All are present on the actual objects, with no stand-in. All 32 declarations were checked with `#check @name` in a separate copy, which also elaborated. No hypothesis disappeared: n≥3, finite vertex types, injectivity or algebraic independence, discrete full lattices, positive periods, the Laplace representation and absolute summability are retained where needed. The d=0 rigidity extension is explicitly stated in §6.4; the ionic d=0 extension has empty off-diagonal sums and imposes no conflicting positive-rank claim.

For every admitted theorem a separate copy tried `simp`, `rfl` and `infer_instance`, requiring the tactic to close the whole goal before falling back to `sorry`. All eleven still needed `sorry`; none is a boundary-case computation, a restated definition or a README Check. Library searches by the objects found no single library theorem that supplies one of these headlines. The broad near-matches for injectivity, matrix constructors, bases and `SimpleGraph.fromEdgeSet` do not have these conclusions. The definitions retained in Lean are used by the headline statements; none contains admitted data. There is no `set_option`, no extra roadmap import, no duplicate import, and no fully qualified declaration collision found with the read neighbouring roadmaps.

### Library audit at the pins

The source audit resolved the names in the two library contract lists. Important native declarations and their actual restrictions are recorded here; these were opened, not inferred from a name search alone.

| Declaration | File and line at the pin | What it supplies and what it does not |
|---|---|---|
| `EuclideanGeometry.angle_eq_angle_of_dist_eq`, `EuclideanGeometry.law_cos` | `Mathlib/Geometry/Euclidean/Triangle.lean:281`, alias at line 251 | Base-angle equality from equal distances, and the squared-distance cosine identity. §1.1 cites the existing theorem rather than reproving it. |
| `Affine.Simplex.Equilateral`, `Affine.Simplex.AcuteAngled` | `Mathlib/Analysis/Normed/Affine/Simplex.lean:85`; `Mathlib/Geometry/Euclidean/Simplex.lean:56` | Predicates on a simplex, hence with affine independence supplied by the carrier. |
| `EuclideanGeometry.Sphere.IsTangent` | `Mathlib/Geometry/Euclidean/Sphere/Tangent.lean:151` | Tangency to an affine subspace; the roadmap uses the supporting side line and separately imposes containment and positive radius. |
| `Polygon`, `Complex.Rectangle` | `Mathlib/Geometry/Polygon/Basic.lean:28`; `Mathlib/Basic/Complex/Basic.lean:842` | Vertex family, and a product of closed unordered real intervals. Neither includes the roadmap's nondegenerate arbitrary-orientation rectangle condition. |
| `Delone.DeloneSet` | `Mathlib/Analysis/AperiodicOrder/Delone/Basic.lean:66` | Carrier with positive packing radius and a covering radius; stronger than local finiteness. |
| `DiscreteTiling.Prototile`, `DiscreteTiling.PlacedTile` | `Mathlib/Combinatorics/Tiling/Tile.lean:79`, line 142 | Tiles and placed copies under an action, not a partition/tiling predicate. |
| `OnePoint.instGLAction` | `Mathlib/Topology/Compactification/OnePoint/ProjectiveLine.lean:106` | GL₂ action on the projective line represented by `OnePoint`; no new Möbius action is declared here. |
| `convexHull_add` | `Mathlib/Analysis/Convex/Combination.lean:476` | Hull of a pointwise sum equals the sum of hulls; no nonemptiness implied. |
| `TauCeti.isConvexPolyhedron_and_isBounded_iff_convexHull` | `TauCeti/Analysis/Convex/Polyhedron/MinkowskiWeyl.lean:124` | Finite-dimensional real normed spaces; includes empty hulls. The roadmap separately imposes nonempty interior. |
| `TauCeti.IsConvexPolyhedron.finite_setOf_isExposed` | `TauCeti/Analysis/Convex/Polyhedron/Face.lean:191` | Finiteness of exposed faces. |
| `TauCeti.IsConvexPolyhedron.intrinsicFrontier_eq_sUnion_facets` | `TauCeti/Analysis/Convex/Polyhedron/Facet.lean:207` | Intrinsic frontier as union of nonempty exposed facets; full dimension identifies it with the ordinary frontier in §§1.6 and 3.1. |
| `TauCeti.SimplePolygon` | `TauCeti/Geometry/Polygon/Simple.lean:823` | Bundled simple polygon; convexity and angular ordering are the bridge required in §1.6. |
| `TauCeti.IsJordanCurve`, `TauCeti.filledHull` | `TauCeti/Topology/JordanCurve/Basic.lean:110`; `TauCeti/Topology/FilledHull.lean:110` | Homeomorphism with `Circle`; points whose complement component is bounded. Neither is an opaque placeholder. |
| `ZLattice.covolume.tendsto_card_div_pow''` | `Mathlib/Algebra/Module/ZLattice/Covolume.lean:230` | Counting for bounded measurable sets with null frontier in lattice coordinates. Balls meet these hypotheses; translation-uniformity uses bounded fundamental-cell error estimates. |
| `TauCeti.LocallyFiniteMeasure`, `TauCeti.PointMeasure`, `TauCeti.PointMeasure.count` | `TauCeti/MeasureTheory/Measure/LocallyFiniteMeasure/Basic.lean:53`; `TauCeti/MeasureTheory/Measure/PointMeasure/Basic.lean:76`, line 233 | Finiteness on compact sets; integer-valued measures; ℕ∞ counts. Point measures are not automatically simple, which is why the roadmap identifies its sets with simple point measures. |
| `TauCeti.LocallyFiniteMeasure.tendsto_iff_forall_integral_tendsto` | `TauCeti/MeasureTheory/Measure/LocallyFiniteMeasure/Topology.lean:64` | Test-function formulation of vague convergence used in §4.2. |
| `ZLattice.dual`, `SchwartzMap.tsum_eq_tsum_dual_fourier` | `TauCeti/Algebra/Module/ZLattice/Dual.lean:120`; `TauCeti/Analysis/Fourier/Poisson/Lattice.lean:341` | Integer-pairing dual and inverse-covolume coefficient. The phase is positive at a translate; at translate zero the exact formula used here follows. |
| `Matrix.finrank_span_range_row` | `Mathlib/LinearAlgebra/Matrix/Rank.lean:596` | Equality of matrix rank and row-span dimension over a field with finite rows and columns; all such hypotheses hold in §6.3. |
| `LinearIndepOn`, `AlgebraicIndependent` | `Mathlib/LinearAlgebra/LinearIndependent/Defs.lean:122`; `Mathlib/RingTheory/AlgebraicIndependent/Defs.lean:53` | Independence on a subtype and polynomial algebraic independence; no generic-rigidity theorem already present. |
| `TauCeti.RepresentsLaplaceOnIoi` | `TauCeti/Analysis/CompletelyMonotone/Laplace/Representation.lean:614` | Integrability of each positive-parameter exponential and equality with the Laplace transform. It does not require a finite measure. |
| `TauCeti.exists_representsLaplaceOnIoi_of_isCompletelyMonotoneOnIoi` | `TauCeti/Analysis/CompletelyMonotone/Bernstein/OpenHalfLine.lean:214` | The open-half-line representation needed for inverse powers, rather than only the finite-measure closed-half-line theorem. |

The closed-half-line and shift declarations in §7.2 also resolve in `TauCeti/Analysis/CompletelyMonotone/Basic.lean` (lines 193, 329, 430, 454) and `TauCeti/Analysis/CompletelyMonotone/Bernstein/Theorem.lean:123`. `Summable` and `HasCompactSupport` are generated additive declarations; `law_cos` is an alias, so absence of a literal declaration header is not absence from the pin.

### Suppliers, ownership and order

Every cross-roadmap supplier citation was reopened. Paths in this table are the named roadmap's `TauCetiRoadmap/<Name>/README.md`, except ConformalMapping, which is `Completed/ConformalMapping/README.md`. Line numbers for open roadmaps refer to their README, not the extra header printed by the retrieval tool.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.6 | MathematicalBilliards §7.1 | Yes, main, line 553 | Yes | A simple polygon gives a table without holes, line 562. |
| 1.9 | ConformalMapping §5.3 | Yes, completed, line 787 | Yes | Exactly two complement components; bounded component is filled hull minus curve, lines 789–809. |
| 1.10 | EllipticIntegrals §8.1 | Yes, main, line 925 | Yes | a cos t+i b sin t and e=√(1−b²/a²), with hypotheses covering 0<b≤a. |
| 3.2 | LatticePackingsAndPerfectForms §3.1 | Yes, main, line 714 | Yes | Compact full-dimensional Voronoi polytope and its lattice tiling. |
| 3.3 | LatticePackingsAndPerfectForms §3.1 | Yes, main, line 714 | Yes | Coordinate cell defined by A[x]≤A[x−v], line 716; BᵀB gives the required comparison. |
| 4.1 | SpatialPointProcessFoundations §1.1 | Yes, main, line 75 | Yes | Locally finite point measures and their counts. |
| 4.2 | SpatialPointProcessFoundations §1.2 | Yes, main, line 104 | Yes | Vague topology and its Polish property, hence Hausdorffness in the Euclidean setting. |
| 4.3 | ThetaSeries §1.1 | Yes, main, line 261 | Yes | Poisson summation with inverse covolume and the pinned Fourier convention. |
| 6.3 | GradedPosetsAndGeometricLattices §2.4 | Yes, new-roadmap pull request 6060, head 2b09c67, line 418 | Yes | Finite vector family over a division ring, existence/uniqueness of its linear matroid and span-rank formula, lines 420–426. |
| 6.4 | TuttePolynomialAndArrangements §4.1 | Yes, main, line 391 | Yes | Graphic matroid independent sets are forests. |
| 6.5 | TuttePolynomialAndArrangements §4.1 | Yes, main, line 391 | Yes | Rank plus number of connected components equals #V, line 399. |
| 7.2 | SpecialFunctionsTheta §1.1 | Yes, main, line 149 | Yes | Bilateral θ₄ series, q=exp(iπτ), line 154. At τ=it/π this gives exp(−t). |

The comparison citations also resolve: CombinatorialConvexPolytopes, pull request 4859, Conventions and §2.4; BodiesOfConstantWidth, pull request 3360, Conventions, lines 62–65; SwitchingGamesForestCountsAndBracedGrids, pull request 3461, Conventions and §4.0, lines 72–78 and 453–455; KleinianGroups §0.1, line 95; RulerAndCompassConstructions §2.2, line 123; AlmostPeriodicityAndBohrSets Layer 8, line 907. The first three comparisons are not silently made suppliers of later-owned theory. The only unresolved named comparison is the inherited EllipsoidalFiguresOfEquilibrium attribution, discussed below.

The dependency check returned:

```text
depcheck: 73 roadmaps, 263 edges, 0 problem(s)
```

The section check returned:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GradedPosetsAndGeometricLattices (#6060 at 2b09c67)
sections: 0 finding(s) against 200acc069435 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No upward edge, cycle, unresolved section or supplier gap was found. All Needs paragraphs contain prerequisites, and the dependencies of the repaired sections are unchanged. The addition record is the package's own §1.6 under the convex-polygon slug; it introduces no file in another roadmap. Its placement and the sentence naming CombinatorialConvexPolytopes as the eventual home match the specified ownership decision.

There is no copy of this roadmap on main, no conflicting open change to its folder, and no dropped or revision-only cited id in the supplied overlap facts. Searches by object covered hypocycloids, circle bends and Descartes configurations, Apollonian packings, translational tilings, periodicity, parallelohedra, point-set autocorrelation and diffraction, rigidity matrices and matroids, and periodic lattice charges. The related library hits concern the rule of signs, ultrametric triangles, function autocorrelations, or generic matrix operations, not these targets. The existing isosceles-angle theorem, polygon/simple-polygon carriers, convex-polyhedron theory, point-measure theory, lattice Voronoi cells and linear matroids are cited rather than rebuilt.

Overlap check: read CombinatorialConvexPolytopes, PlanarLinkagesAndPolygonSpaces, DelaunayTriangulations, BodiesOfConstantWidth, CotangentLaplacianOfPlanarTriangulations, DimerModelsAndLozengeTilings, RandomTessellations and MathematicalBilliards; convex polytopes/faces belong to Tau Ceti and CombinatorialConvexPolytopes, with the authorised simple-boundary bridge here in §1.6; planar flexes belong to SwitchingGamesForestCountsAndBracedGrids; Reuleaux polygons to BodiesOfConstantWidth; polygonal tables to MathematicalBilliards; lattice Voronoi cells to LatticePackingsAndPerfectForms; deterministic tessellations to RandomTessellations. The one-tile translational partitions, arbitrary-dimensional rigidity matrices and circle configurations here do not duplicate the neighbouring triangulation, cotangent-energy, linkage or lozenge-tiling targets.

### Downstream use

Downstream use: generic rigidity in GJKV25 §2.1, 5 clauses: finite simple graph → Mathlib `SimpleGraph`; generic placement → §6.4 `IsGenericPlacement`; edge rows → §6.2 `rigidityMatrix`; matroid/rank → §6.3 and GradedPosetsAndGeometricLattices §2.4; spanning in the complete graph → §6.5, independent of placement by `linearIndepOn_rigidityMatrix_iff`. The generic and dimension-one statements elaborate on the actual graph edge subtype.

Downstream use: missing curvatures in HKRS24 §1.2, 5 clauses: packing → §5.4; integral and primitive → §5.6; signed curvature → §5.1; admissible congruence classes → §5.7; nonoccurrence → §5.7. The Lean acceptance statements use actual oriented circles and reachable configurations; no unconnected free predicate substitutes for them.

Downstream use: Born's problem in BFS26 A.4, 5 clauses: lattice/period cell → Mathlib `IsZLattice` and §7.1; admissible charges → §7.1; interaction represented on positive squared distances → `TauCeti.RepresentsLaplaceOnIoi`; period-independent energy → §7.2 `ionicEnergy_mul_period`; Gaussian mixture → §7.2 `ionicEnergy_eq_integral`. The last two signatures elaborate with the explicit full-lattice, positive-period and absolute-summability assumptions. The paper's diagonal convention is accounted for by the p(0) clause, not silently changed.

### Fidelity to the filed text

The 32 entries of the filed text, board issue 41460, were compared definition by definition, including their Checks, hypotheses, status and cross-roadmap comparisons. The following compact mapping records the comparison; “reworded” includes a precise formulation and the explicitly stated elementary generalisation with the filed special case retained.

| Filed entry in board issue 41460 | Package section | Result |
|---|---|---|
| Isosceles triangle | 1.1 | Reworded; apex-specific predicate retains the existential definition and plane case. |
| Obtuse triangle | 1.2 | Reworded. |
| Superequilateral triangle | 1.3 | Reworded, with both sub- and superequilateral cases. |
| Regular polygon | 1.4 | corrected: F04 for positive Reuleaux width; n=2 and all filed Checks retained. |
| Rectangle | 1.5 | Reworded; native axis-parallel rectangle cited as a special case. |
| Incircle of a polygon | 1.7, supported by 1.6 | Reworded; Pitot's converse retains its status as a theorem outside the targets. |
| Bicentric polygon | 1.8 | Reworded. |
| Hypocycloid | 1.9 | Reworded; rolling and rational parametrisations both present. |
| Eccentricity of an ellipse | 1.10 | Reworded; both filed comparisons retained. |
| Translational tiling | 2.1 | Reworded; discrete and measurable forms both present. |
| Periodic set | 2.2 | Filed nonzero-period condition is (b), named one-periodic to agree with GT24; (c) separately defines its weak periodicity. No filed condition is lost. |
| Parallelohedron | 3.2 | Reworded; Voronoi example cited from LatticePackingsAndPerfectForms §3.1. |
| Affinely Voronoi parallelohedron | 3.3 | Reworded; coordinate and Euclidean-lattice formulations both present. |
| Lattice of a parallelohedron | 3.4 | Reworded; centred symmetric case explicitly recovers twice each facet centre. |
| Free direction | 3.5 | Reworded; length independence remains a theorem outside the definition. |
| Aperiodic tile | 2.3 | Moved; finite discrete case retained within the general definition. |
| Asymptotic density | 4.1 | Reworded. |
| Autocorrelation measure | 4.2 | Reworded; real radii and chosen van Hove averaging retained. |
| Diffraction measure | 4.3 | Reworded; transform normalisation retained. |
| Stealthy hyperuniform point set | 4.5, supported by 4.4 | corrected: F03, at least one coset; the empty union is the negative control. |
| Apollonian circle packing | 5.4, supported by 5.3 | Reworded; the two source statements about parabolic generators are separately recorded, as already checked in the preceding round. |
| Apollonian group | 5.5 | Reworded; swaps in place retain the ordered orbit statement. |
| Integral Apollonian packing | 5.6 | Reworded; current repair changes only the lemma page range. |
| Missing curvature | 5.7 | Reworded. |
| Oriented curvature | 5.1 | Moved; all three interior types and the zero bend of a line retained. |
| Descartes quadruple | 5.2 | Reworded; positive sum retained. |
| Edge function | 6.1 | Reworded; planar-framework comparison retained. |
| Rigidity matrix | 6.2 | Reworded; half-Jacobian and planar-kernel comparisons retained. |
| Generic rigidity matroid | 6.4, supported by 6.3 | Reworded; generic independence, restriction and the graphic special case retained. |
| Generically rigid graph | 6.5 | Reworded; spanning definition and filed n≥d+1 count remain, alongside the n≥d refinement. |
| Periodic charge distribution | 7.1 | Reworded. |
| Ionic crystal energy | 7.2 | Reworded; admissible-charge definition retained alongside the general periodic-charge identities; earlier finite/infinite diagonal correction retained. |

No filed statement has been made conjectural or conditional on a new research hypothesis. Source citations are versioned in the manifest. The additional definition names used as destinations in the filed text, such as TranslationalTilings and ApollonianCirclePackings, are realised by this dictionary's corresponding sections, rather than replaced by a different theory. The mathematical corrections F03/F04 were checked against the recorded findings and their repaired examples.

Filed text: 32 sections compared; departures: none

### Beyond the filed text

The five supporting sections are convex polygons (§1.6), facet/centre preliminaries (§3.1), hyperuniformity (§4.4), Descartes configurations (§5.3), and the matrix specialisation of the supplier's linear matroid (§6.3). Further additions are the elementary API, explicit generality and convergence hypotheses, the hypocycloid topology targets, and the four groups of Lean headline statements. This repair adds the non-ergodic mixture Check and the precise ergodic comparison; it changes no filed definition.

### Principles, source independence and scope

There is no route-specific restriction, computational procedure, admitted data, source-derived layer sequence or re-planning of a roadmap on main. The finite arithmetic examples are Checks. The seven layers group prerequisites by their mathematical consumers: the analytic chain density → autocorrelation → diffraction is forced by §§4.1–4.3; the circle-configuration and rigidity chains are separately forced by their Needs lines. The body remains a mathematical dictionary. `core = true` is appropriate for its geometry, combinatorics and analysis.

I compared the 14 readable sampled passages and ten further passages (§§1.1, 1.3, 1.5, 1.8, 2.3, 3.1, 3.4, 4.4, 5.3, 5.6) with their source wording. The comparisons cover definitions, remarks and proof explanations. Formulae, bibliographic titles and short fixed terminology account for the shared runs of words; no borrowed explanatory passage, table, figure or exercise sequence was found. A seven-word comparison across the cached texts was used only as a lead, followed by reading the matches. The largest cited source, HKRS24, has contents §§1–6 and Appendix A (HKRS24 lines 15–24); its local–global obstruction sequence is not the seven-layer dictionary, and even Layer 5 does not follow that sequence. No declaration appears adapted from an unpinned external formalisation.

Source independence: 24 passages compared with 16 readable sources; no copied expression found. Largest share HKRS24, 10 of 82 keyed citations before References; contents compared with HKRS24: independent. McM26's wording was not testable because its full text is unavailable.

Research link: The dictionary supplies the notions used in Haag–Kertzer–Rickards–Stange's local–global counterexamples (2024), Garamvölgyi–Jordán–Király–Villányi's rigid-subgraph results (2025), and Bétermin–Faulhuber–Steinerberger's lattice-sum variational principle (2026). This is supported by README motivation and HKRS24 §1.2, GJKV25 §2.1 and BFS26 A.4.

Scope: mainstream mathematics — geometry and analysis; LMW02, American Mathematical Monthly 109 (2002); HKRS24, Annals 200 (2024); GJKV25, Forum Math. Pi 13 (2025); BFS26, Forum Math. Pi 14 (2026); McM26, Inventiones 244 (2026). Venues verified from journal metadata; McM26's text remains uncertified.

The venue checks used the journal records for [LMW02](https://www.tandfonline.com/doi/abs/10.1080/00029890.2002.11920896), [HKRS24](https://annals.math.princeton.edu/2024/200-2/p06), [GJKV25](https://www.cambridge.org/core/journals/forum-of-mathematics-pi/article/highly-connected-orientations-from-edgedisjoint-rigid-subgraphs/A453E69733A17E576589B5B6EE77E7B4), [BFS26](https://www.cambridge.org/core/journals/forum-of-mathematics-pi/article/variational-principle-for-gaussian-lattice-sums/32BFCFF6F2378F378ECCB25388A7C060), and [McM26](https://link.springer.com/article/10.1007/s00222-026-01405-9). The subject is mathematics: the ionic-crystal portion states convergent lattice-sum identities, not physical predictions or units. No source is presented as the operator's personal theory; the supplied package does not identify a mathematical author to match against the paper authors. The lowest carriers—triangles, matrices, measures and lattices—already exist at the pins.

## Not verifiable

- McM26, used in §1.9, remains settled as uncertified. The publisher metadata confirms the venue but does not provide the article text; its exact hypocycloid passage and wording could not be checked. It was not requested again.
- The hyperuniformity limit displayed after the diffraction definition in AKKV25 Definition 2.8(2), p. 7, is damaged in the cached OCR (lines 326–327). The transform definition itself is readable at lines 317–325; the repaired process comparison and its normalisation were independently read in BH24. Local PDF-rendering utilities were unavailable, so this report does not claim a fresh visual certification of that display.
- EllipsoidalFiguresOfEquilibrium (Conventions), mentioned in the last Check of §1.10, has no readable roadmap in the supplied main/open/board context. This inherited filed attribution supplies no prerequisite. Its mathematical comparison is independently correct for a spheroid of positive equatorial radius: 1−b²/a²=e² and e≥0.
- The paper-author/package-author comparison cannot establish an identity match because the package author's mathematical identity is not supplied. No personal source or external Lean reuse was observed.

Automatic checks set aside as false positives: `OrientedCircle.IsTangentDisjoint` is declared in this package and was checked with its full namespace. The library's topological `interior` is not a duplicate of this package's `OrientedCircle.interior`. Generated additive declarations and the `law_cos` alias were resolved at the pin.

## Source issues

- **Error** in BH24 at §3.1, equation (3.1), printed p. 11: the source says centred diffraction tends to zero on shrinking identity neighbourhoods for any invariant process; it should be restricted to ergodic processes, as Proposition 2.5 is; affects nothing.
- **Misprint** in GT24 at §1.1, printed p. 2: the source says translates are indexed by all Euclidean space and calls Λ a tiling set by Λ; it should index translates by Λ and name Σ as the tile; affects nothing.
- **Misprint** in GLMWY03 at Lemma 3.1(i), proof, printed p. 14: the source says the sum of two squared differences equals the product of the pair sums; it should equal twice that product, giving 10 rather than 5 on (−1,2,2,3); affects the proof.

## For the human reviewers

- McM26 is cited for §1.9 but remains unread and uncertified. Its publisher confirms Inventiones mathematicae 244 (2026), 769–814; the wording and the exact source locator were not compared. No renewed source request is made.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "5bec7d1c6a94080b9a2ad92d5476367ab6668a08", "job": "REV-PKG-DiscreteAndEuclideanGeometryDictionary~3", "model": "gpt-6-astra", "supplier_gaps": "add", "worker": "chris-3"} -->
