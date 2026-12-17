# PORT-EntropyProfilesAndGaussianModels

- **Branch:** `roadmap/entropy-profiles-and-gaussian-models`. It starts from 9177820, the supplier-addition commit `EntropyProfilesAndGaussianModels: supplier additions (new sections at the end of a layer)`, which sits on main at 81c55ec.
- **Head commit:** 578e74408747ffdecbb5817f5918375a12923a07, `EntropyProfilesAndGaussianModels: roadmap (README, Suggested.lean, metadata)`.
  - It adds three files under `TauCetiRoadmap/EntropyProfilesAndGaussianModels/`: `README.md` (1367 lines), `Suggested.lean` (545 lines) and `metadata.toml` (`topic = "math.PR"`).
  - It changes nothing outside that folder. Below it, the branch carries the supplier-addition commit 9177820, which adds EntropyAndSourceCoding §1.4 to `TauCetiRoadmap/EntropyAndSourceCoding/README.md` (+31 lines) and to its `Suggested.lean` (+13 lines).
- **Build:** `lake build TauCetiRoadmap.EntropyProfilesAndGaussianModels.Suggested` ends with `Build completed successfully (6682 jobs).` It gives 9 warnings, all of them ``declaration uses `sorry` `` (one per theorem, at lines 315, 331, 340, 418, 435, 455, 488, 503 and 526), and no error. I ran it once before the edits and once after them; the Lean file is byte-identical to the package's.
- **Gate:** `gate EntropyProfilesAndGaussianModels: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK`
- **Dependency check:** `depcheck: 39 roadmaps, 130 edges, 0 problem(s)`. It prints no UPWARD, CYCLE or `moved:` line. The full output is below.
- **Citation leads** (the worker's resolver, against main 81c55ec and 339 open heads). It reports one cross-roadmap citation as found nowhere: EntropyAndSourceCoding §1.4. That is the section that commit 9177820 on this branch adds. It also reports sixteen Lean names as found nowhere: `Alphabet.IsGaussianOnChains`, `Alphabet.agreeOff`, `Alphabet.pathSum` and the like. Every one of the sixteen is declared in this roadmap's `Suggested.lean`, which I checked name by name. Both reports are false positives.

## Draft pull request body

This roadmap develops the probability theory of filtrations indexed by partitions of a product of finite alphabets, and the functionals on labelled integer matrices from which Gaussian models are built.

**The partition side.** A coordinate alphabet has a size s(n) ≥ 2 at each coordinate n, and its sample space Ω is the product of the sets {0, …, s(n) − 1}. A filtration on a finite set I of coordinates is an increasing, left-constant path of partitions of Ω, controlled by the coordinates in I, from equality to the trivial partition. Each level has an entropy under the uniform law on the coordinates in I. Inverting these entropies gives a decreasing step function, the entropy profile q_x. The L² pairing of profiles, ⟨x, x′⟩_I = ∫ q_x q_(x′) dh, gives a distance and a norm. Along any chain of partitions that contains the levels of both filtrations, the pairing is a Gram sum Σ_i ξ_i ξ′_i (H_I(Y_i) − H_I(Y_(i+1))).

**The matrix side.** An integer matrix whose columns carry L² filtrations of a mass-one system over a commutative ring, and shifts, has an integrated column rank. The roadmap builds:

- coordinate alphabets, coordinate partitions, the locally finite renaming group, and the entropy H_I of partitions with its strictness and invariance;
- partition filtrations with their operations: dilations, sums on disjoint coordinates, lifts by every real shift, block copies and weighted copy sums;
- entropy profiles, the profile pairing, distance and norm, the independence of the support, and the Gram formula;
- associativity of convolution in a continuous rank lattice, under a distributive law and for filtrations whose values are pairwise comparable;
- independent closed classes of distinguished subspaces, and box sums of filtrations with independent steps;
- column systems with row allocations and shift subgradients, and the axiom packages CA, PD and GF with the diagonal and relabelling bounds;
- the integrated column rank: its calculus, the box inequality icr(v, (z ∗ y_i)_i, β) ≤ icr(v, y, β) + card(ρ)·m(z) with its equality case for independent steps, and convergence of ranks;
- the Gaussian chain law: a map F from paths to L² filtrations whose joint step ranks are bivariate Gaussian quadrant probabilities, with the covariances of the profile pairings, is an isometry for the profile distance. It sends zero to const_0, and its integrated column rank satisfies the pair axiom. The roadmap also identifies limits by their orthants.

**Why.** ContinuousRankLatticesAndFiltrations and its Part II supply L² filtrations, convolution, finite-mass systems and the cone structure. RealisationOfMatrixRankFunctionals supplies column spans. Nothing yet connects them to finite probability: partitions of a product space, their entropies, and the Gaussian quadrant laws that a model of the column functionals has to reproduce. This roadmap is that connection. EntropyProfilesAndGaussianModelsPartII is planned to build the Gaussian models on it.

**Supplier addition.** The branch also adds EntropyAndSourceCoding §1.4, the equality case of entropy under relabelling: H(g ∘ X) ≤ H(X), with equality iff g is injective on the values that X takes with positive probability. 3.2 here uses it for strictness of H_I.

## Dependencies still in pull requests

These suppliers stand earlier in the merge order than this roadmap (line 500), and I checked every section cited at the head checked out for this job:

- ContinuousRankLatticesAndFiltrations (merge order 6, head 6bd1b315);
- RealisationOfMatrixRankFunctionals (merge order 8, head e4af4983);
- ContinuousRankLatticesAndFiltrationsPartII (merge order 499, head 6d5d3bca).

The other roadmap suppliers are on main: ProbabilisticAndMetricNumberTheory (§5.1a), EntropyAndSourceCoding (1.1) and GaussianTailsAndOrthantProbabilities (2.4). EntropyAndSourceCoding §1.4 is not on main. Commit 9177820 on this branch adds it, so the pull request carries both commits.

The Downstream consumers and Scope sections name seven planned roadmaps that exist nowhere yet, and the depcheck reports no edge problem for them. They are:

- EntropyProfilesAndGaussianModelsPartII;
- RealisationOfMatrixRankFunctionalsPartII;
- GaussianModelsFromPlanarPrices and its Part II;
- ArithmeticGaussianGeometries;
- ArakelovDegreesOnArithmeticGaussianGeometries;
- PrimePowerFiltrationSystems;
- HeightsOfFilteredBinaryFormsPartII.

Several roadmaps are named only as neighbours in Scope and ownership, and none of them is a supplier: ArithmeticDynamics, AxiomaticCharacterizationsOfEntropy, CopulasAndDependenceBounds, StochasticOrders, SelfSimilarFragmentations, Exchangeability, KalmanFiltering and SpatialLinearPredictionAndLikelihood.

## Shape of the README

The package README already had the required order: overview, Conventions, Layers 1–10 each ending with Examples and Dependencies, Downstream consumers, Scope and ownership, Exact supplier contracts, References. No section was moved, and no section tag was added, changed or moved. In the overview I made these changes:

- I defined H_I, H(I) and the profile pairing in one sentence each, from 3.1 and 5.3, so that the headline bullets can be read cold.
- I restated the Gram bullet with its real hypothesis. The chain must contain every restricted level x_t ⊔ π_I and x′_t ⊔ π_I. ξ_i is the last time with x_t ⊔ π_I ≤ Y_i, and ξ_i may be negative. The old bullet said "whose restricted levels all lie on one strict chain" and left ξ_i undefined.
- I added "where m is the first moment" to the box inequality.
- I moved the layer guide under `## How to read the build`, directly after the overview, as the house style allows for a long guide.

Without the guide, the overview is 535 words, formula tokens included. Most of the length beyond the guideline of about 500 comes from the formulas of the four headline bullets.

## The accepted review's remarks

The accepted review (REV-PKG, head 594f85f) raised four corrections and three format notes, none of them blocking.

- **C01** (the carrier of the supplier addition). Already applied in commit 9177820. The theorem `TauCetiRoadmap.EntropyAndSourceCoding.labelEntropy_comp_le_and_eq_iff` is stated on that roadmap's own `labelEntropy`, its file keeps `import Mathlib` only, and the docstring says "The entropy is `labelEntropy`, the finite-label entropy of 1.1." See Unresolved for the open revision of EntropyAndSourceCoding.
- **C02** (narrower settings in the source). Already applied in the package:
  - 4.4, 4.5 and 5.3 say "the source proves … for ϱ ≥ 0, and its form for every real ϱ is this roadmap's";
  - the Layer 9 and Layer 10 preambles say that the source's files work over a field;
  - 4.6, 4.7 and 5.5 say that the source works on the mixed alphabet.
- **C03** (three locators). Applied here:
  - 1.2 now reads "(AAC26, PP/PartitionPathsAndColumnAxioms.lean, for the definitions of partitions, coordinate partitions and supports; the lattice relations and the correspondence are this roadmap's statements.)"
  - 1.3 now reads "(AAC26, PP/PartitionPathsAndColumnAxioms.lean, for the coordinate partitions; the identities (a)–(c) are this roadmap's statements.)" PP/BlockCopies.lean is dropped, since it does not state them.
  - 9.3 now reads "(AAC26, SRI/IntegralCongrAeOfForallEq.lean, SRI/GaussianRealSub.lean, for the two integral formulas; the bound by d(y, y′) at ϑ = 0 is this roadmap's.)" SRI/CardIdentity.lean stays where it belongs, at the equality case of 9.5.
- **C04** (reused names). Already applied in the package's Sources convention. No declaration name of the source is reused. Two inherited field names, `strict` and `val_bot`, coincide with the source's. The axiom labels of 8.3–8.4 are the source's field names. Some short definition bodies coincide with the source's where the mathematics leaves only one way to write them.
- **N01** (section comments of `Suggested.lean`). Already applied in the package: the comments run Layer 1 to Layer 10 in README order.
- **N02** (route of 3.3(c)). Applied here. The route now reads: "For the second clause, Y is supported on I ∪ J (1.2) and g is a renaming on I ∪ J (2.2(a)), so g·Y is supported on I ∪ J (2.2(d)). The first clause on I ∪ J and then (a) give H_(I ∪ J)(g·Y) = H_(I ∪ J)(Y) = H_I(Y)." 1.2 was added to the *Needs* line of 3.3 and to the Layer 3 Dependencies.
- **N03** (the supplier unit's description of 1.1). Already applied in commit 9177820. The unit now reads "Relabelling (1.1) is the case where `g` is injective on the values of `X`", which is what the API bullet of 1.1 states.

## Further fixes after reading the README as a reviewer would

- **Overloaded letters.** A new Conventions bullet says that:
  - F(Y) is the one-step path of 4.2, while F(x) is the value of a map from paths to L² filtrations;
  - Q(x) is a predicate on paths, while Q(a, b) and Q(a) are closed quadrants and orthants;
  - N_I(Y) is the negative step, while N_c(x, y) is the inner join of Layer 6.
- **9.7.** The second system was called N, which clashes with the coordinate set N of Layer 8 and with N_c. It is renamed M′. The two references "(4.2 there)" and "(1.2, 10.2 there)", whose referent lay a sentence away, now name ContinuousRankLatticesAndFiltrations.
- **8.4 remark.** It stated a property of a representation theorem that EntropyProfilesAndGaussianModelsPartII is to prove. That is a claim about a roadmap that does not exist yet, placed inside a specification section. The clause moved to the Part II entry under Downstream consumers: "Of the axioms of 8.4, its representation theorem is to use only CA(Q, J), pair, scale and unit." The remark keeps the two statements that hold here.
- **Timeless wording.**
  - "the last section of that roadmap's Layer 1", which says where an addition was put, became "in that roadmap's Layer 1", in all three places.
  - In Scope, "The following are planned for later roadmaps of the family" became "The following belong to other roadmaps of the family and are not in this roadmap:".
- **Checks.** I found no machine path, no LaTeX and no pull-request number in the README, and the gate's `latex`, `tex`, `prnum` and `private-paths` checks are 0.

## Lean: what moved, imports, binders

- **Nothing moved from the Lean to the README.** The package file was already in the required form. It has 9 headline theorems, which are 5.6, 6.2(a), 6.2(b), the three statements of 9.5 and the three groups of 10.3. It has 42 definitions and structures with real bodies that those theorems need. It has no `example`, no sorry'd data, no `set_option`, no `lemma`, no section `variable` and one module docstring. The ported file is byte-identical to the package's.
- **Restated supplier definitions.** I diffed them against each supplier's `Suggested.lean` at the head checked out for this job, and the bodies are identical:
  - from ContinuousRankLatticesAndFiltrations: `IsRealValuedLattice`, `IsContinuousRankLattice`, `relRank`, `IsSquareIntegrableFiltration`, `IsJointRankMeasure`, `filtrationDist`, `supConv`, `degreeIntegral`, `matrixAct`, `IsSubmoduleSystem`, `IsMeasuredSystem` and `IsFiniteMassSystem`;
  - from ContinuousRankLatticesAndFiltrationsPartII: `constFiltration` and `filtrationDilation`;
  - from RealisationOfMatrixRankFunctionals: `colSpan`.

  They live in this roadmap's namespace, so no fully qualified name of a supplier is reused.
- **Imports.** The file imports individual modules, unchanged from the package: Mathlib `LinearAlgebra.Matrix.Notation`, `Order.CompletePartialOrder`, `Probability.Distributions.Gaussian.Real` and `Probability.UniformOn`, and Tau Ceti `InformationTheory.LabelEntropy`. The gate's `imports` check is 0.
- **`#check @name` for every declaration.** I appended `#check @name` for all 51 declarations to the end of `Suggested.lean`, built once (exit 0, 51 info lines), read the elaborated types and restored the file (`cmp` against the saved copy). The file has no `variable` block, so no binder can be lost. Every hypothesis sits in the declaration's own signature, and the worker's `signatures.md` lists 0 suspected drops. The nine theorems:

| theorem | README | elaborated hypotheses | conclusion | matches? |
| --- | --- | --- | --- | --- |
| `Alphabet.profilePairing_eq_sum` | 5.6 | x, x′ filtrations on I; `Y : Fin (r + 1) → Setoid A.Space`, `StrictMono Y`, `Y 0 = A.agreeOn I`, `Y (Fin.last r) = ⊤`; every `x t ⊔ A.agreeOn I` and `x' t ⊔ A.agreeOn I` in `range Y` | `profilePairing I x x' = ∑ i, sSup {t ∣ x t ⊔ agreeOn I ≤ Y i.castSucc} * sSup {…x'…} * (traceEntropy I (Y i.castSucc) − traceEntropy I (Y i.succ))` | yes: ξ_i as a supremum, e_i as a difference of entropies, chain from π_I to ⊤ |
| `supConv_assoc_of_comparable` | 6.2(a) | `IsContinuousRankLattice val`; x, y, z L²; `∀ a b, x a ≤ y b ∨ y b ≤ x a` | `supConv (supConv x y) z = supConv x (supConv y z)` | yes |
| `supConv_filtrationDilation_add` | 6.2(b) | continuous rank lattice; y, z L²; `a b : ℝ≥0` | `supConv (filtrationDilation (a + b) z) y = supConv (filtrationDilation a z) (supConv (filtrationDilation b z) y)` | yes: a, b ≥ 0 through ℝ≥0 |
| `colRankIntegral_supConv_le` | 9.5 | `IsFiniteMassSystem D rel`, `rel Unit ⊤ ⊥ = 1` (mass one), `e : L ≃o DistOneCoord D`, `HasUnitColumns v`; z and all y i L² | icr(z ∗ y_i) ≤ icr(y) + `Fintype.card ρ * degreeIntegral … z` | yes |
| `colRankIntegral_supConv_eq_of_independent` | 9.5 | as above, plus `IsClosedClass D 𝒲`, `IsClosedClass D 𝒲'`, `AreIndependentClasses rel 𝒲 𝒲'`, steps of every y i in 𝒲 and of z in 𝒲′ (as `Submodule.pi univ …` ∈ `𝒲 Unit`) | equality | yes: "V in 𝒲 when V^1 ∈ 𝒲(1)", as the README says |
| `antitone_colRankIntegral_supConv_filtrationDilation` | 9.5 | as the inequality, plus `degreeIntegral … z = 0` | `Antitone fun ϱ => colRankIntegral … (supConv (filtrationDilation ϱ z) (y i))` | yes: ϱ ∈ ℝ≥0, so the claim is on [0, ∞) |
| `Alphabet.IsGaussianOnChains.apply_zeroPath` | 10.3 | `IsStablePathPredicate Q`, finite-mass system with mass one, every F x L², `IsGaussianOnChains Q … F` | `F A.zeroPath = constFiltration 0` | yes |
| `Alphabet.IsGaussianOnChains.single` | 10.3 | as above, plus `Q x` and x a filtration on I | m(F x) = 0 ∧ d(F x, const_0) = √⟨x, x⟩_I ∧ rank (F x)_b = P(b ≤ √⟨x, x⟩_I · Z) ∧ F(D_ξ x) = ξ·F x for ξ > 0 | yes |
| `Alphabet.IsGaussianOnChains.pair` | 10.3 | no `IsStablePathPredicate`; mass one; chain law; `Q x`, `Q x'`, filtrations on I, `IsOnCommonChain I x x'` | the mixed moment of every joint rank measure equals `profilePairing I x x'` ∧ d(F x, F x′) = `profileDist I x x'` ∧ icr(`!![1, 1]`, (F x, F x′), `![0, ϑ]`) = ϑ + `gaussianExcess (profileDist I x x') ϑ` | yes: the README says that `pair` does not assume the closure conditions |

## Supplier replacements and duplication removals

- **Supplier replacements: none.** Every Mathlib and Tau Ceti name the README cites exists at the pins of this worktree. Among them:
  - Mathlib: `Setoid.completeLattice`, `Setoid.ker`, `Setoid.comap`, `OrderIso`, `Submodule.pi`, `Equiv.Perm`, `Nat.pairEquiv`, `Matrix.fromBlocks`, `Real.negMulLog`, `ConvexOn`, `ConvexOn.slope_mono_adjacent`, `Nat.Prime`, `ProbabilityTheory.uniformOn`, `ProbabilityTheory.gaussianReal`, `ProbabilityTheory.multivariateGaussian`, `MeasureTheory.integral_mul_le_Lp_mul_Lq_of_nonneg`, `MeasureTheory.FiniteMeasure.tendsto_iff_forall_integral_tendsto`, `MeasureTheory.Measure.countable_meas_level_set_pos` and `MeasureTheory.ext_of_generate_finite`;
  - Tau Ceti: the eight `TauCeti.labelEntropy` names of the contract, `TauCeti.sum_mul_log_div_le_of_nonneg`, `TauCeti.sum_mul_log_div_eq_iff`, `TauCeti.countablePartitionEntropy`, `MeasureTheory.Measure.quantile`, `MeasureTheory.Measure.upperQuantile`, `MeasureTheory.Measure.map_quantile_volume_Ioo`, `TauCeti.WassersteinSpace.isometry_quantileLp` and `MeasureTheory.FiniteMeasure.tendsto_measure_of_null_frontier_of_tendsto`.

  I grepped each one and checked its namespace. The README restates no supplier statement: it cites them, and the Lean restates supplier definitions only because a roadmap file cannot import another roadmap.
- **Supplier gaps.** The package's one gap, the equality case of relabelling, is realised as the supplier addition EntropyAndSourceCoding §1.4 in commit 9177820. The second, associativity of convolution, is realised as this roadmap's own Layer 6, and Scope and ownership gives the reason. The gate reports `gaps=0`.
- **Duplication removals: none.** I searched by object with `roadmaps grep` over main and every open head, for these terms:
  - renaming group, coordinate alphabet, partition filtration, entropy profile, profile pairing;
  - column system, row allocation, shift subgradient, integrated column rank;
  - closed class, Gaussian chain law, associativity of convolution, sup-convolution;
  - orthant uniqueness, portmanteau, Gibbs inequality, entropy of a partition, locally finite group.

  The search found no second owner. The near hits, and why they are not duplicates:
  - LatticeSystemsWithRealScalingAndPlaces: its "closed systems" are submodule systems with a real scaling, not closed classes of distinguished subspaces.
  - ContinuousRankLatticesAndFiltrationsPartII 4.4(a): associativity of ⊞ on a flat set. It is distinguished from Layer 6 in Scope, and neither statement implies the other.
  - CopulasAndDependenceBounds: orthant uniqueness occurs there only as a route step.
  - ArithmeticDynamics 2.6–2.7 and Tau Ceti `countablePartitionEntropy`: partition entropy in a measure space, which Scope names. Layer 3 owns only H_I on the product space.
  - The worker's automatic Loogle and LeanSearch leads stopped after 22 of the 51 declarations, and LeanSearch timed out. The object search above replaces them. Mathlib and Tau Ceti have none of the roadmap's objects.

## Supplier citations

Open suppliers were checked at their heads: ContinuousRankLatticesAndFiltrations at 6bd1b315, ContinuousRankLatticesAndFiltrationsPartII at 6d5d3bca and RealisationOfMatrixRankFunctionals at e4af4983. The rest were checked on main at 81c55ec, and EntropyAndSourceCoding §1.4 at 9177820.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 9.2, 9.4, 9.7 | ContinuousRankLatticesAndFiltrations 1.2 | yes | yes | rank distance; column images and sums do not increase it (with 10.2) |
| Layer 6 preamble, 6.2, 7.3, 9.2, 9.4 | ContinuousRankLatticesAndFiltrations 1.3 | yes | yes | (b) directed joins, val passes to them; (d) complete lattice, meet distributes over directed joins |
| 7.3 | ContinuousRankLatticesAndFiltrations 2.2 | yes | yes | distributive sublattice generated by two decreasing chains in a modular lattice |
| Conventions, 6.2, 9.1, 9.2 | ContinuousRankLatticesAndFiltrations 3.1 | yes | yes | L² filtrations, left-continuity, integrability conditions |
| Conventions | ContinuousRankLatticesAndFiltrations 3.2 | yes | yes | const_c and shift_c |
| 6.2, 9.4, 9.5 | ContinuousRankLatticesAndFiltrations 3.3 | yes | yes | dilation; (b) values of a·z are values of z, or ⊤ and ⊥ at a = 0 |
| 9.2, 9.5 | ContinuousRankLatticesAndFiltrations 3.4 | yes | yes | image filtrations, including the power z^ρ, with m(z^ρ) = card(ρ)·m(z) |
| 7.3, 10.2, 10.4 | ContinuousRankLatticesAndFiltrations 4.1 | yes | yes | bivariate survival functions; quadrants determine finite measures |
| Conventions, 9.7, 10.2 | ContinuousRankLatticesAndFiltrations 4.2 | yes | yes | joint rank measure ν_(x,y) and rank measure μ_x |
| Conventions, 7.3, 9.2, 9.3, 10.3 | ContinuousRankLatticesAndFiltrations 4.3 | yes | yes | (a) m as ∫ t dμ_x, m and M; layer-cake formula |
| Conventions, 7.3, 10.2, 10.3 | ContinuousRankLatticesAndFiltrations 5.1 | yes | yes | distance d; (c) the moments of ν |
| 9.3, 9.4 | ContinuousRankLatticesAndFiltrations 5.2 | yes | yes | levelwise L¹ bound ∫ rd(y_a, y′_a) da ≤ d(y, y′) at total rank 1 |
| 10.3 | ContinuousRankLatticesAndFiltrations 5.3 | yes | yes | d is a metric on L² filtrations |
| Layer 6 preamble, 6.1, 7.3 | ContinuousRankLatticesAndFiltrations 7.1 | yes | yes | (x ∗ y)_c = ⨅_(c′<c) N_(c′)(x, y); its Check gives x ∗ y = const_1 for two distinct lines |
| 6.1, 6.2, 9.3, 9.4, 9.5 | ContinuousRankLatticesAndFiltrations 7.2 | yes | yes | (a) const_c ∗ y = shift_c y, const_0 neutral; (b) m(x ∗ y) = m(x) + m(y) |
| Conventions | ContinuousRankLatticesAndFiltrations 8.1(b) | yes | yes | m is the integrated degree with the rank as degree |
| 6.1, 9.4, 9.5 | ContinuousRankLatticesAndFiltrations 8.1(d) | yes | yes | x ≤ y levelwise and m(y) ≤ m(x) imply x = y |
| Conventions, 7.1 | ContinuousRankLatticesAndFiltrations 9.1 | yes | yes | submodule systems |
| 7.1, 7.2 | ContinuousRankLatticesAndFiltrations 9.2 | yes | yes | direct sums, products, powers, column images, rectangle products |
| 7.1 | ContinuousRankLatticesAndFiltrations 9.4 | yes | yes | generated families; (b) ∅ generates the least |
| Conventions | ContinuousRankLatticesAndFiltrations 10.1 | yes | yes | finite-mass systems |
| 7.1, 7.2, 9.1–9.7, 10.3 | ContinuousRankLatticesAndFiltrations 10.2 | yes | yes | modularity, rank–nullity, strict monotonicity of rank |
| Conventions, 9.1, 9.2, 9.5 | ContinuousRankLatticesAndFiltrations 10.3 | yes | yes | distinguished lattices are continuous rank lattices; images commute with joins |
| 7.4 | ContinuousRankLatticesAndFiltrations 12.3 | yes | yes | sub-quotients, finite mass not assumed |
| 7.4, 9.2 | ContinuousRankLatticesAndFiltrations 12.4 | yes | yes | (a) lax morphisms, with the lax inclusion; (b) graded systems and gr |
| 7.1 | ContinuousRankLatticesAndFiltrations 12.5 | yes | yes | rank-distance closure of a generated family |
| 7.1, Scope | ContinuousRankLatticesAndFiltrations 13.3 | yes | yes | (a) independent families force mass 0 or 1; S ⊠ T = S ∩ T in one coordinate |
| Conventions (Lean) | ContinuousRankLatticesAndFiltrations, companion definitions | yes | yes | 12 definitions restated with identical bodies |
| 10.3 | ContinuousRankLatticesAndFiltrationsPartII 4.1 | yes | yes | (b) ⟨a·x, b·y⟩ = ab⟨x, y⟩ |
| Scope | ContinuousRankLatticesAndFiltrationsPartII 4.4(a) | yes | yes | associativity of ⊞ on a flat set; comparison only |
| Conventions, 10.2, 10.3 | ContinuousRankLatticesAndFiltrationsPartII 7.2 | yes | yes | cone theorem: ⊞ = ∗, ⟨x, y⟩ = M(x, y), ‖x‖² = M(x, x) |
| Conventions (Lean) | ContinuousRankLatticesAndFiltrationsPartII, companion definitions | yes | yes | `constFiltration`, `filtrationDilation` with identical bodies |
| Conventions, 9.1, 9.2 | RealisationOfMatrixRankFunctionals 1.3 | yes | yes | column spans v[U], morphism law φ(v[U]) = v[φ∘U], monotonicity; `colSpan` with identical body |
| 9.7, Scope | RealisationOfMatrixRankFunctionals 3.2 | yes | yes | from ranks of column spans to ranks of words; its Check: over ℚ integer matrices suffice |
| 3.1 | ProbabilisticAndMetricNumberTheory §5.1a | yes | yes | finite-label entropy, chain rule, alphabet bound, additivity for independent labels |
| 3.2 (through §1.4) | EntropyAndSourceCoding 1.1 | yes | yes | relabelling lemma and nonnegativity of conditional entropy |
| Conventions, 3.2, Scope | EntropyAndSourceCoding §1.4 | yes (at 9177820, on this branch) | yes | H(g ∘ X) ≤ H(X), equality iff g injective on the values of positive probability |
| 10.3 (Check only) | GaussianTailsAndOrthantProbabilities 2.4 | yes | yes | Sheppard's formula for the open quadrant; equal to the closed quadrant here, since both marginals are atomless when ‖x‖, ‖x′‖ > 0 |

## Adversarial mathematics pass

I recomputed every section on its own instances, and the Checks too. "Binary" is the binary alphabet, K is a field, and ℓ, ℓᵢ are distinct lines of K² with normalised rank. I found no false statement, Check or route step. The changes made are the clarity and locator fixes listed above.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Summary, Gram bullet | as 5.6 | as 5.6; with an omitted level the sum is 0 ≠ log 2 | the hypothesis "contains every restricted level" is needed | restated |
| 1.1 | binary, I = {0, 1}; mixed | #Ω_I = 4; s(0, b) = 2, s(1, b) = 3; Ω_∅ is one point | holds | none |
| 1.2 | binary; tail relation | π_({0}) ⊔ π_({1}) = π_∅ = ⊤, π^({0}) ⊓ π^({1}) = ⊥; π_I ⊔ π^I = ⊤ through ω″ = ω on I, ω′ off I; the tail relation lies above every π^I and is supported on no finite I | holds | locator (C03) |
| 1.3 | binary, J = {0}, I = {0, 1}, P = π_({0}) and P = ⊤; the two controls | (a): ⊥ ⊔ π_({0,1}) = π_({0,1}) = π_({0}) ⊓ π_({1}); π^({0}) ⊔ π_({0,1}) = π_({1}); (b) without disjointness: π^({0}) against ⊥; (a) without support (P = ⊥): π_({0}) against ⊥ | holds; both hypotheses needed | locator (C03) |
| 2.1 | one coordinate of size 3, g = (0 1 2), Y = {0, 1}, {2} | g·Y = {1, 2}, {0}; comap along g gives {0, 2}, {1}, a right action | holds | none |
| 2.2 | binary, I = {0} and {0, 1}; global flip | orders 2 and 4! = 24; the flip moves every coordinate, so it is outside 𝒢 | holds | none |
| 2.3 | f = ω_0, f′ = ω_1 on {0, 1}; counting control | fibre counts (2, 2) and (2, 2), g = swap; control: counts (#Ω_I, 0) against (#Ω_I − 1, 1), and f′∘g takes the value 1 | holds; counting needed | none |
| 2.4 | mixed swap of (0, 0) and (1, 0); (b) | sizes 2 ≠ 3, no map of Ω; ι bijective I_q → ι(I)_q gives #(ι(I) ∖ I)_q = #(I ∖ ι(I))_q | holds | none |
| 3.1 | binary {0}; size 3 with classes {0, 1}, {2} | H(I) = log 2, H_I(π^({0})) = 0; (2 log(3/2) + log 3)/3 ≈ 0.6365, equal to the API formula (1/3)(2·(−log(2/3)) + (−log(1/3))) | holds | none |
| 3.2 | binary {0, 1}; strictness control on {0} | 2 log 2 > log 2; ⊥ < π_({0}) with both entropies log 2 | holds; support needed | none |
| 3.3 | Checks; (c) with g = swap on J = {0, 1}, Y = π_({0}), I = {0} | log 2 against 2 log 2; 0 against log 2; g·Y = π_({1}), H_({0,1})(π_({1})) = log 2 = H_({0})(π_({0})); (d) the same with σ = swap | holds | route of (c) (N02) |
| 4.1 | the Check path | x^I_0 = π_({1}) ⊔ π_({0}) = ⊤, ⊤ ⊓ π^({0}) = π^({0}) ≠ π_({1}); (i)–(vi) hold | (vii) independent | none |
| 4.2 | N_({0})(⊤) | levels ⊥, π^({0}), ⊤; restricted π_({0}) for t ≤ −1, π^({0}) ⊔ π_({0}) = ⊤ after | holds | none |
| 4.3 | F(π_({0,1})); I = ∅ | a filtration on {0, 1}, not on {0}; on ∅ only zero | holds | none |
| 4.4 | negative lifts on I = {0} | L_(−1) zero = (⊥ for t ≤ −1, π^I on (−1, 0], ⊤ after) = N_I(⊤); L_(−1) F(π_I) = zero; N_∅(Y) = zero | holds for ϱ < 0 | none |
| 4.5 | sum law at ϱ = −1; L_1 N_I(⊤) | F(π_({0})) + F(π_({1})) = F(π_({0,1})); both sides of the sum law are zero; L_1 N_I(⊤) = zero | holds | none |
| 4.6 | all q_j = 1, g_j0 = 1 | pow_c(x) = Σ_j x_j | holds | none |
| 4.7 | ι_0 = ι_1 = id, w = 1/√2; mixed copies | T_W x = D_(1/√2) x, norm ‖x‖/√2; ι_c(0, 0) = (0, ⟨c, 0⟩) pairwise distinct | injectivity needed | none |
| 5.1 | F(π_({0})) | h = log 2 for t ≤ 1, then 0; q = 1 on (0, log 2]; μ = (log 2)·δ_1 | holds | none |
| 5.2 | N_({0})(⊤); quantile Check | q = −1; the normalised profile δ_1 has upper quantile 1 at every level | holds | none |
| 5.3 | I = {0}: F(π_I), N_I(⊤), lifts; (e) on {0, 1} | ⟨F, F⟩ = log 2, ⟨F, N⟩ = −log 2, d² = 4 log 2; W₂(δ_1, δ_(−1)) = 2 and (log 2)^(1/2)·2 = d; ⟨L_ϱ F(π_I), F(π_I)⟩ = (1 + ϱ) log 2; (e) Y = π_({0,1}) ≤ Y′ = π_({0}): pairing log 2 = H_I(Y′) | holds | none |
| 5.4 | J = {0} ⊂ I = {0, 1}, x = F(π_J), x′ = N_J(⊤) | over J: −log 2; over I: q_x = 1, 0 and q_(x′) = 0, −1 on the two halves, pairing 0; ‖F(π_({0}))‖² = log 2 over {0} and over {0, 1} | holds; both chains needed | none |
| 5.5 | F(π_({0})) + F(π_({1})); one block, q_0 = 2 | ‖F(π_({0,1}))‖² = 2 log 2 = log 2 + log 2; ‖pow_c x‖² = 2·(1/2)·‖x‖² | holds | none |
| 5.6 | I = {0, 1}, chain π_I < π_({0}) < ⊤ | e = (log 2, log 2); ξ = (0, 1) gives log 2; ξ′ = (−1, −1) gives −log 2, the value of 5.3(c); chain π_I < ⊤ gives ξ_0 = 0 and sum 0 ≠ log 2; r = 0 iff H(I) = 0 iff I = ∅ | holds | none |
| 6.1 | three lines ℓ₁, ℓ₂, ℓ₃ | (x ∗ y) ∗ z = shift_1(1_(ℓ₃)) and x ∗ (y ∗ z) = shift_1(1_(ℓ₁)) differ at 3/2; for 0 < e < 1, N_e(x, y) ⊇ ℓ₁ + ℓ₂ = K², while each x_a ⊓ y_(e−a) is ℓ₁, ℓ₂ or 0, so the terms with z_b = ℓ₃ give 0 ≠ ℓ₃; route indices c′ − e + (e − δ − a) = c′ − δ − a | holds; hypothesis needed | none |
| 6.2 | (b) with a, b > 0; a = 0; z = const_c | max(s/a, (c − s)/b) ≥ c/(a + b), equality at s = ac/(a + b); a = 0: const_0 ∗ w = w; const_c: both sides shift_((a+b)c)(y) | holds | none |
| 7.1 | the class generated by ∅, with itself | rank(W ⊠ W) = mass = mass², so the mass is 0 or 1 | holds | none |
| 7.2 | K², S = U = ℓ; U = W, U = 0 | rank(ℓ ∩ ℓ) = 1/2 ≠ 1/4; rank S·1 and 0 | independence needed | none |
| 7.3 | y = const_a, y′ = const_0, z = const_b, z′ = const_0 | d(const_(a+b), const_0)² = (a + b)² = a² + b² + 2ab; shifts preserve d | holds; cross term needed | none |
| 7.4 | n = 1 | gr_C(M) = M, gr = id; reduces to 7.1 | holds | none |
| 8.1 | T(x, x′, ϑ); no rows | the columns (1), (1) contain e_1; the unit-column condition is vacuous | holds | none |
| 8.2 | v = (1 1), v = (2) | E = negMulLog λ + negMulLog(1 − λ) ≤ log 2, equality at λ = 1/2; v = (2): E = 1·log 2 + 0 = log 2 | holds | none |
| 8.3 | diag | f(Id(x, (1))) = 1; β = (1, −1) gives 0 | holds | none |
| 8.4 | G; v = (0) | G(1, 0) = 1/√(2π) ≈ 0.399; G(0, ϑ) = max(−ϑ, 0), so pair at d = 0 gives max(ϑ, 0); v = (0) has no row allocation | holds | remark trimmed |
| 8.5 | swap of 0 and 1 | F(π_({0})) ↦ F(π_({1})), not a filtration on {0} | holds | none |
| 8.6 | (1 1) with shifts β_1, β_2; Id | max(β_1, β_2) ≤ f(s); equality with diag | holds | none |
| 8.7 | the block identity; x′ = x | p·C has bottom row v·(1, 1, 0) + (0, −v, E) = (v, 0, E); p⁻¹ = [[1, 0], [−v, 1]]; 0 ≤ Σ_i G(0, 0) = 0 | holds | none |
| 9.1 | ρ empty | D_b = 0 in W^∅, icr = 0 | holds | none |
| 9.2 | v = (0) | D_b = 0, integrand −1 on (−∞, 0), not integrable | unit columns needed | none |
| 9.3 | y = y′ = const_0 | D_b = W for b ≤ max(0, ϑ): icr = max(0, ϑ) = ∫ max(s, t + ϑ) dδ_(0,0); bound at ϑ = 0: 0 ≤ 0 | holds | locator (C03) |
| 9.4 | identity, const_a against const_0; convexity index | abs(a) ≤ d = abs(a); with a = λ(u + β_i): a/λ − β_i = u and (b − a)/(1 − λ) − β′_i = u | holds | none |
| 9.5 | z = const_c; decrease | z ∗ y_i = shift_c(y_i), equality by raise and m(const_c) = c; (ϱ + η)·z ∗ y = η·z ∗ (ϱ·z ∗ y) by 6.2(b) | holds | none |
| 9.6 | W = ℤ/2 over ℤ | icr((1 1), (const_0, const_1), 0) = 1; icr((1 2), …) = m(const_0) = 0 | ℚ-algebra needed for unit | none |
| 9.7 | derivative formula: identity column j, plus e_j labelled const_0 at shift 0 | icr = max(β, 0); 1 + rank(pr_j D) − rank D = 1 + 0 − 1 = 0 at b ≤ 0 and 1 + 0 − 0 = 1 at b > 0, matching the slopes | holds | N renamed M′ |
| 10.1 | existence of p, q, r | p = ‖x‖, q = ⟨x, x′⟩/p, r = (‖x′‖² − q²)^(1/2) ≥ 0 by Cauchy–Schwarz; p = 0: q = ‖x′‖, r = 0 | holds | none |
| 10.2 | p = q = r = 0; d² | γ = δ_0; (p − q)² + r² = p² + q² + r² − 2pq | holds | none |
| 10.3 | Sheppard at ρ = ±1; dilation; the Examples | 1/4 + arcsin(±1)/(2π) = 1/2 and 0, equal to the closed-quadrant masses; d(F(D_ξ x), ξ·F x)² = ξ²‖x‖²·(1 + 1 − 2) = 0; correlation −log 2/log 2 = −1 | holds | none |
| 10.4 | μ_i = δ_(−1/i, 0) | orthant masses → 1 iff a₁ < 0 and a₂ ≤ 0; that limit is 1 along (−1/m, 0) ↑ (0, 0) and 0 at (0, 0), so it is no orthant function | first hypothesis not implied by weak convergence | none |

## Dependency check output

```
depcheck: 39 roadmaps, 130 edges, 0 problem(s)
```

## Ownership

I checked ownership against main at 81c55ec and the 339 open roadmap pull requests in the overlaps index of 2026-12-17:

- No other open pull request changes this roadmap.
- No id that this README cites is dropped by an open revision, and none is defined only in an open revision.
- No id that this package adds to EntropyAndSourceCoding is added by another open pull request or board package.

I read the four open roadmaps closest in vocabulary where they touch this one: ContinuousRankLatticesAndFiltrations, LatticeSystemsWithRealScalingAndPlaces, RealisationOfMatrixRankFunctionals and ContinuousRankLatticesAndFiltrationsPartII. None of them claims an object this roadmap owns.

- ContinuousRankLatticesAndFiltrations 7.2 does not state associativity of convolution. Layer 6 says it belongs there and why it is stated here.
- Part II 4.4(a) is a different statement, as noted above.

## Unresolved and for the human reviewers

- **The open revision of EntropyAndSourceCoding (#6731).** It rewrites that roadmap on `TauCeti.labelEntropy`: its `Suggested.lean` imports `TauCeti.InformationTheory.LabelEntropy`, opens `TauCeti (labelEntropy condLabelEntropy)` and drops the local `def labelEntropy`. It also edits Layer 1 of its README. Commit 9177820 on this branch states §1.4 on the local `labelEntropy`, as C01 asked, and inserts §1.4 into Layer 1 after 1.3.
  - Whichever of the two merges second needs a rebase in `TauCetiRoadmap/EntropyAndSourceCoding/`.
  - After the rebase, the §1.4 theorem's `labelEntropy` should resolve to `TauCeti.labelEntropy` through that `open`. I have not built that combination; this job may build only its own module.
  - This roadmap's README stays correct either way. It says that §1.4 is stated on that roadmap's finite-label entropy, "whose body is that of `TauCeti.labelEntropy`".
  - This job edits nothing outside its folder, so nothing was changed there.
- **Only source.** Carried over from the accepted review. AAC26, the only source, is a machine-written, unrefereed Lean development, and every headline rests on it. No refereed text states the headline theorems. A maintainer decides whether the roadmap is in scope.
- **Licence.** Carried over from the review. AAC26 is Apache-2.0 per the manifest. `IsGaussianOnChains` and `gaussianExcess` have the statement shape and binder names (p, q, r, a, b) of the source's `HasGaussianChainLaw` and `gaussianPositivePart`, under other names.
- **Layer 6 ownership.** Carried over from the review. Layer 6 could move to ContinuousRankLatticesAndFiltrations Layer 7 once that roadmap is on main. Scope and ownership says so.
- **Planned consumers.** The seven consumer roadmaps exist nowhere yet, and the README calls them planned.
- **Personal mathematics.** The package author's name was not available to me, so I made no comparison with the authors of AAC26.

No text I read asked for any action outside this job, and nothing is quoted as suspicious. I made one slip in where I wrote files: while comparing EntropyAndSourceCoding on main with #6731, I wrote two temporary copies of its README to the system temporary directory instead of the scratch directory. I deleted them right after the comparison. The only commands I ran were the module build, the gate, the dependency check and the read-only `roadmaps` tools. The only Lean command was the module build, run three times: the baseline, once with the `#check` lines appended, and once after the README edits.


Pull request: #7099 (roadmap/entropy-profiles-and-gaussian-models at 578e744)
