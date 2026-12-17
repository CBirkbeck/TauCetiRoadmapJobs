Verdict: design
Name: EntropyProfilesAndGaussianModels
Base: none
Owner: none

# Entropy profiles and Gaussian models: partitions of a product of finite alphabets, partition filtrations and their entropy profiles, column functionals, independent closed classes, integrated column ranks and the Gaussian chain law

Filed as board issue #36875. Its continuation, EntropyProfilesAndGaussianModelsPartII, is the open target #36876 (no file on the board yet). That target imports all of §§1–7 of this one and restates none of it, so the split between the two is clean.

This roadmap builds on ContinuousRankLatticesAndFiltrations, on its Part II and on RealisationOfMatrixRankFunctionals. It does not continue any of them in their own direction. Instead it adds a new subject on top of them: filtrations indexed by partitions of a product of finite alphabets, and functionals on labelled integer matrices. Nothing on main, in the open roadmap pull requests, on the board or in the pinned libraries owns these objects (see the report). So this is a new roadmap with no base.

## Numbering used in this brief

- **Targets.** T1–T7 are the filed §§1–7, with the filed parts (a), (b), ….
- **Consumers cite the filed numbers.** Eleven open targets of the family cite this roadmap by its filed numbers:
  - EntropyProfilesAndGaussianModelsPartII #36876 cites §§1–7 throughout;
  - RealisationOfMatrixRankFunctionalsPartII #36931 cites §§1–4 and §4(b);
  - GaussianModelsFromPlanarPrices #37050 cites §§1–2;
  - GaussianModelsFromPlanarPricesPartII #37051 cites §§1–3, §3(e), §4, §6, §6(a), §6(e), §7 and §7(a);
  - ArithmeticGaussianGeometries #37071 cites §§1–7, §2(e), §3(b), §4(a), §5(c), §6(a) and §7(b);
  - ArithmeticGaussianGeometriesPartII #37072 cites §§1–5 and §7;
  - ArakelovDegreesOnArithmeticGaussianGeometries #37110 cites §1, §1(a), §2 and §4;
  - its Part II #37111 cites §§1–2;
  - PrimePowerFiltrationSystems #37161 cites §1, §1(a) and §2(b);
  - its Part II #37162 cites §1;
  - HeightsOfFilteredBinaryFormsPartII #37139 cites §§1, 2.

  The design README therefore keeps a table from the filed numbers to its own section numbers under "Numbering used by the consumers", as RealisationOfMatrixRankFunctionals does. The package must keep that table.
- **Suppliers have new numbers.** The filed text cites its suppliers by the numbers of the statements those roadmaps were planned from. Those designs now have their own numbering, and the design cites them by it. The translation:

| Filed citation | Supplier section, design numbering |
| --- | --- |
| ContinuousRankLatticesAndFiltrations §1, §1(b), §1(c) | CRL 1.1, 1.2, 1.3 |
| CRL §3, §3(a): submodule systems, W^ι, column images v·U, rectangle products S ⊠ T, coordinate matrices | CRL 9.1, 9.2 |
| CRL §3(c): generated families | CRL 9.4 |
| CRL §4, §4(b), §4(c): finite-mass systems, rank and mass, rank laws, rank–nullity, images commute with joins | CRL 10.1, 10.2, 10.3 |
| CRL §6(a), §6(g): rank-preserving morphisms, actions | CRL 12.1 |
| CRL §6(d), §6(e): lax morphisms, graded systems | CRL 12.4(a), 12.4(b) |
| CRL §6(f): generated closures | CRL 12.5 |
| CRL §8: independent families | CRL 13.3 |
| CRL §9: L² filtrations, their operations, image filtrations | CRL 3.1–3.4 |
| CRL §10: ν_(x,y), μ_x, m, M | CRL 4.1–4.3 |
| CRL §11(a), §11(b): the distance d | CRL 5.1, 5.2 (5.3 for the metric) |
| CRL §12(c): density of finite-step filtrations | CRL 6.4 |
| CRL §13, §13(b): convolution and its laws, m(shift_c y) | CRL 7.1, 7.2 |
| CRL §14(a): monotonicity of m | CRL 8.1(d) |
| ContinuousRankLatticesAndFiltrationsPartII §16, §16(a): const_0, a·y, ‖y‖, the pairing and its scaling | CRL2 4.1 |
| CRL2 §16(b): the box sum | CRL2 4.2 |
| CRL2 §17(a), (b): ⊞ = ∗, ⟨y, z⟩ = M(y, z), the cone theorem | CRL2 7.1, 7.2 |
| the column span cs_v(U) of filed §6 | RealisationOfMatrixRankFunctionals 1.3 |

Here CRL is ContinuousRankLatticesAndFiltrations and CRL2 its Part II.

## Scope

The roadmap owns four connected pieces of theory:

- **The sample space of a coordinate alphabet (T1).** Partitions of the sample space, supports, the renaming group with its transport of partitions, and the entropy H_I(Y) of a partition on a finite set of coordinates.
- **Partition paths and filtrations on a finite set of coordinates (T2).** One-step and negative-step paths, dilations, sums, transports, lifts, block copies, copies and weighted copy sums.
- **Entropy profiles (T3).** The entropy quantile q_x, the profile measure μ^I_x, the profile pairing ⟨x, x′⟩_I, the profile distance d_I and the norm ‖x‖, with the Gram formula.
- **Column functionals and Gaussian models (T4–T7).**
  - column systems and their constructions; the column axioms CA, the prime-defect axioms PD and the Gaussian functional axioms GF; closure conditions on a predicate;
  - closed classes of distinguished subspaces and their independence;
  - the integrated column rank of L² filtrations and of a map from paths to L² filtrations, with its calculus and the box inequality;
  - the Gaussian chain law and its consequences, with the quadrant identification lemma.

