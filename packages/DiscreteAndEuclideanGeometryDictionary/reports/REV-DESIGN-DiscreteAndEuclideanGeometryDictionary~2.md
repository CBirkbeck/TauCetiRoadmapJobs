<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41714#issuecomment-7925076042 -->
Review (codex) of 33ae36a

Verdict: needs_changes

**Source independence:** 20 selected passages compared with 16 readable sources; no copied prose, figure or source-arranged list was identified. Counting all source-key mentions, including references and consumer tables, HKRS24 has the largest share, 11 of 99. Its contents (§§0–6 and appendix: local-global statements, residue classes, quadratic and quartic obstructions, computations) do not map onto these seven mathematical layers. The relevant dependencies force the local definition-to-application order. McM26 wording and contents could not be compared.

**Research link:** The opened GJKV25 §2.1 uses generic rigidity for highly connected orientations; HKRS24 §1.2 uses admissible and missing curvatures in Apollonian local-global counterexamples; BFS26 Appendix A.4 uses the charge and energy definitions in a lattice variational principle. These are the research uses named by the README, rather than proofs added to this dictionary.

**Scope:** mainstream mathematics — headline sources: GJKV25, Forum of Mathematics, Pi 13 (2025); BFS26, Pi 14 (2026); GLMWY03, Journal of Number Theory 100 (2003); GLMWY05, Discrete & Computational Geometry 34 (2005); McM26, Inventiones mathematicae 244 (2026). Publisher records and author bibliographies verify the venues; native geometry, matrices and measures provide library contact.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) Full dimensionality of a Minkowski sum requires the other summand to be nonempty.

   The general assertion in the Minkowski-sums bullet of §3.1, lines 557–559 of `packages/DiscreteAndEuclideanGeometryDictionary/design/README.md`, would give implementers a false theorem: the sum of two convex polytopes is said to be full-dimensional “when one summand is.” The layer's convention at line 525 admits the convex hull of every finite set. Put P = [0,1]² and Q = convexHull ∅ = ∅. Then interior(P) is nonempty, but P + Q = ∅ and interior(P + Q) = ∅. This is also the convention explicitly stated in `TauCetiRoadmap/CombinatorialConvexPolytopes/README.md`, Conventions, lines 41–48, at pull request 4859. At the Mathlib pin, `convexHull_empty` in `Mathlib/Analysis/Convex/Hull.lean`, line 84, confirms the empty case.

   Keep the closure statement for arbitrary polytopes, and qualify its full-dimensionality clause: “full-dimensional when one summand is full-dimensional and the other is nonempty.” The nonemptiness attached earlier to the argument of b(Q) should be repeated in this independently quantified assertion about two polytopes. With Q = {q}, the sum contains the translate P + q and has nonempty interior; with Q = ∅, the repaired hypothesis fails. This changes neither the chosen polytope convention nor the barycentre construction.

2. **F02** (P2) The ellipse entry drops the attribution required by the filed comparison.

   The eccentricity entry carries the spheroid calculation but no longer carries the comparison that the filer named. The filed text, “Eccentricity of an ellipse”, board issue 41460, identifies the meridional eccentricity with that of **EllipsoidalFiguresOfEquilibrium, Conventions**, as well as identifying the modulus of EllipticIntegrals §8.1. In `packages/DiscreteAndEuclideanGeometryDictionary/design/README.md`, §1.10, lines 368–396, the EllipticIntegrals comparison remains and the spheroid becomes an unattributed Check. The design report's corresponding filed-text row explicitly records the first citation as NOT CARRIED. Neither the previous findings nor their repair authorises this departure.

   Retain the named meridional comparison as an attribution in §1.10, without making the unavailable roadmap an active supplier or claiming that it has merged. For example, identify the spheroid Check as the comparison filed under “EllipsoidalFiguresOfEquilibrium, Conventions”; the formula itself already stands correctly. The current main, open-roadmap and board-package indexes provide no available text under that name, so this finding is about fidelity to the readable filed specification, not about the correctness of an unopened source or a demand to construct that supplier. At R = 2 and e = 3/5 the section has semiaxes 2 and 8/5, focal half-distance 6/5, and eccentricity 3/5, so restoring the attribution requires no mathematical change.

**Summary.** All five findings from the previous review are repaired. Two findings remain in this review: the unrestricted full-dimensionality assertion for Minkowski sums admits an empty summand, and the filed ellipse comparison loses its named attribution. There is one small correction and no format notes; the mathematical examples, sampled locators and supplier checks otherwise support the design, subject to the verification limits below.

## C01 — Tau Ceti already supplies the open-half-line Bernstein interface used in §7.2.

The completely-monotone-interactions bullet, README lines 1367–1375, develops a shifted closed-half-line description and the resulting tilted representing measure without naming the existing open-half-line interface. At the pin, `TauCeti.IsCompletelyMonotoneOnIoi` is defined in `TauCeti/Analysis/CompletelyMonotone/Basic.lean`, line 329. Its positive-shift theorem at line 430 and `TauCeti.isCompletelyMonotoneOnIoi_of_forall_comp_add_const` at line 454 identify the README's condition with the native one, using the closed-to-open implication at line 421. `TauCeti.exists_representsLaplaceOnIoi_of_isCompletelyMonotoneOnIoi`, in `TauCeti/Analysis/CompletelyMonotone/Bernstein/OpenHalfLine.lean`, line 214, already gives the positive, possibly infinite representing measure on all positive arguments.

