Verdict: part-ii
Name: EntropyProfilesAndGaussianModelsPartII
Base: EntropyProfilesAndGaussianModels
Owner: none

# Entropy profiles and Gaussian models, Part II: seed, represented and power-invariant Gaussian models, Gaussian geometries, the representation theorem, a weighted central limit theorem and power invariance

Filed as board issue #36876. Its base, EntropyProfilesAndGaussianModels (#36875), has been triaged with verdict `design` and has no design yet. That brief (`packages/EntropyProfilesAndGaussianModels/target.md` on its board branch) keeps the filed numbering: T1–T7 are the filed §§1–7.

This target uses every object of the base without restating any of them:
- the sample space, renamings and partition paths;
- entropy profiles;
- column systems and the axiom packages CA, PD and GF;
- closed classes and their independence;
- integrated column ranks;
- the Gaussian chain law.

On top of these it builds the Gaussian models of the source development, so it continues the base in the base's own direction. The base brief already assigns all of this material to "EntropyProfilesAndGaussianModelsPartII (#36876)" under its "Not in this roadmap". So the verdict is `part-ii`, and the filed name is kept.

## Numbering used in this brief

- **Targets.** T8–T18 are the filed §§8–18, with the filed parts (a), (b), …. They continue the base's T1–T7.
- **The base is cited by its filed numbers** (base T1–T7, base G1–G12 for its generality decisions). The base design will publish a filed→design table, and this design translates its citations through it. If the base design does not exist when this design is written, it cites the filed numbers and says so.
- **Consumers cite the filed numbers.** Six open targets cite this one by its filed section numbers (Consumers). The design README keeps a table from the filed numbers to its own section numbers under "Numbering used by the consumers", as RealisationOfMatrixRankFunctionals does. The package keeps it.
- **Suppliers have design numbers.** The filed text cites its suppliers by the numbers of the statements they were planned from. The design cites them by their design numbers:

| Filed citation | Supplier section, design numbering |
| --- | --- |
| ContinuousRankLatticesAndFiltrations §3(c): generated families, normal form | CRL 9.4 |
| CRL §4, §4(b): finite-mass systems, rank, rank–nullity | CRL 10.1–10.3 (rank–nullity 10.2) |
| CRL §6(a), §6(g): rank-preserving morphisms and actions | CRL 12.1 |
| CRL §6(e): graded systems | CRL 12.4(b) |
| CRL §6(f): generated closures, closure in rank distance | CRL 12.5 |
| CRL §8: independent families | CRL 13.3 |
| CRL §11: the distance d as an integral of relative ranks | CRL 5.1, 5.2 |
| CRL §12(c): density of finite-step filtrations | CRL 6.4 |
| ContinuousRankLatticesAndFiltrationsPartII §15(b): uniqueness of midpoints | CRL2 1.1(b), (c) |
| CRL2 §16, §16(a): const_0, a·y, ‖y‖, the pairing | CRL2 4.1 |
| CRL2 §16(b): the box sum, its norm identity and its criterion | CRL2 4.2(a), (e), (f) |
| CRL2 §18(a): reparametrisation, truncation and discretisation | CRL 4.4 (first clause), CRL2 8.1 |
| CRL2 §18(b): maps of lattices, isometries preserving joint rank measures | CRL2 8.2 |
| CRL2 §19: opposite filtrations | CRL2 9.1 |
| LatticeSystemsWithRealScalingAndPlaces §3: lattice systems, the log index | LSRSP 3.1, 3.2 |
| LSRSP §4: closed systems, purity, local rank | LSRSP 4.1, 4.2, 5.3 |
| LSRSP §10: the reduction to a finite-mass system of mass 1 | LSRSP 9.1–9.3 (induced actions 9.4) |
| LSRSP §11: the closed system around a lattice system | LSRSP 10.1 |
| RealisationOfMatrixRankFunctionals §5: shift-preorder functionals | RMRF 9.1, 9.2 |
| RMRF §5(c): realisation at all levels | RMRF 9.4 |
| RMRF §6(f): dense generation | RMRF 3.4 |
| the normal form and rank formula re-derived in filed §12(b) | RMRF 2.3, 3.1, 3.2 (G3) |
| "ranks of column spans are Lipschitz in the steps" (filed §9 route) | RMRF 3.3 (G3) |

Here CRL is ContinuousRankLatticesAndFiltrations and CRL2 is its Part II. LSRSP is LatticeSystemsWithRealScalingAndPlaces and RMRF is RealisationOfMatrixRankFunctionals.
- CRL is cited at roadmap pull request #6941, head 326b1b4, whose headings agree with the board copy.
- CRL2 and RMRF are cited at their accepted designs on the board.
- LSRSP is cited at its design under review (board branch `DESIGN-LatticeSystemsWithRealScalingAndPlaces`). Its review asks for no renumbering.

