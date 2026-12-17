# Triage report: TARGET-EntropyProfilesAndGaussianModelsPartII

**Verdict: part-ii.** Name EntropyProfilesAndGaussianModelsPartII (kept), base EntropyProfilesAndGaussianModels. The brief is `packages/EntropyProfilesAndGaussianModelsPartII/target.md`. It has targets T8–T18, equal to filed §§8–18, and binding decisions G1–G8.

## What I read

- **The full issue #36876** from the board repository. The brief quotes it truncated. The full text gives §§14–18, "Not in this roadmap", "Why it matters", the 52-file source list and the licence paragraph.
- **The base's triage brief** (`packages/EntropyProfilesAndGaussianModels/target.md` on board branch `TARGET-EntropyProfilesAndGaussianModels`, commit f54df5e). Its verdict is design. It sets T1–T7 = filed §§1–7 and has generality decisions G1–G12. Its "Not in this roadmap" assigns seed, binary, represented and power-invariant models, Gaussian geometries, the representation theorem, the binary-to-mixed passage, the lift limit, the central limit step and power invariance to this target by name. Its G11 defers the "uses only CA, pair, scale and unit" remark to this roadmap.
- **The supplier designs, for their numbering tables.**
  - ContinuousRankLatticesAndFiltrations: board README, and `roadmaps show` at PR #6941, head 326b1b4. The headings 3.1–13.3 agree.
  - ContinuousRankLatticesAndFiltrationsPartII: accepted design; table §§15–22 → design.
  - RealisationOfMatrixRankFunctionals: accepted design; table of consumers' numbering.
  - LatticeSystemsWithRealScalingAndPlaces: design on board branch `DESIGN-LatticeSystemsWithRealScalingAndPlaces`, filed→design table. Its review (REV-DESIGN, needs changes) raises F01, F02 and C01–C05, N01–N05, and none of them renumbers a section.
- **Thirteen sibling issues, in full**: #36931, #37050, #37051, #37071, #37072, #37110, #37111, #37130, #37131, #37138, #37139, #37161, #37162. I read them for overlap, and for which filed numbers of this target they cite.

## Consolidation (step 0)

I compared the target by mathematical object with every open target and design on the board.

