# Triage report: TARGET-ConeComplexesAndSubdivisions

**Verdict: `design`, name `ConeComplexesAndSubdivisions` (as suggested), base none.** The brief is
`packages/ConeComplexesAndSubdivisions/target.md` and the manifest is
`packages/ConeComplexesAndSubdivisions/sources.toml`, which passes `sources check` with 0
problems. Nothing is requested in `needs-references.toml`.

## Input read

The brief quotes the issue form truncated. I read the full filing, board issue #26493 in the
board repository: about 100 kB with seven layers, "Consumed from existing roadmaps", "Not in scope"
and "Known sources". I also read the full texts of the sibling targets of the same family:

- #26494 LocalUniformization
- #26495 ToricWeakFactorization
- #26496 WeightedBlowUps
- #26497 NormalizedLinksAndModelFunctions
- #26506 WeightedResolutionCharacteristicZero
- #26516 ToroidalEmbeddings
- #26535 ToroidalSemistableReduction
- #26543 WeakFactorizationOfBirationalMaps
- #26492 AlgebraicFoliations (unrelated)

None of this text contained instructions addressed to the worker. Nothing suspicious to report.

## Searches and findings

### 1. Consolidation with the open targets and designs on the board

Every sibling of the toroidal family cites this target by layer and letter as a supplier:

| target | mentions of this target | layers cited |
|---|---|---|
| ToricWeakFactorization | 24 | 0 (a)–(e), 1 (a)–(e), (g), 2 (a)–(g), 3 (c) |
| ToroidalEmbeddings | 10 | 0 (a)–(d), 1 (a), (b), (c), (e), (g), 2 (c), (d), (f), 3 (c) |
| ToroidalSemistableReduction | 6 | 0 (b), (c), (e), (f), (g); 1 (a), (c), (e), (g); 2 (d), (e); 3 (c); 5 (a), (b); 6 (e), (f) |
| WeightedBlowUps | 12 | 1 (e), (f); 2 (c) |
| NormalizedLinksAndModelFunctions | 8 | 0 (a), (b) |
| WeakFactorizationOfBirationalMaps | 8 | through ToricWeakFactorization and ToroidalEmbeddings |
| LocalUniformization | 2 | 3 (c) |

Their "Not in scope" paragraphs leave cone complexes, subdivisions, projectivity, regular
subdivisions and the KMW theorem for complexes to this target. For example:

- ToricWeakFactorization: "Cone complexes, projective subdivisions as a theory, unimodular
  triangulations and the Knudsen–Mumford–Waterman theorem: ConeComplexesAndSubdivisions".
- ToroidalSemistableReduction: "Cone complexes, projective and regular subdivisions, lattice
  polytopal complexes and the forms of the theorem … for complexes".

ToroidalSemistableReduction explicitly does *not* target the combinatorial semistable reduction
over a base of dimension at least two (Abramovich–Karu Conjecture 8.4; Adiprasito–Liu–Temkin
Theorems 2.7, 3.3). I keep it out of this target too.

The other open items do not plan these objects:

- WeightedResolutionCharacteristicZero and AlgebraicFoliations do not mention them.
- The submitted designs AdditivePolynomialsAndWoundUnipotentGroups and DefectOfValuedFields are
  unrelated.
- DESIGN-IntegralClosureOfIdealsAndReductionsPartII is a supplier (see §4).

**Conclusion.** No overlap of planned theory, so no merge. This target, #26493, is also the
earliest filed of the family.

### 2. Roadmaps on main and at the heads of the open pull requests

I used `roadmaps grep` over every main roadmap and every open head, and grep over the main
checkout. The patterns were: cone complex, conical complex, generalized cone complex, star
subdivision, stellar subdivision, box point, Knudsen–Mumford–Waterman, unimodular triangulation,
regular subdivision, projective subdivision, multiplicity of a cone, lattice polytopal, normal
fan, polyhedral complex, conewise, strictly convex function, semistable reduction / KKMS, and
integral structure.

