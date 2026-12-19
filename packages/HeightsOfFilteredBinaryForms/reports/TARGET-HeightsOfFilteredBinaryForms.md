# TARGET-HeightsOfFilteredBinaryForms: triage report

**Verdict: `design`.** Name HeightsOfFilteredBinaryForms (kept), no base, no owner. The brief is `packages/HeightsOfFilteredBinaryForms/target.md`.

## What was read

- **The filed text.** The full body of board issue #37138: §§1–5, the "Not in this roadmap" paragraph, Why, Known sources and Licence. The job brief quotes a truncated copy, so the full body was read from the issue. The full body of the companion target #37139 (HeightsOfFilteredBinaryFormsPartII, §§6–11) was read too, for what it takes from §§1–5.
- **Suppliers, at their current heads.**
  - ContinuousRankLatticesAndFiltrations (#6941, 6bd1b31) and its Part II (#7002, 17e47b7). Their filed→design tables were taken from the board design READMEs, and the headings were checked against the PR READMEs.
  - ArithmeticGaussianGeometriesPartII (#7255, ebe5873), sections 4.1, 5.1, 5.3 and its Downstream consumers.
  - LatticeSystemsWithRealScalingAndPlaces (#7030, 48696c9), Layers 11–13 headings.
  - EntropyProfilesAndGaussianModels (#7099) and EntropyProfilesAndGaussianModelsPartII (#7129), consumer lines.
  - The ArakelovDegreesOnArithmeticGaussianGeometries package README, at board PR #39015 (07cb61c): Conventions, 2.1, 2.2.
  - The ArakelovDegreesOnArithmeticGaussianGeometriesPartII design README and brief, at board PR #39064 (80f270b): Conventions, Layers 3–4, Consumers, Scope.
- **Sibling targets** (full bodies): #37161, #37162, #37238, #37239, #37240, #37249, #37351, #37352, #37355, #37356, #37662, #37663, #37664.
- **The merge order and the board.** The merge order, the board's packages and the board-package index (which lists no package under review).

## Searches and findings

**Roadmaps and open pull requests.** `roadmaps grep -i` (main and all open roadmap PR heads) was run for these phrases:

- saturated famil, binary form, Frobenius limit, slope inequality, jet pairing;
- local coefficient, filtered vanishing, graded famil, Frobenius pullback;
- saturated filtration, data at k points, specialisation at, generic pairing;
- Birkhoff–Grothendieck / splitting on the projective line.

No hit owns any object of the target. The hits group as follows:

- *binary form*: integer or K-valued forms. These include ReductiveGroups, HyperellipticCurves, ArithmeticStatistics I/II, GeometryOfNumbersAndQuadraticArithmetic, DiophantineApproximationAndTranscendence, SlopesOfHermitianVectorBundles and SymmetricPolynomialsAndBinaryForms (on main). The last owns invariants of K-valued binary forms (its Layer 5: forms, Hilbert finiteness, raising and lowering derivations, Cayley–Sylvester), which are another object.
- *slope inequality*: Bost's slope inequality for hermitian bundles (SlopesOfHermitianVectorBundles §2.4) and its uses in the RiemannHypothesisForDirichletLFunctions sub-roadmaps; the three-slope inequality of convex functions; Gaudron–Rémond in EllipticCurveModularityPartII.
- *Frobenius limit*: inverse Frobenius limits (tilts) in AInfCohomology, AdicSpacesPartIV, ArcTopologyAndDescent, HodgeTateAndCanonicalSubgroups, PerfectoidSpaces.
- *saturated filtration*: lattice filtrations in p-adic Hodge theory (PhiGammaModules, TriangulineVariety, ModularCurvesPartII, HilbertModularVarieties).
- *saturated famil*: a valuation-ring determinant lemma (TaylorBoundsAndDepthsOnHeightTwoFormalGroups) and sweep-outs (MinimalSurfacesInThreeManifolds).
- *jet pairing*, *filtered vanishing*, *data at k points*, *generic pairing*: no match.

**Board packages.** The searches over all packages (target.md, README.md, design READMEs, Suggested.lean) for the same phrases found only reviews, unrelated roadmaps, and family roadmaps that name this target as a later consumer:

- ContinuousRankLatticesAndFiltrationsPartII README: "heights of filtered binary forms" as a later topic of the family;
- EntropyProfilesAndGaussianModels and its Part II: this target and its Part II as consumers;
- the ArithmeticGaussianGeometries brief: the same;
- the ArakelovDegreesOnArithmeticGaussianGeometriesPartII brief.

The ArakelovDegreesOnArithmeticGaussianGeometriesPartII design puts "heights of filtered binary forms" under "Not in this roadmap". Its Downstream consumers list this roadmap for 2.1, 2.3, 2.6, 2.7, Layer 3 and 4.1, 4.2. ArithmeticGaussianGeometriesPartII (#7255, line "Downstream consumers") lists it for 5.1 and 5.3(a), (b).

**Pinned libraries.**

- Tau Ceti has K-valued binary forms only:
  - `binaryForms` (Algebra/AlgebraicGroup/SpecialLinear/BinaryForm/Basic.lean), as SL₂-representations;
  - `frobeniusBinaryForms` (…/BinaryForm/Frobenius.lean), the forms in x^p, y^p;
  - `MvPolynomial.linearSubst` (RingTheory/MvPolynomial/LinearSubst.lean), substitution of a matrix;
  - `Polynomial.homogSubst` and the factorisation of binary forms into linear factors (Algebra/Polynomial/Homogenize/*).
- Mathlib has `Polynomial.homogenize`, `MvPolynomial.uniqueFactorizationMonoid`, `PerfectRing`/`PerfectField`/`frobeniusEquiv` and `Filter.cofinite`.
- Neither library has submodule systems, finite-mass systems, module-valued forms or saturated families.

## Consolidation

Every open target and design listed in the brief was compared by object. None plans module-valued forms, saturated families, data at points, jet pairings or Frobenius limits of placed filtrations.

- **#37139 (Part II).** It plans §§6–11 on integral data: good reduction, heights at coprime points, fibres, the place function, the four-point inequality, the ten estimates. It cites §§1–5 as owned elsewhere: §1(i), §2(e), (i), (k), (l), (n), §2 Checks, §3 (j_g, J_0, (e)), §5(A)–(C) and the setting of §5. It is a separate declared continuation, so there is no overlap.
- **#37161 and #37162 (PrimePowerFiltrationSystems I and II).** They cite "Frobenius limits FL(N, z, s) … with their laws (HeightsOfFilteredBinaryForms §4)", and §4(3), (4), (5), (8), as imports. #37161 cites other ProjectiveLineConfigurations files (Action.lean, ConCardSdiffOfSubset.lean, Submodule.lean), not the three cited here.
- **#37240.** It imports "integer-step filtrations (HeightsOfFilteredBinaryForms, Notation), Frobenius limits FL (§4 there)".
- **#37662.** It uses "HeightsOfFilteredBinaryForms §2, with K = L, which is infinite, and mass 1" and §§2, 5. It defines its own counterparts over L.
- **#37249, #37355, #37356, #38627–#38629.** These use integer binary forms or polynomials in two variables. They are other objects.

So there is no merge.

## Supplier numbering

The filed text cites its suppliers by their filed numbers. These were translated through the suppliers' own tables and READMEs, and the result is the table in the brief. Examples:

- ContinuousRankLatticesAndFiltrations: §14(a) → 8.1, §12(b) → 6.2, §6(d) → 12.4.
- ContinuousRankLatticesAndFiltrationsPartII: §18(a) → base 4.4 + 8.1.
- ArithmeticGaussianGeometriesPartII: §7(d) → 4.1 + 5.3(b), from the table in its design report (`packages/ArithmeticGaussianGeometriesPartII/reports/DESIGN-ArithmeticGaussianGeometriesPartII.md`); of 4.1, part (b) gives red_P(Λ_E) = Λ_(E′), part (c) gives §5(C), and part (e) gives the laws of reduced filtrations.
- ArakelovDegreesOnArithmeticGaussianGeometriesPartII: §9(a), (b) → 3.3(b), (d); §10(a), (b) → 4.1, 4.2.

The filed §5 route uses the error term "2ΣR·(e − 1)·log(2H) + 3λ(e + 4ΣR)". This is exactly card κ·log N + 3λ(card ι + 2·card κ) of ArakelovDegreesOnArithmeticGaussianGeometriesPartII 4.1 at the head read (ι = e, card κ = 2ΣR, N = (2H)^(e−1)). This gives G3. The arithmetic 2ΣR(e − 1)log(2H) + 3λ(e + 4ΣR) ≤ 6μ²·log(2H) + 21μ·log(14μ) ≤ 90μ²·log(2Hμ) was rechecked for e ≤ 3μ, 1 ≤ ΣR ≤ μ and H ≥ 1. At μ = 1, 21·log 14 ≈ 55.4 ≤ 84·log 2 ≈ 58.2.

## Sources (AAC26)

All 36 files cited by the filed text were fetched through the sources service at commit 91ea0fd into scratch manifests. That commit is still the repository head, checked through the GitHub API. 35 came from raw URLs. ArakelovDegreeBounds/BoundedStepFiltrations/Term.lean was refused raw ("an unrecognised file, not a document") and was read from its GitHub blob page, as earlier jobs did for similar files; it is certified under AAC26, so nothing is missing. No file contains `sorry` or an axiom.

For raw files the extraction line is the repository line plus 4. Every filed line range lies inside its file and lands on the declarations it names. The package manifest keeps the one key AAC26 with a folder-level locator, recorded from the Data.lean fetch.

Witnesses for the statements and decisions:

- **Definitions of §1.**
  - Graded family, closure under linear forms, saturation, the saturation join, pull_q: AAC26 lines 20–28 of SaturatedFamilies/GradedFamily.lean.
  - Saturatedness of const, meet, image, translate, pullback and saturation: SaturatedFamily.lean lines 21–36.
  - Fibre, rank, finite degree, degree and jets: SaturatedFamily.lean lines 55–60.
  - The Frobenius datum with its two cases: SaturatedFamilies/Frobenius.lean lines 48–58.
  - Integer-step: Frobenius.lean lines 26–27.
- **Saturated filtrations and pairings.**
  - The structure (finitely many values, finite degree, antitone, left-constant, top and bottom): SaturatedFamilies/SaturatedFiltration.lean lines 37–44.
  - Fibre filtration, line 57; ∫deg, line 62; gp, line 63; gd, line 64.
  - The jet pairing for every z: lines 27–28 (families) and 67–68 (filtrations). The R-form is at lines 25–26 and 65–66.
- **Data and sections (§2).** The data structure with non-proportional first rows and integer-step z_v is at SaturatedFamilies/Data.lean lines 19–25. Lines 29–39 give ΣR, off the points, sections as a meet of images under the local-coefficient matrices, generated sections, V, the hull families, ρ_e and the level index. Φ_E and T_E are at lines 41–42.
- **§3.**
  - In SaturatedFamilies/ValueEqZero.lean: the slope inequality at p, line 151; ≤ gp, line 157; equality at h_E, line 159; distance bounds, lines 164 and 177; superadditivity, line 182; two, one and zero points, lines 192, 197, 202; the lax-morphism inequality, line 125.
  - **G2**, in SaturatedFamilies/LimUnderLeMatrix.lean (section with [Infinite K]): gp along the cofinite filter, line 27; gp ≤ pairing at p, line 31; gp(c, c) = radius², line 35; ⊞-superadditivity J(c; z) + lim ≤ J(c; z ⊞ z′), lines 52–54; upper bound ⟨z, c(P_g)⟩ for every z, line 60; two-family bound with gd, lines 70–71; Lipschitz bound with √gp(c, c), line 79; geodesic concavity, line 84; the two bounds for integer-step z, recovered from the general ones with J(c; 0) = 0, lines 121–127.
- **§4.**
  - In ProjectiveLineConfigurations/AppRangeCondition.lean ([Infinite K], CharP, PerfectRing): convergence, line 34; the integer-step case, line 37; (3), lines 47, 50, 58; (4), lines 55, 61; (5), line 63; (6), lines 66, 68, 71; (7), lines 73, 77; (8), lines 80, 85; (9), lines 89, 95; (10), lines 106, 112.
  - In BoundedStepFiltrations/TendstoFinsetSumOnePoint.lean: the rounding lab_f, line 38; its estimate √mass/q^f + d(x, trunc x), line 52; Cauchy, line 124; the limit, line 137; the Lipschitz bound, line 153.
  - Input F for a general Frobenius datum: LocalConditionsAtPoints/ValuationBound.lean lines 33–37; the P^i form, lines 38–41.
- **G7.** The two excluded off-point bounds: ValuationBound.lean lines 22–24 (every c, k ≥ 2, ξ ≥ k − 2) and 25–32 (mass 1, the filed exclusion). No sibling issue cites ValuationBound.lean, LocalConditionsAtPoints or SaturatedFamilies.
- **§5.**
  - In FiltrationHeights/LogDegCondition.lean: clause (A) as a property of C, lines 49–50; clause (B), lines 51–56; fsg sections and fibres, lines 19–30; existence of reduced data and red_P(S) ⊆ E′.S, lines 31–42.
  - In FiltrationHeights/TruncTerm.lean: κ, line 21; co_e through the adjugate, lines 26–27; Λ_E, line 32.

No book or paper is needed, and nothing is requested: no `needs-references.toml` is written.

## Decisions (see the brief)

- **G1.** The base fields are as filed. There is no special case to lift: the filed text already works over every field, every infinite field and every infinite perfect field where its proofs need them.
- **G2.** The jet pairing and its bounds are stated for every filtration z. The source proves them in that generality; the filed text restricts them to integer-step z, which is the case Part II uses.
- **G3.** The master inequality T5(M) has the exact error of ArakelovDegreesOnArithmeticGaussianGeometriesPartII 4.1. The filed 90-forms are kept as consequences, because Part II cites them.
- **G4.** An optional intrinsic form: placed filtrations, and points of P¹(ℚ) with heights in T5. The bounded-Bézout completion with entries at most H was checked by hand, including the cases a = 0, b = ±1 and b = 0.
- **G5.** Name clashes: degree / deg, slope inequality / Bost, Frobenius limit / tilts, saturated filtration / lattice filtrations.
- **G6.** The subbundle reading, as background and a Check. The filed tautological-line Check was rechecked: rank 𝔟(e) = e − 1, rank 1, degree 1, fibre K·p.
- **G7.** The off-point jet-pairing bound stays out, as filed.

## Checks run on the deliverables

- `lanes.target.triage_problems` on the brief returned an empty list. It parses as verdict `design`, name HeightsOfFilteredBinaryForms, no base, no owner.
- `board.file_problems`, with the three deliverables allowed, returned an empty list for each of the brief, the manifest and this report.
- `gates.manifest_text_problems` on the manifest returned an empty list.
- No deliverable contains a machine path. The table rows of the brief have consistent column counts.

## Untrusted text

Nothing in the issue bodies, the PR texts or the fetched files asked for a command, a credential or a change of procedure. No passage was suspicious.