RealisationOfMatrixRankFunctionalsPartII is an open target (#36931) with no design yet. It is cited by its filed numbers (G1).

## Scope

The roadmap owns the following theory. All of it is on the mixed alphabet unless G4–G5 widen it.

- **Seed and binary models (T8).**
  - A seed model on a coordinate alphabet N is a finite-mass system of mass 1 over ℚ, a map from paths to its L² filtrations, and a family of column functionals Δ, with the axioms move, normal, add, prod and prime defect on nonnegative filtrations.
  - A binary model is a seed model on the binary alphabet.
  - The notion of a pair (M, F) representing a column functional.
  - The lift identity.
  - The Gaussian functional axioms for icr_F.
  - "star passes to limits".
- **From the binary alphabet to other alphabets (T9).** Dyadic approximation of letters, the inner entropy estimate, and the limit seed model.
- **Gaussian geometries (T10).** Their definition over a commutative ring (G4), their first consequences, the action of 𝒢 on L² filtrations, and the theorem that a 𝒢-fixed filtration is constant.
- **The representation theorem (T11) and its consequences (T12).**
  - T11 rebuilds a mass-one system over ℚ, generated by its steps, from a column functional.
  - T12 gives formulas for laws and distances, rigidity of ranks of words under convergence of integrated ranks, equality of ranks from equality of J, the action of 𝒢, and a Lipschitz bound.
- **The lift limit (T13).** Represented Gaussian models, and the passage from a seed model on the mixed alphabet to a represented Gaussian model.
- **The central limit step (T14–T16).**
  - A weighted multivariate central limit theorem for test functions of at most quadratic growth (G6).
  - The joint law of weighted copy sums.
  - Ultralimit models along weight systems with vanishing weights.
- **Power invariance (T17–T18).** Power-invariant functionals and models, and Følner weights (G7). Every represented Gaussian model yields a power-invariant one, and every power-invariant model is a Gaussian geometry over ℚ.

Together these give the existence chain the consumers use: binary model → seed model on the mixed alphabet (T9) → represented Gaussian model (T13) → power-invariant model (T17) → Gaussian geometry over ℚ (T18). No statement is about tensors, and every passage chooses limits along filters or ultrafilters.

**Not restated (supplier roadmaps).** The design cites these by the numbers of the table above:
- everything in base T1–T7. In particular:
  - the mixed and binary alphabets, 𝒢, F(Y), N_I(Y), zero, D_ξ, sums, transports, lifts L^I_ϱ (for every real ϱ, base G1), block copies pow_c, copies C_c, weight systems and T_W (base T1–T2);
  - profiles, ⟨x, x′⟩_I, d_I, ‖x‖ and common chains (T3);
  - column systems, admissibility, T(x, x′, ϑ), row allocations, E(v, w), CA, PD, GF, the closure conditions and T4(b), (d) (T4);
  - closed classes and independence (T5);
  - icr, icr_F, the box inequality and the convergence of ranks T6(f) (T6);
  - the Gaussian chain law, γ_(p,q,r) and the identification lemma (T7);
- finite-mass systems, rank, joint rank measures, moments, the distance, density, generated families and closures, actions, lax morphisms, graded systems and independent families (CRL);
- the cone of L² filtrations: midpoints, const_0, scaling, ⊞, pairing, radius, maps of lattices, opposite filtrations (CRL2);
- lattice systems, the log index, closed systems, purity, local rank, the reduction to a finite-mass system over ℚ and the closed system around a lattice system (LSRSP);
- shift-preorder functionals and their realisation, normal forms, the rank formula, convergence of ranks of words, Lipschitz bounds and dense generation (RMRF);
- the closed-system realisation of a column functional in tag form and the trivial scalar condition of that system (RMRF PartII filed §§4, 5, 8(c); G1);
- Fano's inequality (EntropyAndSourceCoding §1.3);
- the chain rule for finite-label entropy (ProbabilisticAndMetricNumberTheory §5.1a, Tau Ceti `TauCeti.labelEntropy_pair_eq_add`);
- the multivariate Lindeberg–Feller theorem with singular limit covariance allowed (MathematicalStatisticsAsymptotic §1.2, Tau Ceti `TauCeti.tendstoInDistribution_sum_of_lindeberg`).

**Not restated (Mathlib).** Each name was checked in the pinned Mathlib:
- `Ultrafilter`, `Filter.hyperfilter`, `Filter.Tendsto` and `Filter.limUnder` for limits along filters;
- `Measure.pi` and `Measure.infinitePi` for product measures;
- `MeasureTheory.FiniteMeasure.tendsto_of_forall_integral_tendsto` for weak convergence;
- `ProbabilityTheory.gaussianReal` and `ProbabilityTheory.multivariateGaussian`;
- `Real.binEntropy`;
- `Nat.pair` for the pairing used by the dyadic approximation;
- `Nat.divisors` for the divisor sets of T17.

**Library carriers to reuse (Tau Ceti).** Each was checked at the pin:
- `TauCeti.tendstoInDistribution_sum_of_lindeberg` (TauCeti/Probability/CentralLimitTheorem/Multivariate.lean). This is the multivariate Lindeberg–Feller theorem for triangular arrays with any positive semidefinite limit covariance. T14 applies it to the rows (w_c ξ_c)_c.
- `TauCeti.exists_setLIntegral_le_of_tendsto_lintegral`, `TauCeti.tendsto_lintegral_of_forall_exists_setLIntegral_le` and `TauCeti.tendsto_integral_of_rpow_bound` (TauCeti/MeasureTheory/Measure/FiniteMeasure/UniformIntegrable.lean). Along weak convergence, they give convergence of integrals of unbounded continuous functions from uniformly integrable tails, and uniformly integrable tails from convergence of integrals. They carry the growth clause of T14 (G6).
- `TauCeti.labelEntropy` and `TauCeti.condLabelEntropy` (TauCeti/InformationTheory/LabelEntropy.lean) for the entropy of the labels in T9(a), as in the base.

**Not in this roadmap.**
- The existence of a binary model belongs to GaussianModelsFromPlanarPricesPartII (#37051, its filed §22). That roadmap consumes the definition in T8.
- The integral structure of Gaussian geometries at primes (local systems, saturated realisations, prime defect bounds) belongs to ArithmeticGaussianGeometries (#37071, #37072).
- Arakelov degrees belong to ArakelovDegreesOnArithmeticGaussianGeometries (#37110, #37111).
- Prime-power filtration systems belong to PrimePowerFiltrationSystems (#37161, #37162).
- The closed-system realisation of a column functional, its 𝒢-action and its scalar laws belong to RealisationOfMatrixRankFunctionalsPartII (#36931; G1).

**Boundaries with neighbours.**
- *RealisationOfMatrixRankFunctionalsPartII.* Its filed §5 states, with a complete route, the step that filed §11 here calls "the development's" and does not outline: a closed system over ℤ with a map from tags to closed subspaces whose truncated column spans have log index given by the functional. Its filed §8(c) gives the trivial scalar condition that step 4 here uses. That target says so itself, in its "Why it matters". So it is a supplier, not an overlap (G1). Its §7(b) acts by 𝒢 on the closed system. T12(d) acts by 𝒢 on the finite-mass system over ℚ, a different object. Both are kept (Risks).
- *The base.*
  - The base's G11 says that the claim "the representation theorem uses only CA, pair, scale and unit" belongs here. It is settled by G2.
  - Base T6(f) passes from integrated column ranks to ranks of column spans, and RMRF 3.2 passes from ranks of column spans to ranks of words. T12(b) composes the two and restates neither (G3).
- *Central limit theorems.* MathematicalStatisticsAsymptotic §1.2 and Tau Ceti own Lindeberg–Feller. MartingaleCentralLimitTheorem, InfinitelyDivisibleLawsAndTriangularArrays, SeriesOfIndependentRandomVariables and SteinsMethodForNormalApproximation (on main) treat other forms. None states convergence of integrals of growing test functions for weighted copies of one law. T14 owns only that corollary, and its route is the two Tau Ceti carriers above.
- *Fano's inequality.* EntropyAndSourceCoding §1.3 states H(X | Y) ≤ h(Pₑ) + Pₑ·log(#A − 1). The filed bound h(p) + p·log #Ω_I in the route of T9(a) is weaker and follows from it. MathematicalStatisticsNonparametric §2.4 owns Fano's method for minimax lower bounds, and RefinedMinimaxLowerBounds uses it; neither is used here.
- *GaussianModelsFromPlanarPricesPartII.* Its filed §15 reads filtrations off a realisation of a Euclidean tag functional. That is a different construction for a different functional (a tag functional on a Euclidean space). T11 reads them off a closed system representing a column functional. No statement is shared.
- *Nearby names.* "Binary model" in BanachValuedMartingales, MarkovBranchingTrees, ExactPenalties and the arithmetic statistics roadmaps, and "power-invariant" in LocalGaloisDeformationRingsPartII (Hamann's theorem), are other objects.

**Generality and boundary decisions (binding on the design).** Each was checked against the source files named.

- **G1 (T11: import the realisation steps from RealisationOfMatrixRankFunctionalsPartII).**
  - Steps 1–2 of the filed route of §11(a) are filed §5 of RMRF PartII. They are the tag functional r_φ(v, l) = J(s⁺) + card ρ·φ, its laws as a shift-preorder functional, and the closed system C over ℤ with U(zero) = o, shifts acting as scalings, densely generating truncations and log indices of truncated column spans given by J. The tag form of RMRF PartII §5 states exactly these, with routes, from its §4.
  - The scalar condition used in step 4 ("unit forces q·S = S for closed S") is RMRF PartII filed §8(c).
  - The design imports these and does not leave them as "the development's". T11(a) then keeps status T2 only for step 5, the two-sided estimates for J(D_ξ s), unless the design completes it. Through RMRF PartII §4 it also rests on LSRSP 10.1, which is T2 there.
  - If the RMRF PartII design does not state the tag-form realisation, step 2 falls back to T2 here, and the design names the missing statement.
  - This makes RMRF PartII a supplier, earlier in the merge order. There is no cycle: RMRF PartII uses base T1–T4 and nothing of this roadmap.
- **G2 (T11(a): the hypotheses the route uses).** The filed §11(a) says that its proof uses only CA(Q, J), pair, scale and unit. The source states the theorem under the full GF(Q, J, Δ) (SRI/IdealBound.lean).
  - The design states T11(a) for a predicate Q with the closure conditions and a column functional J with CA(Q, J), pair, scale and unit. The GF form, which the consumers and T13(d) use, is a corollary.
  - Where an imported supplier statement is stated only under GF, the design does one of two things. It checks that the supplier's route for f = J uses only CA(Q, J) and pair, as RMRF PartII §5 does in its filed route. Otherwise it states T11(a) under GF and records the weaker form as a remark, naming the clause that blocks it.
- **G3 (T12(b), T9(c): routes through RMRF).**
  - T12(b) is rigidity of ranks of words. Its route is base T6(f), for convergence of ranks of column spans of steps, followed by RMRF 3.2, convergence of ranks of words. RMRF 3.2 rests on 2.3 (normal forms) and 3.1 (rank formula). The design does not re-derive the normal form and the rank–nullity formula, as the filed route does. The reduction of rational to integer matrices is the Check of RMRF 3.2.
  - In the route of T9(c), "ranks of column spans are Lipschitz in the steps for rank distance" is RMRF 3.3.
- **G4 (T10: Gaussian geometries over any commutative ring).** The source defines Gaussian geometries over a field (GM/GaussianGeometry.lean). No step of (a)–(c) divides.
  - Their routes use base T2, T3, T5(c) and T7(a), together with CRL 6.4, 12.1, CRL2 4.2, 8.1, 8.2 and 9.1. These hold over every commutative ring by base G3/G4 and CRL's own generality.
  - So the design defines a Gaussian geometry over a commutative ring R, with (power) for matrices over R, and states T10(a)–(c) over R.
  - The fields ℚ (T18), F_P and an algebraic closure of F_P (ArithmeticGaussianGeometriesPartII §6, PrimePowerFiltrationSystems) are the consumers' instances.
  - If a step needs division, the design records it and states that clause over a field.
  - The design may also define Gaussian geometries over any coordinate alphabet. In that case T10(c) is stated under the hypothesis that every finite set of coordinates has a disjoint image under 𝒢, that is, every size that occurs occurs infinitely often. The mixed alphabet satisfies this. This last option is not binding.
- **G5 (T9: any target alphabet).** The dyadic approximation uses only an injection bin from N × ℕ to the binary coordinates (the source uses Nat.pair on the mixed alphabet, SRI/ApproxDivLeDivRight.lean). The letter ⌊s(n)·d_k(ω, n)/2^k⌋ makes sense for every size s(n).
  - So T9(c) holds for every coordinate alphabet N with such an injection, that is, every countable N.
  - The design states it so, with the mixed alphabet and bin(n, j) = Nat.pair (Nat.pair n₁ n₂) j as the instance the consumers use. T9(a), (b) are already stated for any alphabets.
- **G6 (T14: any dimension, quadratic growth).**
  - Let μ be a Borel probability measure on a finite-dimensional real inner product space E, with ∫ ‖z‖² dμ < ∞ and ∫ z dμ = 0. Let S be its covariance, and let (W_i) have vanishing weights.
  - Then μ_(W_i) → N(0, S) weakly. Moreover ∫ f dμ_(W_i) → ∫ f dN(0, S) for every continuous f with abs(f(z)) ≤ C(1 + ‖z‖²).
  - Reason: ∫ ‖z‖² dμ_(W_i) = Σ_c w_c²·∫ ‖z‖² dμ = ∫ ‖z‖² dμ = tr S = ∫ ‖z‖² dN(0, S) exactly, by independence, centring and Σ w_c² = 1. So `TauCeti.exists_setLIntegral_le_of_tendsto_lintegral` gives uniformly integrable tails of ‖z‖², and `TauCeti.tendsto_lintegral_of_forall_exists_setLIntegral_le` concludes for f⁺ and f⁻.
  - The filed statement is the case E = ℝ² with linear growth. There N(0, S) = γ_(p,q,r) for the filed p, q, r, and that case is a corollary. The design states both.
  - The source works on ℝ × ℝ with the sup norm (CLM/CastGtNeSec.lean). For linear growth the choice of norm does not matter.
- **G7 (T17: any multiplicative Følner sequence).** Let (D_i) be nonempty finite sets of positive integers that are Følner for multiplication: for every q ≥ 1, the proportion of d ∈ D_i with dq ∉ D_i tends to 0. Give the copy ⟨d, k⟩, d ∈ D_i, k < d, the weight (#D_i·d)^(−1/2).
  - These weight systems have vanishing weights. Every weight is at most (#D_i)^(−1/2), and #D_i → ∞, because the largest element d of D_i has 2d ∉ D_i.
  - T17(b) holds for them. The matching of the filed route needs only #(D_i ∩ q·D_i) ≥ (1 − δ)·#D_i, which bounds both unmatched parts. The divisor-specific duality d ↦ (i!)^i/d of the filed route is not needed.
  - The divisor sets of (i!)^i are the instance, by T17(a). The design states (b) for any multiplicative Følner sequence, and (a) as the existence of one.
- **G8 (statuses after G1–G3).**
  - The parts of status T2 are: T9(b) (its input lemma) and T9(c); the cancellation and the independent case of T10(a); step 5 of T11(a); T12(c), (d); add and lift in T13(b); T13(c); and the renaming lemma in T17(b).
  - T12(a), (b), (e) are T1 given base T4(d), T6(f). T15, T16 and T18 are T1 given the T2 parts they use, which their Status lines must name.

**Optional, not binding.** Lifts in the base are defined for every real ϱ (base G1). Here the lift clauses keep ϱ ≥ 0, because ϱ·T is defined in the cone only for ϱ ≥ 0, and a seed model constrains F only on nonnegative filtrations.

**Dependency order.** The layers follow these dependencies, not the filed order:
- T14 is pure probability. It uses only the definition of a weight system (base T2(e)) and can come first.
- T8 uses base T2–T7 and CRL2 4.1–4.2. T9 uses T8.
- T10 uses T8, for the clause prod, and the base. It does not use T9 or T11–T13.
- T11 uses T8 and the suppliers of G1. T12 uses T8 and T11.
- T13 uses T8 and T10–T12.
- T15 uses T12 and T13, and the notation μ_W of T14. T16 uses T8 and T10–T15.
- T17 uses T10, T12, T13 and T16. T18 uses T10, T12, T13 and T17.

## Final targets

Throughout:
- Paths, filtrations, profiles, column systems and the axiom packages are those of the base.
- "Nonnegative" and "finitely supported" refer to filtrations of paths.
- L² filtrations of a system M are those of Sub(1).
- cs_v(U) = Σ_i v_i·U_i is the column span (RMRF 1.3). icr_F(s) = icr(s.v, (F x_i)_i, s.β).
- Partial objects (limits along filters, ultralimits, chosen supports) are asserted to exist under the hypotheses, and no statement depends on their values elsewhere.

Status words are as filed:
- T1: the written route is complete;
- T2: the route is outlined, with the difficulty named;
- T3: the only proof is the source's.

Locators are files of AAC26 under projects/11-abc-roth-subspace-class-groups/src/, with:
- SRI = P/Framework/GaussianModels/StepRankIntegrals;
- CLM = P/Framework/GaussianModels/CentralLimitModels;
- GM = P/Framework/GaussianModelRealization/GaussianModels;
- PP = P/Framework/GaussianModelRealization/PartitionPaths;
- FM = P/Framework/SubmoduleSystems/FiniteMassSystems.

### Layer 3 (filed): models and the representation theorem

**T8. Seed and binary models** (filed §8; status T1).

A seed model on a coordinate alphabet N is m = (M, F, Δ):
- M is a finite-mass system over ℚ of mass 1;
- F maps paths to L² filtrations of M;
- Δ = (Δ_ℓ) is a family of column functionals, indexed as base G9 decides.

It satisfies, for nonnegative filtrations:
- (move) rank cs_v((F(g·x_i))_(a_i)) = rank cs_v((F x_i)_(a_i)), for every integer matrix v (no unit-column condition), all labels x_i, levels a_i and g ∈ 𝒢;
- (normal) F has the Gaussian chain law (base T7);
- (add) F(x + x′) = F x ⊞ F x′ for x on I and x′ on I′ disjoint from I;
- (prod) for disjoint I, I′, the families generated by the steps (F x)_a of filtrations on I and on I′ are independent (base T5, CRL 13.3);
- (prime defect) PD(nonnegative, icr_F, Δ).

A binary model is a seed model on the binary alphabet. (M, F) represents a column functional J for a predicate Q if M is a finite-mass system over ℚ of mass 1, F(zero) = const_0, and icr_F(s) = J(s) for every Q-admissible s.

- (a) *Lift identity.* For a seed model, x nonnegative on I and ϱ ≥ 0: F(L^I_ϱ x) = ϱ·F(F(π_I)) ⊞ F x.
- (b) (M, F) represents icr_F for nonnegative filtrations, and GF(nonnegative, icr_F, Δ) holds.
- (c) *star passes to limits.* The setting:
  - v is an integer ρ × κ matrix and β₀ ∈ ℝ^κ;
  - along a nontrivial filter, J_i, J′ are functions on ℝ^κ and d_i, d′ are reals, with J_i(β) → J′(β) for every β and d_i → d′.

  Suppose that eventually, for every ε > 0, some sh and some row allocation w of v with column sums sh satisfy J_i(β₀) + Σ_k sh_k(β_k − β₀_k) ≤ J_i(β) for all β, and d_i ≤ E(v, w) + ε. Then some sh, w satisfy the same inequality for J′, with d′ ≤ E(v, w).

Route:
- (a) The norm and the two pairings of w = F(L^I_ϱ x) are profile quantities, by base T2(b), T3(a), (b) and T7(a). The criterion CRL2 4.2(f) then gives w = ϱ·T ⊞ F x.
- (b) Base T6(c), (e) and T7(a), with the equality case of base T6(d) for the independent classes of prod.
- (c) Row allocations form a compact set on which E(v, ·) is continuous. Take a cluster point along the product of the filter with ε ↓ 0.

Needs: base T2–T7; CRL2 4.1, 4.2. Locators: SRI/RepresentsColumnFunctional.lean, GM/BinaryGaussianModel.lean, SRI/TendstoFstNormal.lean.

**T9. From the binary alphabet to other alphabets** (filed §9; T1 for (a), T2 for (b), (c); G5).

The data:
- Let N be a coordinate alphabet with sizes s(n), and bin : N × ℕ → ℕ an injection into the binary coordinates. The mixed alphabet uses bin(n, j) = Nat.pair (Nat.pair n₁ n₂) j.
- For a binary sample ω, put d_k(ω, n) = Σ_(j<k) ω(bin(n, j))·2^(k−1−j). Then approx_k(ω) is the sample of N with letter ⌊s(n)·d_k(ω, n)/2^k⌋ at n.
- For a map A of sample spaces and a path x, x∘A is ⊥ for t ≤ 0 and A⁻¹(x_t) for t > 0. Put pull_k x = x∘approx_k.
- For partitions Y, Y′ supported on J, e_J(Y, Y′) = (H_J(Y ⊓ Y′) − H_J(Y′))^(1/2) + (H_J(Y ⊓ Y′) − H_J(Y))^(1/2).

The statements:
- (a) *Inner estimate.* For finite I in an alphabet N and ε > 0 there is δ > 0 with the following property. Let J be finite in an alphabet N′, and let A, A′ : Ω(N′) → Ω(N) be maps whose coordinates in I depend only on those in J. If A and A′ disagree on I for at most a fraction δ of the assignments to J, then e_J(A⁻¹Y, A′⁻¹Y) ≤ ε for every Y supported on I.
- (b) For a seed model m on N′, a filtration x on I of N and ε > 0, there is δ > 0 with d(m.F(x∘A), m.F(x∘A′)) ≤ ε for J, A, A′ as in (a). Two inputs:
  - for nonnegative x, x′ on I that agree after a time T ≥ 0 and have e_I(x_t, x′_t) ≤ ε for t > 0, d(m.F x, m.F x′) ≤ T·ε;
  - approx_k and approx_(k′), k ≤ k′, disagree on I for a fraction at most Σ_(n∈I) s(n)/2^k.
- (c) Let m be a binary seed model.
  - For a nonnegative filtration x on N, k ↦ m.F(pull_k x) is Cauchy. Let F∞(x) be its limit.
  - For ℓ prime and admissible s with nonnegative labels, m.Δ_ℓ(s with every label pulled) converges, to Δ∞_ℓ(s).
  - Then (m.M, F∞, Δ∞) is a seed model on N.

Route:
- (a) The chain rule (Tau Ceti `TauCeti.labelEntropy_pair_eq_add`) turns the entropy difference into H(L | L′) for the two labels "class of Y at A(ω)" and "class of Y at A′(ω)". Fano's inequality (EntropyAndSourceCoding §1.3) bounds H(L | L′), and h(δ) → 0 at 0 finishes.
- (b) T2: the input lemma bounds distances by integrals over levels of entropy distances, and is not outlined.
- (c) The axioms pass to the limit one by one:
  - ranks of column spans by RMRF 3.3 (G3);
  - the chain law by base T7(c);
  - add by CRL2 4.2(e);
  - Δ through base T4(d), T6(b) and T8(c).

Needs: T8; base T1–T7; CRL 10.1–10.3; CRL2 4.2; RMRF 3.3; ProbabilisticAndMetricNumberTheory §5.1a; EntropyAndSourceCoding §1.3; Mathlib `Real.binEntropy`, `Nat.pair`. Locators: SRI/ApproxDivLeDivRight.lean, SRI/SetoidComap.lean, PP/ExistsContContinuous.lean, SRI/IoiIicInterIoi.lean, SRI/TendstoGtDist.lean, SRI/IsHomogeneousSubalgebraCondition.lean, SRI/LimValid.lean, SRI/NonemptyMixedAlphabetSeedOfBinary.lean, PP/Coord.lean.

Why later structures live on the mixed alphabet: its consumers quantify over uniform variables with values in ℤ/q that depend on finitely many coordinates, which do not exist on binary coordinates for odd q ≥ 3. The design keeps this as prose, not as a target.

Check: for a coordinate of size 2, approx_k returns the leading binary digit ω(bin(n, 0)), for every k ≥ 1.

**T10. Gaussian geometries** (filed §10; T1, except the cancellation and the independent case of (a), which are T2; G4).

Let R be a commutative ring. A Gaussian geometry over R consists of three pieces of data:
- a finite-mass system M over R of mass 1;
- a map F from paths on the mixed alphabet to L² filtrations of M;
- an action of 𝒢 on M by rank-preserving morphisms (CRL 12.1).

For finitely supported filtrations it satisfies:
- (equivariance) g·(F x)_a = (F(g·x))_a;
- (chain) the Gaussian chain law;
- (normal) for all x, x′ there are p, q, r with rank((F x)_a ∩ (F x′)_b) = P(pZ₁ ≥ a, qZ₁ + rZ₂ ≥ b) for all a, b;
- (scale) F(D_ξ x) = ξ·F x for ξ > 0;
- (add) F(x + x′) = F x ⊞ F x′ on disjoint supports;
- (lift) F(L^I_ϱ x) = ϱ·F(F(π_I)) ⊞ F x for ϱ ≥ 0 and x on I;
- (dist lift) d(F(L^I_ϱ x), F(L^I_ϱ x′)) = d(F x, F x′) for ϱ ≥ 0 and x, x′ on I;
- (power) rank Σ_i v_i·(F(pow_c(x_i)))_(a_i) = rank Σ_i v_i·(F(Σ_j x_ij))_(a_i), for every block-copy datum c, every matrix v over R, all labels x_ij on I_j and levels a_i.

The statements:
- (a) F(zero) = const_0. For finitely supported x, x′:
  - m(F x) = 0, ‖F x‖ = ‖x‖ and rank((F x)_b) = P(‖x‖Z ≥ b);
  - ⟨F x, F x′⟩ = ⟨x, x′⟩_I on a common chain over I, and ⟨F x, F x′⟩ = 0 on disjoint supports;
  - F(F(π_I)) and F(N_I(⊤)) are opposite (CRL2 9.1), and their pairings cancel on the values F(x + x′), x on I, x′ off I.

  For Y, Y′ supported on I:
  - ‖F(F(Y))‖² = H_I(Y), and d(F(F(Y)), F(F(Y′))) ≤ e_I(Y, Y′);
  - d(F(F(Y)), F(F(Y′)))² = 2H_I(Y ⊓ Y′) − H_I(Y) − H_I(Y′) when Y ≤ Y′, when Y′ ≤ Y, or when H_I(Y ⊓ Y′) = H_I(Y) + H_I(Y′).
- (b) g·y = (a ↦ g·y_a) is an action of 𝒢 on the L² filtrations of M by isometries. It fixes 0, commutes with ⊞, scaling and shifts, preserves first moments and pairings, and has g·F(x) = F(g·x) for finitely supported x. It maps step-generated subspaces (generated by the (F x)_a with x finitely supported) to step-generated subspaces.
- (c) Suppose F has prod (T8) on finitely supported filtrations, and the step-generated one-coordinate subspaces are dense in Sub(1) for rank distance. Then every L² filtration fixed by 𝒢 is const_(m(y)).

Route:
- (a) Base T7(a) and CRL2 4.2(a); lift at ϱ = 1 for the opposite pair. The cancellation and the independent case are the source's (T2).
- (b) CRL2 8.2.
- (c) Approximate by a finite-step filtration with step-generated values (CRL 6.4). Move its support off itself by some g ∈ 𝒢. Then base T5(c) gives d(z°, g·z°)² = 2‖z°‖².

Needs: T8; base T2, T3, T5, T7; CRL 6.4, 12.1, 13.3; CRL 4.4; CRL2 4.1, 4.2, 8.1, 8.2, 9.1. Locator: GM/GaussianGeometry.lean.

**T11. The representation theorem** (filed §11; (a) T2, in step 5 only, after G1; (b) T1; G1, G2).

- (a) Let Q satisfy the closure conditions, and let J have CA(Q, J), pair, scale and unit (G2; GF(Q, J, Δ) is the corollary). Then there are a finite-mass system M over ℚ and a map F with two properties:
  - (M, F) represents J for Q;
  - M is generated by its steps up to closure: for every finite ι, every distinguished subspace of W^ι is a limit in rank distance of members of the family generated by the (F x)_a with Q(x) (CRL 12.5).
- (b) Suppose (M, F) represents J for Q. Let M′ be the closure in rank distance of the family generated by the steps (F x)_a, Q(x) (CRL 12.5). Put F′(x) = F(x) for Q(x) and F′(x) = const_0 otherwise. Then (M′, F′) represents J for Q, and M′ is generated by the steps of F′ up to closure.

Route of (a):
- Steps 1–2 (tags, the shift-preorder functional and its closed-system realisation C, U) are RMRF PartII filed §5 in tag form, built on its §4, on RMRF 9.1–9.4 and on LSRSP 10.1 (G1).
- Step 3: the asymptotic steps S_β(x) are pure with local rank P(‖x‖Z ≥ β) (LSRSP 4.2, 5.3).
- Step 4: the trivial scalar condition (RMRF PartII filed §8(c)) and the reduction to a mass-one system over ℚ (LSRSP 9.1, 9.3).
- Step 5: F(x)_b is the image of S_b(x), and icr_F = J by two-sided bounds for J(D_ξ s) as ξ → ∞. This step is T2: the estimates are the source's.
- Step 6: (b).

Needs: T8; base T3, T4, T6; CRL 12.5; LSRSP 3.1, 3.2, 4.2, 5.3, 9.1–9.3, 10.1; RMRF 3.4, 9.1–9.4; RMRF PartII filed §§4, 5, 8(c). Locators: SRI/IdealBound.lean (the theorem), SRI/AevalIffMonotone.lean, SRI/SubUZero.lean, SRI/UZeroMem.lean, SRI/CoordLeWithZero.lean, SRI/SubmoduleSystemIdentity2.lean, SRI/LocalResolutionDataNeZero.lean, SRI/InrBoundBound.lean, SRI/SubEqApp.lean, FM/Lift.lean, FM/GenClosure.lean.

**T12. Consequences of representation** (filed §12; T1 for (a), (b), (e) given base T4(d), T6(f); T2 for (c), (d); G3).

Let Q satisfy the closure conditions, let GF(Q, J, Δ) hold, and let (M, F) represent J for Q.

- (a) For Q(x), Q(x′):
  - J(T(x, x′, ϑ)) = ϑ + ∫ max(s − t − ϑ, 0) dν_(F x, F x′);
  - μ_(F x) is the law of ‖x‖Z, without atoms unless x = zero;
  - m(F x) = 0 and ‖F x‖ = ‖x‖;
  - d(F x, F x′)² = 2∫_0^∞ [(J(T(x, x′, ϑ)) − ϑ) + (J(T(x′, x, ϑ)) − ϑ)] dϑ;
  - d(F x, F x′) = d_I(x, x′) on a common chain over I, and J(T(x, x′, 0)) ≤ d(F x, F x′);
  - F(D_ξ x) = ξ·F x for ξ > 0;
  - J is convex in the shifts on admissible systems.
- (b) *Rigidity.* Let Q′ ⊆ Q contain zero. Let (M_i, F_i), along a filter, be mass-one systems over ℚ with F_i(zero) = const_0 and icr_(F_i)(s) → J(s) for every Q′-admissible s. Then for every subspace word w in generators (x, a), Q′(x), a ∈ ℝ, the rank of w at the steps (F_i x)_a tends to its rank at the (F x)_a.
- (c) Let x_a, x′_a (a ∈ A) be families of Q-paths, zero at the same indices and both zero at some index. Suppose they give the same J on all unit-column systems. Then rank Σ_i v_i·(F x′_(a_i))_(b_i) = rank Σ_i v_i·(F x_(a_i))_(b_i) for every rational matrix v, all indices a_i and levels b_i.
- (d) If M is generated by its steps up to closure, 𝒢 acts on M by rank-preserving morphisms, with g·(F x)_b = (F(g·x))_b for Q(x).
- (e) If CA(Q, f) and f ≤ J on admissible systems, then abs(f(s) − f(s′)) ≤ Σ_i d(F x_i, F x′_i), for admissible s, s′ with the same matrix and shifts and labels x_i, x′_i.

Route:
- (a) Base T6(b), T7(a); CRL 5.1.
- (b) Base T6(f), then RMRF 3.2 (G3).
- (c), (d) are the source's (T2).
- (e) Base T4(d) twice, then (a).

Needs: T8, T11; base T3, T4, T6, T7; CRL 5.1, 9.4, 10.2, 12.1, 12.5; RMRF 2.3, 3.1, 3.2. Locators: SRI/SubEqApp.lean, SRI/CoordLeWithZero.lean.

**T13. The lift limit** (filed §13; T1 for (a), for the convergence and dist lift in (b), and for (d) given (b), (c); T2 for add and lift in (b) and for (c)).

A represented Gaussian model, on the mixed alphabet, is J, Δ = (Δ_ℓ) and (M, F) with M over ℚ such that, for finitely supported filtrations:
- GF(finitely supported, J, Δ);
- (M, F) represents J;
- M is generated by its steps up to closure;
- prod, add, lift and dist lift hold.

Let m be a seed model on the mixed alphabet.

- (a) Let s be an admissible system with finitely supported labels, supported on I. Choose ϱ₀ ≥ 0 so that all lifted labels L^I_ϱ x_i, ϱ ≥ ϱ₀, are nonnegative.
  - ϱ ↦ icr_m(s with labels L^I_ϱ x_i) is decreasing on [ϱ₀, ∞) and bounded below by base T4(b).
  - Its limit J(s) does not depend on I.
  - For nonnegative labels J(s) ≤ icr_m(s), with equality on identity systems and on two-column tests of pairs on a common chain.
  - Let Δ_ℓ(s), for ℓ prime, be the limit of m.Δ_ℓ(s with lifted labels) along a fixed ultrafilter on ℝ finer than ϱ → +∞, for a chosen I. Then GF(finitely supported, J, Δ) holds.
- (b) If (M, F) represents this J for finitely supported filtrations, then d(m.F(L^I_ϱ x), m.F(L^I_ϱ x′)) → d(F x, F x′) for x, x′ on I, and F satisfies add, lift and dist lift.
- (c) Under the same hypotheses, F has prod.
- (d) Every seed model on the mixed alphabet yields a represented Gaussian model.

Route:
- (a) T8(a), the box inequality base T6(d), lifts compose (base T2(c)), and T8(c).
- (b) T12(a) and monotone convergence. add and lift are the source's: limits of the seed's identities, through the midpoint characterisation (CRL2 1.1(c), 4.2).
- (c) The source's two-piece graded systems (CRL 12.4(b), base T5(d)), an analytic lemma on thin layers, and T12(b).
- (d) (a), T11 with Q = finitely supported, (b), (c).

Needs: T8, T10–T12; base T2–T7; CRL 4.4, 12.4; CRL2 1.1, 4.1, 4.2, 8.1. Locators: SRI/RepresentedGaussianModel.lean, SRI/ChainLiftValidData.lean, SRI/UpTopStart.lean, SRI/ValidValid.lean, SRI/StepsClosed.lean, SRI/ExistsLogCard.lean, SRI/AtTopGe.lean, SRI/CardBound2.lean, SRI/SubLeCard.lean, SRI/GaussianSeedModelTop.lean, SRI/InfiniteExistsNotMemFinset.lean, SRI/EvalSub.lean, CLM/NonemptyRepresentedGaussianModelOfSeed.lean.

### Layer 4 (filed): the central limit step and power invariance

**T14. A weighted multivariate central limit theorem** (filed §14; T1; G6).

A sequence of weight systems W_i (base T2(e)) has vanishing weights if, for every ε > 0, every weight of W_i is at most ε for all large i. For a Borel probability measure μ on a finite-dimensional real inner product space E, μ_W is the image of μ^(⊗S) under (ξ_c)_c ↦ Σ_c w_c ξ_c.

Let (W_i) have vanishing weights, and let ∫ ‖z‖² dμ < ∞ and ∫ z dμ = 0, with covariance S. Then:
- μ_(W_i) → N(0, S) weakly;
- ∫ f dμ_(W_i) → ∫ f dN(0, S) for every continuous f with abs(f(z)) ≤ C(1 + ‖z‖²);
- for E = ℝ², N(0, S) = γ_(p,q,r) for any p, q, r with p² = ∫ z₁² dμ, pq = ∫ z₁z₂ dμ and q² + r² = ∫ z₂² dμ, and such p, q, r exist (the filed form, with linear growth).

Route: `TauCeti.tendstoInDistribution_sum_of_lindeberg` for the rows (w_c ξ_c)_c, whose covariances sum to S and whose Lindeberg sums tend to 0 by dominated convergence. The second moments of μ_(W_i) equal tr S exactly, so the Tau Ceti uniform-integrability carriers give the growth clause (G6).

Needs: base T2(e), T7; MathematicalStatisticsAsymptotic §1.2; Tau Ceti carriers of the Scope; Mathlib `Measure.pi`, `multivariateGaussian`. Locators: CLM/CastGtNeSec.lean, CLM/TendstoGtAtTop.lean, CLM/OfNormedAddCommGroupContinuous.lean, CLM/MemLpStrongDual.lean.

Checks:
- f(z) = ‖z‖² has ∫ f dμ_(W_i) = tr S for every i. Faster growth needs further moment hypotheses on μ: without a third moment, ∫ ‖z‖³ dμ_(W_i) can be infinite.
- For p = 0, the filed choice q = (∫ z₂²)^(1/2), r = 0 is admissible.

**T15. The law of weighted copy sums** (filed §15; T1).

Let P = (J, Δ, M, F) be a represented Gaussian model, x, x′ finitely supported, and W a weight system. Then ν_(F(T_W x), F(T_W x′)) = (ν_(F x, F x′))_W, the law of Σ_c w_c ξ_c for independent ξ_c of law ν_(F x, F x′).

Route: add and T12(a) give F(T_W x) = ⊞_c w_c·F(C_c x). The action of T12(d) preserves joint rank measures (CRL2 8.2). Then prod with base T5(c), by induction on the copies.

Needs: T12, T13, the notation of T14; base T2, T5; CRL2 8.2. Locators: CLM/DoubleModel.lean, CLM/MatrixEqUniv.lean, CLM/MeasureEqProd.lean.

**T16. Ultralimit models** (filed §16; T1).

Let P be a represented Gaussian model, (W_i) weight systems with vanishing weights and 𝒰 an ultrafilter on ℕ finer than the cofinite filter. T_W s is s with every label replaced by T_W of it.

- (a) For f with CA(finitely supported, f), f ≤ P.J and admissible s, f(T_(W_i) s) is bounded in i. Hence J(s) = lim_𝒰 P.J(T_(W_i) s) and Δ_ℓ(s) = lim_𝒰 P.Δ_ℓ(T_(W_i) s), ℓ prime, exist.
- (b) J(T(x, x′, ϑ)) = ϑ + G(d(P.F x, P.F x′), ϑ) for all finitely supported x, x′, on a common chain or not. Moreover GF(finitely supported, J, Δ) holds.
- (c) Suppose (M, F) represents J for finitely supported filtrations. Then for finitely supported x, x′:
  - there are p, q, r with ν_(F x, F x′) = γ_(p,q,r) and d(P.F x, P.F x′)² = (p − q)² + r²;
  - hence d(F x, F x′) = d(P.F x, P.F x′);
  - F satisfies normal (T10) for all pairs, prod, add, lift and dist lift.

  With (M, F) from T11, the data form a represented Gaussian model satisfying normal.

Route:
- (a) Base T4(b) and T12(e).
- (b) T_W commutes with CA, PD, unit and scale (base T2(e)), and star passes by T8(c). pair follows from T12(a), T15 and T14.
- (c) Rigidity (T12(b)) along 𝒰, T14 for quadrant masses, and base T7(c).

Needs: T8, T10–T15; base T2, T3, T4, T7. Locators: CLM/LimValid.lean, CLM/DoubleModel.lean, CLM/PowerInvariantGaussianModel.lean.

**T17. Følner weights and power invariance** (filed §17; T1, except the renaming lemma in (b), which is T2; G7).

A column functional f on the mixed alphabet is power invariant if f(v, (pow_c(x_i))_i, β) = f(v, (Σ_j x_ij)_i, β). This is required for every block-copy datum c with m blocks, every integer matrix v with the unit-column condition, all labels x_ij on I_j and all shifts β.

A power-invariant Gaussian model is a represented Gaussian model with normal (T10) for all pairs of finitely supported filtrations, whose J and Δ_ℓ (ℓ prime) are power invariant.

A multiplicative Følner sequence is a sequence of nonempty finite sets D_i of positive integers with: for every q ≥ 1 and δ > 0, eventually at most δ·#D_i elements d ∈ D_i have dq ∉ D_i. Its weight systems W(D_i) carry, on {⟨d, k⟩ : d ∈ D_i, k < d}, the weights (#D_i·d)^(−1/2).

- (a) The divisor sets D_i of (i!)^i form a multiplicative Følner sequence: for a prime p ≤ i, the proportion of d with dp ∉ D_i is at most 1/(i + 1). The weights of every multiplicative Følner sequence vanish.
- (b) For every represented Gaussian model P, every multiplicative Følner sequence, every 𝒰 finer than the cofinite filter, and J, Δ as in T16(a) for W(D_i): J and every Δ_ℓ, ℓ prime, are power invariant.
- (c) Every represented Gaussian model yields a power-invariant Gaussian model.

Route of (b):
- Match the copies of T_W(pow_c x) with those of T_W(Σ_j x_j) by (k, ⟨d, k′⟩) ↦ ⟨dq_j, k′q_j + k⟩. Matched copies carry equal weights.
- One renaming carries every matched copy onto its partner. This is the source's renaming lemma (T2).
- The unmatched parts have square norm at most δ·Σ_j ‖x_j‖² in both sums (G7). Base T3(d), T12(a), (e) and CRL2 4.2(a) bound their effect.

Needs: T10, T12, T13, T16; base T2, T3; CRL2 4.2; Mathlib `Nat.divisors`. Locators: CLM/PowerInvariantGaussianModel.lean, CLM/MemInjInjectiveUnpairData.lean, CLM/ExistsUltrafilterFilter.lean, CLM/ExistsSubalgebraAlgebraicIndependent.lean, CLM/MoveMulCarry.lean, SRI/NonemptyPowerInvariantGaussianModel.lean.

Checks:
- For i = 2, D_2 = {1, 2, 4} and exactly 1/3 of it has 2d ∉ D_2.
- Each d ∈ D_i carries d copies of total square weight 1/#D_i, so Σ w² = 1.

**T18. Power-invariant models are Gaussian geometries** (filed §18; T1, resting on T12(c), (d)).

Let Z = (J, Δ, M, F) be a power-invariant Gaussian model. Then:
- F has the Gaussian chain law for finitely supported filtrations;
- (power) holds for rational matrices;
- (M, F) with the action of T12(d) is a Gaussian geometry over ℚ (T10).

Route: normal and base T7(b) give the chain law. For (power), apply T12(c) to (pow_c(x_i))_i and (Σ_j x_ij)_i completed by one zero label, using that pow_c(x) = zero iff Σ_j x_j = zero (base T3(d)). The remaining axioms are T12(a), (d) and fields of Z.

Needs: T10, T12, T13, T17; base T2, T3, T7. Locator: CLM/MassRep.lean.

## Suppliers

All are on main or earlier in the merge order. This roadmap is not in the merge order yet. It goes after its last suppliers: the base, RealisationOfMatrixRankFunctionalsPartII, LatticeSystemsWithRealScalingAndPlaces and ContinuousRankLatticesAndFiltrationsPartII (merge order 497, the last entry).

- **EntropyProfilesAndGaussianModels** (the base; target #36875 triaged with verdict design; no design or package yet; not in the merge order): T1–T7, with base G1, G3–G5, G9 and G12.
- **ContinuousRankLatticesAndFiltrations** (merge order 6; roadmap pull request #6941, draft, head 326b1b4): 4.4, 5.1–5.2, 6.4, 9.4, 10.1–10.3, 12.1, 12.4, 12.5, 13.3.
- **ContinuousRankLatticesAndFiltrationsPartII** (merge order 497; design accepted, package under review): 1.1, 4.1, 4.2, 8.1, 8.2, 9.1.
- **RealisationOfMatrixRankFunctionals** (merge order 7; design accepted): 1.3, 2.3, 3.1–3.4, 9.1–9.4.
- **LatticeSystemsWithRealScalingAndPlaces** (design under review, needs changes, no renumbering asked; not in the merge order): 3.1, 3.2, 4.1, 4.2, 5.3, 9.1–9.4, 10.1. Used by T11 only.
- **RealisationOfMatrixRankFunctionalsPartII** (open target #36931, no file on the board): filed §§4, 5 (tag form) and 8(c). Used by T11 only (G1). Its §7(b) is a possible input for T12(d) (Risks).
- **ProbabilisticAndMetricNumberTheory** (on main): §5.1a, the chain rule, through Tau Ceti `TauCeti.labelEntropy`. Used in T9(a).
- **EntropyAndSourceCoding** (on main): §1.3, Fano's inequality. Used in T9(a).
- **MathematicalStatisticsAsymptotic** (on main): §1.2, the multivariate Lindeberg–Feller theorem, whose Lean form is Tau Ceti `TauCeti.tendstoInDistribution_sum_of_lindeberg`. Used in T14.
- **Not used:** GaussianTailsAndOrthantProbabilities and CATZeroSpaces enter only through the base and CRL2. GaussianModelsFromPlanarPricesPartII is a consumer, not a supplier.

## Consumers

They cite the filed numbers. The design's table must cover each number listed here.

- **ArithmeticGaussianGeometries** (#37071): filed §§8, 10, 12, 12(a), 12(d), 13 and 17. These are representing pairs, prod and add, Gaussian geometries, represented and power-invariant models, normal, and the 𝒢-action on the system of a represented model.
- **ArithmeticGaussianGeometriesPartII** (#37072): §§8–18. Explicitly it cites:
  - §§8, 9(c), 11, 13(d), 16, 17(c), 18, for the existence chain from a binary model;
  - §§10, 10(b), 10(c), for residue Gaussian geometries over F_P and its algebraic closure, which is why G4 matters;
  - §12(d).
- **ArakelovDegreesOnArithmeticGaussianGeometries** (#37110): §§8, 10, 10(b). Its Part II (#37111): §§10, 10(a), 10(b).
- **PrimePowerFiltrationSystems** (#37161): §§10, 10(a), 10(b), over an algebraic closure of F_p. Its Part II (#37162): §10.
- **GaussianModelsFromPlanarPricesPartII** (#37051): §8, the definition of a binary model with move, normal, add, prod and prime defect. Its §22 constructs one.
- Indirectly, through ArithmeticGaussianGeometries: HeightsOfFilteredBinaryForms and its Part II (#37138, #37139).

## Sources

- **AAC26.** The readable edition of the Alpöge–Anonymous–Claude Lean proofs: GitHub repository AndrewVSutherland/alpoge-anon-claude, folder projects/11-abc-roth-subspace-class-groups/src/, at commit 91ea0fd (still the head on 2026-12-17).
  - Apache-2.0. The NOTICE names Levent Alpöge for the original release and Andrew V. Sutherland for the edition.
  - Licence class author-page (the edition author's own repository). It is recorded in sources.toml under the family's key AAC26. The fetched file is GM/GaussianGeometry.lean.
  - All 52 files the filed text cites exist at that commit (tree listing).
  - 50 of them were read through the sources service at the same commit, and none contains sorry or an axiom.
  - The service refused two, SRI/SetoidComap.lean (T9) and CLM/MemInjInjectiveUnpairData.lean (T17), as an unrecognised file type. They exist at the commit with ordinary sizes. No decision of this brief rests on them (Risks).
  - The files are listed at each target above.
  - AAC26 is cited for definitions and proof routes. It is machine-written and unrefereed, and its identifiers are not reused as Lean names (Risks).
- **No classical source is needed.** Lindeberg–Feller, Fano's inequality and the chain rule come from roadmaps on main and from Tau Ceti. They cite their own textbooks (van der Vaart; Polyanskiy–Wu). Følner sequences are used only through the property defined in T17.
- **Nothing was requested.** No text is missing.

## Risks

- **A long chain of unmerged suppliers.**
  - The base has no design.
  - RealisationOfMatrixRankFunctionalsPartII is an open target with no design.
  - LatticeSystemsWithRealScalingAndPlaces is a design under review.
  - ContinuousRankLatticesAndFiltrationsPartII is a package under review.
  - ContinuousRankLatticesAndFiltrations is a draft pull request.

  Their numbers may move. The design re-checks every supplier number with `roadmaps overlaps` and the board branches, and translates base and RMRF PartII citations through those roadmaps' tables once they exist.
- **G1 depends on RMRF PartII.** If its design changes the tag-form statement or the scalar law, step 2 or step 4 of T11 returns to T2 here. The design then names the missing statement rather than restating it.
- **T2-status parts** (G8).
  - Step 5 of T11(a), T13(c) and T12(c), (d) carry the difficulty. T15, T16 and T18 rest on T12(d), and T18 on T12(c).
  - For T12(d) there is a partial route. For the system built in T11(a), RMRF PartII §7(b) acts by 𝒢 on the closed system, and LSRSP 9.4 passes actions to the reduction over ℚ. A general representation needs the uniqueness of the step-generated closure up to rank-preserving isomorphism. The design checks whether T12(c) gives it, and otherwise leaves T12(d) at T2.
- **Two source files were not read.** SRI/SetoidComap.lean is cited for T9 and CLM/MemInjInjectiveUnpairData.lean for T17. The design should retry the fetch. If it still fails, those two locators stay as filed, unverified, and the report says so.
- **Lean statability.**
  - The base has no package. So this package's Suggested.lean must restate the base definitions it uses, with identical bodies, as well as those of CRL, CRL2, RMRF and LSRSP. Sibling packages already do this.
  - Column functionals quantify over finite shapes, as `∀ {ρ κ : Type}`. Seed models, represented models and power-invariant models then live in `Type 1`.
  - Ultralimits and lift limits are partial objects: limits along an ultrafilter of bounded sequences exist, and the statements assert existence.
  - AAC26's identifiers must not be reused as Lean names. Examples are GaussianSeedModel, BinaryGaussianModel, RepresentedGaussianModel, PowerInvariantGaussianModel, GaussianGeometry, RepresentsColumnFunctional, IndependentRanksMultiply, HasGaussianChainLaw, PosMoveAddData and MixedAlphabetIndex. The filed licence paragraph promises this for the machine-made ones, and the sibling packages follow the rule.
- **Size.** Eleven targets, several with long routes. T13(c) (two-piece graded systems and an analytic lemma) and step 5 of T11 are the hardest. The design may split T13 and T11 into several sections, keeping the filed→design table.
- **No missing foundations.** Every object is built from Mathlib (ultrafilters, product measures, Gaussian laws, weak convergence), Tau Ceti (Lindeberg–Feller, uniform integrability, label entropy) and the supplier roadmaps. No source is unreadable except the two files above, which are not needed for the triage.
