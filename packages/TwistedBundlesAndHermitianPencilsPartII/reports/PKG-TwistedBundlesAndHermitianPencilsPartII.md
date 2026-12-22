# PKG-TwistedBundlesAndHermitianPencilsPartII: report

The accepted design (`packages/TwistedBundlesAndHermitianPencilsPartII/design/README.md`, review
REV-DESIGN~4: accepted, no findings, no small corrections, no notes) is expanded into
`README.md`, `Suggested.lean`, `metadata.toml`, `sources.toml`, `additions.json` and four supplier
units under `additions/`. The mathematics is the design's. The changes are listed under
"Corrections and changes against the design".

## Headline theorems

| headline | README | status |
|---|---|---|
| Degree adjustment: on a surface S over an algebraically closed k, with H very ample and H·H > 0, every large d is A·A for some very ample A on a surface T birational to S | 2.1(b) | stated: `exists_birational_veryAmple_selfIntersection_eq` |
| Positioning: every surface over an algebraically closed field is birational to a sheet of every large degree with X and D smooth; and of degree n^e + 1 | 2.2(d) | stated: `exists_planeSheet_birational`, `exists_planeSheet_birational_pow_add_one` |
| Explicit parametrisation: after a power of Frobenius, every point of the chart y + w ≠ 0 of the endpoint surface of degree p^e + 1 factors through 𝔸²_k | 4.1(d), in its hypersurface form 4.1(f) | stated: `exists_frobenius_factorization` |
| Digit lemma | 4.3(a) | stated: `exists_digit_decomposition` |
| Existence of spectral covers of books | 1.1(d)(i) | not statable at the pins: no carrier for books, their evaluation at sections of pulled-back line bundles, or spectral covers (the pins have graded section rings of graded algebras, `CategoryTheory.CommMon.gCommRingSections`, their pullback, `TauCeti.AlgebraicGeometry.GradedQuasicoherentAlgebra.pullbackGradedSections`, and total spaces, `TauCeti.AlgebraicGeometry.totalSpaceHomIso`; assembling a book and the universal property of 1.1(c) from them would be a long ad hoc encoding) |
| The projected sheet | 2.3 | not statable: needs spectral sheets (above) |
| The pencil joining two spectral sheets (families, gauges, marks, containment) | 3.2(d), 3.1(e) | not statable: needs spectral covers of books over ℙ²_B (above) |
| Chern classes of the endpoint surface and the generic-point criterion | 4.2(a)–(c) | not statable: needs the Kummer Chern class c₁ : Pic(X) → H²(X_ét, μ_n). Tau Ceti has `AlgebraicGeometry.Scheme.GmEtale`, `AlgebraicGeometry.Scheme.muEtale` (μ_n the kernel of the n-th power on the small étale site) and the short exact Kummer sequence only on the big site (`AlgebraicGeometry.Scheme.kummerSequence_shortExact`), and no comparison of `TauCeti.AlgebraicGeometry.LineBundleClass` with H¹(X_ét, 𝔾_m) of `CategoryTheory.Sheaf.H`. This is Part I's Convention (vi) at its head |
| The lattice and the endpoint specification | 4.3(b)–(e) | not statable: needs c₁^ζ (above) and the spectral sheet of 4.1(c) |

The module docstring of `Suggested.lean` lists each unstated headline with what it lacks, and README
Convention (vi) says the same in prose.

## Corrections and changes against the design

1. **Ids of the supplier additions.** The design numbered the additions after the sections that
   open pull requests add: SchemeAndStackFoundations §§4.27–4.28 (after §4.26 of
   ResolutionInPositiveCharacteristic) and AlgebraicModuliForArithmeticGeometry §1.11 (after
   §§1.8–1.10 of RankGapsOnThickCrosses). The worker's check takes ids from the supplier on main.
   Computed with the tool's `next_ids` on main:
   - AlgebraicVectorBundles Layer 4: §4.3;
   - SchemeAndStackFoundations Layer 4, which ends at §4.25: §4.26 (blow-up embedding) and §4.27
     (connectedness);
   - AlgebraicModuliForArithmeticGeometry Layer 1: §1.10, because 1.8 and 1.9 are named after bare
     section signs in its README.

   The README, the units and `additions.json` carry these ids. `package_problems` reports 0
   problems, and `apply_package` applies all four units with their own ids.
