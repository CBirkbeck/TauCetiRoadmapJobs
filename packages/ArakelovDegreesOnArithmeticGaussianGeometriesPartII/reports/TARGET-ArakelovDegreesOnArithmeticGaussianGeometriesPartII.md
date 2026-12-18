# Triage report: TARGET-ArakelovDegreesOnArithmeticGaussianGeometriesPartII

**Verdict: part-ii.** Name ArakelovDegreesOnArithmeticGaussianGeometriesPartII (the suggested name). Base ArakelovDegreesOnArithmeticGaussianGeometries.

The brief is `packages/ArakelovDegreesOnArithmeticGaussianGeometriesPartII/target.md`, and the manifest `packages/ArakelovDegreesOnArithmeticGaussianGeometriesPartII/sources.toml` has one key, AAC26. Nothing is requested: there is no `needs-references.toml`.

## What was read

- **The full filed text.** Board issue #37111 (the job brief truncates it). It has seven sections (§§8–14) in Layers 3–5, plus "Not in this roadmap", "Why it matters", "Known sources" and "Licence". Nothing in it reads as an instruction to the worker, and no passage was suspicious.
- **The base.** The triage brief `packages/ArakelovDegreesOnArithmeticGaussianGeometries/target.md` (#37110) and the base design README at 60463da (branch chris-x24/DESIGN-ArakelovDegreesOnArithmeticGaussianGeometries, board job #38862, submitted). Also its review `packages/ArakelovDegreesOnArithmeticGaussianGeometries/reports/REV-DESIGN-ArakelovDegreesOnArithmeticGaussianGeometries.md` (needs changes; F01, C01–C03, N01–N03; no renumbering). A fix round (#38938) is claimed.
- **The suppliers at their heads, read through `roadmaps show`:**
  - ArithmeticGaussianGeometriesPartII (#7255);
  - LatticeSystemsWithRealScalingAndPlaces (#7030);
  - ContinuousRankLatticesAndFiltrations (#6941) and its Part II (#7002);
  - EntropyProfilesAndGaussianModels (#7099) and its Part II (#7129);
  - RealisationOfMatrixRankFunctionals (#7014);
  - GaussianModelsFromPlanarPricesPartII (#7258).
- **The board packages:** ArithmeticGaussianGeometries and RealisationOfMatrixRankFunctionalsPartII (design READMEs). The suppliers' own triage briefs were used to translate the filed supplier numbers into design numbers (the table in the brief).
- **The merge order.** Suppliers sit at 6, 7, 8 and 500–507. The base is not yet in the order, because its design is not accepted.
- **The open targets** whose text names this one, read in full:
  - #37138 and #37139 (HeightsOfFilteredBinaryForms I, II);
  - #37162 (PrimePowerFiltrationSystemsPartII);
  - #37240 (RankDimensionComparisonAndPrimeVanishingPartIII);
  - #37662, #37663 (FrobeniusPrimeSumBounds… I, II).

  I also read #37130, #37131, #37161, #37238, #37239, #37249, #37351, #37352, #37355, #37356, #37664. None of them names §§8–14 or plans these objects.

## Searches and results

| search | where | result |
|---|---|---|
| filtration height; filtration heights | `roadmaps grep`, main and 413 open PRs | no match |
| degree defect | same | only VectorBundlesAndIsocrystals (vector bundles), unrelated |
| box sum; box defect; local box | same | CRL2 4.2, 7.2 (the box sum ⊞ = ∗, a supplier); EPGM 7.3 (box sums with independent steps); no box defect |
| integral structure; change of integral | same | unrelated (AInfCohomology, AGG2 summary wording, model changes elsewhere) |
| row tower | same | RowTowerAndRallisIdentities (theta lifts), unrelated |
| invariance estimate; Gaussian step; asymptotic place | same | none, except AGG2 "Not in this roadmap: Arakelov degrees and the asymptotic place" and GMFPP2 wording on Gaussian steps |
| Arakelov degree | same | classical hermitian degree (ArakelovGeometryAndAbelianHeights §1.3); scope lines of EPGM2, AGG2, LSRSP leaving it to later roadmaps |
| supermodular up to; midpoint concav; Fix(I) | same | no match |
| near-maximi | same | CRL2 10.x slope maximisers and EntireCurvesAndGeneralTypePartII 11.1 (complex analysis), unrelated |
| integrated degree | same | CRL Layer 8 (ID_deg, 8.2 superadditivity): neighbour, used by G2 |
| Gaussian moments, binary entropy | pinned Mathlib and Tau Ceti | Tau Ceti `TauCeti.Probability.integral_sub_pow_four_gaussianReal`; Mathlib `Real.binEntropy`, `integral_univ_inv_one_add_sq`, `ProbabilityTheory.gaussianReal` |
| supermodular | Tau Ceti | Harder–Narasimhan, twisted heights, cooperative games: unrelated |

**Why part-ii, not design or duplicate.**

- The base's design lists all of §§8–14 under "Not in this roadmap", naming this roadmap, and lists it first among its downstream consumers.
- Every object here is built on one fixed Arakelov degree: δ, δ_ℚ, D, deg_ν, D_ν, sci_ℓ, the place. The base defines and constructs that degree.
- Nothing on main, in an open pull request, in a board package or in the libraries owns these objects.

**Why no merge.**

- The base design (#38862) excludes this content, and this target is not narrower than the base.
- The six consuming targets cite §§8–14 as owned elsewhere and restate none of it.
- FrobeniusPrimeSumBounds… (#37662) defines a counterpart of §9 over a number field L and checks it against §9 at L = ℚ. That is an extension in its own roadmap, which G6 serves. It is not a second owner.

## Mathematical checks (recomputed here)

| statement | check | result |
|---|---|---|
| §8(c) | (D7) with S ∩ ker g = 0; (D8) with X ∩ ker pr = 0 ⊕ flat X | holds; stated with max(g) in place of the bound q |
| §8(d) | route: g = (t; q·1), cocycle, δ(K, g) = rank K·log q; then b·log(1 + a) + (b + 2a)·log 2 ≤ 2(a + b)·log(2(a + b)) for a = card ι ≥ 1, b = card κ | holds; the rational case via q = den(t) and the integer bound ⌊qN⌋ ≥ 1 for t ≠ 0 |
| §8(e) | g(x, x′) = (x + x′, x′): pr(gX) = S + S′, flat(gX) = S ∩ S′, cost = card ι·log 6, gdef(pr, gX) = jdef(S, S′) | error card ι·log 24 (log 24 ≈ 3.178 ≤ 4): G3 |
| §8(f) | e = 1 division matrix: (l′w)_0 = w_1 = p₂f₀ (c = p₂) and −w_0 = p₁f₀ (c = p₁); entries are products of e − 1 factors | lower bound holds for every p ≠ 0; upper bound from (d), as rank(m_p S) = rank S: two-sided (G4) |
| G4 | s·t = c·1, cocycle with S ∩ ker(c·1) = 0 and δ_ℚ(S, c·1) = rank S·log abs(c); (d) for s | rank S·log(abs(c)/M) − 2λ ≤ δ_ℚ(S, t) |
| §8(g) | m(z) = Σ_(−R<j≤R) rank z_j − R; 8R·λ(4R + 1) ≤ 160R²·log(2R): R = 1 gives 92.1 ≤ 110.9, and in general log(8R) ≤ 5·log(2R) | holds |
| §10(a) | the three steps: §9(c) for E, §8(d) for E with entries ≤ N, §9(c) for the projection with Γ ∩ ker p = 0 and (card ι + card κ)·log 2 ≤ λ(card ι + 2·card κ) | holds |
| §11, κ form | D(T) ≤ δ·Σ_k φ(θ + kδ); φ increases then decreases, maximum log 2 at 0; Riemann-sum bound | D(T) ≤ κ·σ + δ·log 2. Simpson's rule with step 1/2 on [0, 3] gives ∫_0^∞ h(P(Z ≥ u)) du ≈ 0.90, so κ ≈ 1.81. κ ≥ 2·h(P(Z ≥ 1)) ≈ 0.87 ≥ log 2, so C ≥ κ suffices |
| §12(c) with log 24 | (b) with e = log 24 (§8(e) in one coordinate) | C ≥ 24·log 24 ≈ 76.27 |
| §13, factor 3 | source lemma for a ≥ 1, R ≥ 1. For a ≤ 1: B·a·‖y°‖ ≤ B·R ≤ C·B^(3/2)·R·log 2 when C ≥ 2, using ‖y°‖ ≤ R (rank measure on [−R, R]). R = 0: y = const_0 and both sides are 0. B = 0 is vacuous | holds for C ≥ 18·C₀ + 33; with C₀ = 24·log 24 this is ≈ 1405.9 |
| §13 constants | (Λ/2)ϱ² = βaϱ; B·a·t ≤ 2βaϱ + 8β²ε by AM–GM; 3β + 1755β²R·log(…) ≤ 1761β²R·log(…) | as filed |

## Source checks

AAC26 is one key for the whole repository, as in the base. ScalarColumnImage.lean was fetched into the package manifest. The other 32 files were fetched through the service into scratch manifests, all at 91ea0fd, with no refusal; none contains sorry or an axiom.

The extraction line equals the file line plus 4. The witnesses below are extraction lines:

- **AAC26 (MDD/ScalarColumnImage.lean)**
  - line 17: λ;
  - line 18: den;
  - lines 22–23: the grid;
  - line 24: ht;
  - lines 29–31: sci_ℓ, an infimum read as a real;
  - lines 37–40: a change of integral structure;
  - lines 61–65: D, δ, δ_ℚ;
  - lines 73–76: deg_ν, D_ν, pl;
  - lines 80–81: the Gaussian step condition;
  - lines 83–84: the box condition;
  - lines 86–92: the invariance condition with the factor 5;
  - lines 151–161: the ten conditions, three of them this roadmap's;
  - lines 166–193: the data and properties (i)–(vi) of §14.
- **AAC26 (MDD/AddBound.lean)**
  - lines 44–46: denominators;
  - lines 57–58: scaling;
  - lines 102–103: the determinant law;
  - lines 121–122: the cocycle identity;
  - lines 151–152: §8(d);
  - lines 179–181: the join inequality with 4·card ι;
  - lines 185–187: the lower bound from a left inverse, behind G4;
  - lines 202–203: the linear form for coprime p.
- **AAC26 (MDD/DegBound2.lean)**
  - lines 51–53: §8(c);
  - lines 66–67: the projection;
  - lines 81–82: §8(d) for integer t;
  - lines 113–115: the join inequality.
- **AAC26 (MDD/Matrix.lean)** lines 58–59: the left inverse of a coprime linear form.
- **AAC26 (MDD/Row.lean)**
  - lines 21–24: the step lemma (G5);
  - lines 86–88: the tower;
  - line 122: the 160R² bound;
  - lines 138–139: the consequence.
- **AAC26 (FH/GaussianReal.lean)**
  - line 16: h ≤ 2√q;
  - lines 38–39: the fourth-moment bound;
  - lines 68–69: the pointwise bound with (3 + 4√(E Z⁴));
  - line 90: ∫ (1 + (a/s)²)⁻¹ = s·π.
- **AAC26 (LDP/PrimeWeightedDegrees/HpSumLeSum2.lean)**
  - lines 25–27: the Gaussian condition from (3 + 4√(E Z⁴))·π;
  - lines 56–57: the box condition from 96.
- **AAC26 (LDP/PrimeWeightedDegrees/ArithmeticBox2.lean)**
  - lines 79–82: the factor-3 form, for a ≥ 1, R ≥ 1, β⁴ = B³, 1 ≤ β ≤ B, with constant 18·C + 33;
  - lines 141–144: the factor-5 general form;
  - lines 179–181: the condition at every C ≥ 18·C₀ + 33.
- **AAC26 (FH/PsiLeSupp.lean)** lines 108–113: the core statement of §13.
- **AAC26 (FH/MaxLeRange.lean)** lines 136–139: approximate midpoint concavity.
- **AAC26 (FH/MetricSpaceMemElimFixData.lean)**
  - lines 37–38: near-maximisers within 4·√(ε/Λ);
  - lines 78–79: the projection bound for fixed sets over intersections of coordinate sets (G7).
- **AAC26 (FH/StepBound.lean)** lines 75–77: the averaging lemma for discretisations, for general χ ≥ 0 (G2).
- **AAC26 (FH/PowLeAdd.lean)** lines 71–73: the rank jump of §10(b).
- **AAC26 (LDP/FinrankAndSaturationBounds/LamTendstoAtTopMono.lean)** lines 34–36: existence of the §14 data under the filed hypotheses on 𝒰, u and lam.
- **AAC26 (LDP/WordMatrices/Points.lean)**
  - line 51: the closure of the word points is closed, convex and nonempty;
  - line 58: 𝔏 has total rank 1.
- **AAC26 (GaussianGeometryEstimates/BoundedFiltrationIntegrals/DegLog3.lean)** line 28: the ten conditions at 2000. This is the consumer #37139's package.

The filed locators that were spot-checked all point at the material named:

- ScalarColumnImage.lean, at every range the filed text gives;
- AddBound.lean, DegBound2.lean, Row.lean, GaussianReal.lean, HpSumLeSum2.lean, ArithmeticBox2.lean;
- PsiLeSupp.lean, MaxLeRange.lean, PowLeAdd.lean, LamTendstoAtTopMono.lean.

## Decisions recorded in the brief

- G1: alphabets (P13 needs the constancy of invariant filtrations, proved on the mixed alphabet).
- G2: D = −ID_deg; the grid lemma and the averaging lemma in lattice generality, with their home in CRL Layer 8.
- G3: sharper constants as targets, with the development's constants as consequences.
- G4: the lower bound from a controlled left inverse; the two-sided linear form for every p ≠ 0.
- G5: the row-tower step lemma as a statement.
- G6: one-prime forms, for reuse over number fields.
- G7: the metric lemmas of §13 in general form, with their home in CRL2 Layer 2.
- G8: routes for the filed T2 and T3 parts, at least an outline for §14.

## Checks run before submission

- `tauceti_roadmap_worker.lanes.target.triage_problems` on target.md;
- `tauceti_roadmap_worker.board.file_problems` on the three deliverables;
- `tauceti_roadmap_worker.gates.manifest_text_problems` on sources.toml.

The results are in the job's final summary.
