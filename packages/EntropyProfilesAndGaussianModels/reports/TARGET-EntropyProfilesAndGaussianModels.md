# TARGET-EntropyProfilesAndGaussianModels: triage report

**Verdict: design**, name EntropyProfilesAndGaussianModels (kept as filed), no base, no owner. The brief is `packages/EntropyProfilesAndGaussianModels/target.md`.

## What was read

- **The full target.** The brief quotes the issue form truncated. The full statement, the "Why" and the "Known sources" are the board issue #36875 in TauCetiProject/TauCetiRoadmapJobs, read in full: §§1–7, Notation, "Not in this roadmap" and the licence paragraph.
- **Every open family target that cites this one, in full.** These are EntropyProfilesAndGaussianModelsPartII #36876, RealisationOfMatrixRankFunctionalsPartII #36931, GaussianModelsFromPlanarPrices #37050/#37051, ArithmeticGaussianGeometries #37071/#37072, ArakelovDegreesOnArithmeticGaussianGeometries #37110/#37111, PrimePowerFiltrationSystems #37161/#37162 and HeightsOfFilteredBinaryForms #37138/#37139. I also read the unrelated open targets the brief lists: EntireCurvesAndGeneralType #37101–#37104, PolynomialsInWittCoordinates #37130/#37131 and ExplicitConsequencesOfAbc #36892/#36893.
- **The supplier texts.**
  - ContinuousRankLatticesAndFiltrations: its roadmap pull request #6941 (head 326b1b4), with the design README's table from filed to design numbers.
  - ContinuousRankLatticesAndFiltrationsPartII: the design README with its table, and the package README and Suggested.lean on the board branch PKG-ContinuousRankLatticesAndFiltrationsPartII.
  - RealisationOfMatrixRankFunctionals: the package README and Suggested.lean on the board branch PKG-RealisationOfMatrixRankFunctionals.
  - ProbabilisticAndMetricNumberTheory §5.1a on main.

## Consolidation (step 0): no merge

Every open target and design on the board was compared by object.