2. **Placement sentences removed.** These sentences named ids that only open revisions define
   (AlgebraicModuliForArithmeticGeometry §§1.8–1.10, SchemeAndStackFoundations §4.26 of
   ResolutionInPositiveCharacteristic). They were the "only an open revision defines" leads of the
   overlap report. They were removed from Scope and ownership and from the contracts. No section
   consumed them.
3. **Exact supplier contracts.** The design wrote each addition out in full under the contracts.
   Each is now a unit in `additions/<slug>.md`, and the contracts state what is used from it. The
   units are in the suppliers' style:
   - AlgebraicVectorBundles: `###` heading, prose, `*Needs:*`, `**Checks.**`;
   - SchemeAndStackFoundations: the same;
   - AlgebraicModuliForArithmeticGeometry: "Prove …", a "Here …" hypothesis sentence, a proof
     paragraph, `*Needs:*`, Checks.

   The comparison with EndoscopicTransferAndUnitaryTraceComparison §3.8 stays in this README (1.1)
   and is not put into AlgebraicVectorBundles.
4. **4.1(f) added.** It is the hypersurface form of 4.1(d): the same statement for the endpoint
   model of the remark of 4.1(a). It is stated in Lean on Tau Ceti's projective hypersurfaces
   (`HomogeneousIdeal.quotientGrading`). Since endpoint models are unique up to unique
   isomorphism, (d) and (f) are one statement, and the README says so. 4.1(d) stays as filed.
5. **Lean names in the README.** The README now names the declarations of `Suggested.lean` where
   its items are defined or stated: Conventions (i), (ii) and the new (vi), 1.1(a), 1.2, 2.1,
   2.1(b), 2.2(d), 4.1(f) and 4.3(a). Convention (ii) adds the equivalence that `PlaneSheet` uses: a
   k-point of ℙ²_k is c_b exactly when x and a_b vanish there.
6. **Unit content beyond the design's text.**
   - The AlgebraicModuliForArithmeticGeometry unit cites SchemeAndStackFoundations §0.3, already
     among that layer's dependencies, for the Veronese closed immersion. It also cites Tau Ceti's
     `AlgebraicGeometry.Proj.segre`, `AlgebraicGeometry.Proj.isClosedImmersion_segre` and
     `AlgebraicGeometry.Proj.veroneseIso`, found in the duplication sweep.
   - The AlgebraicVectorBundles unit cites Tau Ceti's `InvertibleSheaf.zeroIdealSheaf` for zero
     schemes.
   - The connectedness unit gains a Check (`xy` on ℙ²: connected, not irreducible).
   - The blow-up unit's statement and route are the design's, unchanged in substance.
7. **A false Check of my own draft removed.** It said "`O_X` is very ample relative to f only when
   f is an immersion". It is false: 𝒪 on 𝔸¹_k is very ample over k through the open immersion
   𝔸¹ ⊂ ℙ¹, yet 𝔸¹ → Spec k is not an immersion. It never reached the design, and it appears as a
   negative row in the adversarial table.

## What the README could not support

Nothing in the design was dropped. Of the headline theorems, five are stated in Lean and five are
not statable at the pins (table above).

## Notions moved down from later roadmaps

None. The README cites no roadmap later in the merge order as a supplier. TwistedBundlesAndHermitianPencilsPartIII
and DivisorClassesOnSurfacesOverFiniteFields appear only in the Summary and under Downstream
consumers.

## Duplication sweep and removals

No target of the design is removed. The sweep was by object, against main, the open pull requests
(`roadmaps grep`), the board packages and the pins.

- **Spectral covers** (AlgebraicVectorBundles §4.3).
  - Matches: EndoscopicTransferAndUnitaryTraceComparison §3.8, the spectral curve Y_a over a
    curve for a ∈ A(k̄), with no general base and no universal property; it stays a comparison.
    TopologicalMirrorSymmetryForHitchinSystems consumes that section. AutomorphicSpectralTheory
    §0.21 is a different object, covers of compact groups.
  - "Characteristic polynomial of a section" and "Enriques–Severi–Zariski": no match on main or
    in any open pull request.
- **Connectedness of ample divisors** (SchemeAndStackFoundations §4.27): EtaleDualityAndPerverseSheaves
  mentions zero schemes of regular sections only for cycle classes. Not a duplicate.