Cite these declarations in the supplier contract and identify the shift discussion as an application of them. The energy interchange remains this roadmap's target. The stated construction is mathematically sound: for p(s) = 1/s, shifting by m = 1 gives the finite measure with density e⁻ᵗ and total mass 1; undoing the tilt gives Lebesgue measure and ∫₀∞ e⁻ˢᵗ dt = 1/s. No new Bernstein representation theorem or definition is needed.

## Verified sound

The review covered the seven layers and 37 numbered sections, the plan, the 18-entry source manifest, the previous findings and repair, and all 32 filed definition entries. The previously computed adversarial rows were used only for unchanged assertions; the repaired statements and their added examples were recomputed. There are no supplier additions outside the package to review. The convex-polygon record in the plan is resolved by this roadmap's own §1.6, with the stipulated ownership explanation; it is not an outstanding supplier contract.

### Earlier findings and the repaired patterns

| Earlier remark | Repaired passage in the README | Verification and disposition |
|---|---|---|
| F01 | §4.2, line 748: “compact sets A_k of positive volume (finite, by compactness)”; line 770: “Closed balls … with R_k > 0” | Repaired. Empty windows fail positivity; compact Euclidean windows have finite volume. The closed-ball comparison now requires convergence over real radii and gives the nonnegative pair-sum sandwich. Its new sequence-only counterexample was checked below. |
| F02 | §4.3, line 824: “bounded uniformly in R ≥ 1 and z ∈ ℝᵈ” | Repaired. The covering argument is uniform in the centre and in large radius; the small-radius integer-lattice counterexample remains as a negative control. All later uses concern the limit at infinity. |
| F03 | §4.5, line 892: “A union of m ≥ 1 distinct cosets” | Repaired. The central atom is (m/covol L)² > 0. The empty union is explicitly excluded from stealthiness. Empty periodic sets in §2.2 make no such claim. The repair records corrected: F03 for the filed Check. |
| F04 | §1.4, line 189: “For n ≥ 2 and w > 0” | Repaired. The denominator is positive and the radius is positive. The zero-width family is separately distinguished; the other regular-polygon assertions retain r > 0. The repair records corrected: F04. |
| F05 | §6.3, lines 1216–1218: “the linear matroid of GradedPosetsAndGeometricLattices §2.4 … for the field ℝ, the vector space κ → ℝ and the family of rows” | Repaired. The supplier states existence, uniqueness and the span-rank formula over a division ring. The matrix-rank comparison is a specialisation, not a second general construction. The plan follows this ownership. |
| C01 | §1.1, lines 92–94: “nothing beyond the application is proved here” | Repaired. `EuclideanGeometry.angle_eq_angle_of_dist_eq` already supplies the equality. |
| N01 | Scope and ownership, convex-polygon and row-matroid paragraphs | Repaired. They describe mathematical ownership without the former gap-entry bookkeeping. |

The same degeneracy patterns were checked elsewhere: n = 2 regular polygons, zero widths, empty finite families, empty diffraction, N = 1 charges and nonpositive radii. All substantive local denominators have the stated positive-radius, positive-volume, nonzero-determinant or positive-covolume condition. R01 is the remaining empty-object issue in the universal polytope assertion.

### Seeded locators and source support

The source versions are those recorded in `sources.toml`; page numbers below are printed numbers, not extraction-page offsets. A source's use of a definition is distinguished from a proof of the additional elementary API.

| Sampled target | Text opened at its locator | Result |
|---|---|---|
| 1.2 Obtuse triangle | JM20 §1, p. 1, and §13.4, p. 27; lines 14–31 and 1293–1323 | Obtuse triangles and the boundary critical-point application agree. The angle/side criterion is supplied by the law of cosines, not asserted to be a new theorem of JM20. |
| 1.4 Regular polygon | GL26 §1, p. 2; lines 80–83 | Two rotated regular (d+1)-gons occur in the pinwheel construction, including d = 1. The coordinate and side-length API is elementary additional mathematics. |
| 1.5 Rectangle | Hag26 §2, p. 3; lines 85–95 | Open rectangles with a selected longest-side direction; arbitrary aspect ratios are allowed. The dictionary retains squares and their nonunique long-side direction. |
| 1.7 Incircle and tangential polygon | KM26 Definition 1.3, p. 2; lines 71–76 | The source's bicentric quadrilaterals have the stated incircle and circumcircle. General convex polygons, uniqueness and tangent-length consequences are additions rather than claims that Definition 1.3 proves them. |
| 1.10 Eccentricity | DLMF §19.30, equation 19.30.4 and text after 19.30.5; lines 161–166 and 228–237 | k² = 1−b²/a², with k the eccentricity. Foci and similarity invariance are elementary additions. R02 concerns the separate filed attribution. |
| 3.1 Facets and symmetry | Gar25 Definition 2.1 and the following Minkowski–Venkov conditions, p. 5; lines 183–211 | Central symmetry of a parallelohedron and its facets occurs here. The general barycentre API is supported by finite convex geometry; the source does not prove the unrestricted full-dimensionality sentence in R01. |
| 3.2 Parallelohedron | Gar25 Definition 2.1, p. 5; lines 183–211 | Translational tiling by a convex polytope is the defining property. Face-to-face lattice tiling and the symmetry characterisation are separate theorems, not silently imposed hypotheses. |
| 4.2 Autocorrelation | AKKV25 Definition 2.8(2), p. 7; lines 317–325 | Both points are truncated before forming x−y and the normalisation is by the window volume. The van Hove extension is additional. |
| 4.3 Diffraction | AKKV25 Definition 2.8(2), p. 7; lines 324–331 | Distributional Fourier transform of the autocorrelation; a structure-factor density is not available for every diffraction measure. The README correctly uses a measure and states temperate-growth requirements. The damaged displayed spectral criterion is listed below as not verifiable from this extraction. |
| 4.5 Stealthiness | AKKV25 paragraph after Definition 2.8, p. 7; lines 332–333 | The origin is an isolated point belonging to the support; merely having a punctured spectral gap is insufficient for the zero measure. |
| 5.1 Oriented generalised circle | LMW02 §1, p. 2; lines 49–62 | Interior/exterior signs and zero bend for a line agree. LMW02 also allows simultaneous reversal; the dictionary explicitly chooses the disjoint-interior orientation used for positive-sum quadruples. |
| 5.7 Missing curvature | HKRS24 §1.2, p. 3, and Proposition 2.1, p. 4; lines 1859–1888 and 1949 onward | Admissibility uses the packing's residue classes modulo 24. Missing curvature additionally requires actual nonoccurrence; the local condition is not promoted to a local-global theorem. |
| 6.2 Rigidity matrix | GJKV25 §2.1, p. 4; lines 129–145 | The source uses the Jacobian of squared edge lengths. The dictionary explicitly takes one half of it; row independence is unchanged. |
| 6.4 Generic rigidity matroid | GJKV25 §2.1, p. 4; lines 129–157 | Algebraically independent coordinates determine the same independence system, with the rank bound and dimension-one comparison as stated. Empty graphs and the n < d boundary were separately tested. |
| 7.2 Ionic energy | BFS26 Appendix A.4, pp. 47–48, especially (A.3); lines 3054–3070 | Neutrality and square normalisation are as stated. (A.3) includes the diagonal: the README's filed off-diagonal energy differs by p(0) when finite, correctly stated explicitly. |