- **EntropyProfilesAndGaussianModelsPartII (#36876)** is the continuation. Its scope says it "uses … without restating" the sample spaces, paths, profiles, column systems, axiom packages, closed classes, integrated column ranks and the chain law. Its "Owned elsewhere" list begins with "EntropyProfilesAndGaussianModels §§1–7". Its own §§8–18 are models, geometries, the representation theorem, the lift limit and the central limit step, none of which is in §§1–7. The split is clean: it is a consumer, not an overlap.
- **The other ten family targets** cite this roadmap by filed numbers (target.md lists them). Each puts this roadmap's objects in its "Owned elsewhere" list. Examples:
  - #37051 takes the binary alphabet, partitions, renamings, paths, filtrations, pairings and the Gram formula from §§1–3 here; column systems with the axioms CA and PD from §4; integrated column ranks from §6; and the chain law from §7;
  - #36931 takes column systems, Q-admissibility, the closure conditions, the packages CA, PD and GF and the two-column test from §§1–4 here.

  None restates a definition or a theorem of §§1–7. They are consumers.
- **DESIGN-LatticeSystemsWithRealScalingAndPlaces** (#36983) owns lattice systems, shift lattices and closed systems over ℤ. These are other objects, and T1–T7 do not need them.
- **The remaining targets** (EntireCurves, PolynomialsInWittCoordinates, ExplicitConsequencesOfAbc) share no object with this one.

## Ownership search (step 1): nothing owns the target

**Roadmaps.** `roadmaps grep -i` with `--limit 100000` covered main and the then 380 open roadmap pull requests. The hits:

| Pattern | Hits |
| --- | --- |
| renaming group | none |
| partition path | SelfSimilarFragmentations only; its partitions of ℕ in fragmentation theory are another object |
| entropy profile | none |
| entropy quantile | none |
| column functional | none |
| integrated column rank | none |
| prime-defect | none |
| row allocation | none |
| Gaussian chain law | none |
| weighted copy sum | none |
| block cop | none |
| gaussian geometr | none |
| column system | TensorProductCombinatorics, HabiroNahmSeries; other meanings |
| closed class | 55 output lines, all other meanings (ShortGRH, TemperleyLieb, CrystallineCohomology and others) |
| box inequality | SheafConvolutionOnAbelianVarieties; another object |
| agree off | 73 output lines (functions or vectors agreeing off a set); none defines partitions of a product space |
| Gaussian model | 92 output lines: Gaussian models in other senses (BanachSpaceTheory's finite Gaussian model, KalmanFiltering, SpatialLinearPredictionAndLikelihood and others) |
| quantile function, quantile transform, comonotone | CopulasAndDependenceBounds, StochasticOrders, MathematicalStatistics*, OptimalTransport. These own quantile functions of real laws on the Tau Ceti carrier, which T3 uses as a carrier only |

Further checks:
- Searches for conditional entropy found no owner of the criterion that H(X | Y) = 0 iff X is a.s. a function of Y. This motivates G6.
- **ProbabilisticAndMetricNumberTheory §5.1a** (main, README section "5.1a Finite-label entropy") owns finite-label entropy, the chain rule, the alphabet bound and additivity for independent labels, exactly as the filed text cites it.
- **ArithmeticDynamics §§2.6–2.7** owns entropy of finite measurable partitions in dynamics. It is a neighbour, not an owner of H_I.
- **GaussianTailsAndOrthantProbabilities** (main) owns bivariate normal quadrant probabilities and Sheppard's formula. It is used only for a Check.

**Libraries (pinned Mathlib and Tau Ceti).** Searched for definitions of entropy, partition entropy, quantiles and Gaussian laws.
- **Tau Ceti.**
  - `TauCeti.labelEntropy`/`condLabelEntropy`, with the chain rule, monotonicity, the independence criterion and injective relabelling (InformationTheory/LabelEntropy.lean, `namespace TauCeti`).
  - `TauCeti.countablePartitionEntropy` (InformationTheory/PartitionEntropy.lean, with `countablePartitionEntropy_comp_le`, `countablePartitionEntropy_uniformOn_univ_id`).
  - `MeasureTheory.Measure.quantile`/`upperQuantile`, with `map_quantile_volume_Ioo` (Probability/Quantile.lean, line 969).
  - `TauCeti.WassersteinSpace.isometry_quantileLp` (MeasureTheory/OptimalTransport/Wasserstein/Quantile/Isometry.lean).
  - The Dynamics/Ergodic/MeasureEntropy folder has dynamical entropy only.
  - None of these has partitions of a product space with supports, renamings, partition filtrations, entropy profiles, column functionals or integrated column ranks.
- **Mathlib.**
  - `Setoid.completeLattice` (Order/Setoid/Basic.lean, line 186), `Setoid.ker`, `Nat.pairEquiv` (Data/Nat/Pairing.lean, line 74).
  - `ProbabilityTheory.gaussianReal` (Probability/Distributions/Gaussian/Real.lean), `ProbabilityTheory.multivariateGaussian` and `stdGaussian` (…/Gaussian/Multivariate.lean).
  - `MeasureTheory.tendsto_measure_of_null_frontier` (MeasureTheory/Measure/Portmanteau.lean, line 240; probability measures only).
  - These are carriers only.

**Board packages.** The board checkout has 1707 package folders, among them CRL, CRL2, RealisationOfMatrixRankFunctionals and LatticeSystemsWithRealScalingAndPlaces. Of the folders whose names mention entropy or Gaussian, none but this job's covers these objects. The index of packages under review that the job supplied lists none. The board branches PKG-ContinuousRankLatticesAndFiltrationsPartII and PKG-RealisationOfMatrixRankFunctionals hold the latest package READMEs, which I read.
- The CRL roadmap's out-of-scope list ends with partition paths and Gaussian models, and assigns them to the planned EntropyProfilesAndGaussianModels with its Part II.
- RealisationOfMatrixRankFunctionals' section "Downstream consumers" says a planned EntropyProfilesAndGaussianModels could cite its 1.3 for the column span.
- Both confirm that the objects are left to this roadmap.

## New roadmap or Part II (step 2): design

The target is a new subject built on three roadmaps, not a continuation of one of them in its own direction:
- CRL develops continuous rank lattices and submodule systems;
- CRL2 develops their CAT(0) geometry;
- RealisationOfMatrixRankFunctionals realises matrix functionals.

None of them has a sample space, partitions or column functionals with prime defects. So the verdict is `design`, with no base.

## Generality (step 3)

The binding decisions G1–G12 are in target.md. Here is the evidence for the ones that change the filed text.

- **G1 (lifts for every real ϱ).**
  - The math: the restriction of L^I_ϱ x at t is x^I_(t−ϱ) for every real ϱ. At t ≤ 0 this is the key identity (P ⊓ π^I) ⊔ π_I = P with P = x^I_(t−ϱ). So conditions (i)–(vii) and the profile shift q_(L_ϱ x) = q_x + ϱ hold for every ϱ.
  - I checked the sum law at t ≤ 0 < t − ϱ. There it needs (P ⊓ π^I) ⊔ (P′ ⊓ π^(I′)) = P ⊓ P′ ⊓ π^(I∪I′) for P, P′ supported on disjoint I, I′. This holds: change the I-coordinates of ω to those of ω′, then the remaining ones.
  - The source states the lemma "lifts preserve filtrations" under 0 ≤ ϱ, but its proof term never uses the hypothesis: AAC26 PP/BlockCopies.lean lines 78–80. The other ϱ ≥ 0 hypotheses are at PP/BlockCopies.lean line 131 and PP/PartitionPathNorm.lean lines 32, 35, 41, 73. The group law is already stated for all reals, at PP/BlockCopies.lean line 124.
  - The design keeps ϱ ≥ 0 only in a clause where it finds a counterexample.
- **G2 (Gram formula).**
  - The source states it on the binary alphabet for nonnegative filtrations: AAC26 PP/AntitoneCastSucc.lean line 222. Its hypothesis forces x^I_t = π_I for t ≤ 0 (line 130).
  - The route needs only that x^I_t = π_I for small t, which every filtration satisfies because x_t = ⊥ there.
  - A filtration x on I with r ≥ 1 is nonnegative iff ξ_0 ≥ 0. Indeed ξ_0 ≥ 0 means x^I_t = π_I for t ≤ 0, and then (vii) gives x_t = π_I ⊓ π^I = ⊥.
- **G3 (closed classes over any commutative ring).** The source's closed classes and independence are over `{R : Type} [CommRing R]`: AAC26 GM/Closed.lean lines 25, 27 and 114, and GM/HSInf.lean line 18. The filed "over a field K" is narrower than the source.
- **G4 (integrated column rank over any commutative ring).**
  - The source works over a field: AAC26 GM/BinaryGaussianModel.lean line 24, with the column span at line 26 and icr at line 31.
  - The routes of the filed T6(a)–(d), (f) use modularity, rank–nullity and Lipschitz bounds only, which hold over any commutative ring (CRL 10.2).
  - Only "unit" uses q·U = U, which needs nonzero integers to act invertibly.
- **G5 (copies on any alphabet).** Any finitely supported size-preserving permutation of N gives an element of 𝒢 on any alphabet: AAC26 PP/RenamingGroup.lean line 99. The mixed-alphabet copy map is at line 119.
- **G12 (restricted associativity).** The step (ϱ + η)·z ⊞ y = η·z ⊞ (ϱ·z ⊞ y) is proved inside the decreasing clause at AAC26 SRI/AtTopGe.lean line 38, through L²-filtration lemmas of the source. CRL 7.2 and CRL2 4.2(d) do not contain it: CRL2 has only (a·z) ⊞ (b·z) = (a + b)·z. The associativity with independent classes, T5(c), is at AAC26 SRI/StepsClosed.lean lines 55–56.
- **G11 (filed §4(c) is a remark).** It describes the source's dependency structure, so it is not a theorem. Its mathematical content is T6(c) and PartII §12.
- **Citation fixes.**
  - The filed §6 defines the column span cs_v(U) afresh. RealisationOfMatrixRankFunctionals 1.3 owns it (`colSpan`), and the brief imports it.
  - Most of the filed §5(a) is CRL 9.4, 12.5 and 13.3. The brief cites them, keeping only the definitions of closed classes and their independence. These are a genuine extension: a closed class need not be generated by its one-coordinate members.
  - The filed supplier citations (CRL §§1–14, CRL2 §§16–17) are translated to design numbers in target.md. I used the tables in packages/ContinuousRankLatticesAndFiltrations/design/README.md ("Numbering used by ContinuousRankLatticesAndFiltrationsPartII") and packages/ContinuousRankLatticesAndFiltrationsPartII/design/README.md ("The numbering §§15–22"). I checked each row against the section text of the roadmap pull request #6941 and of the CRL2 package README. In particular:
    - CRL 6.4(a)'s approximants take only the values ⊤, ⊥ and values of x, which T5(c)'s density step needs;
    - CRL 8.1(d) is the monotonicity of m;
    - CRL 12.4(a)/(b) are lax morphisms and graded systems.

**Checked and confirmed as filed.**
- T1(a): the finitely generated subgroups of 𝒢 are finite (AAC26 PP/RenamingGroup.lean line 55), and the conjugacy statement holds (line 89).
- The column, prime-defect and Gaussian functional axioms are as filed: AAC26 PP/PartitionPathsAndColumnAxioms.lean lines 156–175 (CA), 177–185 (PD) and 190–200 (GF).
- The chain law is as filed (AAC26 GM/BinaryGaussianModel.lean line 47).
- The coordinate alphabet requires sizes ≥ 2 (AAC26 PP/PartitionPathsAndColumnAxioms.lean lines 17–19).
- The filtration conditions are those of lines 67–74 of that file.
- T7(c), the identification lemma, I checked myself. Portmanteau gives convergence on quadrants whose boundary lines carry no γ-mass. All but countably many lines carry none. Continuity from above extends equality to all closed quadrants, and π-system uniqueness finishes. The same argument works on ℝⁿ (G7).

## Name (step 4)

EntropyProfilesAndGaussianModels is kept. It is used by no roadmap on main, no open pull request (`roadmaps show` finds none) and no other board package; the board folder holds only this job's files. The consumers already cite the name.

## Suppliers and consumers (step 5)

- **Suppliers:**
  - ContinuousRankLatticesAndFiltrations (merge order 6; open pull request #6941). `roadmaps overlaps` reports no other pull request changing it and no dropped ids.
  - RealisationOfMatrixRankFunctionals (merge order 7).
  - ContinuousRankLatticesAndFiltrationsPartII (merge order 497, the last entry).
  - ProbabilisticAndMetricNumberTheory §5.1a (main).
  - GaussianTailsAndOrthantProbabilities (main), for one Check.

  This roadmap therefore goes after position 497.
- **Consumers:** the eleven open targets listed in target.md. All of them cite filed numbers, so the design README must keep the filed→design table.

## Sources (step 6)

- **AAC26** (key reused from the family, see packages/RealisationOfMatrixRankFunctionals/sources.toml).
  - The repository head is still 91ea0fd (GitHub API, 2026-12-17).
  - All 20 files the filed text cites exist in the `src` tree at that commit, which has 3436 blobs, untruncated.
  - All 20 were read through the sources service, with licence class author-page (Apache-2.0 at that commit). PP/PartitionPathsAndColumnAxioms.lean went into the package manifest; the other 19 went into scratch manifests and were not added to the package manifest. None contains sorry or an axiom.
  - The manifest locator is folder-level, below the 1000-character limit. `sources check` reports 0 problems, and the worker's `manifest_text_problems` returns none.
- **No classical source** is needed, and none was cited.
- **No text was requested.** `scratch/needs-references.toml` was not created: the service found every text.

## Untrusted text

Nothing in the issues, pull requests or fetched files asked for an action outside the job.

## Left for the design

- the filed→design table;
- the layer order: T5–T6 can precede T1–T3;
- whether T6(f) gets a complete route;
- where G12 lives;
- the Lean statability notes in target.md, Risks.