- **Blow-up embedding** (SchemeAndStackFoundations §4.26). Tau Ceti has:
  - the affine charts, `Blowup/AffineCharts.lean`;
  - 𝒪(−E) = 𝒪(1) on affine blow-ups, `Blowup/TwistingSheaf.lean`;
  - the surface case of the second sentence,
    `AlgebraicGeometry.Scheme.Hom.smoothOfRelativeDimension_blowupToBase_comp_of_closedPoint`
    (stated for `SmoothOfRelativeDimension 2` only) with
    `AlgebraicGeometry.Scheme.IdealSheafData.exists_blowupExceptionalIsoProjectiveLine_of_closedPoint`.

  It has neither the closed immersion by generators of I·H nor smoothness in every dimension m.
  The unit cites the m = 2 case as Tau Ceti's.
- **Veronese and Segre** (AlgebraicModuliForArithmeticGeometry §1.10): Tau Ceti has the Segre closed
  immersion (`AlgebraicGeometry.Proj.segre`) and `AlgebraicGeometry.Proj.veroneseIso`, now cited in
  the unit. LefschetzPencilsAndVanishingCycles §3.4 uses Veronese embeddings but does not own them.
  It is also later than AlgebraicModuliForArithmeticGeometry and cites it, so citing it from there
  would make a cycle. No roadmap states that relative very ampleness is stable under powers and
  composites.
- **Objects used by `Suggested.lean` instead of being redefined**, listed under Scope and ownership
  and the contracts:
  - the intersection pairing, `TauCeti.AlgebraicGeometry.Chow.classIntersectionNumber`, the same
    χ-coefficient as SchemeAndStackFoundations §5.9;
  - zero schemes of sections, `TauCeti.AlgebraicGeometry.InvertibleSheaf.zeroIdealSheaf`;
  - pullback of sections, `AlgebraicGeometry.Scheme.Hom.pullbackSections`;
  - projective space and 𝒪(1), Mathlib `AlgebraicGeometry.Proj` with Tau Ceti
    `AlgebraicGeometry.Proj.twistingSheaf` and `AlgebraicGeometry.Proj.isInvertible_twistingSheaf_of_iSup_eq_top`;
  - projective hypersurfaces, `HomogeneousIdeal.quotientGrading`.
- **Ownership against open work.** The 75 open roadmap pull requests the brief
  lists were searched through `roadmaps grep`. No declaration of
  `Suggested.lean` carries the qualified name of a declaration in a readable roadmap: all live under
  `TauCetiRoadmap.TwistedBundlesAndHermitianPencilsPartII`. No name reuses an OAI26lib name
  (Sheet, Surface, IsCover, IsVeryAmple, IsoOpen, Plane, Model and so on): the Lean names are
  PlaneSheet, IsSmoothProjectiveSurface, IsCoverOfDegree, IsVeryAmpleOver, IsBirationalOver,
  planeScheme and endpointSurface.

## Overlap with open pull requests