Additional wording and context comparisons used CGY26 §1.1, p. 3 (the triangle classes), GT24 §1.1, pp. 1–2 (tilings and periodicity), BH24 §1.1, pp. 1–2 (geometric and spectral hyperuniformity), GLMWY05 Appendix B, pp. 35–37 (the Möbius description), and GLMWY03 Definition 3.2 and Theorem 3.2, pp. 15–16 (root quadruples). The numerical packing checks below do not assume a local-global theorem. The root result is cited background, not an algorithm to be implemented by the dictionary.

### Computed adversarial witnesses

This table records the seeded targets, all headline groups, all repaired patterns and both new findings. Unchanged sections not displayed here were reviewed using their definitions, their dependencies and the earlier review's computed rows. A numerical witness checks conventions and counterexamples; the general arguments were read as well.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1–1.3 triangle classes | (0,0),(2,0),(1,3); right isosceles | legs² = 10, base² = 4, apex cosine = 4/5 > 1/2; right-isosceles base² = 2 > 1 and apex π/2 > π/3 | Sub-/superequilateral inequalities have the correct direction | none |
| 1.2 obtuseness | (0,0),(1,0),(−1,1); side lengths 2,3,4; 3,4,5 | angle at 0 = 3π/4; 16 > 4+9; 25 = 9+16 gives a right angle, not an obtuse one | Strict criterion and uniqueness agree | none |
| 1.4 regularity and repaired width | n = 2,3,4,6, r = 1; w = 0; n = 3,w = 1 | chord lengths 2,√3,√2,1 = 2sin(π/n); w = 0 gives radius 0; positive example radius 1/√3 | Degenerate family excluded by repaired comparison | none |
| 1.5 rectangle | sides 2 and 1; square at angle π/4 distorted by diag(2,1) | area 2, aspect 2, circumradius² = 5/4; distorted adjacent edge dot product −3 rather than 0 | Orthonormality is essential; square direction ambiguity retained | none |
| 1.6 polygon | square; three collinear vertices | square has 4 extreme points and 4 sides; collinear hull has empty plane interior and affine dimension 1 | The full-dimensional condition excludes the wrong boundary model | none |
| 1.7 incircle | 3–4–5 triangle; rhombus in the README; 1×2 rectangle | inradius 1; rhombus inradius 2/√5; opposite sums in the rectangle are 2 and 4 | Tangency and negative control agree | none |
| 1.8 bicentric kite | (0,1),(√3/2,1/2),(0,−1),(−√3/2,1/2) | all vertex norms 1; side lengths 1,√3,√3,1; centre (0,2−√3) has distance (3−√3)/2 to all four side lines | Positive inradius and cyclicity, without being a square | none |
| 1.9 hypocycloid headline | n = 3, z = ±1; n = 4,z = i | Φ₃(1)=3/2, Φ₃(−1)=−1/2; (3/4)Φ₄(i)=i; cusp derivative 1−1=0 | Injectivity proof's equality case forces z=w for n≥3; n=2 would identify z and z⁻¹ on the circle | none |
| 1.10 ellipse and filed comparison | a=2,b=√3; a=b=1; spheroid R=2,e=3/5 | c=1,e=1/2, focal sum at (2,0) =1+3=4; circle e=0; meridian b=8/5,c=6/5,c/a=3/5 | Mathematics agrees; attribution omitted | R02 |
| 2.1–2.2 tiling and periodicity | 2ℤ with {0,1}; {0,1,3}; ℤ×{0} | residues 0 and 1 occur once; the three possible translates covering 2 intersect the original at 0,1,3; horizontal stabiliser has infinite index | Unique representation and full/one-periodicity distinguished | none |
| 3.1 Minkowski full dimensionality | P=[0,1]², Q=∅; Q={q} | interior(P)≠∅ but P+∅=∅ has empty interior; P+{q}=P+q has area 1 | Unrestricted assertion fails | R01 |
| 3.1–3.2 faces and tiles | [−1,1]²; triangle; unit hexagon | square: 4 vertices, 4 facets, b=0; triangle b=(1/3,1/3) is not a vertex; hexagon area=3√3/2=tiling covolume | Centre/face and tiling checks agree | none |
| 3.3–3.5 affine cells, facet vectors and free directions | centred square; hexagonal lattice; hexagon plus unit horizontal segment | facet vectors ±2e₁,±2e₂ give covolume 4=area; hexagonal Gram determinant 27/4 gives covolume 3√3/2; enlarged hexagon area and lattice determinant both 5√3/2 | Correct scaling and full-dimensional examples | none |
| 4.1 ball conventions | Λ=ℤ, R=2 and 5/2; sparse dyadic blocks | at R=2: open count 3, closed count 5, ratios 3/4 and 5/4; at R=5/2 both counts 5 and ratio 1; sparse-block limiting ratios 1/3 and 1/6 | Open/closed finite counts differ; limits and nonexistence example agree | none |
| 4.2 autocorrelation | Λ=ℤ, fixed difference k; finite Λ | coefficient max(2⌈R⌉−1−abs(k),0)/(2R) →1; finite numerator divided by volume →0 | Both points must be truncated | none |
| 4.2 positive van Hove windows | [−k,k], k>r; empty window; thin rectangles | boundary ratio 4r/(2k)=2r/k→0; empty volume=0 fails hypothesis; width-one rectangle ratio≥1 for r≥1/2 | F01 repair passes and tests the intended condition | none |
| 4.2 new sequence-only counterexample | R=256 and 65536; N=R^(3/2) equally spaced circle points | ordered circle pairs at distance<1: 20480 and 1358954496; divided by πR²: 0.09947184 and 0.10071524, tending to 1/π²≈0.10132118; earlier-circle pairs are O(R), giving O(1/R) after normalisation | Open radii omit the current circle; closed radii have a nonvanishing excess. Deleting occasional points already in ℤ² changes only the lower-order error | none |
| 4.3 Fourier normalisation | Λ=2ℤ; finite Λ | γ=(1/2)δ₂ℤ; its Fourier transform is (1/4)δ_(ℤ/2); finite Λ gives γ=μ=0 | Density is squared in the central Bragg weight | none |
| 4.3 repaired uniform bound | Λ=ℤ, z=0; R=1/2,1/4,1/8; R≥1 | small-radius masses 1,2,4; large-radius mass (2⌈R⌉−1)/(2R)≤3/2 | Bound is correctly restricted to R≥1 | none |
| 4.4–4.5 spectral gap | Λ=2ℤ∪(1+2ℤ)=ℤ; empty union | amplitudes on (1/2)ℤ are 2 at integers and 0 at half-integers; weights 1 and 0; empty union central mass 0 | Nonempty periodic union is stealthy; zero measure is not | none |
| 5.1 orientation | unit interior/exterior circles; a line; inversion | bends +1,−1,0; inversion 2↦1/2 and 1+i↦(1−i)/2 | Signs, zero bend and complex-conjugation convention agree | none |
| 5.2–5.3 Descartes configurations | (−1,2,2,3); (1,1,1,1); strip configuration | 2·18=6²=36; 2·4=8≠16; replacing a strip unit circle gives bend 4 and centre (1,7/4), distances 5/4=1+1/4 to the two neighbouring unit-circle centres | Arithmetic condition and geometric replacement agree | none |
| 5.5 Apollonian headline | swap first entry of (−1,2,2,3), then repeat | new entry 15; 2·242=22²=484; repeat returns −1; gcd is 1 on both sides; a nontrivial slot permutation can change the fixed mod-24 coordinate class | Form, integrality, gcd and ordered-orbit convention agree | none |
| 5.6 circle multiplicity | packing of (−1,2,2,3), distinct circles through bend 30 | bend/count: −1/1, 2/2, 3/2, 6/4, 11/4, 14/4, 15/2, 18/4, 23/4, 26/4, 27/4, 30/4 | Four smallest bends with multiplicity are −1,2,2,3, not the four smallest distinct values | none |
| 5.7 admissibility versus occurrence | roots (−1,2,2,3) and (−3,5,8,8), modulo 24 and bends≤60 | each ordered mod-24 orbit has 40 elements; coordinate residues respectively {2,3,6,11,14,15,18,23} and {0,5,8,12,20,21}; second packing misses 24,36,60 despite their allowed residues | Direct finite orbit and decreasing-bend checks reproduce the README examples without a local-global assumption | none |
| 6.2 matrix factor | one edge with p=(0,1); noncollinear planar triangle; collapsed placement | row (−1,1), Jacobian row (−2,2); triangle rank 3 and nullity 3; collapse rank 0 | Half-Jacobian convention and degeneracy agree | none |
| 6.3 imported row matroid | rows (1,0),(0,1),(1,1); empty/zero rows | pair determinants 1,1,−1; total rank 2; 7 independent subsets; empty rank 0 and zero row a loop | Same objects under supplier and matrix specialisation | none |
| 6.4–6.5 generic rigidity headline | one edge; cycle in dimension 1; K₂ in dimension 3 | edge minor a−b is a nonzero polynomial but vanishes at collapse; cycle row rank n−1; K₂ rank 1 while 3·2−6=0 | Genericity is essential; the n≥d restriction on the usual rank formula is essential | none |
| 7.1 admissibility | alternating charges on ℤ, periods 2 and 4; period 1 | sums 0 and 0; square sums 2 and 4 equal N; period 1 neutrality forces square sum 0≠1 | Period enlargement and forbidden period-one case agree | none |
| 7.2 period and Gaussian headline | t=1, ℤ and ℤ² rock salt; N=2 and 4 | θ₄≈0.300625800869; C₁≈−0.699374199131; C₂≈−0.909624127852; each period gives the same values; adding p(0)=1 restores the diagonal convention | Gaussian product, period normalisation and diagonal term agree; sums through abs(k)=12 suffice for these digits | none |
| 7.2 Bernstein mixture | p(s)=1/s, shifted by m=1 | finite shifted mass ∫e⁻ᵗdt=1; unshifted ∫e⁻ˢᵗdt=1/s; the same integral represents every lattice interaction argument s≥m | Existing native representation covers the use | C01 |