**Not restated (supplier roadmaps).** The design cites these by the numbers of the table above:
- submodule systems and their constructions;
- finite-mass systems, rank and mass;
- lax morphisms and graded systems;
- generated families and closures;
- independent families of one-coordinate subspaces;
- L² filtrations, joint rank measures, moments and the distance;
- density of finite-step filtrations and convolution (CRL);
- the cone of L² filtrations with const_0, dilation, box sum ⊞ = ∗, pairing and radius (CRL2 4.1, 4.2, 7.1, 7.2);
- the column span v[U] (RealisationOfMatrixRankFunctionals 1.3). The filed §6 defines cs_v(U) afresh; the design uses 1.3, whose README already names this roadmap as a planned user. The filed notation cs_v may be kept as a local name;
- finite-label entropy, the chain rule and additivity for independent labels (ProbabilisticAndMetricNumberTheory §5.1a).

**Not restated (Mathlib).** Each name below was checked in the pinned Mathlib.
- equivalence relations and their complete lattice: `Setoid`, `Setoid.completeLattice`, `Setoid.ker`, `Setoid.comap`. Its order is "finer than", with ⊥ equality, as the filed convention needs;
- permutations: `Equiv.Perm`;
- the pairing bijection: `Nat.pairEquiv`;
- the Lebesgue and interval integrals; `ConvexOn`; `Real.negMulLog`;
- the Gaussian laws: `ProbabilityTheory.gaussianReal` and `ProbabilityTheory.multivariateGaussian`;
- the portmanteau theorem `MeasureTheory.tendsto_measure_of_null_frontier`, stated for probability measures, so the design normalises the finite measures of T7(c).

**Library carriers to reuse (Tau Ceti).** Each was checked at the pin.
- `TauCeti.labelEntropy` and `TauCeti.condLabelEntropy`, with `labelEntropy_pair_eq_add` (chain rule), `labelEntropy_pair_of_indepFun`, `labelEntropy_le_labelEntropy_pair` and `labelEntropy_comp_of_injective` (TauCeti/InformationTheory/LabelEntropy.lean). This is the library form of ProbabilisticAndMetricNumberTheory §5.1a. H_I(Y) is `labelEntropy` of the uniform law on Ω_I with the label "class of ext(a)".
- `TauCeti.countablePartitionEntropy` (TauCeti/InformationTheory/PartitionEntropy.lean), with `countablePartitionEntropy_comp_le` and `countablePartitionEntropy_uniformOn_univ_id` (PartitionEntropy/Finite.lean). It is an alternative carrier for the monotonicity in T1(b).
- `MeasureTheory.Measure.quantile` and `upperQuantile` with inverse transform sampling `map_quantile_volume_Ioo` (TauCeti/Probability/Quantile.lean). For 0 < h < H(I), q_x(h) is the upper quantile at level 1 − h/H(I) of μ^I_x/H(I). So the image statement of T3(a) is inverse transform sampling, reflected and rescaled.
- `TauCeti.WassersteinSpace.isometry_quantileLp` (TauCeti/MeasureTheory/OptimalTransport/Wasserstein/Quantile/Isometry.lean). It gives d_I(x, x′) = H(I)^(1/2)·W₂(μ^I_x/H(I), μ^I_(x′)/H(I)). This is a Check of T3, and a route for the metric clauses if the design prefers it.