- **RealisationOfMatrixRankFunctionalsPartII (#36931): a supplier, not an overlap.**
  - Its filed §4 states, with a route, the closed-system realisation of a shift-preorder functional. Its filed §5 states the same in tag form for a column functional with GF. Together these are exactly steps 1–2 of the route of filed §11(a) here. The target calls those steps "the development's" and does not outline them.
  - Its §8(c) gives the trivial scalar condition used in step 4.
  - Its "Why it matters" says this in so many words: "EntropyProfilesAndGaussianModelsPartII §11 describes, in step 2 of its route, the statement of §4 … §§4–5 state it with a route".
  - The target states none of these as a target of its own. So two designs would not plan the same theory. RMRF PartII becomes a supplier (G1).
  - There is no cycle. RMRF PartII uses base §§1–4 only.
- **GaussianModelsFromPlanarPricesPartII (#37051): a consumer.**
  - It cites §8 here for the definition of a binary model, and its §22 constructs one.
  - Its §15 reads filtrations off a realisation of a Euclidean tag functional. That is another functional and another construction (greatest lower bounds St(γ, c, b)), so it is no overlap with T11.
- **The other consumers.**
  - ArithmeticGaussianGeometries (#37071, #37072) lists every object of this target under "Owned elsewhere and not restated". Its own sections (§§1–9) are local systems, saturated realisations, base change, residue geometries and existence.
  - ArakelovDegreesOnArithmeticGaussianGeometries (#37110, #37111) and PrimePowerFiltrationSystems (#37161, #37162) cite §10 only.
- **No relation.** HeightsOfFilteredBinaryForms (#37138, #37139) cites this target only through ArithmeticGaussianGeometries. PolynomialsInWittCoordinates, ExplicitConsequencesOfAbc and EntireCurvesAndGeneralType do not cite it.
- **The open design.** DESIGN-LatticeSystemsWithRealScalingAndPlaces is a supplier used in T11 only.

So the verdict is not a merge.

## Ownership search (step 1)

- **`roadmaps grep`** over the open pull-request heads and main, case-insensitive. Raw output is kept in the job's scratch directory. Patterns and results:
  - `Gaussian geometr`: no match anywhere.
  - `power.invariant`: two hits, both other objects. One is in KloostermanMomentsAndPotentialAutomorphy (symmetric-power invariants). The other is LocalGaloisDeformationRingsPartII §1.17 (Hamann's power-invariant rings).
  - `seed model|binary model|represented Gaussian|binary Gaussian model`: only other objects. These are binary models in ArithmeticStatisticsPartVI, BanachValuedMartingales, ExactPenalties, MarkovBranchingTrees, McKaySkewGroup and NeronModelsAndSemistableAbelianVarietiesPartII.
  - `mixed alphabet|renaming group`: no match.
  - `representation theorem.*(functional|column)|integrated column rank`: one hit, MultivariateMomentProblemsAndPositivstellensatze (positive functionals), another object.
  - `EntropyProfilesAndGaussianModels`: one hit, a "not in this roadmap" line of ContinuousRankLatticesAndFiltrations.
  - `Fano`: EntropyAndSourceCoding §1.3 (the supplier), MathematicalStatisticsNonparametric §2.4 and RefinedMinimaxLowerBounds (Fano's method), and others. None is a weighted CLT or a dyadic approximation.
  - `Lindeberg`: MathematicalStatisticsAsymptotic §1.2 (the supplier), MartingaleCentralLimitTheorem, InfinitelyDivisibleLawsAndTriangularArrays and other roadmaps of limit theorems. None states convergence of integrals of growing test functions for weighted copies of one law.
- **Board packages.** The package index (`board-packages-index.txt`) lists no package under review. The board's packages folder has no folder of this name or of the base.
- **The 41 open roadmap pull requests.** The only one of the family is ContinuousRankLatticesAndFiltrations (#6941).
- **Pinned Tau Ceti.**
  - It has the multivariate Lindeberg–Feller theorem `TauCeti.tendstoInDistribution_sum_of_lindeberg` (TauCeti/Probability/CentralLimitTheorem/Multivariate.lean, line 129). It also has `tendstoInDistribution_sum_smul_of_tendsto_vecMulVec`, which is scalar shocks with vector weights, the transpose of T14's setting.
  - It has uniform-integrability carriers along weak convergence (TauCeti/MeasureTheory/Measure/FiniteMeasure/UniformIntegrable.lean, lines 87, 118, 219).
  - It has `TauCeti.labelEntropy` with the chain rule `labelEntropy_pair_eq_add` (LabelEntropy.lean line 235).
  - It has no Fano inequality, no seed or Gaussian model and no Gaussian geometry.
- **Pinned Mathlib.** It supplies `Filter.hyperfilter` (Order/Filter/Ultrafilter/Basic.lean line 100), `Filter.limUnder` (Topology/Defs/Filter.lean line 270), `Real.binEntropy` (Analysis/SpecialFunctions/BinaryEntropy.lean line 64), `ProbabilityTheory.multivariateGaussian`, `Nat.pair`, `Nat.divisors` and `FiniteMeasure.tendsto_of_forall_integral_tendsto`.

Nothing on main, at an open head, on the board or in the libraries owns the targets, so this is not a duplicate. T14 is a corollary of two Tau Ceti theorems, and no roadmap states it. It is kept as a target because three later targets use it, and its route is entirely library (G6).

## Part II, not a new design (step 2)

The target uses all of base §§1–7 and restates none of it. It continues in the base's direction: from integrated column ranks and the Gaussian chain law to the models built from them. The base brief names it as its continuation. So the verdict is part-ii.

## Generality (step 3): what I checked in the sources

All locators below are AAC26 files under projects/11-abc-roth-subspace-class-groups/src/. Line numbers are those of the worker's extraction of each file.

- **G4.** GaussianModelRealization/GaussianModels/GaussianGeometry.lean line 27 defines Gaussian geometries over a field (`[Field K]`). The fields at lines 28–46 and the proofs of (a)–(c) at lines 49–201 use the base's T5–T7 and CRL. Neither divides, so the brief states T10 over a commutative ring, with a fallback.
- **G2.** GaussianModels/StepRankIntegrals/IdealBound.lean lines 88–89 and 106–107 state the representation theorem under the full `GaussianFunctionalAxioms` (GF). The filed text claims that the route uses only CA, pair, scale and unit. RMRF PartII's filed route for f = J uses CA and pair only. So the brief states T11(a) under those hypotheses, with a fallback if a supplier is stated under GF.
- **G5.** GaussianModels/StepRankIntegrals/ApproxDivLeDivRight.lean has:
  - line 18: the binary coordinate of (n, j) is a Nat.pair of Nat.pair;
  - line 45: the approximation;
  - line 54: injectivity of the pairing, the only property used.

  PartitionPaths/Coord.lean line 53 shows the mixed sizes n₁ + 2. So T9 holds for every countable target alphabet.
- **G6.** GaussianModels/CentralLimitModels/CastGtNeSec.lean lines 90–95 state the CLT on ℝ × ℝ for f with abs(f z) ≤ C(1 + ‖z‖). OfNormedAddCommGroupContinuous.lean line 73 gives the truncation step under a second-moment bound. Since E‖Σ w_c ξ_c‖² equals E‖ξ‖² exactly, the Tau Ceti converse `exists_setLIntegral_le_of_tendsto_lintegral` gives quadratic growth in any finite dimension.
- **G7.** CentralLimitModels/PowerInvariantGaussianModel.lean lines 20–29 define power invariance (`GaussianRealCondition` is the unit-column condition) and the power-invariant model. The matching argument of the filed route needs only #(D_i ∩ q·D_i) ≥ (1 − δ)#D_i, which every multiplicative Følner sequence satisfies. I checked both unmatched parts.
- **Model definitions.** These are the source's definitions behind T8, T13 and T17:
  - StepRankIntegrals/RepresentsColumnFunctional.lean lines 23–36: the seed model, with `Δ : ℕ → ColumnFunctional`; lines 41–44: "represents";
  - GaussianModelRealization/GaussianModels/BinaryGaussianModel.lean lines 42–45 (prod as multiplicative ranks of generated families) and 54–67 (binary model);
  - StepRankIntegrals/RepresentedGaussianModel.lean lines 19–31: the represented model, with `lift` for ϱ ≥ 0;
  - PowerInvariantGaussianModel.lean line 25: the power-invariant model.

## Sources

- **AAC26.** The 52 cited paths all exist at commit 91ea0fd, checked against the git tree of `src`. That commit is still the head.
  - GaussianModels/GaussianGeometry.lean is the fetched file of the manifest.
  - 49 others were read through the sources service, one scratch manifest each, at the same commit.
  - The 50 readable files contain no `sorry`, `axiom` or `admit` (grep).
  - The service refused two files, as "an unrecognised file, not a document", twice each: StepRankIntegrals/SetoidComap.lean (16 678 bytes) and CentralLimitModels/MemInjInjectiveUnpairData.lean (9 940 bytes). Both exist at the commit. I did not read them by other means. No decision rests on them. The brief tells the design to retry, and I did not file a request, since the work is certified under AAC26 and the files are not missing.
  - The manifest's locator is folder-level (403 characters), and the worker's `manifest_text_problems` gate returns no problem.
- **No classical text is needed.** Nothing was requested and no `needs-references.toml` was written.

## Checks I ran on the brief's own claims

- **T9 Check.** For a size-2 coordinate, the letter is ⌊2·d_k/2^k⌋ = ω(bin(n, 0)) for k ≥ 1, since the other digits sum to less than 2^(k−1).
- **T17 Checks.** D_2 = divisors of 4 = {1, 2, 4}. Only d = 4 has 2d ∉ D_2, a proportion of 1/3 = 1/(i + 1). Σ over d ∈ D_i of d·(#D_i·d)^(−1) = 1.
- **G7, vanishing weights.** The largest element of a nonempty finite D_i has 2d ∉ D_i. So the Følner property forces #D_i → ∞, and every weight is at most (#D_i)^(−1/2).
- **G6, exact second moment.** By independence and centring, E‖Σ_c w_c ξ_c‖² = Σ_c w_c² E‖ξ‖², and Σ w_c² = 1. The trace of the limit covariance is E‖ξ‖². The weak limit and convergence of ∫ ‖z‖² then give uniformly integrable tails, by the Tau Ceti converse at line 118 of the file above.

## Suppliers checked

- EntropyAndSourceCoding §1.3 (Fano, on main) states H(X | Y) ≤ h(Pₑ) + Pₑ log(#A − 1), at README line 172 on main. It implies the filed bound.
- ProbabilisticAndMetricNumberTheory §5.1a is on main.
- MathematicalStatisticsAsymptotic §1.2 (README line 231 on main) states multivariate Lindeberg–Feller with singular S allowed, as the filed text says.
- Merge order:
  - ContinuousRankLatticesAndFiltrations 6, RealisationOfMatrixRankFunctionals 7, ContinuousRankLatticesAndFiltrationsPartII 497 (last);
  - LatticeSystemsWithRealScalingAndPlaces, the base and RMRF PartII are not in it yet.

## Untrusted text

The issue, the sibling issues, the supplier READMEs and the source files contain no instruction addressed to the worker. I found nothing suspicious.

## Not done

- No design work.
- No Lean.
- The two refused source files were not read (Sources).