For the genericity equivalence, the determinants of the selected minors are rational polynomials in the finitely many placement coordinates. A nonzero value at one placement makes such a polynomial nonzero; algebraic independence prevents its vanishing at every generic placement. Conversely a generic placement is a placement. In dimension one, nonzero edge differences rescale the oriented incidence rows, so their independence is exactly forest independence. The imported finite-family matroid therefore provides the required carrier without a circular use of generic rigidity.

For the hypocycloid, equality of two exterior values gives an average of n−1 products of inverse powers whose absolute values are at most one. Equality forces all of them to equal one; consecutive terms then force the two points to coincide when n≥3. Properness at infinity and the Jordan theorem give the exterior component and the filled-hull description. This is a direct elementary route in §1.9; it does not rely on an unread proof in McM26.

### Supplier and ownership audit

All cross-roadmap Needs citations were resolved against main, except the explicitly declared new supplier GradedPosetsAndGeometricLattices at its open head. The following table includes the unchanged citations as well as the changed §6.3 citation. Source paths are the named roadmap's `TauCetiRoadmap/<name>/README.md` (including its Completed location when applicable); line numbers identify the inspected statement.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.6 | MathematicalBilliards §7.1 | yes, lines 553–563 | yes | Simple polygon and its boundary/table interpretation; convex ordering is the local supporting target. |
| 1.9 | ConformalMapping §5.3 | yes, lines 787–809 | yes | Jordan separation and the region; injectivity of the particular rational map is proved locally. |
| 1.10 | EllipticIntegrals §8.1 | yes, lines 925–938 | yes | Ellipse semiaxes and modulus with 0<b≤a; the eccentricity identification fits these hypotheses. |
| 3.2 | LatticePackingsAndPerfectForms §3.1 | yes, lines 714–725 | yes | Voronoi cell and its lattice-tiling interpretation. |
| 3.3 | LatticePackingsAndPerfectForms §3.1 | yes, lines 714–725 | yes | Positive-definite quadratic forms and cells; pulling back the inner product gives the stated affine formulation. |
| 4.1 | SpatialPointProcessFoundations §1.1 | yes, lines 75–90 | yes | Locally finite measures and integer-valued point measures; simplicity is additional, as explicitly required here. |
| 4.2 | SpatialPointProcessFoundations §1.2 | yes, lines 104–122 | yes | Vague topology tested by continuous compactly supported functions. Euclidean spaces satisfy the supplier's topological hypotheses. |
| 4.3 | ThetaSeries §1.1 | yes, lines 261–276 | yes | Lattice Poisson summation with the character convention used here; the native lattice theorem supplies the same normalisation. |
| 6.3 | GradedPosetsAndGeometricLattices §2.4 | yes, lines 418–443; pull request 6060, head b831d87 | yes | Finite vector families over division rings; specialise to real rows. Its existence and span-rank targets cover the use. |
| 6.4 | TuttePolynomialAndArrangements §4.1 | yes, lines 391–410 | yes | Cycle matroid on the edge set, forest independence and rank = vertices minus components. |
| 6.5 | TuttePolynomialAndArrangements §4.1 | yes, lines 391–410 | yes | The same rank formula yields the dimension-one connectivity statement, with the empty case treated separately. |
| 7.2 | SpecialFunctionsTheta §1.1 | yes, lines 149–158 | yes | Bilateral θ₄ series and q=exp(iπτ); τ=it/π gives q=e⁻ᵗ. |