**Not in this roadmap.**
- EntropyProfilesAndGaussianModelsPartII (#36876) owns:
  - binary, seed, represented and power-invariant Gaussian models;
  - Gaussian geometries over a field;
  - the representation theorem and its consequences;
  - the passage from binary to mixed alphabets;
  - the lift limit;
  - the weighted central limit theorem and power invariance.
- The existence of a binary model from a planar price belongs to GaussianModelsFromPlanarPrices (#37050, #37051).
- No statement is about tensors.

**Boundaries with neighbours.**
- *Finite-label and partition entropy.* ProbabilisticAndMetricNumberTheory §5.1a (on main) and Tau Ceti `TauCeti.labelEntropy` own finite-label Shannon entropy. ArithmeticDynamics §§2.6–2.7 (on main) owns entropy of finite measurable partitions in dynamics. T1 uses the first and owns only H_I of partitions of the product space.
- *Equality case of entropy monotonicity.* "H(g∘X) = H(X) forces g to be injective on the values of positive mass" is in neither PMNT §5.1a nor Tau Ceti. T1(b) states it in that generality (G6).
- *Quantiles and couplings.* CopulasAndDependenceBounds and StochasticOrders (on main) own quantile functions and comonotone couplings of real laws, built on the same Tau Ceti carrier. T3 uses the carrier and owns only the entropy profile of a partition filtration.
- *Gaussian quadrant probabilities.* GaussianTailsAndOrthantProbabilities (on main) owns the closed forms for bivariate normal quadrant probabilities, among them Sheppard's formula. T7 uses them only in a Check (Suppliers).
- *Independence.* CRL 13.3 defines independence for the families generated by two sets of one-coordinate subspaces. T5 extends it to arbitrary closed classes, which need not be generated by their one-coordinate members. For generated classes the two notions agree.
- *Convergence of ranks.* RealisationOfMatrixRankFunctionals 3.2 passes from ranks of column spans to ranks of words. T6(f) passes from integrated column ranks to ranks of column spans. The two compose, and neither restates the other.
- *Other objects with nearby names.*
  - SelfSimilarFragmentations' "partition paths" are paths of partitions of ℕ in fragmentation theory.
  - Exchangeability's finite permutations of coordinates (Hewitt–Savage) permute indices, not values on a block of coordinates.
  - The "Gaussian models" of the statistics roadmaps (KalmanFiltering, SpatialLinearPredictionAndLikelihood and others) are other objects.

**Generality decisions (binding on the design).** Each was checked against the source files named.

- **G1 (T2(b), T2(c), T3(b): lifts for every real ϱ).** The restriction of L^I_ϱ x at t is x^I_(t−ϱ) for every real ϱ, by the key identity of T2. So L^I_ϱ preserves filtrations on I for every real ϱ, by the same route as for ϱ ≥ 0. The same holds for:
  - the sum law L^(I∪I′)_ϱ(x + x′) = L^I_ϱ x + L^(I′)_ϱ x′;
  - the pairing formula ⟨L^I_ϱ x, x′⟩_I = ϱ⟨F(π_I), x′⟩_I + ⟨x, x′⟩_I, since q_(L_ϱ x) = q_x + ϱ;
  - the common-chain and distance clauses, since the restricted levels of L^I_ϱ x are those of x.

  The source states these lemmas under 0 ≤ ϱ, but the proof that lifts preserve filtrations does not use that hypothesis (AAC26, PP/BlockCopies.lean). The filed group law L^I_σ L^I_ϱ = L^I_(ϱ+σ) is already stated for all reals. The design states the clauses for all real ϱ. It keeps ϱ ≥ 0 only in a clause where it finds a counterexample, and records the counterexample.
- **G2 (T3(e): the Gram formula for all filtrations on a common chain).** Let x, x′ be filtrations on I on a common chain over I. There are a strict chain π_I = Y_0 < ⋯ < Y_r = ⊤ of partitions supported on I and real numbers ξ_0 ≤ ⋯ ≤ ξ_(r−1) with x^I_t ≤ Y_i iff t ≤ ξ_i, and ξ′_i likewise. Then ⟨x, x′⟩_I = Σ_i ξ_i ξ′_i e_i.
  - The ξ_i may be negative. For r ≥ 1, x is nonnegative exactly when ξ_0 ≥ 0, so the filed nonnegative case is a corollary.
  - Reason: x^I_t = π_I for all small t, because x_t = ⊥ there. So the route of the filed (e) applies unchanged.
  - The source proves the formula only on the binary alphabet and for nonnegative filtrations (AAC26, PP/AntitoneCastSucc.lean). The filed text already lifts the alphabet restriction.
- **G3 (T5: closed classes over any commutative ring).** The filed §5 says "over a field K". The source defines closed classes and their independence, and proves (b)–(d), for finite-mass systems over any commutative ring (AAC26, GM/Closed.lean, GM/HSInf.lean). The routes use only modularity, strict monotonicity and rank–nullity (CRL 10.2), which hold over any commutative ring. So T5 is stated over any commutative ring R, matching CRL's G1.
- **G4 (T6: integrated column ranks over any commutative ring).**
  - Integer matrices act through ℤ → R. Every clause of T6(a)–(d) and (f) holds for a mass-one finite-mass system over any commutative ring R, since none divides.
  - In T6(e), only the clause "unit" needs the nonzero integers to be invertible on the distinguished subspaces. It holds when R is a ℚ-algebra. The filed K = ℚ is the instance the consumers use.
  - The design states T6 over R, with the ℚ-algebra hypothesis on "unit" alone.
- **G5 (T2(e): copies on any alphabet).** A copy is taken along a size-preserving injection ι : N → N. A weighted copy sum is taken along a family (ι_c)_(c∈S) whose restrictions to the support are jointly injective. T2(e) holds for any such data on any coordinate alphabet:
  - ι restricted to a finite I extends to a size-preserving permutation of N that fixes all coordinates outside I ∪ ι(I). This holds because I and ι(I) have equally many coordinates of each size.
  - A finitely supported size-preserving permutation of N induces an element of 𝒢 (AAC26, PP/RenamingGroup.lean, for any alphabet).

  The mixed alphabet with ι_c(a, b) = (a, ⟨c, b⟩) and Mathlib `Nat.pairEquiv` is the instance the consumers cite. The design states that instance as well.
- **G6 (T1(b): the equality case through a general entropy lemma).**
  - The lemma: for a probability measure and a label X with finitely many values, H(g∘X) ≤ H(X). Equality holds iff g is injective on the set of values that X takes with positive probability.
  - The route: the chain rule H(X) = H(g∘X) + H(X | g∘X), with each term of the conditional entropy ≥ 0, and = 0 only when the cell is a whole fibre. This is the route the filed text writes for partitions.
  - The monotonicity and strictness of H_I in T1(b) are the case of the uniform law on Ω_I, where every point has positive mass. The design states the lemma at this generality (Boundaries above).
- **G7 (T7(c) on ℝⁿ).** The identification lemma holds for finite Borel measures on ℝⁿ with closed upper orthants, for every n, by the same route:
  - only countably many coordinate hyperplanes carry γ-mass;
  - continuity from above;
  - π-system uniqueness.

  The case n = 2 is the one the targets use, and the design states both.
- **G8 (T2: condition (ii) is redundant).** For a path satisfying (vi) and (vii) on a finite I, every value is determined by a partition of the finite set Ω_I. For t > 0 that partition is x_t; for t ≤ 0 it is x^I_t. So "finitely many values" follows. The design may keep (ii) in the definition, but proves it from (vi)–(vii) as a lemma.
- **G9 (T4: Δ indexed by primes).** The prime-defect axioms constrain Δ_ℓ only at primes ℓ (the filed (c)). The design indexes the family Δ by the primes, or by ℕ with the axioms required at primes only, and says which.
- **G10 (T5(c): the general cross term).** For mass 1 and y, y′ with steps in 𝒲 and z, z′ with steps in 𝒲′:

  d(y ⊞ z, y′ ⊞ z′)² = d(y, y′)² + d(z, z′)² + 2(m(y) − m(y′))(m(z) − m(z′)).

  So the filed Pythagorean identity holds as soon as m(y) = m(y′) or m(z) = m(z′).
- **G11 (T4(c) is not a target).** The filed §4(c) is a remark about the source development. Its two facts are T6(c) here (convexity in the shifts) and EntropyProfilesAndGaussianModelsPartII §12. The claim that the representation theorem uses only CA, pair, scale and unit is a statement about PartII's route and belongs there. The design records the remark in prose, without a target.
- **G12 (T6(d): restricted associativity of convolution).** The decreasing clause of the box inequality uses (a·z) ∗ ((b·z) ∗ y) = ((a + b)·z) ∗ y for L² filtrations y, z and a, b ≥ 0.
  - Neither CRL (7.1–7.2) nor CRL2 (4.2(d) has only (a·z) ⊞ (b·z) = (a + b)·z) states it.
  - The source proves it for L² filtrations of a finite-mass system (AAC26, SRI/AtTopGe.lean).
  - The design states it in a layer of its own, at the generality its route supports: a continuous rank lattice if the route allows, else a finite-mass system. The report names CRL 7.2 as its natural later home.

**Optional, not binding.** The sizes s(n) ≥ 2 can be weakened to s(n) ≥ 1 throughout T1–T3. The design may keep s(n) ≥ 2, as the source does.

**Dependency order.**
- T1–T3 use no supplier roadmap except ProbabilisticAndMetricNumberTheory §5.1a and the Tau Ceti carriers.
- T5 uses only CRL.
- T6 uses CRL, CRL2, RealisationOfMatrixRankFunctionals 1.3 and T4 (for the axiom names in (e)). It does not use T1–T3, except (e) through the predicate Q.
- T7 uses T3, T4 and T6.

The layers follow these dependencies, not the filed order. In particular T5–T6 do not depend on the partition strand T1–T3.

## Final targets

Throughout:
- N is a coordinate alphabet: a type with a size s(n) ≥ 2 for each coordinate n.
- Ω = ∏_n {0, …, s(n) − 1}, and Ω_I = ∏_(n∈I) {0, …, s(n) − 1} for finite I ⊆ N.
- ext(a) extends a ∈ Ω_I by 0 off I.
- A partition is an equivalence relation on Ω, ordered by refinement (Y ≤ Y′: Y finer). ⊥ is equality and ⊤ has one class.
- π_I means "agree on I" and π^I means "agree off I". Y is supported on I if π_I ≤ Y.

Status words are as filed: T1 complete route, T2 outlined route, T3 the source's proof only. The locators are files of AAC26 under projects/11-abc-roth-subspace-class-groups/src/, with:
- PP = P/Framework/GaussianModelRealization/PartitionPaths;
- GM = P/Framework/GaussianModelRealization/GaussianModels;
- SRI = P/Framework/GaussianModels/StepRankIntegrals;
- CLM = P/Framework/GaussianModels/CentralLimitModels;
- FM = P/Framework/SubmoduleSystems/FiniteMassSystems.

### Layer 1: the sample space and its partitions

**T1. Renamings and the entropy of partitions** (filed §1; status T1).

A renaming on I is a permutation g of Ω that fixes every coordinate off I and maps π_I-classes to π_I-classes. The renaming group 𝒢 is the set of renamings on some finite I. A permutation g transports Y to g·Y, where ω ~ ω′ in g·Y iff g⁻¹ω ~ g⁻¹ω′ in Y. The entropy on I is:

H_I(Y) = average over a ∈ Ω_I of −log(#{b ∈ Ω_I : ext(a) ~_Y ext(b)}/#Ω_I),

and H(I) = H_I(π_I) = Σ_(n∈I) log s(n).

- (a) The renamings on I form a group, and it acts faithfully on Ω_I. Every permutation of Ω_I comes from exactly one renaming on I. A renaming on I is a renaming on every finite I′ ⊇ I. 𝒢 is a locally finite group: its finitely generated subgroups are finite.
  - *Conjugacy.* Let f, f′ : Ω → C have kernels supported on I, with the same number of a ∈ Ω_I in each fibre over the slice. Then f′∘g = f for a renaming g on I.
  - Transport preserves ⊓, ⊔ and ≤.
  - A renaming on I fixes π_I, π^I and every partition supported on a set disjoint from I.
- (b) Properties of H_I:
  - H_I(Y) ≥ 0 and H_I(⊤) = 0.
  - Y ≤ Y′ implies H_I(Y′) ≤ H_I(Y). If moreover Y is supported on I and H_I(Y) ≤ H_I(Y′), then Y = Y′ (by G6).
  - If Y is supported on I ⊆ I′, then H_(I′)(Y) = H_I(Y).
  - For disjoint I, I′ and Y, Y′ supported on I, I′: H_(I∪I′)(Y ⊓ Y′) = H_I(Y) + H_(I′)(Y′).
  - A renaming on I preserves "supported on I" and H_I.

Needs: ProbabilisticAndMetricNumberTheory §5.1a, through `TauCeti.labelEntropy`; Mathlib `Setoid`, `Equiv.Perm`. Locators: PP/PartitionPathsAndColumnAxioms.lean, PP/RenamingGroup.lean, PP/BlockCopies.lean.

**T2. Partition paths and filtrations on finite sets of coordinates** (filed §2; status T1).

A path is a map ℝ → partitions, with restriction x^I_t = x_t ⊔ π_I. A filtration on I is a path with the filed conditions (i)–(vii): increasing, finitely many values (G8), left-constant, attains ⊥ and ⊤, supported on I for t > 0, and x_t = x^I_t ⊓ π^I for t ≤ 0. "Finitely supported" and "nonnegative" are as filed.

The operations are those filed:
- F(Y), zero = F(⊤), N_I(Y);
- the dilation D_ξ (ξ > 0);
- the sum x + x′ (join for t ≤ 0, meet for t > 0) and finite sums;
- the transport g·x;
- the lift L^I_ϱ, for every real ϱ (G1).

x, x′ are on a common chain over I when all their restricted levels are pairwise comparable.

- (a) A filtration on I is a filtration on every finite I′ ⊇ I and on I ∩ I′ when it is one on I′. Finitely many finitely supported filtrations share a finite support. The only filtration on ∅ is zero.
- (b) Preservation:
  - F(Y) and N_I(Y) are filtrations on I for Y supported on I, and F(Y) is nonnegative.
  - D_ξ, finite sums over pairwise disjoint supports and lifts preserve filtrations.
  - g·x is a filtration on I′ when g·π_I = π_(I′) and g·π^I = π^(I′).
  - 𝒢 preserves finite support and nonnegativity.
  - A renaming on I fixes the filtrations on sets disjoint from I.
  - L^I_ϱ x is nonnegative for all large ϱ.
- (c) The laws as filed. The sum is a commutative monoid with neutral element zero. D, transport and lifts commute as filed, and the lifts form an action of (ℝ, +). L^I_1 N_I(⊤) = zero. The lift distributes over sums on disjoint sets for every real ϱ (G1).
- (d) *Block copies.* For a block-copy datum c (any alphabet; the mixed alphabet is where the consumers use it), pow_c(x) = Σ_j D_(1/√q_j)(Σ_k g_jk·x_j) is a filtration on the union of the I′_jk. pow_c and Σ commute with D_ξ and send the zero family to zero.
- (e) *Copies and weighted copy sums,* on any alphabet along size-preserving injections (G5), with the mixed-alphabet copies ι_c as the instance. For a weight system W (finite S, weights w_c > 0 with Σ w_c² = 1), T_W x = Σ_(c∈S) D_(w_c) C_c x.
  - C_c x = r_c·x for some r_c ∈ 𝒢 carrying π_I, π^I to π_(ι_c I), π^(ι_c I).
  - T_W x is a filtration on ∪_c ι_c(I).
  - T_W zero = zero, T_W D_ξ = D_ξ T_W, and T_W is additive on disjoint supports, with disjoint images.
  - For a renaming g on I there is g′ ∈ 𝒢 with T_W(g·x) = g′·T_W x for all filtrations x on I.

Route: levelwise, by the key identity (P ⊓ π^I) ⊔ (P′ ⊓ π^(I′)) ⊔ π_(I∪I′) = P ⊓ P′ for P, P′ supported on disjoint I, I′ (with P′ = ⊤ giving (P ⊓ π^I) ⊔ π_I = P). Needs: T1; Mathlib `Nat.pairEquiv`. Locators: PP/PartitionPathsAndColumnAxioms.lean, PP/BlockCopies.lean, PP/RenamingGroup.lean.

**T3. Entropy profiles** (filed §3; status T1).

For a filtration x on I:
- h_x(t) = H_I(x^I_t) decreases from H(I) to 0;
- q_x(h) = sup{t : h_x(t) ≥ h} for 0 < h ≤ H(I);
- μ^I_x is the measure with μ^I_x([t, ∞)) = h_x(t);
- ⟨x, x′⟩_I = ∫_0^(H(I)) q_x q_(x′) dh and d_I(x, x′) = (∫_0^(H(I)) (q_x − q_(x′))² dh)^(1/2);
- ‖x‖ = ⟨x, x⟩_I^(1/2) for a finitely supported filtration, and 0 for every other path (a junk value).

- (a) Properties of the quantile:
  - q_x is a decreasing step function with finitely many values, and ≥ 0 when x is nonnegative.
  - The image of Lebesgue measure on (0, H(I)] under q_x is μ^I_x (inverse transform sampling, Scope). Hence ∫ φ(q_x) dh = ∫ φ dμ^I_x.
  - For Y supported on I and Y ≤ Y′: F(Y), F(Y′) are on a common chain and ⟨F(Y), F(Y′)⟩_I = H_I(Y′).
  - q_(F(π_I)) = 1 and q_(N_I(⊤)) = −1.
- (b) The pairing:
  - It is symmetric. ⟨D_ξ x, D_(ξ′) x′⟩_I = ξξ′⟨x, x′⟩_I.
  - d_I² = ⟨x, x⟩_I + ⟨x′, x′⟩_I − 2⟨x, x′⟩_I, and the pairing satisfies Cauchy–Schwarz.
  - ⟨L^I_ϱ x, x′⟩_I = ϱ⟨F(π_I), x′⟩_I + ⟨x, x′⟩_I for every real ϱ (G1). ⟨N_I(⊤), x′⟩_I = −⟨F(π_I), x′⟩_I.
  - The common-chain relation is symmetric and holds in the filed cases. It is preserved by dilations and lifts, and d_I(L^I_ϱ x, L^I_ϱ x′) = d_I(x, x′).
- (c) *Independence of the support.* If x, x′ are on a common chain over I and over I′, then ⟨x, x′⟩_I = ⟨x, x′⟩_(I′). Hence ‖x‖² = ⟨x, x⟩_I for every I on which x is a filtration.
- (d) Properties of the norm:
  - ‖D_ξ x‖ = ξ‖x‖, and ‖x‖ = 0 iff x = zero.
  - ‖g·x‖ = ‖x‖ for g ∈ 𝒢.
  - ‖Σ_j x_j‖² = Σ_j ‖x_j‖² for filtrations on pairwise disjoint sets.
  - d_I(D_ξ x, D_(ξ′) x) = abs(ξ − ξ′)·‖x‖ and d_I(x, zero) = ‖x‖.
  - ‖pow_c(x)‖ = ‖Σ_j x_j‖ and ‖T_W x‖ = ‖x‖.
- (e) *Gram formula* for any two filtrations on I on a common chain, with real increasing ξ_i (G2). The filed nonnegative case is the corollary ξ_0 ≥ 0.

Checks:
- d_I(x, x′) = H(I)^(1/2)·W₂(μ^I_x/H(I), μ^I_(x′)/H(I)) through Tau Ceti `isometry_quantileLp`.
- For one coordinate of size 2 and Y = π_I, F(Y) has profile 1 on (0, log 2].

Needs: T1–T2; Mathlib interval integral; Tau Ceti quantile functions. Locators: PP/PartitionPathsAndColumnAxioms.lean, PP/PartitionPathNorm.lean, PP/AntitoneCastSucc.lean.

### Layer 2: column functionals and integrated column ranks

**T4. Column systems and the axiom packages** (filed §4; status T1 for the definitions, (a) and (b); T2 for (d); the filed (c) is not a target, by G11).

- A column system of shape ρ × κ (finite types) is s = (v, x, β). Here v is an integer ρ × κ matrix, x_i a path labelling column i, and β_i ∈ ℝ its shift.
- Q-admissibility means that every label satisfies Q and that every unit vector e_j is a column of v.
- The constructions are as filed: [s u; 0 s′], s ⊕ s′, Id(x, β), relabelling, new shifts, D_ξ s, scaling a column by q while raising its shift by c, and the two-column test T(x, x′, ϑ).
- Row allocations w of (v, sh) and E(v, w) = Σ (w_ji log abs(v_ji) + negMulLog(w_ji)) are as filed, and so are shift subgradients.

The axiom packages are:
- CA(Q, f): add, diag, mono, triangular, move, context, raise.
- PD(Q, J, Δ): CA for each Δ_ℓ, together with prime, le and star, at prime ℓ (G9).
- GF(Q, J, Δ): CA(Q, J) and PD(Q, J, Δ), together with unit, scale, convex and pair. Here pair says J(T(x, x′, ϑ)) = ϑ + G(d_I(x, x′), ϑ) for Q(x), Q(x′) on a common chain, with G(d, ϑ) = E max(dZ − ϑ, 0) for Z standard normal (Mathlib `gaussianReal 0 1`).

The hypotheses on systems are exactly those filed. The closure conditions on Q are: Q-paths are finitely supported, and Q is stable under D_ξ, under 𝒢, under zero and under sums on disjoint supports.

- (a) "Nonnegative filtration" and "finitely supported filtration" satisfy the closure conditions.
- (b) If CA(Q, f), then f vanishes on admissible systems with no rows. Moreover Σ_j β_(c(j)) ≤ f(s) whenever the columns c(j) of s are the unit vectors e_j.
- (d) If CA(Q, f) and f ≤ J on admissible systems, then f(s) − f(s with labels x′_i) ≤ Σ_i J(T(x_i, x′_i, 0)) for admissible s and Q(x′_i). This is T2: the route compares s, its relabelling and two-column tests inside one block-triangular system.

Needs: T2–T3; Mathlib `Matrix`, `ConvexOn`, `Real.negMulLog`, `gaussianReal`. Locators: PP/PartitionPathsAndColumnAxioms.lean, PP/BlockCopies.lean, SRI/TendstoFstNormal.lean, SRI/CoordLeWithZero.lean.

**T5. Independent closed classes** (filed §5; T1 for (a), (b); T2 for (c), (d)).

Let M be a finite-mass system over a commutative ring R (G3).
- A closed class 𝒲 assigns to each finite ι a set 𝒲(ι) ⊆ Sub(ι) containing 0 and closed under ∩, + and images and preimages under R-matrices. Equivalently, it is a submodule system on W contained in that of M (CRL 9.1).
- 𝒲, 𝒲′ are independent if rank(S ⊠ T) = rank(S)·rank(T) for S ∈ 𝒲(ι) and T ∈ 𝒲′(κ).

- (a) Relations with CRL:
  - Generated families (CRL 9.4) and their rank-distance closures (CRL 12.5) are closed classes.
  - For generated classes, independence is that of CRL 13.3.
  - Independence is symmetric. Independent closed classes force W = 0 or mass 1 (by CRL 13.3(a), applied to the generated families inside them).
  - These clauses are proved by citing CRL, not restated.
- (b) For 𝒲, 𝒲′ closed and independent and U ∈ 𝒲′(1):
  - rank(S ∩ U^ι) = rank(S)·rank(U);
  - (S + S′) ∩ U^ι = S ∩ U^ι + S′ ∩ U^ι;
  - tS ∩ U^κ = t(S ∩ U^ι);
  - Σ_i v_i·(V_i ∩ U) = (Σ_i v_i·V_i) ∩ U^ρ.
- (c) For mass 1 and y, y′ with steps in 𝒲 and z, z′ with steps in 𝒲′:
  - ν_(y⊞z, y′⊞z′) is the image of ν_(y,y′) ⊗ ν_(z,z′) under addition;
  - the distance identity of G10 holds;
  - (x ⊞ y) ⊞ z = x ⊞ (y ⊞ z) for x, y with steps in 𝒲 and z with steps in 𝒲′.

  Here ⊞ = ∗ by CRL2 7.2. Density keeps steps in the classes, because the approximants of CRL 6.4(a) take only the values ⊤, ⊥ and values of x, and W and 0 lie in every closed class.
- (d) For a chain C in 𝒲(1), with graded system gr_C(M) and lax morphism gr (CRL 12.4):
  - the frames of families in 𝒲 form a closed class of gr_C(M);
  - the graded images of members of 𝒲′ form a closed class;
  - the two classes are independent;
  - gr commutes with +, ∩, images and preimages on 𝒲′.

Needs: CRL 3.3, 4.2–4.3, 5.1, 6.4, 7.1–7.2, 9.1–9.4, 10.2, 12.4, 12.5, 13.3; CRL2 7.2. Locators: GM/Closed.lean, GM/HSInf.lean, GM/LowSub.lean, SRI/StepsClosed.lean, FM/FiniteMassSubmoduleSystemLaxHom.lean.

**T6. Integrated column rank** (filed §6; T1 except the decreasing clause of (d) and (f), which are T2).

Let M be a finite-mass system of mass 1 over a commutative ring R (G4). For an integer ρ × κ matrix v, L² filtrations y_i of Sub(1) and β ∈ ℝ^κ:
- the column filtration is D_b = v[((y_i)_(b−β_i))_i], with the column span of RealisationOfMatrixRankFunctionals 1.3;
- icr(v, y, β) = ∫_ℝ (rank D_b − card ρ·1_(b<0)) db;
- icr_F(s) = icr(s.v, (F x_i)_i, s.β) for a map F from paths to L² filtrations of M.

- (a) If v has the unit-column condition, then D is an L² filtration of Sub(ρ) of total rank card ρ, and icr = m(D). Lax morphisms to mass-one systems (CRL 12.4(a)) do not increase icr.
- (b) icr(1, y, β) = Σ_j (m(y_j) + β_j). icr((1 1), (y, y′), (0, ϑ)) = ∫ max(s, t + ϑ) dν_(y,y′), which is ≤ d(y, y′) when ϑ = 0 and m(y′) = 0.
- (c) Under the unit-column condition:
  - abs(icr(v, y, β) − icr(v, y′, β)) ≤ Σ_i d(y_i, y′_i);
  - icr(v, ξ·y, ξβ) = ξ·icr(v, y, β) for ξ ≥ 0;
  - raising all shifts by c adds card ρ·c;
  - icr is convex in β.
- (d) *Box inequality.* Under the unit-column condition, icr(v, (z ⊞ y_i)_i, β) ≤ icr(v, y, β) + card ρ·m(z). Equality holds when the steps of the y_i lie in a closed class independent of one containing the steps of z (T5). If m(z) = 0, then ϱ ↦ icr(v, (ϱ·z ⊞ y_i)_i, β) is decreasing on [0, ∞), through the restricted associativity of G12, stated here.
- (e) For Q a predicate and F a map from paths to L² filtrations of M, on Q-admissible systems:
  - icr_F satisfies add, mono, triangular and raise, and is convex in the shifts;
  - it satisfies unit when R is a ℚ-algebra;
  - diag holds iff m(F x) = 0 whenever Q(x);
  - icr_F(D_ξ s) = ξ·icr_F(s) when F(D_ξ x) = ξ·F x for Q(x).
- (f) *Convergence of ranks.* Let M_i (along a filter) and N be mass-one systems, and y_i(a), z(a) (a ∈ A) L² filtrations of them, with no μ_(z(a)) having an atom. Suppose that icr of every unit-column matrix converges, for every labelling of its columns by A or by the filtration 0 and for all shifts. Then the rank of every column span of steps (or of W) converges.

Check: z = const_c gives equality in (d), by the raise formula and m(const_c) = c. Needs: CRL 1.2–1.3, 3.1–3.4, 4.2–4.3, 5.1–5.2, 7.1–7.2, 8.1(d), 10.2–10.3, 12.4(a); CRL2 7.2; RealisationOfMatrixRankFunctionals 1.3; T4 (axiom names), T5. Locators: GM/BinaryGaussianModel.lean, SRI/GaussianRealSub.lean, SRI/BotLtStep.lean, SRI/IntegralCongrAeOfForallEq.lean, SRI/AtTopGe.lean, SRI/CardIdentity.lean.

**T7. The Gaussian chain law** (filed §7; status T1).

Let M be a mass-one system, Q a predicate and F a map from paths to L² filtrations of M. F has the Gaussian chain law for Q if, for Q(x), Q(x′) on a common chain over I and all reals p, q, r with p² = ⟨x, x⟩_I, pq = ⟨x, x′⟩_I and q² + r² = ⟨x′, x′⟩_I:

rank((F x)_a ∩ (F x′)_b) = P(pZ₁ ≥ a, qZ₁ + rZ₂ ≥ b) for all a, b.

γ_(p,q,r) is the law of (pZ₁, qZ₁ + rZ₂). It is the centred Gaussian law with covariance entries p², pq and q² + r² (Mathlib `multivariateGaussian`).

- (a) Under the closure conditions:
  - F(zero) = const_0;
  - m(F x) = 0, ‖F x‖ = ‖x‖, rank((F x)_b) = P(‖x‖Z ≥ b), and F(D_ξ x) = ξ·F x;
  - on a common chain: ⟨F x, F x′⟩ = ⟨x, x′⟩_I, d(F x, F x′) = d_I(x, x′), and icr_F(T(x, x′, ϑ)) = ϑ + G(d_I(x, x′), ϑ).
- (b) Under γ_(p,q,r), the difference z₁ − z₂ has the law of dZ with d² = (p − q)² + r². If the joint step ranks of y, y′ are the quadrant masses of γ_(p,q,r), then:
  - ν_(y,y′) = γ_(p,q,r);
  - ‖y‖² = p², ⟨y, y′⟩ = pq and ‖y′‖² = q² + r²;
  - d(y, y′)² = (p − q)² + r².
- (c) *Identification.* Finite measures μ_i (along a nontrivial filter), ν and γ on ℝ² (on ℝⁿ by G7) are given. Suppose μ_i(Q) → ν(Q) for every closed upper quadrant Q, and ∫ f dμ_i → ∫ f dγ for every bounded continuous f. Then ν = γ.

Checks:
- With a = b = 0 and ρ = ⟨x, x′⟩_I/(‖x‖‖x′‖), (a) gives rank((F x)_0 ∩ (F x′)_0) = 1/4 + arcsin(ρ)/(2π), by Sheppard's formula (GaussianTailsAndOrthantProbabilities).
- The joint step ranks are those of the Wiener integrals of q_x and q_(x′) against a Brownian motion on [0, H(I)].

Needs: CRL 4.2–4.3, 5.1; CRL2 4.1, 7.2; T3, T4, T6; Mathlib `gaussianReal`, `multivariateGaussian`, the portmanteau theorem. Locators: GM/BinaryGaussianModel.lean, PP/PartitionPathsAndColumnAxioms.lean, SRI/TendstoFstNormal.lean, CLM/MeasureEqProd.lean, CLM/PowEqMatrix.lean.

## Suppliers

All are on main or earlier in the merge order. This roadmap is not in the merge order yet, and goes after its last supplier, ContinuousRankLatticesAndFiltrationsPartII.

- **ContinuousRankLatticesAndFiltrations** (merge order 6; open roadmap pull request #6941, draft, head 326b1b4). Sections: 1.2–1.3, 3.1–3.4, 4.1–4.3, 5.1–5.3, 6.4, 7.1–7.2, 8.1(d), 9.1–9.4, 10.1–10.3, 12.1, 12.4, 12.5, 13.3.
- **RealisationOfMatrixRankFunctionals** (merge order 7; package on the board): 1.3, column spans. 3.2 (convergence of ranks of words) is a comparison for T6(f), not an input.
- **ContinuousRankLatticesAndFiltrationsPartII** (merge order 497, the last entry; package on the board): 4.1, 4.2, 7.1, 7.2.
- **ProbabilisticAndMetricNumberTheory** (on main): §5.1a, finite-label entropy. Its Lean form is Tau Ceti `TauCeti.labelEntropy`.
- **GaussianTailsAndOrthantProbabilities** (on main): Sheppard's quadrant formula, for one Check of T7 only.
- **Not used:**
  - LatticeSystemsWithRealScalingAndPlaces (design under review): T1–T7 need no lattice system. PartII uses it.
  - CATZeroSpaces: the cone geometry comes through CRL2.

## Consumers

- **EntropyProfilesAndGaussianModelsPartII** (#36876). It imports §§1–7 entirely (seed and binary models, the representation theorem, the lift limit, the central limit step).
- **RealisationOfMatrixRankFunctionalsPartII** (#36931) uses:
  - the column systems, closure conditions and CA, PD and GF of T4;
  - T4(b), for the bound r ≥ 0;
  - transport and zero (T1–T2).
- **GaussianModelsFromPlanarPrices** (#37050) uses the binary alphabet and paths (T1–T2). Its Part II (#37051) uses T1–T3 with the Gram formula T3(e), T4, T6(a), T6(e) and T7(a).
- **ArithmeticGaussianGeometries** (#37071) uses T1–T7, among them:
  - T2(e) for disjoint copies;
  - T3(b);
  - T4(a);
  - T5(c);
  - T6(a);
  - T7(b).

  Its Part II (#37072) uses T5 and T7.
- **ArakelovDegreesOnArithmeticGaussianGeometries** (#37110, #37111): T1(a), the local finiteness of 𝒢; T2; and the row allocation E(v, w) of T4.
- **PrimePowerFiltrationSystems** (#37161, #37162): the mixed sample space, the conjugacy of T1(a), and T2(b).
- **HeightsOfFilteredBinaryFormsPartII** (#37139): finitely supported filtrations on the mixed alphabet and 𝒢 (T1–T2).

## Sources

- **AAC26.** The readable edition of the Alpöge–Anonymous–Claude Lean proofs: GitHub repository AndrewVSutherland/alpoge-anon-claude, folder projects/11-abc-roth-subspace-class-groups/src/, at commit 91ea0fd (still the head on 2026-12-17). Apache-2.0; the NOTICE names Levent Alpöge for the original release and Andrew V. Sutherland for the edition. Licence class author-page (the edition's author's repository); recorded in sources.toml under the family's key AAC26.
  - All 20 files the filed text cites exist at that commit, and none contains sorry. They are listed at each target above. PartitionPathsAndColumnAxioms.lean is the fetched file of the manifest; the other 19 were read through the sources service at the same commit.
  - AAC26 is cited for definitions and proof routes. It is machine-written and unrefereed. Its identifiers are not reused as Lean names (Risks).
- **No classical source is needed.** No statement rests on a published result outside Mathlib, Tau Ceti and the cited roadmaps. The Checks use only roadmaps on main: Sheppard's formula and quantile couplings.
- **Nothing was requested.** No text is missing.

## Risks

- **Suppliers are not merged.** CRL is an open roadmap pull request, and CRL2 and RealisationOfMatrixRankFunctionals are board packages. Their section numbers could move in a revision. The design cites them by the numbers above and re-checks those numbers at design time with `roadmaps overlaps`.
- **Restricted associativity (G12) has no owner yet.** The design states it. If CRL 7.2 later gains it, a revision here should cite CRL instead.
- **T2-status parts.**
  - T4(d), T5(c)–(d) and the decreasing clause of T6(d) have outlines only.
  - T6(f) has no written route at all: it is the source's (SRI/IntegralCongrAeOfForallEq.lean, SRI/AtTopGe.lean). The design must either complete it, which needs the no-atom hypothesis to pass from integrated ranks to ranks at each level, or leave it outlined and name the difficulty.
- **Lean statability.**
  - A column functional quantifies over all finite shapes, as `∀ {ρ κ : Type}`. This lands in `Type 1`, as in the source.
  - The package must restate the CRL, CRL2 and RealisationOfMatrixRankFunctionals definitions it uses with identical bodies, as the sibling packages do.
  - The norm ‖x‖ and icr outside the unit-column condition are junk values. No statement may depend on them.
  - AAC26's identifiers (PartitionPath, FilteredColumnSystem, ColumnFunctionalAxioms, integratedColumnRank, HasGaussianChainLaw, columnSpan and the like) must not be reused as Lean names. The sibling packages follow this rule, and the filed licence paragraph promises it for the machine-made ones.
- **Portmanteau for finite measures.** Mathlib's `tendsto_measure_of_null_frontier` is stated for probability measures. T7(c) normalises by the total masses, which converge by f = 1, and treats γ = 0 separately.
- **No missing foundations.** Every object is built from Mathlib (Setoid, Pi types, measures, Gaussian laws) and from the three supplier roadmaps. No source is unreadable.