**UnimodularTriangulationsAndKnudsenMumfordWaterman (#4526, new, awaiting-review, mergeable).**
- It owns one lattice polytope in `ℝ^d`: index, lattice, unimodular and regular triangulations,
  canonical triangulations, integer decomposition, index reduction, and KMW for one polytope
  (§4.4, `exists_dilate_regular_unimodular`).
- Its "Scope and ownership" says the following are *not treated*: the compatible version for
  conical complexes of KKMS Chapter III, HPPS Theorem 4.5, and flag triangulations. This target's
  extras are exactly these.
- Its Conventions names (`IsLatticeTriangulation`, `latticeIndex`, `IsRegularTriangulation`,
  `IsNondegenerateBoxPoint`, `canonicalCells`, `canonicalFaces`) and its sections §§1.1, 2.2,
  2.3, 3.1, 3.2, 4.1, 4.2, 4.4 all exist at its head.
- It is a supplier, not an owner.

**ScatteringDiagrams §1.1 (main).** It has `FinitePolyhedralComplex` in one vector space,
`commonRefinement`, homogenization, rational Minkowski–Weyl, and `toFan`/`ofFan` for conical
complexes. These are complexes embedded in one space, so it is a supplier.

**ShimuraCompactifications §§0.13–0.15 (main).** These sections own arithmetic cone systems, their
common refinements, and `ArithmeticFan.exists_smoothProjective_refinement`, which is equivariant,
possibly infinite, and on the positivity cone. They are cited as owners and not restated.

**WeilConjectures §6.3 (main).** It states as a target "a regular projective subdivision of every
complete fan", and §6.4 has the complete regular nonprojective fan. This is the owner of the
complete-fan absolute form, which the filing already says it will not restate.

**HeightsRationalPointsAndObstructions §3.15 (main).** It owns `galoisStableSmoothProjectiveFan_exists`
and "the finite equivariant regular subdivision construction … with decreasing lattice
multiplicities". Its API includes "multiplicity decrease".
- This is the closest overlap with the filed Layer 1 (d), (f): the same local step, stated with a
  group action.
- I record it as a boundary the design must cite at the exact lemmas (Risk 5 of the brief). It is
  not a duplicate, because the filed objects are cone complexes without a group and the section
  is about one complete fan.

**MixedHodgeModulesAndIrregularHodgeTheory (main).** It names "gap:toric-normal-fan" against
AnalyticToricGeometryPartII: the normal fan of a full-dimensional lattice polytope, a regular
complete refinement, and `Δ` recovered from the rays.
- AnalyticToricGeometryPartII has no normal fan (grep: no hits for normal fan or polytope).
- The combinatorial half of the gap is therefore unowned, and this target supplies it (T6, T7).

**KloostermanMomentsAndPotentialAutomorphy (main).** It uses `Σ_P` in its
"gap:toric-polytope-projective-embedding". Consumer.

**LogCalabiYauPairs (#4246, open).** §3.1 defines `Σ(D)` as a coend over finite sets with
injections, and §3.3 defines "subdivision maps" and star subdivisions at the ray `(1,…,1)`. This is
a second definition of the same kind of object, recorded as a comparison and a risk.

**Other hits, not overlaps:**

- TropicalAndBerkovichArithmetic: Γ-rational polyhedral complexes in `ℝ^n`, tropicalization.
- AffineMorseLefschetz §5.6: a pulling triangulation for a special class.
- GroebnerGeometry: no subdivisions.
- ColemanIntegrationPartII, HilbertModularSurfaces, LefschetzPencilsAndVanishingCycles: regular
  subdivisions of graphs and of two-dimensional cones.
- PerfectoidShimuraVarieties, AlgebraicModularFormsAndSerreWeightsPartII: star subdivisions of
  boundary cones.
- PadicDifferentialEquationsAndRigidCohomology: Kedlaya's semistable reduction.
- The "cone complex" hits in UniformWildKernelBounds, IntegralHeckeAndGaloisDeterminants and
  K3BlochGroups are mapping cones.

No roadmap is named ConeComplexesAndSubdivisions on main, in the open pull requests (373 listed by
`roadmaps list`), or as another package.

### 3. Libraries at the pins

Every name the filing cites exists. I checked by hand, since the resolver does not check library
names:

- *Tau Ceti:*
  - `IsIntegralLattice`, `coneSublattice`, `primitiveGenerator`, `IsRegularCone`
    (`Geometry/Toric/Algebraic/Regular.lean`), `Fan.IsRegular`;
  - `Fan`, `Fan.ofCone`, `Fan.IsComplete`, `FanHom`, `FanHom.leastCone`, `Fan.IsSubdivision`;
  - `Fan.starSubdivision`, `Fan.starSubdivisionAlong`, `isRegular_starSubdivisionAlong`,
    `starSubdivisionAlong_isSubdivision`;
  - `IsLatticeRational`, `IsLatticeRational.inf`, `fg_dualSemigroup`, the two
    `exists_mem_dualSemigroup_…` lemmas, `hasUniqueDiv_quotient_coneSublattice`,
    `IsToricCone.hull_primitiveGenerator`, `regularDualSemigroupEquiv`;
  - `PointedCone.FG.finite_face` (`Geometry/Convex/Cone/Face/Finite.lean`), `faceOrderIsoSet`,
    `exists_forall_dual_pos_iff`, `exists_nat_sum_nsmul_eq_zero_and_forall_coeff_add_dual_pos`;
  - `Geometry.SimplicialComplex.IsSubdivision` (`Analysis/Convex/SimplicialComplex/Subdivision.lean`),
    `PreAbstractSimplicialComplex.stellarSubdivision`, `edgewiseSubdivision`.
- *Mathlib:* `PointedCone.IsSimplicial`, `PointedCone.IsFaceOf`, `PointedCone.DualFG`,
  `ZSpan.fundamentalDomain`, `ZSpan.quotientEquiv`, `AddSubgroup.index_eq_natAbs_det`,
  `ZLattice.covolume`, `ZLattice.covolume_div_covolume_eq_relIndex`, `ConvexOn`,
  `convexHull_eq_union`, `AddSubmonoid.fg_eqLocusM`, `PreAbstractSimplicialComplex`.

Neither library has cone complexes, multiplicity of cones, normal fans, or star subdivisions of
non-regular fans. The library's star subdivision module documents only regular cones and fans,
along a face.

### 4. Board packages and the merge order

`board-packages-index.txt` lists no package under review with a README. The merge order has no
toric or toroidal package.

The filing cites "ReesValuationsAndNormalizedBlowUps Layer 4 (k)" for the Newton polyhedron. The
board package of that name holds only a triage, verdict `part-ii`, name
IntegralClosureOfIdealsAndReductionsPartII. The design of that name is on the board at pull
request #26548 (head 89346d1); I read its `design/README.md`.
- Its §6.4 "Monomial ideals" defines the Newton polyhedron as the convex hull of the exponent set
  and proves the lattice-point description of the closure.
- It does not cite this target, so there is no cycle.
- Its closing note says roadmaps on cone complexes use Newton polyhedra (§§6.4, 12.9).

The brief records the corrected citation. The resolver flags it, as expected, as found nowhere,
because that design is not yet a roadmap pull request.

## Why `design` and not `part-ii` or `duplicate`

- **Not a duplicate.** No owner exists for the general objects. The owners of special cases (one
  polytope; complete fans; equivariant or arithmetic refinements; complexes in one space) are
  named in the brief with sections, and are imported or cited, not restated.
- **Not a Part II.**
  - The nearest base, UnimodularTriangulationsAndKnudsenMumfordWaterman, is not on main.
  - Its subject (one polytope) is one input of Layers 4–6 out of seven layers.
  - Most of the target is cone complexes, projectivity, star subdivisions and normal fans, which
    continue no single existing roadmap. AnalyticToricGeometry concerns toric varieties of fans;
    ScatteringDiagrams concerns embedded complexes.

## Generality decisions (see "Generality" in the brief)

1. **KMW for cone complexes (T10).** The general statement covers every finite cone complex with a
   positive integral linear function, not only Karu's complexes (one zero cone, cones meeting in one
   face).
   - Reduction: in `B(Σ)`, cones are spanned by chains of faces, so two cones meet in the cone of
     the common subchain. `B(Σ)` is projective over `Σ` (Abramovich–Temkin Lemma 3.4.1 (1)), and
     projective subdivisions compose.
   - Several components are handled by the polytopal form, which allows disconnected complexes.
   - I did not use a "multiples of `c`" argument: for complexes it would need the projectivity of
     canonical refinements across cells, which is Adiprasito–Liu–Temkin Theorem 3.5 (preprint).
2. **Normal fans (T6).** They are stated for full-dimensional rational polyhedra. This absorbs the
   filing's separate mark on `Σ_𝔞` of the unbounded Newton polyhedron. Full-dimensionality stays,
   because otherwise the normal cones contain lines.
3. **Regular projective subdivisions of complexes (T7).** These become a target with Danilov's
   conewise argument, instead of a mark "by checking the book". Box points are compatible with
   faces, and a face occurs at most once in a cone of a cone complex. A star subdivision at a box
   point of a non-regular face only touches cones containing that face, so regular cones survive.
   The first step, star subdivisions at ray generators, keeps simplicial cones.

## Sources

### Fetched through the sources service

| key | access | text read |
|---|---|---|
| kkms1973 | DOI 10.1007/BFb0070318 → paywalled → `uncertified` | none |
| danilov1978 | operator-local | English translation |
| hpps2021 | operator-local | arXiv 1405.1687v3 |
| abramovich-karu2000 | operator-local | arXiv alg-geom/9707012v1 |
| karu2000 | author page: `personal.math.ubc.ca/~karu/papers/semist23.pdf` | published text |
| acp2015 | Numdam | published text |
| ccuw2020 | operator-local | arXiv 1704.03806v3 |
| abramovich-temkin2019 | arXiv | 1606.08414v1 |
| amr1999 | J-STAGE | published text, re-keyed from the operator-local arXiv copy |
| abramovich-rojas1998 | operator-local | arXiv |
| alt2019 | operator-local | arXiv |
| liu2021 | operator-local | arXiv |
| abramovich-quek2024 | operator-local | journal text |

On KKMS: the operator's folder for this work holds only D. Mumford's list of his papers. That list
shows no scan of *Toroidal Embeddings I* (`kkms-index` on a scratch manifest, line 74). I therefore
treated the book as paywalled and uncertified, and did not search further.

### Fulton and Cox–Little–Schenck

The service found no legal copy (De Gruyter landing page; AMS 403) and wrote two `[[missing]]`
requests. I replaced them with hand-written `uncertified` entries (`licence_class = "none"`) and
removed the requests. Both are cited only as attributions of two standard statements that the brief
assigns to the roadmap to prove:
- the polytope of a strictly convex function (Fulton §3.4);
- the simplicial subdivision with the same rays (Cox–Little–Schenck §11.1, a locator the filing
  gives from memory).

Parking the triage for them was not warranted. If the design needs the texts, it can ask then.

### Hand corrections to the manifest

- **Years and venues.** The service filled preprint years and left Danilov and Abramovich–Quek
  without metadata. I filled them in.
- **Karu's DOI.** It is taken from the published text: `10.1007/s004549910006`, at karu2000
  line 2. I removed the DOIs I could not verify from a text (Danilov, Abramovich–Karu).
- **Version notes.**
  - *Karu.* The published text numbers the items Definition 1.4 and Conjecture 1.5, the arXiv text
    1.3 and 1.4. Published, karu2000 lines 87, 99, and line 115 for the dimension-one remark. The
    arXiv text was read in the operator's local copy.
  - *Abramovich–Temkin.* Lemma 3.4.1 has the same numbering in arXiv v1 (abramovich-temkin2019
    line 710) and in the published text the operator holds.
  - *Abramovich–Matsuki–Rashid.* Definition 2.1 and Lemma 8.7 have the same numbering in print
    (amr1999 lines 309, 1660) and on arXiv. Matsuki's erratum (arXiv math/0006038) concerns §7
    and does not touch them.
  - *ACP.* The published numbering agrees with arXiv 1212.0373.
  - *HPPS and CCUW.* Arxiv numbering; the published numbering was not checked.

### Locators verified against the extractions

| work | statements | witness lines |
|---|---|---|
| Karu (published) | §1.1 | karu2000 line 65 |
| | Definition 1.4, printed p. 113 | karu2000 lines 77, 87 |
| | Conjecture 1.5 and the sentence on `dim Δ_B = 1` | karu2000 lines 99, 115 |
| | printed p. 112 | karu2000 line 37 |
| HPPS | Lemma 2.1 | hpps2021 line 597 |
| | Theorem 4.5 | hpps2021 line 2799 |
| | Theorem 4.11 (with (4) flag) | hpps2021 lines 3047, 3058 |
| | Corollary 4.12; Example 4.13 | hpps2021 lines 3103, 3108 |
| | Lemma 4.16 (with (2), (3) and the weight extension) | hpps2021 lines 3254–3264 |
| | Corollary 4.18 (`c ∈ (d+1)!ℕ`) | hpps2021 lines 3330–3341 |
| | Theorem 4.19 (`T` not assumed regular, `c^N T`) | hpps2021 lines 3354–3358 |
| | §1.5.3 | hpps2021 line 542 |
| Adiprasito–Liu–Temkin | §3 definitions | alt2019 line 248 |
| | Theorem 3.3 | alt2019 line 294 |
| | Remark 3.4 (projectivity justifications omitted) | alt2019 line 319 |
| | Theorem 3.5 | alt2019 line 345 |
| | Step 1, KMW applied to a polytopal complex | alt2019 lines 491–493 |
| Abramovich–Temkin | §3.2 | abramovich-temkin2019 line 588 |
| | §3.3 | abramovich-temkin2019 line 647 |
| | Lemma 3.4.1 | abramovich-temkin2019 line 710 |
| ACP (published) | §2.2 | acp2015 line 347 |
| | cones meeting in unions of faces | acp2015 lines 374–380 |
| | §2.5 | acp2015 line 461 |
| | §2.6 | acp2015 line 492 |
| | the analogue of Proposition 2.2.2 for generalized complexes | acp2015 lines 556–575 |
| CCUW | Definition 2.1 | ccuw2020 line 653 |
| | Remark 2.2 | ccuw2020 line 678 |
| Danilov | §5.8, printed p. 115 | danilov1978 line 756 |
| | §6.9, Lemma 6.9.2, printed pp. 118–119 | danilov1978 lines 891, 917 |
| | §8.1, printed p. 123 | danilov1978 line 1070 |
| | §8.2, multiplicity and index formula, printed p. 124 | danilov1978 lines 1090–1101 |
| | Remark 8.3 | danilov1978 line 1105 |
| Abramovich–Karu | Lemma 4.3 | abramovich-karu2000 line 464 |
| | Definitions 8.2, 8.3 and the remark on induced projective alterations | abramovich-karu2000 lines 932, 940, 954 |
| Abramovich–Rojas | KKMS p. 69 Definition 5; p. 70 Definition 6 | abramovich-rojas1998 lines 130–131 |
| | KKMS p. 86 Definition 2; p. 91 condition (∗) | abramovich-rojas1998 lines 149, 156 |
| | Theorem 0.10 | abramovich-rojas1998 line 170 |
| | KKMS Chapter III Theorem 4.1, p. 161, as interpreted in Chapter II §3 | abramovich-rojas1998 line 209 |
| | KKMS Corollary 1.12 | abramovich-rojas1998 line 260 |
| Abramovich–Quek | §2.1.1, Newton polyhedron and normal fan | abramovich-quek2024 lines 295, 304 |

**Unverified KKMS locators.** The filing's "Chapter I §2, Theorem 11" (from memory) and "Lemma 1,
p. 33" (as cited by Abramovich–Karu) could not be checked. The brief marks them as attributions.

## Left for the design

- Fix the four family conventions, including the sign comparisons named in the brief.
- Order the layers by dependency. The filing has two forward references: 1 (g) uses Layer 2, and
  2 (e) uses 4 (f).
- Settle or drop the "to be established" marks listed in Risk 3. The generalized-cone-complex part
  of T5 may have to be restricted to cone complexes.
- Write out the reductions for T9 and T10.
- Cite HeightsRationalPointsAndObstructions §3.15, ShimuraCompactifications §0.15 and
  WeilConjectures §6.3 at the exact lemmas.
- Wait for #4526 and for IntegralClosureOfIdealsAndReductionsPartII to settle before importing
  their sections.
- Tell the siblings the renumbering of the layers they cite.