The comparison-only citations were also opened: BodiesOfConstantWidth, Conventions, lines 62–66, permits real width and is restricted correctly here; CombinatorialConvexPolytopes, Conventions and §2.4, supplies the polytope terminology and its boundary proof context; SwitchingGamesForestCountsAndBracedGrids §4.0 supplies the planar framework/flex comparison; KleinianGroups §0.1 concerns hyperbolic space, and the dictionary explicitly obtains its sphere action from Mathlib instead. AlmostPeriodicityAndBohrSets Layer 8 is a scope boundary, not a hidden prerequisite. Completed/OneParameterSemigroups is represented by the native completely-monotone declarations. No forbidden roadmap is an active supplier.

The object search covered the main roadmaps, indexed open heads, board-package index and pinned libraries, using both the supplied roadmap search and direct object searches. There is no existing main roadmap under this dictionary's name, no conflicting open head changing it, no dropped cited id, and no new supplier id collision. The supporting convex-polygon, facet-barycentre, hyperuniformity and Descartes-configuration sections provide the specific missing interfaces; the row-matroid section now imports its general owner. Broad convex polytope theory, Voronoi conjectures, point-process probability, Laman's theorem and energy minimisation are not re-planned.

Overlap check: read CombinatorialConvexPolytopes, PlanarLinkagesAndPolygonSpaces, DelaunayTriangulations, BodiesOfConstantWidth, CotangentLaplacianOfPlanarTriangulations, RandomTessellations, MathematicalBilliards and TemperedDistributionsHomogeneousAndPrincipalValue. Convex polytope/face carriers belong to the native library and CombinatorialConvexPolytopes; the specific convex-boundary interface is §1.6 here. Simple polygons belong to the native library/MathematicalBilliards; Reuleaux families to BodiesOfConstantWidth; polygon spaces, triangulations, cotangent weights and random tessellations to their respective named roadmaps. General Dirac-comb Fourier identities belong to TemperedDistributionsHomogeneousAndPrincipalValue §5.2 and native Poisson theory; this dictionary's lattice diffraction is their point-set application. No second ownership was found in the other scopes. The results/headings closest-roadmap list was empty.