- Two other adders take the same ids. Neither is a defect of this package; it is the brief's
  remark: **the second to merge renumbers its addition and its citations.**
  - SchemeAndStackFoundations §4.26 is also added by ResolutionInPositiveCharacteristic (#7690).
  - AlgebraicModuliForArithmeticGeometry §1.10 is also added by RankGapsOnThickCrosses (#7685,
    §§1.8–1.10).
- No open pull request adds AlgebraicVectorBundles §4.3 (#6894 changes the folder but not Layer 4)
  or SchemeAndStackFoundations §4.27 (`roadmaps resolve` checked #2450, #4629, #5447, #6898, #7182,
  #7673, #7685, #7690, #7710).
- No open pull request changes this roadmap, and no cited id is dropped by an open pull request
  (the overlap report).
- RankGapsOnThickCrosses and TwistedBundlesAndHermitianPencils (Part I) are new-roadmap pull
  requests earlier in the merge order. They were read at their heads (#7685 at 2ce376f, #7673 at
  825b153).
- The suppliers' READMEs on main (dc5b74c, through `roadmaps show`) are identical to the local
  checkout (200acc06).

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | AlgebraicVectorBundles §§4.1, 4.2 | yes (main) | yes | linear schemes, relative Spec |
| 1.1 | AlgebraicVectorBundles Layer 4 (its section on spectral covers) = §4.3 | added by this package | yes | unit `additions/avb-spectral-covers.md` |
| 1.2 | RankGapsOnThickCrosses §§1.1, 1.2 | yes (#7685 head) | yes | flags, U_z, D_m; lying over π in degree d, split flags, panels |
| 1.2 | StableReduction §2.5 | yes (main) | yes | relative ampleness |
| 1.2 | AlgebraicModuliForArithmeticGeometry §1.4 | yes (main) | yes | relative very ampleness; closed for proper f |
| 2.1 | SchemeAndStackFoundations §§0.3, 4.11, 5.9 | yes (main) | yes | relative Proj, modifications, the pairing |
| 2.1 | SchemeAndStackFoundations Layer 4 (its section on the blow-up embedding) = §4.26 | added | yes | unit `additions/ssf-blowup-embedding.md` |
| 2.1 | StableReduction §4.1 | yes (main) | yes | blow-ups projective, 𝒪(1) the exceptional ideal |
| 2.1 | AlgebraicModuliForArithmeticGeometry §1.4 and Layer 1 (its section on powers and composites) = §1.10 | yes / added | yes | unit `additions/amag-very-ample-composites.md` |
| 2.1, 2.2 | CyclotomicClassGroupsAndStickelberger §4.3 | yes (main) | yes | projection formula with degree of X over f(X) |
| 2.1 | NeronModelsAndSemistableAbelianVarietiesPartII §4.0 | yes (main) | yes | rational-surface blow-up prerequisites (E² = −1, π^*D·E = 0) |
| 2.2 | SchemeAndStackFoundations §4.13 and Layer 4 (connectedness) = §4.27 | yes / added | yes | Bertini over an infinite field; unit `additions/ssf-ample-divisor-connected.md` |
| 2.2 | ModularCurves §0.9 | yes (main) | yes | Henselisation, regularity and flatness |
| 2.2 | StableReduction §2.5 | yes (main) | yes | also Tau Ceti `isFinite_of_isAmple_pullback` |
| 3.1 | RankGapsOnThickCrosses §§1.1, 1.2 | yes (#7685 head) | yes | split flags and panels |
| 4.1 | SchemeAndStackFoundations §0.9a | yes (main) | yes | smoothness certificate N·X_i^m = Σ b_ij ∂F/∂X_j |
| 4.2 | TwistedBundlesAndHermitianPencils §§1.1, 1.2, 1.3, 3.1 | yes (#7673 head) | yes | Kummer sequence; ℓ-adic limit (1.2(c) finiteness); kernel of κ; injectivity at the generic point with the smooth case |
| 4.2 | RankGapsOnThickCrosses §1.1 | yes (#7685 head) | yes | U_z |
| 4.2 | EtaleCohomologyFoundations §§F.0.4, F.3, F.10.2 | yes (main) | yes | topological invariance, finiteness, Frobenius |
| 4.2 | LefschetzPencilsAndVanishingCycles §2.5 | yes (main) | yes | cones: homotopy invariance |
| 4.2 | SchemeAndStackFoundations §2.22; PurityForFlatCohomology §§7.9, 8.10 | yes (main) | yes | Brauer group; homes of Part I §3.1 |
| 4.3 | TwistedBundlesAndHermitianPencils §§1.1, 4.3 | yes (#7673 head) | yes | Kummer; pairs and π |
| 4.3 | SchemeAndStackFoundations §3.3; AlgebraicModuliForArithmeticGeometryPartII §§1.7, 2.12; EtaleCohomologyFoundations §F.3 | yes (main) | yes | degrees on curves; Nakai–Moishezon; torsion over locally finite fields; finiteness |

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `IsCoverOfDegree` (1.1(a)) | Spec(k×k) → Spec k; Spec k ⊔ (Spec k ⊔ Spec k) → Spec k ⊔ Spec k; empty X; d = 1 | ranks 2,2; ranks 1 and 2 (no degree); rank 0; rank 1 = isomorphism | holds; constant rank needed | none |
| AlgebraicVectorBundles §4.3(a) | P = T² over k; d = 0 (P = 1); d = 1 (P = T + a₀); local chart a_i = b_i e^(d−i), t = Te | Spec k[T]/(T²), rank 2, one point; X_P = ∅, rank 0; X_P ≅ S with v = −a₀; P(t) = (Σ b_i T^i)·e^d | holds | none |
| AlgebraicVectorBundles §4.3(b) | X = Spec(k×k), u = (α, β); α = β; change e ↦ we | P_u = T² − (α+β)T + αβ; (T − α)² against the minimal polynomial T − α; det(T − w⁻¹M) = w^(−d)χ(wT), so c_i ↦ w^(−(d−i))c_i and a_i = c_i e^(d−i) is unchanged; the variant w^(−i) does not glue | holds; wrong variant excluded | Check added on the scaling |
| AlgebraicVectorBundles §4.3(c) | Y = X = Spec k[T]/(T²), T ↦ 0; X = Spec(k×k) → X_(P_u) with α ≠ β | one value 0, so the hypothesis fails and ν is not an isomorphism; values α ≠ β, ν an isomorphism by the Chinese remainder theorem | holds; hypothesis needed | none |
| SchemeAndStackFoundations §4.26, first sentence | 𝔸², I = (x, y), H = 𝒪; ℙ² at (0:0:1), H = 𝒪(1), t = (x, y); I = 0; I = 𝒪 | {x·T₁ = y·T₀}, 𝒪(1) = 𝒪(−E); 𝒪(1)|_R = H − E with (H − E)² = 1 − 1 = 0; X′ = ∅; X′ = X | holds | none |
| SchemeAndStackFoundations §4.26, second sentence | m = 1 (𝔸¹, I = (t)); m = 2 (Bl₀ 𝔸², chart (u, ut)); 𝔾_m, I = (t − 1) | b = id, E = ℙ⁰; fibres of the chart over (0,0), (1,0), (0,1): a line, a point, empty, so X′ smooth over k but b not smooth; étale over 𝔸¹ with no affine-line chart | holds; the design's F01/F02 qualifications kept | none |
| SchemeAndStackFoundations §4.27(a) | ℙ² ⊔ ℙ², s = x; a curve, deg L = 2, two simple zeros; ℙ², 𝒪(2), s = xy | two disjoint lines (X disconnected); two points (depth 1); two lines meeting at (0:0:1), connected | holds; connectedness and depth needed | Check added (xy) |
| SchemeAndStackFoundations §4.27(b) | X_k̄ normal and connected | integral; dim ≥ 2 and (S₂) give depth ≥ 2 at closed points; s stays regular under flat base change | holds | "at every point" dropped (integral, so equidimensional) |
| AlgebraicModuliForArithmeticGeometry §1.10 | ℙ¹, n = 2; Bl_pt ℙ², L = H − E, N = 𝒪(1) | conic graph with L² = 𝒪(2); (H − E)² = 0 (not very ample over k); (2H − E)² = 4 − 1 = 3 | holds | none |
| draft Check "𝒪_X very ample relative to f only if f an immersion" | 𝔸¹_k ⊂ ℙ¹_k over k | 𝒪(1) pulls back to 𝒪_(𝔸¹) (Pic 𝔸¹ = 0), the inclusion is an immersion, 𝔸¹ → Spec k is not | **false** | Check deleted |
| `PlaneSheet` (1.2) | T² = x² − y² + w² over k ∋ i, char ≠ 2; T² − yw; T² + 1 over 𝔽₃ | F₂ restricts to T² − 1 at c_Y and T² + 1 at c_W: values ±1, ±i; T² at both corners (not injective); T² + 1 takes 1, 2, 2 on 𝔽₃, no root | holds; injectivity and roots in k needed | none |
| corner condition by vanishing (Convention (ii)) | k-points of ℙ²_k with x = y = 0, or x = w = 0 | (0:0:1) and (0:1:0) only; the "inverse" corner (0:1:0) for Y has y = 1 | holds | equivalence sentence added |
| value convention σ^*u = a·σ^*p^*z | the quadric at c_W, u = T | a = ±i; the inverse convention gives ∓i, same set with swapped labels | consistent in README and Lean | none |
| `IsVeryAmpleOver` | 𝒪(1) on ℙ^σ_k; 𝒪 on ℙ¹_k; H − E on Bl_pt ℙ² | the identity immersion; a map with i^*𝒪(1) ≅ 𝒪 is constant on the proper connected ℙ¹, not an immersion; relatively very ample but of square 0 | holds; ampleness alone excluded | none |
| `IsBirationalOver` | blow-up of a point; a finite double cover; V = ∅ | isomorphism over the complement; nowhere an isomorphism; f ∣_ ∅ is an isomorphism, excluded by "V nonempty" | holds; nonemptiness needed | none |
| `exists_birational_veryAmple_selfIntersection_eq` (2.1(b)) | S = ℙ², H = 𝒪(1), d = 65; h = 1..5, 3000 consecutive d past h(8h)² each; pairing normalisation on ℙ² | m = 9, 81 − 65 = 16 = 4² + 0 + 0 + 0, r = 4, A = p^*𝒪(9) ⊗ E^(−4), A² = 65; 15000 cases, 0 failures of r < m, r² ≤ 4(hm² − d) < 4h(2m − 1) < m², or of the four-step bookkeeping; χ(𝒪) − 2χ(𝒪(−1)) + χ(𝒪(−2)) = 1 and χ(𝒪(2)) − 2χ(𝒪(1)) + χ(𝒪) = 6 − 6 + 1 = 1 | holds | none |
| `exists_planeSheet_birational` (2.2(d)) | ℙ¹ × ℙ¹, 𝒪(1, 1); the char-2 quadric t² + xt + yw with x the first coordinate | d = 2, D a smooth conic, two points per corner; branch line x = 0, D purely inseparable over the line, corner fibre one nonreduced point | holds; general choice needed | none |
| `exists_planeSheet_birational_pow_add_one` | n = 2 | 2^e + 1 beyond any threshold for large e | holds | none |
| `endpointIdeal` homogeneity | d = 0 | F₀ = 1 − 1 + 1 − 1 = 0, ideal (0) (unused: statements take d = p^e + 1 ≥ 3); the homogeneity proof elaborates for every d | holds | none |
| 4.1(b) hypothesis d ≠ 0 | d = p | F_p = (T − x + y + w)^p, since (−w)^p = −w^p for p odd and −w = w for p = 2 | hypothesis needed | none |
| `exists_frobenius_factorization` (4.1(d)–(f)) | the identity F_(q+1)(x, 1 − w, w, x + a^q) = v^q + v + D·U in 𝔽_p[c]/(c^q + c + 1)[U, W, a] for (p, e) = (2,1), (3,1), (2,2), (5,1); negative controls; the solution | holds in all four; with D = a^q − a: fails (q = 3); with w = −W (no c): fails (q = 3); v = r + D·t₂, U = −(D^(q−1)t₂^q + t₂) gives r^q + r = 0; c exists since the trace 𝔽_(q²) → 𝔽_q is onto; q = 2: (X+cb+b)³ − (X+cb)³ = X²b + Xb² + (c² + c + 1)b³ | holds; e > 0 needed | none |
| `exists_digit_decomposition` (4.3(a)) | A = B = ℤ, C = ℤ/ℓ; A = ℤ², B = ℤ ⊕ ℤ/2 (torsion), C = (ℤ/ℓ)², L_s = (0, 2s), c = 2; t = 0; r = 0 | m = 1, a₁ = 0, c = 1; ℓ = 2: 2889 cases, ℓ = 3: 4575 cases, 0 failures; t = 0 gives b = c·x for every r; r = 0 is excluded for t ≥ 1 since gcd(0, ℓ^t) = ℓ^t | holds | none |
| 4.2(a) criterion | ℙ²_k; Spec ℝ, n = 2 | H²(ℙ², μ_n) = ℤ/n = c₁(Pic); Br(ℝ)[2] = ℤ/2 with no factorisation | holds (design Checks) | none |
| 4.3(b) at ℓ = char k | t ≥ 1 | no root datum of order ℓ^t, so m = 0 and c = 1 | vacuous by design | none |
| 3.2(c) marks, d = 2 | u = a_(Y,0) and u = a_(Y,1) | m_(Y,0) = δ and 0 | holds | none |
| 3.2 example ink | cone with corner values ±1, quadric with ±1, ±i | δ = (2μ_A+2μ_Z)(−2μ_A−2μ_Z)(2μ_A+2iμ_Z)(−2μ_A−2iμ_Z), zeros (1:−1), (1:i) | holds | none |

**Context.** The `#check @name` pass ran on all 20 top-level declarations and two structure fields
(`PlaneSheet.cornerPoint_value`, `PlaneSheet.cornerPoint_axis`), together with the library names
the docstring cites, from one scratch file. Each elaborated type was compared with its README
statement.

- Every hypothesis is in the declaration's own signature. `IsVeryAmpleOver`,
  `IsSmoothProjectiveSurface`, `IsBirationalOver` and the theorems carry their own `[X.Over …]`
  binders, and `PlaneSheet.instOver` provides the one for sheets.
- No `variable` block is used.
- The comparison changed one docstring name: `pullbackGradedSections` is in
  `TauCeti.AlgebraicGeometry.GradedQuasicoherentAlgebra`, not `AlgebraicGeometry.Scheme.Modules`.

## Elaboration

Command: `lake env lean packages/TwistedBundlesAndHermitianPencilsPartII/Suggested.lean`, run from
the content checkout.

- One Tau Ceti module had no object file and was built first with
  `lake build TauCeti.AlgebraicGeometry.Chow.SurfaceIntersection.Basic`, which succeeded.
- Exactly **5** `declaration uses 'sorry'` warnings, at lines 184, 196, 205, 243 and 261. There are
  no other messages: no `set_option`, and no sorry'd data.
- Imports: the Mathlib modules suggested by `#min_imports`, with the odd suggestions replaced by the
  modules that define what is used (`Mathlib.Algebra.CharP.Frobenius`,
  `Mathlib.AlgebraicGeometry.Morphisms.{FlatRank, Immersion, Smooth}`,
  `Mathlib.FieldTheory.IsAlgClosed.Basic`, `Mathlib.RingTheory.MvPolynomial.Homogeneous`), and the
  Tau Ceti modules used.
- Universe note: the plane's coordinates are indexed by `ULift (Fin 3)`, because
  `AlgebraicGeometry.Proj.iSup_basicOpen_X_eq_top` needs the index type in the universe of k.

## Checks run

- Dependency check:
  ```
  depcheck: 73 roadmaps, 270 edges, 0 problem(s)
  ```
  (no UPWARD, CYCLE or moved: line).
- Section check:
  ```
  sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankGapsOnThickCrosses (#7685 at 2ce376f); TwistedBundlesAndHermitianPencils (#7673 at 825b153)
  sections: 0 finding(s) against 200acc069435 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```
- Additions (the worker's own functions, read-only, with the tool's Python): `package_problems`: 0;
  `apply_package`: 0 problems. Ids kept: AlgebraicVectorBundles 4.3,
  SchemeAndStackFoundations 4.26 and 4.27, AlgebraicModuliForArithmeticGeometry 1.10. Each unit lands
  at the end of its layer, before `### Examples`.
- `roadmaps resolve README.md` lists only AlgebraicVectorBundles §4.3 and SchemeAndStackFoundations
  §4.27, the sections this package adds. Lean names found nowhere: none.
- Library names in the README were checked at the pins. Every Mathlib name was checked with
  `#check`. Tau Ceti names in modules with object files were checked with `#check` too. The rest
  (`isProjective_blowupToBase`, `flat_of_locallyQuasiFinite_to_projectivePlane`,
  `isFinite_of_isAmple_pullback`, the blow-up point lemmas, `totalSpace`, `totalSpaceHomIso`) were
  confirmed in the pinned source.
- Never-cite names (`dropped-names.txt`): none in the README, `Suggested.lean` or the units. There is
  no gap wording, process word or machine path either.

## Sources

No new source was fetched and no `needs-references.toml` was written. In `sources.toml`:

- StacksVarieties: the locator gives the Stacks numbering (Lemma 33.48.3, tag 0FD9, printed p. 111;
  Lemma 33.48.2, tag 0FD8), checked in the cached chapter at StacksVarieties line 5173. `cited_for`
  names SchemeAndStackFoundations §4.27.
- StacksMorphisms: `cited_for` names AlgebraicModuliForArithmeticGeometry §1.10, which uses Lemma
  29.44.7, tag 01WE, checked at StacksMorphisms line 4697. Lemma 38.7(2), tag 0892, used in 1.2 and
  2.2(f), is checked at StacksMorphisms line 3869.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| Scope, statuses, Layers paragraph | Summary; Conventions (iv)–(v); layer guide | reworded |
| Owned elsewhere | Scope and ownership; Exact supplier contracts | reworded; filed ids translated (Part I §1(a) → §1.1, §3(a) → §3.1, §4(c) → §4.3; RankGapsOnThickCrosses §1(a)–(b) → §§1.1–1.2) |
| Conventions (i)–(iv) | Conventions (i)–(iv) | reworded; the five class hypotheses are cited theorems, as filed ("not written as hypotheses") |
| §7 Covers, books and spectral covers | 1.1(a)–(d) | reworded; (e)–(f) added |
| §7 Needs, addition after AlgebraicVectorBundles §4.2 | AlgebraicVectorBundles §4.3 | moved to a new section at the end of its Layer 4; the comparison stays here |
| §8 Sheets | 1.2(b) | reworded; 1.2(a) added |
| §9 The degree adjusted by point blow-ups | 2.1(a)–(b) | reworded |
| §9 Needs, addition (i) to StableReduction §2.5 | — | cited: Tau Ceti `AlgebraicGeometry.Scheme.Hom.isFinite_of_isAmple_pullback` (a proper f with an ample pullback is finite); it covers the filed case, maps given by ample sections, and needs no section in StableReduction |
| §9 Needs, addition to AlgebraicModuliForArithmeticGeometry §1.4 | AlgebraicModuliForArithmeticGeometry §1.10 | moved to a new section at the end of its Layer 1 |
| §9 Needs, addition (iv) to SchemeAndStackFoundations §4.11 | SchemeAndStackFoundations §4.26 | moved to a new section at the end of its Layer 4; statement as filed |
| §10 The projection and the positioning | 2.2(a)–(d) | reworded; (e)–(f) added |
| §10 Needs, addition after bertini_smoothness | SchemeAndStackFoundations §4.27(b) | moved to a new section at the end of its Layer 4, with the more general (a) |
| §11 The projected sheet | 2.3 | reworded |
| §12 Gauges, families and contained sheets | 3.1 | reworded |
| §13 The pencil | 3.2 | reworded |
| §14 The endpoint surface | 4.1(a)–(d) | reworded; (e) and the hypersurface form (f) added |
| §15 Chern classes of the endpoint surface | 4.2(b) | reworded; (a) and (c) added |
| §16 Digit lemma, lattice, endpoint specification | 4.3(a)–(e) | reworded |
| The manuscript | Scope and ownership, Relation to the manuscript (i)–(vi) | reworded |
| Relation to Part III and DivisorClassesOnSurfacesOverFiniteFields | Downstream consumers | reworded |

- Filed statuses ("proved in the collection's Lean development", T1, T2, applied) are carried as
  filed.
- The end goal of "Why it matters" is the first two sentences of the Summary.
- No earlier report has a `corrected:` row.

## Beyond the filed text

- 1.1(e)–(f), 1.2(a), 2.2(e)–(f), 4.1(e)–(f), 4.2(a), 4.2(c), as in the accepted design.
- The general clause (a) of SchemeAndStackFoundations §4.27.
- The Lean acceptance test, with its definitions: `projO1`, `projCoord`, `pullSection`,
  `IsCoverOfDegree`, `planeScheme`, `planeCoord`, `lineIdeal`, `PlaneSheet`,
  `IsSmoothProjectiveSurface`, `IsBirationalOver`, `IsVeryAmpleOver`, `endpointForm`,
  `endpointIdeal`, `endpointSurface`.
- Convention (vi).
- The corner-by-vanishing equivalence in Convention (ii).
- New Checks: the scaling Check of AlgebraicVectorBundles §4.3 and the `xy` Check of
  SchemeAndStackFoundations §4.27.
- Citations of Tau Ceti's Segre, Veronese and zero-scheme declarations in the units.

## Doubts about the filed text

- The statuses "proved in the collection's Lean development" rest on the OAI26lib files named in
  the Locator lines. The worker's cache for OAI26lib holds only `SurfaceDeformation/Main.lean`,
  so this lane did not reopen the other files. The design lane and its review read them at commit
  25d68c0. The statuses stay as filed.
- No filed statement is believed false. No plain slip was found.
