# Triage report: TARGET-EllipticCurveEnvironmentsPartII (board issue #42588)

The verdict is **part-ii**: EllipticCurveEnvironmentsPartII on the base EllipticCurveEnvironments.

- The target continues Part I in the same direction. Part I (#41709, now
  DESIGN-EllipticCurveEnvironments #43078) defines theta data, theta sections, theta models, places
  of ℂ and metrized theta models.
- It posits the metric datum of a metrized theta model (Part I §11(c)) and never builds it.
- This target develops the calculus of those objects (§§1–8). It then constructs that datum over
  every theta model (§13, the headline), and derives the estimates every metrized theta model
  satisfies (§§14–15).
- The filing itself names the three-part family, and Part I's triage fixed its ids for this part.
- Nothing here is planned elsewhere, and no open target or design overlaps it.

The brief (`target.md`) binds the design to C1–C9, the general target G1 (new section 2.7a) and
the additions A1 (CanonicalModelsAndGonality §3.7) and A2 (HeightsRationalPointsAndObstructions
§0.18).

## 1. What was read

- **The filed text**, all 16 sections (`packages/EllipticCurveEnvironmentsPartII/filed.md`).
- **Part I.**
  - Its filed text, `packages/EllipticCurveEnvironments/filed.md`: §§3, 6, read for φ and the
    calculus.
  - Its triage brief `packages/EllipticCurveEnvironments/target.md`: the conventions C1–C8 and
    G1–G3, which this part inherits.
- **The full texts of the board issues of the family and of its likely consumers**, read with
  read-only `gh issue view` on the board repository:
  - #42589 (Part III);
  - #42643–#42647 (EllipticCurveTorsorPoints I–V);
  - #42586–#42587 (LocalDifferentsThroughEmbeddings I–II);
  - #42677–#42680 (AmbientAbelianVarieties I–IV);
  - #42717–#42719 (ArcsAndDiscsOnAmbientAbelianVarieties I–III);
  - #42739–#42741 (SmallSectionsOnAmbientAbelianVarieties I–III);
  - #42777–#42778 (InternalWeakCurves I–II);
  - #42334 (RestrictionToSynchronizedIntervals VIII).
- **The supplier sections on main** (content checkout at d6212b7). The cited sections were opened
  and read:
  - ModularCurvesPartII §1.4a;
  - SpecialFunctionsLame §5.1;
  - ShortGRH/ThetaFunctionsAndUnitsOfCMLattices §§1.1, 1.2, 1.6, 6.1;
  - ShortGRH/AbelianSchemesWithThetaStructuresAndTheirCohomology §1.2;
  - EllipticFunctionsLiouvilleTheory §3.1;
  - SpecialFunctionsTheta §1.5;
  - ModularCurves §1.3;
  - EllipticCurves §§1.10, 4.2;
  - CanonicalModelsAndGonality §3.7;
  - HeightsRationalPointsAndObstructions §§0.18–0.24.
- **The pinned Tau Ceti and Mathlib**: the declarations listed in §4 below.

## 2. Consolidation (step 0)

Every open target and design in the brief's list was compared by object. The objects searched
were:

- theta sections on ℝ² and the sections X = σ²x, Y = σ³y;
- zeta sums and mild functions;
- the disc function ρ_w, the raw metric log(|σ|/ρ) and the doubling correction;
- metrics at a place and the transport ratio across Aut ℂ;
- slack and weights of theta sections;
- quadratic functions with a one-sided doubling limit;
- the pencil trick.

Searches:

- `roadmaps grep -i 'metri[sz]ed theta|theta model|theta section|disc function|doubling correction|raw metric'`.
  Hits on main and at the open heads are other objects: Hermitian theta sections of abelian
  varieties, theta models of exceptional theta correspondences, and univalent disc functions.
- The same regex over every `target.md` and README under `packages/`. The only hit is Part I.
- `roadmaps grep -i 'pencil trick'`. The only hits are CanonicalModelsAndGonality §3.7, on main
  and in progress-report PR #7627, with the same text.
- `roadmaps grep -i 'parallelogram (in)?equality|approximate parallelogram|upper parallelogram|quasi-?quadratic'`
  and `roadmaps grep -i "Tate's limit"`. Every hit is either HeightsRationalPointsAndObstructions
  §0.18 with its users (ArithmeticDynamics, ArakelovGeometryAndAbelianHeightsPartII), or the
  Mathlib naive-height law. None states the one-sided statement of A2.

The board targets that name these objects all cite this part. None plans them:

| Target | What it takes from Part II |
| --- | --- |
| EllipticCurveEnvironmentsPartIII (#42589) | §§1, 3, 6–9, 11, 13–15; §3(b), §6(b), §7(a), (b), (d), §8, §15(b)–(d) |
| EllipticCurveTorsorPoints I (#42643) | §§7–8, 11, 13, 14; §7(b)–(d), §8(a), §11(b), §14(c)–(d) |
| EllipticCurveTorsorPoints III (#42645) | §§1, 4–7, 11, 14–15; §5, §11(a), §14(c)–(d) |
| EllipticCurveTorsorPoints IV (#42646) | §§7, 14; §7(b), (d), §14(c) |
| EllipticCurveTorsorPoints V (#42647) | §§7, 14 |
| AmbientAbelianVarietiesPartIII (#42679) | §8(a), quadratic functions on abelian groups |

EllipticCurveTorsorPoints I has its own clauses on quadratic functions: one bounded above is
nowhere positive (its §3(d)), and Cauchy–Schwarz (its §4(c)). These are further facts; they do
not overlap §8.

ArcsAndDiscsOnAmbientAbelianVarieties I–III matched only "EllipticCurveEnvironmentsPartIII"; they
are not consumers of this part.

LocalDifferentsThroughEmbeddings I–II cite only Part I §11(a) of this family. So
Part I → LocalDifferentsThroughEmbeddings I → this part has no cycle.

So nothing is merged.

## 3. Ownership and duplication (step 1)

No roadmap, open pull request, board package or library owns the target as a whole. Section by
section:

- **§1, the addition law.**
  - The pinned Tau Ceti has the classical laws for the lattice σ:
    - `PeriodPair.weierstrassSigma`, the canonical product, which is ModularCurvesPartII §1.4a's
      `latticeSigma`;
    - `PeriodPair.logDeriv_weierstrassSigma`, σ′/σ = ζ, which SpecialFunctionsLame §5.1 calls
      "auxiliary";
    - `PeriodPair.weierstrassSigma_add_mul_weierstrassSigma_sub`, the addition law, for all
      u, v ∉ Λ;
    - `PeriodPair.weierstrassSigma_two_mul`, σ(2z) = −℘′(z)σ(z)⁴ for all z;
    - the reduced versions `PeriodPair.reducedSigma_add_mul_reducedSigma_sub` and
      `PeriodPair.reducedSigma_two_mul`.
  - Part II's §1 is these laws transported to the collection's σ on ℝ². X, Y, the S(·, 0)
    memberships and Y² = X³ + AXσ⁴ + Bσ⁶ are new. Not a duplicate.
  - TFUCM §1.2's remark that "the libraries at the pins have neither ... Weierstrass's sigma
    function" is stale against the current pin. C3 tells the design to cite the declarations.
- **§4, the dimension.** It is the classical count in another frame, through Part I's 2.5a:
  - Tau Ceti `ZLattice.finrank_thetaSpace_nsmul_appellHumbertData` (LatticeSigma.lean);
  - `TauCeti.AppellHumbertData.IsPositive.finrank_thetaSpace_add_ofAddChar` (Frobenius.lean).

  The filing proves it from Part I §7 alone and keeps the comparison in a Compare line.
- **§6(b), the Weierstrass basis.**
  - The filing's Compare line says Tau Ceti has the monomial basis "without pole orders". That is
    wrong at the pin. Tau Ceti
    `WeierstrassCurve.Affine.mem_riemannRochSpace_natCast_zsmul_ofPoint_infinity_iff`
    (Affine/FunctionField/Genus.lean) states L(n·O) = {p + qy : 2 deg p ≤ n, 2 deg q + 3 ≤ n}
    for every elliptic Weierstrass curve over every field.
  - `WeierstrassCurve.Affine.dim_natCast_zsmul_ofPoint_infinity` gives ℓ(n·O) = n.
  - This is the general form of §6(b). C3 corrects the Compare line.
- **§7, discs.**
  - EllipticCurves §1.10 (formal group, four milestones) and §4.2 (the reduction filtration
    E₀ ⊇ E₁) state the formal group and the kernel of reduction. Neither states the ultrametric
    law ρ(P + Q) ≤ max(ρ(P), ρ(Q)) for all radii.
  - Tau Ceti has the discrete levels: `WeierstrassCurve.formalPointFiltration` and
    `WeierstrassCurve.mem_formalPointFiltration_iff_valuation_xCoord` (FormalGroup/Point/Depth.lean).
    There, P ∈ E_k ⟺ P = 0 or exp(k)² ≤ v(x(P)), over the completion at a height-one prime with
    an integral model.
  - That is the special case r = |π|^k over complete discretely valued fields of what G1
    states for every radius r < 1 and every nonarchimedean absolute value. Not a duplicate.
- **§8, quadratic functions.**
  - (a) is mostly Tau Ceti LinearAlgebra/QuadraticForm/OfParallelogram.lean: zero, negation,
    ℕ- and ℤ-scaling, the triple identity, additivity of the polar, and `ofParallelogram`. Its
    hypothesis is `IsSMulRegular N 2`.
  - Only the two clauses on elements of finite order are new. Each is two lines from the cited
    lemmas.
  - (b) is not in HeightsRationalPointsAndObstructions §0.18, whose `tateLimit` API is generic,
    nor in §0.19, which gets quadraticity from the cube theorem.
  - The nearest library statement is the elliptic, two-sided one:
    `WeierstrassCurve.Affine.Point.canonicalHeight_parallelogram_law`. It uses the approximate
    law `approx_parallelogram_law` of Mathlib's `NumberTheory/Height/EllipticCurve.lean`.
  - So A2 is a real addition, and (b) is this roadmap's own case of it, with the "safe" clause.
- **§§9–15.**
  - Metrics at a place, the transport ratio, the archimedean metric from the gauge, existence over
    every theta model, slack and weights are the collection's own objects on Part I's
    structures. No roadmap has them.
  - HeightsRationalPointsAndObstructions §0.23 builds canonical point metrics by contraction, and
    §0.24 has the elliptic Néron function with ν(2P) = 4ν(P) − log|ψ₂(P)|_v. They are comparisons
    (filed §14 Compare). The objects differ: a place of ℂ, the quadratic N_w carried along, and
    no identification.
  - For §11(d), Tau Ceti `WeierstrassCurve.weilPairing_torsionGaloisAction` (Galois
    equivariance of e_N) is the comparison, through Part I 1.3 (χ_n = e_n).

## 4. Library declarations checked at the pins

Each was found by name in the pinned source and its statement read.

- **Tau Ceti, the σ function**: `PeriodPair.weierstrassSigma`,
  `PeriodPair.logDeriv_weierstrassSigma`, `PeriodPair.weierstrassSigma_add_mul_weierstrassSigma_sub`,
  `PeriodPair.weierstrassSigma_two_mul`, `PeriodPair.reducedSigma`,
  `PeriodPair.reducedSigma_add_mul_reducedSigma_sub` and `PeriodPair.reducedSigma_two_mul`.
- **Tau Ceti, theta spaces**: `ZLattice.finrank_thetaSpace_nsmul_appellHumbertData` and
  `TauCeti.AppellHumbertData.IsPositive.finrank_thetaSpace_add_ofAddChar`.
- **Tau Ceti, Weierstrass curves**:
  - `WeierstrassCurve.Affine.mem_riemannRochSpace_natCast_zsmul_ofPoint_infinity_iff` and
    `WeierstrassCurve.Affine.dim_natCast_zsmul_ofPoint_infinity`;
  - `WeierstrassCurve.formalPointFiltration` and
    `WeierstrassCurve.mem_formalPointFiltration_iff_valuation_xCoord`;
  - `WeierstrassCurve.weilPairing_torsionGaloisAction`.
- **Tau Ceti, quadratic maps and heights**:
  - `TauCeti.QuadraticMap.ofParallelogram` with `map_zero_of_parallelogram`,
    `map_neg_of_parallelogram`, `map_nsmul_of_parallelogram`, `map_zsmul_of_parallelogram`,
    `map_add_add_add_map_of_parallelogram` and `polar_add_left_of_parallelogram`;
  - `TauCeti.tateLimit` with `tendsto_tateLimit`, `abs_tateLimit_sub_le`, `tateLimit_comp` and
    `tateLimit_unique`;
  - `WeierstrassCurve.Affine.Point.canonicalHeight_parallelogram_law`.
- **Tau Ceti, Riemann–Roch spaces**: `TauCeti.riemannRochSpace_add_poles_eq_sup` and
  `TauCeti.mem_riemannRochSpace_add_poles_iff` (FieldTheory/FunctionField/RiemannRoch/Pencil.lean).
- **Mathlib**: `QuadraticMap.polar`, `tendsto_atTop_ciInf`, `dslope`,
  `LinearMap.finrank_range_add_finrank_ker`, `PadicComplex`, `IsNonarchimedean`,
  `WeierstrassCurve.Affine.Point` and Tau Ceti's `WeierstrassCurve.Affine.Point.xCoord`.
- **Not found at the pin**: EllipticFunctionsLiouvilleTheory §3.1's
  `IsEllipticFunction.exists_eventuallyEq_add_sum_iteratedDeriv_weierstrassZeta`. It is a planned
  name; only the predicate `PeriodPair.IsEllipticFunction` exists. C3 cites the section instead.

## 5. The additions (step 5)

**A1, CanonicalModelsAndGonality §3.7: the base-point-free pencil trick.**

- §3.7 (Max Noether) mentions the trick in its source line and lists it in its Needs line as a
  target "of this section". It states it nowhere.
- Searched in Tau Ceti for `riemannRochSpace`, "pencil" and "base point". Found:
  - Pencil.lean: L(A + (z)∞) = L(A) + zL(A) when deg(A − (z)₀) ≥ 2g − 1, with the
    intersection L(A) ∩ zL(A) = L(A − (z)₀) inside its proof;
  - Gonality/Basic.lean: a divisor of least degree with ℓ ≥ 2 is base-point-free;
  - RiemannRoch/SectionRing.lean: sections without a common base point cover Proj.

  None states the exact sequence for a general pair s, t ∈ L(D) with base divisor B.
- So Tau Ceti's pencil is the special case s = 1, t = z, D = (z)∞, B = 0. It holds only in the
  high-degree range. It is cited as such, and the whole filed statement is the addition.
- Route checked:
  - c ↦ (tc, −sc) lands in L(E)², since t ∈ L(D − B) and c ∈ L(E − D + B).
  - Exactness: if sa + tb = 0, take c = a/t, or −b/s when t = 0 (then a = 0, as s ≠ 0). At each
    P, min(ord_P s, ord_P t) = B(P) − D(P), by maximality of B. Whichever of s, t attains it
    gives ord_P c ≥ −(E − D + B)(P).
  - Corollary: for genus one with exact constants, ℓ(A) = deg A for deg A ≥ 1, and ℓ = 0 for a
    non-principal divisor of degree 0. With deg D ≥ 1 and deg E ≥ deg D this gives
    2 deg E − ℓ(E − D) = deg D + deg E = ℓ(D + E).
  - Correct as filed.

**A2, HeightsRationalPointsAndObstructions §0.18: Tate's limit under an approximate upper
parallelogram inequality.**

- §0.18 on main, unchanged at the heads of #3027 and #7685, has `tateLimit` for a self-map
  φ: S → S, the bound C/(d − 1), the composition law and uniqueness. §0.19 gets quadraticity
  for line bundles through the cube and uniqueness. Neither has the one-sided bounds or
  quadraticity from an inequality.
- Route checked:
  - The law at (0, 0) gives f(0) ≥ −A/2. At (x, x) it gives
    f(2x) ≤ 4f(x) − f(0) + A ≤ 4f(x) + 3A/2.
  - So |f(2x) − 4f(x)| ≤ max(|B|, 3|A|/2), and §0.18 applies with d = 4.
  - q − f telescopes as Σ_n (f(2y_n) − 4f(y_n))/4^(n+1), with y_n = 2ⁿx. Each term lies in
    [−B/4^(n+1), (3A/2)/4^(n+1)], so f − B/3 ≤ q ≤ f + A/2.
  - The n-th iterate satisfies the upper inequality with A/4ⁿ, so q satisfies it with 0. At
    (x + y, x − y), with q(2x) = 4q(x), this gives the reverse inequality.
  - Correct as filed.
- The filed §8(b) is the case A = 0. Its own route (monotone iterates and `tendsto_atTop_ciInf`)
  was checked too: s_n is nonincreasing because f(2x) ≤ 4f(x), and s_n ≥ f − B by induction.
  The safe clause follows by induction.

## 6. Generality (step 3)

- **G1 (new 2.7a).**
  - The filed §7(b)–(c) is stated on T² at places of ℂ over primes. Its route uses only the
    chord identities of Part I §9(b), which hold on Mathlib's points over any field whenever
    P, Q and P + Q are nonzero, and the bounds |a|, |b| ≤ 1.
  - The same proof therefore gives the law for a short Weierstrass curve over any field with a
    nonarchimedean absolute value and integral a, b, with no discriminant condition for (i)–(ii).
    For each r < 1 the closed and open balls are subgroups.
  - This generalises Tau Ceti's discrete filtration (§3 above). Consumers that use Mathlib's point
    types can cite it.
- **No other new target.**
  - The general forms of §§1, 4 and 6(b) are already stated (§3 above).
  - Those of §§5 and 8(b) are A1–A2.
  - The metrics of §§10–13 depend on the collection's σ on ℝ², so a general form would be the
    Néron-function theory of HeightsRationalPointsAndObstructions §0.24. That is a comparison
    and stays one.

## 7. The formal library (OAI26lib)

**Fetches.**

- The sixteen files were fetched through the sources service at commit 25d68c0, one scratch
  manifest per file: Addition, Zeta, Regular, RR, Weierstrass, Disk, Good, Quadratic, MetricAt,
  FiniteMetric, Ratio, ArchMetric, MetricExists, Metric, Weight and World.
- Every one of the 163 declarations named in the filed Source lines exists in its file. So do the five `logN_*` lemmas of Metric.lean and the unnamed `FiniteDimensional` instance of RR.lean (extraction line 32).
- Every filed line range ends inside its file.

**Statements read.**

- **The headline.** `Model.exists_geo (E : Model) : ∃ G : Geo, G.toModel = E`
  (OAI26lib, EC/MetricExists.lean, extraction line 17).
  - There is no hypothesis or class argument.
  - The proof takes A from `arch_metric` and B = |Δ|², picks N > max(A, B), sets
    C = N + |a| + |b| + 1 and chooses the metrics per place by `choose`. This is the filed route.
- `finite_metric : ∃ q D, E.MetricAt w (|(Δ:ℝ)|^2) q D` (EC/FiniteMetric.lean, extraction line
  147). Its safe predicate is "ρ < 1 or |Δ|_w = 1", as filed.
- `arch_metric : ∃ C, ∀ g, ∃ q d, E.MetricAt (.inf g) C q d` (EC/ArchMetric.lean, extraction
  line 176).
- `MetricAt` (EC/MetricAt.lean, extraction lines 35–42) has the seven fields of filed §9(c).
  `ExactAt` (lines 31–33) is False at archimedean places, and "good or ρ < 1" over p.
- `finrank_space` (EC/RR.lean, extraction line 97) has the hypotheses d ≥ 0 and
  (d = 0 → [z] ≠ 0), as filed §4(c). `rr` is the case d > 0.
- `pencil_trick` (EC/RR.lean, extraction line 129) has the hypotheses of filed §5.
- `exists_of_upper` (EC/Quadratic.lean, extraction line 85) has the hypotheses and conclusion of
  filed §8(b).
- `rho` (EC/Disk.lean, extraction line 29) is |g·P| at archimedean places and
  (√max(1, |x(P)|_w))⁻¹ at places over primes. `rho_ultra` is line 87.

**Inequalities checked by hand** (the library closes them by its own decision procedure):

- §10(e): D ∈ [ρ, |Δ_ℝ|ρ] and D²max(1, |x|) ∈ [1, |Δ_ℝ|²] ⊆ [1/C, C] for C = |Δ_ℝ|².
- §12(e): with x(Q) = 0, H(P) = δ²max(1, |x|) off 0 and H(0) = 1, so H is continuous and
  positive on T².
- §14(e):
  - Over a prime, δ⁶|y|² ≤ max(s³, s⁴, s⁴) = s⁴.
  - At archimedean places, δ⁶|y|² ≤ 3s⁴ ≤ s¹⁰, since s ≥ 2.
  - The slope bounds are |m|²r² ≤ 3s ≤ s⁴ (archimedean) and ≤ s (over a prime).
- §9(a) for every Hamel projection: Part I §3(b) gives φ root-of-unity values for every β, so
  |μ(l, z)|_w = 1 at every place (C9).

## 8. The manuscripts (filed §16)

Both PDFs were read through the sources service. Printed pages equal page positions: the running
heads were read at OAI26BSD lines 1154, 1203 and 1299 and at OAI26TSF lines 943, 1004 and 1045.

**M1, OAI26BSD.**

| Locator | Page | Witness |
| --- | --- | --- |
| §3.2 | p. 24 | line 1130 |
| Definition 3.4, jet evaluation; dimensions by Riemann–Roch | p. 25 | lines 1155, 1164 |
| Definition 3.6, χ_p from the trivialised Poincaré fibre | p. 25 | line 1174 |
| Theorem 3.7 | p. 25 | line 1180 |
| Theorem 3.7 (iv), the Fourier formula | p. 25 | line 1213 |
| §3.2.2: doubling iteration, bounded log ratio, distance ≫ 1/n at infinity, ‖σ‖ = abs(u) on the open unit disc | p. 26 | lines 1218, 1225–1226, 1236, 1243 |
| §3.2.3 | p. 27 | line 1270 |
| §3.2.4 | p. 28 | line 1305 |

Cauchy estimates and the maximum principle occur in §§3.2.2–3.2.4 (lines 1253, 1301, 1327).

**M2, OAI26TSF.**

| Locator | Page | Witness |
| --- | --- | --- |
| §2.2 | p. 20 | line 967 |
| Definition 2.7, log root discriminant | p. 20 | line 971 |
| Definition 2.9, canonical metric, contraction by 1/4 | p. 22 | lines 1047–1052 |

Minkowski's theorem in §2.2 is at lines 1022–1042.

Every §16 line of the filing agrees with the text. C2 replaces the filing's build/main.tex lines
by these printed numbers.

## 9. Suppliers in open pull requests

`roadmaps overlaps` was run for each supplier on main (index of 2026-12-22):

- **HeightsRationalPointsAndObstructions** is changed by #3027 and #7685. `roadmaps show --pr`
  at both heads gives §0.18 word for word as on main, with no one-sided limit anywhere.
- **EllipticCurves** is changed by #4629, which splits large layers. At its head §§1.10 and 4.2
  keep their ids, and no id this part cites is dropped.
- **ModularCurves** is changed by #5447, a Tau Ceti pin bump. At its head §1.3 is unchanged.
- **No open pull request changes** CanonicalModelsAndGonality, ModularCurvesPartII,
  SpecialFunctionsLame, ThetaFunctionsAndUnitsOfCMLattices,
  AbelianSchemesWithThetaStructuresAndTheirCohomology, EllipticFunctionsLiouvilleTheory or
  SpecialFunctionsTheta.

## 10. Sources and references

- The manifest records OAI26BSD, OAI26TSF and OAI26lib. Each reuses the key under which the
  family and the collection already record the work, at commit 25d68c0, as author-page and
  certified.
- No text was missing, and `needs-references.toml` was not written.
- The library's per-file fetches stayed in scratch manifests; the package manifest keeps the one
  key.

## 11. Notes for the design

- Part I's triage brief is binding background, especially its C1 ids, G1 (2.5a), G2 (3.9e) and
  G3 (β as data).
- The acceptance test imports Part I's Suggested.lean (C8). Roadmaps on main already import
  their suppliers' Suggested.lean, for example AdicEtaleGeometry imports AdicSpacesPartII's.
- The filing's "Owned elsewhere" paragraph and its Needs lines cite sections only. C3 adds the
  declarations and corrects the §6 Compare line.
- No suspicious text was found in the issue texts or in the fetched sources. Nothing in them
  asked for an action.