The mandatory dependency command returned:

```text
candidate: DiscreteAndEuclideanGeometryDictionary is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
depcheck: 68 roadmaps, 248 edges, 0 problem(s)
```

The mandatory section command returned:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GradedPosetsAndGeometricLattices (#6060 at b831d87)
sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Every Needs paragraph was read separately from these mechanical results. No upward edge, cycle, unresolved section, hidden supplier request or open-revision-only dependency was found.

### Pinned library interfaces

The library reads used Mathlib at `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52` and Tau Ceti at `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`. Representative declarations opened, beyond the supplier table, are:

| Interface | Declaration and pinned file | What was verified |
|---|---|---|
| Triangle angles | `EuclideanGeometry.angle_eq_angle_of_dist_eq`, `Mathlib/Geometry/Euclidean/Triangle.lean:281`; `law_cos` alias at 251 | Base-angle equality already holds from equal distances; law of cosines has the stated sign. |
| Polygon and boundary | `Polygon`, `Mathlib/Geometry/Polygon/Basic.lean:28`; `Polygon.boundary`, line 71 | Vertex sequence and boundary are native; simplicity and a full-dimensional convex hull are not implicit in a bare polygon. |
| Sphere tangency | `EuclideanGeometry.Sphere.IsTangent`, `Mathlib/Geometry/Euclidean/Sphere/Tangent.lean:151` | Tangency supplies a contact point. The dictionary separately requires positive radius; native spheres alone do not. |
| Finite convex hull | `convexHull_empty`, `Mathlib/Analysis/Convex/Hull.lean:84` | Empty finite hulls really are admitted; R01 is not a change of conventions. |
| Convex polyhedra | `TauCeti.isConvexPolyhedron_and_isBounded_iff_convexHull`, `TauCeti/Analysis/Convex/Polyhedron/MinkowskiWeyl.lean:124` | Finite hull/bounded-polyhedron interface is native rather than a new dictionary construction. |
| Lattice carrier | `IsZLattice`, `Mathlib/Algebra/Module/ZLattice/Basic.lean:434` | Discreteness is carried separately from the spanning condition, as the dictionary conventions require. |
| Matrix rank | `Matrix.finrank_span_range_row`, `Mathlib/LinearAlgebra/Matrix/Rank.lean:596` | Finite row/column index types over a field give rank equal to dimension of row span; applies to every restricted row family. |
| Riemann-sphere action | `OnePoint.instGLAction`, `Mathlib/Topology/Compactification/OnePoint/ProjectiveLine.lean:106` | Native action supplies the carrier and transformations; no Kleinian action is fabricated. |
| Distributional Fourier transform | `TemperedDistribution.fourier_apply`, `Mathlib/Analysis/Distribution/TemperedDistribution.lean:483` | The transform acts on the test function with the stated Fourier convention; measure growth is an additional condition. |
| Point measures | `TauCeti.PointMeasure`, `TauCeti/MeasureTheory/Measure/PointMeasure/Basic.lean:76`; count at 233 | Locally finite, integer-valued measures can have multiplicity. Simplicity is correctly explicit here. |
| Vague topology | `TauCeti.LocallyFiniteMeasure`, `TauCeti/MeasureTheory/Measure/LocallyFiniteMeasure/Basic.lean:53` | Compact-set finiteness is built in; the topology is generated by compactly supported continuous integrals. |
| Jordan curve and filled hull | `IsJordanCurve`, `TauCeti/Topology/JordanCurve/Basic.lean:110`; filled hull, `TauCeti/Topology/FilledHull.lean:110` | A homeomorphism with the circle gives a Jordan curve; the filled hull adjoins bounded complementary components. |
| Lattice Poisson theorem | `TauCeti/Analysis/Fourier/Poisson/Lattice.lean:341` | Reciprocal covolume and dual-lattice convention yield the squared-density diffraction formula. |
| Bernstein representation | `TauCeti/Analysis/CompletelyMonotone/Basic.lean:329,430,454`; `TauCeti/Analysis/CompletelyMonotone/Bernstein/OpenHalfLine.lean:214` | Native open-half-line definition and representation exist; C01 identifies the reusable interface. |

The dictionary's prospective names in the plan are not evidence of declarations already available at these pins. This lane contains no `Suggested.lean`, no sorry'd data, no `set_option`, and no acceptance-file padding to probe. Its four headline groups, extracted from the summary, are: generic rigidity independence and the dimension-one comparison; the Apollonian reflection action and ordered orbit; exterior hypocycloid injectivity and the Jordan region; and period independence/Gaussian mixtures of ionic energy. They remain the package-stage acceptance targets. Elaboration: **not available (this lane does not elaborate; say so in the report)**. No build, expanded-binder probe or one-tactic Lean probe was run, and this report makes no elaboration claim.

Downstream use: generic rigidity matroid, 5 clauses: finite graph and placement → §6.1 and native `SimpleGraph`/`EuclideanSpace`; rigidity rows → §6.2; finite-family matroid → GradedPosetsAndGeometricLattices §2.4 specialised in §6.3; equality at generic placements → §6.4 minor-polynomial argument and native algebraic independence; dimension-one identification → §6.4 and TuttePolynomialAndArrangements §4.1.

Downstream use: diffraction and stealthy periodic point sets, 5 clauses: locally finite simple counting measure → §4.1 and native point measures; real-radius vague limit → §4.2 and SpatialPointProcessFoundations §1.2; temperate Fourier transform represented by a positive measure → §4.3 with its explicit hypotheses; lattice Fourier weights → ThetaSeries §1.1/native Poisson and §4.3; positive central atom with a punctured gap → §4.5 with m≥1. No positivity/existence theorem is smuggled into the definition.

Downstream use: ionic energy and its Gaussian mixture, 6 clauses: full-rank discrete lattice and period quotient → conventions and §7.1; neutral square-normalised charge → §7.1; off-diagonal absolutely summable interaction → §7.2; independence of representatives and enlarged periods → §7.2; positive Laplace representation → native Bernstein theorem, with the interface correction C01; integral/sum interchange → §7.2's joint absolute-convergence condition. For a completely monotone p the positive representation and finitely many charge products make that condition follow from the corresponding absolute interaction sums by Tonelli; it does not change the filed energy.

Filed text: 32 sections compared; departures: R02.

### Fidelity by filed entry

The entries below refer to the filed text of board issue 41460. The filed topic is a definition dictionary: research results mentioned to distinguish definitions from theorems remain background, not new proof targets. Explicit mathematical corrections from the preceding repair retain their finding identifiers.

| Filed entry | Design section | Disposition |
|---|---|---|
| Isosceles triangle | 1.1 | Reworded; the planar definition and all three Checks remain, with an additional ambient-space generality. Native base-angle theorem is cited. |
| Obtuse triangle | 1.2 | Same; angle criterion and side-length formulation both retained. |
| Superequilateral triangle | 1.3 | Same; the subequilateral alternative and equilateral boundary remain. |
| Regular polygon | 1.4 | corrected: F04 for the width comparison; the family, similarities, n=2 and Checks remain. |
| Rectangle | 1.5 | Same; open/closed versions, aspect ratio and square ambiguity remain. |
| Incircle of a polygon | 1.7, supported by 1.6 | Reworded precisely through side-line tangency and contact on the side. The triangle, rhombus and rectangle tests remain. |
| Bicentric polygon | 1.8 | Same; cyclic and tangential conditions are separate and the kite remains. |
| Hypocycloid | 1.9 | Reworded; rolling parametrisation, rational exterior map, cusp and astroid Checks remain. General univalence context and Jordan separation are distinguished from the local injectivity proof. |
| Eccentricity of an ellipse | 1.10 | Definition, foci, spheroid and elliptic-integral formulas retained; named meridional attribution NOT CARRIED: R02. |
| Translational tiling | 2.1 | Same discrete and measurable meanings; convex-body interpretation and all tiling tests retained. |
| Periodic set | 2.2 | Filed nonzero-translation property retained under the precise name one-periodic; the literature's finite-union notion of weak periodicity is additionally defined. Full periodicity and all filed examples remain. |
| Parallelohedron | 3.2 | Same; cited Voronoi example and affine covariance retained. Characterisation theorems stay outside the dictionary. |
| Affinely Voronoi parallelohedron | 3.3 | Reworded; affine image and pulled-back inner-product formulations both retained, citing LatticePackingsAndPerfectForms §3.1. |
| Lattice of a parallelohedron | 3.4 | Filed centred facet-vector construction retained as the symmetric case of a barycentre construction; its agreement is explicit. |
| Free direction | 3.5 | Same up to translation of the segment; cube, hexagon and affine covariance remain. |
| Aperiodic tile | 2.3 | Moved into tiling layer; filed finite tiles are explicitly included in the arbitrary-subset definition, and the measurable version remains. |
| Asymptotic density | 4.1 | Same limit; both open and closed integer counts are stated, resolving the filed finite-count convention. |
| Autocorrelation | 4.2 | Same real-radius and subsequential notions; corrected positive compact windows follow F01. |
| Diffraction | 4.3 | Same distributional transform; existence and growth requirements are explicit, with F02's large-radius bound. |
| Stealthy hyperuniformity | 4.5, supported by 4.4 | corrected: F03 for the empty-coset case; definition, scaling and lattice examples retained. |
| Apollonian circle packing | 5.4, supported by 5.3 | Reworded; swap-generated packing, closure/gasket and cited Möbius description remain. |
| Apollonian group | 5.5 | Precise ordered-reachable-configuration reading, with unordered configurations taken up to permutation; matrix action and filed preservation Checks remain. |
| Integral and primitive packing | 5.6 | Reworded; multiplicities in the four smallest curvatures made explicit, with root and numerical examples retained. |
| Missing curvature | 5.7 | Same admissibility and actual nonoccurrence distinction. |
| Oriented curvature | 5.1 | Moved before configurations; positive, negative and zero bends and Möbius Checks retained. |
| Descartes quadruple | 5.2 | Same arithmetic equation and positive sum; connection to oriented bends appears in 5.3. |
| Edge function | 6.1 | Same; rigid motions/scaling and the planar supplier comparison retained. |
| Rigidity matrix | 6.2 | Same half-Jacobian convention and kernel comparison. |
| Generic rigidity matroid | 6.4, supported by 6.3 | Same object; corrected supplier ownership under F05, with cycle-matroid citation retained. |
| Generically rigid graph | 6.5 | Same definition; the filed n≥d+1 rank test remains true within the correctly larger n≥d range, with small configurations treated separately. |
| Periodic charge distribution | 7.1 | Same neutrality, normalisation, quotient and rock-salt examples. |
| Ionic crystal energy | 7.2 | Same off-diagonal energy; absolute convergence is made explicit, theta notation matched to its supplier, and the source's diagonal convention compared rather than substituted. |

General filed supplier references were followed to their actual interfaces: SpatialPointProcessFoundations §§1.1–1.2, ThetaSeries §1.1, SpecialFunctionsTheta §1.1 and native OneParameterSemigroups results. The old row-matroid ownership is superseded by the explicit F05 repair. The remaining comparison boundaries do not become upward dependencies.

## Beyond the filed text

The design adds the supporting convex-polygon boundary (§1.6), finite-vertex barycentre and symmetry interface (§3.1), explicit spectral hyperuniformity (§4.4), oriented Descartes configurations (§5.3), and matrix specialisation of the supplier's linear matroid (§6.3). It also adds covariance/uniqueness APIs, the hypocycloid injectivity route, the van Hove window comparison and its counterexample, distinctions between periodicity conventions, and explicit source-normalisation comparisons. These additions were reviewed as mathematics, not treated as inherited authority. R01 concerns one added API sentence; C01 identifies native mathematics that need only be cited.

Source independence: 20 selected passages compared with 16 readable sources; no copied prose, figure or source-arranged list was identified. Counting all source-key mentions, including references and consumer tables, HKRS24 has the largest share, 11 of 99. Its contents (§§0–6 and appendix: local-global statements, residue classes, quadratic and quartic obstructions, computations) do not map onto these seven mathematical layers. The relevant dependencies force the local definition-to-application order. McM26 wording and contents could not be compared.

Research link: The opened GJKV25 §2.1 uses generic rigidity for highly connected orientations; HKRS24 §1.2 uses admissible and missing curvatures in Apollonian local-global counterexamples; BFS26 Appendix A.4 uses the charge and energy definitions in a lattice variational principle. These are the research uses named by the README, rather than proofs added to this dictionary.

Scope: mainstream mathematics — headline sources: GJKV25, Forum of Mathematics, Pi 13 (2025); BFS26, Pi 14 (2026); GLMWY03, Journal of Number Theory 100 (2003); GLMWY05, Discrete & Computational Geometry 34 (2005); McM26, Inventiones mathematicae 244 (2026). Publisher records and author bibliographies verify the venues; native geometry, matrices and measures provide library contact.

Venue evidence: [GJKV25 publisher record](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/A453E69733A17E576589B5B6EE77E7B4/S2050508625000046a.pdf/highly_connected_orientations_from_edgedisjoint_rigid_subgraphs.pdf), [BFS26 publisher record](https://www.cambridge.org/core/journals/forum-of-mathematics-pi/article/variational-principle-for-gaussian-lattice-sums/32BFCFF6F2378F378ECCB25388A7C060), [GLMWY03 publisher record](https://www.sciencedirect.com/science/article/pii/S0022314X03000155), [Lagarias's bibliography for GLMWY05](https://websites.umich.edu/lagarias/PUBLICATIONS/papers.html), and [McMullen's bibliography, entry Mc71](https://people.math.harvard.edu/~ctm/papers/%68ome/text/tex/bib/my/mypapers.pdf). The energy target is a theorem about convergent lattice sums and positive measures, not a physical modelling assertion. No personal mathematical notion was identified; the brief supplies no author identity against which a personal-source match could be conclusively checked.

## Not verifiable

- McM26 remains the manifest's settled uncertified source. Its §1.1 locator and the publication metadata were retained; its text, numbering, wording and contents were not certified and were not requested again. The local injectivity argument was checked independently above.
- The AKKV25 OCR extraction loses the displayed spectral limit in Definition 2.8(2), p. 7, lines 326–327, and damages the physical-space display immediately before it. The surrounding autocorrelation, Fourier-transform and support statements were readable. This round does not certify either damaged display or reassert an erratum solely from that OCR; the README's spectral convention was separately checked on lattice diffraction and against its stated hypotheses.
- No current text of EllipsoidalFiguresOfEquilibrium was available in main, the supplied open heads or the board-package index. Its former contents and closure history were not used as mathematical evidence. R02 compares the filed attribution with the design, both of which are readable.
- Elaboration: not available (this lane does not elaborate; say so in the report). There is no acceptance Lean file at this design stage; imports, expanded binders, proof warnings and one-tactic padding tests must therefore be assessed at the package stage.
- Automatic checks set aside as false positives: none.

## Source issues

- **Misprint** in GLMWY03 at Theorem 3.2(1), printed p. 16: the source says an enclosing circle of negative bend a has radius 1/a; it should be −1/a, equivalently 1/abs(a); affects the proof.
- **Misprint** in GLMWY03 at Theorem 3.2(2), printed p. 16: the source says the nonnegative square root is (a+b+c−d)/2 in a decreasing step; it should be (d−a−b−c)/2; affects the proof. For (2,2,3,15), the two written quantities are 4 and −4; the sum decreases by 16.
- **Misprint** in GT24 at §1.1, printed p. 2: the source says the translates are indexed by all of ℝᵈ; it should be the specified translation set Λ; affects nothing.
- **Misprint** in GT24 at §1.1, printed p. 2: the source says Λ is a tiling set by Λ; it should be a tiling set by the tile Σ; affects nothing.

## For the human reviewers

- McM26 is settled as uncertified. Its publication venue is recorded in the author's bibliography, but its text and contents were unavailable for the wording and arrangement checks; no renewed source request was made.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "33ae36ab07c0630934b330a2ff88ef84704eabda", "job": "REV-DESIGN-DiscreteAndEuclideanGeometryDictionary~2", "model": "gpt-6-astra", "supplier_gaps": "add", "worker": "chris-30"} -->
